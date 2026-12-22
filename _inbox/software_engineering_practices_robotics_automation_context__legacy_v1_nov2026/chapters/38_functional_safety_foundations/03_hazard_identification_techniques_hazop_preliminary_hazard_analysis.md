## Hazard Identification Techniques (HAZOP, Preliminary Hazard Analysis)


### Overview

**Hazard identification** is the activity of systematically finding the potential sources of harm in a system, together with the situations and events through which that harm could occur. Every later safety activity (risk estimation, safety function specification, verification, validation) can only address hazards that were identified first. A hazard that is never identified is never mitigated.

This topic covers two complementary techniques:

- **Preliminary Hazard Analysis (PHA):** an early, top-down, mostly qualitative study done when only a concept and rough architecture exist. It answers "what could go wrong with this kind of system, in this environment, doing this job?"
- **Hazard and Operability study (HAZOP):** a structured, team-based examination of a defined design, using **guide words** applied to **parameters** at **study nodes** to generate **deviations** from the design intent. It answers "how could this specific design behave differently from what we intend, and what happens then?"

In robotics and automation, these techniques apply to industrial manipulators, collaborative cells, AMRs and AGVs, drones, exoskeletons, and automated production lines. Software engineers participate because many deviations are software or data-flow deviations: stale sensor data, wrong units, wrong coordinate frame, missing heartbeat, duplicated commands, or an unexpected mode transition.

**Terminology note:** Names, scales, and required work products differ between IEC 61882 (HAZOP), MIL-STD-882E (system safety), ISO 12100, ISO 10218, ISO 26262, and SAE ARP4761. The material below captures the common structure. Consult the edition applicable to your certification path for normative wording.

### Core Terminology

| Term | Definition (paraphrased) | Robotics Example |
| --- | --- | --- |
| Harm | Physical injury or damage to the health of people, or damage to property or the environment | Crushed hand, collision damage |
| Hazard | A potential source of harm | Moving arm with stored kinetic energy; Li-ion battery pack |
| Hazardous situation | Circumstance in which a person, property, or environment is exposed to a hazard | Operator reaches into an energized cell |
| Hazardous event | Event that can cause harm when it occurs in a hazardous situation | Arm starts while the operator's hand is inside the workspace |
| Risk | Combination of the probability of occurrence of harm and the severity of that harm | Crushing risk at a loading station |
| Safety function | Function intended to achieve or maintain a safe state for a specific hazardous event | Protective stop on scanner intrusion |
| Study node | A section of the design examined in a HAZOP, with a stated design intent | Velocity command interface between planner and drive controller |
| Design intent | Description of how a node is meant to behave | "Deliver a bounded, fresh velocity command every 20 ms" |
| Parameter | A property of the node that describes its behavior | Velocity, force, message timing, mode |
| Guide word | A short word that prompts a particular kind of departure from the intent | MORE, LATE, REVERSE |
| Deviation | Parameter combined with guide word, describing a departure from the design intent | "Velocity MORE than the limit of the active mode" |
| Cause | A reason the deviation could occur | Unit error in planner; parameter misconfiguration |
| Consequence | Result of the deviation if no safeguard acts | Robot exceeds safe speed near a person |
| Safeguard | Existing design feature that prevents the cause, detects the deviation, or limits the consequence | Independent velocity clamp in the safety-rated controller |
| Preliminary Hazard List (PHL) | Initial list of hazards, often the first part of a PHA | Brainstormed list from energy sources |
| Hazard log | Living record of hazards, risk estimates, mitigations, and status | Spreadsheet, database, or version-controlled data files |

**Key distinction:** a **hazard** is a potential source of harm, not the harm itself. "Fast-moving arm" is a hazard, "arm moves while a hand is in the workspace" is a hazardous event, and "fractured hand" is harm.

### Where Hazard Identification Fits

Hazard identification runs throughout a project, with different techniques suited to different maturity levels of the design.

```mermaid
flowchart LR
    C["Concept and scope"] --> PHA["Preliminary hazard list and PHA"]
    PHA --> SR["Initial safety requirements"]
    SR --> D["Design definition: architecture, interfaces, data flows"]
    D --> HZ["HAZOP of nodes and interfaces"]
    D --> FM["FMEA and FTA"]
    HZ --> RR["Refined safety requirements and design changes"]
    FM --> RR
    RR --> V["Verification and validation"]
    V --> OP["Operation and incident feedback"]
    OP -. "update hazards" .-> PHA
```

| Project Stage | Information Available | Suitable Technique |
| --- | --- | --- |
| Concept | Intended use, environment, rough capabilities | Checklists, what-if, PHA |
| Early architecture | Subsystems, energy sources, operating modes | PHA refinement, functional hazard assessment |
| Detailed design | Interfaces, data flows, state machines, wiring | HAZOP (including software and control variants), FMEA, FTA |
| Implementation and test | Code, configuration, test results | Fault injection, STPA on the actual control structure |
| Operation | Field data, incidents, near misses | Review and update of hazard log, task-based re-analysis |

### Principles of Effective Hazard Identification

1. **Define the boundary first.** State the system limits: intended use, users, environment, space, time, interfaces to other machines, and life cycle phases.
2. **Cover all operating modes.** Automatic operation, manual or teach mode, setup, recovery from faults, maintenance, cleaning, transport, commissioning, and decommissioning. Many injuries occur during non-routine tasks when guards are bypassed and people are closest to the machine.
3. **Include reasonably foreseeable misuse.** Defeating an interlock to save time, taping down an enabling switch, using the robot for an unintended payload, or entering the cell through an unguarded gap.
4. **Use multiple viewpoints.** Mechanical, electrical, software, operations, maintenance, and safety specialists find different hazards.
5. **Use more than one technique.** Top-down, bottom-up, and deviation-based techniques have different blind spots.
6. **Separate identification from evaluation.** Brainstorm first, then estimate risk. Premature dismissal ("that can never happen") is a common source of missed hazards.
7. **Record rationale, including for dismissed items.** A hazard judged not credible needs a stated reason so a reviewer can challenge it.
8. **Keep the analysis alive.** Design changes, new variants, software updates, and field incidents all trigger a re-review.

