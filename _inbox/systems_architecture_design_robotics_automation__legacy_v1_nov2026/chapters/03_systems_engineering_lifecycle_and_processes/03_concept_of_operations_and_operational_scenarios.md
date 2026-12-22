## Concept of Operations and Operational Scenarios


### Overview and Purpose

A **Concept of Operations (ConOps)** is a user-oriented document that describes the characteristics of a proposed system from the viewpoint of the people and organizations who will operate, use, maintain, and depend on it. It answers *what the system is expected to do, for whom, under what conditions, and why*, without prescribing *how* it is implemented. It is written in the problem domain (stakeholder language), not the solution domain (design language).

**Operational Scenarios** are structured narratives or models describing sequences of interactions between the system, its operators, and its environment that realize an operational capability. They make the ConOps concrete and testable.

In Robotics & Automation, a ConOps bridges the gap between a business need (e.g., "reduce order-fulfillment time by 30%") and the technical system requirements (e.g., "the AMR fleet shall sustain 1.5 m/s in mixed human-robot aisles").

**Key Points**

- The ConOps is a bridge between stakeholder needs and system requirements.
- It is written for a mixed audience: operators, maintainers, safety officers, customers, acquirers, and engineers.
- It captures operational context: environment, users, workflows, constraints, and modes.
- Scenarios provide the evidence trail from need to requirement to verification and validation.
- The ConOps should be baselined, version-controlled, and updated as understanding matures.

### Standards and Reference Frameworks

| Standard / Source | Relevance |
| --- | --- |
| ISO/IEC/IEEE 29148 | Requirements engineering; defines the ConOps as an information item and its relationship to stakeholder and system requirements |
| ISO/IEC/IEEE 15288 | System life cycle processes; Business or Mission Analysis and Stakeholder Needs and Requirements Definition processes |
| ANSI/AIAA G-043 | Guide for preparing operational concept documents |
| IEEE 1362 | Guide for ConOps documents (software-intensive systems) |
| INCOSE Systems Engineering Handbook | Guidance on operational concepts and scenarios |
| ISO 10218, ISO/TS 15066, ISO 3691-4, ANSI/RIA R15.08 | Robot and AMR safety standards that drive operational constraints |

Exact clause numbering and document editions vary; verify against the current edition of each standard.

### Position in the Systems Engineering Lifecycle

The ConOps is produced early, during concept and stakeholder-needs definition, and remains a reference through verification and validation.

```mermaid
flowchart LR
    A[Business / Mission Need] --> B[Stakeholder Identification]
    B --> C[Concept of Operations]
    C --> D[Operational Scenarios]
    D --> E[Stakeholder Requirements]
    E --> F[System Requirements]
    F --> G[Architecture and Design]
    G --> H[Verification]
    D --> I[Validation Test Cases]
    C --> I
    H --> J[Operational Acceptance]
    I --> J
```

**Key Points**

- Verification asks: "Did we build the system right?" (against requirements).
- Validation asks: "Did we build the right system?" (against the ConOps and scenarios).
- Operational scenarios are the primary source of validation test cases.

### ConOps Content Structure

A typical ConOps (adapted from IEEE 1362 and ISO/IEC/IEEE 29148 conventions) contains the following sections.

#### 1. Scope and Purpose

- System identification, name, and version
- Business or mission need statement
- Document purpose and intended audience
- Definitions, acronyms, and references

#### 2. Current System or Situation (As-Is)

- Existing processes, equipment, and workflows
- Known limitations, pain points, and costs
- Metrics baseline (throughput, downtime, error rates, injury rates)

#### 3. Justification for and Nature of Changes

- Drivers: labor scarcity, quality, safety, cost, scalability, regulatory pressure
- Prioritized needs and desired capabilities
- Assumptions and constraints (budget, schedule, facility, regulation, legacy systems)

#### 4. Concepts for the Proposed System (To-Be)

- Operational policies and constraints
- System description at the black-box level
- Modes and states of operation
- User classes and their roles
- Support environment (maintenance, logistics, training)

#### 5. Operational Scenarios

- Nominal, off-nominal, degraded, and emergency cases

