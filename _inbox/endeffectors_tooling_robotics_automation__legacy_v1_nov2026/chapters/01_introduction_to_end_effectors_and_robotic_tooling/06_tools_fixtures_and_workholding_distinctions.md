## Tools, Fixtures, and Workholding Distinctions


### Introduction

In robotic automation, three terms are often used loosely and interchangeably: **tool**, **fixture**, and **workholding**. They describe different things, and confusing them leads to poor cell design, wrong specifications, and unsafe integration.

- A **tool** (here, an end effector or end-of-arm tooling, EOAT) is mounted on the robot's mechanical interface (the *tool flange*) and **moves with the robot**.
- A **fixture** is a **stationary or externally positioned** device that locates and supports a workpiece in a known pose relative to the cell, so that a process or the robot can act on it.
- **Workholding** is the broader function of **restraining a workpiece against the forces acting on it**. It is accomplished by fixtures, clamps, vises, chucks, vacuum tables, magnetic plates, or, in some cases, by the robot's own gripper.

The core distinction is **what moves, what references the part, and what resists the loads**. A gripper is a tool that holds the part while the robot moves. A fixture is a reference structure that holds the part while the robot or a process moves relative to it. Workholding is the umbrella function that either one can perform.

**Key Points**

- **Tool**: mounted on the robot, defines a Tool Center Point (TCP), and contributes to payload.
- **Fixture**: mounted in the cell, defines a workpiece coordinate frame (user frame or work object), and does not contribute to robot payload.
- **Workholding**: a function, not a device class. It answers "what resists the process and handling forces?"
- A gripper can act as workholding (the robot holds the part against a stationary tool), and a fixture can act as a tool-presenting device (a station that holds a tool for exchange).
- Selection depends on accuracy, process forces, cycle time, flexibility, and cost.

---

### Terminology Map

| Term | Mounted On | Moves With Robot | Primary Function | Reference Frame Defined | Contributes to Payload |
| --- | --- | --- | --- | --- | --- |
| End effector / EOAT | Robot flange | Yes | Hold, process, or sense | Tool frame (TCP) | Yes |
| Gripper | Robot flange (as an EOAT type) | Yes | Hold and transport workpiece | TCP at fingertip midpoint | Yes (tool plus part) |
| Process tool | Robot flange | Yes | Transform workpiece | TCP at working point | Yes |
| Sensor tool | Robot flange | Yes | Measure and inspect | Sensor frame | Yes |
| Fixture | Cell floor, table, or positioner | No (static) or externally indexed | Locate and support workpiece | Work object / user frame | No |
| Jig | Cell floor or table | No | Locate and also guide the tool (e.g., drill bushings) | Work object plus tool guide | No |
| Clamp / vise / chuck | Fixture or machine | No | Apply restraining force | Part datum | No |
| Positioner | Cell floor | Part moves, robot base static | Re-orient fixture and workpiece | Positioner axes frame | No |
| Tool changer | Flange (master) and tool (tool plate) | Yes | Exchange tools | None (interface only) | Yes |
| Tool stand / dock | Cell floor | No | Store and present tools | Docking pose | No |

*Terminology varies between industries and regions. For example, "jig" and "fixture" are sometimes used interchangeably, so confirm usage in a project's documentation [Inference].*

---

### Relationship Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 440" width="820" height="440" role="img">
<title>Tools, Fixtures, and Workholding Relationships (svg_diagram)</title>
<rect width="820" height="440" fill="#ffffff" />
<text x="410" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#111111">Tools, Fixtures, and Workholding Relationships (svg_diagram)</text>
<rect x="30" y="55" width="360" height="330" rx="8" fill="#eef6ee" stroke="#2e7d32" stroke-width="2" />
<text x="210" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1b5e20">Moves with the robot</text>
<rect x="60" y="100" width="300" height="50" rx="6" fill="#2e7d32" />
<text x="210" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#ffffff">Tool flange / tool changer</text>
<rect x="60" y="175" width="140" height="60" rx="6" fill="#43a047" />
<text x="130" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#ffffff">Gripper</text>
<rect x="220" y="175" width="140" height="60" rx="6" fill="#43a047" />
<text x="290" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#ffffff">Process / sensor tool</text>
<text x="210" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Defines TCP, adds to payload</text>
<text x="210" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Gripper holds part in motion</text>
<text x="210" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Process tool acts on part</text>
<rect x="430" y="55" width="360" height="330" rx="8" fill="#eef2f9" stroke="#1565c0" stroke-width="2" />
<text x="610" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#0d47a1">Fixed in the cell</text>
<rect x="460" y="100" width="300" height="50" rx="6" fill="#1565c0" />
<text x="610" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#ffffff">Base plate / table / positioner</text>
<rect x="460" y="175" width="140" height="60" rx="6" fill="#1e88e5" />
<text x="530" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#ffffff">Fixture / jig</text>
<rect x="620" y="175" width="140" height="60" rx="6" fill="#1e88e5" />
<text x="690" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#ffffff">Clamps / locators</text>
<text x="610" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Defines work object frame</text>
<text x="610" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">No effect on robot payload</text>
<text x="610" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Resists process forces</text>
<rect x="270" y="395" width="280" height="36" rx="6" fill="#f9a825" />
<text x="410" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Workholding = function, performed by either side</text>
</svg>

