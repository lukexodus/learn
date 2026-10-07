## Simulated ICS Incident Response Exercises


### Overview

Simulated ICS incident response (IR) exercises are structured, controlled rehearsals in which operations, engineering, security, IT, legal, communications, and management practice detecting, triaging, containing, and recovering from a cyber incident affecting Industrial Control Systems (ICS) and Operational Technology (OT). Exercises range from discussion-based tabletops to technical drills in a lab or simulated environment. Their purpose is to test plans, decision authority, communication paths, and technical procedures before a real event, while keeping people, processes, and the plant safe.

**Key Points**

- The primary goal is to expose gaps in plans, roles, tooling, and skills. A well-run exercise that reveals many gaps is a success, not a failure.
- Process safety takes precedence over cyber containment in OT. Exercises must rehearse the question "is the process in a safe state?" before any isolation or shutdown decision.
- Exercises use synthetic data, simulated devices, or isolated labs. They must never be executed as live attacks against production control systems, and any technical injects run only on systems you own or are explicitly authorized to use.
- Exercise formats, tooling, and expectations vary by organization, sector, and regulator. [Unverified] Confirm any regulatory exercise requirements (for example, under NERC CIP-008, NIS2, or sector directives) against current text.

### Exercise Types

| Type | Description | Strengths | Limitations | Typical Duration |
| --- | --- | --- | --- | --- |
| Discussion-based seminar or workshop | Guided review of plans, roles, and policies | Low cost, good for onboarding | Little decision pressure | 1 to 2 hours |
| Tabletop exercise (TTX) | Facilitated scenario with injects and group discussion | Tests decisions and communication | Does not test technical execution | 2 to 4 hours |
| Functional exercise | Specific functions (for example, notification, escalation) performed for real, without full deployment | Validates procedures and contact paths | Partial realism | Half day |
| Technical drill in lab | Hands-on response using simulated ICS, logs, and tools | Builds practical skills, tests tooling | Lab fidelity limits | Half to full day |
| Purple team exercise | Red and blue collaborate on simulated adversary behavior in a lab | Detection engineering and rapid feedback | Requires skilled staff and strict scoping | 1 to several days |
| Full-scale or multi-organization exercise | Coordinated exercise across sites, vendors, regulators, or sector partners | Tests inter-organization coordination | High cost and planning effort | 1 or more days |
| Cyber range or simulator-based exercise | Platform-driven scenarios with virtual plants and networks | Repeatable, scalable | Platform cost and licensing | Varies |

**Key Points**

- Start with tabletops, then progress to functional and technical drills as maturity grows.
- Mix formats across a year, and rotate scenarios so different teams and shifts participate.

### Exercise Lifecycle

```mermaid
flowchart TD
    A[Define objectives and scope] --> B[Assemble planning team and safety review]
    B --> C[Design scenario and injects]
    C --> D[Prepare environment, materials, and ground rules]
    D --> E[Brief participants and observers]
    E --> F[Conduct exercise with facilitator and controllers]
    F --> G[Hot wash: immediate feedback]
    G --> H[After-action report and improvement plan]
    H --> I[Assign owners and deadlines]
    I --> J[Update plans, playbooks, tools, and training]
    J --> K[Retest gaps in next exercise]
    K --> A
```

### Planning the Exercise

#### Objectives

Objectives should be specific and measurable. Examples:

| Objective | Measure |
| --- | --- |
| Validate operator-to-security escalation | Time from anomaly recognition to security notification |
| Test authority to isolate a network segment | Decision made, by whom, within a target time |
| Exercise regulatory notification decisions | Clock log maintained, correct recipients identified |
| Practice restoring a controller configuration from backup | Restore completed within recovery time objective (RTO) |
| Evaluate evidence preservation practice | Forensic images and logs captured without unsafe actions |
| Assess communications with vendors and management | Message consistency and timeliness |

#### Roles

| Role | Responsibility |
| --- | --- |
| Exercise director | Owns objectives, approves scope, and stops the exercise if needed |
| Facilitator | Runs the scenario, delivers injects, and manages discussion |
| Controllers | Guide participants and adjust pace, especially in technical drills |
| Evaluators and observers | Record actions, timing, and gaps against objectives |
| Safety officer | Reviews scenario and injects, and ensures no real process is affected |
| Players | Operators, engineers, security analysts, IT, management, legal, communications |
| Scribe | Records decisions, timeline, and open issues |
| White cell | Simulates external parties (regulators, vendors, media, customers) |

#### Ground Rules

