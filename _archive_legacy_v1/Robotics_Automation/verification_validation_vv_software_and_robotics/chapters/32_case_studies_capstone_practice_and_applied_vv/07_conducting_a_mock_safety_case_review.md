## Conducting a Mock Safety Case Review


### Purpose and Scope

A safety case is a structured argument, supported by evidence, that a system is acceptably safe for a specified application in a specified environment. A safety case review is the independent, structured challenge of that argument: reviewers test whether the claims are well-formed, the argument logic is valid, the evidence is sufficient and trustworthy, and the assumptions are explicit and justified. A mock review is a rehearsal of this process, conducted before a formal assessment, audit, or regulator submission, to expose weaknesses while they are still cheap to correct.

This reference explains how to plan, run, and close out a mock safety case review for a robotic system, using a running example: an autonomous mobile manipulator (AMM) moving totes in a warehouse shared with people.

The material covers:

- Purpose, benefits, and limits of a mock review
- Safety case anatomy (claims, arguments, evidence, assumptions, context)
- Review roles, independence, and preparation
- Review criteria and a structured challenge taxonomy
- Argument fallacies and evidence-quality assessment
- Review session mechanics and a sample agenda
- A worked example with findings, severity, and dispositions
- Confidence assessment and residual risk treatment
- Scoring rubrics, templates, and checklists
- Common pitfalls and follow-up actions

**Note:** Standards, regulatory expectations, and assessment practices vary by domain and jurisdiction and change over time; verify against current documents. Numeric values, rubrics, and thresholds in examples are illustrative and should be calibrated to your program. Statements about typical effectiveness are [Inference] based on common practice, not measured benchmarks.

---

### Foundational Concepts

#### Key Terminology

| Term | Definition |
| --- | --- |
| **Safety case** | A structured argument, supported by a body of evidence, that a system is acceptably safe in a given context |
| **Claim** | A proposition about the system that is asserted to be true (e.g., "Motion stops before contact with detected people") |
| **Argument** | The reasoning that links evidence to claims, often through sub-claims |
| **Evidence** | Artifacts supporting a claim: test results, analyses, inspections, field data, process records |
| **Assumption** | A statement accepted as true without direct evidence within the case, which must be tracked and validated elsewhere |
| **Context** | The scope, environment, and definitions within which claims hold (e.g., Operational Design Domain) |
| **Strategy** | The reasoning approach used to decompose a claim (e.g., argument over each identified hazard) |
| **Undercutter / defeater** | A challenge showing that evidence or reasoning does not actually support the claim |
| **Residual risk** | Risk remaining after risk controls are applied |
| **Confidence argument** | An argument about how much trust to place in the safety argument itself |
| **Mock review** | A rehearsal review with no formal approval authority, aimed at finding weaknesses |

#### Notations for Safety Cases

| Notation | Description | Notes |
| --- | --- | --- |
| **GSN (Goal Structuring Notation)** | Graphical notation with goals, strategies, contexts, assumptions, justifications, and solutions (evidence) | Widely used; community standard exists |
| **CAE (Claims-Arguments-Evidence)** | Simpler three-element structure | Common in UK practice |
| **Structured text / tables** | Claims and evidence in tabular form | Easy to audit and version-control |
| **Assurance 2.0 style approaches** | Emphasize defeaters and confidence assessment | [Inference] Increasingly used in research and emerging practice |

#### Mock Review vs. Formal Assessment

| Aspect | Mock Review | Formal Assessment |
| --- | --- | --- |
| Authority | None; advisory | Regulator, notified body, or independent safety assessor |
| Goal | Find and fix weaknesses early | Approve or reject |
| Tone | Constructive, exploratory | Compliance-focused |
| Output | Findings and improvement plan | Assessment report and decision |
| Risk of failure | Low; failure is informative | High; may delay release |

**Key Points**

- A mock review does not replace formal assessment; it improves the likelihood that formal assessment succeeds.
- The value of a mock review depends on reviewer independence and willingness to challenge, not on document volume.

---

### Anatomy of the Safety Case Under Review

#### Example Safety Case Structure

