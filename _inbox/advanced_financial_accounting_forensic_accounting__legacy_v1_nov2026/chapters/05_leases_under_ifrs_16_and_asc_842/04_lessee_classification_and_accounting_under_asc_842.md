## Lessee Classification and Accounting under ASC 842


### Scope and Purpose

ASC 842 (*Leases*, FASB Accounting Standards Codification Topic 842, issued through ASU 2016-02) requires lessees to recognize a **right-of-use (ROU) asset** and a **lease liability** for virtually all leases. The exception is the short-term lease election. The standard keeps a **dual model** for lessees: each lease is classified as either a **finance lease** or an **operating lease**. Classification does not change what appears on the balance sheet. It changes how expense is recognized and presented in the income statement and cash flow statement.

For forensic accountants, ASC 842 is a judgment-heavy area. Lease term, discount rate, component allocation, and classification thresholds all let management influence reported leverage, EBITDA, and covenant metrics.

**Key Points**

- Nearly all leases with terms over 12 months go on the balance sheet.
- Classification (finance vs. operating) is determined at commencement using five criteria. Meeting any one makes the lease a finance lease.
- Finance leases produce front-loaded expense (amortization plus interest). Operating leases produce a single straight-line lease cost.
- Judgments in lease term, discount rate, and component separation drive the measured amounts and are common manipulation points.
- Application depends on contract-specific facts. The percentage thresholds noted below are reference points under the Codification's implementation guidance, not mandatory bright lines.

---

### Core Terminology

| Term | Meaning |
| --- | --- |
| Commencement date | Date the lessor makes the underlying asset available for the lessee's use. Initial recognition and classification occur here. |
| Lease term | Noncancellable period plus certain optional periods (detailed below). |
| Lease payments | Fixed, in-substance fixed, index/rate-based variable, certain option and penalty payments, and probable residual value guarantee amounts. |
| Lease liability | Present value of lease payments not yet paid, discounted at the lease's discount rate. |
| ROU asset | Lessee's right to use the underlying asset over the lease term. |
| Incremental borrowing rate (IBR) | Rate the lessee would pay to borrow, on a collateralized basis over a similar term, an amount equal to the lease payments in a similar economic environment. |
| Initial direct costs (IDC) | Incremental costs that would not have been incurred had the lease not been obtained (e.g., a broker commission). |
| Lease incentive | Payments by the lessor to or on behalf of the lessee, or assumption of lessee costs. |
| Economic life | Period over which the asset is expected to be economically usable by one or more users, with normal maintenance, for its intended purpose. |
| Reasonably certain | A high threshold, higher than "more likely than not." It is the standard for including option periods in the lease term. |

---

### Lease Lifecycle Overview

```mermaid
flowchart LR
    A["Identify a lease"] --> B["Separate lease and nonlease components"]
    B --> C["Determine lease term and lease payments"]
    C --> D["Select discount rate"]
    D --> E["Classify: finance or operating"]
    E --> F["Initial measurement: liability and ROU asset"]
    F --> G["Subsequent measurement"]
    G --> H["Reassess, remeasure, or modify"]
    H --> I["Impair, derecognize, present, and disclose"]
```

---

### Identifying a Lease (ASC 842-10-15)

A contract is or contains a lease if it conveys the **right to control the use of an identified asset** for a period of time in exchange for consideration. Control requires both of the following:

1. **The right to obtain substantially all of the economic benefits** from use of the asset throughout the period.
2. **The right to direct the use** of the asset, meaning decision-making rights over how and for what purpose it is used. The customer may also hold this right where the relevant decisions are predetermined and it designed the asset or directed its operation.

**Identified asset.** The asset is explicitly or implicitly specified. A supplier's **substantive substitution right** (the practical ability to substitute, with an economic benefit from doing so) means there is no identified asset. A physically distinct portion of a larger asset (e.g., a floor of a building) can be an identified asset. A capacity portion that is not physically distinct generally cannot, unless it represents substantially all of the capacity.

**Embedded leases** are common in outsourcing, logistics, data center, power purchase, and manufacturing supply agreements. They are a frequent completeness risk, discussed in the forensic section.

---

### Separating Components

A contract may contain lease components (the right to use each underlying asset) and nonlease components (e.g., maintenance, common area maintenance, services).