1. The exercise is simulated. No real production changes, shutdowns, or isolations occur unless a separately authorized functional element requires it.
2. A clear "real-world emergency" phrase or signal stops the exercise so genuine events take priority.
3. Participants act as they would in a real incident, using real plans and contact lists where feasible.
4. Blame-free discussion. Findings target processes, not individuals.
5. Exercise data and reports are confidential, since they reveal weaknesses.
6. Any hands-on element is confined to an isolated lab or simulated environment you own.

### Scenario Design

A good scenario is plausible, relevant to the site's processes, and paced through injects that force decisions.

#### Scenario Components

| Component | Description |
| --- | --- |
| Narrative | Background, threat context, and starting conditions |
| Assumptions | What participants can assume about the environment |
| Injects | Timed events or information that advance the scenario |
| Expected actions | What a good response looks like for each inject |
| Decision points | Points where authority, tradeoffs, or escalation are required |
| Complications | Additional pressures such as shift change, missing staff, or vendor unavailability |
| Success indicators | Observable behaviors tied to objectives |

#### Example Scenario Themes

| Theme | Learning Focus |
| --- | --- |
| Ransomware on the corporate network approaching the OT boundary | Segmentation decisions, precautionary shutdown, regulatory clocks |
| Suspicious remote vendor session on an engineering workstation | Remote access control, credential handling, verification |
| Unexpected controller stop or logic change | Anomaly recognition, safe-state verification, forensic preservation |
| Compromised historian or DMZ server | Containment without affecting operations |
| Infected removable media at a maintenance workstation | Media handling, scope determination |
| Loss of view on HMIs during an operation | Manual operation procedures, communication with field staff |
| Supply chain compromise via a vendor update | Vendor coordination, integrity verification, rollback |
| Insider misuse of privileged access | Access revocation, HR and legal coordination |

Scenarios should remain descriptive at the level of observable symptoms and decisions. They do not need, and should not include, functional attack code or exploit details.

#### Inject Timeline Example

**Example**

Scenario: ransomware indicators on the business network at a water treatment site.

| Time (T+) | Inject | Expected Response |
| --- | --- | --- |
| 00:00 | Help desk reports file servers encrypting in the business network | Security triage begins, OT operations alerted as a precaution |
| 00:20 | Historian replica in the DMZ stops responding | Assess DMZ impact, review conduit traffic, avoid unplanned OT changes |
| 00:40 | Operator reports slow HMI response and an unfamiliar pop-up | Treat as possible OT impact, verify process safe state, notify supervisor |
| 01:00 | Media contacts the company about "a cyberattack" | Route to communications lead, use approved holding statement |
| 01:20 | Executive asks whether to shut down treatment | Decision authority applied, safety and regulatory implications weighed |
| 01:40 | Regulator notification deadline discussed | Clock log reviewed, legal and compliance prepare early notification |
| 02:10 | Vendor offers remote support | Verify identity, follow approved remote access procedure |
| 02:40 | Backups located but restore untested | Restoration planning, prioritization, and risk discussion |

Times and events are illustrative.

### Technical Drill Environment

Technical drills run in an isolated lab or simulator so that participants can practice using real tools without process risk.

| Component | Purpose |
| --- | --- |
| Virtual multi-zone network | Enterprise, DMZ, operations, control zones with a virtual firewall |
| Soft PLC and simulated process | Provides normal process behavior to monitor and protect |
| HMI or SCADA and historian VMs | Realistic operator and engineering views |
| Passive monitoring stack | Zeek, Suricata, or similar on mirrored traffic |
| Central logging | Log platform receiving firewall, host, and monitoring data |
| Pre-recorded or synthetic events | Sanitized captures and logs replayed to simulate suspicious activity |
| Snapshots and backups | Reset the lab between runs and practice restoration |

**Key Points**

- Prefer replaying sanitized recordings or generating benign synthetic anomalies (for example, a new simulated master, an unusual polling rate, an unexpected write from your own test client) over running any real malicious tooling.
- Keep the lab disconnected from production and the internet, and use lab-only credentials.
- Snapshot before each run so the environment can be reset and repeated.

#### Example Technical Tasks for Responders

| Task | Skill Practiced |
| --- | --- |
| Identify the new talker in mirrored traffic | Packet analysis and baseline comparison |
| Determine whether a write command came from an approved host | Communication matrix use |
| Isolate a lab segment through a firewall rule change | Containment through change control |
| Preserve logs and take a VM snapshot before remediation | Evidence preservation |
| Export controller logic and compare it with the stored baseline | Integrity verification |
| Restore an HMI or PLC project from backup | Recovery and RTO measurement |
| Document the timeline from logs | Investigation and reporting |

### Safety-First Decision Practice

Exercises should rehearse the OT-specific decision sequence.

