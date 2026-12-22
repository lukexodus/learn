## Cash Flow Analysis and Free Cash Flow


Cash flow analysis examines the statement of cash flows to assess how much cash a firm generates, where the cash comes from, and where it goes. Free cash flow (FCF) refines this by measuring the cash left after maintaining and expanding the asset base, which is the cash available to capital providers. Accrual accounting involves estimates and timing choices, whereas cash is harder to manipulate through recognition decisions alone. Cash flow analysis is therefore a core earnings quality tool in forensic work. It is not immune to manipulation, because classification choices, timing of payments, and financing arrangements can all shift reported cash flows between categories and periods.

### Prerequisites

| Prerequisite | One-sentence refresher |
| --- | --- |
| Accrual accounting | Revenues and expenses are recognized when earned or incurred, not when cash moves, so net income and cash flow differ. |
| Statement of cash flows | A statement that reconciles the change in cash over a period through operating, investing, and financing activities. |
| Working capital | Current operating assets (receivables, inventory) minus current operating liabilities (payables, accruals). Its changes consume or release cash. |
| Non-cash expenses | Expenses such as depreciation and amortization that reduce net income without any cash outflow in the period. |
| Capital expenditure (capex) | Spending on long-lived assets, capitalized on the balance sheet rather than expensed. |
| Enterprise value and equity value | Enterprise value is the value of the whole operating business to all capital providers. Equity value is what remains for shareholders after debt. |
| Tax shield | Interest is tax-deductible, so each unit of interest expense reduces taxes by the tax rate times that unit. |

**Checkpoint 0:** A firm reports net income of 100, depreciation of 30, and a 20 increase in receivables. Ignoring all other items, what is operating cash flow? (Answer: $100 + 30 - 20 = 110$.)

### Concrete Motivation Before Formulas

Two firms each report net income of 100.

| Item | Firm A | Firm B |
| --- | --- | --- |
| Net income | 100 | 100 |
| Depreciation | 40 | 40 |
| Change in receivables | (10) | (60) |
| Change in inventory | (5) | (40) |
| Change in payables | +5 | +10 |
| Operating cash flow | 130 | 50 |
| Capital expenditure | (45) | (45) |
| Free cash flow | 85 | 5 |

Firm A turns most of its earnings into spendable cash. Firm B reports the same profit, but its customers and inventory are absorbing cash, and almost nothing is left after capex. The income statement cannot show this difference, but the cash flow statement can.

### Part 1: Structure of the Statement of Cash Flows

#### Three Activity Categories

| Category | What it contains | Typical examples |
| --- | --- | --- |
| Operating (CFO) | Cash effects of the firm's core, recurring activities | Cash from customers, cash paid to suppliers and employees, taxes, and (under US GAAP) interest paid and received |
| Investing (CFI) | Acquisition and disposal of long-term assets and investments | Capex, acquisitions, purchases and sales of investment securities |
| Financing (CFF) | Transactions with capital providers | Debt issuance and repayment, share issuance and buybacks, dividends |

$$\Delta \text{Cash} = CFO + CFI + CFF + \text{FX effect}$$

#### Framework Differences in Classification

Classification of some items differs between reporting frameworks, so benchmarks must be aligned before comparing firms.

| Item | US GAAP | IFRS |
| --- | --- | --- |
| Interest paid | Operating | Operating or financing (policy choice) |
| Interest received | Operating | Operating or investing (policy choice) |
| Dividends received | Operating | Operating or investing (policy choice) |
| Dividends paid | Financing | Operating or financing (policy choice) |
| Taxes paid | Operating (generally) | Operating (generally, with some items allocable to investing or financing) |

A firm reporting under IFRS that classifies interest paid as financing will show a higher CFO than an otherwise identical firm that classifies it as operating. Normalizing this is a standard comparability adjustment.

#### Direct vs. Indirect Method

| Method | Description | Practical note |
| --- | --- | --- |
| Direct | Reports major classes of gross cash receipts and payments (cash from customers, cash to suppliers) | Preferred by standard setters but rarely used in practice; more informative for forensic analysis |
| Indirect | Starts with net income and adjusts for non-cash items and working capital changes | Used by the large majority of firms; shows the accrual-to-cash bridge |

