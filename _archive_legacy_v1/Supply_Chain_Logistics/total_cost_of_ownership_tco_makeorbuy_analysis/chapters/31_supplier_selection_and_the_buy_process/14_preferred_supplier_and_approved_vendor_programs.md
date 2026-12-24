## Preferred Supplier and Approved Vendor Programs

### Definition and Purpose

A **Preferred Supplier Program (PSP)** and an **Approved Vendor Program (AVP)** are formal procurement governance structures that qualify, rank, and manage the pool of vendors an organization is permitted to purchase from. They exist to reduce Total Cost of Ownership (TCO) by concentrating spend, standardizing quality, and minimizing the transactional and risk overhead of ad-hoc sourcing.

- **Approved Vendor List (AVL) / Approved Vendor Program**: The baseline gate. A vendor must pass qualification criteria (financial, quality, compliance, capability) before any purchase order can be issued. This is a binary pass/fail control layer.
- **Preferred Supplier Program**: A tiered layer built on top of the AVL. Vendors already approved are further ranked (e.g., Preferred, Approved, Conditional, Probationary) based on performance scorecards, strategic value, and cost competitiveness. Preferred status typically confers benefits such as first-look on new business, longer contract terms, or reduced audit frequency.

### Key Points

- **Risk mitigation**: Restricting purchases to a vetted list reduces exposure to counterfeit parts, supply disruption, regulatory non-compliance, and financial insolvency of a supplier.
- **TCO reduction levers**: Volume consolidation (better pricing tiers), reduced qualification/onboarding costs (amortized across more POs), lower transaction costs (fewer new-vendor setups in ERP/procurement systems), and improved quality (fewer defects, warranty claims, and rework).
- **Governance layering**: AVP is a gatekeeping control; PSP is a performance-differentiation and incentive mechanism layered on approved vendors.
- **Cross-functional ownership**: Typically jointly governed by Procurement, Quality, Engineering, and Finance — no single function unilaterally approves or promotes a supplier.
- **Dynamic, not static**: Both programs require periodic re-qualification; approval or preferred status is time-bound and revocable.

### Approved Vendor Program: Qualification Criteria

Vendors are typically evaluated against a weighted scorecard before entering the AVL. Common categories include:

1. **Financial stability** — credit rating, Days Sales Outstanding (DSO), debt-to-equity ratio, years in operation.
2. **Quality systems** — ISO 9001 / IATF 16949 / AS9100 certification (industry-dependent), historical defect rate (PPM — parts per million).
3. **Capacity and capability** — production capacity, technology fit, geographic footprint, lead time reliability.
4. **Compliance and regulatory** — conflict minerals (Dodd-Frank Section 1502), REACH/RoHS, export control (ITAR/EAR), labor and environmental compliance (SA8000, audits).
5. **Cybersecurity posture** — increasingly formalized (e.g., NIST 800-171, CMMC for U.S. defense-adjacent supply chains) [Inference: exact weighting varies significantly by industry and is not a universal standard].
6. **Business continuity** — disaster recovery plans, single-source risk exposure, insurance coverage.

A vendor scoring above a defined threshold (e.g., 80/100 composite) is admitted to the AVL; failing categories can trigger conditional approval with a corrective action plan (CAPA) and a re-audit deadline.

### Preferred Supplier Tiering Model

Once on the AVL, vendors are commonly segmented using a scorecard-driven tier structure:

| Tier | Criteria | Typical Privileges |
| --- | --- | --- |
| Preferred | Top-quartile scorecard, strategic alignment, cost leadership | First-look on new RFQs, multi-year contracts, reduced audit cadence, joint cost-reduction programs |
| Approved | Meets minimum qualification, satisfactory performance | Standard PO eligibility, standard audit cadence |
| Conditional | Recent quality or delivery issue, under CAPA | Restricted to existing programs, no new business awards |
| Probationary / Disqualified | Failed critical criteria (e.g., safety, compliance, ethics) | Purchasing frozen; formal exit or remediation plan required |

The scorecard driving tier placement typically weights:

- **Quality** (defect rate, PPM, corrective action responsiveness)
- **Delivery** (on-time-in-full, OTIF %)
- **Cost** (price competitiveness, cost-reduction contribution, payment term flexibility)
- **Responsiveness** (engineering support, NPI — New Product Introduction — collaboration)

$$\text{Scorecard Composite} = w_1 Q + w_2 D + w_3 C + w_4 R$$

where $Q, D, C, R$ are normalized (0–1) sub-scores for Quality, Delivery, Cost, and Responsiveness, and $w_1 + w_2 + w_3 + w_4 = 1$.

