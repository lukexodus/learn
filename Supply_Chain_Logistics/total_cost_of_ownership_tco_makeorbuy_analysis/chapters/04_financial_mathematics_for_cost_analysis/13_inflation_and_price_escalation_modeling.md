## Inflation and Price Escalation Modeling

### Overview

Inflation and price escalation modeling projects how cost categories within a Make-or-Buy or TCO analysis are expected to change in price over time, distinct from the general real-vs-nominal discounting mechanics. Where the real/nominal distinction addresses *how* to discount inflated cash flows, escalation modeling addresses *how large* the inflation or price growth assumption should be for each specific cost category — a critical input that varies substantially by cost type, market conditions, and contractual structure.

**Key Points**

- Escalation modeling assigns category-specific growth rates to individual cost line items rather than applying a single blanket inflation figure across the entire TCO model.
- Different cost categories (labor, energy, hardware, software licensing, raw materials) have historically distinct and sometimes divergent escalation behavior relative to general CPI inflation.
- Poor escalation assumptions are a leading source of TCO forecast error over multi-year horizons, particularly for long-lived Make investments compared against shorter Buy contracts.

### Sources of Escalation Rate Assumptions

| Source | Best Used For |
| --- | --- |
| General CPI (Consumer Price Index) | Broad, non-specific cost categories with no better data source |
| Producer Price Index (PPI), by industry/commodity | Raw materials, industrial inputs, commodity-linked costs |
| Employment Cost Index (ECI) / wage surveys | Internal labor cost escalation for Make options |
| Vendor contract terms (explicit escalators) | Buy option contractual payments with stated CPI-linked or fixed escalators |
| Industry-specific price indices | Sector-specific inputs (e.g., healthcare cost trend, construction cost index, semiconductor pricing trends) |
| Historical company-specific cost trend analysis | Categories with sufficient internal historical data to establish a trend |

**Key Points**

- Using company-specific historical cost trends, where sufficient data exists, is often more accurate than generic published indices, since it captures firm-specific purchasing power, supplier relationships, and negotiated terms.
- Government and central bank inflation forecasts (where available) provide a starting point for general CPI assumptions but should be supplemented with category-specific indices for material cost lines. [Unverified — current inflation forecasts should be checked against up-to-date government/central bank publications rather than relied upon from training data, given their frequent revision.]

### Escalation Formula

For a cost category with base-year cost $C_0$ and annual escalation rate $g$:

$$C_t = C_0 \times (1 + g)^t$$

For a category with a **different** escalation rate than general inflation $i$, the **real escalation rate** (growth in excess of general inflation) is:

$$g_{real} = \frac{1+g}{1+i} - 1 \approx g - i$$

**Key Points**

- When $g > i$, the cost category is experiencing real cost growth (becoming relatively more expensive over time, even after adjusting for general inflation) — common in healthcare, skilled labor, and certain specialized software licensing categories.
- When $g < i$ (or negative), the cost category is experiencing real cost decline — historically common in computing hardware, storage, and certain manufactured components due to technology and productivity improvements.

### Modeling Category-Specific Escalation in a TCO Framework

```mermaid
flowchart TD
    A[Decompose TCO into
cost categories] --> B[Labor costs
Make option]
    A --> C[Vendor contract costs
Buy option]
    A --> D[Infrastructure/hardware costs]
    A --> E[Software licensing costs]
    B --> F[Apply wage/ECI-based
escalation rate]
    C --> G[Apply contract-specified
escalator or CPI clause]
    D --> H[Apply hardware price
trend, often flat/declining]
    E --> I[Apply vendor-specific
license increase pattern]
    F --> J[Aggregate into nominal
cash flow schedule]
    G --> J
    H --> J
    I --> J
    J --> K[Discount using nominal rate
consistent with real-vs-nominal treatment]
```

### Worked Example — Divergent Escalation Rates in a Make-or-Buy Comparison

**Make option:** Internal team, base annual labor cost $400,000, with wage escalation $g_{labor} = 4\%$ (reflecting merit increases and market wage growth above general inflation).

**Buy option:** Vendor contract, base annual fee $380,000, with contractual CPI-linked escalator $g_{contract} = 2.5\%$ (matching assumed general inflation, per contract terms).

Assume a 5-year horizon and nominal discount rate $r = 8\%$.

**Make option nominal cash flows:**

| Year | Cost | PV Factor (8%) | PV |
| --- | --- | --- | --- |
| 1 | 400,000 × 1.04 = 416,000 | 0.9259 | 385,174 |
| 2 | 400,000 × 1.04² = 432,640 | 0.8573 | 370,943 |
| 3 | 400,000 × 1.04³ = 449,946 | 0.7938 | 357,143 |
| 4 | 400,000 × 1.04⁴ = 467,943 | 0.7350 | 343,938 |
| 5 | 400,000 × 1.04⁵ = 486,661 | 0.6806 | 331,225 |
| **Total** |  |  | **1,788,423** |

