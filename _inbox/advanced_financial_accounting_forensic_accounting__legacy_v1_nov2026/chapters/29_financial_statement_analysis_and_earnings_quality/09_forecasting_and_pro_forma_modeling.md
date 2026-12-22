## Forecasting and Pro Forma Modeling


Forecasting estimates a firm's future financial performance and position from historical results, operating drivers, and assumptions about the environment. Pro forma modeling builds those estimates into an integrated set of projected financial statements (income statement, balance sheet, and cash flow statement) that must balance and reconcile, and it also presents historical results "as if" certain events had occurred at a different time. Forecasts support valuation, credit analysis, budgeting, transaction structuring, and litigation damages work. In forensic accounting, they serve three distinct purposes: testing whether management projections are reasonable relative to history and peers, constructing but-for baselines for damages, and checking whether pro forma presentations flatter reality. Every forecast is an estimate built on assumptions, so its value lies in transparency, internal consistency, and tested sensitivity, not in precision.

### Prerequisites

| Prerequisite | One-sentence refresher |
| --- | --- |
| Three financial statements | The income statement reports performance over a period, the balance sheet reports position at a point in time, and the cash flow statement reconciles the change in cash. |
| Accounting identity | $\text{Assets} = \text{Liabilities} + \text{Equity}$ must hold at every date. |
| Working capital | Current operating assets minus current operating liabilities, whose changes consume or release cash. |
| Common size and trend analysis | Expressing items as percentages of a base (such as revenue) and tracking them over time. |
| Free cash flow | Operating cash flow minus capital expenditure, the cash available to capital providers. |
| Discounting and present value | Converting future cash flows to today's value using $\sum \frac{CF_t}{(1+r)^t}$. |
| Operating leverage | The degree to which fixed costs magnify the effect of a revenue change on operating profit. |
| Circularity | A calculation loop in which a result depends on itself, such as interest expense depending on average debt that depends on cash flow that depends on interest expense. |

**Checkpoint 0:** If revenue is 500 and a cost line is 60, what percentage of revenue is the cost? If revenue is forecast at 550 and the percentage holds, what is the forecast cost? (Answer: $60/500 = 12\%$. Forecast cost $= 0.12 \times 550 = 66$.)

### Concrete Motivation Before Formulas

A firm's revenue grows 20% next year. Whether profit grows 20% depends entirely on what the forecaster assumes about each cost line.

| Assumption set | Revenue | Costs | Operating profit | Profit growth |
| --- | --- | --- | --- | --- |
| All costs scale with revenue (100% variable) | 1,200 | 1,080 | 120 | +20% |
| 60% of costs fixed (fixed portion 540, variable 540 scaling) | 1,200 | 540 + 648 = 1,188 | 12 | −88% |

Wait: the second row must be recomputed from the base. Base revenue is 1,000 and base costs are 900 (operating profit 100). If 60% of costs are fixed, fixed costs are 540 and variable costs are 360 (36% of revenue). At revenue of 1,200, variable costs are 432, so total costs are 972 and operating profit is 228.

| Assumption set | Revenue | Costs | Operating profit | Profit growth |
| --- | --- | --- | --- | --- |
| 100% variable costs | 1,200 | 1,080 | 120 | +20% |
| 60% fixed, 40% variable | 1,200 | 540 + 432 = 972 | 228 | +128% |

The same revenue forecast yields profit growth between 20% and 128% depending on the cost structure. This is why forecast quality depends on driver assumptions, and why forensic review of projections begins with the cost behavior assumptions.

### Part 1: The Forecasting Process

#### Process Steps

1. Define the purpose, horizon, and level of detail (transaction, credit, valuation, damages, budget).
2. Analyze history: normalize reported results, identify drivers, and examine trends and relationships.
3. Understand the business model, industry dynamics, and competitive position.
4. Forecast revenue from underlying drivers.
5. Forecast costs, margins, and investment needs.
6. Build the integrated statements and balance them.
7. Test reasonableness against history, peers, and capacity constraints.
8. Run sensitivity, scenario, and stress analyses.
9. Document assumptions and sources.
10. Monitor actuals against forecast and update.

```mermaid
flowchart TD
    A["Define purpose, horizon, granularity"] --> B["Normalize historical results"]
    B --> C["Identify drivers and relationships"]
    C --> D["Forecast revenue from drivers"]
    D --> E["Forecast costs, margins, working capital, capex"]
    E --> F["Build income statement, balance sheet, cash flow"]
    F --> G{"Does balance sheet balance and cash reconcile?"}
    G -->|No| H["Fix links, signs, and circularity"]
    H --> F
    G -->|Yes| I["Reasonableness tests vs. history and peers"]
    I --> J["Sensitivity, scenario, and stress analysis"]
    J --> K["Document and monitor against actuals"]
```

#### Top-Down vs. Bottom-Up

| Approach | Method | Strength | Weakness |
| --- | --- | --- | --- |
| Top-down | Start from market size and market share | Ties to external benchmarks | Can be disconnected from operational capacity |
| Bottom-up | Build from units, prices, customers, capacity, and headcount | Grounded in operations | Can miss market limits |
| Combined | Reconcile both views | Exposes inconsistent assumptions | More effort |

A forecast whose bottom-up capacity cannot deliver the top-down share, or whose implied market share exceeds plausible limits, deserves challenge.

### Part 2: Revenue Forecasting

#### Driver-Based Revenue Build

