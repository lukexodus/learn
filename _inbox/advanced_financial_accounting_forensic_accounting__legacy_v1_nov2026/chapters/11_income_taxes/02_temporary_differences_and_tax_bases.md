## Temporary Differences and Tax Bases

### Purpose and Scope

Temporary differences and tax bases are the foundation of deferred tax accounting under both IFRS (IAS 12 *Income Taxes*) and US GAAP (ASC 740 *Income Taxes*). Both frameworks use the **balance sheet liability method**: deferred taxes are computed by comparing the financial reporting amount of each asset and liability with its tax-law amount, rather than by comparing timing differences in the income statement.

This reference covers the definitions, tax base determination rules, classification, recognition exceptions, measurement, worked computations, IFRS and US GAAP differences, and forensic accounting techniques for testing deferred tax balances.

> Tax rules, rates, and exceptions vary by jurisdiction and period, and standards are amended over time. All amounts are illustrative, in currency units (CU), and should be validated against the applicable tax law and the standard version in force.

**Key Points**

- Deferred tax arises from the *difference between two measurements of the same item*: its carrying amount in the financial statements and its tax base under tax law.
- Taxable temporary differences create deferred tax liabilities (DTLs). Deductible temporary differences create deferred tax assets (DTAs).
- Permanent differences never reverse and create no deferred tax. They affect only the effective tax rate.
- The tax base is determined from tax law, not from accounting. It is the most error-prone input in a deferred tax computation.

---

### Foundational Framework

**Balance Sheet Liability Method.** Deferred tax is measured as the enacted tax rate applied to the cumulative temporary differences at each reporting date. The deferred tax expense for a period is the *change* in the net deferred tax balance (adjusted for items recorded outside profit or loss and for acquisitions).

$$\text{Income Tax Expense} = \text{Current Tax} + \text{Deferred Tax}$$



$$\text{Current Tax} = \text{Taxable Income} \times \tau_{\text{current}}$$



$$\text{Deferred Tax} = \Delta\,\text{DTL} - \Delta\,\text{DTA}$$

where $\tau$ is the applicable tax rate. Deferred tax is built on a single premise: recovering an asset's carrying amount, or settling a liability's carrying amount, will eventually have tax consequences. Those consequences should be recognized when the asset or liability is recognized, not when the tax is finally paid or recovered.

---

### Definitions

#### Carrying Amount

The carrying amount ($CA$) is the amount at which an asset or liability is recognized in the statement of financial position under IFRS or US GAAP. It reflects accounting measurement bases such as amortized cost, fair value, depreciated cost, and impairment adjustments.

#### Tax Base (IAS 12) and Tax Basis (ASC 740)

- **Tax base of an asset** is the amount that will be deductible for tax purposes against any taxable economic benefits flowing to the entity when it recovers the carrying amount. If those economic benefits will not be taxable, the tax base equals the carrying amount.
- **Tax base of a liability** is its carrying amount less any amount that will be deductible for tax purposes in respect of that liability in future periods. For revenue received in advance, it is the carrying amount less the amount of that revenue that will not be taxable in future periods.

$$TB_{\text{asset}} = \text{Remaining amount deductible against future taxable benefits}$$



$$TB_{\text{liability}} = CA - \text{Future tax-deductible amounts}$$

Practical shortcut for depreciable assets: tax base equals tax cost less cumulative tax depreciation claimed.

#### Temporary Difference

A temporary difference is a difference between the carrying amount of an asset or liability and its tax base. ASC 740 states this as a difference between the reported amount and the tax basis that will result in taxable or deductible amounts in future years when the reported amount is recovered or settled.

| Type | Effect on Future Taxable Income | Deferred Tax Result |
| --- | --- | --- |
| **Taxable temporary difference** | Increases future taxable amounts when the carrying amount is recovered or settled | DTL |
| **Deductible temporary difference** | Decreases future taxable amounts when the carrying amount is recovered or settled | DTA |

---

### Classification Matrix

| Item | Condition | Temporary Difference | Deferred Tax |
| --- | --- | --- | --- |
| Asset | $CA > TB$ | Taxable | DTL |
| Asset | $CA < TB$ | Deductible | DTA |
| Liability | $CA > TB$ | Deductible | DTA |
| Liability | $CA < TB$ | Taxable | DTL |
| Either | $CA = TB$ | None | None |

Aggregate formulas:

$$\text{Net Taxable TD} = \sum_{\text{assets}} (CA - TB) + \sum_{\text{liabilities}} (TB - CA)$$



$$\text{Net DTL (or DTA)} = \tau \times \text{Net Taxable TD}$$

A positive net taxable temporary difference yields a net DTL. A negative result yields a net DTA, subject to recoverability tests.

```mermaid
flowchart TD
    A["Identify asset or liability"] --> B["Measure carrying amount (CA) under IFRS or US GAAP"]
    B --> C["Determine tax base (TB) from tax law"]
    C --> D{"Does CA equal TB?"}
    D -- "Yes" --> E["No temporary difference"]
    D -- "No" --> F{"Asset or liability?"}
    F -- "Asset" --> G{"Is CA greater than TB?"}
    F -- "Liability" --> H{"Is CA greater than TB?"}
    G -- "Yes" --> I["Taxable temporary difference gives DTL"]
    G -- "No" --> J["Deductible temporary difference gives DTA"]
    H -- "Yes" --> J
    H -- "No" --> I
    I --> K{"Recognition exception applies?"}
    J --> L{"Recoverability supported by evidence?"}
    K -- "No" --> M["Recognize DTL at enacted rate"]
    K -- "Yes" --> N["Do not recognize, disclose as required"]
    L -- "Yes" --> O["Recognize DTA in full"]
    L -- "No" --> P["Limit DTA or record valuation allowance"]
```

---

### Tax Base Determination Rules

Tax base determination always begins with the question: *"How will tax law treat the recovery or settlement of this item?"*

| Item | Accounting Treatment | Tax Treatment | Tax Base |
| --- | --- | --- | --- |
| Equipment | Straight-line depreciation | Accelerated allowances | Cost less cumulative tax depreciation |
| Interest receivable | Accrued as earned | Taxed when received in cash | Zero (carrying amount less future taxable amount) |
| Trade receivable (revenue already taxed) | Gross less allowance | Revenue already taxed, bad debts deductible on write-off | Gross receivable before the allowance |
| Prepaid expense | Asset, expensed over time | Deducted when paid | Zero |
| Accrued warranty | Liability recognized at sale | Deductible when claims are paid | Zero |
| Revenue received in advance | Liability until performance | Taxed when received | Zero |
| Accrued fine or penalty | Liability recognized | Never deductible | Equal to carrying amount |
| Loan payable | Amortized cost | Repayment of principal not deductible | Equal to carrying amount |
| Dividend receivable (not taxable) | Asset | Exempt | Equal to carrying amount |
| Capitalized development cost | Intangible asset | Deducted when incurred | Zero |
| Goodwill from a business combination | Asset, not amortized under IFRS | Often non-deductible (share deal) | Zero |

**Key Points**

- When a tax authority will never tax the recovery of an asset or allow a deduction for the settlement of a liability, the tax base equals the carrying amount. No temporary difference arises.
- Tax bases depend on the *tax regime* (for example, cash-basis versus accrual-basis taxation of interest) and on the *manner of recovery* (use versus sale).
- Tax bases must be reconciled to tax registers and filed returns. They should not be derived from accounting records alone.

---

### Common Temporary Differences

| Source | Typical Pattern | Type | Deferred Tax |
| --- | --- | --- | --- |
| Accelerated tax depreciation | Tax deductions exceed book depreciation early | Taxable | DTL |
| Capitalized development costs | Expensed for tax, capitalized for books | Taxable | DTL |
| Installment sales | Profit taxed on collection | Taxable | DTL |
| Percentage-of-completion (book) versus completed-contract (tax) | Book revenue recognized earlier | Taxable | DTL |
| Fair value gains on investments taxed on realization | Carrying amount above tax cost | Taxable | DTL |
| Revaluation of property, plant and equipment (IFRS) | Tax base not revalued | Taxable | DTL (charged to OCI) |
| Acquired intangibles without tax step-up | Fair value adjustment lacks tax base | Taxable | DTL |
| Equity component of compound financial instruments | Tax base of liability equals proceeds | Taxable | DTL (charged to equity) |
| Allowance for doubtful accounts | Deductible only on write-off | Deductible | DTA |
| Warranty and restructuring provisions | Deductible when paid | Deductible | DTA |
| Inventory write-downs | Deductible on sale or disposal | Deductible | DTA |
| Impairment charges not yet deductible | Tax base exceeds carrying amount | Deductible | DTA |
| Deferred revenue taxed on receipt | Liability has zero tax base | Deductible | DTA |
| Pension and post-retirement obligations | Deductible when funded or paid | Deductible | DTA |
| Share-based payments (IFRS 2) | Deduction based on future intrinsic value | Deductible | DTA (portion to equity) |
| Leases (IFRS 16 right-of-use asset and lease liability) | Tax treatment depends on tax law | Both | DTA and DTL |

