## Quality Attribute Scenarios


### Overview

A quality attribute scenario (QAS) is a short, structured, testable description of how a system should respond to a specific stimulus under specific conditions. Scenarios turn vague statements such as "the system shall be fast", "safe", or "easy to change" into concrete requirements that can be discussed, prioritized, designed for, evaluated against an architecture, and later verified through test or analysis.

The technique was popularized by the Software Engineering Institute (SEI) and is used in quality attribute workshops (QAW), the Architecture Tradeoff Analysis Method (ATAM), and attribute-driven design (ADD). It suits robotics and automation particularly well because the attributes that dominate these systems (timing, safety, availability, modifiability, portability, observability) are all conditional on the operating mode, the environment, and the fault situation. A claim such as "the robot stops quickly" has no meaning until the speed, load, sensor state, and measurement point are stated.

**Key Points**

- A scenario has **six parts**: source of stimulus, stimulus, artifact, environment, response, and response measure.
- The **response measure** is what makes a scenario testable. Without it, a scenario is only a story.
- Scenarios serve **three related purposes**: eliciting requirements, guiding design (as architecturally significant requirements), and evaluating an architecture.
- Scenarios come in **general** (attribute-wide, reusable templates) and **concrete** (system-specific) forms.
- Each scenario should target **one attribute concern** and one measurable outcome. Compound scenarios hide conflicts.
- Scenarios must be **prioritized** by business or mission importance and technical difficulty, since not all can be satisfied equally.
- Numerical values in examples are illustrative and must be derived from hazard analysis, physics, standards, stakeholder needs, and measurement.

### Why Scenarios Instead of Adjectives

| Vague Statement | Problem | Scenario-Based Restatement |
| --- | --- | --- |
| "The controller must be real-time." | No deadline, load, or statistic | A joint encoder sample arrives during normal operation with all axes active; the controller outputs a torque command within 250 µs at the 99.99th percentile |
| "The system must be safe near people." | No hazard, mode, or evidence | A person enters the protective zone while the robot moves at operating speed; the robot reaches a protective stop within the distance derived from the safeguarding calculation, even under injected planner faults |
| "The software must be portable." | No target, effort, or verification | A discontinued compute board is replaced by a different CPU architecture; at least 95% of source is unchanged and the port is validated in under 8 person-weeks |
| "The system must be reliable." | No duration, conditions, or measure | Over the specified maintenance interval and duty cycle, the drive assembly meets its positioning specification with a stated survival probability |

Scenarios also expose disagreement early. If two stakeholders write different response measures for the same stimulus, the conflict is visible before design decisions harden.

### The Six-Part Structure

| Part | Meaning | Guidance |
| --- | --- | --- |
| **Source of stimulus** | The entity that generates the stimulus (a person, another system, a sensor, a fault, the environment) | Be specific: "field technician" rather than "user" |
| **Stimulus** | The event or condition that arrives at the system | One event; state it as something that happens, not a desired outcome |
| **Artifact** | The part of the system that is stimulated (a component, subsystem, data store, or the whole system) | Scope it to something an architect can point at |
| **Environment** | The conditions and mode in which the stimulus occurs (normal, degraded, overloaded, startup, maintenance, development time, deployment time) | Include the operating mode, load, and relevant physical conditions |
| **Response** | The activity the system undertakes as a result of the stimulus | Describe observable behavior, not internal design |
| **Response measure** | The criterion by which the response is judged | Quantitative where possible, with the statistic, threshold, and measurement point |

```mermaid
flowchart LR
    SRC[Source of Stimulus] --> STM[Stimulus]
    STM --> ART[Artifact]
    ENV[Environment] -.conditions.-> ART
    ART --> RSP[Response]
    RSP --> MSR[Response Measure]
```

#### Writing a Good Response Measure

A response measure should specify:

