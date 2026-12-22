## Stakeholder Identification and Analysis


A **stakeholder** is any individual, group, or organization that can affect, is affected by, or perceives itself to be affected by a system and its development. **Stakeholder identification** is the systematic discovery of these parties. **Stakeholder analysis** characterizes each one: their interests, influence, needs, constraints, and attitude toward the project, so that requirements can be elicited from the right people, conflicts can be resolved deliberately, and communication effort can be allocated sensibly.

In robotics and automation, the stakeholder landscape is wider and more consequential than in most software domains. A robotic cell or mobile fleet is a physical system that shares space with people, interfaces with legacy machinery and enterprise software, and falls under safety regulations, labor agreements, and insurance conditions. Stakeholders who never touch the software (a safety inspector, a union representative, a maintenance technician working nights) can veto a deployment or expose the project to injury and liability. Missing one of them typically surfaces late, as a rework, a failed safety audit, or an operator workaround that defeats a safety function.

Regulatory names, standard numbers, and legal obligations vary by jurisdiction, product type, and time. Verify current requirements for your market and domain.

### Foundations

**Key Points**

- **Requirements are stakeholder-derived**: a requirement without a traceable source stakeholder cannot be validated, prioritized, or defended.
- **Stakeholder versus user**: users are one subset. Many stakeholders (regulators, insurers, neighbors of a facility, IT security) never use the system.
- **Direct versus indirect**: direct stakeholders interact with the system; indirect stakeholders are affected by its outputs or existence.
- **Legitimacy of interest**: a stakeholder may have a legitimate interest (safety of a bystander) without any organizational power to enforce it. Analysis must surface such voices deliberately.
- **Stakeholder landscapes change**: they evolve across the lifecycle (development, commissioning, operation, maintenance, decommissioning), so identification is iterative.
- **Stakeholder needs are not requirements**: needs are statements of goals and concerns; requirements are the engineered, verifiable response to them.

#### Where This Activity Fits

```mermaid
flowchart LR
    A[Project Vision and Scope] --> B[Stakeholder Identification]
    B --> C[Stakeholder Analysis<br/>interest, influence, attitude]
    C --> D[Engagement Planning]
    D --> E[Elicitation<br/>interviews, observation, workshops]
    E --> F[Requirements Specification]
    F --> G[Validation and Negotiation]
    G -->|new parties or changed roles| B
```

### Stakeholder Categories in Robotics and Automation

| Category | Typical members | Primary concerns |
| --- | --- | --- |
| **Operators and end users** | Line operators, warehouse pickers, surgeons, farm workers, remote teleoperators | Usability, workload, trust, ability to intervene, job impact |
| **Maintenance and service** | Maintenance technicians, field engineers, integrators | Access, diagnostics, spare parts, lockout/tagout, mean time to repair |
| **Customer and sponsor** | Plant manager, operations director, procurement, product owner | Throughput, cost, return on investment, delivery date, uptime |
| **Safety and risk** | Safety officer, functional-safety engineer, insurer, occupational health representative | Hazard control, residual risk, incident liability, audit evidence |
| **Regulators and certifiers** | Notified bodies, occupational safety authorities, aviation or medical device regulators, standards committees | Conformity, documentation, traceability, reporting duties |
| **Development organization** | Software, mechanical, electrical, controls, perception, and test engineers; UX designers; project management | Feasibility, interface clarity, schedule, technical debt |
| **Systems and IT** | Enterprise IT, OT/network engineers, cybersecurity, data protection officers | Network segmentation, patching, identity, data retention, privacy |
| **Interfacing systems owners** | Owners of PLCs, MES/ERP/WMS, conveyors, elevators, fire alarms, other robots | Protocol compatibility, timing, fault propagation |
| **Workforce representatives** | Unions, works councils, HR | Job security, retraining, monitoring and surveillance concerns |
| **Bystanders and public** | Visitors, patients, pedestrians, neighbors, delivery staff | Physical safety, noise, privacy (cameras, LiDAR), accessibility |
| **Supply chain** | Component suppliers, cloud providers, software vendors, contract manufacturers | Interface specifications, lifecycle and obsolescence, licensing |
| **Business and legal** | Finance, legal counsel, marketing, sales, insurers | Liability, IP, warranty terms, pricing, market positioning |
| **Environment and community** | Environmental agencies, sustainability officers, local government | Energy use, waste, emissions, permits |
| **Future stakeholders** | Successor maintainers, decommissioning crews, auditors years later | Documentation, recoverability, safe disposal |

