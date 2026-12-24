## Lessee Accounting under IFRS 16


### Overview and Objectives

IFRS 16 *Leases* (effective for annual periods beginning on or after 1 January 2019) replaced the dual finance-lease and operating-lease model for lessees with a **single on-balance-sheet model**. At commencement, a lessee recognizes:

- a **lease liability** for the present value of unpaid lease payments
- a **right-of-use (ROU) asset** representing its right to use the underlying asset during the lease term

Two optional **recognition exemptions** (short-term leases and low-value assets) allow off-balance-sheet expense treatment. Over the lease, the lessee accretes interest on the liability, depreciates the ROU asset, and remeasures the liability when specified changes occur.

This reference covers:

- initial and subsequent measurement
- remeasurement and lease modifications
- presentation and disclosure
- sale and leaseback from the seller-lessee's perspective
- interactions with other standards
- worked numerical examples
- forensic considerations and recent developments

**Key Points**

- The lessee model has no classification test: nearly every lease is accounted for as a financing of an asset purchase.
- The total expense profile is front-loaded because interest is highest when the liability is highest.
- Key judgments are the **lease term**, the **discount rate**, the determination of **in-substance fixed payments**, and the identification and separation of components.

### Model Overview

```mermaid
flowchart TD
    A["Contract is or contains a lease"] --> B{"Short-term or low-value, and exemption elected?"}
    B -->|Yes| C["Expense payments straight-line or other systematic basis"]
    B -->|No| D["Commencement date: recognize lease liability and ROU asset"]
    D --> E["Lease liability: present value of unpaid payments at implicit rate or IBR"]
    D --> F["ROU asset: liability plus prepayments less incentives plus direct costs plus restoration costs"]
    E --> G["Subsequent: accrete interest, reduce for payments"]
    F --> H["Subsequent: depreciate, test for impairment, cost model by default"]
    G --> I{"Reassessment or modification?"}
    H --> I
    I -->|Reassessment| J["Remeasure liability, adjust ROU asset"]
    I -->|Modification| K{"Separate lease?"}
    K -->|Yes| L["Account for as a new lease"]
    K -->|No| M["Remeasure at effective date, recognize gain or loss on scope decrease"]
    I -->|Neither| N["Continue; present and disclose"]
    J --> N
    L --> N
    M --> N
```

### Scope Refresher and Recognition Exemptions

A **lease** conveys the right to control the use of an identified asset for a period of time in exchange for consideration. A contract may contain lease and non-lease components. A lessee allocates consideration on a relative stand-alone price basis, or elects by class of underlying asset not to separate components.

The **lease term** is the non-cancellable period plus periods covered by extension options the lessee is reasonably certain to exercise and by termination options the lessee is reasonably certain not to exercise, capped by the enforceable period.

#### Exemptions (IFRS 16.5–8)

| Exemption | Conditions | Election level | Accounting |
| --- | --- | --- | --- |
| Short-term lease | Lease term of 12 months or less at commencement; no purchase option of any kind | By class of underlying asset | Expense straight-line or on another systematic basis |
| Low-value asset | Underlying asset is of low value when new, assessed in absolute terms regardless of the lessee's materiality; commonly benchmarked at about US$5,000 or less | Lease by lease | Expense straight-line or on another systematic basis |

Further points:

- A lease is not low-value if the asset is highly dependent on or interrelated with other assets, or if the lessee subleases or expects to sublease it.
- A lessee that applies the short-term exemption treats the lease as a new lease on a modification or on any change in lease term.
- A lessee may, but need not, apply IFRS 16 to leases of intangible assets, other than licensing rights within IAS 38 for items such as films, patents, and copyrights.

### Initial Measurement

#### Lease Liability (IFRS 16.26–27)

At the commencement date, the lessee measures the lease liability at the present value of lease payments **not paid at that date**.

**Lease payments included:**

- fixed payments, including in-substance fixed payments, less lease incentives receivable
- variable payments that depend on an index or a rate, initially measured using the index or rate at commencement
- amounts expected to be payable under residual value guarantees
- the exercise price of a purchase option, if reasonably certain to be exercised
- termination penalties, if the lease term reflects exercise of a termination option

