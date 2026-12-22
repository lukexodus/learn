## Lessor Accounting and Classification


### Scope and Purpose

Lessor accounting under IFRS 16 (*Leases*, IASB) and ASC 842 (*Leases*, FASB Accounting Standards Codification) is largely carried forward from the earlier standards (IAS 17 and ASC 840). The lessee side moved onto the balance sheet. The lessor side kept a classification model that decides whether the lessor derecognizes the leased asset and books a receivable (a financing or sale), or keeps the asset and earns rental income.

- **IFRS 16** has two lessor categories: **finance lease** and **operating lease**.
- **ASC 842** has three: **sales-type lease**, **direct financing lease (DFL)**, and **operating lease**.

For forensic accountants, lessor accounting is a revenue-recognition and asset-valuation problem. Classification, fair value, residual value, collectibility, and the lease-versus-service split all move profit between periods, so they are standard places to look for premature revenue, inflated assets, and understated credit losses.

**Key Points**

- Lessor classification is made at the lease's inception (IFRS 16) or commencement (ASC 842) and is reassessed only on a modification that is not a separate contract. Changes in estimates (economic life, residual value) and changes in circumstances (such as lessee default) do not trigger reassessment.
- IFRS 16 classifies by whether substantially all risks and rewards of ownership transfer. ASC 842 uses five criteria, and meeting any one makes the lease sales-type.
- A finance lease (IFRS 16), sales-type lease, or DFL (ASC 842) results in derecognition of the underlying asset and recognition of a **net investment in the lease**. Finance income accrues at a constant periodic rate over the term.
- An operating lease leaves the asset on the lessor's balance sheet. The lessor depreciates it and recognizes lease income, generally straight-line.
- Manufacturer or dealer lessors recognize a **selling profit** at commencement on finance, sales-type leases. ASC 842 defers selling profit on DFLs.
- Variable payments that do not depend on an index or rate are excluded from the receivable and recognized as income when earned.
- Unguaranteed residual values must be reviewed regularly. Reductions are recognized, and upward revisions are not.
- Both frameworks apply a credit-loss model to lease receivables (IFRS 9 expected credit losses, or ASC 326 for sales-type and DFL net investments). ASC 842 handles operating lease receivables through a collectibility assessment instead.
- Percentage thresholds noted below are reference points, not mandatory bright lines. Application depends on contract-specific facts, and lease administration system behavior varies by vendor and configuration.

---

### Foundational Concepts (Refresher)

| Term | Meaning |
| --- | --- |
| Commencement date | The date the lessor makes the underlying asset available for the lessee's use. Classification and initial recognition occur here. |
| Lease term | The noncancellable period plus option periods the lessee is reasonably certain to exercise (or not terminate), plus periods covered by lessor-controlled options. |
| Lease payments (lessor view) | Fixed payments (including in-substance fixed) less incentives payable to the lessee, index- or rate-based variable payments measured at the commencement index or rate, the exercise price of a purchase option the lessee is reasonably certain to exercise, termination penalties if the term reflects termination, and residual value guarantees provided by the lessee, a related party, or a financially capable unrelated third party. |
| Rate implicit in the lease | The rate that makes the present value of lease payments plus the lessor's expected residual value equal the asset's fair value plus the lessor's initial direct costs (with differences in detail between frameworks). |
| Residual value | The amount the lessor expects to derive from the asset at the end of the lease term. The **guaranteed** portion is covered by an eligible guarantor. The remainder is **unguaranteed**. |
| Net investment in the lease | The lease receivable plus the unguaranteed residual, both discounted at the rate implicit in the lease. |
| Initial direct costs (IDC) | Incremental costs of obtaining a lease that would not have been incurred had the lease not been obtained (for example, a broker commission). |
| Selling profit or loss | The difference between the sale-equivalent revenue and the cost of the underlying asset, recognized at commencement in certain finance, sales-type leases. |

---

### Shared Mechanics

#### Lease and Nonlease Components

A contract may bundle lease components (the right to use an asset) with nonlease components such as maintenance, utilities, security, or common-area services.

- **Allocation:** under both frameworks, the lessor allocates consideration between lease and nonlease components using the revenue standard's relative standalone selling price approach (IFRS 15 or ASC 606).
- **ASC 842 lessor practical expedient (ASU 2018-11):** a lessor may elect, by class of underlying asset, not to separate nonlease components from the associated lease component if (a) the timing and pattern of transfer are the same and (b) the lease component would be an operating lease if accounted for separately. The combined component is then accounted for under ASC 606 if the nonlease component is the predominant element, and under ASC 842 otherwise.
- **IFRS 16:** the lessor must separate components. The combining expedient in IFRS 16 is a lessee relief only.
- **Land and buildings:** the lessor generally classifies land and building elements separately, with the land element often an operating lease when title is not expected to pass. If lease payments cannot be reliably allocated, IFRS 16 treats the whole lease as a finance lease unless both elements are clearly operating. ASC 842 treats land separately unless the effect is insignificant.
- **Lessor costs (ASU 2018-20):** under ASC 842, lessor costs paid directly by the lessee to third parties are excluded from the lessor's revenue and expense. Costs the lessor pays and the lessee reimburses are variable payments recognized gross. Lessors may elect to exclude sales and similar taxes collected from the lessee.

#### Lease Payments Included in the Receivable

