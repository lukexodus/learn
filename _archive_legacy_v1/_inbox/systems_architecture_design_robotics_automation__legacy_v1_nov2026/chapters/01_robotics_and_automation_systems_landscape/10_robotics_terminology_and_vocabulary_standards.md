## Robotics Terminology and Vocabulary Standards


Robotics draws on mechanical engineering, electrical engineering, control theory, computer science, and safety engineering. Each discipline brought its own vocabulary, and the same word (for example "robot," "autonomy," "controller," or "safety") can carry different meanings in different communities. **Vocabulary standards** exist to fix these meanings so that specifications, contracts, safety assessments, and software interfaces are unambiguous. This reference covers the standards bodies and documents that define robotics terms, the core vocabulary itself, and the practical techniques for using terminology consistently in system architecture and design.

---

### Why Standardized Terminology Matters

**Key Points**

- **Contractual clarity**: Procurement specifications and acceptance tests reference defined terms (for example, "payload," "repeatability," "protective stop") that must mean the same thing to buyer and supplier.
- **Safety compliance**: Safety standards depend on precisely defined concepts such as "hazard," "risk," "protective stop," and "collaborative operation." Misinterpretation can invalidate a risk assessment.
- **Interoperability**: Software and hardware interfaces (for example, coordinate frame conventions and message definitions) require shared semantics.
- **Performance comparison**: Metrics such as accuracy, repeatability, and cycle time are only comparable if measured and defined the same way.
- **Regulatory and certification work**: Certification bodies assess conformance against standard-defined terms.
- **Team communication**: Cross-disciplinary teams (mechanical, controls, perception, safety, IT/OT) avoid rework when terms are defined once.

---

### Landscape of Standards Bodies

| Organization | Scope | Relevance to Terminology |
| --- | --- | --- |
| **ISO** (International Organization for Standardization), TC 299 Robotics | International robotics standards | Publishes ISO 8373 (robot vocabulary), ISO 10218 (industrial robot safety), ISO/TS 15066 (collaborative robots), ISO 13482 (personal care robots), ISO 18646 (performance of service robots) |
| **IEC** (International Electrotechnical Commission) | Electrical, electronic, and functional safety | IEC 61508 (functional safety), IEC 61131 (PLC programming), IEC 62061 (safety of machinery functional safety), IEC 61784/61158 (industrial networks), IEC 60050 (International Electrotechnical Vocabulary) |
| **ANSI / RIA** (Robotic Industries Association, now part of A3, the Association for Advancing Automation) | US robotics standards | Adopts ISO 10218 as ANSI/A3 R15.06 in the US; A3 publishes related technical reports |
| **IEEE** Robotics and Automation Society and standards committees | Ontologies, data models, and specific interface standards | IEEE 1872 (Ontologies for Robotics and Automation), IEEE 1873 (robot map data representation), IEEE 7000-series (ethics/transparency topics) |
| **CEN / CENELEC** | European standardization | EN versions of ISO/IEC standards, harmonized to the EU Machinery Directive and Machinery Regulation |
| **ASTM International** | Test methods and performance | ASTM F45 committee (robotics, automation, autonomous systems), ASTM F3200 (terminology for driverless automatic guided industrial vehicles) |
| **NIST** | Measurement science and test methods | Performance test methods for response robots, mobile manipulators, and AGV/AMR; autonomy level frameworks |
| **SAE International** | Mobility and vehicles | SAE J3016 (levels of driving automation), commonly cited for autonomy classification |
| **OMG** (Object Management Group) | Modeling and middleware | SysML, DDS (data distribution service), and robotics-specific specifications (for example, RoIS) |
| **ISA** (International Society of Automation) | Industrial automation | ISA-95 (enterprise-control integration), ISA-88 (batch control), ISA/IEC 62443 (industrial cybersecurity) |
| **VDI / VDMA** | German engineering associations | VDA 5050 (AGV/AMR fleet interface), OPC UA companion specifications for robotics (OPC 40010) |

Standard numbers, editions, and revision status change over time; verify the current edition before citing a standard in a specification. [Inference: exact edition years are omitted deliberately for this reason.]

---

### Foundational Standard: ISO 8373 (Robotics Vocabulary)

