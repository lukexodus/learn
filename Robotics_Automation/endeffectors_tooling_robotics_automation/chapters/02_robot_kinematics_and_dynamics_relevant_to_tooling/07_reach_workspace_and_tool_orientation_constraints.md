## Reach, Workspace, and Tool Orientation Constraints


### Overview

A robot's ability to use an end-effector depends on where the tool center point (TCP) can be placed and in what orientations it can be held at each placement. Three related concepts govern this:

- **Reach**: the maximum distance from the robot base (or a defined reference axis) at which the flange or TCP can be positioned. Datasheet reach is typically quoted to the wrist center or the flange face, not to the tool tip.
- **Workspace**: the set of all TCP positions (and, in the refined sense, poses) the manipulator can attain, bounded by link lengths, joint limits, and collision and singularity considerations.
- **Tool orientation constraints**: restrictions on the rotation of the tool frame at a given position, imposed by joint limits, wrist architecture, singularities, cable and hose routing, process requirements, and collisions.

End-effector geometry directly modifies all three. A tool extends the kinematic chain by a fixed transform, shifting the effective workspace, reducing usable reach in some directions, and imposing orientation requirements (for example a welding torch that must hold a work angle within a few degrees). Cell layout, tool design, and program feasibility depend on a quantitative understanding of these effects.

**Key Points**

- Datasheet reach applies to the flange or wrist center; the usable reach at the TCP depends on tool length and orientation.
- Workspace has a position component (reachable set) and an orientation component (dexterous set); the fully dexterous region is much smaller than the reachable region.
- Tool orientation feasibility is set by wrist joint ranges, singularities, and collisions between tool and robot links or environment.
- Tool offsets convert the workspace of the flange into a different workspace for the TCP through the tool transform.
- Reachability is necessary but not sufficient; a pose must also be free of singularities, joint-limit violations, and collisions, and must have adequate manipulability and load capacity.

### Kinematic Foundations

The pose of the tool frame in the base frame is the composition of the forward kinematics and a fixed tool transform:

$${}^{B}\mathbf{T}_{TCP}(\mathbf{q}) = {}^{B}\mathbf{T}_{F}(\mathbf{q})\;{}^{F}\mathbf{T}_{TCP}$$

where ${}^{B}\mathbf{T}_{F}(\mathbf{q})$ is the flange pose from forward kinematics and ${}^{F}\mathbf{T}_{TCP}$ is the constant tool transform (translation plus rotation). Each is a $4\times4$ homogeneous transformation:

$${}^{F}\mathbf{T}_{TCP} = \begin{bmatrix} \mathbf{R}_t & \mathbf{p}_t \\ \mathbf{0}^T & 1 \end{bmatrix}$$

**Inverse kinematics** finds $\mathbf{q}$ such that ${}^{B}\mathbf{T}_{TCP}(\mathbf{q})$ equals a desired pose. A target TCP pose ${}^{B}\mathbf{T}_{TCP}^{des}$ is converted to a required flange pose:

$${}^{B}\mathbf{T}_{F}^{req} = {}^{B}\mathbf{T}_{TCP}^{des}\,\left({}^{F}\mathbf{T}_{TCP}\right)^{-1}$$

Then standard inverse kinematics is solved for the flange. This inversion is why tool geometry alters the workspace: the required flange position equals the desired TCP position minus the rotated tool offset:

$$\mathbf{p}_F^{req} = \mathbf{p}_{TCP}^{des} - \mathbf{R}_F^{req}\,\mathbf{p}_t$$

**Example:** A tool with $\mathbf{p}_t = (0, 0, 0.30)$ m (300 mm along flange z). If the target TCP is at $(0.90, 0, 0.50)$ m with the tool pointing straight down (flange z axis pointing in $-z_B$), then:

$$\mathbf{p}_F^{req} = (0.90, 0, 0.50) - (0,0,-1)\cdot0.30 = (0.90, 0, 0.80)\ \text{m}$$

The flange must be 0.30 m higher than the TCP, and its radial distance is 0.90 m. If the robot's flange reach at that height is only 0.85 m, the point is unreachable with this orientation even though the TCP position looks modest. Reorienting the tool changes $\mathbf{p}_F^{req}$ and can restore reachability.

### Reach

#### Definitions