```mermaid
flowchart TD
    G0[G0: AMM is acceptably safe to operate in the defined ODD]
    C0[Context: ODD, operating modes, applicable standards]
    A0[Assumption: Trained staff, marked zones, maintained equipment]
    S0[Strategy: Argue over identified hazards and non-routine modes]

    G0 --- C0
    G0 --- A0
    G0 --> S0

    S0 --> G1[G1: Collision with people is controlled]
    S0 --> G2[G2: Manipulator pinch and crush is controlled]
    S0 --> G3[G3: Single faults do not cause unsafe motion]
    S0 --> G4[G4: Maintenance and recovery modes are controlled]
    S0 --> G5[G5: Changes and updates preserve safety]
    S0 --> G6[G6: Development processes are adequate]

    G1 --> G1a[G1a: Stopping distance is bounded]
    G1 --> G1b[G1b: People are detected in time in the ODD]
    G1a --> E1[Ev: Physical stop measurements]
    G1a --> E2[Ev: Stopping distance analysis]
    G1b --> E3[Ev: Perception scenario campaign]
    G1b --> E4[Ev: Runtime monitor verification]

    G3 --> E5[Ev: Fault-injection campaign]
    G3 --> E6[Ev: FMEA and diagnostic coverage evidence]
    G4 --> E7[Ev: Lockout and restart-interlock tests]
    G5 --> E8[Ev: Change impact procedure records]
    G6 --> E9[Ev: Process audit and traceability audit]
```

#### Elements a Reviewer Expects to Find

1. **Scope and context**: system boundary, ODD, operating modes, lifecycle phases, exclusions.
2. **Top-level claim**: precise, with an acceptance criterion or reference to the risk acceptance basis.
3. **Hazard basis**: hazard identification method, completeness argument, and traceability to claims.
4. **Argument decomposition**: strategies and sub-claims with clear logical relationships.
5. **Evidence catalogue**: each item with provenance, version, method, and result.
6. **Assumptions and justifications**: listed, owned, and linked to validation activities.
7. **Confidence assessment**: statement of remaining doubt and its treatment.
8. **Change and maintenance provisions**: how the case is kept valid over the lifecycle.

---

### Planning the Mock Review

#### Step 1: Define Objectives and Boundaries

| Question | Example Answer |
| --- | --- |
| What is the purpose? | Prepare for third-party assessment in eight weeks |
| What is in scope? | Full case, with emphasis on G1 to G4 |
| What is out of scope? | Cybersecurity case (reviewed separately) |
| What is the baseline? | Safety case version 0.9, evidence catalogue snapshot |
| What is the desired output? | Prioritized finding list with dispositions and an improvement plan |

#### Step 2: Select Reviewers and Roles

| Role | Responsibility | Independence Note |
| --- | --- | --- |
| **Review lead / moderator** | Runs sessions, manages time, ensures balanced coverage | Not a case author |
| **Argument reviewer** | Assesses logic, decomposition, fallacies | Not a case author |
| **Domain technical reviewer(s)** | Assess evidence in controls, perception, mechanics, software | Independent of the evidence producers where feasible |
| **Human factors reviewer** | Assesses operator, maintenance, and bystander assumptions | Preferred to be independent |
| **Standards and compliance reviewer** | Checks mapping to applicable standards | Familiar with the clauses |
| **Devil's advocate** | Deliberately attacks claims to surface defeaters | Assigned role, rotated if desired |
| **Case owner / author(s)** | Present the case, answer questions, record findings | Non-voting on finding severity |
| **Scribe** | Records findings verbatim with references | Neutral |

**Key Point:** Authors should not review their own work in a mock review. Their role is to explain and clarify, not to adjudicate.

#### Step 3: Prepare the Review Package

Provide reviewers, ideally one to two weeks in advance:

- Safety case document (versioned, with change log)
- Evidence catalogue with links and version identifiers
- Hazard analysis records and risk assessment
- Requirements and traceability extract
- V&V plan and test reports referenced by the case
- Standards mapping table
- Glossary and ODD specification
- Open issues and known gaps declared by the authors

**Guidance:** Authors should declare known weaknesses upfront. Concealing gaps defeats the purpose of a mock review.

#### Step 3b: Define Review Criteria

