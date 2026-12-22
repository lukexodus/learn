## Stakeholder Needs and Requirements Engineering


### Overview

**Requirements engineering (RE)** is the systematic discipline of discovering, analyzing, specifying, validating, and managing what a system must do and the qualities it must exhibit, so that the resulting system satisfies the needs of the people and organizations affected by it. **Stakeholder needs** are the expectations, goals, constraints, and concerns of those parties, expressed in their own (often solution-neutral, sometimes vague) terms. **Requirements** are the refined, verifiable statements derived from those needs that the engineered system must satisfy.

In Cyber-Physical Systems (CPS) and Industry 4.0, RE is unusually demanding because a single system spans multiple engineering disciplines (mechanical, electrical, software, networking, data science, human factors), multiple time scales (microsecond control loops to multi-year lifecycles), multiple organizations (OEMs, integrators, plant owners, cloud providers), and multiple concerns that interact: safety, security, real-time performance, interoperability, sustainability, and regulatory compliance. Errors introduced at the requirements stage are widely reported to be among the most costly to correct later, since they propagate into architecture, implementation, and testing (the exact cost multipliers vary by study and industry, so treat any specific ratio as indicative rather than universal).

**Key Points**

- Needs describe *what stakeholders want to achieve* (problem space); requirements describe *what the system shall do or be* (solution-constraining, but ideally not solution-prescribing).
- RE is iterative and continues through the whole life cycle; requirements change as understanding, technology, regulation, and the operating environment evolve.
- Good requirements are **necessary, unambiguous, verifiable, feasible, consistent, complete (as a set), traceable, and singular**.
- CPS requirements must explicitly address **cross-domain interactions**: a data or timing requirement can have physical safety consequences, and a security requirement can constrain real-time behavior.
- Traceability from stakeholder need to requirement, design element, and verification evidence is the backbone of assurance and change management.

---

### Foundational Terminology

| Term | Definition |
| --- | --- |
| **Stakeholder** | Any individual, group, or organization that affects, is affected by, or perceives itself to be affected by the system |
| **Stakeholder need** | A statement of what a stakeholder requires to achieve a goal, expressed in the problem domain |
| **Stakeholder requirement** | A need refined into a structured, agreed statement at the level of the operational context (often called user or business requirement) |
| **System requirement** | A statement of what the system as a whole shall do or possess, derived from stakeholder requirements |
| **Subsystem / component requirement** | A requirement allocated from the system level to a subsystem or element |
| **Functional requirement** | Specifies a behavior or function ("the system shall ...") |
| **Non-functional (quality) requirement** | Specifies a quality attribute or performance level (safety, security, latency, availability, usability) |
| **Constraint** | A restriction on the solution, design, or process (standards, budget, legacy interfaces, mandated technology) |
| **Concept of Operations (ConOps)** | Narrative describing how the system will be used, by whom, and in which context |
| **Operational scenario / use case** | A sequence of interactions or events illustrating system use |
| **Assumption** | A condition taken as true about the environment that the requirements depend on |
| **Acceptance criterion** | Measurable condition by which a requirement or need is judged satisfied |
| **Baseline** | An agreed and controlled version of the requirements set |
| **Traceability** | Ability to follow a requirement forward and backward through its life |
| **Verification** | Evidence that the system was built right (meets its specified requirements) |
| **Validation** | Evidence that the right system was built (meets stakeholder needs in the real environment) |

---

### Requirements Engineering Process

Requirements engineering is commonly organized into activities that overlap and iterate rather than run in strict sequence. Standards such as ISO/IEC/IEEE 29148 (requirements engineering) and ISO/IEC/IEEE 15288 (life cycle processes) describe these activities in detail; INCOSE publishes complementary guidance.

```mermaid
flowchart TD
    A[Identify stakeholders] --> B[Elicit needs]
    B --> C[Analyze and negotiate]
    C --> D[Specify requirements]
    D --> E[Validate requirements]
    E --> F[Baseline and manage]
    F --> G[Trace to design and verification]
    G --> H[Change control and evolution]
    H --> B
    E -. issues found .-> C
    C -. gaps found .-> B
```

| Activity | Purpose | Typical Outputs |
| --- | --- | --- |
| **Stakeholder identification** | Find everyone whose needs or constraints matter | Stakeholder register, influence/interest map |
| **Elicitation** | Discover needs, goals, constraints, and context | Interview notes, scenarios, ConOps, prototypes |
| **Analysis and negotiation** | Resolve conflicts, prioritize, assess feasibility and risk | Prioritized needs, trade-off records, rationale |
| **Specification** | Write clear, verifiable requirements and models | Requirements specification, SysML models, interface specs |
| **Validation** | Confirm requirements represent true stakeholder intent | Review records, prototype feedback, simulation results |
| **Management** | Control changes and maintain traceability | Baselines, change log, traceability matrix |

