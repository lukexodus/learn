## Technical Reviews and Milestone Gates


### Overview and Purpose

**Technical Reviews** are structured, evidence-based examinations of a system's requirements, design, plans, or product maturity, conducted by a team that includes independent expertise. **Milestone Gates** (also called decision gates, stage gates, or phase gates) are formal decision points in the life cycle at which an authority decides whether the program is ready to proceed, must rework, or should be redirected or terminated.

A technical review produces *technical findings* (is the design mature and sound?). A milestone gate produces a *management decision* (should we commit the next tranche of resources?). Reviews feed gates, but the two are distinct: a review can be held without a gate decision, and a gate decision should never be made without technical review evidence.

In Robotics & Automation, reviews and gates control risks that are expensive to fix late: safety architecture flaws, sensor and compute under-sizing, unrealistic cycle-time claims, interface mismatches between mechanical, electrical, and software teams, and certification gaps.

**Key Points**

- Reviews are **entry/exit-criteria driven** and **evidence based**, not calendar or slide-deck driven.
- Gates convert technical maturity into commitment decisions (funding, staffing, tooling, procurement).
- Reviews verify that the *baseline* for the next phase is complete, consistent, traceable, and feasible.
- Independent participation (people not responsible for the design) improves defect detection.
- Every review generates tracked action items, findings, and a decision record.

### Standards and Reference Frameworks

| Source | Relevance |
| --- | --- |
| ISO/IEC/IEEE 15288 | Life cycle processes; Project Assessment and Control, Decision Management, and Configuration Management |
| ISO/IEC/IEEE 24748-1 and -2 | Life cycle management guidance; stages and decision gates |
| IEEE 1028 | Software reviews and audits (management review, technical review, inspection, walkthrough, audit) |
| IEEE 1220 | Systems engineering process, including review usage |
| ISO/IEC/IEEE 12207 | Software life cycle processes, including joint reviews |
| INCOSE Systems Engineering Handbook | Technical reviews and audits guidance |
| NASA NPR 7123.1 and NASA Systems Engineering Handbook | Life cycle reviews (SRR, PDR, CDR, etc.) with entry/success criteria |
| US DoD Defense Acquisition System guidance, MIL-STD-1521 (historical) | Review and audit conventions |
| ISO 9001 | Design and development reviews, verification, and validation requirements |
| ISO 13849-1, IEC 61508, ISO 10218, ISO 3691-4 | Safety lifecycle and validation evidence expected at reviews |
| IEC 62443 | Security lifecycle checkpoints for industrial automation |

Naming, numbering, and required content vary by standard, organization, and industry. Verify against the current edition and the program's tailoring.

### Position in the Systems Engineering Lifecycle

Reviews are placed at maturity transitions between life cycle stages.

```mermaid
flowchart LR
    A[Concept Stage] -->|Gate 1| B[Development: Requirements and Architecture]
    B -->|Gate 2| C[Development: Design]
    C -->|Gate 3| D[Integration and Verification]
    D -->|Gate 4| E[Validation and Production Readiness]
    E -->|Gate 5| F[Utilization and Support]
    F -->|Gate 6| G[Retirement]
```

```mermaid
flowchart TD
    subgraph V_Model [Reviews Mapped to the V-Model]
        A[Mission Concept Review] --> B[System Requirements Review]
        B --> C[System Design Review / Preliminary Design Review]
        C --> D[Critical Design Review]
        D --> E[Build / Fabrication]
        E --> F[Test Readiness Review]
        F --> G[System Verification Review]
        G --> H[Production Readiness Review]
        H --> I[Operational Readiness Review]
    end
```

**Key Points**

- Early reviews focus on the **problem definition** (needs, requirements, concept).
- Middle reviews focus on **solution definition** (architecture, interfaces, detailed design).
- Late reviews focus on **evidence** (verification results, readiness for production and operation).

### Types of Reviews

