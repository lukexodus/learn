## DuPont Decomposition of Returns

The DuPont decomposition splits a profitability ratio, most commonly Return on Equity (ROE), into a product of component ratios. Each component isolates a distinct economic driver: pricing and cost control, asset efficiency, and financial leverage. The framework is attributed to F. Donaldson Brown of the DuPont Corporation in the early twentieth century (exact dating varies by source). It remains a standard first-pass tool in financial statement analysis. In forensic work it also shows which line of the financial statements is doing the heavy lifting behind a reported return.

### Prerequisites

Each of these is needed before the decomposition makes sense.

| Prerequisite | One-sentence refresher |
| --- | --- |
| Net income (NI) | Revenue minus all expenses, including interest and income tax, for the period. |
| EBIT | Earnings before interest and taxes, the profit from operations before financing costs and tax. |
| EBT | Earnings before tax, which equals EBIT minus interest expense. |
| Total assets and shareholders' equity | Total assets are everything the firm controls. Equity is the owners' residual claim: assets minus liabilities. |
| Flow vs. stock | Income-statement items such as revenue and NI are flows over a period. Balance-sheet items such as assets and equity are stocks at a point in time. |
| Average balance | Dividing a flow by a stock requires a representative stock, so analysts typically use $\frac{\text{beginning}+\text{ending}}{2}$. |
| Ratio multiplication | Terms that appear in both a numerator and a denominator cancel, so a chain of ratios can collapse into one. |

**Checkpoint 0:** If NI is 50 and average equity is 400, what is ROE? (Answer: 12.5%.)

### Concrete Motivation Before Formulas

Three firms each report an ROE of 20%, but they earn it in different ways.

| Firm | Profile | Net margin | Asset turnover | Equity multiplier | ROE |
| --- | --- | --- | --- | --- | --- |
| X | Discount retailer | 2.5% | 4.0 | 2.0 | 20% |
| Y | Premium goods maker | 10% | 1.0 | 2.0 | 20% |
| Z | Highly leveraged firm | 4% | 1.0 | 5.0 | 20% |

The headline number is identical, but the risk, sustainability, and manipulation exposure differ.

- Firm X depends on volume and thin margins.
- Firm Y depends on pricing power.
- Firm Z depends heavily on borrowed money, so its ROE is fragile when earnings fall.

The decomposition makes these differences visible.

### The Three-Step DuPont Identity

Start from the definition of ROE:

$$ROE = \frac{NI}{\overline{E}}$$

where $\overline{E}$ is average shareholders' equity. Multiply and divide by Sales ($S$) and by average total assets ($\overline{A}$). The extra terms cancel, so the value is unchanged:

$$ROE = \frac{NI}{S} \times \frac{S}{\overline{A}} \times \frac{\overline{A}}{\overline{E}}$$

| Component | Formula | Economic question answered |
| --- | --- | --- |
| Net Profit Margin (NPM) | $\frac{NI}{S}$ | How much profit is kept from each unit of sales? (Profitability) |
| Asset Turnover (AT) | $\frac{S}{\overline{A}}$ | How many units of sales does each unit of assets generate? (Efficiency) |
| Equity Multiplier (EM) | $\frac{\overline{A}}{\overline{E}}$ | How many units of assets are financed by each unit of equity? (Leverage) |

The first two terms combine into Return on Assets:

$$ROA = NPM \times AT = \frac{NI}{\overline{A}}$$

so $ROE = ROA \times EM$.

The equity multiplier can also be written in terms of the liabilities-to-assets ratio $\frac{L}{A}$:

$$EM = \frac{1}{1 - \frac{L}{A}}$$

