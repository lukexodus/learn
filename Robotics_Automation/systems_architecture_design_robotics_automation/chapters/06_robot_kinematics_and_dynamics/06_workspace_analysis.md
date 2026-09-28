## Workspace Analysis

### Overview

Workspace analysis is the study of the set of all positions and orientations (poses) that a robot's end-effector can reach, given its kinematic structure, joint types, and joint limits. It is a foundational step in manipulator design and task feasibility evaluation, determining whether a robot can physically perform a required task before any trajectory or control strategy is considered.

**Key Points**

- The workspace is a purely kinematic/geometric property — it depends only on link lengths, joint types, and joint range limits, not on dynamics, actuator torque, or control strategy.
- Workspace analysis informs robot placement relative to a task, manipulator design decisions (link lengths, joint ranges), and identification of problematic regions such as singularities.
- Two primary workspace types are distinguished: **reachable workspace** and **dexterous workspace**.

### Reachable Workspace vs. Dexterous Workspace

**Reachable Workspace**

The set of all end-effector positions (ignoring orientation) that the manipulator can reach in at least one orientation. This defines the outer boundary of where the end-effector can physically go.

**Dexterous Workspace**

The set of positions the end-effector can reach in *every possible orientation*. The dexterous workspace is always a subset of the reachable workspace, since orientation flexibility typically decreases near the boundaries of the reachable region (e.g., at full arm extension, only one orientation may be achievable).

**Key Points**

- The dexterous workspace is generally smaller and more relevant for tasks requiring arbitrary tool orientation (e.g., spray painting, welding at variable angles).
- The reachable workspace is more relevant for tasks where only position matters (e.g., simple pick-and-place with a fixed gripper orientation).

```mermaid
graph TD
    A[Full Configuration Space<br/>joint limits applied] --> B[Reachable Workspace<br/>position only, any orientation]
    B --> C[Dexterous Workspace<br/>position reachable in ALL orientations]
    C -.subset of.-> B
```

### Workspace Boundary Determination

The workspace boundary is generally determined by one or more of the following conditions:

1. **Fully extended configuration** — the arm reaches its maximum radial distance when all joints align to maximize reach (e.g., elbow fully straightened).
2. **Fully retracted/folded configuration** — defines the inner boundary (a "dead zone" near the base that cannot be reached), common in serial arms with a minimum elbow bend constraint.
3. **Joint limit constraints** — hard mechanical or software-imposed limits on joint travel (e.g., $\theta_1 \in [-170°, 170°]$) truncate the theoretically reachable region.
4. **Singular configurations** — points where the manipulator loses one or more degrees of freedom of motion (rank deficiency of the Jacobian); these often lie on or define workspace boundaries.

### Analytical Workspace Computation for Serial Manipulators

For simple serial-link manipulators (2R, 3R planar arms), the workspace can be derived in closed form.

**Example: 2-Link Planar Arm**

For a 2-link planar arm with link lengths $l_1, l_2$ and unlimited joint rotation, the reachable workspace is an annulus (ring):

$$|l_1 - l_2| \leq r \leq l_1 + l_2$$

where $r$ is the radial distance from the base to the end-effector. The outer radius $r_{max} = l_1 + l_2$ corresponds to the fully extended arm; the inner radius $r_{min} = |l_1 - l_2|$ corresponds to the fully folded arm.

```python
import numpy as np
import matplotlib.pyplot as plt

def workspace_2link(l1, l2, n_samples=200):
    theta1 = np.linspace(0, 2*np.pi, n_samples)
    theta2 = np.linspace(-np.pi, np.pi, n_samples)
    xs, ys = [], []
    for t1 in theta1:
        for t2 in theta2:
            x = l1*np.cos(t1) + l2*np.cos(t1 + t2)
            y = l1*np.sin(t1) + l2*np.sin(t1 + t2)
            xs.append(x)
            ys.append(y)
    return np.array(xs), np.array(ys)

# l1=1.0m, l2=0.6m -> annulus with r_min=0.4, r_max=1.6
xs, ys = workspace_2link(1.0, 0.6)
```

For manipulators with **restricted joint ranges** (e.g., $\theta_1 \in [-90°, 90°]$), the annulus becomes a partial sector, and the closed-form boundary equations must incorporate the angular limits directly, often requiring piecewise geometric analysis rather than a single simple formula.

### Numerical / Monte Carlo Workspace Computation

For manipulators with more than 2–3 degrees of freedom, closed-form workspace boundaries become intractable, and numerical sampling methods are used instead.

**Monte Carlo Method**

1. Randomly sample joint configurations $\mathbf{q} = (\theta_1, \theta_2, \ldots, \theta_n)$ within their respective joint limits.
2. Compute forward kinematics for each sample to obtain the end-effector pose.
3. Aggregate all resulting end-effector positions to approximate the reachable workspace as a point cloud.
4. Apply boundary-fitting or convex-hull/alpha-shape algorithms to extract a workspace envelope from the point cloud.

**Key Points**

- Computationally simple and generalizes to any number of degrees of freedom and arbitrary joint types (revolute, prismatic).
- Accuracy improves with sample count but convergence is probabilistic, not exact — boundary regions and thin workspace features (e.g., near-singular protrusions) may be under-sampled.
- [Unverified] The number of samples needed for a given boundary accuracy is problem-dependent (scales with degrees of freedom and workspace complexity), and no universal sample count guarantees a target resolution.

```python
def monte_carlo_workspace(dh_params, joint_limits, n_samples=100000):
    points = []
    for _ in range(n_samples):
        q = [np.random.uniform(lo, hi) for (lo, hi) in joint_limits]
        pose = forward_kinematics(dh_params, q)  # user-provided FK function
        points.append(pose[:3, 3])  # extract position
    return np.array(points)
```

