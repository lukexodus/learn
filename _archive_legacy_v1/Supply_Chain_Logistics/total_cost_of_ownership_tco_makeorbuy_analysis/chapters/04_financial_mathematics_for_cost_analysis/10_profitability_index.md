## Profitability Index

### Overview

The Profitability Index (PI), also known as the Value Investment Ratio or Benefit-Cost Ratio, measures the value created per unit of capital invested by expressing the ratio of the present value of future cash flows to the initial investment. In TCO and Make-or-Buy analysis, PI is particularly valuable when capital is constrained (capital rationing), allowing decision-makers to rank competing investment opportunities by capital efficiency rather than absolute dollar value alone.

**Key Points**

- PI expresses value creation as a ratio rather than an absolute dollar figure, enabling comparison across projects of different scale.
- A PI greater than 1.0 indicates the project creates value above its cost of capital (equivalent to a positive NPV); a PI below 1.0 indicates value destruction.
- PI is most useful under **capital rationing** — when a limited capital budget must be allocated across multiple competing projects, including multiple candidate Make investments competing for the same funding pool.

### Formula

$$PI = \frac{PV(Future\ Cash\ Flows)}{Initial\ Investment} = \frac{NPV + Initial\ Investment}{Initial\ Investment} = 1 + \frac{NPV}{Initial\ Investment}$$

Where:

- $PV(Future\ Cash\ Flows)$ = present value of all cash flows occurring after the initial investment, discounted at the appropriate rate
- $Initial\ Investment$ = the upfront capital outlay (taken as a positive value in this formula)

**Key Points**

- PI and NPV are mathematically linked — a project with positive NPV always has $PI > 1.0$, and a project with negative NPV always has $PI < 1.0$ — but PI expresses this as a ratio rather than a dollar amount.
- For a project with **zero** initial investment, PI is undefined (division by zero); such cases must be evaluated on NPV directly.

### Worked Example

**Make option:** $300,000 upfront investment, generating discounted future cash flows (savings) with a present value of $380,000 (computed via standard NPV cash flow discounting).

$$NPV = 380{,}000 - 300{,}000 = 80{,}000$$



$$PI = \frac{380{,}000}{300{,}000} = 1.267$$

**Output**

$$PI = 1.267$$

This indicates that for every $1.00 invested, the project returns approximately $1.267 in present-value terms — a value-creating investment ($PI > 1.0$), consistent with its positive $80,000 NPV.

### PI as a Capital Rationing Ranking Tool

When multiple candidate Make investments compete for a limited capital budget, ranking exclusively by NPV can lead to suboptimal capital allocation, because NPV does not account for the amount of capital consumed to achieve that value. PI corrects this by measuring value created *per dollar invested*.

**Example — Capital Rationing Scenario**

Assume a firm has a capped capital budget of $500,000 for internal ("Make") investments this year, and three independent candidate projects:

| Project | Initial Investment | NPV | PI |
| --- | --- | --- | --- |
| A | $300,000 | $80,000 | 1.267 |
| B | $200,000 | $70,000 | 1.350 |
| C | $400,000 | $120,000 | 1.300 |

Ranking by NPV alone would favor **C** ($120,000), but C consumes $400,000 of the $500,000 budget, leaving only $100,000 — insufficient to fund either A or B.

Ranking by PI favors **B** (1.350) first, then **A** (1.267), then **C** (1.300). Under the $500,000 constraint:

- Selecting **B + A**: total investment = $500,000 (fits exactly), combined NPV = $70,000 + $80,000 = **$150,000**
- Selecting **C** alone: total investment = $400,000, combined NPV = **$120,000** (with $100,000 unused capital, likely generating no further value if no other opportunity exists)

The PI-based combination (B + A) creates $150,000 of value versus $120,000 for C alone — a superior outcome under the binding capital constraint, despite C having the highest standalone NPV.

**Key Points**