| Included | Excluded |
| --- | --- |
| Fixed and in-substance fixed payments, less incentives payable to the lessee | Variable payments based on usage, sales, or performance |
| Index- or rate-based variable payments at the commencement-date index or rate | Later changes in an index or rate (recognized as income when they take effect) |
| Exercise price of a purchase option the lessee is reasonably certain to exercise | Payments for separated nonlease components |
| Termination penalties, if the lease term reflects termination | Unguaranteed residual value (carried separately in the net investment) |
| Residual value guarantees from the lessee, a related party, or a financially capable unrelated third party |  |

**In-substance fixed payments** are payments that look variable but are unavoidable in substance. They are treated as fixed for both frameworks.

#### Net Investment Mathematics

$$NI_0 = \sum_{t=1}^{n}\frac{LP_t}{(1+i)^t} + \frac{RV_{\text{unguar}}}{(1+i)^n}$$

where $LP_t$ are the lease payments (including any guaranteed residual in the final period), $RV_{\text{unguar}}$ is the unguaranteed residual, $i$ is the rate implicit in the lease, and $n$ is the lease term. Finance income in each period is:

$$\text{Income}_t = i \times NI_{t-1}$$



---

### Part 1: IFRS 16 Lessor Accounting

#### Classification (IFRS 16.61 to 66)

A lessor classifies each lease as a **finance lease** if it transfers substantially all the risks and rewards incidental to ownership of the underlying asset, and as an **operating lease** otherwise. The classification is made by reference to the **underlying asset** and not to any intangible right.

**Situations that individually or in combination normally lead to finance lease classification (IFRS 16.63):**

1. The lease transfers ownership of the asset to the lessee by the end of the lease term.
2. The lessee has an option to purchase at a price expected to be sufficiently below fair value that exercise is reasonably certain.
3. The lease term is for the major part of the asset's economic life, even if title is not transferred.
4. At inception, the present value of the lease payments amounts to at least substantially all of the asset's fair value.
5. The asset is of such a specialized nature that only the lessee can use it without major modification.

**Indicators (IFRS 16.64):**

1. If the lessee can cancel, the lessor's cancellation losses are borne by the lessee.
2. Gains or losses from fluctuations in the residual's fair value accrue to the lessee (for example, through a rent rebate equal to most of the sale proceeds at the end of the lease).
3. The lessee can continue the lease for a secondary period at a rent substantially lower than market.

IFRS 16.65 notes that these examples and indicators are not always conclusive, and a lease is an operating lease if substantially all risks and rewards do not transfer. IFRS 16 sets no numerical thresholds. Many preparers use 75% of economic life and 90% of fair value as a reference only [Inference: practice-based, not mandated by IFRS 16].

```mermaid
flowchart TD
    A["Inception date"] --> B["Assess examples: ownership transfer, bargain purchase option, major part of economic life, PV of payments substantially all of fair value, specialized asset"]
    B --> C["Assess indicators: lessee bears cancellation losses, residual gains or losses accrue to lessee, bargain secondary period"]
    C --> D{"Do substantially all risks and rewards incidental to ownership transfer to the lessee?"}
    D -- Yes --> E["FINANCE LEASE"]
    D -- No --> F["OPERATING LEASE"]
    E --> G{"Is the lessor a manufacturer or dealer?"}
    G -- Yes --> H["Selling profit or loss at commencement"]
    G -- No --> I["Net investment measured including IDC, no selling profit"]
```

#### Finance Lease Accounting (IFRS 16.67 to 80)

**Initial recognition.** At commencement, the lessor derecognizes the underlying asset and recognizes a **receivable equal to the net investment**, discounted at the rate implicit in the lease. For a non-manufacturer, non-dealer lessor, the lessor's initial direct costs are included in the initial measurement of the net investment, and the definition of the implicit rate means they are accrued automatically over the term.

**Manufacturer or dealer lessors (IFRS 16.71 to 74).** At commencement, the lessor recognizes:

- **Revenue:** the lower of the asset's fair value and the present value of the lease payments accrued at a **market rate of interest**.
- **Cost of sales:** the cost (or carrying amount) of the underlying asset less the present value of the unguaranteed residual value.
- **Selling profit or loss:** revenue minus cost of sales, recognized under the policy used for outright sales.
- **Costs of obtaining the lease:** expensed at commencement, because they relate mainly to earning the selling profit.
- **Artificially low rates:** if a lessor quotes an artificially low interest rate to attract customers, selling profit is restricted to what would be earned at a market rate.

**Subsequent measurement.**

- **Finance income:** recognized over the lease term on a pattern reflecting a constant periodic rate of return on the net investment.
- **Impairment and derecognition:** the net investment is subject to IFRS 9. For lease receivables, an entity may elect the simplified approach (lifetime expected credit losses) as an accounting policy.
- **Residual values:** estimated unguaranteed residual values are reviewed regularly. If the estimate falls, the income allocation is revised and any reduction for amounts already accrued is recognized immediately.

**Finance lease modifications (IFRS 16.79 to 80).** A modification is accounted for as a **separate lease** if it increases the scope by adding the right to use one or more underlying assets and the consideration increases by an amount commensurate with the standalone price. Otherwise:

- if the lease would have been classified as an **operating lease** had the modification been in effect at inception, the modified lease is accounted for as a new operating lease from the effective date, with the carrying amount of the underlying asset set equal to the net investment immediately before the effective date; or
- otherwise, the lessor applies IFRS 9 to the modified lease.

#### Operating Lease Accounting (IFRS 16.81 to 88)

