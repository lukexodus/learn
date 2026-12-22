## Use Cases, User Stories, and Scenarios


Use cases, user stories, and scenarios are three complementary techniques for capturing functional requirements from the perspective of the people and systems that interact with a product. A **scenario** is a concrete narrative of one specific sequence of interactions, a **use case** is a structured specification of the goal-directed interactions between an actor and a system (including alternate and failure paths), and a **user story** is a short, informal statement of a need intended to prompt conversation and be refined through acceptance criteria. In robotics and automation, these techniques must be adapted: the "user" may be an operator, maintenance technician, safety officer, fleet manager, another machine, or a person who merely shares a workspace with the robot, and the interactions are shaped by physical processes, timing, and hazards rather than only screens and forms.

### Why These Techniques Matter in Robotics and Automation

- They anchor requirements in **stakeholder goals** rather than in components or implementation.
- They reveal **interfaces and actors** (human, machine, external system) that are easy to overlook, such as a forklift driver crossing an AGV route.
- They expose **exception and fault handling** early (sensor loss, blocked path, comms outage).
- They provide a natural source of **acceptance tests** and simulation scenarios.
- They support communication between mechanical, electrical, software, safety, and operations teams who do not share a vocabulary.

**Key Points**

- These are elicitation and specification aids; they do not replace verifiable, measurable system requirements.
- A good practice is to derive formal "shall" requirements (for example, in EARS form) from the behaviors identified in use cases and stories, and to trace tests back to them.
- Physical and safety aspects rarely appear in a "happy path" narrative; deliberately search for them.

### Comparing the Three Techniques

| Aspect | Scenario | Use Case | User Story |
| --- | --- | --- | --- |
| **Level of detail** | Concrete, single instance | Structured, covers many paths | Brief, deferred detail |
| **Typical form** | Narrative or storyboard | Template with steps and extensions | "As a..., I want..., so that..." plus acceptance criteria |
| **Scope** | One path through the system | One goal, all variations | One increment of value |
| **Primary audience** | Stakeholders, testers, designers | Analysts, architects, testers | Agile team, product owner |
| **Strength** | Vivid, easy to validate with users | Completeness, traceability | Lightweight, conversation-driven |
| **Weakness** | Not exhaustive | Can become heavy or over-specified | Can hide complexity and non-functional needs |
| **Typical artifact** | Story or sequence description | Use case specification and diagram | Backlog item |

The three are often combined: scenarios illustrate use cases, user stories are sliced from use cases (or from epics), and each story or use case is verified by one or more scenarios.

```mermaid
flowchart TD
    N[Stakeholder Goal / Need] --> E[Epic or Use Case Goal]
    E --> US1[User Story 1]
    E --> US2[User Story 2]
    E --> US3[User Story 3]
    E --> UC[Use Case Specification<br/>main flow + extensions]
    UC --> SC1[Scenario: Nominal]
    UC --> SC2[Scenario: Alternate]
    UC --> SC3[Scenario: Failure / Hazard]
    US1 --> AC[Acceptance Criteria]
    SC1 --> AC
    SC2 --> AC
    SC3 --> AC
    AC --> REQ[Formal Requirements - EARS/shall]
    AC --> TEST[Acceptance Tests and Simulation Cases]
    REQ --> TEST
```

### Actors and Stakeholders in Robotic Systems

An **actor** is a role external to the system that interacts with it. Actors are roles, not individuals, and one person can play several. Actors may be human or non-human.

| Actor type | Robotics examples |
| --- | --- |
| **Primary actor** (initiates and benefits) | Line operator, warehouse picker, fleet supervisor |
| **Supporting actor** (provides service to the system) | Warehouse management system (WMS), MES, cloud service, elevator controller, charging station |
| **Offstage stakeholder** (has interest, does not interact directly) | Safety officer, regulator, insurer, plant manager, maintenance planner |
| **Bystander / incidental actor** | Pedestrian, forklift driver, visitor crossing the workspace |
| **Malicious actor** | Attacker attempting to spoof commands (for security use cases, often called misuse or abuse cases) |
| **Other machines** | Conveyor, PLC, other robots, IoT sensors |
| **Time or environment** | Scheduler trigger, ambient conditions (as event sources) |

**Key Points**

