## Root Cause Analysis and Corrective Action


Root Cause Analysis (RCA) is the disciplined investigation of why a nonconformance, disruption, or performance failure occurred, with the aim of finding the underlying system-level cause rather than the visible symptom. Corrective Action (CA) is the set of verified changes made to remove that cause so the failure does not recur. In a tiered supply chain (a focal firm, or Tier 0, supplied by Tier 1, Tier 2, and Tier N suppliers), the origin of a problem is often several tiers away from where it is detected. RCA and CA therefore depend on traceability, flow-down of requirements, shared evidence, and clear accountability across organizational boundaries.

### Core Concepts

| Term | Meaning | Purpose |
| --- | --- | --- |
| Containment | Immediate action that isolates suspect product, information, or process output and protects the customer | Stop the problem from spreading while the cause is unknown |
| Correction | Action that eliminates the detected nonconformity itself (rework, scrap, replacement) | Fix the instance |
| Corrective action | Action that eliminates the cause of a detected nonconformity | Prevent recurrence of the same problem |
| Preventive action | Action that eliminates the cause of a potential nonconformity | Prevent first occurrence, often via risk analysis (FMEA) and horizontal deployment |
| CAPA | Corrective and Preventive Action, the managed system for tracking investigations and actions to closure | Governance and auditability |
| SCAR | Supplier Corrective Action Request, a formal request from a customer to a supplier to investigate and correct a problem | Cross-tier accountability |
| 8D | Eight Disciplines problem-solving format (D0 to D8) | Structured team-based RCA and CA reporting |
| A3 | One-page structured problem-solving report originating in lean practice | Concise analysis and countermeasure communication |
| Escape point | The stage where a defect should have been detected but was not | Identifies detection-system weaknesses |
| Origin (occurrence) point | The stage where the defect was created | Identifies the process cause |

**Key Points**

- A complete investigation asks two questions: why did the problem occur (occurrence root cause), and why was it not detected (escape root cause). Fixing only one leaves the system exposed.
- Containment, correction, and corrective action are different actions with different timelines. Treating a correction (for example, sorting and scrapping parts) as a corrective action is a common failure.
- Root causes are usually systemic (design, process, procedure, management system). "Operator error" is rarely a sufficient end point and typically points to a latent system weakness.
- Corrective action is not complete until its effectiveness has been verified with evidence over an appropriate window.
- In multi-tier chains, the investigation scope, evidence access, and responsibilities must be agreed in advance through quality agreements and flow-down clauses.

### Role in Tiered Supply Chain Structures

A defect created at a deep tier can pass through several downstream value-adding steps before it is detected, which increases both the volume of affected product and the cost of correction. This is often summarized as a "cost grows with distance from origin" heuristic. The magnitude is context-dependent and not a universal constant [Inference].

Several quantitative relationships help frame tier-aware analysis:

- **Detection effectiveness** of stage $j$, the fraction of defects entering that stage that it catches:

$$DE_j=\frac{D_{caught,j}}{D_{entering,j}}$$

- **Escape probability** through $m$ successive detection stages, assuming independent stages:

$$P_{escape}=\prod_{j=1}^{m}\left(1-DE_j\right)$$

- **Rolled throughput yield** across $N$ process steps or tiers with first-pass yields $y_k$:

$$RTY=\prod_{k=1}^{N}y_k$$

- **Defective parts per million (DPPM)** for $D$ defective units in $N$ units delivered:

$$DPPM=10^{6}\cdot\frac{D}{N}$$

- **Lead-time variance decomposition** for delivery-performance RCA, where total lead time $L=\sum_i L_i$ across stages:

$$Var(L)=\sum_i Var(L_i)+2\sum_{i<j}Cov(L_i,L_j)$$