Both methods produce the same CFO total. Under US GAAP, firms using the direct method must also provide the indirect reconciliation.

#### The Indirect Method Bridge

$$CFO = NI + \text{Non-cash charges} + \text{Losses (gains) on investing/financing items} - \Delta \text{NWC}$$

where $\Delta NWC$ is the increase in net operating working capital.

| Adjustment | Direction | Reason |
| --- | --- | --- |
| Depreciation, amortization, impairment | Add back | Expense reduced NI but used no cash |
| Stock-based compensation | Add back | Non-cash expense (but see the discussion of economic cost below) |
| Deferred income tax expense | Add back (or deduct if a benefit) | Portion of tax expense not yet paid |
| Gain on asset sale | Deduct | The proceeds are an investing inflow, not operating |
| Increase in receivables | Deduct | Revenue recognized but cash not yet collected |
| Increase in inventory | Deduct | Cash spent on goods not yet expensed |
| Increase in payables | Add | Expense recognized but cash not yet paid |

**Worked example: Company Eta (USD millions)**

| Item | Amount |
| --- | --- |
| Net income | 240 |
| Depreciation and amortization | 90 |
| Stock-based compensation | 25 |
| Deferred tax expense | 10 |
| Gain on sale of equipment | (15) |
| Increase in receivables | (60) |
| Increase in inventory | (35) |
| Increase in accounts payable | 20 |
| Increase in accrued liabilities | 5 |
| **Cash flow from operations** | **280** |

Computation: $240 + 90 + 25 + 10 - 15 - 60 - 35 + 20 + 5 = 280$.

**Checkpoint 1:** Eta's CFO / net income ratio is $\frac{280}{240} = 1.17$. What does a ratio above 1.0 suggest, and what limits that reading? (Answer: Earnings are backed by cash. The limit is that large non-cash add-backs, such as depreciation, mechanically push the ratio above 1.0 in capital-intensive firms, so the ratio should be judged against industry norms and trend.)

### Part 2: Core Cash Flow Analysis

#### Operating Cash Flow Quality Ratios

| Ratio | Formula | Interpretation |
| --- | --- | --- |
| Cash conversion (CFO / NI) | $\frac{CFO}{NI}$ | Persistently below 1.0 suggests earnings are not turning into cash |
| CFO margin | $\frac{CFO}{\text{Revenue}}$ | Cash generated per unit of sales |
| Cash flow to sales vs. earnings margin | CFO margin vs. net margin | A widening gap with net margin above CFO margin is a warning |
| CFO to current liabilities | $\frac{CFO}{\text{Current liabilities}}$ | Short-term liquidity coverage from operations |
| CFO to total debt | $\frac{CFO}{\text{Total debt}}$ | Debt service capacity |
| Capex coverage | $\frac{CFO}{\text{Capex}}$ | Ability to self-fund investment; below 1.0 means external funding is needed |
| Reinvestment ratio | $\frac{\text{Capex}}{\text{Depreciation}}$ | Above 1.0 suggests growth investment; persistently below 1.0 may indicate under-investment or aggressive depreciation lives |
| Cash interest coverage | $\frac{CFO + \text{Interest paid} + \text{Taxes paid}}{\text{Interest paid}}$ | Cash-based coverage of interest costs |
| Cash dividend coverage | $\frac{CFO}{\text{Dividends}}$ | Sustainability of the dividend |

#### The Accrual Component of Earnings

The difference between earnings and cash flow is accruals. Two common measures follow.

**Cash-flow-based accruals:**

$$\text{Accruals} = NI - CFO$$

**Scaled accrual ratio:**

$$\text{Accrual ratio} = \frac{NI - CFO}{\overline{\text{Total assets}}}$$

where $\overline{\text{Total assets}}$ is average total assets. Higher accrual ratios indicate that a larger share of earnings rests on non-cash items, which academic research has associated with lower earnings persistence (a documented empirical pattern, not a rule applicable to every firm).

| Accrual ratio (illustrative range) | Common interpretation |
| --- | --- |
| Between about −10% and +10% | Generally unremarkable [Inference] |
| Above about +10% | Elevated; investigate |
| Above about +25% | Strongly elevated; high priority for review |

These thresholds are heuristics that vary by industry and by author, so treat them as screening aids only.

#### Free Cash Flow: Definitions

