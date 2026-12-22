## Migration Risk Assessment


### Overview

A **migration risk assessment** is the structured process of identifying, analyzing, evaluating, and treating the hazards and uncertainties associated with replacing or modernizing a PLC-based control system. It covers the controller hardware, program logic, I/O, networks, HMI/SCADA, and the people and procedures around them, as well as the cutover event itself.

Migration projects fail in predictable ways: hidden dependencies, behavioral differences between platforms, wiring errors, underestimated outages, unvalidated safety functions, and weak rollback plans. A risk assessment converts these generic concerns into a **ranked, owned, and tracked register** of specific risks with defined treatments, so that decisions about strategy, schedule, testing depth, and go/no-go are made on evidence.

**Key Points**

- Risk assessment is a **continuous activity** across the project lifecycle (concept, design, build, test, cutover, stabilization), not a single document produced at the start.
- Risks fall into several categories: **technical, safety, operational, schedule, cost, supply chain, cybersecurity, organizational, and regulatory**. Technical risk usually dominates, but organizational and knowledge risks are frequently underestimated.
- Every risk needs an **owner, a treatment, and a trigger**. A risk without an owner is an observation, not a managed risk.
- **Safety risk** is assessed with methods appropriate to the application (for example HAZOP, LOPA, FMEA, or machinery risk assessment) and is distinct from project risk. Safety functions need independent validation. This topic does not replace a formal functional safety assessment.
- Quantitative scoring (probability times impact) is a **prioritization aid**, not a measurement. Scores depend on judgment, so calibrate them with the team and review them for bias.
- Residual risk after treatment must be explicitly **accepted by an authorized person**, and the acceptance recorded.
- Standards and methods vary by industry and jurisdiction. Verify requirements against applicable standards, site procedures, and regulations.

### Terminology

| Term | Meaning |
| --- | --- |
| Hazard | A potential source of harm (to people, equipment, environment, product, or the business) |
| Risk | The combination of the likelihood of an undesirable event and the severity of its consequence |
| Risk register | Living table of identified risks, scores, owners, treatments, and status |
| Inherent risk | Risk before any treatment is applied |
| Residual risk | Risk remaining after treatments are implemented |
| Risk appetite | Level of risk the organization is willing to accept |
| Risk owner | Person accountable for managing a specific risk |
| Trigger (early-warning indicator) | Observable condition that signals a risk is becoming an issue |
| Mitigation | Action that reduces probability or impact |
| Contingency | Prepared response executed if the risk occurs |
| Issue | A risk that has materialized |
| Single point of failure (SPOF) | A component or person whose failure halts a function |
| Management of change (MOC) | Formal process for reviewing and approving changes |
| Go/no-go | Predefined decision point and criteria for proceeding |

### Risk Assessment Process

```mermaid
flowchart TD
    A["Establish context: scope, objectives, risk criteria"] --> B["Identify risks: workshops, inventory, lessons learned"]
    B --> C["Analyze: probability, impact, detectability"]
    C --> D["Evaluate: rank against risk criteria"]
    D --> E{"Acceptable?"}
    E -->|No| F["Treat: avoid, reduce, transfer"]
    E -->|Yes| G["Accept and document"]
    F --> H["Implement and verify treatments"]
    H --> I["Monitor, review, update register"]
    G --> I
    I --> B
```

**Step details**

1. **Establish context.** Define the system boundary, objectives (like-for-like, upgrade, consolidation), constraints (outage windows, budget, regulatory), stakeholders, and the scoring scales and acceptance thresholds.
2. **Identify.** Use multiple methods, since each finds different risks (see the techniques section).
3. **Analyze.** Estimate probability, impact, and where useful the ability to detect the problem before harm occurs.
4. **Evaluate.** Rank risks, compare against criteria, and decide which need treatment.
5. **Treat.** Select responses, assign owners, and schedule actions.
6. **Monitor and review.** Reassess at each project phase gate and after significant events (design changes, test failures, supplier delays).
7. **Communicate.** Report top risks to decision makers in a form that supports decisions.

### Risk Taxonomy for PLC Migration