- Include the human who is **not** operating the robot but is exposed to it; they drive many safety requirements.
- Identify actors before writing any use cases; missing actors produce missing interfaces.
- The **system boundary** must be explicit: decide what is inside the robotic system and what is an external actor.

### Scenarios

A **scenario** describes a specific instance of use, with named context, concrete data, and a sequence of events. It is intentionally narrow, which makes it easy for stakeholders to understand and challenge.

#### Types of Scenarios

| Scenario type | Purpose |
| --- | --- |
| **As-is scenario** | Describes how work is done today, revealing problems and constraints |
| **To-be (visionary) scenario** | Describes how work will be done with the new system |
| **Nominal / happy-path scenario** | Everything works as intended |
| **Alternate scenario** | A valid variation (different route, optional step) |
| **Exception / failure scenario** | Faults, errors, blocked paths, degraded operation |
| **Hazard scenario** | A dangerous situation derived from hazard analysis (near-miss, human intrusion) |
| **Misuse / abuse scenario** | Deliberate or careless improper use, including cyber attack |
| **Edge-case scenario** | Boundary conditions (full payload, minimum light, maximum slope) |

#### Writing a Good Scenario

Include: the context (place, time, conditions), the actors, the initial state, the triggering event, the sequence of actions and responses, and the outcome. Use realistic values.

**Example**

**Scenario: Night-shift pallet transfer with a blocked aisle**

At 02:15 in the cold-storage warehouse (ambient -18 °C), AGV-07 is assigned to carry a 600 kg pallet from Dock 3 to Rack C-14. Halfway along Aisle 5, a forklift stops in the aisle to load a truck and blocks the route. AGV-07 detects the obstacle with its front scanner, stops 0.6 m short of it, waits 20 seconds, then requests a new route from the fleet manager. The fleet manager returns a detour via Aisle 6, which adds 40 meters. AGV-07 follows the detour, delivers the pallet, and reports a 2-minute delay. The shift supervisor is notified of the blockage on the dashboard.

Questions this scenario provokes (each may become a requirement):

- How close may the AGV stop to a stationary obstacle?
- How long does it wait before rerouting, and who decides?
- What if the detour is also blocked?
- Does the battery remain sufficient in cold conditions after the longer route?
- Does the supervisor need an alert, and with what latency?

#### Storyboards and Sequence Narratives

For physical systems, **storyboards** (annotated sketches of sequential frames showing the robot, environment, and people) are effective, particularly for human-robot interaction. They help stakeholders react to workspace layout, motion paths, and handover points.

### Use Cases

A **use case** specifies the interactions between one or more actors and the system that lead to a goal, including the ways the interaction may vary or fail. Use cases were popularized by Ivar Jacobson and refined extensively by Alistair Cockburn, whose "Writing Effective Use Cases" formalized goal levels and templates. Practices vary between organizations and editions of guidance.

#### Use Case Diagram Elements

A UML use case diagram shows actors, use cases (ovals), and the system boundary (a box). Relationships include:

- **Association**: actor participates in the use case.
- **Include** (`\<\<include\>\>`): a use case always incorporates another (mandatory shared behavior).
- **Extend** (`\<\<extend\>\>`): a use case optionally adds behavior at a defined extension point under a condition.
- **Generalization**: a specialized use case or actor inherits from a general one.

```mermaid
flowchart LR
    OP((Operator))
    FM((Fleet Manager))
    MT((Maintenance Technician))
    PED((Pedestrian / Bystander))
    WMS[[WMS - external system]]
    subgraph SYS[Autonomous Mobile Robot System]
        UC1(Execute Transport Mission)
        UC2(Avoid Obstacle and Reroute)
        UC3(Charge Battery)
        UC4(Handle Emergency Stop)
        UC5(Perform Diagnostics)
        UC6(Update Firmware)
        UC7(Authenticate User)
    end
    OP --> UC1
    FM --> UC1
    FM --> UC6
    MT --> UC5
    MT --> UC6
    PED -.-> UC4
    WMS --> UC1
    UC1 -. include .-> UC2
    UC1 -. include .-> UC4
    UC6 -. include .-> UC7
    UC3 -. extend .-> UC1
```

Use case diagrams give an overview of scope but contain little detail. The **textual specification** is the real requirement content.

#### Use Case Goal Levels (Cockburn)