The decomposition identifies which stage contributes most to variability and whether delays are correlated (for example, a shared capacity constraint).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 320" width="100%" font-family="Arial, Helvetica, sans-serif" font-size="13" role="img">
<title>Defect Origin, Detection Gates, and Escape Across Tiers (svg_diagram)</title>
<rect x="0" y="0" width="800" height="320" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Defect Origin, Detection Gates, and Escape Across Tiers (svg_diagram)</text>
<text x="80" y="44" text-anchor="middle" font-size="12" fill="#b3261e" font-weight="bold">Origin</text>
<circle cx="80" cy="58" r="6" fill="#b3261e" />
<line x1="86" y1="58" x2="714" y2="58" stroke="#b3261e" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#a2)" />
<text x="400" y="50" text-anchor="middle" font-size="12" fill="#b3261e">Defect propagates whenever a detection gate misses it</text>
<rect x="20" y="75" width="120" height="60" rx="8" fill="#e8eef7" stroke="#3b5b92" />
<text x="80" y="101" text-anchor="middle" fill="#1b2a41" font-weight="bold">Tier 3</text>
<text x="80" y="120" text-anchor="middle" fill="#1b2a41">Materials</text>
<rect x="180" y="75" width="120" height="60" rx="8" fill="#e8eef7" stroke="#3b5b92" />
<text x="240" y="101" text-anchor="middle" fill="#1b2a41" font-weight="bold">Tier 2</text>
<text x="240" y="120" text-anchor="middle" fill="#1b2a41">Components</text>
<rect x="340" y="75" width="120" height="60" rx="8" fill="#e8eef7" stroke="#3b5b92" />
<text x="400" y="101" text-anchor="middle" fill="#1b2a41" font-weight="bold">Tier 1</text>
<text x="400" y="120" text-anchor="middle" fill="#1b2a41">Modules</text>
<rect x="500" y="75" width="120" height="60" rx="8" fill="#dff0e3" stroke="#2f6b3f" />
<text x="560" y="101" text-anchor="middle" fill="#14301b" font-weight="bold">Focal Firm</text>
<text x="560" y="120" text-anchor="middle" fill="#14301b">Tier 0 / OEM</text>
<rect x="660" y="75" width="120" height="60" rx="8" fill="#f6ecd9" stroke="#8a6a1f" />
<text x="720" y="101" text-anchor="middle" fill="#3a2d0a" font-weight="bold">Customer</text>
<text x="720" y="120" text-anchor="middle" fill="#3a2d0a">Field use</text>
<line x1="140" y1="105" x2="178" y2="105" stroke="#444444" stroke-width="2" marker-end="url(#a1)" />
<line x1="300" y1="105" x2="338" y2="105" stroke="#444444" stroke-width="2" marker-end="url(#a1)" />
<line x1="460" y1="105" x2="498" y2="105" stroke="#444444" stroke-width="2" marker-end="url(#a1)" />
<line x1="620" y1="105" x2="658" y2="105" stroke="#444444" stroke-width="2" marker-end="url(#a1)" />
<polygon points="160,93 168,105 160,117 152,105" fill="#ffffff" stroke="#444444" stroke-width="1.5" />
<polygon points="320,93 328,105 320,117 312,105" fill="#ffffff" stroke="#444444" stroke-width="1.5" />
<polygon points="480,93 488,105 480,117 472,105" fill="#ffffff" stroke="#444444" stroke-width="1.5" />
<polygon points="640,93 648,105 640,117 632,105" fill="#ffffff" stroke="#444444" stroke-width="1.5" />
<text x="160" y="155" text-anchor="middle" font-size="11" fill="#333333">Gate 1</text>
<text x="320" y="155" text-anchor="middle" font-size="11" fill="#333333">Gate 2</text>
<text x="480" y="155" text-anchor="middle" font-size="11" fill="#333333">Gate 3</text>
<text x="640" y="155" text-anchor="middle" font-size="11" fill="#333333">Gate 4</text>
<text x="400" y="190" text-anchor="middle" font-size="12" fill="#333333">Each gate (inspection, test, receiving check) catches a fraction DE of defects entering it</text>
<polygon points="20,285 780,285 780,220" fill="#fdecea" stroke="#a5472e" />
<text x="400" y="278" text-anchor="middle" font-size="12" fill="#3b1a10">Containment scope and correction cost grow with distance from origin (heuristic)</text>
<text x="400" y="306" text-anchor="middle" font-size="11" fill="#555555">Gates detect; only corrective action at the origin removes the cause</text>
</svg>

### Root Cause Analysis and Corrective Action Lifecycle

```mermaid
flowchart TD
    A["Detect and report problem"] --> B["Contain: isolate suspect product and information"]
    B --> C["Define problem: scope, data, Is / Is Not"]
    C --> D["Identify occurrence root cause"]
    C --> E["Identify escape root cause"]
    D --> F["Select and verify corrective actions"]
    E --> F
    F --> G["Implement corrective actions"]
    G --> H["Verify effectiveness over defined window"]
    H -->|"Not effective"| D
    H -->|"Effective"| I["Prevent recurrence: standardize, update FMEA and control plan"]
    I --> J["Horizontal deployment to similar processes, sites, suppliers"]
    J --> K["Close case and capture lessons learned"]
```

#### Phase 1: Detection and Containment

- Capture the signal: customer complaint, incoming inspection result, in-process alarm, field return, audit finding, or a delivery or planning exception.
- Contain: quarantine suspect lots, place shipments on hold, and sort or inspect inventory at every location in the chain (in transit, at suppliers, at distribution centers, and in customer hands).
- Use lot or serial genealogy to set containment boundaries (see the traceability query later in this document).
- Communicate promptly to upstream and downstream tiers affected.

**Best practice:** containment is time-critical and should not wait for root cause. It is also reversible and should be recorded with start and end dates so that its removal is a decision, not an accident.

#### Phase 2: Problem Definition

A precise problem statement prevents investigations from drifting. Elements to quantify:

- **What** object and defect or deviation, in measurable terms.
- **Where** (location, tier, process step, geography).
- **When** (first occurrence, pattern over time, shift, lot, season).
- **How much** (units, rate, DPPM, cost, service impact).
- **Is / Is Not analysis** (Kepner-Tregoe style), which contrasts where the problem is observed with comparable cases where it is not, to isolate distinguishing factors.

