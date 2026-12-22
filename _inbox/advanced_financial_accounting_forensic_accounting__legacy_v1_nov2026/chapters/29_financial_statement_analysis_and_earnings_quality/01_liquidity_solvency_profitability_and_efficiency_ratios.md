## Liquidity, Solvency, Profitability, and Efficiency Ratios


### Purpose and Scope

Ratio analysis converts financial statement line items into comparable measures of an entity's ability to meet obligations, finance its operations, earn returns and use its resources. Four families of ratios cover most of this ground:

| Family | Core question | Typical users |
| --- | --- | --- |
| Liquidity | Can the entity meet obligations due in the next operating cycle or year? | Suppliers, short-term lenders, treasury |
| Solvency | Can the entity meet obligations over the long term and absorb losses? | Bondholders, lenders, rating analysts |
| Profitability | How much return does the entity earn on sales, assets, capital and equity? | Investors, management, analysts |
| Efficiency (activity) | How effectively does the entity convert resources into sales and cash? | Management, credit analysts, operations |

For forensic accountants and earnings-quality analysts, ratios have a second purpose. They are screening tools. A change in a ratio that cannot be explained by operations, such as receivables growing faster than sales, can point to aggressive revenue recognition, window dressing or cash flow manipulation.

This reference covers:

- the analytical framework and its limits
- formulas, interpretation and drivers for each ratio family
- a worked illustration with a single dataset and complete calculations
- DuPont decomposition
- adjustments for accounting differences (leases, LIFO, supplier finance)
- covenant headroom analysis
- forensic and earnings-quality applications

**Accuracy note:** Ratio benchmarks are rules of thumb that vary by industry, business model, accounting framework and economic cycle. Statements about "good" or "bad" levels are [Inference] unless tied to a specific contractual covenant. Behavior of reported figures may vary by accounting policy and jurisdiction.

---

### Analytical Framework

#### Steps in Ratio Analysis

1. **Define the purpose** (credit decision, valuation, fraud screening, performance review).
2. **Gather and read the financial statements and notes,** including accounting policies, segment data, leases, debt terms and contingencies.
3. **Adjust for comparability** (accounting policy differences, non-recurring items, off-balance-sheet obligations).
4. **Compute ratios** consistently, stating whether year-end or average balances are used.
5. **Compare** across time (trend), against peers (cross-sectional) and against internal targets or covenants.
6. **Decompose and interrogate** changes by driver, such as margin, turnover or leverage.
7. **Corroborate** with cash flow data, notes and non-financial information.
8. **Conclude** with a view on strengths, weaknesses and items requiring follow-up.

#### Conventions

- **Year-end versus average balances:** Flow-to-stock ratios (return on equity, turnover) are more representative when computed on average balances, especially for growing or seasonal businesses. Point-in-time ratios (current ratio) use year-end balances. State the convention explicitly.
- **Days in the year:** 365 (or 360) is used for days-based ratios. Consistency matters more than the choice.
- **Interest-bearing debt:** include short-term borrowings, current portion of long-term debt and long-term borrowings. Decide whether lease liabilities are included, and apply the choice consistently.
- **Net income attributable:** for entities with non-controlling interests, specify whether ratios use consolidated or parent-attributable figures.

---

### Running Illustration: Meridian Components Inc.

All worked calculations in this reference use the following dataset ($ millions, except per-share data). The entity is fictional and the numbers are illustrative.

**Income statement**

| Item | Year 1 | Year 2 |
| --- | --- | --- |
| Revenue | 1,000 | 1,200 |
| Cost of goods sold (COGS) | 640 | 780 |
| Gross profit | 360 | 420 |
| Selling, general and administrative (SG&A) | 215 | 230 |
| Operating income (EBIT) | 145 | 190 |
| Interest expense | 25 | 30 |
| Pre-tax income | 120 | 160 |
| Income tax | 30 | 40 |
| Net income | 90 | 120 |
| Depreciation and amortization (included in COGS and SG&A) | 50 | 60 |
| EBITDA | 195 | 250 |
| Dividends declared | 30 | 36 |
| Weighted average shares (millions) | 100 | 100 |

**Balance sheet (year-end)**

| Item | Year 1 | Year 2 |
| --- | --- | --- |
| Cash and equivalents | 70 | 90 |
| Marketable securities | 20 | 30 |
| Accounts receivable, net | 150 | 200 |
| Inventory | 180 | 240 |
| Prepaid and other current assets | 30 | 40 |
| **Total current assets** | **450** | **600** |
| Property, plant and equipment, net | 600 | 664 |
| Goodwill and intangibles | 150 | 150 |
| Other non-current assets | 50 | 50 |
| **Total assets** | **1,250** | **1,464** |
| Accounts payable | 110 | 150 |
| Accrued liabilities | 55 | 70 |
| Short-term debt and current portion of long-term debt | 60 | 90 |
| Other current liabilities | 15 | 20 |
| **Total current liabilities** | **240** | **330** |
| Long-term debt | 350 | 390 |
| Other non-current liabilities | 60 | 60 |
| **Total liabilities** | **650** | **780** |
| **Shareholders' equity** | **600** | **684** |

