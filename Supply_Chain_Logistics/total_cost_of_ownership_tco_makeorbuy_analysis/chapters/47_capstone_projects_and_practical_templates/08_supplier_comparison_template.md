## Supplier Comparison Template

### Purpose

A supplier comparison template standardizes the evaluation of competing vendors when the "buy" side of a make-or-buy decision has multiple viable candidates rather than a single presumed vendor. It exists to prevent two common distortions: selecting a supplier on price alone while ignoring risk and capability differences, and comparing suppliers using inconsistent criteria that make the evaluation defensible only in appearance. The output of this template feeds directly into the Cost Breakdown Structure (specifically populating the "buy" column) and into the qualitative risk sections of the Make-or-Buy Decision Checklist.

**Key Points**

- Supplier comparison should occur before the buy-side TCO figure is finalized, since the "buy" option is not a single number until a specific supplier (or a representative composite) has been selected or shortlisted.
- Criteria must be weighted according to what matters for this specific decision, not applied as a generic template unchanged across every sourcing decision.
- Price is one input among several; a lowest-price supplier that fails on delivery reliability or financial stability can produce a higher effective TCO than a higher-priced, more reliable alternative.

### Core Evaluation Dimensions

| Dimension | What It Captures |
| --- | --- |
| Price and Commercial Terms | Unit price, payment terms, price escalation clauses, volume discounts |
| Quality and Reliability | Defect rates, historical performance, certifications (e.g., ISO 9001) |
| Delivery and Capacity | Lead times, on-time delivery history, scalability under demand surges |
| Financial Stability | Vendor's own financial health, bankruptcy/going-concern risk |
| Contractual Flexibility | Exit terms, termination-for-convenience clauses, renegotiation provisions |
| Technical/Service Capability | Domain expertise, technology stack fit, support responsiveness |
| Strategic Fit | Cultural fit, existing relationship history, geographic/logistics alignment |
| Compliance and Risk | Regulatory compliance, data security posture, labor practice standards |

### Weighted Scoring Template

| Criterion | Weight | Supplier A Score (1–5) | Supplier B Score (1–5) | Supplier C Score (1–5) | A Weighted | B Weighted | C Weighted |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Price/Commercial Terms | 0.25 | 4 | 5 | 3 | 1.00 | 1.25 | 0.75 |
| Quality/Reliability | 0.20 | 5 | 3 | 4 | 1.00 | 0.60 | 0.80 |
| Delivery/Capacity | 0.15 | 4 | 4 | 5 | 0.60 | 0.60 | 0.75 |
| Financial Stability | 0.15 | 5 | 2 | 4 | 0.75 | 0.30 | 0.60 |
| Contractual Flexibility | 0.10 | 3 | 4 | 3 | 0.30 | 0.40 | 0.30 |
| Technical/Service Capability | 0.10 | 4 | 4 | 5 | 0.40 | 0.40 | 0.50 |
| Compliance/Risk | 0.05 | 5 | 3 | 4 | 0.25 | 0.15 | 0.20 |
| **Total** | 1.00 |  |  |  | **4.30** | **3.70** | **3.90** |

Weights should be agreed and locked before scores are assigned, not adjusted afterward to favor a preferred outcome — a weighting change made after scores are known should always be flagged and justified in the assumption log or an equivalent audit note.

**Example**

In the illustrative table above, Supplier B offers the lowest price and scores highest on that single criterion, yet ranks lowest overall once financial stability (weighted at 0.15) is factored in, reflecting a documented history of delayed payments to its own subcontractors. Supplier A, despite a mid-range price score, wins on the weighted total due to superior quality and financial stability — a result that would be invisible in a price-only comparison.

### Due Diligence Checklist per Supplier

- [ ] Financial statements or credit rating obtained and reviewed (for material or long-term contracts)
- [ ] References checked with at least two comparable existing clients
- [ ] Site visit or facility audit conducted, where feasible and material
- [ ] Sample or pilot deliverable evaluated against quality standards
- [ ] Insurance and liability coverage verified
- [ ] Compliance certifications (industry-specific, data security, labor standards) confirmed as current
- [ ] Contract terms reviewed by legal counsel prior to final selection

### Total Cost Normalization Across Suppliers

Because suppliers frequently structure pricing differently (e.g., per-unit vs. subscription vs. tiered volume pricing), the template should normalize each supplier's quote into a consistent annualized or per-unit figure before it is compared or fed into the TCO model.

$$C_{norm} = \frac{C_{quoted} + C_{setup} + C_{hidden}}{n_{units \, or \, years}}$$

where $C_{hidden}$ represents identified but separately billed costs (e.g., support tiers, overage fees, integration costs) that must be surfaced during due diligence rather than left embedded in a headline quote.

### Comparison and Selection Workflow

```mermaid
flowchart TD
    A[Identify Candidate Suppliers] --> B[Issue RFP/RFQ with Standardized Requirements]
    B --> C[Collect Quotes and Supporting Documentation]
    C --> D[Normalize Pricing to Consistent Basis]
    D --> E[Score Suppliers Against Weighted Criteria]
    E --> F[Conduct Due Diligence on Top-Ranked Candidates]
    F --> G{Due Diligence Confirms Ranking?}
    G -->|Yes| H[Select Preferred Supplier]
    G -->|No, New Risk Identified| I[Re-Score with Updated Information]
    I --> G
    H --> J[Feed Selected Supplier Data into Cost Breakdown Structure]
    J --> K[Proceed to Contract Negotiation]
```

### Integration with the Broader Make-or-Buy Analysis

The selected (or shortlisted, for sensitivity purposes) supplier's normalized cost figure becomes the "Buy" column input at the relevant Cost Breakdown Structure line items, most directly the Vendor Service Fee and Contract Administration rows. Where two suppliers score closely, it is often appropriate to carry both into the sensitivity analysis as a scenario variable, rather than collapsing to a single point estimate prematurely — this avoids overstating precision in the buy-side TCO figure when supplier selection is itself still an open variable.

### Common Pitfalls

- **Anchoring on price alone** — allowing the price criterion's raw dollar figure to dominate the decision emotionally even when its formal weight is modest, particularly when scores are presented without the weighted totals prominently displayed.
- **Inconsistent scoring calibration** — different evaluators applying different internal standards for what constitutes a "4" versus a "5," which can be mitigated with defined scoring rubrics per criterion.
- **Ignoring switching costs in the comparison** — evaluating suppliers as if selection were the final and only transition, when a future re-competition or supplier switch will itself carry cost (relevant to contractual flexibility scoring).
- **Stale due diligence** — relying on financial or compliance data gathered early in a long selection process without refreshing it before final contract execution.

**Conclusion**

A supplier comparison template converts vendor selection from a negotiation-driven or relationship-driven choice into a structured, weighted, and auditable one. Its output is not merely "which supplier is cheapest" but "which supplier, across every dimension that carries real cost or risk over the contract term, represents the soundest buy-side input to the broader TCO comparison."

**Next Steps**

- Request for Proposal (RFP) Design for Sourcing Decisions
- Vendor Due Diligence and Financial Stability Assessment
- Cost Normalization Techniques for Heterogeneous Pricing Structures
- Service-Level Agreement Design for Outsourced Functions
- Cost Breakdown Structure Template
- Contract Exit Clause Analysis and Vendor Lock-In Risk