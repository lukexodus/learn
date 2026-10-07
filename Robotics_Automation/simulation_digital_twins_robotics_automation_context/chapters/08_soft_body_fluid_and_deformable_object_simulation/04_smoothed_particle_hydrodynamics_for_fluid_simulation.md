## Smoothed Particle Hydrodynamics for Fluid Simulation

### Overview

Smoothed Particle Hydrodynamics (SPH) is a mesh-free Lagrangian method for simulating fluid dynamics, originally developed for astrophysics (Gingold & Monaghan, Lucy, 1977) and now a standard technique in computer graphics and robotics simulation for liquids, and by extension granular/multiphase flows. Unlike grid-based (Eulerian) computational fluid dynamics, SPH represents the fluid entirely as a set of particles carrying mass, and approximates continuous field quantities (density, pressure, velocity) via weighted interpolation over nearby particles — there is no mesh or grid to distort, refine, or reset, making it naturally suited to fluids with complex, changing topology (splashing, merging, breaking into droplets).

### Key Points

- SPH approximates any continuous field quantity $A(x)$ at a point by a weighted sum over nearby particles using a **smoothing kernel** $W$, converting the governing Navier-Stokes equations into a system of per-particle ordinary differential equations rather than a mesh-based PDE discretization.
- The two dominant real-time SPH pressure-solving approaches are **Weakly Compressible SPH (WCSPH)**, which allows small density fluctuations and computes pressure via an equation of state, and **Predictive-Corrective Incompressible SPH (PCISPH)** or **Position Based Fluids (PBF)**, which iteratively enforce near-incompressibility more directly — reflecting the same speed-vs-accuracy trade-off seen elsewhere in soft-body simulation.
- **Neighbor search** (finding particles within kernel support radius of each other) is the dominant computational cost in SPH and is solved using the same spatial partitioning structures (uniform grids, spatial hashing) used for general collision detection broad-phase.
- SPH is widely used beyond pure liquids: multiphase flows (oil-water), granular flow (as an alternative to MPM for some use cases), and even some soft-body/elastic formulations (Smoothed Particle Hydrodynamics extended with elastic terms) share the same kernel-based interpolation machinery.

### SPH Field Approximation

The foundational SPH identity approximates any field quantity $A$ at particle $i$'s position as a kernel-weighted sum over nearby particles $j$:

$$A_i \approx \sum_j m_j \, \frac{A_j}{\rho_j} \, W(x_i - x_j, h)$$

where $m_j$ is particle $j$'s mass, $\rho_j$ its density, and $W(x_i - x_j, h)$ is a smoothing kernel with support radius $h$ (particles farther than $h$ apart contribute zero weight). This same identity, applied with $A = $ mass, yields the **SPH density estimate**:

$$\rho_i = \sum_j m_j \, W(x_i - x_j, h)$$

which is the fundamental quantity from which pressure (via an equation of state or incompressibility solve) is derived each step.

#### Common Kernels

Kernel choice affects both accuracy and stability:

- **Poly6 kernel**: smooth, computationally cheap, commonly used for density estimation, but its gradient vanishes at the kernel center, making it unsuitable for pressure force computation (which needs a well-behaved gradient near zero separation).
- **Spiky kernel**: has a non-vanishing gradient near the center, specifically designed for pressure force computation to avoid particle clustering/attraction artifacts that Poly6's gradient would produce if used for forces.
- **Viscosity kernel**: designed to have a well-behaved Laplacian, used specifically for the viscosity force term.

Using different kernels for different force terms (density vs. pressure-gradient vs. viscosity-Laplacian) rather than a single kernel throughout is standard practice — it reflects that each term needs different numerical properties (value, gradient, or Laplacian behavior) near the kernel center to avoid characteristic SPH artifacts like particle clumping or excessive numerical viscosity.

```mermaid
flowchart TD
    A["Particle positions and masses"] --> B["Neighbor search: find particles within kernel radius h"]
    B --> C["Compute density via Poly6 kernel-weighted sum"]
    C --> D["Compute pressure from density via equation of state or incompressibility solve"]
    D --> E["Compute pressure force via Spiky kernel gradient"]
    C --> F["Compute viscosity force via viscosity kernel Laplacian"]
    E --> G["Sum forces: pressure + viscosity + external (gravity, boundary)"]
    F --> G
    G --> H["Integrate: update velocity and position per particle"]
```

