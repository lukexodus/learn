## Weighted Scoring Models for Vendor Evaluation

### Overview

A weighted scoring model (WSM) is a decision-support technique that converts qualitative and quantitative vendor comparisons into a single, defensible numeric score. In ERP selection, it is the primary mechanism for translating stakeholder requirements into a structured evaluation matrix that can be audited, defended to executive sponsors, and used to justify procurement decisions to auditors or oversight bodies (particularly relevant for government or public-sector ERP procurement).

The model works by decomposing the selection decision into weighted criteria, scoring each vendor against those criteria, and aggregating the results into a composite score per vendor.

### Core Mathematical Foundation

The composite score for a vendor $v$ is calculated as:

$$S_v = \sum_{i=1}^{n} w_i \cdot r_{i,v}$$

Where:

- $w_i$ is the normalized weight of criterion $i$, such that $\sum_{i=1}^{n} w_i = 1$
- $r_{i,v}$ is the raw or normalized rating of vendor $v$ on criterion $i$
- $n$ is the total number of criteria

If weights are expressed as percentages (e.g., summing to 100 rather than 1), the same formula applies without normalization, and the result is divided by 100 to yield a comparable scale.

### Step-by-Step Construction Process

#### Step 1: Define Evaluation Criteria

Criteria are typically grouped into categories relevant to ERP procurement:

- **Functional fit** — module coverage (finance, HR, inventory, procurement)
- **Technical architecture** — deployment model, integration capability, scalability
- **Vendor viability** — financial stability, market presence, local support
- **Total cost of ownership** — licensing, implementation, maintenance
- **Implementation risk** — methodology, timeline realism, past project history
- **Compliance and security** — data residency, regulatory alignment, audit trail support

For public-sector procurement, criteria are often derived directly from a published Terms of Reference (TOR) or Request for Proposal (RFP), which may itself specify minimum weight allocations under procurement law.

#### Step 2: Assign Weights

Weights reflect the relative importance of each criterion to organizational objectives. Common approaches:

- **Direct allocation** — stakeholders assign percentages that sum to 100
- **Pairwise comparison (AHP-lite)** — criteria are compared two at a time to derive relative priority, reducing anchoring bias
- **Delphi/consensus workshops** — multiple stakeholders independently weight criteria, then reconcile differences through facilitated discussion

[Inference] Pairwise comparison methods tend to produce more internally consistent weights than direct allocation when more than 6–7 criteria are involved, since direct allocation across many items is cognitively difficult to calibrate accurately.

#### Step 3: Define Rating Scales

A consistent ordinal scale (commonly 1–5 or 0–10) is defined with explicit anchor descriptions to reduce subjective drift between evaluators:

| Score | Descriptor | Example (Functional Fit) |
| --- | --- | --- |
| 5 | Fully meets, out-of-the-box | Native multi-branch inventory costing |
| 4 | Meets with minor configuration | Requires custom report only |
| 3 | Meets with moderate customization | Requires workflow scripting |
| 2 | Meets with major customization | Requires new module development |
| 1 | Does not meet | No feasible path within budget/timeline |
| 0 | Not addressed | Vendor did not respond to requirement |

Anchored scales are essential — unanchored 1–5 scales are a well-documented source of inter-rater inconsistency in procurement evaluations.

#### Step 4: Score Each Vendor

Each evaluator (or evaluation committee) scores every vendor against every criterion, usually based on:

- RFP/proposal responses
- Product demonstrations against a standardized script
- Reference site visits or calls
- Proof-of-concept (POC) results

#### Step 5: Aggregate and Normalize

Raw scores across evaluators are averaged per criterion per vendor before weighting, to reduce the influence of any single evaluator's bias:

$$r_{i,v} = \frac{1}{m}\sum_{j=1}^{m} r_{i,v,j}$$

where $m$ is the number of evaluators and $r_{i,v,j}$ is evaluator $j$'s raw score for vendor $v$ on criterion $i$.

#### Step 6: Compute Composite Scores and Rank

