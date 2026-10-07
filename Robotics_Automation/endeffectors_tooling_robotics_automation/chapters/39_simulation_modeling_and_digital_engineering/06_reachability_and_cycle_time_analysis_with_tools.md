## Reachability and Cycle Time Analysis with Tools


### Overview

Reachability analysis determines whether a robot, carrying a specific end-effector, can attain every required target pose inside its workcell. Cycle time analysis predicts how long the robot, tool, and surrounding equipment need to complete one production cycle. Both are performed in simulation before hardware exists, and both depend strongly on the **tool**: its Tool Center Point (TCP), its geometry, its mass, and its actuation timing.

A target is a pose of the TCP in a work object frame. The tool determines which flange poses are needed to place the TCP on that target, so changing the tool (length, orientation, offset, or swept geometry) changes which targets are reachable, which collisions occur, and how long the motion takes. Analyzing reach and cycle time without the real tool model gives results that look precise but are not trustworthy.

**Key Points**

- Reachability is more than "inside the workspace." A target is reachable only if an inverse kinematics (IK) solution exists within joint limits, is collision-free with tool and held part, and keeps acceptable margin from singularities.
- Tool length, mounting orientation, and TCP offset directly reshape the reachable set.
- Processes with a free rotation (welding torch, spindle, dispensing nozzle, vacuum cup) have a redundant degree of freedom that the analysis can exploit.
- Cycle time is the sum of motion time, tool time, and wait time. Tool time is often a large share of short cycles.
- Payload (tool plus part) changes acceleration limits in many controllers, so omitting part mass can make simulated cycle times optimistic.
- Simulation results should be validated against the real controller or measured times. Behavior varies by controller version and vendor.

### Fundamental Concepts

| Term | Definition |
| --- | --- |
| Workspace | Set of positions the robot flange or TCP can reach, ignoring orientation constraints |
| Reachable workspace | Positions attainable with at least one orientation |
| Dexterous workspace | Positions attainable with all required orientations |
| Task-specific reachability | Whether the actual target poses (position and orientation) are attainable, collision-free, and within limits |
| Inverse kinematics (IK) | Computation of joint values that place the flange (and thus the TCP) at a commanded pose |
| Configuration | One of several discrete IK solutions (for a six-axis arm, commonly up to eight, from shoulder, elbow, and wrist flip choices) |
| Singularity | Configuration where the Jacobian loses rank, causing loss of a Cartesian degree of freedom and high joint speeds |
| Manipulability | Scalar measure of how well the arm can move in all Cartesian directions at a configuration |
| Cycle time | Time for one complete production cycle, including motion, tool actions, and waits |
| Takt time | Required time per unit set by demand, which cycle time must not exceed |
| Throughput | Units produced per unit time, $1/t_{cycle}$ for a single station |

### Tool Influence on the Reachable Set

The commanded TCP pose and the flange pose are related through the fixed tool transform. For a target pose $T_{B}^{target}$ in the robot base frame:

$$T_{B}^{F} = T_{B}^{target}\left(T_{F}^{T}\right)^{-1}$$

The IK solver must reach the flange pose $T_{B}^{F}$, not the TCP pose. Consequences:

- **Longer tools** move the required flange position away from the target along the tool axis, so the wrist may need to stay farther back, and the robot's usable envelope near its base shrinks.
- **Offset or angled tools** (for example a 45° angled torch) change the approach direction, so the same target may demand very different wrist angles.
- **Wide tools** (palletizing grippers, multi-cup vacuum tools) are limited by collision more than by kinematics.
- **Heavy tools** reduce the allowable speed and acceleration, and can reduce the usable workspace when the robot's payload-moment limits depend on COG distance.

The lever-arm effect also applies to errors in the tool model. For a TCP at distance $L$ from the flange, an angular mounting error $\delta\theta$ produces:

$$\delta p \approx L\,\delta\theta$$

A 0.5° error ($\approx 0.00873$ rad) at $L = 0.300$ m yields about 2.6 mm of TCP displacement, which can turn a "reachable with clearance" result into a real collision.

```mermaid
flowchart TD
    A["Target pose in work object frame"] --> B["Apply inverse tool transform"]
    B --> C["Flange pose in base frame"]
    C --> D["Solve IK: up to 8 configurations"]
    D --> E{"Within joint limits?"}
    E -- "No" --> X["Unreachable"]
    E -- "Yes" --> F{"Collision-free with tool and part?"}
    F -- "No" --> X
    F -- "Yes" --> G{"Singularity margin acceptable?"}
    G -- "No" --> H["Reachable but flagged: poor manipulability"]
    G -- "Yes" --> I["Reachable"]
```

