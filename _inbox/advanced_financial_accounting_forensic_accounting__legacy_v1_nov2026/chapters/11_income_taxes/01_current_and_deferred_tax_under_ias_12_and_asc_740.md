## Current and Deferred Tax


### Purpose and Scope

Income tax accounting reconciles two different measurement systems: financial reporting (IFRS or US GAAP) and tax law. IAS 12 *Income Taxes* (IASB) and ASC 740 *Income Taxes* (FASB) both use a **balance sheet liability method**. Each reporting period the entity:

1. Measures **current tax**, the tax payable or recoverable on the period's taxable profit under the tax return rules.
2. Measures **deferred tax**, the future tax consequences of differences between the carrying amount of assets and liabilities in the financial statements and their tax bases, plus unused tax losses and credits.
3. Presents the combined result as income tax expense or benefit, with the tax effect of items recognized outside profit or loss (OCI or equity) recorded with those items.

**Scope notes**

- Both standards apply to taxes based on taxable profit. Taxes that are not based on profit (for example payroll, property, value-added, or excise taxes) fall under other guidance.
- Uncertain tax treatments are governed by IFRIC 23 under IFRS and by the recognition and measurement model in ASC 740-10 under US GAAP.
- Investment tax credits and similar government assistance can fall under IAS 20 (IFRS) or be accounted for under ASC 740 (US GAAP), and the classification depends on the credit's design. ASC 740 permits either a deferral method or a flow-through method for investment tax credits as an accounting policy. [Inference: whether a particular refundable credit is an income tax or government assistance requires judgment on its terms.]
- Interim reporting follows IAS 34 and ASC 740-270.

**Key Points**

- Tax expense = current tax + deferred tax. Deferred tax is driven by **temporary differences**, not by permanent differences.
- Both frameworks measure deferred tax at rates expected to apply when the difference reverses, without discounting.
- The most consequential differences are: IAS 12 uses rates "enacted or substantively enacted" while ASC 740 uses **enacted** rates only; ASC 740 records deferred tax assets gross and reduces them with a valuation allowance, while IAS 12 recognizes assets only to the extent recovery is probable; and uncertain tax positions use different recognition and measurement models.

### Foundational Terminology

| Term | Meaning |
| --- | --- |
| **Accounting profit** | Profit or loss before tax, per the financial statements. |
| **Taxable profit (tax loss)** | Profit or loss for a period determined under the tax rules, on which income taxes are payable (recoverable). |
| **Current tax** | Income tax payable (recoverable) on taxable profit (tax loss) for the period, plus adjustments to prior-period current tax. |
| **Tax base (IAS 12) / tax basis (ASC 740)** | The amount attributed to an asset or liability for tax purposes. |
| **Temporary difference** | Difference between the carrying amount of an asset or liability and its tax base that will result in taxable or deductible amounts when the carrying amount is recovered or settled. |
| **Taxable temporary difference** | Will produce taxable amounts in future periods. Gives rise to a **deferred tax liability (DTL)**. |
| **Deductible temporary difference** | Will produce deductible amounts in future periods. Gives rise to a **deferred tax asset (DTA)**. |
| **Permanent (non-temporary) difference** | Item in accounting profit never included in, or never deducted from, taxable profit (for example fines, certain exempt income). It affects the effective tax rate but creates no deferred tax. |
| **Unused tax losses and credits** | Carryforwards that reduce future taxable profit or tax. They give rise to DTAs, subject to recoverability. |
| **Valuation allowance (ASC 740)** | A reduction of a DTA when it is more likely than not that some or all of it will not be realized. |
| **Effective tax rate (ETR)** | Income tax expense divided by pre-tax accounting profit. |

### Current Tax

**Computation**

$$\text{Taxable profit} = \text{Accounting profit} \pm \text{permanent differences} \pm \text{temporary difference movements}$$



$$\text{Current tax} = \text{Taxable profit} \times \text{current tax rate} - \text{credits}$$

- **Rates for current tax:** IAS 12 uses rates enacted or substantively enacted at the reporting date. ASC 740 uses enacted rates, and where graduated rates apply, the average rate expected to apply to the estimated annual taxable income.
- **Current tax recovery from a loss:** a benefit from a tax loss that can be carried back to recover current tax of a previous period is recognized as an asset (IAS 12) or as a receivable and benefit (ASC 740).
- **Unpaid current tax:** current tax for current and prior periods is recognized as a liability to the extent unpaid, and as an asset to the extent amounts paid exceed amounts due.
- **Prior-period adjustments:** differences between the estimate and the filed return, and audit settlements on certain positions, are recognized in the period identified. In the United States, these are often called return-to-provision adjustments.
- **Tax on items outside profit or loss:** current tax relating to items recognized in OCI or directly in equity is recognized in the same place.

### Deferred Tax: Mechanics

**Basic calculation**

$$\text{DTL} = \text{Taxable temporary difference} \times t_{\text{reversal}}$$



$$\text{DTA} = \text{Deductible temporary difference} \times t_{\text{reversal}}$$



$$\text{Deferred tax expense} = \Delta\text{DTL} - \Delta\text{DTA} \quad \text{(excluding items recorded outside profit or loss)}$$

**Tax base rules (IAS 12 wording)**

- **Asset:** the amount deductible against taxable economic benefits when the carrying amount is recovered. If those benefits are not taxable, the tax base equals the carrying amount.
- **Liability:** the carrying amount less any amount that will be deductible in future periods. For revenue received in advance, the tax base is the carrying amount less any amount of the revenue that will not be taxable in future.

**Common temporary differences**

| Item | Typical effect |
| --- | --- |
| **Accelerated tax depreciation** | Tax base below carrying amount: taxable temporary difference (DTL). |
| **Accrued expenses deductible when paid (warranties, bonuses, provisions)** | Carrying amount of liability exceeds tax base: deductible temporary difference (DTA). |
| **Revaluation or fair value gains not yet taxed** | Taxable temporary difference (DTL). |
| **Capitalized development costs deductible when incurred** | Taxable temporary difference (DTL). |
| **Unused tax losses and credits** | DTA, if recoverable. |
| **Inventory write-downs not yet deductible** | Deductible temporary difference (DTA). |
| **Lease liabilities and right-of-use assets** | Gross DTA and DTL depending on how the tax authority treats the lease (see the leases example). |
| **Fair value adjustments in a business combination without tax step-up** | Taxable temporary difference (DTL), adjusts goodwill. |
| **Pension liabilities** | Deductible temporary difference where deductions occur on payment. |
| **Unrealized intragroup profit in inventory** | Deductible temporary difference at the buyer's tax rate under IAS 12. |

