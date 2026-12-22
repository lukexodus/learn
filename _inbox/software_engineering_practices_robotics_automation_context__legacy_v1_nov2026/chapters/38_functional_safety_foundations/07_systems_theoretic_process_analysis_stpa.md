## Systems Theoretic Process Analysis (STPA)

Systems Theoretic Process Analysis (STPA) is a hazard analysis technique that treats safety as a **control problem** rather than a reliability problem. It asks how a controller, whether software, hardware, or human, could issue (or fail to issue) commands that drive the system into a hazardous state. It also asks why the controller might believe such a command was correct. STPA was developed by Nancy Leveson at MIT and rests on the accident model STAMP (Systems-Theoretic Accident Model and Processes). The primary references are *Engineering a Safer World* (Leveson, MIT Press, 2012) and the *STPA Handbook* (Leveson and Thomas, 2018).

In robotics and automation, STPA helps with questions such as:

- Can the navigation software, safety controller, and drive electronics each behave exactly as specified and still produce a collision?
- What does each controller need to know about the world (its *process model*), and how could that knowledge be wrong?
- Which safety requirements are missing from the specification, as opposed to violated by the implementation?
- Where do timing, mode logic, human-robot interaction, and perception limitations create hazards that no component failure explains?

### Prerequisites

Each prerequisite below comes with a robotics example. If one is unfamiliar, work through it first, because the four STPA steps use all of them.

#### Loss, hazard, and safety constraint

STPA uses a specific vocabulary:

- **Loss**: something of value to stakeholders that must not be lost. Examples: human life or injury, property damage, mission loss, environmental harm, loss of sensitive information.
- **Hazard**: a system state or set of conditions that, together with a particular set of worst-case environmental conditions, will lead to a loss. Example: "The AMR (autonomous mobile robot) violates the minimum separation distance from a person."
- **System-level safety constraint**: a condition the system must enforce to prevent a hazard. Example: "The AMR must maintain the minimum separation distance from people, or stop."

A hazard in STPA is a **system state**, not a component failure. "LiDAR fails" is a cause. "AMR violates minimum separation from a person" is a hazard, because it can occur whether or not any component failed.

#### Feedback control loops

A control loop has four parts:

1. A **controller** that decides what to do.
2. An **actuator** that carries out the decision.
3. A **controlled process** that is the thing being influenced.
4. A **sensor** that reports the process state back as **feedback**.

The controller holds an internal **process model**, which is its belief about the state of the controlled process and its environment. It combines that model with a **control algorithm** to choose a **control action**.

**Example:** a wheel velocity controller sends a torque command (control action) to a motor driver (actuator). The wheel (controlled process) turns, and an encoder (sensor) reports speed. The controller's process model includes "current wheel speed is 1.2 m/s". If wheels skid and the encoder under-reports ground speed, the model is wrong, and every decision based on it is suspect.

A controller can only act safely if its process model is consistent with reality. Many accidents involve a controller acting correctly according to a wrong model.

#### Failure versus unsafe interaction

Some accidents are caused by component failures. Others are **component interaction accidents**, in which every component operates as specified and the combined behavior is still unsafe.

**Example:** a navigation planner correctly outputs 1.5 m/s as its specification allows. A safety controller sizes its protective field for a maximum speed of 1.0 m/s, as its own specification says. Nothing failed, but the two specifications are inconsistent, and the AMR can reach a person before it can stop.

Failure-oriented methods such as Fault Tree Analysis (FTA, a top-down Boolean analysis that traces a top event back to combinations of basic failure events) and Failure Modes and Effects Analysis (FMEA, a bottom-up review of how each component can fail) are effective at finding the first kind of problem. STPA targets the second kind, while still covering failures as one way a control loop can break.

#### Hierarchical control

Real systems contain controllers that control other controllers: an operator supervises a fleet manager, which dispatches to an onboard navigation controller, which commands a drive controller. Each level imposes constraints on the level below it. STPA models this as a **hierarchical control structure**.

**Checkpoint 1**

1. Is "motor driver short circuit" a hazard in STPA terms? Why or why not?
2. A robot arm controller believes the gripper is open, but it is closed on a part. Which element of the control loop is wrong?
3. Two software modules each meet their specifications, and the robot still hits a person. Which type of accident is this?

*Answers:* (1) No. It is a cause (a component fault). A hazard is a system state such as "arm moves while a person is inside its workspace". (2) The controller's process model. (3) A component interaction accident.

We need these four prerequisites first because every STPA step manipulates them: losses and hazards define what must not happen, the control structure shows who can prevent it, and process models explain why a controller might not.

### Position Among Safety Analysis Methods