| Term | Definition | Notes |
| --- | --- | --- |
| Maximum horizontal reach | Largest radial distance from axis 1 to the wrist center or flange with the arm outstretched | Quoted on datasheets; measured to a defined point (wrist center or flange face varies by vendor) |
| Maximum vertical reach | Largest height of the wrist center or flange above the base plane | Depends on axis 2 and 3 ranges |
| Minimum reach | Smallest radial distance the wrist center can attain | Limited by axis 3 range and link collisions |
| Wrist-center reach | Reach of the intersection point of the wrist axes | Used in analytic inverse kinematics decoupling |
| TCP reach | Reach of the tool tip in a specified orientation | Determined by tool length and orientation |

**Effective reach loss due to tooling:** For a tool of length $L_t$ extending along the flange normal and a required tool direction $\hat{\mathbf{u}}$ (unit vector), the flange must satisfy:

$$\mathbf{p}_F = \mathbf{p}_{TCP} - L_t\,\hat{\mathbf{u}}$$

The maximum TCP radial reach in a given direction is therefore approximately:

$$R_{TCP,max}(\hat{\mathbf{u}}) \approx R_{F,max} + L_t\,(\hat{\mathbf{u}}\cdot\hat{\mathbf{e}}_r)$$

where $\hat{\mathbf{e}}_r$ is the outward radial unit vector. A tool pointing outward (horizontal, away from the base) extends reach; a tool pointing inward or downward at the edge of the workspace gains nothing or loses reach. This expression is a first-order approximation that ignores changes in achievable flange orientation. [Inference: exact limits require solving the full inverse kinematics.]

#### Reach in Different Directions

A tool pointing straight down at the reach boundary requires the wrist to bend $90^\circ$ from the forearm axis, which is often near an axis 5 range limit. Practical usable reach for top-down tasks is often noticeably smaller than the datasheet horizontal reach. Conversely, tasks requiring the tool to point toward the base (reaching back over the robot) are restricted by minimum reach and link collisions.

### Workspace

#### Classifications

| Workspace type | Definition |
| --- | --- |
| Reachable workspace | Set of all positions the TCP can occupy in at least one orientation |
| Dexterous workspace | Set of positions the TCP can occupy in every orientation (all of $SO(3)$) |
| Constant-orientation workspace | Set of positions reachable while holding a specified tool orientation |
| Task workspace | Set of poses required by the application, which must lie within the intersection of the above with additional constraints |
| Usable (safe) workspace | Reachable set reduced by singularity margins, joint-limit margins, collision zones, and payload/manipulability requirements |

For a typical 6-axis industrial arm with a spherical wrist, the reachable workspace is roughly a hollow, sphere-like shell bounded by maximum and minimum reach and by joint limits on axes 1, 2, and 3 (with a dead zone behind the base if axis 1 has limited travel). The truly dexterous workspace is a small subset because wrist joint ranges rarely allow every orientation at every position. [Inference: in practice, dexterity is stated per task rather than as a single global figure.]

#### Workspace Shape by Robot Architecture

| Architecture | Workspace shape | Tooling consequence |
| --- | --- | --- |
| Articulated (6R) | Approximately spherical shell with cutouts | Large volume relative to footprint; orientation dexterity depends on wrist |
| SCARA | Cylindrical-like planar reach with limited vertical stroke | Tool orientation restricted to rotation about vertical axis; tools must point vertically |
| Cartesian / gantry | Rectangular prism | Orientation set by wrist or tool head; workspace boundaries are simple and axis-aligned |
| Delta / parallel | Small, roughly cylindrical or dome-shaped | High speed; limited tilt range; tool orientation typically limited to rotation about vertical |
| Collaborative arm (7R or 6R) | Spherical-ish with larger joint ranges (often $\pm 360^\circ$ on several joints) | Larger orientation freedom, but reach is often smaller than industrial arms of similar payload |
| Redundant (7-DoF) | Same reachable set with added self-motion | Redundancy resolves orientation and obstacle constraints; the null space allows the elbow to move without changing TCP pose |

#### Computing Workspace Numerically

A common approach is to sample joint space, compute forward kinematics, and record the TCP positions and orientations.

