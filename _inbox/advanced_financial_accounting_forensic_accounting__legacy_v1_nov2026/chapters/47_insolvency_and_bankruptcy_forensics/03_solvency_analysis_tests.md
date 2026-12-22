## Solvency Analysis Tests


### Overview and Forensic Significance

Solvency analysis determines whether an entity was, or became, financially insolvent at a specified date. In forensic work the date is usually historical, so the analyst reconstructs the entity's condition using only information that was known or reasonably knowable then.

The outcome of a solvency analysis is an element of many legal and contractual claims:

- **Preference avoidance:** a trustee recovers payments made to a creditor shortly before bankruptcy, which requires showing the debtor was insolvent at the time.
- **Constructive fraudulent transfer:** a trustee recovers transfers made for less than reasonably equivalent value, which requires showing insolvency, unreasonably small capital, or an inability to pay debts as they mature.
- **Illegal distributions:** dividends or buybacks are challenged because the company was insolvent or was rendered insolvent by the payment.
- **Director liability:** wrongful trading (UK) and insolvent trading (Australia) turn on when the company became insolvent.
- **Transaction diligence:** leveraged buyouts, dividend recapitalizations, and intercompany guarantees typically require a solvency certificate or solvency opinion.
- **Eligibility and petitions:** involuntary petitions and statutory demands depend on showing a failure to pay debts.

Three questions drive the analysis:

1. Do the entity's assets, at a fair valuation, exceed its liabilities? (**balance sheet test**)
2. Can the entity pay its debts as they come due? (**cash flow test**)
3. Does the entity retain enough capital to survive reasonably foreseeable adverse conditions? (**capital adequacy test**)

### Conceptual Foundations

| Concept | Definition | Forensic relevance |
| --- | --- | --- |
| Balance sheet insolvency | Liabilities exceed assets measured at fair valuation | Primary test under many bankruptcy and fraudulent transfer statutes |
| Cash flow (equitable) insolvency | Inability to pay debts as they fall due in the ordinary course | Primary test in UK, Australian, and German law and a rebuttable presumption in many US state statutes |
| Capital inadequacy | Remaining capital is unreasonably small relative to the business or transaction | Independent trigger for constructive fraudulent transfer; the entity can be solvent on paper and still fail it |
| Illiquidity | Insufficient cash and near-cash to meet current obligations, while asset value may still exceed liabilities | A solvent but illiquid entity can pass the balance sheet test and fail the cash flow test |
| Going concern | Premise that the entity will continue operating for the foreseeable future | Determines which standard of value applies to assets |

**Stock versus flow.** The balance sheet test compares a stock of value at one instant. The cash flow and capital adequacy tests are forward-looking flow analyses. An entity can fail any one of them while passing the others.

**Legal "fair valuation" versus accounting carrying amount.** Financial statements record assets at historical cost less depreciation or impairment, and omit many internally generated intangibles. Legal solvency tests ask for a fair valuation. This is related to, but not identical with, the fair value measurement framework in ASC 820 and IFRS 13, and the legal standard is set by case law and statute rather than by accounting standards. Book values are therefore only a starting point.

### Legal and Regulatory Frameworks

Statutes, lookback periods, burdens of proof, and case law differ by jurisdiction and change over time. The table is a conceptual map and not legal advice, so confirm against current authority.

| Jurisdiction | Principal instruments | Solvency standard (summary) |
| --- | --- | --- |
| US federal bankruptcy | 11 U.S.C. §101(32)(A); §§544(b), 547, 548 | Entity is insolvent when the sum of its debts exceeds all its property at a fair valuation, excluding property transferred with intent to hinder, delay, or defraud creditors and property exempt under §522. Section 548(a)(1)(B) adds unreasonably small capital and intent or belief of incurring debts beyond the ability to pay as they mature |
| US states | Uniform Voidable Transactions Act (UVTA) / Uniform Fraudulent Transfer Act (UFTA) | Balance sheet test, plus a rebuttable presumption of insolvency when the debtor is generally not paying debts as they become due (excluding bona fide disputes). Also an unreasonably small assets test |
| US corporate law | State distribution statutes (for example, Delaware surplus rules; Model Business Corporation Act §6.40) | Distributions restricted when the corporation could not pay debts as they come due or when total assets would fall below total liabilities |
| United Kingdom | Insolvency Act 1986 ss.123, 214, 238–240 | Cash flow test (s.123(1)(e)) and balance sheet test counting contingent and prospective liabilities (s.123(2)). *BNY Corporate Trustee Services v Eurosail* [2013] UKSC 28 requires a reasonable probability of future inability to pay for the balance sheet limb; *BTI 2014 LLC v Sequana SA* [2022] UKSC 25 addresses directors' duties when insolvency is likely |
| Canada | Bankruptcy and Insolvency Act s.2 ("insolvent person") | Three alternative limbs: unable to meet obligations as they generally become due, ceased paying current obligations in the ordinary course, or aggregate property at fair valuation insufficient to pay all obligations due and accruing due |
| Australia | Corporations Act ss.95A, 588E, 588G | Solvent if able to pay all debts as and when they become due and payable, a cash-flow-oriented test; statutory presumptions of insolvency can apply |
| Germany | Insolvenzordnung §§17–19 | Illiquidity (Zahlungsunfähigkeit) and over-indebtedness (Überschuldung), the latter tested with a going-concern forecast |
| Accounting standards | ASC 205-40; IAS 1; ISA 570 | Management and auditors evaluate substantial doubt about going-concern status over a look-forward period (generally at least 12 months) |