```mermaid
flowchart LR
    A[Claim Clarity] --> R[Overall Case Assessment]
    B[Argument Validity] --> R
    C[Evidence Sufficiency] --> R
    D[Evidence Trustworthiness] --> R
    E[Assumption Management] --> R
    F[Hazard Completeness] --> R
    G[Context and ODD Fit] --> R
    H[Change and Lifecycle Provisions] --> R
```

| Criterion | Key Reviewer Question |
| --- | --- |
| **Claim clarity** | Is each claim precise, bounded, and falsifiable? |
| **Argument validity** | If all sub-claims were true, would the parent claim follow? |
| **Evidence sufficiency** | Does the evidence address the claim across the whole ODD and all modes? |
| **Evidence trustworthiness** | Are the evidence source, method, tools, and independence credible? |
| **Assumption management** | Are assumptions explicit, justified, owned, and validated elsewhere? |
| **Hazard completeness** | Is there a credible argument that hazard identification did not miss important hazards? |
| **Context fit** | Do claims hold for the actual deployment context, not only the test context? |
| **Lifecycle provisions** | Will the case stay valid after updates, changes, and operational learning? |

---

### Review Techniques and Challenge Taxonomy

#### Structured Challenge Questions

Reviewers should apply consistent challenge patterns.

| Challenge Type | Example Question |
| --- | --- |
| **Scope challenge** | Does this claim cover teach, maintenance, and fault recovery modes, or only autonomous operation? |
| **Sufficiency challenge** | Are these ten stopping tests enough to support a claim covering all payload and floor conditions? |
| **Independence challenge** | Who produced this evidence, and who checked it? |
| **Currency challenge** | Was this evidence generated on the current software and hardware configuration? |
| **Representativeness challenge** | Does the test environment represent the deployment environment? |
| **Assumption challenge** | What happens if this assumption is false? Where is it validated? |
| **Counter-evidence challenge** | Has any evidence contradicting this claim been considered, such as incidents, anomalies, or failed tests? |
| **Tool challenge** | Could the tool used to produce this evidence have introduced or masked defects? |
| **Quantification challenge** | Is the claimed failure rate or coverage number derived from data, and with what confidence? |
| **Dependency challenge** | If claim G1a fails, which parent claims are affected? |

#### Common Argument Fallacies in Safety Cases

| Fallacy | Description | Robotics Example |
| --- | --- | --- |
| **Arguing from the wrong evidence** | Evidence is about something adjacent to the claim | Component certificate offered as proof of system-level stopping distance |
| **Omission of key evidence** | Relevant hazard or mode not addressed | Maintenance mode absent from the argument |
| **Ignoring contradictory evidence** | Failed tests or anomalies omitted | Field near misses not referenced |
| **Fallacious composition** | Assuming that safe parts guarantee a safe whole | Each subsystem verified, integration hazards unexamined |
| **Using the wrong reference class** | Data from a different context applied | Reliability data from another environment applied without justification |
| **Circular reasoning** | Evidence depends on the claim it supports | "System is safe because safety analysis says safe, and the analysis assumes safe operation" |
| **Sampling fallacy** | Small or biased sample generalized | Tests only on dry, clean floors |
| **Appeal to process** | Compliance with process treated as product safety evidence | "We followed the standard" offered as the only support |
| **Confusing absence of evidence with evidence of absence** | No failures observed but exposure was small | Zero failures in a few dozen runs used to claim very low failure probability |
| **Anchoring on tools** | Trusting tool output without qualification | Uncalibrated simulator results closing a physical claim |

#### Evidence Quality Assessment

Assess each evidence item on several dimensions.

| Dimension | Questions | Rating (Illustrative) |
| --- | --- | --- |
| **Relevance** | Does it bear directly on the claim? | High / Medium / Low |
| **Coverage** | Does it span the ODD, modes, and configurations? | Full / Partial / Minimal |
| **Currency** | Does it match the current baseline? | Current / Stale / Unknown |
| **Independence** | Was it produced or checked independently? | Independent / Peer / Self |
| **Rigor** | Is the method appropriate and documented? | Strong / Adequate / Weak |
| **Reproducibility** | Can results be reproduced from records? | Yes / Partly / No |

#### Statistical Sufficiency Check

When evidence is a count of failure-free trials, reviewers can sanity-check the claimed bound. With $n$ independent failure-free trials, the approximate upper bound on failure probability $p$ at confidence $1-\alpha$ is:

$$p_{\text{upper}} \approx 1 - \alpha^{1/n} \approx \frac{-\ln(\alpha)}{n}$$

For $\alpha = 0.05$ and $n = 30$ trials, $p_{\text{upper}} \approx 0.10$. A claim that the failure probability is below $10^{-3}$ would need on the order of 3000 failure-free trials, assuming independence and representativeness. [Inference] The independence and representativeness assumptions rarely hold perfectly, so this bound is optimistic; treat it as a minimum sanity check, not a demonstration of safety.

```python
import math

def trials_needed(p_target: float, confidence: float) -> int:
    """Failure-free trials needed to bound failure probability below p_target."""
    alpha = 1.0 - confidence
    return math.ceil(math.log(alpha) / math.log(1.0 - p_target))

def bound_from_trials(n: int, confidence: float) -> float:
    alpha = 1.0 - confidence
    return 1.0 - alpha ** (1.0 / n)

print("Trials for p<1e-3 at 95%:", trials_needed(1e-3, 0.95))
print("Bound after 30 clean trials:", round(bound_from_trials(30, 0.95), 3))
```

**Output:**



```
Trials for p<1e-3 at 95%: 2995
Bound after 30 clean trials: 0.095
```

---

### Running the Review Session

#### Sample Agenda (Two-Day Review)

| Block | Duration | Activity |
| --- | --- | --- |
| Kickoff | 30 min | Objectives, rules of engagement, roles, scoring approach |
| Case walkthrough | 60 min | Authors present top-level argument, context, ODD, known gaps |
| Top-level argument review | 90 min | Claim clarity, decomposition validity, hazard completeness |
| Claim deep dives (per major claim) | 90 min each | Evidence sufficiency, trustworthiness, assumptions, challenge questions |
| Non-routine mode review | 60 min | Maintenance, recovery, update, degraded modes |
| Cross-cutting review | 60 min | Change control, lifecycle, competence, configuration management |
| Adversarial session | 60 min | Devil's advocate attacks; reviewers propose defeaters |
| Finding consolidation | 60 min | Deduplicate, severity, ownership |
| Wrap-up | 30 min | Summary of results and agreed next steps |

#### Rules of Engagement

1. Findings target the **case**, not the people.
2. Each finding cites a **specific element** (claim ID, evidence ID, assumption ID).
3. Reviewers distinguish **observation**, **question**, and **finding**.
4. Authors may clarify but not argue findings down during capture; disputes are resolved in disposition.
5. Time-box discussion; unresolved items become actions.
6. Record dissent when reviewers disagree on severity.

#### Review Flow

```mermaid
flowchart TD
    A[Kickoff and Rules] --> B[Author Walkthrough]
    B --> C[Top-Level Argument Review]
    C --> D[Claim Deep Dives]
    D --> E[Non-Routine Modes and Cross-Cutting Review]
    E --> F[Adversarial Session]
    F --> G[Finding Consolidation and Severity]
    G --> H[Disposition by Case Owner]
    H --> I{Fix, Accept Risk, or Dispute?}
    I -- Fix --> J[Action with Owner and Due Date]
    I -- Accept Risk --> K[Formal Risk Acceptance by Authorized Role]
    I -- Dispute --> L[Adjudication by Review Lead and Safety Authority]
    J --> M[Re-review of Changed Elements]
    K --> M
    L --> M
    M --> N[Review Report and Updated Case Baseline]
```

---

### Worked Example: Mock Review of the AMM Safety Case

#### Selected Case Elements Under Review

| Element | Content |
| --- | --- |
| G1a | The base stops within $d_{\max}$ from a protective stop at maximum speed and payload |
| E1 | 12 physical stop trials on dry concrete, maximum speed, nominal payload |
| E2 | Stopping distance analysis using nominal deceleration |
| A1 | Floor friction is within specified limits at all times |
| G1b | People are detected at required range in ODD lighting |
| E3 | Simulation campaign: 400 scenarios, no missed detections |
| E4 | Runtime monitor code review |
| G4 | Non-routine modes are controlled |
| E7 | Lockout test performed in the lab cell |

#### Findings Table