| Level | Description | Robotics example |
| --- | --- | --- |
| **Summary (cloud/kite)** | Multiple user-goal sessions; business context | "Operate warehouse fulfillment for a shift" |
| **User goal (sea level)** | One actor achieves one goal in one sitting | "Execute transport mission" |
| **Subfunction (fish/clam)** | Step used by user-goal use cases | "Authenticate operator", "Dock at charger" |

Most use cases should be written at **user-goal level**; summary and subfunction levels are used sparingly.

#### Use Case Template

A commonly used fully dressed template contains:

| Field | Content |
| --- | --- |
| **ID and Name** | Unique ID; active verb-noun phrase ("Execute Transport Mission") |
| **Goal / Description** | What the primary actor wants to accomplish |
| **Primary actor** | Who initiates |
| **Supporting actors** | External systems and other participants |
| **Stakeholders and interests** | Who cares and what they need |
| **Scope** | The system under design |
| **Level** | Summary, user goal, subfunction |
| **Preconditions** | What must be true before start |
| **Trigger** | Event that starts the use case |
| **Main success scenario (basic flow)** | Numbered steps in the normal case |
| **Extensions (alternate flows)** | Variations and failures, keyed to step numbers |
| **Postconditions (success guarantees)** | What is true after success |
| **Minimal guarantees** | What is true even on failure (for safety, typically the safe state) |
| **Special requirements / NFRs** | Performance, environmental, safety, security constraints |
| **Technology and data variations** | Variants of interfaces or data formats |
| **Frequency of use** | Estimated occurrence |
| **Open issues** | Unresolved questions |

The **minimal guarantees** field is particularly valuable for robotics: it forces the analyst to state what remains true when the goal is abandoned (for example, "the AGV is stopped, brakes engaged, and the fleet manager is informed").

#### Writing Style for Steps

- Use simple present tense, active voice, one actor-action per step ("The AGV stops.").
- Show the **intent** of the interaction, not the mechanism ("The AGV requests a route", not "The AGV sends a JSON message over MQTT").
- Number every step so extensions can reference them (for example, step 4a).
- Keep the flow readable: a main scenario usually has 3 to 12 steps.

#### Example: Fully Dressed Use Case

**Use Case UC-01: Execute Transport Mission**

| Field | Content |
| --- | --- |
| **Primary actor** | Fleet Manager (via WMS-issued task) |
| **Supporting actors** | WMS, Pedestrian/Bystander (incidental), Charging Station |
| **Stakeholders and interests** | Operator: reliable, timely delivery. Safety officer: no harm to people. Maintenance: minimal wear, clear fault reports. Plant manager: throughput. |
| **Scope / Level** | Autonomous mobile robot (AMR) system, user goal |
| **Preconditions** | AMR is in autonomous mode, localized, battery above 30%, no active safety faults |
| **Trigger** | WMS issues a transport task to the fleet manager |
| **Postconditions (success)** | Payload delivered to destination, task marked complete in WMS, AMR available for next task |
| **Minimal guarantees** | AMR is in a safe state (stopped or moving within safe limits); task status and fault reason are reported |

**Main success scenario**

1. The fleet manager assigns the transport task to an available AMR.
2. The AMR confirms it can perform the task (battery, capability, availability).
3. The AMR navigates to the pickup location.
4. The AMR docks with the payload and verifies its presence and identity.
5. The AMR navigates to the destination while monitoring its surroundings.
6. The AMR aligns with the drop-off point.
7. The AMR releases the payload and verifies the transfer.
8. The AMR reports task completion to the fleet manager.
9. The fleet manager updates the WMS and marks the AMR available.

**Extensions (alternate and failure flows)**

- 2a. Battery is insufficient for the task:
  - 2a1. The AMR declines the task and reports the reason.
  - 2a2. The fleet manager assigns the task to another AMR or schedules charging (extends to UC-03 Charge Battery).
- 5a. An obstacle blocks the planned path:
  - 5a1. The AMR stops at a safe distance.
  - 5a2. The AMR requests a re-route; if none is available within the allowed wait time, it notifies the fleet manager and holds position.
- 5b. A person enters the protective field:
  - 5b1. The AMR performs a protective stop.
  - 5b2. When the field is clear and the restart condition is met, the AMR resumes.