**ISO 8373** is the principal terminology standard for robotics. It defines robot-related terms so they can be applied consistently across the other ISO robotics standards. It has been revised several times, and later editions extended the scope beyond industrial robots to include service robots and expanded the vocabulary with modern concepts (for example, mobile platforms, robot classification by application domain, and autonomy-related terms).

#### Core Definitions (Paraphrased from ISO 8373 Concepts)

| Term | Meaning (Paraphrased) |
| --- | --- |
| **Robot** | An actuated mechanism programmable in two or more axes, with a degree of autonomy, moving within its environment to perform intended tasks. Autonomy here means the ability to perform tasks based on current state and sensing without human intervention. |
| **Robot system** | The robot together with its end-effectors and any equipment, devices, or sensors required for the robot to perform its task. |
| **Industrial robot** | A robot for industrial automation applications, typically an automatically controlled, reprogrammable manipulator programmable in three or more axes, fixed in place or mobile. |
| **Service robot** | A robot that performs useful tasks for humans or equipment, excluding industrial automation applications. Subdivided into personal service and professional service robots. |
| **Manipulator** | A machine whose mechanism consists of linked segments (links) able to grasp and move objects, typically in several degrees of freedom. |
| **End-effector** | A device attached to the robot's mechanical interface (wrist flange) so the robot can perform its task (for example, gripper, welding torch, tool). |
| **Mechanical interface** | The flange or coupling where the end-effector attaches to the manipulator. |
| **Actuator** | A power mechanism that converts electrical, hydraulic, or pneumatic energy into motion. |
| **Controller** | The set of logic, control, and power functions that governs the robot's mechanical structure and communicates with the environment. |
| **Autonomy** | The ability to perform intended tasks based on current state and sensing, without human intervention. |
| **Mobile robot** | A robot able to travel under its own control. |
| **Collaborative robot** | A robot designed for direct interaction with a human within a defined collaborative workspace. |
| **Teach pendant** | A handheld unit connected to the controller used to program or move the robot. |

The wording above is paraphrased for explanatory purposes and does not substitute for the normative text of the standard; consult the current ISO 8373 edition for authoritative definitions.

---

### Classification Vocabulary

#### By Application Domain

```mermaid
flowchart TD
    R[Robot] --> IR[Industrial Robot]
    R --> SR[Service Robot]
    SR --> PSR[Personal Service Robot]
    SR --> PRSR[Professional Service Robot]
    IR --> IR1[Articulated]
    IR --> IR2[SCARA]
    IR --> IR3[Delta / Parallel]
    IR --> IR4[Cartesian / Gantry]
    IR --> IR5[Cylindrical]
    PSR --> PSR1[Domestic e.g. Vacuum Robots]
    PSR --> PSR2[Entertainment and Education]
    PRSR --> PRSR1[Logistics / AMR / AGV]
    PRSR --> PRSR2[Medical / Surgical]
    PRSR --> PRSR3[Inspection / Field / Agriculture]
```

#### By Mechanical Structure (Kinematic Configuration)

| Class | Description | Typical Use |
| --- | --- | --- |
| **Articulated (revolute)** | Serial chain of rotary joints, typically 4-7 axes | Welding, painting, assembly, material handling |
| **SCARA** | Selective Compliance Assembly Robot Arm; rigid in Z, compliant in XY | High-speed planar assembly and pick-and-place |
| **Delta / Parallel** | Multiple parallel kinematic chains linking base and platform | Very high-speed packaging and sorting |
| **Cartesian / Gantry** | Linear axes along orthogonal directions | Large-volume handling, CNC-style motion, 3D printing |
| **Cylindrical / Spherical (polar)** | Rotary base plus prismatic/revolute combinations | Legacy and specialized applications |
| **Dual-arm / Humanoid** | Multiple manipulators, anthropomorphic form | Research, human-centered environments |
| **Legged** | Locomotion by discrete foot contacts | Rough terrain, inspection |
| **Wheeled / Tracked mobile base** | Ground locomotion by wheels or tracks | AMR/AGV, field robots |

#### By Mobility Terms

