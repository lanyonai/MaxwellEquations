(* This proof artifact has been transpiled from the output of Lanyon's internal symbolic theorem-prover, 
which implements the axioms of IEEE-754 floating-point arithmetic as detailed in https://arxiv.org/abs/2503.13877. *)

From Stdlib Require Import Reals.
From Stdlib Require Import Lra.
Open Scope R_scope.

Module maxwell_2d.

Module Coordinates.
    Record t := mk {
          x : R;
  y : R;
    }.
End Coordinates.

Module State.
    Record t := mk {
          Ex : R;
  Ey : R;
  Ez : R;
  Bx : R;
  By : R;
  Bz : R;
    }.
End State.

Module Parameters.
    Record t := mk {
          c : R;
    }.
End Parameters.

Module Flux.
    Record t := mk {
          flux_Ex : R;
  flux_Ey : R;
  flux_Ez : R;
  flux_Bx : R;
  flux_By : R;
  flux_Bz : R;
    }.
End Flux.

Module Fluxes2D.
    Record t := mk {
          xFlux : Flux.t;
  yFlux : Flux.t;
    }.
End Fluxes2D.

Definition xFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let c := P.(Parameters.c) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let expr1 := (c * c) in
  let expr2 := (expr1 * Bz) in
  {|
    Flux.flux_Ex := 0;
    Flux.flux_Ey := expr2;
    Flux.flux_Ez := (-((expr1 * By)));
    Flux.flux_Bx := 0;
    Flux.flux_By := (-(Ez));
    Flux.flux_Bz := Ey;
  |}.

Definition yFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let c := P.(Parameters.c) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let expr1 := (c * c) in
  let expr2 := (expr1 * Bz) in
  {|
    Flux.flux_Ex := (-(expr2));
    Flux.flux_Ey := 0;
    Flux.flux_Ez := (expr1 * Bx);
    Flux.flux_Bx := Ez;
    Flux.flux_By := 0;
    Flux.flux_Bz := (-(Ex));
  |}.

Definition fluxes (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Fluxes2D.t :=
  {|
    Fluxes2D.xFlux := xFluxExprs C P U;
    Fluxes2D.yFlux := yFluxExprs C P U;
  |}.

Module WaveSpeed.
    Record t := mk {
          mu1 : R;
  mu2 : R;
  mu3 : R;
  mu4 : R;
  mu5 : R;
  mu6 : R;
    }.
End WaveSpeed.

Module WaveSpeedEstimate2D.
    Record t := mk {
          xWaveSpeed : WaveSpeed.t;
  yWaveSpeed : WaveSpeed.t;
    }.
End WaveSpeedEstimate2D.

Definition xWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let c := P.(Parameters.c) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let expr1 := (-(c)) in
  {|
    WaveSpeed.mu1 := expr1;
    WaveSpeed.mu2 := expr1;
    WaveSpeed.mu3 := c;
    WaveSpeed.mu4 := c;
    WaveSpeed.mu5 := 0;
    WaveSpeed.mu6 := 0;
  |}.

Definition yWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let c := P.(Parameters.c) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let expr1 := (-(c)) in
  {|
    WaveSpeed.mu1 := expr1;
    WaveSpeed.mu2 := expr1;
    WaveSpeed.mu3 := c;
    WaveSpeed.mu4 := c;
    WaveSpeed.mu5 := 0;
    WaveSpeed.mu6 := 0;
  |}.

Definition wavespeeds (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeedEstimate2D.t :=
  {|
    WaveSpeedEstimate2D.xWaveSpeed := xWaveSpeedExprs C P U;
    WaveSpeedEstimate2D.yWaveSpeed := yWaveSpeedExprs C P U;
  |}.

Module StateGradient.
    Record t := mk {
          d_Ex : R;
  d_Ey : R;
  d_Ez : R;
  d_Bx : R;
  d_By : R;
  d_Bz : R;
    }.
End StateGradient.

Module FluxJacobian.
    Record t := mk {
          flux_Ex : StateGradient.t;
  flux_Ey : StateGradient.t;
  flux_Ez : StateGradient.t;
  flux_Bx : StateGradient.t;
  flux_By : StateGradient.t;
  flux_Bz : StateGradient.t;
    }.
End FluxJacobian.

Module FluxJacobians2D.
    Record t := mk {
          xFluxJacobian : FluxJacobian.t;
  yFluxJacobian : FluxJacobian.t;
    }.
End FluxJacobians2D.

Definition xFluxJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobian.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let c := P.(Parameters.c) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let expr1 := (c * c) in
  let expr2 := (-(0)) in
  {|
    FluxJacobian.flux_Ex :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
      |};
    FluxJacobian.flux_Ey :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := expr1;
      |};
    FluxJacobian.flux_Ez :=
      {|
        StateGradient.d_Ex := expr2;
        StateGradient.d_Ey := expr2;
        StateGradient.d_Ez := expr2;
        StateGradient.d_Bx := expr2;
        StateGradient.d_By := (-(expr1));
        StateGradient.d_Bz := expr2;
      |};
    FluxJacobian.flux_Bx :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
      |};
    FluxJacobian.flux_By :=
      {|
        StateGradient.d_Ex := expr2;
        StateGradient.d_Ey := expr2;
        StateGradient.d_Ez := (-(1));
        StateGradient.d_Bx := expr2;
        StateGradient.d_By := expr2;
        StateGradient.d_Bz := expr2;
      |};
    FluxJacobian.flux_Bz :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 1;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
      |};
  |}.

Definition yFluxJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobian.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let c := P.(Parameters.c) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let expr1 := (-(0)) in
  let expr2 := (c * c) in
  {|
    FluxJacobian.flux_Ex :=
      {|
        StateGradient.d_Ex := expr1;
        StateGradient.d_Ey := expr1;
        StateGradient.d_Ez := expr1;
        StateGradient.d_Bx := expr1;
        StateGradient.d_By := expr1;
        StateGradient.d_Bz := (-(expr2));
      |};
    FluxJacobian.flux_Ey :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
      |};
    FluxJacobian.flux_Ez :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := expr2;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
      |};
    FluxJacobian.flux_Bx :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 1;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
      |};
    FluxJacobian.flux_By :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
      |};
    FluxJacobian.flux_Bz :=
      {|
        StateGradient.d_Ex := (-(1));
        StateGradient.d_Ey := expr1;
        StateGradient.d_Ez := expr1;
        StateGradient.d_Bx := expr1;
        StateGradient.d_By := expr1;
        StateGradient.d_Bz := expr1;
      |};
  |}.

Definition fluxJacobians (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobians2D.t :=
  {|
    FluxJacobians2D.xFluxJacobian := xFluxJacobianExprs C P U;
    FluxJacobians2D.yFluxJacobian := yFluxJacobianExprs C P U;
  |}.

Module FluxJacobianEigen.
    Record t := mk {
          lambda1 : R;
  lambda2 : R;
  lambda3 : R;
  lambda4 : R;
  lambda5 : R;
  lambda6 : R;
    }.
End FluxJacobianEigen.

Module FluxJacobianEigendecomposition2D.
    Record t := mk {
          xFluxJacobianEigen : FluxJacobianEigen.t;
  yFluxJacobianEigen : FluxJacobianEigen.t;
    }.
End FluxJacobianEigendecomposition2D.

Definition xFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let c := P.(Parameters.c) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let expr1 := (-(c)) in
  {|
    FluxJacobianEigen.lambda1 := expr1;
    FluxJacobianEigen.lambda2 := expr1;
    FluxJacobianEigen.lambda3 := c;
    FluxJacobianEigen.lambda4 := c;
    FluxJacobianEigen.lambda5 := 0;
    FluxJacobianEigen.lambda6 := 0;
  |}.

Definition yFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let c := P.(Parameters.c) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let expr1 := (-(c)) in
  {|
    FluxJacobianEigen.lambda1 := expr1;
    FluxJacobianEigen.lambda2 := expr1;
    FluxJacobianEigen.lambda3 := c;
    FluxJacobianEigen.lambda4 := c;
    FluxJacobianEigen.lambda5 := 0;
    FluxJacobianEigen.lambda6 := 0;
  |}.

Definition fluxJacobianEigenvalues (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigendecomposition2D.t :=
  {|
    FluxJacobianEigendecomposition2D.xFluxJacobianEigen := xFluxJacobianEigenExprs C P U;
    FluxJacobianEigendecomposition2D.yFluxJacobianEigen := yFluxJacobianEigenExprs C P U;
  |}.

Theorem xHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) /\
    (exists r2 : R, r2 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) /\
    (exists r3 : R, r3 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) /\
    (exists r4 : R, r4 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)) /\
    (exists r5 : R, r5 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5)) /\
    (exists r6 : R, r6 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6)).
Proof. repeat split; [ exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6); reflexivity ].
Qed.

Theorem yHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) /\
    (exists r2 : R, r2 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) /\
    (exists r3 : R, r3 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) /\
    (exists r4 : R, r4 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)) /\
    (exists r5 : R, r5 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5)) /\
    (exists r6 : R, r6 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6)).
Proof. repeat split; [ exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6); reflexivity ].
Qed.

Theorem xWaveStability (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu1))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu2))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu3))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu4))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu5))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu6))).
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem yWaveStability (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu1))) /\
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu2))) /\
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu3))) /\
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu4))) /\
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu5))) /\
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu6))).
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Module SpatialGradient.
    Record t := mk {
          Ex_x : R;
  Ey_x : R;
  Ez_x : R;
  Bx_x : R;
  By_x : R;
  Bz_x : R;
  Ex_y : R;
  Ey_y : R;
  Ez_y : R;
  Bx_y : R;
  By_y : R;
  Bz_y : R;
    }.
End SpatialGradient.

Module DiffusiveFlux.
    Record t := mk {
          diffusive_flux_Ex : R;
  diffusive_flux_Ey : R;
  diffusive_flux_Ez : R;
  diffusive_flux_Bx : R;
  diffusive_flux_By : R;
  diffusive_flux_Bz : R;
    }.
End DiffusiveFlux.

Module DiffusiveFluxes2D.
    Record t := mk {
          xDiffusiveFlux : DiffusiveFlux.t;
  yDiffusiveFlux : DiffusiveFlux.t;
    }.
End DiffusiveFluxes2D.

Definition xDiffusiveFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFlux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let c := P.(Parameters.c) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let Ex_x := DU.(SpatialGradient.Ex_x) in
  let Ey_x := DU.(SpatialGradient.Ey_x) in
  let Ez_x := DU.(SpatialGradient.Ez_x) in
  let Bx_x := DU.(SpatialGradient.Bx_x) in
  let By_x := DU.(SpatialGradient.By_x) in
  let Bz_x := DU.(SpatialGradient.Bz_x) in
  let Ex_y := DU.(SpatialGradient.Ex_y) in
  let Ey_y := DU.(SpatialGradient.Ey_y) in
  let Ez_y := DU.(SpatialGradient.Ez_y) in
  let Bx_y := DU.(SpatialGradient.Bx_y) in
  let By_y := DU.(SpatialGradient.By_y) in
  let Bz_y := DU.(SpatialGradient.Bz_y) in

  {|
    DiffusiveFlux.diffusive_flux_Ex := 0;
    DiffusiveFlux.diffusive_flux_Ey := 0;
    DiffusiveFlux.diffusive_flux_Ez := 0;
    DiffusiveFlux.diffusive_flux_Bx := 0;
    DiffusiveFlux.diffusive_flux_By := 0;
    DiffusiveFlux.diffusive_flux_Bz := 0;
  |}.

Definition yDiffusiveFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFlux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let c := P.(Parameters.c) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let Ex_x := DU.(SpatialGradient.Ex_x) in
  let Ey_x := DU.(SpatialGradient.Ey_x) in
  let Ez_x := DU.(SpatialGradient.Ez_x) in
  let Bx_x := DU.(SpatialGradient.Bx_x) in
  let By_x := DU.(SpatialGradient.By_x) in
  let Bz_x := DU.(SpatialGradient.Bz_x) in
  let Ex_y := DU.(SpatialGradient.Ex_y) in
  let Ey_y := DU.(SpatialGradient.Ey_y) in
  let Ez_y := DU.(SpatialGradient.Ez_y) in
  let Bx_y := DU.(SpatialGradient.Bx_y) in
  let By_y := DU.(SpatialGradient.By_y) in
  let Bz_y := DU.(SpatialGradient.Bz_y) in

  {|
    DiffusiveFlux.diffusive_flux_Ex := 0;
    DiffusiveFlux.diffusive_flux_Ey := 0;
    DiffusiveFlux.diffusive_flux_Ez := 0;
    DiffusiveFlux.diffusive_flux_Bx := 0;
    DiffusiveFlux.diffusive_flux_By := 0;
    DiffusiveFlux.diffusive_flux_Bz := 0;
  |}.

Definition diffusiveFluxes (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFluxes2D.t :=
  {|
    DiffusiveFluxes2D.xDiffusiveFlux := xDiffusiveFluxExprs C P U DU;
    DiffusiveFluxes2D.yDiffusiveFlux := yDiffusiveFluxExprs C P U DU;
  |}.

Theorem xDiffusiveFluxConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    let DU : SpatialGradient.t :=
      {|
        SpatialGradient.Ex_x := 0;
        SpatialGradient.Ey_x := 0;
        SpatialGradient.Ez_x := 0;
        SpatialGradient.Bx_x := 0;
        SpatialGradient.By_x := 0;
        SpatialGradient.Bz_x := 0;
        SpatialGradient.Ex_y := 0;
        SpatialGradient.Ey_y := 0;
        SpatialGradient.Ez_y := 0;
        SpatialGradient.Bx_y := 0;
        SpatialGradient.By_y := 0;
        SpatialGradient.Bz_y := 0;
      |} in
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ex)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ey)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ez)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Bx)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_By)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Bz)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem yDiffusiveFluxConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    let DU : SpatialGradient.t :=
      {|
        SpatialGradient.Ex_x := 0;
        SpatialGradient.Ey_x := 0;
        SpatialGradient.Ez_x := 0;
        SpatialGradient.Bx_x := 0;
        SpatialGradient.By_x := 0;
        SpatialGradient.Bz_x := 0;
        SpatialGradient.Ex_y := 0;
        SpatialGradient.Ey_y := 0;
        SpatialGradient.Ez_y := 0;
        SpatialGradient.Bx_y := 0;
        SpatialGradient.By_y := 0;
        SpatialGradient.Bz_y := 0;
      |} in
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ex)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ey)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ez)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Bx)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_By)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Bz)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Module Source.
    Record t := mk {
          source_Ex : R;
  source_Ey : R;
  source_Ez : R;
  source_Bx : R;
  source_By : R;
  source_Bz : R;
    }.
End Source.

Definition SourceExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Source.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let c := P.(Parameters.c) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in

  {|
    Source.source_Ex := 0;
    Source.source_Ey := 0;
    Source.source_Ez := 0;
    Source.source_Bx := 0;
    Source.source_By := 0;
    Source.source_Bz := 0;
  |}.

Module SourceSpeed.
    Record t := mk {
          mu1 : R;
  mu2 : R;
  mu3 : R;
  mu4 : R;
  mu5 : R;
  mu6 : R;
    }.
End SourceSpeed.

Definition SourceSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : SourceSpeed.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let c := P.(Parameters.c) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in

  {|
    SourceSpeed.mu1 := 0;
    SourceSpeed.mu2 := 0;
    SourceSpeed.mu3 := 0;
    SourceSpeed.mu4 := 0;
    SourceSpeed.mu5 := 0;
    SourceSpeed.mu6 := 0;
  |}.

Module SourceJacobian.
    Record t := mk {
          source_Ex : StateGradient.t;
  source_Ey : StateGradient.t;
  source_Ez : StateGradient.t;
  source_Bx : StateGradient.t;
  source_By : StateGradient.t;
  source_Bz : StateGradient.t;
    }.
End SourceJacobian.

Definition SourceJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : SourceJacobian.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let c := P.(Parameters.c) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in

  {|
    SourceJacobian.source_Ex :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
      |};
    SourceJacobian.source_Ey :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
      |};
    SourceJacobian.source_Ez :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
      |};
    SourceJacobian.source_Bx :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
      |};
    SourceJacobian.source_By :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
      |};
    SourceJacobian.source_Bz :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
      |};
  |}.

Module SourceJacobianEigen.
    Record t := mk {
          lambda1 : R;
  lambda2 : R;
  lambda3 : R;
  lambda4 : R;
  lambda5 : R;
  lambda6 : R;
    }.
End SourceJacobianEigen.

Definition SourceJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : SourceJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let c := P.(Parameters.c) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in

  {|
    SourceJacobianEigen.lambda1 := 0;
    SourceJacobianEigen.lambda2 := 0;
    SourceJacobianEigen.lambda3 := 0;
    SourceJacobianEigen.lambda4 := 0;
    SourceJacobianEigen.lambda5 := 0;
    SourceJacobianEigen.lambda6 := 0;
  |}.

Theorem SourceHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda1)) /\
    (exists r2 : R, r2 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda2)) /\
    (exists r3 : R, r3 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda3)) /\
    (exists r4 : R, r4 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda4)) /\
    (exists r5 : R, r5 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda5)) /\
    (exists r6 : R, r6 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda6)).
Proof. repeat split; [ exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda1); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda2); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda3); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda4); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda5); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda6); reflexivity] .
Qed.

Theorem SourceStability (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda1)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu1))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda2)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu2))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda3)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu3))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda4)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu4))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda5)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu5))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda6)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu6))).
Proof. intros;  repeat match goal with |- _ /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

End maxwell_2d.

Module maxwell_2d_hll.

Import maxwell_2d.

Module Wave.
    Record t := mk {
          wave_Ex : R;
  wave_Ey : R;
  wave_Ez : R;
  wave_Bx : R;
  wave_By : R;
  wave_Bz : R;
    }.
End Wave.

Module WaveFamily.
    Record t := mk {
          wave1 : Wave.t;
  wave2 : Wave.t;
    }.
End WaveFamily.

Module Waves2D.
    Record t := mk {
          xWaveFamily : WaveFamily.t;
  yWaveFamily : WaveFamily.t;
    }.
End Waves2D.

Definition xWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let Ex_L := UL.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in
  let Ez_R := UR.(State.Ez) in
  let Bx_L := UL.(State.Bx) in
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in
  let Bz_R := UR.(State.Bz) in
  let c := P.(Parameters.c) in
  let expr1 := (Ex_R - Ex_L) in
  let expr2 := ((1 / 2 : R) * expr1) in
  let expr3 := (Rabs c) in
  let expr4 := (-(expr3)) in
  let expr5 := (expr4 + expr3) in
  let expr6 := ((1 / 2 : R) * (expr5 * expr1)) in
  let expr7 := (0 - 0) in
  let expr8 := (expr3 - expr4) in
  let expr9 := ((expr6 - expr7) / expr8) in
  let expr10 := (Ey_R - Ey_L) in
  let expr11 := ((1 / 2 : R) * expr10) in
  let expr12 := ((1 / 2 : R) * (expr5 * expr10)) in
  let expr13 := (c * c) in
  let expr14 := (expr13 * Bz_R) in
  let expr15 := (expr13 * Bz_L) in
  let expr16 := ((expr12 - (expr14 - expr15)) / expr8) in
  let expr17 := (Ez_R - Ez_L) in
  let expr18 := ((1 / 2 : R) * expr17) in
  let expr19 := ((1 / 2 : R) * (expr5 * expr17)) in
  let expr20 := ((expr19 - ((-((expr13 * By_R))) - (-((expr13 * By_L))))) / expr8) in
  let expr21 := (Bx_R - Bx_L) in
  let expr22 := ((1 / 2 : R) * expr21) in
  let expr23 := ((1 / 2 : R) * (expr5 * expr21)) in
  let expr24 := ((expr23 - expr7) / expr8) in
  let expr25 := (By_R - By_L) in
  let expr26 := ((1 / 2 : R) * expr25) in
  let expr27 := ((1 / 2 : R) * (expr5 * expr25)) in
  let expr28 := ((expr27 - ((-(Ez_R)) - (-(Ez_L)))) / expr8) in
  let expr29 := (Bz_R - Bz_L) in
  let expr30 := ((1 / 2 : R) * expr29) in
  let expr31 := ((1 / 2 : R) * (expr5 * expr29)) in
  let expr32 := ((expr31 - expr10) / expr8) in
  let expr33 := ((expr6 - ((-(expr14)) - (-(expr15)))) / expr8) in
  let expr34 := ((expr12 - expr7) / expr8) in
  let expr35 := ((expr19 - ((expr13 * Bx_R) - (expr13 * Bx_L))) / expr8) in
  let expr36 := ((expr23 - expr17) / expr8) in
  let expr37 := ((expr27 - expr7) / expr8) in
  let expr38 := ((expr31 - ((-(Ex_R)) - (-(Ex_L)))) / expr8) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_Ex := (expr2 + expr9);
        Wave.wave_Ey := (expr11 + expr16);
        Wave.wave_Ez := (expr18 + expr20);
        Wave.wave_Bx := (expr22 + expr24);
        Wave.wave_By := (expr26 + expr28);
        Wave.wave_Bz := (expr30 + expr32);
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_Ex := (expr2 - expr9);
        Wave.wave_Ey := (expr11 - expr16);
        Wave.wave_Ez := (expr18 - expr20);
        Wave.wave_Bx := (expr22 - expr24);
        Wave.wave_By := (expr26 - expr28);
        Wave.wave_Bz := (expr30 - expr32);
      |};
  |}.