- **Allocation.** Consideration is allocated to lease and nonlease components based on **relative standalone prices**, observable or estimated.
- **Practical expedient (by class of underlying asset).** The lessee may elect not to separate nonlease components and instead account for each lease component and associated nonlease components as a single lease component. This increases the ROU asset and lease liability.
- **Not components.** Items that do not transfer a good or service to the lessee, such as lessor's property taxes or insurance passed through to the lessee, are not separate components. They are treated as lease payments (if fixed) or variable payments.
- **Land and buildings.** The land element is generally accounted for separately from the building element unless the effect is insignificant.
- **Portfolio approach.** The lessee may apply the guidance to a portfolio of leases with similar characteristics if the result is not materially different from applying it lease by lease.

---

### Lease Term

The lease term begins at the commencement date, including any rent-free periods. It comprises:

1. The **noncancellable period** (the enforceable period).
2. Periods covered by an **extension option** the lessee is **reasonably certain** to exercise.
3. Periods covered by a **termination option** the lessee is **reasonably certain not** to exercise.
4. Periods covered by an option to extend or not terminate **controlled by the lessor**.

If both parties can terminate without permission from the other and with no more than an insignificant penalty, the lease is no longer enforceable beyond that point.

**Economic factors** relevant to "reasonably certain":

| Factor type | Examples |
| --- | --- |
| Contract-based | Below-market renewal rent, large penalties for non-renewal, residual value guarantees, restrictions or conditions on renewal |
| Asset-based | Significant leasehold improvements with remaining value, costs of relocation, specialized nature or location of the asset |
| Entity-based | Importance of the asset to operations, history of renewing similar leases |
| Market-based | Market rents for comparable assets (alone, market changes do not trigger reassessment) |

---

### Lease Payments

Lease payments included in the liability:

| Included | Excluded |
| --- | --- |
| Fixed payments (including in-substance fixed payments), less lease incentives payable to the lessee | Variable payments based on usage or performance (expensed when the obligation arises) |
| Variable payments based on an **index or rate**, measured using the index/rate at commencement | Subsequent changes in an index/rate (until remeasurement is triggered for another reason) |
| Exercise price of a purchase option the lessee is reasonably certain to exercise | Payments for nonlease components when separated |
| Termination penalties, if the lease term reflects the lessee exercising a termination option |  |
| Amounts **probable of being owed** under residual value guarantees |  |

**In-substance fixed payments** are payments structured as variable but unavoidable (e.g., a "variable" payment that has a fixed minimum with no realistic scenario of falling below it). They are included in the liability.

**Incentive timing.** Incentives *payable* to the lessee reduce lease payments in the liability. Incentives *received* at or before commencement reduce the ROU asset.

---

### Discount Rate

1. Use the **rate implicit in the lease** if it is readily determinable.
2. Otherwise use the lessee's **incremental borrowing rate** (collateralized, similar term, similar economic environment).
3. A lessee that is not a public business entity may elect a **risk-free rate** by class of underlying asset (expanded by ASU 2021-09).

The rate is set at commencement and generally retained, subject to the remeasurement rules below.

**Sensitivity.** A higher IBR lowers the liability and ROU asset and also lowers the PV ratio used in the classification test. A one-percentage-point change in the rate on a five-year lease moves the liability by roughly 4–5%. Illustrative figures appear in the classification sensitivity table.

---

### Classification Criteria (ASC 842-10-25-2)

At commencement, the lease is a **finance lease** if **any one** of the following is met. Otherwise it is an **operating lease**.

| # | Criterion | Reference point |
| --- | --- | --- |
| a | Ownership of the asset transfers to the lessee by the end of the term | Contractual transfer |
| b | The lessee holds a purchase option it is **reasonably certain** to exercise | Evaluate economic incentives |
| c | The lease term is for the **major part of the remaining economic life** | Commonly 75% or more. Not applied if commencement falls at or near the end of the asset's economic life (e.g., the last 25%) |
| d | The PV of lease payments plus any residual value guarantee provided by the lessee (not already in lease payments) equals or exceeds **substantially all of the fair value** of the asset | Commonly 90% or more |
| e | The asset is so specialized it is expected to have **no alternative use** to the lessor at the end of the term | Judgment on asset nature |

The PV test is:

$$\frac{PV(\text{lease payments} + \text{lessee-provided residual value guarantee})}{FV_{\text{asset}}} \geq 90\%$$