---

### Tools (End Effectors) in Detail

#### Defining Characteristics

A tool in the robotics sense has three defining properties:

1. **Mechanical interface to the robot**: it attaches to the flange, commonly per **ISO 9409-1**, directly or through a tool changer.
2. **A Tool Center Point (TCP)**: a coordinate frame at the working point (fingertip midpoint, torch wire tip, probe tip), defined relative to the flange.
3. **Payload impact**: its mass and center of gravity count against the robot's rated payload and moment limits.

The controller computes the pose of the working point from the flange pose:

$${}^{base}T_{tcp} = {}^{base}T_{flange}\;{}^{flange}T_{tcp}$$

where ${}^{A}T_{B}$ denotes the $4\times4$ homogeneous transform giving the pose of frame $B$ in frame $A$.

#### Roles Relative to Workholding

| Tool Role | Holds the Part? | Notes |
| --- | --- | --- |
| Gripper (transport) | Yes, while moving | Workholding is dynamic and must resist inertial loads |
| Gripper (presenting part to a stationary tool) | Yes | Robot acts as a programmable fixture, for example holding a part against a belt grinder |
| Process tool (part held by fixture) | No | Fixture resists process forces, robot provides path |
| Sensor tool | No | Needs a stable part pose to produce meaningful measurements |

---

### Fixtures in Detail

#### Defining Characteristics

A fixture locates and supports the workpiece so that its pose is **known and repeatable** relative to the cell. Its functions are:

- **Locating**: constraining the degrees of freedom of the part to a datum scheme.
- **Supporting**: carrying the part's weight and resisting deflection.
- **Clamping**: applying force to keep the part against its locators.
- **Referencing**: providing the robot a coordinate frame, the work object or user frame, in which programs are taught or generated.

#### The 3-2-1 Locating Principle

A rigid body has six degrees of freedom (three translations, three rotations). The classic **3-2-1 principle** constrains them with minimal redundancy:

| Datum Plane | Locators | Degrees of Freedom Removed | Cumulative |
| --- | --- | --- | --- |
| Primary | 3 points (non-collinear) | 1 translation, 2 rotations | 3 |
| Secondary | 2 points | 1 translation, 1 rotation | 5 |
| Tertiary | 1 point | 1 translation | 6 |

Adding more locators than necessary over-constrains the part, so the part may be distorted by clamping or may rock depending on tolerances. Flexible or thin parts often need additional supports that are positioned without over-constraining the part, such as adjustable or spring-loaded supports.

#### Fixture Types

| Type | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Dedicated fixture | Built for one part | High accuracy, fast, simple | No flexibility, long lead time |
| Modular fixture (T-slot, grid plate, dowel-pin systems) | Reconfigurable from standard components | Fast changeover, reusable | Lower stiffness, setup time |
| Adaptive/reconfigurable fixture | Actuated locators adjust to part variants | Handles variants | Complexity, cost, calibration |
| Vacuum fixture | Pressure differential on a flat surface | Access to the top and edges | Sealing needed, limited holding force |
| Magnetic fixture | Magnetic flux through ferrous parts | Fast and unobstructed access | Ferrous only, residual magnetism, chips |
| Pallet-based fixture | Part on a pallet with a zero-point interface | Off-line loading, quick station change | Pallet inventory, interface accuracy |
| Welding fixture | Clamps and locators for assemblies | Controls distortion and gaps | Thermal exposure, spatter protection |
| Inspection fixture | Gauge-like holder | Repeatable measurement | Part-specific |

#### Fixtures as the Robot's Reference

A fixture's position is communicated to the robot through a **work object** (also called user frame or base frame). The pose of a point on the part, expressed in the robot base frame, is

$${}^{base}T_{part} = {}^{base}T_{wobj}\;{}^{wobj}T_{part}$$

If the fixture is moved or bumped, only ${}^{base}T_{wobj}$ needs to be re-taught or re-measured. The part-relative program remains valid, which is a major reason to separate fixture geometry from robot paths.

