## Building an OT Cybersecurity Governance Program


### Overview

**Operational technology (OT)** is the hardware and software that monitors and controls physical processes: PLCs, RTUs, DCS controllers, safety instrumented systems (SIS), SCADA servers, HMIs, historians, and the industrial networks connecting them. **Governance** is the system of authority, accountability, decision rights, policy, and oversight through which an organization directs and controls how it manages risk. An **OT cybersecurity governance program** is the standing structure that makes sure cybersecurity risk to industrial operations is owned by the right people, managed against an agreed appetite, funded, measured, and improved over time.

Governance is distinct from the technical controls it oversees:

| Discipline | Core question | Typical outputs |
| --- | --- | --- |
| Governance | Who decides, who is accountable, and what does the organization expect? | Charter, policy, roles, risk appetite, oversight forums, reporting |
| Risk management | What could go wrong, how bad, and what do we do about it? | Risk assessments, risk register, treatment plans, risk acceptance records |
| Compliance | Are we meeting external obligations and internal rules? | Regulatory register, control mappings, evidence, audit results |
| Security operations | Are we detecting and responding to threats? | Monitoring, incident response, vulnerability handling |
| Engineering and operations | Is the plant safe, reliable, and productive? | Design, maintenance, change control, safety cases |

OT governance is harder than enterprise IT governance for structural reasons:

- **Safety and availability outrank confidentiality.** Decisions that look obvious in IT (patch now, isolate the host, reboot) can create safety events or lost production in OT.
- **Ownership is split.** Plant operations, control systems engineering, IT, corporate security, safety, procurement, and vendors each hold part of the picture; many organizations have no single accountable owner.
- **Long lifecycles.** Controllers and HMIs commonly remain in service for 15 to 30 years, so legacy and unsupported assets are normal, and risk acceptance and compensating controls are routine rather than exceptional.
- **Distributed sites.** Plants, wells, substations, and pumping stations vary in size, maturity, and local culture.
- **Heavy vendor dependency.** Integrators and original equipment manufacturers (OEMs) often maintain systems and hold remote access.
- **Regulation is sector-specific and evolving.** Requirements differ by industry and jurisdiction.

**Key Points**

- Governance turns security from a set of tools into a managed capability with **named owners, decision rights, and measurable outcomes**.
- The most common failure is a policy set written by security that plant staff cannot execute, or a program with no executive sponsor and no authority over plant behavior.
- Effective OT programs **integrate with existing engineering and safety processes** (management of change, process hazard analysis, maintenance, procurement) rather than creating a parallel bureaucracy.
- A right-sized program starts small and grows: mandate, visibility, risk-based priorities, then scale and measurement.

### Guiding Principles

1. **Safety first.** Security decisions must be evaluated against safety and process integrity. Response authority (who may isolate or shut down) is defined in advance, with process and safety leadership involved.
2. **Consequence-driven and risk-based.** Prioritize by what an event could do to people, environment, production, and compliance, rather than by vulnerability count.
3. **Ownership at the process level.** Every OT asset, zone, and site has a named business owner accountable for its risk, distinct from the security function that advises and assures.
4. **Engineering integration.** Security requirements enter through the same gates as engineering requirements: design, procurement, commissioning, change, and decommissioning.
5. **One framework, many mappings.** Adopt a primary control framework and map regulatory and customer requirements to it, instead of running parallel compliance programs.
6. **Right-sized and phased.** Sequence work to deliver visible risk reduction early, and scale controls to site criticality.
7. **Measured and transparent.** Use a small set of metrics tied to risk, report honestly (including bad news), and act on results.
8. **Resilience over perfection.** Assume some controls will fail; require recoverability, manual operation capability, and tested backups.

### Governance Structure

#### Tiers of Oversight

```mermaid
flowchart TD
    BOARD["Board / Executive Committee - Risk appetite, oversight"]
    SPONSOR["Executive Sponsor - Accountable for the program"]
    STEER["OT Cybersecurity Steering Committee - Priorities, funding, risk acceptance escalation"]
    CISO["CISO / Corporate Security - Enterprise policy, assurance"]
    OTLEAD["OT Security Lead / Program Office - Standards, architecture, metrics"]
    SITE["Site Leadership / Plant Managers - Local accountability"]
    ENG["Control Systems Engineering and Operations - Implementation and daily operation"]
    SAFETY["Safety / HSE - Consequence and safety interface"]
    IT["IT Security and Infrastructure - Shared services"]
    PROC["Procurement and Legal - Vendors, contracts, regulatory"]
    VENDORS["Vendors, Integrators, MSSPs - Contracted services"]
    BOARD --> SPONSOR --> STEER
    STEER --> CISO
    STEER --> OTLEAD
    OTLEAD --> SITE
    SITE --> ENG
    OTLEAD --- SAFETY
    OTLEAD --- IT
    OTLEAD --- PROC
    PROC --> VENDORS
    ENG -. daily operation .-> VENDORS
```

#### Roles and Responsibilities

| Role | Key responsibilities |
| --- | --- |
| Board / executive committee | Approve risk appetite; receive periodic reporting; ensure resources and accountability |
| Executive sponsor (often COO, CTO, VP Operations, or CISO with operations mandate) | Owns the program mandate; removes organizational obstacles; accepts enterprise-level risk |
| OT cybersecurity steering committee | Approves roadmap, budget, and standards; arbitrates cross-functional issues; reviews metrics and top risks |
| CISO / corporate security | Sets enterprise policy; provides tools, threat intelligence, and assurance; provides second-line oversight |
| OT security lead / program manager | Runs the program: standards, architecture, risk method, training, metrics, exceptions |
| Site or plant manager | Accountable for security at the site; approves local risk acceptance within delegated authority |
| Control systems engineering | Implements and maintains controls; owns technical change; maintains asset records |
| Operations | Operates within security rules; reports anomalies; participates in exercises |
| Safety / HSE / process safety | Ensures cyber risk is integrated with process hazard analysis and safety cases |
| IT security / infrastructure | Provides shared services (identity, endpoint tooling, SOC) with OT-appropriate configurations |
| Procurement and legal | Embed security requirements in contracts; manage regulatory obligations |
| Internal audit / assurance | Independent assessment of control effectiveness (third line) |
| Vendors and integrators | Comply with contractual security requirements; report incidents; support recovery |

