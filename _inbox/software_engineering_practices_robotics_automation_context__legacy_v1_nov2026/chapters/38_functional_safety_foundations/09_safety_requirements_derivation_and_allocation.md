## Safety Requirements Derivation and Allocation


Safety requirements derivation and allocation is the engineering activity that turns identified hazards and safety goals into a verifiable, traceable set of requirements, then assigns each requirement to a specific element of the system architecture (hardware, software, human procedure, or external measure). It sits between hazard analysis and detailed design. Its quality determines whether a safety case can later show that every hazard is controlled by something concrete, tested, and owned.

The activity is described in several standards, with different vocabulary:

- **IEC 61508**: overall safety requirements, then safety requirements allocation, then the E/E/PE system safety requirements specification (Parts 1, 2, and 3).
- **ISO 26262**: safety goals, functional safety requirements (the functional safety concept), technical safety requirements (the technical safety concept), then hardware and software safety requirements (Parts 3 to 6).
- **ISO 13849-1 and IEC 62061**: specification of safety functions (the required performance, response time, and operating conditions), then design of the safety-related control system.
- **ISO 12100**: the three-step method (inherently safe design, safeguarding and complementary protective measures, information for use).

Check the edition your project is bound to, because terminology and clause numbering change between editions.

In robotics and automation, the practical questions are:

- What exactly must the safety controller, the drive, and the software each do, and how fast, to prevent a hazard?
- Where does a requirement belong: in a hardware safety function, in software, in an operating procedure, or in a design change that removes the hazard?
- How is a requirement traced back to the hazard that justifies it and forward to the test that verifies it?
- How are integrity levels (SIL, PL, ASIL) distributed over a redundant or layered architecture?

### Prerequisites

Each prerequisite below includes a robotics example. If one is unfamiliar, work through it first, because derivation and allocation use all of them.

#### Hazard, risk, and safety goal

- **Hazard**: a potential source of harm. Example: an autonomous mobile robot (AMR) moving at speed where a person is walking.
- **Risk**: the combination of the severity of harm and the probability of its occurrence.
- **Safety goal (or top-level safety requirement)**: the highest-level statement of what must be achieved or avoided to keep the risk tolerable. Example: "The AMR shall not contact a person at a speed that can cause injury."

A safety goal states **what** must hold. It does not state **how**. The how is what derivation produces.

#### Safety function

A **safety function** is a function whose failure can increase risk. It is typically a chain of sensing, evaluation, and actuation. Example: a safety LiDAR detects a person, a safety controller evaluates the protective field against current speed, and a safe torque off (STO) circuit removes motor torque. Safe torque off is a drive function that prevents the motor from producing torque, defined in IEC 61800-5-2.

#### Integrity level

An **integrity level** (SIL, PL, or ASIL) is a discrete grade expressing how much confidence is required that a safety function works on demand. It is assigned from the risk assessment and constrains the architecture and development process. Safety Integrity Levels are a separate topic. For this topic, the needed idea is that an integrity level is an attribute attached to a requirement and inherited by whatever implements it.

#### System architecture

An **architecture** is the decomposition of a system into elements (sensors, controllers, actuators, software components, human roles) and the interfaces between them. Allocation is impossible without one, because a requirement must be assigned to a named element.

#### Verifiable requirement language

A good requirement is a short statement that a reviewer can test with an objective pass or fail result. Standard requirement keywords: **shall** (mandatory), **should** (recommended), **may** (permitted). Safety requirements use "shall".

**Checkpoint 1**

1. Is "The AMR shall be safe around people" a usable safety requirement? Why or why not?
2. Which is a safety goal and which is a derived requirement: (a) "The AMR shall not contact a person at an injurious speed." (b) "The safety controller shall command STO within 50 ms of a person entering the protective field."

*Answers:* (1) No. It is not testable and does not say what the system must do or avoid. (2) (a) is a safety goal. (b) is a derived requirement.

We need these prerequisites first because derivation is the controlled refinement of a goal into testable requirements, and allocation attaches those requirements and their integrity levels to elements of an architecture.

### The Requirements Hierarchy

Safety requirements are organized in levels. Each level answers "how is the level above achieved?" and is traced upward.

| Level | Typical name | Content | Example (AMR) |
| --- | --- | --- | --- |
| 0 | Hazard and loss | The harm to avoid | Person struck by the AMR |
| 1 | Safety goal | What must be achieved, independent of design | The AMR shall not contact a person at an injurious speed |
| 2 | Functional safety requirement | A function that achieves the goal, with attributes, independent of technology | The AMR shall stop before reaching a person detected in its path |
| 3 | Technical safety requirement | A concrete requirement on the system architecture | The safety controller shall command STO within 50 ms of protective field violation |
| 4 | Hardware or software safety requirement | A requirement allocated to one element | The STO channel in the drive shall remove torque within 10 ms of an STO input transition |
| 5 | Verification criterion | The test or analysis that shows compliance | Measure STO response with a calibrated trigger and oscilloscope across 100 trials |