### Preliminary Hazard Analysis (PHA)

#### Purpose and Timing

A PHA is performed early, often as soon as a concept description and a rough list of functions and components exist. Its goals:

- Identify hazards and hazardous events while design choices are still cheap to change.
- Give an initial, rough risk ranking to prioritize design effort.
- Drive **inherently safe design** choices (lower speed, lower payload, no pinch points) before safeguards are needed.
- Seed the **hazard log** and provide inputs to the first safety requirements.
- Identify applicable standards and the likely integrity targets.

Related names: the PHA is often preceded by a **Preliminary Hazard List (PHL)**. Aerospace practice uses **Functional Hazard Assessment (FHA)**, and the automotive standard ISO 26262 uses **Hazard Analysis and Risk Assessment (HARA)**, which have a similar role at the concept stage.

#### Inputs

| Input | Use |
| --- | --- |
| Concept of operations, use cases | Defines tasks, users, and environment |
| System boundary and interface list | Defines what is in scope |
| Preliminary architecture and component list | Identifies energy sources, actuators, sensors |
| Operating modes and life cycle phases | Ensures all modes are analyzed |
| Lessons learned from similar systems, incident databases | Reveals hazards that were already experienced elsewhere |
| Applicable standards and hazard lists | Provides checklists and expected safety functions |
| Regulatory and customer requirements | Sets scope and acceptance criteria |

#### Method

```mermaid
flowchart TD
    A["Define system boundary, modes, and environment"] --> B["Collect inputs: concept, similar systems, incident data, standards"]
    B --> C["Identify hazard sources using energy checklists and hazard lists"]
    C --> D["Describe hazardous situations, hazardous events, and potential harm"]
    D --> E["Estimate severity and likelihood, assign initial risk"]
    E --> F["Propose mitigations and candidate safety functions"]
    F --> G["Estimate residual risk"]
    G --> H{"Residual risk acceptable?"}
    H -- "No" --> F
    H -- "Yes" --> I["Record in hazard log and hand off to requirements"]
```

#### Hazard Source Checklist (Energy-Based)

A productive way to find hazards is to enumerate **energy sources and hazardous substances** and ask where uncontrolled release could reach a person or asset.

| Energy / Source | Robotics Examples | Typical Harm |
| --- | --- | --- |
| Kinetic (moving mass) | Arm sweeps, AMR travel, falling or thrown payload, rotating tool | Impact, crushing, shearing |
| Potential (gravity) | Vertical axis, suspended load, spring-loaded mechanism | Crushing when brake or support fails |
| Electrical | High-voltage bus, drive capacitors, exposed live parts | Shock, burns, arcing |
| Thermal | Hot motors, heated tools, battery packs, welding | Burns, fire |
| Pressure | Pneumatic grippers, hydraulic systems | Impact, whiplash of hoses, injection injuries |
| Chemical / battery | Li-ion cells, coolants, process materials | Fire, toxic release, chemical burns |
| Radiation | Class 3B/4 lasers, UV curing, LiDAR (eye safety classes) | Eye injury |
| Noise and vibration | Pneumatics, ultrasonic tools | Hearing loss, vibration syndrome |
| Ergonomic | Awkward postures at loading stations | Musculoskeletal injury |
| Information / control | Wrong command, wrong mode, loss of position knowledge | Any of the above, indirectly |
| Cybersecurity | Unauthorized command or configuration change | Any of the above, via a compromised safety function |
| Environment | Dust, wet floors, slopes, explosive atmosphere, lighting | Slips, ignition, sensor blindness |

General hazard lists, such as the examples of hazards, hazardous situations, and hazardous events in ISO 12100 (an informative annex), complement the energy approach.

#### Operating Modes and Life Cycle Phases to Cover

| Phase | Questions to Ask |
| --- | --- |
| Transport and installation | Lifting, stability, uncontrolled motion during commissioning |
| Commissioning and teaching | Who is inside the workspace? At what speed? Which safeguards are muted or reduced? |
| Normal automatic operation | Who can enter? How do they enter? What happens if a person is detected? |
| Collaborative operation | Contact types (transient, quasi-static), body regions, force and pressure limits |
| Fault recovery and jam clearing | Does recovery require entering the cell while energy is present? |
| Maintenance and cleaning | Lockout, stored energy, software modes that allow motion with doors open |
| Software update and reconfiguration | Can a parameter change silently reduce protection? |
| Decommissioning | Stored energy, battery disposal |

#### Severity and Likelihood Scales

The following scales follow the general pattern of MIL-STD-882E style system safety analysis. Organizations tailor definitions to their domain, and the standard's own tables should be used when claiming compliance.

| Severity | Category | Illustrative Definition |
| --- | --- | --- |
| I | Catastrophic | Death or permanent total disability |
| II | Critical | Permanent partial disability or serious injury requiring hospitalization |
| III | Marginal | Injury requiring medical treatment, lost work time |
| IV | Negligible | First-aid level injury or minor property damage |

| Likelihood | Level | Illustrative Definition |
| --- | --- | --- |
| A | Frequent | Expected to occur often during the life of the system |
| B | Probable | Expected to occur several times |
| C | Occasional | Likely to occur at some point |
| D | Remote | Unlikely, but possible |
| E | Improbable | So unlikely it can be assumed not to occur, though not impossible |

**Risk matrix (illustrative, MIL-STD-882E-style):**

| Severity \ Likelihood | A | B | C | D | E |
| --- | --- | --- | --- | --- | --- |
| I Catastrophic | High | High | High | Serious | Medium |
| II Critical | High | High | Serious | Medium | Medium |
| III Marginal | Serious | Serious | Medium | Medium | Low |
| IV Negligible | Medium | Medium | Medium | Low | Low |

Risk ranking is an aid to prioritize attention and to decide who may accept a residual risk. It is not a substitute for the normative risk estimation method of the applicable machinery, robot, or functional safety standard. Likelihood estimates early in a project are judgments, so record the rationale and the assumptions.

