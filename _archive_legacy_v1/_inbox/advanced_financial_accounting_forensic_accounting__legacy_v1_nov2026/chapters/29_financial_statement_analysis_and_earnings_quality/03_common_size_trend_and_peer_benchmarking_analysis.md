## Common Size, Trend, and Peer Benchmarking Analysis


Common size analysis, trend analysis, and peer benchmarking are three complementary techniques for turning raw financial statement amounts into comparable, interpretable measures. Common size analysis removes the effect of scale by expressing each line item as a percentage of a base figure. Trend analysis removes the effect of time by expressing each period relative to a base period or the prior period. Peer benchmarking removes the effect of context by comparing a firm against a relevant reference group. In forensic accounting, the three techniques together reveal structural shifts, abnormal movements, and departures from industry norms that warrant detailed testing.

### Prerequisites

| Prerequisite | One-sentence refresher |
| --- | --- |
| Income statement, balance sheet, cash flow statement | The three primary statements: performance over a period (flow), financial position at a point in time (stock), and cash movements by activity. |
| Ratio | One number divided by another, which makes amounts of different sizes comparable. |
| Percentage change | $\frac{\text{New} - \text{Old}}{\text{Old}} \times 100$. It measures movement relative to the starting value. |
| Base (denominator) | The figure against which other figures are measured. The choice of base determines what the percentage means. |
| Mean, median, quartile | The mean is the arithmetic average. The median is the middle value when sorted. Quartiles split sorted data into four equal groups. |
| Standard deviation | A measure of how widely values are spread around their mean. |
| Peer group | A set of firms with similar business models, size, geography, and accounting regimes. |

**Checkpoint 0:** Revenue rises from 500 to 560. What is the percentage change? (Answer: $\frac{560 - 500}{500} = 12\%$.)

### Concrete Motivation Before Formulas

Two companies report operating expenses of 90 and 9,000. The raw numbers say nothing about which firm manages costs better. If the first has revenue of 300 and the second has revenue of 60,000, the expense ratios are 30% and 15%. The second firm is more cost-efficient despite the far larger absolute figure. Common size analysis is the tool that exposes this.

Now consider one firm whose selling, general, and administrative (SG&A) expense is 12% of revenue this year. Whether that is good or bad depends on two further questions:

1. What was it in prior years? (Trend)
2. What do comparable firms report? (Benchmarking)

### Part 1: Common Size Analysis

#### Definition and Base Selection

A **common size statement** expresses every line item as a percentage of a single base amount within the same statement.

| Statement | Standard base | Meaning of each percentage |
| --- | --- | --- |
| Income statement | Net revenue (sales) | Share of each unit of revenue consumed by, or retained after, each item |
| Balance sheet | Total assets (equivalently, total liabilities plus equity) | Share of the asset base or financing mix represented by each item |
| Cash flow statement | Net revenue, or total cash inflows, or total operating cash flow (varies by analyst) | Proportion of cash generated or used by each activity |

$$\text{Common size \%}_i = \frac{\text{Line item}_i}{\text{Base}} \times 100$$

This is called **vertical analysis** because the comparison runs down a single column within one period.

#### Worked Example: Company Delta (Income Statement)

All figures are in USD millions.

| Line item | Year 1 | % of revenue | Year 2 | % of revenue | Change in share (pp) |
| --- | --- | --- | --- | --- | --- |
| Revenue | 2,000 | 100.0% | 2,400 | 100.0% | n/a |
| Cost of goods sold | 1,200 | 60.0% | 1,500 | 62.5% | +2.5 |
| Gross profit | 800 | 40.0% | 900 | 37.5% | −2.5 |
| SG&A | 360 | 18.0% | 360 | 15.0% | −3.0 |
| Depreciation and amortization | 100 | 5.0% | 96 | 4.0% | −1.0 |
| Operating income (EBIT) | 340 | 17.0% | 444 | 18.5% | +1.5 |
| Interest expense | 40 | 2.0% | 48 | 2.0% | 0.0 |
| Pre-tax income | 300 | 15.0% | 396 | 16.5% | +1.5 |
| Income tax (25%) | 75 | 3.75% | 99 | 4.125% | +0.375 |
| Net income | 225 | 11.25% | 297 | 12.375% | +1.125 |

**Reading the table**