```mermaid
flowchart TD
    A["Lease commencement"] --> B{"Short-term lease election applies? Term 12 months or less and no reasonably certain purchase option"}
    B -- Yes --> C["Straight-line expense only, no ROU asset or lease liability"]
    B -- No --> D{"Ownership transfers by end of term?"}
    D -- Yes --> Z["FINANCE LEASE"]
    D -- No --> E{"Purchase option reasonably certain to be exercised?"}
    E -- Yes --> Z
    E -- No --> F{"Lease term is major part of remaining economic life?"}
    F -- Yes --> Z
    F -- No --> G{"PV of payments plus lessee residual value guarantee is substantially all of fair value?"}
    G -- Yes --> Z
    G -- No --> H{"Asset so specialized it has no alternative use to lessor?"}
    H -- Yes --> Z
    H -- No --> Y["OPERATING LEASE"]
```

#### Classification Sensitivity to the Discount Rate

Consider a five-year lease of equipment with annual payments in arrears of $100,000. The equipment has a fair value of $450,000 and an economic life of 8 years. Only the PV test is potentially met, since the term is 62.5% of the economic life.

| IBR | PV of payments | PV ÷ fair value | Classification |
| --- | --- | --- | --- |
| 4.0% | $445,182 | 98.9% | Finance |
| 6.0% | $421,236 | 93.6% | Finance |
| 7.5% | $404,588 | 89.9% | Operating |
| 8.0% | $399,271 | 88.7% | Operating |

The classification flips at an IBR of roughly 7.5%. This is why the discount rate, together with asset fair value and economic life estimates, is a primary forensic focus.

#### Reassessing Classification

Classification is reassessed only when:

- The lease is modified and the modification is not accounted for as a separate contract, or
- The lease term or purchase option assessment changes (a triggered reassessment, covered below).

---

### Initial Measurement

At commencement:

$$LL_0 = \sum_{t=1}^{n} \frac{P_t}{(1+r)^t}$$

where $P_t$ is each remaining lease payment (including any probable residual value guarantee and reasonably certain purchase option price in the final period), $r$ is the discount rate, and $n$ is the number of periods in the lease term.

For level payments in arrears:

$$PV = P \times \frac{1-(1+r)^{-n}}{r}$$



$$ROU_0 = LL_0 + \text{prepaid lease payments} + \text{IDC} - \text{lease incentives received}$$

**Initial direct costs** include costs that are incremental to obtaining the lease, such as broker commissions or payments to an existing tenant to vacate. General overhead, internal salaries, and generally legal or tax advice costs would have been incurred regardless and are expensed.

---

### Subsequent Measurement

#### Finance Leases

- **Liability:** accreted using the effective interest method. Interest expense equals $r \times$ opening liability, and the liability is reduced by payments.
- **ROU asset:** amortized, generally straight-line, over the shorter of the lease term and the asset's useful life. If ownership transfers or a purchase option is reasonably certain, amortization runs over the useful life.
- **Income statement:** interest expense and amortization expense are presented separately, producing **front-loaded** total expense.

#### Operating Leases

- **Liability:** accreted at the commencement discount rate and reduced by payments.
- **Single lease cost:** recognized on a **straight-line** basis over the lease term. Total lease cost equals total payments plus IDC plus prepaid rent less incentives, spread evenly.
- **ROU asset:** carried as a derived balance. Periodic reduction equals straight-line lease cost minus interest accretion on the liability.

$$ROU_{\text{operating, subsequent}} = LL - \text{unamortized incentives} + \text{prepaid/accrued rent adjustments} + \text{unamortized IDC}$$

Variable payments not in the liability and short-term lease payments are expensed as incurred.

#### Expense Profile Comparison