| Category | Example risks |
| --- | --- |
| Technical: logic | Behavioral differences from scan model, timer, math, or data-width semantics; unconverted instructions; hidden latent defects carried forward or silently corrected |
| Technical: hardware | Electrical incompatibility, incorrect module selection, thermal or power overload, firmware mismatch |
| Technical: I/O and wiring | Termination errors, polarity errors, wrong scaling, mislabeled terminals, damaged field wiring |
| Technical: communications | Changed timing, byte or word order errors, stale data in gateways, address conflicts, network overload |
| Technical: HMI/SCADA | Tag mapping errors, alarm behavior changes, historian discontinuity, hidden writers |
| Knowledge and documentation | Undocumented logic, lost source code, single expert dependency, undocumented field modifications |
| Safety | Unvalidated safety functions, altered interlocks, degraded response times, bypassed protections during cutover |
| Operational | Extended downtime, product loss, restart difficulty, operator errors on the new system |
| Schedule | Long-lead procurement, outage window overrun, resource conflicts |
| Cost | Scope growth, rework, extended coexistence, downtime losses |
| Supply chain | Lead-time changes, gray-market or counterfeit parts, vendor support limits |
| Cybersecurity | Temporary links, weak default configurations, remote access paths, unpatched legacy systems during coexistence |
| Organizational | Insufficient training, unclear roles, fatigue, weak communication between contractors, operations, and engineering |
| Regulatory and quality | Validation gaps, lost audit trails, non-compliant records, inadequate change control |
| Cutover and rollback | Untested rollback, undefined point of no return, partial cutover states |

### Identification Techniques

| Technique | Description | Best for |
| --- | --- | --- |
| Structured workshop | Cross-functional team brainstorms with prompts from the taxonomy | Broad coverage and shared ownership |
| Checklist review | Compare the project against lessons-learned lists and prior migrations | Known, recurring risks |
| Inventory-based analysis | Walk the installed base (hardware, I/O, networks, interfaces) looking for specific concerns | Hardware, wiring, and obsolescence risks |
| Code and behavior analysis | Cross-reference, dead-code, and timing review of legacy logic | Hidden dependencies and latent defects |
| Interviews | Operators, maintenance staff, and original engineers | Informal practices, workarounds, undocumented modifications |
| HAZOP-style review of the cutover procedure | Apply guide words (no, more, less, other than, early, late) to each procedure step | Cutover sequence and intermediate states |
| FMEA | Examine failure modes of components and steps, with effects and detection | Hardware, interfaces, procedures |
| Pre-mortem | Assume the project failed and work backward to causes | Uncovering optimism bias |
| Fault tree analysis | Decompose an undesired top event into contributing causes | Specific high-consequence events |
| Bow-tie analysis | Show causes, preventive barriers, consequences, and recovery barriers around a central event | Communicating barrier strength |
| Scenario analysis | Walk through plausible failures (power loss mid-download, network storm, wrong firmware) | Cutover readiness |

Use at least two independent techniques for each high-criticality system, because a single method tends to reproduce its own blind spots.

### Scoring and Prioritization

#### Probability-impact scoring

$$\text{Risk Score} = P \times I$$

where $P$ is probability and $I$ is impact, each on a common ordinal scale (for example 1 to 5).

| Score | Probability ($P$) | Impact ($I$), example dimensions |
| --- | --- | --- |
| 1 | Rare | Negligible: no production effect |
| 2 | Unlikely | Minor: short delay, easily recovered |
| 3 | Possible | Moderate: several hours of lost production or partial rework |
| 4 | Likely | Major: extended outage, significant product loss, regulatory finding |
| 5 | Almost certain | Severe: injury risk, environmental release, major loss, or prolonged shutdown |

Define each level with concrete, site-specific examples (hours of downtime, monetary thresholds, injury categories) so that different assessors score consistently. Impact should be assessed across dimensions (safety, environment, production, cost, schedule, regulatory), taking the **highest** applicable dimension.

#### Adding detectability (RPN)

FMEA practice adds a detection rating $D$, where a higher value means the problem is harder to detect before it causes harm:

$$RPN = S \times O \times D$$

where $S$ is severity, $O$ is occurrence, and $D$ is detection difficulty, each commonly on a 1 to 10 scale. RPN helps rank failure modes that are likely to slip through testing, such as a silent scaling error.

**Example** (hypothetical): an analog scaling error on a level transmitter after module replacement has $S=7$ (wrong level could cause overflow), $O=4$ (a copied constant is plausible), and $D=8$ (hard to notice without a known-value check):

$$RPN = 7 \times 4 \times 8 = 224$$

A wiring polarity error on a discrete input has $S=6$, $O=5$, $D=3$ (point-to-point checkout usually catches it):

$$RPN = 6 \times 5 \times 3 = 90$$

The scaling error ranks higher even though it is less likely, because it is difficult to detect. The scales and thresholds must be calibrated per organization. RPN has known limitations (different combinations can produce the same number, and the scale is ordinal), so review high-severity items individually regardless of RPN.