| Type | Purpose | Formality | Typical Participants |
| --- | --- | --- | --- |
| Management review | Assess cost, schedule, risk, and resource status | High | Program management, sponsors |
| Technical review | Assess technical adequacy and maturity against criteria | High | Domain experts, independent reviewers |
| Inspection | Detect defects in a work product using defined roles and checklists | Highest for a work product | Author, moderator, inspectors, recorder |
| Walkthrough | Author guides peers through a product for feedback | Medium | Author and peers |
| Peer review | Colleague evaluation of a design or code | Low to medium | Peers |
| Audit | Independent conformance check against standards or contracts | High | Auditors independent of the project |
| Design review (ISO 9001 sense) | Evaluate ability to meet requirements and identify problems | High | Representatives of all concerned functions |
| Safety review | Assess hazard analysis, safety architecture, and evidence | High | Safety engineers, assessors |
| Security review | Threat model and control assessment | High | Security engineers |
| Post-implementation / lessons learned review | Capture knowledge after milestones or incidents | Medium | Project team |

### Standard Systems Engineering Technical Reviews

#### Overview of Common Reviews

| Review | Timing | Primary Question |
| --- | --- | --- |
| **Mission/Concept Review (MCR)** | Concept stage | Is the need valid and is there a credible concept? |
| **System Requirements Review (SRR)** | End of requirements definition | Are requirements complete, consistent, verifiable, and feasible? |
| **System Functional Review (SFR)** | After functional architecture | Is the functional baseline adequate and allocated correctly? |
| **Preliminary Design Review (PDR)** | End of preliminary design | Does the allocated baseline satisfy requirements with acceptable risk? |
| **Critical Design Review (CDR)** | End of detailed design | Is the design mature enough to begin fabrication and integration? |
| **Test Readiness Review (TRR)** | Before formal testing | Are test articles, procedures, tools, and facilities ready? |
| **System Verification Review (SVR) / Functional Configuration Audit (FCA)** | After verification | Does the system satisfy its requirements, with evidence? |
| **Production Readiness Review (PRR)** | Before production | Can the design be produced repeatably at required rate, quality, and cost? |
| **Physical Configuration Audit (PCA)** | Before product baseline | Does the as-built product match the documentation? |
| **Operational Readiness Review (ORR) / Acceptance Review** | Before deployment | Are the system, people, procedures, and support ready for operation? |
| **In-Service Review** | During operation | Is the system meeting operational needs and sustainment goals? |
| **Decommissioning/Disposal Review** | End of life | Are retirement and disposal safe, compliant, and complete? |

Naming and precise scope differ across NASA, DoD, and industrial practice. Some organizations merge or omit reviews (for example, combining SRR and SFR) as part of tailoring.

#### Review Content by Baseline

```mermaid
flowchart LR
    FB[Functional Baseline: Requirements and Functional Architecture] --> AB[Allocated Baseline: Subsystem Specs and Interfaces]
    AB --> DB[Design Baseline: Detailed Design]
    DB --> PB[Product Baseline: As-Built Configuration]
    FB -.->|SRR / SFR| FB
    AB -.->|PDR| AB
    DB -.->|CDR| DB
    PB -.->|PCA / FCA| PB
```

| Baseline | Contents (Typical) | Associated Reviews |
| --- | --- | --- |
| Functional | Approved system requirements, ConOps, functional architecture | SRR, SFR |
| Allocated | Subsystem requirements, allocation, interface specifications, preliminary design | PDR |
| Design | Detailed drawings, schematics, source code design, procedures | CDR |
| Product | Verified as-built configuration, manuals, test results | FCA, PCA, PRR |

### Review Content Guidance in Robotics and Automation

#### System Requirements Review (SRR)

- Stakeholder needs and Concept of Operations traced to system requirements
- Requirement quality: unambiguous, verifiable, feasible, and consistent
- Operational Design Domain (ODD) or operating envelope defined
- Preliminary hazard analysis and applicable standards identified
- Verification approach for each requirement
- Risk register and technology readiness assessment

#### Preliminary Design Review (PDR)

- Functional allocation and trade study results with sensitivity analysis
- Architecture (mechanical, electrical, software, safety, network)
- Interface definitions and interface control documents
- Budgets: mass, power, latency, accuracy, reliability, cost, with margins
- Safety concept: safety functions, required performance levels or SILs, architecture category
- Early simulation or prototype results retiring key risks (e.g., grasp reliability, docking accuracy, localization robustness)
- Verification and validation plan draft
- Make/buy decisions and supplier risk

#### Critical Design Review (CDR)

- Complete detailed design: CAD, schematics, wiring, PCB layouts, software design and code architecture
- Safety analysis results (FMEA, FTA, STPA) and safety function verification calculations
- Timing analysis, schedulability, and worst-case execution evidence
- Interface verification and simulation results
- Manufacturing, assembly, and test plans
- Cybersecurity design, threat model, and mitigations
- Configuration management, change control, and traceability completeness
- Test procedures and acceptance criteria for integration and verification