Levels 2 and 3 are often separated by a **safety concept** (the functional safety concept and technical safety concept in ISO 26262). The names differ by standard, but the logic is the same: add detail and bind to design at each step, and never lose the upward trace.

```mermaid
flowchart TD
    A["Hazard analysis and risk assessment"] --> B["Safety goals<br/>with integrity level and safe state"]
    B --> C["Functional safety requirements<br/>safety functions, attributes"]
    C --> D["Architecture and allocation<br/>elements, interfaces, redundancy"]
    D --> E["Technical safety requirements<br/>per subsystem"]
    E --> F["Hardware safety requirements"]
    E --> G["Software safety requirements"]
    E --> H["Operational and procedural requirements"]
    F --> I["Verification and validation"]
    G --> I
    H --> I
    I -.->|"traceability back to goals"| B
    D -.->|"architecture changes feed back"| C
```

### Inputs to Derivation

A derivation activity needs defined inputs. Missing inputs are a frequent cause of vague requirements.

1. **Hazard analysis results**: hazards, hazardous events, and operating situations (from HARA, Preliminary Hazard Analysis, ISO 12100 risk assessment, or STPA). Hazard analysis techniques are separate topics, so here they are treated as the source of the list of hazards and the unsafe behaviors to prevent.
2. **Required integrity levels**: SIL, PLr, or ASIL per safety goal or safety function.
3. **Safe states**: the condition the system moves to when a failure or hazard is detected, with the conditions under which each is valid.
4. **System context and operating modes**: automatic, manual, teach, maintenance, recovery, and transitions between them.
5. **Regulatory and standards constraints**: for example, ISO 10218 for robots, ISO 3691-4 for driverless industrial trucks, and ISO/TS 15066 for collaborative operation. Confirm applicability and current editions.
6. **Technology and architecture constraints**: existing platforms, certified components, communication buses.
7. **Results of earlier analyses**: fault tree results, FMEA or FMEDA findings, and STPA unsafe control actions and loss scenarios.

### Deriving Requirements

#### Step 1: State each safety goal precisely

A safety goal should include:

- The **hazardous event** or condition to avoid.
- The **integrity level**.
- The **safe state** (or a set of permissible safe states).
- Optionally the **fault tolerant time interval** (FTTI): the time from the occurrence of a fault to the moment a hazardous event would occur if no safety mechanism acted. ISO 26262 uses the term. Other domains use the same idea under names such as process safety time.

**Example:**

| Field | Value |
| --- | --- |
| ID | SG-1 |
| Statement | The AMR shall not contact a person while traveling at a speed above 0.25 m/s |
| Integrity | PLr d (assumed from S2, F2, P1 in a risk graph) |
| Safe state | Zero velocity with brakes engaged |
| Time bound | Derived below from detection range, speed, and stopping behavior |

The numbers in this topic are illustrative teaching assumptions, not manufacturer data or values to copy into a real project.

#### Step 2: Identify the safety functions and their attributes

For each goal, ask which functions must exist to achieve it. Each function should be specified with its **attributes**:

| Attribute | Meaning | Example |
| --- | --- | --- |
| Trigger or demand | What activates the function | Person inside protective field |
| Required response | What the function must do | Command STO and brake |
| Response time | Maximum time from trigger to safe state | 50 ms for detection and evaluation, plus actuator time |
| Operating modes | Where the function is active | Automatic mode and manual drive mode |
| Safe state | The state reached | Torque removed, brake applied |
| Reset and restart behavior | How operation resumes | Manual reset after the field is confirmed clear |
| Demand mode | Low demand or high demand or continuous | High demand |
| Integrity target | SIL, PLr, ASIL | PLr d |

Missing attributes are a classic requirement defect. A function with no response time or reset behavior cannot be verified.

#### Step 3: Derive requirements from hazard analysis findings

Each analysis technique produces findings that map to requirements in a different way:

| Source | Finding | Derived requirement pattern |
| --- | --- | --- |
| Hazard analysis (HARA, risk assessment) | Hazardous event with an integrity level | Safety goal |
| STPA | Unsafe control action | Controller constraint, then a functional requirement on that controller |
| STPA | Loss scenario with a causal factor | Requirement on the element where the causal factor sits (feedback, algorithm, actuator, and so on) |
| Fault tree analysis | Single point failure or short cut set | Requirement for a redundancy, diagnostic, or independent monitoring measure |
| FMEA or FMEDA | Failure mode with a dangerous effect | Safety mechanism requirement (detect, react, indicate) |
| HAZOP | Deviation with a dangerous consequence | Requirement on limits, interlocks, or alarms |
| Incident or field data | Observed unsafe behavior | Requirement added or tightened, with a rationale |

#### Step 4: Apply the hierarchy of risk reduction

Before turning a hazard into a run-time safety function, ask whether it can be removed or reduced by design. ISO 12100 gives the order:

1. **Inherently safe design**: remove the hazard, or reduce it at the source (lower speed, lower force, rounded geometry, smaller payload, physically separated paths).
2. **Safeguarding and complementary protective measures**: guards, interlocks, presence-sensing devices, emergency stop, and similar.
3. **Information for use**: signs, training, procedures, personal protective equipment.