The graphic below uses the same cash flows (five annual payments of $100,000) and rate (6%) as the worked examples. Its only difference is classification.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 380" width="680" height="380" role="img" aria-label="Finance versus operating lease expense by year (svg_diagram)">
<title>Finance vs Operating Lease Expense by Year (svg_diagram)</title>
<text x="340" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Finance vs Operating Lease Expense by Year (svg_diagram)</text>
<text x="22" y="165" font-size="12" fill="currentColor" transform="rotate(-90 22 165)" text-anchor="middle">Annual expense (USD thousands)</text>
<line x1="80" y1="270" x2="620" y2="270" stroke="currentColor" stroke-opacity="0.35" />
<line x1="80" y1="207.1" x2="620" y2="207.1" stroke="currentColor" stroke-opacity="0.15" />
<line x1="80" y1="144.3" x2="620" y2="144.3" stroke="currentColor" stroke-opacity="0.15" />
<line x1="80" y1="81.4" x2="620" y2="81.4" stroke="currentColor" stroke-opacity="0.15" />
<line x1="80" y1="50" x2="80" y2="270" stroke="currentColor" stroke-opacity="0.5" />
<text x="72" y="274" font-size="12" text-anchor="end" fill="currentColor">80</text>
<text x="72" y="211" font-size="12" text-anchor="end" fill="currentColor">90</text>
<text x="72" y="148" font-size="12" text-anchor="end" fill="currentColor">100</text>
<text x="72" y="85" font-size="12" text-anchor="end" fill="currentColor">110</text>
<text x="130" y="292" font-size="12" text-anchor="middle" fill="currentColor">Year 1</text>
<text x="245" y="292" font-size="12" text-anchor="middle" fill="currentColor">Year 2</text>
<text x="360" y="292" font-size="12" text-anchor="middle" fill="currentColor">Year 3</text>
<text x="475" y="292" font-size="12" text-anchor="middle" fill="currentColor">Year 4</text>
<text x="590" y="292" font-size="12" text-anchor="middle" fill="currentColor">Year 5</text>
<polyline points="130,84.4 245,112.6 360,142.5 475,174.2 590,207.7" fill="none" stroke="#d9534f" stroke-width="2.5" />
<line x1="130" y1="144.3" x2="590" y2="144.3" stroke="#2b7bb9" stroke-width="2.5" stroke-dasharray="6 4" />
<circle cx="130" cy="84.4" r="4" fill="#d9534f" />
<circle cx="245" cy="112.6" r="4" fill="#d9534f" />
<circle cx="360" cy="142.5" r="4" fill="#d9534f" />
<circle cx="475" cy="174.2" r="4" fill="#d9534f" />
<circle cx="590" cy="207.7" r="4" fill="#d9534f" />
<text x="130" y="74" font-size="11" text-anchor="middle" fill="currentColor">109.5</text>
<text x="245" y="102" font-size="11" text-anchor="middle" fill="currentColor">105.0</text>
<text x="360" y="132" font-size="11" text-anchor="middle" fill="currentColor">100.3</text>
<text x="475" y="164" font-size="11" text-anchor="middle" fill="currentColor">95.2</text>
<text x="590" y="197" font-size="11" text-anchor="middle" fill="currentColor">89.9</text>
<text x="560" y="136" font-size="11" text-anchor="middle" fill="currentColor">100.0 flat</text>
<line x1="150" y1="332" x2="185" y2="332" stroke="#d9534f" stroke-width="2.5" />
<text x="192" y="336" font-size="12" fill="currentColor">Finance lease: amortization + interest</text>
<line x1="410" y1="332" x2="445" y2="332" stroke="#2b7bb9" stroke-width="2.5" stroke-dasharray="6 4" />
<text x="452" y="336" font-size="12" fill="currentColor">Operating lease: straight-line</text>
<text x="340" y="362" font-size="11" text-anchor="middle" fill="currentColor">Y-axis truncated at 80. Both profiles total 500 over five years.</text>
</svg>

---

### Worked Examples

#### Example A and B: Same Cash Flows, Different Classification

**Example**

A lessee leases equipment for 5 years with payments of $100,000 at the end of each year. There is no purchase option, no ownership transfer, no residual value guarantee, and the asset is not specialized. The IBR is 6%, and the economic life is 8 years.

$$LL_0 = 100{,}000 \times \frac{1-(1.06)^{-5}}{0.06} \approx 421{,}236$$

- **Case A:** fair value is $450,000. The PV ratio is 93.6%, which is at or above 90%, so the lease is a **finance lease** (criterion d). The term is 62.5% of economic life, so criterion c is not met.
- **Case B:** fair value is $650,000. The PV ratio is 64.8%, no criterion is met, and the lease is an **operating lease**.

**Output** (liability schedule, identical in both cases)