**Year 2 cash flow summary:** cash flow from operations (CFO) 120; capital expenditure 124; purchase of marketable securities 10; dividends paid 36; net borrowing 70; net increase in cash 20. Assumed interest paid 30 and income taxes paid 40.

**Derived figures used below:**

- Total debt: Year 1 = 410; Year 2 = 480
- Cash and securities: Year 1 = 90; Year 2 = 120
- Net debt: Year 1 = 320; Year 2 = 360
- Average total assets (Year 2) = (1,250 + 1,464) / 2 = 1,357
- Average equity (Year 2) = (600 + 684) / 2 = 642
- Average receivables = 175; average inventory = 210; average payables = 130
- Effective tax rate = 25% in both years

---

### Liquidity Ratios

Liquidity ratios assess the ability to meet short-term obligations from current resources and operating cash flow.

#### Formulas and Interpretation

| Ratio | Formula | Interpretation |
| --- | --- | --- |
| Current ratio | Current assets / Current liabilities | Broadest short-term coverage. Includes inventory and prepaids, which may be slow to convert. |
| Quick (acid-test) ratio | (Cash + Marketable securities + Receivables) / Current liabilities | Excludes inventory and prepaids. Stricter measure of near-cash coverage. |
| Cash ratio | (Cash + Marketable securities) / Current liabilities | Most conservative: immediately available resources only. |
| Working capital | Current assets − Current liabilities | Absolute cushion. Interpret relative to size and operating cycle. |
| Operating cash flow ratio | CFO / Current liabilities | Ability to cover current obligations from operations. |
| Defensive interval | (Cash + Securities + Receivables) / Daily cash operating expenses | Number of days the entity can operate from liquid assets without further inflows. |

$$\text{Daily cash operating expenses} = \frac{COGS + SG\&A - D\&A}{365}$$

#### Calculations

| Ratio | Year 1 | Year 2 |
| --- | --- | --- |
| Current ratio | 450 / 240 = 1.88 | 600 / 330 = 1.82 |
| Quick ratio | (70 + 20 + 150) / 240 = 1.00 | (90 + 30 + 200) / 330 = 0.97 |
| Cash ratio | 90 / 240 = 0.38 | 120 / 330 = 0.36 |
| Working capital | 210 | 270 |
| Operating cash flow ratio | n/a (not provided) | 120 / 330 = 0.36 |

Year 2 defensive interval: daily cash operating expenses $= (780 + 230 - 60)/365 = 950/365 = 2.60$. Liquid assets are 320, so $320 / 2.60 \approx 123$ days.

**Output:** Liquidity is stable but slightly weaker. Working capital rose in absolute terms, but the current ratio fell from 1.88 to 1.82 and the quick ratio from 1.00 to 0.97. The cause is faster growth of current liabilities (+37.5%) than current assets (+33.3%), driven by higher short-term debt (60 to 90). A quick ratio below 1.0 is not alarming in itself for an entity with a long defensive interval, but it indicates reliance on inventory conversion or credit lines.

#### Drivers and Cautions

- **Composition matters:** a high current ratio dominated by slow inventory or doubtful receivables overstates liquidity.
- **Debt maturity profile:** reclassification of long-term debt as current (for example because of a covenant breach or approaching maturity) can drop liquidity ratios suddenly.
- **Revolving facilities and unused commitments:** not on the balance sheet, but important for true liquidity. Disclosures in the notes provide the information.
- **Window dressing:** year-end repayment and redrawing of short-term borrowings, accelerated collections, or deferred payables can temporarily flatter ratios.

---

### Efficiency (Activity) Ratios

Efficiency ratios assess how intensively an entity uses assets and manages the operating cycle.

#### Formulas

| Ratio | Formula |
| --- | --- |
| Receivables turnover | Revenue / Average receivables |
| Days sales outstanding (DSO) | 365 / Receivables turnover, or Average receivables / Revenue × 365 |
| Inventory turnover | COGS / Average inventory |
| Days inventory outstanding (DIO) | 365 / Inventory turnover |
| Payables turnover | COGS (or purchases) / Average payables |
| Days payables outstanding (DPO) | 365 / Payables turnover |
| Cash conversion cycle (CCC) | DSO + DIO − DPO |
| Working capital turnover | Revenue / Average working capital |
| Fixed asset turnover | Revenue / Average net PP&E |
| Total asset turnover | Revenue / Average total assets |
| Equity turnover | Revenue / Average equity |

$$CCC = DSO + DIO - DPO$$

#### Year 2 Calculations (average balances)

