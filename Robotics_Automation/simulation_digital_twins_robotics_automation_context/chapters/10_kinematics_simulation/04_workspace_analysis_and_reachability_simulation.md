## Workspace Analysis and Reachability Simulation


### Overview

Workspace analysis characterizes the set of poses (positions and orientations) that a manipulator's end-effector can physically reach, given its kinematic structure and joint limits. Reachability simulation is the computational process of estimating, visualizing, and validating that set — typically as a precursor to robot cell layout, task feasibility checks, and digital twin validation against a physical robot's datasheet-specified envelope. This is a downstream consumer of forward kinematics (via Denavit-Hartenberg or product-of-exponentials parameterizations) applied densely or systematically across the joint space.

---

### Core Definitions

- **Reachable workspace**: the set of all end-effector positions achievable by at least one joint configuration, regardless of orientation.
- **Dexterous workspace**: the subset of the reachable workspace where the end-effector can achieve *every* orientation (a strict subset of the reachable workspace for most serial arms).
- **Task-oriented workspace**: the subset of poses satisfying an application-specific orientation or approach-vector constraint (e.g., a welding torch that must always point downward within a tolerance cone).
- **Workspace boundary**: the outer (and sometimes inner) surface separating reachable from unreachable poses; often corresponds to fully extended or fully folded arm configurations.
- **Void / hole**: an unreachable region enclosed within the reachable workspace, common in arms with joint limits or offset links.

---

### Analytical Methods

#### Closed-Form Boundary Derivation

For simple chains (2R, 3R planar arms, or spherical wrists), the workspace boundary can be derived symbolically. For a 2-link planar arm with link lengths $l_1, l_2$ and unlimited joint rotation, the reachable workspace is an annulus:

$$|l_1 - l_2| \leq \sqrt{x^2 + y^2} \leq l_1 + l_2$$

When joint limits are imposed ($\theta_1 \in [\theta_{1,\min}, \theta_{1,\max}]$, etc.), the boundary becomes a bounded region requiring case analysis on which joint limit is active, and closed-form expressions rapidly become intractable beyond 3 DOF.

#### Jacobian-Based Local Analysis

The manipulator Jacobian $J(\theta)$ relates joint velocities to end-effector spatial velocity:

$$\dot{x} = J(\theta)\,\dot{\theta}$$

Near workspace boundaries, $J(\theta)$ loses rank (a kinematic singularity), which provides a **local, differential** test for boundary proximity: as a configuration approaches maximum reach or a singular posture, $\det(J J^T) \to 0$. The manipulability index

$$w(\theta) = \sqrt{\det(J(\theta) J(\theta)^T)}$$

is commonly plotted across a workspace slice to visualize how close each point is to a singularity, distinct from whether the point is reachable at all.

---

### Numerical / Simulation-Based Methods

Because closed-form boundaries are impractical beyond simple chains, reachability is most often computed numerically in simulation. Three dominant approaches:

#### 1. Monte Carlo Sampling

Randomly sample joint configurations $\theta_i \sim \mathcal{U}(\theta_{i,\min}, \theta_{i,\max})$, compute forward kinematics for each sample, and accumulate the resulting end-effector positions (or full poses) into a point cloud or voxel grid.

```python
import numpy as np

def monte_carlo_workspace(fk_function, joint_limits, n_samples=200_000):
    """
    fk_function: callable(theta_vector) -> (x, y, z) end-effector position
    joint_limits: list of (min, max) tuples, one per joint
    """
    n_joints = len(joint_limits)
    lows = np.array([lim[0] for lim in joint_limits])
    highs = np.array([lim[1] for lim in joint_limits])

    samples = np.random.uniform(lows, highs, size=(n_samples, n_joints))
    points = np.array([fk_function(theta) for theta in samples])
    return points  # (n_samples, 3) point cloud approximating the workspace
```

Monte Carlo sampling scales well with DOF count (unlike grid sampling) but produces uneven point density and requires a large sample count to resolve fine boundary detail; convergence is generally assessed by tracking how the estimated boundary volume changes as sample count increases. [Unverified: required sample count for a given accuracy is problem-dependent and should be empirically checked via convergence plots rather than assumed.]

#### 2. Grid-Based (Discretized Joint Space) Sampling

Systematically discretize each joint's range into $k$ steps and enumerate the full Cartesian product of configurations. This guarantees uniform coverage of joint space but suffers from combinatorial explosion: for $n$ joints and $k$ steps each, the sample count is $k^n$, becoming computationally prohibitive beyond about 5–6 DOF at fine resolution. Commonly paired with voxelization of the output space (e.g., 3D occupancy grid) to bound memory use regardless of sample count.