**Buy option nominal cash flows:**

| Year | Cost | PV Factor (8%) | PV |
| --- | --- | --- | --- |
| 1 | 380,000 × 1.025 = 389,500 | 0.9259 | 360,635 |
| 2 | 380,000 × 1.025² = 399,238 | 0.8573 | 342,313 |
| 3 | 380,000 × 1.025³ = 409,219 | 0.7938 | 324,878 |
| 4 | 380,000 × 1.025⁴ = 419,450 | 0.7350 | 308,296 |
| 5 | 380,000 × 1.025⁵ = 429,936 | 0.6806 | 292,608 |
| **Total** |  |  | **1,628,730** |

**Output**

$$NPV_{Make} = \$1{,}788{,}423 \qquad NPV_{Buy} = \$1{,}628{,}730$$

Despite Make having a *lower* nominal base cost in year 1 relative to what a naive flat-escalation comparison might suggest ($400,000 vs. $380,000 base), Buy's total discounted cost is approximately **$160,000 lower** over five years, driven substantially by the gap between Make's 4% labor escalation and Buy's 2.5% contractual escalation. A model using a single blanket escalation rate for both options would have materially understated this gap.

**Key Points**

- This example illustrates why category-specific (here, option-specific) escalation modeling can reverse or substantially alter the outcome that a naive single-rate model would produce.
- Labor-intensive Make options are particularly sensitive to wage escalation assumptions, which should be benchmarked against current labor market data for the relevant role types and geography rather than assumed equal to general CPI.

### Handling Escalation Uncertainty

Because escalation assumptions are forward-looking estimates rather than known facts, best practice requires testing sensitivity across a plausible range for each material cost category, not just for the discount rate.

**Key Points**

- A two-way sensitivity table (e.g., labor escalation rate vs. vendor contract escalation rate) can reveal whether the Make-or-Buy ranking is robust or knife-edge sensitive to escalation assumptions.
- For categories with high historical volatility (e.g., energy costs, certain commodity-linked inputs), scenario analysis (low/base/high escalation cases) is often more informative than a single point estimate with a narrow sensitivity band.

### Contractual Escalation Mechanisms in Buy Options

Vendor contracts commonly specify escalation via one of several mechanisms, each requiring different modeling treatment:

| Mechanism | Modeling Treatment |
| --- | --- |
| Fixed percentage annual increase | Straightforward geometric growth, $C_t = C_0(1+g)^t$ |
| CPI-linked (uncapped) | Requires a CPI forecast; cost grows with actual/assumed inflation |
| CPI-linked with cap/floor | Requires modeling the greater/lesser of CPI and cap/floor bounds each period |
| Tiered/step increases | Requires explicit period-by-period schedule rather than a smooth formula |
| Renegotiation at fixed intervals | Requires scenario assumptions for the renegotiated rate, often modeled as a range |

**Key Points**

- Capped or floored CPI-linked contracts require explicit period-by-period evaluation rather than a simple compound growth formula, since the cap/floor can bind in some years and not others depending on the inflation path assumed.
- Renegotiation clauses introduce a distinct layer of uncertainty that is often better handled via scenario analysis (optimistic/base/pessimistic renegotiated terms) than a single deterministic escalation rate.

### Common Pitfalls

- **Applying a single blanket escalation rate to all cost categories**, obscuring materially different cost trajectories between labor-intensive Make options and vendor-contracted Buy options.
- **Ignoring contractual escalation clauses** in a Buy option, treating a "fixed-price" contract as flat when it in fact contains an embedded annual increase.
- **Using outdated or generic inflation forecasts** without checking current published guidance, particularly for long multi-year horizons where cumulative compounding effects of even small rate differences become material.
- **Failing to model caps, floors, or tiered structures explicitly**, instead approximating a complex contractual escalation mechanism with a simple smooth compound growth formula.
- **Not sensitizing escalation assumptions**, presenting a single-point forecast as if future price paths were known with certainty.

### Conclusion

Inflation and price escalation modeling requires disaggregating a Make-or-Buy TCO analysis into its component cost categories and applying escalation assumptions specific to each — general CPI, wage indices, vendor contract terms, and category-specific price trends frequently diverge in ways that materially affect the total cost comparison. Applying a single blended inflation rate across all cost lines, rather than modeling each category's actual expected growth trajectory, is a common source of misleading Make-or-Buy conclusions, particularly given the often-divergent escalation behavior of internal labor costs versus vendor contract terms.

**Related Topics**

- Real vs Nominal Cash Flows
- Discount Rate Selection for Cash Flows of Differing Risk
- Net Present Value (NPV) as Primary Decision Criterion
- Contract Structuring and Vendor Price Escalation Clauses
- Labor Cost Modeling for Internal (Make) Options
- Sensitivity Analysis and Scenario Planning
- Equivalent Annual Cost and Annualized Comparisons