#### Test Readiness Review (TRR)

- Test articles configured and documented
- Test procedures reviewed, approved, and traceable to requirements
- Calibrated instrumentation and test facility safety approvals
- Simulation and hardware-in-the-loop environments validated
- Personnel trained; safety precautions and emergency procedures defined
- Entry criteria such as completed unit and integration testing

#### System Verification Review (SVR)

- Requirements verification matrix complete, with evidence and status
- Test, analysis, inspection, and demonstration results with deviations dispositioned
- Open problem reports and waivers assessed
- Safety validation evidence (stop times, protective field checks, force/pressure measurements) against applicable standards

#### Production and Operational Readiness Reviews

- Process capability, tooling, supplier quality, and end-of-line test
- Installation, commissioning, training, and maintenance procedures
- Spares, support equipment, and service organization readiness
- Regulatory or third-party certification status
- Operational procedures, including recovery and emergency handling
- Cybersecurity operational controls and update processes

### Entry and Exit (Success) Criteria

Reviews are governed by predefined criteria so that outcomes are objective.

| Element | Description |
| --- | --- |
| **Entry criteria** | Conditions that must be met before the review is held (e.g., documents baselined and distributed, prerequisite analyses complete, prior action items closed or dispositioned) |
| **Exit / success criteria** | Conditions that must be satisfied for the review to be considered passed (e.g., no open critical safety findings, requirement coverage above threshold, margins within policy) |
| **Evidence** | Artifacts demonstrating criteria satisfaction (models, test data, analyses, reports) |

**Example: PDR Criteria Excerpt**

| Criterion | Evidence | Status Threshold |
| --- | --- | --- |
| Requirements allocated with traceability | Traceability matrix | 100% of system requirements allocated |
| Interfaces defined | ICDs baselined | All critical interfaces baselined |
| Safety concept validated | PHA, preliminary PL/SIL determination, architecture review | No unresolved high-severity hazards without mitigation path |
| Latency budget closed | Timing model | Total ≤ allocation with defined margin |
| Key risks retired or mitigated | Risk register, prototype results | All high risks have approved mitigation and owners |

Thresholds are program-specific and illustrative here.

### Review Process

```mermaid
flowchart TD
    A[Plan review: scope, criteria, participants, schedule] --> B[Verify entry criteria met]
    B --> C[Distribute materials in advance]
    C --> D[Individual preparation and pre-review comments]
    D --> E[Conduct review meeting]
    E --> F[Record findings and action items]
    F --> G[Disposition: pass / conditional pass / fail]
    G --> H[Track action items to closure]
    H --> I[Update baselines and risk register]
    I --> J[Gate decision by decision authority]
```

#### Roles

| Role | Responsibility |
| --- | --- |
| Decision authority (gate owner) | Makes the go / no-go / rework decision |
| Review chair / moderator | Runs the review, enforces criteria, maintains focus |
| Presenter / author | Presents design and evidence |
| Reviewers / technical experts | Assess adequacy; raise findings |
| Independent reviewers | Provide impartial technical or safety judgment |
| Recorder / scribe | Captures findings, decisions, and action items |
| Stakeholder representatives | Represent operations, maintenance, safety, and customers |
| Configuration manager | Ensures baselines and documents are controlled |
| Quality/safety assessor | Evaluates process and standards compliance |

#### Finding Classification

| Category | Meaning | Typical Handling |
| --- | --- | --- |
| Critical / Major | Safety, requirement, or feasibility issue that blocks progress | Must be resolved before the gate is passed |
| Moderate | Significant risk or deficiency | Resolved on a defined schedule with owner |
| Minor | Improvement or clarification | Tracked; resolved as resources permit |
| Observation | Non-binding advice | Recorded for consideration |

Each finding needs an ID, description, requirement or criterion reference, owner, due date, and closure evidence.

### Gate Decisions and Outcomes

| Outcome | Meaning | Consequence |
| --- | --- | --- |
| **Go / Pass** | Criteria met; risks acceptable | Proceed to the next stage; release resources |
| **Conditional Go** | Minor gaps with defined closure plan | Proceed with tracked conditions and possible re-check |
| **Recycle / Rework** | Significant deficiencies | Return to prior activities; reschedule review |
| **Hold** | Awaiting external input (funding, supplier, regulation) | Pause with defined restart conditions |
| **Redirect / Descope** | Objectives or concept changed | Re-plan scope, requirements, or approach |
| **Kill / Terminate** | Need, feasibility, or value no longer supports investment | Stop and capture lessons learned |

