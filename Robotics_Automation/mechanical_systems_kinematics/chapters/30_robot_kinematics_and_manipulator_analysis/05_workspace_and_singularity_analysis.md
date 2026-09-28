## Workspace and Singularity Analysis


### Overview

Workspace analysis determines the set of points and orientations a manipulator's end-effector can reach, while singularity analysis identifies configurations within that workspace where the manipulator's velocity-mapping capability degenerates. Both analyses are essential for manipulator design evaluation, task feasibility assessment, and trajectory planning, since a desired task must lie within the workspace and a planned trajectory should generally avoid or carefully manage passage through singular configurations.

### Workspace Definitions

**Key Points**

- **Reachable workspace**: the set of all points in space that the end-effector origin can reach with at least one orientation, considering only position (ignoring what orientations are achievable at each point).
- **Dexterous workspace**: the subset of the reachable workspace where the end-effector can achieve *any* arbitrary orientation (a full solid angle of orientations) while positioned at that point. The dexterous workspace is always a subset of (never larger than) the reachable workspace.
- The distinction matters because many manipulator designs (e.g., a 6-DOF arm with a spherical wrist) have a reachable workspace substantially larger than their dexterous workspace, since orientation flexibility is typically reduced near the boundary of the arm's reach.

```mermaid
flowchart TD
    A["Total Task Space"] --> B["Reachable Workspace<br/>(position achievable,<br/>at least one orientation)"]
    B --> C["Dexterous Workspace<br/>(position achievable with<br/>ANY orientation)"]
```

### Workspace Determination Methods

**Analytical (Geometric) Method**

For simple manipulators (2-3 DOF planar or decoupled spherical-wrist arms), the workspace boundary can be derived in closed form from joint limits and link geometry. For a planar 2R manipulator with link lengths $a_1, a_2$ and full joint range, the reachable workspace is an annulus (ring) with:

$$r_{max} = a_1 + a_2, \quad r_{min} = |a_1 - a_2|$$

If joint 1 has full $360°$ range and joint 2 is limited to a sub-range, the workspace becomes a partial annular sector rather than a full annulus; if joint 2's range excludes $\theta_2 = 0°$ (fully extended) or $\theta_2 = 180°$ (fully folded), the corresponding boundary circle ($r_{max}$ or $r_{min}$) may not actually be reached at every angular position.

**Numerical (Monte Carlo) Method**

For higher-DOF or non-decoupled manipulators where closed-form boundary derivation is impractical, the workspace is approximated by:

1. Randomly (or systematically, on a grid) sampling joint variable combinations within their allowed ranges.
2. Computing forward kinematics for each sample to obtain the corresponding end-effector position (and orientation).
3. Plotting or accumulating the resulting point cloud to visualize/approximate the workspace boundary.

This method is computationally simple and general-purpose but only approximates the true boundary; boundary accuracy improves with sample density, and formal boundary equations are not directly obtained. [Inference] The number of samples needed for a given boundary resolution depends on manipulator DOF count and desired accuracy, and is typically determined empirically rather than from a fixed formula.

**Boundary Surface Method (Jacobian-Based)**

The true workspace boundary corresponds to configurations where the manipulator is at a **boundary singularity** — the position Jacobian $J_v$ loses rank while the manipulator is at a limit of its extension (fully outstretched or fully folded, or at a joint limit). Formally characterizing the boundary surface via these singular configurations gives an alternative, more rigorous approach than pure sampling, at the cost of greater mathematical complexity for spatial (3D) manipulators with many joints.

### Worked Example: Planar 2R Workspace Boundary

**Example**

For the planar 2R manipulator with $a_1 = 0.5\,m$, $a_2 = 0.4\,m$, and both joints unrestricted (full $360°$ range):

$$r_{max} = 0.5 + 0.4 = 0.9\,m, \quad r_{min} = |0.5 - 0.4| = 0.1\,m$$

