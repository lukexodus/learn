## ISO 10218 and Collaborative Robot Safety Requirements


### Scope and Motivation

ISO 10218 is the international standards series for the safety of industrial robots. Collaborative applications, where a person and a robot share a workspace without conventional fencing, are the case it treats most carefully. For a robotics software engineer, the series defines which safety functions must exist, how reliable they must be, how they are validated, and which responsibilities sit with the robot manufacturer versus the system integrator.

This reference covers:

- The structure and 2025 revision of the ISO 10218 series, and how it relates to ISO/TS 15066
- Risk assessment as the basis for all safety requirements
- Robot classification, functional safety (Performance Level), and safety functions
- The collaborative safety functions: hand guiding, speed and separation monitoring, power and force limiting, and the safety-rated monitored stop
- The formulas and validation methods behind the collaborative limits
- Cybersecurity, end-effector, and load/unload considerations
- How to architect robotics software (including ROS 2 stacks) around safety-rated components
- Regulatory context, anti-patterns, and a review checklist

This is an engineering reference, not a substitute for the standards themselves, a legal opinion, or a formal conformity assessment. Numeric limits marked [Unverified] must be confirmed against the current normative text. Standards details and legal applicability vary by jurisdiction and over time.

### Normative Landscape

| Standard | Subject | Primary audience |
| --- | --- | --- |
| ISO 10218-1:2025 | Safety requirements for the industrial robot itself (partly completed machinery) | Robot manufacturers |
| ISO 10218-2:2025 | Safety requirements for robot applications, cells, and integration | System integrators and end users |
| ISO/TS 15066:2016 | Technical specification for collaborative robot applications; largely incorporated into ISO 10218-2:2025 | Legacy reference |
| ISO 12100 | General principles for risk assessment and risk reduction | Everyone |
| ISO 13849-1, ISO 13849-2 | Safety-related parts of control systems: Performance Level (PL), categories, validation | Designers of safety functions |
| IEC 62061, IEC 61508 | Functional safety of electrical and programmable systems: Safety Integrity Level (SIL), software lifecycle | Designers of safety functions |
| IEC 60204-1 | Electrical equipment of machines, including stop categories | Integrators |
| ISO 13850 | Emergency stop function | Integrators |
| ISO 13855 | Positioning of safeguards relative to approach speeds of body parts | Integrators |
| ISO 13857 | Safety distances to prevent reaching hazard zones | Integrators |
| ISO 14119, ISO 14120 | Interlocking devices and guards | Integrators |
| IEC 61496 series | Electro-sensitive protective equipment (light curtains, safety laser scanners, vision-based protective devices) | Sensor vendors and integrators |
| IEC 62443 series | Cybersecurity for industrial automation and control systems | Manufacturers and integrators |
| ISO/TR 20218-1, -2 | Guidance on end-effectors and manual load/unload | Integrators |
| ISO 3691-4, ISO 13482 | Driverless industrial trucks; personal care robots (neighboring scopes) | Boundary checks |

### The 2025 Revision