1. **The metric** (latency, recovery time, effort, probability, coverage).
2. **The statistic** (mean, percentile, maximum, proportion of trials).
3. **The threshold** (the value that must be met).
4. **The measurement point** (where the clock starts and stops, or where the quantity is observed).
5. **The conditions and observation window** (load, duration, number of trials).
6. **The evidence method** (test, measurement, analysis, inspection, demonstration).

**Weak:** "The stop shall be fast."

**Improved:** "Protective stop is reached within 125 ms, measured from protective field violation at the scanner output to zero commanded velocity at the drive, for 100% of at least 1,000 injected trials at maximum payload and speed." (illustrative)

For "maximum" claims, an observed maximum in a test is evidence, not a proven worst case. Hard real-time and safety scenarios should also name an analysis method such as worst-case execution time or timing analysis.

### General Versus Concrete Scenarios

| Type | Description | Use |
| --- | --- | --- |
| **General scenario** | A template for an attribute with the possible values of each part listed, independent of any system | Elicitation checklists and consistent vocabulary |
| **Concrete scenario** | A scenario instantiated for a specific system with specific values | Requirements, design drivers, and evaluation |

**Example: general scenario for availability (values are typical options, not a complete list)**

| Part | Possible Values |
| --- | --- |
| Source | Internal to the system, external to the system (people, hardware, software, physical infrastructure, environment) |
| Stimulus | Fault: omission, crash, incorrect timing, incorrect response |
| Artifact | Processor, communication channel, storage, process, sensor, actuator, service |
| Environment | Normal operation, startup, shutdown, repair mode, degraded operation, overloaded |
| Response | Prevent the fault from becoming a failure; detect, log, notify; recover; disable the source; continue in degraded mode |
| Response measure | Time or time interval the system must be available, availability percentage, detection time, repair time, degraded-mode duration |

A concrete instance of this template appears in the availability examples below. General scenarios are most useful as prompts during workshops so that no attribute concern is forgotten.

### Scenarios by Quality Attribute

The examples below are illustrative. Real values come from the project.

#### Performance and Latency

**Example**

- **Source:** joint encoder
- **Stimulus:** new position sample arrives
- **Artifact:** real-time servo control loop
- **Environment:** normal operation, all axes active, perception at maximum load
- **Response:** torque command computed and written to the drive
- **Response measure:** latency at most 250 µs and jitter at most 20 µs, with zero deadline misses over a 24-hour soak test

#### Safety

**Example**

- **Source:** person
- **Stimulus:** enters the protective zone
- **Artifact:** safety controller and drive stop function
- **Environment:** robot moving at operating speed, planner in an arbitrary state
- **Response:** robot decelerates and reaches a protective stop
- **Response measure:** stop within the distance and time derived from the applicable safeguarding calculation, verified with injected planner faults and measured across the full detection-to-halt chain

#### Availability

**Example**

- **Source:** internal fault
- **Stimulus:** primary localization module stops publishing pose
- **Artifact:** navigation stack
- **Environment:** normal operation, robot in transit
- **Response:** heartbeat monitor detects the loss, standby localization takes over, robot continues at reduced speed
- **Response measure:** detection within 200 ms, takeover within 1 s, no mission abort

#### Reliability

**Example**

- **Source:** environment (vibration and temperature cycling)
- **Stimulus:** continuous operation over the maintenance interval
- **Artifact:** joint drive and encoder assembly
- **Environment:** specified duty cycle and environmental profile
- **Response:** continues to meet the positioning specification
- **Response measure:** survival probability of at least a stated value over the interval, supported by accelerated life testing and field data

#### Modifiability

**Example**

- **Source:** product manager
- **Stimulus:** a new camera model replaces a discontinued one
- **Artifact:** camera driver layer and perception subsystem
- **Environment:** development time, existing release baseline
- **Response:** a new driver is implemented behind the existing interface; perception and planning code are unchanged
- **Response measure:** at most 2 person-weeks of effort, one module modified, all non-driver regression tests pass unchanged

