## Position-Based Dynamics and XPBD

### Overview

Position Based Dynamics (PBD) is an alternative to force/impulse-based simulation that operates directly on positions rather than integrating forces into velocities and then positions. Instead of computing forces from a constitutive or spring model and integrating twice, PBD represents physical relationships (distance constraints, bending constraints, contact non-penetration) as geometric constraints and satisfies them via direct, iterative position correction. This trades some physical rigor for unconditional numerical stability, making it the dominant approach in real-time cloth, soft-body, and particle simulation. **Extended Position Based Dynamics (XPBD)** refines the original formulation to restore genuine, frame-rate-independent physical stiffness while preserving PBD's stability advantages.

### Key Points

- PBD's core idea: predict new positions from velocities/forces, then **directly project** those predicted positions to satisfy a set of constraints (distance, bending, collision), iterating until convergence, then derive velocity from the position change — position is primary, velocity is derived, not the reverse.
- This ordering is what gives PBD **unconditional stability regardless of stiffness** — since constraints are solved as direct position corrections rather than integrated stiff forces, there is no equivalent of the $\Delta t < 2\sqrt{m/k}$ stability bound that governs explicit spring/penalty methods.
- Original PBD's key weakness: **stiffness depends on iteration count and time step**, meaning the same constraint "stiffness" parameter produces different physical behavior at different frame rates or iteration budgets — a serious problem for reproducibility and cross-platform consistency.
- **XPBD** fixes this by introducing a genuine **compliance** parameter (inverse stiffness) into the constraint projection formula, making the simulated stiffness converge to a real, frame-rate-independent physical value as iteration count increases, rather than being an artifact of the solver's iteration budget.

### The PBD Algorithm

The canonical PBD loop, per simulation step:

1. **Predict positions**: apply external forces (gravity, etc.) to velocities, then predict new positions via explicit integration, without yet considering constraints:



   $$v_i \leftarrow v_i + \Delta t \, w_i \, f_{\text{ext}}, \qquad p_i \leftarrow x_i + \Delta t \, v_i$$

   where $w_i = 1/m_i$ is the inverse mass (using inverse mass directly, rather than mass, simplifies handling of infinite-mass/fixed points by simply setting $w_i = 0$).
2. **Generate collision constraints**: detect contacts between the predicted positions $p_i$ and other geometry, adding temporary collision constraints for this step.
3. **Project constraints iteratively**: for a fixed number of solver iterations, loop over every constraint $C$ (distance, bending, collision, etc.) and directly displace the involved particles' predicted positions to reduce constraint violation, weighted by inverse mass so lighter/more-movable points move more:



   $$\Delta p_i = -w_i \, \frac{C(p)}{\sum_j w_j |\nabla_{p_j} C|^2} \, \nabla_{p_i} C$$
4. **Update velocities and positions**: after constraint projection converges (or the iteration budget is exhausted), set the new velocity from the actual position change over the step, then commit the new position:



   $$v_i \leftarrow \frac{p_i - x_i}{\Delta t}, \qquad x_i \leftarrow p_i$$

```mermaid
flowchart TD
    A["Apply external forces to velocities"] --> B["Predict new positions: p = x + dt*v"]
    B --> C["Generate collision constraints against predicted positions"]
    C --> D["Iterate solver: for each constraint, project positions to reduce violation"]
    D --> E{"Converged or iteration budget reached?"}
    E -- No --> D
    E -- Yes --> F["Derive velocity from position change: v = (p - x) / dt"]
    F --> G["Commit new position: x = p"]
```

#### Distance Constraint Example

A distance constraint between particles $i, j$ enforces rest length $L$:

$$C(p_i, p_j) = \|p_i - p_j\| - L$$

Its projection (Gauss-Seidel style, one constraint at a time, immediately updating positions before moving to the next constraint):

$$\Delta p_i = -\frac{w_i}{w_i + w_j} (\|p_i - p_j\| - L) \, \hat{n}, \qquad \Delta p_j = +\frac{w_j}{w_i + w_j} (\|p_i - p_j\| - L) \, \hat{n}$$