### Reachability Analysis Methods

#### Point-Wise Target Checking

The most common method checks each program target. For each target, the tool solves IK, filters by joint limits, tests collisions, and reports the valid configurations. Results are typically color-coded per target (reachable, reachable with a configuration change, unreachable, collision).

A program can fail even when every individual target is reachable, because consecutive targets may require different configurations. A linear move between two targets that lie in different IK branches cannot be executed without passing through a singularity or exceeding limits. Path-level checks must therefore follow target-level checks.

#### Reachability Maps

A reachability map samples the workspace on a 3D grid and, at each voxel, samples a set of orientations (for example, approach directions on a sphere, plus rotation about the approach axis). For each sample, IK is solved with the actual tool. The **reachability index** of a voxel is the fraction of sampled orientations that are attainable:

$$R(\mathbf{x}) = \frac{N_{reachable}(\mathbf{x})}{N_{sampled}(\mathbf{x})}$$

Reachability maps are used to:

- Visualize where the robot with this tool is dexterous versus marginal.
- Choose the robot base position and fixture placement.
- Compare robot models or tool designs before purchase.
- Seed grasp planners and bin-picking systems with feasible regions.

[Inference: grid resolution and orientation sample count trade accuracy against compute time; 2 to 5 cm voxels with a few hundred orientations per voxel are common starting points for a 6-axis arm.]

#### Manipulability and Singularity Measures

Yoshikawa's manipulability measure, from the Jacobian $J(q)$:

$$w(q) = \sqrt{\det\left(J(q)\,J(q)^{T}\right)}$$

For a square non-redundant Jacobian this equals $|\det J(q)|$. It goes to zero at singularities. A related measure is the condition number:

$$\kappa(J) = \frac{\sigma_{max}}{\sigma_{min}}$$

where $\sigma$ are the singular values of $J$. A large $\kappa$ indicates strongly direction-dependent behavior and impending singularity. Because the Jacobian mixes linear and angular units, results depend on how the rows are scaled. Many tools therefore report joint-space proximity to known singularities (for example, wrist axis 5 near 0°) as a more interpretable alternative.

For a typical six-axis articulated arm with a spherical wrist, the main singularity classes are:

| Singularity | Condition (typical 6-axis arm) | Effect |
| --- | --- | --- |
| Wrist | Axes 4 and 6 become collinear (axis 5 near 0° or 180°) | Axes 4 and 6 speeds spike, orientation control lost |
| Elbow | Arm fully extended or folded | Loss of radial motion in the arm plane |
| Shoulder (overhead) | Wrist center on the axis of joint 1 | Axis 1 speed spikes for small Cartesian motion |

Exact axis numbering and singularity definitions vary with robot geometry and vendor.

#### Redundancy Resolution for Free-Rotation Tools

Many processes constrain only five degrees of freedom. A welding torch, spindle, or nozzle is symmetric about its axis, so the rotation $\psi$ about the tool axis is free. The analysis can sample $\psi$ over a range and select values that satisfy constraints:

$$\psi^{*} = \arg\max_{\psi \in [\psi_{min},\,\psi_{max}]} \; \min_{k}\; m_k(\psi)$$

where $m_k$ are margin metrics along the path (distance to joint limits, manipulability, clearance to obstacles). This max-min formulation selects the rotation with the best worst-case margin. Practical implementations sample $\psi$ in steps (for example, 5° to 15°) and filter the resulting configurations for continuity along the path.

#### Base Placement Optimization

Base placement search varies robot base position (and sometimes orientation, or the mounting height) to maximize a score. A simple formulation:

$$\max_{\mathbf{p}_{base}} \; \sum_{i=1}^{N} s_i(\mathbf{p}_{base}), \qquad s_i = \begin{cases} w_i\,\hat{m}_i & \text{if target } i \text{ reachable and collision-free} \\ 0 & \text{otherwise} \end{cases}$$

Here $\hat{m}_i$ is a normalized margin (for example normalized manipulability) and $w_i$ a task weight. Often a hard constraint is added so every target must be reachable, with margin maximized among feasible placements.

### Path-Level Checks

Once all targets pass, motion between them is analyzed:

| Check | What it Detects |
| --- | --- |
| Joint limit proximity | Segments near axis end stops |
| Joint speed and acceleration | Segments where an axis would exceed its rated speed (often near singularities) |
| Configuration change | A move requiring a different IK branch, which linear motion cannot do |
| Swept collision | Tool, held part, and robot sweeping through obstacles between sampled configurations |
| Wrist turns | Excessive axis 4 or 6 rotation causing cable or hose twist, or hitting software limits |
| Cable and hose strain | Utility lines over-twisted at wrist rotation extremes |