| Term | Definition (Common Usage) |
| --- | --- |
| **AGV** (Automated Guided Vehicle) | Vehicle that follows fixed guidance infrastructure (magnetic tape, wires, reflectors) with limited path flexibility |
| **AMR** (Autonomous Mobile Robot) | Mobile robot that navigates using onboard sensing and maps, replanning paths dynamically |
| **AGF** / **Driverless industrial truck** | Terminology used in some standards (for example ASTM F3200 and ISO 3691-4) for automated industrial vehicles |
| **UGV / UAV / USV / AUV** | Unmanned ground, aerial, surface, and autonomous underwater vehicles respectively |

The AGV/AMR boundary is not sharp; many vendors use the terms differently, and standards increasingly avoid the distinction in favor of describing capabilities directly. [Inference]

---

### Kinematics and Mechanics Vocabulary

| Term | Meaning |
| --- | --- |
| **Degrees of Freedom (DOF)** | Number of independent parameters needed to specify the configuration of a mechanism |
| **Axis** | A direction used to specify a robot motion in a linear or rotary mode |
| **Joint** | Connection between two links allowing relative motion (revolute or prismatic) |
| **Link** | Rigid body connecting joints |
| **Configuration space (C-space)** | Space of all possible joint configurations, $q \in \mathbb{R}^n$ |
| **Workspace** | Set of points reachable by the end-effector; often distinguished as *reachable* (any orientation not required) vs. *dexterous* (arbitrary orientation possible) |
| **Forward kinematics** | Mapping from joint coordinates to end-effector pose: $x = f(q)$ |
| **Inverse kinematics** | Finding joint coordinates $q$ that achieve a desired pose $x$ |
| **Jacobian** | Matrix relating joint velocities to end-effector velocities: $\dot{x} = J(q)\dot{q}$ |
| **Singularity** | Configuration where the Jacobian loses rank, causing loss of instantaneous motion capability in some direction |
| **Redundancy** | Having more DOF than the task requires, enabling secondary objectives |
| **TCP** (Tool Center Point) | Reference point on the tool used to define the robot's position and orientation |
| **Pose** | Combined position and orientation of a frame; in 3D, six parameters (three position, three orientation) |
| **Payload** | Maximum mass the robot can carry at the mechanical interface while meeting specified performance |

The forward kinematics relation and differential relation are commonly written as:

$$x = f(q), \qquad \dot{x} = J(q)\,\dot{q}, \qquad J(q) = \frac{\partial f(q)}{\partial q}$$

#### Coordinate Frame Vocabulary

| Frame | Description |
| --- | --- |
| **World / Global frame** | Fixed reference frame for the whole cell or environment |
| **Base frame** | Frame attached to the robot base |
| **Tool / TCP frame** | Frame attached to the tool tip |
| **Flange frame** | Frame at the mechanical interface |
| **Workpiece / User frame** | Frame defined relative to the part or fixture |
| **Sensor frame** | Frame attached to a sensor origin |

In software ecosystems, frame conventions are also standardized. For example, ROS uses REP-103 (units and coordinate conventions: meters, radians, seconds; right-handed frames; commonly x-forward, y-left, z-up for body frames) and REP-105 (mobile robot frame naming: `map`, `odom`, `base_link`).

---

### Performance and Accuracy Terminology (ISO 9283)

**ISO 9283** defines performance criteria and test methods for manipulating industrial robots. Common terms are frequently confused:

| Term | Definition (Paraphrased) | Common Confusion |
| --- | --- | --- |
| **Pose accuracy** | Difference between a commanded pose and the mean of the attained poses | Often called "absolute accuracy" |
| **Pose repeatability** | Closeness of agreement among attained poses after repeatedly approaching the same commanded pose | Typically much better than accuracy on industrial arms |
| **Path accuracy / repeatability** | Deviation of the actual path from the commanded path (and its variation across repetitions) | Distinct from point-to-point pose accuracy |
| **Resolution** | Smallest incremental movement the system can command or measure | Not the same as accuracy |
| **Cycle time** | Time to complete a defined task sequence | Depends on payload, path, and blending |
| **Settling time / overshoot** | Control-response metrics after a step command | Control-theory terms reused in robotics |

Repeatability is commonly quoted as a small value (for example, on the order of tens of micrometers to sub-millimeter on industrial arms), while absolute accuracy without calibration is usually notably worse. [Inference: actual values are model-dependent.]

**Key Points**

