## Tabletop Exercises and OT Specific Drills


### Overview

A **tabletop exercise (TTX)** is a discussion-based simulation in which participants walk through a hypothetical incident scenario, describing the actions, decisions, and communications they would perform, without touching live systems. An **OT-specific drill** is an operations-based exercise that involves hands-on activity on real, staged, or simulated industrial systems, such as restoring a controller from backup, switching to manual operation, or isolating a network zone.

Industrial environments need exercises that differ from those used in enterprise IT. An OT incident involves the physical process, safety systems, operators, engineers, and often regulators and the public. Response decisions such as isolating a segment or rebooting a device can themselves create hazards or halt production. Exercises are the safest way to discover these conflicts before a real incident does.

The exercise taxonomy used by the U.S. Homeland Security Exercise and Evaluation Program (HSEEP) divides exercises into discussion-based (seminars, workshops, tabletops, games) and operations-based (drills, functional exercises, full-scale exercises). NIST SP 800-84 uses a similar structure for IT plans and capabilities, and NIST SP 800-82 and ISA/IEC 62443 emphasize preparedness and tested response capabilities for OT.

**Key Points**

- Tabletops test decisions, roles, communication, and plan clarity; drills test technical procedures and muscle memory.
- OT exercises must include operations, engineering, safety, and IT security participants, not only the security team.
- The goal is to find gaps in plans, authority, visibility, and recovery capability, not to assess individual performance.
- Every exercise should end with documented findings and tracked corrective actions.

### Exercise Types Compared

| Type | Format | Live Systems Touched | Typical Duration | Primary Purpose |
| --- | --- | --- | --- | --- |
| Seminar or workshop | Presentation and discussion | None | 1 to 3 hours | Introduce plans, roles, and concepts |
| Tabletop exercise | Facilitated scenario discussion | None | 2 to 4 hours | Validate decisions, escalation, communications |
| Drill | Single-function, hands-on practice | Test bench, simulator, or staged system | 1 to 4 hours | Practice a specific technical procedure |
| Functional exercise | Simulated event with real activation of teams and tools | Usually none or limited | Half day to full day | Test coordination across functions |
| Full-scale exercise | Realistic multi-team response | May include production under strict controls | Full day or more | Test end-to-end response |
| Purple team or adversary emulation | Red team activity with defenders observing or responding | Test environment, or production under strict controls | Days to weeks | Test detection and response against realistic techniques |

Durations are typical planning figures rather than fixed requirements.

### Why OT Exercises Differ from IT Exercises

| Dimension | IT Exercise Emphasis | OT Exercise Emphasis |
| --- | --- | --- |
| Primary concern | Data confidentiality and service restoration | Human safety, environmental protection, process continuity |
| Containment | Isolate hosts, disable accounts, block traffic | Isolation may trigger trips or unsafe states; must be coordinated with operations |
| Decision authority | CISO or incident commander | Shared with plant manager, operations lead, and safety officer |
| Recovery | Rebuild from image, restore from backup | Restore controller logic, verify process state, re-validate safety functions |
| Fallback | Failover to backup systems | Manual operation, local control, or safe shutdown |
| Regulators | Data protection authorities | Sector regulators, environmental and safety agencies |
| Evidence handling | Disk and memory forensics | Limited logging; forensics constrained by device capability and uptime demands |

### Objectives and Design Principles

Well-designed exercises begin with measurable objectives. Examples for OT:

- Validate that operators can recognize and report suspected cyber-induced process abnormalities.
- Confirm who has authority to disconnect the IT/OT boundary and under what conditions.
- Test transition to manual operations for a defined duration.
- Verify that verified, offline backups of controller logic and HMI projects exist and can be restored.
- Exercise communication with regulators, vendors, insurers, and the public.
- Identify dependencies between IT services (Active Directory, DNS, patch servers) and OT functions.

Design principles:

1. **Objective-driven:** Each scenario inject maps to a stated objective.
2. **Realistic but bounded:** Scenarios reflect plausible threats to the site without becoming implausible.
3. **Blame-free:** Participants speak candidly only when they will not be penalized for gaps that surface.
4. **Safety first:** Live drills must never create genuine hazards. Every hands-on activity requires a safety review and abort criteria.
5. **Cross-functional:** Include IT, OT engineering, operations, safety, maintenance, management, legal, communications, and key vendors.
6. **Repeatable and improving:** Run exercises on a schedule, and track whether prior findings were fixed.

### Exercise Lifecycle

```mermaid
flowchart TD
    A["1. Define objectives and scope"] --> B["2. Select participants and roles"]
    B --> C["3. Develop scenario and injects"]
    C --> D["4. Prepare materials and safety review"]
    D --> E["5. Conduct exercise"]
    E --> F["6. Hot wash (immediate debrief)"]
    F --> G["7. After-action report"]
    G --> H["8. Corrective action plan with owners and dates"]
    H --> I["9. Track closure and retest"]
    I --> A
```

### Roles in an Exercise

| Role | Responsibility |
| --- | --- |
| Exercise sponsor | Provides authority, resources, and executive backing |
| Exercise director or lead planner | Owns design, objectives, schedule, and logistics |
| Facilitator | Guides discussion, delivers injects, keeps time, ensures participation |
| Scribe or recorder | Captures decisions, questions, gaps, and timings |
| Evaluators or observers | Assess performance against objectives |
| Players | Respond as they would in a real incident |
| Subject matter experts | Provide technical accuracy for injects and answer factual questions |
| Safety officer (for drills) | Has authority to stop any activity that could create a hazard |
| White cell or control cell | Simulates parties not present (regulators, vendors, media, the adversary) |

**Participants for an OT tabletop typically include:** control room operators, shift supervisors, process and controls engineers, maintenance leads, the plant manager, the site safety or EHS lead, IT security and network staff, the SOC or incident response lead, legal, communications, procurement or vendor management, and where relevant a representative from a system integrator or equipment vendor.

### Building the Scenario

A scenario contains a narrative, a timeline, and **injects**: pieces of new information or events introduced at planned moments to prompt decisions.

#### Scenario Selection Guidance

Scenarios should reflect the site's actual risk profile. Common OT scenario themes:

| Theme | Description |
| --- | --- |
| Ransomware on the IT network with OT dependency | Enterprise systems encrypted; uncertainty about OT exposure; decision whether to isolate OT |
| Ransomware reaching OT Windows hosts | HMIs, historians, or engineering workstations encrypted |
| Unauthorized controller changes | Unexpected logic download or mode change detected |
| Manipulated process values | Operators see readings inconsistent with field observations |
| Compromised vendor remote access | Third-party session behaves abnormally |
| Loss of visibility | HMIs or historian unavailable; operators blind |
| Safety system anomaly | Unexpected safety trip or suspected tampering with a safety instrumented system |
| Supply chain compromise | Malicious or faulty update delivered through a trusted channel |
| Insider misuse | Privileged engineer or contractor misuses access |
| Physical and cyber combined | Physical intrusion combined with a cyber event |

**Example: Tabletop scenario outline (water treatment facility)**

```plaintext
Scenario title : Suspected tampering with chemical dosing setpoints
Facility       : Municipal water treatment plant (hypothetical)
Objective(s)   : Test escalation between operations and IT security;
                 test manual dosing fallback; test regulator notification

T+00:00  Inject 1  Operator notices chlorine dosing setpoint differs from
                   the approved value; no work order exists.
T+00:20  Inject 2  SOC reports a vendor VPN session active outside the
                   agreed maintenance window.
T+00:40  Inject 3  A second dosing station shows the same discrepancy.
                   Operators question whether HMI values are trustworthy.
T+01:00  Inject 4  Local media contacts the utility about "water quality
                   concerns" posted on social media.
T+01:30  Inject 5  Lab sample results are due in two hours; sampling
                   staff ask whether to trust automated readings.
T+02:00  Inject 6  Vendor states the session was legitimate but cannot
                   provide a technician name.

Discussion questions per inject:
 - Who is notified, and in what order?
 - Who may disable remote access, and how quickly?
 - Do we switch to manual dosing? Who authorizes it?
 - What do we tell the regulator and the public, and when?
 - How do we establish trusted process values?
```

