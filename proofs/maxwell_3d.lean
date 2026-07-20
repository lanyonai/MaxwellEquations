import Mathlib

set_option linter.unusedVariables false
set_option linter.unusedTactic false
set_option maxHeartbeats 1000000

namespace maxwell_3d

structure Coordinates where
  x : Real
  y : Real
  z : Real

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

structure Fluxes3D where
  xFlux : Flux
  yFlux : Flux
  zFlux : Flux

noncomputable def xFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let z := C.z
  let c := P.c
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  {
    flux_Ex := 0.0
    flux_Ey := ((c * c) * Bz)
    flux_Ez := -(((c * c) * By))
    flux_Bx := 0.0
    flux_By := -(Ez)
    flux_Bz := Ey
  }

noncomputable def yFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let z := C.z
  let c := P.c
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  {
    flux_Ex := -(((c * c) * Bz))
    flux_Ey := 0.0
    flux_Ez := ((c * c) * Bx)
    flux_Bx := Ez
    flux_By := 0.0
    flux_Bz := -(Ex)
  }

noncomputable def zFluxExprs (C : Coordinates) (P : Parameters) (U : State) : Flux :=
  let x := C.x
  let y := C.y
  let z := C.z
  let c := P.c
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  {
    flux_Ex := ((c * c) * By)
    flux_Ey := -(((c * c) * Bx))
    flux_Ez := 0.0
    flux_Bx := -(Ey)
    flux_By := Ex
    flux_Bz := 0.0
  }

noncomputable def fluxes (C : Coordinates) (P : Parameters) (U : State) : Fluxes3D :=
  {
    xFlux := xFluxExprs C P U
    yFlux := yFluxExprs C P U
    zFlux := zFluxExprs C P U
  }

structure WaveSpeed where
  mu1 : Real
  mu2 : Real
  mu3 : Real
  mu4 : Real
  mu5 : Real
  mu6 : Real

structure WaveSpeedEstimate3D where
  xWaveSpeed : WaveSpeed
  yWaveSpeed : WaveSpeed
  zWaveSpeed : WaveSpeed

noncomputable def xWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let z := C.z
  let c := P.c
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  {
    mu1 := -(c)
    mu2 := -(c)
    mu3 := c
    mu4 := c
    mu5 := 0.0
    mu6 := 0.0
  }

noncomputable def yWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let z := C.z
  let c := P.c
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  {
    mu1 := -(c)
    mu2 := -(c)
    mu3 := c
    mu4 := c
    mu5 := 0.0
    mu6 := 0.0
  }

noncomputable def zWaveSpeedExprs (C : Coordinates) (P : Parameters) (U : State) : WaveSpeed :=
  let x := C.x
  let y := C.y
  let z := C.z
  let c := P.c
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  {
    mu1 := -(c)
    mu2 := -(c)
    mu3 := c
    mu4 := c
    mu5 := 0.0
    mu6 := 0.0
  }

noncomputable def wavespeeds (C : Coordinates) (P : Parameters) (U : State) : WaveSpeedEstimate3D :=
  {
    xWaveSpeed := xWaveSpeedExprs C P U
    yWaveSpeed := yWaveSpeedExprs C P U
    zWaveSpeed := zWaveSpeedExprs C P U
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

structure FluxJacobians3D where
  xFluxJacobian : FluxJacobian
  yFluxJacobian : FluxJacobian
  zFluxJacobian : FluxJacobian

noncomputable def xFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let y := C.y
  let z := C.z
  let c := P.c
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  {
    flux_Ex :=
      {
        d_Ex := 0.0
        d_Ey := 0.0
        d_Ez := 0.0
        d_Bx := 0.0
        d_By := 0.0
        d_Bz := 0.0
      }
    flux_Ey :=
      {
        d_Ex := 0.0
        d_Ey := 0.0
        d_Ez := 0.0
        d_Bx := 0.0
        d_By := 0.0
        d_Bz := (c * c)
      }
    flux_Ez :=
      {
        d_Ex := -(0.0)
        d_Ey := -(0.0)
        d_Ez := -(0.0)
        d_Bx := -(0.0)
        d_By := -((c * c))
        d_Bz := -(0.0)
      }
    flux_Bx :=
      {
        d_Ex := 0.0
        d_Ey := 0.0
        d_Ez := 0.0
        d_Bx := 0.0
        d_By := 0.0
        d_Bz := 0.0
      }
    flux_By :=
      {
        d_Ex := -(0.0)
        d_Ey := -(0.0)
        d_Ez := -(1)
        d_Bx := -(0.0)
        d_By := -(0.0)
        d_Bz := -(0.0)
      }
    flux_Bz :=
      {
        d_Ex := 0.0
        d_Ey := 1
        d_Ez := 0.0
        d_Bx := 0.0
        d_By := 0.0
        d_Bz := 0.0
      }
  }

noncomputable def yFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let y := C.y
  let z := C.z
  let c := P.c
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  {
    flux_Ex :=
      {
        d_Ex := -(0.0)
        d_Ey := -(0.0)
        d_Ez := -(0.0)
        d_Bx := -(0.0)
        d_By := -(0.0)
        d_Bz := -((c * c))
      }
    flux_Ey :=
      {
        d_Ex := 0.0
        d_Ey := 0.0
        d_Ez := 0.0
        d_Bx := 0.0
        d_By := 0.0
        d_Bz := 0.0
      }
    flux_Ez :=
      {
        d_Ex := 0.0
        d_Ey := 0.0
        d_Ez := 0.0
        d_Bx := (c * c)
        d_By := 0.0
        d_Bz := 0.0
      }
    flux_Bx :=
      {
        d_Ex := 0.0
        d_Ey := 0.0
        d_Ez := 1
        d_Bx := 0.0
        d_By := 0.0
        d_Bz := 0.0
      }
    flux_By :=
      {
        d_Ex := 0.0
        d_Ey := 0.0
        d_Ez := 0.0
        d_Bx := 0.0
        d_By := 0.0
        d_Bz := 0.0
      }
    flux_Bz :=
      {
        d_Ex := -(1)
        d_Ey := -(0.0)
        d_Ez := -(0.0)
        d_Bx := -(0.0)
        d_By := -(0.0)
        d_Bz := -(0.0)
      }
  }

noncomputable def zFluxJacobianExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobian :=
  let x := C.x
  let y := C.y
  let z := C.z
  let c := P.c
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  {
    flux_Ex :=
      {
        d_Ex := 0.0
        d_Ey := 0.0
        d_Ez := 0.0
        d_Bx := 0.0
        d_By := (c * c)
        d_Bz := 0.0
      }
    flux_Ey :=
      {
        d_Ex := -(0.0)
        d_Ey := -(0.0)
        d_Ez := -(0.0)
        d_Bx := -((c * c))
        d_By := -(0.0)
        d_Bz := -(0.0)
      }
    flux_Ez :=
      {
        d_Ex := 0.0
        d_Ey := 0.0
        d_Ez := 0.0
        d_Bx := 0.0
        d_By := 0.0
        d_Bz := 0.0
      }
    flux_Bx :=
      {
        d_Ex := -(0.0)
        d_Ey := -(1)
        d_Ez := -(0.0)
        d_Bx := -(0.0)
        d_By := -(0.0)
        d_Bz := -(0.0)
      }
    flux_By :=
      {
        d_Ex := 1
        d_Ey := 0.0
        d_Ez := 0.0
        d_Bx := 0.0
        d_By := 0.0
        d_Bz := 0.0
      }
    flux_Bz :=
      {
        d_Ex := 0.0
        d_Ey := 0.0
        d_Ez := 0.0
        d_Bx := 0.0
        d_By := 0.0
        d_Bz := 0.0
      }
  }

noncomputable def fluxJacobians (C : Coordinates) (P : Parameters) (U : State) : FluxJacobians3D :=
  {
    xFluxJacobian := xFluxJacobianExprs C P U
    yFluxJacobian := yFluxJacobianExprs C P U
    zFluxJacobian := zFluxJacobianExprs C P U
  }

structure FluxJacobianEigen where
  lambda1 : Real
  lambda2 : Real
  lambda3 : Real
  lambda4 : Real
  lambda5 : Real
  lambda6 : Real

structure FluxJacobianEigendecomposition3D where
  xFluxJacobianEigen : FluxJacobianEigen
  yFluxJacobianEigen : FluxJacobianEigen
  zFluxJacobianEigen : FluxJacobianEigen

noncomputable def xFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let z := C.z
  let c := P.c
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  {
    lambda1 := -(c)
    lambda2 := -(c)
    lambda3 := c
    lambda4 := c
    lambda5 := 0.0
    lambda6 := 0.0
  }

noncomputable def yFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let z := C.z
  let c := P.c
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  {
    lambda1 := -(c)
    lambda2 := -(c)
    lambda3 := c
    lambda4 := c
    lambda5 := 0.0
    lambda6 := 0.0
  }

noncomputable def zFluxJacobianEigenExprs (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigen :=
  let x := C.x
  let y := C.y
  let z := C.z
  let c := P.c
  let Ex := U.Ex
  let Ey := U.Ey
  let Ez := U.Ez
  let Bx := U.Bx
  let By := U.By
  let Bz := U.Bz
  {
    lambda1 := -(c)
    lambda2 := -(c)
    lambda3 := c
    lambda4 := c
    lambda5 := 0.0
    lambda6 := 0.0
  }

noncomputable def fluxJacobianEigenvalues (C : Coordinates) (P : Parameters) (U : State) : FluxJacobianEigendecomposition3D :=
  {
    xFluxJacobianEigen := xFluxJacobianEigenExprs C P U
    yFluxJacobianEigen := yFluxJacobianEigenExprs C P U
    zFluxJacobianEigen := zFluxJacobianEigenExprs C P U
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

theorem zHyperbolicity (C : Coordinates) (P : Parameters) (U : State) :
    (∃ r1 : Real, r1 = (zFluxJacobianEigenExprs C P U).lambda1) ∧
    (∃ r2 : Real, r2 = (zFluxJacobianEigenExprs C P U).lambda2) ∧
    (∃ r3 : Real, r3 = (zFluxJacobianEigenExprs C P U).lambda3) ∧
    (∃ r4 : Real, r4 = (zFluxJacobianEigenExprs C P U).lambda4) ∧
    (∃ r5 : Real, r5 = (zFluxJacobianEigenExprs C P U).lambda5) ∧
    (∃ r6 : Real, r6 = (zFluxJacobianEigenExprs C P U).lambda6) := by
  constructor
  . refine ⟨(zFluxJacobianEigenExprs C P U).lambda1, rfl⟩
  constructor
  . refine ⟨(zFluxJacobianEigenExprs C P U).lambda2, rfl⟩
  constructor
  . refine ⟨(zFluxJacobianEigenExprs C P U).lambda3, rfl⟩
  constructor
  . refine ⟨(zFluxJacobianEigenExprs C P U).lambda4, rfl⟩
  constructor
  . refine ⟨(zFluxJacobianEigenExprs C P U).lambda5, rfl⟩
  . refine ⟨(zFluxJacobianEigenExprs C P U).lambda6, rfl⟩

theorem xWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (xWaveSpeedExprs C P U).mu1) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (xWaveSpeedExprs C P U).mu2) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (xWaveSpeedExprs C P U).mu3) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda3)) ∧
    ((abs (xWaveSpeedExprs C P U).mu4) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda4)) ∧
    ((abs (xWaveSpeedExprs C P U).mu5) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda5)) ∧
    ((abs (xWaveSpeedExprs C P U).mu6) ≥ (abs (xFluxJacobianEigenExprs C P U).lambda6)) := by
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]
  constructor
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]
  . simp [xWaveSpeedExprs, xFluxJacobianEigenExprs]