- 5c. Communication with the fleet manager is lost:
  - 5c1. The AMR continues to a safe stopping location within the allowed degraded-mode time, then stops.
  - 5c2. The AMR resumes when communication returns and the task is revalidated.
- 4a. Payload is not detected or does not match the expected identity:
  - 4a1. The AMR aborts the pickup and reports a payload error.
- 7a. Payload transfer cannot be verified:
  - 7a1. The AMR holds the payload, alerts the fleet manager, and awaits operator intervention.
- *a. At any time, the emergency stop is activated:
  - *a1. The AMR stops per the emergency-stop requirements and reports the event.

**Special requirements**: stopping within a specified distance (from safety requirements), operation across the site's temperature range, authenticated task commands, and logging of every task transition.

The use case yields formal requirements. For example, extension 5c gives: "If communication with the fleet manager is lost for more than 500 ms, then the AMR shall stop at the nearest safe location." (an EARS unwanted-behavior statement).

#### Use Case Flow (Behavioral View)

```mermaid
sequenceDiagram
    participant FM as Fleet Manager
    participant AMR as AMR
    participant WMS as WMS
    FM->>AMR: Assign transport task
    AMR->>AMR: Check battery and capability
    alt Battery insufficient
        AMR-->>FM: Decline task with reason
    else Battery sufficient
        AMR-->>FM: Accept task
        AMR->>AMR: Navigate to pickup
        AMR->>AMR: Dock, verify payload
        loop En route
            AMR->>AMR: Monitor surroundings
            opt Obstacle detected
                AMR->>FM: Request re-route
                FM-->>AMR: New route or hold
            end
        end
        AMR->>AMR: Align and release payload
        AMR-->>FM: Report completion
        FM->>WMS: Update task status
    end
```

#### Include and Extend in Practice

- Use **include** to factor out shared mandatory behavior (for example, every mission includes "Authenticate command source").
- Use **extend** for optional or conditional behavior (for example, "Charge Battery" extends "Execute Transport Mission" when the state of charge falls below a threshold).
- Avoid deep hierarchies of include and extend relationships; they can obscure the main flow and complicate traceability.

### User Stories

A **user story** is a short description of functionality from the viewpoint of a person or actor who values it. In agile methods, the story is a **placeholder for a conversation**; details emerge through discussion and acceptance criteria. The concept was popularized in Extreme Programming and by Mike Cohn.

#### The Standard Format

```plaintext
As a <role>, I want <capability> so that <benefit>.
```

The three parts serve distinct purposes: the role identifies whose value is being served, the capability states the desired behavior, and the benefit states the reason, which helps the team evaluate alternatives.

#### The 3 C's (Ron Jeffries)

- **Card**: the concise written statement.
- **Conversation**: the discussion that elaborates the details.
- **Confirmation**: the acceptance criteria and tests that confirm the story is done.

#### INVEST Criteria (Bill Wake)

| Letter | Criterion | Meaning |
| --- | --- | --- |
| **I** | Independent | Can be developed and delivered in any order with minimal dependency |
| **N** | Negotiable | Not a contract; details are open to discussion |
| **V** | Valuable | Delivers value to a user or stakeholder |
| **E** | Estimable | Team can size it |
| **S** | Small | Fits within an iteration |
| **T** | Testable | Has clear acceptance criteria |

#### Story Hierarchy

- **Theme**: a grouping of related work (for example, "Fleet safety").
- **Epic**: a large story spanning multiple iterations.
- **Story**: fits within one iteration.
- **Task**: a technical work item implementing part of a story.

#### Robotics-Adapted Examples

| Role | Story |
| --- | --- |
| Line operator | As a line operator, I want to pause a robot from the pendant so that I can clear a jam without powering down the cell. |
| Fleet manager | As a fleet manager, I want to see all AMR positions and battery levels on one map so that I can reassign tasks before robots run low. |
| Maintenance technician | As a maintenance technician, I want the robot to report which joint exceeded its torque limit so that I can service the correct component. |
| Safety officer | As a safety officer, I want every protective stop logged with timestamp and cause so that I can investigate incidents. |
| Warehouse worker (bystander) | As a warehouse worker, I want the AMR to slow down when I am nearby so that I can work safely in the same aisle. |
| Integrator | As a system integrator, I want a documented API for task assignment so that I can connect the robot to our WMS. |
| Security engineer | As a security engineer, I want firmware updates to be cryptographically verified so that unauthorized code cannot run on the robot. |