The scenario intentionally avoids technical exploit detail. Tabletops test decisions and coordination, not attack mechanics.

### Injects: Design Patterns

| Inject Type | Purpose | Example |
| --- | --- | --- |
| Information inject | Provide new facts | "Firewall logs show an unfamiliar outbound connection from a Level 3 host." |
| Decision inject | Force a choice | "Do you isolate the IT/OT boundary now, accepting loss of historian data?" |
| Complication inject | Add friction | "The primary incident response contact is unreachable." |
| Escalation inject | Increase severity | "A second site reports similar symptoms." |
| Resource inject | Constrain capability | "The only engineer with the controller programming software is offsite." |
| External inject | Bring in outside parties | "A regulator requests a status update within one hour." |
| Red herring | Test critical thinking | "An alarm that looks related is actually a failing sensor." |

### Conducting a Tabletop

**Suggested structure for a half-day tabletop:**

| Segment | Content |
| --- | --- |
| Opening (15 min) | Introductions, ground rules, objectives, scope, and the statement that discussion is blame-free |
| Situation briefing (10 min) | Baseline facility state and starting assumptions |
| Scenario modules (2 to 3 hours) | Injects delivered sequentially, each followed by facilitated discussion |
| Break (10 to 15 min) | Between modules |
| Hot wash (20 to 30 min) | Immediate participant feedback on strengths and gaps |
| Close (10 min) | Next steps and timeline for the report |

**Facilitation techniques:**

- Ask "who, what, when, how" questions: Who decides? What information do you need? How would you know?
- Ask for the documented procedure rather than for recollection; note where documents and practice differ.
- Draw quieter participants, especially operators, into discussion.
- Surface assumptions ("We would just restore from backup") and test them ("Where is the backup, who verified it, when was it last tested?").
- Record unanswered questions as findings rather than resolving them on the spot.

### OT-Specific Drills

Drills are hands-on and target specific technical capabilities. In OT they should generally be run on a test bench, simulator, training system, or spare hardware unless a rigorous safety review authorizes live activity.

| Drill | Description | Typical Environment |
| --- | --- | --- |
| Controller restore | Restore PLC logic and configuration from backup to a spare or test controller; verify integrity | Spare PLC, test bench |
| HMI or SCADA server rebuild | Rebuild a server from golden image and restore its project and configuration | Virtualized or spare hardware |
| Manual operations transition | Operators run the process using manual controls, local panels, or paper procedures for a defined period | Live (under strict controls) or simulator |
| Network isolation | Execute the procedure to disconnect the IT/OT boundary and confirm essential functions continue | Test segment, or live during planned window |
| Remote access shutdown | Disable vendor and remote connections and confirm the disconnection | Live, with operations aware |
| Backup verification | Confirm that offline backups exist, are current, and are readable | Live (read-only verification) |
| Alert triage | Analysts and operators respond to a simulated anomaly alert injected into monitoring tools | Test or monitoring lab |
| Log and evidence collection | Practice collecting logs and images without disturbing operation | Lab or staged host |
| Communication cascade | Test call trees, out-of-band communication, and alternate contact methods | Live (notification only) |
| Safety system verification after recovery | After restore, confirm safety functions operate as designed | Test environment or planned outage |

**Example: Controller restore drill checklist**