---

### Stakeholder Identification and Analysis

#### Categories of CPS Stakeholders

| Category | Examples | Typical Concerns |
| --- | --- | --- |
| **Operators and users** | Machine operators, control-room staff, maintenance technicians | Usability, alarm clarity, safe operation, training |
| **Owners and business** | Plant manager, production planner, finance | Throughput, OEE, cost, return on investment |
| **Engineering and integration** | Controls engineers, system integrators, software developers | Interfaces, maintainability, modularity, tooling |
| **Quality and compliance** | Quality assurance, regulators, auditors, notified bodies | Traceability, certification, data integrity |
| **Safety and security** | Safety engineer, OT security team, CISO | Hazard control, segmentation, incident response |
| **IT and data** | IT operations, data engineers, cloud provider | Integration, data governance, bandwidth, availability |
| **Suppliers and partners** | Component vendors, OEMs, logistics partners | Interoperability, contracts, update processes |
| **Customers and society** | End customers, neighboring communities, environment | Product quality, delivery time, emissions, noise |
| **Adversaries (as a modeled "negative stakeholder")** | Attackers, misusers | Not a source of needs, but a source of threat-driven requirements |

#### Stakeholder Analysis Techniques

- **Power/interest grid**: classify stakeholders as *manage closely*, *keep satisfied*, *keep informed*, or *monitor*.
- **Onion diagram**: concentric rings from the system core outward (operators, direct users, organization, external environment) to reveal indirect stakeholders.
- **Stakeholder register**: a maintained list with role, concerns, influence, availability, and communication method.
- **RACI (Responsible, Accountable, Consulted, Informed)** assignment for requirement approval.

```mermaid
quadrantChart
    title Stakeholder Power and Interest
    x-axis Low Interest --> High Interest
    y-axis Low Power --> High Power
    quadrant-1 Manage Closely
    quadrant-2 Keep Satisfied
    quadrant-3 Monitor
    quadrant-4 Keep Informed
    Plant Manager: [0.85, 0.85]
    Safety Regulator: [0.35, 0.9]
    Machine Operator: [0.9, 0.35]
    Cloud Provider: [0.3, 0.45]
    Neighboring Community: [0.15, 0.2]
    Maintenance Team: [0.8, 0.5]
```

**Key Points**

- Missing a stakeholder is a leading cause of late-discovered requirements. Include the *silent* ones: maintainers, decommissioning staff, downstream data consumers, and regulators.
- Stakeholders are dynamic; re-run identification at major milestones.

---

### Eliciting Stakeholder Needs

#### Elicitation Techniques

| Technique | Best For | Cautions |
| --- | --- | --- |
| **Interviews** | Depth on goals and pain points | Interviewees may describe solutions rather than needs |
| **Workshops / facilitated sessions** | Reaching shared understanding, resolving conflicts | Dominant voices can bias outcomes |
| **Observation / contextual inquiry (gemba walks)** | Real operating practice, workarounds | Observer effect; time-intensive |
| **Questionnaires and surveys** | Broad input from many users | Shallow; questions may lead |
| **Document and standards analysis** | Regulations, legacy specs, incident reports | Documents may be outdated |
| **Scenario and use-case analysis** | Behavior over time and exceptional cases | Coverage depends on imagination |
| **Prototyping, mock-ups, digital twin simulation** | Concretizing vague needs early | Prototype may be mistaken for the final design |
| **Data analysis of existing operations** | Objective performance baselines (downtime, alarms, cycle times) | Data quality and bias |
| **Hazard and threat analysis (HAZOP, STPA, threat modeling)** | Safety and security-derived needs | Requires expertise and system model |
| **Benchmarking / competitor analysis** | Market expectations | May copy suboptimal features |

#### Asking Good Elicitation Questions

- Ask about **goals and outcomes** first ("What decision are you trying to make faster?"), then about features.
- Ask about **exceptions** ("What happens when the sensor drops out?").
- Ask about **current workarounds**, which reveal unmet needs.
- Ask **why** repeatedly (the "5 Whys" technique) to move from a proposed solution to the underlying need.
- Probe **quality attributes** with quantities ("How fast is fast enough? What is the cost of a false alarm?").

#### Common Elicitation Problems

