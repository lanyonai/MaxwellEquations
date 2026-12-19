/- This proof artifact has been transpiled from the output of Lanyon's internal symbolic theorem-prover, 
which implements the axioms of IEEE-754 floating-point arithmetic as detailed in https://arxiv.org/abs/2503.13877. -/

import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Algebra.Order.Group.Unbundled.Abs
import Mathlib.Algebra.Order.Monoid.Unbundled.MinMax
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.SpecialFunctions.Pow.Real

set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option linter.unreachableTactic false
set_option linter.unnecessarySeqFocus false
set_option linter.unusedSimpArgs false
set_option maxHeartbeats 1000000

namespace hyperbolic_maxwell_2d

structure Coordinates where
  x : Real
  y : Real

structure State where
  Ex : Real
  Ey : Real
  Ez : Real
  Bx : Real
  By : Real
  Bz : Real
  phi : Real
  psi : Real

structure Parameters where
  c : Real
  chi : Real
  gamma : Real

structure Flux where
  flux_Ex : Real
  flux_Ey : Real
  flux_Ez : Real
  flux_Bx : Real
  flux_By : Real
  flux_Bz : Real
  flux_phi : Real
  flux_psi : Real

structure Fluxes2D where
  xFlux : Flux
  yFlux : Flux

noncomputable def xFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi
  let expr1 := (c * c)
  let expr2 := (expr1 * (chi * phi))
  let expr3 := (expr1 * Bz)
  let expr4 := (gamma * psi)
  {
    flux_Ex := expr2
    flux_Ey := expr3
    flux_Ez := (-((expr1 * By)))
    flux_Bx := expr4
    flux_By := (-(Ez))
    flux_Bz := Ey
    flux_phi := (chi * Ex)
    flux_psi := (expr1 * (gamma * Bx))
  }

noncomputable def yFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi
  let expr1 := (c * c)
  let expr2 := (expr1 * (chi * phi))
  let expr3 := (expr1 * Bz)
  let expr4 := (gamma * psi)
  {
    flux_Ex := (-(expr3))
    flux_Ey := expr2
    flux_Ez := (expr1 * Bx)
    flux_Bx := Ez
    flux_By := expr4
    flux_Bz := (-(Ex))
    flux_phi := (chi * Ey)
    flux_psi := (expr1 * (gamma * By))
  }

noncomputable def fluxes (C : Coordinates) (P : Parameters) (U : State) : Fluxes2D :=
  {
    xFlux := xFluxExprs C P U
    yFlux := yFluxExprs C P U
  }

structure WaveSpeed where
  mu1 : Real
  mu2 : Real
  mu3 : Real
  mu4 : Real
  mu5 : Real
  mu6 : Real
  mu7 : Real
  mu8 : Real

structure WaveSpeedEstimate2D where
  xWaveSpeed : WaveSpeed
  yWaveSpeed : WaveSpeed

noncomputable def xWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi
  let expr1 := (c * gamma)
  let expr2 := (-(expr1))
  let expr3 := (c * chi)
  let expr4 := (-(expr3))
  let expr5 := (-(c))
  {
    mu1 := expr2
    mu2 := expr1
    mu3 := expr4
    mu4 := expr3
    mu5 := expr5
    mu6 := expr5
    mu7 := c
    mu8 := c
  }

noncomputable def yWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi
  let expr1 := (c * gamma)
  let expr2 := (-(expr1))
  let expr3 := (c * chi)
  let expr4 := (-(expr3))
  let expr5 := (-(c))
  {
    mu1 := expr2
    mu2 := expr1
    mu3 := expr4
    mu4 := expr3
    mu5 := expr5
    mu6 := expr5
    mu7 := c
    mu8 := c
  }

noncomputable def wavespeeds (C : Coordinates) (P : Parameters) (U : State) : WaveSpeedEstimate2D :=
  {
    xWaveSpeed := xWaveSpeedExprs C P U
    yWaveSpeed := yWaveSpeedExprs C P U
  }

structure StateGradient where
  d_Ex : Real
  d_Ey : Real
  d_Ez : Real
  d_Bx : Real
  d_By : Real
  d_Bz : Real
  d_phi : Real
  d_psi : Real

structure FluxJacobian where
  flux_Ex : StateGradient
  flux_Ey : StateGradient
  flux_Ez : StateGradient
  flux_Bx : StateGradient
  flux_By : StateGradient
  flux_Bz : StateGradient
  flux_phi : StateGradient
  flux_psi : StateGradient

structure FluxJacobians2D where
  xFluxJacobian : FluxJacobian
  yFluxJacobian : FluxJacobian

noncomputable def xFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi
  let expr1 := (c * c)
  let expr2 := (-(0))
  {
    flux_Ex :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := (expr1 * chi)
        d_psi := 0
      }
    flux_Ey :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
        d_Bx := 0
        d_By := 0
        d_Bz := expr1
        d_phi := 0
        d_psi := 0
      }
    flux_Ez :=
      {
        d_Ex := expr2
        d_Ey := expr2
        d_Ez := expr2
        d_Bx := expr2
        d_By := (-(expr1))
        d_Bz := expr2
        d_phi := expr2
        d_psi := expr2
      }
    flux_Bx :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := gamma
      }
    flux_By :=
      {
        d_Ex := expr2
        d_Ey := expr2
        d_Ez := (-(1))
        d_Bx := expr2
        d_By := expr2
        d_Bz := expr2
        d_phi := expr2
        d_psi := expr2
      }
    flux_Bz :=
      {
        d_Ex := 0
        d_Ey := 1
        d_Ez := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
      }
    flux_phi :=
      {
        d_Ex := chi
        d_Ey := 0
        d_Ez := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
      }
    flux_psi :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
        d_Bx := (expr1 * gamma)
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
      }
  }

noncomputable def yFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi
  let expr1 := (-(0))
  let expr2 := (c * c)
  {
    flux_Ex :=
      {
        d_Ex := expr1
        d_Ey := expr1
        d_Ez := expr1
        d_Bx := expr1
        d_By := expr1
        d_Bz := (-(expr2))
        d_phi := expr1
        d_psi := expr1
      }
    flux_Ey :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := (expr2 * chi)
        d_psi := 0
      }
    flux_Ez :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
        d_Bx := expr2
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
      }
    flux_Bx :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 1
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
      }
    flux_By :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := gamma
      }
    flux_Bz :=
      {
        d_Ex := (-(1))
        d_Ey := expr1
        d_Ez := expr1
        d_Bx := expr1
        d_By := expr1
        d_Bz := expr1
        d_phi := expr1
        d_psi := expr1
      }
    flux_phi :=
      {
        d_Ex := 0
        d_Ey := chi
        d_Ez := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
      }
    flux_psi :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
        d_Bx := 0
        d_By := (expr2 * gamma)
        d_Bz := 0
        d_phi := 0
        d_psi := 0
      }
  }

noncomputable def fluxJacobians (C : Coordinates) (P : Parameters) (U : State) : FluxJacobians2D :=
  {
    xFluxJacobian := xFluxJacobianExprs C P U
    yFluxJacobian := yFluxJacobianExprs C P U
  }

structure FluxJacobianEigen where
  lambda1 : Real
  lambda2 : Real
  lambda3 : Real
  lambda4 : Real
  lambda5 : Real
  lambda6 : Real
  lambda7 : Real
  lambda8 : Real

structure FluxJacobianEigendecomposition2D where
  xFluxJacobianEigen : FluxJacobianEigen
  yFluxJacobianEigen : FluxJacobianEigen

noncomputable def xFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi
  let expr1 := (c * gamma)
  let expr2 := (-(expr1))
  let expr3 := (c * chi)
  let expr4 := (-(expr3))
  let expr5 := (-(c))
  {
    lambda1 := expr2
    lambda2 := expr1
    lambda3 := expr4
    lambda4 := expr3
    lambda5 := expr5
    lambda6 := expr5
    lambda7 := c
    lambda8 := c
  }

noncomputable def yFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi
  let expr1 := (c * gamma)
  let expr2 := (-(expr1))
  let expr3 := (c * chi)
  let expr4 := (-(expr3))
  let expr5 := (-(c))
  {
    lambda1 := expr2
    lambda2 := expr1
    lambda3 := expr4
    lambda4 := expr3
    lambda5 := expr5
    lambda6 := expr5
    lambda7 := c
    lambda8 := c
  }

noncomputable def fluxJacobianEigenvalues (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigendecomposition2D :=
  {
    xFluxJacobianEigen := xFluxJacobianEigenExprs C P U
    yFluxJacobianEigen := yFluxJacobianEigenExprs C P U
  }

theorem xHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (xFluxJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (xFluxJacobianEigenExprs C P U).lambda2) ∧
    (∃ r3 : Real, r3 = (xFluxJacobianEigenExprs C P U).lambda3) ∧
    (∃ r4 : Real, r4 = (xFluxJacobianEigenExprs C P U).lambda4) ∧
    (∃ r5 : Real, r5 = (xFluxJacobianEigenExprs C P U).lambda5) ∧
    (∃ r6 : Real, r6 = (xFluxJacobianEigenExprs C P U).lambda6) ∧
    (∃ r7 : Real, r7 = (xFluxJacobianEigenExprs C P U).lambda7) ∧
    (∃ r8 : Real, r8 = (xFluxJacobianEigenExprs C P U).lambda8) := by
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda1, rfl⟩
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda2, rfl⟩
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda3, rfl⟩
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda4, rfl⟩
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda5, rfl⟩
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda6, rfl⟩
  constructor
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda7, rfl⟩
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda8, rfl⟩

theorem yHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (yFluxJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (yFluxJacobianEigenExprs C P U).lambda2) ∧
    (∃ r3 : Real, r3 = (yFluxJacobianEigenExprs C P U).lambda3) ∧
    (∃ r4 : Real, r4 = (yFluxJacobianEigenExprs C P U).lambda4) ∧
    (∃ r5 : Real, r5 = (yFluxJacobianEigenExprs C P U).lambda5) ∧
    (∃ r6 : Real, r6 = (yFluxJacobianEigenExprs C P U).lambda6) ∧
    (∃ r7 : Real, r7 = (yFluxJacobianEigenExprs C P U).lambda7) ∧
    (∃ r8 : Real, r8 = (yFluxJacobianEigenExprs C P U).lambda8) := by
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda1, rfl⟩
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda2, rfl⟩
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda3, rfl⟩
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda4, rfl⟩
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda5, rfl⟩
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda6, rfl⟩
  constructor
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda7, rfl⟩
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda8, rfl⟩

theorem xWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (xWaveSpeedExprs C P U).mu1) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (xWaveSpeedExprs C P U).mu2) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (xWaveSpeedExprs C P U).mu3) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda3)) ∧
    ((abs (xWaveSpeedExprs C P U).mu4) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda4)) ∧
    ((abs (xWaveSpeedExprs C P U).mu5) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda5)) ∧
    ((abs (xWaveSpeedExprs C P U).mu6) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda6)) ∧
    ((abs (xWaveSpeedExprs C P U).mu7) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda7)) ∧
    ((abs (xWaveSpeedExprs C P U).mu8) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda8)) := by
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs] <;> ring_nf

theorem yWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (yWaveSpeedExprs C P U).mu1) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (yWaveSpeedExprs C P U).mu2) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (yWaveSpeedExprs C P U).mu3) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda3)) ∧
    ((abs (yWaveSpeedExprs C P U).mu4) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda4)) ∧
    ((abs (yWaveSpeedExprs C P U).mu5) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda5)) ∧
    ((abs (yWaveSpeedExprs C P U).mu6) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda6)) ∧
    ((abs (yWaveSpeedExprs C P U).mu7) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda7)) ∧
    ((abs (yWaveSpeedExprs C P U).mu8) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda8)) := by
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs] <;> ring_nf

structure SpatialGradient where
  Ex_x : Real
  Ey_x : Real
  Ez_x : Real
  Bx_x : Real
  By_x : Real
  Bz_x : Real
  phi_x : Real
  psi_x : Real
  Ex_y : Real
  Ey_y : Real
  Ez_y : Real
  Bx_y : Real
  By_y : Real
  Bz_y : Real
  phi_y : Real
  psi_y : Real

structure DiffusiveFlux where
  diffusive_flux_Ex : Real
  diffusive_flux_Ey : Real
  diffusive_flux_Ez : Real
  diffusive_flux_Bx : Real
  diffusive_flux_By : Real
  diffusive_flux_Bz : Real
  diffusive_flux_phi : Real
  diffusive_flux_psi : Real

structure DiffusiveFluxes2D where
  xDiffusiveFlux : DiffusiveFlux
  yDiffusiveFlux : DiffusiveFlux

noncomputable def xDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi
  let Ex_x := DU.Ex_x
  let Ey_x := DU.Ey_x
  let Ez_x := DU.Ez_x
  let Bx_x := DU.Bx_x
  let By_x := DU.By_x
  let Bz_x := DU.Bz_x
  let phi_x := DU.phi_x
  let psi_x := DU.psi_x
  let Ex_y := DU.Ex_y
  let Ey_y := DU.Ey_y
  let Ez_y := DU.Ez_y
  let Bx_y := DU.Bx_y
  let By_y := DU.By_y
  let Bz_y := DU.Bz_y
  let phi_y := DU.phi_y
  let psi_y := DU.psi_y

  {
    diffusive_flux_Ex := 0
    diffusive_flux_Ey := 0
    diffusive_flux_Ez := 0
    diffusive_flux_Bx := 0
    diffusive_flux_By := 0
    diffusive_flux_Bz := 0
    diffusive_flux_phi := 0
    diffusive_flux_psi := 0
  }

noncomputable def yDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi
  let Ex_x := DU.Ex_x
  let Ey_x := DU.Ey_x
  let Ez_x := DU.Ez_x
  let Bx_x := DU.Bx_x
  let By_x := DU.By_x
  let Bz_x := DU.Bz_x
  let phi_x := DU.phi_x
  let psi_x := DU.psi_x
  let Ex_y := DU.Ex_y
  let Ey_y := DU.Ey_y
  let Ez_y := DU.Ez_y
  let Bx_y := DU.Bx_y
  let By_y := DU.By_y
  let Bz_y := DU.Bz_y
  let phi_y := DU.phi_y
  let psi_y := DU.psi_y

  {
    diffusive_flux_Ex := 0
    diffusive_flux_Ey := 0
    diffusive_flux_Ez := 0
    diffusive_flux_Bx := 0
    diffusive_flux_By := 0
    diffusive_flux_Bz := 0
    diffusive_flux_phi := 0
    diffusive_flux_psi := 0
  }

noncomputable def diffusiveFluxes (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFluxes2D :=
  {
    xDiffusiveFlux := xDiffusiveFluxExprs C P U DU
    yDiffusiveFlux := yDiffusiveFluxExprs C P U DU
  }

theorem xDiffusiveFluxConsistency (C : Coordinates) (U : State) (P : Parameters) :
    let DU : SpatialGradient :=
      {
        Ex_x := 0
        Ey_x := 0
        Ez_x := 0
        Bx_x := 0
        By_x := 0
        Bz_x := 0
        phi_x := 0
        psi_x := 0
        Ex_y := 0
        Ey_y := 0
        Ez_y := 0
        Bx_y := 0
        By_y := 0
        Bz_y := 0
        phi_y := 0
        psi_y := 0
      }
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Ex) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Ey) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Ez) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Bx) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_By) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Bz) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_phi) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_psi) = 0 := by
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [xDiffusiveFluxExprs] <;> ring_nf
  . simp only [xDiffusiveFluxExprs] <;> ring_nf

theorem yDiffusiveFluxConsistency (C : Coordinates) (U : State) (P : Parameters) :
    let DU : SpatialGradient :=
      {
        Ex_x := 0
        Ey_x := 0
        Ez_x := 0
        Bx_x := 0
        By_x := 0
        Bz_x := 0
        phi_x := 0
        psi_x := 0
        Ex_y := 0
        Ey_y := 0
        Ez_y := 0
        Bx_y := 0
        By_y := 0
        Bz_y := 0
        phi_y := 0
        psi_y := 0
      }
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Ex) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Ey) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Ez) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Bx) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_By) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Bz) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_phi) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_psi) = 0 := by
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  constructor
  . simp only [yDiffusiveFluxExprs] <;> ring_nf
  . simp only [yDiffusiveFluxExprs] <;> ring_nf

structure Source where
  source_Ex : Real
  source_Ey : Real
  source_Ez : Real
  source_Bx : Real
  source_By : Real
  source_Bz : Real
  source_phi : Real
  source_psi : Real

noncomputable def SourceExprs (C : Coordinates) (P : Parameters) (U : State) : Source :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi

  {
    source_Ex := 0
    source_Ey := 0
    source_Ez := 0
    source_Bx := 0
    source_By := 0
    source_Bz := 0
    source_phi := 0
    source_psi := 0
  }

structure SourceSpeed where
  mu1 : Real
  mu2 : Real
  mu3 : Real
  mu4 : Real
  mu5 : Real
  mu6 : Real
  mu7 : Real
  mu8 : Real

noncomputable def SourceSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : SourceSpeed :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi

  {
    mu1 := 0
    mu2 := 0
    mu3 := 0
    mu4 := 0
    mu5 := 0
    mu6 := 0
    mu7 := 0
    mu8 := 0
  }

structure SourceJacobian where
  source_Ex : StateGradient
  source_Ey : StateGradient
  source_Ez : StateGradient
  source_Bx : StateGradient
  source_By : StateGradient
  source_Bz : StateGradient
  source_phi : StateGradient
  source_psi : StateGradient

noncomputable def SourceJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : SourceJacobian :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi

  {
    source_Ex :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
      }
    source_Ey :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
      }
    source_Ez :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
      }
    source_Bx :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
      }
    source_By :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
      }
    source_Bz :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
      }
    source_phi :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
      }
    source_psi :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
        d_phi := 0
        d_psi := 0
      }
  }

structure SourceJacobianEigen where
  lambda1 : Real
  lambda2 : Real
  lambda3 : Real
  lambda4 : Real
  lambda5 : Real
  lambda6 : Real
  lambda7 : Real
  lambda8 : Real

noncomputable def SourceJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : SourceJacobianEigen :=
  let x := C.x
  let y := C.y
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let phi := U.phi
  let psi := U.psi

  {
    lambda1 := 0
    lambda2 := 0
    lambda3 := 0
    lambda4 := 0
    lambda5 := 0
    lambda6 := 0
    lambda7 := 0
    lambda8 := 0
  }

theorem SourceHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (SourceJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (SourceJacobianEigenExprs C P U).lambda2) ∧
    (∃ r3 : Real, r3 = (SourceJacobianEigenExprs C P U).lambda3) ∧
    (∃ r4 : Real, r4 = (SourceJacobianEigenExprs C P U).lambda4) ∧
    (∃ r5 : Real, r5 = (SourceJacobianEigenExprs C P U).lambda5) ∧
    (∃ r6 : Real, r6 = (SourceJacobianEigenExprs C P U).lambda6) ∧
    (∃ r7 : Real, r7 = (SourceJacobianEigenExprs C P U).lambda7) ∧
    (∃ r8 : Real, r8 = (SourceJacobianEigenExprs C P U).lambda8) := by
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda1, rfl⟩
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda2, rfl⟩
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda3, rfl⟩
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda4, rfl⟩
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda5, rfl⟩
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda6, rfl⟩
  constructor
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda7, rfl⟩
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda8, rfl⟩

