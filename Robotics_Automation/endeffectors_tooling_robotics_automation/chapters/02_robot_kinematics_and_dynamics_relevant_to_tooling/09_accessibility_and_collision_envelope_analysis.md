## Accessibility and Collision Envelope Analysis


### Overview

Accessibility analysis asks whether a robot equipped with a specific end-effector can physically place its tool center point (TCP) at every required pose on a workpiece without violating joint limits, singularities, or collisions. Collision envelope analysis quantifies the swept volume the tool, robot links, workpiece, fixtures, and cell infrastructure occupy, and verifies that these volumes do not interfere at any time during the motion.

Both analyses are performed at design time (offline simulation or geometric computation) and are refined during commissioning. They determine gripper geometry, finger length, tool offsets, mounting orientation, cable routing, fixture layout, and robot placement.

**Key Points**

- Accessibility is a reachability problem in the configuration space $\mathcal{C}$ of the robot, not only in Cartesian space.
- The tool adds mass, offset, and volume that reduce the free workspace relative to the bare-flange workspace.
- Collision checking must include the payload (the grasped part), because the part's geometry changes the envelope after grasp.
- Passing a static check at discrete poses does not guarantee a collision-free path between poses.
- Results depend on model fidelity (CAD accuracy, calibration, tolerances); behavior on the physical cell may differ.

### Foundational Concepts

**Tool Center Point (TCP) and tool frame.** The TCP is the reference point of the end-effector where the process happens (gripper finger midpoint, weld wire tip, suction cup face). The tool frame $\{T\}$ is defined relative to the flange frame $\{F\}$ by a homogeneous transform ${}^{F}T_{T}$.

**Forward kinematics with a tool.**

$${}^{B}T_{T}(\mathbf{q}) = {}^{B}T_{F}(\mathbf{q})\; {}^{F}T_{T}$$

where $\mathbf{q} \in \mathbb{R}^n$ is the joint vector and $\{B\}$ is the robot base frame.

**Configuration space.** The set of all joint vectors $\mathbf{q}$. It partitions into:

- $\mathcal{C}_{free}$: configurations with no collision and within limits
- $\mathcal{C}_{obs}$: configurations in collision (robot, tool, or payload intersects an obstacle or itself)
- $\mathcal{C}_{lim}$: configurations violating joint position limits

**Reachable vs. dexterous workspace.**

| Term | Definition | Relevance to tooling |
| --- | --- | --- |
| Reachable workspace | Set of TCP positions attainable with at least one orientation | Determines whether a point can be touched at all |
| Dexterous workspace | Set of TCP positions attainable with all orientations in a specified set | Determines whether the required approach angle is feasible |
| Task-constrained workspace | Poses attainable subject to approach direction, tolerance cone, and collision constraints | The practically relevant set for a given tool |

### Accessibility Analysis

#### Step 1: Define Target Poses

Each required pose is a frame ${}^{W}T_{i}$ (work frame) with an allowable tolerance. Many processes have a free rotation about the tool axis (e.g., a symmetric suction cup, a welding torch with rotational symmetry), which gives a one-dimensional continuum of valid orientations:

$${}^{W}T_{i}(\theta) = {}^{W}T_{i}^{0}\;\mathrm{Rot}_z(\theta), \quad \theta \in [\theta_{min}, \theta_{max}]$$

Exploiting this redundancy greatly increases accessibility.

#### Step 2: Inverse Kinematics Feasibility

For each target pose (and each sampled $\theta$), solve inverse kinematics (IK) and enumerate the solution branches. A 6-DOF serial arm with a spherical wrist typically has up to 8 closed-form solutions (combinations of shoulder, elbow, and wrist configurations). For each solution check:

1. Joint limits: $q_{j}^{min} \le q_j \le q_j^{max}$
2. Singularity proximity: $\sigma_{min}(J(\mathbf{q})) > \epsilon$ or manipulability $w = \sqrt{\det(J J^T)} > w_{min}$
3. Collision: $\mathbf{q} \notin \mathcal{C}_{obs}$

