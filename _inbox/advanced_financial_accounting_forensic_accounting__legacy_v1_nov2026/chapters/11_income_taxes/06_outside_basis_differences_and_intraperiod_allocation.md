## Outside Basis Differences and Intraperiod Allocation

### Purpose and Scope

This reference covers two related areas of income tax accounting:

- **Outside basis differences** are temporary differences between the carrying amount of an investment in a subsidiary, branch, associate, or joint venture and the tax basis of that investment. Both IFRS (IAS 12 *Income Taxes*) and US GAAP (ASC 740-30) provide special recognition rules for them, notably the *indefinite reversal* (indefinite reinvestment) exception.
- **Intraperiod tax allocation** determines where in the financial statements the total tax expense or benefit for a period is reported: continuing operations, discontinued operations, other comprehensive income (OCI), or directly in equity. US GAAP (ASC 740-20) uses an *incremental approach*. IFRS (IAS 12.57 to 63) uses *backwards tracing*, in which tax follows the item that gave rise to it.

The reference covers definitions, recognition rules, measurement, worked computations, framework differences, recent developments, disclosure, and forensic techniques.

> Tax rules, rates, elections, and standards differ by jurisdiction and change over time. Amounts are illustrative, in currency units (CU), and should be validated against current tax law and standards.

**Key Points**

- Outside basis differences are measured at the **investment level**, separate from the *inside* temporary differences of the investee's own assets and liabilities.
- Both frameworks allow a DTL to go unrecognized for qualifying investments when the investor controls reversal and reversal is not expected in the foreseeable future. US GAAP limits its main exception to **foreign** subsidiaries and corporate joint ventures that are essentially permanent in duration. IFRS applies a broader control-based test.
- The indefinite reinvestment assertion is a **management judgment** with large effects on tax expense. A change in assertion produces a catch-up charge or credit.
- US GAAP's intraperiod allocation computes tax on continuing operations *in isolation*. IFRS traces tax to where the underlying item was recognized, so the two frameworks can report different tax in profit or loss for the same facts.

---

### Foundational Concepts

**Inside basis difference.** A temporary difference between the carrying amount and tax base of an individual asset or liability held by the investee (for example, equipment or a provision). Deferred taxes on these are recognized in the investee's accounts and carried into consolidation.

**Outside basis difference (OBD).** A temporary difference between the carrying amount of the investor's *net investment* (as reported in the consolidated or equity-method financial statements) and the investor's tax basis in the investment (for example, its share cost).

$$OBD = \text{Book carrying amount of net investment} - \text{Tax basis in the investment}$$

Because the book amount is computed after the investee's inside deferred taxes, the same underlying difference is not taxed twice.

| Component | Typical Effect on Book Carrying Amount Relative to Tax Basis |
| --- | --- |
| Undistributed earnings of the investee | Increases book carrying amount (taxable difference) |
| Foreign currency translation adjustments (CTA) | Increases or decreases book carrying amount |
| Purchase accounting adjustments and goodwill | Book amount reflects fair values and goodwill, tax basis is share cost |
| Impairment or write-down of the investment | Reduces book carrying amount (may create deductible difference) |
| Capital contributions or return of capital | Affects both bases, sometimes unequally |
| Unrealized gains and losses on the investment | Affect book amount, not tax basis |

**Intraperiod tax allocation.** The process of allocating total income tax expense (benefit) for a period among financial statement components.

$$\text{Total tax} = T_{\text{continuing}} + T_{\text{discontinued}} + T_{\text{OCI}} + T_{\text{equity}}$$



---

### Part 1: Outside Basis Differences

#### Why a Special Rule Exists

Without an exception, the parent would recognize a DTL on every dollar of undistributed subsidiary profit that would eventually be taxed on distribution or sale. Where the parent controls whether and when the distribution occurs and has no intention of triggering it, the tax may never arise, so recognizing a liability would be misleading. The exceptions therefore depend on **control of timing** and **evidence of non-reversal**.

#### IFRS Requirements (IAS 12.38 to 45)