**Reversal pattern.** Temporary differences have an *origination* phase, when the difference grows, and a *reversal* phase, when it shrinks to zero over the life of the asset or liability. The cumulative effect over the full life is zero.

---

### Items That Are Not Temporary Differences

**Permanent differences** arise from items that enter accounting profit but are never taxed or deducted, or that enter taxable profit but never accounting profit. Examples include:

- Fines and penalties
- Non-deductible portions of entertainment expenses
- Tax-exempt interest or dividend income
- Non-deductible goodwill impairment
- Statutory super-deductions (for example, enhanced research deductions)
- Non-deductible share-based payment expense under some regimes

Under IAS 12, such items are captured automatically by the tax base definition: tax base equals carrying amount, so no difference exists. Under ASC 740, they are reported as reconciling items in the effective tax rate reconciliation.

**Unused tax losses and credits** are not temporary differences, but a DTA is recognized for them when future taxable profit is probable (IAS 12) or, under ASC 740, in full less any necessary valuation allowance.

---

### Recognition Exceptions

#### Initial Recognition Exemption (IAS 12)

Deferred tax is *not* recognized when an asset or liability is first recognized in a transaction that:

1. is not a business combination, and
2. at the time of the transaction affects neither accounting profit nor taxable profit.

**2021 Amendment (effective for annual periods beginning on or after 1 January 2023).** The exemption does *not* apply to transactions that give rise to equal taxable and deductible temporary differences, such as leases and decommissioning obligations. Both a DTA and a DTL must be recognized (the DTA subject to recoverability).

```mermaid
flowchart TD
    A["Transaction creates asset or liability where CA differs from TB"] --> B{"Is it a business combination?"}
    B -- "Yes" --> C["Recognize deferred tax and adjust goodwill"]
    B -- "No" --> D{"Does it affect accounting profit or taxable profit at transaction date?"}
    D -- "Yes" --> E["Recognize deferred tax"]
    D -- "No" --> F{"Do equal taxable and deductible differences arise? (2021 amendment)"}
    F -- "Yes" --> G["Recognize both DTA and DTL"]
    F -- "No" --> H["Initial recognition exemption applies, no deferred tax"]
```

#### Other Exceptions

| Exception | IFRS (IAS 12) | US GAAP (ASC 740) |
| --- | --- | --- |
| Non-deductible goodwill | No DTL on initial recognition of goodwill | No DTL on non-deductible goodwill |
| Investments in subsidiaries, branches, associates and joint ventures | No deferred tax when the parent controls reversal timing and reversal is not probable in the foreseeable future | Indefinite reversal exception for foreign subsidiaries (ASC 740-30); different rules for domestic subsidiaries |
| Intra-entity asset transfers | Deferred tax at the buyer's tax rate on unrealized profit eliminated | Deferral exception eliminated for non-inventory assets (ASU 2016-16); retained for inventory |
| Foreign currency tax-basis indexation | Temporary differences recognized per IAS 12 | Deferred tax prohibited for certain remeasurement differences in functional-currency nonmonetary items (ASC 740-10-25-3(f)) |
| Pillar Two global minimum tax | Mandatory temporary exception from recognizing and disclosing related deferred taxes (May 2023 amendment) | No equivalent specific exception [Inference: treatment depends on whether the minimum tax is viewed as a period cost] |

---

### Measurement

#### Rate Applied

- **IFRS:** rates enacted or *substantively* enacted by the reporting date.
- **US GAAP:** rates under enacted law only.

Deferred tax is measured at the rate expected to apply when the asset is realized or the liability settled.

$$DTL_t = \tau_{\text{expected}} \times \text{Taxable TD}_t \qquad DTA_t = \tau_{\text{expected}} \times \text{Deductible TD}_t$$

#### Manner of Recovery (IAS 12)

Measurement reflects the tax consequences of the manner in which the entity *expects* to recover the asset (use versus sale). This matters when different rates apply to capital gains and ordinary income. For investment property measured at fair value, IAS 12.51C creates a rebuttable presumption of recovery through sale.