```mermaid
flowchart LR
    R[Review Evidence and Findings] --> D{Gate Decision}
    D -->|Go| N[Next Stage]
    D -->|Conditional Go| C[Next Stage with Tracked Conditions]
    D -->|Recycle| P[Rework Prior Stage]
    D -->|Hold| H[Pause until Conditions Met]
    D -->|Kill| K[Terminate and Record Lessons Learned]
    C --> V[Verify Condition Closure]
    V --> N
```

**Key Points**

- A conditional go should have explicit closure dates and an owner; conditions left open indefinitely erode gate discipline.
- The gate decision should consider technical readiness, cost, schedule, risk, business value, and strategic alignment.
- Decisions and rationale must be recorded.

### Quantitative Aids for Review and Gate Decisions

#### Requirements and Verification Coverage

$$\text{Requirements Coverage} = \frac{N_{\text{requirements traced to design}}}{N_{\text{total requirements}}} \times 100\%$$



$$\text{Verification Closure} = \frac{N_{\text{requirements with accepted evidence}}}{N_{\text{total requirements}}} \times 100\%$$

#### Design Maturity Indicators

| Indicator | Description |
| --- | --- |
| Requirements volatility | Rate of change of baselined requirements over time |
| Interface maturity | Fraction of interfaces baselined and verified |
| Drawing/model release rate | Percentage of design artifacts released versus planned |
| TBD/TBR count | Number of "to be determined/resolved" items remaining |
| Open finding aging | Time open by severity |
| Margin status | Remaining mass, power, latency, and error margins |
| Defect trend | Discovery and closure rates over time |

**Example: Margin Tracking**

$$\text{Margin}(\%) = \frac{\text{Allocation} - \text{Current Best Estimate}}{\text{Allocation}} \times 100\%$$

If a latency allocation is 200 ms and the current best estimate is 170 ms, then

$$\text{Margin} = \frac{200 - 170}{200} \times 100\% = 15\%$$

Programs often require larger margins early in development and permit smaller margins later as estimates mature. Actual thresholds are set by organizational policy and are illustrative here.

#### Risk Exposure

$$\text{Risk Exposure} = P \times C$$

where $P$ is probability of occurrence and $C$ is the consequence magnitude. Gate criteria commonly require that high-exposure risks have approved mitigation plans and owners rather than being zero.

#### Earned Value Indicators (for Management Reviews)

$$CPI = \frac{EV}{AC}, \qquad SPI = \frac{EV}{PV}$$

where $EV$ is earned value, $AC$ is actual cost, and $PV$ is planned value. Values below 1.0 indicate cost overrun or schedule slip, respectively. Technical maturity should be assessed alongside these indicators; good cost and schedule numbers do not by themselves prove technical readiness.

#### Defect Removal Effectiveness

$$DRE = \frac{D_{\text{found in phase}}}{D_{\text{found in phase}} + D_{\text{escaped to later phases}}}$$

DRE informs whether inspections and reviews are catching defects early. It can only be computed retrospectively.

### Inspection and Peer Review Techniques

Formal inspections (Fagan-style and derivatives) apply to requirements, models, code, and test procedures.

| Step | Activity |
| --- | --- |
| Planning | Select work product, participants, checklists |
| Overview (optional) | Author gives context |
| Individual preparation | Inspectors study the product against checklists |
| Inspection meeting | Log defects; do not solve them in the meeting |
| Rework | Author corrects defects |
| Follow-up | Moderator verifies fixes |

**Example: Requirement Inspection Checklist**

- [ ] Is each requirement a single, atomic statement?
- [ ] Is it verifiable, with a stated method (test, analysis, inspection, demonstration)?
- [ ] Are quantities specified with units, tolerances, and conditions?
- [ ] Is there a traceable parent need?
- [ ] Is it free of implementation bias unless intentionally constrained?
- [ ] Is it consistent with other requirements and interfaces?
- [ ] Are ambiguous words (fast, robust, adequate, user-friendly) eliminated or quantified?

**Example: Robot Software Design Review Checklist Excerpt**

