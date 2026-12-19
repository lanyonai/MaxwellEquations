(* This proof artifact has been transpiled from the output of Lanyon's internal symbolic theorem-prover, 
which implements the axioms of IEEE-754 floating-point arithmetic as detailed in https://arxiv.org/abs/2503.13877. *)

From Stdlib Require Import Reals.
From Stdlib Require Import Lra.
Open Scope R_scope.

Module hyperbolic_maxwell_2d.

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
  phi : R;
  psi : R;
    }.
End State.

Module Parameters.
    Record t := mk {
          c : R;
  chi : R;
  gamma : R;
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
  flux_phi : R;
  flux_psi : R;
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
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let phi := U.(State.phi) in
  let psi := U.(State.psi) in
  let expr1 := (c * c) in
  let expr2 := (expr1 * (chi * phi)) in
  let expr3 := (expr1 * Bz) in
  let expr4 := (gamma * psi) in
  {|
    Flux.flux_Ex := expr2;
    Flux.flux_Ey := expr3;
    Flux.flux_Ez := (-((expr1 * By)));
    Flux.flux_Bx := expr4;
    Flux.flux_By := (-(Ez));
    Flux.flux_Bz := Ey;
    Flux.flux_phi := (chi * Ex);
    Flux.flux_psi := (expr1 * (gamma * Bx));
  |}.

Definition yFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let phi := U.(State.phi) in
  let psi := U.(State.psi) in
  let expr1 := (c * c) in
  let expr2 := (expr1 * (chi * phi)) in
  let expr3 := (expr1 * Bz) in
  let expr4 := (gamma * psi) in
  {|
    Flux.flux_Ex := (-(expr3));
    Flux.flux_Ey := expr2;
    Flux.flux_Ez := (expr1 * Bx);
    Flux.flux_Bx := Ez;
    Flux.flux_By := expr4;
    Flux.flux_Bz := (-(Ex));
    Flux.flux_phi := (chi * Ey);
    Flux.flux_psi := (expr1 * (gamma * By));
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
  mu7 : R;
  mu8 : R;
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
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let phi := U.(State.phi) in
  let psi := U.(State.psi) in
  let expr1 := (c * gamma) in
  let expr2 := (-(expr1)) in
  let expr3 := (c * chi) in
  let expr4 := (-(expr3)) in
  let expr5 := (-(c)) in
  {|
    WaveSpeed.mu1 := expr2;
    WaveSpeed.mu2 := expr1;
    WaveSpeed.mu3 := expr4;
    WaveSpeed.mu4 := expr3;
    WaveSpeed.mu5 := expr5;
    WaveSpeed.mu6 := expr5;
    WaveSpeed.mu7 := c;
    WaveSpeed.mu8 := c;
  |}.

Definition yWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let phi := U.(State.phi) in
  let psi := U.(State.psi) in
  let expr1 := (c * gamma) in
  let expr2 := (-(expr1)) in
  let expr3 := (c * chi) in
  let expr4 := (-(expr3)) in
  let expr5 := (-(c)) in
  {|
    WaveSpeed.mu1 := expr2;
    WaveSpeed.mu2 := expr1;
    WaveSpeed.mu3 := expr4;
    WaveSpeed.mu4 := expr3;
    WaveSpeed.mu5 := expr5;
    WaveSpeed.mu6 := expr5;
    WaveSpeed.mu7 := c;
    WaveSpeed.mu8 := c;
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
  d_phi : R;
  d_psi : R;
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
  flux_phi : StateGradient.t;
  flux_psi : StateGradient.t;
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
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let phi := U.(State.phi) in
  let psi := U.(State.psi) in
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
        StateGradient.d_phi := (expr1 * chi);
        StateGradient.d_psi := 0;
      |};
    FluxJacobian.flux_Ey :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := expr1;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
      |};
    FluxJacobian.flux_Ez :=
      {|
        StateGradient.d_Ex := expr2;
        StateGradient.d_Ey := expr2;
        StateGradient.d_Ez := expr2;
        StateGradient.d_Bx := expr2;
        StateGradient.d_By := (-(expr1));
        StateGradient.d_Bz := expr2;
        StateGradient.d_phi := expr2;
        StateGradient.d_psi := expr2;
      |};
    FluxJacobian.flux_Bx :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := gamma;
      |};
    FluxJacobian.flux_By :=
      {|
        StateGradient.d_Ex := expr2;
        StateGradient.d_Ey := expr2;
        StateGradient.d_Ez := (-(1));
        StateGradient.d_Bx := expr2;
        StateGradient.d_By := expr2;
        StateGradient.d_Bz := expr2;
        StateGradient.d_phi := expr2;
        StateGradient.d_psi := expr2;
      |};
    FluxJacobian.flux_Bz :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 1;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
      |};
    FluxJacobian.flux_phi :=
      {|
        StateGradient.d_Ex := chi;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
      |};
    FluxJacobian.flux_psi :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := (expr1 * gamma);
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
      |};
  |}.

Definition yFluxJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobian.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let phi := U.(State.phi) in
  let psi := U.(State.psi) in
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
        StateGradient.d_phi := expr1;
        StateGradient.d_psi := expr1;
      |};
    FluxJacobian.flux_Ey :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := (expr2 * chi);
        StateGradient.d_psi := 0;
      |};
    FluxJacobian.flux_Ez :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := expr2;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
      |};
    FluxJacobian.flux_Bx :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 1;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
      |};
    FluxJacobian.flux_By :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := gamma;
      |};
    FluxJacobian.flux_Bz :=
      {|
        StateGradient.d_Ex := (-(1));
        StateGradient.d_Ey := expr1;
        StateGradient.d_Ez := expr1;
        StateGradient.d_Bx := expr1;
        StateGradient.d_By := expr1;
        StateGradient.d_Bz := expr1;
        StateGradient.d_phi := expr1;
        StateGradient.d_psi := expr1;
      |};
    FluxJacobian.flux_phi :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := chi;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
      |};
    FluxJacobian.flux_psi :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := (expr2 * gamma);
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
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
  lambda7 : R;
  lambda8 : R;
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
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let phi := U.(State.phi) in
  let psi := U.(State.psi) in
  let expr1 := (c * gamma) in
  let expr2 := (-(expr1)) in
  let expr3 := (c * chi) in
  let expr4 := (-(expr3)) in
  let expr5 := (-(c)) in
  {|
    FluxJacobianEigen.lambda1 := expr2;
    FluxJacobianEigen.lambda2 := expr1;
    FluxJacobianEigen.lambda3 := expr4;
    FluxJacobianEigen.lambda4 := expr3;
    FluxJacobianEigen.lambda5 := expr5;
    FluxJacobianEigen.lambda6 := expr5;
    FluxJacobianEigen.lambda7 := c;
    FluxJacobianEigen.lambda8 := c;
  |}.

Definition yFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let phi := U.(State.phi) in
  let psi := U.(State.psi) in
  let expr1 := (c * gamma) in
  let expr2 := (-(expr1)) in
  let expr3 := (c * chi) in
  let expr4 := (-(expr3)) in
  let expr5 := (-(c)) in
  {|
    FluxJacobianEigen.lambda1 := expr2;
    FluxJacobianEigen.lambda2 := expr1;
    FluxJacobianEigen.lambda3 := expr4;
    FluxJacobianEigen.lambda4 := expr3;
    FluxJacobianEigen.lambda5 := expr5;
    FluxJacobianEigen.lambda6 := expr5;
    FluxJacobianEigen.lambda7 := c;
    FluxJacobianEigen.lambda8 := c;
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
    (exists r6 : R, r6 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6)) /\
    (exists r7 : R, r7 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda7)) /\
    (exists r8 : R, r8 = (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda8)).
Proof. repeat split; [ exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda7); reflexivity |
  exists (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda8); reflexivity ].
Qed.

Theorem yHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) /\
    (exists r2 : R, r2 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) /\
    (exists r3 : R, r3 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) /\
    (exists r4 : R, r4 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)) /\
    (exists r5 : R, r5 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5)) /\
    (exists r6 : R, r6 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6)) /\
    (exists r7 : R, r7 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda7)) /\
    (exists r8 : R, r8 = (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda8)).
Proof. repeat split; [ exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda7); reflexivity |
  exists (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda8); reflexivity ].
Qed.

Theorem xWaveStability (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu1))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu2))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu3))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu4))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu5))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu6))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda7)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu7))) /\
    ((Rabs (xFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda8)) <= (Rabs (xWaveSpeedExprs C P U).(WaveSpeed.mu8))).
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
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
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu6))) /\
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda7)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu7))) /\
    ((Rabs (yFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda8)) <= (Rabs (yWaveSpeedExprs C P U).(WaveSpeed.mu8))).
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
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
  phi_x : R;
  psi_x : R;
  Ex_y : R;
  Ey_y : R;
  Ez_y : R;
  Bx_y : R;
  By_y : R;
  Bz_y : R;
  phi_y : R;
  psi_y : R;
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
  diffusive_flux_phi : R;
  diffusive_flux_psi : R;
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
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let phi := U.(State.phi) in
  let psi := U.(State.psi) in
  let Ex_x := DU.(SpatialGradient.Ex_x) in
  let Ey_x := DU.(SpatialGradient.Ey_x) in
  let Ez_x := DU.(SpatialGradient.Ez_x) in
  let Bx_x := DU.(SpatialGradient.Bx_x) in
  let By_x := DU.(SpatialGradient.By_x) in
  let Bz_x := DU.(SpatialGradient.Bz_x) in
  let phi_x := DU.(SpatialGradient.phi_x) in
  let psi_x := DU.(SpatialGradient.psi_x) in
  let Ex_y := DU.(SpatialGradient.Ex_y) in
  let Ey_y := DU.(SpatialGradient.Ey_y) in
  let Ez_y := DU.(SpatialGradient.Ez_y) in
  let Bx_y := DU.(SpatialGradient.Bx_y) in
  let By_y := DU.(SpatialGradient.By_y) in
  let Bz_y := DU.(SpatialGradient.Bz_y) in
  let phi_y := DU.(SpatialGradient.phi_y) in
  let psi_y := DU.(SpatialGradient.psi_y) in

  {|
    DiffusiveFlux.diffusive_flux_Ex := 0;
    DiffusiveFlux.diffusive_flux_Ey := 0;
    DiffusiveFlux.diffusive_flux_Ez := 0;
    DiffusiveFlux.diffusive_flux_Bx := 0;
    DiffusiveFlux.diffusive_flux_By := 0;
    DiffusiveFlux.diffusive_flux_Bz := 0;
    DiffusiveFlux.diffusive_flux_phi := 0;
    DiffusiveFlux.diffusive_flux_psi := 0;
  |}.