#### Portability

**Example**

- **Source:** procurement
- **Stimulus:** embedded computer discontinued; replacement uses a different CPU architecture
- **Artifact:** application software stack
- **Environment:** development and deployment
- **Response:** software is rebuilt and validated on the new platform with platform-specific code confined to one layer
- **Response measure:** at least 95% of code unchanged, port completed in under 8 person-weeks, timing re-verified on target

#### Testability

**Example**

- **Source:** test engineer
- **Stimulus:** needs to verify behavior on camera dropout
- **Artifact:** perception pipeline and fault handling
- **Environment:** simulation or integration rig
- **Response:** a harness suppresses frames on demand and records the degradation behavior
- **Response measure:** dropout detected within 200 ms and expected degraded mode entered in 100% of injected trials

#### Observability and Maintainability

**Example**

- **Source:** field support engineer
- **Stimulus:** a robot performed an unexpected emergency stop at a customer site
- **Artifact:** navigation, safety, and logging subsystems
- **Environment:** deployed operation, remote access only
- **Response:** engineer retrieves synchronized logs and state leading up to the event and identifies the trigger
- **Response measure:** root cause category identified within 1 hour without a site visit for at least 90% of incidents

#### Security

**Example**

- **Source:** unauthorized network actor
- **Stimulus:** attempts to send motion commands to the robot's control interface
- **Artifact:** command interface and network gateway
- **Environment:** production network, robot in automatic mode
- **Response:** connection is rejected, the attempt is logged, and an alert is raised; robot behavior is unaffected
- **Response measure:** 100% of unauthenticated commands rejected in penetration testing; alert raised within 10 s

#### Interoperability

**Example**

- **Source:** fleet management system from another vendor
- **Stimulus:** sends a transport order
- **Artifact:** robot order interface
- **Environment:** normal operation
- **Response:** robot accepts, validates, and executes the order using the standard interface
- **Response measure:** conformance test suite passes with no vendor-specific adaptation of robot software

#### Usability and Operability

**Example**

- **Source:** trained operator
- **Stimulus:** needs to recover the robot from a protective stop
- **Artifact:** operator interface and mode logic
- **Environment:** production line, normal lighting and noise
- **Response:** interface shows the cause and the required reset steps; robot resumes only after conditions are verified
- **Response measure:** at least 90% of operators complete recovery unaided in under 2 minutes in usability trials

#### Energy and Resource Efficiency

**Example**

- **Source:** mission scheduler
- **Stimulus:** a full-shift mission assignment
- **Artifact:** power management and motion planning
- **Environment:** typical payload profile, nominal temperature
- **Response:** robot completes the assigned mission set without a mid-shift recharge
- **Response measure:** battery state of charge at shift end at least 15% under the reference duty cycle

### Business-Goal Scenarios and Utility Trees

Some drivers do not come from a technical stimulus but from a business or mission goal (for example, "ship a product variant within 12 months" or "reduce field service visits"). Business goals are commonly translated into quality attribute scenarios so that they can be designed for and evaluated.

A **utility tree** organizes attributes into a hierarchy, from utility at the root, through quality attributes, through attribute concerns, down to concrete scenarios at the leaves. Each leaf is rated on two dimensions, commonly with High, Medium, or Low.

```mermaid
flowchart TD
    U[Utility] --> S[Safety]
    U --> P[Performance]
    U --> M[Modifiability]
    U --> A[Availability]
    U --> O[Observability]
    S --> S1[Protective stop]
    S1 --> S1a["Stop within 125 ms on field violation (H, H)"]
    P --> P1[Control timing]
    P1 --> P1a["Servo loop latency 250 us, jitter 20 us (H, H)"]
    M --> M1[Hardware change]
    M1 --> M1a["Swap camera in 2 person-weeks (M, M)"]
    A --> A1[Sensor loss]
    A1 --> A1a["Continue at reduced speed on localization loss (H, M)"]
    O --> O1[Field diagnosis]
    O1 --> O1a["Root cause in 1 hour from recorded data (M, H)"]
```

