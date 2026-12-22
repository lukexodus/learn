## Tool Envelope and Interference Zone Management


### Scope and Definitions

The **tool envelope** is the volume of space occupied by the end-effector, its attached accessories (cables, sensors, shrouds, dress packs), and any grasped workpiece, across every pose and configuration the tool can take. An **interference zone** is a region of the workcell where the tool, wrist, or workpiece must not be present, must be present only under conditions, or must be shared with another moving system. **Tool envelope and interference zone management** is the discipline of modeling these volumes, enforcing them at planning time, runtime, and safety-rated level, and verifying them at commissioning.

Key terms used throughout:

| Term | Definition |
| --- | --- |
| Flange frame | Coordinate frame at the robot's mechanical interface (the wrist mounting face). |
| Tool frame / TCP | The Tool Center Point frame, a fixed transform from the flange to the working point of the tool, for example a gripper fingertip midpoint or a weld wire tip. |
| Maximum space | The space swept by the robot's moving parts plus the end-effector and workpiece, as defined by the manufacturer. |
| Restricted space | The portion of the maximum space limited by limiting devices (hard stops, safety-rated software limits) that will not be exceeded. |
| Operating space | The portion of the restricted space actually used by the task program. |
| Keep-out zone | A volume the tool envelope must not enter. |
| Keep-in zone | A volume the tool envelope must remain inside. |
| Shared zone | A volume that more than one moving system may enter, but only one at a time (mutual exclusion). |
| Clearance | Signed minimum distance between the tool envelope and a zone boundary. It is positive when separated and negative when penetrating. |

**Key Points**

- The tool, not the robot arm, is frequently the largest and most irregular part of the swept volume. Safeguarding that considers only the arm is incomplete.
- Every envelope is **state-dependent**: open versus closed fingers, extended versus retracted stroke, tool attached versus detached, part present versus absent.
- Zones are enforced in layers: offline simulation, motion planner, controller soft limits, and safety-rated monitoring. Each layer has different guarantees.
- Envelope accuracy depends on correct TCP, payload, and tool-shape data. A wrong tool definition silently invalidates every zone check.

---

### Envelope Taxonomy

| Envelope type | What it represents | Typical use |
| --- | --- | --- |
| Static tool envelope | Tool geometry at a fixed state, in the flange frame | Collision checking against fixtures |
| Dynamic (swept) envelope | Union of all poses along a motion | Path validation, guarding design |
| Workpiece-inclusive envelope | Tool plus grasped part(s) | Carry moves, placement, stacking |
| Multi-state envelope | Set of envelopes indexed by tool state | Grippers with stroke, tool changers |
| Process envelope | Extra volume for process side effects (spatter, adhesive bead, laser beam, dispense nozzle spray) | Welding, dispensing, laser processing |
| Service envelope | Space needed for maintenance access | Consumable replacement, tip dressing |

---

### Geometric Modeling of the Tool Envelope

#### Frames and Transforms

Let $^{B}T_{F}$ be the pose of the flange in the robot base frame (from forward kinematics) and $^{F}T_{T}$ the fixed flange-to-TCP transform. A point $p$ expressed in the tool geometry frame maps into the base frame as:

$$^{B}p = {}^{B}T_{F}\,{}^{F}T_{G}\,p$$

where $^{F}T_{G}$ locates the tool geometry model relative to the flange. The swept volume over a motion of duration $T$ is:

$$\mathcal{S} = \bigcup_{t \in [0,T]} {}^{B}T_{F}(t)\,{}^{F}T_{G}\,\mathcal{G}$$

where $\mathcal{G}$ is the tool's geometric model.

#### Choosing Bounding Primitives

| Primitive | Check cost | Fit quality for tools | Notes |
| --- | --- | --- | --- |
| Sphere | Lowest | Poor for elongated tools | Safety controllers commonly support spheres. |
| Capsule | Low | Good for fingers, rods, welding wires, cables | Common safety-rated tool shape primitive. |
| Oriented bounding box (OBB) | Low | Good for housings, cylinders in box form | Good for gripper bodies. |
| Convex hull | Medium | Good | Basis of most collision libraries. |
| Convex decomposition | Medium to high | Very good for concave tools | Approximate decomposition, for example V-HACD or CoACD. |
| Triangle mesh | High | Exact | Offline simulation and path validation. |

Guidance:

