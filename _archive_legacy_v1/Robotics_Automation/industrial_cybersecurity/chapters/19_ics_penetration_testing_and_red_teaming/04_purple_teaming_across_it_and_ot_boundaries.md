## Purple Teaming Across IT and OT Boundaries


### Overview

**Purple teaming** is a collaborative security exercise in which an offensive team (red) and a defensive team (blue) work together, often in real time, to test and improve detection and response capability against specific adversary techniques. Unlike a traditional red team engagement, where the offensive team operates covertly and the defensive team is evaluated on whether it notices, purple teaming is explicitly cooperative: findings are shared immediately, detection gaps are identified together, and rules or processes are tuned iteratively during the same engagement.

**Cross-boundary purple teaming** extends this model across the IT/OT boundary: exercising and validating detection and response for techniques that begin in the enterprise network and progress toward, or directly target, operational technology. This is necessary because many real-world ICS incidents (ransomware reaching OT hosts, precautionary shutdowns triggered by IT compromise, remote-access abuse) originate in or transit through IT before affecting the physical process.

**Key Points**

- Purple teaming is collaborative and iterative; its output is improved detection coverage and response procedures, not a single pass/fail report.
- Cross-boundary purple teaming specifically targets the handoff points between IT and OT: the industrial DMZ, remote access paths, shared credentials, and data flows such as historian replication.
- On the OT side, technique execution is generally simulated, emulated, or performed in a lab rather than executed live against production controllers, consistent with the safety constraints of ICS testing.
- Success is measured by detection and response improvement (time to detect, time to escalate, alert quality), not by "getting in."

### Purple Teaming versus Related Exercise Types

| Exercise Type | Collaboration Model | Primary Goal | Typical OT Applicability |
| --- | --- | --- | --- |
| Red team | Red operates covertly; blue is evaluated | Test real-world detection and response under realistic conditions | Limited on OT; live techniques against production controllers are generally avoided |
| Blue team (defense only) | No adversary simulation | Improve monitoring, hardening, and response readiness | Common; baseline for OT security operations |
| Purple team | Red and blue collaborate openly and iteratively | Validate and improve specific detections and responses | Well suited to OT when technique execution is scoped to safe, simulated, or lab-based methods |
| Tabletop exercise | Discussion only, no technical execution | Validate decisions, plans, and coordination | Widely used in OT due to inherent safety |
| Adversary emulation | Red follows a specific threat actor's known techniques | Test defenses against a realistic, named threat profile | Can be combined with purple teaming for OT-relevant threat actors |

### Why the IT/OT Boundary Is a Priority Target for Purple Teaming

The industrial DMZ and its surrounding controls are where the majority of real-world ICS-impacting incidents actually begin or pass through, rather than originating deep inside Level 0-1 OT. Testing detection and response at this boundary yields disproportionate value.

| Boundary Element | Why It Matters |
| --- | --- |
| Industrial DMZ (Level 3.5) | Mediates all traffic between IT and OT; a primary chokepoint for detection |
| Remote access and VPN paths | Common entry point for both legitimate vendors and attackers using stolen credentials |
| Shared or reused credentials | Enables lateral movement from IT accounts into OT-adjacent systems |
| Historian replication and data diodes | Legitimate data flow that can be abused or can mask malicious activity if not monitored |
| Jump hosts and engineering workstations with dual connectivity | High-value targets since compromise can provide a path into Level 2/3 OT |
| Active Directory and shared IT services consumed by OT | A compromise of shared authentication infrastructure can cascade into OT-dependent systems |

### Methodology

```mermaid
flowchart TD
    A["1. Define objectives and threat scenarios"] --> B["2. Select techniques<br/>(mapped to ATT&CK and ATT&CK for ICS)"]
    B --> C["3. Scope execution environment<br/>(production IT, OT lab/twin, or hybrid)"]
    C --> D["4. Baseline current detection capability"]
    D --> E["5. Execute technique<br/>(red team, in coordination with blue)"]
    E --> F["6. Observe and record detection<br/>(blue team, in real time)"]
    F --> G["7. Immediate discussion<br/>(what fired, what didn't, why)"]
    G --> H["8. Tune detection rule or process"]
    H --> I["9. Re-execute to validate improvement"]
    I --> J["10. Document and report"]
    J --> B
```