#### Acceptance Criteria

Acceptance criteria state the conditions under which a story is considered done. Two common formats:

**1. Rule-oriented (checklist)**

- The pendant pause button stops motion within 200 ms.
- The robot resumes only after the operator confirms a restart.
- The pause event is logged with a timestamp and operator ID.

**2. Scenario-oriented (Given-When-Then, from behavior-driven development)**

```gherkin
Feature: Pause robot from pendant

  Scenario: Operator pauses a moving robot
    Given the robot is executing a program in automatic mode
    When the operator presses the pause button on the pendant
    Then the robot decelerates to a stop within 200 ms
    And the program state is preserved
    And the pause event is logged with a timestamp and operator ID

  Scenario: Resume requires explicit confirmation
    Given the robot is paused
    When the operator presses the resume button
    Then the robot prompts for confirmation
    And the robot does not move until the operator confirms
```

The Given-When-Then structure aligns with EARS: **Given** corresponds to a state or precondition, **When** to an event, and **Then** to the system response.

#### Definition of Ready and Definition of Done

- **Definition of Ready**: criteria a story meets before entering an iteration (clear role and value, acceptance criteria, dependencies identified, sized, safety impacts assessed).
- **Definition of Done**: criteria for completion (code reviewed, tests passed, simulation and hardware-in-the-loop checks done where applicable, documentation and traceability updated, safety and security review complete).

#### Story Splitting

Large stories are split along dimensions that preserve user value:

| Splitting pattern | Example |
| --- | --- |
| By workflow step | Pickup, transport, drop-off as separate stories |
| By business rule variation | Standard pallets, then oversized pallets |
| By data or interface variation | One WMS integration first, another later |
| By operation type | Create, read, update, delete for task management |
| By performance or quality level | Basic obstacle stopping first, then optimized smooth avoidance |
| By path | Nominal path first, then fault-handling paths |
| Simple then complex | Single robot, then multi-robot coordination |
| Spike | Time-boxed investigation of an unknown (for example, sensor performance in steam) |

Split **vertically** (each piece delivers end-to-end value across layers) rather than horizontally by technical layer (for example, "build the database", "build the UI").

#### Limitations of User Stories in Robotics and Automation

- Stories can hide **non-functional, safety, and environmental requirements**; capture them through explicit constraint stories, acceptance criteria, or a separate requirements baseline.
- Physical integration and long-lead hardware do not fit neatly into short iterations; plan for staged delivery (simulation, hardware-in-the-loop, pilot).
- Regulated and safety-critical work requires **formal traceability and documentation**; stories alone rarely satisfy assessors, so stories are usually supplemented with structured requirements and a safety case.
- Behavior emergent from multiple subsystems is difficult to express as isolated stories.

**Key Points**

- Use stories for user-visible value and use structured requirements for hard constraints and integrity levels.
- Attach constraints (timing, safety, environment) as acceptance criteria or as separate constraint items tied to the story.

### Techniques Related to Use Cases and Scenarios

#### Misuse and Abuse Cases

A **misuse case** (Sindre and Opdahl) is a use case from the point of view of an adversary or an unwanted actor. It is used to elicit security and safety requirements.

- **Misuser**: attacker, careless operator, or a person deliberately bypassing a safeguard.
- **Misuse case**: "Spoof motion command", "Bypass light curtain", "Tamper with firmware".
- **Mitigation use case**: "Authenticate command source", "Detect and log tampering".

Each misuse case links to mitigating requirements (for example, "The robot controller shall accept motion commands only from authenticated clients").

#### Hazard-Derived Scenarios

Scenarios can be generated systematically from hazard analysis:

| Hazard analysis output | Derived scenario |
| --- | --- |
| FMEA failure mode: encoder signal loss | "Encoder cable is severed while the arm is moving" |
| HAZOP deviation: MORE speed | "Drive controller commands speed above limit near a person" |
| STPA unsafe control action | "Controller does not issue stop when a person enters the field" |
| Threat (STRIDE): spoofing | "Attacker sends forged task command over Wi-Fi" |

Each hazard scenario should end with a **required safe outcome**, which then becomes a requirement and a test case.