An EM of 1.909 therefore implies equity funds about 52.4% of assets and liabilities fund about 47.6%.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 560 310" width="100%" role="img" aria-labelledby="dupont3title">
<title id="dupont3title">Three-Step DuPont Tree (svg_diagram)</title>
<rect x="0" y="0" width="560" height="310" fill="#ffffff" />
<text x="280" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1f2937">Three-Step DuPont Tree (svg_diagram)</text>
<line x1="320" y1="90" x2="190" y2="130" stroke="#6b7280" stroke-width="2" />
<line x1="320" y1="90" x2="450" y2="130" stroke="#6b7280" stroke-width="2" />
<line x1="190" y1="180" x2="110" y2="230" stroke="#6b7280" stroke-width="2" />
<line x1="190" y1="180" x2="270" y2="230" stroke="#6b7280" stroke-width="2" />
<rect x="235" y="40" width="170" height="50" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="320" y="62" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">ROE</text>
<text x="320" y="80" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">NI / Avg Equity</text>
<rect x="115" y="130" width="150" height="50" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="190" y="152" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">ROA</text>
<text x="190" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">NI / Avg Assets</text>
<rect x="375" y="130" width="150" height="50" rx="8" fill="#fef3c7" stroke="#b45309" stroke-width="2" />
<text x="450" y="152" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">Equity Multiplier</text>
<text x="450" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Avg Assets / Avg Equity</text>
<rect x="40" y="230" width="140" height="50" rx="8" fill="#f3e8ff" stroke="#7e22ce" stroke-width="2" />
<text x="110" y="252" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">Net Margin</text>
<text x="110" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">NI / Sales</text>
<rect x="200" y="230" width="140" height="50" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="270" y="252" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111827">Asset Turnover</text>
<text x="270" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Sales / Avg Assets</text>
<text x="320" y="160" text-anchor="middle" font-family="sans-serif" font-size="20" fill="#111827">×</text>
<text x="190" y="260" text-anchor="middle" font-family="sans-serif" font-size="20" fill="#111827">×</text>
</svg>

**Key Points**

- The identity is an algebraic tautology, so the product always equals ROE exactly when consistent definitions are used. Its value is diagnostic, not explanatory by itself.
- ROE can rise through better margins, better asset use, or more leverage. Only the first two reflect improved operating performance.
- Typical strategic archetypes (illustrative, not universal):
  - **High-volume, low-margin firms** such as grocery and discount retail: low NPM, high AT.
  - **High-margin, low-turnover firms** such as luxury goods and capital-intensive pharma: high NPM, low AT.
  - **Banks and insurers:** modest NPM and AT, very high EM.

### Worked Example: Company Alpha

All figures are in USD millions.

| Item | Value |
| --- | --- |
| Revenue | 1,200 |
| EBIT | 168 |
| Interest expense | 28 |
| EBT (168 − 28) | 140 |
| Income tax (25% of EBT) | 35 |
| Net income (140 − 35) | 105 |
| Total assets, beginning / ending | 800 / 880 |
| Equity, beginning / ending | 420 / 460 |
| Average assets | 840 |
| Average equity | 440 |

**Three-step calculation**

| Component | Computation | Result |
| --- | --- | --- |
| NPM | 105 / 1,200 | 8.75% |
| AT | 1,200 / 840 | 1.4286 |
| ROA (NPM × AT) | 8.75% × 1.4286 | 12.50% |
| EM | 840 / 440 | 1.9091 |
| ROE (ROA × EM) | 12.50% × 1.9091 | 23.86% |
| Direct check | 105 / 440 | 23.86% |

**Checkpoint 1:** If Alpha's average equity were 600 instead of 440 (same NI, sales, and average assets), which components change and what is the new ROE? (Answer: only EM changes, to 840 / 600 = 1.40. ROE = 12.5% × 1.40 = 17.5%. Less leverage lowers ROE even though operations are unchanged.)

### The Five-Step Extended DuPont Identity

The three-step form lumps tax and interest effects into NPM. The five-step form separates them by inserting EBT and EBIT:

$$ROE = \underbrace{\frac{NI}{EBT}}_{\text{Tax burden}} \times \underbrace{\frac{EBT}{EBIT}}_{\text{Interest burden}} \times \underbrace{\frac{EBIT}{S}}_{\text{EBIT margin}} \times \underbrace{\frac{S}{\overline{A}}}_{\text{Asset turnover}} \times \underbrace{\frac{\overline{A}}{\overline{E}}}_{\text{Equity multiplier}}$$