#### 6. Impact Summary

- Operational, organizational, and safety impacts
- Workforce changes and training needs

#### 7. Analysis of the Proposed System

- Advantages, limitations, alternatives considered, and trade-offs

### Stakeholder Identification and Analysis

Stakeholders in robotics and automation systems extend well beyond direct operators.

| Stakeholder Class | Example Concerns |
| --- | --- |
| Operators | Ease of use, interface clarity, workload, trust in autonomy |
| Maintenance technicians | Access, diagnostics, mean time to repair, spare parts, lockout/tagout |
| Safety officers | Hazard control, risk assessment, compliance with standards |
| Production/logistics managers | Throughput, uptime, overall equipment effectiveness (OEE) |
| IT/OT and cybersecurity teams | Network segmentation, patching, authentication, data governance |
| Facility owners | Floor loading, power, layout changes, insurance |
| Regulators and certifiers | Conformance evidence, incident reporting |
| Bystanders and visitors | Predictable robot behavior, physical safety |
| Integration partners | Interfaces to WMS, MES, ERP, PLCs |

**Example: Stakeholder Needs Extraction**

| Stakeholder | Need Statement |
| --- | --- |
| Warehouse manager | "Fulfill 95% of orders within 2 hours of release." |
| Floor associate | "Robots must yield predictably so I can walk the aisle without stopping work." |
| Safety officer | "Any human entering a robot zone must cause safe slowdown or stop." |
| Maintenance lead | "Diagnose a failed robot without specialized tools within 15 minutes." |

### Operational Context and Environment

The ConOps must define the **operational environment** because robotic behavior is heavily environment-dependent.

- **Physical environment:** floor surface, gradients, lighting, temperature, dust, moisture, electromagnetic interference, GNSS availability
- **Human environment:** density, training level, PPE, movement patterns, shift schedules
- **Infrastructure environment:** Wi-Fi/5G coverage, power, charging, elevators, doors, conveyors
- **Information environment:** upstream and downstream systems, data formats, latency expectations
- **Regulatory environment:** applicable safety, privacy, and labor rules

A common technique is the **context diagram**, which shows the system as a single node and all external actors and interfaces around it.

```mermaid
flowchart TB
    subgraph External Actors
        OP[Operator]
        MT[Maintenance Technician]
        SO[Safety Officer]
        HUM[Bystander / Worker]
    end
    subgraph External Systems
        WMS[Warehouse Management System]
        FMS[Facility / Building Systems]
        CS[Cloud Analytics]
        CHG[Charging Infrastructure]
    end
    SYS((AMR Fleet System))
    OP -->|task orders, overrides| SYS
    SYS -->|status, alerts| OP
    MT -->|service actions| SYS
    SO -->|safety policy, audits| SYS
    HUM <-->|proximity interaction| SYS
    WMS -->|pick/transport jobs| SYS
    SYS -->|completion events| WMS
    FMS <-->|doors, elevators| SYS
    SYS -->|telemetry| CS
    SYS <-->|power| CHG
```

### Operational Modes and States

A ConOps should define the **modes of operation** as seen by users. Modes are high-level operational conditions; states are finer-grained internal conditions.

Typical modes for an autonomous mobile robot fleet:

- **Commissioning / Setup:** mapping, calibration, zone definition
- **Normal Autonomous Operation:** executing missions
- **Degraded Operation:** reduced speed, reduced payload, or partial sensor loss
- **Manual / Teleoperated:** operator control for recovery
- **Maintenance / Service:** safe-state with lockout, restricted motion
- **Emergency Stop / Safe State:** hazard-triggered halt
- **Shutdown / Storage:** powered-down or charging-idle

```mermaid
stateDiagram-v2
    [*] --> Commissioning
    Commissioning --> Idle: setup complete
    Idle --> Autonomous: mission assigned
    Autonomous --> Idle: mission complete
    Autonomous --> Degraded: fault detected (non-critical)
    Degraded --> Autonomous: fault cleared
    Degraded --> SafeStop: fault escalates
    Autonomous --> SafeStop: e-stop / hazard
    SafeStop --> Manual: operator recovery
    Manual --> Idle: recovery complete
    Idle --> Maintenance: service request
    Maintenance --> Idle: service complete
    Idle --> Shutdown: end of shift
    Shutdown --> [*]
```

