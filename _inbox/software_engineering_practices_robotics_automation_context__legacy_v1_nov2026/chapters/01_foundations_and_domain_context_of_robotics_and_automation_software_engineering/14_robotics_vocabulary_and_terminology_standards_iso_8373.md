## Robotics Vocabulary and Terminology Standards


### Purpose and Scope

Robotics engineering draws on mechanics, electronics, control, computer science, and safety engineering, and each community historically used its own words for the same ideas. **ISO 8373** is the international standard that defines the vocabulary of robotics. It gives engineers, integrators, safety assessors, procurement teams, and software developers a shared set of defined terms so that requirements, specifications, and code documentation mean the same thing to every reader.

This reference covers the purpose and structure of ISO 8373, the core defined concepts (robot, manipulator, robot system, robot cell, coordinate systems, performance and safety terms), how the vocabulary relates to neighboring standards, and how to embed the terminology in software artifacts such as APIs, data models, and documentation. The edition history, numbering of terms, and exact definitions are edition-specific. Quotations and clause numbers should be verified against the current published edition. The definitions below are paraphrased summaries of the concepts, not reproductions of the standard's text.

**Key Points**

- ISO 8373 is a vocabulary standard: it defines terms, it does not prescribe designs or safety requirements.
- The current major edition (2021) reorganized and extended earlier editions (1994, 2012), and introduced or revised terms covering service robots, mobile platforms, and collaborative operation. [Unverified] Confirm edition year and scope against the published standard before citing it.
- The key definitional distinctions (robot vs robot system vs robot cell; industrial vs service robot; manipulator vs mobile platform) affect how safety and other standards apply.
- Consistent terminology in code, interface documents, and requirements reduces integration errors and audit friction.

---

### Part 1: Role of Terminology Standards

#### 1.1 Why Standard Vocabulary Matters

| Problem Without Standard Terms | Consequence |
| --- | --- |
| "Robot" used for a bare arm, a complete cell, or a software agent | Ambiguous scope of requirements and safety responsibility |
| "Payload", "load", "rated load" used interchangeably | Overloaded actuators, invalid performance comparisons |
| "Accuracy" and "repeatability" confused | Wrong equipment purchased for the task |
| "Emergency stop" vs "protective stop" vs "safety stop" | Incorrect safety architecture and validation gaps |
| Vendor-specific names for coordinate frames | Integration errors and mistaken calibration |

Standard vocabulary provides a common contractual and technical baseline: purchase specifications, risk assessments, test reports, and software interface documents can cite defined terms instead of redefining them.

#### 1.2 Vocabulary Standards vs Requirement Standards

- **Vocabulary standards** (ISO 8373) define words and concepts.
- **Requirement standards** (for example, the ISO 10218 series for industrial robot safety) use those words to state obligations.
- **Test and performance standards** (for example, ISO 9283) use defined terms to specify measurement methods.
- **Guidance and technical specifications** (for example, ISO/TS 15066 on collaborative operation) build on both.

---

### Part 2: The ISO Standards Landscape Around ISO 8373

```mermaid
flowchart TD
    V[ISO 8373: Vocabulary] --> S1[ISO 10218-1: Robot safety]
    V --> S2[ISO 10218-2: Robot system and integration safety]
    V --> S3[ISO 13482: Personal care robot safety]
    V --> P1[ISO 9283: Performance criteria and test methods]
    V --> M1[ISO 9787: Coordinate systems and motion nomenclature]
    V --> T1[ISO/TS 15066: Collaborative robots]
    V --> I1[ISO 11593 / ISO 9409: Interfaces and end-effector flanges]
    V --> M2[ISO 18646 series: Performance of service robots]
    V --> G1[ISO 12100: General machinery risk assessment principles]
```