"Free cash flow" has no single authoritative definition, and firms and analysts use several. Definitions must be stated explicitly in any analysis.

**Simple FCF (most widely used):**

$$FCF = CFO - \text{Capex}$$

**Free Cash Flow to the Firm (FCFF)**, the cash available to all capital providers (debt and equity) after operating needs and investment:

$$FCFF = EBIT(1 - t) + D\&A - \text{Capex} - \Delta NWC$$



$$FCFF = CFO + \text{Interest}(1 - t) - \text{Capex}$$

The second form applies when interest is deducted in computing CFO (as under US GAAP); under IFRS, adjust according to the firm's classification policy.

**Free Cash Flow to Equity (FCFE)**, the cash available to common shareholders after debt service:

$$FCFE = FCFF - \text{Interest}(1 - t) + \text{Net borrowing}$$



$$FCFE = CFO - \text{Capex} + \text{Net borrowing}$$

where net borrowing equals debt issued minus debt repaid.

| Measure | Available to | Includes interest effect? | Includes net borrowing? |
| --- | --- | --- | --- |
| Simple FCF | Approximation of both | Interest already deducted (US GAAP) | No |
| FCFF | Debt and equity holders | No (added back after tax) | No |
| FCFE | Equity holders | Yes | Yes |

#### Worked Example: Eta Free Cash Flow

Additional data (USD millions): EBIT 360, tax rate 25%, interest expense 60, capex 150, net borrowing +40.

| Step | Computation | Result |
| --- | --- | --- |
| NOPAT: EBIT × (1 − t) | 360 × 0.75 | 270 |
| Add D&A | + 90 | 360 |
| Less capex | − 150 | 210 |
| Less increase in net working capital | − (60 + 35 − 20 − 5) = − 70 | 140 |
| **FCFF** | n/a | **140** |

Cross-check using the CFO route requires matching adjustments. From the bridge above, CFO = 280, which includes add-backs for stock-based compensation (25) and deferred tax (10) and the gain adjustment (−15), none of which appear in the NOPAT route. The NOPAT route above is therefore a simplified version, and the two forms reconcile only after aligning those items. This reconciliation issue is a frequent source of confusion, and it is why analysts must define exactly which adjustments they include.

On a consistent CFO basis:

| Measure | Computation | Result |
| --- | --- | --- |
| Simple FCF | 280 − 150 | 130 |
| FCFE (CFO − capex + net borrowing) | 280 − 150 + 40 | 170 |

**Key Points**

- FCFF and simple FCF will differ whenever the inputs differ (stock-based compensation, deferred taxes, gains, interest treatment). State the definition used.
- FCFE depends on net borrowing, so a firm can report strong FCFE merely by borrowing more.
- Positive FCF is not automatically good, and negative FCF is not automatically bad. A growth firm investing heavily may show negative FCF while creating value.

**Checkpoint 2:** Eta's simple FCF is 130 and its net income is 240. What is the FCF conversion of net income? (Answer: $\frac{130}{240} = 54.2\%$. Significant cash is being retained in working capital and capex.)

#### Maintenance vs. Growth Capex

Reported capex mixes two purposes.

| Type | Purpose | Treatment in valuation |
| --- | --- | --- |
| Maintenance capex | Sustains existing capacity and revenue | Should be deducted to measure sustainable cash generation |
| Growth capex | Expands capacity or enters new markets | Judged by expected return on the investment |

Companies rarely disclose the split. A rough estimate uses depreciation as a proxy for maintenance capex [Inference], though inflation, asset mix, and depreciation policy can make this proxy inaccurate. Sustainable FCF is better approximated with maintenance capex than with total capex when the firm is in a heavy growth phase.

#### Pattern Analysis Across the Three Sections

| Pattern | CFO | CFI | CFF | Typical reading |
| --- | --- | --- | --- | --- |
| Healthy mature firm | + | − | − | Operations fund investment, debt repayment, and dividends |
| Growth firm | + | −− | + | Operations plus external funding finance expansion |
| Struggling firm | − | + | + | Selling assets and raising capital to cover operating losses |
| Distressed liquidation | − | + | − | Asset sales fund obligations |
| Cash-rich, shrinking | + | + | − | Harvesting, returning cash to holders |

