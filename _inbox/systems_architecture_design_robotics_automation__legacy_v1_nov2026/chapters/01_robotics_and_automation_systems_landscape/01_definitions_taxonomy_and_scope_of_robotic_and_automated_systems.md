## Definitions, Taxonomy and Scope of Robotic and Automated Systems


### Purpose and Framing

Before designing any robotic or automated system, an architect must answer three foundational questions: *What exactly is being built?* (definition), *What kind of thing is it relative to other systems?* (taxonomy), and *Where do its responsibilities begin and end?* (scope). Ambiguity here propagates into requirements, safety analysis, interface contracts, and procurement. This reference consolidates the standard definitions, classification schemes, and scoping boundaries used in industrial, service, and field robotics and automation engineering.

**Key Points**

- "Robot" and "automation" are overlapping but distinct concepts; a system can be automated without being a robot, and a robot can be teleoperated without being automated.
- Multiple standards bodies (ISO, IEEE, RIA/A3, IFR) define terms slightly differently; architects should cite a specific standard when writing requirements.
- Taxonomies are multi-axial: a single system is classified simultaneously by morphology, application domain, autonomy level, mobility, and control architecture.
- Scope definition includes physical boundaries, functional boundaries, lifecycle boundaries, and the human-system boundary.

---

### 1. Core Definitions

#### 1.1 Robot

The most widely cited normative definition is from **ISO 8373** (Robotics vocabulary). In its current edition, a robot is a *programmed actuated mechanism with a degree of autonomy to perform locomotion, manipulation or positioning*. Key elements of this definition:

| Element | Meaning |
| --- | --- |
| Programmed | Behavior is specified by software/configuration, not fixed purely by mechanical design |
| Actuated mechanism | Contains motors, hydraulics, pneumatics, or other actuators producing motion |
| Degree of autonomy | Some capacity to act without continuous human intervention |
| Locomotion / manipulation / positioning | Task categories: moving the base, moving objects, or moving a tool/end effector |

Earlier editions defined an *industrial robot* as an "automatically controlled, reprogrammable, multipurpose manipulator, programmable in three or more axes." This phrase remains common in industrial contexts and safety standards.

A pragmatic engineering definition, often called the **sense-plan-act** definition, characterizes a robot as a system that:

1. **Senses** its environment or its own state,
2. **Computes** decisions (plans) based on that information, and
3. **Acts** on the physical world through actuators.

#### 1.2 Automation

**Automation** is the use of control systems and information technologies to reduce or eliminate human intervention in the operation of a process, machine, or service. Automation does not require mechanical motion by a manipulator; examples include thermostat control, PLC-sequenced conveyors, and automated trading.

#### 1.3 Related Terms

| Term | Definition |
| --- | --- |
| **Automated system** | A system whose operation is governed by predefined logic with limited or no human involvement during execution |
| **Autonomous system** | A system that makes and executes decisions in uncertain or unstructured conditions, adapting behavior to sensed context |
| **Mechatronics** | Integrated design of mechanical, electronic, control, and software components |
| **Cyber-physical system (CPS)** | Tight integration of computation, networking, and physical processes with feedback loops |
| **Manipulator** | A mechanism of linked segments (links and joints) intended to grasp or move objects |
| **End effector** | The tool or gripper attached to the wrist/flange of a manipulator |
| **Cobot (collaborative robot)** | A robot designed for direct interaction with humans in a defined collaborative workspace (see ISO 10218 and ISO/TS 15066) |
| **Teleoperation** | Human-controlled remote operation of a machine; the operator closes the decision loop |
| **Mobile robot** | A robot able to travel under its own control (wheeled, legged, tracked, aerial, aquatic) |
| **Hard automation** | Fixed-sequence automation with dedicated tooling, high throughput, low flexibility |
| **Soft (flexible) automation** | Reprogrammable automation supporting product variety |
| **Degrees of freedom (DoF)** | Number of independent parameters defining a mechanism's configuration |
| **Payload** | Maximum mass a robot can carry at its end effector while meeting performance specifications |
| **Repeatability vs. accuracy** | Repeatability: variation returning to the same commanded pose; accuracy: deviation between commanded and actual pose |

#### 1.4 Distinguishing Robots from Non-Robotic Automation

**Example**

