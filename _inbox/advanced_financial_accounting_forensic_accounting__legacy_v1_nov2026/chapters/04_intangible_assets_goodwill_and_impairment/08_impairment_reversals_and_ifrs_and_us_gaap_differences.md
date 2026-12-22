## Impairment Reversals and IFRS and US GAAP Differences


### Purpose and Scope

An **impairment reversal** is the recognition of a recovery in the carrying amount of an asset that was previously written down for impairment. It is the most consequential divergence between IFRS Accounting Standards and US GAAP in the impairment of non-financial assets.

- **IFRS** (IAS 36 *Impairment of Assets*) permits reversal for all assets except goodwill, subject to a ceiling.
- **US GAAP** (ASC 360, ASC 350) treats an impairment loss as establishing a *new cost basis* and generally prohibits restoration, with a few narrow exceptions.

This reference covers:

- the IFRS reversal mechanics, including cash-generating units and revalued assets
- the US GAAP new-cost-basis principle and its exceptions
- a side-by-side comparison
- worked numerical examples with journal entries
- analytical and forensic implications
- recent standard-setting developments

Paragraph references are given for orientation. Verify them against the current IFRS Accounting Standards and the FASB Codification, because jurisdictional endorsement and amendments can change the text that applies to a given entity.

### Foundational Concepts

**Key Points**

- **Carrying amount (CA):** the amount at which an asset is recognized after deducting accumulated depreciation or amortization and accumulated impairment losses.
- **Recoverable amount (RA), IFRS:** the higher of *fair value less costs of disposal* (FVLCD) and *value in use* (VIU), the present value of expected future cash flows from continuing use and eventual disposal.
- **Cash-generating unit (CGU), IFRS:** the smallest identifiable group of assets generating cash inflows largely independent of other assets or groups.
- **Asset group, US GAAP:** the lowest level at which identifiable cash flows are largely independent of other groups. This is the unit of account for held-and-used long-lived assets.
- **Reporting unit, US GAAP:** an operating segment or one level below it. This is the unit of account for goodwill.

IFRS impairment loss for an asset or CGU:

$$L_{IFRS}=\max\left(0,\ CA-RA\right),\qquad RA=\max\left(FVLCD,\ VIU\right)$$

US GAAP for held-and-used long-lived assets is a two-step approach. The asset group first fails the recoverability test if

$$\sum_{t=1}^{n}CF_t<CA$$

where $CF_t$ are *undiscounted* expected cash flows from use and eventual disposition. If it fails, the loss is $L_{GAAP}=CA-FV$.

US GAAP goodwill, after ASU 2017-04, is a one-step comparison:

$$L_{GW}=\min\left(CA_{RU}-FV_{RU},\ GW\right)$$

where $CA_{RU}$ and $FV_{RU}$ are the carrying amount and fair value of the reporting unit, and $GW$ is the carrying amount of goodwill. The loss is capped at the goodwill balance.

### IFRS Framework for Reversals (IAS 36)

#### Annual Assessment and Indicators (IAS 36.110–113)

At the end of each reporting period an entity assesses whether any indication exists that an impairment loss recognized in prior periods for an asset *other than goodwill* may no longer exist or may have decreased. The indicators mirror the impairment indicators in reverse.

| Source | Indicator of potential reversal |
| --- | --- |
| External | Asset's market value has risen significantly |
| External | Favorable changes in technological, market, economic, or legal environment |
| External | Market interest rates or required rates of return have decreased, lowering the discount rate used for VIU |
| Internal | Favorable changes in the extent or manner of use (for example, an idle asset is brought back into use) |
| Internal | Plans to improve the asset's performance are now committed |
| Internal | Internal reporting shows economic performance better than expected |

- If no indicator exists, the entity does not need to estimate the recoverable amount for reversal purposes.
- If an indicator exists, the remaining useful life, depreciation method, or residual value may also need review and adjustment, even when no reversal is recognized (IAS 36.113).

#### Change-in-Estimates Requirement (IAS 36.114–116)

An impairment loss is reversed **if, and only if**, there has been a change in the estimates used to determine the recoverable amount since the last impairment loss was recognized. Examples of qualifying changes:

- a change in the basis of recoverable amount (FVLCD versus VIU)
- a change in the amount or timing of estimated cash flows, or in the discount rate, where VIU is the basis
- a change in the components of FVLCD