```mermaid
flowchart TD
    A["Asset or liability at reporting date"] --> B["Compare carrying amount with tax base"]
    B --> C{"Difference?"}
    C -- "None" --> N["No deferred tax"]
    C -- "Yes" --> D{"Will it produce taxable or deductible amounts in future?"}
    D -- "Never (permanent)" --> P["Permanent difference: affects ETR only"]
    D -- "Taxable amounts" --> L{"Exception applies?"}
    D -- "Deductible amounts" --> S{"Recovery probable (IAS 12) or realizable (ASC 740)?"}
    L -- "No" --> DL["Recognize DTL at expected reversal rate"]
    L -- "Yes (e.g., goodwill, qualifying subsidiary investments)" --> NL["Do not recognize DTL"]
    S -- "Yes" --> DA["Recognize DTA"]
    S -- "No" --> UA["IAS 12: do not recognize. ASC 740: record gross DTA and valuation allowance"]
```

### Measurement of Deferred Tax

| Aspect | IAS 12 | ASC 740 |
| --- | --- | --- |
| **Rate** | Rates enacted or substantively enacted at the reporting date, expected to apply when the asset is realized or liability settled. | Enacted rates only, for the year(s) in which the difference is expected to reverse. |
| **Graduated rates** | Average rates expected to apply to taxable profit (or loss) in the periods of reversal. | Average graduated rate applicable to the amount of estimated annual taxable income in the periods in which the difference is expected to be realized or settled. |
| **Discounting** | Prohibited. | Prohibited. |
| **Manner of recovery** | Measurement reflects the tax consequences of the expected manner of recovery or settlement (for example use versus sale). | Measurement follows the manner of recovery assumed, consistent with the asset's expected use. [Inference: the practical results are often similar, but IAS 12 contains more explicit manner-of-recovery rules.] |
| **Investment property at fair value** | Rebuttable presumption that carrying amount will be recovered through sale. | No equivalent presumption. |
| **Change in tax rate or law** | Recognized in profit or loss unless it relates to items previously recognized outside profit or loss. | Effect recognized in income from continuing operations in the period that includes the enactment date, even when the original item was recorded in OCI. |
| **Review at each reporting date** | Carrying amount of DTA is reviewed and reduced to the extent that it is no longer probable that sufficient taxable profit will be available. | Valuation allowance is reassessed each period. |

**Effect of tax rate changes.** Under ASC 740, the date of enactment matters: legislation passed in a period after the balance sheet date but before issuance is a nonrecognized subsequent event that must be disclosed. Under IAS 12, substantive enactment, which depends on the legislative process in each jurisdiction, can come earlier than formal enactment.

