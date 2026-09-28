## Productivity and Investment Turns ratios


### Overview

Productivity and Investment Turns are two of the ratio-based global measurements in Throughput Accounting (TA), sitting alongside Return on Investment (ROI) as the three metrics used to evaluate whole-system performance. Both ratios use Throughput (T) as their numerator but divide by a different base — Operating Expense (OE) for Productivity, and Investment (I) for Investment Turns — allowing each to isolate a distinct dimension of organizational efficiency: expense efficiency versus capital efficiency.

$$Productivity = \frac{T}{OE} \qquad\qquad Investment\ Turns = \frac{T}{I}$$

Where $T$ is Total Throughput generated in the period (the sum, across all units sold, of Selling Price minus Totally Variable Cost), $OE$ is Total Operating Expense for the same period, and $I$ is Investment — the money currently tied up in inventory, equipment, and facilities.

### Productivity

**Definition:** Productivity measures how much Throughput the system generates per dollar of Operating Expense consumed. It answers: for every dollar spent sustaining operations, how many dollars of money-generating sales activity resulted?

$$Productivity = \frac{T}{OE}$$

**Key Points**

- This definition deliberately departs from the traditional meaning of "productivity" (units produced per labor-hour or per machine-hour), because unit-based productivity metrics can reward local efficiency gains at non-constraint resources that do not increase system-wide Throughput and may create harmful excess Work-in-Process inventory.
- A Productivity value greater than 1.0 means the system generates more Throughput dollars than it consumes in Operating Expense dollars — a necessary, though not sufficient, condition for the system to be profitable, since Investment is not considered in this ratio.
- Productivity trends across periods are typically more diagnostically useful than any single value, since they reveal whether Operating Expense is growing faster or slower than the Throughput it supports.
- Productivity is unaffected by Investment. A capital-heavy business and a capital-light business performing identically in terms of sales and operating spend will show identical Productivity, even though their ROI and Investment Turns would differ substantially.

**Example**

A regional bakery generates Total Throughput of $180,000 in a month, with Operating Expense (wages, rent, utilities, equipment depreciation) of $120,000.

$$Productivity = \frac{180{,}000}{120{,}000} = 1.5$$

The bakery generates $1.50 of Throughput for every $1.00 spent on Operating Expense.

### Investment Turns

**Definition:** Investment Turns measures how many times the money tied up as Investment is converted into Throughput over a given period — a measure of capital velocity rather than bottom-line profitability.

$$Investment\ Turns = \frac{T}{I}$$

**Key Points**

- Investment Turns is distinct from ROI: ROI uses Net Profit ($T - OE$) as its numerator, while Investment Turns uses Throughput ($T$) directly, without first subtracting Operating Expense. This makes Turns purely a measure of how efficiently capital is being converted into sales-generating activity, independent of expense control.
- Because Investment (particularly inventory) can typically be reduced faster than Operating Expense can be restructured, Investment Turns is often a more immediately actionable lever for improving capital efficiency in the short term than ROI.
- A rising Turns ratio while Throughput holds steady indicates the organization is extracting the same sales performance from a shrinking capital base — commonly the result of Theory of Constraints (TOC) initiatives to reduce excess buffer inventory.
- A falling Turns ratio despite rising Throughput can signal that inventory or capital expenditure is growing disproportionately, potentially indicating overproduction relative to the constraint or capital tied up in underutilized equipment.

**Example**

Using the bakery above, suppose Investment (ingredient inventory, ovens, display cases, facilities) totals $90,000.

$$Investment\ Turns = \frac{180{,}000}{90{,}000} = 2.0$$

The bakery converts its entire Investment base into Throughput twice per month.

### How Productivity and Investment Turns Combine into ROI

**Key Points**

- ROI can be expressed as the product of Productivity's inverse relationship and Investment Turns is not a direct algebraic product, but all three ratios share Throughput as a common numerator basis, and Net Profit links them: $NP = T - OE$, so $ROI = (T-OE)/I$, while $Productivity = T/OE$ and $Turns = T/I$.
- A useful diagnostic approach: if ROI is low, examine Productivity and Turns separately to determine whether the shortfall stems primarily from excessive Operating Expense relative to Throughput (low Productivity) or excessive Investment relative to Throughput (low Turns), or both.
- A system can have high Productivity but low Turns (efficient expense management but excessive inventory or capital tied up), or the reverse (lean capital base but bloated operating expense) — each diagnosis points toward a different corrective action.

```mermaid
flowchart TD
    T["Throughput (T)"]
    OE["Operating Expense (OE)"]
    I["Investment (I)"]
    PROD["Productivity = T / OE<br/>expense efficiency"]
    TURNS["Investment Turns = T / I<br/>capital efficiency"]
    NP["Net Profit = T - OE"]
    ROI["ROI = NP / I<br/>combines both dimensions"]

    T --> PROD
    OE --> PROD
    T --> TURNS
    I --> TURNS
    T --> NP
    OE --> NP
    NP --> ROI
    I --> ROI
```

### Diagnostic Use Case

**Example**

Two divisions of the same company both report ROI of 15% for the quarter:

| Metric | Division A | Division B |
| --- | --- | --- |
| Throughput (T) | $500,000 | $500,000 |
| Operating Expense (OE) | $350,000 | $420,000 |
| Net Profit (NP) | $150,000 | $80,000 |
| Investment (I) | $1,000,000 | $533,333 |
| ROI | 15% | 15% |
| Productivity (T/OE) | 1.43 | 1.19 |
| Investment Turns (T/I) | 0.50 | 0.94 |

Both divisions show identical ROI, but the underlying drivers differ sharply. Division A has strong Productivity (efficient expense management) but weak Investment Turns (a heavy capital base relative to Throughput) — improvement efforts should focus on reducing excess inventory or underutilized assets. Division B has weaker Productivity (comparatively high Operating Expense relative to Throughput) but strong Investment Turns (lean capital base) — improvement efforts should focus on controlling operating spend. Reporting ROI alone would have masked this distinction entirely.

### Common Pitfalls

- Reverting to traditional units-per-labor-hour definitions of "productivity" inside a TA reporting framework, producing figures that conflict with the T/OE-based Productivity ratio and cause confusion when both appear in the same reports.
- Confusing Investment Turns with traditional "inventory turnover" (Cost of Goods Sold divided by average inventory under absorption costing), which uses a narrower denominator and a cost-based, rather than Throughput-based, numerator.
- Evaluating either ratio in isolation without triangulating against ROI and Net Profit, since a high Productivity or high Turns figure alone does not guarantee overall system profitability.
- Comparing Productivity or Turns ratios across fundamentally different business models (capital-light service firms versus capital-heavy manufacturers) without recognizing that structural differences in cost and capital intensity make direct benchmarking misleading.
- Improving Turns by cutting inventory below the level needed to protect the constraint from disruption, which can reduce Throughput and ultimately depress both Turns and ROI simultaneously.

### Related Topics

- Net Profit derived from Throughput, Investment, and Operating Expense
- Return on Investment expressed in throughput terms
- Investment (I) valuation rules under Throughput Accounting, including TVC-based inventory valuation
- Drum-Buffer-Rope scheduling and its role in minimizing excess Work-in-Process
- The Five Focusing Steps of the Theory of Constraints