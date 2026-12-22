## ISO 8373 Robotics Vocabulary and VDI 2860 Handling Functions


### Purpose and Scope

Two documents are widely used to describe end effectors precisely:

- **ISO 8373** is the international robotics vocabulary. It fixes the meaning of terms such as *robot*, *manipulator*, *end-effector*, *mechanical interface*, and *tool centre point*.
- **VDI 2860** is a German guideline on assembly and handling technology. It classifies **handling functions** (storing, changing quantity, moving, securing, controlling) and gives a symbol system for drawing handling flowcharts.

ISO 8373 says what the parts of a robot system are called. VDI 2860 says what handling work is performed, independent of the machine doing it. Together they let an engineer break a task into functions and then assign each function to the manipulator, the end effector, or peripheral equipment.

**Key Points**

- ISO 8373 is an international vocabulary standard. VDI 2860 is a national (German) guideline, but its function taxonomy is widely taught in handling and automation courses.
- Normative wording, clause numbers, and edition dates change between revisions. The definitions below are paraphrased, so check the current edition text before quoting them in contracts or safety documents.
- Status of VDI 2860: publisher and standards-database records show earlier versions (1982 draft, later 1990 edition) as withdrawn. The guideline's concepts are still widely cited in textbooks and research literature, but it should be treated as a **legacy reference** rather than a current normative document. The exact withdrawal history of the 1990 edition should be confirmed with the publisher [Unverified].

### ISO 8373: Robotics Vocabulary

#### Scope and Editions

ISO 8373 defines terms used in robotics for industrial and service applications. It is maintained by ISO/TC 299 (Robotics). The first edition appeared in the 1990s, the second edition in 2012, and the third edition in 2021. The later editions broadened the scope beyond industrial robots to include service robots and related concepts. Confirm the edition in force with the ISO catalogue.

#### Terms Most Relevant to End Effectors

| Term | Paraphrased meaning | EOAT relevance |
| --- | --- | --- |
| **Robot** | A programmed, actuated mechanism with a degree of autonomy that performs locomotion, manipulation, or positioning. | The broad category that contains the manipulators EOAT is mounted on. |
| **Industrial robot** | An automatically controlled, reprogrammable, multipurpose manipulator, programmable in three or more axes, for automation applications in an industrial environment. | The typical host for EOAT. |
| **Manipulator** | A machine whose mechanism is usually a series of segments, jointed or sliding relative to one another, for grasping and moving objects. | Positions and orients the end effector. |
| **Robot system** | The robot (manipulator and controller), the end-effector, and any equipment, devices, or sensors the robot needs to perform its task. | Shows that the end effector is a component of the *system* even when it is not part of the manipulator itself. |
| **End-effector** | A device specifically designed for attachment to the mechanical interface so that the robot can perform its task. | The central term. A gripper, welding torch, or camera mounted at the interface is an end-effector. |
| **Gripper** | An end-effector designed for grasping. | A subtype of end-effector. |
| **Mechanical interface** | The surface or fitting at the end of the manipulator wrist to which the end-effector is attached. | Defines the physical and coordinate boundary between robot and tool. |
| **Mechanical interface coordinate system** | The coordinate frame fixed to the mechanical interface (the *flange frame*). | The root of the tool frame chain. |
| **Tool centre point (TCP)** | A point defined for a given application relative to the mechanical interface coordinate system. | The programmed working point of the tool. |
| **Tool coordinate system** | A coordinate frame attached to the tool, with its origin at the TCP. | The frame that program poses refer to. |
| **Base coordinate system** | A coordinate frame fixed to the robot base. | Reference for forward kinematics. |
| **Pose** | The combination of position and orientation. | The quantity the controller commands for the TCP. |
| **Payload / rated load** | The maximum load, including tooling, that the robot can carry at the mechanical interface under specified conditions. Wording differs between editions. | The end-effector mass counts against it. |
| **Joint / axis** | A joint connects two links. An axis is the direction of motion of a joint. | Wrist axes determine tool orientation freedom. |
| **Workspace** | The set of points the robot can reach. | Determined by the manipulator, and altered in practice by tool length. |
| **Singularity** | A configuration where the manipulator loses motion capability in some direction. | Tool orientation can drive the wrist toward singular configurations. |
| **Collaborative robot / collaborative operation** | A robot designed for direct interaction with a person in a defined shared workspace. | End effector geometry and force dominate the contact hazards. |
| **Protective stop, emergency stop** | Stop functions with defined safety meaning. | Affect what the tool does on stop (hold or release). |