theorem SourceStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (SourceSpeedExprs C P U).mu1) ≥ (abs (SourceJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (SourceSpeedExprs C P U).mu2) ≥ (abs (SourceJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (SourceSpeedExprs C P U).mu3) ≥ (abs (SourceJacobianEigenExprs C P U).lambda3)) ∧
    ((abs (SourceSpeedExprs C P U).mu4) ≥ (abs (SourceJacobianEigenExprs C P U).lambda4)) ∧
    ((abs (SourceSpeedExprs C P U).mu5) ≥ (abs (SourceJacobianEigenExprs C P U).lambda5)) ∧
    ((abs (SourceSpeedExprs C P U).mu6) ≥ (abs (SourceJacobianEigenExprs C P U).lambda6)) ∧
    ((abs (SourceSpeedExprs C P U).mu7) ≥ (abs (SourceJacobianEigenExprs C P U).lambda7)) ∧
    ((abs (SourceSpeedExprs C P U).mu8) ≥ (abs (SourceJacobianEigenExprs C P U).lambda8)) := by
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  constructor
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf
  . simp [SourceSpeedExprs, SourceJacobianEigenExprs] <;> ring_nf

end hyperbolic_maxwell_2d

namespace hyperbolic_maxwell_2d_hll

open hyperbolic_maxwell_2d

structure Wave where
  wave_Ex : Real
  wave_Ey : Real
  wave_Ez : Real
  wave_Bx : Real
  wave_By : Real
  wave_Bz : Real
  wave_phi : Real
  wave_psi : Real

structure WaveFamily where
  wave1 : Wave
  wave2 : Wave

structure Waves2D where
  xWaveFamily : WaveFamily
  yWaveFamily : WaveFamily

noncomputable def xWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez_R := UR.Ez
  let Bx_L := UL.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz_R := UR.Bz
  let phi_L := UL.phi
  let phi_R := UR.phi
  let psi_L := UL.psi
  let psi_R := UR.psi
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let expr1 := (Ex_R - Ex_L)
  let expr2 := ((1 / 2 : Real) * expr1)
  let expr3 := (abs c)
  let expr4 := (-(expr3))
  let expr5 := (expr4 + expr3)
  let expr6 := ((1 / 2 : Real) * (expr5 * expr1))
  let expr7 := (c * c)
  let expr8 := ((expr7 * (chi * phi_R)) - (expr7 * (chi * phi_L)))
  let expr9 := (expr3 - expr4)
  let expr10 := ((expr6 - expr8) / expr9)
  let expr11 := (Ey_R - Ey_L)
  let expr12 := ((1 / 2 : Real) * expr11)
  let expr13 := ((1 / 2 : Real) * (expr5 * expr11))
  let expr14 := (expr7 * Bz_R)
  let expr15 := (expr7 * Bz_L)
  let expr16 := ((expr13 - (expr14 - expr15)) / expr9)
  let expr17 := (Ez_R - Ez_L)
  let expr18 := ((1 / 2 : Real) * expr17)
  let expr19 := ((1 / 2 : Real) * (expr5 * expr17))
  let expr20 := ((expr19 - ((-((expr7 * By_R))) - (-((expr7 * By_L))))) / expr9)
  let expr21 := (Bx_R - Bx_L)
  let expr22 := ((1 / 2 : Real) * expr21)
  let expr23 := ((1 / 2 : Real) * (expr5 * expr21))
  let expr24 := ((gamma * psi_R) - (gamma * psi_L))
  let expr25 := ((expr23 - expr24) / expr9)
  let expr26 := (By_R - By_L)
  let expr27 := ((1 / 2 : Real) * expr26)
  let expr28 := ((1 / 2 : Real) * (expr5 * expr26))
  let expr29 := ((expr28 - ((-(Ez_R)) - (-(Ez_L)))) / expr9)
  let expr30 := (Bz_R - Bz_L)
  let expr31 := ((1 / 2 : Real) * expr30)
  let expr32 := ((1 / 2 : Real) * (expr5 * expr30))
  let expr33 := ((expr32 - expr11) / expr9)
  let expr34 := (phi_R - phi_L)
  let expr35 := ((1 / 2 : Real) * expr34)
  let expr36 := ((1 / 2 : Real) * (expr5 * expr34))
  let expr37 := ((expr36 - ((chi * Ex_R) - (chi * Ex_L))) / expr9)
  let expr38 := (psi_R - psi_L)
  let expr39 := ((1 / 2 : Real) * expr38)
  let expr40 := ((1 / 2 : Real) * (expr5 * expr38))
  let expr41 := ((expr40 - ((expr7 * (gamma * Bx_R)) - (expr7 * (gamma * Bx_L)))) / expr9)
  let expr42 := ((expr6 - ((-(expr14)) - (-(expr15)))) / expr9)
  let expr43 := ((expr13 - expr8) / expr9)
  let expr44 := ((expr19 - ((expr7 * Bx_R) - (expr7 * Bx_L))) / expr9)
  let expr45 := ((expr23 - expr17) / expr9)
  let expr46 := ((expr28 - expr24) / expr9)
  let expr47 := ((expr32 - ((-(Ex_R)) - (-(Ex_L)))) / expr9)
  let expr48 := ((expr36 - ((chi * Ey_R) - (chi * Ey_L))) / expr9)
  let expr49 := ((expr40 - ((expr7 * (gamma * By_R)) - (expr7 * (gamma * By_L)))) / expr9)
  {
    wave1 :=
      {
        wave_Ex := (expr2 + expr10)
        wave_Ey := (expr12 + expr16)
        wave_Ez := (expr18 + expr20)
        wave_Bx := (expr22 + expr25)
        wave_By := (expr27 + expr29)
        wave_Bz := (expr31 + expr33)
        wave_phi := (expr35 + expr37)
        wave_psi := (expr39 + expr41)
      }
    wave2 :=
      {
        wave_Ex := (expr2 - expr10)
        wave_Ey := (expr12 - expr16)
        wave_Ez := (expr18 - expr20)
        wave_Bx := (expr22 - expr25)
        wave_By := (expr27 - expr29)
        wave_Bz := (expr31 - expr33)
        wave_phi := (expr35 - expr37)
        wave_psi := (expr39 - expr41)
      }
  }

noncomputable def yWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez_R := UR.Ez
  let Bx_L := UL.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz_R := UR.Bz
  let phi_L := UL.phi
  let phi_R := UR.phi
  let psi_L := UL.psi
  let psi_R := UR.psi
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let expr1 := (Ex_R - Ex_L)
  let expr2 := ((1 / 2 : Real) * expr1)
  let expr3 := (abs c)
  let expr4 := (-(expr3))
  let expr5 := (expr4 + expr3)
  let expr6 := ((1 / 2 : Real) * (expr5 * expr1))
  let expr7 := (c * c)
  let expr8 := ((expr7 * (chi * phi_R)) - (expr7 * (chi * phi_L)))
  let expr9 := (expr3 - expr4)
  let expr10 := ((expr6 - expr8) / expr9)
  let expr11 := (Ey_R - Ey_L)
  let expr12 := ((1 / 2 : Real) * expr11)
  let expr13 := ((1 / 2 : Real) * (expr5 * expr11))
  let expr14 := (expr7 * Bz_R)
  let expr15 := (expr7 * Bz_L)
  let expr16 := ((expr13 - (expr14 - expr15)) / expr9)
  let expr17 := (Ez_R - Ez_L)
  let expr18 := ((1 / 2 : Real) * expr17)
  let expr19 := ((1 / 2 : Real) * (expr5 * expr17))
  let expr20 := ((expr19 - ((-((expr7 * By_R))) - (-((expr7 * By_L))))) / expr9)
  let expr21 := (Bx_R - Bx_L)
  let expr22 := ((1 / 2 : Real) * expr21)
  let expr23 := ((1 / 2 : Real) * (expr5 * expr21))
  let expr24 := ((gamma * psi_R) - (gamma * psi_L))
  let expr25 := ((expr23 - expr24) / expr9)
  let expr26 := (By_R - By_L)
  let expr27 := ((1 / 2 : Real) * expr26)
  let expr28 := ((1 / 2 : Real) * (expr5 * expr26))
  let expr29 := ((expr28 - ((-(Ez_R)) - (-(Ez_L)))) / expr9)
  let expr30 := (Bz_R - Bz_L)
  let expr31 := ((1 / 2 : Real) * expr30)
  let expr32 := ((1 / 2 : Real) * (expr5 * expr30))
  let expr33 := ((expr32 - expr11) / expr9)
  let expr34 := (phi_R - phi_L)
  let expr35 := ((1 / 2 : Real) * expr34)
  let expr36 := ((1 / 2 : Real) * (expr5 * expr34))
  let expr37 := ((expr36 - ((chi * Ex_R) - (chi * Ex_L))) / expr9)
  let expr38 := (psi_R - psi_L)
  let expr39 := ((1 / 2 : Real) * expr38)
  let expr40 := ((1 / 2 : Real) * (expr5 * expr38))
  let expr41 := ((expr40 - ((expr7 * (gamma * Bx_R)) - (expr7 * (gamma * Bx_L)))) / expr9)
  let expr42 := ((expr6 - ((-(expr14)) - (-(expr15)))) / expr9)
  let expr43 := ((expr13 - expr8) / expr9)
  let expr44 := ((expr19 - ((expr7 * Bx_R) - (expr7 * Bx_L))) / expr9)
  let expr45 := ((expr23 - expr17) / expr9)
  let expr46 := ((expr28 - expr24) / expr9)
  let expr47 := ((expr32 - ((-(Ex_R)) - (-(Ex_L)))) / expr9)
  let expr48 := ((expr36 - ((chi * Ey_R) - (chi * Ey_L))) / expr9)
  let expr49 := ((expr40 - ((expr7 * (gamma * By_R)) - (expr7 * (gamma * By_L)))) / expr9)
  {
    wave1 :=
      {
        wave_Ex := (expr2 + expr42)
        wave_Ey := (expr12 + expr43)
        wave_Ez := (expr18 + expr44)
        wave_Bx := (expr22 + expr45)
        wave_By := (expr27 + expr46)
        wave_Bz := (expr31 + expr47)
        wave_phi := (expr35 + expr48)
        wave_psi := (expr39 + expr49)
      }
    wave2 :=
      {
        wave_Ex := (expr2 - expr42)
        wave_Ey := (expr12 - expr43)
        wave_Ez := (expr18 - expr44)
        wave_Bx := (expr22 - expr45)
        wave_By := (expr27 - expr46)
        wave_Bz := (expr31 - expr47)
        wave_phi := (expr35 - expr48)
        wave_psi := (expr39 - expr49)
      }
  }

noncomputable def waves (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Waves2D :=
  {
    xWaveFamily := xWaveFamilyExprs CL CR UL UR P
    yWaveFamily := yWaveFamilyExprs CL CR UL UR P
  }

theorem xWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((xWaveFamilyExprs C C U U P).wave1.wave_Ex) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Ex) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_Ey) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Ey) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_Ez) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Ez) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_Bx) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Bx) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_By) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_By) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_Bz) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Bz) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_phi) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_phi) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_psi) = 0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_psi) = 0 := by
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp
  . simp [xWaveFamilyExprs] <;> ring_nf <;> field_simp

theorem yWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((yWaveFamilyExprs C C U U P).wave1.wave_Ex) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_Ex) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_Ey) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_Ey) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_Ez) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_Ez) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_Bx) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_Bx) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_By) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_By) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_Bz) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_Bz) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_phi) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_phi) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_psi) = 0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_psi) = 0 := by
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp
  . simp [yWaveFamilyExprs] <;> ring_nf <;> field_simp

structure StateJump where
  jump_Ex : Real
  jump_Ey : Real
  jump_Ez : Real
  jump_Bx : Real
  jump_By : Real
  jump_Bz : Real
  jump_phi : Real
  jump_psi : Real

structure StateJumps2D where
  xStateJump : StateJump
  yStateJump : StateJump

noncomputable def xStateJumpExprs (UL : State) (UR : State) : StateJump :=
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez_R := UR.Ez
  let Bx_L := UL.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz_R := UR.Bz
  let phi_L := UL.phi
  let phi_R := UR.phi
  let psi_L := UL.psi
  let psi_R := UR.psi
  {
    jump_Ex := Ex_R - Ex_L
    jump_Ey := Ey_R - Ey_L
    jump_Ez := Ez_R - Ez_L
    jump_Bx := Bx_R - Bx_L
    jump_By := By_R - By_L
    jump_Bz := Bz_R - Bz_L
    jump_phi := phi_R - phi_L
    jump_psi := psi_R - psi_L
  }

noncomputable def yStateJumpExprs (UL : State) (UR : State) : StateJump :=
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez_R := UR.Ez
  let Bx_L := UL.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz_R := UR.Bz
  let phi_L := UL.phi
  let phi_R := UR.phi
  let psi_L := UL.psi
  let psi_R := UR.psi
  {
    jump_Ex := Ex_R - Ex_L
    jump_Ey := Ey_R - Ey_L
    jump_Ez := Ez_R - Ez_L
    jump_Bx := Bx_R - Bx_L
    jump_By := By_R - By_L
    jump_Bz := Bz_R - Bz_L
    jump_phi := phi_R - phi_L
    jump_psi := psi_R - psi_L
  }

noncomputable def stateJumps (UL : State) (UR : State) : StateJumps2D :=
  {
    xStateJump := xStateJumpExprs UL UR
    yStateJump := yStateJumpExprs UL UR
  }

structure WaveSum where
  wave_sum_Ex : Real
  wave_sum_Ey : Real
  wave_sum_Ez : Real
  wave_sum_Bx : Real
  wave_sum_By : Real
  wave_sum_Bz : Real
  wave_sum_phi : Real
  wave_sum_psi : Real

structure WaveSums2D where
  xWaveSum : WaveSum
  yWaveSum : WaveSum

noncomputable def xWaveSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSum :=
  {
    wave_sum_Ex := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex
    wave_sum_Ey := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey
    wave_sum_Ez := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez
    wave_sum_Bx := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx
    wave_sum_By := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_By + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_By
    wave_sum_Bz := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz
    wave_sum_phi := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_phi + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_phi
    wave_sum_psi := (xWaveFamilyExprs CL CR UL UR P).wave1.wave_psi + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_psi
  }

noncomputable def yWaveSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSum :=
  {
    wave_sum_Ex := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex
    wave_sum_Ey := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey
    wave_sum_Ez := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez
    wave_sum_Bx := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx
    wave_sum_By := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_By + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_By
    wave_sum_Bz := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz
    wave_sum_phi := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_phi + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_phi
    wave_sum_psi := (yWaveFamilyExprs CL CR UL UR P).wave1.wave_psi + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_psi
  }

noncomputable def waveSums (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSums2D :=
  {
    xWaveSum := xWaveSumExprs CL CR UL UR P
    yWaveSum := yWaveSumExprs CL CR UL UR P
  }

theorem xWaveJumpCondition (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) :
    ((xStateJumpExprs UL UR).jump_Ex = (xWaveSumExprs CL CR UL UR P).wave_sum_Ex) ∧
    ((xStateJumpExprs UL UR).jump_Ey = (xWaveSumExprs CL CR UL UR P).wave_sum_Ey) ∧
    ((xStateJumpExprs UL UR).jump_Ez = (xWaveSumExprs CL CR UL UR P).wave_sum_Ez) ∧
    ((xStateJumpExprs UL UR).jump_Bx = (xWaveSumExprs CL CR UL UR P).wave_sum_Bx) ∧
    ((xStateJumpExprs UL UR).jump_By = (xWaveSumExprs CL CR UL UR P).wave_sum_By) ∧
    ((xStateJumpExprs UL UR).jump_Bz = (xWaveSumExprs CL CR UL UR P).wave_sum_Bz) ∧
    ((xStateJumpExprs UL UR).jump_phi = (xWaveSumExprs CL CR UL UR P).wave_sum_phi) ∧
    ((xStateJumpExprs UL UR).jump_psi = (xWaveSumExprs CL CR UL UR P).wave_sum_psi) := by
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs] <;> (ring_nf)

theorem yWaveJumpCondition (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) :
    ((yStateJumpExprs UL UR).jump_Ex = (yWaveSumExprs CL CR UL UR P).wave_sum_Ex) ∧
    ((yStateJumpExprs UL UR).jump_Ey = (yWaveSumExprs CL CR UL UR P).wave_sum_Ey) ∧
    ((yStateJumpExprs UL UR).jump_Ez = (yWaveSumExprs CL CR UL UR P).wave_sum_Ez) ∧
    ((yStateJumpExprs UL UR).jump_Bx = (yWaveSumExprs CL CR UL UR P).wave_sum_Bx) ∧
    ((yStateJumpExprs UL UR).jump_By = (yWaveSumExprs CL CR UL UR P).wave_sum_By) ∧
    ((yStateJumpExprs UL UR).jump_Bz = (yWaveSumExprs CL CR UL UR P).wave_sum_Bz) ∧
    ((yStateJumpExprs UL UR).jump_phi = (yWaveSumExprs CL CR UL UR P).wave_sum_phi) ∧
    ((yStateJumpExprs UL UR).jump_psi = (yWaveSumExprs CL CR UL UR P).wave_sum_psi) := by
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs] <;> (ring_nf)

structure SpeedFamily where
  speed1 : Real
  speed2 : Real

structure Speeds2D where
  xSpeedFamily : SpeedFamily
  ySpeedFamily : SpeedFamily

noncomputable def xSpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez_R := UR.Ez
  let Bx_L := UL.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz_R := UR.Bz
  let phi_L := UL.phi
  let phi_R := UR.phi
  let psi_L := UL.psi
  let psi_R := UR.psi
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let expr1 := (abs c)
  let expr2 := (-(expr1))
  {
    speed1 := expr2
    speed2 := expr1
  }

noncomputable def ySpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let Ex_L := UL.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez_R := UR.Ez
  let Bx_L := UL.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz_R := UR.Bz
  let phi_L := UL.phi
  let phi_R := UR.phi
  let psi_L := UL.psi
  let psi_R := UR.psi
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let expr1 := (abs c)
  let expr2 := (-(expr1))
  {
    speed1 := expr2
    speed2 := expr1
  }