| Ratio | Calculation | Result |
| --- | --- | --- |
| Receivables turnover | 1,200 / 175 | 6.86× |
| DSO | 175 / 1,200 × 365 | 53.2 days |
| Inventory turnover | 780 / 210 | 3.71× |
| DIO | 210 / 780 × 365 | 98.3 days |
| Payables turnover | 780 / 130 | 6.00× |
| DPO | 130 / 780 × 365 | 60.8 days |
| Cash conversion cycle | 53.2 + 98.3 − 60.8 | 90.7 days |
| Working capital turnover | 1,200 / 240 (average working capital of 210 and 270) | 5.0× |
| Fixed asset turnover | 1,200 / 632 | 1.90× |
| Total asset turnover | 1,200 / 1,357 | 0.88× |
| Equity turnover | 1,200 / 642 | 1.87× |

#### Trend Using Year-End Balances

Because average balances require a prior-prior year, trends are compared here on a year-end basis:

| Metric | Year 1 | Year 2 | Change |
| --- | --- | --- | --- |
| DSO | 150 / 1,000 × 365 = 54.8 | 200 / 1,200 × 365 = 60.8 | +6.1 days |
| DIO | 180 / 640 × 365 = 102.7 | 240 / 780 × 365 = 112.3 | +9.7 days |
| DPO | 110 / 640 × 365 = 62.7 | 150 / 780 × 365 = 70.2 | +7.5 days |
| CCC | 94.7 | 102.9 | +8.3 days |

**Output:** The operating cycle lengthened by about 8 days. Receivables grew 33% against revenue growth of 20%. Inventory grew 33% against COGS growth of 22%. Extended payables (DPO +7.5 days) partly offset the lengthening, which means suppliers are financing part of the growth. These patterns do not prove manipulation. They do raise questions that require corroboration: changes in credit terms or customer mix, channel loading, collectibility, inventory obsolescence or valuation, and supplier finance arrangements.

---

### Solvency Ratios

Solvency ratios measure financial structure, long-term debt capacity and the ability to service debt.

#### Capital Structure Ratios

| Ratio | Formula | Notes |
| --- | --- | --- |
| Debt-to-equity | Total debt / Total equity | Narrow definition of debt (interest-bearing) |
| Total liabilities-to-equity | Total liabilities / Total equity | Broader measure including operating liabilities |
| Debt ratio | Total liabilities / Total assets | Share of assets financed by creditors |
| Debt-to-capital | Total debt / (Total debt + Equity) | Capital structure measure |
| Equity multiplier | Average total assets / Average equity | Leverage factor in the DuPont decomposition |
| Debt-to-EBITDA | Total debt / EBITDA | Years of EBITDA needed to repay debt |
| Net debt-to-EBITDA | (Total debt − Cash and securities) / EBITDA | Common covenant metric |

#### Coverage Ratios

| Ratio | Formula |
| --- | --- |
| Interest coverage (times interest earned) | EBIT / Interest expense |
| EBITDA coverage | EBITDA / Interest expense |
| Cash interest coverage | (CFO + Interest paid + Taxes paid) / Interest paid |
| Debt service coverage ratio (DSCR) | Cash flow available for debt service / (Interest + Scheduled principal) |
| CFO-to-debt | CFO / Total debt |
| FFO-to-debt | Funds from operations / Total debt |

Cash interest coverage adds back interest and taxes paid because CFO is measured after those payments.

#### Calculations

| Ratio | Year 1 | Year 2 |
| --- | --- | --- |
| Debt-to-equity | 410 / 600 = 0.68 | 480 / 684 = 0.70 |
| Total liabilities-to-equity | 650 / 600 = 1.08 | 780 / 684 = 1.14 |
| Debt ratio | 650 / 1,250 = 52.0% | 780 / 1,464 = 53.3% |
| Debt-to-capital | 410 / 1,010 = 40.6% | 480 / 1,164 = 41.2% |
| Equity multiplier (average) | n/a | 1,357 / 642 = 2.11 |
| Total debt / EBITDA | 410 / 195 = 2.10× | 480 / 250 = 1.92× |
| Net debt / EBITDA | 320 / 195 = 1.64× | 360 / 250 = 1.44× |
| Interest coverage (EBIT) | 145 / 25 = 5.80× | 190 / 30 = 6.33× |
| EBITDA coverage | 195 / 25 = 7.80× | 250 / 30 = 8.33× |

Year 2 cash-based measures:

- Cash interest coverage $= (120 + 30 + 40)/30 = 6.33\times$ (assuming interest and taxes paid equal expense)
- CFO-to-debt $= 120/480 = 25.0\%$
- FFO (net income plus D&A, ignoring other non-cash items) $= 180$, so FFO-to-debt $= 180/480 = 37.5\%$
- DSCR (illustrative): CFO before interest $= 120 + 30 = 150$. Assuming scheduled principal of 40 (not in the statements), DSCR $= 150/(30 + 40) = 2.14\times$