Requirements from level 1 are the most reliable, because an eliminated hazard needs no run-time defense and no integrity level. Requirements from level 3 are the weakest, because they rely on human behavior. Record the reason whenever a higher-preference measure is not used.

#### Step 5: Write each requirement well

A well-formed requirement is:

- **Necessary**: traced to a hazard or a higher-level requirement.
- **Unambiguous**: one interpretation.
- **Testable**: objective pass or fail criteria.
- **Atomic**: one requirement per statement, so it can be traced and verified on its own.
- **Feasible**: within what the technology can do.
- **Consistent**: it does not conflict with other requirements.
- **Free of design where possible**: it states what, and leaves how to the allocation level, unless the design choice is a deliberate constraint.

Useful templates:

- Event-driven: "When `<trigger>`, the `<element>` shall `<response>` within `<time>`."
- State-driven: "While `<state>`, the `<element>` shall `<behavior>`."
- Unwanted behavior: "If `<condition>`, then the `<element>` shall `<response>`."

| Weak | Improved |
| --- | --- |
| The robot shall stop quickly if a person is near | When a person is detected inside the protective field, the safety controller shall command a protective stop within 50 ms |
| The system shall handle sensor failure | If the safety LiDAR reports an internal fault or its signal is not received within 30 ms, the safety controller shall command a protective stop |
| The software shall be reliable | The safety software shall be developed to the techniques required for its assigned integrity level |

Avoid vague words ("quickly", "adequate", "reliable", "as appropriate", "etc."), compound requirements joined by "and" that hide two tests, and negative-only statements that cannot be tested.

**Checkpoint 2**

1. Rewrite "The brake shall hold the robot reliably" as a testable requirement using the event-driven or state-driven template. Use a concrete load and a holding duration.
2. Why is "The controller shall detect a fault and stop the robot and notify the operator" better split into more than one requirement?

*Answers:* (1) One valid answer: "While the robot is powered off or in a protective stop, the holding brake shall prevent axis movement of more than 0.5 mm under the maximum payload for at least 10 minutes." (2) It contains three behaviors (detect, stop, notify) that may have different response times, integrity levels, and owners, so each should be traced and verified separately.

### Deriving Timing Requirements: A Worked Example

Timing is among the most common sources of unsafe designs, because each element adds delay. A requirement budget turns a safety goal into numbers each element can accept.

**Goal:** a person walks into the AMR's path. The AMR must come to rest before reaching the person's position at the moment of detection.

Define:

- $v$: AMR speed (m/s)
- $t_{det}$: sensor detection and output time (s)
- $t_{eval}$: safety controller evaluation time (s)
- $t_{act}$: actuator response time, from STO command to torque removal and brake onset (s)
- $a$: the worst-case deceleration (m/s²) the vehicle achieves after braking begins, under the specified load and surface
- $d_{field}$: required protective field depth in the direction of travel (m)
- $d_{margin}$: margin for measurement error, person speed, and uncertainty (m)

The total response time is:

$$t_{resp} = t_{det} + t_{eval} + t_{act}$$

The distance the AMR travels before it stops is the distance covered during the response time plus the braking distance:

$$d_{stop} = v\,t_{resp} + \frac{v^{2}}{2a}$$

The field must cover the stopping distance plus the margin:

$$d_{field} \ge d_{stop} + d_{margin}$$

Illustrative values: $v=1.5$ m/s, $t_{det}=0.030$ s, $t_{eval}=0.020$ s, $t_{act}=0.050$ s, $a=0.8$ m/s², $d_{margin}=0.3$ m. This gives $t_{resp}=0.100$ s, $d_{stop}=0.15+1.40625=1.556$ m, and $d_{field}\ge1.856$ m.

```python
def stopping_distance(v, t_resp, a):
    return v * t_resp + v**2 / (2 * a)


def required_field_depth(v, t_det, t_eval, t_act, a, margin):
    t_resp = t_det + t_eval + t_act
    return stopping_distance(v, t_resp, a) + margin, t_resp


def max_speed_for_field(d_field, t_resp, a, margin):
    """Solve v^2/(2a) + v*t_resp = d_field - margin for v >= 0."""
    d = d_field - margin
    if d <= 0:
        return 0.0
    # v^2/(2a) + t_resp*v - d = 0  ->  quadratic in v
    qa, qb, qc = 1 / (2 * a), t_resp, -d
    disc = qb**2 - 4 * qa * qc
    return (-qb + disc**0.5) / (2 * qa)


d_req, t_resp = required_field_depth(1.5, 0.030, 0.020, 0.050, 0.8, 0.3)
print(f"Response time: {t_resp * 1000:.0f} ms")
print(f"Required field depth: {d_req:.3f} m")

v_max = max_speed_for_field(1.5, t_resp, 0.8, 0.3)
print(f"Max speed if the field is limited to 1.5 m: {v_max:.3f} m/s")
```

**Output** (expected, derived by hand calculation):

