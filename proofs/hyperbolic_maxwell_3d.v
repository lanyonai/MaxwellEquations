(* This proof artifact has been transpiled from the output of Lanyon's internal symbolic theorem-prover, 
which implements the axioms of IEEE-754 floating-point arithmetic as detailed in https://arxiv.org/abs/2503.13877. *)

From Stdlib Require Import Reals.
From Stdlib Require Import Lra.
Open Scope R_scope.

Module hyperbolic_maxwell_3d.

Module Coordinates.
    Record t := mk {
          x : R;
  y : R;
  z : R;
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

Module Fluxes3D.
    Record t := mk {
          xFlux : Flux.t;
  yFlux : Flux.t;
  zFlux : Flux.t;
    }.
End Fluxes3D.

Definition xFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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
  let expr4 := (expr1 * By) in
  let expr5 := (gamma * psi) in
  let expr6 := (expr1 * Bx) in
  {|
    Flux.flux_Ex := expr2;
    Flux.flux_Ey := expr3;
    Flux.flux_Ez := (-(expr4));
    Flux.flux_Bx := expr5;
    Flux.flux_By := (-(Ez));
    Flux.flux_Bz := Ey;
    Flux.flux_phi := (chi * Ex);
    Flux.flux_psi := (expr1 * (gamma * Bx));
  |}.

Definition yFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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
  let expr4 := (expr1 * By) in
  let expr5 := (gamma * psi) in
  let expr6 := (expr1 * Bx) in
  {|
    Flux.flux_Ex := (-(expr3));
    Flux.flux_Ey := expr2;
    Flux.flux_Ez := expr6;
    Flux.flux_Bx := Ez;
    Flux.flux_By := expr5;
    Flux.flux_Bz := (-(Ex));
    Flux.flux_phi := (chi * Ey);
    Flux.flux_psi := (expr1 * (gamma * By));
  |}.

Definition zFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Flux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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
  let expr4 := (expr1 * By) in
  let expr5 := (gamma * psi) in
  let expr6 := (expr1 * Bx) in
  {|
    Flux.flux_Ex := expr4;
    Flux.flux_Ey := (-(expr6));
    Flux.flux_Ez := expr2;
    Flux.flux_Bx := (-(Ey));
    Flux.flux_By := Ex;
    Flux.flux_Bz := expr5;
    Flux.flux_phi := (chi * Ez);
    Flux.flux_psi := (expr1 * (gamma * Bz));
  |}.

Definition fluxes (C : Coordinates.t) (P : Parameters.t) (U : State.t) : Fluxes3D.t :=
  {|
    Fluxes3D.xFlux := xFluxExprs C P U;
    Fluxes3D.yFlux := yFluxExprs C P U;
    Fluxes3D.zFlux := zFluxExprs C P U;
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

Module WaveSpeedEstimate3D.
    Record t := mk {
          xWaveSpeed : WaveSpeed.t;
  yWaveSpeed : WaveSpeed.t;
  zWaveSpeed : WaveSpeed.t;
    }.
End WaveSpeedEstimate3D.

Definition xWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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
  let z := C.(Coordinates.z) in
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

Definition zWaveSpeedExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeed.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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

Definition wavespeeds (C : Coordinates.t) (P : Parameters.t) (U : State.t) : WaveSpeedEstimate3D.t :=
  {|
    WaveSpeedEstimate3D.xWaveSpeed := xWaveSpeedExprs C P U;
    WaveSpeedEstimate3D.yWaveSpeed := yWaveSpeedExprs C P U;
    WaveSpeedEstimate3D.zWaveSpeed := zWaveSpeedExprs C P U;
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

Module FluxJacobians3D.
    Record t := mk {
          xFluxJacobian : FluxJacobian.t;
  yFluxJacobian : FluxJacobian.t;
  zFluxJacobian : FluxJacobian.t;
    }.
End FluxJacobians3D.

Definition xFluxJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobian.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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
  let z := C.(Coordinates.z) in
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

Definition zFluxJacobianExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobian.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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
        StateGradient.d_By := expr1;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
      |};
    FluxJacobian.flux_Ey :=
      {|
        StateGradient.d_Ex := expr2;
        StateGradient.d_Ey := expr2;
        StateGradient.d_Ez := expr2;
        StateGradient.d_Bx := (-(expr1));
        StateGradient.d_By := expr2;
        StateGradient.d_Bz := expr2;
        StateGradient.d_phi := expr2;
        StateGradient.d_psi := expr2;
      |};
    FluxJacobian.flux_Ez :=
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
    FluxJacobian.flux_Bx :=
      {|
        StateGradient.d_Ex := expr2;
        StateGradient.d_Ey := (-(1));
        StateGradient.d_Ez := expr2;
        StateGradient.d_Bx := expr2;
        StateGradient.d_By := expr2;
        StateGradient.d_Bz := expr2;
        StateGradient.d_phi := expr2;
        StateGradient.d_psi := expr2;
      |};
    FluxJacobian.flux_By :=
      {|
        StateGradient.d_Ex := 1;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := 0;
        StateGradient.d_Bx := 0;
        StateGradient.d_By := 0;
        StateGradient.d_Bz := 0;
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
      |};
    FluxJacobian.flux_Bz :=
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
    FluxJacobian.flux_phi :=
      {|
        StateGradient.d_Ex := 0;
        StateGradient.d_Ey := 0;
        StateGradient.d_Ez := chi;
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
        StateGradient.d_By := 0;
        StateGradient.d_Bz := (expr1 * gamma);
        StateGradient.d_phi := 0;
        StateGradient.d_psi := 0;
      |};
  |}.

Definition fluxJacobians (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobians3D.t :=
  {|
    FluxJacobians3D.xFluxJacobian := xFluxJacobianExprs C P U;
    FluxJacobians3D.yFluxJacobian := yFluxJacobianExprs C P U;
    FluxJacobians3D.zFluxJacobian := zFluxJacobianExprs C P U;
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

Module FluxJacobianEigendecomposition3D.
    Record t := mk {
          xFluxJacobianEigen : FluxJacobianEigen.t;
  yFluxJacobianEigen : FluxJacobianEigen.t;
  zFluxJacobianEigen : FluxJacobianEigen.t;
    }.
End FluxJacobianEigendecomposition3D.

Definition xFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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
  let z := C.(Coordinates.z) in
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

Definition zFluxJacobianEigenExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigen.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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

Definition fluxJacobianEigenvalues (C : Coordinates.t) (P : Parameters.t) (U : State.t) : FluxJacobianEigendecomposition3D.t :=
  {|
    FluxJacobianEigendecomposition3D.xFluxJacobianEigen := xFluxJacobianEigenExprs C P U;
    FluxJacobianEigendecomposition3D.yFluxJacobianEigen := yFluxJacobianEigenExprs C P U;
    FluxJacobianEigendecomposition3D.zFluxJacobianEigen := zFluxJacobianEigenExprs C P U;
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

Theorem zHyperbolicity (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    (exists r1 : R, r1 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) /\
    (exists r2 : R, r2 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) /\
    (exists r3 : R, r3 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) /\
    (exists r4 : R, r4 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)) /\
    (exists r5 : R, r5 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5)) /\
    (exists r6 : R, r6 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6)) /\
    (exists r7 : R, r7 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda7)) /\
    (exists r8 : R, r8 = (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda8)).
Proof. repeat split; [ exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1); reflexivity |
  exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2); reflexivity |
  exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3); reflexivity |
  exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4); reflexivity |
  exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5); reflexivity |
  exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6); reflexivity |
  exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda7); reflexivity |
  exists (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda8); reflexivity ].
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

Theorem zWaveStability (C : Coordinates.t) (P : Parameters.t) (U : State.t) :
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda1)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu1))) /\
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda2)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu2))) /\
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda3)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu3))) /\
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda4)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu4))) /\
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda5)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu5))) /\
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda6)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu6))) /\
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda7)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu7))) /\
    ((Rabs (zFluxJacobianEigenExprs C P U).(FluxJacobianEigen.lambda8)) <= (Rabs (zWaveSpeedExprs C P U).(WaveSpeed.mu8))).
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
  Ex_z : R;
  Ey_z : R;
  Ez_z : R;
  Bx_z : R;
  By_z : R;
  Bz_z : R;
  phi_z : R;
  psi_z : R;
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

Module DiffusiveFluxes3D.
    Record t := mk {
          xDiffusiveFlux : DiffusiveFlux.t;
  yDiffusiveFlux : DiffusiveFlux.t;
  zDiffusiveFlux : DiffusiveFlux.t;
    }.
End DiffusiveFluxes3D.

Definition xDiffusiveFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFlux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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
  let Ex_z := DU.(SpatialGradient.Ex_z) in
  let Ey_z := DU.(SpatialGradient.Ey_z) in
  let Ez_z := DU.(SpatialGradient.Ez_z) in
  let Bx_z := DU.(SpatialGradient.Bx_z) in
  let By_z := DU.(SpatialGradient.By_z) in
  let Bz_z := DU.(SpatialGradient.Bz_z) in
  let phi_z := DU.(SpatialGradient.phi_z) in
  let psi_z := DU.(SpatialGradient.psi_z) in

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
  let z := C.(Coordinates.z) in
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
  let Ex_z := DU.(SpatialGradient.Ex_z) in
  let Ey_z := DU.(SpatialGradient.Ey_z) in
  let Ez_z := DU.(SpatialGradient.Ez_z) in
  let Bx_z := DU.(SpatialGradient.Bx_z) in
  let By_z := DU.(SpatialGradient.By_z) in
  let Bz_z := DU.(SpatialGradient.Bz_z) in
  let phi_z := DU.(SpatialGradient.phi_z) in
  let psi_z := DU.(SpatialGradient.psi_z) in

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

