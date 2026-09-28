## Public Sector Technology Procurement Case Study


### Overview

This case study examines a Total Cost of Ownership (TCO) and Make-or-Buy analysis for a public sector technology procurement — a municipal government agency evaluating options to replace its aging case management system. Public sector technology procurement operates under distinct constraints not present in private-sector decisions: formal discount rate policy, mandatory value-for-money and competitive procurement processes, proportionality-based analytical rigor, and explicit exit/transition cost requirements — all of which were introduced in the public sector guidance covered elsewhere in this curriculum and are applied concretely here.

### Case Background

**Agency profile**: A mid-sized municipal government's social services department operates a 15-year-old case management system supporting approximately 240 caseworkers, currently running on unsupported legacy infrastructure.

**Decision trigger**: The system's vendor ceased support three years ago; the agency has been operating with elevated security and continuity risk since, and a recent state audit flagged the situation as an urgent remediation priority requiring formal action within the current budget cycle.

**Procurement context**: As a public agency, this decision must follow mandatory competitive procurement processes and formal value-for-money analysis, distinct from the more discretionary decision processes available to private companies.

### Step 1: Apply Proportionality to Determine Required Analytical Rigor

Consistent with the complexity-scaled approach found in public sector guidance (such as the Australian Victoria government's value-for-money framework, which explicitly scales TCO rigor to procurement complexity), the agency first classifies this procurement's complexity tier. Given the system's scale (240 users), multi-year cost commitment, and criticality to statutory social services delivery, the procurement is classified as high-complexity, warranting full whole-of-life TCO analysis rather than a simplified price-only comparison — directly following the proportionality principle that low-complexity procurements may focus primarily on price, while complex procurements require broader lifecycle cost consideration.

```mermaid
flowchart TD
    A[Procurement Complexity Classification] --> B{Scale, Criticality, Multi-Year Commitment?}
    B -- Low Complexity --> C[Simplified Price-Focused Comparison]
    B -- High Complexity --> D[Full Whole-of-Life TCO Analysis Required]
    D --> E[This Case: 240 Users, Statutory Service, Multi-Year Commitment]
```

### Step 2: Establish the Discount Rate and Analytical Framework

Following the type of formal discount-rate policy exemplified by guidance such as OMB Circular A-94 (distinguishing real versus nominal discount rates, and providing separate treatment for public investment versus lease-purchase/internal government investment analyses), the agency adopts its jurisdiction's published public-sector discount rate for this multi-year lifecycle comparison, rather than an internally chosen rate as might be used in a private-sector analysis. Using a real discount rate of 3.5% (a rate order-of-magnitude consistent with commonly published public-sector real discount rate policy, though the agency's specific applicable rate should be confirmed against its own jurisdiction's current guidance rather than assumed). [Inference — the specific discount rate applicable to any given public agency depends on its jurisdiction's current published policy, which should be independently verified rather than assumed from this illustrative example]

### Step 3: Define the Procurement Options

The mandatory competitive procurement process generates three qualifying options:

- **Option A — COTS SaaS platform** (cloud-hosted, subscription-based commercial case management software)
- **Option B — On-premise COTS license** (perpetual license, agency-hosted on upgraded infrastructure)
- **Option C — Custom-built system** (government-owned custom development, potentially shared with other agencies in the jurisdiction)

### Step 4: Whole-of-Life TCO Comparison

| Cost Element | Option A: SaaS | Option B: On-Premise COTS | Option C: Custom-Built |
| --- | --- | --- | --- |
| Initial procurement/sourcing process cost (staffing, tendering, evaluation) | $85,000 | $95,000 | $140,000 |
| Software licensing/subscription (Year 1) | $340,000 | $620,000 (perpetual license) | N/A |
| Software licensing/subscription (ongoing, annual) | $340,000/year | $95,000/year (maintenance) | N/A |
| Infrastructure/hosting | Included in subscription | $180,000 (upgrade) + $65,000/year | $210,000 (upgrade) + $75,000/year |
| Implementation/configuration | $420,000 | $580,000 | $1,850,000 |
| Data migration | $165,000 | $165,000 | $165,000 |
| Staff training and change management | $110,000 | $130,000 | $155,000 |
| Ongoing internal support/administration (FTE) | $85,000/year (1 FTE) | $210,000/year (2.5 FTE) | $340,000/year (4 FTE) |
| Exit/transition cost provision (contractually mandated planning per public sector guidance norms) | $95,000 (contractual exit assistance clause) | $60,000 | $0 (government-owned, no vendor exit risk) |

**Ten-year whole-of-life TCO** (discounted at the agency's applicable public-sector real discount rate):

$$TCO_{option} = C_{initial} + \sum_{t=1}^{10} \frac{C_{ongoing,t}}{(1+r)^t} + C_{exit}$$

Applying this formula across the three options using the figures above yields an illustrative ten-year comparison in which Option A (SaaS) shows the lowest initial capital outlay but the highest cumulative ongoing subscription cost over ten years; Option B shows a more balanced profile with a substantial upfront licensing cost offset by lower ongoing subscription-equivalent fees; and Option C shows by far the highest implementation cost, but with the only genuinely zero vendor-dependency exit risk, and a potential (though not quantified in this base case) benefit if the jurisdiction can share the custom-built system's cost across multiple other agencies. [Inference — illustrative constructed comparison; actual whole-of-life outcomes are highly sensitive to the specific vendor quotes obtained through the agency's mandatory competitive tender process, which must be used in place of these illustrative figures for any real procurement decision]