- **Lease income:** recognized on a straight-line basis over the lease term, or another systematic basis if more representative of the pattern in which the benefit from the asset's use diminishes.
- **Costs:** costs incurred in earning lease income, including depreciation, are expensed. Depreciation follows the depreciation policy for similar assets (IAS 16 or IAS 38). IAS 36 applies to impairment.
- **Initial direct costs:** added to the carrying amount of the underlying asset and expensed over the lease term on the same basis as lease income.
- **Manufacturer or dealer lessors:** no selling profit is recognized on entering an operating lease, because it is not the equivalent of a sale.
- **Variable payments:** payments not based on an index or rate are recognized as income when earned.
- **Modifications:** accounted for as a **new lease from the effective date**. Any prepaid or accrued lease payments from the original lease are treated as part of the payments for the new lease.
- **Presentation:** underlying assets subject to operating leases are presented by their nature in the statement of financial position.

#### Subleases (IFRS 16.B58 to B59)

An **intermediate lessor** accounts for the head lease and the sublease as two separate contracts.

- The sublease is classified by reference to the **right-of-use (ROU) asset** arising from the head lease, not by reference to the underlying asset.
- If the head lease is a short-term lease for which the lessee exemption is applied, the sublease is classified as an operating lease.
- If the sublease is a finance lease, the intermediate lessor derecognizes the ROU asset transferred and recognizes a net investment in the sublease. Any difference is recognized in profit or loss. The head lease liability remains.
- If the rate implicit in the sublease cannot be readily determined, the intermediate lessor may use the head lease discount rate, adjusted for initial direct costs associated with the sublease (IFRS 16.68).

---

### Part 2: ASC 842 Lessor Accounting

#### Classification (ASC 842-10-25-2 and 25-3)

A lessor classifies each lease at the commencement date as **sales-type**, **direct financing**, or **operating**.

**Sales-type lease.** The lease is sales-type if **any one** of the following is met:

| # | Criterion | Reference point |
| --- | --- | --- |
| a | Ownership transfers to the lessee by the end of the lease term | Contractual transfer |
| b | The lessee holds a purchase option it is reasonably certain to exercise | Economic incentives |
| c | The lease term is for the **major part of the remaining economic life** of the asset | Commonly 75% or more, not applied if commencement falls at or near the end of the economic life |
| d | The PV of lease payments plus any residual value guarantee **provided by the lessee** (not already in the lease payments) equals or exceeds **substantially all of fair value** | Commonly 90% or more |
| e | The asset is so specialized that it is expected to have **no alternative use to the lessor** at the end of the term | Judgment on asset nature |

**Direct financing lease (DFL).** If none of the sales-type criteria is met, the lease is a DFL when **both** conditions hold:

1. The PV of lease payments plus any residual value guarantee provided by the lessee **and/or any other third party unrelated to the lessor** equals or exceeds substantially all of the asset's fair value, and
2. It is **probable that the lessor will collect** the lease payments plus any amount necessary to satisfy a residual value guarantee.

The practical difference between sales-type criterion (d) and the DFL test is that the DFL test additionally counts guarantees from unrelated, financially capable third parties and requires probable collectibility.

**Operating lease.** A lease that is neither sales-type nor DFL is an operating lease.

**ASU 2018-11 selling-loss exception.** A lease that would be sales-type or DFL but has variable payments not based on an index or rate, and would produce a **selling loss** at commencement, is classified as an operating lease. This prevents recognizing a day-one loss for payments that cannot be reflected in the receivable.

**Collectibility for sales-type leases.** If a lease meets a sales-type criterion but collectibility of lease payments plus any residual guarantee is not probable at commencement, the lessor does not derecognize the asset and recognize the net investment on the usual basis. Amounts received are held as a liability until collectibility becomes probable or specified events occur [Inference: confirm the exact mechanics and paragraph references against ASC 842-30 for the facts at hand].

```mermaid
flowchart TD
    A["Commencement date"] --> B{"Variable payments not based on an index or rate that would cause a selling loss if the lease were sales-type or DFL?"}
    B -- Yes --> OP["OPERATING LEASE"]
    B -- No --> C{"Any of five criteria met: ownership transfer, purchase option, major part of economic life, PV with lessee RVG substantially all of fair value, no alternative use?"}
    C -- Yes --> D{"Collectibility of payments plus any RVG amount probable?"}
    D -- Yes --> ST["SALES-TYPE LEASE"]
    D -- No --> N["Sales-type recognition not applied at commencement: apply ASC 842-30 collectibility guidance"]
    C -- No --> E{"PV including unrelated third-party RVG substantially all of fair value, and collectibility probable?"}
    E -- Yes --> DFL["DIRECT FINANCING LEASE"]
    E -- No --> OP
```

**Reassessment.** The lessor reassesses classification only when the lease is modified and the modification is not accounted for as a separate contract. A lessor does not reassess the lease term or the lessee's purchase option unless the lease is modified.

#### Sales-Type Lease Accounting (ASC 842-30)

**Initial recognition.** At commencement the lessor:

1. Recognizes the **net investment in the lease**: the lease receivable (PV of lease payments and guaranteed residual) plus the **unguaranteed residual asset** (PV of the unguaranteed residual), discounted at the rate implicit in the lease.
2. Derecognizes the underlying asset.
3. Recognizes **selling profit or loss**.

$$\text{Selling profit} = (LR + PP) - (CA - URA)$$

where $LR$ is the lease receivable, $PP$ is any lease payments received at or before commencement, $CA$ is the asset's carrying amount, and $URA$ is the unguaranteed residual asset.

**Initial direct costs.** If the lessor recognizes selling profit or loss at commencement, IDC are expensed at commencement. If no selling profit or loss is recognized (fair value equals carrying amount), IDC are deferred and included in the net investment through the implicit rate.

**Subsequent measurement.**