| Standard | Topic | Relationship to Vocabulary |
| --- | --- | --- |
| ISO 8373 | Robotics vocabulary | Defines the core terms |
| ISO 10218-1 / -2 | Safety requirements for industrial robots and robot systems | Uses ISO 8373 terms for robot, robot system, cell, and operating modes |
| ISO/TS 15066 | Collaborative robot safety guidance | Uses collaborative operation terminology |
| ISO 9283 | Manipulating industrial robots: performance criteria and test methods | Defines measurable performance characteristics using defined terms |
| ISO 9787 | Coordinate systems and motion nomenclature | Defines frames and axis naming conventions |
| ISO 9409 | Mechanical interface (end-effector flange) | Common tool-mounting geometry |
| ISO 13482 | Safety for personal care robots | Applies to mobile servant, physical assistant, and person carrier robots |
| ISO 12100 | Machinery risk assessment and risk reduction | General principles applied to robots |
| IEC 61508 / ISO 13849-1 | Functional safety | Underpin safety-related control system design |
| ISO 18646 series | Performance criteria for service robots | Mobile and other service robot metrics |
| IEEE 1872 (ontologies for robotics and automation) and IEEE 1872.x | Formal ontologies | Machine-readable complement to prose vocabularies |

Part numbers, titles, and current edition status change over time and should be confirmed with the standards body before being cited in a deliverable.

---

### Part 3: Core Concepts Defined by ISO 8373

The following are concept summaries in the spirit of the standard's definitions.

#### 3.1 Robot and Related Entities

| Term | Concept Summary |
| --- | --- |
| **Robot** | A programmed actuated mechanism with some degree of autonomy that moves within its environment to perform intended tasks. Autonomy here means the ability to perform tasks based on current state and sensing without human intervention. |
| **Industrial robot** | A robot intended for use in industrial automation applications, whether fixed in place or mobile. |
| **Service robot** | A robot that performs useful tasks for humans or equipment, excluding industrial automation applications. Sub-categories are often distinguished as personal service and professional service. |
| **Robot system** | The robot (including its actuators and control), plus end-effectors and any additional axes or equipment, machinery, devices, and sensors that support the robot in performing its task. |
| **Robot cell / workcell** | A robot system together with associated equipment, guarding, and safeguarding arranged to perform a task. |
| **Robot application / robot task** | The specific use for which the robot system is deployed. |
| **Robotic device** | An actuated mechanism that fulfils some but not all characteristics of a robot (for example, lacking sufficient programmability or autonomy). |
| **Cobot / collaborative robot** | A robot designed for direct interaction with a human within a defined collaborative workspace; the term in the standard is anchored to the concept of collaborative operation rather than to hardware type alone. |
| **Intelligent robot** | A robot that performs tasks by sensing its environment and interacting with external sources, adapting its behavior. |
| **Robot swarm / multi-robot system** | Terms used for groups of cooperating robots, where covered by the edition. |

**Important distinction:** a "collaborative robot" is often loosely used to mean a robot arm with power-and-force limiting. In safety practice, collaboration is a property of the *application* (the robot system, tool, workpiece, and task) as validated by risk assessment, not of the arm in isolation.

#### 3.2 Mechanical Structure Terms

| Term | Concept Summary |
| --- | --- |
| **Manipulator** | A machine whose mechanism consists of a series of segments (links) jointed or sliding relative to one another, for the purpose of grasping and moving objects, usually in several degrees of freedom. |
| **Mobile platform** | An assembly of components enabling a robot to travel (wheels, legs, tracks, and so on). |
| **Mobile robot** | A robot able to travel under its own control. |
| **Mobile manipulator** | A mobile robot with a manipulator mounted on it. |
| **Link / segment** | A rigid body connecting joints. |
| **Joint** | A connection between links allowing relative motion (revolute or prismatic). |
| **Axis** | A direction used to specify a robot motion in a linear or rotary mode; in practice, an independently controllable degree of motion. |
| **Degrees of freedom (DOF)** | The number of independent motion variables of the mechanism. |
| **Kinematic chain** | A sequence of links and joints. Serial, parallel, and hybrid structures are distinguished. |
| **Wrist** | The set of joints near the end of the manipulator that orient the tool. |
| **End-effector** | A device designed for attachment to the mechanical interface to enable the robot to perform its task (gripper, welding torch, tool). |
| **Mechanical interface** | The surface where the end-effector attaches to the robot wrist. |
| **Actuator** | A power mechanism that converts electrical, hydraulic, or pneumatic energy into motion. |
| **Exoskeleton** | A wearable structure, often actuated, that augments or assists human movement (terminology sections for such devices have been expanded in recent editions). |