Definition yDiffusiveFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFlux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let phi := U.(State.phi) in
  let psi := U.(State.psi) in
  let Ex_x := DU.(SpatialGradient.Ex_x) in
  let Ey_x := DU.(SpatialGradient.Ey_x) in
  let Ez_x := DU.(SpatialGradient.Ez_x) in
  let Bx_x := DU.(SpatialGradient.Bx_x) in
  let By_x := DU.(SpatialGradient.By_x) in
  let Bz_x := DU.(SpatialGradient.Bz_x) in
  let phi_x := DU.(SpatialGradient.phi_x) in
  let psi_x := DU.(SpatialGradient.psi_x) in
  let Ex_y := DU.(SpatialGradient.Ex_y) in
  let Ey_y := DU.(SpatialGradient.Ey_y) in
  let Ez_y := DU.(SpatialGradient.Ez_y) in
  let Bx_y := DU.(SpatialGradient.Bx_y) in
  let By_y := DU.(SpatialGradient.By_y) in
  let Bz_y := DU.(SpatialGradient.Bz_y) in
  let phi_y := DU.(SpatialGradient.phi_y) in
  let psi_y := DU.(SpatialGradient.psi_y) in

  {|
    DiffusiveFlux.diffusive_flux_Ex := 0;
    DiffusiveFlux.diffusive_flux_Ey := 0;
    DiffusiveFlux.diffusive_flux_Ez := 0;
    DiffusiveFlux.diffusive_flux_Bx := 0;
    DiffusiveFlux.diffusive_flux_By := 0;
    DiffusiveFlux.diffusive_flux_Bz := 0;
    DiffusiveFlux.diffusive_flux_phi := 0;
    DiffusiveFlux.diffusive_flux_psi := 0;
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
        SpatialGradient.phi_x := 0;
        SpatialGradient.psi_x := 0;
        SpatialGradient.Ex_y := 0;
        SpatialGradient.Ey_y := 0;
        SpatialGradient.Ez_y := 0;
        SpatialGradient.Bx_y := 0;
        SpatialGradient.By_y := 0;
        SpatialGradient.Bz_y := 0;
        SpatialGradient.phi_y := 0;
        SpatialGradient.psi_y := 0;
      |} in
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ex)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ey)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ez)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Bx)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_By)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Bz)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_phi)) = 0 /\
    ((xDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_psi)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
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
        SpatialGradient.phi_x := 0;
        SpatialGradient.psi_x := 0;
        SpatialGradient.Ex_y := 0;
        SpatialGradient.Ey_y := 0;
        SpatialGradient.Ez_y := 0;
        SpatialGradient.Bx_y := 0;
        SpatialGradient.By_y := 0;
        SpatialGradient.Bz_y := 0;
        SpatialGradient.phi_y := 0;
        SpatialGradient.psi_y := 0;
      |} in
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ex)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ey)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ez)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Bx)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_By)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Bz)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_phi)) = 0 /\
    ((yDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_psi)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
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
  source_phi : R;
  source_psi : R;
    }.
End Source.

Definition SourceExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Source.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let phi := U.(State.phi) in
  let psi := U.(State.psi) in

  {|
    Source.source_Ex := 0;
    Source.source_Ey := 0;
    Source.source_Ez := 0;
    Source.source_Bx := 0;
    Source.source_By := 0;
    Source.source_Bz := 0;
    Source.source_phi := 0;
    Source.source_psi := 0;
  |}.

Module SourceSpeed.
    Record t := mk {
          mu1 : R;
  mu2 : R;
  mu3 : R;
  mu4 : R;
  mu5 : R;
  mu6 : R;
  mu7 : R;
  mu8 : R;
    }.
End SourceSpeed.

Definition SourceSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : SourceSpeed.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let phi := U.(State.phi) in
  let psi := U.(State.psi) in

  {|
    SourceSpeed.mu1 := 0;
    SourceSpeed.mu2 := 0;
    SourceSpeed.mu3 := 0;
    SourceSpeed.mu4 := 0;
    SourceSpeed.mu5 := 0;
    SourceSpeed.mu6 := 0;
    SourceSpeed.mu7 := 0;
    SourceSpeed.mu8 := 0;
  |}.

Module SourceJacobian.
    Record t := mk {
          source_Ex : StateGradient.t;
  source_Ey : StateGradient.t;
  source_Ez : StateGradient.t;
  source_Bx : StateGradient.t;
  source_By : StateGradient.t;
  source_Bz : StateGradient.t;
  source_phi : StateGradient.t;
  source_psi : StateGradient.t;
    }.
End SourceJacobian.

Definition SourceJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : SourceJacobian.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let phi := U.(State.phi) in
  let psi := U.(State.psi) in

  {|
    SourceJacobian.source_Ex :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
      |};
    SourceJacobian.source_Ey :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
      |};
    SourceJacobian.source_Ez :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
      |};
    SourceJacobian.source_Bx :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
      |};
    SourceJacobian.source_By :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
      |};
    SourceJacobian.source_Bz :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
      |};
    SourceJacobian.source_phi :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
      |};
    SourceJacobian.source_psi :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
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
  lambda7 : R;
  lambda8 : R;
    }.
End SourceJacobianEigen.

Definition SourceJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : SourceJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let Ex := U.(State.Ex) in
  let Ey := U.(State.Ey) in
  let Ez := U.(State.Ez) in
  let Bx := U.(State.Bx) in
  let By := U.(State.By) in
  let Bz := U.(State.Bz) in
  let phi := U.(State.phi) in
  let psi := U.(State.psi) in

  {|
    SourceJacobianEigen.lambda1 := 0;
    SourceJacobianEigen.lambda2 := 0;
    SourceJacobianEigen.lambda3 := 0;
    SourceJacobianEigen.lambda4 := 0;
    SourceJacobianEigen.lambda5 := 0;
    SourceJacobianEigen.lambda6 := 0;
    SourceJacobianEigen.lambda7 := 0;
    SourceJacobianEigen.lambda8 := 0;
  |}.

Theorem SourceHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda1)) /\
    (exists r2 : R, r2 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda2)) /\
    (exists r3 : R, r3 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda3)) /\
    (exists r4 : R, r4 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda4)) /\
    (exists r5 : R, r5 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda5)) /\
    (exists r6 : R, r6 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda6)) /\
    (exists r7 : R, r7 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda7)) /\
    (exists r8 : R, r8 = (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda8)).
Proof. repeat split; [ exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda1); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda2); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda3); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda4); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda5); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda6); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda7); reflexivity |
  exists (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda8); reflexivity] .
Qed.

Theorem SourceStability (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda1)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu1))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda2)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu2))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda3)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu3))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda4)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu4))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda5)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu5))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda6)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu6))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda7)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu7))) /\
    ((Rabs (SourceJacobianEigenExprs C P U).(SourceJacobianEigen.lambda8)) <= (Rabs (SourceSpeedExprs C P U).(SourceSpeed.mu8))).