- [ ] Are real-time tasks separated from non-real-time tasks with defined priorities and deadlines?
- [ ] Is worst-case execution time analyzed for safety-relevant functions?
- [ ] Are watchdogs, timeouts, and fault reactions defined for every critical interface?
- [ ] Is behavior defined for sensor dropout, communication loss, and localization failure?
- [ ] Are mode transitions complete and free of unreachable or unsafe states?
- [ ] Is logging sufficient for post-incident reconstruction?

### Safety and Certification Reviews

Robotics and automation systems require safety evidence at defined maturity points.

```mermaid
flowchart LR
    A[Hazard Identification and Risk Assessment] --> B[Safety Requirements]
    B --> C[Safety Architecture Design]
    C --> D[Safety Function Verification]
    D --> E[Safety Validation]
    E --> F[Safety Case / Technical File]
    A -.->|Review| RA[Safety Concept Review]
    C -.->|Review| RB[Safety Design Review]
    E -.->|Review| RC[Safety Validation Review]
```

| Safety Review Item | Evidence Expected |
| --- | --- |
| Risk assessment (e.g., ISO 12100 method) | Hazard list, severity/exposure/avoidance assessment, risk reduction measures |
| Required performance level / SIL | Determination rationale (e.g., ISO 13849-1 risk graph, IEC 62061/61508 methods) |
| Safety architecture | Category/architecture, redundancy, diagnostics, common cause failure assessment |
| Quantitative verification | $MTTF_d$, $DC_{avg}$, PFH or PFD calculations as applicable |
| Safety function validation | Stop time and distance measurements, protective field verification, force/pressure measurements |
| Software safety | Coding standards, static analysis, test coverage, independence of safety software |
| Change impact | Re-assessment triggers for modifications |

Independent assessment (internal or third-party) is often needed for higher integrity levels and for regulated markets. Requirements depend on jurisdiction, machine type, and applicable directives or regulations, so verify with current legal and standards sources.

### Review Tailoring

Not every program needs every review at full formality. Tailoring factors include:

| Factor | Effect on Review Approach |
| --- | --- |
| System complexity and novelty | Higher complexity leads to more and deeper reviews |
| Safety criticality | Formal, independent safety reviews at each maturity point |
| Cost and schedule scale | Smaller programs may combine reviews |
| Development approach | Agile and iterative programs use incremental reviews and frequent demonstrations |
| Supplier involvement | Supplier design reviews and flow-down of criteria |
| Product vs. one-off system | Product programs add production and market readiness gates |
| Regulatory environment | Mandatory certification checkpoints |

#### Reviews in Agile and Hybrid Development

Agile robotics programs (common in software-heavy stacks) typically adopt:

- **Sprint reviews and demos** for continuous stakeholder feedback
- **Increment/release readiness reviews** aligned to integration milestones
- **Continuous integration and simulation gates** (automated tests as exit criteria)
- **Architecture and safety reviews at planned checkpoints**, since these cannot be deferred to the end
- **Hybrid stage gates** wrapping iterations, with gate criteria focused on evidence and risk rather than document volume

```mermaid
flowchart TD
    subgraph Gate_N [Stage Gate Envelope]
        S1[Sprint 1 Demo] --> S2[Sprint 2 Demo] --> S3[Sprint 3 Demo]
        S3 --> IR[Increment Review with Evidence Package]
    end
    IR --> GD{Gate Decision}
    GD -->|Go| Next[Next Increment / Stage]
    GD -->|Rework| Gate_N
```

### Automated and Continuous Review Gates

Modern robotics engineering pipelines embed gate-like checks into continuous integration and delivery.

| Automated Gate | Example Checks |
| --- | --- |
| Static analysis | Coding standard conformance, memory safety, complexity |
| Unit and integration tests | Pass rate, coverage thresholds |
| Simulation regression | Scenario suites (nominal, degraded, emergency) with pass criteria |
| Timing regression | Worst-case latency and jitter within budget |
| Model consistency checks | SysML/requirements traceability completeness |
| Security scans | Dependency vulnerabilities, secrets detection |
| Hardware-in-the-loop tests | Safety function timing and fault injection |

**Example: Pipeline Gate Definition (YAML Sketch)**