**Key Points**

- Mode definitions drive requirements on transitions, permitted actions per mode, and required operator interactions.
- Every mode transition should be traceable to at least one scenario.

### Operational Scenarios in Detail

#### Definition and Categories

An operational scenario describes a specific sequence of events and interactions that demonstrates how the system fulfills a need under stated conditions.

| Category | Description | Example |
| --- | --- | --- |
| Nominal | Expected, normal use | Robot transports tote from pick station to packing |
| Alternate | Valid variations of normal use | Robot reroutes around a blocked aisle |
| Off-nominal / Exception | Faults, errors, unexpected conditions | Localization loss in a feature-poor corridor |
| Degraded | Continued operation with reduced capability | LiDAR partially occluded; robot slows |
| Emergency | Hazard response | Human enters protective zone; robot stops |
| Lifecycle | Non-mission phases | Commissioning, software update, decommissioning |
| Misuse / Abuse | Foreseeable improper use | Operator overrides safety zone; unauthorized network access |

#### Scenario Description Template

A consistent template keeps scenarios reviewable and traceable.



```
Scenario ID:        OS-012
Title:              Human enters robot aisle during autonomous transport
Category:           Emergency / Safety
Stakeholders:       Floor associate, Safety officer
Preconditions:      Robot in Autonomous mode, carrying payload, at cruise speed
Trigger:            Human detected within warning zone
Main Flow:
  1. System detects human in warning zone.
  2. System reduces speed and signals intent (light/audio).
  3. Human enters protective zone.
  4. System performs a protective stop.
  5. Human exits protective zone.
  6. System waits a configured hold time, then resumes or requests operator confirmation.
Alternate Flows:
  A1. Human stays in zone > 30 s: system notifies supervisor.
Exception Flows:
  E1. Detection sensor fault: system enters Safe Stop and raises alarm.
Postconditions:     Robot resumes mission or is in safe stop with alert logged
Performance Needs:  Stop distance within safety-rated limit; alert latency < 1 s
Related Needs:      N-004, N-011
Derived Requirements: (assigned during requirements analysis)
```

#### Scenario Development Process

```mermaid
flowchart TD
    A[Identify stakeholders and goals] --> B[Enumerate operational capabilities]
    B --> C[Identify contexts and modes]
    C --> D[Draft nominal scenarios]
    D --> E[Derive alternate and exception scenarios]
    E --> F[Add hazard and misuse scenarios]
    F --> G[Review with stakeholders]
    G --> H{Gaps or conflicts?}
    H -- Yes --> C
    H -- No --> I[Baseline scenarios]
    I --> J[Derive requirements and test cases]
```

#### Scenario Notations

Scenarios can be expressed in several forms; combine them for clarity.

- **Narrative prose:** accessible to non-technical stakeholders
- **Use case diagrams and descriptions (UML/SysML):** actor-goal structure
- **Sequence diagrams:** time-ordered interactions
- **Activity diagrams / swimlane diagrams:** workflows across actors
- **Storyboards:** visual walkthroughs
- **Operational views (DoDAF OV-1, OV-5, OV-6c, or MODAF/UAF equivalents):** in defense and large enterprise contexts
- **Given-When-Then (Gherkin-style):** directly executable in simulation or acceptance tests

**Example: Sequence Diagram for a Nominal Mission**

```mermaid
sequenceDiagram
    participant WMS
    participant Fleet as Fleet Manager
    participant AMR
    participant Door as Facility Door Controller
    participant Op as Operator
    WMS->>Fleet: Transport job (tote 4471, A3 to Pack-2)
    Fleet->>AMR: Assign mission and route
    AMR->>Fleet: Accept, ETA 3 min
    AMR->>Door: Request door open
    Door-->>AMR: Door open confirmed
    AMR->>AMR: Navigate and avoid obstacles
    AMR->>Fleet: Arrived at Pack-2
    Op->>AMR: Confirm tote handoff
    AMR->>Fleet: Mission complete
    Fleet->>WMS: Job complete event
```