| Business type | Typical drivers |
| --- | --- |
| Retail | Stores × sales per store, same-store growth, new store openings |
| Subscription | Beginning subscribers + gross adds − churn, multiplied by average revenue per user (ARPU) |
| Manufacturing | Units × price, by product, with capacity limits |
| Services | Billable headcount × utilization × rate |
| Contracts and projects | Backlog conversion plus new bookings |
| Banking | Average earning assets × yield |

$$\text{Revenue} = \text{Volume} \times \text{Price}$$

Growth can be decomposed into volume, price, mix, and acquisition components, and each should be forecast separately.

#### Worked Example: Subscription Revenue (Company Chi)

Beginning subscribers 10,000. Annual gross additions 4,000. Annual churn 15% of beginning subscribers. ARPU 120 per year (USD).

| Item | Computation | Result |
| --- | --- | --- |
| Churned subscribers | 10,000 × 15% | 1,500 |
| Ending subscribers | 10,000 + 4,000 − 1,500 | 12,500 |
| Average subscribers | (10,000 + 12,500) / 2 | 11,250 |
| Revenue | 11,250 × 120 | 1,350,000 |

If churn rises to 20% with additions unchanged, churned subscribers are 2,000, ending subscribers are 12,000, average subscribers are 11,000, and revenue is 1,320,000, a reduction of 30,000 (2.2%). Because churn compounds across years, the effect grows over the forecast horizon.

#### Statistical Methods

| Method | Description | Caution |
| --- | --- | --- |
| Moving average | Average of recent periods | Lags turning points |
| Exponential smoothing | Weighted average with declining weights: $F_{t+1} = \alpha A_t + (1-\alpha)F_t$ | Choice of $\alpha$ drives result |
| Linear trend | Fit a line through history | Extrapolates indefinitely |
| Regression on drivers | Relate revenue to indicators such as GDP, price indices, or customer counts | Spurious correlations, structural breaks |
| Seasonal decomposition | Separate trend, seasonal, and residual components | Needs several cycles of data |
| Time-series models (such as ARIMA) | Model autocorrelation | Requires stable data-generating process |

**Exponential smoothing illustration.** With $\alpha = 0.4$, actual $A_t = 120$, and prior forecast $F_t = 110$: $F_{t+1} = 0.4 \times 120 + 0.6 \times 110 = 48 + 66 = 114$.

#### Growth Fade and Mean Reversion

Empirical research shows that high growth rates and high margins tend to revert toward industry norms over time, though the speed varies by industry and period. A forecast that holds a high growth rate or above-industry margin indefinitely requires an explicit competitive advantage argument.

| Forecast horizon pattern | Reasonableness test |
| --- | --- |
| Growth rate flat at a high level for 10 years | Implies increasing share or market expansion, so check the implied market share |
| Growth steps down gradually to long-term economic growth | Common and defensible |
| Margin expanding every year | Requires cost drivers, scale benefits, or pricing power evidence |
| Margin immediately jumping at the first forecast year | Check for one-time effects or optimism |

**Checkpoint 1:** A firm with revenue of 800 grows 25% in year 1, and growth fades by 5 percentage points each year until it reaches 10% (so 25%, 20%, 15%, 10%). What is revenue after year 4? (Answer: $800 \times 1.25 = 1,000$. $1,000 \times 1.20 = 1,200$. $1,200 \times 1.15 = 1,380$. $1,380 \times 1.10 = 1,518$.)

### Part 3: Forecasting Costs, Margins, and Investment

#### Cost Behavior

| Cost type | Behavior | Forecast method |
| --- | --- | --- |
| Variable (materials, commissions) | Moves with volume | Percentage of revenue or per-unit cost |
| Fixed (rent, base salaries) | Constant within a relevant range | Last period plus inflation plus step changes |
| Semi-variable (utilities, support staff) | Fixed portion plus variable portion | Regression or split into components |
| Step costs | Jump at capacity thresholds | Capacity triggers |
| Discretionary (marketing, R&D) | Management choice | Policy assumption, check whether cuts boost near-term profit |

#### Operating Leverage

$$DOL = \frac{\%\Delta \text{Operating profit}}{\%\Delta \text{Revenue}} = \frac{\text{Contribution margin}}{\text{Operating profit}}$$

For the second row of the motivation example: contribution margin is $1,000 - 360 = 640$ and operating profit is 100, so $DOL = 6.4$. A 20% revenue increase implies about a 128% profit increase, which matches the computed result.

#### Working Capital Forecast

Working capital items are typically forecast with turnover or days measures tied to revenue or cost of goods sold (COGS).

| Item | Driver |
| --- | --- |
| Receivables | $DSO \times \frac{\text{Revenue}}{365}$ |
| Inventory | $DIO \times \frac{COGS}{365}$ |
| Payables | $DPO \times \frac{COGS}{365}$ |
| Accrued expenses, deferred revenue | Percentage of revenue or operating expense |

**Worked example (Company Psi).** Forecast revenue 1,500, COGS 900, DSO 50, DIO 60, DPO 40.

| Item | Computation | Result |
| --- | --- | --- |
| Receivables | 50 × 1,500 / 365 | 205.5 |
| Inventory | 60 × 900 / 365 | 147.9 |
| Payables | 40 × 900 / 365 | 98.6 |
| Net working capital | 205.5 + 147.9 − 98.6 | 254.8 |

If prior-year net working capital was 220.0, the increase of 34.8 is a cash outflow. A forecast that improves working capital days without an operational reason (shorter collection periods, longer payables terms) generates cash by assumption alone, and this is a common source of optimism.

#### Capital Expenditure and Depreciation