| Decision | Considerations |
| --- | --- |
| Is the process in a safe state? | Operator verification, independent safety system status, manual control readiness |
| Can we continue operating? | Loss of view or control, risk of manipulation, redundancy |
| Should we isolate a segment? | Process dependencies, impact of losing data flows, who authorizes |
| Should we shut down? | Safety, environmental, regulatory, and financial consequences |
| What must not be touched? | Devices whose power-cycling or wiping could destroy evidence or cause unsafe states |
| Who is informed and when? | Internal escalation, regulators, customers, insurers, law enforcement |

**Key Points**

- Include a scenario in which the correct answer is to keep operating under heightened monitoring, as well as one in which a controlled shutdown is warranted.
- Practice manual operation and communication with field staff when HMIs are unavailable.

### Evaluation and Metrics

| Metric | Definition | Interpretation |
| --- | --- | --- |
| Time to recognize | From first symptom to declared suspicion of a cyber cause | Shorter indicates better awareness |
| Time to escalate | From recognition to notification of security and management | Indicates escalation path effectiveness |
| Time to containment decision | From escalation to a documented decision | Indicates decision clarity and authority |
| Time to restore | From containment to recovery of a defined function | Compare with RTO |
| Notification accuracy | Correct recipients and content within target time | Tests regulatory readiness |
| Plan adherence | Share of plan steps followed or consciously deviated from with rationale | Tests plan usability |
| Participation | Share of invited roles and shifts represented | Confirms coverage |

An average response time across $n$ exercise runs is:

$$\bar{T} = \frac{1}{n}\sum_{k=1}^{n} T_k$$

and improvement between two exercises can be expressed as:

$$I = \frac{\bar{T}_{prev} - \bar{T}_{curr}}{\bar{T}_{prev}} \times 100\%$$

[Inference] With small numbers of exercises and varying scenario difficulty, changes in these metrics are indicative only, so pair them with qualitative findings.

**Key Points**

- Measure against objectives, and record both what happened and what should have happened.
- Do not compare timings across scenarios of different complexity without noting the difference.

### Conducting the Exercise

1. **Opening briefing**: objectives, ground rules, roles, safety and stop signals, and how injects will be delivered.
2. **Scenario introduction**: read the starting narrative and confirm assumptions.
3. **Inject delivery**: the facilitator releases injects at planned intervals, adapting pace to discussion.
4. **Decision capture**: the scribe records decisions, who made them, and the rationale.
5. **Controller guidance**: controllers nudge players back on track without giving away answers.
6. **White cell play**: simulate regulators, media, vendors, and customers with scripted or improvised messages.
7. **Complications**: introduce unavailable staff, conflicting information, or system failures to test resilience.
8. **Closing**: end at the planned time or when objectives are met.
9. **Hot wash**: immediately gather participant reactions while memory is fresh.

### After-Action Reporting

#### Report Structure

| Section | Content |
| --- | --- |
| Executive summary | Objectives, headline strengths, key gaps |
| Exercise overview | Date, scope, participants, scenario summary |
| Timeline | Injects and observed actions |
| Findings | Strengths and gaps, each tied to an objective |
| Root causes | Why each gap occurred (process, tooling, training, authority) |
| Recommendations | Specific corrective actions |
| Improvement plan | Owner, priority, due date, and verification method per action |
| Appendices | Inject list, attendance, evaluator notes |

#### Finding Template

```plaintext
Finding ID:       AAR-2026-07
Objective:        Validate authority to isolate a network segment
Observation:      Participants disagreed on who could authorize isolating the
                  DMZ; decision took 35 minutes
Impact:           Delayed containment in the scenario
Root cause:       Decision authority not documented in the OT IR plan
Recommendation:   Add explicit authority matrix, including out-of-hours deputies
Owner:            OT security manager
Due date:         [date]
Verification:     Retest in next tabletop, target decision within 10 minutes
Priority:         High
```

**Key Points**

- Every finding needs an owner, a date, and a way to verify closure, otherwise the exercise produces a report and no improvement.
- Feed results into the incident response plan, playbooks, training, and risk register.
- Share sanitized lessons with the wider organization and, where appropriate, sector information sharing groups.

### Exercise Progression and Maturity

| Stage | Focus | Typical Formats |
| --- | --- | --- |
| Foundational | Awareness of plan, roles, and contacts | Seminars, basic tabletops |
| Developing | Decision-making and cross-team coordination | Scenario tabletops with IT, OT, and legal |
| Established | Technical execution and tool use | Lab drills, functional exercises |
| Advanced | Realistic adversary behavior and detection tuning | Purple team lab exercises, cyber range events |
| Optimizing | Multi-site, vendor, and regulator integration | Full-scale and cross-organization exercises |