**Example: Given-When-Then Scenario**

```gherkin
Scenario: Localization loss triggers safe recovery
  Given an AMR is executing a transport mission in Autonomous mode
  And the AMR is traveling in corridor C2 at 1.2 m/s
  When the localization confidence falls below the operational threshold
  Then the AMR shall stop within its defined safe stopping distance
  And the AMR shall notify the fleet manager with the fault code
  And the AMR shall wait for relocalization or operator assistance
```

### Scenario-Based Analysis Techniques

#### Scenario Coverage Matrix

Map scenarios against capabilities, modes, and stakeholders to reveal gaps.

| Scenario | Normal | Degraded | Emergency | Operator | Maintainer | Bystander |
| --- | --- | --- | --- | --- | --- | --- |
| OS-001 Mission execution | ✔ |  |  | ✔ |  |  |
| OS-007 Battery low return-to-charge | ✔ | ✔ |  | ✔ |  |  |
| OS-012 Human enters aisle |  |  | ✔ | ✔ |  | ✔ |
| OS-019 Sensor replacement |  |  |  |  | ✔ |  |

Blank rows or columns indicate missing scenarios or missing stakeholder coverage.

#### Hazard-Informed Scenarios

Integrate safety analysis so hazards become scenarios rather than afterthoughts.

- **Preliminary Hazard Analysis (PHA)** → emergency and misuse scenarios
- **FMEA** → off-nominal and degraded scenarios
- **STPA (System-Theoretic Process Analysis)** → unsafe control action scenarios, including human-automation interaction
- **HAZOP** → deviations from intended operation as scenario triggers

#### Human-Robot Interaction Considerations

- Operator workload and situational awareness
- Trust calibration and automation surprise
- Handover of control (autonomy ↔ manual)
- Intent communication (lights, sounds, displays)
- Training and skill-fade over long periods of nominal operation

#### Quantification with Operational Metrics

Scenarios should carry measurable parameters so they can be turned into requirements. Common examples:

$$\text{Availability} = \frac{\text{MTBF}}{\text{MTBF} + \text{MTTR}}$$



$$\text{OEE} = \text{Availability} \times \text{Performance} \times \text{Quality}$$



$$\text{Throughput} = \frac{\text{Completed missions}}{\text{Unit time}}$$

**Example:** If an AMR has MTBF = 400 h and MTTR = 2 h, then

$$A = \frac{400}{400 + 2} \approx 0.995$$

so a fleet-level availability need of 99% is plausible at the single-vehicle level, though fleet availability depends on redundancy, charging cycles, and traffic management. [Inference: actual fleet availability requires modeling of contention and maintenance policy.]

### From ConOps to Requirements

The transformation from operational content to requirements should be explicit and traceable.

```mermaid
flowchart LR
    N[Stakeholder Need] --> S[Operational Scenario]
    S --> SR[Stakeholder Requirement]
    SR --> SYS[System Requirement]
    SYS --> SUB[Subsystem Requirement]
    S --> VT[Validation Test Case]
    SYS --> VER[Verification Test Case]
```

**Example: Derivation**

| Level | Statement |
| --- | --- |
| Need | "Floor associates must be able to work safely near robots without stopping their work." |
| Scenario | OS-012: Human enters robot aisle during autonomous transport |
| Stakeholder Requirement | "The system shall not injure persons in shared aisles under nominal and single-fault conditions." |
| System Requirement | "The system shall detect a person within 5 m and reduce speed to ≤ 0.3 m/s within 500 ms of detection." *(values illustrative)* |
| Subsystem Requirement | "The perception subsystem shall report human detections at ≥ 20 Hz with latency ≤ 50 ms." *(illustrative)* |
| Validation Test | Simulated and physical trials of OS-012 with instrumented mannequins and trained participants |

**Key Points**

- Each requirement should trace back to a scenario or stakeholder need, and each scenario should trace forward to tests.
- Numeric values in requirements must come from analysis, standards, and risk assessment, not from convenience.

### Modeling ConOps and Scenarios with SysML

