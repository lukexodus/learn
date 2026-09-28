## Savings Erosion and Realization Risk


### Definition and Scope

Savings erosion and realization risk is the analytical discipline of anticipating, at the business-case stage, the ways in which a sourcing decision's projected benefits are likely to degrade over the life of the arrangement, and building explicit risk mitigation and contingency planning into the business case rather than treating projected savings as a fixed, static figure. This topic sits upstream of Savings Validation and Benefit Tracking: where tracking measures erosion *after* it occurs, realization risk analysis attempts to forecast *which* erosion mechanisms are most likely for a given arrangement and size their probable impact before the decision is approved, so the business case presents a risk-adjusted savings figure rather than an unqualified best-case number.

Scope typically includes:

- Categorizing realization risk by root cause mechanism
- Quantifying realization risk as a probability-weighted adjustment to projected savings
- Distinguishing controllable erosion (governance failures) from structural erosion (contractual mechanisms)
- Designing contract and governance mitigations at the business-case stage, before erosion occurs

### Realization Risk vs. Savings Leakage: Timing and Purpose Distinction

**Key Points**

- Savings leakage (addressed in benefit tracking) is the observed, after-the-fact erosion identified through post-implementation monitoring; realization risk is the forward-looking anticipation of that same erosion, performed during business case construction, before the arrangement has even begun.
- A mature business case does not present a single projected savings figure and hope it holds; it presents a risk-adjusted figure that already discounts for anticipated erosion mechanisms, making the projection more credible and less likely to be later characterized as having overpromised.

### Realization Risk Taxonomy

```mermaid
flowchart TD
    A[Projected Gross Savings] --> B{Structural Erosion Mechanisms}
    A --> C{Governance/Behavioral Erosion Mechanisms}
    A --> D{External/Market Erosion Mechanisms}
    B --> B1[Contractual Price Escalation Clauses]
    B --> B2[Volume-Tiered Pricing Thresholds Not Met]
    C --> C1[Maverick Spend / Contract Leakage]
    C --> C2[Incomplete Decommissioning of Internal Capability]
    C --> C3[Scope Creep Without Renegotiation]
    D --> D1[Vendor Market Consolidation Reducing Competitive Pressure]
    D --> D2[Currency Fluctuation for Cross-Border Contracts]
    D --> D3[Regulatory Change Increasing Compliance Cost]
    B1 --> E[Risk-Adjusted Net Savings Projection]
    B2 --> E
    C1 --> E
    C2 --> E
    C3 --> E
    D1 --> E
    D2 --> E
    D3 --> E
```

### Quantifying Realization Risk: The Risk-Adjusted Savings Model

A common approach applies a probability-weighted discount to each identified erosion mechanism rather than a single blanket contingency percentage, since different mechanisms carry different likelihoods and impact magnitudes:

$$\text{Risk-Adjusted Savings} = S_{gross} - \sum_{i=1}^{n} (P_i \times I_i)$$

Where $S_{gross}$ is the originally projected gross savings, $P_i$ is the estimated probability of erosion mechanism $i$ occurring, and $I_i$ is the estimated financial impact of that mechanism if it occurs.

**Key Points**

- This approach is more defensible to a governance reviewer than an undifferentiated flat contingency (e.g., "reduce all projections by 15% for conservatism"), because it makes explicit which specific risks are being priced in and allows reviewers to challenge individual probability or impact estimates rather than a single opaque adjustment factor.
- Structural erosion mechanisms (contractual clauses) typically have high probability but bounded, calculable impact, since the clause terms are known in advance; governance/behavioral mechanisms typically have more uncertain probability but can have unbounded impact if left unmanaged, making them harder to size precisely but often more important to mitigate through process design rather than pure financial contingency.

### Structural Erosion: Contractual Mechanisms

- **Price escalation clauses**: Contractually certain to occur if tied to a published index (e.g., CPI-linked annual increases), meaning this erosion source has high probability but a calculable, boundable impact that should be modeled explicitly in the base case rather than treated as a risk at all — arguably, a known contractual escalation clause belongs in the base case projection, not the risk adjustment, since there is no genuine uncertainty about its occurrence, only its magnitude if index-linked.
- **Volume-tiered pricing thresholds**: Many vendor contracts offer discounted unit pricing above certain volume thresholds; if actual volume falls short of the threshold assumed in the business case, the organization pays a higher effective unit rate than modeled, eroding savings without any change in the vendor's contractual terms.

[Inference] The classification of price escalation as "structural" rather than "risk" is a matter of business case design convention; some organizations model known escalation clauses directly in the base case cash flow (as covered in cost timing modeling), while others prefer to isolate them in a realization risk section for visibility — either approach can be defensible provided the escalation is not simply omitted from both, which understates the true multi-year cost trajectory.

### Governance and Behavioral Erosion: The Highest-Variance Category

- **Maverick spend**: Departments bypassing the negotiated arrangement, which is fundamentally a governance and compliance failure rather than a contractual inevitability, meaning its probability is substantially influenced by the strength of procurement controls designed alongside the business case, not simply an external risk to be absorbed.
- **Incomplete decommissioning**: Retained internal capability that was assumed eliminated, discussed in benefit tracking as an observed leakage source; from a forward-looking risk perspective, this is mitigated primarily through explicit decommissioning milestones and accountability written into the transition plan itself, not through a financial contingency alone.
- **Scope creep**: Gradual expansion of vendor-delivered scope without corresponding contract renegotiation, often arising informally as convenient requests accumulate over the relationship; mitigated through contractual change-control provisions requiring formal scope and pricing amendment for any material addition.