**Stranded tax effects (US GAAP).** When a rate change is recorded in income but the original tax effect was recorded in accumulated OCI, a disproportionate tax effect remains in AOCI. ASU 2018-02 allowed a reclassification from AOCI to retained earnings for the effects of the 2017 US tax reform. [Inference: the standard does not provide a general rule for other rate changes, and the entity's accounting policy for releasing stranded amounts must be applied consistently.]

### Recognition of Deferred Tax Liabilities

**General rule.** Both frameworks recognize a DTL for all taxable temporary differences, with limited exceptions.

#### IAS 12 Exceptions

| Exception | Rule |
| --- | --- |
| **Initial recognition of goodwill** | No DTL for taxable temporary differences from the initial recognition of goodwill. DTLs for later differences that do not arise from initial recognition are recognized. |
| **Initial recognition of an asset or liability not in a business combination** | No deferred tax if the transaction affects neither accounting profit nor taxable profit at the time of the transaction. Since the 2021 amendment (effective 1 January 2023), the exemption does not apply to transactions that give rise to **equal** taxable and deductible temporary differences (for example leases and decommissioning obligations). |
| **Investments in subsidiaries, branches, associates and joint arrangements** | No DTL if the parent or investor controls the timing of reversal and it is probable the difference will not reverse in the foreseeable future. |

#### ASC 740 Exceptions

| Exception | Rule |
| --- | --- |
| **Nondeductible goodwill** | No deferred tax at initial recognition. For tax-deductible goodwill, a DTA or DTL arises from the excess of tax-deductible goodwill over book goodwill using specific rules. |
| **Initial recognition (not a business combination)** | No deferred tax for a temporary difference arising on initial recognition of an asset or liability in a transaction that is not a business combination and affects neither accounting nor taxable income. Where an asset is acquired and its tax basis differs from its cost in an asset acquisition, the **simultaneous equation method** adjusts the asset's carrying amount by the deferred tax. |
| **Outside basis differences (foreign subsidiaries and corporate joint ventures)** | No DTL if the investor has asserted that the undistributed earnings are indefinitely reinvested (permanently invested) outside the home country. Domestic subsidiaries generally require recognition unless tax-free recovery is available. |
| **Intra-entity transfers** | ASU 2016-16 requires recognition of income tax consequences of intra-entity transfers of assets other than inventory when the transfer occurs. For inventory, recognition of the seller's tax is deferred until the inventory is sold to a third party. |
| **Leveraged leases and certain other items** | Specific carve-outs under industry guidance. |

#### Outside Basis Differences

The tax difference between the parent's carrying amount of an investment and its tax base arises from retained earnings of the subsidiary, foreign exchange translation, or other factors.

**Example**

A foreign subsidiary has undistributed earnings of $2,000,000. A 10% withholding tax would apply to a dividend distribution, and no other tax would apply. The parent can control dividend timing.

**Output**

| Framework | Condition | Result |
| --- | --- | --- |
| IAS 12 | Parent controls timing and it is probable the difference will not reverse in the foreseeable future | No DTL |
| IAS 12 | Distribution is expected | DTL of $200,000 (10\% × $2,000,000) |
| ASC 740 | Earnings asserted indefinitely reinvested | No DTL, with disclosure of the type of difference and the unrecognized DTL amount if practicable |
| ASC 740 | Assertion not supportable | DTL of $200,000 |

Under both frameworks, a deferred tax **asset** on an investment difference (for example a deductible difference on a subsidiary) is recognized only if it is probable the difference will reverse in the foreseeable future and taxable profit will be available. [Inference: because the indefinite-reinvestment assertion is a management representation that depends on the entity's plans and liquidity, it is a point where judgment and bias can enter.]

### Recognition of Deferred Tax Assets

#### IAS 12

A DTA is recognized for deductible temporary differences, unused tax losses and unused tax credits **to the extent that it is probable that taxable profit will be available** against which they can be utilized. Sources of taxable profit:

- Reversal of existing taxable temporary differences relating to the same taxation authority and the same taxable entity, expected to reverse in the same period or in periods into which a loss can be carried.
- Taxable profit expected in future periods (excluding reversals).
- Tax planning opportunities that would create taxable profit in the appropriate period.

When an entity has a history of recent losses, a DTA from unused tax losses or credits is recognized only to the extent of existing taxable temporary differences or when there is **convincing other evidence** of sufficient future taxable profit. The carrying amount of DTAs is reviewed at each reporting date, and previously unrecognized DTAs are recognized when it becomes probable that they will be recovered.

#### ASC 740

The entity records a DTA for all deductible temporary differences and carryforwards, then reduces it by a **valuation allowance** if it is more likely than not (greater than 50% likelihood) that some portion or all will not be realized. The assessment considers all available positive and negative evidence, weighted by how objectively verifiable it is. The four sources of taxable income are:

1. Future reversals of existing taxable temporary differences.
2. Future taxable income exclusive of reversing temporary differences and carryforwards.
3. Taxable income in prior carryback years, if carryback is permitted.
4. Tax planning strategies that are prudent and feasible.

**Evidence examples**

| Negative evidence | Positive evidence |
| --- | --- |
| Cumulative losses in recent years (often a three-year look-back, a significant piece of objectively verifiable negative evidence) | Existing contracts or a firm sales backlog that will produce taxable income |
| History of operating loss or tax credit carryforwards expiring unused | Strong earnings history exclusive of the loss that created the DTA |
| Losses expected in early future years | Unrecognized appreciation in assets sufficient to generate taxable gains |
| Unsettled circumstances that could adversely affect future operations | Tax planning strategies |
| Carryforward period so brief it would limit realization |  |

**Example**

An entity has an unused tax loss of $400,000 and a 25\% rate, giving a DTA of $100,000. It also has taxable temporary differences of $240,000 that will reverse within the carryforward period, giving a DTL of $60,000. The entity has recent losses and no convincing forecast of other taxable profit.

**Output**

| Item | IAS 12 | ASC 740 |
| --- | --- | --- |
| Gross DTA | Not separately recognized above recoverable amount | $100,000 |
| Valuation allowance | Not applicable | ($40,000) |
| Recognized DTA | $60,000 (limited to reversing DTL) | $60,000 (net of allowance) |
| Net position after offsetting the $60,000 DTL | $0 | $0 |
| Unrecognized DTA disclosed | $40,000 | Reflected in the valuation allowance |

The net result is the same, but the presentation and disclosures differ. When forecasts improve, the entity recognizes the additional $40,000 as a tax benefit (IAS 12) or releases the valuation allowance as a tax benefit (ASC 740). [Inference: in jurisdictions where loss usage is limited (for example a percentage-of-taxable-income cap), the amount realizable from reversing DTLs is lower, so the allowance would be larger.]

```mermaid
flowchart TD
    A["Deductible temporary difference or carryforward"] --> B{"Existing taxable temporary differences reverse in suitable periods and jurisdiction?"}
    B -- "Yes, sufficient" --> R["Realizable to that extent"]
    B -- "Partly or no" --> C{"Forecast future taxable profit supportable with objective evidence?"}
    C -- "Yes" --> R
    C -- "No or weak" --> D{"Carryback or prudent, feasible tax planning strategy available?"}
    D -- "Yes" --> R
    D -- "No" --> U["Not realizable"]
    R --> E["IAS 12: recognize DTA to the realizable amount. ASC 740: DTA less valuation allowance"]
    U --> E
```

### Recognition of Tax Expense and Where It Is Presented

**Allocation of tax**

- **Profit or loss:** the default location of current and deferred tax.
- **OCI:** tax on items recognized in OCI (for example fair value changes on certain investments, cash flow hedge effects, foreign currency translation of foreign operations, remeasurements of defined benefit plans) is recognized in OCI.
- **Equity:** tax on items recognized directly in equity (for example certain equity transaction costs and some share-based payment effects) is recognized in equity.
- **Business combinations:** deferred tax arising from fair value adjustments adjusts goodwill.

**ASC 740 intraperiod allocation.** Total tax is allocated among continuing operations, discontinued operations, OCI, and items recorded directly in equity. Tax on continuing operations is computed as the amount for continuing operations plus (or minus) the effect of other items, with specific exceptions. [Inference: the allocation approach differs from the IAS 12 principle that tax follows the underlying item, and can produce different amounts in continuing operations, particularly when there is a loss from continuing operations and a gain in OCI.]

**Balance sheet classification**

- **IFRS:** deferred tax assets and liabilities are not classified as current (IAS 1).
- **US GAAP:** all deferred tax assets and liabilities are classified as noncurrent (ASU 2015-17).

**Offsetting**

| Framework | Criteria for offsetting current tax | Criteria for offsetting deferred tax |
| --- | --- | --- |
| IAS 12 | Legally enforceable right to set off, and intention to settle net or realize and settle simultaneously. | Legally enforceable right to set off current tax assets against current tax liabilities, and the balances relate to income taxes levied by the same authority on the same taxable entity, or different entities that intend to settle net or simultaneously. |
| ASC 740 | Same taxpaying component and same jurisdiction. | Offset deferred taxes of a tax-paying component within a jurisdiction. Do not offset amounts of different tax-paying components or different jurisdictions. |

### Worked Example: Current and Deferred Tax Computation

**Example**

An entity with a 25% tax rate reports accounting profit before tax of $1,000,000. During the year:

- Tax depreciation exceeds book depreciation by $120,000 (taxable temporary difference arises).
- A warranty provision of $50,000 was accrued, deductible for tax only when paid (deductible temporary difference arises).
- Fines of $30,000 were expensed and are not deductible (permanent difference).
- Interest income of $20,000 is exempt from tax (permanent difference).

**Output**

| Step | Calculation | Amount |
| --- | --- | --- |
| Taxable profit | $1,000,000 − $120,000 + $50,000 + $30,000 − $20,000 | $940,000 |
| Current tax | $940,000 × 25\% | $235,000 |
| DTL on depreciation | $120,000 × 25\% | $30,000 |
| DTA on warranty | $50,000 × 25\% | $12,500 |
| Deferred tax expense | $30,000 − $12,500 | $17,500 |
| **Total income tax expense** | $235,000 + $17,500 | **$252,500** |
| Effective tax rate | $252,500 / $1,000,000 | 25.25% |

**Journal entry**



```
Dr  Income tax expense               252,500
Dr  Deferred tax asset                12,500
    Cr  Current tax payable                    235,000
    Cr  Deferred tax liability                  30,000
```

**Rate reconciliation**

| Item | Amount |
| --- | --- |
| Accounting profit × statutory rate ($1,000,000 × 25\%) | $250,000 |
| Add: tax effect of non-deductible fines ($30,000 × 25\%) | $7,500 |
| Less: tax effect of exempt interest ($20,000 × 25\%) | ($5,000) |
| **Reported tax expense** | **$252,500** |

Only permanent differences appear as reconciling items. The temporary differences change the split between current and deferred tax but not the total, as long as the tax rate stays at 25%.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 220" width="640" height="220" role="img">
<title>Composition of Income Tax Expense (svg_diagram)</title>
<rect width="640" height="220" fill="#ffffff" />
<text x="320" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Composition of Income Tax Expense (svg_diagram)</text>
<rect x="70" y="70" width="465" height="50" fill="#2b6cb0" />
<rect x="535" y="70" width="35" height="50" fill="#dd6b20" />
<text x="302" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#ffffff">Current tax 235,000 (93.1%)</text>
<text x="552" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Deferred</text>
<text x="552" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">17,500 (6.9%)</text>
<line x1="70" y1="150" x2="570" y2="150" stroke="#444444" stroke-width="1.5" />
<text x="320" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Total tax expense 252,500 = DTL increase 30,000 less DTA increase 12,500, plus current tax 235,000</text>
<text x="320" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Effective rate 25.25% on pre-tax profit of 1,000,000</text>
</svg>

### Worked Example: Change in Tax Rate

**Example**

Using the balances above, the government enacts a reduction in the rate from 25% to 21%, applicable to the periods when both differences reverse.

**Output**

| Balance | Before (25%) | After (21%) | Effect in profit or loss |
| --- | --- | --- | --- |
| DTL on depreciation ($120,000) | $30,000 | $25,200 | Benefit of $4,800 |
| DTA on warranty ($50,000) | $12,500 | $10,500 | Charge of $2,000 |
| **Net** |  |  | **Net benefit of $2,800** |

Both frameworks record the remeasurement in profit or loss (unless the underlying item was recognized outside profit or loss under IAS 12). ASC 740 records the effect in continuing operations in the period of enactment regardless of where the original tax effect was recorded. A rate reduction **lowers** both DTLs and DTAs, so entities with net DTAs record a charge and entities with net DTLs record a benefit. [Inference: a large net DTA balance therefore exposes the entity to earnings volatility whenever future rates are expected to drop.]

### Business Combinations

**Acquired deferred taxes**

- The acquirer recognizes deferred taxes for temporary differences between the fair values assigned to acquired assets and liabilities and their tax bases, using the applicable tax rates (IFRS 3 with IAS 12, and ASC 805 with ASC 740).
- Deferred tax effects increase or decrease **goodwill**, because they change the net identifiable assets.
- No deferred tax is recognized on goodwill itself at initial recognition (IAS 12 exception, and ASC 740 for non-deductible goodwill).

**Example**

An acquirer pays $5,000,000 for a business. The fair value of identifiable net assets before deferred tax is $4,000,000, including an intangible asset of $1,000,000 with a zero tax base (no tax step-up). The tax rate is 25%.

**Output**

| Item | Amount |
| --- | --- |
| DTL on intangible ($1,000,000 × 25\%) | $250,000 |
| Identifiable net assets after deferred tax ($4,000,000 − $250,000) | $3,750,000 |
| Goodwill ($5,000,000 − $3,750,000) | $1,250,000 |
| Goodwill without recognizing the DTL | $1,000,000 |

The DTL increases goodwill by $250,000. No further DTL is recorded on goodwill.

**Other business combination rules**

- **Change in the acquirer's own DTA:** if the acquisition makes it probable that the acquirer's previously unrecognized DTAs can be recovered (IAS 12) or changes its valuation allowance (ASC 740), the benefit is recognized in profit or loss, not in goodwill.
- **Acquired DTAs recognized after the acquisition date:** during the measurement period, if the change results from new information about facts at the acquisition date, goodwill is adjusted. Otherwise the benefit goes to profit or loss. Under ASC 805, changes in an acquired valuation allowance after the measurement period are recognized in income tax expense.

### Share-Based Payments (Brief Refresher)

A share-based payment award is an equity or cash award linked to the entity's shares, with compensation cost recognized over the vesting period. The tax deduction often depends on intrinsic value at exercise and can differ from book expense.

- **IAS 12:** the DTA is based on the estimated future tax deduction (typically intrinsic value at the reporting date) for services rendered to date. If the estimated deduction exceeds the cumulative remuneration expense, the tax effect of the excess is recognized in equity, and otherwise in profit or loss.
- **ASC 740 and ASC 718:** the DTA is based on cumulative recognized compensation cost. Excess tax benefits and deficiencies on settlement are recognized in income tax expense (ASU 2016-09), and are treated as discrete items in interim periods.

### Uncertain Tax Positions

#### IFRIC 23 (IFRS)

IFRIC 23 applies where there is uncertainty over whether the tax authority will accept a tax treatment.

1. **Assumption of examination:** the entity assumes the tax authority will examine the treatment and has full knowledge of all related information. Detection risk is not considered.
2. **Probable acceptance:** the entity assesses whether it is probable (more likely than not) that the authority will accept the treatment. If so, the entity measures tax consistently with its filing.
3. **If acceptance is not probable:** the entity reflects the effect of uncertainty using either the **most likely amount** or the **expected value** (probability-weighted), whichever method better predicts the resolution.
4. **Reassessment:** judgments and estimates are updated when facts change (for example new information, a ruling, or expiry of an authority's right to examine).
5. **Unit of account:** the entity decides whether to consider each treatment separately or together with others, according to which approach better predicts resolution.

#### ASC 740-10 (US GAAP)

1. **Recognition step:** a tax position is recognized only if it is more likely than not that it will be sustained on examination, including resolution of any appeals or litigation, based on its technical merits.
2. **Measurement step:** the position is measured at the **largest amount of benefit that is greater than 50% likely** to be realized on settlement with a taxing authority that has full knowledge of all relevant information.
3. **Derecognition and changes:** recognized, derecognized, and remeasured in the period in which the judgment changes (for example on settlement, lapse of the statute of limitations, or new information).
4. **Interest and penalties:** the entity elects a policy to classify them in income tax expense or in another line, and discloses the policy.
5. **Presentation:** a liability for unrecognized tax benefits (UTBs) is generally presented as a liability, or as a reduction of a DTA to the extent a carryforward is available to absorb the position.

**Example**

An entity deducted an item that produces a tax benefit of $250,000 ($1,000,000 × 25%). Management assesses these outcomes on examination:

| Outcome (benefit sustained) | Probability |
| --- | --- |
| 100% | 40% |
| 75% | 30% |
| 50% | 20% |
| 0% | 10% |

**Output**

| Framework and method | Calculation | Benefit recognized | Liability or provision |
| --- | --- | --- | --- |
| ASC 740 (largest amount more than 50% likely) | Cumulative probability from the largest outcome: 100% → 40%, 75% → 70% (above 50%) | 75% × $250,000 = $187,500 | $62,500 |
| IFRIC 23 (expected value) | 0.40 × 250,000 + 0.30 × 187,500 + 0.20 × 125,000 + 0.10 × 0 | $181,250 | $68,750 |
| IFRIC 23 (most likely amount) | Single most likely outcome is 100% (40%) | $250,000 | $0 |

Under IFRIC 23 the entity chooses the method that better predicts resolution, so a distribution with several outcomes usually supports expected value, whereas a binary outcome (accept or reject) usually supports the most likely amount. The most likely amount method gives no provision here even though 60% of outcomes involve some reduction, which shows why method selection must be justified and documented. [Inference: the choice of method is a point where judgment affects the result, and consistent application and support for the probabilities are important.]

### Interim Reporting

| Aspect | IAS 34 | ASC 740-270 |
| --- | --- | --- |
| **Basic approach** | Apply the estimated **average annual effective tax rate** expected for the full year to interim pre-tax profit. | Apply the **estimated annual effective tax rate (AETR)** to year-to-date ordinary income. |
| **Tax law changes** | Reflected when enacted or substantively enacted. | Recognized in the interim period of enactment. Effects on deferred balances are discrete, and effects on current-year taxes flow through the AETR. |
| **Discrete items** | Items that are unusual or specific to the period are generally recognized when they occur. | Significant unusual or infrequently occurring items, discontinued operations, and changes in judgment about prior-year positions are generally recognized discretely. |
| **Loss in a quarter** | Same average annual rate approach, with recognition of DTA limited by probability. | Tax benefit recognized to the extent realizable at the AETR or through carryback, with specific limits when losses are expected. |

**Example**

Q1 pre-tax income is $300,000. Expected full-year ordinary income is $1,200,000, and expected full-year tax is $312,000. A discrete excess tax benefit from share-based payments of $10,000 occurs in Q1.

**Output**

| Step | Calculation | Amount |
| --- | --- | --- |
| Annual effective tax rate | $312,000 / $1,200,000 | 26.0% |
| Q1 tax at AETR | $300,000 × 26.0\% | $78,000 |
| Discrete benefit |  | ($10,000) |
| **Q1 tax expense** |  | **$68,000** |
| Q1 reported effective tax rate | $68,000 / $300,000 | 22.67% |

### Leases: Gross Deferred Taxes on a Single Transaction

The 2021 IAS 12 amendment (effective 2023) clarified that the initial recognition exemption does not apply to transactions, such as leases and decommissioning obligations, that give rise to equal taxable and deductible temporary differences.

**Example**

A lessee recognizes a right-of-use asset and a lease liability of $1,000,000 at commencement. In the jurisdiction, lease payments are deductible when paid, so both the asset and the liability have a zero tax base. The rate is 25%.

**Output**

| Item | Temporary difference | Deferred tax |
| --- | --- | --- |
| Right-of-use asset (carrying amount $1,000,000, tax base $0) | Taxable | DTL $250,000 |
| Lease liability (carrying amount $1,000,000, tax base $0) | Deductible | DTA $250,000 |
| Net effect at commencement |  | Nil in profit or loss |

Gross DTA and DTL are recognized and typically offset when the criteria are met. Subsequent differences in the pattern of depreciation plus interest versus payments move the balances in profit or loss. [Inference: US GAAP practice for leases reaches a similar gross presentation, though its basis is the application of ASC 740 to the ASC 842 balances rather than an IAS 12-style amendment.]

### Pillar Two Global Minimum Tax

The OECD Pillar Two model rules impose a minimum effective tax rate of 15% on large multinational groups, through income inclusion and undertaxed profits rules and domestic minimum top-up taxes.

**IAS 12 (May 2023 amendments)**

- A **mandatory, temporary exception** applies: entities must not recognize or disclose deferred tax assets and liabilities related to Pillar Two income taxes.
- Entities must disclose that they have applied the exception. This requirement applied immediately and retrospectively.
- Targeted disclosures help users understand exposure to Pillar Two income taxes, with requirements for annual periods beginning on or after 1 January 2023 (not needed for interim periods ending on or before 31 December 2023). [Unverified: the sources reviewed did not describe the full content of the targeted disclosures, which include separate disclosure of current tax expense related to Pillar Two and qualitative and quantitative information on exposure before the legislation is effective. Consult the amendments for exact wording.]
- The sources reviewed do not mention an expiry date for the exception.

**ASC 740**

- FASB staff indicated that the GloBE minimum tax is an alternative minimum tax under ASC 740, a separate but parallel tax system. Deferred tax assets and liabilities are not recognized or adjusted for the estimated future effects of the minimum tax.
- [Inference: practice generally records top-up taxes as current tax in the period they are incurred, and the effect on the annual effective tax rate is considered in interim periods. The sources reviewed did not state the timing of recognition.]

**Recent developments (verify before use)**

According to a Q3 2026 industry summary, the OECD issued administrative guidance on September 11, 2026, including an updated GloBE Information Return that reflects the January 2026 "side-by-side" package. The guidance indicates that taxes that apply only because of an income inclusion rule or undertaxed profits rule generally are not covered taxes. Individual jurisdictions are legislating differently (for example, a Netherlands bill dated September 15, 2026 would implement side-by-side safe harbors by switching off the IIR and UTPR while keeping the domestic minimum top-up tax). [Unverified: legislative outcomes and local details are changing, and exposure must be assessed jurisdiction by jurisdiction.]

### Other Recent Developments

| Development | Status and effect |
| --- | --- |
| **ASU 2023-09 (US GAAP income tax disclosures)** | For public business entities, effective for annual periods beginning after 15 December 2024, which means calendar-year entities provide the new disclosures in their 31 December 2025 financial statements. A Q3 2026 summary describes adoption as upcoming for private companies. Public entities present a tabular rate reconciliation in amounts and percentages using specified categories (domestic federal tax credits, nontaxable or nondeductible items, cross-border tax laws, tax law changes, valuation allowance changes, other), domestic state taxes, foreign tax effects by country when material, and changes in unrecognized tax benefits. Reconciling items at or above 5% of expected tax are disaggregated. Income taxes paid, net of refunds, are disclosed by federal, state and foreign amounts, with individual jurisdictions at or above 5% of the total shown separately. Pretax income and tax expense are disaggregated between domestic and foreign. |
| **US tax act enacted July 4, 2025 (OBBBA)** | Under ASC 740, effects are recognized in the period that includes the enactment date. Effects on current-year taxes flow through the annual effective tax rate, effects on existing deferred balances are discrete, and retroactive provisions create catch-up effects. Provisions that affect deferred taxes include restored 100% bonus depreciation, reinstated expensing of domestic research costs (Section 174A), a return to an EBITDA-based Section 163(j) limit, and changes to the international provisions (FDII and GILTI). Public entities show the effect of the law separately in the rate reconciliation. State conformity differs and is recorded when states act. |
| **Further OBBBA guidance in 2026** | A Q3 2026 summary reports that four sets of proposed international regulations were issued in August and September 2026 (covering Section 987, FDDEI dispositions, controlled foreign corporation pro rata share, and expense allocation for the Section 951A foreign tax credit and FDDEI). The summary says these could change projected FDDEI, Section 250 deductions and foreign tax credit utilization, and so the annual effective tax rate. [Unverified: proposed regulations are not final, and their effect on provisions depends on each entity's facts.] |
| **IASB project on non-income taxes (IFRS 18 amendments)** | In September 2026 the IASB tentatively discussed requiring government charges that act as a direct substitute for income taxes to be presented in the income taxes category under IFRS 18, with an exposure draft expected in the fourth quarter of 2026. The sources reviewed describe this as a proposal under discussion. [Unverified: final wording and timing are not set.] |

### Disclosure Requirements

**IAS 12**

- Major components of tax expense (income), including current tax, adjustments to prior periods, deferred tax from temporary differences, changes in tax rates, and write-downs or reversals of DTAs.
- Aggregate current and deferred tax charged or credited directly to equity, and tax relating to each component of OCI.
- A numerical reconciliation of tax expense to accounting profit multiplied by the applicable rate (or of average effective rate to applicable rate), and an explanation of changes in the applicable rate.
- Amount of deductible temporary differences, unused tax losses and unused credits for which no DTA is recognized, with expiry dates.
- Aggregate temporary differences on investments in subsidiaries, branches, associates and joint arrangements for which no DTL is recognized.
- Amount of DTAs and DTLs recognized, and the amount of deferred tax income or expense, for each type of temporary difference.
- Nature of evidence supporting a DTA when the entity has suffered a recent loss and the DTA depends on future profit in excess of reversing taxable temporary differences.
- Pillar Two exception disclosures.

**ASC 740**

- Components of income tax expense (current and deferred, split among federal, state and foreign), the components of pre-tax income domestic and foreign, and the net change in the valuation allowance.
- Deferred tax assets and liabilities by type of temporary difference and carryforward, with valuation allowance.
- Tax rate reconciliation (public entities), with the enhanced categories under ASU 2023-09.
- Amounts and expiration dates of operating loss and tax credit carryforwards.
- Unrecognized tax benefit tabular rollforward (public entities), the amount that would affect the effective tax rate, the policy for interest and penalties and related amounts, years open to examination, and reasonably possible changes within 12 months.
- Unrecognized DTL on outside basis differences, or a statement that determination is not practicable, with a description of the temporary differences.
- Income taxes paid by jurisdiction (under ASU 2023-09).
- Effect of tax law changes on deferred balances (for example under ASC 740-10-50-9(g)).

### IFRS and US GAAP Comparison

| Area | IAS 12 | ASC 740 |
| --- | --- | --- |
| **Method** | Balance sheet liability method. | Balance sheet liability method. |
| **Tax rate** | Enacted or substantively enacted. | Enacted only. |
| **DTA recognition** | Recognized only to the extent that recovery is probable. | Recognize gross, reduce by valuation allowance if more likely than not not realized. |
| **Balance sheet classification** | Not current (IAS 1). | All noncurrent (ASU 2015-17). |
| **Initial recognition exception** | Does not apply where equal taxable and deductible differences arise (2021 amendment). | Applies to non-business-combination transactions affecting neither accounting nor taxable income. Simultaneous equation method for asset acquisitions. |
| **Outside basis differences** | No DTL if parent controls timing and reversal is not probable in the foreseeable future. | No DTL for foreign subsidiaries asserted as indefinitely reinvested. Special rules for domestic subsidiaries. |
| **Intra-entity transfers** | Deferred tax recognized on buyer's temporary difference at buyer's rate. | Recognize tax on non-inventory transfers when they occur. Defer tax on inventory transfers until sold outside the group. |
| **Uncertain tax positions** | IFRIC 23: probable acceptance, then most likely amount or expected value. | Two-step: more-likely-than-not recognition, then largest amount more than 50% likely. |
| **Tax on equity-based pay** | Estimated future deduction, excess to equity. | Cumulative cost basis, excess benefits and deficiencies to tax expense. |
| **Rate change recognition** | In profit or loss unless item was outside profit or loss. | In continuing operations in the period of enactment. |
| **Interim approach** | Average annual effective rate. | AETR, with discrete items. |
| **Minimum tax (Pillar Two)** | Mandatory temporary exception from deferred tax. | Treated as alternative minimum tax. No deferred taxes for expected future top-up tax. |
| **Disclosure** | Reconciliation, unrecognized DTAs, outside differences. | Reconciliation with ASU 2023-09 categories, UTB rollforward, taxes paid by jurisdiction. |

### Forensic Accounting Perspective

Income tax accounting offers management unusual latitude. Estimates (valuation allowances, uncertain tax position reserves, indefinite reinvestment assertions) are large, subjective, and difficult for outsiders to test, and the tax line is the last item before net income. Researchers have studied book-tax differences and deferred tax expense as signals of earnings management and earnings quality (for example work by Mills, Phillips, Pincus and Rego, and Hanlon). [Unverified: specific findings differ by sample and period, and they are indicators, not proof.]

**Common manipulation and error patterns**

- **Valuation allowance "cookie jar."** Recording a large valuation allowance in a bad year and releasing it in later years to meet earnings targets, or releasing it without a sustained change in objective evidence.
- **Delayed or accelerated allowance.** Failing to record an allowance when cumulative losses exist, or relying on optimistic forecasts that are inconsistent with budgets and results.
- **Uncertain tax position reserves.** Under-reserving aggressive positions, or releasing reserves on the lapse of the statute of limitations or other triggers at convenient times. Roll-forward additions and reductions can show reserve "cushions."
- **Indefinite reinvestment assertions.** Asserting permanent reinvestment of foreign earnings to avoid a DTL while the parent has liquidity needs or repatriates cash, or while the amount of foreign cash and debt in the home country suggests otherwise.
- **Interim effective tax rate manipulation.** Changing the estimated annual rate to smooth quarterly earnings, concentrating adjustments in the fourth quarter, or misclassifying items as discrete.
- **Return-to-provision adjustments.** Recurring large favorable true-ups that suggest conservative estimates in prior years were used as reserves.
- **Tax rate and law change timing.** Recording effects of legislation in the wrong period (for example before enactment under US GAAP), or recording the effect in the wrong line.
- **Intraperiod allocation and OCI.** Misallocating tax between continuing operations, discontinued operations and OCI to improve continuing operations.
- **Business combination accounting.** Failing to record deferred taxes on fair value adjustments (understating goodwill and overstating subsequent income), or releasing acquired allowances to income.
- **Classification and disclosure.** Understating income taxes paid or disaggregation errors, "other" lines in the rate reconciliation that hide unusual items, and incomplete disclosures of unrecognized tax benefits.
- **Aggressive structures.** Transfer pricing, hybrid arrangements, and offshore structures that shift profit to low-tax jurisdictions without economic substance, affecting both current tax and the UTP analysis.
- **Pillar Two and law change exposures.** Failure to assess minimum tax exposure, or misapplication of the IAS 12 exception or ASC 740 treatment.

**Forensic analytics and red flags**

| Analytic | What to look for |
| --- | --- |
| **ETR trend and peer comparison** | ETR well below peers or the statutory rate without explained structural reasons, or unusual quarter-to-quarter volatility. |
| **Cash taxes paid versus expense** | Persistent large gap (expense above cash taxes) that is not explained by identifiable deferred items. |
| **Book-tax gap** | Large and growing differences between book income and taxable income. In the United States, corporations with assets of $10 million or more reconcile book income to taxable income on Schedule M-3 of the return, and some must file Schedule UTP for uncertain positions. These may be available to authorized examiners. [Inference: availability of these schedules depends on the entity's cooperation and legal privileges, and they are not generally public.] |
| **Deferred tax expense share** | Large deferred tax expense relative to total tax, particularly if concentrated in a loss-limiting or earnings-target year. |
| **Valuation allowance movements** | Releases coinciding with just-meeting earnings, without a supporting change in cumulative income evidence. |
| **UTB rollforward** | Pattern of reductions for statute lapses or settlements that reduce tax expense in periods where earnings targets are close. |
| **Rate reconciliation lines** | Rising "other" and unexplained items, and reconciling items that offset one another. |
| **Q4 effective rate swings** | Q4 rate far from the first three quarters, suggesting year-end true-up. |
| **Foreign cash and indefinite reinvestment** | Growing offshore cash and unrecognized DTL while domestic debt rises, or contradictory capital allocation statements. |
| **Return-to-provision pattern** | Recurring favorable adjustments in the same direction. |
| **Tax disclosures versus footnotes elsewhere** | Inconsistency between segment, geographic profit, and tax disclosures. |

**Forensic procedures**

1. **Obtain the tax provision workpapers**, the return-to-provision reconciliation, the deferred tax roll-forward by jurisdiction, and the UTB analysis, and reconcile to the ledger and disclosures.
2. **Recompute current and deferred tax** for material items, and verify tax bases and rates against statutes and enacted legislation (including whether a rate used was enacted or substantively enacted and the correct date).
3. **Test valuation allowance and DTA recoverability:** compare forecasts used with budgets, board materials, actual results, and the entity's history of forecast accuracy. Check the weighting of positive and negative evidence and the consistency with goodwill impairment and going-concern assumptions.
4. **Review uncertain tax positions:** the population of positions, probability and measurement assumptions, advice received, correspondence with tax authorities, settlements, and statute-of-limitations expirations.
5. **Test indefinite reinvestment assertions** against cash needs, intercompany loans, repatriation history, board minutes, and liquidity forecasts.
6. **Analyze interim periods:** the estimated annual rate by quarter, discrete items recognized, and Q4 true-ups.
7. **Reconcile cash taxes paid** (and, for US GAAP, the ASU 2023-09 jurisdictional disclosure) to the tax payable and the cash flow statement.
8. **Compare the rate reconciliation** to the underlying structure, entity-level profit, and transfer pricing documentation.
9. **Examine business combination accounting:** whether deferred taxes were recorded on fair value adjustments and whether subsequent allowance changes were recorded in the right place.
10. **Assess law change accounting:** the date of enactment, the effect on deferred balances, the disclosure of the effect, and consistency of the annual rate estimate.
11. **Evaluate control environment:** who prepares and reviews the provision, use of outside advisors, tax department incentives (for example bonuses tied to the effective tax rate), and any restatements or material weaknesses over income taxes.

**Example (script for a simple rate reconciliation and ETR check)**

```python
t = 0.25
pbt = 1_000_000
temp_diff_dtl = 120_000
temp_diff_dta = 50_000
fines = 30_000
exempt = 20_000

taxable = pbt - temp_diff_dtl + temp_diff_dta + fines - exempt
current = taxable * t
deferred = temp_diff_dtl * t - temp_diff_dta * t
total = current + deferred

recon = pbt * t + fines * t - exempt * t
print(taxable, current, deferred, total, round(total / pbt * 100, 2), recon == total)
```

**Output**



```
940000 235000.0 17500.0 252500.0 25.25 True
```

**Example (script for uncertain tax position measurement)**

```python
benefit = 1_000_000 * 0.25
outcomes = [(1.00, 0.40), (0.75, 0.30), (0.50, 0.20), (0.00, 0.10)]

cum = 0.0
asc = None
for frac, p in outcomes:
    cum += p
    if asc is None and cum > 0.5:
        asc = frac

ev = sum(f * p for f, p in outcomes) * benefit
print(benefit * asc, benefit - benefit * asc, ev, benefit - ev)
```

**Output**



```
187500.0 62500.0 181250.0 68750.0
```

### Practical Implementation Checklist

1. **Identify the jurisdictions and taxable entities,** with tax rates, loss limits, and carryforward periods for each.
2. **Compute current tax** from the return basis, including prior-period adjustments and tax credits.
3. **Build the temporary difference schedule** by asset and liability line, comparing carrying amount with tax base.
4. **Identify exceptions** (goodwill, initial recognition, outside basis differences, intra-entity transfers) and document the basis for applying them.
5. **Measure deferred tax** at enacted (US GAAP) or enacted or substantively enacted (IFRS) rates expected on reversal, with scheduling of reversals where rates differ.
6. **Assess DTA recoverability:** IAS 12 probability of taxable profit, or ASC 740 valuation allowance with all four sources of income and evidence weighting. Document forecasts and tax planning strategies.
7. **Assess uncertain positions:** unit of account, probability, measurement method, and interest and penalties policy.
8. **Allocate tax** to profit or loss, OCI, equity, or business combination accounting, and perform intraperiod allocation (US GAAP).
9. **Apply interim rules:** estimated annual rate, discrete items, and effect of enacted law changes.
10. **Assess new legislation:** recognize in the period of enactment (US GAAP), assess Pillar Two exposure and the IAS 12 exception or US GAAP treatment, and monitor jurisdictional developments.
11. **Prepare disclosures,** including the ASU 2023-09 enhancements for entities in scope, and reconcile to the ledger and cash flows.
12. **Review and challenge:** independent review of key judgments (valuation allowance, uncertain positions, indefinite reinvestment) and an annual comparison of estimates to outcomes.

**Conclusion**

Current tax measures what is payable under the tax return rules, and deferred tax measures the future tax consequences of differences between book and tax values. Both IAS 12 and ASC 740 apply a balance sheet liability method with the same core mechanics, and the main practical differences lie in rate enactment criteria, the handling of DTA recoverability (probable recovery versus a valuation allowance), the treatment of uncertain tax positions, initial-recognition and outside-basis exceptions, and disclosure. Because valuation allowances, uncertain tax position reserves, indefinite reinvestment assertions and annual rate estimates all rest on judgment, they are the usual focus of forensic review. Legislative change is active, with the 2025 US tax act, Pillar Two side-by-side developments, and the ASU 2023-09 disclosure changes all affecting current provisions.

**Sources**

- [ASC 740: Q3 2026 provision considerations (RSM)](https://rsmus.com/insights/services/business-tax/asc-740-q3-2026-provision-considerations.html)
- [One Big Beautiful Bill Act: Implications for Accounting for Income Taxes (BDO)](https://www.bdo.com/insights/tax/one-big-beautiful-bill-act-implications-for-accounting-for-income-taxes)
- [Hot Topic: Income tax disclosures, ASU 2023-09 (KPMG)](https://kpmg.com/kpmg-us/content/dam/kpmg/frv/pdf/2025/hot-topic-income-tax-discl-asu-2023-09.pdf)
- [IASB issues amendments to IAS 12 (BDO New Zealand)](https://www.bdo.nz/en-nz/blogs/financial-reporting-insights/iasb-issues-amendments-to-ias-12)
- [Accounting for the global minimum tax under Pillar Two (EY Tax News)](https://taxnews.ey.com/news/2023-0201-accounting-for-the-global-minimum-tax-under-the-oecds-pillar-two-global-anti-base-erosion-model-rules)
- [IASB Update September 2026 (IFRS Foundation)](https://www.ifrs.org/content/ifrs/home/news-and-events/updates/iasb/2026/iasb-update-september-2026.html)

**Related Topics**

- Tax accounting for business combinations and goodwill
- Valuation allowance assessment and cumulative loss analysis
- IFRIC 23 and ASC 740-10 uncertain tax position evaluation
- Outside basis differences and indefinite reinvestment assertions
- Income tax accounting for share-based payments
- Interim income tax reporting and the annual effective tax rate
- Pillar Two global minimum tax accounting
- Book-tax differences and earnings quality analysis
- Tax rate reconciliation and ASU 2023-09 disclosure design
- Transfer pricing and forensic review of tax structures