| Dimension | Is | Is Not | Distinguishing factor |
| --- | --- | --- | --- |
| Object | Connectors with plating voids | Connectors from other plating lines | Line A only |
| Defect | Voids at pin base | Cosmetic marks | Occurs at deposit boundary |
| Where | Tier 2 plating line A | Line B | Different bath chemistry source |
| When | Since start of week 38 | Before week 38 | New chemical lot introduced |
| Extent | 3000 PPM | Baseline 750 PPM | 4x increase |

#### Phase 3: Identify Root Causes

A rigorous investigation distinguishes three cause levels:

1. **Physical (proximate) cause:** the observable condition (a contaminated plating bath).
2. **Human or procedural cause:** the action or omission that allowed it (bath assay interval too long).
3. **Latent or systemic cause:** the management-system weakness (no incoming chemical lot acceptance criteria, no change-control trigger for new lots).

Corrective action should address the systemic level where the evidence supports it.

#### Phase 4: Define and Verify Corrective Actions

- Link each root cause to at least one action.
- Verify before full implementation: trial, pilot, or simulation to confirm the action removes the cause without creating new problems.
- Assign owner, due date, and acceptance evidence.

#### Phase 5: Implement and Validate Effectiveness

- Track completion against due dates.
- Validate effectiveness with objective data over a defined window (for example, a number of lots, production volume, or elapsed time) and with a statistical basis where possible.

#### Phase 6: Prevent Recurrence and Deploy Horizontally

- Update FMEA, control plans, work instructions, supplier requirements, and training.
- Check similar products, lines, sites, and suppliers for the same weakness.
- Record lessons learned in a searchable knowledge base.

### RCA Techniques

| Technique | Best for | Strengths | Limitations |
| --- | --- | --- | --- |
| 5 Whys | Single-thread causal chains, simple failures | Fast, no tooling | Prone to stopping at human error, single-path bias, investigator-dependent |
| Ishikawa (fishbone, 6M) | Brainstorming candidate causes across categories | Structured breadth | Lists hypotheses, not proof; needs data to confirm |
| Pareto analysis | Prioritizing which problem to attack | Focuses effort on the "vital few" | Depends on category definitions and data quality |
| Is / Is Not (Kepner-Tregoe) | Isolating distinguishing factors | Data-driven narrowing | Requires comparable reference cases |
| Fault Tree Analysis (FTA) | Complex failures with multiple contributing events, safety-critical analysis | Explicit logic, quantifiable | Time-consuming, relies on independence assumptions |
| FMEA | Anticipating failure modes before they occur | Preventive, links to controls | Scoring subjectivity; RPN limitations |
| Change analysis | Problems that began after a known change | Efficient when change history exists | Misses causes unrelated to recorded changes |
| Barrier analysis | Understanding which defenses failed | Highlights control failures | Needs a clear hazard and target model |
| Event and causal factor charting / cause mapping | Incidents with timelines and interacting factors | Visualizes sequence and conditions | Can become large and subjective |
| Statistical analysis (control charts, hypothesis tests, regression, DOE) | Quantitative confirmation of cause-effect | Objective evidence | Needs adequate data and sound sampling |
| 8D / A3 | Structured team reporting | Standardized communication | A format, not an analytical method by itself |

#### 5 Whys with Guardrails

Example chain for a recurring Tier 2 plating void problem:

1. Why were connectors rejected? Plating voids at the pin base.
2. Why did voids form? The plating bath contained organic contamination.
3. Why was the bath contaminated? A new additive lot with out-of-specification impurity levels was added.
4. Why was the lot used? It was released without incoming chemical analysis.
5. Why was there no analysis? The acceptance plan only covers raw materials by supplier certificate, and the change-control procedure does not treat a new chemical lot as a trigger.

Guardrails:

- Each answer must be supported by evidence, not opinion.
- Branch when more than one cause is plausible (use a tree rather than a single chain).
- Do not stop at "operator error" or "procedure not followed" without asking why the procedure could be bypassed.
- Test the logic in reverse: "if this cause were removed, would the effect disappear?"

#### Fishbone Structure (6M)

