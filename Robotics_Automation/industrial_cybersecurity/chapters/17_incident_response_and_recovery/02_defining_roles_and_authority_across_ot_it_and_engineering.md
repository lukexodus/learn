## Defining Roles and Authority Across OT, IT, and Engineering


### Overview

In an industrial cybersecurity incident, the hardest questions are rarely technical. They are questions of authority: *Who may isolate this controller? Who decides to shut the process down? Who can approve restoring logic from backup? Who talks to the regulator?* When these questions are answered for the first time during an incident, minutes are lost, decisions are contested, and unsafe or unnecessary actions become more likely.

**Role and authority definition** is the discipline of deciding, before an incident, who is responsible for what, who may decide what, who must be consulted, and who must be informed, across the three communities that share an industrial environment:

- **IT (Information Technology)**: enterprise networks, identity, email, endpoints, cloud, and the security operations center (SOC).
- **OT (Operational Technology) operations**: control room operators, shift supervisors, maintenance technicians, and plant management who run the process.
- **Engineering**: control and automation engineers, process engineers, instrumentation and electrical engineers, process safety engineers, and system integrators who design, configure, and maintain the control systems and safety functions.

These groups differ in training, vocabulary, priorities, and risk tolerance. Without explicit agreements, each defaults to its own norms: IT to contain quickly, operations to keep running, and engineering to protect equipment and safety functions. Those defaults collide during an incident.

**Key Points**

- **Responsibility** (who does the work) and **authority** (who may decide) are different things. A security analyst may be responsible for investigating an alert but hold no authority to change the state of a control asset.
- Authority over physical process state belongs with people accountable for the process and its safety, not with the cyber team, even though the cyber team may recommend actions.
- Pre-delegated authority, documented and rehearsed, is what allows fast action without unsafe improvisation.
- Roles should be assigned to **positions and named alternates**, not to individuals, so coverage survives leave, shift changes, and attrition.

### Why Cross-Domain Authority Is Difficult

| Source of Friction | IT Perspective | OT Operations Perspective | Engineering Perspective |
| --- | --- | --- | --- |
| **Primary objective** | Protect data and systems; contain quickly | Keep the process running safely and on target | Preserve equipment integrity, control logic correctness, and safety functions |
| **Acceptable downtime** | Often hours acceptable | Minutes may be costly; some processes cannot stop abruptly | Some shutdowns are hazardous without a controlled sequence |
| **Default response to a compromised device** | Isolate or reimage immediately | "Leave it running unless told otherwise" | "Verify logic and firmware integrity before trusting anything" |
| **Change cadence** | Frequent, tested, reversible | Rare, scheduled around outages | Formal Management of Change (MOC) |
| **Risk model** | Confidentiality, integrity, availability of data | Production, quality, safety | Process safety, equipment protection, regulatory compliance |
| **Vocabulary** | CVE, EDR, lateral movement, SIEM | Setpoint, alarm, interlock, trip, batch | Cause-and-effect matrix, SIL, P&ID, function block |
| **Escalation habit** | SOC ticket, security manager | Shift supervisor, plant manager | Lead engineer, process safety authority |

**Key Points**

- Nobody is wrong. Each group's priority is legitimate. The role model must reconcile them through explicit rules.
- The most common structural failure is the absence of a **single accountable incident commander** with authority that spans the domains, combined with clear **domain vetoes** where safety demands them.

### Guiding Principles

