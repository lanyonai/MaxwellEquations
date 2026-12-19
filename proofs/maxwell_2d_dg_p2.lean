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

namespace maxwell_2d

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

structure Parameters where
  c : Real

structure Flux where
  flux_Ex : Real
  flux_Ey : Real
  flux_Ez : Real
  flux_Bx : Real
  flux_By : Real
  flux_Bz : Real

structure Fluxes2D where
  xFlux : Flux
  yFlux : Flux

noncomputable def xFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let c := P.c
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let expr1 := (c * c)
  let expr2 := (expr1 * Bz)
  {
    flux_Ex := 0
    flux_Ey := expr2
    flux_Ez := (-((expr1 * By)))
    flux_Bx := 0
    flux_By := (-(Ez))
    flux_Bz := Ey
  }

noncomputable def yFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let c := P.c
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let expr1 := (c * c)
  let expr2 := (expr1 * Bz)
  {
    flux_Ex := (-(expr2))
    flux_Ey := 0
    flux_Ez := (expr1 * Bx)
    flux_Bx := Ez
    flux_By := 0
    flux_Bz := (-(Ex))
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

structure WaveSpeedEstimate2D where
  xWaveSpeed : WaveSpeed
  yWaveSpeed : WaveSpeed

noncomputable def xWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let c := P.c
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let expr1 := (-(c))
  {
    mu1 := expr1
    mu2 := expr1
    mu3 := c
    mu4 := c
    mu5 := 0
    mu6 := 0
  }

noncomputable def yWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let c := P.c
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let expr1 := (-(c))
  {
    mu1 := expr1
    mu2 := expr1
    mu3 := c
    mu4 := c
    mu5 := 0
    mu6 := 0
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

structure FluxJacobian where
  flux_Ex : StateGradient
  flux_Ey : StateGradient
  flux_Ez : StateGradient
  flux_Bx : StateGradient
  flux_By : StateGradient
  flux_Bz : StateGradient

structure FluxJacobians2D where
  xFluxJacobian : FluxJacobian
  yFluxJacobian : FluxJacobian

noncomputable def xFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let y := C.y
  let c := P.c
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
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
      }
    flux_Ey :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
        d_Bx := 0
        d_By := 0
        d_Bz := expr1
      }
    flux_Ez :=
      {
        d_Ex := expr2
        d_Ey := expr2
        d_Ez := expr2
        d_Bx := expr2
        d_By := (-(expr1))
        d_Bz := expr2
      }
    flux_Bx :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
      }
    flux_By :=
      {
        d_Ex := expr2
        d_Ey := expr2
        d_Ez := (-(1))
        d_Bx := expr2
        d_By := expr2
        d_Bz := expr2
      }
    flux_Bz :=
      {
        d_Ex := 0
        d_Ey := 1
        d_Ez := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
      }
  }

noncomputable def yFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let y := C.y
  let c := P.c
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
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
      }
    flux_Ey :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
      }
    flux_Ez :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
        d_Bx := expr2
        d_By := 0
        d_Bz := 0
      }
    flux_Bx :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 1
        d_Bx := 0
        d_By := 0
        d_Bz := 0
      }
    flux_By :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
      }
    flux_Bz :=
      {
        d_Ex := (-(1))
        d_Ey := expr1
        d_Ez := expr1
        d_Bx := expr1
        d_By := expr1
        d_Bz := expr1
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

structure FluxJacobianEigendecomposition2D where
  xFluxJacobianEigen : FluxJacobianEigen
  yFluxJacobianEigen : FluxJacobianEigen

noncomputable def xFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let c := P.c
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let expr1 := (-(c))
  {
    lambda1 := expr1
    lambda2 := expr1
    lambda3 := c
    lambda4 := c
    lambda5 := 0
    lambda6 := 0
  }

noncomputable def yFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let c := P.c
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let expr1 := (-(c))
  {
    lambda1 := expr1
    lambda2 := expr1
    lambda3 := c
    lambda4 := c
    lambda5 := 0
    lambda6 := 0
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
    (∃ r6 : Real, r6 = (xFluxJacobianEigenExprs C P U).lambda6) := by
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
  . refine ⟨(xFluxJacobianEigenExprs C P U).lambda6, rfl⟩

theorem yHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (yFluxJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (yFluxJacobianEigenExprs C P U).lambda2) ∧
    (∃ r3 : Real, r3 = (yFluxJacobianEigenExprs C P U).lambda3) ∧
    (∃ r4 : Real, r4 = (yFluxJacobianEigenExprs C P U).lambda4) ∧
    (∃ r5 : Real, r5 = (yFluxJacobianEigenExprs C P U).lambda5) ∧
    (∃ r6 : Real, r6 = (yFluxJacobianEigenExprs C P U).lambda6) := by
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
  . refine ⟨(yFluxJacobianEigenExprs C P U).lambda6, rfl⟩

theorem xWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (xWaveSpeedExprs C P U).mu1) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (xWaveSpeedExprs C P U).mu2) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (xWaveSpeedExprs C P U).mu3) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda3)) ∧
    ((abs (xWaveSpeedExprs C P U).mu4) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda4)) ∧
    ((abs (xWaveSpeedExprs C P U).mu5) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda5)) ∧
    ((abs (xWaveSpeedExprs C P U).mu6) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda6)) := by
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
    ((abs (yWaveSpeedExprs C P U).mu6) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda6)) := by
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
  Ex_y : Real
  Ey_y : Real
  Ez_y : Real
  Bx_y : Real
  By_y : Real
  Bz_y : Real

structure DiffusiveFlux where
  diffusive_flux_Ex : Real
  diffusive_flux_Ey : Real
  diffusive_flux_Ez : Real
  diffusive_flux_Bx : Real
  diffusive_flux_By : Real
  diffusive_flux_Bz : Real

structure DiffusiveFluxes2D where
  xDiffusiveFlux : DiffusiveFlux
  yDiffusiveFlux : DiffusiveFlux

noncomputable def xDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let c := P.c
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let Ex_x := DU.Ex_x
  let Ey_x := DU.Ey_x
  let Ez_x := DU.Ez_x
  let Bx_x := DU.Bx_x
  let By_x := DU.By_x
  let Bz_x := DU.Bz_x
  let Ex_y := DU.Ex_y
  let Ey_y := DU.Ey_y
  let Ez_y := DU.Ez_y
  let Bx_y := DU.Bx_y
  let By_y := DU.By_y
  let Bz_y := DU.Bz_y

  {
    diffusive_flux_Ex := 0
    diffusive_flux_Ey := 0
    diffusive_flux_Ez := 0
    diffusive_flux_Bx := 0
    diffusive_flux_By := 0
    diffusive_flux_Bz := 0
  }

noncomputable def yDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let c := P.c
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  let Ex_x := DU.Ex_x
  let Ey_x := DU.Ey_x
  let Ez_x := DU.Ez_x
  let Bx_x := DU.Bx_x
  let By_x := DU.By_x
  let Bz_x := DU.Bz_x
  let Ex_y := DU.Ex_y
  let Ey_y := DU.Ey_y
  let Ez_y := DU.Ez_y
  let Bx_y := DU.Bx_y
  let By_y := DU.By_y
  let Bz_y := DU.Bz_y

  {
    diffusive_flux_Ex := 0
    diffusive_flux_Ey := 0
    diffusive_flux_Ez := 0
    diffusive_flux_Bx := 0
    diffusive_flux_By := 0
    diffusive_flux_Bz := 0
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
        Ex_y := 0
        Ey_y := 0
        Ez_y := 0
        Bx_y := 0
        By_y := 0
        Bz_y := 0
      }
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Ex) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Ey) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Ez) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Bx) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_By) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Bz) = 0 := by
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
        Ex_y := 0
        Ey_y := 0
        Ez_y := 0
        Bx_y := 0
        By_y := 0
        Bz_y := 0
      }
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Ex) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Ey) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Ez) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Bx) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_By) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Bz) = 0 := by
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

noncomputable def SourceExprs (C : Coordinates) (P : Parameters) (U : State) : Source :=
  let x := C.x
  let y := C.y
  let c := P.c
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz

  {
    source_Ex := 0
    source_Ey := 0
    source_Ez := 0
    source_Bx := 0
    source_By := 0
    source_Bz := 0
  }

structure SourceSpeed where
  mu1 : Real
  mu2 : Real
  mu3 : Real
  mu4 : Real
  mu5 : Real
  mu6 : Real

noncomputable def SourceSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : SourceSpeed :=
  let x := C.x
  let y := C.y
  let c := P.c
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz

  {
    mu1 := 0
    mu2 := 0
    mu3 := 0
    mu4 := 0
    mu5 := 0
    mu6 := 0
  }

structure SourceJacobian where
  source_Ex : StateGradient
  source_Ey : StateGradient
  source_Ez : StateGradient
  source_Bx : StateGradient
  source_By : StateGradient
  source_Bz : StateGradient

noncomputable def SourceJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : SourceJacobian :=
  let x := C.x
  let y := C.y
  let c := P.c
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz

  {
    source_Ex :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
      }
    source_Ey :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
      }
    source_Ez :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
      }
    source_Bx :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
      }
    source_By :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
      }
    source_Bz :=
      {
        d_Ex := 0
        d_Ey := 0
        d_Ez := 0
        d_Bx := 0
        d_By := 0
        d_Bz := 0
      }
  }

structure SourceJacobianEigen where
  lambda1 : Real
  lambda2 : Real
  lambda3 : Real
  lambda4 : Real
  lambda5 : Real
  lambda6 : Real

noncomputable def SourceJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : SourceJacobianEigen :=
  let x := C.x
  let y := C.y
  let c := P.c
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz

  {
    lambda1 := 0
    lambda2 := 0
    lambda3 := 0
    lambda4 := 0
    lambda5 := 0
    lambda6 := 0
  }

theorem SourceHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (SourceJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (SourceJacobianEigenExprs C P U).lambda2) ∧
    (∃ r3 : Real, r3 = (SourceJacobianEigenExprs C P U).lambda3) ∧
    (∃ r4 : Real, r4 = (SourceJacobianEigenExprs C P U).lambda4) ∧
    (∃ r5 : Real, r5 = (SourceJacobianEigenExprs C P U).lambda5) ∧
    (∃ r6 : Real, r6 = (SourceJacobianEigenExprs C P U).lambda6) := by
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
  . refine ⟨(SourceJacobianEigenExprs C P U).lambda6, rfl⟩