**US preference and fraudulent transfer mechanics (summary):**

- Under §547(b)(3), a preference requires the debtor to have been insolvent at the transfer date. Section 547(f) presumes insolvency during the 90 days before the petition, shifting the burden of going forward to the defendant.
- Under §548, the trustee must generally prove insolvency (or one of the alternative financial-condition elements) by a preponderance of the evidence when asserting constructive fraud.
- Lookback periods differ by claim, and state-law claims brought through §544(b) often reach further back than federal claims.
- Safe harbors, such as §546(e) for certain settlement and securities-contract transfers, can bar otherwise valid claims. See *Merit Management Group v. FTI Consulting* (U.S. 2018) on the scope of the safe harbor.

**Solvency certificate language.** Credit agreements typically define the borrower as "Solvent" using four parts, paraphrased here:

1. The fair value of its assets exceeds its total liabilities, including contingent liabilities.
2. The present fair salable value of its assets is not less than the amount required to pay probable liability on existing debts as they become absolute and matured.
3. It can pay its debts as they mature.
4. It does not have unreasonably small capital for its business.

These four parts mirror the three-pronged analytical framework.

### Three-Pronged Framework

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="sans-serif">
<rect x="0" y="0" width="760" height="330" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Three-Pronged Solvency Framework (svg_diagram)</text>
<rect x="20" y="50" width="220" height="120" rx="8" fill="#eaf2fb" stroke="#2c3e50" stroke-width="1.5" />
<text x="130" y="76" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">1. Balance Sheet Test</text>
<text x="130" y="100" text-anchor="middle" font-size="12" fill="#1a1a1a">Stock measure at one date</text>
<text x="130" y="120" text-anchor="middle" font-size="12" fill="#1a1a1a">Fair value of assets vs. total</text>
<text x="130" y="138" text-anchor="middle" font-size="12" fill="#1a1a1a">liabilities incl. contingent</text>
<text x="130" y="158" text-anchor="middle" font-size="12" font-style="italic" fill="#1a1a1a">Output: equity cushion</text>
<rect x="270" y="50" width="220" height="120" rx="8" fill="#eaf7ee" stroke="#2c3e50" stroke-width="1.5" />
<text x="380" y="76" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">2. Cash Flow Test</text>
<text x="380" y="100" text-anchor="middle" font-size="12" fill="#1a1a1a">Forward-looking flow measure</text>
<text x="380" y="120" text-anchor="middle" font-size="12" fill="#1a1a1a">Ability to pay debts as they</text>
<text x="380" y="138" text-anchor="middle" font-size="12" fill="#1a1a1a">mature (DSCR, liquidity runway)</text>
<text x="380" y="158" text-anchor="middle" font-size="12" font-style="italic" fill="#1a1a1a">Output: liquidity headroom</text>
<rect x="520" y="50" width="220" height="120" rx="8" fill="#fdf3e4" stroke="#2c3e50" stroke-width="1.5" />
<text x="630" y="76" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">3. Capital Adequacy Test</text>
<text x="630" y="100" text-anchor="middle" font-size="12" fill="#1a1a1a">Stressed buffer measure</text>
<text x="630" y="120" text-anchor="middle" font-size="12" fill="#1a1a1a">Capital sufficient for reasonably</text>
<text x="630" y="138" text-anchor="middle" font-size="12" fill="#1a1a1a">foreseeable downturns</text>
<text x="630" y="158" text-anchor="middle" font-size="12" font-style="italic" fill="#1a1a1a">Output: stressed headroom</text>
<line x1="130" y1="170" x2="260" y2="228" stroke="#2c3e50" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="380" y1="170" x2="380" y2="228" stroke="#2c3e50" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="630" y1="170" x2="500" y2="228" stroke="#2c3e50" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="170" y="232" width="420" height="64" rx="8" fill="#f4f4f4" stroke="#2c3e50" stroke-width="1.5" />
<text x="380" y="258" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">Solvency conclusion at each test date</text>
<text x="380" y="280" text-anchor="middle" font-size="12" fill="#1a1a1a">Each prong maps to a distinct statutory or contractual trigger</text>
</svg>