| Year | Opening liability | Interest at 6% | Payment | Principal | Closing liability |
| --- | --- | --- | --- | --- | --- |
| 1 | $421,236 | $25,274 | $100,000 | $74,726 | $346,510 |
| 2 | $346,510 | $20,791 | $100,000 | $79,209 | $267,301 |
| 3 | $267,301 | $16,038 | $100,000 | $83,962 | $183,339 |
| 4 | $183,339 | $11,000 | $100,000 | $89,000 | $94,339 |
| 5 | $94,339 | $5,661 | $100,000 | $94,339 | $0 |

Year 5 interest is the balancing figure for rounding.

**Output** (income statement effect by year)

| Year | Case A: amortization | Case A: interest | **Case A: total** | **Case B: operating cost** |
| --- | --- | --- | --- | --- |
| 1 | $84,247 | $25,274 | **$109,521** | **$100,000** |
| 2 | $84,247 | $20,791 | **$105,038** | **$100,000** |
| 3 | $84,247 | $16,038 | **$100,285** | **$100,000** |
| 4 | $84,247 | $11,000 | **$95,247** | **$100,000** |
| 5 | $84,248 | $5,661 | **$89,909** | **$100,000** |
| Total | $421,236 | $78,764 | **$500,000** | **$500,000** |

**Journal entries, Case A (finance), Year 1:**

```text
Commencement:
  Dr ROU asset - finance            421,236
      Cr Lease liability - finance          421,236

Payment and interest:
  Dr Interest expense                25,274
  Dr Lease liability - finance       74,726
      Cr Cash                               100,000

Amortization:
  Dr Amortization expense (ROU)      84,247
      Cr ROU asset - finance (accumulated amortization)  84,247
```

**Journal entries, Case B (operating), Year 1:**

```text
Commencement:
  Dr ROU asset - operating          421,236
      Cr Lease liability - operating        421,236

Accretion of liability:
  Dr Operating lease cost            25,274
      Cr Lease liability - operating         25,274

Payment:
  Dr Lease liability - operating    100,000
      Cr Cash                               100,000

ROU asset reduction (plug to straight-line cost of 100,000):
  Dr Operating lease cost            74,726
      Cr ROU asset - operating               74,726
```

#### Example C: Escalating Rent, Incentive, Prepaid Rent, and IDC

**Example**

An office lease runs 3 years with payments at each year-end of $100,000, $110,000, and $120,000. The IBR is 5%. The lessee pays $10,000 of rent at signing, incurs $8,000 of broker commission (IDC), and receives a $15,000 tenant improvement allowance at commencement. The lease is classified as operating.

$$LL_0 = \frac{100{,}000}{1.05} + \frac{110{,}000}{1.05^2} + \frac{120{,}000}{1.05^3} \approx 298{,}672$$



$$ROU_0 = 298{,}672 + 10{,}000 + 8{,}000 - 15{,}000 = 301{,}672$$

Total lease cost is $330,000 of payments + $10,000 prepaid + $8,000 IDC − $15,000 incentive = $333,000. Straight-line cost is **$111,000 per year**.

**Output**

| Year | Opening liability | Accretion (5%) | Payment | Closing liability | ROU reduction (111,000 − accretion) | Closing ROU |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | $298,672 | $14,934 | $100,000 | $213,606 | $96,066 | $205,606 |
| 2 | $213,606 | $10,680 | $110,000 | $114,286 | $100,320 | $105,286 |
| 3 | $114,286 | $5,714 | $120,000 | $0 | $105,286 | $0 |

The cumulative difference between straight-line cost and cash payments is absorbed into the ROU asset, replacing the old "deferred rent" liability.

#### Example D: Remeasurement on a Reassessed Option

**Example**

Continuing Example C, at the end of Year 1 the lessee makes a significant leasehold investment not anticipated at commencement. This is a triggering event within its control that makes a 2-year extension at $120,000 per year reasonably certain. The updated IBR is 6%.

Remaining payments are $110,000 (Year 2), $120,000 (Year 3), $120,000 (Year 4), and $120,000 (Year 5):

$$LL_{\text{new}} = \frac{110{,}000}{1.06} + \frac{120{,}000}{1.06^2} + \frac{120{,}000}{1.06^3} + \frac{120{,}000}{1.06^4} \approx 406{,}379$$