1. **Safety precedes cybersecurity.** Human safety and environmental protection outrank both confidentiality and forensic completeness. Safety-related decisions rest with the designated process safety authority.
2. **Process owners own process state.** Only accountable operations and engineering personnel may authorize changes that alter process behavior, including shutdowns, mode changes, and control-asset isolation.
3. **Security owns the threat picture.** Security leads determine what is known about the adversary, recommend containment, and provide the evidence on which decisions rest.
4. **One commander, many advisors.** A single incident commander coordinates and breaks ties. Advisors hold specific veto or approval rights within their domains.
5. **Decide before the incident.** Authority for foreseeable decisions is pre-delegated in writing. Novel decisions escalate through a defined chain.
6. **Least surprise.** No group takes an action that affects another group's systems without prior agreement or explicit notification, except under a documented emergency exception.
7. **Two-person control for high-consequence actions.** Actions with potential process or safety impact require paired approval from a security-side and a process-side authority.
8. **Authority matches accountability.** The people held accountable for a system's safety and availability must hold decision rights over actions that affect it.
9. **Named alternates and 24/7 coverage.** Every critical role has at least one alternate and an out-of-band contact method.
10. **Continuous validation.** Roles are tested through exercises and corrected from real events.

### Stakeholder Map

The following stakeholder groups typically participate in an ICS incident. Titles vary by organization.

| Domain | Roles |
| --- | --- |
| **Executive and governance** | Executive sponsor / crisis manager, CISO, plant or site general manager, chief operating officer, risk officer |
| **IT and security** | SOC analysts, incident responders, IT operations, network engineering, identity and access management, endpoint and server teams, cloud team, IT forensic analysts |
| **OT operations** | Control room operators, shift supervisors, operations manager, maintenance planners, field technicians, dispatchers |
| **Engineering** | Control and automation engineers, instrumentation and electrical engineers, process engineers, reliability engineers, integrators, safety system specialists |
| **Process safety and EHS** | Process safety authority, safety officer, environmental health and safety (EHS) manager, emergency response coordinator |
| **OT security** | OT security architect, OT security analyst, OT forensic specialist, OT network engineer |
| **Legal, risk, and communications** | General counsel, compliance officer, privacy officer, corporate communications, investor relations, insurance liaison |
| **External parties** | Automation vendors, system integrators, managed security service providers, national CERT, sector ISAC, regulators, law enforcement, insurers, cyber forensic retainer firms |

### Core Role Definitions

#### Incident Commander (IC)

**Purpose:** Single point of coordination and decision facilitation across all domains.

**Responsibilities**

- Declares the incident, sets its severity, and activates the response structure.
- Establishes objectives and priorities (safety first, then process continuity, then containment speed, then evidence).
- Convenes and chairs decision meetings, and maintains battle rhythm (SITREP cadence).
- Resolves conflicts between domains, except where a domain holds a defined veto.
- Ensures the incident log is maintained and decisions are recorded.
- Escalates to executive leadership when thresholds are met.

**Authority**

- Authorizes activation of playbooks and resource mobilization.
- Breaks ties on non-safety decisions.
- Does **not** override the process safety authority on safe-state decisions.

**Typical holder:** A designated senior manager with cross-domain credibility (for example, a plant manager, site IT/OT security lead, or a trained crisis manager), with named alternates. In some organizations the role is split into a *business* commander and a *technical* commander.

#### Process Safety Authority (PSA)

**Purpose:** Guardian of safe operations during the incident.

**Responsibilities**

- Assesses whether the process is in, or heading toward, an unsafe condition.
- Determines whether to enter a safe state, perform a controlled shutdown, or continue operation.
- Confirms that safety instrumented systems (SIS), interlocks, and protective functions are intact and not bypassed.
- Approves restart and return-to-service from a safety perspective.

**Authority**

- **Veto** over any action that could compromise process safety.
- Sole authority (or shared with the plant manager, per site rules) to order emergency shutdown or safe-state transition.
- Approval required before any change to safety system configuration or logic.

**Typical holder:** Process safety manager, senior operations manager with safety accountability, or shift-level designated safety officer.

#### Operations Lead (Shift Supervisor / Control Room Lead)

**Purpose:** Runs the process and executes approved actions on it.

**Responsibilities**

- Reports process observations and anomalies to the IC.
- Executes manual or degraded-mode operation.
- Confirms dependencies and consequences of proposed containment actions (for example, "This HMI is our only view of unit 3").
- Directs operators and field technicians.

**Authority**

- Approves or rejects containment actions that affect operator visibility, control, or throughput.
- May take immediate safety actions per standard operating procedures without waiting for cyber-team consensus.

