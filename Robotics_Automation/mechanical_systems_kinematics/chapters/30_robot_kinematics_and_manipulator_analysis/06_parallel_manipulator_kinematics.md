## Parallel Manipulator Kinematics


### Overview

Parallel manipulators consist of a moving platform connected to a fixed base through multiple independent kinematic chains (limbs/legs) acting in parallel, in contrast to serial manipulators where a single open chain connects base to end-effector. This structural difference fundamentally inverts the relative difficulty of forward and inverse kinematics: for parallel manipulators, inverse kinematics is typically straightforward (often closed-form), while forward kinematics is generally the harder problem, frequently requiring numerical solution and admitting multiple valid solutions (assembly modes).

### Structural Characteristics

**Key Points**

- Multiple closed kinematic loops connect the base to the moving platform, as opposed to the single open chain of a serial manipulator.
- Actuators are typically located at or near the fixed base (rather than distributed along the chain as in many serial designs), reducing the moving mass and inertia that must be accelerated during operation.
- Higher structural stiffness and load-carrying capacity relative to weight compared to equivalent-reach serial manipulators, since load is shared across multiple limbs rather than cantilevered through a single chain.
- Generally smaller and more complex-shaped workspace than a comparable serial manipulator, along with more intricate singularity behavior, as a trade-off for the stiffness and precision advantages.

```mermaid
flowchart TD
    A["Fixed Base"] --> B["Limb 1 (actuated)"]
    A --> C["Limb 2 (actuated)"]
    A --> D["Limb 3 (actuated)"]
    A --> E["... Limb n"]
    B --> F["Moving Platform"]
    C --> F
    D --> F
    E --> F
```

### The Stewart-Gough Platform (6-DOF Parallel Manipulator)

The most widely studied parallel manipulator architecture: a moving platform connected to the base by six independent prismatic-actuated limbs (typically implemented as linear actuators, "legs"), each limb connected to the base and platform via spherical or universal joints, providing full 6-DOF spatial motion capability.

**Inverse Kinematics (Straightforward, Closed-Form)**

Given the desired platform pose (position $\mathbf{p}$ and orientation $R$) relative to the base, each leg's required length $L_i$ is computed directly from the geometry: the vector from the base attachment point $\mathbf{b}_i$ to the corresponding platform attachment point (transformed into the base frame) is:

$$\mathbf{l}_i = \mathbf{p} + R\,\mathbf{a}_i - \mathbf{b}_i$$



$$L_i = \|\mathbf{l}_i\|$$

where $\mathbf{a}_i$ is the attachment point location expressed in the platform's own local frame. Since this computation is a direct vector calculation for each of the six legs independently, with no coupled system of equations to solve, inverse kinematics for a Stewart-Gough platform is computationally simple and always closed-form.

**Forward Kinematics (Generally Numerical)**

Given six known leg lengths $L_1, \ldots, L_6$, determining the resulting platform pose $(\mathbf{p}, R)$ requires solving the full system of six nonlinear equations (one per leg length constraint) simultaneously for the six pose unknowns (three position, three orientation). This system is generally **not solvable in closed form** for the general Stewart-Gough architecture; [Inference] closed-form forward kinematics solutions exist only for specific restricted geometric configurations (e.g., certain symmetric attachment point arrangements), and are not available for a fully general Stewart-Gough platform geometry, so numerical iterative methods (Newton-Raphson on the pose variables, or specialized polynomial elimination methods from parallel-robot research literature) are the standard general-purpose approach.

The forward kinematics problem for a general Stewart-Gough platform is also known to admit **multiple valid solutions** (multiple platform poses consistent with the same six leg lengths, corresponding to different "assembly modes" of the mechanism); research has established upper bounds on the maximum number of real assembly-mode solutions for the general 6-6 Stewart-Gough architecture. [Unverified] The exact maximum solution count depends on the specific attachment-point geometry class and has been refined across the parallel-kinematics research literature; readers requiring the precise bound for a given platform geometry should consult current specialized parallel-manipulator kinematics references rather than assume a single universal figure.

```mermaid
flowchart LR
    A["Desired platform pose<br/>(p, R)"] -- "Inverse Kinematics<br/>(closed-form, per-leg)" --> B["Six leg lengths<br/>L1...L6"]
    B -- "Forward Kinematics<br/>(numerical, multiple solutions)" --> A
```

### Worked Example: 3-DOF Planar Parallel Manipulator (3-RRR)

**Example**

Consider a simplified planar parallel manipulator: a triangular moving platform connected to a fixed base by three identical RRR (revolute-revolute-revolute) limbs, each limb's first joint actuated (at the base) and the remaining two passive, providing 3-DOF planar motion (2 translation + 1 rotation).

**Inverse kinematics** for limb $i$: given the desired platform pose (position of platform attachment point $\mathbf{p}_i$, determined directly from platform center position and orientation via rigid-body transformation), and known base attachment point $\mathbf{b}_i$ and link lengths $l_{i1}, l_{i2}$ for that limb, the actuated base joint angle $\theta_{i1}$ is found using the same planar 2R geometric inverse kinematics approach (law of cosines) as for a serial 2-link arm — treating each limb independently as its own 2-link chain reaching from $\mathbf{b}_i$ to $\mathbf{p}_i$:

$$\cos\theta_{i2} = \frac{d_i^2 - l_{i1}^2 - l_{i2}^2}{2\,l_{i1}\,l_{i2}}, \quad d_i = \|\mathbf{p}_i - \mathbf{b}_i\|$$



$$\theta_{i1} = \text{atan2}(\Delta y_i, \Delta x_i) - \text{atan2}(l_{i2}\sin\theta_{i2},\ l_{i1}+l_{i2}\cos\theta_{i2})$$

**Output**: Since this reduces to three independent instances of the standard serial 2R inverse kinematics problem (one per limb), the inverse kinematics of this parallel architecture is fully closed-form and computationally simple — directly reflecting the general principle that parallel-manipulator inverse kinematics decomposes into independent per-limb geometric problems, each of which is itself often solvable using standard serial-chain methods.

**Forward kinematics** for this same architecture (given three actuated joint angles, find platform pose) requires solving a coupled system relating all three limb geometric constraints simultaneously, since the platform's position and orientation must simultaneously satisfy the closure equations of all three limbs — this is markedly more involved than the inverse problem and, for general (non-symmetric) limb attachment geometries, [Inference] typically requires numerical solution or specialized algebraic elimination techniques from parallel-mechanism kinematics literature rather than a simple closed-form formula analogous to the inverse case.

### Singularity Analysis: Two Jacobian Types

Parallel manipulators exhibit a richer singularity structure than serial manipulators because two distinct Jacobian relationships exist, connecting actuated joint velocities $\dot{\boldsymbol\theta}$ to platform velocity $\dot{\mathbf{x}}$ through an implicit constraint equation of the form $J_x \dot{\mathbf{x}} + J_\theta \dot{\boldsymbol\theta} = 0$:

- **Inverse kinematic singularity ($J_\theta$ singular)**: occurs when $\det(J_\theta) = 0$; at this configuration, the platform can undergo non-zero velocity even when all actuated joints are held fixed (zero joint velocity) — the mechanism gains an uncontrollable, unconstrained instantaneous degree of freedom. This is generally considered a more severe and safety-critical singularity type than the analogous serial-manipulator singularity, since the platform can move despite locked actuators.
- **Forward kinematic singularity ($J_x$ singular)**: occurs when $\det(J_x) = 0$; at this configuration, the platform loses the ability to move in at least one task-space direction regardless of actuated joint velocity — structurally analogous to the standard serial-manipulator Jacobian singularity.
- **Combined (architecture) singularity**: configurations where both $J_x$ and $J_\theta$ become singular simultaneously, associated with fundamental changes in the mechanism's local mobility that depend on the specific manipulator's geometric architecture.

```mermaid
flowchart TD
    A["Parallel Manipulator<br/>Singularity Types"] --> B["Inverse Kinematic Singularity<br/>(J_theta singular)<br/>Platform moves with actuators LOCKED"]
    A --> C["Forward Kinematic Singularity<br/>(J_x singular)<br/>Platform loses a DOF direction"]
    A --> D["Combined/Architecture Singularity<br/>(both J_x and J_theta singular)"]
```

### Comparison: Parallel vs. Serial Manipulator Kinematics

| Characteristic | Serial Manipulator | Parallel Manipulator |
| --- | --- | --- |
| Inverse kinematics | Generally harder; may need numerical methods for non-decoupled designs | Generally straightforward, closed-form (per-limb geometric solution) |
| Forward kinematics | Direct, always closed-form (matrix chain product) | Generally harder; often numerical, multiple assembly-mode solutions |
| Actuator placement | Distributed along the chain | Typically concentrated at/near the base |
| Stiffness-to-weight | Lower (cantilevered chain) | Higher (load shared across limbs) |
| Workspace | Generally larger, simpler shape | Generally smaller, more complex shape |
| Singularity types | One Jacobian, one singularity class | Two Jacobians ($J_x$, $J_\theta$), multiple singularity classes |

### Common Applications

**Key Points**

- **Stewart-Gough platforms**: flight simulators, machine tool positioning stages, precision alignment systems.
- **Delta robots** (a specific parallel architecture using parallelogram linkages to constrain platform orientation, providing pure 3-DOF translation): high-speed pick-and-place operations in packaging and electronics assembly, valued for very high acceleration capability due to low moving mass (actuators fixed at the base).
- **Planar parallel manipulators** (e.g., 3-RRR, 5-bar linkages): 2D/planar positioning tasks, some haptic feedback devices.

### Related Topics

- Forward kinematics of serial manipulators (contrasting direct closed-form computation)
- Inverse kinematics solution methods (contrasting decoupling and numerical approaches)
- Jacobian matrices and velocity kinematics (extended to the dual-Jacobian parallel case)
- Delta robot kinematics and high-speed pick-and-place trajectory design
- Mechanism mobility analysis (Grubler-Kutzbach criterion) for closed-loop kinematic chains
- Workspace and singularity analysis (contrasting serial vs. parallel singularity classification)