#### Risk matrix

```text
Impact
  5 |  5 | 10 | 15 | 20 | 25
  4 |  4 |  8 | 12 | 16 | 20
  3 |  3 |  6 |  9 | 12 | 15
  2 |  2 |  4 |  6 |  8 | 10
  1 |  1 |  2 |  3 |  4 |  5
    +----+----+----+----+----
       1    2    3    4    5   Probability
```

Example acceptance bands (set by organizational policy):

| Score | Band | Typical response |
| --- | --- | --- |
| 1 to 4 | Low | Accept, monitor |
| 5 to 9 | Medium | Treat where cost-effective, owner review |
| 10 to 14 | High | Treatment required, management review |
| 15 to 25 | Critical | Must be reduced before proceeding, senior approval |

**Override rule:** any risk with a credible **safety or environmental** consequence at the highest impact level should be escalated and treated regardless of its probability score, because a low probability does not justify accepting a severe, irreversible consequence without formal review.

#### Weighted project prioritization

For ranking which systems to migrate first, a weighted score can combine factors:

$$R = w_O\,O + w_S\,S + w_C\,C + w_K\,K$$

where $O$ is obsolescence severity, $S$ is spare-parts risk, $C$ is process criticality, and $K$ is condition risk, with weights summing to $1$. This ranks **systems**, while the risk register ranks **risks within a project**.

### Expected Value and Contingency

Expected loss for a single risk is:

$$E[L] = P \times C_{impact}$$

where $P$ is the probability expressed as a number between 0 and 1 and $C_{impact}$ is the cost if the event occurs. The total contingency reserve can be estimated by summing expected losses for the registered risks:

$$C_{reserve} \approx \sum_{i} P_i \, C_i$$

**Example** (hypothetical):

| Risk | $P$ | $C_{impact}$ | $E[L]$ |
| --- | --- | --- | --- |
| Wiring errors extend outage by 8 h at $12,000/h | 0.30 | $96,000 | $28,800 |
| Long-lead module delayed by 6 weeks (expediting cost) | 0.20 | $40,000 | $8,000 |
| Logic difference found at commissioning, 3 days rework | 0.25 | $30,000 | $7,500 |
| Network misconfiguration causes 4 h delay at $12,000/h | 0.15 | $48,000 | $7,200 |

$$C_{reserve} \approx 28{,}800 + 8{,}000 + 7{,}500 + 7{,}200 = \$51{,}500$$

This estimate treats risks as independent and uses subjective probabilities, so it understates reserves when risks are correlated (for example a poor design package raises both wiring and logic risk together). Use it as a floor and add judgment-based margin. Low-probability, high-consequence events are poorly represented by expected values, so treat catastrophic risks separately through avoidance and barriers rather than reserves.

### Risk Treatment

| Response | Description | Migration example |
| --- | --- | --- |
| Avoid | Change the plan to eliminate the risk | Exclude safety functions from a hot cutover by migrating them in a planned shutdown |
| Reduce probability | Prevent the cause | Use pre-wired conversion adapters to cut miswiring |
| Reduce impact | Limit the consequence | Retain legacy hardware on standby to shorten rollback |
| Transfer | Shift to another party | Vendor support contract, warranty, contractual performance terms, insurance |
| Accept | Consciously carry the risk | Low-score items, with a documented decision |
| Contingency | Prepare a response for when it occurs | Spare modules on site, defined rollback procedure |

**Treatment hierarchy for safety-relevant risks** follows the same principle as general hazard control: eliminate the hazard where possible, then substitute, then use engineering controls, then administrative controls, and last personal protective measures. Procedural controls alone (for example "be careful") are the weakest barrier.

### Barrier Thinking