| Component | Meaning | Alpha |
| --- | --- | --- |
| Tax burden | Share of pre-tax profit retained after tax (equals $1 - \text{effective tax rate}$) | 105 / 140 = 0.7500 |
| Interest burden | Share of operating profit left after interest | 140 / 168 = 0.8333 |
| EBIT margin | Operating profitability | 168 / 1,200 = 14.00% |
| Asset turnover | Efficiency | 1.4286 |
| Equity multiplier | Leverage | 1.9091 |

Product check: $0.7500 \times 0.8333 \times 0.1400 \times 1.4286 \times 1.9091 = 0.2386$, which matches the 23.86% ROE.

```mermaid
flowchart TD
    ROE["ROE = NI / Avg Equity"] --> TB["Tax Burden<br/>NI / EBT"]
    ROE --> IB["Interest Burden<br/>EBT / EBIT"]
    ROE --> EM["EBIT Margin<br/>EBIT / Sales"]
    ROE --> AT["Asset Turnover<br/>Sales / Avg Assets"]
    ROE --> LV["Equity Multiplier<br/>Avg Assets / Avg Equity"]
    TB --> G1["Tax strategy and rate changes"]
    IB --> G2["Capital structure and borrowing cost"]
    EM --> G3["Pricing, cost control, accounting policy"]
    AT --> G4["Working capital and capital intensity"]
    LV --> G5["Financing mix and buybacks"]
```

**Key Points**

- A burden ratio of 1.0 means the item has no effect. Values below 1.0 reduce ROE.
- Interest burden isolates financing cost. A firm can keep an unchanged EBIT margin yet see its ROE fall because debt costs rose.
- Tax burden isolates tax effects, which are often the least repeatable component of earnings.

### Attributing Changes in ROE Across Periods

The most useful application is explaining why ROE moved. Suppose Alpha's prior-year components were NPM 9.0%, AT 1.30, EM 1.70, giving $ROE = 0.09 \times 1.30 \times 1.70 = 19.89\%$. Current-year ROE is 23.86%, a change of $+3.97$ percentage points (pp).

**Method 1: Sequential substitution.** Replace each prior-year component with its current-year value, one at a time, in a fixed order. The change at each step is that component's contribution.

| Step | ROE after step | Contribution |
| --- | --- | --- |
| Start (prior year) | 19.89% | n/a |
| NPM 9.00% → 8.75% | 19.34% | −0.55 pp |
| AT 1.30 → 1.4286 | 21.25% | +1.91 pp |
| EM 1.70 → 1.9091 | 23.86% | +2.61 pp |
| Total | n/a | +3.97 pp |

Sequential substitution is **order-dependent**. Reordering the steps changes the individual contributions, though the total stays the same.

**Method 2: Log-share allocation (order-independent).** Because the identity is a product, taking logarithms turns it into a sum:

$$\ln\left(\frac{ROE_1}{ROE_0}\right) = \ln\left(\frac{NPM_1}{NPM_0}\right) + \ln\left(\frac{AT_1}{AT_0}\right) + \ln\left(\frac{EM_1}{EM_0}\right)$$

Each log term, divided by the total, gives that driver's share of the change. Applying the shares to the +3.97 pp change:

| Driver | Log change | Share of total | Allocated change |
| --- | --- | --- | --- |
| NPM | −0.0282 | −15.5% | −0.61 pp |
| AT | +0.0943 | +51.8% | +2.06 pp |
| EM | +0.1160 | +63.7% | +2.53 pp |
| Total | +0.1821 | 100% | +3.97 pp |

**Interpretation:** Alpha's margin deteriorated. The ROE gain came entirely from higher asset turnover and higher leverage. About 64% of the log change traces to leverage, which is the lowest-quality source of improvement.

### The Reformulated (Operating vs. Financing) DuPont

The standard decomposition treats all assets and liabilities alike. Many analysts instead reclassify the balance sheet into operating and financing parts, which separates the return from running the business from the return generated by financing choices. The classification itself requires judgment (for example, whether cash is operating or financial).

Definitions:

- **NOA** (net operating assets) = operating assets − operating liabilities
- **NFO** (net financial obligations) = financial liabilities − financial assets
- **CE** (common equity) = NOA − NFO

The reformulated identity is:

$$ROE = RNOA + FLEV \times SPREAD$$

where:

$$RNOA = \frac{\text{After-tax operating income}}{\overline{NOA}}, \quad FLEV = \frac{\overline{NFO}}{\overline{CE}}, \quad SPREAD = RNOA - NBC$$

and $NBC$ (net borrowing cost) = after-tax net financial expense divided by average NFO. RNOA itself decomposes as operating profit margin multiplied by net operating asset turnover.

**Alpha under assumed classifications** (assumptions: average financial debt 250, average financial assets 40, average operating liabilities 150, so average NOA = 840 − 40 − 150 = 650 and average NFO = 250 − 40 = 210):

| Metric | Computation | Result |
| --- | --- | --- |
| After-tax operating income | 168 × (1 − 0.25) | 126 |
| After-tax net financial expense | 28 × (1 − 0.25) | 21 |
| Check: 126 − 21 | n/a | 105 (equals NI) |
| RNOA | 126 / 650 | 19.38% |
| NBC | 21 / 210 | 10.00% |
| SPREAD | 19.38% − 10.00% | 9.38% |
| FLEV | 210 / 440 | 0.4773 |
| ROE | 19.38% + 0.4773 × 9.38% | 23.86% |

**Key Points**

- Leverage amplifies ROE only when RNOA exceeds the net borrowing cost (positive spread). A negative spread means leverage destroys shareholder returns.
- RNOA is the cleaner measure of operating performance, because it is unaffected by how the firm chose to finance itself.

### Application to Earnings Quality and Forensic Analysis

#### Principle

Every DuPont component draws on specific accounts, so each is exposed to specific manipulation techniques. A decomposition cannot prove manipulation, but it localizes where to look and which tests to run.

| Component | Typical numerator or denominator sensitivity | Common distortion channels |
| --- | --- | --- |
| NPM / EBIT margin | Revenue, expense timing, reserves | Premature revenue recognition, expense capitalization, reserve releases, aggressive estimates |
| Asset turnover | Asset base | Impairments (shrinking assets), off-balance-sheet structures, asset sales, receivable build-up |
| Equity multiplier | Debt and equity | Buybacks funded by debt, off-balance-sheet debt, losses eroding equity |
| Interest burden | Interest expense | Capitalized interest, debt classification, structured financing |
| Tax burden | Tax expense | Valuation allowance releases, uncertain tax position reserves, jurisdictional shifting |

#### Red-Flag Patterns

The rightmost columns are heuristics for directing inquiry, not conclusions.

| Pattern in DuPont drivers | Possible benign explanation | Possible manipulation signal [Inference] | Follow-up procedures |
| --- | --- | --- | --- |
| Margin up, turnover down, receivables growing faster than sales | Looser credit terms to enter a new market | Premature or fictitious revenue recognition | DSO trend, contract terms, subsequent cash collections, credit-note activity |
| Margin up while cash-flow margin flat or falling | Working-capital investment for growth | Accrual-based earnings inflation; costs capitalized instead of expensed | Accrual ratios, capex-to-depreciation vs. peers, capitalization policy notes |
| Turnover jumps without sales growth | Disposal of low-return assets | Impairment "big bath", deconsolidation, or sale-leaseback | Impairment notes, consolidation scope changes, off-balance-sheet disclosures |
| ROE up with margin flat, equity multiplier up | Planned recapitalization | Financial engineering masking weak operations | Interest coverage, covenant headroom, buyback funding sources |
| Interest burden improving unusually | Debt refinanced at lower rates | Interest capitalized into assets; non-standard classification of financing costs | Capitalized interest footnote, debt schedule reconciliation |
| Tax burden rising toward 1.0 | Rate cut or one-time credits | Valuation allowance release or reserve reversal lifting NI | Effective tax rate reconciliation, deferred tax movements |

#### Forensic Worked Example: Company Gamma

All figures are in USD millions. Gamma shows three years of rising ROE.

| Metric | Year 1 | Year 2 | Year 3 |
| --- | --- | --- | --- |
| Sales | 1,000 | 1,150 | 1,350 |
| Net income | 60 | 85 | 125 |
| Average assets | 700 | 850 | 1,100 |
| Average equity | 350 | 400 | 450 |
| Net margin | 6.00% | 7.39% | 9.26% |
| Asset turnover | 1.4286 | 1.3529 | 1.2273 |
| Equity multiplier | 2.000 | 2.125 | 2.444 |
| ROE | 17.14% | 21.25% | 27.78% |