#### Stakeholders Easy to Overlook

- **Night-shift and weekend staff**, whose procedures differ from day-shift practice.
- **Cleaning and facilities crews**, who enter robot workspaces in ways engineers do not plan for.
- **Emergency responders**, who need to stop, isolate, or safely approach the system.
- **Training and onboarding staff**, who inherit the system's complexity.
- **Adjacent-process staff**, whose work changes when material flow or timing changes.
- **Negative stakeholders**: parties who gain from project failure or resist it (for example, a team whose role is being automated). They are not necessarily adversaries, but ignoring their concerns produces sabotage-by-neglect.
- **Vulnerable and atypical users**: people with disabilities, elderly users in care robotics, children in educational robots, non-native speakers.

### Identification Techniques

No single method is complete; combine several.

| Technique | How it works | Strengths | Limitations |
| --- | --- | --- | --- |
| **Checklist and taxonomy review** | Walk a category list (such as the table above) against the project | Fast, systematic, catches classes of stakeholders | Generic; misses project-specific parties |
| **Onion model** | Concentric rings from the system core outward: the system, direct users, the wider operating organization, the wider environment | Shows proximity and interaction structure | Can understate distant but powerful parties |
| **Context diagram** | Draw the system boundary and every external actor and interface | Reveals interfacing systems and physical actors | Focuses on interactions, not on affected parties |
| **Process and workflow mapping** | Trace the end-to-end material and information flow, listing who touches each step | Finds indirect and adjacent stakeholders | Requires access to real operations |
| **Snowballing** | Ask each identified stakeholder, "Who else should we talk to? Who disagrees?" | Finds hidden and informal stakeholders | Biased toward the interviewee's social network |
| **Organizational chart and contract review** | Inspect org charts, service agreements, permits, and insurance conditions | Finds formal roles and obligations | Misses informal influence |
| **Regulatory and standards scan** | Enumerate applicable directives, standards, and their mandated roles | Surfaces compliance stakeholders | Requires domain expertise |
| **Hazard-driven identification** | For each identified hazard, list who could be harmed or must control it | Ties stakeholders to risk directly | Depends on hazard analysis quality |
| **Lifecycle walk-through** | Step through development, transport, installation, commissioning, operation, maintenance, decommissioning | Reveals phase-specific stakeholders | Time-consuming |
| **Observation and site visits** | Watch the operating environment (contextual inquiry) | Exposes real behavior and unlisted roles | Access and scheduling constraints |
| **Historical review** | Study incident reports, prior projects, and change requests | Finds recurring stakeholder conflicts | Limited for novel systems |

#### Onion Model Example (Mobile Manipulation Cell in a Warehouse)

```mermaid
flowchart TD
    subgraph Core[Ring 1: The System]
        S[Mobile manipulator + fleet manager]
    end
    subgraph R2[Ring 2: Direct Interaction]
        O[Operators]
        M[Maintenance technicians]
        T[Remote supervisors]
    end
    subgraph R3[Ring 3: Operating Organization]
        P[Plant manager]
        IT[IT and OT security]
        SO[Safety officer]
        WMS[WMS owner]
    end
    subgraph R4[Ring 4: Wider Environment]
        REG[Regulators and certifiers]
        INS[Insurer]
        UN[Union or works council]
        VIS[Visitors and contractors]
        SUP[Component suppliers]
    end
    S --- O
    S --- M
    S --- T
    O --- P
    M --- SO
    T --- IT
    P --- REG
    SO --- INS
```

#### A Practical Identification Workflow

1. **Bound the project**: write a one-paragraph scope covering the system, its site, and its lifecycle phases in scope.
2. **Draw the context diagram** with all actors, systems, and physical interfaces.
3. **Apply the checklist** (the category table) to spot classes of stakeholders not yet named.
4. **Map the process** the system participates in, marking every human and system touchpoint.
5. **Run a hazard-driven pass**: for each preliminary hazard, name who could be harmed and who is accountable.
6. **Snowball**: interview two or three initial contacts and ask for referrals, including known critics.
7. **Record in a register** (see below) with a named individual or role, not just a department.
8. **Review at every milestone** and after any change to scope, site, or regulation.