A **barrier** is any measure that prevents an event or reduces its consequence. A strong risk assessment lists the barriers that stand between a cause and a consequence, then checks whether each is independent, effective, and tested.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380" width="800" height="380" role="img" aria-label="Bow-Tie for Cutover Wiring Error (svg_diagram)">
<title>Bow-Tie for Cutover Wiring Error (svg_diagram)</title>
<rect x="0" y="0" width="800" height="380" fill="#ffffff" stroke="#999999" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#000000">Bow-Tie for Cutover Wiring Error (svg_diagram)</text>
<rect x="20" y="90" width="150" height="50" rx="6" fill="#e8f1fb" stroke="#2c5d8f" />
<text x="95" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Cause: unclear drawings</text>
<rect x="20" y="170" width="150" height="50" rx="6" fill="#e8f1fb" stroke="#2c5d8f" />
<text x="95" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Cause: relanding by hand</text>
<rect x="20" y="250" width="150" height="50" rx="6" fill="#e8f1fb" stroke="#2c5d8f" />
<text x="95" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Cause: fatigue, time</text>
<rect x="195" y="120" width="90" height="140" rx="6" fill="#eaf6ea" stroke="#3a7d3a" />
<text x="240" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Preventive</text>
<text x="240" y="203" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">barriers</text>
<rect x="315" y="155" width="170" height="70" rx="8" fill="#fbe9e9" stroke="#a83a3a" />
<text x="400" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#000000">Top Event</text>
<text x="400" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Miswired I/O energized</text>
<rect x="515" y="120" width="90" height="140" rx="6" fill="#fdf1e3" stroke="#a8641a" />
<text x="560" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Recovery</text>
<text x="560" y="203" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">barriers</text>
<rect x="630" y="110" width="150" height="50" rx="6" fill="#e6e0f5" stroke="#5b3f9e" />
<text x="705" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Equipment damage</text>
<rect x="630" y="190" width="150" height="50" rx="6" fill="#e6e0f5" stroke="#5b3f9e" />
<text x="705" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Unexpected motion</text>
<rect x="630" y="270" width="150" height="50" rx="6" fill="#e6e0f5" stroke="#5b3f9e" />
<text x="705" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Extended outage</text>
<line x1="170" y1="115" x2="193" y2="170" stroke="#333333" stroke-width="2" marker-end="url(#btArrow)" />
<line x1="170" y1="195" x2="193" y2="190" stroke="#333333" stroke-width="2" marker-end="url(#btArrow)" />
<line x1="170" y1="275" x2="193" y2="215" stroke="#333333" stroke-width="2" marker-end="url(#btArrow)" />
<line x1="285" y1="190" x2="313" y2="190" stroke="#333333" stroke-width="2" marker-end="url(#btArrow)" />
<line x1="485" y1="190" x2="513" y2="190" stroke="#333333" stroke-width="2" marker-end="url(#btArrow)" />
<line x1="605" y1="170" x2="628" y2="135" stroke="#333333" stroke-width="2" marker-end="url(#btArrow)" />
<line x1="605" y1="190" x2="628" y2="215" stroke="#333333" stroke-width="2" marker-end="url(#btArrow)" />
<line x1="605" y1="210" x2="628" y2="290" stroke="#333333" stroke-width="2" marker-end="url(#btArrow)" />
<text x="400" y="345" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Preventive: pre-wired adapters, wire labeling, independent wiring check, output-disabled power-up</text>
<text x="400" y="363" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#000000">Recovery: point-to-point test before actuation, emergency stop, rollback procedure, spares</text>
</svg>

**Barrier checks**

- **Independence.** Two barriers that depend on the same person, document, or tool are effectively one barrier.
- **Effectiveness.** Would the barrier actually stop the event if it worked as designed?
- **Testability.** Has the barrier been tested, or is its effectiveness assumed?
- **Degradation.** Which conditions weaken it (fatigue, schedule pressure, outdated drawings)?

### Risk Register

#### Template

| Field | Purpose |
| --- | --- |
| ID | Unique reference |
| Category | From the taxonomy |
| Description | Cause, event, consequence in one clear statement |
| Affected area | System, line, or phase |
| Probability, impact, score (inherent) | Initial assessment |
| Existing controls | Barriers already in place |
| Treatment actions | What will be done, with due dates |
| Owner | Accountable person |
| Trigger | Early-warning indicator |
| Residual score | After treatment |
| Status | Open, treating, monitored, closed, or materialized |
| Last reviewed | Date of last review |

#### Writing good risk statements

Use the pattern **"Because of [cause], [event] may occur, resulting in [consequence]."**

- Weak: "Wiring risk."
- Strong: "Because legacy terminal labels are illegible, field wires may be relanded to the wrong channels, resulting in actuators operating unexpectedly or an outage extension of 8 hours or more."

**Example register excerpt**