**Output:** Earnings-based leverage improved (net debt-to-EBITDA fell from 1.64× to 1.44×, coverage rose) because EBITDA grew faster than debt. Balance-sheet leverage rose slightly (debt-to-equity 0.68 to 0.70, debt ratio 52.0% to 53.3%). Both views are correct: the entity borrowed more but earned more. Negative free cash flow in Year 2 (CFO 120 less capital expenditure 124) means growth was debt-funded.

#### Covenant Headroom Analysis

Assume loan covenants of net debt / EBITDA of at most 3.0× and EBIT interest coverage of at least 4.0×.

- **Leverage covenant:** at Year 2 net debt of 360, EBITDA could fall to $360 / 3.0 = 120$ before breach, a 52% decline from 250. Alternatively, net debt could rise to $3.0 \times 250 = 750$, a 390 increase.
- **Coverage covenant:** at interest of 30, EBIT must stay at least $4.0 \times 30 = 120$, a decline of 36.8% from 190.

**Output:** The coverage covenant is the tighter constraint. Headroom analysis is more decision-useful than the ratio level alone because it expresses the buffer in terms of earnings or debt capacity.

#### Cautions

- **Off-balance-sheet and hybrid obligations:** leases, guarantees, supply chain finance, pensions and special-purpose vehicles may need adjustment (see below).
- **Covenant definitions differ from reported figures,** often allowing add-backs. Use contractual definitions when assessing compliance.
- **Debt maturity and refinancing risk** are not visible in leverage ratios. Review maturity ladders and committed facilities.

---

### Profitability Ratios

Profitability ratios assess earnings relative to sales and to capital invested.

#### Return on Sales (Margin) Ratios

| Ratio | Formula |
| --- | --- |
| Gross margin | Gross profit / Revenue |
| SG&A ratio | SG&A / Revenue |
| Operating (EBIT) margin | Operating income / Revenue |
| EBITDA margin | EBITDA / Revenue |
| Net margin | Net income / Revenue |
| Effective tax rate | Income tax / Pre-tax income |
| Operating cash flow margin | CFO / Revenue |

#### Return on Investment Ratios

| Ratio | Formula |
| --- | --- |
| Return on assets (ROA) | Net income / Average total assets |
| ROA adjusted for financing | [Net income + Interest × (1 − t)] / Average total assets |
| Return on equity (ROE) | Net income / Average equity |
| Return on invested capital (ROIC) | NOPAT / Average invested capital, where NOPAT = EBIT × (1 − t) |
| Return on capital employed (ROCE) | EBIT / (Total assets − Current liabilities) |

#### Per-Share and Payout Measures

| Ratio | Formula |
| --- | --- |
| Earnings per share (EPS) | (Net income − Preferred dividends) / Weighted average shares |
| Dividend payout ratio | Dividends / Net income |
| Retention ratio | 1 − Payout ratio |
| Sustainable growth rate | ROE × Retention ratio |

#### Calculations

| Ratio | Year 1 | Year 2 |
| --- | --- | --- |
| Gross margin | 360 / 1,000 = 36.0% | 420 / 1,200 = 35.0% |
| SG&A ratio | 215 / 1,000 = 21.5% | 230 / 1,200 = 19.2% |
| Operating margin | 145 / 1,000 = 14.5% | 190 / 1,200 = 15.8% |
| EBITDA margin | 195 / 1,000 = 19.5% | 250 / 1,200 = 20.8% |
| Net margin | 90 / 1,000 = 9.0% | 120 / 1,200 = 10.0% |
| Effective tax rate | 30 / 120 = 25.0% | 40 / 160 = 25.0% |
| EPS (dollars) | 0.90 | 1.20 |
| Payout ratio | 30 / 90 = 33.3% | 36 / 120 = 30.0% |
| ROCE (year-end) | 145 / 1,010 = 14.4% | 190 / 1,134 = 16.8% |

Year 2 return ratios:

- ROA $= 120 / 1{,}357 = 8.84\%$
- ROA adjusted for financing $= (120 + 30 \times 0.75) / 1{,}357 = 142.5 / 1{,}357 = 10.50\%$
- ROE $= 120 / 642 = 18.69\%$
- ROIC $= (190 \times 0.75) / 1{,}087 = 142.5 / 1{,}087 = 13.11\%$, using average invested capital (debt plus equity) of $(1{,}010 + 1{,}164)/2 = 1{,}087$
- Operating cash flow margin $= 120 / 1{,}200 = 10.0\%$
- Retention ratio $= 70\%$; sustainable growth rate $= 18.69\% \times 70\% = 13.08\%$

**Output:** Operating margin improved 1.3 points despite a 1.0 point decline in gross margin, entirely because SG&A fell from 21.5% to 19.2% of revenue (operating leverage). ROE of 18.7% exceeds ROIC of 13.1% because of financial leverage. Revenue grew 20%, above the 13.1% sustainable growth rate, which is consistent with increased borrowing.

---

### DuPont Decomposition