- **Repeatability ≠ accuracy.** A robot can repeat the same wrong position precisely. Applications with offline-programmed poses or CAD-driven paths require accuracy (achievable via calibration); teach-and-repeat applications primarily depend on repeatability.
- Always state the **test conditions** (payload, speed, temperature, pose location within workspace) when quoting performance figures.
- Mobile robot and service robot performance (for example, navigation and docking accuracy) follow different metrics, addressed by standards such as ISO 18646 and ASTM/NIST test methods.

---

### Autonomy and Control Vocabulary

#### Autonomy Levels

There is no single universal autonomy scale for all robots. Domain-specific frameworks include:

| Framework | Domain | Structure |
| --- | --- | --- |
| **SAE J3016** | On-road vehicles | Levels 0-5 of driving automation (no automation to full automation) |
| **ALFUS** (Autonomy Levels for Unmanned Systems, NIST) | Unmanned systems | Multi-dimensional: mission complexity, environmental complexity, human independence |
| **Sheridan-Verplank** | Human-automation interaction | Ten levels from full human control to full computer control |
| **ISO 8373 autonomy notion** | General robots | Defines autonomy but does not prescribe numeric levels |

#### Control-Related Terms

| Term | Meaning |
| --- | --- |
| **Open-loop control** | Commands issued without using feedback of the controlled variable |
| **Closed-loop (feedback) control** | Output is measured and compared with a reference to compute corrective action |
| **Setpoint / reference** | Desired value of a controlled variable |
| **Plant** | The physical system being controlled |
| **Compliance / Impedance / Admittance control** | Strategies that regulate the dynamic relationship between force and motion |
| **Teleoperation** | Human operator controls a remote robot in real time |
| **Supervisory control** | Human sets goals and monitors while the robot executes subtasks autonomously |
| **Shared control / Shared autonomy** | Human and automation jointly contribute to commands |
| **Trajectory** | Time-parameterized path |
| **Path** | Geometric curve without timing |
| **Motion primitive** | Reusable elementary motion building block |

**Path vs. trajectory** is a frequent source of error: a *path* specifies geometry only, while a *trajectory* adds timing (velocity and acceleration profile).

---

### Safety Terminology (ISO 10218, ISO/TS 15066, ISO 12100, ISO 13849)

Safety vocabulary is particularly critical because misusing a term can alter a compliance conclusion. Definitions are paraphrased.

| Term | Meaning |
| --- | --- |
| **Hazard** | Potential source of harm |
| **Risk** | Combination of the probability of occurrence of harm and the severity of that harm |
| **Risk assessment** | Overall process of risk analysis and risk evaluation |
| **Protective measure** | Means to reduce risk (inherently safe design, safeguarding, information for use) |
| **Safeguarding** | Protective measures using guards or protective devices |
| **Protective stop** | Type of interruption of operation that allows resumption after a protective-stop signal, without changing the program |
| **Emergency stop (E-stop)** | Function intended to avert arising or reduce existing hazards, initiated by a single human action |
| **Safety-rated function** | Function implemented with a specified integrity level (for example, PL or SIL) |
| **Performance Level (PL a-e)** | Discrete level of safety function reliability under ISO 13849-1 |
| **Safety Integrity Level (SIL 1-4)** | Discrete level of safety function integrity under IEC 61508 / IEC 62061 |
| **Category (B, 1-4)** | Architectural structure classification for safety-related control systems under ISO 13849-1 |
| **Restricted space / Safeguarded space / Maximum space** | Progressive definitions of the robot's operating envelope for safeguarding purposes |
| **Collaborative operation** | State in which a purposely designed robot system and an operator work within a collaborative workspace |
| **Collaborative workspace** | Space within the safeguarded space where robot and human can perform tasks concurrently |
| **Foreseeable misuse** | Use in a way not intended by the designer but which may result from readily predictable human behavior |
| **Safe torque off (STO)** | Drive-level safety function that removes torque-producing energy from a motor |

#### The Four Collaborative Operation Modes (ISO 10218 / ISO/TS 15066)

