## Offline Programming and Cell Simulation with Tooling Models


### Overview

Offline programming (OLP) is the creation, simulation, and validation of robot programs in a virtual environment, without occupying the physical robot. Cell simulation is the virtual reproduction of the whole workcell: robot, end-effector, fixtures, conveyors, parts, safety zones, and controller logic. A **tooling model** is the digital representation of an end-effector (gripper, welding torch, vacuum tool, spindle, dispenser, tool changer, and so on). It carries everything the simulator needs to predict real behavior: geometry, reference frames, mass properties, kinematics, signals, and process parameters.

The tool is the part of the robot that touches the process. An error in its model is an error in every program generated from it, so tooling model fidelity largely determines whether an offline program runs on the first try.

**Key Points**

- OLP moves programming effort from the shop floor to the desktop, reducing downtime of production robots.
- A tooling model is more than a 3D shape. The Tool Center Point (TCP), payload data, collision geometry, and actuation behavior are all required for a trustworthy simulation.
- Simulation validates reachability, collisions, singularities, cycle time, and logic. It does not replace calibration, risk assessment, or a cautious first run on real hardware.
- The remaining sim-to-real gap is dominated by TCP error, work-object (fixture) frame error, and robot kinematic inaccuracy.
- Tooling models should be defined once, versioned, and reused across cells, programs, and digital twins.

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| Flange (mechanical interface) | The robot's end mounting surface. Its geometry is standardized for end-effectors in ISO 9409-1. |
| TCP (Tool Center Point) | The point (and orientation) on the tool that is commanded to reach Cartesian targets. |
| Tool frame | Coordinate frame attached at the TCP, expressed relative to the flange. |
| Work object / user frame / base frame | Coordinate frame attached to a fixture or part, to which targets are referenced. |
| Payload / load data | Mass, center of gravity (COG), and inertia of the tool plus the held part, used by the controller for dynamics. |
| Collision geometry | Simplified geometry used for fast interference checks, distinct from visual geometry. |
| Virtual controller | Vendor controller software running on a PC, executing real robot code with real motion planning. |
| Post-processor | Translator from neutral simulation program to a vendor robot language. |
| Smart component / behavior | Scripted or logic-driven model behavior: gripper open/close, signal I/O, attach/detach of parts. |
| Reachability | Whether the robot can attain a target pose with the tool, within joint limits and without collision. |

### End-to-End OLP Workflow

```mermaid
flowchart TD
    A["Vendor CAD of tool (STEP, JT)"] --> B["Defeature and build collision geometry"]
    B --> C["Define frames: flange, mount, TCP"]
    C --> D["Add mass properties and kinematics"]
    D --> E["Add behavior: signals, attach, detach"]
    E --> F["Assemble cell: robot, tool, fixtures, parts"]
    F --> G["Generate targets and paths from CAD"]
    G --> H["Check reachability, singularities, joint limits"]
    H --> I["Check collisions and clearances"]
    I --> J["Estimate cycle time"]
    J --> K{"All checks pass?"}
    K -- "No" --> L["Adjust placement, tool pose, paths"]
    L --> G
    K -- "Yes" --> M["Post-process to robot language"]
    M --> N["Verify on virtual controller"]
    N --> O["Download, calibrate, touch up, commission"]
```

### Anatomy of a Tooling Model

#### Reference Frame Chain

