## Policy and Procedure Development for OT


### Overview

**Operational technology (OT)** is the hardware and software that monitors and controls physical processes: PLCs, RTUs, DCS controllers, safety instrumented systems (SIS), SCADA servers, HMIs, historians, and the industrial networks connecting them. A **policy** is a high-level, management-approved statement of intent and mandatory principles. A **standard** states specific, measurable requirements that implement the policy. A **procedure** describes the step-by-step actions people take to carry out a task or meet a requirement. A **guideline** offers recommended, non-mandatory practice. Together they form the documented backbone of an OT cybersecurity program: they convert risk decisions and regulatory obligations into behavior that plant staff, engineers, and vendors can execute consistently.

OT policy and procedure development differs from enterprise IT practice in ways that determine whether documents work in a plant:

- **Safety and process integrity come first.** An instruction that is sound in IT (reboot, isolate, patch immediately) may be unsafe or unavailable in a running process.
- **Users are operators and technicians**, often working shifts, wearing protective gear, and under time pressure, not office staff reading a portal.
- **Changes flow through engineering processes** (management of change, maintenance work orders, permits to work), so documents must attach to those gates.
- **Legacy and unsupported systems are normal**, so documents need compensating-control paths, not just "patch and upgrade."
- **Systems may be unavailable during an incident**, so critical procedures must be accessible offline.
- **Regulation is sector-specific**, and evidence of documented, followed procedures is often audited.

**Key Points**

- A document set is only as good as its **executability**: if operators cannot follow it during a shift, it will be bypassed.
- Every requirement should be **traceable** from policy to standard to procedure to evidence of execution.
- Procedures with physical consequences must embed **operations and safety approval, a safe state, verification, and rollback**.
- Development is a lifecycle (need, draft, review, pilot, approve, communicate, train, monitor, revise, retire), not a one-time writing exercise.

### Guiding Principles

1. **Safety integrated.** Each document that can affect the process states the safety constraints, approval points, and safe-state actions.
2. **Risk-based and proportionate.** Requirements scale with the consequence and criticality of the zone or function.
3. **Executable and testable.** Steps are unambiguous, verifiable, and validated through walkthroughs or drills before release.
4. **Atomic and measurable requirements.** Each "shall" statement expresses one requirement that an auditor or engineer can check.
5. **Single source of truth, controlled copies.** One authoritative version, with managed distribution including offline copies.
6. **Owned and accountable.** Every document has an owner, an approver, and a review date.
7. **Aligned with existing systems.** Reuse management of change, permit-to-work, maintenance, and quality-management structures.
8. **Plain language.** Short sentences, active voice, consistent terms, translated where the workforce requires it.
9. **Living documents.** Triggers (incidents, changes, audits, new threats) drive revision.

### Document Hierarchy

| Layer | Purpose | Typical audience | Content style | Approval level | Review cycle |
| --- | --- | --- | --- | --- | --- |
| Policy | Intent, principles, accountability | All personnel and third parties | Short, principle-based | Executive | Annual or on major change |
| Standard | Mandatory, measurable requirements | Engineers, security, vendors, auditors | Numbered "shall" requirements | Steering committee or delegated authority | Annual or on technology/regulatory change |
| Procedure / SOP | Repeatable steps for a task | Operators, technicians, engineers | Numbered steps, roles, checks | Process/site owner | Annual and after related incidents or changes |
| Work instruction / job aid / checklist | Task-level detail and memory aids | Front-line staff | Concise, visual | Process owner | With the parent procedure |
| Playbook / runbook | Scenario response (for example incident types) | Incident team | Decision trees with roles | Process and security owners | After exercises and incidents |
| Guideline | Recommended practice and rationale | Practitioners | Explanatory | Program owner | As needed |
| Record / evidence | Proof of execution | Auditors, management | Forms, logs, tickets | n/a | Retention per policy |

```mermaid
flowchart TD
    REG["Laws, Regulations, Contracts"] --> POL
    FW["Frameworks: IEC 62443, NIST, ISO"] --> POL
    RISK["Risk Assessment and Appetite"] --> POL
    POL["Policy - intent and principles"] --> STD["Standards - mandatory measurable requirements"]
    STD --> PRC["Procedures and Work Instructions - how to do it"]
    STD --> ARCH["Reference Architectures and Configuration Baselines"]
    PRC --> REC["Records and Evidence"]
    PRC --> PB["Playbooks and Checklists"]
    REC --> AUD["Audit and Assurance"]
    AUD -. findings .-> POL
    AUD -. findings .-> STD
    AUD -. findings .-> PRC
    INC["Incidents and Exercises"] -. lessons learned .-> PRC
```

#### Identification and Metadata

Every document carries structured metadata so it can be tracked, audited, and linked:

| Field | Purpose |
| --- | --- |
| Document ID (for example POL-001, STD-REM-01, PRC-BKP-01) | Unique, stable identifier; hierarchy visible in the prefix |
| Title, type, version | Identification and change tracking |
| Owner | Person or role accountable for content and upkeep |
| Approver | Authority that approved the release |
| Effective date, next review date | Lifecycle control |
| Scope and applicability | Sites, systems, zones, roles covered |
| Parent and child links | Traceability (policy to standard to procedure) |
| Related frameworks and requirement mappings | Compliance support |
| Classification | Handling rules (documents describing architecture or safety logic are sensitive) |
| Change history | What changed, why, and who approved |

### Policy Development Lifecycle