| Mode | Principle |
| --- | --- |
| **Safety-rated monitored stop** | Robot stops when a human enters the collaborative workspace and resumes automatically when the human leaves |
| **Hand guiding** | Operator directly guides the robot via a device near the end-effector |
| **Speed and separation monitoring** | Robot speed is adjusted according to distance between human and robot |
| **Power and force limiting** | Contact forces and pressures are limited to biomechanical thresholds |

**Key Points**

- "Collaborative robot" describes a robot *capability*, but safety compliance applies to the **complete application** (robot, tool, workpiece, environment). A collaborative robot holding a sharp tool may not be collaboration-safe.
- **Safety and security** are distinct: safety concerns harm from system malfunction or operation; security concerns protection against malicious action (addressed by ISA/IEC 62443).
- "Emergency stop" and "protective stop" are not interchangeable in specifications.

---

### Software and Systems Architecture Vocabulary

| Term | Meaning |
| --- | --- |
| **Node** | In ROS-style middleware, an executable process performing a computation |
| **Topic / Publisher / Subscriber** | Asynchronous many-to-many publish-subscribe communication channel |
| **Service** | Synchronous request-response interaction |
| **Action** | Long-running goal-oriented interaction with feedback and cancellation |
| **Middleware** | Software layer providing communication between components (for example, DDS) |
| **QoS (Quality of Service)** | Communication policies such as reliability, durability, deadline, and history |
| **Real-time (hard / firm / soft)** | Classes of timing guarantee; hard real-time requires that missing a deadline is treated as a system failure |
| **Determinism** | Property that identical inputs and states produce identical outputs within bounded time |
| **Jitter** | Variation in timing of periodic events |
| **Latency** | Delay between an input event and the corresponding output |
| **Behavior tree / State machine** | Structured task-level decision logic formalisms |
| **Digital twin** | Virtual representation of a physical asset synchronized with real-world data |
| **PLC** (Programmable Logic Controller) | Industrial computer for deterministic discrete and process control, commonly programmed per IEC 61131-3 |
| **HMI / SCADA** | Human-machine interface / Supervisory control and data acquisition |
| **OT / IT** | Operational technology (control systems) vs. information technology (enterprise systems) |
| **MES / ERP** | Manufacturing Execution System / Enterprise Resource Planning |
| **OPC UA** | Platform-independent, service-oriented industrial interoperability standard (IEC 62541) |
| **Fieldbus / Industrial Ethernet** | Deterministic industrial communication technologies (for example, EtherCAT, PROFINET, EtherNet/IP, CANopen) |

#### IEC 61131-3 Programming Languages

| Abbreviation | Language |
| --- | --- |
| **LD** | Ladder Diagram |
| **FBD** | Function Block Diagram |
| **ST** | Structured Text |
| **IL** | Instruction List (deprecated in newer editions) |
| **SFC** | Sequential Function Chart |

---

### Formal Ontologies: IEEE 1872 and the CORA Ontology

For machine-readable, unambiguous terminology, **IEEE 1872-2015** (Ontologies for Robotics and Automation) defines the **Core Ontology for Robotics and Automation (CORA)**, along with related extensions (for example, IEEE 1872.2 for autonomous robotics). An ontology formalizes concepts and their relationships so that software systems can reason about robot capabilities and tasks.

Typical ontology elements:

| Element | Role |
| --- | --- |
| **Class / Concept** | Category of entities (for example, `Robot`, `Sensor`, `Task`) |
| **Property / Relation** | Link between entities (for example, `hasPart`, `performs`) |
| **Instance / Individual** | Specific entity (for example, `arm_01`) |
| **Axiom** | Logical constraint on classes and relations |

**Example**

A minimal Turtle (RDF) fragment illustrating how terminology can be encoded for capability matching:

```turtle
@prefix ex: <http://example.org/robotics#> .
@prefix rdfs: <http://www.w3.org/2000/01/rdf-schema#> .

ex:Robot         a rdfs:Class .
ex:Manipulator   a rdfs:Class ; rdfs:subClassOf ex:Robot .
ex:EndEffector   a rdfs:Class .
ex:Task          a rdfs:Class .
ex:PickTask      a rdfs:Class ; rdfs:subClassOf ex:Task .

ex:hasEndEffector a rdfs:Property .
ex:canPerform     a rdfs:Property .

ex:arm01 a ex:Manipulator ;
         ex:hasEndEffector ex:gripper01 ;
         ex:canPerform ex:PickTask .
```