theorem yWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (yWaveSpeedExprs C P U).mu1) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (yWaveSpeedExprs C P U).mu2) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (yWaveSpeedExprs C P U).mu3) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda3)) ∧
    ((abs (yWaveSpeedExprs C P U).mu4) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda4)) ∧
    ((abs (yWaveSpeedExprs C P U).mu5) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda5)) ∧
    ((abs (yWaveSpeedExprs C P U).mu6) ≥ (abs (yFluxJacobianEigenExprs C P U).lambda6)) := by
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs]
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs]
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs]
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs]
  constructor
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs]
  . simp [yWaveSpeedExprs, yFluxJacobianEigenExprs]

theorem zWaveStability (C : Coordinates) (P : Parameters) (U : State) :
    ((abs (zWaveSpeedExprs C P U).mu1) ≥ (abs (zFluxJacobianEigenExprs C P U).lambda1)) ∧
    ((abs (zWaveSpeedExprs C P U).mu2) ≥ (abs (zFluxJacobianEigenExprs C P U).lambda2)) ∧
    ((abs (zWaveSpeedExprs C P U).mu3) ≥ (abs (zFluxJacobianEigenExprs C P U).lambda3)) ∧
    ((abs (zWaveSpeedExprs C P U).mu4) ≥ (abs (zFluxJacobianEigenExprs C P U).lambda4)) ∧
    ((abs (zWaveSpeedExprs C P U).mu5) ≥ (abs (zFluxJacobianEigenExprs C P U).lambda5)) ∧
    ((abs (zWaveSpeedExprs C P U).mu6) ≥ (abs (zFluxJacobianEigenExprs C P U).lambda6)) := by
  constructor
  . simp [zWaveSpeedExprs, zFluxJacobianEigenExprs]
  constructor
  . simp [zWaveSpeedExprs, zFluxJacobianEigenExprs]
  constructor
  . simp [zWaveSpeedExprs, zFluxJacobianEigenExprs]
  constructor
  . simp [zWaveSpeedExprs, zFluxJacobianEigenExprs]
  constructor
  . simp [zWaveSpeedExprs, zFluxJacobianEigenExprs]
  . simp [zWaveSpeedExprs, zFluxJacobianEigenExprs]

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
  Ex_z : Real
  Ey_z : Real
  Ez_z : Real
  Bx_z : Real
  By_z : Real
  Bz_z : Real

structure DiffusiveFlux where
  diffusive_flux_Ex : Real
  diffusive_flux_Ey : Real
  diffusive_flux_Ez : Real
  diffusive_flux_Bx : Real
  diffusive_flux_By : Real
  diffusive_flux_Bz : Real

structure DiffusiveFluxes3D where
  xDiffusiveFlux : DiffusiveFlux
  yDiffusiveFlux : DiffusiveFlux
  zDiffusiveFlux : DiffusiveFlux

noncomputable def xDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let z := C.z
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
  let Ex_z := DU.Ex_z
  let Ey_z := DU.Ey_z
  let Ez_z := DU.Ez_z
  let Bx_z := DU.Bx_z
  let By_z := DU.By_z
  let Bz_z := DU.Bz_z
  {
    diffusive_flux_Ex := 0.0
    diffusive_flux_Ey := 0.0
    diffusive_flux_Ez := 0.0
    diffusive_flux_Bx := 0.0
    diffusive_flux_By := 0.0
    diffusive_flux_Bz := 0.0
  }

noncomputable def yDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let z := C.z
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
  let Ex_z := DU.Ex_z
  let Ey_z := DU.Ey_z
  let Ez_z := DU.Ez_z
  let Bx_z := DU.Bx_z
  let By_z := DU.By_z
  let Bz_z := DU.Bz_z
  {
    diffusive_flux_Ex := 0.0
    diffusive_flux_Ey := 0.0
    diffusive_flux_Ez := 0.0
    diffusive_flux_Bx := 0.0
    diffusive_flux_By := 0.0
    diffusive_flux_Bz := 0.0
  }