```plaintext
Drill        : PLC logic restore from offline backup
Environment  : Spare controller of same model on test bench
Safety note  : Not connected to any production I/O or network

Pre-conditions
 [ ] Safety officer has approved the drill plan
 [ ] Spare controller firmware matches production version
 [ ] Backup file identified with recorded hash and creation date

Steps
 1. Retrieve backup from offline storage (record time and person)
 2. Verify file integrity against recorded hash
 3. Connect engineering workstation to test controller
 4. Load logic and configuration
 5. Compare downloaded logic against golden reference
 6. Verify tags, I/O mapping, and communication settings
 7. Record total elapsed time and any deviations

Success criteria
 - Restore completed within target recovery time
 - Logic comparison shows no unexplained differences
 - Personnel followed the documented procedure without undocumented steps

Findings to record
 - Missing software licenses or versions
 - Backup gaps (stale, missing, unreadable)
 - Undocumented dependencies (specific cables, dongles, passwords)
```

A recorded hash can be compared using a standard command on the engineering workstation:

```bash
sha256sum plc_backup_2026-01-15.zip
# Compare the output to the hash recorded when the backup was created
```

### Measuring Exercise Performance

Metrics turn exercises into comparable, improvable results.

| Metric | Meaning |
| --- | --- |
| Time to detect (TTD) | Time from event start to recognition |
| Time to escalate | Time from recognition to notification of the right decision-makers |
| Time to decide | Time to reach a containment or continuation decision |
| Recovery time observed | Measured time for a restore drill |
| Procedure adherence | Fraction of documented steps followed correctly |
| Gap count and severity | Number of findings, ranked by risk |
| Corrective action closure rate | Fraction of prior findings closed by their due date |

Recovery time can be compared against the target using:

$$\text{RTO gap} = T_{\text{observed}} - T_{\text{RTO}}$$

A positive RTO gap means the observed recovery exceeded the recovery time objective. Exercise results give an empirical check on whether stated RTOs and recovery point objectives (RPOs) are achievable.

### After-Action Reporting

The **After-Action Report (AAR)** records what happened, what was expected, what gaps were found, and what will be done. It typically contains:

- Exercise overview: objectives, scope, date, participants, scenario summary
- Analysis of each objective: strengths, areas for improvement
- Findings with references to root cause (plan gap, training gap, tooling gap, authority gap)
- Prioritized recommendations
- An **Improvement Plan** with owner, due date, and success measure per action

**Example: Finding record**

```plaintext
Finding ID     : TTX-2026-04
Objective      : Confirm authority to isolate IT/OT boundary
Observation    : Three participants named three different people as
                 having authority to disconnect the boundary.
Impact         : Delayed containment during real incident
Root cause     : Authority not written into the incident response plan
Recommendation : Define and document decision authority, including
                 delegates, and communicate it to shift supervisors
Owner          : Plant manager and IT security lead
Due date       : Within 60 days
Verification   : Retest during next tabletop
```

### Common Findings in OT Exercises

These patterns recur frequently; their prevalence at any given site varies.

- Unclear decision authority for isolating IT and OT
- Incident response plans written for IT, with no OT procedures
- Backups that are stale, untested, stored on the same network as production, or missing for some controllers
- Lack of a current, accurate asset inventory
- Operators unsure whether or how to report suspected cyber issues
- No out-of-band communication if corporate email or telephony is affected
- Dependence on IT services (directory, DNS, time sync) that OT cannot function without
- Vendor contact details and agreements that do not cover incident support
- Manual operating procedures that are outdated or never practiced
- Regulatory reporting obligations and timelines not understood
- Limited logging, making scoping and forensics difficult

### Integrating with Standards and Frameworks