The DuPont framework breaks ROE into drivers, helping identify whether returns come from margin, asset efficiency or leverage.

**Three-step:**

$$ROE = \frac{NI}{Revenue} \times \frac{Revenue}{Avg\ Assets} \times \frac{Avg\ Assets}{Avg\ Equity}$$

**Five-step:**

$$ROE = \underbrace{\frac{NI}{EBT}}_{\text{tax burden}} \times \underbrace{\frac{EBT}{EBIT}}_{\text{interest burden}} \times \underbrace{\frac{EBIT}{Revenue}}_{\text{EBIT margin}} \times \underbrace{\frac{Revenue}{Avg\ Assets}}_{\text{asset turnover}} \times \underbrace{\frac{Avg\ Assets}{Avg\ Equity}}_{\text{equity multiplier}}$$

**Year 2:**

| Component | Value |
| --- | --- |
| Tax burden (120 / 160) | 0.750 |
| Interest burden (160 / 190) | 0.842 |
| EBIT margin (190 / 1,200) | 15.8% |
| Asset turnover (1,200 / 1,357) | 0.884× |
| Equity multiplier (1,357 / 642) | 2.114× |
| **ROE** | $0.750 \times 0.842 \times 0.1583 \times 0.884 \times 2.114 = 18.7\%$ |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" width="900" height="420" role="img" aria-labelledby="t5">
<title id="t5">DuPont Decomposition of Return on Equity (svg_diagram)</title>
<rect x="0" y="0" width="900" height="420" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">DuPont Decomposition of Return on Equity (svg_diagram)</text>
<rect x="350" y="50" width="200" height="60" rx="8" fill="#e4f5e8" stroke="#067647" stroke-width="2" />
<text x="450" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Return on equity</text>
<text x="450" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">18.7%</text>
<line x1="450" y1="110" x2="232" y2="170" stroke="#475467" stroke-width="2" />
<line x1="450" y1="110" x2="595" y2="170" stroke="#475467" stroke-width="2" />
<line x1="450" y1="110" x2="812" y2="170" stroke="#475467" stroke-width="2" />
<rect x="152" y="170" width="160" height="60" rx="8" fill="#e8eefc" stroke="#175cd3" stroke-width="2" />
<text x="232" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Net profit margin</text>
<text x="232" y="217" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">10.0%</text>
<rect x="515" y="170" width="160" height="60" rx="8" fill="#fff4d6" stroke="#b54708" stroke-width="2" />
<text x="595" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Asset turnover</text>
<text x="595" y="217" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">0.88x</text>
<rect x="732" y="170" width="160" height="60" rx="8" fill="#fde8e8" stroke="#b42318" stroke-width="2" />
<text x="812" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Equity multiplier</text>
<text x="812" y="217" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">2.11x</text>
<line x1="232" y1="230" x2="87" y2="290" stroke="#475467" stroke-width="2" />
<line x1="232" y1="230" x2="232" y2="290" stroke="#475467" stroke-width="2" />
<line x1="232" y1="230" x2="377" y2="290" stroke="#475467" stroke-width="2" />
<line x1="595" y1="230" x2="522" y2="290" stroke="#475467" stroke-width="2" />
<line x1="595" y1="230" x2="667" y2="290" stroke="#475467" stroke-width="2" />
<line x1="812" y1="230" x2="812" y2="290" stroke="#475467" stroke-width="2" />
<rect x="20" y="290" width="135" height="56" rx="8" fill="#f1f1f4" stroke="#475467" stroke-width="1.5" />
<text x="87" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">Tax burden</text>
<text x="87" y="334" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">0.75</text>
<rect x="165" y="290" width="135" height="56" rx="8" fill="#f1f1f4" stroke="#475467" stroke-width="1.5" />
<text x="232" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">Interest burden</text>
<text x="232" y="334" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">0.84</text>
<rect x="310" y="290" width="135" height="56" rx="8" fill="#f1f1f4" stroke="#475467" stroke-width="1.5" />
<text x="377" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">EBIT margin</text>
<text x="377" y="334" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">15.8%</text>
<rect x="455" y="290" width="135" height="56" rx="8" fill="#f1f1f4" stroke="#475467" stroke-width="1.5" />
<text x="522" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">Fixed asset turnover</text>
<text x="522" y="334" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">1.90x</text>
<rect x="600" y="290" width="135" height="56" rx="8" fill="#f1f1f4" stroke="#475467" stroke-width="1.5" />
<text x="667" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">Inventory turnover</text>
<text x="667" y="334" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">3.71x</text>
<rect x="745" y="290" width="135" height="56" rx="8" fill="#f1f1f4" stroke="#475467" stroke-width="1.5" />
<text x="812" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-weight="bold" fill="#1a1a1a">Debt-to-equity</text>
<text x="812" y="334" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">0.70 (year-end)</text>

<text x="450" y="385" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="`#1a1a1a`">ROE = Net margin x Asset turnover x Equity multiplier = 10.0% x 0.88 x 2.11 = 18.7%</text>

