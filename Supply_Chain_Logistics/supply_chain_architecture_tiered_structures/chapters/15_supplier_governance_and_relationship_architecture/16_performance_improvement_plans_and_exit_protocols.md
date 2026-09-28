## Performance Improvement Plans and Exit Protocols


### Overview and Purpose

Performance improvement plans (PIPs) and exit protocols are the two ends of a single governance continuum for underperforming or misaligned suppliers. A supplier performance improvement plan is a formal, time-bound, jointly documented commitment to close specified performance gaps, with defined milestones, resources, verification, and consequences. An exit protocol is the structured set of decisions, contractual steps, operational transitions, and risk controls used to end, reduce, or restructure a supplier relationship in a way that protects continuity of supply, quality, intellectual property, compliance standing, and the buyer's legal position.

In a tiered supply chain architecture, these mechanisms sit at the enforcement end of the governance stack. Scorecards detect problems; corrective action requests address individual failures; supplier development and joint improvement programs build capability when the relationship is worth investing in; a PIP formalizes the last structured opportunity to recover; and exit is the outcome when recovery fails, strategy changes, or the relationship becomes untenable. Because exit in a supply network is rarely clean (tooling is held by suppliers, qualification of replacements takes months, sub-tier dependencies are hidden), the exit protocol must be designed and rehearsed *before* it is needed.

**Key Points**

- A PIP is a **structured last-chance-to-recover mechanism**, not a routine corrective action and not a disguised exit. Its credibility depends on genuine willingness to retain the supplier if targets are met.
- Exit is a **spectrum**, not a single event: options range from volume reduction and tier demotion through category exit for specific parts to full relationship termination.
- The decision among *improve*, *restructure*, *reduce*, and *exit* is an economic and risk decision made against alternatives, not an emotional reaction to a failure.
- **Continuity of supply governs the pace of exit.** A supplier who cannot be replaced quickly may need to be improved, or exited slowly, even when the relationship has failed on paper.
- Legal rights (termination for cause, termination for convenience, cure periods, notice, wind-down obligations) vary by contract and jurisdiction. This material is general orientation, not legal advice; counsel should review termination and transition decisions.
- Well-run exits preserve reputation, leave open the option of future re-engagement where appropriate, and feed lessons back into selection and onboarding.

---

### Positioning Within the Supplier Governance Continuum

| Mechanism | Trigger | Formality | Typical Duration | Outcome Aim |
| --- | --- | --- | --- | --- |
| **Routine feedback and scorecard review** | Any performance variance | Informal | Ongoing | Awareness |
| **Corrective action request (CAR / 8D)** | Specific nonconformance or incident | Moderate | Days to weeks | Fix a defined problem |
| **Watch status / enhanced monitoring** | Scorecard below threshold, repeated incidents | Moderate | 1–3 months | Early warning and attention |
| **Performance improvement plan (PIP)** | Sustained or systemic underperformance, or failure of corrective actions | High; jointly signed | 3–12 months (typical) | Restore performance to required levels |
| **Restructuring / demotion / volume reduction** | Partial failure or strategic shift | High | Weeks to months | Reduce exposure while retaining capability |
| **Exit (managed transition)** | PIP failure, critical breach, strategic change, risk event | Very high; legal and operational program | Weeks to 24+ months | Safe transition to alternatives |

```mermaid
flowchart TD
    A[Performance Signal: Scorecard, Incident, Audit, Risk Alert] --> B{Severity and Pattern}
    B -->|Isolated| C[Corrective Action Request]
    B -->|Recurring or Systemic| D[Watch Status and Root-Cause Review]
    C -->|Resolved| Z[Return to Normal Monitoring]
    D --> E{Strategic Value and Improvability?}
    E -->|High value, addressable| F[Performance Improvement Plan]
    E -->|Low value or not addressable| G[Restructure, Reduce, or Begin Exit Planning]
    F --> H{PIP Outcome}
    H -->|Targets met and sustained| Z
    H -->|Partial| I[Extend or Restructure Relationship]
    H -->|Failed| G
    G --> J[Exit Protocol: Decision, Transition, Wind-down]
    J --> K[Post-Exit Review and Lessons Learned]
    I --> F
```

---

### Decision Framework: Improve, Restructure, or Exit

The most consequential step is the decision itself. It should be made using explicit criteria, documented, and reviewed by cross-functional stakeholders.

#### Decision Inputs

| Input | Questions |
| --- | --- |
| **Strategic importance** | Is the supplier critical to product, technology, cost, or resilience? |
| **Nature of the gap** | Is the problem capability, capacity, attitude, financial, or systemic? |
| **Root cause** | Is the cause supplier-side, buyer-side (forecasts, specifications, changes, payment), or shared? |
| **Improvability** | Is there a credible path and timeline to recover? |
| **Supplier willingness and leadership commitment** | Does supplier leadership acknowledge the problem and commit resources? |
| **Alternatives** | Are qualified alternatives available, and at what cost and lead time? |
| **Switching costs** | Requalification, tooling transfer, regulatory approval, inventory build, lost learning |
| **Risk exposure** | Safety, compliance, financial distress, IP, reputational, and concentration risks |
| **Contractual position** | Termination rights, cure periods, commitments, penalties, and dependencies |
| **Relationship history and value** | Prior performance, innovation contribution, strategic partnership |
| **Financial health** | Liquidity and solvency, which affect both improvement capacity and exit risk |
| **Legal and regulatory constraints** | Notice requirements, employment or local-content rules, sanctions, mandatory continuity obligations |

#### Decision Options

| Option | Description | When It Fits |
| --- | --- | --- |
| **Tolerate with monitoring** | Accept performance for now | Gap minor, alternatives poor, improvement underway |
| **Corrective action only** | Address specific issues | Isolated, well-understood problems |
| **PIP** | Structured recovery program | Strategically important supplier with addressable gaps |
| **Reduce share of business / dual-source** | Shift volume to alternates while retaining the supplier | Risk mitigation; partial failure |
| **Demote tier or restrict scope** | Remove from preferred/strategic status or specific categories | Program-level consequences without full exit |
| **Suspend new business** | Freeze awards pending improvement | Serious concern with continuing supply needs |
| **Managed exit** | Planned transition to alternatives over defined period | Failed PIP, strategic shift, unacceptable risk |
| **Immediate termination for cause** | Rapid end of relationship | Severe breach, safety, legal, or ethics violations; supply continuity secured first where possible |

#### Economic Comparison of Alternatives

A simple total-cost comparison over an evaluation horizon $T$ helps frame the decision:

$$TC_{\text{option}} = \sum_{t=0}^{T} \frac{C_{\text{direct},t} + C_{\text{poor quality},t} + C_{\text{risk},t} + C_{\text{transition},t}}{(1+r)^t}$$

where $C_{\text{direct}}$ is the purchase and support cost, $C_{\text{poor quality}}$ is the cost of failures (defects, expediting, disruption), $C_{\text{risk}}$ is the expected cost of supply and reputational risk, $C_{\text{transition}}$ is one-time switching or improvement cost, and $r$ is the discount rate.

**Example**

A buyer evaluates a failing supplier of a specialty component over 3 years at a 10% discount rate (all figures in $K).

| Option | Year 0 | Year 1 | Year 2 | Year 3 |
| --- | --- | --- | --- | --- |
| **A. Improve via PIP** | 300 (PIP support) + 2,000 direct + 900 quality + 250 risk | 2,000 + 400 + 200 | 2,000 + 200 + 150 | 2,000 + 150 + 150 |
| **B. Exit and switch to alternate** | 900 (requalification, tooling) + 2,150 direct + 700 quality (transition issues) + 350 risk | 2,150 + 150 + 120 | 2,150 + 100 + 100 | 2,150 + 100 + 100 |