```mermaid
flowchart TD
    A["1. Identify need: risk, regulation, incident, audit, change"] --> B["2. Assign owner and author team"]
    B --> C["3. Gather requirements and constraints"]
    C --> D["4. Draft with requirement IDs"]
    D --> E["5. Review: technical, safety, operations, legal, audit"]
    E --> F["6. Pilot and validate: walkthrough, dry-run, tabletop"]
    F --> G{"Findings resolved?"}
    G -- "no" --> D
    G -- "yes" --> H["7. Approve at required authority"]
    H --> I["8. Publish and communicate, including offline copies"]
    I --> J["9. Train and attest by role"]
    J --> K["10. Implement, enforce, collect evidence"]
    K --> L["11. Monitor metrics, audit, exercise"]
    L --> M["12. Review, revise, or retire"]
    M --> D
```

#### Step 1: Identify the Need and Scope

Triggers for a new or revised document:

- Risk assessment results (a high-consequence zone lacking a control expectation).
- New or changed regulation, customer contract, insurer requirement, or standard.
- Incident or near miss revealing a gap.
- Audit finding.
- New technology or architecture (cloud connectivity, wireless, remote operations, AI-based analytics).
- Organizational change (acquisition, new site, changed vendor).

Define **scope precisely**: which sites, systems, and roles; what is out of scope; and how it interacts with existing documents.

#### Step 2: Assign Ownership and Authors

- Appoint a **document owner** accountable for accuracy and upkeep (usually the process or function owner, not the author).
- Form a **small author team** combining OT security, control systems engineering, operations, and, where relevant, safety, IT, procurement, and legal.
- Identify **reviewers and approvers** at the start so their expectations are captured early.

#### Step 3: Gather Requirements and Constraints

Collect inputs from:

- **Legal and regulatory obligations** and contractual requirements.
- **Framework requirements** (for example IEC 62443, NIST CSF 2.0, NIST SP 800-82 Rev. 3, ISO/IEC 27001).
- **Risk assessments**, including zone and conduit analysis and process hazard analysis results.
- **Incident and audit history.**
- **Operational constraints:** maintenance windows, shift patterns, process safety time, equipment limitations, vendor support terms, network constraints, and site staffing.
- **Existing documents** and current practices (observe what people actually do, which often differs from what is written).

Interviewing operators and technicians is essential: they identify steps that are impractical, unsafe, or already handled by other controls.

#### Step 4: Draft

Follow the writing rules in the next section, use the templates, and assign a unique ID to each requirement or step that will need traceability or evidence.

#### Step 5: Review

| Reviewer | Focus |
| --- | --- |
| Control systems engineering | Technical feasibility, compatibility with equipment and vendor support |
| Operations / shift supervisors | Practicality, timing, staffing, shift handover impact |
| Safety / HSE / process safety | Safe-state behavior, interaction with safety systems, permits |
| IT security and infrastructure | Consistency with shared services |
| Legal and compliance | Regulatory alignment, notification obligations, record retention |
| Procurement | Contract enforceability of vendor requirements |
| Internal audit | Testability and evidence |

Capture comments in a tracked log and resolve each one with a documented outcome.

#### Step 6: Pilot and Validate

- **Walkthrough:** the intended user performs the procedure aloud or on a test system with the author observing.
- **Dry run in a test or simulated environment,** or during a planned outage, for high-impact procedures.
- **Tabletop exercise** for response documents.
- **Usability check:** step clarity, time to complete, errors, missing prerequisites.
- **Update** the draft with findings before formal approval.

#### Steps 7 to 12: Approve, Publish, Train, Enforce, Monitor, Revise

- **Approval authority** matches the document layer (see hierarchy) and the consequence of the content.
- **Publication** includes announcement, an effective date allowing time to train, and **offline and printed controlled copies** for critical procedures.
- **Training and attestation** by role, with records.
- **Implementation** includes tooling, forms, and integration into work orders and change tickets.
- **Monitoring** uses metrics, sampling, and audits.
- **Revision or retirement** on schedule and on triggers; retire outdated documents formally and remove stale copies.

### Writing Rules for Requirements and Steps

#### Requirement Language

Use consistent normative keywords, defined once in each document:

| Keyword | Meaning |
| --- | --- |
| **shall / must** | Mandatory requirement |
| **shall not / must not** | Mandatory prohibition |
| **should** | Recommended; deviation needs justification |
| **may** | Permitted; optional |

Mandatory statements must be **auditable**, so a reader can decide compliant or not compliant.

#### Quality Rules

- **One requirement per statement,** with a unique ID.
- **Specify who, what, when, and how much** where relevant (owner role, action, timeframe, threshold).
- **Avoid vague terms:** regularly, periodically, promptly, adequate, reasonable, as appropriate, where possible, and "etc." Replace with measurable criteria or a defined process.
- **Use active voice and present tense.**
- **Define terms** once; use them consistently.
- **State applicability** (which zones or criticality tiers) instead of writing exceptions in prose.
- **Avoid embedding technology specifics** in policy; place them in standards or baselines so they can change without policy revision.

**Example rewrites**

| Weak statement | Problem | Stronger statement |
| --- | --- | --- |
| "Vendor access should be monitored where possible." | Optional and vague | "All vendor remote sessions shall be recorded, and recordings shall be retained for 12 months." |
| "Patches will be applied regularly." | No measure or owner | "The OT security lead shall assess each critical vulnerability against process context within 14 days of disclosure and record the decision (patch, mitigate, or accept)." |
| "Backups should be tested periodically." | Vague frequency | "Backups of Tier 1 systems shall be restored to a test environment at least once every 12 months, and results recorded." |
| "Only authorized people may connect devices." | Undefined authorization | "Only devices registered in the OT asset inventory and scanned at an approved station shall be connected to OT networks." |
| "Passwords must be strong." | Undefined | "Interactive accounts shall use unique credentials with a minimum length of 14 characters or an approved stronger authentication method." |