noncomputable def speeds (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Speeds2D :=
  {
    xSpeedFamily := xSpeedFamilyExprs CL CR UL UR P
    ySpeedFamily := ySpeedFamilyExprs CL CR UL UR P
  }

structure Fluctuation where
  fluctuation_Ex : Real
  fluctuation_Ey : Real
  fluctuation_Ez : Real
  fluctuation_Bx : Real
  fluctuation_By : Real
  fluctuation_Bz : Real
  fluctuation_phi : Real
  fluctuation_psi : Real

structure Fluctuations2D where
  xFluctuation : Fluctuation
  yFluctuation : Fluctuation

noncomputable def xLeftFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_Ex := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ey := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ez := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bx := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_By := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_By * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_By * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bz := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_phi := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_phi * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_phi * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_psi := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_psi * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_psi * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def yLeftFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_Ex := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ey := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ez := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bx := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_By := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_By * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_By * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bz := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_phi := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_phi * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_phi * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_psi := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_psi * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_psi * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def xRightFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_Ex := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ey := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ez := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bx := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_By := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_By * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_By * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bz := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_phi := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_phi * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_phi * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_psi := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_psi * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_psi * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def yRightFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_Ex := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ey := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Ez := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bx := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_By := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_By * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_By * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_Bz := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_phi := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_phi * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_phi * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))

    fluctuation_psi := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_psi * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_psi * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0))
  }

noncomputable def leftFluctuations (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuations2D :=
  {
    xFluctuation := xLeftFluctuationExprs CL CR UL UR P
    yFluctuation := yLeftFluctuationExprs CL CR UL UR P
  }

noncomputable def rightFluctuations (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuations2D :=
  {
    xFluctuation := xRightFluctuationExprs CL CR UL UR P
    yFluctuation := yRightFluctuationExprs CL CR UL UR P
  }

theorem xLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xLeftFluctuationExprs C C U U P).fluctuation_Ex) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_Ey) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_Ez) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_Bx) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_By) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_Bz) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_phi) = 0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_psi) = 0 := by
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem yLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yLeftFluctuationExprs C C U U P).fluctuation_Ex) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_Ey) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_Ez) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_Bx) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_By) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_Bz) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_phi) = 0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_psi) = 0 := by
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem xRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xRightFluctuationExprs C C U U P).fluctuation_Ex) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Ey) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Ez) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Bx) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_By) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Bz) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_phi) = 0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_psi) = 0 := by
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs] <;> ring_nf <;> field_simp

theorem yRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yRightFluctuationExprs C C U U P).fluctuation_Ex) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_Ey) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_Ez) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_Bx) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_By) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_Bz) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_phi) = 0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_psi) = 0 := by
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs] <;> ring_nf <;> field_simp

structure FluxJump where
  flux_jump_Ex : Real
  flux_jump_Ey : Real
  flux_jump_Ez : Real
  flux_jump_Bx : Real
  flux_jump_By : Real
  flux_jump_Bz : Real
  flux_jump_phi : Real
  flux_jump_psi : Real

structure FluxJumps2D where
  xFluxJump : FluxJump
  yFluxJump : FluxJump

noncomputable def xFluxJumpExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluxJump :=
  {
    flux_jump_Ex := (xFluxExprs CR P UR).flux_Ex - (xFluxExprs CL P UL).flux_Ex
    flux_jump_Ey := (xFluxExprs CR P UR).flux_Ey - (xFluxExprs CL P UL).flux_Ey
    flux_jump_Ez := (xFluxExprs CR P UR).flux_Ez - (xFluxExprs CL P UL).flux_Ez
    flux_jump_Bx := (xFluxExprs CR P UR).flux_Bx - (xFluxExprs CL P UL).flux_Bx
    flux_jump_By := (xFluxExprs CR P UR).flux_By - (xFluxExprs CL P UL).flux_By
    flux_jump_Bz := (xFluxExprs CR P UR).flux_Bz - (xFluxExprs CL P UL).flux_Bz
    flux_jump_phi := (xFluxExprs CR P UR).flux_phi - (xFluxExprs CL P UL).flux_phi
    flux_jump_psi := (xFluxExprs CR P UR).flux_psi - (xFluxExprs CL P UL).flux_psi
  }

noncomputable def yFluxJumpExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluxJump :=
  {
    flux_jump_Ex := (yFluxExprs CR P UR).flux_Ex - (yFluxExprs CL P UL).flux_Ex
    flux_jump_Ey := (yFluxExprs CR P UR).flux_Ey - (yFluxExprs CL P UL).flux_Ey
    flux_jump_Ez := (yFluxExprs CR P UR).flux_Ez - (yFluxExprs CL P UL).flux_Ez
    flux_jump_Bx := (yFluxExprs CR P UR).flux_Bx - (yFluxExprs CL P UL).flux_Bx
    flux_jump_By := (yFluxExprs CR P UR).flux_By - (yFluxExprs CL P UL).flux_By
    flux_jump_Bz := (yFluxExprs CR P UR).flux_Bz - (yFluxExprs CL P UL).flux_Bz
    flux_jump_phi := (yFluxExprs CR P UR).flux_phi - (yFluxExprs CL P UL).flux_phi
    flux_jump_psi := (yFluxExprs CR P UR).flux_psi - (yFluxExprs CL P UL).flux_psi
  }

noncomputable def fluxJumps (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters): FluxJumps2D :=
  {
    xFluxJump := xFluxJumpExprs CL CR UL UR P
    yFluxJump := yFluxJumpExprs CL CR UL UR P
  }

structure FluctuationSum where
  fluctuation_sum_Ex : Real
  fluctuation_sum_Ey : Real
  fluctuation_sum_Ez : Real
  fluctuation_sum_Bx : Real
  fluctuation_sum_By : Real
  fluctuation_sum_Bz : Real
  fluctuation_sum_phi : Real
  fluctuation_sum_psi : Real

structure FluctuationSums2D where
  xFluctuationSum : FluctuationSum
  yFluctuationSum : FluctuationSum

noncomputable def xFluctuationSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSum :=
  {
    fluctuation_sum_Ex := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_Ex + (xRightFluctuationExprs CL CR UL UR P).fluctuation_Ex
    fluctuation_sum_Ey := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_Ey + (xRightFluctuationExprs CL CR UL UR P).fluctuation_Ey
    fluctuation_sum_Ez := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_Ez + (xRightFluctuationExprs CL CR UL UR P).fluctuation_Ez
    fluctuation_sum_Bx := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_Bx + (xRightFluctuationExprs CL CR UL UR P).fluctuation_Bx
    fluctuation_sum_By := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_By + (xRightFluctuationExprs CL CR UL UR P).fluctuation_By
    fluctuation_sum_Bz := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_Bz + (xRightFluctuationExprs CL CR UL UR P).fluctuation_Bz
    fluctuation_sum_phi := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_phi + (xRightFluctuationExprs CL CR UL UR P).fluctuation_phi
    fluctuation_sum_psi := (xLeftFluctuationExprs CL CR UL UR P).fluctuation_psi + (xRightFluctuationExprs CL CR UL UR P).fluctuation_psi
  }

noncomputable def yFluctuationSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSum :=
  {
    fluctuation_sum_Ex := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_Ex + (yRightFluctuationExprs CL CR UL UR P).fluctuation_Ex
    fluctuation_sum_Ey := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_Ey + (yRightFluctuationExprs CL CR UL UR P).fluctuation_Ey
    fluctuation_sum_Ez := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_Ez + (yRightFluctuationExprs CL CR UL UR P).fluctuation_Ez
    fluctuation_sum_Bx := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_Bx + (yRightFluctuationExprs CL CR UL UR P).fluctuation_Bx
    fluctuation_sum_By := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_By + (yRightFluctuationExprs CL CR UL UR P).fluctuation_By
    fluctuation_sum_Bz := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_Bz + (yRightFluctuationExprs CL CR UL UR P).fluctuation_Bz
    fluctuation_sum_phi := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_phi + (yRightFluctuationExprs CL CR UL UR P).fluctuation_phi
    fluctuation_sum_psi := (yLeftFluctuationExprs CL CR UL UR P).fluctuation_psi + (yRightFluctuationExprs CL CR UL UR P).fluctuation_psi
  }

noncomputable def fluctuationSums (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSums2D :=
  {
    xFluctuationSum := xFluctuationSumExprs CL CR UL UR P
    yFluctuationSum := yFluctuationSumExprs CL CR UL UR P
  }

lemma two_wave_flux_jump (sL sR J F w1 w2 : Real) (gap : sR - sL ≠ 0)
    (h1 : w1 = (1 / 2 : Real) * J + ((1 / 2 : Real) * ((sL + sR) * J) - F) / (sR - sL))
    (h2 : w2 = (1 / 2 : Real) * J - ((1 / 2 : Real) * ((sL + sR) * J) - F) / (sR - sL)) :
    F = w1 * sL + w2 * sR := by
  subst h1 h2
  field_simp
  ring

lemma Rinv_sym_gap (a : Real) : (a - -a)⁻¹ = (1 / 2 : Real) * a⁻¹ := by
  rw [show a - -a = 2 * a by ring, mul_inv]
  ring

theorem xFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) (SpeedGapNondegenerate : (
      let x_L := CL.x
      let x_R := CR.x
      let y_L := CL.y
      let y_R := CR.y
      let Ex_L := UL.Ex
      let Ex_R := UR.Ex
      let Ey_L := UL.Ey
      let Ey_R := UR.Ey
      let Ez_L := UL.Ez
      let Ez_R := UR.Ez
      let Bx_L := UL.Bx
      let Bx_R := UR.Bx
      let By_L := UL.By
      let By_R := UR.By
      let Bz_L := UL.Bz
      let Bz_R := UR.Bz
      let phi_L := UL.phi
      let phi_R := UR.phi
      let psi_L := UL.psi
      let psi_R := UR.psi
      let c := P.c
      let chi := P.chi
      let gamma := P.gamma
      let expr1 := (abs c)
      let expr2 := (-(expr1))
      (expr1 - expr2 ≠ 0))) :    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Ex = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Ey = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Ez = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ez) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Bx = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bx) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_By = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_By) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Bz = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bz) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_phi = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_phi) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_psi = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_psi) := by 
    set sL := (xSpeedFamilyExprs CL CR UL UR P).speed1 with hsL
    set sR := (xSpeedFamilyExprs CL CR UL UR P).speed2 with hsR
    have gap : sR - sL ≠ 0 := by simpa only [hsL, hsR, xSpeedFamilyExprs]
      using SpeedGapNondegenerate
    have fluctuationSum : ∀ w1 w2 : ℝ,
      w1 * min sL 0 + w2 * min sR 0 + (w1 * max sL 0 + w2 * max sR 0)
      = w1 * sL + w2 * sR := by
      intro w1 w2
      linear_combination w1 * min_add_max sL 0 + w2 * min_add_max sR 0
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_Ex
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_Ex _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_Ey
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_Ey _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_Ez
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_Ez _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ez :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_Bx
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_Bx _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bx :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_By
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_By * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_By * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_By _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_By :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_Bz
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_Bz _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bz :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_phi
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_phi * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_phi * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_phi _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_phi :=
                  (fluctuationSum _ _).symm
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_psi
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_psi * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_psi * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_psi _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_psi :=
                  (fluctuationSum _ _).symm

theorem yFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) (SpeedGapNondegenerate : (
      let x_L := CL.x
      let x_R := CR.x
      let y_L := CL.y
      let y_R := CR.y
      let Ex_L := UL.Ex
      let Ex_R := UR.Ex
      let Ey_L := UL.Ey
      let Ey_R := UR.Ey
      let Ez_L := UL.Ez
      let Ez_R := UR.Ez
      let Bx_L := UL.Bx
      let Bx_R := UR.Bx
      let By_L := UL.By
      let By_R := UR.By
      let Bz_L := UL.Bz
      let Bz_R := UR.Bz
      let phi_L := UL.phi
      let phi_R := UR.phi
      let psi_L := UL.psi
      let psi_R := UR.psi
      let c := P.c
      let chi := P.chi
      let gamma := P.gamma
      let expr1 := (abs c)
      let expr2 := (-(expr1))
      (expr1 - expr2 ≠ 0))) :    ((yFluxJumpExprs CL CR UL UR P).flux_jump_Ex = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_Ey = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_Ez = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ez) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_Bx = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bx) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_By = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_By) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_Bz = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bz) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_phi = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_phi) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_psi = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_psi) := by 
    set sL := (ySpeedFamilyExprs CL CR UL UR P).speed1 with hsL
    set sR := (ySpeedFamilyExprs CL CR UL UR P).speed2 with hsR
    have gap : sR - sL ≠ 0 := by simpa only [hsL, hsR, ySpeedFamilyExprs]
      using SpeedGapNondegenerate
    have fluctuationSum : ∀ w1 w2 : ℝ,
      w1 * min sL 0 + w2 * min sR 0 + (w1 * max sL 0 + w2 * max sR 0)
      = w1 * sL + w2 * sR := by
      intro w1 w2
      linear_combination w1 * min_add_max sL 0 + w2 * min_add_max sR 0
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_Ex
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_Ex _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_Ey
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_Ey _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_Ez
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_Ez _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ez :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_Bx
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_Bx _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bx :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_By
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_By * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_By * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_By _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_By :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_Bz
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_Bz _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bz :=
                  (fluctuationSum _ _).symm
    constructor
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_phi
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_phi * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_phi * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_phi _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_phi :=
                  (fluctuationSum _ _).symm
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_psi
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_psi * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_psi * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_psi _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_psi :=
                  (fluctuationSum _ _).symm

end hyperbolic_maxwell_2d_hll

namespace hyperbolic_maxwell_2d_p2_modal_dg

open hyperbolic_maxwell_2d

structure ModalState where
  dg_state_Ex_0 : Real
  dg_state_Ex_1 : Real
  dg_state_Ex_2 : Real
  dg_state_Ex_3 : Real
  dg_state_Ex_4 : Real
  dg_state_Ex_5 : Real
  dg_state_Ex_6 : Real
  dg_state_Ex_7 : Real
  dg_state_Ex_8 : Real
  dg_state_Ey_0 : Real
  dg_state_Ey_1 : Real
  dg_state_Ey_2 : Real
  dg_state_Ey_3 : Real
  dg_state_Ey_4 : Real
  dg_state_Ey_5 : Real
  dg_state_Ey_6 : Real
  dg_state_Ey_7 : Real
  dg_state_Ey_8 : Real
  dg_state_Ez_0 : Real
  dg_state_Ez_1 : Real
  dg_state_Ez_2 : Real
  dg_state_Ez_3 : Real
  dg_state_Ez_4 : Real
  dg_state_Ez_5 : Real
  dg_state_Ez_6 : Real
  dg_state_Ez_7 : Real
  dg_state_Ez_8 : Real
  dg_state_Bx_0 : Real
  dg_state_Bx_1 : Real
  dg_state_Bx_2 : Real
  dg_state_Bx_3 : Real
  dg_state_Bx_4 : Real
  dg_state_Bx_5 : Real
  dg_state_Bx_6 : Real
  dg_state_Bx_7 : Real
  dg_state_Bx_8 : Real
  dg_state_By_0 : Real
  dg_state_By_1 : Real
  dg_state_By_2 : Real
  dg_state_By_3 : Real
  dg_state_By_4 : Real
  dg_state_By_5 : Real
  dg_state_By_6 : Real
  dg_state_By_7 : Real
  dg_state_By_8 : Real
  dg_state_Bz_0 : Real
  dg_state_Bz_1 : Real
  dg_state_Bz_2 : Real
  dg_state_Bz_3 : Real
  dg_state_Bz_4 : Real
  dg_state_Bz_5 : Real
  dg_state_Bz_6 : Real
  dg_state_Bz_7 : Real
  dg_state_Bz_8 : Real
  dg_state_phi_0 : Real
  dg_state_phi_1 : Real
  dg_state_phi_2 : Real
  dg_state_phi_3 : Real
  dg_state_phi_4 : Real
  dg_state_phi_5 : Real
  dg_state_phi_6 : Real
  dg_state_phi_7 : Real
  dg_state_phi_8 : Real
  dg_state_psi_0 : Real
  dg_state_psi_1 : Real
  dg_state_psi_2 : Real
  dg_state_psi_3 : Real
  dg_state_psi_4 : Real
  dg_state_psi_5 : Real
  dg_state_psi_6 : Real
  dg_state_psi_7 : Real
  dg_state_psi_8 : Real

structure ModalBasis where
  dg_basis_0 : Real
  dg_basis_1 : Real
  dg_basis_2 : Real

structure ModalBasis2D where
  xModalBasis : ModalBasis
  yModalBasis : ModalBasis

noncomputable def xModalBasisExprs (xi : Real) : ModalBasis :=
  {
    dg_basis_0 := 1
    dg_basis_1 := xi
    dg_basis_2 := ((1 / 2 : Real) * ((3 * xi * xi) - 1))
  }

noncomputable def yModalBasisExprs (eta : Real) : ModalBasis :=
  {
    dg_basis_0 := 1
    dg_basis_1 := eta
    dg_basis_2 := ((1 / 2 : Real) * ((3 * eta * eta) - 1))
  }

noncomputable def modalBasis (xi : Real) (eta : Real) : ModalBasis2D :=
  {
    xModalBasis := xModalBasisExprs xi
    yModalBasis := yModalBasisExprs eta
  }

structure ModalReconstruction where
  dg_reconstruction_Ex : Real
  dg_reconstruction_Ey : Real
  dg_reconstruction_Ez : Real
  dg_reconstruction_Bx : Real
  dg_reconstruction_By : Real
  dg_reconstruction_Bz : Real
  dg_reconstruction_phi : Real
  dg_reconstruction_psi : Real

structure ModalReconstruction2D where
  xModalReconstruction : ModalReconstruction
  yModalReconstruction : ModalReconstruction