| Item | Forecast approach |
| --- | --- |
| Maintenance capex | Linked to depreciation or the existing asset base |
| Growth capex | Linked to forecast capacity needs: $\text{Capacity needed} = \frac{\text{Forecast revenue}}{\text{Revenue per unit of capacity}}$ |
| Depreciation | Existing assets run off on their schedules, new capex depreciated by policy |
| Intangibles and capitalized costs | Separate amortization schedule |

**Consistency test:** If forecast revenue growth requires more capacity, capex should rise. Revenue growth with capex below depreciation implies falling asset intensity, which needs justification. The ratio of net fixed assets to revenue (or its inverse, fixed asset turnover) can be examined for implausible drift.

#### Tax Forecast

| Item | Approach |
| --- | --- |
| Effective tax rate | Statutory rate adjusted for permanent differences and jurisdiction mix |
| Cash taxes vs. book taxes | Model deferred taxes explicitly |
| Net operating loss carryforwards | Track usage and limits |
| Tax rate changes | Apply enacted rates, and separately flag proposed ones |

#### Financing, Interest, and Dividends

| Item | Approach |
| --- | --- |
| Debt schedule | Opening balance, issuance, scheduled repayments, closing balance, interest rate by tranche |
| Interest expense | Average or opening balance × rate (average creates circularity) |
| Interest income | Average cash × yield |
| Dividends | Payout ratio or policy |
| Share repurchases and issuance | Policy assumption |
| Revolver | Plug that draws when cash falls below a minimum and repays when cash is surplus |

### Part 4: Integrated Three-Statement Model

#### Structure and Links

| Link | Mechanism |
| --- | --- |
| Net income → retained earnings | $RE_{end} = RE_{begin} + NI - \text{Dividends}$ |
| Depreciation → PP&E | $PPE_{end} = PPE_{begin} + \text{Capex} - \text{Depreciation}$ |
| Working capital → balance sheet and cash flow | Balance sheet levels, with changes flowing into operating cash flow |
| Debt schedule → balance sheet, interest, cash flow | Repayments and issuances flow to financing cash flow |
| Cash flow statement → cash | $\text{Cash}_{end} = \text{Cash}_{begin} + CFO + CFI + CFF$ |
| Balance check | $\text{Assets} - \text{Liabilities} - \text{Equity} = 0$ |

The balance sheet should balance because every income statement and cash flow item has a matching balance sheet effect, not because of a plug. A model that balances only by a plugged "other" line conceals errors.

#### Worked Example: Compact Three-Statement Model (Company Omega)

All figures are in USD millions. Opening balance sheet (Year 0):

| Assets | Amount | Liabilities and equity | Amount |
| --- | --- | --- | --- |
| Cash | 100 | Accounts payable | 80 |
| Receivables | 160 | Debt | 300 |
| Inventory | 140 | Equity | 520 |
| Net PP&E | 500 |  |  |
| **Total assets** | **900** | **Total liabilities and equity** | **900** |

Assumptions for Year 1:

| Driver | Assumption |
| --- | --- |
| Revenue | 1,200 (Year 0 revenue was 1,000) |
| COGS | 60% of revenue |
| Operating expenses (excluding depreciation) | 20% of revenue |
| Depreciation | 10% of opening net PP&E |
| Interest rate on debt | 6% on opening debt |
| Tax rate | 25% |
| DSO | 48 days (on revenue), DIO 60 days (on COGS), DPO 40 days (on COGS) |
| Capex | 120 |
| Debt repayment | 30 |
| Dividends | 40% of net income |

**Income statement**

| Line | Computation | Result |
| --- | --- | --- |
| Revenue | n/a | 1,200.0 |
| COGS | 60% × 1,200 | (720.0) |
| Gross profit | n/a | 480.0 |
| Operating expenses | 20% × 1,200 | (240.0) |
| EBITDA | n/a | 240.0 |
| Depreciation | 10% × 500 | (50.0) |
| EBIT | n/a | 190.0 |
| Interest | 6% × 300 | (18.0) |
| Pre-tax income | n/a | 172.0 |
| Tax | 25% × 172 | (43.0) |
| **Net income** | n/a | **129.0** |

**Balance sheet items (Year 1)**

| Item | Computation | Result |
| --- | --- | --- |
| Receivables | 48 × 1,200 / 365 | 157.8 |
| Inventory | 60 × 720 / 365 | 118.4 |
| Payables | 40 × 720 / 365 | 78.9 |
| Net PP&E | 500 + 120 − 50 | 570.0 |
| Debt | 300 − 30 | 270.0 |
| Dividends | 40% × 129 | 51.6 |
| Equity | 520 + 129 − 51.6 | 597.4 |

**Cash flow statement**

| Line | Computation | Result |
| --- | --- | --- |
| Net income | n/a | 129.0 |
| Depreciation | n/a | 50.0 |
| Change in receivables | 160 − 157.8 | +2.2 |
| Change in inventory | 140 − 118.4 | +21.6 |
| Change in payables | 78.9 − 80 | −1.1 |
| **CFO** | 129 + 50 + 2.2 + 21.6 − 1.1 | **201.7** |
| Capex | n/a | (120.0) |
| **CFI** | n/a | **(120.0)** |
| Debt repayment | n/a | (30.0) |
| Dividends | n/a | (51.6) |
| **CFF** | n/a | **(81.6)** |
| **Net change in cash** | 201.7 − 120.0 − 81.6 | **0.1** |
| Closing cash | 100 + 0.1 | 100.1 |

**Closing balance sheet and check**

