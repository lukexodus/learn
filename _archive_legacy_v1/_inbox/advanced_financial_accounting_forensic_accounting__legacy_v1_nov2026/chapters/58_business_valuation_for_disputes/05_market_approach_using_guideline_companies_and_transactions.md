## Market Approach using Guideline Companies and Transactions


The market approach estimates the value of a business, or an interest in it, by comparing the subject with similar businesses whose prices are observable. It rests on the **principle of substitution**: a rational buyer will not pay more for an asset than the price at which an equally desirable substitute can be acquired. Three families of evidence are used: prices of publicly traded shares of similar companies (guideline public company method), prices paid to acquire whole or controlling interests in similar businesses (guideline transactions method), and actual transactions in the subject's own equity. In disputes the market approach is attractive because its inputs are observable and can be reproduced by an opposing expert. It is also attacked on the selection of comparables, the adjustments made to them, and the judgment used to choose the final multiple.

### Conceptual Foundation

**Refresher on related concepts.**

- The **income approach** converts expected economic benefits to present value using a discount or capitalization rate. A market multiple is a shortcut version of the same logic, because it embeds the market's view of growth, risk, and capital intensity.
- The **standard of value** is the legal or contractual definition of value being measured (for example, fair market value or statutory fair value). The **level of value** describes the ownership characteristics reflected in the result, such as controlling or minority and marketable or nonmarketable.
- A **valuation multiple** is a ratio of a price (or enterprise value) to a measure of financial performance or size.

**Authority for considering the market approach.**