- **Tacit knowledge**: experienced operators cannot fully articulate what they do; observation helps.
- **Solution bias**: stakeholders say "we need a dashboard" when the need is "detect degradation before failure."
- **Conflicting needs**: production wants maximum uptime while safety wants conservative interlocks.
- **Moving targets**: requirements shift as the business or technology changes.
- **Domain gaps**: IT, OT, and safety staff use the same words with different meanings (e.g., "availability", "real-time", "critical").

#### The Concept of Operations (ConOps)

A ConOps describes the system from the users' viewpoint before detailed requirements are written. Typical contents:

- Purpose, scope, and operational context.
- Stakeholders and their roles.
- Operational scenarios (normal, degraded, emergency, maintenance, cyber-incident).
- Operational modes (startup, production, changeover, standby, safe state, recovery).
- Environment and constraints.
- Life-cycle concepts (deployment, update, decommissioning).

**Example: Operational scenario for a predictive-maintenance service**

```text
Scenario: Bearing degradation detected during production
Actor: Maintenance planner; System: Condition-monitoring service
1. The service detects a rising vibration trend on Spindle 3.
2. It classifies the condition as "early-stage wear" with an estimated remaining useful life range.
3. It notifies the planner with the confidence level and recommended window.
4. The planner schedules replacement during the next planned changeover.
5. The system records the decision and later compares predicted and actual wear.
Alternate: Sensor data is missing for > N seconds -> service flags reduced confidence and alerts the operator.
Exception: Estimated life below safety threshold -> immediate escalation and recommendation to stop.
```

---

### From Needs to Requirements

#### Levels of Requirements

```mermaid
flowchart TD
    A[Stakeholder needs and goals] --> B[Stakeholder requirements<br/>operational level]
    B --> C[System requirements<br/>functional, performance, interface, quality]
    C --> D[Subsystem requirements<br/>mechanical, electrical, software, network, data]
    D --> E[Component / software unit requirements]
    A -. validated against .-> V1[Operational validation]
    C -. verified by .-> V2[System verification]
    D -. verified by .-> V3[Subsystem test]
    E -. verified by .-> V4[Unit test]
```

Each downward step adds detail and allocates responsibility; each upward link supplies **rationale** and enables **impact analysis**.

#### Requirement Types

| Type | Description | CPS Example |
| --- | --- | --- |
| **Functional** | What the system does | The cell controller shall stop robot motion upon receipt of a valid safety-stop signal. |
| **Performance** | Quantified speed, capacity, accuracy | The vision system shall measure part position with an uncertainty of no more than 0.1 mm (k = 2) (illustrative value). |
| **Interface** | What crosses the boundary | The gateway shall expose production counters via OPC UA using the agreed information model. |
| **Timing / real-time** | Deadlines, jitter, latency | The control loop shall execute with a period of 1 ms and jitter below 50 µs (illustrative values). |
| **Safety** | Hazard control, safe states | On loss of communication, the actuator shall transition to the safe state within a defined time. |
| **Security** | Confidentiality, integrity, availability, authentication | All remote maintenance sessions shall use mutual authentication and be logged. |
| **Reliability / availability / maintainability** | Dependability | The line shall achieve availability of at least a stated percentage over a defined period. |
| **Usability / human factors** | Operator interaction | Critical alarms shall be distinguishable by both color and sound. |
| **Environmental** | Operating conditions | Equipment shall operate at ambient temperatures within a specified range and tolerate specified vibration and EMI levels. |
| **Data / information** | Content, quality, retention, ownership | Vibration data shall be retained at the edge for a stated period. |
| **Interoperability** | Standards and integration | Devices shall support IO-Link and OPC UA companion specifications where applicable. |
| **Regulatory / compliance** | Legal and standard conformance | The machine shall satisfy the applicable machinery safety standards. |
| **Sustainability** | Energy, emissions, recyclability | The cell shall report energy consumption per part produced. |
| **Design constraint** | Mandated technology or process | The controller platform shall be compatible with the plant's existing PLC standard. |
| **Lifecycle / evolvability** | Update, upgrade, obsolescence | Firmware updates shall be applied without full line stoppage where safe to do so. |

The numeric values in the table are placeholders for illustration. Actual values must come from analysis of the specific process, hazards, and stakeholder needs.

#### Requirements versus Design

A requirement should state **what** and **how well**, not **how**, unless the "how" is a genuine constraint.

| Poor (design-prescriptive) | Better (need-oriented) |
| --- | --- |
| "The system shall use a PostgreSQL database." | "The system shall store process history for at least N months and support retrieval of any one-hour window within X seconds." |
| "The robot shall use Wi-Fi to talk to the MES." | "The robot shall exchange work-order data with the MES with latency below X and shall continue safe operation when the link is lost." |