Definition zDiffusiveFluxExprs (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFlux.t :=
  let x := C.(Coordinates.x) in
  let y := C.(Coordinates.y) in
  let z := C.(Coordinates.z) in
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
  let Ex_z := DU.(SpatialGradient.Ex_z) in
  let Ey_z := DU.(SpatialGradient.Ey_z) in
  let Ez_z := DU.(SpatialGradient.Ez_z) in
  let Bx_z := DU.(SpatialGradient.Bx_z) in
  let By_z := DU.(SpatialGradient.By_z) in
  let Bz_z := DU.(SpatialGradient.Bz_z) in
  let phi_z := DU.(SpatialGradient.phi_z) in
  let psi_z := DU.(SpatialGradient.psi_z) in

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

Definition diffusiveFluxes (C : Coordinates.t) (P : Parameters.t) (U : State.t) (DU : SpatialGradient.t) : DiffusiveFluxes3D.t :=
  {|
    DiffusiveFluxes3D.xDiffusiveFlux := xDiffusiveFluxExprs C P U DU;
    DiffusiveFluxes3D.yDiffusiveFlux := yDiffusiveFluxExprs C P U DU;
    DiffusiveFluxes3D.zDiffusiveFlux := zDiffusiveFluxExprs C P U DU;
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
        SpatialGradient.Ex_z := 0;
        SpatialGradient.Ey_z := 0;
        SpatialGradient.Ez_z := 0;
        SpatialGradient.Bx_z := 0;
        SpatialGradient.By_z := 0;
        SpatialGradient.Bz_z := 0;
        SpatialGradient.phi_z := 0;
        SpatialGradient.psi_z := 0;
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
        SpatialGradient.Ex_z := 0;
        SpatialGradient.Ey_z := 0;
        SpatialGradient.Ez_z := 0;
        SpatialGradient.Bx_z := 0;
        SpatialGradient.By_z := 0;
        SpatialGradient.Bz_z := 0;
        SpatialGradient.phi_z := 0;
        SpatialGradient.psi_z := 0;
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

Theorem zDiffusiveFluxConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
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
        SpatialGradient.Ex_z := 0;
        SpatialGradient.Ey_z := 0;
        SpatialGradient.Ez_z := 0;
        SpatialGradient.Bx_z := 0;
        SpatialGradient.By_z := 0;
        SpatialGradient.Bz_z := 0;
        SpatialGradient.phi_z := 0;
        SpatialGradient.psi_z := 0;
      |} in
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ex)) = 0 /\
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ey)) = 0 /\
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Ez)) = 0 /\
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Bx)) = 0 /\
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_By)) = 0 /\
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_Bz)) = 0 /\
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_phi)) = 0 /\
    ((zDiffusiveFluxExprs C P U DU).(DiffusiveFlux.diffusive_flux_psi)) = 0.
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
  let z := C.(Coordinates.z) in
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
  let z := C.(Coordinates.z) in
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
  let z := C.(Coordinates.z) in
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
  let z := C.(Coordinates.z) in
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

End hyperbolic_maxwell_3d.

Module hyperbolic_maxwell_3d_hll.

Import hyperbolic_maxwell_3d.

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

Module Waves3D.
    Record t := mk {
          xWaveFamily : WaveFamily.t;
  yWaveFamily : WaveFamily.t;
  zWaveFamily : WaveFamily.t;
    }.
End Waves3D.

Definition xWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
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
  let expr20 := (expr7 * By_R) in
  let expr21 := (expr7 * By_L) in
  let expr22 := ((expr19 - ((-(expr20)) - (-(expr21)))) / expr9) in
  let expr23 := (Bx_R - Bx_L) in
  let expr24 := ((1 / 2 : R) * expr23) in
  let expr25 := ((1 / 2 : R) * (expr5 * expr23)) in
  let expr26 := ((gamma * psi_R) - (gamma * psi_L)) in
  let expr27 := ((expr25 - expr26) / expr9) in
  let expr28 := (By_R - By_L) in
  let expr29 := ((1 / 2 : R) * expr28) in
  let expr30 := ((1 / 2 : R) * (expr5 * expr28)) in
  let expr31 := ((expr30 - ((-(Ez_R)) - (-(Ez_L)))) / expr9) in
  let expr32 := (Bz_R - Bz_L) in
  let expr33 := ((1 / 2 : R) * expr32) in
  let expr34 := ((1 / 2 : R) * (expr5 * expr32)) in
  let expr35 := ((expr34 - expr11) / expr9) in
  let expr36 := (phi_R - phi_L) in
  let expr37 := ((1 / 2 : R) * expr36) in
  let expr38 := ((1 / 2 : R) * (expr5 * expr36)) in
  let expr39 := ((expr38 - ((chi * Ex_R) - (chi * Ex_L))) / expr9) in
  let expr40 := (psi_R - psi_L) in
  let expr41 := ((1 / 2 : R) * expr40) in
  let expr42 := ((1 / 2 : R) * (expr5 * expr40)) in
  let expr43 := ((expr42 - ((expr7 * (gamma * Bx_R)) - (expr7 * (gamma * Bx_L)))) / expr9) in
  let expr44 := ((expr6 - ((-(expr14)) - (-(expr15)))) / expr9) in
  let expr45 := ((expr13 - expr8) / expr9) in
  let expr46 := (expr7 * Bx_R) in
  let expr47 := (expr7 * Bx_L) in
  let expr48 := ((expr19 - (expr46 - expr47)) / expr9) in
  let expr49 := ((expr25 - expr17) / expr9) in
  let expr50 := ((expr30 - expr26) / expr9) in
  let expr51 := ((expr34 - ((-(Ex_R)) - (-(Ex_L)))) / expr9) in
  let expr52 := ((expr38 - ((chi * Ey_R) - (chi * Ey_L))) / expr9) in
  let expr53 := ((expr42 - ((expr7 * (gamma * By_R)) - (expr7 * (gamma * By_L)))) / expr9) in
  let expr54 := ((expr6 - (expr20 - expr21)) / expr9) in
  let expr55 := ((expr13 - ((-(expr46)) - (-(expr47)))) / expr9) in
  let expr56 := ((expr19 - expr8) / expr9) in
  let expr57 := ((expr25 - ((-(Ey_R)) - (-(Ey_L)))) / expr9) in
  let expr58 := ((expr30 - expr1) / expr9) in
  let expr59 := ((expr34 - expr26) / expr9) in
  let expr60 := ((expr38 - ((chi * Ez_R) - (chi * Ez_L))) / expr9) in
  let expr61 := ((expr42 - ((expr7 * (gamma * Bz_R)) - (expr7 * (gamma * Bz_L)))) / expr9) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_Ex := (expr2 + expr10);
        Wave.wave_Ey := (expr12 + expr16);
        Wave.wave_Ez := (expr18 + expr22);
        Wave.wave_Bx := (expr24 + expr27);
        Wave.wave_By := (expr29 + expr31);
        Wave.wave_Bz := (expr33 + expr35);
        Wave.wave_phi := (expr37 + expr39);
        Wave.wave_psi := (expr41 + expr43);
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_Ex := (expr2 - expr10);
        Wave.wave_Ey := (expr12 - expr16);
        Wave.wave_Ez := (expr18 - expr22);
        Wave.wave_Bx := (expr24 - expr27);
        Wave.wave_By := (expr29 - expr31);
        Wave.wave_Bz := (expr33 - expr35);
        Wave.wave_phi := (expr37 - expr39);
        Wave.wave_psi := (expr41 - expr43);
      |};
  |}.

