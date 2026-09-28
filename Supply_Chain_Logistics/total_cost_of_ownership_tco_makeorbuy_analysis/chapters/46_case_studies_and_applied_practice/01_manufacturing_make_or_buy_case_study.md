## Manufacturing Make or Buy Case Study


### Overview

This case study walks through a complete, applied Make-or-Buy analysis in a manufacturing context: a mid-sized industrial equipment manufacturer evaluating whether to produce a precision-machined component in-house or purchase it from an external supplier. The case integrates Total Cost of Ownership (TCO) methodology, relevant-cost analysis, capacity/opportunity cost considerations, and risk-adjusted decision-making into a single worked example, illustrating how the standards and frameworks covered elsewhere in this curriculum apply in practice.

### Case Background

**Company profile**: A manufacturer of industrial pumps produces approximately 12,000 units annually. Each pump requires a precision-machined impeller housing, currently produced in-house on aging CNC equipment nearing the end of its useful life.

**Decision trigger**: The existing CNC machines require major overhaul or replacement within 18 months. Management must decide whether to invest in new in-house machining capacity ("Make") or discontinue in-house production and source the component from a qualified external machine shop ("Buy").

**Annual volume**: 12,000 housings/year

**Current in-house unit cost (fully loaded, on aging equipment)**: $42.50/unit