Include the technology in the requirement only when it is a true constraint (e.g., a legacy interface or a customer mandate), and record the rationale.

---

### Writing Good Requirements

#### Quality Characteristics

Following ISO/IEC/IEEE 29148 and INCOSE guidance, individual requirements should be:

| Characteristic | Meaning |
| --- | --- |
| **Necessary** | Removal would leave a real capability or constraint unfulfilled |
| **Appropriate** | Stated at the right level of abstraction for its place in the hierarchy |
| **Unambiguous** | Only one reasonable interpretation |
| **Complete** | Contains everything needed to be understood and verified |
| **Singular** | States one thing, so it can be verified and traced individually |
| **Feasible** | Achievable within cost, schedule, and technology constraints |
| **Verifiable** | Can be demonstrated by test, inspection, analysis, or demonstration |
| **Correct** | Accurately represents the stakeholder need |
| **Conforming** | Follows the agreed template and style |

A requirements **set** should additionally be **complete, consistent, feasible, comprehensible, and able to be validated**.

#### Requirement Templates

**Basic structure (EARS-style and classic "shall" forms)**

```text
[Condition/Trigger] the <system> shall <response> [within <measure>].
```

The **Easy Approach to Requirements Syntax (EARS)** provides several patterns:

| Pattern | Template | Example |
| --- | --- | --- |
| **Ubiquitous** | The `<system>` shall `<response>` | The gateway shall timestamp all telemetry using a synchronized clock. |
| **Event-driven** | When `<trigger>`, the `<system>` shall `<response>` | When an emergency-stop is activated, the drive controller shall remove torque within the specified response time. |
| **State-driven** | While `<state>`, the `<system>` shall `<response>` | While in maintenance mode, the robot shall limit tool speed to the reduced-speed limit. |
| **Unwanted behavior** | If `<condition>`, then the `<system>` shall `<response>` | If the heartbeat from the supervisor is lost, then the controller shall enter the safe state. |
| **Optional feature** | Where `<feature>` is included, the `<system>` shall `<response>` | Where a vision option is fitted, the cell shall verify part orientation before loading. |
| **Complex** | Combination of the above | While in production mode, when a part is rejected, the cell shall divert it to the reject bin. |

#### Use of Modal Verbs

- **shall**: mandatory requirement
- **should**: recommended goal (avoid in binding requirements because it is hard to verify)
- **may**: permission or option
- **will**: statement of fact or intent about something outside the system's control

#### Ambiguity Traps

| Weak Term | Problem | Improvement |
| --- | --- | --- |
| "fast", "real-time", "quickly" | Unquantified | Specify deadline, percentile, and conditions |
| "user-friendly", "intuitive" | Subjective | Specify measurable usability criteria (task completion, error rate) |
| "robust", "reliable" | Vague | Specify failure rate, MTBF, availability, or fault tolerance behavior |
| "etc.", "and so on" | Open-ended | Enumerate the items |
| "as appropriate", "if possible" | Unverifiable | State the conditions and behavior |
| "and/or" | Double interpretation | Split into separate requirements |
| Passive voice with no actor | Unclear responsibility | Name the system or element |
| "support" | Unclear degree | Specify the exact capability |

**Example: Improving a requirement**

| Version | Statement |
| --- | --- |
| Weak | "The system should respond quickly to faults and be highly available." |
| Improved | "When a motor overcurrent condition is detected, the drive controller shall disable the output stage within the specified reaction time. The condition-monitoring service shall achieve an availability target defined in the service-level agreement, measured monthly." |

The exact values would be established through hazard analysis, process data, and stakeholder agreement.

#### Rationale and Attributes

Every requirement benefits from metadata:

| Attribute | Purpose |
| --- | --- |
| ID | Unique, stable identifier |
| Source / stakeholder | Origin and owner |
| Rationale | Why it exists |
| Priority | Importance (e.g., MoSCoW) |
| Verification method | Test, Analysis, Inspection, Demonstration |
| Status | Draft, approved, implemented, verified, deleted |
| Risk | Technical or schedule risk |
| Allocation | Subsystem or component responsible |
| Safety/security classification | e.g., safety integrity level, security level (as applicable to the chosen standards) |
| Version and change history | Auditing |

---

### Requirements Analysis and Prioritization

#### Analysis Activities

- **Consistency checking**: find contradictions (e.g., "always keep line running" versus "stop on any anomaly").
- **Completeness analysis**: check coverage of modes, scenarios, interfaces, and failure cases.
- **Feasibility assessment**: technical maturity, cost, schedule, skills.
- **Risk analysis**: which requirements are most uncertain or most hazardous.
- **Trade-off analysis**: balance competing qualities (cost vs. performance, security vs. usability, latency vs. bandwidth).