**Not included:**

- variable payments that depend on usage, sales, or performance (expensed in the period the triggering event occurs)
- payments for non-lease components that are separated

$$LL_0=\sum_{t=1}^{n}\frac{P_t}{(1+r)^t}$$

where $P_t$ are the lease payments not yet paid at commencement (in arrears), $r$ is the discount rate, and $n$ is the number of periods. For payments in advance, the first payment is undiscounted and later payments are discounted by $(1+r)^{t-1}$.

#### In-Substance Fixed Payments

Payments that are variable in form but fixed in substance are included in the liability. Examples:

- payments structured as variable but with no genuine variability
- multiple payment sets where only one is realistic
- payments that are otherwise realistically unavoidable

#### Discount Rate (IFRS 16.26)

The lessee uses the **interest rate implicit in the lease** if it can be readily determined. Otherwise it uses its **incremental borrowing rate (IBR)**, which is the rate it would pay to borrow, over a similar term and with similar security, the funds needed to obtain an asset of similar value to the ROU asset in a similar economic environment.

A typical IBR build-up, shown here as an illustration:

| Component | Illustrative value |
| --- | --- |
| Reference risk-free rate for the lease term and currency | 3.5% |
| Credit spread for the lessee | 2.0% |
| Security and collateral adjustment | (0.5%) |
| Total IBR | 5.0% |

A single discount rate may be applied to a portfolio of leases with reasonably similar characteristics if the effects are not materially different from applying the standard lease by lease.

#### ROU Asset (IFRS 16.23–24)

$$ROU_0=LL_0+PP-LI+IDC+RC$$

where $PP$ is lease payments made at or before commencement, $LI$ is lease incentives received, $IDC$ is initial direct costs incurred by the lessee, and $RC$ is the estimate of costs to dismantle, remove, or restore the asset or site, unless incurred to produce inventories.

- **Initial direct costs** are incremental costs of obtaining the lease that would not have been incurred had the lease not been obtained.
- **Restoration costs** give rise to a provision under IAS 37. The discount unwinds through profit or loss.

### Subsequent Measurement

#### Lease Liability (IFRS 16.36–38)

The lessee:

1. increases the carrying amount to reflect **interest** at a constant periodic rate on the remaining balance
2. reduces the carrying amount for **payments made**
3. remeasures it to reflect reassessments or modifications

$$LL_t=LL_{t-1}\times(1+r)-P_t$$

Variable payments not included in the liability, and any other costs, are recognized in profit or loss in the period in which the triggering event or condition occurs.

#### ROU Asset (IFRS 16.29–35)

Under the **cost model**, the ROU asset is measured at cost less accumulated depreciation and impairment losses, adjusted for remeasurements of the lease liability.

- **Depreciation** follows IAS 16 principles. It runs from commencement to the earlier of the end of the asset's useful life and the end of the lease term. If ownership transfers by the end of the term, or the cost reflects a purchase option the lessee is reasonably certain to exercise, depreciation runs to the end of the useful life.
- **Impairment** is tested under IAS 36.
- **Investment property:** a ROU asset that meets the definition of investment property is measured under IAS 40, and if the lessee applies the fair value model to its investment property it applies it to those ROU assets.
- **Revaluation:** if the lessee applies the IAS 16 revaluation model to a class of property, plant and equipment, it may apply it to all ROU assets of that class.

### Remeasurement of the Lease Liability

After commencement, the lessee remeasures the liability for reassessments and changes in payments. The offsetting entry is to the ROU asset. If the ROU asset's carrying amount is reduced to zero and the liability falls further, the remaining reduction goes to profit or loss.

| Trigger | Discount rate | Paragraph |
| --- | --- | --- |
| Change in lease term | Revised | 40(a) |
| Change in assessment of a purchase option | Revised | 40(b) |
| Change in amounts expected payable under a residual value guarantee | Unchanged | 42(a) |
| Change in future payments from a change in an index or rate | Unchanged | 42(b) |
| Change in floating interest rate affecting payments | Revised, reflecting the changed rate | 43 |

The **revised discount rate** (paragraph 41) is the interest rate implicit in the lease for the remainder of the term if readily determinable, otherwise the IBR at the date of reassessment.