#### Operating Models

| Model | Description | Strengths | Weaknesses | Fit |
| --- | --- | --- | --- | --- |
| Centralized | Corporate OT security team sets and executes controls across sites | Consistency, efficiency, deep expertise | Distance from plants, slower local response, resistance from sites | Smaller footprints, high regulatory pressure |
| Federated / hub-and-spoke | Central team sets standards and provides services; site coordinators implement | Balances consistency and local ownership | Requires coordinator capacity and clear delegation | Multi-site industrial companies |
| Decentralized | Each site runs its own program | Local fit | Inconsistent posture, duplicated cost, gaps | Autonomous business units; not recommended for critical infrastructure |
| Hybrid with managed services | Central governance with outsourced monitoring or engineering support | Access to scarce skills | Third-party risk; requires strong contract governance | Organizations with limited staff |

Most mature industrial organizations converge on the **federated model**: central standards, tooling, and assurance; local ownership and execution.

#### RACI for Core Activities

Where **R** = Responsible (does the work), **A** = Accountable (one owner who answers for the outcome), **C** = Consulted, **I** = Informed:

| Activity | Executive sponsor | CISO | OT security lead | Plant manager | Control systems eng. | Safety/HSE | IT security |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Approve OT security policy | A | C | R | C | C | C | C |
| Maintain OT asset inventory | I | I | A | C | R | I | C |
| Approve zone/conduit design | I | C | A | C | R | C | C |
| Approve firewall rule changes | I | I | A | C | R | I | C |
| Manage vendor remote access | I | C | A | C | R | I | C |
| Accept residual risk (within authority) | per matrix | C | C | A (site level) | C | C | I |
| Test backup restoration | I | I | C | A | R | I | C |
| Declare OT security incident | I | C | R | A | C | C | C |
| Report to regulators | I | A | R | C | C | C | I |

The rule that matters most: **each activity has exactly one Accountable role and at least one Responsible role.** Ambiguity here is the most frequent root cause of orphaned controls.

### Building the Program: Phased Roadmap

```mermaid
flowchart LR
    P0["Phase 0: Mandate and Scope - 0 to 60 days"]
    P1["Phase 1: Visibility and Baseline - 2 to 6 months"]
    P2["Phase 2: Framework, Policy, Risk Method - 3 to 9 months"]
    P3["Phase 3: Prioritized Risk Reduction - 6 to 24 months"]
    P4["Phase 4: Operate and Assure - ongoing"]
    P5["Phase 5: Optimize and Extend - ongoing"]
    P0 --> P1 --> P2 --> P3 --> P4 --> P5
    P5 -. lessons learned .-> P2
```

Durations are indicative and depend on organization size, site count, and existing maturity. [Inference]

#### Phase 0: Mandate and Scope (about 0 to 60 days)

**Objectives:** secure a sponsor, define scope, and establish authority.

- Identify an **executive sponsor** with authority over plant operations or strong influence over it.
- Draft an **OT security program charter**: purpose, scope, authority, governance bodies, roles, and initial objectives.
- Define **OT scope boundaries**: control systems, safety systems, building automation, laboratory and quality systems, connected IoT/IIoT, remote and mobile assets, and grey zones (for example, MES, historians, and IT/OT shared services). Record what is explicitly out of scope and who owns it.
- Form the **steering committee** and hold a kickoff.
- Complete a **rapid situational assessment**: known incidents, obvious exposures (internet-facing services, vendor remote access, flat networks), regulatory obligations, and stakeholder interviews.
- Build the **initial business case** using consequence scenarios and, where available, peer incidents.

**Deliverables:** signed charter, scope statement, steering committee membership and cadence, preliminary risk themes, resource request.

#### Phase 1: Visibility and Baseline (about 2 to 6 months)

**Objectives:** know what you have and what state it is in.

- Build the **OT asset inventory** using multiple sources: engineering records, passive network monitoring, configuration exports, and physical walkdowns. Active scanning of fragile devices requires coordination with operations and vendor guidance.
- Classify assets and processes by **criticality** (safety impact, environmental impact, production impact, regulatory impact, recovery difficulty).
- Map **network architecture and data flows**, including remote access paths and third-party connections.
- Establish **baseline control assessment** against the chosen framework (for example, a gap assessment against IEC 62443 practices or NIST CSF 2.0 outcomes).
- Identify **existing governance** that can be leveraged: management of change, process hazard analysis, asset management, incident management, and quality systems.

**Deliverables:** initial inventory and criticality ratings, network and data-flow diagrams, gap assessment report, list of existing governance touchpoints.

#### Phase 2: Framework, Policy, and Risk Method (about 3 to 9 months)

**Objectives:** codify how the organization will manage OT cyber risk.

- Select the **primary framework** and required mappings (see the Frameworks section).
- Write the **policy hierarchy**: policy, standards, procedures, guidelines (see Policy Architecture).
- Define **risk appetite** in operational terms and a **risk assessment methodology** that assesses consequence by zone and function.
- Establish **risk acceptance authority** and the **exception process**.
- Define **security requirements for procurement** and third parties.
- Define **metrics** and a reporting schedule.

**Deliverables:** approved policy set and standards, risk methodology, risk register template, exception process, procurement requirements, metrics catalog.

#### Phase 3: Prioritized Risk Reduction (about 6 to 24 months)

**Objectives:** reduce the highest risks first with visible results.

- Perform **zone and conduit risk assessments** for the most critical sites and functions, and set **target security levels** per zone.
- Implement **quick wins with strong risk reduction**: remove direct internet exposure, secure vendor remote access, segment the highest-consequence areas, enforce backups and tested recovery, restrict removable media and transient devices, and remove shared or default credentials where feasible.
- Sequence **medium-term projects**: network segmentation, monitoring, patch and vulnerability handling with compensating controls, application allow-listing on supported hosts, identity improvements.
- Establish **incident response** procedures integrated with plant emergency procedures.
- Start **training** by role.

**Deliverables:** prioritized roadmap with owners and dates, early risk reductions, initial monitoring coverage, IR plans, training rollout.

#### Phase 4: Operate and Assure (ongoing)