**Common robot arm classifications** (by the first three axes):

| Type | Joint Pattern | Typical Traits |
| --- | --- | --- |
| Articulated | RRR | Large workspace, flexible, common in industrial use |
| SCARA | RRP (with parallel-axis rotary joints) | Fast, compliant in horizontal plane, stiff vertically |
| Cartesian / gantry | PPP | Simple kinematics, high stiffness, large linear workspaces |
| Cylindrical | RPP | Radial reach with vertical travel |
| Delta / parallel | Closed-chain parallel links | Very high speed, lighter payloads |
| Dual-arm / humanoid | Multiple serial chains | Human-like manipulation |

The letters R and P stand for revolute and prismatic joints.

#### 3.3 Control and Programming Terms

| Term | Concept Summary |
| --- | --- |
| **Robot controller / control system** | The set of logic control and power functions that allows monitoring and control of the mechanical structure and communication with the environment. |
| **Program / robot program** | A set of instructions for motion and auxiliary functions defining the intended task. |
| **Teach pendant** | A handheld unit linked to the controller used to program or move the robot. |
| **Teaching / programming methods** | Terms such as lead-through, walk-through, teach-in, and offline programming distinguish how the program is created. |
| **Automatic mode** | Operating mode in which the robot executes its task program without operator intervention. |
| **Manual mode** | Operating mode in which the operator controls motion directly (often at reduced speed). |
| **Manual reduced speed / high speed** | Manual sub-modes with speed constraints; details are given in safety standards. |
| **Point-to-point (PTP) motion** | Motion where the endpoint matters and the path between endpoints is not controlled precisely. |
| **Continuous path (CP) motion** | Motion where the path between points is controlled, for example linear or circular interpolation. |
| **Trajectory** | Path with time law (positions as a function of time). |
| **Path** | The geometric locus traced, independent of timing. |
| **Waypoint / pose / target** | A specific position and orientation the robot should reach. |
| **Singularity** | A configuration where the manipulator loses one or more degrees of freedom of motion in the task space. |
| **Interpolation** | Computation of intermediate points between specified points. |
| **Override** | A speed scaling factor applied to programmed motion. |
| **Jogging** | Manual incremental motion by the operator. |
| **Homing / calibration** | Establishing a known reference position or correcting kinematic parameters. |

#### 3.4 Coordinate Systems and Frames

The vocabulary and ISO 9787 together define several named frames commonly used by robot controllers:

| Frame | Concept Summary |
| --- | --- |
| **Base coordinate system** | Fixed relative to the robot's base; the manipulator's reference frame. |
| **World coordinate system** | Fixed relative to the workcell or environment, allowing multiple robots to be related to a common frame. |
| **Mechanical interface coordinate system** | Attached to the mechanical interface (flange) of the wrist. |
| **Tool coordinate system (TCS)** | Attached to the tool; origin at the tool center point (TCP). |
| **Tool center point (TCP)** | The reference point of the tool used to define motion and positioning. |
| **Workpiece / object coordinate system (user frame)** | Attached to a fixture or workpiece. |
| **Joint coordinate system** | Coordinates expressed as joint angles or displacements. |
| **Task / Cartesian coordinate system** | Position and orientation of the tool relative to a reference frame. |