- Liability before remeasurement: $213,606. Increase: **$192,773**, with a corresponding increase to the ROU asset.
- Journal entry: Dr ROU asset $192,773, Cr Lease liability $192,773.
- New straight-line cost = (remaining payments $470,000 − net ROU/liability difference of $8,000) ÷ 4 years = **$115,500 per year**.

**Conclusion**

A change in term changes the discount rate, the liability, the ROU asset, and the periodic cost. Because a lease term reassessment also triggers re-evaluation of classification using the updated rate, a lease may reclassify (operating to finance or the reverse).

---

### Reassessment, Remeasurement, and Modification

#### Reassessment of Term and Purchase Option (ASC 842-10-35-1)

The lessee reassesses the lease term or purchase option **only** upon:

- A significant event or change in circumstances within the lessee's control that directly affects whether an option is reasonably certain to be exercised (e.g., significant unanticipated leasehold improvements, a sublease of the asset);
- A contractual event that obliges the lessee to exercise or not exercise an option;
- The lessee electing to exercise an option it had assessed as not reasonably certain; or
- The lessee electing not to exercise an option it had assessed as reasonably certain.

Market-only changes (e.g., rising market rents) do not trigger reassessment.

#### Remeasurement of the Lease Liability (ASC 842-20-35-4)

| Trigger | Discount rate |
| --- | --- |
| Lease modification not accounted for as a separate contract | Updated at the effective date |
| Change in lease term | Updated at the date of the event |
| Change in purchase option assessment | Updated at the date of the event |
| Change in amounts probable of being owed under a residual value guarantee | Generally original rate |
| Resolution of a contingency that makes variable payments fixed | Generally original rate |

The ROU asset is adjusted by the amount of remeasurement. If the ROU asset is reduced to zero, the remainder is recognized in profit or loss.

**Index-based payments** are not remeasured for index changes until a remeasurement occurs for another reason. Increases in payments from index changes are expensed as variable lease cost in the period.

#### Modifications

A modification is accounted for as a **separate contract** if (a) it grants an additional right of use not in the original contract, and (b) the increase in consideration is commensurate with the standalone price for that additional right (adjusted for circumstances). Otherwise:

1. Reassess classification at the effective date of the modification.
2. Remeasure the liability using the discount rate at the effective date.
3. Adjust the ROU asset by the remeasurement amount.

For **partial terminations** (a reduction in space or term), the ROU asset is reduced proportionately. The difference between the reduction in the liability and the reduction in the ROU asset is recognized as a gain or loss. A **full termination** derecognizes both balances, with any difference in profit or loss.

---

### Impairment of ROU Assets

ROU assets are tested under **ASC 360-10** (*Property, Plant, and Equipment*: impairment or disposal of long-lived assets). Under that guidance, long-lived assets are tested for recoverability when indicators of impairment arise, grouped at the lowest level with identifiable cash flows.

- **Triggers:** abandonment of leased space, subleasing at rents below the head lease, store or plant closures, sustained operating losses at the asset-group level.
- **After impairment of an operating lease ROU asset:** the lessee amortizes the remaining ROU balance **straight-line** and continues to accrete the liability. Total lease cost is no longer a single straight-line amount and becomes front-loaded.
- **After impairment of a finance lease ROU asset:** amortization continues, typically straight-line over the remaining term on the new carrying amount.

---

### Short-Term Leases, Policy Elections, and Practical Expedients

| Item | Treatment |
| --- | --- |
| **Short-term lease exemption** | Term of 12 months or less at commencement with no purchase option the lessee is reasonably certain to exercise. Elected by class of underlying asset. Expense is straight-line and no ROU asset or liability is recognized. |
| Lapse of exemption | If the term changes so that it exceeds 12 months, the lessee accounts for the lease as a new lease at that date. |
| **No low-value exemption** | ASC 842 has no low-value asset exemption. Entities may rely on a capitalization policy consistent with their PP&E policies. |
| **Combine components** | Elect by class of underlying asset to not separate nonlease components. |
| **Risk-free rate** | Available by class of asset to lessees that are not public business entities. |
| **Portfolio approach** | Apply to leases with similar characteristics when the effect is not materially different. |
| **Transition package** | No reassessment of whether contracts contain leases, lease classification, or initial direct costs for leases that existed at adoption. |

---

### Subleases, Sale-Leasebacks, and Common Control Arrangements