- Internal Revenue Code §2031(b) directs that, for unlisted stock, the value of listed securities of corporations engaged in the same or a similar line of business be considered. The eighth factor of Revenue Ruling 59-60 likewise calls for the market prices of stocks of comparable actively traded companies.
- Professional standards (AICPA VS Section 100, ASA Business Valuation Standards, USPAP, IVS) require the analyst to consider the market, income, and asset-based approaches and to document why any is not used. IVS describes market approach methods as comparable transactions, guideline publicly traded comparables, and other market methods. [Unverified] Confirm the section structure against the current IVS edition, since a successor edition has been proposed.
- Whether the approach can be used often depends on whether adequate transaction data exist. [grfcpa](https://www.grfcpa.com/?p=15580)

**Key Points**

- The market approach produces an indication only as good as the comparability of the evidence and the transparency of the adjustments.
- Every multiple has a built-in level of value, and that level must be aligned with the interest being valued before indications are combined.

### Methods Within the Market Approach

| Method | Evidence | Typical Level of Value Indicated | Principal Limitations |
| --- | --- | --- | --- |
| Guideline public company method (GPCM) | Trading prices of shares of publicly traded peers | Marketable minority, before any adjustment | Public peers are usually much larger and more diversified; minority price may not capture control |
| Guideline transactions method (GTM), also called the merger and acquisition method | Prices paid for whole or controlling interests in comparable businesses | Controlling; may include buyer synergies | Limited, self-reported data; deal terms and structure vary |
| Prior transactions in the subject's equity | Actual sales or offers for the subject's own shares | Depends on block size, terms, and timing | Related-party sales and stale dates reduce weight |
| Industry rules of thumb | Industry-specific pricing conventions | Varies | Both VS Section 100 and IVS treat rules of thumb as reasonableness checks rather than stand-alone methods. [valuadder](https://www.valuadder.com/blog/from-vs-section-100-to-ivs-what-valuation-analysts-need-to-know-about-bridging-the-two-standards/) |

The two primary market approach methods are the guideline public company method and the transaction-based method. [grfcpa](https://www.grfcpa.com/?p=15580)

### Market Approach Workflow

```mermaid
flowchart TD
    A["Define standard of value, level of value, interest, valuation date"] --> B["Analyze and normalize subject financials"]
    B --> C["Screen and select guideline companies or transactions"]
    C --> D["Collect data as of valuation date or transaction date"]
    D --> E["Normalize guideline financials and deal terms"]
    E --> F["Compute multiples with consistent numerator and denominator"]
    F --> G["Compare subject with guidelines on growth, margin, size, risk"]
    G --> H["Select multiple within or outside the range with stated reasons"]
    H --> I["Apply multiple to normalized subject metric"]
    I --> J["Bridge enterprise value to equity: debt, non-operating assets"]
    J --> K{"Level of value matches the interest?"}
    K -- "No" --> L["Adjust for control premium, minority discount, marketability"]
    K -- "Yes" --> M["Reconcile indications and cross-check against other approaches"]
    L --> M
```

### Selecting Guideline Companies

Selection is the single most consequential step. A multiple from a poorly matched peer carries the wrong growth, risk, and margin profile into the conclusion.

| Criterion | Typical Screening Approach | Issues |
| --- | --- | --- |
| Industry | NAICS, SIC, or GICS codes plus business descriptions and keyword searches | Codes are coarse; read business descriptions to confirm |
| Products, customers, geography | Compare revenue mix, customer concentration, markets served | Diversified conglomerates may not be comparable |
| Size | Revenue, EBITDA, assets, market capitalization | Public peers are often orders of magnitude larger |
| Growth | Historical and expected revenue and earnings growth | Growth drives multiples, so differences must be addressed |
| Profitability | Gross, EBITDA, and operating margins; return on invested capital | Margin differences indicate quality and cost structure differences |
| Leverage and capital intensity | Debt to capital; capex to revenue | Affects equity multiples and risk |
| Risk profile | Customer, supplier, regulatory, and cyclical exposure | Often judgmental; document the basis |
| Trading status (public) | Liquidity, float, analyst coverage | Thin trading distorts prices |
| Time (transactions) | Date of sale relative to the valuation date | Market conditions change; older deals need justification |
| Data quality | Completeness of financial and deal-term data | Unverified data reduce reliability |

**Documentation of the search.** A reproducible record includes the databases used, search parameters, the number of candidates returned, the screening steps, and the reason each candidate was rejected. A leading practitioner guide on transaction databases specifically warns against cherry-picking and against accepting software output without review. That guide devotes sections to not cherry-picking results and to reviewing database output carefully. [bvresources](https://www.bvresources.com/products/the-comprehensive-guide-to-the-use-and-application-of-transaction-databases-fourth-edition)

**How many comparables are enough?** No fixed number exists. [Inference] A small set of well-matched companies is generally more persuasive than a large set with weak matches, but a very small set is vulnerable to the criticism that a single outlier drives the result. The analyst should explain why the number used is adequate.

### Valuation Multiples

Multiples fall into two groups. **Equity multiples** divide equity value by an equity-holder measure (net income, book value). **Invested capital (enterprise) multiples** divide enterprise value by a measure available to all capital providers (revenue, EBITDA, EBIT, debt-free cash flow).

$$EV = E + D + P + NCI - C_{nonop}$$

where $E$ is diluted equity market value, $D$ is debt, $P$ is preferred equity, $NCI$ is noncontrolling interest, and $C_{nonop}$ is cash and other non-operating assets.

| Multiple | Formula | Indicates | Best Used When | Pitfalls |
| --- | --- | --- | --- | --- |
| Price to earnings | $P/E$ | Equity | Stable earnings, similar leverage | Distorted by leverage, taxes, and non-recurring items |
| Price to book | $P/B$ | Equity | Financial institutions, asset-heavy firms | Accounting book values vary |
| Enterprise value to revenue | $EV/Revenue$ | Enterprise | Early stage, low or negative earnings | Ignores profitability differences |
| Enterprise value to EBITDA | $EV/EBITDA$ | Enterprise | Most operating companies | Ignores capex differences |
| Enterprise value to EBIT | $EV/EBIT$ | Enterprise | Capital-intensive firms | Depreciation policy differences |
| Enterprise value to EBITDA less capex | $EV/(EBITDA-Capex)$ | Enterprise | Capex varies widely | Capex volatility |
| Price to seller's discretionary earnings | $Price/SDE$ | Business assets of owner-operator firms | Very small businesses | Definition varies by source |
| Industry-specific measures | For example, per subscriber or per unit | Enterprise or equity | Where the industry prices that way | Needs validation against earnings-based multiples |

**Numerator and denominator must match.** An equity value must not be divided by a pre-interest measure, and an enterprise value must not be divided by net income. After applying an enterprise multiple, the result is converted to equity:

$$E_{subject} = M \times Metric_{subject} - D - P - NCI + C_{nonop}$$

**Why multiples differ: linkage to fundamentals.** Multiples are not arbitrary. For a stable-growth company:

$$\frac{P_0}{E_1} = \frac{1 - RR}{k_e - g}, \qquad \frac{EV}{EBITDA_1} = \frac{FCFF_1/EBITDA_1}{WACC - g}$$

where $RR$ is the reinvestment rate, $k_e$ is the cost of equity, $g$ is long-term growth, and $FCFF_1$ is next-year free cash flow to the firm. A subject with lower expected growth, higher risk, or heavier reinvestment needs should have a lower multiple than a peer without those characteristics, and the report should say so.

**Timing conventions.**

- **Trailing (LTM)** multiples use the most recent twelve months of results.
- **Forward (NTM)** multiples use expected results and must be applied to subject forecasts of the same kind.
- **Fiscal year differences.** To align peers whose fiscal year ends in month $m$ with a calendar year, calendarize:

$$CY_t = \frac{m}{12}\,FY_t + \frac{12 - m}{12}\,FY_{t+1}$$

- For cyclical businesses, a multi-year average metric may be more appropriate than a single year.

### Normalizing Financial Data

Both the subject and the guideline companies must be restated to a comparable basis. A common mistake is failing to adjust the financial statements of the subject or of the guideline companies so that comparisons are accurate. [grfcpa](https://www.grfcpa.com/?p=15580)

| Adjustment Area | Examples |
| --- | --- |
| Non-recurring items | Litigation settlements, restructuring, asset sale gains, disaster losses (remove from both subject and peers) |
| Owner and related-party items | Above- or below-market compensation, personal expenses, related-party rent |
| Accounting differences | LIFO vs FIFO, capitalized vs expensed costs, revenue recognition timing |
| Lease accounting | U.S. GAAP operating lease expense stays within EBITDA while IFRS 16 reports most lease cost below EBITDA, so mixed samples need consistent treatment |
| Stock-based compensation | Treat consistently as an operating cost or add back, for both subject and peers |
| Non-operating items | Investment income, idle assets, excess cash |
| Pro forma | Full-year effect of acquisitions or divestitures |
| Capital structure | Debt-like items, preferred equity, noncontrolling interests |

### Guideline Public Company Method

**Data sources.** SEC filings (annual and quarterly reports on EDGAR) and commercial financial databases supply financial statements and market data. Price and share data must be as of the valuation date.

**Computing market capitalization and enterprise value.**

- Use diluted shares. The treasury stock method adds net shares from in-the-money options:

$$\Delta N = N_{opt}\left(1 - \frac{K}{P}\right) \quad \text{for } P > K$$

where $N_{opt}$ is the number of options, $K$ is the exercise price, and $P$ is the share price.

- Include debt, preferred stock, and noncontrolling interest in enterprise value. Subtract cash and non-operating assets that the subject analysis also treats as non-operating.
- Treat operating leases consistently with the metric used.

**Level of value.** Trading prices reflect marketable minority interests. Applying a public multiple to the subject's normalized metric therefore indicates a marketable minority value of the whole enterprise, unless the analyst adjusts for other characteristics. Whether and how to add a control premium is debated, because normalizing the subject's earnings to market-level costs may already capture part of the benefits of control. [Inference] Adding a full published control premium on top of normalization can double count some of those benefits.

**Public vs private differences.** The subject is usually smaller, less liquid, less diversified, and with shallower management than public peers. These differences are addressed by selecting a multiple below the peer median, by regression-based adjustment, or by a discount applied to the resulting value, and the choice must be documented without applying the same adjustment twice.

**Control premium relationship.** If a control premium $CP$ is observed over a minority price, the equivalent discount for lack of control is:

$$DLOC = 1 - \frac{1}{1 + CP}$$

For example, a 25% premium implies a 20% discount. Published control premium studies report observed premiums over unaffected stock prices, and results vary by period, sample, and definition. Observed premiums include buyer synergies, so they are not the same as the value of control to a market participant.

### Guideline Transactions Method

**Data sources.** Private-company deal data come from commercial transaction databases. DealStats, formerly known as Pratt's Stats, covers private and public company transactions, while BIZCOMPS covers Main Street private companies. A published guide to transaction databases also covers ValuSource Market Comps (formerly IBA Market Data), S&P Capital IQ, GF Data, DoneDeals, and others. Public-target deals can also be drawn from SEC merger filings. Databases differ in scope. For example, one practitioner source describes DealStats as reporting both asset and stock sales, while describing BIZCOMPS as reporting asset deals. Coverage and update status change over time, so confirm the current database contents at the time of the engagement. [BIZCOMPS - Main Street Private Company Transaction Comparables +2](https://www.bvresources.com/products/benchmarking-identifiable-intangibles-and-their-useful-lives-in-business-combinations-second-edition/benchmarking-identifiable-intangibles-and-their-useful-lives-in-business-combinations-4th-edition)

**Deal types.**

- **Stock sale vs asset sale.** Asset deals usually transfer operating assets and may exclude cash, receivables, or debt.
- **Majority vs minority.** Whole-company and control transactions reflect control. Minority transactions do not.
- **Strategic vs financial buyer.** Strategic buyers may pay for synergies that a hypothetical financial buyer would not.

**Limitations of transaction data.**

- Reported data are often unverified and self-reported.
- Terms such as earnouts, seller notes, employment and consulting agreements, and non-competes may be incompletely disclosed.
- The price definition differs by source (for example, whether working capital or real estate is included).
- Names are often withheld, which limits independent verification and creates difficulty in litigation where an opposing expert wants to test the data.

**Adjusting transaction prices to a cash-equivalent operating basis.**

$$P_{CE} = C + PV(\text{seller note}) + PV(E[\text{earnout}]) - \text{Non-operating or non-comparable consideration}$$

Adjustments to consider:

- **Seller financing** at below-market interest is worth less than its face amount and should be discounted at a market rate.
- **Earnouts** are contingent. Replace the headline amount with a probability-weighted present value.
- **Consulting or employment agreements** for the seller are compensation for services, not purchase price, unless they are disguised consideration.
- **Non-compete agreements** are commonly treated as part of consideration, though practice varies and should be stated.
- **Real estate and other excluded or included assets** need to be added or removed consistently with how the subject is valued.
- **Time.** Older deals may need adjustment for changes in market conditions, or may be excluded.

**Level of value.** Transaction multiples generally indicate a controlling interest on a cash-free, debt-free basis. Practitioners differ on whether any marketability adjustment is needed. [Inference] Many treat the multiples as controlling and sufficiently marketable because they come from completed negotiated sales, while others argue some adjustment is needed for the subject.

### Prior Transactions in the Subject's Own Equity

Actual sales of the subject's own shares, or genuine offers, can be strong evidence if they meet certain conditions:

| Factor | Question |
| --- | --- |
| Arm's length | Are the parties unrelated, and was the price negotiated at market terms? |
| Information | Did the parties have reasonable knowledge of relevant facts? |
| Timing | How close to the valuation date, and did conditions change in between? |
| Size of block and rights | Was it a controlling or minority interest, and what restrictions applied? |
| Terms | Were there seller financing, options, side agreements, or related transactions? |
| Compulsion | Was either party under distress or other compulsion? |
| Form | Was it a completed sale, a binding offer, or a non-binding indication? |

Formula prices in buy-sell agreements are not market evidence unless they were set at arm's length and reflect value at the relevant date.

### Selecting the Multiple

**Central tendency.** Report the range and the mean, median, and quartiles. Because multiples are ratios, the **harmonic mean** is often the appropriate average for price multiples (it averages the underlying yields):

$$\bar{M}_H = \frac{n}{\sum_{i=1}^{n} \dfrac{1}{M_i}}$$

**Positioning within the range.** The selected multiple is not simply the median. Compare the subject with the guideline set on growth, margin, size, leverage, and risk, and explain why the multiple selected is higher or lower than the central tendency.

**Regression analysis.** Where enough observations exist, regress multiples on value drivers:

$$\frac{EV}{EBITDA} = a + b\,g + \epsilon$$

where $g$ is expected growth. The fitted value at the subject's growth rate gives a driver-adjusted indication. Small samples give unstable coefficients, so the $R^2$ and sample size should be disclosed and the result treated as supporting evidence rather than a mechanical answer.

**Weighting multiples.** If several multiples are used (for example, $EV/EBITDA$ and $EV/Revenue$), state why one is primary and others are cross-checks, and show the sensitivity of the conclusion to the choice.

### Applying the Multiple to the Subject

1. **Choose the metric** (LTM, NTM, or average) consistent with how the multiple was computed.
2. **Use the normalized subject metric**, adjusted in the same way as the guideline data.
3. **Handle negative or volatile earnings** by using revenue or multi-year averages, or by using a different approach as primary.
4. **Bridge to equity** by subtracting debt and debt-like items and adding non-operating assets.
5. **Adjust for level of value** to match the interest being valued, being careful not to apply both a premium and a discount for the same attribute.
6. **Test with sensitivity.** Show how the conclusion changes with the multiple selected.

For pass-through entities, enterprise multiples based on pre-tax measures avoid some of the debate about tax-affecting, whereas equity multiples based on after-tax earnings require consistent treatment of entity-level taxes.

### Levels of Value, Premiums, and Discounts

| Starting Indication | Target Interest | Adjustment |
| --- | --- | --- |
| GPCM (marketable minority, whole enterprise) | Controlling interest | Consider control premium, subject to the double counting caution |
| GPCM | Minority nonmarketable interest | Discount for lack of marketability; pro rata share |
| GTM (controlling) | Minority interest | Discount for lack of control (from premium or other support) |
| GTM | Minority nonmarketable | Discount for lack of control, then for lack of marketability |

Multiple discounts combine multiplicatively, not additively:

$$d_{total} = 1 - (1 - d_1)(1 - d_2)$$

In forums whose standard of value excludes minority or marketability discounts (as some statutory fair value jurisdictions do), the pro rata share of the enterprise-level value may be the appropriate result. [Inference] Jurisdictions differ, so the governing law should be identified before choosing adjustments.

### Market Approach in the Dispute Context

| Context | Market Approach Considerations |
| --- | --- |
| Shareholder oppression and dissenters' appraisal | Courts weigh market evidence against income evidence. Delaware appraisal decisions have given significant weight to deal price and unaffected market price in some cases (for example, *DFC Global v. Muirfield Value Partners* and *Dell v. Magnetar*, both Del. 2017), but outcomes are fact-specific and the case law continues to develop |
| Estate and gift tax | IRC §2031(b) and Revenue Ruling 59-60 require consideration of comparable public companies; the Tax Court reviews the comparability of the selected peers |
| Marital dissolution | Standard of value varies by state; prior offers and buy-sell agreements are scrutinized |
| Purchase price and earnout disputes | Transaction terms in the agreement are directly relevant; cash-equivalent price analysis applies |
| Solvency and fraudulent transfer | Market evidence at the transfer date supports fair valuation; known or knowable information is key |
| Damages (lost enterprise value) | Transaction multiples can support but-for value; avoid double recovery with lost profits |
| Buy-sell agreement enforcement | Contract formula may displace market methods |

**Forensic points to address.**

- **Selection bias.** Whether the set was chosen after seeing the resulting multiples.
- **Hindsight.** Transactions or events after the valuation date are used in some jurisdictions only if known or knowable at the valuation date. [Inference] Rules vary by forum.
- **Data verification.** Whether deal terms were confirmed and whether the data source's definitions were reviewed.
- **Reproducibility.** Whether an opposing expert could rerun the search and obtain the same set.

### Worked Example

**Example**

Facts (illustrative): Summit Machining, Inc. is a privately held precision manufacturer. The valuation date is December 31, 2025. All subject figures are USD thousands. The subject has revenue of 20,000, revenue growth of 4%, interest-bearing debt of 5,000, and cash of 800, of which 500 is excess to operating needs. The purpose is to estimate the value of a 30% interest.

**Step 1: Normalize subject EBITDA**

| Item | Amount |
| --- | --- |
| Reported EBITDA | 2,650 |
| Add: owner compensation above market | +250 |
| Add: non-recurring legal settlement | +150 |
| Less: one-time gain on equipment sale | -50 |
| Normalized EBITDA | 3,000 |

The EBITDA margin is 15% (3,000 on revenue of 20,000).

**Step 2: Guideline public companies** (USD millions)

| Company | Equity Value | Debt | Cash | EV | EBITDA | EV/EBITDA | Revenue Growth |
| --- | --- | --- | --- | --- | --- | --- | --- |
| A | 310 | 90 | 20 | 380 | 62 | 6.13x | 6% |
| B | 205 | 70 | 15 | 260 | 44 | 5.91x | 4% |
| C | 390 | 130 | 30 | 490 | 70 | 7.00x | 8% |
| D | 125 | 55 | 10 | 170 | 32 | 5.31x | 3% |
| E | 270 | 80 | 15 | 335 | 52 | 6.44x | 5% |

Statistics: median 6.13x, mean 6.16x, harmonic mean:

$$\bar{M}_H = \frac{5}{\frac{1}{6.13}+\frac{1}{5.91}+\frac{1}{7.00}+\frac{1}{5.31}+\frac{1}{6.44}} = \frac{5}{0.8187} = 6.11x$$

Regression of $EV/EBITDA$ on growth (growth in percentage points):

$$\frac{EV}{EBITDA} = 4.60 + 0.300\,g, \qquad R^2 = 0.85$$

At the subject's growth of 4%: $4.60 + 0.300 \times 4 = 5.80x$. With only five observations, this is supporting evidence, not a precise estimate.

**Step 3: Select the public company multiple.** The subject is much smaller and less liquid than the peers, so the analyst selects 5.5x, which is 0.3x below the growth-adjusted 5.80x. This size and liquidity adjustment is a judgment and must be explained in the report.

$$EV = 5.5 \times 3{,}000 = 16{,}500$$



$$E = 16{,}500 - 5{,}000 + 500 = 12{,}000$$

This indicates a marketable minority-basis value for 100% of the equity.

**Step 4: Guideline transactions and cash-equivalent adjustments** (USD thousands)

| Deal | Reported Price | Adjustment | Cash-Equivalent Operating Price | EBITDA | Reported Multiple | Adjusted Multiple |
| --- | --- | --- | --- | --- | --- | --- |
| T1 | 14,000 | None | 14,000 | 2,500 | 5.60x | 5.60x |
| T2 | 9,000 | Seller note at below-market rate (-389) | 8,611 | 1,600 | 5.63x | 5.38x |
| T3 | 30,000 | Replace maximum earnout with expected present value (-2,182) | 27,818 | 5,200 | 5.77x | 5.35x |
| T4 | 21,000 | Remove consulting agreement allocation (-500) | 20,500 | 3,400 | 6.18x | 6.03x |
| T5 | 12,500 | Exclude owned real estate (-2,000) | 10,500 | 1,900 | 6.58x | 5.53x |

Supporting calculations:

T2: a 2,000 note bears 4% annual interest and matures in five years, when the market rate is 9%:

$$PV = \sum_{t=1}^{5}\frac{80}{1.09^t} + \frac{2{,}000}{1.09^5} = 80 \times 3.8897 + 2{,}000 \times 0.6499 = 1{,}611$$

so the cash-equivalent price is $7{,}000 + 1{,}611 = 8{,}611$.

T3: the earnout has a 55% probability of paying 4,000 in two years, discounted at 10%:

$$PV = \frac{0.55 \times 4{,}000}{1.10^2} = \frac{2{,}200}{1.21} = 1{,}818$$

so the cash-equivalent price is $26{,}000 + 1{,}818 = 27{,}818$.

T5 assumes EBITDA is stated after a market rent for the excluded real estate.

Adjusted-multiple statistics: median 5.53x, mean 5.58x, harmonic mean 5.57x. The subject is similar in size and margin to these deals, so the analyst selects 5.6x.

$$EV = 5.6 \times 3{,}000 = 16{,}800$$



$$E = 16{,}800 - 5{,}000 + 500 = 12{,}300$$

This is a controlling, cash-free and debt-free indication converted to equity.

**Step 5: Compare and reconcile.**

| Indication | Level of Value | Equity Value (100%) |
| --- | --- | --- |
| Guideline public companies | Marketable minority basis | 12,000 |
| Guideline transactions | Controlling basis | 12,300 |

The two indications are within about 2.5% of each other. If a 25% control premium were added to the public company indication, it would rise to 15,000, which is 22% above the transaction indication. Because the subject's EBITDA was already normalized to market-level costs, and because the small subject's multiples reflect size risk, adding a full control premium to the public company result would likely double count benefits of control. The analyst states that conclusion and its basis. Weighting the two indications equally gives:

$$V_{equity} = 0.5 \times 12{,}000 + 0.5 \times 12{,}300 = 12{,}150$$

**Step 6: Cross-check.** The implied enterprise value is $12{,}150 + 5{,}000 - 500 = 16{,}650$, or 5.55x EBITDA and 0.83x revenue. If expected free cash flow to the firm next year is 1,700, the implied capitalization rate is $\frac{1{,}700}{16{,}650} = 10.2\%$, which corresponds to a discount rate of about 13.2% at 3% growth. The analyst compares that rate with the rate built under the income approach.

**Step 7: Value the 30% interest** (illustrative discounts of 20% for lack of control and 20% for lack of marketability):

$$\text{Pro rata} = 0.30 \times 12{,}150 = 3{,}645$$



$$\text{Fair market value} = 3{,}645 \times (1 - 0.20)(1 - 0.20) = 3{,}645 \times 0.64 = 2{,}333$$

**Output**

| Standard of Value | Treatment | Value of 30% Interest (USD thousands) |
| --- | --- | --- |
| Fair market value (minority, nonmarketable) | Discounts applied | 2,333 |
| Statutory fair value in a jurisdiction that excludes such discounts | Pro rata share | 3,645 |

The 36% difference comes entirely from the standard of value and the discounts permitted, not from the market evidence.

#### Guideline Multiples and Selected Values

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 290" width="760" height="290" role="img" aria-labelledby="mtitle">
<title id="mtitle">Guideline EV/EBITDA Multiples (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Guideline EV/EBITDA Multiples (svg_diagram)</text>
<text x="80" y="62" font-family="sans-serif" font-size="12" fill="#111111">Guideline public companies (n = 5)</text>
<circle cx="154.4" cy="95" r="6" fill="#4A7FB5" fill-opacity="0.85" stroke="#1F3F5F" />
<circle cx="298.4" cy="95" r="6" fill="#4A7FB5" fill-opacity="0.85" stroke="#1F3F5F" />
<circle cx="351.2" cy="95" r="6" fill="#4A7FB5" fill-opacity="0.85" stroke="#1F3F5F" />
<circle cx="425.6" cy="95" r="6" fill="#4A7FB5" fill-opacity="0.85" stroke="#1F3F5F" />
<circle cx="560" cy="95" r="6" fill="#4A7FB5" fill-opacity="0.85" stroke="#1F3F5F" />
<line x1="200" y1="78" x2="200" y2="112" stroke="#B03A2E" stroke-width="3" />
<text x="200" y="130" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Selected 5.5x</text>
<text x="80" y="157" font-family="sans-serif" font-size="12" fill="#111111">Guideline transactions, adjusted (n = 5)</text>
<circle cx="164" cy="185" r="6" fill="#E08A2E" fill-opacity="0.85" stroke="#7A4A10" />
<circle cx="171.2" cy="185" r="6" fill="#E08A2E" fill-opacity="0.85" stroke="#7A4A10" />
<circle cx="207.2" cy="185" r="6" fill="#E08A2E" fill-opacity="0.85" stroke="#7A4A10" />
<circle cx="224" cy="185" r="6" fill="#E08A2E" fill-opacity="0.85" stroke="#7A4A10" />
<circle cx="327.2" cy="185" r="6" fill="#E08A2E" fill-opacity="0.85" stroke="#7A4A10" />
<line x1="224" y1="168" x2="224" y2="202" stroke="#B03A2E" stroke-width="3" />
<text x="224" y="220" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Selected 5.6x</text>
<line x1="80" y1="240" x2="680" y2="240" stroke="#333333" stroke-width="2" />
<line x1="80" y1="234" x2="80" y2="246" stroke="#333333" stroke-width="2" />
<line x1="200" y1="234" x2="200" y2="246" stroke="#333333" stroke-width="2" />
<line x1="320" y1="234" x2="320" y2="246" stroke="#333333" stroke-width="2" />
<line x1="440" y1="234" x2="440" y2="246" stroke="#333333" stroke-width="2" />
<line x1="560" y1="234" x2="560" y2="246" stroke="#333333" stroke-width="2" />
<line x1="680" y1="234" x2="680" y2="246" stroke="#333333" stroke-width="2" />
<text x="80" y="262" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">5.0x</text>
<text x="200" y="262" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">5.5x</text>
<text x="320" y="262" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">6.0x</text>
<text x="440" y="262" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">6.5x</text>
<text x="560" y="262" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">7.0x</text>
<text x="680" y="262" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">7.5x</text>
<text x="380" y="282" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">EV/EBITDA</text>
</svg>

**Conclusion of the example:** the final value depends on three separable judgments: the comparability and adjustment of the evidence, the reconciliation of indications at a consistent level of value, and the standard of value that determines which discounts apply. Each should be documented and tested for sensitivity.

### Forensic Review of an Opposing Expert's Market Approach

| Review Test | What to Examine |
| --- | --- |
| Selection | Search criteria, rejected candidates and reasons, evidence of selecting after seeing results |
| Comparability | Size, growth, margin, risk, and business mix compared with the subject, and whether the report quantifies differences |
| Data quality | Verified deal terms, definition of price, source of financial data |
| Normalization | Same adjustments applied to subject and comparables, and consistent accounting basis |
| Metric and multiple consistency | Equity vs enterprise match, trailing vs forward, calendarization |
| Cash-equivalent price | Treatment of earnouts, notes, non-competes, consulting agreements, excluded assets |
| Statistics | Treatment of outliers, choice of mean, median, or harmonic mean, dispersion of the range |
| Selected multiple | Support for position within the range |
| Level of value | Control premium and discount treatment, double counting, jurisdictional fit |
| Timing | Valuation date alignment, post-date information, stale transactions |
| Reconciliation | Weights and reasons, cross-check against income approach, sensitivity disclosed |

### Common Errors and Red Flags

- Dividing equity value by an enterprise-level metric, or enterprise value by net income.
- Mixing trailing and forward multiples, or failing to calendarize fiscal years.
- Using unadjusted reported transaction prices that include earnouts, notes, real estate, or services compensation.
- Applying unnormalized subject earnings, or normalizing the subject but not the peers.
- Choosing the high end of a range without explaining the subject's superior characteristics.
- Adding a full control premium to a multiple applied to earnings already normalized for control.
- Combining a public company (minority) indication and a transaction (control) indication without aligning the level of value.
- Cherry-picking transactions or companies, or using a sample too small or too dissimilar to be reliable.
- Relying on database output without reading the definitions, or on data that cannot be reproduced.
- Using hindsight: deals or market data after the valuation date.
- Treating a rule of thumb as a stand-alone method.
- Failing to disclose the range, dispersion, and sensitivity.

### Documentation Checklist

- State the standard of value, level of value, interest valued, and valuation date.
- Describe the screening process, data sources, search parameters, and reasons for exclusions.
- Present the full guideline set with financial profiles, not just the multiples.
- Show normalization adjustments for the subject and for the guidelines.
- Explain each cash-equivalent adjustment to transaction prices with support for discount rates and probabilities used.
- Present central tendency, range, and the reasons for the selected multiple.
- Show the bridge from enterprise value to equity, including non-operating assets and debt-like items.
- Align the level of value with the interest being valued and explain each premium or discount.
- Reconcile with other approaches, providing cross-checks and sensitivity analysis.
- Retain the workfile so another qualified analyst can reproduce the search and calculations.

**Conclusion**

The market approach converts observable prices of similar companies and transactions into an indication of value for the subject. Its credibility depends on a disciplined, documented selection of comparables, consistent normalization, multiples whose numerators and denominators match, a reasoned choice within the range, and alignment of the level of value with the interest being valued. In disputes, the approach is most useful when its inputs are reproducible and when its conclusions are reconciled against income-based evidence. Databases, accounting conventions, and legal treatment of premiums and discounts change over time and vary by jurisdiction, so sources and authorities should be confirmed at the time of the engagement.

**Related Topics**

- Income Approach: Discounted Cash Flow and Capitalization of Earnings
- Cost of Capital: CAPM, Build-Up Method, and WACC
- Discounts for Lack of Marketability and Control Premiums
- Normalization Adjustments and Quality of Earnings Analysis
- Asset-Based Approach and Adjusted Net Asset Value
- Valuation Reconciliation and Conclusion of Value
- Transaction Database Evaluation and Data Reliability
- Valuation of Buy-Sell Agreements and Formula Prices
- Purchase Price Allocation and Contingent Consideration
- Expert Report Writing and Rebutting an Opposing Market Approach