#### Discounting

Deferred tax assets and liabilities are **not discounted** under either framework.

#### Rate Changes

The effect of a change in enacted rates on deferred balances is recognized in the period of enactment, normally in profit or loss. It is recognized outside profit or loss if the balance originally arose from items recognized in OCI or equity.

#### Recoverability of Deferred Tax Assets

- **IFRS:** a DTA is recognized only to the extent that it is probable that sufficient taxable profit will be available. In practice, "probable" is commonly interpreted as more likely than not.
- **US GAAP:** a DTA is recognized in full, then reduced by a valuation allowance if it is more likely than not that some portion will not be realized.

Sources of taxable profit considered include reversal of existing taxable temporary differences, future taxable income, carryback availability, and tax planning strategies.

---

### Worked Example: Accelerated Depreciation

**Example**

An entity purchases equipment for 1,000,000 CU on the first day of Year 1.

- **Accounting:** straight-line over 5 years, no residual value (200,000 per year).
- **Tax:** 40%, 30%, 20% and 10% of cost in Years 1 to 4.
- **Tax rate:** 25%.
- **Profit before depreciation:** 2,000,000 CU per year.

| Year | Book Depreciation | Carrying Amount | Tax Depreciation | Tax Base | Taxable TD ($CA - TB$) | DTL at 25% | Deferred Tax Expense / (Benefit) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 0 | – | 1,000,000 | – | 1,000,000 | 0 | 0 | – |
| 1 | 200,000 | 800,000 | 400,000 | 600,000 | 200,000 | 50,000 | 50,000 |
| 2 | 200,000 | 600,000 | 300,000 | 300,000 | 300,000 | 75,000 | 25,000 |
| 3 | 200,000 | 400,000 | 200,000 | 100,000 | 300,000 | 75,000 | 0 |
| 4 | 200,000 | 200,000 | 100,000 | 0 | 200,000 | 50,000 | (25,000) |
| 5 | 200,000 | 0 | 0 | 0 | 0 | 0 | (50,000) |

**Year 1 tax computation:**

$$\text{Accounting profit before tax} = 2{,}000{,}000 - 200{,}000 = 1{,}800{,}000$$



$$\text{Taxable income} = 2{,}000{,}000 - 400{,}000 = 1{,}600{,}000$$



$$\text{Current tax} = 1{,}600{,}000 \times 25\% = 400{,}000$$



$$\text{Deferred tax} = 200{,}000 \times 25\% = 50{,}000$$



$$\text{Total tax expense} = 450{,}000 = 25\% \times 1{,}800{,}000$$

**Journal entry, Year 1:**

| Account | Debit | Credit |
| --- | --- | --- |
| Income tax expense (current) | 400,000 |  |
| Income tax expense (deferred) | 50,000 |  |
| Current tax payable |  | 400,000 |
| Deferred tax liability |  | 50,000 |

**Journal entry, Year 4 (reversal):**

| Account | Debit | Credit |
| --- | --- | --- |
| Deferred tax liability | 25,000 |  |
| Income tax expense (deferred) |  | 25,000 |

**Output**