**Objectives:** run the program as business as usual and prove it works.

- Run the **governance rhythm** (see Operating Rhythm).
- Maintain the risk register, exceptions, and metrics.
- Conduct **internal audits and control testing**; support external audits and certifications.
- Conduct **exercises** (tabletop and technical), and feed lessons into policy and design.
- Manage **change**: new assets, projects, vendors, and technologies pass through security review.

#### Phase 5: Optimize and Extend (ongoing)

- Improve maturity in areas where risk is highest.
- Extend to **acquisitions, new sites, cloud/IIoT, remote operations, and emerging technology**.
- Re-baseline periodically; adjust to threat, regulatory, and business changes.

### Policy Architecture

#### Hierarchy

| Layer | Purpose | Audience | Change frequency |
| --- | --- | --- | --- |
| Policy | High-level intent and mandatory principles; approved by executive | Everyone | Rare (annual review) |
| Standards | Specific, measurable, mandatory requirements | Engineers, security, vendors | Periodic (as technology and risk change) |
| Procedures | Step-by-step instructions for performing tasks | Operators, technicians | Frequent, owned by the process owner |
| Guidelines | Recommended practices and rationale | Practitioners | As needed |
| Records | Evidence: logs, approvals, exception forms, assessments | Auditors | Continuous |

#### Suggested OT Standards Set

| Standard | Core content |
| --- | --- |
| OT asset and configuration management | Inventory attributes, criticality, ownership, baselines, decommissioning |
| Network architecture and segmentation | Zone and conduit model, allowed flows, firewall rule governance, wireless |
| Remote access and third-party connectivity | Approved brokers, MFA, just-in-time access, session recording, vendor obligations |
| Identity and access management | Unique accounts, privileged access, shared-account exceptions, service accounts |
| Vulnerability and patch management | Intake, assessment against process context, patch testing, compensating controls, end-of-life handling |
| Change and configuration control | Integration with management of change, logic and firmware change approval, baseline verification |
| Backup, recovery, and resilience | Backup scope and frequency, offline copies, restore tests, manual operation procedures |
| Logging, monitoring, and detection | Coverage requirements, retention, escalation |
| Incident response and safety interface | Roles, decision authority, communication, evidence handling, notifications |
| Removable media and transient cyber assets | Scanning stations, approved devices, engineering laptops |
| Physical security of OT | Access to cabinets, control rooms, network closets |
| Secure engineering and procurement | Security requirements in specifications, factory and site acceptance testing |
| Cloud, IIoT, and emerging technology | Intake review, architecture approval, data classification |
| Awareness and training | Role-based requirements and frequency |
| Exception and risk acceptance | Process, authority levels, expiry, review |

#### Sample Policy Excerpt

```markdown
## OT Cybersecurity Policy (excerpt)

**1. Purpose.** To protect the safety, reliability, and integrity of industrial operations
from cyber threats by establishing accountability, risk-based controls, and oversight.

**2. Scope.** All industrial control systems, safety systems, and connected devices used to
monitor or control physical processes at company-owned, operated, or managed sites, and all
personnel and third parties who design, operate, maintain, or access them.

**3. Principles.**
3.1 Safety and process integrity take precedence over other security objectives.
3.2 Every OT asset and zone has a named owner accountable for its risk.
3.3 Risk is assessed by consequence to safety, environment, production, and compliance.
3.4 Changes to OT systems follow management of change and include a security review.
3.5 Remote and third-party access is permitted only through approved, monitored channels.
3.6 Exceptions require documented risk acceptance by an authority commensurate with residual risk.

**4. Roles.** As defined in the OT Cybersecurity Governance Charter.

**5. Compliance.** Non-conformance is reported to the OT Cybersecurity Steering Committee.
Exceptions expire on a defined date and are reviewed before renewal.

**6. Review.** Annually, and after significant incidents or changes in scope or regulation.
```

#### Exception Record Example

```yaml
exception:
  id: EX-2026-014
  title: "Legacy HMI cannot run supported OS; compensating controls applied"
  asset: "PKG-LINE2-HMI-03"
  standard_deviated: "Vulnerability and Patch Management, section 4.2"
  business_justification: "Vendor certifies only the current OS version; replacement scheduled in next turnaround."
  residual_risk:
    likelihood: 4
    consequence: 3
    control_effectiveness: 0.5
    residual_score: 6.0
  compensating_controls:
    - "Isolated in dedicated zone with allow-listed flows"
    - "Application allow-listing enabled"
    - "USB ports disabled and physically blocked"
    - "Monitored by passive network sensor"
  owner: "Control Systems Engineering Manager"
  approved_by: "Plant Manager"        # required level: site leadership
  approval_date: 2026-06-01
  expires: 2026-12-01
  review_actions: "Confirm replacement schedule and compensating control status at 90 days"
```

### Integration with Existing Management Systems

OT governance succeeds when it uses the gates plants already trust:

| Existing process | Security integration |
| --- | --- |
| **Management of Change (MOC)** | Add security questions and approvals to MOC forms for logic, configuration, network, firmware, remote access, and hardware changes. In regulated process industries (for example under US process safety management rules), MOC is a formal requirement, so embedding security there gives an enforceable control point. |
| **Process hazard analysis (PHA, HAZOP, LOPA)** | Include cyber-caused scenarios ("cyber PHA") for high-consequence functions: identify how manipulation of instruments, setpoints, or safety logic could produce unsafe conditions and confirm independent safeguards. |
| **Functional safety (IEC 61508, IEC 61511)** | Safety instrumented systems must be assessed for security; independence, access control, and integrity of safety logic are governance concerns. |
| **Asset management and maintenance (CMMS)** | Tie security attributes to asset records; use maintenance windows for patching and configuration verification. |
| **Procurement and vendor management** | Include security clauses, deliverables, and acceptance testing in contracts and specifications. |
| **Business continuity and disaster recovery** | Align recovery time and manual-operation objectives with OT cyber scenarios. |
| **Enterprise risk management (ISO 31000-style)** | Feed OT risks into the enterprise register using the same scales or a documented mapping. |
| **Quality and environmental/safety systems** | Reuse audit, corrective-action, and document-control mechanisms. |
| **Incident and emergency management** | Include OT cyber scenarios in plant emergency plans and drills. |