Thresholds in these examples are illustrative; set values from risk assessment and operational constraints.

### Policy Content

#### Recommended Structure

1. Purpose
2. Scope and applicability
3. Definitions
4. Policy principles and statements
5. Roles and responsibilities
6. Exceptions and risk acceptance
7. Compliance, enforcement, and reporting
8. Related documents and references
9. Review and version history

#### Typical OT Policy Domains

| Domain | Example policy statements |
| --- | --- |
| Governance and accountability | Each OT site has a named accountable owner; the OT security program reports to the executive sponsor |
| Risk management | OT cyber risk is assessed by consequence to safety, environment, and production; risk acceptance follows the authority matrix |
| Asset management | All OT assets are inventoried with an owner and criticality rating |
| Network and architecture | OT networks are segmented into zones with controlled conduits; direct internet exposure of OT systems is prohibited |
| Access control | Access is least-privilege, uniquely attributable, and reviewed periodically; remote access uses approved, monitored channels |
| Change and configuration | Changes to OT systems follow management of change and include a security review |
| Vulnerability and patch | Vulnerabilities are assessed in process context; unpatchable systems have documented compensating controls |
| Monitoring and detection | Critical zones are monitored; logs are retained per requirement |
| Incident response | An OT incident response plan exists, integrates safety and operations, and is exercised |
| Backup and recovery | Critical systems have tested backups and documented manual-operation fallbacks |
| Third parties | Third-party access and services meet contractual security requirements |
| Physical security | Control rooms, cabinets, and network closets are physically protected |
| Removable media and transient devices | Only approved devices are connected; scanned before use |
| Wireless and emerging technology | New technologies (cloud, IIoT, AI, private cellular) pass a security review before deployment |
| Awareness and training | Personnel with OT access complete role-based training |
| Exceptions | Deviations require approved, time-limited, compensating-control-backed exceptions |

Keep the policy short (a few pages). Put detail in standards.

### Standards Development

A standard specifies **what must be true**, not the step-by-step **how**. Include:

- Requirement IDs and language rules as above.
- **Applicability by criticality tier or zone** (for example stricter for high-consequence zones).
- **Mappings** to frameworks and regulations.
- **Verification method** for each requirement (how compliance is evidenced).
- **Approved technical baselines** (referenced documents for configuration).

#### Example Standard Excerpt: Remote Access

```yaml
standard:
  id: STD-REM-01
  title: Remote Access Standard
  owner: OT Security Lead
  approver: OT Cybersecurity Steering Committee
  version: 1.5
  applies_to: "All remote access to OT zones by employees, contractors, and vendors"
  parent_policy: POL-001
  requirements:
    - id: REQ-REM-1
      text: "All remote sessions to OT shall traverse the approved access broker in the industrial DMZ."
      tiers: [1, 2, 3]
      verification: "Firewall rule review; broker session logs"
      mappings:
        iec_62443_3_3: ["SR 1.13", "SR 5.1"]      # verify clause numbering against the current edition
        nist_800_53: ["AC-17", "SC-7"]
    - id: REQ-REM-2
      text: "Remote sessions shall require multi-factor authentication using phishing-resistant methods for Tier 1 zones."
      tiers: [1]
      verification: "Identity provider configuration; sample of session logs"
      mappings:
        iec_62443_3_3: ["SR 1.1"]
        nist_800_53: ["IA-2"]
    - id: REQ-REM-3
      text: "Third-party access shall be approved per session against a work order and limited to the approved window, not exceeding 8 hours."
      tiers: [1, 2, 3]
      verification: "Access approval records matched to session logs"
    - id: REQ-REM-4
      text: "Remote sessions to Tier 1 zones shall be recorded and recordings retained for 12 months."
      tiers: [1]
      verification: "Recording samples; retention configuration"
      mappings:
        iec_62443_3_3: ["SR 2.8"]
        nist_800_53: ["AU-2", "AU-11"]
    - id: REQ-REM-5
      text: "Direct connections from the internet to OT devices shall not be permitted."
      tiers: [1, 2, 3]
      verification: "External exposure scans; firewall configuration review"
  exceptions: "Per STD-EXC-01; maximum duration 6 months; compensating controls required"
```

Clause references above are illustrative mappings; confirm current numbering and text in the referenced standards before publication.

### Procedure Development

#### Types of Procedures

| Type | Use |
| --- | --- |
| Standard operating procedure (SOP) | Routine, repeatable tasks |
| Work instruction | Detailed steps for a specific device, tool, or task |
| Checklist | Prevent omissions in multi-step or high-risk tasks |
| Playbook / runbook | Scenario-based response with decision points and roles |
| Emergency / break-glass procedure | Controlled deviation under urgent conditions |
| Handover and shift procedures | Continuity across shifts |

#### Procedure Template

```markdown
# PRC-<AREA>-<NN> <Title>
**Owner:** <role>   **Approver:** <role>   **Version:** <n>   **Next review:** <date>
**Implements:** <REQ-IDs>   **References:** <standards, work instructions>

## 1. Purpose
One or two sentences on what this procedure achieves and why.

## 2. Scope
Systems, zones, sites, and situations covered; explicit exclusions.

## 3. Roles and Responsibilities
Who performs, approves, witnesses, and is informed at each stage.

## 4. Prerequisites
Approvals (work order, change record, permit), tools, access, backups, competence.

## 5. Safety and Process Precautions
Hazards, safe-state requirements, conditions when NOT to proceed, contacts.

## 6. Procedure Steps
Numbered steps; one action per step; decision points; expected result for each critical step.

## 7. Verification
How to confirm the task succeeded and the process is in the expected state.

## 8. Rollback / Abort
Conditions to abort and exact steps to return to the prior state.

## 9. Records
Evidence to capture (ticket IDs, hashes, screenshots, sign-offs) and retention location.

## 10. Revision History
```