noncomputable def xLeftModalReconstructionExprs (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction :=
  let x := C.x
  let y := C.y
  let Ex_0 := U_DG.dg_state_Ex_0
  let Ex_1 := U_DG.dg_state_Ex_1
  let Ex_2 := U_DG.dg_state_Ex_2
  let Ex_3 := U_DG.dg_state_Ex_3
  let Ex_4 := U_DG.dg_state_Ex_4
  let Ex_5 := U_DG.dg_state_Ex_5
  let Ex_6 := U_DG.dg_state_Ex_6
  let Ex_7 := U_DG.dg_state_Ex_7
  let Ex_8 := U_DG.dg_state_Ex_8
  let Ey_0 := U_DG.dg_state_Ey_0
  let Ey_1 := U_DG.dg_state_Ey_1
  let Ey_2 := U_DG.dg_state_Ey_2
  let Ey_3 := U_DG.dg_state_Ey_3
  let Ey_4 := U_DG.dg_state_Ey_4
  let Ey_5 := U_DG.dg_state_Ey_5
  let Ey_6 := U_DG.dg_state_Ey_6
  let Ey_7 := U_DG.dg_state_Ey_7
  let Ey_8 := U_DG.dg_state_Ey_8
  let Ez_0 := U_DG.dg_state_Ez_0
  let Ez_1 := U_DG.dg_state_Ez_1
  let Ez_2 := U_DG.dg_state_Ez_2
  let Ez_3 := U_DG.dg_state_Ez_3
  let Ez_4 := U_DG.dg_state_Ez_4
  let Ez_5 := U_DG.dg_state_Ez_5
  let Ez_6 := U_DG.dg_state_Ez_6
  let Ez_7 := U_DG.dg_state_Ez_7
  let Ez_8 := U_DG.dg_state_Ez_8
  let Bx_0 := U_DG.dg_state_Bx_0
  let Bx_1 := U_DG.dg_state_Bx_1
  let Bx_2 := U_DG.dg_state_Bx_2
  let Bx_3 := U_DG.dg_state_Bx_3
  let Bx_4 := U_DG.dg_state_Bx_4
  let Bx_5 := U_DG.dg_state_Bx_5
  let Bx_6 := U_DG.dg_state_Bx_6
  let Bx_7 := U_DG.dg_state_Bx_7
  let Bx_8 := U_DG.dg_state_Bx_8
  let By_0 := U_DG.dg_state_By_0
  let By_1 := U_DG.dg_state_By_1
  let By_2 := U_DG.dg_state_By_2
  let By_3 := U_DG.dg_state_By_3
  let By_4 := U_DG.dg_state_By_4
  let By_5 := U_DG.dg_state_By_5
  let By_6 := U_DG.dg_state_By_6
  let By_7 := U_DG.dg_state_By_7
  let By_8 := U_DG.dg_state_By_8
  let Bz_0 := U_DG.dg_state_Bz_0
  let Bz_1 := U_DG.dg_state_Bz_1
  let Bz_2 := U_DG.dg_state_Bz_2
  let Bz_3 := U_DG.dg_state_Bz_3
  let Bz_4 := U_DG.dg_state_Bz_4
  let Bz_5 := U_DG.dg_state_Bz_5
  let Bz_6 := U_DG.dg_state_Bz_6
  let Bz_7 := U_DG.dg_state_Bz_7
  let Bz_8 := U_DG.dg_state_Bz_8
  let phi_0 := U_DG.dg_state_phi_0
  let phi_1 := U_DG.dg_state_phi_1
  let phi_2 := U_DG.dg_state_phi_2
  let phi_3 := U_DG.dg_state_phi_3
  let phi_4 := U_DG.dg_state_phi_4
  let phi_5 := U_DG.dg_state_phi_5
  let phi_6 := U_DG.dg_state_phi_6
  let phi_7 := U_DG.dg_state_phi_7
  let phi_8 := U_DG.dg_state_phi_8
  let psi_0 := U_DG.dg_state_psi_0
  let psi_1 := U_DG.dg_state_psi_1
  let psi_2 := U_DG.dg_state_psi_2
  let psi_3 := U_DG.dg_state_psi_3
  let psi_4 := U_DG.dg_state_psi_4
  let psi_5 := U_DG.dg_state_psi_5
  let psi_6 := U_DG.dg_state_psi_6
  let psi_7 := U_DG.dg_state_psi_7
  let psi_8 := U_DG.dg_state_psi_8
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  {
    dg_reconstruction_Ex := (((Ex_0 - Ex_1) + Ex_2) + (eta * ((Ex_3 - Ex_4) + Ex_5)) + (((1 / 2 : Real) * ((3 * eta *
      eta) - 1)) * ((Ex_6 - Ex_7) + Ex_8)))
    dg_reconstruction_Ey := (((Ey_0 - Ey_1) + Ey_2) + (eta * ((Ey_3 - Ey_4) + Ey_5)) + (((1 / 2 : Real) * ((3 * eta *
      eta) - 1)) * ((Ey_6 - Ey_7) + Ey_8)))
    dg_reconstruction_Ez := (((Ez_0 - Ez_1) + Ez_2) + (eta * ((Ez_3 - Ez_4) + Ez_5)) + (((1 / 2 : Real) * ((3 * eta *
      eta) - 1)) * ((Ez_6 - Ez_7) + Ez_8)))
    dg_reconstruction_Bx := (((Bx_0 - Bx_1) + Bx_2) + (eta * ((Bx_3 - Bx_4) + Bx_5)) + (((1 / 2 : Real) * ((3 * eta *
      eta) - 1)) * ((Bx_6 - Bx_7) + Bx_8)))
    dg_reconstruction_By := (((By_0 - By_1) + By_2) + (eta * ((By_3 - By_4) + By_5)) + (((1 / 2 : Real) * ((3 * eta *
      eta) - 1)) * ((By_6 - By_7) + By_8)))
    dg_reconstruction_Bz := (((Bz_0 - Bz_1) + Bz_2) + (eta * ((Bz_3 - Bz_4) + Bz_5)) + (((1 / 2 : Real) * ((3 * eta *
      eta) - 1)) * ((Bz_6 - Bz_7) + Bz_8)))
    dg_reconstruction_phi := (((phi_0 - phi_1) + phi_2) + (eta * ((phi_3 - phi_4) + phi_5)) + (((1 / 2 : Real) * ((3 *
      eta * eta) - 1)) * ((phi_6 - phi_7) + phi_8)))
    dg_reconstruction_psi := (((psi_0 - psi_1) + psi_2) + (eta * ((psi_3 - psi_4) + psi_5)) + (((1 / 2 : Real) * ((3 *
      eta * eta) - 1)) * ((psi_6 - psi_7) + psi_8)))
  }

noncomputable def yLeftModalReconstructionExprs (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction :=
  let x := C.x
  let y := C.y
  let Ex_0 := U_DG.dg_state_Ex_0
  let Ex_1 := U_DG.dg_state_Ex_1
  let Ex_2 := U_DG.dg_state_Ex_2
  let Ex_3 := U_DG.dg_state_Ex_3
  let Ex_4 := U_DG.dg_state_Ex_4
  let Ex_5 := U_DG.dg_state_Ex_5
  let Ex_6 := U_DG.dg_state_Ex_6
  let Ex_7 := U_DG.dg_state_Ex_7
  let Ex_8 := U_DG.dg_state_Ex_8
  let Ey_0 := U_DG.dg_state_Ey_0
  let Ey_1 := U_DG.dg_state_Ey_1
  let Ey_2 := U_DG.dg_state_Ey_2
  let Ey_3 := U_DG.dg_state_Ey_3
  let Ey_4 := U_DG.dg_state_Ey_4
  let Ey_5 := U_DG.dg_state_Ey_5
  let Ey_6 := U_DG.dg_state_Ey_6
  let Ey_7 := U_DG.dg_state_Ey_7
  let Ey_8 := U_DG.dg_state_Ey_8
  let Ez_0 := U_DG.dg_state_Ez_0
  let Ez_1 := U_DG.dg_state_Ez_1
  let Ez_2 := U_DG.dg_state_Ez_2
  let Ez_3 := U_DG.dg_state_Ez_3
  let Ez_4 := U_DG.dg_state_Ez_4
  let Ez_5 := U_DG.dg_state_Ez_5
  let Ez_6 := U_DG.dg_state_Ez_6
  let Ez_7 := U_DG.dg_state_Ez_7
  let Ez_8 := U_DG.dg_state_Ez_8
  let Bx_0 := U_DG.dg_state_Bx_0
  let Bx_1 := U_DG.dg_state_Bx_1
  let Bx_2 := U_DG.dg_state_Bx_2
  let Bx_3 := U_DG.dg_state_Bx_3
  let Bx_4 := U_DG.dg_state_Bx_4
  let Bx_5 := U_DG.dg_state_Bx_5
  let Bx_6 := U_DG.dg_state_Bx_6
  let Bx_7 := U_DG.dg_state_Bx_7
  let Bx_8 := U_DG.dg_state_Bx_8
  let By_0 := U_DG.dg_state_By_0
  let By_1 := U_DG.dg_state_By_1
  let By_2 := U_DG.dg_state_By_2
  let By_3 := U_DG.dg_state_By_3
  let By_4 := U_DG.dg_state_By_4
  let By_5 := U_DG.dg_state_By_5
  let By_6 := U_DG.dg_state_By_6
  let By_7 := U_DG.dg_state_By_7
  let By_8 := U_DG.dg_state_By_8
  let Bz_0 := U_DG.dg_state_Bz_0
  let Bz_1 := U_DG.dg_state_Bz_1
  let Bz_2 := U_DG.dg_state_Bz_2
  let Bz_3 := U_DG.dg_state_Bz_3
  let Bz_4 := U_DG.dg_state_Bz_4
  let Bz_5 := U_DG.dg_state_Bz_5
  let Bz_6 := U_DG.dg_state_Bz_6
  let Bz_7 := U_DG.dg_state_Bz_7
  let Bz_8 := U_DG.dg_state_Bz_8
  let phi_0 := U_DG.dg_state_phi_0
  let phi_1 := U_DG.dg_state_phi_1
  let phi_2 := U_DG.dg_state_phi_2
  let phi_3 := U_DG.dg_state_phi_3
  let phi_4 := U_DG.dg_state_phi_4
  let phi_5 := U_DG.dg_state_phi_5
  let phi_6 := U_DG.dg_state_phi_6
  let phi_7 := U_DG.dg_state_phi_7
  let phi_8 := U_DG.dg_state_phi_8
  let psi_0 := U_DG.dg_state_psi_0
  let psi_1 := U_DG.dg_state_psi_1
  let psi_2 := U_DG.dg_state_psi_2
  let psi_3 := U_DG.dg_state_psi_3
  let psi_4 := U_DG.dg_state_psi_4
  let psi_5 := U_DG.dg_state_psi_5
  let psi_6 := U_DG.dg_state_psi_6
  let psi_7 := U_DG.dg_state_psi_7
  let psi_8 := U_DG.dg_state_psi_8
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  {
    dg_reconstruction_Ex := (((Ex_0 - Ex_3) + Ex_6) + (xi * ((Ex_1 - Ex_4) + Ex_7)) + (((1 / 2 : Real) * ((3 * xi * xi)
      - 1)) * ((Ex_2 - Ex_5) + Ex_8)))
    dg_reconstruction_Ey := (((Ey_0 - Ey_3) + Ey_6) + (xi * ((Ey_1 - Ey_4) + Ey_7)) + (((1 / 2 : Real) * ((3 * xi * xi)
      - 1)) * ((Ey_2 - Ey_5) + Ey_8)))
    dg_reconstruction_Ez := (((Ez_0 - Ez_3) + Ez_6) + (xi * ((Ez_1 - Ez_4) + Ez_7)) + (((1 / 2 : Real) * ((3 * xi * xi)
      - 1)) * ((Ez_2 - Ez_5) + Ez_8)))
    dg_reconstruction_Bx := (((Bx_0 - Bx_3) + Bx_6) + (xi * ((Bx_1 - Bx_4) + Bx_7)) + (((1 / 2 : Real) * ((3 * xi * xi)
      - 1)) * ((Bx_2 - Bx_5) + Bx_8)))
    dg_reconstruction_By := (((By_0 - By_3) + By_6) + (xi * ((By_1 - By_4) + By_7)) + (((1 / 2 : Real) * ((3 * xi * xi)
      - 1)) * ((By_2 - By_5) + By_8)))
    dg_reconstruction_Bz := (((Bz_0 - Bz_3) + Bz_6) + (xi * ((Bz_1 - Bz_4) + Bz_7)) + (((1 / 2 : Real) * ((3 * xi * xi)
      - 1)) * ((Bz_2 - Bz_5) + Bz_8)))
    dg_reconstruction_phi := (((phi_0 - phi_3) + phi_6) + (xi * ((phi_1 - phi_4) + phi_7)) + (((1 / 2 : Real) * ((3 * xi
      * xi) - 1)) * ((phi_2 - phi_5) + phi_8)))
    dg_reconstruction_psi := (((psi_0 - psi_3) + psi_6) + (xi * ((psi_1 - psi_4) + psi_7)) + (((1 / 2 : Real) * ((3 * xi
      * xi) - 1)) * ((psi_2 - psi_5) + psi_8)))
  }

noncomputable def xRightModalReconstructionExprs (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction :=
  let x := C.x
  let y := C.y
  let Ex_0 := U_DG.dg_state_Ex_0
  let Ex_1 := U_DG.dg_state_Ex_1
  let Ex_2 := U_DG.dg_state_Ex_2
  let Ex_3 := U_DG.dg_state_Ex_3
  let Ex_4 := U_DG.dg_state_Ex_4
  let Ex_5 := U_DG.dg_state_Ex_5
  let Ex_6 := U_DG.dg_state_Ex_6
  let Ex_7 := U_DG.dg_state_Ex_7
  let Ex_8 := U_DG.dg_state_Ex_8
  let Ey_0 := U_DG.dg_state_Ey_0
  let Ey_1 := U_DG.dg_state_Ey_1
  let Ey_2 := U_DG.dg_state_Ey_2
  let Ey_3 := U_DG.dg_state_Ey_3
  let Ey_4 := U_DG.dg_state_Ey_4
  let Ey_5 := U_DG.dg_state_Ey_5
  let Ey_6 := U_DG.dg_state_Ey_6
  let Ey_7 := U_DG.dg_state_Ey_7
  let Ey_8 := U_DG.dg_state_Ey_8
  let Ez_0 := U_DG.dg_state_Ez_0
  let Ez_1 := U_DG.dg_state_Ez_1
  let Ez_2 := U_DG.dg_state_Ez_2
  let Ez_3 := U_DG.dg_state_Ez_3
  let Ez_4 := U_DG.dg_state_Ez_4
  let Ez_5 := U_DG.dg_state_Ez_5
  let Ez_6 := U_DG.dg_state_Ez_6
  let Ez_7 := U_DG.dg_state_Ez_7
  let Ez_8 := U_DG.dg_state_Ez_8
  let Bx_0 := U_DG.dg_state_Bx_0
  let Bx_1 := U_DG.dg_state_Bx_1
  let Bx_2 := U_DG.dg_state_Bx_2
  let Bx_3 := U_DG.dg_state_Bx_3
  let Bx_4 := U_DG.dg_state_Bx_4
  let Bx_5 := U_DG.dg_state_Bx_5
  let Bx_6 := U_DG.dg_state_Bx_6
  let Bx_7 := U_DG.dg_state_Bx_7
  let Bx_8 := U_DG.dg_state_Bx_8
  let By_0 := U_DG.dg_state_By_0
  let By_1 := U_DG.dg_state_By_1
  let By_2 := U_DG.dg_state_By_2
  let By_3 := U_DG.dg_state_By_3
  let By_4 := U_DG.dg_state_By_4
  let By_5 := U_DG.dg_state_By_5
  let By_6 := U_DG.dg_state_By_6
  let By_7 := U_DG.dg_state_By_7
  let By_8 := U_DG.dg_state_By_8
  let Bz_0 := U_DG.dg_state_Bz_0
  let Bz_1 := U_DG.dg_state_Bz_1
  let Bz_2 := U_DG.dg_state_Bz_2
  let Bz_3 := U_DG.dg_state_Bz_3
  let Bz_4 := U_DG.dg_state_Bz_4
  let Bz_5 := U_DG.dg_state_Bz_5
  let Bz_6 := U_DG.dg_state_Bz_6
  let Bz_7 := U_DG.dg_state_Bz_7
  let Bz_8 := U_DG.dg_state_Bz_8
  let phi_0 := U_DG.dg_state_phi_0
  let phi_1 := U_DG.dg_state_phi_1
  let phi_2 := U_DG.dg_state_phi_2
  let phi_3 := U_DG.dg_state_phi_3
  let phi_4 := U_DG.dg_state_phi_4
  let phi_5 := U_DG.dg_state_phi_5
  let phi_6 := U_DG.dg_state_phi_6
  let phi_7 := U_DG.dg_state_phi_7
  let phi_8 := U_DG.dg_state_phi_8
  let psi_0 := U_DG.dg_state_psi_0
  let psi_1 := U_DG.dg_state_psi_1
  let psi_2 := U_DG.dg_state_psi_2
  let psi_3 := U_DG.dg_state_psi_3
  let psi_4 := U_DG.dg_state_psi_4
  let psi_5 := U_DG.dg_state_psi_5
  let psi_6 := U_DG.dg_state_psi_6
  let psi_7 := U_DG.dg_state_psi_7
  let psi_8 := U_DG.dg_state_psi_8
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  {
    dg_reconstruction_Ex := (((Ex_0 + Ex_1) + Ex_2) + (eta * ((Ex_3 + Ex_4) + Ex_5)) + (((1 / 2 : Real) * ((3 * eta *
      eta) - 1)) * ((Ex_6 + Ex_7) + Ex_8)))
    dg_reconstruction_Ey := (((Ey_0 + Ey_1) + Ey_2) + (eta * ((Ey_3 + Ey_4) + Ey_5)) + (((1 / 2 : Real) * ((3 * eta *
      eta) - 1)) * ((Ey_6 + Ey_7) + Ey_8)))
    dg_reconstruction_Ez := (((Ez_0 + Ez_1) + Ez_2) + (eta * ((Ez_3 + Ez_4) + Ez_5)) + (((1 / 2 : Real) * ((3 * eta *
      eta) - 1)) * ((Ez_6 + Ez_7) + Ez_8)))
    dg_reconstruction_Bx := (((Bx_0 + Bx_1) + Bx_2) + (eta * ((Bx_3 + Bx_4) + Bx_5)) + (((1 / 2 : Real) * ((3 * eta *
      eta) - 1)) * ((Bx_6 + Bx_7) + Bx_8)))
    dg_reconstruction_By := (((By_0 + By_1) + By_2) + (eta * ((By_3 + By_4) + By_5)) + (((1 / 2 : Real) * ((3 * eta *
      eta) - 1)) * ((By_6 + By_7) + By_8)))
    dg_reconstruction_Bz := (((Bz_0 + Bz_1) + Bz_2) + (eta * ((Bz_3 + Bz_4) + Bz_5)) + (((1 / 2 : Real) * ((3 * eta *
      eta) - 1)) * ((Bz_6 + Bz_7) + Bz_8)))
    dg_reconstruction_phi := (((phi_0 + phi_1) + phi_2) + (eta * ((phi_3 + phi_4) + phi_5)) + (((1 / 2 : Real) * ((3 *
      eta * eta) - 1)) * ((phi_6 + phi_7) + phi_8)))
    dg_reconstruction_psi := (((psi_0 + psi_1) + psi_2) + (eta * ((psi_3 + psi_4) + psi_5)) + (((1 / 2 : Real) * ((3 *
      eta * eta) - 1)) * ((psi_6 + psi_7) + psi_8)))
  }

noncomputable def yRightModalReconstructionExprs (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction :=
  let x := C.x
  let y := C.y
  let Ex_0 := U_DG.dg_state_Ex_0
  let Ex_1 := U_DG.dg_state_Ex_1
  let Ex_2 := U_DG.dg_state_Ex_2
  let Ex_3 := U_DG.dg_state_Ex_3
  let Ex_4 := U_DG.dg_state_Ex_4
  let Ex_5 := U_DG.dg_state_Ex_5
  let Ex_6 := U_DG.dg_state_Ex_6
  let Ex_7 := U_DG.dg_state_Ex_7
  let Ex_8 := U_DG.dg_state_Ex_8
  let Ey_0 := U_DG.dg_state_Ey_0
  let Ey_1 := U_DG.dg_state_Ey_1
  let Ey_2 := U_DG.dg_state_Ey_2
  let Ey_3 := U_DG.dg_state_Ey_3
  let Ey_4 := U_DG.dg_state_Ey_4
  let Ey_5 := U_DG.dg_state_Ey_5
  let Ey_6 := U_DG.dg_state_Ey_6
  let Ey_7 := U_DG.dg_state_Ey_7
  let Ey_8 := U_DG.dg_state_Ey_8
  let Ez_0 := U_DG.dg_state_Ez_0
  let Ez_1 := U_DG.dg_state_Ez_1
  let Ez_2 := U_DG.dg_state_Ez_2
  let Ez_3 := U_DG.dg_state_Ez_3
  let Ez_4 := U_DG.dg_state_Ez_4
  let Ez_5 := U_DG.dg_state_Ez_5
  let Ez_6 := U_DG.dg_state_Ez_6
  let Ez_7 := U_DG.dg_state_Ez_7
  let Ez_8 := U_DG.dg_state_Ez_8
  let Bx_0 := U_DG.dg_state_Bx_0
  let Bx_1 := U_DG.dg_state_Bx_1
  let Bx_2 := U_DG.dg_state_Bx_2
  let Bx_3 := U_DG.dg_state_Bx_3
  let Bx_4 := U_DG.dg_state_Bx_4
  let Bx_5 := U_DG.dg_state_Bx_5
  let Bx_6 := U_DG.dg_state_Bx_6
  let Bx_7 := U_DG.dg_state_Bx_7
  let Bx_8 := U_DG.dg_state_Bx_8
  let By_0 := U_DG.dg_state_By_0
  let By_1 := U_DG.dg_state_By_1
  let By_2 := U_DG.dg_state_By_2
  let By_3 := U_DG.dg_state_By_3
  let By_4 := U_DG.dg_state_By_4
  let By_5 := U_DG.dg_state_By_5
  let By_6 := U_DG.dg_state_By_6
  let By_7 := U_DG.dg_state_By_7
  let By_8 := U_DG.dg_state_By_8
  let Bz_0 := U_DG.dg_state_Bz_0
  let Bz_1 := U_DG.dg_state_Bz_1
  let Bz_2 := U_DG.dg_state_Bz_2
  let Bz_3 := U_DG.dg_state_Bz_3
  let Bz_4 := U_DG.dg_state_Bz_4
  let Bz_5 := U_DG.dg_state_Bz_5
  let Bz_6 := U_DG.dg_state_Bz_6
  let Bz_7 := U_DG.dg_state_Bz_7
  let Bz_8 := U_DG.dg_state_Bz_8
  let phi_0 := U_DG.dg_state_phi_0
  let phi_1 := U_DG.dg_state_phi_1
  let phi_2 := U_DG.dg_state_phi_2
  let phi_3 := U_DG.dg_state_phi_3
  let phi_4 := U_DG.dg_state_phi_4
  let phi_5 := U_DG.dg_state_phi_5
  let phi_6 := U_DG.dg_state_phi_6
  let phi_7 := U_DG.dg_state_phi_7
  let phi_8 := U_DG.dg_state_phi_8
  let psi_0 := U_DG.dg_state_psi_0
  let psi_1 := U_DG.dg_state_psi_1
  let psi_2 := U_DG.dg_state_psi_2
  let psi_3 := U_DG.dg_state_psi_3
  let psi_4 := U_DG.dg_state_psi_4
  let psi_5 := U_DG.dg_state_psi_5
  let psi_6 := U_DG.dg_state_psi_6
  let psi_7 := U_DG.dg_state_psi_7
  let psi_8 := U_DG.dg_state_psi_8
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  {
    dg_reconstruction_Ex := (((Ex_0 + Ex_3) + Ex_6) + (xi * ((Ex_1 + Ex_4) + Ex_7)) + (((1 / 2 : Real) * ((3 * xi * xi)
      - 1)) * ((Ex_2 + Ex_5) + Ex_8)))
    dg_reconstruction_Ey := (((Ey_0 + Ey_3) + Ey_6) + (xi * ((Ey_1 + Ey_4) + Ey_7)) + (((1 / 2 : Real) * ((3 * xi * xi)
      - 1)) * ((Ey_2 + Ey_5) + Ey_8)))
    dg_reconstruction_Ez := (((Ez_0 + Ez_3) + Ez_6) + (xi * ((Ez_1 + Ez_4) + Ez_7)) + (((1 / 2 : Real) * ((3 * xi * xi)
      - 1)) * ((Ez_2 + Ez_5) + Ez_8)))
    dg_reconstruction_Bx := (((Bx_0 + Bx_3) + Bx_6) + (xi * ((Bx_1 + Bx_4) + Bx_7)) + (((1 / 2 : Real) * ((3 * xi * xi)
      - 1)) * ((Bx_2 + Bx_5) + Bx_8)))
    dg_reconstruction_By := (((By_0 + By_3) + By_6) + (xi * ((By_1 + By_4) + By_7)) + (((1 / 2 : Real) * ((3 * xi * xi)
      - 1)) * ((By_2 + By_5) + By_8)))
    dg_reconstruction_Bz := (((Bz_0 + Bz_3) + Bz_6) + (xi * ((Bz_1 + Bz_4) + Bz_7)) + (((1 / 2 : Real) * ((3 * xi * xi)
      - 1)) * ((Bz_2 + Bz_5) + Bz_8)))
    dg_reconstruction_phi := (((phi_0 + phi_3) + phi_6) + (xi * ((phi_1 + phi_4) + phi_7)) + (((1 / 2 : Real) * ((3 * xi
      * xi) - 1)) * ((phi_2 + phi_5) + phi_8)))
    dg_reconstruction_psi := (((psi_0 + psi_3) + psi_6) + (xi * ((psi_1 + psi_4) + psi_7)) + (((1 / 2 : Real) * ((3 * xi
      * xi) - 1)) * ((psi_2 + psi_5) + psi_8)))
  }

noncomputable def leftModalReconstruction (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction2D :=
  {
    xModalReconstruction := xLeftModalReconstructionExprs xi eta C P U_DG
    yModalReconstruction := yLeftModalReconstructionExprs xi eta C P U_DG
  }

noncomputable def rightModalReconstruction (xi : Real) (eta : Real) (C : Coordinates) (P : Parameters)
    (U_DG : ModalState) : ModalReconstruction2D :=
  {
    xModalReconstruction := xRightModalReconstructionExprs xi eta C P U_DG
    yModalReconstruction := yRightModalReconstructionExprs xi eta C P U_DG
  }

theorem xLeftModalReconstructionConsistent (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_Ex_0 := U.Ex
        dg_state_Ex_1 := 0
        dg_state_Ex_2 := 0
        dg_state_Ex_3 := 0
        dg_state_Ex_4 := 0
        dg_state_Ex_5 := 0
        dg_state_Ex_6 := 0
        dg_state_Ex_7 := 0
        dg_state_Ex_8 := 0
        dg_state_Ey_0 := U.Ey
        dg_state_Ey_1 := 0
        dg_state_Ey_2 := 0
        dg_state_Ey_3 := 0
        dg_state_Ey_4 := 0
        dg_state_Ey_5 := 0
        dg_state_Ey_6 := 0
        dg_state_Ey_7 := 0
        dg_state_Ey_8 := 0
        dg_state_Ez_0 := U.Ez
        dg_state_Ez_1 := 0
        dg_state_Ez_2 := 0
        dg_state_Ez_3 := 0
        dg_state_Ez_4 := 0
        dg_state_Ez_5 := 0
        dg_state_Ez_6 := 0
        dg_state_Ez_7 := 0
        dg_state_Ez_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := 0
        dg_state_phi_2 := 0
        dg_state_phi_3 := 0
        dg_state_phi_4 := 0
        dg_state_phi_5 := 0
        dg_state_phi_6 := 0
        dg_state_phi_7 := 0
        dg_state_phi_8 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := 0
        dg_state_psi_2 := 0
        dg_state_psi_3 := 0
        dg_state_psi_4 := 0
        dg_state_psi_5 := 0
        dg_state_psi_6 := 0
        dg_state_psi_7 := 0
        dg_state_psi_8 := 0
      }
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ex) = U.Ex ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ey) = U.Ey ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ez) = U.Ez ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_phi) = U.phi ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_psi) = U.psi := by
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem yLeftModalReconstructionConsistent (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_Ex_0 := U.Ex
        dg_state_Ex_1 := 0
        dg_state_Ex_2 := 0
        dg_state_Ex_3 := 0
        dg_state_Ex_4 := 0
        dg_state_Ex_5 := 0
        dg_state_Ex_6 := 0
        dg_state_Ex_7 := 0
        dg_state_Ex_8 := 0
        dg_state_Ey_0 := U.Ey
        dg_state_Ey_1 := 0
        dg_state_Ey_2 := 0
        dg_state_Ey_3 := 0
        dg_state_Ey_4 := 0
        dg_state_Ey_5 := 0
        dg_state_Ey_6 := 0
        dg_state_Ey_7 := 0
        dg_state_Ey_8 := 0
        dg_state_Ez_0 := U.Ez
        dg_state_Ez_1 := 0
        dg_state_Ez_2 := 0
        dg_state_Ez_3 := 0
        dg_state_Ez_4 := 0
        dg_state_Ez_5 := 0
        dg_state_Ez_6 := 0
        dg_state_Ez_7 := 0
        dg_state_Ez_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := 0
        dg_state_phi_2 := 0
        dg_state_phi_3 := 0
        dg_state_phi_4 := 0
        dg_state_phi_5 := 0
        dg_state_phi_6 := 0
        dg_state_phi_7 := 0
        dg_state_phi_8 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := 0
        dg_state_psi_2 := 0
        dg_state_psi_3 := 0
        dg_state_psi_4 := 0
        dg_state_psi_5 := 0
        dg_state_psi_6 := 0
        dg_state_psi_7 := 0
        dg_state_psi_8 := 0
      }
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ex) = U.Ex ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ey) = U.Ey ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ez) = U.Ez ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_phi) = U.phi ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_psi) = U.psi := by
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem xRightModalReconstructionConsistent (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_Ex_0 := U.Ex
        dg_state_Ex_1 := 0
        dg_state_Ex_2 := 0
        dg_state_Ex_3 := 0
        dg_state_Ex_4 := 0
        dg_state_Ex_5 := 0
        dg_state_Ex_6 := 0
        dg_state_Ex_7 := 0
        dg_state_Ex_8 := 0
        dg_state_Ey_0 := U.Ey
        dg_state_Ey_1 := 0
        dg_state_Ey_2 := 0
        dg_state_Ey_3 := 0
        dg_state_Ey_4 := 0
        dg_state_Ey_5 := 0
        dg_state_Ey_6 := 0
        dg_state_Ey_7 := 0
        dg_state_Ey_8 := 0
        dg_state_Ez_0 := U.Ez
        dg_state_Ez_1 := 0
        dg_state_Ez_2 := 0
        dg_state_Ez_3 := 0
        dg_state_Ez_4 := 0
        dg_state_Ez_5 := 0
        dg_state_Ez_6 := 0
        dg_state_Ez_7 := 0
        dg_state_Ez_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := 0
        dg_state_phi_2 := 0
        dg_state_phi_3 := 0
        dg_state_phi_4 := 0
        dg_state_phi_5 := 0
        dg_state_phi_6 := 0
        dg_state_phi_7 := 0
        dg_state_phi_8 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := 0
        dg_state_psi_2 := 0
        dg_state_psi_3 := 0
        dg_state_psi_4 := 0
        dg_state_psi_5 := 0
        dg_state_psi_6 := 0
        dg_state_psi_7 := 0
        dg_state_psi_8 := 0
      }
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ex) = U.Ex ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ey) = U.Ey ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ez) = U.Ez ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_phi) = U.phi ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_psi) = U.psi := by
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem yRightModalReconstructionConsistent (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_Ex_0 := U.Ex
        dg_state_Ex_1 := 0
        dg_state_Ex_2 := 0
        dg_state_Ex_3 := 0
        dg_state_Ex_4 := 0
        dg_state_Ex_5 := 0
        dg_state_Ex_6 := 0
        dg_state_Ex_7 := 0
        dg_state_Ex_8 := 0
        dg_state_Ey_0 := U.Ey
        dg_state_Ey_1 := 0
        dg_state_Ey_2 := 0
        dg_state_Ey_3 := 0
        dg_state_Ey_4 := 0
        dg_state_Ey_5 := 0
        dg_state_Ey_6 := 0
        dg_state_Ey_7 := 0
        dg_state_Ey_8 := 0
        dg_state_Ez_0 := U.Ez
        dg_state_Ez_1 := 0
        dg_state_Ez_2 := 0
        dg_state_Ez_3 := 0
        dg_state_Ez_4 := 0
        dg_state_Ez_5 := 0
        dg_state_Ez_6 := 0
        dg_state_Ez_7 := 0
        dg_state_Ez_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := 0
        dg_state_phi_2 := 0
        dg_state_phi_3 := 0
        dg_state_phi_4 := 0
        dg_state_phi_5 := 0
        dg_state_phi_6 := 0
        dg_state_phi_7 := 0
        dg_state_phi_8 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := 0
        dg_state_psi_2 := 0
        dg_state_psi_3 := 0
        dg_state_psi_4 := 0
        dg_state_psi_5 := 0
        dg_state_psi_6 := 0
        dg_state_psi_7 := 0
        dg_state_psi_8 := 0
      }
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ex) = U.Ex ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ey) = U.Ey ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ez) = U.Ez ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_phi) = U.phi ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_psi) = U.psi := by
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem xLeftModalReconstructionLinearityPreservation (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_Ex_0 := U.Ex
        dg_state_Ex_1 := D
        dg_state_Ex_2 := 0
        dg_state_Ex_3 := 0
        dg_state_Ex_4 := 0
        dg_state_Ex_5 := 0
        dg_state_Ex_6 := 0
        dg_state_Ex_7 := 0
        dg_state_Ex_8 := 0
        dg_state_Ey_0 := U.Ey
        dg_state_Ey_1 := D
        dg_state_Ey_2 := 0
        dg_state_Ey_3 := 0
        dg_state_Ey_4 := 0
        dg_state_Ey_5 := 0
        dg_state_Ey_6 := 0
        dg_state_Ey_7 := 0
        dg_state_Ey_8 := 0
        dg_state_Ez_0 := U.Ez
        dg_state_Ez_1 := D
        dg_state_Ez_2 := 0
        dg_state_Ez_3 := 0
        dg_state_Ez_4 := 0
        dg_state_Ez_5 := 0
        dg_state_Ez_6 := 0
        dg_state_Ez_7 := 0
        dg_state_Ez_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := D
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := D
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := D
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := D
        dg_state_phi_2 := 0
        dg_state_phi_3 := 0
        dg_state_phi_4 := 0
        dg_state_phi_5 := 0
        dg_state_phi_6 := 0
        dg_state_phi_7 := 0
        dg_state_phi_8 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := D
        dg_state_psi_2 := 0
        dg_state_psi_3 := 0
        dg_state_psi_4 := 0
        dg_state_psi_5 := 0
        dg_state_psi_6 := 0
        dg_state_psi_7 := 0
        dg_state_psi_8 := 0
      }
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ex) = U.Ex - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ey) = U.Ey - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ez) = U.Ez - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_phi) = U.phi - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_psi) = U.psi - D := by
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [xLeftModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem yLeftModalReconstructionLinearityPreservation (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_Ex_0 := U.Ex
        dg_state_Ex_1 := 0
        dg_state_Ex_2 := 0
        dg_state_Ex_3 := D
        dg_state_Ex_4 := 0
        dg_state_Ex_5 := 0
        dg_state_Ex_6 := 0
        dg_state_Ex_7 := 0
        dg_state_Ex_8 := 0
        dg_state_Ey_0 := U.Ey
        dg_state_Ey_1 := 0
        dg_state_Ey_2 := 0
        dg_state_Ey_3 := D
        dg_state_Ey_4 := 0
        dg_state_Ey_5 := 0
        dg_state_Ey_6 := 0
        dg_state_Ey_7 := 0
        dg_state_Ey_8 := 0
        dg_state_Ez_0 := U.Ez
        dg_state_Ez_1 := 0
        dg_state_Ez_2 := 0
        dg_state_Ez_3 := D
        dg_state_Ez_4 := 0
        dg_state_Ez_5 := 0
        dg_state_Ez_6 := 0
        dg_state_Ez_7 := 0
        dg_state_Ez_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := D
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := D
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := D
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := 0
        dg_state_phi_2 := 0
        dg_state_phi_3 := D
        dg_state_phi_4 := 0
        dg_state_phi_5 := 0
        dg_state_phi_6 := 0
        dg_state_phi_7 := 0
        dg_state_phi_8 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := 0
        dg_state_psi_2 := 0
        dg_state_psi_3 := D
        dg_state_psi_4 := 0
        dg_state_psi_5 := 0
        dg_state_psi_6 := 0
        dg_state_psi_7 := 0
        dg_state_psi_8 := 0
      }
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ex) = U.Ex - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ey) = U.Ey - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ez) = U.Ez - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_phi) = U.phi - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_psi) = U.psi - D := by
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [yLeftModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem xRightModalReconstructionLinearityPreservation (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_Ex_0 := U.Ex
        dg_state_Ex_1 := D
        dg_state_Ex_2 := 0
        dg_state_Ex_3 := 0
        dg_state_Ex_4 := 0
        dg_state_Ex_5 := 0
        dg_state_Ex_6 := 0
        dg_state_Ex_7 := 0
        dg_state_Ex_8 := 0
        dg_state_Ey_0 := U.Ey
        dg_state_Ey_1 := D
        dg_state_Ey_2 := 0
        dg_state_Ey_3 := 0
        dg_state_Ey_4 := 0
        dg_state_Ey_5 := 0
        dg_state_Ey_6 := 0
        dg_state_Ey_7 := 0
        dg_state_Ey_8 := 0
        dg_state_Ez_0 := U.Ez
        dg_state_Ez_1 := D
        dg_state_Ez_2 := 0
        dg_state_Ez_3 := 0
        dg_state_Ez_4 := 0
        dg_state_Ez_5 := 0
        dg_state_Ez_6 := 0
        dg_state_Ez_7 := 0
        dg_state_Ez_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := D
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := D
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := D
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := D
        dg_state_phi_2 := 0
        dg_state_phi_3 := 0
        dg_state_phi_4 := 0
        dg_state_phi_5 := 0
        dg_state_phi_6 := 0
        dg_state_phi_7 := 0
        dg_state_phi_8 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := D
        dg_state_psi_2 := 0
        dg_state_psi_3 := 0
        dg_state_psi_4 := 0
        dg_state_psi_5 := 0
        dg_state_psi_6 := 0
        dg_state_psi_7 := 0
        dg_state_psi_8 := 0
      }
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ex) = U.Ex + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ey) = U.Ey + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ez) = U.Ez + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_phi) = U.phi + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_psi) = U.psi + D := by
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [xRightModalReconstructionExprs] <;> ring_nf <;> field_simp