- Model **conservatively**. The collision model must contain the visual model, never the reverse.
- Use a coarse model (few spheres and capsules) for runtime and safety checks, and a refined mesh for offline validation.
- Include protruding features: finger tips, cable connectors, air fittings, sensor brackets, bolt heads, and tool-changer locking hardware.
- Split the model by **rigid sub-body**. Fingers that move relative to the tool body require separate bodies with their own joint transforms.

#### Dynamic Considerations: Tool-Point Speed

The speed of an arbitrary envelope point $p$ depends on both TCP linear velocity and angular velocity:

$$\mathbf{v}_p = \mathbf{v}_{tcp} + \boldsymbol{\omega} \times \mathbf{r}_{p/tcp}$$

A conservative bound uses the farthest envelope point from the TCP, at distance $r_{max}$:

$$\|\mathbf{v}_p\| \le \|\mathbf{v}_{tcp}\| + \|\boldsymbol{\omega}\|\,r_{max}$$

Long tools such as extended welding torches, long-reach vacuum gripper booms, or cutters therefore move faster at their extremities than at the TCP during wrist reorientation. Speed limits expressed only at the TCP can understate the hazard.

#### Margin Budget

The inflation margin applied around the tool envelope is the sum of contributing uncertainties:

$$d_{margin} = s_{stop} + \epsilon_{TCP} + \epsilon_{model} + \epsilon_{cal}$$

where the stopping distance at tool-point speed $v$, with reaction time $t_r$ and deceleration $a_{dec}$, is:

$$s_{stop}(v) = v\,t_r + \frac{v^{2}}{2\,a_{dec}}$$

Here $\epsilon_{TCP}$ is TCP calibration error, $\epsilon_{model}$ is geometric modeling error (how far the true tool exceeds the simplified model), and $\epsilon_{cal}$ is workcell calibration error (fixture locations versus the model).

Inverting the stopping relation gives the maximum speed permitted for a given available clearance $c$:

$$v_{max}(c) = \sqrt{(a_{dec}\,t_r)^{2} + 2\,a_{dec}\,c} - a_{dec}\,t_r$$

**Example**

Illustrative values: $t_r = 0.1\,\text{s}$, $a_{dec} = 5\,\text{m/s}^2$, $\epsilon_{TCP} = 3\,\text{mm}$, $\epsilon_{model} = 10\,\text{mm}$, $\epsilon_{cal} = 5\,\text{mm}$.

At $v = 1.5\,\text{m/s}$:

$$s_{stop} = 1.5(0.1) + \frac{1.5^{2}}{2(5)} = 0.150 + 0.225 = 0.375\,\text{m}$$



$$d_{margin} = 0.375 + 0.003 + 0.010 + 0.005 = 0.393\,\text{m}$$

At $v = 0.5\,\text{m/s}$:

$$s_{stop} = 0.050 + 0.025 = 0.075\,\text{m}, \qquad d_{margin} = 0.093\,\text{m}$$

Slowing the tool near a zone boundary shrinks the required margin by roughly a factor of four in this example. Real stopping distances must come from manufacturer stopping-distance data for the specific robot, payload, and speed override, and these values are only illustrative. Behavior varies with robot model, payload, pose, and firmware.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" width="100%" role="img" aria-label="Tool envelope with inflated margin approaching a keep-out zone">
<text x="320" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Tool Envelope, Margin, and Keep-Out Zone (svg_diagram)</text>
<circle cx="80" cy="200" r="22" fill="none" stroke="currentColor" stroke-width="2" />
<text x="80" y="248" text-anchor="middle" font-size="12" fill="currentColor">Robot base</text>
<line x1="80" y1="200" x2="300" y2="200" stroke="currentColor" stroke-width="10" stroke-linecap="round" opacity="0.55" />
<text x="190" y="184" text-anchor="middle" font-size="12" fill="currentColor">Arm</text>
<rect x="300" y="185" width="50" height="30" fill="#4a90d9" fill-opacity="0.6" stroke="#4a90d9" stroke-width="2" />
<rect x="350" y="180" width="40" height="8" fill="#4a90d9" fill-opacity="0.6" stroke="#4a90d9" stroke-width="2" />
<rect x="350" y="212" width="40" height="8" fill="#4a90d9" fill-opacity="0.6" stroke="#4a90d9" stroke-width="2" />
<rect x="390" y="190" width="24" height="20" fill="#e8923a" fill-opacity="0.7" stroke="#e8923a" stroke-width="2" />
<path d="M 384 194 L 384 206 M 378 200 L 390 200" stroke="currentColor" stroke-width="2" />
<text x="384" y="170" text-anchor="middle" font-size="12" fill="currentColor">TCP</text>
<rect x="296" y="174" width="122" height="52" rx="6" fill="none" stroke="#2e9e5b" stroke-width="2" />
<text x="357" y="268" text-anchor="middle" font-size="12" fill="currentColor">Tool + workpiece envelope</text>
<rect x="276" y="154" width="162" height="92" rx="14" fill="none" stroke="#e8923a" stroke-width="2" stroke-dasharray="6 4" />
<text x="357" y="140" text-anchor="middle" font-size="12" fill="currentColor">Inflated margin (d_margin)</text>
<rect x="490" y="110" width="120" height="180" fill="#d9534f" fill-opacity="0.25" stroke="#d9534f" stroke-width="2" />
<text x="550" y="205" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Keep-out</text>
<text x="550" y="222" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">zone</text>
<line x1="438" y1="200" x2="490" y2="200" stroke="currentColor" stroke-width="1.5" />
<path d="M 438 200 L 446 196 M 438 200 L 446 204 M 490 200 L 482 196 M 490 200 L 482 204" stroke="currentColor" stroke-width="1.5" fill="none" />
<text x="464" y="190" text-anchor="middle" font-size="12" fill="currentColor">c</text>
<text x="320" y="322" text-anchor="middle" font-size="12" fill="currentColor">Clearance c = distance(inflated envelope, keep-out boundary). Violation when c &lt; 0.</text>
</svg>