- Under capital rationing, PI-based ranking (selecting the combination of projects with the highest total PI-weighted value within budget) generally outperforms simple NPV ranking.
- This approach assumes projects are divisible and independent; in practice, integer/indivisibility constraints (a project cannot be "half-funded") may require combinatorial optimization (e.g., a knapsack-style search) rather than simple PI ranking when multiple candidate combinations are close in total value.

### Decision Process for Capital-Constrained Make-or-Buy Portfolios

```mermaid
flowchart TD
    A[List all candidate Make/Buy
investment opportunities] --> B[Compute NPV and PI
for each opportunity]
    B --> C{Is capital budget
constrained/limited?}
    C -- No --> D[Select all opportunities
with positive NPV]
    C -- Yes --> E[Rank opportunities by PI
descending]
    E --> F[Select opportunities in PI order
until budget is exhausted]
    F --> G{Combination fits budget
and maximizes total NPV?}
    G -- No --> H[Test alternate combinations
combinatorial check for
indivisible/lumpy projects]
    G -- Yes --> I[Finalize capital allocation]
    H --> I
```

### PI vs. Other Metrics

| Metric | Best Use Case | Limitation |
| --- | --- | --- |
| NPV | Unconstrained capital, single project accept/reject | Does not reflect capital efficiency |
| PI | Capital-constrained ranking of multiple independent projects | Can misrank mutually exclusive projects of different scale |
| IRR/MIRR | Percentage-based stakeholder communication | Reinvestment assumption issues (IRR); requires sign change |
| Payback | Liquidity/risk screening | Ignores cash flows beyond payback point and time value (simple payback) |

**Key Points**

- PI should **not** be used to rank mutually exclusive projects of different scale (the same scale-insensitivity issue that affects IRR can also distort PI-based ranking in that specific context) — it is designed for ranking *independent* projects under a shared capital constraint, not for choosing between alternatives that compete for the *same* need.
- For a single Make-vs-Buy binary choice (not a portfolio of independent projects), NPV remains the more direct and appropriate primary criterion; PI adds the most value when multiple independent capital projects (which may include several different Make-or-Buy decisions across different business functions) compete for one constrained budget.

### Common Pitfalls

- **Using PI to rank mutually exclusive alternatives of different scale**, which can favor a smaller, capital-efficient but lower-absolute-value option over a larger, higher-value option — the same scale distortion that affects IRR.
- **Ignoring project indivisibility** when applying simple PI-ranking logic to select a combination of projects, potentially missing a superior combination that requires testing multiple portfolio configurations.
- **Applying PI to a zero (or near-zero) initial investment project**, which produces a mathematically undefined or extremely volatile ratio.
- **Treating PI in isolation from NPV** — a very high PI on a very small project may still create less absolute value than a lower-PI but much larger project, which matters when capital is *not* actually the binding constraint.
- **Failing to distinguish between capital-constrained and capital-unconstrained decision contexts**, applying PI-based ranking logic in situations where simple NPV maximization (no rationing) would be the correct approach.

### Conclusion

The Profitability Index provides a capital-efficiency lens that complements NPV, particularly valuable when a firm faces a binding capital constraint and must choose among multiple independent Make-or-Buy investment opportunities competing for the same limited funding pool. While mathematically derived from NPV and therefore consistent with it in accept/reject signal for a single project, PI's ranking power emerges specifically in capital-rationing contexts — and it should be applied with care around project indivisibility and mutual exclusivity to avoid the same scale-distortion pitfalls that affect IRR-based rankings.

**Related Topics**

- Net Present Value (NPV) as Primary Decision Criterion
- Capital Rationing and Portfolio Optimization Techniques
- Internal Rate of Return and Its Pitfalls
- Modified Internal Rate of Return
- Combinatorial (Knapsack) Optimization for Indivisible Capital Projects
- Equivalent Annual Cost for Unequal Asset Lives
- Multi-Criteria Capital Budgeting Frameworks