theorem yRightModalReconstructionLinearityPreservation (xi : Real) (eta : Real) (C : Coordinates) (U : State)
    (P : Parameters) (D : Real):
    let U_DG : ModalState :=
      {
        dg_state_Ex_0 := U.Ex
        dg_state_Ex_1 := 0
        dg_state_Ex_2 := 0
        dg_state_Ex_3 := D
        dg_state_Ex_4 := 0
        dg_state_Ex_5 := 0
        dg_state_Ex_6 := 0
        dg_state_Ex_7 := 0
        dg_state_Ex_8 := 0
        dg_state_Ey_0 := U.Ey
        dg_state_Ey_1 := 0
        dg_state_Ey_2 := 0
        dg_state_Ey_3 := D
        dg_state_Ey_4 := 0
        dg_state_Ey_5 := 0
        dg_state_Ey_6 := 0
        dg_state_Ey_7 := 0
        dg_state_Ey_8 := 0
        dg_state_Ez_0 := U.Ez
        dg_state_Ez_1 := 0
        dg_state_Ez_2 := 0
        dg_state_Ez_3 := D
        dg_state_Ez_4 := 0
        dg_state_Ez_5 := 0
        dg_state_Ez_6 := 0
        dg_state_Ez_7 := 0
        dg_state_Ez_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := D
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := D
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := D
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := 0
        dg_state_phi_2 := 0
        dg_state_phi_3 := D
        dg_state_phi_4 := 0
        dg_state_phi_5 := 0
        dg_state_phi_6 := 0
        dg_state_phi_7 := 0
        dg_state_phi_8 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := 0
        dg_state_psi_2 := 0
        dg_state_psi_3 := D
        dg_state_psi_4 := 0
        dg_state_psi_5 := 0
        dg_state_psi_6 := 0
        dg_state_psi_7 := 0
        dg_state_psi_8 := 0
      }
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ex) = U.Ex + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ey) = U.Ey + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ez) = U.Ez + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_phi) = U.phi + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_psi) = U.psi + D := by
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp
  . simp [yRightModalReconstructionExprs] <;> ring_nf <;> field_simp