---

### Interference Zone Taxonomy

| Zone type | Behavior | Typical examples |
| --- | --- | --- |
| Keep-out (no-go) | Tool envelope forbidden | Fixtures, fences, other machines, operator station |
| Keep-in (work volume) | Tool envelope must stay inside | Restricted-space boundary, cell footprint |
| Speed-limited | Reduced Cartesian speed inside | Approach to operator load station, near fixtures |
| Orientation-limited | Tool axis restricted within a cone | Prevents laser or nozzle pointing toward people, or tool facing a wall |
| Shared (mutually exclusive) | One system at a time | Conveyor handoff, common fixture, tool stand between two robots |
| Tool-change zone | Special rules apply during coupling | Tool stand with docking tolerance and slow approach |
| Home/park zone | Safe rest location | Service position, cell reset |
| Process zone | Extra space for process effects | Weld spatter, adhesive overspray |
| Human interaction zone | Force/speed limited, contact permitted | Collaborative hand-guiding area |

---

### Zone Definition Strategies

**Geometry of zones**

- Axis-aligned boxes and planes are the most widely supported primitives in controllers.
- Cylinders and spheres suit round obstacles and tool stands.
- Arbitrary meshes and convex hulls are mostly supported at planner and simulation level rather than in safety-rated controllers [Inference: support varies with vendor and product generation].

**Reference frames**

Define zones in a **world or cell frame**, not in the robot base frame, so that rebasing a robot does not silently shift protections. Zones attached to moving objects (an AGV, a positioner) must be defined in that object's frame and updated with its pose.

**Inside versus outside semantics**

- Keep-out: violation when the envelope intersects the zone.
- Keep-in: violation when any part of the envelope leaves the zone.
- Decide explicitly whether the check applies to the TCP only, the full tool shape, or the tool plus workpiece. Checking only the TCP is a frequent source of collisions with the tool body.

**Path versus endpoint checking**

Joint-interpolated moves trace curved Cartesian paths. Linear moves are straight in Cartesian space but can sweep large wrist rotations. Zone validation must consider the whole swept volume, not only waypoints. When sampling a trajectory, choose a time step small enough that the envelope cannot tunnel through a thin obstacle between samples:

$$\Delta t \le \frac{r_{min}}{v_{p,max}}$$

where $r_{min}$ is the smallest primitive radius or obstacle thickness and $v_{p,max}$ is the maximum envelope-point speed.

---

### Multi-State Envelopes

The tool geometry changes with state, so a single static model is insufficient for many tools.

| Tool state | Envelope consequence |
| --- | --- |
| Gripper open versus closed | Finger span changes lateral reach. |
| Extended stroke (pneumatic or servo) | Longitudinal reach changes. |
| Vacuum suction cups compressed | Standoff distance changes. |
| Part present | Add part volume, possibly overhanging the tool. |
| Tool changer: no tool | Only the master plate is present, so the envelope is small. |
| Tool changer: tool docked in stand | Tool belongs to the stand's zone, not the robot's. |
| Dress pack in flexed state | Cable loops bulge outward. |

