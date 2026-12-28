#!/bin/sh
# Compile dg_evaluate_test.c against each generated solver. The patterns below
# follow the declarations in the generated Maxwell sources.
# Scope: 1D and 2D solvers at p1 or p2. Not handled: p3, 3D, field names containing digits.
#
#   sh tests/dg_evaluate_test.sh                    every implementations/*_dg_p*.c
#   sh tests/dg_evaluate_test.sh file.c [file.c]    only these
#
# CC and CFLAGS are honoured. Exit status 1 if any file fails.

here=$(CDPATH= cd "$(dirname "$0")" && pwd) || exit 1
[ $# -gt 0 ] || set -- "$here"/../implementations/*_dg_p*.c
tmp=$(mktemp -d) || exit 1
trap 'rm -rf "$tmp"' EXIT
status=0

for file in "$@"; do
  if [ ! -f "$file" ]; then
    echo "Missing solver file $file" >&2
    status=1
    continue
  fi
  path=$(CDPATH= cd "$(dirname "$file")" && pwd)/$(basename "$file")
  base=$(sed -n 's/^} \(.*\)_coordinates;.*/\1/p' "$path")
  prefix=$(sed -n 's/^\([a-z0-9_]*\)_evaluate_reference(.*/\1/p' "$path")
  fields=$(sed -n 's/^  double dg_state_\([A-Za-z_]*\)_0;.*/"\1",/p' "$path")
  first=$(printf '%s\n' "$fields" | sed -n '1s/[",]//gp')
  modes=$(grep -c "^  double dg_state_${first}_[0-9]*;" "$path")
  second=$(sed -n "s/^${prefix}_\([a-z]*\)_left_reconstruction(.*/\1/p" "$path" | grep -v '^x$')

  # Use named fields so the initializer does not assume any struct layout.
  params=$(awk -v type="${base}_parameters;" '
    /^typedef struct/ { init = "" }
    $1 == "double" && $2 ~ /^[A-Za-z_][A-Za-z_0-9]*;$/ {
      sub(/;$/, "", $2)
      init = init "." $2 " = 1.0, "
    }
    $1 == "}" && $2 == type { print init; exit }
  ' "$path")
  order=
  case "$base" in
    maxwell_2d|hyperbolic_maxwell_2d) order=-DEXPECT_XI_FIRST ;;
  esac

  echo "$(basename "$file")"
  if [ -z "$base" ] || [ -z "$prefix" ] || [ -z "$fields" ] || [ -z "$params" ]; then
    echo "Cannot read the generated solver declarations in $file" >&2
    status=1
    continue
  fi
  # Keep the field list in one macro argument.
  fields=$(printf '%s' "$fields" | tr -d '\n')
  # CC and CFLAGS may contain multiple words.
  ${CC:-cc} -std=c11 $CFLAGS -DGENERATED="\"$path\"" -DBASE="$base" -DPREFIX="$prefix" \
    -DPARAMS="$params" $order -DMODES="$modes" -DFIELDS="$fields" ${second:+-DSECOND="$second"} \
    -o "$tmp/test" "$here/dg_evaluate_test.c" -lm && "$tmp/test" || status=1
done
exit $status