```yaml
gate: integration_readiness
required_checks:
  - static_analysis: { max_critical_findings: 0 }
  - unit_tests: { min_pass_rate: 1.0, min_coverage: 0.80 }
  - simulation_suite:
      scenarios: [nominal_transport, blocked_aisle, human_intrusion, wifi_dropout]
      pass_rate: 1.0
  - timing_regression: { max_safety_chain_latency_ms: 200 }
  - traceability: { orphan_requirements: 0 }
manual_approvals:
  - safety_engineer
  - systems_architect
notes: "Thresholds illustrative; derive from program requirements and risk assessment."
```

Automated gates supplement, but do not replace, human technical judgment, particularly for architecture, safety cases, and residual risk acceptance.

### Configuration Management and Baseline Control

Each successful review typically establishes or updates a **baseline**, a formally approved set of artifacts that can be changed only through change control.

| Activity | Purpose |
| --- | --- |
| Baseline identification | Define which artifacts and versions constitute the baseline |
| Change control (change control board) | Evaluate proposed changes for impact on cost, schedule, safety, and interfaces |
| Status accounting | Record baseline and change status |
| Audits (FCA, PCA) | Verify that the product matches documentation and requirements |
| Traceability maintenance | Keep requirements, design, tests, and evidence linked |

```mermaid
flowchart LR
    RV[Successful Review] --> BL[Baseline Established]
    BL --> CR[Change Request]
    CR --> IA[Impact Analysis]
    IA --> CCB{Change Control Board}
    CCB -->|Approve| UB[Updated Baseline]
    CCB -->|Reject| BL
    UB --> RT[Retest / Re-review as Needed]
```

### Worked Example: PDR for an Autonomous Mobile Robot Fleet

#### Context

An AMR fleet for warehouse tote transport in mixed human-robot aisles approaches its Preliminary Design Review.

#### Entry Criteria Check

| Entry Criterion | Status |
| --- | --- |
| System requirements baselined | Complete |
| Trade studies documented (control architecture, navigation sensors) | Complete |
| ICDs for fleet manager, safety controller, and drive interfaces drafted | Complete |
| Preliminary hazard analysis complete | Complete |
| Simulation model of traffic and obstacle response available | Complete |
| Review package distributed 10 working days before review | Complete |

#### Evidence Presented

- Architecture: safety-rated 2D LiDAR and safety controller for protective stop; navigation computer for perception and planning; distributed local autonomy for network loss.
- Latency budget: sensing 60 ms, safety logic 20 ms, drive command 20 ms, braking onset 100 ms; total 200 ms (illustrative), with a current best estimate of 185 ms.
- Simulation results: 500 randomized human-intrusion scenarios run in simulation with parameter sweeps (lighting, approach angle, speed); no separation violations under the modeled assumptions.
- Reliability: preliminary allocation of failure rates with an initial availability estimate.
- Risks: localization robustness in a feature-poor corridor; Wi-Fi coverage gaps.

#### Findings

| ID | Finding | Severity | Owner | Action |
| --- | --- | --- | --- | --- |
| PDR-001 | Braking onset measured on a bench prototype exceeds 100 ms allocation at full payload | Major | Mechanical lead | Redesign brake or renegotiate budget; retest |
| PDR-002 | Traceability missing for 6 derived requirements from the safety architecture | Moderate | Systems engineer | Update traceability matrix |
| PDR-003 | Wi-Fi dropout scenario not simulated for multi-robot intersections | Moderate | Navigation lead | Add scenario and re-run |
| PDR-004 | Interface ICD for door controller lacks fault behavior | Minor | Integration lead | Add timeout and default state |

#### Latency Margin Recalculation

With braking onset revised to 130 ms based on measurement, the total becomes

$$T_{\text{response}} = 60 + 20 + 20 + 130 = 230\ \text{ms}$$

which exceeds the 200 ms allocation by 30 ms. The margin is now

$$\text{Margin} = \frac{200 - 230}{200} \times 100\% = -15\%$$

The team must either redesign the brake, reduce maximum speed, or enlarge the protective field, then re-verify against safety requirements.

#### Gate Decision

**Conditional Go with a hold on procurement of long-lead brake components:** the decision authority approves continuing detailed design of unaffected subsystems while requiring PDR-001 closure evidence (redesigned brake test or approved budget re-allocation with updated stopping-distance analysis) before releasing the brake supplier purchase order. A delta review is scheduled to confirm closure.

This example shows how a review turns measured evidence into a bounded, risk-aware gate decision instead of a binary pass or fail.

### Metrics for Review Effectiveness