```mermaid
stateDiagram-v2
    [*] --> NoTool
    NoTool --> ToolAttached: coupler locked and tool ID read
    ToolAttached --> Loaded: part grasped
    Loaded --> ToolAttached: part released
    ToolAttached --> NoTool: unlock at tool stand
    ToolAttached --> ToolAttached: stroke or finger state change
    Loaded --> Loaded: stroke or finger state change
```

Rules for state-dependent envelopes:

1. Activate the **largest plausible envelope** whenever the state is uncertain, for example while a sensor signal is lost.
2. Switch envelopes **before** the physical change takes effect (for example, enlarge for "about to open" and shrink only after "confirmed closed").
3. Drive envelope selection from **verified inputs** such as tool ID sensors or proximity switches, not only from the commanded state.

---

### Workpiece-Inclusive Envelopes

A grasped part becomes part of the tool for collision and safety purposes. Management steps:

1. **Attach on confirmed grasp.** Add the part's collision model to the tool frame when grip is confirmed by gripper feedback, vacuum level, or a part sensor.
2. **Account for grasp uncertainty.** Inflate the part model by the expected grasp position error, or use a bounding box of the part's possible offsets.
3. **Handle overhang.** Large panels and long bars extend far beyond the gripper. Use the part's actual extent, not the gripper's footprint.
4. **Detach on confirmed release.** Remove the part from the tool envelope and add it to the environment model at its placed pose.
5. **Update payload data.** Mass, center of gravity, and inertia must change with the part so that dynamics-based limits (stopping distance, force limits) remain valid.

---

### Implementation Layers

| Layer | Mechanism | Strength | Limitation |
| --- | --- | --- | --- |
| Offline simulation | Swept-volume and mesh collision checks | Detailed geometry, design-time feedback | Not enforced at runtime |
| Motion planner | Collision-aware planning, planning scene | Prevents planned collisions | Not a safety function; depends on model accuracy |
| Controller soft zones | Cartesian or joint zones in the robot program or system | Runtime enforcement, flexible | Not safety-rated unless the vendor states otherwise |
| Safety-rated monitoring | Dual-channel safety controller with safe zones, safe speed, tool shape | Meets safety integrity targets when validated | Primitive geometry, configuration discipline required |
| Cell PLC / safety PLC | Interlocks, area scanners, fences, light curtains | Independent of robot controller | Coarser than tool-level geometry |

Do not substitute a lower layer for a higher one. A planner's collision check does not satisfy a safety requirement.

```mermaid
flowchart TD
    A[Define tool states and geometry] --> B[Build simplified collision model]
    B --> C[Define zones in cell frame]
    C --> D[Compute margin budget]
    D --> E[Offline swept-volume validation]
    E --> F{Clearance ok?}
    F -- No --> G[Adjust path, tool, layout, or zones]
    G --> E
    F -- Yes --> H[Load model into planner and controller]
    H --> I[Configure safety-rated zones and tool shape]
    I --> J[Commissioning: TCP, payload, zone tests]
    J --> K{Verification passed?}
    K -- No --> G
    K -- Yes --> L[Lock configuration and record checksum]
    L --> M[Periodic re-verification and change control]
```

---

### Code Examples

#### Python: Sphere-Model Clearance Against a Keep-Out Box

The tool is modeled as spheres in the flange frame, transformed to the base frame, and tested against an axis-aligned keep-out box with a safety margin.