Linear (Cartesian) and joint-interpolated motions behave differently. Joint-interpolated moves (MoveJ-style) avoid Cartesian singularity issues but give curved tool paths, while linear moves (MoveL-style) keep the tool path straight and can hit singularities mid-segment even when endpoints are fine.

### Cycle Time Fundamentals

The total cycle time of a station is:

$$t_{cycle} = \sum_{k} t_{motion,k} + \sum_{j} t_{tool,j} + \sum_{m} t_{wait,m}$$

#### Motion Time

For a single-axis move with trapezoidal velocity profile (acceleration $a$, maximum velocity $v_{max}$, distance $d$):

If the move reaches full speed ($d \ge v_{max}^2/a$):

$$t = \frac{d}{v_{max}} + \frac{v_{max}}{a}$$

If it does not reach full speed (triangular profile, $d < v_{max}^2/a$):

$$t = 2\sqrt{\frac{d}{a}}$$

For a multi-axis joint move, the axis with the longest individual time typically dictates the move duration, since controllers synchronize axes to arrive together. For Cartesian moves, TCP speed limits, orientation speed limits, and the slowest joint along the path all matter.

#### Blending and Zones

Passing through intermediate points without stopping (corner rounding, zones, blend radius) removes deceleration and acceleration phases. Savings per waypoint can be a large fraction of a short move's time. Blending trades path accuracy at corners for speed, so it is applied to approach, retract, and transit points rather than process-critical points.

#### Tool Time

Tool time is any time the robot waits on or is delayed by the tool:

| Contribution | Notes |
| --- | --- |
| Gripper close/open | Finger travel time plus settling, from datasheet or measurement |
| Vacuum build-up and release | Depends on ejector or pump, hose volume, and surface leakage |
| Tool changer cycle | Approach, unlock, retract, approach, lock, verification |
| Process dwell | Dispensing delay, weld arc start, curing, spindle spin-up |
| Sensor confirmation | Part-present or vacuum-OK debounce |
| Force or compliance settling | Contact-based tasks |

For an idealized vacuum source with effective pumping speed $S$ evacuating volume $V$ from $p_0$ to $p$, evacuation time is approximately:

$$t \approx \frac{V}{S}\ln\frac{p_0}{p}$$

[Inference: real systems with hoses, ejectors, and leaky parts deviate substantially; prefer measured or datasheet values.]

#### Wait Time

Wait time arises from handshakes with PLCs, conveyors, upstream and downstream stations, and other robots. In simulation it appears as idle intervals between robot activity. Reducing it usually requires logic and layout changes rather than faster robot motion.

### Payload Effect on Motion

Heavier payloads reduce the achievable acceleration and, in many controllers, the permitted TCP speed. The effect depends on robot model, controller, and configured load data. Common mechanisms:

- Controllers scale acceleration limits based on configured payload mass and inertia.
- Payload COG distance from the flange increases torque demand on wrist axes.
- Some robots have a payload-versus-reach diagram where capacity falls with COG distance.

Composite payload for tool plus held part:

$$m_{total} = m_{tool} + m_{part}, \qquad \mathbf{c}_{total} = \frac{m_{tool}\mathbf{c}_{tool} + m_{part}\mathbf{c}_{part}}{m_{total}}$$

Cycle time models should switch from tool-only load data to tool-plus-part load data at the grasp event, and back at release. Running an entire simulation with the empty-tool payload can under-estimate the loaded segments' duration.

### Analysis Workflow

```mermaid
flowchart TD
    A["Define task: targets, process constraints, takt time"] --> B["Build tool model: TCP, geometry, mass, timing"]
    B --> C["Build cell: robot, fixtures, parts, safety zones"]
    C --> D["Point-wise reachability per target"]
    D --> E{"All targets reachable?"}
    E -- "No" --> F["Change base position, tool pose, fixture, or tool design"]
    F --> D
    E -- "Yes" --> G["Path-level checks: singularity, limits, configuration"]
    G --> H["Swept collision check with tool and held part"]
    H --> I["Add tool timing, payload switching, I/O logic"]
    I --> J["Simulate cycle with virtual controller"]
    J --> K{"t_cycle meets takt?"}
    K -- "No" --> L["Optimize: blending, paths, layout, tool, parallel actions"]
    L --> G
    K -- "Yes" --> M["Margin and sensitivity analysis"]
    M --> N["Release to commissioning and compare with real data"]
```