Definition yWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let Ex_L := UL.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in
  let Ez_R := UR.(State.Ez) in
  let Bx_L := UL.(State.Bx) in
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in
  let Bz_R := UR.(State.Bz) in
  let c := P.(Parameters.c) in
  let expr1 := (Ex_R - Ex_L) in
  let expr2 := ((1 / 2 : R) * expr1) in
  let expr3 := (Rabs c) in
  let expr4 := (-(expr3)) in
  let expr5 := (expr4 + expr3) in
  let expr6 := ((1 / 2 : R) * (expr5 * expr1)) in
  let expr7 := (0 - 0) in
  let expr8 := (expr3 - expr4) in
  let expr9 := ((expr6 - expr7) / expr8) in
  let expr10 := (Ey_R - Ey_L) in
  let expr11 := ((1 / 2 : R) * expr10) in
  let expr12 := ((1 / 2 : R) * (expr5 * expr10)) in
  let expr13 := (c * c) in
  let expr14 := (expr13 * Bz_R) in
  let expr15 := (expr13 * Bz_L) in
  let expr16 := ((expr12 - (expr14 - expr15)) / expr8) in
  let expr17 := (Ez_R - Ez_L) in
  let expr18 := ((1 / 2 : R) * expr17) in
  let expr19 := ((1 / 2 : R) * (expr5 * expr17)) in
  let expr20 := ((expr19 - ((-((expr13 * By_R))) - (-((expr13 * By_L))))) / expr8) in
  let expr21 := (Bx_R - Bx_L) in
  let expr22 := ((1 / 2 : R) * expr21) in
  let expr23 := ((1 / 2 : R) * (expr5 * expr21)) in
  let expr24 := ((expr23 - expr7) / expr8) in
  let expr25 := (By_R - By_L) in
  let expr26 := ((1 / 2 : R) * expr25) in
  let expr27 := ((1 / 2 : R) * (expr5 * expr25)) in
  let expr28 := ((expr27 - ((-(Ez_R)) - (-(Ez_L)))) / expr8) in
  let expr29 := (Bz_R - Bz_L) in
  let expr30 := ((1 / 2 : R) * expr29) in
  let expr31 := ((1 / 2 : R) * (expr5 * expr29)) in
  let expr32 := ((expr31 - expr10) / expr8) in
  let expr33 := ((expr6 - ((-(expr14)) - (-(expr15)))) / expr8) in
  let expr34 := ((expr12 - expr7) / expr8) in
  let expr35 := ((expr19 - ((expr13 * Bx_R) - (expr13 * Bx_L))) / expr8) in
  let expr36 := ((expr23 - expr17) / expr8) in
  let expr37 := ((expr27 - expr7) / expr8) in
  let expr38 := ((expr31 - ((-(Ex_R)) - (-(Ex_L)))) / expr8) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_Ex := (expr2 + expr33);
        Wave.wave_Ey := (expr11 + expr34);
        Wave.wave_Ez := (expr18 + expr35);
        Wave.wave_Bx := (expr22 + expr36);
        Wave.wave_By := (expr26 + expr37);
        Wave.wave_Bz := (expr30 + expr38);
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_Ex := (expr2 - expr33);
        Wave.wave_Ey := (expr11 - expr34);
        Wave.wave_Ez := (expr18 - expr35);
        Wave.wave_Bx := (expr22 - expr36);
        Wave.wave_By := (expr26 - expr37);
        Wave.wave_Bz := (expr30 - expr38);
      |};
  |}.

Definition waves (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Waves2D.t :=
  {|
    Waves2D.xWaveFamily := xWaveFamilyExprs CL CR UL UR P;
    Waves2D.yWaveFamily := yWaveFamilyExprs CL CR UL UR P;
  |}.

Theorem xWaveConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Ex)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Ex)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Ey)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Ey)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Ez)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Ez)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Bx)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Bx)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_By)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_By)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Bz)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Bz)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem yWaveConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Ex)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Ex)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Ey)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Ey)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Ez)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Ez)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Bx)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Bx)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_By)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_By)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Bz)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Bz)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Module StateJump.
    Record t := mk {
          jump_Ex : R;
  jump_Ey : R;
  jump_Ez : R;
  jump_Bx : R;
  jump_By : R;
  jump_Bz : R;
    }.
End StateJump.

Module StateJumps2D.
    Record t := mk {
          xStateJump : StateJump.t;
  yStateJump : StateJump.t;
    }.
End StateJumps2D.

Definition xStateJumpExprs (UL : State.t) (UR : State.t) : StateJump.t :=
  let Ex_L := UL.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in
  let Ez_R := UR.(State.Ez) in
  let Bx_L := UL.(State.Bx) in
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in
  let Bz_R := UR.(State.Bz) in
  {|
    StateJump.jump_Ex := Ex_R - Ex_L;
    StateJump.jump_Ey := Ey_R - Ey_L;
    StateJump.jump_Ez := Ez_R - Ez_L;
    StateJump.jump_Bx := Bx_R - Bx_L;
    StateJump.jump_By := By_R - By_L;
    StateJump.jump_Bz := Bz_R - Bz_L;
  |}.

Definition yStateJumpExprs (UL : State.t) (UR : State.t) : StateJump.t :=
  let Ex_L := UL.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in
  let Ez_R := UR.(State.Ez) in
  let Bx_L := UL.(State.Bx) in
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in
  let Bz_R := UR.(State.Bz) in
  {|
    StateJump.jump_Ex := Ex_R - Ex_L;
    StateJump.jump_Ey := Ey_R - Ey_L;
    StateJump.jump_Ez := Ez_R - Ez_L;
    StateJump.jump_Bx := Bx_R - Bx_L;
    StateJump.jump_By := By_R - By_L;
    StateJump.jump_Bz := Bz_R - Bz_L;
  |}.

Definition stateJumps (UL : State.t) (UR : State.t) : StateJumps2D.t :=
  {|
    StateJumps2D.xStateJump := xStateJumpExprs UL UR;
    StateJumps2D.yStateJump := yStateJumpExprs UL UR;
  |}.

Module WaveSum.
    Record t := mk {
          wave_sum_Ex : R;
  wave_sum_Ey : R;
  wave_sum_Ez : R;
  wave_sum_Bx : R;
  wave_sum_By : R;
  wave_sum_Bz : R;
    }.
End WaveSum.

Module WaveSums2D.
    Record t := mk {
          xWaveSum : WaveSum.t;
  yWaveSum : WaveSum.t;
    }.
End WaveSums2D.

Definition xWaveSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSum.t :=
  {|
    WaveSum.wave_sum_Ex := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex);
    WaveSum.wave_sum_Ey := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey);
    WaveSum.wave_sum_Ez := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez);
    WaveSum.wave_sum_Bx := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx);
    WaveSum.wave_sum_By := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By);
    WaveSum.wave_sum_Bz := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz)
  |}.

Definition yWaveSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSum.t :=
  {|
    WaveSum.wave_sum_Ex := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex);
    WaveSum.wave_sum_Ey := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey);
    WaveSum.wave_sum_Ez := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez);
    WaveSum.wave_sum_Bx := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx);
    WaveSum.wave_sum_By := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By);
    WaveSum.wave_sum_Bz := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz)
  |}.

Definition waveSums (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSums2D.t :=
  {|
    WaveSums2D.xWaveSum := xWaveSumExprs CL CR UL UR P;
    WaveSums2D.yWaveSum := yWaveSumExprs CL CR UL UR P;
  |}.

Theorem xWaveJumpCondition (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) :
    ((xStateJumpExprs UL UR).(StateJump.jump_Ex) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Ex)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_Ey) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Ey)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_Ez) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Ez)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_Bx) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Bx)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_By) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_By)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_Bz) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Bz)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem yWaveJumpCondition (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) :
    ((yStateJumpExprs UL UR).(StateJump.jump_Ex) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Ex)) /\
    ((yStateJumpExprs UL UR).(StateJump.jump_Ey) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Ey)) /\
    ((yStateJumpExprs UL UR).(StateJump.jump_Ez) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Ez)) /\
    ((yStateJumpExprs UL UR).(StateJump.jump_Bx) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Bx)) /\
    ((yStateJumpExprs UL UR).(StateJump.jump_By) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_By)) /\
    ((yStateJumpExprs UL UR).(StateJump.jump_Bz) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Bz)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Module SpeedFamily.
    Record t := mk {
          speed1 : R;
  speed2 : R;
    }.
End SpeedFamily.

Module Speeds2D.
    Record t := mk {
          xSpeedFamily : SpeedFamily.t;
  ySpeedFamily : SpeedFamily.t;
    }.
End Speeds2D.

Definition xSpeedFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : SpeedFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let Ex_L := UL.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in
  let Ez_R := UR.(State.Ez) in
  let Bx_L := UL.(State.Bx) in
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in
  let Bz_R := UR.(State.Bz) in
  let c := P.(Parameters.c) in
  let expr1 := (Rabs c) in
  let expr2 := (-(expr1)) in
  {|
    SpeedFamily.speed1 := expr2;
    SpeedFamily.speed2 := expr1;
  |}.

Definition ySpeedFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : SpeedFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let Ex_L := UL.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in
  let Ez_R := UR.(State.Ez) in
  let Bx_L := UL.(State.Bx) in
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in
  let Bz_R := UR.(State.Bz) in
  let c := P.(Parameters.c) in
  let expr1 := (Rabs c) in
  let expr2 := (-(expr1)) in
  {|
    SpeedFamily.speed1 := expr2;
    SpeedFamily.speed2 := expr1;
  |}.

Definition speeds (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Speeds2D.t :=
  {|
    Speeds2D.xSpeedFamily := xSpeedFamilyExprs CL CR UL UR P;
    Speeds2D.ySpeedFamily := ySpeedFamilyExprs CL CR UL UR P;
  |}.

Module Fluctuation.
    Record t := mk {
          fluctuation_Ex : R;
  fluctuation_Ey : R;
  fluctuation_Ez : R;
  fluctuation_Bx : R;
  fluctuation_By : R;
  fluctuation_Bz : R;
    }.
End Fluctuation.

Module Fluctuations2D.
    Record t := mk {
          xFluctuation : Fluctuation.t;
  yFluctuation : Fluctuation.t;
    }.
End Fluctuations2D.

Definition xLeftFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_Ex := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ey := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ez := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bx := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_By := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bz := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition yLeftFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_Ex := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ey := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ez := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bx := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_By := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bz := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition xRightFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_Ex := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ey := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ez := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bx := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_By := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bz := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition yRightFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_Ex := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ey := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ez := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bx := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_By := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bz := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition leftFluctuations (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuations2D.t :=
  {|
    Fluctuations2D.xFluctuation := xLeftFluctuationExprs CL CR UL UR P;
    Fluctuations2D.yFluctuation := yLeftFluctuationExprs CL CR UL UR P;
  |}.

Definition rightFluctuations (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuations2D.t :=
  {|
    Fluctuations2D.xFluctuation := xRightFluctuationExprs CL CR UL UR P;
    Fluctuations2D.yFluctuation := yRightFluctuationExprs CL CR UL UR P;
  |}.

Theorem xLeftFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ex)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ey)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ez)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bx)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_By)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bz)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem yLeftFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ex)) = 0 /\
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ey)) = 0 /\
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ez)) = 0 /\
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bx)) = 0 /\
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_By)) = 0 /\
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bz)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem xRightFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ex)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ey)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ez)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bx)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_By)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bz)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Theorem yRightFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ex)) = 0 /\
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ey)) = 0 /\
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ez)) = 0 /\
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bx)) = 0 /\
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_By)) = 0 /\
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bz)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ]].
Qed.

Module FluxJump.
    Record t := mk {
          flux_jump_Ex : R;
  flux_jump_Ey : R;
  flux_jump_Ez : R;
  flux_jump_Bx : R;
  flux_jump_By : R;
  flux_jump_Bz : R;
    }.
End FluxJump.

Module FluxJumps2D.
    Record t := mk {
          xFluxJump : FluxJump.t;
  yFluxJump : FluxJump.t;
    }.
End FluxJumps2D.

Definition xFluxJumpExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluxJump.t :=
  {|
    FluxJump.flux_jump_Ex := (xFluxExprs CR P UR).(Flux.flux_Ex) - (xFluxExprs CL P UL).(Flux.flux_Ex);
    FluxJump.flux_jump_Ey := (xFluxExprs CR P UR).(Flux.flux_Ey) - (xFluxExprs CL P UL).(Flux.flux_Ey);
    FluxJump.flux_jump_Ez := (xFluxExprs CR P UR).(Flux.flux_Ez) - (xFluxExprs CL P UL).(Flux.flux_Ez);
    FluxJump.flux_jump_Bx := (xFluxExprs CR P UR).(Flux.flux_Bx) - (xFluxExprs CL P UL).(Flux.flux_Bx);
    FluxJump.flux_jump_By := (xFluxExprs CR P UR).(Flux.flux_By) - (xFluxExprs CL P UL).(Flux.flux_By);
    FluxJump.flux_jump_Bz := (xFluxExprs CR P UR).(Flux.flux_Bz) - (xFluxExprs CL P UL).(Flux.flux_Bz)
  |}.

Definition yFluxJumpExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluxJump.t :=
  {|
    FluxJump.flux_jump_Ex := (yFluxExprs CR P UR).(Flux.flux_Ex) - (yFluxExprs CL P UL).(Flux.flux_Ex);
    FluxJump.flux_jump_Ey := (yFluxExprs CR P UR).(Flux.flux_Ey) - (yFluxExprs CL P UL).(Flux.flux_Ey);
    FluxJump.flux_jump_Ez := (yFluxExprs CR P UR).(Flux.flux_Ez) - (yFluxExprs CL P UL).(Flux.flux_Ez);
    FluxJump.flux_jump_Bx := (yFluxExprs CR P UR).(Flux.flux_Bx) - (yFluxExprs CL P UL).(Flux.flux_Bx);
    FluxJump.flux_jump_By := (yFluxExprs CR P UR).(Flux.flux_By) - (yFluxExprs CL P UL).(Flux.flux_By);
    FluxJump.flux_jump_Bz := (yFluxExprs CR P UR).(Flux.flux_Bz) - (yFluxExprs CL P UL).(Flux.flux_Bz)
  |}.

Definition fluxJumps (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t): FluxJumps2D.t :=
  {|
    FluxJumps2D.xFluxJump := xFluxJumpExprs CL CR UL UR P;
    FluxJumps2D.yFluxJump := yFluxJumpExprs CL CR UL UR P;
  |}.

Module FluctuationSum.
    Record t := mk {
          fluctuation_sum_Ex : R;
  fluctuation_sum_Ey : R;
  fluctuation_sum_Ez : R;
  fluctuation_sum_Bx : R;
  fluctuation_sum_By : R;
  fluctuation_sum_Bz : R;
    }.
End FluctuationSum.

Module FluctuationSums2D.
    Record t := mk {
          xFluctuationSum : FluctuationSum.t;
  yFluctuationSum : FluctuationSum.t;
    }.
End FluctuationSums2D.

Definition xFluctuationSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSum.t :=
  {|
    FluctuationSum.fluctuation_sum_Ex := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ex) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ex);
    FluctuationSum.fluctuation_sum_Ey := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ey) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ey);
    FluctuationSum.fluctuation_sum_Ez := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ez) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ez);
    FluctuationSum.fluctuation_sum_Bx := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bx) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bx);
    FluctuationSum.fluctuation_sum_By := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_By) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_By);
    FluctuationSum.fluctuation_sum_Bz := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bz) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bz)
  |}.

Definition yFluctuationSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSum.t :=
  {|
    FluctuationSum.fluctuation_sum_Ex := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ex) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ex);
    FluctuationSum.fluctuation_sum_Ey := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ey) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ey);
    FluctuationSum.fluctuation_sum_Ez := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ez) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ez);
    FluctuationSum.fluctuation_sum_Bx := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bx) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bx);
    FluctuationSum.fluctuation_sum_By := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_By) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_By);
    FluctuationSum.fluctuation_sum_Bz := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bz) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bz)
  |}.

Definition fluctuationSums (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSums2D.t :=
  {|
    FluctuationSums2D.xFluctuationSum := xFluctuationSumExprs CL CR UL UR P;
    FluctuationSums2D.yFluctuationSum := yFluctuationSumExprs CL CR UL UR P;
  |}.

Lemma two_wave_flux_jump (sL sR J F w1 w2 : R) :
  sR - sL <> 0 ->
  w1 = (1 / 2) * J + ((1 / 2) * ((sL + sR) * J) - F) / (sR - sL) ->
  w2 = (1 / 2) * J - ((1 / 2) * ((sL + sR) * J) - F) / (sR - sL) ->
  F = w1 * sL + w2 * sR.
Proof. intros gap -> ->. field. exact gap. Qed.

Lemma Rinv_sym_gap (a : R) : / (a - - a) = (1 / 2) * / a.
Proof.
  replace (a - - a) with (2 * a) by ring.
  rewrite Rinv_mult. f_equal. field.
Qed.

Theorem xFluxConservative (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) (SpeedGapNondegenerate : (
      let x_L := CL.(Coordinates.x) in
      let x_R := CR.(Coordinates.x) in
      let y_L := CL.(Coordinates.y) in
      let y_R := CR.(Coordinates.y) in
      let Ex_L := UL.(State.Ex) in
      let Ex_R := UR.(State.Ex) in
      let Ey_L := UL.(State.Ey) in
      let Ey_R := UR.(State.Ey) in
      let Ez_L := UL.(State.Ez) in
      let Ez_R := UR.(State.Ez) in
      let Bx_L := UL.(State.Bx) in
      let Bx_R := UR.(State.Bx) in
      let By_L := UL.(State.By) in
      let By_R := UR.(State.By) in
      let Bz_L := UL.(State.Bz) in
      let Bz_R := UR.(State.Bz) in
      let c := P.(Parameters.c) in
      let expr1 := (Rabs c) in
      let expr2 := (-(expr1)) in
      (expr1 - expr2 <> 0))) :    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ex) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ex)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ey) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ey)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ez) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ez)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Bx) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Bx)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_By) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_By)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Bz) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Bz)).
Proof.
  set (sL := (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1));
  set (sR := (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2));
  assert (gap : (sR - sL <> 0)) by exact SpeedGapNondegenerate;
  assert (fluctuationSum : forall w1 w2 : R,
            w1 * Rmin sL 0 + w2 * Rmin sR 0 + (w1 * Rmax sL 0 + w2 * Rmax sR 0) = w1 * sL + w2 * sR) by (
            intros w1 w2;
            replace (Rmin sL 0) with (sL - Rmax sL 0) by (unfold Rmin, Rmax; destruct (Rle_dec sL 0); lra);
            replace (Rmin sR 0) with (sR - Rmax sR 0) by (unfold Rmin, Rmax; destruct (Rle_dec sR 0); lra);
            ring).
  repeat match goal with |- _  /\ _ => split end;
    [ transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Ex (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Ex Fluctuation.fluctuation_Ex];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Ey (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Ey Fluctuation.fluctuation_Ey];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Ez (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Ez Fluctuation.fluctuation_Ez];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Bx (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Bx Fluctuation.fluctuation_Bx];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_By (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_By Fluctuation.fluctuation_By];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Bz (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Bz Fluctuation.fluctuation_Bz];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz));
                    fold sL; fold sR; reflexivity ]
 ].
Qed.

Theorem yFluxConservative (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) (SpeedGapNondegenerate : (
      let x_L := CL.(Coordinates.x) in
      let x_R := CR.(Coordinates.x) in
      let y_L := CL.(Coordinates.y) in
      let y_R := CR.(Coordinates.y) in
      let Ex_L := UL.(State.Ex) in
      let Ex_R := UR.(State.Ex) in
      let Ey_L := UL.(State.Ey) in
      let Ey_R := UR.(State.Ey) in
      let Ez_L := UL.(State.Ez) in
      let Ez_R := UR.(State.Ez) in
      let Bx_L := UL.(State.Bx) in
      let Bx_R := UR.(State.Bx) in
      let By_L := UL.(State.By) in
      let By_R := UR.(State.By) in
      let Bz_L := UL.(State.Bz) in
      let Bz_R := UR.(State.Bz) in
      let c := P.(Parameters.c) in
      let expr1 := (Rabs c) in
      let expr2 := (-(expr1)) in
      (expr1 - expr2 <> 0))) :    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ex) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ex)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ey) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ey)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ez) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ez)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Bx) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Bx)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_By) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_By)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Bz) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Bz)).
Proof.
  set (sL := (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1));
  set (sR := (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2));
  assert (gap : (sR - sL <> 0)) by exact SpeedGapNondegenerate;
  assert (fluctuationSum : forall w1 w2 : R,
            w1 * Rmin sL 0 + w2 * Rmin sR 0 + (w1 * Rmax sL 0 + w2 * Rmax sR 0) = w1 * sL + w2 * sR) by (
            intros w1 w2;
            replace (Rmin sL 0) with (sL - Rmax sL 0) by (unfold Rmin, Rmax; destruct (Rle_dec sL 0); lra);
            replace (Rmin sR 0) with (sR - Rmax sR 0) by (unfold Rmin, Rmax; destruct (Rle_dec sR 0); lra);
            ring).
  repeat match goal with |- _  /\ _ => split end;
    [ transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Ex (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Ex Fluctuation.fluctuation_Ex];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Ey (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Ey Fluctuation.fluctuation_Ey];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Ez (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Ez Fluctuation.fluctuation_Ez];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Bx (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Bx Fluctuation.fluctuation_Bx];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_By (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_By Fluctuation.fluctuation_By];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Bz (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Bz Fluctuation.fluctuation_Bz];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz));
                    fold sL; fold sR; reflexivity ]
 ].
Qed.

End maxwell_2d_hll.

Module maxwell_2d_p2_modal_dg.

Import maxwell_2d.

Ltac add_new h :=
  let T := type of h in
  lazymatch goal with
  | _ : T |- _ => fail
  | _ => pose proof h
  end.

Ltac bound_h_family :=
  repeat match goal with
  | |- context[Rabs ?x] => add_new (Rabs_pos x)
  | _ : context[Rabs ?x] |- _ => add_new (Rabs_pos x)
  | |- context[Rmax ?x ?y] => add_new (Rmax_l x y) || add_new (Rmax_r x y)
  | _ : context[Rmax ?x ?y] |- _ => add_new (Rmax_l x y) || add_new (Rmax_r x y)
  | |- context[Rmin ?x ?y] => add_new (Rmin_l x y) || add_new (Rmin_r x y)
  | _ : context[Rmin ?x ?y] |- _  => add_new (Rmin_l x y) || add_new (Rmin_r x y)
  | |- context[sqrt ?x]  => add_new (sqrt_pos x)
  | _ : context[sqrt ?x] |- _ => add_new (sqrt_pos x)
  | |- context[sqrt ?x] =>
    lazymatch goal with
    | _ : 0 < sqrt x |- _ => fail
    | _ => assert (0 < sqrt x) by (apply sqrt_lt_R0; lra)
    end
  | _ : context[sqrt ?x] |- _ =>
    lazymatch goal with
    | _ : 0 < sqrt x |- _ => fail
    | _ => assert (0 < sqrt x) by (apply sqrt_lt_R0; lra)
    end
  end.

Ltac merge_inv_args :=
  unfold Rdiv;
  repeat match goal with
  | |- context [Rinv ?a] =>
      lazymatch a with IZR _ => fail | _ => idtac end;
      match goal with
      | |- context [Rinv ?b] =>
          tryif constr_eq a b then fail else idtac;
          lazymatch b with IZR _ => fail | _ => idtac end;
          replace (Rinv b) with (Rinv a) by (f_equal; ring)
      end
  end.