```python
import numpy as np

def sample_workspace(fk, joint_limits, n_samples=200000, seed=0):
    """
    fk: function q -> 4x4 homogeneous TCP pose (includes tool transform)
    joint_limits: array of shape (dof, 2) with [min, max] in radians
    Returns positions (N x 3) and z-axes of the tool (N x 3).
    """
    rng = np.random.default_rng(seed)
    lo, hi = joint_limits[:, 0], joint_limits[:, 1]
    positions = np.empty((n_samples, 3))
    tool_z = np.empty((n_samples, 3))
    for i in range(n_samples):
        q = rng.uniform(lo, hi)
        T = fk(q)
        positions[i] = T[:3, 3]
        tool_z[i] = T[:3, 2]
    return positions, tool_z

def reachable_voxels(positions, voxel_size=0.05):
    idx = np.floor(positions / voxel_size).astype(int)
    return np.unique(idx, axis=0)
```

**Output:** A set of occupied voxels approximating the reachable workspace. To estimate the constant-orientation workspace, filter samples by the angle between `tool_z` and a desired direction, using a tolerance:

```python
def constant_orientation_mask(tool_z, desired_dir, tol_deg=10.0):
    desired = desired_dir / np.linalg.norm(desired_dir)
    cosang = tool_z @ desired
    return cosang >= np.cos(np.deg2rad(tol_deg))
```

Random sampling is simple but gives coverage that thins at the boundary; boundary estimation improves with more samples or with inverse-kinematics-based reachability maps. [Inference: sample count needed depends on desired boundary accuracy.]

#### Reachability and Capability Maps

A **reachability map** stores, for each position (voxel) in the workspace, the fraction of orientations from a discretized set that are attainable. This fraction is often called the **reachability index**. A **capability map** extends it with quality measures such as manipulability. These maps are used to decide where to place the robot base relative to the task, where to mount the workpiece, and which regions are low-risk for tool orientations.

$$\text{RI}(\mathbf{p}) = \frac{N_{reachable}(\mathbf{p})}{N_{orientations}}$$

A value near 1 indicates a highly dexterous region; a value near 0 indicates a marginal region where only a few orientations work.

### Tool Orientation Constraints

#### Sources of Orientation Constraints

| Source | Description | Example |
| --- | --- | --- |
| Joint limits | Wrist axis ranges limit achievable rotations | Axis 5 typically $\pm 100^\circ$ to $\pm 130^\circ$ on many industrial arms [Inference: varies by model] |
| Wrist singularity | Loss of a rotational degree of freedom when axes align | Axis 5 near $0^\circ$ in roll-pitch-roll wrists |
| Tool self-collision | Tool body intersects forearm or wrist housing at extreme wrist angles | Long or wide tools colliding with axis 4 housing |
| Environment collision | Fixture, part, or cell structure blocks approach | Deep-pocket access requiring specific tool tilt |
| Process requirement | Application demands specific angles | Weld travel and work angles; dispensing perpendicular to surface; laser incidence angle |
| Cable and hose routing | Twist and bend limits of dress packs | Continuous axis 6 rotation limited by cable twist |
| Payload orientation | Load diagram depends on orientation | Fluid-filled tool or suction load requiring upright orientation |
| Sensor line of sight | Vision, laser, or proximity sensors need unobstructed view | Camera on tool must see the part |
| Safety limits | Speed and separation limits or restricted tool orientation in collaborative operation | Sharp tool pointed away from operators |

#### Representing Orientation

Orientation can be represented by rotation matrices, unit quaternions, or Euler/roll-pitch-yaw angles. Each has trade-offs:

- **Rotation matrix** $\mathbf{R}\in SO(3)$: no singularities, nine parameters with six constraints.
- **Unit quaternion** $\mathbf{q}=[w,x,y,z]^T$ with $\|\mathbf{q}\|=1$: compact, no gimbal lock, double cover ($\mathbf{q}$ and $-\mathbf{q}$ are the same rotation).
- **Euler angles**: intuitive, but have representational singularities (gimbal lock) that can be confused with kinematic wrist singularities. For ZYX convention the singularity occurs at pitch $=\pm 90^\circ$.

**Angular error between orientations:**

$$\theta = 2\arccos\left(|\mathbf{q}_1\cdot\mathbf{q}_2|\right)$$

or from rotation matrices:

$$\theta = \arccos\left(\frac{\text{tr}(\mathbf{R}_1^T\mathbf{R}_2) - 1}{2}\right)$$

#### Axis-Symmetric Tools and Free Rotation