**Unwinding of the discount is not a reversal trigger.** VIU can exceed carrying amount simply because future inflows are nearer in time. The asset's service potential has not increased, so no reversal is recognized on that basis alone (IAS 36.116).

#### The Ceiling: Depreciated Historical Cost Limit (IAS 36.117)

The increased carrying amount may not exceed the carrying amount that would have been determined, net of depreciation or amortization, had no impairment loss been recognized in prior years. Let $HC_t$ be that hypothetical depreciated historical cost:

$$HC_t=C-\sum_{s=1}^{t}D_s^{orig}$$

where $C$ is original cost (less residual value where relevant) and $D_s^{orig}$ is depreciation computed on the original, unimpaired basis. Then:

$$CA_{max}=\min\left(RA_t,\ HC_t\right),\qquad R_t=\max\left(0,\ CA_{max}-CA_t^{pre}\right)$$

where $CA_t^{pre}$ is the carrying amount immediately before the reversal. Any excess of recoverable amount over $HC_t$ is an unrecognized gain. It is not treated as a reversal, because it would effectively capitalize internally generated value.

#### Recognition and Revalued Assets (IAS 36.119–120)

- **Cost model assets:** the reversal is recognized immediately in profit or loss.
- **Revalued assets** (IAS 16 or IAS 38 revaluation model): the reversal is treated as a revaluation increase. It is recognized in other comprehensive income (OCI) and increases the revaluation surplus. To the extent an impairment loss on the same asset was previously recognized in profit or loss, the reversal is also recognized in profit or loss up to that amount.

#### Depreciation After Reversal (IAS 36.121)

After a reversal, depreciation is adjusted prospectively to allocate the revised carrying amount, less residual value, over the remaining useful life:

$$D_{new}=\frac{CA_{post}-RV}{n_{rem}}$$

#### Cash-Generating Units (IAS 36.122–123)

A reversal for a CGU is allocated to the assets of the unit **except goodwill**, pro rata to their carrying amounts. Each asset's increase is capped at the lower of:

1. its recoverable amount, if determinable
2. the carrying amount that would have existed (net of depreciation) had no impairment been recognized

Any amount that cannot be allocated to a capped asset is reallocated pro rata to the other assets of the unit, again excluding goodwill:

$$R_i=R\times\frac{CA_i}{\sum_j CA_j},\qquad R_i\le\min\left(RA_i,\ HC_i\right)-CA_i$$

#### Goodwill: Prohibition (IAS 36.124–125)

An impairment loss recognized for goodwill is **never reversed** in a subsequent period. The rationale is that any later increase in the recoverable amount attributable to goodwill is more likely internally generated goodwill, which IAS 38 prohibits recognizing. Reversal would capitalize it.

#### Other IFRS Reversal Rules

| Area | Reversal treatment under IFRS |
| --- | --- |
| Inventories (IAS 2.33–34) | Write-down to NRV is reversed when NRV recovers, limited to the original write-down. The reversal reduces the cost of sales in the period it occurs. |
| Held for sale (IFRS 5.21–22) | A gain is recognized for later increases in fair value less costs to sell, limited to the cumulative impairment loss recognized under IFRS 5 *or* previously under IAS 36. |
| Contract costs (IFRS 15.104) | Impairment of capitalized costs to obtain or fulfil a contract is reversed up to the amount that would have been determined had no impairment been recognized. |
| Associates and joint ventures (IAS 28.40–43) | The investment is tested as a whole. Goodwill within it is not separately recognized, so reversal is recognized under IAS 36 to the extent the investment's recoverable amount increases. |
| Right-of-use assets (IFRS 16 with IAS 36) | Tested under IAS 36. Reversal is permitted under the same rules as owned assets. |
| Interim reporting (IFRIC 10) | Goodwill impairment recognized in an interim period, and impairment of equity instruments or financial assets carried at cost, are not reversed in later interim or annual statements. |
| Financial assets (IFRS 9) | Expected credit loss allowances move with credit risk, and favorable changes are recognized as impairment gains. This is a separate model from IAS 36. |

#### Disclosure (IAS 36.126, 129, 130)

For each class of assets, an entity discloses:

- reversals recognized in profit or loss and the line items affected
- reversals recognized in OCI

For each reportable segment where segment information is reported, it discloses reversals recognized in profit or loss and in OCI. For each material reversal, it discloses:

- the events and circumstances causing it
- the amount and the nature of the asset
- whether recoverable amount is FVLCD or VIU
- the basis, including the discount rate used

### US GAAP Framework: New Cost Basis Principle

#### Held-and-Used Long-Lived Assets (ASC 360-10-35-17 to 35-20)

After an impairment loss is recognized, the adjusted carrying amount becomes the asset's **new cost basis**, depreciated over the remaining useful life. **Restoration of a previously recognized impairment loss is prohibited.** This covers property, plant, equipment, finite-lived intangibles, and right-of-use assets, which ASC 842 directs to ASC 360 for impairment.

#### Goodwill (ASC 350-20-35-13)

After a goodwill impairment loss is recognized, the adjusted carrying amount is the new accounting basis, and subsequent reversal is prohibited. This matches IFRS for goodwill.

#### Indefinite-Lived Intangibles (ASC 350-30-35-18 to 35-20)

An entity may use an optional qualitative screen, then compares fair value to carrying amount. Any loss creates a new accounting basis, and subsequent reversal is prohibited. Under IFRS the same asset type would be eligible for reversal.

#### Where US GAAP Recognizes Recoveries

| Area | US GAAP treatment |
| --- | --- |
| Held for sale (ASC 360-10-35-38 to 35-45) | Measured at the lower of carrying amount and fair value less cost to sell. Subsequent increases in fair value less cost to sell are recognized as gains, limited to the cumulative loss previously recognized for write-downs to fair value less cost to sell. Practitioner guidance commonly reads this as excluding losses recognized *before* HFS classification, which is narrower than IFRS 5. |
| Reclassified back to held and used (ASC 360-10-35-44) | Measured at the lower of (a) carrying amount before HFS classification, adjusted for depreciation that would have been recognized, and (b) fair value at the date of the decision not to sell. |
| Inventory (ASC 330-10-35) | A write-down creates a new cost basis with no reversal. Interim exception under ASC 270-10-45-6: a recovery in a later interim period of the same fiscal year is recognized as a gain, limited to previously recognized losses. |
| Financial assets (ASC 326) | The CECL allowance for amortized-cost assets is adjusted each period, so favorable changes reduce credit loss expense. For AFS debt securities the allowance can be reduced, subject to fair value limits. |
| Equity securities without readily determinable fair value (ASC 321) | The measurement alternative records observable price changes, both up and down, after impairment assessment. This is a measurement-alternative mechanism, not an impairment reversal. |
| Contract costs (ASC 340-40-35) | Reversal of an impairment loss on capitalized contract costs is not permitted, unlike IFRS 15.104. |
| Equity-method investments (ASC 323-10-35-32 to 35-32A) | An other-than-temporary decline creates a new cost basis. The written-down amount is not restored for later recovery. |

#### Private Company Alternatives

- **Goodwill amortization (ASU 2014-02):** goodwill may be amortized over 10 years or less. It is tested only on a triggering event, and any loss still creates a new basis with no reversal.
- **Triggering-event evaluation (ASU 2021-03):** triggering events may be evaluated only as of the reporting date.
- **IFRS for SMEs:** goodwill is amortized, but impairment reversal is permitted for non-goodwill assets, in contrast to US GAAP.

### Comparison of IFRS and US GAAP

| Dimension | IFRS | US GAAP |
| --- | --- | --- |
| Primary guidance | IAS 36, IAS 2, IFRS 5 | ASC 360-10, ASC 350-20, ASC 350-30, ASC 330 |
| Unit of account (long-lived assets) | CGU | Asset group |
| Goodwill unit | CGU or group of CGUs, no larger than an operating segment before aggregation | Reporting unit (operating segment or one level below) |
| Impairment test (held and used) | One step: CA versus RA | Two steps: undiscounted recoverability, then fair value |
| Cash flow basis | Discounted (VIU) or market (FVLCD) | Undiscounted for recoverability, market-participant fair value for measurement |
| Loss measured against | Recoverable amount (higher of FVLCD and VIU) | Fair value |
| Qualitative screening | Not applicable; goodwill and indefinite-lived intangibles are tested annually, with limited carry-forward of prior calculations | Optional "step 0" for goodwill and indefinite-lived intangibles |
| Goodwill loss | Allocated first to goodwill, then pro rata to other assets; can exceed goodwill balance | Capped at the goodwill balance |
| Reversal, finite-lived and PP&E | Permitted, up to depreciated historical cost | Prohibited |
| Reversal, indefinite-lived intangibles | Permitted | Prohibited |
| Reversal, goodwill | Prohibited | Prohibited |
| Revaluation model available | Yes, PP&E and intangibles with an active market | No |
| Reversal on revalued assets | OCI surplus, with P&L only to the extent of prior P&L loss | Not applicable |
| Held-for-sale recoveries | Gain up to cumulative losses under IFRS 5 or prior IAS 36 | Gain up to cumulative write-down losses to fair value less cost to sell |
| Inventory | Reversal of NRV write-down up to original write-down | New cost basis; limited interim recovery within the same fiscal year |
| Contract costs | Reversal permitted | Reversal prohibited |
| Interim reporting | Reversal allowed except goodwill and certain cost-based financial assets (IFRIC 10) | No reversal of held-and-used assets |
| Post-impairment depreciation | Revised after reversal | Based on new cost basis, no upward revision |