**Typical holder:** Shift supervisor, operations manager, or control room team leader.

#### Control and Automation Engineering Lead

**Purpose:** Technical authority on control system behavior, logic, and configuration.

**Responsibilities**

- Interprets controller logic, network behavior, and process implications of suspicious activity.
- Validates whether observed behavior is an equipment fault, engineering activity, or attack.
- Verifies controller and configuration integrity against baselines.
- Executes or supervises restoration of logic, configuration, and firmware.

**Authority**

- Approves any change to controller logic, configuration, or firmware.
- Determines whether a controller is trustworthy enough to return to service.

**Typical holder:** Senior control systems engineer, automation manager, or the vendor's designated engineer under contract.

#### Security Lead (Incident Response / SOC Lead)

**Purpose:** Directs technical investigation and threat analysis.

**Responsibilities**

- Leads detection, analysis, scoping, and threat intelligence correlation.
- Recommends containment and eradication actions with risk analysis.
- Coordinates evidence collection and forensic activity.
- Provides security status in every SITREP.

**Authority**

- Directs security tooling and IT-side containment within the IT domain.
- Recommends, but does not unilaterally execute, actions on control assets.
- Can request emergency containment when a delay would risk broader compromise, subject to the emergency exception rules below.

**Typical holder:** CISO delegate, IR manager, or SOC manager.

#### OT Security Lead / Analyst

**Purpose:** Bridge between security and operations, with OT-specific knowledge.

**Responsibilities**

- Interprets OT network monitoring and protocol-level activity.
- Advises on the safety and operational impact of security actions.
- Performs OT-specific forensics and integrity checks.
- Translates between IT, operations, and engineering vocabularies.

**Authority**

- Approves security tooling changes in the OT environment (sensor tuning, rule changes) within delegated limits.
- Co-approves network-level containment at the OT boundary, together with the Operations Lead.

#### IT Response Lead

**Purpose:** Handles enterprise-side response and services that OT depends on.

**Responsibilities**

- Executes enterprise containment: account disablement, endpoint isolation, mail and web filtering, DNS blocking.
- Manages identity infrastructure (directory, PAM, MFA) and backup systems.
- Coordinates network changes at the IT/DMZ boundary.

**Authority**

- Full authority over enterprise IT systems that do not directly control the process.
- Must coordinate with OT and engineering leads before changing any system, account, or network path that OT relies upon.

#### Network Engineering Lead (IT and OT Network)

**Purpose:** Executes segmentation and network containment safely.

**Responsibilities**

- Implements firewall rule changes, VLAN changes, port shutdowns, and routing changes.
- Confirms the dependency impact of network changes before execution.
- Maintains current network diagrams and rollback procedures.

**Authority**

- Executes approved changes. Does not initiate changes on OT segments without two-party approval.

#### Communications Lead

**Purpose:** Consistent, accurate, approved messaging.

**Responsibilities**

- Manages internal, customer, media, and public statements.
- Coordinates with legal and the IC before release.
- Prepares holding statements in advance.

**Authority**

- Approves the form and channel of communications, with legal clearance on content.

#### Legal and Compliance Lead

**Purpose:** Manages legal exposure and regulatory obligations.

**Responsibilities**

- Determines notification duties and timelines.
- Advises on privilege, evidence handling, law enforcement engagement, and contractual obligations.
- Coordinates with insurers and external counsel.

**Authority**

- Approves regulatory notifications and law enforcement contact.
- Advises on, but does not decide, operational actions.

#### Vendor and Integrator Liaison

**Purpose:** Secure and coordinate external technical expertise.

**Responsibilities**

- Activates support contracts and manages vendor access under strict controls.
- Ensures vendor personnel work under supervision and approved procedures.
- Obtains verified firmware, logic images, and technical guidance.

**Authority**

- Grants time-bound, monitored access for vendors on IC approval.

#### Scribe / Incident Documentarian

**Purpose:** Maintains the authoritative timeline.

**Responsibilities**