Naming varies by vendor: for example, a "user frame", "work object", and "base frame" may correspond to overlapping concepts under different names. Mapping vendor terms to standardized names is an integration task in its own right.

**Mapping example (conceptual):**

| ISO-style Concept | Vendor A Term | Vendor B Term | ROS Convention |
| --- | --- | --- | --- |
| Base coordinate system | Base | Base frame | `base_link` |
| Mechanical interface coordinate system | Flange | Tool0 | `flange` / `tool0` |
| Tool coordinate system | Tool | Tool data (TCP) | `tool0` or a `tcp` frame |
| World coordinate system | World | Wobj0 / world | `world` |
| Workpiece coordinate system | User frame | Work object | Custom, such as `workpiece` |

The vendor entries are illustrative and vary by product and version.

#### 3.5 Performance and Workspace Terms

| Term | Concept Summary |
| --- | --- |
| **Workspace / working space** | The set of points that the robot's reference point can reach. |
| **Maximum space** | The volume swept by all moving parts, including the end-effector and workpiece. |
| **Restricted space** | A portion of the maximum space limited by limiting devices to establish limits. |
| **Operating space** | The portion of the restricted space actually used while performing all motions commanded by the task program. |
| **Safeguarded space** | The space protected by safeguarding measures. |
| **Rated payload / rated load** | The maximum mass the robot can carry at rated speed and accuracy under specified conditions, including end-effector. |
| **Pose accuracy** | The difference between a commanded pose and the mean of the attained poses (a systematic error). |
| **Pose repeatability** | The closeness of agreement among attained poses for repeated commands to the same pose. |
| **Path accuracy / repeatability** | Analogous measures for continuous path following. |
| **Resolution** | The smallest incremental change the system can represent or execute. |
| **Settling time / stabilization time** | The time to reach and remain within a specified tolerance of the target. |
| **Maximum speed / rated speed** | Speed limits at joint or TCP level. |
| **Cycle time** | Time to complete a defined operation sequence. |
| **Reach** | Distance from the base axis to the furthest reachable point. |

**Accuracy vs repeatability (illustration):**

$$\text{Pose accuracy: } AP = \sqrt{(\bar{x}-x_c)^2 + (\bar{y}-y_c)^2 + (\bar{z}-z_c)^2}$$



$$\text{Pose repeatability: } RP = \bar{l} + 3 S_l,\quad \bar{l} = \frac{1}{n}\sum_{j=1}^{n} l_j,\quad l_j = \sqrt{(x_j-\bar{x})^2 + (y_j-\bar{y})^2 + (z_j-\bar{z})^2}$$

Here $(x_c,y_c,z_c)$ is the commanded position, $(x_j,y_j,z_j)$ the attained position on trial $j$, $(\bar x,\bar y,\bar z)$ the barycenter of attained positions, and $S_l$ the sample standard deviation of the $l_j$. These formulas follow the general structure of ISO 9283 position measures; test conditions (load, speed, temperature, number of cycles, measurement plane) are defined in that standard and should be read there.

A robot can be highly repeatable but inaccurate (offset cluster), which is why repeatability is often the more relevant figure for taught positions and accuracy for offline-programmed or vision-guided positions.

```python
import numpy as np

def pose_accuracy_repeatability(commanded: np.ndarray, attained: np.ndarray):
    """
    commanded: (3,) commanded position in metres
    attained:  (n, 3) attained positions in metres
    Returns (AP, RP) following the position-measure structure described above.
    """
    bary = attained.mean(axis=0)
    ap = np.linalg.norm(bary - commanded)
    l = np.linalg.norm(attained - bary, axis=1)
    rp = l.mean() + 3.0 * l.std(ddof=1)
    return ap, rp

cmd = np.array([0.500, 0.200, 0.300])
rng = np.random.default_rng(1)
att = cmd + np.array([0.0004, -0.0002, 0.0001]) + rng.normal(0, 5e-5, size=(30, 3))
print(pose_accuracy_repeatability(cmd, att))
```