| ID | Element | Finding | Type | Severity | Recommended Action |
| --- | --- | --- | --- | --- | --- |
| MR-001 | G1a / E1 | Trials used nominal payload, but claim covers maximum payload | Sufficiency gap | Critical | Repeat tests at maximum payload; extend to worst-case floor condition |
| MR-002 | G1a / E2 | Analysis uses nominal deceleration with no margin; no worst-case brake wear condition | Assumption gap | High | Use worst-case deceleration; add margin; justify with measurement |
| MR-003 | A1 | Floor friction assumption has no owner and no validation; dusty floors observed at similar sites | Assumption management | High | Assign owner; measure friction range; add ODD constraint or monitoring |
| MR-004 | G1b / E3 | Simulator sensor model not validated against measured lidar data | Evidence trustworthiness | High | Validate model with reference experiments; quantify sim-to-real gap |
| MR-005 | G1b / E3 | Scenario set lacks partially occluded crouching person and low-reflectivity clothing | Coverage gap | High | Extend scenario library; add physical corroboration tests |
| MR-006 | E4 | Runtime monitor evidence is code review only; no test of monitor under sensor dropout | Sufficiency gap | Medium | Add fault-injection tests |
| MR-007 | G4 / E7 | Lockout tested in lab; no evidence for the installed site or for restart after fault recovery | Context fit | High | Add site acceptance test and sequence-abuse tests |
| MR-008 | Case-wide | No argument covering software updates during operation | Omission | High | Add G5 argument and evidence on update impact analysis and rollback |
| MR-009 | G0 | Top-level claim lacks a stated risk acceptance criterion | Claim clarity | Medium | State the criterion or reference the risk acceptance basis |
| MR-010 | Case-wide | Near-miss reports from pilot operation are not referenced | Counter-evidence | Medium | Review near-miss log; incorporate or rebut in the argument |

#### Interpretation of Selected Findings

**MR-001 (Critical).** The claim states maximum payload, but evidence covers nominal payload. This is the *arguing from the wrong evidence* pattern in its simplest form. Stopping distance depends on payload mass, so the physical dependence is direct. Using the stopping distance relation:

$$d_{\text{stop}} = v\,(t_{\text{react}} + t_{\text{sys}}) + \frac{v^2}{2a_{\text{dec}}}$$

if $a_{\text{dec}}$ decreases with increased mass or degraded floor friction, the second term increases. Reviewers should ask whether the tested worst case actually bounds the deployed worst case.

**MR-003 (High).** A1 is an assumption on which G1a depends. An unowned assumption with no validation is a hidden single point of failure in the argument. Reviewers should trace every assumption to a validating activity or a monitoring mechanism.

**MR-005 (High).** A large scenario count does not equal coverage. Reviewers should examine the scenario parameterization and the risk-weighting behind the selection, not only the number of runs.

**MR-010 (Medium).** Excluding field anomalies makes the case appear stronger than it is. Reviewers should specifically ask what evidence might contradict the case and whether authors searched for it.

#### Traceability of Findings to Argument Structure

```python
import pandas as pd

findings = pd.DataFrame([
    {"id": "MR-001", "element": "G1a", "severity": "Critical"},
    {"id": "MR-002", "element": "G1a", "severity": "High"},
    {"id": "MR-003", "element": "A1",  "severity": "High"},
    {"id": "MR-004", "element": "G1b", "severity": "High"},
    {"id": "MR-005", "element": "G1b", "severity": "High"},
    {"id": "MR-006", "element": "E4",  "severity": "Medium"},
    {"id": "MR-007", "element": "G4",  "severity": "High"},
    {"id": "MR-008", "element": "G5",  "severity": "High"},
    {"id": "MR-009", "element": "G0",  "severity": "Medium"},
    {"id": "MR-010", "element": "G0",  "severity": "Medium"},
])

weights = {"Critical": 8, "High": 4, "Medium": 2, "Low": 1}
findings["weight"] = findings["severity"].map(weights)

summary = (findings.groupby("element")
           .agg(n=("id", "count"), weight=("weight", "sum"))
           .sort_values("weight", ascending=False))
print(summary)
```

**Output:**



```
         n  weight
element
G1a      2      12
G1b      2       8
G0       2       4
A1       1       4
G4       1       4
G5       1       4
E4       1       2
```