### Risk Governance

#### Risk Appetite in Operational Terms

Risk appetite should be expressed in terms plant leaders and executives can act on. Example statements:

- "No cyber event may cause a safety-critical process to operate outside its safe envelope."
- "Cyber-related loss of production at any critical site shall not exceed [X] hours without executive notification."
- "No OT system that can cause environmental release may be reachable directly from the internet."

Numerical thresholds are organization-specific and are set by the executive and board with input from operations and finance.

#### Risk Method

A workable structure combines **consequence-driven prioritization** with **zone and conduit analysis**. In the IEC 62443 approach, a **zone** is a grouping of assets with common security requirements, a **conduit** is the controlled communication path between zones, and a **security level target (SL-T)** expresses the required strength of protection for a zone against a class of adversary.

Steps:

1. Identify **critical functions** and the worst credible consequences of loss, manipulation, or disclosure.
2. Partition the environment into **zones and conduits**.
3. Assess **threat and vulnerability** relevant to each zone (exposure, adversary capability, existing controls).
4. Determine **inherent and residual risk**, and assign **SL-T** per zone.
5. Select **treatments**: reduce (controls), avoid (redesign), transfer (insurance, contract), accept (documented).
6. Track in a **risk register** with owner, treatment plan, and review date.

A simple, transparent scoring model that many programs use for a first version:

$$R_{inherent} = L \times C$$



$$R_{residual} = L \times C \times (1 - E)$$

where $L$ is likelihood on a 1 to 5 scale, $C$ is consequence on a 1 to 5 scale, and $E \in [0,1]$ is the assessed effectiveness of existing controls. The precision of $E$ is limited, so treat scores as **ranking aids**, not as calibrated probabilities. Where financial quantification is required, methods such as FAIR-style loss estimation can complement this approach. [Inference: choice of scale and method should fit data availability and organizational maturity.]

#### Risk Acceptance Authority

Risk acceptance should be tied to residual risk, with escalation for higher levels. Illustrative matrix (thresholds are organization-specific):

| Residual risk score | Minimum accepting authority | Review frequency |
| --- | --- | --- |
| Below 6 | Asset or system owner | Annual |
| 6 to below 12 | Site leadership | Semiannual |
| 12 and above | Executive sponsor or risk committee | Quarterly |
| Any risk with potential safety or regulatory breach | Additional sign-off by safety/HSE and legal | Per case |

The exception process must include **expiry dates**, **compensating controls**, **named owners**, and **automatic escalation on expiry**. Indefinite exceptions are governance failures.

```mermaid
flowchart TD
    A["Risk identified or exception requested"] --> B["Assess inherent and residual risk"]
    B --> C{"Residual score"}
    C -- "below 6" --> D["Owner may accept"]
    C -- "6 to below 12" --> E["Site leadership approval"]
    C -- "12 or above" --> F["Executive or risk committee approval"]
    D --> G["Record in register with expiry and review date"]
    E --> G
    F --> G
    G --> H["Verify compensating controls"]
    H --> I{"Expiry reached"}
    I -- "no" --> J["Periodic review"]
    I -- "yes" --> K["Re-approve, remediate, or escalate"]
    J --> I
```

### Asset Inventory as the Governance Foundation

Without a reliable inventory, ownership, risk, and compliance cannot be assigned or measured. Governance requirements for the inventory:

- **Minimum attributes:** identifier, type, vendor and model, firmware/OS/software versions, location, network zone, criticality, owner, support status, remote access capability, safety relevance, and connectivity.
- **Sources of truth:** engineering databases, CMMS, network discovery (passive preferred), configuration backups, vendor records, and physical verification.
- **Coverage metric:** the share of estimated assets that are inventoried, verified within a defined period. Track it explicitly because the denominator is itself an estimate.
- **Lifecycle:** processes for adding assets at commissioning and removing them at decommissioning.
- **Unmanaged and shadow OT:** define how newly discovered devices are triaged, assigned owners, and either onboarded or removed.
- **Data protection:** the inventory and network diagrams are sensitive; classify and control access.

Coverage is computed as:

$$\text{Coverage} = \frac{N_{verified}}{N_{estimated\ total}}$$

### Framework Selection and Mapping

Choose **one primary framework** as the backbone of controls and governance, and map others to it.

| Framework / regulation | Type | Relevance to governance |
| --- | --- | --- |
| **IEC 62443 series** | Industrial-specific standards | 62443-2-1 (security program requirements for asset owners), 62443-3-2 (risk assessment, zones and conduits), 62443-3-3 (system requirements and security levels), 62443-4-1 and 4-2 (product lifecycle and component requirements), 62443-2-4 (service provider requirements). A common backbone for industrial asset owners. [Verify current editions, including the 2024 revision of 62443-2-1] |
| **NIST Cybersecurity Framework 2.0** | Outcome-based framework | Adds a dedicated **Govern** function (organizational context, risk management strategy, roles, policy, oversight, supply chain) alongside Identify, Protect, Detect, Respond, and Recover; well suited for executive communication |
| **NIST SP 800-82 Rev. 3** | OT security guidance | Guide to OT security including program development, risk management, and control selection |
| **NIST SP 800-53 / 800-53B** | Control catalog | Detailed controls, with ICS-relevant supplemental guidance |
| **ISO/IEC 27001 / 27002 / 27019** | Management system and controls | Certifiable ISMS; 27019 adds guidance for process control systems in the energy sector [verify current edition] |
| **DOE C2M2** | Maturity model | Capability maturity assessment across domains |
| **CISA Cross-Sector Cybersecurity Performance Goals** | Baseline goals | Practical prioritized practices [verify current version] |
| **NERC CIP** | Mandatory standards (North American bulk electric system) | Prescriptive controls, audits, penalties |
| **EU NIS2 Directive** | Regulation | Risk management measures, management-body accountability, incident reporting for essential and important entities |
| **EU Cyber Resilience Act** | Regulation for products | Security requirements for products with digital elements, relevant to procurement [verify timelines] |
| **US sector rules** (for example pipeline security directives, water sector risk and resilience requirements) | Sector regulation | Sector-specific mandatory measures and reporting |
| **Sector standards** (for example API 1164 for pipeline SCADA, AWWA guidance for water, IEC 61511 for process safety) | Industry practices | Sector-specific control expectations |