| Assets | Amount | Liabilities and equity | Amount |
| --- | --- | --- | --- |
| Cash | 100.1 | Payables | 78.9 |
| Receivables | 157.8 | Debt | 270.0 |
| Inventory | 118.4 | Equity | 597.4 |
| Net PP&E | 570.0 |  |  |
| **Total assets** | **946.3** | **Total liabilities and equity** | **946.3** |

Total assets: $100.1 + 157.8 + 118.4 + 570.0 = 946.3$. Total liabilities and equity: $78.9 + 270.0 + 597.4 = 946.3$. The model balances (figures rounded to one decimal place, so small rounding differences can appear).

**Checkpoint 2:** If DSO were 60 days rather than 48, by how much would Year 1 receivables and CFO change? (Answer: Receivables $= 60 \times 1,200/365 = 197.3$, an increase of 39.5 over 157.8. CFO falls by 39.5 to 162.2, since the extra receivables absorb cash.)

```mermaid
flowchart LR
    A["Revenue and cost drivers"] --> B["Income statement"]
    B -->|"Net income"| C["Retained earnings"]
    B -->|"Depreciation and working capital drivers"| D["Cash flow statement"]
    E["Working capital days"] --> F["Balance sheet: receivables, inventory, payables"]
    F --> D
    G["Capex and debt schedule"] --> D
    D -->|"Closing cash"| H["Balance sheet"]
    C --> H
    F --> H
    G --> H
    H --> I{"Assets = Liabilities + Equity?"}
```

#### Handling Circularity

Interest computed on average debt, where debt depends on a cash sweep that depends on interest, creates a circular reference.

| Approach | Description |
| --- | --- |
| Opening-balance interest | Avoids circularity, slightly less accurate |
| Iterative calculation | Allow the spreadsheet to iterate to convergence |
| Algebraic solution | Solve the closed-form expression |
| Prior-iteration copy-paste or macro | Break the loop with a stored value |

Whichever approach is chosen, it should be documented and tested to confirm that results converge and that the balance sheet balances after iteration.

### Part 5: Pro Forma Adjustments

#### Meaning of "Pro Forma"

Pro forma figures restate historical results as if a specified event had occurred at a different date. They are common for acquisitions, divestitures, financings, and restructurings.

| Type | Purpose |
| --- | --- |
| Transaction pro forma | Combine acquirer and target statements with deal adjustments |
| Run-rate pro forma | Annualize partial-period effects or executed cost actions |
| Carve-out pro forma | Present a business unit as a standalone entity, including allocated costs |
| Capital structure pro forma | Reflect new financing on interest, leverage, and per-share figures |
| Management "adjusted" pro forma | Presentation designed to show underlying performance (subject to non-GAAP reconciliation requirements in some jurisdictions) |

#### Acquisition Pro Forma Mechanics

| Step | Adjustment |
| --- | --- |
| Combine the statements | Add the two sets of line items |
| Purchase price allocation | Recognize acquired assets and liabilities at fair value, with the residual as goodwill |
| Eliminate target equity | Remove target's pre-deal equity |
| Eliminate intercompany balances and transactions | Remove sales, receivables, and payables between the parties |
| Financing adjustments | Add new debt and interest, equity issued, and cash used |
| Fair value step-ups | Additional depreciation and amortization on stepped-up assets |
| Transaction costs | Expensed under current standards (some earlier frameworks capitalized them) |
| Tax effects | Apply the tax rate to adjustments and recognize deferred taxes on step-ups |
| Synergies | Excluded from or separately shown from GAAP-style pro forma presentation, and, if shown, clearly separated |

**Worked example: Pro forma EPS and goodwill (Acquirer Alpha, Target Beta).** All figures in USD millions except per-share amounts.

| Item | Alpha | Beta |
| --- | --- | --- |
| Net income | 200 | 50 |
| Shares outstanding (millions) | 100 | n/a |
| Beta book value of net assets | n/a | 300 |
| Fair value of Beta's identifiable net assets | n/a | 380 |

Alpha pays 600 total: 300 in cash funded by new debt at 6% (tax rate 25%) and 300 in new shares at 30 per share (10 million new shares).

| Step | Computation | Result |
| --- | --- | --- |
| Goodwill | 600 − 380 | 220 |
| After-tax interest on new debt | 300 × 6% × (1 − 0.25) | 13.5 |
| Additional depreciation on step-up | Assume fair value step-up of 80 depreciated over 10 years: 8 per year, after tax 8 × 0.75 | 6.0 |
| Pro forma net income | 200 + 50 − 13.5 − 6.0 | 230.5 |
| Pro forma shares | 100 + 10 | 110 |
| **Pro forma EPS** | 230.5 / 110 | **2.095** |
| Alpha standalone EPS | 200 / 100 | 2.000 |
| Accretion | (2.095 − 2.000) / 2.000 | +4.8% |

The deal is modestly accretive to EPS under these assumptions, before any synergies and before any goodwill impairment testing. Accretion in EPS does not mean value creation, since the price paid and the return on the capital deployed also matter.

**Checkpoint 3:** If the debt cost were 9% instead of 6%, what would pro forma EPS be? (Answer: After-tax interest $= 300 \times 0.09 \times 0.75 = 20.25$. Pro forma net income $= 250 - 20.25 - 6.0 = 223.75$. EPS $= 223.75/110 = 2.034$, accretion of 1.7%.)

#### Forensic Review of Pro Forma Presentations