- Records decisions, actions, approvers, and times in real time.
- Tracks open actions and owners.

**Authority**

- None operationally. The role protects the integrity of the record.

### Decision Rights: The Decision Authority Matrix

A **decision authority matrix** lists the decisions that recur in ICS incidents and assigns decision rights to roles. Two common formats are **RACI** and **RAPID**-style models. A RACI matrix assigns:

- **R (Responsible)**: performs the work.
- **A (Accountable)**: owns the outcome and makes or approves the decision (only one A per row).
- **C (Consulted)**: provides input before the decision.
- **I (Informed)**: told after the decision.

An extended variant adds **V (Veto)** for roles with a mandatory safety or integrity veto.

#### Example decision matrix for ICS incident decisions

| Decision | IC | PSA | Ops Lead | Controls Eng | Security Lead | OT Sec | IT Lead | Legal | Comms | Exec |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Declare incident and set severity | A | C | C | C | R | C | C | I | I | I |
| Enter safe state / emergency shutdown | I | **A (V)** | R | C | I | I | I | I | I | I |
| Transition to manual / local control | C | C | **A** | R | I | C | I | I | I | I |
| Block remote access to OT | A | C | C | C | R | R | R | I | I | I |
| Isolate IT/OT boundary (cut data flows) | A | C | C | C | R | R | R | C | I | I |
| Isolate a zone or VLAN inside OT | C | C | **A** | R | R | R | I | I | I | I |
| Disconnect a compromised HMI or EWS | C | C | **A** | R | R | R | I | I | I | I |
| Power off or reset a controller | C | **A (V)** | R | R | C | C | I | I | I | I |
| Disable a compromised enterprise account | I | I | I | I | A | I | R | I | I | I |
| Disable a service account used by OT | C | C | C | C | R | R | **A** | I | I | I |
| Change controller logic or configuration | I | C | C | **A** | I | C | I | I | I | I |
| Restore controller logic from backup | C | C | C | **A** | C | R | I | I | I | I |
| Approve return to automatic control | C | **A (V)** | R | R | C | C | I | I | I | I |
| Grant vendor remote access | A | C | C | C | C | C | R | C | I | I |
| Notify regulators | C | C | I | I | C | I | I | **A** | R | C |
| Public statement | C | C | I | I | C | I | I | C | R | **A** |
| Pay a ransom (if ever considered) | C | I | I | I | C | I | I | C | C | **A** |
| Engage law enforcement | C | I | I | I | C | I | I | **A** | C | C |

The matrix above is illustrative. Every organization must build its own with its own titles, regulatory context, and process risks, and have it approved by the executive sponsor and by process safety.

**Key Points**

- A row may have only one **A**. Multiple approvers signal that the decision is really two decisions.
- Rows involving physical process state (safe state, controller power-off, return to automatic) place authority with **process safety and operations**, not security.
- Rows involving enterprise-only systems place authority with security and IT.
- Boundary decisions (IT/OT isolation, remote access) sit with the IC because they trade security benefit against operational cost.

### Tiered Authority Model

A tiered model matches decision authority to consequence and reversibility. It shortens response time for low-risk actions and adds oversight for high-risk ones.

| Tier | Nature of Action | Example | Approval Model |
| --- | --- | --- | --- |
| **Tier 0: Safety-critical** | Directly affects process safety or safe state | Emergency shutdown; bypassing or modifying safety logic; powering off a safety controller | Process Safety Authority decides; IC informed |
| **Tier 1: Control-asset impact** | Alters state of Level 0-2 assets or removes operator view/control | Isolating an HMI; stopping a SCADA server; changing controller mode | Two-person approval: Operations Lead + Security/OT Security Lead (Controls Eng consulted) |
| **Tier 2: OT network / boundary** | Changes connectivity at the DMZ or between OT zones without direct control-asset change | Blocking vendor VPN; adding firewall deny rules; cutting historian replication | IC approves on recommendation of Security Lead, with Ops Lead consultation |
| **Tier 3: Enterprise IT** | Actions on systems with no direct OT dependency | Disabling a phished user account; isolating a corporate laptop; blocking a domain | Security Lead / IT Lead act under standing authority; inform IC |
| **Tier 4: Observation and evidence** | Passive, read-only, or documentation activities | Packet capture, log export, hash calculation, interview | Standing authority for responders; notify IC |