In model-based systems engineering (MBSE), the ConOps is often supported by SysML artifacts.

| SysML Diagram | ConOps/Scenario Use |
| --- | --- |
| Use Case Diagram | Actors and goals; system boundary |
| Activity Diagram | Operational workflows with swimlanes per actor |
| Sequence Diagram | Time-ordered scenario interactions |
| State Machine Diagram | Operational modes and transitions |
| Block Definition / Internal Block Diagram | Context and interface structure |
| Requirement Diagram | Traceability from scenarios to requirements |
| Parametric Diagram | Quantified operational constraints (e.g., throughput models) |

Benefits include consistency checking, automated traceability, and reuse of scenarios for simulation. SysML v2 introduces a textual notation and a revised metamodel; tool support and maturity vary, so verify against your toolchain.

### Simulation and Validation of Scenarios

Robotics scenarios lend themselves to simulation-based validation early in the lifecycle.

- **Discrete-event simulation** for fleet throughput and traffic contention
- **Physics-based simulation** (e.g., Gazebo, Isaac Sim, Webots) for perception and navigation behavior
- **Digital twins** for facility-specific rehearsal of layouts and traffic policies
- **Hardware-in-the-loop (HIL)** for safety function timing
- **Scenario description languages** such as OpenSCENARIO (originating in automotive) as a reference model for parameterized scenario definitions [Inference: direct applicability to indoor robotics varies and often requires adaptation]

**Example: Parameterized Scenario Definition (YAML)**

```yaml
scenario:
  id: OS-012
  title: Human enters robot aisle
  environment:
    map: warehouse_v3
    lighting_lux: 300
    floor: sealed_concrete
  actors:
    - type: amr
      speed_mps: 1.2
      payload_kg: 25
    - type: human
      entry_time_s: 12.0
      walking_speed_mps: 1.4
      approach_angle_deg: [0, 45, 90]
  variations:
    lighting_lux: [50, 300, 800]
    human_clothing: [hi_vis, dark, reflective]
  pass_criteria:
    min_separation_m: 0.5
    max_stop_time_s: 0.8
  disclaimers: "Thresholds illustrative; derive from risk assessment."
```

Parameter sweeps over such definitions produce coverage evidence and expose edge cases before physical trials.

### Worked Example: Autonomous Mobile Robot Fleet for Order Fulfillment

#### Need Statement

A distribution center wants to reduce order-cycle time and manual transport labor while maintaining a safe, mixed human-robot workspace.

#### Operational Capabilities (Excerpt)

1. Autonomously transport totes between storage, pick, and pack zones.
2. Coordinate traffic among multiple robots.
3. Interface with the Warehouse Management System (WMS) for job assignment.
4. Operate safely near people.
5. Recharge autonomously.
6. Support remote diagnostics and software updates.

#### Selected Scenarios

| ID | Title | Category |
| --- | --- | --- |
| OS-001 | Nominal tote transport | Nominal |
| OS-004 | Aisle blocked by pallet; reroute | Alternate |
| OS-007 | Low battery; return to charge mid-shift | Alternate |
| OS-009 | Wi-Fi dropout in zone B | Off-nominal |
| OS-012 | Human enters robot aisle | Emergency |
| OS-015 | Robot stuck; operator recovery | Off-nominal |
| OS-019 | Sensor replacement and recalibration | Lifecycle |
| OS-023 | Unauthorized access to fleet API | Misuse |

#### Expanded Scenario: OS-009 Wi-Fi Dropout

| Element | Description |
| --- | --- |
| Preconditions | Robot in Autonomous mode with active mission; network coverage lost |
| Trigger | Heartbeat to fleet manager missed beyond threshold |
| Main Flow | Robot continues to a safe local goal using on-board autonomy → completes or pauses mission per policy → attempts reconnection → reports status when restored |
| Constraints | Robot must not enter shared intersections without traffic arbitration; robot may need to hold in a designated safe bay |
| Postconditions | Mission resumed, reassigned, or aborted with log |
| Derived Requirement Themes | Local autonomy timeout, safe-hold policy, decentralized conflict avoidance, buffered telemetry |