**Manipulability and conditioning.**

$$w(\mathbf{q}) = \sqrt{\det\!\big(J(\mathbf{q})J(\mathbf{q})^{T}\big)}, \qquad \kappa(\mathbf{q}) = \frac{\sigma_{max}(J)}{\sigma_{min}(J)}$$

A low $w$ or high $\kappa$ near a target pose means the robot cannot generate velocity or force in some direction, which degrades path-following and compliance behavior even when the pose is technically reachable.

#### Step 3: Approach and Retract Feasibility

Grasping and process tasks rarely consist of a single pose. A pick requires a pre-grasp pose offset along the tool approach axis $\hat{a}$ by distance $d$:

$${}^{W}T_{pre} = {}^{W}T_{i}\;\mathrm{Trans}(-d\,\hat{a})$$

Accessibility requires that pre-grasp, grasp, and retreat poses are all feasible and connected by a collision-free linear or joint-space segment within a single IK branch (to avoid a configuration flip mid-approach).

#### Step 4: Reachability Maps

A reachability map discretizes the workspace into voxels and orientations (commonly sampled on a sphere) and stores, for each voxel, the fraction of sampled orientations that admit a valid IK solution. This is the reachability index:

$$R(\mathbf{p}) = \frac{N_{feasible}(\mathbf{p})}{N_{total}(\mathbf{p})}$$

Reachability maps are computed once per robot-plus-tool combination and reused to optimize robot base placement and workpiece location.

**Example**

Pseudocode for computing a task-level accessibility score across a set of target poses and candidate robot base placements:

```python
import numpy as np

def accessibility_score(base_pose, targets, tool_tf, robot, scene,
                        n_theta=12, w_min=0.02):
    """Fraction of targets reachable collision-free from a given base pose."""
    reachable = 0
    for T_target in targets:                       # each target: 4x4 in world frame
        ok_any_theta = False
        for theta in np.linspace(0, 2*np.pi, n_theta, endpoint=False):
            T_goal = T_target @ rot_z(theta)       # free rotation about tool axis
            T_flange = np.linalg.inv(base_pose) @ T_goal @ np.linalg.inv(tool_tf)
            for q in robot.ik_all(T_flange):       # enumerate IK branches
                if not robot.within_limits(q):
                    continue
                if robot.manipulability(q) < w_min:
                    continue
                if scene.in_collision(robot, tool_tf, q):
                    continue
                if not approach_ok(robot, scene, q, T_goal, tool_tf):
                    continue                       # pre-grasp / retreat segments
                ok_any_theta = True
                break
            if ok_any_theta:
                break
        reachable += ok_any_theta
    return reachable / len(targets)

# Sweep candidate base placements and keep the best
best = max(candidate_bases, key=lambda b: accessibility_score(b, targets, tool_tf, robot, scene))
```

**Output**

A typical output is a ranked table of base placements with their accessibility scores, plus a list of unreachable target IDs for the best placement, which drives redesign of the tool offset or fixture orientation. Numerical values depend entirely on the model, sampling density, and thresholds used.

### Collision Envelope Analysis

#### Envelope Definitions

| Envelope type | Description | Typical use |
| --- | --- | --- |
| Static envelope | Volume occupied by the tool at a single pose | Fixture clearance checks |
| Swept volume | Union of volumes occupied over a continuous motion | Path clearance, guarding design |
| Payload-inclusive envelope | Tool plus grasped part, changing after grasp | Post-pick transit checks |
| Open/closed envelope | Gripper at full open vs. closed stroke | Approach vs. transit clearance |
| Cable/hose envelope | Dress-pack sweep including bend radius | Wrist rotation limits |
| Safety envelope | Physical envelope plus stopping distance and margin | Guarding and speed-and-separation monitoring |

The **swept volume** of a moving body $\mathcal{B}$ along a path $\mathbf{q}(t),\; t \in [0,1]$ is:

$$SV = \bigcup_{t \in [0,1]} \mathcal{B}\big(\mathbf{q}(t)\big)$$

Exact swept volumes are expensive; practical tools approximate them by dense sampling of $t$ or by conservative bounding.

#### Geometric Representations for Collision Checking

Model fidelity trades accuracy against computation speed:

| Representation | Accuracy | Speed | Notes |
| --- | --- | --- | --- |
| Full CAD mesh | Highest | Slowest | Suitable for final validation |
| Convex decomposition (e.g., approximate convex parts) | High | Fast | Standard for real-time planners |
| Bounding primitives (spheres, capsules, boxes) | Conservative | Fastest | Common for link approximations and safety zones |
| Signed distance field (SDF) or voxel grid | Grid-limited | Fast queries | Supports minimum-distance and gradient queries |
| Oriented bounding box (OBB) trees / bounding volume hierarchies (BVH) | Exact mesh with acceleration | Fast | Broad-phase then narrow-phase pipeline |

Collision libraries typically use a two-phase pipeline: a **broad phase** (BVH or axis-aligned bounding box overlap) discards distant pairs, then a **narrow phase** (e.g., GJK/EPA on convex shapes) computes exact intersection or penetration depth.

#### Minimum Distance and Clearance Margins

Beyond a binary in/out answer, compute the signed minimum distance $d_{min}(\mathbf{q})$ between the robot-plus-tool set $\mathcal{R}$ and the obstacle set $\mathcal{O}$:

$$d_{min}(\mathbf{q}) = \min_{a \in \mathcal{R}(\mathbf{q}),\; b \in \mathcal{O}} \lVert a - b \rVert$$

with negative values indicating penetration. A design rule sets a required clearance $d_{req}$ that covers manufacturing tolerance, calibration error, part-position uncertainty, and deflection:

$$d_{req} \ge \delta_{cal} + \delta_{part} + \delta_{deflect} + \delta_{safety}$$

Typical component margins are project-specific; the values should be justified from measured or specified tolerances rather than assumed.

#### Self-Collision and Allowed Collision Pairs

- Adjacent links are excluded from checks by an allowed-collision matrix because they always touch at joints.
- Tool-to-robot-link pairs must be included: a long gripper or an offset tool can strike the forearm or wrist housing when the wrist is folded.
- Intentional contact pairs (finger to target part during grasp, suction cup to part surface) are temporarily whitelisted only during the contact phase and re-enabled afterwards.

#### Payload Handling in Collision Checks

When the part is grasped, the collision model changes:

1. Attach the part geometry to the tool frame (rigidly, subject to grasp pose).
2. Disable collision between the part and the gripper fingers (contact pair).
3. Enable collision between the part and the environment, fixtures, and robot links.
4. Update the mass and center of gravity for dynamic checks.

Failing to attach the payload is a frequent source of missed collisions in simulation followed by real-world crashes.

### Tool-Specific Envelope Considerations

**Parallel and angular grippers.**

- Finger stroke sets an open envelope wider than the closed envelope; approach requires clearance for the open state, while transit requires clearance for the closed (plus part) state.
- Angular grippers sweep an arc during actuation, so the swept region is not a simple box.
- Finger length increases reach into cavities but also increases moment arm and the risk of striking neighbors when picking from dense bins.

**Vacuum end-effectors.**

- The suction cup compresses and can tilt on contact; the compliance stroke changes the effective TCP location by several millimeters.
- Vacuum hoses add a dynamic envelope that can drape into the workspace.
- Multi-cup arrays have larger footprints, so accessibility to inner corners or nested parts is limited.

**Welding, dispensing, and process tools.**

- Torch neck angle and stick-out define the accessible approach cone for a joint; deep corner joints may be unreachable with a straight torch and need a bent neck.
- Cable and hose dress packs constrain wrist rotation (e.g., limiting axis 6 to less than a full turn), which removes IK branches from the accessibility set.