#### Writing Procedure Steps for Operators and Engineers

- **One action per step;** start with a verb ("Confirm...", "Select...", "Record...").
- **State the expected result** where a wrong outcome is possible ("The controller shows RUN mode and the checksum matches the approved value.").
- **Use warnings and cautions** before the step they apply to, visually distinct, and only where meaningful.
- **Include decision points** with explicit branches ("If the checksum does not match, stop and go to Section 8").
- **Name the roles and communication points** (who is called before and after critical steps).
- **Specify timing** (maintenance window, hold points).
- **Use two-person verification** for high-consequence actions.
- **Avoid ambiguous references** ("the server"): use asset IDs.
- **Keep steps short enough to follow on the plant floor;** use checklists, diagrams, and screenshots where they help.
- **Provide the document in the form users need:** printed controlled copies at the control room or workshop, laminated job aids, or offline files on approved devices.

#### Process-Safety Gating

Procedures that can influence the process should embed approval and safety checks:

- **Operations approval** before actions that could change or interrupt process behavior (logic download, restart of control-connected hosts, network changes at conduits, isolation of a zone).
- **Safe-state definition:** the state the process should be in before and during the action.
- **Permit and lockout integration** where applicable.
- **Process safety time awareness:** for response procedures, the total time to detect, decide, and act must fit inside the time available before an unsafe condition develops:

$$T_{detect} + T_{decide} + T_{execute} < T_{process\ safety}$$

Where $T_{process\ safety}$ is the time from an initiating event until a hazardous consequence occurs if not corrected. Procedures that cannot meet this budget need automation, pre-authorized actions, or engineering safeguards rather than manual steps.

- **Hold points:** explicit stop-and-confirm steps.
- **Rollback readiness:** a tested route back to a known-good state before starting.

```mermaid
flowchart TD
    S["Start: approved change or work order"] --> P1{"Prerequisites met: backup, rollback plan, window, approvals"}
    P1 -- "no" --> X["Stop and resolve"]
    P1 -- "yes" --> OPS{"Operations and safety approval for this window"}
    OPS -- "no" --> X
    OPS -- "yes" --> ST["Confirm process in defined safe state"]
    ST --> ACT["Perform action - one step at a time"]
    ACT --> V{"Verification passed"}
    V -- "yes" --> REC["Record evidence and close"]
    V -- "no" --> RB["Execute rollback to known-good state"]
    RB --> INC["Log deviation; notify owner; review"]
    INC --> REC
```

#### Example Procedure: Controller Logic Download

```markdown
# PRC-CHG-03 Controller Logic Download
**Owner:** Control Systems Engineering Manager   **Approver:** Plant Manager   **Version:** 1.2
**Implements:** REQ-CHG-2, REQ-CHG-4, REQ-BKP-1   **References:** STD-CHG-01, STD-BKP-01

## 1. Purpose
Apply an approved logic change to a production controller while preserving process
safety, integrity of the running program, and the ability to roll back.

## 2. Scope
PLC and DCS controllers in Tier 1 and Tier 2 zones. Excludes SIS logic, which follows PRC-SIS-01.

## 3. Roles
- Change implementer (control systems engineer): performs the download.
- Verifier (second engineer): independently checks each hold point.
- Shift supervisor (operations): authorizes the window and confirms process state.
- OT security lead: informed; reviews the record for baseline update.

## 4. Prerequisites
4.1 Approved management-of-change record referencing this change, including security review.
4.2 Logic tested offline or in simulation with the test report attached.
4.3 Current controller program exported; hash recorded and stored on the approved repository.
4.4 Rollback package (prior program and configuration) validated and available offline.
4.5 Maintenance window agreed with operations; process conditions permit the change.
4.6 Engineering workstation is the approved, scanned device; access via the approved path.

## 5. Safety and Process Precautions
- DO NOT proceed if the process is in an upset condition or a safety trip is active.
- DO NOT proceed without shift supervisor authorization recorded on the work order.
- Stop and abort if any hold point check fails.

## 6. Steps
6.1  Implementer: Confirm work order, MOC number, and window with the shift supervisor.
6.2  Supervisor: Confirm the process is in the defined state and authorize the download. [HOLD POINT 1]
6.3  Verifier: Confirm hash of the prior program in the repository matches the controller's running program.
6.4  Implementer: Connect via the approved engineering access path. Record the session start time.
6.5  Implementer: Download the approved program. Do not change any other parameters.
6.6  Verifier: Compare the on-controller program hash with the approved release hash.
     Expected: values match. If not, go to Section 8. [HOLD POINT 2]
6.7  Implementer and supervisor: Perform the functional checks in the test plan and confirm alarms and interlocks behave as expected. [HOLD POINT 3]
6.8  Implementer: Return the controller to its normal mode; confirm with the supervisor.
6.9  Implementer: Disconnect and terminate the engineering session.

## 7. Verification
- Program hash matches approved release; configuration matches baseline.
- Functional test results recorded; no unexpected alarms.
- Monitoring shows no anomalous network activity during the window.

## 8. Rollback / Abort
8.1 Notify the supervisor and stop further changes.
8.2 Restore the validated prior program using the rollback package; verify its hash.
8.3 Confirm process behavior with operations before releasing the controller.
8.4 Record the deviation and open an incident or problem ticket.

## 9. Records
MOC number, work order, hashes before and after, test results, names and times of implementer,
verifier, and authorizing supervisor, and any deviations. Retain per records policy.
```