#### 3. Voxel-Based Occupancy Accumulation

Rather than storing raw point clouds, many implementations discretize the reachable-position output space into a 3D voxel grid and mark voxels as reachable if any sampled configuration lands inside them. This is the representation used by common tools such as **ReachabilityMap-style analyses in MoveIt** (via the `moveit_visual_tools` /`reachability_map` utilities) and forms the basis for reachability inversion (see Reuleaux below).

```python
def voxelize_workspace(points, voxel_size, bounds_min, bounds_max):
    """
    points: (N,3) array of sampled end-effector positions
    Returns: set of occupied voxel index tuples
    """
    indices = np.floor((points - bounds_min) / voxel_size).astype(int)
    occupied = set(map(tuple, indices))
    return occupied
```

---

### Reachability Inversion: Capability and Base Placement

A key practical application in robot cell design is inverting the question: rather than "where can the end-effector reach," the question becomes "where should the robot's *base* be placed so that a required task region is reachable." This is the basis of the **Reuleaux** framework (ROS-Industrial), which:

1. Computes a voxelized reachability map with a per-voxel **reachability index** (fraction of sampled orientations at that position that were kinematically feasible, via IK success rate).
2. Computes a **capability map**, ranking voxels by manipulability or reachability quality rather than binary reach/no-reach.
3. Supports **base placement optimization**: given a fixed task workspace (e.g., a set of weld points on a car frame), the tool searches over candidate base poses to maximize coverage of the task region using the precomputed capability map, avoiding a full re-simulation for each candidate base pose.

[Unverified: exact algorithmic internals and current API of Reuleaux should be checked against its repository documentation, as tool internals may have changed since training data.]

---

### Reachability with Orientation: Dexterity Analysis

Position-only workspace analysis is often insufficient for tasks requiring specific tool orientation (e.g., pick-and-place with a fixed gripper approach vector, spray painting, or camera-on-wrist inspection). Full reachability analysis samples over $SE(3)$ rather than $\mathbb{R}^3$:

- For each candidate position, sample a set of candidate orientations (e.g., using a Fibonacci sphere or uniform $SO(3)$ sampling via unit quaternions).
- Attempt inverse kinematics for each (position, orientation) pair.
- The **reachability index** at that position is the fraction of sampled orientations for which IK succeeded.

This produces the **dexterous workspace** (index = 1.0, all orientations reachable) as a strict subset of the full reachable workspace (index > 0, at least one orientation reachable).

---

### Simulation Toolchain Integration

| Tool / Library | Role in Reachability Analysis |
| --- | --- |
| MoveIt (ROS/ROS 2) | IK solver integration (KDL, TRAC-IK, BioIK) for per-pose reachability queries; supports reachability map generation via companion packages |
| Reuleaux | Dedicated reachability and capability map generation, base placement optimization |
| PyBullet / MuJoCo | Batch forward/inverse kinematics evaluation for custom Monte Carlo or grid sampling pipelines |
| Drake | Differentiable kinematics enabling gradient-based workspace boundary refinement in addition to sampling |
| RoboDK / vendor-specific simulators (e.g., ABB RobotStudio, KUKA.Sim) | Built-in reachability visualization tied to CAD-imported robot models, commonly used for cell layout validation |

[Inference: relative popularity and typical use-case fit across these tools reflects general robotics community practice as of the author's training data; current feature sets should be checked against each project's documentation.]

---

### Worked Example: Voxel Reachability Map for a 6-DOF Arm

```mermaid
flowchart TD
    A[Load robot model: URDF plus joint limits] --> B[Define voxel grid over candidate task space]
    B --> C[For each voxel center, sample N candidate orientations]
    C --> D[Attempt IK for position, orientation pair]
    D --> E{IK converges within tolerance?}
    E -- Yes --> F[Increment reachable count for voxel]
    E -- No --> G[Discard sample]
    F --> H[Compute reachability index per voxel = successes / N]
    G --> H
    H --> I[Aggregate into reachability map]
    I --> J[Visualize as color coded point cloud or heatmap]
    J --> K[Use for cell layout or base placement optimization]
```

---