| Test | Core question | Time orientation | Primary measure | Typical legal hook |
| --- | --- | --- | --- | --- |
| Balance sheet | Are assets worth more than liabilities? | Point-in-time stock | Equity cushion at fair valuation | §101(32); §548(a)(1)(B)(ii)(I); UVTA §2(a); IA 1986 s.123(2) |
| Cash flow | Can debts be paid as they mature? | Forward flow (commonly 12–24 months, jurisdiction-dependent) | DSCR, liquidity headroom | §548(a)(1)(B)(ii)(III); UVTA §2(b) presumption; IA 1986 s.123(1)(e); Corporations Act s.95A |
| Capital adequacy | Is capital enough for foreseeable downturns? | Forward flow under stress | Stressed liquidity headroom, probability of shortfall | §548(a)(1)(B)(ii)(II); UVTA §4(a)(2)(i) |

### Balance Sheet Test

#### Core Formula

Let $FV(A_i)$ be the fair value of asset $i$ and $L_j$ the face amount of liability $j$ with probability of becoming payable $p_j$ ($p_j = 1$ for fixed, certain obligations):

$$\text{Equity Cushion} = \sum_{i} FV(A_i) - \sum_{j} p_j L_j$$

The entity is balance-sheet insolvent when the cushion is negative. The test must be applied **after giving effect to the transaction under review**. A dividend, guarantee, or acquisition-financing debt incurred in the transaction is included in the liabilities, and any consideration received is included in the assets.

#### Premise of Value

- **Going-concern premise:** appropriate when the entity was a functioning business not on the verge of liquidation. Assets are valued as an operating whole, including workforce, customer relationships, brand, and technology.
- **Liquidation premise:** appropriate when the business was failing and liquidation was the realistic outcome. Assets are valued at net realizable amounts from an orderly or forced disposal, less wind-down costs.
- Courts have described "fair valuation" as the amount obtainable over a reasonable time rather than a distressed fire-sale price. Authorities on this point include *In re Xonics Photochemical* (7th Cir. 1988) and *Moody v. Security Pacific Business Credit* (3d Cir. 1992). Verify citations and current treatment before relying on them.

#### Valuation Approaches for Assets

| Approach | Method | Typical use |
| --- | --- | --- |
| Income | Discounted cash flow: $EV = \sum_{t=1}^{N}\frac{FCF_t}{(1+WACC)^t} + \frac{TV}{(1+WACC)^N}$ | Operating businesses, intangibles, enterprise-level cross-check |
| Market | Guideline public companies, precedent transactions, observable market capitalization | Public companies; market-capitalization evidence was accepted in *In re Iridium Operating LLC* (S.D.N.Y. 2007), though it is weaker where the market lacked material information |
| Asset (cost/replacement) | Appraisals of PP&E, inventory, real estate | Asset-heavy entities, liquidation basis |

The **enterprise-value cross-check** compares total enterprise value plus non-operating assets against total liabilities. The result should reconcile with the asset-by-asset sum, including intangibles missing from the books.

#### Asset Adjustments

| Account | Typical forensic adjustment | Evidence |
| --- | --- | --- |
| Accounts receivable | Reserve for uncollectible, disputed, related-party, or fictitious balances | Aging reports, subsequent collections, customer confirmations |
| Inventory | Write down obsolete or slow-moving stock to net realizable value | Count observations, turnover analysis, sales after the test date |
| PP&E | Replace depreciated cost with appraised value | Appraisal reports, comparable sales |
| Goodwill | Eliminate book goodwill; value separately identifiable intangibles | Purchase price allocation, valuation reports |
| Unrecorded intangibles | Add fair value of customer relationships, trade names, technology, assembled workforce | Income and market approaches |
| Related-party and intercompany balances | Test collectibility; eliminate at the entity level where not recoverable | Intercompany confirmations, counterparty solvency |
| Restricted or encumbered assets | Identify liens and restrictions that affect realizable value | UCC searches, loan agreements |

#### Liability Adjustments