Ltac abstract_invs :=
  unfold Rdiv;
  repeat match goal with
  | |- context [Rinv ?t] =>
      lazymatch t with
      | IZR _ => fail
      | _ => let i := fresh "inv" in
             set (i := Rinv t) in *; clearbody i
      end
  end.

Module ModalState.
    Record t := mk {
          dg_state_Ex_0 : R;
  dg_state_Ex_1 : R;
  dg_state_Ex_2 : R;
  dg_state_Ex_3 : R;
  dg_state_Ex_4 : R;
  dg_state_Ex_5 : R;
  dg_state_Ex_6 : R;
  dg_state_Ex_7 : R;
  dg_state_Ex_8 : R;
  dg_state_Ey_0 : R;
  dg_state_Ey_1 : R;
  dg_state_Ey_2 : R;
  dg_state_Ey_3 : R;
  dg_state_Ey_4 : R;
  dg_state_Ey_5 : R;
  dg_state_Ey_6 : R;
  dg_state_Ey_7 : R;
  dg_state_Ey_8 : R;
  dg_state_Ez_0 : R;
  dg_state_Ez_1 : R;
  dg_state_Ez_2 : R;
  dg_state_Ez_3 : R;
  dg_state_Ez_4 : R;
  dg_state_Ez_5 : R;
  dg_state_Ez_6 : R;
  dg_state_Ez_7 : R;
  dg_state_Ez_8 : R;
  dg_state_Bx_0 : R;
  dg_state_Bx_1 : R;
  dg_state_Bx_2 : R;
  dg_state_Bx_3 : R;
  dg_state_Bx_4 : R;
  dg_state_Bx_5 : R;
  dg_state_Bx_6 : R;
  dg_state_Bx_7 : R;
  dg_state_Bx_8 : R;
  dg_state_By_0 : R;
  dg_state_By_1 : R;
  dg_state_By_2 : R;
  dg_state_By_3 : R;
  dg_state_By_4 : R;
  dg_state_By_5 : R;
  dg_state_By_6 : R;
  dg_state_By_7 : R;
  dg_state_By_8 : R;
  dg_state_Bz_0 : R;
  dg_state_Bz_1 : R;
  dg_state_Bz_2 : R;
  dg_state_Bz_3 : R;
  dg_state_Bz_4 : R;
  dg_state_Bz_5 : R;
  dg_state_Bz_6 : R;
  dg_state_Bz_7 : R;
  dg_state_Bz_8 : R;
    }.
End ModalState.

Module ModalBasis.
    Record t := mk {
          dg_basis_0 : R;
  dg_basis_1 : R;
  dg_basis_2 : R;
    }.
End ModalBasis.

Module ModalBasis2D.
    Record t := mk {
          xModalBasis : ModalBasis.t;
  yModalBasis : ModalBasis.t;
    }.
End ModalBasis2D.

Definition xModalBasisExprs (xi : R) : ModalBasis.t :=
  {|
    ModalBasis.dg_basis_0 := 1;
    ModalBasis.dg_basis_1 := xi;
    ModalBasis.dg_basis_2 := ((1 / 2 : R) * ((3 * xi * xi) - 1))
  |}.

Definition yModalBasisExprs (eta : R) : ModalBasis.t :=
  {|
    ModalBasis.dg_basis_0 := 1;
    ModalBasis.dg_basis_1 := eta;
    ModalBasis.dg_basis_2 := ((1 / 2 : R) * ((3 * eta * eta) - 1))
  |}.

Definition modalBasis (xi : R) (eta : R) : ModalBasis2D.t :=
  {|
    ModalBasis2D.xModalBasis := xModalBasisExprs xi;
    ModalBasis2D.yModalBasis := yModalBasisExprs eta;
  |}.

Module ModalReconstruction.
    Record t := mk {
          dg_reconstruction_Ex : R;
  dg_reconstruction_Ey : R;
  dg_reconstruction_Ez : R;
  dg_reconstruction_Bx : R;
  dg_reconstruction_By : R;
  dg_reconstruction_Bz : R;
    }.
End ModalReconstruction.

Module ModalReconstruction2D.
    Record t := mk {
          xModalReconstruction : ModalReconstruction.t;
  yModalReconstruction : ModalReconstruction.t;
    }.
End ModalReconstruction2D.

Definition xLeftModalReconstructionExprs (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let Ex_0 := U_DG.(ModalState.dg_state_Ex_0) in
  let Ex_1 := U_DG.(ModalState.dg_state_Ex_1) in
  let Ex_2 := U_DG.(ModalState.dg_state_Ex_2) in
  let Ex_3 := U_DG.(ModalState.dg_state_Ex_3) in
  let Ex_4 := U_DG.(ModalState.dg_state_Ex_4) in
  let Ex_5 := U_DG.(ModalState.dg_state_Ex_5) in
  let Ex_6 := U_DG.(ModalState.dg_state_Ex_6) in
  let Ex_7 := U_DG.(ModalState.dg_state_Ex_7) in
  let Ex_8 := U_DG.(ModalState.dg_state_Ex_8) in
  let Ey_0 := U_DG.(ModalState.dg_state_Ey_0) in
  let Ey_1 := U_DG.(ModalState.dg_state_Ey_1) in
  let Ey_2 := U_DG.(ModalState.dg_state_Ey_2) in
  let Ey_3 := U_DG.(ModalState.dg_state_Ey_3) in
  let Ey_4 := U_DG.(ModalState.dg_state_Ey_4) in
  let Ey_5 := U_DG.(ModalState.dg_state_Ey_5) in
  let Ey_6 := U_DG.(ModalState.dg_state_Ey_6) in
  let Ey_7 := U_DG.(ModalState.dg_state_Ey_7) in
  let Ey_8 := U_DG.(ModalState.dg_state_Ey_8) in
  let Ez_0 := U_DG.(ModalState.dg_state_Ez_0) in
  let Ez_1 := U_DG.(ModalState.dg_state_Ez_1) in
  let Ez_2 := U_DG.(ModalState.dg_state_Ez_2) in
  let Ez_3 := U_DG.(ModalState.dg_state_Ez_3) in
  let Ez_4 := U_DG.(ModalState.dg_state_Ez_4) in
  let Ez_5 := U_DG.(ModalState.dg_state_Ez_5) in
  let Ez_6 := U_DG.(ModalState.dg_state_Ez_6) in
  let Ez_7 := U_DG.(ModalState.dg_state_Ez_7) in
  let Ez_8 := U_DG.(ModalState.dg_state_Ez_8) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let Bx_3 := U_DG.(ModalState.dg_state_Bx_3) in
  let Bx_4 := U_DG.(ModalState.dg_state_Bx_4) in
  let Bx_5 := U_DG.(ModalState.dg_state_Bx_5) in
  let Bx_6 := U_DG.(ModalState.dg_state_Bx_6) in
  let Bx_7 := U_DG.(ModalState.dg_state_Bx_7) in
  let Bx_8 := U_DG.(ModalState.dg_state_Bx_8) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let By_3 := U_DG.(ModalState.dg_state_By_3) in
  let By_4 := U_DG.(ModalState.dg_state_By_4) in
  let By_5 := U_DG.(ModalState.dg_state_By_5) in
  let By_6 := U_DG.(ModalState.dg_state_By_6) in
  let By_7 := U_DG.(ModalState.dg_state_By_7) in
  let By_8 := U_DG.(ModalState.dg_state_By_8) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let Bz_3 := U_DG.(ModalState.dg_state_Bz_3) in
  let Bz_4 := U_DG.(ModalState.dg_state_Bz_4) in
  let Bz_5 := U_DG.(ModalState.dg_state_Bz_5) in
  let Bz_6 := U_DG.(ModalState.dg_state_Bz_6) in
  let Bz_7 := U_DG.(ModalState.dg_state_Bz_7) in
  let Bz_8 := U_DG.(ModalState.dg_state_Bz_8) in
  let c := P.(Parameters.c) in
  {|
    ModalReconstruction.dg_reconstruction_Ex := (((Ex_0 - Ex_1) + Ex_2) + (eta * ((Ex_3 - Ex_4) + Ex_5)) + (((1 / 2 : R)
      * ((3 * eta * eta) - 1)) * ((Ex_6 - Ex_7) + Ex_8)));
    ModalReconstruction.dg_reconstruction_Ey := (((Ey_0 - Ey_1) + Ey_2) + (eta * ((Ey_3 - Ey_4) + Ey_5)) + (((1 / 2 : R)
      * ((3 * eta * eta) - 1)) * ((Ey_6 - Ey_7) + Ey_8)));
    ModalReconstruction.dg_reconstruction_Ez := (((Ez_0 - Ez_1) + Ez_2) + (eta * ((Ez_3 - Ez_4) + Ez_5)) + (((1 / 2 : R)
      * ((3 * eta * eta) - 1)) * ((Ez_6 - Ez_7) + Ez_8)));
    ModalReconstruction.dg_reconstruction_Bx := (((Bx_0 - Bx_1) + Bx_2) + (eta * ((Bx_3 - Bx_4) + Bx_5)) + (((1 / 2 : R)
      * ((3 * eta * eta) - 1)) * ((Bx_6 - Bx_7) + Bx_8)));
    ModalReconstruction.dg_reconstruction_By := (((By_0 - By_1) + By_2) + (eta * ((By_3 - By_4) + By_5)) + (((1 / 2 : R)
      * ((3 * eta * eta) - 1)) * ((By_6 - By_7) + By_8)));
    ModalReconstruction.dg_reconstruction_Bz := (((Bz_0 - Bz_1) + Bz_2) + (eta * ((Bz_3 - Bz_4) + Bz_5)) + (((1 / 2 : R)
      * ((3 * eta * eta) - 1)) * ((Bz_6 - Bz_7) + Bz_8)))
  |}.

Definition yLeftModalReconstructionExprs (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let Ex_0 := U_DG.(ModalState.dg_state_Ex_0) in
  let Ex_1 := U_DG.(ModalState.dg_state_Ex_1) in
  let Ex_2 := U_DG.(ModalState.dg_state_Ex_2) in
  let Ex_3 := U_DG.(ModalState.dg_state_Ex_3) in
  let Ex_4 := U_DG.(ModalState.dg_state_Ex_4) in
  let Ex_5 := U_DG.(ModalState.dg_state_Ex_5) in
  let Ex_6 := U_DG.(ModalState.dg_state_Ex_6) in
  let Ex_7 := U_DG.(ModalState.dg_state_Ex_7) in
  let Ex_8 := U_DG.(ModalState.dg_state_Ex_8) in
  let Ey_0 := U_DG.(ModalState.dg_state_Ey_0) in
  let Ey_1 := U_DG.(ModalState.dg_state_Ey_1) in
  let Ey_2 := U_DG.(ModalState.dg_state_Ey_2) in
  let Ey_3 := U_DG.(ModalState.dg_state_Ey_3) in
  let Ey_4 := U_DG.(ModalState.dg_state_Ey_4) in
  let Ey_5 := U_DG.(ModalState.dg_state_Ey_5) in
  let Ey_6 := U_DG.(ModalState.dg_state_Ey_6) in
  let Ey_7 := U_DG.(ModalState.dg_state_Ey_7) in
  let Ey_8 := U_DG.(ModalState.dg_state_Ey_8) in
  let Ez_0 := U_DG.(ModalState.dg_state_Ez_0) in
  let Ez_1 := U_DG.(ModalState.dg_state_Ez_1) in
  let Ez_2 := U_DG.(ModalState.dg_state_Ez_2) in
  let Ez_3 := U_DG.(ModalState.dg_state_Ez_3) in
  let Ez_4 := U_DG.(ModalState.dg_state_Ez_4) in
  let Ez_5 := U_DG.(ModalState.dg_state_Ez_5) in
  let Ez_6 := U_DG.(ModalState.dg_state_Ez_6) in
  let Ez_7 := U_DG.(ModalState.dg_state_Ez_7) in
  let Ez_8 := U_DG.(ModalState.dg_state_Ez_8) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let Bx_3 := U_DG.(ModalState.dg_state_Bx_3) in
  let Bx_4 := U_DG.(ModalState.dg_state_Bx_4) in
  let Bx_5 := U_DG.(ModalState.dg_state_Bx_5) in
  let Bx_6 := U_DG.(ModalState.dg_state_Bx_6) in
  let Bx_7 := U_DG.(ModalState.dg_state_Bx_7) in
  let Bx_8 := U_DG.(ModalState.dg_state_Bx_8) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let By_3 := U_DG.(ModalState.dg_state_By_3) in
  let By_4 := U_DG.(ModalState.dg_state_By_4) in
  let By_5 := U_DG.(ModalState.dg_state_By_5) in
  let By_6 := U_DG.(ModalState.dg_state_By_6) in
  let By_7 := U_DG.(ModalState.dg_state_By_7) in
  let By_8 := U_DG.(ModalState.dg_state_By_8) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let Bz_3 := U_DG.(ModalState.dg_state_Bz_3) in
  let Bz_4 := U_DG.(ModalState.dg_state_Bz_4) in
  let Bz_5 := U_DG.(ModalState.dg_state_Bz_5) in
  let Bz_6 := U_DG.(ModalState.dg_state_Bz_6) in
  let Bz_7 := U_DG.(ModalState.dg_state_Bz_7) in
  let Bz_8 := U_DG.(ModalState.dg_state_Bz_8) in
  let c := P.(Parameters.c) in
  {|
    ModalReconstruction.dg_reconstruction_Ex := (((Ex_0 - Ex_3) + Ex_6) + (xi * ((Ex_1 - Ex_4) + Ex_7)) + (((1 / 2 : R)
      * ((3 * xi * xi) - 1)) * ((Ex_2 - Ex_5) + Ex_8)));
    ModalReconstruction.dg_reconstruction_Ey := (((Ey_0 - Ey_3) + Ey_6) + (xi * ((Ey_1 - Ey_4) + Ey_7)) + (((1 / 2 : R)
      * ((3 * xi * xi) - 1)) * ((Ey_2 - Ey_5) + Ey_8)));
    ModalReconstruction.dg_reconstruction_Ez := (((Ez_0 - Ez_3) + Ez_6) + (xi * ((Ez_1 - Ez_4) + Ez_7)) + (((1 / 2 : R)
      * ((3 * xi * xi) - 1)) * ((Ez_2 - Ez_5) + Ez_8)));
    ModalReconstruction.dg_reconstruction_Bx := (((Bx_0 - Bx_3) + Bx_6) + (xi * ((Bx_1 - Bx_4) + Bx_7)) + (((1 / 2 : R)
      * ((3 * xi * xi) - 1)) * ((Bx_2 - Bx_5) + Bx_8)));
    ModalReconstruction.dg_reconstruction_By := (((By_0 - By_3) + By_6) + (xi * ((By_1 - By_4) + By_7)) + (((1 / 2 : R)
      * ((3 * xi * xi) - 1)) * ((By_2 - By_5) + By_8)));
    ModalReconstruction.dg_reconstruction_Bz := (((Bz_0 - Bz_3) + Bz_6) + (xi * ((Bz_1 - Bz_4) + Bz_7)) + (((1 / 2 : R)
      * ((3 * xi * xi) - 1)) * ((Bz_2 - Bz_5) + Bz_8)))
  |}.

Definition xRightModalReconstructionExprs (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let Ex_0 := U_DG.(ModalState.dg_state_Ex_0) in
  let Ex_1 := U_DG.(ModalState.dg_state_Ex_1) in
  let Ex_2 := U_DG.(ModalState.dg_state_Ex_2) in
  let Ex_3 := U_DG.(ModalState.dg_state_Ex_3) in
  let Ex_4 := U_DG.(ModalState.dg_state_Ex_4) in
  let Ex_5 := U_DG.(ModalState.dg_state_Ex_5) in
  let Ex_6 := U_DG.(ModalState.dg_state_Ex_6) in
  let Ex_7 := U_DG.(ModalState.dg_state_Ex_7) in
  let Ex_8 := U_DG.(ModalState.dg_state_Ex_8) in
  let Ey_0 := U_DG.(ModalState.dg_state_Ey_0) in
  let Ey_1 := U_DG.(ModalState.dg_state_Ey_1) in
  let Ey_2 := U_DG.(ModalState.dg_state_Ey_2) in
  let Ey_3 := U_DG.(ModalState.dg_state_Ey_3) in
  let Ey_4 := U_DG.(ModalState.dg_state_Ey_4) in
  let Ey_5 := U_DG.(ModalState.dg_state_Ey_5) in
  let Ey_6 := U_DG.(ModalState.dg_state_Ey_6) in
  let Ey_7 := U_DG.(ModalState.dg_state_Ey_7) in
  let Ey_8 := U_DG.(ModalState.dg_state_Ey_8) in
  let Ez_0 := U_DG.(ModalState.dg_state_Ez_0) in
  let Ez_1 := U_DG.(ModalState.dg_state_Ez_1) in
  let Ez_2 := U_DG.(ModalState.dg_state_Ez_2) in
  let Ez_3 := U_DG.(ModalState.dg_state_Ez_3) in
  let Ez_4 := U_DG.(ModalState.dg_state_Ez_4) in
  let Ez_5 := U_DG.(ModalState.dg_state_Ez_5) in
  let Ez_6 := U_DG.(ModalState.dg_state_Ez_6) in
  let Ez_7 := U_DG.(ModalState.dg_state_Ez_7) in
  let Ez_8 := U_DG.(ModalState.dg_state_Ez_8) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let Bx_3 := U_DG.(ModalState.dg_state_Bx_3) in
  let Bx_4 := U_DG.(ModalState.dg_state_Bx_4) in
  let Bx_5 := U_DG.(ModalState.dg_state_Bx_5) in
  let Bx_6 := U_DG.(ModalState.dg_state_Bx_6) in
  let Bx_7 := U_DG.(ModalState.dg_state_Bx_7) in
  let Bx_8 := U_DG.(ModalState.dg_state_Bx_8) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let By_3 := U_DG.(ModalState.dg_state_By_3) in
  let By_4 := U_DG.(ModalState.dg_state_By_4) in
  let By_5 := U_DG.(ModalState.dg_state_By_5) in
  let By_6 := U_DG.(ModalState.dg_state_By_6) in
  let By_7 := U_DG.(ModalState.dg_state_By_7) in
  let By_8 := U_DG.(ModalState.dg_state_By_8) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let Bz_3 := U_DG.(ModalState.dg_state_Bz_3) in
  let Bz_4 := U_DG.(ModalState.dg_state_Bz_4) in
  let Bz_5 := U_DG.(ModalState.dg_state_Bz_5) in
  let Bz_6 := U_DG.(ModalState.dg_state_Bz_6) in
  let Bz_7 := U_DG.(ModalState.dg_state_Bz_7) in
  let Bz_8 := U_DG.(ModalState.dg_state_Bz_8) in
  let c := P.(Parameters.c) in
  {|
    ModalReconstruction.dg_reconstruction_Ex := (((Ex_0 + Ex_1) + Ex_2) + (eta * ((Ex_3 + Ex_4) + Ex_5)) + (((1 / 2 : R)
      * ((3 * eta * eta) - 1)) * ((Ex_6 + Ex_7) + Ex_8)));
    ModalReconstruction.dg_reconstruction_Ey := (((Ey_0 + Ey_1) + Ey_2) + (eta * ((Ey_3 + Ey_4) + Ey_5)) + (((1 / 2 : R)
      * ((3 * eta * eta) - 1)) * ((Ey_6 + Ey_7) + Ey_8)));
    ModalReconstruction.dg_reconstruction_Ez := (((Ez_0 + Ez_1) + Ez_2) + (eta * ((Ez_3 + Ez_4) + Ez_5)) + (((1 / 2 : R)
      * ((3 * eta * eta) - 1)) * ((Ez_6 + Ez_7) + Ez_8)));
    ModalReconstruction.dg_reconstruction_Bx := (((Bx_0 + Bx_1) + Bx_2) + (eta * ((Bx_3 + Bx_4) + Bx_5)) + (((1 / 2 : R)
      * ((3 * eta * eta) - 1)) * ((Bx_6 + Bx_7) + Bx_8)));
    ModalReconstruction.dg_reconstruction_By := (((By_0 + By_1) + By_2) + (eta * ((By_3 + By_4) + By_5)) + (((1 / 2 : R)
      * ((3 * eta * eta) - 1)) * ((By_6 + By_7) + By_8)));
    ModalReconstruction.dg_reconstruction_Bz := (((Bz_0 + Bz_1) + Bz_2) + (eta * ((Bz_3 + Bz_4) + Bz_5)) + (((1 / 2 : R)
      * ((3 * eta * eta) - 1)) * ((Bz_6 + Bz_7) + Bz_8)))
  |}.

Definition yRightModalReconstructionExprs (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let Ex_0 := U_DG.(ModalState.dg_state_Ex_0) in
  let Ex_1 := U_DG.(ModalState.dg_state_Ex_1) in
  let Ex_2 := U_DG.(ModalState.dg_state_Ex_2) in
  let Ex_3 := U_DG.(ModalState.dg_state_Ex_3) in
  let Ex_4 := U_DG.(ModalState.dg_state_Ex_4) in
  let Ex_5 := U_DG.(ModalState.dg_state_Ex_5) in
  let Ex_6 := U_DG.(ModalState.dg_state_Ex_6) in
  let Ex_7 := U_DG.(ModalState.dg_state_Ex_7) in
  let Ex_8 := U_DG.(ModalState.dg_state_Ex_8) in
  let Ey_0 := U_DG.(ModalState.dg_state_Ey_0) in
  let Ey_1 := U_DG.(ModalState.dg_state_Ey_1) in
  let Ey_2 := U_DG.(ModalState.dg_state_Ey_2) in
  let Ey_3 := U_DG.(ModalState.dg_state_Ey_3) in
  let Ey_4 := U_DG.(ModalState.dg_state_Ey_4) in
  let Ey_5 := U_DG.(ModalState.dg_state_Ey_5) in
  let Ey_6 := U_DG.(ModalState.dg_state_Ey_6) in
  let Ey_7 := U_DG.(ModalState.dg_state_Ey_7) in
  let Ey_8 := U_DG.(ModalState.dg_state_Ey_8) in
  let Ez_0 := U_DG.(ModalState.dg_state_Ez_0) in
  let Ez_1 := U_DG.(ModalState.dg_state_Ez_1) in
  let Ez_2 := U_DG.(ModalState.dg_state_Ez_2) in
  let Ez_3 := U_DG.(ModalState.dg_state_Ez_3) in
  let Ez_4 := U_DG.(ModalState.dg_state_Ez_4) in
  let Ez_5 := U_DG.(ModalState.dg_state_Ez_5) in
  let Ez_6 := U_DG.(ModalState.dg_state_Ez_6) in
  let Ez_7 := U_DG.(ModalState.dg_state_Ez_7) in
  let Ez_8 := U_DG.(ModalState.dg_state_Ez_8) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let Bx_3 := U_DG.(ModalState.dg_state_Bx_3) in
  let Bx_4 := U_DG.(ModalState.dg_state_Bx_4) in
  let Bx_5 := U_DG.(ModalState.dg_state_Bx_5) in
  let Bx_6 := U_DG.(ModalState.dg_state_Bx_6) in
  let Bx_7 := U_DG.(ModalState.dg_state_Bx_7) in
  let Bx_8 := U_DG.(ModalState.dg_state_Bx_8) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let By_3 := U_DG.(ModalState.dg_state_By_3) in
  let By_4 := U_DG.(ModalState.dg_state_By_4) in
  let By_5 := U_DG.(ModalState.dg_state_By_5) in
  let By_6 := U_DG.(ModalState.dg_state_By_6) in
  let By_7 := U_DG.(ModalState.dg_state_By_7) in
  let By_8 := U_DG.(ModalState.dg_state_By_8) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let Bz_3 := U_DG.(ModalState.dg_state_Bz_3) in
  let Bz_4 := U_DG.(ModalState.dg_state_Bz_4) in
  let Bz_5 := U_DG.(ModalState.dg_state_Bz_5) in
  let Bz_6 := U_DG.(ModalState.dg_state_Bz_6) in
  let Bz_7 := U_DG.(ModalState.dg_state_Bz_7) in
  let Bz_8 := U_DG.(ModalState.dg_state_Bz_8) in
  let c := P.(Parameters.c) in
  {|
    ModalReconstruction.dg_reconstruction_Ex := (((Ex_0 + Ex_3) + Ex_6) + (xi * ((Ex_1 + Ex_4) + Ex_7)) + (((1 / 2 : R)
      * ((3 * xi * xi) - 1)) * ((Ex_2 + Ex_5) + Ex_8)));
    ModalReconstruction.dg_reconstruction_Ey := (((Ey_0 + Ey_3) + Ey_6) + (xi * ((Ey_1 + Ey_4) + Ey_7)) + (((1 / 2 : R)
      * ((3 * xi * xi) - 1)) * ((Ey_2 + Ey_5) + Ey_8)));
    ModalReconstruction.dg_reconstruction_Ez := (((Ez_0 + Ez_3) + Ez_6) + (xi * ((Ez_1 + Ez_4) + Ez_7)) + (((1 / 2 : R)
      * ((3 * xi * xi) - 1)) * ((Ez_2 + Ez_5) + Ez_8)));
    ModalReconstruction.dg_reconstruction_Bx := (((Bx_0 + Bx_3) + Bx_6) + (xi * ((Bx_1 + Bx_4) + Bx_7)) + (((1 / 2 : R)
      * ((3 * xi * xi) - 1)) * ((Bx_2 + Bx_5) + Bx_8)));
    ModalReconstruction.dg_reconstruction_By := (((By_0 + By_3) + By_6) + (xi * ((By_1 + By_4) + By_7)) + (((1 / 2 : R)
      * ((3 * xi * xi) - 1)) * ((By_2 + By_5) + By_8)));
    ModalReconstruction.dg_reconstruction_Bz := (((Bz_0 + Bz_3) + Bz_6) + (xi * ((Bz_1 + Bz_4) + Bz_7)) + (((1 / 2 : R)
      * ((3 * xi * xi) - 1)) * ((Bz_2 + Bz_5) + Bz_8)))
  |}.

Definition leftModalReconstruction (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction2D.t :=
  {|
    ModalReconstruction2D.xModalReconstruction := xLeftModalReconstructionExprs xi eta C P U_DG;
    ModalReconstruction2D.yModalReconstruction := yLeftModalReconstructionExprs xi eta C P U_DG
  |}.

Definition rightModalReconstruction (xi : R) (eta : R) (C : Coordinates.t) (P : Parameters.t)
    (U_DG : ModalState.t) : ModalReconstruction2D.t :=
  {|
    ModalReconstruction2D.xModalReconstruction := xRightModalReconstructionExprs xi eta C P U_DG;
    ModalReconstruction2D.yModalReconstruction := yRightModalReconstructionExprs xi eta C P U_DG
  |}.

Theorem xLeftModalReconstructionConsistent (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Ex_0 := U.(State.Ex);
        ModalState.dg_state_Ex_1 := 0;
        ModalState.dg_state_Ex_2 := 0;
        ModalState.dg_state_Ex_3 := 0;
        ModalState.dg_state_Ex_4 := 0;
        ModalState.dg_state_Ex_5 := 0;
        ModalState.dg_state_Ex_6 := 0;
        ModalState.dg_state_Ex_7 := 0;
        ModalState.dg_state_Ex_8 := 0;
        ModalState.dg_state_Ey_0 := U.(State.Ey);
        ModalState.dg_state_Ey_1 := 0;
        ModalState.dg_state_Ey_2 := 0;
        ModalState.dg_state_Ey_3 := 0;
        ModalState.dg_state_Ey_4 := 0;
        ModalState.dg_state_Ey_5 := 0;
        ModalState.dg_state_Ey_6 := 0;
        ModalState.dg_state_Ey_7 := 0;
        ModalState.dg_state_Ey_8 := 0;
        ModalState.dg_state_Ez_0 := U.(State.Ez);
        ModalState.dg_state_Ez_1 := 0;
        ModalState.dg_state_Ez_2 := 0;
        ModalState.dg_state_Ez_3 := 0;
        ModalState.dg_state_Ez_4 := 0;
        ModalState.dg_state_Ez_5 := 0;
        ModalState.dg_state_Ez_6 := 0;
        ModalState.dg_state_Ez_7 := 0;
        ModalState.dg_state_Ez_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
      |} in
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ex)) = U.(State.Ex) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ey)) = U.(State.Ey) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ez)) = U.(State.Ez) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] ].
Qed.