Definition yWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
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
  let expr20 := (expr7 * By_R) in
  let expr21 := (expr7 * By_L) in
  let expr22 := ((expr19 - ((-(expr20)) - (-(expr21)))) / expr9) in
  let expr23 := (Bx_R - Bx_L) in
  let expr24 := ((1 / 2 : R) * expr23) in
  let expr25 := ((1 / 2 : R) * (expr5 * expr23)) in
  let expr26 := ((gamma * psi_R) - (gamma * psi_L)) in
  let expr27 := ((expr25 - expr26) / expr9) in
  let expr28 := (By_R - By_L) in
  let expr29 := ((1 / 2 : R) * expr28) in
  let expr30 := ((1 / 2 : R) * (expr5 * expr28)) in
  let expr31 := ((expr30 - ((-(Ez_R)) - (-(Ez_L)))) / expr9) in
  let expr32 := (Bz_R - Bz_L) in
  let expr33 := ((1 / 2 : R) * expr32) in
  let expr34 := ((1 / 2 : R) * (expr5 * expr32)) in
  let expr35 := ((expr34 - expr11) / expr9) in
  let expr36 := (phi_R - phi_L) in
  let expr37 := ((1 / 2 : R) * expr36) in
  let expr38 := ((1 / 2 : R) * (expr5 * expr36)) in
  let expr39 := ((expr38 - ((chi * Ex_R) - (chi * Ex_L))) / expr9) in
  let expr40 := (psi_R - psi_L) in
  let expr41 := ((1 / 2 : R) * expr40) in
  let expr42 := ((1 / 2 : R) * (expr5 * expr40)) in
  let expr43 := ((expr42 - ((expr7 * (gamma * Bx_R)) - (expr7 * (gamma * Bx_L)))) / expr9) in
  let expr44 := ((expr6 - ((-(expr14)) - (-(expr15)))) / expr9) in
  let expr45 := ((expr13 - expr8) / expr9) in
  let expr46 := (expr7 * Bx_R) in
  let expr47 := (expr7 * Bx_L) in
  let expr48 := ((expr19 - (expr46 - expr47)) / expr9) in
  let expr49 := ((expr25 - expr17) / expr9) in
  let expr50 := ((expr30 - expr26) / expr9) in
  let expr51 := ((expr34 - ((-(Ex_R)) - (-(Ex_L)))) / expr9) in
  let expr52 := ((expr38 - ((chi * Ey_R) - (chi * Ey_L))) / expr9) in
  let expr53 := ((expr42 - ((expr7 * (gamma * By_R)) - (expr7 * (gamma * By_L)))) / expr9) in
  let expr54 := ((expr6 - (expr20 - expr21)) / expr9) in
  let expr55 := ((expr13 - ((-(expr46)) - (-(expr47)))) / expr9) in
  let expr56 := ((expr19 - expr8) / expr9) in
  let expr57 := ((expr25 - ((-(Ey_R)) - (-(Ey_L)))) / expr9) in
  let expr58 := ((expr30 - expr1) / expr9) in
  let expr59 := ((expr34 - expr26) / expr9) in
  let expr60 := ((expr38 - ((chi * Ez_R) - (chi * Ez_L))) / expr9) in
  let expr61 := ((expr42 - ((expr7 * (gamma * Bz_R)) - (expr7 * (gamma * Bz_L)))) / expr9) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_Ex := (expr2 + expr44);
        Wave.wave_Ey := (expr12 + expr45);
        Wave.wave_Ez := (expr18 + expr48);
        Wave.wave_Bx := (expr24 + expr49);
        Wave.wave_By := (expr29 + expr50);
        Wave.wave_Bz := (expr33 + expr51);
        Wave.wave_phi := (expr37 + expr52);
        Wave.wave_psi := (expr41 + expr53);
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_Ex := (expr2 - expr44);
        Wave.wave_Ey := (expr12 - expr45);
        Wave.wave_Ez := (expr18 - expr48);
        Wave.wave_Bx := (expr24 - expr49);
        Wave.wave_By := (expr29 - expr50);
        Wave.wave_Bz := (expr33 - expr51);
        Wave.wave_phi := (expr37 - expr52);
        Wave.wave_psi := (expr41 - expr53);
      |};
  |}.

Definition zWaveFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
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
  let expr20 := (expr7 * By_R) in
  let expr21 := (expr7 * By_L) in
  let expr22 := ((expr19 - ((-(expr20)) - (-(expr21)))) / expr9) in
  let expr23 := (Bx_R - Bx_L) in
  let expr24 := ((1 / 2 : R) * expr23) in
  let expr25 := ((1 / 2 : R) * (expr5 * expr23)) in
  let expr26 := ((gamma * psi_R) - (gamma * psi_L)) in
  let expr27 := ((expr25 - expr26) / expr9) in
  let expr28 := (By_R - By_L) in
  let expr29 := ((1 / 2 : R) * expr28) in
  let expr30 := ((1 / 2 : R) * (expr5 * expr28)) in
  let expr31 := ((expr30 - ((-(Ez_R)) - (-(Ez_L)))) / expr9) in
  let expr32 := (Bz_R - Bz_L) in
  let expr33 := ((1 / 2 : R) * expr32) in
  let expr34 := ((1 / 2 : R) * (expr5 * expr32)) in
  let expr35 := ((expr34 - expr11) / expr9) in
  let expr36 := (phi_R - phi_L) in
  let expr37 := ((1 / 2 : R) * expr36) in
  let expr38 := ((1 / 2 : R) * (expr5 * expr36)) in
  let expr39 := ((expr38 - ((chi * Ex_R) - (chi * Ex_L))) / expr9) in
  let expr40 := (psi_R - psi_L) in
  let expr41 := ((1 / 2 : R) * expr40) in
  let expr42 := ((1 / 2 : R) * (expr5 * expr40)) in
  let expr43 := ((expr42 - ((expr7 * (gamma * Bx_R)) - (expr7 * (gamma * Bx_L)))) / expr9) in
  let expr44 := ((expr6 - ((-(expr14)) - (-(expr15)))) / expr9) in
  let expr45 := ((expr13 - expr8) / expr9) in
  let expr46 := (expr7 * Bx_R) in
  let expr47 := (expr7 * Bx_L) in
  let expr48 := ((expr19 - (expr46 - expr47)) / expr9) in
  let expr49 := ((expr25 - expr17) / expr9) in
  let expr50 := ((expr30 - expr26) / expr9) in
  let expr51 := ((expr34 - ((-(Ex_R)) - (-(Ex_L)))) / expr9) in
  let expr52 := ((expr38 - ((chi * Ey_R) - (chi * Ey_L))) / expr9) in
  let expr53 := ((expr42 - ((expr7 * (gamma * By_R)) - (expr7 * (gamma * By_L)))) / expr9) in
  let expr54 := ((expr6 - (expr20 - expr21)) / expr9) in
  let expr55 := ((expr13 - ((-(expr46)) - (-(expr47)))) / expr9) in
  let expr56 := ((expr19 - expr8) / expr9) in
  let expr57 := ((expr25 - ((-(Ey_R)) - (-(Ey_L)))) / expr9) in
  let expr58 := ((expr30 - expr1) / expr9) in
  let expr59 := ((expr34 - expr26) / expr9) in
  let expr60 := ((expr38 - ((chi * Ez_R) - (chi * Ez_L))) / expr9) in
  let expr61 := ((expr42 - ((expr7 * (gamma * Bz_R)) - (expr7 * (gamma * Bz_L)))) / expr9) in
  {|
    WaveFamily.wave1 :=
      {|
        Wave.wave_Ex := (expr2 + expr54);
        Wave.wave_Ey := (expr12 + expr55);
        Wave.wave_Ez := (expr18 + expr56);
        Wave.wave_Bx := (expr24 + expr57);
        Wave.wave_By := (expr29 + expr58);
        Wave.wave_Bz := (expr33 + expr59);
        Wave.wave_phi := (expr37 + expr60);
        Wave.wave_psi := (expr41 + expr61);
      |};
    WaveFamily.wave2 :=
      {|
        Wave.wave_Ex := (expr2 - expr54);
        Wave.wave_Ey := (expr12 - expr55);
        Wave.wave_Ez := (expr18 - expr56);
        Wave.wave_Bx := (expr24 - expr57);
        Wave.wave_By := (expr29 - expr58);
        Wave.wave_Bz := (expr33 - expr59);
        Wave.wave_phi := (expr37 - expr60);
        Wave.wave_psi := (expr41 - expr61);
      |};
  |}.

Definition waves (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Waves3D.t :=
  {|
    Waves3D.xWaveFamily := xWaveFamilyExprs CL CR UL UR P;
    Waves3D.yWaveFamily := yWaveFamilyExprs CL CR UL UR P;
    Waves3D.zWaveFamily := zWaveFamilyExprs CL CR UL UR P;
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

Theorem zWaveConsistency (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Ex)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Ex)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Ey)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Ey)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Ez)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Ez)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Bx)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Bx)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_By)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_By)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_Bz)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_Bz)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_phi)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_phi)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave1).(Wave.wave_psi)) = 0 /\
    ((zWaveFamilyExprs C C U U P).(WaveFamily.wave2).(Wave.wave_psi)) = 0.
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

Module StateJumps3D.
    Record t := mk {
          xStateJump : StateJump.t;
  yStateJump : StateJump.t;
  zStateJump : StateJump.t;
    }.
End StateJumps3D.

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

Definition zStateJumpExprs (UL : State.t) (UR : State.t) : StateJump.t :=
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

Definition stateJumps (UL : State.t) (UR : State.t) : StateJumps3D.t :=
  {|
    StateJumps3D.xStateJump := xStateJumpExprs UL UR;
    StateJumps3D.yStateJump := yStateJumpExprs UL UR;
    StateJumps3D.zStateJump := zStateJumpExprs UL UR;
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

Module WaveSums3D.
    Record t := mk {
          xWaveSum : WaveSum.t;
  yWaveSum : WaveSum.t;
  zWaveSum : WaveSum.t;
    }.
End WaveSums3D.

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

Definition zWaveSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSum.t :=
  {|
    WaveSum.wave_sum_Ex := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex);
    WaveSum.wave_sum_Ey := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey);
    WaveSum.wave_sum_Ez := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez);
    WaveSum.wave_sum_Bx := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx);
    WaveSum.wave_sum_By := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By);
    WaveSum.wave_sum_Bz := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz);
    WaveSum.wave_sum_phi := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi);
    WaveSum.wave_sum_psi := (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi)
  |}.

