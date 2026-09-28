## Volume Sensitivity and Demand Variability


### Overview

Volume Sensitivity and Demand Variability extends the Break Even Volume and Indifference Point Analysis from a single deterministic threshold into a probabilistic and scenario-based treatment of demand uncertainty. Where the indifference point calculation identifies a precise crossover volume assuming a known, stable demand figure, real-world volume is rarely known with certainty and often fluctuates period to period. This topic addresses how to make a robust Make-or-Buy decision when actual volume may fall on either side of the indifference point with meaningful probability, or when volume itself varies substantially from period to period even around a stable long-run average.

This technique directly operationalizes the demand volatility concerns first raised in the Capacity Utilization and Scale Considerations topic, converting the qualitative observation that "volatile demand favors outsourcing" into explicit quantitative methods — scenario analysis, probability-weighted expected cost, and volatility-adjusted decision rules — for incorporating that volatility into the cost comparison itself.

### Key Points

- **A deterministic indifference point calculation implicitly assumes volume certainty** — when actual volume is uncertain, the decision should account for the full distribution of plausible volume outcomes, not merely a single point estimate.
- **Expected cost under uncertainty differs from cost at expected volume** — due to the asymmetric cost structures typical of make (high fixed, low variable) versus buy (low fixed, high variable) alternatives, the expected value of cost across a volume distribution is not generally equal to the cost calculated at the distribution's mean volume, particularly when volume variance is large.
- **Scenario analysis** (evaluating cost under explicit low, base, and high volume scenarios) provides an accessible, non-technical way to surface how sensitive the make-or-buy conclusion is to volume assumptions, without requiring a fully specified probability distribution.
- **Downside risk asymmetry** matters — because the make alternative's fixed costs are typically committed regardless of whether demand materializes, a make decision carries greater downside risk if volume comes in below expectations, while a buy decision's variable-cost structure naturally scales down with lower-than-expected volume, providing a form of built-in downside protection.
- **The coefficient of variation**, introduced earlier in the Capacity Utilization topic, provides a standardized measure of relative volume volatility that can be directly incorporated into a volume-sensitivity assessment alongside the indifference point.

### Scenario-Based Sensitivity Analysis

A straightforward, widely accessible technique evaluates total relevant cost for both alternatives under a small set of explicit volume scenarios:

| Scenario | Volume | Make Total Cost | Buy Total Cost | Favored Alternative |
| --- | --- | --- | --- | --- |
| Low | $V_{\text{low}}$ | $FC_M + VC_M \times V_{\text{low}}$ | $FC_B + VC_B \times V_{\text{low}}$ | Typically Buy (fixed cost of Make poorly amortized) |
| Base | $V_{\text{base}}$ | $FC_M + VC_M \times V_{\text{base}}$ | $FC_B + VC_B \times V_{\text{base}}$ | Depends on position relative to $V^*$ |
| High | $V_{\text{high}}$ | $FC_M + VC_M \times V_{\text{high}}$ | $FC_B + VC_B \times V_{\text{high}}$ | Typically Make (fixed cost well amortized) |

If the favored alternative is consistent across all three scenarios, the decision is robust to volume uncertainty within the plausible range considered. If the favored alternative flips between scenarios, the decision is volume-sensitive and warrants either further volume forecasting refinement, a hedged/hybrid sourcing approach, or explicit acknowledgment of the risk being accepted with whichever alternative is chosen.

### Expected Cost Under Probabilistic Demand

When a probability distribution over volume outcomes can be reasonably estimated, expected total cost provides a more rigorous comparison than any single scenario:

$$E[TC_{\text{make}}] = FC_{\text{make}} + VC_{\text{make}} \times E[V]$$



$$E[TC_{\text{buy}}] = FC_{\text{buy}} + VC_{\text{buy}} \times E[V]$$

Because both cost functions are linear in $V$, the expected cost calculation using $E[V]$ (the mean volume) produces the same result as substituting the mean volume directly into each cost function — the linearity of the cost structure means volume uncertainty alone does not, by itself, change the expected cost comparison relative to using the mean volume. However, this equivalence breaks down once asymmetric risk considerations, downside scenarios with disproportionate consequences (e.g., a make decision's fixed costs becoming a stranded, avoidable-in-name-only cost if demand collapses), or non-linear cost structures (such as step-fixed costs) are introduced, which is why scenario analysis and explicit downside-case examination remain valuable even when expected-value calculations suggest indifference to volatility. [Inference — the practical significance of this linear-cost equivalence depends on how well the linear cost model actually fits the specific activity's true cost behavior across the relevant volume range, and organizations should validate linearity assumptions before relying on this simplification]

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 400" font-family="Arial, sans-serif">
<text x="300" y="24" font-size="16" font-weight="bold" text-anchor="middle">Volume Distribution vs Indifference Point (svg_diagram)</text>
<line x1="80" y1="330" x2="540" y2="330" stroke="#333" stroke-width="2" />
<text x="310" y="360" font-size="13" text-anchor="middle">Volume</text>