**Output**



```
(approximately 4.6e-04, approximately 2.6e-04)
```

The printed values depend on the random draw and are approximate; run the script to obtain exact numbers.

#### 3.6 Safety-Related Terms

| Term | Concept Summary |
| --- | --- |
| **Safeguarding** | Protective measures using guards or protective devices to protect persons from hazards. |
| **Protective stop** | A type of interruption of operation that allows a cessation of motion for safeguarding purposes and retains the program logic to enable restart. |
| **Emergency stop** | A function intended to avert arising or reduce existing hazards to persons, machinery, or work in progress, initiated by a single human action. |
| **Enabling device** | A manually operated device (commonly three-position) that, when continuously actuated in one position only, allows hazardous functions. |
| **Safety-rated monitored stop** | A collaborative operation feature where motion stops while safety-rated monitoring is maintained. |
| **Hand guiding** | A collaborative operation in which an operator uses a hand-operated device to transmit motion commands to the robot. |
| **Speed and separation monitoring** | A collaborative method that maintains a protective separation distance between human and robot, varying speed accordingly. |
| **Power and force limiting** | A collaborative method that limits contact forces and pressures between robot and human to acceptable values. |
| **Collaborative workspace** | A space within the safeguarded space where a robot and a human can perform tasks concurrently. |
| **Protective separation distance** | The shortest permissible distance between a moving hazardous part and any human in the collaborative workspace. |
| **Limiting device** | A device that restricts the maximum space by stopping or causing to stop all robot motion. |
| **Safety-related control function** | A control function implemented by a safety-related part of the control system. |
| **Hazard / risk / harm** | Terms shared with ISO 12100. |
| **Intended use / reasonably foreseeable misuse** | Terms shared with general machinery safety practice. |

The stop-related terms above connect to stop categories in electrical machinery standards (for example, IEC 60204-1 stop categories 0, 1, and 2). Terminological differences among "protective stop", "emergency stop", and "safe stop" matter because each triggers different design and validation requirements.

#### 3.7 Mobile and Service Robot Terms

| Term | Concept Summary |
| --- | --- |
| **Mobile robot** | Robot able to travel under its own control. |
| **Wheeled / legged / tracked / aerial / underwater robot** | Categorization by locomotion or environment. |
| **Autonomous mobile robot (AMR)** | Mobile robot that navigates without fixed guidance infrastructure. [Unverified] Usage varies between vendors and standards bodies, so check whether the current ISO 8373 edition defines AMR versus related terms such as AGV. |
| **Automated guided vehicle (AGV)** | Mobile platform following defined paths, often with fixed guidance. |
| **Personal care robot** | Service robot that improves quality of life for individuals, excluding medical applications; subclasses include mobile servant, physical assistant, and person carrier robots (per ISO 13482 usage). |
| **Professional service robot** | Service robot used for a commercial task, usually operated by a trained operator. |
| **Autonomy levels** | Various taxonomies exist (for example, levels of autonomy frameworks). [Inference] Prefer the wording used in your specific standard edition and project contract. |

---

### Part 4: Autonomy, Programmability, and What Makes a Robot

A frequently misused set of distinctions:

```mermaid
flowchart TD
    A[Actuated mechanism] --> B{Programmable in two or more axes?}
    B -- No --> C[Machine or mechanism, not a robot]
    B -- Yes --> D{Some degree of autonomy?}
    D -- No --> E[Robotic device or teleoperated mechanism]
    D -- Yes --> F[Robot]
    F --> G{Intended application}
    G -- Industrial automation --> H[Industrial robot]
    G -- Other --> I[Service robot]
```

This decision structure is a simplified teaching aid, not a normative flowchart. The precise criteria (number of axes, programmability, degree of autonomy) differ between editions, and borderline cases such as single-axis devices, teleoperated manipulators, and software-only agents must be resolved against the definitions in the edition applicable to the project.