For a refined likelihood, the probability of harm is often decomposed into three factors:

$$P_{harm} = P_{exposure} \times P_{event} \times P_{no\ avoidance}$$

Exposure is how often a person is in the hazard zone, event is how likely the triggering failure or condition is, and no avoidance is the chance the person cannot avoid or limit the harm. Each factor suggests a different class of mitigation: access control, reliability, or slower and more visible motion.

#### PHA Worksheet

| Column | Content |
| --- | --- |
| ID | Unique identifier (for example PHA-001) |
| Subsystem / function | Where the hazard originates |
| Operating mode / phase | Mode in which it applies |
| Hazard (source) | The energy or condition |
| Hazardous situation | Who or what is exposed |
| Hazardous event | The triggering event |
| Potential harm | Worst credible harm |
| Initial severity, likelihood, risk | Before additional mitigation |
| Existing / proposed mitigation | Design choice, safeguard, or information |
| Candidate safety function | Function that may be derived |
| Residual severity, likelihood, risk | After mitigation |
| Owner, status, notes | Accountability and assumptions |

#### Worked Example: Autonomous Mobile Manipulator in a Warehouse

**System:** an AMR carrying a 6-axis arm that picks totes from shelves. People work in the same aisles.

| ID | Hazard | Hazardous Situation | Hazardous Event | Potential Harm | Initial Risk | Mitigation (Inherent, Safeguard, Information) | Residual Risk |
| --- | --- | --- | --- | --- | --- | --- | --- |
| PHA-001 | Arm motion | Picker reaches into the shelf bay the arm is serving | Arm moves toward the shelf while a hand is present | Crush, impact to hand or arm | II-B High | Limit arm speed and force near people; safety-rated scanner for presence detection; protective stop | II-E Medium |
| PHA-002 | AMR travel | Pedestrian crosses the aisle | AMR does not stop or slow in time | Impact, fall | I-C High | Speed limit by zone; safety LiDAR with speed-dependent protective fields; audible and visual indication | I-E Medium |
| PHA-003 | Battery energy | Charging in an unattended bay | Cell fault leads to thermal runaway | Fire, toxic fumes | I-D Serious | Battery management system with independent protection; temperature monitoring; fire-resistant charging area | I-E Medium |
| PHA-004 | Gripper force | Operator hand between gripper and tote during manual adjustment | Gripper closes unexpectedly | Finger crush | III-B Serious | Force-limited gripper; manual mode requires enabling device; software interlock | III-D Medium |
| PHA-005 | Suspended payload | Person beneath the raised arm during maintenance | Holding brake fails or torque is removed | Impact, crushing | II-C Serious | Brake with periodic test; mechanical lock for maintenance; STO | II-E Medium |
| PHA-006 | Unintended motion | Technician performs maintenance with software access enabled | Remote command moves axes during maintenance | Crush, impact | I-C High | Maintenance mode that inhibits remote motion; lockout of drives; authenticated mode change | I-D Serious (requires further reduction) |

PHA-006 illustrates a typical PHA outcome: the residual risk after the first set of mitigations is still not acceptable, so the item stays open and generates new requirements (for example, a physical lockout and independent verification of the maintenance mode).

**Example:** a minimal hazard-log model that looks up risk from the matrix, ranks hazards, and flags unacceptable residual risk.

```python
from dataclasses import dataclass

MATRIX = {
    "I":   {"A": "High",    "B": "High",    "C": "High",    "D": "Serious", "E": "Medium"},
    "II":  {"A": "High",    "B": "High",    "C": "Serious", "D": "Medium",  "E": "Medium"},
    "III": {"A": "Serious", "B": "Serious", "C": "Medium",  "D": "Medium",  "E": "Low"},
    "IV":  {"A": "Medium",  "B": "Medium",  "C": "Medium",  "D": "Low",     "E": "Low"},
}
RANK = {"High": 4, "Serious": 3, "Medium": 2, "Low": 1}


@dataclass
class Hazard:
    id: str
    init_sev: str
    init_lik: str
    res_sev: str
    res_lik: str

    @property
    def initial(self):
        return MATRIX[self.init_sev][self.init_lik]

    @property
    def residual(self):
        return MATRIX[self.res_sev][self.res_lik]


hazards = [
    Hazard("PHA-001", "II",  "B", "II",  "E"),
    Hazard("PHA-002", "I",   "C", "I",   "E"),
    Hazard("PHA-003", "I",   "D", "I",   "E"),
    Hazard("PHA-004", "III", "B", "III", "D"),
    Hazard("PHA-005", "II",  "C", "II",  "E"),
    Hazard("PHA-006", "I",   "C", "I",   "D"),
]

for h in sorted(hazards, key=lambda x: (-RANK[x.initial], x.id)):
    flag = "  <-- further reduction required" if RANK[h.residual] >= RANK["Serious"] else ""
    print(f"{h.id} initial={h.init_sev}-{h.init_lik}:{h.initial} "
          f"residual={h.res_sev}-{h.res_lik}:{h.residual}{flag}")
```

**Output**

```text
PHA-001 initial=II-B:High residual=II-E:Medium
PHA-002 initial=I-C:High residual=I-E:Medium
PHA-006 initial=I-C:High residual=I-D:Serious  <-- further reduction required
PHA-003 initial=I-D:Serious residual=I-E:Medium
PHA-004 initial=III-B:Serious residual=III-D:Medium
PHA-005 initial=II-C:Serious residual=II-E:Medium
```

#### PHA Outputs

- A hazard log with hazards, hazardous events, harm, and risk estimates.
- Design recommendations (inherent safety measures to adopt immediately).
- Candidate safety functions with preliminary safe states.
- A list of applicable standards and preliminary integrity targets.
- Assumptions and open questions to be resolved in later analyses.
- Inputs to the verification and validation plan (what must be demonstrated).

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Available early, when design changes are cheap | Depends on the experience and imagination of the participants |
| Low effort per hazard | Coarse and qualitative, with uncertain likelihood estimates |
| Good coverage of energy sources and environmental hazards | Does not examine detailed interfaces or software behavior |
| Establishes the hazard log and traceability anchor | May miss hazards that emerge from component interactions |
| Can be done with limited design information | Must be refined and re-run as the design evolves |