1. Revenue grew 20%. Gross margin shrank by 2.5 percentage points (pp), so the cost of production consumed more of each sales unit.
2. SG&A was flat in dollars (360 to 360) while revenue grew 20%, so its share fell 3.0 pp. This single item more than offset the gross margin decline and drove the improvement in operating margin.
3. Depreciation fell in dollars (100 to 96) while sales rose, which is unusual for a growing business.

[Inference] The pattern of flat SG&A and falling depreciation amid rapid growth is consistent with possible cost capitalization or deferral of discretionary spending. It can also reflect genuine efficiency, asset disposals, or fully depreciated assets. The data alone cannot distinguish these explanations.

**Checkpoint 1:** If Delta's Year 2 SG&A had grown in line with revenue (to 432), what would operating income and EBIT margin have been? (Answer: Operating income = 900 − 432 − 96 = 372. EBIT margin = 372 / 2,400 = 15.5%, so the apparent margin gain disappears.)

#### Worked Example: Company Delta (Balance Sheet)

| Line item | Year 1 | % of total assets | Year 2 | % of total assets | Change in share (pp) |
| --- | --- | --- | --- | --- | --- |
| Cash | 200 | 12.5% | 150 | 7.5% | −5.0 |
| Accounts receivable | 240 | 15.0% | 440 | 22.0% | +7.0 |
| Inventory | 260 | 16.25% | 330 | 16.5% | +0.25 |
| Property, plant, and equipment (net) | 700 | 43.75% | 760 | 38.0% | −5.75 |
| Capitalized development costs and other intangibles | 120 | 7.5% | 200 | 10.0% | +2.5 |
| Other assets | 80 | 5.0% | 120 | 6.0% | +1.0 |
| Total assets | 1,600 | 100.0% | 2,000 | 100.0% | n/a |
| Current liabilities | 380 | 23.75% | 520 | 26.0% | +2.25 |
| Long-term debt | 500 | 31.25% | 700 | 35.0% | +3.75 |
| Shareholders' equity | 720 | 45.0% | 780 | 39.0% | −6.0 |
| Total liabilities and equity | 1,600 | 100.0% | 2,000 | 100.0% | n/a |

**Reading the table**

- Receivables grew from 15% to 22% of assets. They grew 83% while revenue grew 20%.
- Cash fell from 12.5% to 7.5% despite higher reported profit, which suggests earnings are not converting to cash.
- Capitalized development costs rose 67%, which links back to the income statement observation that expenses appear suppressed.
- The equity share fell from 45% to 39%, meaning increased reliance on debt.

```mermaid
flowchart TD
    A["Common size income statement:<br/>SG&A share down, D&A share down"] --> D["Possible expense deferral or capitalization"]
    B["Common size balance sheet:<br/>Intangibles share up"] --> D
    C["Common size balance sheet:<br/>Receivables share up, cash share down"] --> E["Possible aggressive revenue recognition<br/>or weakening collections"]
    D --> F["Targeted tests: capitalization policy,<br/>development cost schedules, useful lives"]
    E --> G["Targeted tests: aging, DSO, cut-off,<br/>customer confirmations"]
```

#### Common Size Cash Flow Statement

Cash flow items can be expressed as a percentage of revenue or of operating cash flow. A common forensic use is the ratio of operating cash flow (CFO) to net income, and the share of CFO relative to investing and financing flows.

| Item (Delta, Year 2) | Amount | % of revenue |
| --- | --- | --- |
| Net income | 297 | 12.4% |
| Cash flow from operations | 180 | 7.5% |
| Capital expenditures | (210) | (8.75%) |
| Free cash flow (CFO − capex) | (30) | (1.25%) |

Delta reports a 12.4% net margin but a 7.5% operating cash margin, and free cash flow is negative.

**Key Points**

- Base choice matters. Using total assets for the balance sheet is standard, but analysts sometimes use revenue to compare asset intensity. State the base explicitly.
- Percentages compare shares, so a falling share can result from a numerator decline or a denominator increase. Always check the underlying dollar amounts.
- Report changes in shares as **percentage points (pp)**, not percent, to avoid confusing a change of 2.5 pp with a change of 2.5%.

### Part 2: Trend Analysis

#### Horizontal Analysis: Year-over-Year Change

**Horizontal analysis** compares the same line item across periods.

$$\text{YoY change \%} = \frac{X_t - X_{t-1}}{X_{t-1}} \times 100$$

#### Index-Number (Base-Year) Analysis