- **Subleases.** The sublessor remains the lessee on the head lease and acts as lessor on the sublease. A sublease is classified by reference to the **underlying asset**, not the ROU asset. Head lease accounting is unaffected by the sublease, although the sublease may trigger an impairment test.
- **Sale-leasebacks.** A transfer qualifies as a sale only if control transfers under ASC 606 (*Revenue from Contracts with Customers*) and the leaseback is not a finance lease. If the leaseback is a finance lease or the transfer fails the sale tests, the seller-lessee accounts for the transaction as a financing. A repurchase option generally precludes sale accounting unless it is at fair value and the asset is not specialized.
- **Common control arrangements (ASU 2023-01).** Leasehold improvements associated with common control leases are amortized over their useful life to the common control group, as long as the lessee controls the use of the underlying asset through a lease. An entity that is not a public business entity may elect a practical expedient to use the written terms and conditions of the arrangement to determine whether a lease exists and its classification.

---

### Presentation and Disclosure

#### Balance Sheet

- ROU assets and lease liabilities are presented separately from other assets and liabilities, or the line items that include them are disclosed.
- Finance lease and operating lease balances are presented separately, either on the face of the balance sheet or in the notes.
- Lease liabilities are split between current and noncurrent portions.

#### Income Statement

- **Finance leases:** amortization of the ROU asset and interest on the liability, presented separately.
- **Operating leases:** a single lease cost within operating expenses.
- Short-term and variable lease costs are expensed as incurred.

#### Cash Flow Statement

| Item | Classification |
| --- | --- |
| Operating lease payments | Operating activities |
| Finance lease principal payments | Financing activities |
| Finance lease interest payments | Per ASC 230 (*Statement of Cash Flows*), generally operating |
| Variable and short-term lease payments | Operating activities |
| ROU assets obtained in exchange for new lease liabilities | Non-cash disclosure |

#### Required Disclosures (ASC 842-20-50)

- **Qualitative:** nature of leases, significant judgments (lease term options, discount rate), variable payment terms, restrictions or covenants.
- **Components of lease cost:** finance lease cost (amortization and interest), operating lease cost, short-term lease cost, variable lease cost, sublease income.
- **Weighted-average remaining lease term and weighted-average discount rate** for finance and operating leases separately.
- **Maturity analysis** of undiscounted cash flows for each of the next five years and thereafter, with a **reconciliation** to the lease liability on the balance sheet (the difference being imputed interest).
- **Cash paid** for amounts in the liability and non-cash ROU assets obtained.

---

### Comparison with IFRS 16

IFRS 16 (*Leases*, the International Accounting Standards Board standard) uses a single lessee model in which all leases are accounted for like finance leases. This table shows where lessee accounting under ASC 842 and IFRS 16 differs.

| Area | ASC 842 | IFRS 16 |
| --- | --- | --- |
| Lessee model | Dual: finance or operating | Single: depreciation plus interest for all leases |
| Income statement | Operating lease cost is a single straight-line line | Depreciation and interest, front-loaded expense |
| Exemptions | Short-term only | Short-term and low-value assets |
| Index-linked payment changes | Not remeasured until another trigger | Liability remeasured when cash flows change |
| Residual value guarantee | Amounts probable of being owed | Amounts expected to be payable |
| Sublease classification | By reference to the underlying asset | By reference to the ROU asset |
| Cash flows | Operating lease payments entirely operating | Principal in financing, interest per IAS 7 policy |
| Risk-free rate election | Available to non-public business entities | Not available |

---

### Transition (Summary)

- ASC 842 was effective for public business entities for fiscal years beginning after December 15, 2018, and for all other entities for fiscal years beginning after December 15, 2021.
- The modified retrospective approach applied, with an optional transition method (ASU 2018-11) recognizing a cumulative-effect adjustment to opening retained earnings in the adoption period without restating comparatives.
- Previously classified capital leases became finance leases. Operating leases were recognized at the PV of remaining payments, with the ROU asset adjusted for prepaid and accrued rent.

---

### Forensic Accounting Perspective

Lease accounting is exposed to manipulation because multiple unobservable inputs interact with threshold-based classification and balance sheet leverage.