| ID | Risk statement | P | I | Score | Treatment | Owner | Trigger | Residual |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| R-01 | Because of illegible terminal labels, wires may be relanded incorrectly, causing unexpected actuation or outage extension | 4 | 4 | 16 | Pre-wired adapters, photograph and relabel pre-outage, independent point-to-point check before energizing outputs | Electrical lead | More than 5% of labels unreadable in survey | 2×4 = 8 |
| R-02 | Because 16-bit legacy math wraps at overflow, a converted counter on 32-bit types may behave differently, causing production totals to differ | 3 | 3 | 9 | Identify rollover-dependent logic, test with boundary values | Controls engineer | Any rung found using a rollover | 1×3 = 3 |
| R-03 | Because the only engineer who knows the legacy program is retiring, behavior of undocumented logic may be misunderstood | 4 | 4 | 16 | Knowledge capture sessions, record-and-replay verification | Project manager | Engineer's notice period starts | 2×4 = 8 |
| R-04 | Because rollback has not been rehearsed, a failed cutover may extend the outage beyond process tolerance | 3 | 5 | 15 | Bench rehearsal, defined point of no return, legacy hardware on standby | Cutover lead | Rehearsal exceeds time limit | 1×5 = 5 |

### Technical Risk Analysis Methods

#### Behavioral equivalence risk

A converted program that compiles is not proven to behave the same. Risk is reduced by layered verification: static review, simulation, record-and-replay, and shadow operation. Replay equivalence can be expressed as:

$$E = \frac{N_{match}}{N_{samples}} \times 100\%$$

with timing tolerance $|t_{new} - t_{legacy}| \le \Delta t$, where $\Delta t$ should not be smaller than the larger of the two scan times. Every mismatch needs an explanation.

#### Verification coverage

$$C = \frac{N_{verified}}{N_{total}} \times 100\%$$

where $N_{total}$ counts rungs, networks, or documented behaviors, and $N_{verified}$ counts those confirmed by test or documentation. Coverage is a tracking metric. High coverage of low-risk logic does not offset low coverage of safety or interlock logic, so report coverage **by criticality class**.

#### Timing and data risk

For communication migration, update times change. A planning estimate for an input-to-output chain is:

$$T_{response} \lesssim T_{filter} + RPI_{in} + T_{scan} + RPI_{out} + T_{out}$$

If $T_{response}$ approaches the process requirement, treat it as a risk and measure the real value rather than relying on the estimate.

#### Power and thermal risk

Backplane load must remain within the supply rating with margin:

$$I_{total} = \sum_{i=1}^{N} I_i \le I_{supply}$$

and enclosure heat dissipation $P_{total}=\sum P_{module}$ must be compared against the enclosure's cooling capacity using the manufacturer's data.

#### Reliability of redundant arrangements

For two independent parallel components, each with availability $A$:

$$A_{pair} = 1 - (1 - A)^2$$

This assumes independent failures and perfect failover. Real arrangements are limited by common-cause failures (shared power, network, software defects) and imperfect switchover, so treat the formula as an upper bound.

### Safety Risk Within Migration

Project risk and **functional safety risk** must not be conflated.

- **Identify safety functions** early: emergency stops, guard interlocks, light curtains, burner management, overpressure protection, safe torque off, and safety-rated communication.
- **Assess with appropriate methods.** Common approaches include hazard identification (HAZOP), layer of protection analysis (LOPA), machinery risk assessment, and verification of the safety integrity or performance level, per the applicable standard (for example IEC 61508, IEC 61511 for process industries, ISO 13849-1, or IEC 62061).
- **Treat changes as new designs.** A replacement safety controller or safety communication path requires an updated safety requirement specification, verification, and validation, including response time analysis.
- **Assess intermediate states.** The migration itself creates temporary conditions (partially converted logic, temporary bypass, two controllers). Each needs its own hazard review.
- **Never bypass safety functions** to simplify migration. If a temporary bypass is unavoidable under an approved, controlled procedure, it needs compensating measures, time limits, and independent authorization.
- **Independence of review.** Safety-related decisions need review by someone independent of the implementation team, to the degree the applicable standard and the site's procedures require.

**Example: guide-word review of a cutover step**

Step: "Download the program to the new controller and switch to RUN."

| Guide word | Deviation | Possible consequence | Safeguard or action |
| --- | --- | --- | --- |
| No | Download fails midway | Controller in unknown state | Verify download checksum, controller outputs disabled until confirmed |
| More | Outputs enabled while field devices not isolated | Unexpected actuator motion | Lockout, outputs disabled at the module level until checkout complete |
| Other than | Wrong program version loaded | Wrong sequence behavior | Version and hash verification against the approved baseline |
| Early | RUN before point-to-point checkout complete | Miswired outputs energized | Written permit-to-run sign-off |
| Late | RUN delayed past process tolerance | Extended downtime | Rehearsed timing and contingency plan |

### Risk by Migration Strategy

