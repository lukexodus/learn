## Security Awareness Training for Operations Staff


### Overview

Security awareness training for operations staff is the structured program through which plant operators, control room personnel, maintenance technicians, and shift supervisors learn to recognize, avoid, and report cyber threats affecting Industrial Control Systems (ICS) and Operational Technology (OT) environments. Unlike enterprise IT awareness programs, OT-focused training must account for safety-critical processes, availability-first priorities, shift-based staffing, legacy equipment, and the physical consequences of cyber incidents.

**Key Points**

- Operations staff are both the most exposed human layer (they physically interact with HMIs, engineering workstations, removable media, and field devices) and the most valuable detection layer (they notice abnormal process behavior first).
- Training must align with the safety culture already present in industrial sites. Cybersecurity is framed as an extension of process safety, not a competing concern.
- Regulatory and standards frameworks (IEC 62443, NIST SP 800-82, NIST SP 800-53 AT family, NERC CIP-004, NIS2, TSA pipeline directives) require or strongly recommend documented awareness and role-based training.
- Effectiveness is measured through behavior change and incident reporting quality, not merely course completion rates.

### Why Operations Staff Require Distinct Training

| Dimension | Enterprise IT Staff | OT Operations Staff |
| --- | --- | --- |
| Primary priority | Confidentiality | Safety and availability |
| Typical workstation | Managed laptop, patched regularly | HMI or engineering station, often legacy, rarely patched |
| Threat exposure | Phishing, credential theft, ransomware | Removable media, vendor remote access, social engineering of shift staff, insider misuse, phishing |
| Consequence of error | Data loss, downtime | Equipment damage, environmental release, injury, loss of life |
| Work pattern | Office hours | 24/7 shift rotation, on-call, field work |
| Learning environment | Desk, LMS on laptop | Control room, field, limited or no internet on OT network |
| Culture | Productivity-driven | Procedure-driven, safety-first |

**Key Points**

- Content that says "never click links" or "report and shut down your machine" can be unsafe in OT. Instructions must be reconciled with operating procedures (for example, never power off an HMI mid-process without supervisor authorization).
- Training that ignores shift patterns will miss night and weekend crews, who often carry the highest risk because of reduced supervision.

### Regulatory and Standards Landscape

#### IEC 62443

IEC 62443-2-1 (security program requirements for asset owners) requires that personnel are made aware of security policies and receive training appropriate to their roles. IEC 62443-2-4 extends similar expectations to service providers and integrators, who frequently have privileged access to control systems.

#### NIST Frameworks

- **NIST SP 800-82 Rev. 3** recommends security awareness and role-based training for ICS personnel, including operators and maintenance staff.
- **NIST SP 800-53 Rev. 5, AT family**: AT-2 (Literacy Training and Awareness), AT-3 (Role-Based Training), AT-4 (Training Records).
- **NIST Cybersecurity Framework 2.0**: the Protect function includes Awareness and Training (PR.AT).

#### Sector and Regional Requirements

- **NERC CIP-004** (North American bulk electric system): requires security awareness reinforcement at least quarterly, role-based training before access is granted, and personnel risk assessments.
- **NIS2 Directive** (EU): management bodies are required to undergo cybersecurity training, and entities must promote cyber hygiene practices among staff.
- **TSA Security Directives** (US pipelines and rail): require cybersecurity training programs as part of the security program. [Unverified] Exact requirements change between directive revisions, so confirm the current text.

**Key Points**

- Requirements differ by jurisdiction and sector. Organizations should map their program against every applicable framework and keep evidence for auditors.
- Regulatory minimums are a floor. Mature programs exceed them with scenario-based and hands-on training.

### Program Design

#### Training Needs Analysis

Before building content, perform a structured needs analysis:

1. **Inventory roles**: control room operators, field operators, maintenance technicians, instrumentation and control (I&C) engineers, shift supervisors, contractors, and vendor support staff.
2. **Map access and privileges**: what each role touches (HMI, PLC programming ports, removable media, remote access tools, safety instrumented systems).
3. **Map threat scenarios to roles**: which attack paths depend on each role's decisions.
4. **Assess baseline knowledge**: use short surveys, tabletop discussions, or simulated phishing to establish a starting point.
5. **Identify constraints**: shift schedules, language and literacy diversity, OT network isolation, union agreements, and available training time.

#### Learning Objectives (Example)

After training, operations staff should be able to:

