## Concentration Test and Asset Acquisitions


### Overview and Purpose

When an entity acquires a set of activities and assets, the first accounting question is whether the set is a **business** (acquisition method) or an **asset or group of assets** (asset acquisition). The **concentration test**, also called the **screen**, is a quick, optional-or-mandatory first filter introduced by the IASB's 2018 *Definition of a Business* amendments to IFRS 3 and by FASB ASU 2017-01. It asks whether substantially all of the fair value of the gross assets acquired is concentrated in a single identifiable asset or a group of similar identifiable assets. If so, the set is **not a business**, and no further assessment is made.

The consequences of failing to meet the screen versus meeting it are substantial:

| Outcome | Accounting model |
| --- | --- |
| Screen met | Asset acquisition: cost accumulation and allocation, no goodwill, transaction costs capitalised |
| Screen not met | Proceed to the elements test (input plus substantive process); if a business, apply the acquisition method |

For forensic accountants, the screen is a high-judgment area. The numerator (a single asset or a group of "similar" assets), the denominator (gross assets), and the fair values are all estimates, and small changes can flip the conclusion and therefore the reported earnings, goodwill, and expense recognition.

Paragraph and codification references below are indicative, so verify them against the current IFRS Accounting Standards, the FASB Codification, and SEC rules.

### Authoritative Sources

| Area | IFRS | US GAAP / SEC |
| --- | --- | --- |
| Concentration test | IFRS 3.B7A–B7C | ASC 805-10-55-5A to 55-5C |
| Definition of a business | IFRS 3 Appendix A, B7–B12D | ASC 805-10-20; 805-10-55-3A to 55-6 |
| Asset acquisition recognition and measurement | IFRS 3.2(b); IAS 16; IAS 38; IAS 2 | ASC 805-50-15, 805-50-25, 805-50-30 |
| Transaction costs in asset acquisitions | IAS 16.16(b), IAS 38.27 (directly attributable costs) | ASC 805-50-30-1 (capitalised) |
| Acquired IPR&D | IAS 38.25–32 | ASC 730-10-25-2(c); ASC 805-50-30-1 and 805-50-55 |
| Deferred taxes | IAS 12.15(b), 12.24 (initial recognition exemption) | ASC 740-10-25-51 to 55 (simultaneous equations) |
| Contingent consideration | IAS 37, IFRS 9, IAS 38 (policy-dependent) | ASC 805-50-30-7 and related; ASC 450, ASC 815, ASC 480 |
| SEC significance and pro forma | Not applicable | Regulation S-X Rules 3-05, 11-01(d) |
| Variable interest entities that are not businesses | Not applicable | ASC 810-10-30-3 and 30-4 |

### Core Definitions

| Term | Meaning |
| --- | --- |
| **Concentration test** | A screen that is met when substantially all of the fair value of the gross assets acquired is concentrated in a single identifiable asset or group of similar identifiable assets |
| **Gross assets acquired** | Total assets acquired, measured at fair value, **excluding** cash and cash equivalents, deferred tax assets, and goodwill resulting from the effect of deferred tax liabilities |
| **Single identifiable asset** | Any asset or group of assets that would be recognised and measured as a single identifiable asset in a business combination, including tangible assets attached to others and related intangibles that are not separable in substance |
| **Similar identifiable assets** | Assets of the same class that have similar risk characteristics in managing and creating outputs |
| **Asset acquisition** | The acquisition of an asset or group of assets that does not constitute a business |
| **Cost accumulation model** | Recognises the acquired assets and liabilities at the cost paid, including capitalised transaction costs, allocated by relative fair value |
| **Relative fair value allocation** | Allocation of total cost to the acquired identifiable assets and liabilities in proportion to their fair values |
| **Simultaneous equations method** | US GAAP approach to deferred taxes in an asset acquisition, in which deferred tax and the asset's carrying amount are solved together because each depends on the other |
| **Initial recognition exemption** | IAS 12.15(b) and 12.24 exemption that prevents recognition of deferred tax on temporary differences arising at initial recognition of an asset or liability in a transaction that is not a business combination and affects neither accounting nor taxable profit |
| **Elements test** | The assessment of whether the set includes at least an input and a substantive process that together significantly contribute to the ability to create outputs |

### Position of the Screen in the Business Definition