Supplementary data:

| Metric | Year 1 | Year 2 | Year 3 |
| --- | --- | --- | --- |
| Year-end receivables | 120 | 190 | 330 |
| DSO (receivables / sales × 365) | 43.8 days | 60.3 days | 89.2 days |
| Cash flow from operations (CFO) | 45 | 50 | 40 |
| CFO / NI | 0.75 | 0.59 | 0.32 |
| CFO margin (CFO / sales) | 4.50% | 4.35% | 2.96% |
| Accrual ratio ((NI − CFO) / avg assets) | 2.14% | 4.12% | 7.73% |

**Reading the evidence:**

1. ROE rose from 17.1% to 27.8%, which looks like strong performance.
2. Margin expanded, but asset turnover fell every year, so the ROE gain is not from efficiency.
3. The equity multiplier rose from 2.0 to 2.44, so leverage contributed.
4. Sales grew 15% and 17%, while receivables grew 58% and 74%. DSO more than doubled.
5. NI nearly doubled while CFO declined, and the accrual ratio climbed.

[Inference] This combination (rising margin, falling turnover, receivables outpacing sales, widening NI-CFO gap) is consistent with aggressive revenue recognition, though it can also arise from a legitimate shift to longer credit terms. Verification requires testing of contracts, shipment records, customer confirmations, and post-year-end collections.

```mermaid
flowchart LR
    A["Compute 3-step and 5-step DuPont for each period"] --> B["Attribute change in ROE to drivers"]
    B --> C{"Dominant driver?"}
    C -->|Margin| D["Test revenue recognition, expense capitalization, reserves"]
    C -->|Turnover| E["Test asset base, impairments, receivables, off-balance-sheet items"]
    C -->|Leverage| F["Test debt, buybacks, covenants, off-balance-sheet debt"]
    C -->|Tax or interest| G["Test tax reconciliation and interest capitalization"]
    D --> H["Compare to cash flow and peer benchmarks"]
    E --> H
    F --> H
    G --> H
    H --> I["Document findings and escalate"]
```

#### Connection to the Beneish M-Score

The Beneish M-Score uses eight indices: DSRI (receivables vs. sales), GMI (gross margin), AQI (asset quality), SGI (sales growth), DEPI (depreciation), SGAI (SG&A), LVGI (leverage), and TATA (total accruals to total assets). Several map directly onto DuPont drivers:

| DuPont driver | Related Beneish index |
| --- | --- |
| Net or EBIT margin | GMI, SGAI, DEPI |
| Asset turnover | DSRI, AQI, SGI |
| Equity multiplier | LVGI |
| NI vs. cash flow gap | TATA |

DuPont analysis gives the narrative structure. Beneish-style indices supply the statistical screening.

### Implementation

```python
from dataclasses import dataclass

@dataclass
class Period:
    revenue: float
    ebit: float
    interest_expense: float
    income_tax: float
    assets_begin: float
    assets_end: float
    equity_begin: float
    equity_end: float

def dupont_five_step(p: Period) -> dict:
    ebt = p.ebit - p.interest_expense
    net_income = ebt - p.income_tax
    avg_assets = (p.assets_begin + p.assets_end) / 2
    avg_equity = (p.equity_begin + p.equity_end) / 2

    tax_burden = net_income / ebt
    interest_burden = ebt / p.ebit
    ebit_margin = p.ebit / p.revenue
    asset_turnover = p.revenue / avg_assets
    equity_multiplier = avg_assets / avg_equity

    roe_product = (tax_burden * interest_burden * ebit_margin
                   * asset_turnover * equity_multiplier)
    roe_direct = net_income / avg_equity
    assert abs(roe_product - roe_direct) < 1e-12  # identity check

    return {
        "tax_burden": tax_burden,
        "interest_burden": interest_burden,
        "ebit_margin": ebit_margin,
        "asset_turnover": asset_turnover,
        "equity_multiplier": equity_multiplier,
        "roe": roe_direct,
    }

alpha = Period(1200, 168, 28, 35, 800, 880, 420, 460)
for name, value in dupont_five_step(alpha).items():
    print(f"{name:<18}{value:.4f}")
```