**Key Points**

- The two frameworks agree that goodwill impairment is never reversed.
- The divergence is in finite-lived assets, indefinite-lived intangibles, inventory, and contract costs.
- Cumulative lifetime profit is the same; reversals change timing, not total lifetime expense.

### Decision Flow

```mermaid
flowchart TD
    A["Reporting date: asset previously impaired"] --> B{"Framework?"}
    B -->|IFRS| C{"Asset is goodwill?"}
    C -->|Yes| D["Reversal prohibited IAS 36.124"]
    C -->|No| E{"Indicators of reversal? IAS 36.111"}
    E -->|No| F["No recoverable amount estimate needed"]
    E -->|Yes| G["Estimate recoverable amount"]
    G --> H{"Change in estimates since last loss? IAS 36.114"}
    H -->|"No or only unwinding of discount"| F
    H -->|Yes| I["Compute ceiling: depreciated historical cost without impairment"]
    I --> J["Reversal = min of recoverable amount and ceiling, less current carrying amount"]
    J --> K{"Revalued asset?"}
    K -->|No| L["Recognize reversal in profit or loss"]
    K -->|Yes| M["OCI surplus, with P and L only to extent of prior P and L loss"]
    B -->|"US GAAP"| N{"Held for sale?"}
    N -->|Yes| O["Gain up to cumulative write-down to fair value less cost to sell"]
    N -->|No| P["New cost basis: restoration prohibited"]
```

### Carrying Amount Illustration

The following diagram plots the carrying amount of the machine used in the first worked example below. It compares an unimpaired path with the IFRS path (impairment then reversal) and the US GAAP path (impairment, no reversal).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 390" width="700" height="390" role="img">
<title>Carrying Amount Trajectory: IFRS Reversal vs US GAAP (svg_diagram)</title>
<rect x="0" y="0" width="700" height="390" rx="8" fill="#ffffff" stroke="#cccccc" />
<text x="350" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Carrying Amount Trajectory: IFRS Reversal vs US GAAP (svg_diagram)</text>
<g stroke="#e3e3e3" stroke-width="1">
<line x1="70" y1="50" x2="620" y2="50" />
<line x1="70" y1="107.5" x2="620" y2="107.5" />
<line x1="70" y1="165" x2="620" y2="165" />
<line x1="70" y1="222.5" x2="620" y2="222.5" />
<line x1="70" y1="280" x2="620" y2="280" stroke="#888888" />
</g>
<g font-family="Arial, sans-serif" font-size="11" fill="#333333" text-anchor="end">
<text x="62" y="54">800</text>
<text x="62" y="111.5">600</text>
<text x="62" y="169">400</text>
<text x="62" y="226.5">200</text>
<text x="62" y="284">0</text>
</g>
<g font-family="Arial, sans-serif" font-size="11" fill="#333333" text-anchor="middle">
<text x="70" y="298">20X3</text>
<text x="148.57" y="298">20X4</text>
<text x="227.14" y="298">20X5</text>
<text x="305.71" y="298">20X6</text>
<text x="384.29" y="298">20X7</text>
<text x="462.86" y="298">20X8</text>
<text x="541.43" y="298">20X9</text>
<text x="620" y="298">20X10</text>
<text x="345" y="318">Fiscal year-end</text>
</g>
<text x="20" y="165" font-family="Arial, sans-serif" font-size="11" fill="#333333" transform="rotate(-90 20 165)" text-anchor="middle">Carrying amount (thousands, USD)</text>
<line x1="70" y1="78.75" x2="70" y2="150.63" stroke="#888888" stroke-width="1.5" stroke-dasharray="4 3" />
<polyline fill="none" stroke="#888888" stroke-width="2" stroke-dasharray="6 4" points="70,78.75 148.57,107.5 227.14,136.25 305.71,165 384.29,193.75 462.86,222.5 541.43,251.25 620,280" />
<polyline fill="none" stroke="#d9480f" stroke-width="2.5" points="70,150.63 148.57,169.11 227.14,187.59 305.71,206.07 384.29,224.55 462.86,243.04 541.43,261.52 620,280" />
<polyline fill="none" stroke="#1f6feb" stroke-width="2.5" points="70,150.63 148.57,169.11 227.14,187.59 227.14,142 305.71,169.6 384.29,197.2 462.86,224.8 541.43,252.4 620,280" />
<text x="78" y="120" font-family="Arial, sans-serif" font-size="11" fill="#333333">Impairment (250)</text>
<text x="236" y="120" font-family="Arial, sans-serif" font-size="11" fill="#1f6feb">IFRS reversal +158.6</text>
<line x1="80" y1="341" x2="115" y2="341" stroke="#888888" stroke-width="2" stroke-dasharray="6 4" />
<text x="122" y="345" font-family="Arial, sans-serif" font-size="12" fill="#111111">No impairment (depreciated historical cost ceiling)</text>
<line x1="80" y1="358" x2="115" y2="358" stroke="#1f6feb" stroke-width="2.5" />
<text x="122" y="362" font-family="Arial, sans-serif" font-size="12" fill="#111111">IFRS: impairment, then reversal capped by ceiling</text>
<line x1="80" y1="375" x2="115" y2="375" stroke="#d9480f" stroke-width="2.5" />
<text x="122" y="379" font-family="Arial, sans-serif" font-size="12" fill="#111111">US GAAP: impairment, new cost basis, no reversal</text>
</svg>