#### OT-Specific Procedure Catalog

| Procedure | Key content and OT-specific considerations |
| --- | --- |
| Remote access request and session | Work-order linkage, approval, time-boxing, broker use, recording, session close and verification, emergency access variant |
| Change management (management of change) with security review | Security questions in the change form, testing, approvals by risk tier, baseline update after change |
| Vulnerability assessment and patching | Intake, process-context assessment, vendor compatibility testing, deployment windows, compensating controls when patching is not possible |
| Backup and restore testing | Scope by criticality, offline copies, restore to test environment, timing, evidence |
| Transient cyber asset and removable media use | Registration, scanning stations, approved devices, logging, handling of vendor laptops |
| Account lifecycle | Provisioning, periodic review, deprovisioning on role change or vendor exit, shared-account exceptions with compensating controls |
| Firewall and conduit rule change | Request, risk review, second-person verification, testing, rollback, documentation |
| Asset onboarding and decommissioning | Inventory entry, baseline, ownership; secure removal, media sanitization |
| Incident response (OT-specific) | Detection triage, decision authority for isolation or shutdown, safety and operations coordination, communication, evidence preservation, recovery, notifications |
| Emergency (break-glass) access | Conditions, authorization, extra logging, mandatory post-use review |
| Monitoring alert triage | Distinguishing process upset, sensor fault, and cyber event; escalation paths |
| Vendor onboarding and offboarding | Security assessment, contract requirements, access provisioning and revocation |
| Physical access to OT areas | Visitor and contractor rules, escort, cabinet and closet key control |
| Shift handover | Open security items, ongoing changes, active alarms or anomalies |

#### Incident Decision Matrix (Illustrative)

OT incident procedures should pre-authorize decisions where time is critical:

| Situation | Immediate action | Authority | Notify |
| --- | --- | --- | --- |
| Suspected malware on an IT-side historian replica | Isolate the replica from the DMZ | OT security lead | Shift supervisor, IT security |
| Unapproved vendor session detected | Terminate session via broker; disable account | OT security lead or control-room engineer | Plant manager, procurement |
| Unexpected logic change on a controller | Do not restart; capture state; alert operations; compare against baseline | Shift supervisor with control systems engineer | Plant manager, OT security lead, safety |
| Loss of visibility to a zone | Confirm process indicators locally; switch to manual monitoring if defined | Shift supervisor | Control systems engineering, OT security |
| Ransomware affecting supervisory servers | Execute pre-approved segmentation at conduit; assess process impact | Incident commander (plant leadership) with OT security lead | Executive sponsor, legal, regulators as required |

The precise matrix depends on the site's process, architecture, and risk assessment.

### Handling OT-Specific Constraints

| Constraint | Documentation approach |
| --- | --- |
| Legacy or unsupported systems | Standard defines a **compensating control catalog** (segmentation, allow-listing, physical controls, monitoring) and requires documented exceptions with expiry |
| Safety instrumented systems | Separate, stricter procedures with independent access control and change authority; no shared credentials or paths with basic control systems |
| 24/7 operations and shift work | Procedures usable at any hour; on-call contacts; handover checklists |
| Remote or unmanned sites | Offline and printed procedures, pre-authorized decision rules, remote execution options with additional controls |
| Air-gapped or intermittently connected systems | Controlled media procedures; documented update paths; local evidence collection |
| Vendor-managed systems | Contract clauses and joint procedures defining responsibility, access, and incident notification |
| Multiple sites with different maturity | Enterprise policy and standards plus **site supplements**; documented variance process |
| Language and literacy | Translated versions, visual aids, pictograms; verify comprehension in training |
| Regulated environments (for example pharmaceutical, nuclear, electric) | Coordinate with quality and compliance systems and document-control rules that already apply |

**Site supplements** allow local detail (device names, contact lists, local contacts) without rewriting enterprise documents. Rule: a supplement may **add** detail or **tighten** requirements but may not weaken them without an approved exception.

### Exceptions and Variances

A documented exception process keeps necessary deviations controlled:

- **Request** with justification, scope (asset, zone, duration), and residual risk.
- **Compensating controls** listed and verified.
- **Approval** by an authority matching residual risk.
- **Time limit and review date;** automatic escalation on expiry.
- **Register** of active exceptions reviewed by the steering body.

### Framework and Regulatory Alignment

| Source | Relevance to policies and procedures |
| --- | --- |
| IEC 62443-2-1 | Security program requirements for asset owners, including documented policies and procedures as part of a security management system [verify current edition and clause structure] |
| IEC 62443-2-3 | Patch management in the industrial automation and control systems environment |
| IEC 62443-2-4 | Requirements for service providers, useful for vendor procedures |
| IEC 62443-3-3 | System security requirements that documents should address |
| NIST CSF 2.0 | Governance outcomes for establishing, communicating, enforcing, and reviewing policy (Govern function, policy category) [verify subcategory identifiers] |
| NIST SP 800-82 Rev. 3 | OT security program and control guidance |
| NIST SP 800-53 Rev. 5 | Each control family begins with a policy-and-procedures control (for example AC-1, CM-1, IR-1), requiring documented policy and procedures for that family |
| ISO/IEC 27001 and 27002 | Information security policy and topic-specific policies as management-system requirements; 27019 for energy sector process control [verify editions] |
| NERC CIP (North American bulk electric system) | Documented policies and procedures required across standards such as CIP-003, CIP-004, CIP-005, CIP-007, CIP-008, CIP-009, CIP-010, and CIP-013 [verify current versions] |
| EU NIS2 | Requires documented cybersecurity risk-management measures, incident handling, and supply-chain security policies, with management accountability |
| Sector regulations and standards | Sector-specific procedure and record requirements (pipelines, water, chemicals, transportation, pharmaceuticals) [verify applicability] |