Index analysis fixes a base period at 100 and expresses all later values relative to it:

$$\text{Index}_t = \frac{X_t}{X_0} \times 100$$

where $X_0$ is the base-period value. Indexing makes growth rates comparable across line items of very different magnitudes.

**Worked example: Company Epsilon (five years, USD millions)**

| Item | Y1 | Y2 | Y3 | Y4 | Y5 |
| --- | --- | --- | --- | --- | --- |
| Revenue | 800 | 880 | 968 | 1,065 | 1,172 |
| Receivables | 100 | 125 | 165 | 225 | 310 |
| Inventory | 120 | 132 | 150 | 175 | 215 |
| Net income | 64 | 74 | 85 | 100 | 118 |
| Operating cash flow | 60 | 65 | 66 | 64 | 58 |

| Item | Y1 index | Y2 index | Y3 index | Y4 index | Y5 index |
| --- | --- | --- | --- | --- | --- |
| Revenue | 100 | 110 | 121 | 133 | 147 |
| Receivables | 100 | 125 | 165 | 225 | 310 |
| Inventory | 100 | 110 | 125 | 146 | 179 |
| Net income | 100 | 116 | 133 | 156 | 184 |
| Operating cash flow | 100 | 108 | 110 | 107 | 97 |

(Indexes are rounded to the nearest whole number.)

**Reading the table**

- Revenue grew 47% over four years. Receivables grew 210%, more than four times faster.
- Net income index (184) diverges strongly from the operating cash flow index (97). Reported earnings nearly doubled while operating cash declined.
- Inventory growth also outpaces sales.

[Inference] Receivables and inventory growing faster than revenue, together with earnings diverging from cash flow, are consistent with channel stuffing, aggressive revenue recognition, or deteriorating collection quality. Slow-moving inventory and extended credit terms are also legitimate explanations that require verification.

#### Compound Annual Growth Rate (CAGR)

$$CAGR = \left(\frac{X_n}{X_0}\right)^{\frac{1}{n}} - 1$$

where $n$ is the number of periods between $X_0$ and $X_n$.

| Item (Epsilon) | Computation | CAGR (4 periods) |
| --- | --- | --- |
| Revenue | $(1172/800)^{1/4} - 1$ | 10.0% |
| Receivables | $(310/100)^{1/4} - 1$ | 32.7% |
| Net income | $(118/64)^{1/4} - 1$ | 16.5% |
| Operating cash flow | $(58/60)^{1/4} - 1$ | −0.8% |

#### Growth-Gap Diagnostics

A useful screen compares growth rates of related items.

| Diagnostic | Formula | Concern when |
| --- | --- | --- |
| Receivables growth minus revenue growth | $g_{AR} - g_{Rev}$ | Persistently positive and large |
| Inventory growth minus COGS growth | $g_{Inv} - g_{COGS}$ | Persistently positive and large |
| Net income growth minus CFO growth | $g_{NI} - g_{CFO}$ | Persistently positive and large |
| Capex growth minus depreciation growth | $g_{Capex} - g_{Dep}$ | Capex rises while depreciation expense falls |
| Revenue growth minus industry growth | $g_{Rev} - g_{Ind}$ | Firm sharply outgrows peers without a clear driver |

**Epsilon Year 5 gap:** $g_{AR} = \frac{310 - 225}{225} = 37.8\%$ and $g_{Rev} = \frac{1172 - 1065}{1065} = 10.0\%$. The gap is 27.8 pp.

#### Trend Pitfalls

1. **Small-base distortion.** A change from 2 to 6 is +200% but may be immaterial. Pair percentages with absolute amounts.
2. **Sign changes.** Percentage change is meaningless when the base is zero or the sign flips (for example, a loss turning into a profit). Report the absolute change instead.
3. **Inflation.** In high-inflation environments, nominal growth overstates real growth. Consider deflating, or use constant-currency figures where disclosed.
4. **Acquisitions and disposals.** Reported growth includes acquired revenue. Separate organic from inorganic growth using segment and acquisition notes.
5. **Accounting changes and restatements.** A change in accounting policy, such as revenue recognition standards or lease accounting, breaks comparability. Use restated comparatives or adjust manually.
6. **Fiscal calendar changes.** A 53-week year or a changed year-end distorts growth rates.
7. **Cherry-picked base year.** Choosing an unusually weak or strong base year can exaggerate or hide trends. Test multiple base years.