Year totals ($K):

- Option A: Year 0 = 3,450; Year 1 = 2,600; Year 2 = 2,350; Year 3 = 2,300
- Option B: Year 0 = 4,100; Year 1 = 2,420; Year 2 = 2,350; Year 3 = 2,350

Present values at 10%:

$$TC_A = 3{,}450 + \frac{2{,}600}{1.10} + \frac{2{,}350}{1.10^2} + \frac{2{,}300}{1.10^3} = 3{,}450 + 2{,}363.6 + 1{,}942.1 + 1{,}728.0 = 9{,}483.7$$



$$TC_B = 4{,}100 + \frac{2{,}420}{1.10} + \frac{2{,}350}{1.10^2} + \frac{2{,}350}{1.10^3} = 4{,}100 + 2{,}200.0 + 1{,}942.1 + 1{,}765.7 = 10{,}007.8$$

**Output**

Under these assumptions, improving (Option A) has a lower expected cost (about $9.48M vs. $10.01M) but carries execution risk: if the PIP fails, the buyer incurs both PIP cost and later exit cost. [Inference] The comparison should be accompanied by probability-weighted scenarios (for example, a PIP success probability) and sensitivity analysis, since a PIP with a low success probability may cost more in expectation than a direct managed exit.

#### Probability-Weighted PIP Decision

$$EC_{\text{PIP}} = C_{\text{PIP}} + p \cdot TC_{\text{recovered}} + (1 - p) \cdot \left(TC_{\text{exit, delayed}}\right)$$

where $p$ is the probability that the PIP succeeds, $TC_{\text{recovered}}$ is the total cost if the supplier recovers, and $TC_{\text{exit,delayed}}$ is the total cost of exit after a failed PIP (typically higher due to lost time and continued poor performance).

**Example**

Using the figures above, suppose $C_{\text{PIP}}$ is already included, the recovered path costs $9.20M, and exit after a failed PIP costs $10.90M (delay adds $0.9M relative to an immediate exit). At $p = 0.65$:

$$EC_{\text{PIP}} = 0.65 \times 9{,}200 + 0.35 \times 10{,}900 = 5{,}980 + 3{,}815 = 9{,}795$$

**Output**

Expected cost of the PIP path is about $9.80M versus $10.01M for immediate exit, still favoring the PIP. Break-even probability solves $p \cdot 9{,}200 + (1-p) \cdot 10{,}900 = 10{,}008$, giving $p = \frac{10{,}900 - 10{,}008}{10{,}900 - 9{,}200} = \frac{892}{1{,}700} \approx 0.525$. If the probability of recovery is below roughly 52%, immediate managed exit is cheaper in expectation. [Inference] Probability estimates are subjective and prone to optimism; independent review of supplier willingness and root cause improves their reliability.

---

### Performance Improvement Plans (PIPs)

#### Definition and Characteristics

A supplier PIP is:

- **Formal**: documented, signed by authorized representatives of both parties, and governed by a defined process.
- **Time-bound**: with a start date, milestones, and an end date for evaluation.
- **Measurable**: tied to specific KPIs with baselines and targets.
- **Jointly owned**: the supplier owns implementation; the buyer supports and verifies; buyer-side contributors to the problem are addressed.
- **Consequential**: with stated outcomes for success, partial success, and failure, including tier or volume consequences.
- **Resourced**: identifies people, funding, and support each side commits.
- **Verified**: results validated by agreed methods and data sources.

#### PIP versus Related Mechanisms

| Feature | Corrective Action (CAR / 8D) | Supplier Development Program | PIP |
| --- | --- | --- | --- |
| **Trigger** | Single incident or nonconformance | Strategic capability need | Sustained or systemic underperformance |
| **Scope** | One problem | Broad capability building | Multiple KPIs or a critical failure area |
| **Consequence for failure** | Escalation | Program adjustment | Explicit business consequences (volume, tier, exit) |
| **Buyer stance** | Corrective | Collaborative investment | Structured accountability with support |
| **Formality** | Moderate | Moderate to high | High, with signed commitments |
| **Duration** | Days to weeks | Months to years | Typically 3–12 months |

#### PIP Entry Criteria

Illustrative triggers (thresholds should be set in supplier policy):

| Trigger | Example Criterion |
| --- | --- |
| **Scorecard threshold** | Composite score below a defined floor for two consecutive periods |
| **KPI breach** | OTIF below minimum, PPM above limit, or repeated field failures |
| **Repeat corrective actions** | Same root cause recurring after closure |
| **Audit findings** | Major nonconformances in quality, safety, or compliance systems |
| **Customer or regulatory impact** | Recall, regulatory notice, or significant customer complaints traceable to the supplier |
| **Financial or capacity deterioration** | Liquidity stress, capacity shortfalls affecting supply |
| **Behavioral issues** | Persistent non-responsiveness, data falsification, or unwillingness to cooperate |

**Key Points**

- Before opening a PIP, complete a **root-cause review that includes buyer-side contributors** (volatile forecasts, late engineering changes, ambiguous specifications, delayed payments). A PIP that ignores buyer causes is likely to fail and may damage the relationship and legal position.
- Not every trigger warrants a PIP. A strategically unimportant supplier with a readily available alternative is usually better managed through volume shift or replacement.

#### PIP Structure

| Component | Content |
| --- | --- |
| **Purpose and scope** | The problem statement, in-scope processes, products, and sites |
| **Background and root-cause summary** | Agreed analysis of the performance gap, including buyer contributions |
| **Objectives and success criteria** | Quantified targets per KPI, with baselines and measurement definitions |
| **Milestones and timeline** | Interim checkpoints with deliverables and dates |
| **Action plan** | Specific actions, owners, resources, and completion dates |
| **Roles and governance** | Executive sponsors, PIP lead on each side, review cadence |
| **Support commitments** | Buyer support (technical assistance, engineers, training, data) and supplier commitments (resources, management attention) |
| **Verification method** | Data sources, sampling, audits, and how results will be validated |
| **Interim measures** | Containment (inspection, sorting, safety stock, dual sourcing) while improvement proceeds |
| **Commercial implications** | Cost responsibility, holds on new business, volume allocation during the PIP |
| **Consequences** | Defined outcomes for success, partial success, and failure |
| **Communication protocol** | Reporting formats, escalation paths |
| **Confidentiality and IP terms** | Handling of information exchanged |
| **Signatures** | Authorized executives of both parties |
| **Reservation of rights** | Statement that the PIP does not waive contractual rights |

#### PIP Lifecycle

```mermaid
flowchart LR
    A[Trigger and Decision to Initiate] --> B[Root-Cause Diagnosis with Buyer-Side Review]
    B --> C[Draft PIP: Targets, Milestones, Support, Consequences]
    C --> D[Executive Alignment and Signature]
    D --> E[Containment and Contingency Sourcing Activated]
    E --> F[Execution: Improvement Actions and Coaching]
    F --> G[Milestone Reviews: Weekly, Monthly, Formal Checkpoints]
    G --> H{On Track?}
    H -->|Yes| F
    H -->|At Risk| I[Escalate, Adjust Support, or Reset Milestones]
    I --> F
    G --> J[Final Evaluation at End of PIP Period]
    J --> K{Outcome}
    K -->|Success| L[Sustainment Monitoring and Gradual Restoration of Status]
    K -->|Partial| M[Extension with Narrower Scope or Restructured Relationship]
    K -->|Failure| N[Trigger Exit Protocol]
```

#### Setting Targets

Targets should be realistic, specific, and staged.