Standard categories are Method, Machine, Material, Measurement, Manpower (people), and Environment (Mother Nature). Supply chain variants add Market, Mission, or Information to cover planning and demand signals.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 360" width="100%" font-family="Arial, Helvetica, sans-serif" font-size="12" role="img">
<title>Fishbone Diagram for Tier 2 Plating Voids (svg_diagram)</title>
<rect x="0" y="0" width="800" height="360" fill="#ffffff" />
<text x="400" y="20" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Fishbone Diagram for Tier 2 Plating Voids (svg_diagram)</text>
<line x1="40" y1="180" x2="640" y2="180" stroke="#333333" stroke-width="3" />
<rect x="640" y="150" width="140" height="60" rx="8" fill="#fdecea" stroke="#a5472e" />
<text x="710" y="176" text-anchor="middle" fill="#3b1a10" font-weight="bold">Plating voids</text>
<text x="710" y="194" text-anchor="middle" fill="#3b1a10" font-size="11">Tier 2 line A</text>
<line x1="120" y1="62" x2="190" y2="180" stroke="#3b5b92" stroke-width="2" />
<text x="120" y="40" text-anchor="middle" font-weight="bold" fill="#1b2a41">Method</text>
<text x="120" y="55" text-anchor="middle" font-size="11" fill="#333333">Bath dwell time uncontrolled</text>
<line x1="320" y1="62" x2="390" y2="180" stroke="#3b5b92" stroke-width="2" />
<text x="320" y="40" text-anchor="middle" font-weight="bold" fill="#1b2a41">Material</text>
<text x="320" y="55" text-anchor="middle" font-size="11" fill="#333333">Tier 3 additive lot variance</text>
<line x1="520" y1="62" x2="590" y2="180" stroke="#3b5b92" stroke-width="2" />
<text x="520" y="40" text-anchor="middle" font-weight="bold" fill="#1b2a41">Measurement</text>
<text x="520" y="55" text-anchor="middle" font-size="11" fill="#333333">Bath assay interval too long</text>
<line x1="120" y1="298" x2="190" y2="180" stroke="#2f6b3f" stroke-width="2" />
<text x="120" y="320" text-anchor="middle" font-weight="bold" fill="#14301b">Machine</text>
<text x="120" y="335" text-anchor="middle" font-size="11" fill="#333333">Filter pump degraded</text>
<line x1="320" y1="298" x2="390" y2="180" stroke="#2f6b3f" stroke-width="2" />
<text x="320" y="320" text-anchor="middle" font-weight="bold" fill="#14301b">Manpower</text>
<text x="320" y="335" text-anchor="middle" font-size="11" fill="#333333">Shift handover gaps</text>
<line x1="520" y1="298" x2="590" y2="180" stroke="#2f6b3f" stroke-width="2" />
<text x="520" y="320" text-anchor="middle" font-weight="bold" fill="#14301b">Environment</text>
<text x="520" y="335" text-anchor="middle" font-size="11" fill="#333333">Rinse water quality drift</text>
</svg>

The fishbone lists hypotheses. Each branch still needs to be confirmed or rejected with data, as in the statistical steps below.

#### Pareto Analysis

The Pareto principle ("vital few and useful many") ranks categories by frequency or cost so that effort targets the largest contributors. Cumulative share is:

$$C_k=100\cdot\frac{\sum_{i=1}^{k}n_i}{\sum_{i=1}^{M}n_i}$$

where categories are sorted in descending order of count $n_i$. The common "80/20" outcome is an empirical tendency, not a guaranteed ratio.

#### Fault Tree Analysis

FTA decomposes a top event into combinations of basic events using logic gates. For independent basic events with probabilities $p_i$:

$$P_{AND}=\prod_i p_i,\qquad P_{OR}=1-\prod_i\left(1-p_i\right)$$

Independence is a simplification. Shared causes (a common supplier, environment, or tool) create dependence and can make real probabilities higher than the computed values.

#### FMEA and Prioritization

Failure Mode and Effects Analysis scores each failure mode by Severity ($S$), Occurrence ($O$), and Detection ($D$). The classical Risk Priority Number is:

$$RPN=S\times O\times D$$

For example, $S=8$, $O=4$, $D=6$ gives $RPN=192$. RPN has known weaknesses: different combinations of $S$, $O$, and $D$ can yield the same number, and severity is under-weighted. The AIAG and VDA FMEA Handbook (2019) therefore uses an Action Priority (AP) approach, which prioritizes by rule-based combinations with severity given primary weight. Confirm the method required by the applicable customer or standard.

#### Statistical Confirmation

- **Control charts** distinguish common-cause from special-cause variation and show when a process shifted.
- **Hypothesis tests** confirm differences between lines, lots, suppliers, or shifts. For two defect proportions $\hat{p}_1$ and $\hat{p}_2$ with pooled proportion $\hat{p}$:

$$z=\frac{\hat{p}_1-\hat{p}_2}{\sqrt{\hat{p}\left(1-\hat{p}\right)\left(\frac{1}{n_1}+\frac{1}{n_2}\right)}}$$

- **Design of Experiments (DOE)** tests candidate causes systematically by changing factors deliberately.

Statistical significance shows association within the data and is not by itself proof of mechanism. Pair it with engineering evidence.

### RCA for Supply Chain Performance Failures

Not all problems are product defects. The same discipline applies to delivery, planning, and inventory failures.

| Symptom | Typical cause categories | Evidence to examine |
| --- | --- | --- |
| Late or short supplier deliveries (OTIF failure) | Capacity constraint, upstream material shortage, transit variability, order-release delay, planning parameter error | Stage-level lead-time breakdown, supplier capacity data, ASN timestamps, change history |
| High forecast error or bias | Demand signal quality, promotion and event handling, aggregation level, model choice | Forecast vs. actual by segment, bias over time, override logs |
| Inventory record inaccuracy | Receiving errors, unit-of-measure mismatches, cycle-count gaps, process bypass | Transaction logs, count variance by location |
| Excess or obsolete stock | Forecast bias, minimum order quantities, engineering change handling | Demand history, item lifecycle status |
| Order amplification across tiers (bullwhip) | Demand signal processing, order batching, price fluctuation, rationing and shortage gaming | Order variance ratios by tier, ordering policy parameters |