**Checkpoint 2:** A firm's revenue index goes 100, 105, 112, 120 while receivables index goes 100, 110, 125, 150. Which indicator is a concern and why? (Answer: Receivables are growing much faster than revenue, so collection quality or revenue recognition should be examined.)

### Part 3: Peer Benchmarking Analysis

#### Purpose

Benchmarking places a firm's ratios and common size percentages against a reference group. It answers whether a value is unusual for the industry, not merely whether it changed.

#### Step 1: Define the Peer Group

| Selection criterion | Why it matters |
| --- | --- |
| Industry classification (for example, GICS, SIC, NAICS) | Similar economics and cost structures |
| Business model and customer type | Distribution channels and contract terms drive receivables, margins, and revenue timing |
| Size (revenue or assets) | Scale affects margins, working capital, and financing access |
| Geography and currency | Tax rates, regulation, and inflation differ |
| Accounting framework (IFRS vs. US GAAP, and local variants) | Differences in recognition and measurement alter reported ratios |
| Life-cycle stage | Growth-stage and mature firms differ in capex and margins |
| Fiscal year-end | Alignment reduces seasonal distortion |

Peer selection is partly subjective. Document the criteria and test sensitivity by changing the peer set.

#### Step 2: Normalize Accounting Differences

Before comparing, adjust for known differences. Examples:

- Convert operating leases to a common treatment where frameworks differ.
- Align inventory cost-flow assumptions where disclosures permit (for example, adding back a LIFO reserve to approximate FIFO).
- Remove non-recurring items.
- Classify interest, dividends, and cash flows consistently.

#### Step 3: Compute Peer Statistics

Use robust statistics. Outliers can distort the mean, so the median and quartiles are generally preferred.

| Statistic | Use |
| --- | --- |
| Median | Typical peer value, robust to outliers |
| 25th and 75th percentiles | Interquartile range (IQR), the "normal" band |
| Mean | Reference only, sensitive to outliers |
| Standard deviation | Used for z-scores |

**Z-score of the target firm:**

$$z = \frac{x - \mu}{\sigma}$$

where $x$ is the firm's value, $\mu$ is the peer mean, and $\sigma$ is the peer standard deviation. A common screening convention flags $|z| > 2$ (a convention, not a statistical proof of anomaly). With small peer sets, z-scores are unstable, and percentile rank or IQR comparison is more reliable.

**Robust variant using median and IQR:**

$$\text{Robust score} = \frac{x - \text{Median}}{\text{IQR}}$$

#### Worked Example: Company Zeta vs. Peers

Zeta is benchmarked against six peers. All peers are in the same industry, similar size, and report under the same framework.

| Metric | Zeta | Peer 1 | Peer 2 | Peer 3 | Peer 4 | Peer 5 | Peer 6 |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Gross margin | 46% | 38% | 40% | 35% | 41% | 37% | 39% |
| DSO (days) | 92 | 48 | 55 | 51 | 60 | 46 | 52 |
| Inventory turnover | 3.1 | 5.2 | 4.8 | 5.5 | 4.6 | 5.0 | 5.1 |
| SG&A / revenue | 11% | 19% | 17% | 21% | 18% | 20% | 18% |
| CFO / net income | 0.45 | 0.95 | 1.05 | 0.90 | 1.10 | 0.98 | 1.00 |

**Peer statistics (six peers)**

Peer statistics are computed on the six peers only, excluding Zeta. The sample standard deviation is used.

| Metric | Peer median | Peer mean | Peer sample std. dev. | Zeta | Zeta z-score |
| --- | --- | --- | --- | --- | --- |
| Gross margin | 38.5% | 38.3% | 2.07 pp | 46% | +3.7 |
| DSO (days) | 51.5 | 52.0 | 5.01 | 92 | +8.0 |
| Inventory turnover | 5.05 | 5.03 | 0.32 | 3.1 | −6.0 |
| SG&A / revenue | 18.5% | 18.8% | 1.47 pp | 11% | −5.3 |
| CFO / net income | 0.99 | 1.00 | 0.07 | 0.45 | −7.9 |

**Reading the benchmark**

1. Zeta reports a gross margin about 7.5 pp above the peer median, while its inventory turns slowly and its receivables take far longer to collect than any peer.
2. SG&A as a share of revenue is far below every peer.
3. Operating cash flow covers less than half of net income, while every peer is near 1.0.

