## Rate Regulated Activities and Regulatory Assets and Liabilities


### Scope and Purpose

This reference covers accounting for entities whose prices are set or approved by a regulator: electricity, gas, water and wastewater utilities, pipelines, transmission operators, toll roads, public transport, and (historically) telecommunications. It covers the US GAAP model (ASC 980, Regulated Operations), the IFRS framework (the legacy interim standard IFRS 14 and the new IFRS 20), the mechanics of rate-making, worked journal entries, and the forensic accounting view: how regulatory accounting is misused to manage earnings, inflate the rate base, or misreport to regulators, and how those schemes are detected.

**Key Points**

- Rate regulation breaks the usual link between costs incurred and revenue earned. The regulator may allow a cost to be recovered in a later period, or may require customers to be refunded amounts collected early. Regulatory assets and liabilities are the accounting representation of that timing difference.
- US GAAP (ASC 980) is a cost-deferral model. IFRS 20 is a compensation-timing model that recognizes regulatory income and expense. Both produce balance sheet items that exist only because of the regulator's rate actions.
- Regulatory balances are judgment-heavy and often large relative to equity, so they are a prime location for earnings management, aged or unrecoverable balances, and misclassified capital costs.
- Paragraph-level citations, effective dates, and local endorsement differ by jurisdiction and standard version. Outcomes depend on the specific regulatory order, tariff, or legislation. Verify against current authoritative text and the actual regulatory documents before relying on any conclusion.

### Rate-Making Fundamentals

#### Core Concepts

| Term | Meaning |
| --- | --- |
| Regulator | A statutory or governmental body (public utility commission, energy regulator, ministry) with authority to set or approve rates |
| Revenue requirement | The total amount a regulated entity is permitted to recover from customers in a period |
| Rate base | The investment on which the entity is allowed to earn a return (net plant in service, working capital, sometimes construction work in progress, less accumulated deferred income taxes and other deductions) |
| Allowed return | A rate applied to the rate base, usually a weighted average of the allowed cost of debt and allowed return on equity |
| Regulatory depreciation | The systematic recovery of rate base through rates, which may follow a schedule that differs from accounting depreciation |
| Test year | The historical or forecast period used to set rates |
| Regulatory lag | The delay between a cost change and its reflection in rates |
| Rider, tracker, or adjustment clause | A mechanism that passes specified costs (fuel, purchased power, storm costs, energy efficiency) through to customers with a true-up |
| Prudence review | A regulator's assessment of whether a cost was reasonably incurred, which can lead to disallowance |
| Used and useful | A standard under which plant is included in the rate base only when it is in service for customers |

#### Common Regulatory Models

| Model | How rates are set | Timing-difference exposure |
| --- | --- | --- |
| Cost-of-service (rate-of-return) | Revenue requirement from costs plus return on rate base | High: true-ups, deferrals, and lag |
| Price cap or revenue cap (incentive regulation) | Cap indexed to inflation less an efficiency factor over a multi-year period | Moderate to high: revenue cap true-ups, volume adjustments |
| Performance-based regulation | Rewards or penalties tied to metrics (reliability, service quality) | Incentive amounts recoverable or refundable in later periods |
| Formula rates | Annual formula updated with actual costs and a true-up | Over- or under-recovery true-up balances |
| Pass-through mechanisms | Specified costs recovered dollar for dollar | Deferral until billed |

A price ceiling by itself, without a mechanism that shifts recovery between periods, does not create timing differences. Whether a regime produces regulatory balances is therefore a question of the regulatory agreement's terms, not of the fact that prices are controlled.

#### Revenue Requirement Formula

$$RR=O+D+T+RB\times r$$



$$r=w_d\,k_d+w_e\,k_e$$



$$RB=\text{Net plant in service}+CWIP+WC-ADIT-\text{other deductions}$$

where $O$ is operating and maintenance expense, $D$ is depreciation, $T$ is the income tax allowance, $RB$ is the rate base, $r$ is the weighted average cost of capital, $w_d$ and $w_e$ are the debt and equity weights, $k_d$ and $k_e$ are the allowed debt and equity rates, $CWIP$ is construction work in progress (where allowed), $WC$ is working capital, and $ADIT$ is accumulated deferred income taxes.

The income tax allowance on the equity return is grossed up because the allowed equity return is an after-tax amount:

$$T=\frac{t}{1-t}\times\left(RB\times w_e\times k_e\right)$$

where $t$ is the income tax rate.

**Example**

A utility has a rate base of $500,000,000, a capital structure of 50\% debt at 5\% and 50\% equity at 10\%, O&M of $120,000,000, depreciation of $40,000,000, and a 21% tax rate.

| Component | Calculation | Amount |
| --- | --- | --- |
| O&M | Given | $120,000,000 |
| Depreciation | Given | $40,000,000 |
| Return on debt | $500,000,000 × 50\% × 5\% | $12,500,000 |
| Return on equity | $500,000,000 × 50\% × 10\% | $25,000,000 |
| Income tax allowance | $25,000,000 × 0.21 ÷ 0.79 | $6,645,570 |
| **Revenue requirement** |  | **$204,145,570** |

```python
rate_base = 500_000_000
w_d, k_d, w_e, k_e, tax = 0.50, 0.05, 0.50, 0.10, 0.21
om, dep = 120_000_000, 40_000_000
equity_return = rate_base * w_e * k_e
debt_return = rate_base * w_d * k_d
tax_allowance = equity_return * tax / (1 - tax)
rr = om + dep + debt_return + equity_return + tax_allowance
print(round(equity_return), round(debt_return), round(tax_allowance), round(rr))
```

**Output**

```plaintext
25000000 12500000 6645570 204145570
```

(Floating-point rounding may vary slightly by environment.)

Because every dollar added to rate base earns an allowed return that customers pay, the classification of costs between expense and capital, and the size of the rate base, directly affect customer charges. This is the root of several forensic risks discussed below.

#### How Regulatory Balances Arise

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 210" width="900" height="210" role="img" aria-label="Rate-making cycle and regulatory balance formation (svg_diagram)">
<title>Rate-Making Cycle and Regulatory Balance Formation (svg_diagram)</title>
\<style\>
text{fill:currentColor;stroke:none;font-family:sans-serif;font-size:12px}
.t{font-weight:bold;font-size:15px}
rect{fill:none;stroke:currentColor;stroke-width:1.5}
line{stroke:currentColor;stroke-width:1.5}
\</style\>
<text class="t" x="450" y="24" text-anchor="middle">Rate-Making Cycle and Regulatory Balance Formation (svg_diagram)</text>
<rect x="10" y="50" width="125" height="90" />
<text x="72" y="85" text-anchor="middle">Forecast test</text>
<text x="72" y="102" text-anchor="middle">period costs</text>
<text x="72" y="119" text-anchor="middle">and capital plan</text>
<line x1="135" y1="95" x2="160" y2="95" marker-end="url(#rh)" />
<rect x="160" y="50" width="125" height="90" />
<text x="222" y="85" text-anchor="middle">Rate case filing:</text>
<text x="222" y="102" text-anchor="middle">revenue</text>
<text x="222" y="119" text-anchor="middle">requirement</text>
<line x1="285" y1="95" x2="310" y2="95" marker-end="url(#rh)" />
<rect x="310" y="50" width="125" height="90" />
<text x="372" y="85" text-anchor="middle">Regulator order:</text>
<text x="372" y="102" text-anchor="middle">allowed rates and</text>
<text x="372" y="119" text-anchor="middle">recovery terms</text>
<line x1="435" y1="95" x2="460" y2="95" marker-end="url(#rh)" />
<rect x="460" y="50" width="125" height="90" />
<text x="522" y="85" text-anchor="middle">Billing at</text>
<text x="522" y="102" text-anchor="middle">regulated rates</text>
<text x="522" y="119" text-anchor="middle">(customer revenue)</text>
<line x1="585" y1="95" x2="610" y2="95" marker-end="url(#rh)" />
<rect x="610" y="50" width="125" height="90" />
<text x="672" y="85" text-anchor="middle">Actual versus</text>
<text x="672" y="102" text-anchor="middle">allowed: under or</text>
<text x="672" y="119" text-anchor="middle">over-recovery</text>
<line x1="735" y1="95" x2="760" y2="95" marker-end="url(#rh)" />
<rect x="760" y="50" width="125" height="90" />
<text x="822" y="85" text-anchor="middle">Regulatory asset</text>
<text x="822" y="102" text-anchor="middle">or liability and</text>
<text x="822" y="119" text-anchor="middle">future rate change</text>
<text x="450" y="180" text-anchor="middle">Differences in timing between allowed compensation and billed revenue create regulatory balances.</text>
</svg>