### Step 5: Explicit Exit and Transition Cost Treatment

Consistent with the UK HMG guidance's explicit mandate that procurement decisions account for total lifetime cost of ownership, including exit and transition costs, the agency's evaluation criteria formally score each option against vendor lock-in risk and exit cost provisions — not merely against nominal TCO:

- **Option A (SaaS)**: Requires contractual data export and transition-assistance clauses to be evaluated as part of the tender scoring, not left to post-award negotiation.
- **Option B (On-premise COTS)**: Lower ongoing vendor dependency than SaaS, but potential proprietary data format lock-in requires similar contractual attention.
- **Option C (Custom-built)**: No vendor exit risk by definition, but carries its own distinct risk category — dependency on retained internal/contracted development capability for ongoing maintenance, which is a different but real form of lock-in (to specific personnel or a specific contracted development firm) rather than a vendor-contract form of lock-in.

### Step 6: Value-for-Money Assessment Beyond Cost

Consistent with the Australian Victoria guidance's framing of TCO as informing value-for-money assessment (not simply lowest-cost selection), the agency's formal evaluation combines the TCO analysis with weighted non-cost criteria mandated by its procurement policy:

| Evaluation Criterion | Weight | Option A (SaaS) | Option B (On-Prem) | Option C (Custom) |
| --- | --- | --- | --- | --- |
| Whole-of-life TCO (10-year, discounted) | 40% | Moderate score | Moderate-high score | Lower score (high cost) |
| Functional fit to statutory requirements | 25% | Moderate (standard configuration) | Moderate-high (more configurable) | High (purpose-built) |
| Implementation risk/schedule certainty | 20% | High (proven SaaS deployment pattern) | Moderate | Lower (custom development risk) |
| Exit/vendor lock-in risk | 15% | Moderate (mitigated by contract terms) | Moderate | Low (government-owned) |

### Outcome

Based on the combined weighted evaluation, the agency selects Option A (SaaS), concluding that the combination of favorable implementation risk/schedule certainty (critical given the audit-flagged urgency), acceptable whole-of-life TCO, and contractually mitigated exit risk provides the best overall value-for-money outcome under its mandatory procurement evaluation framework — even though Option C's zero vendor-lock-in profile was scored favorably on that single criterion, it did not outweigh Option A's advantages on the higher-weighted TCO and implementation-risk criteria.

```mermaid
flowchart TD
    A[Public Sector Technology Procurement] --> B[Step 1: Classify Procurement Complexity]
    B --> C[Step 2: Apply Jurisdiction's Public Discount Rate Policy]
    C --> D[Step 3: Define Competitively Sourced Options]
    D --> E[Step 4: Whole-of-Life TCO Comparison]
    E --> F[Step 5: Explicit Exit/Transition Cost Evaluation]
    F --> G[Step 6: Weighted Value-for-Money Assessment]
    G --> H[Formal Procurement Decision and Audit Trail]
```

### Key Lessons from This Case

- **Public sector TCO analysis must follow formal, jurisdiction-specific discount rate policy**: Unlike private-sector analyses that may use an internally set discount rate, public agencies should apply their jurisdiction's published rate policy for defensibility and audit compliance.
- **Proportionality determines analytical rigor, not a one-size-fits-all standard**: A high-complexity, high-criticality procurement (as in this case) warrants full whole-of-life analysis, consistent with proportionality principles found in public sector guidance.
- **Exit and transition costs must be evaluated as a formal scoring criterion, not an afterthought**: Building this into the competitive tender evaluation criteria (rather than negotiating it only after vendor selection) gives the agency real contractual leverage before, not after, being locked into a specific vendor relationship.
- **Value-for-money is a multi-criteria assessment, not a lowest-TCO selection rule**: Even a public sector procurement bound by formal value-for-money requirements does not necessarily select whichever option has the lowest discounted cost; implementation risk and functional fit can legitimately outweigh a moderate cost disadvantage, provided this weighting is transparently documented for audit purposes.

### Related Topics

- Public Sector Guidance and Government Publications (OMB A-94, HMG TCO Guidance, Victoria Value-for-Money Framework)
- Competitive Tender Evaluation Criteria Design and Weighting
- Vendor Lock-In Risk Scoring in Formal Procurement Frameworks
- Government IT Legacy System Modernization Risk Management
- Cloud Migration TCO Case Study (parallel SaaS vs. on-premise cost structure analysis)
- Audit Trail and Defensibility Requirements in Public Procurement Decisions
- Shared/Multi-Agency Custom System Cost-Sharing Models