### Reachability Analysis Example: Python (Planar Two-Link Arm With Tool)

The following self-contained code builds a reachability map for a planar 2-link arm with a tool of length $L_t$ attached along the second link, and compares tool lengths. It computes, for each grid cell, the fraction of sampled TCP approach angles that are reachable. Link lengths and limits are illustrative.

**Example**

```python
import numpy as np


def ik_planar_2link_with_tool(x, y, phi, l1, l2, lt, q1_lim, q2_lim):
    """
    Planar arm: link1 (l1), link2 (l2), tool (lt) rigidly along link2 axis.
    Target is the TCP position (x, y) with tool direction angle phi (rad).
    Returns a list of valid (q1, q2) solutions within joint limits.
    The tool is collinear with link2, so phi = q1 + q2 and the wrist point
    (end of link2) is the TCP pulled back by lt along phi.
    """
    wx = x - lt * np.cos(phi)
    wy = y - lt * np.sin(phi)
    r2 = wx * wx + wy * wy
    c2 = (r2 - l1 * l1 - l2 * l2) / (2.0 * l1 * l2)
    if abs(c2) > 1.0:
        return []
    sols = []
    for sign in (+1.0, -1.0):
        q2 = sign * np.arccos(c2)
        q1 = np.arctan2(wy, wx) - np.arctan2(l2 * np.sin(q2), l1 + l2 * np.cos(q2))
        # Collinear tool constraint: phi must equal q1 + q2
        dphi = (q1 + q2 - phi + np.pi) % (2 * np.pi) - np.pi
        if abs(dphi) > 1e-6:
            continue
        if q1_lim[0] <= q1 <= q1_lim[1] and q2_lim[0] <= q2 <= q2_lim[1]:
            sols.append((q1, q2))
    return sols


def reachability_map(l1, l2, lt, q1_lim, q2_lim, extent=1.6, step=0.05, n_phi=36):
    xs = np.arange(-extent, extent + step, step)
    ys = np.arange(-extent, extent + step, step)
    phis = np.linspace(-np.pi, np.pi, n_phi, endpoint=False)
    grid = np.zeros((len(ys), len(xs)))
    for iy, y in enumerate(ys):
        for ix, x in enumerate(xs):
            count = 0
            for phi in phis:
                if ik_planar_2link_with_tool(x, y, phi, l1, l2, lt, q1_lim, q2_lim):
                    count += 1
            grid[iy, ix] = count / n_phi
    return xs, ys, grid


if __name__ == "__main__":
    l1, l2 = 0.60, 0.50
    q1_lim = (np.radians(-170), np.radians(170))
    q2_lim = (np.radians(-140), np.radians(140))

    for lt in (0.0, 0.30):
        xs, ys, g = reachability_map(l1, l2, lt, q1_lim, q2_lim)
        dexterous = np.count_nonzero(g >= 0.9)
        reachable = np.count_nonzero(g > 0.0)
        cell_area = (xs[1] - xs[0]) * (ys[1] - ys[0])
        print(f"tool = {lt:.2f} m | reachable area = {reachable * cell_area:.2f} m^2 | "
              f"area with R>=0.9 = {dexterous * cell_area:.2f} m^2")
```

Because the tool is collinear with link 2 in this planar model, the orientation $\phi$ is tied to $q_1 + q_2$, which is a simplification: a real six-axis arm has a wrist that decouples tool orientation from wrist position. The code illustrates how tool length changes the wrist-point target ($\mathbf{w} = \mathbf{p} - L_t\,\hat{\mathbf{d}}$) and therefore the reachable set. The exact printed areas depend on grid resolution and limits, so values are not reproduced here.

### Cycle Time Example: Python (Trapezoidal Motion and Tool Time)

The following computes a pick-and-place cycle estimate from segment distances, using a trapezoidal profile on the limiting axis plus tool and wait times, with a payload-dependent acceleration derating.

**Example**