The weighting scheme is a program-defined convenience for prioritizing rework. It is not a quantitative safety measure.

#### Dispositions

| Finding | Disposition | Rationale | Owner | Due |
| --- | --- | --- | --- | --- |
| MR-001 | Fix | Required for the claim; blocks assessment | Test lead | Before submission |
| MR-002 | Fix | Analysis to be redone with worst-case inputs | Safety engineer | Before submission |
| MR-003 | Fix | Measure friction range; add ODD constraint | Systems engineer | Before submission |
| MR-006 | Fix | Straightforward fault-injection addition | Software lead | Before submission |
| MR-009 | Fix | Documentation change | Case owner | Before submission |
| MR-010 | Fix | Review near-miss data and update argument | Safety engineer | Before submission |
| Any residual item | Risk acceptance (if used) | Requires documented acceptance by authorized role | Safety authority | Per governance |

---

### Confidence Assessment

A safety case should state not only what is claimed but how much confidence the argument deserves. Reviewers assess:

1. **Evidence confidence**: strength, independence, and representativeness of evidence.
2. **Argument confidence**: validity of reasoning and completeness of decomposition.
3. **Assumption confidence**: degree to which assumptions are validated.
4. **Residual doubt**: what defeaters remain open, and how they are treated.

#### Confidence Rubric (Illustrative)

| Level | Description |
| --- | --- |
| **High** | Claim supported by relevant, independent, current evidence across the ODD; assumptions validated; no open defeaters of note |
| **Medium** | Evidence relevant but partial in coverage or independence; some assumptions unvalidated; defeaters identified and planned |
| **Low** | Evidence indirect, stale, or minimal; key assumptions unvalidated; significant defeaters open |
| **Unsupported** | No credible evidence linked to the claim |

#### Claim Confidence Matrix (Example Output)

| Claim | Evidence | Argument | Assumptions | Overall |
| --- | --- | --- | --- | --- |
| G1a Stopping distance bounded | Low (nominal payload only) | Medium | Low (A1 unvalidated) | Low |
| G1b Detection in time | Medium | Medium | Medium | Medium |
| G3 Single faults controlled | Medium-High | Medium | Medium | Medium |
| G4 Non-routine modes | Low (lab only) | Medium | Low | Low |
| G5 Updates preserve safety | Unsupported | Low | Low | Unsupported |

[Inference] Overall ratings here are reviewer judgments intended to direct rework, not calibrated probabilities.

#### Residual Risk and Risk Acceptance

Where a gap cannot be closed before the milestone:

- Document the residual risk explicitly, with its basis.
- Consider operational mitigations (reduced speed, restricted zones, supervised operation) and state how they are verified.
- Obtain formal acceptance from an authorized role, not the project manager alone.
- Record the acceptance with an expiry or review trigger.

---

### Review Templates

#### Finding Record Template

| Field | Content |
| --- | --- |
| ID | MR-### |
| Element reference | Claim, evidence, or assumption ID and version |
| Description | Precise statement of the concern |
| Challenge type | Scope, sufficiency, independence, currency, and so on |
| Severity | Critical / High / Medium / Low / Observation |
| Impact on argument | Which parent claims are weakened |
| Recommended action | Concrete, verifiable |
| Reviewer | Name or role |
| Author response | Accept / Dispute (with rationale) |
| Disposition | Fix / Risk acceptance / Dispute adjudicated |
| Owner and due date | Named accountability |
| Closure evidence | How closure will be verified |

#### Severity Scale (Illustrative)

| Level | Definition | Typical Response |
| --- | --- | --- |
| Critical | A top-level or safety-critical claim is unsupported or contradicted | Must resolve before any assessment |
| High | A significant gap that would likely draw a formal finding | Resolve before assessment |
| Medium | Weakness that reduces confidence but is not blocking | Schedule and track |
| Low | Minor clarity or documentation issue | Address as convenient |
| Observation | Suggestion or question with no defect asserted | Consider |

---

### Follow-Up and Closure

#### Post-Review Actions

1. Issue the review report within a defined period.
2. Baseline the finding register and track it like any defect list.
3. Update the safety case version, including change log and rationale.
4. Re-review changed elements, focusing on the modified claims and their dependents.
5. Feed lessons back into the V&V plan, hazard analysis, and test strategy.
6. Repeat a lighter mock review before formal submission if substantial rework occurred.

