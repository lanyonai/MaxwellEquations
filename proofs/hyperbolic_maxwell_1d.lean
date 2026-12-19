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

namespace hyperbolic_maxwell_1d

structure Coordinates where
  x : Real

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

structure Fluxes1D where
  xFlux : Flux

noncomputable def xFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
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
  {
    flux_Ex := (expr1 * (chi * phi))
    flux_Ey := (expr1 * Bz)
    flux_Ez := (-((expr1 * By)))
    flux_Bx := (gamma * psi)
    flux_By := (-(Ez))
    flux_Bz := Ey
    flux_phi := (chi * Ex)
    flux_psi := (expr1 * (gamma * Bx))
  }

noncomputable def fluxes (C : Coordinates) (P : Parameters) (U : State) : Fluxes1D :=
  {
    xFlux := xFluxExprs C P U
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

structure WaveSpeedEstimate1D where
  xWaveSpeed : WaveSpeed

noncomputable def xWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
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
  let expr2 := (c * chi)
  let expr3 := (-(c))
  {
    mu1 := (-(expr1))
    mu2 := expr1
    mu3 := (-(expr2))
    mu4 := expr2
    mu5 := expr3
    mu6 := expr3
    mu7 := c
    mu8 := c
  }

noncomputable def wavespeeds (C : Coordinates) (P : Parameters) (U : State) : WaveSpeedEstimate1D :=
  {
    xWaveSpeed := xWaveSpeedExprs C P U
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

structure FluxJacobians1D where
  xFluxJacobian : FluxJacobian

noncomputable def xFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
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

noncomputable def fluxJacobians (C : Coordinates) (P : Parameters) (U : State) : FluxJacobians1D :=
  {
    xFluxJacobian := xFluxJacobianExprs C P U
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

structure FluxJacobianEigendecomposition1D where
  xFluxJacobianEigen : FluxJacobianEigen

noncomputable def xFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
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
  let expr2 := (c * chi)
  let expr3 := (-(c))
  {
    lambda1 := (-(expr1))
    lambda2 := expr1
    lambda3 := (-(expr2))
    lambda4 := expr2
    lambda5 := expr3
    lambda6 := expr3
    lambda7 := c
    lambda8 := c
  }

noncomputable def fluxJacobianEigenvalues (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigendecomposition1D :=
  {
    xFluxJacobianEigen := xFluxJacobianEigenExprs C P U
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

structure SpatialGradient where
  Ex_x : Real
  Ey_x : Real
  Ez_x : Real
  Bx_x : Real
  By_x : Real
  Bz_x : Real
  phi_x : Real
  psi_x : Real

structure DiffusiveFlux where
  diffusive_flux_Ex : Real
  diffusive_flux_Ey : Real
  diffusive_flux_Ez : Real
  diffusive_flux_Bx : Real
  diffusive_flux_By : Real
  diffusive_flux_Bz : Real
  diffusive_flux_phi : Real
  diffusive_flux_psi : Real

structure DiffusiveFluxes1D where
  xDiffusiveFlux : DiffusiveFlux

noncomputable def xDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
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

noncomputable def diffusiveFluxes (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFluxes1D :=
  {
    xDiffusiveFlux := xDiffusiveFluxExprs C P U DU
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

end hyperbolic_maxwell_1d

namespace hyperbolic_maxwell_1d_hll

open hyperbolic_maxwell_1d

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

structure Waves1D where
  xWaveFamily : WaveFamily

noncomputable def xWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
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
  let expr6 := (c * c)
  let expr7 := (expr3 - expr4)
  let expr8 := ((((1 / 2 : Real) * (expr5 * expr1)) - ((expr6 * (chi * phi_R)) - (expr6 * (chi * phi_L)))) / expr7)
  let expr9 := (Ey_R - Ey_L)
  let expr10 := ((1 / 2 : Real) * expr9)
  let expr11 := ((((1 / 2 : Real) * (expr5 * expr9)) - ((expr6 * Bz_R) - (expr6 * Bz_L))) / expr7)
  let expr12 := (Ez_R - Ez_L)
  let expr13 := ((1 / 2 : Real) * expr12)
  let expr14 := ((((1 / 2 : Real) * (expr5 * expr12)) - ((-((expr6 * By_R))) - (-((expr6 * By_L))))) / expr7)
  let expr15 := (Bx_R - Bx_L)
  let expr16 := ((1 / 2 : Real) * expr15)
  let expr17 := ((((1 / 2 : Real) * (expr5 * expr15)) - ((gamma * psi_R) - (gamma * psi_L))) / expr7)
  let expr18 := (By_R - By_L)
  let expr19 := ((1 / 2 : Real) * expr18)
  let expr20 := ((((1 / 2 : Real) * (expr5 * expr18)) - ((-(Ez_R)) - (-(Ez_L)))) / expr7)
  let expr21 := (Bz_R - Bz_L)
  let expr22 := ((1 / 2 : Real) * expr21)
  let expr23 := ((((1 / 2 : Real) * (expr5 * expr21)) - expr9) / expr7)
  let expr24 := (phi_R - phi_L)
  let expr25 := ((1 / 2 : Real) * expr24)
  let expr26 := ((((1 / 2 : Real) * (expr5 * expr24)) - ((chi * Ex_R) - (chi * Ex_L))) / expr7)
  let expr27 := (psi_R - psi_L)
  let expr28 := ((1 / 2 : Real) * expr27)
  let expr29 := ((((1 / 2 : Real) * (expr5 * expr27)) - ((expr6 * (gamma * Bx_R)) - (expr6 * (gamma * Bx_L)))) / expr7)
  {
    wave1 :=
      {
        wave_Ex := (expr2 + expr8)
        wave_Ey := (expr10 + expr11)
        wave_Ez := (expr13 + expr14)
        wave_Bx := (expr16 + expr17)
        wave_By := (expr19 + expr20)
        wave_Bz := (expr22 + expr23)
        wave_phi := (expr25 + expr26)
        wave_psi := (expr28 + expr29)
      }
    wave2 :=
      {
        wave_Ex := (expr2 - expr8)
        wave_Ey := (expr10 - expr11)
        wave_Ez := (expr13 - expr14)
        wave_Bx := (expr16 - expr17)
        wave_By := (expr19 - expr20)
        wave_Bz := (expr22 - expr23)
        wave_phi := (expr25 - expr26)
        wave_psi := (expr28 - expr29)
      }
  }

noncomputable def waves (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Waves1D :=
  {
    xWaveFamily := xWaveFamilyExprs CL CR UL UR P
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

structure StateJump where
  jump_Ex : Real
  jump_Ey : Real
  jump_Ez : Real
  jump_Bx : Real
  jump_By : Real
  jump_Bz : Real
  jump_phi : Real
  jump_psi : Real

structure StateJumps1D where
  xStateJump : StateJump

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

noncomputable def stateJumps (UL : State) (UR : State) : StateJumps1D :=
  {
    xStateJump := xStateJumpExprs UL UR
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

structure WaveSums1D where
  xWaveSum : WaveSum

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

noncomputable def waveSums (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSums1D :=
  {
    xWaveSum := xWaveSumExprs CL CR UL UR P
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

structure SpeedFamily where
  speed1 : Real
  speed2 : Real

structure Speeds1D where
  xSpeedFamily : SpeedFamily

noncomputable def xSpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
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
  {
    speed1 := (-(expr1))
    speed2 := expr1
  }

noncomputable def speeds (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Speeds1D :=
  {
    xSpeedFamily := xSpeedFamilyExprs CL CR UL UR P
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

structure Fluctuations1D where
  xFluctuation : Fluctuation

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

noncomputable def leftFluctuations (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuations1D :=
  {
    xFluctuation := xLeftFluctuationExprs CL CR UL UR P
  }

noncomputable def rightFluctuations (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuations1D :=
  {
    xFluctuation := xRightFluctuationExprs CL CR UL UR P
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

structure FluxJump where
  flux_jump_Ex : Real
  flux_jump_Ey : Real
  flux_jump_Ez : Real
  flux_jump_Bx : Real
  flux_jump_By : Real
  flux_jump_Bz : Real
  flux_jump_phi : Real
  flux_jump_psi : Real

structure FluxJumps1D where
  xFluxJump : FluxJump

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

noncomputable def fluxJumps (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters): FluxJumps1D :=
  {
    xFluxJump := xFluxJumpExprs CL CR UL UR P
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

structure FluctuationSums1D where
  xFluctuationSum : FluctuationSum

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

noncomputable def fluctuationSums (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSums1D :=
  {
    xFluctuationSum := xFluctuationSumExprs CL CR UL UR P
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
      (expr1 - (-(expr1)) ≠ 0))) :    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Ex = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex) ∧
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

end hyperbolic_maxwell_1d_hll

namespace hyperbolic_maxwell_1d_minmod

open hyperbolic_maxwell_1d

structure Reconstruction where
  reconstruction_Ex : Real
  reconstruction_Ey : Real
  reconstruction_Ez : Real
  reconstruction_Bx : Real
  reconstruction_By : Real
  reconstruction_Bz : Real
  reconstruction_phi : Real
  reconstruction_psi : Real

structure Reconstruction1D where
  xReconstruction : Reconstruction

noncomputable def xLeftReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let Ex_L := UL.Ex
  let Ex := U.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey := U.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez := U.Ez
  let Ez_R := UR.Ez
  let Bx_L := UL.Bx
  let Bx := U.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By := U.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz := U.Bz
  let Bz_R := UR.Bz
  let phi_L := UL.phi
  let phi := U.phi
  let phi_R := UR.phi
  let psi_L := UL.psi
  let psi := U.psi
  let psi_R := UR.psi
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  {
    reconstruction_Ex := (Ex - ((1 / 2 : Real) * ((max 0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0 (max (Ex - Ex_L) (Ex_R
      - Ex))))))
    reconstruction_Ey := (Ey - ((1 / 2 : Real) * ((max 0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0 (max (Ey - Ey_L) (Ey_R
      - Ey))))))
    reconstruction_Ez := (Ez - ((1 / 2 : Real) * ((max 0 (min (Ez - Ez_L) (Ez_R - Ez))) + (min 0 (max (Ez - Ez_L) (Ez_R
      - Ez))))))
    reconstruction_Bx := (Bx - ((1 / 2 : Real) * ((max 0 (min (Bx - Bx_L) (Bx_R - Bx))) + (min 0 (max (Bx - Bx_L) (Bx_R
      - Bx))))))
    reconstruction_By := (By - ((1 / 2 : Real) * ((max 0 (min (By - By_L) (By_R - By))) + (min 0 (max (By - By_L) (By_R
      - By))))))
    reconstruction_Bz := (Bz - ((1 / 2 : Real) * ((max 0 (min (Bz - Bz_L) (Bz_R - Bz))) + (min 0 (max (Bz - Bz_L) (Bz_R
      - Bz))))))
    reconstruction_phi := (phi - ((1 / 2 : Real) * ((max 0 (min (phi - phi_L) (phi_R - phi))) + (min 0 (max (phi -
      phi_L) (phi_R - phi))))))
    reconstruction_psi := (psi - ((1 / 2 : Real) * ((max 0 (min (psi - psi_L) (psi_R - psi))) + (min 0 (max (psi -
      psi_L) (psi_R - psi))))))
  }

noncomputable def xRightReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let Ex_L := UL.Ex
  let Ex := U.Ex
  let Ex_R := UR.Ex
  let Ey_L := UL.Ey
  let Ey := U.Ey
  let Ey_R := UR.Ey
  let Ez_L := UL.Ez
  let Ez := U.Ez
  let Ez_R := UR.Ez
  let Bx_L := UL.Bx
  let Bx := U.Bx
  let Bx_R := UR.Bx
  let By_L := UL.By
  let By := U.By
  let By_R := UR.By
  let Bz_L := UL.Bz
  let Bz := U.Bz
  let Bz_R := UR.Bz
  let phi_L := UL.phi
  let phi := U.phi
  let phi_R := UR.phi
  let psi_L := UL.psi
  let psi := U.psi
  let psi_R := UR.psi
  let c := P.c
  let chi := P.chi
  let gamma := P.gamma
  {
    reconstruction_Ex := (Ex + ((1 / 2 : Real) * ((max 0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0 (max (Ex - Ex_L) (Ex_R
      - Ex))))))
    reconstruction_Ey := (Ey + ((1 / 2 : Real) * ((max 0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0 (max (Ey - Ey_L) (Ey_R
      - Ey))))))
    reconstruction_Ez := (Ez + ((1 / 2 : Real) * ((max 0 (min (Ez - Ez_L) (Ez_R - Ez))) + (min 0 (max (Ez - Ez_L) (Ez_R
      - Ez))))))
    reconstruction_Bx := (Bx + ((1 / 2 : Real) * ((max 0 (min (Bx - Bx_L) (Bx_R - Bx))) + (min 0 (max (Bx - Bx_L) (Bx_R
      - Bx))))))
    reconstruction_By := (By + ((1 / 2 : Real) * ((max 0 (min (By - By_L) (By_R - By))) + (min 0 (max (By - By_L) (By_R
      - By))))))
    reconstruction_Bz := (Bz + ((1 / 2 : Real) * ((max 0 (min (Bz - Bz_L) (Bz_R - Bz))) + (min 0 (max (Bz - Bz_L) (Bz_R
      - Bz))))))
    reconstruction_phi := (phi + ((1 / 2 : Real) * ((max 0 (min (phi - phi_L) (phi_R - phi))) + (min 0 (max (phi -
      phi_L) (phi_R - phi))))))
    reconstruction_psi := (psi + ((1 / 2 : Real) * ((max 0 (min (psi - psi_L) (psi_R - psi))) + (min 0 (max (psi -
      psi_L) (psi_R - psi))))))
  }

noncomputable def leftReconstruction (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction1D :=
  {
    xReconstruction := xLeftReconstructionExprs CL C CR UL U UR P
  }

noncomputable def rightReconstruction (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction1D :=
  {
    xReconstruction := xRightReconstructionExprs CL C CR UL U UR P
  }

theorem xLeftReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_Ez) = U.Ez ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_Bx) = U.Bx ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_By) = U.By ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_Bz) = U.Bz ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_phi) = U.phi ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_psi) = U.psi := by
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp

theorem xRightReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xRightReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_Ez) = U.Ez ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_Bx) = U.Bx ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_By) = U.By ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_Bz) = U.Bz ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_phi) = U.phi ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_psi) = U.psi := by
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp

theorem xLeftReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        Ex := U.Ex - D
        Ey := U.Ey - D
        Ez := U.Ez - D
        Bx := U.Bx - D
        By := U.By - D
        Bz := U.Bz - D
        phi := U.phi - D
        psi := U.psi - D
      }
    let UR : State :=
      {
        Ex := U.Ex + D
        Ey := U.Ey + D
        Ez := U.Ez + D
        Bx := U.Bx + D
        By := U.By + D
        Bz := U.Bz + D
        phi := U.phi + D
        psi := U.psi + D
      }
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = U.Ez - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bx) = U.Bx - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_By) = U.By - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bz) = U.Bz - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_phi) = U.phi - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_psi) = U.psi - ((1 / 2 : Real) * D) := by
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp
  . simp [xLeftReconstructionExprs] <;> ring_nf <;> simp

theorem xRightReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        Ex := U.Ex - D
        Ey := U.Ey - D
        Ez := U.Ez - D
        Bx := U.Bx - D
        By := U.By - D
        Bz := U.Bz - D
        phi := U.phi - D
        psi := U.psi - D
      }
    let UR : State :=
      {
        Ex := U.Ex + D
        Ey := U.Ey + D
        Ez := U.Ez + D
        Bx := U.Bx + D
        By := U.By + D
        Bz := U.Bz + D
        phi := U.phi + D
        psi := U.psi + D
      }
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = U.Ez + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_Bx) = U.Bx + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_By) = U.By + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_Bz) = U.Bz + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_phi) = U.phi + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_psi) = U.psi + ((1 / 2 : Real) * D) := by
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  constructor
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp
  . simp [xRightReconstructionExprs] <;> ring_nf <;> simp