Definition waveSums (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : WaveSums3D.t :=
  {|
    WaveSums3D.xWaveSum := xWaveSumExprs CL CR UL UR P;
    WaveSums3D.yWaveSum := yWaveSumExprs CL CR UL UR P;
    WaveSums3D.zWaveSum := zWaveSumExprs CL CR UL UR P;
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

Theorem zWaveJumpCondition (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) :
    ((zStateJumpExprs UL UR).(StateJump.jump_Ex) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Ex)) /\
    ((zStateJumpExprs UL UR).(StateJump.jump_Ey) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Ey)) /\
    ((zStateJumpExprs UL UR).(StateJump.jump_Ez) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Ez)) /\
    ((zStateJumpExprs UL UR).(StateJump.jump_Bx) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Bx)) /\
    ((zStateJumpExprs UL UR).(StateJump.jump_By) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_By)) /\
    ((zStateJumpExprs UL UR).(StateJump.jump_Bz) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_Bz)) /\
    ((zStateJumpExprs UL UR).(StateJump.jump_phi) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_phi)) /\
    ((zStateJumpExprs UL UR).(StateJump.jump_psi) = (zWaveSumExprs CL CR UL UR P).(WaveSum.wave_sum_psi)).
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

Module Speeds3D.
    Record t := mk {
          xSpeedFamily : SpeedFamily.t;
  ySpeedFamily : SpeedFamily.t;
  zSpeedFamily : SpeedFamily.t;
    }.
End Speeds3D.

Definition xSpeedFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : SpeedFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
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
  let z_L := CL.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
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

Definition zSpeedFamilyExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : SpeedFamily.t :=
  let x_L := CL.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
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
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Speeds3D.t :=
  {|
    Speeds3D.xSpeedFamily := xSpeedFamilyExprs CL CR UL UR P;
    Speeds3D.ySpeedFamily := ySpeedFamilyExprs CL CR UL UR P;
    Speeds3D.zSpeedFamily := zSpeedFamilyExprs CL CR UL UR P;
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

Module Fluctuations3D.
    Record t := mk {
          xFluctuation : Fluctuation.t;
  yFluctuation : Fluctuation.t;
  zFluctuation : Fluctuation.t;
    }.
End Fluctuations3D.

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

Definition zLeftFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_Ex := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ey := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ez := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bx := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_By := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bz := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_phi := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_psi := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi) * (Rmin (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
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

Definition zRightFluctuationExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuation.t :=
  {|
    Fluctuation.fluctuation_Ex := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ey := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Ez := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bx := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_By := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_Bz := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_phi := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0);

    Fluctuation.fluctuation_psi := 
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1) 0) +
      (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi) * (Rmax (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2) 0)
  |}.

Definition leftFluctuations (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuations3D.t :=
  {|
    Fluctuations3D.xFluctuation := xLeftFluctuationExprs CL CR UL UR P;
    Fluctuations3D.yFluctuation := yLeftFluctuationExprs CL CR UL UR P;
    Fluctuations3D.zFluctuation := zLeftFluctuationExprs CL CR UL UR P;
  |}.

Definition rightFluctuations (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : Fluctuations3D.t :=
  {|
    Fluctuations3D.xFluctuation := xRightFluctuationExprs CL CR UL UR P;
    Fluctuations3D.yFluctuation := yRightFluctuationExprs CL CR UL UR P;
    Fluctuations3D.zFluctuation := zRightFluctuationExprs CL CR UL UR P;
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

Theorem zLeftFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ex)) = 0 /\
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ey)) = 0 /\
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ez)) = 0 /\
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bx)) = 0 /\
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_By)) = 0 /\
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bz)) = 0 /\
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_phi)) = 0 /\
    ((zLeftFluctuationExprs C C U U P).(Fluctuation.fluctuation_psi)) = 0.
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

Theorem zRightFluctuationsConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ex)) = 0 /\
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ey)) = 0 /\
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Ez)) = 0 /\
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bx)) = 0 /\
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_By)) = 0 /\
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_Bz)) = 0 /\
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_phi)) = 0 /\
    ((zRightFluctuationExprs C C U U P).(Fluctuation.fluctuation_psi)) = 0.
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

Module FluxJumps3D.
    Record t := mk {
          xFluxJump : FluxJump.t;
  yFluxJump : FluxJump.t;
  zFluxJump : FluxJump.t;
    }.
End FluxJumps3D.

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

Definition zFluxJumpExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluxJump.t :=
  {|
    FluxJump.flux_jump_Ex := (zFluxExprs CR P UR).(Flux.flux_Ex) - (zFluxExprs CL P UL).(Flux.flux_Ex);
    FluxJump.flux_jump_Ey := (zFluxExprs CR P UR).(Flux.flux_Ey) - (zFluxExprs CL P UL).(Flux.flux_Ey);
    FluxJump.flux_jump_Ez := (zFluxExprs CR P UR).(Flux.flux_Ez) - (zFluxExprs CL P UL).(Flux.flux_Ez);
    FluxJump.flux_jump_Bx := (zFluxExprs CR P UR).(Flux.flux_Bx) - (zFluxExprs CL P UL).(Flux.flux_Bx);
    FluxJump.flux_jump_By := (zFluxExprs CR P UR).(Flux.flux_By) - (zFluxExprs CL P UL).(Flux.flux_By);
    FluxJump.flux_jump_Bz := (zFluxExprs CR P UR).(Flux.flux_Bz) - (zFluxExprs CL P UL).(Flux.flux_Bz);
    FluxJump.flux_jump_phi := (zFluxExprs CR P UR).(Flux.flux_phi) - (zFluxExprs CL P UL).(Flux.flux_phi);
    FluxJump.flux_jump_psi := (zFluxExprs CR P UR).(Flux.flux_psi) - (zFluxExprs CL P UL).(Flux.flux_psi)
  |}.

Definition fluxJumps (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t): FluxJumps3D.t :=
  {|
    FluxJumps3D.xFluxJump := xFluxJumpExprs CL CR UL UR P;
    FluxJumps3D.yFluxJump := yFluxJumpExprs CL CR UL UR P;
    FluxJumps3D.zFluxJump := zFluxJumpExprs CL CR UL UR P;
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

Module FluctuationSums3D.
    Record t := mk {
          xFluctuationSum : FluctuationSum.t;
  yFluctuationSum : FluctuationSum.t;
  zFluctuationSum : FluctuationSum.t;
    }.
End FluctuationSums3D.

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

Definition zFluctuationSumExprs (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSum.t :=
  {|
    FluctuationSum.fluctuation_sum_Ex := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ex) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ex);
    FluctuationSum.fluctuation_sum_Ey := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ey) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ey);
    FluctuationSum.fluctuation_sum_Ez := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ez) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Ez);
    FluctuationSum.fluctuation_sum_Bx := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bx) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bx);
    FluctuationSum.fluctuation_sum_By := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_By) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_By);
    FluctuationSum.fluctuation_sum_Bz := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bz) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_Bz);
    FluctuationSum.fluctuation_sum_phi := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_phi) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_phi);
    FluctuationSum.fluctuation_sum_psi := (zLeftFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_psi) + (zRightFluctuationExprs CL CR UL UR P).(Fluctuation.fluctuation_psi)
  |}.

Definition fluctuationSums (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) : FluctuationSums3D.t :=
  {|
    FluctuationSums3D.xFluctuationSum := xFluctuationSumExprs CL CR UL UR P;
    FluctuationSums3D.yFluctuationSum := yFluctuationSumExprs CL CR UL UR P;
    FluctuationSums3D.zFluctuationSum := zFluctuationSumExprs CL CR UL UR P;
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
      let z_L := CL.(Coordinates.z) in
      let z_R := CR.(Coordinates.z) in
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
      let z_L := CL.(Coordinates.z) in
      let z_R := CR.(Coordinates.z) in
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

Theorem zFluxConservative (CL : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (UR : State.t) (P : Parameters.t) (SpeedGapNondegenerate : (
      let x_L := CL.(Coordinates.x) in
      let x_R := CR.(Coordinates.x) in
      let y_L := CL.(Coordinates.y) in
      let y_R := CR.(Coordinates.y) in
      let z_L := CL.(Coordinates.z) in
      let z_R := CR.(Coordinates.z) in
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
      (expr1 - expr2 <> 0))) :    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ex) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ex)) /\
    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ey) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ey)) /\
    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Ez) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Ez)) /\
    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Bx) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Bx)) /\
    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_By) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_By)) /\
    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_Bz) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_Bz)) /\
    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_phi) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_phi)) /\
    ((zFluxJumpExprs CL CR UL UR P).(FluxJump.flux_jump_psi) = (zFluctuationSumExprs CL CR UL UR P).(FluctuationSum.fluctuation_sum_psi)).