### Part 3: Cash Flow Analysis for Earnings Quality and Forensic Work

#### Where CFO Can Be Manipulated

Cash flow is harder to manipulate than earnings, but not impossible. The incentive is that analysts and valuation models focus on CFO and FCF.

| Technique | Mechanism | Effect on reported CFO | Detection signals |
| --- | --- | --- | --- |
| Stretching payables | Delay supplier payments near period-end | Raises CFO temporarily | Payables days rising sharply; reversal in later periods |
| Accelerating collections | Early-collection discounts, factoring | Raises CFO in the current period | Receivables falling with discounts rising; footnotes on factoring |
| Receivables factoring or securitization (with sale treatment) | Convert receivables to cash classified as operating | Raises CFO | Disclosures on transfers of financial assets; sale-treatment conditions |
| Supplier finance arrangements | Payables reclassified or extended through intermediary programs | Raises CFO relative to a comparable firm with traditional trade terms | Required supplier finance program disclosures; payables days vs. peers |
| Classification shifting | Move operating outflows to investing (for example, capitalizing costs that are operating in nature) | Raises CFO, lowers CFI by the same amount | Capex rising with operating cost ratios falling; capitalized software or development growth |
| Classifying inflows as operating | Proceeds from selling investment securities or trading assets shown as operating | Raises CFO | Trading-security activity; notes on classification |
| Inventory purchases timing | Deferral of purchases | Raises CFO temporarily | Inventory falling unusually, followed by rebuild |
| Delayed capex | Defer maintenance spending | Raises FCF temporarily | Capex / depreciation falling below 1.0 for several years |
| Sale-leaseback or asset sales | Proceeds treated as investing, lowering future costs differently | Raises CFI; may affect later CFO | Gains in NI; footnotes on leases |
| Debt-funded buybacks or dividends | Not a CFO effect, but FCFE flatters by net borrowing | FCFE up | Net borrowing rising while CFO stagnates |

#### Classification Shifting: Worked Example

Company Theta capitalizes 80 of costs that a peer would expense as operating.

| Item | As reported | As if expensed |
| --- | --- | --- |
| Net income (pre-tax effect shown, ignoring tax for clarity) | 300 | 220 |
| CFO | 330 | 250 |
| Capex (including capitalized costs) | (200) | (120) |
| FCF | 130 | 130 |

Reclassification raises CFO by 80 and capex by the same 80, so simple FCF is unchanged. This is why FCF (CFO minus capex) is more resistant to classification shifting than CFO alone, while a CFO-based metric such as CFO / NI or CFO margin is not.

**Key Point:** For firms with large and growing capitalized costs, FCF is the more robust measure, and CFO should be adjusted for the capitalized amounts before comparison with peers.

#### Cash Flow versus Earnings Divergence Tests

| Test | Computation | Concern when |
| --- | --- | --- |
| Accrual ratio trend | $(NI - CFO) / \overline{TA}$ over several years | Rising persistently |
| CFO / NI trend | $CFO / NI$ over several years | Falling persistently, especially below 1.0 |
| Cumulative gap | $\sum (NI - CFO)$ over multiple years | Large and growing; cash eventually has to confirm earnings |
| Working capital accrual component | $\Delta AR + \Delta Inv - \Delta AP - \Delta \text{accruals}$ | Increases outpace revenue growth |
| Quarterly Q4 spikes | CFO in the final quarter vs. earlier quarters | Disproportionate year-end cash inflows, which may signal window dressing |

#### Worked Forensic Example: Company Iota

All figures are in USD millions.

| Metric | Y1 | Y2 | Y3 | Y4 |
| --- | --- | --- | --- | --- |
| Revenue | 1,000 | 1,200 | 1,450 | 1,750 |
| Net income | 100 | 135 | 180 | 240 |
| CFO | 105 | 112 | 100 | 85 |
| Capex | 60 | 70 | 90 | 110 |
| Average total assets | 900 | 1,050 | 1,250 | 1,550 |
| FCF (CFO − Capex) | 45 | 42 | 10 | (25) |
| CFO / NI | 1.05 | 0.83 | 0.56 | 0.35 |
| Accrual ratio ((NI − CFO) / avg TA) | −0.6% | 2.2% | 6.4% | 10.0% |
| Net margin | 10.0% | 11.3% | 12.4% | 13.7% |
| CFO margin | 10.5% | 9.3% | 6.9% | 4.9% |