**Mapping practice:** maintain a **control-to-requirement matrix** (each internal control mapped to relevant clauses across frameworks and regulations) so a single implementation and evidence set supports multiple obligations. Review the mapping annually and when regulations change.

### Third-Party and Supply Chain Governance

Vendors, integrators, and service providers often hold privileged access and operate parts of OT, so governance must extend to them:

- **Tiering:** classify third parties by access level and criticality.
- **Contract requirements:** security obligations (remote access rules, patching and vulnerability disclosure, incident notification timelines, personnel screening, right to audit, subcontractor flow-down, data handling, end-of-support commitments). IEC 62443-2-4 provides a requirements catalog for service providers.
- **Product requirements:** specify secure development practices and component capabilities (for example IEC 62443-4-1 and 4-2 alignment), software bills of materials, and vulnerability handling commitments.
- **Access governance:** approval, time-boxing, monitoring, and revocation of vendor access; unique named accounts.
- **Acceptance testing:** verify security configuration during factory and site acceptance tests.
- **Ongoing oversight:** periodic reviews, incident reporting drills, and exit provisions (credential revocation, data return).
- **Managed service governance:** if monitoring or engineering is outsourced, retain accountability, define decision rights, and require transparency of logs and detections.

### Compliance Management

#### Regulatory Register and Obligations

Maintain a **register of obligations** per site and jurisdiction: legal requirements, contractual obligations to customers, insurer requirements, and voluntary standards adopted. Assign an owner for each and track evidence.

Example reporting-related obligations (illustrative; confirm current requirements with counsel) [verify]:

| Obligation | Typical trigger and timing |
| --- | --- |
| EU NIS2 incident reporting | Early warning within 24 hours of becoming aware of a significant incident, incident notification within 72 hours, and a final report within one month |
| US public company disclosure (SEC) | Form 8-K disclosure of a material cybersecurity incident generally within four business days after determining materiality |
| US critical infrastructure incident reporting (CIRCIA) | Covered cyber incidents within 72 hours and ransom payments within 24 hours, subject to final rule status |
| Sector regulators (energy, pipelines, water, chemicals, transportation) | Sector-specific reporting windows and thresholds |

Governance requires that the incident response plan encodes **who decides whether a threshold is met, who notifies whom, and by when.**

#### Assurance: Three Lines Model

| Line | Role | OT examples |
| --- | --- | --- |
| First line | Owns and manages risk and controls | Plant operations, control systems engineering |
| Second line | Sets policy, advises, monitors | OT security program office, corporate security, risk management |
| Third line | Independent assurance | Internal audit, external assessors |

Practices:

- **Control testing schedule** with sampling across sites.
- **Evidence collection** aligned to control owners, ideally automated where possible (inventory exports, configuration baselines, access reviews).
- **Corrective action tracking** with owners and due dates; overdue items escalate.
- **External assessments and certifications** where they add credibility (for example ISO 27001 for the management system, or IEC 62443-based assessments and certifications of processes, systems, or components) [verify certification schemes and scope].
- **Continuous compliance** where feasible (automated checks) rather than only point-in-time audits.

### Metrics, Reporting, and Maturity

#### Metric Types

- **Key performance indicators (KPIs):** how well the program executes activities (for example inventory coverage).
- **Key risk indicators (KRIs):** leading signals of risk exposure (for example vendor sessions without approval).
- **Outcome measures:** results such as incidents, downtime attributable to cyber events, and recovery times.

Choose metrics that are **actionable, owned, defined precisely, and tied to risk**, and avoid vanity metrics (for example the raw number of blocked packets).

#### Sample Metrics Catalog

| Metric | Definition | Example target |
| --- | --- | --- |
| OT asset inventory coverage | Verified assets / estimated total | 95% or higher for critical sites |
| Critical vulnerabilities addressed within SLA | Critical vulnerabilities patched or covered by approved compensating controls within SLA / total | 90% or higher |
| Remote access governed | Vendor and employee sessions through approved broker with MFA and approval / total | 98% to 100% |
| Segmentation conformance | Zones whose conduits match approved flows / total zones | Increasing trend; 100% for highest-consequence zones |
| Backup and restore assurance | Critical systems with successful restore test in last 12 months / total | 90% or higher |
| Incident response readiness | Sites with exercised plan in last 12 months / total | 100% |
| Training completion | Role-based training completed / required | 95% or higher |
| Exception health | Exceptions expired or past review date | 0 |
| Risk trend | Number of risks above appetite and their residual score trend | Decreasing |
| Time to detect and respond | Median time from detection to containment decision in exercises | Set per site to fit process time constants |
| Change governance | OT changes with security review recorded in MOC / total OT changes | 100% for critical systems |

Targets are illustrative; calibrate to sector, regulatory requirements, and current maturity.

#### Reporting

- **Board and executives:** quarterly or semiannual, one to two pages: top risks against appetite, program progress, significant incidents and near misses, regulatory status, investment requests. Use consequence language, not technical detail.
- **Steering committee:** monthly or quarterly with detail on metrics, exceptions, project status.
- **Sites:** monthly dashboards relevant to local actions.
- **Honest reporting:** report RAG status transparently. Use trends and thresholds, and document data quality limitations.

#### Maturity Model

| Level | Description | Governance characteristics |
| --- | --- | --- |
| 1 Initial | Ad hoc, reactive | No defined owner; policies absent or unused; unknown asset base |
| 2 Developing | Basic practices emerging | Sponsor and charter exist; partial inventory; basic policies; inconsistent site adoption |
| 3 Defined | Standardized across the organization | Approved standards, risk method, exception process; integrated with MOC; regular reporting |
| 4 Managed | Measured and controlled | Metrics drive decisions; internal audits; exercises; supplier governance operating |
| 5 Optimizing | Continuously improved | Lessons feed policy and design; proactive threat-informed adjustments; benchmarks and external validation |

Established maturity models (for example C2M2 or NIST CSF Implementation Tiers) can provide structured assessment; select one and use it consistently. Maturity should be **risk-proportionate**: not every site needs the highest level in every domain.

### Incident Governance