- **Interest income:** accrues on the net investment at the rate implicit in the lease, with the unguaranteed residual asset accreting toward its expected amount.
- **Variable payments:** payments not in the net investment are recognized as income when the facts and circumstances on which they depend change.
- **Credit losses:** the net investment excluding the unguaranteed residual is within the credit loss model of ASC 326.
- **Residual value review:** the unguaranteed residual asset is reviewed for impairment under asset impairment guidance. Impairment is recognized and not reversed.

**Presentation.** Lessors whose ordinary business is selling or leasing the asset typically present sales revenue and cost of sales gross. Other lessors present selling profit or loss net.

#### Direct Financing Lease Accounting

A DFL follows the same net investment mechanics, with two differences:

- **Selling profit is deferred.** Any selling profit is not recognized at commencement. It is embedded in the net investment (measured at carrying amount, adjusted for deferred IDC) and recognized over the lease term through the interest rate on the net investment. A **selling loss** is recognized at commencement.
- **IDC are deferred** and included in the net investment.

Interest income, variable payments, credit losses, and residual review follow the sales-type pattern.

#### Operating Lease Accounting (ASC 842-30)

- **Lease income:** recognized on a straight-line basis over the lease term, unless another systematic basis better represents the pattern of use. Lease incentives paid or payable to the lessee reduce lease income over the term.
- **Variable payments:** recognized as income when the facts and circumstances on which they depend change.
- **Asset:** the underlying asset stays on the balance sheet and is depreciated under ASC 360.
- **IDC:** deferred and expensed over the lease term on the same basis as lease income.
- **Collectibility:** a lessor assesses collectibility of lease payments plus any residual guarantee amount. If collection is not probable, lease income is limited to the lower of the straight-line income and the payments collected, and any related lease receivable (including accrued straight-line rent) is written off. Operating lease receivables are scoped out of ASC 326.
- **Modifications:** a modification not accounted for as a separate contract is treated as a new lease from the effective date, with prepaid or accrued rent from the original lease treated as part of the new lease's payments.

#### Lease Modifications (ASC 842-10-25-8 through 25-18)

A modification is a **separate contract** if it grants an additional right of use not included in the original contract and the increase in consideration is commensurate with the standalone price. Otherwise, the lessor reassesses classification at the effective date. The result depends on the original and modified classification:

| Original lease | Modified lease treatment (summary) |
| --- | --- |
| Operating | New lease from the effective date, using the modified terms and carrying forward prepaid or accrued rent |
| Sales-type or DFL, still sales-type or DFL | Net investment remeasured using the discount rate for the modified lease [Inference: confirm the rate and adjustment mechanics against the Codification] |
| Sales-type or DFL, now operating | Underlying asset recognized at the carrying amount of the net investment immediately before the effective date |

#### Subleases

An intermediate lessor continues to account for the head lease as a lessee and accounts for the sublease as a lessor. Under ASC 842, the sublease is classified by reference to the **underlying asset** and not the ROU asset. Where the sublease is a sales-type lease or DFL, the ROU asset serves as the leased asset for derecognition and selling profit purposes [Inference: confirm against ASC 842-30 sublease guidance]. The sublease can trigger an impairment test of the head lease ROU asset.

#### Sale-Leasebacks (Buyer-Lessor)

The buyer-lessor accounts for the asset purchase under applicable guidance and then classifies the leaseback under lessor rules. If the transfer is not a sale under the revenue standard, or the leaseback would be a finance lease or sales-type lease from the seller-lessee's perspective in the way the frameworks specify, the buyer-lessor does not record an asset purchase. It records a financial asset (a receivable under IFRS 9 or ASC 310) equal to the transfer proceeds.

---

### Worked Examples

#### Example A: Dealer Sales-Type or Finance Lease

**Example**

A dealer leases equipment for 5 years with annual payments of $100,000 in arrears. The equipment's carrying amount (cost) is $380,000 and its fair value is $451,126. The expected residual value at the end of year 5 is $40,000, and it is **unguaranteed**. The rate implicit in the lease is 6.00%, which is the rate that makes the PV of the payments and the residual equal the fair value. The economic life is 7 years. There is no purchase option or ownership transfer, and the asset is not specialized. Collectibility is probable.

Classification:

- Term as a share of economic life is $5/7 = 71.4\%$, so criterion (c) is not met.
- $PV(\text{payments}) = 100{,}000 \times \frac{1-(1.06)^{-5}}{0.06} \approx 421{,}236$, which is $421{,}236 / 451{,}126 = 93.4\%$ of fair value, so the PV criterion is met.
- **ASC 842:** sales-type lease (criterion d). **IFRS 16:** finance lease (present value is substantially all of fair value).

Components at commencement:

- Lease receivable: $421,236
- Unguaranteed residual asset: $40{,}000 / (1.06)^5 \approx 29{,}890$
- Net investment: $451,126

Selling profit (ASC 842) or selling profit (IFRS 16 manufacturer or dealer):

- Revenue: $421,236 (under IFRS 16, the lower of fair value $451,126 and PV of payments $421,236)
- Cost of sales: $380,000 less $29,890 = $350,110
- Selling profit: $421,236 less $350,110 = **$71,126**

**Output**

| Year | Opening net investment | Interest income (6%) | Cash received | Closing net investment |
| --- | --- | --- | --- | --- |
| 1 | $451,126 | $27,068 | $100,000 | $378,194 |
| 2 | $378,194 | $22,692 | $100,000 | $300,886 |
| 3 | $300,886 | $18,053 | $100,000 | $218,939 |
| 4 | $218,939 | $13,136 | $100,000 | $132,075 |
| 5 | $132,075 | $7,925 | $100,000 | $40,000 |
| Total |  | $88,874 | $500,000 |  |