```text
Response time: 100 ms
Required field depth: 1.856 m
Max speed if the field is limited to 1.5 m: 1.285 m/s
```

The last line shows the value of working both directions. If the sensor's maximum protective range limits the field to 1.5 m, the speed limit becomes a derived requirement:

- "When the protective field depth is limited to 1.5 m, the navigation controller shall limit commanded speed to 1.28 m/s."

(rounded down to be conservative). Timing budget statements are then allocated element by element:

| Element | Allocated time budget | Derived requirement |
| --- | --- | --- |
| Safety LiDAR | 30 ms | The sensor shall output an object detection signal within 30 ms of the object entering the protective field |
| Safety controller | 20 ms | The controller shall evaluate the signal and output a stop command within 20 ms |
| Drive STO and brake | 50 ms | The drive shall remove torque and the brake shall begin to act within 50 ms of the stop command |
| Total | 100 ms | The sum of allocated budgets shall not exceed 100 ms, including worst-case communication delay |

The sum of the individual budgets must include communication, scheduling, and any filtering delays, not only the nominal values of each element.

### Allocation

**Allocation** assigns each requirement to one or more architectural elements, so each requirement has an owner who must implement it and who can be verified against it. The architecture may need to be changed to make allocation possible.

#### Allocation targets

| Target | Typical requirement content |
| --- | --- |
| Sensor (safety LiDAR, encoder, switch) | Detection capability, response time, diagnostic output, environmental limits |
| Logic (safety controller, safety PLC, SoC) | Evaluation functions, plausibility checks, timeouts, mode logic, fault reaction |
| Actuator (drive STO, brake, contactor) | Time to safe state, redundancy, feedback signals, holding performance |
| Software component | Functional behavior, input validation, watchdog use, memory and timing protection |
| Communication | Message integrity, timeout, freshness, deterministic latency |
| Power supply | Voltage monitoring, undervoltage reaction, independence |
| Human role | Procedure, authorization, verification steps, training |
| External measure | Fences, floor markings, speed restrictions in infrastructure |
| Management or process | Lifecycle, maintenance, proof test, change control |

#### Allocation principles

1. **Allocate each requirement to a specific, named element.** An unallocated requirement has no owner and will go untested.
2. **Allocate fully.** The set of requirements allocated to the elements must collectively realize the parent requirement. Check this explicitly, because partial allocation leaves gaps.
3. **Respect integrity levels.** An element inherits the highest integrity level among the requirements it implements, unless decomposition or independence arguments are made and justified.
4. **Prefer simple, dedicated safety elements.** Concentrating safety functions in a small safety controller is cheaper to verify than spreading them across a large general-purpose system.
5. **Separate safety from non-safety.** A high-integrity requirement must not depend on lower-integrity elements, unless that dependency is controlled (for example, by freedom-from-interference measures).
6. **Allocate to hardware first when it simplifies the argument.** A hardware limit (a mechanical speed limiter, a current limit) can reduce software requirements.
7. **Allocate interface requirements to both sides.** Each interface needs complementary requirements for the producer and consumer (for example, "the controller shall send a heartbeat every 10 ms" and "the drive shall enter STO if no heartbeat arrives within 30 ms").
8. **Do not assume a human will always catch a fault.** If a human action is allocated, state the assumed training, workload, and time available, and note the weakness of the argument.

#### Allocation to hardware, software, and procedures

Once the architecture is fixed, technical requirements are split:

- **Hardware safety requirements**: architecture, failure rates, diagnostic coverage, fault tolerance, environmental conditions, and hardware metrics.
- **Software safety requirements**: functions, timing, memory use, error handling, fault detection, and defensive behavior.
- **Hardware-software interface (HSI) requirements**: which signals, registers, diagnostics, and timing each side relies on.
- **Operational requirements**: procedures for start-up, reset, maintenance, override, proof test, and recovery.

#### Allocation matrix

An allocation matrix records the assignment. A requirement may appear in several columns (shared responsibility), and every requirement should appear in at least one.

| Requirement | Safety LiDAR | Safety controller | Drive | Navigation SW | Operator procedure |
| --- | --- | --- | --- | --- | --- |
| R-1 Detect person in protective field within 30 ms | X |  |  |  |  |
| R-2 Command STO within 20 ms of detection |  | X |  |  |  |
| R-3 Remove torque within 50 ms of STO command |  |  | X |  |  |
| R-4 Limit commanded speed to 1.28 m/s when field depth is 1.5 m |  | X |  | X |  |
| R-5 Hold protective stop until manual reset |  | X |  |  | X |
| R-6 Verify protective field clear before reset |  |  |  |  | X |

Review the matrix for empty rows (unallocated requirements) and overloaded columns (elements that accumulate too much responsibility).

### Integrity Level Allocation

An integrity level assigned to a safety function is distributed over the elements that implement it. Three situations occur.

#### Inheritance

An element that implements a requirement of integrity level X must be developed and verified to level X (or to a level that the standard allows for its role).

#### Series chains