| KPI | Baseline | Milestone 1 (Month 3) | Milestone 2 (Month 6) | Final Target (Month 9) |
| --- | --- | --- | --- | --- |
| OTIF | 82% | 88% | 93% | ≥ 96% |
| PPM defects | 2,400 | 1,200 | 600 | ≤ 400 |
| Corrective action closure time | 34 days | 25 days | 18 days | ≤ 14 days |
| Process capability ($C_{pk}$) on critical characteristic | 0.85 | 1.05 | 1.25 | ≥ 1.33 |
| Audit major findings | 5 | 3 | 1 | 0 |

**Progress measure**: the fraction of the gap closed at time $t$ for a KPI is

$$\pi_k(t) = \frac{|A_k(t) - B_k|}{|T_k - B_k|}, \quad \text{bounded to } [0,1]$$

where $B_k$ is the baseline, $T_k$ is the target, and $A_k(t)$ is the actual value at time $t$, with the numerator counting movement in the *improving* direction only.

**Example**

At Month 6, OTIF is 91% (baseline 82%, final target 96%) and PPM is 780 (baseline 2,400, target 400).

$$\pi_{\text{OTIF}} = \frac{91 - 82}{96 - 82} = \frac{9}{14} = 0.643$$



$$\pi_{\text{PPM}} = \frac{2{,}400 - 780}{2{,}400 - 400} = \frac{1{,}620}{2{,}000} = 0.810$$

**Output**

OTIF is 64.3% of the way to target and PPM is 81.0% of the way. Compared with the Milestone 2 checkpoints (OTIF 93%, PPM 600), OTIF (91%) and PPM (780) are both slightly behind plan; the review should determine whether the shortfall reflects a temporary variation or a structural gap needing additional support. [Inference] Linear interpolation of progress assumes roughly proportionate improvement over time; some improvements (for example, systemic process changes) show step changes rather than smooth trends.

#### PIP Scorecard and Status Logic

```yaml
performance_improvement_plan:
  pip_id: "PIP-2025-0087"
  supplier_id: "SUP-30412"
  supplier_tier_before: preferred
  start_date: "2025-02-03"
  end_date: "2025-11-03"
  executive_sponsors:
    buyer: "VP Supply Chain"
    supplier: "COO"
  root_causes:
    supplier_side:
      - "Inadequate process control on machining operation 40"
      - "Weak incoming-material inspection"
      - "Planning function without finite-capacity scheduling"
    buyer_side:
      - "Forecast changes averaging 28% inside frozen window"
      - "Two late engineering changes affecting drawings"
  kpis:
    otif_pct:      {baseline: 82.0, target: 96.0, weight: 0.30}
    ppm:           {baseline: 2400, target: 400,  weight: 0.30}
    car_closure_days: {baseline: 34, target: 14, weight: 0.15}
    cpk_critical:  {baseline: 0.85, target: 1.33, weight: 0.15}
    audit_major_findings: {baseline: 5, target: 0, weight: 0.10}
  milestones:
    - {name: "Containment in place; 100% inspection", due: "2025-02-17", status: "complete"}
    - {name: "Root-cause and action plan approved", due: "2025-03-03", status: "complete"}
    - {name: "Milestone review 1", due: "2025-05-05", status: "complete"}
    - {name: "Milestone review 2", due: "2025-08-04", status: "pending"}
    - {name: "Final evaluation", due: "2025-11-03", status: "pending"}
  buyer_commitments:
    - "Freeze forecasts inside 6-week window with change notes"
    - "Assign one SQE and one process engineer at 40% time"
    - "Change-control discipline for engineering changes"
  interim_measures:
    - "Dual-source qualification of alternate supplier initiated"
    - "Safety stock increased to 6 weeks"
    - "No new business awards during PIP"
  consequences:
    success: "Restore preferred status after 6 months of sustained performance"
    partial: "Extend 90 days with narrowed scope; volume cap"
    failure: "Initiate managed exit; transfer volume to alternate source"
```

#### Weighted PIP Achievement Score

$$A_{\text{PIP}} = \sum_{k} w_k \cdot \text{ach}_k, \qquad \text{ach}_k = \min\left(1,\ \pi_k\right)$$

**Example**

Final-period achievements: OTIF closed 100% of gap (reached 96.5%), PPM closed 95%, CAR closure closed 100%, $C_{pk}$ closed 78%, audit major findings closed 100%.

| KPI | Weight | Achievement | Weighted |
| --- | --- | --- | --- |
| OTIF | 0.30 | 1.00 | 0.300 |
| PPM | 0.30 | 0.95 | 0.285 |
| CAR closure | 0.15 | 1.00 | 0.150 |
| $C_{pk}$ | 0.15 | 0.78 | 0.117 |
| Audit findings | 0.10 | 1.00 | 0.100 |
| **Total** |  |  | **0.952** |

**Output**

$A_{\text{PIP}} = 0.952$ (95.2%). Against an illustrative success threshold of 90% with a rule that no critical-characteristic KPI may fall below 80% closure, the $C_{pk}$ result (78%) fails the floor rule, so the outcome is classified as **partial success**: the supplier receives a short extension focused on process capability. [Inference] Combining an aggregate threshold with per-KPI floors prevents strong performance in easy metrics from masking a critical failure.

#### PIP Outcome Classification

| Outcome | Criteria (Illustrative) | Action |
| --- | --- | --- |
| **Success** | Aggregate achievement ≥ 90%, all critical KPIs at or above floor, sustained for a defined period | Close PIP; restore status progressively; maintain monitoring |
| **Partial success** | Aggregate 70–90% or a critical KPI below floor | Extension (typically 60–90 days) with narrower scope; retain restrictions |
| **Failure** | Aggregate < 70%, missed critical milestone, or evidence of non-cooperation | Escalate to executive decision; initiate exit or restructuring |
| **Aborted (external)** | Supplier insolvency, force majeure, strategic change | Transition to relevant protocol |

---

### Governance and Roles for PIPs

| Role | Responsibility |
| --- | --- |
| **Executive sponsor (buyer)** | Approves initiation, resources, consequences; engages supplier executives |
| **Executive sponsor (supplier)** | Commits resources and leadership; accountable for delivery |
| **PIP lead (buyer)** | Designs and manages the plan, coordinates cross-functional support, maintains the record |
| **PIP lead (supplier)** | Owns day-to-day execution and reporting |
| **Supplier quality / development engineers** | Provide technical coaching, audits, and verification |
| **Category / sourcing manager** | Aligns commercial actions (volume, contingency sources) |
| **Finance** | Validates cost impact and commercial consequences |
| **Legal counsel** | Reviews consequences, reservation of rights, and exit readiness |
| **Risk and continuity owner** | Manages contingency sourcing and inventory buffers |
| **Governance office / SRM** | Maintains policy, register, and consistency across suppliers |

#### Review Cadence

| Forum | Frequency | Purpose |
| --- | --- | --- |
| Operational check-in | Weekly | Actions, blockers, containment status |
| PIP review meeting | Monthly | KPI trends, milestone progress, resource needs |
| Executive checkpoint | Quarterly or at each formal milestone | Decisions on continuation, extension, or escalation |
| Final evaluation | End of PIP | Outcome classification and next step |

---

### Interim Risk Management During a PIP

A PIP exposes the buyer to continued risk while improvement is attempted. Protective measures run in parallel.

| Measure | Description |
| --- | --- |
| **Containment** | Enhanced inspection, sorting, incoming-quality controls, or supplier-site quality gates |
| **Safety stock** | Temporary inventory buffers for critical items |
| **Dual-source qualification** | Begin qualifying an alternate source so the buyer is not dependent on PIP success |
| **Production allocation** | Shift a portion of volume to alternates where feasible |
| **Freeze on new awards** | Hold new business until performance recovers |
| **Enhanced monitoring** | More frequent data and site visits |
| **Financial monitoring** | Track liquidity and solvency indicators |
| **Legal reservation of rights** | Written statement that PIP participation does not waive termination rights or remedies |
| **IP and tooling protection** | Confirm tooling location, condition, and ownership; ensure access rights |
| **Communication with internal stakeholders** | Engineering, production, sales, and customer teams informed of risk |