The ratings are pairs of (importance, difficulty). Scenarios rated high on both are the strongest candidates for architecturally significant requirements and should drive the earliest design decisions. One simple prioritization heuristic is

$$\text{Priority} = I \times D$$

where $I$ is the importance rating and $D$ is the difficulty or risk rating on agreed ordinal scales. [Inference] This is a discussion-ordering aid, not a rigorous quantity, because ordinal ratings do not support true multiplication.

### Types of Scenarios in Architecture Evaluation

In ATAM and related reviews, scenarios play different roles:

| Type | Purpose | Example |
| --- | --- | --- |
| **Use-case scenario** | Describes typical use of the system | Robot completes a normal pick-and-place cycle |
| **Growth scenario** | Anticipates expected change | Add a second camera; support a new gripper |
| **Exploratory scenario** | Stress tests the architecture with extreme or unlikely changes | Double the fleet size; move to a different robot arm vendor |
| **Fault scenario** | Explores failure and recovery | Network partition between robot and fleet server |
| **Threat scenario** | Explores misuse or attack | Compromised update server sends a malicious package |

Growth and exploratory scenarios evaluate modifiability and scalability; fault and threat scenarios evaluate dependability and security. A balanced set includes several of each type.

### Eliciting Scenarios

| Technique | Description |
| --- | --- |
| **Quality attribute workshop (QAW)** | Structured stakeholder session that produces prioritized scenarios |
| **Stakeholder interviews** | One-to-one discussion of concerns and failure history |
| **Hazard analysis (PHA, HAZOP, FMEA, STPA)** | Systematically derives safety and dependability scenarios |
| **Incident and support history review** | Turns real failures and service costs into scenarios |
| **Operational concept walk-throughs** | Steps through missions and maintenance procedures to expose stimuli |
| **Roadmap and lifecycle review** | Identifies expected changes (component obsolescence, regulation, product variants) |
| **Threat modeling** | Produces security scenarios |
| **General-scenario checklists** | Prompts coverage of each attribute concern |
| **Brainstorming and voting** | Generates and ranks candidates within a group |

A practical workshop flow:

```mermaid
flowchart TD
    A[Present business goals and constraints] --> B[Brainstorm candidate scenarios by attribute]
    B --> C[Consolidate and remove duplicates]
    C --> D[Refine each into six-part form]
    D --> E[Vote on importance]
    E --> F[Rate technical difficulty and risk]
    F --> G[Select architecturally significant scenarios]
    G --> H[Record in scenario register with owners]
```

### From Scenarios to Design

Scenarios drive architecture through **tactics**, design decisions that influence a quality attribute response. The scenario's stimulus-response structure tells the architect which stage of the response to influence.

| Attribute | Example Tactic Categories |
| --- | --- |
| Performance | Control resource demand, manage resources, arbitrate resources |
| Availability | Detect faults, recover from faults, prevent faults |
| Safety | Detect, avoid or contain hazards; enter safe states; isolate safety functions |
| Modifiability | Increase cohesion, reduce coupling, defer binding |
| Testability | Control and observe state, limit complexity |
| Security | Detect, resist, react to, and recover from attacks |
| Portability | Abstract platforms, isolate platform-specific code |

**Example: scenario-to-decision trace**

```markdown
QAS-07  Safety: person enters protective zone -> protective stop
        within 125 ms (100% of 1,000 injected trials)

Decisions:
- D-12  Safety scanner wired to a safety-rated controller, not the main computer
- D-13  Safety controller commands safe torque off directly at the drive
- D-14  Timing budget: detect 30 ms + process 10 ms + command 5 ms
        + electromechanical stop 80 ms = 125 ms (illustrative)
- D-15  Planner treated as untrusted with respect to the stop function

Verification:
- V-21  End-to-end timing measurement across the detection-to-halt chain
- V-22  Fault injection on the main computer during stop-path exercise

Risks and assumptions:
- Assumes braking performance remains within specification over wear life
```