| Account | Typical forensic adjustment |
| --- | --- |
| Unrecorded liabilities | Search for guarantees, indemnities, take-or-pay and purchase commitments, tax exposures, warranty claims, environmental obligations, and litigation |
| Contingent and unliquidated claims | Probability-weight or otherwise estimate the amount reasonably expected to become payable (the approach in *Covey v. Commercial National Bank of Peoria*, 7th Cir. 1992); methods vary by jurisdiction |
| Pension and post-retirement obligations | Remeasure at current discount rates and actuarial assumptions |
| Lease obligations | Include the obligation recognized under ASC 842 or IFRS 16; treatment of claim caps varies by court |
| Deferred revenue and customer deposits | Include where performance or refund obligations exist |
| Subordinated debt | Generally counted in full as a liability; contractual subordination does not remove it from the sum of debts |
| Derivatives and guarantees | Include at fair value or expected payout |

#### Entity-Level Analysis

Solvency is tested **for each legal entity that made the transfer or incurred the obligation**, not for the consolidated group. In acquisition financings with upstream or cross-stream guarantees, each guarantor must be analyzed separately. This includes its guarantee exposure net of realistic contribution and subrogation rights, and the benefit it actually received.

**Example: Balance Sheet Test on a Dividend Recapitalization**

*Meridian Components* borrows an incremental $25 million term loan and pays a $25 million dividend to shareholders. Cash is unchanged, and liabilities rise by $25 million. All amounts are in $ millions. The contingent litigation exposure is a $25 million claim with an assessed 30\% probability of loss, giving $0.30 \times 25 = 7.5$.

| Line item | Book | Going-concern fair value | Liquidation (net) |
| --- | --- | --- | --- |
| Cash | 15.0 | 15.0 | 15.0 |
| Accounts receivable, net | 60.0 | 56.0 | 48.0 |
| Inventory | 50.0 | 42.0 | 30.0 |
| PP&E | 70.0 | 82.0 | 55.0 |
| Goodwill | 30.0 | 0.0 | 0.0 |
| Identifiable intangibles | 5.0 | 60.0 | 10.0 |
| Less: wind-down and disposal costs | 0.0 | 0.0 | (12.0) |
| **Total assets** | **230.0** | **255.0** | **146.0** |
| Accounts payable and accruals | 45.0 | 45.0 | 45.0 |
| Senior term loan | 110.0 | 110.0 | 110.0 |
| Revolver | 20.0 | 20.0 | 20.0 |
| Lease liabilities | 18.0 | 18.0 | 18.0 |
| Pension underfunding | 10.0 | 16.0 | 16.0 |
| Contingent litigation (30% × 25.0) | 0.0 | 7.5 | 7.5 |
| New debt funding the dividend | 25.0 | 25.0 | 25.0 |
| **Total liabilities** | **228.0** | **241.5** | **241.5** |
| **Equity cushion** | **+2.0** | **+13.5** | **−95.5** |

**Interpretation:**

- The book view shows a razor-thin positive cushion of 2.0.
- On a going-concern fair valuation, the entity is solvent by 13.5. The unrecorded identifiable intangibles of 60.0 carry the result.
- On a liquidation basis, the entity is deeply insolvent. Which premise is defensible therefore decides the outcome.
- **Sensitivity:** the going-concern cushion disappears if identifiable intangibles are worth less than $60.0 - 13.5 = 46.5$, a 22.5% reduction. The solvency conclusion is fragile and depends on the intangible valuation.

### Cash Flow Test

#### Concept

The cash flow test asks whether the entity could pay its debts **as they matured**, using reasonable projections available at the test date. It is a forward-looking analysis of sources and uses of cash, including:

- operating cash flow
- scheduled interest and principal
- undrawn committed credit availability
- realistic refinancing prospects

#### Metrics

Cash flow available for debt service:

$$CFADS = EBITDA - \text{Cash Taxes} - \Delta NWC - \text{Maintenance Capex}$$

Debt service coverage ratio:

$$DSCR = \frac{CFADS}{\text{Interest} + \text{Scheduled Principal}}$$

| Metric | Formula | Interpretation |
| --- | --- | --- |
| Interest coverage | $EBITDA / \text{Interest}$ | Thin coverage signals vulnerability to rate or earnings shocks |
| Liquidity headroom | Cash + undrawn available commitments − obligations due within horizon | Negative values indicate an expected payment failure absent new financing |
| Cash runway (months) | $\text{Liquidity} / \text{Monthly net burn}$ | Relevant for cash-burning entities |
| Current ratio / quick ratio | Current assets / current liabilities; (cash + receivables) / current liabilities | Screening indicators for near-term payment capacity |
| Days payable outstanding trend | $\frac{\text{Accounts payable}}{\text{COGS}} \times 365$ | Rising DPO may indicate stretching of suppliers to conserve cash |
| Debt maturity profile | Principal due by period | Balloon maturities create refinancing dependence |

#### Evaluating Projections