Theorem yLeftModalReconstructionConsistent (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Ex_0 := U.(State.Ex);
        ModalState.dg_state_Ex_1 := 0;
        ModalState.dg_state_Ex_2 := 0;
        ModalState.dg_state_Ex_3 := 0;
        ModalState.dg_state_Ex_4 := 0;
        ModalState.dg_state_Ex_5 := 0;
        ModalState.dg_state_Ex_6 := 0;
        ModalState.dg_state_Ex_7 := 0;
        ModalState.dg_state_Ex_8 := 0;
        ModalState.dg_state_Ey_0 := U.(State.Ey);
        ModalState.dg_state_Ey_1 := 0;
        ModalState.dg_state_Ey_2 := 0;
        ModalState.dg_state_Ey_3 := 0;
        ModalState.dg_state_Ey_4 := 0;
        ModalState.dg_state_Ey_5 := 0;
        ModalState.dg_state_Ey_6 := 0;
        ModalState.dg_state_Ey_7 := 0;
        ModalState.dg_state_Ey_8 := 0;
        ModalState.dg_state_Ez_0 := U.(State.Ez);
        ModalState.dg_state_Ez_1 := 0;
        ModalState.dg_state_Ez_2 := 0;
        ModalState.dg_state_Ez_3 := 0;
        ModalState.dg_state_Ez_4 := 0;
        ModalState.dg_state_Ez_5 := 0;
        ModalState.dg_state_Ez_6 := 0;
        ModalState.dg_state_Ez_7 := 0;
        ModalState.dg_state_Ez_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
      |} in
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ex)) = U.(State.Ex) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ey)) = U.(State.Ey) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ez)) = U.(State.Ez) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] ].
Qed.

Theorem xRightModalReconstructionConsistent (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Ex_0 := U.(State.Ex);
        ModalState.dg_state_Ex_1 := 0;
        ModalState.dg_state_Ex_2 := 0;
        ModalState.dg_state_Ex_3 := 0;
        ModalState.dg_state_Ex_4 := 0;
        ModalState.dg_state_Ex_5 := 0;
        ModalState.dg_state_Ex_6 := 0;
        ModalState.dg_state_Ex_7 := 0;
        ModalState.dg_state_Ex_8 := 0;
        ModalState.dg_state_Ey_0 := U.(State.Ey);
        ModalState.dg_state_Ey_1 := 0;
        ModalState.dg_state_Ey_2 := 0;
        ModalState.dg_state_Ey_3 := 0;
        ModalState.dg_state_Ey_4 := 0;
        ModalState.dg_state_Ey_5 := 0;
        ModalState.dg_state_Ey_6 := 0;
        ModalState.dg_state_Ey_7 := 0;
        ModalState.dg_state_Ey_8 := 0;
        ModalState.dg_state_Ez_0 := U.(State.Ez);
        ModalState.dg_state_Ez_1 := 0;
        ModalState.dg_state_Ez_2 := 0;
        ModalState.dg_state_Ez_3 := 0;
        ModalState.dg_state_Ez_4 := 0;
        ModalState.dg_state_Ez_5 := 0;
        ModalState.dg_state_Ez_6 := 0;
        ModalState.dg_state_Ez_7 := 0;
        ModalState.dg_state_Ez_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
      |} in
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ex)) = U.(State.Ex) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ey)) = U.(State.Ey) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ez)) = U.(State.Ez) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] ].
Qed.

Theorem yRightModalReconstructionConsistent (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Ex_0 := U.(State.Ex);
        ModalState.dg_state_Ex_1 := 0;
        ModalState.dg_state_Ex_2 := 0;
        ModalState.dg_state_Ex_3 := 0;
        ModalState.dg_state_Ex_4 := 0;
        ModalState.dg_state_Ex_5 := 0;
        ModalState.dg_state_Ex_6 := 0;
        ModalState.dg_state_Ex_7 := 0;
        ModalState.dg_state_Ex_8 := 0;
        ModalState.dg_state_Ey_0 := U.(State.Ey);
        ModalState.dg_state_Ey_1 := 0;
        ModalState.dg_state_Ey_2 := 0;
        ModalState.dg_state_Ey_3 := 0;
        ModalState.dg_state_Ey_4 := 0;
        ModalState.dg_state_Ey_5 := 0;
        ModalState.dg_state_Ey_6 := 0;
        ModalState.dg_state_Ey_7 := 0;
        ModalState.dg_state_Ey_8 := 0;
        ModalState.dg_state_Ez_0 := U.(State.Ez);
        ModalState.dg_state_Ez_1 := 0;
        ModalState.dg_state_Ez_2 := 0;
        ModalState.dg_state_Ez_3 := 0;
        ModalState.dg_state_Ez_4 := 0;
        ModalState.dg_state_Ez_5 := 0;
        ModalState.dg_state_Ez_6 := 0;
        ModalState.dg_state_Ez_7 := 0;
        ModalState.dg_state_Ez_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
      |} in
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ex)) = U.(State.Ex) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ey)) = U.(State.Ey) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ez)) = U.(State.Ez) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] ].
Qed.

Theorem xLeftModalReconstructionLinearityPreservation (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) (D : R) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Ex_0 := U.(State.Ex);
        ModalState.dg_state_Ex_1 := D;
        ModalState.dg_state_Ex_2 := 0;
        ModalState.dg_state_Ex_3 := 0;
        ModalState.dg_state_Ex_4 := 0;
        ModalState.dg_state_Ex_5 := 0;
        ModalState.dg_state_Ex_6 := 0;
        ModalState.dg_state_Ex_7 := 0;
        ModalState.dg_state_Ex_8 := 0;
        ModalState.dg_state_Ey_0 := U.(State.Ey);
        ModalState.dg_state_Ey_1 := D;
        ModalState.dg_state_Ey_2 := 0;
        ModalState.dg_state_Ey_3 := 0;
        ModalState.dg_state_Ey_4 := 0;
        ModalState.dg_state_Ey_5 := 0;
        ModalState.dg_state_Ey_6 := 0;
        ModalState.dg_state_Ey_7 := 0;
        ModalState.dg_state_Ey_8 := 0;
        ModalState.dg_state_Ez_0 := U.(State.Ez);
        ModalState.dg_state_Ez_1 := D;
        ModalState.dg_state_Ez_2 := 0;
        ModalState.dg_state_Ez_3 := 0;
        ModalState.dg_state_Ez_4 := 0;
        ModalState.dg_state_Ez_5 := 0;
        ModalState.dg_state_Ez_6 := 0;
        ModalState.dg_state_Ez_7 := 0;
        ModalState.dg_state_Ez_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := D;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := D;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := D;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
      |} in
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ex)) = U.(State.Ex) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ey)) = U.(State.Ey) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ez)) = U.(State.Ez) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) - D.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Theorem yLeftModalReconstructionLinearityPreservation (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) (D : R) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Ex_0 := U.(State.Ex);
        ModalState.dg_state_Ex_1 := 0;
        ModalState.dg_state_Ex_2 := 0;
        ModalState.dg_state_Ex_3 := D;
        ModalState.dg_state_Ex_4 := 0;
        ModalState.dg_state_Ex_5 := 0;
        ModalState.dg_state_Ex_6 := 0;
        ModalState.dg_state_Ex_7 := 0;
        ModalState.dg_state_Ex_8 := 0;
        ModalState.dg_state_Ey_0 := U.(State.Ey);
        ModalState.dg_state_Ey_1 := 0;
        ModalState.dg_state_Ey_2 := 0;
        ModalState.dg_state_Ey_3 := D;
        ModalState.dg_state_Ey_4 := 0;
        ModalState.dg_state_Ey_5 := 0;
        ModalState.dg_state_Ey_6 := 0;
        ModalState.dg_state_Ey_7 := 0;
        ModalState.dg_state_Ey_8 := 0;
        ModalState.dg_state_Ez_0 := U.(State.Ez);
        ModalState.dg_state_Ez_1 := 0;
        ModalState.dg_state_Ez_2 := 0;
        ModalState.dg_state_Ez_3 := D;
        ModalState.dg_state_Ez_4 := 0;
        ModalState.dg_state_Ez_5 := 0;
        ModalState.dg_state_Ez_6 := 0;
        ModalState.dg_state_Ez_7 := 0;
        ModalState.dg_state_Ez_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := D;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := D;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := D;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
      |} in
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ex)) = U.(State.Ex) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ey)) = U.(State.Ey) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ez)) = U.(State.Ez) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) - D.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Theorem xRightModalReconstructionLinearityPreservation (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) (D : R):
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Ex_0 := U.(State.Ex);
        ModalState.dg_state_Ex_1 := D;
        ModalState.dg_state_Ex_2 := 0;
        ModalState.dg_state_Ex_3 := 0;
        ModalState.dg_state_Ex_4 := 0;
        ModalState.dg_state_Ex_5 := 0;
        ModalState.dg_state_Ex_6 := 0;
        ModalState.dg_state_Ex_7 := 0;
        ModalState.dg_state_Ex_8 := 0;
        ModalState.dg_state_Ey_0 := U.(State.Ey);
        ModalState.dg_state_Ey_1 := D;
        ModalState.dg_state_Ey_2 := 0;
        ModalState.dg_state_Ey_3 := 0;
        ModalState.dg_state_Ey_4 := 0;
        ModalState.dg_state_Ey_5 := 0;
        ModalState.dg_state_Ey_6 := 0;
        ModalState.dg_state_Ey_7 := 0;
        ModalState.dg_state_Ey_8 := 0;
        ModalState.dg_state_Ez_0 := U.(State.Ez);
        ModalState.dg_state_Ez_1 := D;
        ModalState.dg_state_Ez_2 := 0;
        ModalState.dg_state_Ez_3 := 0;
        ModalState.dg_state_Ez_4 := 0;
        ModalState.dg_state_Ez_5 := 0;
        ModalState.dg_state_Ez_6 := 0;
        ModalState.dg_state_Ez_7 := 0;
        ModalState.dg_state_Ez_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := D;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := D;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := D;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
      |} in
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ex)) = U.(State.Ex) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ey)) = U.(State.Ey) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ez)) = U.(State.Ez) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) + D.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Theorem yRightModalReconstructionLinearityPreservation (xi : R) (eta : R) (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) (D : R):
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Ex_0 := U.(State.Ex);
        ModalState.dg_state_Ex_1 := 0;
        ModalState.dg_state_Ex_2 := 0;
        ModalState.dg_state_Ex_3 := D;
        ModalState.dg_state_Ex_4 := 0;
        ModalState.dg_state_Ex_5 := 0;
        ModalState.dg_state_Ex_6 := 0;
        ModalState.dg_state_Ex_7 := 0;
        ModalState.dg_state_Ex_8 := 0;
        ModalState.dg_state_Ey_0 := U.(State.Ey);
        ModalState.dg_state_Ey_1 := 0;
        ModalState.dg_state_Ey_2 := 0;
        ModalState.dg_state_Ey_3 := D;
        ModalState.dg_state_Ey_4 := 0;
        ModalState.dg_state_Ey_5 := 0;
        ModalState.dg_state_Ey_6 := 0;
        ModalState.dg_state_Ey_7 := 0;
        ModalState.dg_state_Ey_8 := 0;
        ModalState.dg_state_Ez_0 := U.(State.Ez);
        ModalState.dg_state_Ez_1 := 0;
        ModalState.dg_state_Ez_2 := 0;
        ModalState.dg_state_Ez_3 := D;
        ModalState.dg_state_Ez_4 := 0;
        ModalState.dg_state_Ez_5 := 0;
        ModalState.dg_state_Ez_6 := 0;
        ModalState.dg_state_Ez_7 := 0;
        ModalState.dg_state_Ez_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := D;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := D;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := D;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
      |} in
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ex)) = U.(State.Ex) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ey)) = U.(State.Ey) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ez)) = U.(State.Ez) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) + D.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Module VolumeIntegral.
    Record t := mk {
          dg_volume_integral_Ex_0 : R;
  dg_volume_integral_Ex_1 : R;
  dg_volume_integral_Ex_2 : R;
  dg_volume_integral_Ex_3 : R;
  dg_volume_integral_Ex_4 : R;
  dg_volume_integral_Ex_5 : R;
  dg_volume_integral_Ex_6 : R;
  dg_volume_integral_Ex_7 : R;
  dg_volume_integral_Ex_8 : R;
  dg_volume_integral_Ey_0 : R;
  dg_volume_integral_Ey_1 : R;
  dg_volume_integral_Ey_2 : R;
  dg_volume_integral_Ey_3 : R;
  dg_volume_integral_Ey_4 : R;
  dg_volume_integral_Ey_5 : R;
  dg_volume_integral_Ey_6 : R;
  dg_volume_integral_Ey_7 : R;
  dg_volume_integral_Ey_8 : R;
  dg_volume_integral_Ez_0 : R;
  dg_volume_integral_Ez_1 : R;
  dg_volume_integral_Ez_2 : R;
  dg_volume_integral_Ez_3 : R;
  dg_volume_integral_Ez_4 : R;
  dg_volume_integral_Ez_5 : R;
  dg_volume_integral_Ez_6 : R;
  dg_volume_integral_Ez_7 : R;
  dg_volume_integral_Ez_8 : R;
  dg_volume_integral_Bx_0 : R;
  dg_volume_integral_Bx_1 : R;
  dg_volume_integral_Bx_2 : R;
  dg_volume_integral_Bx_3 : R;
  dg_volume_integral_Bx_4 : R;
  dg_volume_integral_Bx_5 : R;
  dg_volume_integral_Bx_6 : R;
  dg_volume_integral_Bx_7 : R;
  dg_volume_integral_Bx_8 : R;
  dg_volume_integral_By_0 : R;
  dg_volume_integral_By_1 : R;
  dg_volume_integral_By_2 : R;
  dg_volume_integral_By_3 : R;
  dg_volume_integral_By_4 : R;
  dg_volume_integral_By_5 : R;
  dg_volume_integral_By_6 : R;
  dg_volume_integral_By_7 : R;
  dg_volume_integral_By_8 : R;
  dg_volume_integral_Bz_0 : R;
  dg_volume_integral_Bz_1 : R;
  dg_volume_integral_Bz_2 : R;
  dg_volume_integral_Bz_3 : R;
  dg_volume_integral_Bz_4 : R;
  dg_volume_integral_Bz_5 : R;
  dg_volume_integral_Bz_6 : R;
  dg_volume_integral_Bz_7 : R;
  dg_volume_integral_Bz_8 : R;
    }.
End VolumeIntegral.

Module VolumeIntegral2D.
    Record t := mk {
          xVolumeIntegral : VolumeIntegral.t;
  yVolumeIntegral : VolumeIntegral.t;
    }.
End VolumeIntegral2D.