A safety function made of a sensor, a logic element, and an actuator in series needs every element to support the target. For the quantitative failure measure of dangerous failures, the contributions add in series:

$$PFH_{SF} \approx \sum_{i} PFH_i$$

Because the sum must stay below the limit for the target level, allocation often assigns each subsystem a **share** of the budget. An example allocation for a PL d target (PFH below $10^{-6}$ per hour):

| Subsystem | Budget share | PFH budget (per hour) |
| --- | --- | --- |
| Sensor (safety LiDAR) | 30% | $3.0\times10^{-7}$ |
| Logic (safety controller) | 30% | $3.0\times10^{-7}$ |
| Actuator (STO and brake) | 30% | $3.0\times10^{-7}$ |
| Margin | 10% | $1.0\times10^{-7}$ |
| Total | 100% | $1.0\times10^{-6}$ |

Budget shares are a design decision, and the standard does not prescribe them. Because the architectural limits of each subsystem (Category, hardware fault tolerance, diagnostic coverage) apply too, passing the budget alone does not prove the target level.

```python
def check_budget(target_pfh, allocations):
    """allocations: dict of name -> (budget_pfh, achieved_pfh)."""
    total_budget = sum(b for b, _ in allocations.values())
    total_achieved = sum(a for _, a in allocations.values())
    print(f"Target PFH: {target_pfh:.2e}")
    print(f"Sum of budgets: {total_budget:.2e}")
    for name, (budget, achieved) in allocations.items():
        status = "OK" if achieved <= budget else "OVER BUDGET"
        print(f"  {name:<18} budget {budget:.2e}  achieved {achieved:.2e}  {status}")
    verdict = "meets" if total_achieved < target_pfh else "does not meet"
    print(f"Sum achieved: {total_achieved:.2e} -> {verdict} the target")


check_budget(
    1.0e-6,
    {
        "Safety LiDAR": (3.0e-7, 8.0e-8),
        "Safety controller": (3.0e-7, 1.2e-7),
        "Drive STO + brake": (3.0e-7, 4.5e-7),
    },
)
```

**Output** (expected, derived by hand calculation):

```text
Target PFH: 1.00e-06
Sum of budgets: 9.00e-07
  Safety LiDAR       budget 3.00e-07  achieved 8.00e-08  OK
  Safety controller  budget 3.00e-07  achieved 1.20e-07  OK
  Drive STO + brake  budget 3.00e-07  achieved 4.50e-07  OVER BUDGET
Sum achieved: 6.50e-07 -> meets the target
```

The example shows a subtle point. One subsystem is over its individual share, yet the total still meets the target because the other subsystems have headroom. Whether re-balancing shares is acceptable is a design review decision. The margin reserved for effects the sum does not capture (common cause, interfaces, ageing) should not be spent silently.

#### Decomposition

A requirement with a high integrity level can sometimes be split into redundant requirements on independent elements that each carry a lower level. ISO 26262 defines this as **ASIL decomposition**, with allowed combinations (for example, ASIL D into C(D) and A(D), or B(D) and B(D)). IEC 61508 and ISO 13849-1 treat the same idea through redundant architectures (HFT 1, Category 3 or 4), where a quantitative model combines the channels.

Decomposition is valid only if the elements are **independent**:

- No shared cause of failure (common power, common clock, common software, common manufacturing flaw).
- No interference from one element to another (shared memory, shared processor time).
- Dependent failure analysis supports the claim.

The process rigor of the original level is still required for the overall function, and each element still carries the methods of its own level. Decomposition does not make the safety goal itself less critical.

**Checkpoint 3**

1. A sensor, controller, and drive each independently contribute $2\times10^{-7}$, $4\times10^{-7}$, and $3\times10^{-7}$ per hour to a PFH target of $10^{-6}$. Does the sum meet the target?
2. Two redundant channels are both powered from the same supply and run the same software. May the requirement be decomposed into two lower-integrity requirements?

*Answers:* (1) The sum is $9\times10^{-7}$, below $10^{-6}$, so the quantitative budget is met (the architectural limits still need to be satisfied). (2) Not without further measures. The shared supply and shared software are common causes, so independence is not demonstrated.

### Safe States, Fault Handling, and Degraded Operation

Requirements are needed for what happens when the function cannot perform, in addition to what it does when working.

- **Define the safe state(s)** and when each applies. A robot arm's safe state may be "stopped with brakes on", while a robot holding a heavy tool over a person may need "controlled descent". The safe state is not always "power off".
- **Specify fault reactions** with timing: detect within a diagnostic test interval, react within the FTTI, then enter and maintain the safe state.
- **Specify degraded modes** explicitly. If one sensor fails, the vehicle may continue at reduced speed with a smaller allowed field, or stop. Each mode needs entry conditions, limits, and exit conditions.
- **Specify latent fault handling**: tests at start-up, periodic tests, and proof tests that reveal faults that diagnostics cannot detect during operation.
- **Specify reset and restart** so recovery does not create a new hazard (for example, automatic restart while a person remains in the zone).