| Method | Orientation | Starting point | Strength | Limitation |
| --- | --- | --- | --- | --- |
| STPA | Top-down, control-based | Losses and hazards | Finds requirement flaws, unsafe interactions, software, human, and organizational causes | Qualitative by default, with no native probabilities |
| FTA | Top-down, Boolean | One undesired top event | Quantifies failure combinations and shows single points of failure | Needs the top event and system model defined first. Weak on flawed requirements |
| FMEA | Bottom-up, inductive | One component failure mode | Systematic component-level coverage | Does not examine unsafe interactions among non-failed components |
| HAZOP | Guideword review | Deviations from design intent | Good for process-oriented designs | Depends on the review team's guideword interpretation |

STPA does not replace failure-based methods. Its output, a set of unsafe control actions and loss scenarios, can seed the top events and basic events of fault trees and the failure modes of an FMEA.

### STAMP Foundations

STAMP changes the question an accident analysis asks. A chain-of-events model asks "what failed first, and what followed?" STAMP asks "which safety constraint was not enforced, and why was the control structure unable to enforce it?" It rests on three concepts:

1. **Safety constraints**: accidents occur when constraints on system behavior are not enforced.
2. **Hierarchical control structure**: enforcement is performed by controllers at several levels, with control actions flowing down and feedback flowing up.
3. **Process models**: each controller's beliefs must stay consistent with the real state, and inconsistency is a main source of unsafe control.

Safety is treated as an *emergent property* of the whole control structure, which includes software, hardware, humans, and procedures, not a property of individual components.

### The STPA Process

STPA has four steps. They are most effective when applied early in design, then repeated and refined as the design matures.

```mermaid
flowchart TD
    S1["Step 1: Define purpose of the analysis<br/>Losses, hazards, system-level constraints"] --> S2["Step 2: Model the control structure<br/>Controllers, control actions, feedback"]
    S2 --> S3["Step 3: Identify unsafe control actions<br/>Four types, controller constraints"]
    S3 --> S4["Step 4: Identify loss scenarios<br/>Causal factors for each unsafe control action"]
    S4 --> R["Derive safety requirements and mitigations"]
    R --> V["Design changes, verification, safety case"]
    V -.->|"re-analyze when design changes"| S1
```

The traceability chain that STPA builds is:

$$\text{Loss} \leftarrow \text{Hazard} \leftarrow \text{UCA} \leftarrow \text{Scenario} \leftarrow \text{Requirement}$$

where UCA means unsafe control action. Every item should trace to the item before it.

### Worked Example Setup: Warehouse AMR

The running example is an autonomous mobile robot that moves goods in a warehouse where people also work. The system has these elements:

- A **Fleet Manager** (FM) that assigns routes and can pause or abort missions.
- An onboard **Navigation Controller** (NAV) that plans paths and issues velocity setpoints.
- A **Safety Controller** (SC) that evaluates a speed-dependent protective field around the AMR and commands a protective stop through Safe Torque Off (STO).
- A **Drive Controller** (DRV) that regulates motor torque and holds a mechanical brake.
- Sensors: a safety LiDAR and wheel encoders.

All numeric values are illustrative teaching assumptions, not manufacturer data.

### Step 1: Define the Purpose of the Analysis

#### Identify losses

| ID | Loss |
| --- | --- |
| L-1 | Loss of life or injury to people |
| L-2 | Damage to the vehicle, its load, or infrastructure |

Add mission-level losses (for example, "L-3 Loss of throughput") only when stakeholders care about them, because they can create conflicts with safety that deserve explicit discussion.

#### Identify system-level hazards

| ID | Hazard | Losses |
| --- | --- | --- |
| H-1 | AMR violates the minimum separation distance from a person | L-1 |
| H-2 | AMR exceeds the speed limit of its current zone | L-1, L-2 |
| H-3 | AMR load becomes unstable while the AMR is moving | L-1, L-2 |
| H-4 | AMR contacts infrastructure or equipment | L-2 |

#### Hazard writing rules

- **Refer to the system as a whole**, not to a component. Write "AMR violates minimum separation" and avoid "LiDAR does not detect a person".
- **Describe a state**, not a cause. Avoid words like "failure", "malfunction", or "error".
- **Link each hazard to at least one loss.**
- **Keep the list short.** STPA guidance suggests a small number of high-level hazards (roughly 7 to 10 at most), which are refined later if needed.
- **Include only conditions the system can influence.** "Floor is wet" is a condition. "AMR travels too fast for the floor condition" is a hazard.

#### Identify system-level safety constraints

| ID | Constraint | Hazard |
| --- | --- | --- |
| SC-1 | The AMR must maintain the minimum separation distance from people, or be stopped before violating it | H-1 |
| SC-2 | The AMR must not exceed the speed limit of its zone | H-2 |
| SC-3 | The AMR must keep its load stable during all motion, including stops | H-3 |
| SC-4 | The AMR must not contact infrastructure or equipment | H-4 |