- Recognize phishing, vishing, and pretexting attempts directed at plant personnel.
- Apply removable media handling rules, including scanning at a sheep-dip (kiosk) station.
- Follow vendor and contractor access procedures, including escort and session approval.
- Identify anomalous HMI or process behavior that may indicate a cyber event.
- Execute the initial reporting procedure without taking unsafe unilateral action.
- Maintain physical security discipline (badging, tailgating prevention, locked cabinets).

### Role-Based Training Tiers

| Tier | Audience | Depth | Frequency |
| --- | --- | --- | --- |
| Foundation | All plant personnel, including contractors | General awareness, reporting, physical and media hygiene | Onboarding plus annual |
| Operator | Control room and field operators | HMI hygiene, abnormal behavior recognition, incident escalation | Onboarding plus semi-annual |
| Maintenance and Engineering | I&C, electrical, and maintenance technicians | Secure change practices, laptop and tool hygiene, backup and restore, vendor access | Onboarding plus semi-annual |
| Supervisory | Shift leads, plant managers | Decision authority in incidents, communications, safety versus security tradeoffs | Annual plus exercises |
| Third-party | Vendors, integrators, contractors | Site rules, remote access rules, media and laptop policy | Before each engagement or annually |

### Core Curriculum Modules

#### Module 1: OT Threat Landscape for Non-Specialists

- What ICS and OT are and why they differ from IT.
- Real-world incident case studies, described at the level of lessons learned rather than attack mechanics. Examples commonly used in curricula include the 2015 and 2016 Ukrainian power grid attacks, the 2021 Colonial Pipeline ransomware incident (which caused an IT-side compromise that led to a precautionary operational shutdown), and the Triton/TRISIS malware targeting safety instrumented systems.
- How attackers reach operations: phishing to IT then pivot, compromised vendor access, infected media, exposed remote access.

#### Module 2: Social Engineering Recognition

- Phishing (email), smishing (SMS), vishing (phone), and pretexting (impersonation).
- Plant-specific pretexts: a caller claiming to be the vendor support engineer asking for a temporary account, a "safety inspector" requesting access to the control room, or an "IT technician" asking an operator to read out a password.
- Verification habits: call-back using a known number, check identity with the supervisor, never share credentials.

**Example**

Scenario: At 02:30 a night-shift operator receives a call from someone claiming to be the DCS vendor's support desk. The caller says a critical patch must be applied immediately and asks the operator to enable a remote session.

Correct response:

1. Do not enable any remote access.
2. Note the caller's name, number, and stated request.
3. Notify the shift supervisor and follow the vendor access procedure (which requires pre-approved sessions).
4. Log the event through the reporting channel.

#### Module 3: Removable Media and Portable Device Hygiene

- Why USB drives and maintenance laptops are a primary vector into isolated networks.
- Policy: only approved, labeled media; scan every device at a kiosk before connecting to any OT asset; no personal devices or phone charging on OT workstations.
- Handling found media: never plug in; hand it to security.

#### Module 4: Credential and Access Discipline

- No shared or written-down passwords on HMIs, and no default credentials.
- Understanding why shared operator accounts are sometimes operationally necessary, and how compensating controls (physical access control, session logging, badge-based login) reduce the risk.
- Multi-factor authentication where deployed, and correct use of privileged accounts.

#### Module 5: Vendor and Remote Access Awareness

- All remote sessions must be requested, approved, monitored, and terminated through the sanctioned gateway.
- Escort requirements for on-site vendors.
- Recognize unapproved remote tools installed on OT hosts and report them.

#### Module 6: Recognizing Abnormal Behavior

Operations staff know normal process behavior better than any tool. Training teaches them to treat unexplained anomalies as potentially cyber-related:

- HMI displays that disagree with field instruments or local gauges.
- Unexpected setpoint changes, mode changes, or alarm floods.
- Controllers or HMIs restarting without maintenance activity.
- Unfamiliar windows, pop-ups, or slow responsiveness on operator stations.
- Loss of view or loss of control with no obvious hardware cause.

**Key Points**

- The default reaction to an anomaly must be to maintain safe process operation first, then report. Staff should never assume an anomaly is "just a glitch."
- Reporting a false alarm must carry zero penalty. A blame culture suppresses reporting.

#### Module 7: Physical Security and Insider Risk

- Tailgating prevention, visitor escort, and challenge procedures for unfamiliar people.
- Locking control cabinets and engineering workstations.
- Awareness that insiders (including disgruntled or coerced staff) are a risk, and how to raise concerns through appropriate channels without stigmatizing colleagues.