<path d="M 100 320 Q 180 320 220 200 Q 260 100 300 100 Q 340 100 380 200 Q 420 320 500 320" stroke="`#2c5f9e`" stroke-width="2.5" fill="`#eaf2ff`" fill-opacity="0.5" />


<line x1="260" y1="330" x2="260" y2="90" stroke="#c0392b" stroke-width="2" stroke-dasharray="6,4" />
<text x="260" y="80" font-size="11" font-weight="bold" fill="#c0392b" text-anchor="middle">V* (Indifference Point)</text>


<text x="170" y="300" font-size="10" fill="`#c0392b`" text-anchor="middle">P(Buy favored)</text>

<text x="410" y="300" font-size="10" fill="`#1a7f37`" text-anchor="middle">P(Make favored)</text>

<text x="300" y="380" font-size="11" text-anchor="middle" font-style="italic">Substantial probability mass on both sides of V* signals a volume-sensitive decision</text>

</svg>

### Downside Risk and the Case for Hedged Sourcing

Because fixed costs committed to a make decision are generally difficult to unwind quickly if demand disappoints, while buy's variable cost structure scales down automatically with lower realized volume, a volume-sensitive decision often warrants an explicit risk-adjusted approach rather than a simple expected-value comparison:

1. **Hedged/hybrid sourcing** — maintaining a smaller internal capacity sized to a conservative low-volume estimate, supplemented by a flexible vendor arrangement to absorb volume above that baseline, capturing some of make's cost advantage at higher volumes while limiting downside exposure if volume disappoints.
2. **Staged capacity commitment** — committing to internal fixed costs incrementally as volume materializes and confirms the forecast, rather than sizing full internal capacity based on an uncertain long-run projection at the outset.
3. **Flexible/variable internal cost structures** — where feasible, structuring internal capacity using more flexible arrangements (e.g., contractor-based rather than permanent headcount) that behave more like buy's variable cost profile, reducing the asymmetric downside risk of a pure make decision.
4. **Explicit risk premium in the comparison** — applying a downside-risk adjustment to the make alternative's expected cost specifically to reflect the asymmetric consequence of committed fixed costs under a low-volume scenario, even when the base-case expected cost comparison favors make.

### Worked Numerical Example

Extending the scanning/digitization indifference point example from the preceding topic ($V^* \approx 296{,}296$ pages/year, with $FC_{\text{make}} = \$85,000$, $VC_{\text{make}} = \$0.08$, $FC_{\text{buy}} = \$5,000$, $VC_{\text{buy}} = \$0.35$):

Suppose volume forecasting produces three plausible scenarios rather than a single point estimate:

| Scenario | Volume | Make Cost | Buy Cost | Favored |
| --- | --- | --- | --- | --- |
| Low (20% probability) | 180,000 pages | $99,400 | $68,000 | Buy |
| Base (50% probability) | 300,000 pages | $109,000 | $110,000 | Make (narrowly) |
| High (30% probability) | 450,000 pages | $121,000 | $162,500 | Make |

$$E[TC_{\text{make}}] = 0.2(\$99,400) + 0.5(\$109,000) + 0.3(\$121,000) = \$19,880 + \$54,500 + \$36,300 = \$110,680$$



$$E[TC_{\text{buy}}] = 0.2(\$68,000) + 0.5(\$110,000) + 0.3(\$162,500) = \$13,600 + \$55,000 + \$48,750 = \$117,350$$

