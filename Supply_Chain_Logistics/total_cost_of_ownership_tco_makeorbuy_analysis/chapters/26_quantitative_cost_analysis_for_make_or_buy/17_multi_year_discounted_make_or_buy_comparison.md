## Multi Year Discounted Make or Buy Comparison

### Overview

A multi-year discounted Make-or-Buy comparison extends a single-period cost analysis into a full time-value-of-money framework, comparing the discounted cash flow streams of the "Make" and "Buy" alternatives over an equivalent planning horizon. This approach is necessary whenever the two options have materially different cash flow timing — for example, "Make" requiring a large upfront capital outlay followed by lower ongoing costs, versus "Buy" requiring no upfront investment but higher, ongoing per-unit payments. Comparing raw undiscounted totals in this scenario produces a misleading result, since a dollar spent or saved today is not economically equivalent to a dollar spent or saved in year five.

### Key Points

- The two alternatives must be compared over the same time horizon; if asset lives differ, an equivalent annualized method or a common analysis period must be used to avoid bias.
- All relevant cash flows — capital outlay, operating costs, tax effects, and terminal/salvage value — must be included for both options, not just the "Make" side.
- The comparison should be built on incremental (differential) cash flows between Make and Buy, not on the absolute cost of either option in isolation.
- The discount rate used must reflect the risk profile of the cash flows being discounted, typically the firm's Weighted Average Cost of Capital (WACC) for cash flows of average risk.
- Net Present Value (NPV) of the cost streams (or of the incremental savings stream) is the primary decision metric; the option with the higher NPV of savings (or lower NPV of total cost) is preferred.

### Two Equivalent Modeling Approaches

**Approach 1 — Discount Total Cost of Each Option Separately**

$$PV_{\text{Make}} = CF_{0,\text{Make}} + \sum_{t=1}^{n} \frac{C_{\text{Make},t}}{(1+r)^t} - \frac{S_n}{(1+r)^n}$$



$$PV_{\text{Buy}} = \sum_{t=1}^{n} \frac{C_{\text{Buy},t}}{(1+r)^t}$$

Where $C_{\text{Make},t}$ and $C_{\text{Buy},t}$ are the total cash costs in period $t$ under each option, and $S_n$ is the after-tax terminal salvage value of Make-side equipment.

**Decision Rule:** Choose the option with the lower total present value of cost: if $PV_{\text{Make}} < PV_{\text{Buy}}$, Make is preferred.

**Approach 2 — Discount the Incremental (Differential) Cash Flow**

NPV_{\text{incremental}} = -CF_{0,\text{Make}} + \sum_{t=1}^{n} \frac{(C_{\text{Buy},t} - C_{\text{Make},t})(1-\tau) + \tau D_t}{(1+r)^t} + \frac{S_n(1-\tau) + \tau BV_n}{(1+r)^n}$}

**Decision Rule:** If $NPV_{\text{incremental}} > 0$, the switch from Buy to Make creates value.

Both approaches yield the same decision outcome; Approach 1 is more transparent for presenting total cost comparisons to stakeholders, while Approach 2 directly answers "is this capital investment worthwhile," consistent with standard capital budgeting practice.

### Handling Unequal Asset Lives

If the "Make" option's equipment has a different useful life than the horizon over which "Buy" pricing is being evaluated, a naive NPV comparison over mismatched periods is biased toward whichever option has the longer horizon (since costs late in a distant future are heavily discounted). Two standard corrections exist:

**1. Equivalent Annual Cost (EAC) Method**

$$EAC = \frac{PV_{\text{Make}}}{\text{Annuity Factor}(r, n)} = \frac{PV_{\text{Make}} \times r}{1 - (1+r)^{-n}}$$

Convert both options' total present cost into an equivalent annual cost and compare directly on a per-year basis. This is the preferred method when the Make option's asset would be replaced repeatedly (a replacement chain) over an indefinite horizon.

**2. Least Common Multiple of Lives Method**

Extend the analysis to the least common multiple of both options' useful lives, replicating the shorter-lived option's cash flow cycle as many times as needed, so both alternatives are compared over an identical total horizon.