</svg>

---

### Ratio Analysis Workflow

```mermaid
flowchart TD
    A["Define purpose: credit, valuation, performance review, fraud screening"] --> B["Collect statements, notes, policies, covenants and segment data"]
    B --> C["Normalize: leases, LIFO or FIFO, non-recurring items, supplier finance, off-balance-sheet items"]
    C --> D["Compute ratios: liquidity, solvency, profitability, efficiency"]
    D --> E["Compare: trend, peers, covenants and targets"]
    E --> F["Decompose drivers: DuPont, cash conversion cycle, margin bridge"]
    F --> G{"Unexplained divergence between ratios, cash flow or peers?"}
    G -- "Yes" --> H["Forensic follow-up: revenue recognition, estimates, classification, related parties, cutoff"]
    G -- "No" --> I["Corroborate with cash flow and non-financial data"]
    H --> I
    I --> J["Conclude: strengths, weaknesses, risks, open questions"]
```

---

### Adjusting Ratios for Accounting Differences

Reported ratios are only comparable if the underlying accounting is comparable. Common adjustments:

| Area | Issue | Adjustment approach |
| --- | --- | --- |
| Leases (IFRS 16 / ASC 842) | Under IFRS 16, most leases are on the balance sheet with depreciation and interest replacing rent, raising EBITDA and debt. Under US GAAP, operating leases keep a single lease cost in operating expenses, while finance leases are split. | Compute lease-adjusted metrics on a common basis: Debt plus lease liabilities, and EBITDAR (EBITDA before rent). |
| Inventory (LIFO versus FIFO) | LIFO understates inventory and, in inflation, overstates COGS relative to FIFO. LIFO is permitted under US GAAP but not IFRS. | Add the LIFO reserve to inventory, and adjust COGS by the change in reserve (tax effects considered). |
| Capitalized costs (for example development costs) | Capitalization raises assets and current profit relative to expensing. | Compare capitalization rates over time and across peers, or expense hypothetically for comparison. |
| Supplier finance arrangements | Extended payment terms financed by banks may keep liabilities in trade payables while behaving like debt. | Reclassify disclosed supplier finance balances to debt for analysis. |
| Non-GAAP or management-defined measures | Adjusted EBITDA or operating profit may exclude recurring costs. | Reconcile to reported measures and test recurrence of add-backs. |
| Pensions and other obligations | Underfunded plans are debt-like. | Add net unfunded obligation (after tax where appropriate) to debt. |
| Revaluation and impairments | IFRS allows revaluation of PP&E and some intangibles, affecting equity and asset ratios. | Compare using a consistent cost basis if possible. |

**Reporting framework note:** IFRS 18 (effective for annual periods beginning on or after 1 January 2027) introduces defined categories (operating, investing and financing), new mandatory subtotals such as operating profit, and disclosure requirements for management-defined performance measures. Operating margin and EBIT-based ratios may therefore change in definition. Analysts should check comparability across the transition.

---

### Worked Adjustment Examples

**Example A: Reclassifying Supplier Finance as Debt**

Assume 40 of Meridian's Year 2 payables of 150 relates to a supplier finance program where banks pay suppliers early and the entity pays the bank later. The analyst treats it as debt.

| Metric | Reported | Adjusted |
| --- | --- | --- |
| Total debt | 480 | 520 |
| Total debt / EBITDA | 1.92× | 2.08× |
| Payables (year-end) | 150 | 110 |
| DPO (year-end) | 70.2 days | $110/780 \times 365 = 51.5$ days |
| CCC (year-end) | 102.9 days | $60.8 + 112.3 - 51.5 = 121.7$ days |

**Output:** Leverage is higher and the operating cycle is about 19 days longer than reported. The current ratio is unchanged because the reclassification stays within current liabilities. Cash flow from operations may also be flattered if the program has extended payment terms, with the offset appearing as financing in an adjusted view.

**Example B: Lease Adjustment (Illustrative)**

Assume Meridian has operating lease liabilities of 90 not included in reported debt, and operating lease expense of 20 included in EBITDA.

$$\text{Lease-adjusted debt} = 480 + 90 = 570$$



$$EBITDAR = 250 + 20 = 270$$



$$\frac{570}{270} = 2.11\times$$

**Output:** Lease-adjusted leverage is 2.11×, compared with 1.92× on reported debt-to-EBITDA. Cross-entity comparisons are more reliable when all entities are put on this basis.

**Example C: LIFO to FIFO Adjustment (Illustrative)**

Assume Meridian uses LIFO, with a LIFO reserve of 25 at the end of Year 1 and 40 at the end of Year 2.

| Metric | Reported (LIFO) | FIFO-adjusted |
| --- | --- | --- |
| Inventory, Year 2 | 240 | 280 |
| COGS, Year 2 | 780 | $780 - (40 - 25) = 765$ |
| Gross margin | 35.0% | $(1{,}200 - 765)/1{,}200 = 36.25\%$ |
| Current ratio | 600 / 330 = 1.82 | $640 / 330 = 1.94$ |