```python
import math


def move_time(distance, v_max, accel):
    """Trapezoidal / triangular profile time for one move (stop to stop)."""
    d_ramp = v_max * v_max / accel
    if distance >= d_ramp:
        return distance / v_max + v_max / accel
    return 2.0 * math.sqrt(distance / accel)


def derated_accel(a_nominal, m_payload, m_rated, floor=0.4):
    """
    Illustrative linear derating of acceleration with payload.
    Real controllers use model-specific payload/inertia tables.
    """
    scale = max(floor, 1.0 - 0.5 * (m_payload / m_rated))
    return a_nominal * scale


def cycle_time(segments, tool_events, waits):
    t_motion = sum(
        move_time(s["dist"], s["v"], derated_accel(s["a"], s["payload"], s["m_rated"]))
        for s in segments
    )
    t_tool = sum(tool_events.values())
    t_wait = sum(waits.values())
    return t_motion, t_tool, t_wait


if __name__ == "__main__":
    m_rated = 10.0  # kg, robot rated payload (illustrative)
    segments = [
        {"name": "home_to_above_pick", "dist": 0.90, "v": 1.5, "a": 4.0, "payload": 1.5, "m_rated": m_rated},
        {"name": "descend_pick",       "dist": 0.15, "v": 0.5, "a": 3.0, "payload": 1.5, "m_rated": m_rated},
        {"name": "lift",               "dist": 0.15, "v": 0.5, "a": 3.0, "payload": 2.3, "m_rated": m_rated},
        {"name": "transfer",           "dist": 1.10, "v": 1.5, "a": 4.0, "payload": 2.3, "m_rated": m_rated},
        {"name": "descend_place",      "dist": 0.15, "v": 0.5, "a": 3.0, "payload": 2.3, "m_rated": m_rated},
        {"name": "retract",            "dist": 0.15, "v": 0.5, "a": 3.0, "payload": 1.5, "m_rated": m_rated},
        {"name": "return_home",        "dist": 1.30, "v": 1.5, "a": 4.0, "payload": 1.5, "m_rated": m_rated},
    ]
    tool_events = {"grip_close": 0.25, "release_open": 0.20}
    waits = {"plc_handshake": 0.15}

    t_m, t_t, t_w = cycle_time(segments, tool_events, waits)
    total = t_m + t_t + t_w
    print(f"motion = {t_m:.2f} s | tool = {t_t:.2f} s | wait = {t_w:.2f} s")
    print(f"cycle = {total:.2f} s | rate = {60.0 / total:.1f} cycles/min")
```

This is a first-order estimate: it treats every segment as a stop-to-stop move, ignores blending, and uses an invented derating law. A vendor virtual controller models blending, zone behavior, and payload-dependent limits much more faithfully, so use this kind of calculation for sanity checks and bottleneck reasoning rather than as a replacement.

### Typical Cycle Time Breakdown

The following illustrative table shows the kind of breakdown simulation reports produce for a pick-and-place station. The numbers are examples only.

| Phase | Time (s) | Share |
| --- | --- | --- |
| Motion: approach and transfer | 1.40 | 56% |
| Motion: precision descents and lifts | 0.50 | 20% |
| Tool: grip close and release | 0.45 | 18% |
| Wait: PLC handshake | 0.15 | 6% |
| **Total** | **2.50** | **100%** |

For this example, $t_{cycle} = 2.50$ s corresponds to $60/2.50 = 24$ cycles per minute. Notice that tool time and handshakes together contribute almost a quarter of the cycle, so the robot's maximum speed is not the only lever. Optimization options appear in the next section.

### Cycle Time Optimization Levers

| Lever | Mechanism | Trade-off |
| --- | --- | --- |
| Blending and zones | Remove stops at transit waypoints | Reduced path accuracy at corners |
| Shorter paths and lower approach heights | Reduce distance | Tighter clearances, collision risk |
| Optimized base and fixture placement | Reduce joint travel and wrist reorientation | May require layout changes |
| Free-rotation exploitation | Choose tool-axis rotation that minimizes wrist motion | Needs correct process symmetry |
| Pre-opening gripper during transit | Overlap tool motion with arm motion | Needs safe grasp envelope |
| Anticipating pick (overlap approach with conveyor arrival) | Reduce waiting | Needs reliable sensing |
| Faster tooling | Higher-speed gripper, larger ejector | Cost, mass, force |
| Lighter tooling | Raises permitted acceleration | Stiffness and strength limits |
| Multi-pick or multi-gripper tools | More parts per cycle | Larger footprint, collision, mass |
| Dual-tool or tool-staging strategies | Avoid tool change on critical path | Cost, cell complexity |
| Parallel actions (I/O during motion) | Overlap tool actions with moves | Interlock complexity |
| Reduce handshake latency | Faster PLC logic, direct I/O | Safety and integration effort |
| Increase speed and acceleration limits | Shorter motion | Wear, vibration, process quality, safety limits |

Higher speeds also change safety implications (stopping distance, collaborative operation limits), so any speed increase must be reviewed against the safeguarding design.

### Tool Time and Cycle Time Interaction: Multi-Pick and Multi-Tool Strategies