| Risk area | Like-for-like | Full replacement | Phased | Hot cutover |
| --- | --- | --- | --- | --- |
| Outage length | Low | High | Moderate per stage | Minimal |
| Wiring errors | Low | High | Moderate | High (little recovery time) |
| Logic differences | Low | High | Moderate | High |
| Interim interfaces | None | None | High (coexistence) | Moderate |
| Documentation drift | Low | Low | High | Low |
| State mismatch | Low | Low | Low | High |
| Rollback difficulty | Low | Moderate to high | Low per stage | Must be near-instant |
| Dual-platform support | None | None | High | Low |

Strategy selection is itself a risk decision. The strategy should be chosen **because** the assessment shows its risk profile fits the plant's tolerance, not before.

### Integrating Risk Assessment into the Project Lifecycle

| Phase | Risk activities |
| --- | --- |
| Concept and scoping | Lifecycle and obsolescence assessment, criticality ranking, high-level risk screening, strategy options |
| Discovery | Hidden-dependency and documentation-gap risks, knowledge-holder risks, hardware condition survey |
| Design | Detailed risk workshops, FMEA on interfaces, safety hazard review, design reviews with risk lens |
| Procurement | Supply chain and lead-time risks, firmware and revision checks, counterfeit-avoidance measures |
| Build and FAT | Verification of treatments, test results fed back into the register |
| Pre-outage | Procedure HAZOP, rollback rehearsal, readiness review |
| Cutover | Go/no-go against criteria, real-time issue tracking |
| Stabilization | Monitoring of triggers, review of residual risks |
| Closeout | Lessons learned, final residual risk acceptance, handover |

```mermaid
flowchart LR
    A["Concept: screen risks"] --> B["Discovery: dependency and knowledge risks"]
    B --> C["Design: FMEA, safety review"]
    C --> D["Build and FAT: verify treatments"]
    D --> E["Pre-outage: procedure HAZOP, rollback rehearsal"]
    E --> F{"Go/no-go"}
    F -->|Go| G["Cutover and stabilization"]
    F -->|No-go| H["Treat open risks, re-review"]
    H --> E
    G --> I["Closeout: residual risk acceptance, lessons learned"]
```

### Go/No-Go Criteria Linked to Risk

Go/no-go criteria should be derived from the register so that every critical risk has a verifiable condition.

| Criterion | Linked risk | Evidence required |
| --- | --- | --- |
| Legacy backups archived and hashed | Loss of source, rollback failure | Hash records, restore test |
| Point-to-point I/O checkout complete | Wiring errors | Signed checkout sheets |
| Logic equivalence demonstrated | Behavioral differences | Replay or shadow results with all mismatches explained |
| Safety functions validated | Safety gaps | Validation records, independent review |
| Rollback rehearsed within tolerance | Extended downtime | Rehearsal timing log |
| Critical spares on site | Failure during commissioning | Spares checklist |
| Staff briefed and roles assigned | Procedural and human error | Briefing attendance, role list |
| Communications and network verified | Timing and stale-data risks | Test records, fault-injection results |
| No open critical-band risks without senior acceptance | Unmanaged risk | Register extract |

#### Readiness evaluation script

The following Python script evaluates a risk register against go/no-go rules: any open risk in the critical band blocks the cutover unless it has a recorded acceptance, high-band risks without a treatment owner or due date are flagged, and risks with no owner are reported. It is a teaching aid, and the thresholds should be set per organizational policy.

Input `register.csv`:

```text
id,description,p,i,status,owner,accepted_by,treatment_due
R-01,Wiring errors at relanding,3,4,treating,Electrical lead,,2026-12-01
R-02,Counter overflow behavior,2,3,open,Controls eng,,2026-12-05
R-03,Single expert dependency,4,4,treating,PM,,2026-12-10
R-04,Rollback not rehearsed,3,5,open,,,
R-05,Late module delivery,2,2,accepted,PM,Plant manager,
```

Script `riskgate.py`:

```python
#!/usr/bin/env python3
"""Evaluate a migration risk register against go/no-go rules.

Rules:
  - Critical band (score >= CRIT) that is not closed or formally accepted
    blocks the cutover.
  - High band (HIGH <= score < CRIT) without an owner or treatment due date
    is a warning.
  - Any non-closed risk without an owner is reported.
Scores are P x I on 1-5 scales. Thresholds are examples; set per policy.
"""
import csv
import sys

HIGH, CRIT = 10, 15


def evaluate(path):
    blockers, warnings, no_owner = [], [], []
    with open(path, newline="") as f:
        for r in csv.DictReader(f):
            score = int(r["p"]) * int(r["i"])
            status = r["status"].strip().lower()
            owner = r["owner"].strip()
            accepted = r["accepted_by"].strip()
            due = r["treatment_due"].strip()
            if status == "closed":
                continue
            if not owner:
                no_owner.append(f"{r['id']}: {r['description']} (score {score})")
            if score >= CRIT and not (status == "accepted" and accepted):
                blockers.append(f"{r['id']}: score {score}, status {status}: {r['description']}")
            elif HIGH <= score < CRIT and (not owner or not due):
                warnings.append(f"{r['id']}: score {score}, missing owner or due date")
    return blockers, warnings, no_owner


if __name__ == "__main__":
    blockers, warnings, no_owner = evaluate(sys.argv[1])
    print("Decision:", "NO-GO" if blockers else "GO (subject to other criteria)")
    for b in blockers:
        print("  BLOCKER  ", b)
    for w in warnings:
        print("  WARNING  ", w)
    for n in no_owner:
        print("  NO OWNER ", n)
    sys.exit(1 if blockers else 0)
```

**Output**

```text
Decision: NO-GO
  BLOCKER   R-03: score 16, status treating: Single expert dependency
  BLOCKER   R-04: score 15, status open: Rollback not rehearsed
  NO OWNER  R-04: Rollback not rehearsed (score 15)
```

R-03 blocks because it is in the critical band and has no recorded acceptance, even though treatment is under way. R-04 blocks and also has no owner, which is itself a process defect. R-01 (score 12) has an owner and due date, so it does not appear in the output. The script supports a decision but does not replace the review meeting where an authorized person weighs the evidence.

### Quantitative Schedule Risk

Outage and project durations are uncertain. A three-point estimate captures this using optimistic ($a$), most likely ($m$), and pessimistic ($b$) durations:

$$t_e = \frac{a + 4m + b}{6} \qquad \sigma = \frac{b - a}{6}$$

For independent tasks on the critical path, the expected total is the sum of the $t_e$ values, and the variance is the sum of the variances:

$$T_e = \sum t_{e,k} \qquad \sigma_T = \sqrt{\sum \sigma_k^2}$$

**Example** (hypothetical outage tasks, in hours):

| Task | $a$ | $m$ | $b$ | $t_e$ | $\sigma$ |
| --- | --- | --- | --- | --- | --- |
| Isolate and lock out | 1 | 2 | 3 | 2.0 | 0.33 |
| Remove legacy modules | 3 | 4 | 7 | 4.33 | 0.67 |
| Install new modules | 6 | 8 | 14 | 8.67 | 1.33 |
| Power-up and configuration | 2 | 3 | 6 | 3.33 | 0.67 |
| I/O checkout | 8 | 10 | 16 | 10.67 | 1.33 |
| Sequence testing | 4 | 6 | 10 | 6.33 | 1.00 |

$$T_e = 2.0 + 4.33 + 8.67 + 3.33 + 10.67 + 6.33 = 35.33 \text{ h}$$



$$\sigma_T = \sqrt{0.33^2 + 0.67^2 + 1.33^2 + 0.67^2 + 1.33^2 + 1.00^2} = \sqrt{0.11 + 0.45 + 1.77 + 0.45 + 1.77 + 1.00} = \sqrt{5.55} \approx 2.36 \text{ h}$$

Under a normal approximation, a duration of $T_e + 2\sigma_T \approx 40.1$ h would be exceeded with roughly 2 to 3 percent probability. Plan the outage window around a duration at or above that value, not the expected value. The independence assumption understates the spread when delays are correlated (for example, a bad drawing package slows several tasks at once), and task distributions are rarely normal. Treat the result as an indicative planning figure.

### Risk Monitoring and Metrics

| Metric | Use |
| --- | --- |
| Number of open risks by band | Overall trend |
| Risks without owner or due date | Process health |
| Overdue treatments | Execution health |
| Risks materialized (issues) versus predicted | Calibration of the assessment |
| Trigger alerts raised | Early warning effectiveness |
| Verification coverage by criticality class | Technical readiness |
| Punch-list items by severity at checkout | Quality of build |
| Defects found at each stage (FAT, SAT, stabilization) | Where problems escape detection |

A rising number of defects found late (at SAT or after cutover) that earlier stages should have caught indicates weak testing and should prompt a review of the risk treatments, not just fixes of the individual defects.

### Human and Organizational Factors