noncomputable def zDiffusiveFluxExprs (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFlux :=
  let x := C.x
  let y := C.y
  let z := C.z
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
  let Ex_z := DU.Ex_z
  let Ey_z := DU.Ey_z
  let Ez_z := DU.Ez_z
  let Bx_z := DU.Bx_z
  let By_z := DU.By_z
  let Bz_z := DU.Bz_z
  {
    diffusive_flux_Ex := 0.0
    diffusive_flux_Ey := 0.0
    diffusive_flux_Ez := 0.0
    diffusive_flux_Bx := 0.0
    diffusive_flux_By := 0.0
    diffusive_flux_Bz := 0.0
  }

noncomputable def diffusiveFluxes (C : Coordinates) (P : Parameters) (U : State) (DU : SpatialGradient) : DiffusiveFluxes3D :=
  {
    xDiffusiveFlux := xDiffusiveFluxExprs C P U DU
    yDiffusiveFlux := yDiffusiveFluxExprs C P U DU
    zDiffusiveFlux := zDiffusiveFluxExprs C P U DU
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
        Ex_z := 0
        Ey_z := 0
        Ez_z := 0
        Bx_z := 0
        By_z := 0
        Bz_z := 0
      }
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Ex) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Ey) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Ez) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Bx) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_By) = 0 ∧
    ((xDiffusiveFluxExprs C P U DU).diffusive_flux_Bz) = 0 := by
  constructor
  . simp only [xDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [xDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [xDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [xDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [xDiffusiveFluxExprs]
    norm_num
  . simp only [xDiffusiveFluxExprs]
    norm_num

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
        Ex_z := 0
        Ey_z := 0
        Ez_z := 0
        Bx_z := 0
        By_z := 0
        Bz_z := 0
      }
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Ex) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Ey) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Ez) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Bx) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_By) = 0 ∧
    ((yDiffusiveFluxExprs C P U DU).diffusive_flux_Bz) = 0 := by
  constructor
  . simp only [yDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [yDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [yDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [yDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [yDiffusiveFluxExprs]
    norm_num
  . simp only [yDiffusiveFluxExprs]
    norm_num

theorem zDiffusiveFluxConsistency (C : Coordinates) (U : State) (P : Parameters) :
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
        Ex_z := 0
        Ey_z := 0
        Ez_z := 0
        Bx_z := 0
        By_z := 0
        Bz_z := 0
      }
    ((zDiffusiveFluxExprs C P U DU).diffusive_flux_Ex) = 0 ∧
    ((zDiffusiveFluxExprs C P U DU).diffusive_flux_Ey) = 0 ∧
    ((zDiffusiveFluxExprs C P U DU).diffusive_flux_Ez) = 0 ∧
    ((zDiffusiveFluxExprs C P U DU).diffusive_flux_Bx) = 0 ∧
    ((zDiffusiveFluxExprs C P U DU).diffusive_flux_By) = 0 ∧
    ((zDiffusiveFluxExprs C P U DU).diffusive_flux_Bz) = 0 := by
  constructor
  . simp only [zDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [zDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [zDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [zDiffusiveFluxExprs]
    norm_num
  constructor
  . simp only [zDiffusiveFluxExprs]
    norm_num
  . simp only [zDiffusiveFluxExprs]
    norm_num

end maxwell_3d

namespace maxwell_3d_lax_friedrichs

open maxwell_3d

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

structure Waves3D where
  xWaveFamily : WaveFamily
  yWaveFamily : WaveFamily
  zWaveFamily : WaveFamily

noncomputable def xWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let z_L := CL.z
  let z_R := CR.z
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
  {
    wave1 :=
      {
        wave_Ex := ((1 / 2 : Real) * ((Ex_R - Ex_L) - ((0.0 - 0.0) / (abs c))))
        wave_Ey := ((1 / 2 : Real) * ((Ey_R - Ey_L) - ((((c * c) * Bz_R) - ((c * c) * Bz_L)) / (abs c))))
        wave_Ez := ((1 / 2 : Real) * ((Ez_R - Ez_L) - ((-(((c * c) * By_R)) - -(((c * c) * By_L))) / (abs c))))
        wave_Bx := ((1 / 2 : Real) * ((Bx_R - Bx_L) - ((0.0 - 0.0) / (abs c))))
        wave_By := ((1 / 2 : Real) * ((By_R - By_L) - ((-(Ez_R) - -(Ez_L)) / (abs c))))
        wave_Bz := ((1 / 2 : Real) * ((Bz_R - Bz_L) - ((Ey_R - Ey_L) / (abs c))))
      }
    wave2 :=
      {
        wave_Ex := ((1 / 2 : Real) * ((Ex_R - Ex_L) + ((0.0 - 0.0) / (abs c))))
        wave_Ey := ((1 / 2 : Real) * ((Ey_R - Ey_L) + ((((c * c) * Bz_R) - ((c * c) * Bz_L)) / (abs c))))
        wave_Ez := ((1 / 2 : Real) * ((Ez_R - Ez_L) + ((-(((c * c) * By_R)) - -(((c * c) * By_L))) / (abs c))))
        wave_Bx := ((1 / 2 : Real) * ((Bx_R - Bx_L) + ((0.0 - 0.0) / (abs c))))
        wave_By := ((1 / 2 : Real) * ((By_R - By_L) + ((-(Ez_R) - -(Ez_L)) / (abs c))))
        wave_Bz := ((1 / 2 : Real) * ((Bz_R - Bz_L) + ((Ey_R - Ey_L) / (abs c))))
      }
  }

noncomputable def yWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let z_L := CL.z
  let z_R := CR.z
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
  {
    wave1 :=
      {
        wave_Ex := ((1 / 2 : Real) * ((Ex_R - Ex_L) - ((-(((c * c) * Bz_R)) - -(((c * c) * Bz_L))) / (abs c))))
        wave_Ey := ((1 / 2 : Real) * ((Ey_R - Ey_L) - ((0.0 - 0.0) / (abs c))))
        wave_Ez := ((1 / 2 : Real) * ((Ez_R - Ez_L) - ((((c * c) * Bx_R) - ((c * c) * Bx_L)) / (abs c))))
        wave_Bx := ((1 / 2 : Real) * ((Bx_R - Bx_L) - ((Ez_R - Ez_L) / (abs c))))
        wave_By := ((1 / 2 : Real) * ((By_R - By_L) - ((0.0 - 0.0) / (abs c))))
        wave_Bz := ((1 / 2 : Real) * ((Bz_R - Bz_L) - ((-(Ex_R) - -(Ex_L)) / (abs c))))
      }
    wave2 :=
      {
        wave_Ex := ((1 / 2 : Real) * ((Ex_R - Ex_L) + ((-(((c * c) * Bz_R)) - -(((c * c) * Bz_L))) / (abs c))))
        wave_Ey := ((1 / 2 : Real) * ((Ey_R - Ey_L) + ((0.0 - 0.0) / (abs c))))
        wave_Ez := ((1 / 2 : Real) * ((Ez_R - Ez_L) + ((((c * c) * Bx_R) - ((c * c) * Bx_L)) / (abs c))))
        wave_Bx := ((1 / 2 : Real) * ((Bx_R - Bx_L) + ((Ez_R - Ez_L) / (abs c))))
        wave_By := ((1 / 2 : Real) * ((By_R - By_L) + ((0.0 - 0.0) / (abs c))))
        wave_Bz := ((1 / 2 : Real) * ((Bz_R - Bz_L) + ((-(Ex_R) - -(Ex_L)) / (abs c))))
      }
  }

noncomputable def zWaveFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let z_L := CL.z
  let z_R := CR.z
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
  {
    wave1 :=
      {
        wave_Ex := ((1 / 2 : Real) * ((Ex_R - Ex_L) - ((((c * c) * By_R) - ((c * c) * By_L)) / (abs c))))
        wave_Ey := ((1 / 2 : Real) * ((Ey_R - Ey_L) - ((-(((c * c) * Bx_R)) - -(((c * c) * Bx_L))) / (abs c))))
        wave_Ez := ((1 / 2 : Real) * ((Ez_R - Ez_L) - ((0.0 - 0.0) / (abs c))))
        wave_Bx := ((1 / 2 : Real) * ((Bx_R - Bx_L) - ((-(Ey_R) - -(Ey_L)) / (abs c))))
        wave_By := ((1 / 2 : Real) * ((By_R - By_L) - ((Ex_R - Ex_L) / (abs c))))
        wave_Bz := ((1 / 2 : Real) * ((Bz_R - Bz_L) - ((0.0 - 0.0) / (abs c))))
      }
    wave2 :=
      {
        wave_Ex := ((1 / 2 : Real) * ((Ex_R - Ex_L) + ((((c * c) * By_R) - ((c * c) * By_L)) / (abs c))))
        wave_Ey := ((1 / 2 : Real) * ((Ey_R - Ey_L) + ((-(((c * c) * Bx_R)) - -(((c * c) * Bx_L))) / (abs c))))
        wave_Ez := ((1 / 2 : Real) * ((Ez_R - Ez_L) + ((0.0 - 0.0) / (abs c))))
        wave_Bx := ((1 / 2 : Real) * ((Bx_R - Bx_L) + ((-(Ey_R) - -(Ey_L)) / (abs c))))
        wave_By := ((1 / 2 : Real) * ((By_R - By_L) + ((Ex_R - Ex_L) / (abs c))))
        wave_Bz := ((1 / 2 : Real) * ((Bz_R - Bz_L) + ((0.0 - 0.0) / (abs c))))
      }
  }

noncomputable def waves (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Waves3D :=
  {
    xWaveFamily := xWaveFamilyExprs CL CR UL UR P
    yWaveFamily := yWaveFamilyExprs CL CR UL UR P
    zWaveFamily := zWaveFamilyExprs CL CR UL UR P
  }

theorem xWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((xWaveFamilyExprs C C U U P).wave1.wave_Ex) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Ex) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_Ey) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Ey) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_Ez) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Ez) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_Bx) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Bx) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_By) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_By) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave1.wave_Bz) = 0.0 ∧
    ((xWaveFamilyExprs C C U U P).wave2.wave_Bz) = 0.0 := by
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp
  . simp [xWaveFamilyExprs]
    ring_nf
    field_simp