Because the analyst works from management's forecasts, the reasonableness of those forecasts is central:

- Compare projections with historical performance and forecast-versus-actual variance.
- Check whether the forecast was prepared in the ordinary course or created for the transaction.
- Examine assumptions on growth, margins, working capital, and capex against industry data and contracted backlog.
- Test dependence on refinancing, asset sales, or equity injections that were not committed.
- Review contemporaneous evidence: covenant compliance certificates, lender presentations, board materials, and rating agency reports.

#### Retrospective Indicators of Cash Flow Distress

- Delayed payroll, tax, or trade payments
- Forbearance agreements, covenant waivers, or reservation-of-rights letters
- Rapid revolver draw-down and borrowing-base shrinkage
- Going-concern emphasis in audit reports
- Cross-default notices

**Example: Cash Flow Test for the Same Entity**

Assumptions (in $ millions): total post-transaction debt of 155 (term loan 135 including the new 25, plus revolver 20), annual interest of 14, scheduled amortization of 11 per year, opening cash of 15, undrawn revolver availability of 10, and a term loan maturing at the end of Year 3.

| Item | Year 1 | Year 2 |
| --- | --- | --- |
| EBITDA | 40.0 | 44.0 |
| Less: cash taxes | (5.0) | (6.0) |
| Less: increase in working capital | (3.0) | (2.0) |
| Less: capex | (10.0) | (9.0) |
| **CFADS** | **22.0** | **27.0** |
| Interest | (14.0) | (14.0) |
| Scheduled principal | (11.0) | (11.0) |
| **Net cash flow after debt service** | **(3.0)** | **2.0** |
| Ending cash | 12.0 | 14.0 |
| **DSCR** | **0.88x** | **1.08x** |
| *Downside case: CFADS −25%* | 16.5 | 20.25 |
| Downside net cash flow | (8.5) | (4.75) |
| Downside ending cash | 6.5 | 1.75 |
| Downside DSCR | 0.66x | 0.81x |

**Interpretation:**

- Year 1 DSCR is below 1.0x, so debt service is partly funded from cash on hand. A DSCR below 1.0x in one year is not by itself dispositive [Inference]. The reasonableness of the forecast, available liquidity, and refinancing prospects matter.
- Under the downside case, cash falls to 1.75 by Year 2, leaving the entity reliant on the 10.0 revolver.
- The term loan balance at maturity is $135 - 3 \times 11 = 102$, so the entity's ability to pay as debts mature depends materially on refinancing in Year 3.

### Capital Adequacy Test

#### Concept

The capital adequacy test (unreasonably small capital) is distinct from insolvency. An entity can have assets exceeding liabilities and still hold too little capital for its business. Courts generally ask whether the entity could withstand reasonably foreseeable adverse conditions given its industry, volatility, and cash needs, rather than only the management case. *Moody v. Security Pacific* is a frequently cited authority on this inquiry, though the exact standard varies by jurisdiction.

#### Analytical Techniques

- **Projection stress testing:** cut revenues, compress margins, and increase working capital needs to a degree consistent with past downturns and industry cyclicality.
- **Variance calibration:** calibrate shocks from historical forecast-versus-actual dispersion and industry earnings volatility.
- **Peer capital structure benchmarking:** compare leverage, coverage, and liquidity with industry percentiles.
- **Minimum operating liquidity:** estimate the cash required to run the business (payroll, trade cycle, seasonal peaks) and test whether stressed liquidity stays above it.
- **Covenant headroom:** measure the distance to financial covenant breach under stress.
- **Probabilistic simulation:** estimate the probability that liquidity falls below zero or below the minimum requirement.

Stressed liquidity headroom over $T$ periods, where $L_0$ is opening liquidity (cash plus undrawn availability) and $M$ is the minimum liquidity requirement:

$$\text{Headroom}_T = L_0 + \sum_{t=1}^{T}\left(CFADS_t^{stress} - DS_t\right) - M$$

**Example: Capital Adequacy Assessment**

With opening liquidity of $15 + 10 = 25$ and an assumed minimum liquidity requirement of 8.0:

- Year 1 downside: liquidity is $25 - 8.5 = 16.5$, so headroom is $16.5 - 8.0 = 8.5$.
- Year 2 downside: liquidity is $16.5 - 4.75 = 11.75$, so headroom is $11.75 - 8.0 = 3.75$.

Headroom stays positive but shrinks sharply, and the Year 3 refinancing of about 102 is unfunded. The result supports a conclusion of thin capitalization. Whether that rises to "unreasonably small" depends on how reasonably foreseeable the downside case was, which is a fact-specific and legal judgment [Inference].

### Supplementary Quantitative Models

#### Distress Ratios