#### Phase 1: Objectives and Threat Scenario Selection

Objectives should reflect the organization's actual threat model and prior findings from tabletop exercises, risk assessments, or real incidents. Common cross-boundary objectives:

- Validate detection of lateral movement from a compromised IT workstation toward the industrial DMZ.
- Confirm that unauthorized access attempts to the historian replica or jump host generate an alert.
- Test whether use of a decommissioned or shared vendor VPN account is detected.
- Validate that data exfiltration attempts from the historian or engineering workstation are flagged.
- Confirm response procedures are followed correctly when an alert originates in OT-adjacent infrastructure.
- Test whether ransomware-like behavior on IT systems triggers appropriate, coordinated OT precautionary response.

#### Phase 2: Technique Selection

MITRE ATT&CK (for the IT portion) and MITRE ATT&CK for ICS (for the OT portion) provide a shared vocabulary for selecting realistic, specific techniques rather than vague scenarios.

| Stage | Example ATT&CK (Enterprise) Technique | Example ATT&CK for ICS Technique |
| --- | --- | --- |
| Initial access (IT) | Phishing | Exploit Public-Facing Application |
| Credential access (IT) | OS Credential Dumping | Valid Accounts |
| Lateral movement (IT to DMZ) | Remote Services, Lateral Tool Transfer | Remote Services |
| Discovery (DMZ/OT boundary) | Network Service Discovery | Network Connection Enumeration |
| Collection (OT) | — | Point and Tag Identification, I/O Image |
| Impact (OT) | — | Impair Process Control, Loss of View, Denial of Control |

**Example: Cross-boundary technique chain for a purple team scenario**

```plaintext
Scenario: Ransomware precursor with OT-adjacent lateral movement

Step 1 (IT)          Simulated phishing payload executed on a standard
                      IT workstation (non-production, or a designated
                      test account on production with prior approval)
Step 2 (IT)          Credential harvesting from the compromised host
                      using a known technique, executed in a controlled
                      manner (for example, a scripted simulation rather
                      than live credential theft tooling on production)
Step 3 (IT to DMZ)   Attempted authentication to the industrial DMZ
                      jump host using a harvested (test) credential
Step 4 (DMZ)         Attempted RDP or SSH session from jump host toward
                      an OT engineering workstation
Step 5 (OT, lab only) If Step 4 succeeds in the exercise, technique
                      execution against the actual engineering
                      workstation function (for example, opening
                      programming software) is performed only in a lab
                      replica, never on the production workstation
```

Steps 1 through 4 may be executed against production IT and DMZ infrastructure with appropriate authorization, since these are standard IT/network assets. Step 5, touching OT functionality, is deliberately redirected to a lab or twin, consistent with ICS penetration testing safety principles.

#### Phase 3: Scoping the Execution Environment

| Segment | Typical Execution Approach |
| --- | --- |
| Enterprise IT (Level 4/5) | Standard red team techniques, on production with authorization |
| Industrial DMZ (Level 3.5) | Careful, authorized technique execution; this is often the most valuable segment to test live |
| Site operations (Level 3) | Selective live testing on non-critical hosts, or lab-based |
| Supervisory and control (Level 2/1) | Simulated or lab-based; live technique execution against production HMIs or controllers avoided |
| Safety systems | Excluded from active technique execution; assessed via tabletop and architecture review only |

#### Phase 4: Baselining Detection Capability

Before execution, document what detections are believed to exist for each planned technique (SIEM rules, OT network monitoring alerts, EDR signatures, manual monitoring procedures). This baseline is what the exercise will test against.

#### Phase 5 and 6: Execution and Real-Time Observation

The defining characteristic of purple teaming is that the blue team observes in real time, ideally with the red team narrating actions as they occur (sometimes called "purple team choreography"), rather than being tested blind. For cross-boundary exercises, this typically means:

- A shared communication channel (separate from production channels) where the red team announces each step.
- Blue team analysts watching their actual tools (SIEM, OT network monitoring platform, EDR console) to see whether, and how quickly, each step is detected.
- Operations and engineering observers present for any step that approaches or touches OT systems, with authority to pause the exercise.