| Topic | Rule |
| --- | --- |
| General | A DTL is recognized for all taxable temporary differences on investments in subsidiaries, branches, associates, and interests in joint arrangements |
| Exception (IAS 12.39) | No DTL where (a) the parent, investor, joint venturer, or joint operator can control the timing of reversal and (b) it is probable the difference will not reverse in the foreseeable future |
| Associates (IAS 12.42) | The investor does not control the associate's dividend policy, so a DTL is generally recognized unless an agreement requires that profits not be distributed |
| Deductible differences (IAS 12.44) | A DTA is recognized only to the extent it is probable that the difference will reverse in the foreseeable future and taxable profit will be available |
| Dividend taxes (IAS 12.52A and 52B) | Where distributed profits are taxed differently, current and deferred tax are measured at the rate on undistributed profits. Tax consequences of a dividend are recognized when the dividend liability is recognized |
| Disclosure (IAS 12.81(f) and 12.87) | The aggregate amount of temporary differences for which no DTL is recognized, and where practicable the amount of the unrecognized DTL |

#### US GAAP Requirements (ASC 740-30)

| Investment Type | Rule |
| --- | --- |
| **Domestic subsidiary** (more than 50% owned) | A DTL is recognized on undistributed earnings unless tax law provides a means to recover the investment tax-free and the entity expects to use it (for example, a qualifying tax-free liquidation) |
| **Foreign subsidiary** or **foreign corporate joint venture** that is essentially permanent in duration | **Indefinite reversal exception** (ASC 740-30-25-17 and 25-18): no DTL if there is sufficient evidence that earnings will be invested indefinitely or will be remitted tax-free |
| **Equity method investee** (not a controlled subsidiary) | A DTL is generally recognized on the outside basis difference, measured by the expected manner of recovery (dividend or sale) |
| **Corporate joint venture essentially permanent in duration** | The indefinite reversal exception can apply |
| **Partnership interests (flow-through entities)** | The exceptions for corporate subsidiaries do not apply, and deferred tax is generally recognized on the outside basis difference |
| **Deductible outside differences** | A DTA is recognized only if it is apparent the difference will reverse in the foreseeable future, and subject to a valuation allowance |

