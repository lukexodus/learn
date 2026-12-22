## Bank Financial Reporting and Regulatory Capital


### Scope and Conceptual Foundation

A bank reports on two parallel tracks that share the same underlying balance sheet but answer different questions.

- **Financial reporting** (IFRS Accounting Standards, or US GAAP) measures performance and financial position for investors. Its key principles are accrual, fair presentation and expected-loss recognition.
- **Regulatory capital** (the Basel Committee's Basel III framework, as implemented nationally) measures loss-absorbing capacity relative to risk for supervisors and depositors. Its key principles are prudence, comparability and minimum buffers.

The accounting numbers (equity, provisions, fair values) feed the regulatory numbers (CET1 capital, risk-weighted assets), but a series of **prudential filters and deductions** sits between them. Understanding both tracks, and the bridge between them, is the core of bank financial analysis and bank forensic work.

**Refresher on foundational terms**

| Term | Concise meaning |
| --- | --- |
| Net interest income (NII) | Interest earned on loans and securities less interest paid on deposits and wholesale funding |
| Expected credit loss (ECL) | Probability-weighted estimate of credit losses, discounted to present value. It is the basis of IFRS 9 and of CECL (ASC 326-20) |
| CECL | Current Expected Credit Loss model in US GAAP (ASC 326), requiring lifetime expected losses at initial recognition |
| Probability of default (PD), loss given default (LGD), exposure at default (EAD) | The three standard credit risk parameters used for both ECL and regulatory risk weights |
| Risk-weighted assets (RWA) | Exposures multiplied by regulatory risk weights, plus capital charges for market, operational and credit valuation adjustment risk expressed as RWA equivalents |
| Common Equity Tier 1 (CET1) | Highest-quality regulatory capital: common shares, retained earnings and accumulated other comprehensive income (AOCI), net of regulatory deductions |
| Additional Tier 1 (AT1) | Perpetual, loss-absorbing instruments (for example, contingent convertibles), going-concern capital |
| Tier 2 (T2) | Subordinated debt and certain provisions, gone-concern capital |
| Basel III | The Basel Committee's post-crisis framework, comprising Pillar 1 minimum requirements, Pillar 2 supervisory review and Pillar 3 market disclosure |
| Output floor | Basel III reform requiring internally modelled RWA to be at least a set percentage of standardised RWA |

**Key Points**

- The IASB (IFRS) and FASB (US GAAP) models differ materially in credit loss recognition and classification, but both produce an allowance that the regulator then treats as a capital-relevant item.
- Regulatory capital is not the same as accounting equity. Reconciling the two is a required exercise in Pillar 3 disclosures.
- Behaviours and thresholds described here follow Basel Committee standards. National rules (US, EU, UK and others) differ in scope, calibration and timing.

### Bank Business Model and Financial Statements

#### Balance Sheet Structure

| Assets | Liabilities and equity |
| --- | --- |
| Cash and central bank balances | Customer deposits (retail, corporate, wholesale) |
| Loans and advances, net of allowance | Repurchase agreements and short-term wholesale funding |
| Debt securities (HTM, AFS, FVTPL, or the IFRS 9 equivalents) | Long-term debt, including subordinated and AT1 instruments |
| Trading assets and derivative assets | Derivative liabilities and trading liabilities |
| Goodwill and intangibles, mortgage servicing rights, deferred tax assets | Provisions for off-balance-sheet commitments |
|  | Shareholders' equity (common, preferred, AOCI) |

A bank is highly leveraged by design. A typical equity-to-assets ratio is 6% to 12%, so small percentage changes in asset values or provisions can erase a large share of equity.

#### Income Statement Structure

$$\text{Pre-tax income} = NII + \text{Non-interest income} - \text{Non-interest expense} - \text{Credit loss expense}$$

Non-interest income includes fees and commissions, trading and fair value results, and insurance or asset management income where applicable. Credit loss expense is the change in the allowance plus net write-offs.

IFRS 18 *Presentation and Disclosure in Financial Statements*, effective for annual periods beginning on or after 1 January 2027, replaces IAS 1 and introduces operating, investing and financing categories in the statement of profit or loss. It contains specific requirements for entities whose main business is providing financing to customers, so banks should confirm the classification of interest income and expense under the final standard.

#### Key Performance and Risk Ratios

| Ratio | Formula | Interpretation |
| --- | --- | --- |
| Net interest margin (NIM) | $NII / \text{average interest-earning assets}$ | Core spread profitability |
| Efficiency (cost-to-income) ratio | $\text{Non-interest expense} / (NII + \text{Non-interest income})$ | Operating productivity |
| Cost of risk | $\text{Credit loss expense} / \text{average gross loans}$ | Annualised credit cost |
| NPL ratio | $\text{Non-performing loans} / \text{gross loans}$ | Asset quality |
| Coverage ratio | $\text{Allowance} / \text{non-performing loans}$ | Reserve adequacy |
| ROTCE | $\text{Net income to common} / \text{average tangible common equity}$ | Shareholder return |
| RWA density | $RWA / \text{total assets}$ | Average riskiness of the balance sheet |
| Loan-to-deposit ratio | $\text{Loans} / \text{customer deposits}$ | Funding structure |

### Classification and Measurement of Financial Assets

#### IFRS 9

IFRS 9 *Financial Instruments* classifies a financial asset by two tests.

1. **Business model test**: hold to collect contractual cash flows, hold to collect and sell, or other.
2. **Solely payments of principal and interest (SPPI) test**: whether contractual cash flows are only principal and interest on the principal outstanding.

| Business model | SPPI result | Measurement category |
| --- | --- | --- |
| Hold to collect | Pass | Amortised cost |
| Hold to collect and sell | Pass | Fair value through OCI (FVOCI), with recycling |
| Other, or SPPI fail | Not applicable or fail | Fair value through profit or loss (FVTPL) |

Equity instruments are FVTPL, with an irrevocable election for FVOCI without recycling for non-trading equity. Financial liabilities are generally at amortised cost, with FVTPL for trading and fair-value-option items. For liabilities under the fair value option, own-credit changes go to OCI.

#### US GAAP

US GAAP uses an instrument-and-intent model. Debt securities are classified as:

- **Held to maturity (HTM)**: amortised cost.
- **Available for sale (AFS)**: fair value, with unrealised gains and losses in OCI.
- **Trading**: fair value through net income.

Loans held for investment are measured at amortised cost, with the allowance under ASC 326-20. Loans held for sale are at the lower of cost or fair value. Equity securities are at fair value through net income (ASC 321), with a measurement alternative for those without readily determinable fair values.

#### Effective Interest Method

Interest income on amortised-cost assets uses the **effective interest rate (EIR)**, which discounts estimated future cash receipts to the gross carrying amount:

$$GCA_0 = \sum_{t=1}^{T} \frac{CF_t}{(1+EIR)^t}$$

Fees that are an integral part of the EIR (origination fees, directly attributable costs) are deferred and amortised. US GAAP reaches a broadly similar outcome under ASC 310-20 (deferral of nonrefundable fees and direct costs), though mechanics and exceptions differ.

### Credit Loss Impairment

#### IFRS 9 Three-Stage Model

| Stage | Trigger | Allowance basis | Interest revenue basis |
| --- | --- | --- | --- |
| 1 | No significant increase in credit risk (SICR) since initial recognition | 12-month ECL | EIR × gross carrying amount |
| 2 | SICR since initial recognition (30 days past due is a rebuttable presumption) | Lifetime ECL | EIR × gross carrying amount |
| 3 | Credit-impaired (90 days past due is a rebuttable presumption of default) | Lifetime ECL | EIR × net carrying amount (after allowance) |
| POCI | Purchased or originated credit-impaired | Lifetime ECL, recognised through credit-adjusted EIR | Credit-adjusted EIR on amortised cost |

The measurement of ECL must reflect (IFRS 9 para 5.5.17):

- an unbiased, probability-weighted amount determined from a range of outcomes,
- the time value of money, and
- reasonable and supportable information on past events, current conditions and forecasts of future economic conditions.

A scenario-weighted lifetime ECL with marginal default probabilities is:

$$ECL = \sum_{s} w_s \sum_{t=1}^{T} \frac{PD^{marg}_{s,t} \times LGD_{s,t} \times EAD_{s,t}}{(1+EIR)^{t}}$$

where $w_s$ is the probability weight of scenario $s$, $PD^{marg}_{s,t}$ is the marginal probability of default in period $t$ under scenario $s$, and the discount rate is the EIR (or an approximation). For a 12-month ECL, the sum is limited to the first 12 months.

```mermaid
flowchart TD
    A["Financial asset recognised"] --> B["Stage 1: 12-month ECL, interest on gross carrying amount"]
    B --> C{"Significant increase in credit risk since initial recognition?"}
    C -- "No" --> B
    C -- "Yes" --> D["Stage 2: lifetime ECL, interest on gross carrying amount"]
    D --> E{"Credit-impaired or in default?"}
    E -- "No" --> F{"Credit risk improved to below SICR threshold?"}
    F -- "Yes" --> B
    F -- "No" --> D
    E -- "Yes" --> G["Stage 3: lifetime ECL, interest on net carrying amount"]
    G --> H{"Cured per policy criteria?"}
    H -- "Yes" --> D
    H -- "No" --> G
    G --> I["Write-off when no reasonable expectation of recovery"]
```

**Simplified and special approaches**

- Trade receivables, contract assets and (by election) lease receivables may use lifetime ECL from initial recognition, with no staging.
- Loan commitments and financial guarantees carry an ECL provision recognised as a liability. For revolving facilities, the exposure period can extend beyond the contractual period to the period over which the bank is exposed to credit risk.
- A **low credit risk** practical expedient allows an entity to assume no SICR for investment-grade-type exposures. Many banks do not use it for loan portfolios.

#### US GAAP CECL (ASC 326-20)

CECL requires the allowance for credit losses on financial assets at amortised cost to reflect lifetime expected losses at initial recognition. There are no stages and no SICR test.

- **Measurement**: the expected loss over the contractual term, adjusted for expected prepayments, but not for extensions or renewals unless they are not unconditionally cancellable by the entity.
- **Pooling**: assets with similar risk characteristics are evaluated collectively. Assets that do not share risk characteristics are evaluated individually.
- **Methods allowed**: discounted cash flow, loss-rate, roll-rate, probability-of-default and loss-given-default, and aging schedules. The standard does not prescribe one.
- **Forecasts**: reasonable and supportable forecasts for a period, then reversion to historical loss information (immediately or on a straight-line basis) over the remaining life.
- **Presentation**: the allowance is a contra-asset. The credit loss expense is recorded in earnings. Off-balance-sheet credit exposures carry a separate liability.
- **Purchased credit-deteriorated (PCD) assets**: the initial allowance is added to the purchase price (a "gross-up") with no initial P&L charge.
- **Available-for-sale securities** (ASC 326-30): credit losses are recognised through an allowance, limited by the amount that fair value is below amortised cost. Non-credit losses remain in OCI.
- **Troubled debt restructurings (TDRs)**: ASU 2022-02 eliminated the TDR recognition and measurement model for entities that adopted CECL. It added disclosures on certain modifications to borrowers experiencing financial difficulty and gross write-offs by origination year (vintage).

#### IFRS 9 and CECL Compared

| Dimension | IFRS 9 | CECL |
| --- | --- | --- |
| Day-one allowance | 12-month ECL (stage 1) | Lifetime expected loss |
| Staging | Yes, three stages | No |
| Interest on impaired assets | Net carrying amount (stage 3) | Nonaccrual policy, typically at 90 days past due, with cash-basis or cost-recovery treatment |
| Forecast horizon | Probability-weighted scenarios across the expected life | Reasonable and supportable period, then reversion |
| Discounting | Required (EIR) | Optional for DCF methods, no discounting needed for loss-rate methods |
| Securities | FVOCI debt assets carry ECL through OCI | AFS allowance with fair value floor |
| Typical effect | Lower day-one allowance, "cliff" at SICR | Higher day-one allowance, steadier build |

Both models are inherently sensitive to macroeconomic forecasts. Management overlays (post-model adjustments) are common in both, and they need separate documentation and governance. [Inference: overlay size and persistence varies across banks and cycles.]

#### ECL Worked Example

**Example**

A bank holds a performing corporate loan portfolio with EAD of CU 10,000,000. Three macroeconomic scenarios are used.

| Scenario | Weight | 12-month PD | Lifetime cumulative PD | LGD |
| --- | --- | --- | --- | --- |
| Base | 50% | 2.0% | 9% | 40% |
| Upside | 20% | 1.2% | 6% | 35% |
| Downside | 30% | 4.5% | 16% | 50% |

For clarity, EAD is held constant and discounting is ignored. A real calculation applies marginal PDs, amortising EAD and discounting.

**Step 1: Stage 1 (12-month ECL)**

| Scenario | Calculation | Scenario ECL (CU) | Weighted (CU) |
| --- | --- | --- | --- |
| Base | 10,000,000 × 0.020 × 0.40 | 80,000 | 40,000 |
| Upside | 10,000,000 × 0.012 × 0.35 | 42,000 | 8,400 |
| Downside | 10,000,000 × 0.045 × 0.50 | 225,000 | 67,500 |
| **Total** |  |  | **115,900** |

**Step 2: The portfolio is transferred to Stage 2 (lifetime ECL)**

| Scenario | Calculation | Scenario ECL (CU) | Weighted (CU) |
| --- | --- | --- | --- |
| Base | 10,000,000 × 0.09 × 0.40 | 360,000 | 180,000 |
| Upside | 10,000,000 × 0.06 × 0.35 | 210,000 | 42,000 |
| Downside | 10,000,000 × 0.16 × 0.50 | 800,000 | 240,000 |
| **Total** |  |  | **462,000** |

**Step 3: Journal entry for the transfer**

| Entry | Debit | Credit | CU |
| --- | --- | --- | --- |
| Increase allowance on SICR | Credit loss expense | Loss allowance | 346,100 |

**Output**

- The stage transfer increases the allowance by CU 346,100 (462,000 less 115,900), a 3.99-fold jump. This is the "cliff effect" that makes SICR criteria a significant judgement.
- Under CECL, the allowance on day one would be closer to CU 462,000, with no stage transfer shock, although the amount is still revised for forecast changes in later periods.
- The downside scenario contributes 52% of the stage 2 allowance even though it carries only a 30% weight, so scenario weights are a key audit and forensic target.

#### Interest on a Stage 3 Asset

**Example**

A loan has a gross carrying amount of CU 1,000,000, a stage 3 allowance of CU 300,000 and an EIR of 6%.

$$\text{Interest revenue} = (1{,}000{,}000 - 300{,}000) \times 6\% = 42{,}000$$

Under IFRS 9, CU 42,000 is recognised as interest revenue. Gross-basis interest of CU 60,000 would overstate income. Under US GAAP, the loan would typically be on nonaccrual, and interest would be recognised on a cash basis or as a reduction of principal, depending on policy.

### Other Significant Reporting Areas

| Area | IFRS | US GAAP | Banking relevance |
| --- | --- | --- | --- |
| Fair value measurement | IFRS 13 | ASC 820 | Level 3 inputs for illiquid securities, MSRs and derivatives. Credit and debit valuation adjustments (CVA/DVA) are applied to derivatives. |
| Derivatives and hedge accounting | IFRS 9 (macro hedging via IAS 39 carve-out or the dynamic risk management project, which remains under development [Unverified: confirm status]) | ASC 815, including the portfolio layer method (ASU 2022-01) | Interest rate risk hedges of fixed-rate loans and deposits |
| Securitisation and transfers | IFRS 9 derecognition (risks and rewards, then control) | ASC 860 (control, legal isolation) and ASC 810 (variable interest entities) | Off-balance-sheet treatment versus on-balance-sheet, and the link to capital relief |
| Consolidation | IFRS 10 | ASC 810 | Structured entities, funds |
| Offsetting | IAS 32 | ASC 210-20, ASC 815-10-45 | Gross versus net presentation of repos and derivatives, with large effects on leverage ratio exposure |
| Provisions and contingencies | IAS 37 | ASC 450 | Conduct and litigation reserves |
| Leases | IFRS 16 | ASC 842 | Branch premises |
| Goodwill | Impairment-only (IAS 36) | Impairment-only (ASC 350) | Deducted from CET1 regardless |
| Loan modifications | IFRS 9 modification gain or loss, derecognition tests | ASC 310-20, ASU 2022-02 disclosures | Forbearance and evergreening risk |
| Disclosures | IFRS 7 | ASC 825, 326, 310 | Credit quality, maturity, market risk, liquidity |

### Regulatory Capital Framework

#### Three Pillars

| Pillar | Content |
| --- | --- |
| Pillar 1 | Minimum capital for credit, market and operational risk, plus CVA, calculated under prescribed methods |
| Pillar 2 | Supervisory review: internal capital adequacy assessment process (ICAAP), supervisory review and evaluation process (SREP), additional bank-specific requirements, interest rate risk in the banking book (IRRBB) and stress testing |
| Pillar 3 | Public disclosure of capital, RWA, leverage, liquidity, credit quality and remuneration to support market discipline |

#### Capital Components and Minimums

| Component | Minimum (% of RWA) | Main characteristics |
| --- | --- | --- |
| CET1 | 4.5% | Common shares, retained earnings, AOCI, other disclosed reserves; fully loss-absorbing, no maturity, fully discretionary distributions |
| Tier 1 (CET1 + AT1) | 6.0% | AT1: perpetual, subordinated, non-cumulative discretionary coupons, loss absorption through write-down or conversion at a trigger |
| Total capital (Tier 1 + T2) | 8.0% | T2: subordinated debt with at least five-year original maturity, with amortisation in the last five years; certain general provisions |

**Buffers (all met with CET1)**

| Buffer | Level | Purpose |
| --- | --- | --- |
| Capital conservation buffer (CCB) | 2.5% | Absorbs losses in stress, restricts distributions if breached |
| Countercyclical capital buffer (CCyB) | 0% to 2.5%, set by national authorities | Leans against credit booms |
| G-SIB surcharge | 1.0% to 3.5% by bucket | Systemic importance |
| D-SIB buffer | National discretion | Domestic systemic importance |

**Other requirements**

- **Leverage ratio**: Tier 1 capital divided by total exposure measure, at least 3%. A leverage buffer for G-SIBs is set at 50% of the risk-based G-SIB surcharge in the Basel text. National implementations (for example, the US supplementary leverage ratio and its enhanced version for large banks) have been subject to recalibration, so confirm current rules. [Unverified: current US eSLR calibration]
- **TLAC and MREL**: total loss-absorbing capacity and minimum requirement for own funds and eligible liabilities, so that failing banks can be recapitalised through bail-in. The Financial Stability Board's TLAC standard for G-SIBs sets 18% of RWA and 6.75% of the leverage exposure measure after the phase-in, with the exact calibration varying by jurisdiction.
- **Liquidity coverage ratio (LCR)**: stock of high-quality liquid assets (HQLA) over 30-day stressed net cash outflows, at least 100%.
- **Net stable funding ratio (NSFR)**: available stable funding over required stable funding, at least 100%.

$$LCR = \frac{\text{Stock of HQLA}}{\text{Total net cash outflows over 30 days}} \geq 100\%$$



$$NSFR = \frac{\text{Available stable funding}}{\text{Required stable funding}} \geq 100\%$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img" aria-labelledby="stack1">
<title id="stack1">Illustrative Capital Requirement Stack (svg_diagram)</title>
<rect x="0" y="0" width="760" height="300" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Illustrative Capital Requirement Stack (svg_diagram)</text>
<text x="40" y="56" font-family="Arial, sans-serif" font-size="12" fill="#444444">Percent of RWA; scale: 1 percentage point = 40 px; CCyB and G-SIB surcharge shown at 1.0% for illustration</text>
<rect x="40" y="70" width="180" height="60" fill="#cfe2f3" stroke="#1f4e79" stroke-width="1.5" />
<text x="130" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">CET1 minimum</text>
<text x="130" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">4.5%</text>
<rect x="220" y="70" width="60" height="60" fill="#d9ead3" stroke="#38761d" stroke-width="1.5" />
<text x="250" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">AT1</text>
<text x="250" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">1.5%</text>
<rect x="280" y="70" width="80" height="60" fill="#fff2cc" stroke="#bf9000" stroke-width="1.5" />
<text x="320" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Tier 2</text>
<text x="320" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">2.0%</text>
<rect x="360" y="70" width="100" height="60" fill="#fce5cd" stroke="#b45f06" stroke-width="1.5" />
<text x="410" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">CCB</text>
<text x="410" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">2.5%</text>
<rect x="460" y="70" width="40" height="60" fill="#e6d9f2" stroke="#674ea7" stroke-width="1.5" />
<text x="480" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">CCyB</text>
<text x="480" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">1.0%</text>
<rect x="500" y="70" width="40" height="60" fill="#f4cccc" stroke="#990000" stroke-width="1.5" />
<text x="520" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">G-SIB</text>
<text x="520" y="116" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">1.0%</text>
<line x1="40" y1="150" x2="220" y2="150" stroke="#1f4e79" stroke-width="2" />
<text x="130" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">CET1 4.5%</text>
<line x1="40" y1="190" x2="280" y2="190" stroke="#38761d" stroke-width="2" />
<text x="160" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Tier 1 6.0%</text>
<line x1="40" y1="230" x2="360" y2="230" stroke="#bf9000" stroke-width="2" />
<text x="200" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Total capital 8.0%</text>
<line x1="40" y1="270" x2="540" y2="270" stroke="#990000" stroke-width="2" />
<text x="290" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Total capital with buffers 12.5% (CET1 with buffers 9.0%)</text>
</svg>

#### Distribution Constraints (Capital Conservation)

When the CET1 ratio falls into the buffer range, the bank must retain a share of earnings. In the Basel text, with the 2.5% conservation buffer alone, the minimum conservation standards are:

| CET1 ratio band | Minimum share of earnings to be conserved |
| --- | --- |
| 4.5% to 5.125% | 100% |
| Above 5.125% to 5.75% | 80% |
| Above 5.75% to 6.375% | 60% |
| Above 6.375% to 7.0% | 40% |
| Above 7.0% | 0% |

In the EU and UK, breaching the combined buffer triggers restrictions under the **maximum distributable amount (MDA)**, covering dividends, AT1 coupons and variable remuneration. In the US, the stress capital buffer (SCB) framework applies a similar distribution limit mechanism.

#### Regulatory Adjustments and Deductions

| Item | Treatment |
| --- | --- |
| Goodwill and other intangibles (net of related deferred tax liability) | Deducted from CET1 |
| Deferred tax assets from tax losses carried forward | Deducted in full |
| Deferred tax assets from temporary differences, mortgage servicing rights, significant investments in unconsolidated financial institutions | Deducted above thresholds (the Basel thresholds are 10% of CET1 for each item, with 15% on aggregate); amounts below are risk-weighted at 250% |
| Cash flow hedge reserve | Reversed (derecognised) from CET1 |
| Gains or losses from own credit risk on fair-valued liabilities and DVA on derivatives | Reversed from CET1 |
| Defined benefit pension fund assets | Deducted, net of related deferred tax liability |
| Shortfall of provisions to expected loss (IRB banks) | Deducted from CET1 |
| Investments in own shares and reciprocal cross-holdings | Deducted |
| Prudent valuation adjustment (EU/UK) | Deducted for fair-valued positions subject to valuation uncertainty |
| Securitisation positions | Risk-weighted or deducted, depending on rating and approach |

**AOCI treatment**: under the Basel framework, unrealised gains and losses on securities held at fair value through OCI generally flow into CET1. In the US, "advanced approaches" firms have included AOCI in regulatory capital, while other banks were permitted an opt-out election under the 2013 rule. The 2023 and 2026 US proposals have addressed whether to remove this opt-out for more banks, so confirm the current rule before relying on this point. [Unverified: current US AOCI treatment under the 2026 proposals]

#### Provisions in Regulatory Capital

- **Standardised approach banks**: general provisions (allowances not attributable to specific impaired assets) can be included in Tier 2 up to 1.25% of credit RWA.
- **IRB banks**: any excess of total eligible provisions over total expected loss can be included in Tier 2 up to 0.6% of credit RWA. A shortfall is deducted from CET1.
- **US**: the allowance for credit losses is included in Tier 2 up to 1.25% of standardised RWA, and CECL adoption carried an optional three-year phase-in of the day-one effect on CET1. [Inference: for most banks that adopted CECL in 2020 to 2023 the transition has ended or is ending; verify the bank-specific election.]
- **EU IFRS 9 transitional arrangements** (CRR Article 473a) offered a phase-in of the day-one and subsequent ECL impacts. [Inference: these have largely expired; confirm any remaining bank-specific effect.]

### Risk-Weighted Assets

#### Credit Risk

**Standardised approach** (Basel III final reforms): risk weights depend on exposure class, external rating or, where ratings are not allowed, internal due diligence grades, and for real estate, loan-to-value (LTV). Illustrative Basel weights (jurisdictions apply options and may differ):

| Exposure | Illustrative risk weight |
| --- | --- |
| Sovereigns rated AAA to AA- | 0% |
| Residential mortgage (general), LTV above 80% to 90% | 40% |
| Regulatory retail | 75% |
| Corporates, investment grade (rated, where ratings are used) | 65% |
| Unrated corporates | 100% |
| Equity exposures (general) | 250% |

**Internal ratings-based (IRB) approaches** use the bank's own estimates. Under foundation IRB the bank estimates PD, and supervisors set LGD and EAD. Under advanced IRB the bank estimates all parameters, subject to the limits of the reforms. The Basel formula for corporate exposures is derived from the asymptotic single risk factor (Vasicek) model:

$$K = \left[LGD \times N\!\left(\frac{N^{-1}(PD) + \sqrt{R}\,N^{-1}(0.999)}{\sqrt{1-R}}\right) - PD \times LGD\right] \times \frac{1 + (M-2.5)\,b}{1 - 1.5\,b}$$



$$R = 0.12\,\frac{1-e^{-50 PD}}{1-e^{-50}} + 0.24\left(1-\frac{1-e^{-50 PD}}{1-e^{-50}}\right), \qquad b = \left(0.11852 - 0.05478\,\ln PD\right)^2$$



$$RWA = K \times 12.5 \times EAD$$

where $N$ is the standard normal cumulative distribution, $N^{-1}$ its inverse, $R$ the asset correlation and $M$ the effective maturity.

For $PD = 1\%$, $LGD = 45\%$ and $M = 2.5$, the formula gives $K \approx 7.38\%$ and a risk weight of about 92%. This excludes any national scaling factor and the Basel III reform input floors, so the actual weight can differ.

#### Market Risk

The Fundamental Review of the Trading Book (FRTB) replaces the earlier value-at-risk regime. It includes:

- a revised **trading book boundary**,
- a **sensitivities-based standardised approach** (SA) combining delta, vega, curvature, default risk and residual risk add-on,
- an **internal models approach** (IMA) based on expected shortfall with desk-level approval and profit and loss attribution tests, and
- **non-modellable risk factor** charges.

#### Credit Valuation Adjustment Risk

The CVA capital charge covers mark-to-market losses from counterparty credit deterioration on derivatives, under basic and standardised approaches. The Basel III reforms removed the internal-model CVA approach.

#### Operational Risk

The Basel III final standardised approach replaces earlier methods. It multiplies a **business indicator component (BIC)** by an **internal loss multiplier (ILM)**:

$$ORC = BIC \times ILM, \qquad ILM = \ln\!\left(e - 1 + \left(\frac{LC}{BIC}\right)^{0.8}\right)$$

where $LC$ is 15 times the average annual operational losses over ten years. The BIC uses marginal coefficients of 12% (up to EUR 1 billion), 15% (EUR 1 to 30 billion) and 18% (above EUR 30 billion) applied to the business indicator. National implementations differ on whether loss history is used (the US 2023 proposal, for example, did not use internal losses [Unverified: current 2026 proposal treatment]).

#### Output Floor

Total RWA is the greater of the internally modelled amount and a fraction of the standardised amount:

$$RWA_{total} = \max\left(RWA_{internal},\ 0.725 \times RWA_{standardised}\right)$$

The Basel standard phases in the floor, reaching 72.5%. The EU and UK have extended or modified phase-in schedules, with the transition ending in 2030. [Inference: national phase-in details differ and are subject to change.]

#### SA Worked Example (RWA Calculation)

**Example**

| Exposure class | Exposure (CU million) | Risk weight | RWA (CU million) |
| --- | --- | --- | --- |
| Sovereign, AAA | 20,000 | 0% | 0 |
| Residential mortgage, LTV 80% to 90% | 30,000 | 40% | 12,000 |
| Regulatory retail | 10,000 | 75% | 7,500 |
| Corporates, unrated | 25,000 | 100% | 25,000 |
| Corporates, investment grade | 5,000 | 65% | 3,250 |
| **Credit risk RWA** | **90,000** |  | **47,750** |

**Output**

- RWA density for the credit book is 47,750 / 90,000 = 53.1%.
- Adding assumed market risk RWA of 4,000, operational risk RWA of 7,250 and CVA RWA of 1,000 gives total RWA of 60,000.

### Accounting-to-Regulatory Capital Bridge

```mermaid
flowchart TD
    A["Total accounting equity"] --> B["Less: AT1 instruments and other non-CET1 equity"]
    B --> C["Common equity before adjustments"]
    C --> D["Deduct: goodwill and intangibles net of DTL"]
    D --> E["Deduct: DTAs from tax losses"]
    E --> F["Prudential filters: cash flow hedge reserve, own credit, DVA"]
    F --> G["Deduct: IRB expected loss shortfall, pension assets, own shares"]
    G --> H["Threshold deductions: DTAs, MSRs, significant financial investments"]
    H --> I["CET1 capital"]
    I --> J["Add AT1 to reach Tier 1"]
    J --> K["Add Tier 2 to reach total capital"]
    K --> L["Divide by RWA for capital ratios, divide Tier 1 by exposure measure for leverage ratio"]
```

#### Capital Ratio Worked Example

**Example**

A standardised-approach bank reports the following (CU million).

| Item | Amount |
| --- | --- |
| Total accounting equity (including AT1 instruments of 900) | 9,000 |
| Goodwill and intangibles, net of deferred tax liability | 650 |
| Deferred tax assets from tax losses | 100 |
| Cash flow hedge reserve (gain) | 40 |
| Debit valuation adjustment | 10 |
| Subordinated debt (eligible Tier 2) | 1,000 |
| General provisions on balance sheet | 700 |
| Total RWA (from the SA example above) | 60,000 |
| Leverage exposure measure | 150,000 |

**Step 1: CET1**

$$CET1 = (9{,}000 - 900) - 650 - 100 - 40 - 10 = 7{,}300$$

**Step 2: Tier 1 and Tier 2**

$$T1 = 7{,}300 + 900 = 8{,}200$$

Eligible general provisions are capped at 1.25% of credit RWA: $0.0125 \times 47{,}750 = 596.9$. The bank holds 700, so 597 qualifies.

$$T2 = 1{,}000 + 597 = 1{,}597, \qquad \text{Total capital} = 8{,}200 + 1{,}597 = 9{,}797$$

**Step 3: Ratios**

| Ratio | Calculation | Result |
| --- | --- | --- |
| CET1 | 7,300 / 60,000 | 12.17% |
| Tier 1 | 8,200 / 60,000 | 13.67% |
| Total capital | 9,797 / 60,000 | 16.33% |
| Leverage | 8,200 / 150,000 | 5.47% |

**Step 4: Headroom against the illustrative CET1 requirement**

CET1 requirement: 4.5% minimum + 2.5% CCB + 1.0% CCyB + 1.0% systemic buffer = 9.0%.

$$\text{Headroom} = 7{,}300 - 0.09 \times 60{,}000 = 1{,}900$$

**Output**

- The bank is 3.17 percentage points (CU 1,900 million) above its illustrative CET1 requirement, before any Pillar 2 add-ons.
- Because of the capital cap on general provisions, CU 103 million of provisions do not count as Tier 2.

**Step 5: Output floor variant (hypothetical)**

Suppose a bank using internal models produces credit RWA of 30,000 instead of the 47,750 standardised amount. Its internal total RWA is $30{,}000 + 4{,}000 + 7{,}250 + 1{,}000 = 42{,}250$, and its standardised total is 60,000.

$$\text{Floor} = 0.725 \times 60{,}000 = 43{,}500 > 42{,}250$$

The floor binds, so RWA is 43,500 and the same CU 7,300 million of CET1 gives a ratio of 16.78% instead of 17.28%, an add-on of CU 1,250 million of RWA.

### Interest Rate Risk and Liquidity

#### Interest Rate Risk in the Banking Book (IRRBB)

Banks measure two outcomes under six prescribed interest rate shock scenarios:

- **Change in economic value of equity ($\Delta EVE$)**: the change in the present value of banking book assets, liabilities and off-balance-sheet items.
- **Change in net interest income ($\Delta NII$)**: the earnings effect over a 12-month horizon.

Supervisors apply an outlier test when $\Delta EVE$ exceeds 15% of Tier 1 capital. IRRBB is a Pillar 2 matter, so any capital add-on is set by the supervisor. AFS and FVOCI securities with unrealised losses reduce CET1 where AOCI is included, whereas HTM or amortised-cost securities with equal economic losses do not reduce regulatory capital. The gap between the two is a recurring source of analytical risk.

#### Liquidity Reporting

LCR and NSFR numerators and denominators rely on accounting classifications (for example, encumbrance, deposit type and maturity). Misclassification of deposits as stable retail deposits, or of assets as HQLA, can overstate ratios.

### Stress Testing and Supervisory Review

- **ICAAP and SREP** (EU/UK): the bank assesses its own capital needs. The supervisor sets a Pillar 2 requirement (P2R) and a Pillar 2 guidance (P2G) above the Pillar 1 minimum.
- **US stress testing**: the Dodd-Frank Act stress tests and the Comprehensive Capital Analysis and Review (CCAR) translate macroeconomic scenarios into projected losses and capital depletion. The **stress capital buffer (SCB)** is set as:

$$SCB = \max\left(2.5\%,\ \text{peak-to-trough CET1 decline under severely adverse scenario} + \frac{\text{planned dividends over four quarters}}{RWA}\right)$$

- **Recovery and resolution planning**: living wills, recovery indicators and bail-in structures link accounting data to resolution readiness.

### Interaction Between Accounting and Capital

| Accounting event | Capital consequence |
| --- | --- |
| Higher ECL provisions | Reduce retained earnings, so reduce CET1. Increase eligible general provisions in T2, up to caps. |
| CECL or stage 2 build-up in a downturn | Procyclical pressure on CET1 as capital falls when RWA often rises |
| Unrealised AFS or FVOCI losses | Reduce CET1 where AOCI is recognised, with no effect for HTM assets |
| Credit-impaired loans (stage 3, defaulted) | Higher risk weights (150% under SA for unsecured defaulted exposures net of specific provisions in many frameworks) |
| Securitisation with significant risk transfer (SRT) | RWA relief if derecognition and regulatory SRT tests are met. Accounting derecognition alone is insufficient. |
| Goodwill from acquisitions | Immediate CET1 deduction |
| Fair value hedge accounting and cash flow hedge reserve | Reserve is reversed from CET1 |
| Offsetting of derivatives and repos | Gross-up or netting changes the leverage exposure measure |
| Dividends declared or share buybacks | Reduce CET1 when declared or committed |

### Implementation Status of Basel III Reforms (2026)

Implementation of the final Basel III reforms has been uneven and subject to repeated delay. The following reflects sources retrieved in November 2026 and may be superseded.

- **United States**: On 19 March 2026, the federal banking agencies released three proposals to update the capital framework for banks of all sizes. The 2026 proposals formally rescind the 2023 Basel III Endgame framework. The Federal Reserve estimated that the revised endgame proposal on its own would raise CET1 requirements for the largest (Category I and II) firms by about 1.4%, mainly from trading activities. One secondary source reports that the comment period closed on 18 June 2026 and no effective date had been set for a final rule. [Unverified: confirm the current rulemaking stage on the agencies' websites.] [US regulators unveil Basel Endgame details +3](https://suade.org/us-regulators-basel-endgame-update/)
- **United Kingdom**: The PRA published its final Basel 3.1 rules in Policy Statement 1/26 on 20 January 2026, with most rules effective 1 January 2027. The internal model approach under FRTB is delayed by one year to 1 January 2028. The output floor transition is still expected to end on 1 January 2030. [implementation of basel 3 1 pra publishes final rules +3](https://www.regulationtomorrow.com/eu/implementation-of-basel-3-1-pra-publishes-final-rules/)
- **European Union**: CRR III applied generally from 1 January 2025, while the FRTB market risk provisions were deferred. Sources differ on the current FRTB start date. One reports a postponement to 1 January 2027, and another reports a three-year delay pushing full FRTB implementation to the end of 2029. [Unverified: confirm the latest Commission delegated act.] [prudential regulation in 2026 8817324 +2](https://www.jdsupra.com/legalnews/prudential-regulation-in-2026-8817324/)

**Key Points**

- Cross-jurisdiction divergence in timing and calibration makes peer comparison of reported capital ratios unreliable without adjusting for rule differences.
- Banks with trading operations in several jurisdictions can face different market risk RWA rules in the same year.

### Disclosure and Reporting Requirements

| Disclosure | Source | Content |
| --- | --- | --- |
| Financial statement notes | IFRS 7, IFRS 13, ASC 326, ASC 825, ASC 820 | Allowance roll-forwards, credit quality indicators, vintage tables (US), stage migration (IFRS), fair value hierarchy, maturity and liquidity analysis |
| Pillar 3 | Basel Committee disclosure standards | Key metrics, RWA by risk type and its drivers, capital composition and reconciliation to financial statements, leverage, liquidity, credit quality, market risk, remuneration |
| Regulatory returns | National (for example, COREP/FINREP, FR Y-9C, Call Reports) | Detailed supervisory data |
| Stress test disclosures | Supervisors and banks | Scenario results and capital depletion |

A Pillar 3 **reconciliation of accounting equity to regulatory capital** and of accounting balance sheet to regulatory scope of consolidation is a core cross-check for analysts and forensic reviewers.

### Forensic Accounting Perspective

Banks combine large estimates (credit losses, fair values) with strong incentives to protect capital ratios and dividends, so manipulation risk concentrates in provisioning, valuation and risk-weight optimisation.

| Indicator | Possible implication | Forensic procedure |
| --- | --- | --- |
| Falling cost of risk while NPL inflows or past-due loans rise | Under-provisioning or delayed stage migration | Re-perform stage allocation on a loan sample and compare staging with days-past-due and watchlist data |
| Unusually low stage 2 share, or a sharp drop at period end | Narrow SICR criteria or "curing" before reporting dates | Test SICR thresholds, backstop use, and migration matrices versus peers |
| Optimistic scenario weights or macroeconomic forecasts that differ from published consensus | Earnings or capital management through scenario weights | Recompute ECL under alternative weights and compare with central bank or consensus forecasts |
| Large or growing management overlays, or overlays released without model change | Provision smoothing | Obtain overlay governance documents and test the release rationale |
| Heavy loan modifications, extensions or interest-only conversions of weak borrowers | Evergreening or masking of defaults | Analyse modification volumes, subsequent default rates and forbearance disclosures |
| Interest recognised on loans past due or in nonaccrual status | Overstated NII | Test accrual cut-off and EIR on stage 3 or nonaccrual populations |
| Loan fee deferral inconsistent with prepayment behaviour | Revenue timing manipulation | Re-perform EIR amortisation on a sample |
| Increase in Level 3 fair values without observable support | Valuation bias | Independent valuation of a sample and back-testing against subsequent sales |
| Large unrealised losses on HTM or amortised-cost securities relative to CET1 | Hidden economic losses excluded from capital | Compute fair value-adjusted capital, and test liquidity and sale intent |
| RWA density falling without change in asset mix | Model changes or risk weight optimisation | Review IRB model changes, parameter back-testing and RWA bridge disclosures |
| SRT or synthetic securitisations with weak risk transfer | Capital relief with retained risk | Examine retained tranches, guarantees and the economic substance of transfers |
| Quarter-end spikes and drops in repos, securities lending or derivative netting | Window dressing of leverage or liquidity ratios | Compare quarter-end with average daily balances and netting documentation |
| Reciprocal investments in regulatory capital instruments among related institutions | Circular capital | Trace funding sources of capital instruments and holdings |
| Capital ratio headroom suspiciously close to buffer thresholds | Manipulation to avoid distribution restrictions | Re-perform capital calculations and test deduction completeness |
| Goodwill or intangibles reclassified or netted against deferred tax liabilities | Reduced CET1 deductions | Re-perform deduction calculations and review intangible classification |

**Illustrative public record episodes** (accepted public facts, simplified): Lehman Brothers' use of "Repo 105" transactions to reduce reported leverage at quarter-ends, and Silicon Valley Bank's concentration of long-dated securities held in HTM or AFS portfolios with large unrealised losses outside regulatory capital. Both show that regulatory ratios can look strong while economic solvency or liquidity is weaker.

**Key Points**

- Forensic work on banks should compare accounting allowances and fair values with regulatory data and Pillar 3 reconciliations, since each can reveal inconsistencies in the other.
- Recompute roll-forwards, stage and vintage migrations and capital bridges independently. Test the documentation dates for model approvals, overlays and policy changes.
- Peer benchmarking must adjust for differing rule sets (IFRS versus US GAAP, standardised versus internal models, national implementation).

### Common Pitfalls

- Treating accounting equity as regulatory capital without applying deductions and filters.
- Applying 12-month ECL to Stage 2 assets, or lifetime ECL to Stage 1.
- Accruing interest on the gross carrying amount of credit-impaired assets under IFRS 9.
- Assuming CECL has a staging system or a 12-month measurement.
- Counting all general provisions in Tier 2 without applying the 1.25% of RWA cap (standardised approach) or the 0.6% cap (IRB excess).
- Ignoring that AOCI recognition in CET1 differs between banks and jurisdictions.
- Comparing CET1 ratios across banks that use internal models and ones that use the standardised approach, without considering the output floor and parameter floors.
- Treating accounting derecognition in a securitisation as sufficient for regulatory capital relief.
- Assuming that a bank above the minimum requirement is above the buffers. Buffers are CET1-based and stack on the minimums.
- Using period-end balances for leverage and liquidity analysis when daily averages differ materially.

**Conclusion**

Bank financial reporting measures performance under accrual and expected-loss accounting, while regulatory capital measures resilience against unexpected losses under prescribed calculations. The two frameworks are connected by the allowance for credit losses, fair value and OCI items, deductions for intangibles and deferred tax assets, and securitisation and derecognition rules. Reliable analysis requires understanding both tracks and the bridge between them, including the main judgement areas: SICR, scenarios and overlays in credit loss estimation, Level 3 valuation, model-driven RWA and the timing of national rule changes. Forensic review of a bank should therefore combine independent recomputation of allowances and capital ratios, scrutiny of staging and modification patterns, and cross-checking of financial statements against Pillar 3 and supervisory disclosures.

**Related Topics**

- IFRS 9 impairment modelling: PD, LGD and EAD estimation, SICR calibration and macroeconomic scenario design
- CECL implementation: loss-rate, vintage and DCF methodologies, and Q-factor adjustments
- Fair value measurement and valuation of Level 3 bank assets
- Hedge accounting for banks: macro hedging and the portfolio layer method
- Securitisation accounting and significant risk transfer
- FRTB: sensitivities-based method, expected shortfall and P&L attribution
- Operational risk capital and loss data
- Liquidity risk: LCR, NSFR and intraday liquidity
- Interest rate risk in the banking book and deposit behaviour modelling
- Stress testing, ICAAP, SREP and the stress capital buffer
- Resolution, TLAC and MREL
- Bank forensic analytics: loan file testing, evergreening detection, and Pillar 3 reconciliation
- Insurance and conglomerate capital: Solvency II, IFRS 17 interactions and financial conglomerate supervision

**Next Steps**

- Build an ECL model with scenario weights, staging and discounting, and compare the result with a CECL lifetime loss-rate calculation on the same portfolio.
- Construct a bridge from the balance sheet of a published bank to its CET1 ratio using its Pillar 3 reconciliation tables.
- Rebuild a standardised RWA calculation for a sample loan book and test sensitivity to risk weights and the output floor.
- Verify the latest status of the US 2026 capital proposals, the EU FRTB application date and the UK Basel 3.1 rules before applying jurisdiction-specific thresholds.