**Key Points**

- Standing authority for Tier 3 and Tier 4 actions allows the SOC to move at IT speed.
- Tier 1 and Tier 0 actions require deliberate, documented approval and cannot be delegated to automation.
- Tier assignment for a specific asset should be recorded in advance (for example, in the asset inventory: "HMI-03: Tier 1; sole view of Unit 3 compressor").

### Escalation Structure

```mermaid
flowchart TD
    A["Detection<br/>SOC alert or operator report"] --> B{"Initial triage<br/>SOC analyst + OT security<br/>+ shift supervisor"}
    B -- "Benign / fault" --> B1["Close with notes<br/>Update baselines"]
    B -- "Suspected cyber event" --> C["Notify Security Lead<br/>and Operations Lead"]
    C --> D{"Safety or process<br/>risk indicated?"}
    D -- "Yes: imminent hazard" --> E["Process Safety Authority<br/>decides safe-state action"]
    D -- "Possible OT impact" --> F["Declare incident<br/>Incident Commander activated"]
    D -- "IT only, no OT dependency" --> G["IT incident process<br/>Inform OT liaison"]
    E --> F
    F --> H["Activate roles and playbook<br/>Assign scribe, SITREP cadence"]
    H --> I{"Severity SEV-1 or<br/>regulatory threshold met?"}
    I -- "Yes" --> J["Escalate to executive sponsor<br/>Legal, Comms engaged"]
    I -- "No" --> K["Continue managed response"]
    J --> K
    K --> L["Containment decisions<br/>per authority matrix"]
```

#### Escalation triggers

| Trigger | Escalate To |
| --- | --- |
| Any suspected unauthorized control action on a controller | Incident Commander, Ops Lead, Controls Eng Lead |
| Any indication of safety system involvement | Process Safety Authority immediately |
| Loss of operator view or control | Ops Lead, IC |
| Confirmed adversary presence in OT zones | IC, Executive sponsor |
| Ransomware or destructive malware in enterprise with OT connectivity | IC, Ops Lead (precautionary isolation decision) |
| Potential regulatory reporting threshold | Legal, IC, Executive sponsor |
| Potential public-safety or environmental impact | PSA, emergency response coordinator, Executive sponsor |
| Media or external inquiry | Communications Lead, Legal |

#### Time-based escalation

Define maximum time to acknowledge and escalate at each level. For example:

$$T_{escalate,\, level\ n} \le T_{ack,\, n} + T_{decision,\, n}$$

If an approver does not respond within the defined window, the request escalates to the next authority (typically the IC, then the executive sponsor). This prevents a missing approver from stalling response indefinitely. The specific windows are organization-specific and should be based on process risk.

### Emergency Exceptions and Delegated Authority

Rigid approval chains can be dangerous when an attack is unfolding faster than committees can meet. A documented **emergency exception** lets designated roles act first and report immediately.

**Example emergency exception policy (illustrative)**

- The **Operations Lead** (or shift supervisor) may, without prior approval, place the process in a safe state, transition to local or manual control, or disconnect a specific asset from the network if, in their judgment, continued operation presents an imminent safety, environmental, or equipment-damage risk. They must notify the IC and PSA immediately afterward.
- The **Security Lead** may, without prior OT approval, block a specific IP address or disable an enterprise account at the **IT** perimeter or directory. They may not alter OT-side configuration.
- The **IC** may authorize Tier 2 boundary isolation without full consultation when active adversary control of OT is confirmed and the Operations Lead cannot be reached within a defined time (for example, 10 minutes), provided the action is reversible and the Ops Lead is notified as soon as possible.
- No individual may power off, reset, or reprogram a safety controller without the PSA's direct authorization, under any circumstance except imminent threat to life, in which case standard emergency operating procedures apply.