A timing budget check for such a scenario takes the form

$$T_{stop} = T_{detect} + T_{process} + T_{command} + T_{actuate} \le T_{req}$$

with each term allocated within the required limit $T_{req}$.

### Scenario Register and Traceability

A scenario register keeps scenarios manageable and connects them to the rest of the architecture description.

| ID | Attribute | Summary | Importance | Difficulty | Source | Design Decisions | Verification | Status |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| QAS-01 | Performance | Servo latency 250 µs, jitter 20 µs | H | H | Control design | D-03, D-04 | Timing analysis, soak test | Verified |
| QAS-07 | Safety | Protective stop within 125 ms | H | H | Hazard analysis | D-12 to D-15 | V-21, V-22 | In progress |
| QAS-12 | Modifiability | Swap camera in 2 person-weeks | M | M | Product roadmap | D-20 | Driver swap prototype | Planned |
| QAS-15 | Observability | Remote root cause within 1 hour | M | H | Support history | D-31 | Incident drill | Planned |

Each scenario should be traceable upward to a stakeholder concern or system requirement and downward to decisions, components, tests, and monitoring. Scenarios should be revisited at milestones and after significant incidents because assumptions and priorities change.

### Verifying Scenarios

The response measure dictates the verification method.

| Response Measure Type | Typical Verification |
| --- | --- |
| Latency and jitter | Instrumented measurement on target hardware; schedulability and timing analysis |
| Availability and recovery time | Fault injection, failover drills, long-duration tests |
| Reliability | Accelerated life testing, field data analysis, reliability modeling |
| Safety response | Fault injection, hardware-in-the-loop testing, stopping distance measurement, independent assessment |
| Modifiability, portability | Prototype change or port, change-impact analysis, effort tracking |
| Testability and observability | Incident drills, coverage of diagnostic data, fault-injection experiments |
| Security | Penetration testing, threat model review, configuration audit |
| Usability | Trials with representative users |

For scenarios expressed as a proportion of successful trials, the number of trials matters. With zero failures in $n$ independent trials, an approximate upper bound on the per-trial failure probability at confidence $1-\alpha$ is

$$p_{upper} \approx \frac{-\ln \alpha}{n}$$

so demonstrating "100% of trials" for a rare-event requirement cannot prove a very low failure probability without a very large number of trials, and analysis and architectural mitigation must complement testing. Verification results depend on the fidelity of the test environment and should be repeated after changes to software, hardware, or configuration.

### Worked Example: Refining a Vague Requirement

**Example**

**Starting requirement (vague):** "The mobile robot must handle sensor failures gracefully."

**Step 1: Identify the concern and stakeholders.** Operators want to avoid unnecessary stops; safety engineers want safe behavior; maintenance wants clear fault information.

**Step 2: Split into single-concern scenarios.**

Scenario A (availability):

- Source: internal fault
- Stimulus: front camera stops delivering frames
- Artifact: perception and navigation
- Environment: normal operation, robot in transit, LiDAR functional
- Response: fault detected, perception falls back to LiDAR-only obstacle detection, speed limit reduced, event logged and reported to the fleet manager
- Response measure: detection within 200 ms; reduced speed applied within 500 ms; robot completes its current transit to the nearest service point

Scenario B (safety):

- Source: internal fault
- Stimulus: front camera and LiDAR both stop delivering data
- Artifact: navigation and safety controller
- Environment: robot moving in a shared aisle
- Response: robot decelerates to a stop, applies the safe state, and signals a fault
- Response measure: safe state reached within the braking distance for the current speed, in 100% of injected dual-sensor-loss trials