- **Knowledge concentration.** Identify people whose absence would stall a function, and capture their knowledge early.
- **Fatigue.** Long outage shifts raise the error rate. Plan shift lengths, rest, handovers, and independent checks near the end of long shifts.
- **Communication.** Define channels, roles, and escalation paths. Misunderstandings between operations, electricians, controls engineers, and vendors are a common source of incidents.
- **Competence and training.** Staff who will operate and maintain the new system must be trained before cutover.
- **Schedule pressure and optimism bias.** Pre-mortems and independent review counteract the tendency to underestimate. Resist deleting testing steps to recover schedule without re-assessing the risk.
- **Contractor and vendor interfaces.** Clarify responsibilities for wiring, programming, testing, and documentation, including who signs off each step.
- **Normalization of deviation.** Record every deviation from procedure during cutover, and review it, rather than allowing small shortcuts to accumulate.

### Common Mistakes

- **One-time risk workshops.** A register created at kickoff and never updated gives false comfort.
- **Vague risk statements.** Without cause, event, and consequence, a risk cannot be treated or verified.
- **No owners.** Unowned risks are not managed.
- **Treating scores as precise.** Scores are ordinal judgments. Discuss ranges and the reasoning, especially near band boundaries.
- **Ignoring detectability.** Silent errors (scaling, polarity assumptions, stale data) cause damage because testing does not look for them.
- **Conflating project risk with functional safety.** Safety needs its own methods, standards, and independent validation.
- **Missing the intermediate states.** Hazards often arise during the transition (two controllers, temporary bypass, partial wiring) rather than in either end state.
- **Relying on a single barrier.** Barriers that share a dependency fail together.
- **Assuming rollback works.** An untested rollback is not a control.
- **Accepting risk implicitly.** Unmanaged residual risk should be accepted explicitly by an authorized person.
- **Underestimating knowledge and organizational risk.** Technical analysis alone misses the retiring expert, the fatigued crew, and the unclear handover.
- **Hiding bad news.** A culture that punishes reporting risks removes the early warnings the process depends on.
- **Not learning from the project.** Failing to record the actual outcomes means that the next assessment starts from zero.

### Final Readiness Checklist

**Before the assessment**

1. System boundary, objectives, and constraints defined.
2. Scoring scales and acceptance bands agreed and documented with site-specific examples.
3. Participants include operations, maintenance, electrical, controls, safety, IT/OT security, and vendors where relevant.

**During the assessment**

1. At least two identification techniques used for high-criticality systems.
2. Safety functions identified and routed to a formal functional safety process.
3. Each risk written with cause, event, and consequence, and has an owner, treatment, and trigger.
4. Barriers checked for independence, effectiveness, and testability.
5. Intermediate states of the cutover reviewed with a guide-word method.
6. Contingency reserves and outage durations estimated with uncertainty, not single-point values.

**Before cutover**

1. Go/no-go criteria linked to critical risks, with evidence.
2. No open critical-band risk without senior, recorded acceptance.
3. Rollback rehearsed and timing compared with process tolerance.
4. Critical spares, backups, and legacy hardware confirmed.
5. Roles, communications, and shift plans confirmed.

**After cutover**

1. Triggers monitored through stabilization.
2. Materialized risks and near-misses recorded.
3. Residual risks reviewed and formally accepted or closed.
4. Lessons learned captured and the risk checklist updated for future projects.

**Conclusion**

Migration risk assessment turns the broad concern that "something might go wrong" into a specific, prioritized, owned set of risks with verifiable treatments. Its value lies in the discipline: identifying risks from several angles, scoring them transparently with attention to detectability and consequence, designing independent and tested barriers, reviewing the cutover procedure step by step for intermediate-state hazards, and linking go/no-go criteria to the evidence that critical risks are controlled. It treats safety as a separately governed concern, accounts for human and organizational factors alongside technical ones, quantifies schedule and cost uncertainty without overstating precision, and remains a living process throughout the project. Residual risks are accepted explicitly by accountable people, and the lessons learned improve the next migration.

**Related Topics**

- Hardware Migration Strategies
- Phased Versus Hot Cutover Migration
- Reverse Engineering Undocumented Code
- Program Conversion Tools
- Communication Protocol Migration
- HMI and SCADA Migration
- HAZOP and Hazard Identification for Control System Changes
- FMEA for Control System Components and Procedures
- Layer of Protection Analysis (LOPA)
- Functional Safety Revalidation After Migration
- Management of Change for Control System Migrations
- Factory and Site Acceptance Testing
- Rollback Planning and Contingency Management
- Cybersecurity Risk Assessment for Industrial Control Systems