### Stakeholder Register

The register is the central artifact. Keep it in version control alongside requirements so entries are traceable.

| Field | Description |
| --- | --- |
| ID | Stable identifier (for example `SH-014`) |
| Name / role | Person or role holder; also a backup contact |
| Organization / unit | Department or company |
| Category | From the taxonomy |
| Lifecycle phases | Phases where this stakeholder is relevant |
| Interests and concerns | What they want and what they fear |
| Influence | Ability to shape or block the project (for example 1 to 5) |
| Interest / impact | Degree the project affects them (for example 1 to 5) |
| Attitude | Supportive, neutral, skeptical, opposed |
| Knowledge level | Domain and technical familiarity |
| Constraints | Availability, language, accessibility needs, confidentiality |
| Engagement strategy | How and how often to involve |
| Elicitation method | Interview, workshop, observation, questionnaire |
| Owner | Team member responsible for the relationship |
| Last reviewed | Date |

**Example register entry (YAML)**

```yaml
- id: SH-014
  role: Site safety officer
  organization: Operations / EHS
  category: safety_and_risk
  lifecycle_phases: [design, commissioning, operation, decommissioning]
  interests:
    - Zero recordable injuries in shared workspaces
    - Auditable evidence of safety function validation
  concerns:
    - Speed and separation monitoring performance in narrow aisles
    - Operator bypass of light curtains during changeovers
  influence: 5
  impact: 4
  attitude: skeptical
  engagement:
    strategy: manage_closely
    cadence: bi-weekly design review, plus veto at commissioning gate
    methods: [workshop, hazard_review, site_walkthrough]
  constraints:
    availability: Tue/Thu mornings
  owner: systems_engineering_lead
  last_reviewed: 2026-09-30
```

Register content about named individuals may be personal data. Apply your organization's data-protection rules (for example limiting access and retention) [verify applicable privacy regulation].

### Analysis Techniques

#### Power/Interest Grid (Mendelow)

Plot stakeholders on two axes, then choose an engagement posture per quadrant.

```mermaid
quadrantChart
    title Power / Interest Grid
    x-axis Low Interest --> High Interest
    y-axis Low Power --> High Power
    quadrant-1 Manage Closely
    quadrant-2 Keep Satisfied
    quadrant-3 Monitor
    quadrant-4 Keep Informed
    Plant Manager: [0.8, 0.85]
    Safety Officer: [0.9, 0.9]
    Regulator: [0.4, 0.9]
    Insurer: [0.3, 0.75]
    Operators: [0.9, 0.35]
    Maintenance: [0.8, 0.3]
    IT Security: [0.55, 0.6]
    Visitors: [0.15, 0.1]
```

| Quadrant | Posture | Example actions |
| --- | --- | --- |
| High power, high interest | **Manage closely** | Co-design, frequent reviews, joint decisions |
| High power, low interest | **Keep satisfied** | Concise briefings, early gate reviews, avoid surprises |
| Low power, high interest | **Keep informed** | Demos, training previews, feedback channels |
| Low power, low interest | **Monitor** | Periodic updates, watch for changes in position |

**Caution**: low power does not mean low moral or safety weight. Operators and bystanders sit in "keep informed" on a pure power/interest grid, yet their needs generate many of the highest-priority safety and usability requirements. Supplement the grid with an **impact on harm** dimension so that vulnerable parties are not deprioritized by construction.

#### Salience Model (Mitchell, Agle, Wood)

Classify stakeholders by three attributes:

- **Power**: ability to impose will.
- **Legitimacy**: the appropriateness of their claim.
- **Urgency**: time-sensitivity and criticality of their claim.

| Attributes present | Class | Implication |
| --- | --- | --- |
| One | Dormant (power), Discretionary (legitimacy), Demanding (urgency) | Low attention unless attributes change |
| Two | Dominant, Dependent, Dangerous | Elevated attention |
| All three | **Definitive** | Highest priority |