**Key Points**

- Emergency exceptions should be **narrow, specific, reversible where possible, and reported immediately**.
- Every use of an exception should be reviewed in the post-incident review to confirm appropriateness and refine the policy.
- Exception authority should never be assumed by inference. It must be written and known.

### Handling Disagreement

Disagreements are predictable. A resolution protocol prevents stalemate.

1. **State the positions and the risk**: Each party states their recommendation and the consequence of acting or not acting, in operational terms.
2. **Check for a domain veto**: If the decision affects process safety, the PSA's decision stands. If it affects controller integrity, the Controls Engineering Lead holds a technical veto on whether the controller is trusted for return to service.
3. **Seek a hybrid option**: For example, if security wants to isolate a compromised HMI and operations needs the view, deploy a backup HMI or increase local monitoring, then isolate.
4. **IC decides** if no veto applies, and records the dissent and rationale.
5. **Escalate** to the executive sponsor if the disagreement concerns risk acceptance beyond the IC's mandate (for example, accepting continued adversary presence to avoid shutdown).
6. **Review afterward**: Discuss the decision in the blameless post-incident review.

**Example**

*Situation:* The SOC recommends immediately severing the OT firewall uplink because malware is spreading in the enterprise. Operations objects because the historian replication and a production scheduling interface would be lost.

*Resolution path:* The IC asks the OT Security Lead for evidence of OT-side compromise (none yet). The Ops Lead confirms the process can run for eight hours without the interface, and the Controls Engineer confirms local control is intact. The IC approves a **selective** isolation: block inbound IT-to-DMZ traffic and suspend replication, while retaining outbound alarm forwarding and the monitoring path. The decision, approvers, and rationale are recorded.

### Shift Coverage, Alternates, and Availability

Incidents happen at night, on weekends, and during holidays. Roles must be resilient.

| Consideration | Practice |
| --- | --- |
| **24/7 coverage** | On-call rotations for the SOC, OT security, controls engineering, IT operations, and a duty incident commander; operations is staffed continuously by definition |
| **Alternates** | At least one trained alternate per critical role, ideally in a different location or shift pattern |
| **Contact reliability** | Primary and out-of-band contact methods (phone tree, satellite phone or radio where relevant), independent of potentially compromised systems |
| **Response-time expectations** | Defined acknowledgment targets (for example, on-call engineer acknowledges within a set number of minutes) |
| **Fatigue management** | Handover procedures and relief rosters for extended incidents (multi-day) |
| **Multi-site organizations** | Clear rules for which site's commander leads when an incident spans sites, and how corporate and site roles interact |
| **Remote responders** | Defined tools and procedures for participation when key staff are off-site, including secure remote access under approval |
| **Handover** | Structured handover with SITREP at each shift change during an incident |

### Third-Party and Vendor Authority

Vendors, integrators, and managed service providers often hold specialized knowledge and privileged access. Their role must be defined contractually and operationally.

- **Contractual provisions**: incident support obligations, response times, escalation contacts, access conditions, confidentiality, liability, and evidence-handling requirements.
- **Access governance**: vendor access only through approved, monitored, time-bound paths (for example, through a jump host with session recording and MFA), granted by the IC or designee.
- **Supervision**: vendor personnel working on control assets are supervised by a named internal engineer.
- **Authority limits**: vendors advise and execute approved tasks. They do not hold independent authority over the organization's process or incident decisions.
- **Supply-chain awareness**: consider that a vendor may itself be the source of compromise. Their access should be reduced or suspended if the vendor is implicated.
- **Managed security providers**: define which actions the provider may take autonomously (for example, alert enrichment) versus those requiring customer approval (any OT-adjacent containment).

### Governance Artifacts

Roles and authority should be captured in durable, controlled documents.