For index-linked payments, the lessee remeasures only when the adjustment to lease payments **takes effect**, that is, when the cash flows actually change.

### Lease Modifications (IFRS 16.44–46)

A **lease modification** is a change in the scope of a lease, or in the consideration, that was not part of the original terms.

```mermaid
flowchart TD
    A["Change in scope or consideration not part of original terms"] --> B{"Adds right to use one or more underlying assets?"}
    B -->|Yes| C{"Consideration increases by amount commensurate with stand-alone price?"}
    C -->|Yes| D["Separate lease: account as new lease, original lease unchanged"]
    C -->|No| E["Not a separate lease"]
    B -->|No| E
    E --> F["At effective date: allocate consideration, redetermine lease term, remeasure liability at revised rate"]
    F --> G{"Does the modification decrease scope?"}
    G -->|Yes| H["Reduce ROU asset proportionately, recognize gain or loss, then adjust ROU asset for remaining remeasurement"]
    G -->|No| I["Adjust ROU asset by the remeasurement"]
```

**Modification not accounted for as a separate lease:**

- The lessee allocates the modified consideration, determines the revised lease term, and remeasures the liability using a revised discount rate at the effective date of the modification.
- For modifications that decrease scope (partial or full termination), the lessee decreases the carrying amount of the ROU asset proportionately and recognizes in profit or loss a gain or loss reflecting that proportionate decrease.
- For all other modifications, the lessee adjusts the ROU asset by the remeasurement.

#### Extending a Lease Through an Original Option

Exercising an existing contractual option that was not previously included in the lease term is a **change in lease term** and a remeasurement, not a modification.

### Presentation (IFRS 16.47–50)

**Statement of financial position**

- ROU assets are presented separately or within the same line item as owned assets, with disclosure of which line items include them. ROU assets meeting the investment property definition are presented as investment property.
- Lease liabilities are presented separately or disclosed within other line items, with a current and non-current split.

**Statement of profit or loss**

- Depreciation and interest expense on the lease liability are presented separately. Interest is a component of finance costs and is not combined with depreciation.

**Statement of cash flows**

- The principal portion of lease payments is presented in **financing** activities.
- The interest portion follows the IAS 7 requirements for interest.
- Payments for short-term leases, low-value leases, and variable payments not included in the liability are presented in **operating** activities.

**IFRS 18 impact (effective 1 January 2027).** IFRS 18, which replaces IAS 1, applies to annual reporting periods beginning on or after 1 January 2027, with early application permitted. Under IFRS 18, interest expense and similar effects on liabilities not used to raise finance, such as lease liabilities, are included in the financing category regardless of the entity's main business activity, and related interest paid is presented in the cash flow category consistent with its profit or loss classification. [linkedin](https://bd.linkedin.com/in/jupitar-chakma-170409117)[pwc](https://www.pwc.lu/en/press/press-articles-2026/ifrs-18-alternative-investment-entities.html)

### Disclosure (IFRS 16.51–60)

The objective is to give users a basis to assess the effect of leases on financial position, performance, and cash flows. Required information includes the following.

| Disclosure | Detail |
| --- | --- |
| Tabular amounts for the period | Depreciation by class of underlying asset; interest expense on lease liabilities |
| Exempt lease expense | Short-term lease expense (excluding leases of one month or less); low-value lease expense |
| Variable payments | Variable lease payments not included in the lease liability |
| Subleasing | Income from subleasing ROU assets |
| Cash | Total cash outflow for leases |
| ROU assets | Additions during the period; carrying amount by class at period end |
| Sale and leaseback | Gains or losses from sale and leaseback transactions |
| Maturity analysis | Lease liabilities analyzed separately from other financial liabilities under IFRS 7 |
| Qualitative and additional information | Nature of leasing activities; exposure to future cash outflows not in the liability (variable payments, options, residual value guarantees, leases committed but not yet commenced); restrictions or covenants; sale and leaseback information |
| Low-value election | Disclose the fact if the exemption is applied |

### Sale and Leaseback: Seller-Lessee

The first step is to determine whether the transfer of the asset is a sale under IFRS 15.

**Transfer is a sale:**