#### Personas and Role Models

**Personas** are archetypal users with goals, skills, and context (for example, "Maria, night-shift operator, 8 years experience, wears gloves, limited time for pendant menus"). They keep design decisions grounded in realistic human factors such as gloved-hand operation, noise, poor lighting, and cognitive load under alarms.

#### Operational Concept and Mission Profiles

A **Concept of Operations (ConOps)** (per ISO/IEC/IEEE 29148 and IEEE 1362) describes how the system will be used in its operational environment. A **mission profile** (or duty cycle) quantifies typical use: task types, durations, loads, environmental conditions, and frequencies. Mission profiles supply the numbers used in performance, energy, and reliability requirements.

| Element | Example values |
| --- | --- |
| Mission types | Pallet transfer, shuttle, replenishment |
| Duration and shift pattern | 8 h shifts, 2 shifts per day |
| Payload distribution | 60% at 200 kg, 30% at 400 kg, 10% at 600 kg |
| Route characteristics | 60% straight aisles, 30% intersections, 10% ramps |
| Environment | -18 to +25 °C, floor humidity events |
| Human interaction density | Peak 15 pedestrian encounters per hour |

### Deriving Requirements from Use Cases, Stories, and Scenarios

A repeatable derivation process:

```mermaid
flowchart TD
    A[Identify Actors and System Boundary] --> B[Elicit Goals: interviews, observation, workshops]
    B --> C[Write Scenarios: nominal, alternate, failure, hazard, misuse]
    C --> D[Consolidate into Use Cases and Stories]
    D --> E[Add Extensions, Guarantees, Acceptance Criteria]
    E --> F[Extract Formal Requirements: EARS / shall statements]
    F --> G[Add Constraints: performance, safety, security, environment]
    G --> H[Review with Stakeholders and Safety Engineers]
    H --> I{Gaps or conflicts?}
    I -- Yes --> C
    I -- No --> J[Baseline and Trace to Design and Tests]
```

**Example: Extraction from the Transport Mission use case**

| Source (UC-01) | Derived requirement (EARS) | Type |
| --- | --- | --- |
| Step 2 / extension 2a | If the battery state of charge is insufficient for the assigned task, then the AMR shall decline the task and report the reason to the fleet manager. | Unwanted behavior |
| Step 5 / extension 5a | When an obstacle blocks the planned path, the AMR shall stop at least 0.5 m from the obstacle. | Event-driven |
| Extension 5b | When a person enters the protective field, the AMR shall perform a protective stop within 300 ms. | Event-driven (safety) |
| Extension 5c | If communication with the fleet manager is lost for more than 500 ms, then the AMR shall stop at the nearest safe location. | Unwanted behavior |
| Step 7 | When the payload is released, the AMR shall verify the transfer using the payload sensor within 2 seconds. | Event-driven |
| Special requirements | The AMR shall log every task state transition with a timestamp. | Ubiquitous |

Each derived requirement should retain a **trace link** to its source use case step or story so that changes in one are visible in the other.

### Verification and Validation with Scenarios

Scenarios and acceptance criteria become tests at multiple levels:

| Test level | Scenario usage |
| --- | --- |
| **Unit / component** | Given-When-Then tests for individual behaviors (for example, stop logic) |
| **Simulation (SIL)** | Run scenarios in Gazebo, Isaac Sim, or similar with varied parameters and injected faults |
| **Hardware-in-the-loop (HIL)** | Real controller with simulated sensors and actuators for timing and fault tests |
| **Integration** | Multi-component flows (AMR with fleet manager and WMS) |
| **System acceptance** | End-to-end scenarios on the real system, on site |
| **Field trial / pilot** | Real operations, observing uncovered scenarios |

**Scenario coverage** can be reasoned about along dimensions such as actors, environmental conditions, faults, and boundary values. The number of combinations grows quickly. If there are $n$ independent parameters each with $k_i$ representative values, the full combinatorial space is:

$$N = \prod_{i=1}^{n} k_i$$

Testing every combination is usually infeasible, so techniques such as **equivalence partitioning**, **boundary value analysis**, and **pairwise (combinatorial) testing** reduce the set while covering interactions. The adequacy of any reduced set depends on the parameter model and should be reviewed.

### Example: Encoding Scenarios as Executable Specifications