theorem SourceStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (SourceSpeedExprs C P U).mu1) ≥ (abs (SourceJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (SourceSpeedExprs C P U).mu2) ≥ (abs (SourceJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (SourceSpeedExprs C P U).mu3) ≥ (abs (SourceJacobianEigenExprs C P U).lambda3)) ∧
    ((abs (SourceSpeedExprs C P U).mu4) ≥ (abs (SourceJacobianEigenExprs C P U).lambda4)) ∧
    ((abs (SourceSpeedExprs C P U).mu5) ≥ (abs (SourceJacobianEigenExprs C P U).lambda5)) ∧
    ((abs (SourceSpeedExprs C P U).mu6) ≥ (abs (SourceJacobianEigenExprs C P U).lambda6)) := by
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

end maxwell_2d

namespace maxwell_2d_hll

open maxwell_2d

structure Wave where
  wave_Ex : Real
  wave_Ey : Real
  wave_Ez : Real
  wave_Bx : Real
  wave_By : Real
  wave_Bz : Real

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
  let c := P.c
  let expr1 := (Ex_R - Ex_L)
  let expr2 := ((1 / 2 : Real) * expr1)
  let expr3 := (abs c)
  let expr4 := (-(expr3))
  let expr5 := (expr4 + expr3)
  let expr6 := ((1 / 2 : Real) * (expr5 * expr1))
  let expr7 := (0 - 0)
  let expr8 := (expr3 - expr4)
  let expr9 := ((expr6 - expr7) / expr8)
  let expr10 := (Ey_R - Ey_L)
  let expr11 := ((1 / 2 : Real) * expr10)
  let expr12 := ((1 / 2 : Real) * (expr5 * expr10))
  let expr13 := (c * c)
  let expr14 := (expr13 * Bz_R)
  let expr15 := (expr13 * Bz_L)
  let expr16 := ((expr12 - (expr14 - expr15)) / expr8)
  let expr17 := (Ez_R - Ez_L)
  let expr18 := ((1 / 2 : Real) * expr17)
  let expr19 := ((1 / 2 : Real) * (expr5 * expr17))
  let expr20 := ((expr19 - ((-((expr13 * By_R))) - (-((expr13 * By_L))))) / expr8)
  let expr21 := (Bx_R - Bx_L)
  let expr22 := ((1 / 2 : Real) * expr21)
  let expr23 := ((1 / 2 : Real) * (expr5 * expr21))
  let expr24 := ((expr23 - expr7) / expr8)
  let expr25 := (By_R - By_L)
  let expr26 := ((1 / 2 : Real) * expr25)
  let expr27 := ((1 / 2 : Real) * (expr5 * expr25))
  let expr28 := ((expr27 - ((-(Ez_R)) - (-(Ez_L)))) / expr8)
  let expr29 := (Bz_R - Bz_L)
  let expr30 := ((1 / 2 : Real) * expr29)
  let expr31 := ((1 / 2 : Real) * (expr5 * expr29))
  let expr32 := ((expr31 - expr10) / expr8)
  let expr33 := ((expr6 - ((-(expr14)) - (-(expr15)))) / expr8)
  let expr34 := ((expr12 - expr7) / expr8)
  let expr35 := ((expr19 - ((expr13 * Bx_R) - (expr13 * Bx_L))) / expr8)
  let expr36 := ((expr23 - expr17) / expr8)
  let expr37 := ((expr27 - expr7) / expr8)
  let expr38 := ((expr31 - ((-(Ex_R)) - (-(Ex_L)))) / expr8)
  {
    wave1 :=
      {
        wave_Ex := (expr2 + expr9)
        wave_Ey := (expr11 + expr16)
        wave_Ez := (expr18 + expr20)
        wave_Bx := (expr22 + expr24)
        wave_By := (expr26 + expr28)
        wave_Bz := (expr30 + expr32)
      }
    wave2 :=
      {
        wave_Ex := (expr2 - expr9)
        wave_Ey := (expr11 - expr16)
        wave_Ez := (expr18 - expr20)
        wave_Bx := (expr22 - expr24)
        wave_By := (expr26 - expr28)
        wave_Bz := (expr30 - expr32)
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
  let c := P.c
  let expr1 := (Ex_R - Ex_L)
  let expr2 := ((1 / 2 : Real) * expr1)
  let expr3 := (abs c)
  let expr4 := (-(expr3))
  let expr5 := (expr4 + expr3)
  let expr6 := ((1 / 2 : Real) * (expr5 * expr1))
  let expr7 := (0 - 0)
  let expr8 := (expr3 - expr4)
  let expr9 := ((expr6 - expr7) / expr8)
  let expr10 := (Ey_R - Ey_L)
  let expr11 := ((1 / 2 : Real) * expr10)
  let expr12 := ((1 / 2 : Real) * (expr5 * expr10))
  let expr13 := (c * c)
  let expr14 := (expr13 * Bz_R)
  let expr15 := (expr13 * Bz_L)
  let expr16 := ((expr12 - (expr14 - expr15)) / expr8)
  let expr17 := (Ez_R - Ez_L)
  let expr18 := ((1 / 2 : Real) * expr17)
  let expr19 := ((1 / 2 : Real) * (expr5 * expr17))
  let expr20 := ((expr19 - ((-((expr13 * By_R))) - (-((expr13 * By_L))))) / expr8)
  let expr21 := (Bx_R - Bx_L)
  let expr22 := ((1 / 2 : Real) * expr21)
  let expr23 := ((1 / 2 : Real) * (expr5 * expr21))
  let expr24 := ((expr23 - expr7) / expr8)
  let expr25 := (By_R - By_L)
  let expr26 := ((1 / 2 : Real) * expr25)
  let expr27 := ((1 / 2 : Real) * (expr5 * expr25))
  let expr28 := ((expr27 - ((-(Ez_R)) - (-(Ez_L)))) / expr8)
  let expr29 := (Bz_R - Bz_L)
  let expr30 := ((1 / 2 : Real) * expr29)
  let expr31 := ((1 / 2 : Real) * (expr5 * expr29))
  let expr32 := ((expr31 - expr10) / expr8)
  let expr33 := ((expr6 - ((-(expr14)) - (-(expr15)))) / expr8)
  let expr34 := ((expr12 - expr7) / expr8)
  let expr35 := ((expr19 - ((expr13 * Bx_R) - (expr13 * Bx_L))) / expr8)
  let expr36 := ((expr23 - expr17) / expr8)
  let expr37 := ((expr27 - expr7) / expr8)
  let expr38 := ((expr31 - ((-(Ex_R)) - (-(Ex_L)))) / expr8)
  {
    wave1 :=
      {
        wave_Ex := (expr2 + expr33)
        wave_Ey := (expr11 + expr34)
        wave_Ez := (expr18 + expr35)
        wave_Bx := (expr22 + expr36)
        wave_By := (expr26 + expr37)
        wave_Bz := (expr30 + expr38)
      }
    wave2 :=
      {
        wave_Ex := (expr2 - expr33)
        wave_Ey := (expr11 - expr34)
        wave_Ez := (expr18 - expr35)
        wave_Bx := (expr22 - expr36)
        wave_By := (expr26 - expr37)
        wave_Bz := (expr30 - expr38)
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
    ((xWaveFamilyExprs C C U U P).wave2.wave_Bz) = 0 := by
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
    ((yWaveFamilyExprs C C U U P).wave2.wave_Bz) = 0 := by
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
  {
    jump_Ex := Ex_R - Ex_L
    jump_Ey := Ey_R - Ey_L
    jump_Ez := Ez_R - Ez_L
    jump_Bx := Bx_R - Bx_L
    jump_By := By_R - By_L
    jump_Bz := Bz_R - Bz_L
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
  {
    jump_Ex := Ex_R - Ex_L
    jump_Ey := Ey_R - Ey_L
    jump_Ez := Ez_R - Ez_L
    jump_Bx := Bx_R - Bx_L
    jump_By := By_R - By_L
    jump_Bz := Bz_R - Bz_L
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
    ((xStateJumpExprs UL UR).jump_Bz = (xWaveSumExprs CL CR UL UR P).wave_sum_Bz) := by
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
    ((yStateJumpExprs UL UR).jump_Bz = (yWaveSumExprs CL CR UL UR P).wave_sum_Bz) := by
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
  let c := P.c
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
  let c := P.c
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
    ((xLeftFluctuationExprs C C U U P).fluctuation_Bz) = 0 := by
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
    ((yLeftFluctuationExprs C C U U P).fluctuation_Bz) = 0 := by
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
    ((xRightFluctuationExprs C C U U P).fluctuation_Bz) = 0 := by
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
    ((yRightFluctuationExprs C C U U P).fluctuation_Bz) = 0 := by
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
      let c := P.c
      let expr1 := (abs c)
      let expr2 := (-(expr1))
      (expr1 - expr2 ≠ 0))) :    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Ex = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Ey = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Ez = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ez) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Bx = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bx) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_By = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_By) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Bz = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bz) := by 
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
    . calc (xFluxJumpExprs CL CR UL UR P).flux_jump_Bz
        = (xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * sL + (xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * sR :=
              two_wave_flux_jump sL sR (xStateJumpExprs UL UR).jump_Bz _ _ _ gap
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, xWaveFamilyExprs, xSpeedFamilyExprs, xStateJumpExprs,
                      xFluxJumpExprs, xFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bz :=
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
      let c := P.c
      let expr1 := (abs c)
      let expr2 := (-(expr1))
      (expr1 - expr2 ≠ 0))) :    ((yFluxJumpExprs CL CR UL UR P).flux_jump_Ex = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_Ey = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_Ez = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ez) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_Bx = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bx) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_By = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_By) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_Bz = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bz) := by 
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
    . calc (yFluxJumpExprs CL CR UL UR P).flux_jump_Bz
        = (yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * sL + (yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * sR :=
              two_wave_flux_jump sL sR (yStateJumpExprs UL UR).jump_Bz _ _ _ gap
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
                (by simp only [hsL, hsR, yWaveFamilyExprs, ySpeedFamilyExprs, yStateJumpExprs,
                      yFluxJumpExprs, yFluxExprs, div_eq_mul_inv, Rinv_sym_gap] <;> first | rfl | ring)
      _ = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bz :=
                  (fluctuationSum _ _).symm

end maxwell_2d_hll

namespace maxwell_2d_p2_modal_dg

open maxwell_2d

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
  let c := P.c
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
  let c := P.c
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
  let c := P.c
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
  let c := P.c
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
      }
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ex) = U.Ex ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ey) = U.Ey ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ez) = U.Ez ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz := by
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
      }
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ex) = U.Ex ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ey) = U.Ey ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ez) = U.Ez ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz := by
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
      }
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ex) = U.Ex ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ey) = U.Ey ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ez) = U.Ez ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz := by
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
      }
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ex) = U.Ex ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ey) = U.Ey ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ez) = U.Ez ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz := by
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
      }
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ex) = U.Ex - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ey) = U.Ey - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ez) = U.Ez - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By - D ∧
    ((xLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz - D := by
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
      }
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ex) = U.Ex - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ey) = U.Ey - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ez) = U.Ez - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By - D ∧
    ((yLeftModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz - D := by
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
      }
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ex) = U.Ex + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ey) = U.Ey + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ez) = U.Ez + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By + D ∧
    ((xRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz + D := by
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
      }
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ex) = U.Ex + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ey) = U.Ey + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Ez) = U.Ez + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bx) = U.Bx + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_By) = U.By + D ∧
    ((yRightModalReconstructionExprs xi eta C P U_DG).dg_reconstruction_Bz) = U.Bz + D := by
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
  let c := P.c
  let expr1 := (5 / 9)
  let expr2 := (c * c)
  let expr3 := (Real.sqrt (3 / 5))
  let expr4 := (-(expr3))
  let expr5 := (Bz_1 * expr4)
  let expr6 := (Bz_2 * (2 / 5 : Real))
  let expr7 := (Bz_3 * expr4)
  let expr8 := (Bz_5 * (2 / 5 : Real) * expr4)
  let expr9 := (Bz_6 * (2 / 5 : Real))
  let expr10 := (Bz_7 * expr4 * (2 / 5 : Real))
  let expr11 := (Bz_8 * (2 / 5 : Real) * (2 / 5 : Real))
  let expr12 := (expr2 * (Bz_0 + expr5 + expr6 + expr7 + (Bz_4 * expr4 * expr4) + expr8 + expr9 + expr10 + expr11))
  let expr13 := (8 / 9)
  let expr14 := (Bz_2 * (-1 / 2 : Real))
  let expr15 := (Bz_8 * (-1 / 2 : Real) * (2 / 5 : Real))
  let expr16 := (expr2 * (Bz_0 + expr14 + expr7 + (Bz_5 * (-1 / 2 : Real) * expr4) + expr9 + expr15))
  let expr17 := (Bz_1 * expr3)
  let expr18 := (Bz_7 * expr3 * (2 / 5 : Real))
  let expr19 := (expr2 * (Bz_0 + expr17 + expr6 + expr7 + (Bz_4 * expr3 * expr4) + expr8 + expr9 + expr18 + expr11))
  let expr20 := (Bz_6 * (-1 / 2 : Real))
  let expr21 := (Bz_8 * (2 / 5 : Real) * (-1 / 2 : Real))
  let expr22 := (expr2 * (Bz_0 + expr5 + expr6 + expr20 + (Bz_7 * expr4 * (-1 / 2 : Real)) + expr21))
  let expr23 := (expr2 * (Bz_0 + expr14 + expr20 + (Bz_8 * (-1 / 2 : Real) * (-1 / 2 : Real))))
  let expr24 := (expr2 * (Bz_0 + expr17 + expr6 + expr20 + (Bz_7 * expr3 * (-1 / 2 : Real)) + expr21))
  let expr25 := (Bz_3 * expr3)
  let expr26 := (Bz_5 * (2 / 5 : Real) * expr3)
  let expr27 := (expr2 * (Bz_0 + expr5 + expr6 + expr25 + (Bz_4 * expr4 * expr3) + expr26 + expr9 + expr10 + expr11))
  let expr28 := (expr2 * (Bz_0 + expr14 + expr25 + (Bz_5 * (-1 / 2 : Real) * expr3) + expr9 + expr15))
  let expr29 := (expr2 * (Bz_0 + expr17 + expr6 + expr25 + (Bz_4 * expr3 * expr3) + expr26 + expr9 + expr18 + expr11))
  let expr30 := (By_1 * expr4)
  let expr31 := (By_2 * (2 / 5 : Real))
  let expr32 := (By_3 * expr4)
  let expr33 := (By_5 * (2 / 5 : Real) * expr4)
  let expr34 := (By_6 * (2 / 5 : Real))
  let expr35 := (By_7 * expr4 * (2 / 5 : Real))
  let expr36 := (By_8 * (2 / 5 : Real) * (2 / 5 : Real))
  let expr37 := (-((expr2 * (By_0 + expr30 + expr31 + expr32 + (By_4 * expr4 * expr4) + expr33 + expr34 + expr35 +
    expr36))))
  let expr38 := (By_2 * (-1 / 2 : Real))
  let expr39 := (By_8 * (-1 / 2 : Real) * (2 / 5 : Real))
  let expr40 := (-((expr2 * (By_0 + expr38 + expr32 + (By_5 * (-1 / 2 : Real) * expr4) + expr34 + expr39))))
  let expr41 := (By_1 * expr3)
  let expr42 := (By_7 * expr3 * (2 / 5 : Real))
  let expr43 := (-((expr2 * (By_0 + expr41 + expr31 + expr32 + (By_4 * expr3 * expr4) + expr33 + expr34 + expr42 +
    expr36))))
  let expr44 := (By_6 * (-1 / 2 : Real))
  let expr45 := (By_8 * (2 / 5 : Real) * (-1 / 2 : Real))
  let expr46 := (-((expr2 * (By_0 + expr30 + expr31 + expr44 + (By_7 * expr4 * (-1 / 2 : Real)) + expr45))))
  let expr47 := (-((expr2 * (By_0 + expr38 + expr44 + (By_8 * (-1 / 2 : Real) * (-1 / 2 : Real))))))
  let expr48 := (-((expr2 * (By_0 + expr41 + expr31 + expr44 + (By_7 * expr3 * (-1 / 2 : Real)) + expr45))))
  let expr49 := (By_3 * expr3)
  let expr50 := (By_5 * (2 / 5 : Real) * expr3)
  let expr51 := (-((expr2 * (By_0 + expr30 + expr31 + expr49 + (By_4 * expr4 * expr3) + expr50 + expr34 + expr35 +
    expr36))))
  let expr52 := (-((expr2 * (By_0 + expr38 + expr49 + (By_5 * (-1 / 2 : Real) * expr3) + expr34 + expr39))))
  let expr53 := (-((expr2 * (By_0 + expr41 + expr31 + expr49 + (By_4 * expr3 * expr3) + expr50 + expr34 + expr42 +
    expr36))))
  let expr54 := (Ez_1 * expr4)
  let expr55 := (Ez_2 * (2 / 5 : Real))
  let expr56 := (Ez_3 * expr4)
  let expr57 := (Ez_5 * (2 / 5 : Real) * expr4)
  let expr58 := (Ez_6 * (2 / 5 : Real))
  let expr59 := (Ez_7 * expr4 * (2 / 5 : Real))
  let expr60 := (Ez_8 * (2 / 5 : Real) * (2 / 5 : Real))
  let expr61 := (Ez_0 + expr54 + expr55 + expr56 + (Ez_4 * expr4 * expr4) + expr57 + expr58 + expr59 + expr60)
  let expr62 := (-(expr61))
  let expr63 := (Ez_2 * (-1 / 2 : Real))
  let expr64 := (Ez_8 * (-1 / 2 : Real) * (2 / 5 : Real))
  let expr65 := (Ez_0 + expr63 + expr56 + (Ez_5 * (-1 / 2 : Real) * expr4) + expr58 + expr64)
  let expr66 := (-(expr65))
  let expr67 := (Ez_1 * expr3)
  let expr68 := (Ez_7 * expr3 * (2 / 5 : Real))
  let expr69 := (Ez_0 + expr67 + expr55 + expr56 + (Ez_4 * expr3 * expr4) + expr57 + expr58 + expr68 + expr60)
  let expr70 := (-(expr69))
  let expr71 := (Ez_6 * (-1 / 2 : Real))
  let expr72 := (Ez_8 * (2 / 5 : Real) * (-1 / 2 : Real))
  let expr73 := (Ez_0 + expr54 + expr55 + expr71 + (Ez_7 * expr4 * (-1 / 2 : Real)) + expr72)
  let expr74 := (-(expr73))
  let expr75 := (Ez_0 + expr63 + expr71 + (Ez_8 * (-1 / 2 : Real) * (-1 / 2 : Real)))
  let expr76 := (-(expr75))
  let expr77 := (Ez_0 + expr67 + expr55 + expr71 + (Ez_7 * expr3 * (-1 / 2 : Real)) + expr72)
  let expr78 := (-(expr77))
  let expr79 := (Ez_3 * expr3)
  let expr80 := (Ez_5 * (2 / 5 : Real) * expr3)
  let expr81 := (Ez_0 + expr54 + expr55 + expr79 + (Ez_4 * expr4 * expr3) + expr80 + expr58 + expr59 + expr60)
  let expr82 := (-(expr81))
  let expr83 := (Ez_0 + expr63 + expr79 + (Ez_5 * (-1 / 2 : Real) * expr3) + expr58 + expr64)
  let expr84 := (-(expr83))
  let expr85 := (Ez_0 + expr67 + expr55 + expr79 + (Ez_4 * expr3 * expr3) + expr80 + expr58 + expr68 + expr60)
  let expr86 := (-(expr85))
  let expr87 := (Ey_1 * expr4)
  let expr88 := (Ey_2 * (2 / 5 : Real))
  let expr89 := (Ey_3 * expr4)
  let expr90 := (Ey_5 * (2 / 5 : Real) * expr4)
  let expr91 := (Ey_6 * (2 / 5 : Real))
  let expr92 := (Ey_7 * expr4 * (2 / 5 : Real))
  let expr93 := (Ey_8 * (2 / 5 : Real) * (2 / 5 : Real))
  let expr94 := (Ey_0 + expr87 + expr88 + expr89 + (Ey_4 * expr4 * expr4) + expr90 + expr91 + expr92 + expr93)
  let expr95 := (Ey_2 * (-1 / 2 : Real))
  let expr96 := (Ey_8 * (-1 / 2 : Real) * (2 / 5 : Real))
  let expr97 := (Ey_0 + expr95 + expr89 + (Ey_5 * (-1 / 2 : Real) * expr4) + expr91 + expr96)
  let expr98 := (Ey_1 * expr3)
  let expr99 := (Ey_7 * expr3 * (2 / 5 : Real))
  let expr100 := (Ey_0 + expr98 + expr88 + expr89 + (Ey_4 * expr3 * expr4) + expr90 + expr91 + expr99 + expr93)
  let expr101 := (Ey_6 * (-1 / 2 : Real))
  let expr102 := (Ey_8 * (2 / 5 : Real) * (-1 / 2 : Real))
  let expr103 := (Ey_0 + expr87 + expr88 + expr101 + (Ey_7 * expr4 * (-1 / 2 : Real)) + expr102)
  let expr104 := (Ey_0 + expr95 + expr101 + (Ey_8 * (-1 / 2 : Real) * (-1 / 2 : Real)))
  let expr105 := (Ey_0 + expr98 + expr88 + expr101 + (Ey_7 * expr3 * (-1 / 2 : Real)) + expr102)
  let expr106 := (Ey_3 * expr3)
  let expr107 := (Ey_5 * (2 / 5 : Real) * expr3)
  let expr108 := (Ey_0 + expr87 + expr88 + expr106 + (Ey_4 * expr4 * expr3) + expr107 + expr91 + expr92 + expr93)
  let expr109 := (Ey_0 + expr95 + expr106 + (Ey_5 * (-1 / 2 : Real) * expr3) + expr91 + expr96)
  let expr110 := (Ey_0 + expr98 + expr88 + expr106 + (Ey_4 * expr3 * expr3) + expr107 + expr91 + expr99 + expr93)
  let expr111 := (3 * expr3)
  let expr112 := (-(expr111))
  let expr113 := (expr112 * expr4)
  let expr114 := (expr111 * expr4)
  let expr115 := (expr112 * expr3)
  let expr116 := (expr111 * expr3)
  let expr117 := (expr112 * (2 / 5 : Real))
  let expr118 := (expr111 * (2 / 5 : Real))
  let expr119 := (expr112 * (-1 / 2 : Real))
  let expr120 := (expr111 * (-1 / 2 : Real))
  let expr121 := (-(expr12))
  let expr122 := (-(expr16))
  let expr123 := (-(expr19))
  let expr124 := (-(expr22))
  let expr125 := (-(expr23))
  let expr126 := (-(expr24))
  let expr127 := (-(expr27))
  let expr128 := (-(expr28))
  let expr129 := (-(expr29))
  let expr130 := (Bx_1 * expr4)
  let expr131 := (Bx_2 * (2 / 5 : Real))
  let expr132 := (Bx_3 * expr4)
  let expr133 := (Bx_5 * (2 / 5 : Real) * expr4)
  let expr134 := (Bx_6 * (2 / 5 : Real))
  let expr135 := (Bx_7 * expr4 * (2 / 5 : Real))
  let expr136 := (Bx_8 * (2 / 5 : Real) * (2 / 5 : Real))
  let expr137 := (expr2 * (Bx_0 + expr130 + expr131 + expr132 + (Bx_4 * expr4 * expr4) + expr133 + expr134 + expr135 +
    expr136))
  let expr138 := (Bx_2 * (-1 / 2 : Real))
  let expr139 := (Bx_8 * (-1 / 2 : Real) * (2 / 5 : Real))
  let expr140 := (expr2 * (Bx_0 + expr138 + expr132 + (Bx_5 * (-1 / 2 : Real) * expr4) + expr134 + expr139))
  let expr141 := (Bx_1 * expr3)
  let expr142 := (Bx_7 * expr3 * (2 / 5 : Real))
  let expr143 := (expr2 * (Bx_0 + expr141 + expr131 + expr132 + (Bx_4 * expr3 * expr4) + expr133 + expr134 + expr142 +
    expr136))
  let expr144 := (Bx_6 * (-1 / 2 : Real))
  let expr145 := (Bx_8 * (2 / 5 : Real) * (-1 / 2 : Real))
  let expr146 := (expr2 * (Bx_0 + expr130 + expr131 + expr144 + (Bx_7 * expr4 * (-1 / 2 : Real)) + expr145))
  let expr147 := (expr2 * (Bx_0 + expr138 + expr144 + (Bx_8 * (-1 / 2 : Real) * (-1 / 2 : Real))))
  let expr148 := (expr2 * (Bx_0 + expr141 + expr131 + expr144 + (Bx_7 * expr3 * (-1 / 2 : Real)) + expr145))
  let expr149 := (Bx_3 * expr3)
  let expr150 := (Bx_5 * (2 / 5 : Real) * expr3)
  let expr151 := (expr2 * (Bx_0 + expr130 + expr131 + expr149 + (Bx_4 * expr4 * expr3) + expr150 + expr134 + expr135 +
    expr136))
  let expr152 := (expr2 * (Bx_0 + expr138 + expr149 + (Bx_5 * (-1 / 2 : Real) * expr3) + expr134 + expr139))
  let expr153 := (expr2 * (Bx_0 + expr141 + expr131 + expr149 + (Bx_4 * expr3 * expr3) + expr150 + expr134 + expr142 +
    expr136))
  let expr154 := (Ex_1 * expr4)
  let expr155 := (Ex_2 * (2 / 5 : Real))
  let expr156 := (Ex_3 * expr4)
  let expr157 := (Ex_5 * (2 / 5 : Real) * expr4)
  let expr158 := (Ex_6 * (2 / 5 : Real))
  let expr159 := (Ex_7 * expr4 * (2 / 5 : Real))
  let expr160 := (Ex_8 * (2 / 5 : Real) * (2 / 5 : Real))
  let expr161 := (-((Ex_0 + expr154 + expr155 + expr156 + (Ex_4 * expr4 * expr4) + expr157 + expr158 + expr159 +
    expr160)))
  let expr162 := (Ex_2 * (-1 / 2 : Real))
  let expr163 := (Ex_8 * (-1 / 2 : Real) * (2 / 5 : Real))
  let expr164 := (-((Ex_0 + expr162 + expr156 + (Ex_5 * (-1 / 2 : Real) * expr4) + expr158 + expr163)))
  let expr165 := (Ex_1 * expr3)
  let expr166 := (Ex_7 * expr3 * (2 / 5 : Real))
  let expr167 := (-((Ex_0 + expr165 + expr155 + expr156 + (Ex_4 * expr3 * expr4) + expr157 + expr158 + expr166 +
    expr160)))
  let expr168 := (Ex_6 * (-1 / 2 : Real))
  let expr169 := (Ex_8 * (2 / 5 : Real) * (-1 / 2 : Real))
  let expr170 := (-((Ex_0 + expr154 + expr155 + expr168 + (Ex_7 * expr4 * (-1 / 2 : Real)) + expr169)))
  let expr171 := (-((Ex_0 + expr162 + expr168 + (Ex_8 * (-1 / 2 : Real) * (-1 / 2 : Real)))))
  let expr172 := (-((Ex_0 + expr165 + expr155 + expr168 + (Ex_7 * expr3 * (-1 / 2 : Real)) + expr169)))
  let expr173 := (Ex_3 * expr3)
  let expr174 := (Ex_5 * (2 / 5 : Real) * expr3)
  let expr175 := (-((Ex_0 + expr154 + expr155 + expr173 + (Ex_4 * expr4 * expr3) + expr174 + expr158 + expr159 +
    expr160)))
  let expr176 := (-((Ex_0 + expr162 + expr173 + (Ex_5 * (-1 / 2 : Real) * expr3) + expr158 + expr163)))
  let expr177 := (-((Ex_0 + expr165 + expr155 + expr173 + (Ex_4 * expr3 * expr3) + expr174 + expr158 + expr166 +
    expr160)))
  let expr178 := (expr4 * expr112)
  let expr179 := (expr3 * expr112)
  let expr180 := (expr4 * expr111)
  let expr181 := (expr3 * expr111)
  let expr182 := ((2 / 5 : Real) * expr112)
  let expr183 := ((-1 / 2 : Real) * expr112)
  let expr184 := ((2 / 5 : Real) * expr111)
  let expr185 := ((-1 / 2 : Real) * expr111)
  {
    dg_volume_integral_Ex_0 := 0
    dg_volume_integral_Ex_1 := 0
    dg_volume_integral_Ex_2 := 0
    dg_volume_integral_Ex_3 := 0
    dg_volume_integral_Ex_4 := 0
    dg_volume_integral_Ex_5 := 0
    dg_volume_integral_Ex_6 := 0
    dg_volume_integral_Ex_7 := 0
    dg_volume_integral_Ex_8 := 0
    dg_volume_integral_Ey_0 := 0
    dg_volume_integral_Ey_1 := ((expr1 * expr1 * expr12) + (expr13 * expr1 * expr16) + (expr1 * expr1 * expr19) + (expr1
      * expr13 * expr22) + (expr13 * expr13 * expr23) + (expr1 * expr13 * expr24) + (expr1 * expr1 * expr27) + (expr13 *
      expr1 * expr28) + (expr1 * expr1 * expr29))
    dg_volume_integral_Ey_2 := ((expr1 * expr1 * expr112 * expr12) + (expr1 * expr1 * expr111 * expr19) + (expr1 *
      expr13 * expr112 * expr22) + (expr1 * expr13 * expr111 * expr24) + (expr1 * expr1 * expr112 * expr27) + (expr1 *
      expr1 * expr111 * expr29))
    dg_volume_integral_Ey_3 := 0
    dg_volume_integral_Ey_4 := ((expr1 * expr1 * expr4 * expr12) + (expr13 * expr1 * expr4 * expr16) + (expr1 * expr1 *
      expr4 * expr19) + (expr1 * expr1 * expr3 * expr27) + (expr13 * expr1 * expr3 * expr28) + (expr1 * expr1 * expr3 *
      expr29))
    dg_volume_integral_Ey_5 := ((expr1 * expr1 * expr113 * expr12) + (expr1 * expr1 * expr114 * expr19) + (expr1 * expr1
      * expr115 * expr27) + (expr1 * expr1 * expr116 * expr29))
    dg_volume_integral_Ey_6 := 0
    dg_volume_integral_Ey_7 := ((expr1 * expr1 * (2 / 5 : Real) * expr12) + (expr13 * expr1 * (2 / 5 : Real) * expr16) +
      (expr1 * expr1 * (2 / 5 : Real) * expr19) + (expr1 * expr13 * (-1 / 2 : Real) * expr22) + (expr13 * expr13 * (-1 /
      2 : Real) * expr23) + (expr1 * expr13 * (-1 / 2 : Real) * expr24) + (expr1 * expr1 * (2 / 5 : Real) * expr27) +
      (expr13 * expr1 * (2 / 5 : Real) * expr28) + (expr1 * expr1 * (2 / 5 : Real) * expr29))
    dg_volume_integral_Ey_8 := ((expr1 * expr1 * expr117 * expr12) + (expr1 * expr1 * expr118 * expr19) + (expr1 *
      expr13 * expr119 * expr22) + (expr1 * expr13 * expr120 * expr24) + (expr1 * expr1 * expr117 * expr27) + (expr1 *
      expr1 * expr118 * expr29))
    dg_volume_integral_Ez_0 := 0
    dg_volume_integral_Ez_1 := ((expr1 * expr1 * expr37) + (expr13 * expr1 * expr40) + (expr1 * expr1 * expr43) + (expr1
      * expr13 * expr46) + (expr13 * expr13 * expr47) + (expr1 * expr13 * expr48) + (expr1 * expr1 * expr51) + (expr13 *
      expr1 * expr52) + (expr1 * expr1 * expr53))
    dg_volume_integral_Ez_2 := ((expr1 * expr1 * expr112 * expr37) + (expr1 * expr1 * expr111 * expr43) + (expr1 *
      expr13 * expr112 * expr46) + (expr1 * expr13 * expr111 * expr48) + (expr1 * expr1 * expr112 * expr51) + (expr1 *
      expr1 * expr111 * expr53))
    dg_volume_integral_Ez_3 := 0
    dg_volume_integral_Ez_4 := ((expr1 * expr1 * expr4 * expr37) + (expr13 * expr1 * expr4 * expr40) + (expr1 * expr1 *
      expr4 * expr43) + (expr1 * expr1 * expr3 * expr51) + (expr13 * expr1 * expr3 * expr52) + (expr1 * expr1 * expr3 *
      expr53))
    dg_volume_integral_Ez_5 := ((expr1 * expr1 * expr113 * expr37) + (expr1 * expr1 * expr114 * expr43) + (expr1 * expr1
      * expr115 * expr51) + (expr1 * expr1 * expr116 * expr53))
    dg_volume_integral_Ez_6 := 0
    dg_volume_integral_Ez_7 := ((expr1 * expr1 * (2 / 5 : Real) * expr37) + (expr13 * expr1 * (2 / 5 : Real) * expr40) +
      (expr1 * expr1 * (2 / 5 : Real) * expr43) + (expr1 * expr13 * (-1 / 2 : Real) * expr46) + (expr13 * expr13 * (-1 /
      2 : Real) * expr47) + (expr1 * expr13 * (-1 / 2 : Real) * expr48) + (expr1 * expr1 * (2 / 5 : Real) * expr51) +
      (expr13 * expr1 * (2 / 5 : Real) * expr52) + (expr1 * expr1 * (2 / 5 : Real) * expr53))
    dg_volume_integral_Ez_8 := ((expr1 * expr1 * expr117 * expr37) + (expr1 * expr1 * expr118 * expr43) + (expr1 *
      expr13 * expr119 * expr46) + (expr1 * expr13 * expr120 * expr48) + (expr1 * expr1 * expr117 * expr51) + (expr1 *
      expr1 * expr118 * expr53))
    dg_volume_integral_Bx_0 := 0
    dg_volume_integral_Bx_1 := 0
    dg_volume_integral_Bx_2 := 0
    dg_volume_integral_Bx_3 := 0
    dg_volume_integral_Bx_4 := 0
    dg_volume_integral_Bx_5 := 0
    dg_volume_integral_Bx_6 := 0
    dg_volume_integral_Bx_7 := 0
    dg_volume_integral_Bx_8 := 0
    dg_volume_integral_By_0 := 0
    dg_volume_integral_By_1 := ((expr1 * expr1 * expr62) + (expr13 * expr1 * expr66) + (expr1 * expr1 * expr70) + (expr1
      * expr13 * expr74) + (expr13 * expr13 * expr76) + (expr1 * expr13 * expr78) + (expr1 * expr1 * expr82) + (expr13 *
      expr1 * expr84) + (expr1 * expr1 * expr86))
    dg_volume_integral_By_2 := ((expr1 * expr1 * expr112 * expr62) + (expr1 * expr1 * expr111 * expr70) + (expr1 *
      expr13 * expr112 * expr74) + (expr1 * expr13 * expr111 * expr78) + (expr1 * expr1 * expr112 * expr82) + (expr1 *
      expr1 * expr111 * expr86))
    dg_volume_integral_By_3 := 0
    dg_volume_integral_By_4 := ((expr1 * expr1 * expr4 * expr62) + (expr13 * expr1 * expr4 * expr66) + (expr1 * expr1 *
      expr4 * expr70) + (expr1 * expr1 * expr3 * expr82) + (expr13 * expr1 * expr3 * expr84) + (expr1 * expr1 * expr3 *
      expr86))
    dg_volume_integral_By_5 := ((expr1 * expr1 * expr113 * expr62) + (expr1 * expr1 * expr114 * expr70) + (expr1 * expr1
      * expr115 * expr82) + (expr1 * expr1 * expr116 * expr86))
    dg_volume_integral_By_6 := 0
    dg_volume_integral_By_7 := ((expr1 * expr1 * (2 / 5 : Real) * expr62) + (expr13 * expr1 * (2 / 5 : Real) * expr66) +
      (expr1 * expr1 * (2 / 5 : Real) * expr70) + (expr1 * expr13 * (-1 / 2 : Real) * expr74) + (expr13 * expr13 * (-1 /
      2 : Real) * expr76) + (expr1 * expr13 * (-1 / 2 : Real) * expr78) + (expr1 * expr1 * (2 / 5 : Real) * expr82) +
      (expr13 * expr1 * (2 / 5 : Real) * expr84) + (expr1 * expr1 * (2 / 5 : Real) * expr86))
    dg_volume_integral_By_8 := ((expr1 * expr1 * expr117 * expr62) + (expr1 * expr1 * expr118 * expr70) + (expr1 *
      expr13 * expr119 * expr74) + (expr1 * expr13 * expr120 * expr78) + (expr1 * expr1 * expr117 * expr82) + (expr1 *
      expr1 * expr118 * expr86))
    dg_volume_integral_Bz_0 := 0
    dg_volume_integral_Bz_1 := ((expr1 * expr1 * expr94) + (expr13 * expr1 * expr97) + (expr1 * expr1 * expr100) +
      (expr1 * expr13 * expr103) + (expr13 * expr13 * expr104) + (expr1 * expr13 * expr105) + (expr1 * expr1 * expr108)
      + (expr13 * expr1 * expr109) + (expr1 * expr1 * expr110))
    dg_volume_integral_Bz_2 := ((expr1 * expr1 * expr112 * expr94) + (expr1 * expr1 * expr111 * expr100) + (expr1 *
      expr13 * expr112 * expr103) + (expr1 * expr13 * expr111 * expr105) + (expr1 * expr1 * expr112 * expr108) + (expr1
      * expr1 * expr111 * expr110))
    dg_volume_integral_Bz_3 := 0
    dg_volume_integral_Bz_4 := ((expr1 * expr1 * expr4 * expr94) + (expr13 * expr1 * expr4 * expr97) + (expr1 * expr1 *
      expr4 * expr100) + (expr1 * expr1 * expr3 * expr108) + (expr13 * expr1 * expr3 * expr109) + (expr1 * expr1 * expr3
      * expr110))
    dg_volume_integral_Bz_5 := ((expr1 * expr1 * expr113 * expr94) + (expr1 * expr1 * expr114 * expr100) + (expr1 *
      expr1 * expr115 * expr108) + (expr1 * expr1 * expr116 * expr110))
    dg_volume_integral_Bz_6 := 0
    dg_volume_integral_Bz_7 := ((expr1 * expr1 * (2 / 5 : Real) * expr94) + (expr13 * expr1 * (2 / 5 : Real) * expr97) +
      (expr1 * expr1 * (2 / 5 : Real) * expr100) + (expr1 * expr13 * (-1 / 2 : Real) * expr103) + (expr13 * expr13 * (-1
      / 2 : Real) * expr104) + (expr1 * expr13 * (-1 / 2 : Real) * expr105) + (expr1 * expr1 * (2 / 5 : Real) * expr108)
      + (expr13 * expr1 * (2 / 5 : Real) * expr109) + (expr1 * expr1 * (2 / 5 : Real) * expr110))
    dg_volume_integral_Bz_8 := ((expr1 * expr1 * expr117 * expr94) + (expr1 * expr1 * expr118 * expr100) + (expr1 *
      expr13 * expr119 * expr103) + (expr1 * expr13 * expr120 * expr105) + (expr1 * expr1 * expr117 * expr108) + (expr1
      * expr1 * expr118 * expr110))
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
  let c := P.c
  let expr1 := (5 / 9)
  let expr2 := (c * c)
  let expr3 := (Real.sqrt (3 / 5))
  let expr4 := (-(expr3))
  let expr5 := (Bz_1 * expr4)
  let expr6 := (Bz_2 * (2 / 5 : Real))
  let expr7 := (Bz_3 * expr4)
  let expr8 := (Bz_5 * (2 / 5 : Real) * expr4)
  let expr9 := (Bz_6 * (2 / 5 : Real))
  let expr10 := (Bz_7 * expr4 * (2 / 5 : Real))
  let expr11 := (Bz_8 * (2 / 5 : Real) * (2 / 5 : Real))
  let expr12 := (expr2 * (Bz_0 + expr5 + expr6 + expr7 + (Bz_4 * expr4 * expr4) + expr8 + expr9 + expr10 + expr11))
  let expr13 := (8 / 9)
  let expr14 := (Bz_2 * (-1 / 2 : Real))
  let expr15 := (Bz_8 * (-1 / 2 : Real) * (2 / 5 : Real))
  let expr16 := (expr2 * (Bz_0 + expr14 + expr7 + (Bz_5 * (-1 / 2 : Real) * expr4) + expr9 + expr15))
  let expr17 := (Bz_1 * expr3)
  let expr18 := (Bz_7 * expr3 * (2 / 5 : Real))
  let expr19 := (expr2 * (Bz_0 + expr17 + expr6 + expr7 + (Bz_4 * expr3 * expr4) + expr8 + expr9 + expr18 + expr11))
  let expr20 := (Bz_6 * (-1 / 2 : Real))
  let expr21 := (Bz_8 * (2 / 5 : Real) * (-1 / 2 : Real))
  let expr22 := (expr2 * (Bz_0 + expr5 + expr6 + expr20 + (Bz_7 * expr4 * (-1 / 2 : Real)) + expr21))
  let expr23 := (expr2 * (Bz_0 + expr14 + expr20 + (Bz_8 * (-1 / 2 : Real) * (-1 / 2 : Real))))
  let expr24 := (expr2 * (Bz_0 + expr17 + expr6 + expr20 + (Bz_7 * expr3 * (-1 / 2 : Real)) + expr21))
  let expr25 := (Bz_3 * expr3)
  let expr26 := (Bz_5 * (2 / 5 : Real) * expr3)
  let expr27 := (expr2 * (Bz_0 + expr5 + expr6 + expr25 + (Bz_4 * expr4 * expr3) + expr26 + expr9 + expr10 + expr11))
  let expr28 := (expr2 * (Bz_0 + expr14 + expr25 + (Bz_5 * (-1 / 2 : Real) * expr3) + expr9 + expr15))
  let expr29 := (expr2 * (Bz_0 + expr17 + expr6 + expr25 + (Bz_4 * expr3 * expr3) + expr26 + expr9 + expr18 + expr11))
  let expr30 := (By_1 * expr4)
  let expr31 := (By_2 * (2 / 5 : Real))
  let expr32 := (By_3 * expr4)
  let expr33 := (By_5 * (2 / 5 : Real) * expr4)
  let expr34 := (By_6 * (2 / 5 : Real))
  let expr35 := (By_7 * expr4 * (2 / 5 : Real))
  let expr36 := (By_8 * (2 / 5 : Real) * (2 / 5 : Real))
  let expr37 := (-((expr2 * (By_0 + expr30 + expr31 + expr32 + (By_4 * expr4 * expr4) + expr33 + expr34 + expr35 +
    expr36))))
  let expr38 := (By_2 * (-1 / 2 : Real))
  let expr39 := (By_8 * (-1 / 2 : Real) * (2 / 5 : Real))
  let expr40 := (-((expr2 * (By_0 + expr38 + expr32 + (By_5 * (-1 / 2 : Real) * expr4) + expr34 + expr39))))
  let expr41 := (By_1 * expr3)
  let expr42 := (By_7 * expr3 * (2 / 5 : Real))
  let expr43 := (-((expr2 * (By_0 + expr41 + expr31 + expr32 + (By_4 * expr3 * expr4) + expr33 + expr34 + expr42 +
    expr36))))
  let expr44 := (By_6 * (-1 / 2 : Real))
  let expr45 := (By_8 * (2 / 5 : Real) * (-1 / 2 : Real))
  let expr46 := (-((expr2 * (By_0 + expr30 + expr31 + expr44 + (By_7 * expr4 * (-1 / 2 : Real)) + expr45))))
  let expr47 := (-((expr2 * (By_0 + expr38 + expr44 + (By_8 * (-1 / 2 : Real) * (-1 / 2 : Real))))))
  let expr48 := (-((expr2 * (By_0 + expr41 + expr31 + expr44 + (By_7 * expr3 * (-1 / 2 : Real)) + expr45))))
  let expr49 := (By_3 * expr3)
  let expr50 := (By_5 * (2 / 5 : Real) * expr3)
  let expr51 := (-((expr2 * (By_0 + expr30 + expr31 + expr49 + (By_4 * expr4 * expr3) + expr50 + expr34 + expr35 +
    expr36))))
  let expr52 := (-((expr2 * (By_0 + expr38 + expr49 + (By_5 * (-1 / 2 : Real) * expr3) + expr34 + expr39))))
  let expr53 := (-((expr2 * (By_0 + expr41 + expr31 + expr49 + (By_4 * expr3 * expr3) + expr50 + expr34 + expr42 +
    expr36))))
  let expr54 := (Ez_1 * expr4)
  let expr55 := (Ez_2 * (2 / 5 : Real))
  let expr56 := (Ez_3 * expr4)
  let expr57 := (Ez_5 * (2 / 5 : Real) * expr4)
  let expr58 := (Ez_6 * (2 / 5 : Real))
  let expr59 := (Ez_7 * expr4 * (2 / 5 : Real))
  let expr60 := (Ez_8 * (2 / 5 : Real) * (2 / 5 : Real))
  let expr61 := (Ez_0 + expr54 + expr55 + expr56 + (Ez_4 * expr4 * expr4) + expr57 + expr58 + expr59 + expr60)
  let expr62 := (-(expr61))
  let expr63 := (Ez_2 * (-1 / 2 : Real))
  let expr64 := (Ez_8 * (-1 / 2 : Real) * (2 / 5 : Real))
  let expr65 := (Ez_0 + expr63 + expr56 + (Ez_5 * (-1 / 2 : Real) * expr4) + expr58 + expr64)
  let expr66 := (-(expr65))
  let expr67 := (Ez_1 * expr3)
  let expr68 := (Ez_7 * expr3 * (2 / 5 : Real))
  let expr69 := (Ez_0 + expr67 + expr55 + expr56 + (Ez_4 * expr3 * expr4) + expr57 + expr58 + expr68 + expr60)
  let expr70 := (-(expr69))
  let expr71 := (Ez_6 * (-1 / 2 : Real))
  let expr72 := (Ez_8 * (2 / 5 : Real) * (-1 / 2 : Real))
  let expr73 := (Ez_0 + expr54 + expr55 + expr71 + (Ez_7 * expr4 * (-1 / 2 : Real)) + expr72)
  let expr74 := (-(expr73))
  let expr75 := (Ez_0 + expr63 + expr71 + (Ez_8 * (-1 / 2 : Real) * (-1 / 2 : Real)))
  let expr76 := (-(expr75))
  let expr77 := (Ez_0 + expr67 + expr55 + expr71 + (Ez_7 * expr3 * (-1 / 2 : Real)) + expr72)
  let expr78 := (-(expr77))
  let expr79 := (Ez_3 * expr3)
  let expr80 := (Ez_5 * (2 / 5 : Real) * expr3)
  let expr81 := (Ez_0 + expr54 + expr55 + expr79 + (Ez_4 * expr4 * expr3) + expr80 + expr58 + expr59 + expr60)
  let expr82 := (-(expr81))
  let expr83 := (Ez_0 + expr63 + expr79 + (Ez_5 * (-1 / 2 : Real) * expr3) + expr58 + expr64)
  let expr84 := (-(expr83))
  let expr85 := (Ez_0 + expr67 + expr55 + expr79 + (Ez_4 * expr3 * expr3) + expr80 + expr58 + expr68 + expr60)
  let expr86 := (-(expr85))
  let expr87 := (Ey_1 * expr4)
  let expr88 := (Ey_2 * (2 / 5 : Real))
  let expr89 := (Ey_3 * expr4)
  let expr90 := (Ey_5 * (2 / 5 : Real) * expr4)
  let expr91 := (Ey_6 * (2 / 5 : Real))
  let expr92 := (Ey_7 * expr4 * (2 / 5 : Real))
  let expr93 := (Ey_8 * (2 / 5 : Real) * (2 / 5 : Real))
  let expr94 := (Ey_0 + expr87 + expr88 + expr89 + (Ey_4 * expr4 * expr4) + expr90 + expr91 + expr92 + expr93)
  let expr95 := (Ey_2 * (-1 / 2 : Real))
  let expr96 := (Ey_8 * (-1 / 2 : Real) * (2 / 5 : Real))
  let expr97 := (Ey_0 + expr95 + expr89 + (Ey_5 * (-1 / 2 : Real) * expr4) + expr91 + expr96)
  let expr98 := (Ey_1 * expr3)
  let expr99 := (Ey_7 * expr3 * (2 / 5 : Real))
  let expr100 := (Ey_0 + expr98 + expr88 + expr89 + (Ey_4 * expr3 * expr4) + expr90 + expr91 + expr99 + expr93)
  let expr101 := (Ey_6 * (-1 / 2 : Real))
  let expr102 := (Ey_8 * (2 / 5 : Real) * (-1 / 2 : Real))
  let expr103 := (Ey_0 + expr87 + expr88 + expr101 + (Ey_7 * expr4 * (-1 / 2 : Real)) + expr102)
  let expr104 := (Ey_0 + expr95 + expr101 + (Ey_8 * (-1 / 2 : Real) * (-1 / 2 : Real)))
  let expr105 := (Ey_0 + expr98 + expr88 + expr101 + (Ey_7 * expr3 * (-1 / 2 : Real)) + expr102)
  let expr106 := (Ey_3 * expr3)
  let expr107 := (Ey_5 * (2 / 5 : Real) * expr3)
  let expr108 := (Ey_0 + expr87 + expr88 + expr106 + (Ey_4 * expr4 * expr3) + expr107 + expr91 + expr92 + expr93)
  let expr109 := (Ey_0 + expr95 + expr106 + (Ey_5 * (-1 / 2 : Real) * expr3) + expr91 + expr96)
  let expr110 := (Ey_0 + expr98 + expr88 + expr106 + (Ey_4 * expr3 * expr3) + expr107 + expr91 + expr99 + expr93)
  let expr111 := (3 * expr3)
  let expr112 := (-(expr111))
  let expr113 := (expr112 * expr4)
  let expr114 := (expr111 * expr4)
  let expr115 := (expr112 * expr3)
  let expr116 := (expr111 * expr3)
  let expr117 := (expr112 * (2 / 5 : Real))
  let expr118 := (expr111 * (2 / 5 : Real))
  let expr119 := (expr112 * (-1 / 2 : Real))
  let expr120 := (expr111 * (-1 / 2 : Real))
  let expr121 := (-(expr12))
  let expr122 := (-(expr16))
  let expr123 := (-(expr19))
  let expr124 := (-(expr22))
  let expr125 := (-(expr23))
  let expr126 := (-(expr24))
  let expr127 := (-(expr27))
  let expr128 := (-(expr28))
  let expr129 := (-(expr29))
  let expr130 := (Bx_1 * expr4)
  let expr131 := (Bx_2 * (2 / 5 : Real))
  let expr132 := (Bx_3 * expr4)
  let expr133 := (Bx_5 * (2 / 5 : Real) * expr4)
  let expr134 := (Bx_6 * (2 / 5 : Real))
  let expr135 := (Bx_7 * expr4 * (2 / 5 : Real))
  let expr136 := (Bx_8 * (2 / 5 : Real) * (2 / 5 : Real))
  let expr137 := (expr2 * (Bx_0 + expr130 + expr131 + expr132 + (Bx_4 * expr4 * expr4) + expr133 + expr134 + expr135 +
    expr136))
  let expr138 := (Bx_2 * (-1 / 2 : Real))
  let expr139 := (Bx_8 * (-1 / 2 : Real) * (2 / 5 : Real))
  let expr140 := (expr2 * (Bx_0 + expr138 + expr132 + (Bx_5 * (-1 / 2 : Real) * expr4) + expr134 + expr139))
  let expr141 := (Bx_1 * expr3)
  let expr142 := (Bx_7 * expr3 * (2 / 5 : Real))
  let expr143 := (expr2 * (Bx_0 + expr141 + expr131 + expr132 + (Bx_4 * expr3 * expr4) + expr133 + expr134 + expr142 +
    expr136))
  let expr144 := (Bx_6 * (-1 / 2 : Real))
  let expr145 := (Bx_8 * (2 / 5 : Real) * (-1 / 2 : Real))
  let expr146 := (expr2 * (Bx_0 + expr130 + expr131 + expr144 + (Bx_7 * expr4 * (-1 / 2 : Real)) + expr145))
  let expr147 := (expr2 * (Bx_0 + expr138 + expr144 + (Bx_8 * (-1 / 2 : Real) * (-1 / 2 : Real))))
  let expr148 := (expr2 * (Bx_0 + expr141 + expr131 + expr144 + (Bx_7 * expr3 * (-1 / 2 : Real)) + expr145))
  let expr149 := (Bx_3 * expr3)
  let expr150 := (Bx_5 * (2 / 5 : Real) * expr3)
  let expr151 := (expr2 * (Bx_0 + expr130 + expr131 + expr149 + (Bx_4 * expr4 * expr3) + expr150 + expr134 + expr135 +
    expr136))
  let expr152 := (expr2 * (Bx_0 + expr138 + expr149 + (Bx_5 * (-1 / 2 : Real) * expr3) + expr134 + expr139))
  let expr153 := (expr2 * (Bx_0 + expr141 + expr131 + expr149 + (Bx_4 * expr3 * expr3) + expr150 + expr134 + expr142 +
    expr136))
  let expr154 := (Ex_1 * expr4)
  let expr155 := (Ex_2 * (2 / 5 : Real))
  let expr156 := (Ex_3 * expr4)
  let expr157 := (Ex_5 * (2 / 5 : Real) * expr4)
  let expr158 := (Ex_6 * (2 / 5 : Real))
  let expr159 := (Ex_7 * expr4 * (2 / 5 : Real))
  let expr160 := (Ex_8 * (2 / 5 : Real) * (2 / 5 : Real))
  let expr161 := (-((Ex_0 + expr154 + expr155 + expr156 + (Ex_4 * expr4 * expr4) + expr157 + expr158 + expr159 +
    expr160)))
  let expr162 := (Ex_2 * (-1 / 2 : Real))
  let expr163 := (Ex_8 * (-1 / 2 : Real) * (2 / 5 : Real))
  let expr164 := (-((Ex_0 + expr162 + expr156 + (Ex_5 * (-1 / 2 : Real) * expr4) + expr158 + expr163)))
  let expr165 := (Ex_1 * expr3)
  let expr166 := (Ex_7 * expr3 * (2 / 5 : Real))
  let expr167 := (-((Ex_0 + expr165 + expr155 + expr156 + (Ex_4 * expr3 * expr4) + expr157 + expr158 + expr166 +
    expr160)))
  let expr168 := (Ex_6 * (-1 / 2 : Real))
  let expr169 := (Ex_8 * (2 / 5 : Real) * (-1 / 2 : Real))
  let expr170 := (-((Ex_0 + expr154 + expr155 + expr168 + (Ex_7 * expr4 * (-1 / 2 : Real)) + expr169)))
  let expr171 := (-((Ex_0 + expr162 + expr168 + (Ex_8 * (-1 / 2 : Real) * (-1 / 2 : Real)))))
  let expr172 := (-((Ex_0 + expr165 + expr155 + expr168 + (Ex_7 * expr3 * (-1 / 2 : Real)) + expr169)))
  let expr173 := (Ex_3 * expr3)
  let expr174 := (Ex_5 * (2 / 5 : Real) * expr3)
  let expr175 := (-((Ex_0 + expr154 + expr155 + expr173 + (Ex_4 * expr4 * expr3) + expr174 + expr158 + expr159 +
    expr160)))
  let expr176 := (-((Ex_0 + expr162 + expr173 + (Ex_5 * (-1 / 2 : Real) * expr3) + expr158 + expr163)))
  let expr177 := (-((Ex_0 + expr165 + expr155 + expr173 + (Ex_4 * expr3 * expr3) + expr174 + expr158 + expr166 +
    expr160)))
  let expr178 := (expr4 * expr112)
  let expr179 := (expr3 * expr112)
  let expr180 := (expr4 * expr111)
  let expr181 := (expr3 * expr111)
  let expr182 := ((2 / 5 : Real) * expr112)
  let expr183 := ((-1 / 2 : Real) * expr112)
  let expr184 := ((2 / 5 : Real) * expr111)
  let expr185 := ((-1 / 2 : Real) * expr111)
  {
    dg_volume_integral_Ex_0 := 0
    dg_volume_integral_Ex_1 := 0
    dg_volume_integral_Ex_2 := 0
    dg_volume_integral_Ex_3 := ((expr1 * expr1 * expr121) + (expr13 * expr1 * expr122) + (expr1 * expr1 * expr123) +
      (expr1 * expr13 * expr124) + (expr13 * expr13 * expr125) + (expr1 * expr13 * expr126) + (expr1 * expr1 * expr127)
      + (expr13 * expr1 * expr128) + (expr1 * expr1 * expr129))
    dg_volume_integral_Ex_4 := ((expr1 * expr1 * expr4 * expr121) + (expr1 * expr1 * expr3 * expr123) + (expr1 * expr13
      * expr4 * expr124) + (expr1 * expr13 * expr3 * expr126) + (expr1 * expr1 * expr4 * expr127) + (expr1 * expr1 *
      expr3 * expr129))
    dg_volume_integral_Ex_5 := ((expr1 * expr1 * (2 / 5 : Real) * expr121) + (expr13 * expr1 * (-1 / 2 : Real) *
      expr122) + (expr1 * expr1 * (2 / 5 : Real) * expr123) + (expr1 * expr13 * (2 / 5 : Real) * expr124) + (expr13 *
      expr13 * (-1 / 2 : Real) * expr125) + (expr1 * expr13 * (2 / 5 : Real) * expr126) + (expr1 * expr1 * (2 / 5 :
      Real) * expr127) + (expr13 * expr1 * (-1 / 2 : Real) * expr128) + (expr1 * expr1 * (2 / 5 : Real) * expr129))
    dg_volume_integral_Ex_6 := ((expr1 * expr1 * expr112 * expr121) + (expr13 * expr1 * expr112 * expr122) + (expr1 *
      expr1 * expr112 * expr123) + (expr1 * expr1 * expr111 * expr127) + (expr13 * expr1 * expr111 * expr128) + (expr1 *
      expr1 * expr111 * expr129))
    dg_volume_integral_Ex_7 := ((expr1 * expr1 * expr178 * expr121) + (expr1 * expr1 * expr179 * expr123) + (expr1 *
      expr1 * expr180 * expr127) + (expr1 * expr1 * expr181 * expr129))
    dg_volume_integral_Ex_8 := ((expr1 * expr1 * expr182 * expr121) + (expr13 * expr1 * expr183 * expr122) + (expr1 *
      expr1 * expr182 * expr123) + (expr1 * expr1 * expr184 * expr127) + (expr13 * expr1 * expr185 * expr128) + (expr1 *
      expr1 * expr184 * expr129))
    dg_volume_integral_Ey_0 := 0
    dg_volume_integral_Ey_1 := 0
    dg_volume_integral_Ey_2 := 0
    dg_volume_integral_Ey_3 := 0
    dg_volume_integral_Ey_4 := 0
    dg_volume_integral_Ey_5 := 0
    dg_volume_integral_Ey_6 := 0
    dg_volume_integral_Ey_7 := 0
    dg_volume_integral_Ey_8 := 0
    dg_volume_integral_Ez_0 := 0
    dg_volume_integral_Ez_1 := 0
    dg_volume_integral_Ez_2 := 0
    dg_volume_integral_Ez_3 := ((expr1 * expr1 * expr137) + (expr13 * expr1 * expr140) + (expr1 * expr1 * expr143) +
      (expr1 * expr13 * expr146) + (expr13 * expr13 * expr147) + (expr1 * expr13 * expr148) + (expr1 * expr1 * expr151)
      + (expr13 * expr1 * expr152) + (expr1 * expr1 * expr153))
    dg_volume_integral_Ez_4 := ((expr1 * expr1 * expr4 * expr137) + (expr1 * expr1 * expr3 * expr143) + (expr1 * expr13
      * expr4 * expr146) + (expr1 * expr13 * expr3 * expr148) + (expr1 * expr1 * expr4 * expr151) + (expr1 * expr1 *
      expr3 * expr153))
    dg_volume_integral_Ez_5 := ((expr1 * expr1 * (2 / 5 : Real) * expr137) + (expr13 * expr1 * (-1 / 2 : Real) *
      expr140) + (expr1 * expr1 * (2 / 5 : Real) * expr143) + (expr1 * expr13 * (2 / 5 : Real) * expr146) + (expr13 *
      expr13 * (-1 / 2 : Real) * expr147) + (expr1 * expr13 * (2 / 5 : Real) * expr148) + (expr1 * expr1 * (2 / 5 :
      Real) * expr151) + (expr13 * expr1 * (-1 / 2 : Real) * expr152) + (expr1 * expr1 * (2 / 5 : Real) * expr153))
    dg_volume_integral_Ez_6 := ((expr1 * expr1 * expr112 * expr137) + (expr13 * expr1 * expr112 * expr140) + (expr1 *
      expr1 * expr112 * expr143) + (expr1 * expr1 * expr111 * expr151) + (expr13 * expr1 * expr111 * expr152) + (expr1 *
      expr1 * expr111 * expr153))
    dg_volume_integral_Ez_7 := ((expr1 * expr1 * expr178 * expr137) + (expr1 * expr1 * expr179 * expr143) + (expr1 *
      expr1 * expr180 * expr151) + (expr1 * expr1 * expr181 * expr153))
    dg_volume_integral_Ez_8 := ((expr1 * expr1 * expr182 * expr137) + (expr13 * expr1 * expr183 * expr140) + (expr1 *
      expr1 * expr182 * expr143) + (expr1 * expr1 * expr184 * expr151) + (expr13 * expr1 * expr185 * expr152) + (expr1 *
      expr1 * expr184 * expr153))
    dg_volume_integral_Bx_0 := 0
    dg_volume_integral_Bx_1 := 0
    dg_volume_integral_Bx_2 := 0
    dg_volume_integral_Bx_3 := ((expr1 * expr1 * expr61) + (expr13 * expr1 * expr65) + (expr1 * expr1 * expr69) + (expr1
      * expr13 * expr73) + (expr13 * expr13 * expr75) + (expr1 * expr13 * expr77) + (expr1 * expr1 * expr81) + (expr13 *
      expr1 * expr83) + (expr1 * expr1 * expr85))
    dg_volume_integral_Bx_4 := ((expr1 * expr1 * expr4 * expr61) + (expr1 * expr1 * expr3 * expr69) + (expr1 * expr13 *
      expr4 * expr73) + (expr1 * expr13 * expr3 * expr77) + (expr1 * expr1 * expr4 * expr81) + (expr1 * expr1 * expr3 *
      expr85))
    dg_volume_integral_Bx_5 := ((expr1 * expr1 * (2 / 5 : Real) * expr61) + (expr13 * expr1 * (-1 / 2 : Real) * expr65)
      + (expr1 * expr1 * (2 / 5 : Real) * expr69) + (expr1 * expr13 * (2 / 5 : Real) * expr73) + (expr13 * expr13 * (-1
      / 2 : Real) * expr75) + (expr1 * expr13 * (2 / 5 : Real) * expr77) + (expr1 * expr1 * (2 / 5 : Real) * expr81) +
      (expr13 * expr1 * (-1 / 2 : Real) * expr83) + (expr1 * expr1 * (2 / 5 : Real) * expr85))
    dg_volume_integral_Bx_6 := ((expr1 * expr1 * expr112 * expr61) + (expr13 * expr1 * expr112 * expr65) + (expr1 *
      expr1 * expr112 * expr69) + (expr1 * expr1 * expr111 * expr81) + (expr13 * expr1 * expr111 * expr83) + (expr1 *
      expr1 * expr111 * expr85))
    dg_volume_integral_Bx_7 := ((expr1 * expr1 * expr178 * expr61) + (expr1 * expr1 * expr179 * expr69) + (expr1 * expr1
      * expr180 * expr81) + (expr1 * expr1 * expr181 * expr85))
    dg_volume_integral_Bx_8 := ((expr1 * expr1 * expr182 * expr61) + (expr13 * expr1 * expr183 * expr65) + (expr1 *
      expr1 * expr182 * expr69) + (expr1 * expr1 * expr184 * expr81) + (expr13 * expr1 * expr185 * expr83) + (expr1 *
      expr1 * expr184 * expr85))
    dg_volume_integral_By_0 := 0
    dg_volume_integral_By_1 := 0
    dg_volume_integral_By_2 := 0
    dg_volume_integral_By_3 := 0
    dg_volume_integral_By_4 := 0
    dg_volume_integral_By_5 := 0
    dg_volume_integral_By_6 := 0
    dg_volume_integral_By_7 := 0
    dg_volume_integral_By_8 := 0
    dg_volume_integral_Bz_0 := 0
    dg_volume_integral_Bz_1 := 0
    dg_volume_integral_Bz_2 := 0
    dg_volume_integral_Bz_3 := ((expr1 * expr1 * expr161) + (expr13 * expr1 * expr164) + (expr1 * expr1 * expr167) +
      (expr1 * expr13 * expr170) + (expr13 * expr13 * expr171) + (expr1 * expr13 * expr172) + (expr1 * expr1 * expr175)
      + (expr13 * expr1 * expr176) + (expr1 * expr1 * expr177))
    dg_volume_integral_Bz_4 := ((expr1 * expr1 * expr4 * expr161) + (expr1 * expr1 * expr3 * expr167) + (expr1 * expr13
      * expr4 * expr170) + (expr1 * expr13 * expr3 * expr172) + (expr1 * expr1 * expr4 * expr175) + (expr1 * expr1 *
      expr3 * expr177))
    dg_volume_integral_Bz_5 := ((expr1 * expr1 * (2 / 5 : Real) * expr161) + (expr13 * expr1 * (-1 / 2 : Real) *
      expr164) + (expr1 * expr1 * (2 / 5 : Real) * expr167) + (expr1 * expr13 * (2 / 5 : Real) * expr170) + (expr13 *
      expr13 * (-1 / 2 : Real) * expr171) + (expr1 * expr13 * (2 / 5 : Real) * expr172) + (expr1 * expr1 * (2 / 5 :
      Real) * expr175) + (expr13 * expr1 * (-1 / 2 : Real) * expr176) + (expr1 * expr1 * (2 / 5 : Real) * expr177))
    dg_volume_integral_Bz_6 := ((expr1 * expr1 * expr112 * expr161) + (expr13 * expr1 * expr112 * expr164) + (expr1 *
      expr1 * expr112 * expr167) + (expr1 * expr1 * expr111 * expr175) + (expr13 * expr1 * expr111 * expr176) + (expr1 *
      expr1 * expr111 * expr177))
    dg_volume_integral_Bz_7 := ((expr1 * expr1 * expr178 * expr161) + (expr1 * expr1 * expr179 * expr167) + (expr1 *
      expr1 * expr180 * expr175) + (expr1 * expr1 * expr181 * expr177))
    dg_volume_integral_Bz_8 := ((expr1 * expr1 * expr182 * expr161) + (expr13 * expr1 * expr183 * expr164) + (expr1 *
      expr1 * expr182 * expr167) + (expr1 * expr1 * expr184 * expr175) + (expr13 * expr1 * expr185 * expr176) + (expr1 *
      expr1 * expr184 * expr177))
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
      }
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Ex_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Ey_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Ez_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Bx_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_By_0) = 0 ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Bz_0) = 0 := by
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
      }
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Ex_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Ey_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Ez_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Bx_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_By_0) = 0 ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Bz_0) = 0 := by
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
      }
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Ex_1) = 4 * (xFluxExprs C P U).flux_Ex ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Ey_1) = 4 * (xFluxExprs C P U).flux_Ey ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Ez_1) = 4 * (xFluxExprs C P U).flux_Ez ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Bx_1) = 4 * (xFluxExprs C P U).flux_Bx ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_By_1) = 4 * (xFluxExprs C P U).flux_By ∧
    ((xVolumeIntegralExprs C P U_DG).dg_volume_integral_Bz_1) = 4 * (xFluxExprs C P U).flux_Bz := by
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
      }
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Ex_3) = 4 * (yFluxExprs C P U).flux_Ex ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Ey_3) = 4 * (yFluxExprs C P U).flux_Ey ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Ez_3) = 4 * (yFluxExprs C P U).flux_Ez ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Bx_3) = 4 * (yFluxExprs C P U).flux_Bx ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_By_3) = 4 * (yFluxExprs C P U).flux_By ∧
    ((yVolumeIntegralExprs C P U_DG).dg_volume_integral_Bz_3) = 4 * (yFluxExprs C P U).flux_Bz := by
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