```mermaid
flowchart TD
    A["Acquisition of a set of activities and assets"] --> B{"Is the transaction in scope? Not a JV formation, common control combination, or investment entity transaction"}
    B -- No --> C["Apply the specific exclusion model"]
    B -- Yes --> D{"Concentration test: substantially all fair value of gross assets in a single asset or group of similar assets? IFRS optional election, US GAAP required"}
    D -- Yes --> E["Not a business: asset acquisition"]
    D -- "No, or IFRS election not made" --> F{"Elements test: input plus substantive process that together significantly contribute to outputs?"}
    F -- No --> E
    F -- Yes --> G["Business: acquisition method"]
    E --> H["Cost accumulation, relative fair value allocation, no goodwill, capitalised transaction costs"]
```

Key sequencing points:

- The screen is applied **first**. Where it is met, the set is not a business **even if** it includes employees, processes, or revenue-producing contracts.
- Under **IFRS 3**, the entity may elect, transaction by transaction, whether to apply the screen. It may go directly to the elements test.
- Under **ASC 805**, applying the screen is **required** and precedes the elements test.
- A set that fails the screen is **not automatically a business**. It must still pass the elements test.

### Mechanics of the Concentration Test

#### Step 1: Determine Gross Assets Acquired

The fair value of gross assets acquired is computed by excluding certain items:

| Included | Excluded |
| --- | --- |
| Fair value of all identifiable assets acquired (tangible, intangible, financial) | Cash and cash equivalents |
| Fair value of intangible assets, including in-place leases and IPR&D | Deferred tax assets |
| Receivables, inventories, property, equipment | Goodwill arising from the effects of deferred tax liabilities |

A practical shortcut, widely used by practitioners, derives the figure from consideration:

$$GA = C + NCI + PHI + L - \left(Cash + DTA\right)$$

where:

- $C$ is the fair value of consideration transferred.
- $NCI$ is the fair value of any non-controlling interest.
- $PHI$ is the fair value of any previously held interest.
- $L$ is the fair value of liabilities assumed, excluding deferred tax liabilities.
- $Cash$ is cash and cash equivalents acquired.
- $DTA$ is deferred tax assets acquired.

Omitting deferred tax liabilities from $L$ is the usual means of excluding goodwill arising from their effects. [Inference] The shortcut approximates the standard's wording and can differ where a deferred tax liability is recognised, so the exact computation should follow a documented policy. The formula assumes fair value of consideration and liabilities are reliably measurable and no bargain purchase arises.

#### Step 2: Identify the Single Asset or Group of Similar Assets

**Single identifiable asset.** A group of assets that would be recognised as one asset in a business combination qualifies. The standards cite:

- A tangible asset that is attached to, and cannot be physically removed and used separately from, another tangible asset without incurring significant cost or significant diminution in utility or fair value (for example land and a building).
- An identifiable intangible asset together with a related tangible asset, such as a building and the in-place leases relating to it. Under ASC 805, in-place lease intangibles are explicitly included with the building. IFRS reaches a comparable conclusion through the related-asset logic. [Inference]

**Similar identifiable assets.** Assets that are of the same class and have similar risk characteristics in managing and creating outputs.

| Generally similar | Generally not similar |
| --- | --- |
| Multiple buildings of the same type (for example residential apartments) with their in-place leases | A tangible asset and an intangible asset |
| Multiple compounds in the same development phase and therapeutic area, under common risk profiles [Inference] | Identifiable intangibles of different classes (for example brand versus customer relationships) |
| A portfolio of financial assets of the same class and risk | A financial asset and a non-financial asset, or different classes of financial assets |
| Fleet of similar vessels or aircraft | Tangible assets of different classes (for example inventory versus manufacturing equipment) |
|  | Assets of the same class but significantly different risk characteristics (for example IPR&D at very different clinical stages, or properties in unrelated regions with different tenant profiles) |

The similarity conclusion considers the nature of each asset and its risk characteristics, including the risk associated with managing the asset and with creating outputs. It must be applied consistently and documented.

#### Step 3: Compute the Concentration Ratio

$$CR = \frac{FV_{S}}{GA}$$

where $FV_S$ is the fair value of the single identifiable asset or group of similar identifiable assets. The standards use the phrase "substantially all" and provide **no numeric threshold**. [Inference] Practice commonly treats approximately 90% or more as meeting the test, with some entities and auditors using a firm-specific policy such as 85%–95%. The threshold is a convention and not a rule, and conclusions near it warrant additional analysis.

Define headroom relative to the entity's policy threshold $\theta$:

$$H = CR - \theta$$

#### Step 4: Draw the Conclusion

| Result | Consequence |
| --- | --- |
| $CR \ge \theta$ (substantially all concentrated) | Not a business: asset acquisition. No elements test |
| $CR < \theta$ | Screen not met. Proceed to the elements test |

### Interaction With the Elements Test