Proof.
  set (sL := (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed1));
  set (sR := (zSpeedFamilyExprs CL CR UL UR P).(SpeedFamily.speed2));
  assert (gap : (sR - sL <> 0)) by exact SpeedGapNondegenerate;
  assert (fluctuationSum : forall w1 w2 : R,
            w1 * Rmin sL 0 + w2 * Rmin sR 0 + (w1 * Rmax sL 0 + w2 * Rmax sR 0) = w1 * sL + w2 * sR) by (
            intros w1 w2;
            replace (Rmin sL 0) with (sL - Rmax sL 0) by (unfold Rmin, Rmax; destruct (Rle_dec sL 0); lra);
            replace (Rmin sR 0) with (sR - Rmax sR 0) by (unfold Rmin, Rmax; destruct (Rle_dec sR 0); lra);
            ring).
  repeat match goal with |- _  /\ _ => split end;
    [ transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Ex (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Ex Fluctuation.fluctuation_Ex];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ex) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ex));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Ey (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Ey Fluctuation.fluctuation_Ey];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ey) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ey));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Ez (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Ez Fluctuation.fluctuation_Ez];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Ez) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Ez));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Bx (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Bx Fluctuation.fluctuation_Bx];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bx) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bx));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_By (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_By Fluctuation.fluctuation_By];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_By) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_By));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_Bz (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_Bz Fluctuation.fluctuation_Bz];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_Bz) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_Bz));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_phi (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_phi Fluctuation.fluctuation_phi];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_phi) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_phi));
                    fold sL; fold sR; reflexivity ]
 | transitivity ((zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) * sL + (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi) * sR); [ 
                    eapply (two_wave_flux_jump sL sR (StateJump.jump_psi (zStateJumpExprs UL UR)));
                    [ exact gap | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring | unfold sL, sR; simpl; unfold Rdiv; rewrite ?Rinv_sym_gap; unfold Rdiv; ring ]
                    | unfold zFluctuationSumExprs, zLeftFluctuationExprs, zRightFluctuationExprs;
                    cbn [FluctuationSum.fluctuation_sum_psi Fluctuation.fluctuation_psi];
                    rewrite <- (fluctuationSum (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave1).(Wave.wave_psi) (zWaveFamilyExprs CL CR UL UR P).(WaveFamily.wave2).(Wave.wave_psi));
                    fold sL; fold sR; reflexivity ]
 ].
Qed.

End hyperbolic_maxwell_3d_hll.

Module hyperbolic_maxwell_3d_minmod.

Import hyperbolic_maxwell_3d.

Module Reconstruction.
    Record t := mk {
          reconstruction_Ex : R;
  reconstruction_Ey : R;
  reconstruction_Ez : R;
  reconstruction_Bx : R;
  reconstruction_By : R;
  reconstruction_Bz : R;
  reconstruction_phi : R;
  reconstruction_psi : R;
    }.
End Reconstruction.

Module Reconstruction3D.
    Record t := mk {
          xReconstruction : Reconstruction.t;
  yReconstruction : Reconstruction.t;
  zReconstruction : Reconstruction.t;
    }.
End Reconstruction3D.

Definition xLeftReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in 
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in 
  let y := C.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in 
  let z := C.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let Ex_L := UL.(State.Ex) in 
  let Ex := U.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in 
  let Ey := U.(State.Ey) in
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in 
  let Ez := U.(State.Ez) in
  let Ez_R := UR.(State.Ez) in
  let Bx_L := UL.(State.Bx) in 
  let Bx := U.(State.Bx) in
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in 
  let By := U.(State.By) in
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in 
  let Bz := U.(State.Bz) in
  let Bz_R := UR.(State.Bz) in
  let phi_L := UL.(State.phi) in 
  let phi := U.(State.phi) in
  let phi_R := UR.(State.phi) in
  let psi_L := UL.(State.psi) in 
  let psi := U.(State.psi) in
  let psi_R := UR.(State.psi) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  {|
    Reconstruction.reconstruction_Ex := (Ex - ((1 / 2 : R) * ((Rmax 0 (Rmin (Ex - Ex_L) (Ex_R - Ex))) + (Rmin 0 (Rmax
      (Ex - Ex_L) (Ex_R - Ex))))));
    Reconstruction.reconstruction_Ey := (Ey - ((1 / 2 : R) * ((Rmax 0 (Rmin (Ey - Ey_L) (Ey_R - Ey))) + (Rmin 0 (Rmax
      (Ey - Ey_L) (Ey_R - Ey))))));
    Reconstruction.reconstruction_Ez := (Ez - ((1 / 2 : R) * ((Rmax 0 (Rmin (Ez - Ez_L) (Ez_R - Ez))) + (Rmin 0 (Rmax
      (Ez - Ez_L) (Ez_R - Ez))))));
    Reconstruction.reconstruction_Bx := (Bx - ((1 / 2 : R) * ((Rmax 0 (Rmin (Bx - Bx_L) (Bx_R - Bx))) + (Rmin 0 (Rmax
      (Bx - Bx_L) (Bx_R - Bx))))));
    Reconstruction.reconstruction_By := (By - ((1 / 2 : R) * ((Rmax 0 (Rmin (By - By_L) (By_R - By))) + (Rmin 0 (Rmax
      (By - By_L) (By_R - By))))));
    Reconstruction.reconstruction_Bz := (Bz - ((1 / 2 : R) * ((Rmax 0 (Rmin (Bz - Bz_L) (Bz_R - Bz))) + (Rmin 0 (Rmax
      (Bz - Bz_L) (Bz_R - Bz))))));
    Reconstruction.reconstruction_phi := (phi - ((1 / 2 : R) * ((Rmax 0 (Rmin (phi - phi_L) (phi_R - phi))) + (Rmin 0
      (Rmax (phi - phi_L) (phi_R - phi))))));
    Reconstruction.reconstruction_psi := (psi - ((1 / 2 : R) * ((Rmax 0 (Rmin (psi - psi_L) (psi_R - psi))) + (Rmin 0
      (Rmax (psi - psi_L) (psi_R - psi))))))
  |}.

Definition yLeftReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in 
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in 
  let y := C.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in 
  let z := C.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let Ex_L := UL.(State.Ex) in 
  let Ex := U.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in 
  let Ey := U.(State.Ey) in
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in 
  let Ez := U.(State.Ez) in
  let Ez_R := UR.(State.Ez) in
  let Bx_L := UL.(State.Bx) in 
  let Bx := U.(State.Bx) in
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in 
  let By := U.(State.By) in
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in 
  let Bz := U.(State.Bz) in
  let Bz_R := UR.(State.Bz) in
  let phi_L := UL.(State.phi) in 
  let phi := U.(State.phi) in
  let phi_R := UR.(State.phi) in
  let psi_L := UL.(State.psi) in 
  let psi := U.(State.psi) in
  let psi_R := UR.(State.psi) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  {|
    Reconstruction.reconstruction_Ex := (Ex - ((1 / 2 : R) * ((Rmax 0 (Rmin (Ex - Ex_L) (Ex_R - Ex))) + (Rmin 0 (Rmax
      (Ex - Ex_L) (Ex_R - Ex))))));
    Reconstruction.reconstruction_Ey := (Ey - ((1 / 2 : R) * ((Rmax 0 (Rmin (Ey - Ey_L) (Ey_R - Ey))) + (Rmin 0 (Rmax
      (Ey - Ey_L) (Ey_R - Ey))))));
    Reconstruction.reconstruction_Ez := (Ez - ((1 / 2 : R) * ((Rmax 0 (Rmin (Ez - Ez_L) (Ez_R - Ez))) + (Rmin 0 (Rmax
      (Ez - Ez_L) (Ez_R - Ez))))));
    Reconstruction.reconstruction_Bx := (Bx - ((1 / 2 : R) * ((Rmax 0 (Rmin (Bx - Bx_L) (Bx_R - Bx))) + (Rmin 0 (Rmax
      (Bx - Bx_L) (Bx_R - Bx))))));
    Reconstruction.reconstruction_By := (By - ((1 / 2 : R) * ((Rmax 0 (Rmin (By - By_L) (By_R - By))) + (Rmin 0 (Rmax
      (By - By_L) (By_R - By))))));
    Reconstruction.reconstruction_Bz := (Bz - ((1 / 2 : R) * ((Rmax 0 (Rmin (Bz - Bz_L) (Bz_R - Bz))) + (Rmin 0 (Rmax
      (Bz - Bz_L) (Bz_R - Bz))))));
    Reconstruction.reconstruction_phi := (phi - ((1 / 2 : R) * ((Rmax 0 (Rmin (phi - phi_L) (phi_R - phi))) + (Rmin 0
      (Rmax (phi - phi_L) (phi_R - phi))))));
    Reconstruction.reconstruction_psi := (psi - ((1 / 2 : R) * ((Rmax 0 (Rmin (psi - psi_L) (psi_R - psi))) + (Rmin 0
      (Rmax (psi - psi_L) (psi_R - psi))))))
  |}.