---

### Workholding as a Function

#### Core Concept

Workholding means that **the sum of forces and moments acting on the workpiece is reacted without unacceptable displacement**. The loads include:

- Process forces, such as cutting, grinding, pressing, insertion, or screwdriving reaction torque
- Inertial forces during robot motion
- Gravity
- Thermal expansion or distortion forces, such as during welding
- Clamping-induced loads on the part itself

#### Holding Principles

| Principle | Mechanism | Example |
| --- | --- | --- |
| Form closure | Geometry prevents motion regardless of friction | Nest pocket, V-block with stop, pin in bore |
| Force closure | Friction from normal force prevents sliding | Clamp on flat face, vacuum cup, magnetic plate |
| Hybrid | Locating geometry plus clamping force | Most fixtures: locators set position and clamps preload against them |

Locating and clamping have distinct jobs. **Locators establish position, clamps maintain contact with locators**, and clamping force should push the part onto the locators and never be used to move it into place.

#### Clamping Force Estimate

For a part clamped by friction against a process force $F_p$ with $n$ friction contacts, each with friction coefficient $\mu$:

$$F_{clamp} \ge \frac{F_p \cdot S}{\mu\,n}$$

where $S$ is the safety factor. For a torque load $T_p$ resisted by friction at an effective radius $r$ with $n$ contacts:

$$F_{clamp} \ge \frac{T_p \cdot S}{\mu\,n\,r}$$

These are first-order estimates that assume uniform friction and rigid contact, so real designs verify with testing, because surface condition, oil, coating, and part compliance can change the effective friction considerably.

---

### Gripper as Workholding vs. Fixture as Workholding

The central design decision in many cells is whether the robot should hold the part (gripper-based workholding) or whether the part should be held by a fixture (fixture-based workholding).

| Aspect | Gripper-Based (Robot Holds Part) | Fixture-Based (Part Held in Cell) |
| --- | --- | --- |
| Part pose accuracy | Limited by gripper repeatability, part variation in the grasp, and robot accuracy | Set by fixture accuracy, typically higher |
| Stiffness against process forces | Limited by the robot's structural stiffness and gripper | Can be very high, grounded to the base |
| Process force capability | Low to moderate | High |
| Flexibility | High, since one gripper may handle a part family | Lower, though modular or adaptive fixtures help |
| Robot payload use | Consumed by the part and gripper | Not consumed |
| Reach and orientation | Part can be brought to any stationary process | Robot must reach all required features |
| Cycle time | Fewer handovers if the part is processed in hand | Extra load/unload steps |
| Typical applications | Part presented to a belt grinder, dispensing, inspection stations, assembly | Welding, machining, drilling, heavy deburring, high-precision assembly |

**Key Points**

- Use a **fixture** when process forces are high, tolerances are tight, or the robot's payload and stiffness are limiting.
- Use **gripper-based holding** when the process is light, flexibility is required, or the process tool is stationary and large.
- A **hybrid** is common: the gripper picks the part, then places it into a fixture for the process, then picks it again. The fixture supplies precision the gripper cannot.

---

### Decision Workflow

```mermaid
flowchart TD
    A["Define process and part"] --> B{"Process forces high or tolerance tight?"}
    B -- Yes --> C["Fixture-based workholding"]
    B -- No --> D{"Is the process tool stationary and the part small enough to carry?"}
    D -- Yes --> E["Gripper-based workholding: robot presents part"]
    D -- No --> F{"High part variety?"}
    F -- Yes --> G["Modular or adaptive fixture, or gripper-held with vision"]
    F -- No --> C
    C --> H{"Does the gripper still need to load and unload?"}
    H -- Yes --> I["Gripper plus fixture: pick, place into fixture, process"]
    H -- No --> J["Robot carries only the process tool"]
    E --> K["Verify payload, grasp stability, and inertial loads"]
    G --> K
    I --> K
    J --> L["Verify work object calibration and path reach"]
    K --> M["Validate by testing with real parts"]
    L --> M
```

---

### Interface Between the Robot, Tool, and Fixture

#### Frames and Calibration

Three coordinate frames are always in play, and each must be calibrated or defined:

| Frame | Defined By | Calibrated By |
| --- | --- | --- |
| Tool frame (TCP) | Tool geometry | TCP calibration with multiple orientations |
| Work object frame | Fixture datums | Touch-up of three or more points, or a probe/vision measurement |
| Part frame | Part features | Part-relative offsets, vision, or probing |

The resulting chain of transforms is