```python
import numpy as np

def rot_rpy(roll, pitch, yaw):
    """Rotation matrix R = Rz(yaw) @ Ry(pitch) @ Rx(roll), angles in radians."""
    cr, sr = np.cos(roll), np.sin(roll)
    cp, sp = np.cos(pitch), np.sin(pitch)
    cy, sy = np.cos(yaw), np.sin(yaw)
    Rx = np.array([[1, 0, 0], [0, cr, -sr], [0, sr, cr]])
    Ry = np.array([[cp, 0, sp], [0, 1, 0], [-sp, 0, cp]])
    Rz = np.array([[cy, -sy, 0], [sy, cy, 0], [0, 0, 1]])
    return Rz @ Ry @ Rx

# Tool model: name -> (center in flange frame [m], radius [m])
TOOL_SPHERES = {
    "gripper_body": (np.array([0.00, 0.00, 0.06]), 0.07),
    "finger_left":  (np.array([0.04, 0.00, 0.15]), 0.03),
    "finger_right": (np.array([-0.04, 0.00, 0.15]), 0.03),
    "workpiece":    (np.array([0.00, 0.00, 0.20]), 0.05),
}

def point_to_aabb_distance(c, lo, hi):
    """Euclidean distance from point c to an axis-aligned box (0 if inside)."""
    d = np.maximum(np.maximum(lo - c, c - hi), 0.0)
    return float(np.linalg.norm(d))

def check_pose(flange_pos, flange_rpy, zone_lo, zone_hi, margin):
    R = rot_rpy(*flange_rpy)
    results = {}
    for name, (center, radius) in TOOL_SPHERES.items():
        c_base = np.asarray(flange_pos) + R @ center
        dist = point_to_aabb_distance(c_base, zone_lo, zone_hi)
        results[name] = dist - radius - margin   # signed clearance
    return results

ZONE_LO = np.array([0.75, 0.10, 0.00])
ZONE_HI = np.array([1.05, 0.50, 0.30])
MARGIN = 0.05  # 50 mm margin budget

# Tool pointing down: flange z-axis flipped by a 180 degree roll
poses = {
    "Pose A (x=0.60 m)": ([0.60, 0.20, 0.40], (np.pi, 0.0, 0.0)),
    "Pose B (x=0.64 m)": ([0.64, 0.20, 0.40], (np.pi, 0.0, 0.0)),
}

for label, (pos, rpy) in poses.items():
    print(label)
    res = check_pose(pos, rpy, ZONE_LO, ZONE_HI, MARGIN)
    for name, clr in res.items():
        status = "OK" if clr >= 0 else "VIOLATION"
        print(f"  {name:<14s}{clr * 1000:+8.1f} mm  {status}")
    worst = min(res, key=res.get)
    print(f"  -> minimum clearance {res[worst] * 1000:+.1f} mm ({worst})")
```

**Output**

```text
Pose A (x=0.60 m)
  gripper_body     +35.2 mm  OK
  finger_left      +30.0 mm  OK
  finger_right    +110.0 mm  OK
  workpiece        +50.0 mm  OK
  -> minimum clearance +30.0 mm (finger_left)
Pose B (x=0.64 m)
  gripper_body      -3.0 mm  VIOLATION
  finger_left      -10.0 mm  VIOLATION
  finger_right     +70.0 mm  OK
  workpiece        +10.0 mm  OK
  -> minimum clearance -10.0 mm (finger_left)
```

Moving the flange only 40 mm toward the zone turns a passing pose into a violation, and the offender is a gripper finger, not the TCP. A TCP-only check would have passed this pose.

#### URDF: Tool Collision Geometry and Fixed Tool Frame

```xml
<link name="gripper_body">
  <visual>
    <geometry><mesh filename="package://cell_tools/meshes/gripper_body.stl"/></geometry>
  </visual>
  <collision>
    <!-- Simplified, conservative primitive; must enclose the visual model -->
    <origin xyz="0 0 0.06" rpy="0 0 0"/>
    <geometry><box size="0.10 0.14 0.12"/></geometry>
  </collision>
</link>

<joint name="flange_to_gripper" type="fixed">
  <parent link="tool0"/>
  <child link="gripper_body"/>
  <origin xyz="0 0 0" rpy="0 0 0"/>
</joint>

<link name="tcp"/>
<joint name="gripper_to_tcp" type="fixed">
  <parent link="gripper_body"/>
  <child link="tcp"/>
  <origin xyz="0 0 0.17" rpy="0 0 0"/>
</joint>
```

In the associated SRDF, pairs that are always in contact by design (for example the gripper body and its own fingers, or the flange and gripper body) are disabled in the Allowed Collision Matrix (ACM) so that they do not trigger false collisions. The ACM is a table of link pairs excluded from collision checking. Disable only pairs that cannot physically collide, and review the ACM whenever the tool changes.

#### ROS 2 (MoveIt 2): Attach a Grasped Part to the Tool