structure VolumeIntegral where
  dg_volume_integral_Ex_0 : Real
  dg_volume_integral_Ex_1 : Real
  dg_volume_integral_Ex_2 : Real
  dg_volume_integral_Ex_3 : Real
  dg_volume_integral_Ex_4 : Real
  dg_volume_integral_Ex_5 : Real
  dg_volume_integral_Ex_6 : Real
  dg_volume_integral_Ex_7 : Real
  dg_volume_integral_Ex_8 : Real
  dg_volume_integral_Ey_0 : Real
  dg_volume_integral_Ey_1 : Real
  dg_volume_integral_Ey_2 : Real
  dg_volume_integral_Ey_3 : Real
  dg_volume_integral_Ey_4 : Real
  dg_volume_integral_Ey_5 : Real
  dg_volume_integral_Ey_6 : Real
  dg_volume_integral_Ey_7 : Real
  dg_volume_integral_Ey_8 : Real
  dg_volume_integral_Ez_0 : Real
  dg_volume_integral_Ez_1 : Real
  dg_volume_integral_Ez_2 : Real
  dg_volume_integral_Ez_3 : Real
  dg_volume_integral_Ez_4 : Real
  dg_volume_integral_Ez_5 : Real
  dg_volume_integral_Ez_6 : Real
  dg_volume_integral_Ez_7 : Real
  dg_volume_integral_Ez_8 : Real
  dg_volume_integral_Bx_0 : Real
  dg_volume_integral_Bx_1 : Real
  dg_volume_integral_Bx_2 : Real
  dg_volume_integral_Bx_3 : Real
  dg_volume_integral_Bx_4 : Real
  dg_volume_integral_Bx_5 : Real
  dg_volume_integral_Bx_6 : Real
  dg_volume_integral_Bx_7 : Real
  dg_volume_integral_Bx_8 : Real
  dg_volume_integral_By_0 : Real
  dg_volume_integral_By_1 : Real
  dg_volume_integral_By_2 : Real
  dg_volume_integral_By_3 : Real
  dg_volume_integral_By_4 : Real
  dg_volume_integral_By_5 : Real
  dg_volume_integral_By_6 : Real
  dg_volume_integral_By_7 : Real
  dg_volume_integral_By_8 : Real
  dg_volume_integral_Bz_0 : Real
  dg_volume_integral_Bz_1 : Real
  dg_volume_integral_Bz_2 : Real
  dg_volume_integral_Bz_3 : Real
  dg_volume_integral_Bz_4 : Real
  dg_volume_integral_Bz_5 : Real
  dg_volume_integral_Bz_6 : Real
  dg_volume_integral_Bz_7 : Real
  dg_volume_integral_Bz_8 : Real
  dg_volume_integral_phi_0 : Real
  dg_volume_integral_phi_1 : Real
  dg_volume_integral_phi_2 : Real
  dg_volume_integral_phi_3 : Real
  dg_volume_integral_phi_4 : Real
  dg_volume_integral_phi_5 : Real
  dg_volume_integral_phi_6 : Real
  dg_volume_integral_phi_7 : Real
  dg_volume_integral_phi_8 : Real
  dg_volume_integral_psi_0 : Real
  dg_volume_integral_psi_1 : Real
  dg_volume_integral_psi_2 : Real
  dg_volume_integral_psi_3 : Real
  dg_volume_integral_psi_4 : Real
  dg_volume_integral_psi_5 : Real
  dg_volume_integral_psi_6 : Real
  dg_volume_integral_psi_7 : Real
  dg_volume_integral_psi_8 : Real

structure VolumeIntegral2D where
  xVolumeIntegral : VolumeIntegral
  yVolumeIntegral : VolumeIntegral

noncomputable def xVolumeIntegralExprs  (C : Coordinates) (P : Parameters) (U_DG : ModalState) : VolumeIntegral :=
  let x := C.x
  let y := C.y
  let Ex_0 := U_DG.dg_state_Ex_0
  let Ex_1 := U_DG.dg_state_Ex_1
  let Ex_2 := U_DG.dg_state_Ex_2
  let Ex_3 := U_DG.dg_state_Ex_3
  let Ex_4 := U_DG.dg_state_Ex_4
  let Ex_5 := U_DG.dg_state_Ex_5
  let Ex_6 := U_DG.dg_state_Ex_6
  let Ex_7 := U_DG.dg_state_Ex_7
  let Ex_8 := U_DG.dg_state_Ex_8
  let Ey_0 := U_DG.dg_state_Ey_0
  let Ey_1 := U_DG.dg_state_Ey_1
  let Ey_2 := U_DG.dg_state_Ey_2
  let Ey_3 := U_DG.dg_state_Ey_3
  let Ey_4 := U_DG.dg_state_Ey_4
  let Ey_5 := U_DG.dg_state_Ey_5
  let Ey_6 := U_DG.dg_state_Ey_6
  let Ey_7 := U_DG.dg_state_Ey_7
  let Ey_8 := U_DG.dg_state_Ey_8
  let Ez_0 := U_DG.dg_state_Ez_0
  let Ez_1 := U_DG.dg_state_Ez_1
  let Ez_2 := U_DG.dg_state_Ez_2
  let Ez_3 := U_DG.dg_state_Ez_3
  let Ez_4 := U_DG.dg_state_Ez_4
  let Ez_5 := U_DG.dg_state_Ez_5
  let Ez_6 := U_DG.dg_state_Ez_6
  let Ez_7 := U_DG.dg_state_Ez_7
  let Ez_8 := U_DG.dg_state_Ez_8
  let Bx_0 := U_DG.dg_state_Bx_0
  let Bx_1 := U_DG.dg_state_Bx_1
  let Bx_2 := U_DG.dg_state_Bx_2
  let Bx_3 := U_DG.dg_state_Bx_3
  let Bx_4 := U_DG.dg_state_Bx_4
  let Bx_5 := U_DG.dg_state_Bx_5
  let Bx_6 := U_DG.dg_state_Bx_6
  let Bx_7 := U_DG.dg_state_Bx_7
  let Bx_8 := U_DG.dg_state_Bx_8
  let By_0 := U_DG.dg_state_By_0
  let By_1 := U_DG.dg_state_By_1
  let By_2 := U_DG.dg_state_By_2
  let By_3 := U_DG.dg_state_By_3
  let By_4 := U_DG.dg_state_By_4
  let By_5 := U_DG.dg_state_By_5
  let By_6 := U_DG.dg_state_By_6
  let By_7 := U_DG.dg_state_By_7
  let By_8 := U_DG.dg_state_By_8
  let Bz_0 := U_DG.dg_state_Bz_0
  let Bz_1 := U_DG.dg_state_Bz_1
  let Bz_2 := U_DG.dg_state_Bz_2
  let Bz_3 := U_DG.dg_state_Bz_3
  let Bz_4 := U_DG.dg_state_Bz_4
  let Bz_5 := U_DG.dg_state_Bz_5
  let Bz_6 := U_DG.dg_state_Bz_6
  let Bz_7 := U_DG.dg_state_Bz_7
  let Bz_8 := U_DG.dg_state_Bz_8
  let phi_0 := U_DG.dg_state_phi_0
  let phi_1 := U_DG.dg_state_phi_1
  let phi_2 := U_DG.dg_state_phi_2
  let phi_3 := U_DG.dg_state_phi_3
  let phi_4 := U_DG.dg_state_phi_4
  let phi_5 := U_DG.dg_state_phi_5
  let phi_6 := U_DG.dg_state_phi_6
  let phi_7 := U_DG.dg_state_phi_7
  let phi_8 := U_DG.dg_state_phi_8
  let psi_0 := U_DG.dg_state_psi_0
  let psi_1 := U_DG.dg_state_psi_1
  let psi_2 := U_DG.dg_state_psi_2
  let psi_3 := U_DG.dg_state_psi_3
  let psi_4 := U_DG.dg_state_psi_4
  let psi_5 := U_DG.dg_state_psi_5
  let psi_6 := U_DG.dg_state_psi_6
  let psi_7 := U_DG.dg_state_psi_7
  let psi_8 := U_DG.dg_state_psi_8
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let expr1 := (c * c)
  let expr2 := (4 * (expr1 * (chi * phi_0)))
  let expr3 := (expr1 * Bz_0)
  let expr4 := (4 * (gamma * psi_0))
  let expr5 := (expr1 * (chi * phi_1))
  let expr6 := (expr1 * Bz_1)
  let expr7 := (gamma * psi_1)
  let expr8 := (4 / 3)
  let expr9 := (expr1 * (chi * phi_3))
  let expr10 := (expr1 * Bz_3)
  let expr11 := (gamma * psi_3)
  let expr12 := (expr8 * (expr1 * (chi * phi_4)))
  let expr13 := (expr1 * Bz_4)
  let expr14 := (expr8 * (gamma * psi_4))
  let expr15 := (4 / 5)
  {
    dg_volume_integral_Ex_0 := 0
    dg_volume_integral_Ex_1 := expr2
    dg_volume_integral_Ex_2 := (4 * expr5)
    dg_volume_integral_Ex_3 := 0
    dg_volume_integral_Ex_4 := (expr8 * expr9)
    dg_volume_integral_Ex_5 := expr12
    dg_volume_integral_Ex_6 := 0
    dg_volume_integral_Ex_7 := (expr15 * (expr1 * (chi * phi_6)))
    dg_volume_integral_Ex_8 := (expr15 * (expr1 * (chi * phi_7)))
    dg_volume_integral_Ey_0 := 0
    dg_volume_integral_Ey_1 := (4 * expr3)
    dg_volume_integral_Ey_2 := (4 * expr6)
    dg_volume_integral_Ey_3 := 0
    dg_volume_integral_Ey_4 := (expr8 * expr10)
    dg_volume_integral_Ey_5 := (expr8 * expr13)
    dg_volume_integral_Ey_6 := 0
    dg_volume_integral_Ey_7 := (expr15 * (expr1 * Bz_6))
    dg_volume_integral_Ey_8 := (expr15 * (expr1 * Bz_7))
    dg_volume_integral_Ez_0 := 0
    dg_volume_integral_Ez_1 := (4 * (-((expr1 * By_0))))
    dg_volume_integral_Ez_2 := (4 * (-((expr1 * By_1))))
    dg_volume_integral_Ez_3 := 0
    dg_volume_integral_Ez_4 := (expr8 * (-((expr1 * By_3))))
    dg_volume_integral_Ez_5 := (expr8 * (-((expr1 * By_4))))
    dg_volume_integral_Ez_6 := 0
    dg_volume_integral_Ez_7 := (expr15 * (-((expr1 * By_6))))
    dg_volume_integral_Ez_8 := (expr15 * (-((expr1 * By_7))))
    dg_volume_integral_Bx_0 := 0
    dg_volume_integral_Bx_1 := expr4
    dg_volume_integral_Bx_2 := (4 * expr7)
    dg_volume_integral_Bx_3 := 0
    dg_volume_integral_Bx_4 := (expr8 * expr11)
    dg_volume_integral_Bx_5 := expr14
    dg_volume_integral_Bx_6 := 0
    dg_volume_integral_Bx_7 := (expr15 * (gamma * psi_6))
    dg_volume_integral_Bx_8 := (expr15 * (gamma * psi_7))
    dg_volume_integral_By_0 := 0
    dg_volume_integral_By_1 := (4 * (-(Ez_0)))
    dg_volume_integral_By_2 := (4 * (-(Ez_1)))
    dg_volume_integral_By_3 := 0
    dg_volume_integral_By_4 := (expr8 * (-(Ez_3)))
    dg_volume_integral_By_5 := (expr8 * (-(Ez_4)))
    dg_volume_integral_By_6 := 0
    dg_volume_integral_By_7 := (expr15 * (-(Ez_6)))
    dg_volume_integral_By_8 := (expr15 * (-(Ez_7)))
    dg_volume_integral_Bz_0 := 0
    dg_volume_integral_Bz_1 := (4 * Ey_0)
    dg_volume_integral_Bz_2 := (4 * Ey_1)
    dg_volume_integral_Bz_3 := 0
    dg_volume_integral_Bz_4 := (expr8 * Ey_3)
    dg_volume_integral_Bz_5 := (expr8 * Ey_4)
    dg_volume_integral_Bz_6 := 0
    dg_volume_integral_Bz_7 := (expr15 * Ey_6)
    dg_volume_integral_Bz_8 := (expr15 * Ey_7)
    dg_volume_integral_phi_0 := 0
    dg_volume_integral_phi_1 := (4 * (chi * Ex_0))
    dg_volume_integral_phi_2 := (4 * (chi * Ex_1))
    dg_volume_integral_phi_3 := 0
    dg_volume_integral_phi_4 := (expr8 * (chi * Ex_3))
    dg_volume_integral_phi_5 := (expr8 * (chi * Ex_4))
    dg_volume_integral_phi_6 := 0
    dg_volume_integral_phi_7 := (expr15 * (chi * Ex_6))
    dg_volume_integral_phi_8 := (expr15 * (chi * Ex_7))
    dg_volume_integral_psi_0 := 0
    dg_volume_integral_psi_1 := (4 * (expr1 * (gamma * Bx_0)))
    dg_volume_integral_psi_2 := (4 * (expr1 * (gamma * Bx_1)))
    dg_volume_integral_psi_3 := 0
    dg_volume_integral_psi_4 := (expr8 * (expr1 * (gamma * Bx_3)))
    dg_volume_integral_psi_5 := (expr8 * (expr1 * (gamma * Bx_4)))
    dg_volume_integral_psi_6 := 0
    dg_volume_integral_psi_7 := (expr15 * (expr1 * (gamma * Bx_6)))
    dg_volume_integral_psi_8 := (expr15 * (expr1 * (gamma * Bx_7)))
  }