The four commonly cited bullwhip causes (demand signal processing, order batching, price fluctuations, and rationing and shortage gaming) originate in the work of Lee, Padmanabhan, and Whang and provide a standard cause taxonomy for amplification problems.

### Corrective Action Design

#### Strength of Corrective Actions

| Strength | Examples | Reasoning |
| --- | --- | --- |
| Strong | Eliminate the hazard by design change, substitute material or process, automate, poka-yoke (error-proofing) that makes the error impossible | Does not depend on human attention |
| Intermediate | Detection controls with automatic rejection, standardized work with visual management, redundancy | Reduces risk but relies on controls working |
| Weak | Retraining, reminders, added manual inspection, procedure rewording | Depends on sustained human vigilance and tends to decay |

Corrective actions should favor strong actions where feasible. Training and added inspection may be appropriate as supporting measures but rarely suffice as the primary fix.

#### Effectiveness Verification

Define in advance what evidence demonstrates success:

- A metric (DPPM, repeat-failure count, late-delivery rate), a target, and a time or volume window.
- A statistical basis. If a corrective action is claimed to bring a defect rate below a target $p_t$, and zero defects are observed in $n$ independent units, the exact 95% upper confidence bound on the true rate is below $p_t$ when:

$$n\geq\frac{\ln\left(0.05\right)}{\ln\left(1-p_t\right)}$$

The "rule of three" approximation is $n\approx 3/p_t$. For a target of 1000 PPM ($p_t=0.001$), roughly 3000 consecutive defect-free units are needed. The approach assumes independent, representative samples.

- Re-inspection of the control that failed (the escape point) as well as the origin.

#### Containment and Corrective Timelines in Supplier Agreements

Typical (illustrative) response expectations in supplier quality agreements are shown below. Actual values are set contractually and vary by industry and severity.

| Milestone | Illustrative expectation |
| --- | --- |
| Acknowledgement and containment confirmation | Within 24 hours |
| Interim response (containment status, preliminary findings) | Within 24 to 72 hours |
| Root cause and corrective action plan | Within 10 to 15 business days |
| Implementation and effectiveness verification | 30 to 90 days, depending on production cycle |

#### The 8D Format

| Step | Purpose |
| --- | --- |
| D0 | Plan: assess whether 8D is needed, emergency response |
| D1 | Establish a cross-functional team (and tier representatives where relevant) |
| D2 | Describe the problem with quantified facts |
| D3 | Implement and verify interim containment |
| D4 | Identify and verify root causes (occurrence and escape) |
| D5 | Choose and verify permanent corrective actions |
| D6 | Implement and validate permanent corrective actions |
| D7 | Prevent recurrence: systems, standards, horizontal deployment |
| D8 | Close, recognize the team, and capture lessons learned |

#### Standards and Regulatory Context

| Standard or rule | Relevant requirement area (verify current edition and clause numbering) |
| --- | --- |
| ISO 9001:2015 | Clause 10.2, nonconformity and corrective action; risk-based thinking replaced a separate preventive-action clause |
| IATF 16949:2016 (automotive) | Clauses on problem solving and error-proofing (10.2.3, 10.2.4), customer-specific requirements |
| AS9100D (aerospace) | Clause 10.2, nonconformity and corrective action; additional supplier flow-down expectations |
| ISO 13485:2016 (medical devices) | Clauses 8.5.2 (corrective action) and 8.5.3 (preventive action) |
| U.S. FDA Quality Management System Regulation (QMSR) | Aligns the U.S. device regulation with ISO 13485 by reference, with an effective date of February 2, 2026; confirm current applicability |
| AIAG and VDA FMEA Handbook (2019) | Action Priority method for FMEA |

This summary is informational and not compliance advice. Requirements differ by industry, product, and jurisdiction.

### Tier-Aware Governance

#### Flow-Down and Quality Agreements

- **Flow-down:** the focal firm requires Tier 1 to impose equivalent corrective-action, traceability, and notification requirements on its own suppliers, and so on down the chain.
- **Quality agreement clauses:** notification of change, containment and response times, access to records, right to audit, data format and retention, and escalation paths.
- **Direct vs. indirect engagement:** for critical or single-source sub-tier parts, the focal firm may engage deep-tier suppliers directly, while for others it relies on the Tier 1 supplier to manage its sub-tier base.

#### Responsibility Matrix (illustrative RACI)

| Activity | Focal firm (Tier 0) | Tier 1 | Tier 2 / Tier N |
| --- | --- | --- | --- |
| Issue SCAR and define severity | A, R | I | I |
| Containment at own location | R | R | R |
| Containment across downstream inventory | A | R | C |
| Root cause investigation | C (reviews and challenges) | A, R | R (at origin tier) |
| Corrective action implementation at origin | I | A (sub-tier oversight) | R |
| Effectiveness verification | A (accepts) | R | R |
| Horizontal deployment | C | A, R | R |
| Update of requirements and agreements | A, R | R | C |

R = responsible, A = accountable, C = consulted, I = informed. Assignments vary by contract and industry.

#### Traceability as an RCA Enabler

