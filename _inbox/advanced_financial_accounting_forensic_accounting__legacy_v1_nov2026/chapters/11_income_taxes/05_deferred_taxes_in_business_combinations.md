## Deferred Taxes in Business Combinations

### Purpose and Scope

When one entity acquires control of a business, the acquirer recognizes the acquiree's identifiable assets and liabilities at **fair value**, but tax authorities usually continue to recognize the assets and liabilities at their **previous tax bases**. The result is a set of new temporary differences that must be recognized as deferred tax assets and liabilities at the acquisition date. Because goodwill is the residual of the acquisition accounting, every deferred tax item recognized changes the amount of goodwill (or the bargain purchase gain).

This reference covers the acquisition method as it relates to income taxes under IFRS (IFRS 3 *Business Combinations* and IAS 12 *Income Taxes*) and US GAAP (ASC 805-740 within ASC 805 *Business Combinations* and ASC 740 *Income Taxes*). It addresses recognition and measurement at the acquisition date, goodwill, acquired tax attributes, uncertain tax positions, the measurement period, subsequent accounting, worked computations, framework differences, and forensic techniques.

> Tax rules, rates, elections, and standards differ by jurisdiction and change over time. All amounts are illustrative, in currency units (CU), and should be validated against applicable tax law and the version of the standards in force.

**Key Points**

- Deferred taxes in an acquisition are computed by comparing the **fair value** (book) amount of each acquired asset and liability with its **tax base** after the transaction.
- Goodwill is a residual. Recording a net deferred tax liability (DTL) at acquisition **increases goodwill**, and a net deferred tax asset (DTA) decreases it.
- No DTL is recognized on the initial recognition of goodwill itself when goodwill is not tax deductible, because doing so would increase goodwill further without limit.
- Whether tax bases step up depends on deal structure. A **share deal** generally carries over tax bases, while an **asset deal** (or a share deal with a qualifying election) generally resets them to fair value.
- Changes after the acquisition date are recognized either as **measurement-period adjustments** (to goodwill) or in **income tax expense**, depending on timing and the nature of the new information.

---

### Foundational Concepts

**Acquisition method.** The acquirer identifies the acquirer and acquisition date, recognizes and measures the identifiable assets acquired, liabilities assumed, and any non-controlling interest, and then recognizes goodwill or a gain from a bargain purchase.

$$\text{Goodwill} = \text{Consideration} + \text{NCI} + \text{Previously held interest} - \text{Net identifiable assets at fair value}$$

**Tax base.** The amount attributed to an asset or liability for tax purposes. For an asset, it is the amount deductible against taxable economic benefits when the carrying amount is recovered. For a liability, it is the carrying amount less amounts deductible in future periods.

**Temporary difference.** The difference between an item's carrying amount and its tax base. A *taxable temporary difference* produces a DTL, and a *deductible temporary difference* produces a DTA.

**Deferred tax measurement.**

$$DTL = \tau \times \text{Taxable temporary differences} \qquad DTA = \tau \times \text{Deductible temporary differences}$$

where $\tau$ is the enacted (or, under IFRS, substantively enacted) rate expected to apply when the differences reverse. Deferred taxes are not discounted.

**Residual goodwill with deferred tax.** Because deferred taxes are part of net identifiable assets:

$$\text{Goodwill} = \text{Consideration} - \left(\text{Fair value of net identifiable assets before deferred tax} - \text{Net DTL}\right)$$



$$\Delta \text{Goodwill} = \text{Net DTL recognized at acquisition}$$



---

### Why Business Combinations Create Temporary Differences

| Deal Structure | Tax Basis Outcome | Deferred Tax Consequence |
| --- | --- | --- |
| **Share (stock) acquisition, no election** | Target's tax bases carry over. Buyer's tax basis is in the shares | Large taxable differences on fair value step-ups, producing DTLs. Goodwill typically not tax deductible |
| **Asset acquisition** | Tax bases generally reset to the allocated purchase price | Little or no temporary difference on identifiable assets. Tax-deductible goodwill may arise |
| **Share acquisition with a tax election treating it as an asset purchase** (for example, certain US elections) | Tax bases step up to fair value | Similar to an asset deal, with the potential for tax-deductible goodwill and tax amortization of intangibles |
| **Reorganization or tax-free merger** | Carryover bases | Similar to a share deal. Acquired attribute limitations may apply |

Typical drivers of acquisition-date temporary differences:

| Item | Book (Fair Value) vs Tax | Type | Deferred Tax |
| --- | --- | --- | --- |
| Property, plant and equipment stepped up to fair value | Fair value above carried-over tax base | Taxable | DTL |
| Identifiable intangibles (customer relationships, technology, brands) | Often zero tax base in a share deal | Taxable | DTL |
| Inventory stepped up to fair value | Fair value above tax cost | Taxable | DTL, reverses as inventory is sold |
| Debt assumed, fair value above carrying amount (premium) | Tax base follows face amount | Deductible (liability carrying amount above tax base) | DTA |
| Assumed contingent liabilities and restructuring accruals | Deductible when paid | Deductible | DTA |
| Pension and post-retirement obligations at fair value | Deductible when funded | Deductible | DTA |
| Deferred revenue or contract liabilities | Tax treatment per tax law | Either | DTA or none, depending on tax base |
| Acquiree tax losses and credits | Tax attributes, not temporary differences | Carryforwards | DTA, subject to recoverability |
| Previously unrecognized acquiree DTA now supported by acquired DTLs | Recoverability improves | Deductible | DTA |

---

### Recognition and Measurement at the Acquisition Date

#### General Rule

- **IFRS.** The acquirer recognizes and measures deferred tax assets and liabilities arising from the assets acquired and liabilities assumed in accordance with IAS 12 (IFRS 3.24 and 3.25). The recognition of deferred tax assets and liabilities in a business combination affects the amount of goodwill arising or the bargain purchase gain recognized. [faronline](https://www.faronline.se/dokument/ifrs-english/ias/ias0012_eng/)
- **US GAAP.** The acquirer recognizes and measures deferred taxes under ASC 740 as of the acquisition date (ASC 805-740-25-2). Deferred taxes are an exception to the general fair value measurement principle in ASC 805, because deferred taxes are measured under ASC 740 and not at fair value.

Deferred taxes are computed legal entity by legal entity and jurisdiction by jurisdiction, using the tax bases that exist **after** the transaction (including any step-up from an election). A DTL in one jurisdiction cannot be offset against a DTA in another.

```mermaid
flowchart TD
    A["Identify assets acquired and liabilities assumed at fair value"] --> B["Determine post-transaction tax bases by legal entity and jurisdiction"]
    B --> C["Compute temporary differences: fair value amount versus tax base"]
    C --> D{"Is the item goodwill?"}
    D -- "Yes, not tax deductible" --> E["No deferred tax on initial recognition of goodwill"]
    D -- "Yes, tax deductible" --> F["Apply goodwill rules: US component approach, or IFRS tax base versus carrying amount"]
    D -- "No" --> G["Apply enacted rate to taxable and deductible differences"]
    G --> H["Assess recoverability of acquired DTAs: valuation allowance or probable test"]
    F --> H
    H --> I["Include net deferred tax in net identifiable assets"]
    I --> J["Goodwill equals consideration minus net identifiable assets including deferred tax"]
    E --> I
```

#### Measurement Details

| Topic | Treatment |
| --- | --- |
| **Tax rate** | Enacted rate expected to apply on reversal, by jurisdiction. Blended federal and state or provincial rates may be used where appropriate |
| **Manner of recovery (IFRS)** | Reflects the tax consequences of how the entity expects to recover the asset (use or sale) |
| **Discounting** | Not permitted |
| **Fair value versus tax value** | Tax bases are taken from the tax law and returns, not from the purchase price allocation (unless tax law follows it) |
| **Indefinite-lived intangibles** | A DTL is still recognized for the difference between fair value and tax base. Its timing of reversal is indeterminate [Inference: acquirer realizability analysis for DTAs may consider it a source of income only to the extent tax law and the standards allow] |

---

### Goodwill and Deferred Tax

#### Goodwill That Is Not Tax Deductible

The temporary difference on goodwill (carrying amount above a zero tax base) is **not** recognized as a DTL. The exception exists because goodwill is a residual and recognizing the liability would increase the carrying amount of goodwill. The exception applies under both IAS 12 and ASC 805-740. Later changes in that unrecognized DTL, including those from goodwill impairment, are likewise not recognized. [blogspot](https://ifrslibrary.blogspot.com/2025/12/ias12.html)

#### Goodwill That Is Tax Deductible (US GAAP Component Approach)

Where tax law allows goodwill to be deducted (for example, in an asset deal or with a qualifying election), ASC 805-740-25-8 and 25-9 require goodwill to be split into two components at the acquisition date.

| Component | Definition | Deferred Tax at Acquisition |
| --- | --- | --- |
| **Component 1** | The lesser of book goodwill and tax-deductible goodwill | None. Treated as having the same carrying amount and tax base at that date |
| **Component 2** | The excess of book goodwill over tax goodwill (non-deductible portion), or the excess of tax goodwill over book goodwill | Excess book over tax: no deferred tax. Excess tax over book: a DTA is recognized |

**Simultaneous equation for excess tax goodwill.** Because the DTA reduces book goodwill, which in turn changes the excess, the DTA is solved algebraically. Let $TG$ be tax-deductible goodwill, $BG_0$ book goodwill before goodwill-related deferred tax, and $\tau$ the tax rate.

$$DTA = \tau\,(TG - BG_0 + DTA)$$



$$DTA = \frac{\tau\,(TG - BG_0)}{1 - \tau}$$

After the acquisition date, the temporary difference is simply the tax base of goodwill minus its book carrying amount. As tax amortization proceeds (for example, over 15 years under US tax law for acquired goodwill and certain intangibles) while book goodwill is not amortized, a **DTL** builds on the component-1 difference. The DTL reverses only on impairment, disposal, or a similar event, which is why it is sometimes called a "naked credit".

#### Goodwill under IAS 12 When Tax Deductible

IAS 12 does not use the component approach. If the tax base of goodwill exceeds its carrying amount, a DTA is recognized to the extent probable that taxable profit will be available (IAS 12.32A). Taxable temporary differences on goodwill are not recognized to the extent they arise from the initial recognition of goodwill, but a DTL is recognized for differences that arise afterward (for example, because tax amortization exceeds accounting amounts in later periods). The circular nature of the computation is similar to the US approach, and practice commonly solves it algebraically [Inference: the method used should be applied consistently and documented].

#### Bargain Purchase

If the fair value of net identifiable assets (including deferred taxes) exceeds consideration, a gain arises after reassessment. A net DTL reduces net assets and therefore reduces the gain, while a net DTA increases it. No deferred tax is recorded on the gain itself.

---

### Acquired Tax Attributes

**Net operating losses and credits of the acquiree.** These are recognized as DTAs if they meet the recoverability criteria on the acquisition date.

- **US GAAP.** Recognize the DTA in full and then reduce it with a valuation allowance (VA) if it is more likely than not that some portion will not be realized.
- **IFRS.** Recognize the DTA only to the extent it is probable that taxable profit will be available.

Acquired DTLs (for example, on intangible step-ups) can provide taxable income against which acquired DTAs reverse, if tax law allows combined use of the attributes.

**Ownership-change limitations.** Many jurisdictions limit the use of pre-acquisition losses after a change in ownership. In the US, the annual limitation under Section 382 is generally the value of the loss corporation multiplied by a long-term tax-exempt rate, and recognized built-in gains can increase the limitation for a defined period. Separate return limitation rules may also restrict use of losses in a consolidated group. Verify current rules in each jurisdiction.

**Key Points**

- Attribute limitations determine how much of the acquired DTA is **usable**, and the DTA should not be measured at the unrestricted amount if a limitation reduces the amount realizable.
- Recoverability is assessed for the combined entity (or tax group) after the acquisition, in light of the acquisition's effect on expected taxable income.

---

### The Acquirer's Own Deferred Tax Assets

A business combination can change the acquirer's ability to recover its **own** DTAs. For example, acquired DTLs may provide a source of taxable income, enabling release of the acquirer's valuation allowance.

- **US GAAP.** A change in the acquirer's valuation allowance that results from the business combination is recognized **outside** acquisition accounting, generally through income tax expense (ASC 805-740-30-3).
- **IFRS.** Any change in the acquirer's recognition of its own DTA as a result of the combination is recognized in profit or loss and not as part of the acquisition accounting (IAS 12.67 and IFRS 3.67).

The acquirer's own VA is therefore not an acquisition-accounting lever. It affects earnings, and its timing is subject to scrutiny.

---

### Other Acquisition-Related Tax Items

| Item | Treatment |
| --- | --- |
| **Uncertain tax positions of the acquiree** | Recognized and measured at the acquisition date under ASC 740-10 (US GAAP) or IAS 12 and IFRIC 23 (IFRS), based on facts and circumstances at that date |
| **Indemnification assets for tax contingencies** | Recognized and measured on the same basis as the indemnified item, subject to collectibility |
| **Contingent consideration** | Included in consideration at fair value. Subsequent remeasurement is generally recognized in earnings. Tax consequences depend on whether tax law treats payments as adjustments to purchase price (affecting asset bases) or as deductible amounts |
| **Acquisition-related costs** | Expensed as incurred, outside the acquisition accounting. Their tax deductibility varies. Any resulting current or deferred tax is recognized in income |
| **Replacement share-based awards** | The portion attributable to pre-combination service is consideration. The related deferred tax depends on the tax deduction expected for the awards and is recognized under the income tax standard |
| **Pre-existing deferred taxes in the acquiree's books** | Not carried over. The acquirer remeasures deferred taxes from the acquisition-date fair values and tax bases |
| **Intra-group transfers and restructurings after the acquisition** | Evaluated separately under the income tax standards. They may create or eliminate temporary differences |

---

### Outside Basis Differences

When an acquirer purchases a subsidiary, the acquirer's tax basis in the **shares** (generally the purchase price) is compared with the carrying amount of its investment in the consolidated financial statements. At the acquisition date the outside basis difference is generally small, but it can arise later from undistributed earnings, foreign currency translation, and impairment.

| Framework | Rule |
| --- | --- |
| **IFRS** | A DTL is not recognized on taxable outside differences where the parent can control the timing of reversal and it is probable that the difference will not reverse in the foreseeable future (IAS 12.39). A DTA is recognized only if reversal is probable in the foreseeable future and taxable profit is available |
| **US GAAP** | The indefinite reversal exception in ASC 740-30 applies to foreign subsidiaries where earnings are indefinitely reinvested. Different rules apply to domestic subsidiaries |

---

### Measurement Period and Subsequent Accounting

#### Measurement Period

The acquirer has up to **one year** from the acquisition date to complete the acquisition accounting. Provisional amounts, including deferred taxes, may be adjusted if new information is obtained about facts and circumstances that existed at the acquisition date.

| Situation | IFRS | US GAAP |
| --- | --- | --- |
| New information about acquisition-date facts, within the measurement period, changes deferred taxes | Adjust goodwill (or bargain purchase gain) | Adjust goodwill (or bargain purchase gain) |
| Change arises from post-acquisition events or after the measurement period | Recognize in profit or loss (or outside profit or loss if it relates to OCI or equity items) | Recognize in income tax expense (or OCI or equity as applicable) |
| Acquiree DTA not initially recognized, later recognized because of new information about acquisition-date facts, within the measurement period | Reduces goodwill. If goodwill is reduced to zero, the remainder goes to profit or loss (IAS 12.68) | Reduces goodwill or, once goodwill is zero, bargain purchase gain. ASC 805-740-45-2 |
| Acquiree DTA recognized after the measurement period, or because of post-acquisition events | Profit or loss | Income tax expense |
| Change in valuation allowance on acquired DTA | n/a (IFRS uses recognition) | Same split: measurement-period adjustments to goodwill, otherwise income tax expense |

```mermaid
flowchart TD
    A["Change in an acquired deferred tax item after the acquisition date"] --> B{"Is it still within the measurement period (up to one year)?"}
    B -- "No" --> C["Recognize in income tax expense or profit or loss"]
    B -- "Yes" --> D{"Does it result from new information about facts that existed at the acquisition date?"}
    D -- "No" --> C
    D -- "Yes" --> E["Adjust goodwill or the bargain purchase gain, and restate acquisition accounting as required"]
    C --> F["Disclose the nature and amount in the income tax note and rate reconciliation"]
    E --> F
```

#### Subsequent Unwinding of Acquisition-Date Deferred Taxes

As the acquired assets are depreciated, amortized, sold, or impaired, the related temporary differences reverse. Deferred tax is released through deferred tax benefit, offsetting the lower book income caused by the extra depreciation and amortization on the step-ups. The effective tax rate on post-acquisition earnings therefore stays near the statutory rate. Goodwill with no tax base does not unwind.

---

### Worked Example A: Share Acquisition with No Tax Step-Up

**Example**

An acquirer purchases 100% of a target's shares for 12,000,000 CU cash. The tax rate is 25%. Tax bases carry over (no step-up).

- Book value of the target's net identifiable assets (with equal tax bases): 4,000,000.
- Fair value adjustments: PP&E +1,000,000; inventory +500,000; customer relationships 3,000,000 (new); developed technology 2,000,000 (new).
- Assumed litigation liability recognized at fair value: 600,000, deductible when paid (tax base zero).
- Target tax loss carryforward: 400,000, judged realizable because of acquired DTL reversals.

| Item | Fair Value Adjustment | Tax Base Effect | Temporary Difference | Deferred Tax at 25% |
| --- | --- | --- | --- | --- |
| PP&E step-up | 1,000,000 | None | Taxable 1,000,000 | DTL 250,000 |
| Inventory step-up | 500,000 | None | Taxable 500,000 | DTL 125,000 |
| Customer relationships | 3,000,000 | Zero base | Taxable 3,000,000 | DTL 750,000 |
| Developed technology | 2,000,000 | Zero base | Taxable 2,000,000 | DTL 500,000 |
| **Total DTL** |  |  |  | **1,625,000** |
| Litigation liability | (600,000) | Base zero | Deductible 600,000 | DTA 150,000 |
| Tax loss carryforward | n/a | n/a | Carryforward 400,000 | DTA 100,000 |
| **Total DTA** |  |  |  | **250,000** |
| **Net DTL** |  |  |  | **1,375,000** |

**Purchase price allocation**

| Component | Amount (CU) |
| --- | --- |
| Book net identifiable assets | 4,000,000 |
| PP&E step-up | 1,000,000 |
| Inventory step-up | 500,000 |
| Customer relationships | 3,000,000 |
| Developed technology | 2,000,000 |
| Litigation liability | (600,000) |
| **Fair value of net identifiable assets before deferred tax** | **9,900,000** |
| Deferred tax liabilities | (1,625,000) |
| Deferred tax assets | 250,000 |
| **Net identifiable assets after deferred tax** | **8,525,000** |
| Consideration | 12,000,000 |
| **Goodwill** | **3,475,000** |
| Goodwill if deferred tax were ignored | 2,100,000 |

$$\Delta \text{Goodwill} = 3{,}475{,}000 - 2{,}100{,}000 = 1{,}375{,}000 = \text{Net DTL}$$

**Journal entry (consolidated, at acquisition)**

| Account | Debit | Credit |
| --- | --- | --- |
| Identifiable net assets at fair value (before deferred tax) | 9,900,000 |  |
| Deferred tax asset | 250,000 |  |
| Goodwill | 3,475,000 |  |
| Deferred tax liability |  | 1,625,000 |
| Cash |  | 12,000,000 |

**Year 1 unwinding.** Customer relationships amortize over 10 years (300,000), technology over 5 years (400,000), the PP&E step-up depreciates over 10 years (100,000), and all inventory is sold (500,000).

$$\text{Additional book expense} = 300{,}000 + 400{,}000 + 100{,}000 + 500{,}000 = 1{,}300{,}000$$



$$\text{DTL released} = 1{,}300{,}000 \times 25\% = 325{,}000$$

| Account | Debit | Credit |
| --- | --- | --- |
| Deferred tax liability | 325,000 |  |
| Deferred income tax expense (benefit) |  | 325,000 |

**Output**

The 325,000 CU deferred tax benefit offsets the tax effect of the extra book expense, so the effective tax rate on operating profit stays at the statutory 25%. Goodwill of 3,475,000 is not amortized and does not unwind. It is tested for impairment under the relevant standard.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 280" width="700" height="280" role="img">
<title>Goodwill Before and After Deferred Taxes, CU (svg_diagram)</title>
<rect width="700" height="280" fill="#ffffff" />
<text x="350" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Goodwill Before and After Deferred Taxes, CU (svg_diagram)</text>
<text x="180" y="94" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">Goodwill ignoring</text>
<text x="180" y="110" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">deferred tax</text>
<rect x="190" y="78" width="252" height="44" fill="#1f77b4" />
<text x="316" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">2,100,000</text>
<text x="180" y="174" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">Goodwill including</text>
<text x="180" y="190" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">deferred tax</text>
<rect x="190" y="158" width="252" height="44" fill="#1f77b4" />
<rect x="442" y="158" width="165" height="44" fill="#d62728" />
<text x="316" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">2,100,000</text>
<text x="524" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#ffffff">1,375,000</text>
<text x="400" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Total goodwill with deferred tax = 3,475,000</text>
<rect x="190" y="246" width="14" height="14" fill="#1f77b4" />
<text x="210" y="258" font-family="Arial, sans-serif" font-size="12" fill="#222222">Goodwill before deferred tax</text>
<rect x="430" y="246" width="14" height="14" fill="#d62728" />
<text x="450" y="258" font-family="Arial, sans-serif" font-size="12" fill="#222222">Increase from net DTL</text>
</svg>

---

### Worked Example B: Tax-Deductible Goodwill (US GAAP)

**Example**

A US GAAP acquirer completes an asset acquisition accounted for as a business combination. Tax rate 25%.

- Tax-deductible goodwill, $TG = 4{,}000{,}000$ CU, amortized over 15 years for tax.
- Book goodwill before goodwill-related deferred tax, $BG_0 = 3{,}000{,}000$ CU.

**Component analysis**

| Component | Amount | Deferred Tax |
| --- | --- | --- |
| Component 1 (lesser of book and tax goodwill) | 3,000,000 | None |
| Component 2 (excess of tax over book goodwill, before the DTA effect) | 1,000,000 | DTA, solved simultaneously |

$$DTA = \frac{0.25\,(4{,}000{,}000 - 3{,}000{,}000)}{1 - 0.25} = 333{,}333$$



$$\text{Book goodwill after DTA} = 3{,}000{,}000 - 333{,}333 = 2{,}666{,}667$$

**Check:** excess of tax over book goodwill is $4{,}000{,}000 - 2{,}666{,}667 = 1{,}333{,}333$, and $1{,}333{,}333 \times 25\% = 333{,}333$.

**Subsequent years.** Tax amortization is $4{,}000{,}000 / 15 = 266{,}667$ per year. Book goodwill remains 2,666,667 (no amortization, ignoring impairment).

| End of Year | Tax Base of Goodwill | Book Goodwill | Difference | Deferred Tax |
| --- | --- | --- | --- | --- |
| 0 | 4,000,000 | 2,666,667 | Deductible 1,333,333 | DTA 333,333 |
| 1 | 3,733,333 | 2,666,667 | Deductible 1,066,666 | DTA 266,667 |
| 5 | 2,666,667 | 2,666,667 | None | None |
| 6 | 2,400,000 | 2,666,667 | Taxable 266,667 | DTL 66,667 |
| 10 | 1,333,333 | 2,666,667 | Taxable 1,333,334 | DTL 333,333 |
| 15 | 0 | 2,666,667 | Taxable 2,666,667 | DTL 666,667 |

**Output**

The DTA at acquisition reverses over the first five years, and a DTL then builds as tax amortization continues past the book carrying amount. Deferred tax expense recognized each year does not match cash taxes, because tax amortization reduces cash taxes while goodwill is held at a constant book amount. The DTL reverses only on impairment, disposal, or a similar event, which complicates realizability analyses (see the treatment of indefinite-lived DTLs above).

---

### Worked Example C: Measurement-Period Adjustment

**Example**

Using Example A, within six months the acquirer receives a final valuation report. It supports a customer relationships fair value of 3,400,000 CU (rather than 3,000,000) based on facts that existed at the acquisition date.

| Account | Debit | Credit |
| --- | --- | --- |
| Customer relationships | 400,000 |  |
| Deferred tax liability ($400{,}000 \times 25\%$) |  | 100,000 |
| Goodwill |  | 300,000 |

$$\text{Revised goodwill} = 3{,}475{,}000 - 300{,}000 = 3{,}175{,}000$$

**Output**

Because the information relates to acquisition-date facts and arises within the measurement period, goodwill is adjusted and no amount is recognized in income. If the same valuation change had arisen after the measurement period, or from post-acquisition events, the effect would flow through earnings (and any resulting deferred tax through income tax expense).

---

### Worked Example D: Acquirer's Valuation Allowance Release

**Example**

An acquirer has a deferred tax asset of 300,000 CU, fully offset by a valuation allowance because of cumulative losses. After acquiring the target in Example A, the combined group files a consolidated return. The target's 1,625,000 CU of DTLs will reverse over the same period and provide taxable income that supports realization of the acquirer's DTA. Management concludes that the full 300,000 CU of the acquirer's allowance is no longer required.

| Account | Debit | Credit |
| --- | --- | --- |
| Valuation allowance (contra deferred tax asset) | 300,000 |  |
| Income tax expense (deferred benefit) |  | 300,000 |

**Output**

The release is recognized in **income tax expense** and is not recorded as part of acquisition accounting, so goodwill is unaffected (ASC 805-740-30-3, IAS 12.67). The benefit appears as a discrete reconciling item in the effective tax rate reconciliation. Because the release depends on forecasts and on how the combination changes taxable income sources, it warrants documented evidence and independent review.

---

### IFRS and US GAAP Comparison

| Topic | IFRS (IFRS 3 and IAS 12) | US GAAP (ASC 805-740 and ASC 740) |
| --- | --- | --- |
| Recognition basis | Deferred tax per IAS 12 on assets acquired and liabilities assumed | Deferred tax per ASC 740, exception to the fair value principle |
| Non-deductible goodwill | No DTL on initial recognition of goodwill | No DTL on non-deductible goodwill |
| Tax-deductible goodwill | Compare tax base with carrying amount. DTA if probable and not subject to the initial recognition exception for DTLs (IAS 12.32A) | Two-component approach with simultaneous equation for excess tax goodwill |
| Acquired DTA recoverability | Recognized to the extent probable | Recognized in full, then valuation allowance if more likely than not not realized |
| Acquirer's own DTA effect | Profit or loss | Income tax expense |
| Acquiree DTA recognized after the acquisition date | Reduces goodwill within the measurement period if from acquisition-date facts, otherwise profit or loss | Same pattern |
| Uncertain tax positions | IAS 12 and IFRIC 23 | ASC 740-10 (two-step) |
| Initial recognition exemption for asset acquisitions | Applies to non-business-combination transactions that affect neither accounting nor taxable profit. It does not apply to transactions giving rise to equal taxable and deductible differences (2021 amendment) | No general exemption. The simultaneous equation method adjusts the asset's cost for deferred tax |
| Discounting | Prohibited | Prohibited |
| Pillar Two | Mandatory temporary exception from recognizing and disclosing deferred taxes related to Pillar Two income taxes | No equivalent specific exception [Inference: treated like an alternative minimum tax, with the top-up tax generally recognized when incurred] |

---

### Recent Developments

- **2021 amendment to IAS 12.** The amendments narrowed the scope of the recognition exemption in paragraphs 15 and 24 so that it no longer applies to transactions that, on initial recognition, give rise to equal taxable and deductible temporary differences. This matters for acquisitions that are **not** business combinations, such as an asset acquisition that creates both an asset and a related decommissioning or lease liability. [ifrs](https://www.ifrs.org/issued-standards/list-of-standards/ias-12-income-taxes/)
- **Pillar Two (IAS 12 amendments, May 2023).** As an exception to IAS 12, an entity neither recognizes nor discloses information about deferred tax assets and liabilities related to Pillar Two income taxes. Acquirers do not recognize deferred taxes for such top-up taxes when allocating the purchase price under IFRS. Targeted disclosures are required. [blogspot](https://ifrslibrary.blogspot.com/2025/12/ias12.html)
- **US tax legislation.** Notable US corporate provisions enacted in 2025 include restoration of 100% bonus depreciation and a new Section 174A reinstating expensing for domestic research and experimental expenditures. Such rules change the tax bases of acquired tangible and intangible assets and the pattern of reversal of temporary differences, which can alter the deferred taxes recorded at acquisition and the recoverability of acquired attributes [Inference: effects are deal- and entity-specific]. [bdo](https://arch.bdo.com/One-big-beautiful-bill-income-tax-accounting3)
- **ASU 2023-09 (US GAAP).** For public business entities it is effective for fiscal years beginning after December 15, 2024, and for other entities for annual periods beginning after December 15, 2025. It expands rate reconciliation disclosures, which can present acquisition-related items (such as valuation allowance changes and non-deductible items) by category. [rsmus](https://www.rsmus.com/insights/financial-reporting/fasb-issues-final-standard-on-income-tax-disclosures)

---

### Disclosure

| Requirement | Content |
| --- | --- |
| Business combination note | Acquisition-date amounts recognized for major classes of assets and liabilities (including deferred tax), goodwill and its tax deductibility, and the main factors making up goodwill |
| Measurement period | Provisional amounts, and nature and amount of measurement-period adjustments |
| Income tax note | Deferred tax balances by type of temporary difference, valuation allowance and changes (US GAAP), unrecognized deductible differences and tax losses (IFRS), carryforwards and expiries |
| Rate reconciliation | Effects of acquisition-related items such as valuation allowance changes, non-deductible goodwill impairment, and tax rate changes |
| Uncertain tax positions | Acquisition-date amounts and subsequent changes where material |
| Tax-deductible goodwill | The amount expected to be deductible for tax (under US GAAP business combination disclosures) |

---

### Forensic Accounting Perspective

Purchase price allocations contain many judgments (fair values, useful lives, tax bases, recoverability of attributes). Deferred taxes amplify them, because each judgment affects goodwill, future amortization, and future tax expense. Misstatement can arise from error or from intent, for example to shift value between goodwill (not amortized) and amortizable intangibles, or to build reserves that are later released into earnings.

#### Red Flags

| Indicator | Possible Explanation | Forensic Response |
| --- | --- | --- |
| Net DTL recorded is far below the tax rate times fair value step-ups | Omitted or understated DTL, or an unsupported assumption of tax step-up | Recompute from the allocation and confirm tax bases to the deal structure and tax filings |
| DTL recorded where the structure provides a tax step-up (or no DTL where none exists) | Wrong tax basis assumption | Inspect the purchase agreement, elections, and tax allocation schedules |
| Unusually high goodwill relative to consideration or to peers, with low amortizable intangibles | Allocation to non-amortizing goodwill to improve post-deal earnings | Review the valuation report, useful lives, and negotiation history |
| Oversized acquisition-date reserves (contingent liabilities, uncertain tax positions) reversed through income after the measurement period | "Cookie jar" reserves | Trace reserve movements, evidence at the acquisition date, and timing of releases |
| Large acquired DTA with a low or no valuation allowance despite the acquiree's loss history | Optimistic realizability that reduces goodwill | Test forecasts, attribute limitations, and the acquired DTL reversal schedule |
| Valuation allowance release on the acquirer's own DTAs soon after closing | Earnings management using the acquisition as justification | Examine the evidence, forecasts, and timing relative to targets |
| Measurement-period adjustments to goodwill that cluster at year end or involve items that look post-acquisition | Misclassification to avoid expense | Compare the support to acquisition-date facts |
| Frequent adjustments late in or after the one-year window | Misuse of the measurement period | Review the dates of information receipt and approvals |
| Book purchase price allocation inconsistent with the tax allocation (for example, US asset acquisition statement) | Different values for book and tax without explanation | Compare to the filed allocation forms and valuations |
| Deferred tax computed at a single group rate across jurisdictions | Rate error | Recompute by entity and jurisdiction |

#### Analytics

**Implied deferred tax rate on step-ups:**

$$\tau_{\text{implied}} = \frac{DTL_{\text{recorded}}}{\sum \text{Fair value step-ups without a tax base increase}}$$

A figure materially below the applicable blended rate warrants explanation.

**Goodwill share of consideration:**

$$GS = \frac{\text{Goodwill}}{\text{Consideration}}$$

Compare to peers and prior deals by the same acquirer. A high ratio is not wrongdoing on its own [Inference: it can reflect genuine synergies].

**Deferred tax unwind ratio** (post-acquisition consistency):

$$UR_t = \frac{\text{Deferred tax benefit on acquired items}_t}{\tau \times \text{Amortization and depreciation of step-ups}_t}$$

A ratio far from 1 suggests inconsistent tax basis or rate assumptions.

**Post-measurement-period release intensity:**

$$RI = \frac{\text{Post-period releases of acquisition-date reserves}}{\text{Pre-tax income}}$$

#### Substantive Procedures

1. **Rebuild the allocation.** Recompute fair value, tax base, temporary difference, deferred tax, and goodwill by legal entity.
2. **Verify tax bases.** Agree to the purchase agreement, structure memoranda, elections (for example, US Section 338 or 336(e) type elections), tax returns, and tax asset registers.
3. **Test the goodwill treatment.** Confirm tax deductibility of goodwill, and recompute the component analysis and simultaneous equation under US GAAP, or tax base comparison under IFRS.
4. **Assess acquired attributes.** Verify NOL and credit amounts, expiries, and ownership-change limitations, and test recoverability against forecasts and the reversal schedule.
5. **Evaluate valuation allowance decisions.** Distinguish the acquiree's DTAs (acquisition accounting) from the acquirer's own (income), and check the evidence at each date.
6. **Test the measurement period.** For each adjustment, inspect the date and nature of the new information and whether it relates to acquisition-date facts.
7. **Track reserves.** Roll forward acquisition-date tax reserves and indemnification assets, and test releases against settlements, statute expiries, and correspondence.
8. **Compare book and tax allocations.** Reconcile the book allocation with the allocation reported to tax authorities.
9. **Test rates.** Confirm the rates used by jurisdiction, and check for enacted or substantively enacted changes around closing.
10. **Review disclosures.** Compare the business combination note, income tax note, and rate reconciliation to the underlying schedules.

---

### Practitioner Checklist

- [ ] Determine the deal structure and any tax elections that affect post-transaction tax bases.
- [ ] List all identifiable assets and liabilities at fair value by legal entity and jurisdiction.
- [ ] Obtain tax bases from tax law, returns, and registers.
- [ ] Compute temporary differences and apply the correct enacted rate to each.
- [ ] Apply the goodwill exception, and for tax-deductible goodwill apply the framework-specific approach.
- [ ] Assess recoverability of acquired DTAs and the effect on the acquirer's own DTAs.
- [ ] Identify attribute limitations (ownership change, separate return rules).
- [ ] Recognize acquired uncertain tax positions and indemnification assets.
- [ ] Complete the allocation within the measurement period and classify later changes correctly.
- [ ] Reassess deferred taxes after tax law or rate changes and recompute unwinding schedules.
- [ ] Complete all disclosures and reconcile to the rate reconciliation.

---

**Conclusion**

Deferred taxes in business combinations link acquisition accounting to tax law. Fair value measurement of the acquiree's net assets, set against largely unchanged tax bases in a share deal, produces temporary differences that must be recorded at the acquisition date and that change goodwill. The goodwill exception, the treatment of tax-deductible goodwill, the recoverability of acquired attributes, and the measurement-period rules together determine how much of the effect passes through goodwill and how much through earnings. Because these outcomes depend on valuation judgments, tax basis data, and forecasts, the area carries meaningful misstatement and earnings-management risk. Forensic review should concentrate on the tax basis assumptions, the goodwill and intangible split, the realizability of acquired attributes, the timing and nature of post-acquisition adjustments, and the release of acquisition-date reserves.

**Related Topics**

- Temporary Differences and Tax Bases
- Deferred Tax Asset Recoverability and Valuation Allowance
- Uncertain Tax Positions under IFRIC 23 and ASC 740
- Outside Basis Differences and the Indefinite Reversal Exception
- Net Operating Losses and Ownership-Change Limitations
- Purchase Price Allocation and Identifiable Intangible Valuation
- Goodwill Impairment and Deferred Taxes
- Asset Acquisitions and the Simultaneous Equation Method
- Pillar Two Global Minimum Tax Accounting
- Effective Tax Rate Reconciliation and Analysis
- Forensic Examination of Acquisition Accounting