Proof. intros;  repeat match goal with |- _ /\ _ => split end; [
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

End hyperbolic_maxwell_2d.

Module hyperbolic_maxwell_2d_hll.

Import hyperbolic_maxwell_2d.

Module Wave.
    Record t := mk {
          wave_Ex : R;
  wave_Ey : R;
  wave_Ez : R;
  wave_Bx : R;
  wave_By : R;
  wave_Bz : R;
  wave_phi : R;
  wave_psi : R;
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
  let phi_L := UL.(State.phi) in
  let phi_R := UR.(State.phi) in
  let psi_L := UL.(State.psi) in
  let psi_R := UR.(State.psi) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let expr1 := (Ex_R - Ex_L) in
  let expr2 := ((1 / 2 : R) * expr1) in
  let expr3 := (Rabs c) in
  let expr4 := (-(expr3)) in
  let expr5 := (expr4 + expr3) in
  let expr6 := ((1 / 2 : R) * (expr5 * expr1)) in
  let expr7 := (c * c) in
  let expr8 := ((expr7 * (chi * phi_R)) - (expr7 * (chi * phi_L))) in
  let expr9 := (expr3 - expr4) in
  let expr10 := ((expr6 - expr8) / expr9) in
  let expr11 := (Ey_R - Ey_L) in
  let expr12 := ((1 / 2 : R) * expr11) in
  let expr13 := ((1 / 2 : R) * (expr5 * expr11)) in
  let expr14 := (expr7 * Bz_R) in
  let expr15 := (expr7 * Bz_L) in
  let expr16 := ((expr13 - (expr14 - expr15)) / expr9) in
  let expr17 := (Ez_R - Ez_L) in
  let expr18 := ((1 / 2 : R) * expr17) in
  let expr19 := ((1 / 2 : R) * (expr5 * expr17)) in
  let expr20 := ((expr19 - ((-((expr7 * By_R))) - (-((expr7 * By_L))))) / expr9) in
  let expr21 := (Bx_R - Bx_L) in
  let expr22 := ((1 / 2 : R) * expr21) in
  let expr23 := ((1 / 2 : R) * (expr5 * expr21)) in
  let expr24 := ((gamma * psi_R) - (gamma * psi_L)) in
  let expr25 := ((expr23 - expr24) / expr9) in
  let expr26 := (By_R - By_L) in
  let expr27 := ((1 / 2 : R) * expr26) in
  let expr28 := ((1 / 2 : R) * (expr5 * expr26)) in
  let expr29 := ((expr28 - ((-(Ez_R)) - (-(Ez_L)))) / expr9) in
  let expr30 := (Bz_R - Bz_L) in
  let expr31 := ((1 / 2 : R) * expr30) in
  let expr32 := ((1 / 2 : R) * (expr5 * expr30)) in
  let expr33 := ((expr32 - expr11) / expr9) in
  let expr34 := (phi_R - phi_L) in
  let expr35 := ((1 / 2 : R) * expr34) in
  let expr36 := ((1 / 2 : R) * (expr5 * expr34)) in
  let expr37 := ((expr36 - ((chi * Ex_R) - (chi * Ex_L))) / expr9) in
  let expr38 := (psi_R - psi_L) in
  let expr39 := ((1 / 2 : R) * expr38) in
  let expr40 := ((1 / 2 : R) * (expr5 * expr38)) in
  let expr41 := ((expr40 - ((expr7 * (gamma * Bx_R)) - (expr7 * (gamma * Bx_L)))) / expr9) in
  let expr42 := ((expr6 - ((-(expr14)) - (-(expr15)))) / expr9) in
  let expr43 := ((expr13 - expr8) / expr9) in
  let expr44 := ((expr19 - ((expr7 * Bx_R) - (expr7 * Bx_L))) / expr9) in
  let expr45 := ((expr23 - expr17) / expr9) in
  let expr46 := ((expr28 - expr24) / expr9) in
  let expr47 := ((expr32 - ((-(Ex_R)) - (-(Ex_L)))) / expr9) in
  let expr48 := ((expr36 - ((chi * Ey_R) - (chi * Ey_L))) / expr9) in
  let expr49 := ((expr40 - ((expr7 * (gamma * By_R)) - (expr7 * (gamma * By_L)))) / expr9) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_Ex := (expr2 + expr10);
        Wave.wave_Ey := (expr12 + expr16);
        Wave.wave_Ez := (expr18 + expr20);
        Wave.wave_Bx := (expr22 + expr25);
        Wave.wave_By := (expr27 + expr29);
        Wave.wave_Bz := (expr31 + expr33);
        Wave.wave_phi := (expr35 + expr37);
        Wave.wave_psi := (expr39 + expr41);
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_Ex := (expr2 - expr10);
        Wave.wave_Ey := (expr12 - expr16);
        Wave.wave_Ez := (expr18 - expr20);
        Wave.wave_Bx := (expr22 - expr25);
        Wave.wave_By := (expr27 - expr29);
        Wave.wave_Bz := (expr31 - expr33);
        Wave.wave_phi := (expr35 - expr37);
        Wave.wave_psi := (expr39 - expr41);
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
  let phi_L := UL.(State.phi) in
  let phi_R := UR.(State.phi) in
  let psi_L := UL.(State.psi) in
  let psi_R := UR.(State.psi) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let expr1 := (Ex_R - Ex_L) in
  let expr2 := ((1 / 2 : R) * expr1) in
  let expr3 := (Rabs c) in
  let expr4 := (-(expr3)) in
  let expr5 := (expr4 + expr3) in
  let expr6 := ((1 / 2 : R) * (expr5 * expr1)) in
  let expr7 := (c * c) in
  let expr8 := ((expr7 * (chi * phi_R)) - (expr7 * (chi * phi_L))) in
  let expr9 := (expr3 - expr4) in
  let expr10 := ((expr6 - expr8) / expr9) in
  let expr11 := (Ey_R - Ey_L) in
  let expr12 := ((1 / 2 : R) * expr11) in
  let expr13 := ((1 / 2 : R) * (expr5 * expr11)) in
  let expr14 := (expr7 * Bz_R) in
  let expr15 := (expr7 * Bz_L) in
  let expr16 := ((expr13 - (expr14 - expr15)) / expr9) in
  let expr17 := (Ez_R - Ez_L) in
  let expr18 := ((1 / 2 : R) * expr17) in
  let expr19 := ((1 / 2 : R) * (expr5 * expr17)) in
  let expr20 := ((expr19 - ((-((expr7 * By_R))) - (-((expr7 * By_L))))) / expr9) in
  let expr21 := (Bx_R - Bx_L) in
  let expr22 := ((1 / 2 : R) * expr21) in
  let expr23 := ((1 / 2 : R) * (expr5 * expr21)) in
  let expr24 := ((gamma * psi_R) - (gamma * psi_L)) in
  let expr25 := ((expr23 - expr24) / expr9) in
  let expr26 := (By_R - By_L) in
  let expr27 := ((1 / 2 : R) * expr26) in
  let expr28 := ((1 / 2 : R) * (expr5 * expr26)) in
  let expr29 := ((expr28 - ((-(Ez_R)) - (-(Ez_L)))) / expr9) in
  let expr30 := (Bz_R - Bz_L) in
  let expr31 := ((1 / 2 : R) * expr30) in
  let expr32 := ((1 / 2 : R) * (expr5 * expr30)) in
  let expr33 := ((expr32 - expr11) / expr9) in
  let expr34 := (phi_R - phi_L) in
  let expr35 := ((1 / 2 : R) * expr34) in
  let expr36 := ((1 / 2 : R) * (expr5 * expr34)) in
  let expr37 := ((expr36 - ((chi * Ex_R) - (chi * Ex_L))) / expr9) in
  let expr38 := (psi_R - psi_L) in
  let expr39 := ((1 / 2 : R) * expr38) in
  let expr40 := ((1 / 2 : R) * (expr5 * expr38)) in
  let expr41 := ((expr40 - ((expr7 * (gamma * Bx_R)) - (expr7 * (gamma * Bx_L)))) / expr9) in
  let expr42 := ((expr6 - ((-(expr14)) - (-(expr15)))) / expr9) in
  let expr43 := ((expr13 - expr8) / expr9) in
  let expr44 := ((expr19 - ((expr7 * Bx_R) - (expr7 * Bx_L))) / expr9) in
  let expr45 := ((expr23 - expr17) / expr9) in
  let expr46 := ((expr28 - expr24) / expr9) in
  let expr47 := ((expr32 - ((-(Ex_R)) - (-(Ex_L)))) / expr9) in
  let expr48 := ((expr36 - ((chi * Ey_R) - (chi * Ey_L))) / expr9) in
  let expr49 := ((expr40 - ((expr7 * (gamma * By_R)) - (expr7 * (gamma * By_L)))) / expr9) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_Ex := (expr2 + expr42);
        Wave.wave_Ey := (expr12 + expr43);
        Wave.wave_Ez := (expr18 + expr44);
        Wave.wave_Bx := (expr22 + expr45);
        Wave.wave_By := (expr27 + expr46);
        Wave.wave_Bz := (expr31 + expr47);
        Wave.wave_phi := (expr35 + expr48);
        Wave.wave_psi := (expr39 + expr49);
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_Ex := (expr2 - expr42);
        Wave.wave_Ey := (expr12 - expr43);
        Wave.wave_Ez := (expr18 - expr44);
        Wave.wave_Bx := (expr22 - expr45);
        Wave.wave_By := (expr27 - expr46);
        Wave.wave_Bz := (expr31 - expr47);
        Wave.wave_phi := (expr35 - expr48);
        Wave.wave_psi := (expr39 - expr49);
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
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Bz)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_phi)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_phi)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_psi)) = 0 /\
    ((xWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_psi)) = 0.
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
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Bz)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_phi)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_phi)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_psi)) = 0 /\
    ((yWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_psi)) = 0.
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
  jump_phi : R;
  jump_psi : R;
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
  let phi_L := UL.(State.phi) in
  let phi_R := UR.(State.phi) in
  let psi_L := UL.(State.psi) in
  let psi_R := UR.(State.psi) in
  {|
    StateJump.jump_Ex := Ex_R - Ex_L;
    StateJump.jump_Ey := Ey_R - Ey_L;
    StateJump.jump_Ez := Ez_R - Ez_L;
    StateJump.jump_Bx := Bx_R - Bx_L;
    StateJump.jump_By := By_R - By_L;
    StateJump.jump_Bz := Bz_R - Bz_L;
    StateJump.jump_phi := phi_R - phi_L;
    StateJump.jump_psi := psi_R - psi_L;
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
  let phi_L := UL.(State.phi) in
  let phi_R := UR.(State.phi) in
  let psi_L := UL.(State.psi) in
  let psi_R := UR.(State.psi) in
  {|
    StateJump.jump_Ex := Ex_R - Ex_L;
    StateJump.jump_Ey := Ey_R - Ey_L;
    StateJump.jump_Ez := Ez_R - Ez_L;
    StateJump.jump_Bx := Bx_R - Bx_L;
    StateJump.jump_By := By_R - By_L;
    StateJump.jump_Bz := Bz_R - Bz_L;
    StateJump.jump_phi := phi_R - phi_L;
    StateJump.jump_psi := psi_R - psi_L;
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
  wave_sum_phi : R;
  wave_sum_psi : R;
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
    WaveSum.wave_sum_Bz := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz);
    WaveSum.wave_sum_phi := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi);
    WaveSum.wave_sum_psi := (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi)
  |}.

Definition yWaveSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSum.t :=
  {|
    WaveSum.wave_sum_Ex := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex);
    WaveSum.wave_sum_Ey := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey);
    WaveSum.wave_sum_Ez := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez);
    WaveSum.wave_sum_Bx := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx);
    WaveSum.wave_sum_By := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By);
    WaveSum.wave_sum_Bz := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz);
    WaveSum.wave_sum_phi := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi);
    WaveSum.wave_sum_psi := (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi)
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
    ((xStateJumpExprs UL UR).(StateJump.jump_Bz) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Bz)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_phi) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_phi)) /\
    ((xStateJumpExprs UL UR).(StateJump.jump_psi) = (xWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_psi)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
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
    ((yStateJumpExprs UL UR).(StateJump.jump_Bz) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Bz)) /\
    ((yStateJumpExprs UL UR).(StateJump.jump_phi) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_phi)) /\
    ((yStateJumpExprs UL UR).(StateJump.jump_psi) = (yWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_psi)).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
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
  let phi_L := UL.(State.phi) in
  let phi_R := UR.(State.phi) in
  let psi_L := UL.(State.psi) in
  let psi_R := UR.(State.psi) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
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
  let phi_L := UL.(State.phi) in
  let phi_R := UR.(State.phi) in
  let psi_L := UL.(State.psi) in
  let psi_R := UR.(State.psi) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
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
  fluctuation_phi : R;
  fluctuation_psi : R;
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
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_phi := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_psi := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi) * (Rmin (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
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
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_phi := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_psi := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi) * (Rmin (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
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
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_phi := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_psi := 
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi) * (Rmax (xSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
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
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_phi := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_psi := 
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi) * (Rmax (ySpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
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
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bz)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_phi)) = 0 /\
    ((xLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_psi)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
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
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bz)) = 0 /\
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_phi)) = 0 /\
    ((yLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_psi)) = 0.
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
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
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bz)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_phi)) = 0 /\
    ((xRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_psi)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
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
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bz)) = 0 /\
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_phi)) = 0 /\
    ((yRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_psi)) = 0.