### Framework Landscape

| Topic | US GAAP | IFRS |
| --- | --- | --- |
| Core framework | ASC 980 Regulated Operations (subtopics 980-10, -20, -340, -360, -405, -605, -715, -740, -810 and others) | IFRS 20 Regulatory Assets and Regulatory Liabilities (issued 27 May 2026); IFRS 14 Regulatory Deferral Accounts (interim, first-time adopters only) |
| Customer revenue | ASC 606 (alternative revenue programs in ASC 980-605 are outside ASC 606) | IFRS 15 |
| Service concessions | ASC 853 | IFRIC 12 |
| Income taxes | ASC 740 with ASC 980-740 | IAS 12 |
| Pensions | ASC 715 with ASC 980-715 | IAS 19 |
| Asset retirement | ASC 410-20 with ASC 980-410 | IAS 37, IFRIC 1 |
| Interest during construction | ASC 980-835 (allowance for funds used during construction, AFUDC) | IAS 23 (borrowing costs), regulatory return provisions of IFRS 20 |
| Impairment | ASC 360 with ASC 980-360 | IAS 36 |
| Industry reporting formats | FERC Uniform System of Accounts and Form 1 for jurisdictional US electric and gas entities, state commission formats | Jurisdiction-specific regulator formats |

Regulated entities in the US typically maintain regulatory books (for example under the FERC Uniform System of Accounts) in parallel with GAAP financial statements. Regulatory assets and liabilities appear in the regulatory chart of accounts, for example Account 182.3 (Other Regulatory Assets) and Account 254 (Other Regulatory Liabilities) [verify account numbers against the current USofA].

### US GAAP: ASC 980 Regulated Operations

#### Scope Criteria (ASC 980-10-15)

An entity applies ASC 980 to all or a separable part of its operations if all three criteria are met:

1. Rates for regulated services are established or approved by an independent, third-party regulator or by a governing board empowered by statute or contract to set rates that bind customers.
2. The regulated rates are designed to recover the specific entity's costs of providing the regulated services or products.
3. In view of the demand for services and the level of competition, it is reasonable to assume that rates set at levels that recover costs can be charged to and collected from customers, and this assumption is supported by the entity's current ability to do so and by an expectation that the ability will continue.

Criteria are assessed continually, not just at adoption. Competition, deregulation, a shift to market-based pricing, or rate freezes may cause the entity to discontinue ASC 980 (see discontinuation below).

```mermaid
flowchart TD
    A["Entity activities"] --> B{"Rates set or approved by a regulator?"}
    B -->|"No"| X["ASC 980 not applicable"]
    B -->|"Yes"| C{"Rates designed to recover the entity's specific costs?"}
    C -->|"No"| X
    C -->|"Yes"| D{"Rates collectible at cost-recovering levels given demand and competition?"}
    D -->|"No"| X
    D -->|"Yes"| E["Apply ASC 980 to regulated operations"]
    E --> F{"Cost incurred: probable future recovery through rates?"}
    F -->|"Yes"| G["Recognize regulatory asset"]
    F -->|"No"| H["Expense as incurred"]
    E --> I{"Obligation to customers: refund, rate reduction, or amounts collected in advance?"}
    I -->|"Yes"| J["Recognize regulatory liability"]
    I -->|"No"| K["No regulatory liability"]
```

#### Regulatory Assets (ASC 980-340)

A cost that would otherwise be expensed is capitalized as a regulatory asset when both conditions hold:

- It is probable that future revenue at least equal to the capitalized cost will result from inclusion of that cost in allowable costs for rate-making purposes.
- Based on available evidence, the future revenue will be provided to permit recovery of the previously incurred cost, not to provide for expected levels of similar future costs.

The second condition prevents an entity from deferring ordinary recurring costs by claiming that future rates will compensate for them. A regulatory asset must represent recovery of a specific past cost.

Evidence of probable recovery includes a regulator's explicit order, precedent for similar costs, statutory authorization, and a regulatory track record. Management's expectation alone is insufficient. A regulatory asset is also written down when recovery ceases to be probable.

#### Regulatory Liabilities (ASC 980-405)

A regulatory liability arises when the entity has an obligation to customers because of the regulator's rate actions. Typical sources:

- A regulator provides current recovery in rates of costs expected to be incurred in the future, with the understanding that rates will be reduced if the costs are not incurred.
- The entity receives revenue greater than the amount necessary to recover costs, and the excess must be returned through future rates (refunds, credits, rate reductions).
- A regulator requires amounts collected in rates for removal costs or similar items to be tracked separately from the entity's actual obligation.

#### Alternative Revenue Programs (ASC 980-605)

Alternative revenue programs (ARPs) are regulator-authorized mechanisms that adjust billings for demand or other variances (weather normalization, revenue decoupling, earnings-sharing, and performance incentives). ARP revenue is recognized when the program is established by regulatory order, the amount is objectively determinable and probable of recovery, and the additional revenue is expected to be collected within 24 months of the end of the annual period. ARP revenue is presented separately from revenue from contracts with customers, and when the adjustment is later billed, the ARP revenue is reversed and customer revenue is recognized in the same amount [practice for presentation varies].

#### Measurement and Carrying Costs

- Regulatory assets are generally measured at the amount of the deferred cost, and US GAAP does not require discounting when recovery is expected over time. If the regulator allows a carrying charge (return) on the unrecovered balance, the return is recognized as it is allowed.
- When a regulator allows recovery of an abandoned or disallowed asset without any return, the capitalized amount is reduced to the present value of the expected future revenue (ASC 980-360-35). This is an exception to the general no-discounting practice.
- When part of a capital project is probable of disallowance and the amount can be reasonably estimated, a loss is recognized.

#### Allowance for Funds Used During Construction (AFUDC)

AFUDC capitalizes the cost of debt and equity funds used to finance construction in progress, and rates then recover the capitalized amount through depreciation and a return on the plant after it enters service.