The model highlights stakeholders whose claims are legitimate and urgent but who lack power (for example a bystander population exposed to a hazard), which are the "dependent" class needing an advocate inside the project.

#### RACI for Requirements Decisions

| Activity | Responsible | Accountable | Consulted | Informed |
| --- | --- | --- | --- | --- |
| Define safety functions | Functional-safety engineer | Safety lead | Operators, maintenance, integrator | Project manager |
| Approve operator interface | UX lead | Product owner | Operators, training staff | Regulators (if relevant) |
| Approve network architecture | OT engineer | IT security lead | Vendor, safety officer | Plant manager |
| Sign off acceptance criteria | Test lead | Plant manager | Operators, safety officer | Sponsor |

RACI clarifies decision rights, which reduces requirement disputes that stem from unclear authority.

#### Influence-Network (Stakeholder Relationship) Analysis

Stakeholders influence one another. Map relationships (reports to, contracts with, depends on, trusts, distrusts) to find:

- **Gatekeepers** who control access to other stakeholders.
- **Coalitions** likely to align or oppose.
- **Single points of dependency**, such as one maintenance lead who represents the entire field service team.

#### Attitude and Commitment Assessment

Track current versus desired engagement for high-priority stakeholders.

| Stakeholder | Unaware | Resistant | Neutral | Supportive | Leading |
| --- | --- | --- | --- | --- | --- |
| Line operators | C |  | D |  |  |
| Union representative |  | C |  | D |  |
| Safety officer |  |  | C |  | D |

`C` is current, `D` is desired. Gaps drive concrete engagement actions rather than generic communication.

#### Needs, Goals, and Concerns Analysis

Capture each stakeholder's statements in a consistent structure before converting them to requirements:

```text
Stakeholder:  Maintenance technician (night shift)
Goal:         Restore a faulted gripper within 15 minutes
Context:      Limited spare-part stock, one technician on site, gloves worn
Pain point:   Fault codes are undocumented; diagnostic port requires opening a guard
Constraint:   Lockout/tagout procedure mandatory before opening guards
Need:         Fault diagnosis visible without opening the guard
Candidate requirement: The system shall present a human-readable fault description
                        and recommended corrective action on the operator panel
                        within 2 seconds of fault detection.
```

Notice the progression from goal to candidate requirement; the candidate must still be validated with the stakeholder and made measurable. The numeric value above is illustrative.

### Personas, Roles, and Scenarios

For user-type stakeholders, **personas** and **role models** make needs concrete.

| Element | Content |
| --- | --- |
| Role | Name, responsibilities, training, authority to intervene |
| Environment | Noise, lighting, gloves, PPE, connectivity, shift pattern |
| Tasks | Frequent, critical, and rare tasks |
| Skills and limits | Physical, cognitive, language, accessibility |
| Attitude to automation | Trust, fear, expectations |
| Failure experiences | Past incidents or workarounds |

**Scenario example**

```text
Scenario: Blocked aisle recovery
Actors: Picker (operator), fleet supervisor, safety officer
1. AMR stops because a pallet blocks the aisle.
2. Picker receives an alert on a handheld device.
3. Picker moves the pallet and presses "resume" at the robot.
4. Robot re-validates its safety scanner fields and resumes at reduced speed.
5. Supervisor sees the event in the fleet dashboard; the event is logged for the safety officer.
Concerns surfaced: who is allowed to resume, what state confirms it is safe,
audit logging, handheld usability with gloves.
```

Scenarios routinely expose additional stakeholders (the supervisor and safety officer above appear only when the scenario is walked through).

### Regulatory and Safety-Driven Stakeholders

Functional-safety and machinery regulation introduce specific roles and evidence expectations. Examples of frameworks commonly relevant to robotic and automation systems:

| Area | Examples (verify current editions and applicability) |
| --- | --- |
| Machinery safety | Machinery Directive/Regulation (EU), ISO 12100 (risk assessment), ISO 13849-1 and IEC 62061 (safety-related control systems) |
| Industrial robots | ISO 10218-1/-2, ISO/TS 15066 (collaborative robots) |
| Mobile and service robots | ISO 3691-4 (driverless industrial trucks), ISO 13482 (personal care robots) |
| Functional safety | IEC 61508 (general), IEC 62443 (industrial cybersecurity) |
| Medical robotics | IEC 60601 family, IEC 62304, ISO 14971 |
| Automotive and off-highway | ISO 26262, ISO 25119 |
| Data protection | GDPR and national equivalents for camera- and person-tracking systems |