```python
import rclpy
from rclpy.node import Node
from geometry_msgs.msg import Pose
from moveit_msgs.msg import PlanningScene, AttachedCollisionObject, CollisionObject
from shape_msgs.msg import SolidPrimitive

class AttachPart(Node):
    def __init__(self):
        super().__init__("attach_part")
        self.pub = self.create_publisher(PlanningScene, "/planning_scene", 10)
        self.timer = self.create_timer(1.0, self.publish_once)

    def publish_once(self):
        self.timer.cancel()
        box = SolidPrimitive(type=SolidPrimitive.BOX, dimensions=[0.12, 0.08, 0.05])
        pose = Pose()
        pose.position.z = 0.17          # part held at the TCP, in tool0 frame
        pose.orientation.w = 1.0

        obj = CollisionObject()
        obj.header.frame_id = "tool0"
        obj.id = "part_01"
        obj.primitives.append(box)
        obj.primitive_poses.append(pose)
        obj.operation = CollisionObject.ADD

        aco = AttachedCollisionObject()
        aco.link_name = "tool0"
        aco.object = obj
        # Links the part may touch without being flagged (the gripping fingers)
        aco.touch_links = ["gripper_finger_left", "gripper_finger_right"]

        scene = PlanningScene()
        scene.is_diff = True
        scene.robot_state.is_diff = True
        scene.robot_state.attached_collision_objects.append(aco)
        self.pub.publish(scene)
        self.get_logger().info("Attached part_01 to tool0")

def main():
    rclpy.init()
    node = AttachPart()
    rclpy.spin_once(node, timeout_sec=2.0)
    rclpy.shutdown()

if __name__ == "__main__":
    main()
```

Message fields and planning-scene behavior can vary between MoveIt 2 releases. Verify against the installed version's documentation. Detaching requires publishing the same object with an `operation` of `REMOVE` in the attached collision object, then adding it back as a world collision object at the placed pose.

#### ABB RAPID: World Zones (Controller Soft Zones)

```rapid
VAR shapedata volume;
CONST pos corner1 := [200, 100, 100];
CONST pos corner2 := [600, 400, 400];
VAR wztemporary service;

PROC zone_setup()
    ! Define a box in the world frame
    WZBoxDef \Inside, volume, corner1, corner2;
    ! Set digital output while the TCP is inside the box
    WZDOSet \Temp, service \Inside, volume, do_service, 1;
ENDPROC
```

World zones of this kind evaluate the TCP position and are a programming and process tool. They are not by themselves a safety function. Safety-rated zone monitoring is a separate option configured through the vendor's safety package.

#### Universal Robots URScript: Pre-Checking a Target and Setting Tool Data

```text
def approach_with_check():
  # Tool definition: TCP offset 170 mm along tool z-axis
  set_tcp(p[0.0, 0.0, 0.17, 0.0, 0.0, 0.0])
  # Payload: 1.2 kg, center of gravity 70 mm along z
  set_payload(1.2, [0.0, 0.0, 0.07])

  target = p[0.45, -0.20, 0.30, 0.0, 3.14159, 0.0]
  if is_within_safety_limits(target):
    movel(target, a=0.5, v=0.2)
  else:
    popup("Target outside configured safety limits", error=True, blocking=False)
  end
end
```

The result of `is_within_safety_limits` depends on the safety configuration loaded on the controller, including the configured tool position and orientation limits. Confirm behavior for the specific software version.

---

### Safety-Rated Zone Management

Where a zone violation could injure a person, enforcement must reside in a safety-rated function with a defined performance level, not in ordinary application logic.

**Standards context**

| Standard | Relevance |
| --- | --- |
| ISO 10218-1 / ISO 10218-2 | Safety requirements for industrial robots and robot systems. Verify the edition in force, since the 2025 revision restructured the parts and absorbed collaborative-operation requirements previously published separately as ISO/TS 15066. |
| ISO 12100 | Risk assessment and risk reduction methodology. |
| ISO 13849-1 / IEC 62061 | Functional safety of control systems (performance levels, SIL). |
| ISO 13855 | Positioning of safeguards with respect to approach speeds of body parts. |
| ISO 13857 | Safety distances to prevent hazard zones being reached by upper and lower limbs. |
| ISO 13854 | Minimum gaps to avoid crushing of parts of the human body. |
| ISO 11593, ISO 9409-1 | Tool changer and mechanical interface context. |

**Safe distance example (ISO 13855 form)**

$$S = (K \times T) + C$$

where $S$ is the minimum distance from the hazard zone to the detection boundary, $K$ is the approach speed constant, $T$ is the total system stopping time, and $C$ is an intrusion allowance. The hazard zone used in this calculation must include the **full tool envelope and workpiece**, not just the robot arm.

**Typical safety-rated capabilities** (names and features vary by vendor and product):