**Tool changers.**

- The changer adds fixed length and a larger diameter at the wrist, which lowers reach and increases interference near the flange.
- Tool stand geometry and the docking approach vector require their own clearance analysis.

**Multi-tool and dual-gripper heads.**

- The unused tool is a passive collision body during use of the active tool; its envelope must remain in the check set.

### Path-Level Verification

Pose-level accessibility does not guarantee continuous motion is collision-free.

**Discrete sampling.** Check configurations at spacing $\Delta q$ along the path. The maximum joint step must satisfy a bound derived from the largest link-plus-tool radius $r_{max}$ from the joint axes and the clearance margin:

$$\Delta q_{max} \lesssim \frac{d_{clear}}{r_{max}}$$

This is a conservative small-angle heuristic: if the largest point on the moving body travels less than the clearance between samples, an obstacle cannot be jumped over undetected.

**Continuous collision detection (CCD).** Checks the interval between two configurations directly (e.g., conservative advancement using the distance and an upper bound on point velocities), which avoids tunneling without dense sampling.

**Sampling-based planners.** Rapidly exploring random trees (RRT) and probabilistic roadmaps (PRM) build paths through $\mathcal{C}_{free}$ using a collision checker as an oracle. Planner success depends on the narrowness of passages in $\mathcal{C}_{free}$, which the tool geometry directly influences (bigger tool implies narrower passages).

### Workflow

```mermaid
flowchart TD
    A[Define process poses and tolerances] --> B[Model robot, tool, payload, cell in CAD]
    B --> C[Set TCP and tool frame]
    C --> D[Generate candidate poses with free-rotation sampling]
    D --> E[IK enumeration per pose]
    E --> F{Joint limits and singularity OK?}
    F -- No --> X[Adjust tool offset, base placement, or fixture]
    F -- Yes --> G{Static collision-free?}
    G -- No --> X
    G -- Yes --> H[Check approach and retreat segments]
    H --> I{Path swept volume clear with margin?}
    I -- No --> X
    I -- Yes --> J[Payload-attached transit check]
    J --> K{Cable and dress-pack limits OK?}
    K -- No --> X
    K -- Yes --> L[Cycle-time and safety envelope validation]
    L --> M[Commissioning verification on physical cell]
    X --> D
```

