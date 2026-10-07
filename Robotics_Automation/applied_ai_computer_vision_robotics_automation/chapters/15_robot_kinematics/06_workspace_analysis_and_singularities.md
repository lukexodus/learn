## Workspace Analysis and Singularities


### Overview

Workspace analysis characterizes the set of poses a manipulator's end-effector can physically achieve, while singularity analysis identifies specific configurations within (or at the boundary of) that workspace where the manipulator's instantaneous motion capability degenerates. Both are essential for manipulator design evaluation, task feasibility assessment, and motion planning, since a planned trajectory that unknowingly passes near a singularity or workspace boundary can produce unexpected control instability or unreachable targets.

### Workspace Definitions

**Key Points**

- **Reachable workspace**: the set of all end-effector positions achievable by at least one joint configuration, regardless of orientation
- **Dexterous workspace**: the set of positions achievable with *arbitrary* orientation — i.e., positions where the end-effector can be oriented in any direction while still reaching that point. The dexterous workspace is always a subset of the reachable workspace (often substantially smaller), since many reachable points can only be approached with a limited range of orientations
- The distinction matters directly for task feasibility: a pick-and-place task requiring only position (not orientation) control needs the target only within the reachable workspace, while a task requiring free orientation at the target (e.g., precision assembly, arbitrary tool approach angles) needs it within the dexterous workspace

### Workspace Determination Methods

#### Analytical Methods

- For simple manipulators (2-3 DOF planar arms), workspace boundaries can be derived in closed form from joint limits and link lengths using geometric/trigonometric analysis
- **Example**: for a 2-link planar arm with link lengths $L_1, L_2$ and unlimited joint rotation, the reachable workspace is an annulus (ring) with outer radius $L_1 + L_2$ and inner radius $|L_1 - L_2|$
- **Limitation**: closed-form workspace boundaries become intractable for manipulators with more than 3 DOF or with restrictive joint limits, since the boundary surface is defined by a complex intersection of joint-limit-constrained manifolds in high-dimensional joint space

#### Numerical (Monte Carlo) Methods

**Key Points**

- Samples joint configurations randomly (respecting joint limits) across the full joint space, evaluates forward kinematics for each sample, and aggregates the resulting end-effector positions/orientations to approximate the workspace boundary
- Widely used in practice for arbitrary-DOF manipulators due to its generality, at the cost of being an approximation whose accuracy depends on sample density — boundary regions and thin workspace "slivers" require disproportionately more samples to characterize accurately than the bulk interior
- [Inference] Sample count requirements scale unfavorably with joint count due to the curse of dimensionality, though the exact scaling depends on the specific manipulator's kinematic structure and desired boundary resolution

#### Boundary-Tracing Methods

- Systematically traces the workspace boundary by identifying configurations where at least one joint is at its limit (boundary singularities are frequently associated with joints at their extremes), producing a more targeted and often more accurate boundary characterization than uniform random sampling

### Kinematic Singularities

A singularity is a configuration $q$ where the manipulator Jacobian $J(q)$ loses rank, meaning some direction of instantaneous end-effector motion becomes unachievable regardless of joint velocity.

**Key Points**

- Mathematically: $\text{rank}(J(q)) < \min(6, n)$, or equivalently for a square Jacobian, $\det(J(q)) = 0$
- Physically manifests as the end-effector losing one or more degrees of instantaneous freedom, and the required joint velocities to achieve a given (achievable) end-effector velocity growing unboundedly as the configuration approaches the singularity

#### Boundary Singularities

- Occur at the outer edge of the reachable workspace (arm fully outstretched) — geometrically intuitive, since the arm cannot extend further and thus cannot move radially outward at these configurations
- Generally straightforward to avoid in practice by keeping planned trajectories within the interior of the reachable workspace with adequate margin

#### Interior Singularities

- Occur *within* the reachable workspace, not merely at its boundary, and are consequently less intuitive and more hazardous — a trajectory can pass directly through the workspace interior and unexpectedly encounter one
- **Wrist singularities**: occur in manipulators with a spherical wrist design when two of the three wrist joint axes become aligned (commonly, joints 4 and 6 coincide when joint 5 passes through $0°$ in many industrial 6-DOF arm designs), causing loss of one rotational DOF at the wrist
- **Elbow/shoulder singularities**: manipulator-geometry-specific configurations (e.g., elbow fully extended along a specific direction relative to the shoulder) that similarly cause rank deficiency

### Manipulability Ellipsoid

A geometric visualization tool for characterizing how "well-conditioned" a configuration is for motion in different directions.

**Key Points**