- Cartesian position limits (safe zones, safe planes) applied to the TCP and to a configured tool shape made of primitives such as spheres and capsules.
- Safe tool orientation monitoring.
- Safe speed limits per zone and per tool point.
- Safe tool selection, where the active tool shape is chosen by redundant (dual-channel) inputs, so that a tool change cannot leave the previous tool's smaller envelope active.
- Safe stop categories upon violation, with defined stopping behavior.
- Configuration checksums and password-protected change control.

**Configuration discipline**

1. Measure the tool precisely and enter TCP and tool-shape data in the **safety configuration**, not just in the application program.
2. Treat the tool shape as a safety parameter. Changing a gripper finger length requires revalidation.
3. Record and verify the safety configuration checksum after any change.
4. Re-verify zones after a collision, tool replacement, robot re-mastering, or controller software update.

**Crush and pinch geometry**

Tool design should avoid creating crush hazards between the tool, workpiece, and fixtures. Minimum body-part gaps from ISO 13854 are commonly cited as approximately 25 mm for fingers, 100 mm for hand/wrist/fist, 120 mm for arm, and 500 mm for the whole body. Confirm values against the current edition before use.

---

### Multi-Robot and Shared-Zone Arbitration

When two robots, or a robot and another machine, share a volume, interference is prevented by **mutual exclusion**: a single owner at a time.

```mermaid
sequenceDiagram
    participant A as Robot A
    participant S as Zone Arbiter
    participant B as Robot B
    A->>S: Request zone Z1
    S-->>A: Grant Z1
    A->>A: Enter and work in Z1
    B->>S: Request zone Z1
    S-->>B: Deny (occupied)
    B->>B: Hold at wait pose outside Z1
    A->>S: Release Z1 (envelope fully clear)
    S-->>B: Grant Z1
    B->>B: Enter and work in Z1
```

Design rules:

- **Request before approach.** A robot requests the zone before it reaches the boundary. The wait pose must lie outside the zone **including the margin**.
- **Release only after the full envelope clears.** Release when the entire tool and workpiece envelope, not merely the TCP, has left the zone, or use a release trigger at a conservative position.
- **Use hardwired or safety-rated signals** for human-safety-relevant zones. Network-only handshakes introduce latency and failure modes.
- **Avoid deadlock.** Two robots each holding one zone and requesting the other's will deadlock. Impose a global zone-acquisition order or request multiple zones atomically.
- **Define fail-safe behavior.** Loss of the arbiter signal must leave both robots outside the shared zone, not inside it.
- **Prefer continuous distance monitoring** (separation monitoring between tool envelopes) when zones cannot be partitioned cleanly [Inference: this requires robot-to-robot state sharing or a supervisory system, and capabilities depend on the platform].

---

### Cable and Hose Envelope

Dress packs and process cables occupy volume that changes with robot pose.

- Model cables as **capsule chains** or a dedicated swept envelope bulging in the direction of wrist rotation.
- Enforce a **minimum bend radius** from the cable manufacturer's data and keep it satisfied at all wrist angles.
- Limit **axis-6 (and axis-4) accumulated rotation** if the tool uses non-rotary-union cables. Continuous rotation requires a rotary union or slip ring.
- Verify cable clearance against fixtures with the wrist in extreme orientations, since cables often hang farther from the tool than the geometry suggests.
- Check for **snag hazards** at fixture edges, clamps, and tool-stand pins.

---

### Tool Changer-Specific Considerations

- **Docking tolerance.** The tool stand zone must allow for the changer's alignment tolerance (axial and angular misalignment capture range specified by the changer manufacturer).
- **Slow approach zone.** Apply a speed-limited zone around the tool stand so that final alignment occurs at low speed.
- **Tool ID verification.** Read the tool identity (RFID, resistor coding, discrete ID bits) before enabling an envelope. A mismatch between the expected and detected tool must stop the sequence.
- **Locking confirmation.** Do not leave the stand zone, and do not enable full-speed motion, until the locking mechanism is confirmed engaged by feedback signals.
- **Parked tools.** Tools sitting in a stand are stationary obstacles for the active tool and the robot's wrist. Include them in the environment model.
- **Envelope transitions.** Make the transition atomic: when a tool is released, the robot envelope shrinks to the master plate only after unlock confirmation; when a tool is picked up, the larger envelope is enabled before motion away from the stand.

---

### Commissioning and Verification