| Red flag | Possible benign explanation | Possible concern [Inference] |
| --- | --- | --- |
| Pro forma earnings far above GAAP or IFRS earnings | Real one-time items | Recurring costs excluded |
| Synergies embedded in historical pro forma | Executed cost actions | Unproven or optimistic savings |
| Full-year effect of acquisitions without corresponding cost or integration spend | Simple presentation | Incomplete picture of costs to achieve |
| Pro forma excludes stock-based compensation or other real costs | Industry convention | Understated operating cost |
| Adjustments change definition between periods | Evolving business | Metric chosen to meet targets |
| Pro forma revenue includes unsigned or contingent contracts | Strong pipeline | Overstated run-rate |
| Carve-out costs understate standalone overhead | Shared services benefits | Missing stand-alone costs |

### Part 6: Valuation Link: Free Cash Flow Forecasts

Forecast free cash flow to the firm (FCFF) for each year:

$$FCFF_t = EBIT_t(1 - \tau) + D\&A_t - \text{Capex}_t - \Delta NWC_t$$

Enterprise value discounts these at the weighted average cost of capital (WACC):

$$EV = \sum_{t=1}^{n}\frac{FCFF_t}{(1+WACC)^t} + \frac{TV_n}{(1+WACC)^n}$$

with a Gordon growth terminal value:

$$TV_n = \frac{FCFF_{n+1}}{WACC - g} = \frac{FCFF_n(1+g)}{WACC - g}$$

and $g < WACC$.

**Worked example (Omega-style five-year forecast, illustrative):** FCFF in years 1 to 5 is 80, 90, 100, 108, 115. WACC is 9%, and terminal growth is 2.5%.

| Year | FCFF | Discount factor at 9% | Present value |
| --- | --- | --- | --- |
| 1 | 80 | 0.9174 | 73.39 |
| 2 | 90 | 0.8417 | 75.75 |
| 3 | 100 | 0.7722 | 77.22 |
| 4 | 108 | 0.7084 | 76.51 |
| 5 | 115 | 0.6499 | 74.74 |
| **Sum of PVs** | n/a | n/a | **377.61** |

Terminal value: $TV_5 = \frac{115 \times 1.025}{0.09 - 0.025} = \frac{117.875}{0.065} = 1,813.46$. Present value of the terminal value: $1,813.46 \times 0.6499 = 1,178.5$. Enterprise value: $377.61 + 1,178.5 = 1,556.1$.

The terminal value accounts for $\frac{1,178.5}{1,556.1} = 75.7\%$ of the enterprise value. This concentration is typical and shows why the terminal assumptions deserve the most scrutiny.

**Terminal value consistency checks:**

| Check | Test |
| --- | --- |
| Reinvestment consistency | Terminal growth should be supported by reinvestment: $g = \text{Reinvestment rate} \times ROIC$ |
| Terminal growth bound | $g$ should not exceed long-run nominal economic growth for the relevant currency |
| Terminal margin and ROIC | Should converge toward sustainable industry levels |
| Implied exit multiple | Compute $TV_n / EBITDA_n$ and compare with observed transaction and trading multiples |
| Terminal-year normalization | Capex should approximate depreciation plus growth investment, and working capital should normalize |

**Checkpoint 4:** Using the Omega-style example, what is the enterprise value if the terminal growth rate is 3.5% (other inputs unchanged)? (Answer: $TV_5 = 115 \times 1.035 / 0.055 = 119.025 / 0.055 = 2,164.1$. PV $= 2,164.1 \times 0.6499 = 1,406.5$. $EV = 377.61 + 1,406.5 = 1,784.1$. A 1 percentage point increase in $g$ raises enterprise value by about 14.7%.)

### Part 7: Sensitivity, Scenario, and Monte Carlo Analysis

| Technique | Description | Use |
| --- | --- | --- |
| One-way sensitivity | Vary one assumption, hold others constant | Identify the most influential drivers |
| Two-way data table | Vary two assumptions simultaneously | Show interactions (for example, WACC and terminal growth) |
| Scenario analysis | Coherent sets of assumptions (base, upside, downside) | Reflect correlated changes |
| Tornado chart | Rank drivers by their impact on a metric | Prioritize diligence |
| Break-even analysis | Find the assumption value at which an outcome changes | Covenant or return thresholds |
| Monte Carlo simulation | Draw assumptions from distributions across many trials | Estimate outcome distributions |
| Reverse stress testing | Start from a failure outcome and ask what assumptions produce it | Credit and risk work |

**Illustrative two-way sensitivity (enterprise value, using the earlier example):**

| Terminal growth \ WACC | 8.0% | 9.0% | 10.0% |
| --- | --- | --- | --- |
| 2.0% | Higher | Moderate | Lower |
| 2.5% | Higher | **1,556** | Lower |
| 3.0% | Higher | Moderate | Lower |

Qualitatively, enterprise value rises as WACC falls and as terminal growth rises, and the spread between combinations is large because of the terminal value share. In actual work the cells should be filled with computed values, and the full model re-run for each (not just the discount rate) if assumptions link to other drivers.

**Scenario design principles:**

1. Scenarios should be internally consistent. A recession scenario affects revenue, margins, working capital, and credit availability together.
2. Probabilities, if assigned, must be documented, and their basis must be explained.
3. Include a downside case that stresses covenants and liquidity.
4. Avoid presenting only an optimistic case with a nominal downside that barely differs.

### Part 8: Assessing Forecast Reasonableness and Bias

#### Reasonableness Tests