### Hazard and Operability Study (HAZOP)

#### Origin and Standards

HAZOP originated in the chemical process industry in the 1960s, where teams examined piping and instrumentation diagrams for deviations of flow, pressure, temperature, and level. It was later generalized. IEC 61882 is the application guide for HAZOP studies. Adaptations exist for programmable electronic systems and software (for example, UK Defence Standard 00-58 for HAZOP of systems with programmable elements, whose current status should be verified), for control systems (**CHAZOP**), and for software service failure analysis (**SHARD**, Software Hazard Analysis and Resolution in Design).

HAZOP is a good fit for robotics because a robot system is a network of interacting elements (sensors, controllers, drives, networks, software modules) with defined intended behavior at each interface. Each interface can be examined for departures from that behavior.

#### Concepts and Vocabulary

A HAZOP session repeatedly executes this pattern:

1. Pick a **study node** (a part of the design with a clear function).
2. State its **design intent** (what it is supposed to do).
3. For each **parameter** of the node, apply each **guide word** to form a **deviation**.
4. If the deviation is meaningful, identify **causes**, **consequences**, existing **safeguards**, and decide whether **actions** are needed.
5. Record everything in a worksheet and continue.

The method is deliberately **creative but systematic**. The guide words stimulate imagination, and the structure ensures nothing is skipped.

#### Guide Words

IEC 61882 lists the following basic guide words. The wording below is paraphrased.

| Guide Word | General Meaning | Robotics / Software Example |
| --- | --- | --- |
| NO / NOT | Complete negation of the intent | Command not sent; sensor delivers no data; brake does not release |
| MORE | Quantitative increase | Speed above limit; force above limit; message rate too high |
| LESS | Quantitative decrease | Insufficient holding torque; reduced sensor range; low battery voltage |
| AS WELL AS | Qualitative increase: something extra happens | Extra axis moves; duplicate message; ghost object detected |
| PART OF | Qualitative decrease: only part of the intent is achieved | Only one channel of a dual-channel input; partial point cloud; truncated message |
| REVERSE | Logical opposite | Direction reversed; polarity inverted; "clear" and "occupied" swapped |
| OTHER THAN | Complete substitution | Wrong coordinate frame; wrong units; wrong mode; wrong robot ID |
| EARLY | Happens earlier than intended relative to clock time | Gripper closes early; timeout fires prematurely |
| LATE | Happens later than intended relative to clock time | Stale sensor data; delayed stop command; watchdog serviced late |
| BEFORE | Happens earlier in a sequence | Motion enabled before brake release is confirmed |
| AFTER | Happens later in a sequence | Command applied after a stop was requested |

Teams often add domain-specific guide words (for example SPURIOUS, STUCK, OUT OF RANGE, CORRUPTED, OUT OF ORDER, DUPLICATED) when the basic set does not prompt useful thinking. Customization should be agreed and documented before the sessions.

#### Parameters for Robotic and Software Systems

Process-industry parameters (flow, pressure, temperature, level) must be replaced or extended with parameters that match the system.

| Category | Parameters | Typical Deviations |
| --- | --- | --- |
| Motion | Velocity, acceleration, position, trajectory, direction | Exceeds limit, wrong direction, overshoot, drift |
| Force and energy | Force, torque, pressure, current, stored energy | Excess grip force, loss of holding torque |
| Data and messages | Content, value, units, frame, validity flag | Wrong units, NaN, stale, corrupted, truncated |
| Timing | Latency, period, jitter, timeout, deadline | Late, early, missed cycle, stalled loop |
| Sequence and state | Mode, state transition, handshake, initialization order | Out-of-order, wrong mode, missing acknowledgement |
| Sensing | Detection range, field geometry, resolution, calibration | Missed detection, false detection, wrong field active |
| Power | Voltage, current, supply continuity | Sag, brownout, loss of one supply of several |
| Communication | Link availability, bandwidth, redundancy | Network partition, congestion, babbling node |
| Configuration | Parameters, safety configuration checksum, software version | Wrong version, unauthorized change |
| Human interaction | Commands, acknowledgments, indicators | Ambiguous indicator, accidental activation, bypass |

#### Node Selection

Good nodes have a **single, describable design intent**. Typical nodes in a robotic system:

- Each **sensor-to-controller** link (for example safety scanner to safety controller).
- Each **controller-to-actuator** link (for example velocity command to drive).
- Each **safety function chain** (input, logic, output).
- Each **operating mode transition** (automatic to manual, normal to recovery).
- Each **human-machine interface** (teach pendant, enabling device, mode switch, status lamps).
- Each **power distribution segment** (battery to drives, charger to battery).
- Each **external interface** (fleet manager command, PLC handshake, conveyor handoff).
- Each **software component boundary** with a defined data contract (for example a message topic or service).