[Inference] A firm that reports unusually high margins and unusually low expense ratios, yet converts little of its earnings to cash, is consistent with several possible patterns: aggressive revenue recognition, expense capitalization, understated reserves, or a genuinely different business model. Peer statistics identify an outlier but do not by themselves establish why. A six-firm peer set is also small, so z-scores should be treated as indicative only.

```mermaid
flowchart LR
    A["Define peer group"] --> B["Normalize accounting differences"]
    B --> C["Compute ratios and common size metrics"]
    C --> D["Compute peer median, IQR, z-scores"]
    D --> E{"Outlier on one or more metrics?"}
    E -->|No| F["Document and monitor"]
    E -->|Yes| G["Form hypotheses: benign vs. manipulation"]
    G --> H["Corroborate with trend, cash flow, notes, non-financial data"]
    H --> I["Targeted forensic tests"]
```

#### Benchmarking Against Internal Targets and Prior Self

Benchmarks can also be internal: budget versus actual, segment versus segment, or subsidiary versus subsidiary. Unusually smooth performance relative to peers, or the same percentage variance across periods, can itself warrant attention.

**Checkpoint 3:** Zeta's gross margin is 46% and the six-peer mean and standard deviation are 38.3% and 2.07 pp. Verify the z-score. (Answer: $\frac{46 - 38.3}{2.07} = 3.72$, rounded to +3.7.)

### Integrating the Three Techniques

| Technique | Question answered | Limitation if used alone |
| --- | --- | --- |
| Common size | How is the firm structured at a point in time? | Does not show change or context |
| Trend | How has the firm changed? | Cannot tell whether the level is reasonable |
| Peer benchmarking | How does the firm compare with similar firms? | Peer set may be flawed or small |

**Recommended integrated workflow**

1. Prepare comparable data (restated figures, consistent definitions, normalized accounting).
2. Build common size statements for each period.
3. Compute YoY changes, indices, CAGRs, and growth gaps.
4. Compute ratios and benchmark them against peers.
5. Triangulate: a flag that appears in all three views is far more significant than one appearing in a single view.
6. Cross-check against the cash flow statement and non-financial indicators (headcount, units shipped, capacity, web traffic, and similar operating data).
7. Document hypotheses, including benign explanations, then design targeted procedures.

**Triangulation example (Zeta, receivables)**

| View | Observation |
| --- | --- |
| Common size | Receivables are a far larger share of assets than at typical peers. |
| Trend | Receivables growth outpaces revenue growth in consecutive years. |
| Benchmark | DSO is far above the peer median. |

Agreement across all three views raises the priority of an audit or forensic review of the receivables and related revenue.

### Statistical Screening Add-Ons

#### Benford's Law (supporting test)

Benford's Law describes the expected frequency of leading digits in many naturally occurring numerical datasets:

$$P(d) = \log_{10}\left(1 + \frac{1}{d}\right), \quad d = 1, 2, \ldots, 9$$

so the digit 1 should lead about 30.1% of the time. It can be applied to large populations of transactions or line items, but it is unsuitable for data with imposed limits or assigned numbers. Deviation indicates a population worth examining, not proof of manipulation.

#### Smoothness and Rounding Tests [Inference]

Earnings that show unusually low variability relative to cash flows or relative to peers may indicate earnings management. Reported earnings that cluster just above thresholds (zero profit, prior-year earnings, analyst forecasts) have been documented in academic research as a possible indicator, though no single pattern is conclusive.

### Implementation

```python
import statistics as st

def common_size(items: dict, base: float) -> dict:
    return {k: v / base * 100 for k, v in items.items()}

def yoy(series: list) -> list:
    return [(series[i] - series[i - 1]) / series[i - 1] * 100
            for i in range(1, len(series))]

def index_series(series: list) -> list:
    return [x / series[0] * 100 for x in series]

def cagr(first: float, last: float, periods: int) -> float:
    return ((last / first) ** (1 / periods) - 1) * 100

def zscore_vs_peers(value: float, peers: list) -> float:
    mu = st.mean(peers)
    sd = st.stdev(peers)  # sample standard deviation
    return (value - mu) / sd

# Delta income statement, Year 2
delta_y2 = {"COGS": 1500, "SG&A": 360, "D&A": 96, "Net income": 297}
print({k: round(v, 2) for k, v in common_size(delta_y2, 2400).items()})

# Epsilon series
receivables = [100, 125, 165, 225, 310]
revenue = [800, 880, 968, 1065, 1172]
print([round(x) for x in index_series(receivables)])
print(round(cagr(revenue[0], revenue[-1], 4), 1))

# Zeta DSO vs. peers
peers_dso = [48, 55, 51, 60, 46, 52]
print(round(zscore_vs_peers(92, peers_dso), 1))
```