Proof. intros;  repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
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
  flux_jump_phi : R;
  flux_jump_psi : R;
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
    FluxJump.flux_jump_Bz := (xFluxExprs CR P UR).(Flux.flux_Bz) - (xFluxExprs CL P UL).(Flux.flux_Bz);
    FluxJump.flux_jump_phi := (xFluxExprs CR P UR).(Flux.flux_phi) - (xFluxExprs CL P UL).(Flux.flux_phi);
    FluxJump.flux_jump_psi := (xFluxExprs CR P UR).(Flux.flux_psi) - (xFluxExprs CL P UL).(Flux.flux_psi)
  |}.

Definition yFluxJumpExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluxJump.t :=
  {|
    FluxJump.flux_jump_Ex := (yFluxExprs CR P UR).(Flux.flux_Ex) - (yFluxExprs CL P UL).(Flux.flux_Ex);
    FluxJump.flux_jump_Ey := (yFluxExprs CR P UR).(Flux.flux_Ey) - (yFluxExprs CL P UL).(Flux.flux_Ey);
    FluxJump.flux_jump_Ez := (yFluxExprs CR P UR).(Flux.flux_Ez) - (yFluxExprs CL P UL).(Flux.flux_Ez);
    FluxJump.flux_jump_Bx := (yFluxExprs CR P UR).(Flux.flux_Bx) - (yFluxExprs CL P UL).(Flux.flux_Bx);
    FluxJump.flux_jump_By := (yFluxExprs CR P UR).(Flux.flux_By) - (yFluxExprs CL P UL).(Flux.flux_By);
    FluxJump.flux_jump_Bz := (yFluxExprs CR P UR).(Flux.flux_Bz) - (yFluxExprs CL P UL).(Flux.flux_Bz);
    FluxJump.flux_jump_phi := (yFluxExprs CR P UR).(Flux.flux_phi) - (yFluxExprs CL P UL).(Flux.flux_phi);
    FluxJump.flux_jump_psi := (yFluxExprs CR P UR).(Flux.flux_psi) - (yFluxExprs CL P UL).(Flux.flux_psi)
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
  fluctuation_sum_phi : R;
  fluctuation_sum_psi : R;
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
    FluctuationSum.fluctuation_sum_Bz := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bz) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bz);
    FluctuationSum.fluctuation_sum_phi := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_phi) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_phi);
    FluctuationSum.fluctuation_sum_psi := (xLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_psi) + (xRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_psi)
  |}.

Definition yFluctuationSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSum.t :=
  {|
    FluctuationSum.fluctuation_sum_Ex := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ex) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ex);
    FluctuationSum.fluctuation_sum_Ey := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ey) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ey);
    FluctuationSum.fluctuation_sum_Ez := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ez) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ez);
    FluctuationSum.fluctuation_sum_Bx := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bx) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bx);
    FluctuationSum.fluctuation_sum_By := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_By) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_By);
    FluctuationSum.fluctuation_sum_Bz := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bz) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bz);
    FluctuationSum.fluctuation_sum_phi := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_phi) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_phi);
    FluctuationSum.fluctuation_sum_psi := (yLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_psi) + (yRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_psi)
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
      let phi_L := UL.(State.phi) in
      let phi_R := UR.(State.phi) in
      let psi_L := UL.(State.psi) in
      let psi_R := UR.(State.psi) in
      let c := P.(Parameters.c) in
      let chi := P.(Parameters.chi) in
      let gamma := P.(Parameters.gamma) in
      let expr1 := (Rabs c) in
      let expr2 := (-(expr1)) in
      (expr1 - expr2 <> 0))) :    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ex) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ex)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ey) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ey)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ez) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ez)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Bx) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Bx)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_By) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_By)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Bz) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Bz)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_phi) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_phi)) /\
    ((xFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_psi) = (xFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_psi)).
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
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_phi (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_phi Fluctuation.fluctuation_phi];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) * sL + (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_psi (xStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold xFluctuationSumExprs, xLeftFluctuationExprs, xRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_psi Fluctuation.fluctuation_psi];
                    rewrite <- (fluctuationSum (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) (xWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi));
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
      let phi_L := UL.(State.phi) in
      let phi_R := UR.(State.phi) in
      let psi_L := UL.(State.psi) in
      let psi_R := UR.(State.psi) in
      let c := P.(Parameters.c) in
      let chi := P.(Parameters.chi) in
      let gamma := P.(Parameters.gamma) in
      let expr1 := (Rabs c) in
      let expr2 := (-(expr1)) in
      (expr1 - expr2 <> 0))) :    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ex) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ex)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ey) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ey)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ez) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ez)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Bx) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Bx)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_By) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_By)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Bz) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Bz)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_phi) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_phi)) /\
    ((yFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_psi) = (yFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_psi)).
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
 | transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_phi (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_phi Fluctuation.fluctuation_phi];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) * sL + (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_psi (yStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold yFluctuationSumExprs, yLeftFluctuationExprs, yRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_psi Fluctuation.fluctuation_psi];
                    rewrite <- (fluctuationSum (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) (yWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi));
                    fold sL; fold sR; reflexivity ]
 ].
Qed.

End hyperbolic_maxwell_2d_hll.

Module hyperbolic_maxwell_2d_p2_modal_dg.