- Defined via the Jacobian as the image of a unit sphere in joint-velocity space under the linear map $J(q)$: the ellipsoid's semi-axes lengths and directions indicate how much end-effector velocity is achievable per unit joint velocity, in each Cartesian direction
- The ellipsoid degenerates (collapses along one or more axes) precisely at singular configurations, providing a visual/geometric complement to the algebraic manipulability measure $w = \sqrt{\det(JJ^T)}$
- A "well-rounded" ellipsoid indicates isotropic motion capability (similar ease of motion in all directions); a highly elongated ellipsoid indicates the configuration favors motion in one direction at the expense of others

### Workspace and Singularity Map (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420">
\<style\>
.workspace { fill: #eef3fb; stroke: #4a6fa5; stroke-width: 2; }
.dexterous { fill: #d5e5f9; stroke: #2e5a8c; stroke-width: 1.5; stroke-dasharray: 4,3; }
.singularity { fill: #f8d7da; stroke: #c62828; stroke-width: 1.5; }
.label { font-family: sans-serif; font-size: 13px; fill: #222; }
.small { font-family: sans-serif; font-size: 11px; fill: #444; }
\</style\>
<circle class="workspace" cx="350" cy="220" r="180" />
<circle cx="350" cy="220" r="60" fill="white" stroke="#4a6fa5" stroke-width="2" />
<text class="label" x="350" y="60" text-anchor="middle">Reachable Workspace (annulus)</text>
<circle class="dexterous" cx="350" cy="220" r="110" />
<text class="label" x="350" y="150" text-anchor="middle">Dexterous Workspace</text>
<circle class="singularity" cx="350" cy="280" r="14" />
<text class="small" x="370" y="284">Interior singularity (wrist)</text>
<circle class="singularity" cx="350" cy="40" r="10" />
<text class="small" x="200" y="35">Boundary singularity (full extension)</text>
<line x1="350" y1="40" x2="350" y2="70" stroke="#c62828" stroke-width="1" />
</svg>

### Workspace and Singularity Analysis Procedure

```mermaid
flowchart TD
    A[Manipulator kinematic model + joint limits] --> B{DOF and geometry complexity?}
    B -->|Low DOF, simple geometry| C[Analytical workspace boundary derivation]
    B -->|High DOF or complex geometry| D[Monte Carlo joint-space sampling]
    C --> E[Reachable workspace boundary]
    D --> E
    E --> F[Sample orientation reachability at each position]
    F --> G[Identify dexterous workspace subset]
    G --> H[Compute Jacobian across joint-space grid]
    H --> I[Identify rank-deficient configurations]
    I --> J[Classify: boundary vs interior singularities]
    J --> K[Compute manipulability measure across workspace]
    K --> L[Generate workspace + singularity map for planning]
```

### Practical Considerations

- **Trajectory planning implications**: motion planners should ideally avoid trajectories passing through or near interior singularities, since even successful path execution near a singularity can require unrealistically high joint velocities/accelerations at the last instant before the planner or controller detects the issue
- **Manipulability-aware planning**: for redundant manipulators, the null-space degrees of freedom can be actively used to maximize the manipulability measure along a trajectory, steering the arm's overall posture away from singular regions while still executing the primary task
- **Workspace vs. payload/dynamics**: [Inference] the *kinematic* workspace characterizes what poses are geometrically reachable, but a *dynamically* usable workspace (accounting for actuator torque limits under load) is generally smaller and configuration-dependent in ways that require separate dynamic analysis beyond pure kinematic workspace mapping
- **Design-stage use**: workspace and singularity analysis is commonly performed during manipulator design itself (not only for a fixed, already-built robot), informing link length ratios and joint range selections that maximize dexterous workspace volume or push singularities outside the intended operational region

### Example

For a 6-DOF industrial arm intended for a pick-and-place cell:

1. Monte Carlo sampling across the joint space (respecting datasheet joint limits) generates a point cloud approximating the reachable workspace
2. A sub-sampling pass at each reachable position tests a spread of orientations to classify which positions belong to the dexterous workspace
3. The manipulability measure is evaluated across a grid within the workspace, revealing a region near full arm extension (boundary singularity) and a thin surface where the wrist axes align (interior singularity)
4. The pick-and-place cell layout is then designed so that required end-effector poses stay within the dexterous workspace and maintain a manipulability margin away from the identified singular surfaces

### Conclusion

Workspace analysis defines the geometric envelope of achievable poses, while singularity analysis identifies configurations within that envelope where instantaneous motion capability degenerates — together they define not just *where* a manipulator can reach, but *how well* it can move once there. This combined characterization is essential input to both manipulator selection/design and trajectory planning, since a workspace-reachable target may still be operationally problematic if only approachable through or near a singular configuration.

### Related Topics

- Jacobians and differential kinematics
- Manipulability measures and optimization
- Redundant manipulator null-space control
- Inverse kinematics near singular configurations
- Denavit-Hartenberg parameterization and forward kinematics
- Motion planning and trajectory generation (e.g., RRT, MoveIt)
- Manipulator design optimization (link length and joint range selection)