**Output:** FIFO measures show higher margins, assets and liquidity. Tax effects are ignored for simplicity. Adjust for taxes in a complete analysis.

---

### Forensic and Earnings-Quality Applications

#### Ratio Screens in the Running Illustration

| Indicator | Computation | Result | Reading |
| --- | --- | --- | --- |
| Revenue growth | 1,200 / 1,000 − 1 | +20.0% | Baseline |
| Receivables growth | 200 / 150 − 1 | +33.3% | Exceeds revenue growth by 13.3 points |
| Inventory growth versus COGS growth | 240 / 180 − 1 = +33.3% versus 780 / 640 − 1 = +21.9% | Inventory outpaces COGS | Possible build-up, obsolescence or demand slowdown |
| Days sales in receivables index (DSRI) | (200 / 1,200) / (150 / 1,000) | 1.11 | Above 1.0 indicates relatively higher receivables |
| Gross margin index (GMI) | 36.0% / 35.0% | 1.03 | Above 1.0 indicates deteriorating gross margin |
| Sales growth index (SGI) | 1,200 / 1,000 | 1.20 | High growth increases pressure |
| SG&A index (SGAI) | (230 / 1,200) / (215 / 1,000) | 0.89 | Below 1.0 reflects improving SG&A efficiency |
| Leverage index (current liabilities plus long-term debt over assets) | (720 / 1,464) / (590 / 1,250) | 1.04 | Slight increase |
| CFO to net income | 120 / 120 | 1.00 | Cash earnings match accrual earnings |
| Sloan-type accrual ratio | (120 − 120) / 1,357 | 0.0% | Low accruals |
| Capital expenditure to D&A | 124 / 60 | 2.07× | Growth investment, funded by debt |
| Free cash flow | 120 − 124 | −4 | Negative |

These indices are the building blocks of screening models such as the Beneish M-score. They are screens, not proof of misstatement.

**Output:** The picture is mixed. Cash flow matches earnings (a favorable sign) and margins improved via cost leverage. Receivables and inventory growth that exceed sales and COGS growth merit follow-up, as does reliance on extended payables and borrowing to fund growth.

#### Common Manipulation and Window-Dressing Techniques

| Technique | Ratios affected | Indicators |
| --- | --- | --- |
| Channel stuffing, bill-and-hold, aggressive revenue recognition | Receivables turnover, DSO, margins, CFO/NI | Receivables and unbilled balances outpacing sales; revenue concentrated at period end |
| Factoring or selling receivables with recourse | DSO, current ratio, CFO | Sudden DSO improvement; CFO boosted; disclosure of transfers |
| Supplier finance and stretching payables | DPO, CCC, CFO, debt | DPO jump without a change in terms; supplier finance disclosures |
| Inventory capitalization and under-reserving obsolescence | Gross margin, DIO, inventory turnover | Inventory growth above COGS; low reserves relative to slow-moving stock |
| Capitalizing operating costs | Operating margin, EBITDA, asset turnover, CFO split | Capex rising while maintenance costs fall; capitalized development costs growing |
| Changing useful lives or residual values | Operating margin, ROA, depreciation to PP&E | Depreciation rate falling without asset changes |
| Classification shifts (current versus non-current debt, financing versus operating cash flow) | Current ratio, CFO, coverage | Reclassification at year-end, covenant waivers |
| Year-end debt repayment and redraw | Current ratio, leverage | Large temporary repayments near period end |
| Non-GAAP add-backs | EBITDA margin, leverage, coverage | Recurring items labeled one-off |
| Off-balance-sheet arrangements and unconsolidated entities | Leverage, coverage, ROA | Related-party transactions, variable interest entities, guarantees |

Supplier finance programs now carry specific disclosure requirements under IFRS (IAS 7 and IFRS 7 amendments effective from 2024) and US GAAP (ASU 2022-04). These disclosures help analysts identify such arrangements.

#### Covenants and Incentives

Ratios that trigger covenants, pay or ratings carry elevated manipulation risk. Analysts should identify metrics tied to compensation or debt terms and review changes in accounting policy, estimates and classification around thresholds.

---

### Industry and Context Considerations

| Context | Adjustment to analysis |
| --- | --- |
| Banks and insurers | Liquidity and solvency use regulatory measures (capital adequacy ratios, liquidity coverage and funding ratios, solvency capital ratios). Current ratio and inventory turnover do not apply. |
| Retail | Inventory turnover, gross margin return on inventory, same-store sales and lease-adjusted leverage are central. |
| Software and subscription businesses | Deferred revenue, capitalized costs, retention and cash-based metrics matter alongside accrual margins. |
| Capital-intensive industries | Fixed asset turnover, EBITDA coverage and lease-adjusted leverage are key. |
| Seasonal businesses | Use averages across interim periods or compare same-quarter figures. |
| High-inflation environments | Historical-cost distortions affect asset turnover, margins and return ratios. |
| Start-ups and high-growth entities | Profitability ratios may be negative. Cash runway and burn rate substitute for coverage ratios. |