### Worked Examples

#### Example 1: Single-Asset Reversal Under IFRS

A machine costs 1,000,000, has a 10-year life and no residual value, and is depreciated straight-line (100,000 per year). It was acquired 1 January 20X1.

**Example**

- **31 Dec 20X3:** CA = 700,000. RA = 450,000. Loss = 250,000. Remaining life is 7 years, so new depreciation is 450,000 / 7 = 64,285.71 per year.
- **31 Dec 20X5, before reversal:** CA = 450,000 − 2 × 64,285.71 = 321,428.57.
- **Ceiling at 31 Dec 20X5:** HC = 1,000,000 − 5 × 100,000 = 500,000.
- **RA at 31 Dec 20X5:** 480,000, due to improved cash flow estimates.

$$CA_{max}=\min\left(480{,}000,\ 500{,}000\right)=480{,}000,\qquad R=480{,}000-321{,}428.57=158{,}571.43$$

| Date | Journal entry |
| --- | --- |
| 31 Dec 20X3 | Dr Impairment loss (P&L) 250,000; Cr Accumulated impairment, machine 250,000 |
| 31 Dec 20X5 | Dr Accumulated impairment, machine 158,571.43; Cr Reversal of impairment loss (P&L) 158,571.43 |

From 20X6, depreciation becomes 480,000 / 5 = 96,000 per year. If RA had been 600,000, the reversal would have been capped at 500,000 − 321,428.57 = 178,571.43.

#### Example 2: The Same Asset Under US GAAP

Assume the asset fails the recoverability test in 20X3 and fair value is 450,000, so the loss is also 250,000. There is no reversal in 20X5. Depreciation continues at 64,285.71 per year until the carrying amount reaches zero.

**Output**

| Year-end | IFRS carrying amount | US GAAP carrying amount | IFRS minus US GAAP |
| --- | --- | --- | --- |
| 20X5 (post-reversal) | 480,000.00 | 321,428.57 | 158,571.43 |
| 20X6 | 384,000.00 | 257,142.86 | 126,857.14 |
| 20X7 | 288,000.00 | 192,857.14 | 95,142.86 |
| 20X8 | 192,000.00 | 128,571.43 | 63,428.57 |
| 20X9 | 96,000.00 | 64,285.71 | 31,714.29 |
| 20X10 | 0.00 | 0.00 | 0.00 |

Pre-tax income differs by year:

- **20X5:** IFRS income is higher by 158,571.43, the reversal gain.
- **20X6–20X10:** IFRS income is lower by 31,714.29 each year (96,000 − 64,285.71), the extra depreciation on the written-up base.
- **Cumulative total expense over 20X4–20X10** is 450,000 under both frameworks. The reversal changes timing, not lifetime expense.

**Analyst adjustment:** to convert an IFRS reporter to a US GAAP-equivalent basis, remove the reversal gain, add back the incremental depreciation on the reversed amount, and reduce equity (and deferred taxes) accordingly.

#### Example 3: CGU Reversal With Goodwill (IFRS)

**Example** (in thousands of currency units)

A CGU carries goodwill 200, plant 400, equipment 300, and a finite-lived patent 100, a total of 1,000. RA = 700, so the loss is 300.

| Asset | Pre-loss CA | Loss allocation | Post-loss CA |
| --- | --- | --- | --- |
| Goodwill | 200 | 200 (first) | 0 |
| Plant | 400 | 50 | 350 |
| Equipment | 300 | 37.5 | 262.5 |
| Patent | 100 | 12.5 | 87.5 |
| Total | 1,000 | 300 | 700 |

The remaining 100 is allocated pro rata over 800 (400 / 300 / 100). Remaining lives are plant 10 years, equipment 5, patent 5. After two years:

| Asset | Actual CA | Ceiling (no impairment) | Maximum increase |
| --- | --- | --- | --- |
| Plant | 280 | 320 | 40 |
| Equipment | 157.5 | 180 | 22.5 |
| Patent | 52.5 | 60 | 7.5 |
| Total | 490 | 560 | 70 |

**Scenario A: RA = 600.** The unconstrained reversal is 110. The pro rata amounts are plant 62.86, equipment 35.36, patent 11.79, and all exceed their caps. Each asset is capped, so the reversal recognized is **70**. The remaining 40 of headroom cannot go to goodwill, so goodwill stays at zero.

**Scenario B: RA = 530.** The unconstrained reversal is 40. The pro rata amounts are plant 22.86, equipment 12.86, patent 4.29, all within their caps, so the full **40** is recognized.

Under US GAAP, the goodwill loss of 200 and the 100 long-lived asset loss are permanent. US GAAP also sequences the tests, testing long-lived assets under ASC 360 *before* goodwill under ASC 350-20, so the allocation of the total loss can differ from IFRS.

#### Example 4: Revalued Asset

**Example**

A building is carried under the IAS 16 revaluation model. A revaluation surplus of 200 was previously recognized in OCI, bringing the carrying amount to 1,200. Depreciation is ignored for simplicity.

| Date | Event | Journal entry |
| --- | --- | --- |
| 20X2 | Impairment loss of 300, treated as a revaluation decrease | Dr Revaluation surplus (OCI) 200; Dr Impairment loss (P&L) 100; Cr Building 300 |
| 20X3 | Reversal of 250 (carrying amount rises from 900 to 1,150; the revaluation basis supports it) | Dr Building 250; Cr Reversal of impairment (P&L) 100; Cr Revaluation surplus (OCI) 150 |

The first 100 reverses the earlier P&L charge. The remaining 150 restores the OCI surplus.

#### Example 5: Inventory

**Example**

Inventory cost is 100,000, NRV falls to 80,000, and a write-down of 20,000 is recorded under both IAS 2 and ASC 330. NRV later recovers to 95,000 while the goods are still on hand.

| Framework | Treatment | Effect |
| --- | --- | --- |
| IFRS | Reversal of 15,000 as a credit to cost of sales | Carrying amount 95,000; later sale at 95,000 yields zero gross profit |
| US GAAP | No reversal (outside the interim same-fiscal-year exception) | Carrying amount 80,000; later sale at 95,000 yields gross profit of 15,000 |

Both frameworks recognize the same cumulative result over the full cycle. The timing differs.

#### Example 6: Held-for-Sale Write-Down and Recovery

**Example**

An asset with carrying amount 300 is classified as held for sale at fair value less costs to sell of 260, so the write-down is 40. The measure later rises to 290, then to 340.

| Date | FVLCTS | Gain | Carrying amount |
| --- | --- | --- | --- |
| Classification | 260 | (40) loss | 260 |
| Next period | 290 | 30 | 290 |
| Following period | 340 | 10 (capped; remaining cumulative loss) | 300 |