#### Phase 7: Immediate Discussion

After each technique or chain segment, the team discusses:

- Did any detection fire? If so, was the alert accurate, timely, and actionable?
- If nothing fired, why not? Missing data source, missing rule logic, misconfigured sensor placement, or a genuine visibility gap?
- Did the alert route to the right team? Would an OT-relevant IT alert have reached operations, or vice versa?
- Was the response procedure followed, and did it make sense given the actual technique?

#### Phase 8 and 9: Tuning and Re-Execution

Detection improvements identified during discussion are implemented (a new correlation rule, an adjusted threshold, a new log source onboarded) and the same technique is re-executed to confirm the gap is closed. This tight feedback loop is what distinguishes purple teaming from a one-time red team assessment.

**Example: Before and after a tuning cycle**

```plaintext
Technique: Authentication to industrial DMZ jump host using a
           credential not previously associated with that account's
           normal source host

Before:
 - No alert generated; SIEM correlation rule only checked for
   "failed login threshold," not "authentication from unusual source"

Tuning action:
 - New correlation rule added: alert when a jump host authentication
   succeeds from a source IP not in the account's 30-day baseline

Re-execution result:
 - Alert generated within 45 seconds of the test authentication
 - Alert routed to SOC queue; OT liaison notified per updated playbook
```

#### Phase 10: Documentation and Reporting

Reports for cross-boundary purple team exercises typically include:

- Techniques executed, mapped to ATT&CK and ATT&CK for ICS identifiers
- Environment used for each technique (production, DMZ, lab, or twin)
- Detection results before and after tuning
- Response procedure observations, including handoffs between IT SOC and OT operations
- Metrics: time to detect, time to escalate, time to correct decision
- Residual gaps requiring further investment (tooling, staffing, log sources)
- Recommendations prioritized by risk to the physical process, consistent with OT risk assessment practice

### Metrics for Cross-Boundary Purple Teaming

| Metric | Definition |
| --- | --- |
| Time to detect (TTD) | Time from technique execution to alert generation |
| Time to triage | Time from alert to analyst assessment of severity |
| Time to escalate | Time from triage to notification of the correct team (SOC to operations, or vice versa) |
| Detection coverage | Proportion of executed techniques that produced any detection |
| Alert accuracy | Proportion of detections that correctly identified the technique, as opposed to a generic or misleading alert |
| Cross-team handoff time | Time from an IT-originated alert being recognized as OT-relevant to OT stakeholders being engaged |

A simple coverage measure:

$$\text{Detection Coverage} = \frac{\text{Techniques Detected}}{\text{Techniques Executed}} \times 100\%$$

Tracking this metric across successive purple team cycles shows whether investment in detection engineering is translating into measurable improvement.

### Team Composition

| Role | Responsibility |
| --- | --- |
| Red team operator (IT) | Executes techniques against enterprise systems and the DMZ |
| Red team operator (OT-aware) | Designs and executes OT-relevant technique steps, generally in lab, with ICS safety awareness |
| Blue team analyst (SOC) | Monitors IT and DMZ-facing detection tools in real time |
| Blue team analyst (OT monitoring) | Monitors OT network detection platform and historian-based alerts |
| Detection engineer | Implements and tunes correlation rules and alert logic during the exercise |
| Operations liaison | Present for any technique approaching OT systems; can pause the exercise |
| Exercise facilitator or purple team lead | Coordinates pacing, discussion, and documentation |
| Engineering or controls representative | Advises on realistic OT behavior and safe execution boundaries |

### Safety and Scoping Constraints Specific to Cross-Boundary Exercises

The same safety principles that govern ICS penetration testing apply here, since a purple team exercise that reaches into OT is still active technique execution against, or adjacent to, industrial systems.