Many tools are symmetric about their approach axis (for example a cylindrical vacuum cup, a drill, a spray nozzle, a screwdriver bit). For such tools, rotation about the tool axis does not change the process, so the task pose has only five constrained degrees of freedom (three position plus two direction), and one rotational freedom is **task-redundant**. This freedom can be used to:

- avoid wrist singularities,
- keep joints away from limits,
- resolve cable twist,
- improve manipulability.

Formally, a tool with symmetry axis $\hat{\mathbf{z}}_t$ accepts any orientation of the form:

$$\mathbf{R}_{des}(\phi) = \mathbf{R}_0\,\mathbf{R}_z(\phi), \qquad \phi\in[-\pi,\pi)$$

and the planner can choose $\phi$ to optimize a secondary objective. Tools without symmetry, such as parallel-jaw grippers with a specific finger orientation, do not have this freedom, which constrains reach and increases joint-limit conflicts.

#### Orientation Tolerances

Some processes tolerate orientation deviation within a cone or range:

| Process | Typical constrained quantity | Allowed variation |
| --- | --- | --- |
| Arc welding | Work angle and travel angle | Often a few degrees to about $\pm 10^\circ$ depending on process and joint [Inference: process-specific; refer to welding procedure specification] |
| Dispensing / sealing | Nozzle perpendicularity to surface | Often within a few degrees |
| Vacuum picking | Cup axis to surface normal | Depends on cup type; bellows cups tolerate more tilt than flat cups |
| Laser processing | Incidence angle | Depends on material and reflection considerations |
| Painting | Spray angle relative to surface | Varies with coating quality requirements |
| Screwdriving | Bit axis to screw axis | Small tolerance, often a few degrees or less |

These tolerances define an orientation set (a cone or a wedge) rather than a single orientation, increasing the feasible solution space for inverse kinematics.

#### Approach Direction and Cone Constraints

For a tool that must approach along direction $\hat{\mathbf{a}}$ within a half-angle $\beta$, the orientation constraint is:

$$\hat{\mathbf{z}}_t\cdot\hat{\mathbf{a}} \ge \cos\beta$$

This is a convex constraint on the direction of the tool axis and is easily included as an inequality in optimization-based inverse kinematics or in sampling-based planners.

### Wrist Joint Limits and Singularities

#### Roll-Pitch-Roll Wrist Singularity

For a spherical wrist with axes 4, 5, 6 where axis 5 is the pitch joint, the wrist singularity occurs when $q_5 = 0$ (axes 4 and 6 collinear). At this configuration:

- Only the sum $q_4 + q_6$ affects the tool orientation; the individual values are indeterminate.
- The wrist loses one rotational degree of freedom about the direction perpendicular to both axes.
- Near singularity, small Cartesian orientation changes require very large joint velocities.

The wrist Jacobian determinant is proportional to $\sin q_5$:

$$\det \mathbf{J}_{wrist} \propto \sin q_5$$

**Implications for tool orientation:**

- A tool pointing straight along the forearm axis (axis 5 at $0^\circ$) sits on the singularity. Tasks that need the tool aligned with the forearm, such as reaching straight into a deep bore in line with the arm, are problematic.
- Program orientation to keep $|q_5|$ above a margin (commonly at least $5^\circ$ to $15^\circ$ depending on speed requirements). [Inference: margin choice is application- and controller-dependent.]

#### Shoulder and Elbow Singularities

Other singularities also constrain tool placement:

- **Shoulder singularity:** the wrist center lies on the axis of joint 1, so joint 1 becomes indeterminate. This limits positions directly above or below the base.
- **Elbow singularity:** the arm is fully extended or fully folded, so the wrist center is at maximum or minimum reach. The Jacobian loses rank in the radial direction. This is why usable reach is less than datasheet reach when smooth motion is needed.

The **manipulability measure** quantifies proximity to singularity:

$$w(\mathbf{q}) = \sqrt{\det\left(\mathbf{J}(\mathbf{q})\mathbf{J}(\mathbf{q})^T\right)}$$

and the **condition number** of the Jacobian:

$$\kappa(\mathbf{J}) = \frac{\sigma_{max}(\mathbf{J})}{\sigma_{min}(\mathbf{J})}$$

with $\kappa\to\infty$ at a singularity. Planning often enforces $w > w_{min}$ or $\kappa < \kappa_{max}$ along the path.