#### Prioritization Methods

| Method | Description |
| --- | --- |
| **MoSCoW** | Must have, Should have, Could have, Won't have (this time) |
| **Kano model** | Classifies features as basic, performance, or delighters to separate expected from differentiating needs |
| **Weighted scoring** | Score requirements against weighted criteria (value, risk, cost) |
| **Analytic Hierarchy Process (AHP)** | Pairwise comparisons yielding priority weights |
| **Cost-value analysis** | Plot relative value against relative cost |
| **100-dollar (cumulative voting) method** | Stakeholders distribute a fixed budget of points |

A simple weighted score for requirement $i$ with criteria weights $w_j$ and scores $s_{ij}$:

$$P_i = \sum_{j} w_j\, s_{ij}, \qquad \sum_j w_j = 1$$

**Example**

```python
import numpy as np

requirements = ["R1 Safe stop", "R2 Cloud dashboard", "R3 OPC UA export", "R4 Auto recipe change"]
criteria_weights = np.array([0.5, 0.3, 0.2])          # value, risk reduction, low cost
scores = np.array([
    [9, 10, 6],   # R1
    [5,  2, 4],   # R2
    [7,  4, 8],   # R3
    [6,  3, 5],   # R4
])
priority = scores @ criteria_weights
for r, p in sorted(zip(requirements, priority), key=lambda t: -t[1]):
    print(f"{r:24s} {p:.2f}")
```

**Output**

```text
R1 Safe stop             8.80
R3 OPC UA export         6.30
R4 Auto recipe change    4.80
R2 Cloud dashboard       3.80
```

Note that safety-critical and regulatory requirements are typically **non-negotiable constraints**, not items to be traded off by a scoring model; scoring is intended for prioritizing among otherwise discretionary requirements.

#### Conflict Resolution

1. Make the conflict explicit and document both positions and their sources.
2. Trace each to underlying goals (positions often conflict while goals are compatible).
3. Search for alternatives that satisfy both (e.g., tiered response modes, configurable thresholds).
4. Escalate to the decision authority using a documented trade-off study.
5. Record the decision and rationale in the baseline.

---

### Requirements Modeling

Text alone struggles with structure, interaction, and behavior. Model-Based Systems Engineering (MBSE) with **SysML** complements textual requirements.

| Model / Diagram | Purpose in RE |
| --- | --- |
| **Requirement diagram (SysML)** | Show requirement hierarchy and relationships (derive, refine, satisfy, verify, trace) |
| **Use case diagram** | Actors and system goals |
| **Sequence diagram** | Interaction over time between actors and system elements |
| **State machine diagram** | Operational modes, safe states, fault handling |
| **Activity diagram** | Workflows and process logic |
| **Block definition / internal block diagram** | Structure, interfaces, and allocation |
| **Parametric diagram** | Constraints among quantities (e.g., timing budgets, power budgets) |
| **Context diagram** | Boundary and external interfaces |

Other formalisms used in CPS requirements:

- **Signal temporal logic (STL)** and **linear temporal logic (LTL)** for time-dependent properties, enabling formal verification and runtime monitoring.
- **Contract-based design (assume-guarantee contracts)** to specify component obligations under environmental assumptions.
- **Goal models (KAOS, i*)** to represent goals, obstacles, and agents.

**Example: A timing property in signal temporal logic**

$$\square\big(\text{estop\_active} \rightarrow \lozenge_{[0,\,T_r]}\ \text{torque\_off}\big)$$

Meaning: whenever the emergency stop is active, torque shall be removed within $T_r$ time units. Such properties are amenable to simulation-based checking and formal methods.

**Example: An assume-guarantee contract**

```text
Component: Speed controller
Assumptions (environment):
  - Encoder feedback available with delay <= 200 us
  - Supply voltage within nominal range
Guarantees (component):
  - Speed tracking error <= 2 % of setpoint in steady state
  - On invalid encoder data, output torque limited to safe value within 5 ms
```

The numbers above are illustrative placeholders.

```mermaid
flowchart LR
    N[Need: Avoid unplanned downtime] --> SR[Stakeholder req:<br/>Provide early warning of failure]
    SR --> SYS1[System req:<br/>Detect spindle bearing degradation<br/>with defined detection performance]
    SR --> SYS2[System req:<br/>Notify planner with confidence level]
    SYS1 --> SUB1[Subsystem req: vibration sensor<br/>bandwidth and sampling rate]
    SYS1 --> SUB2[Subsystem req: edge analytics<br/>feature extraction and model]
    SYS2 --> SUB3[Subsystem req: maintenance system<br/>integration interface]
    SUB1 -. verify .-> T1[Sensor bench test]
    SUB2 -. verify .-> T2[Replay of recorded fault data]
    SUB3 -. verify .-> T3[Interface integration test]
```