Scenario C (observability):

- Source: field support engineer
- Stimulus: receives a sensor-fault alert
- Artifact: logging and diagnostics
- Environment: remote access
- Response: engineer retrieves the fault event, sensor health history, and a recording of the preceding interval
- Response measure: fault identified as camera hardware, cable, or driver issue within 30 minutes

**Step 3: Prioritize.** Scenario B is rated high importance and high difficulty because it constrains the safety architecture; Scenario A is high importance and medium difficulty; Scenario C is medium importance and medium difficulty.

**Step 4: Feed the architecture.** The scenarios motivate redundant, diverse sensing, an independent safety controller, per-sensor health monitors with heartbeats, a degradation mode with a speed policy, and an event-triggered recorder. Conflicts (for example, availability versus safety when only one sensor remains) are recorded in architectural decision records.

### Scenario Quality Checklist

| Check | Question |
| --- | --- |
| **Testable** | Can a specific test, measurement, or analysis show pass or fail? |
| **Single concern** | Does it address one attribute and one measurable outcome? |
| **Unambiguous** | Would two engineers interpret the parts identically? |
| **Complete** | Are all six parts present, especially environment and response measure? |
| **Realistic** | Is the stimulus plausible and the threshold justified by physics, hazards, or stakeholder need? |
| **Traceable** | Does it link to a stakeholder concern or business goal? |
| **Feasible** | Is it achievable within known constraints? Has a prototype or analysis checked this? |
| **Non-prescriptive** | Does it state behavior rather than dictate the implementation? |
| **Prioritized** | Has it been rated for importance and difficulty? |
| **Consistent** | Does it avoid contradicting other scenarios? |

### Common Pitfalls

- Omitting the response measure, so the scenario cannot be tested.
- Writing thresholds with no justification, or adopting round numbers that lack a basis in physics, hazards, or need.
- Combining several attributes or stimuli in one scenario, hiding tradeoffs.
- Leaving the environment vague ("normal conditions") when the mode and load are what determine feasibility.
- Stating a response as a design ("use a message queue") instead of behavior.
- Treating the maximum observed in a test as a proven worst case for a hard real-time or safety scenario.
- Producing hundreds of scenarios without prioritization, so the critical ones are lost.
- Using only use-case scenarios and neglecting growth, fault, and threat scenarios.
- Writing scenarios once and never revisiting them as assumptions, standards, and stakeholders change.
- Failing to trace scenarios to decisions and verification, so coverage is unknown.
- Ignoring conflicts among scenarios instead of recording and resolving the tradeoff.
- Specifying requirements that cannot be demonstrated statistically (for example, requiring zero failures without a feasible test or analysis plan).
- Copying general-scenario values into concrete scenarios without adapting them.

### Conclusion

Quality attribute scenarios convert qualitative wishes into structured, testable statements built from six parts: source, stimulus, artifact, environment, response, and response measure. They capture the conditional nature of robotic and automation quality attributes, since timing, safety, availability, and change cost all depend on mode, load, and fault state. Scenarios are elicited through workshops, hazard analysis, incident history, and roadmaps; organized in utility trees and registers; prioritized by importance and difficulty; used to justify tactics and architectural decisions; and verified through measurement, analysis, fault injection, prototypes, and drills. Credible scenarios have justified thresholds, a single concern, and a defined evidence method, and they are maintained over the system lifecycle with traceability from stakeholder concern to decision to verification.

**Related Topics**

- Architecturally significant requirements and architectural drivers
- Utility trees and prioritization techniques
- Quality attribute workshops (QAW)
- Architecture Tradeoff Analysis Method (ATAM)
- Attribute-driven design (ADD) and architectural tactics
- General scenarios for each quality attribute
- Hazard analysis methods as sources of safety scenarios
- Threat modeling and security scenarios
- Fault injection and incident drills for scenario verification
- Architectural decision records and traceability