#### Optional refinement

A hazard can be split into sub-hazards when it is too coarse. For example, H-1 could become "H-1.1 AMR approaches a person from outside the protective field" and "H-1.2 AMR restarts while a person is inside the protective field".

### Step 2: Model the Control Structure

The control structure is a **functional** model. It is not a network diagram or a wiring diagram. Its job is to show who controls whom, through which control actions, and with what feedback.

```mermaid
flowchart TD
    OP["Warehouse Operator"] -->|"CA-0 Mission request"| FM["Fleet Manager"]
    FM -->|"CA-1 Route assignment<br/>CA-2 Pause or abort"| NAV["Navigation Controller"]
    NAV -->|"CA-3 Velocity setpoint"| DRV["Drive Controller"]
    SC["Safety Controller"] -->|"CA-4 Protective stop (STO)"| DRV
    DRV -->|"Torque and brake"| AMR["AMR motion in warehouse"]
    AMR --> LID["Safety LiDAR"]
    AMR --> ENC["Wheel encoders"]
    LID -->|"Person and obstacle detection"| SC
    LID -->|"Scan data"| NAV
    ENC -->|"Wheel speed"| SC
    ENC -->|"Odometry"| NAV
    DRV -->|"STO and brake feedback"| SC
    SC -->|"Safety status"| NAV
    NAV -->|"Mission status and pose"| FM
    FM -->|"Fleet status"| OP
```

#### Elements to record for each controller

| Controller | Responsibilities | Process model variables (what it must believe) |
| --- | --- | --- |
| Fleet Manager | Assign safe routes, pause or abort missions | Zone map and occupancy, AMR positions, mission state |
| Navigation Controller | Plan paths, command speed within zone limits | Own pose, obstacle map, zone speed limit, safety status |
| Safety Controller | Stop the AMR before separation is violated | Person in protective field, AMR speed, payload condition, brake health, override or maintenance mode |
| Drive Controller | Execute velocity setpoints, apply torque and brake, honor STO | Commanded speed, actual speed, STO state, brake state |

#### Modeling guidance

- **Start abstract and refine.** A first model with four or five controllers is more useful than a detailed model that is never finished.
- **Include humans and organizations** as controllers when they issue commands or interpret feedback (for example, operators, maintenance technicians).
- **Check for missing feedback.** A control action with no feedback means the controller cannot verify that its command had the intended effect.
- **Map software structure to control structure with care.** In a ROS 2 system, a node can often be mapped to a controller, and topics, services, and actions to control actions and feedback. The mapping is a modeling aid, not an identity: one node may host several controllers, and one controller may span several nodes.
- **Write responsibilities down.** An unassigned responsibility shows up later as a missing constraint.

### Step 3: Identify Unsafe Control Actions

An **unsafe control action (UCA)** is a control action that, in a particular context and worst-case environment, leads to a hazard. The same control action can be safe in one context and unsafe in another, so context is mandatory.

#### The four types

| Type | Question |
| --- | --- |
| 1. Not providing | Does failing to issue the action, when needed, lead to a hazard? |
| 2. Providing | Does issuing the action lead to a hazard? |
| 3. Wrong timing or order | Does issuing a potentially safe action too early, too late, or out of sequence lead to a hazard? |
| 4. Wrong duration | Does applying the action too long, or stopping it too soon, lead to a hazard? (Relevant to actions with duration, not to instantaneous ones.) |

#### UCA statement format

A well-formed UCA has five parts:

1. **Source**: which controller issues it.
2. **Type**: one of the four.
3. **Control action**: the command involved.
4. **Context**: the specific conditions that make it hazardous.
5. **Hazard link**: the hazards it can lead to.

**Example:** "Safety Controller does not provide a protective stop when a person is inside the protective field and the AMR is moving [H-1]."

#### UCAs for the Safety Controller: protective stop (CA-4)

| Type | UCA |
| --- | --- |
| Not providing | **UCA-1**: SC does not provide a protective stop when a person is inside the protective field and the AMR is moving [H-1] |
| Providing | **UCA-2**: SC provides a protective stop at maximum deceleration while the AMR carries an unrestrained tall load [H-3] |
| Wrong timing or order | **UCA-3**: SC provides a protective stop too late to stop before the separation distance is violated [H-1] |
| Wrong timing or order | **UCA-4**: SC removes torque (STO) before the holding brake engages while the AMR is on a slope [H-1, H-4] |
| Wrong duration | **UCA-5**: SC releases the protective stop while a person is still inside the protective field [H-1] |
| Wrong duration | Protective stop applied too long: no hazard under H-1 to H-4. It affects availability only, so record it as "not hazardous" with the rationale. |

