## Incremental Cost Comparison


### Overview

Incremental Cost Comparison is the direct analytical technique that operationalizes Relevant Cost Analysis into an explicit, side-by-side quantitative comparison between the make and buy alternatives. Where Relevant Cost Analysis establishes *which* costs qualify for inclusion (avoidable, differential, opportunity costs) and *which* are excluded (sunk, unavoidable), Incremental Cost Comparison provides the structured calculation format — typically a differential cost schedule — that assembles those qualifying costs into a single, decision-ready comparison, producing an explicit incremental cost or savings figure attributable to choosing one alternative over the other.

This technique is the workhorse calculation of quantitative Make-or-Buy analysis: nearly every downstream refinement in this chapter (sensitivity analysis, breakeven modeling, discounted cash flow treatment) is applied on top of an incremental cost comparison rather than replacing it.

### Key Points

- **The incremental comparison isolates the cost difference**, not the absolute cost of either alternative — the output of interest is $\Delta C = C_{\text{make}} - C_{\text{buy}}$, not the individually large totals of each option.
- **A differential cost schedule** is the standard presentation format: line items for each relevant cost category, shown side by side for make and buy, with a net incremental difference calculated at the bottom.
- **Only relevant costs populate the schedule** — as established in Relevant Cost Analysis, sunk and unavoidable costs are omitted entirely rather than shown and then cancelled out, keeping the schedule focused and reducing the risk of miscalculation.
- **Both quantitative and qualitative incremental factors** should be considered — while the cost schedule itself is purely quantitative, a complete incremental comparison typically accompanies the numeric result with the qualitative Strategic Fit considerations (differentiation, IP, perception) covered elsewhere in this curriculum, since a small incremental cost difference should not automatically override a strong qualitative signal in the opposite direction.
- **Time horizon selection materially affects the result** — a single-year incremental comparison can show a different preferred alternative than a multi-year comparison, particularly when one-time transition costs or front-loaded/back-loaded cost structures are present.

### Standard Differential Cost Schedule Format

| Cost Item | Make (Internal) | Buy (Vendor) | Incremental Difference (Make − Buy) |
| --- | --- | --- | --- |
| Direct labor (avoidable) | $L_M$ | — | $L_M$ |
| Direct materials/consumables | $M_M$ | — | $M_M$ |
| Vendor contract price | — | $P_B$ | $-P_B$ |
| Avoidable variable overhead | $O_M$ | — | $O_M$ |
| One-time transition/setup cost | $S_M$ (if any) | $S_B$ (if any) | $S_M - S_B$ |
| Opportunity cost of committed capacity | $OC_M$ | — | $OC_M$ |
| **Total Relevant Cost** | $\sum C_M$ | $\sum C_B$ | $\Delta C = \sum C_M - \sum C_B$ |

A positive $\Delta C$ (make cost exceeds buy cost) indicates buy is the lower-cost alternative on relevant cost grounds; a negative $\Delta C$ indicates make is lower-cost. The magnitude of $\Delta C$, not merely its sign, matters for downstream sensitivity analysis, since a marginal difference warrants more caution than a large one.

### Multi-Period Incremental Comparison

For decisions spanning multiple periods, the incremental comparison is typically extended across each relevant year, since cost structures often differ materially between an initial transition period and steady-state operation:

$$\Delta C_t = C_{\text{make}, t} - C_{\text{buy}, t} \quad \text{for each period } t = 1, 2, \ldots, n$$



$$\Delta C_{\text{cumulative}} = \sum_{t=1}^{n} \Delta C_t$$

This period-by-period view is essential when one-time costs (transition, migration, initial vendor setup fees, or initial internal capability-building investment) are concentrated in early periods but do not recur, since a single blended average across the full horizon can obscure a scenario where one alternative is cheaper initially but more expensive over the long run, or vice versa.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 400" font-family="Arial, sans-serif">
<text x="300" y="24" font-size="16" font-weight="bold" text-anchor="middle">Multi-Period Incremental Cost Comparison (svg_diagram)</text>
<line x1="80" y1="340" x2="80" y2="60" stroke="#333" stroke-width="2" />
<line x1="80" y1="340" x2="540" y2="340" stroke="#333" stroke-width="2" />
<text x="25" y="210" font-size="13" transform="rotate(-90 25,210)" text-anchor="middle">Annual Relevant Cost</text>
<text x="310" y="370" font-size="13" text-anchor="middle">Year</text>

