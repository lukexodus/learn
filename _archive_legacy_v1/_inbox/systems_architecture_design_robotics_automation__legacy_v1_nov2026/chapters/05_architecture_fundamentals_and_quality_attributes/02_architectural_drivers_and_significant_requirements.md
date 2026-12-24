## Architectural Drivers and Significant Requirements


### Overview

Architectural drivers are the inputs that most strongly shape the structure of a system. They include functional requirements, quality attribute requirements, constraints, business goals, and environmental conditions. Among all requirements, only a small subset has a disproportionate effect on architectural structure. These are called **Architecturally Significant Requirements (ASRs)**. An ASR is a requirement that, if changed or unmet, would force substantial structural rework or would threaten a key quality attribute.

In robotics and automation, drivers are especially demanding because systems combine hard real-time control, physical safety, sensor uncertainty, learned components, harsh environments, and long operational lifetimes. Identifying and prioritizing the right drivers early is therefore one of the most important architectural activities.

**Key Points**

- Most requirements can be satisfied by many different structures; ASRs are the ones that narrow the choices.
- ASRs are usually quality attribute requirements or constraints, though some functional requirements qualify.
- ASRs should be expressed in a testable, scenario-based form so that architectural candidates can be evaluated against them.
- Drivers often conflict, and the architect's job is to make the tradeoffs explicit and defensible.
- Drivers change over time, so ASRs must be revisited as the system and its context evolve.

### Categories of Architectural Drivers

| Category | Description | Robotics/Automation Example |
| --- | --- | --- |
| Functional requirements | What the system must do | Pick and place items from a moving conveyor |
| Quality attribute requirements | How well, and under what conditions | Control loop at 1 kHz with jitter under 50 µs |
| Technical constraints | Fixed technology decisions | Must run on a certified safety PLC |
| Business constraints | Cost, schedule, staffing, strategy | Unit hardware cost under a target; product ships in 12 months |
| Regulatory and standards constraints | Legal and certification obligations | Conformance to ISO 10218 or IEC 61508 evidence needs |
| Environmental conditions | Operating context | Dust, vibration, temperature range, human presence |
| Stakeholder concerns | Priorities of affected parties | Operators want minimal nuisance stops |

Applicability of specific standards depends on product type and jurisdiction and should be confirmed for each project.

### What Makes a Requirement Architecturally Significant

A requirement is likely to be an ASR if it satisfies one or more of the following tests:

1. **Structural impact:** satisfying it requires decomposition, allocation, or interface decisions that affect many components.
2. **Cost of change:** altering it late would be expensive.
3. **Quality attribute stress:** it sets an extreme or unusual value for a quality attribute (very low latency, very high availability, strict safety integrity).
4. **Novelty or risk:** it involves unfamiliar technology or has no proven solution in the team's experience.
5. **Cross-cutting scope:** it affects several subsystems or disciplines at once.
6. **Business criticality:** it is tied to a key business or mission goal.

Requirements that are easy to satisfy with any reasonable design are typically not ASRs, even if they are important to users.

**Example: Functional versus Significant**

- "The robot shall display battery level on the operator panel." This is functional and rarely architecturally significant.
- "The robot shall stop within 300 ms of a protective-field violation, independent of the state of the main software." This is an ASR, because it forces an independent safety path, a dedicated controller, and a timing budget.

### Quality Attribute Scenarios

Quality attribute requirements are most useful when written as **scenarios** with six parts:

| Part | Meaning |
| --- | --- |
| Source of stimulus | Who or what generates the event |
| Stimulus | The event or condition |
| Artifact | The part of the system affected |
| Environment | The operating conditions when it occurs |
| Response | What the system does |
| Response measure | The testable criterion |

**Example**

**Latency scenario (robot arm control):**

- Source: joint encoder
- Stimulus: new position sample arrives
- Artifact: real-time control loop
- Environment: normal operation, all axes active
- Response: controller computes and outputs new torque command
- Response measure: end-to-end latency at most 1 ms at the 99.99th percentile

**Safety scenario (collaborative robot):**

- Source: a human entering the collaborative workspace
- Stimulus: intrusion detected by the safety scanner
- Artifact: motion control and safety monitor
- Environment: robot moving at operational speed
- Response: motion is reduced to a safe speed or stopped
- Response measure: stop within a distance and time derived from the hazard analysis

Scenarios convert vague statements such as "the system shall be fast" into criteria that can be checked against a candidate architecture.

### Utility Trees and Prioritization

A **utility tree** organizes quality attributes into a hierarchy and ranks scenarios by two dimensions: business or mission importance, and technical difficulty or risk. It is used in the Architecture Tradeoff Analysis Method (ATAM) and related techniques.