#### UCAs for the Navigation Controller: velocity setpoint (CA-3)

| Type | UCA |
| --- | --- |
| Not providing | **UCA-6**: NAV does not provide an updated setpoint (and DRV holds the last setpoint) when an obstacle appears inside the planning horizon [H-1, H-4] |
| Providing | **UCA-7**: NAV provides a setpoint above the zone speed limit when the AMR enters a shared zone [H-2] |
| Wrong timing or order | **UCA-8**: NAV provides a setpoint computed from localization or obstacle data older than the allowed age [H-1, H-4] |
| Wrong duration | **UCA-9**: NAV continues to provide a non-zero setpoint after a pause or abort command has been received [H-1, H-4] |

#### UCA for the Fleet Manager: route assignment (CA-1)

| Type | UCA |
| --- | --- |
| Providing | **UCA-10**: FM provides a route through a pedestrian-only zone [H-1] |

Other UCAs for CA-1, CA-2, and CA-3 are omitted for brevity. A complete analysis addresses every control action against all four types.

#### Controller constraints

Each UCA is inverted into a **controller constraint**, a requirement on that controller's behavior:

| UCA | Controller constraint |
| --- | --- |
| UCA-1 | SC must provide a protective stop whenever a person is inside the protective field and the AMR is moving |
| UCA-3 | SC must provide the stop early enough that stopping distance fits within the protective field depth |
| UCA-5 | SC must hold the protective stop until the protective field is confirmed clear |
| UCA-8 | NAV must not issue setpoints derived from data older than the allowed age |
| UCA-10 | FM must not assign routes through pedestrian-only zones |

#### Guidance for writing good UCAs

- **Make the context specific and testable.** "Too late" needs a criterion, such as "too late to stop before the separation distance is violated".
- **Do not mix causes into the UCA.** "SC does not stop because the LiDAR failed" is a scenario, not a UCA. UCAs describe controller behavior, and Step 4 explains why it happens.
- **Do not assume the control action is safe because a lower-level function exists.** Each controller is analyzed on its own terms.
- **Keep a record of non-hazardous combinations** with a short rationale, so reviewers know they were considered and not skipped.

#### Context tables

A systematic way to find the UCAs for a control action is to enumerate combinations of the controller's process model variables. The approach, described by John Thomas, builds a **context table** with one row per combination. For each row it decides whether providing and not providing the action is hazardous. With binary variables, the number of rows is:

$$N_{rows} = \prod_{i=1}^{n} |V_i| = 2^{n} \quad \text{for } n \text{ binary variables}$$

Enumeration grows quickly, so choose only the variables that matter for the hazards under study.

### Step 4: Identify Loss Scenarios

A **loss scenario** explains *why* a UCA could occur, or why a control action might not have its intended effect. It is the causal explanation that leads to concrete requirements.

#### Two types of scenarios

- **Type (a)**: why would the unsafe control action occur?
- **Type (b)**: why would a control action be improperly executed or not executed?

#### Generic control loop with causal factor locations

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 520" width="760" height="520" font-family="sans-serif" font-size="13" fill="none" stroke="currentColor" stroke-width="2">

<title>STPA Generic Control Loop with Causal Factor Locations (svg_diagram)</title>

<g fill="currentColor" stroke="none" text-anchor="middle">

<text x="380" y="24" font-size="16" font-weight="bold">STPA Generic Control Loop with Causal Factor Locations (svg_diagram)</text>

</g>

<path d="M380 50 L380 78" marker-end="url(#arr)" />

<rect x="220" y="80" width="320" height="140" rx="6" />

<rect x="240" y="115" width="130" height="60" />

<rect x="390" y="115" width="130" height="60" />

<path d="M390 145 L372 145" marker-end="url(#arr)" />

<path d="M220 200 L130 200 L130 288" marker-end="url(#arr)" />

<rect x="60" y="290" width="140" height="50" />

<path d="M130 340 L130 430 L218 430" marker-end="url(#arr)" />

<rect x="220" y="395" width="320" height="70" rx="6" />

<path d="M540 430 L630 430 L630 342" marker-end="url(#arr)" />

<rect x="560" y="290" width="140" height="50" />

<path d="M630 290 L630 200 L542 200" marker-end="url(#arr)" />

<path d="M380 500 L380 467" marker-end="url(#arr)" />

<circle cx="240" cy="115" r="11" />

<circle cx="520" cy="115" r="11" />

<circle cx="380" cy="65" r="11" />

<circle cx="130" cy="245" r="11" />

<circle cx="60" cy="290" r="11" />

<circle cx="220" cy="395" r="11" />

<circle cx="700" cy="290" r="11" />

<circle cx="630" cy="230" r="11" />

<g fill="currentColor" stroke="none" text-anchor="middle">

<text x="380" y="100" font-weight="bold">Controller</text>