The year 5 interest figure absorbs rounding. The closing balance of $40,000 is the unguaranteed residual, which is then recovered through the asset's sale or re-lease.

```text
Commencement (gross presentation):
  Dr Net investment - lease receivable           421,236
  Dr Net investment - unguaranteed residual       29,890
  Dr Cost of sales                               350,110
      Cr Sales revenue                                   421,236
      Cr Underlying asset (inventory or PP&E)            380,000
  (Cost of sales of 350,110 = carrying amount 380,000 less residual 29,890,
   so the credit to the asset and debit to residual are shown gross.)

Year 1 receipt and interest:
  Dr Cash                                        100,000
      Cr Interest income                                  27,068
      Cr Net investment                                   72,932
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 340" width="680" height="340" role="img" aria-label="Lessor interest income on net investment by year (svg_diagram)">
<title>Lessor Interest Income on Net Investment by Year (svg_diagram)</title>
<text x="340" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Lessor Interest Income on Net Investment by Year (svg_diagram)</text>
<text x="22" y="160" font-size="12" fill="currentColor" transform="rotate(-90 22 160)" text-anchor="middle">Interest income (USD thousands)</text>
<line x1="90" y1="270" x2="620" y2="270" stroke="currentColor" stroke-opacity="0.5" />
<line x1="90" y1="196.7" x2="620" y2="196.7" stroke="currentColor" stroke-opacity="0.15" />
<line x1="90" y1="123.3" x2="620" y2="123.3" stroke="currentColor" stroke-opacity="0.15" />
<line x1="90" y1="50" x2="620" y2="50" stroke="currentColor" stroke-opacity="0.15" />
<line x1="90" y1="50" x2="90" y2="270" stroke="currentColor" stroke-opacity="0.5" />
<text x="82" y="274" font-size="12" text-anchor="end" fill="currentColor">0</text>
<text x="82" y="200.7" font-size="12" text-anchor="end" fill="currentColor">10</text>
<text x="82" y="127.3" font-size="12" text-anchor="end" fill="currentColor">20</text>
<text x="82" y="54" font-size="12" text-anchor="end" fill="currentColor">30</text>
<rect x="115" y="71.5" width="60" height="198.5" fill="#2b7bb9" />
<rect x="220" y="103.6" width="60" height="166.4" fill="#2b7bb9" />
<rect x="325" y="137.6" width="60" height="132.4" fill="#2b7bb9" />
<rect x="430" y="173.7" width="60" height="96.3" fill="#2b7bb9" />
<rect x="535" y="211.9" width="60" height="58.1" fill="#2b7bb9" />
<text x="145" y="65" font-size="12" text-anchor="middle" fill="currentColor">27.1</text>
<text x="250" y="97" font-size="12" text-anchor="middle" fill="currentColor">22.7</text>
<text x="355" y="131" font-size="12" text-anchor="middle" fill="currentColor">18.1</text>
<text x="460" y="167" font-size="12" text-anchor="middle" fill="currentColor">13.1</text>
<text x="565" y="206" font-size="12" text-anchor="middle" fill="currentColor">7.9</text>
<text x="145" y="292" font-size="12" text-anchor="middle" fill="currentColor">Year 1</text>
<text x="250" y="292" font-size="12" text-anchor="middle" fill="currentColor">Year 2</text>
<text x="355" y="292" font-size="12" text-anchor="middle" fill="currentColor">Year 3</text>
<text x="460" y="292" font-size="12" text-anchor="middle" fill="currentColor">Year 4</text>
<text x="565" y="292" font-size="12" text-anchor="middle" fill="currentColor">Year 5</text>
<text x="340" y="322" font-size="11" text-anchor="middle" fill="currentColor">Selling profit of 71.1 is recognized at commencement. Bars start at zero.</text>
</svg>

**Conclusion**

The lessor books $71,126 of selling profit at commencement and then earns $88,874 of interest over five years, which is front-loaded because it is calculated on a declining net investment. The same economics classified as an operating lease would spread income evenly over the term and keep the asset on the balance sheet.

#### Example B: Reduction in the Unguaranteed Residual

**Example**

Continuing Example A, at the end of year 3 (after the third receipt) the lessor revises its estimate of the end-of-term residual from $40,000 to $25,000 because of market evidence.

- Residual PV carried before the revision: $40{,}000 / (1.06)^2 \approx 35{,}600$
- Residual PV after the revision: $25{,}000 / (1.06)^2 \approx 22{,}250$
- Reduction recognized immediately: $35,600 less $22,250 = **$13,350**

**Output**

| Item | Amount |
| --- | --- |
| Net investment at end of year 3 before revision | $218,939 |
| Residual reduction recognized in profit or loss | $13,350 |
| Net investment after revision | $205,589 |
| Year 4 interest income at 6% on the revised balance | $12,335 |
| Year 4 interest income had no revision occurred | $13,136 |

```text
Dr Impairment loss on unguaranteed residual   13,350
    Cr Net investment - unguaranteed residual          13,350