---

### CPS-Specific Requirements Concerns

#### Safety Requirements

- Derive from **hazard and risk analysis** (HAZOP, FMEA, FTA, STPA) rather than from stakeholder wishes alone.
- Express **safety goals**, then derive **functional safety requirements** and **technical safety requirements**, each with integrity levels as required by the chosen standard (e.g., IEC 61508 SIL, ISO 13849 PL).
- Specify **safe states**, **fault reaction times**, **diagnostic coverage**, and **proof-test intervals** where applicable.
- Maintain a safety **traceability chain**: hazard → safety goal → safety requirement → design → verification evidence.

#### Security Requirements

- Derive from **threat modeling** (STRIDE, attack trees) and **risk assessment** as described in IEC 62443 (zones, conduits, security levels).
- Specify authentication, authorization, encryption, logging, patching, and secure update behavior.
- Include **abuse cases** and **misuse cases** next to use cases.
- Reconcile with safety: security controls must not compromise safe operation, and safety functions must not be a backdoor.

#### Timing and Real-Time Requirements

Timing budgets should be decomposed end-to-end. For a sensing-to-actuation chain:

$$T_{e2e} = T_{sense} + T_{sample} + T_{comm} + T_{compute} + T_{comm,2} + T_{actuate} \le T_{deadline}$$

Specify worst-case as well as typical values, and clarify whether deadlines are **hard** (violation causes failure) or **soft** (violation degrades quality). Consider jitter, clock synchronization, and network scheduling (e.g., time-sensitive networking).

#### Data and AI Requirements

- **Data quality**: accuracy, completeness, timeliness, provenance.
- **Model performance**: metrics (precision, recall, false-alarm rate), operating conditions, and degradation monitoring.
- **Explainability, auditability, and human oversight** for decisions that affect safety or quality.
- **Data governance**: ownership, sovereignty, retention, access rights, privacy.
- **Drift and retraining**: requirements for detecting distribution shift and revalidating models after updates.

#### Interoperability and Standards

- Reference information models and protocols (OPC UA companion specifications, the Asset Administration Shell, IO-Link, MQTT Sparkplug) as constraints where mandated.
- Specify semantic and syntactic compatibility, versioning, and backward-compatibility behavior.

#### Human Factors

- Operator roles, workload, and skill levels; alarm management principles; training and procedures included as part of the system.
- For human-robot collaboration, requirements for speed and separation, force limits, and intent communication follow applicable standards.

#### Resilience, Degraded Modes, and Evolvability

- Behavior on loss of network, sensor failure, cloud outage, or partial power loss.
- Graceful degradation and recovery requirements.
- Over-the-air updates, backward compatibility, and long-term obsolescence management across long equipment lifetimes.

#### Sustainability

- Energy consumption, emissions reporting, recyclability, and lifecycle impacts, including those of computing and communications infrastructure.

---

### Verification and Validation of Requirements

#### Verification Methods (TADI)

| Method | Description | Example |
| --- | --- | --- |
| **Test** | Execute with controlled inputs and measure outputs | Apply e-stop input and measure torque-off time |
| **Analysis** | Mathematical or simulation-based evidence | Timing analysis, reliability calculation, FEA |
| **Inspection** | Examine documents, code, or hardware | Confirm enclosure rating markings, code review |
| **Demonstration** | Show operation under realistic conditions | Operator completes changeover in demonstration |

Each requirement should name its verification method and acceptance criteria at the time it is written. If no method can be identified, the requirement is probably not verifiable as written.

#### Validating Requirements (Right Requirements)

- **Reviews and inspections** with stakeholders and domain experts.
- **Walkthroughs** of scenarios against the specification.
- **Prototyping and simulation**, including digital twin experiments and hardware-in-the-loop.
- **Pilot deployments** and shadow-mode operation, comparing system output with human decisions.
- **Acceptance testing** against stakeholder acceptance criteria.

#### Requirements Metrics

- Requirements volatility (changes per period).
- Percentage of requirements with verification method assigned.
- Traceability coverage (percentage traced to a source and to a test).
- Defects found per review, and ambiguity density (weak words per requirement).
- Stability of requirements over milestones.

---

### Requirements Management and Traceability

#### Traceability

**Traceability matrix (excerpt)**