- The 2025 editions of Parts 1 and 2 were published in February 2025 and replaced the 2011 editions. Part 1 covers industrial robots, and Part 2 covers robot systems, applications, and cell integration. [keba](https://www.keba.com/en/news/industrial-automation/interview-robotics-standard)
- Part 1 treats the robot as partly completed machinery, Part 2 treats robots integrated into machinery, and Part 1 is a type-C standard under ISO 12100. A type-C standard is a product-specific safety standard that takes precedence over generic type-A and type-B standards where it addresses the same point. [iteh](https://cdn.standards.iteh.ai/samples/73933/b5387b20934848a48b4518c9b2e5455d/ISO-10218-1-2025.pdf)
- The series assumes an industrial environment: the public is excluded and the people present are working adults. Service, domestic, and public-space robots fall outside it. [iso](https://www.iso.org/obp/ui/en/#!iso:std:73933:en)
- The assessed object shifted from the "robot system" to the "robot application", which includes the workpieces, the task program, and the machinery and equipment that support the intended tasks. [automate](https://www.automate.org/robotics/blogs/updated-iso-10218-faq)
- Because collaboration is a property of the application and not of the robot alone, most ISO/TS 15066 requirements were moved into Part 2. The safety functions enabling a collaborative task can be part of the robot, provided by a protective device, or a combination of both. [iso](https://www.iso.org/obp/ui/en/#!iso:std:73933:en)
- The terms "collaborative robot" and "collaborative operation" are replaced by "collaborative application", since only a concrete use of the robot can be designed, tested, and confirmed as collaborative. A robot marketed as a "cobot" is therefore not automatically safe in a given application. [automate](https://www.automate.org/robotics/blogs/updated-iso-10218-faq)
- Functional safety requirements were clarified, cybersecurity requirements relevant to safety were added, and the "safeguarded space" concept now allows the protected area to change during operation. [automate](https://www.automate.org/robotics/blogs/updated-iso-10218-faq)
- Guidance on manual load/unload procedures and end-effectors, previously in separate technical reports, was also brought into the series. [therobotreport](https://www.therobotreport.com/iso-10218-industrial-robot-safety-standard-receives-major-overhaul/)
- The editions were adopted at European level as EN ISO 10218-1:2025 and EN ISO 10218-2:2025. In the United States, secondary sources report adoption through the ANSI/A3 R15.06 series [Unverified: confirm the current designation with A3]. [ibf-solutions](https://www.ibf-solutions.com/en/seminars-and-news/news/new-standards-for-industrial-robots-en-iso-10218-1-and-2)
- Secondary sources conflict on whether ISO/TS 15066 is formally withdrawn; at least one source states it has not been withdrawn. Treat it as legacy background and rely on Part 2 for current requirements. Projects certified against the 2011 editions may need a documented gap analysis rather than automatic recertification [Unverified: depends on the regulator and customer contract]. [inmotion](https://www.inmotion.global/resources/cobot-safety/collaborative-robot-safety-standards/)

### Core Terminology

| Term | Definition |
| --- | --- |
| Robot | A manipulator with its controller, supplied as partly completed machinery (Part 1 scope). |
| Robot application | The robot plus end-effector, workpieces, task program, peripheral equipment, and safeguarding (Part 2 scope). |
| Robot cell | The physical arrangement of a robot application and its equipment. |
| Collaborative application | An application in which a person and a robot may share the same space while the robot is operating, using one or more collaborative safety functions. |
| Safeguarded space | The space in which people are protected from robot hazards. It may change dynamically in the 2025 editions. |
| Hazard | A potential source of harm, such as impact, clamping, a sharp tool, or an unexpected start. |
| Risk assessment | A systematic process (ISO 12100) of determining limits, identifying hazards, estimating and evaluating risk, and selecting risk reduction measures. |
| Performance Level (PL) | A discrete reliability level (a to e) of a safety function under ISO 13849-1. Higher means less probability of dangerous failure per hour. |
| PL_r | The required Performance Level determined by the risk assessment. |
| PFH_D | Average probability of a dangerous failure per hour, the quantitative basis of PL. |
| Category (Cat) | A structural architecture class (B, 1, 2, 3, 4) for safety-related control parts. |
| Safety function | A function whose failure can increase risk (for example a protective stop or a speed limit). |
| Protective stop | A stop initiated by a safety function that halts the robot to prevent harm. |
| TCP | Tool center point, the reference point at the robot's tool used for speed and position. |
| HGC / SSM / PFL | Hand guiding control / speed and separation monitoring / power and force limiting. |
| Quasi-static contact | Contact where a body part is clamped or trapped so the force builds up and persists. |
| Transient contact | Free impact where the body part can recoil, so contact lasts a short time. |
| Black channel | A communication principle where safety messages are protected end to end, so the underlying transport need not be safety-certified. |

### Structure of the Series

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 330" width="780" height="330" role="img" aria-label="Responsibility split in ISO 10218 (svg_diagram)">
<title>Responsibility Split in ISO 10218 (svg_diagram)</title>
<rect x="0" y="0" width="780" height="330" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Responsibility Split in ISO 10218 (svg_diagram)</text>
<rect x="20" y="50" width="330" height="230" rx="8" fill="#bfdbfe" stroke="#1e40af" />
<text x="185" y="76" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">Part 1: Robot</text>
<text x="185" y="98" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Manufacturer responsibility</text>
<text x="40" y="130" font-family="sans-serif" font-size="12" fill="#111827">- Inherently safe design (mass, edges, forces)</text>
<text x="40" y="152" font-family="sans-serif" font-size="12" fill="#111827">- Robot classification (Class I / Class II)</text>
<text x="40" y="174" font-family="sans-serif" font-size="12" fill="#111827">- Built-in safety functions and their PL</text>
<text x="40" y="196" font-family="sans-serif" font-size="12" fill="#111827">- Operating modes, enabling device, e-stop</text>
<text x="40" y="218" font-family="sans-serif" font-size="12" fill="#111827">- Cybersecurity of the robot controller</text>
<text x="40" y="240" font-family="sans-serif" font-size="12" fill="#111827">- Information for use for the integrator</text>
<rect x="430" y="50" width="330" height="230" rx="8" fill="#bbf7d0" stroke="#166534" />
<text x="595" y="76" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">Part 2: Application and Cell</text>
<text x="595" y="98" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Integrator and end-user responsibility</text>
<text x="450" y="130" font-family="sans-serif" font-size="12" fill="#111827">- Application-level risk assessment</text>
<text x="450" y="152" font-family="sans-serif" font-size="12" fill="#111827">- Safeguarding and safeguarded space</text>
<text x="450" y="174" font-family="sans-serif" font-size="12" fill="#111827">- Collaborative safety functions (HGC, SSM, PFL)</text>
<text x="450" y="196" font-family="sans-serif" font-size="12" fill="#111827">- End-effector, workpiece, tool hazards</text>
<text x="450" y="218" font-family="sans-serif" font-size="12" fill="#111827">- Validation, commissioning, documentation</text>
<text x="450" y="240" font-family="sans-serif" font-size="12" fill="#111827">- Information for use for operators</text>
<line x1="352" y1="165" x2="428" y2="165" stroke="#374151" stroke-width="2" marker-end="url(#a1)" />
<text x="390" y="155" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">supplies</text>
<text x="390" y="310" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Integrator must verify the whole application, not just the robot</text>
</svg>

Responsibility does not stop at the interface. A compliant robot (Part 1) does not make the application compliant (Part 2), and an integrator cannot repair a robot whose safety functions are unsuitable for the intended task.

### Risk Assessment: The Foundation

Every requirement in the series is ultimately driven by a documented risk assessment following ISO 12100. In a collaborative application, it must cover contact between a person and the robot, the tool, and the workpiece, in addition to conventional hazards.

```mermaid
flowchart TD
    A["Define limits: intended use, foreseeable misuse, tasks, lifecycle phases"] --> B["Identify hazards and hazardous situations"]
    B --> C["Estimate risk: severity, exposure, probability, avoidability"]
    C --> D{"Risk acceptable?"}
    D -->|no| E["Risk reduction: 1. inherently safe design 2. safeguarding 3. information for use"]
    E --> F["Determine PLr for each safety function"]
    F --> G["Design and implement safety functions"]
    G --> H["Verify and validate"]
    H --> B
    D -->|yes| I["Document, release, and monitor changes"]
    I --> J{"Change to robot, tool, payload, layout, task, or software?"}
    J -->|yes| A
    J -->|no| I
```

#### Lifecycle Phases and Tasks to Cover

| Phase | Typical hazards for the assessment |
| --- | --- |
| Integration and commissioning | Unexpected motion during first power-up, incorrect safety configuration |
| Programming and teaching | Operator inside the workspace, hand guiding, pendant misuse |
| Automatic operation | Impact, clamping, ejected workpieces, tool hazards |
| Manual load and unload | Reaching into the workspace, partial intrusion |
| Maintenance and fault finding | Stored energy, motion while a person is inside, bypassed safeguards |
| Decommissioning | Gravity-loaded axes, stored energy |

Foreseeable misuse matters. Operators lean on robots, reach past sensors, silence nuisance stops, and share workstations. Assessments that assume ideal behavior are a common weakness.

#### Risk Reduction Hierarchy

1. **Inherently safe design.** Reduce moving mass, round edges, limit speed and force by design, remove pinch points.
2. **Safeguarding and complementary protective measures.** Fences, interlocks, light curtains, laser scanners, and the collaborative safety functions.
3. **Information for use.** Signage, training, instructions, and residual-risk documentation. This is the weakest tier and cannot replace the first two.

#### Example Risk Record

```yaml
application: palletizing_cell_01
revision: 7
hazard_id: H-014
task: operator replaces empty pallet while robot continues at the other station
hazard: transient impact of robot arm with operator torso and arm
lifecycle_phase: automatic_operation
severity: moderate_reversible
exposure: frequent
avoidance: possible_with_conditions
risk_reduction:
  - type: design
    measure: payload limited to 5 kg; rounded end-effector housing
  - type: safeguarding
    measure: speed and separation monitoring using certified safety laser scanner
    safety_function_id: SF-03
  - type: information
    measure: floor markings and operator training
required_pl: d            # [Unverified placeholder: derive from the actual assessment]
verification_refs: [TEST-SSM-001, TEST-SSM-002]
```

### Robot Classification (Part 1)

The 2025 edition introduces two robot classes that scale functional safety requirements to the hazard the robot can pose.

- Class I covers robots limited to a total manipulator mass of 10 kg, a force of 50 N, and a velocity of 250 mm/s; any robot exceeding these values is Class II. A test methodology for Class I robots is given in an annex. [kan](https://www.kan.de/en/publications/kanbrief/2023/2-23/revision-of-en-iso-10218-safety-requirements-for-industrial-robots/)
- A robot must meet every Class I criterion to qualify. Failing any one makes it Class II. [jlypt](https://www.jlypt.com/blog/robot-certification-iso-10218-guide/)

| Class | Mass | Maximum force | Maximum velocity | Functional safety implication |
| --- | --- | --- | --- | --- |
| Class I | ≤ 10 kg | ≤ 50 N | ≤ 250 mm/s | Reduced requirements |
| Class II | > 10 kg or any exceeded limit | > 50 N | > 250 mm/s | Full requirements |

Class I robots are described as weak enough that, on a reasonable assessment, they do not pose a significant hazard, and they usually require only PL b for their safety functions. The Class I thresholds describe the robot, not the application. A Class I robot carrying a sharp tool can still be hazardous, and the application-level risk assessment still applies. [ibf-solutions](https://www.ibf-solutions.com/en/seminars-and-news/news/new-standards-for-industrial-robots-en-iso-10218-1-and-2)

### Functional Safety Requirements

#### Performance Level and PFH_D

ISO 13849-1 defines Performance Level by the average probability of dangerous failure per hour:

| PL | PFH_D range (1/h) |
| --- | --- |
| a | $\geq 10^{-5}$ to $< 10^{-4}$ |
| b | $\geq 3 \times 10^{-6}$ to $< 10^{-5}$ |
| c | $\geq 10^{-6}$ to $< 3 \times 10^{-6}$ |
| d | $\geq 10^{-7}$ to $< 10^{-6}$ |
| e | $\geq 10^{-8}$ to $< 10^{-7}$ |

PL is determined not only by PFH_D but also by the architecture category, the mean time to dangerous failure of channels, diagnostic coverage, and common-cause failure measures. Approximately equivalent SIL ratings under IEC 62061 are SIL 1 (PL c/d range, depending on assumptions) and SIL 2 (PL d/e range). The mapping is not one-to-one, so confirm via the standards.

#### Architecture Categories (ISO 13849-1)

| Category | Characteristic |
| --- | --- |
| B | Basic: well-tried components, no diagnostics. A fault can lose the safety function. |
| 1 | Well-tried components and principles improve reliability. |
| 2 | Periodic functional test by a test channel. |
| 3 | Redundant channels with diagnostics. A single fault does not cause loss of the safety function. |
| 4 | Redundant channels with high diagnostic coverage. Accumulated faults are also tolerated. |

#### What the 2025 Edition Changed

- The editions give a default performance level per safety function instead of a blanket PL d with Category 3 requirement for everything. [viroteq](https://www.viroteq.ai/iso-10218/)
- One industry commentary reports that Category 3 architecture is no longer an unconditional mandate, provided the achieved PFH_D is low enough. Verify the exact requirement per safety function in the normative text, because the default PL and architecture requirement depend on robot class and function [Unverified]. [keba](https://www.keba.com/en/news/industrial-automation/interview-robotics-standard)
- Software in safety-related parts follows the ISO 13849-1 software requirements or the IEC 61508-3 / IEC 62061 lifecycle where applicable.
- Safety function parameters (limits, zones, tool definitions) are part of the safety configuration and must be protected against unauthorized or accidental change.

### Safety Functions and Stop Types

#### Robot and Application Safety Functions

The exact list and names vary by edition, so confirm against the clauses of Part 1 and Part 2 [Unverified]. Typical safety functions include:

| Safety function | Purpose |
| --- | --- |
| Emergency stop | Immediate hazard removal (ISO 13850). Complementary measure, not the primary safeguard. |
| Protective stop | Stop motion on a safeguarding trigger (door opened, person detected). |
| Safety-rated monitored stop | Stop and hold; motion resumes automatically only if the safeguarding condition clears. |
| Safety-rated speed limiting | Monitor TCP, elbow, flange, or joint speed against a limit. |
| Safety-rated position/axis limiting | Constrain joints or Cartesian workspace to a defined envelope. |
| Safety-rated force/power limiting | Constrain contact force or power for PFL applications. |
| Tool orientation or tool-state limiting | Restrict where a hazardous tool points or when it is active. |
| Mode selection | Select among automatic, manual reduced-speed, and other modes securely. |
| Enabling device | Three-position device allowing motion only in the middle position (during programming or teaching). |
| Hand guiding control | Allow direct manual guidance with monitored speed and forces. |

#### Stop Categories and Drive-Level Functions

IEC 60204-1 stop categories are used throughout robotics:

| Stop category | Behavior |
| --- | --- |
| 0 | Immediate removal of power to the actuators (uncontrolled stop). |
| 1 | Controlled stop, then power removal. |
| 2 | Controlled stop with power maintained to the actuators. |

IEC 61800-5-2 defines drive-level safe functions that implement these. Commonly used ones are STO (safe torque off), SS1 and SS2 (safe stop 1 and 2), SOS (safe operating stop), SLS (safely limited speed), SLP (safely limited position), SDI (safe direction), and SBC (safe brake control). Many robot controllers expose equivalent safety-rated functions through their own safety configuration.

#### Operating Modes

Robots generally support automatic operation and manual modes. In earlier editions, manual reduced-speed operation limited the TCP to 250 mm/s with an enabling device held by the person. The 2025 edition adds mode requirements, so verify the details of the current text [Unverified]. Mode selection, mode indication, and transitions are themselves safety-relevant.

### Collaborative Applications

#### Principle

A collaborative application permits a person to be within the robot's working area while the robot operates, which is conventionally prevented by fences and interlocks. Protection comes from limiting the robot's behavior or detecting the person.

- The series defines three safety functions for collaborative applications: hand guiding control, speed and separation monitoring, and power and force limiting. [kan](https://www.kan.de/en/publications/kanbrief/2023/2-23/revision-of-en-iso-10218-safety-requirements-for-industrial-robots/)
- The safety-rated monitored stop is also used in collaborative applications, for example when a person enters a shared zone and the robot holds position. Sources differ on whether it is counted as a fourth collaborative mode, as it was in ISO/TS 15066 [Unverified: terminology differs across sources].
- The functions can be combined and switched during a task, with the transitions between them designed and validated.

| Safety function | Idea | Typical use |
| --- | --- | --- |
| Safety-rated monitored stop | Robot stops and holds while a person works in the shared area | Loading or inspecting a fixture |
| Hand guiding control | Person moves the robot directly through a guiding device at monitored speed | Teaching, assisted lifting |
| Speed and separation monitoring | Robot slows or stops according to person-to-robot distance | Shared floor space without contact intended |
| Power and force limiting | Contact is allowed but force, pressure, and energy stay below biomechanical limits | Continuous close interaction |

#### Hand Guiding Control

- The guiding device is placed close to the end-effector and has an enabling device and an emergency stop.
- Speed during guiding is monitored by a safety-rated function.
- The robot must stop reliably when the enabling signal is released.
- Gravity-loaded axes, payload changes, and the hazard of the tool during guiding must be considered.

#### Speed and Separation Monitoring (SSM)

SSM keeps a person outside the robot's reach by maintaining a protective separation distance $S_p$ that depends on the speeds and stopping behavior of both. ISO/TS 15066 gave the general form:

$$S_p = S_h + S_r + S_s + C + Z_d + Z_r$$

| Symbol | Meaning |
| --- | --- |
| $S_h$ | Distance the person may move during the system's reaction and stopping time |
| $S_r$ | Distance the robot moves during the system's reaction time |
| $S_s$ | Distance the robot moves while stopping |
| $C$ | Intrusion distance (how far a body part may enter the detection zone before detection) |
| $Z_d$ | Position uncertainty of the person from the sensing system |
| $Z_r$ | Position uncertainty of the robot from its own measurement |

For a constant assumed human approach speed $v_h$, reaction time $T_r$ and stopping time $T_s$:

$$S_h = v_h \,(T_r + T_s), \qquad S_r = v_r \, T_r$$

where $v_r$ is the robot speed toward the person. ISO 13855 commonly uses an approach speed around 1.6 m/s for walking [Unverified for your application: confirm the value and whether the 2025 text prescribes another]. In dynamic SSM, $S_p$ is recomputed continuously from the current robot speed so the robot slows as a person approaches and can resume when they leave.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 250" width="760" height="250" role="img" aria-label="Speed and separation monitoring zones (svg_diagram)">
<title>Speed and Separation Monitoring Zones (svg_diagram)</title>
<rect x="0" y="0" width="760" height="250" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Speed and Separation Monitoring Zones (svg_diagram)</text>
<rect x="30" y="70" width="80" height="70" rx="6" fill="#d1d5db" stroke="#374151" />
<text x="70" y="110" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Robot</text>
<rect x="120" y="70" width="190" height="70" fill="#fecaca" stroke="#991b1b" />
<text x="215" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Protective stop</text>
<text x="215" y="118" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">(distance below S_p)</text>
<rect x="310" y="70" width="190" height="70" fill="#fde68a" stroke="#92400e" />
<text x="405" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Speed-reduced zone</text>
<text x="405" y="118" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">(speed scales with distance)</text>
<rect x="500" y="70" width="170" height="70" fill="#bbf7d0" stroke="#166534" />
<text x="585" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Full application</text>
<text x="585" y="118" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">speed</text>
<circle cx="710" cy="85" r="10" fill="#bfdbfe" stroke="#1e40af" />
<line x1="710" y1="95" x2="710" y2="125" stroke="#1e40af" stroke-width="3" />
<line x1="698" y1="106" x2="722" y2="106" stroke="#1e40af" stroke-width="3" />
<text x="710" y="150" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Person</text>
<line x1="120" y1="185" x2="310" y2="185" stroke="#374151" stroke-width="2" marker-end="url(#a2)" />
<line x1="310" y1="185" x2="120" y2="185" stroke="#374151" stroke-width="2" marker-end="url(#a2)" />
<text x="215" y="208" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">S_p = S_h + S_r + S_s + C + Z_d + Z_r</text>
<text x="380" y="238" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Zone boundaries are illustrative; speed-scaling zones are an application design choice</text>
</svg>

Key SSM design points:

- Person detection must come from a safety-rated sensing system (for example a safety laser scanner under IEC 61496-3 or a vision-based protective device under IEC TS 61496-4-3), not from a general-purpose camera pipeline. A neural-network detector running in a general-purpose ROS 2 node is not a safety-rated sensor unless the entire chain is certified to the required PL [Inference: consistent with the safety-rated-component principle of the standards].
- Reaction time $T_r$ must include sensor latency, communication, controller cycle, and any filtering. Stopping time $T_s$ and distance $S_s$ depend on payload, posture, speed, and brake wear, and must be measured, not assumed.
- Muting, zone switching, and speed-dependent zone sizes are safety-relevant and need the same rigor as the protective function itself.

**Example**

Compute $S_p$ for $v_h = 1.6$ m/s, $T_r = 0.10$ s, $T_s = 0.15$ s, $v_r = 0.75$ m/s toward the person, $S_s = 0.07$ m, $C = 0.12$ m, $Z_d = 0.10$ m, $Z_r = 0.02$ m.

$$S_h = 1.6 \times (0.10 + 0.15) = 0.40\ \text{m}, \qquad S_r = 0.75 \times 0.10 = 0.075\ \text{m}$$



$$S_p = 0.40 + 0.075 + 0.07 + 0.12 + 0.10 + 0.02 = 0.785\ \text{m}$$

**Output**

The protective stop zone must extend at least 0.785 m from the robot's reachable motion toward the person. All inputs are illustrative. Real values come from measurement and the risk assessment.

#### Power and Force Limiting (PFL)

PFL allows intentional or incidental contact, provided that contact force, pressure, and transferred energy remain below thresholds derived from biomechanical pain-onset data. Limits are specified per body region and per contact type:

- **Quasi-static contact** (clamping): force builds against a body part that cannot move away.
- **Transient contact** (impact): the body part recoils, so permissible peak force can be higher than for quasi-static contact.

The permissible speed in transient contact is derived from an energy balance between a two-body collision model (human body region with effective mass $m_H$, robot with effective mass $M$) and a spring model of the body region (stiffness $k$):

$$\tfrac{1}{2}\,\mu\, v^2 = \frac{F_{max}^2}{2k} \quad\Rightarrow\quad v_{rel,max} = \frac{F_{max}}{\sqrt{k\,\mu}}$$

with reduced mass and robot effective mass:

$$\mu = \left(\frac{1}{m_H} + \frac{1}{M}\right)^{-1}, \qquad M = \frac{m_R}{2} + m_L$$

where $m_R$ is the total mass of the moving robot parts, $m_L$ is the payload including the tool, and $F_{max}$ is the permissible force for the relevant region and contact type. Pressure is checked separately as $p = F/A$, where $A$ is the contact area, so sharp or small contact surfaces are limited even at low force.

Illustrative body-region parameters, as widely published from ISO/TS 15066:2016 [Unverified for the 2025 edition: confirm the current tables before use]:

| Body region | Quasi-static $F_{max}$ (N) | Stiffness $k$ (N/mm) | Effective mass $m_H$ (kg) |
| --- | --- | --- | --- |
| Face | 65 | 75 | 4.4 |
| Chest | 140 | 25 | 40 |
| Abdomen | 110 | 10 | 40 |
| Upper arm | 150 | 30 | 3 |
| Forearm | 160 | 40 | 2 |
| Hand and fingers | 140 | 75 | 0.6 |
| Thigh | 220 | 50 | 75 |

Design points for PFL:

- Contact with the head and face should be avoided by design (workspace layout, tool orientation, speed limits) instead of relying on force limits alone.
- Limits depend on the specific contact location, so the *most vulnerable reachable region* sets the allowed speed.
- Tool geometry (edges, points, pinch gaps) can invalidate force-based protection regardless of the robot's rated force.
- A "PFL robot" with force-sensing is not automatically PFL-compliant in an application. The force, pressure, and clamping risk must be measured or validated at relevant locations.

**Example**

Allowed relative speed for transient contact with the chest, using the table values: $F_{max} = 140$ N, $k = 25{,}000$ N/m, $m_H = 40$ kg, robot moving mass $m_R = 22$ kg, payload $m_L = 5$ kg.

$$M = \tfrac{22}{2} + 5 = 16\ \text{kg}, \qquad \mu = \left(\tfrac{1}{40} + \tfrac{1}{16}\right)^{-1} \approx 11.43\ \text{kg}$$



$$v_{rel,max} = \frac{140}{\sqrt{25000 \times 11.43}} \approx \frac{140}{534.5} \approx 0.26\ \text{m/s}$$

**Output**

The relative speed at a chest-contact location should not exceed about 0.26 m/s under these illustrative assumptions. This conservatively uses the quasi-static force value as $F_{max}$, and a real assessment uses the transient limits in the current tables, then confirms by measurement.

#### Combining Functions

A single application commonly uses several functions: SSM at long range, a reduced speed band, PFL-limited speeds near shared stations, and a safety-rated monitored stop at a handover point. Each transition (such as switching limits when a person enters a zone) is part of the safety function design and must be tested in both directions, including failure of the transition logic.

### End-Effectors, Workpieces, and Manual Load/Unload

- The end-effector is often the real hazard. Grippers can crush fingers, vacuum cups can drop loads on power loss, and cutters, welders, and dispensers present hazards unrelated to the robot arm.
- Gripping force limits, spring-loaded or fail-safe grip retention on power loss, and rounded or guarded surfaces are risk reduction measures at the design tier.
- Workpiece hazards (sharp edges, heat, weight, ejected parts) must be assessed even for a very safe robot.
- Manual load/unload stations, where an operator intermittently places or removes parts, are a classic source of intrusion. Interlocks, safety sensors, and robot behavior must prevent motion toward the station while a person is there.
- Guidance on manual load/unload and end-effectors from earlier separate technical reports was folded into the 2025 series. [therobotreport](https://www.therobotreport.com/iso-10218-industrial-robot-safety-standard-receives-major-overhaul/)

### Cybersecurity

- The 2025 text asks for cybersecurity only to the extent that it affects safety. The goal is that a network attacker or a misconfiguration cannot weaken a safety function. [viroteq](https://www.viroteq.ai/iso-10218/)
- Part 1 references the IEC 62443 series, and a Security Level 2 is generally considered adequate for control-system parts that affect safety (starting, stopping, changing safety settings), with Security Level 1 for other parts. [kan](https://www.kan.de/en/publications/kanbrief/2023/2-23/revision-of-en-iso-10218-safety-requirements-for-industrial-robots/)
- Practical measures: authenticated access to safety configuration, role-based permissions, secure update procedures, network segmentation between safety, control, and enterprise networks, disabling unused services, and logging of configuration changes.
- Safety communication should use a safety protocol over a black channel (PROFIsafe, CIP Safety, FSoE) so corruption or injected messages are detected.
- ROS 2 deployments can use DDS-Security (via SROS2) to authenticate and encrypt the non-safety data plane. This complements but never replaces safety-rated protection of the safety functions.

### Verification and Validation

Verification checks that the implementation matches the specification. Validation checks that the specification actually achieves the required risk reduction in the real application.

| Activity | What it demonstrates | Typical evidence |
| --- | --- | --- |
| Design review | Safety requirements are complete and traceable | Safety requirements specification, review records |
| Safety function verification | Each function behaves as specified, including faults | Test reports, fault-injection results |
| PL calculation | Achieved PL ≥ required PL | Calculation file with architecture, diagnostic coverage, PFH_D |
| Stopping time and distance measurement | Inputs to SSM distance are real | Measured at worst-case payload, pose, speed, brake wear |
| Contact force and pressure measurement (PFL) | Biomechanical limits are respected | Calibrated measurement device readings at defined locations |
| Zone and detection validation | Sensors detect the required body parts and sizes | Test-piece detection logs and reports |
| Mode and transition tests | Modes switch safely, including failure of the switch logic | Test matrix |
| Cybersecurity checks | Safety configuration is protected | Access control tests and configuration audit |
| User information review | Instructions match actual behavior | Manuals, labels, training records |

PFL validation uses a force and pressure measurement device whose stiffness and effective mass approximate the body region being assessed, and measurements are taken at the locations and speeds identified by the risk assessment. Repeat measurements and uncertainty handling follow the method of the standard in use [Unverified: confirm measurement-procedure requirements in the current text].

Re-validation is required after changes to the robot, tool, payload, layout, task program, safety parameters, safety software, or sensors. A new part with a sharp edge can invalidate an otherwise validated cell.

### Software Engineering for Safety-Related Robotics Code

Robotics software stacks, including ROS 2, are general-purpose frameworks. Upstream ROS 2 distributions are not certified safety software, and standard DDS middleware on a general-purpose OS does not provide deterministic timing or failure-mode guarantees [Unverified: certification status of specific distributions or vendor builds may differ]. The standard engineering response is architectural separation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" role="img" aria-label="Safety architecture for a collaborative application (svg_diagram)">
<title>Safety Architecture for a Collaborative Application (svg_diagram)</title>
<rect x="0" y="0" width="800" height="400" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Safety Architecture for a Collaborative Application (svg_diagram)</text>
<rect x="20" y="50" width="230" height="310" rx="8" fill="#dbeafe" stroke="#1e40af" />
<text x="135" y="76" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">ROS 2 Application Layer</text>
<text x="135" y="95" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">(not safety-rated)</text>
<text x="40" y="135" font-family="sans-serif" font-size="12" fill="#111827">- Task and motion planning</text>
<text x="40" y="160" font-family="sans-serif" font-size="12" fill="#111827">- Perception (non-safety)</text>
<text x="40" y="185" font-family="sans-serif" font-size="12" fill="#111827">- Advisory speed limiter</text>
<text x="40" y="210" font-family="sans-serif" font-size="12" fill="#111827">- Safety state display and HMI</text>
<text x="40" y="235" font-family="sans-serif" font-size="12" fill="#111827">- Diagnostics, logging, bag files</text>
<text x="40" y="260" font-family="sans-serif" font-size="12" fill="#111827">- Config integrity auditing</text>
<rect x="290" y="50" width="230" height="310" rx="8" fill="#fde68a" stroke="#92400e" />
<text x="405" y="76" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">Safety-Rated Layer</text>
<text x="405" y="95" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">(certified to required PL)</text>
<text x="310" y="135" font-family="sans-serif" font-size="12" fill="#111827">- Safety controller or PLC</text>
<text x="310" y="160" font-family="sans-serif" font-size="12" fill="#111827">- SSM distance monitoring</text>
<text x="310" y="185" font-family="sans-serif" font-size="12" fill="#111827">- Speed, force, position limits</text>
<text x="310" y="210" font-family="sans-serif" font-size="12" fill="#111827">- E-stop and mode handling</text>
<text x="310" y="235" font-family="sans-serif" font-size="12" fill="#111827">- Safety protocol (black channel)</text>
<text x="310" y="260" font-family="sans-serif" font-size="12" fill="#111827">- Protected safety configuration</text>
<rect x="560" y="50" width="220" height="140" rx="8" fill="#fecaca" stroke="#991b1b" />
<text x="670" y="76" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">Robot and Drives</text>
<text x="580" y="110" font-family="sans-serif" font-size="12" fill="#111827">- STO, SS1, SS2, SLS</text>
<text x="580" y="135" font-family="sans-serif" font-size="12" fill="#111827">- Brakes</text>
<text x="580" y="160" font-family="sans-serif" font-size="12" fill="#111827">- Safe encoders</text>
<rect x="560" y="220" width="220" height="140" rx="8" fill="#bbf7d0" stroke="#166534" />
<text x="670" y="246" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">Safety Devices</text>
<text x="580" y="280" font-family="sans-serif" font-size="12" fill="#111827">- Safety laser scanner</text>
<text x="580" y="305" font-family="sans-serif" font-size="12" fill="#111827">- E-stop, enabling device</text>
<text x="580" y="330" font-family="sans-serif" font-size="12" fill="#111827">- Guard interlocks</text>
<line x1="252" y1="150" x2="288" y2="150" stroke="#374151" stroke-width="2" marker-end="url(#a3)" />
<text x="270" y="142" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111827">requests</text>
<line x1="288" y1="200" x2="252" y2="200" stroke="#374151" stroke-width="2" marker-end="url(#a3)" />
<text x="270" y="192" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111827">status</text>
<line x1="522" y1="120" x2="558" y2="120" stroke="#374151" stroke-width="2" marker-end="url(#a3)" />
<text x="540" y="112" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111827">stop</text>
<line x1="558" y1="290" x2="522" y2="290" stroke="#374151" stroke-width="2" marker-end="url(#a3)" />
<text x="540" y="282" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111827">inputs</text>
<text x="400" y="385" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">The safety layer must achieve its protective function even if the ROS 2 layer fails</text>
</svg>

#### Allocation Principles

| Concern | Belongs in the safety-rated layer | May live in the ROS 2 layer |
| --- | --- | --- |
| Stopping on person detection | Yes | No |
| Enforcing speed, force, and position limits | Yes | Advisory only (planning within limits) |
| E-stop and enabling device handling | Yes | Status display only |
| Zone and mode selection logic | Yes | Request via non-safety signal, with the safety layer validating |
| Detecting people for protection | Yes (safety-rated sensors) | Non-safety perception for efficiency |
| Path planning, task logic, HMI | No | Yes |
| Logging and analytics | No | Yes |

The rule: **no safety function may depend on the ROS 2 layer being correct, alive, or timely.** A ROS 2 node can request a slower speed or a zone switch, but the safety layer decides, and a failed or hung ROS 2 process must leave the system in a safe state through the safety layer alone.

#### Practices That Matter

1. **Safety requirements specification.** Write each safety function as a requirement with ID, trigger, response, reaction time, required PL, and failure behavior.
2. **Traceability.** Link requirement ID → design element → test case → test evidence. Keep this in version control alongside the code.
3. **Safety configuration management.** Treat limits, zones, tool definitions, and payload data as controlled artifacts with version, owner, and checksum. Record the checksum shown by the safety controller at commissioning.
4. **Change control.** Any change to the robot, tool, payload, layout, task, or safety parameters triggers an impact analysis and, where needed, re-validation.
5. **Deterministic interfaces.** Use safety-rated I/O or a safety fieldbus between the layers, not ROS 2 topics, for anything the safety function relies on.
6. **Fail-safe defaults.** Loss of heartbeat, stale data, or invalid values in the application layer must lead to a safe state determined by the safety layer.
7. **Advisory limiting.** Planning within the safe envelope reduces nuisance stops and improves productivity, without being the protective measure.
8. **Testing.** Unit-test calculation code, run scenario tests in simulation, perform hardware-in-the-loop fault injection, and validate on the physical cell. Simulation does not replace physical validation.
9. **Cyber hygiene.** Authenticate configuration access, segment networks, and secure update paths.
10. **Event recording.** Log safety state transitions, stops, and mode changes with timestamps for investigation and trend analysis.

#### Advisory Calculation Library (Python)

This code computes planning-time limits to keep the robot well inside its safe envelope. It is **not** a safety function, and the authoritative enforcement lives in the safety-rated layer.

```python
"""cobot_safety_calc.py: advisory planning-time calculations. NOT a safety function."""
import math
from dataclasses import dataclass


@dataclass(frozen=True)
class BodyRegion:
    name: str
    f_max_n: float      # permissible force for the contact type considered, N
    k_n_per_m: float    # effective spring constant of the body region, N/m
    m_h_kg: float       # effective mass of the body region, kg


def robot_effective_mass(m_moving_kg: float, m_load_kg: float) -> float:
    """M = m_R / 2 + m_L."""
    if m_moving_kg < 0 or m_load_kg < 0:
        raise ValueError("masses must be non-negative")
    return m_moving_kg / 2.0 + m_load_kg


def reduced_mass(m_h_kg: float, m_robot_eff_kg: float) -> float:
    """mu = (1/m_H + 1/M)^-1."""
    if m_h_kg <= 0 or m_robot_eff_kg <= 0:
        raise ValueError("masses must be positive")
    return 1.0 / (1.0 / m_h_kg + 1.0 / m_robot_eff_kg)


def pfl_max_relative_speed(region: BodyRegion, m_moving_kg: float, m_load_kg: float) -> float:
    """v_max = F_max / sqrt(k * mu), in m/s."""
    m_eff = robot_effective_mass(m_moving_kg, m_load_kg)
    mu = reduced_mass(region.m_h_kg, m_eff)
    return region.f_max_n / math.sqrt(region.k_n_per_m * mu)


def ssm_protective_distance(
    v_h: float, t_r: float, t_s: float, v_r: float,
    s_s: float, c: float, z_d: float, z_r: float,
) -> float:
    """S_p = S_h + S_r + S_s + C + Z_d + Z_r, in meters."""
    if min(v_h, t_r, t_s, v_r, s_s, c, z_d, z_r) < 0:
        raise ValueError("all inputs must be non-negative")
    s_h = v_h * (t_r + t_s)
    s_r = v_r * t_r
    return s_h + s_r + s_s + c + z_d + z_r


def advisory_speed_limit(distance_m: float, s_p_m: float, v_full: float, ramp_m: float) -> float:
    """Planning-time speed scaling: 0 inside S_p, linear ramp over ramp_m, then v_full."""
    if distance_m <= s_p_m:
        return 0.0
    if ramp_m <= 0:
        return v_full
    return v_full * min(1.0, (distance_m - s_p_m) / ramp_m)
```

#### Unit Tests (pytest)

```python
import math
from cobot_safety_calc import (
    BodyRegion, pfl_max_relative_speed, ssm_protective_distance, advisory_speed_limit,
)

CHEST = BodyRegion("chest", f_max_n=140.0, k_n_per_m=25_000.0, m_h_kg=40.0)


def test_pfl_chest_example():
    v = pfl_max_relative_speed(CHEST, m_moving_kg=22.0, m_load_kg=5.0)
    assert math.isclose(v, 0.262, abs_tol=1e-3)


def test_pfl_heavier_payload_is_slower():
    light = pfl_max_relative_speed(CHEST, 22.0, 2.0)
    heavy = pfl_max_relative_speed(CHEST, 22.0, 8.0)
    assert heavy < light


def test_ssm_example():
    s_p = ssm_protective_distance(1.6, 0.10, 0.15, 0.75, 0.07, 0.12, 0.10, 0.02)
    assert math.isclose(s_p, 0.785, abs_tol=1e-9)


def test_advisory_speed_scaling():
    assert advisory_speed_limit(0.5, 0.785, 1.0, 0.5) == 0.0
    assert math.isclose(advisory_speed_limit(1.035, 0.785, 1.0, 0.5), 0.5)
    assert advisory_speed_limit(2.0, 0.785, 1.0, 0.5) == 1.0
```

#### Safety Configuration Integrity Auditor (rclpy)

This node compares a version-controlled copy of the safety configuration against an approved hash and publishes a diagnostic. It does not configure or enforce anything, and the safety controller remains the authority.

```python
import hashlib
import rclpy
from rclpy.node import Node
from diagnostic_msgs.msg import DiagnosticArray, DiagnosticStatus, KeyValue


class SafetyConfigAuditor(Node):
    def __init__(self):
        super().__init__("safety_config_auditor")
        self.declare_parameter("config_path", "")
        self.declare_parameter("expected_sha256", "")
        self._pub = self.create_publisher(DiagnosticArray, "/diagnostics", 10)
        self.create_timer(5.0, self._check)

    def _check(self):
        path = self.get_parameter("config_path").value
        expected = self.get_parameter("expected_sha256").value
        status = DiagnosticStatus(name="safety_config_integrity", hardware_id="cell_01")
        try:
            with open(path, "rb") as f:
                actual = hashlib.sha256(f.read()).hexdigest()
            ok = bool(expected) and actual == expected
            status.level = DiagnosticStatus.OK if ok else DiagnosticStatus.ERROR
            status.message = "config matches approved hash" if ok else "config differs from approved hash"
            status.values = [KeyValue(key="sha256", value=actual)]
        except OSError as exc:
            status.level = DiagnosticStatus.ERROR
            status.message = f"cannot read config: {exc}"
        msg = DiagnosticArray()
        msg.header.stamp = self.get_clock().now().to_msg()
        msg.status = [status]
        self._pub.publish(msg)


def main():
    rclpy.init()
    rclpy.spin(SafetyConfigAuditor())


if __name__ == "__main__":
    main()
```

Behavior of message constants (for example the type of `DiagnosticStatus.OK`) may vary between ROS 2 distributions, so test on your target distribution.

### Regulatory Context

| Region | Main instruments | Notes |
| --- | --- | --- |
| European Union | Machinery Directive 2006/42/EC; Machinery Regulation (EU) 2023/1230, which applies from 20 January 2027 | EN ISO 10218-1/-2:2025 exist as European adoptions. Presumption of conformity depends on citation in the Official Journal [Unverified: check current citation status]. The Regulation adds requirements on software and cybersecurity aspects of safety. |
| United States | OSHA general duty and machine-guarding rules; ANSI/A3 R15.06 | R15.06 adopts the ISO 10218 series [Unverified: confirm edition and any national deviations]. |
| Other regions | National adoptions and national regulations | Confirm local rules with a conformity-assessment body or authority. |

Responsibilities:

- The robot manufacturer is responsible for Part 1 compliance of the robot as partly completed machinery and for supplying clear safety information.
- The integrator (or whoever puts the application into service) is responsible for the application risk assessment, safeguarding, validation, and documentation, and for CE marking or equivalent for the integrated machine where required.
- The end user is responsible for operating within the validated envelope and for managing changes.

### Worked Example: Collaborative Palletizing Cell

**Example**

Scenario: a Class II robot with a vacuum gripper palletizes cartons. An operator replaces pallets at one station while the robot works at another. Cartons weigh up to 5 kg.

Steps:

1. **Define limits and tasks.** Automatic palletizing, operator pallet exchange every 4 minutes, weekly maintenance.
2. **Identify hazards.** Impact and clamping between arm and operator, dropped cartons, gripper pinch points, unexpected restart during pallet exchange.
3. **Choose risk reduction.** Rounded gripper housing and payload limit (design). Safety laser scanner with two zones and SSM at the pallet-exchange side (safeguarding). Floor marking and training (information).
4. **Specify safety functions.**
   - SF-01: protective stop on scanner intrusion into the stop zone, achieving the PL from the risk assessment.
   - SF-02: safety-rated speed limit of 0.25 m/s TCP when a person is in the reduced-speed zone.
   - SF-03: restart only after the zone is clear and an explicit reset is given.
5. **Compute distances.** Measure $T_s$ and $S_s$ at worst-case payload and pose. Compute $S_p$ with the SSM formula. Place scanner zones at least $S_p$ from the hazard, adding safety margins required by the standard.
6. **Check PFL assumptions** if any contact is accepted near the pallet-exchange area. Measure force and pressure at the gripper edges and the arm links at the speeds of SF-02.
7. **Implement.** The safety controller reads scanner outputs over safety I/O and commands the robot's safety-rated stop and speed limit. The ROS 2 layer reads the safety state, slows its planned motions before the zone boundary using the advisory limiter, and logs all safety events.
8. **Verify and validate.** Test stop distance at multiple payloads and brake conditions, test intrusion with the specified test objects, test fault cases (scanner fault, loss of ROS 2 process, safety I/O wiring fault), and test the restart logic.
9. **Document and control changes.** Record the safety configuration checksum, risk assessment, test reports, and user information. Define triggers for re-validation.

**Output**

Deliverables for the cell:

```text
palletizing_cell_01/
├── risk_assessment/risk_assessment_rev7.xlsx
├── safety_requirements/SRS.md                # SF-01..SF-03, PL, reaction times
├── pl_calculations/SF-01_pl.xlsx
├── config/safety_config_approved.xml         # checksum recorded at commissioning
├── validation/
│   ├── stopping_distance_report.pdf
│   ├── zone_detection_report.pdf
│   ├── fault_injection_report.pdf
│   └── pfl_measurements.pdf                  # only if contact is accepted
├── user_information/operating_manual.pdf
└── change_log.md                             # triggers and re-validation records
```

### Anti-Patterns

| Anti-pattern | Problem | Remedy |
| --- | --- | --- |
| Treating "collaborative robot" as a safety certificate | Safety depends on the application, tool, and task | Assess and validate the complete application |
| Implementing a protective function in a ROS 2 node | General-purpose software and middleware cannot achieve the required PL | Implement in a safety-rated controller or device |
| Using a general-purpose camera detector as the only human-detection sensor | Not safety-rated; failures are not detected | Use certified safety sensors; use vision only for non-safety optimization |
| Assuming stopping time or distance from a datasheet | Real values vary with payload, pose, speed, and brake wear | Measure at worst-case conditions |
| Ignoring the tool and workpiece | Gripper, cutter, or sharp edge dominates the risk | Include end-effector and workpiece hazards |
| Reusing PFL limits without checking contact area and location | Pressure and body region change the limit | Evaluate force and pressure per contact location |
| Changing payload or tool without re-assessment | Invalidates stopping distances and force measurements | Change control with re-validation triggers |
| Unprotected safety configuration | Accidental or malicious limit changes | Authentication, checksum, controlled change process |
| Bypassing a nuisance stop in software | Removes the protective function | Fix the cause (layout, zone sizing, advisory slowdown) |
| Relying on signage for high risks | Information for use is the weakest measure | Apply design and safeguarding first |
| Citing only the 2011 editions or only ISO/TS 15066 | Outdated for current contracts and markets | Reference the 2025 editions and document any gap analysis |
| Testing only in simulation | Simulation cannot confirm sensor, brake, and contact behavior | Add physical validation |

### Review Checklist

- Is the assessed object the whole application (robot, tool, workpieces, task, layout), with limits and lifecycle phases defined?
- Does the risk assessment follow ISO 12100, with the risk reduction hierarchy applied in order?
- Is the robot Class I or Class II, and is that consistent with the intended application?
- Does each safety function have an ID, a required PL, an architecture, a reaction time, and a defined failure behavior?
- Is the achieved PL documented with a PFH_D calculation and diagnostic assumptions?
- Are the collaborative functions (monitored stop, hand guiding, SSM, PFL) selected and justified per task, with transitions tested?
- For SSM: are reaction time, stopping time, stopping distance, and sensor uncertainty measured and reflected in $S_p$?
- For PFL: are force and pressure limits checked per body region and contact type, with measurements at relevant locations?
- Are end-effector, workpiece, and manual load/unload hazards addressed?
- Is human detection performed by safety-rated sensors?
- Is the safety configuration protected, checksummed, and under change control?
- Are cybersecurity measures sized to the Security Levels for safety-relevant control parts?
- Is the ROS 2 layer architecturally unable to weaken any safety function, and does loss of that layer lead to a safe state via the safety layer?
- Are verification and validation evidence and traceability complete?
- Are re-validation triggers defined for any change to the robot, tool, payload, layout, task, or software?
- Is the regulatory basis (Directive or Regulation, harmonized standards, national rules) confirmed for the target market?

**Key Points**

- The 2025 editions of ISO 10218-1 (robot) and ISO 10218-2 (application) replace the 2011 editions, with the application, not the robot alone, as the assessed object.
- Most of ISO/TS 15066 now lives in ISO 10218-2, and the vocabulary shifts from "collaborative robot" to "collaborative application".
- Risk assessment under ISO 12100 drives every requirement. Inherently safe design comes first, safeguarding second, information for use last.
- Robots are classified as Class I (≤ 10 kg, ≤ 50 N, ≤ 250 mm/s) or Class II, which scales functional safety demands.
- Functional safety uses Performance Level (ISO 13849-1) and architecture categories, with a risk-based, per-function approach in the 2025 editions.
- The collaborative safety functions are hand guiding control, speed and separation monitoring, and power and force limiting, supported by the safety-rated monitored stop.
- SSM depends on measured reaction and stopping behavior: $S_p = S_h + S_r + S_s + C + Z_d + Z_r$. PFL depends on biomechanical limits: $v_{rel,max} = F_{max}/\sqrt{k\mu}$.
- Cybersecurity applies to the extent it affects safety, with IEC 62443 Security Levels as the reference.
- Software architecture must keep safety functions in safety-rated components, with ROS 2 handling planning, perception, HMI, diagnostics, and advisory limiting only.
- Validation is physical and application-specific, and any change to robot, tool, payload, layout, task, or safety software triggers re-evaluation.

**Conclusion**

ISO 10218 turns "can a person and a robot share space safely?" into a structured engineering process. Risk assessment sets the required risk reduction, robot class and Performance Level set the reliability of each safety function, and the collaborative functions define how contact or proximity is controlled. For robotics software teams, the central discipline is separation of concerns: protective functions run in safety-rated hardware and software with defined PL, while ROS 2 provides intelligence, efficiency, and observability around that boundary without ever being the barrier between a person and a hazard. Success depends on measured data (stopping times, contact forces), controlled safety configuration, documented change management, and validation on the real application against the current editions of the standards and local regulations.

**Related Topics**

- ISO 12100 risk assessment methods and risk-estimation techniques
- ISO 13849-1 Performance Level calculation and diagnostic coverage
- IEC 61508 and IEC 62061 software lifecycle for safety-related programmable systems
- Safety-rated sensing: IEC 61496 laser scanners and vision-based protective devices
- Safety fieldbus protocols (PROFIsafe, CIP Safety, FSoE) and the black channel principle
- Safe motion functions in drives (IEC 61800-5-2)
- Biomechanical limits, force and pressure measurement devices, and PFL validation procedures
- Mobile manipulators and the combination of ISO 10218 with AMR safety standards
- IEC 62443 security levels and secure update processes for robot controllers
- SROS2 and DDS-Security for the non-safety data plane
- EU Machinery Regulation (EU) 2023/1230 and CE marking of integrated machinery
- Safety case construction and traceability tooling for robotics projects