**Key Points**

- A PIP without parallel contingency planning is a bet on success. The contingency plan is what makes the PIP credible to the supplier (consequences are real) and safe for the buyer.
- Overly aggressive contingency actions can undermine the PIP by signaling lack of confidence or by starving the supplier of volume needed to fund improvement. Balance transparency with protection.

---

### Buyer Accountability and Fairness

Legitimate PIPs demonstrate fairness and reciprocity.

| Fairness Practice | Description |
| --- | --- |
| **Shared root-cause analysis** | Both parties agree on causes, including buyer-caused ones |
| **Buyer commitments in the PIP** | Documented actions the buyer will take (forecast stability, change discipline, payment reliability, timely responses) |
| **Reasonable timelines** | Targets achievable within the period given process complexity |
| **Resource support** | Offer technical assistance and access to buyer expertise |
| **Clear, objective metrics** | Data definitions agreed in advance; no moving goalposts |
| **Documented communication** | Written records of expectations and progress |
| **Escalation paths** | Supplier can raise concerns to buyer executives |
| **Consistency** | Similar suppliers are treated alike under the same policy |
| **Respect and dignity** | Communications avoid blame and preserve the supplier's standing with its own workforce and customers |
| **Non-retaliation** | Suppliers can raise concerns or disputes without adverse treatment |

[Inference] Practitioner experience suggests that PIPs perceived as pretext for exit produce defensive behavior and lower success rates. Where exit is already the intended outcome, transparent communication about a transition is generally preferable to a PIP that is not intended to be honored.

---

### Exit Protocols

#### Reasons for Exit

| Category | Examples |
| --- | --- |
| **Performance failure** | PIP failure; persistent quality, delivery, or cost underperformance |
| **Compliance and ethics** | Violations of code of conduct, sanctions, labor and human-rights breaches, bribery, data falsification |
| **Safety and regulatory** | Product safety failures, regulatory action, loss of required certifications |
| **Financial distress** | Insolvency risk, inability to invest or maintain capacity |
| **Strategic realignment** | Portfolio rationalization, technology shift, insourcing, category redesign |
| **Risk concentration** | Excess dependence or geopolitical exposure |
| **Ownership change** | Acquisition by a competitor or by an unacceptable owner |
| **Relationship breakdown** | Loss of trust, unresolved disputes, unworkable governance |
| **IP or security breach** | Confirmed misuse or leakage of protected information |
| **End of contract term** | Non-renewal following review |
| **Market or technology obsolescence** | Product or component end-of-life |

#### Exit Types

| Type | Description | Typical Timeline |
| --- | --- | --- |
| **Phase-out / managed transition** | Gradual reduction of volume with parallel ramp-up at alternates | 6–24+ months (varies by complexity) |
| **Category or part-number exit** | Exit from specific products while retaining others | Weeks to months |
| **Non-renewal** | Allow the contract to expire | Per contract term |
| **Termination for convenience** | Ending the contract without cause, subject to notice and any compensation terms | Per notice period |
| **Termination for cause** | Ending for breach, with notice and cure periods where applicable | Per contract; may be immediate for material or incurable breaches |
| **Immediate suspension of purchasing** | Halting new orders pending investigation | Immediate; short-term |
| **Mutual exit / negotiated separation** | Agreed wind-down with settlement | Negotiated |
| **Insolvency-driven exit** | Response to supplier insolvency | Urgent; governed by insolvency law |

#### Exit Decision Gate

Before committing to exit, a formal gate confirms readiness.

| Gate Question | Evidence |
| --- | --- |
| Have improvement options been fairly attempted or ruled out? | PIP record, corrective actions, root-cause analysis |
| Are the grounds documented and defensible? | Performance data, audit reports, notices |
| Is the contractual right to exit confirmed? | Legal review of termination clauses, notice, and cure periods |
| Is replacement capacity qualified or on a credible path? | Alternate-source qualification status, capacity confirmation |
| Are transition costs and risks quantified and accepted? | Transition business case |
| Are IP, tooling, and data recovery plans defined? | Asset inventory and retrieval plan |
| Are regulatory, customer, and quality approvals planned? | Change-control and approval schedule |
| Are stakeholders aligned and communications planned? | Cross-functional sign-off, internal and external communications |
| Are legal and reputational risks reviewed? | Counsel opinion, risk assessment |
| Is there a contingency for supplier retaliation or disruption? | Buffer stock, expedite options, legal safeguards |

```mermaid
flowchart TD
    A[Exit Recommendation] --> B[Exit Decision Gate: Cross-Functional Review]
    B --> C{Gate Criteria Met?}
    C -->|No| D[Close Gaps: Qualify Alternates, Legal Review, Asset Plan]
    D --> B
    C -->|Yes| E[Approve Exit Strategy and Timeline]
    E --> F[Build Transition Plan: Sourcing, Tooling, Data, Quality, Regulatory]
    F --> G[Issue Notice per Contract with Legal Review]
    G --> H[Execute Transition: Ramp Alternates, Reduce Volume]
    H --> I[Recover Assets: Tooling, IP, Data, Inventory]
    I --> J[Financial and Legal Closure: Settle, Release, Certify Destruction]
    J --> K[Post-Exit Review and Lessons Learned]
```

---

### Exit Transition Planning

A transition plan covers all dimensions of dependency.

#### Transition Workstreams

| Workstream | Key Activities |
| --- | --- |
| **Sourcing and capacity** | Identify and qualify alternates; secure capacity commitments; negotiate terms; plan ramp curves |
| **Product and process qualification** | First-article inspection, process validation, capability studies, regulatory and customer approvals |
| **Tooling and equipment** | Verify ownership, condition, location; plan retrieval or duplication; arrange transport and re-qualification |
| **Intellectual property and data** | Recover drawings, specifications, software, and data; certify return or destruction; revoke access; enforce confidentiality |
| **Inventory and supply continuity** | Last-time buys, safety stock, work-in-process disposition, consignment stock, finished goods |
| **Logistics** | Transportation changes, customs and trade compliance, packaging and labeling, warehouse moves |
| **Quality assurance** | Enhanced inspection during transition, traceability, containment for early-life issues |
| **Financial** | Open purchase orders, payment reconciliation, disputed amounts, termination charges, tooling amortization, set-offs |
| **Legal and contractual** | Notice, cure periods, release terms, warranty continuation, indemnities, dispute-resolution posture |
| **People and knowledge** | Knowledge transfer from supplier engineers, documentation, training of alternate source |
| **Sub-tier and dependent suppliers** | Notify or reassign Tier 2 relationships, address directed-buy arrangements, and manage impacts |
| **Compliance and regulatory** | Record-keeping obligations, notification to regulators where required, product traceability |
| **Communications** | Internal stakeholders, the supplier, affected customers, and (if appropriate) other suppliers |
| **Risk management** | Monitoring supplier behavior, contingency for disruption, financial-distress watch |

#### Transition Timeline Estimation

The critical path of an exit depends on the longest of several parallel lead times.

$$T_{\text{exit}} = \max\left(T_{\text{qual}},\ T_{\text{tooling}},\ T_{\text{capacity}},\ T_{\text{regulatory}}\right) + T_{\text{ramp}} + T_{\text{buffer}}$$