**Output**



```
tax_burden        0.7500
interest_burden   0.8333
ebit_margin       0.1400
asset_turnover    1.4286
equity_multiplier 1.9091
roe               0.2386
```

### Common Pitfalls

1. **Mixing ending and average balances.** Using year-end figures changes the result. For Alpha, ROE on ending equity is $\frac{105}{460} = 22.83\%$ versus 23.86% on average equity. Use one convention consistently across periods and peers.
2. **Negative or near-zero equity.** After large buybacks or sustained losses, equity can be small or negative, making EM and ROE uninterpretable. Use RNOA or ROA instead.
3. **Non-recurring items.** One-off gains, impairments, and discontinued operations distort NPM. Decompose core (recurring) earnings alongside reported earnings.
4. **Preferred stock and noncontrolling interests.** For common-shareholder ROE, use NI attributable to common shareholders divided by average common equity.
5. **Accounting-policy differences.** Inventory method, depreciation policy, and lease accounting (IFRS 16 splits lease cost into depreciation and interest, while US GAAP operating leases keep a single operating expense) change margins and asset bases. Normalize before comparing firms.
6. **Seasonality.** Annualizing quarterly figures can mislead when sales or balances are seasonal. Use trailing twelve months.
7. **Ignoring the tautology.** The product always reconciles, so a decomposition cannot show that a driver is "good" or "bad" without industry and trend context.
8. **Comparing across business models.** A bank's EM and a retailer's EM are not comparable.

### Link to Sustainable Growth

ROE also constrains how fast a firm can grow without external equity. With retention ratio $b = 1 - \text{payout ratio}$:

$$g_{\text{sustainable}} = ROE \times b$$

Using the DuPont drivers, a firm can raise sustainable growth through margin, turnover, leverage, or retention. Growth that depends mainly on leverage and retention is financially riskier than growth driven by margins and turnover. Definitions vary by whether beginning or average equity is used.

### Checkpoint Exercises

**Exercise 1.** A firm has NPM 5%, AT 2.2, and EM 1.8. Compute ROE and ROA.

*Answer:* ROA = 5% × 2.2 = 11.0%. ROE = 11.0% × 1.8 = 19.8%.

**Exercise 2.** A firm's ROE rises from 15% to 18%, with NPM and AT unchanged. What happened?

*Answer:* EM rose by a factor of 1.2 (18 / 15), meaning more leverage and no operational improvement.

**Exercise 3.** A firm has EBIT 200, interest 50, tax 37.5, and sales 1,000. Compute tax burden, interest burden, and EBIT margin.

*Answer:* EBT = 150, NI = 112.5. Tax burden = 112.5 / 150 = 0.75. Interest burden = 150 / 200 = 0.75. EBIT margin = 20%.

**Exercise 4.** Gamma's equity multiplier rises while receivables outgrow sales. Name two additional procedures you would perform.

*Answer (examples):* Test cut-off at period end and confirm balances directly with major customers. Analyze subsequent collections and credit notes issued after year-end.

### Conclusion

The DuPont decomposition converts a single return figure into a diagnostic map of margin, efficiency, leverage, interest, and tax effects. For financial analysts it reveals what actually drives returns. For forensic accountants it narrows where to apply detailed testing, especially when the drivers diverge from cash-based measures. Its limits are that it is an accounting identity dependent on reported numbers, it requires consistent definitions, and it identifies where to investigate but does not prove manipulation.

**Related Topics**

- Return on Invested Capital (ROIC) and economic profit
- Beneish M-Score construction and calibration
- Accrual analysis (balance-sheet and cash-flow approaches)
- Cash-flow-based quality metrics (CFO/NI, free cash flow conversion)
- Comparative common-size and trend analysis
- Revenue recognition manipulation and detection under ASC 606 / IFRS 15
- Off-balance-sheet financing and lease accounting effects on ratios
- Pro forma and non-GAAP earnings reconciliation
- Sustainable and internal growth rate modeling