Definition xVolumeIntegralExprs (C : Coordinates.t) (P : Parameters.t) (U_DG : ModalState.t) : VolumeIntegral.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let Ex_0 := U_DG.(ModalState.dg_state_Ex_0) in
  let Ex_1 := U_DG.(ModalState.dg_state_Ex_1) in
  let Ex_2 := U_DG.(ModalState.dg_state_Ex_2) in
  let Ex_3 := U_DG.(ModalState.dg_state_Ex_3) in
  let Ex_4 := U_DG.(ModalState.dg_state_Ex_4) in
  let Ex_5 := U_DG.(ModalState.dg_state_Ex_5) in
  let Ex_6 := U_DG.(ModalState.dg_state_Ex_6) in
  let Ex_7 := U_DG.(ModalState.dg_state_Ex_7) in
  let Ex_8 := U_DG.(ModalState.dg_state_Ex_8) in
  let Ey_0 := U_DG.(ModalState.dg_state_Ey_0) in
  let Ey_1 := U_DG.(ModalState.dg_state_Ey_1) in
  let Ey_2 := U_DG.(ModalState.dg_state_Ey_2) in
  let Ey_3 := U_DG.(ModalState.dg_state_Ey_3) in
  let Ey_4 := U_DG.(ModalState.dg_state_Ey_4) in
  let Ey_5 := U_DG.(ModalState.dg_state_Ey_5) in
  let Ey_6 := U_DG.(ModalState.dg_state_Ey_6) in
  let Ey_7 := U_DG.(ModalState.dg_state_Ey_7) in
  let Ey_8 := U_DG.(ModalState.dg_state_Ey_8) in
  let Ez_0 := U_DG.(ModalState.dg_state_Ez_0) in
  let Ez_1 := U_DG.(ModalState.dg_state_Ez_1) in
  let Ez_2 := U_DG.(ModalState.dg_state_Ez_2) in
  let Ez_3 := U_DG.(ModalState.dg_state_Ez_3) in
  let Ez_4 := U_DG.(ModalState.dg_state_Ez_4) in
  let Ez_5 := U_DG.(ModalState.dg_state_Ez_5) in
  let Ez_6 := U_DG.(ModalState.dg_state_Ez_6) in
  let Ez_7 := U_DG.(ModalState.dg_state_Ez_7) in
  let Ez_8 := U_DG.(ModalState.dg_state_Ez_8) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let Bx_3 := U_DG.(ModalState.dg_state_Bx_3) in
  let Bx_4 := U_DG.(ModalState.dg_state_Bx_4) in
  let Bx_5 := U_DG.(ModalState.dg_state_Bx_5) in
  let Bx_6 := U_DG.(ModalState.dg_state_Bx_6) in
  let Bx_7 := U_DG.(ModalState.dg_state_Bx_7) in
  let Bx_8 := U_DG.(ModalState.dg_state_Bx_8) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let By_3 := U_DG.(ModalState.dg_state_By_3) in
  let By_4 := U_DG.(ModalState.dg_state_By_4) in
  let By_5 := U_DG.(ModalState.dg_state_By_5) in
  let By_6 := U_DG.(ModalState.dg_state_By_6) in
  let By_7 := U_DG.(ModalState.dg_state_By_7) in
  let By_8 := U_DG.(ModalState.dg_state_By_8) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let Bz_3 := U_DG.(ModalState.dg_state_Bz_3) in
  let Bz_4 := U_DG.(ModalState.dg_state_Bz_4) in
  let Bz_5 := U_DG.(ModalState.dg_state_Bz_5) in
  let Bz_6 := U_DG.(ModalState.dg_state_Bz_6) in
  let Bz_7 := U_DG.(ModalState.dg_state_Bz_7) in
  let Bz_8 := U_DG.(ModalState.dg_state_Bz_8) in
  let c := P.(Parameters.c) in
  let expr1 := (5 / 9) in
  let expr2 := (c * c) in
  let expr3 := (sqrt (3 / 5)) in
  let expr4 := (-(expr3)) in
  let expr5 := (Bz_1 * expr4) in
  let expr6 := (Bz_2 * (2 / 5 : R)) in
  let expr7 := (Bz_3 * expr4) in
  let expr8 := (Bz_5 * (2 / 5 : R) * expr4) in
  let expr9 := (Bz_6 * (2 / 5 : R)) in
  let expr10 := (Bz_7 * expr4 * (2 / 5 : R)) in
  let expr11 := (Bz_8 * (2 / 5 : R) * (2 / 5 : R)) in
  let expr12 := (expr2 * (Bz_0 + expr5 + expr6 + expr7 + (Bz_4 * expr4 * expr4) + expr8 + expr9 + expr10 + expr11)) in
  let expr13 := (8 / 9) in
  let expr14 := (Bz_2 * (-1 / 2 : R)) in
  let expr15 := (Bz_8 * (-1 / 2 : R) * (2 / 5 : R)) in
  let expr16 := (expr2 * (Bz_0 + expr14 + expr7 + (Bz_5 * (-1 / 2 : R) * expr4) + expr9 + expr15)) in
  let expr17 := (Bz_1 * expr3) in
  let expr18 := (Bz_7 * expr3 * (2 / 5 : R)) in
  let expr19 := (expr2 * (Bz_0 + expr17 + expr6 + expr7 + (Bz_4 * expr3 * expr4) + expr8 + expr9 + expr18 + expr11)) in
  let expr20 := (Bz_6 * (-1 / 2 : R)) in
  let expr21 := (Bz_8 * (2 / 5 : R) * (-1 / 2 : R)) in
  let expr22 := (expr2 * (Bz_0 + expr5 + expr6 + expr20 + (Bz_7 * expr4 * (-1 / 2 : R)) + expr21)) in
  let expr23 := (expr2 * (Bz_0 + expr14 + expr20 + (Bz_8 * (-1 / 2 : R) * (-1 / 2 : R)))) in
  let expr24 := (expr2 * (Bz_0 + expr17 + expr6 + expr20 + (Bz_7 * expr3 * (-1 / 2 : R)) + expr21)) in
  let expr25 := (Bz_3 * expr3) in
  let expr26 := (Bz_5 * (2 / 5 : R) * expr3) in
  let expr27 := (expr2 * (Bz_0 + expr5 + expr6 + expr25 + (Bz_4 * expr4 * expr3) + expr26 + expr9 + expr10 + expr11)) in
  let expr28 := (expr2 * (Bz_0 + expr14 + expr25 + (Bz_5 * (-1 / 2 : R) * expr3) + expr9 + expr15)) in
  let expr29 := (expr2 * (Bz_0 + expr17 + expr6 + expr25 + (Bz_4 * expr3 * expr3) + expr26 + expr9 + expr18 + expr11))
    in
  let expr30 := (By_1 * expr4) in
  let expr31 := (By_2 * (2 / 5 : R)) in
  let expr32 := (By_3 * expr4) in
  let expr33 := (By_5 * (2 / 5 : R) * expr4) in
  let expr34 := (By_6 * (2 / 5 : R)) in
  let expr35 := (By_7 * expr4 * (2 / 5 : R)) in
  let expr36 := (By_8 * (2 / 5 : R) * (2 / 5 : R)) in
  let expr37 := (-((expr2 * (By_0 + expr30 + expr31 + expr32 + (By_4 * expr4 * expr4) + expr33 + expr34 + expr35 +
    expr36)))) in
  let expr38 := (By_2 * (-1 / 2 : R)) in
  let expr39 := (By_8 * (-1 / 2 : R) * (2 / 5 : R)) in
  let expr40 := (-((expr2 * (By_0 + expr38 + expr32 + (By_5 * (-1 / 2 : R) * expr4) + expr34 + expr39)))) in
  let expr41 := (By_1 * expr3) in
  let expr42 := (By_7 * expr3 * (2 / 5 : R)) in
  let expr43 := (-((expr2 * (By_0 + expr41 + expr31 + expr32 + (By_4 * expr3 * expr4) + expr33 + expr34 + expr42 +
    expr36)))) in
  let expr44 := (By_6 * (-1 / 2 : R)) in
  let expr45 := (By_8 * (2 / 5 : R) * (-1 / 2 : R)) in
  let expr46 := (-((expr2 * (By_0 + expr30 + expr31 + expr44 + (By_7 * expr4 * (-1 / 2 : R)) + expr45)))) in
  let expr47 := (-((expr2 * (By_0 + expr38 + expr44 + (By_8 * (-1 / 2 : R) * (-1 / 2 : R)))))) in
  let expr48 := (-((expr2 * (By_0 + expr41 + expr31 + expr44 + (By_7 * expr3 * (-1 / 2 : R)) + expr45)))) in
  let expr49 := (By_3 * expr3) in
  let expr50 := (By_5 * (2 / 5 : R) * expr3) in
  let expr51 := (-((expr2 * (By_0 + expr30 + expr31 + expr49 + (By_4 * expr4 * expr3) + expr50 + expr34 + expr35 +
    expr36)))) in
  let expr52 := (-((expr2 * (By_0 + expr38 + expr49 + (By_5 * (-1 / 2 : R) * expr3) + expr34 + expr39)))) in
  let expr53 := (-((expr2 * (By_0 + expr41 + expr31 + expr49 + (By_4 * expr3 * expr3) + expr50 + expr34 + expr42 +
    expr36)))) in
  let expr54 := (Ez_1 * expr4) in
  let expr55 := (Ez_2 * (2 / 5 : R)) in
  let expr56 := (Ez_3 * expr4) in
  let expr57 := (Ez_5 * (2 / 5 : R) * expr4) in
  let expr58 := (Ez_6 * (2 / 5 : R)) in
  let expr59 := (Ez_7 * expr4 * (2 / 5 : R)) in
  let expr60 := (Ez_8 * (2 / 5 : R) * (2 / 5 : R)) in
  let expr61 := (Ez_0 + expr54 + expr55 + expr56 + (Ez_4 * expr4 * expr4) + expr57 + expr58 + expr59 + expr60) in
  let expr62 := (-(expr61)) in
  let expr63 := (Ez_2 * (-1 / 2 : R)) in
  let expr64 := (Ez_8 * (-1 / 2 : R) * (2 / 5 : R)) in
  let expr65 := (Ez_0 + expr63 + expr56 + (Ez_5 * (-1 / 2 : R) * expr4) + expr58 + expr64) in
  let expr66 := (-(expr65)) in
  let expr67 := (Ez_1 * expr3) in
  let expr68 := (Ez_7 * expr3 * (2 / 5 : R)) in
  let expr69 := (Ez_0 + expr67 + expr55 + expr56 + (Ez_4 * expr3 * expr4) + expr57 + expr58 + expr68 + expr60) in
  let expr70 := (-(expr69)) in
  let expr71 := (Ez_6 * (-1 / 2 : R)) in
  let expr72 := (Ez_8 * (2 / 5 : R) * (-1 / 2 : R)) in
  let expr73 := (Ez_0 + expr54 + expr55 + expr71 + (Ez_7 * expr4 * (-1 / 2 : R)) + expr72) in
  let expr74 := (-(expr73)) in
  let expr75 := (Ez_0 + expr63 + expr71 + (Ez_8 * (-1 / 2 : R) * (-1 / 2 : R))) in
  let expr76 := (-(expr75)) in
  let expr77 := (Ez_0 + expr67 + expr55 + expr71 + (Ez_7 * expr3 * (-1 / 2 : R)) + expr72) in
  let expr78 := (-(expr77)) in
  let expr79 := (Ez_3 * expr3) in
  let expr80 := (Ez_5 * (2 / 5 : R) * expr3) in
  let expr81 := (Ez_0 + expr54 + expr55 + expr79 + (Ez_4 * expr4 * expr3) + expr80 + expr58 + expr59 + expr60) in
  let expr82 := (-(expr81)) in
  let expr83 := (Ez_0 + expr63 + expr79 + (Ez_5 * (-1 / 2 : R) * expr3) + expr58 + expr64) in
  let expr84 := (-(expr83)) in
  let expr85 := (Ez_0 + expr67 + expr55 + expr79 + (Ez_4 * expr3 * expr3) + expr80 + expr58 + expr68 + expr60) in
  let expr86 := (-(expr85)) in
  let expr87 := (Ey_1 * expr4) in
  let expr88 := (Ey_2 * (2 / 5 : R)) in
  let expr89 := (Ey_3 * expr4) in
  let expr90 := (Ey_5 * (2 / 5 : R) * expr4) in
  let expr91 := (Ey_6 * (2 / 5 : R)) in
  let expr92 := (Ey_7 * expr4 * (2 / 5 : R)) in
  let expr93 := (Ey_8 * (2 / 5 : R) * (2 / 5 : R)) in
  let expr94 := (Ey_0 + expr87 + expr88 + expr89 + (Ey_4 * expr4 * expr4) + expr90 + expr91 + expr92 + expr93) in
  let expr95 := (Ey_2 * (-1 / 2 : R)) in
  let expr96 := (Ey_8 * (-1 / 2 : R) * (2 / 5 : R)) in
  let expr97 := (Ey_0 + expr95 + expr89 + (Ey_5 * (-1 / 2 : R) * expr4) + expr91 + expr96) in
  let expr98 := (Ey_1 * expr3) in
  let expr99 := (Ey_7 * expr3 * (2 / 5 : R)) in
  let expr100 := (Ey_0 + expr98 + expr88 + expr89 + (Ey_4 * expr3 * expr4) + expr90 + expr91 + expr99 + expr93) in
  let expr101 := (Ey_6 * (-1 / 2 : R)) in
  let expr102 := (Ey_8 * (2 / 5 : R) * (-1 / 2 : R)) in
  let expr103 := (Ey_0 + expr87 + expr88 + expr101 + (Ey_7 * expr4 * (-1 / 2 : R)) + expr102) in
  let expr104 := (Ey_0 + expr95 + expr101 + (Ey_8 * (-1 / 2 : R) * (-1 / 2 : R))) in
  let expr105 := (Ey_0 + expr98 + expr88 + expr101 + (Ey_7 * expr3 * (-1 / 2 : R)) + expr102) in
  let expr106 := (Ey_3 * expr3) in
  let expr107 := (Ey_5 * (2 / 5 : R) * expr3) in
  let expr108 := (Ey_0 + expr87 + expr88 + expr106 + (Ey_4 * expr4 * expr3) + expr107 + expr91 + expr92 + expr93) in
  let expr109 := (Ey_0 + expr95 + expr106 + (Ey_5 * (-1 / 2 : R) * expr3) + expr91 + expr96) in
  let expr110 := (Ey_0 + expr98 + expr88 + expr106 + (Ey_4 * expr3 * expr3) + expr107 + expr91 + expr99 + expr93) in
  let expr111 := (3 * expr3) in
  let expr112 := (-(expr111)) in
  let expr113 := (expr112 * expr4) in
  let expr114 := (expr111 * expr4) in
  let expr115 := (expr112 * expr3) in
  let expr116 := (expr111 * expr3) in
  let expr117 := (expr112 * (2 / 5 : R)) in
  let expr118 := (expr111 * (2 / 5 : R)) in
  let expr119 := (expr112 * (-1 / 2 : R)) in
  let expr120 := (expr111 * (-1 / 2 : R)) in
  let expr121 := (-(expr12)) in
  let expr122 := (-(expr16)) in
  let expr123 := (-(expr19)) in
  let expr124 := (-(expr22)) in
  let expr125 := (-(expr23)) in
  let expr126 := (-(expr24)) in
  let expr127 := (-(expr27)) in
  let expr128 := (-(expr28)) in
  let expr129 := (-(expr29)) in
  let expr130 := (Bx_1 * expr4) in
  let expr131 := (Bx_2 * (2 / 5 : R)) in
  let expr132 := (Bx_3 * expr4) in
  let expr133 := (Bx_5 * (2 / 5 : R) * expr4) in
  let expr134 := (Bx_6 * (2 / 5 : R)) in
  let expr135 := (Bx_7 * expr4 * (2 / 5 : R)) in
  let expr136 := (Bx_8 * (2 / 5 : R) * (2 / 5 : R)) in
  let expr137 := (expr2 * (Bx_0 + expr130 + expr131 + expr132 + (Bx_4 * expr4 * expr4) + expr133 + expr134 + expr135 +
    expr136)) in
  let expr138 := (Bx_2 * (-1 / 2 : R)) in
  let expr139 := (Bx_8 * (-1 / 2 : R) * (2 / 5 : R)) in
  let expr140 := (expr2 * (Bx_0 + expr138 + expr132 + (Bx_5 * (-1 / 2 : R) * expr4) + expr134 + expr139)) in
  let expr141 := (Bx_1 * expr3) in
  let expr142 := (Bx_7 * expr3 * (2 / 5 : R)) in
  let expr143 := (expr2 * (Bx_0 + expr141 + expr131 + expr132 + (Bx_4 * expr3 * expr4) + expr133 + expr134 + expr142 +
    expr136)) in
  let expr144 := (Bx_6 * (-1 / 2 : R)) in
  let expr145 := (Bx_8 * (2 / 5 : R) * (-1 / 2 : R)) in
  let expr146 := (expr2 * (Bx_0 + expr130 + expr131 + expr144 + (Bx_7 * expr4 * (-1 / 2 : R)) + expr145)) in
  let expr147 := (expr2 * (Bx_0 + expr138 + expr144 + (Bx_8 * (-1 / 2 : R) * (-1 / 2 : R)))) in
  let expr148 := (expr2 * (Bx_0 + expr141 + expr131 + expr144 + (Bx_7 * expr3 * (-1 / 2 : R)) + expr145)) in
  let expr149 := (Bx_3 * expr3) in
  let expr150 := (Bx_5 * (2 / 5 : R) * expr3) in
  let expr151 := (expr2 * (Bx_0 + expr130 + expr131 + expr149 + (Bx_4 * expr4 * expr3) + expr150 + expr134 + expr135 +
    expr136)) in
  let expr152 := (expr2 * (Bx_0 + expr138 + expr149 + (Bx_5 * (-1 / 2 : R) * expr3) + expr134 + expr139)) in
  let expr153 := (expr2 * (Bx_0 + expr141 + expr131 + expr149 + (Bx_4 * expr3 * expr3) + expr150 + expr134 + expr142 +
    expr136)) in
  let expr154 := (Ex_1 * expr4) in
  let expr155 := (Ex_2 * (2 / 5 : R)) in
  let expr156 := (Ex_3 * expr4) in
  let expr157 := (Ex_5 * (2 / 5 : R) * expr4) in
  let expr158 := (Ex_6 * (2 / 5 : R)) in
  let expr159 := (Ex_7 * expr4 * (2 / 5 : R)) in
  let expr160 := (Ex_8 * (2 / 5 : R) * (2 / 5 : R)) in
  let expr161 := (-((Ex_0 + expr154 + expr155 + expr156 + (Ex_4 * expr4 * expr4) + expr157 + expr158 + expr159 +
    expr160))) in
  let expr162 := (Ex_2 * (-1 / 2 : R)) in
  let expr163 := (Ex_8 * (-1 / 2 : R) * (2 / 5 : R)) in
  let expr164 := (-((Ex_0 + expr162 + expr156 + (Ex_5 * (-1 / 2 : R) * expr4) + expr158 + expr163))) in
  let expr165 := (Ex_1 * expr3) in
  let expr166 := (Ex_7 * expr3 * (2 / 5 : R)) in
  let expr167 := (-((Ex_0 + expr165 + expr155 + expr156 + (Ex_4 * expr3 * expr4) + expr157 + expr158 + expr166 +
    expr160))) in
  let expr168 := (Ex_6 * (-1 / 2 : R)) in
  let expr169 := (Ex_8 * (2 / 5 : R) * (-1 / 2 : R)) in
  let expr170 := (-((Ex_0 + expr154 + expr155 + expr168 + (Ex_7 * expr4 * (-1 / 2 : R)) + expr169))) in
  let expr171 := (-((Ex_0 + expr162 + expr168 + (Ex_8 * (-1 / 2 : R) * (-1 / 2 : R))))) in
  let expr172 := (-((Ex_0 + expr165 + expr155 + expr168 + (Ex_7 * expr3 * (-1 / 2 : R)) + expr169))) in
  let expr173 := (Ex_3 * expr3) in
  let expr174 := (Ex_5 * (2 / 5 : R) * expr3) in
  let expr175 := (-((Ex_0 + expr154 + expr155 + expr173 + (Ex_4 * expr4 * expr3) + expr174 + expr158 + expr159 +
    expr160))) in
  let expr176 := (-((Ex_0 + expr162 + expr173 + (Ex_5 * (-1 / 2 : R) * expr3) + expr158 + expr163))) in
  let expr177 := (-((Ex_0 + expr165 + expr155 + expr173 + (Ex_4 * expr3 * expr3) + expr174 + expr158 + expr166 +
    expr160))) in
  let expr178 := (expr4 * expr112) in
  let expr179 := (expr3 * expr112) in
  let expr180 := (expr4 * expr111) in
  let expr181 := (expr3 * expr111) in
  let expr182 := ((2 / 5 : R) * expr112) in
  let expr183 := ((-1 / 2 : R) * expr112) in
  let expr184 := ((2 / 5 : R) * expr111) in
  let expr185 := ((-1 / 2 : R) * expr111) in
  {|
    VolumeIntegral.dg_volume_integral_Ex_0 := 0;
    VolumeIntegral.dg_volume_integral_Ex_1 := 0;
    VolumeIntegral.dg_volume_integral_Ex_2 := 0;
    VolumeIntegral.dg_volume_integral_Ex_3 := 0;
    VolumeIntegral.dg_volume_integral_Ex_4 := 0;
    VolumeIntegral.dg_volume_integral_Ex_5 := 0;
    VolumeIntegral.dg_volume_integral_Ex_6 := 0;
    VolumeIntegral.dg_volume_integral_Ex_7 := 0;
    VolumeIntegral.dg_volume_integral_Ex_8 := 0;
    VolumeIntegral.dg_volume_integral_Ey_0 := 0;
    VolumeIntegral.dg_volume_integral_Ey_1 := ((expr1 * expr1 * expr12) + (expr13 * expr1 * expr16) + (expr1 * expr1 *
      expr19) + (expr1 * expr13 * expr22) + (expr13 * expr13 * expr23) + (expr1 * expr13 * expr24) + (expr1 * expr1 *
      expr27) + (expr13 * expr1 * expr28) + (expr1 * expr1 * expr29));
    VolumeIntegral.dg_volume_integral_Ey_2 := ((expr1 * expr1 * expr112 * expr12) + (expr1 * expr1 * expr111 * expr19) +
      (expr1 * expr13 * expr112 * expr22) + (expr1 * expr13 * expr111 * expr24) + (expr1 * expr1 * expr112 * expr27) +
      (expr1 * expr1 * expr111 * expr29));
    VolumeIntegral.dg_volume_integral_Ey_3 := 0;
    VolumeIntegral.dg_volume_integral_Ey_4 := ((expr1 * expr1 * expr4 * expr12) + (expr13 * expr1 * expr4 * expr16) +
      (expr1 * expr1 * expr4 * expr19) + (expr1 * expr1 * expr3 * expr27) + (expr13 * expr1 * expr3 * expr28) + (expr1 *
      expr1 * expr3 * expr29));
    VolumeIntegral.dg_volume_integral_Ey_5 := ((expr1 * expr1 * expr113 * expr12) + (expr1 * expr1 * expr114 * expr19) +
      (expr1 * expr1 * expr115 * expr27) + (expr1 * expr1 * expr116 * expr29));
    VolumeIntegral.dg_volume_integral_Ey_6 := 0;
    VolumeIntegral.dg_volume_integral_Ey_7 := ((expr1 * expr1 * (2 / 5 : R) * expr12) + (expr13 * expr1 * (2 / 5 : R) *
      expr16) + (expr1 * expr1 * (2 / 5 : R) * expr19) + (expr1 * expr13 * (-1 / 2 : R) * expr22) + (expr13 * expr13 *
      (-1 / 2 : R) * expr23) + (expr1 * expr13 * (-1 / 2 : R) * expr24) + (expr1 * expr1 * (2 / 5 : R) * expr27) +
      (expr13 * expr1 * (2 / 5 : R) * expr28) + (expr1 * expr1 * (2 / 5 : R) * expr29));
    VolumeIntegral.dg_volume_integral_Ey_8 := ((expr1 * expr1 * expr117 * expr12) + (expr1 * expr1 * expr118 * expr19) +
      (expr1 * expr13 * expr119 * expr22) + (expr1 * expr13 * expr120 * expr24) + (expr1 * expr1 * expr117 * expr27) +
      (expr1 * expr1 * expr118 * expr29));
    VolumeIntegral.dg_volume_integral_Ez_0 := 0;
    VolumeIntegral.dg_volume_integral_Ez_1 := ((expr1 * expr1 * expr37) + (expr13 * expr1 * expr40) + (expr1 * expr1 *
      expr43) + (expr1 * expr13 * expr46) + (expr13 * expr13 * expr47) + (expr1 * expr13 * expr48) + (expr1 * expr1 *
      expr51) + (expr13 * expr1 * expr52) + (expr1 * expr1 * expr53));
    VolumeIntegral.dg_volume_integral_Ez_2 := ((expr1 * expr1 * expr112 * expr37) + (expr1 * expr1 * expr111 * expr43) +
      (expr1 * expr13 * expr112 * expr46) + (expr1 * expr13 * expr111 * expr48) + (expr1 * expr1 * expr112 * expr51) +
      (expr1 * expr1 * expr111 * expr53));
    VolumeIntegral.dg_volume_integral_Ez_3 := 0;
    VolumeIntegral.dg_volume_integral_Ez_4 := ((expr1 * expr1 * expr4 * expr37) + (expr13 * expr1 * expr4 * expr40) +
      (expr1 * expr1 * expr4 * expr43) + (expr1 * expr1 * expr3 * expr51) + (expr13 * expr1 * expr3 * expr52) + (expr1 *
      expr1 * expr3 * expr53));
    VolumeIntegral.dg_volume_integral_Ez_5 := ((expr1 * expr1 * expr113 * expr37) + (expr1 * expr1 * expr114 * expr43) +
      (expr1 * expr1 * expr115 * expr51) + (expr1 * expr1 * expr116 * expr53));
    VolumeIntegral.dg_volume_integral_Ez_6 := 0;
    VolumeIntegral.dg_volume_integral_Ez_7 := ((expr1 * expr1 * (2 / 5 : R) * expr37) + (expr13 * expr1 * (2 / 5 : R) *
      expr40) + (expr1 * expr1 * (2 / 5 : R) * expr43) + (expr1 * expr13 * (-1 / 2 : R) * expr46) + (expr13 * expr13 *
      (-1 / 2 : R) * expr47) + (expr1 * expr13 * (-1 / 2 : R) * expr48) + (expr1 * expr1 * (2 / 5 : R) * expr51) +
      (expr13 * expr1 * (2 / 5 : R) * expr52) + (expr1 * expr1 * (2 / 5 : R) * expr53));
    VolumeIntegral.dg_volume_integral_Ez_8 := ((expr1 * expr1 * expr117 * expr37) + (expr1 * expr1 * expr118 * expr43) +
      (expr1 * expr13 * expr119 * expr46) + (expr1 * expr13 * expr120 * expr48) + (expr1 * expr1 * expr117 * expr51) +
      (expr1 * expr1 * expr118 * expr53));
    VolumeIntegral.dg_volume_integral_Bx_0 := 0;
    VolumeIntegral.dg_volume_integral_Bx_1 := 0;
    VolumeIntegral.dg_volume_integral_Bx_2 := 0;
    VolumeIntegral.dg_volume_integral_Bx_3 := 0;
    VolumeIntegral.dg_volume_integral_Bx_4 := 0;
    VolumeIntegral.dg_volume_integral_Bx_5 := 0;
    VolumeIntegral.dg_volume_integral_Bx_6 := 0;
    VolumeIntegral.dg_volume_integral_Bx_7 := 0;
    VolumeIntegral.dg_volume_integral_Bx_8 := 0;
    VolumeIntegral.dg_volume_integral_By_0 := 0;
    VolumeIntegral.dg_volume_integral_By_1 := ((expr1 * expr1 * expr62) + (expr13 * expr1 * expr66) + (expr1 * expr1 *
      expr70) + (expr1 * expr13 * expr74) + (expr13 * expr13 * expr76) + (expr1 * expr13 * expr78) + (expr1 * expr1 *
      expr82) + (expr13 * expr1 * expr84) + (expr1 * expr1 * expr86));
    VolumeIntegral.dg_volume_integral_By_2 := ((expr1 * expr1 * expr112 * expr62) + (expr1 * expr1 * expr111 * expr70) +
      (expr1 * expr13 * expr112 * expr74) + (expr1 * expr13 * expr111 * expr78) + (expr1 * expr1 * expr112 * expr82) +
      (expr1 * expr1 * expr111 * expr86));
    VolumeIntegral.dg_volume_integral_By_3 := 0;
    VolumeIntegral.dg_volume_integral_By_4 := ((expr1 * expr1 * expr4 * expr62) + (expr13 * expr1 * expr4 * expr66) +
      (expr1 * expr1 * expr4 * expr70) + (expr1 * expr1 * expr3 * expr82) + (expr13 * expr1 * expr3 * expr84) + (expr1 *
      expr1 * expr3 * expr86));
    VolumeIntegral.dg_volume_integral_By_5 := ((expr1 * expr1 * expr113 * expr62) + (expr1 * expr1 * expr114 * expr70) +
      (expr1 * expr1 * expr115 * expr82) + (expr1 * expr1 * expr116 * expr86));
    VolumeIntegral.dg_volume_integral_By_6 := 0;
    VolumeIntegral.dg_volume_integral_By_7 := ((expr1 * expr1 * (2 / 5 : R) * expr62) + (expr13 * expr1 * (2 / 5 : R) *
      expr66) + (expr1 * expr1 * (2 / 5 : R) * expr70) + (expr1 * expr13 * (-1 / 2 : R) * expr74) + (expr13 * expr13 *
      (-1 / 2 : R) * expr76) + (expr1 * expr13 * (-1 / 2 : R) * expr78) + (expr1 * expr1 * (2 / 5 : R) * expr82) +
      (expr13 * expr1 * (2 / 5 : R) * expr84) + (expr1 * expr1 * (2 / 5 : R) * expr86));
    VolumeIntegral.dg_volume_integral_By_8 := ((expr1 * expr1 * expr117 * expr62) + (expr1 * expr1 * expr118 * expr70) +
      (expr1 * expr13 * expr119 * expr74) + (expr1 * expr13 * expr120 * expr78) + (expr1 * expr1 * expr117 * expr82) +
      (expr1 * expr1 * expr118 * expr86));
    VolumeIntegral.dg_volume_integral_Bz_0 := 0;
    VolumeIntegral.dg_volume_integral_Bz_1 := ((expr1 * expr1 * expr94) + (expr13 * expr1 * expr97) + (expr1 * expr1 *
      expr100) + (expr1 * expr13 * expr103) + (expr13 * expr13 * expr104) + (expr1 * expr13 * expr105) + (expr1 * expr1
      * expr108) + (expr13 * expr1 * expr109) + (expr1 * expr1 * expr110));
    VolumeIntegral.dg_volume_integral_Bz_2 := ((expr1 * expr1 * expr112 * expr94) + (expr1 * expr1 * expr111 * expr100)
      + (expr1 * expr13 * expr112 * expr103) + (expr1 * expr13 * expr111 * expr105) + (expr1 * expr1 * expr112 *
      expr108) + (expr1 * expr1 * expr111 * expr110));
    VolumeIntegral.dg_volume_integral_Bz_3 := 0;
    VolumeIntegral.dg_volume_integral_Bz_4 := ((expr1 * expr1 * expr4 * expr94) + (expr13 * expr1 * expr4 * expr97) +
      (expr1 * expr1 * expr4 * expr100) + (expr1 * expr1 * expr3 * expr108) + (expr13 * expr1 * expr3 * expr109) +
      (expr1 * expr1 * expr3 * expr110));
    VolumeIntegral.dg_volume_integral_Bz_5 := ((expr1 * expr1 * expr113 * expr94) + (expr1 * expr1 * expr114 * expr100)
      + (expr1 * expr1 * expr115 * expr108) + (expr1 * expr1 * expr116 * expr110));
    VolumeIntegral.dg_volume_integral_Bz_6 := 0;
    VolumeIntegral.dg_volume_integral_Bz_7 := ((expr1 * expr1 * (2 / 5 : R) * expr94) + (expr13 * expr1 * (2 / 5 : R) *
      expr97) + (expr1 * expr1 * (2 / 5 : R) * expr100) + (expr1 * expr13 * (-1 / 2 : R) * expr103) + (expr13 * expr13 *
      (-1 / 2 : R) * expr104) + (expr1 * expr13 * (-1 / 2 : R) * expr105) + (expr1 * expr1 * (2 / 5 : R) * expr108) +
      (expr13 * expr1 * (2 / 5 : R) * expr109) + (expr1 * expr1 * (2 / 5 : R) * expr110));
    VolumeIntegral.dg_volume_integral_Bz_8 := ((expr1 * expr1 * expr117 * expr94) + (expr1 * expr1 * expr118 * expr100)
      + (expr1 * expr13 * expr119 * expr103) + (expr1 * expr13 * expr120 * expr105) + (expr1 * expr1 * expr117 *
      expr108) + (expr1 * expr1 * expr118 * expr110));
  |}.