[Inference] EAC is generally preferred in practice over the least-common-multiple method when the required replication count would be large or when reinvestment assumptions are uncertain, since repeatedly replicating a project cycle assumes identical future cash flows and identical future discount rates, which becomes a stronger and less realistic assumption as the horizon lengthens.

### Worked Example

A firm compares outsourcing a component ("Buy") against installing production equipment ("Make") over a 5-year horizon.

**Buy Option:**

- Cost per unit: $120, escalating 3% annually for supplier price inflation
- Volume: 10,000 units/year (constant)

**Make Option:**

- Equipment cost: $900,000, installed; 5-year straight-line depreciation to $0 book value
- Estimated salvage value at year 5: $100,000
- Variable cash cost per unit: $75, escalating 2% annually
- Fixed annual maintenance/overhead: $40,000/year

**Shared Assumptions:** Tax rate $\tau = 25\%$, discount rate $r = 9\%$

**Step 1 — Annual Buy Cost**

| Year | Buy Price/Unit | Total Buy Cost (10,000 units) |
| --- | --- | --- |
| 1 | $120.00 | $1,200,000 |
| 2 | $123.60 | $1,236,000 |
| 3 | $127.31 | $1,273,080 |
| 4 | $131.13 | $1,311,270 |
| 5 | $135.06 | $1,350,630 |

**Step 2 — Annual Make Cash Cost (pre-tax)**

| Year | Variable Cost/Unit | Variable Total (10,000 units) | + Fixed Overhead | Total Make Cash Cost |
| --- | --- | --- | --- | --- |
| 1 | $75.00 | $750,000 | $40,000 | $790,000 |
| 2 | $76.50 | $765,000 | $40,000 | $805,000 |
| 3 | $78.03 | $780,300 | $40,000 | $820,300 |
| 4 | $79.59 | $795,900 | $40,000 | $835,900 |
| 5 | $81.18 | $811,800 | $40,000 | $851,800 |

**Step 3 — Incremental Pre-Tax Savings and After-Tax Cash Flow**

Annual depreciation: $D = 900{,}000 / 5 = \$180{,}000$/year

$$CF_t = (\text{Buy}_t - \text{Make}_t)(1-\tau) + \tau D$$

| Year | Buy − Make (Pre-Tax Savings) | × (1−0.25) | + Tax Shield (0.25 × 180,000) | Total After-Tax CF |
| --- | --- | --- | --- | --- |
| 1 | 410,000 | 307,500 | 45,000 | 352,500 |
| 2 | 431,000 | 323,250 | 45,000 | 368,250 |
| 3 | 452,780 | 339,585 | 45,000 | 384,585 |
| 4 | 475,370 | 356,527.50 | 45,000 | 401,527.50 |
| 5 | 498,830 | 374,122.50 | 45,000 | 419,122.50 |

**Step 4 — Terminal Value (Year 5)**

Book value at year 5 = $0; salvage = $100,000, fully taxable:

$$CF_5^{\text{terminal}} = 100{,}000 \times (1 - 0.25) = \$75{,}000$$

**Step 5 — Discount and Sum**

| Year | Cash Flow | DF @ 9% | PV |
| --- | --- | --- | --- |
| 0 | -900,000 | 1.0000 | -900,000.00 |
| 1 | 352,500 | 0.9174 | 323,382.57 |
| 2 | 368,250 | 0.8417 | 309,955.28 |
| 3 | 384,585 | 0.7722 | 296,948.29 |
| 4 | 401,527.50 | 0.7084 | 284,402.28 |
| 5 | 419,122.50 + 75,000 = 494,122.50 | 0.6499 | 321,140.20 |

$$NPV_{\text{incremental}} \approx -900{,}000 + 323{,}382.57 + 309{,}955.28 + 296{,}948.29 + 284{,}402.28 + 321{,}140.20 \approx \$635{,}828.62$$

Since $NPV_{\text{incremental}} > 0$, the discounted multi-year analysis favors "Make" over "Buy" at the assumed volume, escalation rates, and discount rate.

### Sensitivity Considerations

