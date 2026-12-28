// Regression test for generated modal DG solvers: evaluate and evaluate_reference must read the
// modal coefficients in the same order as the face reconstructions and the volume terms.
//
// Scope: 1D and 2D solvers at p1 or p2 whose basis is the plain Legendre products P_i(xi) * P_j(eta)
// in tensor-product order, xi fastest (m = i + (p + 1) * j) or eta fastest (m = (p + 1) * i + j).
// In Maxwell the specification fixes xi as the fastest index. Check the volume rows against
// that convention. For other solvers, use the order inferred from their volume rows.
// Not handled: p3, 3D, field names containing digits. Total-degree order at p2 and orthonormal
// bases are rejected. The values of the volume terms are not tested.
//
// dg_evaluate_test.sh compiles this file and reads these macros off the generated file:
//   GENERATED  the generated file, as a quoted path
//   BASE       prefix of the equation's types              maxwell_2d
//   PREFIX     prefix of the DG types and functions        maxwell_2d_p1_modal_dg
//   MODES      coefficients per field                      2 or 3 (1D), 4 or 9 (2D)
//   FIELDS     names of the evolved fields                 "Ex", "Ey", "Ez", ...
//   SECOND     second direction, undefined in 1D           y (or vx)
//   PARAMS     parameter initializers                      .c = 1.0, ...
//   EXPECT_XI_FIRST  check the Maxwell indexing convention

#include <math.h>
#include <stdio.h>

#define main generated_main
#include GENERATED
#undef main

#define JOIN_(a, b) a##b
#define JOIN(a, b) JOIN_(a, b)
#define DG(name) JOIN(PREFIX, name)
#define DG_SECOND(name) JOIN(JOIN(PREFIX, _), JOIN(SECOND, name))

typedef JOIN(BASE, _coordinates) coordinates;
typedef JOIN(BASE, _parameters) parameters;

static const char *const fields[] = { FIELDS };
enum { N_FIELDS = sizeof(fields) / sizeof(fields[0]), N_POINTS = 5 };

// The generated structs hold only doubles, in the order of FIELDS, so they can be read as arrays.
typedef union { DG(_state) s; double mode[N_FIELDS][MODES]; } dg_state;
typedef union { DG(_volume_integral) s; double row[N_FIELDS][MODES]; } volume_integral;
typedef union { DG(_reconstruction) s; double field[N_FIELDS]; } reconstruction;
typedef union { JOIN(BASE, _state) s; double field[N_FIELDS]; } state;
_Static_assert(sizeof(DG(_state)) == N_FIELDS * MODES * sizeof(double), "FIELDS or MODES is incomplete");
_Static_assert(sizeof(JOIN(BASE, _state)) == N_FIELDS * sizeof(double), "FIELDS is incomplete");
_Static_assert(sizeof(DG(_reconstruction)) == N_FIELDS * sizeof(double), "unexpected reconstruction layout");
_Static_assert(sizeof(DG(_volume_integral)) == N_FIELDS * MODES * sizeof(double), "unexpected volume layout");

// AT passes a reference point to a generated function; the 1D functions take only xi.
#ifdef SECOND
_Static_assert(MODES == 4 || MODES == 9, "only p1 and p2 are handled");
enum { N_1D = MODES == 4 ? 2 : 3, N_FACES = 4, N_FACE_POINTS = N_POINTS, N_SAMPLES = N_POINTS * N_POINTS };
#define AT(xi, eta) xi, eta
#else
_Static_assert(MODES == 2 || MODES == 3, "only p1 and p2 are handled");
enum { N_1D = MODES, N_FACES = 2, N_FACE_POINTS = 1, N_SAMPLES = N_POINTS };
#define AT(xi, eta) xi
#endif

static const struct {
  const char *name;
  void (*reconstruct)(AT(const double, const double), const coordinates *, const parameters *,
    const DG(_state) *, DG(_reconstruction) *);
} faces[N_FACES] = {
  { "xi = -1 face", DG(_x_left_reconstruction) },
  { "xi = +1 face", DG(_x_right_reconstruction) },
#ifdef SECOND
  { "eta = -1 face", DG_SECOND(_left_reconstruction) },
  { "eta = +1 face", DG_SECOND(_right_reconstruction) },
#endif
};

// Two cells that differ in position, shape and area.
static const struct { double x, dx, y, dy; } cells[] = {
  { 2.0, 0.5, -1.0, 4.0 },
  { -4.0, 3.0, 5.0, 0.75 },
};

static const double points[N_POINTS] = { 0.5, -0.75, -0.1, 0.25, 0.8 };

// Allow roundoff from the physical-to-reference coordinate conversion.
static const double tolerance = 1.0e-12;

static const parameters ones = { PARAMS };
static int eta_fastest, checks, failures;

static coordinates
position(double x, double y)
{
  coordinates C = { 0 };
  C.x = x;
#ifdef SECOND
  C.SECOND = y;
#else
  (void)y;
#endif
  return C;
}