where $T_{\text{qual}}$ is the alternate's qualification time, $T_{\text{tooling}}$ is the tooling duplication or transfer time, $T_{\text{capacity}}$ is the time to secure capacity, $T_{\text{regulatory}}$ is the approval time for regulated changes, $T_{\text{ramp}}$ is the volume ramp duration, and $T_{\text{buffer}}$ is the schedule contingency.

**Example**

Transition lead times (weeks): alternate qualification 20, new tooling 26, capacity contracting 12, regulatory notification and approval 30. Ramp to full volume: 10 weeks. Buffer: 6 weeks.

$$T_{\text{exit}} = \max(20, 26, 12, 30) + 10 + 6 = 30 + 10 + 6 = 46 \text{ weeks}$$

**Output**

The exit requires about 46 weeks (roughly 10.6 months), driven by regulatory approval rather than qualification or tooling. The critical path suggests starting regulatory engagement immediately and running tooling and qualification in parallel. [Inference] Lead times are estimates; regulated industries and complex tooling can extend timelines significantly, which is why exit planning should begin before formal notice.

#### Volume Phasing

A phased ramp-down/ramp-up limits risk.

| Month | Incumbent Share | Alternate Share | Notes |
| --- | --- | --- | --- |
| 0 | 100% | 0% | Baseline; alternates in qualification |
| 3 | 90% | 10% | Alternate pilot lots |
| 6 | 70% | 30% | Alternate capability confirmed |
| 9 | 40% | 60% | Incumbent on wind-down; buffer stock held |
| 12 | 10% | 90% | Final build and last-time buy |
| 14 | 0% | 100% | Exit complete; warranty and residual obligations continue |

#### Inventory and Last-Time Buy

For components with long lead times or single-source constraints, a last-time buy protects supply during transition.

$$Q_{\text{LTB}} = D \cdot (T_{\text{transition}} + T_{\text{safety}}) \cdot (1 - s)$$

where $D$ is average demand per period, $T_{\text{transition}}$ is the remaining transition period, $T_{\text{safety}}$ is the safety horizon, and $s$ is the share of demand already covered by the alternate's committed output.

**Example**

Monthly demand is 20,000 units. The exit requires 8 more months of incumbent supply, with a 2-month safety horizon, and the alternate will cover an average 25% of demand over that window.

$$Q_{\text{LTB}} = 20{,}000 \times (8 + 2) \times (1 - 0.25) = 20{,}000 \times 10 \times 0.75 = 150{,}000 \text{ units}$$

**Output**

A last-time buy of about 150,000 units covers the period. [Inference] The formula is a planning heuristic; actual quantities must consider shelf life, obsolescence risk, engineering-change exposure, and working-capital cost, and any contractual limits on the supplier's obligation to fulfill.

---

### Contractual and Legal Framework for Exit

Exit rights and obligations should be defined at contracting; exit is far harder when the contract is silent.

#### Termination Grounds and Mechanisms

| Mechanism | Description | Considerations |
| --- | --- | --- |
| **Termination for cause (material breach)** | Right to terminate after breach, usually with notice and cure period | Define materiality; specify cure period; distinguish curable and incurable breaches |
| **Termination for convenience** | Right to terminate without cause on notice | May require notice period and compensation for unrecovered investment |
| **Termination for insolvency** | Rights triggered by insolvency events | Enforceability of *ipso facto* clauses is restricted in some jurisdictions [Inference] |
| **Termination for change of control** | Right triggered by acquisition or ownership change | Notice and consent provisions |
| **Termination for compliance or ethics violations** | Immediate or fast-track termination for serious violations | Define triggers precisely |
| **Termination for force majeure (prolonged)** | Exit after extended inability to perform | Duration thresholds |
| **Non-renewal** | Allow the term to expire | Notice deadlines matter |
| **Partial termination** | End specific parts, sites, or product lines | Requires scoping clarity |

#### Essential Exit-Related Clauses

| Clause | Function |
| --- | --- |
| **Notice and cure provisions** | Define timing, format, and cure rights |
| **Transition assistance** | Obligation to support orderly transfer (knowledge, documentation, capacity, continued supply for a defined period) |
| **Continued supply during wind-down** | Supplier must keep supplying at agreed terms for a minimum period after notice |
| **Tooling and equipment return** | Rights of access, removal, and condition; no liens or holds |
| **IP and data return and destruction** | Certification, sub-tier coverage, retention exceptions |
| **Last-time buy rights** | Buyer right to place final orders at agreed prices |
| **Inventory buy-back / disposition** | Treatment of raw materials, WIP, and finished goods |
| **Warranty and support tail** | Continuing obligations for delivered product |
| **Spare parts and end-of-life obligations** | Supply of service parts for a defined period |
| **Payment and set-off** | Final reconciliation; treatment of disputed amounts and credits |
| **Termination charges and cost recovery** | Any agreed compensation for unamortized investments |
| **Non-solicitation and non-compete** | Restrictions on hiring or competing, subject to law |
| **Confidentiality survival** | Obligations continuing post-termination |
| **Dispute-resolution continuity** | Pending disputes and governing forum |
| **Step-in and escrow release** | Access to design data or code on triggers |
| **Cooperation with successors** | Duty to cooperate with replacement suppliers |
| **Regulatory record retention** | Access to quality and traceability records |

**Key Points**

- Termination without a valid contractual basis can expose the buyer to wrongful-termination claims. Legal review of grounds, notice mechanics, and cure procedures should precede any notice.
- Requirements and remedies differ by jurisdiction (including statutory protections in some countries for distributors, agents, or long-term suppliers). Counsel should confirm the applicable law.
- Where termination is for convenience, compensation for the supplier's unrecovered investment may be expected or contractually required.

#### Notice and Timing Discipline

- Calendar all notice deadlines and renewal windows.
- Follow the exact contractual notice form (written, addressed to the specified party, delivered by the required method).
- Do not signal exit informally in ways that undermine a later claim of breach or create estoppel arguments [Inference], and keep communications factual.
- Preserve evidence of breaches and cure opportunities before issuing notices.

---

### Special Exit Scenarios

#### Immediate Termination for Serious Breach

Serious cases (safety, sanctions, ethics, data falsification, IP theft) may warrant rapid action.

| Step | Action |
| --- | --- |
| 1 | Secure continuity first: emergency inventory, alternate suppliers, expedite channels |
| 2 | Preserve evidence and place holds on relevant records |
| 3 | Suspend purchasing and access to systems and data |
| 4 | Legal review of termination rights and notice |
| 5 | Issue notice with clear grounds and reservation of rights |
| 6 | Retrieve tooling and IP; enforce return and destruction |
| 7 | Communicate to internal stakeholders and, where required, regulators or customers |
| 8 | Manage disputes and potential injunctive relief |

[Inference] Even severe breaches may require a period of continued supply during transition if no alternative exists; buyers sometimes maintain limited operations under strict controls while an alternative is qualified, subject to legal and ethical constraints (for example, not continuing to source from a supplier with confirmed forced labor).

#### Supplier Insolvency

| Consideration | Response |
| --- | --- |
| **Early warning** | Financial monitoring, payment-behavior signals, supply disruptions |
| **Rights review** | Set-off, retention of title, tooling ownership, escrow release, license survival |
| **Continuity actions** | Secure inventory, tooling, and data; consider financial support or direct payment to sub-tiers (with legal advice) |
| **Legal caution** | Payments or transfers made shortly before insolvency may be challengeable under local insolvency law; stay powers and *ipso facto* limits can restrict termination [Inference] |
| **Insolvency practitioner engagement** | Communicate early with administrators or trustees about continued supply and asset retrieval |
| **Alternate qualification** | Accelerate alternative sourcing |
| **Sub-tier exposure** | Assess which Tier 2 suppliers depend on the failing supplier and may also fail |