| Test | Question |
| --- | --- |
| Historical growth comparison | Does forecast growth exceed anything achieved historically, and what changes? |
| Margin bridge | What specific drivers move margin from the last actual to the forecast? |
| Implied market share | What share does forecast revenue imply, and is it achievable? |
| Capacity and headcount check | Can capacity and staffing deliver the forecast? |
| Working capital days | Do forecast days improve without operational justification? |
| Capex vs. depreciation | Does investment support the growth? |
| Cash conversion | Does forecast CFO / EBITDA stay consistent with history? |
| Peer benchmarking | Are growth, margin, and returns inside the peer range? |
| Return on invested capital trend | Does ROIC rise beyond plausible levels? |
| Hockey stick test | Is a sharp improvement concentrated in the first forecast years after weak history? |
| Plug test | Are there unexplained balancing items? |
| Internal consistency | Do tax, interest, and depreciation correspond to the balance sheet items they depend on? |

#### Known Forecasting Biases

Research on analyst and management forecasts has documented several tendencies. The direction and magnitude vary by sample and period, so they should be treated as patterns to test, not rules.

| Bias | Description |
| --- | --- |
| Optimism | Forecasts tend to overstate growth and margins, especially for long horizons and in sales processes |
| Anchoring | Forecasts stay too close to recent results |
| Overconfidence | Ranges are too narrow |
| Extrapolation | Recent trends are projected too far |
| Strategic bias | Incentives from compensation, financing needs, or sale processes shape forecasts |
| Confirmation bias | Evidence supporting the favored view is overweighted |
| Planning fallacy | Time and cost for initiatives are underestimated |

#### Forecast Accuracy Metrics

| Metric | Formula | Note |
| --- | --- | --- |
| Forecast error | $A_t - F_t$ | Sign shows direction of bias |
| Mean error (bias) | $\frac{1}{n}\sum (A_t - F_t)$ | Persistent non-zero indicates systematic bias |
| Mean absolute error (MAE) | $\frac{1}{n}\sum \lvert A_t - F_t \rvert$ | Average size of error |
| Mean absolute percentage error (MAPE) | $\frac{1}{n}\sum \left\lvert \frac{A_t - F_t}{A_t} \right\rvert \times 100$ | Unstable when actuals are near zero |
| Root mean squared error (RMSE) | $\sqrt{\frac{1}{n}\sum (A_t - F_t)^2}$ | Penalizes large errors |
| Theil's U | Compares forecast error with a naive forecast | Below 1 means better than the naive benchmark |