### Workspace Analysis via the Jacobian

The manipulator Jacobian $J(\mathbf{q})$ relates joint velocities to end-effector velocities:

$$\dot{\mathbf{x}} = J(\mathbf{q}) \dot{\mathbf{q}}$$

Workspace analysis uses the Jacobian to identify **singularities** — configurations where $J(\mathbf{q})$ loses rank (i.e., $\det(J) = 0$ for a square Jacobian, or $J$ loses full row rank otherwise). At singularities, the end-effector loses the ability to move in at least one direction in task space regardless of joint velocity magnitude.

**Types of Singularities Relevant to Workspace Boundaries**

- **Boundary singularities**: occur at the edge of the workspace (e.g., fully outstretched arm) — moving further in that direction is kinematically impossible.
- **Interior singularities**: occur within the reachable workspace (e.g., elbow-aligned configurations in some arm geometries) and are more problematic since they cannot be avoided simply by staying within workspace bounds; trajectory planning must actively route around them.

### Manipulability and Workspace Quality Metrics

Beyond simply determining *whether* a point is reachable, workspace analysis often evaluates *how well* a point can be reached — a robot may technically reach a pose but with poor force/velocity transmission capability near a singularity.

**Manipulability Measure (Yoshikawa)**

$$w(\mathbf{q}) = \sqrt{\det(J(\mathbf{q}) J(\mathbf{q})^T)}$$

- $w = 0$ indicates a singular configuration.
- Higher values indicate configurations with better all-around velocity/force transmission capability.
- Used to generate **manipulability maps** across the workspace, highlighting regions of high dexterity versus regions near-singular and best avoided for precision tasks.

**Condition Number**

$$\kappa(J) = \frac{\sigma_{max}(J)}{\sigma_{min}(J)}$$

where $\sigma_{max}, \sigma_{min}$ are the largest and smallest singular values of $J$. A condition number close to 1 indicates isotropic (uniform) transmission in all directions; large values indicate directions of poor controllability.

### Workspace Analysis for Parallel Manipulators

For parallel mechanisms (e.g., Stewart-Gough platforms, delta robots), workspace analysis is fundamentally more complex than for serial arms because:

- The workspace is constrained by the intersection of the reachable regions of *all* kinematic chains simultaneously (every leg/limb must reach its required attachment point).
- Interference and mechanical limits between links (leg-to-leg collisions, universal/spherical joint angle limits) further shrink the usable workspace beyond pure kinematic reach.
- Workspace and dexterity are tightly coupled to the platform orientation; the workspace is often computed and visualized as a family of 2D cross-sections at fixed orientations, since the full 6D reachable set is difficult to represent directly.

**Key Points**

- [Inference] Parallel manipulators typically trade a smaller workspace for higher stiffness, precision, and payload capacity compared to serial manipulators of similar size, which is a well-documented general design tradeoff, though exact figures depend on the specific mechanism.
- Workspace discontinuities (isolated unreachable "islands" within an otherwise reachable region) are more common in parallel mechanisms due to the interplay of multiple closed kinematic loops.

### Visualization Techniques

- **2D cross-sections**: slicing a 3D workspace at fixed height or fixed orientation to produce 2D reachability plots.
- **Point cloud / scatter plots**: direct plotting of Monte Carlo sampled points, often colored by manipulability index to simultaneously convey reachability and dexterity.
- **Isosurfaces**: 3D surface reconstruction (e.g., via marching cubes on a voxelized point cloud) to visualize the workspace boundary as a solid volume.

```mermaid
flowchart LR
    A[Robot Kinematic Model<br/>DH parameters + joint limits] --> B{Analysis Method}
    B --> C[Analytical<br/>closed-form, low-DOF only]
    B --> D[Monte Carlo Sampling<br/>general DOF]
    B --> E[Jacobian-based<br/>singularity/manipulability]
    C --> F[Workspace Boundary]
    D --> F
    E --> G[Dexterity Map]
    F --> H[Manipulator Placement /<br/>Design Decisions]
    G --> H
```

### Practical Applications

**Key Points**

- **Robot cell layout**: workspace analysis determines where to mount a robot relative to a workstation, conveyor, or fixture so that all required task points fall within the dexterous workspace, not just the reachable one.
- **Manipulator design**: link length optimization is often posed as maximizing workspace volume or dexterity subject to a physical size constraint.
- **Redundancy resolution**: for redundant manipulators (more DOF than strictly needed for the task), workspace and manipulability analysis guides the choice of secondary objective (e.g., maximizing distance from singularities) when resolving the null-space of the Jacobian.
- **Reach validation in simulation**: before deploying a trajectory, task poses are checked against the precomputed reachable/dexterous workspace to catch infeasible targets early, rather than relying on inverse kinematics failure at runtime.

**Example**

A robotic arm mounted at a fixed base is being evaluated for a welding task requiring the tool to reach 15 discrete points, each with a required approach orientation normal to the workpiece surface. Workspace analysis would: (1) compute the dexterous workspace via Monte Carlo sampling, (2) check whether all 15 points fall within it, (3) for any points reachable only in the reachable-but-not-dexterous region, verify whether the specific required orientation at that point is achievable, and (4) if points fail, either reposition the robot base or select an alternate manipulator with sufficient link length/DOF.

**Next Steps / Related Topics**

- Forward and inverse kinematics (required inputs to workspace computation)
- The manipulator Jacobian and its role in velocity kinematics
- Singularity analysis and singularity avoidance in trajectory planning
- Redundant manipulator kinematics and null-space optimization
- Parallel manipulator kinematics (Stewart-Gough platforms, delta robots)
- Manipulator design optimization (link length, joint placement for workspace maximization)
- Robot cell layout and reachability studies in industrial automation