#### Joint Range and Multiple Inverse Kinematic Solutions

For a 6R arm with spherical wrist, a given TCP pose generally has up to eight inverse kinematic solutions, arising from three binary choices:

| Configuration flag | Options |
| --- | --- |
| Shoulder | Left / right (or front / back) |
| Elbow | Up / down |
| Wrist | Flip / no flip |

Different solutions may violate joint limits or produce collisions, so tool orientation feasibility depends on selecting an admissible configuration. Controllers use configuration flags (for example, turn and configuration data) to disambiguate. Switching between solution branches requires passing through a singularity or a different path, so a program must remain within one branch, which restricts the continuous set of orientations along a path.

### Effect of Tool Geometry on Feasible Orientations

#### Tool Length and Offset

Long tools amplify the effect of orientation changes on flange position. A flange-frame orientation change $\delta\boldsymbol{\theta}$ moves the TCP by:

$$\delta\mathbf{p}_{TCP} = \delta\boldsymbol{\theta}\times\mathbf{p}_t$$

so a longer $\|\mathbf{p}_t\|$ demands larger flange motion to sweep the tool through a given angle. This has two consequences:

- The swept volume of the tool grows, increasing collision risk.
- Reorientations near the workspace boundary may push the flange out of reach.

#### Offset (Non-Coaxial) Tools

Tools whose TCP is laterally offset from the flange axis (angled heads, right-angle grippers, offset welding torches) shift the workspace asymmetrically. Because the offset rotates with the wrist, the reachable set for the TCP is not simply the flange set translated; it depends on orientation. Such tools can improve access to recessed features (for example a 90-degree head for a horizontal hole approached from above), and can also lose access in orientations where the offset points toward the robot.

**Example: angled tool for side access**

A 45-degree angled gripper with $\mathbf{R}_t = \mathbf{R}_y(45^\circ)$ and $\mathbf{p}_t=(0.05,0,0.20)$ m allows picking from a vertical wall while the flange approaches diagonally, keeping axis 5 well away from zero. The trade-off is that the tool's effective payload CoG is offset laterally, increasing wrist moment.

#### Tool Envelope and Swept Volume

The tool envelope $\mathcal{E}_t$ is the union of the tool's geometry. As the tool moves, it sweeps a volume:

$$\mathcal{S} = \bigcup_{t} \mathbf{T}_{TCP}(t)\,\mathcal{E}_t$$

Collision-free feasibility requires $\mathcal{S}$ to avoid obstacles, fixtures, and the robot's own links. Coarse envelope models (spheres, capsules, oriented boxes) are used for fast checking, followed by mesh-based checks for final validation.

#### Multi-Tool and Tool Changer Effects

A tool changer adds its own length and can reduce the reach and orientation range slightly. Tool stand locations must be inside the reachable workspace in the required orientations, and tool-change poses should have good manipulability, since tool changers usually need alignment accuracy along the insertion axis.

### Redundancy and Null-Space Use

If the task dimension $m$ is smaller than the number of joints $n$, the arm is kinematically redundant with respect to the task. Examples: 7-DoF arms on a 6-DoF task, or 6-DoF arms on a 5-DoF task (axis-symmetric tool). Joint velocities can be written as:

$$\dot{\mathbf{q}} = \mathbf{J}^{+}\dot{\mathbf{x}} + \left(\mathbf{I}-\mathbf{J}^{+}\mathbf{J}\right)\dot{\mathbf{q}}_0$$

where $\mathbf{J}^{+}$ is the Moore-Penrose pseudoinverse and $\dot{\mathbf{q}}_0$ is an arbitrary joint velocity projected into the null space, where it produces no task-space motion. Choosing:

$$\dot{\mathbf{q}}_0 = k\,\nabla_{\mathbf{q}} H(\mathbf{q})$$

lets the controller optimize a secondary criterion $H$ such as manipulability, distance from joint limits, or obstacle clearance.

**Joint-limit avoidance criterion (mid-range criterion):**

$$H(\mathbf{q}) = -\frac{1}{2n}\sum_{i=1}^{n}\left(\frac{q_i - \bar{q}_i}{q_{i,max}-q_{i,min}}\right)^2, \qquad \bar{q}_i = \frac{q_{i,max}+q_{i,min}}{2}$$