Definition yVolumeIntegralExprs (C : Coordinates.t) (P : Parameters.t) (U_DG : ModalState.t) : VolumeIntegral.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let Ex_0 := U_DG.(ModalState.dg_state_Ex_0) in
  let Ex_1 := U_DG.(ModalState.dg_state_Ex_1) in
  let Ex_2 := U_DG.(ModalState.dg_state_Ex_2) in
  let Ex_3 := U_DG.(ModalState.dg_state_Ex_3) in
  let Ex_4 := U_DG.(ModalState.dg_state_Ex_4) in
  let Ex_5 := U_DG.(ModalState.dg_state_Ex_5) in
  let Ex_6 := U_DG.(ModalState.dg_state_Ex_6) in
  let Ex_7 := U_DG.(ModalState.dg_state_Ex_7) in
  let Ex_8 := U_DG.(ModalState.dg_state_Ex_8) in
  let Ey_0 := U_DG.(ModalState.dg_state_Ey_0) in
  let Ey_1 := U_DG.(ModalState.dg_state_Ey_1) in
  let Ey_2 := U_DG.(ModalState.dg_state_Ey_2) in
  let Ey_3 := U_DG.(ModalState.dg_state_Ey_3) in
  let Ey_4 := U_DG.(ModalState.dg_state_Ey_4) in
  let Ey_5 := U_DG.(ModalState.dg_state_Ey_5) in
  let Ey_6 := U_DG.(ModalState.dg_state_Ey_6) in
  let Ey_7 := U_DG.(ModalState.dg_state_Ey_7) in
  let Ey_8 := U_DG.(ModalState.dg_state_Ey_8) in
  let Ez_0 := U_DG.(ModalState.dg_state_Ez_0) in
  let Ez_1 := U_DG.(ModalState.dg_state_Ez_1) in
  let Ez_2 := U_DG.(ModalState.dg_state_Ez_2) in
  let Ez_3 := U_DG.(ModalState.dg_state_Ez_3) in
  let Ez_4 := U_DG.(ModalState.dg_state_Ez_4) in
  let Ez_5 := U_DG.(ModalState.dg_state_Ez_5) in
  let Ez_6 := U_DG.(ModalState.dg_state_Ez_6) in
  let Ez_7 := U_DG.(ModalState.dg_state_Ez_7) in
  let Ez_8 := U_DG.(ModalState.dg_state_Ez_8) in
  let Bx_0 := U_DG.(ModalState.dg_state_Bx_0) in
  let Bx_1 := U_DG.(ModalState.dg_state_Bx_1) in
  let Bx_2 := U_DG.(ModalState.dg_state_Bx_2) in
  let Bx_3 := U_DG.(ModalState.dg_state_Bx_3) in
  let Bx_4 := U_DG.(ModalState.dg_state_Bx_4) in
  let Bx_5 := U_DG.(ModalState.dg_state_Bx_5) in
  let Bx_6 := U_DG.(ModalState.dg_state_Bx_6) in
  let Bx_7 := U_DG.(ModalState.dg_state_Bx_7) in
  let Bx_8 := U_DG.(ModalState.dg_state_Bx_8) in
  let By_0 := U_DG.(ModalState.dg_state_By_0) in
  let By_1 := U_DG.(ModalState.dg_state_By_1) in
  let By_2 := U_DG.(ModalState.dg_state_By_2) in
  let By_3 := U_DG.(ModalState.dg_state_By_3) in
  let By_4 := U_DG.(ModalState.dg_state_By_4) in
  let By_5 := U_DG.(ModalState.dg_state_By_5) in
  let By_6 := U_DG.(ModalState.dg_state_By_6) in
  let By_7 := U_DG.(ModalState.dg_state_By_7) in
  let By_8 := U_DG.(ModalState.dg_state_By_8) in
  let Bz_0 := U_DG.(ModalState.dg_state_Bz_0) in
  let Bz_1 := U_DG.(ModalState.dg_state_Bz_1) in
  let Bz_2 := U_DG.(ModalState.dg_state_Bz_2) in
  let Bz_3 := U_DG.(ModalState.dg_state_Bz_3) in
  let Bz_4 := U_DG.(ModalState.dg_state_Bz_4) in
  let Bz_5 := U_DG.(ModalState.dg_state_Bz_5) in
  let Bz_6 := U_DG.(ModalState.dg_state_Bz_6) in
  let Bz_7 := U_DG.(ModalState.dg_state_Bz_7) in
  let Bz_8 := U_DG.(ModalState.dg_state_Bz_8) in
  let c := P.(Parameters.c) in
  let expr1 := (5 / 9) in
  let expr2 := (c * c) in
  let expr3 := (sqrt (3 / 5)) in
  let expr4 := (-(expr3)) in
  let expr5 := (Bz_1 * expr4) in
  let expr6 := (Bz_2 * (2 / 5 : R)) in
  let expr7 := (Bz_3 * expr4) in
  let expr8 := (Bz_5 * (2 / 5 : R) * expr4) in
  let expr9 := (Bz_6 * (2 / 5 : R)) in
  let expr10 := (Bz_7 * expr4 * (2 / 5 : R)) in
  let expr11 := (Bz_8 * (2 / 5 : R) * (2 / 5 : R)) in
  let expr12 := (expr2 * (Bz_0 + expr5 + expr6 + expr7 + (Bz_4 * expr4 * expr4) + expr8 + expr9 + expr10 + expr11)) in
  let expr13 := (8 / 9) in
  let expr14 := (Bz_2 * (-1 / 2 : R)) in
  let expr15 := (Bz_8 * (-1 / 2 : R) * (2 / 5 : R)) in
  let expr16 := (expr2 * (Bz_0 + expr14 + expr7 + (Bz_5 * (-1 / 2 : R) * expr4) + expr9 + expr15)) in
  let expr17 := (Bz_1 * expr3) in
  let expr18 := (Bz_7 * expr3 * (2 / 5 : R)) in
  let expr19 := (expr2 * (Bz_0 + expr17 + expr6 + expr7 + (Bz_4 * expr3 * expr4) + expr8 + expr9 + expr18 + expr11)) in
  let expr20 := (Bz_6 * (-1 / 2 : R)) in
  let expr21 := (Bz_8 * (2 / 5 : R) * (-1 / 2 : R)) in
  let expr22 := (expr2 * (Bz_0 + expr5 + expr6 + expr20 + (Bz_7 * expr4 * (-1 / 2 : R)) + expr21)) in
  let expr23 := (expr2 * (Bz_0 + expr14 + expr20 + (Bz_8 * (-1 / 2 : R) * (-1 / 2 : R)))) in
  let expr24 := (expr2 * (Bz_0 + expr17 + expr6 + expr20 + (Bz_7 * expr3 * (-1 / 2 : R)) + expr21)) in
  let expr25 := (Bz_3 * expr3) in
  let expr26 := (Bz_5 * (2 / 5 : R) * expr3) in
  let expr27 := (expr2 * (Bz_0 + expr5 + expr6 + expr25 + (Bz_4 * expr4 * expr3) + expr26 + expr9 + expr10 + expr11)) in
  let expr28 := (expr2 * (Bz_0 + expr14 + expr25 + (Bz_5 * (-1 / 2 : R) * expr3) + expr9 + expr15)) in
  let expr29 := (expr2 * (Bz_0 + expr17 + expr6 + expr25 + (Bz_4 * expr3 * expr3) + expr26 + expr9 + expr18 + expr11))
    in
  let expr30 := (By_1 * expr4) in
  let expr31 := (By_2 * (2 / 5 : R)) in
  let expr32 := (By_3 * expr4) in
  let expr33 := (By_5 * (2 / 5 : R) * expr4) in
  let expr34 := (By_6 * (2 / 5 : R)) in
  let expr35 := (By_7 * expr4 * (2 / 5 : R)) in
  let expr36 := (By_8 * (2 / 5 : R) * (2 / 5 : R)) in
  let expr37 := (-((expr2 * (By_0 + expr30 + expr31 + expr32 + (By_4 * expr4 * expr4) + expr33 + expr34 + expr35 +
    expr36)))) in
  let expr38 := (By_2 * (-1 / 2 : R)) in
  let expr39 := (By_8 * (-1 / 2 : R) * (2 / 5 : R)) in
  let expr40 := (-((expr2 * (By_0 + expr38 + expr32 + (By_5 * (-1 / 2 : R) * expr4) + expr34 + expr39)))) in
  let expr41 := (By_1 * expr3) in
  let expr42 := (By_7 * expr3 * (2 / 5 : R)) in
  let expr43 := (-((expr2 * (By_0 + expr41 + expr31 + expr32 + (By_4 * expr3 * expr4) + expr33 + expr34 + expr42 +
    expr36)))) in
  let expr44 := (By_6 * (-1 / 2 : R)) in
  let expr45 := (By_8 * (2 / 5 : R) * (-1 / 2 : R)) in
  let expr46 := (-((expr2 * (By_0 + expr30 + expr31 + expr44 + (By_7 * expr4 * (-1 / 2 : R)) + expr45)))) in
  let expr47 := (-((expr2 * (By_0 + expr38 + expr44 + (By_8 * (-1 / 2 : R) * (-1 / 2 : R)))))) in
  let expr48 := (-((expr2 * (By_0 + expr41 + expr31 + expr44 + (By_7 * expr3 * (-1 / 2 : R)) + expr45)))) in
  let expr49 := (By_3 * expr3) in
  let expr50 := (By_5 * (2 / 5 : R) * expr3) in
  let expr51 := (-((expr2 * (By_0 + expr30 + expr31 + expr49 + (By_4 * expr4 * expr3) + expr50 + expr34 + expr35 +
    expr36)))) in
  let expr52 := (-((expr2 * (By_0 + expr38 + expr49 + (By_5 * (-1 / 2 : R) * expr3) + expr34 + expr39)))) in
  let expr53 := (-((expr2 * (By_0 + expr41 + expr31 + expr49 + (By_4 * expr3 * expr3) + expr50 + expr34 + expr42 +
    expr36)))) in
  let expr54 := (Ez_1 * expr4) in
  let expr55 := (Ez_2 * (2 / 5 : R)) in
  let expr56 := (Ez_3 * expr4) in
  let expr57 := (Ez_5 * (2 / 5 : R) * expr4) in
  let expr58 := (Ez_6 * (2 / 5 : R)) in
  let expr59 := (Ez_7 * expr4 * (2 / 5 : R)) in
  let expr60 := (Ez_8 * (2 / 5 : R) * (2 / 5 : R)) in
  let expr61 := (Ez_0 + expr54 + expr55 + expr56 + (Ez_4 * expr4 * expr4) + expr57 + expr58 + expr59 + expr60) in
  let expr62 := (-(expr61)) in
  let expr63 := (Ez_2 * (-1 / 2 : R)) in
  let expr64 := (Ez_8 * (-1 / 2 : R) * (2 / 5 : R)) in
  let expr65 := (Ez_0 + expr63 + expr56 + (Ez_5 * (-1 / 2 : R) * expr4) + expr58 + expr64) in
  let expr66 := (-(expr65)) in
  let expr67 := (Ez_1 * expr3) in
  let expr68 := (Ez_7 * expr3 * (2 / 5 : R)) in
  let expr69 := (Ez_0 + expr67 + expr55 + expr56 + (Ez_4 * expr3 * expr4) + expr57 + expr58 + expr68 + expr60) in
  let expr70 := (-(expr69)) in
  let expr71 := (Ez_6 * (-1 / 2 : R)) in
  let expr72 := (Ez_8 * (2 / 5 : R) * (-1 / 2 : R)) in
  let expr73 := (Ez_0 + expr54 + expr55 + expr71 + (Ez_7 * expr4 * (-1 / 2 : R)) + expr72) in
  let expr74 := (-(expr73)) in
  let expr75 := (Ez_0 + expr63 + expr71 + (Ez_8 * (-1 / 2 : R) * (-1 / 2 : R))) in
  let expr76 := (-(expr75)) in
  let expr77 := (Ez_0 + expr67 + expr55 + expr71 + (Ez_7 * expr3 * (-1 / 2 : R)) + expr72) in
  let expr78 := (-(expr77)) in
  let expr79 := (Ez_3 * expr3) in
  let expr80 := (Ez_5 * (2 / 5 : R) * expr3) in
  let expr81 := (Ez_0 + expr54 + expr55 + expr79 + (Ez_4 * expr4 * expr3) + expr80 + expr58 + expr59 + expr60) in
  let expr82 := (-(expr81)) in
  let expr83 := (Ez_0 + expr63 + expr79 + (Ez_5 * (-1 / 2 : R) * expr3) + expr58 + expr64) in
  let expr84 := (-(expr83)) in
  let expr85 := (Ez_0 + expr67 + expr55 + expr79 + (Ez_4 * expr3 * expr3) + expr80 + expr58 + expr68 + expr60) in
  let expr86 := (-(expr85)) in
  let expr87 := (Ey_1 * expr4) in
  let expr88 := (Ey_2 * (2 / 5 : R)) in
  let expr89 := (Ey_3 * expr4) in
  let expr90 := (Ey_5 * (2 / 5 : R) * expr4) in
  let expr91 := (Ey_6 * (2 / 5 : R)) in
  let expr92 := (Ey_7 * expr4 * (2 / 5 : R)) in
  let expr93 := (Ey_8 * (2 / 5 : R) * (2 / 5 : R)) in
  let expr94 := (Ey_0 + expr87 + expr88 + expr89 + (Ey_4 * expr4 * expr4) + expr90 + expr91 + expr92 + expr93) in
  let expr95 := (Ey_2 * (-1 / 2 : R)) in
  let expr96 := (Ey_8 * (-1 / 2 : R) * (2 / 5 : R)) in
  let expr97 := (Ey_0 + expr95 + expr89 + (Ey_5 * (-1 / 2 : R) * expr4) + expr91 + expr96) in
  let expr98 := (Ey_1 * expr3) in
  let expr99 := (Ey_7 * expr3 * (2 / 5 : R)) in
  let expr100 := (Ey_0 + expr98 + expr88 + expr89 + (Ey_4 * expr3 * expr4) + expr90 + expr91 + expr99 + expr93) in
  let expr101 := (Ey_6 * (-1 / 2 : R)) in
  let expr102 := (Ey_8 * (2 / 5 : R) * (-1 / 2 : R)) in
  let expr103 := (Ey_0 + expr87 + expr88 + expr101 + (Ey_7 * expr4 * (-1 / 2 : R)) + expr102) in
  let expr104 := (Ey_0 + expr95 + expr101 + (Ey_8 * (-1 / 2 : R) * (-1 / 2 : R))) in
  let expr105 := (Ey_0 + expr98 + expr88 + expr101 + (Ey_7 * expr3 * (-1 / 2 : R)) + expr102) in
  let expr106 := (Ey_3 * expr3) in
  let expr107 := (Ey_5 * (2 / 5 : R) * expr3) in
  let expr108 := (Ey_0 + expr87 + expr88 + expr106 + (Ey_4 * expr4 * expr3) + expr107 + expr91 + expr92 + expr93) in
  let expr109 := (Ey_0 + expr95 + expr106 + (Ey_5 * (-1 / 2 : R) * expr3) + expr91 + expr96) in
  let expr110 := (Ey_0 + expr98 + expr88 + expr106 + (Ey_4 * expr3 * expr3) + expr107 + expr91 + expr99 + expr93) in
  let expr111 := (3 * expr3) in
  let expr112 := (-(expr111)) in
  let expr113 := (expr112 * expr4) in
  let expr114 := (expr111 * expr4) in
  let expr115 := (expr112 * expr3) in
  let expr116 := (expr111 * expr3) in
  let expr117 := (expr112 * (2 / 5 : R)) in
  let expr118 := (expr111 * (2 / 5 : R)) in
  let expr119 := (expr112 * (-1 / 2 : R)) in
  let expr120 := (expr111 * (-1 / 2 : R)) in
  let expr121 := (-(expr12)) in
  let expr122 := (-(expr16)) in
  let expr123 := (-(expr19)) in
  let expr124 := (-(expr22)) in
  let expr125 := (-(expr23)) in
  let expr126 := (-(expr24)) in
  let expr127 := (-(expr27)) in
  let expr128 := (-(expr28)) in
  let expr129 := (-(expr29)) in
  let expr130 := (Bx_1 * expr4) in
  let expr131 := (Bx_2 * (2 / 5 : R)) in
  let expr132 := (Bx_3 * expr4) in
  let expr133 := (Bx_5 * (2 / 5 : R) * expr4) in
  let expr134 := (Bx_6 * (2 / 5 : R)) in
  let expr135 := (Bx_7 * expr4 * (2 / 5 : R)) in
  let expr136 := (Bx_8 * (2 / 5 : R) * (2 / 5 : R)) in
  let expr137 := (expr2 * (Bx_0 + expr130 + expr131 + expr132 + (Bx_4 * expr4 * expr4) + expr133 + expr134 + expr135 +
    expr136)) in
  let expr138 := (Bx_2 * (-1 / 2 : R)) in
  let expr139 := (Bx_8 * (-1 / 2 : R) * (2 / 5 : R)) in
  let expr140 := (expr2 * (Bx_0 + expr138 + expr132 + (Bx_5 * (-1 / 2 : R) * expr4) + expr134 + expr139)) in
  let expr141 := (Bx_1 * expr3) in
  let expr142 := (Bx_7 * expr3 * (2 / 5 : R)) in
  let expr143 := (expr2 * (Bx_0 + expr141 + expr131 + expr132 + (Bx_4 * expr3 * expr4) + expr133 + expr134 + expr142 +
    expr136)) in
  let expr144 := (Bx_6 * (-1 / 2 : R)) in
  let expr145 := (Bx_8 * (2 / 5 : R) * (-1 / 2 : R)) in
  let expr146 := (expr2 * (Bx_0 + expr130 + expr131 + expr144 + (Bx_7 * expr4 * (-1 / 2 : R)) + expr145)) in
  let expr147 := (expr2 * (Bx_0 + expr138 + expr144 + (Bx_8 * (-1 / 2 : R) * (-1 / 2 : R)))) in
  let expr148 := (expr2 * (Bx_0 + expr141 + expr131 + expr144 + (Bx_7 * expr3 * (-1 / 2 : R)) + expr145)) in
  let expr149 := (Bx_3 * expr3) in
  let expr150 := (Bx_5 * (2 / 5 : R) * expr3) in
  let expr151 := (expr2 * (Bx_0 + expr130 + expr131 + expr149 + (Bx_4 * expr4 * expr3) + expr150 + expr134 + expr135 +
    expr136)) in
  let expr152 := (expr2 * (Bx_0 + expr138 + expr149 + (Bx_5 * (-1 / 2 : R) * expr3) + expr134 + expr139)) in
  let expr153 := (expr2 * (Bx_0 + expr141 + expr131 + expr149 + (Bx_4 * expr3 * expr3) + expr150 + expr134 + expr142 +
    expr136)) in
  let expr154 := (Ex_1 * expr4) in
  let expr155 := (Ex_2 * (2 / 5 : R)) in
  let expr156 := (Ex_3 * expr4) in
  let expr157 := (Ex_5 * (2 / 5 : R) * expr4) in
  let expr158 := (Ex_6 * (2 / 5 : R)) in
  let expr159 := (Ex_7 * expr4 * (2 / 5 : R)) in
  let expr160 := (Ex_8 * (2 / 5 : R) * (2 / 5 : R)) in
  let expr161 := (-((Ex_0 + expr154 + expr155 + expr156 + (Ex_4 * expr4 * expr4) + expr157 + expr158 + expr159 +
    expr160))) in
  let expr162 := (Ex_2 * (-1 / 2 : R)) in
  let expr163 := (Ex_8 * (-1 / 2 : R) * (2 / 5 : R)) in
  let expr164 := (-((Ex_0 + expr162 + expr156 + (Ex_5 * (-1 / 2 : R) * expr4) + expr158 + expr163))) in
  let expr165 := (Ex_1 * expr3) in
  let expr166 := (Ex_7 * expr3 * (2 / 5 : R)) in
  let expr167 := (-((Ex_0 + expr165 + expr155 + expr156 + (Ex_4 * expr3 * expr4) + expr157 + expr158 + expr166 +
    expr160))) in
  let expr168 := (Ex_6 * (-1 / 2 : R)) in
  let expr169 := (Ex_8 * (2 / 5 : R) * (-1 / 2 : R)) in
  let expr170 := (-((Ex_0 + expr154 + expr155 + expr168 + (Ex_7 * expr4 * (-1 / 2 : R)) + expr169))) in
  let expr171 := (-((Ex_0 + expr162 + expr168 + (Ex_8 * (-1 / 2 : R) * (-1 / 2 : R))))) in
  let expr172 := (-((Ex_0 + expr165 + expr155 + expr168 + (Ex_7 * expr3 * (-1 / 2 : R)) + expr169))) in
  let expr173 := (Ex_3 * expr3) in
  let expr174 := (Ex_5 * (2 / 5 : R) * expr3) in
  let expr175 := (-((Ex_0 + expr154 + expr155 + expr173 + (Ex_4 * expr4 * expr3) + expr174 + expr158 + expr159 +
    expr160))) in
  let expr176 := (-((Ex_0 + expr162 + expr173 + (Ex_5 * (-1 / 2 : R) * expr3) + expr158 + expr163))) in
  let expr177 := (-((Ex_0 + expr165 + expr155 + expr173 + (Ex_4 * expr3 * expr3) + expr174 + expr158 + expr166 +
    expr160))) in
  let expr178 := (expr4 * expr112) in
  let expr179 := (expr3 * expr112) in
  let expr180 := (expr4 * expr111) in
  let expr181 := (expr3 * expr111) in
  let expr182 := ((2 / 5 : R) * expr112) in
  let expr183 := ((-1 / 2 : R) * expr112) in
  let expr184 := ((2 / 5 : R) * expr111) in
  let expr185 := ((-1 / 2 : R) * expr111) in
  {|
    VolumeIntegral.dg_volume_integral_Ex_0 := 0;
    VolumeIntegral.dg_volume_integral_Ex_1 := 0;
    VolumeIntegral.dg_volume_integral_Ex_2 := 0;
    VolumeIntegral.dg_volume_integral_Ex_3 := ((expr1 * expr1 * expr121) + (expr13 * expr1 * expr122) + (expr1 * expr1 *
      expr123) + (expr1 * expr13 * expr124) + (expr13 * expr13 * expr125) + (expr1 * expr13 * expr126) + (expr1 * expr1
      * expr127) + (expr13 * expr1 * expr128) + (expr1 * expr1 * expr129));
    VolumeIntegral.dg_volume_integral_Ex_4 := ((expr1 * expr1 * expr4 * expr121) + (expr1 * expr1 * expr3 * expr123) +
      (expr1 * expr13 * expr4 * expr124) + (expr1 * expr13 * expr3 * expr126) + (expr1 * expr1 * expr4 * expr127) +
      (expr1 * expr1 * expr3 * expr129));
    VolumeIntegral.dg_volume_integral_Ex_5 := ((expr1 * expr1 * (2 / 5 : R) * expr121) + (expr13 * expr1 * (-1 / 2 : R)
      * expr122) + (expr1 * expr1 * (2 / 5 : R) * expr123) + (expr1 * expr13 * (2 / 5 : R) * expr124) + (expr13 * expr13
      * (-1 / 2 : R) * expr125) + (expr1 * expr13 * (2 / 5 : R) * expr126) + (expr1 * expr1 * (2 / 5 : R) * expr127) +
      (expr13 * expr1 * (-1 / 2 : R) * expr128) + (expr1 * expr1 * (2 / 5 : R) * expr129));
    VolumeIntegral.dg_volume_integral_Ex_6 := ((expr1 * expr1 * expr112 * expr121) + (expr13 * expr1 * expr112 *
      expr122) + (expr1 * expr1 * expr112 * expr123) + (expr1 * expr1 * expr111 * expr127) + (expr13 * expr1 * expr111 *
      expr128) + (expr1 * expr1 * expr111 * expr129));
    VolumeIntegral.dg_volume_integral_Ex_7 := ((expr1 * expr1 * expr178 * expr121) + (expr1 * expr1 * expr179 * expr123)
      + (expr1 * expr1 * expr180 * expr127) + (expr1 * expr1 * expr181 * expr129));
    VolumeIntegral.dg_volume_integral_Ex_8 := ((expr1 * expr1 * expr182 * expr121) + (expr13 * expr1 * expr183 *
      expr122) + (expr1 * expr1 * expr182 * expr123) + (expr1 * expr1 * expr184 * expr127) + (expr13 * expr1 * expr185 *
      expr128) + (expr1 * expr1 * expr184 * expr129));
    VolumeIntegral.dg_volume_integral_Ey_0 := 0;
    VolumeIntegral.dg_volume_integral_Ey_1 := 0;
    VolumeIntegral.dg_volume_integral_Ey_2 := 0;
    VolumeIntegral.dg_volume_integral_Ey_3 := 0;
    VolumeIntegral.dg_volume_integral_Ey_4 := 0;
    VolumeIntegral.dg_volume_integral_Ey_5 := 0;
    VolumeIntegral.dg_volume_integral_Ey_6 := 0;
    VolumeIntegral.dg_volume_integral_Ey_7 := 0;
    VolumeIntegral.dg_volume_integral_Ey_8 := 0;
    VolumeIntegral.dg_volume_integral_Ez_0 := 0;
    VolumeIntegral.dg_volume_integral_Ez_1 := 0;
    VolumeIntegral.dg_volume_integral_Ez_2 := 0;
    VolumeIntegral.dg_volume_integral_Ez_3 := ((expr1 * expr1 * expr137) + (expr13 * expr1 * expr140) + (expr1 * expr1 *
      expr143) + (expr1 * expr13 * expr146) + (expr13 * expr13 * expr147) + (expr1 * expr13 * expr148) + (expr1 * expr1
      * expr151) + (expr13 * expr1 * expr152) + (expr1 * expr1 * expr153));
    VolumeIntegral.dg_volume_integral_Ez_4 := ((expr1 * expr1 * expr4 * expr137) + (expr1 * expr1 * expr3 * expr143) +
      (expr1 * expr13 * expr4 * expr146) + (expr1 * expr13 * expr3 * expr148) + (expr1 * expr1 * expr4 * expr151) +
      (expr1 * expr1 * expr3 * expr153));
    VolumeIntegral.dg_volume_integral_Ez_5 := ((expr1 * expr1 * (2 / 5 : R) * expr137) + (expr13 * expr1 * (-1 / 2 : R)
      * expr140) + (expr1 * expr1 * (2 / 5 : R) * expr143) + (expr1 * expr13 * (2 / 5 : R) * expr146) + (expr13 * expr13
      * (-1 / 2 : R) * expr147) + (expr1 * expr13 * (2 / 5 : R) * expr148) + (expr1 * expr1 * (2 / 5 : R) * expr151) +
      (expr13 * expr1 * (-1 / 2 : R) * expr152) + (expr1 * expr1 * (2 / 5 : R) * expr153));
    VolumeIntegral.dg_volume_integral_Ez_6 := ((expr1 * expr1 * expr112 * expr137) + (expr13 * expr1 * expr112 *
      expr140) + (expr1 * expr1 * expr112 * expr143) + (expr1 * expr1 * expr111 * expr151) + (expr13 * expr1 * expr111 *
      expr152) + (expr1 * expr1 * expr111 * expr153));
    VolumeIntegral.dg_volume_integral_Ez_7 := ((expr1 * expr1 * expr178 * expr137) + (expr1 * expr1 * expr179 * expr143)
      + (expr1 * expr1 * expr180 * expr151) + (expr1 * expr1 * expr181 * expr153));
    VolumeIntegral.dg_volume_integral_Ez_8 := ((expr1 * expr1 * expr182 * expr137) + (expr13 * expr1 * expr183 *
      expr140) + (expr1 * expr1 * expr182 * expr143) + (expr1 * expr1 * expr184 * expr151) + (expr13 * expr1 * expr185 *
      expr152) + (expr1 * expr1 * expr184 * expr153));
    VolumeIntegral.dg_volume_integral_Bx_0 := 0;
    VolumeIntegral.dg_volume_integral_Bx_1 := 0;
    VolumeIntegral.dg_volume_integral_Bx_2 := 0;
    VolumeIntegral.dg_volume_integral_Bx_3 := ((expr1 * expr1 * expr61) + (expr13 * expr1 * expr65) + (expr1 * expr1 *
      expr69) + (expr1 * expr13 * expr73) + (expr13 * expr13 * expr75) + (expr1 * expr13 * expr77) + (expr1 * expr1 *
      expr81) + (expr13 * expr1 * expr83) + (expr1 * expr1 * expr85));
    VolumeIntegral.dg_volume_integral_Bx_4 := ((expr1 * expr1 * expr4 * expr61) + (expr1 * expr1 * expr3 * expr69) +
      (expr1 * expr13 * expr4 * expr73) + (expr1 * expr13 * expr3 * expr77) + (expr1 * expr1 * expr4 * expr81) + (expr1
      * expr1 * expr3 * expr85));
    VolumeIntegral.dg_volume_integral_Bx_5 := ((expr1 * expr1 * (2 / 5 : R) * expr61) + (expr13 * expr1 * (-1 / 2 : R) *
      expr65) + (expr1 * expr1 * (2 / 5 : R) * expr69) + (expr1 * expr13 * (2 / 5 : R) * expr73) + (expr13 * expr13 *
      (-1 / 2 : R) * expr75) + (expr1 * expr13 * (2 / 5 : R) * expr77) + (expr1 * expr1 * (2 / 5 : R) * expr81) +
      (expr13 * expr1 * (-1 / 2 : R) * expr83) + (expr1 * expr1 * (2 / 5 : R) * expr85));
    VolumeIntegral.dg_volume_integral_Bx_6 := ((expr1 * expr1 * expr112 * expr61) + (expr13 * expr1 * expr112 * expr65)
      + (expr1 * expr1 * expr112 * expr69) + (expr1 * expr1 * expr111 * expr81) + (expr13 * expr1 * expr111 * expr83) +
      (expr1 * expr1 * expr111 * expr85));
    VolumeIntegral.dg_volume_integral_Bx_7 := ((expr1 * expr1 * expr178 * expr61) + (expr1 * expr1 * expr179 * expr69) +
      (expr1 * expr1 * expr180 * expr81) + (expr1 * expr1 * expr181 * expr85));
    VolumeIntegral.dg_volume_integral_Bx_8 := ((expr1 * expr1 * expr182 * expr61) + (expr13 * expr1 * expr183 * expr65)
      + (expr1 * expr1 * expr182 * expr69) + (expr1 * expr1 * expr184 * expr81) + (expr13 * expr1 * expr185 * expr83) +
      (expr1 * expr1 * expr184 * expr85));
    VolumeIntegral.dg_volume_integral_By_0 := 0;
    VolumeIntegral.dg_volume_integral_By_1 := 0;
    VolumeIntegral.dg_volume_integral_By_2 := 0;
    VolumeIntegral.dg_volume_integral_By_3 := 0;
    VolumeIntegral.dg_volume_integral_By_4 := 0;
    VolumeIntegral.dg_volume_integral_By_5 := 0;
    VolumeIntegral.dg_volume_integral_By_6 := 0;
    VolumeIntegral.dg_volume_integral_By_7 := 0;
    VolumeIntegral.dg_volume_integral_By_8 := 0;
    VolumeIntegral.dg_volume_integral_Bz_0 := 0;
    VolumeIntegral.dg_volume_integral_Bz_1 := 0;
    VolumeIntegral.dg_volume_integral_Bz_2 := 0;
    VolumeIntegral.dg_volume_integral_Bz_3 := ((expr1 * expr1 * expr161) + (expr13 * expr1 * expr164) + (expr1 * expr1 *
      expr167) + (expr1 * expr13 * expr170) + (expr13 * expr13 * expr171) + (expr1 * expr13 * expr172) + (expr1 * expr1
      * expr175) + (expr13 * expr1 * expr176) + (expr1 * expr1 * expr177));
    VolumeIntegral.dg_volume_integral_Bz_4 := ((expr1 * expr1 * expr4 * expr161) + (expr1 * expr1 * expr3 * expr167) +
      (expr1 * expr13 * expr4 * expr170) + (expr1 * expr13 * expr3 * expr172) + (expr1 * expr1 * expr4 * expr175) +
      (expr1 * expr1 * expr3 * expr177));
    VolumeIntegral.dg_volume_integral_Bz_5 := ((expr1 * expr1 * (2 / 5 : R) * expr161) + (expr13 * expr1 * (-1 / 2 : R)
      * expr164) + (expr1 * expr1 * (2 / 5 : R) * expr167) + (expr1 * expr13 * (2 / 5 : R) * expr170) + (expr13 * expr13
      * (-1 / 2 : R) * expr171) + (expr1 * expr13 * (2 / 5 : R) * expr172) + (expr1 * expr1 * (2 / 5 : R) * expr175) +
      (expr13 * expr1 * (-1 / 2 : R) * expr176) + (expr1 * expr1 * (2 / 5 : R) * expr177));
    VolumeIntegral.dg_volume_integral_Bz_6 := ((expr1 * expr1 * expr112 * expr161) + (expr13 * expr1 * expr112 *
      expr164) + (expr1 * expr1 * expr112 * expr167) + (expr1 * expr1 * expr111 * expr175) + (expr13 * expr1 * expr111 *
      expr176) + (expr1 * expr1 * expr111 * expr177));
    VolumeIntegral.dg_volume_integral_Bz_7 := ((expr1 * expr1 * expr178 * expr161) + (expr1 * expr1 * expr179 * expr167)
      + (expr1 * expr1 * expr180 * expr175) + (expr1 * expr1 * expr181 * expr177));
    VolumeIntegral.dg_volume_integral_Bz_8 := ((expr1 * expr1 * expr182 * expr161) + (expr13 * expr1 * expr183 *
      expr164) + (expr1 * expr1 * expr182 * expr167) + (expr1 * expr1 * expr184 * expr175) + (expr13 * expr1 * expr185 *
      expr176) + (expr1 * expr1 * expr184 * expr177));
  |}.