Regulators, certification bodies, and standards-mandated roles (for example an "authorized person" for safety configuration changes) should be recorded as stakeholders with their **evidence expectations** treated as source requirements, tracked to design and verification artifacts.

### Elicitation Planning from the Stakeholder Analysis

The analysis output drives elicitation choices.

| Stakeholder situation | Suitable elicitation methods |
| --- | --- |
| Operators with tacit, hands-on knowledge | Contextual inquiry, job shadowing, video review (with consent) |
| Executives with limited time | Short structured interviews, one-page briefs |
| Safety and regulatory | Hazard analysis workshops (HAZOP, FMEA, STPA), document review |
| Distributed or shift-based groups | Surveys, asynchronous feedback, per-shift sessions |
| Conflicting stakeholders | Facilitated negotiation workshops, structured prioritization |
| Vulnerable or non-technical users | Prototype testing, observation, participatory design with accessibility support |
| Suppliers and integrators | Interface control document reviews, joint technical meetings |
| Early ambiguity | Prototypes, simulations, digital-twin walkthroughs |

Where a stakeholder group is too large to interview individually, sample representatively across shifts, sites, experience levels, and attitudes, not just enthusiastic volunteers.

### Handling Conflicts Between Stakeholders

Conflicts are normal: throughput versus safety margin, operator autonomy versus audit control, IT patching cadence versus continuous production, cost versus redundancy.

1. **Surface the conflict explicitly** in the register and requirements records, naming the parties and the competing requirements.
2. **Separate positions from interests**: "The robot must run at full speed" (position) may serve "meet the daily pallet target" (interest), which alternative designs might satisfy.
3. **Apply decision authority** defined in the RACI, with safety obligations (legal and standards-mandated) treated as constraints, not negotiable preferences.
4. **Use structured prioritization**: MoSCoW, weighted scoring, Kano analysis, or cost-of-delay, with stakeholder input recorded.
5. **Document the rationale** so decisions remain understandable after personnel change.
6. **Escalate** through the defined governance path when parties cannot agree.

```text
Conflict CF-007
Parties:     Plant manager (SH-003), Safety officer (SH-014)
Issue:       Maximum AMR speed in shared aisles (2.0 m/s vs 1.2 m/s)
Interests:   Throughput target vs. stopping-distance margin and protective-field size
Resolution:  Zone-based speed limits; 2.0 m/s in segregated lanes, 1.2 m/s in shared aisles
Basis:       Risk assessment RA-2026-04; decision by Safety Lead per RACI
Status:      Approved, tracked to requirements SYS-112 to SYS-115
```

Numeric values are illustrative and depend on the risk assessment and the applicable standard.

### Traceability

Trace each requirement to the stakeholder or source that motivated it, and each stakeholder to the requirements they influence.

| Requirement ID | Statement (abbreviated) | Source stakeholder(s) | Source type | Status |
| --- | --- | --- | --- | --- |
| SYS-045 | Fault descriptions shall be viewable without opening guards | SH-021 (maintenance) | Interview | Approved |
| SYS-112 | Speed limited in shared aisles per risk assessment | SH-014 (safety), SH-003 (plant manager) | Workshop, RA-2026-04 | Approved |
| SEC-008 | Robot network segmented from enterprise IT | SH-030 (OT security) | Policy document | Approved |

Traceability enables impact analysis: when a stakeholder leaves, changes position, or a regulation changes, affected requirements can be found and reassessed.

### Continuous Stakeholder Management

- **Review triggers**: scope change, new site, regulatory update, incident, organizational change, major release.
- **Engagement metrics** (use with care): attendance at reviews, feedback turnaround time, number of open stakeholder issues, satisfaction survey results.
- **Communication plan**: for each stakeholder or group, define the channel, cadence, content, and owner.
- **Feedback loops**: demos, pilot deployments, and post-incident reviews feed back into the register.
- **Handover**: update stakeholder records when the system moves from project to operations, since the active stakeholder set changes.