### Exercise Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 250" role="img" aria-label="Inject timeline and decision points">
<title>Exercise Inject Timeline with Decision Points (svg_diagram)</title>
<rect width="700" height="250" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Exercise Inject Timeline with Decision Points (svg_diagram)</text>
<line x1="50" y1="120" x2="660" y2="120" stroke="#1a1a1a" stroke-width="3" />
<g font-family="sans-serif" font-size="11" text-anchor="middle" fill="#1a1a1a">
<circle cx="80" cy="120" r="9" fill="#2563eb" />
<text x="80" y="98">T+00</text>
<text x="80" y="148">Initial</text>
<text x="80" y="162">report</text>



```
<circle cx="210" cy="120" r="9" fill="#2563eb" />
<text x="210" y="98">T+40</text>
<text x="210" y="148">HMI anomaly</text>
<text x="210" y="162">reported</text>

<rect x="290" y="105" width="30" height="30" transform="rotate(45 305 120)" fill="#f59e0b" />
<text x="305" y="98">T+80</text>
<text x="305" y="160">Decision:</text>
<text x="305" y="174">isolate or continue?</text>

<circle cx="420" cy="120" r="9" fill="#2563eb" />
<text x="420" y="98">T+100</text>
<text x="420" y="148">Regulator</text>
<text x="420" y="162">clock discussed</text>

<rect x="490" y="105" width="30" height="30" transform="rotate(45 505 120)" fill="#f59e0b" />
<text x="505" y="98">T+130</text>
<text x="505" y="160">Decision:</text>
<text x="505" y="174">notify and disclose?</text>

<circle cx="620" cy="120" r="9" fill="#16a34a" />
<text x="620" y="98">T+160</text>
<text x="620" y="148">Recovery</text>
<text x="620" y="162">planning</text>
```

</g>
<text x="350" y="225" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Blue circles = injects. Orange diamonds = decision points. Green = recovery. Illustrative timings.</text>
</svg>

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Exercise scope not safety reviewed | Risk of real process disturbance | Safety officer approval and clear ground rules |
| Only IT participates | OT decision paths untested | Include operators, engineers, and supervisors |
| Scenario too technical or too vague | Disengagement or shallow discussion | Match detail to audience and objectives |
| Facilitator gives away answers | Gaps remain hidden | Trained facilitators and controllers |
| No stop mechanism for real events | Confusion during genuine incidents | Agreed stop phrase and monitoring of real alerts |
| Blame culture | Participants withhold candor | Explicit blame-free rules |
| No after-action follow-through | Repeated findings | Owners, deadlines, and retest in the next exercise |
| Same scenario every time | Predictable responses | Rotate scenarios and complications |
| Ignoring night shifts and contractors | Coverage gaps | Schedule for all shifts and include third parties |
| Using real malware or live attacks in production | Safety and legal exposure | Use synthetic data, replays, and isolated labs only |
| Outdated contact lists and plans | Failures under pressure | Verify contacts and plan versions before each exercise |
| Overloading a single exercise | Shallow coverage | Limit to a few clear objectives |

### Implementation Roadmap

1. **Secure sponsorship** from operations, security, and executive leadership, and involve the safety function.
2. **Review the IR plan and playbooks** to identify what to test.
3. **Set annual exercise calendar** mixing tabletops, functional exercises, and lab drills.
4. **Define objectives and metrics** for each exercise.
5. **Build or select the lab or simulator** for technical drills, isolated from production.
6. **Train facilitators, controllers, and evaluators.**
7. **Run a pilot** at one site or with one team, and refine.
8. **Deliver exercises** on every shift and include vendors, legal, and communications where relevant.
9. **Produce after-action reports** and track corrective actions to closure.
10. **Retest and progress** to more complex formats as capability matures.

### Conclusion

Simulated ICS incident response exercises convert written plans into practiced capability. Effective programs progress from tabletops to lab-based technical drills, keep process safety at the center of every decision, use synthetic data and isolated environments, define measurable objectives, and close the loop through after-action reports with owned, verified corrective actions. Regular, varied exercises involving operations, engineering, security, legal, and leadership reveal gaps in authority, communication, tooling, and recovery before a real incident does, and they build the shared understanding and confidence needed to respond safely under pressure.

**Related Topics**

- Tabletop exercise design and inject development for OT
- Building an isolated ICS lab for technical response drills
- Purple team exercises with simulated ICS adversary behavior
- Incident response plan and playbook development for OT
- Forensic evidence preservation on ICS devices and networks
- Backup and restore testing for controller logic and HMI projects
- Cyber ranges and simulator platforms for ICS training
- Regulatory notification exercises and clock management
- After-action reporting and corrective action tracking
- Safety and security convergence in emergency response