**Qualified external supplier quote**: $38.75/unit (FOB supplier's dock, exclusive of freight)

### Step 1: Define the Relevant Cost Boundary

A common error in Make-or-Buy analysis is comparing the external quote against current fully-loaded in-house cost without correcting for costs that are irrelevant to the decision (sunk costs) or capacity-neutral (fixed costs that persist regardless of the decision). The team constructs a differential cost framework:

| Cost Element | Make (New Equipment) | Buy (External Supplier) | Notes |
| --- | --- | --- | --- |
| Direct material | $14.20/unit | Included in quote | Same material spec either way |
| Direct labor | $9.80/unit | N/A | Eliminated if bought |
| Variable overhead | $4.15/unit | N/A | Eliminated if bought |
| New equipment depreciation | $3.10/unit (amortized) | N/A | New capital investment required only if making |
| Maintenance (new equipment, estimated) | $1.35/unit | N/A | Lower than legacy equipment maintenance |
| Quality/rework allowance | $0.90/unit | $0.50/unit (per contract terms) | Supplier contractually holds tighter tolerance guarantee |
| Freight-in (if bought) | N/A | $1.20/unit | Supplier is regional but not co-located |
| Purchase price | N/A | $38.75/unit | Supplier's quoted FOB price |
| **Total Relevant Unit Cost** | **$33.50/unit** | **$40.45/unit** |  |

Existing legacy equipment's original purchase cost and prior depreciation are treated as sunk costs and excluded entirely from this comparison — they do not change based on today's decision. [This is a standard relevant-cost accounting principle, not an uncertain claim]

### Step 2: Incorporate Capacity and Opportunity Cost

The "Make" option requires a new capital investment. The company evaluates two dimensions:

- **Capital investment required**: $1.85M for new CNC equipment, with a 10-year expected useful life.
- **Freed capacity value (if Buy is chosen)**: The floor space and labor currently dedicated to housing production could be reallocated to a new product line forecast to generate an estimated $180,000/year in incremental contribution margin.

This opportunity cost is a critical input often omitted from naive cost comparisons: if freed capacity has genuine alternative productive use, its value must be credited to the "Buy" option.

$$TCO_{Make} = C_{acq} + \sum_{t=1}^{10} \frac{C_{op,t}}{(1+r)^t}$$

Using a 12,000 units/year volume, $33.50/unit relevant operating cost, $1.85M acquisition cost, and an 8% discount rate:

$$TCO_{Make} = \$1{,}850{,}000 + \sum_{t=1}^{10} \frac{12{,}000 \times \$33.50}{(1.08)^t} \approx \$1{,}850{,}000 + \$2{,}698{,}000 \approx \$4{,}548{,}000$$

For "Buy," the relevant unit cost of $40.45 is used, with the opportunity cost credit applied as a reduction to effective cost:

$$TCO_{Buy} = \sum_{t=1}^{10} \frac{(12{,}000 \times \$40.45) - \$180{,}000}{(1.08)^t} \approx \sum_{t=1}^{10} \frac{\$485{,}400 - \$180{,}000}{(1.08)^t} \approx \$2{,}049{,}000$$

Under this 10-year discounted comparison, the "Buy" option shows substantially lower TCO once the opportunity cost of freed capacity is credited. [Inference — illustrative figures constructed for this case study; actual comparative outcome is highly sensitive to the discount rate, freed-capacity assumption, and volume forecast used, and real-world analyses must validate each input independently]

### Step 3: Risk-Adjusted Overlay

The team recognizes the Buy option introduces supplier-dependency risk not present in the Make option. Applying a simplified risk-adjustment:

| Risk Factor | Probability (10-yr horizon) | Estimated Impact if Realized | Applies to |
| --- | --- | --- | --- |
| Supplier capacity/quality failure requiring re-sourcing | 15% | $220,000 (expediting, requalification, downtime) | Buy only |
| Single-source supplier price escalation beyond contract terms | 25% | $310,000 (NPV of margin erosion over remaining contract term) | Buy only |
| New equipment underperformance/technical risk | 10% | $150,000 (remediation, extended commissioning) | Make only |

$$Risk_{Buy} = (0.15 \times \$220{,}000) + (0.25 \times \$310{,}000) = \$33{,}000 + \$77{,}500 = \$110{,}500$$



$$Risk_{Make} = 0.10 \times \$150{,}000 = \$15{,}000$$

Adding these risk terms to the respective TCO figures:

- $TCO_{Buy, risk-adjusted} \approx \$2{,}049{,}000 + \$110{,}500 = \$2{,}159{,}500$
- $TCO_{Make, risk-adjusted} \approx \$4{,}548{,}000 + \$15{,}000 = \$4{,}563{,}000$

Even after risk adjustment, the Buy option retains a substantial cost advantage in this constructed example. The risk-adjustment step's primary value is not necessarily in reversing the decision, but in giving management a quantified, defensible view of the risk being accepted — supporting a deliberate mitigation plan (e.g., dual-sourcing provisions, contractual price-escalation caps) rather than an unexamined risk exposure. [Inference — probability and impact estimates in any real analysis should be developed through structured scenario workshops or historical data rather than assumed]

### Step 4: Qualitative and Strategic Factors

Financial TCO comparison is necessary but not sufficient. The team also assesses:

- **Strategic core competency**: Is precision machining a core differentiator for this company, or a commoditized input? In this case, management determines the pump's core value proposition lies in hydraulic design and assembly quality control, not the machining of this specific housing component — supporting a "Buy" lean from a strategic-fit perspective as well as a cost perspective.
- **Supplier relationship maturity**: The candidate supplier has a five-year track record with the company on other components, reducing (though not eliminating) the qualitative risk associated with the switch.
- **Workforce impact**: Discontinuing in-house production affects approximately six machine operators; the company's transition plan (redeployment to the new product line enabled by freed capacity) is evaluated as part of the overall decision, not treated as a pure cost externality.

```mermaid
flowchart TD
    A[Manufacturing Make-or-Buy Decision] --> B[Step 1: Establish Relevant Cost Boundary]
    B --> C[Step 2: Incorporate Capacity/Opportunity Cost]
    C --> D[Step 3: Apply Risk-Adjusted Overlay]
    D --> E[Step 4: Assess Qualitative/Strategic Fit]
    E --> F{Decision}
    F -- Buy Favored on Cost + Strategic Fit --> G[Transition to External Supplier with Risk Mitigation Contract Terms]
    F -- Make Favored --> H[Approve Capital Investment in New Equipment]
```

### Outcome and Decision

Based on the combined quantitative (risk-adjusted TCO favoring Buy by a wide margin) and qualitative (non-core competency, mature supplier relationship, viable workforce transition plan) analysis, management proceeds with the Buy decision, subject to negotiated risk-mitigation contract terms:

- A price-escalation cap tied to a published materials index, addressing the identified price-escalation risk.
- A secondary qualified backup supplier identified and pre-qualified (not yet activated) to address single-source concentration risk.
- A transition timeline of 9 months, allowing workforce redeployment planning to proceed in parallel with supplier onboarding.

### Key Lessons from This Case

- **Sunk cost exclusion is foundational**: The legacy equipment's historical cost was correctly excluded; only forward-looking, decision-relevant costs were compared.
- **Opportunity cost materially changed the outcome**: Without crediting the Buy option for freed capacity value, the comparison would have understated Buy's advantage significantly.
- **Risk adjustment added rigor, not reversal**: In this case, quantified risk did not flip the decision, but it directly informed the specific contract-term mitigations negotiated — arguably the most operationally valuable output of the analysis.
- **Financial analysis and strategic/qualitative review must both be present**: A purely financial recommendation without confirming strategic fit and workforce transition feasibility would have been an incomplete business case for executive approval.

### Related Topics

- Relevant Cost and Differential Cost Analysis Fundamentals
- Opportunity Cost Quantification in Capacity Reallocation Decisions
- Risk-Adjusted TCO Modeling and Scenario-Based Probability Estimation
- Supplier Contract Terms for Price-Escalation and Dual-Sourcing Risk Mitigation
- Capital Budgeting and Equipment Replacement Analysis
- Workforce Transition Planning in Outsourcing Decisions
- AACE Cost Estimate Classification Applied to Capital Equipment Decisions