| Indicator | Formula | Heuristic concern (industry-dependent) |
| --- | --- | --- |
| Net leverage | $(\text{Debt} - \text{Cash}) / EBITDA$ | Elevated relative to peers |
| Interest coverage | $EBIT / \text{Interest}$ | Below roughly 1.5x |
| Working capital to assets | $WC / TA$ | Negative or declining |
| Retained earnings to assets | $RE / TA$ | Accumulated deficits |
| Cash conversion cycle | DIO + DSO − DPO | Lengthening |

Thresholds are heuristic and should be calibrated to the industry [Inference].

#### Altman Z-Score Family

The Altman models combine ratios into a discriminant score for bankruptcy risk. Variables: $X_1 = WC/TA$, $X_2 = RE/TA$, $X_3 = EBIT/TA$, $X_4$ = equity value to total liabilities, $X_5 = \text{Sales}/TA$.

| Model | Equation | Zones |
| --- | --- | --- |
| Original (public manufacturers), $X_4$ uses market value of equity | $Z = 1.2X_1 + 1.4X_2 + 3.3X_3 + 0.6X_4 + 1.0X_5$ | Safe > 2.99; grey 1.81–2.99; distress < 1.81 |
| Z′ (private manufacturers), $X_4$ uses book equity | $Z' = 0.717X_1 + 0.847X_2 + 3.107X_3 + 0.420X_4 + 0.998X_5$ | Safe > 2.90; grey 1.23–2.90; distress < 1.23 |
| Z″ (non-manufacturers; no $X_5$) | $Z'' = 6.56X_1 + 3.26X_2 + 6.72X_3 + 1.05X_4$ | Safe > 2.60; grey 1.10–2.60; distress < 1.10 |

The Z-score is a screening tool, not a solvency test. Its coefficients were estimated on historical samples, so predictive accuracy outside the original population (industry, era, size) may differ [Inference]. It also relies on reported financials, which can be manipulated.

**Example: Altman Z′ for Meridian (post-transaction, book basis)**

Assumed inputs (in $ millions): working capital 49, retained earnings −38 (accumulated deficit after the dividend), EBIT 28, book equity 2, sales 300, total assets 230, total liabilities 228.

$$Z' = 0.717(0.213) + 0.847(-0.165) + 3.107(0.122) + 0.420(0.009) + 0.998(1.304) \approx 1.70$$

A score of 1.70 falls in the grey zone, consistent with the thin, assumption-sensitive solvency picture.

#### Market-Based Indicators

For listed entities, the Merton structural model treats equity as a call option on firm assets. The distance to default is:

$$DD = \frac{\ln(V/D) + (\mu - \tfrac{1}{2}\sigma_V^2)T}{\sigma_V\sqrt{T}}$$

where $V$ is asset value, $D$ is the default barrier (debt), $\mu$ is expected asset return, $\sigma_V$ is asset volatility, and $T$ is the horizon. Credit default swap spreads, bond yields, and equity price behavior around the test date provide further corroboration. Market evidence is persuasive when the market was informed but weak where material information was concealed.

#### Going-Concern Accounting Signals

Under ASC 205-40, management evaluates whether conditions raise substantial doubt about the entity's ability to continue as a going concern within one year after the financial statements are issued. IAS 1 and ISA 570 require a comparable assessment over at least 12 months. Going-concern disclosures, qualified audit reports, and management's mitigation plans are contemporaneous evidence for both the going-concern premise and the cash flow test.

### Forensic Reconstruction Workflow

```mermaid
flowchart TD
    A["Define test date and legal standard"] --> B["Collect source records"]
    B --> C["Reconstruct pro forma balance sheet"]
    C --> D["Search for unrecorded liabilities and overstated assets"]
    D --> E["Restate to fair valuation"]
    E --> F{"Going concern premise supportable?"}
    F -- Yes --> G["Value on going-concern basis"]
    F -- No --> H["Value on liquidation basis"]
    G --> I["Balance sheet test"]
    H --> I
    C --> J["Rebuild cash flow forecast"]
    J --> K["Cash flow test"]
    J --> L["Stress and sensitivity analysis"]
    L --> M["Capital adequacy test"]
    I --> N["Triangulate with ratios and market indicators"]
    K --> N
    M --> N
    N --> O["Conclusion range with sensitivities"]
```

**Source records to collect:**

- General ledger, trial balances, and audited and interim financial statements
- Bank statements and cash receipts and disbursements
- Loan agreements, covenant compliance certificates, borrowing base certificates, and lender correspondence
- Board and committee minutes, management forecasts, and budgets
- Valuation reports, fairness opinions, and prior solvency opinions
- Tax filings, payable aging, and receivable aging
- Legal letters and litigation files
- Contracts (guarantees, indemnities, purchase commitments, leases)