**Key Points**

- ISO 8373 usually treats the end-effector as a device attached *to* the manipulator at the mechanical interface, not as part of the manipulator mechanism itself. For payload accounting, it counts as load on the robot, and for system definition, it belongs to the robot system. Confirm the exact wording in the current edition.
- The industry term **EOAT** (end-of-arm tooling) is a trade term and is not necessarily defined in ISO 8373. EOAT often refers to the whole tool assembly: adapter plate, tool changer, sensors, gripper, fingers, and dress pack [Inference].

#### The Frame Chain Defined by the Vocabulary

The TCP pose in the base frame is the flange pose, obtained from forward kinematics at joint vector $\mathbf{q}$, composed with the constant tool offset:

$${}^{B}T_{TCP} = {}^{B}T_{F}(\mathbf{q})\; {}^{F}T_{TCP}$$

Here ${}^{B}T_{F}(\mathbf{q})$ is the flange (mechanical interface) pose in the base frame, and ${}^{F}T_{TCP}$ is the fixed transform from the mechanical interface to the TCP. Replacing the end-effector changes ${}^{F}T_{TCP}$, so the TCP must be re-defined or loaded from a stored tool definition.

#### Related Standards That Share the Vocabulary

| Standard | Role |
| --- | --- |
| **ISO 9409-1** | Dimensions of plate-type mechanical interfaces (flanges) for manipulating industrial robots. |
| **ISO 9283** | Methods for specifying and testing manipulator performance characteristics such as pose accuracy and repeatability. |
| **ISO 14539** | Vocabulary and presentation of characteristics for object handling with grasp-type grippers. |
| **ISO 10218-1 / -2** | Safety requirements for industrial robots and robot systems. Revisions may incorporate collaborative-operation content that earlier lived in ISO/TS 15066, so confirm the current editions [Unverified]. |
| **ISO/TS 15066** | Collaborative robot safety guidance, including contact force and pressure considerations. |

### VDI 2860: Handling Technology Terminology

#### Origin and Status

The VDI (Verein Deutscher Ingenieure) guideline **VDI 2860**, titled *Montage- und Handhabungstechnik; Handhabungsfunktionen, Handhabungseinrichtungen; Begriffe, Definitionen, Symbole* (assembly and handling technology: handling functions, handling devices, terminology, definitions, and symbols), was developed for German manufacturing automation. Publisher records show a 1982 draft (replaced by a 1990 edition) and withdrawal entries for the guideline. Textbooks and papers still use its taxonomy, and research has proposed extended function symbols because the original set was seen as incomplete for describing some handling sequences. Treat VDI 2860 as a **conceptual framework** for describing handling tasks and verify availability and status before citing it as a normative requirement.

#### Definition of Handling

VDI 2860 defines **handling** (*Handhaben*) in essence as creating, deliberately changing, or temporarily maintaining a prescribed spatial arrangement of geometrically defined solid bodies in a reference coordinate system. The pose of a rigid body has six degrees of freedom, three for position and three for orientation:

$$\mathbf{x} = (x,\ y,\ z,\ \phi,\ \theta,\ \psi)$$

A handling task changes or holds this pose. That framing connects directly to the ISO 8373 notion of *pose* and to what a gripper must fix, which is the pose of the object relative to the mechanical interface.

#### Key Concepts

| Concept | Meaning |
| --- | --- |
| **Handling object (workpiece)** | The geometrically defined solid body being handled. |
| **Handling device (Handhabungseinrichtung)** | Equipment that performs handling, such as a manipulator, industrial robot, or simple pick-and-place unit. |
| **Handling function** | An elementary operation on the handling object, defined independently of the technical solution. |
| **Elementary function** | A function that cannot be meaningfully subdivided in the model. |
| **Compound function** | A combination of elementary functions. |
| **Handling sequence / flowchart** | An ordered chain of functions describing the whole task, drawn with function symbols. |
| **Degrees of freedom (handling device)** | The number of independent motions of the handling device. |

### The Five Handling Function Groups

VDI 2860 organizes handling functions into five groups. The group names are well established in the literature. The member lists below are representative and based on commonly taught tables. Exact membership, German wording, and symbols vary between sources, so verify against the guideline text [Unverified].