- The effective tax rate equals the statutory rate (25%) in every year because the difference is purely temporary.
- Cumulative deferred tax expense over five years is zero: $50{,}000 + 25{,}000 + 0 - 25{,}000 - 50{,}000 = 0$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" width="700" height="340" role="img">
<title>Carrying Amount vs Tax Base of Equipment (svg_diagram)</title>
<rect width="700" height="340" fill="#ffffff" />
<text x="350" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Carrying Amount vs Tax Base of Equipment (svg_diagram)</text>
<line x1="80" y1="260" x2="600" y2="260" stroke="#444444" stroke-width="1.5" />
<line x1="80" y1="60" x2="80" y2="260" stroke="#444444" stroke-width="1.5" />
<line x1="80" y1="210" x2="600" y2="210" stroke="#dddddd" stroke-width="1" />
<line x1="80" y1="160" x2="600" y2="160" stroke="#dddddd" stroke-width="1" />
<line x1="80" y1="110" x2="600" y2="110" stroke="#dddddd" stroke-width="1" />
<line x1="80" y1="60" x2="600" y2="60" stroke="#dddddd" stroke-width="1" />
<text x="72" y="264" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">0</text>
<text x="72" y="214" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">250</text>
<text x="72" y="164" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">500</text>
<text x="72" y="114" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">750</text>
<text x="72" y="64" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#333333">1,000</text>
<text x="80" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Year 0</text>
<text x="180" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Year 1</text>
<text x="280" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Year 2</text>
<text x="380" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Year 3</text>
<text x="480" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Year 4</text>
<text x="580" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Year 5</text>
<text x="20" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333" transform="rotate(-90 20 160)">Amount (CU 000s)</text>
<polygon points="80,60 180,100 280,140 380,180 480,220 580,260 480,260 380,240 280,200 180,140" fill="#f4c7c3" fill-opacity="0.7" />
<polyline points="80,60 180,100 280,140 380,180 480,220 580,260" fill="none" stroke="#1f77b4" stroke-width="3" />
<polyline points="80,60 180,140 280,200 380,240 480,260 580,260" fill="none" stroke="#d62728" stroke-width="3" stroke-dasharray="8,4" />
<text x="330" y="96" font-family="Arial, sans-serif" font-size="12" fill="#8b1a1a">Shaded gap = taxable temporary difference</text>
<text x="330" y="112" font-family="Arial, sans-serif" font-size="12" fill="#8b1a1a">(peaks at 300 in Years 2 and 3, then reverses)</text>
<line x1="150" y1="310" x2="190" y2="310" stroke="#1f77b4" stroke-width="3" />
<text x="198" y="314" font-family="Arial, sans-serif" font-size="12" fill="#222222">Carrying amount</text>
<line x1="340" y1="310" x2="380" y2="310" stroke="#d62728" stroke-width="3" stroke-dasharray="8,4" />
<text x="388" y="314" font-family="Arial, sans-serif" font-size="12" fill="#222222">Tax base</text>
<rect x="470" y="302" width="16" height="12" fill="#f4c7c3" fill-opacity="0.7" />
<text x="494" y="313" font-family="Arial, sans-serif" font-size="12" fill="#222222">Temporary difference</text>
</svg>

---

### Worked Examples: Common Items

**Example**

Tax rate 25% unless stated.

| Scenario | CA | TB | Calculation | Temporary Difference | Deferred Tax |
| --- | --- | --- | --- | --- | --- |
| **Warranty provision** (deductible when paid) | Liability 80,000 | $80{,}000 - 80{,}000 = 0$ | $CA - TB = 80{,}000$ | Deductible | DTA 20,000 |
| **Deferred revenue** (taxed on receipt) | Liability 120,000 | $120{,}000 - 120{,}000 = 0$ | $CA - TB = 120{,}000$ | Deductible | DTA 30,000 |
| **Interest receivable** (cash-basis taxation) | Asset 10,000 | $10{,}000 - 10{,}000 = 0$ | $CA - TB = 10{,}000$ | Taxable | DTL 2,500 |
| **Capitalized development cost** (deducted when incurred) | Asset 500,000 | 0 | $CA - TB = 500{,}000$ | Taxable | DTL 125,000 |
| **Accrued fine** (never deductible) | Liability 50,000 | $50{,}000 - 0 = 50{,}000$ | $CA - TB = 0$ | None | None |
| **Equity investment at fair value** (taxed on sale at 20% capital gains rate) | Asset 260,000 | 200,000 (cost) | $CA - TB = 60{,}000$ | Taxable | DTL 12,000 |
| **Lease at commencement** (IFRS 16, tax deduction follows payments) | ROU asset 100,000, lease liability 100,000 | Asset 0, liability 0 | Equal and opposite differences of 100,000 | Taxable on asset, deductible on liability | DTL 25,000 and DTA 25,000 (jurisdiction dependent) |

**Key Points**

- The lease row depends on how the tax law attributes deductions (to the asset, to the liability, or to the net lease payments). The treatment varies by jurisdiction.
- The equity investment row shows why the expected manner of recovery matters: the rate applied is the capital gains rate, not the ordinary rate.

---

### Worked Example: Business Combination

**Example**

An acquirer purchases 100% of a target in a share deal for 1,000,000 CU. The tax rate is 25%.

- Fair value of identifiable net assets before deferred tax: 700,000 CU, including a customer-relationship intangible with a fair value of 400,000 CU.
- In a share deal there is no tax step-up, so the intangible's tax base is zero.