```

Neither framework recognizes upward revisions to the unguaranteed residual during the lease term. Under ASC 842, the residual is evaluated for impairment, and the reduction recognized is not reversed.

#### Example C: Classification Changes with Third-Party Guarantee

**Example**

A financing lessor buys equipment for its fair value of $481,017 and leases it for 5 years at $100,000 annually in arrears. The expected residual at the end of year 5 is $80,000, and the rate implicit in the lease is 6.00%. The economic life is 10 years, and collectibility is probable. No ownership transfer, purchase option, or specialized nature applies.

- $PV(\text{payments}) = \$421{,}236$
- Without any guarantee, $421{,}236 / 481{,}017 = 87.6\%$ of fair value.
- A financially capable unrelated third party guarantees $40,000 of the residual. Its PV is $40{,}000 / (1.06)^5 \approx 29{,}890$.
- With the guarantee, $(421{,}236 + 29{,}890) / 481{,}017 = 93.8\%$.

**Output**

| Scenario | PV ratio | ASC 842 classification | IFRS 16 classification |
| --- | --- | --- | --- |
| No guarantee | 87.6% | Operating lease (no criterion met) | Operating lease, unless other factors indicate transfer of risks and rewards |
| $40,000 residual guaranteed by an unrelated third party | 93.8% | **Direct financing lease** (sales-type criterion d counts only lessee guarantees, but the DFL test counts third-party guarantees, and collectibility is probable) | Finance lease (PV of payments including third-party guarantee is substantially all of fair value) |
| Same $40,000 guaranteed by the **lessee** | 93.8% | **Sales-type lease** (criterion d is met) | Finance lease |

In the guaranteed scenarios the lease receivable is $451,126 (payments plus guaranteed residual) and the unguaranteed residual asset is $29,890, for a net investment of about $481,016, which equals fair value apart from rounding.

**Conclusion**

Who provides a residual guarantee, and whether it is real and enforceable, can decide the classification. That makes guarantee documentation a primary forensic focus.

#### Example D: Operating Lease with Escalating Rent, Incentive, and IDC

**Example**

A lessor leases office space for 3 years with year-end payments of $100,000, $110,000, and $120,000. The lessor pays a $15,000 tenant improvement allowance that is a lease incentive and incurs $9,000 of broker commissions (IDC). The lease is an operating lease.

- Total payments: $330,000. Straight-line gross rent: $110,000 per year.
- Incentive of $15,000 reduces income by $5,000 per year.
- IDC of $9,000 is expensed at $3,000 per year on the same basis as lease income.

**Output**

| Year | Cash rent | Straight-line rent | Incentive amortization | Net lease income | Change in accrued rent receivable | IDC expense |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | $100,000 | $110,000 | ($5,000) | $105,000 | +$10,000 | $3,000 |
| 2 | $110,000 | $110,000 | ($5,000) | $105,000 | $0 | $3,000 |
| 3 | $120,000 | $110,000 | ($5,000) | $105,000 | ($10,000) | $3,000 |
| Total | $330,000 | $330,000 | ($15,000) | $315,000 | $0 | $9,000 |

```text
Commencement:
  Dr Deferred lease incentive            15,000
  Dr Deferred initial direct costs        9,000
      Cr Cash                                      24,000

Year 1:
  Dr Cash                               100,000
  Dr Accrued rent receivable             10,000
      Cr Rental income                            110,000
  Dr Rental income (incentive)            5,000
      Cr Deferred lease incentive                   5,000
  Dr IDC expense                          3,000
      Cr Deferred initial direct costs              3,000
```

Under IFRS 16 the IDC are added to the carrying amount of the underlying asset and expensed over the term on the same basis as lease income, which produces the same total expense. Depreciation of the underlying asset is separate and continues under IAS 16 or ASC 360.

#### Example E: Same Cash Flows, Different Sublease Classification

**Example**

An intermediate lessor has a head lease with 5 remaining annual payments of $90,000 and subleases the **entire remaining term** to a subtenant for $100,000 per year. The head lease discount rate is 6%. The building has a 40-year economic life. The head lease ROU asset is $379,113 (equal to the head lease liability, $90{,}000 \times 4.212364$). The sublease has no residual and the sublease rate is taken as 6%.

**IFRS 16.** Classified by reference to the ROU asset. Because the sublease covers the whole remaining head lease term, it is a **finance sublease**.

- Net investment in sublease: $100{,}000 \times 4.212364 = 421{,}236$
- ROU asset derecognized: $379,113
- Gain recognized immediately: $42,123

```text
IFRS 16, commencement of the sublease:
  Dr Net investment in sublease         421,236
      Cr ROU asset                                379,113
      Cr Gain on sublease                          42,123