```mermaid
flowchart TD
    U[Utility] --> S[Safety]
    U --> P[Performance]
    U --> M[Modifiability]
    U --> A[Availability]
    S --> S1["Stop within 300 ms on protective-field violation (High, High)"]
    S --> S2["Safe state on controller fault (High, Medium)"]
    P --> P1["1 kHz control loop, jitter under 50 us (High, High)"]
    P --> P2["Perception at 15 Hz with 50 ms p99 latency (Medium, High)"]
    M --> M1["Swap camera model in under 2 person-weeks (Medium, Medium)"]
    A --> A1["Recover from sensor dropout without halting (Medium, Medium)"]
```

Scenarios rated high on both importance and difficulty are the strongest ASR candidates and should drive the earliest architectural decisions. The ratings shown are illustrative.

Priority can be summarized with a simple scoring approach:

$$\text{Priority} = I \times D$$

where $I$ is the importance rating and $D$ is the difficulty or risk rating, each on an agreed ordinal scale. [Inference] This is a heuristic for ordering discussion, not a rigorous quantitative measure, since ordinal ratings do not support true multiplication in a strict sense.

### Eliciting Architectural Drivers

Drivers emerge from several sources and techniques:

- **Stakeholder workshops:** capture concerns from operators, safety engineers, maintenance teams, integrators, and product owners.
- **Quality attribute workshops (QAW):** structured sessions to produce prioritized scenarios.
- **Hazard analysis:** methods such as HAZOP, FMEA, and STPA reveal safety-driven ASRs.
- **Operational concept analysis:** study of how the system is used, deployed, and maintained.
- **Constraint discovery:** review of legacy systems, mandated hardware, standards, and organizational policies.
- **Prototyping and spikes:** early experiments that expose hidden performance or integration problems.
- **Business goal analysis:** linking mission or market goals to technical requirements, for example through business drivers such as time to market or product-line reuse.

### Constraints as Drivers

Constraints are decisions already made that the architect cannot change. They frequently dominate design more than functional needs.

| Constraint Type | Example | Architectural Effect |
| --- | --- | --- |
| Hardware | Fixed embedded SoC with limited memory | Limits model size and process count |
| Operating platform | Required real-time OS | Dictates threading and scheduling model |
| Communication | Existing fieldbus or CAN network | Determines message rates and topology |
| Legacy integration | Must interoperate with existing MES or PLC | Requires adapters and defined interfaces |
| Regulatory | Independent safety function required | Forces separation of safety and non-safety software |
| Organizational | Multiple teams in different sites | Encourages modular boundaries aligned to teams |
| Cost | Unit cost ceiling | Restricts sensors, compute, and redundancy |

Constraints should be recorded explicitly, with their source and whether they are negotiable, since some can be challenged if they conflict with critical qualities.

### Tradeoffs and Conflicts Among Drivers

Drivers frequently pull in opposite directions. Common tensions in robotics and automation:

| Conflict | Description |
| --- | --- |
| Safety vs. throughput | More conservative stopping and speed limits reduce cycle time |
| Performance vs. modifiability | Tight, hardware-specific optimization reduces flexibility |
| Availability vs. cost | Redundancy raises reliability and cost |
| Security vs. usability | Strong access controls slow field maintenance |
| Autonomy vs. predictability | Learned behaviors improve adaptability but are harder to verify |
| Latency vs. abstraction | Layered indirection adds delay on time-critical paths |

An architect resolves these by consulting stakeholders, quantifying where possible, and documenting decisions in Architectural Decision Records with the alternatives considered. Behavior of the final system may vary with implementation and deployment context, so tradeoff decisions should be validated by prototyping or analysis.

### From Drivers to Architectural Decisions

ASRs are addressed by **architectural tactics**, which are design decisions that influence a specific quality attribute response.

| Quality Attribute | Example Tactics |
| --- | --- |
| Performance/real-time | Real-time OS, priority scheduling, dedicated cores, bounded queues, zero-copy transport |
| Safety | Independent safety controller, watchdogs, safe-state design, diverse redundancy, input plausibility checks |
| Availability | Redundant sensors, heartbeat monitoring, graceful degradation, failover |
| Modifiability | Hardware abstraction layer, stable interfaces, plug-in components, configuration over code |
| Testability | Simulation interfaces, record-and-replay, dependency injection, hardware-in-the-loop hooks |
| Security | Authentication, encrypted channels, least privilege, secure boot, signed updates |
| Interoperability | Standard protocols, adapters, well-defined schemas |

**Example: Driver-to-decision trace**