This encoding enables queries such as "which robots can perform a pick task?" to be answered against a shared vocabulary rather than by matching free-text labels.

---

### Units, Symbols, and Notation Conventions

| Quantity | SI Unit | Notes |
| --- | --- | --- |
| Length | meter (m) | Millimeters common in industrial arm specs |
| Angle | radian (rad) | Degrees common on pendants and datasheets; convert explicitly |
| Time | second (s) |  |
| Angular velocity | rad/s | RPM often used for motors |
| Force / Torque | N / N·m |  |
| Mass | kg |  |
| Power | W |  |

#### Common Mathematical Notation

| Symbol | Meaning |
| --- | --- |
| $q$ | Joint position vector |
| $\dot{q}, \ddot{q}$ | Joint velocity and acceleration |
| $x \in SE(3)$ | Rigid-body pose (position and orientation) |
| $R \in SO(3)$ | Rotation matrix |
| $T \in SE(3)$ | Homogeneous transformation matrix |
| $J(q)$ | Manipulator Jacobian |
| $\tau$ | Joint torque vector |
| $M(q)$, $C(q,\dot{q})$, $g(q)$ | Inertia matrix, Coriolis/centrifugal terms, gravity vector |

The manipulator equation of motion, expressed with this standard notation, is:

$$M(q)\,\ddot{q} + C(q,\dot{q})\,\dot{q} + g(q) = \tau$$

A homogeneous transform composes a rotation and translation:

$$T = \begin{bmatrix} R & p \\ 0 & 1 \end{bmatrix}, \quad R \in SO(3),\; p \in \mathbb{R}^3$$

**Key Points**

- Rotation representations (Euler angles, axis-angle, rotation matrices, quaternions) are frequent sources of confusion. **Euler angle conventions** (for example, ZYX vs. XYZ, intrinsic vs. extrinsic) vary between vendors, so specifications must state the convention explicitly.
- Vendor teach pendants often use different orientation conventions (for example, yaw-pitch-roll variants or vendor-specific angle sets); never assume equivalence across vendors.

---

### Common Terminology Pitfalls

| Pitfall | Clarification |
| --- | --- |
| "Robot" used for any automation | Under ISO 8373, a robot requires programmability in multiple axes and a degree of autonomy; a fixed-sequence pneumatic pick-and-place device may not qualify. |
| "Accuracy" vs. "Repeatability" | Distinct metrics (see ISO 9283 above). |
| "Real-time" as "fast" | Real-time means bounded, predictable timing, not necessarily high speed. |
| "Autonomous" vs. "Automatic" | Automatic systems follow predefined sequences; autonomous systems make decisions based on sensed state. |
| "Safe" applied to a component | Safety is a property of the complete application and risk assessment, not of a single component. |
| "Cobot" implies inherently safe | Application-level risk assessment is still required. |
| "AGV" vs. "AMR" | Vendor-dependent; describe navigation method and capabilities explicitly. |
| "Path" vs. "Trajectory" | Geometry only vs. geometry with timing. |
| "Simulation" vs. "Digital twin" | A simulation models behavior offline; a digital twin is synchronized with a real asset. |
| "Sensor fusion" vs. "Sensor redundancy" | Fusion combines complementary data for an estimate; redundancy duplicates sensing for fault tolerance. |
| Units mixing (deg/rad, mm/m) | Always state units in interface specifications and data schemas. |

---

### Practical Guidance: Building and Maintaining a Project Glossary

For architecture and design work, adopt a controlled vocabulary at the start of the project.

#### Recommended Process

1. **Identify authoritative sources**: ISO 8373 for robot concepts, ISO 10218 and ISO 12100 for safety terms, IEC/ISA standards for automation terms, and the relevant domain standard (ISO 13482, ISO 3691-4, ASTM F3200, and so on).
2. **Define project-specific terms**: Where standards are silent, define terms once with owner, definition, and example.
3. **Bind terms to artifacts**: Use the same terms in requirements, interface control documents, code identifiers, message definitions, and test procedures.
4. **Version and review**: Track the glossary in version control; review when standards or requirements change.
5. **Enforce with tooling**: Use linting, naming conventions, schema validation, and requirement templates.