**Procedures for finding unrecorded liabilities and overstated assets:**

- Subsequent disbursements testing to detect liabilities incurred before the test date
- Legal confirmations and review of litigation, regulatory, and tax exposures
- Review of off-balance-sheet structures, variable interest entities, and related-party arrangements
- Receivable confirmations, inventory observations and roll-back, and fixed-asset existence testing
- Journal entry analysis for unusual manual entries near period ends, and for capitalized costs that should have been expensed

### Python Implementation

The script reproduces the worked example: balance sheet cushions on three bases, DSCR, and the Altman Z′ score. A short Monte Carlo helper for capital adequacy is included after the output.

```python
ASSETS = {
    "Book":          {"cash": 15, "ar": 60, "inv": 50, "ppe": 70, "goodwill": 30, "intang": 5},
    "Going concern": {"cash": 15, "ar": 56, "inv": 42, "ppe": 82, "goodwill": 0,  "intang": 60},
    "Liquidation":   {"cash": 15, "ar": 48, "inv": 30, "ppe": 55, "goodwill": 0,  "intang": 10},
}
WIND_DOWN = {"Book": 0.0, "Going concern": 0.0, "Liquidation": 12.0}
LIABS = {
    "Book":          {"ap": 45, "term": 110, "rev": 20, "lease": 18, "pension": 10, "litig": 0.0,        "new_debt": 25},
    "Going concern": {"ap": 45, "term": 110, "rev": 20, "lease": 18, "pension": 16, "litig": 0.30 * 25, "new_debt": 25},
    "Liquidation":   {"ap": 45, "term": 110, "rev": 20, "lease": 18, "pension": 16, "litig": 0.30 * 25, "new_debt": 25},
}

def balance_sheet_test(basis):
    assets = sum(ASSETS[basis].values()) - WIND_DOWN[basis]
    liabs = sum(LIABS[basis].values())
    return assets, liabs, assets - liabs

def dscr(cfads, interest, principal):
    return cfads / (interest + principal)

def altman_z_prime(wc, re, ebit, bv_equity, sales, ta, tl):
    x1, x2, x3 = wc / ta, re / ta, ebit / ta
    x4, x5 = bv_equity / tl, sales / ta
    return 0.717 * x1 + 0.847 * x2 + 3.107 * x3 + 0.420 * x4 + 0.998 * x5

def zone_prime(z):
    return "Safe" if z > 2.90 else "Grey" if z >= 1.23 else "Distress"

print(f"{'Basis':<15}{'Assets':>8}{'Liabs':>8}{'Cushion':>9}{'A/L':>6}")
for basis in ASSETS:
    a, l, c = balance_sheet_test(basis)
    print(f"{basis:<15}{a:>8.1f}{l:>8.1f}{c:>9.1f}{a / l:>6.2f}")

_, _, cushion_gc = balance_sheet_test("Going concern")
intang = ASSETS["Going concern"]["intang"]
print(f"Breakeven identifiable intangibles: {intang - cushion_gc:.1f} "
      f"({cushion_gc / intang:.1%} decline from {intang:.1f})")

print(f"DSCR Year 1 base:   {dscr(22, 14, 11):.2f}")
print(f"DSCR Year 2 base:   {dscr(27, 14, 11):.2f}")
print(f"DSCR Year 1 stress: {dscr(22 * 0.75, 14, 11):.2f}")

z = altman_z_prime(wc=49, re=-38, ebit=28, bv_equity=2, sales=300, ta=230, tl=228)
print(f"Altman Z' (private firm): {z:.2f} ({zone_prime(z)})")
```

**Output**



```
Basis             Assets   Liabs  Cushion   A/L
Book               230.0   228.0      2.0  1.01
Going concern      255.0   241.5     13.5  1.06
Liquidation        146.0   241.5    -95.5  0.60
Breakeven identifiable intangibles: 46.5 (22.5% decline from 60.0)
DSCR Year 1 base:   0.88
DSCR Year 2 base:   1.08
DSCR Year 1 stress: 0.66
Altman Z' (private firm): 1.70 (Grey)
```

**Example: Monte Carlo Capital Adequacy Helper**