<text x="305" y="141">Control</text>

<text x="305" y="159">Algorithm</text>

<text x="455" y="141">Process</text>

<text x="455" y="159">Model</text>

<text x="130" y="320">Actuator</text>

<text x="630" y="320">Sensor</text>

<text x="380" y="428">Controlled Process</text>

<text x="380" y="448" font-size="12">(AMR motion and environment)</text>

<text x="175" y="190">Control action</text>

<text x="586" y="190">Feedback</text>

<g font-size="12" font-weight="bold">

<text x="240" y="119">1</text>

<text x="520" y="119">2</text>

<text x="380" y="69">3</text>

<text x="130" y="249">4</text>

<text x="60" y="294">5</text>

<text x="220" y="399">6</text>

<text x="700" y="294">7</text>

<text x="630" y="234">8</text>

</g>

</g>

<g fill="currentColor" stroke="none" text-anchor="start">

<text x="400" y="70">Goals and inputs from other controllers</text>

<text x="392" y="495">Disturbances and other process inputs</text>

</g>

</svg>

| Marker | Location | Typical causal factors |
| --- | --- | --- |
| 1 | Control algorithm | Flawed or missing requirements, implementation errors, degraded or mis-tuned algorithm, flawed mode logic |
| 2 | Process model | Variables missing, wrong, or stale, with beliefs inconsistent with reality |
| 3 | Inputs from other controllers | Unsafe, missing, delayed, or conflicting commands from other controllers or goals |
| 4 | Control path | Command lost, delayed, corrupted, or misrouted before reaching the actuator |
| 5 | Actuator | Actuator fails, responds slowly, or responds with a wrong magnitude |
| 6 | Controlled process | Process faults, unmodeled disturbances, changed operating conditions |
| 7 | Sensor | Measurement errors, limited field of view, failure, noise |
| 8 | Feedback path | Feedback missing, delayed, corrupted, or inconsistent between sources |

Markers 1, 2, 3, 7, and 8 mainly produce type (a) scenarios, where the controller issues the wrong command. Markers 4, 5, and 6 mainly produce type (b) scenarios, where a correct command is not executed as intended.

#### Scenario writing pattern

A useful scenario states, in order: the causal factor, the resulting wrong belief or behavior in the controller or loop, the UCA it produces, and the hazard that follows. For example, "Because of [causal factor], the controller believes [wrong belief], so it [UCA], leading to [hazard]."

#### Scenarios for UCA-1: no protective stop with a person in the field

| ID | Type | Marker | Scenario | Derived requirement |
| --- | --- | --- | --- | --- |
| S1-1 | a | 2, 7 | The LiDAR scan plane does not intersect a crouching or lying person, or the payload occludes the person. SC's process model says "field clear" while a person is present. | SC must detect people at every height the operating environment allows, with additional sensing coverage or payload height limits. The AMR must derate speed when the field of view is occluded. |
| S1-2 | a | 1 | A maintenance override leaves the protective function suppressed after service, and SC's mode logic never exits the mode. | Overrides must time out and reset automatically on mission start, with a visible indicator while active. |
| S1-3 | b | 4 | SC correctly commands STO, but the signal path to DRV is broken (connector or wiring fault). | The STO path must fail safe on loss of signal and be diagnosed with test pulses and feedback to SC. |
| S1-4 | b | 5, 6 | STO removes torque, but a worn brake and a laden, sloped path make the stopping distance exceed the field depth. | Stopping distance must be computed for worst-case payload, slope, and brake condition, and brake performance must be verified at start-up and periodically. |

#### Scenario for UCA-3: stop issued too late (worked quantitatively)

SC sizes its protective field depth from measured speed $v$, a response time $t_{resp}$, a worst-case deceleration $a_{min}$, and a margin $d_{margin}$:

$$d_{field} \ge v\,t_{resp} + \frac{v^{2}}{2\,a_{min}} + d_{margin}$$

Scenario S3-1 (markers 7, 8, 2): wheels slip or lock on a wet floor, so the wheel encoders under-report ground speed. SC's process model believes the AMR travels at 1.2 m/s while the true speed is 1.5 m/s. SC selects a field that is too shallow for the real speed. No component has failed in a binary sense, and the sensor is operating within its known limitation.

**Example (illustrative numbers):** $t_{resp}=0.25$ s, $a_{min}=0.8$ m/s², $d_{margin}=0.2$ m.

```python
def required_field_depth(v, t_resp, a_min, margin):
    return v * t_resp + v**2 / (2 * a_min) + margin

true_need = required_field_depth(1.5, 0.25, 0.8, 0.2)    # true ground speed
believed = required_field_depth(1.2, 0.25, 0.8, 0.2)     # speed from wheel encoders
print(f"Required field depth at true speed:     {true_need:.2f} m")
print(f"Field depth chosen from believed speed: {believed:.2f} m")
print(f"Shortfall: {true_need - believed:.2f} m")
```