Notes:

- "Robot" in ISO 8373 refers to a physical actuated mechanism. Software agents (RPA "bots", chatbots) are not robots in this sense.
- Autonomy in the standard is task-level: performing tasks based on current state and sensing without human intervention, which does not imply artificial intelligence or general-purpose capability.
- Teleoperated systems remain robotic systems in many contexts when they meet other criteria, while the level of autonomy is what changes classification.

---

### Part 5: Using the Vocabulary in Software Engineering

#### 5.1 Terminology in Requirements and Design Documents

- Define a **project glossary** that references ISO 8373 terms by name and edition, and add project-specific terms explicitly.
- Prefer terms of the standard in requirements ("The robot system shall stop within X ms after a protective stop input") over ambiguous phrases ("The machine shall halt quickly").
- Include a **terminology mapping table** for vendor terms, ROS names, and internal names.
- Avoid using safety terms casually in code comments and logs; "emergency stop" and "protective stop" have distinct meanings and validation consequences.

#### 5.2 Terminology in APIs and Data Models

Use precise names for API elements so that they carry standardized meanings.

```python
from dataclasses import dataclass
from enum import Enum

class OperatingMode(Enum):
    MANUAL_REDUCED_SPEED = "manual_reduced_speed"
    MANUAL_HIGH_SPEED = "manual_high_speed"
    AUTOMATIC = "automatic"

class StopType(Enum):
    PROTECTIVE_STOP = "protective_stop"
    EMERGENCY_STOP = "emergency_stop"
    SAFETY_RATED_MONITORED_STOP = "safety_rated_monitored_stop"

@dataclass(frozen=True)
class PoseRepeatability:
    value_m: float          # metres
    test_reference: str     # e.g. "ISO 9283 pose repeatability, rated load, rated speed"

@dataclass(frozen=True)
class ToolCenterPoint:
    frame_name: str         # frame in which the TCP offset is expressed
    x_m: float
    y_m: float
    z_m: float
    rx_rad: float
    ry_rad: float
    rz_rad: float

@dataclass(frozen=True)
class RobotStatus:
    mode: OperatingMode
    protective_stop_active: bool
    emergency_stop_active: bool
    powered: bool
    program_running: bool
```

Software design observations:

- Keep **status semantics distinct**: `protective_stop_active` and `emergency_stop_active` are separate signals rather than a single `stopped` flag.
- Carry the **unit and frame** with every geometric value.
- Do not let software state names imply safety guarantees that only certified safety hardware can provide (for example, naming a software flag `safe_state` when it is derived from non-safety logic).

#### 5.3 Controlled Vocabulary in Machine-Readable Form

Machine-readable representations reduce ambiguity in tools and interfaces.

- **Enumerations and schemas:** JSON Schema, Protocol Buffers, or ROS 2 message definitions with documented fields.
- **Ontologies:** IEEE 1872 (Core Ontology for Robotics and Automation) and related standards provide formal concept models. Ontology alignment is useful for data exchange, semantic search, and knowledge-based planning.
- **OPC UA companion specifications:** OPC UA for Robotics defines an information model with standardized nodes for motion devices, controllers, and safety states; terminology alignment with ISO vocabulary is a design goal, but specific mapping should be verified against the companion specification version in use.

```json
{
  "robot_system": {
    "id": "cell-03",
    "robot": {
      "type": "industrial_robot",
      "kinematics": "articulated",
      "axes": 6,
      "rated_payload_kg": 10.0,
      "reach_m": 1.3
    },
    "end_effector": {
      "type": "parallel_gripper",
      "mass_kg": 1.2,
      "tcp": { "frame": "flange", "xyz_m": [0.0, 0.0, 0.15], "rpy_rad": [0.0, 0.0, 0.0] }
    },
    "operating_mode": "automatic",
    "collaborative_operation": "none"
  }
}
```