The pose of the TCP in the robot base frame is computed by chaining transformations: the forward kinematics of the robot, the (fixed) tool mounting transform, and the TCP offset.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="Arial, sans-serif" font-size="13">
<title>Tool Frame Chain (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Tool Frame Chain (svg_diagram)</text>
<rect x="20" y="70" width="140" height="60" rx="6" fill="#e8f0fe" stroke="#333333" />
<text x="90" y="95" text-anchor="middle" fill="#111111">Base frame</text>
<text x="90" y="113" text-anchor="middle" fill="#111111">{B}</text>
<rect x="215" y="70" width="140" height="60" rx="6" fill="#e6f4ea" stroke="#333333" />
<text x="285" y="95" text-anchor="middle" fill="#111111">Flange frame</text>
<text x="285" y="113" text-anchor="middle" fill="#111111">{F}</text>
<rect x="410" y="70" width="140" height="60" rx="6" fill="#fef7e0" stroke="#333333" />
<text x="480" y="95" text-anchor="middle" fill="#111111">Tool mount frame</text>
<text x="480" y="113" text-anchor="middle" fill="#111111">{M}</text>
<rect x="605" y="70" width="140" height="60" rx="6" fill="#fce8e6" stroke="#333333" />
<text x="675" y="95" text-anchor="middle" fill="#111111">TCP frame</text>
<text x="675" y="113" text-anchor="middle" fill="#111111">{T}</text>
<line x1="160" y1="100" x2="213" y2="100" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="355" y1="100" x2="408" y2="100" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="550" y1="100" x2="603" y2="100" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="187" y="160" text-anchor="middle" fill="#222222">Forward kinematics</text>
<text x="187" y="178" text-anchor="middle" fill="#222222">depends on joints q</text>
<text x="382" y="160" text-anchor="middle" fill="#222222">Fixed mounting</text>
<text x="382" y="178" text-anchor="middle" fill="#222222">transform (adapter)</text>
<text x="577" y="160" text-anchor="middle" fill="#222222">Fixed TCP offset</text>
<text x="577" y="178" text-anchor="middle" fill="#222222">(tool geometry)</text>
<text x="380" y="240" text-anchor="middle" fill="#222222">Commanded targets are poses of {T} expressed in a work object frame {W}</text>
<text x="380" y="262" text-anchor="middle" fill="#222222">Changing only the tool model shifts every Cartesian target the robot reaches</text>
</svg>

In equation form:

$$T_{B}^{T}(q) = T_{B}^{F}(q)\; T_{F}^{M}\; T_{M}^{T}$$

Programs usually reference targets in a work object frame $W$, so the robot actually solves:

$$T_{B}^{F}(q) = T_{B}^{W}\; T_{W}^{target}\; \left(T_{F}^{T}\right)^{-1}, \qquad T_{F}^{T} = T_{F}^{M}\,T_{M}^{T}$$

The inverse of the tool transform is what makes tool errors so costly: the joint solution is computed assuming a TCP that may not match the physical tool.

#### Geometry Layers

A tooling model normally carries separate geometry for different purposes:

| Layer | Purpose | Typical Characteristics |
| --- | --- | --- |
| Visual mesh | Display, documentation, operator review | Detailed, may include colors and textures |
| Collision mesh | Interference checking | Simplified, often convex hulls or primitive shapes (boxes, cylinders, capsules) |
| Clearance envelope | Safety margin checks, process volume | Inflated volume around the tool (for example torch gas cone or spray fan) |
| Process volume | Representing what the tool acts on | Weld wire stick-out, spindle cutter swept volume, dispensing bead path |

Keep collision geometry conservative: slightly larger than the true shape, so the simulation never reports clearance that does not exist. Exceeding a few thousand triangles per collision body can slow checking noticeably [Inference: the threshold depends on the collision engine and hardware]. Convex decomposition tools such as V-HACD or CoACD are commonly used to approximate concave tools with a set of convex pieces.

#### Mass Properties

Each rigid body of the tool needs mass, COG location, and an inertia tensor expressed about the COG. These feed:

- Controller payload data (load data) for motion planning and torque limits.
- Dynamic simulation (physics engines) and energy/torque estimation.
- Verification that the tool plus part stays within the robot's rated payload and permitted moment of inertia.

#### Kinematic Structure of Active Tools

Tools with moving elements are modeled as articulated mechanisms:

- **Parallel grippers:** two prismatic joints (often one driven, one a mimic joint).
- **Angular grippers:** revolute fingers.
- **Adaptive/underactuated hands:** coupled joints with limits.
- **Tool changers:** master side (on robot) and tool side (on tool), with a lock state.
- **Compliance devices:** passive prismatic or spherical joints with spring parameters.

#### Behavior and Signals

Behavior turns a static model into a simulated device:

- Digital outputs (grip, release, vacuum on, blow-off) and inputs (part present, finger position reached, vacuum OK).
- Timing: actuation delay, finger travel time, vacuum build-up time.
- Attach/detach logic: when the gripper closes on a part that is within a tolerance of the grip region, the part becomes a child of the tool in the scene graph, and the load data is updated.
- Fault injection: failed grasp, dropped part, vacuum loss (useful for exception-path testing).

```mermaid
stateDiagram-v2
    [*] --> Open
    Open --> Closing: DO grip = 1
    Closing --> Holding: part detected within grip region
    Closing --> GraspFault: finger limit reached, no part
    Holding --> Opening: DO grip = 0
    Opening --> Open: finger limit reached
    GraspFault --> Opening: recovery
```

#### Metadata

Record for each tool: manufacturer and part number, rated payload and stroke, grip force range, supply pressure or voltage, I/O map, ISO 9409-1 interface variant, and model revision. Metadata supports bills of materials, change control, and automated validation (for example, a check that the tool is rated for the part mass).

### Mathematical Foundations

#### Composite Payload

When a part is gripped, the controller needs the combined mass and COG:

$$m_{total} = \sum_i m_i, \qquad \mathbf{c}_{total} = \frac{\sum_i m_i \mathbf{c}_i}{\sum_i m_i}$$

All $\mathbf{c}_i$ must be expressed in the same frame. The inertia of each body about the composite COG follows the parallel axis theorem:

$$I_i' = I_{i,cm} + m_i\left(\lVert\mathbf{d}_i\rVert^2 E_3 - \mathbf{d}_i\mathbf{d}_i^{T}\right), \qquad \mathbf{d}_i = \mathbf{c}_i - \mathbf{c}_{total}$$

The composite inertia is $I_{total} = \sum_i I_i'$, assuming each $I_{i,cm}$ is already expressed with the same axis orientation.

#### Lever-Arm Sensitivity of Tool Errors

An angular error $\delta\theta$ (radians) in the tool mounting orientation displaces a TCP at distance $L$ from the flange by approximately:

$$\delta p \approx L\,\delta\theta$$

For a 0.150 m TCP offset and a 0.5° error ($\approx 0.00873$ rad), the displacement is about 1.3 mm. For a 0.400 m tool, the same angular error yields about 3.5 mm. Long tools therefore demand more careful orientation calibration.

#### TCP Pivot Calibration

If the TCP is touched to a fixed point from several different orientations, each flange pose $(R_i, \mathbf{t}_i)$ satisfies:

$$R_i\,\mathbf{p}_{tcp} + \mathbf{t}_i = \mathbf{p}_{pivot}$$

Stacking all poses gives a linear least-squares problem in the unknowns $\mathbf{p}_{tcp}$ and $\mathbf{p}_{pivot}$:

$$\begin{bmatrix} R_1 & -I \\ \vdots & \vdots \\ R_n & -I \end{bmatrix}\begin{bmatrix}\mathbf{p}_{tcp}\\ \mathbf{p}_{pivot}\end{bmatrix} = -\begin{bmatrix}\mathbf{t}_1\\ \vdots \\ \mathbf{t}_n\end{bmatrix}$$

This solves for the TCP position only. TCP orientation requires additional measurements, such as aligning the tool axis with a known direction.

#### Cycle Time

$$t_{cycle} = \sum_k t_{motion,k} + \sum_j t_{tool,j} + \sum_m t_{wait,m}$$

Here $t_{tool}$ includes gripper close/open time, vacuum build-up and release, tool change time, and process dwell (for example dispensing). For an ideal vacuum source with constant effective pumping speed $S$ evacuating a volume $V$ from pressure $p_0$ to $p$, evacuation time is approximately $t \approx \frac{V}{S}\ln\frac{p_0}{p}$ [Inference: real vacuum grippers with ejectors, hoses, and leaky surfaces deviate from this; prefer datasheet evacuation times].

### Building a Tooling Model

#### Step-by-Step Procedure

1. **Obtain source CAD.** Use manufacturer STEP files where available; verify units and orientation.
2. **Defeature.** Remove screws, fillets, internal cavities, and text that add triangles without affecting interference checks.
3. **Create collision geometry.** Use primitives or convex decomposition; inflate by a margin if the real tool has cabling, hoses, or tolerance stack-up.
4. **Define frames.** Place the mounting frame consistent with the ISO 9409-1 interface, then define the TCP and any auxiliary frames (approach point, grip surface, camera frame).
5. **Add mass properties.** Use datasheet or measured values. Weighing the physical tool and measuring COG (for example with a balance or pendulum method) is better than CAD-derived values when cables and fittings matter.
6. **Define kinematics.** Add joints with limits, mimic relations, and home positions.
7. **Define signals and behavior.** Map I/O, delays, and attach logic.
8. **Validate.** Compare the model to the physical tool: overall dimensions, TCP location, mass, and stroke.
9. **Version and publish.** Store in a library with a revision identifier and change log.

#### Level of Detail Strategy

| Use Case | Visual Detail | Collision Detail |
| --- | --- | --- |
| Layout and feasibility | Low | Bounding boxes |
| Path planning and collision checking | Medium | Convex decomposition, small margin |
| Close-proximity processes (weld in fixture, bin picking) | High near the process region | Accurate shape near the working end, simplified elsewhere |
| Real-time digital twin or VR | Low to medium | Simplified and fast |

### Example: Gripper Model in URDF and SRDF

The following URDF defines a parallel gripper with a TCP frame at 0.150 m from the flange and a mimic finger. Values are illustrative.

**Example**

```xml
<?xml version="1.0"?>
<robot name="parallel_gripper">

  <link name="tool0"/> <!-- robot flange frame -->

  <link name="gripper_base">
    <visual>
      <geometry><mesh filename="package://tooling/meshes/gripper_base_visual.dae"/></geometry>
    </visual>
    <collision>
      <geometry><mesh filename="package://tooling/meshes/gripper_base_collision.stl"/></geometry>
    </collision>
    <inertial>
      <origin xyz="0 0 0.06" rpy="0 0 0"/>
      <mass value="1.5"/>
      <inertia ixx="0.0026" ixy="0" ixz="0" iyy="0.0026" iyz="0" izz="0.0016"/>
    </inertial>
  </link>

  <joint name="tool0_to_gripper" type="fixed">
    <parent link="tool0"/>
    <child link="gripper_base"/>
    <origin xyz="0 0 0" rpy="0 0 0"/>
  </joint>

  <link name="tcp"/>
  <joint name="gripper_to_tcp" type="fixed">
    <parent link="gripper_base"/>
    <child link="tcp"/>
    <origin xyz="0 0 0.150" rpy="0 0 0"/>
  </joint>

  <link name="finger_left">
    <collision>
      <geometry><box size="0.01 0.02 0.05"/></geometry>
    </collision>
    <inertial>
      <mass value="0.05"/>
      <inertia ixx="1e-5" ixy="0" ixz="0" iyy="1e-5" iyz="0" izz="1e-5"/>
    </inertial>
  </link>
  <joint name="finger_left_joint" type="prismatic">
    <parent link="gripper_base"/>
    <child link="finger_left"/>
    <origin xyz="0 0.04 0.125" rpy="0 0 0"/>
    <axis xyz="0 -1 0"/>
    <limit lower="0" upper="0.04" effort="50" velocity="0.1"/>
  </joint>

  <link name="finger_right">
    <collision>
      <geometry><box size="0.01 0.02 0.05"/></geometry>
    </collision>
    <inertial>
      <mass value="0.05"/>
      <inertia ixx="1e-5" ixy="0" ixz="0" iyy="1e-5" iyz="0" izz="1e-5"/>
    </inertial>
  </link>
  <joint name="finger_right_joint" type="prismatic">
    <parent link="gripper_base"/>
    <child link="finger_right"/>
    <origin xyz="0 -0.04 0.125" rpy="0 0 0"/>
    <axis xyz="0 1 0"/>
    <limit lower="0" upper="0.04" effort="50" velocity="0.1"/>
    <mimic joint="finger_left_joint" multiplier="1" offset="0"/>
  </joint>

</robot>
```

Collision pairs that can never touch (adjacent links, or fingers against the base in their full range) are disabled in an SRDF to save computation and avoid false positives:

```xml
<disable_collisions link1="tool0" link2="gripper_base" reason="Adjacent"/>
<disable_collisions link1="gripper_base" link2="finger_left" reason="Adjacent"/>
<disable_collisions link1="gripper_base" link2="finger_right" reason="Adjacent"/>
<disable_collisions link1="finger_left" link2="finger_right" reason="Never"/>
```

Only disable pairs after verifying that interference is physically impossible across the whole joint range. Overly broad disabling hides real collisions.

### Vendor Tool and Load Data

Each robot language stores tool and payload data differently, and conventions differ. A tooling model must be exported in the target controller's convention. Verify frame orientation conventions (which axis points out of the tool, Euler angle order, units) in the controller manual, since they vary by vendor and version.

| Vendor / Controller | Tool Data | Load Data | Notes |
| --- | --- | --- | --- |
| ABB RAPID | `tooldata` (TCP frame, load) | `loaddata` for held part, `GripLoad` instruction | Positions in mm, mass in kg, quaternion orientation |
| KUKA KRL | `TOOL_DATA[n]` (X, Y, Z, A, B, C) | `LOAD_DATA[n]` | Euler angle convention; working direction by default along tool X [setup-dependent] |
| FANUC TP | Tool frame (UTOOL) | Payload schedule | Frames use W, P, R rotation convention |
| Universal Robots URScript | `set_tcp(pose)` | `set_payload(mass, cog)` | Pose uses axis-angle rotation vector; COG reference frame is version-dependent, so verify in the manual |

**Example**

ABB RAPID for the gripper above (TCP 150 mm from flange, gripper 1.5 kg) and a gripped part:



```
PERS tooldata tGripper := [TRUE, [[0, 0, 150], [1, 0, 0, 0]],
    [1.5, [0, 0, 60], [1, 0, 0, 0], 0.0026, 0.0026, 0.0016]];

! Part COG expressed in the tool frame (flange z = 140 mm -> tool z = -10 mm)
PERS loaddata ldPart := [0.8, [0, 0, -10], [1, 0, 0, 0], 0, 0, 0];

PROC PickPart()
    MoveL pPick, v200, fine, tGripper \WObj:=wobjFixture;
    SetDO doGrip, 1;
    WaitTime 0.25;
    GripLoad ldPart;
    MoveL pLift, v500, z10, tGripper \WObj:=wobjFixture;
ENDPROC
```

KUKA KRL equivalent selection:



```
$TOOL = TOOL_DATA[1]
$LOAD = LOAD_DATA[1]
$BASE = BASE_DATA[1]
```

Universal Robots:



```
set_tcp(p[0, 0, 0.150, 0, 0, 0])
set_payload(2.3, [0, 0, 0.0878])
```

### Modeling the Workcell

#### Cell Components

| Component | Modeling Considerations |
| --- | --- |
| Robot | Accurate kinematics, joint limits, speed and acceleration limits, payload curve |
| Tooling | Tool model plus tool stand and changer interface |
| Fixtures and tables | Collision geometry, locating features, clamp state |
| Parts | Geometry, mass, grasp frames, variants |
| Conveyors and feeders | Motion, part flow, tracking frames |
| External axes | Positioners, rails, gantries, with their own kinematics and limits |
| Safety zones | Fences, light curtains, speed and separation zones, restricted joint ranges |
| Sensors | Vision cameras, laser scanners, force/torque sensors, proximity switches |
| Peripheral logic | PLC signals, interlocks, handshakes |

#### Virtual Controllers and Realistic Simulation

Generic simulators approximate robot motion. Vendor virtual controllers run the same motion planner as the real controller, so cycle time, path shape, and singularity behavior are far closer to reality. Many simulators integrate vendor controller modules (often through the Realistic Robot Simulation, RCS, interface). Typical consequences:

- Cycle time estimates are closer to real values when the real motion planner is used, including payload-dependent acceleration scaling.
- Language-specific constructs (interrupts, zones, blending, I/O timing) can be tested.
- Behavior may differ between controller software versions, so match the simulated version to the deployed one.

#### Tool Changers and Multi-Tool Cells

For cells using automatic tool changers:

- Model the master plate on the flange and the tool plate on each tool, with a lock/unlock state.
- Model tool stands with collision geometry, tool-present sensors, and exact docking frames.
- Simulate the change sequence: approach, dock, unlock, retract, approach next tool, lock, verify.
- Update the active tool frame and payload at each change. A frequent real-world fault is running a program with the wrong active tool data.
- Include utility pass-through (air, electrical) as signals that must be active before the tool operates.

### Behavior Simulation

#### Attach and Detach

In simulation, a grasp is usually a scene-graph change rather than a physics event. When the grip signal fires and the part is within the grasp region, the part is re-parented to the tool at its current relative pose. On release, it is re-parented to its destination (fixture, conveyor, or world). Dynamic physics engines can instead compute contact forces and friction, which allows slip and drop testing but at higher modeling and tuning cost.

#### Signal Timing

Insert actuation delays from datasheets into behavior so that cycle times include them. Typical delay sources:

- Pneumatic valve response and finger travel time.
- Vacuum build-up and release (blow-off) time.
- Sensor debounce and PLC scan time.
- Tool changer lock/unlock time.

#### Exception Paths

A robust simulation exercises failures, not only the nominal path: missed pick (no part detected), vacuum below threshold, part dropped in transit, tool changer not locked, collision stop. Recovery routines can then be validated before the cell is built.

### Reachability, Singularity, and Collision Analysis

#### Reachability

Reachability analysis checks that each target pose, with the actual tool, is inside the robot's workspace and solvable within joint limits. Placement optimization often varies the robot base position (and tool mounting orientation) to maximize successful targets and manipulability margin.

Many processes leave one rotational degree of freedom free. For example, a welding torch or spindle is symmetric about its axis. In such cases the planner can choose the free rotation to avoid singularities, joint limits, and collisions. Modeling this redundancy correctly can turn infeasible programs into feasible ones.

#### Singularities and Joint Limits

Typical six-axis arms exhibit wrist, elbow, and shoulder singularities. Offline tools can report minimum distance to singularity or manipulability along the path and flag segments where axis speeds spike. Tool orientation choices strongly influence whether the wrist passes near its singular configuration.

#### Collision Checking

| Check Type | Description | Typical Use |
| --- | --- | --- |
| Static (discrete) | Check at sampled configurations | Fast feasibility screening |
| Swept (continuous) | Check along motion segments | Final validation, close clearances |
| Clearance (distance) | Report minimum distance, with threshold | Safety margin and tolerance verification |
| Self-collision | Tool with robot links, cables with arm | Wrist-heavy poses, long tools |
| Attached-object | Check held part with environment | Large or awkward parts |

Notes:

- Sampled checks can miss thin obstacles between samples. Reduce step size or use swept checking near tight clearances.
- When a part is held, the combined tool-plus-part geometry must be tested, not only the tool.
- Include cabling and hoses, which are often omitted from CAD but are common collision sources.

### Process-Specific Tooling Considerations

| Process | Key Tooling Model Features | Typical Simulation Outputs |
| --- | --- | --- |
| Pick and place | Grasp frames, finger stroke, vacuum cup layout, part mass | Reachability, cycle time, grasp envelope |
| Palletizing | Large gripper footprints, layer patterns, mixed tools | Collision with stacks, cycle rate, pattern validation |
| Arc welding | Torch geometry, wire stick-out, work and travel angle, cable routing | Torch accessibility, collision, weld sequence, cycle time |
| Spot welding | Gun with moving electrode (servo axis), tip dressing, force | Gun accessibility, gun opening clearance, tip position |
| Painting and coating | Applicator distance, spray fan, overlap, flow | Coverage and thickness estimates [model-dependent], path speed |
| Dispensing and sealing | Nozzle frame, bead width, start/stop delay | Bead path, speed consistency, corner behavior |
| Machining, deburring, polishing | Spindle or tool geometry, compliance, contact force | Tool path accessibility, chatter-prone poses [Inference], material removal estimates |
| Machine tending | Gripper fingers for specific parts, door and chuck interfaces | Collision with machine envelope, handshake logic |
| Assembly and screwdriving | Compliance device, part grasp, alignment tolerance | Insertion approach, tolerance sensitivity |
| Inspection and measurement | Camera/sensor frame, field of view, standoff | Viewpoint coverage, occlusion, accessibility |

### Python Utilities: Payload and TCP Calibration

The following self-contained code computes composite payload data and a pivot calibration of the TCP position.

**Example**

```python
import numpy as np


def parallel_axis(I_cm, m, d):
    """Shift an inertia tensor (about a body's own COG) to a new point offset by d."""
    d = np.asarray(d, dtype=float)
    return I_cm + m * ((d @ d) * np.eye(3) - np.outer(d, d))


def composite_payload(items):
    """
    items: list of dicts with keys
        m   : mass (kg)
        c   : COG in common frame (m), length-3
        I   : 3x3 inertia about own COG, axes aligned with common frame (kg m^2)
    Returns (mass, cog, inertia_about_composite_cog).
    """
    m_total = sum(it["m"] for it in items)
    c_total = sum(it["m"] * np.asarray(it["c"], dtype=float) for it in items) / m_total
    I_total = np.zeros((3, 3))
    for it in items:
        d = np.asarray(it["c"], dtype=float) - c_total
        I_total += parallel_axis(np.asarray(it["I"], dtype=float), it["m"], d)
    return m_total, c_total, I_total


def pivot_calibration(rotations, translations):
    """
    Least-squares TCP position from flange poses recorded while the TCP
    touches one fixed point from different orientations.
    rotations    : list of 3x3 flange rotation matrices (in base frame)
    translations : list of length-3 flange positions (in base frame)
    Returns (p_tcp in flange frame, p_pivot in base frame, rms_error).
    """
    A = np.vstack([np.hstack([R, -np.eye(3)]) for R in rotations])
    b = -np.concatenate([np.asarray(t, dtype=float) for t in translations])
    x, *_ = np.linalg.lstsq(A, b, rcond=None)
    residual = (A @ x - b).reshape(-1, 3)
    rms = float(np.sqrt(np.mean(np.sum(residual**2, axis=1))))
    return x[:3], x[3:], rms


if __name__ == "__main__":
    gripper = {"m": 1.5, "c": [0, 0, 0.060], "I": np.diag([0.0026, 0.0026, 0.0016])}
    part = {"m": 0.8, "c": [0, 0, 0.140], "I": np.diag([0.000853] * 3)}
    m, c, I = composite_payload([gripper, part])
    print(f"m = {m:.3f} kg")
    print(f"c = {np.round(c, 4)} m")
    print(f"I = diag({I[0,0]:.5f}, {I[1,1]:.5f}, {I[2,2]:.5f}) kg m^2")
```

**Output**



```
m = 2.300 kg
c = [0.     0.     0.0878] m
I = diag(0.00679, 0.00679, 0.00245) kg m^2
```

Practical notes for `pivot_calibration`: use at least four to six well-spread orientations (large rotations about different axes), and treat an RMS residual of more than about a millimeter as a sign of a bad touch point, robot inaccuracy, or tool flexing [Inference: acceptable RMS depends on the process tolerance].

### Scripting an OLP Session

Most OLP platforms expose a scripting API. The sketch below uses the RoboDK Python API pattern: load a station, attach a tool, enable collision checking, build a program, and export robot code.

**Example**

```python
from robodk import robolink

RDK = robolink.Robolink()
robot = RDK.Item("UR10e", robolink.ITEM_TYPE_ROBOT)
tool = RDK.Item("ParallelGripper", robolink.ITEM_TYPE_TOOL)
pick = RDK.Item("PickTarget", robolink.ITEM_TYPE_TARGET)
place = RDK.Item("PlaceTarget", robolink.ITEM_TYPE_TARGET)

robot.setPoseTool(tool)                      # activate the tool frame
RDK.setCollisionActive(robolink.COLLISION_ON)

prog = RDK.AddProgram("PickPlace", robot)
prog.MoveJ(robot.JointsHome())
prog.MoveL(pick)
prog.setDO("GRIP", 1)                        # close gripper
prog.Pause(250)                              # ms, from datasheet
prog.MoveL(place)
prog.setDO("GRIP", 0)                        # release

result = prog.Update(check_collisions=robolink.COLLISION_ON)
print(result)                                # validity, time, distance, ratio, message
prog.MakeProgram(r"C:\offline_programs")     # post-process to vendor language
```

API names, argument names, and return values differ between versions and between platforms such as RoboDK, ABB RobotStudio, Siemens Process Simulate, KUKA.Sim, FANUC ROBOGUIDE, Visual Components, and NVIDIA Isaac Sim [Unverified: confirm signatures against the installed version's documentation].

### Cycle Time and Throughput Analysis

Simulation supports bottleneck analysis and line balancing:

- **Motion time** depends on path length, speed and acceleration limits, blending, and payload.
- **Tool time** (grip, release, vacuum, dwell, tool change) is often a major share of short-cycle applications.
- **Wait time** arises from handshakes with PLCs, conveyors, and other robots.

For example, a pick-place cycle of 1.9 s of motion, 0.25 s grip, 0.20 s release, and 0.15 s of handshake wait gives $t_{cycle} = 1.9 + 0.25 + 0.20 + 0.15 = 2.5$ s, equal to 24 cycles per minute. Trimming 0.1 s from the grip dwell is worth about as much as a 5% faster motion path. Use the real payload data, because many controllers reduce acceleration with heavier loads, and simulated times can be optimistic if the part mass is omitted.

### The Simulation-to-Reality Gap

| Error Source | Effect | Mitigation |
| --- | --- | --- |
| TCP position/orientation error | Systematic offset at the process point, growing with tool length | Pivot calibration, measured tool frames, tool touch-up |
| Work object / fixture error | All targets shifted or rotated | Fixture calibration with touch probe or vision, program frame corrections |
| Robot kinematic inaccuracy | Absolute accuracy worse than repeatability | Kinematic calibration, use relative moves near the process, correction by sensors |
| Tool deflection and compliance | Pose errors under load or contact force | Stiffer tools, force-aware motion, model compliance |
| Part tolerance | Grasp offsets, collision with fixtures | Tolerance studies, compliant fingers, vision guidance |
| Cable and hose behavior | Unmodeled forces, snagging, collisions | Model routing with margins, test full wrist rotation ranges |
| Timing differences | Cycle time mismatch | Measure real actuation times and update behavior |

Industrial robots are typically far more repeatable than they are accurate in absolute terms, which is why offline programs generally need calibration and a short touch-up phase rather than being expected to run perfectly on first download.

### Validation and Commissioning Checklist

1. Confirm tool and flange interface (ISO 9409-1 variant, orientation, adapter plate).
2. Compare the digital tool to the physical tool: dimensions, TCP location, mass, and COG.
3. Verify the controller version and robot model in the virtual controller match the deployed system.
4. Review all reachability, joint limit, and singularity reports.
5. Run swept collision checks at final path resolution, including held parts and cables.
6. Verify signal mappings and timing against the PLC and tool datasheets.
7. Test exception paths (missed pick, vacuum fault, recovery).
8. Export code and re-import or re-simulate it in the virtual controller to catch post-processor errors.
9. On the real robot, load tool and load data first, calibrate frames, then run at reduced speed with emergency stop access.
10. Record touch-up corrections and feed them back into the model.

Simulation supports, but does not replace, a formal risk assessment, safeguarding design, and validation under robot safety standards such as ISO 10218 and, for collaborative applications, ISO/TS 15066.

### Digital Twin Integration

After commissioning, the cell model can remain connected to the physical system:

- **State synchronization:** robot joints, tool state, and I/O via OPC UA, ROS 2, or vendor interfaces.
- **Change management:** tooling model revisions linked to the physical tool's serial number; new tool configurations tested virtually before changeover.
- **Process monitoring:** compare predicted and actual cycle times, torque, or tool wear indicators to detect drift.
- **Re-optimization:** use production data to refine path timing, grasp points, and placement.

A twin is only as trustworthy as its tool data, so changes made on the shop floor (re-measured TCP, replaced fingers, new hose routing) must be fed back into the model under version control.

### Common Pitfalls

| Pitfall | Consequence | Prevention |
| --- | --- | --- |
| Wrong TCP orientation convention | Tool approaches from the wrong direction | Document axis and Euler conventions per controller |
| Using visual mesh for collision | Slow simulation or false collisions | Maintain separate collision geometry |
| Omitting cables, hoses, sensors | Real collisions the simulation never showed | Add inflated envelopes or explicit models |
| Ignoring held-part payload | Wrong dynamics, optimistic cycle time, overload | Update load data on grasp and release |
| Overly broad collision exclusion | Real interference hidden | Disable only physically impossible pairs |
| Unit mismatch (mm vs m, degrees vs radians) | Tools offset by factors of 1000 or 57.3 | Validate units on import, check one known dimension |
| Stale tool revision in library | Programs generated against an outdated tool | Version control and model revision in metadata |
| No exception-path testing | Faults first discovered in production | Inject faults in simulation |
| Treating simulation as accuracy-proof | Off-target process on first run | Plan calibration and touch-up |

### Standards and References

- ISO 9409-1: manipulating industrial robots, mechanical interfaces, plates (flange interface for end-effectors).
- ISO 9787: coordinate systems and motion nomenclatures.
- ISO 9283: performance criteria and related test methods (accuracy and repeatability).
- ISO 10218-1 and ISO 10218-2: safety requirements for industrial robots and robot systems.
- ISO/TS 15066: collaborative robot safety.
- URDF, SRDF, and USD documentation for open model formats.
- Vendor documentation for virtual controllers, tool data, and post-processors.

**Conclusion**

Offline programming and cell simulation convert tooling knowledge into verifiable software. The value comes from model fidelity where it matters: an accurate TCP, correct payload data, conservative collision geometry, realistic actuation behavior, and a controller that matches the real one. Combined with calibration and disciplined revision control, this lets teams validate reach, interference, logic, and cycle time before hardware is available, and shortens commissioning.

**Related Topics**

- TCP calibration methods (pivot, multi-point, vision-based, laser tracker)
- Robot kinematic calibration and absolute accuracy compensation
- Collision geometry generation and convex decomposition
- Gripper and vacuum tool design and sizing
- Tool changer design and utility pass-through
- Digital twin architectures with OPC UA and ROS 2
- Physics-based grasp simulation (contact, friction, slip)
- Reachability maps and robot base placement optimization
- Post-processor development for vendor robot languages
- Safety validation of simulated cells (speed and separation monitoring, safety zones)
- Process-specific simulation (welding, painting, machining, dispensing)