**Output** (expected, derived by hand calculation):

```text
Required field depth at true speed:     1.98 m
Field depth chosen from believed speed: 1.40 m
Shortfall: 0.58 m
```

**Derived requirements:** cross-check wheel speed against an independent speed source (for example, inertial or LiDAR-based odometry) and use the higher estimate, derate speed when sources disagree, and size the field with a slip allowance.

#### Scenarios for UCA-8: setpoint from stale data

- **S8-1 (marker 8, 2):** a scheduling overrun or message queue delay in the navigation pipeline means obstacle data are older than the allowed age. No component fails, yet NAV's process model describes the past. *Requirements:* timestamp every message, reject or degrade on stale data, and bound end-to-end latency with a monitored budget.
- **S8-2 (marker 4, 1):** the communication link to DRV is lost, and DRV holds the last non-zero setpoint (this is also the type (b) cause behind UCA-6). *Requirement:* DRV must default to a zero-velocity command on command timeout.

#### Human controllers

Human controllers are analyzed with the same framework. Typical scenarios involve a mismatch between the operator's mental model and the system state, such as mode confusion, ambiguous status displays, or alarms that arrive too late to act on. A requirement such as "the operator interface must show the AMR's active override state at all times" derives from such a scenario.

#### Learned components

[Inference] A perception component based on machine learning can be treated as part of a controller, with its limitations expressed as process model flaws (marker 2) and sensor limitations (marker 7). Scenarios then capture conditions such as unusual clothing, poses, lighting, or clutter that the training data may under-represent. Derived requirements often call for an independent, non-learned safety layer and a defined operating domain, but the validity of any such argument depends on the evidence provided.

### From Scenarios to Requirements and Mitigations

Each scenario should produce at least one requirement or design decision. The usual order of preference in system safety is:

1. **Eliminate** the hazard through design (for example, restrict load height and restrain loads so a maximum-deceleration stop is always safe).
2. **Reduce** its likelihood (for example, redundant sensing, independent speed estimates).
3. **Control** it when it occurs (for example, protective stop, speed derating on disagreement).
4. **Mitigate** the damage (for example, bumpers, force-limited contact surfaces, reduced speed in shared zones).

Elimination is preferred whenever feasible, because eliminated hazards need no runtime defense. Document each requirement with its source scenario, its owner, and its verification method (test, analysis, review, or inspection).

### Conflicts Between Safety Constraints

A common finding is that two UCAs apply at the same time, so the controller has no safe choice. In the worked example, UCA-1 says "must stop when a person is in the field while moving" and UCA-2 says "must not stop at maximum deceleration with a tall unrestrained load while moving". When both conditions hold, both providing and not providing the stop are hazardous. The correct response is a design change that removes the conflict (for example, speed limits that depend on load height, or a load restraint that tolerates the maximum stop), and not a controller workaround.

### Implementation in Python

STPA artifacts are structured data with traceability rules. Representing them as code or data enables automated consistency checks and version-controlled reviews.

#### Traceability model with validation

```python
from __future__ import annotations

from dataclasses import dataclass
from enum import Enum
from typing import Dict, List


class UCAType(Enum):
    NOT_PROVIDED = "does not provide"
    PROVIDED = "provides"
    WRONG_TIMING = "provides (wrong timing)"
    WRONG_DURATION = "provides (wrong duration)"


@dataclass(frozen=True)
class Loss:
    id: str
    text: str


@dataclass(frozen=True)
class Hazard:
    id: str
    text: str
    losses: tuple


@dataclass(frozen=True)
class UCA:
    id: str
    source: str
    action: str
    kind: UCAType
    context: str
    hazards: tuple

    @property
    def statement(self) -> str:
        links = ", ".join(self.hazards)
        return f"{self.source} {self.kind.value} '{self.action}' {self.context} [{links}]"


def validate(losses: Dict[str, Loss], hazards: Dict[str, Hazard], ucas: List[UCA]) -> List[str]:
    issues: List[str] = []
    for h in hazards.values():
        for loss_id in h.losses:
            if loss_id not in losses:
                issues.append(f"{h.id}: unknown loss {loss_id}")
    covered = set()
    for u in ucas:
        for hazard_id in u.hazards:
            if hazard_id in hazards:
                covered.add(hazard_id)
            else:
                issues.append(f"{u.id}: unknown hazard {hazard_id}")
    for hazard_id in hazards:
        if hazard_id not in covered:
            issues.append(f"{hazard_id}: no UCA identified (coverage gap)")
    return issues


if __name__ == "__main__":
    losses = {x.id: x for x in (
        Loss("L-1", "Loss of life or injury to people"),
        Loss("L-2", "Damage to vehicle, load, or infrastructure"),
    )}
    hazards = {x.id: x for x in (
        Hazard("H-1", "AMR violates minimum separation distance from a person", ("L-1",)),
        Hazard("H-2", "AMR exceeds the speed limit of its zone", ("L-1", "L-2")),
        Hazard("H-3", "AMR load becomes unstable while moving", ("L-1", "L-2")),
        Hazard("H-4", "AMR contacts infrastructure or equipment", ("L-2",)),
    )}
    ucas = [
        UCA("UCA-1", "Safety Controller", "protective stop", UCAType.NOT_PROVIDED,
            "when a person is inside the protective field and the AMR is moving", ("H-1",)),
        UCA("UCA-3", "Safety Controller", "protective stop", UCAType.WRONG_TIMING,
            "too late to stop before the separation distance is violated", ("H-1",)),
        UCA("UCA-7", "Navigation Controller", "velocity setpoint", UCAType.PROVIDED,
            "above the zone speed limit when the AMR enters a shared zone", ("H-2",)),
        UCA("UCA-10", "Fleet Manager", "route assignment", UCAType.PROVIDED,
            "through a pedestrian-only zone", ("H-01",)),   # deliberate typo for the demo
    ]

    for u in ucas:
        print(f"{u.id}: {u.statement}")
    print("\nValidation issues:")
    for issue in validate(losses, hazards, ucas):
        print(f"  - {issue}")
```