### Workspace Cross-Section Visualization

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" font-family="Helvetica, Arial, sans-serif">
<title>Planar Cross-Section of a 2-Link Arm Workspace with Joint Limits (svg_diagram)</title>
<rect x="0" y="0" width="700" height="380" fill="#ffffff" />
<text x="20" y="28" font-size="15" font-weight="bold" fill="#1a1a1a">Planar Cross-Section: Reachable Workspace vs. Dexterous Subset (svg_diagram)</text>

<line x1="350" y1="60" x2="350" y2="340" stroke="#bbb" stroke-width="1" />
<line x1="150" y1="220" x2="600" y2="220" stroke="#bbb" stroke-width="1" />
<text x="605" y="224" font-size="10" fill="#888">x</text>
<text x="355" y="65" font-size="10" fill="#888">y</text>

<path d="M 350 90 A 130 130 0 1 1 349.9 90" fill="#eaf2f8" stroke="#2980b9" stroke-width="1.5" />
<circle cx="350" cy="220" r="130" fill="none" stroke="#2980b9" stroke-width="1.5" />
<circle cx="350" cy="220" r="40" fill="#ffffff" stroke="#2980b9" stroke-width="1.5" />

<path d="M 350 220 L 470 140 A 130 130 0 0 1 470 300 Z" fill="#f9e79f" fill-opacity="0.6" stroke="#d4ac0d" stroke-width="1.5" />

<circle cx="350" cy="220" r="70" fill="#d5f5e3" fill-opacity="0.6" stroke="#27ae60" stroke-width="1.5" />

<circle cx="350" cy="220" r="5" fill="#2c3e50" />
<text x="358" y="215" font-size="10" fill="#2c3e50">base</text>

<rect x="30" y="270" width="14" height="14" fill="#eaf2f8" stroke="#2980b9" />
<text x="50" y="282" font-size="11" fill="#333">Full reachable annulus (unlimited joint rotation)</text>
<rect x="30" y="295" width="14" height="14" fill="#f9e79f" fill-opacity="0.6" stroke="#d4ac0d" />
<text x="50" y="307" font-size="11" fill="#333">Reachable subset under actual joint limits</text>
<rect x="30" y="320" width="14" height="14" fill="#d5f5e3" fill-opacity="0.6" stroke="#27ae60" />
<text x="50" y="332" font-size="11" fill="#333">Dexterous inner zone (all orientations reachable)</text>

<text x="30" y="355" font-size="10" fill="#777">Inner white disk (radius |l1 - l2|) is a geometric void: unreachable regardless of joint limits.</text>

</svg>

---

### Common Pitfalls in Simulated Reachability Analysis

- **Ignoring self-collision**: raw kinematic reachability (position/orientation achievable in free space) overestimates the true usable workspace if link-link or link-environment collisions are not checked per sampled configuration; a complete pipeline pairs FK/IK sampling with a collision checker (e.g., FCL via MoveIt's planning scene).
- **IK solver bias**: numerical IK solvers (e.g., Jacobian pseudo-inverse-based) may fail to find a valid solution that *does* exist due to local minima or poor seeding, undercounting reachability; using an analytic IK solver where available, or multiple randomized seeds per query, reduces this false-negative rate. Behavior varies by solver implementation and robot geometry.
- **Sampling resolution artifacts**: coarse voxel grids or low orientation sample counts can produce jagged or falsely disconnected workspace boundaries; convergence should be checked by increasing resolution until the estimated boundary volume stabilizes.
- **Confusing reachable and dexterous workspace** when reporting a single "workspace" figure to stakeholders, since these represent materially different guarantees for task feasibility.

---

### Digital Twin Relevance

Workspace and reachability analysis is typically performed early in digital twin construction, before dynamics or control validation, because it determines whether the twin's kinematic model (and, by extension, the physical robot and cell layout it represents) can geometrically execute the intended task set at all. A mismatch between simulated reachability and the physical robot's actual reach — often due to an incorrect joint limit, link offset, or DH/PoE parameter error inherited from the kinematic model — is a common early validation failure point, making cross-checking the reachability map against the manufacturer's published workspace envelope (available for most industrial arms) a standard verification step before proceeding to trajectory or dynamics simulation.

---

**Related Topics**

- Inverse kinematics solvers: analytic, numerical (Jacobian-based), and learning-based approaches
- Manipulability and dexterity indices (Yoshikawa manipulability measure, condition number of $J$)
- Collision-aware motion planning (RRT, PRM) and planning scene construction
- Robot cell layout optimization and base/fixture placement
- Singularity analysis in serial manipulators
- Redundancy resolution for kinematically redundant (>6 DOF) arms
- Sim-to-real validation of kinematic models against physical robot datasheets