Definition zLeftReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in 
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in 
  let y := C.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in 
  let z := C.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let Ex_L := UL.(State.Ex) in 
  let Ex := U.(State.Ex) in
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in 
  let Ey := U.(State.Ey) in
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in 
  let Ez := U.(State.Ez) in
  let Ez_R := UR.(State.Ez) in
  let Bx_L := UL.(State.Bx) in 
  let Bx := U.(State.Bx) in
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in 
  let By := U.(State.By) in
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in 
  let Bz := U.(State.Bz) in
  let Bz_R := UR.(State.Bz) in
  let phi_L := UL.(State.phi) in 
  let phi := U.(State.phi) in
  let phi_R := UR.(State.phi) in
  let psi_L := UL.(State.psi) in 
  let psi := U.(State.psi) in
  let psi_R := UR.(State.psi) in
  let c := P.(Parameters.c) in
  let chi := P.(Parameters.chi) in
  let gamma := P.(Parameters.gamma) in
  {|
    Reconstruction.reconstruction_Ex := (Ex - ((1 / 2 : R) * ((Rmax 0 (Rmin (Ex - Ex_L) (Ex_R - Ex))) + (Rmin 0 (Rmax
      (Ex - Ex_L) (Ex_R - Ex))))));
    Reconstruction.reconstruction_Ey := (Ey - ((1 / 2 : R) * ((Rmax 0 (Rmin (Ey - Ey_L) (Ey_R - Ey))) + (Rmin 0 (Rmax
      (Ey - Ey_L) (Ey_R - Ey))))));
    Reconstruction.reconstruction_Ez := (Ez - ((1 / 2 : R) * ((Rmax 0 (Rmin (Ez - Ez_L) (Ez_R - Ez))) + (Rmin 0 (Rmax
      (Ez - Ez_L) (Ez_R - Ez))))));
    Reconstruction.reconstruction_Bx := (Bx - ((1 / 2 : R) * ((Rmax 0 (Rmin (Bx - Bx_L) (Bx_R - Bx))) + (Rmin 0 (Rmax
      (Bx - Bx_L) (Bx_R - Bx))))));
    Reconstruction.reconstruction_By := (By - ((1 / 2 : R) * ((Rmax 0 (Rmin (By - By_L) (By_R - By))) + (Rmin 0 (Rmax
      (By - By_L) (By_R - By))))));
    Reconstruction.reconstruction_Bz := (Bz - ((1 / 2 : R) * ((Rmax 0 (Rmin (Bz - Bz_L) (Bz_R - Bz))) + (Rmin 0 (Rmax
      (Bz - Bz_L) (Bz_R - Bz))))));
    Reconstruction.reconstruction_phi := (phi - ((1 / 2 : R) * ((Rmax 0 (Rmin (phi - phi_L) (phi_R - phi))) + (Rmin 0
      (Rmax (phi - phi_L) (phi_R - phi))))));
    Reconstruction.reconstruction_psi := (psi - ((1 / 2 : R) * ((Rmax 0 (Rmin (psi - psi_L) (psi_R - psi))) + (Rmin 0
      (Rmax (psi - psi_L) (psi_R - psi))))))
  |}.

Definition xRightReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y := C.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z := C.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let Ex_L := UL.(State.Ex) in
  let Ex := U.(State.Ex) in 
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in
  let Ey := U.(State.Ey) in 
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in
  let Ez := U.(State.Ez) in 
  let Ez_R := UR.(State.Ez) in
  let Bx_L := UL.(State.Bx) in
  let Bx := U.(State.Bx) in 
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in
  let By := U.(State.By) in 
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in
  let Bz := U.(State.Bz) in 
  let Bz_R := UR.(State.Bz) in
  let phi_L := UL.(State.phi) in
  let phi := U.(State.phi) in 
  let phi_R := UR.(State.phi) in
  let psi_L := UL.(State.psi) in
  let psi := U.(State.psi) in 
  let psi_R := UR.(State.psi) in
  let c := P.(Parameters.c) in 
  let chi := P.(Parameters.chi) in 
  let gamma := P.(Parameters.gamma) in 
  {|
    Reconstruction.reconstruction_Ex := (Ex + ((1 / 2 : R) * ((Rmax 0 (Rmin (Ex - Ex_L) (Ex_R - Ex))) + (Rmin 0 (Rmax
      (Ex - Ex_L) (Ex_R - Ex))))));
    Reconstruction.reconstruction_Ey := (Ey + ((1 / 2 : R) * ((Rmax 0 (Rmin (Ey - Ey_L) (Ey_R - Ey))) + (Rmin 0 (Rmax
      (Ey - Ey_L) (Ey_R - Ey))))));
    Reconstruction.reconstruction_Ez := (Ez + ((1 / 2 : R) * ((Rmax 0 (Rmin (Ez - Ez_L) (Ez_R - Ez))) + (Rmin 0 (Rmax
      (Ez - Ez_L) (Ez_R - Ez))))));
    Reconstruction.reconstruction_Bx := (Bx + ((1 / 2 : R) * ((Rmax 0 (Rmin (Bx - Bx_L) (Bx_R - Bx))) + (Rmin 0 (Rmax
      (Bx - Bx_L) (Bx_R - Bx))))));
    Reconstruction.reconstruction_By := (By + ((1 / 2 : R) * ((Rmax 0 (Rmin (By - By_L) (By_R - By))) + (Rmin 0 (Rmax
      (By - By_L) (By_R - By))))));
    Reconstruction.reconstruction_Bz := (Bz + ((1 / 2 : R) * ((Rmax 0 (Rmin (Bz - Bz_L) (Bz_R - Bz))) + (Rmin 0 (Rmax
      (Bz - Bz_L) (Bz_R - Bz))))));
    Reconstruction.reconstruction_phi := (phi + ((1 / 2 : R) * ((Rmax 0 (Rmin (phi - phi_L) (phi_R - phi))) + (Rmin 0
      (Rmax (phi - phi_L) (phi_R - phi))))));
    Reconstruction.reconstruction_psi := (psi + ((1 / 2 : R) * ((Rmax 0 (Rmin (psi - psi_L) (psi_R - psi))) + (Rmin 0
      (Rmax (psi - psi_L) (psi_R - psi))))))
  |}.

Definition yRightReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y := C.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z := C.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let Ex_L := UL.(State.Ex) in
  let Ex := U.(State.Ex) in 
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in
  let Ey := U.(State.Ey) in 
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in
  let Ez := U.(State.Ez) in 
  let Ez_R := UR.(State.Ez) in
  let Bx_L := UL.(State.Bx) in
  let Bx := U.(State.Bx) in 
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in
  let By := U.(State.By) in 
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in
  let Bz := U.(State.Bz) in 
  let Bz_R := UR.(State.Bz) in
  let phi_L := UL.(State.phi) in
  let phi := U.(State.phi) in 
  let phi_R := UR.(State.phi) in
  let psi_L := UL.(State.psi) in
  let psi := U.(State.psi) in 
  let psi_R := UR.(State.psi) in
  let c := P.(Parameters.c) in 
  let chi := P.(Parameters.chi) in 
  let gamma := P.(Parameters.gamma) in 
  {|
    Reconstruction.reconstruction_Ex := (Ex + ((1 / 2 : R) * ((Rmax 0 (Rmin (Ex - Ex_L) (Ex_R - Ex))) + (Rmin 0 (Rmax
      (Ex - Ex_L) (Ex_R - Ex))))));
    Reconstruction.reconstruction_Ey := (Ey + ((1 / 2 : R) * ((Rmax 0 (Rmin (Ey - Ey_L) (Ey_R - Ey))) + (Rmin 0 (Rmax
      (Ey - Ey_L) (Ey_R - Ey))))));
    Reconstruction.reconstruction_Ez := (Ez + ((1 / 2 : R) * ((Rmax 0 (Rmin (Ez - Ez_L) (Ez_R - Ez))) + (Rmin 0 (Rmax
      (Ez - Ez_L) (Ez_R - Ez))))));
    Reconstruction.reconstruction_Bx := (Bx + ((1 / 2 : R) * ((Rmax 0 (Rmin (Bx - Bx_L) (Bx_R - Bx))) + (Rmin 0 (Rmax
      (Bx - Bx_L) (Bx_R - Bx))))));
    Reconstruction.reconstruction_By := (By + ((1 / 2 : R) * ((Rmax 0 (Rmin (By - By_L) (By_R - By))) + (Rmin 0 (Rmax
      (By - By_L) (By_R - By))))));
    Reconstruction.reconstruction_Bz := (Bz + ((1 / 2 : R) * ((Rmax 0 (Rmin (Bz - Bz_L) (Bz_R - Bz))) + (Rmin 0 (Rmax
      (Bz - Bz_L) (Bz_R - Bz))))));
    Reconstruction.reconstruction_phi := (phi + ((1 / 2 : R) * ((Rmax 0 (Rmin (phi - phi_L) (phi_R - phi))) + (Rmin 0
      (Rmax (phi - phi_L) (phi_R - phi))))));
    Reconstruction.reconstruction_psi := (psi + ((1 / 2 : R) * ((Rmax 0 (Rmin (psi - psi_L) (psi_R - psi))) + (Rmin 0
      (Rmax (psi - psi_L) (psi_R - psi))))))
  |}.