#### Glossary Entry Template

**Example**

```yaml
- term: "Protective stop"
  category: safety
  source: "ISO 10218-1 / ISO 13850 (verify current edition)"
  definition: >
    Interruption of operation that allows resumption after a
    protective-stop signal without changing the program.
  distinguish_from: ["Emergency stop"]
  owners: ["safety_engineering"]
  used_in: ["SRS-SAFE-012", "ICD-ROBOT-CTRL", "TEST-PS-004"]
```

#### Encoding Units and Frames in Interfaces

**Example**

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Pose3D:
    """Pose expressed in a named reference frame.
    Units: position in meters, orientation as unit quaternion (x, y, z, w).
    Convention: right-handed frame, quaternion Hamilton convention.
    """
    frame_id: str
    x: float
    y: float
    z: float
    qx: float
    qy: float
    qz: float
    qw: float

def deg_to_rad(deg: float) -> float:
    import math
    return deg * math.pi / 180.0

# Making conventions explicit in the type prevents silent unit/frame errors.
target = Pose3D(frame_id="base_link", x=0.4, y=0.0, z=0.25,
                qx=0.0, qy=0.0, qz=0.0, qw=1.0)
print(target)
```

**Output**



```
Pose3D(frame_id='base_link', x=0.4, y=0.0, z=0.25, qx=0.0, qy=0.0, qz=0.0, qw=1.0)
```

---

### Standards Map: Which Standard Defines What

| Need | Primary Reference(s) |
| --- | --- |
| General robot terminology | ISO 8373 |
| Industrial robot safety requirements (robot and integration) | ISO 10218-1, ISO 10218-2 (US adoption: ANSI/A3 R15.06) |
| Collaborative operation technical specification | ISO/TS 15066 |
| Machinery safety principles and risk assessment | ISO 12100 |
| Safety-related control system performance levels | ISO 13849-1, ISO 13849-2 |
| Functional safety of electrical/electronic/programmable systems | IEC 61508, IEC 62061 |
| Personal care robot safety | ISO 13482 |
| Industrial truck / AGV safety | ISO 3691-4 |
| Robot performance criteria and test methods | ISO 9283 |
| Service robot performance | ISO 18646 series |
| Emergency stop function | ISO 13850 |
| PLC programming languages | IEC 61131-3 |
| Industrial cybersecurity | ISA/IEC 62443 |
| Enterprise-control system integration | ISA-95 / IEC 62264 |
| Ontologies for robotics and automation | IEEE 1872 |
| Driving automation levels | SAE J3016 |
| Coordinate conventions in ROS ecosystems | REP-103, REP-105 |
| AGV/AMR fleet-control interface | VDA 5050 |

Applicability, edition, and regional adoption vary; confirm with current standard catalogs and applicable regulations for the target market. Behavior of regulatory acceptance may vary by jurisdiction.

---

### Conclusion

Robotics terminology is not merely a matter of style: it underpins safety compliance, contractual clarity, performance evaluation, and interoperability across mechanical, electrical, software, and operational domains. Authoritative vocabularies such as ISO 8373 for robots, ISO 10218 / ISO 12100 / ISO 13849 for safety, ISO 9283 for performance, IEC 61131-3 for PLC programming, and IEEE 1872 for formal ontologies provide the foundation. Effective system architects adopt standard terms wherever they exist, define project-specific terms explicitly where they do not, bind terminology to requirements, interfaces, and code, and state units, frames, and conventions in every interface. Regularly verifying current standard editions ensures that terminology used in specifications remains accurate and defensible.

**Related Topics**

- ISO 10218 and Industrial Robot Safety Requirements
- ISO/TS 15066 and Collaborative Robot Operation
- Functional Safety Concepts (SIL, PL, Safety Categories)
- Robot Classification and Kinematic Configurations
- Coordinate Frames, Transforms, and Rotation Representations
- Robot Performance Metrics and ISO 9283 Test Methods
- Autonomy Level Frameworks (SAE J3016, ALFUS)
- IEC 61131-3 and PLC Programming Fundamentals
- OPC UA, VDA 5050, and Interoperability Standards
- ISA/IEC 62443 Industrial Cybersecurity
- Robotics Ontologies and Knowledge Representation (IEEE 1872)