theorem xReconstructionSymmetric (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) :
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ex) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ey) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ez) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bx) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_Bx) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_By) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_By) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bz) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_Bz) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_phi) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_phi) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_psi) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_psi) := by
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs] <;>
    ring_nf <;>
    field_simp <;>
    simp only [min_def, max_def] <;>
    split_ifs <;> linarith

end hyperbolic_maxwell_1d_minmod

namespace hyperbolic_maxwell_1d_ssp_rk3

open hyperbolic_maxwell_1d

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

structure Stages1D where
  xStageFamily : StageFamily
  sourceStageFamily : StageFamily

noncomputable def xStageFamilyExprs (C0 : Coordinates) (C1 : Coordinates) (C2 : Coordinates)
    (U0 : State) (U1 : State) (U2 : State) (U0_RHS : State) (U1_RHS : State) (U2_RHS : State)
    (P : Parameters) (dt : Real) : StageFamily :=  let x0 := C0.x
  let x1 := C1.x
  let x2 := C2.x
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
    (P : Parameters) (dt : Real) : Stages1D :=
  {
    xStageFamily := xStageFamilyExprs C0 C1 C2 U0 U1 U2 U0_RHS U1_RHS U2_RHS P dt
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

end hyperbolic_maxwell_1d_ssp_rk3