$${}^{base}T_{tcp\_target} = {}^{base}T_{wobj}\;{}^{wobj}T_{part}\;{}^{part}T_{feature}\;{}^{feature}T_{tcp}$$

Errors in any single transform accumulate in the final tool position. This is why fixture accuracy, TCP accuracy, and part variation all appear in a cell's **tolerance stack-up**.

#### Tolerance Stack-Up

A simple worst-case estimate adds independent error contributions linearly, while a statistical estimate uses the root-sum-square (RSS):

$$e_{worst} = \sum_i e_i \qquad e_{RSS} = \sqrt{\sum_i e_i^2}$$

Typical contributors are robot absolute accuracy, TCP error, fixture locator tolerance, fixture-to-cell registration, part-to-part variation, and thermal drift. RSS assumes independent, roughly random errors, so it underestimates the error when contributions are correlated.

---

### Practical Example: Welding Cell

**Example**

A six-axis robot arc-welds a steel bracket assembly of three parts. The cell uses both a fixture and a gripper.

| Element | Category | Role |
| --- | --- | --- |
| Welding torch with wire feeder | Tool (process) | Performs the weld, defines the TCP at the wire tip |
| Collision-protection mount | Tool accessory | Protects the torch on contact |
| Welding fixture with locators and toggle clamps | Fixture | Locates the three parts to a 3-2-1 datum scheme and resists thermal distortion |
| Two-axis positioner | Part-orienting device | Rotates the fixture so welds are done in a favorable position |
| Parallel-jaw gripper on a second robot | Tool (gripper) | Loads parts into the fixture and unloads the finished assembly |
| Work object frame | Reference | Defined on the fixture's datum surfaces, so the weld program is fixture-relative |

Because the fixture carries the process and clamping loads, the robot carries only the torch, so its payload stays low and its stiffness is not a limiting factor. The loading gripper is a separate tool, because the loading task has different requirements from welding.

#### Calculation Script

```python
import math

G = 9.81  # m/s^2

def clamp_force_for_linear_load(process_force_n, mu, n_contacts, safety_factor=2.0):
    """Clamp normal force needed to resist a linear process force by friction."""
    return process_force_n * safety_factor / (mu * n_contacts)

def clamp_force_for_torque_load(torque_nm, mu, n_contacts, radius_m, safety_factor=2.0):
    """Clamp normal force needed to resist a torque by friction at an effective radius."""
    return torque_nm * safety_factor / (mu * n_contacts * radius_m)

def worst_case_stack(errors_mm):
    return sum(errors_mm)

def rss_stack(errors_mm):
    return math.sqrt(sum(e ** 2 for e in errors_mm))

# Deburring part held in a fixture: 60 N tangential process force,
# two clamp contacts, mu = 0.25 (assumed value; verify for actual surfaces)
f_lin = clamp_force_for_linear_load(60.0, 0.25, 2)
print(f"Clamp force for linear load: {f_lin:.1f} N per contact")

# Screwdriving reaction torque 4 N*m, three contacts at 25 mm radius, mu = 0.25
f_tq = clamp_force_for_torque_load(4.0, 0.25, 3, 0.025)
print(f"Clamp force for torque load: {f_tq:.1f} N per contact")

# Tolerance stack-up in mm (illustrative placeholders)
errors = {
    "robot absolute accuracy": 0.30,
    "TCP calibration": 0.15,
    "fixture locators": 0.05,
    "fixture-to-cell registration": 0.10,
    "part variation": 0.20,
}
vals = list(errors.values())
print(f"Worst-case stack: {worst_case_stack(vals):.2f} mm")
print(f"RSS stack: {rss_stack(vals):.2f} mm")
```

**Output**

```text
Clamp force for linear load: 240.0 N per contact
Clamp force for torque load: 42.7 N per contact
Worst-case stack: 0.80 mm
RSS stack: 0.43 mm
```

If the process needs better than the RSS result, the largest contributors, robot absolute accuracy and part variation, are the first candidates for improvement, for example by using vision-based or probe-based work object correction [Inference].

#### Defining a Work Object

The following sketch uses generic pseudo-syntax and not a specific vendor language. Command names and conventions differ between robot brands and software versions, so verify against the controller documentation.

```text
# Teach three points on the fixture datums using a calibrated pointer tool
pointer_tcp = define_tcp(tip_offset = [0, 0, 120])   # mm along flange Z
P1 = touch_point()   # origin on the primary datum
P2 = touch_point()   # point along the X direction
P3 = touch_point()   # point in the XY plane (positive Y side)

wobj_fixture = frame_from_three_points(P1, P2, P3)

# Program targets are then expressed relative to wobj_fixture
move_linear(target = [x, y, z, rx, ry, rz], frame = wobj_fixture, tool = torch_tcp)
```