Lot and serial genealogy links finished goods to the materials and processes that produced them. Recursive queries trace a failure upstream to its origin or a suspect lot downstream to every affected shipment. Without genealogy, containment must be broad and root-cause attribution is slow.

```sql
-- Downstream impact of a suspect lot (recursive CTE; syntax follows the SQL standard,
-- details such as the RECURSIVE keyword vary by SQL dialect)
WITH RECURSIVE impact(lot, depth) AS (
    SELECT child_lot, 1
    FROM lot_genealogy
    WHERE parent_lot = :suspect
    UNION ALL
    SELECT g.child_lot, i.depth + 1
    FROM lot_genealogy g
    JOIN impact i ON g.parent_lot = i.lot
)
SELECT lot, depth FROM impact ORDER BY depth, lot;
```

### Metrics for RCA and Corrective Action Performance

| Metric | Definition | Direction |
| --- | --- | --- |
| Containment time | Time from detection to confirmed containment | Lower |
| Mean time to root cause | Average time from problem definition to verified root cause | Lower |
| On-time CAPA closure rate | Closed actions within due date / total due | Higher |
| Effectiveness verification pass rate | Actions verified effective at first check / actions verified | Higher |
| Repeat-defect rate | Recurrences of closed issues / closed issues | Lower |
| Escape rate | Defects found downstream or by customer / total defects found | Lower |
| DPPM by supplier and tier | $10^6\cdot D/N$ per supplier | Lower |
| Aging of open CAPAs | Distribution of days open | Lower |
| Systemic-cause share | Corrective actions addressing systemic causes / total | Higher |
| Cost of poor quality (COPQ) | Internal failure plus external failure costs | Lower |

Cost of quality is commonly decomposed as:

$$CoQ=C_{prevention}+C_{appraisal}+C_{internal\ failure}+C_{external\ failure}$$

**Best practice:** monitor repeat-defect rate and effectiveness verification pass rate as the leading indicators of RCA quality. Fast closure combined with a high repeat rate typically indicates shallow root causes.

### Implementation Architecture

```mermaid
flowchart LR
    subgraph SIG["Signals"]
        S1["Incoming and final inspection"]
        S2["Customer complaints and returns"]
        S3["ASN, delivery, and planning exceptions"]
        S4["Process and sensor alarms"]
        S5["Audits"]
    end
    subgraph CORE["CAPA and RCA Platform"]
        C1["Case intake and severity triage"]
        C2["Containment workflow"]
        C3["RCA workspace: Is / Is Not, 5 Whys, fishbone, FTA"]
        C4["Action tracking and approvals"]
        C5["Effectiveness monitoring"]
    end
    subgraph DATA["Supporting Data"]
        D1["Lot and serial genealogy"]
        D2["Supplier master and quality agreements"]
        D3["FMEA and control plans"]
        D4["Process and test data"]
    end
    subgraph OUT["Outputs"]
        O1["Supplier scorecards and SCAR status"]
        O2["Lessons learned knowledge base"]
        O3["Management dashboards"]
    end
    S1 --> C1
    S2 --> C1
    S3 --> C1
    S4 --> C1
    S5 --> C1
    C1 --> C2
    C2 --> C3
    D1 --> C2
    D1 --> C3
    D4 --> C3
    D2 --> C3
    C3 --> C4
    C4 --> C5
    C5 -->|"Not effective"| C3
    C4 --> D3
    C5 --> O1
    C5 --> O2
    C5 --> O3
```

#### CAPA Record Schema (illustrative)

```yaml
capa_id: CAPA-2026-0412
severity: major
status: effectiveness_verification
origin_tier: tier_2
detected_at: {tier: tier_0, stage: incoming_inspection, date: 2026-09-22}
problem_statement: >
  Plating voids at pin base on connector P/N 4471, 3000 PPM versus 750 PPM baseline,
  Tier 2 plating line A, first seen week 38.
containment:
  actions: [quarantine_lots, sort_inventory_all_tiers, hold_shipments]
  start: 2026-09-22
  end: 2026-10-14
lot_scope: [PLATE-T2-4471, PLATE-T2-4472]
root_causes:
  occurrence: new additive lot outside impurity spec added to bath
  escape: acceptance plan relies on supplier certificate only; bath assay interval too long
  systemic: change control does not treat new chemical lot as trigger
actions:
  - {id: A1, type: corrective, strength: strong, desc: "Incoming chemical analysis per lot", owner: tier_2_quality, due: 2026-10-20}
  - {id: A2, type: corrective, strength: intermediate, desc: "Bath assay every shift with SPC limits", owner: tier_2_process, due: 2026-10-27}
  - {id: A3, type: preventive, strength: intermediate, desc: "Add new-lot trigger to change control", owner: tier_1_quality, due: 2026-11-03}
effectiveness_check:
  metric: DPPM
  target_ppm: 1000
  window: "3000 consecutive units without a plating-void defect"
horizontal_deployment: [plating_line_B, other_tier2_plating_suppliers]
```

#### CAPA Aging and Recurrence Query (illustrative)