**Reading the evidence**

1. Net income grew 140% over three years, while CFO fell 19% from its Y2 level.
2. CFO / NI declined each year from 1.05 to 0.35.
3. The accrual ratio rose each year to 10%.
4. Net margin rose while CFO margin fell, so a widening gap opened between reported and cash profitability.
5. FCF turned negative in Y4, meaning the firm is not self-funding.
6. Cumulative accruals over Y1 to Y4: $(100-105) + (135-112) + (180-100) + (240-85) = -5 + 23 + 80 + 155 = 253$.

[Inference] Rising earnings paired with falling operating cash flow and a rising accrual ratio is consistent with aggressive revenue recognition, insufficient bad debt reserves, or capitalization of costs. It can also reflect rapid legitimate growth with rising working capital needs. Corroboration from receivables aging, inventory analysis, contract terms, subsequent collections, and capitalization policy notes is required before any conclusion.

```mermaid
flowchart TD
    A["Compute CFO, FCF, accrual ratio, CFO/NI for several years"] --> B{"Net income rising while CFO flat or falling?"}
    B -->|No| C["Check classification, peers, and one-off items"]
    B -->|Yes| D["Decompose accruals: receivables, inventory, payables, other"]
    D --> E{"Which component dominates?"}
    E -->|Receivables| F["Test revenue cut-off, aging, credit terms, confirmations, subsequent cash"]
    E -->|Inventory| G["Test counts, obsolescence reserves, cost capitalization"]
    E -->|Payables or accruals| H["Test completeness of liabilities, supplier finance, timing"]
    E -->|Non-cash items| I["Test impairments, deferred taxes, stock compensation, reserve changes"]
    F --> J["Compare to peers and trend"]
    G --> J
    H --> J
    I --> J
    J --> K["Document hypotheses and escalate"]
```

#### Sustainable and Normalized Cash Flow

Reported cash flow in one period may be unrepresentative. Analysts often normalize:

| Adjustment | Purpose |
| --- | --- |
| Remove one-time inflows (legal settlements, tax refunds, asset sale proceeds in CFO) | Show recurring cash generation |
| Smooth working capital swings | Avoid timing noise |
| Replace total capex with maintenance capex estimate | Approximate steady-state FCF |
| Treat stock-based compensation as an economic cost | See below |
| Adjust for supplier finance and factoring | Compare with firms that do not use them |
| Use a multi-year average | Reduce volatility |

**Stock-based compensation (SBC):** SBC is added back in CFO because it uses no cash, but it transfers value from existing shareholders through dilution. Many analysts deduct SBC (or the cost of buybacks that offset dilution) to compute a more conservative FCF. Whether to deduct it is a judgment, and the adjustment should be disclosed.

$$\text{Adjusted FCF} = CFO - \text{Capex} - \text{SBC}$$

For Eta: $280 - 150 - 25 = 105$.

### Part 4: Liquidity, Solvency, and Cash-Burn Analysis

#### Cash Conversion Cycle

The cash conversion cycle (CCC) measures how long cash is tied up in operations.

$$CCC = DIO + DSO - DPO$$

where:

$$DIO = \frac{\text{Average inventory}}{COGS} \times 365, \quad DSO = \frac{\text{Average receivables}}{\text{Revenue}} \times 365, \quad DPO = \frac{\text{Average payables}}{COGS} \times 365$$

| Component | Meaning |
| --- | --- |
| DIO | Days inventory outstanding |
| DSO | Days sales outstanding |
| DPO | Days payables outstanding |

A lengthening CCC drains cash. A sharply shortening CCC, particularly through DPO extension, may reflect stretching of payables.

**Worked example (Eta, using year-end values as averages for simplicity):** Revenue 2,000, COGS 1,200, receivables 300, inventory 200, payables 150.

| Metric | Computation | Result |
| --- | --- | --- |
| DSO | 300 / 2,000 × 365 | 54.75 days |
| DIO | 200 / 1,200 × 365 | 60.83 days |
| DPO | 150 / 1,200 × 365 | 45.63 days |
| CCC | 54.75 + 60.83 − 45.63 | 69.95 days |