**Output**: The reachable workspace is a full annulus centered at the base, with outer radius $0.9\,m$ and inner radius $0.1\,m$ (a small unreachable disk exists at the center since the arm cannot fold shorter than the difference of its link lengths). Since this is a 2-DOF planar manipulator producing only a 2D position (no independent orientation control at the end-effector beyond what's implied by $\theta_1+\theta_2$), the notion of a separate "dexterous" workspace in the 3D spherical-wrist sense does not directly apply; every reachable point admits exactly two joint configurations (elbow-up/elbow-down) except at the boundary circles themselves, where only one configuration exists.

### Singularity Analysis

**Key Points**

A singularity occurs where the manipulator Jacobian $J(\mathbf{q})$ loses rank, i.e., $\det(J) = 0$ for a square (non-redundant, 6-DOF) manipulator, or where $J$ fails to achieve its maximum possible rank for non-square cases. Singularities are classified by location and physical cause:

**Boundary Singularities**

Occur at the edge of the reachable workspace — the arm is fully outstretched (maximum reach) or fully folded (minimum reach, if an inner boundary exists). At these configurations, the manipulator cannot move further outward (or inward) regardless of joint velocity; this is an inherent, unavoidable characteristic of the workspace edge rather than a design flaw.

**Interior Singularities**

Occur at configurations within the reachable workspace, away from its boundary, and are generally more operationally significant since they can be encountered during normal operation within the intended working volume. Common interior singularity types for 6-DOF articulated arms:

- **Wrist singularity**: occurs when the wrist axes become aligned/collinear (e.g., the fourth and sixth joint axes of a spherical wrist align when the fifth joint angle passes through zero), causing the wrist to lose one rotational degree of freedom — an infinite number of joint-4/joint-6 combinations produce the same end-effector orientation at this configuration.
- **Elbow (shoulder-elbow) singularity**: occurs when the elbow joint is fully extended (upper arm and forearm collinear), placing the wrist center at maximum reach from the shoulder along that arm configuration — structurally similar in character to a boundary singularity but can occur at an interior point of the overall dexterous workspace depending on base and wrist offset geometry.
- **Shoulder singularity**: occurs when the wrist center lies directly along a specific axis relative to the shoulder/waist joint (commonly when the wrist center is directly above the waist axis of rotation), causing the waist joint angle to become undefined/non-unique.

```mermaid
flowchart LR
    A["Interior Singularities<br/>(6-DOF Articulated Arm)"] --> B["Wrist Singularity<br/>Wrist axes align, loses 1 DOF"]
    A --> C["Elbow Singularity<br/>Arm fully extended"]
    A --> D["Shoulder Singularity<br/>Wrist center on waist axis"]
```

### Detecting Singularities: Determinant and Manipulability

For a square Jacobian, the direct test is $\det(J) = 0$. For general (including non-square, redundant) cases, singularity proximity is assessed using:

$$w = \sqrt{\det(JJ^T)} \quad \text{(Yoshikawa's manipulability measure)}$$

or via the **singular value decomposition** $J = U\Sigma V^T$, where the smallest singular value $\sigma_{min}$ approaching zero indicates proximity to a singularity; $\sigma_{min}$ provides a smoother, more numerically robust indicator near-singularity than the raw determinant, particularly useful in trajectory planning to penalize configurations that approach (but have not yet reached) a singular condition.

### Consequences of Operating Near Singularities

**Key Points**

- Small commanded end-effector velocities require disproportionately large joint velocities as $\sigma_{min} \to 0$, since $\dot{\mathbf{q}} = J^{-1}\mathbf{v}$ (or the pseudoinverse equivalent) becomes ill-conditioned.
- At an exact singularity, motion in at least one task-space direction becomes momentarily unachievable by any combination of joint velocities.
- Conversely, by the Jacobian-transpose force relationship, the manipulator can resist external force/torque in the singular direction with zero joint torque required — a property sometimes deliberately exploited in fixture/mechanical-stop design but generally undesirable for controlled motion tasks.
- Numerical inverse kinematics solvers using pure pseudoinverse methods become unstable near singularities; damped least-squares regularization is the standard mitigation, trading some tracking accuracy for numerical stability in the vicinity of the singular configuration.

### Design and Planning Implications

**Key Points**

- **Manipulator design**: workspace and singularity analysis informs link length selection, joint range specification, and wrist offset geometry during the design phase, aiming to maximize the useful dexterous workspace while pushing interior singularities outside the intended operational envelope where feasible.
- **Trajectory planning**: paths are typically planned to avoid passing directly through or near interior singularities; when unavoidable (e.g., a task requiring the arm to reach nearly full extension), reduced-speed operation or path replanning around the singular region is used to keep joint velocity commands within actuator limits.
- **Redundant manipulator mitigation**: manipulators with $n > 6$ spatial DOF can use the extra degrees of freedom (via null-space motion) to actively reconfigure away from a singularity while maintaining the commanded end-effector task, a capability unavailable to exactly-determined 6-DOF designs.

### Related Topics

- Jacobian matrices and velocity kinematics (manipulability ellipsoid, singular value decomposition)
- Inverse kinematics solution methods (damped least-squares near singularities)
- Redundancy resolution and null-space control for redundant manipulators
- Manipulator design optimization (link length and joint range selection for workspace maximization)
- Trajectory planning and path smoothing around singular configurations
- Pieper's criterion and spherical-wrist manipulator kinematic structure