The following Python sketch expresses hazard and nominal scenarios as data-driven acceptance tests against a simplified AMR behavior model. It is illustrative: the model, thresholds, and timings are assumptions for demonstration, and real verification would run against the actual controller, a simulator, or hardware.

```python
from dataclasses import dataclass
from enum import Enum, auto


class Mode(Enum):
    MOVING = auto()
    STOPPED = auto()
    REROUTING = auto()
    SAFE_HOLD = auto()


@dataclass
class World:
    obstacle_distance_m: float | None = None      # None = clear path
    person_in_protective_field: bool = False
    comms_loss_ms: int = 0
    reroute_available: bool = True
    battery_pct: float = 80.0


@dataclass
class AMR:
    mode: Mode = Mode.MOVING
    stop_distance_to_obstacle_m: float | None = None
    reasons: list[str] = None

    def __post_init__(self):
        self.reasons = []

    def step(self, w: World) -> None:
        # Most restrictive conditions are evaluated first (fail toward safe)
        if w.person_in_protective_field:
            self.mode = Mode.STOPPED
            self.reasons.append("protective stop: person in field")
            return
        if w.comms_loss_ms > 500:
            self.mode = Mode.SAFE_HOLD
            self.reasons.append("comms lost: stop at safe location")
            return
        if w.obstacle_distance_m is not None and w.obstacle_distance_m <= 1.0:
            self.stop_distance_to_obstacle_m = w.obstacle_distance_m
            self.mode = Mode.REROUTING if w.reroute_available else Mode.STOPPED
            self.reasons.append("obstacle: stop then reroute or hold")
            return
        self.mode = Mode.MOVING


# Each scenario: (name, world, expected mode, expected reason fragment)
SCENARIOS = [
    ("nominal transit", World(), Mode.MOVING, None),
    ("obstacle with detour available", World(obstacle_distance_m=0.8, reroute_available=True),
     Mode.REROUTING, "obstacle"),
    ("obstacle, no detour", World(obstacle_distance_m=0.8, reroute_available=False),
     Mode.STOPPED, "obstacle"),
    ("person enters protective field", World(person_in_protective_field=True),
     Mode.STOPPED, "protective stop"),
    ("comms loss > 500 ms", World(comms_loss_ms=700), Mode.SAFE_HOLD, "comms lost"),
    ("person present AND comms lost (most restrictive wins)",
     World(person_in_protective_field=True, comms_loss_ms=900), Mode.STOPPED, "protective stop"),
]


def run() -> None:
    failures = 0
    for name, world, expected_mode, expected_reason in SCENARIOS:
        amr = AMR()
        amr.step(world)
        ok = amr.mode == expected_mode and (
            expected_reason is None or any(expected_reason in r for r in amr.reasons)
        )
        print(f"{'PASS' if ok else 'FAIL'}  {name}: mode={amr.mode.name}, reasons={amr.reasons}")
        failures += 0 if ok else 1
    print(f"\n{len(SCENARIOS) - failures}/{len(SCENARIOS)} scenarios passed")


if __name__ == "__main__":
    run()
```

**Output**

| Scenario | Resulting mode | Recorded reason |
| --- | --- | --- |
| nominal transit | MOVING | (none) |
| obstacle with detour available | REROUTING | obstacle: stop then reroute or hold |
| obstacle, no detour | STOPPED | obstacle: stop then reroute or hold |
| person enters protective field | STOPPED | protective stop: person in field |
| comms loss > 500 ms | SAFE_HOLD | comms lost: stop at safe location |
| person present AND comms lost | STOPPED | protective stop: person in field |

All six scenarios pass, and the final case demonstrates a conflict-resolution rule (the most restrictive safe behavior takes priority).

**Key Points**

- Keeping scenarios as executable data makes them reusable as regression tests and as simulator inputs.
- Combined-fault scenarios (the last row) expose priority and conflict rules that single-fault scenarios miss.

### Choosing Between Use Cases, User Stories, and Scenarios

| Situation | Recommended approach |
| --- | --- |
| Regulated or safety-critical system needing formal traceability | Use cases plus formal shall requirements, with hazard scenarios |
| Agile product development with a close customer | User stories with acceptance criteria, scenarios for clarification |
| Early discovery, stakeholder alignment | Scenarios, storyboards, personas |
| Complex interactions with many exceptions | Fully dressed use cases |
| Multi-vendor integration | Use cases with explicit interface actors and sequence diagrams |
| Security analysis | Misuse cases and abuse scenarios |
| Test and simulation planning | Scenarios (including generated and parameterized ones) |