| Communication artifact | Audience | Cadence (illustrative) |
| --- | --- | --- |
| Design review pack | Safety, engineering, sponsor | Per milestone |
| Demo and feedback session | Operators, maintenance | Every sprint or two |
| Regulatory status report | Compliance, legal | Monthly or per gate |
| Change notice | Interfacing system owners, IT | Before each interface change |
| Training preview | Operators, training staff | Before commissioning |

### Tooling

| Purpose | Options |
| --- | --- |
| Registers and traceability | Requirements management tools (Jama, DOORS, Polarion, Codebeamer), issue trackers, or version-controlled YAML/CSV with scripts |
| Diagramming | Mermaid, PlantUML, draw.io, Miro |
| Collaboration | Wikis, shared workshop boards, structured meeting notes |
| Survey and feedback | Form tools, in-application feedback, pilot telemetry |
| Hazard and risk analysis | FMEA/FTA tools, STPA worksheets, safety case tools (for example GSN-based) |

Tool choice matters less than keeping the register current, accessible to those who need it, and linked to requirements.

### Common Pitfalls

- **Stakeholder list equals org chart**: informal influencers and external parties get missed.
- **Interviewing only managers**: operators and technicians hold the tacit knowledge about how work is really done.
- **Treating safety and compliance as late-stage gates** rather than as stakeholders engaged from the start.
- **Ignoring bystanders and vulnerable users**, whose needs are unlikely to be voiced unless someone advocates for them.
- **One-time analysis**: the register is written once and never revisited, while roles, sites, and regulations change.
- **Confusing the customer with the user**: the buyer's priorities (cost, delivery) differ from the daily user's priorities (usability, reliability).
- **Averaging conflicting needs** instead of resolving them with explicit decision authority and documented rationale.
- **Analysis paralysis**: a sprawling register no one reads. Prioritize and keep entries actionable.
- **Confirmation bias in snowballing**: referrals from supporters yield more supporters; deliberately seek out critics and skeptics.
- **Ignoring resistance**: fear of job loss or surveillance is a legitimate concern that often shows up later as low adoption or workarounds.
- **Unrecorded decisions**: without documented rationale, conflicts reopen whenever personnel change.
- **Privacy neglect**: recording individual attitudes or opinions without access controls creates personal-data and trust risks.

### Conclusion

Stakeholder identification and analysis establishes who the system must serve, who can constrain it, and who bears its risks. In robotics and automation, the stakeholder set spans operators, maintenance crews, safety professionals, regulators, IT and security, interfacing-system owners, workforce representatives, and people who merely share the space. Reliable results come from combining several identification techniques (checklists, context and onion models, process mapping, hazard-driven review, snowballing), recording findings in a maintained register, analyzing influence, interest, legitimacy, urgency, and potential harm, and turning that analysis into concrete engagement and elicitation plans. Explicit conflict handling, defined decision rights, and traceability from requirements back to stakeholders keep the resulting specification defensible and adaptable as the project and its environment change.

**Next Steps**

- Build a context diagram and onion model for a real or sample robotic cell, then complete a first-pass stakeholder register with at least one entry per category in the taxonomy.
- Run a hazard-driven pass on the same system and add any stakeholders the earlier techniques missed.
- Plot the register on a power/interest grid, then add a harm-impact column and see whether any priorities change.
- Write two personas and one scenario for operator and maintenance roles, and extract candidate requirements with named source stakeholders.
- Draft a RACI for requirement approval decisions and record one stakeholder conflict with its resolution rationale.
- Set up a version-controlled register (YAML or CSV) with links from requirement IDs to stakeholder IDs.

**Related Topics**

- Requirements elicitation techniques (interviews, contextual inquiry, workshops, prototyping)
- Requirements prioritization and negotiation (MoSCoW, Kano, weighted scoring)
- Hazard analysis and risk assessment (HAZOP, FMEA, STPA, ISO 12100)
- Functional safety and safety case development
- Human-robot interaction and human factors engineering
- Personas, scenarios, and use-case modeling
- Requirements traceability and change impact analysis
- Cybersecurity requirements for industrial systems (IEC 62443)
- Ethical, legal, and social considerations in robotics
- Change management and workforce transition planning
- Verification and validation planning driven by stakeholder acceptance criteria