#### Module 8: Incident Reporting and Escalation

- Who to call, in what order, and what information to provide (time, asset, observed behavior, actions already taken).
- Integration with existing safety escalation paths.
- What not to do: do not power-cycle, disconnect, or wipe equipment unless the documented procedure or a supervisor directs it, because doing so can destroy forensic evidence or trigger unsafe process states.

### Reporting and Escalation Flow

```mermaid
flowchart TD
    A[Operator observes anomaly or suspicious contact] --> B{Is the process in an unsafe state?}
    B -- Yes --> C[Execute safety procedure first]
    B -- No --> D[Maintain normal safe operation]
    C --> E[Notify shift supervisor]
    D --> E
    E --> F[Record time, asset, symptoms, actions taken]
    F --> G[Report to OT security or SOC contact]
    G --> H{Cyber incident suspected?}
    H -- Yes --> I[Activate OT incident response plan]
    H -- No --> J[Log as operational issue and close with feedback]
    I --> K[Coordinate with safety, engineering, and management]
    J --> L[Feedback to reporter]
    K --> L
```

### Delivery Methods

| Method | Strengths | Limitations |
| --- | --- | --- |
| Instructor-led sessions | Interactive, adaptable, builds trust | Scheduling across shifts |
| Toolbox talks and shift briefings (5 to 10 minutes) | Fit existing safety routines, high frequency | Limited depth |
| E-learning (LMS) | Scalable, trackable | OT staff may lack desk access; low engagement if generic |
| Tabletop exercises | Practice decisions and communication | Needs facilitation effort |
| Simulated phishing and vishing campaigns | Measures real behavior | Must be run ethically; avoid punitive use |
| Hands-on labs or simulators (ICS testbed) | Highly memorable, safe practice | Cost and setup |
| Posters, signage, screen savers, kiosk prompts | Continuous reinforcement | Passive, easily ignored |

**Key Points**

- Blend methods. Short, frequent, contextual reinforcement outperforms a single annual course.
- Deliver on every shift, and provide materials in the languages staff actually use.
- Use the site's own terminology, equipment names, and photos to increase relevance.

### Implementation Roadmap

1. **Secure sponsorship**: obtain executive and plant manager backing, and involve the safety department.
2. **Form a working group**: OT engineering, operations, HSE, IT security, HR, and training.
3. **Perform needs analysis** (see Program Design).
4. **Develop or adapt content** using real site scenarios.
5. **Pilot** with one shift or unit and collect feedback.
6. **Roll out** across all shifts, including contractors.
7. **Measure and improve** with metrics (see below).
8. **Maintain records** for compliance and audits.

### Metrics and Measurement

Track leading and lagging indicators:

| Metric | Type | Interpretation |
| --- | --- | --- |
| Training completion rate by role and shift | Coverage | Confirms reach, including night crews |
| Assessment scores (pre and post) | Knowledge | Shows learning gain |
| Simulated phishing click rate | Behavior | Falling trend suggests improvement |
| Simulated phishing report rate | Behavior | Rising trend matters more than click rate |
| Time from event to report | Behavior | Shorter is better |
| Number of voluntary security reports | Culture | Increase often indicates healthier reporting culture |
| Removable media policy violations | Compliance | Falling trend expected |
| Incidents with human-factor root cause | Outcome | Lagging indicator |

A simple training gain measure can be expressed as normalized gain:

$$g = \frac{S_{post} - S_{pre}}{100 - S_{pre}}$$

where $S_{pre}$ and $S_{post}$ are pre-training and post-training assessment scores in percent. A value of $g$ closer to 1 indicates that most of the possible improvement was achieved.

Phishing resilience can be tracked with a report-to-click ratio:

$$R = \frac{N_{reported}}{N_{clicked} + 1}$$

where $N_{reported}$ is the number of staff who reported the simulated message and $N_{clicked}$ is the number who interacted with it. The added 1 avoids division by zero. This is a program-specific heuristic rather than a standardized metric.

[Inference] Combining several indicators gives a more reliable picture than any single number, because click rates can fluctuate with simulation difficulty rather than genuine skill.

### Common Challenges and Mitigations