| System | Automated? | Robot? | Rationale |
| --- | --- | --- | --- |
| Dishwasher | Yes | No | Fixed cycle logic, no manipulation/locomotion mechanism reprogrammable for varied tasks |
| CNC machining center | Yes | Generally classified as machine tool | Programmed motion, but typically categorized under machine tools rather than robots [Inference: boundary is convention-dependent] |
| 6-axis welding arm | Yes | Yes | Reprogrammable multi-axis manipulator |
| Teleoperated bomb-disposal vehicle | No (operator in loop) | Often yes | Actuated mobile mechanism; autonomy level low |
| Warehouse AMR fleet | Yes | Yes | Mobile, sensing, planning, actuating |
| Robotic Process Automation (RPA) software bot | Yes | No (physical sense) | "Robot" used metaphorically; no physical actuation |

---

### 2. Taxonomy of Robotic and Automated Systems

Classification is inherently **multi-dimensional**. No single tree captures all systems, so architects use several orthogonal axes.

```mermaid
flowchart TD
    A[Robotic and Automated Systems] --> B[By Application Domain]
    A --> C[By Morphology / Kinematics]
    A --> D[By Mobility]
    A --> E[By Autonomy Level]
    A --> F[By Human Interaction Mode]
    A --> G[By Control Architecture]
    B --> B1[Industrial]
    B --> B2[Service]
    B --> B3[Field / Hazardous]
    B --> B4[Medical]
    C --> C1[Serial Articulated]
    C --> C2[SCARA]
    C --> C3[Delta / Parallel]
    C --> C4[Cartesian / Gantry]
    C --> C5[Humanoid / Legged]
    D --> D1[Fixed-base]
    D --> D2[Wheeled / Tracked]
    D --> D3[Legged]
    D --> D4[Aerial]
    D --> D5[Underwater / Surface]
    E --> E1[Manual / Teleoperated]
    E --> E2[Supervised]
    E --> E3[Semi-autonomous]
    E --> E4[Fully autonomous]
    F --> F1[Segregated]
    F --> F2[Coexisting]
    F --> F3[Collaborative]
    G --> G1[Centralized]
    G --> G2[Hierarchical]
    G --> G3[Distributed / Swarm]
    G --> G4[Behavior-based / Hybrid]
```

#### 2.1 By Application Domain

**Industrial robots** operate in manufacturing settings: welding, painting, assembly, material handling, palletizing, machine tending, and inspection. They are typically fixed-base manipulators in structured cells.

**Service robots** perform useful tasks for humans or equipment excluding industrial automation applications (per the ISO 8373 framing). Subclasses:

- **Professional service robots**: logistics AMRs, agricultural robots, inspection robots, surgical systems, construction robots, cleaning robots in commercial spaces.
- **Personal/domestic service robots**: robotic vacuums, lawn mowers, companion and educational robots.

**Field and hazardous-environment robots**: space, subsea, nuclear decommissioning, mining, disaster response, and military systems.

**Medical and rehabilitation robots**: surgical assistants, exoskeletons, prosthetics, patient-transfer aids.

#### 2.2 By Morphology and Kinematic Structure (Manipulators)

| Type | Structure | Typical Strengths | Typical Applications |
| --- | --- | --- | --- |
| **Articulated (serial revolute)** | Chain of rotary joints, commonly 4–7 axes | Large workspace, high dexterity | Welding, painting, assembly |
| **SCARA** | Selective Compliance Assembly Robot Arm: two parallel rotary joints plus vertical linear axis | High speed and planar compliance | Pick-and-place, electronics assembly |
| **Delta (parallel)** | Parallel arms linked to a common end platform | Very high speed, low moving mass | Packaging, food sorting |
| **Cartesian / Gantry** | Three orthogonal linear axes | High rigidity, simple kinematics, scalable stroke | CNC-like handling, 3D printing, palletizing |
| **Cylindrical / Polar** | Rotary base with linear extension | Simple, legacy designs | Legacy machine loading |
| **Dual-arm / Humanoid** | Two arms, torso, possibly legs | Human-environment compatibility | Research, flexible assembly, service |

The **forward kinematics** of a serial manipulator map joint variables $\mathbf{q}$ to end-effector pose:

$$T_{0}^{n}(\mathbf{q}) = \prod_{i=1}^{n} A_i(q_i)$$

where $A_i(q_i)$ is the homogeneous transformation of joint $i$ (for example, via Denavit–Hartenberg parameters).

#### 2.3 By Mobility