```sql
-- PostgreSQL syntax; function names vary by dialect
SELECT
    supplier_id,
    COUNT(*) FILTER (WHERE status <> 'closed')                      AS open_cases,
    AVG(CURRENT_DATE - opened_date) FILTER (WHERE status <> 'closed') AS avg_age_days,
    COUNT(*) FILTER (WHERE recurrence_of_capa_id IS NOT NULL)         AS repeat_cases
FROM capa_cases
WHERE opened_date >= DATE '2026-01-01'
GROUP BY supplier_id
ORDER BY repeat_cases DESC, open_cases DESC;
```

### Worked Example

**Example**

A focal firm detects rising rejection rates for connectors produced across three tiers. The investigation applies a Pareto analysis of defect modes, a two-proportion test comparing two Tier 2 plating lines, an effectiveness-check sample size calculation, a fault tree probability for defect escape, and a recursive lineage query to set containment scope.

```python
import math
import sqlite3
import pandas as pd

# ---- 1. Pareto analysis of defect modes found at OEM incoming inspection
modes = {"Plating voids": 142, "Pin damage": 61, "Housing crack": 33,
         "Label error": 19, "Other": 15}
s = pd.Series(modes).sort_values(ascending=False)
pareto = pd.DataFrame({"count": s,
                       "share_%": (100 * s / s.sum()).round(1),
                       "cum_%": (100 * s.cumsum() / s.sum()).round(1)})
print(pareto)

# ---- 2. Two-proportion z-test: defect rate by Tier-2 plating line
d_a, n_a = 36, 12000
d_b, n_b = 9, 12000
p_a, p_b = d_a / n_a, d_b / n_b
p_pool = (d_a + d_b) / (n_a + n_b)
se = math.sqrt(p_pool * (1 - p_pool) * (1 / n_a + 1 / n_b))
z = (p_a - p_b) / se
p_value = math.erfc(abs(z) / math.sqrt(2))          # two-sided
print(f"Line A rate = {p_a*1e6:.0f} PPM, Line B rate = {p_b*1e6:.0f} PPM")
print(f"z = {z:.2f}, two-sided p = {p_value:.2e}")

# ---- 3. Effectiveness check: zero-defect sample size for an upper bound
target_ppm = 1000
p_t = target_ppm / 1e6
n_exact = math.ceil(math.log(0.05) / math.log(1 - p_t))
print(f"Rule of three n = {math.ceil(3 / p_t)}, exact n (95% conf.) = {n_exact}")

# ---- 4. Fault tree (independent basic events)
p_void, p_handling = 0.02, 0.01        # defect creation
miss_incoming, miss_final = 0.15, 0.10 # detection failures
p_or = 1 - (1 - p_void) * (1 - p_handling)
p_escape = p_or * miss_incoming * miss_final
print(f"P(defect created) = {p_or:.4f}")
print(f"P(defect escapes) = {p_escape:.6f} ({p_escape*1e6:.0f} PPM)")

# ---- 5. Lot genealogy trace with recursive CTE
con = sqlite3.connect(":memory:")
con.executescript("""
CREATE TABLE lot_genealogy (parent_lot TEXT, child_lot TEXT);
INSERT INTO lot_genealogy VALUES
 ('CHEM-T3-0912','PLATE-T2-4471'),
 ('CHEM-T3-0912','PLATE-T2-4472'),
 ('CHEM-T3-0913','PLATE-T2-4480'),
 ('PLATE-T2-4471','MOD-T1-8830'),
 ('PLATE-T2-4472','MOD-T1-8831'),
 ('PLATE-T2-4480','MOD-T1-8840'),
 ('MOD-T1-8830','OEM-ASSY-2201'),
 ('MOD-T1-8830','OEM-ASSY-2202'),
 ('MOD-T1-8831','OEM-ASSY-2203'),
 ('MOD-T1-8840','OEM-ASSY-2210');
""")
down = """
WITH RECURSIVE impact(lot, depth) AS (
    SELECT child_lot, 1 FROM lot_genealogy WHERE parent_lot = :suspect
    UNION ALL
    SELECT g.child_lot, i.depth + 1
    FROM lot_genealogy g JOIN impact i ON g.parent_lot = i.lot
)
SELECT lot, depth FROM impact ORDER BY depth, lot;
"""
print("Downstream impact of CHEM-T3-0912:")
for row in con.execute(down, {"suspect": "CHEM-T3-0912"}):
    print("  ", row)

up = """
WITH RECURSIVE origin(lot, depth) AS (
    SELECT parent_lot, 1 FROM lot_genealogy WHERE child_lot = :failed
    UNION ALL
    SELECT g.parent_lot, o.depth + 1
    FROM lot_genealogy g JOIN origin o ON g.child_lot = o.lot
)
SELECT lot, depth FROM origin ORDER BY depth;
"""
print("Upstream trace of OEM-ASSY-2203:")
for row in con.execute(up, {"failed": "OEM-ASSY-2203"}):
    print("  ", row)
```

**Output**