Import hyperbolic_maxwell_2d.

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
  dg_state_phi_0 : R;
  dg_state_phi_1 : R;
  dg_state_phi_2 : R;
  dg_state_phi_3 : R;
  dg_state_phi_4 : R;
  dg_state_phi_5 : R;
  dg_state_phi_6 : R;
  dg_state_phi_7 : R;
  dg_state_phi_8 : R;
  dg_state_psi_0 : R;
  dg_state_psi_1 : R;
  dg_state_psi_2 : R;
  dg_state_psi_3 : R;
  dg_state_psi_4 : R;
  dg_state_psi_5 : R;
  dg_state_psi_6 : R;
  dg_state_psi_7 : R;
  dg_state_psi_8 : R;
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
  dg_reconstruction_phi : R;
  dg_reconstruction_psi : R;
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
  let phi_0 := U_DG.(ModalState.dg_state_phi_0) in
  let phi_1 := U_DG.(ModalState.dg_state_phi_1) in
  let phi_2 := U_DG.(ModalState.dg_state_phi_2) in
  let phi_3 := U_DG.(ModalState.dg_state_phi_3) in
  let phi_4 := U_DG.(ModalState.dg_state_phi_4) in
  let phi_5 := U_DG.(ModalState.dg_state_phi_5) in
  let phi_6 := U_DG.(ModalState.dg_state_phi_6) in
  let phi_7 := U_DG.(ModalState.dg_state_phi_7) in
  let phi_8 := U_DG.(ModalState.dg_state_phi_8) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let psi_3 := U_DG.(ModalState.dg_state_psi_3) in
  let psi_4 := U_DG.(ModalState.dg_state_psi_4) in
  let psi_5 := U_DG.(ModalState.dg_state_psi_5) in
  let psi_6 := U_DG.(ModalState.dg_state_psi_6) in
  let psi_7 := U_DG.(ModalState.dg_state_psi_7) in
  let psi_8 := U_DG.(ModalState.dg_state_psi_8) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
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
      * ((3 * eta * eta) - 1)) * ((Bz_6 - Bz_7) + Bz_8)));
    ModalReconstruction.dg_reconstruction_phi := (((phi_0 - phi_1) + phi_2) + (eta * ((phi_3 - phi_4) + phi_5)) + (((1 /
      2 : R) * ((3 * eta * eta) - 1)) * ((phi_6 - phi_7) + phi_8)));
    ModalReconstruction.dg_reconstruction_psi := (((psi_0 - psi_1) + psi_2) + (eta * ((psi_3 - psi_4) + psi_5)) + (((1 /
      2 : R) * ((3 * eta * eta) - 1)) * ((psi_6 - psi_7) + psi_8)))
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
  let phi_0 := U_DG.(ModalState.dg_state_phi_0) in
  let phi_1 := U_DG.(ModalState.dg_state_phi_1) in
  let phi_2 := U_DG.(ModalState.dg_state_phi_2) in
  let phi_3 := U_DG.(ModalState.dg_state_phi_3) in
  let phi_4 := U_DG.(ModalState.dg_state_phi_4) in
  let phi_5 := U_DG.(ModalState.dg_state_phi_5) in
  let phi_6 := U_DG.(ModalState.dg_state_phi_6) in
  let phi_7 := U_DG.(ModalState.dg_state_phi_7) in
  let phi_8 := U_DG.(ModalState.dg_state_phi_8) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let psi_3 := U_DG.(ModalState.dg_state_psi_3) in
  let psi_4 := U_DG.(ModalState.dg_state_psi_4) in
  let psi_5 := U_DG.(ModalState.dg_state_psi_5) in
  let psi_6 := U_DG.(ModalState.dg_state_psi_6) in
  let psi_7 := U_DG.(ModalState.dg_state_psi_7) in
  let psi_8 := U_DG.(ModalState.dg_state_psi_8) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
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
      * ((3 * xi * xi) - 1)) * ((Bz_2 - Bz_5) + Bz_8)));
    ModalReconstruction.dg_reconstruction_phi := (((phi_0 - phi_3) + phi_6) + (xi * ((phi_1 - phi_4) + phi_7)) + (((1 /
      2 : R) * ((3 * xi * xi) - 1)) * ((phi_2 - phi_5) + phi_8)));
    ModalReconstruction.dg_reconstruction_psi := (((psi_0 - psi_3) + psi_6) + (xi * ((psi_1 - psi_4) + psi_7)) + (((1 /
      2 : R) * ((3 * xi * xi) - 1)) * ((psi_2 - psi_5) + psi_8)))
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
  let phi_0 := U_DG.(ModalState.dg_state_phi_0) in
  let phi_1 := U_DG.(ModalState.dg_state_phi_1) in
  let phi_2 := U_DG.(ModalState.dg_state_phi_2) in
  let phi_3 := U_DG.(ModalState.dg_state_phi_3) in
  let phi_4 := U_DG.(ModalState.dg_state_phi_4) in
  let phi_5 := U_DG.(ModalState.dg_state_phi_5) in
  let phi_6 := U_DG.(ModalState.dg_state_phi_6) in
  let phi_7 := U_DG.(ModalState.dg_state_phi_7) in
  let phi_8 := U_DG.(ModalState.dg_state_phi_8) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let psi_3 := U_DG.(ModalState.dg_state_psi_3) in
  let psi_4 := U_DG.(ModalState.dg_state_psi_4) in
  let psi_5 := U_DG.(ModalState.dg_state_psi_5) in
  let psi_6 := U_DG.(ModalState.dg_state_psi_6) in
  let psi_7 := U_DG.(ModalState.dg_state_psi_7) in
  let psi_8 := U_DG.(ModalState.dg_state_psi_8) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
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
      * ((3 * eta * eta) - 1)) * ((Bz_6 + Bz_7) + Bz_8)));
    ModalReconstruction.dg_reconstruction_phi := (((phi_0 + phi_1) + phi_2) + (eta * ((phi_3 + phi_4) + phi_5)) + (((1 /
      2 : R) * ((3 * eta * eta) - 1)) * ((phi_6 + phi_7) + phi_8)));
    ModalReconstruction.dg_reconstruction_psi := (((psi_0 + psi_1) + psi_2) + (eta * ((psi_3 + psi_4) + psi_5)) + (((1 /
      2 : R) * ((3 * eta * eta) - 1)) * ((psi_6 + psi_7) + psi_8)))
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
  let phi_0 := U_DG.(ModalState.dg_state_phi_0) in
  let phi_1 := U_DG.(ModalState.dg_state_phi_1) in
  let phi_2 := U_DG.(ModalState.dg_state_phi_2) in
  let phi_3 := U_DG.(ModalState.dg_state_phi_3) in
  let phi_4 := U_DG.(ModalState.dg_state_phi_4) in
  let phi_5 := U_DG.(ModalState.dg_state_phi_5) in
  let phi_6 := U_DG.(ModalState.dg_state_phi_6) in
  let phi_7 := U_DG.(ModalState.dg_state_phi_7) in
  let phi_8 := U_DG.(ModalState.dg_state_phi_8) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let psi_3 := U_DG.(ModalState.dg_state_psi_3) in
  let psi_4 := U_DG.(ModalState.dg_state_psi_4) in
  let psi_5 := U_DG.(ModalState.dg_state_psi_5) in
  let psi_6 := U_DG.(ModalState.dg_state_psi_6) in
  let psi_7 := U_DG.(ModalState.dg_state_psi_7) in
  let psi_8 := U_DG.(ModalState.dg_state_psi_8) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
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
      * ((3 * xi * xi) - 1)) * ((Bz_2 + Bz_5) + Bz_8)));
    ModalReconstruction.dg_reconstruction_phi := (((phi_0 + phi_3) + phi_6) + (xi * ((phi_1 + phi_4) + phi_7)) + (((1 /
      2 : R) * ((3 * xi * xi) - 1)) * ((phi_2 + phi_5) + phi_8)));
    ModalReconstruction.dg_reconstruction_psi := (((psi_0 + psi_3) + psi_6) + (xi * ((psi_1 + psi_4) + psi_7)) + (((1 /
      2 : R) * ((3 * xi * xi) - 1)) * ((psi_2 + psi_5) + psi_8)))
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
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := 0;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_phi_3 := 0;
        ModalState.dg_state_phi_4 := 0;
        ModalState.dg_state_phi_5 := 0;
        ModalState.dg_state_phi_6 := 0;
        ModalState.dg_state_phi_7 := 0;
        ModalState.dg_state_phi_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
      |} in
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ex)) = U.(State.Ex) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ey)) = U.(State.Ey) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ez)) = U.(State.Ez) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_phi)) = U.(State.phi) /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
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
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := 0;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_phi_3 := 0;
        ModalState.dg_state_phi_4 := 0;
        ModalState.dg_state_phi_5 := 0;
        ModalState.dg_state_phi_6 := 0;
        ModalState.dg_state_phi_7 := 0;
        ModalState.dg_state_phi_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
      |} in
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ex)) = U.(State.Ex) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ey)) = U.(State.Ey) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ez)) = U.(State.Ez) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_phi)) = U.(State.phi) /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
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
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := 0;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_phi_3 := 0;
        ModalState.dg_state_phi_4 := 0;
        ModalState.dg_state_phi_5 := 0;
        ModalState.dg_state_phi_6 := 0;
        ModalState.dg_state_phi_7 := 0;
        ModalState.dg_state_phi_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
      |} in
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ex)) = U.(State.Ex) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ey)) = U.(State.Ey) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ez)) = U.(State.Ez) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_phi)) = U.(State.phi) /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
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
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := 0;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_phi_3 := 0;
        ModalState.dg_state_phi_4 := 0;
        ModalState.dg_state_phi_5 := 0;
        ModalState.dg_state_phi_6 := 0;
        ModalState.dg_state_phi_7 := 0;
        ModalState.dg_state_phi_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
      |} in
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ex)) = U.(State.Ex) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ey)) = U.(State.Ey) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ez)) = U.(State.Ez) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_phi)) = U.(State.phi) /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi).
Proof. intros; repeat match goal with |- _  /\ _ => split end; [
  solve [ reflexivity | simpl; field | simpl; nra ] |
  solve [ reflexivity | simpl; field | simpl; nra ] |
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
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := D;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_phi_3 := 0;
        ModalState.dg_state_phi_4 := 0;
        ModalState.dg_state_phi_5 := 0;
        ModalState.dg_state_phi_6 := 0;
        ModalState.dg_state_phi_7 := 0;
        ModalState.dg_state_phi_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := D;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
      |} in
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ex)) = U.(State.Ex) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ey)) = U.(State.Ey) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ez)) = U.(State.Ez) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_phi)) = U.(State.phi) - D /\
    ((xLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi) - D.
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
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := 0;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_phi_3 := D;
        ModalState.dg_state_phi_4 := 0;
        ModalState.dg_state_phi_5 := 0;
        ModalState.dg_state_phi_6 := 0;
        ModalState.dg_state_phi_7 := 0;
        ModalState.dg_state_phi_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := D;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
      |} in
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ex)) = U.(State.Ex) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ey)) = U.(State.Ey) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ez)) = U.(State.Ez) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_phi)) = U.(State.phi) - D /\
    ((yLeftModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi) - D.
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
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := D;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_phi_3 := 0;
        ModalState.dg_state_phi_4 := 0;
        ModalState.dg_state_phi_5 := 0;
        ModalState.dg_state_phi_6 := 0;
        ModalState.dg_state_phi_7 := 0;
        ModalState.dg_state_phi_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := D;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
      |} in
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ex)) = U.(State.Ex) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ey)) = U.(State.Ey) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ez)) = U.(State.Ez) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_phi)) = U.(State.phi) + D /\
    ((xRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi) + D.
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
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := 0;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_phi_3 := D;
        ModalState.dg_state_phi_4 := 0;
        ModalState.dg_state_phi_5 := 0;
        ModalState.dg_state_phi_6 := 0;
        ModalState.dg_state_phi_7 := 0;
        ModalState.dg_state_phi_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := D;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
      |} in
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ex)) = U.(State.Ex) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ey)) = U.(State.Ey) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Ez)) = U.(State.Ez) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bx)) = U.(State.Bx) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_By)) = U.(State.By) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_Bz)) = U.(State.Bz) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_phi)) = U.(State.phi) + D /\
    ((yRightModalReconstructionExprs xi eta C P U_DG).(ModalReconstruction.dg_reconstruction_psi)) = U.(State.psi) + D.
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
  dg_volume_integral_phi_0 : R;
  dg_volume_integral_phi_1 : R;
  dg_volume_integral_phi_2 : R;
  dg_volume_integral_phi_3 : R;
  dg_volume_integral_phi_4 : R;
  dg_volume_integral_phi_5 : R;
  dg_volume_integral_phi_6 : R;
  dg_volume_integral_phi_7 : R;
  dg_volume_integral_phi_8 : R;
  dg_volume_integral_psi_0 : R;
  dg_volume_integral_psi_1 : R;
  dg_volume_integral_psi_2 : R;
  dg_volume_integral_psi_3 : R;
  dg_volume_integral_psi_4 : R;
  dg_volume_integral_psi_5 : R;
  dg_volume_integral_psi_6 : R;
  dg_volume_integral_psi_7 : R;
  dg_volume_integral_psi_8 : R;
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
  let phi_0 := U_DG.(ModalState.dg_state_phi_0) in
  let phi_1 := U_DG.(ModalState.dg_state_phi_1) in
  let phi_2 := U_DG.(ModalState.dg_state_phi_2) in
  let phi_3 := U_DG.(ModalState.dg_state_phi_3) in
  let phi_4 := U_DG.(ModalState.dg_state_phi_4) in
  let phi_5 := U_DG.(ModalState.dg_state_phi_5) in
  let phi_6 := U_DG.(ModalState.dg_state_phi_6) in
  let phi_7 := U_DG.(ModalState.dg_state_phi_7) in
  let phi_8 := U_DG.(ModalState.dg_state_phi_8) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let psi_3 := U_DG.(ModalState.dg_state_psi_3) in
  let psi_4 := U_DG.(ModalState.dg_state_psi_4) in
  let psi_5 := U_DG.(ModalState.dg_state_psi_5) in
  let psi_6 := U_DG.(ModalState.dg_state_psi_6) in
  let psi_7 := U_DG.(ModalState.dg_state_psi_7) in
  let psi_8 := U_DG.(ModalState.dg_state_psi_8) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let expr1 := (c * c) in
  let expr2 := (4 * (expr1 * (chi * phi_0))) in
  let expr3 := (expr1 * Bz_0) in
  let expr4 := (4 * (gamma * psi_0)) in
  let expr5 := (expr1 * (chi * phi_1)) in
  let expr6 := (expr1 * Bz_1) in
  let expr7 := (gamma * psi_1) in
  let expr8 := (4 / 3) in
  let expr9 := (expr1 * (chi * phi_3)) in
  let expr10 := (expr1 * Bz_3) in
  let expr11 := (gamma * psi_3) in
  let expr12 := (expr8 * (expr1 * (chi * phi_4))) in
  let expr13 := (expr1 * Bz_4) in
  let expr14 := (expr8 * (gamma * psi_4)) in
  let expr15 := (4 / 5) in
  {|
    VolumeIntegral.dg_volume_integral_Ex_0 := 0;
    VolumeIntegral.dg_volume_integral_Ex_1 := expr2;
    VolumeIntegral.dg_volume_integral_Ex_2 := (4 * expr5);
    VolumeIntegral.dg_volume_integral_Ex_3 := 0;
    VolumeIntegral.dg_volume_integral_Ex_4 := (expr8 * expr9);
    VolumeIntegral.dg_volume_integral_Ex_5 := expr12;
    VolumeIntegral.dg_volume_integral_Ex_6 := 0;
    VolumeIntegral.dg_volume_integral_Ex_7 := (expr15 * (expr1 * (chi * phi_6)));
    VolumeIntegral.dg_volume_integral_Ex_8 := (expr15 * (expr1 * (chi * phi_7)));
    VolumeIntegral.dg_volume_integral_Ey_0 := 0;
    VolumeIntegral.dg_volume_integral_Ey_1 := (4 * expr3);
    VolumeIntegral.dg_volume_integral_Ey_2 := (4 * expr6);
    VolumeIntegral.dg_volume_integral_Ey_3 := 0;
    VolumeIntegral.dg_volume_integral_Ey_4 := (expr8 * expr10);
    VolumeIntegral.dg_volume_integral_Ey_5 := (expr8 * expr13);
    VolumeIntegral.dg_volume_integral_Ey_6 := 0;
    VolumeIntegral.dg_volume_integral_Ey_7 := (expr15 * (expr1 * Bz_6));
    VolumeIntegral.dg_volume_integral_Ey_8 := (expr15 * (expr1 * Bz_7));
    VolumeIntegral.dg_volume_integral_Ez_0 := 0;
    VolumeIntegral.dg_volume_integral_Ez_1 := (4 * (-((expr1 * By_0))));
    VolumeIntegral.dg_volume_integral_Ez_2 := (4 * (-((expr1 * By_1))));
    VolumeIntegral.dg_volume_integral_Ez_3 := 0;
    VolumeIntegral.dg_volume_integral_Ez_4 := (expr8 * (-((expr1 * By_3))));
    VolumeIntegral.dg_volume_integral_Ez_5 := (expr8 * (-((expr1 * By_4))));
    VolumeIntegral.dg_volume_integral_Ez_6 := 0;
    VolumeIntegral.dg_volume_integral_Ez_7 := (expr15 * (-((expr1 * By_6))));
    VolumeIntegral.dg_volume_integral_Ez_8 := (expr15 * (-((expr1 * By_7))));
    VolumeIntegral.dg_volume_integral_Bx_0 := 0;
    VolumeIntegral.dg_volume_integral_Bx_1 := expr4;
    VolumeIntegral.dg_volume_integral_Bx_2 := (4 * expr7);
    VolumeIntegral.dg_volume_integral_Bx_3 := 0;
    VolumeIntegral.dg_volume_integral_Bx_4 := (expr8 * expr11);
    VolumeIntegral.dg_volume_integral_Bx_5 := expr14;
    VolumeIntegral.dg_volume_integral_Bx_6 := 0;
    VolumeIntegral.dg_volume_integral_Bx_7 := (expr15 * (gamma * psi_6));
    VolumeIntegral.dg_volume_integral_Bx_8 := (expr15 * (gamma * psi_7));
    VolumeIntegral.dg_volume_integral_By_0 := 0;
    VolumeIntegral.dg_volume_integral_By_1 := (4 * (-(Ez_0)));
    VolumeIntegral.dg_volume_integral_By_2 := (4 * (-(Ez_1)));
    VolumeIntegral.dg_volume_integral_By_3 := 0;
    VolumeIntegral.dg_volume_integral_By_4 := (expr8 * (-(Ez_3)));
    VolumeIntegral.dg_volume_integral_By_5 := (expr8 * (-(Ez_4)));
    VolumeIntegral.dg_volume_integral_By_6 := 0;
    VolumeIntegral.dg_volume_integral_By_7 := (expr15 * (-(Ez_6)));
    VolumeIntegral.dg_volume_integral_By_8 := (expr15 * (-(Ez_7)));
    VolumeIntegral.dg_volume_integral_Bz_0 := 0;
    VolumeIntegral.dg_volume_integral_Bz_1 := (4 * Ey_0);
    VolumeIntegral.dg_volume_integral_Bz_2 := (4 * Ey_1);
    VolumeIntegral.dg_volume_integral_Bz_3 := 0;
    VolumeIntegral.dg_volume_integral_Bz_4 := (expr8 * Ey_3);
    VolumeIntegral.dg_volume_integral_Bz_5 := (expr8 * Ey_4);
    VolumeIntegral.dg_volume_integral_Bz_6 := 0;
    VolumeIntegral.dg_volume_integral_Bz_7 := (expr15 * Ey_6);
    VolumeIntegral.dg_volume_integral_Bz_8 := (expr15 * Ey_7);
    VolumeIntegral.dg_volume_integral_phi_0 := 0;
    VolumeIntegral.dg_volume_integral_phi_1 := (4 * (chi * Ex_0));
    VolumeIntegral.dg_volume_integral_phi_2 := (4 * (chi * Ex_1));
    VolumeIntegral.dg_volume_integral_phi_3 := 0;
    VolumeIntegral.dg_volume_integral_phi_4 := (expr8 * (chi * Ex_3));
    VolumeIntegral.dg_volume_integral_phi_5 := (expr8 * (chi * Ex_4));
    VolumeIntegral.dg_volume_integral_phi_6 := 0;
    VolumeIntegral.dg_volume_integral_phi_7 := (expr15 * (chi * Ex_6));
    VolumeIntegral.dg_volume_integral_phi_8 := (expr15 * (chi * Ex_7));
    VolumeIntegral.dg_volume_integral_psi_0 := 0;
    VolumeIntegral.dg_volume_integral_psi_1 := (4 * (expr1 * (gamma * Bx_0)));
    VolumeIntegral.dg_volume_integral_psi_2 := (4 * (expr1 * (gamma * Bx_1)));
    VolumeIntegral.dg_volume_integral_psi_3 := 0;
    VolumeIntegral.dg_volume_integral_psi_4 := (expr8 * (expr1 * (gamma * Bx_3)));
    VolumeIntegral.dg_volume_integral_psi_5 := (expr8 * (expr1 * (gamma * Bx_4)));
    VolumeIntegral.dg_volume_integral_psi_6 := 0;
    VolumeIntegral.dg_volume_integral_psi_7 := (expr15 * (expr1 * (gamma * Bx_6)));
    VolumeIntegral.dg_volume_integral_psi_8 := (expr15 * (expr1 * (gamma * Bx_7)));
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
  let phi_0 := U_DG.(ModalState.dg_state_phi_0) in
  let phi_1 := U_DG.(ModalState.dg_state_phi_1) in
  let phi_2 := U_DG.(ModalState.dg_state_phi_2) in
  let phi_3 := U_DG.(ModalState.dg_state_phi_3) in
  let phi_4 := U_DG.(ModalState.dg_state_phi_4) in
  let phi_5 := U_DG.(ModalState.dg_state_phi_5) in
  let phi_6 := U_DG.(ModalState.dg_state_phi_6) in
  let phi_7 := U_DG.(ModalState.dg_state_phi_7) in
  let phi_8 := U_DG.(ModalState.dg_state_phi_8) in
  let psi_0 := U_DG.(ModalState.dg_state_psi_0) in
  let psi_1 := U_DG.(ModalState.dg_state_psi_1) in
  let psi_2 := U_DG.(ModalState.dg_state_psi_2) in
  let psi_3 := U_DG.(ModalState.dg_state_psi_3) in
  let psi_4 := U_DG.(ModalState.dg_state_psi_4) in
  let psi_5 := U_DG.(ModalState.dg_state_psi_5) in
  let psi_6 := U_DG.(ModalState.dg_state_psi_6) in
  let psi_7 := U_DG.(ModalState.dg_state_psi_7) in
  let psi_8 := U_DG.(ModalState.dg_state_psi_8) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  let expr1 := (c * c) in
  let expr2 := (4 * (expr1 * (chi * phi_0))) in
  let expr3 := (expr1 * Bz_0) in
  let expr4 := (4 * (gamma * psi_0)) in
  let expr5 := (expr1 * (chi * phi_1)) in
  let expr6 := (expr1 * Bz_1) in
  let expr7 := (gamma * psi_1) in
  let expr8 := (4 / 3) in
  let expr9 := (expr1 * (chi * phi_3)) in
  let expr10 := (expr1 * Bz_3) in
  let expr11 := (gamma * psi_3) in
  let expr12 := (expr8 * (expr1 * (chi * phi_4))) in
  let expr13 := (expr1 * Bz_4) in
  let expr14 := (expr8 * (gamma * psi_4)) in
  let expr15 := (4 / 5) in
  {|
    VolumeIntegral.dg_volume_integral_Ex_0 := 0;
    VolumeIntegral.dg_volume_integral_Ex_1 := 0;
    VolumeIntegral.dg_volume_integral_Ex_2 := 0;
    VolumeIntegral.dg_volume_integral_Ex_3 := (4 * (-(expr3)));
    VolumeIntegral.dg_volume_integral_Ex_4 := (expr8 * (-(expr6)));
    VolumeIntegral.dg_volume_integral_Ex_5 := (expr15 * (-((expr1 * Bz_2))));
    VolumeIntegral.dg_volume_integral_Ex_6 := (4 * (-(expr10)));
    VolumeIntegral.dg_volume_integral_Ex_7 := (expr8 * (-(expr13)));
    VolumeIntegral.dg_volume_integral_Ex_8 := (expr15 * (-((expr1 * Bz_5))));
    VolumeIntegral.dg_volume_integral_Ey_0 := 0;
    VolumeIntegral.dg_volume_integral_Ey_1 := 0;
    VolumeIntegral.dg_volume_integral_Ey_2 := 0;
    VolumeIntegral.dg_volume_integral_Ey_3 := expr2;
    VolumeIntegral.dg_volume_integral_Ey_4 := (expr8 * expr5);
    VolumeIntegral.dg_volume_integral_Ey_5 := (expr15 * (expr1 * (chi * phi_2)));
    VolumeIntegral.dg_volume_integral_Ey_6 := (4 * expr9);
    VolumeIntegral.dg_volume_integral_Ey_7 := expr12;
    VolumeIntegral.dg_volume_integral_Ey_8 := (expr15 * (expr1 * (chi * phi_5)));
    VolumeIntegral.dg_volume_integral_Ez_0 := 0;
    VolumeIntegral.dg_volume_integral_Ez_1 := 0;
    VolumeIntegral.dg_volume_integral_Ez_2 := 0;
    VolumeIntegral.dg_volume_integral_Ez_3 := (4 * (expr1 * Bx_0));
    VolumeIntegral.dg_volume_integral_Ez_4 := (expr8 * (expr1 * Bx_1));
    VolumeIntegral.dg_volume_integral_Ez_5 := (expr15 * (expr1 * Bx_2));
    VolumeIntegral.dg_volume_integral_Ez_6 := (4 * (expr1 * Bx_3));
    VolumeIntegral.dg_volume_integral_Ez_7 := (expr8 * (expr1 * Bx_4));
    VolumeIntegral.dg_volume_integral_Ez_8 := (expr15 * (expr1 * Bx_5));
    VolumeIntegral.dg_volume_integral_Bx_0 := 0;
    VolumeIntegral.dg_volume_integral_Bx_1 := 0;
    VolumeIntegral.dg_volume_integral_Bx_2 := 0;
    VolumeIntegral.dg_volume_integral_Bx_3 := (4 * Ez_0);
    VolumeIntegral.dg_volume_integral_Bx_4 := (expr8 * Ez_1);
    VolumeIntegral.dg_volume_integral_Bx_5 := (expr15 * Ez_2);
    VolumeIntegral.dg_volume_integral_Bx_6 := (4 * Ez_3);
    VolumeIntegral.dg_volume_integral_Bx_7 := (expr8 * Ez_4);
    VolumeIntegral.dg_volume_integral_Bx_8 := (expr15 * Ez_5);
    VolumeIntegral.dg_volume_integral_By_0 := 0;
    VolumeIntegral.dg_volume_integral_By_1 := 0;
    VolumeIntegral.dg_volume_integral_By_2 := 0;
    VolumeIntegral.dg_volume_integral_By_3 := expr4;
    VolumeIntegral.dg_volume_integral_By_4 := (expr8 * expr7);
    VolumeIntegral.dg_volume_integral_By_5 := (expr15 * (gamma * psi_2));
    VolumeIntegral.dg_volume_integral_By_6 := (4 * expr11);
    VolumeIntegral.dg_volume_integral_By_7 := expr14;
    VolumeIntegral.dg_volume_integral_By_8 := (expr15 * (gamma * psi_5));
    VolumeIntegral.dg_volume_integral_Bz_0 := 0;
    VolumeIntegral.dg_volume_integral_Bz_1 := 0;
    VolumeIntegral.dg_volume_integral_Bz_2 := 0;
    VolumeIntegral.dg_volume_integral_Bz_3 := (4 * (-(Ex_0)));
    VolumeIntegral.dg_volume_integral_Bz_4 := (expr8 * (-(Ex_1)));
    VolumeIntegral.dg_volume_integral_Bz_5 := (expr15 * (-(Ex_2)));
    VolumeIntegral.dg_volume_integral_Bz_6 := (4 * (-(Ex_3)));
    VolumeIntegral.dg_volume_integral_Bz_7 := (expr8 * (-(Ex_4)));
    VolumeIntegral.dg_volume_integral_Bz_8 := (expr15 * (-(Ex_5)));
    VolumeIntegral.dg_volume_integral_phi_0 := 0;
    VolumeIntegral.dg_volume_integral_phi_1 := 0;
    VolumeIntegral.dg_volume_integral_phi_2 := 0;
    VolumeIntegral.dg_volume_integral_phi_3 := (4 * (chi * Ey_0));
    VolumeIntegral.dg_volume_integral_phi_4 := (expr8 * (chi * Ey_1));
    VolumeIntegral.dg_volume_integral_phi_5 := (expr15 * (chi * Ey_2));
    VolumeIntegral.dg_volume_integral_phi_6 := (4 * (chi * Ey_3));
    VolumeIntegral.dg_volume_integral_phi_7 := (expr8 * (chi * Ey_4));
    VolumeIntegral.dg_volume_integral_phi_8 := (expr15 * (chi * Ey_5));
    VolumeIntegral.dg_volume_integral_psi_0 := 0;
    VolumeIntegral.dg_volume_integral_psi_1 := 0;
    VolumeIntegral.dg_volume_integral_psi_2 := 0;
    VolumeIntegral.dg_volume_integral_psi_3 := (4 * (expr1 * (gamma * By_0)));
    VolumeIntegral.dg_volume_integral_psi_4 := (expr8 * (expr1 * (gamma * By_1)));
    VolumeIntegral.dg_volume_integral_psi_5 := (expr15 * (expr1 * (gamma * By_2)));
    VolumeIntegral.dg_volume_integral_psi_6 := (4 * (expr1 * (gamma * By_3)));
    VolumeIntegral.dg_volume_integral_psi_7 := (expr8 * (expr1 * (gamma * By_4)));
    VolumeIntegral.dg_volume_integral_psi_8 := (expr15 * (expr1 * (gamma * By_5)));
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
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := 0;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_phi_3 := 0;
        ModalState.dg_state_phi_4 := 0;
        ModalState.dg_state_phi_5 := 0;
        ModalState.dg_state_phi_6 := 0;
        ModalState.dg_state_phi_7 := 0;
        ModalState.dg_state_phi_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
      |} in
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ex_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ey_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ez_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bx_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_By_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bz_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_phi_0)) = 0 /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_psi_0)) = 0.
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
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := 0;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_phi_3 := 0;
        ModalState.dg_state_phi_4 := 0;
        ModalState.dg_state_phi_5 := 0;
        ModalState.dg_state_phi_6 := 0;
        ModalState.dg_state_phi_7 := 0;
        ModalState.dg_state_phi_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
      |} in
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ex_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ey_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ez_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bx_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_By_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bz_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_phi_0)) = 0 /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_psi_0)) = 0.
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
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := 0;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_phi_3 := 0;
        ModalState.dg_state_phi_4 := 0;
        ModalState.dg_state_phi_5 := 0;
        ModalState.dg_state_phi_6 := 0;
        ModalState.dg_state_phi_7 := 0;
        ModalState.dg_state_phi_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
      |} in
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ex_1)) = 4 * (xFluxExprs C P U).(Flux.flux_Ex) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ey_1)) = 4 * (xFluxExprs C P U).(Flux.flux_Ey) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ez_1)) = 4 * (xFluxExprs C P U).(Flux.flux_Ez) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bx_1)) = 4 * (xFluxExprs C P U).(Flux.flux_Bx) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_By_1)) = 4 * (xFluxExprs C P U).(Flux.flux_By) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bz_1)) = 4 * (xFluxExprs C P U).(Flux.flux_Bz) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_phi_1)) = 4 * (xFluxExprs C P U).(Flux.flux_phi) /\
    ((xVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_psi_1)) = 4 * (xFluxExprs C P U).(Flux.flux_psi).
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
        ModalState.dg_state_phi_0 := U.(State.phi);
        ModalState.dg_state_phi_1 := 0;
        ModalState.dg_state_phi_2 := 0;
        ModalState.dg_state_phi_3 := 0;
        ModalState.dg_state_phi_4 := 0;
        ModalState.dg_state_phi_5 := 0;
        ModalState.dg_state_phi_6 := 0;
        ModalState.dg_state_phi_7 := 0;
        ModalState.dg_state_phi_8 := 0;
        ModalState.dg_state_psi_0 := U.(State.psi);
        ModalState.dg_state_psi_1 := 0;
        ModalState.dg_state_psi_2 := 0;
        ModalState.dg_state_psi_3 := 0;
        ModalState.dg_state_psi_4 := 0;
        ModalState.dg_state_psi_5 := 0;
        ModalState.dg_state_psi_6 := 0;
        ModalState.dg_state_psi_7 := 0;
        ModalState.dg_state_psi_8 := 0;
      |} in
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ex_3)) = 4 * (yFluxExprs C P U).(Flux.flux_Ex) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ey_3)) = 4 * (yFluxExprs C P U).(Flux.flux_Ey) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Ez_3)) = 4 * (yFluxExprs C P U).(Flux.flux_Ez) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bx_3)) = 4 * (yFluxExprs C P U).(Flux.flux_Bx) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_By_3)) = 4 * (yFluxExprs C P U).(Flux.flux_By) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_Bz_3)) = 4 * (yFluxExprs C P U).(Flux.flux_Bz) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_phi_3)) = 4 * (yFluxExprs C P U).(Flux.flux_phi) /\
    ((yVolumeIntegralExprs C P U_DG).(VolumeIntegral.dg_volume_integral_psi_3)) = 4 * (yFluxExprs C P U).(Flux.flux_psi).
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
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ] | simpl; solve [ reflexivity
                                                         | merge_inv_args; abstract_invs; field
                                                         | bound_h_family; solve [ (merge_inv_args; abstract_invs; field) | (field; lra) ]
                                                         | nra ]].