- **Discount rate sensitivity:** A higher WACC compresses the present value of future Make-side savings relative to the immediate capital outlay, which can flip the decision toward "Buy." Sensitivity tables or a break-even discount rate (equivalent to solving for IRR) should be reported alongside the base-case NPV.
- **Price escalation assumptions:** The relative escalation rates assumed for Buy pricing versus Make's input costs (labor, materials) materially affect long-horizon results; these should be grounded in historical supplier price trends and internal cost inflation data rather than assumed arbitrarily.
- **Volume forecast risk:** Since Buy cost scales linearly with volume while Make cost includes a fixed overhead component, the NPV differential is sensitive to demand forecast accuracy; a downside volume scenario should be modeled explicitly.
- **Currency and financing considerations:** If capital equipment is financed rather than purchased outright, financing cash flows (interest, principal) must be reconciled with the discount rate used, to avoid double-counting the cost of capital.

### Multi-Year Comparison Workflow

```mermaid
flowchart TD
    A[Define common analysis horizon] --> B[Project annual Buy cost stream with escalation]
    B --> C[Project annual Make cash cost stream: labor, materials, overhead]
    C --> D[Apply depreciation schedule and tax shield to Make option]
    D --> E[Calculate incremental after-tax cash flow per year]
    E --> F[Add terminal/salvage value in final year]
    F --> G[Discount all incremental cash flows at WACC]
    G --> H[Sum to NPV of incremental cash flow]
    H --> I{NPV positive?}
    I -->|Yes| J[Favor Make over full horizon]
    I -->|No| K[Favor Buy over full horizon]
    J --> L[Test sensitivity: discount rate, escalation, volume]
    K --> L
```

### Discounted Cash Flow Comparison (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" font-family="sans-serif">Cumulative Discounted Cash Flow: Make vs Buy (svg_diagram)</text>
<line x1="60" y1="300" x2="600" y2="300" stroke="black" stroke-width="1.5" />
<line x1="60" y1="300" x2="60" y2="50" stroke="black" stroke-width="1.5" />
<text x="330" y="330" text-anchor="middle" font-size="12" font-family="sans-serif">Year</text>
<text x="25" y="175" text-anchor="middle" font-size="12" font-family="sans-serif" transform="rotate(-90 25,175)">Cumulative PV ($)</text>
<line x1="60" y1="230" x2="600" y2="230" stroke="#999" stroke-width="1" stroke-dasharray="4,4" />
<text x="65" y="225" font-size="10" fill="#666" font-family="sans-serif">Break-even (0)</text>
<path d="M 60,290 L 160,150 L 260,120 L 360,100 L 460,85 L 560,70" fill="none" stroke="#2166ac" stroke-width="2.5" />
<circle cx="160" cy="150" r="4" fill="#2166ac" />
<text x="170" y="145" font-size="11" fill="#2166ac" font-family="sans-serif">Cumulative PV crosses zero (~Yr 2)</text>
<text x="65" y="70" font-size="11" fill="#2166ac" font-family="sans-serif">Make (incremental)</text>
<line x1="60" y1="230" x2="600" y2="230" stroke="#2166ac" stroke-width="0" />
</svg>

### Common Pitfalls

- **Comparing undiscounted totals:** Summing raw cash flows across years without discounting overstates the attractiveness of options with costs concentrated in later years and understates options requiring large upfront investment, even when the upfront option is genuinely superior on a time-value basis.
- **Mismatched time horizons:** Comparing a 5-year Make equipment life against an indefinite Buy arrangement without applying EAC or a common horizon method introduces a structural bias.
- **Inconsistent discount rates across options:** Applying a different discount rate to Make versus Buy cash flows (e.g., a lower rate for Buy because it is "less risky") without an explicit risk-based justification undermines the comparability of the analysis.
- **Neglecting escalation/inflation differentials:** Treating both Buy pricing and Make input costs as flat over a multi-year horizon can be materially inaccurate; supplier pricing and internal input costs often escalate at different rates.
- **Omitting terminal value:** Failing to capture the salvage value or opportunity cost of equipment disposal at the end of the horizon understates the true return of the Make option.

**Related Topics**

- Equivalent Annual Cost (EAC) for Unequal Asset Life Comparisons
- Weighted Average Cost of Capital (WACC) Estimation for Project Discount Rates
- Sensitivity and Scenario Analysis in Make-or-Buy Financial Models
- Break-Even Discount Rate and Internal Rate of Return (IRR) Interpretation
- Inflation and Escalation Modeling in Long-Horizon Cost Projections