| Area | Possible manipulation | Indicator | Procedure |
| --- | --- | --- | --- |
| **Lease population completeness** | Failing to identify embedded leases in service or supply contracts | Contracts with dedicated assets, fixed-capacity pricing, or named equipment that are not in the lease register | Analyze vendor master and AP for recurring payments tied to specific assets, review contract inventory |
| **Lease term** | Excluding likely renewals to reduce liabilities or including them to avoid short-term treatment | Repeated 12-month renewals, sizable improvements on short-term leases, renewal history not reflected | Compare assumed terms to renewal history and capital spend in the leased space |
| **Discount rate** | Using lower or higher IBRs to move the PV ratio or shrink the liability | Weighted-average rates well outside peer ranges, rates unchanged across periods of rate changes | Benchmark against peer disclosures and recompute with market-supported IBR curves |
| **Classification threshold** | Structuring to keep the PV ratio just below 90% or the term just below 75% of economic life | Clustering of ratios just under thresholds [Inference: a heuristic, not proof] | Recompute PV ratios, evaluate fair value and economic life support |
| **Component allocation** | Allocating more consideration to nonlease components to reduce the lease liability | Large unexplained service components, allocations inconsistent with standalone prices | Test standalone price support and expedient elections |
| **Variable payments** | Labeling fixed payments as "variable" to keep them off balance sheet | Minimum payments or floors, payments that are unavoidable in practice | Review contractual terms for in-substance fixed payments |
| **Residual value guarantees** | Understating amounts probable of being owed | Guarantees with history of shortfalls | Compare to market values for returned assets |
| **Impairment and abandonment** | Failing to test ROU assets for closed or vacated facilities | Closed locations, sublease rents below head lease cost | Reconcile operational closures to impairment analysis |
| **Related party leases** | Off-market terms, undisclosed arrangements | Rents inconsistent with market, shared ownership | Compare to market comparables, review related-party disclosures |
| **Sale-leasebacks** | Treating financings as sales to move assets and debt off the balance sheet | Repurchase features, leaseback terms mirroring financing | Evaluate control transfer and leaseback classification |

**Metric effects to monitor.** Finance lease amortization and interest sit below operating profit measures such as EBITDA, whereas operating lease cost reduces EBITDA. Classification can therefore shift EBITDA, leverage ratios, and covenant compliance, even though total cash flows are identical.

**Substantive procedures:**

1. Reconcile the lease register to the general ledger, rent expense, and the disclosed maturity table.
2. Recalculate liabilities, interest, ROU balances, and straight-line cost for a sample.
3. Test input data (payment schedules, escalators, options) to source contracts.
4. Compare weighted-average term and discount rate disclosures across periods and peers.
5. Review control environment over lease administration software, input approvals, and reassessment triggers.

---

### Common Pitfalls

- Treating the 75% and 90% reference points as mandatory bright lines or ignoring the "at or near end of economic life" carve-out.
- Using the IBR of the parent or a rate unrelated to collateralized borrowing for the lessee entity.
- Including incentives received twice, once reducing payments and once reducing the ROU asset.
- Failing to update the discount rate on lease term reassessment or modification.
- Remeasuring index-linked payments each period when no other trigger has occurred.
- Capitalizing non-incremental costs as IDC.
- Omitting impairment tests for ROU assets of closed or subleased facilities.
- Misclassifying cash flows, such as presenting operating lease payments in financing activities.

---

**Conclusion**

ASC 842 places virtually all leases on the lessee's balance sheet but preserves the finance versus operating distinction, which drives expense recognition and cash flow presentation. The core mechanics are consistent: determine the lease term and payments, select the discount rate, classify using the five criteria, measure the liability and ROU asset, and subsequently accrete, amortize, reassess, and impair. The judgments behind each step (term, rate, component allocation, fair value, economic life) are the focus points for forensic review, since modest changes in those inputs can flip classification and shift reported leverage and earnings metrics.

**Related Topics**

- Lessor Classification and Accounting under ASC 842 (sales-type, direct financing, and operating leases)
- Lease Modifications and Remeasurements in Depth
- Sale-Leaseback Transactions and Failed Sale Accounting
- Lessee Accounting under IFRS 16
- Embedded Lease Identification and Contract Analytics
- Discount Rate Determination and IBR Methodologies
- Impairment of Long-Lived Assets (ASC 360-10) and ROU Assets
- Forensic Detection of Lease-Related Financial Statement Manipulation
- Lease Accounting Controls, ICFR, and Lease Administration Systems
- Lease-Adjusted Leverage and EBITDA Normalization