Apply the weighted sum formula per vendor, then rank. Vendors are typically shortlisted or selected based on the highest composite score, subject to a minimum threshold on any "must-have" criteria (see gating below).

### Worked Example

Assume three ERP vendors (A, B, C) evaluated against five weighted criteria:

| Criterion | Weight | Vendor A | Vendor B | Vendor C |
| --- | --- | --- | --- | --- |
| Functional Fit | 0.30 | 4 | 5 | 3 |
| Total Cost of Ownership | 0.25 | 3 | 2 | 5 |
| Technical Architecture | 0.20 | 5 | 4 | 3 |
| Vendor Viability | 0.15 | 4 | 3 | 4 |
| Implementation Risk | 0.10 | 3 | 4 | 2 |

Composite score calculation for Vendor A:

$$S_A = (0.30)(4) + (0.25)(3) + (0.20)(5) + (0.15)(4) + (0.10)(3)$$



$$S_A = 1.20 + 0.75 + 1.00 + 0.60 + 0.30 = 3.85$$

Vendor B:

$$S_B = (0.30)(5) + (0.25)(2) + (0.20)(4) + (0.15)(3) + (0.10)(4)$$



$$S_B = 1.50 + 0.50 + 0.80 + 0.45 + 0.40 = 3.65$$

Vendor C:

$$S_C = (0.30)(3) + (0.25)(5) + (0.20)(3) + (0.15)(4) + (0.10)(2)$$



$$S_C = 0.90 + 1.25 + 0.60 + 0.60 + 0.20 = 3.55$$

**Result:** Vendor A ranks highest (3.85), despite Vendor B scoring higher on the most heavily weighted criterion, because Vendor A's balanced performance across all criteria outweighs Vendor B's TCO weakness. This illustrates the core value of WSM: it prevents a single strong (or weak) attribute from dominating the decision.

### Gating Criteria and Disqualification Rules

Pure weighted scoring can mathematically reward a vendor who scores well overall but fails a non-negotiable requirement (e.g., no on-premises deployment option when data residency law requires it). To address this, WSMs used in ERP selection typically incorporate:

- **Mandatory (pass/fail) criteria** — evaluated separately from the weighted matrix; a "fail" disqualifies the vendor regardless of composite score
- **Minimum threshold per criterion** — a vendor scoring below a floor (e.g., 2/5) on any criterion is disqualified even if their total score is competitive
- **Minimum composite threshold** — vendors below an overall cutoff (e.g., 60%) are not considered viable, even if ranked highest among a weak pool

### Sensitivity Analysis

Because weights are inherently subjective, a defensible WSM includes sensitivity analysis to test how robust the ranking is to reasonable weight variation.

**Method**: Recompute composite scores while varying one or more weights by a plausible margin (e.g., ±5–10 percentage points, redistributing proportionally across remaining criteria) and observe whether the vendor ranking changes.

[Inference] If the top-ranked vendor changes under small, plausible weight perturbations, this signals that the decision is weight-sensitive and warrants further stakeholder discussion before finalizing — this is a widely recommended practice in procurement literature rather than a strict mathematical requirement.

Tornado diagrams are commonly used to visualize which criteria most influence the outcome:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 400">
<text x="350" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#222">Sensitivity of Vendor Ranking to Weight Changes (svg_diagram)</text>
<line x1="350" y1="50" x2="350" y2="370" stroke="#888" stroke-width="1" />
<text x="350" y="45" font-size="11" text-anchor="middle" fill="#555">0 (baseline rank unaffected)</text>

<text x="20" y="85" font-size="12" fill="#333">Functional Fit</text>

<rect x="230" y="70" width="120" height="24" fill="`#4C78A8`" />

<rect x="350" y="70" width="150" height="24" fill="`#4C78A8`" />

<text x="600" y="85" font-size="11" fill="#555">High impact</text>

<text x="20" y="135" font-size="12" fill="#333">Total Cost of Ownership</text>

<rect x="270" y="120" width="80" height="24" fill="`#72B7B2`" />