Maximizing $H$ keeps joints near the middle of their ranges, improving orientation flexibility.

### Practical Workflow for Feasibility Checking

1. **Define the task frames.** Specify each required TCP pose (position plus orientation tolerance) in the workpiece or base frame.
2. **Define the tool transform.** Enter ${}^{F}\mathbf{T}_{TCP}$ accurately, including any tool tilt.
3. **Compute required flange poses.** Use ${}^{B}\mathbf{T}_{F}^{req} = {}^{B}\mathbf{T}_{TCP}^{des}({}^{F}\mathbf{T}_{TCP})^{-1}$.
4. **Check reach.** Verify the flange or wrist center lies inside the robot's reach envelope with margin.
5. **Solve inverse kinematics** for all branches; discard solutions that violate joint limits.
6. **Check singularity margins** using $\sin q_5$, manipulability, or condition number along each path segment.
7. **Check collisions** for tool, robot, cabling, workpiece, fixtures, and cell.
8. **Check load conditions** at the resulting poses, since load-diagram compliance and wrist torque depend on orientation.
9. **Optimize free parameters** (task-symmetric rotation, base position, workpiece placement) to improve margins.
10. **Validate in simulation** and then on the real robot at reduced speed.

**Example: reachability check function**

```python
import numpy as np

def check_pose_feasible(T_tcp_des, T_tool, ik_solver, joint_limits,
                        q5_index=4, q5_margin_deg=10.0):
    """
    T_tcp_des: 4x4 desired TCP pose in base frame
    T_tool:    4x4 tool transform (flange -> TCP)
    ik_solver: function T_flange -> list of joint solutions (each array of length dof)
    joint_limits: array (dof, 2) in radians
    """
    T_flange_req = T_tcp_des @ np.linalg.inv(T_tool)
    solutions = ik_solver(T_flange_req)
    feasible = []
    for q in solutions:
        in_limits = np.all(q >= joint_limits[:, 0]) and np.all(q <= joint_limits[:, 1])
        away_from_sing = abs(q[q5_index]) > np.deg2rad(q5_margin_deg)
        if in_limits and away_from_sing:
            feasible.append(q)
    return feasible   # empty list means infeasible under these criteria
```

**Output:** A list of joint solutions that satisfy joint limits and the wrist singularity margin. An empty list signals that the pose should be reoriented (using tool symmetry, if available), the workpiece relocated, or the tool geometry changed. Collision and load checks would be applied to the returned solutions as subsequent filters.

### Worked Example: Tool Orientation at the Reach Boundary

**Scenario:** A 6-axis robot with a stated maximum flange horizontal reach of 1.40 m at a height of 0.60 m above the base (illustrative). A pick station requires the TCP at radial distance 1.50 m, height 0.60 m, with the suction tool ($L_t = 0.25$ m along flange z) pointing straight down.

**Step 1:** Required flange position. With the tool axis pointing down, the flange sits directly above the TCP at height $0.60 + 0.25 = 0.85$ m, and at radial distance 1.50 m.

**Step 2:** Compare with reach. The flange needs radial 1.50 m at height 0.85 m. The datasheet gives maximum radial flange reach of 1.40 m at 0.60 m height; at 0.85 m the available radial reach is somewhat less than the 1.40 m maximum, since the reach envelope contracts above and below the shoulder height. Therefore the pose is infeasible: $1.50 > 1.40$.

**Step 3:** Options.

- Tilt the tool outward. If the tool is tilted $30^\circ$ from vertical away from the robot (tool axis pointing down and outward), the flange offset from the TCP becomes:

$$\Delta r = L_t\sin 30^\circ = 0.125\ \text{m (radially inward of TCP)}, \qquad \Delta z = L_t\cos 30^\circ \approx 0.217\ \text{m}$$

The flange is at radial $1.50 - 0.125 = 1.375$ m and height $0.60 + 0.217 = 0.817$ m. That radial value is below 1.40 m, so the pose may be reachable if the envelope at 0.817 m height still admits 1.375 m. [Inference: requires checking the actual reach envelope at that height.]

- Alternatively, move the station closer, mount the robot on a riser, or use a longer-reach robot.