#### Exit From a Sole-Source or Strategic Supplier

- Begin alternate development well in advance; consider insourcing or design changes.
- Use staged transitions and parallel production.
- Negotiate continued supply commitments as part of the wind-down.
- Consider compensation or co-investment in transition to reduce risk of supplier retaliation or disengagement.
- Protect knowledge transfer with incentives and documentation requirements.

#### Exit From a Supplier Embedded in Joint Development or IP-Intensive Work

- Confirm IP ownership and license rights before notice.
- Secure escrowed design data and source code.
- Establish clean separation of jointly developed IP; document contributions.
- Ensure continuity for ongoing products (spares, support, updates).
- See the IP protection topic in this chapter for detailed asset-recovery controls.

#### Ethical and Responsible-Sourcing Exits

Where exit follows human-rights or labor violations, responsible-disengagement principles apply.

- Consider whether remediation with time-bound expectations is feasible and better for affected workers than abrupt exit; severe violations (for example, forced or child labor) may require immediate action consistent with policy and law.
- Assess the impact of exit on workers (for example, job losses) and consider mitigation, where possible.
- Document due-diligence steps and reasoning to demonstrate responsible conduct.
- [Inference] Responsible-business frameworks in many jurisdictions expect companies to weigh consequences for affected people when disengaging; approaches should be aligned with legal, ethical, and stakeholder expectations.

---

### Financial Settlement and Closure

Exit often involves outstanding financial issues that must be resolved explicitly.

| Item | Considerations |
| --- | --- |
| **Open purchase orders** | Cancel, complete, or reassign; cancellation charges |
| **Final invoices and credits** | Reconcile deliveries, returns, rebates, penalties, and credits |
| **Disputed amounts** | Escrow or hold under contract; dispute-resolution process |
| **Tooling and capital investment** | Unamortized balances, buy-out, transfer, or write-off |
| **Raw material and WIP** | Buy-back, disposal, or supplier retention |
| **Warranty and returns** | Continuing responsibilities and provisions |
| **Set-off and counterclaims** | Legal right to net amounts; accounting treatment |
| **Taxes, duties, and customs** | Final reconciliation, refunds, and compliance |
| **Accounting treatment** | Provisions, impairments, and disclosures |

#### Termination Cost Model

$$C_{\text{exit}} = C_{\text{transition}} + C_{\text{tooling}} + C_{\text{inventory}} + C_{\text{settlement}} + C_{\text{disruption}} + C_{\text{legal}}$$

**Example**

| Component | Estimate ($K) |
| --- | --- |
| Alternate qualification and validation | 380 |
| Tooling duplication or transfer | 620 |
| Inventory write-down and last-time-buy carrying cost | 210 |
| Settlement (unamortized supplier investment, cancellation charges) | 260 |
| Expected disruption cost (probability-weighted) | 350 |
| Legal and advisory | 120 |

$$C_{\text{exit}} = 380 + 620 + 210 + 260 + 350 + 120 = 1{,}940$$

**Output**

Estimated exit cost of about $1.94M. This figure should be compared with the ongoing cost of retaining the underperforming supplier over the relevant horizon and with the risk-adjusted costs of alternatives. [Inference] Disruption costs are probabilistic and typically the largest source of estimation error; sensitivity analysis is advisable.

---

### Information, Access, and Asset Recovery Checklist

| Category | Action | Verification |
| --- | --- | --- |
| **System access** | Revoke supplier accounts, portal access, VPN, and shared workspaces on effective date | Access logs, identity-system reports |
| **Documents and data** | Request return or certified destruction of all buyer data and confidential information, including backups and sub-tier copies | Signed destruction certificate; audit sample |
| **Tooling** | Inventory, inspect, tag, and retrieve tooling; document condition | On-site verification; photographs; transfer receipts |
| **Samples and prototypes** | Retrieve or destroy | Serialized reconciliation |
| **Software and code** | Recover source and build environments; confirm deletion of copies | Repository audit; attestation |
| **Physical materials and packaging** | Retrieve or dispose of buyer-branded material to prevent misuse | Reconciliation; destruction certificate |
| **Brand and trademark use** | Terminate license and remove buyer marks from products, websites, and marketing | Written confirmation; monitoring |
| **Engineering knowledge** | Capture documentation and process data from the supplier | Completed knowledge-transfer checklist |
| **Confidentiality reminders** | Written notice of surviving obligations | Delivered notice |
| **Personnel** | Manage supplier personnel on buyer sites; return badges and equipment | Exit checklist |

```python
from dataclasses import dataclass, field
from datetime import date
from enum import Enum

class ItemStatus(Enum):
    OPEN = "Open"
    IN_PROGRESS = "In progress"
    VERIFIED = "Verified"
    BLOCKED = "Blocked"

@dataclass
class ExitItem:
    category: str
    description: str
    owner: str
    due: date
    status: ItemStatus = ItemStatus.OPEN
    critical: bool = False

@dataclass
class ExitPlan:
    supplier_id: str
    effective_date: date
    items: list[ExitItem] = field(default_factory=list)

    def completion_pct(self) -> float:
        if not self.items:
            return 0.0
        done = sum(1 for i in self.items if i.status == ItemStatus.VERIFIED)
        return 100.0 * done / len(self.items)

    def overdue(self, today: date) -> list[ExitItem]:
        return [i for i in self.items if i.status != ItemStatus.VERIFIED and i.due < today]

    def critical_blockers(self) -> list[ExitItem]:
        return [i for i in self.items if i.critical and i.status != ItemStatus.VERIFIED]

plan = ExitPlan("SUP-30412", date(2025, 12, 1), [
    ExitItem("Access", "Revoke portal and VPN accounts", "IT Security", date(2025, 12, 1), ItemStatus.VERIFIED, True),
    ExitItem("Tooling", "Retrieve and inspect housing mold", "Tooling Manager", date(2026, 1, 15), ItemStatus.IN_PROGRESS, True),
    ExitItem("Data", "Certified destruction of drawings and backups", "IP Counsel", date(2026, 1, 31), ItemStatus.OPEN, True),
    ExitItem("Finance", "Final invoice reconciliation", "Finance", date(2026, 2, 15), ItemStatus.OPEN),
    ExitItem("Quality", "Close warranty tail and records transfer", "Quality Lead", date(2026, 3, 31), ItemStatus.OPEN),
])

today = date(2026, 2, 1)
print(f"Completion: {plan.completion_pct():.0f}%")
for i in plan.overdue(today):
    print(f"OVERDUE: [{i.category}] {i.description} (owner {i.owner}, due {i.due})")
for i in plan.critical_blockers():
    print(f"CRITICAL OPEN: [{i.category}] {i.description}")
```

**Output**



```
Completion: 20%
OVERDUE: [Tooling] Retrieve and inspect housing mold (owner Tooling Manager, due 2026-01-15)
OVERDUE: [Data] Certified destruction of drawings and backups (owner IP Counsel, due 2026-01-31)
CRITICAL OPEN: [Tooling] Retrieve and inspect housing mold
CRITICAL OPEN: [Data] Certified destruction of drawings and backups
```

One of five items (the access revocation) is verified, giving 20% completion. The two critical items (tooling retrieval and data destruction) remain open and overdue as of 2026-02-01. Real systems would integrate with the tooling register, identity management, and legal case-management platforms.

---

### Communication and Relationship Management

#### Communication Principles

| Principle | Practice |
| --- | --- |
| **Clarity** | State facts, requirements, and consequences plainly and consistently |
| **Timeliness** | Communicate early and at defined points; avoid surprises |
| **Documentation** | Keep written records of key communications and decisions |
| **Consistency of message** | Ensure buyer functions speak with one voice |
| **Respect** | Avoid blame language; recognize the supplier's employees and prior contributions |
| **Confidentiality** | Limit disclosure of the situation to those who need to know |
| **Channel discipline** | Use designated channels and contacts; avoid informal signals |
| **Legal review** | Review notices and sensitive communications with counsel |