---

### Practical Implementation: Ratio Pack Code

```python
# Illustrative ratio pack using Year 2 data for Meridian Components ($ millions)
fs = {
    "rev": 1200, "cogs": 780, "sga": 230, "da": 60, "int": 30, "tax": 40,
    "cash": 90, "sec": 30, "ar": 200, "inv": 240, "ap": 150, "ca": 600, "cl": 330,
    "debt": 480, "equity": 684, "ta": 1464,
    "ar_prev": 150, "inv_prev": 180, "ap_prev": 110, "ta_prev": 1250, "eq_prev": 600,
}

ebit = fs["rev"] - fs["cogs"] - fs["sga"]      # 190
ni = ebit - fs["int"] - fs["tax"]              # 120
ebitda = ebit + fs["da"]                       # 250
avg = lambda a, b: (a + b) / 2

ratios = {
    "current_ratio": fs["ca"] / fs["cl"],                                   # 1.82
    "quick_ratio": (fs["cash"] + fs["sec"] + fs["ar"]) / fs["cl"],          # 0.97
    "dso": avg(fs["ar"], fs["ar_prev"]) / fs["rev"] * 365,                  # ~53.2
    "dio": avg(fs["inv"], fs["inv_prev"]) / fs["cogs"] * 365,               # ~98.3
    "dpo": avg(fs["ap"], fs["ap_prev"]) / fs["cogs"] * 365,                 # ~60.8
    "interest_cover": ebit / fs["int"],                                     # ~6.33
    "net_debt_ebitda": (fs["debt"] - fs["cash"] - fs["sec"]) / ebitda,      # 1.44
    "roe": ni / avg(fs["equity"], fs["eq_prev"]),                           # ~0.1869
    "roa": ni / avg(fs["ta"], fs["ta_prev"]),                               # ~0.0884
}
ratios["ccc"] = ratios["dso"] + ratios["dio"] - ratios["dpo"]               # ~90.7

for name, value in ratios.items():
    print(f"{name}: {round(value, 4)}")
```

---

### Limitations

- Ratios reflect historical, accrual-based figures and can lag changes in conditions.
- Single-period ratios mislead. Trends, peer comparisons and decomposition are essential.
- Accounting policies, estimates and classifications differ across entities and frameworks.
- Averages and year-end snapshots can hide intra-period swings, such as seasonal peaks or window dressing.
- Group-level ratios can mask weaknesses in individual entities or segments.
- Management can influence ratios, especially those linked to covenants or compensation.
- Industry norms and economic conditions determine what is a reasonable level.

---

**Key Points**

- Liquidity, solvency, profitability and efficiency ratios answer different questions and must be read together. For example, high ROE can reflect heavy leverage rather than operating strength.
- Efficiency ratios, particularly days sales, inventory and payables outstanding and the cash conversion cycle, link the income statement to working capital and cash flow, and are frequent early indicators of earnings-quality issues.
- Coverage and cash-flow-based solvency ratios are more informative about debt capacity than balance-sheet leverage alone, and covenant headroom analysis translates ratios into decision-useful buffers.
- DuPont decomposition separates return drivers into margin, asset turnover and leverage, and shows where a change in ROE came from.
- Comparability requires adjustments for leases, inventory methods, supplier finance, capitalization policies and non-GAAP measures.
- Divergence between accrual earnings, cash flows and working capital ratios is a primary forensic screening signal. It indicates where to investigate, not what is wrong.

**Conclusion**

Ratio analysis is a structured way to read financial statements. It turns line items into measures of short-term resilience, long-term financial stability, earning power and operating efficiency. Its value depends on consistent computation, adjusted comparability, decomposition into drivers, and corroboration with cash flow, notes and operating evidence. For forensic and earnings-quality work, unexplained movements in these ratios (receivables and inventory outpacing sales, lengthening operating cycles, debt-funded growth, or metrics clustering just inside covenant thresholds) direct attention to the accounting judgments and transactions that most warrant testing.

**Related Topics**

- Common-size and trend (horizontal and vertical) analysis
- Cash flow analysis and free cash flow quality
- Earnings quality and accruals analysis
- Beneish M-score and other fraud-screening models
- Altman Z-score and financial distress prediction
- Lease accounting adjustments (IFRS 16 and ASC 842) in credit analysis
- Supplier finance arrangements and working capital disclosures
- Non-GAAP measures and management-defined performance measures (IFRS 18)
- Segment analysis and ratio analysis for conglomerates
- Debt covenants, compliance testing and waivers
- Industry-specific ratio frameworks (banks, insurers, retail, technology)
- Market-based ratios and valuation multiples