**Step 4:** Check orientation feasibility. A $30^\circ$ tilt requires axis 5 to deviate appropriately; verify $|q_5|$ is within range and away from $0^\circ$ singularity, and verify the suction cup tolerates a $30^\circ$ approach angle relative to the part surface, otherwise the part surface must be tilted (for example a sloped fixture).

**Conclusion of example:** Tool orientation is a design variable that can recover reach. The cost is an orientation constraint on the process (suction cup tilt tolerance) and possibly increased wrist load from the offset CoG.

### Diagrams

**Feasibility decision flow**

```mermaid
flowchart TD
    A[Desired TCP pose and orientation tolerance] --> B[Apply tool transform: compute required flange pose]
    B --> C{Flange within reach envelope?}
    C -- No --> R1[Reorient tool, relocate part or base, change tool length]
    C -- Yes --> D[Solve inverse kinematics: all branches]
    D --> E{Any solution within joint limits?}
    E -- No --> R1
    E -- Yes --> F{Singularity margin satisfied?}
    F -- No --> R2[Use tool symmetry or redundancy to change orientation or configuration]
    F -- Yes --> G{Collision-free: tool, robot, cabling, cell?}
    G -- No --> R2
    G -- Yes --> H{Load diagram and wrist torque OK at pose?}
    H -- No --> R3[Reduce tool offset or mass, slow motion, change pose]
    H -- Yes --> I[Pose feasible]
    R1 --> A
    R2 --> D
    R3 --> A
```