Maintain a **requirements traceability matrix** that maps each obligation to the standard requirement, procedure, and evidence. One well-written requirement can satisfy several obligations.

### Document Control and Tooling

- **Central repository** with version control, approval workflow, and access control; documents describing architecture, safety logic, or vulnerabilities are sensitive.
- **Docs-as-code option:** store documents in a version-controlled repository with review workflows, automated linting, and generated PDFs, especially for standards and procedures.
- **Offline availability:** controlled printed copies and offline files for incident and outage conditions; a process to update them when versions change.
- **Change history and effective-date control:** users know which version is current.
- **Distribution and attestation tracking:** record who read, trained on, and acknowledged each document.
- **Integration:** link procedures to work orders, change tickets, and CMMS tasks so execution generates evidence automatically.
- **Automated checks:** metadata completeness, overdue reviews, weak requirement language, broken references, and traceability coverage.

### Worked Example: Document Lint and Traceability Check

Document sets decay: reviews lapse, references break, requirements drift into vague language, and procedures stop implementing any requirement. The following Python program lints a small **synthetic** OT document set. It checks metadata (owner, approver, review date), requirement language (mandatory keywords and vague terms), procedure structure (required sections), gating of process-impacting steps, dangling references, and policy-to-procedure traceability. The date is fixed at 2026-09-29.

```python
#!/usr/bin/env python3
"""OT policy/procedure document lint (synthetic data): metadata, requirement language,
procedure structure, process-safety gating, and policy->standard->procedure traceability."""
import re
from datetime import date

TODAY = date(2026, 9, 29)

DOCS = {
    "POL-001": {"type": "policy", "title": "OT Cybersecurity Policy", "owner": "CISO", "approver": "Executive Sponsor",
                "version": "2.1", "next_review": date(2027, 1, 10)},
    "STD-REM-01": {"type": "standard", "title": "Remote Access Standard", "owner": "OT Security Lead",
                   "approver": "Steering Committee", "version": "1.4", "next_review": date(2026, 8, 1),
                   "parent": "POL-001",
                   "requirements": {
                       "REQ-REM-1": "All vendor remote sessions shall use the approved access broker with multi-factor authentication.",
                       "REQ-REM-2": "Sessions should be recorded where possible.",
                       "REQ-REM-3": "Vendor access shall be limited to the approved maintenance window and shall not exceed 8 hours.",
                   }},
    "STD-PATCH-01": {"type": "standard", "title": "Vulnerability and Patch Standard", "owner": "OT Security Lead",
                     "approver": None, "version": "0.9", "next_review": date(2027, 3, 1), "parent": "POL-001",
                     "requirements": {
                         "REQ-PATCH-1": "Critical vulnerabilities shall be assessed against process context within 14 days of disclosure.",
                         "REQ-PATCH-2": "Compensating controls must be documented when a patch cannot be applied.",
                         "REQ-PATCH-3": "Patching should be performed regularly and promptly, as appropriate, etc.",
                     }},
    "PRC-REM-01": {"type": "procedure", "title": "Vendor Remote Session Procedure", "owner": "Control Systems Engineering",
                   "approver": "Plant Manager", "version": "1.1", "next_review": date(2027, 2, 1),
                   "refs": ["STD-REM-01"], "implements": ["REQ-REM-1", "REQ-REM-3"],
                   "sections": ["purpose", "scope", "roles", "prerequisites", "safety_precautions", "steps", "verification", "records"],
                   "steps": [
                       {"text": "Verify approved work order and maintenance window.", "approval": None},
                       {"text": "Enable vendor account on the access broker for the approved window.", "approval": None},
                       {"text": "Restart the jump host to clear stale sessions.", "approval": None},
                       {"text": "Disable the vendor account at window end and confirm session closure.", "approval": None},
                   ]},
    "PRC-BKP-01": {"type": "procedure", "title": "Backup Restore Test Procedure", "owner": "Control Systems Engineering",
                   "approver": "Plant Manager", "version": "1.0", "next_review": date(2026, 12, 1),
                   "refs": ["STD-BKP-01"], "implements": [],
                   "sections": ["purpose", "scope", "roles", "prerequisites", "safety_precautions", "steps", "verification", "rollback", "records"],
                   "steps": [
                       {"text": "Notify operations of the restore test window.", "approval": "operations"},
                       {"text": "Restore the latest backup to the isolated test controller and verify checksum.", "approval": None},
                   ]},
}

WEAK = ["should", "may ", "as appropriate", "where possible", "if possible", "etc", "try to",
        "as needed", "regularly", "periodically", "promptly", "adequate", "reasonable"]
REQUIRED_SECTIONS = ["purpose", "scope", "roles", "prerequisites", "safety_precautions", "steps",
                     "verification", "rollback", "records"]
HIGH_IMPACT = ["restart", "reboot", "download", "isolate", "disable the", "firewall", "write", "setpoint"]

def lint():
    findings = []
    add = lambda d, sev, msg: findings.append((d, sev, msg))
    all_reqs = {}
    for did, d in DOCS.items():
        if not d.get("owner"): add(did, "High", "no owner")
        if not d.get("approver"): add(did, "High", "no approver recorded")
        if d["next_review"] < TODAY: add(did, "Medium", f"review overdue by {(TODAY - d['next_review']).days} days")
        for rid, text in d.get("requirements", {}).items():
            all_reqs[rid] = did
            low = text.lower()
            hits = [w.strip() for w in WEAK if w in low]
            if not re.search(r"\b(shall|must)\b", low): add(did, "Medium", f"{rid}: not mandatory language (no shall/must)")
            if hits: add(did, "Medium", f"{rid}: weak/vague terms {sorted(set(hits))}")
        if d["type"] == "procedure":
            for sec in REQUIRED_SECTIONS:
                if sec not in d["sections"]: add(did, "Medium", f"missing section '{sec}'")
            for i, s in enumerate(d["steps"], 1):
                if any(k in s["text"].lower() for k in HIGH_IMPACT) and s["approval"] != "operations":
                    add(did, "High", f"step {i} is process-impacting ('{s['text'][:40]}...') without operations approval")
            for ref in d.get("refs", []):
                if ref not in DOCS: add(did, "High", f"dangling reference to '{ref}'")
            if not d.get("implements"): add(did, "Medium", "implements no requirement IDs (untraceable)")
    implemented = {r for d in DOCS.values() if d["type"] == "procedure" for r in d.get("implements", [])}
    uncovered = sorted(set(all_reqs) - implemented)
    for r in uncovered: add(all_reqs[r], "Medium", f"{r}: no procedure implements this requirement")
    return findings, len(all_reqs), len(implemented & set(all_reqs))

if __name__ == "__main__":
    findings, n_req, n_cov = lint()
    order = {"High": 0, "Medium": 1}
    for did, sev, msg in sorted(findings, key=lambda f: (order[f[1]], f[0])):
        print(f"[{sev:<6}] {did:<13} {msg}")
    print(f"\nDocuments: {len(DOCS)} | Findings: {len(findings)} "
          f"(High {sum(1 for f in findings if f[1]=='High')}, Medium {sum(1 for f in findings if f[1]=='Medium')})")
    print(f"Requirement traceability coverage: {n_cov}/{n_req} = {100*n_cov/n_req:.1f}%")
```