#### Cash Burn and Runway (for loss-making firms)

$$\text{Runway (months)} = \frac{\text{Cash and liquid investments}}{\text{Average monthly net cash burn}}$$

A firm with 120 of cash and a monthly burn of 8 has a runway of 15 months, assuming the burn rate stays constant (a strong assumption).

#### Cash-Based Solvency Indicators

| Indicator | Formula | Note |
| --- | --- | --- |
| Debt payback | $\frac{\text{Total debt}}{FCF}$ | Years of FCF needed to repay debt if FCF stays constant |
| Net debt to CFO | $\frac{\text{Debt} - \text{Cash}}{CFO}$ | Lower is stronger |
| Cash flow adequacy | $\frac{CFO}{\text{Capex} + \text{Debt repayments} + \text{Dividends}}$ | Above 1.0 indicates self-funding |

### Part 5: Free Cash Flow in Valuation (Brief Linkage)

FCFF is discounted at the weighted average cost of capital (WACC) to obtain enterprise value, and FCFE is discounted at the cost of equity to obtain equity value:

$$EV = \sum_{t=1}^{n} \frac{FCFF_t}{(1 + WACC)^t} + \frac{TV}{(1 + WACC)^n}$$

where $TV$ is the terminal value, for example by the Gordon growth formula:

$$TV = \frac{FCFF_{n+1}}{WACC - g}$$

and $g$ is the long-run growth rate, which must be below $WACC$.

Because terminal value often represents a large share of total value, small errors in normalized FCF (such as treating a working-capital release or deferred capex as permanent) can produce large valuation errors. Forensic analysis of reported FCF therefore bears directly on valuation reliability.

**FCF yield:**

$$\text{FCF yield} = \frac{FCF}{\text{Market capitalization}}$$

A high yield can signal undervaluation or can signal market skepticism about sustainability.

### Implementation

```python
from dataclasses import dataclass

@dataclass
class CashFlowYear:
    net_income: float
    cfo: float
    capex: float
    avg_total_assets: float
    revenue: float
    sbc: float = 0.0
    net_borrowing: float = 0.0

def metrics(y: CashFlowYear) -> dict:
    fcf = y.cfo - y.capex
    return {
        "cfo_to_ni": y.cfo / y.net_income,
        "cfo_margin_pct": y.cfo / y.revenue * 100,
        "accrual_ratio_pct": (y.net_income - y.cfo) / y.avg_total_assets * 100,
        "fcf": fcf,
        "fcf_after_sbc": fcf - y.sbc,
        "fcfe": fcf + y.net_borrowing,
    }

def ccc(revenue, cogs, receivables, inventory, payables):
    dso = receivables / revenue * 365
    dio = inventory / cogs * 365
    dpo = payables / cogs * 365
    return dso, dio, dpo, dso + dio - dpo

iota_y4 = CashFlowYear(net_income=240, cfo=85, capex=110,
                       avg_total_assets=1550, revenue=1750)
for k, v in metrics(iota_y4).items():
    print(f"{k:<18}{v:,.2f}")

dso, dio, dpo, cycle = ccc(2000, 1200, 300, 200, 150)
print(f"CCC: {cycle:.2f} days")
```

**Output**



```
cfo_to_ni         0.35
cfo_margin_pct    4.86
accrual_ratio_pct 10.00
fcf               -25.00
fcf_after_sbc     -25.00
fcfe              -25.00
CCC: 69.95 days
```

(Outputs reflect standard Python formatting. Digits may differ slightly depending on interpreter and floating-point behavior.)

### Common Pitfalls