| Need ID | Requirement ID | Design Element | Verification | Status |
| --- | --- | --- | --- | --- |
| N-03 Reduce unplanned downtime | SR-12 Detect bearing degradation | Vibration sensor module, analytics service | TC-45 replay test | Verified |
| N-05 Safe operator interaction | SR-20 Remove torque on e-stop | Safety controller, drive STO | TC-60 e-stop timing test | In test |
| N-07 Regulatory compliance | SR-31 Log all remote sessions | Remote-access gateway | INS-08 configuration inspection | Implemented |

- **Forward traceability**: need → requirement → design → test (ensures everything required is built and tested).
- **Backward traceability**: test → requirement → need (ensures nothing is built without a reason).
- **Horizontal traceability**: across peer artifacts (e.g., safety and security requirements referencing each other).

#### Change Management

```mermaid
flowchart TD
    A[Change request raised] --> B[Log and classify]
    B --> C[Impact analysis via traceability<br/>safety, security, cost, schedule, interfaces]
    C --> D{Change control board decision}
    D -->|Approve| E[Update requirements and baseline]
    D -->|Reject or defer| F[Record rationale]
    E --> G[Update design, tests, documentation]
    G --> H[Verify and communicate to stakeholders]
```

- Maintain **baselines** and a **change history** with rationale.
- Use **impact analysis** through the traceability graph to identify affected designs, tests, and stakeholders.
- Treat safety- and security-relevant changes as requiring re-assessment (e.g., re-running hazard analysis or threat model).

#### Tooling

| Tool Type | Examples (representative, not exhaustive) |
| --- | --- |
| Requirements management | IBM DOORS / DOORS Next, Jama Connect, Polarion, Codebeamer |
| MBSE | Cameo Systems Modeler, Enterprise Architect, Capella (open source), Papyrus |
| Lightweight / agile | Jira, Azure DevOps, GitLab issues, Markdown-based or "requirements as code" repositories |
| Quality checking | Rule-based or language-model-assisted requirement analyzers (validate output manually) |
| Test management | TestRail, Xray, or integrated ALM suites |

---

### Requirements Engineering in Agile and DevOps CPS Contexts

Pure plan-driven RE fits safety-critical hardware, while software-rich Industry 4.0 solutions often use iterative approaches. Hybrid practice is common:

- **Stable outer layer**: safety, regulatory, and core architectural requirements are baselined and change-controlled.
- **Adaptive inner layer**: features implemented as backlog items with user stories and acceptance criteria.

**User story format**

```text
As a <role>, I want <capability>, so that <benefit>.
Acceptance criteria (Given / When / Then):
  Given the line is in production mode
  When vibration exceeds the warning threshold for 60 seconds
  Then the planner receives a notification containing the asset ID and confidence level
```

Cautions for CPS:

- User stories do not replace quantified system-level, safety, or timing requirements; they need traceable links to them.
- Definition of Done should include verification evidence and updated safety/security artifacts.
- Continuous delivery to physical assets requires gating (simulation, hardware-in-the-loop, staged rollout) and rollback plans.

---

### Worked Example: Requirements for a Smart Conveyor Sorting Cell

**Context**: A packaging plant wants an automated cell that sorts parcels by destination using vision-based identification, a robotic diverter, and a link to the warehouse management system.

**Step 1 – Stakeholders and needs**

| Stakeholder | Need (solution-neutral) |
| --- | --- |
| Operations manager | Increase throughput without adding staff |
| Line operator | Clear, safe way to clear jams and handle rejects |
| Safety officer | No person exposed to moving hazards during normal use |
| IT/OT security | The cell must not create an unmanaged path into the plant network |
| Maintenance | Early indication of wear and easy access to parts |
| Warehouse system owner | Reliable, timely destination data exchange |

**Step 2 – Stakeholder requirements (excerpt)**

- SH-01: The cell shall sort parcels to the correct destination lane with an error rate not exceeding the agreed target.
- SH-02: Operators shall be able to clear a jam without entering a hazardous zone while motion is possible.
- SH-03: The cell shall keep operating in a defined degraded mode if the warehouse link is temporarily lost.

**Step 3 – System requirements (excerpt, EARS style, illustrative values)**

| ID | Requirement | Verification |
| --- | --- | --- |
| SYS-01 | While in production mode, the vision subsystem shall read the destination label on at least the specified percentage of parcels within the specified time window. | Test with representative parcel set |
| SYS-02 | When a parcel cannot be identified, the cell shall divert it to the reject lane. | Test |
| SYS-03 | When a guard door is opened, the safety controller shall bring hazardous motion to a stop within the specified reaction time. | Test and analysis |
| SYS-04 | If the WMS connection is lost, then the cell shall continue sorting using the last valid routing table for up to the specified duration and shall raise an alarm. | Demonstration |
| SYS-05 | The cell shall communicate with the plant network only through the defined firewall conduit, with mutual authentication. | Inspection and test |
| SYS-06 | The cell shall report energy consumption per sorted parcel. | Demonstration |