| Category | Examples | Architectural Implications |
| --- | --- | --- |
| **Fixed-base** | Industrial arms, gantries | Simple localization; workcell integration dominates |
| **Wheeled/tracked** | AGVs, AMRs, rovers | Navigation, localization, fleet management |
| **Legged** | Quadrupeds, bipeds | Complex balance control, high compute demands |
| **Aerial (UAV)** | Multirotors, fixed-wing | Regulatory, energy, and payload constraints |
| **Aquatic** | ROVs, AUVs, surface vessels | Communication limits, pressure/waterproofing |
| **Mobile manipulators** | Arm on mobile base | Coupled navigation and manipulation planning |

**AGV vs. AMR**: An *Automated Guided Vehicle* follows fixed infrastructure-based guidance (magnetic tape, wires, reflectors), whereas an *Autonomous Mobile Robot* localizes and plans paths using onboard sensing and maps, adapting to obstacles dynamically.

#### 2.4 By Level of Autonomy

There is no single universally adopted scale across all robotics domains; several frameworks exist. A commonly used conceptual ladder:

| Level | Description | Human Role |
| --- | --- | --- |
| 0 | Manual / direct teleoperation | Operator controls all actions |
| 1 | Assisted teleoperation | Operator controls; system provides stabilization or limits |
| 2 | Supervised autonomy | System executes tasks; operator approves or monitors |
| 3 | Conditional / semi-autonomy | System handles nominal cases; human handles exceptions |
| 4 | High autonomy | System operates independently within a defined operational domain |
| 5 | Full autonomy | System handles all conditions within its mission without human help |

Automotive-style levels (SAE J3016) are sometimes borrowed, but they are specific to on-road vehicles. Autonomy can also be characterized along independent axes, such as **perception**, **planning**, and **execution**, or by the model of Sheridan and Verplank's ten levels of automation for human–computer decision allocation.

#### 2.5 By Human Interaction Mode

Per industrial safety standards (ISO 10218 and ISO/TS 15066), collaboration modes include:

1. **Safety-rated monitored stop**: robot stops when a human enters the collaborative space.
2. **Hand guiding**: operator physically guides the robot.
3. **Speed and separation monitoring**: robot speed adapts to human distance.
4. **Power and force limiting**: contact forces are limited to biomechanical thresholds.

More broadly, workspace relationships are classified as **segregated** (fenced), **coexisting** (shared space, separate tasks), **cooperating**, or **collaborating** (shared tasks with physical interaction).

#### 2.6 By Control Architecture

| Architecture | Description | Pros | Cons |
| --- | --- | --- | --- |
| **Centralized** | Single controller manages all subsystems | Global optimization, simple reasoning | Single point of failure, scaling limits |
| **Hierarchical (deliberative)** | Layers from strategic planning to servo control | Structured, predictable | Latency, model dependence |
| **Reactive / behavior-based** | Sensor-action coupling in layered behaviors | Fast, robust to change | Hard to guarantee global goals |
| **Hybrid (three-layer)** | Deliberative planner + sequencer + reactive controller | Balanced flexibility and responsiveness | Integration complexity |
| **Distributed / multi-robot / swarm** | Decentralized decision-making among agents | Scalability, redundancy | Coordination and verification complexity |

#### 2.7 Automation Taxonomy (Non-Robotic and Process Automation)

**Production automation types**

| Type | Characteristics | Volume/Variety |
| --- | --- | --- |
| **Fixed (hard) automation** | Dedicated equipment, sequence fixed by hardware layout | High volume, low variety |
| **Programmable automation** | Reprogrammable sequence, changeover required between batches | Medium volume, medium variety |
| **Flexible (soft) automation** | Rapid changeover, minimal setup | Low-to-medium volume, high variety |
| **Integrated automation** | Fully coordinated cells, material handling, and information flow | Varies |

**Process control classes**: continuous process control (chemical, refining), batch control, discrete manufacturing control, and hybrid.

**Automation hierarchy**: the ISA-95 / Purdue reference model organizes automation into levels:

| Level | Function | Typical Technology |
| --- | --- | --- |
| 0 | Physical process | Sensors, actuators |
| 1 | Basic control | PLCs, drives, embedded controllers |
| 2 | Supervisory control | SCADA, HMI |
| 3 | Manufacturing operations management | MES |
| 4 | Business planning and logistics | ERP |

---

### 3. Scope of Robotic and Automated Systems

**Scope** describes what a system architecture must account for. It is best analyzed along several boundaries.

#### 3.1 Functional Scope

A complete robotic system spans these functional domains:

```mermaid
flowchart LR
    ENV[Environment / Process] --> SENS[Sensing and Perception]
    SENS --> WM[World Model / State Estimation]
    WM --> PLAN[Planning and Decision Making]
    PLAN --> CTRL[Control and Motion Execution]
    CTRL --> ACT[Actuation]
    ACT --> ENV
    HMI[Human Interface / Supervision] <--> PLAN
    SAFE[Safety and Monitoring] --> CTRL
    SAFE --> ACT
    COMM[Communication / Integration Layer] <--> PLAN
    COMM <--> EXT[MES / ERP / Fleet / Cloud]
```

- **Sensing**: proprioceptive (encoders, IMU, torque) and exteroceptive (cameras, LiDAR, force/torque, tactile).
- **Perception and state estimation**: filtering, SLAM, object detection, pose estimation.
- **Planning**: task planning, motion planning, path planning, scheduling.
- **Control**: servo loops, trajectory tracking, impedance/force control.
- **Actuation**: electric, hydraulic, pneumatic drives; grippers and tools.
- **Safety**: emergency stop, safety-rated sensors, functional safety architecture.
- **Integration**: fieldbus and network communication, enterprise connectivity.
- **Human interface**: programming tools, teach pendants, dashboards, remote supervision.

#### 3.2 Physical and System Boundaries

A system-of-interest boundary should be explicit:

| Boundary Question | Example Decision |
| --- | --- |
| Is the end effector part of the robot? | Often treated as a separate integrated component; specify who owns the tool interface |
| Are fences, light curtains, and fixtures included? | Typically part of the **robot system** or **workcell** rather than the robot itself |
| Does the system include conveyors, feeders, and vision? | Defines the **robot cell** versus **production line** scope |
| Are cloud services and fleet managers inside the boundary? | Determines cybersecurity and availability requirements |

ISO 10218 distinguishes the **robot** (manipulator plus controller), the **robot system** (robot, end effector, and any equipment/sensors supporting the task), and the **robot cell/work cell** (robot system plus its safeguarded space).

#### 3.3 Lifecycle Scope

Architectural scope also spans lifecycle phases: requirements, concept design, detailed design, simulation and virtual commissioning, integration, validation, deployment, operations and maintenance, upgrades, and decommissioning.

#### 3.4 Operational Design Domain (ODD)

The **Operational Design Domain** specifies the conditions under which a system is designed to function: environment type, lighting, terrain, temperature, human density, speed limits, payload ranges, and network availability. Defining the ODD is a primary scoping tool for autonomy, because it bounds the space over which safety and performance must be demonstrated.

#### 3.5 Human-System Boundary

Scope decisions must specify which tasks are automated, which remain manual, and how hand-offs are handled. **Function allocation** analysis assigns each function to machine, human, or shared execution, considering safety, cost, capability, and skill.

#### 3.6 Scope Boundaries: What Is Typically Out of Scope

Depending on project charter, the following are often explicitly excluded or addressed by adjacent disciplines: facility construction, utility provisioning, enterprise IT infrastructure beyond interface points, and operator training programs (although these are usually dependencies).

---

### 4. Scale and Economic Landscape

Automation and robotics span multiple orders of magnitude in cost, complexity, and scale:

| Scale | Example | Characteristic Concerns |
| --- | --- | --- |
| **Component** | Servo actuator, gripper | Specification, interfaces |
| **Machine** | Single robot arm, AMR | Kinematics, control, safety |
| **Cell** | Robot plus peripherals | Cycle time, integration, safeguarding |
| **Line / Facility** | Multi-cell production line, warehouse | Throughput, scheduling, MES integration |
| **Fleet / Enterprise** | Multi-site robot fleets | Orchestration, data, cybersecurity |
| **Ecosystem** | Supply-chain-wide automation | Standards, interoperability |

The International Federation of Robotics (IFR) publishes annual statistics on industrial and service robot installations; readers should consult the current IFR World Robotics report for up-to-date figures rather than relying on static numbers.

---

### 5. Standards Landscape Supporting Definitions

| Standard | Focus |
| --- | --- |
| **ISO 8373** | Robotics vocabulary and definitions |
| **ISO 10218-1/-2** | Safety requirements for industrial robots and robot systems |
| **ISO/TS 15066** | Collaborative robot safety (force/pressure limits) |
| **ISO 13482** | Safety for personal care robots |
| **ISO 13849 / IEC 62061** | Functional safety of machinery control systems |
| **IEC 61131-3** | PLC programming languages |
| **ISO 3691-4** | Safety of driverless industrial trucks |
| **ANSI/A3 R15.06** | North American adoption/adaptation of industrial robot safety |
| **ISA-95 / IEC 62264** | Enterprise-control system integration |
| **IEEE 1872** | Ontologies for robotics and automation |