| Step | Computation | Amount (CU) |
| --- | --- | --- |
| Taxable temporary difference | $400{,}000 - 0$ | 400,000 |
| DTL | $400{,}000 \times 25\%$ | 100,000 |
| Net identifiable assets after deferred tax | $700{,}000 - 100{,}000$ | 600,000 |
| Goodwill | $1{,}000{,}000 - 600{,}000$ | 400,000 |
| Goodwill if the DTL were omitted | $1{,}000{,}000 - 700{,}000$ | 300,000 |

**Output**

The DTL increases goodwill by 100,000. No further DTL is recognized on the goodwill itself, because the exception for the initial recognition of goodwill applies. As the intangible is amortized, the DTL unwinds through deferred tax credits in profit or loss.

---

### Worked Example: Rate Change and Recoverability

**Rate change.** At the end of Year 2 in the depreciation example, a tax rate increase to 30% is enacted and applies from Year 3.

$$DTL_{\text{revised}} = 300{,}000 \times 30\% = 90{,}000$$



$$\text{Additional deferred tax expense} = 90{,}000 - 75{,}000 = 15{,}000$$

The 15,000 CU is recognized in profit or loss in the period of enactment, because the underlying item (depreciation) was recognized in profit or loss.

**Recoverability.** Management holds a 24,000 CU DTA from deductible temporary differences. Evidence indicates only 60% will be realized.

| Framework | Treatment | Result |
| --- | --- | --- |
| US GAAP | Valuation allowance on unrealizable portion | Allowance $= 24{,}000 \times 40\% = 9{,}600$ |
| IFRS | Recognize only the probable portion | DTA recognized $= 14{,}400$ |

---

### IFRS and US GAAP Comparison

| Topic | IFRS (IAS 12) | US GAAP (ASC 740) |
| --- | --- | --- |
| Method | Balance sheet liability method | Asset-and-liability method |
| Key term | Tax base | Tax basis |
| Rate | Enacted or substantively enacted | Enacted |
| DTA recognition | When taxable profit is probable | Recognize in full, then valuation allowance if not more likely than not realizable |
| Balance sheet classification | Non-current | Non-current (ASU 2015-17) |
| Initial recognition exception | Yes, narrowed in 2021 | No general exception. Asset acquisitions outside business combinations use the simultaneous equation method |
| Intra-entity transfers | Deferred tax at buyer's rate | Exception retained for inventory only |
| Uncertain tax positions | IFRIC 23 (entity-wide approach to uncertain treatments) | Two-step recognition and measurement (ASC 740-10) |
| Offsetting | Legal right to offset current tax and same taxation authority | Same jurisdiction and taxpayer, similar tests |
| Items outside profit or loss | Deferred tax follows the underlying item (OCI or equity) | Intraperiod allocation rules apply |

---

### Presentation and Disclosure

- Deferred tax assets and liabilities are presented as non-current. They may be offset only where the entity has a legally enforceable right to set off current tax assets against current tax liabilities and the balances relate to the same taxation authority (IAS 12.74).
- Required disclosures include the components of tax expense, the reconciliation of the effective tax rate to the statutory rate, the amount of each type of temporary difference, unused tax losses and credits, and unrecognized temporary differences on investments in subsidiaries.
- The **deferred tax rollforward** should reconcile opening to closing balances:

$$\text{DT}_{\text{end}} = \text{DT}_{\text{beg}} + \text{P\&L charge} \pm \text{OCI/equity items} \pm \text{Acquisitions} \pm \text{FX translation}$$



---

### Forensic Accounting Perspective

Deferred tax balances are a fertile area for earnings management and misstatement because they rest on estimates (future taxable profit, reversal timing, indefinite reinvestment) and on non-accounting data (tax registers, returns). Reversing or creating deferred tax balances can move reported earnings without affecting cash.

#### Book-Tax Difference Analytics

Academic and practitioner studies use the book-tax difference (BTD) as a diagnostic:

$$BTD_t = \frac{PTBI_t - TI_t}{TA_{t-1}}$$

where $PTBI$ is pre-tax book income, $TI$ is taxable income (often estimated as current tax expense divided by the statutory rate), and $TA_{t-1}$ is lagged total assets. The temporary component is commonly estimated as:

$$TBTD_t = \frac{\text{Deferred tax expense}_t}{\tau \times TA_{t-1}}$$

and the permanent component is $PBTD_t = BTD_t - TBTD_t$.