#### Stakeholder Map

| Stakeholder | Communication Need |
| --- | --- |
| **Supplier executives** | Formal notices, PIP or exit rationale, expectations |
| **Supplier working teams** | Operational coordination and knowledge transfer |
| **Internal engineering, quality, planning, and production** | Risks, timelines, changes, and responsibilities |
| **Sales and customer teams** | Impacts on customers, contingency messaging |
| **Legal and compliance** | Contract and regulatory implications |
| **Finance** | Provisions, cash-flow, settlement |
| **Executive leadership** | Decisions, exposure, and escalation |
| **Replacement suppliers** | Requirements, ramp plans, and confidentiality |
| **Sub-tier suppliers** | Notice of changes, payment and delivery arrangements |
| **Regulators and certification bodies** | Required notifications and change approvals |
| **Other suppliers (where appropriate)** | Message that exits follow fair, documented processes |

#### Preserving Relationships and Reputation

- Where the relationship may resume in another form (for example, a different product line or later re-qualification), a professional exit preserves goodwill.
- Fair treatment of exiting suppliers affects the buyer's standing (customer-of-choice status) among the wider supply base.
- Avoid public disparagement; align public statements with legal counsel and communications teams.

---

### Program Governance and Metrics

#### Policy Elements

| Element | Description |
| --- | --- |
| **PIP policy** | Entry criteria, standard template, timelines, outcome rules, escalation |
| **Exit policy** | Decision gate, approval authority, transition standards, legal review requirements |
| **Contract standards** | Required termination, transition, tooling, IP, and continuity clauses |
| **Contingency planning standard** | Minimum requirements for alternates and buffers for critical categories |
| **Delegation of authority** | Who may approve a PIP, tier demotion, or exit, at what thresholds |
| **Central register** | PIPs and exits with status, dates, outcomes, and lessons |
| **Consistency review** | Periodic comparison of similar cases to ensure fair treatment |
| **Training** | Category managers, SQEs, and legal teams trained on process and communications |

#### Delegation-of-Authority Illustration

| Decision | Approver |
| --- | --- |
| Initiate watch status | Category manager |
| Open a PIP (non-strategic supplier) | Director of procurement and quality |
| Open a PIP (strategic supplier) | VP Supply Chain with executive sponsor |
| Demote supplier tier | Supplier governance committee |
| Approve managed exit (non-critical) | Director level |
| Approve exit of critical or sole-source supplier | Executive committee with legal and risk |
| Immediate termination for cause | VP/CPO with legal counsel |

#### Program Metrics

| Metric | Description |
| --- | --- |
| **PIP volume and distribution** | Number of PIPs by category, tier, and root cause |
| **PIP success rate** | Share ending in success, partial, or failure |
| **Time to recovery** | Time from PIP start to sustained target achievement |
| **Sustainment rate** | Share of successful PIPs still meeting targets at 6 and 12 months |
| **Buyer-caused root-cause share** | Portion of PIPs where buyer factors materially contributed |
| **Cost per PIP** | Internal effort and external cost |
| **Exit volume and reasons** | Number and category of exits |
| **Exit cycle time** | Time from decision to completion of transition |
| **Continuity incidents during exits** | Disruptions or shortages experienced |
| **Cost of exits vs. plan** | Variance to budget |
| **Asset recovery rate** | Share of tooling, data, and IP recovered and verified |
| **Legal outcomes** | Disputes, claims, and settlements arising from exits |
| **Repeat-issue rate** | Recurrence of same issues in later suppliers |

**PIP success rate:**

$$\rho_{\text{PIP}} = \frac{N_{\text{success}} + 0.5\, N_{\text{partial}}}{N_{\text{total}}}$$

**Example**

Of 40 PIPs completed over two years, 19 succeeded, 9 achieved partial success, and 12 failed.

$$\rho_{\text{PIP}} = \frac{19 + 0.5 \times 9}{40} = \frac{23.5}{40} = 58.75\%$$

**Output**

Weighted PIP success rate is about 58.8% (47.5% counting only full successes). [Inference] There is no universal benchmark; success rates depend on how selectively PIPs are used. A very high rate may indicate PIPs are opened only for easy cases; a very low rate may indicate PIPs are used as pretext for exit or opened too late.

---

### Worked Example: PIP Followed by Managed Exit of a Component Supplier

**Scenario**

A consumer-appliance manufacturer sources a control-panel assembly from a Tier 1 supplier ("Supplier K"). Over three quarters, OTIF averages 81% (requirement 95%), field-failure PPM is 3,100 (requirement 500), and two customer-facing recalls of small batches occur. Supplier K is a preferred supplier and the second-largest spend in the category. Alternative suppliers exist but require 6–8 months for full qualification.

**Step 1: Decision**

| Criterion | Assessment |
| --- | --- |
| Strategic importance | Moderate; not sole-sourced |
| Root cause | Mixed: supplier process-control and planning weaknesses; buyer forecast volatility (27% average change inside frozen window) and two late engineering changes |
| Improvability | Plausible; leadership acknowledges problems |
| Alternatives | Available with 6–8 months qualification |
| Contract position | Termination for cause available after cure period; convenience termination with 6 months' notice |
| Decision | Open a 9-month PIP while qualifying an alternate in parallel (dual-source) |

**Step 2: PIP Design**

| Element | Detail |
| --- | --- |
| Targets at Month 9 | OTIF ≥ 95%; PPM ≤ 500; CAR closure ≤ 14 days; $C_{pk}$ ≥ 1.33 on two critical dimensions; zero major audit findings |
| Buyer commitments | Freeze forecast inside 6 weeks; batch engineering changes quarterly; provide SQE and process engineer at 40% time; pay undisputed invoices within terms |
| Supplier commitments | Dedicated improvement lead; finite-capacity scheduling; SPC on critical operations; enhanced incoming inspection; executive monthly review |
| Interim measures | 100% functional test at supplier; buyer safety stock of 6 weeks; alternate source qualification; freeze on new awards |
| Consequences | Success: restore preferred status after 6 months of sustained performance; partial: 90-day extension with volume cap at 60%; failure: managed exit |

**Step 3: PIP Execution and Outcome (Illustrative)**

| KPI | Baseline | Month 3 | Month 6 | Month 9 | Target |
| --- | --- | --- | --- | --- | --- |
| OTIF | 81% | 86% | 90% | 92.5% | 95% |
| PPM | 3,100 | 1,900 | 1,150 | 820 | 500 |
| CAR closure (days) | 36 | 28 | 22 | 19 | 14 |
| $C_{pk}$ (critical dim. 1) | 0.82 | 0.95 | 1.08 | 1.14 | 1.33 |
| Major audit findings | 6 | 4 | 3 | 2 | 0 |

Achievement (gap closed) at Month 9:

- OTIF: $\frac{92.5 - 81}{95 - 81} = \frac{11.5}{14} = 0.821$
- PPM: $\frac{3{,}100 - 820}{3{,}100 - 500} = \frac{2{,}280}{2{,}600} = 0.877$
- CAR closure: $\frac{36 - 19}{36 - 14} = \frac{17}{22} = 0.773$
- $C_{pk}$: $\frac{1.14 - 0.82}{1.33 - 0.82} = \frac{0.32}{0.51} = 0.627$
- Audit findings: $\frac{6 - 2}{6 - 0} = 0.667$

Weighted (weights 0.30, 0.30, 0.15, 0.15, 0.10):