**Output**

```plaintext
[High  ] PRC-BKP-01    step 2 is process-impacting ('Restore the latest backup to the isolate...') without operations approval
[High  ] PRC-BKP-01    dangling reference to 'STD-BKP-01'
[High  ] PRC-REM-01    step 3 is process-impacting ('Restart the jump host to clear stale ses...') without operations approval
[High  ] PRC-REM-01    step 4 is process-impacting ('Disable the vendor account at window end...') without operations approval
[High  ] STD-PATCH-01  no approver recorded
[Medium] PRC-BKP-01    implements no requirement IDs (untraceable)
[Medium] PRC-REM-01    missing section 'rollback'
[Medium] STD-PATCH-01  REQ-PATCH-3: not mandatory language (no shall/must)
[Medium] STD-PATCH-01  REQ-PATCH-3: weak/vague terms ['as appropriate', 'etc', 'promptly', 'regularly', 'should']
[Medium] STD-PATCH-01  REQ-PATCH-1: no procedure implements this requirement
[Medium] STD-PATCH-01  REQ-PATCH-2: no procedure implements this requirement
[Medium] STD-PATCH-01  REQ-PATCH-3: no procedure implements this requirement
[Medium] STD-REM-01    review overdue by 59 days
[Medium] STD-REM-01    REQ-REM-2: not mandatory language (no shall/must)
[Medium] STD-REM-01    REQ-REM-2: weak/vague terms ['should', 'where possible']
[Medium] STD-REM-01    REQ-REM-2: no procedure implements this requirement

Documents: 5 | Findings: 16 (High 5, Medium 11)
Requirement traceability coverage: 2/6 = 33.3%
```

**Key Points from the example**

- **Traceability was the largest gap.** Only two of six requirements were implemented by any procedure (33.3%). The entire patch standard had no implementing procedure, and the backup procedure claimed no requirement at all, so an auditor could not show how the patch standard is executed.
- **Structural defects are easy to detect mechanically:** an unapproved standard, a review overdue by 59 days, a procedure missing a rollback section, and a reference to a standard (`STD-BKP-01`) that does not exist in the set.
- **Vague language is measurable.** `REQ-REM-2` and `REQ-PATCH-3` fail the mandatory-language check and contain terms such as "where possible", "regularly", "promptly", and "etc.", which make compliance impossible to judge.
- **The process-safety gating check is a crude keyword heuristic and produced false positives.** The backup restore step was flagged because the substring "isolate" matched the word "isolated" in "isolated test controller", which describes a safe test environment rather than an isolation action. Disabling a vendor account and restarting a DMZ jump host are also not obviously process-impacting. In practice this kind of check is a **triage aid that routes candidates to human review**, and the keyword list must be tuned per site; it does not replace judgment by operations and safety reviewers.
- **Limits of the example.** The data is synthetic and small, the thresholds and keyword lists are illustrative, and automated linting cannot assess whether a requirement is *appropriate*, only whether it is *well-formed and traceable*. Use it to keep the document set healthy between human reviews.

### Communication, Training, and Adoption

- **Announce with context:** explain why the document exists, what changes for each role, and the effective date.
- **Role-based training:** short sessions tied to tasks (for example a walk-through of the logic download procedure for control engineers), including vendors and contractors.
- **Attestation and comprehension checks:** record acknowledgment; use scenario questions to confirm understanding rather than only signatures.
- **Embed in workflow:** link procedures in work orders, change forms, and shift logs.
- **Toolbox talks and drills** to keep critical procedures familiar; run response playbook exercises at least annually for critical sites.
- **Feedback channel:** a simple way for operators and technicians to report unclear or impractical steps, with visible follow-up.
- **Leadership behavior:** supervisors follow and enforce documents; exceptions are handled through the process, not informally.

### Measuring Effectiveness