where $\hat{n}$ is the unit vector from $j$ to $i$. This is structurally similar to a mass-spring distance constraint, but is a direct positional projection rather than a force integrated over time — the key distinction that removes the stiffness-driven time step restriction.

#### Constraint Types

- **Distance/stretch constraints**: mesh edges (cloth, mass-spring-equivalent structural connectivity).
- **Bending constraints**: dihedral-angle constraints across adjacent triangle pairs, resisting out-of-plane folding (the PBD analog of mass-spring bending springs, but expressed as an angle constraint rather than a spring between non-adjacent nodes).
- **Volume/incompressibility constraints**: for volumetric soft bodies, constraining tetrahedral volume to remain near its rest value.
- **Collision constraints**: generated dynamically each step from contact detection, projecting positions to satisfy non-penetration — this is what allows PBD to unify contact handling and internal material constraints within the same solve loop, rather than treating them as separate solver stages as in impulse-based rigid body pipelines.
- **Rigid body / shape-matching constraints**: for maintaining approximate rigidity within a PBD framework (useful when mixing rigid and soft elements in one unified solver).

### Why Original PBD's Stiffness Is Iteration/Timestep Dependent

In the basic PBD formulation above, there's no notion of "how much force" a constraint exerts — constraint projection always attempts to fully satisfy $C = 0$ in a single projection step (subject to convergence over multiple Gauss-Seidel iterations). The perceived "stiffness" of a material in original PBD is therefore an emergent property of:

- **Number of solver iterations**: more iterations converge closer to full constraint satisfaction (behaving stiffer), fewer iterations leave more residual violation (behaving softer).
- **Time step size**: since velocity is derived from position change over $\Delta t$, the same positional correction translates to a different effective force/velocity depending on the step size.

