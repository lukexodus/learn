## Deferred Tax Asset Recoverability and Valuation Allowance

### Purpose and Scope

A **deferred tax asset (DTA)** represents future tax savings: deductible temporary differences, unused tax losses, and unused tax credits that will reduce future taxes payable. A DTA is only valuable if the entity will have enough taxable income, of the right type, in the right jurisdiction, within the right time window, to use it. Recoverability assessment is the process of testing that condition. Under US GAAP (ASC 740 *Income Taxes*) the result is a **valuation allowance (VA)**, a contra-asset. Under IFRS (IAS 12 *Income Taxes*) the result is *non-recognition* or *partial recognition* of the DTA.

This reference covers the recognition models under both frameworks, the sources of taxable income, evidence weighting, scheduling, carryforward rules, tax planning strategies, VA measurement, reassessment and release, worked computations, recent US legislative developments, disclosure, and forensic techniques for testing DTA realizability.

> Tax rules, rates, carryforward periods, and accounting standards change over time and differ by jurisdiction. Amounts below are illustrative, expressed in currency units (CU), and should be validated against the tax law and standard versions in force. Behavior described for specific tax regimes may vary.

**Key Points**

- Realizability is a *forward-looking judgment* about taxable income. It is not a mechanical computation, and it is among the most estimate-intensive areas of the income tax provision.
- US GAAP recognizes the DTA in full and then reduces it by a VA if realization is not **more likely than not** (greater than 50%). IFRS recognizes a DTA only to the extent it is **probable** that taxable profit will be available.
- The analysis is performed separately for each **taxable entity and tax jurisdiction**, and where relevant by **character** of income (ordinary versus capital).
- The weight of evidence depends on how objectively it can be verified. Cumulative recent losses are heavy negative evidence that forecasts alone generally struggle to overcome.
- Changes in the VA flow through income tax expense and can move reported earnings without any cash effect, which makes the area attractive for earnings management.

---

### Foundational Concepts

**Deductible temporary difference.** The difference between the carrying amount of an asset or liability and its tax base that will produce deductions in future periods when the carrying amount is recovered or settled. Examples are warranty provisions, allowances for doubtful accounts, deferred revenue taxed on receipt, and pension obligations.

**Carryforward.** An unused tax loss or tax credit that can be applied against taxable income or tax payable in a later period, subject to statutory expiry, percentage limits, and ownership-change restrictions.

**Gross versus net DTA.**

$$DTA_{\text{gross}} = \tau \times \left(\sum \text{Deductible TD} + \sum \text{Loss carryforwards}\right) + \sum \text{Credit carryforwards}$$



$$DTA_{\text{net}} = DTA_{\text{gross}} - VA$$

where $\tau$ is the enacted tax rate expected to apply when the differences reverse and carryforwards are used.

**Realization** means the DTA actually reduces income taxes payable (or increases a refund) in a future period. A DTA that expires unused, or that never finds taxable income to absorb it, is unrealized.

---

### Recognition Models

#### US GAAP (ASC 740)

All DTAs are recognized in full, then a VA is recorded if, based on the weight of available evidence, it is **more likely than not** that some portion or all of the DTA will not be realized (ASC 740-10-30-5(e) and 30-17). The VA must be sufficient to reduce the DTA to the amount that is more likely than not to be realized. It may be partial or full.

$$VA = \max\!\left(0,\; DTA_{\text{gross}} - \text{Amount more likely than not realizable}\right)$$

The four sources of taxable income that may support realization are:

Future reversals of existing taxable temporary differences, and taxable income in prior carryback years if carryback is permitted under the tax law are two of them, and the full list is: [sjsu](https://gcp-web.sjsu.edu/taxinstitute/docs/ASC740_11-4-25.pdf)

| # | Source (ASC 740-10-30-18) | Typical Objectivity |
| --- | --- | --- |
| 1 | Future reversals of existing taxable temporary differences | High (arises from existing balance sheet items) |
| 2 | Future taxable income exclusive of reversing temporary differences and carryforwards | Lower (depends on forecasts) |
| 3 | Taxable income in prior carryback years, if the tax law permits carryback | High (historical, verifiable) |
| 4 | Tax planning strategies | Moderate (depends on feasibility and control) |

#### IFRS (IAS 12)

A DTA for deductible temporary differences is recognized to the extent it is **probable** that taxable profit will be available against which the difference can be used (IAS 12.24). IAS 12 does not define "probable". Practice commonly interprets it as more likely than not, although some preparers and regulators apply a stricter reading [Inference: interpretation varies by jurisdiction and reporting entity].

| IAS 12 Paragraph | Requirement |
| --- | --- |
| 28 | Sufficient taxable temporary differences relating to the same taxation authority and same taxable entity, expected to reverse in the same period as the deductible differences or in periods into which a loss can be carried back or forward, support recognition |
| 29 | If taxable temporary differences are insufficient, recognize to the extent probable taxable profit exists in the relevant periods, or tax planning opportunities create taxable profit. Taxable amounts arising from *future originating* deductible differences are ignored |
| 30 | Tax planning opportunities are actions the entity would take to create or increase taxable profit in a particular period before a loss or credit expires |
| 34 to 36 | Unused tax losses and credits follow the same probability test. A history of recent losses requires convincing other evidence |
| 37 and 56 | Unrecognized DTAs are reassessed, and recognized DTAs are reviewed, at each reporting date |

**Amendments to IAS 12 (Recognition of Deferred Tax Assets for Unrealised Losses, effective 2017)** clarified that: (1) a decrease in fair value of a debt instrument below its tax base creates a deductible temporary difference regardless of whether the holder expects to recover it through sale or holding; (2) an estimate of future taxable profit may include recovery of some assets for more than their carrying amount if there is sufficient evidence; (3) the future taxable profit used for comparison excludes tax deductions from the reversal of the deductible differences being tested; and (4) DTAs are assessed in combination with other DTAs unless tax law restricts the type of income against which a deduction can be used, in which case they are assessed separately.

---

### Unit of Account: Jurisdiction, Entity, and Character

Realizability is assessed at the level where the tax law allows offset.

| Dimension | Rule of Thumb |
| --- | --- |
| **Taxable entity** | Entities that file separately are assessed separately. Entities in a consolidated or group-relief return may be assessed together where the law permits utilization across entities |
| **Jurisdiction** | Federal, state, and foreign DTAs are assessed separately. Profits in one jurisdiction do not support losses in another |
| **Character of income** | Capital losses require capital gain income. Foreign tax credits require foreign-source income of the appropriate category. Interest limitation carryforwards require future capacity under the limit |
| **Type of deduction** | Some attributes (for example, charitable deduction carryforwards) have their own limits and expiries |

A frequent error is assessing a consolidated group's DTAs in aggregate against consolidated forecast income when the tax law does not permit cross-entity use.

---

### Evidence Framework

Under ASC 740-10-30-16 through 30-25, all available evidence, positive and negative, is considered. The weight of each item is commensurate with the extent to which it can be **objectively verified**. IAS 12.35 and 12.36 use a similar approach, focusing on whether losses result from identifiable causes unlikely to recur.

| Negative Evidence | Positive Evidence |
| --- | --- |
| Cumulative pre-tax losses in recent years | Existing contracts or a firm sales backlog that will produce taxable income |
| History of operating loss or credit carryforwards expiring unused | Appreciated assets with fair value above tax basis (potential taxable gain) |
| Losses expected in early future years | Strong earnings history excluding the loss that created the DTA, with evidence the loss was an aberration |
| Unsettled circumstances that, if resolved unfavorably, would adversely affect operations (litigation, loss of a major customer) | Available tax planning strategies |
| A short carryback or carryforward period that limits realization | Sufficient taxable temporary differences reversing in the right periods |
| Restrictions such as ownership-change limits |  |

**Cumulative loss test.** Practice commonly uses a three-year window (current year plus two preceding years) of pre-tax income, adjusted for non-recurring items:

$$\text{CumPTI}_t = \sum_{i=0}^{2} PTI_{t-i}$$

A negative $\text{CumPTI}_t$ is treated as significant negative evidence. ASC 740 contains no numeric bright line, so the three-year window is a *practice convention*, not a standard requirement. Where cumulative losses exist, practice generally relies on objectively verifiable sources (taxable temporary difference reversals, carrybacks, qualifying tax planning strategies) rather than on projections of future profitability alone.

**Key Points**

- Forecasts of future income are *subjective evidence*. The more the conclusion relies on them, the more they must be supported by historical forecasting accuracy, board-approved budgets, and sensitivity analysis.
- Positive evidence cannot be given weight merely because it is available. It must be sufficient in weight to overcome negative evidence of comparable weight.
- The same projections should be used in the DTA assessment, goodwill and long-lived asset impairment testing, going concern evaluation, and budgeting.

---

### Scheduling and Assessment Process

The standard approach is to schedule the *reversal* of existing taxable and deductible temporary differences and the *use* of carryforwards by year, jurisdiction, and character, and then compare resulting deductions to available sources of income.

```mermaid
flowchart TD
    A["Gross DTA by taxable entity, jurisdiction, and character"] --> B["Schedule reversals and carryforward expiry dates"]
    B --> C{"Do existing taxable temporary differences reverse in the right periods to absorb the DTA?"}
    C -- "Yes" --> D["No VA for that portion"]
    C -- "No" --> E["Evaluate other sources: carryback, future taxable income, tax planning strategies"]
    E --> F["Collect positive and negative evidence and weight by objective verifiability"]
    F --> G{"Significant negative evidence such as cumulative losses?"}
    G -- "Yes" --> H["Rely on objectively verifiable sources: taxable difference reversals, carrybacks, qualifying planning strategies"]
    G -- "No" --> I["Rely on supportable forecasts with sensitivity analysis"]
    H --> J{"Realization more likely than not?"}
    I --> J
    J -- "Entire DTA" --> K["No VA"]
    J -- "Part of the DTA" --> L["Partial VA on the unsupported portion"]
    J -- "None" --> M["Full VA"]
    K --> N["Reassess at each reporting date"]
    L --> N
    M --> N
```

**Scheduling principles**

- **Use existing differences only.** Exclude reversals of temporary differences that have not yet originated. Counting future originating taxable differences as a source of income, while also counting the deductions from the DTA, is circular.
- **Respect carryback and carryforward rules.** Where deductions in a period exceed income, the excess becomes a loss carryforward subject to its own limits.
- **Avoid double counting.** A taxable temporary difference reversal cannot simultaneously support two separate DTAs beyond its amount.
- **Respect expiry.** A DTA supported only by income that arises after the carryforward expires is not supported.

---

### Carryforward Characteristics

Illustrative US federal corporate rules (verify current law and state rules):

| Attribute | General Treatment |
| --- | --- |
| Net operating losses (NOLs) arising in tax years beginning after 2017 | Indefinite carryforward, generally no carryback, annual deduction limited to 80% of taxable income computed before the NOL deduction |
| NOLs arising before 2018 | 20-year carryforward, not subject to the 80% limit |
| Capital losses (corporate) | Offset only capital gains, short carryback and limited carryforward period |
| Foreign tax credits | Limited carryback and carryforward period, subject to category and limitation rules |
| General business credits | Limited carryback and long carryforward period |
| Section 163(j) disallowed business interest | Indefinite carryforward, usable only to the extent of future limit capacity |
| Section 382 ownership change | Annual limit on use of pre-change attributes, based on the value of the loss corporation multiplied by a long-term tax-exempt rate |

**Indefinite-lived carryforwards and "naked credits."** An indefinite carryforward removes the expiry constraint, so the assessment horizon is governed by the reliability of projections rather than a statutory deadline. A DTL that will reverse only on an indeterminate event (for example, a DTL on indefinite-lived intangibles or non-amortizing tax goodwill) is sometimes called a "naked credit." Practice has debated whether such DTLs may support indefinite-lived NOL DTAs, with the 80% limitation restricting the portion of a reversal that an NOL can absorb [Inference: views vary and treatment should be agreed with auditors and supported in documentation].

**Key Points**

- The 80% annual limit means indefinite-lived NOLs may not offset the full taxable income in any year, so cash taxes can remain payable even while NOLs exist.
- Many jurisdictions limit loss use by percentage, time, or ownership change. Check each regime.

---

### Tax Planning Strategies

ASC 740-10-30-19 defines a tax planning strategy as an action that:

1. is **prudent and feasible**,
2. an entity ordinarily might not take but would take to prevent a carryforward from expiring unused, and
3. would result in realization of the DTA.

IAS 12.29(b) and 12.30 allow similar tax planning opportunities, such as electing to have interest income taxed on a received rather than accrued basis, deferring certain deductions, or selling an asset that generates a taxable gain.

| Typical Strategy | Key Questions |
| --- | --- |
| Sale-leaseback of appreciated real estate | Does management have the ability and intent? Is the fair value supportable and the market available? |
| Change of accounting method for tax | Is it permitted by the tax authority and within management's control? |
| Sale of a business line with a built-in gain | Is the gain taxable in the right jurisdiction and period? |
| Election to forgo accelerated deductions or to accelerate income | Does the election exist and can it be made in time? |

Costs of implementing the strategy (transaction costs, tax on the gain, loss of benefits) are recognized in measuring the amount of DTA supported by the strategy. A strategy that requires actions outside management's control, or that would impair the business, is not considered prudent and feasible.

---

### Valuation Allowance Measurement and Mechanics

**Measurement.** The VA is measured as the portion of the gross DTA that is not more likely than not to be realized. It is not discounted.

**Rollforward**

$$VA_{\text{end}} = VA_{\text{beg}} + \text{Charged to expense} - \text{Released to benefit} \pm \text{Business combinations} \pm \text{OCI/equity} \pm \text{Rate changes} \pm \text{FX} - \text{Expired attributes}$$

When a carryforward expires unused, the DTA and the VA are both removed. If a full VA existed, there is no net income statement effect.

**Allocation of changes.**

| Situation | US GAAP Treatment |
| --- | --- |
| Change in judgment about realizability of beginning-of-year DTAs in future years | Generally recognized in income from continuing operations (ASC 740-20-45-3), with limited exceptions |
| Current-year effect on VA from current-year income or loss | Included in the estimate of the annual effective tax rate for interim reporting |
| Change in judgment about beginning-of-year VA, in an interim period | Recognized discretely in the interim period of the change (ASC 740-270-25-7), not spread over the year |
| Items charged or credited directly to equity or OCI | Tax effects follow the item under intraperiod allocation rules |

**Business combinations.**

- A change in the *acquirer's* VA resulting from the combination is recognized outside acquisition accounting, generally through income tax expense (ASC 805-740-30-3).
- A change in the *acquiree's* VA within the measurement period, from facts existing at the acquisition date, adjusts goodwill. After the measurement period, or for post-acquisition facts, it is recognized in income tax expense.
- Under IAS 12.68, acquired DTAs recognized within the measurement period adjust goodwill. Later recognition goes through profit or loss.

**Rate changes.** A DTA is remeasured at the newly enacted rate in the period of enactment, with the VA adjusted proportionally.

**Uncertain tax positions.** Under US GAAP, unrecognized tax benefits related to an NOL or credit carryforward are generally presented as a reduction of the related DTA when the carryforward is available to settle the liability.

---

### Reassessment and Triggers

DTA realizability is reassessed every reporting date, including interim dates. Typical triggers:

| Trigger | Direction of Risk |
| --- | --- |
| Sustained profitability that eliminates cumulative loss | Possible VA release |
| New contracts, backlog, or restructuring producing sustained profits | Possible VA release |
| Losses, missed forecasts, or loss of major customers | Possible VA increase |
| Enactment of new tax law or rate changes | Both directions |
| Ownership change limiting attribute use | VA increase |
| Disposal of a profitable business or asset sale that was a planning strategy source | VA increase |
| Acquisition adding taxable income sources or taxable temporary differences | Possible VA release for the acquirer |
| Approaching expiry of a carryforward | VA increase |

Under IFRS, previously unrecognized DTAs are recognized when it becomes probable that taxable profit will be available (IAS 12.37), and recognized DTAs are reduced when it is no longer probable (IAS 12.56).

---

### Worked Example A: Scheduling and Tax Planning Strategy

**Example**

An entity (single taxable entity, single jurisdiction) has a tax rate of 25%. Amounts are in CU thousands. It has cumulative pre-tax losses over the past three years, so management does not rely on forecasts of future income exclusive of reversals.

- Deductible temporary differences: 1,000 (DTA = 250).
- Existing taxable temporary differences: 700 (DTL = 175).
- Tax planning strategy: sale-leaseback of its headquarters with a built-in gain of 200, judged prudent and feasible.
- Assume losses carry forward indefinitely with no percentage limit, to isolate the scheduling logic.

| Year | Deductible Reversals (deductions) | Taxable Reversals (income) | Net Income / (Loss) | Cumulative Loss Carryforward |
| --- | --- | --- | --- | --- |
| 1 | (400) | 100 | (300) | 300 |
| 2 | (200) | 150 | (50) | 350 |
| 3 | (100) | 250 | 150 | 200 |
| 4 | (100) | 200 | 100 | 100 |
| 5 | (200) | 0 | (200) | 300 |
| **Total** | **(1,000)** | **700** | **(300)** | **300 unabsorbed** |

**Realization assessment**

| Item | Amount |
| --- | --- |
| Deductible temporary differences | 1,000 |
| Supported by reversal of taxable temporary differences | (700) |
| Supported by tax planning strategy | (200) |
| **Unsupported amount** | **100** |

$$VA = 100 \times 25\% = 25$$

**Journal entry**

| Account | Debit | Credit |
| --- | --- | --- |
| Income tax expense (deferred) | 25 |  |
| Valuation allowance (contra deferred tax asset) |  | 25 |

**Output**

Net DTA recognized is $250 - 25 = 225$. The DTA is fully supported except for the 100 of deductions that exceed all objectively verifiable sources.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 290" width="700" height="290" role="img">
<title>Deductible Differences vs Supporting Sources, CU thousands (svg_diagram)</title>
<rect width="700" height="290" fill="#ffffff" />
<text x="350" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Deductible Differences vs Supporting Sources, CU thousands (svg_diagram)</text>
<text x="190" y="78" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">Deductible differences</text>
<text x="190" y="94" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">to be realized</text>
<rect x="200" y="62" width="400" height="40" fill="#7f7f7f" />
<text x="400" y="87" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">1,000</text>
<text x="190" y="158" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">Supporting sources</text>
<text x="190" y="174" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">and shortfall</text>
<rect x="200" y="142" width="280" height="40" fill="#1f77b4" />
<text x="340" y="167" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">700</text>
<rect x="480" y="142" width="80" height="40" fill="#2ca02c" />
<text x="520" y="167" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">200</text>
<rect x="560" y="142" width="40" height="40" fill="#d62728" />
<text x="580" y="167" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">100</text>
<line x1="200" y1="115" x2="200" y2="195" stroke="#444444" stroke-width="1" stroke-dasharray="3,3" />
<line x1="600" y1="115" x2="600" y2="195" stroke="#444444" stroke-width="1" stroke-dasharray="3,3" />
<rect x="150" y="232" width="14" height="14" fill="#1f77b4" />
<text x="170" y="244" font-family="Arial, sans-serif" font-size="12" fill="#222222">Taxable difference reversals</text>
<rect x="350" y="232" width="14" height="14" fill="#2ca02c" />
<text x="370" y="244" font-family="Arial, sans-serif" font-size="12" fill="#222222">Tax planning strategy</text>
<rect x="510" y="232" width="14" height="14" fill="#d62728" />
<text x="530" y="244" font-family="Arial, sans-serif" font-size="12" fill="#222222">Unsupported (VA basis)</text>
</svg>

---

### Worked Example B: NOL Carryforward with an Annual Percentage Limit

**Example**

An entity holds a federal NOL carryforward of 2,000,000 CU that arose after 2017 (indefinite life, deduction limited to 80% of taxable income before the NOL deduction). Tax rate 21%. Federal taxes only.

$$DTA_{\text{gross}} = 2{,}000{,}000 \times 21\% = 420{,}000$$

Management's objectively supportable projections of taxable income before the NOL deduction:

| Year | Taxable Income Before NOL | 80% Cap | NOL Used | Remaining NOL | Taxable Income After NOL | Cash Tax at 21% |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | 400,000 | 320,000 | 320,000 | 1,680,000 | 80,000 | 16,800 |
| 2 | 600,000 | 480,000 | 480,000 | 1,200,000 | 120,000 | 25,200 |
| 3 | 800,000 | 640,000 | 640,000 | 560,000 | 160,000 | 33,600 |
| 4 | 1,000,000 | 800,000 | 560,000 | 0 | 440,000 | 92,400 |

**Scenario 1: all four years of projections are supportable.** The NOL is fully used by Year 4, so no VA is required.

**Scenario 2: only Years 1 and 2 are supportable.** The entity has recent losses, and forecasts beyond Year 2 lack objective support.

$$\text{NOL supported} = 320{,}000 + 480{,}000 = 800{,}000$$



$$DTA_{\text{supported}} = 800{,}000 \times 21\% = 168{,}000$$



$$VA = 420{,}000 - 168{,}000 = 252{,}000$$

**Output**

Because the NOL is indefinite-lived, the limiting factor is the reliability of projections, not expiry. As Years 3 and 4 become supportable (through realized results or new contracts), the VA is reduced in those periods.

---

### Worked Example C: Valuation Allowance Release and Earnings Effect

**Example**

An entity carries a gross DTA of 800,000 CU with a full VA of 800,000 CU. After three years of profitability, cumulative pre-tax income is positive, the loss was attributable to identifiable non-recurring causes, and management has a signed multi-year backlog. At year end management concludes that 600,000 of the VA is no longer required. Rate 21%. Pre-tax income for the year is 1,000,000 CU. Assume tax expense before the release equals the statutory amount, with no other reconciling items.

**Journal entry**

| Account | Debit | Credit |
| --- | --- | --- |
| Valuation allowance (contra deferred tax asset) | 600,000 |  |
| Income tax expense (deferred) |  | 600,000 |

**Effect on the effective tax rate**

| Item | Amount (CU) |
| --- | --- |
| Pre-tax income | 1,000,000 |
| Tax at statutory rate ($1{,}000{,}000 \times 21\%$) | 210,000 |
| Change in valuation allowance | (600,000) |
| **Total income tax expense / (benefit)** | **(390,000)** |
| Net income | 1,390,000 |
| Net income without the release | 790,000 |

$$\text{ETR} = \frac{-390{,}000}{1{,}000{,}000} = -39.0\%$$

**Output**

The release increases net income by 600,000 CU with no cash effect. If it arises in an interim period it is recognized discretely in that period. Large releases are disclosed, and a reader assessing earnings quality should separate them from recurring operating results.

---

### Worked Example D: IFRS Partial Recognition

**Example**

An entity reports unused tax losses of 1,200,000 CU at a 25% rate (DTA potential = 300,000). It has a history of recent losses. It also has taxable temporary differences of 480,000 CU (DTL = 120,000), relating to the same authority and entity, reversing within the period the losses can be used. No convincing other evidence of future taxable profit exists.

| Item | Amount (CU) |
| --- | --- |
| Potential DTA on tax losses | 300,000 |
| DTA recognized, limited to taxable temporary differences | 120,000 |
| DTA not recognized | 180,000 |

The recognized DTA of 120,000 is offset against the DTL where IAS 12 offsetting criteria are met. The unused tax losses for which no DTA is recognized (the corresponding gross losses of 720,000 CU) are disclosed under IAS 12.81(e), along with any expiry date. When the entity later demonstrates probable future taxable profit, the additional DTA is recognized in profit or loss (IAS 12.37).

---

### Recent US Legislative Developments

Tax law changes frequently alter realizability by changing the amount, timing, or character of deductions and income.

- The One Big Beautiful Bill Act (OBBBA) was signed on July 4, 2025, which is treated as the enactment date under US GAAP. ASC 740-10-45-15 requires the effect of a change in tax laws or rates on deferred tax assets and liabilities to be recognized in the period that includes the enactment date. [bdo](https://arch-pre.bdo.com/One-big-beautiful-bill-income-tax-accounting3)[eisneramper](https://eisneramper.com/insights/tax/financial-statement-impacts-one-big-beautiful-bill-0725)
- Notable corporate provisions include restoration of 100% bonus depreciation, a new Section 174A that reinstates expensing of domestic research and experimental expenditures, and modifications to the Section 163(j) interest limitation. These can change the pattern and amount of deductible and taxable temporary differences and therefore the scheduling analysis [Inference: the size of the effect is entity-specific]. [bdo](https://arch.bdo.com/One-big-beautiful-bill-income-tax-accounting3)
- The reinstated EBITDA-based limit under Section 163(j) for tax years beginning after December 31, 2024 might require a reassessment of the realizability of disallowed interest carryforwards that were previously subject to a full valuation allowance. [bdo](https://www.bdo.com/insights/tax/one-big-beautiful-bill-act-implications-for-accounting-for-income-taxes)
- Changes to international provisions (for example, the regime on global intangible low-taxed income and base erosion rules) may affect whether entities consider those regimes in their realizability assessments.

**Key Points**

- A change in judgment about a VA that results from new legislation is recognized in the period of enactment.
- Re-scheduling of reversals is typically required where depreciation, research cost, or interest deduction timing changed.
- Where the law's transition rules allow elections, the elections made (or expected) should be consistent with the schedule used in the assessment.

---

### Presentation and Disclosure

| Requirement | US GAAP | IFRS |
| --- | --- | --- |
| Classification | Deferred taxes presented as non-current | Non-current |
| Offsetting | Same taxpayer and jurisdiction, legal right | Legal right to offset current taxes, same taxation authority |
| Gross amounts | Total deferred tax liabilities, total DTAs, total valuation allowance, and net change in total VA (ASC 740-10-50-2) | Amount of each type of temporary difference, unused loss, and credit (IAS 12.81) |
| Carryforwards | Amounts and expiry dates of operating loss and credit carryforwards (ASC 740-10-50-3) | Amounts and expiry dates of unrecognized deductible differences, losses, and credits |
| Evidence disclosure | Qualitative disclosure of positive and negative evidence is expected in practice for significant VAs | Where utilization depends on future profits beyond reversing taxable differences and the entity has a recent loss, disclose the DTA amount and the nature of supporting evidence (IAS 12.82) |
| Rate reconciliation | Required, including VA changes (enhanced categories under ASU 2023-09 with effective dates varying by entity type) | Required |
| SEC registrants | VA activity commonly reported in Schedule II (valuation and qualifying accounts) | Not applicable |

---

### IFRS and US GAAP Comparison

| Topic | IFRS (IAS 12) | US GAAP (ASC 740) |
| --- | --- | --- |
| Mechanism | Recognize DTA only to the extent probable | Recognize in full, reduce by VA |
| Threshold | "Probable" (undefined, commonly interpreted as more likely than not) | More likely than not (greater than 50%) |
| Sources considered | Taxable temporary differences, probable taxable profit, tax planning opportunities | Four defined sources including carryback |
| Recent loss history | Convincing other evidence required beyond taxable temporary differences (IAS 12.35) | Cumulative losses are significant negative evidence (no bright line) |
| Subsequent change | Recognize or de-recognize in profit or loss, or in OCI or equity if related | Increase or decrease VA with intraperiod allocation |
| Acquired DTA after measurement period | Profit or loss | Income tax expense |
| Unrecognized amounts | Disclosed (gross amounts) | VA presented as a contra-asset, with rollforward in practice |
| Discounting | Prohibited | Prohibited |

---

### Forensic Accounting Perspective

DTA realizability depends on management's forecasts and on judgments about tax law. This combination creates both honest estimation error and incentives for manipulation. A VA release can raise earnings without cash, and a VA build can create a reserve ("cookie jar") that is released later to meet targets.

#### Red Flags

| Indicator | Possible Explanation | Forensic Response |
| --- | --- | --- |
| VA release in a period where earnings would otherwise miss analyst or covenant targets | Earnings management through reserve release | Compare timing to consensus estimates, bonus thresholds, and covenant tests. Review the evidence relied on at the release date versus the prior quarter |
| Release despite persistent cumulative losses and reliance on forecasts alone | Overly optimistic projections | Back-test prior forecasts against actual results. Require objective evidence |
| Forecasts for DTA differ from those used for impairment, budgeting, or going concern | Inconsistent assumptions across estimates | Obtain all internal forecasts and reconcile |
| Large increase in VA in a year with otherwise strong earnings | Building reserves for later release (cookie jar) | Review rollforward, trigger events, and later releases |
| Tax planning strategy cited but never implemented, or not feasible | Strategy invented to justify no VA | Inspect board minutes, legal and valuation support, and market feasibility |
| Consolidated analysis used despite separate-entity filing | Improper aggregation | Map legal entities to tax filings and loss-sharing rules |
| Ignoring Section 382 or similar ownership-change limits after equity transactions | Overstated usable attributes | Obtain ownership analysis and limitation computations |
| Carryforward expiry schedule missing or inconsistent with tax returns | Unsupported use of expiring attributes | Agree schedule to filed returns and tax authority correspondence |
| Capital loss DTA supported by ordinary income forecasts | Character mismatch | Identify capital gain sources specifically |
| Effective tax rate swings driven by "other" or unexplained VA changes | Obscured earnings management | Analyze rate reconciliation line items over multiple periods |

#### Analytics

**Forecast accuracy ratio** (testing management's projection reliability):

$$FAR = \frac{\text{Actual taxable income}_{t}}{\text{Forecast taxable income}_{t}}$$

A ratio consistently well below 1 suggests that projections used to support the DTA are overstated. [Inference: no universal threshold exists, and interpretation depends on industry volatility.]

**Coverage ratio** (strength of objective support):

$$CR = \frac{\text{Taxable TD reversals} + \text{Carryback capacity} + \text{Qualifying planning strategies}}{\text{Deductible TD and carryforwards to be realized}}$$

A ratio below 1 indicates reliance on subjective forecasts for the remaining portion.

**Release-to-income ratio:**

$$RIR = \frac{\text{VA released to income}}{\text{Pre-tax income}}$$

A high ratio, especially in a period near a target, warrants deeper review.

#### Substantive Procedures

1. **Rebuild the schedule.** Recompute the reversal and utilization schedule by entity, jurisdiction, and character from source data, and agree to tax returns and tax authority notices.
2. **Test the tax base inputs.** Confirm tax bases and carryforward amounts to tax returns and workpapers, not only to accounting records.
3. **Back-test forecasts.** Compare forecasts used in prior periods with actual taxable income, and evaluate management's historical bias.
4. **Reconcile projections across estimates.** Compare the DTA forecast with impairment tests, budgets, lender presentations, and going concern analyses.
5. **Verify tax planning strategies.** Inspect board approvals, valuation reports, legal and tax advice, counterparty feasibility, and implementation costs. Confirm the strategy would be undertaken.
6. **Check timing of changes.** Examine VA movements and the evidence documented at each quarter end, particularly near thresholds and period end.
7. **Test the rollforward.** Reconcile opening to closing VA through expense, release, acquisitions, equity, rate changes, FX, and expiries.
8. **Re-scheduling after tax law changes.** Verify that new legislation was reflected in the period of enactment and that elections assumed are consistent with filings.
9. **Evaluate disclosure.** Compare qualitative disclosure of evidence with the evidence actually in the file.

---

### Practitioner Checklist

- [ ] Compile gross DTAs by taxable entity, jurisdiction, and character.
- [ ] Obtain carryforward amounts, expiry dates, and limitations (percentage limits, ownership change).
- [ ] Schedule reversals of existing temporary differences and use of carryforwards.
- [ ] Identify available carrybacks and verify they are permitted.
- [ ] Evaluate tax planning strategies against the prudent-and-feasible criteria and include implementation costs.
- [ ] Compute cumulative recent pre-tax income and adjust for non-recurring items.
- [ ] Document positive and negative evidence and weight each by objectivity.
- [ ] Ensure projections are consistent with impairment, budget, and going concern forecasts.
- [ ] Measure the VA (US GAAP) or the unrecognized portion (IFRS) and allocate changes properly.
- [ ] Reassess at every reporting date and after significant events or law changes.
- [ ] Complete the VA rollforward and required disclosures.

---

**Conclusion**

Recoverability assessment converts a DTA from an accounting entry into an expected future economic benefit. Under US GAAP the result is a valuation allowance and under IFRS it is partial or non-recognition, but both frameworks require evidence of future taxable income of the right type, in the right entity and jurisdiction, before the expiry of the attribute. Reversals of existing taxable differences, carrybacks, and qualifying tax planning strategies are the most objectively verifiable sources. Forecasts of future income carry less weight, particularly after recent losses. Because VA changes pass through income tax expense without cash effects, this area is a frequent target of earnings management, and forensic review should focus on consistency of projections, feasibility of strategies, timing of releases, and the integrity of tax base and carryforward data.

**Related Topics**

- Temporary Differences and Tax Bases
- Net Operating Losses and Tax Credit Carryforwards
- Section 382 Ownership Change Limitations
- Tax Planning Strategies and Their Feasibility
- Deferred Taxes in Business Combinations
- Uncertain Tax Positions (ASC 740-10 and IFRIC 23)
- Intraperiod Tax Allocation and Interim Tax Reporting
- Effective Tax Rate Reconciliation and Analysis
- Impact of Tax Law Changes on Deferred Taxes
- Earnings Management Through Tax Reserves and Valuation Allowances
- Forensic Examination of Income Tax Provisions