- **Decision authority:** define who can order isolation, shutdown, or manual operation, who must be consulted (operations, safety), and who may act unilaterally in emergencies.
- **Playbooks:** OT-specific scenarios (ransomware affecting IT with OT dependency, compromised remote access, malicious logic change, sensor manipulation, loss of visibility) with process-safe actions and fallback modes.
- **Roles:** incident commander (often plant or operations leadership for OT events), OT security lead, engineering leads, IT security, communications, legal, regulatory liaison.
- **Communications and notifications:** internal escalation, customers, insurers, regulators, law enforcement, sector information-sharing groups.
- **Evidence handling:** preserve forensic data without compromising process safety or recovery time.
- **Exercises:** annual tabletop per critical site, technical exercises where safe, and cross-functional drills including business leaders.
- **Post-incident review:** blameless analysis with corrective actions tracked by the steering committee.

### People, Skills, and Culture

- **Role-based training:** executives (risk oversight), plant managers (accountability and response), engineers (secure configuration and change), operators (recognizing and reporting anomalies), procurement (security requirements), IT staff (OT differences).
- **Competency framework:** define required skills for OT security roles and pathways from engineering and IT backgrounds; consider recognized certifications as one input rather than a substitute for experience.
- **Bridging IT/OT culture:** joint teams, shared vocabulary, mutual site visits, and joint ownership of outcomes; IT should adapt controls to OT constraints, and OT should accept baseline hygiene.
- **Reporting culture:** make it safe and easy to report suspicious events, mistakes, and near misses.
- **Contractor and vendor awareness:** site induction covering security rules.
- **Incentives:** include security outcomes in operational objectives for site and engineering leaders.

### Funding and Business Case

- **Frame in operational terms:** consequence scenarios (safety, environmental, production loss, regulatory penalty, reputational impact) and the loss of control over critical functions.
- **Use credible reference points:** documented industry incidents, regulatory expectations, insurance requirements, and customer contractual demands.
- **Show risk reduction per investment:** connect each proposal to specific risks and expected residual risk change.
- **Phase funding:** early initiatives with quick, measurable results build credibility.
- **Funding model options:** central funding for shared services and standards, site funding for local execution, or blended funding with chargeback; ensure critical controls are not dependent on individual site budgets.
- **Total cost view:** include operating costs (staff, monitoring, maintenance, licenses), training, and lifecycle replacement.
- **Avoid false precision:** where quantified loss estimates are used, state assumptions and ranges.

### Governance of New Technology

New technology (cloud-connected IIoT, remote operations, wireless and private cellular, digital twins, AI-based analytics, robotics, edge computing) should pass through an **architecture and risk intake gate** before deployment.

**Intake checklist**

- [ ] Business case and owner identified
- [ ] Data flows and trust boundaries documented; zone placement decided
- [ ] Impact on safety and process assessed; independence of safety functions preserved
- [ ] Security requirements met by vendor (authentication, update mechanism, logging, secure defaults)
- [ ] Third-party and cloud risk assessment completed; data residency and access reviewed
- [ ] Remote access and support model defined
- [ ] Monitoring, backup, and recovery arrangements defined
- [ ] Change control (MOC) and commissioning tests defined
- [ ] Exit strategy and end-of-support plan documented
- [ ] Residual risk accepted by the appropriate authority

### Operating Rhythm

| Cadence | Activity | Owner |
| --- | --- | --- |
| Continuous | Monitoring, alert triage, change security review | Site operations, security operations |
| Weekly | Vulnerability intake and triage; remote access review; open incident review | OT security lead, site engineering |
| Monthly | Metrics review; project status; exception and risk register review; steering committee working group | OT security lead |
| Quarterly | Steering committee; executive risk report; supplier reviews; tabletop or technical exercise | Executive sponsor, steering committee |
| Semiannual | Access reviews; backup restore testing; policy compliance sampling | Site managers, security |
| Annual | Policy and standards review; risk reassessment of critical zones; program maturity assessment; internal audit; plan and budget | Steering committee, internal audit |
| Event-driven | Post-incident reviews; reassessment after major changes, acquisitions, or regulatory changes | Program office |

### Steering Committee Charter and Agenda

```markdown
## OT Cybersecurity Steering Committee Charter (excerpt)

**Mandate:** Direct and oversee the OT cybersecurity program; approve strategy, standards,
priorities, and funding; review top risks against appetite; resolve cross-functional issues.

**Chair:** Executive Sponsor.  **Members:** CISO, OT Security Lead, Operations/Plant leadership,
Control Systems Engineering, Safety/HSE, IT Security, Procurement, Legal/Compliance.
Internal Audit attends as observer.

**Quorum and cadence:** Chair plus at least half of members; meets quarterly (monthly during
program establishment); decisions recorded with owner and due date.

**Standing agenda**
1. Risks above appetite and changes since last meeting
2. Metrics and trend review (KPIs, KRIs)
3. Incidents, near misses, and regulatory developments
4. Exceptions approaching expiry or requiring escalation
5. Roadmap and project status; funding requests
6. Supplier and technology intake decisions
7. Audit and assurance findings; corrective action status
8. Decisions and actions
```

### Worked Example: Governance Hygiene Checks

Governance programs decay quietly: RACI entries drift, exceptions expire, risk acceptance drifts below the required authority, and metrics slip. Codifying checks makes decay visible. The following Python program runs three checks on **synthetic** data: RACI validation (exactly one Accountable and at least one Responsible per activity), risk-register scoring with acceptance-authority and exception-aging rules, and a KPI roll-up with red/amber/green (RAG) status. The date is fixed at 2026-09-29 for reproducibility.