- The debt component is a reduction of interest expense (or a credit to other income).
- The equity component is a non-cash credit to other income, and a deferred tax effect and related regulatory asset for income taxes recoverable in future rates are generally recorded for it.
- Capitalization ends when the plant is placed in service, or earlier if the regulator allows CWIP to earn a current return (in which case AFUDC may be reduced or ceased).

#### Impairment and Plant Disallowances

- Plant under construction or recently completed that is probable of disallowance triggers recognition of a loss (ASC 980-360).
- Abandonment: if recovery of the abandoned plant is probable, a regulatory asset replaces the plant. If recovery with a return is probable, the asset is carried at cost, and if recovery without a return is probable, it is carried at the present value of expected recovery. If not probable, a loss is recognized.
- Plant held and used is tested under ASC 360, with consideration that the regulator's rate actions determine the cash flows.

#### Discontinuation of ASC 980 (ASC 980-20)

When the entity no longer meets the three criteria for all or part of its operations:

1. ASC 980 is discontinued for the affected operations.
2. Regulatory assets and liabilities are eliminated unless recoverable (or refundable) through cash flows from a separable regulated portion or a continuing mechanism.
3. Plant and equipment are tested for impairment under ASC 360.
4. The net adjustment is recognized as an extraordinary-type charge in current practice [note: ASC 225-20 extraordinary classification was eliminated, so presentation follows general principles; verify].

Reapplication is permitted if the criteria are met again later.

#### Typical Regulatory Assets and Liabilities

| Item | Nature | Typical recovery or settlement | Forensic note |
| --- | --- | --- | --- |
| Deferred fuel and purchased power | Fuel costs not yet billed through a fuel adjustment clause | Next fuel factor update, often with a carrying charge | Check for deferral without order; timing of fuel factor changes |
| Storm and catastrophe costs | Restoration costs incurred beyond amounts in rates | Regulator-authorized recovery over fixed period or securitization | Verify authorization; test capital versus expense split |
| Pension and OPEB | Actuarial losses and prior service cost that would otherwise sit in other comprehensive income | Recovered as cash contributions or net periodic cost enters rates | Check consistency with rate case treatment |
| Asset retirement obligations (AROs) | Timing difference between ARO accretion/depreciation and amounts recovered | Recovered through depreciation rates | Cost of removal collected but not yet incurred is typically a liability |
| Deferred income taxes (ASC 740) | Taxes recoverable on temporary differences, including AFUDC equity | Recovered as differences reverse | Tax rate change effects produce large balances |
| Excess deferred income taxes | Deferred tax liabilities remeasured after tax rate reduction | Returned to customers, often under average rate assumption method (ARAM) for protected items | Protected versus unprotected distinction; amortization period |
| Removal costs collected in excess of actual | Amounts collected in depreciation rates for future removal beyond any ARO | Liability until costs are incurred | Large balances in long-lived asset classes |
| Energy efficiency and demand-side programs | Program costs and lost revenues | Recovered through riders | Cap tests, program eligibility |
| Rate case costs | Costs of preparing and litigating the case | Amortized over the rate effective period | Recoverability if case denied |
| Decoupling and ARP balances | Revenue shortfall or excess versus authorized revenue | Surcharge or credit within 24 months (for ARP recognition) | Criteria for recognition and aging |
| Regulatory deferrals of derivative losses | Unrealized losses on commodity hedges expected to be recovered | Recovered when settled | Hedge classification and regulator approval |
| Refunds subject to rate decisions | Revenue collected under interim or provisional rates | Refunded if final rates are lower | Under-reserving of refund liability |

#### Worked Examples (US GAAP)

**Example: Deferred Fuel Under-Recovery**

A regulator allows a utility to recover actual fuel cost through a fuel adjustment clause, with under-recoveries billed in the following year. During the year, actual fuel cost is $18,000,000 and fuel clause revenue billed is $16,500,000. The under-recovery of $1,500,000 is probable of recovery in the next period's rates.

| Event | Entry |
| --- | --- |
| Fuel cost incurred | Dr Fuel expense $18,000,000; Cr Accounts payable or cash $18,000,000 |
| Fuel clause revenue billed | Dr Accounts receivable or cash $16,500,000; Cr Revenue (customer contracts) $16,500,000 |
| Defer under-recovery | Dr Regulatory asset, deferred fuel $1,500,000; Cr Fuel expense (deferral) $1,500,000 |
| Next year, recovery billed in rates | Dr Cash $1,500,000; Cr Revenue (customer contracts) $1,500,000 |
| Next year, amortize regulatory asset | Dr Fuel expense (amortization) $1,500,000; Cr Regulatory asset $1,500,000 |

Net income in the first year reflects fuel expense of $16,500,000 matched to fuel revenue of $16,500,000. Presentation of the deferral (as a credit to expense or as revenue) varies by entity and regulatory format.

**Example: Pension Remeasurement Loss**

A utility's defined benefit plan has an actuarial loss of $12,000,000 arising at year end. The regulator allows recovery of pension costs as recognized under ASC 715, including amortization of actuarial losses, so recovery is probable.

| Account | Debit | Credit |
| --- | --- | --- |
| Regulatory asset, pension | $12,000,000 |  |
| Accrued pension liability |  | $12,000,000 |

A non-regulated entity would debit accumulated other comprehensive income. The regulatory asset is amortized into net periodic pension cost as the amounts are recovered in rates.

**Example: Excess Deferred Income Taxes After a Tax Rate Reduction**

A utility has taxable temporary differences of $200,000,000 on property. At a 35\% rate, the deferred tax liability (DTL) is $70,000,000. The statutory rate falls to 21%, so the DTL is remeasured to $42,000,000. Under rate regulation, the $28,000,000 excess does not go to income. It is owed to customers.

| Account | Debit | Credit |
| --- | --- | --- |
| Deferred income tax liability | $28,000,000 |  |
| Regulatory liability, excess deferred income taxes |  | $28,000,000 |

The liability is returned to customers over the period set by the regulator. Property-related ("protected") amounts are usually returned over the remaining life of the assets under normalization rules (commonly the average rate assumption method), while "unprotected" amounts follow the regulator's schedule. An additional tax gross-up may be recorded because the rate credit to customers is itself taxable [practice varies].

**Example: Alternative Revenue Program (Decoupling)**

A decoupling mechanism authorizes revenue of $100,000,000. Billed customer revenue is $96,000,000 because of mild weather. The regulator's order allows the $4,000,000 shortfall to be billed within 12 months.

| Event | Entry |
| --- | --- |
| Customer billings | Dr Accounts receivable $96,000,000; Cr Revenue (customer contracts) $96,000,000 |
| ARP shortfall recognized | Dr Regulatory asset, ARP $4,000,000; Cr Alternative revenue program revenue $4,000,000 |
| Next period, surcharge billed | Dr Accounts receivable $4,000,000; Cr Revenue (customer contracts) $4,000,000 |
| Next period, ARP reversal | Dr Alternative revenue program revenue $4,000,000; Cr Regulatory asset, ARP $4,000,000 |

Total revenue in the surcharge period is unchanged by the reversal because customer revenue increases by the same amount that ARP revenue decreases.

### IFRS: IFRS 14 and IFRS 20

#### Background