| Metric | Insight |
| --- | --- |
| Findings per review by severity | Depth and quality of review; trend over time |
| Finding closure time | Responsiveness and action item discipline |
| Escaped defects (found after the review that should have been found) | Review effectiveness |
| Percentage of gate decisions with conditions | Gate rigor and risk posture |
| Rework caused by late findings | Cost of missed early detection |
| Review preparation time versus defects found | Efficiency of the review process |

Metrics should inform process improvement, not be used to punish reviewers or authors, since punitive use discourages honest findings.

### Common Pitfalls and Best Practices

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Reviews treated as presentations rather than examinations | Superficial assessment | Require evidence and prior-distributed materials; focus on findings |
| Schedule-driven gates ("pass because it's the date") | Immature designs advance | Use entry/exit criteria; empower decision authority to say no |
| Lack of independent reviewers | Blind spots, groupthink | Include independent technical and safety experts |
| Reviewing too late | Costly rework | Place reviews at maturity transitions and use incremental peer reviews |
| Too many attendees, too little preparation | Unproductive meetings | Limit participants to needed roles; require pre-review comments |
| Undefined criteria | Subjective outcomes | Predefine and publish success criteria |
| Findings without owners or dates | No closure | Track actions in a controlled system with aging reports |
| Ignoring safety and security until late reviews | Fundamental redesign | Embed safety and security checkpoints from SRR onward |
| Skipping interface and integration content | Integration failures | Make interface maturity an explicit gate criterion |
| Approving conditions with no follow-up | Erosion of gate authority | Verify condition closure before the next commitment |
| Overreliance on document volume | Hidden technical gaps | Focus on models, analysis results, test data, and demonstrations |
| Not updating baselines after review | Divergent understanding | Tie review closure to baseline and traceability updates |
| Confusing management status with technical maturity | False confidence | Assess technical evidence independently of cost and schedule indicators |

**Best Practices**

- Publish review plans, criteria, and evidence expectations well before the review.
- Separate the technical review outcome from the business decision, but present both to the decision authority.
- Use risk-based depth: spend review time on safety-critical, novel, and high-uncertainty elements.
- Require quantitative evidence (simulation results, test data, margins) rather than assertions.
- Involve operations, maintenance, and safety representatives as well as design engineers.
- Keep a living decision log so that rationale is retrievable.
- Feed lessons learned into templates, checklists, and criteria for later programs.
- Retain the ability to terminate or redirect; gates lose value if every project always passes.

### Technical Review and Gate Readiness Checklist

- [ ] Are review scope, objectives, and decision authority defined?
- [ ] Are entry and exit criteria documented and agreed before the review?
- [ ] Are evidence packages complete, controlled, and distributed in advance?
- [ ] Are independent technical and safety reviewers included?
- [ ] Are findings classified, owned, dated, and tracked to closure?
- [ ] Are quantitative indicators (coverage, margins, risk exposure, open findings) presented?
- [ ] Are safety, security, and human factors items reviewed at appropriate depth?
- [ ] Is the baseline updated and under configuration control after the review?
- [ ] Is the gate decision and its rationale recorded, including conditions and closure dates?
- [ ] Are lessons learned captured for process improvement?

**Conclusion**

Technical reviews and milestone gates provide the governance framework that keeps a robotics or automation program honest about its maturity. Reviews examine requirements, architecture, design, and verification evidence against predefined criteria, while gates convert those findings into resource and direction decisions. When entry and exit criteria are explicit, evidence is quantitative, independent expertise is engaged, and findings are tracked to closure through configuration-controlled baselines, reviews detect problems while they are still inexpensive to fix. Tailoring the formality to system risk and development approach, including automated pipeline gates in software-intensive projects, preserves rigor without unnecessary overhead, and the resulting decision records provide a durable rationale for certification, audits, and future programs.

**Related Topics**

- Configuration Management and Baseline Control
- Verification and Validation Planning
- Requirements Verification Matrix and Traceability
- Risk Management and Risk Registers
- Safety Case Development and Independent Safety Assessment
- Formal Inspections and Peer Review Techniques
- Technology and Integration Readiness Levels
- Change Control Boards and Engineering Change Management
- Earned Value Management and Technical Performance Measurement
- Continuous Integration, Simulation, and Automated Quality Gates
- Test Readiness and Acceptance Testing
- Lessons Learned and Continuous Process Improvement