#### Review Report Outline

1. Executive summary and overall confidence statement
2. Scope, baseline, participants, and method
3. Summary of findings by severity and by claim
4. Detailed findings register
5. Confidence assessment per claim
6. Cross-cutting observations (process, culture, evidence quality)
7. Recommendations and prioritized improvement plan
8. Open risks and proposed risk acceptance items
9. Appendices (agenda, checklists, evidence reviewed)

---

### Common Pitfalls

| Pitfall | Consequence | Countermeasure |
| --- | --- | --- |
| **Author-led review** | Conflicts of interest dilute challenge | Independent moderator and reviewers |
| **Document-only review** | Paper claims accepted without inspecting underlying evidence | Sample raw data, logs, and test records |
| **Checklist-only review** | Structural compliance masks weak reasoning | Combine checklists with adversarial challenge |
| **Reviewing volume, not logic** | Time spent on formatting and completeness | Prioritize argument validity and evidence sufficiency |
| **Skipping non-routine modes** | Late discovery of hazards | Require explicit mode coverage |
| **Ignoring assumptions** | Hidden dependencies collapse under scrutiny | Assumption register with owners |
| **Severity inflation or deflation** | Loss of trust in the process | Calibrated scale and recorded dissent |
| **Findings without owners** | No closure | Named owners and due dates |
| **Mock review treated as pass/fail** | Authors hide gaps | Frame as rehearsal; reward early disclosure |
| **No re-review** | Fixes introduce new defects or fail to address the finding | Verify closure independently |

---

### Applied Exercise: Mock Review Readiness Checklist

**Preparation**

- [ ] Objectives, scope, and baseline defined
- [ ] Reviewers independent of authors and evidence producers where feasible
- [ ] Review package distributed with versioned evidence catalogue
- [ ] Known gaps declared by authors
- [ ] Rules of engagement agreed

**Argument Review**

- [ ] Top-level claim precise and bounded, with acceptance basis
- [ ] Hazard identification completeness argued
- [ ] Each strategy and decomposition checked for logical validity
- [ ] Fallacy scan performed
- [ ] All operating modes addressed

**Evidence Review**

- [ ] Each evidence item rated for relevance, coverage, currency, independence, rigor
- [ ] Raw data sampled for high-impact claims
- [ ] Simulation credibility and sim-to-real gap examined
- [ ] Tool qualification considered
- [ ] Counter-evidence and field anomalies searched for

**Assumptions and Context**

- [ ] Assumption register complete, owned, and linked to validation
- [ ] ODD fit confirmed against deployment conditions

**Closure**

- [ ] Findings recorded with severity, owner, and due date
- [ ] Confidence assessment per claim documented
- [ ] Residual risk and acceptance path defined
- [ ] Re-review scheduled for changed elements

---

### Conclusion

A mock safety case review is a low-stakes rehearsal that applies formal-assessment discipline before formal-assessment consequences. Its value comes from independent reviewers who challenge claim clarity, argument validity, evidence sufficiency and trustworthiness, hazard completeness, assumption management, and lifecycle provisions, using consistent challenge patterns and a fallacy checklist. In the worked example, the most serious problems were mismatches between what the case claimed and what the evidence covered, along with unowned assumptions, unvalidated simulation, and neglected non-routine modes and updates. Effective mock reviews produce prioritized, owned, and verifiable findings; an explicit confidence assessment per claim; a plan for residual risk; and re-review of every changed element, so that the safety case improves in substance and not only in presentation.

---

**Related Topics**

- Goal Structuring Notation (GSN) and CAE Authoring Practice
- Assurance 2.0 and Defeater-Based Confidence Assessment
- Hazard Analysis Completeness Arguments (STPA, FMEA, FTA, HAZOP)
- Independent Safety Assessment and IV&V Program Design
- Simulation Credibility and Sim-to-Real Gap Assessment
- Statistical Evidence and Operational Exposure Arguments
- UL 4600 and Goal-Based Safety Case Standards
- Assumption Management and Operational Design Domain Monitoring
- Change Impact Analysis and Safety Case Maintenance
- Regulatory Submission Preparation and Technical File Assembly
- Safety Culture and Reviewer Independence