If the screen is not met (or not elected under IFRS), the entity assesses whether the set includes **at least an input and a substantive process** that together significantly contribute to the ability to create outputs.

- **No outputs at the acquisition date.** The process is substantive only if it is critical to developing or converting an acquired input into outputs, and the inputs include an organised workforce with the necessary skills, knowledge, or experience, and other inputs the workforce could develop or convert into outputs.
- **Outputs present.** The process is substantive if it is critical to continued production of outputs and the inputs include an organised workforce able to perform it, **or** it significantly contributes to continued production of outputs and is unique, scarce, or cannot be replaced without significant cost, effort, or delay.
- The market participant replacement test is no longer used. The assessment is made on the set **as acquired**.
- Under IFRS 3.B12D, the presence of goodwill is a rebuttable indicator that the acquired process is substantive. The ASC does not contain an equivalent explicit indicator. [Unverified]

Failing the elements test also results in an asset acquisition.

### Accounting for Asset Acquisitions

#### Recognition and Initial Measurement

| Element | US GAAP (ASC 805-50) | IFRS (IFRS 3.2(b), IAS 16, IAS 38) |
| --- | --- | --- |
| Overall approach | Cost accumulation and relative fair value allocation | Allocation of cost to identifiable assets and liabilities by relative fair value (IFRS 3.2(b)) |
| Cost basis | Cash paid plus fair value of other consideration, plus capitalised transaction costs | Purchase price plus directly attributable costs |
| Transaction costs | Capitalised (ASC 805-50-30-1) | Capitalised if directly attributable to the asset (IAS 16.16, IAS 38.27) |
| Allocation | Relative fair value of identifiable assets acquired and liabilities assumed. Cash is not allocated; liabilities assumed are measured at fair value or under other GAAP | Relative fair value, subject to the carrying requirements of other standards |
| Goodwill | Not recognised | Not recognised |
| Bargain purchase gain | Not recognised; excess of fair value over cost is allocated pro rata to qualifying non-financial assets | Not recognised; same allocation outcome in practice [Inference] |
| Assets not meeting recognition criteria | Not recognised separately | IAS 38 recognition criteria must be met |
| Non-controlling interest | Measured at its share of the cost basis allocated, not at fair value with goodwill [Inference] | Same treatment through the cost model |
| Pre-existing relationships | Evaluated for settlement | Evaluated for settlement |

#### Allocation Mechanics

Let total cost be $K$ (consideration plus capitalised costs), and let $FV_j$ be the fair value of non-financial identifiable asset $j$. After removing financial assets and liabilities at fair value (or the amount prescribed by other standards), the residual cost allocated to non-financial assets is:

$$K_{NF} = K - \left(\sum FV_{fin\,assets} - \sum FV_{liabilities}\right)$$

The allocation to each non-financial asset is:

$$K_j = K_{NF} \times \frac{FV_j}{\sum_{i \in NF} FV_i}$$

If $K_{NF}$ is less than the sum of non-financial fair values (a bargain), the allocation is pro rata, which reduces each asset's carrying amount below its fair value. Under US GAAP, the allocation excludes financial assets (other than those requiring fair value), deferred tax assets, assets held for sale, and similar items that are measured under other GAAP, and these amounts are not scaled down.

#### Deferred Taxes in Asset Acquisitions

**US GAAP: simultaneous equations method (ASC 740-10-25-51 to 55).** Because the acquirer's basis difference arises on acquisition, the deferred tax liability depends on the asset's book basis, which itself depends on the deferred tax liability. With tax basis $T$, rate $\tau$, and cost to be allocated (before gross-up) $K'$:

$$A = K' + DTL, \qquad DTL = \tau\,(A - T)$$

Solving:

$$A = \frac{K' - \tau T}{1 - \tau}, \qquad DTL = \tau\,(A - T)$$

The gross-up increases the asset's carrying amount, and goodwill is not recognised.

**IFRS: initial recognition exemption (IAS 12.15(b), 12.24).** Deferred tax is not recognised on temporary differences arising at initial recognition of an asset or liability in a transaction that is not a business combination and that affects neither accounting profit nor taxable profit. [Inference] Amendments to IAS 12 effective 1 January 2023 narrowed the exemption for transactions that give rise to equal taxable and deductible temporary differences (for example leases and decommissioning obligations), so the exemption's scope should be confirmed against the current text.

#### Contingent Consideration

- **US GAAP.** Contingent consideration in an asset acquisition is generally recognised when the contingency is resolved and payment is probable and estimable (liability-classified under ASC 450 and similar) or when payment is due, unless the arrangement is a derivative under ASC 815 or a liability under ASC 480. When recognised, it is added to the cost of the assets. [Inference] Variable payments that depend on future activity may be treated as period expenses by some entities, depending on facts.
- **IFRS.** There is no specific guidance. Entities develop a policy under IAS 8, typically either recognising a liability at acquisition (financial liability under IFRS 9, remeasured through profit or loss, or as a cost adjustment) or recognising when the payment becomes probable. [Inference] The policy must be applied consistently and disclosed.

#### Acquired IPR&D

| Framework | Treatment in an asset acquisition |
| --- | --- |
| IFRS | Capitalised as an intangible asset under IAS 38 if recognition criteria are met (probable economic benefits and reliable measurement are generally presumed satisfied for separately acquired assets), then amortised from the date available for use |
| US GAAP | Expensed immediately if it has **no alternative future use** (ASC 730-10-25-2(c)); capitalised if it has an alternative future use |

The asymmetry means the same acquisition can produce a large immediate charge under US GAAP and a capitalised asset under IFRS.

### Worked Example 1: Screen Met, Real Estate Acquisition

Sigma Corp. acquires 100% of the shares of RealCo for $86,000,000 in cash. RealCo's only asset of substance is an office building with in-place leases. Sigma incurs $1,000,000 of transaction costs. RealCo has no employees besides a part-time manager and no deferred taxes.

| RealCo item | Fair value |
| --- | --- |
| Office building (including in-place lease intangible, treated as a single identifiable asset) | $140,000,000 |
| Receivables | $2,000,000 |
| Cash | $8,000,000 |
| Mortgage payable | ($60,000,000) |
| Accounts payable | ($4,000,000) |

**Gross assets**

- Via asset list, excluding cash: $140{,}000{,}000 + 2{,}000{,}000 = 142{,}000{,}000$.
- Via formula: $86{,}000{,}000 + 64{,}000{,}000 - 8{,}000{,}000 = 142{,}000{,}000$.

**Concentration ratio**

$$CR = \frac{140{,}000{,}000}{142{,}000{,}000} = 98.6\%$$

The ratio is substantially all of gross assets, so the screen is met and the set is **not a business**.

**Cost allocation**

- Total cost: $86,000,000 + $1,000,000 = $87,000,000.
- Net fair value of financial items: $2,000,000 + $8,000,000 - $60,000,000 - $4,000,000 = ($54,000,000).
- Cost allocated to the building: $87{,}000{,}000 - (-54{,}000{,}000) = 141{,}000{,}000$, because the building is the only non-financial asset.

**Output**



```
Dr Office building and in-place leases     141,000,000
Dr Receivables                               2,000,000
Dr Cash                                      8,000,000
   Cr Mortgage payable                                60,000,000
   Cr Accounts payable                                 4,000,000
   Cr Cash paid (86,000,000 consideration + 1,000,000 costs)  87,000,000
```

Debits equal $151,000,000 and credits equal $151,000,000.

| Comparison | Business combination | Asset acquisition |
| --- | --- | --- |
| Goodwill | $0 | $0 |
| Building carrying amount | $140,000,000 | $141,000,000 |
| Transaction cost expense | $1,000,000 | $0 |

### Worked Example 2: Similar Assets Judgment, Portfolio Acquisition

Tau Properties acquires a portfolio of 12 single-tenant retail properties and a separate management platform for $310,000,000. All fair values are listed below, and no deferred taxes arise.

| Item | Fair value |
| --- | --- |
| 12 retail properties with in-place leases (same class, similar tenants and risk) | $270,000,000 |
| Property management software and workforce (assembled) | $18,000,000 |
| Brand and trade name | $12,000,000 |
| Receivables | $5,000,000 |
| Cash | $5,000,000 |
| Liabilities assumed | ($0) |

**Gross assets (excluding cash)**: $270{,}000{,}000 + 18{,}000{,}000 + 12{,}000{,}000 + 5{,}000{,}000 = 305{,}000{,}000$.

**Concentration ratio**

$$CR = \frac{270{,}000{,}000}{305{,}000{,}000} = 88.5\%$$

**Sensitivity**

| Policy threshold $\theta$ | Headroom $H$ | Conclusion |
| --- | --- | --- |
| 85% | +3.5% | Screen met: asset acquisition |
| 90% | -1.5% | Screen not met: proceed to elements test |
| 95% | -6.5% | Screen not met |

The conclusion depends on the entity's documented threshold, which highlights the importance of a policy defined before the transaction. Because the properties are single-tenant retail with comparable tenants, the similar-assets judgment is reasonable. If five of the properties were distressed or in unrelated regions with different risk, the numerator would fall.

[Inference] Where the screen is not met, the elements test follows. The acquired workforce manages leasing and property operations, which may be a substantive process for an entity with outputs, so the set could be a business.

### Worked Example 3: Deferred Taxes in an Asset Acquisition (US GAAP)

Upsilon Inc. acquires all the shares of EquipCo for $10,000,000 in cash. The screen is met, because EquipCo's sole asset is specialised equipment. The equipment has a tax basis of $6,000,000, there are no other assets or liabilities, and the tax rate is 25%. Transaction costs are zero.

**Simultaneous equations**

$$A = \frac{K' - \tau T}{1 - \tau} = \frac{10{,}000{,}000 - 0.25 \times 6{,}000{,}000}{1 - 0.25} = \frac{8{,}500{,}000}{0.75} = 11{,}333{,}333$$



$$DTL = 0.25 \times (11{,}333{,}333 - 6{,}000{,}000) = 1{,}333{,}333$$

**Check:** $A = K' + DTL = 10{,}000{,}000 + 1{,}333{,}333 = 11{,}333{,}333$.

**Output**



```
Dr Equipment                       11,333,333
   Cr Deferred tax liability                  1,333,333
   Cr Cash                                   10,000,000
```

Debits equal $11,333,333 and credits equal $11,333,333. No goodwill is recorded. If the transaction were a business combination, the deferred tax liability would be $0.25 \times (10{,}000{,}000 - 6{,}000{,}000) = 1{,}000{,}000$ and the residual would be recognised as goodwill. Under IFRS, an entity may apply the initial recognition exemption in suitable circumstances so that no deferred tax liability is recorded and the equipment is recognised at $10,000,000. [Inference] Whether the exemption applies depends on the facts, including whether the temporary difference is considered to arise at initial recognition.

### Worked Example 4: Allocation With Multiple Non-Financial Assets and a Bargain Element

Omega Co. acquires a set that fails to be a business for lack of a substantive process. The purchase price is $54,000,000 and transaction costs are $2,000,000. There are no deferred taxes.

| Item | Fair value |
| --- | --- |
| Land | $20,000,000 |
| Buildings | $30,000,000 |
| Trade receivables (financial) | $6,000,000 |
| Trade payables (financial) | ($4,000,000) |

- Total cost $K = 54{,}000{,}000 + 2{,}000{,}000 = 56{,}000{,}000$.
- Net financial items: $6{,}000{,}000 - 4{,}000{,}000 = 2{,}000{,}000$.
- Cost for non-financial assets: $K_{NF} = 56{,}000{,}000 - 2{,}000{,}000 = 54{,}000{,}000$.
- Non-financial fair value: $20{,}000{,}000 + 30{,}000{,}000 = 50{,}000{,}000$. The cost exceeds fair value by $4,000,000.

**Allocation**

- Land: $54{,}000{,}000 \times 20/50 = 21{,}600{,}000$.
- Buildings: $54{,}000{,}000 \times 30/50 = 32{,}400{,}000$.

**Output**



```
Dr Land                           21,600,000
Dr Buildings                      32,400,000
Dr Trade receivables               6,000,000
   Cr Trade payables                           4,000,000
   Cr Cash (54,000,000 + 2,000,000)           56,000,000
```

Debits equal $60,000,000 and credits equal $60,000,000. If the same set were a business, the excess would produce goodwill of $54,000,000 - $52,000,000 = $2,000,000 (consideration of $54,000,000 less net identifiable assets of $52,000,000), and transaction costs of $2,000,000 would be expensed.

If instead the price were $44,000,000 (so $K_{NF} = 44{,}000{,}000 - 0 \ldots$), the shortfall would be allocated pro rata and no gain recognised. The pro rata reduction illustrates why a bargain purchase gain is only available in a business combination.

### Worked Example 5: IPR&D Asset Acquisition (US GAAP versus IFRS)

Zeta Pharma acquires 100% of NovaBio for $300,000,000 in cash and incurs $6,000,000 of transaction costs. NovaBio holds one Phase III compound (IPR&D, fair value $280,000,000, no alternative future use) and laboratory equipment (fair value $20,000,000). There are no liabilities, no deferred taxes, and no employees.

**Screen**

$$CR = \frac{280{,}000{,}000}{300{,}000{,}000} = 93.3\%$$

The screen is met, so the transaction is an asset acquisition.

**Allocation**

- Total cost: $306,000,000.
- IPR&D: $306{,}000{,}000 \times 280/300 = 285{,}600{,}000$.
- Equipment: $306{,}000{,}000 \times 20/300 = 20{,}400{,}000$.

**Output**

| Item | US GAAP | IFRS (if IAS 38 criteria met) |
| --- | --- | --- |
| IPR&D | Expensed immediately: $285,600,000 | Capitalised: $285,600,000 |
| Equipment | $20,400,000 | $20,400,000 |
| Acquisition-date expense | $285,600,000 | $0 |
| Subsequent treatment | None | Impairment test until available for use, then amortised |

Had the set been a business combination under US GAAP, $280,000,000 of IPR&D would be capitalised as an indefinite-lived asset, $6,000,000 of transaction costs expensed, and no $285,600,000 charge recorded. This asymmetry explains the scrutiny of the screen in life sciences transactions.

### Specific Considerations

#### Single Identifiable Asset: Related Assets

- **Land and building.** Treated as a single asset because the building cannot be removed without destroying value.
- **Building and in-place lease.** Considered one asset (explicit under US GAAP).
- **Equipment and installation or integrated software.** Often a single asset if inseparable in substance. [Inference] Where software can be used on other hardware, it may be a separate asset.
- **Licence and related know-how or patents.** May be a single asset if they are used together and cannot be separated without significant loss. [Inference]
- **Mineral rights and related permits.** Often grouped, subject to the facts.

#### Interaction With Variable Interest Entities (US GAAP)

For a VIE that is not a business, the primary beneficiary applies ASC 810-10-30 and not ASC 805, and there is no goodwill. Initial measurement uses fair value of assets and liabilities (with related-party differences adjusted) in most cases. [Inference] The business-or-not conclusion applies the same screen and elements test.

#### Acquisitions Through Share Purchases of Corporate Wrappers

Acquiring shares of a corporate wrapper that holds a single asset can still be an asset acquisition. The consequences differ from a direct asset purchase because of embedded deferred taxes, which the simultaneous equations method (US GAAP) or the initial recognition exemption (IFRS) addresses.

#### Step Acquisitions

If control is gained in stages over an entity that is **not** a business, the previously held interest is not remeasured through profit or loss. The cost of the asset group includes the cost of each tranche. The business test is performed when control is obtained. [Inference] The treatment of the previously held interest under the equity method or fair value depends on the applicable standard.

#### SEC Reporting Overlay

SEC registrants separately evaluate acquisitions under Regulation S-X. Rule 11-01(d) applies its own definition of a business, which considers continuity of revenue-producing activity and the acquisition of facilities, workforce, distribution systems, customer base, operating rights, production techniques, or trade names. An asset acquisition under ASC 805 may still require Rule 3-05 financial statements, and the converse may also occur.

### Disclosure Requirements

| Item | IFRS | US GAAP |
| --- | --- | --- |
| Nature of the acquisition and judgments | IAS 1.122 where significant judgments were applied, such as the business-versus-asset conclusion | Significant judgments and critical accounting estimates, particularly for registrants |
| Cost and allocation | Applicable IAS 16, IAS 38 and IAS 7 disclosures | ASC 805-50-50: description of the transaction, total cost, and cost allocation by major class |
| Cash flow | Acquisition of assets presented as investing cash flows; non-cash consideration disclosed under IAS 7.43 | Cash paid presented in investing activities; non-cash consideration disclosed |
| IPR&D expensed | Not applicable (capitalised) | Expense separately identified when material, with an explanation |
| Contingent consideration | Policy and amounts recognised | Terms, maximum and minimum amounts, and basis of recognition |
| Transaction costs capitalised | Within the cost of the asset | Same, where significant |

### Recent and Emerging Developments

- **IFRS 3 *Definition of a Business* amendments (2018).** Introduced the optional concentration test and refined the minimum requirements, effective for acquisitions on or after 1 January 2020.
- **ASU 2017-01.** Introduced the required screen in US GAAP and the same elements-test framework.
- **IAS 12 amendment (2021), deferred tax related to assets and liabilities arising from a single transaction.** Narrowed the initial recognition exemption for transactions that give rise to equal taxable and deductible temporary differences, effective for annual periods beginning on or after 1 January 2023.
- **ASU 2023-05 and ASC 805-60.** Joint venture formations, which are outside both the screen and the acquisition method for the investor, but apply a fair-value-based new basis in the joint venture's own financial statements for JVs formed on or after 1 January 2025.
- **ASU 2025-03.** Acquirer determination when the acquiree is a VIE that is a business. [Unverified] Effective date and transition should be confirmed.
- **IASB project on Business Combinations: Disclosures, Goodwill and Impairment.** [Unverified] The status of finalisation and the effective date should be confirmed.
- **Standard-setter research on asset acquisition accounting.** [Unverified] No comprehensive IFRS guidance on asset acquisition accounting exists. Practice diversity, especially on contingent consideration and deferred taxes, continues, and status should be confirmed.

### Forensic Accounting Perspective

#### Why the Screen Is a High-Risk Area

| Motive | Mechanism |
| --- | --- |
| Avoid goodwill and future impairment | Value a single asset high enough to meet the screen |
| Avoid transaction cost expense | Conclude that the set is an asset acquisition so that costs are capitalised |
| Avoid contingent consideration remeasurement through profit or loss | Account for contingent payments under asset acquisition guidance |
| Take a one-off IPR&D charge excluded from non-GAAP earnings (US GAAP) | Pass the screen to expense IPR&D, then add back as non-recurring |
| Avoid an IPR&D charge (US GAAP) | Conclude that a business exists to capitalise IPR&D |
| Avoid SEC reporting obligations | Conclude that a set is an asset acquisition under S-X even though it has operations |
| Reduce depreciation | Allocate more cost to land or non-depreciable assets |
| Create bargain purchase gain | Fail the screen intentionally and value assets high to recognise a gain |

#### Red Flags

- Concentration ratios that sit within a few percentage points of the policy threshold, especially where valuation inputs are judgmental.
- A change in valuation between preliminary and final reports that lifts the single asset's value without a corresponding change in facts.
- "Similar" groupings that combine assets with different risk characteristics, such as different clinical stages or therapeutic areas, to reach the threshold.
- A valuation specialist engaged after the accounting conclusion rather than before it.
- A transaction press release that describes "acquisition of a platform, team, and customers", while the accounting memo concludes the set is an asset acquisition.
- Acquisitions with significant employee counts and processes that were nevertheless accounted for as asset acquisitions.
- Repeated asset acquisitions from the same seller or related sellers, each below SEC significance thresholds.
- Immediate IPR&D charges followed by large non-GAAP add-backs, with compensation based on adjusted measures.
- Asset-heavy balance sheets with no goodwill despite multiple acquisitions of operating entities.
- Accounting policy for the IFRS screen elected only where it gives the preferred result.
- Technical memoranda dated after closing or after audit queries.
- Pro rata cost allocation that systematically favours non-depreciable assets (land) and underweights short-lived assets.

#### Analytical Procedures

1. **Reperform the concentration ratio** under alternative reasonable fair values and groupings. Define a sensitivity range:

$$CR_{\min} = \frac{FV_S - \delta_S}{GA + \delta_{GA}}, \qquad CR_{\max} = \frac{FV_S + \delta_S}{GA - \delta_{GA}}$$

where $\delta_S$ and $\delta_{GA}$ are reasonable valuation tolerances. If the policy threshold lies inside $[CR_{\min}, CR_{\max}]$, the conclusion is sensitive and requires stronger documentation.

2. **Test similarity.** Confirm that the grouped assets share a class and risk profile, and examine whether grouping choices were made after the valuations.

3. **Test gross assets.** Verify that cash, deferred tax assets, and goodwill from deferred tax liabilities were excluded, and that liabilities and deferred taxes were not netted incorrectly.

4. **Reperform the elements test** where the screen is met under a narrow margin, and examine whether employee data, contracts, and workflows indicate a substantive process.

5. **Compare to deal documents.** Read the board packages, term sheets, diligence materials, integration plans, and investor presentations for descriptions of acquired capabilities.

6. **Quantify the alternative classification.** Compute the difference in earnings, assets, goodwill, deferred taxes, and compensation metrics under the alternative classification, and compare to covenants and bonus targets.

7. **Trace post-acquisition behaviour.** Review retention of key employees, continuity of operations, integration costs, and subsequent impairments. These facts do not change the acquisition-date conclusion but test its reasonableness.

8. **Review capitalised costs.** Verify that capitalised transaction costs are directly attributable and not period costs, and that contingent payments tied to employment are expensed as compensation, not capitalised.

9. **Assess deferred tax.** Recompute the simultaneous equations (US GAAP) or confirm the IFRS exemption's applicability.

10. **Compare with peers** and with the registrant's own history to identify unusual classification rates.

11. **Review auditor and SEC correspondence** concerning the business-versus-asset conclusion.

#### Indicative Manipulation Patterns

| Pattern | Detection cue |
| --- | --- |
| Valuation stretched to meet the screen | Single-asset fair value rises between preliminary and final report with no change in facts |
| Splitting a deal | Adjacent purchases from the same seller, each assessed separately |
| Opportunistic similarity grouping | Group definitions change from deal to deal |
| Selective IFRS election | Screen elected only where it produces the desired result |
| Contingent consideration reclassification | Earn-outs for employment services treated as purchase price |
| Backdated memorandum | File metadata and approval dates later than closing |
| Allocation to non-depreciable assets | Land share rises relative to fair value appraisals |
| IPR&D "no alternative use" assertion | Compound marketed internally as a platform with alternative uses |

### Governance and Documentation

- **Pre-closing technical accounting memorandum** covering scope, the screen, the elements test, the valuation approach, the threshold policy, alternative conclusions, and approvals.
- **Documented policy** for the numeric threshold, similarity criteria, the IFRS election, and the treatment of contingent consideration and transaction costs.
- **Valuation specialist involvement** early, with the same assumptions used for the screen and the allocation.
- **Audit committee review** of significant or borderline classifications.
- **Auditor evaluation.** Auditors treat the classification as a significant judgment and test it under ISA 540 (Revised) and PCAOB AS 2501, with valuation specialists where appropriate.
- **Controls** over deal identification, linked transactions, valuation, and capitalisation of costs.
- **Retention of evidence** such as employee rosters, contract schedules, and due diligence reports for the acquisition date.

### Common Pitfalls

- Assuming that acquiring a legal entity or an operating asset is always a business combination.
- Including cash, deferred tax assets, or goodwill from deferred tax liabilities in gross assets.
- Skipping the screen under US GAAP, or performing it after the elements test.
- Treating the screen as failed because employees were acquired, when the screen was already met.
- Grouping intangible assets of different classes, or IPR&D compounds with different risk profiles, as "similar" without support.
- Using a different threshold in different deals without a documented rationale.
- Forgetting that failing the screen does not by itself create a business.
- Capitalising transaction costs in a business combination, or expensing them in an asset acquisition.
- Recognising goodwill or a bargain purchase gain in an asset acquisition.
- Ignoring the simultaneous equations method (US GAAP) or the scope of the initial recognition exemption (IFRS).
- Failing to treat employment-linked contingent payments as compensation expense.
- Neglecting the separate SEC S-X definition of a business.
- Evaluating whether a market participant could supply missing processes, which is no longer permitted.
- Using hindsight about post-closing events to change the acquisition-date classification.

**Key Points**

- The concentration test asks whether substantially all of the fair value of gross assets acquired is concentrated in a single identifiable asset or a group of similar identifiable assets. It is optional under IFRS and required under US GAAP, and it is applied before the elements test.
- Gross assets exclude cash and cash equivalents, deferred tax assets, and goodwill arising from deferred tax liabilities. No numeric threshold is defined, and practice commonly uses approximately 90%.
- A set that meets the screen is not a business and is accounted for as an asset acquisition: cost accumulation, relative fair value allocation, capitalised transaction costs, no goodwill, and no bargain purchase gain.
- A set that fails the screen proceeds to the elements test and is a business only if it has an input and a substantive process.
- Deferred taxes (simultaneous equations under US GAAP; initial recognition exemption under IFRS), contingent consideration, and acquired IPR&D are treated differently from business combinations and across frameworks.
- Forensic work focuses on sensitivity of the ratio, the similarity grouping, the timing and independence of valuations, the alignment of the conclusion with deal documents and SEC reporting, and the earnings effect of the alternative classification.

**Conclusion**

The concentration test is a gatekeeper between the acquisition method and the cost accumulation model for asset acquisitions. It is simple to describe but depends on three estimates: the fair value of the single asset or group, the fair value of gross assets, and the judgment on similarity. Because the outcome shifts goodwill, transaction costs, IPR&D, contingent consideration, deferred taxes, and bargain purchase gains, it is a recurrent focus of auditors, regulators, and forensic accountants. A defensible conclusion rests on a pre-defined policy, independent valuation, documented similarity analysis, sensitivity testing near the threshold, and consistency with how management describes the transaction to investors.

**Related Topics**

- Scope of IFRS 3 and ASC 805 and the definition of a business
- The elements test: inputs, substantive processes, and organised workforce
- Cost accumulation and relative fair value allocation in asset acquisitions
- Deferred taxes in asset acquisitions: simultaneous equations and the initial recognition exemption
- Acquired IPR&D under US GAAP and IFRS
- Contingent consideration and compensation in asset acquisitions
- Business combinations under common control and predecessor accounting
- Joint venture formations (ASC 805-60) and IFRS 11 joint arrangements
- Reverse acquisitions and SPAC mergers
- Goodwill and bargain purchase gains in business combinations
- Regulation S-X Rules 3-05 and 11-01 significance and pro forma requirements
- Valuation review and purchase price allocation fraud schemes
- Non-GAAP adjustments for acquisition-related charges