**Step 4 – Assumptions and constraints**

- A1: The WMS provides routing data in the agreed format and update interval.
- A2: Parcels conform to specified size and weight limits.
- C1: The safety controller and drives must integrate with the plant's existing safety fieldbus standard.

**Step 5 – Derived subsystem requirements (excerpt)**

- SUB-VIS-01: The camera and lighting shall provide sufficient image quality at the maximum belt speed (derived from SYS-01 by analysis of exposure time and motion blur).
- SUB-DIV-01: The diverter actuator shall complete a diversion within the available gap between parcels (derived from throughput and parcel spacing).

Example timing derivation: for belt speed $v$ and minimum parcel gap $g$, the available diversion time is bounded by:

$$T_{divert} \le \frac{g}{v} - T_{detect} - T_{comm}$$

**Step 6 – Traceability and verification plan**: link each SYS requirement to its parent SH requirement and stakeholder need, allocate to subsystems, and assign test cases (bench test for diverter timing, image-set replay for label reading, safety function validation on the integrated cell).

**Step 7 – Review**: check the set for conflicts (e.g., throughput versus guard-door stop distance), missing modes (maintenance, startup, recovery after safety stop), and missing interfaces (time synchronization, software updates).

---

### Common Pitfalls

- **Skipping stakeholder analysis**, then discovering new stakeholders (regulators, security team) late.
- **Confusing needs with solutions**, locking in a technology before understanding the problem.
- **Unverifiable wording** ("fast", "user-friendly", "robust") without measurable criteria.
- **Compound requirements** bundling multiple obligations, making verification and traceability ambiguous.
- **Ignoring non-functional requirements** until integration, when they are hardest to satisfy.
- **Treating safety and security as separate silos**, causing conflicts and gaps at interfaces.
- **No requirements for degraded, fault, startup, and recovery modes.**
- **Missing environmental assumptions** and no plan to monitor whether they still hold.
- **Requirement creep** without change control or impact analysis.
- **Weak traceability**, which makes certification, audits, and change impact assessment expensive.
- **Over-specification** that removes design freedom and increases cost.
- **Treating requirements as a one-time document** rather than a living, baselined asset.
- **Neglecting data and AI model requirements** (quality, drift, explainability) in analytics-driven systems.
- **Numbers taken from templates or examples rather than derived from analysis** of the actual process, hazards, and performance needs.

---

### Practical Checklist

1. Have all stakeholder categories, including maintainers, regulators, and adversary models, been identified?
2. Are needs captured in solution-neutral language, with rationale?
3. Is there a ConOps covering normal, degraded, emergency, maintenance, and cyber-incident scenarios?
4. Does each requirement follow a template and satisfy the quality characteristics (necessary, singular, unambiguous, verifiable)?
5. Are quantities derived from analysis, with units, conditions, and tolerances stated?
6. Are safety and security requirements derived from hazard and threat analysis and cross-checked for conflicts?
7. Are interfaces, timing budgets, data requirements, and environmental assumptions explicit?
8. Does every requirement have a source, a priority, an allocation, and a verification method?
9. Is bidirectional traceability maintained from need to test evidence?
10. Are baselines, change control, and impact analysis in place?

**Conclusion**

Stakeholder needs and requirements engineering translates diverse, sometimes conflicting expectations into a coherent, verifiable, and traceable specification that guides architecture, implementation, and assurance. In CPS and Industry 4.0, the discipline must integrate safety, security, real-time behavior, data and AI quality, interoperability, human factors, and sustainability across physical and digital domains and across the full life cycle. Effective practice combines rigorous stakeholder analysis, ConOps and scenario-based elicitation, disciplined requirement writing with templates such as EARS, model-based and formal techniques where risk warrants, explicit verification planning, and continuous change and traceability management.

**Related Topics**

- Model-Based Systems Engineering (MBSE) with SysML
- Hazard analysis and safety requirements (HAZOP, FMEA, STPA)
- Threat modeling and security requirements (IEC 62443, STRIDE)
- Verification and validation planning for CPS
- Interface management and interface control documents
- Formal specification with temporal logic and contract-based design
- Trade-off analysis and architecture evaluation
- Digital twin-supported requirements validation
- Requirements for AI-enabled and data-driven components
- Configuration and change management in CPS life cycles