The example values are illustrative. Field names should be aligned with the interface control document of the actual project.

#### 5.4 Terminology and ROS 2 Conventions

| ISO-style Concept | Common ROS 2 Mapping | Caveat |
| --- | --- | --- |
| Joint coordinate values | `sensor_msgs/JointState` | Units are SI (rad or m); vendor conventions may differ |
| Tool center point | Frame in the `tf2` tree | ROS has no built-in TCP concept, so define a frame and document it |
| End-effector | Link in URDF | May include multiple frames for approach and contact |
| Trajectory | `trajectory_msgs/JointTrajectory` | Includes time from start; path alone is not represented |
| Robot system / cell | Launch composition / URDF plus workcell description | No single object; model explicitly |
| Emergency stop | Not standardized in ROS messaging | Must be implemented in safety hardware; ROS topics are not safety-rated |
| Operating modes | Custom interfaces or lifecycle-node states | Lifecycle states are software lifecycle, not robot operating modes |

The last two rows highlight a frequent category error: ROS 2 lifecycle states (unconfigured, inactive, active, finalized) describe node software state and must not be conflated with the robot's operating modes as defined in safety standards.

#### 5.5 Glossary-Driven Documentation Workflow

```mermaid
flowchart LR
    A[Adopt ISO 8373 edition] --> B[Create project glossary]
    B --> C[Map vendor and ROS terms]
    C --> D[Apply terms in requirements and ICDs]
    D --> E[Encode in schemas and enums]
    E --> F[Review in design and safety assessments]
    F --> G[Update glossary on change]
    G --> C
```

Practical steps:

1. Record the edition of ISO 8373 in use and the date checked.
2. Create a project glossary that lists each term, its definition source, and any project-specific refinement.
3. Build a mapping table between standard terms, vendor manuals, and internal naming.
4. Add automated checks (for example, linting documentation or requirement text for banned ambiguous words) where feasible.
5. Review terminology consistency at design reviews and safety reviews.

---

### Part 6: Common Terminology Pitfalls

| Pitfall | Why It Matters | Recommended Practice |
| --- | --- | --- |
| Using "robot" for the entire cell | Safety responsibility and validation apply to the robot system, not just the arm | Say "robot", "robot system", or "robot cell" as appropriate |
| Treating "collaborative robot" as a hardware label | Collaboration is validated at the application level | Say "collaborative operation" or "collaborative application" and reference the risk assessment |
| Confusing accuracy with repeatability | Different tasks depend on different properties | State which measure, under what load and speed |
| Quoting payload without end-effector mass | Rated load usually includes the end-effector | State the load definition and center of gravity offsets |
| Mixing up TCP and flange | Motion offsets and calibration errors | Define frames explicitly and document offsets |
| Saying "e-stop" for any stop | Different stop functions have different design requirements | Use precise terms: emergency stop, protective stop, and so on |
| Assuming vendor "safe" features equal certified safety functions | Not all features are safety-rated | Check the performance level or SIL and validation evidence |
| Conflating "autonomous" with "AI-driven" | Autonomy in standards is about task execution without intervention | Describe the specific capabilities (sensing, planning) |
| Using outdated edition definitions | Edition changes may alter scope or definitions | Track edition and revalidate at update time |
| Translating terms informally | Multilingual projects can drift | Use the official parallel-language terms where available |

---

### Part 7: Edition Management and Conformance Practices