Using a gripper that handles $n$ parts per cycle changes the cycle structure. If the transfer motion dominates, handling multiple parts per cycle can improve per-part throughput:

$$t_{part} = \frac{t_{cycle}(n)}{n}$$

Where $t_{cycle}(n)$ grows with $n$ because of extra pick actions and additional grasp-envelope constraints, but less than linearly. The benefit is largest when travel (between pick and place) is long relative to per-part grasp time. Heavier multi-part payloads, larger tool footprints (limiting reach and increasing collision risk), and tighter placement tolerances are the costs. Reachability analysis must be repeated for every pick position of the multi-pick tool, with its wider geometry.

For tool changers, the change time $t_{change}$ should be amortized over batch size $N_b$:

$$t_{effective} = t_{process} + \frac{t_{change}}{N_b}$$

This shows why changeover-heavy processes favor batching or dual-tool designs.

### Tool-Specific Reachability Considerations

| Tool Type | Reachability Concern | Analysis Technique |
| --- | --- | --- |
| Parallel gripper | Finger width and stroke limiting grasp approach, collision with neighbors in bins or pallets | Collision analysis on open-finger envelope; grasp-frame sampling |
| Vacuum cup array | Large footprint, cup contact normal required within a tilt tolerance | Constrain approach angle tolerance; free rotation about cup axis |
| Arc welding torch | Torch angle ranges (work angle, travel angle), cable collisions, access to joints in fixtures | Constrain angles to process window; sample rotation about torch axis |
| Spot welding gun | Large gun body, electrode opening clearance, two-sided access | Include open-gun envelope; check both electrodes' approach |
| Spindle or deburring tool | Rotation about tool axis free, cutter swept volume | Sample free rotation; include swept cutter volume |
| Dispensing nozzle | Nozzle orientation relative to bead path, hose routing | Constrain nozzle angle; model hose clearance |
| Painting applicator | Standoff distance, spray angle limits, booth walls | Maintain standoff along normal; check booth collision |
| Camera or sensor head | Viewing standoff, field of view, occlusion by fixtures | Viewpoint sampling with visibility checks |
| Long reach tool (extensions) | Reduced near-base reachability, large moment loads | Reachability map with the extended tool; check payload-moment limits |
| Compliant or floating tool | Additional passive motion range | Model compliance range as tolerance, verify no hard stop contact |

### Tools and Software for the Analysis

Offline programming and simulation platforms generally provide reachability checking, singularity and joint-limit visualization, collision detection, and cycle time reports. Capabilities and names vary by product and version.

| Tool Category | Examples | Typical Strengths |
| --- | --- | --- |
| Vendor-specific OLP | ABB RobotStudio, KUKA.Sim, FANUC ROBOGUIDE, Yaskawa MotoSim, Universal Robots simulators | Virtual controller with real motion planner, accurate cycle times |
| Multi-vendor OLP | RoboDK, Siemens Process Simulate, Visual Components, DELMIA, Octopuz | Multiple robot brands, process modules, post-processors |
| Physics and AI simulation | NVIDIA Isaac Sim, Gazebo, MuJoCo, CoppeliaSim, Webots | Dynamics, sensor simulation, learning-based workflows |
| Motion planning libraries | MoveIt (ROS), OMPL, Pinocchio, Drake | Planning, IK, reachability and collision APIs |
| Geometry and analysis libraries | FCL, Bullet, Coal, trimesh | Collision and distance queries |

[Unverified: features, module names, and availability differ among product versions and licensing tiers; confirm against current vendor documentation.]

### Example: Reachability Check with MoveIt (Python, ROS 2)

The following sketch shows how to test IK feasibility for a tool frame target using MoveIt's Python interface (`moveit_py`). The planning group, link name, and frames are assumptions for a robot whose URDF defines a `tcp` link as the end of the tool.

**Example**

```python
import rclpy
from geometry_msgs.msg import PoseStamped
from moveit.planning import MoveItPy


def check_reachable(robot, group_name, tcp_link, pose_stamped):
    """Return True if a collision-free IK/plan to the pose exists."""
    arm = robot.get_planning_component(group_name)
    arm.set_start_state_to_current_state()
    arm.set_goal_state(pose_stamped_msg=pose_stamped, pose_link=tcp_link)
    result = arm.plan()
    return bool(result)


def main():
    rclpy.init()
    robot = MoveItPy(node_name="reachability_check")

    targets = []
    for i in range(5):
        p = PoseStamped()
        p.header.frame_id = "base_link"
        p.pose.position.x = 0.55 + 0.05 * i
        p.pose.position.y = 0.10
        p.pose.position.z = 0.30
        p.pose.orientation.w = 1.0   # orientation convention depends on tool frame definition
        targets.append(p)

    for i, p in enumerate(targets):
        ok = check_reachable(robot, "manipulator", "tcp", p)
        print(f"target {i}: {'reachable' if ok else 'unreachable'}")

    rclpy.shutdown()


if __name__ == "__main__":
    main()
```