| Group | German name | Purpose | Representative functions |
| --- | --- | --- | --- |
| **Storing** | Speichern | Keep or accumulate objects in a defined arrangement. | Magazining (ordered storage), bunkering or bulk storage (unordered), buffering, holding |
| **Changing quantity** | Menge verändern | Change the number of objects in a flow. | Dividing, combining, branching, merging, dosing or allocating |
| **Moving** | Bewegen | Change the position and/or orientation of an object. | Rotating or orienting, shifting, positioning, ordering, conveying, feeding or passing on |
| **Securing** | Sichern | Hold an object in a defined pose against disturbing forces. | Holding, clamping, releasing |
| **Controlling** | Kontrollieren | Determine a state or property of an object or process. | Checking or testing, measuring, counting, comparing |

**Key Points**

- Handling functions describe *what happens to the object*, not *how the machine does it*. "Holding" is a function. A parallel jaw gripper, a vacuum cup, or a magnet are alternative solutions.
- In pick-and-place work, the manipulator mainly provides **Moving**, and the end effector mainly provides **Securing**. Controlling is usually shared between end-effector sensors and cell sensors.

### Mapping Handling Functions to End Effector Capabilities

| VDI group | Function | Typical end effector solution | Engineering implication |
| --- | --- | --- | --- |
| **Securing** | Holding / clamping | Mechanical gripper (force or form closure), vacuum cup, magnet, needle or adhesive gripper | Grip force, friction, safety factor, fail-safe behavior |
| **Securing** | Releasing | Jaw opening, blow-off pulse, magnet demagnetization | Release reliability, part ejection, residual adhesion |
| **Moving** | Rotating / orienting | Wrist-mounted rotary actuator, flip unit | Added mass, cabling, rotary union |
| **Moving** | Positioning | Compliant fingers, centering jaws, locating pins | Compensation of placement error |
| **Moving** | Shifting / conveying | Manipulator motion with the tool as payload | Payload, inertia, cycle time |
| **Storing** | Holding in reserve, buffering | Tool stand, magazine, multi-station carrier on the tool | Capacity, tool-changer cycle |
| **Changing quantity** | Dividing / singulating | Single-pick vacuum with double-pick detection, finger separators | Double-pick avoidance |
| **Changing quantity** | Combining / merging | Multi-gripper picking several items, then placing as a group | Pitch, zone control |
| **Controlling** | Checking presence | Jaw position sensor, vacuum switch, optical sensor | Signal interface and diagnostics |
| **Controlling** | Measuring | Force/torque sensor, touch probe, vision | Calibration and measurement uncertainty |
| **Controlling** | Counting | Vision counting, cycle counters on gripper | Data interface |

### Handling Flowchart Method

A handling flowchart describes the task as a chain of function symbols. A practical workflow is:

1. List the handling objects and their states (position, orientation, order, quantity).
2. Write the sequence of required state changes using the five function groups.
3. Assign each function to a resource: manipulator, end effector, peripheral, or sensor.
4. Derive end-effector requirements from the functions assigned to it.
5. Iterate when an assigned function cannot be fulfilled by the chosen resource.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 360" width="780" height="360" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="780" height="360" fill="#ffffff" stroke="#cccccc" />
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">VDI 2860 Function Groups Mapped to Resources (svg_diagram)</text>
<rect x="20" y="50" width="136" height="60" fill="#e0e0f0" stroke="#333366" stroke-width="2" />
<text x="88" y="76" text-anchor="middle" fill="#222222" font-weight="bold">Storing</text>
<text x="88" y="94" text-anchor="middle" fill="#555555">Speichern</text>
<rect x="172" y="50" width="136" height="60" fill="#e0e0f0" stroke="#333366" stroke-width="2" />
<text x="240" y="76" text-anchor="middle" fill="#222222" font-weight="bold">Changing quantity</text>
<text x="240" y="94" text-anchor="middle" fill="#555555">Menge verändern</text>
<rect x="324" y="50" width="136" height="60" fill="#e0e0f0" stroke="#333366" stroke-width="2" />
<text x="392" y="76" text-anchor="middle" fill="#222222" font-weight="bold">Moving</text>
<text x="392" y="94" text-anchor="middle" fill="#555555">Bewegen</text>
<rect x="476" y="50" width="136" height="60" fill="#e0e0f0" stroke="#333366" stroke-width="2" />
<text x="544" y="76" text-anchor="middle" fill="#222222" font-weight="bold">Securing</text>
<text x="544" y="94" text-anchor="middle" fill="#555555">Sichern</text>
<rect x="628" y="50" width="136" height="60" fill="#e0e0f0" stroke="#333366" stroke-width="2" />
<text x="696" y="76" text-anchor="middle" fill="#222222" font-weight="bold">Controlling</text>
<text x="696" y="94" text-anchor="middle" fill="#555555">Kontrollieren</text>
<line x1="88" y1="110" x2="88" y2="200" stroke="#444444" stroke-width="2" />
<line x1="240" y1="110" x2="240" y2="200" stroke="#444444" stroke-width="2" />
<line x1="392" y1="110" x2="392" y2="200" stroke="#444444" stroke-width="2" />
<line x1="544" y1="110" x2="544" y2="200" stroke="#444444" stroke-width="2" />
<line x1="696" y1="110" x2="696" y2="200" stroke="#444444" stroke-width="2" />
<rect x="20" y="200" width="136" height="60" fill="#f0e0c8" stroke="#664422" stroke-width="2" />
<text x="88" y="226" text-anchor="middle" fill="#222222">Magazine, tool</text>
<text x="88" y="244" text-anchor="middle" fill="#222222">stand, buffer</text>
<rect x="172" y="200" width="136" height="60" fill="#e8b0b0" stroke="#663333" stroke-width="2" />
<text x="240" y="226" text-anchor="middle" fill="#222222">Multi-gripper,</text>
<text x="240" y="244" text-anchor="middle" fill="#222222">separators</text>
<rect x="324" y="200" width="136" height="60" fill="#d9d9d9" stroke="#444444" stroke-width="2" />
<text x="392" y="226" text-anchor="middle" fill="#222222">Manipulator,</text>
<text x="392" y="244" text-anchor="middle" fill="#222222">rotary unit</text>
<rect x="476" y="200" width="136" height="60" fill="#e8b0b0" stroke="#663333" stroke-width="2" />
<text x="544" y="226" text-anchor="middle" fill="#222222">Gripper, cups,</text>
<text x="544" y="244" text-anchor="middle" fill="#222222">magnets</text>
<rect x="628" y="200" width="136" height="60" fill="#dceeff" stroke="#336699" stroke-width="2" />
<text x="696" y="226" text-anchor="middle" fill="#222222">Sensors, vision,</text>
<text x="696" y="244" text-anchor="middle" fill="#222222">F/T, probes</text>
<rect x="20" y="290" width="744" height="50" fill="#f4f4f4" stroke="#999999" />
<text x="30" y="311" fill="#222222">Top row: function groups (what happens to the object). Bottom row: typical resources (how it is done).</text>
<text x="30" y="329" fill="#222222">Pick-and-place: Moving is mainly the manipulator, Securing is mainly the end effector.</text>
</svg>

The relationship between the two documents and the design process:

```mermaid
flowchart TD
    TASK["Handling task: objects, states, constraints"] --> VDI["VDI 2860 view: decompose into handling functions"]
    VDI --> G1["Storing"]
    VDI --> G2["Changing quantity"]
    VDI --> G3["Moving"]
    VDI --> G4["Securing"]
    VDI --> G5["Controlling"]
    G3 --> MAN["Assign to manipulator"]
    G4 --> EE["Assign to end effector"]
    G5 --> SEN["Assign to sensors"]
    G1 --> PER["Assign to peripherals: magazines, tool stands"]
    G2 --> EE
    ISO["ISO 8373 view: robot system vocabulary"] --> MAN
    ISO --> EE
    ISO --> IFACE["Mechanical interface and TCP definitions"]
    EE --> IFACE
    IFACE --> REQ["EOAT requirements: payload, TCP, grip force, signals"]
    MAN --> REQ
    SEN --> REQ
    PER --> REQ
```

### Worked Example: Decomposing a Pick-and-Place Task

**Example**

A robot picks a part from a nest, checks that it is present in the gripper, transfers it, places it in a fixture, and releases it. The code records each step with its VDI 2860 function group, the performing resource, and the end-effector requirement it creates. It then summarizes how much of the task depends on the end effector.