- The seller-lessee measures the ROU asset at the proportion of the previous carrying amount of the asset that relates to the right of use retained.
- It recognizes only the amount of gain or loss related to the rights transferred to the buyer-lessor.
- If the sale is not at fair value, or lease payments are off-market, adjustments are made to measure the sale at fair value.

**Transfer is not a sale:**

- The seller-lessee continues to recognize the transferred asset and recognizes a financial liability under IFRS 9 equal to the transfer proceeds.

**2022 amendment (effective 1 January 2024):** Lease Liability in a Sale and Leaseback (Amendments to IFRS 16) was effective from 1 January 2024. The amendments require the seller-lessee to determine lease payments after the transaction in a way that does not recognize any gain or loss relating to the right of use it retains. This applies particularly to variable payments that do not depend on an index or rate. [grantthornton](https://grantthornton.at/globalassets/__shared__/25618-gti-navigating-the-changes-report-2025-final.pdf)

### Subleases

An intermediate lessor accounts for the head lease as a lessee and the sublease as a lessor. The sublease is classified by reference to the ROU asset arising from the head lease, not the underlying asset. A head lease cannot qualify for the low-value exemption if it is subleased or expected to be subleased.

### Interactions With Other Standards

| Standard | Interaction |
| --- | --- |
| IAS 36 | ROU assets are tested for impairment. Where a cash-generating unit includes ROU assets, lease liability payments are either excluded from cash flows with the liability in the carrying amount, or both are consistently excluded. |
| IAS 37 | Restoration obligations are provisions. A lease is not treated as onerous in the usual way, because the ROU asset is tested for impairment. |
| IAS 21 | A foreign-currency lease liability is a monetary item remeasured at the closing rate with exchange differences in profit or loss, while the ROU asset is a non-monetary item at historical rate. |
| IAS 12 | Amendments effective from 2023 clarify that the initial recognition exemption does not apply to leases that give rise to equal taxable and deductible temporary differences, so deferred tax is recognized on the ROU asset and the lease liability separately. |
| IAS 40 | ROU assets meeting the investment property definition are within IAS 40. |
| IFRS 9 | The lease liability is a financial liability subject to IFRS 9 derecognition requirements, which is relevant to rent concessions. |
| IFRS 7 | The maturity analysis for lease liabilities follows IFRS 7. |
| IAS 7 | Cash flow classification of principal and interest. |

### Worked Examples

#### Example 1: Full Lifecycle of a Lease

**Example**

A lessee enters a 5-year equipment lease with payments of 100,000 CU annually in arrears. The incremental borrowing rate is 6%, the lessor gives a 20,000 CU incentive in cash at commencement, the lessee pays 10,000 CU of initial direct costs, and it has a restoration obligation with a present value of 15,000 CU. Ownership does not transfer, and no purchase option applies.

$$LL_0=100{,}000\times\frac{1-1.06^{-5}}{0.06}=421{,}236$$



$$ROU_0=421{,}236-20{,}000+10{,}000+15{,}000=426{,}236$$

**Initial recognition**

| Account | Debit | Credit |
| --- | --- | --- |
| ROU asset | 426,236 |  |
| Cash (incentive received 20,000 less direct costs paid 10,000) | 10,000 |  |
| Lease liability |  | 421,236 |
| Provision for restoration |  | 15,000 |

**Liability schedule** (rounded to whole currency units, with the final-year interest adjusted by 1 to clear rounding):

| Year | Opening liability | Interest at 6% | Payment | Closing liability |
| --- | --- | --- | --- | --- |
| 1 | 421,236 | 25,274 | 100,000 | 346,510 |
| 2 | 346,510 | 20,791 | 100,000 | 267,301 |
| 3 | 267,301 | 16,038 | 100,000 | 183,339 |
| 4 | 183,339 | 11,000 | 100,000 | 94,339 |
| 5 | 94,339 | 5,661 | 100,000 | 0 |

**Output**

- Depreciation: 426,236 / 5 = **85,247 CU** per year.
- Total interest over the lease: 78,764 CU.
- Total expense over the lease (depreciation plus interest): 426,236 + 78,764 = 505,000 CU. This equals payments of 500,000, plus initial direct costs of 10,000, plus restoration costs of 15,000, less the incentive of 20,000. The unwinding of the restoration provision is excluded for simplicity.
- Year 1 expense (depreciation plus interest): 85,247 + 25,274 = **110,521 CU**, falling to 90,908 CU by year 5.

#### Example 2: Expense Profile Front-Loading

For a lease with payments of 100,000 CU a year and no incentives, direct costs, or restoration costs, the liability is 421,236 CU and annual depreciation is 84,247 CU. Total annual expense is front-loaded relative to a straight-line cash payment of 100,000 CU.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="700" height="330" role="img">
<title>Annual Lease Expense Profile: IFRS 16 Lessee (svg_diagram)</title>
<rect x="0" y="0" width="700" height="330" rx="8" fill="#ffffff" stroke="#cccccc" />
<text x="350" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Annual Lease Expense Profile: IFRS 16 Lessee (svg_diagram)</text>
<g stroke="#e3e3e3" stroke-width="1">
<line x1="70" y1="50" x2="650" y2="50" />
<line x1="70" y1="116.67" x2="650" y2="116.67" />
<line x1="70" y1="183.33" x2="650" y2="183.33" />
<line x1="70" y1="250" x2="650" y2="250" stroke="#888888" />
</g>
<g font-family="Arial, sans-serif" font-size="11" fill="#333333" text-anchor="end">
<text x="62" y="54">120,000</text>
<text x="62" y="120.67">80,000</text>
<text x="62" y="187.33">40,000</text>
<text x="62" y="254">0</text>
</g>
<text x="18" y="150" font-family="Arial, sans-serif" font-size="11" fill="#333333" transform="rotate(-90 18 150)" text-anchor="middle">Currency units per year</text>
<rect x="100" y="109.59" width="60" height="140.41" fill="#1f6feb" />
<rect x="100" y="67.47" width="60" height="42.12" fill="#d9480f" />
<rect x="210" y="109.59" width="60" height="140.41" fill="#1f6feb" />
<rect x="210" y="74.94" width="60" height="34.65" fill="#d9480f" />
<rect x="320" y="109.59" width="60" height="140.41" fill="#1f6feb" />
<rect x="320" y="82.86" width="60" height="26.73" fill="#d9480f" />
<rect x="430" y="109.59" width="60" height="140.41" fill="#1f6feb" />
<rect x="430" y="91.26" width="60" height="18.33" fill="#d9480f" />
<rect x="540" y="109.59" width="60" height="140.41" fill="#1f6feb" />
<rect x="540" y="100.15" width="60" height="9.44" fill="#d9480f" />
<g font-family="Arial, sans-serif" font-size="11" fill="#111111" text-anchor="middle">
<text x="130" y="61">109,521</text>
<text x="240" y="69">105,038</text>
<text x="350" y="77">100,285</text>
<text x="460" y="85">95,247</text>
<text x="570" y="94">89,908</text>
<text x="130" y="268">Year 1</text>
<text x="240" y="268">Year 2</text>
<text x="350" y="268">Year 3</text>
<text x="460" y="268">Year 4</text>
<text x="570" y="268">Year 5</text>
</g>
<line x1="80" y1="83.33" x2="640" y2="83.33" stroke="#111111" stroke-width="1.5" stroke-dasharray="6 4" />
<rect x="70" y="288" width="14" height="14" fill="#1f6feb" />
<text x="90" y="300" font-family="Arial, sans-serif" font-size="12" fill="#111111">Depreciation of ROU asset</text>
<rect x="270" y="288" width="14" height="14" fill="#d9480f" />
<text x="290" y="300" font-family="Arial, sans-serif" font-size="12" fill="#111111">Interest on lease liability</text>
<line x1="460" y1="295" x2="490" y2="295" stroke="#111111" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="496" y="300" font-family="Arial, sans-serif" font-size="12" fill="#111111">Straight-line payment (100,000)</text>
</svg>

Total expense over five years equals total payments (500,000 CU), but its timing is heavier in early years. Net income is lower early and higher later than a straight-line pattern.

#### Example 3: Index-Linked Remeasurement

**Example**

A lease has annual payments of 100,000 CU indexed to inflation, paid in arrears, discounted at 6%. At the start of year 3, three payments remain and the contractual adjustment takes effect, raising each remaining payment to 105,000 CU.

- Liability before: 100,000 × 2.6730 = **267,301 CU**.
- Liability after, at the unchanged 6% rate: 105,000 × 2.6730 = **280,666 CU**.
- Increase: **13,365 CU**.

**Output**

| Entry | Debit | Credit |
| --- | --- | --- |
| ROU asset | 13,365 |  |
| Lease liability |  | 13,365 |

The original discount rate is retained because the change arises from an index adjustment. Depreciation of the ROU asset is adjusted prospectively over the remaining term.

#### Example 4: Partial Termination Modification

**Example**

Before the modification the lease liability is 500,000 CU and the ROU asset is 450,000 CU. The lessee and lessor agree to reduce the leased space by 40%. The lessee redetermines the remaining liability at the modification date using a revised rate.

**Step 1: proportionate decrease in scope**

| Item | Calculation | Amount |
| --- | --- | --- |
| Decrease in lease liability | 40% × 500,000 | 200,000 |
| Decrease in ROU asset | 40% × 450,000 | 180,000 |
| Gain recognized | 200,000 − 180,000 | 20,000 |

| Entry | Debit | Credit |
| --- | --- | --- |
| Lease liability | 200,000 |  |
| ROU asset |  | 180,000 |
| Gain on partial termination |  | 20,000 |

**Step 2: remeasure the remaining liability.** The remaining liability of 300,000 CU is remeasured to 285,000 CU at the revised rate and revised payments. The 15,000 CU decrease reduces the ROU asset.

| Entry | Debit | Credit |
| --- | --- | --- |
| Lease liability | 15,000 |  |
| ROU asset |  | 15,000 |

**Output:** the ROU asset is 450,000 − 180,000 − 15,000 = **255,000 CU** and the lease liability is **285,000 CU**. The proportionate mechanics shown here are a common approach to applying paragraph 46. [Inference] The standard does not prescribe every computational step, so confirm the approach against entity policy and technical guidance.

#### Example 5: Sale and Leaseback

**Example**

An entity sells a building with a carrying amount of 600,000 CU for 1,000,000 CU, its fair value, and the transfer qualifies as a sale under IFRS 15. It leases the building back for 10 years, and the present value of lease payments is 300,000 CU.

- ROU asset = carrying amount × (liability / fair value) = 600,000 × (300,000 / 1,000,000) = **180,000 CU**.
- Total gain = 1,000,000 − 600,000 = 400,000 CU.
- Gain relating to rights transferred = 400,000 × (1,000,000 − 300,000) / 1,000,000 = **280,000 CU**.

**Output**

| Account | Debit | Credit |
| --- | --- | --- |
| Cash | 1,000,000 |  |
| ROU asset | 180,000 |  |
| Building |  | 600,000 |
| Lease liability |  | 300,000 |
| Gain on sale |  | 280,000 |

The remaining 120,000 CU of the total gain relates to the right of use retained and is not recognized.

### Financial Statement and Analytical Effects

| Metric | Effect of IFRS 16 on a lessee, compared with off-balance-sheet expensing |
| --- | --- |
| Total assets and liabilities | Increase |
| EBITDA and operating profit | Increase, because lease cost moves to depreciation and interest |
| Interest expense | Increases |
| Net income | Lower in early years, higher later (front-loading) |
| Operating cash flow | Increases, because the principal portion moves to financing |
| Financing cash flow | Principal repayments increase financing outflows |
| Leverage ratios | Higher debt-to-equity and debt-to-EBITDA, though EBITDA also rises |
| Return on assets | Typically lower because of the larger asset base |

Analysts and covenant definitions often adjust for these effects. Debt covenants written under earlier GAAP ("frozen GAAP") may exclude lease liabilities.

### Forensic Accounting Perspective

#### Common Risks and Schemes

| Risk | Description |
| --- | --- |
| Unrecorded or misidentified leases | Embedded leases treated as services, understating assets and liabilities |
| Understated discount rate | An IBR set too low inflates the liability less than a correct rate would, but a rate set too high understates it; either can be biased to a desired outcome |
| Misclassified variable payments | Payments labeled variable to exclude them from the liability when they are in-substance fixed |
| Exemption misuse | Short-term or low-value exemptions applied to assets or arrangements that do not qualify |
| Lease term bias | Option assessments chosen to reduce or enlarge the liability |
| Depreciation manipulation | Ownership transfer or purchase option assumptions that stretch or shorten depreciation periods |
| Modification gains | Partial termination or modification accounting used to generate gains |
| Sale and leaseback gains | Off-market terms, or an improper sale conclusion, to inflate gains |
| Impairment avoidance | Failing to test ROU assets or including inconsistent cash flows in the impairment test |
| Covenant and EBITDA management | Presenting or classifying lease costs to meet covenant measures |
| Omitted commitments | Not disclosing leases committed but not yet commenced |

#### Detection Procedures

- **Reperformance:** recompute the lease liability and ROU asset independently from contract terms, and agree to the lease register and general ledger.
- **Discount rate testing:** inspect the IBR derivation against market yields, the entity's debt terms, and consistency across leases of similar term and currency.
- **Completeness:** trace recurring vendor payments, service contracts, and rent expense accounts to the lease register, and compare to disclosed maturity analyses.
- **Contract review:** examine variable payment clauses for in-substance fixed payments, and test option judgments.
- **Exemption analytics:** monitor trends in short-term and low-value expense, and inspect asset populations.
- **Modification testing:** review modifications for the separate-lease test, proportionate calculations, and gain recognition.
- **Sale and leaseback review:** compare sale prices with independent fair values, and test the control-transfer conclusion.

Two illustrative screening metrics are the implied interest rate and the ROU-to-liability ratio:

$$r_{imp}=\frac{\text{Interest expense}}{\text{Average lease liability}},\qquad \rho=\frac{\text{ROU assets}}{\text{Lease liabilities}}$$

An implied rate outside the plausible IBR range, or an unusual shift in $\rho$, warrants contract-level testing. The investigator chooses the thresholds, since no standard sets them.

### Recent and Emerging Developments

- The IASB completed its discussion of feedback on the post-implementation review of IFRS 16 in July 2026, concluding that the Standard is overall working as intended. Subject to approval from the Due Process Oversight Committee, the IASB will publish a project summary and feedback statement in the fourth quarter of 2026. [ifrs](https://www.ifrs.org/news-and-events/news/2026/07/iasb-decisions-july-2026/)[ifrs](https://www.ifrs.org/content/ifrs/home/news-and-events/updates/iasb/2026/iasb-update-july-2026.html)
- The IASB confirmed its tentative decisions in the post-implementation review, including adding a research project to its project pipeline. The IASB will decide at a future meeting when that project will start. [ifrs](https://www.ifrs.org/content/ifrs/home/projects/work-plan/post-implementation-review-of-ifrs-16-leases.html)[ifrs](https://www.ifrs.org/news-and-events/news/2026/07/iasb-decisions-july-2026/)
- The FASB published its Report on Post-Implementation Review of Topic 842 in November 2025. [ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2026/january/iasb/ap7-cover-paper.pdf)
- The IASB discussed adding a narrow-scope project on how a lessee applies IFRS 16 and IFRS 9 to a rent concession in which the only change is the lessor's forgiveness of payments, together with research on cost-reduction measures. [ifrs](https://www.ifrs.org/news-and-events/updates/iasb/2026/iasb-update-june-2026/)
- IFRS 18, effective 1 January 2027, changes presentation of lease interest, as noted above.

[Inference] Based on the sources reviewed, the post-implementation review did not conclude that the single lessee model should be replaced, and changes are more likely to focus on reducing application cost and on specific areas such as rent concessions. Verify the current status before relying on this.

### Common Pitfalls

- Including variable usage- or sales-based payments in the lease liability, or omitting in-substance fixed payments.
- Using the lease payment pattern rather than the lease term to determine the period of discounting.
- Failing to include lease payments made at or before commencement in the ROU asset while excluding them from the liability.
- Treating lease incentives received as income rather than a reduction of the ROU asset.
- Using the original discount rate for a change in lease term, or a revised rate for an index-linked payment change.
- Remeasuring for an index change before the contractual adjustment takes effect.
- Combining depreciation and interest into one "lease expense" line.
- Presenting the whole lease payment in operating cash flows.
- Treating exercise of an existing option as a modification.
- Recognizing the full gain on a sale and leaseback rather than only the portion related to rights transferred.
- Overlooking IAS 21 on foreign-currency lease liabilities.
- Applying the low-value exemption to assets that are subleased or highly interrelated with other assets.

### Practice Problems

**Problem 1.** A lessee has a 4-year lease with payments of 50,000 CU annually in advance, the first payment made at commencement. The IBR is 8%, and the lessee pays initial direct costs of 5,000 CU. Compute the initial lease liability and ROU asset.

**Solution.** The first payment is made at commencement, so the liability is the present value of the remaining three payments at 8%: 50,000 × (0.925926 + 0.857339 + 0.793832) = 50,000 × 2.577097 = **128,855 CU**. The ROU asset is 128,855 + 50,000 (paid at commencement) + 5,000 = **183,855 CU**.

**Problem 2.** A retail lease requires rent of 3% of sales with a minimum fixed rent of 40,000 CU per year. Which amounts enter the lease liability?

**Solution.** The minimum fixed rent of 40,000 CU per year is a fixed (or in-substance fixed) payment and enters the liability. The excess over the minimum, which depends on sales, is a variable payment excluded from the liability and recognized in profit or loss when the sales occur.

**Problem 3.** For each, state whether the change is a separate lease, a reassessment or remeasurement, or other. (a) The lessee leases an additional floor at the market rate. (b) The lessee leases an additional floor at a substantial discount to market. (c) The lessee exercises a renewal option previously not reasonably certain to be exercised. (d) The lessee and lessor agree to shorten the lease term by two years.

**Solution.** (a) A separate lease, because scope increases by an additional right of use at a commensurate stand-alone price. (b) Not a separate lease, because the price increase is not commensurate, so the lease is remeasured at the effective date with a revised rate. (c) A change in lease term, remeasured with a revised rate, not a modification. (d) A modification that decreases scope, with the ROU asset reduced proportionately, a gain or loss recognized, and the remaining liability remeasured at a revised rate.

**Problem 4.** A seller-lessee sells equipment with a carrying amount of 400,000 CU for 500,000 CU, its fair value, qualifying as a sale. The present value of lease payments is 150,000 CU. Prepare the entry.

**Solution.** ROU asset = 400,000 × (150,000 / 500,000) = 120,000 CU. Total gain = 100,000 CU. Gain relating to rights transferred = 100,000 × (500,000 − 150,000) / 500,000 = 70,000 CU. Dr Cash 500,000; Dr ROU asset 120,000; Cr Equipment 400,000; Cr Lease liability 150,000; Cr Gain 70,000.

### Conclusion

IFRS 16 requires a lessee to recognize a lease liability and a ROU asset for nearly every lease, using the lease term, lease payments, and a discount rate as the central inputs. After commencement, interest accretes on the liability and the asset is depreciated, producing a front-loaded expense profile. Remeasurement for reassessments and index-linked changes adjusts the ROU asset, and modifications either create a separate lease or trigger remeasurement at a revised rate, with proportionate gains or losses on scope decreases. Presentation separates depreciation and interest, splits cash flows between financing and operating activities, and requires extensive disclosure. Because the model depends on judgments about the term, discount rate, and payment character, consistency between those judgments and operational evidence is the central test for preparers, auditors, and forensic examiners.

**Related Topics**

- Lease identification and scope
- Lease term, options, and reassessment
- Incremental borrowing rate determination and portfolio approaches
- Lessor accounting under IFRS 16: operating and finance leases
- Lessee accounting under ASC 842: operating and finance leases
- IFRS 16 versus ASC 842 differences and dual reporting reconciliation
- Sale and leaseback accounting and the 2022 amendments
- Rent concessions and IFRS 9 derecognition of lease liabilities
- Impairment testing of ROU assets under IAS 36
- Deferred tax on leases under IAS 12
- Forensic analytics for lease liability completeness and discount rate bias