### Process Flow (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 460">
\<style\>
.box { fill: #eef3fb; stroke: #34618f; stroke-width: 1.5; }
.decision { fill: #fdf3e0; stroke: #b5792a; stroke-width: 1.5; }
.term { fill: #fbe9e9; stroke: #a13d3d; stroke-width: 1.5; }
.label { font-family: sans-serif; font-size: 13px; fill: #222; }
.edge { stroke: #333; stroke-width: 1.3; fill: none; marker-end: url(#arrow); }
\</style\>
<rect x="40" y="20" width="180" height="50" rx="6" class="box" />
<text x="130" y="50" text-anchor="middle" class="label">Vendor Sourced /</text>
<text x="130" y="65" text-anchor="middle" class="label">Nominated</text>
<rect x="280" y="20" width="200" height="50" rx="6" class="box" />
<text x="380" y="50" text-anchor="middle" class="label">Qualification Audit</text>
<text x="380" y="65" text-anchor="middle" class="label">(Quality, Financial, Compliance)</text>
<polygon points="380,100 460,140 380,180 300,140" class="decision" />
<text x="380" y="135" text-anchor="middle" class="label">Meets AVL</text>
<text x="380" y="150" text-anchor="middle" class="label">Threshold?</text>
<rect x="600" y="115" width="200" height="50" rx="6" class="term" />
<text x="700" y="145" text-anchor="middle" class="label">Rejected / CAPA Required</text>
<rect x="280" y="220" width="200" height="50" rx="6" class="box" />
<text x="380" y="250" text-anchor="middle" class="label">Added to Approved</text>
<text x="380" y="265" text-anchor="middle" class="label">Vendor List (AVL)</text>
<rect x="280" y="310" width="200" height="50" rx="6" class="box" />
<text x="380" y="335" text-anchor="middle" class="label">Ongoing Scorecard</text>
<text x="380" y="350" text-anchor="middle" class="label">Monitoring (Q, D, C, R)</text>
<polygon points="380,390 460,425 380,460 300,425" class="decision" />
<text x="380" y="420" text-anchor="middle" class="label">Top-Tier</text>
<text x="380" y="433" text-anchor="middle" class="label">Score?</text>
<rect x="600" y="400" width="200" height="50" rx="6" class="box" />
<text x="700" y="422" text-anchor="middle" class="label">Preferred Supplier</text>
<text x="700" y="437" text-anchor="middle" class="label">Status Granted</text>
<path class="edge" d="M220,45 L280,45" />
<path class="edge" d="M380,70 L380,100" />
<path class="edge" d="M460,140 L600,140" />
<path class="edge" d="M380,180 L380,220" />
<path class="edge" d="M380,270 L380,310" />
<path class="edge" d="M380,360 L380,390" />
<path class="edge" d="M460,425 L600,425" />
</svg>

### Governance Lifecycle (Mermaid)

```mermaid
stateDiagram-v2
    [*] --> Nominated
    Nominated --> UnderQualification
    UnderQualification --> Approved: passes AVL audit
    UnderQualification --> Rejected: fails audit
    Approved --> Preferred: top-tier scorecard
    Approved --> Conditional: performance dip / CAPA
    Preferred --> Approved: scorecard degradation
    Conditional --> Approved: CAPA closed successfully
    Conditional --> Probationary: CAPA fails
    Probationary --> Disqualified: no remediation
    Probationary --> Conditional: partial remediation
    Rejected --> [*]
    Disqualified --> [*]
```

### Example

A contract electronics manufacturer maintains an AVL of 40 qualified PCB assembly vendors. Quarterly scorecards rank all 40 on Quality (PPM defect rate), Delivery (OTIF %), and Cost competitiveness. The top 5 vendors (top 12.5%) are granted Preferred status, receiving first-look on all new product introductions (NPI) and 3-year framework agreements instead of the standard 1-year renewable PO terms. A vendor with a PPM defect rate spike from 150 to 900 in one quarter is automatically demoted from Preferred to Conditional, triggering a mandatory root-cause CAPA within 30 days.

### Impact on TCO and Make-or-Buy Decisions

- **Lower unit price volatility**: Preferred vendors often lock multi-year pricing, reducing the price-variance component of TCO calculations.
- **Reduced transaction cost**: Fewer new-vendor qualifications mean lower per-order administrative burden — a direct TCO input often modeled as a fixed cost per new supplier onboarding.
- **Quality cost avoidance**: Lower PPM defect rates reduce the Cost of Poor Quality (COPQ), a major hidden TCO component in make-or-buy comparisons.
- **Make-or-buy leverage**: A mature Preferred Supplier pool with proven capability can shift a marginal make-or-buy decision toward "buy" by demonstrating lower risk-adjusted total cost than in-house production, since qualification and performance history substitute for internal capability-building costs.
- **Supply risk discount**: Some TCO models apply a risk premium multiplier to non-approved or single-tier vendors to reflect disruption probability; Preferred vendors typically carry the lowest or no such premium [Unverified: the specific risk-premium methodology is organization-specific and not standardized across industries].

### Common Pitfalls

- **Complacency risk**: Preferred status can become "sticky" — organizations fail to re-benchmark preferred vendors against the broader market, eroding the cost-competitiveness assumption underlying TCO models.
- **Concentration risk**: Over-consolidating spend into a small preferred pool increases single-source dependency, which can paradoxically raise TCO through disruption exposure.
- **Scorecard gaming**: Vendors may optimize narrowly for measured KPIs (e.g., OTIF) at the expense of unmeasured dimensions (e.g., engineering responsiveness), distorting the tiering signal.
- **Audit fatigue vs. audit erosion**: Reducing audit frequency for Preferred vendors saves administrative TCO but can delay detection of emerging quality or compliance issues.

### Next Topics

- Supplier Scorecards and Weighted Performance Metrics
- Total Cost of Poor Quality (COPQ) in Supplier Evaluation
- Single-Source vs. Multi-Source Risk Modeling
- Supplier Qualification Audits (ISO 9001 / IATF 16949 Frameworks)
- Contract Structuring: Framework Agreements vs. Spot Purchase Orders
- Supplier Risk Scoring and Financial Health Monitoring