noncomputable def yVolumeIntegralExprs  (C : Coordinates) (P : Parameters) (U_DG : ModalState) : VolumeIntegral :=
  let x := C.x
  let y := C.y
  let Ex_0 := U_DG.dg_state_Ex_0
  let Ex_1 := U_DG.dg_state_Ex_1
  let Ex_2 := U_DG.dg_state_Ex_2
  let Ex_3 := U_DG.dg_state_Ex_3
  let Ex_4 := U_DG.dg_state_Ex_4
  let Ex_5 := U_DG.dg_state_Ex_5
  let Ex_6 := U_DG.dg_state_Ex_6
  let Ex_7 := U_DG.dg_state_Ex_7
  let Ex_8 := U_DG.dg_state_Ex_8
  let Ey_0 := U_DG.dg_state_Ey_0
  let Ey_1 := U_DG.dg_state_Ey_1
  let Ey_2 := U_DG.dg_state_Ey_2
  let Ey_3 := U_DG.dg_state_Ey_3
  let Ey_4 := U_DG.dg_state_Ey_4
  let Ey_5 := U_DG.dg_state_Ey_5
  let Ey_6 := U_DG.dg_state_Ey_6
  let Ey_7 := U_DG.dg_state_Ey_7
  let Ey_8 := U_DG.dg_state_Ey_8
  let Ez_0 := U_DG.dg_state_Ez_0
  let Ez_1 := U_DG.dg_state_Ez_1
  let Ez_2 := U_DG.dg_state_Ez_2
  let Ez_3 := U_DG.dg_state_Ez_3
  let Ez_4 := U_DG.dg_state_Ez_4
  let Ez_5 := U_DG.dg_state_Ez_5
  let Ez_6 := U_DG.dg_state_Ez_6
  let Ez_7 := U_DG.dg_state_Ez_7
  let Ez_8 := U_DG.dg_state_Ez_8
  let Bx_0 := U_DG.dg_state_Bx_0
  let Bx_1 := U_DG.dg_state_Bx_1
  let Bx_2 := U_DG.dg_state_Bx_2
  let Bx_3 := U_DG.dg_state_Bx_3
  let Bx_4 := U_DG.dg_state_Bx_4
  let Bx_5 := U_DG.dg_state_Bx_5
  let Bx_6 := U_DG.dg_state_Bx_6
  let Bx_7 := U_DG.dg_state_Bx_7
  let Bx_8 := U_DG.dg_state_Bx_8
  let By_0 := U_DG.dg_state_By_0
  let By_1 := U_DG.dg_state_By_1
  let By_2 := U_DG.dg_state_By_2
  let By_3 := U_DG.dg_state_By_3
  let By_4 := U_DG.dg_state_By_4
  let By_5 := U_DG.dg_state_By_5
  let By_6 := U_DG.dg_state_By_6
  let By_7 := U_DG.dg_state_By_7
  let By_8 := U_DG.dg_state_By_8
  let Bz_0 := U_DG.dg_state_Bz_0
  let Bz_1 := U_DG.dg_state_Bz_1
  let Bz_2 := U_DG.dg_state_Bz_2
  let Bz_3 := U_DG.dg_state_Bz_3
  let Bz_4 := U_DG.dg_state_Bz_4
  let Bz_5 := U_DG.dg_state_Bz_5
  let Bz_6 := U_DG.dg_state_Bz_6
  let Bz_7 := U_DG.dg_state_Bz_7
  let Bz_8 := U_DG.dg_state_Bz_8
  let phi_0 := U_DG.dg_state_phi_0
  let phi_1 := U_DG.dg_state_phi_1
  let phi_2 := U_DG.dg_state_phi_2
  let phi_3 := U_DG.dg_state_phi_3
  let phi_4 := U_DG.dg_state_phi_4
  let phi_5 := U_DG.dg_state_phi_5
  let phi_6 := U_DG.dg_state_phi_6
  let phi_7 := U_DG.dg_state_phi_7
  let phi_8 := U_DG.dg_state_phi_8
  let psi_0 := U_DG.dg_state_psi_0
  let psi_1 := U_DG.dg_state_psi_1
  let psi_2 := U_DG.dg_state_psi_2
  let psi_3 := U_DG.dg_state_psi_3
  let psi_4 := U_DG.dg_state_psi_4
  let psi_5 := U_DG.dg_state_psi_5
  let psi_6 := U_DG.dg_state_psi_6
  let psi_7 := U_DG.dg_state_psi_7
  let psi_8 := U_DG.dg_state_psi_8
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  let expr1 := (c * c)
  let expr2 := (4 * (expr1 * (chi * phi_0)))
  let expr3 := (expr1 * Bz_0)
  let expr4 := (4 * (gamma * psi_0))
  let expr5 := (expr1 * (chi * phi_1))
  let expr6 := (expr1 * Bz_1)
  let expr7 := (gamma * psi_1)
  let expr8 := (4 / 3)
  let expr9 := (expr1 * (chi * phi_3))
  let expr10 := (expr1 * Bz_3)
  let expr11 := (gamma * psi_3)
  let expr12 := (expr8 * (expr1 * (chi * phi_4)))
  let expr13 := (expr1 * Bz_4)
  let expr14 := (expr8 * (gamma * psi_4))
  let expr15 := (4 / 5)
  {
    dg_volume_integral_Ex_0 := 0
    dg_volume_integral_Ex_1 := 0
    dg_volume_integral_Ex_2 := 0
    dg_volume_integral_Ex_3 := (4 * (-(expr3)))
    dg_volume_integral_Ex_4 := (expr8 * (-(expr6)))
    dg_volume_integral_Ex_5 := (expr15 * (-((expr1 * Bz_2))))
    dg_volume_integral_Ex_6 := (4 * (-(expr10)))
    dg_volume_integral_Ex_7 := (expr8 * (-(expr13)))
    dg_volume_integral_Ex_8 := (expr15 * (-((expr1 * Bz_5))))
    dg_volume_integral_Ey_0 := 0
    dg_volume_integral_Ey_1 := 0
    dg_volume_integral_Ey_2 := 0
    dg_volume_integral_Ey_3 := expr2
    dg_volume_integral_Ey_4 := (expr8 * expr5)
    dg_volume_integral_Ey_5 := (expr15 * (expr1 * (chi * phi_2)))
    dg_volume_integral_Ey_6 := (4 * expr9)
    dg_volume_integral_Ey_7 := expr12
    dg_volume_integral_Ey_8 := (expr15 * (expr1 * (chi * phi_5)))
    dg_volume_integral_Ez_0 := 0
    dg_volume_integral_Ez_1 := 0
    dg_volume_integral_Ez_2 := 0
    dg_volume_integral_Ez_3 := (4 * (expr1 * Bx_0))
    dg_volume_integral_Ez_4 := (expr8 * (expr1 * Bx_1))
    dg_volume_integral_Ez_5 := (expr15 * (expr1 * Bx_2))
    dg_volume_integral_Ez_6 := (4 * (expr1 * Bx_3))
    dg_volume_integral_Ez_7 := (expr8 * (expr1 * Bx_4))
    dg_volume_integral_Ez_8 := (expr15 * (expr1 * Bx_5))
    dg_volume_integral_Bx_0 := 0
    dg_volume_integral_Bx_1 := 0
    dg_volume_integral_Bx_2 := 0
    dg_volume_integral_Bx_3 := (4 * Ez_0)
    dg_volume_integral_Bx_4 := (expr8 * Ez_1)
    dg_volume_integral_Bx_5 := (expr15 * Ez_2)
    dg_volume_integral_Bx_6 := (4 * Ez_3)
    dg_volume_integral_Bx_7 := (expr8 * Ez_4)
    dg_volume_integral_Bx_8 := (expr15 * Ez_5)
    dg_volume_integral_By_0 := 0
    dg_volume_integral_By_1 := 0
    dg_volume_integral_By_2 := 0
    dg_volume_integral_By_3 := expr4
    dg_volume_integral_By_4 := (expr8 * expr7)
    dg_volume_integral_By_5 := (expr15 * (gamma * psi_2))
    dg_volume_integral_By_6 := (4 * expr11)
    dg_volume_integral_By_7 := expr14
    dg_volume_integral_By_8 := (expr15 * (gamma * psi_5))
    dg_volume_integral_Bz_0 := 0
    dg_volume_integral_Bz_1 := 0
    dg_volume_integral_Bz_2 := 0
    dg_volume_integral_Bz_3 := (4 * (-(Ex_0)))
    dg_volume_integral_Bz_4 := (expr8 * (-(Ex_1)))
    dg_volume_integral_Bz_5 := (expr15 * (-(Ex_2)))
    dg_volume_integral_Bz_6 := (4 * (-(Ex_3)))
    dg_volume_integral_Bz_7 := (expr8 * (-(Ex_4)))
    dg_volume_integral_Bz_8 := (expr15 * (-(Ex_5)))
    dg_volume_integral_phi_0 := 0
    dg_volume_integral_phi_1 := 0
    dg_volume_integral_phi_2 := 0
    dg_volume_integral_phi_3 := (4 * (chi * Ey_0))
    dg_volume_integral_phi_4 := (expr8 * (chi * Ey_1))
    dg_volume_integral_phi_5 := (expr15 * (chi * Ey_2))
    dg_volume_integral_phi_6 := (4 * (chi * Ey_3))
    dg_volume_integral_phi_7 := (expr8 * (chi * Ey_4))
    dg_volume_integral_phi_8 := (expr15 * (chi * Ey_5))
    dg_volume_integral_psi_0 := 0
    dg_volume_integral_psi_1 := 0
    dg_volume_integral_psi_2 := 0
    dg_volume_integral_psi_3 := (4 * (expr1 * (gamma * By_0)))
    dg_volume_integral_psi_4 := (expr8 * (expr1 * (gamma * By_1)))
    dg_volume_integral_psi_5 := (expr15 * (expr1 * (gamma * By_2)))
    dg_volume_integral_psi_6 := (4 * (expr1 * (gamma * By_3)))
    dg_volume_integral_psi_7 := (expr8 * (expr1 * (gamma * By_4)))
    dg_volume_integral_psi_8 := (expr15 * (expr1 * (gamma * By_5)))
  }

noncomputable def volumeIntegrals (C : Coordinates) (P : Parameters) (U_DG : ModalState) : VolumeIntegral2D :=
  {
    xVolumeIntegral := xVolumeIntegralExprs C P U_DG
    yVolumeIntegral := yVolumeIntegralExprs C P U_DG
  }

theorem xVolumeIntegralConsistent (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_Ex_0 := U.Ex
        dg_state_Ex_1 := 0
        dg_state_Ex_2 := 0
        dg_state_Ex_3 := 0
        dg_state_Ex_4 := 0
        dg_state_Ex_5 := 0
        dg_state_Ex_6 := 0
        dg_state_Ex_7 := 0
        dg_state_Ex_8 := 0
        dg_state_Ey_0 := U.Ey
        dg_state_Ey_1 := 0
        dg_state_Ey_2 := 0
        dg_state_Ey_3 := 0
        dg_state_Ey_4 := 0
        dg_state_Ey_5 := 0
        dg_state_Ey_6 := 0
        dg_state_Ey_7 := 0
        dg_state_Ey_8 := 0
        dg_state_Ez_0 := U.Ez
        dg_state_Ez_1 := 0
        dg_state_Ez_2 := 0
        dg_state_Ez_3 := 0
        dg_state_Ez_4 := 0
        dg_state_Ez_5 := 0
        dg_state_Ez_6 := 0
        dg_state_Ez_7 := 0
        dg_state_Ez_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := 0
        dg_state_phi_2 := 0
        dg_state_phi_3 := 0
        dg_state_phi_4 := 0
        dg_state_phi_5 := 0
        dg_state_phi_6 := 0
        dg_state_phi_7 := 0
        dg_state_phi_8 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := 0
        dg_state_psi_2 := 0
        dg_state_psi_3 := 0
        dg_state_psi_4 := 0
        dg_state_psi_5 := 0
        dg_state_psi_6 := 0
        dg_state_psi_7 := 0
        dg_state_psi_8 := 0
      }
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Ex_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Ey_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Ez_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Bx_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_By_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Bz_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_phi_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_psi_0) = 0 := by
  constructor
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp
  . simp [xVolumeIntegralExprs] <;> ring_nf <;> simp

theorem yVolumeIntegralConsistent (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_Ex_0 := U.Ex
        dg_state_Ex_1 := 0
        dg_state_Ex_2 := 0
        dg_state_Ex_3 := 0
        dg_state_Ex_4 := 0
        dg_state_Ex_5 := 0
        dg_state_Ex_6 := 0
        dg_state_Ex_7 := 0
        dg_state_Ex_8 := 0
        dg_state_Ey_0 := U.Ey
        dg_state_Ey_1 := 0
        dg_state_Ey_2 := 0
        dg_state_Ey_3 := 0
        dg_state_Ey_4 := 0
        dg_state_Ey_5 := 0
        dg_state_Ey_6 := 0
        dg_state_Ey_7 := 0
        dg_state_Ey_8 := 0
        dg_state_Ez_0 := U.Ez
        dg_state_Ez_1 := 0
        dg_state_Ez_2 := 0
        dg_state_Ez_3 := 0
        dg_state_Ez_4 := 0
        dg_state_Ez_5 := 0
        dg_state_Ez_6 := 0
        dg_state_Ez_7 := 0
        dg_state_Ez_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := 0
        dg_state_phi_2 := 0
        dg_state_phi_3 := 0
        dg_state_phi_4 := 0
        dg_state_phi_5 := 0
        dg_state_phi_6 := 0
        dg_state_phi_7 := 0
        dg_state_phi_8 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := 0
        dg_state_psi_2 := 0
        dg_state_psi_3 := 0
        dg_state_psi_4 := 0
        dg_state_psi_5 := 0
        dg_state_psi_6 := 0
        dg_state_psi_7 := 0
        dg_state_psi_8 := 0
      }
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Ex_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Ey_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Ez_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Bx_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_By_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Bz_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_phi_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_psi_0) = 0 := by
  constructor
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp
  constructor
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp
  . simp [yVolumeIntegralExprs] <;> ring_nf <;> simp

theorem xVolumeIntegralLinearityPreservation (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_Ex_0 := U.Ex
        dg_state_Ex_1 := 0
        dg_state_Ex_2 := 0
        dg_state_Ex_3 := 0
        dg_state_Ex_4 := 0
        dg_state_Ex_5 := 0
        dg_state_Ex_6 := 0
        dg_state_Ex_7 := 0
        dg_state_Ex_8 := 0
        dg_state_Ey_0 := U.Ey
        dg_state_Ey_1 := 0
        dg_state_Ey_2 := 0
        dg_state_Ey_3 := 0
        dg_state_Ey_4 := 0
        dg_state_Ey_5 := 0
        dg_state_Ey_6 := 0
        dg_state_Ey_7 := 0
        dg_state_Ey_8 := 0
        dg_state_Ez_0 := U.Ez
        dg_state_Ez_1 := 0
        dg_state_Ez_2 := 0
        dg_state_Ez_3 := 0
        dg_state_Ez_4 := 0
        dg_state_Ez_5 := 0
        dg_state_Ez_6 := 0
        dg_state_Ez_7 := 0
        dg_state_Ez_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := 0
        dg_state_phi_2 := 0
        dg_state_phi_3 := 0
        dg_state_phi_4 := 0
        dg_state_phi_5 := 0
        dg_state_phi_6 := 0
        dg_state_phi_7 := 0
        dg_state_phi_8 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := 0
        dg_state_psi_2 := 0
        dg_state_psi_3 := 0
        dg_state_psi_4 := 0
        dg_state_psi_5 := 0
        dg_state_psi_6 := 0
        dg_state_psi_7 := 0
        dg_state_psi_8 := 0
      }
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Ex_1) = 4 * (xFluxExprs C P U).flux_Ex ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Ey_1) = 4 * (xFluxExprs C P U).flux_Ey ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Ez_1) = 4 * (xFluxExprs C P U).flux_Ez ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Bx_1) = 4 * (xFluxExprs C P U).flux_Bx ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_By_1) = 4 * (xFluxExprs C P U).flux_By ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Bz_1) = 4 * (xFluxExprs C P U).flux_Bz ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_phi_1) = 4 * (xFluxExprs C P U).flux_phi ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_psi_1) = 4 * (xFluxExprs C P U).flux_psi := by
  constructor
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp
  . simp [xVolumeIntegralExprs, xFluxExprs] <;> ring_nf <;> field_simp

theorem yVolumeIntegralLinearityPreservation (C : Coordinates) (U : State)
    (P : Parameters) :
    let U_DG : ModalState :=
      {
        dg_state_Ex_0 := U.Ex
        dg_state_Ex_1 := 0
        dg_state_Ex_2 := 0
        dg_state_Ex_3 := 0
        dg_state_Ex_4 := 0
        dg_state_Ex_5 := 0
        dg_state_Ex_6 := 0
        dg_state_Ex_7 := 0
        dg_state_Ex_8 := 0
        dg_state_Ey_0 := U.Ey
        dg_state_Ey_1 := 0
        dg_state_Ey_2 := 0
        dg_state_Ey_3 := 0
        dg_state_Ey_4 := 0
        dg_state_Ey_5 := 0
        dg_state_Ey_6 := 0
        dg_state_Ey_7 := 0
        dg_state_Ey_8 := 0
        dg_state_Ez_0 := U.Ez
        dg_state_Ez_1 := 0
        dg_state_Ez_2 := 0
        dg_state_Ez_3 := 0
        dg_state_Ez_4 := 0
        dg_state_Ez_5 := 0
        dg_state_Ez_6 := 0
        dg_state_Ez_7 := 0
        dg_state_Ez_8 := 0
        dg_state_Bx_0 := U.Bx
        dg_state_Bx_1 := 0
        dg_state_Bx_2 := 0
        dg_state_Bx_3 := 0
        dg_state_Bx_4 := 0
        dg_state_Bx_5 := 0
        dg_state_Bx_6 := 0
        dg_state_Bx_7 := 0
        dg_state_Bx_8 := 0
        dg_state_By_0 := U.By
        dg_state_By_1 := 0
        dg_state_By_2 := 0
        dg_state_By_3 := 0
        dg_state_By_4 := 0
        dg_state_By_5 := 0
        dg_state_By_6 := 0
        dg_state_By_7 := 0
        dg_state_By_8 := 0
        dg_state_Bz_0 := U.Bz
        dg_state_Bz_1 := 0
        dg_state_Bz_2 := 0
        dg_state_Bz_3 := 0
        dg_state_Bz_4 := 0
        dg_state_Bz_5 := 0
        dg_state_Bz_6 := 0
        dg_state_Bz_7 := 0
        dg_state_Bz_8 := 0
        dg_state_phi_0 := U.phi
        dg_state_phi_1 := 0
        dg_state_phi_2 := 0
        dg_state_phi_3 := 0
        dg_state_phi_4 := 0
        dg_state_phi_5 := 0
        dg_state_phi_6 := 0
        dg_state_phi_7 := 0
        dg_state_phi_8 := 0
        dg_state_psi_0 := U.psi
        dg_state_psi_1 := 0
        dg_state_psi_2 := 0
        dg_state_psi_3 := 0
        dg_state_psi_4 := 0
        dg_state_psi_5 := 0
        dg_state_psi_6 := 0
        dg_state_psi_7 := 0
        dg_state_psi_8 := 0
      }
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Ex_3) = 4 * (yFluxExprs C P U).flux_Ex ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Ey_3) = 4 * (yFluxExprs C P U).flux_Ey ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Ez_3) = 4 * (yFluxExprs C P U).flux_Ez ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Bx_3) = 4 * (yFluxExprs C P U).flux_Bx ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_By_3) = 4 * (yFluxExprs C P U).flux_By ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Bz_3) = 4 * (yFluxExprs C P U).flux_Bz ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_phi_3) = 4 * (yFluxExprs C P U).flux_phi ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_psi_3) = 4 * (yFluxExprs C P U).flux_psi := by
  constructor
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp
  constructor
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp
  . simp [yVolumeIntegralExprs, yFluxExprs] <;> ring_nf <;> field_simp

end hyperbolic_maxwell_2d_p2_modal_dg

  namespace hyperbolic_maxwell_2d_ssp_rk3

open hyperbolic_maxwell_2d

structure Stage where
  stage_Ex : Real
  stage_Ey : Real
  stage_Ez : Real
  stage_Bx : Real
  stage_By : Real
  stage_Bz : Real
  stage_phi : Real
  stage_psi : Real

structure StageFamily where
  stage1 : Stage
  stage2 : Stage
  stage3 : Stage

structure Stages2D where
  xStageFamily : StageFamily
  yStageFamily : StageFamily
  sourceStageFamily : StageFamily