<path d="M 120 130 L 220 140 L 320 145 L 420 148 L 520 150" stroke="#1a7f37" stroke-width="2.5" fill="none" />
<circle cx="120" cy="130" r="4" fill="#1a7f37" />
<circle cx="220" cy="140" r="4" fill="#1a7f37" />
<circle cx="320" cy="145" r="4" fill="#1a7f37" />
<circle cx="420" cy="148" r="4" fill="#1a7f37" />
<circle cx="520" cy="150" r="4" fill="#1a7f37" />
<text x="520" y="135" font-size="11" fill="#1a7f37">Make</text>

<path d="M 120 280 L 220 200 L 320 260 L 420 262 L 520 263" stroke="#c0392b" stroke-width="2.5" fill="none" />
<circle cx="120" cy="280" r="4" fill="#c0392b" />
<circle cx="220" cy="200" r="4" fill="#c0392b" />
<circle cx="320" cy="260" r="4" fill="#c0392b" />
<circle cx="420" cy="262" r="4" fill="#c0392b" />
<circle cx="520" cy="263" r="4" fill="#c0392b" />
<text x="520" y="280" font-size="11" fill="#c0392b">Buy</text>

<text x="220" y="190" font-size="9" text-anchor="middle">Transition spike (Y2)</text>

<text x="120" y="360" font-size="10" text-anchor="middle">Y1</text>

<text x="220" y="360" font-size="10" text-anchor="middle">Y2</text>

<text x="320" y="360" font-size="10" text-anchor="middle">Y3</text>

<text x="420" y="360" font-size="10" text-anchor="middle">Y4</text>

<text x="520" y="360" font-size="10" text-anchor="middle">Y5</text>

</svg>

### Worked Numerical Example

Building on the relevant cost figures established in the preceding topic, consider a three-year incremental comparison for an activity currently performed internally, with a vendor alternative available:

**Relevant Make costs (avoidable labor + opportunity cost), per year:** $320,000, growing 3% annually with expected salary inflation.

**Relevant Buy costs:** $310,000/year vendor contract, plus a one-time $15,000 transition cost in Year 1, with the vendor contract fixed for the three-year term (no escalation).

| Year | Make Cost | Buy Cost | Incremental (Make − Buy) |
| --- | --- | --- | --- |
| 1 | $320,000 | $325,000 ($310,000 + $15,000) | −$5,000 |
| 2 | $329,600 | $310,000 | +$19,600 |
| 3 | $339,488 | $310,000 | +$29,488 |
| **Cumulative** | **$989,088** | **$945,000** | **+$44,088** |

This schedule shows that while buy appears marginally more expensive than make in Year 1 (due to the one-time transition cost), it becomes progressively more favorable in Years 2 and 3 as internal labor cost inflation compounds while the vendor contract remains fixed, producing a cumulative three-year advantage of $44,088 in favor of buying. A single-year snapshot comparison — particularly one taken in Year 1 — would have produced the opposite directional conclusion, illustrating why multi-period incremental comparison is preferred over a single-period snapshot whenever cost structures are expected to diverge over time.

### Worked Example: Government Document Management System

Applying incremental cost comparison to a records/workflow platform's sourcing decisions for a local government unit:

- **PDF/OCR processing capability**: A differential cost schedule comparing continued reliance on an existing internal OCR pipeline (avoidable maintenance and compute cost) against a commodity managed OCR API (usage-based pricing) would show the vendor's per-page pricing against the internal pipeline's avoidable server and maintenance cost. Given typical commodity OCR API pricing and the low differentiation value established earlier, this comparison is likely to show a consistent incremental cost advantage in favor of buy across all periods, without the crossover pattern seen in the salary-inflation example above, since vendor API pricing at commodity scale is unlikely to exceed the avoidable internal cost even before accounting for the opportunity cost of engineering time redirected elsewhere.
- **Workflow/approval routing engine transition**: If evaluating whether to migrate from an interim off-the-shelf BPM tool (per the earlier buy-then-build pattern) to a fully built internal engine, the incremental comparison must include the one-time build cost concentrated in early periods against the ongoing vendor licensing cost that would otherwise continue, producing a multi-year schedule likely showing an initial period where continuing to buy is cheaper, followed by a crossover point once the internal build's amortized cost falls below the continuing vendor licensing fees — a pattern directly analogous to the worked numerical example above.
- **Document storage infrastructure**: Given the strong commodity classification and mature, competitive supply market established earlier, an incremental comparison between any hypothetical internal storage buildout and commodity cloud storage pricing would show buy dominating across essentially every period, since cloud storage's massive scale economies make it very unlikely that avoidable internal infrastructure costs, including opportunity cost of capital tied up in hardware, would undercut vendor pricing at any point in a realistic multi-year horizon.

### Common Pitfalls

- **Comparing only single-period costs** when the cost structures of make and buy diverge meaningfully over time due to inflation, contract escalation clauses, or front-loaded transition costs — producing a directionally incorrect conclusion depending on which period happens to be examined.
- **Including non-relevant costs in the schedule for "completeness"** — reintroducing sunk or unavoidable costs into the differential schedule undermines the purpose of relevant cost filtering and can distort the calculated incremental difference even if those costs are shown as identical on both sides (arithmetic errors in maintaining true equality across many periods are a real practical risk).
- **Treating a small incremental difference as decisive** without considering the qualitative strategic-fit factors covered earlier in this curriculum — a marginal cost advantage for one alternative should not automatically override strong differentiation, IP, or perception considerations pointing the other direction.
- **Failing to model contract escalation or renewal terms** — using a vendor's initial-year quoted price as a flat figure across the full comparison horizon when the actual contract includes annual escalation clauses, producing an overly favorable buy-side figure in later periods.

### Mermaid Diagram: Incremental Cost Comparison Process

```mermaid
flowchart TD
    A[Compile Relevant Costs for Make Option] --> C[Build Differential Cost Schedule]
    B[Compile Relevant Costs for Buy Option] --> C
    C --> D[Calculate Per-Period Incremental Difference]
    D --> E{Cost Structures Diverge Materially Over Time?}
    E -- Yes --> F[Extend to Multi-Period Schedule]
    E -- No --> G[Single-Period Comparison May Be Sufficient]
    F --> H[Calculate Cumulative Incremental Difference]
    G --> H
    H --> I[Combine with Qualitative Strategic Fit Factors]
    I --> J[Final Make-or-Buy Recommendation]
```

### Conclusion

Incremental Cost Comparison translates the filtered relevant costs identified in the preceding analysis into a concrete, decision-ready differential cost schedule, producing an explicit incremental cost or savings figure between the make and buy alternatives. Extending this comparison across multiple periods, rather than relying on a single-period snapshot, is essential whenever cost structures are expected to diverge over time due to inflation, contract terms, or front-loaded transition costs, since the preferred alternative can shift directionally across the time horizon. The resulting quantitative figure should be combined with, rather than substituted for, the qualitative strategic-fit considerations established earlier in this curriculum, ensuring the final Make-or-Buy recommendation reflects both cost magnitude and strategic context.

**Related Topics**

- Relevant Cost Analysis for Make or Buy (Prerequisite Technique)
- Activity-Based Costing for Make-or-Buy Analysis
- Discounted Cash Flow and Net Present Value Comparison for Sourcing Decisions
- Breakeven and Crossover Point Analysis in Multi-Period Cost Schedules
- Sensitivity Analysis for Make-or-Buy Cost Assumptions
- Contract Escalation Clause Modeling in Vendor Cost Projections