```python
#!/usr/bin/env python3
"""Governance program hygiene checks (synthetic data): RACI validation, risk-register scoring,
acceptance-authority and exception aging, and KPI roll-up with RAG status."""
from datetime import date, timedelta

TODAY = date(2026, 9, 29)

# ---------- 1. RACI validation ----------
RACI = {
    "Approve OT security policy": {"Executive Sponsor": "A", "OT Security Lead": "R", "CISO": "C",
                                   "Plant Manager": "C", "Legal/Compliance": "C"},
    "Maintain OT asset inventory": {"OT Security Lead": "A", "Control Systems Engineer": "R",
                                    "Plant Manager": "C", "IT Security": "I"},
    "Approve firewall rule changes": {"OT Security Lead": "A", "Control Systems Engineer": "A",
                                      "Plant Manager": "C", "IT Security": "C"},
    "Manage vendor remote access": {"OT Security Lead": "R", "Procurement": "C",
                                    "Control Systems Engineer": "C", "Plant Manager": "I"},
    "Test backup restoration": {"Plant Manager": "A", "Operations/Safety": "C", "IT Security": "I"},
    "Declare OT security incident": {"OT Security Lead": "R", "Plant Manager": "A", "CISO": "C",
                                     "Operations/Safety": "C", "Legal/Compliance": "I"},
}

def check_raci(raci):
    issues = []
    for activity, roles in raci.items():
        a = [r for r, c in roles.items() if c == "A"]
        r_ = [r for r, c in roles.items() if c == "R"]
        if len(a) == 0:
            issues.append((activity, "no Accountable role"))
        elif len(a) > 1:
            issues.append((activity, f"{len(a)} Accountable roles ({', '.join(a)})"))
        if len(r_) == 0 and len(a) == 1:
            issues.append((activity, "no Responsible role (Accountable role does the work by default)"))
        elif len(r_) == 0:
            issues.append((activity, "no Responsible role"))
    return issues

# ---------- 2. Risk register ----------
LEVELS = {"Owner": 1, "Site leadership": 2, "Executive": 3}
def required_level(residual):
    return "Executive" if residual >= 12 else "Site leadership" if residual >= 6 else "Owner"

RISKS = [
    # id, title, likelihood, consequence, control effectiveness, owner, next_review, exception_expiry, accepted_by
    ("R1", "Direct vendor VPN into Level 2", 4, 5, 0.30, "Plant Manager", date(2026, 8, 15), date(2026, 10, 10), "Site leadership"),
    ("R2", "End-of-life HMI operating system", 4, 3, 0.50, "Control Systems Engineer", date(2026, 12, 1), date(2026, 9, 1), "Owner"),
    ("R3", "No tested restore for historian", 3, 3, 0.40, None, date(2027, 1, 15), None, "Owner"),
    ("R4", "Flat network on packaging line", 3, 4, 0.60, "Plant Manager", date(2026, 11, 1), None, "Owner"),
    ("R5", "Shared operator account on HMI", 3, 2, 0.20, "OT Security Lead", date(2026, 10, 15), None, "Owner"),
]

def assess(risks):
    rows = []
    for rid, title, L, C, eff, owner, review, exp, accepted in risks:
        inherent = L * C
        residual = round(inherent * (1 - eff), 1)
        need = required_level(residual)
        flags = []
        if owner is None: flags.append("no owner")
        if LEVELS[accepted] < LEVELS[need]: flags.append(f"acceptance by '{accepted}' < required '{need}'")
        if review < TODAY: flags.append(f"review overdue by {(TODAY - review).days}d")
        if exp is not None:
            if exp < TODAY: flags.append(f"exception EXPIRED {(TODAY - exp).days}d ago")
            elif exp <= TODAY + timedelta(days=30): flags.append(f"exception expires in {(exp - TODAY).days}d")
        rows.append((rid, title, inherent, residual, need, flags))
    return rows

# ---------- 3. KPI roll-up ----------
# name, numerator, denominator, target (fraction), higher_is_better
KPIS = [
    ("OT asset inventory coverage", 412, 480, 0.95),
    ("Critical vulns patched or compensated within SLA", 31, 40, 0.90),
    ("Remote sessions via approved broker with MFA", 188, 200, 0.98),
    ("Sites with IR exercise in last 12 months", 3, 8, 1.00),
    ("Critical-system restore tests passed (12 months)", 14, 20, 0.90),
]
def rag(value, target):
    if value >= target: return "GREEN"
    if value >= target - 0.15: return "AMBER"
    return "RED"

if __name__ == "__main__":
    print("=== RACI validation ===")
    for act, msg in check_raci(RACI):
        print(f"[ISSUE] {act}: {msg}")
    print(f"{len(RACI)} activities checked, {len(check_raci(RACI))} issues\n")

    print("=== Risk register (residual = L x C x (1 - control effectiveness)) ===")
    rows = assess(RISKS)
    for rid, title, inh, res, need, flags in rows:
        print(f"{rid} {title:<36} inherent={inh:>2} residual={res:>4} needs={need}")
        for f in flags: print(f"      - {f}")
    n_flag = sum(1 for r in rows if r[5])
    print(f"\n{n_flag} of {len(rows)} risks have governance gaps\n")

    print("=== KPI roll-up ===")
    for name, num, den, tgt in KPIS:
        v = num / den
        print(f"{name:<52} {num:>3}/{den:<3} = {v*100:5.1f}%  target {tgt*100:.0f}%  {rag(v, tgt)}")
    overdue = sum(1 for r in rows for f in r[5] if "EXPIRED" in f or "overdue" in f)
    print(f"{'Overdue reviews or expired exceptions (count)':<52} {overdue:>3}         target 0    "
          f"{'GREEN' if overdue == 0 else 'AMBER' if overdue <= 1 else 'RED'}")
```

**Output**

```plaintext
=== RACI validation ===
[ISSUE] Approve firewall rule changes: 2 Accountable roles (OT Security Lead, Control Systems Engineer)
[ISSUE] Approve firewall rule changes: no Responsible role
[ISSUE] Manage vendor remote access: no Accountable role
[ISSUE] Test backup restoration: no Responsible role (Accountable role does the work by default)
6 activities checked, 4 issues

=== Risk register (residual = L x C x (1 - control effectiveness)) ===
R1 Direct vendor VPN into Level 2       inherent=20 residual=14.0 needs=Executive
      - acceptance by 'Site leadership' < required 'Executive'
      - review overdue by 45d
      - exception expires in 11d
R2 End-of-life HMI operating system     inherent=12 residual= 6.0 needs=Site leadership
      - acceptance by 'Owner' < required 'Site leadership'
      - exception EXPIRED 28d ago
R3 No tested restore for historian      inherent= 9 residual= 5.4 needs=Owner
      - no owner
R4 Flat network on packaging line       inherent=12 residual= 4.8 needs=Owner
R5 Shared operator account on HMI       inherent= 6 residual= 4.8 needs=Owner

3 of 5 risks have governance gaps

=== KPI roll-up ===
OT asset inventory coverage                          412/480 =  85.8%  target 95%  AMBER
Critical vulns patched or compensated within SLA      31/40  =  77.5%  target 90%  AMBER
Remote sessions via approved broker with MFA         188/200 =  94.0%  target 98%  AMBER
Sites with IR exercise in last 12 months               3/8   =  37.5%  target 100%  RED
Critical-system restore tests passed (12 months)      14/20  =  70.0%  target 90%  RED
Overdue reviews or expired exceptions (count)          2         target 0    RED
```