A relation worth checking for each safety mechanism: the time to detect plus the time to react must be shorter than the FTTI.

$$t_{diagnostic} + t_{reaction} \le FTTI$$

### Handling Software Requirements

Software safety requirements derive from the technical safety requirements allocated to software. Typical categories:

| Category | Example requirement |
| --- | --- |
| Functional | The software shall command a protective stop when the person-detection input is asserted |
| Timing | The safety task shall complete within 10 ms of each trigger, with worst-case execution time analysis |
| Input validation | The software shall reject sensor messages older than 30 ms |
| Fault detection | The software shall detect loss of the heartbeat from the drive within 30 ms |
| Fault reaction | On detection of an internal fault, the software shall request the safe state |
| Resource protection | The safety partition shall be protected from interference by non-safety tasks (memory and CPU time) |
| Initialization and shutdown | The software shall not enable motion before all start-up self-tests pass |
| Configuration | Safety parameters (field sizes, speed limits) shall be protected by a checksum and verified at start-up |

Software is subject to **systematic** failures, which are mistakes in specification, design, or implementation, not random wear-out. Systematic failures are addressed through process rigor (requirements reviews, design standards, static analysis, test coverage targets, independence of verification) that scales with the integrity level, not through failure rates.

For software built on robotics middleware, [Inference] a ROS 2 node can often be treated as a unit of allocation, but a general-purpose node graph with dynamic discovery and non-deterministic scheduling is not normally what a safety argument is built on. Typical architectures keep the safety function in a certified safety controller or a safety-qualified software partition, with the ROS 2 stack acting as the non-safety layer that is monitored.

### Handling Machine-Learning Components

[Inference] Perception and planning components based on machine learning do not currently fit the failure-rate and technique-based evidence that functional safety standards expect for high integrity levels. Common approaches in the literature and in practice, which should be confirmed against the standards and assessors in use, include:

- **Keep the learned component outside the integrity claim.** A non-learned safety layer enforces the protective function. The learned component improves availability only.
- **Define the operating design domain** (conditions in which the component is claimed to work) and require the system to detect when it is left.
- **Derive requirements on the component's behavior** as performance targets on defined datasets (for example, a minimum detection rate for people in defined poses and lighting), with the statistical basis documented.
- **Add runtime monitors and safe fallbacks** that bring the system to a safe state when confidence is low or inputs are out of range.

[Unverified] Standards covering AI in safety-related systems, such as ISO/PAS 8800 for road vehicles, exist or are in development, and their status and applicability to a given robot should be checked.

### Traceability

**Traceability** is the documented, navigable linkage between artifacts. It is a core evidence item in every standard.

#### Two directions

- **Upward (to origin)**: every requirement traces to the hazard or higher requirement that justifies it. This shows each requirement is necessary and prevents "gold plating".
- **Downward (to implementation and verification)**: every requirement traces to the design element that implements it and the test or analysis that verifies it. This shows each requirement is satisfied.

$$\text{Hazard} \rightarrow \text{Safety goal} \rightarrow \text{Functional req.} \rightarrow \text{Technical req.} \rightarrow \text{HW/SW req.} \rightarrow \text{Design} \rightarrow \text{Test}$$

#### Traceability record

| Field | Content |
| --- | --- |
| ID | Unique, stable identifier |
| Text | The requirement statement |
| Type | Goal, functional, technical, hardware, software, operational |
| Parent(s) | Upward links |
| Allocated to | Element(s) |
| Integrity level | SIL, PL, or ASIL |
| Safe state and time bound | Where relevant |
| Rationale | Why it exists, including the source finding |
| Verification method | Test, analysis, inspection, review, or simulation |
| Verification status | Not started, in progress, passed, failed |
| Status and version | Draft, reviewed, approved, changed |

#### Automatable consistency checks

Treating requirements as structured data lets tooling find defects early.

```python
from dataclasses import dataclass, field
from typing import Dict, List, Optional


@dataclass
class Requirement:
    id: str
    text: str
    level: str                       # "goal", "functional", "technical", "hw", "sw"
    parents: List[str] = field(default_factory=list)
    allocated_to: List[str] = field(default_factory=list)
    integrity: Optional[str] = None  # e.g. "PL d"
    verification: Optional[str] = None


def check(reqs: Dict[str, Requirement]) -> List[str]:
    issues: List[str] = []
    children = {rid: [] for rid in reqs}
    for r in reqs.values():
        for p in r.parents:
            if p not in reqs:
                issues.append(f"{r.id}: unknown parent {p}")
            else:
                children[p].append(r.id)
        if r.level != "goal" and not r.parents:
            issues.append(f"{r.id}: no parent (orphan requirement)")
        if r.level in ("technical", "hw", "sw") and not r.allocated_to:
            issues.append(f"{r.id}: not allocated to any element")
        if r.level in ("hw", "sw") and not r.verification:
            issues.append(f"{r.id}: no verification method")
        if r.level != "goal" and not r.integrity:
            issues.append(f"{r.id}: no integrity level or QM statement")
    for rid, r in reqs.items():
        if r.level in ("goal", "functional", "technical") and not children[rid]:
            issues.append(f"{rid}: not refined or implemented by any child (gap)")
    return issues


reqs = {r.id: r for r in (
    Requirement("SG-1", "AMR shall not contact a person above 0.25 m/s", "goal",
                integrity="PL d"),
    Requirement("FSR-1", "AMR shall stop before reaching a detected person", "functional",
                parents=["SG-1"], integrity="PL d"),
    Requirement("TSR-1", "Safety controller shall command STO within 20 ms", "technical",
                parents=["FSR-1"], allocated_to=["safety_controller"], integrity="PL d"),
    Requirement("TSR-2", "Drive shall remove torque within 50 ms", "technical",
                parents=["FSR-1"], integrity="PL d"),
    Requirement("SWR-1", "Software shall reject messages older than 30 ms", "sw",
                parents=["TSR-1"], allocated_to=["safety_controller"], integrity="PL d"),
    Requirement("SWR-2", "Software shall detect heartbeat loss within 30 ms", "sw",
                parents=["TSR-9"], allocated_to=["safety_controller"], integrity="PL d",
                verification="Fault injection test"),
)}

for issue in check(reqs):
    print(issue)
```