The gain is capped at the cumulative loss of 40, so total recovery cannot exceed 40. The result is the same under both frameworks when the 40 was recognized under the HFS write-down rules. The frameworks differ where an impairment was recognized *before* HFS classification, as noted in the comparison.

### Financial Statement and Analytical Effects

| Metric | Effect of an IFRS reversal versus US GAAP |
| --- | --- |
| Net income | Higher in the reversal year; lower thereafter from added depreciation |
| Equity | Higher while the written-up base remains |
| Assets | Higher carrying amount until fully depreciated |
| ROA and ROE | Reversal-year ratios can be flattered; later ratios are slightly depressed |
| Debt-to-equity | Lower, from higher equity |
| EBITDA | Usually excluded by analysts, because impairment and reversals are non-operating; covenant definitions vary |
| Deferred tax | Higher carrying amount may create or increase a taxable temporary difference, so the net income effect is tax-adjusted |

For cross-framework comparisons, an analyst typically removes reversal gains and recalculates depreciation, as in Example 2.

### Forensic Accounting Perspective

Reversals under IFRS are estimate-driven gains. They are therefore a natural vehicle for earnings management, particularly where bonuses, covenants, or earn-outs depend on reported profit. Impairment itself is a risk area under both frameworks, because it lowers future depreciation.

#### Common Schemes

| Scheme | Description |
| --- | --- |
| Big-bath then reversal | An oversized impairment in a poor year, with later reversal to smooth or boost earnings |
| Timing near thresholds | Reversals recognized just before covenant tests or bonus targets |
| Assumption manipulation | Inflated cash flows, reduced discount rate, or increased terminal growth to engineer VIU |
| Basis switching | Moving between VIU and FVLCD to generate an apparent change in estimates |
| Unit-of-account games | Merging CGUs or reallocating goodwill to mask impairments or create headroom |
| Unwinding as reversal | Recognizing a reversal solely from passage of time, contrary to IAS 36.116 |
| Ceiling breach | Reversal above depreciated historical cost |
| HFS reclassification | Using classification changes to access recovery gains |
| Useful life extension | Lengthening lives after impairment to reduce depreciation |

#### Detection Procedures

- Rebuild the ceiling schedule from the fixed-asset register, original cost, and the original depreciation schedule.
- Obtain the original impairment memo and compare assumptions then and now, including the discount rate, growth rates, and cash flow forecasts.
- Reconcile cash flow forecasts to board-approved budgets and back-test earlier forecasts for management bias.
- Benchmark the discount rate against peers and independent valuation inputs.
- Compare market capitalization with book equity as a plausibility check.
- Test manual journal entries around period end for unusual users, round amounts, and late posting.
- Examine P&L classification, since reversals netted into other income can obscure their size.
- Compare reversal frequency against peers and the entity's own history.

An illustrative screening metric is the reversal dependence ratio:

$$RDR_t=\frac{\text{Reversal gains}_t}{\text{Pre-tax income}_t}$$

The investigator chooses the screening threshold. It is not set by any standard. Securities regulators and enforcement bodies have repeatedly flagged impairment testing assumptions, so expect scrutiny of disclosures required by IAS 36.130 for material reversals.

### Recent and Emerging Developments

**Status of standard-setting projects (as of the most recent sources retrieved, mid-2026):**