Hybrid approaches are common: for example, a safety-critical robot program may maintain a formal requirements baseline and use cases for verification, while using user stories to manage day-to-day development of non-safety functions.

### Documentation and Traceability

- Assign unique IDs to use cases (UC-xx), stories (US-xx), and scenarios (SC-xx).
- Link each to its stakeholder need, to derived requirements, to design elements, and to tests.
- Record rationale and assumptions (for example, frequency estimates from site observation).
- Keep a glossary so that terms such as "protective field", "safe location", and "task" have one definition.
- Manage changes through impact analysis; a change to a use case step can affect several requirements and tests.

| Trace link | From | To |
| --- | --- | --- |
| Derives | Stakeholder need | Use case / story |
| Refines | Use case / story | Formal requirement |
| Satisfied by | Requirement | Design element |
| Verified by | Requirement / story | Test case / scenario |
| Mitigates | Requirement | Hazard or threat |

### Common Pitfalls

1. **Writing only the happy path** and omitting alternate, failure, and hazard flows.
2. **Missing actors**, especially bystanders, maintenance staff, and external machines.
3. **Describing the mechanism** ("clicks button X, sends message Y") instead of the goal and intent.
4. **Use cases that are too large or too fine-grained**, such as a use case for every button press.
5. **Overusing include and extend**, producing fragmented specifications that are hard to read.
6. **Stories without acceptance criteria**, making "done" subjective and untestable.
7. **Stories that are technical tasks in disguise** ("As a developer, I want a message queue").
8. **Omitting non-functional and safety constraints** because the story format does not prompt for them.
9. **Ignoring the physical environment** (lighting, floor conditions, gloves, noise) in scenarios.
10. **Treating stories or use cases as final requirements** rather than as inputs to a verified requirements baseline.
11. **No link to tests**, so scenarios are written once and never used for verification.
12. **Stale artifacts**, where the system evolves but use cases and stories are not updated.

### Checklist

- System boundary and all actors (including bystanders and external systems) identified
- Each use case has a goal, preconditions, trigger, main flow, extensions, postconditions, and minimal guarantees
- Alternate, failure, hazard, and misuse paths considered for each goal
- Stories follow role-capability-benefit form and satisfy INVEST
- Every story has testable acceptance criteria (rule-based or Given-When-Then)
- Scenarios use realistic context and concrete values
- Safety, security, performance, and environmental constraints attached or referenced
- Formal requirements (for example, EARS) extracted and traced back to their source
- Scenarios reused as simulation cases and acceptance tests
- Glossary maintained; terms consistent
- Artifacts reviewed by operators, safety engineers, and domain experts
- Change impact analysis performed when any artifact is modified

**Conclusion**

Scenarios, use cases, and user stories give requirements engineers complementary lenses: scenarios make behavior concrete and easy to validate, use cases provide structured and complete specifications of goal-directed interaction including failures, and user stories deliver lightweight, testable increments of value for agile teams. In robotic and automation systems, their effectiveness depends on deliberately extending them beyond the happy path to cover bystanders, hazards, faults, degraded operation, and misuse, and on converting their content into measurable, traceable requirements and executable tests. Used together with structured requirement syntax and hazard analysis, they connect stakeholder intent to verifiable engineering behavior.

**Related Topics**

- EARS and controlled natural language for deriving formal requirements
- Behavior-driven development (Gherkin, Cucumber, behave) for executable acceptance tests
- Hazard analysis techniques (HAZOP, FMEA, STPA) for generating hazard scenarios
- Misuse cases, abuse cases, and threat modeling (STRIDE) for security requirements
- Concept of Operations (ConOps) and mission profile definition
- Operational Design Domain (ODD) specification for autonomous systems
- Simulation-based scenario testing (Gazebo, Isaac Sim, CARLA-style scenario languages)
- Scenario description languages and parameterized scenario generation
- Storyboarding, personas, and human-robot interaction design methods
- Requirements traceability and model-based systems engineering (SysML use case and sequence diagrams)