noncomputable def xStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
  let y0 := C0.y
  let y1 := C1.y
  let y2 := C2.y
  let Ex0 := U0.Ex
  let Ex1 := U1.Ex
  let Ex2 := U2.Ex
  let Ey0 := U0.Ey
  let Ey1 := U1.Ey
  let Ey2 := U2.Ey
  let Ez0 := U0.Ez
  let Ez1 := U1.Ez
  let Ez2 := U2.Ez
  let Bx0 := U0.Bx
  let Bx1 := U1.Bx
  let Bx2 := U2.Bx
  let By0 := U0.By
  let By1 := U1.By
  let By2 := U2.By
  let Bz0 := U0.Bz
  let Bz1 := U1.Bz
  let Bz2 := U2.Bz
  let phi0 := U0.phi
  let phi1 := U1.phi
  let phi2 := U2.phi
  let psi0 := U0.psi
  let psi1 := U1.psi
  let psi2 := U2.psi
  let Ex0_rhs := U0_RHS.Ex
  let Ex1_rhs := U1_RHS.Ex
  let Ex2_rhs := U2_RHS.Ex
  let Ey0_rhs := U0_RHS.Ey
  let Ey1_rhs := U1_RHS.Ey
  let Ey2_rhs := U2_RHS.Ey
  let Ez0_rhs := U0_RHS.Ez
  let Ez1_rhs := U1_RHS.Ez
  let Ez2_rhs := U2_RHS.Ez
  let Bx0_rhs := U0_RHS.Bx
  let Bx1_rhs := U1_RHS.Bx
  let Bx2_rhs := U2_RHS.Bx
  let By0_rhs := U0_RHS.By
  let By1_rhs := U1_RHS.By
  let By2_rhs := U2_RHS.By
  let Bz0_rhs := U0_RHS.Bz
  let Bz1_rhs := U1_RHS.Bz
  let Bz2_rhs := U2_RHS.Bz
  let phi0_rhs := U0_RHS.phi
  let phi1_rhs := U1_RHS.phi
  let phi2_rhs := U2_RHS.phi
  let psi0_rhs := U0_RHS.psi
  let psi1_rhs := U1_RHS.psi
  let psi2_rhs := U2_RHS.psi
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  {
    stage1 :=
      {
        stage_Ex := (Ex0 + (dt * Ex0_rhs))
        stage_Ey := (Ey0 + (dt * Ey0_rhs))
        stage_Ez := (Ez0 + (dt * Ez0_rhs))
        stage_Bx := (Bx0 + (dt * Bx0_rhs))
        stage_By := (By0 + (dt * By0_rhs))
        stage_Bz := (Bz0 + (dt * Bz0_rhs))
        stage_phi := (phi0 + (dt * phi0_rhs))
        stage_psi := (psi0 + (dt * psi0_rhs))
      }
    stage2 :=
      {
        stage_Ex := (((3 / 4 : Real) * Ex0) + ((1 / 4 : Real) * (Ex1 + (dt * Ex1_rhs))))
        stage_Ey := (((3 / 4 : Real) * Ey0) + ((1 / 4 : Real) * (Ey1 + (dt * Ey1_rhs))))
        stage_Ez := (((3 / 4 : Real) * Ez0) + ((1 / 4 : Real) * (Ez1 + (dt * Ez1_rhs))))
        stage_Bx := (((3 / 4 : Real) * Bx0) + ((1 / 4 : Real) * (Bx1 + (dt * Bx1_rhs))))
        stage_By := (((3 / 4 : Real) * By0) + ((1 / 4 : Real) * (By1 + (dt * By1_rhs))))
        stage_Bz := (((3 / 4 : Real) * Bz0) + ((1 / 4 : Real) * (Bz1 + (dt * Bz1_rhs))))
        stage_phi := (((3 / 4 : Real) * phi0) + ((1 / 4 : Real) * (phi1 + (dt * phi1_rhs))))
        stage_psi := (((3 / 4 : Real) * psi0) + ((1 / 4 : Real) * (psi1 + (dt * psi1_rhs))))
      }
    stage3 :=
      {
        stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))))
        stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))))
        stage_Ez := (((1 / 3) * Ez0) + ((2 / 3) * (Ez2 + (dt * Ez2_rhs))))
        stage_Bx := (((1 / 3) * Bx0) + ((2 / 3) * (Bx2 + (dt * Bx2_rhs))))
        stage_By := (((1 / 3) * By0) + ((2 / 3) * (By2 + (dt * By2_rhs))))
        stage_Bz := (((1 / 3) * Bz0) + ((2 / 3) * (Bz2 + (dt * Bz2_rhs))))
        stage_phi := (((1 / 3) * phi0) + ((2 / 3) * (phi2 + (dt * phi2_rhs))))
        stage_psi := (((1 / 3) * psi0) + ((2 / 3) * (psi2 + (dt * psi2_rhs))))
      }
  }

noncomputable def yStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
  let y0 := C0.y
  let y1 := C1.y
  let y2 := C2.y
  let Ex0 := U0.Ex
  let Ex1 := U1.Ex
  let Ex2 := U2.Ex
  let Ey0 := U0.Ey
  let Ey1 := U1.Ey
  let Ey2 := U2.Ey
  let Ez0 := U0.Ez
  let Ez1 := U1.Ez
  let Ez2 := U2.Ez
  let Bx0 := U0.Bx
  let Bx1 := U1.Bx
  let Bx2 := U2.Bx
  let By0 := U0.By
  let By1 := U1.By
  let By2 := U2.By
  let Bz0 := U0.Bz
  let Bz1 := U1.Bz
  let Bz2 := U2.Bz
  let phi0 := U0.phi
  let phi1 := U1.phi
  let phi2 := U2.phi
  let psi0 := U0.psi
  let psi1 := U1.psi
  let psi2 := U2.psi
  let Ex0_rhs := U0_RHS.Ex
  let Ex1_rhs := U1_RHS.Ex
  let Ex2_rhs := U2_RHS.Ex
  let Ey0_rhs := U0_RHS.Ey
  let Ey1_rhs := U1_RHS.Ey
  let Ey2_rhs := U2_RHS.Ey
  let Ez0_rhs := U0_RHS.Ez
  let Ez1_rhs := U1_RHS.Ez
  let Ez2_rhs := U2_RHS.Ez
  let Bx0_rhs := U0_RHS.Bx
  let Bx1_rhs := U1_RHS.Bx
  let Bx2_rhs := U2_RHS.Bx
  let By0_rhs := U0_RHS.By
  let By1_rhs := U1_RHS.By
  let By2_rhs := U2_RHS.By
  let Bz0_rhs := U0_RHS.Bz
  let Bz1_rhs := U1_RHS.Bz
  let Bz2_rhs := U2_RHS.Bz
  let phi0_rhs := U0_RHS.phi
  let phi1_rhs := U1_RHS.phi
  let phi2_rhs := U2_RHS.phi
  let psi0_rhs := U0_RHS.psi
  let psi1_rhs := U1_RHS.psi
  let psi2_rhs := U2_RHS.psi
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  {
    stage1 :=
      {
        stage_Ex := (Ex0 + (dt * Ex0_rhs))
        stage_Ey := (Ey0 + (dt * Ey0_rhs))
        stage_Ez := (Ez0 + (dt * Ez0_rhs))
        stage_Bx := (Bx0 + (dt * Bx0_rhs))
        stage_By := (By0 + (dt * By0_rhs))
        stage_Bz := (Bz0 + (dt * Bz0_rhs))
        stage_phi := (phi0 + (dt * phi0_rhs))
        stage_psi := (psi0 + (dt * psi0_rhs))
      }
    stage2 :=
      {
        stage_Ex := (((3 / 4 : Real) * Ex0) + ((1 / 4 : Real) * (Ex1 + (dt * Ex1_rhs))))
        stage_Ey := (((3 / 4 : Real) * Ey0) + ((1 / 4 : Real) * (Ey1 + (dt * Ey1_rhs))))
        stage_Ez := (((3 / 4 : Real) * Ez0) + ((1 / 4 : Real) * (Ez1 + (dt * Ez1_rhs))))
        stage_Bx := (((3 / 4 : Real) * Bx0) + ((1 / 4 : Real) * (Bx1 + (dt * Bx1_rhs))))
        stage_By := (((3 / 4 : Real) * By0) + ((1 / 4 : Real) * (By1 + (dt * By1_rhs))))
        stage_Bz := (((3 / 4 : Real) * Bz0) + ((1 / 4 : Real) * (Bz1 + (dt * Bz1_rhs))))
        stage_phi := (((3 / 4 : Real) * phi0) + ((1 / 4 : Real) * (phi1 + (dt * phi1_rhs))))
        stage_psi := (((3 / 4 : Real) * psi0) + ((1 / 4 : Real) * (psi1 + (dt * psi1_rhs))))
      }
    stage3 :=
      {
        stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))))
        stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))))
        stage_Ez := (((1 / 3) * Ez0) + ((2 / 3) * (Ez2 + (dt * Ez2_rhs))))
        stage_Bx := (((1 / 3) * Bx0) + ((2 / 3) * (Bx2 + (dt * Bx2_rhs))))
        stage_By := (((1 / 3) * By0) + ((2 / 3) * (By2 + (dt * By2_rhs))))
        stage_Bz := (((1 / 3) * Bz0) + ((2 / 3) * (Bz2 + (dt * Bz2_rhs))))
        stage_phi := (((1 / 3) * phi0) + ((2 / 3) * (phi2 + (dt * phi2_rhs))))
        stage_psi := (((1 / 3) * psi0) + ((2 / 3) * (psi2 + (dt * psi2_rhs))))
      }
  }

noncomputable def sourceStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
  let y0 := C0.y
  let y1 := C1.y
  let y2 := C2.y
  let Ex0 := U0.Ex
  let Ex1 := U1.Ex
  let Ex2 := U2.Ex
  let Ey0 := U0.Ey
  let Ey1 := U1.Ey
  let Ey2 := U2.Ey
  let Ez0 := U0.Ez
  let Ez1 := U1.Ez
  let Ez2 := U2.Ez
  let Bx0 := U0.Bx
  let Bx1 := U1.Bx
  let Bx2 := U2.Bx
  let By0 := U0.By
  let By1 := U1.By
  let By2 := U2.By
  let Bz0 := U0.Bz
  let Bz1 := U1.Bz
  let Bz2 := U2.Bz
  let phi0 := U0.phi
  let phi1 := U1.phi
  let phi2 := U2.phi
  let psi0 := U0.psi
  let psi1 := U1.psi
  let psi2 := U2.psi
  let Ex0_rhs := U0_RHS.Ex
  let Ex1_rhs := U1_RHS.Ex
  let Ex2_rhs := U2_RHS.Ex
  let Ey0_rhs := U0_RHS.Ey
  let Ey1_rhs := U1_RHS.Ey
  let Ey2_rhs := U2_RHS.Ey
  let Ez0_rhs := U0_RHS.Ez
  let Ez1_rhs := U1_RHS.Ez
  let Ez2_rhs := U2_RHS.Ez
  let Bx0_rhs := U0_RHS.Bx
  let Bx1_rhs := U1_RHS.Bx
  let Bx2_rhs := U2_RHS.Bx
  let By0_rhs := U0_RHS.By
  let By1_rhs := U1_RHS.By
  let By2_rhs := U2_RHS.By
  let Bz0_rhs := U0_RHS.Bz
  let Bz1_rhs := U1_RHS.Bz
  let Bz2_rhs := U2_RHS.Bz
  let phi0_rhs := U0_RHS.phi
  let phi1_rhs := U1_RHS.phi
  let phi2_rhs := U2_RHS.phi
  let psi0_rhs := U0_RHS.psi
  let psi1_rhs := U1_RHS.psi
  let psi2_rhs := U2_RHS.psi
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  {
    stage1 :=
      {
        stage_Ex := (Ex0 + (dt * Ex0_rhs))
        stage_Ey := (Ey0 + (dt * Ey0_rhs))
        stage_Ez := (Ez0 + (dt * Ez0_rhs))
        stage_Bx := (Bx0 + (dt * Bx0_rhs))
        stage_By := (By0 + (dt * By0_rhs))
        stage_Bz := (Bz0 + (dt * Bz0_rhs))
        stage_phi := (phi0 + (dt * phi0_rhs))
        stage_psi := (psi0 + (dt * psi0_rhs))
      }
    stage2 :=
      {
        stage_Ex := (((3 / 4 : Real) * Ex0) + ((1 / 4 : Real) * (Ex1 + (dt * Ex1_rhs))))
        stage_Ey := (((3 / 4 : Real) * Ey0) + ((1 / 4 : Real) * (Ey1 + (dt * Ey1_rhs))))
        stage_Ez := (((3 / 4 : Real) * Ez0) + ((1 / 4 : Real) * (Ez1 + (dt * Ez1_rhs))))
        stage_Bx := (((3 / 4 : Real) * Bx0) + ((1 / 4 : Real) * (Bx1 + (dt * Bx1_rhs))))
        stage_By := (((3 / 4 : Real) * By0) + ((1 / 4 : Real) * (By1 + (dt * By1_rhs))))
        stage_Bz := (((3 / 4 : Real) * Bz0) + ((1 / 4 : Real) * (Bz1 + (dt * Bz1_rhs))))
        stage_phi := (((3 / 4 : Real) * phi0) + ((1 / 4 : Real) * (phi1 + (dt * phi1_rhs))))
        stage_psi := (((3 / 4 : Real) * psi0) + ((1 / 4 : Real) * (psi1 + (dt * psi1_rhs))))
      }
    stage3 :=
      {
        stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))))
        stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))))
        stage_Ez := (((1 / 3) * Ez0) + ((2 / 3) * (Ez2 + (dt * Ez2_rhs))))
        stage_Bx := (((1 / 3) * Bx0) + ((2 / 3) * (Bx2 + (dt * Bx2_rhs))))
        stage_By := (((1 / 3) * By0) + ((2 / 3) * (By2 + (dt * By2_rhs))))
        stage_Bz := (((1 / 3) * Bz0) + ((2 / 3) * (Bz2 + (dt * Bz2_rhs))))
        stage_phi := (((1 / 3) * phi0) + ((2 / 3) * (phi2 + (dt * phi2_rhs))))
        stage_psi := (((1 / 3) * psi0) + ((2 / 3) * (psi2 + (dt * psi2_rhs))))
      }
  }

noncomputable def stages (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates) (U0 : State) (U1 : State) (U2 : State)
    (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : Stages2D :=
  {
    xStageFamily := xStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
    yStageFamily := yStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
    sourceStageFamily := sourceStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
  }

theorem xStageConsistency (C : Coordinates) (U : State) (U_RHS : State) (P : Parameters) :
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ex) = U.Ex ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ex) = U.Ex ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ex) = U.Ex ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ey) = U.Ey ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ey) = U.Ey ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ey) = U.Ey ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ez) = U.Ez ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ez) = U.Ez ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ez) = U.Ez ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Bx) = U.Bx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Bx) = U.Bx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Bx) = U.Bx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_By) = U.By ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_By) = U.By ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_By) = U.By ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Bz) = U.Bz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Bz) = U.Bz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Bz) = U.Bz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_phi) = U.phi ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_phi) = U.phi ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_phi) = U.phi ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_psi) = U.psi ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_psi) = U.psi ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_psi) = U.psi := by
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  . simp [xStageFamilyExprs] <;> ring_nf

theorem yStageConsistency (C : Coordinates) (U : State) (U_RHS : State) (P : Parameters) :
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ex) = U.Ex ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ex) = U.Ex ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ex) = U.Ex ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ey) = U.Ey ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ey) = U.Ey ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ey) = U.Ey ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ez) = U.Ez ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ez) = U.Ez ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ez) = U.Ez ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Bx) = U.Bx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Bx) = U.Bx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Bx) = U.Bx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_By) = U.By ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_By) = U.By ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_By) = U.By ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Bz) = U.Bz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Bz) = U.Bz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Bz) = U.Bz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_phi) = U.phi ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_phi) = U.phi ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_phi) = U.phi ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_psi) = U.psi ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_psi) = U.psi ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_psi) = U.psi := by
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  . simp [yStageFamilyExprs] <;> ring_nf

theorem sourceStageConsistency (C : Coordinates) (U : State) (U_RHS : State) (P : Parameters) :
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ex) = U.Ex ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ex) = U.Ex ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ex) = U.Ex ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ey) = U.Ey ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ey) = U.Ey ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ey) = U.Ey ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Ez) = U.Ez ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Ez) = U.Ez ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Ez) = U.Ez ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Bx) = U.Bx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Bx) = U.Bx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Bx) = U.Bx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_By) = U.By ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_By) = U.By ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_By) = U.By ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_Bz) = U.Bz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_Bz) = U.Bz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Bz) = U.Bz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_phi) = U.phi ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_phi) = U.phi ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_phi) = U.phi ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage1.stage_psi) = U.psi ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage2.stage_psi) = U.psi ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_psi) = U.psi := by
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  . simp [sourceStageFamilyExprs] <;> ring_nf

theorem xStageEquilibriumPreservation (C : Coordinates) (U : State) (P : Parameters) (dt : Real) :
    let U_RHS : State :=
      {
        Ex := 0
        Ey := 0
        Ez := 0
        Bx := 0
        By := 0
        Bz := 0
        phi := 0
        psi := 0
      }
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ex) = U.Ex ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ex) = U.Ex ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ex) = U.Ex ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ey) = U.Ey ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ey) = U.Ey ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ey) = U.Ey ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ez) = U.Ez ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ez) = U.Ez ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ez) = U.Ez ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Bx) = U.Bx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Bx) = U.Bx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Bx) = U.Bx ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_By) = U.By ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_By) = U.By ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_By) = U.By ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Bz) = U.Bz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Bz) = U.Bz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Bz) = U.Bz ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_phi) = U.phi ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_phi) = U.phi ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_phi) = U.phi ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_psi) = U.psi ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_psi) = U.psi ∧
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_psi) = U.psi := by
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  constructor
  . simp [xStageFamilyExprs] <;> ring_nf
  . simp [xStageFamilyExprs] <;> ring_nf

theorem yStageEquilibriumPreservation (C : Coordinates) (U : State) (P : Parameters) (dt : Real) :
    let U_RHS : State :=
      {
        Ex := 0
        Ey := 0
        Ez := 0
        Bx := 0
        By := 0
        Bz := 0
        phi := 0
        psi := 0
      }
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ex) = U.Ex ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ex) = U.Ex ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ex) = U.Ex ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ey) = U.Ey ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ey) = U.Ey ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ey) = U.Ey ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ez) = U.Ez ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ez) = U.Ez ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ez) = U.Ez ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Bx) = U.Bx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Bx) = U.Bx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Bx) = U.Bx ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_By) = U.By ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_By) = U.By ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_By) = U.By ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Bz) = U.Bz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Bz) = U.Bz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Bz) = U.Bz ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_phi) = U.phi ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_phi) = U.phi ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_phi) = U.phi ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_psi) = U.psi ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_psi) = U.psi ∧
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_psi) = U.psi := by
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  constructor
  . simp [yStageFamilyExprs] <;> ring_nf
  . simp [yStageFamilyExprs] <;> ring_nf

theorem sourceStageEquilibriumPreservation (C : Coordinates) (U : State) (P : Parameters) (dt : Real) :
    let U_RHS : State :=
      {
        Ex := 0
        Ey := 0
        Ez := 0
        Bx := 0
        By := 0
        Bz := 0
        phi := 0
        psi := 0
      }
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ex) = U.Ex ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ex) = U.Ex ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ex) = U.Ex ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ey) = U.Ey ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ey) = U.Ey ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ey) = U.Ey ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Ez) = U.Ez ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Ez) = U.Ez ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Ez) = U.Ez ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Bx) = U.Bx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Bx) = U.Bx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Bx) = U.Bx ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_By) = U.By ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_By) = U.By ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_By) = U.By ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_Bz) = U.Bz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_Bz) = U.Bz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Bz) = U.Bz ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_phi) = U.phi ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_phi) = U.phi ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_phi) = U.phi ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage1.stage_psi) = U.psi ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage2.stage_psi) = U.psi ∧
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_psi) = U.psi := by
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  constructor
  . simp [sourceStageFamilyExprs] <;> ring_nf
  . simp [sourceStageFamilyExprs] <;> ring_nf

end hyperbolic_maxwell_2d_ssp_rk3