Nodes that are too large dilute the study, and nodes that are too small waste time. A node count of tens to a few hundred is common for a complete robot system [Inference: depends heavily on system complexity and the study's objectives].

#### Team and Roles

| Role | Responsibility |
| --- | --- |
| Study leader (facilitator) | Knows the method, keeps the structure, manages time and conflicts, does not own the design |
| Scribe (recorder) | Captures deviations, causes, consequences, safeguards, and actions accurately |
| Design engineers (mechanical, electrical, software) | Explain the design intent and behavior |
| Operations / maintenance representative | Brings real-world usage, workarounds, and misuse |
| Safety engineer | Links findings to hazards, safety functions, and standards |
| Independent reviewer (optional but valuable) | Challenges assumptions and judges completeness |

Practice varies, but teams of roughly four to eight people are common. Larger groups slow the session, and smaller groups miss perspectives. Sessions are usually kept to a few hours at a time to limit fatigue.

#### Procedure

```mermaid
flowchart TD
    A["Define scope, objectives, team, and reference documents"] --> B["Divide system into study nodes"]
    B --> C["Select node and state its design intent"]
    C --> D["Select parameter"]
    D --> E["Apply guide word to form a deviation"]
    E --> F{"Meaningful deviation?"}
    F -- "No" --> G["Record as not applicable with rationale"]
    F -- "Yes" --> H["Identify causes, consequences, and safeguards"]
    H --> I["Rate risk if required and define actions"]
    I --> G
    G --> J{"More guide words?"}
    J -- "Yes" --> E
    J -- "No" --> K{"More parameters?"}
    K -- "Yes" --> D
    K -- "No" --> L{"More nodes?"}
    L -- "Yes" --> C
    L -- "No" --> M["Issue report and track actions to closure"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 290" width="760" height="290" role="img">
<title>HAZOP Deviation Generation (svg_diagram)</title>
<rect x="1" y="1" width="758" height="288" fill="#ffffff" stroke="#999999" />
<text x="380" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#000000">HAZOP Deviation Generation (svg_diagram)</text>
<rect x="16" y="52" width="128" height="76" rx="6" fill="#eef4fb" stroke="#333333" stroke-width="1.5" />
<text x="80" y="82" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#000000">Study node</text>
<text x="80" y="102" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">with stated</text>
<text x="80" y="116" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">design intent</text>
<rect x="164" y="52" width="128" height="76" rx="6" fill="#eef4fb" stroke="#333333" stroke-width="1.5" />
<text x="228" y="82" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#000000">Parameter</text>
<text x="228" y="102" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">velocity, timing,</text>
<text x="228" y="116" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">state, force</text>
<rect x="312" y="52" width="128" height="76" rx="6" fill="#fdf3e3" stroke="#333333" stroke-width="1.5" />
<text x="376" y="82" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#000000">Guide word</text>
<text x="376" y="102" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">NO, MORE, LATE,</text>
<text x="376" y="116" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">REVERSE, ...</text>
<rect x="460" y="52" width="128" height="76" rx="6" fill="#fbeaea" stroke="#333333" stroke-width="1.5" />
<text x="524" y="82" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#000000">Deviation</text>
<text x="524" y="102" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">parameter +</text>
<text x="524" y="116" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">guide word</text>
<rect x="608" y="52" width="136" height="76" rx="6" fill="#eaf6ec" stroke="#333333" stroke-width="1.5" />
<text x="676" y="76" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#000000">Analysis</text>
<text x="676" y="94" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">causes, consequences,</text>
<text x="676" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">safeguards,</text>
<text x="676" y="122" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">actions</text>
<line x1="144" y1="90" x2="162" y2="90" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="292" y1="90" x2="310" y2="90" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="440" y1="90" x2="458" y2="90" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />
<line x1="588" y1="90" x2="606" y2="90" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />
<rect x="16" y="156" width="728" height="62" rx="6" fill="#f7f7f7" stroke="#999999" />
<text x="30" y="178" font-family="sans-serif" font-size="12" font-weight="bold" fill="#000000">Example</text>
<text x="30" y="196" font-family="sans-serif" font-size="12" fill="#000000">Node: velocity command to drive controller. Parameter: velocity. Guide word: MORE.</text>
<text x="30" y="210" font-family="sans-serif" font-size="12" fill="#000000">Deviation: velocity above the limit of the active mode. Cause: unit error. Safeguard: independent clamp.</text>

<text x="380" y="250" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#000000`">Repeat for every guide word, every parameter, and every node. Non-meaningful deviations are recorded as not applicable.</text>

<path d="M 676 130 L 676 142 L 80 142 L 80 130" fill="none" stroke="`#777777`" stroke-width="1.2" stroke-dasharray="4,3" />

</svg>

#### HAZOP Worksheet

| Column | Content |
| --- | --- |
| Node ID and name | Identifier and short description |
| Design intent | Stated function, including limits and timing |
| Parameter | Property under study |
| Guide word | Prompt applied |
| Deviation | Parameter and guide word interpreted for this node |
| Causes | Credible reasons (faults, errors, misuse, environment) |
| Consequences | Effects on the system and, ultimately, on people and assets |
| Existing safeguards | Prevention, detection, and mitigation already in the design |
| Risk (severity, likelihood) | Optional, depending on study scope |
| Recommendations / actions | New requirement, design change, test, or further analysis |
| Owner and due date | Accountability |
| Status | Open, in progress, closed with evidence |

#### Planning Effort

The number of deviation prompts grows combinatorially, so planning matters. Let $n$ be the number of nodes, $p_i$ the number of parameters of node $i$, and $g_{ij}$ the number of guide words applied to parameter $j$ of node $i$:

$$N_{prompts} = \sum_{i=1}^{n} \sum_{j=1}^{p_i} g_{ij}$$

If a fraction $f$ of prompts is judged meaningful and the average discussion time per meaningful deviation is $\bar{t}$ (non-meaningful prompts take much less time):

$$E \approx f \cdot N_{prompts} \cdot \bar{t}$$

**Example:** 24 nodes, an average of 5 parameters per node, and 9 applicable guide words per parameter give $N_{prompts} = 24 \times 5 \times 9 = 1080$. With $f = 0.6$ and $\bar{t} = 2$ minutes, $E \approx 0.6 \times 1080 \times 2 = 1296$ minutes, which is about 21.6 hours, or roughly 7 to 8 three-hour sessions [Inference: planning estimate only; real effort depends on team, documentation, and how aggressively the team prunes non-meaningful prompts]. Reducing effort sensibly means building an **applicability matrix** of which guide words are meaningful for each parameter type, not skipping nodes.

#### Worked Example 1: Safety Scanner Link (Hardware / Safety Function Node)

**Node N-07:** Safety laser scanner to safety controller, dual-channel protective field status.

**Design intent:** Deliver the protective field status over two independent channels at least every 10 ms. A person inside the protective field produces a stop request in both channels.

| Parameter | Guide Word | Deviation | Possible Causes | Consequences | Existing Safeguards | Actions |
| --- | --- | --- | --- | --- | --- | --- |
| Field status signal | NO / NOT | No signal on either channel | Cable break, scanner power loss | Controller cannot tell whether a person is present. If interpreted as "clear", a person goes undetected | Dual-channel outputs with test pulses; absence designed to mean "intrusion" | Verify fail-safe interpretation of loss of signal; fault-injection test by disconnecting cable |
| Timing | LATE | Field status delivered after its deadline | Bus congestion, controller overload | Longer total stopping time; the safety distance calculation no longer holds | Timeout on signal age; response time included in the distance calculation | Add and test a maximum-age check; measure worst-case response time |
| Field status polarity | REVERSE | "Clear" reported while the field is occupied | Wiring or configuration error, wrong output polarity setting | Person undetected; robot continues at full speed | Commissioning test with test object | Add configuration checksum; require recorded acceptance test after any change |
| Active field set | OTHER THAN | Wrong protective field active for the current mode | Mode logic error, field switching fault | Reduced protective area; person detected too late | Field switching monitored by the safety controller | Require safety-rated mode input with plausibility check |
| Channels | PART OF | Only one channel indicates intrusion | Single channel fault, contact failure | Disagreement between channels; may not trigger a stop | Discrepancy monitoring | Define the maximum permitted discrepancy time and the reaction |
| Trip events | AS WELL AS | Spurious additional trips from electromagnetic noise or reflections | Poor shielding, reflective surfaces | Frequent nuisance stops; operators may be tempted to bypass or mute the scanner | EMC design; shielded cables | Assess nuisance-trip rate and bypass tendency; improve field geometry and add safe, authorized override procedures |

The last row shows a human-factors outcome that a purely technical analysis can miss: a frequently tripping safeguard encourages defeat, and that defeat becomes a hazard.

#### Worked Example 2: Velocity Command Interface (Software / Data-Flow Node)

**Node N-12:** Velocity command from the navigation software to the base controller over a ROS 2 topic (for example `cmd_vel`).

**Design intent:** Provide a finite, SI-unit velocity command in the robot base frame, no older than 100 ms, from a single authorized source at a fixed rate.

| Parameter | Guide Word | Deviation | Possible Causes | Consequences | Existing Safeguards | Actions |
| --- | --- | --- | --- | --- | --- | --- |
| Message | NO / NOT | No command arrives | Node crash, discovery failure, network drop | If the driver latches the last command, the robot keeps moving uncontrolled | Command timeout in the driver | Verify the timeout sets velocity to zero; test by killing the publisher |
| Velocity value | MORE | Velocity above the limit of the active zone or mode | Planner bug, parameter error, wrong map speed zone | Robot exceeds safe speed near people | Velocity clamp in base controller | Ensure the clamp is independent from the planner and uses zone-dependent limits in a safety-rated device |
| Units / frame | OTHER THAN | Wrong units (for example mm/s instead of m/s) or wrong frame | Integration error, mismatch between components | Motion with unintended magnitude or direction | Interface convention (SI units, defined frame conventions) | Add interface validation tests; check frame identifiers and plausible ranges |
| Value validity | OTHER THAN | Non-finite values (NaN or infinity) | Divide-by-zero, uninitialized variable | Undefined controller behavior | None identified | Reject non-finite values and command the safe stop; add fuzz tests |
| Age | LATE | Stale command accepted | Network delay, executor overload | Motion continues based on obsolete intent | Header timestamp present | Define maximum age; reject older commands; measure end-to-end latency under load |
| Source | AS WELL AS | Commands from two sources (teleoperation and navigation) | Missing arbitration | Conflicting commands; alternating motion | Multiplexer with priority | Make arbitration deterministic and independent of the non-safety software; log the active source |

Several of these findings translate directly into software requirements with testable acceptance criteria, for example: "The base controller shall command zero velocity within 100 ms of the last valid command."

**Example:** a deviation-prompt generator that builds an initial worksheet for a node from a library of meaningful guide words per parameter. The team still judges every row.

```python
NODE = {
    "id": "N1",
    "name": "Velocity command: planner to drive controller",
    "design_intent": "Deliver a bounded, fresh velocity command every 20 ms",
}

DEVIATION_LIBRARY = {
    "velocity": {
        "NO / NOT": "No velocity command is produced",
        "MORE": "Velocity exceeds the limit of the active mode",
        "LESS": "Velocity below the intended value (stall or creep)",
        "REVERSE": "Direction of motion is inverted",
        "OTHER THAN": "Value uses wrong units or wrong coordinate frame",
    },
    "message timing": {
        "NO / NOT": "Message is not delivered",
        "EARLY": "Message arrives before the expected cycle",
        "LATE": "Message arrives after its deadline (stale data)",
    },
    "message sequence": {
        "BEFORE": "Command applied before the mode change is confirmed",
        "AFTER": "Command applied after a stop was requested",
        "AS WELL AS": "Duplicate or additional message is applied",
    },
}


def generate(node, library):
    rows, n = [], 0
    for parameter, words in library.items():
        for word, meaning in words.items():
            n += 1
            rows.append({
                "id": f"{node['id']}-{n:02d}",
                "parameter": parameter,
                "guide_word": word,
                "deviation": meaning,
                "causes": "", "consequences": "", "safeguards": "", "actions": "",
            })
    return rows


rows = generate(NODE, DEVIATION_LIBRARY)
print(f"Generated {len(rows)} candidate deviations for {NODE['id']}: {NODE['name']}")
for r in rows[:5]:
    print(f"{r['id']} | {r['parameter']} | {r['guide_word']} | {r['deviation']}")
```

**Output**

```text
Generated 11 candidate deviations for N1: Velocity command: planner to drive controller
N1-01 | velocity | NO / NOT | No velocity command is produced
N1-02 | velocity | MORE | Velocity exceeds the limit of the active mode
N1-03 | velocity | LESS | Velocity below the intended value (stall or creep)
N1-04 | velocity | REVERSE | Direction of motion is inverted
N1-05 | velocity | OTHER THAN | Value uses wrong units or wrong coordinate frame
```

A generator is a preparation aid. It does not replace the discussion, and the library should be extended after every study with deviations the team found that the library missed.

#### Variants of HAZOP

| Variant | Focus | Notes |
| --- | --- | --- |
| Process HAZOP | Flows, pressures, temperatures in piping and instrumentation diagrams | Original form |
| Procedural HAZOP | Steps of an operating or maintenance procedure | Guide words applied to each step (step omitted, done early, done late, wrong object) |
| Human HAZOP | Human tasks and interface | Often combined with task analysis |
| CHAZOP | Control and automation systems | Examines sensors, logic, actuators, communications |
| Software HAZOP / SHARD | Software service and data flows | SHARD uses guide words for service provision (omission, commission), timing (early, late), and value (coarse incorrect, subtle incorrect) |
| Interface HAZOP | Interfaces between subsystems or suppliers | Useful for integrating third-party components |

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Systematic coverage of a defined design | Needs a reasonably mature design with defined intent |
| Finds interface and integration hazards, including software and data issues | Time-consuming and dependent on team quality |
| Uses a shared vocabulary that works across disciplines | Examines deviations one at a time, so multi-fault combinations are easily missed |
| Produces actions that can be tracked and verified | Guide words from the process industry need adaptation for software |
| Good for suppliers and integrators to align on interface assumptions | Poorly suited to emergent behavior of learning-based components without extra methods |

### Comparing PHA, HAZOP, and Related Techniques

| Technique | Direction | Typical Timing | Main Question | Strength | Weakness |
| --- | --- | --- | --- | --- | --- |
| Checklist | Top-down | Any | Have we considered known hazard types? | Fast, repeatable | Only finds what the list contains |
| What-if | Top-down | Concept | What if X happens? | Flexible, low effort | Unstructured, depends on participants |
| PHA | Top-down | Concept to early design | What hazards exist for this kind of system and use? | Early risk ranking | Coarse |
| HAZOP | Deviation-based | Detailed design | How can this design depart from its intent? | Systematic over interfaces | Effort, one deviation at a time |
| FMEA | Bottom-up | Design | How can each component fail, and what happens? | Detailed hardware failure effects | Weak for interaction and software logic |
| FTA | Top-down | Design | What combinations of causes lead to this hazardous event? | Shows multiple failures, supports quantification | Needs a defined top event |
| STPA | Control-structure-based | Concept to design | What unsafe control actions can occur and why? | Handles software and human interaction | Requires modeling effort and training |
| Task-based hazard analysis | Task-based | Design and operation | What can go wrong during each human task? | Reveals maintenance and recovery hazards | Needs detailed task knowledge |

Techniques are complementary. PHA supplies the hazard list that gives FTA its top events and HAZOP its focus. HAZOP deviations point to component failures to examine in FMEA and to unsafe control actions to examine in STPA.

### A Combined Workflow

1. **PHA** from the concept: build the initial hazard log and risk ranking, adopt inherent safety measures.
2. **Define nodes** from the architecture and the safety function chains identified in the PHA.
3. **HAZOP** the nodes, starting with the safety functions and the interfaces that cross subsystem or supplier boundaries.
4. **Feed back** new hazards into the hazard log, and convert actions into safety requirements, design changes, and tests.
5. **Deepen** high-risk items with FTA (combinations of causes) and FMEA (component failure modes).
6. **Repeat** when the design, software version, operating environment, or intended use changes, and after incidents or near misses.

### Managing Findings as Data

Hazard logs and HAZOP actions are more reliable when they are treated as **versioned data** with automated consistency checks, rather than as spreadsheets that drift away from the design.

Practices:

- Store hazards, requirements, and actions as structured files in version control, reviewed by pull request.
- Give each hazard, requirement, HAZOP deviation, and action a unique ID.
- Link every high-risk hazard to at least one safety requirement, and every requirement to a verifying test.
- Require that all actions are closed (with evidence) before a release gate.
- Keep the study documents and the baseline of the design they analyzed, since findings are valid only for that design.

**Example:** a simple release-gate check that fails when a High or Serious hazard has no linked safety requirement, or when any HAZOP action is open.

```python
import sys

RISK_NEEDS_REQUIREMENT = {"High", "Serious"}

hazards = [
    {"id": "PHA-001", "risk": "High",    "requirements": ["SF-01"], "status": "mitigated"},
    {"id": "PHA-002", "risk": "High",    "requirements": [],        "status": "open"},
    {"id": "PHA-003", "risk": "Serious", "requirements": ["SR-07"], "status": "mitigated"},
    {"id": "PHA-004", "risk": "Medium",  "requirements": [],        "status": "accepted"},
]
actions = [
    {"id": "HZ-A-01", "hazard": "PHA-001", "closed": True},
    {"id": "HZ-A-02", "hazard": "PHA-002", "closed": False},
]

findings = []
hazard_ids = {h["id"] for h in hazards}
for h in hazards:
    if h["risk"] in RISK_NEEDS_REQUIREMENT and not h["requirements"]:
        findings.append(f"{h['id']}: {h['risk']} risk without a linked safety requirement")
for a in actions:
    if a["hazard"] not in hazard_ids:
        findings.append(f"{a['id']}: references unknown hazard {a['hazard']}")
    if not a["closed"]:
        findings.append(f"{a['id']}: open action (hazard {a['hazard']})")

for f in findings:
    print(f)
print("Gate:", "FAIL" if findings else "PASS")
sys.exit(1 if findings else 0)
```

**Output**

```text
PHA-002: High risk without a linked safety requirement
HZ-A-02: open action (hazard PHA-002)
Gate: FAIL
```

Such a check does not judge the quality of the analysis. It only catches administrative gaps, so independent review of the content is still required.

### Autonomous and Learning-Enabled Systems

Deviation-based and checklist-based techniques assume the intended behavior can be described. Autonomous robots add complications:

- **Hazards without failures:** the system may behave unsafely when every component works as designed, because perception is insufficient or the planner misjudges a situation. Add analyses of triggering conditions and performance limitations (the concern addressed by SOTIF-style analysis, ISO 21448 for road vehicles).
- **Operational design domain (ODD):** define the conditions the system is designed for, and treat ODD exit as a hazardous situation to analyze.
- **Learned components:** HAZOP guide words can still be applied to the **interfaces** of a learned component (for example, the object list it outputs: missing object, ghost object, wrong class, wrong position, late output, low confidence presented as high). The internal behavior needs data-centric and statistical evidence.
- **Control-structure analysis:** STPA complements HAZOP by examining unsafe control actions, process model flaws, and human-automation interaction.
- **Scenario-based identification:** use scenario catalogs and field data to find hazardous situations that deviation analysis alone would not suggest.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Analyzing only normal operation | Maintenance, recovery, and teaching hazards missed | Enumerate all modes and life cycle phases explicitly |
| Ignoring foreseeable misuse | Bypass and defeat scenarios omitted | Include misuse as a systematic prompt for every safeguard |
| Dismissing deviations as "not credible" without rationale | Challenges cannot be reviewed | Record the reasoning, and have it reviewed |
| Nodes with unclear design intent | Deviations cannot be defined | State the intent in measurable terms before the session |
| Guide words copied from the process industry without adaptation | Irrelevant prompts, missed software issues | Define parameters and meanings for the robot and software domain before starting |
| Session fatigue and unfocused discussion | Superficial results | Limit session length, use an experienced leader, keep a scribe who records live |
| Treating safeguards as perfect | Hidden dependence on a single mechanism | Ask "what if the safeguard itself fails or is bypassed?" |
| Only the safety team participates | Missed practical and design knowledge | Include design, software, operations, and maintenance |
| Actions without owners or deadlines | Findings never closed | Assign owner and due date, track in a controlled system |
| One-time analysis | Analysis becomes obsolete | Re-run for changes, new variants, updates, and incidents |
| Mixing identification and risk acceptance | Risks dismissed before being understood | Identify first, estimate and evaluate afterwards |
| Relying on a single technique | Technique-specific blind spots | Combine PHA, HAZOP, FMEA, FTA, STPA, and task analysis |
| Ignoring security | Unauthorized changes defeat safety functions | Include configuration and command authorization as parameters, and coordinate with threat analysis |

### Practical Checklist

1. Define the system boundary, intended use, users, environment, and life cycle phases.
2. List operating modes, including setup, teaching, recovery, maintenance, and cleaning.
3. Gather concept documents, architecture, interface lists, incident data, and applicable standards.
4. Run the PHA with an energy-based checklist, hazard lists, and task review. Record hazards, hazardous events, and harm.
5. Estimate initial risk with agreed scales, propose mitigations, and re-estimate residual risk.
6. Adopt inherent safety measures first, then safeguards and safety functions, then information for use.
7. Define study nodes with explicit design intent for each interface and safety function chain.
8. Tailor guide words and parameters to robotics and software, and document the choices.
9. Assemble a multidisciplinary HAZOP team with a trained leader and a scribe.
10. Execute the HAZOP node by node, recording causes, consequences, safeguards, and actions, including rationale for non-applicable deviations.
11. Convert actions into safety requirements, design changes, and tests with owners and due dates.
12. Add deeper analysis (FTA, FMEA, STPA) for high-risk or complex items.
13. Keep the hazard log under version control with automated consistency checks and independent review.
14. Repeat the analysis after design changes, software updates, new environments, and incidents.

**Key Points**

- A **hazard** is a potential source of harm, a **hazardous event** is what can cause harm in a hazardous situation, and **risk** combines severity and likelihood of harm. Hazard identification finds the first two so risk can be estimated and reduced.
- **PHA** is an early, top-down, mostly qualitative technique that uses energy sources, hazard lists, and operating modes to build the initial hazard log and drive inherently safe design.
- **HAZOP** is a structured, team-based technique that applies guide words to parameters at study nodes to generate deviations from the design intent, then analyzes causes, consequences, safeguards, and actions.
- The standard HAZOP guide words (NO/NOT, MORE, LESS, AS WELL AS, PART OF, REVERSE, OTHER THAN, EARLY, LATE, BEFORE, AFTER) must be mapped to robotics and software parameters such as velocity, timing, state, units, coordinate frame, and message validity.
- Effort grows with $N_{prompts} = \sum_i \sum_j g_{ij}$, so node selection, an applicability matrix, and team discipline are important for planning.
- Cover all operating modes and foreseeable misuse. Nuisance trips and workflow friction often cause safeguards to be defeated, which becomes a hazard.
- PHA, HAZOP, FMEA, FTA, STPA, and task-based analysis are complementary, and each has distinct blind spots.
- Treat hazard logs and actions as versioned data with traceability, automated gap checks, owners, and closure evidence, and re-run the analysis whenever the design or context changes.
- Autonomous and learning-enabled systems need additional methods (ODD definition, SOTIF-style analysis, STPA, scenario-based identification), though HAZOP remains useful on their interfaces.
- Scales, guide-word sets, and required work products vary by standard and edition, so treat the tables here as illustrative and confirm against the normative documents that apply to your product.

**Conclusion**

Hazard identification gives a safety effort its foundation. PHA captures the major hazards early, when the design can still change cheaply, and HAZOP tests the evolving design interface by interface for departures from its intent. Together with complementary techniques, they yield a hazard log, safety requirements, design actions, and verification targets that can be traced from the original hazard to its evidence. For robotics and automation, the practical discipline is to analyze every operating mode and misuse path, adapt guide words to software and data flows, record the rationale for every judgment, and keep the analysis current as the system evolves.

**Related Topics**

- Hazard Analysis and Risk Assessment (HARA) in automotive functional safety
- Risk estimation methods: risk graphs, matrices, and integrity level allocation
- Failure Mode and Effects Analysis (FMEA) and Fault Tree Analysis (FTA)
- System-Theoretic Process Analysis (STPA) for software-intensive systems
- Task-based hazard analysis for maintenance, teaching, and recovery
- Safety requirements engineering and bidirectional traceability
- Safety functions, safe states, and response time budgeting
- SOTIF and hazard identification for perception and planning limitations
- Operational design domain definition for autonomous robots
- Safety and security co-analysis (threat analysis and risk assessment)
- Hazard log management and change impact analysis
- Safety cases and Goal Structuring Notation