| Artifact | Purpose |
| --- | --- |
| **Incident response charter / policy** | Executive-approved statement of purpose, scope, and authority of the IR program and the IC |
| **Role descriptions** | Responsibilities, authority, required skills, and alternates for each role |
| **Decision authority matrix (RACI/RAPID)** | Decision rights by scenario and tier |
| **Asset criticality and tier register** | Per-asset tier classification and dependency notes |
| **Escalation and contact directory** | Names, alternates, phone numbers, out-of-band methods, vendors |
| **Emergency exception policy** | Narrow pre-authorized actions and reporting requirements |
| **Interface agreements (IT-OT service-level or operating-level agreements)** | Commitments about change coordination, data flows, response support |
| **Vendor and MSSP contracts and access procedures** | External responsibilities and constraints |
| **Training and qualification records** | Evidence that role holders have been trained and exercised |

#### Example: role-assignment record

**Example**

```yaml
role: process_safety_authority
version: 1.3
owner: plant_general_manager
approved_by: executive_sponsor
last_reviewed: 2025-01-10
primary_holder:
  title: Process Safety Manager
  contact: [desk_phone, mobile, radio_channel_3]
alternates:
  - title: Operations Manager (Safety Delegate)
    contact: [mobile, radio_channel_3]
  - title: Duty Shift Superintendent (Night)
    contact: [mobile, radio_channel_3]
authority:
  can_decide:
    - emergency_shutdown
    - safe_state_transition
    - approval_of_return_to_automatic_control
    - approval_of_safety_system_configuration_changes
  veto_over:
    - any_action_compromising_process_safety
  must_be_informed_of:
    - any_suspected_compromise_of_safety_controllers
    - any_bypass_or_override_of_safety_functions
escalation_to: executive_sponsor
coverage: 24x7
```

#### Example: asset tier register entry

**Example**

```yaml
asset: HMI-UNIT3-01
purdue_level: 2
process_area: unit_3_compressors
role: primary_operator_view
tier: 1
dependencies:
  - PLC-U3-COMP-A
  - PLC-U3-COMP-B
backup_view: HMI-UNIT3-02   # verified failover; last tested 2024-11-04
isolation_approvers:
  primary: operations_lead
  secondary: ot_security_lead
manual_fallback_procedure: SOP-U3-MAN-07
notes: "Sole alarm annunciation path for compressor surge. Do not isolate without backup view active."
```

### Building the Role and Authority Framework

```mermaid
flowchart LR
    S1["Step 1<br/>Secure executive mandate<br/>and cross-domain sponsor"] --> S2["Step 2<br/>Inventory stakeholders<br/>and existing responsibilities"]
    S2 --> S3["Step 3<br/>Catalog decisions and<br/>classify by tier and consequence"]
    S3 --> S4["Step 4<br/>Draft roles, RACI,<br/>and emergency exceptions"]
    S4 --> S5["Step 5<br/>Review with operations, engineering,<br/>safety, IT, legal"]
    S5 --> S6["Step 6<br/>Approve, publish,<br/>train, and stage offline copies"]
    S6 --> S7["Step 7<br/>Exercise and refine"]
    S7 -. "Lessons learned" .-> S3
```

**Step 1: Secure executive mandate.** Obtain a charter signed by senior leadership that grants the IR program cross-domain authority and names the executive sponsor. Without it, IT, OT, and engineering may refuse to defer to a shared structure.

**Step 2: Inventory stakeholders and existing arrangements.** Map current responsibilities, on-call practices, vendor contracts, and any existing emergency response and safety roles. Integrate with rather than duplicate the site's emergency response organization and process safety management program.

**Step 3: Catalog and classify decisions.** List the decisions likely in an ICS incident (see the matrix), and classify each by tier, reversibility, and consequence. Involve engineers who understand process dependencies.

**Step 4: Draft roles, decision matrix, and exceptions.** Write role descriptions and the matrix. Define emergency exception rules and escalation timing.

**Step 5: Review across domains.** Walk through the draft with operations, engineering, process safety, IT, legal, and communications. Resolve conflicts explicitly and record the reasoning.

**Step 6: Approve, publish, and distribute.** Obtain formal approval. Publish through controlled channels, and keep printed and offline copies in control rooms and with on-call staff.