```python
from collections import Counter
from dataclasses import dataclass


@dataclass(frozen=True)
class Step:
    group: str          # VDI 2860 function group
    function: str       # handling function
    performed_by: str   # resource assigned (ISO 8373 robot system element)
    requirement: str    # resulting end-effector or interface requirement


task = [
    Step("Moving", "Positioning (approach)", "Manipulator",
         "TCP defined in tool frame; finger opening > part size"),
    Step("Securing", "Holding (grasp)", "End effector (gripper)",
         "Clamping force with safety factor; fingertip friction"),
    Step("Controlling", "Checking (part present)", "End effector (sensor)",
         "Jaw position or vacuum switch signal to controller"),
    Step("Moving", "Shifting (transfer)", "Manipulator",
         "Tool plus part within rated payload at CoG offset"),
    Step("Moving", "Positioning (place)", "Manipulator",
         "TCP accuracy plus compliance for alignment"),
    Step("Securing", "Releasing", "End effector (gripper)",
         "Defined release state; blow-off or jaw opening"),
]

for i, s in enumerate(task, start=1):
    print(f"{i}. {s.group} | {s.function} | {s.performed_by}")

counts = Counter(s.group for s in task)
summary = ", ".join(f"{g}={n}" for g, n in counts.items())
print(f"Function count by group: {summary}")

ee_steps = [s for s in task if s.performed_by.startswith("End effector")]
print(f"Steps involving the end effector: {len(ee_steps)} of {len(task)}")

print("End-effector requirements:")
for s in ee_steps:
    print(f"- {s.requirement}")
```

**Output**



```
1. Moving | Positioning (approach) | Manipulator
2. Securing | Holding (grasp) | End effector (gripper)
3. Controlling | Checking (part present) | End effector (sensor)
4. Moving | Shifting (transfer) | Manipulator
5. Moving | Positioning (place) | Manipulator
6. Securing | Releasing | End effector (gripper)
Function count by group: Moving=3, Securing=2, Controlling=1
Steps involving the end effector: 3 of 6
End-effector requirements:
- Clamping force with safety factor; fingertip friction
- Jaw position or vacuum switch signal to controller
- Defined release state; blow-off or jaw opening
```

Interpretation:

- Half of the steps (Securing and Controlling) depend directly on the end effector, which makes the tool central to cycle reliability even though the manipulator performs most of the motion.
- The Moving steps still create end-effector requirements indirectly, through payload, CoG offset, and TCP definition. These appear in the manipulator-assigned rows above.
- The approach and place steps depend on the TCP defined under the ISO 8373 frame chain, so an incorrect tool offset breaks both.
- A different solution (for example vacuum instead of jaws) keeps the same function sequence and changes only the requirements attached to the Securing steps.

### Common Pitfalls

1. Treating *gripper*, *end effector*, and *EOAT* as identical. A gripper is one kind of end-effector, and EOAT often includes the whole tool assembly.
2. Quoting ISO 8373 definitions from memory or from an older edition in specifications. Wording and scope differ between editions.
3. Citing VDI 2860 as a currently valid normative requirement without checking its status.
4. Confusing the function (holding) with the solution (a parallel gripper). Writing requirements in terms of functions keeps alternatives open.
5. Forgetting that ISO 8373 treats the payload as including the tooling, so the end-effector mass must be budgeted against the rated load.
6. Defining the TCP relative to the wrong frame, or reusing a stored tool definition after the tool has been modified.
7. Assuming the five-group member lists are identical across textbooks and papers. Symbols and subfunction names differ between sources.

**Key Points**

- ISO 8373 gives the shared names for robot system parts and coordinate frames. VDI 2860 gives a function-oriented way to describe handling work.
- A good EOAT specification states functions (Securing, Controlling, and so on), the object properties, and the interface terms (mechanical interface, TCP, payload) in the vocabulary of both documents.
- Always verify edition, status, and exact definitions in the source documents before relying on them for compliance or contractual language.

**Conclusion**

ISO 8373 and VDI 2860 address different layers of the same engineering problem. ISO 8373 defines the robot system, the end-effector, the mechanical interface, and the frames used to program the tool. VDI 2860 describes what the system must do to the workpiece, classifying handling into storing, changing quantity, moving, securing, and controlling. Decomposing a task into those functions, assigning each to a resource, and expressing the resulting end-effector needs in ISO 8373 terms produces unambiguous, solution-neutral specifications that can be checked against datasheets and standards. Because editions and legacy status change over time, the definitions here should be treated as a study guide and confirmed against current source documents.

**Related Topics**

- ISO 8373 term families beyond end effectors: robot classification, service robots, and mobile manipulators
- ISO 9409-1 mechanical interface patterns and adapter plate design
- ISO 14539 gripper characteristics and datasheet presentation
- ISO 9283 performance criteria: pose accuracy and repeatability
- VDI 2860 function symbols and handling flowchart drawing
- VDI guidelines on grippers and handling devices, such as VDI 2740 [Unverified: confirm current status]
- Tool center point definition and calibration methods
- Payload, center of gravity, and load data configuration
- Mapping handling functions to gripper selection criteria
- ISO 10218 and ISO/TS 15066 requirements for end effector safety
- Computer-aided planning of handling systems using function models