<rect x="350" y="120" width="100" height="24" fill="`#72B7B2`" />

<text x="600" y="135" font-size="11" fill="#555">Moderate</text>

<text x="20" y="185" font-size="12" fill="#333">Technical Architecture</text>

<rect x="300" y="170" width="50" height="24" fill="`#F58518`" />

<rect x="350" y="170" width="60" height="24" fill="`#F58518`" />

<text x="600" y="185" font-size="11" fill="#555">Low-Moderate</text>

<text x="20" y="235" font-size="12" fill="#333">Vendor Viability</text>

<rect x="330" y="220" width="20" height="24" fill="`#E45756`" />

<rect x="350" y="220" width="25" height="24" fill="`#E45756`" />

<text x="600" y="235" font-size="11" fill="#555">Low</text>

<text x="20" y="285" font-size="12" fill="#333">Implementation Risk</text>

<rect x="335" y="270" width="15" height="24" fill="`#B279A2`" />

<rect x="350" y="270" width="18" height="24" fill="`#B279A2`" />

<text x="600" y="285" font-size="11" fill="#555">Low</text>

<line x1="20" y1="330" x2="680" y2="330" stroke="#ccc" stroke-width="1" />
<text x="20" y="355" font-size="11" fill="#777">Bar width = degree of ranking sensitivity when criterion weight is perturbed ±10 points</text>
</svg>

### Governance and Auditability Considerations (Public Sector Context)

For LGU or government ERP procurement, the weighted scoring model itself becomes a governance artifact:

- **Pre-publication of weights**: Weights and criteria are typically finalized and documented *before* proposals are opened, to prevent post-hoc manipulation of results toward a preferred vendor
- **Evaluator independence**: Individual evaluator score sheets are retained as audit evidence, separate from the aggregated matrix
- **Conflict-of-interest declarations**: Evaluation committee members typically sign disclosures prior to scoring
- **Documented scoring rationale**: Especially for scores at the extremes (0–1 or 4–5), evaluators are often required to provide written justification, since these most affect vendor deltas and are most likely to be challenged in a protest

[Unverified] Specific procedural requirements (score sheet retention periods, protest window duration, committee composition rules) vary by jurisdiction and applicable procurement law, and should be confirmed against the governing regulation for the specific LGU or agency rather than assumed from general practice.

### Common Pitfalls

- **Criteria overlap/double-counting** — e.g., scoring both "cloud-native architecture" and "scalability" separately when they measure largely the same underlying vendor attribute, silently inflating that dimension's effective weight
- **Halo effect** — an evaluator impressed by one strong demo area unconsciously inflates unrelated scores for the same vendor
- **Weight gaming** — reverse-engineering weights after informally favoring a vendor, rather than setting weights independently of vendor identity
- **False precision** — using scales like 1–10 with no anchor definitions, producing scores that appear rigorous but are not reproducible between evaluators
- **Ignoring TCO time horizon** — scoring license cost alone rather than a normalized multi-year total cost of ownership (implementation, customization, support, upgrade cycles)

### Complementary and Alternative Methods

| Method | Use Case Relative to WSM |
| --- | --- |
| Analytic Hierarchy Process (AHP) | More rigorous pairwise weight derivation; higher facilitation overhead |
| TCO Modeling | Feeds a single (cost) criterion into the WSM rather than replacing it |
| Kepner-Tregoe Decision Analysis | Similar weighted structure, adds explicit "must-have vs. want" separation upfront |
| Proof-of-Concept (POC) Scoring | Provides evidence-based input to functional-fit criterion scores rather than an alternative to WSM |

### Related Topics

- Analytic Hierarchy Process (AHP) for Criteria Weighting
- Total Cost of Ownership (TCO) Modeling for ERP
- RFP/RFI Structuring for ERP Procurement
- Proof-of-Concept (POC) Design and Evaluation Scripts
- Vendor Reference Checking Methodologies
- Public Procurement Law Compliance in ERP Selection
- Business Case Development and ROI Justification