1. **Explicit Rules of Engagement** covering exactly which IT, DMZ, and OT systems may be touched, and by which techniques.
2. **Hard boundary at the DMZ for destructive or uncertain techniques.** Techniques verified as safe on IT and DMZ infrastructure may not be safe to repeat unmodified against OT hosts.
3. **Lab or twin substitution for any OT-impacting step**, consistent with digital twin and lab testing practice, rather than live execution against production PLCs, HMIs, or safety systems.
4. **Operations authority to halt** at any point a technique approaches OT systems, independent of red or blue team assessment of safety.
5. **Clear communication labeling** of exercise activity to avoid confusion with a genuine incident, particularly since the exercise deliberately generates alert conditions.
6. **Change management alignment** for any detection rule or configuration change made during the exercise, even temporary ones.

### Common Findings in Cross-Boundary Purple Team Exercises

These patterns recur across many organizations, though prevalence varies by environment.

- IT SOC detects lateral movement toward the DMZ but has no defined escalation path to OT operations.
- OT network monitoring detects anomalous traffic but the alert never reaches the IT SOC or vice versa, due to disconnected tooling or ownership silos.
- Shared or service accounts used across IT and OT systems make attribution and detection difficult.
- Jump hosts lack sufficient logging to reconstruct a session after the fact.
- Detection rules exist but were tuned against outdated network baselines and generate excessive noise or miss the tested technique.
- Response playbooks describe IT containment actions that would be unsafe or ineffective if applied to OT-adjacent systems without operations coordination.
- Vendor and third-party remote access is monitored less rigorously than internal employee access.

### Integrating with Broader Programs

| Related Practice | Relationship to Cross-Boundary Purple Teaming |
| --- | --- |
| ICS penetration testing | Purple teaming often follows a penetration test, focusing specifically on detection and response for findings already identified |
| Tabletop exercises and OT drills | Purple teaming validates technical detection; tabletops validate decision-making and coordination for the same scenario types |
| Behavioral baselining and anomaly detection | Purple team exercises provide real, labeled test data to validate whether baseline-derived detections actually fire |
| Lab and digital twin environments | Provide the safe execution space for any OT-impacting technique step |
| MITRE ATT&CK for ICS | Supplies the shared technique vocabulary and mapping used to plan and report the exercise |

### Best Practices

1. **Anchor scenarios in realistic threat intelligence** relevant to the sector, rather than generic or maximally severe scenarios.
2. **Involve operations from the start**, not only when a technique nears OT; their input shapes safe scoping decisions.
3. **Execute IT and DMZ steps live where authorized**, since this segment tolerates realistic testing and yields the most actionable detection findings.
4. **Substitute lab or twin execution for any OT-impacting step**, and be explicit in reporting about where the substitution occurred.
5. **Keep the feedback loop tight.** Tune and re-test within the same exercise session where possible, rather than deferring all changes to a future cycle.
6. **Measure and trend metrics over time** rather than treating each exercise as an isolated event.
7. **Test the handoff, not just the detection.** A rule that fires but never reaches the right person delivers no real improvement.
8. **Document technique-to-ATT&CK mapping** so that results are comparable across exercises and against threat intelligence.
9. **Rotate scenarios** to cover different entry points, adversary types, and boundary elements over successive exercises.
10. **Treat the exercise environment and any temporary rule changes with the same access control discipline as production**, closing out temporary changes after the exercise concludes.

**Conclusion**

Purple teaming across the IT and OT boundary directly targets the segment of the attack surface where most real-world ICS-relevant incidents actually occur: the transition from enterprise IT compromise toward operational technology. By combining collaborative, real-time detection validation on the IT and DMZ side with safe, lab- or twin-based technique execution on the OT side, organizations can measurably improve detection coverage, alert quality, and cross-team response coordination without exposing the physical process to risk. Its value depends on tight feedback loops between red and blue teams, explicit safety boundaries at the edge of OT, and metrics tracked consistently across successive exercises.

**Related Topics**

- ICS specific penetration testing methodology
- Testing in lab and digital twin environments
- MITRE ATT&CK for ICS technique mapping
- Behavioral baselining and anomaly detection
- Tabletop exercises and OT specific drills
- Industrial DMZ architecture and segmentation
- Detection engineering and SIEM correlation rule development
- Incident response coordination between IT SOC and OT operations
- Adversary emulation using named threat actor profiles
- Remote access and vendor connection security