**Key Points**

- Governance and behavioral erosion mechanisms are, in principle, the most controllable category, since their likelihood depends heavily on internal process design rather than external market or contractual forces; a business case should therefore pair its risk-adjusted savings figure with specific governance mitigations for this category, rather than treating the risk-adjustment percentage alone as sufficient mitigation.

### External and Market Erosion Mechanisms

- **Vendor market consolidation**: If the vendor market for a given service consolidates over the contract term (e.g., through merger and acquisition activity among providers), competitive pricing pressure that originally justified the vendor's rate may weaken at renewal, an erosion mechanism that materializes at contract renewal rather than during the current term.
- **Currency fluctuation**: For cross-border outsourcing arrangements priced in a foreign currency, adverse exchange rate movement can erode savings calculated in the buyer's home currency even if the vendor's local-currency pricing remains unchanged.
- **Regulatory change**: New compliance requirements introduced after contract signature (e.g., a new data protection or cybersecurity mandate) may require contract amendment and additional vendor cost to achieve compliance, an erosion source that is generally unpredictable in timing but should be at least qualitatively flagged as a risk category in regulated-industry sourcing.

### Example: Risk-Adjusted Savings Calculation

A business case projects $600,000 in gross annual savings from outsourcing a finance operations function to an offshore provider priced in a foreign currency.

**Identified erosion mechanisms and estimates**

| Mechanism | Probability | Impact if Occurs | Expected Value |
| --- | --- | --- | --- |
| CPI-linked price escalation (Year 2 onward) | 90% (contractually near-certain) | $25,000/year | $22,500 |
| Maverick spend by 1-2 departments | 40% | $40,000/year | $16,000 |
| Currency depreciation of home currency vs. vendor's local currency | 30% | $60,000/year | $18,000 |
| Incomplete decommissioning of 1 retained internal role | 25% | $70,000/year | $17,500 |

**Total expected erosion**: $74,000

**Risk-adjusted net savings projection**: $600,000 - $74,000 = $526,000

[Inference] This risk-adjusted figure of $526,000, rather than the unadjusted $600,000, would typically be the figure presented as the business case's headline savings projection to governance reviewers, with the underlying erosion table available as supporting detail; presenting only the unadjusted gross figure risks the business case being perceived as overly optimistic if any of these commonly observed erosion mechanisms subsequently materializes. These figures are illustrative and not from a specific benchmarked engagement.

### Illustration: Gross to Risk-Adjusted Savings Bridge (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320">
<text x="320" y="30" text-anchor="middle" font-size="16" font-weight="bold">Gross to Risk-Adjusted Savings Bridge (svg_diagram)</text>
<line x1="60" y1="270" x2="600" y2="270" stroke="black" stroke-width="2" />
<rect x="80" y="90" width="80" height="180" fill="#d9ead3" stroke="#38761d" />
<text x="120" y="80" text-anchor="middle" font-size="10">Gross \$600K</text>
<rect x="170" y="110" width="70" height="20" fill="#f4cccc" stroke="#990000" />
<text x="205" y="105" text-anchor="middle" font-size="9">-Escalation</text>
<rect x="250" y="130" width="70" height="20" fill="#f9cb9c" stroke="#b45f06" />
<text x="285" y="125" text-anchor="middle" font-size="9">-Maverick</text>
<rect x="330" y="150" width="70" height="20" fill="#fff2cc" stroke="#bf9000" />
<text x="365" y="145" text-anchor="middle" font-size="9">-Currency</text>
<rect x="410" y="170" width="70" height="20" fill="#cfe2f3" stroke="#1155cc" />
<text x="445" y="165" text-anchor="middle" font-size="9">-Decommission</text>
<rect x="490" y="90" width="90" height="100" fill="#b6d7a8" stroke="#38761d" />
<text x="535" y="80" text-anchor="middle" font-size="10">Net \$526K</text>
</svg>

### Common Pitfalls

- Presenting a single unadjusted gross savings figure without a documented risk adjustment, leaving the business case vulnerable to being characterized as overly optimistic
- Applying an undifferentiated flat contingency percentage instead of itemized, mechanism-specific probability and impact estimates, reducing the analysis's defensibility under governance challenge
- Treating governance/behavioral erosion mechanisms as purely financial risks to be discounted, rather than pairing the discount with specific process mitigations that reduce their actual probability
- Omitting known, contractually certain escalation clauses from either the base case or the risk adjustment, understating the true multi-year cost trajectory in both views
- Failing to revisit the realization risk assessment as the contract progresses, treating it as a one-time exercise performed only at business case approval

**Related Topics**

- Risk-Adjusted Cost Modeling Methodology
- Contract Change-Control and Scope Amendment Provisions
- Currency Hedging Strategies for Cross-Border Outsourcing
- Vendor Market Concentration Risk at Contract Renewal
- Decommissioning Milestone Governance in Transition Plans
- Probability-Weighted Risk Quantification Techniques