Definition zRightReconstructionExprs (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction.t :=
  let x_L := CL.(Coordinates.x) in
  let x := C.(Coordinates.x) in
  let x_R := CR.(Coordinates.x) in
  let y_L := CL.(Coordinates.y) in
  let y := C.(Coordinates.y) in
  let y_R := CR.(Coordinates.y) in
  let z_L := CL.(Coordinates.z) in
  let z := C.(Coordinates.z) in
  let z_R := CR.(Coordinates.z) in
  let Ex_L := UL.(State.Ex) in
  let Ex := U.(State.Ex) in 
  let Ex_R := UR.(State.Ex) in
  let Ey_L := UL.(State.Ey) in
  let Ey := U.(State.Ey) in 
  let Ey_R := UR.(State.Ey) in
  let Ez_L := UL.(State.Ez) in
  let Ez := U.(State.Ez) in 
  let Ez_R := UR.(State.Ez) in
  let Bx_L := UL.(State.Bx) in
  let Bx := U.(State.Bx) in 
  let Bx_R := UR.(State.Bx) in
  let By_L := UL.(State.By) in
  let By := U.(State.By) in 
  let By_R := UR.(State.By) in
  let Bz_L := UL.(State.Bz) in
  let Bz := U.(State.Bz) in 
  let Bz_R := UR.(State.Bz) in
  let phi_L := UL.(State.phi) in
  let phi := U.(State.phi) in 
  let phi_R := UR.(State.phi) in
  let psi_L := UL.(State.psi) in
  let psi := U.(State.psi) in 
  let psi_R := UR.(State.psi) in
  let c := P.(Parameters.c) in 
  let chi := P.(Parameters.chi) in 
  let gamma := P.(Parameters.gamma) in 
  {|
    Reconstruction.reconstruction_Ex := (Ex + ((1 / 2 : R) * ((Rmax 0 (Rmin (Ex - Ex_L) (Ex_R - Ex))) + (Rmin 0 (Rmax
      (Ex - Ex_L) (Ex_R - Ex))))));
    Reconstruction.reconstruction_Ey := (Ey + ((1 / 2 : R) * ((Rmax 0 (Rmin (Ey - Ey_L) (Ey_R - Ey))) + (Rmin 0 (Rmax
      (Ey - Ey_L) (Ey_R - Ey))))));
    Reconstruction.reconstruction_Ez := (Ez + ((1 / 2 : R) * ((Rmax 0 (Rmin (Ez - Ez_L) (Ez_R - Ez))) + (Rmin 0 (Rmax
      (Ez - Ez_L) (Ez_R - Ez))))));
    Reconstruction.reconstruction_Bx := (Bx + ((1 / 2 : R) * ((Rmax 0 (Rmin (Bx - Bx_L) (Bx_R - Bx))) + (Rmin 0 (Rmax
      (Bx - Bx_L) (Bx_R - Bx))))));
    Reconstruction.reconstruction_By := (By + ((1 / 2 : R) * ((Rmax 0 (Rmin (By - By_L) (By_R - By))) + (Rmin 0 (Rmax
      (By - By_L) (By_R - By))))));
    Reconstruction.reconstruction_Bz := (Bz + ((1 / 2 : R) * ((Rmax 0 (Rmin (Bz - Bz_L) (Bz_R - Bz))) + (Rmin 0 (Rmax
      (Bz - Bz_L) (Bz_R - Bz))))));
    Reconstruction.reconstruction_phi := (phi + ((1 / 2 : R) * ((Rmax 0 (Rmin (phi - phi_L) (phi_R - phi))) + (Rmin 0
      (Rmax (phi - phi_L) (phi_R - phi))))));
    Reconstruction.reconstruction_psi := (psi + ((1 / 2 : R) * ((Rmax 0 (Rmin (psi - psi_L) (psi_R - psi))) + (Rmin 0
      (Rmax (psi - psi_L) (psi_R - psi))))))
  |}.

Definition leftReconstruction (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction3D.t :=
  {|
    Reconstruction3D.xReconstruction := xLeftReconstructionExprs CL C CR UL U UR P;
    Reconstruction3D.yReconstruction := yLeftReconstructionExprs CL C CR UL U UR P;
    Reconstruction3D.zReconstruction := zLeftReconstructionExprs CL C CR UL U UR P;
  |}.

Definition rightReconstruction (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) : Reconstruction3D.t :=
  {|
    Reconstruction3D.xReconstruction := xRightReconstructionExprs CL C CR UL U UR P;
    Reconstruction3D.yReconstruction := yRightReconstructionExprs CL C CR UL U UR P;
    Reconstruction3D.zReconstruction := zRightReconstructionExprs CL C CR UL U UR P;
  |}.

Theorem xLeftReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_By)) = U.(State.By) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_phi)) = U.(State.phi) /\
    ((xLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_psi)) = U.(State.psi).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem yLeftReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) /\
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) /\
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez) /\
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) /\
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_By)) = U.(State.By) /\
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) /\
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_phi)) = U.(State.phi) /\
    ((yLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_psi)) = U.(State.psi).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem zLeftReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) /\
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) /\
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez) /\
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) /\
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_By)) = U.(State.By) /\
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) /\
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_phi)) = U.(State.phi) /\
    ((zLeftReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_psi)) = U.(State.psi).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem xRightReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_By)) = U.(State.By) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_phi)) = U.(State.phi) /\
    ((xRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_psi)) = U.(State.psi).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem yRightReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) /\
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) /\
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez) /\
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) /\
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_By)) = U.(State.By) /\
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) /\
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_phi)) = U.(State.phi) /\
    ((yRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_psi)) = U.(State.psi).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem zRightReconstructionConsistent (C : Coordinates.t) (U : State.t) (P : Parameters.t) :
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) /\
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) /\
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez) /\
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) /\
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_By)) = U.(State.By) /\
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) /\
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_phi)) = U.(State.phi) /\
    ((zRightReconstructionExprs C C C U U U P).(Reconstruction.reconstruction_psi)) = U.(State.psi).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem xLeftReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.Ex := U.(State.Ex) - D;
        State.Ey := U.(State.Ey) - D;
        State.Ez := U.(State.Ez) - D;
        State.Bx := U.(State.Bx) - D;
        State.By := U.(State.By) - D;
        State.Bz := U.(State.Bz) - D;
        State.phi := U.(State.phi) - D;
        State.psi := U.(State.psi) - D;
      |} in
    let UR : State.t :=
      {|
        State.Ex := U.(State.Ex) + D;
        State.Ey := U.(State.Ey) + D;
        State.Ez := U.(State.Ez) + D;
        State.Bx := U.(State.Bx) + D;
        State.By := U.(State.By) + D;
        State.Bz := U.(State.Bz) + D;
        State.phi := U.(State.phi) + D;
        State.psi := U.(State.psi) + D;
      |} in
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_By)) = U.(State.By) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_phi)) = U.(State.phi) - ((1 / 2) * D) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_psi)) = U.(State.psi) - ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem yLeftReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.Ex := U.(State.Ex) - D;
        State.Ey := U.(State.Ey) - D;
        State.Ez := U.(State.Ez) - D;
        State.Bx := U.(State.Bx) - D;
        State.By := U.(State.By) - D;
        State.Bz := U.(State.Bz) - D;
        State.phi := U.(State.phi) - D;
        State.psi := U.(State.psi) - D;
      |} in
    let UR : State.t :=
      {|
        State.Ex := U.(State.Ex) + D;
        State.Ey := U.(State.Ey) + D;
        State.Ez := U.(State.Ez) + D;
        State.Bx := U.(State.Bx) + D;
        State.By := U.(State.By) + D;
        State.Bz := U.(State.Bz) + D;
        State.phi := U.(State.phi) + D;
        State.psi := U.(State.psi) + D;
      |} in
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) - ((1 / 2) * D) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) - ((1 / 2) * D) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez) - ((1 / 2) * D) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) - ((1 / 2) * D) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_By)) = U.(State.By) - ((1 / 2) * D) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) - ((1 / 2) * D) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_phi)) = U.(State.phi) - ((1 / 2) * D) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_psi)) = U.(State.psi) - ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem zLeftReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.Ex := U.(State.Ex) - D;
        State.Ey := U.(State.Ey) - D;
        State.Ez := U.(State.Ez) - D;
        State.Bx := U.(State.Bx) - D;
        State.By := U.(State.By) - D;
        State.Bz := U.(State.Bz) - D;
        State.phi := U.(State.phi) - D;
        State.psi := U.(State.psi) - D;
      |} in
    let UR : State.t :=
      {|
        State.Ex := U.(State.Ex) + D;
        State.Ey := U.(State.Ey) + D;
        State.Ez := U.(State.Ez) + D;
        State.Bx := U.(State.Bx) + D;
        State.By := U.(State.By) + D;
        State.Bz := U.(State.Bz) + D;
        State.phi := U.(State.phi) + D;
        State.psi := U.(State.psi) + D;
      |} in
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) - ((1 / 2) * D) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) - ((1 / 2) * D) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez) - ((1 / 2) * D) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) - ((1 / 2) * D) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_By)) = U.(State.By) - ((1 / 2) * D) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) - ((1 / 2) * D) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_phi)) = U.(State.phi) - ((1 / 2) * D) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_psi)) = U.(State.psi) - ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem xRightReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.Ex := U.(State.Ex) - D;
        State.Ey := U.(State.Ey) - D;
        State.Ez := U.(State.Ez) - D;
        State.Bx := U.(State.Bx) - D;
        State.By := U.(State.By) - D;
        State.Bz := U.(State.Bz) - D;
        State.phi := U.(State.phi) - D;
        State.psi := U.(State.psi) - D;
      |} in
    let UR : State.t :=
      {|
        State.Ex := U.(State.Ex) + D;
        State.Ey := U.(State.Ey) + D;
        State.Ez := U.(State.Ez) + D;
        State.Bx := U.(State.Bx) + D;
        State.By := U.(State.By) + D;
        State.Bz := U.(State.Bz) + D;
        State.phi := U.(State.phi) + D;
        State.psi := U.(State.psi) + D;
      |} in
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_By)) = U.(State.By) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_phi)) = U.(State.phi) + ((1 / 2) * D) /\
    ((xRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_psi)) = U.(State.psi) + ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem yRightReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.Ex := U.(State.Ex) - D;
        State.Ey := U.(State.Ey) - D;
        State.Ez := U.(State.Ez) - D;
        State.Bx := U.(State.Bx) - D;
        State.By := U.(State.By) - D;
        State.Bz := U.(State.Bz) - D;
        State.phi := U.(State.phi) - D;
        State.psi := U.(State.psi) - D;
      |} in
    let UR : State.t :=
      {|
        State.Ex := U.(State.Ex) + D;
        State.Ey := U.(State.Ey) + D;
        State.Ez := U.(State.Ez) + D;
        State.Bx := U.(State.Bx) + D;
        State.By := U.(State.By) + D;
        State.Bz := U.(State.Bz) + D;
        State.phi := U.(State.phi) + D;
        State.psi := U.(State.psi) + D;
      |} in
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) + ((1 / 2) * D) /\
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) + ((1 / 2) * D) /\
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez) + ((1 / 2) * D) /\
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) + ((1 / 2) * D) /\
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_By)) = U.(State.By) + ((1 / 2) * D) /\
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) + ((1 / 2) * D) /\
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_phi)) = U.(State.phi) + ((1 / 2) * D) /\
    ((yRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_psi)) = U.(State.psi) + ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem zRightReconstructionLinearityPreservation (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (U : State.t) (P : Parameters.t) (D : R) :
    let UL : State.t :=
      {|
        State.Ex := U.(State.Ex) - D;
        State.Ey := U.(State.Ey) - D;
        State.Ez := U.(State.Ez) - D;
        State.Bx := U.(State.Bx) - D;
        State.By := U.(State.By) - D;
        State.Bz := U.(State.Bz) - D;
        State.phi := U.(State.phi) - D;
        State.psi := U.(State.psi) - D;
      |} in
    let UR : State.t :=
      {|
        State.Ex := U.(State.Ex) + D;
        State.Ey := U.(State.Ey) + D;
        State.Ez := U.(State.Ez) + D;
        State.Bx := U.(State.Bx) + D;
        State.By := U.(State.By) + D;
        State.Bz := U.(State.Bz) + D;
        State.phi := U.(State.phi) + D;
        State.psi := U.(State.psi) + D;
      |} in
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ex)) = U.(State.Ex) + ((1 / 2) * D) /\
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ey)) = U.(State.Ey) + ((1 / 2) * D) /\
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ez)) = U.(State.Ez) + ((1 / 2) * D) /\
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bx)) = U.(State.Bx) + ((1 / 2) * D) /\
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_By)) = U.(State.By) + ((1 / 2) * D) /\
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bz)) = U.(State.Bz) + ((1 / 2) * D) /\
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_phi)) = U.(State.phi) + ((1 / 2) * D) /\
    ((zRightReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_psi)) = U.(State.psi) + ((1 / 2) * D).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem xReconstructionSymmetric (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) :
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ex)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Ex)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ey)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Ey)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ez)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Ez)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bx)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Bx)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_By)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_By)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bz)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Bz)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_phi)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_phi)) /\
    ((xLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_psi)) = ((xRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_psi)).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem yReconstructionSymmetric (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) :
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ex)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Ex)) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ey)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Ey)) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ez)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Ez)) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bx)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Bx)) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_By)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_By)) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bz)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Bz)) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_phi)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_phi)) /\
    ((yLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_psi)) = ((yRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_psi)).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