Planning success depends on planner choice, planning time limits, and the collision model (tool and held part must be present in the planning scene). A failed plan does not strictly prove a pose is unreachable, since sampling-based planners are probabilistically complete rather than exhaustive. For a stricter feasibility test, call the IK solver directly and then check collisions separately. Interface names differ between ROS 2 distributions and MoveIt versions [Unverified: confirm against the installed MoveIt release].

### Example: Scripted Reachability and Cycle Report (RoboDK Pattern)

**Example**

```python
from robodk import robolink

RDK = robolink.Robolink()
robot = RDK.Item("", robolink.ITEM_TYPE_ROBOT)
tool = RDK.Item("VacuumTool", robolink.ITEM_TYPE_TOOL)
robot.setPoseTool(tool)
RDK.setCollisionActive(robolink.COLLISION_ON)

report = []
for tgt in RDK.ItemList(robolink.ITEM_TYPE_TARGET):
    pose = tgt.Pose()
    try:
        joints_list = robot.SolveIK_All(pose)
    except Exception:
        joints_list = []
    # Filter by collision state for each configuration
    valid = []
    for j in joints_list:
        if not robot.JointsCollisionFree(j) if hasattr(robot, "JointsCollisionFree") else False:
            continue
        valid.append(j)
    report.append((tgt.Name(), len(joints_list), len(valid)))

for name, n_ik, n_valid in report:
    print(f"{name}: {n_ik} IK solutions, {n_valid} collision-free")

prog = RDK.Item("PickPlace", robolink.ITEM_TYPE_PROGRAM)
status = prog.Update(check_collisions=robolink.COLLISION_ON)
print("Program update result:", status)   # valid flag, time, distance, ratio, message
```

Function names such as `SolveIK_All` and the availability of per-configuration collision checks depend on the API version [Unverified]. Treat this sketch as a pattern and consult the installed API documentation. If a per-configuration collision function is not available, run collision checks by moving the robot to each candidate joint set and querying the collision state.

### Sensitivity and Margin Analysis

A single passing simulation does not prove robustness. Sensitivity studies perturb inputs and re-run the analysis:

| Perturbation | Typical Range (illustrative) | What it Reveals |
| --- | --- | --- |
| TCP offset (x, y, z) | ±1 to ±3 mm | Tolerance of reachability and clearance to tool calibration |
| TCP orientation | ±0.5° to ±1° | Lever-arm effect on long tools |
| Work object frame | ±1 to ±5 mm, ±0.5° | Sensitivity to fixture placement error |
| Part pose | ±process tolerance | Grasp and placement robustness |
| Payload mass | +10% to +20% | Cycle time and torque margin |
| Actuation delays | ±20% | Cycle time sensitivity to tool timing |
| Speed override | 100%, 80%, 60% | Throughput versus margin |

A Monte Carlo variant samples these inputs from distributions and reports the probability that all targets stay reachable and collision-free, and the distribution of cycle time. A common acceptance criterion is a specified percentile of cycle time (for example the 95th) below the takt time, though the choice of percentile is a project decision.

```mermaid
flowchart LR
    A["Nominal model"] --> B["Sample perturbations: TCP, frames, part pose, timing"]
    B --> C["Run reachability + collision check"]
    C --> D["Run cycle time simulation"]
    D --> E["Collect pass/fail and t_cycle"]
    E --> F{"Enough samples?"}
    F -- "No" --> B
    F -- "Yes" --> G["Report success rate and cycle time percentiles"]
```

### Interpreting Results and Common Failure Modes

| Symptom in Simulation | Likely Cause | Remedy |
| --- | --- | --- |
| Target unreachable only with the tool attached | Tool length or offset pushes required flange pose out of workspace | Move base, shift fixture, shorten tool, or change tool orientation |
| Target reachable but flagged for singularity | Tool axis aligned with wrist singularity | Change tool mounting angle or use free-rotation to avoid |
| Configuration change required between targets | Targets lie in different IK branches | Add intermediate joint move, reposition targets, or change base |
| Collision only with held part | Held part geometry omitted in collision check | Attach part to tool in the simulation and re-check |
| Simulated cycle shorter than real | Missing tool delays, payload derating, or generic (non-vendor) motion planner | Add actuation timing, load data, and use the virtual controller |
| Joint speed alarm in path | Motion passing near a singularity | Replan orientation or use joint-interpolated motion in that segment |
| Wrist over-rotation | Cumulative axis 4/6 turns exceed limit | Insert unwinding move or alter orientation strategy |
| Reachability passes, real robot faults | TCP or work object error, controller version mismatch | Calibrate TCP and frames, match controller software version |