| Framework | Relevance |
| --- | --- |
| NIST SP 800-82 | Guidance on OT security, including incident response planning |
| NIST SP 800-84 | Guide to test, training, and exercise programs for IT plans and capabilities (adaptable to OT) |
| NIST SP 800-61 | Incident handling guidance |
| ISA/IEC 62443 | Requirements for incident response capability and testing within security programs |
| HSEEP | Exercise design, conduct, evaluation, and improvement planning methodology |
| NERC CIP-008 | Requires incident response plans and testing for applicable entities in the North American bulk electric system |
| MITRE ATT&CK for ICS | Source of realistic adversary techniques for scenario design |
| NIS2 and sector regulations | Obligations for incident reporting and risk management in applicable sectors |

Specific requirements, testing frequencies, and reporting deadlines depend on jurisdiction and sector; verify against current regulatory text.

### Safety Considerations for Live Exercises

Live OT drills carry real risk and require additional controls:

1. **Formal safety review** and approval by operations and the safety officer before any live activity.
2. **Defined abort criteria** and an authority who can stop the exercise at any time.
3. **Change management alignment:** treat the drill as a planned change with the appropriate approvals.
4. **Clear labeling** of exercise communications (for example, "EXERCISE, EXERCISE") to prevent real-world confusion.
5. **Never inject real malicious code or disruptive traffic** into production control networks.
6. **Avoid overlap** with critical production periods, maintenance outages, or environmental sensitivities.
7. **Rollback plan** ready before starting any activity that changes state.
8. **Notification** of relevant parties, such as regulators or emergency services, if the drill could be mistaken for a real event.

### Program Maturity

```mermaid
flowchart LR
    A["Level 1<br/>Ad hoc tabletop<br/>(IT-led, generic scenario)"] --> B["Level 2<br/>Annual OT tabletop<br/>(cross-functional)"]
    B --> C["Level 3<br/>Regular drills on test bench<br/>(restore, isolation, manual ops)"]
    C --> D["Level 4<br/>Integrated functional exercises<br/>(vendors, regulators, executives)"]
    D --> E["Level 5<br/>Continuous improvement<br/>(metrics, purple team, live-controlled drills)"]
```

A common progression is to begin with a facilitated tabletop, convert its findings into targeted technical drills, and then combine those into larger functional exercises as capability grows. Frequency should reflect risk, regulatory requirements, staff turnover, and the rate of change in the environment.

### Best Practices

1. **Start with a clear objective**, and design injects to test it.
2. **Bring operators to the table.** Their knowledge of process behavior is essential and often absent from IT-led exercises.
3. **Use documents in the exercise.** Participants should reference the actual incident response plan, call lists, and procedures.
4. **Test the boundary and dependencies** between IT and OT, including shared services.
5. **Practice manual operation** and verify that procedures are current.
6. **Validate backups by restoring them.** A backup that has never been restored is unproven.
7. **Include third parties** such as vendors, integrators, and managed service providers.
8. **Record and close findings.** An exercise without tracked corrective action delivers little value.
9. **Rotate scenarios** to cover different threats and different sites or units.
10. **Refresh after change:** Re-run relevant exercises after organizational changes, major upgrades, or real incidents.

**Conclusion**

Tabletop exercises and OT-specific drills convert written incident response plans into demonstrated capability. Tabletops expose gaps in authority, communication, and decision-making across IT, operations, safety, and management, while drills validate the technical procedures needed to contain and recover, such as controller restoration, boundary isolation, and manual operation. Because OT incidents affect physical processes, exercises must be designed around safety, involve operators and engineers, and avoid introducing risk into production systems. Consistent measurement, after-action reporting, and tracked corrective actions turn each exercise into measurable improvement.

**Related Topics**

- OT incident response plan development
- Manual operations and safe shutdown procedures
- Backup and recovery strategy for controllers, HMIs, and historians
- Recovery time and recovery point objectives for industrial processes
- Purple teaming and adversary emulation for OT
- Cyber ranges and OT testbeds
- Regulatory reporting and stakeholder communication during OT incidents
- Vendor and third-party incident coordination
- Digital forensics in OT environments
- Lessons learned and continuous improvement programs