**Output**



```
{'COGS': 62.5, 'SG&A': 15.0, 'D&A': 4.0, 'Net income': 12.38}
[100, 125, 165, 225, 310]
10.0
8.0
```

(Output reflects standard Python rounding. Exact digits can differ slightly by interpreter and floating-point behavior.)

### Common Pitfalls

1. **Treating a flag as a conclusion.** Outliers and trend breaks generate hypotheses, not findings.
2. **Poor peer selection.** Comparing a vertically integrated firm with a pure assembler produces misleading margin gaps.
3. **Ignoring accounting framework differences.** Lease, development cost, and revenue recognition treatments differ across frameworks.
4. **Using percentage change when the base is tiny, zero, or negative.**
5. **Mean-based benchmarks with outliers.** One extreme peer can distort the mean and standard deviation. Prefer median and IQR, and test with and without the extreme.
6. **Survivorship bias.** A peer set of currently listed firms excludes failed competitors, which may bias benchmarks toward healthier firms.
7. **Ignoring size effects on ratios.** Small firms commonly show greater ratio volatility.
8. **Mixing periods.** Compare firms on aligned fiscal periods or on trailing twelve months.
9. **Overlooking segment mix.** A consolidated ratio is a weighted blend, so a mix shift between high- and low-margin segments can change consolidated margins with no change in segment performance. Use segment disclosures to separate mix from rate effects.
10. **Single-period snapshots.** Common size and benchmarks from one year miss deterioration or improvement. Use multiple years.

### Checkpoint Exercises

**Exercise 1.** A firm's revenue is 5,000 and marketing expense is 650. Compute the common size percentage. *Answer:* 650 / 5,000 = 13.0%.

**Exercise 2.** Inventory moves from 200 to 260 to 338 over three years. Compute YoY growth for each year and the index for Year 3 (base Year 1 = 100). *Answer:* Year 2 growth = 30%. Year 3 growth = 30%. Year 3 index = 338 / 200 × 100 = 169.

**Exercise 3.** Peer gross margins are 30%, 32%, 34%, 36%, and 38%. The target reports 45%. Compute the peer mean and sample standard deviation, and the z-score. *Answer:* Mean = 34%. Sample standard deviation = $\sqrt{\frac{16 + 4 + 0 + 4 + 16}{4}} = \sqrt{10} \approx 3.16$ pp. Z-score = $\frac{45 - 34}{3.16} \approx 3.48$.

**Exercise 4.** A firm's balance sheet shows goodwill rising from 8% to 19% of total assets over three years, and the firm has made several acquisitions. Which additional item would you compare against peers? *Answer (example):* Compare the ratio of goodwill and intangibles to total assets against acquisitive peers, and review the impairment history and the purchase price allocation disclosures.

**Exercise 5.** Revenue grows 4% while the peer median grows 4.5%, yet the firm's reported net margin is the highest in the group by 8 pp. Give two benign and two concerning explanations. *Answer (examples):* Benign: a premium product mix, or recent cost restructuring. Concerning: expense capitalization, or under-reserving for bad debts or warranties.

### Conclusion

Common size analysis exposes structure, trend analysis exposes change, and peer benchmarking exposes relative position. Each is simple on its own. Their value rises sharply when they are combined and cross-checked against cash flows and non-financial data. For forensic purposes, the objective is to convert a large body of financial data into a short list of specific, testable questions. Every flagged anomaly needs a documented set of benign and adverse explanations, and the numbers alone cannot decide between them. Corroborating evidence from contracts, records, interviews, and independent sources is required.

**Related Topics**

- DuPont decomposition of returns
- Beneish M-Score construction and calibration
- Accrual quality models (Jones and modified Jones models)
- Cash flow quality metrics (CFO/NI, free cash flow conversion)
- Benford's Law testing in forensic accounting
- Segment analysis and mix versus rate decomposition
- Revenue recognition manipulation under ASC 606 / IFRS 15
- Normalizing financial statements for lease, inventory, and R&D differences
- Statistical outlier detection and robust statistics for financial data