```

**ASC 842.** Classified by reference to the underlying asset, a building with a 40-year life. The sublease is an **operating sublease**. No gain is recognized at commencement.

**Output**

| Item | IFRS 16 (finance sublease) | ASC 842 (operating sublease) |
| --- | --- | --- |
| Day-one gain | $42,123 | None |
| Year 1 finance income on sublease | $25,274 | Not applicable |
| Year 1 head lease interest | $22,747 | Within the head lease operating cost |
| Year 1 net profit effect (illustrative) | $2,527 net interest | $10,000 (sublease income $100,000 less head lease cost $90,000) |
| Total over 5 years | $50,000 (gain $42,123 plus net interest $7,877) | $50,000 |

Both frameworks recognize $50,000 in total because the cash difference is $50,000, but IFRS 16 front-loads $42,123 of it.

---

### Presentation and Disclosure

#### Balance Sheet and Income Statement

| Item | IFRS 16 | ASC 842 |
| --- | --- | --- |
| Finance, sales-type, or DFL | Receivable at net investment | Net investment in the lease, presented separately from other assets |
| Operating lease | Underlying asset presented by nature, with depreciation | Underlying asset remains in PP&E, with depreciation |
| Income | Finance income (finance lease), lease income (operating), selling profit for manufacturer or dealer lessors | Interest income, selling profit, and lease income as applicable |
| Variable income | Disclosed separately | Disclosed separately |

#### Cash Flow Statement

- Operating lease receipts are operating cash flows.
- Principal receipts on finance, sales-type, and DFL receivables are generally investing cash flows. A lessor that is a manufacturer or dealer generally classifies sales-type receipts as operating cash flows. The classification of finance lease receipts under IAS 7 requires judgment about whether they relate to the entity's ordinary activities.

#### Disclosures

**IFRS 16 (paragraphs 89 to 97)**

- A table of lease income: for finance leases, selling profit or loss, finance income on the net investment, and income from variable payments not included in the net investment. For operating leases, lease income with variable payments not based on an index or rate shown separately.
- Qualitative and quantitative explanation of significant changes in the carrying amount of the net investment.
- A maturity analysis of lease payments receivable, showing undiscounted payments for each of the first five years and the total for the remaining years, with a reconciliation to the net investment.
- For operating leases, a maturity analysis of undiscounted lease payments receivable, plus PP&E disclosures for assets subject to operating leases.
- Information on how the lessor manages the risk associated with rights it retains in underlying assets (for example, buyback agreements, residual value guarantees, variable payments for use above specified limits).

**ASC 842 (ASC 842-30-50)**

- A lease income table: for sales-type and DFL leases, selling profit or loss, interest income, and income for variable payments not included in the net investment. For operating leases, lease income and variable lease income.
- Qualitative disclosure of the nature of lease activities and how residual value risk is managed.
- Significant changes in the net investment and in the unguaranteed residual asset.
- Separate maturity analyses for sales-type and DFL leases (reconciled to the lease receivable) and for operating leases.
- Credit-quality and allowance disclosures under ASC 326 for the net investment.

---

### Comparison: IFRS 16 versus ASC 842 (Lessor)

| Area | IFRS 16 | ASC 842 |
| --- | --- | --- |
| Categories | Finance lease, operating lease | Sales-type, direct financing, operating |
| Classification basis | Transfer of substantially all risks and rewards, assessed with examples and indicators | Five criteria (any one makes it sales-type), plus a separate DFL test |
| Numerical reference points | None prescribed | 75% of economic life and 90% of fair value as commonly applied reference points |
| Third-party residual guarantees in classification | Included in lease payments | Excluded from sales-type criterion (d), included in the DFL test |
| Collectibility in classification | Not part of classification (credit risk handled through IFRS 9) | Part of the DFL test and the sales-type recognition assessment |
| Selling profit on finance, sales-type leases | At commencement for manufacturer or dealer lessors | At commencement for sales-type leases, deferred for DFLs |
| Selling-loss exception for variable payments | None | Operating classification where a selling loss would result (ASU 2018-11) |
| Initial direct costs | Included in net investment for non-manufacturer, non-dealer lessors, expensed for manufacturer or dealer lessors, added to the asset for operating leases | Expensed with selling profit in sales-type leases, deferred in DFLs, deferred and expensed over the term for operating leases |
| Combining lease and nonlease components | Not permitted for lessors | Permitted by asset class if conditions are met (ASU 2018-11) |
| Sublease classification | By reference to the ROU asset | By reference to the underlying asset |
| Credit losses on finance receivables | IFRS 9 expected credit losses (simplified approach available) | ASC 326 for sales-type and DFL net investments |
| Operating lease credit risk | IFRS 9 applies to lease receivables | Collectibility assessment, with income limited to cash if collection is not probable |
| Residual value revisions | Reductions recognized, no upward revision | Impairment recognized and not reversed |

---

### Transition (Summary)

- **IFRS 16:** a lessor was generally not required to make adjustments on transition, except an **intermediate lessor** in a sublease, which reassessed classification of sublease contracts that were operating leases under IAS 17 by reference to the head lease ROU asset.
- **ASC 842:** a package of practical expedients allowed entities not to reassess whether contracts are or contain leases, lease classification, or initial direct costs. Lessor accounting for existing leases therefore largely continued the prior model, with lessors applying the new guidance to leases commencing after adoption and to modifications.

---

### Forensic Accounting Perspective

Lessor accounting converts a multi-year cash flow stream into upfront profit or an up-front asset. The inputs (fair value, residual value, collectibility, classification, component allocation) are judgments, and small changes alter reported revenue, assets, and credit losses.

**Effects to understand before testing**

- Sales-type or finance classification pulls profit forward into the commencement period, while operating classification spreads income over the term. A lessor under pressure to meet revenue targets can be tempted to structure or document leases to reach finance classification.
- Overstating fair value raises the selling profit and net investment. Overstating the unguaranteed residual raises the net investment and future interest income.
- Under-reserving credit losses on receivables, or delaying the write-off of straight-line rent on operating leases, inflates income and assets.

| Area | Possible manipulation | Indicator | Procedure |
| --- | --- | --- | --- |
| **Classification structuring** | Documenting leases to just clear 90% of fair value, or inserting side agreements, guarantees, or purchase options to trigger finance or sales-type treatment | Clustering of PV ratios just above thresholds [Inference: a heuristic, not proof], unusual guarantee structures, last-minute amendments | Recompute PV ratios, inspect side letters and guarantee agreements, confirm guarantor financial capacity |
| **Fair value of the asset** | Inflating fair value to boost selling profit and the net investment | Selling margin on leases above the margin on cash sales of the same product | Compare lease-implied fair value to invoice price, cash price lists, and third-party valuations |
| **Implicit rate and market rate** | Quoting artificially low rates or using inconsistent rates | Interest yield out of line with disclosed implicit rates, below-market customer rates paired with high selling profit | Recompute the implicit rate and test the market-rate cap on selling profit |
| **Unguaranteed residual** | Holding residuals above realizable market values to avoid impairment | Realized end-of-lease losses versus booked residuals, no impairment recorded despite falling used-asset prices | Benchmark booked residuals to auction and secondary market data and to historical realization |
| **Collectibility** | Treating leases as probable of collection when evidence is otherwise, or flipping policies | Rising arrears, concessions, tenants on cash-basis watch lists, growing straight-line rent receivables | Age receivables, test concessions, and review collectibility assessments per lease |
| **Variable payments** | Labeling payments variable to avoid the selling-loss test, or understating variable income | Variable payments that never vary in practice, shifts between fixed and variable terms | Review contract terms and payment histories for in-substance fixed payments |
| **Component allocation** | Allocating consideration to the lease or nonlease component to accelerate revenue | Equipment value inflated relative to service or financing components | Test standalone selling prices. SEC enforcement against Xerox in 2002 involved allocation of bundled lease consideration that accelerated equipment revenue |
| **Incentives and improvements** | Capitalizing tenant allowances as owned improvements instead of lease incentives, which defers the income reduction | Large allowances with long depreciation lives | Evaluate ownership and control of improvements, then trace the accounting |
| **Initial direct costs** | Capitalizing non-incremental internal costs such as leasing staff salaries | IDC capitalized at rates above commissions paid | Reconcile IDC to third-party invoices and incremental commission schedules |
| **Sublease and related parties** | Gains on finance subleases, off-market related-party leases | Day-one sublease gains, rents inconsistent with market | Test sublease classification and market support |
| **Credit loss models** | Using unrealistically low loss rates for net investments | Allowance not responding to portfolio deterioration | Recompute allowances and compare to historical write-offs and peers |

**Yield back-solve test.** Compare reported interest income to the disclosed implicit rate applied to the opening net investment.

**Example**

Using Example A, the opening net investment is $451,126 and the implicit rate is 6.00%, so expected year 1 interest income is $27,068. If a lessor reports year 1 finance income of $32,500, the implied yield is $32{,}500 / 451{,}126 = 7.2\%$, which is $5,432 above expectation. A gap can arise legitimately from mixed lease rates, mid-year commencement, or portfolio composition [Inference: the test is a screening heuristic, not proof, and requires lease-level confirmation].

**Selling margin test.** In Example A, selling profit of $71,126 on revenue of $421,236 is a 16.9% margin. A lease-sale margin well above the margin on comparable cash sales indicates fair value or rate inflation.

**Substantive procedures**

1. Reconcile the lease register to the general ledger, rental income, and the disclosed maturity table.
2. Recompute net investment, interest income, and selling profit for a sample, tying payments, residuals, and options to source contracts.
3. Test commencement-date cutoff by confirming the date the asset was made available to the lessee.
4. Obtain lessee confirmations and review side agreements, buyback arrangements, and guarantees.
5. Challenge residual value estimates against market evidence, and test the credit loss allowance and collectibility assessments.
6. Test controls over lease administration systems, including classification logic, rate tables, and residual review workflows. Behavior varies by vendor and configuration.

---

### Common Pitfalls

- Treating the 75% and 90% reference points as mandatory bright lines, or ignoring the carve-out for commencement near the end of the asset's economic life.
- Applying the sales-type PV test to third-party residual guarantees, which belong to the DFL test under ASC 842 and are included in lease payments under IFRS 16.
- Failing to test collectibility, or recording a sales-type lease despite doubtful collection.
- Recognizing selling profit on a DFL at commencement, or on an IFRS 16 operating lease.
- Capitalizing initial direct costs that are not incremental to obtaining the lease.
- Including usage- or sales-based variable payments in the net investment.
- Failing to review the unguaranteed residual, or recognizing upward revisions.
- Classifying a sublease by reference to the underlying asset under IFRS 16, or by reference to the ROU asset under ASC 842.
- Treating lease incentives paid to the lessee as capital improvements without evaluating ownership and control.
- Continuing straight-line income on operating leases where collection is no longer probable under ASC 842.

---

**Conclusion**

Lessor accounting turns on one question: does the lease effectively sell or finance the asset, or does it rent the asset while the lessor keeps its economic risks? IFRS 16 answers with a two-way risks-and-rewards test. ASC 842 answers with five criteria for sales-type leases plus a separate direct financing test that also counts third-party guarantees and collectibility. Finance, sales-type, and direct financing leases produce a net investment with constant-yield interest income, and manufacturer or dealer lessors may also book a day-one selling profit. Operating leases keep the asset and spread income over the term. The judgments behind each step (fair value, residual value, guarantees, collectibility, component allocation, and incremental costs) are the focus points for forensic review, because modest changes in them move profit across periods and alter reported assets and credit losses.

**Related Topics**

- Lessee Classification and Accounting under ASC 842
- Lessee Accounting under IFRS 16
- Discount Rates and Variable Lease Payments
- Lease Modifications and Remeasurements
- Residual Value Guarantees and Purchase Options
- Sale-Leaseback Transactions and Failed Sale Accounting
- Embedded Lease Identification and Contract Analytics
- Credit Loss Models for Lease Receivables (IFRS 9 and ASC 326)
- Revenue Recognition for Bundled Lease Contracts (IFRS 15 and ASC 606)
- Forensic Analytics for Lessor Revenue and Residual Value Manipulation
- Lease Accounting Controls, ICFR, and Lease Administration Systems