### Governing Equations in SPH Form

The Navier-Stokes momentum equation, discretized per-particle, sums pressure, viscosity, and external force contributions:

$$\frac{Dv_i}{Dt} = -\sum_j m_j \left( \frac{p_i}{\rho_i^2} + \frac{p_j}{\rho_j^2} \right) \nabla W_{ij} + \mu \sum_j m_j \frac{v_j - v_i}{\rho_j} \nabla^2 W_{ij} + f_{\text{ext}}$$

- The **pressure term** (first sum, symmetrized to conserve momentum exactly by construction) pushes particles apart from regions of high pressure toward low pressure, driving the fluid toward its rest/incompressible density.
- The **viscosity term** (second sum) diffuses velocity differences between nearby particles, modeling internal fluid friction; the coefficient $\mu$ controls fluid "thickness" (honey vs. water).
- **External forces** (gravity, applied forces, boundary/wall repulsion) are added directly as in any particle system.

### Compressibility Handling: WCSPH vs. Incompressible Approaches

#### Weakly Compressible SPH (WCSPH)

The simplest and historically dominant real-time approach computes pressure directly from density deviation via a **stiff equation of state** (commonly Tait's equation, adapted from its origin in compressible-flow astrophysics):

$$p_i = k \left( \left(\frac{\rho_i}{\rho_0}\right)^\gamma - 1 \right)$$

where $\rho_0$ is rest density, $k$ is a stiffness constant, and $\gamma$ (commonly 7) controls how sharply pressure rises with density deviation, approximating near-incompressibility by making even small density excess produce a large restoring pressure. **Trade-off**: like the penalty-based contact and mass-spring stability bounds discussed elsewhere, high stiffness $k$ forces very small time steps for stability — WCSPH's stiffness-vs-timestep tension is the same underlying numerical phenomenon as stiff-spring and stiff-penalty-contact instability, just applied to the fluid's compressibility response rather than a structural spring or contact normal force.

#### Predictive-Corrective Incompressible SPH (PCISPH) and Position Based Fluids (PBF)

To avoid WCSPH's small-timestep penalty, incompressible-oriented methods iteratively solve for a pressure/position correction that enforces density closer to $\rho_0$ directly, rather than deriving pressure from a stiff equation of state:

- **PCISPH**: predicts particle positions under current forces, computes the resulting density error, then iteratively refines a pressure correction until density converges near $\rho_0$ — a predictor-corrector loop conceptually similar to implicit integration's iterative refinement.
- **Position Based Fluids (PBF)**: reframes incompressibility as a PBD-style positional constraint (density-vs-rest-density) solved via direct position projection, unifying fluid simulation with the same iterative constraint-projection framework used for cloth/soft-body PBD — this is why PBF is often implemented alongside PBD/XPBD soft-body solvers in unified real-time physics engines (e.g., NVIDIA Flex), sharing the same solver infrastructure across fluids, cloth, and rigid bodies.

Both approaches trade WCSPH's simplicity for a more expensive per-step iterative solve in exchange for stability at larger time steps and more consistent incompressibility — the same general fidelity/performance trade-off pattern seen across mass-spring vs. FEM and PBD vs. XPBD.

### Neighbor Search

Since every SPH computation (density, pressure force, viscosity) sums over particles within kernel radius $h$, efficient **neighbor search** is the dominant per-step cost, typically $O(n)$ average-case rather than the naive $O(n^2)$ via:

- **Uniform spatial grid** with cell size $\approx h$: each particle only needs to check its own cell and adjacent cells (27 cells in 3D), directly analogous to the uniform-grid spatial partitioning approach used for general broad-phase collision detection.
- **Spatial hashing**: for large or unbounded domains, hashing cell coordinates avoids the memory cost of a dense grid array, exactly as discussed for general collision broad-phase.
- **Neighbor list caching/reuse**: since particles move only slightly per step (assuming reasonable time steps), some implementations cache neighbor lists and only rebuild periodically or when particles have moved beyond a margin — the same "fattened bound" principle used in dynamic BVH updates.

This shared infrastructure with general collision detection broad-phase is why SPH fluid simulation and rigid/soft-body collision detection are frequently implemented on a common spatial-acceleration substrate within a single physics engine, rather than as fully separate subsystems.

### Boundary Handling (Fluid-Solid Interaction)

Representing solid boundaries (container walls, a robot's manipulator surface, terrain) correctly is a well-known SPH challenge, since a fluid particle near a boundary has an incomplete neighborhood (no fluid particles on the solid's far side), leading to underestimated density and pressure artifacts near boundaries if unaddressed. Standard mitigations:

- **Boundary/ghost particles**: static particles placed along the solid surface, included in neighbor sums to complete the kernel support near boundaries, preventing spurious density deficiency.
- **Boundary pressure extrapolation**: analytically extrapolating an implicit boundary particle's pressure from nearby fluid particles rather than requiring explicit boundary particle placement, reducing setup complexity at some cost to accuracy near complex boundary geometry.
- **Two-way fluid-solid coupling**: for robotics applications where a rigid body (a paddle, a robot arm, a boat hull) both displaces fluid and is pushed by fluid forces, boundary particles or pressure extrapolation must feed force back onto the rigid body's dynamics, coupling the SPH fluid solve with the rigid-body solver each step — a nontrivial two-way coupling relevant to marine robotics, fluid-based manipulation research, and any digital twin involving liquid interaction with mechanical systems.

### Comparison: SPH vs. Grid-Based (Eulerian) Fluid Simulation

| Aspect | SPH (Lagrangian) | Eulerian grid-based CFD |
| --- | --- | --- |
| Representation | Particles carry fluid mass/state, move with flow | Fixed grid; fluid quantities stored at grid cells, flow advects through grid |
| Free surface / splashing | Natural (particles directly represent liquid extent) | Requires explicit surface tracking (level sets, VOF) |
| Mass conservation | Exact (particle count/mass fixed) | Can suffer numerical mass loss/gain without careful advection schemes |
| Complex topology (splitting, merging) | Natural | More involved (interface tracking must handle topology change) |
| Computational cost driver | Neighbor search | Grid resolution (finer grid = cubic cost growth in 3D) |
| Boundary handling | Requires explicit boundary particle/extrapolation treatment | More natural (grid cells directly represent solid/fluid regions) |
| Typical use | Splashing liquids, real-time graphics, some granular/multiphase robotics simulation | High-fidelity aerodynamics/hydrodynamics engineering analysis |

### Robotics and Digital Twin Relevance

- **Manipulation of liquids**: pouring, mixing, and liquid-handling robotics research (a growing area given interest in food-service and lab-automation robotics) commonly uses SPH-based simulation to generate training data or validate control policies against realistic liquid behavior.
- **Marine and underwater robotics digital twins**: SPH (or hybrid SPH-rigid-body coupling) can model localized fluid interaction effects (splashing, wake, localized drag) that simplified analytic hydrodynamic models omit, though full-vehicle hydrodynamics at larger scales more commonly still relies on traditional Eulerian CFD or reduced-order hydrodynamic models rather than full SPH given SPH's per-particle cost at large domain scales.
- **Granular-flow alternative**: some robotics research applies SPH-derived methods to granular material flow (as an alternative or complement to MPM, discussed separately), particularly when the material behaves more fluid-like (dry, free-flowing sand) than solid-like (cohesive, plastic soil).

[Inference] The specific choice between SPH, MPM, or Eulerian CFD for a given robotics fluid-interaction task depends heavily on required fidelity, domain scale, and available compute budget; general-purpose guidance favors SPH/PBF for real-time, visually/qualitatively plausible liquid behavior and reserves full Eulerian CFD or MPM for scenarios needing higher quantitative accuracy or specific material behaviors (granular yield, elastoplasticity) that plain SPH does not natively capture.

### Related Topics

- Material point method for granular and plastic materials (comparison and hybrid use cases)
- Position Based Dynamics and XPBD (shared constraint-projection framework via Position Based Fluids)
- Spatial partitioning and neighbor search acceleration structures
- Two-way fluid-structure coupling for rigid and soft bodies
- Surface reconstruction from SPH particle data (marching cubes, screen-space rendering)
- Multiphase and granular flow extensions of SPH