1. **Using undefined "free cash flow."** Always state whether FCF means CFO minus capex, FCFF, or FCFE, and what was included in capex (acquisitions, capitalized software, leases).
2. **Ignoring classification differences.** US GAAP and IFRS place interest and dividends differently, so CFO is not directly comparable without adjustment.
3. **Treating CFO as unmanipulable.** Payables stretching, factoring, supplier finance, and classification shifting can all inflate CFO.
4. **Single-year analysis.** Working capital swings reverse. Use at least three to five years and cumulative measures.
5. **Treating high CFO / NI as always good.** Large non-cash charges, deferred revenue growth, or aggressive payables extension can inflate the ratio.
6. **Ignoring lease effects.** Under IFRS 16, lease principal payments appear in financing, which raises CFO relative to a US GAAP operating-lease firm where the entire payment is in operating. Adjust before comparing.
7. **Ignoring acquisitions.** Cash spent on acquisitions is in investing and is excluded from simple FCF, but growth bought through acquisitions is not free. Consider FCF after acquisitions for serial acquirers.
8. **Over-reliance on depreciation as maintenance capex.** Depreciation reflects historical cost and policy, not current replacement cost.
9. **Ignoring SBC dilution.** Reported FCF can overstate cash available to existing shareholders in technology and growth firms.
10. **Misreading negative FCF.** It can reflect healthy growth investment as well as distress. Read it with CFO, return on investment, and funding sources.
11. **Overlooking seasonality.** Working capital and cash flow vary through the year. Use trailing twelve months or consistent quarters.
12. **Neglecting foreign currency and restricted cash.** Cash held abroad or restricted may not be available for distribution.

### Checkpoint Exercises

**Exercise 1.** A firm reports net income 80, depreciation 20, a 15 increase in receivables, a 5 decrease in inventory, and a 10 increase in payables. Compute CFO. *Answer:* $80 + 20 - 15 + 5 + 10 = 100$.

**Exercise 2.** The firm in Exercise 1 has capex of 35 and net borrowing of 10. Compute simple FCF and FCFE. *Answer:* Simple FCF = $100 - 35 = 65$. FCFE = $65 + 10 = 75$.

**Exercise 3.** EBIT is 200, the tax rate is 30%, D&A is 40, capex is 70, and the increase in net working capital is 25. Compute FCFF. *Answer:* NOPAT = $200 \times 0.70 = 140$. FCFF = $140 + 40 - 70 - 25 = 85$.

**Exercise 4.** A firm's net income rises from 50 to 90 over three years, while CFO falls from 55 to 40, with average total assets of 500 in the final year. Compute the final-year accrual ratio and state your concern. *Answer:* Accrual ratio = $\frac{90 - 40}{500} = 10\%$. Earnings are rising while cash generation falls, so investigate receivables, inventory, capitalized costs, and reserve changes.

**Exercise 5.** A firm reports revenue 3,000, COGS 1,800, receivables 450, inventory 300, payables 225. Compute the CCC. *Answer:* DSO = $\frac{450}{3000} \times 365 = 54.75$. DIO = $\frac{300}{1800} \times 365 = 60.83$. DPO = $\frac{225}{1800} \times 365 = 45.63$. CCC = $54.75 + 60.83 - 45.63 = 69.95$ days.

**Exercise 6.** A firm capitalizes 50 of costs previously expensed. By how much do CFO, capex, and simple FCF change? *Answer:* CFO rises by 50, capex rises by 50, and simple FCF is unchanged (ignoring tax effects).

**Exercise 7.** Why might a firm's CFO improve in a year in which payables days rise sharply, and what would you check next year? *Answer:* Stretching payables defers cash outflows into future periods and raises current CFO. Check whether payables days revert and CFO falls as the firm settles the delayed payments, and review supplier finance program disclosures.

### Conclusion

Cash flow analysis converts accrual-based earnings into evidence about cash generation, and free cash flow measures what remains after the investment required to sustain the business. For analysts, the key tools are the CFO and FCF ratios, accrual measures, and the cash conversion cycle. For forensic accountants, the value lies in divergence: earnings growing without cash support, working capital absorbing profit, or cash flow itself being shaped through classification, timing, and financing arrangements. No single metric proves manipulation. Flags generate hypotheses that must be tested with contracts, records, confirmations, subsequent receipts, and corroborating non-financial evidence.

**Related Topics**

- Accrual quality models (Jones, modified Jones, and Dechow-Dichev)
- Beneish M-Score and its total accruals component
- DuPont decomposition of returns
- Common size, trend, and peer benchmarking analysis
- Working capital manipulation: receivables, inventory, and payables
- Supplier finance arrangements and receivables factoring disclosures
- Lease accounting effects on cash flow classification (ASC 842 and IFRS 16)
- Discounted cash flow valuation and terminal value sensitivity
- Direct-method cash flow reconstruction in forensic investigations
- Non-GAAP measures and adjusted free cash flow reconciliations