Definition volumeIntegrals (C : Coordinates.t) (P : Parameters.t) (U_DG : ModalState.t) : VolumeIntegral2D.t :=
  {|
    VolumeIntegral2D.xVolumeIntegral := xVolumeIntegralExprs C P U_DG;
    VolumeIntegral2D.yVolumeIntegral := yVolumeIntegralExprs C P U_DG;
  |}.

Theorem xVolumeIntegralConsistent (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Ex_0 := U.(State.Ex);
        ModalState.dg_state_Ex_1 := 0;
        ModalState.dg_state_Ex_2 := 0;
        ModalState.dg_state_Ex_3 := 0;
        ModalState.dg_state_Ex_4 := 0;
        ModalState.dg_state_Ex_5 := 0;
        ModalState.dg_state_Ex_6 := 0;
        ModalState.dg_state_Ex_7 := 0;
        ModalState.dg_state_Ex_8 := 0;
        ModalState.dg_state_Ey_0 := U.(State.Ey);
        ModalState.dg_state_Ey_1 := 0;
        ModalState.dg_state_Ey_2 := 0;
        ModalState.dg_state_Ey_3 := 0;
        ModalState.dg_state_Ey_4 := 0;
        ModalState.dg_state_Ey_5 := 0;
        ModalState.dg_state_Ey_6 := 0;
        ModalState.dg_state_Ey_7 := 0;
        ModalState.dg_state_Ey_8 := 0;
        ModalState.dg_state_Ez_0 := U.(State.Ez);
        ModalState.dg_state_Ez_1 := 0;
        ModalState.dg_state_Ez_2 := 0;
        ModalState.dg_state_Ez_3 := 0;
        ModalState.dg_state_Ez_4 := 0;
        ModalState.dg_state_Ez_5 := 0;
        ModalState.dg_state_Ez_6 := 0;
        ModalState.dg_state_Ez_7 := 0;
        ModalState.dg_state_Ez_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
      |} in
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ex_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ey_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ez_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bx_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_By_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bz_0)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Theorem yVolumeIntegralConsistent (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Ex_0 := U.(State.Ex);
        ModalState.dg_state_Ex_1 := 0;
        ModalState.dg_state_Ex_2 := 0;
        ModalState.dg_state_Ex_3 := 0;
        ModalState.dg_state_Ex_4 := 0;
        ModalState.dg_state_Ex_5 := 0;
        ModalState.dg_state_Ex_6 := 0;
        ModalState.dg_state_Ex_7 := 0;
        ModalState.dg_state_Ex_8 := 0;
        ModalState.dg_state_Ey_0 := U.(State.Ey);
        ModalState.dg_state_Ey_1 := 0;
        ModalState.dg_state_Ey_2 := 0;
        ModalState.dg_state_Ey_3 := 0;
        ModalState.dg_state_Ey_4 := 0;
        ModalState.dg_state_Ey_5 := 0;
        ModalState.dg_state_Ey_6 := 0;
        ModalState.dg_state_Ey_7 := 0;
        ModalState.dg_state_Ey_8 := 0;
        ModalState.dg_state_Ez_0 := U.(State.Ez);
        ModalState.dg_state_Ez_1 := 0;
        ModalState.dg_state_Ez_2 := 0;
        ModalState.dg_state_Ez_3 := 0;
        ModalState.dg_state_Ez_4 := 0;
        ModalState.dg_state_Ez_5 := 0;
        ModalState.dg_state_Ez_6 := 0;
        ModalState.dg_state_Ez_7 := 0;
        ModalState.dg_state_Ez_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
      |} in
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ex_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ey_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ez_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bx_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_By_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bz_0)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Theorem xVolumeIntegralLinearityPreservation (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Ex_0 := U.(State.Ex);
        ModalState.dg_state_Ex_1 := 0;
        ModalState.dg_state_Ex_2 := 0;
        ModalState.dg_state_Ex_3 := 0;
        ModalState.dg_state_Ex_4 := 0;
        ModalState.dg_state_Ex_5 := 0;
        ModalState.dg_state_Ex_6 := 0;
        ModalState.dg_state_Ex_7 := 0;
        ModalState.dg_state_Ex_8 := 0;
        ModalState.dg_state_Ey_0 := U.(State.Ey);
        ModalState.dg_state_Ey_1 := 0;
        ModalState.dg_state_Ey_2 := 0;
        ModalState.dg_state_Ey_3 := 0;
        ModalState.dg_state_Ey_4 := 0;
        ModalState.dg_state_Ey_5 := 0;
        ModalState.dg_state_Ey_6 := 0;
        ModalState.dg_state_Ey_7 := 0;
        ModalState.dg_state_Ey_8 := 0;
        ModalState.dg_state_Ez_0 := U.(State.Ez);
        ModalState.dg_state_Ez_1 := 0;
        ModalState.dg_state_Ez_2 := 0;
        ModalState.dg_state_Ez_3 := 0;
        ModalState.dg_state_Ez_4 := 0;
        ModalState.dg_state_Ez_5 := 0;
        ModalState.dg_state_Ez_6 := 0;
        ModalState.dg_state_Ez_7 := 0;
        ModalState.dg_state_Ez_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
      |} in
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ex_1)) = 4 * (xFluxExprs C P U).(Flux.flux_Ex) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ey_1)) = 4 * (xFluxExprs C P U).(Flux.flux_Ey) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ez_1)) = 4 * (xFluxExprs C P U).(Flux.flux_Ez) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bx_1)) = 4 * (xFluxExprs C P U).(Flux.flux_Bx) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_By_1)) = 4 * (xFluxExprs C P U).(Flux.flux_By) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bz_1)) = 4 * (xFluxExprs C P U).(Flux.flux_Bz).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