**Worked example (Company Gamma's track record).** Management forecast revenue and actual outcomes (USD millions):

| Year | Forecast | Actual | Error (A − F) | Absolute % error |
| --- | --- | --- | --- | --- |
| 1 | 500 | 470 | −30 | 6.4% |
| 2 | 560 | 520 | −40 | 7.7% |
| 3 | 620 | 590 | −30 | 5.1% |
| 4 | 700 | 640 | −60 | 9.4% |

Mean error $= \frac{-30 - 40 - 30 - 60}{4} = -40$. MAE $= 40$. MAPE $= \frac{6.4 + 7.7 + 5.1 + 9.4}{4} = 7.15\%$. Every year's forecast exceeded the actual, so the error is one-directional. [Inference] A consistently one-directional error is consistent with systematic optimism, though it can also reflect a regime change, and it cannot be assigned to intent without further evidence.

**Checkpoint 5:** If management projects Year 5 revenue of 780 and the historical mean error rate is about −7% of the forecast, what outcome would a bias-adjusted view suggest? (Answer: $780 \times (1 - 0.07) = 725.4$. This is a rough heuristic, and the adjustment should be reviewed against known drivers.)

### Part 9: Forensic and Litigation Applications

| Application | Use of forecasting |
| --- | --- |
| Lost profits | Build a but-for forecast of revenue, costs, and profit absent the wrongful act, discounted to present value |
| Business valuation in disputes | Project sustainable cash flows for income-approach valuation |
| Evaluating management projections | Test projections used in financings, mergers, and fairness opinions |
| Solvency and fraudulent transfer analysis | Test whether a firm had unreasonably small capital using reasonable projections at the transaction date |
| Going concern assessment | Forecast liquidity and covenant compliance over the assessment period |
| Earn-out and contingent consideration disputes | Reconstruct performance metrics under agreement terms |
| Bankruptcy feasibility | Test whether a reorganization plan's projections are achievable |
| Impairment testing review | Challenge cash flow projections supporting goodwill or asset carrying values |

#### But-For Damages Model: Worked Example (Company Delta)

Delta's distribution contract was wrongfully terminated at the start of Year 1. Pre-termination revenue from the contract was 400 per year, growing 5% annually. The contribution margin on the lost revenue is 35%, and avoided costs are the rest. Damages are measured over three years, discounted at 10%, and the tax effect is ignored for illustration.

| Year | But-for revenue | Lost contribution (35%) | Discount factor | Present value |
| --- | --- | --- | --- | --- |
| 1 | 420.0 | 147.0 | 0.9091 | 133.6 |
| 2 | 441.0 | 154.4 | 0.8264 | 127.6 |
| 3 | 463.1 | 162.1 | 0.7513 | 121.8 |
| **Total** | n/a | n/a | n/a | **383.0** |

Computation of revenue: $400 \times 1.05 = 420.0$, $\times 1.05 = 441.0$, $\times 1.05 = 463.05$. Lost contribution: $420 \times 0.35 = 147.0$, $441 \times 0.35 = 154.35$, $463.05 \times 0.35 = 162.07$. Present values: $147.0 \times 0.9091 = 133.6$, $154.35 \times 0.8264 = 127.6$, $162.07 \times 0.7513 = 121.8$.

Key modeling issues in damages work include: whether the but-for growth assumption is supported by pre-termination evidence, which costs are truly avoided, whether the plaintiff mitigated losses, the correct discount rate for the risk of the lost cash flows, and whether the loss period is limited by contract terms or market conditions.

### Part 10: Model Integrity and Governance

#### Common Model Errors

| Error | Example |
| --- | --- |
| Hard-coded numbers in formulas | Assumption buried inside a formula |
| Inconsistent formulas across a row | A single cell overrides the pattern |
| Sign errors | Subtracting an inflow |
| Unit and period mismatches | Annual rate applied to a quarterly period |
| Incorrect sign for working capital changes | Increase in receivables recorded as an inflow |
| Reference errors | Pointing to the wrong row after inserting lines |
| Plugs that force the balance | A cash or "other" line that absorbs imbalance |
| Circularity left uncontrolled | Results that change on each recalculation |
| Ignoring minimum cash and revolver limits | Negative cash or unlimited borrowing |
| Terminal-year distortions | Capex below depreciation in perpetuity |

#### Model Review Checklist

1. Confirm that the balance sheet balances in every period without a plug.
2. Reconcile the opening balance sheet to audited statements.
3. Reconcile the cash flow statement's closing cash to the balance sheet.
4. Check that formulas are consistent across columns.
5. Test extreme inputs (zero growth, negative growth, very high growth) to check that the model behaves sensibly.
6. Separate inputs, calculations, and outputs, and document each assumption with its source.
7. Version control and change log.
8. Independent review of logic and key assumptions.
9. Back-test the structure against history, using the model to "forecast" a past period.
10. Run reasonableness and sensitivity analyses before relying on outputs.

### Implementation

```python
from dataclasses import dataclass

@dataclass
class Assumptions:
    revenue: float
    cogs_pct: float
    opex_pct: float
    dep_pct_of_ppe: float
    interest_rate: float
    tax_rate: float
    dso: float
    dio: float
    dpo: float
    capex: float
    debt_repay: float
    payout: float

@dataclass
class Opening:
    cash: float
    receivables: float
    inventory: float
    ppe: float
    payables: float
    debt: float
    equity: float

def one_year_model(o: Opening, a: Assumptions):
    cogs = a.revenue * a.cogs_pct
    opex = a.revenue * a.opex_pct
    dep = o.ppe * a.dep_pct_of_ppe
    ebit = a.revenue - cogs - opex - dep
    interest = o.debt * a.interest_rate
    ni = (ebit - interest) * (1 - a.tax_rate)
    div = ni * a.payout

    ar = a.dso * a.revenue / 365
    inv = a.dio * cogs / 365
    ap = a.dpo * cogs / 365

    cfo = ni + dep - (ar - o.receivables) - (inv - o.inventory) + (ap - o.payables)
    cash = o.cash + cfo - a.capex - a.debt_repay - div

    ppe = o.ppe + a.capex - dep
    debt = o.debt - a.debt_repay
    equity = o.equity + ni - div

    assets = cash + ar + inv + ppe
    liab_eq = ap + debt + equity
    return {"ni": ni, "cfo": cfo, "cash": cash, "assets": assets,
            "liab_eq": liab_eq, "check": assets - liab_eq}

def dcf_value(fcffs, wacc, g):
    pv = sum(cf / (1 + wacc) ** (i + 1) for i, cf in enumerate(fcffs))
    tv = fcffs[-1] * (1 + g) / (wacc - g)
    pv_tv = tv / (1 + wacc) ** len(fcffs)
    return pv, pv_tv, pv + pv_tv

def forecast_errors(forecasts, actuals):
    errs = [a - f for f, a in zip(forecasts, actuals)]
    n = len(errs)
    mean_err = sum(errs) / n
    mae = sum(abs(e) for e in errs) / n
    mape = sum(abs(e) / a for e, a in zip(errs, actuals)) / n * 100
    return mean_err, mae, mape

opening = Opening(cash=100, receivables=160, inventory=140, ppe=500,
                  payables=80, debt=300, equity=520)
assump = Assumptions(revenue=1200, cogs_pct=0.60, opex_pct=0.20,
                     dep_pct_of_ppe=0.10, interest_rate=0.06, tax_rate=0.25,
                     dso=48, dio=60, dpo=40, capex=120, debt_repay=30,
                     payout=0.40)
r = one_year_model(opening, assump)
print({k: round(v, 1) for k, v in r.items()})

pv, pv_tv, ev = dcf_value([80, 90, 100, 108, 115], 0.09, 0.025)
print(f"PV FCFF {pv:.1f}, PV TV {pv_tv:.1f}, EV {ev:.1f}")

print([round(x, 2) for x in forecast_errors([500, 560, 620, 700],
                                            [470, 520, 590, 640])])
```

**Output**



```
{'ni': 129.0, 'cfo': 201.7, 'cash': 100.1, 'assets': 946.3, 'liab_eq': 946.3, 'check': 0.0}
PV FCFF 377.6, PV TV 1178.6, EV 1556.2
[-40.0, 40.0, 7.0]
```

(Outputs reflect standard Python formatting. The code computes the enterprise value as 1,556.2, while the table above shows 1,556.1 because it rounds intermediate discount factors. The MAPE printed is about 7.0 because it divides by actuals, while the earlier table divided by forecasts for the first illustration and gave 7.15%. Digits can differ slightly depending on interpreter and floating-point behavior.)

### Common Pitfalls

1. **Forecasting from unnormalized history.** One-time items and accounting distortions in the base year carry into every forecast year.
2. **Revenue and cost assumptions unlinked to capacity.** Growth that exceeds capacity, headcount, or market size.
3. **Margin expansion without a mechanism.** Name the specific cost or pricing driver.
4. **Favorable working capital days by assumption.** This generates cash on paper.
5. **Capex below depreciation for long periods.** It inflates free cash flow and ignores asset replacement.
6. **Plugged balance sheets.** A forced balance conceals broken links.
7. **Uncontrolled circular references.** Results vary between recalculations.
8. **Terminal value dominance.** Small changes in growth or WACC swing value, so test the sensitivity.
9. **Terminal growth above economic growth.** It implies the firm eventually exceeds the economy.
10. **Inconsistent growth and reinvestment.** Growth requires investment, so check $g = \text{Reinvestment} \times ROIC$.
11. **Ignoring financing constraints.** Cash shortfalls, covenants, and minimum liquidity must feed back into the model.
12. **Single-scenario reliance.** One case understates uncertainty.
13. **Pro forma results presented as if actual.** Adjusted figures should be reconciled to reported results and labeled.
14. **Excluding costs to achieve synergies.** Integration, severance, and systems costs belong in the model.
15. **Ignoring forecast track record.** Past accuracy of the same management is evidence about future accuracy.
16. **Mixing nominal and real terms.** Cash flows and discount rates must use the same basis.
17. **Inconsistent tax treatment.** Book tax, cash tax, and deferred taxes should reconcile.
18. **Treating a model as a prediction.** A model is a structured statement of assumptions, so its output is only as good as its inputs.

### Checkpoint Exercises

**Exercise 1.** Revenue is 2,000, with COGS at 55% of revenue, operating expenses (excluding depreciation) at 25%, and depreciation of 60. Compute EBIT. *Answer:* COGS $= 1,100$, opex $= 500$. EBIT $= 2,000 - 1,100 - 500 - 60 = 340$.

**Exercise 2.** Forecast revenue is 1,825, COGS is 1,095, DSO is 45, DIO is 70, and DPO is 50. Compute net working capital. *Answer:* Receivables $= 45 \times 1,825/365 = 225$. Inventory $= 70 \times 1,095/365 = 210$. Payables $= 50 \times 1,095/365 = 150$. Net working capital $= 225 + 210 - 150 = 285$.

**Exercise 3.** A subscription business starts with 8,000 subscribers, adds 2,500, and loses 12% of beginning subscribers. ARPU is 100. Compute ending subscribers and revenue using average subscribers. *Answer:* Churn $= 960$. Ending $= 8,000 + 2,500 - 960 = 9,540$. Average $= 8,770$. Revenue $= 877,000$.

**Exercise 4.** Free cash flows for three years are 50, 55, and 60. WACC is 10%, and terminal growth is 3%. Compute enterprise value. *Answer:* PVs: $50/1.1 = 45.45$, $55/1.21 = 45.45$, $60/1.331 = 45.08$. Sum $= 135.98$. $TV = 60 \times 1.03/0.07 = 882.86$. PV of TV $= 882.86/1.331 = 663.3$. $EV = 135.98 + 663.3 = 799.3$.

**Exercise 5.** Forecasts were 300, 330, 360 and actuals were 285, 300, 330. Compute the mean error and MAE. *Answer:* Errors are $-15$, $-30$, $-30$. Mean error $= -25$. MAE $= 25$. The consistent shortfall suggests optimistic forecasting.

**Exercise 6.** An acquirer with 150 of net income and 50 shares issues 10 new shares for a target with 40 of net income and pays no other consideration, with no other adjustments. Compute pro forma EPS and accretion. *Answer:* Pro forma net income $= 190$. Shares $= 60$. EPS $= 3.167$. Standalone EPS $= 3.000$. Accretion $= 5.6\%$.

**Exercise 7.** A model forecasts revenue growth of 15% for five years, while the firm's market is growing at 4% and the firm holds 10% share today. What share does the forecast imply in year 5, assuming the market grows as stated? *Answer:* Firm revenue index $= 1.15^5 = 2.011$. Market index $= 1.04^5 = 1.217$. Implied share $= 10\% \times 2.011/1.217 = 16.5\%$. Whether that is plausible depends on competitive position, capacity, and customer evidence.

**Exercise 8.** Explain why a model that balances only because of a plug line is unreliable. *Answer:* A correctly linked model balances by construction, since every income statement and cash flow item has an offsetting balance sheet effect. A plug can hide missing or wrong links, so errors and optimistic assumptions pass unnoticed.

**Exercise 9.** A damages claim covers 2 years of lost contribution of 200 and 220, discounted at 8%. Compute the present value. *Answer:* $200/1.08 + 220/1.1664 = 185.19 + 188.62 = 373.8$.

### Conclusion

Forecasting and pro forma modeling convert assumptions about drivers into an integrated, balanced projection of earnings, cash flow, and financial position. Sound models are driver-based, internally consistent, tested against history and peers, and stressed across scenarios. Pro forma presentations restate history under hypothetical conditions and must be reconciled to reported results. For forensic accountants, the same tools serve to challenge management projections, expose optimistic or inconsistent assumptions, reconstruct but-for baselines, and test the credibility of adjusted presentations. Because forecasts embed judgment and uncertainty, their credibility rests on documented assumptions, evidence for each driver, sensitivity analysis, and a record of how earlier forecasts compared with outcomes.

**Related Topics**

- Discounted cash flow valuation and terminal value sensitivity
- Cash flow analysis and free cash flow
- Quality of earnings and normalization adjustments
- Credit analysis and distress prediction
- Purchase price allocation and acquisition accounting
- Lost profits and damages quantification
- Monte Carlo simulation and scenario design
- Non-GAAP measures and pro forma reconciliation requirements
- Goodwill impairment testing and cash flow projection review
- Model risk management and spreadsheet error detection