theorem yWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((yWaveFamilyExprs C C U U P).wave1.wave_Ex) = 0.0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_Ex) = 0.0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_Ey) = 0.0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_Ey) = 0.0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_Ez) = 0.0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_Ez) = 0.0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_Bx) = 0.0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_Bx) = 0.0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_By) = 0.0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_By) = 0.0 ∧
    ((yWaveFamilyExprs C C U U P).wave1.wave_Bz) = 0.0 ∧
    ((yWaveFamilyExprs C C U U P).wave2.wave_Bz) = 0.0 := by
  constructor
  . simp [yWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [yWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [yWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [yWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [yWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [yWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [yWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [yWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [yWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [yWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [yWaveFamilyExprs]
    ring_nf
    field_simp
  . simp [yWaveFamilyExprs]
    ring_nf
    field_simp

theorem zWaveConsistency (C : Coordinates) (U : State) (P : Parameters) :
    ((zWaveFamilyExprs C C U U P).wave1.wave_Ex) = 0.0 ∧
    ((zWaveFamilyExprs C C U U P).wave2.wave_Ex) = 0.0 ∧
    ((zWaveFamilyExprs C C U U P).wave1.wave_Ey) = 0.0 ∧
    ((zWaveFamilyExprs C C U U P).wave2.wave_Ey) = 0.0 ∧
    ((zWaveFamilyExprs C C U U P).wave1.wave_Ez) = 0.0 ∧
    ((zWaveFamilyExprs C C U U P).wave2.wave_Ez) = 0.0 ∧
    ((zWaveFamilyExprs C C U U P).wave1.wave_Bx) = 0.0 ∧
    ((zWaveFamilyExprs C C U U P).wave2.wave_Bx) = 0.0 ∧
    ((zWaveFamilyExprs C C U U P).wave1.wave_By) = 0.0 ∧
    ((zWaveFamilyExprs C C U U P).wave2.wave_By) = 0.0 ∧
    ((zWaveFamilyExprs C C U U P).wave1.wave_Bz) = 0.0 ∧
    ((zWaveFamilyExprs C C U U P).wave2.wave_Bz) = 0.0 := by
  constructor
  . simp [zWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [zWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [zWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [zWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [zWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [zWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [zWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [zWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [zWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [zWaveFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [zWaveFamilyExprs]
    ring_nf
    field_simp
  . simp [zWaveFamilyExprs]
    ring_nf
    field_simp

structure StateJump where
  jump_Ex : Real
  jump_Ey : Real
  jump_Ez : Real
  jump_Bx : Real
  jump_By : Real
  jump_Bz : Real

structure StateJumps3D where
  xStateJump : StateJump
  yStateJump : StateJump
  zStateJump : StateJump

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

noncomputable def zStateJumpExprs (UL : State) (UR : State) : StateJump :=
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

noncomputable def stateJumps (UL : State) (UR : State) : StateJumps3D :=
  {
    xStateJump := xStateJumpExprs UL UR
    yStateJump := yStateJumpExprs UL UR
    zStateJump := zStateJumpExprs UL UR
  }

structure WaveSum where
  wave_sum_Ex : Real
  wave_sum_Ey : Real
  wave_sum_Ez : Real
  wave_sum_Bx : Real
  wave_sum_By : Real
  wave_sum_Bz : Real

structure WaveSums3D where
  xWaveSum : WaveSum
  yWaveSum : WaveSum
  zWaveSum : WaveSum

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

noncomputable def zWaveSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSum :=
  {
    wave_sum_Ex := (zWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex
    wave_sum_Ey := (zWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey
    wave_sum_Ez := (zWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez
    wave_sum_Bx := (zWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx
    wave_sum_By := (zWaveFamilyExprs CL CR UL UR P).wave1.wave_By + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_By
    wave_sum_Bz := (zWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz + (zWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz
  }

noncomputable def waveSums (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : WaveSums3D :=
  {
    xWaveSum := xWaveSumExprs CL CR UL UR P
    yWaveSum := yWaveSumExprs CL CR UL UR P
    zWaveSum := zWaveSumExprs CL CR UL UR P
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
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf
  constructor
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf
  . simp [xStateJumpExprs, xWaveSumExprs, xWaveFamilyExprs]
    ring_nf

theorem yWaveJumpCondition (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) :
    ((yStateJumpExprs UL UR).jump_Ex = (yWaveSumExprs CL CR UL UR P).wave_sum_Ex) ∧
    ((yStateJumpExprs UL UR).jump_Ey = (yWaveSumExprs CL CR UL UR P).wave_sum_Ey) ∧
    ((yStateJumpExprs UL UR).jump_Ez = (yWaveSumExprs CL CR UL UR P).wave_sum_Ez) ∧
    ((yStateJumpExprs UL UR).jump_Bx = (yWaveSumExprs CL CR UL UR P).wave_sum_Bx) ∧
    ((yStateJumpExprs UL UR).jump_By = (yWaveSumExprs CL CR UL UR P).wave_sum_By) ∧
    ((yStateJumpExprs UL UR).jump_Bz = (yWaveSumExprs CL CR UL UR P).wave_sum_Bz) := by
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs]
    ring_nf
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs]
    ring_nf
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs]
    ring_nf
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs]
    ring_nf
  constructor
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs]
    ring_nf
  . simp [yStateJumpExprs, yWaveSumExprs, yWaveFamilyExprs]
    ring_nf

theorem zWaveJumpCondition (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) :
    ((zStateJumpExprs UL UR).jump_Ex = (zWaveSumExprs CL CR UL UR P).wave_sum_Ex) ∧
    ((zStateJumpExprs UL UR).jump_Ey = (zWaveSumExprs CL CR UL UR P).wave_sum_Ey) ∧
    ((zStateJumpExprs UL UR).jump_Ez = (zWaveSumExprs CL CR UL UR P).wave_sum_Ez) ∧
    ((zStateJumpExprs UL UR).jump_Bx = (zWaveSumExprs CL CR UL UR P).wave_sum_Bx) ∧
    ((zStateJumpExprs UL UR).jump_By = (zWaveSumExprs CL CR UL UR P).wave_sum_By) ∧
    ((zStateJumpExprs UL UR).jump_Bz = (zWaveSumExprs CL CR UL UR P).wave_sum_Bz) := by
  constructor
  . simp [zStateJumpExprs, zWaveSumExprs, zWaveFamilyExprs]
    ring_nf
  constructor
  . simp [zStateJumpExprs, zWaveSumExprs, zWaveFamilyExprs]
    ring_nf
  constructor
  . simp [zStateJumpExprs, zWaveSumExprs, zWaveFamilyExprs]
    ring_nf
  constructor
  . simp [zStateJumpExprs, zWaveSumExprs, zWaveFamilyExprs]
    ring_nf
  constructor
  . simp [zStateJumpExprs, zWaveSumExprs, zWaveFamilyExprs]
    ring_nf
  . simp [zStateJumpExprs, zWaveSumExprs, zWaveFamilyExprs]
    ring_nf

structure SpeedFamily where
  speed1 : Real
  speed2 : Real

structure Speeds3D where
  xSpeedFamily : SpeedFamily
  ySpeedFamily : SpeedFamily
  zSpeedFamily : SpeedFamily

noncomputable def xSpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let z_L := CL.z
  let z_R := CR.z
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
  {
    speed1 := -((abs c))
    speed2 := (abs c)
  }

noncomputable def ySpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let z_L := CL.z
  let z_R := CR.z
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
  {
    speed1 := -((abs c))
    speed2 := (abs c)
  }

noncomputable def zSpeedFamilyExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : SpeedFamily :=
  let x_L := CL.x
  let x_R := CR.x
  let y_L := CL.y
  let y_R := CR.y
  let z_L := CL.z
  let z_R := CR.z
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
  {
    speed1 := -((abs c))
    speed2 := (abs c)
  }

noncomputable def speeds (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Speeds3D :=
  {
    xSpeedFamily := xSpeedFamilyExprs CL CR UL UR P
    ySpeedFamily := ySpeedFamilyExprs CL CR UL UR P
    zSpeedFamily := zSpeedFamilyExprs CL CR UL UR P
  }

structure Fluctuation where
  fluctuation_Ex : Real
  fluctuation_Ey : Real
  fluctuation_Ez : Real
  fluctuation_Bx : Real
  fluctuation_By : Real
  fluctuation_Bz : Real

structure Fluctuations3D where
  xFluctuation : Fluctuation
  yFluctuation : Fluctuation
  zFluctuation : Fluctuation

noncomputable def xLeftFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_Ex := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Ey := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Ez := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Bx := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_By := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_By * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_By * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Bz := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * (min (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * (min (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))
  }

noncomputable def yLeftFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_Ex := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Ey := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Ez := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Bx := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_By := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_By * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_By * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Bz := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * (min (ySpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * (min (ySpeedFamilyExprs CL CR UL UR P).speed2 0.0))
  }

noncomputable def zLeftFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_Ex := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * (min (zSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * (min (zSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Ey := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * (min (zSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * (min (zSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Ez := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * (min (zSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * (min (zSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Bx := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * (min (zSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * (min (zSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_By := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_By * (min (zSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_By * (min (zSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Bz := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * (min (zSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * (min (zSpeedFamilyExprs CL CR UL UR P).speed2 0.0))
  }

noncomputable def xRightFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_Ex := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Ey := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Ez := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Bx := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_By := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_By * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_By * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Bz := 
      ((xWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * (max (xSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((xWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * (max (xSpeedFamilyExprs CL CR UL UR P).speed2 0.0))
  }

noncomputable def yRightFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_Ex := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Ey := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Ez := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Bx := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_By := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_By * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_By * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Bz := 
      ((yWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * (max (ySpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((yWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * (max (ySpeedFamilyExprs CL CR UL UR P).speed2 0.0))
  }

noncomputable def zRightFluctuationExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuation :=
  {
    fluctuation_Ex := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_Ex * (max (zSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_Ex * (max (zSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Ey := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_Ey * (max (zSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_Ey * (max (zSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Ez := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_Ez * (max (zSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_Ez * (max (zSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Bx := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_Bx * (max (zSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_Bx * (max (zSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_By := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_By * (max (zSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_By * (max (zSpeedFamilyExprs CL CR UL UR P).speed2 0.0))

    fluctuation_Bz := 
      ((zWaveFamilyExprs CL CR UL UR P).wave1.wave_Bz * (max (zSpeedFamilyExprs CL CR UL UR P).speed1 0.0)) + 
      ((zWaveFamilyExprs CL CR UL UR P).wave2.wave_Bz * (max (zSpeedFamilyExprs CL CR UL UR P).speed2 0.0))
  }

noncomputable def leftFluctuations (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuations3D :=
  {
    xFluctuation := xLeftFluctuationExprs CL CR UL UR P
    yFluctuation := yLeftFluctuationExprs CL CR UL UR P
    zFluctuation := zLeftFluctuationExprs CL CR UL UR P
  }

noncomputable def rightFluctuations (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : Fluctuations3D :=
  {
    xFluctuation := xRightFluctuationExprs CL CR UL UR P
    yFluctuation := yRightFluctuationExprs CL CR UL UR P
    zFluctuation := zRightFluctuationExprs CL CR UL UR P
  }

theorem xLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xLeftFluctuationExprs C C U U P).fluctuation_Ex) = 0.0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_Ey) = 0.0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_Ez) = 0.0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_Bx) = 0.0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_By) = 0.0 ∧
    ((xLeftFluctuationExprs C C U U P).fluctuation_Bz) = 0.0 := by
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  . simp [xLeftFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp

theorem yLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yLeftFluctuationExprs C C U U P).fluctuation_Ex) = 0.0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_Ey) = 0.0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_Ez) = 0.0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_Bx) = 0.0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_By) = 0.0 ∧
    ((yLeftFluctuationExprs C C U U P).fluctuation_Bz) = 0.0 := by
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs]
    ring_nf
    field_simp
  . simp [yLeftFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs]
    ring_nf
    field_simp

theorem zLeftFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((zLeftFluctuationExprs C C U U P).fluctuation_Ex) = 0.0 ∧
    ((zLeftFluctuationExprs C C U U P).fluctuation_Ey) = 0.0 ∧
    ((zLeftFluctuationExprs C C U U P).fluctuation_Ez) = 0.0 ∧
    ((zLeftFluctuationExprs C C U U P).fluctuation_Bx) = 0.0 ∧
    ((zLeftFluctuationExprs C C U U P).fluctuation_By) = 0.0 ∧
    ((zLeftFluctuationExprs C C U U P).fluctuation_Bz) = 0.0 := by
  constructor
  . simp [zLeftFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [zLeftFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [zLeftFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [zLeftFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [zLeftFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs]
    ring_nf
    field_simp
  . simp [zLeftFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs]
    ring_nf
    field_simp

theorem xRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xRightFluctuationExprs C C U U P).fluctuation_Ex) = 0.0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Ey) = 0.0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Ez) = 0.0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Bx) = 0.0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_By) = 0.0 ∧
    ((xRightFluctuationExprs C C U U P).fluctuation_Bz) = 0.0 := by
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp
  . simp [xRightFluctuationExprs, xWaveFamilyExprs, xSpeedFamilyExprs]
    ring_nf
    field_simp

theorem yRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yRightFluctuationExprs C C U U P).fluctuation_Ex) = 0.0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_Ey) = 0.0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_Ez) = 0.0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_Bx) = 0.0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_By) = 0.0 ∧
    ((yRightFluctuationExprs C C U U P).fluctuation_Bz) = 0.0 := by
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs]
    ring_nf
    field_simp
  . simp [yRightFluctuationExprs, yWaveFamilyExprs, ySpeedFamilyExprs]
    ring_nf
    field_simp

theorem zRightFluctuationsConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((zRightFluctuationExprs C C U U P).fluctuation_Ex) = 0.0 ∧
    ((zRightFluctuationExprs C C U U P).fluctuation_Ey) = 0.0 ∧
    ((zRightFluctuationExprs C C U U P).fluctuation_Ez) = 0.0 ∧
    ((zRightFluctuationExprs C C U U P).fluctuation_Bx) = 0.0 ∧
    ((zRightFluctuationExprs C C U U P).fluctuation_By) = 0.0 ∧
    ((zRightFluctuationExprs C C U U P).fluctuation_Bz) = 0.0 := by
  constructor
  . simp [zRightFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [zRightFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [zRightFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [zRightFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs]
    ring_nf
    field_simp
  constructor
  . simp [zRightFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs]
    ring_nf
    field_simp
  . simp [zRightFluctuationExprs, zWaveFamilyExprs, zSpeedFamilyExprs]
    ring_nf
    field_simp

structure FluxJump where
  flux_jump_Ex : Real
  flux_jump_Ey : Real
  flux_jump_Ez : Real
  flux_jump_Bx : Real
  flux_jump_By : Real
  flux_jump_Bz : Real

structure FluxJumps3D where
  xFluxJump : FluxJump
  yFluxJump : FluxJump
  zFluxJump : FluxJump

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

noncomputable def zFluxJumpExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluxJump :=
  {
    flux_jump_Ex := (zFluxExprs CR P UR).flux_Ex - (zFluxExprs CL P UL).flux_Ex
    flux_jump_Ey := (zFluxExprs CR P UR).flux_Ey - (zFluxExprs CL P UL).flux_Ey
    flux_jump_Ez := (zFluxExprs CR P UR).flux_Ez - (zFluxExprs CL P UL).flux_Ez
    flux_jump_Bx := (zFluxExprs CR P UR).flux_Bx - (zFluxExprs CL P UL).flux_Bx
    flux_jump_By := (zFluxExprs CR P UR).flux_By - (zFluxExprs CL P UL).flux_By
    flux_jump_Bz := (zFluxExprs CR P UR).flux_Bz - (zFluxExprs CL P UL).flux_Bz
  }

noncomputable def fluxJumps (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters): FluxJumps3D :=
  {
    xFluxJump := xFluxJumpExprs CL CR UL UR P
    yFluxJump := yFluxJumpExprs CL CR UL UR P
    zFluxJump := zFluxJumpExprs CL CR UL UR P
  }

structure FluctuationSum where
  fluctuation_sum_Ex : Real
  fluctuation_sum_Ey : Real
  fluctuation_sum_Ez : Real
  fluctuation_sum_Bx : Real
  fluctuation_sum_By : Real
  fluctuation_sum_Bz : Real

structure FluctuationSums3D where
  xFluctuationSum : FluctuationSum
  yFluctuationSum : FluctuationSum
  zFluctuationSum : FluctuationSum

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

noncomputable def zFluctuationSumExprs (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSum :=
  {
    fluctuation_sum_Ex := (zLeftFluctuationExprs CL CR UL UR P).fluctuation_Ex + (zRightFluctuationExprs CL CR UL UR P).fluctuation_Ex
    fluctuation_sum_Ey := (zLeftFluctuationExprs CL CR UL UR P).fluctuation_Ey + (zRightFluctuationExprs CL CR UL UR P).fluctuation_Ey
    fluctuation_sum_Ez := (zLeftFluctuationExprs CL CR UL UR P).fluctuation_Ez + (zRightFluctuationExprs CL CR UL UR P).fluctuation_Ez
    fluctuation_sum_Bx := (zLeftFluctuationExprs CL CR UL UR P).fluctuation_Bx + (zRightFluctuationExprs CL CR UL UR P).fluctuation_Bx
    fluctuation_sum_By := (zLeftFluctuationExprs CL CR UL UR P).fluctuation_By + (zRightFluctuationExprs CL CR UL UR P).fluctuation_By
    fluctuation_sum_Bz := (zLeftFluctuationExprs CL CR UL UR P).fluctuation_Bz + (zRightFluctuationExprs CL CR UL UR P).fluctuation_Bz
  }

noncomputable def fluctuationSums (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters) : FluctuationSums3D :=
  {
    xFluctuationSum := xFluctuationSumExprs CL CR UL UR P
    yFluctuationSum := yFluctuationSumExprs CL CR UL UR P
    zFluctuationSum := zFluctuationSumExprs CL CR UL UR P
  }

theorem xFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters)
    (Speed1Nondegenerate : (
      let x_L := CL.x
      let x_R := CR.x
      let y_L := CL.y
      let y_R := CR.y
      let z_L := CL.z
      let z_R := CR.z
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
      (-((abs c)) ≠ 0)))
    (Speed2Nondegenerate : (
      let x_L := CL.x
      let x_R := CR.x
      let y_L := CL.y
      let y_R := CR.y
      let z_L := CL.z
      let z_R := CR.z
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
      ((abs c) ≠ 0))) : 
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Ex = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Ey = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Ez = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ez) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Bx = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bx) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_By = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_By) ∧
    ((xFluxJumpExprs CL CR UL UR P).flux_jump_Bz = (xFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bz) := by
  constructor
  . simp [xFluxJumpExprs, xFluctuationSumExprs]
    simp [xFluxExprs, xLeftFluctuationExprs, xRightFluctuationExprs]
    ring_nf
    simp [xWaveFamilyExprs, xSpeedFamilyExprs]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
  constructor
  . simp [xFluxJumpExprs, xFluctuationSumExprs]
    simp [xFluxExprs, xLeftFluctuationExprs, xRightFluctuationExprs]
    ring_nf
    simp [xWaveFamilyExprs, xSpeedFamilyExprs]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
    ring_nf
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
  constructor
  . simp [xFluxJumpExprs, xFluctuationSumExprs]
    simp [xFluxExprs, xLeftFluctuationExprs, xRightFluctuationExprs]
    ring_nf
    simp [xWaveFamilyExprs, xSpeedFamilyExprs]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
    ring_nf
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
  constructor
  . simp [xFluxJumpExprs, xFluctuationSumExprs]
    simp [xFluxExprs, xLeftFluctuationExprs, xRightFluctuationExprs]
    ring_nf
    simp [xWaveFamilyExprs, xSpeedFamilyExprs]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
  constructor
  . simp [xFluxJumpExprs, xFluctuationSumExprs]
    simp [xFluxExprs, xLeftFluctuationExprs, xRightFluctuationExprs]
    ring_nf
    simp [xWaveFamilyExprs, xSpeedFamilyExprs]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
    ring_nf
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
  . simp [xFluxJumpExprs, xFluctuationSumExprs]
    simp [xFluxExprs, xLeftFluctuationExprs, xRightFluctuationExprs]
    ring_nf
    simp [xWaveFamilyExprs, xSpeedFamilyExprs]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
    ring_nf
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]

theorem yFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters)
    (Speed1Nondegenerate : (
      let x_L := CL.x
      let x_R := CR.x
      let y_L := CL.y
      let y_R := CR.y
      let z_L := CL.z
      let z_R := CR.z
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
      (-((abs c)) ≠ 0)))
    (Speed2Nondegenerate : (
      let x_L := CL.x
      let x_R := CR.x
      let y_L := CL.y
      let y_R := CR.y
      let z_L := CL.z
      let z_R := CR.z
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
      ((abs c) ≠ 0))) : 
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_Ex = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_Ey = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_Ez = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ez) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_Bx = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bx) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_By = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_By) ∧
    ((yFluxJumpExprs CL CR UL UR P).flux_jump_Bz = (yFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bz) := by
  constructor
  . simp [yFluxJumpExprs, yFluctuationSumExprs]
    simp [yFluxExprs, yLeftFluctuationExprs, yRightFluctuationExprs]
    ring_nf
    simp [yWaveFamilyExprs, ySpeedFamilyExprs]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
    ring_nf
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
  constructor
  . simp [yFluxJumpExprs, yFluctuationSumExprs]
    simp [yFluxExprs, yLeftFluctuationExprs, yRightFluctuationExprs]
    ring_nf
    simp [yWaveFamilyExprs, ySpeedFamilyExprs]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
  constructor
  . simp [yFluxJumpExprs, yFluctuationSumExprs]
    simp [yFluxExprs, yLeftFluctuationExprs, yRightFluctuationExprs]
    ring_nf
    simp [yWaveFamilyExprs, ySpeedFamilyExprs]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
    ring_nf
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
  constructor
  . simp [yFluxJumpExprs, yFluctuationSumExprs]
    simp [yFluxExprs, yLeftFluctuationExprs, yRightFluctuationExprs]
    ring_nf
    simp [yWaveFamilyExprs, ySpeedFamilyExprs]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
    ring_nf
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
  constructor
  . simp [yFluxJumpExprs, yFluctuationSumExprs]
    simp [yFluxExprs, yLeftFluctuationExprs, yRightFluctuationExprs]
    ring_nf
    simp [yWaveFamilyExprs, ySpeedFamilyExprs]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
  . simp [yFluxJumpExprs, yFluctuationSumExprs]
    simp [yFluxExprs, yLeftFluctuationExprs, yRightFluctuationExprs]
    ring_nf
    simp [yWaveFamilyExprs, ySpeedFamilyExprs]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
    ring_nf
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]

theorem zFluxConservative (CL : Coordinates) (CR : Coordinates)
    (UL : State) (UR : State) (P : Parameters)
    (Speed1Nondegenerate : (
      let x_L := CL.x
      let x_R := CR.x
      let y_L := CL.y
      let y_R := CR.y
      let z_L := CL.z
      let z_R := CR.z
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
      (-((abs c)) ≠ 0)))
    (Speed2Nondegenerate : (
      let x_L := CL.x
      let x_R := CR.x
      let y_L := CL.y
      let y_R := CR.y
      let z_L := CL.z
      let z_R := CR.z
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
      ((abs c) ≠ 0))) : 
    ((zFluxJumpExprs CL CR UL UR P).flux_jump_Ex = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ex) ∧
    ((zFluxJumpExprs CL CR UL UR P).flux_jump_Ey = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ey) ∧
    ((zFluxJumpExprs CL CR UL UR P).flux_jump_Ez = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Ez) ∧
    ((zFluxJumpExprs CL CR UL UR P).flux_jump_Bx = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bx) ∧
    ((zFluxJumpExprs CL CR UL UR P).flux_jump_By = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_By) ∧
    ((zFluxJumpExprs CL CR UL UR P).flux_jump_Bz = (zFluctuationSumExprs CL CR UL UR P).fluctuation_sum_Bz) := by
  constructor
  . simp [zFluxJumpExprs, zFluctuationSumExprs]
    simp [zFluxExprs, zLeftFluctuationExprs, zRightFluctuationExprs]
    ring_nf
    simp [zWaveFamilyExprs, zSpeedFamilyExprs]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
    ring_nf
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
  constructor
  . simp [zFluxJumpExprs, zFluctuationSumExprs]
    simp [zFluxExprs, zLeftFluctuationExprs, zRightFluctuationExprs]
    ring_nf
    simp [zWaveFamilyExprs, zSpeedFamilyExprs]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
    ring_nf
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
  constructor
  . simp [zFluxJumpExprs, zFluctuationSumExprs]
    simp [zFluxExprs, zLeftFluctuationExprs, zRightFluctuationExprs]
    ring_nf
    simp [zWaveFamilyExprs, zSpeedFamilyExprs]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
  constructor
  . simp [zFluxJumpExprs, zFluctuationSumExprs]
    simp [zFluxExprs, zLeftFluctuationExprs, zRightFluctuationExprs]
    ring_nf
    simp [zWaveFamilyExprs, zSpeedFamilyExprs]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
    ring_nf
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
  constructor
  . simp [zFluxJumpExprs, zFluctuationSumExprs]
    simp [zFluxExprs, zLeftFluctuationExprs, zRightFluctuationExprs]
    ring_nf
    simp [zWaveFamilyExprs, zSpeedFamilyExprs]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
    ring_nf
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
  . simp [zFluxJumpExprs, zFluctuationSumExprs]
    simp [zFluxExprs, zLeftFluctuationExprs, zRightFluctuationExprs]
    ring_nf
    simp [zWaveFamilyExprs, zSpeedFamilyExprs]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]
    repeat field_simp [Speed1Nondegenerate, Speed2Nondegenerate]

end maxwell_3d_lax_friedrichs

namespace maxwell_3d_minmod

open maxwell_3d

structure Reconstruction where
  reconstruction_Ex : Real
  reconstruction_Ey : Real
  reconstruction_Ez : Real
  reconstruction_Bx : Real
  reconstruction_By : Real
  reconstruction_Bz : Real

structure Reconstruction3D where
  xReconstruction : Reconstruction
  yReconstruction : Reconstruction
  zReconstruction : Reconstruction

noncomputable def xLeftReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let z_L := CL.z
  let z := C.z
  let z_R := CR.z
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
  let c := P.c
  {
    reconstruction_Ex := (Ex - ((1 / 2 : Real) * ((max 0.0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0.0 (max (Ex - Ex_L)
      (Ex_R - Ex))))))
    reconstruction_Ey := (Ey - ((1 / 2 : Real) * ((max 0.0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0.0 (max (Ey - Ey_L)
      (Ey_R - Ey))))))
    reconstruction_Ez := (Ez - ((1 / 2 : Real) * ((max 0.0 (min (Ez - Ez_L) (Ez_R - Ez))) + (min 0.0 (max (Ez - Ez_L)
      (Ez_R - Ez))))))
    reconstruction_Bx := (Bx - ((1 / 2 : Real) * ((max 0.0 (min (Bx - Bx_L) (Bx_R - Bx))) + (min 0.0 (max (Bx - Bx_L)
      (Bx_R - Bx))))))
    reconstruction_By := (By - ((1 / 2 : Real) * ((max 0.0 (min (By - By_L) (By_R - By))) + (min 0.0 (max (By - By_L)
      (By_R - By))))))
    reconstruction_Bz := (Bz - ((1 / 2 : Real) * ((max 0.0 (min (Bz - Bz_L) (Bz_R - Bz))) + (min 0.0 (max (Bz - Bz_L)
      (Bz_R - Bz))))))
  }

noncomputable def yLeftReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let z_L := CL.z
  let z := C.z
  let z_R := CR.z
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
  let c := P.c
  {
    reconstruction_Ex := (Ex - ((1 / 2 : Real) * ((max 0.0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0.0 (max (Ex - Ex_L)
      (Ex_R - Ex))))))
    reconstruction_Ey := (Ey - ((1 / 2 : Real) * ((max 0.0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0.0 (max (Ey - Ey_L)
      (Ey_R - Ey))))))
    reconstruction_Ez := (Ez - ((1 / 2 : Real) * ((max 0.0 (min (Ez - Ez_L) (Ez_R - Ez))) + (min 0.0 (max (Ez - Ez_L)
      (Ez_R - Ez))))))
    reconstruction_Bx := (Bx - ((1 / 2 : Real) * ((max 0.0 (min (Bx - Bx_L) (Bx_R - Bx))) + (min 0.0 (max (Bx - Bx_L)
      (Bx_R - Bx))))))
    reconstruction_By := (By - ((1 / 2 : Real) * ((max 0.0 (min (By - By_L) (By_R - By))) + (min 0.0 (max (By - By_L)
      (By_R - By))))))
    reconstruction_Bz := (Bz - ((1 / 2 : Real) * ((max 0.0 (min (Bz - Bz_L) (Bz_R - Bz))) + (min 0.0 (max (Bz - Bz_L)
      (Bz_R - Bz))))))
  }

noncomputable def zLeftReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let z_L := CL.z
  let z := C.z
  let z_R := CR.z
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
  let c := P.c
  {
    reconstruction_Ex := (Ex - ((1 / 2 : Real) * ((max 0.0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0.0 (max (Ex - Ex_L)
      (Ex_R - Ex))))))
    reconstruction_Ey := (Ey - ((1 / 2 : Real) * ((max 0.0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0.0 (max (Ey - Ey_L)
      (Ey_R - Ey))))))
    reconstruction_Ez := (Ez - ((1 / 2 : Real) * ((max 0.0 (min (Ez - Ez_L) (Ez_R - Ez))) + (min 0.0 (max (Ez - Ez_L)
      (Ez_R - Ez))))))
    reconstruction_Bx := (Bx - ((1 / 2 : Real) * ((max 0.0 (min (Bx - Bx_L) (Bx_R - Bx))) + (min 0.0 (max (Bx - Bx_L)
      (Bx_R - Bx))))))
    reconstruction_By := (By - ((1 / 2 : Real) * ((max 0.0 (min (By - By_L) (By_R - By))) + (min 0.0 (max (By - By_L)
      (By_R - By))))))
    reconstruction_Bz := (Bz - ((1 / 2 : Real) * ((max 0.0 (min (Bz - Bz_L) (Bz_R - Bz))) + (min 0.0 (max (Bz - Bz_L)
      (Bz_R - Bz))))))
  }

noncomputable def xRightReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let z_L := CL.z
  let z := C.z
  let z_R := CR.z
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
  let c := P.c
  {
    reconstruction_Ex := (Ex + ((1 / 2 : Real) * ((max 0.0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0.0 (max (Ex - Ex_L)
      (Ex_R - Ex))))))
    reconstruction_Ey := (Ey + ((1 / 2 : Real) * ((max 0.0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0.0 (max (Ey - Ey_L)
      (Ey_R - Ey))))))
    reconstruction_Ez := (Ez + ((1 / 2 : Real) * ((max 0.0 (min (Ez - Ez_L) (Ez_R - Ez))) + (min 0.0 (max (Ez - Ez_L)
      (Ez_R - Ez))))))
    reconstruction_Bx := (Bx + ((1 / 2 : Real) * ((max 0.0 (min (Bx - Bx_L) (Bx_R - Bx))) + (min 0.0 (max (Bx - Bx_L)
      (Bx_R - Bx))))))
    reconstruction_By := (By + ((1 / 2 : Real) * ((max 0.0 (min (By - By_L) (By_R - By))) + (min 0.0 (max (By - By_L)
      (By_R - By))))))
    reconstruction_Bz := (Bz + ((1 / 2 : Real) * ((max 0.0 (min (Bz - Bz_L) (Bz_R - Bz))) + (min 0.0 (max (Bz - Bz_L)
      (Bz_R - Bz))))))
  }

noncomputable def yRightReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let z_L := CL.z
  let z := C.z
  let z_R := CR.z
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
  let c := P.c
  {
    reconstruction_Ex := (Ex + ((1 / 2 : Real) * ((max 0.0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0.0 (max (Ex - Ex_L)
      (Ex_R - Ex))))))
    reconstruction_Ey := (Ey + ((1 / 2 : Real) * ((max 0.0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0.0 (max (Ey - Ey_L)
      (Ey_R - Ey))))))
    reconstruction_Ez := (Ez + ((1 / 2 : Real) * ((max 0.0 (min (Ez - Ez_L) (Ez_R - Ez))) + (min 0.0 (max (Ez - Ez_L)
      (Ez_R - Ez))))))
    reconstruction_Bx := (Bx + ((1 / 2 : Real) * ((max 0.0 (min (Bx - Bx_L) (Bx_R - Bx))) + (min 0.0 (max (Bx - Bx_L)
      (Bx_R - Bx))))))
    reconstruction_By := (By + ((1 / 2 : Real) * ((max 0.0 (min (By - By_L) (By_R - By))) + (min 0.0 (max (By - By_L)
      (By_R - By))))))
    reconstruction_Bz := (Bz + ((1 / 2 : Real) * ((max 0.0 (min (Bz - Bz_L) (Bz_R - Bz))) + (min 0.0 (max (Bz - Bz_L)
      (Bz_R - Bz))))))
  }

noncomputable def zRightReconstructionExprs (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction :=
  let x_L := CL.x
  let x := C.x
  let x_R := CR.x
  let y_L := CL.y
  let y := C.y
  let y_R := CR.y
  let z_L := CL.z
  let z := C.z
  let z_R := CR.z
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
  let c := P.c
  {
    reconstruction_Ex := (Ex + ((1 / 2 : Real) * ((max 0.0 (min (Ex - Ex_L) (Ex_R - Ex))) + (min 0.0 (max (Ex - Ex_L)
      (Ex_R - Ex))))))
    reconstruction_Ey := (Ey + ((1 / 2 : Real) * ((max 0.0 (min (Ey - Ey_L) (Ey_R - Ey))) + (min 0.0 (max (Ey - Ey_L)
      (Ey_R - Ey))))))
    reconstruction_Ez := (Ez + ((1 / 2 : Real) * ((max 0.0 (min (Ez - Ez_L) (Ez_R - Ez))) + (min 0.0 (max (Ez - Ez_L)
      (Ez_R - Ez))))))
    reconstruction_Bx := (Bx + ((1 / 2 : Real) * ((max 0.0 (min (Bx - Bx_L) (Bx_R - Bx))) + (min 0.0 (max (Bx - Bx_L)
      (Bx_R - Bx))))))
    reconstruction_By := (By + ((1 / 2 : Real) * ((max 0.0 (min (By - By_L) (By_R - By))) + (min 0.0 (max (By - By_L)
      (By_R - By))))))
    reconstruction_Bz := (Bz + ((1 / 2 : Real) * ((max 0.0 (min (Bz - Bz_L) (Bz_R - Bz))) + (min 0.0 (max (Bz - Bz_L)
      (Bz_R - Bz))))))
  }

noncomputable def leftReconstruction (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction3D :=
  {
    xReconstruction := xLeftReconstructionExprs CL C CR UL U UR P
    yReconstruction := yLeftReconstructionExprs CL C CR UL U UR P
    zReconstruction := zLeftReconstructionExprs CL C CR UL U UR P
  }

noncomputable def rightReconstruction (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) : Reconstruction3D :=
  {
    xReconstruction := xRightReconstructionExprs CL C CR UL U UR P
    yReconstruction := yRightReconstructionExprs CL C CR UL U UR P
    zReconstruction := zRightReconstructionExprs CL C CR UL U UR P
  }

theorem xLeftReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_Ez) = U.Ez ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_Bx) = U.Bx ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_By) = U.By ∧
    ((xLeftReconstructionExprs C C C U U U P).reconstruction_Bz) = U.Bz := by
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp

theorem yLeftReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_Ez) = U.Ez ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_Bx) = U.Bx ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_By) = U.By ∧
    ((yLeftReconstructionExprs C C C U U U P).reconstruction_Bz) = U.Bz := by
  constructor
  . simp [yLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [yLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [yLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [yLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [yLeftReconstructionExprs]
    ring_nf
    simp
  . simp [yLeftReconstructionExprs]
    ring_nf
    simp

theorem zLeftReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((zLeftReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((zLeftReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey ∧
    ((zLeftReconstructionExprs C C C U U U P).reconstruction_Ez) = U.Ez ∧
    ((zLeftReconstructionExprs C C C U U U P).reconstruction_Bx) = U.Bx ∧
    ((zLeftReconstructionExprs C C C U U U P).reconstruction_By) = U.By ∧
    ((zLeftReconstructionExprs C C C U U U P).reconstruction_Bz) = U.Bz := by
  constructor
  . simp [zLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [zLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [zLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [zLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [zLeftReconstructionExprs]
    ring_nf
    simp
  . simp [zLeftReconstructionExprs]
    ring_nf
    simp

theorem xRightReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((xRightReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_Ez) = U.Ez ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_Bx) = U.Bx ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_By) = U.By ∧
    ((xRightReconstructionExprs C C C U U U P).reconstruction_Bz) = U.Bz := by
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  . simp [xRightReconstructionExprs]
    ring_nf
    simp

theorem yRightReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((yRightReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_Ez) = U.Ez ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_Bx) = U.Bx ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_By) = U.By ∧
    ((yRightReconstructionExprs C C C U U U P).reconstruction_Bz) = U.Bz := by
  constructor
  . simp [yRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [yRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [yRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [yRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [yRightReconstructionExprs]
    ring_nf
    simp
  . simp [yRightReconstructionExprs]
    ring_nf
    simp

theorem zRightReconstructionConsistent (C : Coordinates) (U : State) (P : Parameters) :
    ((zRightReconstructionExprs C C C U U U P).reconstruction_Ex) = U.Ex ∧
    ((zRightReconstructionExprs C C C U U U P).reconstruction_Ey) = U.Ey ∧
    ((zRightReconstructionExprs C C C U U U P).reconstruction_Ez) = U.Ez ∧
    ((zRightReconstructionExprs C C C U U U P).reconstruction_Bx) = U.Bx ∧
    ((zRightReconstructionExprs C C C U U U P).reconstruction_By) = U.By ∧
    ((zRightReconstructionExprs C C C U U U P).reconstruction_Bz) = U.Bz := by
  constructor
  . simp [zRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [zRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [zRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [zRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [zRightReconstructionExprs]
    ring_nf
    simp
  . simp [zRightReconstructionExprs]
    ring_nf
    simp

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
      }
    let UR : State :=
      {
        Ex := U.Ex + D
        Ey := U.Ey + D
        Ez := U.Ez + D
        Bx := U.Bx + D
        By := U.By + D
        Bz := U.Bz + D
      }
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = U.Ez - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bx) = U.Bx - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_By) = U.By - ((1 / 2 : Real) * D) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bz) = U.Bz - ((1 / 2 : Real) * D) := by
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp
  . simp [xLeftReconstructionExprs]
    ring_nf
    simp

theorem yLeftReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        Ex := U.Ex - D
        Ey := U.Ey - D
        Ez := U.Ez - D
        Bx := U.Bx - D
        By := U.By - D
        Bz := U.Bz - D
      }
    let UR : State :=
      {
        Ex := U.Ex + D
        Ey := U.Ey + D
        Ez := U.Ez + D
        Bx := U.Bx + D
        By := U.By + D
        Bz := U.Bz + D
      }
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = U.Ez - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bx) = U.Bx - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_By) = U.By - ((1 / 2 : Real) * D) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bz) = U.Bz - ((1 / 2 : Real) * D) := by
  constructor
  . simp [yLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [yLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [yLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [yLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [yLeftReconstructionExprs]
    ring_nf
    simp
  . simp [yLeftReconstructionExprs]
    ring_nf
    simp

theorem zLeftReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        Ex := U.Ex - D
        Ey := U.Ey - D
        Ez := U.Ez - D
        Bx := U.Bx - D
        By := U.By - D
        Bz := U.Bz - D
      }
    let UR : State :=
      {
        Ex := U.Ex + D
        Ey := U.Ey + D
        Ez := U.Ez + D
        Bx := U.Bx + D
        By := U.By + D
        Bz := U.Bz + D
      }
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex - ((1 / 2 : Real) * D) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey - ((1 / 2 : Real) * D) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = U.Ez - ((1 / 2 : Real) * D) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bx) = U.Bx - ((1 / 2 : Real) * D) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_By) = U.By - ((1 / 2 : Real) * D) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bz) = U.Bz - ((1 / 2 : Real) * D) := by
  constructor
  . simp [zLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [zLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [zLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [zLeftReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [zLeftReconstructionExprs]
    ring_nf
    simp
  . simp [zLeftReconstructionExprs]
    ring_nf
    simp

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
      }
    let UR : State :=
      {
        Ex := U.Ex + D
        Ey := U.Ey + D
        Ez := U.Ez + D
        Bx := U.Bx + D
        By := U.By + D
        Bz := U.Bz + D
      }
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = U.Ez + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_Bx) = U.Bx + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_By) = U.By + ((1 / 2 : Real) * D) ∧
    ((xRightReconstructionExprs CL C CR UL U UR P).reconstruction_Bz) = U.Bz + ((1 / 2 : Real) * D) := by
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [xRightReconstructionExprs]
    ring_nf
    simp
  . simp [xRightReconstructionExprs]
    ring_nf
    simp

theorem yRightReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        Ex := U.Ex - D
        Ey := U.Ey - D
        Ez := U.Ez - D
        Bx := U.Bx - D
        By := U.By - D
        Bz := U.Bz - D
      }
    let UR : State :=
      {
        Ex := U.Ex + D
        Ey := U.Ey + D
        Ez := U.Ez + D
        Bx := U.Bx + D
        By := U.By + D
        Bz := U.Bz + D
      }
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = U.Ez + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_Bx) = U.Bx + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_By) = U.By + ((1 / 2 : Real) * D) ∧
    ((yRightReconstructionExprs CL C CR UL U UR P).reconstruction_Bz) = U.Bz + ((1 / 2 : Real) * D) := by
  constructor
  . simp [yRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [yRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [yRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [yRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [yRightReconstructionExprs]
    ring_nf
    simp
  . simp [yRightReconstructionExprs]
    ring_nf
    simp

theorem zRightReconstructionLinearityPreservation (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (U : State) (P : Parameters) (D : Real) :
    let UL : State :=
      {
        Ex := U.Ex - D
        Ey := U.Ey - D
        Ez := U.Ez - D
        Bx := U.Bx - D
        By := U.By - D
        Bz := U.Bz - D
      }
    let UR : State :=
      {
        Ex := U.Ex + D
        Ey := U.Ey + D
        Ez := U.Ez + D
        Bx := U.Bx + D
        By := U.By + D
        Bz := U.Bz + D
      }
    ((zRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = U.Ex + ((1 / 2 : Real) * D) ∧
    ((zRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = U.Ey + ((1 / 2 : Real) * D) ∧
    ((zRightReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = U.Ez + ((1 / 2 : Real) * D) ∧
    ((zRightReconstructionExprs CL C CR UL U UR P).reconstruction_Bx) = U.Bx + ((1 / 2 : Real) * D) ∧
    ((zRightReconstructionExprs CL C CR UL U UR P).reconstruction_By) = U.By + ((1 / 2 : Real) * D) ∧
    ((zRightReconstructionExprs CL C CR UL U UR P).reconstruction_Bz) = U.Bz + ((1 / 2 : Real) * D) := by
  constructor
  . simp [zRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [zRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [zRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [zRightReconstructionExprs]
    ring_nf
    simp
  constructor
  . simp [zRightReconstructionExprs]
    ring_nf
    simp
  . simp [zRightReconstructionExprs]
    ring_nf
    simp

theorem xReconstructionSymmetric (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) :
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ex) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ey) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ez) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bx) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_Bx) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_By) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_By) ∧
    ((xLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bz) = ((xRightReconstructionExprs CR C CL UR U UL P).reconstruction_Bz) := by
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  . simp [xLeftReconstructionExprs, xRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith

theorem yReconstructionSymmetric (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) :
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ex) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ey) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ez) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bx) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_Bx) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_By) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_By) ∧
    ((yLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bz) = ((yRightReconstructionExprs CR C CL UR U UL P).reconstruction_Bz) := by
  constructor
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  . simp [yLeftReconstructionExprs, yRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith

theorem zReconstructionSymmetric (CL : Coordinates) (C : Coordinates) (CR : Coordinates)
    (UL : State) (U : State) (UR : State) (P : Parameters) :
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ex) = ((zRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ex) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ey) = ((zRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ey) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Ez) = ((zRightReconstructionExprs CR C CL UR U UL P).reconstruction_Ez) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bx) = ((zRightReconstructionExprs CR C CL UR U UL P).reconstruction_Bx) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_By) = ((zRightReconstructionExprs CR C CL UR U UL P).reconstruction_By) ∧
    ((zLeftReconstructionExprs CL C CR UL U UR P).reconstruction_Bz) = ((zRightReconstructionExprs CR C CL UR U UL P).reconstruction_Bz) := by
  constructor
  . simp [zLeftReconstructionExprs, zRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [zLeftReconstructionExprs, zRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [zLeftReconstructionExprs, zRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [zLeftReconstructionExprs, zRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  constructor
  . simp [zLeftReconstructionExprs, zRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith
  . simp [zLeftReconstructionExprs, zRightReconstructionExprs]
    ring_nf
    field_simp
    simp only [min_def, max_def]
    split_ifs <;> linarith

end maxwell_3d_minmod
                