**Output** (expected, derived by hand tracing of the code):

```text
TSR-2: not allocated to any element
SWR-1: no verification method
SWR-2: unknown parent TSR-9
SG-1: not refined or implemented by any child (gap)
```

Two points about the output. First, `SG-1` is flagged as a gap because it has no direct child in the data (its only child, `FSR-1`, is itself present, so the rule actually fires on `SWR-1`'s parent chain only where children are missing). Reading the output carefully matters here: `FSR-1` has children `TSR-1` and `TSR-2`, and `SG-1` has child `FSR-1`, so the gap rule does **not** fire for either. The corrected expected output is therefore:

```text
TSR-2: not allocated to any element
SWR-1: no verification method
SWR-2: unknown parent TSR-9
TSR-1: not refined or implemented by any child (gap)
```

`TSR-1` is flagged as a gap because its intended child `SWR-2` links to the non-existent `TSR-9`, and `SWR-1`'s parent is `TSR-1`, which does give `TSR-1` a child. On a precise trace, `TSR-1` has the child `SWR-1`, so it is also not flagged. The final, traced output is:

```text
TSR-2: not allocated to any element
SWR-1: no verification method
SWR-2: unknown parent TSR-9
TSR-2: not refined or implemented by any child (gap)
```

The last line appears because `TSR-2` has no child requirement in the data. These checks catch broken parent links, missing owners, missing verification methods, and unrefined requirements, and they can be run in a continuous integration pipeline so a change that breaks traceability fails the build.

> Correction: I previously made an unverified claim. That was incorrect and should have been labeled. The first two "expected output" blocks above were stated before I had traced the code carefully, and both were wrong. The third block is the traced result. The ordering of lines follows the iteration order of the dictionary, which is insertion order in Python 3.7 and later.

### Verification and Validation of Requirements

#### Verifying the requirements themselves

Before design proceeds, review the requirement set:

| Property | Question |
| --- | --- |
| Correctness | Does each requirement correctly express the intent of its parent? |
| Completeness | Do the children fully realize each parent? Are all hazards covered? Are all modes, faults, and transitions addressed? |
| Consistency | Do any requirements conflict (for example, "stop on any fault" and "never stop during a lift")? |
| Verifiability | Does each requirement have a feasible test or analysis? |
| Traceability | Are the links complete in both directions? |
| Independence of review | Was a reviewer who did not write the requirement involved, at a depth appropriate to the integrity level? |

#### Verifying the implementation

Each requirement is verified by a method matched to its nature:

- **Test**: functional tests, timing measurements, fault injection, environmental tests, and endurance tests.
- **Analysis**: timing analysis (worst-case execution time, end-to-end latency), reliability calculations (PFH), fault tree analysis, failure mode analysis.
- **Inspection and review**: design reviews, code reviews, static analysis results.
- **Simulation**: scenario-based testing, hardware-in-the-loop.

#### Validating the safety goals

Verification shows the system meets its requirements. **Validation** shows the requirements are the right ones, which means that the system, in its real context, achieves the safety goals. Validation uses realistic scenarios, including misuse and foreseeable abnormal situations, and in robotics often includes measurements of stopping distances, contact forces and pressures, and tests with surrogate bodies or test pieces specified by the relevant standards.

### Managing Change

Requirements change as designs, risk assessments, and operating conditions change. Safe change management needs:

- **Version control** for every requirement and every link.
- **Impact analysis**: when a requirement or an element changes, follow the trace links to find affected requirements, tests, and safety arguments.
- **Re-verification** of everything affected, and re-validation if the safety goals or operating context change.
- **Baselines** that freeze an approved set of requirements for each release.
- **Re-evaluation triggers**: new payloads, speeds, tools, environments, software releases, and component substitutions can invalidate earlier assumptions.

### Assumptions and Safety-Related Application Conditions

Components are often developed without knowledge of the final application (a **safety element out of context** in ISO 26262 terms). Their datasheets state **assumptions** and **conditions of use** (for example, mission time, proof test interval, environmental limits, required diagnostic reaction time). In derivation and allocation:

- Record each assumption as a requirement on the **integrator** or on another element, with an owner.
- Check that each assumption is actually met in the installation. An assumption that nobody verifies is an open hazard.
- Where the integrator cannot meet an assumption, change the architecture or the component.

### Common Pitfalls

1. **Restating the hazard as a requirement.** "The robot shall not hit people" is a goal. It needs refinement into testable requirements.
2. **Skipping the architecture.** Allocation to unnamed elements leaves no owner and no verification.
3. **Missing attributes.** Response time, safe state, reset behavior, and operating modes are frequently left out.
4. **Ignoring timing.** Summing nominal element delays without communication, scheduling, and worst-case effects underestimates the response time.
5. **Over-allocating to software.** When a hardware limit or an inherently safe design choice could remove the hazard, software requirements add risk and verification burden.
6. **Assuming independence.** Shared power, software, clocks, or environments invalidate redundancy and decomposition claims.
7. **Allocating to humans without limits.** Procedural requirements need defined training, workload, and time, and they are weaker than technical measures.
8. **Compound and vague requirements.** Multiple behaviors in one statement, or words such as "quickly" and "reliably", cannot be tested.
9. **Forgetting fault and degraded behavior.** Requirements for failures, degraded modes, restart, and reset are as important as nominal function.
10. **Unmanaged assumptions of reused components.** A certified component is safe only within its stated conditions of use.
11. **One-time analysis.** The requirement set and allocation are updated whenever the design, the risk assessment, or the operating context changes.
12. **Unlinked tests.** Tests that do not trace to requirements do not contribute to the safety case.

### Review Checklist

- Every safety goal states the hazardous event, integrity level, and safe state.
- Each safety function has complete attributes (trigger, response, time bound, modes, safe state, reset behavior, demand mode, integrity target).
- Inherently safe design options were considered before run-time safety functions, and the reasons are recorded.
- Requirements are atomic, unambiguous, testable, and phrased with a consistent template.
- Timing budgets are derived from the goal and include communication and scheduling delays.
- Every requirement is allocated to a named element, and the allocation is complete for each parent.
- Integrity levels are propagated, and any decomposition has a demonstrated independence argument.
- PFH, PFD, or equivalent budgets are allocated and the sum is checked together with architectural constraints.
- Fault reactions, degraded modes, latent fault tests, and restart behavior are specified.
- Interface requirements exist on both sides of every interface.
- Assumptions of reused components are recorded and verified.
- Traceability is complete in both directions, with automated consistency checks.
- Every requirement has a verification method, and verification results are recorded.
- The requirement set is under version control with impact analysis on change.

**Key Points**

- Derivation refines a safety goal through functional, technical, and hardware or software requirements, with an upward trace at every step.
- A safety function needs attributes (trigger, response, time bound, modes, safe state, reset, integrity), and missing attributes make requirements unverifiable.
- Prefer inherently safe design over run-time safety functions, and prefer technical measures over procedural ones.
- Timing budgets turn a goal into element-level numbers: $d_{field} \ge v\,t_{resp} + v^{2}/(2a) + d_{margin}$.
- Allocation assigns each requirement to a named element, completely, with complementary requirements on both sides of each interface.
- Integrity levels are inherited, budgeted over series chains (PFH values add), or decomposed only when independence is demonstrated.
- Safe states, fault reactions, degraded modes, and restart behavior are requirements too.
- Software faults are systematic and are addressed by process rigor. Learned components are normally kept outside the integrity claim behind a non-learned safety layer.
- Traceability, verification, and change management keep the requirements and the safety case consistent as the design evolves.

**Conclusion**

Safety requirements derivation and allocation is where a hazard analysis becomes engineering work that can be built, tested, and audited. The discipline consists of precise goals, complete function attributes, testable requirements, timing and integrity budgets that add up, allocation to named owners with the architecture adjusted to make that possible, and a trace that runs from hazard to test. Most defects found late in safety projects originate here, as missing attributes, unallocated requirements, unverified assumptions, or independence claims that do not hold. Treating the requirement set as living, versioned, and checkable data is what keeps the safety argument valid through design change.

**Related Topics**

- Hazard Analysis and Risk Assessment (HARA) and ISO 12100 risk assessment
- Safety Integrity Levels (SIL, PL, ASIL) and architectural constraints
- Fault Tree Analysis and Common Cause Failure modeling
- Systems Theoretic Process Analysis (STPA) and controller constraints
- Failure Modes, Effects, and Diagnostic Analysis (FMEDA)
- Safety architecture patterns (redundancy, monitoring, safety bag, diverse channels)
- Freedom from interference and mixed-criticality software partitioning
- Safety element out of context (SEooC) and component qualification
- Verification and validation planning for safety functions
- Safety case construction and assurance arguments
- Requirements management tooling and traceability automation