| Metric | Definition | Purpose |
| --- | --- | --- |
| Requirement traceability coverage | Requirements with at least one implementing procedure / total requirements | Ensures standards are executable |
| Review currency | Documents within review date / total documents | Prevents stale content |
| Adherence rate | Sampled executions that followed the procedure and produced complete records / sampled executions | Detects practice gaps |
| Training and attestation completion | Personnel trained and attested / required | Ensures awareness |
| Drill and exercise findings closed | Findings resolved by due date / total | Shows learning |
| Procedure usability | Average completion time, error or deviation count during pilots and audits | Improves design |
| Exception health | Active exceptions past expiry or without compensating controls | Controls drift |
| Change record completeness | OT changes with security review and evidence / total changes | Confirms integration with change control |
| Time to update after trigger | Days from incident or change to updated document | Responsiveness |

Coverage and adherence metrics can be expressed as:

$$\text{Traceability coverage} = \frac{N_{requirements\ with\ procedure}}{N_{requirements}}, \qquad \text{Adherence} = \frac{N_{compliant\ executions}}{N_{sampled\ executions}}$$

Targets depend on criticality and maturity; adherence is best measured by sampling records and observation, not by self-reporting alone.

### Review, Maintenance, and Retirement

- **Scheduled review** (typically annual for policies and standards, and at least annual or more frequent for critical procedures), plus **event-driven review** after incidents, near misses, significant changes, audit findings, new regulations, or technology changes.
- **Lessons-learned loop:** every incident, exercise, and audit produces documented updates or a recorded decision that none are needed.
- **Version control discipline:** retire superseded versions, recall printed copies, and keep an archive for audit.
- **Retirement:** document reasons, confirm no dependent documents, and update references.
- **Periodic rationalization:** merge duplicates, remove obsolete requirements, and simplify wording to reduce burden.

### Implementation Checklist

**Foundation**

- [ ] Document hierarchy, ID scheme, and metadata standard defined
- [ ] Owner and approver assigned for every document
- [ ] Normative language and writing rules published (shall/should/may)

**Development**

- [ ] Requirements gathered from risk assessments, regulations, frameworks, incidents, and operator input
- [ ] Atomic, measurable requirements with unique IDs and verification methods
- [ ] Procedures include prerequisites, safety precautions, hold points, verification, rollback, and records
- [ ] Operations and safety review completed; process-impacting steps gated by approval

**Validation and release**

- [ ] Walkthrough or dry-run of each critical procedure
- [ ] Tabletop exercise for response playbooks
- [ ] Approval at required authority; effective date set
- [ ] Offline and printed controlled copies distributed for critical procedures

**Adoption and assurance**

- [ ] Role-based training and attestation completed
- [ ] Procedures linked to work orders and change tickets; evidence captured automatically where possible
- [ ] Traceability matrix maintained (regulation, standard, procedure, evidence)
- [ ] Exception process operating with expiry dates
- [ ] Automated document linting and periodic audits in place

**Maintenance**

- [ ] Scheduled and event-driven reviews defined
- [ ] Lessons learned feed document updates
- [ ] Retirement and archive process defined

### Common Pitfalls

- **Writing for auditors instead of users.** Long, abstract documents that operators never read are bypassed in practice.
- **Copying enterprise IT policies unchanged.** Requirements such as immediate patching or aggressive scanning can be unsafe or impossible for OT.
- **No safety or operations review.** Procedures that ignore process state and safe conditions can cause the outages they are meant to prevent.
- **Vague requirements.** Words such as "regularly" and "as appropriate" make compliance unverifiable and enforcement arbitrary.
- **Broken traceability.** Standards with no implementing procedures, and procedures that implement nothing, create audit gaps and hidden risk.
- **Documents only available online.** During a ransomware event or network outage, critical procedures must still be accessible.
- **Unowned documents.** Without an owner and review date, content quietly becomes wrong.
- **No pilot.** Unvalidated procedures fail at the worst time.
- **Permanent exceptions.** Exceptions without expiry and compensating controls become de facto policy.
- **One-size-fits-all for every site.** Ignoring differences in criticality and capability yields either over-burdening low-risk sites or under-protecting critical ones; use tiers and site supplements.
- **Treating publication as completion.** Without training, integration into workflows, and monitoring, adoption stays low.

**Conclusion**

Policy and procedure development for OT is the discipline of turning risk decisions into instructions that people can follow safely in a live industrial environment. A sound approach uses a clear hierarchy (policy, standards, procedures, records), well-formed and measurable requirements, procedures designed with operators and safety in mind, explicit process-safety gates and rollback, offline availability for critical steps, validation before release, and a lifecycle that keeps documents current through reviews, incidents, and audits. Traceability from obligation to requirement to procedure to evidence makes the program auditable and improvable, and simple automated checks, as in the lint example, help detect decay early while leaving judgment about safety and appropriateness with the engineers, operators, and approvers who own the process.

**Related Topics**

- Building an OT cybersecurity governance program and steering committee charters
- Management of change (MOC) integration with security review for OT
- Exception, waiver, and risk acceptance process design
- Cyber PHA and integrating cyber scenarios into process hazard analysis
- IEC 62443-2-1 security program requirements and IEC 62443-2-3 patch management
- NIST SP 800-53 "-1" policy and procedures controls and NIST CSF 2.0 policy outcomes
- OT incident response playbooks and decision authority matrices
- Vendor and third-party access procedures and contract requirements (IEC 62443-2-4)
- Backup, restore, and recovery procedure testing for control systems
- Transient cyber asset and removable media control procedures
- Docs-as-code, document control, and automated compliance evidence
- Training, competency, and attestation programs for OT personnel