Qed.

End hyperbolic_maxwell_2d_p2_modal_dg.

  Module hyperbolic_maxwell_2d_ssp_rk3.

Import hyperbolic_maxwell_2d.

Module Stage.
    Record t := mk {
        stage_Ex : R;
  stage_Ey : R;
  stage_Ez : R;
  stage_Bx : R;
  stage_By : R;
  stage_Bz : R;
  stage_phi : R;
  stage_psi : R;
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
  let phi0 := U0.(State.phi) in
  let phi1 := U1.(State.phi) in
  let phi2 := U2.(State.phi) in
  let psi0 := U0.(State.psi) in
  let psi1 := U1.(State.psi) in
  let psi2 := U2.(State.psi) in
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
  let phi0_rhs := U0_RHS.(State.phi) in
  let phi1_rhs := U1_RHS.(State.phi) in
  let phi2_rhs := U2_RHS.(State.phi) in
  let psi0_rhs := U0_RHS.(State.psi) in
  let psi1_rhs := U1_RHS.(State.psi) in
  let psi2_rhs := U2_RHS.(State.psi) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  {|
    StageFamily.stage1 :=
      {|
        Stage.stage_Ex := (Ex0 + (dt * Ex0_rhs));
        Stage.stage_Ey := (Ey0 + (dt * Ey0_rhs));
        Stage.stage_Ez := (Ez0 + (dt * Ez0_rhs));
        Stage.stage_Bx := (Bx0 + (dt * Bx0_rhs));
        Stage.stage_By := (By0 + (dt * By0_rhs));
        Stage.stage_Bz := (Bz0 + (dt * Bz0_rhs));
        Stage.stage_phi := (phi0 + (dt * phi0_rhs));
        Stage.stage_psi := (psi0 + (dt * psi0_rhs));
      |};
    StageFamily.stage2 :=
      {|
        Stage.stage_Ex := (((3 / 4 : R) * Ex0) + ((1 / 4 : R) * (Ex1 + (dt * Ex1_rhs))));
        Stage.stage_Ey := (((3 / 4 : R) * Ey0) + ((1 / 4 : R) * (Ey1 + (dt * Ey1_rhs))));
        Stage.stage_Ez := (((3 / 4 : R) * Ez0) + ((1 / 4 : R) * (Ez1 + (dt * Ez1_rhs))));
        Stage.stage_Bx := (((3 / 4 : R) * Bx0) + ((1 / 4 : R) * (Bx1 + (dt * Bx1_rhs))));
        Stage.stage_By := (((3 / 4 : R) * By0) + ((1 / 4 : R) * (By1 + (dt * By1_rhs))));
        Stage.stage_Bz := (((3 / 4 : R) * Bz0) + ((1 / 4 : R) * (Bz1 + (dt * Bz1_rhs))));
        Stage.stage_phi := (((3 / 4 : R) * phi0) + ((1 / 4 : R) * (phi1 + (dt * phi1_rhs))));
        Stage.stage_psi := (((3 / 4 : R) * psi0) + ((1 / 4 : R) * (psi1 + (dt * psi1_rhs))));
      |};
    StageFamily.stage3 :=
      {|
        Stage.stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))));
        Stage.stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))));
        Stage.stage_Ez := (((1 / 3) * Ez0) + ((2 / 3) * (Ez2 + (dt * Ez2_rhs))));
        Stage.stage_Bx := (((1 / 3) * Bx0) + ((2 / 3) * (Bx2 + (dt * Bx2_rhs))));
        Stage.stage_By := (((1 / 3) * By0) + ((2 / 3) * (By2 + (dt * By2_rhs))));
        Stage.stage_Bz := (((1 / 3) * Bz0) + ((2 / 3) * (Bz2 + (dt * Bz2_rhs))));
        Stage.stage_phi := (((1 / 3) * phi0) + ((2 / 3) * (phi2 + (dt * phi2_rhs))));
        Stage.stage_psi := (((1 / 3) * psi0) + ((2 / 3) * (psi2 + (dt * psi2_rhs))));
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
  let phi0 := U0.(State.phi) in
  let phi1 := U1.(State.phi) in
  let phi2 := U2.(State.phi) in
  let psi0 := U0.(State.psi) in
  let psi1 := U1.(State.psi) in
  let psi2 := U2.(State.psi) in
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
  let phi0_rhs := U0_RHS.(State.phi) in
  let phi1_rhs := U1_RHS.(State.phi) in
  let phi2_rhs := U2_RHS.(State.phi) in
  let psi0_rhs := U0_RHS.(State.psi) in
  let psi1_rhs := U1_RHS.(State.psi) in
  let psi2_rhs := U2_RHS.(State.psi) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  {|
    StageFamily.stage1 :=
      {|
        Stage.stage_Ex := (Ex0 + (dt * Ex0_rhs));
        Stage.stage_Ey := (Ey0 + (dt * Ey0_rhs));
        Stage.stage_Ez := (Ez0 + (dt * Ez0_rhs));
        Stage.stage_Bx := (Bx0 + (dt * Bx0_rhs));
        Stage.stage_By := (By0 + (dt * By0_rhs));
        Stage.stage_Bz := (Bz0 + (dt * Bz0_rhs));
        Stage.stage_phi := (phi0 + (dt * phi0_rhs));
        Stage.stage_psi := (psi0 + (dt * psi0_rhs));
      |};
    StageFamily.stage2 :=
      {|
        Stage.stage_Ex := (((3 / 4 : R) * Ex0) + ((1 / 4 : R) * (Ex1 + (dt * Ex1_rhs))));
        Stage.stage_Ey := (((3 / 4 : R) * Ey0) + ((1 / 4 : R) * (Ey1 + (dt * Ey1_rhs))));
        Stage.stage_Ez := (((3 / 4 : R) * Ez0) + ((1 / 4 : R) * (Ez1 + (dt * Ez1_rhs))));
        Stage.stage_Bx := (((3 / 4 : R) * Bx0) + ((1 / 4 : R) * (Bx1 + (dt * Bx1_rhs))));
        Stage.stage_By := (((3 / 4 : R) * By0) + ((1 / 4 : R) * (By1 + (dt * By1_rhs))));
        Stage.stage_Bz := (((3 / 4 : R) * Bz0) + ((1 / 4 : R) * (Bz1 + (dt * Bz1_rhs))));
        Stage.stage_phi := (((3 / 4 : R) * phi0) + ((1 / 4 : R) * (phi1 + (dt * phi1_rhs))));
        Stage.stage_psi := (((3 / 4 : R) * psi0) + ((1 / 4 : R) * (psi1 + (dt * psi1_rhs))));
      |};
    StageFamily.stage3 :=
      {|
        Stage.stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))));
        Stage.stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))));
        Stage.stage_Ez := (((1 / 3) * Ez0) + ((2 / 3) * (Ez2 + (dt * Ez2_rhs))));
        Stage.stage_Bx := (((1 / 3) * Bx0) + ((2 / 3) * (Bx2 + (dt * Bx2_rhs))));
        Stage.stage_By := (((1 / 3) * By0) + ((2 / 3) * (By2 + (dt * By2_rhs))));
        Stage.stage_Bz := (((1 / 3) * Bz0) + ((2 / 3) * (Bz2 + (dt * Bz2_rhs))));
        Stage.stage_phi := (((1 / 3) * phi0) + ((2 / 3) * (phi2 + (dt * phi2_rhs))));
        Stage.stage_psi := (((1 / 3) * psi0) + ((2 / 3) * (psi2 + (dt * psi2_rhs))));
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
  let phi0 := U0.(State.phi) in
  let phi1 := U1.(State.phi) in
  let phi2 := U2.(State.phi) in
  let psi0 := U0.(State.psi) in
  let psi1 := U1.(State.psi) in
  let psi2 := U2.(State.psi) in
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
  let phi0_rhs := U0_RHS.(State.phi) in
  let phi1_rhs := U1_RHS.(State.phi) in
  let phi2_rhs := U2_RHS.(State.phi) in
  let psi0_rhs := U0_RHS.(State.psi) in
  let psi1_rhs := U1_RHS.(State.psi) in
  let psi2_rhs := U2_RHS.(State.psi) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  {|
    StageFamily.stage1 :=
      {|
        Stage.stage_Ex := (Ex0 + (dt * Ex0_rhs));
        Stage.stage_Ey := (Ey0 + (dt * Ey0_rhs));
        Stage.stage_Ez := (Ez0 + (dt * Ez0_rhs));
        Stage.stage_Bx := (Bx0 + (dt * Bx0_rhs));
        Stage.stage_By := (By0 + (dt * By0_rhs));
        Stage.stage_Bz := (Bz0 + (dt * Bz0_rhs));
        Stage.stage_phi := (phi0 + (dt * phi0_rhs));
        Stage.stage_psi := (psi0 + (dt * psi0_rhs));
      |};
    StageFamily.stage2 :=
      {|
        Stage.stage_Ex := (((3 / 4 : R) * Ex0) + ((1 / 4 : R) * (Ex1 + (dt * Ex1_rhs))));
        Stage.stage_Ey := (((3 / 4 : R) * Ey0) + ((1 / 4 : R) * (Ey1 + (dt * Ey1_rhs))));
        Stage.stage_Ez := (((3 / 4 : R) * Ez0) + ((1 / 4 : R) * (Ez1 + (dt * Ez1_rhs))));
        Stage.stage_Bx := (((3 / 4 : R) * Bx0) + ((1 / 4 : R) * (Bx1 + (dt * Bx1_rhs))));
        Stage.stage_By := (((3 / 4 : R) * By0) + ((1 / 4 : R) * (By1 + (dt * By1_rhs))));
        Stage.stage_Bz := (((3 / 4 : R) * Bz0) + ((1 / 4 : R) * (Bz1 + (dt * Bz1_rhs))));
        Stage.stage_phi := (((3 / 4 : R) * phi0) + ((1 / 4 : R) * (phi1 + (dt * phi1_rhs))));
        Stage.stage_psi := (((3 / 4 : R) * psi0) + ((1 / 4 : R) * (psi1 + (dt * psi1_rhs))));
      |};
    StageFamily.stage3 :=
      {|
        Stage.stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))));
        Stage.stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))));
        Stage.stage_Ez := (((1 / 3) * Ez0) + ((2 / 3) * (Ez2 + (dt * Ez2_rhs))));
        Stage.stage_Bx := (((1 / 3) * Bx0) + ((2 / 3) * (Bx2 + (dt * Bx2_rhs))));
        Stage.stage_By := (((1 / 3) * By0) + ((2 / 3) * (By2 + (dt * By2_rhs))));
        Stage.stage_Bz := (((1 / 3) * Bz0) + ((2 / 3) * (Bz2 + (dt * Bz2_rhs))));
        Stage.stage_phi := (((1 / 3) * phi0) + ((2 / 3) * (phi2 + (dt * phi2_rhs))));
        Stage.stage_psi := (((1 / 3) * psi0) + ((2 / 3) * (psi2 + (dt * psi2_rhs))));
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
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_phi)) = U.(State.phi) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_phi)) = U.(State.phi) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_phi)) = U.(State.phi) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_psi)) = U.(State.psi) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_psi)) = U.(State.psi) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_psi)) = U.(State.psi).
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
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_phi)) = U.(State.phi) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_phi)) = U.(State.phi) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_phi)) = U.(State.phi) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_psi)) = U.(State.psi) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_psi)) = U.(State.psi) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_psi)) = U.(State.psi).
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
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_phi)) = U.(State.phi) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_phi)) = U.(State.phi) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_phi)) = U.(State.phi) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_psi)) = U.(State.psi) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_psi)) = U.(State.psi) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_psi)) = U.(State.psi).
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
        State.phi := 0;
        State.psi := 0;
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
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_phi)) = U.(State.phi) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_phi)) = U.(State.phi) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_phi)) = U.(State.phi) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_psi)) = U.(State.psi) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_psi)) = U.(State.psi) /\
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_psi)) = U.(State.psi).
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
        State.phi := 0;
        State.psi := 0;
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
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_phi)) = U.(State.phi) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_phi)) = U.(State.phi) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_phi)) = U.(State.phi) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_psi)) = U.(State.psi) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_psi)) = U.(State.psi) /\
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_psi)) = U.(State.psi).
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
        State.phi := 0;
        State.psi := 0;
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
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_phi)) = U.(State.phi) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_phi)) = U.(State.phi) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_phi)) = U.(State.phi) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_psi)) = U.(State.psi) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_psi)) = U.(State.psi) /\
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_psi)) = U.(State.psi).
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
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ] |
  solve [ reflexivity | (simpl; field) | simpl; nra ]].
Qed.

End hyperbolic_maxwell_2d_ssp_rk3.