Standards are revised periodically; edition numbers and scope details may vary, so verify against the current published edition before citing in requirements.

---

### 6. Worked Example: Classifying a Warehouse Pick-and-Place Cell

**Example**

*System description*: A mobile base carries a 6-axis arm with a suction gripper and an RGB-D camera. It travels between shelving aisles, identifies items, and places them into totes. Fleet coordination is performed by a central warehouse management system.

| Axis | Classification |
| --- | --- |
| Application domain | Professional service robot (logistics) |
| Morphology | Serial articulated manipulator on a mobile base (mobile manipulator) |
| Mobility | Wheeled |
| Autonomy | Semi-autonomous to highly autonomous within a defined ODD; exceptions escalated to remote operators |
| Human interaction | Coexisting/collaborative in shared aisles (speed and separation monitoring plus power/force limiting where applicable) |
| Control architecture | Hybrid: onboard reactive control and local planning, centralized task allocation |
| Automation type | Flexible automation |
| ISA-95 alignment | Levels 0–1 onboard; Level 2–3 via fleet manager and WMS |

*System boundary*: Robot = arm plus mobile base plus onboard controller. Robot system = robot plus gripper plus camera. Operational scope additionally includes charging stations, network infrastructure, WMS interface, and safety-rated zone monitoring.

**Output** (resulting scope statement, abbreviated)

```plaintext
System: Mobile picking robot (MPR-1)
Class: Professional service robot / mobile manipulator
ODD: Indoor, flat concrete floor, 300-1000 lux, aisle width >= 1.5 m,
     mixed human traffic <= 1.5 m/s
Autonomy: Level 3-4 (remote assist on pick failure)
Interfaces: WMS (REST/MQTT), fleet manager, charging dock, safety PLC
Out of scope: Racking design, WMS business logic, floor preparation
```

*Behavior of real deployments varies with vendor implementation, environment, and site-specific safety assessments.*

---

### 7. Practical Guidance for Architects

1. **Anchor terminology to a named standard** in requirements documents (for example, "robot" as defined in ISO 8373:current edition).
2. **Classify along multiple axes** at project start; capture the classification table in the system architecture description.
3. **Define the ODD explicitly** for any mobile or autonomous system.
4. **Specify boundaries in a system context diagram**, including physical, informational, and human interfaces.
5. **Separate "robot" from "robot system" from "cell"** when allocating safety and integration responsibility.
6. **Avoid conflating autonomy with intelligence**: a highly autonomous system in a narrow ODD may use simple deterministic logic, while a machine-learning-heavy system may still require frequent human supervision.
7. **Document assumptions** about human roles, since these are frequently the largest source of scope drift.

---

### 8. Common Pitfalls

- Treating RPA software bots and physical robots as the same class for architecture purposes.
- Using "autonomous" and "automated" interchangeably in requirements, leading to mismatched test and safety expectations.
- Omitting end effectors, fixtures, and peripheral equipment from the safety analysis because they are "not the robot."
- Scoping only the nominal operating mode and neglecting commissioning, maintenance, fault recovery, and decommissioning modes.
- Assuming collaborative robots are inherently safe regardless of tooling, payload, or application; collaborative safety is a property of the **application**, not the robot alone.

---

### Conclusion

Definitions establish shared vocabulary, taxonomy locates a system within the design space, and scope bounds the responsibilities of the architecture. Together they form the foundation for requirements, safety cases, interface design, and lifecycle planning in robotics and automation projects. A rigorous multi-axis classification, an explicit operational design domain, and standards-anchored terminology substantially reduce integration risk and specification ambiguity.

---

### Related Topics

- Robot kinematics and dynamics fundamentals
- Sense-plan-act and layered control architectures
- Sensor and actuator selection for robotic systems
- Functional safety and risk assessment (ISO 10218, ISO 13849)
- Operational Design Domain specification and validation
- Human-robot interaction and collaborative workspace design
- Industrial automation hierarchy (ISA-95 / Purdue model)
- Mobile robot navigation and fleet management
- Systems engineering lifecycle for robotic systems (V-model, MBSE)
- Robotics middleware and software frameworks (ROS 2, OPC UA integration)