**Key Points from the example**

- **Structural checks catch ambiguity mechanically.** Four RACI defects were found in six activities, including a double-accountable approval and an activity with no accountable owner at all. These are the defects that produce orphaned controls in practice.
- **Risk score alone is not enough.** R1 (a direct vendor VPN into a control network) had residual score 14.0, above the illustrative executive threshold of 12, yet was accepted at site level, had an overdue review, and had an exception expiring in 11 days. Comparing the *recorded* acceptance authority with the *required* authority surfaces the gap that a spreadsheet of scores hides.
- **Exceptions need automation.** R2's exception had already expired 28 days earlier without renewal or remediation. Expiry dates only work if something enforces them.
- **Ownership gaps are governance defects.** R3 had no owner, so no one was accountable for the missing restore test.
- **KPIs show a pattern.** Three metrics were amber and three red. The weakest results (incident response exercises at 3 of 8 sites and restore tests passing on 14 of 20 critical systems) concern *resilience*, which is where governance evidence is often thinnest.
- **Limits of the example.** The data is synthetic; the scoring model, thresholds, and RAG bands (amber within 15 percentage points of target) are illustrative choices, not standards. Real programs must calibrate scales, validate control-effectiveness ratings, and treat the scores as ranking aids.

### Implementation Checklist

**Mandate and structure**

- [ ] Executive sponsor named; charter signed; scope and exclusions documented
- [ ] Steering committee established with defined cadence and decision rights
- [ ] Operating model chosen (federated, centralized, hybrid) and site coordinators appointed
- [ ] RACI reviewed: exactly one Accountable and at least one Responsible per activity

**Visibility and risk**

- [ ] Asset inventory with owners, criticality, and coverage metric
- [ ] Network and data-flow diagrams including remote and third-party paths
- [ ] Risk appetite expressed in operational terms; risk method approved
- [ ] Risk register with owners, review dates, and acceptance authority matrix
- [ ] Zone and conduit assessment and SL-T for critical areas

**Policy and integration**

- [ ] Policy, standards, procedures, and exception process approved and published
- [ ] Security integrated into management of change, process hazard analysis, procurement, and commissioning
- [ ] Third-party requirements in contracts; vendor access governed
- [ ] Technology intake gate operating

**Assurance and reporting**

- [ ] Regulatory register and control-to-requirement mapping maintained
- [ ] Metrics defined with owners and targets; board and steering reporting scheduled
- [ ] Internal audit and control testing plan; corrective actions tracked
- [ ] Exercises conducted; incident notification thresholds and roles defined

**Sustainability**

- [ ] Budget and resourcing model agreed
- [ ] Training by role; competency development plan
- [ ] Annual review of policy, risk, maturity, and roadmap

### Common Pitfalls

- **No real sponsor or authority.** A program without executive backing cannot bind plant behavior.
- **Policies written for auditors, not operators.** Requirements that ignore plant constraints are bypassed.
- **Security operating separately from engineering and safety.** A parallel process duplicates effort and loses influence; integrate into MOC and hazard analysis.
- **Unclear ownership.** Multiple accountable parties or none produce orphaned risks and controls.
- **Indefinite exceptions.** Exceptions without expiry, compensating controls, and escalation become permanent risk.
- **Copying enterprise IT controls unchanged.** Aggressive patching, scanning, or isolation without process context can cause outages or safety events.
- **Metrics without meaning.** Counting activity instead of measuring risk reduction hides problems and erodes credibility.
- **Ignoring third parties.** Vendor access and supply chain are frequent paths for compromise and often lack contractual controls.
- **Overengineering the first version.** Large frameworks adopted wholesale stall; start with the highest-consequence areas and expand.
- **Neglecting recovery and manual operation.** Governance that emphasizes prevention but never tests recovery fails during the first real incident.
- **Compliance as the goal.** Meeting minimum requirements does not equal managing risk; use regulation as a floor.
- **Forgetting people and culture.** Without training and a reporting culture, technical controls and policies degrade.

**Conclusion**

An OT cybersecurity governance program is the management system that makes industrial cyber risk visible, owned, and acted upon. It works when it has an executive mandate; clear roles with a single accountable owner per activity; a risk method expressed in safety, environmental, and production consequences; policies that plant staff can actually follow; integration with management of change, process safety, and procurement; disciplined exception and risk-acceptance handling; and metrics that report honestly on both progress and gaps. Start with mandate, visibility, and the highest-consequence risks; build the policy and assurance machinery; then operate it on a steady rhythm and mature it. Automated hygiene checks over ownership, exceptions, acceptance authority, and KPIs, as in the example above, help keep the program from silently decaying between audits.

**Related Topics**

- IEC 62443-2-1 security program requirements and IEC 62443-3-2 zone and conduit risk assessment
- NIST CSF 2.0 Govern function and organizational profiles for OT
- Cyber PHA: integrating cyber scenarios into HAZOP and LOPA
- Management of change (MOC) integration for OT cyber controls
- OT risk quantification methods (consequence-driven, FAIR-style loss estimation)
- Third-party and supply chain risk management for industrial vendors (IEC 62443-2-4, SBOMs)
- OT incident response governance and regulatory notification (NIS2, SEC, CIRCIA, sector rules)
- Regulatory landscape: NERC CIP, pipeline security directives, water sector requirements, EU Cyber Resilience Act
- OT security metrics, KPIs, KRIs, and board reporting
- Security maturity models (C2M2, NIST CSF Tiers) and benchmarking
- OT security awareness, training, and competency frameworks
- Governance of cloud, IIoT, and AI adoption in industrial environments