#ifdef SECOND
// If phi_m is independent of xi, its xi derivative and hence its x volume row vanish.
// Probe both sets of rows with a mixed state. Only the zero pattern is checked.
static int
find_order(const dg_state *dg)
{
  coordinates C = position(1.0, 1.0);
  volume_integral in_xi, in_eta;
  DG(_x_volume_integral)(&C, &ones, &dg->s, &in_xi.s);
  DG_SECOND(_volume_integral)(&C, &ones, &dg->s, &in_eta.s);

  int xi_fits = 1, eta_fits = 1;
  for (int m = 0; m < MODES; m++) {
    int has_xi = 0, has_eta = 0;
    for (int f = 0; f < N_FIELDS; f++) {
      if (!isfinite(in_xi.row[f][m]) || !isfinite(in_eta.row[f][m])) {
        printf("FAIL: volume term row %s_%d is not finite with all parameters set to 1\n", fields[f], m);
        return 0;
      }
      has_xi |= fabs(in_xi.row[f][m]) > tolerance;
      has_eta |= fabs(in_eta.row[f][m]) > tolerance;
    }
    int fast = (m % N_1D != 0), slow = (m / N_1D != 0);
    xi_fits &= (has_xi == fast && has_eta == slow);
    eta_fits &= (has_xi == slow && has_eta == fast);
  }
  if (!xi_fits && !eta_fits) {
    printf("FAIL: the volume term rows that vanish fit neither order of the modes; "
      "a flux that vanishes when all parameters are 1 can also cause this\n");
    return 0;
  }
#ifdef EXPECT_XI_FIRST
  // See coefficient-symbol in specifications/maxwell_2d_dg_p2.rkt.
  if (!xi_fits) {
    printf("FAIL: the Maxwell specification requires xi to vary fastest\n");
    return 0;
  }
#endif
  eta_fastest = eta_fits;
  return 1;
}
#endif

static double
legendre(int degree, double s)
{
  return degree == 0 ? 1.0 : degree == 1 ? s : 0.5 * ((3.0 * s * s) - 1.0);
}

static void
compare(const char *input, const char *where, double xi, double eta, const double *got, const double *expected)
{
  for (int f = 0; f < N_FIELDS; f++) {
    checks++;
    if (!(fabs(got[f] - expected[f]) <= tolerance) && ++failures <= 8) {
      printf("  FAIL %s; %s; field %s at xi = %g, eta = %g: got %.15g, expected %.15g\n",
        input, where, fields[f], xi, eta, got[f], expected[f]);
    }
  }
}

// Compares evaluate_reference with the reconstruction on each face and with the Legendre expansion
// inside the cell, and evaluate with evaluate_reference inside both cells.
static void
check(const char *input, const dg_state *dg)
{
  for (int face = 0; face < N_FACES; face++) {
    for (int k = 0; k < N_FACE_POINTS; k++) {
      double side = (face % 2 == 0) ? -1.0 : 1.0;
      double xi = (face < 2) ? side : points[k];
      double eta = (face < 2) ? points[k] : side;
      if (N_FACES == 2) eta = 0.0;
      coordinates C = position(0.0, 0.0);
      state reference = { 0 };
      reconstruction expected = { 0 };
      DG(_evaluate_reference)(AT(xi, eta), &dg->s, &reference.s);
      faces[face].reconstruct(AT(xi, eta), &C, &ones, &dg->s, &expected.s);
      compare(input, faces[face].name, xi, eta, reference.field, expected.field);
    }
  }

  for (int k = 0; k < N_SAMPLES; k++) {
    double xi = points[k % N_POINTS], eta = N_FACES == 2 ? 0.0 : points[k / N_POINTS];
    state reference = { 0 };
    double expansion[N_FIELDS] = { 0 };
    DG(_evaluate_reference)(AT(xi, eta), &dg->s, &reference.s);
    for (int m = 0; m < MODES; m++) {
      int fast = m % N_1D, slow = m / N_1D;
      double phi = eta_fastest ? legendre(slow, xi) * legendre(fast, eta) : legendre(fast, xi) * legendre(slow, eta);
      for (int f = 0; f < N_FIELDS; f++) {
        expansion[f] += dg->mode[f][m] * phi;
      }
    }
    compare(input, "evaluate_reference inside", xi, eta, reference.field, expansion);

    for (int c = 0; c < 2; c++) {
      double x = cells[c].x, dx = cells[c].dx, y = cells[c].y, dy = cells[c].dy;
      coordinates left = position(x, y), right = position(x + dx, y + dy);
      coordinates point = position(x + (0.5 * (1.0 + xi) * dx), y + (0.5 * (1.0 + eta) * dy));
      state got = { 0 };
      DG(_evaluate)(&left, &point, &right, &dg->s, &got.s);
      compare(input, c == 0 ? "evaluate in cell 0" : "evaluate in cell 1", xi, eta, got.field, reference.field);
    }
  }
}

int
main(void)
{
  // Distinct, bounded coefficients with the same values on every C library.
  dg_state mixed;
  for (int f = 0; f < N_FIELDS; f++) {
    for (int m = 0; m < MODES; m++) {
      mixed.mode[f][m] = (f * MODES + m + 1.0) / (N_FIELDS * MODES);
    }
  }

#ifdef SECOND
  if (!find_order(&mixed)) {
    return 1;
  }
#endif

  // Each coefficient of each field on its own, then all together.
  for (int f = 0; f < N_FIELDS; f++) {
    for (int m = 0; m < MODES; m++) {
      char input[64];
      dg_state one = { 0 };
      one.mode[f][m] = 1.0;
      snprintf(input, sizeof(input), "only %s_%d = 1", fields[f], m);
      check(input, &one);
    }
  }
  check("all coefficients", &mixed);

  printf("%s: %d of %d checks failed; %d fields, %d modes%s\n", failures ? "FAIL" : "ok", failures, checks,
    (int)N_FIELDS, MODES, N_FACES == 2 ? "" : eta_fastest ? ", eta fastest" : ", xi fastest");
  return failures != 0;
}