### Validation Against the Real System

Simulated reachability and cycle time should be checked against reality:

1. Verify the tool model on the real tool: TCP location, mass, and COG.
2. Calibrate the work object frames with touch probes or vision.
3. Run the program at reduced speed to confirm configurations and clearances match the simulation.
4. Measure real cycle time per segment (controller logs, PLC timestamps, or a stopwatch on I/O signals) and compare to the simulated breakdown.
5. Update tool timing, payload data, and zone settings in the model with measured values.
6. Record touch-up corrections and feed them back into the model.

Typical sources of mismatch include controller version differences, the way real controllers handle blending near limits, I/O scan delays, and mechanical effects such as vibration settling that a kinematic simulation does not capture.

### Metrics and Reporting

| Metric | Definition | Use |
| --- | --- | --- |
| Reachability ratio | Reachable targets divided by total targets | Basic feasibility |
| Minimum clearance | Smallest tool/part to obstacle distance over the path | Collision margin |
| Minimum joint margin | Smallest distance to a joint limit | Robustness to calibration error |
| Minimum manipulability | Smallest $w(q)$ along the path | Singularity proximity |
| Peak joint speed ratio | Max axis speed divided by its rated limit | Speed feasibility |
| Cycle time | Total $t_{cycle}$ | Throughput |
| Utilization | Robot busy time divided by cycle time | Bottleneck identification |
| Throughput | $60/t_{cycle}$ cycles per minute | Capacity |
| Takt margin | $(t_{takt} - t_{cycle})/t_{takt}$ | Buffer against variation |

Utilization, with $t_{busy}$ the time the robot is actively moving or acting:

$$U = \frac{t_{busy}}{t_{cycle}}$$

A robot with low utilization but long cycle time is usually waiting on the process or on handshakes, so faster robot motion would not help.

### Best Practices

- Build the tool model first, with TCP, collision geometry, held-part behavior, mass, and timing. Run reachability only afterwards.
- Include cables, hoses, and sensor brackets in collision geometry, with a margin.
- Always evaluate the loaded condition (tool plus part) as well as the empty-tool condition.
- Check reachability at the final path resolution, with swept collision, not only at targets.
- Use the vendor virtual controller for final cycle time numbers, and match controller software versions.
- Quote cycle time with its assumptions: speed override, payload data, blending, handshake model.
- Run sensitivity analysis on TCP and frame errors before signing off a layout.
- Keep analysis scripts and tool models under version control so results are reproducible.
- Treat simulated results as predictions to be confirmed, and plan commissioning time for calibration and touch-up.

### Standards and References

- ISO 9787: robot coordinate systems and motion nomenclature.
- ISO 9283: performance criteria and test methods (accuracy, repeatability, path performance).
- ISO 9409-1: mechanical interface (flange) for end-effectors.
- ISO 10218-1 and ISO 10218-2: safety of industrial robots and robot systems.
- ISO/TS 15066: collaborative robot safety.
- Vendor documentation for motion planning, zone data, payload (load) data, and virtual controllers.

**Conclusion**

Reachability and cycle time analysis turn a candidate cell layout into quantitative evidence. Reachability should be assessed at the pose, path, and collision level with the real tool model, including its free-rotation freedom and held part. Cycle time should be decomposed into motion, tool, and wait components, with payload switching and actuation delays included, and checked against takt time with margin. Sensitivity analysis and validation against measured data keep the results honest. The tool is central to both: its geometry, mass, and timing decide which layouts work and how fast they run.

**Related Topics**

- Robot base placement and workcell layout optimization
- Singularity avoidance strategies and redundancy resolution
- Collision geometry generation and swept-volume checking
- TCP calibration and work object calibration methods
- Payload identification and load data configuration
- Virtual controllers and Realistic Robot Simulation (RRS)
- Motion planning libraries (MoveIt, OMPL, Drake)
- Multi-robot coordination and cycle time balancing
- Monte Carlo and tolerance analysis for robotic cells
- Digital twin synchronization of cycle time and tool state
- Gripper and vacuum tool timing characterization