**Reach reduction from tool orientation (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 340" width="600" height="340" font-family="sans-serif" font-size="12">
<title>Reach reduction from tool orientation (svg_diagram)</title>
<text x="300" y="22" text-anchor="middle" font-weight="bold">Reach reduction from tool orientation (svg_diagram)</text>
<line x1="40" y1="290" x2="570" y2="290" stroke="#333" />
<text x="560" y="308" text-anchor="end">radial distance r</text>
<rect x="40" y="250" width="40" height="40" fill="#d9d9d9" stroke="#333" />
<text x="60" y="275" text-anchor="middle">Base</text>
<path d="M 80 250 A 380 380 0 0 1 460 250" fill="none" stroke="#888" stroke-dasharray="6,4" />
<text x="270" y="118" text-anchor="middle" fill="#555">Flange reach limit R_F,max</text>
<line x1="460" y1="250" x2="460" y2="250" stroke="#333" />
<circle cx="460" cy="250" r="5" fill="#b3cde3" stroke="#333" />
<text x="460" y="238" text-anchor="middle">Flange</text>
<line x1="460" y1="250" x2="460" y2="300" stroke="#c00" stroke-width="3" />
<circle cx="460" cy="300" r="5" fill="#c00" />
<text x="470" y="318" fill="#c00">TCP, tool down: TCP r = flange r</text>
<line x1="460" y1="250" x2="530" y2="250" stroke="#2a7" stroke-width="3" />
<circle cx="530" cy="250" r="5" fill="#2a7" />
<text x="530" y="240" text-anchor="middle" fill="#2a7">TCP, tool horizontal outward: r extended by L_t</text>
<line x1="460" y1="250" x2="410" y2="300" stroke="#e80" stroke-width="3" />
<circle cx="410" cy="300" r="5" fill="#e80" />
<text x="330" y="335" fill="#e80">TCP, tool tilted inward: r reduced</text>
</svg>

### Common Constraint Violations and Remedies

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| "Target unreachable" or IK failure at a boundary pose | Required flange position lies outside reach after subtracting tool offset | Tilt tool outward, shorten tool, move workpiece or base, use riser |
| Joint limit alarm on axis 4 or 6 during a routine path | Unconstrained tool-axis rotation drifting toward limit, or cable-twist limit | Use tool symmetry to unwind; reorient at a safe location; adjust start configuration |
| Erratic wrist motion or speed limiting near a point | Approaching wrist singularity ($q_5\approx 0$) | Change tool approach angle, add wrist flip configuration, alter path to avoid alignment |
| Configuration change required mid-path | Path crosses between IK branches | Split the program, insert a reconfiguration move in free space, or reposition the workpiece |
| Tool collides with forearm at extreme wrist angle | Tool envelope large relative to wrist geometry | Add offset adapter, use angled tool, limit wrist angle in program |
| Process quality varies along path | Orientation tolerance exceeded at some poses | Check orientation error along path; adjust fixture angle or path orientation planning |
| Overload at certain poses only | Load diagram or wrist moment violated at particular orientations | Compute moment for each pose; alter orientation or reduce tool offset |

### Design Guidance for Tooling

- **Place the TCP within the region of high reachability and manipulability.** Locate workpieces and fixtures where the reachability index is high, ideally near the middle of the workspace and away from elbow-extended or folded configurations.
- **Prefer axis-symmetric tool geometry where the process allows.** The extra rotational freedom relaxes orientation constraints.
- **Keep tool length as short as the task permits.** Longer tools increase required flange excursions and sweep volume.
- **Use angled or offset tools deliberately** to keep the wrist away from singularities and to reach recessed features, accounting for the added CoG offset.
- **Design tool interfaces to minimize collision with the wrist.** Use a low-profile changer and tapered tool bodies near the flange.
- **Leave margin.** Design to a usable workspace with reserve (for example staying some distance inside reach and joint limits) because calibration error, part variation, and tolerance stack-up shift required poses.
- **Simulate with the actual tool model** including cable and hose envelopes, and include swept-volume checks along all paths, not only at taught points.
- **Document tool frames and constraints** in the tool data sheet: TCP transform, approach direction, orientation tolerance, allowed free rotation, maximum tilt, and forbidden regions.

### Summary of Key Relationships

| Concept | Expression | Use |
| --- | --- | --- |
| TCP pose | ${}^{B}\mathbf{T}_{TCP} = {}^{B}\mathbf{T}_{F}(\mathbf{q})\,{}^{F}\mathbf{T}_{TCP}$ | Forward kinematics with tool |
| Required flange position | $\mathbf{p}_F = \mathbf{p}_{TCP} - \mathbf{R}_F\mathbf{p}_t$ | Reach check with tool offset |
| Radial reach with tool | $R_{TCP,max}\approx R_{F,max}+L_t(\hat{\mathbf{u}}\cdot\hat{\mathbf{e}}_r)$ | First-order estimate |
| Orientation error | $\theta=\arccos\left(\frac{\text{tr}(\mathbf{R}_1^T\mathbf{R}_2)-1}{2}\right)$ | Tolerance evaluation |
| Approach cone | $\hat{\mathbf{z}}_t\cdot\hat{\mathbf{a}}\ge\cos\beta$ | Orientation constraint |
| Wrist singularity | $\det\mathbf{J}_{wrist}\propto\sin q_5$ | Roll-pitch-roll wrists |
| Manipulability | $w=\sqrt{\det(\mathbf{J}\mathbf{J}^T)}$ | Distance from singularity |
| Null-space motion | $\dot{\mathbf{q}}=\mathbf{J}^+\dot{\mathbf{x}}+(\mathbf{I}-\mathbf{J}^+\mathbf{J})\dot{\mathbf{q}}_0$ | Redundancy resolution |
| Reachability index | $\text{RI}(\mathbf{p})=N_{reachable}/N_{orientations}$ | Workspace quality |

**Conclusion**

Reach, workspace, and tool orientation constraints form the kinematic feasibility envelope for any end-effector application. The tool transform converts a TCP requirement into a flange requirement, so tool length and offset directly reduce or reshape the usable workspace. Orientation feasibility is limited by wrist joint ranges, singularities, inverse kinematic branch structure, collisions, and process tolerances, and only a subset of the reachable workspace is dexterous. Effective tooling design uses symmetry and redundancy to relax constraints, keeps tools short and compact, positions tasks in high-reachability regions, and validates feasibility through inverse kinematics, singularity margins, swept-volume collision checks, and load checks at every required pose. Reach values, joint ranges, and singularity behavior differ by robot model and controller, so all figures must be confirmed against the manufacturer's documentation and verified in simulation and on the physical robot.

**Related Topics**

- Inverse kinematics solution branches and configuration control in industrial controllers
- Reachability and capability map generation for cell layout and base placement
- Wrist singularity avoidance and path blending strategies
- Redundancy resolution and null-space optimization for 7-DoF arms
- Tool frame (TCP) calibration methods and accuracy
- Collision checking with swept volumes, capsule models, and mesh-based verification
- Cable and dress-pack routing constraints on continuous rotation axes
- Workcell layout optimization and robot base placement
- Trajectory planning with orientation constraints and task-space regions
- Payload-dependent limits on tool orientation and wrist moment