Before IFRS 20, IFRS Accounting Standards had no general model for regulatory assets and liabilities. IFRS 14 was an interim measure that allowed only first-time adopters to keep recognizing regulatory deferral account balances under their previous GAAP, so very few entities applying IFRS Accounting Standards recognized such balances. The IASB published an exposure draft in January 2021 and issued IFRS 20 on 27 May 2026. IFRS 20 replaces IFRS 14, so entities currently applying IFRS 14 move to IFRS 20 once it becomes effective. [bdo](https://www.bdo.global/getmedia/f0d4cbe9-d16d-4af7-a929-7fc70fdb08eb/IFRB_2026_02_IASB-publishes-IFRS-20_(final).pdf?ext=.pdf)[icaew](https://www.icaew.com/technical/corporate-reporting/ifrs/ifrs-accounting-standards-tracker/ifrs-20-regulatory-assets-and-regulatory-liabilities)

#### Effective Date and Status

IFRS 20 applies to annual reporting periods beginning on or after 1 January 2029, and entities may apply it earlier. As at the ICAEW tracker page, the standard had not been endorsed for use in the UK or the EU [verify current endorsement status in each jurisdiction, because local endorsement controls whether an entity can apply the standard]. [icaew](https://www.icaew.com/insights/viewpoints-on-the-news/2026/jun-2026/iasb-issues-new-ifrs-standard-on-regulatory-assets)[icaew](https://www.icaew.com/technical/corporate-reporting/ifrs/ifrs-accounting-standards-tracker/ifrs-20-regulatory-assets-and-regulatory-liabilities)

#### Key Terms

The standard defines a regulator as a body required by law or regulation to apply a regulatory agreement in determining a regulated rate. A regulatory agreement is an agreement creating enforceable rights and obligations that prescribe how the regulator determines the rate, and a regulated rate is the price the entity charges for goods or services supplied in a period. [bdo](https://www.bdo.global/getmedia/f0d4cbe9-d16d-4af7-a929-7fc70fdb08eb/IFRB_2026_02_IASB-publishes-IFRS-20_(final).pdf?ext=.pdf)

| Term | Meaning |
| --- | --- |
| Regulatory goods or services | Goods or services supplied to comply with the regulatory agreement |
| Total allowed compensation | The amount of compensation the agreement entitles the entity to for regulatory goods or services supplied in a reporting period, whether it is charged in that period or another |
| Difference in timing | Arises when part or all of total allowed compensation is charged through regulated rates in a different (past or future) period |
| Regulatory asset | An enforceable present right, created by a regulatory agreement, to add an amount in determining future regulated rates, because allowed compensation for goods or services already supplied has not yet been included in IFRS 15 revenue |
| Regulatory liability | An enforceable present obligation, created by a regulatory agreement, to deduct an amount in determining future regulated rates, because allowed compensation for goods or services to be supplied later has already been included in IFRS 15 revenue |
| Regulatory income and expense | Income or expense arising from changes in regulatory assets and liabilities |
| Regulatory interest rate | The rate specified or implied by the regulatory agreement, used for discounting |
| Regulatory capital base (RCB) | Assets and other items the agreement entitles the entity to recover by adding regulatory depreciation in determining the regulated rate |
| Regulatory return | The return resulting from applying the agreement's rate of return to the RCB (debt, equity, or both) |

Types of compensation under regulatory agreements include compensation for allowable expenses, deductions for chargeable income, regulatory returns, performance incentives, and compensation for inflation. [bdo](https://www.bdo.global/getmedia/f0d4cbe9-d16d-4af7-a929-7fc70fdb08eb/IFRB_2026_02_IASB-publishes-IFRS-20_(final).pdf?ext=.pdf)

#### Scope and Interaction with Other Standards

- IFRS 20 applies to all regulatory assets and liabilities except those arising when premiums on IFRS 17 insurance contracts are regulated. [bdo](https://www.bdo.global/getmedia/f0d4cbe9-d16d-4af7-a929-7fc70fdb08eb/IFRB_2026_02_IASB-publishes-IFRS-20_(final).pdf?ext=.pdf)
- An entity must apply other IFRS Accounting Standards to rights and obligations created by regulatory agreements before applying IFRS 20, so the new standard supplements the others. [grantthornton](https://www.grantthornton.com.vn/globalassets/__shared__/ifrs-20_-english.pdf)
- IFRS 15 continues to determine revenue from customers. Revenue under IFRS 15 follows the regulated rate charged, and IFRS 20 captures the effect of timing differences through regulatory balances. [bdo](https://www.bdo.global/getmedia/f0d4cbe9-d16d-4af7-a929-7fc70fdb08eb/IFRB_2026_02_IASB-publishes-IFRS-20_(final).pdf?ext=.pdf)
- A service concession within IFRIC 12 may also be in IFRS 20's scope. The entity applies IFRIC 12 and other standards first and then IFRS 20 to any remaining rights and obligations that meet the definition of a regulatory asset or liability. [bdo](https://www.bdo.global/getmedia/f0d4cbe9-d16d-4af7-a929-7fc70fdb08eb/IFRB_2026_02_IASB-publishes-IFRS-20_(final).pdf?ext=.pdf)
- A price control alone, such as a ceiling on prices that does not create timing differences, does not bring an arrangement within IFRS 20. [bdo](https://www.bdo.global/getmedia/f0d4cbe9-d16d-4af7-a929-7fc70fdb08eb/IFRB_2026_02_IASB-publishes-IFRS-20_(final).pdf?ext=.pdf)

#### Recognition

An entity recognizes all regulatory assets and liabilities existing at the reporting date and all regulatory income and expense arising in the period. Where existence is uncertain, recognition applies when it is more likely than not that the asset or liability exists. In comparison, ASC 980 uses a "probable" recovery threshold [Inference: "more likely than not" is generally a lower threshold than "probable" under US GAAP, which can lead to earlier recognition under IFRS 20, but outcomes depend on facts]. [bdo](https://www.bdo.global/getmedia/f0d4cbe9-d16d-4af7-a929-7fc70fdb08eb/IFRB_2026_02_IASB-publishes-IFRS-20_(final).pdf?ext=.pdf)

Over-recovery in a period creates a regulatory liability with a corresponding regulatory expense, and under-recovery creates a regulatory asset with corresponding regulatory income. Over the life of the agreement, total allowed compensation equals total revenue charged.

#### Measurement

Regulatory assets and liabilities are measured using a cash-flow-based method, with up-to-date estimates of future cash flows discounted at the regulatory interest rate (specified or implied by the agreement). After initial recognition, the entity updates cash flow estimates but continues using the discount rate set at initial recognition. The rate can change prospectively if the agreement changes or the benchmark rate to which the regulatory interest rate is linked changes. [grantthornton](https://www.grantthornton.com.vn/globalassets/__shared__/ifrs-20_-english.pdf)[bdo](https://www.bdo.global/getmedia/f0d4cbe9-d16d-4af7-a929-7fc70fdb08eb/IFRB_2026_02_IASB-publishes-IFRS-20_(final).pdf?ext=.pdf)

Key measurement features:

- *Uncertain cash flows:* estimated using either the most likely amount or the expected value, whichever better predicts the ultimate cash flows. [bdo](https://www.bdo.global/getmedia/f0d4cbe9-d16d-4af7-a929-7fc70fdb08eb/IFRB_2026_02_IASB-publishes-IFRS-20_(final).pdf?ext=.pdf)
- *Implied regulatory interest rate:* in specified cases, such as uneven interest rates over the life of the balance, the entity derives an implied rate that discounts cash flows (including regulatory interest) back to the sum of future cash flows excluding regulatory interest. [bdo](https://www.bdo.global/getmedia/f0d4cbe9-d16d-4af7-a929-7fc70fdb08eb/IFRB_2026_02_IASB-publishes-IFRS-20_(final).pdf?ext=.pdf)
- *Simplified measurement approach:* where the agreement provides compensation or a deduction only when cash is paid or received (or soon after), the entity measures the balance by reference to the carrying amount of the related liability, asset, or loss allowance under other IFRS Accounting Standards, adjusted for differences. This approach is required, not an accounting policy choice. A pension compensated only when benefits are paid is an example. [bdo](https://www.bdo.global/getmedia/f0d4cbe9-d16d-4af7-a929-7fc70fdb08eb/IFRB_2026_02_IASB-publishes-IFRS-20_(final).pdf?ext=.pdf)

#### Regulatory Capital Base and Regulatory Return

Regulatory assets and liabilities arising from regulatory depreciation of the RCB are recognized only if the RCB has a direct relationship with related items, which exists when the entity can track, by amount and reporting period, how regulatory depreciation compensates for amounts arising from those items. If the RCB is set by reference to peer entities rather than the entity's own assets, there is no direct relationship and no balance is recognized. [bdo](https://www.bdo.global/getmedia/f0d4cbe9-d16d-4af7-a929-7fc70fdb08eb/IFRB_2026_02_IASB-publishes-IFRS-20_(final).pdf?ext=.pdf)[bdo](https://www.bdo.global/getmedia/f0d4cbe9-d16d-4af7-a929-7fc70fdb08eb/IFRB_2026_02_IASB-publishes-IFRS-20_(final).pdf?ext=.pdf)

A regulatory return forms part of total allowed compensation for the period in which the agreement applies the rate of return to the RCB, with a specific exception for assets not yet available for use. [bdo](https://www.bdo.global/getmedia/f0d4cbe9-d16d-4af7-a929-7fc70fdb08eb/IFRB_2026_02_IASB-publishes-IFRS-20_(final).pdf?ext=.pdf)

#### Presentation

- All regulatory income and expense (including regulatory interest) is classified as revenue, and the net amount is presented as a separate line item in profit or loss. This line is separate from revenue recognized under IFRS 15. [bdo](https://www.bdo.global/getmedia/f0d4cbe9-d16d-4af7-a929-7fc70fdb08eb/IFRB_2026_02_IASB-publishes-IFRS-20_(final).pdf?ext=.pdf)[grantthornton](https://www.grantthornton.com.vn/globalassets/__shared__/ifrs-20_-english.pdf)
- When another IFRS Accounting Standard puts an item in other comprehensive income, the related regulatory income or expense is also presented in OCI and is reclassified only when the related item is reclassified. [bdo](https://www.bdo.global/getmedia/f0d4cbe9-d16d-4af7-a929-7fc70fdb08eb/IFRB_2026_02_IASB-publishes-IFRS-20_(final).pdf?ext=.pdf)
- Regulatory assets and liabilities are separate line items in the statement of financial position and are classified as current or non-current under IFRS 18, unless the entity presents assets and liabilities in order of liquidity. [bdo](https://www.bdo.global/getmedia/f0d4cbe9-d16d-4af7-a929-7fc70fdb08eb/IFRB_2026_02_IASB-publishes-IFRS-20_(final).pdf?ext=.pdf)

#### Disclosure

The disclosures are meant to show total allowed compensation for the period, the financial position, and the amount, timing, and uncertainty of future cash flows. Required items include reconciliations of opening to closing balances, time-band information on expected recovery or settlement, discount rates used, explanations of uncertainties, the nature of unrecognized regulatory balances and why they are unrecognized, and information on the relationship between the RCB and related items. Reconciliations group changes into those included in profit or loss, those in OCI, and other changes. [bdo](https://www.bdo.global/getmedia/f0d4cbe9-d16d-4af7-a929-7fc70fdb08eb/IFRB_2026_02_IASB-publishes-IFRS-20_(final).pdf?ext=.pdf)[grantthornton](https://www.grantthornton.com.vn/globalassets/__shared__/ifrs-20_-english.pdf)

#### Transition

- The date of initial application is the start of the annual period in which IFRS 20 is first applied, and the transition date is the start of the preceding annual period (for example, 1 January 2028 for a first application date of 1 January 2029). [bdo](https://www.bdo.global/getmedia/f0d4cbe9-d16d-4af7-a929-7fc70fdb08eb/IFRB_2026_02_IASB-publishes-IFRS-20_(final).pdf?ext=.pdf)
- At the transition date the entity recognizes and measures regulatory balances as if IFRS 20 had always applied, derecognizes balances it would not have recognized, records related deferred tax, and recognizes the net adjustment in opening retained earnings or another equity component. [bdo](https://www.bdo.global/getmedia/f0d4cbe9-d16d-4af7-a929-7fc70fdb08eb/IFRB_2026_02_IASB-publishes-IFRS-20_(final).pdf?ext=.pdf)
- The entity may use a full retrospective approach under IAS 8 or a modified retrospective approach. Comparative information for the immediately preceding annual period is adjusted under either approach. [bdo](https://www.bdo.global/getmedia/f0d4cbe9-d16d-4af7-a929-7fc70fdb08eb/IFRB_2026_02_IASB-publishes-IFRS-20_(final).pdf?ext=.pdf)
- Modified retrospective reliefs cover regulatory returns on assets not yet available for use, disregarding implied regulatory interest rates derived before the transition date, and the use of hindsight at the transition date. [bdo](https://www.bdo.global/getmedia/f0d4cbe9-d16d-4af7-a929-7fc70fdb08eb/IFRB_2026_02_IASB-publishes-IFRS-20_(final).pdf?ext=.pdf)

#### Worked Examples (IFRS 20)

**Example: Discounted Regulatory Asset with Regulatory Interest**

At the end of a period, a regulated entity has under-recovered $20,000 of total allowed compensation. The regulatory agreement allows recovery in two equal principal installments of $10,000 at the end of the next two years, plus regulatory interest of 5% on the outstanding balance.

| Item | Year 1 | Year 2 |
| --- | --- | --- |
| Principal | $10,000 | $10,000 |
| Regulatory interest | $1,000 (5\% × $20,000) | $500 (5\% × $10,000) |
| Cash flow | $11,000 | $10,500 |
| Present value at 5% | $10,476 | $9,524 |

The initial measurement is $20,000, the sum of the present values. Because the regulatory interest rate equals the discount rate, the unwinding of the discount in each year equals the regulatory interest income, presented within regulatory income.

```python
rate = 0.05
cash_flows = [10_000 + 20_000 * rate, 10_000 + 10_000 * rate]  # end of year 1, year 2
pv = sum(cf / (1 + rate) ** t for t, cf in enumerate(cash_flows, start=1))
print(cash_flows, round(pv, 2))
```

**Output**

```plaintext
[11000.0, 10500.0] 20000.0
```

**Example: Regulatory Depreciation Timing Difference (Simplified)**

An asset costs $9,000 and has an accounting useful life of 3 years under IAS 16, so annual depreciation is $3,000. The regulatory agreement recovers the asset through regulatory depreciation over 5 years ($1,800 per year). The entity can track how each year's regulatory depreciation compensates for this asset's depreciation, so there is a direct relationship. For illustration, assume a regulatory interest rate of 0% (in practice, discounting and regulatory return would also apply).

| Year | Accounting depreciation | Regulatory depreciation | Difference | Closing regulatory asset |
| --- | --- | --- | --- | --- |
| 1 | $3,000 | $1,800 | $1,200 | $1,200 |
| 2 | $3,000 | $1,800 | $1,200 | $2,400 |
| 3 | $3,000 | $1,800 | $1,200 | $3,600 |
| 4 | $0 | $1,800 | ($1,800) | $1,800 |
| 5 | $0 | $1,800 | ($1,800) | $0 |

In Years 1 to 3, the entity records regulatory income of $1,200 so profit reflects the $1,800 of revenue billed plus the $1,200 of compensation not yet billed, offsetting the $3,000 depreciation. In Years 4 and 5, regulatory expense of $1,800 offsets the $1,800 of revenue billed for an asset already fully depreciated.

```python
cost, ifrs_life, reg_life = 9_000, 3, 5
ifrs_dep = [cost / ifrs_life if y <= ifrs_life else 0 for y in range(1, 6)]
reg_dep = [cost / reg_life if y <= reg_life else 0 for y in range(1, 6)]
balance = 0
for y, (i, r) in enumerate(zip(ifrs_dep, reg_dep), start=1):
    movement = i - r
    balance += movement
    print(y, i, r, movement, balance)
```

**Output**

```plaintext
1 3000.0 1800.0 1200.0 1200.0
2 3000.0 1800.0 1200.0 2400.0
3 3000.0 1800.0 1200.0 3600.0
4 0 1800.0 -1800.0 1800.0
5 0 1800.0 -1800.0 0.0
```

#### Expected Effects

For entities that do not currently recognize regulatory balances, IFRS 20 may significantly affect EBITDA, operating profit, net income, earnings per share, return on investment, and the current ratio, so loan covenants and credit ratings should be evaluated. Implementation challenges include determining scope, tracking the RCB and related items, deriving implied interest rates, accounting for deferred tax on regulatory balances, and combining IFRS 20 with IFRIC 12. [bdo](https://www.bdo.global/getmedia/f0d4cbe9-d16d-4af7-a929-7fc70fdb08eb/IFRB_2026_02_IASB-publishes-IFRS-20_(final).pdf?ext=.pdf)

### Comparison of US GAAP and IFRS 20

| Dimension | US GAAP (ASC 980) | IFRS 20 |
| --- | --- | --- |
| Model | Cost deferral: costs that would be expensed are capitalized if recovery is probable | Compensation timing: regulatory balances represent differences between total allowed compensation and IFRS 15 revenue |
| Recognition threshold | Probable | More likely than not that the balance exists (where uncertain) |
| Initial measurement | Generally the deferred cost, not discounted, with exceptions for disallowed or abandoned plant | Discounted cash flows at the regulatory interest rate (simplified approach for cash-settled items) |
| Subsequent measurement | Recoverability reassessed; write-off if recovery not probable | Cash flow estimates updated; discount rate generally fixed at initial recognition |
| Income statement | Deferrals credited to expense or revenue; ARP revenue shown separately | Net regulatory income or expense presented as revenue in a separate line |
| Balance sheet | Regulatory assets and liabilities shown separately or disclosed; practice varies | Separate line items; current and non-current classification |
| Equity-return items | AFUDC equity and related deferred tax regulatory asset | Regulatory return forms part of total allowed compensation (with specified exceptions for assets not yet available for use) |
| Discontinuation | ASC 980-20 write-off on loss of criteria | Balances derecognized when the regulatory agreement no longer creates the enforceable right or obligation [Inference] |

Differences in scope, timing, and measurement mean that identical regulatory facts can produce different reported earnings and equity under the two frameworks.

### Income Taxes, Securitization, and Other Interactions

- *Deferred taxes on regulatory balances.* Under US GAAP, ASC 740 and ASC 980-740 require deferred taxes on temporary differences, and a regulatory asset or liability is recorded for the income taxes recoverable or refundable through rates (including for AFUDC equity and tax rate changes). Under IAS 12, deferred tax on regulatory assets and liabilities is evaluated like other temporary differences, and transition adjustments include deferred tax effects.
- *Securitization.* Some regulators authorize recovery bonds (for example, storm or stranded cost bonds) secured by non-bypassable customer charges. A regulatory asset may be transferred to a special-purpose entity that issues bonds. Whether the arrangement is a financing or a sale, and whether the entity consolidates the special-purpose entity, depends on ASC 810 and ASC 860 or on IFRS 10 and IFRS 9 [analysis required].
- *Derivatives.* Gains and losses on derivatives used to hedge regulated commodity costs may be deferred as regulatory balances when the regulator permits pass-through of settled amounts.
- *Nuclear decommissioning and ARO funding.* Differences between amounts collected in rates and ARO accounting are generally regulatory liabilities or assets.
- *Affiliate transactions.* Services among regulated and non-regulated affiliates are subject to regulatory pricing rules (often cost-based). Costs allocated to the regulated entity affect the revenue requirement.
- *Multi-jurisdictional entities.* Different regulators can reach different conclusions on the same cost, so balances may need to be tracked by jurisdiction.

### Presentation and Disclosure (US GAAP)

- *Balance sheet.* Regulatory assets and liabilities are commonly presented as separate line items, with current and non-current portions. Some regulated entities use an unclassified or regulator-prescribed format.
- *Income statement.* Regulatory amortization and deferrals typically appear within operating expenses or revenue. ARP revenue is shown separately from revenue from contracts with customers.
- *Disclosures (ASC 980-10-50 and related).* Nature of regulatory assets and liabilities, remaining recovery or refund periods, whether the balance earns a return, amounts not earning a return, significant regulatory proceedings and uncertainty, and the basis for applying ASC 980 to the entity.
- *Cash flow.* Changes in regulatory balances are generally operating cash flows, with AFUDC equity reconciled as a non-cash item.

### Forensic Accounting Perspective

Rate-regulated entities report regulatory balances that depend on a regulator's decisions, which management can influence through disclosures, lobbying, and timing. Motivations include earnings targets, covenant pressure, executive compensation tied to earned return on equity or capital investment, and the desire to avoid disallowances. The same entity can also overcharge customers by manipulating the rate base or cost allocations, which is a regulatory violation and may also be a financial reporting fraud.

#### Fraud and Misstatement Taxonomy

| Scheme | Mechanism | Principal red flags | Key procedures |
| --- | --- | --- | --- |
| Regulatory asset without probable recovery | Deferring costs as regulatory assets without an order, precedent, or statutory basis | Balances not tied to a regulatory order; asset created at period end to meet earnings targets | Match each balance to the order, tariff, or statute; obtain legal and regulatory counsel confirmation |
| Aged or stale regulatory assets | Leaving unrecoverable balances on the books beyond their authorized recovery period | Recovery period expired; no amortization; balance growing | Aging analysis; compare to recovery schedules in orders |
| Regulatory asset as earnings cushion | Creating or releasing regulatory balances to smooth earnings across periods | Reserve builds in strong years and releases in weak years; changes without regulatory trigger | Rollforward of each balance; compare to regulator-authorized movements |
| Capitalizing O&M | Classifying maintenance or operating costs as capital to defer expense and enlarge rate base | Capital-to-O&M ratio rising without capital plan changes; work orders for routine maintenance | Work order testing; engineering review; compare unit costs to benchmarks |
| Construction cost inflation or gold-plating | Overstating CWIP or plant costs to earn a larger return | Cost overruns not explained; contractor affiliates; completed plant not in service | Project cost audit; independent engineer; test affiliate contractor pricing |
| Improper AFUDC | Applying excessive rates, capitalizing on projects not under active construction, or continuing after in-service date | AFUDC as a large share of earnings; CWIP aged with no activity | Recompute AFUDC; verify construction activity and in-service dates |
| Cross-subsidization | Allocating non-regulated costs to the regulated entity, or regulated assets to affiliates at below-cost prices | Affiliate charges rising faster than activity; allocation factors changing | Test allocation methodology; compare to cost accounting manual and orders |
| Misreporting to the regulator | Submitting false cost, volume, or performance data to support rates or incentives | Differences between regulatory filings and GAAP records; metrics improving without operational evidence | Reconcile filings to ledgers; test source data (meter, outage, call center) |
| Gaming performance incentives | Manipulating reliability or service metrics (for example, outage durations) to earn incentive payments | Metric improvements concentrated near measurement dates | Re-perform metrics from system logs; compare to customer complaints |
| Under-reserving refunds | Failing to accrue a liability for rates collected subject to refund or for probable disallowances | Pending regulatory proceedings with no reserve; optimistic management assessments | Review legal letters, regulator filings, and settlement discussions |
| Fuel and purchased power manipulation | Overstating fuel cost recovered, shifting costs to the clause, or misclassifying non-fuel costs | Fuel clause balances growing versus market prices; affiliate fuel supply | Invoice and contract testing; compare to market indices |
| Excess deferred tax mishandling | Not returning protected excess deferred taxes under normalization rules, or misallocating | Tax rate change without regulatory liability; amortization faster or slower than required | Recompute ARAM; review orders and tax normalization compliance |
| Improper IFRS 20 balance recognition [Inference: relevant once the standard is applied] | Recognizing regulatory balances without a regulatory agreement that creates enforceable rights, or without a direct RCB relationship | Balances supported only by management expectations; peer-based RCB used | Review of regulatory agreement; test tracking of RCB to related items |
| Bribery and improper influence | Payments to officials, or concealed political spending, to influence rate decisions or legislation | Unusual consulting or lobbying fees; payments recorded as other expense or capitalized; weak documentation | Payment tracing; vendor and agent due diligence; compliance review |
| Disclosure omissions | Failing to disclose regulatory proceedings, probable disallowances, or ASC 980 criteria risk | Press or regulator statements inconsistent with disclosures | Compare filings, orders, and public statements |

#### Red Flags by Category

- *Regulatory balances:* growth in regulatory assets faster than the underlying cost base; balances without a corresponding order; absence of amortization; regulatory assets for ordinary recurring operating costs; balances that move only at period end.
- *Capital:* CWIP growing faster than plant in service; AFUDC as a large share of net income; projects staying in CWIP after completion; capital-to-O&M ratio shifting after a rate case; contractors related to management.
- *Revenue and billing:* ARP revenue recognized without a qualifying order; regulatory revenue recognized for periods beyond the 24-month window under US GAAP; billing system overrides.
- *Cost allocation:* affiliate service charges increasing without service growth; allocation factors changing after rate case filings; costs of lobbying or political activity embedded in rate-recoverable accounts.
- *Governance and behavior:* executive bonuses tied to earned ROE, capital deployment, or rate base growth; close relationships with regulators or officials; reluctance to share regulatory correspondence; frequent changes in regulatory accounting policy; weak internal control over regulatory filings.

#### Analytical Procedures

| Metric | Formula | Interpretation |
| --- | --- | --- |
| Earned return on equity | Net income ÷ Average equity portion of rate base | Persistent excess over allowed ROE may indicate overstated earnings or over-collection |
| Regulatory asset ratio | Regulatory assets ÷ Total assets (or equity) | High or rising ratio signals reliance on regulator-dependent assets |
| Regulatory asset aging | Balance by origination date and expected recovery end | Balances past recovery end require explanation |
| Unreturned asset ratio | Regulatory assets not earning a return ÷ Total regulatory assets | Rising ratio increases impairment and discounting exposure [Inference] |
| Capital-to-O&M ratio | Capital expenditures ÷ (Capital expenditures + O&M) | Abrupt increases without a capital plan may indicate O&M capitalization |
| CWIP turnover | Transfers to plant in service ÷ Average CWIP | Falling turnover suggests aging projects and excess AFUDC |
| AFUDC dependency | AFUDC (debt and equity) ÷ Net income | High ratio means a material part of earnings is non-cash and regulator-dependent |
| Allocation reasonableness | Affiliate charges ÷ Direct regulated costs | Rapid growth may indicate cross-subsidization |
| Rate base growth versus revenue growth | Rate base growth ÷ Revenue growth | Large divergence can indicate over-investment or overstated plant |
| Refund reserve coverage | Accrued refund liability ÷ Estimated exposure from pending proceedings | Low coverage suggests under-reserving |
| Deferral reversal timing | Regulatory balance movements in last month of period ÷ Annual movements | Concentration suggests earnings management |

Rate base impact of capitalized O&M:

$$\Delta RR_1=X\times r+\frac{X}{L}+\frac{t}{1-t}\times\left(X\times w_e\times k_e\right)$$

where $X$ is the amount improperly capitalized, $L$ is the depreciable life, and the other terms are as defined in the revenue requirement formula. This first-year estimate ignores the declining rate base in later years.

**Example: Capitalized Maintenance Inflating Revenue Requirement**

A utility capitalizes $10,000,000 of routine maintenance into plant with a 40-year life. The allowed return is 7.5% (50% debt at 5%, 50% equity at 10%) and the tax rate is 21%.

| Component | Calculation | First-year effect |
| --- | --- | --- |
| Return on added rate base | $10,000,000 × 7.5\% | $750,000 |
| Added depreciation | $10,000,000 ÷ 40 | $250,000 |
| Tax on equity return | $10,000,000 × 50\% × 10\% × 0.21 ÷ 0.79 | $132,911 |
| **Annual increase in revenue requirement (first year)** |  | **$1,132,911** |

In addition, the $10,000,000 is excluded from current-period expense, so pre-tax earnings are overstated by that amount in the period of capitalization. Customers pay the added return and depreciation each year for decades [Inference: the stream declines as the rate base depreciates, but the cumulative amount is large relative to the original misclassification].

**Example: Stale Regulatory Asset**

A utility carries a $6,000,000 regulatory asset for storm costs originally authorized for recovery over 3 years ending December 31 of Year 3. At the end of Year 5, the balance is still $6,000,000. No amortization has been recorded since Year 3, and the regulator has not issued any extension order.

- The recovery period has expired and no authority supports continued deferral, so recovery is not probable under ASC 980-340 on the available evidence.
- The balance should be written off (or supported by a new regulatory order). If management argues recovery in a future rate case, evidence such as filings, precedent, and regulator statements must be obtained and evaluated.
- Forensic follow-up: determine when the balance should have been written off, which earlier periods were overstated, who approved leaving it in place, and whether management reports to the regulator and to investors were consistent.

#### Evidence Sources and Testing Procedures

- Regulatory orders, tariffs, settlement agreements, rate case filings, testimony, data responses, and compliance filings.
- Regulatory books and filings (for example, FERC Form 1 or equivalent regulator reports) reconciled to GAAP general ledger.
- Work orders, capital project authorizations, engineering reports, in-service dates, field verification, and contractor invoices.
- Cost allocation manuals, affiliate service agreements, and intercompany billing data.
- Fuel and purchased power contracts, market price indices, and fuel clause calculations.
- Performance metric source data: outage logs, SCADA data, call center logs, meter reads, and customer complaint records.
- Tax provision workpapers and normalization compliance records.
- Payment data for lobbying, consulting, political contributions, and charitable giving; vendor master data; approval workflows; communications with officials.
- Public sources: regulator dockets, litigation records, intervenor testimony (consumer advocates), and press.

#### Data Analytics: Regulatory Asset Support Test

The schema below is hypothetical, and date arithmetic syntax varies by database system.

```sql
SELECT
    ra.reg_asset_id,
    ra.description,
    ra.balance_amount,
    ra.originating_date,
    ra.expected_recovery_end,
    ro.order_id,
    ro.recovery_authorized_flag,
    CURRENT_DATE - ra.originating_date AS age_days
FROM gl_regulatory_assets ra
LEFT JOIN regulatory_orders ro
       ON ro.reg_asset_id = ra.reg_asset_id
WHERE ra.balance_amount > 0
  AND (ro.order_id IS NULL
       OR ro.recovery_authorized_flag = 'N'
       OR ra.expected_recovery_end < CURRENT_DATE)
ORDER BY ra.balance_amount DESC;
```

**Output** (illustrative only)

| reg_asset_id | description | balance_amount | originating_date | expected_recovery_end | order_id | recovery_authorized_flag | age_days |
| --- | --- | --- | --- | --- | --- | --- | --- |
| RA-0412 | Storm restoration costs | $6,000,000 | 2021-09-15 | 2024-12-31 | PUC-2021-118 | Y | 1,877 |
| RA-0507 | Pilot program deferral | $2,300,000 | 2024-06-30 | 2026-06-30 | NULL | NULL | 859 |

Balances with no supporting order, no authorized recovery flag, or an expired recovery period require review of the evidence supporting probable recovery.

#### Public Enforcement Illustrations

Publicly reported matters involving regulated utilities include the cancelled nuclear construction project at V.C. Summer (SCANA), where US authorities alleged misleading statements about project cost and schedule that supported rate recovery and investor disclosures, and the Ohio House Bill 6 matter (FirstEnergy), involving payments connected to legislation and related disclosure and internal control findings [Unverified: confirm entity names, periods, amounts, and outcomes against primary SEC, DOJ, and regulator documents before citing]. These matters illustrate the risks in the taxonomy above: capital cost and schedule misreporting, payments to influence regulatory outcomes, and weak controls over regulatory-related disclosures.

```mermaid
flowchart TD
    A["Allegation or analytic indicator"] --> B["Scope, legal hold, privilege, regulator-notification analysis"]
    B --> C["Data acquisition: GL, regulatory books, work orders, billing, allocation data"]
    C --> D["Map each regulatory balance to order, tariff, or statute"]
    D --> E["Re-perform recognition, amortization, and AFUDC calculations"]
    E --> F["Capital versus O&M and construction cost testing"]
    F --> G["Affiliate allocation and cross-subsidy testing"]
    G --> H["Flow of funds and payments to officials or intermediaries"]
    H --> I["Quantify misstatement and customer overcharge"]
    I --> J["Report, remediation, regulatory and disclosure analysis"]
```

#### Internal Controls and Prevention

- A regulatory accounting policy requiring documented support (order, statute, or precedent) for each regulatory asset and liability before recognition, with legal and regulatory affairs sign-off.
- Periodic recoverability review of every balance, including aging against authorized recovery periods.
- Capital versus O&M classification policy, work order controls, and engineering approval.
- AFUDC calculation controls, including in-service date verification.
- Cost allocation manual with independent review and testing of allocation factors.
- Reconciliation of regulatory filings to the general ledger, with control over source data for performance metrics.
- Political spending, lobbying, and consulting payment approval controls, plus anti-corruption compliance.
- Separation between incentive compensation metrics and personnel who control accounting estimates for regulatory balances.
- Whistleblower channels and audit committee oversight of regulatory risk.

### Comparative Summary of Key Judgments

| Judgment | Preparer consideration | Forensic test |
| --- | --- | --- |
| Applicability of ASC 980 or IFRS 20 | Regulator authority, cost-based rates, enforceable agreement, competition | Review of the regulatory framework and any competitive or legal change |
| Existence and recoverability of a balance | Specific order or precedent; probable (US GAAP) or more likely than not (IFRS 20) | Trace each balance to the order; legal confirmation |
| Measurement | Cost versus discounted cash flows; regulatory interest rate | Recompute; test discount rates and cash flow timing |
| Capital versus expense | Rate base and earnings effect | Work order testing and engineering evidence |
| AFUDC and construction return | Active construction; allowable rate | Recompute and verify project status |
| ARP and decoupling revenue | Qualifying order, objective determinability, collection window | Test recognition criteria and timing |
| Refund and disallowance reserves | Probable and estimable loss | Review pending proceedings and counsel assessments |
| Deferred taxes and excess deferred taxes | Normalization compliance; amortization method | Recompute average rate assumption method |

**Key Points**

- Regulatory assets and liabilities exist because of regulator actions. Their support must come from orders, tariffs, or statutes, not management's expectations.
- US GAAP defers specific costs when recovery is probable. IFRS 20 recognizes regulatory balances that capture timing differences between allowed compensation and IFRS 15 revenue, and measures them at discounted cash flows.
- The revenue requirement links accounting classification to customer charges. Capitalizing operating costs, inflating CWIP, or misallocating affiliate costs raises both reported earnings and customer rates.
- Aged, unamortized, or unsupported regulatory balances are a leading indicator of misstatement.
- Forensic work should triangulate GAAP records, regulatory filings, orders, engineering and field evidence, and payment records.

**Conclusion**

Rate-regulated accounting converts regulatory decisions into assets, liabilities, and earnings. The central questions are whether an enforceable regulatory right or obligation exists, how it is measured, and whether the underlying costs were properly classified and allocated. Because regulated entities earn returns on balances that regulators approve, accounting classification and customer pricing are linked, and the same distortions that misstate financial statements can also overcharge customers. Sound reporting requires contract-level and order-level evidence, while forensic examination tests management's regulatory assertions against independent operational, engineering, and payment evidence. Because standards, endorsement status, and regulatory orders vary, conclusions should be tied to the specific facts and verified against current authoritative text.

**Related Topics**

- Revenue recognition for utilities and ASC 606 contract analysis
- Service concession arrangements (IFRIC 12 and ASC 853)
- Asset retirement obligations and nuclear decommissioning accounting
- Capitalized interest, AFUDC, and borrowing cost accounting
- Income tax accounting for regulated entities (normalization, ARAM, ASC 740 and IAS 12)
- Pension and other post-employment benefit accounting for regulated entities
- Cost allocation and affiliate transaction accounting
- Securitization of regulatory assets and recovery bonds
- Impairment of long-lived assets and plant disallowances
- Forensic analysis of capital project costs and construction fraud
- Anti-corruption compliance and political spending controls
- IFRS 20 implementation and transition planning