The accuracy of the work object depends on the accuracy of the pointer's TCP, so the pointer should be calibrated first.

---

### Special Cases and Boundary Conditions

| Case | Why It Blurs the Distinction | How to Treat It |
| --- | --- | --- |
| Robot holding a part against a stationary grinder | Gripper performs workholding, and the process tool is stationary | Treat the gripper as a tool and the grinder as a process station with its own fixture-like reference |
| Tool stand or tool dock | Fixed in the cell but holds a tool | Classify as a cell fixture with a docking pose, not as workholding for parts |
| Positioner carrying the fixture | The fixture moves, but it is not on the robot | Treat the fixture as external, and coordinate the positioner axes as external axes |
| Robot-mounted fixture | A fixture mounted on the flange, such as a custom nest | It moves with the robot, so treat it as a tool for payload and TCP purposes, although functionally it is a fixture |
| Part-on-robot with a second robot processing it | One robot's gripper is the other robot's fixture | Define a relative frame between the robots and calibrate the cooperative motion |
| Dual-arm handover | Part is held by one gripper while the other re-grasps | Verify that the part pose is stable during the transfer |
| Soft or flexible workpieces | The part deforms under clamp or grip loads | Use distributed support such as vacuum tables, and verify with real parts |
| Pallet zero-point systems | A fixture interface that is also a quick-change | Treat as a fixture interface with its own repeatability specification |

---

### Safety Considerations

- **Clamp and gripper hazards**: pinch points, stored energy, and loss of holding force on power or air failure. Fail-safe designs such as spring-applied clamps or vacuum reservoirs reduce the risk.
- **Fixture hazards in a robot cell**: fixtures can create trapping or crushing zones between the robot and fixed structures, so clearances and the robot's motion envelope must be assessed.
- **Process hazards**: spatter, sparks, chips, and fumes affect fixtures, so fixtures need protection or cleaning access.
- **Collaborative applications**: the tool, the workpiece, and the fixture all belong to the risk assessment of the application, according to **ISO 10218** and, for collaborative operation, **ISO/TS 15066**. Later editions of ISO 10218 may incorporate parts of that content, so check the current editions [Inference].
- **Interlocks**: clamp status and part-present sensors should be wired into the cell logic, so the robot or process does not start when a part is not securely held.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Using the gripper as the only workholding for a high-force process | Part slips, poor quality, robot overload | Move the part into a fixture for the process |
| Clamping before locating | Part is forced into the wrong position | Seat the part against locators first, then clamp |
| Over-constraining with extra locators | Distortion and inconsistent part position | Follow the 3-2-1 principle and use adjustable supports for flexible parts |
| Not separating work object and TCP calibration | Errors are impossible to isolate | Calibrate the TCP first, then the work object |
| Ignoring fixture wear and debris | Drift in part position over time | Define inspection and cleaning intervals, and use locators that can be replaced |
| Forgetting part-presence and clamp-state feedback | Process starts with an unseated part | Add sensors and interlocks |
| Treating a fixture as part of robot payload or vice versa | Wrong payload data in the controller | Include only items mounted on the flange in the payload configuration |
| Fixtures that block the robot's tool access | Unreachable features, awkward wrist angles | Verify reach and tool orientation in simulation |
| Assuming friction coefficients | Under-clamped parts | Measure or test with actual surfaces and contamination |

---

### Conclusion

A **tool** moves with the robot, defines a TCP, and adds to payload. A **fixture** is fixed in the cell, defines the work object frame, and carries no robot payload. **Workholding** is the function of resisting handling and process loads, and either a gripper or a fixture can fulfill it. The right choice depends on process forces, accuracy, flexibility, cycle time, and robot capability, and many practical cells use both, with a gripper moving the part and a fixture providing the precision and stiffness. Keeping the three concepts distinct, and keeping the tool frame, work object frame, and part frame separately calibrated, makes cells easier to design, commission, maintain, and troubleshoot.

**Related Topics**

- Locating principles, datum schemes, and the 3-2-1 rule in depth
- Modular, adaptive, and reconfigurable fixture systems
- Pallet systems and zero-point clamping
- Welding fixtures and distortion control
- Positioners and external axes coordination
- Tool Center Point and work object calibration methods
- Tolerance stack-up and robot accuracy compensation
- Vision- and probe-based fixture offset correction
- Gripper finger design for part nests and handover
- Tool changers, tool stands, and docking stations
- Clamp types: toggle, pneumatic, hydraulic, and swing clamps
- Safety assessment of fixtures and clamps in robot cells