- **Track editions:** Standards are revised periodically. Record the exact edition (year and any amendments) referenced in contracts, safety files, and software documentation.
- **Impact analysis on revision:** when a new edition is published, compare changed terms and reassess documents, APIs, and training materials that used them. Changes can include revised definitions, new entries, or terms moved to other standards.
- **Access:** ISO standards are copyrighted and obtained from ISO or national standards bodies. ISO also provides an Online Browsing Platform where terminology entries can be viewed; availability and scope depend on the current platform. Copying long passages into project documents can violate licensing terms, so paraphrase and cite instead.
- **Regional adoption:** ISO standards are often adopted as national or regional standards (for example, EN ISO or ANSI/RIA equivalents), sometimes with modifications. In the United States, ANSI/A3 R15.06 adopts the ISO 10218 series; consult the current published adoption for exact alignment. [Unverified] Confirm current adoption status and edition mapping.
- **Legal status:** ISO standards are generally voluntary unless referenced by regulation or contract. In some jurisdictions, harmonized standards give presumption of conformity with legislation (for example, machinery regulations in the European Union); the details depend on the current legal framework.

---

### Part 8: Worked Example: Writing a Terminology-Clean Requirement Set

**Scenario:** A pick-and-place cell with a six-axis articulated robot, a parallel gripper, a light curtain guarding the entry, and a manual teach mode.

**Ambiguous draft:**

1. The robot shall stop immediately when someone enters the area.
2. The cobot shall work next to operators.
3. The arm shall be accurate to 0.1 mm.

**Terminology-clean rewrite:**

1. When the safeguarding device at the cell entrance (light curtain) detects intrusion during automatic mode, the robot system shall initiate a protective stop, and motion shall cease within the stopping time and distance validated in the risk assessment.
2. Collaborative operation, if applicable, shall be defined per application (methods used, collaborative workspace boundaries, and protective separation distance) and validated against the applicable safety requirements.
3. The pose repeatability of the robot, measured per the ISO 9283 method at rated load and rated speed, shall not exceed 0.1 mm. [The pose accuracy requirement, if any, shall be stated separately.]

The rewrite identifies the operating mode, stop type, safeguarding device, and measurement method, which turns each sentence into something testable and assessable.

---

### Part 9: Summary Cheat Sheet

| Question | Term to Use |
| --- | --- |
| The whole arm plus controller | Robot (including manipulator and control system) |
| Robot with gripper, feeders, sensors, and guarding | Robot system or robot cell (depending on scope) |
| Point that defines tool position | Tool center point (TCP) |
| Where the tool mounts | Mechanical interface |
| How closely the robot returns to the same pose | Pose repeatability |
| How close to the commanded pose it lands on average | Pose accuracy |
| Motion where the path is controlled | Continuous path motion |
| Motion where only the endpoints matter | Point-to-point motion |
| Volume the robot can reach | Workspace |
| Volume including all moving parts | Maximum space |
| Volume actually used by the program | Operating space |
| Stop that keeps program logic for restart | Protective stop |
| Stop initiated by a single human action to avert hazards | Emergency stop |
| Robot for non-industrial automation tasks | Service robot |
| Robot for industrial automation tasks | Industrial robot |

---

### Conclusion

ISO 8373 provides the shared language on which robotic safety, performance testing, integration, and software interface design are built. Its value for software engineers lies less in memorizing definitions than in applying them consistently: naming states and modes accurately, separating the concepts of robot, robot system, and cell, distinguishing accuracy from repeatability, and treating safety terms as carrying formal consequences. Tracking the edition, maintaining a project glossary with mapping to vendor and ROS terminology, and encoding terms in schemas and enumerations make requirements testable and reduce integration risk. Always verify definitions and clause references against the current published edition before citing them in formal deliverables.

**Related Topics**

- ISO 10218-1 and ISO 10218-2 safety requirements for industrial robots and robot systems
- ISO/TS 15066 and collaborative operation methods
- ISO 9283 performance test procedures and measurement setups
- ISO 9787 coordinate systems and axis nomenclature
- ISO 13482 and service robot safety
- ISO 12100 risk assessment and risk reduction
- IEEE 1872 robotics ontologies and semantic interoperability
- OPC UA for Robotics information model
- Robot description formats (URDF, SDF) and terminology alignment
- Building and maintaining project glossaries and interface control documents