- The IASB published the Exposure Draft *Business Combinations—Disclosures, Goodwill and Impairment* in March 2024. The IASB had earlier retained the impairment-only model for goodwill and chose not to reintroduce amortization. [ifrs](https://www.ifrs.org/content/ifrs/home/projects/work-plan/goodwill-and-impairment.html)
- In April 2026 the IASB discussed its proposal to remove from IAS 36 the requirement to exclude cash flows from uncommitted future restructurings and asset enhancements when calculating value in use. [ifrs](https://www.ifrs.org/projects/work-plan/goodwill-and-impairment)
- The IASB continued deliberating the proposals at its meeting of 21 July 2026. The project documentation indicates that the Board expects to redeliberate the Exposure Draft proposals and decide project direction in the second half of 2026. [ifrs](https://www.ifrs.org/content/ifrs/home/projects/work-plan/goodwill-and-impairment/)[ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2026/july/asaf/ap7-project-update.pdf)
- The FASB decided to add a project on goodwill impairment testing to its technical agenda, addressing the level at which goodwill is tested and the frequency of testing. Staff had recommended eliminating the annual testing requirement for public companies and moving testing to the operating segment level. [accountingtoday](https://www.accountingtoday.com/news/fasb-adds-project-on-goodwill-impairment)

[Inference] The retrieved project materials do not indicate any change to the prohibition of goodwill impairment reversals under either framework, nor any convergence on reversal of other assets. The IFRS and US GAAP reversal divergence is therefore expected to persist, but verify the current status before relying on this.

**Cryptoassets:** under US GAAP, in-scope cryptoassets are measured at fair value through net income (ASC 350-60, ASU 2023-08), so impairment and reversal concepts do not apply. Under IFRS, holders commonly apply IAS 38 or IAS 2, so IAS 36 reversal rules or IAS 2 NRV reversal can still be relevant. This illustrates how measurement model choice can dominate reversal outcomes.

### Common Pitfalls

- Treating a rising VIU from discount unwinding as a reversal trigger.
- Reversing impairment on goodwill, or allocating any CGU reversal to goodwill.
- Applying the ceiling to the *impaired* carrying amount rather than the hypothetical depreciated historical cost.
- Forgetting to adjust depreciation after a reversal.
- Recognizing the full reversal in P&L for a revalued asset instead of splitting between OCI and P&L.
- Assuming inventory write-downs are reversible under US GAAP outside the narrow interim exception.
- Overlooking that US GAAP held-for-sale gain recognition can be narrower than IFRS 5.
- Assuming the two frameworks produce different lifetime profit; they differ in timing.

### Practice Problems

**Problem 1.** A machine costing 800,000 with an 8-year life and no residual value is depreciated straight-line from 1 January 20X1. At 31 Dec 20X2, RA = 360,000. At 31 Dec 20X4, RA = 450,000. Compute the IFRS reversal and the US GAAP result.

**Solution.**

- At 31 Dec 20X2, CA = 600,000, so the loss is 240,000. Remaining life is 6 years, so depreciation is 60,000 per year.
- At 31 Dec 20X4, CA = 360,000 − 120,000 = 240,000.
- The ceiling is HC = 800,000 − 4 × 100,000 = 400,000.
- Maximum carrying amount = min(450,000, 400,000) = 400,000, so the **reversal is 160,000**. Depreciation becomes 400,000 / 4 = 100,000 per year, returning to the original path.
- Under US GAAP there is **no reversal**, and depreciation stays at 60,000 per year.

**Problem 2.** A CGU recognized a 50 goodwill impairment. Three years later its recoverable amount has increased substantially. How much of the goodwill loss can be reversed under IFRS and US GAAP?

**Solution.** Zero under both frameworks. Any increase is allocated only to other assets, subject to each asset's ceiling.

**Problem 3.** Inventory costing 500 is written down to NRV of 420. NRV recovers to 470 before the goods are sold. Compute the IFRS reversal and the US GAAP carrying amount, ignoring the interim exception.

**Solution.** IFRS reverses 50 (to 470, below the original cost of 500). US GAAP keeps the carrying amount at 420.

### Conclusion

Impairment reversals mark the sharpest divergence between IFRS and US GAAP in non-financial asset impairment. IFRS treats impairment as an estimate that can improve, recognizing recovery within a depreciated-historical-cost ceiling and excluding goodwill. US GAAP treats an impairment loss as a new cost basis and restricts recoveries to held-for-sale assets, certain financial assets, and a narrow interim inventory exception. Lifetime profit is generally the same under both frameworks, but timing, equity, and ratios differ. The discretion in IFRS reversal estimates also makes them a recurring focus in forensic analysis.

**Related Topics**

- IAS 36 value in use: cash flow forecasting, discount rate derivation, and the proposed removal of restructuring and enhancement exclusions
- Allocation of goodwill to CGUs and the impairment test headroom ("shielding") effect
- Held-for-sale classification and discontinued operations (IFRS 5 and ASC 205-20, ASC 360-10)
- Impairment of financial assets: IFRS 9 expected credit losses and US GAAP CECL (ASC 326)
- Revaluation model for PP&E and intangibles (IAS 16 and IAS 38)
- Deferred tax effects of impairment and reversal (IAS 12 and ASC 740)
- IFRS-to-US GAAP reconciliation and analyst adjustments for cross-border comparability
- Forensic analytics for impairment and reversal earnings management
- Business combination accounting and the goodwill and intangible assets project (IASB and FASB)