Theorem zReconstructionSymmetric (CL : Coordinates.t) (C : Coordinates.t) (CR : Coordinates.t)
    (UL : State.t) (U : State.t) (UR : State.t) (P : Parameters.t) :
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ex)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Ex)) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ey)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Ey)) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Ez)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Ez)) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bx)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Bx)) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_By)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_By)) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_Bz)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_Bz)) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_phi)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_phi)) /\
    ((zLeftReconstructionExprs CL C CR UL U UR P).(Reconstruction.reconstruction_psi)) = ((zRightReconstructionExprs CR C CL UR U UL P).(Reconstruction.reconstruction_psi)).
Proof. intros. repeat match goal with |- _  /\ _ => split end; [ 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] | 
  simpl in *; 
  unfold Rabs, Rmax, Rmin in *; unfold Rabs, Rmax, Rmin;
  repeat match goal with 
    | |- context[Rcase_abs ?x] => destruct (Rcase_abs x)
    | |- context[Rle_dec ?x ?y] => destruct (Rle_dec x y)
  end;
  repeat match goal with
    | H : context[- - ?x] |- _ => rewrite Ropp_involutive in H
  end;
  repeat match goal with
    | H : ~ (?x <= ?y) |- _ => apply Rnot_le_lt in H
  end; 
  repeat match goal with
    | H : context[Rle_dec ?x ?y] |- _ => destruct (Rle_dec x y)
  end; solve [ assumption | field | lra | nra ] ].
Qed.

End hyperbolic_maxwell_3d_minmod.

Module hyperbolic_maxwell_3d_ssp_rk3.

Import hyperbolic_maxwell_3d.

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

Module Stages3D.
    Record t := mk {
        xStageFamily : StageFamily.t;
  yStageFamily : StageFamily.t;
  zStageFamily : StageFamily.t;
  sourceStageFamily : StageFamily.t;
    }.
End Stages3D.

Definition xStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let y0 := C0.(Coordinates.y) in
  let y1 := C1.(Coordinates.y) in
  let y2 := C2.(Coordinates.y) in
  let z0 := C0.(Coordinates.z) in
  let z1 := C1.(Coordinates.z) in
  let z2 := C2.(Coordinates.z) in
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
  let z0 := C0.(Coordinates.z) in
  let z1 := C1.(Coordinates.z) in
  let z2 := C2.(Coordinates.z) in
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

Definition zStageFamilyExprs (C0 : Coordinates.t) (C1 : Coordinates.t) (C2 : Coordinates.t)
    (U0 : State.t) (U1 : State.t) (U2 : State.t) (U0_RHS : State.t) (U1_RHS : State.t) (U2_RHS : State.t)
    (P : Parameters.t) (dt : R) : StageFamily.t :=  let x0 := C0.(Coordinates.x) in
  let x1 := C1.(Coordinates.x) in
  let x2 := C2.(Coordinates.x) in
  let y0 := C0.(Coordinates.y) in
  let y1 := C1.(Coordinates.y) in
  let y2 := C2.(Coordinates.y) in
  let z0 := C0.(Coordinates.z) in
  let z1 := C1.(Coordinates.z) in
  let z2 := C2.(Coordinates.z) in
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
  let z0 := C0.(Coordinates.z) in
  let z1 := C1.(Coordinates.z) in
  let z2 := C2.(Coordinates.z) in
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
    (P : Parameters.t) (dt : R) : Stages3D.t :=
  {|
    Stages3D.xStageFamily := xStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages3D.yStageFamily := yStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages3D.zStageFamily := zStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
    Stages3D.sourceStageFamily := sourceStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt;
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

Theorem zStageConsistency (C : Coordinates.t) (U : State.t) (U_RHS : State.t) (P : Parameters.t) :
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_By)) = U.(State.By) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_By)) = U.(State.By) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_By)) = U.(State.By) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_phi)) = U.(State.phi) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_phi)) = U.(State.phi) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_phi)) = U.(State.phi) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage1).(Stage.stage_psi)) = U.(State.psi) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage2).(Stage.stage_psi)) = U.(State.psi) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).(StageFamily.stage3).(Stage.stage_psi)) = U.(State.psi).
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

Theorem zStageEquilibriumPreservation (C : Coordinates.t) (U : State.t) (P : Parameters.t) (dt : R) :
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
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ex)) = U.(State.Ex) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ey)) = U.(State.Ey) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Ez)) = U.(State.Ez) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Bx)) = U.(State.Bx) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_By)) = U.(State.By) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_By)) = U.(State.By) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_By)) = U.(State.By) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_Bz)) = U.(State.Bz) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_phi)) = U.(State.phi) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_phi)) = U.(State.phi) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_phi)) = U.(State.phi) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage1).(Stage.stage_psi)) = U.(State.psi) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage2).(Stage.stage_psi)) = U.(State.psi) /\
    ((zStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).(StageFamily.stage3).(Stage.stage_psi)) = U.(State.psi).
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

End hyperbolic_maxwell_3d_ssp_rk3.