$$A_{\text{PIP}} = 0.30(0.821) + 0.30(0.877) + 0.15(0.773) + 0.15(0.627) + 0.10(0.667) = 0.246 + 0.263 + 0.116 + 0.094 + 0.067 = 0.786$$

**Output**

$A_{\text{PIP}} = 78.6\%$, below the 90% success threshold and with $C_{pk}$ at 62.7% closure (below the 80% floor). Outcome: **partial success**. The rules grant a 90-day extension with a 60% volume cap, and the alternate source, now qualified, takes the remaining 40%.

**Step 4: Extension and Final Evaluation**

After the 90-day extension, OTIF is 94%, PPM 640, and $C_{pk}$ 1.18. Improvement continues but remains short of the final targets. Given a persistent capability gap, a leadership turnover at the supplier, and the alternate's strong ramp performance, the governance committee decides to restructure: reduce Supplier K to a secondary source at 25% share for non-critical panel variants, with a defined further review at 12 months. This is a **restructuring** rather than full exit.

**Step 5: Contrasting Path: Managed Exit Had the PIP Failed**

Suppose instead that at Month 9 the PIP had failed and evidence showed falsified inspection records. The exit protocol would proceed as follows:

| Workstream | Action | Timeline |
| --- | --- | --- |
| Legal | Review breach and termination grounds; issue formal notice with cure period; reserve rights | Weeks 0–3 |
| Sourcing | Ramp alternate from 40% to 100% over 4 months; qualify second alternate for resilience | Months 0–4 |
| Inventory | Last-time buy of 45,000 units to cover the transition | Month 1 |
| Tooling | Retrieve buyer-owned tooling; inspect; transfer to alternate | Months 1–3 |
| IP and data | Revoke access; certified destruction of drawings and software; audit sample | Month 4 |
| Quality | Enhanced inspection on incoming parts from the incumbent and alternate | Months 0–5 |
| Finance | Reconcile open POs; settle disputed amounts; determine tooling amortization | Months 4–5 |
| Communications | Notify internal stakeholders and customers as required; brief affected teams | Ongoing |
| Post-exit | Lessons-learned review; update onboarding and audit protocols | Month 6 |

Estimated exit cost in this scenario:

| Component | $K |
| --- | --- |
| Alternate ramp and qualification (already partly incurred) | 180 |
| Tooling transfer | 240 |
| Last-time-buy carrying cost and write-down | 95 |
| Settlement | 110 |
| Disruption (probability-weighted) | 160 |
| Legal | 70 |
| **Total** | **855** |

**Conclusion**

Running the PIP in parallel with alternate qualification made the outcome resilient: whether Supplier K recovered, partly recovered, or failed, the buyer retained supply continuity and options. Including buyer-caused factors in the PIP (forecast freeze and change discipline) improved the supplier's chances and reduced the risk of a dispute. [Inference] The figures are hypothetical; real timelines and costs depend on product complexity, regulatory constraints, tooling, and contractual terms.

---

### Common Failure Modes and Mitigations

| Failure Mode | Symptom | Mitigation |
| --- | --- | --- |
| **PIP as pretext for exit** | Supplier disengages, disputes fairness | Decide honestly whether recovery is intended; if not, plan exit transparently |
| **Ignoring buyer-side root causes** | Supplier claims unfairness; PIP stalls | Include buyer factors in diagnosis and commitments |
| **No parallel contingency plan** | Disruption when the PIP fails | Dual-source qualification, safety stock, allocation plans |
| **Vague or shifting targets** | Disputes over outcome | Quantified KPIs, agreed definitions, baseline data, no goalpost changes |
| **Unrealistic timelines** | Failure due to infeasible expectations | Scope targets to process complexity; staged milestones |
| **Weak executive engagement** | PIP loses priority | Named sponsors, formal checkpoints, escalation |
| **Late PIP initiation** | Damage done before intervention | Early-warning triggers and defined entry criteria |
| **Inconsistent treatment** | Perceived favoritism, legal exposure | Central policy and register, consistency review |
| **Premature exit without readiness** | Supply disruption, quality escapes | Exit decision gate with qualification and continuity criteria |
| **Unclear contractual exit rights** | Wrongful-termination risk | Legal review; standard exit clauses in contracts |
| **Tooling and IP left behind** | Assets trapped or misused after exit | Tooling register, retrieval plan, certified destruction, access revocation |
| **Missed notice deadlines** | Unintended renewal or lost rights | Contract calendar, legal tracking |
| **Poor knowledge transfer** | Alternate struggles to reach quality | Contractual transition-assistance obligations; embedded engineers; documentation |
| **Financial disputes unresolved** | Prolonged claims, damaged reputation | Structured settlement, reconciliation, dispute-resolution path |
| **Supplier retaliation or slow-rolling** | Supply interruption, quality deterioration | Buffer stock, enhanced monitoring, negotiated transition incentives |
| **Ignoring sub-tier impacts** | Tier 2 suppliers stranded or disrupted | Sub-tier mapping and communication; directed-buy reassignments |
| **Weak documentation** | Unable to defend decisions | Contemporaneous records, decision logs, evidence preservation |
| **No lessons learned** | Same problems recur with the next supplier | Post-PIP and post-exit reviews feeding selection and onboarding |
| **Reputation and ethics oversights** | Public criticism or worker harm from abrupt exit | Responsible-disengagement assessment, communication planning |

---

### Best Practices Summary

1. **Use explicit entry criteria** for PIPs, based on sustained or systemic underperformance, with fair, consistent application.
2. **Diagnose honestly**, including buyer-side contributors, before assigning consequences.
3. **Decide with economics and risk**: compare improve, restructure, reduce, and exit using total-cost and probability-weighted analysis.
4. **Design PIPs formally**: quantified targets, staged milestones, resources, verification methods, and stated consequences, signed by executives.
5. **Run contingency in parallel**: containment, safety stock, and alternate qualification protect continuity and make consequences credible.
6. **Maintain fairness and reciprocity**: buyer commitments, realistic timelines, objective metrics, and respectful communication.
7. **Govern with cadence and ownership**: named sponsors, regular reviews, and a central register.
8. **Build exit rights into contracts** before they are needed: notice, cure, transition assistance, continued supply, tooling return, and IP destruction clauses.
9. **Gate the exit decision** with readiness criteria covering alternates, legal grounds, asset recovery, and continuity.
10. **Plan the transition on the critical path**: qualification, tooling, capacity, and regulatory approvals in parallel, with phased volumes and last-time-buy where appropriate.
11. **Protect IP and assets**: revoke access, recover tooling, and require certified return or destruction, extending to sub-tiers.
12. **Manage legal, financial, and communication dimensions**: legal review of notices, structured settlement, and consistent messaging.
13. **Respect ethical responsibilities**: consider impacts on workers and communities when exiting for responsible-sourcing reasons.
14. **Measure and learn**: track PIP success, sustainment, exit cost and cycle time, and feed lessons into selection, onboarding, and contract templates.
15. **Preserve optionality**: exit professionally so that future re-engagement or ecosystem reputation is not needlessly damaged.

---

### Related Topics

- Supplier scorecards, performance measurement, and early-warning indicators
- Corrective and preventive action (CAPA) and 8D problem-solving
- Supplier development and capability building
- Joint improvement programs and kaizen events
- Preferred and strategic supplier programs (tier movement and demotion)
- Conflict resolution and dispute management
- Intellectual property protection in supplier networks
- Supplier financial distress monitoring and insolvency response
- Dual sourcing, contingency sourcing, and supply continuity planning
- Contract termination clauses and transition-assistance drafting
- Supplier qualification and alternate-source onboarding
- Responsible-sourcing remediation and responsible-disengagement practices