**Step 7: Exercise and refine.** Test roles and authority in tabletop and functional exercises. Time the decision path, observe where confusion arises, and update.

### Validation Through Exercises

Exercises reveal authority gaps that document review cannot.

**Exercise injects that test role and authority**

| Inject | What It Tests |
| --- | --- |
| The duty incident commander is unreachable | Alternates and escalation timing |
| The SOC requests isolation of a device the Ops Lead says is the sole operator view | Tier 1 two-person approval and backup view planning |
| A vendor engineer offers to remotely "fix" a controller | Vendor authority limits and access governance |
| A regulator calls the plant manager directly | Communications and legal channel discipline |
| Security and operations disagree about a precautionary shutdown | Disagreement resolution and PSA authority |
| A senior executive demands immediate restoration of production | Priority order (safety, verification, then speed) and executive-sponsor briefing |
| Enterprise is encrypted and phones and email are down | Out-of-band contact methods |
| Night-shift operator sees anomalous HMI behavior and hesitates to report | Reporting culture and operator empowerment |

**Measures**

- Time from detection to incident declaration.
- Time to reach the correct decision-maker for a Tier 1 or Tier 0 decision.
- Number of decisions requiring clarification of "who decides."
- Accuracy of the contact directory (percentage of contacts reached on the first attempt).
- Correctness of decisions relative to the authority matrix.

The average decision latency for a class of decisions can be tracked as:

$$\bar{L}_{tier} = \frac{1}{n}\sum_{i=1}^{n}\left(t_{decision,i} - t_{request,i}\right)$$

Comparing $\bar{L}_{tier}$ across exercises shows whether authority arrangements are getting faster without losing safety oversight.

### Common Pitfalls

- **Assuming the CISO or SOC has authority over OT assets** by virtue of the security role.
- **No single incident commander**, resulting in parallel, conflicting decisions.
- **Safety authority undefined or unknown** to the cyber team, causing security actions that violate process safety.
- **Approvals that require unavailable people** with no alternate or timeout escalation.
- **Vague terms** such as "OT team" or "management" in the matrix instead of named positions.
- **Authority documents stored only on networked systems** that may be unavailable during the incident.
- **Vendors treated as owners of decisions**, or granted unmonitored access during an incident.
- **Conflating responsibility with authority**: the analyst who detects the event is not automatically the person who decides the response.
- **Ignoring shift patterns**, so night and weekend coverage is thin or untrained.
- **Untested emergency exceptions** that staff misinterpret or fear to use.
- **Excluding engineering** from the response structure because they are seen as "operations."
- **Not aligning with the existing emergency response plan**, producing two conflicting command structures for a cyber-induced physical event.
- **No process to update roles** after organizational changes, resulting in stale assignments.
- **Blame culture** that discourages reporting or decisive action under uncertainty.

### Conclusion

Defining roles and authority across OT, IT, and engineering turns a collection of capable but differently motivated teams into a coordinated response organization. The essential elements are a single incident commander with a cross-domain mandate, a process safety authority with a firm veto over safety-affecting actions, a tiered model that matches approval rigor to consequence, a written decision matrix that assigns exactly one accountable decider per decision, narrow emergency exceptions for time-critical actions, and named alternates with reliable out-of-band contact. These arrangements must be agreed before an incident, documented in durable controlled artifacts, integrated with the site's existing safety and emergency response structures, and validated through exercises. When authority is clear, responders spend their limited time on the incident rather than on negotiating who may act.

**Related Topics**

- ICS incident response planning and playbooks
- Safe-state design and emergency shutdown integration with cyber response
- Management of Change (MOC) for OT security controls
- IT/OT interface agreements and operating-level agreements
- Vendor and third-party access governance for OT
- Crisis communication and regulatory notification for industrial incidents
- Tabletop exercise design for cross-domain decision-making
- Process safety management and its relationship to cybersecurity
- Building an OT security operating model and team structure
- Post-incident review and blameless culture in industrial environments