**Output** (expected, derived by hand tracing of the code):

```text
UCA-1: Safety Controller does not provide 'protective stop' when a person is inside the protective field and the AMR is moving [H-1]
UCA-3: Safety Controller provides (wrong timing) 'protective stop' too late to stop before the separation distance is violated [H-1]
UCA-7: Navigation Controller provides 'velocity setpoint' above the zone speed limit when the AMR enters a shared zone [H-2]
UCA-10: Fleet Manager provides 'route assignment' through a pedestrian-only zone [H-01]

Validation issues:
  - UCA-10: unknown hazard H-01
  - H-3: no UCA identified (coverage gap)
  - H-4: no UCA identified (coverage gap)
```

The checker catches a mistyped hazard reference and shows which hazards have no UCA yet. Coverage gaps are prompts for more analysis, not proof of safety.

#### Context table enumeration

```python
from itertools import product
from typing import NamedTuple


class Context(NamedTuple):
    person_in_field: bool
    moving: bool
    tall_load: bool


def classify(ctx: Context) -> str:
    # Providing a maximum-deceleration stop destabilizes a tall unrestrained load (UCA-2).
    provided_bad = ctx.moving and ctx.tall_load
    # Not stopping while moving with a person in the protective field (UCA-1).
    not_provided_bad = ctx.person_in_field and ctx.moving
    if provided_bad and not_provided_bad:
        return "CONFLICT: both hazardous"
    if provided_bad:
        return "UCA: provided"
    if not_provided_bad:
        return "UCA: not provided"
    return "no hazard"


print(f"{'person':<7}{'moving':<7}{'tall_load':<10}verdict")
for values in product([False, True], repeat=3):
    ctx = Context(*values)
    print(f"{str(ctx.person_in_field):<7}{str(ctx.moving):<7}{str(ctx.tall_load):<10}{classify(ctx)}")
```

**Output** (expected, derived by hand from the rule definitions):

```text
person moving tall_load verdict
False  False  False     no hazard
False  False  True      no hazard
False  True   False     no hazard
False  True   True      UCA: provided
True   False  False     no hazard
True   False  True      no hazard
True   True   False     UCA: not provided
True   True   True      CONFLICT: both hazardous
```

The last row is the design conflict described earlier, and the table finds it without requiring an analyst to imagine the combination.

#### STPA artifacts in a development workflow

Storing the analysis as structured data lets it be reviewed, diffed, and tested like source code.

```yaml
loss: {id: L-1, text: "Loss of life or injury to people"}
hazard: {id: H-1, text: "AMR violates minimum separation distance from a person", losses: [L-1]}
uca:
  id: UCA-1
  source: safety_controller
  action: protective_stop
  type: not_provided
  context: "person inside protective field and AMR moving"
  hazards: [H-1]
scenario:
  id: S1-1
  uca: UCA-1
  factor: "payload occludes LiDAR field of view"
  requirement: "Derate speed when field of view is occluded"
  verification: "Occlusion test with maximum payload"
```

A continuous integration check can fail the build when a UCA has no scenario, a scenario has no requirement, or a requirement has no verification entry.

### Using STPA with Fault Tree Analysis

The two methods complement each other:

- A UCA, such as UCA-1, can become the **top event** of a fault tree. The tree then quantifies which combinations of random failures (sensor, controller, STO channel) produce it.
- Scenarios that involve flawed requirements or wrong process models are **systematic**. They are usually handled through design changes and development rigor, not failure probabilities, and are represented in a fault tree as conditions or undeveloped events with a stated integrity requirement.
- Shared causes found by STPA (for example, one sensor feeding two controllers) point to common cause failures that a fault tree would otherwise treat as independent.
- STPA has no native probability model. [Inference] Teams that need prioritization typically rank scenarios by severity and engineering judgment, then use quantitative methods such as FTA on the highest-ranked UCAs.

### Place in the Safety Lifecycle

STPA's output feeds hazard analysis, safety goals, functional safety concept, and technical safety requirements, and the scenarios inform verification planning and safety case arguments. [Unverified] STPA is generally not a technique that IEC 61508 or ISO 26262 mandates, and some documents such as ISO 21448 (SOTIF) are commonly cited as listing it among suitable techniques, so confirm acceptance against the edition and assessor your project uses.

### Tools

Spreadsheets and plain-text data files are enough for small analyses. [Unverified] Dedicated tools exist, such as the open-source XSTAMPP and its successor A-STPA, and some model-based systems engineering tools can hold STPA models, but availability and maintenance status change, so confirm before adopting. The MIT Partnership for a Systems Approach to Safety (PSAS) hosts the STPA Handbook and related material.

### Common Pitfalls

1. **Writing hazards as component failures.** Hazards are system states.
2. **Confusing the control structure with a physical architecture.** It is a functional model of control and feedback.
3. **Writing UCAs without context.** Without a testable context, the UCA cannot be verified or inverted into a requirement.
4. **Mixing causes into UCAs.** Causes belong in Step 4.
5. **Skipping the non-hazardous cases.** Record why they are non-hazardous so reviewers see they were considered.
6. **Ignoring feedback and process models.** Most scenarios involve wrong or stale beliefs.
7. **Stopping at the controller constraint.** A constraint with no scenario analysis does not tell designers what to change.
8. **Treating the analysis as one-off.** Repeat it when the design, software, operating domain, or procedures change.
9. **Analyzing only the autonomy software.** Include humans, procedures, maintenance, and fleet-level controllers.
10. **Expecting probabilities.** STPA identifies and explains hazards. Use quantitative methods separately when numbers are required.

### Review Checklist

- Losses, hazards, and constraints are defined, with each hazard traced to a loss and written as a system state.
- The control structure shows all controllers (including humans), control actions, feedback, and responsibilities.
- Every control action is examined against all four UCA types, with non-hazardous cases justified.
- Every UCA has a specific context, hazard links, and a controller constraint.
- Every UCA has scenarios of both types where applicable, covering the causal factor locations.
- Every scenario leads to a requirement or design decision with an owner and a verification method.
- Conflicts between constraints are resolved through design, and the resolution is recorded.
- The analysis is version controlled, independently reviewed, and updated with design changes.

**Key Points**

- STPA treats safety as a control problem. Accidents occur when safety constraints are not enforced by the control structure.
- A hazard is a system state, and the four steps are: define purposes, model the control structure, identify UCAs, identify loss scenarios.
- UCAs come in four types (not provided, provided, wrong timing or order, wrong duration) and are only hazardous in a specific context.
- Scenarios explain UCAs through eight causal factor locations: algorithm, process model, other controller inputs, control path, actuator, controlled process, sensor, and feedback path.
- Process model flaws are the central mechanism: a controller acts safely only if its beliefs match reality.
- Requirements derived from STPA should favor hazard elimination over runtime controls.
- STPA complements FTA and FMEA. It finds flawed requirements and unsafe interactions, and failure-based methods quantify random failure combinations.

**Conclusion**

STPA gives a structured way to ask how a robot's controllers could behave unsafely even when every component works as specified. By tracing losses to hazards, unsafe control actions, causal scenarios, and verifiable requirements, it exposes missing constraints, stale or wrong beliefs, timing hazards, and design conflicts early, when they are cheapest to fix. Its value depends on precise, system-level hazards, a faithful control structure model, context-specific UCAs, and honest iteration as the design changes.

**Related Topics**

- STAMP and CAST (Causal Analysis based on Systems Theory) for accident investigation
- STPA-Sec and combined safety-security analysis
- Hazard Analysis and Risk Assessment (HARA)
- Fault Tree Analysis and Common Cause Failure modeling
- Failure Modes and Effects Analysis (FMEA) and FMEDA
- Safety requirements specification and traceability
- Safety of the Intended Functionality (SOTIF) and perception limitations
- Human factors, mode confusion, and operator interface design
- Safety case construction and assurance arguments
- Runtime monitoring, watchdogs, and safety envelope design