| Challenge | Mitigation |
| --- | --- |
| Shift work and limited time | Micro-learning during shift handover; rotating sessions |
| Perception that cyber is IT's problem | Link to safety outcomes; use plant-relevant incidents |
| Training fatigue | Vary formats, keep content short and specific |
| Low computer literacy or language barriers | Visual, hands-on, and multilingual materials |
| Blame culture | Publicly reward reporting; keep simulations non-punitive |
| No LMS access from OT network | Deliver in classrooms, on tablets, or via printed materials |
| Contractor turnover | Mandatory site induction with a short verified briefing |
| Conflict between IT and OT rules | Joint policy development so instructions never contradict operating procedures |

### Tabletop Exercise Example

**Example**

Objective: test operator and supervisor response to suspected malicious activity on an HMI.

Scenario injects (facilitator reads one at a time):

1. An operator notices the HMI showing a tank level that disagrees with the local gauge.
2. A second HMI shows an unfamiliar remote-session indicator.
3. The vendor's help desk calls unexpectedly, offering to "fix the issue remotely."
4. IT reports unusual outbound traffic from the plant DMZ.

Discussion questions:

- What is the first action for the operator, and who authorizes each subsequent action?
- How is process safety preserved if view or control is uncertain?
- Who can approve isolating the plant network segment?
- How is communication handled with management, regulators, and the vendor?

**Output**

The exercise produces a short after-action report listing gaps in procedures, contact lists, decision authority, and training content, feeding directly into the next training cycle.

### Sample Policy Fragment for Operators

```plaintext
Removable Media Rule (example wording)
1. Only company-issued, labeled media may be used in the control system area.
2. All media must be scanned at the designated kiosk before use.
3. Personal phones, drives, and chargers must not be connected to any OT asset.
4. Found or unknown media must be handed to Security and never connected.
5. Any suspected infection or policy breach must be reported to the shift supervisor immediately, without penalty for good-faith reports.
```

### Program Lifecycle

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 200" role="img" aria-label="Awareness program lifecycle">
<title>Awareness Program Lifecycle (svg_diagram)</title>
<rect width="720" height="200" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Awareness Program Lifecycle (svg_diagram)</text>
<g font-family="sans-serif" font-size="13" text-anchor="middle" fill="#1a1a1a">
<rect x="20" y="70" width="110" height="60" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="75" y="105">Assess Needs</text>
<rect x="160" y="70" width="110" height="60" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="215" y="105">Design Content</text>
<rect x="300" y="70" width="110" height="60" rx="8" fill="#fef9c3" stroke="#a16207" />
<text x="355" y="105">Deliver</text>
<rect x="440" y="70" width="110" height="60" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="495" y="105">Measure</text>
<rect x="580" y="70" width="110" height="60" rx="8" fill="#ede9fe" stroke="#6d28d9" />
<text x="635" y="105">Improve</text>
</g>
<g stroke="#1a1a1a" stroke-width="2" fill="none">
<line x1="130" y1="100" x2="160" y2="100" />
<line x1="270" y1="100" x2="300" y2="100" />
<line x1="410" y1="100" x2="440" y2="100" />
<line x1="550" y1="100" x2="580" y2="100" />
<path d="M635 130 L635 170 L75 170 L75 130" />
</g>
</svg>

### Best Practices Summary

- Tie every message to safety and reliability outcomes that operators already value.
- Keep instructions consistent with operating and emergency procedures.
- Train every shift and every contractor, and document it.
- Emphasize reporting over blame, and reward early reporting.
- Reinforce continuously with short, site-specific content rather than relying on annual courses alone.
- Run tabletop exercises that include both operations and IT security.
- Review content at least annually and after any significant incident, threat change, or system change.
- Behavior may vary across sites, sectors, and jurisdictions, so tailor the program to local regulations and risk assessments.

### Conclusion

Effective security awareness training for operations staff treats operators and technicians as the first line of detection and defense rather than as a weakness. By aligning content with safety culture, tailoring it by role and shift, emphasizing recognition and reporting, and measuring behavior rather than attendance, organizations reduce the likelihood that a single human decision leads to a process-impacting cyber incident, while satisfying the training expectations of IEC 62443, NIST, NERC CIP, NIS2, and similar frameworks.

**Related Topics**

- Role-based access control and privileged access management in OT
- Incident response planning and tabletop exercises for ICS
- Vendor and third-party risk management in OT environments
- Removable media control and sheep-dip station design
- Insider threat programs in industrial organizations
- Security culture metrics and maturity models
- IEC 62443-2-1 security management system requirements
- NERC CIP-004 personnel and training compliance
- Social engineering simulations for industrial workforces
- Safety and security convergence (HAZOP and cyber PHA)