```markdown
ASR-07: Stop within 300 ms of protective-field violation,
        independent of main application software.

Derived decisions:
- D-12: Safety scanner wired to a safety-rated controller (not the main PC)
- D-13: Safety controller can cut drive power directly via safe torque off
- D-14: Timing budget: detection 100 ms + processing 50 ms + actuation 100 ms
        + 50 ms margin (illustrative allocation)
- D-15: Main planner treated as untrusted with respect to the safety function

Verification:
- Fault-injection tests on the main software while the stop path is exercised
- Timing measurement across the full detection-to-halt chain
```

The timing budget for such a chain can be expressed as:

$$T_{stop} = T_{detect} + T_{process} + T_{actuate} + T_{margin} \le T_{req}$$

with each term allocated so the sum stays within the required limit $T_{req}$.

### Documenting Drivers

A concise **architectural drivers specification** typically contains:

1. **Purpose and business context:** mission and goals the system serves.
2. **Key functional requirements:** only those that shape structure.
3. **Prioritized quality attribute scenarios:** the ASRs, in six-part form.
4. **Constraints:** technical, business, regulatory, and organizational.
5. **Environment and operating context:** conditions and external interfaces.
6. **Assumptions and risks:** items that, if wrong, would alter the architecture.
7. **Traceability:** links from each ASR to decisions, components, and verification methods.

**Example: ASR register**

| ID | Scenario Summary | Attribute | Importance | Difficulty | Source | Verification |
| --- | --- | --- | --- | --- | --- | --- |
| ASR-01 | Stop within 300 ms on field violation | Safety | High | High | Hazard analysis | Timing and fault-injection test |
| ASR-02 | 1 kHz loop, jitter under 50 µs | Performance | High | High | Control design | Timing analysis on target |
| ASR-03 | Swap camera without planner changes | Modifiability | Medium | Medium | Product roadmap | Interface conformance test |
| ASR-04 | Continue operation on single sensor loss | Availability | Medium | Medium | Operations | Fault-injection scenario |

Ratings and values are illustrative and must be derived from the real project context.

### Validating Architectural Significance

Once ASRs are drafted, they should be validated:

- **Review with stakeholders** to confirm they represent real priorities.
- **Check testability:** each ASR should have a measurable response criterion.
- **Check feasibility:** early analysis or prototypes should show that the requirement is achievable within the constraints.
- **Check consistency:** identify contradictions between ASRs before designing.
- **Check coverage:** ensure that important stakeholder concerns map to at least one ASR.

### Drivers Over the System Lifecycle

Drivers are not static. New regulations, hardware end-of-life, changing customer needs, and operational experience can introduce or alter ASRs. Good practice includes:

- Re-evaluating the ASR register at major milestones and after significant incidents.
- Tracking assumptions and triggering review when they are invalidated.
- Using architecture fitness checks, such as automated timing or dependency tests, to detect erosion of quality attributes.
- Recording superseded drivers and the decisions they justified, so that later teams understand why the structure exists.

### Common Pitfalls

- Treating all requirements as equally important, which obscures the few that shape the design.
- Writing quality attributes as vague adjectives ("robust", "fast", "safe") without measures.
- Ignoring constraints until late in the project.
- Focusing on functional requirements while neglecting quality attribute and safety drivers.
- Failing to capture business goals, leading to technically sound but strategically misaligned designs.
- Not documenting tradeoffs, so decisions appear arbitrary later.
- Assuming drivers remain fixed after initial design.
- Overlooking hardware and physical-world factors when the system is described only in software terms.
- Declaring requirements significant without checking feasibility, leading to unachievable commitments.

### Conclusion

Architectural drivers are the requirements, constraints, and goals that determine the shape of a system, and architecturally significant requirements are the small subset that most strongly narrows the design space. By expressing quality needs as measurable scenarios, prioritizing them by importance and difficulty, capturing constraints explicitly, and tracing them to tactics and decisions, an architect creates a defensible link between what stakeholders need and how the system is structured. In robotics and automation, where safety, real-time behavior, and physical integration impose strict demands, disciplined identification and management of drivers is essential to producing an architecture that can be verified, certified, and evolved.

**Related Topics**

- Quality attribute scenarios and quality attribute workshops
- Utility trees and the Architecture Tradeoff Analysis Method (ATAM)
- Architectural tactics for safety, performance, and availability
- Hazard analysis techniques (HAZOP, FMEA, STPA) as sources of ASRs
- Constraint management and negotiation
- Architectural decision records and traceability
- Architecture fitness functions and continuous architecture validation
- Trade-off analysis and multi-criteria decision methods