Research such as Phillips, Pincus and Rego (2003) on deferred tax expense and Hanlon (2005) on large book-tax differences suggests that unusually large or unusual-signed differences are associated with lower earnings persistence and a higher likelihood of earnings management. These are statistical associations, not proof of manipulation in any individual case.

#### Red Flags

| Indicator | Possible Explanation | Forensic Response |
| --- | --- | --- |
| Large, growing book-tax gap not explained by depreciation or acquisitions | Aggressive book revenue recognition or aggressive tax positions | Decompose the gap by source using the provision workpapers and tax return reconciliation |
| Release of valuation allowance in a period where earnings would otherwise miss targets | "Cookie jar" reserve reversal | Compare the timing of the release to forecast data, cumulative loss history, and management communications |
| DTA growth despite persistent losses | Unsupported realizability assumptions | Test projections against historical forecast accuracy and any negative evidence |
| No DTL on acquired intangibles | Omission that overstates net assets | Recompute using the purchase price allocation and the tax basis of acquired assets |
| Indefinite reinvestment assertion unsupported by cash needs | Avoidance of DTL on undistributed earnings | Review parent liquidity, debt covenants, and board minutes on repatriation plans |
| Effective tax rate repeatedly just below targets | Use of reserves or allowances to manage the rate | Analyze rate reconciliation items and trend in unexplained "other" |
| Fixed asset tax register inconsistent with the accounting subledger | Ghost assets or unrecorded disposals | Perform physical verification and reconcile registers to returns |
| Complex intercompany transfers creating stepped-up bases | Tax-driven structures lacking substance | Evaluate commercial substance, valuation, and arm's-length support |

#### Substantive Procedures

1. **Recompute deferred tax.** For each major class of temporary difference, recompute $\tau \times (CA - TB)$ from source data.
2. **Agree tax bases to tax authority filings.** Compare to tax returns and schedules. In the US, corporations with total assets of $10 million or more generally file Schedule M-3, which reconciles book and taxable income by item.
3. **Test the rollforward.** Confirm that movements reconcile to profit or loss, OCI, equity, acquisitions, and foreign currency translation.
4. **Challenge recoverability.** Evaluate sources of future taxable income against board-approved budgets, historical accuracy of forecasts, and expiration of carryforwards.
5. **Inspect transactions at period end.** Look for tax-motivated entries that create or release deferred tax near reporting dates.
6. **Evaluate rate assumptions.** Confirm the rate applied is consistent with enacted law and the expected manner of recovery.
7. **Review uncertain tax positions.** Compare reserve movements to correspondence with tax authorities and external advisors' opinions.

---

### Practitioner Checklist

- [ ] Identify every asset and liability with a potential accounting versus tax difference.
- [ ] Obtain the tax base from the tax law and the tax return, not from accounting records.
- [ ] Classify each difference as taxable, deductible, or permanent.
- [ ] Check recognition exceptions (initial recognition, goodwill, outside basis differences, Pillar Two where applicable).
- [ ] Apply the correct rate and manner-of-recovery assumption.
- [ ] Assess DTA recoverability using documented, objective evidence.
- [ ] Record deferred tax on items outside profit or loss in OCI or equity.
- [ ] Reconcile the rollforward and the effective tax rate.
- [ ] Complete required disclosures.

---

**Conclusion**

Temporary differences link accounting measurement to tax law. The carrying amount is determined by the reporting framework, while the tax base is determined by tax legislation. The difference between them, classified as taxable or deductible and measured at the expected tax rate, determines the deferred tax recognized. Mastery requires precision in tax base determination, awareness of recognition exceptions, and disciplined assessment of recoverability. For forensic purposes, deferred tax is a high-risk area because it relies on estimates and non-accounting data, and analytics on book-tax differences, valuation allowance movements, and effective tax rate reconciliations can reveal misstatement or earnings management.

**Related Topics**

- Deferred Tax Assets and Valuation Allowances
- Tax Rate Changes and Remeasurement of Deferred Taxes
- Net Operating Losses and Tax Credit Carryforwards
- Uncertain Tax Positions (ASC 740-10 and IFRIC 23)
- Deferred Taxes in Business Combinations
- Outside Basis Differences and the Indefinite Reversal Exception
- Intraperiod Tax Allocation
- Effective Tax Rate Reconciliation and Analysis
- Pillar Two Global Minimum Tax Accounting
- Book-Tax Differences as Earnings Quality Indicators
- Forensic Examination of Income Tax Provisions