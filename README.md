# Maxwell's Equations for Electrodynamics with Lanyon

## Highlights

* End-to-end formally verified solvers (with proofs transpiled into both Lean and Rocq) for the Maxwell equations and perfectly hyperbolic Maxwell equations (with electric and magnetic divergence error correction), in 1D, 2D, and 3D (for finite volumes), using second-order finite volume algorithms, p=1 (second-order) discontinuous Galerkin algorithms, and p=2 (third-order) discontinuous Galerkin algorithms.
* **Took ~130 seconds for Lanyon to generate everything**.
  * ~18 seconds for the Maxwell equations in 1D, ~23 seconds for the Maxwell equations in 2D, ~25 seconds for the Maxwell equations in 3D, ~12 seconds for the perfectly hyperbolic Maxwell equations in 1D, ~23 seconds for the perfectly hyperbolic Maxwell equations in 2D, ~29 seconds for the perfectly hyperbolic Maxwell equations in 3D.
* Proofs transpile to **46,674 lines of Lean 4 code** to prove end-to-end correctness properties.
  * With second-order finite volume algorithms: 1,745 for the Maxwell equations in 1D, 2,914 for the Maxwell equations in 2D, 4,166 for the Maxwell equations in 3D, 2,236 for the perfectly hyperbolic Maxwell equations in 1D, 3,760 for the perfectly hyperbolic Maxwell equations in 2D, and 5,373 for the perfectly hyperbolic Maxwell equations in 3D.
  * With p=1 (second-order) discontinuous Galerkin algorithms: 1,860 for the Maxwell equations in 1D, 3,464 for the Maxwell equations in 2D, 2,378 for the perfectly hyperbolic Maxwell equations in 1D, 4,530 for the perfectly hyperbolic Maxwell equations in 2D.
  * With p=2 (third-order) discontinuous Galerkin algorithms: 1,953 for the Maxwell equations in 1D, 4,521 for the Maxwell equations in 2D, 2,509 for the perfectly hyperbolic Maxwell equations in 1D, 5,265 for the perfectly hyperbolic Maxwell equations in 2D.
* Alternatively, proofs transpile to **51,717 lines of Rocq code** to prove end-to-end correctness properties.
  * With second-order finite volume algorithms: 2,125 for the Maxwell equations in 1D, 3,604 for the Maxwell equations in 2D, 5,166 for the Maxwell equations in 3D, 2,688 for the perfectly hyperbolic Maxwell equations in 1D, 4,610 for the perfectly hyperbolic Maxwell equations in 2D, and 6,621 for the perfectly hyperbolic Maxwell equations in 3D.
  * With p=1 (second-order) discontinuous Galerkin algorithms: 1,961 for the Maxwell equations in 1D, 3,528 for the Maxwell equations in 2D, 2,434 for the perfectly hyperbolic Maxwell equations in 1D, 4,518 for the perfectly hyperbolic Maxwell euqations in 2D.
  * With p=2 (third-order) discontinuous Galerkin algorithms: 2,056 for the Maxwell equations in 1D, 4,587 for the Maxwell equations in 2D, 2,566 for the perfectly hyperbolic Maxwell equations in 1D, 5,253 for the perfectly hyperbolic Maxwell equations in 2D.
* **1,456 total definitions** (across both Lean and Rocq) and **884 total theorems** .
* **28,141 lines of formally verified C code**.
  * With second-order finite volume algorithms: 1,085 for the Maxwell equations in 1D, 1,826 for the Maxwell equations in 2D, 2,631 for the Maxwell equations in 3D, 1,304 for the perfectly hyperbolic Maxwell equations in 1D, 2,218 for the perfectly hyperbolic Maxwell equations in 2D, and 3,200 for the perfectly hyperbolic Maxwell equations in 3D.
  * With p=1 (second-order) discontinuous Galerkin algorithms: 1,168 for the Maxwell equations in 1D, 2,125 for the Maxwell equations in 2D, 1,401 for the perfectly hyperbolic Maxwell equations in 1D, 2,657 for the perfectly hyperbolic Maxwell equations in 2D.
  * With p=2 (third-order) discontinuous Galerkin algorithms: 1,232 for the Maxwell equations in 1D, 2,850 for the Maxwell equations in 2D, 1,492 for the perfectly hyperbolic Maxwell equations in 1D, 2,952 for the perfectly hyperbolic Maxwell equations in 2D.

## Further Details

The Maxwell equations of electromagnetism combine a pair of hyperbolic evolution equations:

$$ \frac{\partial \mathbf{B}}{\partial t} + \nabla \times \mathbf{E} = 0 $$

$$ \varepsilon_0 \mu_0 \frac{\partial \mathbf{E}}{\partial t} - \nabla \times \mathbf{B} = - \mu_0 \mathbf{J} $$

with a pair of elliptic divergence constraints:

$$ \nabla \cdot \mathbf{E} = \frac{\rho_c}{\varepsilon_0} $$

$$ \nabla \cdot \mathbf{B} = 0 $$

for electric field ${\mathbf{E}}$, magnetic field ${\mathbf{B}}$, permittivity and permeability of free space ${\varepsilon_0}$ and ${\mu_0}$ respectively, current density ${\mathbf{J}}$, and charge density ${\rho_c}$.

The extension to the perfectly hyperbolic Maxwell equations introduces the auxiliary scalar fields ${\psi}$ and ${\phi}$, governed by error propagation speeds ${\gamma}$ and ${\chi}$, respectively, to obtain the new pair of hyperbolic evolution equations:

$$ \frac{\partial \mathbf{B}}{\partial t} + \nabla \times \mathbf{E} + \gamma \nabla \psi = 0 $$

$$ \varepsilon_0 \mu_0 \frac{\partial \mathbf{E}}{\partial t} - \nabla \times \mathbf{B} + \chi \nabla \phi = - \mu_0 \mathbf{J} $$

and a new pair of elliptic divergence constraints:

$$ \frac{1}{\chi} \frac{\partial \phi}{\partial t} + \nabla \cdot \mathbf{E} = \frac{\rho_c}{\varepsilon_0} $$

$$ \frac{\varepsilon_0 \mu_0}{\gamma} \frac{\partial \psi}{\partial t} + \nabla \cdot \mathbf{B} = 0 $$

For full details of the equations, the numerical methods used for solving them, and the specific prompts used within Lanyon for running simulations, see [our technical deep dive on the Maxwell equations of electromagnetism](https://lanyon.ai/research/maxwell-equations/).

![Electromagnetic pulse interacting with a metal box in a 2D domain, simulated with 100x100 cells.](EM-pulse-ez_snapshots.png)