1. **Calibrate TCP and payload.** Use a multi-point TCP calibration method, and verify by reorienting around the TCP and observing minimal tip movement. Enter measured payload mass and center of gravity.
2. **Verify the tool model physically.** Compare the collision model against the real tool, checking cable lumps, fittings, and sensors that CAD omitted.
3. **Check zone positions.** Measure fixture and zone boundaries in the real cell, using a measuring arm, laser tracker, or touch-probing at reduced speed, and correct the model.
4. **Run at reduced speed first.** Execute every program path at low override with an operator ready to stop, observing clearances visually.
5. **Test zone violations deliberately.** Jog or command the tool toward each zone boundary at low speed and confirm the correct reaction (stop, speed reduction, output set).
6. **Test each tool state.** Repeat boundary tests for each gripper state, each tool, and with and without workpiece.
7. **Verify stopping distance.** Measure actual stopping distance at relevant speeds and payloads and compare against the margin budget.
8. **Verify safety functions per the validation plan.** Record test results, configuration checksums, and approvals.
9. **Put changes under control.** Any modification to tool geometry, zones, or safety configuration triggers re-verification.

---

### Failure Modes and Troubleshooting

| Symptom | Probable cause | Remedy |
| --- | --- | --- |
| Tool body hits a fixture but the program passed simulation | Only TCP checked, or the collision model omits tool features | Model the full tool; check swept volume; add margin |
| Nuisance zone stops during normal operation | Collision model too coarse, margin too large, or fixture position drifted | Refine model; recalibrate the cell frame; review the margin budget |
| Zone triggers at wrong location after tool swap | Old TCP or tool shape still active | Verify tool ID logic; reload tool data; check changer sequence |
| Part collides in transit | Workpiece not included in the envelope | Attach part model on grasp; account for overhang |
| Zones shift after robot re-mastering or base move | Zones defined in the robot base frame | Define zones in the world/cell frame; recalibrate |
| Wrist reorientation sweeps into a wall | Joint-interpolated motion or large orientation change not validated | Validate swept volume; use orientation-limited zones; add intermediate waypoints |
| Cable caught on fixture | Cable envelope omitted | Model the dress pack; adjust routing and strain relief |
| Two robots collide in a shared area | Release signal sent on TCP clearance only, or handshake lost | Release on full envelope clearance; use fail-safe signals |
| Thin obstacle skipped by checker | Time step too large (tunneling) | Reduce sampling step per $\Delta t \le r_{min}/v_{p,max}$ |
| Dynamic behavior differs from expectation | Wrong payload, mass, or inertia entered | Recalibrate payload; verify stopping distance |

---

### Design Checklist

- Tool states enumerated, with an envelope defined for each.
- Collision model conservative and verified against the physical tool.
- Workpiece attach/detach logic tied to confirmed sensor feedback.
- Zones defined in a cell-fixed frame and measured against reality.
- Margin budget computed from stopping distance plus uncertainties, and revisited when speeds change.
- Swept volume (not only waypoints) validated, with an adequate sampling step.
- Safety-relevant zones enforced in safety-rated functions, with tool shape entered in the safety configuration.
- Tool changer sequence verifies tool ID and lock state before enabling an envelope.
- Shared zones arbitrated with a fail-safe handshake and a deadlock-free acquisition order.
- Cable and hose envelope and bend radii verified at extreme wrist orientations.
- Commissioning tests recorded, configuration checksums stored, and change control in place.

**Conclusion**

Tool envelope and interference zone management converts the geometry of the end-effector, its state, and its payload into enforceable volumes. Accurate and conservative modeling, a margin budget derived from stopping distance and uncertainties, layered enforcement from planning through safety-rated monitoring, and disciplined commissioning and change control together prevent collisions, protect people, and keep the cell productive. Most field failures trace back to an incomplete tool model, an unverified tool state, or an unrevalidated change rather than to a deficiency in the zone-checking algorithm itself.

**Related Topics**

- Tool Center Point (TCP) calibration methods and accuracy verification
- Payload identification and its effect on stopping distance
- Safety-rated monitored stop, speed and separation monitoring, and power and force limiting
- Automatic tool changer design, lockout, and signal pass-through
- Collision detection and reaction in robot controllers
- Convex decomposition and collision-model simplification for planners
- Offline programming and swept-volume simulation
- Multi-robot coordination, deadlock avoidance, and zone arbitration
- Cable dress pack design for robot wrists
- Gripper design: finger geometry, stroke, and grasp envelope
- Safeguarding distance calculations (ISO 13855) and fence design