ASC 740-30-25-3 creates a **rebuttable presumption** that undistributed earnings will be transferred to the parent. The indefinite reversal exception rebuts this presumption. ASC 740-30-25-10 requires a DTL to be recorded when it becomes apparent that the temporary difference will reverse in the foreseeable future. [pwc](https://viewpoint.pwc.com/dt/us/en/pwc/accounting_guides/income_taxes/income_taxes__16_US/chapter_14_separate__US/148_carveout_financi_US.html)

```mermaid
flowchart TD
    A["Identify investment: subsidiary, branch, associate, joint venture, or partnership"] --> B["Compute outside basis difference: book carrying amount of net investment minus tax basis in the investment"]
    B --> C{"Taxable or deductible difference?"}
    C -- "Taxable" --> D{"Which framework?"}
    D -- "IFRS" --> E{"Investor controls timing of reversal and probable no reversal in the foreseeable future?"}
    E -- "Yes" --> F["No DTL. Disclose the aggregate difference and unrecognized DTL where practicable"]
    E -- "No" --> G["Recognize DTL"]
    D -- "US GAAP" --> H{"Foreign subsidiary or foreign corporate JV, essentially permanent, with indefinite reinvestment or tax-free remittance?"}
    H -- "Yes" --> F
    H -- "No" --> I{"Domestic subsidiary with a tax-free recovery that the entity expects to use?"}
    I -- "Yes" --> J["No DTL on that component"]
    I -- "No" --> G
    C -- "Deductible" --> K{"Reversal apparent in the foreseeable future and taxable profit available?"}
    K -- "Yes" --> L["Recognize DTA subject to valuation allowance or the probable test"]
    K -- "No" --> M["No DTA recognized"]
```

#### The Indefinite Reinvestment Assertion

**Evidence supporting the assertion (US GAAP).** Management must demonstrate that remittance will be postponed indefinitely, typically through specific, documented plans.

| Supporting Evidence | Contradicting Evidence |
| --- | --- |
| Documented plans for capital expenditure, acquisitions, or working capital in the foreign operation | Past pattern of regular dividends to the parent |
| Parent liquidity sufficient without foreign cash | Borrowing in the parent jurisdiction to meet obligations while foreign cash is accumulating |
| Board-approved budgets and forecasts that show foreign cash needs | Plans to sell the subsidiary, spin it off, or liquidate it |
| Absence of parent debt or dividend obligations that depend on foreign cash | Guarantees or financing structures requiring repatriation |
| Consistent history of reinvestment | Statements to investors or lenders about repatriating cash |

**Changes in assertion.** A change in assertion requires a DTL on the accumulated outside basis difference in the period of change, with a charge generally recognized in income tax expense from continuing operations. A change can result from corporate events. For example, a nontaxable spin-off may remove the ability to assert indefinite reinvestment for a foreign subsidiary's outside basis difference. The portion attributable to translation adjustments is recorded in OCI. [pwc](https://viewpoint.pwc.com/dt/us/en/pwc/accounting_guides/income_taxes/income_taxes__16_US/chapter_14_separate__US/148_carveout_financi_US.html)

**Interactions with recent tax regimes (US).**

- The 100% dividend-received deduction under IRC Section 245A does not always allow basis differences to be settled without tax consequences, because it does not apply to capital gains, and purchase accounting can create book-tax basis differences. Withholding taxes, state taxes, and currency effects also affect the cost of remittance. [kbfcpa](https://kbfcpa.com/?p=2239)
- Net CFC Tested Income (NCTI), formerly known as Global Intangible Low-Taxed Income (GILTI), was made permanent by the 2025 legislation. US GAAP entities apply an accounting policy election to either recognize deferred taxes for temporary differences expected to reverse as NCTI/GILTI inclusions or treat the tax as a period cost [Inference: the election should be applied consistently and disclosed]. [naic](https://content.naic.org/sites/default/files/inline-files/26-14-int-18-03.docx)
- Some entities evaluated the 2025 legislation and changed their indefinite reinvestment assertion for a foreign subsidiary. Such changes appear as a reconciling item in the effective tax rate reconciliation. [sec](https://www.sec.gov/Archives/edgar/data/1757073/000175707326000011/R27.htm)

#### Ownership Changes (US GAAP)

ASU 2019-12 changed the treatment of transitions between subsidiary and equity-method status. The exception to the requirement to recognize a DTL when a foreign subsidiary becomes an equity method investment was removed. A DTL is therefore recognized on the outside basis difference when a foreign subsidiary becomes an equity-method investment, and a previously recognized DTL on an equity-method investment is derecognized when it becomes a foreign subsidiary for which indefinite reversal is asserted. [bdo](https://arch-pre.bdo.com/FASB-Simplifies-Accounting-for-Income-Taxes)

#### Effect on Other Deferred Tax Analysis

- A recognized outside basis DTL is a taxable temporary difference that can serve as a source of income in assessing the realizability of DTAs, to the extent it reverses in appropriate periods. An *unrecognized* outside DTL cannot.
- The outside basis difference must be evaluated separately from inside differences so that the same item is not taxed twice.

---

### Part 2: Intraperiod Tax Allocation

#### US GAAP: The Incremental Approach (ASC 740-20)

Total income tax expense (benefit) for the period is allocated to:

1. Continuing operations.
2. Discontinued operations.
3. OCI.
4. Items charged or credited directly to equity (for example, adjustments to opening retained earnings for certain accounting changes or corrections, certain employee stock plan items, and certain changes in contributed capital).

**Procedure**

1. Compute total tax expense (benefit): current plus deferred.
2. Compute the tax effect of continuing operations **in isolation**, without considering the tax effects of items outside continuing operations.
3. Allocate the remainder (total less continuing operations) to the other items. If there are several, allocate in proportion to their individual effects on tax expense or benefit.

$$T_{\text{other}} = T_{\text{total}} - T_{\text{continuing}}$$

**Other allocation rules**

| Item | Treatment |
| --- | --- |
| Benefit of an NOL or credit carryforward used in the current year | Reported in the same manner as the *source of current-year income*, not where the carryforward originated |
| Change in beginning-of-year valuation allowance from a change in judgment about future realizability | Generally included in income from continuing operations, with specific exceptions |
| Effect of a change in tax law or rates on deferred taxes | Included in income from continuing operations in the period that includes the enactment date, even where the deferred tax arose from OCI items |
| Tax effect of each OCI component | Disclosed separately |

**Stranded tax effects.** Because rate-change effects go to continuing operations while the original tax effect remains in accumulated OCI, the AOCI balance can retain tax effects at the original rate. ASU 2018-02 allowed an election to reclassify the stranded effects from the 2017 US tax reform to retained earnings.

#### ASU 2019-12: Removal of the Loss-from-Continuing-Operations Exception

Before ASU 2019-12, ASC 740-20-45-7 required that all items be considered in determining the tax benefit from a loss from continuing operations. That exception meant income in OCI or discontinued operations could support a benefit in continuing operations. Under the amended guidance, entities determine the tax effect of pre-tax income or loss from continuing operations without considering the tax effects of items outside continuing operations. The ASU applies prospectively and is effective for public business entities from 2021 and for other entities from 2022. It also removed the limit on interim tax benefit when the year-to-date loss exceeds the anticipated annual loss. [deloitte](https://dart.deloitte.com/USDART/home/publications/archive/deloitte-publications/heads-up/2019/fasb-asu-income-taxes)[bdo](https://arch.bdo.com/fasb-simplifies-accounting-for-income-taxes)

#### IFRS: Backwards Tracing (IAS 12.57 to 63)

| Rule | Detail |
| --- | --- |
| General (IAS 12.58) | Current and deferred tax is recognized in profit or loss, except to the extent it arises from a transaction or event recognized outside profit or loss (in OCI or directly in equity, in the same or a different period) or from a business combination |
| OCI items (IAS 12.61A) | Tax relating to items recognized in OCI is recognized in OCI. Examples include property revaluation, remeasurement of defined benefit plans, fair value changes of certain investments, foreign currency translation of foreign operations, and the effective portion of cash flow hedges |
| Equity items | Tax relating to items recognized directly in equity (for example, retrospective accounting policy changes or the equity component of a compound instrument) is recognized in equity |
| Difficult to trace (IAS 12.63) | Where the tax cannot be identified, a reasonable pro rata or other appropriate method may be used |
| Dividends (IAS 12.57A) | Income tax consequences of dividends are recognized in profit or loss, OCI, or equity according to where the past transactions that generated the distributable profits were recognized |
| Share-based payments (IAS 12.68A to 68C) | Tax benefit measured on the estimated deduction. The portion exceeding the cumulative remuneration expense is recognized directly in equity |
| Tax rate changes | The effect on deferred tax relating to items in OCI or equity is also recognized in OCI or equity |

```mermaid
flowchart TD
    A["Total income tax expense or benefit for the period: current plus deferred"] --> B{"Which framework?"}
    B -- "US GAAP" --> C["Compute tax on continuing operations in isolation, ignoring other items"]
    C --> D["Allocate the remainder to discontinued operations, OCI, and direct-to-equity items"]
    D --> E["Allocate among several other items in proportion to their individual tax effects"]
    B -- "IFRS" --> F["Recognize tax in profit or loss unless it relates to an item recognized in OCI or equity"]
    F --> G["Trace tax on OCI and equity items to where the underlying item was recognized, including later periods"]
    G --> H["Use a reasonable pro rata method where tracing is impracticable"]
    E --> I["Disclose tax by component of OCI and total tax by category"]
    H --> I
```

**Key Points**

- US GAAP generally reports the tax effects of **later** changes (rate changes, valuation allowance changes) in continuing operations. IFRS traces them back to OCI or equity.
- Intraperiod allocation changes only the **location** of tax within the financial statements. Total tax expense for the period is unchanged.

---

### Worked Example A: US GAAP Outside Basis Difference and Change in Assertion

**Example**

A US parent acquires 100% of a foreign subsidiary at the beginning of Year 1 for 10,000,000 CU. The tax basis in the shares is 10,000,000. At the end of Year 3, the subsidiary has cumulative undistributed earnings (after local taxes) of 5,500,000 and the cumulative translation adjustment is a gain of 800,000.

| Component | Amount |
| --- | --- |
| Book carrying amount of net investment | $10{,}000{,}000 + 5{,}500{,}000 + 800{,}000 = 16{,}300{,}000$ |
| Tax basis in the shares | 10,000,000 |
| **Outside basis difference (taxable)** | **6,300,000** |
| Of which undistributed earnings | 5,500,000 |
| Of which CTA | 800,000 |

Repatriation costs by dividend: foreign withholding tax 5%, state tax 1% (net), and no US federal tax because of a full dividend-received deduction. The combined rate is 6%.

**Case 1: Assertion maintained.** No DTL is recognized on the earnings component. The unrecognized DTL is $5{,}500{,}000 \times 6\% = 330{,}000$, disclosed if practicable. No DTL is recorded on the CTA component because no sale is planned.

**Case 2: Assertion revoked to repatriate all earnings.**

| Account | Debit | Credit |
| --- | --- | --- |
| Income tax expense (deferred) | 330,000 |  |
| Deferred tax liability (outside basis difference) |  | 330,000 |

**Case 3: Plan to sell the shares at their carrying amount.** Assume the gain is taxed at 25% (illustrative). The expected taxable gain is the full 6,300,000.

$$DTL = 6{,}300{,}000 \times 25\% = 1{,}575{,}000$$

| Account | Debit | Credit |
| --- | --- | --- |
| Income tax expense (deferred), earnings component ($5{,}500{,}000 \times 25\%$) | 1,375,000 |  |
| OCI (tax effect on CTA, $800{,}000 \times 25\%$) | 200,000 |  |
| Deferred tax liability (outside basis difference) |  | 1,575,000 |

**Output**

A change in assertion is a discrete charge in the period it occurs, and the portion relating to CTA is recognized in OCI. The recognized DTL can then count as a taxable temporary difference when assessing realizability of other DTAs.

---

### Worked Example B: IFRS Outside Basis Differences

**Example**

A parent controls the dividend policy of a wholly owned subsidiary. The subsidiary's undistributed profits are 3,000,000 CU. A 10% withholding tax would apply to dividends. The parent has no plan to distribute the profits in the foreseeable future.

**Subsidiary (IAS 12.39).** No DTL is recognized. The parent discloses the aggregate temporary difference of 3,000,000 (IAS 12.81(f)) and the unrecognized DTL of $3{,}000{,}000 \times 10\% = 300{,}000$ where practicable (IAS 12.87).

**Later decision.** The board decides to distribute 1,000,000 in the following period.

| Account | Debit | Credit |
| --- | --- | --- |
| Income tax expense (deferred) | 100,000 |  |
| Deferred tax liability |  | 100,000 |

**Associate (IAS 12.42).** The parent holds 30% of an associate whose undistributed profits attributable to the parent are 600,000. The investor cannot control dividends and no agreement restricts distribution, so a DTL is recognized: $600{,}000 \times 10\% = 60{,}000$ through profit or loss.

---

### Worked Example C: Basic Intraperiod Allocation (US GAAP)

**Example**

Tax rate 25%, no valuation allowance. Pre-tax amounts for the year:

- Income from continuing operations: 1,000,000.
- Loss from discontinued operations: (200,000).
- OCI unrealized gain on available-for-sale debt securities: 300,000.

$$T_{\text{total}} = (1{,}000{,}000 - 200{,}000 + 300{,}000) \times 25\% = 275{,}000$$



$$T_{\text{continuing}} = 1{,}000{,}000 \times 25\% = 250{,}000$$

| Component | Pre-Tax Amount | Tax Allocated |
| --- | --- | --- |
| Continuing operations | 1,000,000 | 250,000 expense |
| Discontinued operations | (200,000) | (50,000) benefit |
| OCI | 300,000 | 75,000 expense |
| **Total** | **1,100,000** | **275,000** |

The remainder of 25,000 equals the sum of the individual effects: $-50{,}000 + 75{,}000$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320" width="700" height="320" role="img">
<title>Intraperiod Allocation of Total Tax Expense, CU (svg_diagram)</title>
<rect width="700" height="320" fill="#ffffff" />
<text x="350" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Intraperiod Allocation of Total Tax Expense, CU (svg_diagram)</text>
<line x1="300" y1="50" x2="300" y2="270" stroke="#444444" stroke-width="1.5" />
<text x="290" y="92" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">Continuing operations</text>
<rect x="300" y="72" width="200" height="30" fill="#1f77b4" />
<text x="508" y="92" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">250,000</text>
<text x="290" y="142" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">Discontinued operations</text>
<rect x="260" y="122" width="40" height="30" fill="#d62728" />
<text x="252" y="142" text-anchor="end" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">(50,000)</text>
<text x="290" y="192" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">Other comprehensive income</text>
<rect x="300" y="172" width="60" height="30" fill="#2ca02c" />
<text x="368" y="192" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">75,000</text>
<text x="290" y="242" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">Total tax expense</text>
<rect x="300" y="222" width="220" height="30" fill="#7f7f7f" />
<text x="528" y="242" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">275,000</text>
<text x="300" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#333333">Zero line. Bars to the left are tax benefits, bars to the right are tax expense.</text>
</svg>

---

### Worked Example D: Loss from Continuing Operations with Income in OCI

**Example**

Tax rate 25%. The entity has a pre-tax loss from continuing operations of (1,000,000) and an OCI unrealized gain of 1,000,000. It carries a full valuation allowance and has no other sources of taxable income apart from the OCI gain. Total pre-tax income is zero, so total tax is zero.

| Approach | Continuing Operations | OCI |
| --- | --- | --- |
| **Prior US GAAP (exception applied)** | Benefit 250,000, because OCI income was considered a source of income | Expense 250,000 |
| **Current US GAAP (incremental approach)** | 0. The loss is evaluated in isolation, the DTA of 250,000 is fully offset by the valuation allowance | 0. Total tax (0) less continuing operations (0) |

Under ASU 2019-12, no tax benefit is recorded in continuing operations and no tax expense is recorded in OCI in an example of this kind. [bdo](https://bdo.com/insights/tax/asc-740/bdo-knows-fasb-issues-asu-on-simplifying-the-accou)

**Output**

Total tax is identical (zero) under both approaches. Only the location differs. The removal of the exception stops continuing operations from "borrowing" a benefit from OCI income, which prevented operating results from being flattered by amounts that reverse in OCI.

---

### Worked Example E: Tax Rate Change on a Deferred Tax Recorded in OCI

**Example**

An entity holds an investment with a 400,000 CU unrealized gain recognized in OCI (fair value through OCI under IFRS, or an available-for-sale debt security under US GAAP). At a 25% rate, a DTL of $400{,}000 \times 25\% = 100{,}000$ is recorded in OCI. A rate increase to 30% is enacted. The DTL becomes $400{,}000 \times 30\% = 120{,}000$, an increase of 20,000.

| Framework | Entry | Location |
| --- | --- | --- |
| **IFRS** (backwards tracing) | Dr OCI (income tax) 20,000, Cr DTL 20,000 | OCI |
| **US GAAP** (ASC 740-10-45-15) | Dr Income tax expense 20,000, Cr DTL 20,000 | Continuing operations |

**Output**

Under US GAAP the accumulated OCI continues to carry the gain net of tax at the original 25% rate, leaving a "stranded" 20,000 effect. Under IFRS the OCI tax effect stays aligned with the new rate.

---

### Worked Example F: Share-Based Payment Tax Effects

**Example**

An equity-settled award has a cumulative remuneration expense of 500,000 CU. At exercise the tax deduction is 700,000 CU. The tax rate is 25%, so the total tax benefit is $700{,}000 \times 25\% = 175{,}000$.

| Framework | To Profit or Loss | To Equity |
| --- | --- | --- |
| **IFRS** (IAS 12.68C) | $500{,}000 \times 25\% = 125{,}000$ | $(700{,}000 - 500{,}000) \times 25\% = 50{,}000$ |
| **US GAAP** (ASC 718, as amended by ASU 2016-09) | 175,000 (125,000 as expense is recognized, 50,000 excess tax benefit in income tax expense at exercise) | 0 |

---

### IFRS and US GAAP Comparison

| Topic | IFRS | US GAAP |
| --- | --- | --- |
| Outside basis exception | Control of timing and probable non-reversal (IAS 12.39), applies to subsidiaries, branches, associates, joint arrangements | Indefinite reversal exception for foreign subsidiaries and foreign corporate JVs. Limited tax-free-recovery exception for domestic subsidiaries |
| Associates and equity-method investees | DTL generally recognized unless distribution is restricted | DTL generally recognized |
| Deductible outside differences | DTA if reversal probable in the foreseeable future and taxable profit available | DTA if apparent it will reverse in the foreseeable future, subject to valuation allowance |
| Disclosure of unrecognized outside DTL | Aggregate difference (IAS 12.81(f)) and unrecognized DTL where practicable | Unrecognized DTL where practicable (foreign subsidiaries), and a statement if not practicable |
| Allocation principle | Backwards tracing | Incremental approach with continuing operations in isolation |
| Rate changes on OCI-related deferred tax | OCI | Continuing operations |
| Valuation allowance changes | Follow the item that gave rise to the DTA where traceable | Generally continuing operations |
| Excess tax on share-based payments | Equity (portion above cumulative expense) | Income tax expense |
| Dividend tax consequences | Recognized where the underlying profits were recognized | Recognized under ASC 740-20 and related guidance |
| Pillar Two | Mandatory temporary exception for related deferred taxes | No specific exception [Inference: tax generally treated as incurred] |

---

### Disclosure

| Requirement | Content |
| --- | --- |
| Outside basis differences | Types of temporary differences for which no DTL is recognized, the events that would cause them to become taxable, and the unrecognized DTL where practicable or a statement that determination is not practicable. ASU 2023-09 eliminated certain disclosures, including the cumulative amount of temporary differences not recognized because of exceptions in Topic 740. It also updated disclosures about undistributed earnings of subsidiaries. |
| Intraperiod allocation | Total income tax expense by category and the tax effect of each component of OCI |
| Rate reconciliation | Items such as a change in indefinite reinvestment assertion, foreign rate differences, and taxes on distributions |
| Interim periods | Discrete items, including assertion changes and enacted law effects |
| IFRS | Income tax relating to each component of OCI, and the amount of tax recognized directly in equity (IAS 12.81(a) and (ab)) [rsmus](https://www.rsmus.com/insights/financial-reporting/fasb-issues-final-standard-on-income-tax-disclosures)[bdo](https://arch-pre.bdo.com/BDO-Knows-ASC-740-Income-Tax-Disclosures-ASU-2023-09) |

---

### Forensic Accounting Perspective

The indefinite reinvestment assertion is a management representation that avoids a potentially large liability and tax expense. A change in assertion, or the failure to change it when facts change, can move earnings between periods. Intraperiod allocation affects *where* tax is reported and can be used to improve operating results or the effective tax rate on continuing operations.

#### Red Flags

| Indicator | Possible Explanation | Forensic Response |
| --- | --- | --- |
| Assertion maintained while the parent borrows heavily or pays dividends supported by foreign cash | Unsupported assertion | Compare parent liquidity needs, debt terms, and dividend policy to foreign cash balances |
| Large pools of foreign cash and rising outside basis difference with no documented investment plans | Assertion lacks evidence | Obtain board-approved plans and capital budgets |
| Change in assertion in a year with unusually strong or weak earnings | Timing of expense to manage results | Compare timing to targets, covenants, and compensation thresholds |
| Repatriations inconsistent with the assertion (for example, large "temporary" intercompany loans from the subsidiary to the parent) | Substance of repatriation without recognizing tax | Inspect intercompany transactions and legal agreements |
| Unrecognized DTL implied rate far below withholding and other known taxes | Understated disclosure | Recompute the disclosed amount using the expected manner of recovery |
| Planned sale or spin-off of a subsidiary without a DTL on the outside basis difference | Omitted liability when reversal is apparent | Review disposal plans and board minutes |
| Tax benefits systematically placed in continuing operations while tax expense is placed in OCI | Misallocation to flatter operating results | Recompute intraperiod allocation |
| No tax allocated to OCI items such as unrealized gains and losses | Omission of allocation | Compare OCI components with tax effects disclosed |
| Tax on discontinued operations misallocated | Inflation of continuing operations | Trace tax by component and jurisdiction |
| IFRS entities recognizing tax on OCI items in profit or loss | Failure to apply backwards tracing | Review deferred tax movements on revaluation and hedging items |
| Large or unexplained "other" in the rate reconciliation | Obscured assertion changes | Obtain detail by item and jurisdiction |

#### Analytics

**Implied repatriation tax rate on unrecognized outside differences:**

$$IR = \frac{\text{Unrecognized DTL}}{\text{Outside basis difference (earnings component)}}$$

Compare to known withholding, state, and other taxes.

**Foreign cash coverage:**

$$FC = \frac{\text{Cash and equivalents held by foreign subsidiaries}}{\text{Undistributed foreign earnings}}$$

A low ratio is consistent with earnings already reinvested in operations. A high ratio with an unrecognized DTL raises questions about the assertion.

**OCI tax consistency:**

$$OCI_{\text{check}} = \frac{\text{Tax recognized in OCI}}{\text{Pre-tax OCI} \times \tau_{\text{applicable}}}$$

Material deviations require explanation by jurisdiction, valuation allowance, or non-taxable items.

#### Substantive Procedures

1. **Recompute the outside basis difference.** Obtain book carrying amounts, tax bases of shares, and components (earnings, CTA, purchase accounting) by entity.
2. **Evaluate the assertion.** Review documented plans, liquidity forecasts, financing arrangements, board minutes, and communications to lenders and investors.
3. **Test for contradicting evidence.** Inspect dividends, loans from subsidiaries, guarantees, and disposal plans.
4. **Recompute the unrecognized DTL.** Apply the expected manner of recovery, including withholding, state, and other taxes, and compare to disclosed amounts.
5. **Test the change-in-assertion entries.** Verify the period, amount, split between income and OCI, and the supporting evidence.
6. **Rebuild the intraperiod allocation.** Recompute tax on continuing operations in isolation and the remainder allocation (US GAAP), or trace tax to underlying items (IFRS).
7. **Test valuation allowance effects.** Check that valuation allowance changes are allocated to the correct component.
8. **Compare to filed returns and registers.** Agree tax bases of shares and earnings and profits data to tax filings.
9. **Evaluate disclosures.** Compare the note on unrecognized DTL, OCI tax effects, and rate reconciliation to the supporting schedules.
10. **Review incentives.** Consider management's incentives around effective tax rate, operating income, and earnings targets.

---

### Practitioner Checklist

- [ ] List all investments (subsidiaries, branches, associates, joint ventures, partnerships) and the jurisdictions involved.
- [ ] Compute outside basis differences by component and separate them from inside differences.
- [ ] Determine whether a framework exception applies, and document the evidence for the assertion.
- [ ] Measure any DTL using the expected manner of recovery (dividend, sale, liquidation) and all relevant taxes.
- [ ] Evaluate recoverability of any deductible outside differences.
- [ ] Reassess the assertion at each reporting date and on corporate events.
- [ ] Allocate tax among components (US GAAP incremental approach, or IFRS backwards tracing).
- [ ] Apply rules for rate changes, valuation allowance changes, share-based payments, and dividends.
- [ ] Consider interim period implications.
- [ ] Complete the disclosures and reconcile to the rate reconciliation.

---

**Conclusion**

Outside basis differences and intraperiod allocation both concern where and whether tax is recognized. For investments in subsidiaries and similar interests, both frameworks permit non-recognition of a deferred tax liability when the investor controls reversal and is not expected to trigger it, but US GAAP restricts its main exception to foreign entities and requires strong evidence of an indefinite reinvestment assertion. Intraperiod allocation determines the financial statement component in which tax appears. US GAAP isolates continuing operations and allocates the remainder, while IFRS traces tax back to the item that produced it. Both areas rest on judgment and can shift results between periods or between components of comprehensive income, so forensic work focuses on the evidence behind assertions, the accuracy of measurement, and the consistency of allocation with the underlying items.

**Related Topics**

- Temporary Differences and Tax Bases
- Deferred Tax Asset Recoverability and Valuation Allowance
- Deferred Taxes in Business Combinations
- Uncertain Tax Positions under IFRIC 23 and ASC 740
- Accounting for Global Intangible Low-Taxed Income and Net CFC Tested Income
- Foreign Currency Translation and Related Tax Effects
- Interim Income Tax Reporting
- Tax Effects of Other Comprehensive Income and Stranded Tax Effects
- Pillar Two Global Minimum Tax Accounting
- Effective Tax Rate Reconciliation and Analysis
- Forensic Examination of Income Tax Provisions