Theorem yVolumeIntegralLinearityPreservation (C : Coordinates.t) (U : State.t)
    (P : Parameters.t) :
    let U_DG : ModalState.t :=
      {|
        ModalState.dg_state_Ex_0 := U.(State.Ex);
        ModalState.dg_state_Ex_1 := 0;
        ModalState.dg_state_Ex_2 := 0;
        ModalState.dg_state_Ex_3 := 0;
        ModalState.dg_state_Ex_4 := 0;
        ModalState.dg_state_Ex_5 := 0;
        ModalState.dg_state_Ex_6 := 0;
        ModalState.dg_state_Ex_7 := 0;
        ModalState.dg_state_Ex_8 := 0;
        ModalState.dg_state_Ey_0 := U.(State.Ey);
        ModalState.dg_state_Ey_1 := 0;
        ModalState.dg_state_Ey_2 := 0;
        ModalState.dg_state_Ey_3 := 0;
        ModalState.dg_state_Ey_4 := 0;
        ModalState.dg_state_Ey_5 := 0;
        ModalState.dg_state_Ey_6 := 0;
        ModalState.dg_state_Ey_7 := 0;
        ModalState.dg_state_Ey_8 := 0;
        ModalState.dg_state_Ez_0 := U.(State.Ez);
        ModalState.dg_state_Ez_1 := 0;
        ModalState.dg_state_Ez_2 := 0;
        ModalState.dg_state_Ez_3 := 0;
        ModalState.dg_state_Ez_4 := 0;
        ModalState.dg_state_Ez_5 := 0;
        ModalState.dg_state_Ez_6 := 0;
        ModalState.dg_state_Ez_7 := 0;
        ModalState.dg_state_Ez_8 := 0;
        ModalState.dg_state_Bx_0 := U.(State.Bx);
        ModalState.dg_state_Bx_1 := 0;
        ModalState.dg_state_Bx_2 := 0;
        ModalState.dg_state_Bx_3 := 0;
        ModalState.dg_state_Bx_4 := 0;
        ModalState.dg_state_Bx_5 := 0;
        ModalState.dg_state_Bx_6 := 0;
        ModalState.dg_state_Bx_7 := 0;
        ModalState.dg_state_Bx_8 := 0;
        ModalState.dg_state_By_0 := U.(State.By);
        ModalState.dg_state_By_1 := 0;
        ModalState.dg_state_By_2 := 0;
        ModalState.dg_state_By_3 := 0;
        ModalState.dg_state_By_4 := 0;
        ModalState.dg_state_By_5 := 0;
        ModalState.dg_state_By_6 := 0;
        ModalState.dg_state_By_7 := 0;
        ModalState.dg_state_By_8 := 0;
        ModalState.dg_state_Bz_0 := U.(State.Bz);
        ModalState.dg_state_Bz_1 := 0;
        ModalState.dg_state_Bz_2 := 0;
        ModalState.dg_state_Bz_3 := 0;
        ModalState.dg_state_Bz_4 := 0;
        ModalState.dg_state_Bz_5 := 0;
        ModalState.dg_state_Bz_6 := 0;
        ModalState.dg_state_Bz_7 := 0;
        ModalState.dg_state_Bz_8 := 0;
      |} in
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ex_3)) = 4 * (yFluxExprs C P U).(Flux.flux_Ex) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ey_3)) = 4 * (yFluxExprs C P U).(Flux.flux_Ey) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ez_3)) = 4 * (yFluxExprs C P U).(Flux.flux_Ez) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bx_3)) = 4 * (yFluxExprs C P U).(Flux.flux_Bx) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_By_3)) = 4 * (yFluxExprs C P U).(Flux.flux_By) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bz_3)) = 4 * (yFluxExprs C P U).(Flux.flux_Bz).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

End maxwell_2d_p2_modal_dg.

  Module maxwell_2d_ssp_rk3.

Import maxwell_2d.

Module Stage.
    Record t := mk {
        stage_Ex : R;
  stage_Ey : R;
  stage_Ez : R;
  stage_Bx : R;
  stage_By : R;
  stage_Bz : R;
    }.
End Stage.

Module StageFamily.
    Record t := mk {
        stage1 : Stage.t;
  stage2 : Stage.t;
  stage3 : Stage.t;
    }.
End StageFamily.

Module Stages2D.
    Record t := mk {
        xStageFamily : StageFamily.t;
  yStageFamily : StageFamily.t;
  sourceStageFamily : StageFamily.t;
    }.
End Stages2D.

Definition xStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let y0 := C0.(Coordinates.y) in
  let y1 := C1.(Coordinates.y) in
  let y2 := C2.(Coordinates.y) in
  let Ex0 := U0.(State.Ex) in
  let Ex1 := U1.(State.Ex) in
  let Ex2 := U2.(State.Ex) in
  let Ey0 := U0.(State.Ey) in
  let Ey1 := U1.(State.Ey) in
  let Ey2 := U2.(State.Ey) in
  let Ez0 := U0.(State.Ez) in
  let Ez1 := U1.(State.Ez) in
  let Ez2 := U2.(State.Ez) in
  let Bx0 := U0.(State.Bx) in
  let Bx1 := U1.(State.Bx) in
  let Bx2 := U2.(State.Bx) in
  let By0 := U0.(State.By) in
  let By1 := U1.(State.By) in
  let By2 := U2.(State.By) in
  let Bz0 := U0.(State.Bz) in
  let Bz1 := U1.(State.Bz) in
  let Bz2 := U2.(State.Bz) in
  let Ex0_rhs := U0_RHS.(State.Ex) in
  let Ex1_rhs := U1_RHS.(State.Ex) in
  let Ex2_rhs := U2_RHS.(State.Ex) in
  let Ey0_rhs := U0_RHS.(State.Ey) in
  let Ey1_rhs := U1_RHS.(State.Ey) in
  let Ey2_rhs := U2_RHS.(State.Ey) in
  let Ez0_rhs := U0_RHS.(State.Ez) in
  let Ez1_rhs := U1_RHS.(State.Ez) in
  let Ez2_rhs := U2_RHS.(State.Ez) in
  let Bx0_rhs := U0_RHS.(State.Bx) in
  let Bx1_rhs := U1_RHS.(State.Bx) in
  let Bx2_rhs := U2_RHS.(State.Bx) in
  let By0_rhs := U0_RHS.(State.By) in
  let By1_rhs := U1_RHS.(State.By) in
  let By2_rhs := U2_RHS.(State.By) in
  let Bz0_rhs := U0_RHS.(State.Bz) in
  let Bz1_rhs := U1_RHS.(State.Bz) in
  let Bz2_rhs := U2_RHS.(State.Bz) in
  let c := P.(Parameters.c) in
  {|
    StageFamily.stage1 :=
      {|
        Stage.stage_Ex := (Ex0 + (dt * Ex0_rhs));
        Stage.stage_Ey := (Ey0 + (dt * Ey0_rhs));
        Stage.stage_Ez := (Ez0 + (dt * Ez0_rhs));
        Stage.stage_Bx := (Bx0 + (dt * Bx0_rhs));
        Stage.stage_By := (By0 + (dt * By0_rhs));
        Stage.stage_Bz := (Bz0 + (dt * Bz0_rhs));
      |};
    StageFamily.stage2 :=
      {|
        Stage.stage_Ex := (((3 / 4 : R) * Ex0) + ((1 / 4 : R) * (Ex1 + (dt * Ex1_rhs))));
        Stage.stage_Ey := (((3 / 4 : R) * Ey0) + ((1 / 4 : R) * (Ey1 + (dt * Ey1_rhs))));
        Stage.stage_Ez := (((3 / 4 : R) * Ez0) + ((1 / 4 : R) * (Ez1 + (dt * Ez1_rhs))));
        Stage.stage_Bx := (((3 / 4 : R) * Bx0) + ((1 / 4 : R) * (Bx1 + (dt * Bx1_rhs))));
        Stage.stage_By := (((3 / 4 : R) * By0) + ((1 / 4 : R) * (By1 + (dt * By1_rhs))));
        Stage.stage_Bz := (((3 / 4 : R) * Bz0) + ((1 / 4 : R) * (Bz1 + (dt * Bz1_rhs))));
      |};
    StageFamily.stage3 :=
      {|
        Stage.stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))));
        Stage.stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))));
        Stage.stage_Ez := (((1 / 3) * Ez0) + ((2 / 3) * (Ez2 + (dt * Ez2_rhs))));
        Stage.stage_Bx := (((1 / 3) * Bx0) + ((2 / 3) * (Bx2 + (dt * Bx2_rhs))));
        Stage.stage_By := (((1 / 3) * By0) + ((2 / 3) * (By2 + (dt * By2_rhs))));
        Stage.stage_Bz := (((1 / 3) * Bz0) + ((2 / 3) * (Bz2 + (dt * Bz2_rhs))));
      |};
  |}.

Definition yStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let y0 := C0.(Coordinates.y) in
  let y1 := C1.(Coordinates.y) in
  let y2 := C2.(Coordinates.y) in
  let Ex0 := U0.(State.Ex) in
  let Ex1 := U1.(State.Ex) in
  let Ex2 := U2.(State.Ex) in
  let Ey0 := U0.(State.Ey) in
  let Ey1 := U1.(State.Ey) in
  let Ey2 := U2.(State.Ey) in
  let Ez0 := U0.(State.Ez) in
  let Ez1 := U1.(State.Ez) in
  let Ez2 := U2.(State.Ez) in
  let Bx0 := U0.(State.Bx) in
  let Bx1 := U1.(State.Bx) in
  let Bx2 := U2.(State.Bx) in
  let By0 := U0.(State.By) in
  let By1 := U1.(State.By) in
  let By2 := U2.(State.By) in
  let Bz0 := U0.(State.Bz) in
  let Bz1 := U1.(State.Bz) in
  let Bz2 := U2.(State.Bz) in
  let Ex0_rhs := U0_RHS.(State.Ex) in
  let Ex1_rhs := U1_RHS.(State.Ex) in
  let Ex2_rhs := U2_RHS.(State.Ex) in
  let Ey0_rhs := U0_RHS.(State.Ey) in
  let Ey1_rhs := U1_RHS.(State.Ey) in
  let Ey2_rhs := U2_RHS.(State.Ey) in
  let Ez0_rhs := U0_RHS.(State.Ez) in
  let Ez1_rhs := U1_RHS.(State.Ez) in
  let Ez2_rhs := U2_RHS.(State.Ez) in
  let Bx0_rhs := U0_RHS.(State.Bx) in
  let Bx1_rhs := U1_RHS.(State.Bx) in
  let Bx2_rhs := U2_RHS.(State.Bx) in
  let By0_rhs := U0_RHS.(State.By) in
  let By1_rhs := U1_RHS.(State.By) in
  let By2_rhs := U2_RHS.(State.By) in
  let Bz0_rhs := U0_RHS.(State.Bz) in
  let Bz1_rhs := U1_RHS.(State.Bz) in
  let Bz2_rhs := U2_RHS.(State.Bz) in
  let c := P.(Parameters.c) in
  {|
    StageFamily.stage1 :=
      {|
        Stage.stage_Ex := (Ex0 + (dt * Ex0_rhs));
        Stage.stage_Ey := (Ey0 + (dt * Ey0_rhs));
        Stage.stage_Ez := (Ez0 + (dt * Ez0_rhs));
        Stage.stage_Bx := (Bx0 + (dt * Bx0_rhs));
        Stage.stage_By := (By0 + (dt * By0_rhs));
        Stage.stage_Bz := (Bz0 + (dt * Bz0_rhs));
      |};
    StageFamily.stage2 :=
      {|
        Stage.stage_Ex := (((3 / 4 : R) * Ex0) + ((1 / 4 : R) * (Ex1 + (dt * Ex1_rhs))));
        Stage.stage_Ey := (((3 / 4 : R) * Ey0) + ((1 / 4 : R) * (Ey1 + (dt * Ey1_rhs))));
        Stage.stage_Ez := (((3 / 4 : R) * Ez0) + ((1 / 4 : R) * (Ez1 + (dt * Ez1_rhs))));
        Stage.stage_Bx := (((3 / 4 : R) * Bx0) + ((1 / 4 : R) * (Bx1 + (dt * Bx1_rhs))));
        Stage.stage_By := (((3 / 4 : R) * By0) + ((1 / 4 : R) * (By1 + (dt * By1_rhs))));
        Stage.stage_Bz := (((3 / 4 : R) * Bz0) + ((1 / 4 : R) * (Bz1 + (dt * Bz1_rhs))));
      |};
    StageFamily.stage3 :=
      {|
        Stage.stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))));
        Stage.stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))));
        Stage.stage_Ez := (((1 / 3) * Ez0) + ((2 / 3) * (Ez2 + (dt * Ez2_rhs))));
        Stage.stage_Bx := (((1 / 3) * Bx0) + ((2 / 3) * (Bx2 + (dt * Bx2_rhs))));
        Stage.stage_By := (((1 / 3) * By0) + ((2 / 3) * (By2 + (dt * By2_rhs))));
        Stage.stage_Bz := (((1 / 3) * Bz0) + ((2 / 3) * (Bz2 + (dt * Bz2_rhs))));
      |};
  |}.

Definition sourceStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let y0 := C0.(Coordinates.y) in
  let y1 := C1.(Coordinates.y) in
  let y2 := C2.(Coordinates.y) in
  let Ex0 := U0.(State.Ex) in
  let Ex1 := U1.(State.Ex) in
  let Ex2 := U2.(State.Ex) in
  let Ey0 := U0.(State.Ey) in
  let Ey1 := U1.(State.Ey) in
  let Ey2 := U2.(State.Ey) in
  let Ez0 := U0.(State.Ez) in
  let Ez1 := U1.(State.Ez) in
  let Ez2 := U2.(State.Ez) in
  let Bx0 := U0.(State.Bx) in
  let Bx1 := U1.(State.Bx) in
  let Bx2 := U2.(State.Bx) in
  let By0 := U0.(State.By) in
  let By1 := U1.(State.By) in
  let By2 := U2.(State.By) in
  let Bz0 := U0.(State.Bz) in
  let Bz1 := U1.(State.Bz) in
  let Bz2 := U2.(State.Bz) in
  let Ex0_rhs := U0_RHS.(State.Ex) in
  let Ex1_rhs := U1_RHS.(State.Ex) in
  let Ex2_rhs := U2_RHS.(State.Ex) in
  let Ey0_rhs := U0_RHS.(State.Ey) in
  let Ey1_rhs := U1_RHS.(State.Ey) in
  let Ey2_rhs := U2_RHS.(State.Ey) in
  let Ez0_rhs := U0_RHS.(State.Ez) in
  let Ez1_rhs := U1_RHS.(State.Ez) in
  let Ez2_rhs := U2_RHS.(State.Ez) in
  let Bx0_rhs := U0_RHS.(State.Bx) in
  let Bx1_rhs := U1_RHS.(State.Bx) in
  let Bx2_rhs := U2_RHS.(State.Bx) in
  let By0_rhs := U0_RHS.(State.By) in
  let By1_rhs := U1_RHS.(State.By) in
  let By2_rhs := U2_RHS.(State.By) in
  let Bz0_rhs := U0_RHS.(State.Bz) in
  let Bz1_rhs := U1_RHS.(State.Bz) in
  let Bz2_rhs := U2_RHS.(State.Bz) in
  let c := P.(Parameters.c) in
  {|
    StageFamily.stage1 :=
      {|
        Stage.stage_Ex := (Ex0 + (dt * Ex0_rhs));
        Stage.stage_Ey := (Ey0 + (dt * Ey0_rhs));
        Stage.stage_Ez := (Ez0 + (dt * Ez0_rhs));
        Stage.stage_Bx := (Bx0 + (dt * Bx0_rhs));
        Stage.stage_By := (By0 + (dt * By0_rhs));
        Stage.stage_Bz := (Bz0 + (dt * Bz0_rhs));
      |};
    StageFamily.stage2 :=
      {|
        Stage.stage_Ex := (((3 / 4 : R) * Ex0) + ((1 / 4 : R) * (Ex1 + (dt * Ex1_rhs))));
        Stage.stage_Ey := (((3 / 4 : R) * Ey0) + ((1 / 4 : R) * (Ey1 + (dt * Ey1_rhs))));
        Stage.stage_Ez := (((3 / 4 : R) * Ez0) + ((1 / 4 : R) * (Ez1 + (dt * Ez1_rhs))));
        Stage.stage_Bx := (((3 / 4 : R) * Bx0) + ((1 / 4 : R) * (Bx1 + (dt * Bx1_rhs))));
        Stage.stage_By := (((3 / 4 : R) * By0) + ((1 / 4 : R) * (By1 + (dt * By1_rhs))));
        Stage.stage_Bz := (((3 / 4 : R) * Bz0) + ((1 / 4 : R) * (Bz1 + (dt * Bz1_rhs))));
      |};
    StageFamily.stage3 :=
      {|
        Stage.stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))));
        Stage.stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))));
        Stage.stage_Ez := (((1 / 3) * Ez0) + ((2 / 3) * (Ez2 + (dt * Ez2_rhs))));
        Stage.stage_Bx := (((1 / 3) * Bx0) + ((2 / 3) * (Bx2 + (dt * Bx2_rhs))));
        Stage.stage_By := (((1 / 3) * By0) + ((2 / 3) * (By2 + (dt * By2_rhs))));
        Stage.stage_Bz := (((1 / 3) * Bz0) + ((2 / 3) * (Bz2 + (dt * Bz2_rhs))));
      |};
  |}.

Definition stages (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t) (U0 : State.t) (U1 : State.t) (U2 : State.t)
    (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : Stages2D.t :=
  {|
    Stages2D.xStageFamily := xStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages2D.yStageFamily := yStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages2D.sourceStageFamily := sourceStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
  |}.

Theorem xStageConsistency (C : Coordinates.t) (U : State.t) (U_RHS : State.t) (P : Parameters.t) :
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_By)) = U.(State.By) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_By)) = U.(State.By) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_By)) = U.(State.By) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem yStageConsistency (C : Coordinates.t) (U : State.t) (U_RHS : State.t) (P : Parameters.t) :
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_By)) = U.(State.By) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_By)) = U.(State.By) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_By)) = U.(State.By) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem sourceStageConsistency (C : Coordinates.t) (U : State.t) (U_RHS : State.t) (P : Parameters.t) :
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_By)) = U.(State.By) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_By)) = U.(State.By) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_By)) = U.(State.By) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem xStageEquilibriumPreservation (C : Coordinates.t) (U : State.t) (P : Parameters.t) (dt : R) :
    let U_RHS : State.t :=
      {|
        State.Ex := 0;
        State.Ey := 0;
        State.Ez := 0;
        State.Bx := 0;
        State.By := 0;
        State.Bz := 0;
      |} in
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_By)) = U.(State.By) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_By)) = U.(State.By) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_By)) = U.(State.By) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem yStageEquilibriumPreservation (C : Coordinates.t) (U : State.t) (P : Parameters.t) (dt : R) :
    let U_RHS : State.t :=
      {|
        State.Ex := 0;
        State.Ey := 0;
        State.Ez := 0;
        State.Bx := 0;
        State.By := 0;
        State.Bz := 0;
      |} in
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_By)) = U.(State.By) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_By)) = U.(State.By) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_By)) = U.(State.By) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

Theorem sourceStageEquilibriumPreservation (C : Coordinates.t) (U : State.t) (P : Parameters.t) (dt : R) :
    let U_RHS : State.t :=
      {|
        State.Ex := 0;
        State.Ey := 0;
        State.Ez := 0;
        State.Bx := 0;
        State.By := 0;
        State.Bz := 0;
      |} in
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_By)) = U.(State.By) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_By)) = U.(State.By) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_By)) = U.(State.By) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

End maxwell_2d_ssp_rk3.