```python
import numpy as np

def prob_liquidity_shortfall(cfads_mean, cfads_vol, debt_service,
                             opening_liquidity, min_liquidity=0.0,
                             n=100_000, seed=42):
    """Share of simulated paths in which liquidity falls below the minimum."""
    rng = np.random.default_rng(seed)
    years = len(cfads_mean)
    shocks = rng.normal(loc=cfads_mean, scale=cfads_vol, size=(n, years))
    liquidity = opening_liquidity + np.cumsum(shocks - debt_service, axis=1)
    return (liquidity.min(axis=1) < min_liquidity).mean()

# Illustrative call: volatility must be calibrated to historical variance.
p = prob_liquidity_shortfall(np.array([22.0, 27.0]), cfads_vol=8.0,
                             debt_service=25.0, opening_liquidity=25.0,
                             min_liquidity=8.0)
```

Simulated results vary with the distribution family, volatility calibration, and correlation assumptions, so no numeric output is shown. The normal distribution is a simplification. Heavier-tailed or regime-based models may be more appropriate for cyclical businesses.

### Hindsight, Burden of Proof, and Expert Challenges

- **Hindsight:** solvency is generally judged on information known or reasonably knowable at the test date. Subsequent events may be admitted to the extent they illuminate conditions that existed at that date, but their weight varies by court and fact pattern.
- **Burden of proof:** the party asserting insolvency usually carries the burden, subject to statutory presumptions. Examples are the 90-day preference presumption under §547(f) and the UVTA presumption arising from generally not paying debts as they come due. Presumptions are rebuttable and their mechanics differ by jurisdiction.
- **Dueling experts:** opposing experts commonly disagree on the premise of value, discount rates and terminal values, projection reasonableness, and the treatment of contingent liabilities. Reconciling valuation differences line by line, and presenting a range with sensitivities, makes the analysis more resilient to challenge.
- **Admissibility:** expert methodology is evaluated under reliability standards such as Federal Rule of Evidence 702 and *Daubert*, so document data sources, assumptions, and methods.
- **Reliance on solvency opinions:** a third-party solvency opinion can evidence good faith, but it does not by itself establish solvency, and its assumptions can be attacked.

### Common Pitfalls and Red Flags

**Analytical pitfalls:**

- Relying on book values without fair valuation adjustments
- Applying a going-concern premise to an entity that was effectively failing, or applying a liquidation premise to a viable operating business
- Testing consolidated solvency when the legal question is entity-specific
- Omitting the transaction's own liabilities, such as new acquisition debt or guarantees, from the post-transaction test
- Ignoring contingent liabilities or treating all of them as either zero or certain
- Using projections prepared after the fact or adjusted with hindsight
- Double counting value, such as including both an enterprise value and the separately valued assets it already reflects
- Treating a Z-score or single ratio as a legal conclusion

**Red flags of manipulated or unreliable financial inputs:**

- Receivables growing faster than revenue, or unexplained related-party receivables
- Capitalization of costs that should be expensed
- Reserve releases that smooth earnings
- Off-balance-sheet obligations, undisclosed guarantees, or side agreements
- Round-trip transactions and unusual period-end entries
- Persistent gaps between reported earnings and operating cash flow

**Key Points**

- Solvency analysis has three complementary tests: the balance sheet test (stock), the cash flow test (flow), and the capital adequacy test (stressed buffer). Different statutes and contracts invoke different tests.
- Legal "fair valuation" differs from book value. The premise of value (going concern versus liquidation) can reverse the outcome, as the worked example shows.
- The test must be applied after giving effect to the transaction under review, at the entity level, using information available at the test date.
- Contingent liabilities, unrecorded obligations, and unrecorded intangibles are the most common sources of adjustment disputes.
- Forward-looking tests depend on the reasonableness of projections, which should be tested against historical accuracy, industry data, and contemporaneous evidence.
- Screening models such as Altman Z-scores, ratio analysis, and market indicators corroborate but never replace the legal tests.
- Present conclusions as ranges with sensitivities, since marginal results can flip under small valuation changes.
- Jurisdiction-specific law, presumptions, and case law vary and change, so confirm current authority with counsel.

**Conclusion**

Solvency analysis combines accounting reconstruction, valuation, cash flow forecasting, and legal standards. A defensible forensic opinion states the legal standard and test date, restates the financial position to fair valuation, evaluates forward-looking payment capacity and capital sufficiency, and triangulates across independent indicators. It then reports a reasoned range with explicit sensitivities rather than a single point estimate.

**Related Topics**

- Preference and fraudulent transfer (avoidance action) quantification
- Reasonably equivalent value analysis
- Business valuation for distressed entities
- Liquidation analysis and the best-interests test
- Leveraged buyout and dividend recapitalization solvency opinions
- Insolvent and wrongful trading liability
- Going-concern assessment under ASC 205-40 and ISA 570
- Detection of unrecorded liabilities and financial statement manipulation
- Distress prediction models (Ohlson, Zmijewski, Merton structural models)
- Expert witness reports and rebuttal of opposing solvency opinions