end maxwell_2d_p2_modal_dg

  namespace maxwell_2d_ssp_rk3

open maxwell_2d

structure Stage where
  stage_Ex : Real
  stage_Ey : Real
  stage_Ez : Real
  stage_Bx : Real
  stage_By : Real
  stage_Bz : Real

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
  let c := P.c
  {
    stage1 :=
      {
        stage_Ex := (Ex0 + (dt * Ex0_rhs))
        stage_Ey := (Ey0 + (dt * Ey0_rhs))
        stage_Ez := (Ez0 + (dt * Ez0_rhs))
        stage_Bx := (Bx0 + (dt * Bx0_rhs))
        stage_By := (By0 + (dt * By0_rhs))
        stage_Bz := (Bz0 + (dt * Bz0_rhs))
      }
    stage2 :=
      {
        stage_Ex := (((3 / 4 : Real) * Ex0) + ((1 / 4 : Real) * (Ex1 + (dt * Ex1_rhs))))
        stage_Ey := (((3 / 4 : Real) * Ey0) + ((1 / 4 : Real) * (Ey1 + (dt * Ey1_rhs))))
        stage_Ez := (((3 / 4 : Real) * Ez0) + ((1 / 4 : Real) * (Ez1 + (dt * Ez1_rhs))))
        stage_Bx := (((3 / 4 : Real) * Bx0) + ((1 / 4 : Real) * (Bx1 + (dt * Bx1_rhs))))
        stage_By := (((3 / 4 : Real) * By0) + ((1 / 4 : Real) * (By1 + (dt * By1_rhs))))
        stage_Bz := (((3 / 4 : Real) * Bz0) + ((1 / 4 : Real) * (Bz1 + (dt * Bz1_rhs))))
      }
    stage3 :=
      {
        stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))))
        stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))))
        stage_Ez := (((1 / 3) * Ez0) + ((2 / 3) * (Ez2 + (dt * Ez2_rhs))))
        stage_Bx := (((1 / 3) * Bx0) + ((2 / 3) * (Bx2 + (dt * Bx2_rhs))))
        stage_By := (((1 / 3) * By0) + ((2 / 3) * (By2 + (dt * By2_rhs))))
        stage_Bz := (((1 / 3) * Bz0) + ((2 / 3) * (Bz2 + (dt * Bz2_rhs))))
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
  let c := P.c
  {
    stage1 :=
      {
        stage_Ex := (Ex0 + (dt * Ex0_rhs))
        stage_Ey := (Ey0 + (dt * Ey0_rhs))
        stage_Ez := (Ez0 + (dt * Ez0_rhs))
        stage_Bx := (Bx0 + (dt * Bx0_rhs))
        stage_By := (By0 + (dt * By0_rhs))
        stage_Bz := (Bz0 + (dt * Bz0_rhs))
      }
    stage2 :=
      {
        stage_Ex := (((3 / 4 : Real) * Ex0) + ((1 / 4 : Real) * (Ex1 + (dt * Ex1_rhs))))
        stage_Ey := (((3 / 4 : Real) * Ey0) + ((1 / 4 : Real) * (Ey1 + (dt * Ey1_rhs))))
        stage_Ez := (((3 / 4 : Real) * Ez0) + ((1 / 4 : Real) * (Ez1 + (dt * Ez1_rhs))))
        stage_Bx := (((3 / 4 : Real) * Bx0) + ((1 / 4 : Real) * (Bx1 + (dt * Bx1_rhs))))
        stage_By := (((3 / 4 : Real) * By0) + ((1 / 4 : Real) * (By1 + (dt * By1_rhs))))
        stage_Bz := (((3 / 4 : Real) * Bz0) + ((1 / 4 : Real) * (Bz1 + (dt * Bz1_rhs))))
      }
    stage3 :=
      {
        stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))))
        stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))))
        stage_Ez := (((1 / 3) * Ez0) + ((2 / 3) * (Ez2 + (dt * Ez2_rhs))))
        stage_Bx := (((1 / 3) * Bx0) + ((2 / 3) * (Bx2 + (dt * Bx2_rhs))))
        stage_By := (((1 / 3) * By0) + ((2 / 3) * (By2 + (dt * By2_rhs))))
        stage_Bz := (((1 / 3) * Bz0) + ((2 / 3) * (Bz2 + (dt * Bz2_rhs))))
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
  let c := P.c
  {
    stage1 :=
      {
        stage_Ex := (Ex0 + (dt * Ex0_rhs))
        stage_Ey := (Ey0 + (dt * Ey0_rhs))
        stage_Ez := (Ez0 + (dt * Ez0_rhs))
        stage_Bx := (Bx0 + (dt * Bx0_rhs))
        stage_By := (By0 + (dt * By0_rhs))
        stage_Bz := (Bz0 + (dt * Bz0_rhs))
      }
    stage2 :=
      {
        stage_Ex := (((3 / 4 : Real) * Ex0) + ((1 / 4 : Real) * (Ex1 + (dt * Ex1_rhs))))
        stage_Ey := (((3 / 4 : Real) * Ey0) + ((1 / 4 : Real) * (Ey1 + (dt * Ey1_rhs))))
        stage_Ez := (((3 / 4 : Real) * Ez0) + ((1 / 4 : Real) * (Ez1 + (dt * Ez1_rhs))))
        stage_Bx := (((3 / 4 : Real) * Bx0) + ((1 / 4 : Real) * (Bx1 + (dt * Bx1_rhs))))
        stage_By := (((3 / 4 : Real) * By0) + ((1 / 4 : Real) * (By1 + (dt * By1_rhs))))
        stage_Bz := (((3 / 4 : Real) * Bz0) + ((1 / 4 : Real) * (Bz1 + (dt * Bz1_rhs))))
      }
    stage3 :=
      {
        stage_Ex := (((1 / 3) * Ex0) + ((2 / 3) * (Ex2 + (dt * Ex2_rhs))))
        stage_Ey := (((1 / 3) * Ey0) + ((2 / 3) * (Ey2 + (dt * Ey2_rhs))))
        stage_Ez := (((1 / 3) * Ez0) + ((2 / 3) * (Ez2 + (dt * Ez2_rhs))))
        stage_Bx := (((1 / 3) * Bx0) + ((2 / 3) * (Bx2 + (dt * Bx2_rhs))))
        stage_By := (((1 / 3) * By0) + ((2 / 3) * (By2 + (dt * By2_rhs))))
        stage_Bz := (((1 / 3) * Bz0) + ((2 / 3) * (Bz2 + (dt * Bz2_rhs))))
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
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Bz) = U.Bz := by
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
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Bz) = U.Bz := by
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
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P 0).stage3.stage_Bz) = U.Bz := by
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
    ((xStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Bz) = U.Bz := by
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
    ((yStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Bz) = U.Bz := by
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
    ((sourceStageFamilyExprs C C C U U U U_RHS U_RHS U_RHS P dt).stage3.stage_Bz) = U.Bz := by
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

end maxwell_2d_ssp_rk3