The expected cost comparison narrowly favors make ($110,680 vs. $117,350), but the scenario table reveals the decision flips directionally in the low-volume scenario, and the base-case advantage for make is narrow (within roughly 1% of buy's cost). Given the fixed-cost commitment risk under the low-volume scenario and the narrowness of the base-case margin, this result would typically warrant considering a hedged sourcing approach — such as a smaller internal capacity sized closer to the low-volume estimate, supplemented by vendor overflow capacity — rather than committing to full internal capacity based solely on the expected-value comparison favoring make.

### Worked Example: Government Document Management System

Applying volume sensitivity analysis to demand-uncertain components of a records/workflow platform serving a local government unit:

- **Citizen-facing search infrastructure adoption**: Given the acknowledged uncertainty in citizen adoption patterns during the platform's introduction and growth phases (per the Speed to Market and Life Cycle topics), a scenario analysis comparing a managed search service against a custom-built search infrastructure across low, base, and high citizen-adoption scenarios would likely show buy favored under low-adoption scenarios (avoiding stranded fixed infrastructure investment if citizen uptake disappoints) and potentially favor a transition to build only once high-adoption scenarios are confirmed as the realized outcome rather than merely projected.
- **Historical archive digitization volume**: Given the inherently one-time, batch-driven nature of this activity noted in the Capacity Utilization topic, volume estimates for total historical records requiring digitization may carry substantial uncertainty (incomplete records inventories, uncertain condition affecting processing time). A scenario analysis bracketing low and high estimates of total page volume against the indifference point calculated in the preceding topic would clarify whether the buy recommendation for this bounded effort is robust across the plausible range, or whether it depends on assumptions that warrant more careful validation before committing to either a purely outsourced approach or a hybrid internal/vendor digitization effort.
- **Workflow/approval routing engine change volume**: The frequency of regulatory and procedural changes requiring engine updates (identified as a key driver of ongoing maintenance cost in the Make Cost Build Up topic) may itself be volatile and difficult to forecast precisely, given dependency on external regulatory bodies' own timelines. A hedged approach — maintaining a smaller core internal team supplemented by on-demand contractor capacity for unusually high-change-volume periods (as suggested in the Capacity Utilization topic) — directly reflects the volume-sensitivity risk-mitigation principle established here, converting an abstract hedging suggestion into a specifically justified response to demonstrated demand volatility.

### Common Pitfalls

- **Relying solely on a single-point volume estimate** for the make-or-buy decision when genuine, material volume uncertainty exists, missing the opportunity to identify whether the decision is robust or sensitive to that uncertainty.
- **Using expected value alone without examining downside scenarios**, particularly given the asymmetric risk profile between make's committed fixed costs and buy's naturally scaling variable costs — a favorable expected-value result can mask meaningful downside exposure under a plausible low-volume scenario.
- **Overcomplicating the analysis with a fully specified probability distribution when scenario analysis would suffice** — for many practical Make-or-Buy decisions, three-scenario (low/base/high) analysis provides sufficient decision-relevant insight without requiring the additional complexity and false precision of a fully modeled probability distribution.
- **Ignoring the option value of hedged or staged sourcing approaches**, treating the decision as a binary make-or-buy choice when a hybrid approach may better manage genuine volume uncertainty than either pure alternative.

### Mermaid Diagram: Volume Sensitivity Assessment Flow

```mermaid
flowchart TD
    A[Establish Indifference Point V-star] --> B{Is Volume Known with High Confidence?}
    B -- Yes --> C[Apply Deterministic Indifference Point Comparison]
    B -- No --> D[Define Low, Base, High Volume Scenarios]
    D --> E[Calculate Total Cost for Both Alternatives Under Each Scenario]
    E --> F{Favored Alternative Consistent Across All Scenarios?}
    F -- Yes --> G[Decision is Robust to Volume Uncertainty]
    F -- No --> H[Decision is Volume-Sensitive]
    H --> I[Calculate Probability-Weighted Expected Cost if Distribution is Known]
    I --> J[Assess Downside Risk of Committed Fixed Costs Under Low-Volume Scenario]
    J --> K[Consider Hedged or Staged Sourcing Approach]
    G --> L[Proceed with Base-Case Recommendation]
    K --> L
```

### Conclusion

Volume Sensitivity and Demand Variability extends the deterministic indifference point calculation into a robust decision framework for the realistic case where future volume is uncertain rather than precisely known. Scenario analysis provides an accessible method for testing whether a make-or-buy conclusion holds across a plausible range of volume outcomes, while probability-weighted expected cost calculations offer a more rigorous treatment when volume distributions can be reasonably estimated — though the asymmetric downside risk of make's committed fixed costs relative to buy's naturally scaling variable costs means expected-value comparisons alone can understate the practical risk of a make decision under demand uncertainty. Hedged and staged sourcing approaches offer a middle path that captures much of make's cost advantage at higher volumes while limiting exposure to buy-favoring low-volume scenarios, and should be actively considered whenever scenario analysis reveals a volume-sensitive rather than a robust decision.

**Related Topics**

- Break Even Volume and Indifference Point Analysis (Prerequisite Deterministic Model)
- Capacity Utilization and Scale Considerations (Foundational Volatility Concept)
- Sensitivity Analysis for Make-or-Buy Cost Assumptions
- Hybrid and Hedged Sourcing Strategy Design
- Applying Total Cost of Ownership to Make and Buy Alternatives
- Demand Forecasting Techniques for Capacity Planning