```text
               count  share_%  cum_%
Plating voids    142     52.6   52.6
Pin damage        61     22.6   75.2
Housing crack     33     12.2   87.4
Label error       19      7.0   94.4
Other             15      5.6  100.0
Line A rate = 3000 PPM, Line B rate = 750 PPM
z = 4.03, two-sided p = 5.61e-05
Rule of three n = 3000, exact n (95% conf.) = 2995
P(defect created) = 0.0298
P(defect escapes) = 0.000447 (447 PPM)
Downstream impact of CHEM-T3-0912:
   ('PLATE-T2-4471', 1)
   ('PLATE-T2-4472', 1)
   ('MOD-T1-8830', 2)
   ('MOD-T1-8831', 2)
   ('OEM-ASSY-2201', 3)
   ('OEM-ASSY-2202', 3)
   ('OEM-ASSY-2203', 3)
Upstream trace of OEM-ASSY-2203:
   ('MOD-T1-8831', 1)
   ('PLATE-T2-4472', 2)
   ('CHEM-T3-0912', 3)
```

**Interpretation**

- **Prioritization:** plating voids account for 52.6% of defects and the top two modes for 75.2%, so the investigation focuses on plating voids first.
- **Localization:** Line A runs at 3000 PPM versus 750 PPM for Line B, and the difference is statistically significant (z of 4.03). The distinguishing factor in the Is / Is Not table (a new additive lot used only on Line A) becomes the lead hypothesis, to be confirmed by chemical analysis and a controlled bath experiment.
- **Containment scope:** the lineage query shows the Tier 3 chemical lot CHEM-T3-0912 touches two Tier 2 lots, two Tier 1 module lots, and three OEM assemblies. The unaffected lineage (lot 0913) does not need to be quarantined, which narrows containment compared with blanket holds.
- **Escape analysis:** with the assumed independent probabilities, about 447 PPM of created defects would still escape both inspection gates. A reduction requires strengthening detection (for example, a bath assay and an automated optical check at Tier 2) in addition to fixing the origin.
- **Effectiveness check:** roughly 2995 to 3000 consecutive defect-free units would support a claim that the defect rate is below 1000 PPM at 95% confidence, assuming independent, representative samples.
- **Caveats:** all numbers are illustrative. Real defect events are often correlated (shared lots, shared tooling), so independence-based escape estimates may understate risk.

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Stopping at "human error" | Recurrence | Ask why the system permitted the error; seek error-proofing |
| Confusing correction with corrective action | Problem returns | Separate and record containment, correction, and corrective action |
| Investigating occurrence only | Detection gaps persist | Require an explicit escape root cause |
| Single-path 5 Whys | Missed contributing causes | Use cause trees and verify each branch with data |
| Weak actions dominate (training, reminders) | Low effectiveness | Apply a strength hierarchy and require justification for weak-only plans |
| No effectiveness verification | Unverified closures | Define metric, window, and sample size at action approval |
| Slow or contested access to deep-tier data | Delayed root cause | Flow-down clauses, pre-agreed data formats, joint investigation teams |
| Closure metrics gamed | Fast but shallow closure | Track repeat-defect rate and verification pass rate alongside on-time closure |
| Isolated fixes | Same weakness elsewhere | Mandate horizontal deployment checks |
| Blame-oriented culture | Hidden problems, delayed reporting | Emphasize systems analysis and just-culture principles |

### Emerging Directions

- **Text analytics on complaints and field returns:** natural language processing can cluster unstructured complaint narratives and suggest candidate failure modes. Outputs require engineering validation and can misclassify novel issues [Inference].
- **Causal inference and anomaly detection:** statistical and machine-learning methods can flag shifts and candidate drivers in process and supply data. Correlation-based findings still need physical or process confirmation [Inference].
- **Knowledge graphs and digital threads:** linking genealogy, FMEA, change history, and CAPA records can speed hypothesis generation and horizontal deployment [Inference].
- **Multi-tier data sharing platforms:** shared case portals and standardized data exchanges can shorten time to root cause across tiers, subject to data-protection and competition-law constraints.
- **Predictive quality and early-warning indicators:** leading indicators (process drift, supplier change notifications, upstream lead-time variance) may reduce reliance on downstream detection [Speculation].

**Conclusion**

Root cause analysis and corrective action turn failures into durable improvements, provided investigations are evidence-based and separate containment, correction, and corrective action. In tiered supply chains the work is shaped by distance and visibility: defects originate several tiers away, detection gates are imperfect, and affected product spreads quickly unless lineage data bounds the containment. Effective programs combine structured problem definition, a mix of analytical techniques with statistical confirmation, analysis of both occurrence and escape causes, strong rather than weak corrective actions, verified effectiveness, and horizontal deployment. Governance elements such as flow-down requirements, quality agreements, clear accountability, and balanced metrics (repeat-defect rate alongside closure speed) keep the system honest and learning.

**Related Topics**

- Supplier quality management, scorecarding, and supplier development programs
- Traceability, lot and serial genealogy, and recall management
- Failure Mode and Effects Analysis (FMEA) and control plan design
- Statistical process control, capability analysis, and measurement systems analysis
- Poka-yoke and error-proofing design
- Supply chain risk management and resilience planning
- Bullwhip effect measurement and mitigation
- Quality agreements, flow-down clauses, and supplier audits
- Cost of poor quality and quality economics
- Lessons-learned knowledge management and horizontal deployment