### Illustrative Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" width="640" height="360" font-family="sans-serif" font-size="12">
<title>Gripper Open vs. Closed Collision Envelope (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-size="14" font-weight="bold">Gripper Open vs. Closed Collision Envelope (svg_diagram)</text>


<text x="160" y="50" text-anchor="middle" font-weight="bold">Approach (open)</text>

<rect x="40" y="200" width="30" height="130" fill="#ddd" stroke="#555" />

<rect x="250" y="200" width="30" height="130" fill="#ddd" stroke="#555" />

<text x="55" y="345" text-anchor="middle">wall</text>

<text x="265" y="345" text-anchor="middle">wall</text>

<rect x="130" y="70" width="60" height="30" fill="#8ab" stroke="#246" />

<text x="160" y="90" text-anchor="middle">wrist</text>

<rect x="100" y="100" width="12" height="90" fill="#6a9" stroke="#264" />

<rect x="208" y="100" width="12" height="90" fill="#6a9" stroke="#264" />

<rect x="100" y="100" width="120" height="6" fill="#8ab" stroke="#246" />

<rect x="88" y="100" width="144" height="90" fill="none" stroke="#c33" stroke-dasharray="5,3" />

<text x="160" y="215" text-anchor="middle" fill="#c33">open envelope</text>

<line x1="70" y1="260" x2="250" y2="260" stroke="#333" marker-start="url(#a)" marker-end="url(#a)" />

<text x="160" y="278" text-anchor="middle">bin opening: must exceed open width + margin</text>



<text x="480" y="50" text-anchor="middle" font-weight="bold">Transit (closed + part)</text>

<rect x="450" y="70" width="60" height="30" fill="#8ab" stroke="#246" />

<text x="480" y="90" text-anchor="middle">wrist</text>

<rect x="462" y="100" width="12" height="90" fill="#6a9" stroke="#264" />

<rect x="486" y="100" width="12" height="90" fill="#6a9" stroke="#264" />

<rect x="462" y="100" width="36" height="6" fill="#8ab" stroke="#246" />

<rect x="460" y="150" width="40" height="60" fill="#fc6" stroke="#963" />

<text x="480" y="184" text-anchor="middle" font-size="11">part</text>

<rect x="452" y="100" width="56" height="115" fill="none" stroke="#c33" stroke-dasharray="5,3" />

<text x="480" y="235" text-anchor="middle" fill="#c33">payload-inclusive envelope</text>

</svg>

### Tools and Software

| Category | Examples | Typical role |
| --- | --- | --- |
| Offline robot simulation | Vendor simulators, general-purpose robot simulation suites | Reachability, cycle time, and collision checking in a cell model |
| Motion planning libraries | MoveIt (ROS), OMPL, Pinocchio-based planners | Sampling-based planning with collision oracles |
| Collision libraries | FCL, Bullet, Coal (HPP-FCL) | Broad- and narrow-phase collision and distance queries |
| Reachability mapping | Reuleaux and similar reachability-map tools in the ROS ecosystem | Base placement and workspace analysis |
| CAD interference checking | Native CAD assembly interference and clearance analysis | Static clearance verification of the tool design |

Tool names and capabilities change across versions; consult current documentation before relying on a specific feature.

### Design Guidelines

1. Define the TCP and tool orientation early, since changing them later invalidates all reachability data.
2. Prefer tools that keep the wrist compact; every added centimeter of offset shrinks the dexterous workspace.
3. Exploit rotational symmetry of the process to widen the set of valid orientations.
4. Verify both open and closed gripper states, with and without payload.
5. Model cable and hose dress packs, including wrist rotation limits and minimum bend radius.
6. Include tolerance stack-up and calibration uncertainty in the required clearance instead of using zero-margin checks.
7. Keep a single IK branch through approach, grasp, and retreat to avoid unexpected joint flips.
8. Validate the physical cell against the simulation with a low-speed dry run before production speed.

### Common Pitfalls

- **Missing payload geometry** after grasp, causing undetected collisions in transit.
- **Ignoring tool changer and adapter plates** in the collision model.
- **Checking poses but not paths**, missing collisions in between waypoints.
- **Over-simplified bounding volumes** that falsely reject feasible poses, or under-sized ones that miss real contact.
- **Ignoring joint speed and acceleration limits**, so a path that is kinematically feasible may be dynamically infeasible in the required cycle time.
- **Stale CAD**: simulation results only hold if the model matches the as-built tool, fixture, and cell.
- **Treating simulation clearance as ground truth**: real clearances vary with calibration, thermal effects, and part variation. [Inference] A commissioning margin beyond simulated clearance is generally prudent, though the appropriate value is application-specific.

### Conclusion

Accessibility and collision envelope analysis convert a tool concept into a validated, reachable, collision-free process. The rigorous approach combines IK-based reachability with singularity and joint-limit screening, payload-aware geometric collision checking with justified clearance margins, and path-level verification of swept volumes. Because results depend on model fidelity and physical tolerances, simulation outcomes should be confirmed during commissioning.

### Related Topics

- Jacobian, singularity analysis, and manipulability ellipsoids for tool design
- Tool center point (TCP) calibration methods
- Reachability maps and robot base placement optimization
- Sampling-based motion planning (RRT, PRM) and trajectory optimization
- Continuous collision detection and swept-volume computation
- Signed distance fields for collision avoidance
- Payload identification and dynamic load limits
- Cable and dress-pack management for wrist-mounted tooling
- Safety zones, speed-and-separation monitoring, and guarding design
- Tool changer design and tool stand clearance analysis