This means a cloth simulation tuned to look "correctly stiff" at 60 solver-iterations-per-frame will behave differently at 10 iterations or at a different frame rate — an artifact of the solving process rather than a genuine material property, which is problematic for physically comparable, reproducible, or cross-platform-consistent simulation (a concern directly relevant to sim-to-real robotics work, where simulated material behavior needs to correspond meaningfully to real-world parameters regardless of the solver's configuration).

### Extended Position Based Dynamics (XPBD)

XPBD (Macklin, Müller, Chentanez, 2016) modifies the constraint projection to incorporate an explicit **compliance** parameter $\alpha$ (the inverse of stiffness $k$: $\alpha = 1/k$), deriving the projection from a small-strain elastic potential rather than treating constraint satisfaction as an unconstrained geometric projection. This reframes PBD's iterative solve as equivalent to a **compliant constraint force** (conceptually related to the CFM/ERP formulation discussed under soft contact modeling), converging to a well-defined physical stiffness independent of iteration count.

The XPBD projection introduces a Lagrange multiplier $\lambda$ per constraint, updated each iteration:

$$\Delta \lambda = \frac{-C(p) - \tilde{\alpha} \lambda}{\sum_i w_i |\nabla_{p_i} C|^2 + \tilde{\alpha}}, \qquad \tilde{\alpha} = \frac{\alpha}{\Delta t^2}$$



$$\Delta p_i = w_i \, \Delta \lambda \, \nabla_{p_i} C$$

with $\lambda$ reset to zero at the start of each full time step (not each iteration) and accumulated across the iterations within that step. Setting $\alpha = 0$ recovers the original PBD's rigid (infinitely stiff) constraint behavior exactly, while $\alpha > 0$ produces genuinely compliant, frame-rate-and-iteration-count-consistent soft behavior — as iteration count and time step vary, the converged material stiffness remains tied to the physically meaningful $\alpha$ parameter rather than drifting with solver configuration.

```mermaid
flowchart TD
    A["Original PBD: constraint fully satisfied each projection (stiffness = iteration/timestep artifact)"] --> B["XPBD: introduce compliance alpha and Lagrange multiplier lambda"]
    B --> C["Each iteration: update lambda using current constraint violation and accumulated lambda"]
    C --> D["Apply position correction scaled by delta-lambda and constraint gradient"]
    D --> E{"More iterations this step?"}
    E -- Yes --> C
    E -- No --> F["Reset lambda to zero at start of NEXT full time step"]
    F --> G["Resulting material stiffness converges to physically meaningful alpha, independent of iteration count"]
```

#### Why This Matters Practically

- **Frame-rate independence**: a cloth or soft body authored with a given compliance value behaves consistently whether the simulation runs at 60 iterations/frame or 10, and across different physics time steps — critical for any application needing deterministic or reproducible behavior across different hardware/performance targets (a common requirement in robotics simulation used for sim-to-real transfer or across differently-provisioned training infrastructure).
- **Physically interpretable tuning**: compliance $\alpha$ can be related to real material stiffness (Young's modulus-derived, for FEM-like XPBD elastic elements) rather than being a purely empirical "feel right" constant, narrowing (though not eliminating) the physical-fidelity gap between XPBD and full FEM approaches.
- **Unified solver for mixed material types**: XPBD's compliance formulation extends naturally to rigid body joints, contact constraints, and soft-body elastic elements within the same iterative solver — this is part of why it has become the basis for unified physics engines handling rigid, soft, particle (cloth/rope), and fluid (via constraint-based SPH-like formulations) simulation within a single consistent framework (e.g., NVIDIA's Flex/PhysX soft-body extensions).

### PBD/XPBD vs. Traditional Approaches

| Aspect | Mass-Spring (explicit) | FEM (implicit) | PBD | XPBD |
| --- | --- | --- | --- | --- |
| Primary quantity solved | Force → acceleration → velocity → position | Force/stress → linear system → velocity/position | Position (direct projection) | Position, with Lagrange multiplier for compliance |
| Stability vs. stiffness | Bound by $\Delta t < 2\sqrt{m/k}$ | Unconditionally stable (implicit) but costs a linear solve | Unconditionally stable | Unconditionally stable |
| Stiffness meaning | Direct spring constant, but mesh-dependent | Physically meaningful (Young's modulus) | Iteration/timestep-dependent (not frame-rate consistent) | Physically meaningful, frame-rate independent |
| Implementation complexity | Low | Moderate-high (assembly, Jacobians, linear solve) | Low-moderate | Moderate |
| Typical use | Simple/legacy cloth, prototyping | Surgical/tissue sim, soft robotics needing quantitative accuracy | Real-time cloth, games, simple soft bodies | Modern real-time cloth/soft-body/rigid-joint unified solvers |

### Practical Considerations for Robotics/Digital-Twin Use

- **Deformable object manipulation research** (cloth folding, cable routing, soft packaging handling) frequently uses PBD/XPBD-based simulators for their real-time performance and stability under the large, fast state changes typical of manipulation contact events, where FEM's implicit solve cost can become a bottleneck at required control-loop rates.
- **Mixed rigid-soft scenes** (a rigid gripper manipulating a soft/compliant object) benefit from XPBD's unified constraint framework, since rigid body joints and soft material constraints can be resolved together consistently rather than requiring separate solver passes with ad hoc coupling.
- [Inference] The specific numerical accuracy of PBD/XPBD relative to full nonlinear FEM for quantitative force-prediction tasks (as opposed to visually/qualitatively plausible deformation) is workload- and parameter-dependent; applications requiring precise force or stress prediction (e.g., validating a soft gripper's actual grip force against real hardware) should benchmark against FEM or physical ground truth rather than assuming XPBD's compliance parameter alone guarantees quantitative accuracy.

### Related Topics

- Mass-spring and finite element models for soft bodies (structural precursor/comparison)
- Soft contact and compliant contact models (shared CFM/compliance conceptual basis)
- Constraint Force Mixing (CFM) and Error Reduction Parameter (ERP) in rigid-body solvers
- Cloth-specific bending and wrinkle preservation techniques
- Unified physics solvers for mixed rigid/soft/particle/fluid simulation (NVIDIA Flex)
- Corotational and hyperelastic FEM constitutive models