This scenario reveals an architectural driver: if the system cannot tolerate connectivity loss, a centralized-only traffic design would be insufficient. The scenario thus influences architecture selection early.

### Common Pitfalls and Best Practices

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Writing the ConOps as a design specification | Premature solution lock-in | Keep to operational viewpoint; describe *what*, not *how* |
| Only nominal scenarios | Missing safety and resilience requirements | Systematically add off-nominal, degraded, and misuse cases |
| Ignoring maintainers and support roles | Poor serviceability | Include lifecycle scenarios (install, service, update, decommission) |
| Vague, unmeasurable scenario language | Untestable requirements | Attach measurable criteria and acceptance conditions |
| Single-author, no stakeholder review | Blind spots | Conduct walkthroughs with real operators and safety staff |
| Static document never updated | Drift from reality | Baseline, version-control, and manage change formally |
| Scenarios not linked to requirements or tests | Lost traceability | Maintain a traceability matrix or model-based links |
| Underestimating the environment | Field failures | Site surveys and data collection early |

**Best Practices**

- Involve end users from the beginning; observe real workflows (contextual inquiry).
- Use multiple representations (narrative plus diagram plus simulation).
- Prioritize scenarios by risk, frequency, and criticality.
- Review scenarios for consistency with modes, states, and interfaces.
- Reuse scenarios as acceptance and regression tests.
- Keep a glossary to avoid ambiguity.

### ConOps Review Checklist

- [ ] Is the operational need clearly stated and justified?
- [ ] Are all stakeholder classes identified and consulted?
- [ ] Is the system boundary and context explicit?
- [ ] Are operational modes and transitions defined?
- [ ] Are nominal, alternate, off-nominal, emergency, lifecycle, and misuse scenarios covered?
- [ ] Are environmental and regulatory constraints documented?
- [ ] Are measures of effectiveness defined?
- [ ] Are scenarios traceable to needs and forward to requirements and tests?
- [ ] Are assumptions and open issues listed with owners?
- [ ] Has the document been reviewed and baselined?

### Measures of Effectiveness and Performance

The ConOps should define how success will be judged operationally.

- **Measure of Effectiveness (MOE):** operational outcome from the stakeholder's viewpoint (e.g., order cycle time, injury rate, cost per pick)
- **Measure of Performance (MOP):** system characteristic supporting an MOE (e.g., navigation speed, localization accuracy)
- **Key Performance Parameter (KPP):** critical thresholds whose failure could jeopardize the program

| MOE | Supporting MOPs |
| --- | --- |
| Order-cycle time reduction | Mission completion time, fleet utilization, dispatch latency |
| Safe shared-space operation | Human detection range, stop distance, false-stop rate |
| Sustained availability | MTBF, MTTR, charging duty cycle |

Behavior and results depend on site conditions and implementation; targets should be validated by analysis and trial rather than assumed.

**Conclusion**

The Concept of Operations and its operational scenarios convert a business or mission need into a shared, testable understanding of how a robotic or automated system will be used in the real world. By defining stakeholders, context, modes, and a full spectrum of scenarios (including degraded, emergency, and misuse cases), engineers surface architectural drivers, safety needs, and integration constraints early, when they are cheapest to address. When scenarios are traced forward into requirements, architecture decisions, simulation, and validation tests, the ConOps becomes a living backbone of the systems engineering lifecycle rather than a shelf document.

**Related Topics**

- Stakeholder Needs and Requirements Definition
- Requirements Elicitation, Analysis, and Traceability
- Measures of Effectiveness, Performance, and Key Performance Parameters
- Model-Based Systems Engineering (SysML, UAF)
- Use Case Modeling and Activity Modeling
- Hazard Analysis Methods (PHA, FMEA, STPA, HAZOP)
- Human-Robot Interaction and Human Factors Engineering
- Operational Design Domain (ODD) Definition for Autonomous Systems
- System Validation, Acceptance Testing, and Operational Test and Evaluation
- Simulation, Digital Twins, and Scenario-Based Testing
- Architecture Trade Studies Driven by Operational Scenarios
- Interface Control and System Context Definition