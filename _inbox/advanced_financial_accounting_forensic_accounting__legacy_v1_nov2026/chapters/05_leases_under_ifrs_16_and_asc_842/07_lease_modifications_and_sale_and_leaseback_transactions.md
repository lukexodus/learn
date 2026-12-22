## Lease Modifications and Sale and Leaseback Transactions

<syllabot_broad_topic/>

### Scope and Purpose

This item covers two situations in which lease accounting is re-performed or the underlying asset changes hands: **lease modifications** (contract changes after commencement) and **sale and leaseback transactions** (an owner sells an asset and leases it back). Both are governed by IFRS 16 (*Leases*, IASB) and ASC 842 (*Leases*, FASB Accounting Standards Codification). Sale and leaseback also depends on the revenue standards, IFRS 15 and ASC 606 (*Revenue from Contracts with Customers*), for the "is it a sale?" decision.

- **Modifications** change the scope of a lease or the consideration for it. Depending on the facts, the result is a separate new lease, a remeasurement of the lease liability and right-of-use (ROU) asset, a partial or full termination with a gain or loss, or a change of lessor classification.
- **Sale and leaseback** combines an asset transfer with a lease. The accounting turns on whether control of the asset truly transferred, whether prices and rents are at market, and which framework applies. The same facts can produce very different gains.

For forensic accountants, both areas offer management discretion over the timing and size of gains, the carrying amount of liabilities, and the classification of financing versus sale. Inputs such as effective dates, fair value appraisals, discount rates, and informal side terms are the usual points of manipulation.

**Key Points**

- A **modification** is a change in scope or consideration that was not part of the original terms, effective when both parties agree. A change in assumptions under unchanged terms, such as exercising an option, is a reassessment and not a modification.
- A modification is a **separate lease** only if it adds the right to use an additional underlying asset and the price rises by an amount commensurate with the standalone price. Otherwise the existing lease is remeasured at a **revised discount rate**.
- A modification that reduces scope or shortens the term leads to a **proportionate reduction of the ROU asset** and a gain or loss for the difference.
- ASC 842 also requires a lessee to **reassess classification** (finance or operating) at the modification's effective date. IFRS 16 has a single lessee model, so there is nothing to reclassify.
- A sale and leaseback is a **sale** only if control transfers under IFRS 15 or ASC 606. A seller call option, or (under ASC 842) a leaseback classified as a finance lease, generally prevents sale accounting.
- Under **IFRS 16**, the seller-lessee recognizes only the gain relating to the rights transferred. Under **ASC 842**, a qualifying sale produces the full gain or loss, adjusted for off-market terms.
- Off-market terms are adjusted: below-market rent is a prepayment, and above-market terms are additional financing.
- A failed sale is a financing. The seller-lessee keeps the asset and records a financial liability. The buyer-lessor records a receivable.
- Application depends on contract-specific facts. Percentage thresholds noted below are commonly used reference points, not mandatory bright lines. Lease administration software behavior varies by vendor and configuration.

---

### Foundational Concepts (Refresher)

| Term | Meaning |
| --- | --- |
| Lease modification | A change in the scope of a lease, or in the consideration for a lease, that was not part of the original terms and conditions (for example, adding or removing an underlying asset, extending or shortening the term, changing rent). |
| Effective date of modification | The date both parties agree to the modification. Accounting is applied from this date. |
| Standalone price | The price a lessor would charge for the additional right of use as a separate contract, adjusted for the circumstances of the particular contract (for example, savings in marketing costs when the customer already leases from the lessor). |
| Lease liability | Present value of unpaid lease payments discounted at the lease's discount rate. |
| ROU asset | The lessee's right to use the underlying asset over the lease term. |
| Remeasurement | Recalculation of the lease liability at a specified rate, with a corresponding adjustment to the ROU asset. |
| Reassessment | A change in estimates (lease term, purchase option) under existing contract terms. It is not a modification. |
| Net investment in the lease | A lessor's receivable plus unguaranteed residual under a finance lease (IFRS 16), sales-type lease, or direct financing lease (ASC 842). |
| Seller-lessee / buyer-lessor | The party that transfers the asset and leases it back, and the party that acquires it and leases it out. |
| Off-market terms | A sale price different from fair value, or rents different from market rents. |
| Financial liability / financial asset | The seller-lessee's debt (and the buyer-lessor's receivable) recognized when a transfer fails sale accounting. |

---

### Part 1: Lease Modifications

#### Modification versus Reassessment

The first judgment is whether an event is a modification at all, because the measurement rules and discount rate triggers differ.

| Event | Nature | Discount rate | ASC 842 lessee classification reassessed? |
| --- | --- | --- | --- |
| Amendment changing scope or consideration | Modification | Revised at the effective date | Yes, for modifications not accounted for as separate contracts |
| Lessee exercises an option outside its lease term assessment, or significant event within its control changes the option assessment | Reassessment (remeasurement), not a modification | Revised at the date of the event | Yes, when the term or purchase option assessment changes |
| Index or rate-based payments change | Neither | IFRS 16: unchanged (revised only for floating interest rate changes). ASC 842: no remeasurement | No |
| Exercise of an option already in the lease term | Neither | Not applicable | No |
| Change to a nonlease component only | Not a lease modification | Not applicable | Not applicable |
| Concession already provided for in the original contract (for example, a clause waiving rent on specified events) | Not a modification: apply the original terms | Not applicable | Not applicable |

An amendment that is documented informally, or that never reaches formal agreement, may be missed. The effective date is when both parties agree, and not necessarily when a document is signed. Retroactive rent changes are accounted for at the effective date, with the catch-up flowing through the remeasurement, and prior periods are not restated.

#### Lessee Accounting: Decision Flow

```mermaid
flowchart TD
    A["Change agreed by both parties"] --> B{"Change in scope or consideration not part of the original terms?"}
    B -- No --> R["Not a modification: check reassessment triggers such as option exercise or term change"]
    B -- Yes --> C{"Adds right to use one or more additional underlying assets, and consideration rises by about the standalone price?"}
    C -- Yes --> S["Separate lease: new ROU asset and liability. Original lease unchanged"]
    C -- No --> D["At effective date: allocate consideration, redetermine lease term, set revised discount rate"]
    D --> E{"Decreases scope or shortens the term?"}
    E -- Yes --> F["Reduce ROU asset proportionately and recognize gain or loss. Then remeasure remaining liability and adjust ROU asset"]
    E -- No --> G["Remeasure liability. Adjust ROU asset by the same amount"]
    F --> H["ASC 842 lessee only: reassess finance or operating classification at effective date"]
    G --> H
    H --> I["Subsequent measurement under IFRS 16 single model, or ASC 842 classification as reassessed"]
```

#### Separate Lease Test

A modification is accounted for as a **separate lease** (IFRS 16.44 to 45; ASC 842-10-25-8) only if **both** conditions hold:

1. It grants an additional right of use not included in the original contract (IFRS 16: it increases scope by adding the right to use one or more underlying assets).
2. The increase in consideration is commensurate with the standalone price for the additional right, adjusted for the circumstances of the contract.

Consequences and judgments:

- **Extending the term of an existing asset** or changing rent on the same asset does not add an underlying asset, so it is not a separate lease.
- The standalone price needs support. Common evidence is market rents for comparable space or equipment, adjusted for the lessor's avoided costs.
- If the modification is a separate lease, the original lease is untouched, and the lessee measures the new lease at the effective date using a discount rate at that date.

#### Modifications That Are Not Separate Leases

**IFRS 16.45 to 46 (lessee).** At the effective date the lessee:

1. Allocates the consideration in the modified contract between lease and nonlease components.
2. Determines the lease term of the modified lease.
3. Remeasures the lease liability by discounting the revised payments at a **revised discount rate**: the rate implicit in the lease for the remainder of the term if readily determinable, otherwise the incremental borrowing rate (IBR) at the effective date.
4. Adjusts the ROU asset:
   - For modifications that decrease scope, it decreases the ROU asset to reflect the partial or full termination and recognizes any gain or loss in profit or loss.
   - For all other modifications, it adjusts the ROU asset by the amount of the remeasurement.

**ASC 842-10-25-8 to 25-18 and 842-20-35 (lessee).** At the effective date the lessee:

1. Reallocates consideration and redetermines the lease term.
2. **Reassesses classification** using the modified terms and the facts at that date (remaining economic life, fair value of the asset).
3. Remeasures the lease liability using the discount rate for the modified lease at the effective date. A lessee that is not a public business entity and has elected the risk-free rate uses that rate.
4. For a modification that fully or partially terminates the lease (reducing the assets leased or shortening the term), decreases the ROU asset on a basis proportionate to the termination. The difference between the reduction in the liability and the proportionate reduction in the ROU asset is a gain or loss at the effective date. For other modifications, it adjusts the ROU asset by the remeasurement amount.

Core formulas:

$$LL_{\text{new}} = \sum_{t=1}^{m}\frac{P'_t}{(1+r')^t}$$

where $P'_t$ are the revised remaining payments, $r'$ is the revised discount rate, and $m$ is the remaining modified term. For a partial termination of proportion $\alpha$ (the share of the original right of use that is terminated):

$$\text{Gain or (loss)} = \alpha \times LL_0 - \alpha \times ROU_0 = \alpha\,(LL_0 - ROU_0)$$

Because $LL_0 - ROU_0$ reflects accumulated depreciation or amortization, impairments, prepaid rent, incentives, and straight-line effects, the gain or loss arises when the liability and the ROU asset have diverged. After the proportionate reduction, the remaining liability is remeasured at the revised rate and the ROU asset is adjusted by the difference.

#### Types of Modification and Treatment

| Modification | Lessee treatment |
| --- | --- |
| Adds a different asset at about its standalone price | Separate lease |
| Adds a different asset at a materially different price | Not separate: remeasure the whole lease at a revised rate |
| Extends the term (no added asset) | Remeasure at a revised rate. ROU asset adjusted by the change in liability |
| Shortens the term or reduces space or assets | Partial termination: proportionate ROU reduction, gain or loss, then remeasure remaining liability |
| Changes rent only (up or down) | Remeasure at a revised rate. ROU asset adjusted |
| Defers payments without changing the total | Changes the timing of payments, so it generally falls within the modification model |
| Terminates the lease entirely | Derecognize liability and ROU asset. Termination payment and any difference go to profit or loss |
| Changes only a nonlease component | Not a lease modification |

IFRS 16 does not prescribe the basis for the proportionate ROU reduction. Proportioning by the share of space, capacity, or remaining term is common [Inference: practice-based, so document the basis consistently]. Treatment of a modification that only shortens the term, without removing physical scope, is also a judgment area under IFRS 16, and ASC 842 explicitly proportions it.

#### ASC 842 Classification Reassessment

At the effective date, the lessee applies the five finance lease criteria to the modified lease: ownership transfer, a reasonably certain purchase option, a lease term for the major part of the **remaining** economic life (commonly 75% or more), present value of payments plus any lessee residual guarantee at least substantially all of fair value (commonly 90% or more), and an asset with no alternative use to the lessor. Because the remaining economic life and fair value are measured at the effective date, an extension can flip a lease from operating to finance even though nothing about the asset changed.

- **Operating to finance:** the remeasured ROU asset and liability continue, and subsequent expense changes to amortization plus interest.
- **Finance to operating:** the lessee derecognizes the finance lease presentation and applies the operating model to the remeasured amounts.
- **Presentation:** balances move between finance lease and operating lease line items.

#### Lessor Accounting for Modifications

**IFRS 16**

| Original lease | Modification | Accounting |
| --- | --- | --- |
| Finance | Meets the separate lease conditions | Separate lease. Original receivable unchanged (IFRS 16.79) |
| Finance | Not separate, and the lease would have been an **operating** lease had the modification been in effect at inception | New operating lease from the effective date. Underlying asset carried at the net investment immediately before the effective date (IFRS 16.80(a)) |
| Finance | Not separate, and would still have been a finance lease | Apply IFRS 9 to the modified lease (IFRS 16.80(b)). This covers modification gain or loss, or derecognition |
| Operating | Any modification | New lease from the effective date. Prepaid or accrued lease payments from the original lease are treated as part of the new lease's payments (IFRS 16.87) |

**ASC 842**

| Original lease | Modification | Accounting |
| --- | --- | --- |
| Any | Separate contract test met | Separate contract |
| Operating | Not separate, remains operating | New lease from the effective date. Prepaid or accrued rent carried into the new lease's payments |
| Operating | Not separate, now sales-type or direct financing | New lease at the effective date. The lessor derecognizes accrued or deferred rent and the underlying asset and recognizes the net investment. Selling profit or loss is recognized for a sales-type lease and deferred for a direct financing lease |
| Sales-type or direct financing | Not separate, now operating | New operating lease. Underlying asset recognized at the carrying amount of the net investment immediately before the effective date |
| Sales-type or direct financing | Not separate, remains sales-type or direct financing | Net investment remeasured for the modified terms [Inference: the discount rate and adjustment mechanics should be confirmed against ASC 842-10-25 and 842-30 for the facts at hand] |

The lessor reassesses classification at the effective date using the modified terms, the fair value of the asset at that date, and its remaining economic life.

#### Rent Concessions

- **Contractual versus negotiated.** A concession already provided for in the contract (for example, a clause waiving rent on specified events) is applied under the original terms and is not a modification. A concession negotiated afterward is a modification unless a relief applies.
- **Forgiveness and deferral.** Forgiveness of future rent changes consideration. A deferral changes the timing of payments, which also changes the present value. Both are generally modifications.
- **Historical relief.** IFRS 16 (as amended in 2020 and extended in 2021) allowed lessees to elect not to assess whether COVID-19-related rent concessions reducing payments due on or before 30 June 2022 were modifications. FASB staff guidance allowed a similar election to treat such concessions as though the rights existed in the original contract. These reliefs applied to a defined period and do not extend to current concessions.

---

### Worked Examples: Modifications

#### Example A: Separate Lease versus Remeasurement

**Example**

A lessee has a lease with 3 remaining annual payments of $100,000 in arrears, measured at an original rate of 5.00% (liability $272,325). The lessor and lessee agree to add 2,000 square feet of other space for the remaining 3 years. Comparable space prices at $24,000 per year. The IBR at the effective date is 6.00%. The annuity factor for 3 years at 6% is 2.673012.

- **Case 1:** the added space is priced at $24,000 per year (the standalone price). It is a separate lease.
- **Case 2:** the added space is priced at $18,000 per year (75% of the standalone price), with no circumstance that justifies the discount. The increase is not commensurate, so it is not a separate lease.

Case 1 new lease: $24{,}000 \times 2.673012 \approx 64{,}152$.

Case 2 combined payments: $(100{,}000 + 18{,}000) \times 2.673012 \approx 315{,}415$.

**Output**

| Item | Case 1: separate lease | Case 2: not separate |
| --- | --- | --- |
| Original lease liability | $272,325, unchanged at 5% | Remeasured inside the combined liability at 6% ($267,301 for the original payments) |
| Added space liability | $64,152 at 6% | $48,114 at 6% |
| Total liability after modification | $336,477 | $315,415 |
| Change recorded in the modification entry | +$64,152 | +$43,090 |

```text
Case 1:
  Dr ROU asset - new lease          64,152
      Cr Lease liability - new lease          64,152

Case 2:
  Dr ROU asset                      43,090
      Cr Lease liability                      43,090
```

**Conclusion**

Pricing the added space just below or above its standalone price moves the lease between two measurement models and changes total recognized liabilities by about $21,000. The standalone price evidence supports the classification of the modification.

#### Example B: Extension with Reduced Rent, and ASC 842 Reclassification

**Example**

A lessee has equipment on a 5-year lease with annual payments of $100,000 in arrears at an original rate of 5.00%. The initial liability and ROU asset are $432,948, and the ROU asset is depreciated straight-line. The equipment has an 8-year economic life at commencement.

At the end of year 2, the parties agree to extend the lease by 2 years and reduce rent to $90,000 per year for the 5 remaining years. The IBR at the effective date is 6.00%. The equipment's fair value is $450,000, and its remaining economic life is 6 years.

Balances before the modification:

- Liability: $272,325
- ROU asset, IFRS 16 or an ASC 842 finance lease: $432{,}948 - 2 \times 86{,}590 \approx 259{,}769$
- ROU asset, ASC 842 operating lease: $272,325 (level payments and no other adjustments make the ROU asset equal the liability)

Remeasured liability:

$$LL_{\text{new}} = 90{,}000 \times \frac{1-(1.06)^{-5}}{0.06} \approx 379{,}113$$

The increase is $379{,}113 - 272{,}325 = 106{,}788$. The extension adds no new asset, so it is not a separate lease.

ASC 842 classification reassessment: the remaining term of 5 years is $5/6 = 83.3\%$ of the remaining economic life, so the "major part of the remaining economic life" criterion is met (using the 75% reference point). The present value ratio is $379{,}113 / 450{,}000 = 84.3\%$, below the 90% reference point, so the term criterion decides the outcome. The original operating lease becomes a **finance lease**.

**Output** (liability schedule, identical under all treatments)

| Year | Opening liability | Interest at 6% | Payment | Closing liability |
| --- | --- | --- | --- | --- |
| 3 | $379,113 | $22,747 | $90,000 | $311,860 |
| 4 | $311,860 | $18,712 | $90,000 | $240,572 |
| 5 | $240,572 | $14,434 | $90,000 | $165,006 |
| 6 | $165,006 | $9,900 | $90,000 | $84,906 |
| 7 | $84,906 | $5,094 | $90,000 | $0 |

**Output** (expense profile, years 3 to 7)

| Year | IFRS 16 (ROU $366,557, depreciation $73,311) | ASC 842, reclassified to finance (ROU $379,113, amortization $75,823) | ASC 842, if classification had stayed operating (hypothetical) |
| --- | --- | --- | --- |
| 3 | $96,058 | $98,570 | $90,000 |
| 4 | $92,023 | $94,535 | $90,000 |
| 5 | $87,745 | $90,257 | $90,000 |
| 6 | $83,211 | $85,723 | $90,000 |
| 7 | $78,407 | $80,915 | $90,000 |
| Total | $437,444 | $450,000 | $450,000 |

The IFRS 16 ROU asset after adjustment is $259{,}769 + 106{,}788 = 366{,}557$, which is lower than the liability because depreciation during years 1 and 2 exceeded the principal repaid. The operating column applies only if the facts differ, for example an asset with a long remaining economic life such as a building.

```text
IFRS 16 and ASC 842 (any classification), effective date:
  Dr ROU asset                      106,788
      Cr Lease liability                     106,788

ASC 842 reclassification from operating to finance (presentation only):
  Dr ROU asset - finance            379,113
      Cr ROU asset - operating               379,113
  Dr Lease liability - operating    379,113
      Cr Lease liability - finance           379,113
```

**Conclusion**

The same modification produces different expense patterns across frameworks. An extension that lengthens the term relative to the remaining economic life can move an ASC 842 lease to finance classification, front-loading expense and moving cost below EBITDA.

#### Example C: Partial Termination

**Example**

A lessee has 3 remaining annual payments of $100,000 on a lease with a liability of $272,325 (5% original rate) and an ROU asset of $240,000. The parties agree to reduce the leased space by 40%, and the rent on the remaining 60% is re-priced to $65,000 per year for the 3 remaining years. The revised IBR is 6.00%.

Step 1 (partial termination of 40%):

- Liability reduction: $0.40 \times 272{,}325 = 108{,}930$
- ROU reduction: $0.40 \times 240{,}000 = 96{,}000$
- Gain: $108{,}930 - 96{,}000 = 12{,}930$

Step 2 (remeasure the remaining 60% at 6%):

- Remaining liability after step 1: $272{,}325 - 108{,}930 = 163{,}395$
- Remeasured liability: $65{,}000 \times 2.673012 \approx 173{,}746$
- Adjustment to liability and ROU asset: $173{,}746 - 163{,}395 = 10{,}351$

**Output**

| Step | Lease liability | ROU asset | Profit or loss |
| --- | --- | --- | --- |
| Before modification | $272,325 | $240,000 |  |
| Partial termination (40%) | ($108,930) | ($96,000) | Gain $12,930 |
| After step 1 | $163,395 | $144,000 |  |
| Remeasurement at 6% | +$10,351 | +$10,351 |  |
| After modification | $173,746 | $154,351 |  |

```text
Partial termination:
  Dr Lease liability                108,930
      Cr ROU asset                            96,000
      Cr Gain on lease modification           12,930

Remeasurement of remaining lease:
  Dr ROU asset                       10,351
      Cr Lease liability                      10,351
```

Under ASC 842 the same mechanics apply, and the lessee also reassesses classification for the remaining lease.

#### Example D: Lessor Finance Lease Modified into an Operating Lease

**Example**

A lessor holds a finance lease (IFRS 16) or direct financing lease (ASC 842) with a net investment of $300,000 immediately before the effective date, made up of a receivable of $270,000 and an unguaranteed residual of $30,000. The parties agree a modification that is not a separate lease. Had the revised terms (a longer term and lower payments) been in effect at inception, the lease would have been classified as an operating lease. The modified lease runs 4 years at $80,000 per year. The asset has 6 years of remaining useful life and an estimated salvage value of $60,000.

```text
Effective date:
  Dr Underlying asset               300,000
      Cr Net investment in the lease          300,000
```

**Output**

| Item | Amount |
| --- | --- |
| Carrying amount of the underlying asset (equals the net investment) | $300,000 |
| Annual depreciation: $(300{,}000 - 60{,}000)/6$ | $40,000 |
| Annual straight-line lease income | $80,000 |
| Annual net contribution | $40,000 |

**Conclusion**

No gain or loss arises at the modification date. The income pattern changes from interest on a declining net investment to straight-line rental income less depreciation.

---

### Part 2: Sale and Leaseback Transactions

#### Mechanics

In a sale and leaseback, an entity (the **seller-lessee**) transfers an asset to another entity (the **buyer-lessor**) and leases all or part of it back. The assessment has three steps:

1. **Is it a sale?** Control must transfer under IFRS 15 or ASC 606. ASC 842 adds specific rules for repurchase options and leaseback classification.
2. **Are terms at market?** The sale price is compared with fair value, and the rents with market rents. Differences are adjusted as prepaid rent or additional financing.
3. **Measure and recognize.** A qualifying sale produces a gain or loss and a leaseback. A failed sale produces a financing.

```mermaid
flowchart TD
    A["Asset transferred to buyer-lessor and leased back"] --> B{"Control transferred under IFRS 15 or ASC 606, including repurchase right analysis?"}
    B -- No --> X["FAILED SALE: seller-lessee keeps the asset and records a financial liability. Buyer-lessor records a financial asset"]
    B -- Yes --> C{"ASC 842 only: leaseback is a finance lease for the seller-lessee or a sales-type lease for the buyer-lessor?"}
    C -- Yes --> X
    C -- "No, or IFRS 16" --> D["SALE: compare price with fair value and rents with market rents"]
    D --> E["Adjust off-market terms: below-market is prepaid rent, above-market is additional financing"]
    E --> F{"Which framework?"}
    F -- "IFRS 16" --> G["Recognize only the gain or loss relating to rights transferred. ROU asset is the proportion of prior carrying amount retained"]
    F -- "ASC 842" --> H["Recognize the full gain or loss. ROU asset equals lease liability adjusted for prepaid rent"]
```

#### Step 1: Is the Transfer a Sale?

| Consideration | IFRS 16 (with IFRS 15) | ASC 842 (with ASC 606) |
| --- | --- | --- |
| Basic test | The seller-lessee applies IFRS 15 requirements for when a performance obligation is satisfied (IFRS 16.99) | The seller-lessee and buyer-lessor apply ASC 606 requirements for when a performance obligation is satisfied (ASC 842-40-25-1) |
| Leaseback classification | A leaseback that resembles a finance lease does not by itself preclude a sale. The assessment is by control transfer | A transfer is **not** a sale if the leaseback is a finance lease for the seller-lessee or a sales-type lease for the buyer-lessor (ASC 842-40-25-2) |
| Seller-lessee repurchase option | A right to repurchase generally means the buyer-lessor does not obtain control, and the transaction is accounted for as a financing in a sale and leaseback (IFRS 15 repurchase agreement guidance, B64 to B76) | Precludes sale unless the exercise price is the fair value at exercise **and** substantially the same alternative assets are readily available in the marketplace (ASC 842-40-25-3) |
| Buyer-lessor put option | Can indicate that control has not transferred when the buyer has a significant economic incentive to exercise (repurchase agreement guidance) | Same principle under ASC 606 repurchase agreement guidance |
| Seller-lessee guarantees of buyer returns, or side arrangements | Evaluate whether control or risks and rewards effectively remain with the seller | Same, with ASC 606 control indicators |

The leaseback does not itself indicate that control has been retained. The analysis looks at whether the buyer-lessor can direct the use of the asset and obtain substantially all of its remaining benefits, and whether the seller-lessee's continuing right of use is simply a lease.

#### Step 2: Off-Market Terms

If the fair value of the consideration differs from the fair value of the asset, or the rents are not at market rates, the transaction is adjusted (IFRS 16.101 to 102; ASC 842-40-30-1):

- **Below-market terms** (price below fair value or rents below market) are accounted for as a **prepayment of lease payments**.
- **Above-market terms** (price above fair value or rents above market) are accounted for as **additional financing** provided by the buyer-lessor to the seller-lessee.

The adjustment is measured on the more readily determinable of: (a) the difference between the fair value of the asset and the sale price, or (b) the difference between the present value of the contractual payments and the present value of market-rate payments.

#### Step 3a: Seller-Lessee Accounting When the Transfer Is a Sale

**IFRS 16.100.** The seller-lessee measures the ROU asset at the proportion of the previous carrying amount of the asset that relates to the right of use it retains. It recognizes only the amount of any gain or loss that relates to the rights transferred to the buyer-lessor. With $CA$ the carrying amount, $FV$ the fair value, and $PV_{LP}$ the present value of the (market-rate) leaseback payments:

$$ROU_{\text{retained}} = CA \times \frac{PV_{LP}}{FV}$$



$$\text{Gain recognized} = (FV - CA) \times \frac{FV - PV_{LP}}{FV}$$

The part of the gain that relates to the retained right is not recognized. It remains embedded in the lower ROU asset and is released through lower depreciation over the lease term.

**ASC 842-40-30.** The seller-lessee derecognizes the asset and recognizes the **full gain or loss** at the transaction date, after adjusting the price to fair value for off-market terms. It recognizes a lease liability and an ROU asset under normal lessee accounting, with the ROU asset adjusted for any prepaid rent.

**Subsequent measurement.**

- IFRS 16: the ROU asset is depreciated and the liability accreted. A 2022 amendment (*Lease Liability in a Sale and Leaseback*, effective for annual periods beginning on or after 1 January 2024) requires that "lease payments" or "revised lease payments" be determined so that the seller-lessee recognizes no gain or loss relating to the right of use it retains. The amendment does not prevent recognition of a gain or loss on partial or full termination. It does not prescribe a specific method for variable payments that do not depend on an index or rate, so entities develop an accounting policy [Inference: practice continues to evolve, so confirm against the current standard text].
- ASC 842: the leaseback follows lessee accounting. An operating leaseback produces a single straight-line cost. A finance leaseback is by definition a failed sale.

#### Step 3b: Buyer-Lessor Accounting

- **Sale:** the buyer-lessor accounts for the purchase under the applicable standard (for example IAS 16, IAS 40, or ASC 360, or business combination guidance if a business is acquired) and then applies lessor accounting to the leaseback. Off-market adjustments are reflected in the cost of the asset or the lease payments.
- **Failed sale:** the buyer-lessor does not recognize the asset. It recognizes a **financial asset** (a receivable) equal to the transfer proceeds under IFRS 9 or ASC 310 and ASC 326 (credit losses).

#### Failed Sale (Financing) Accounting

If the transfer is not a sale (IFRS 16.103; ASC 842-40-25-5):

- The seller-lessee continues to recognize the asset and keeps depreciating it, and recognizes a **financial liability** equal to the proceeds.
- Payments to the buyer-lessor are allocated between interest and principal on that liability.
- Under ASC 842-40-30-6, the seller-lessee adjusts the effective interest rate so that the liability does not increase over the term (negative amortization). It also constrains the rate so that the seller-lessee does not recognize a built-in loss on the transaction [Inference: confirm the exact built-in loss wording against ASC 842-40-30-6].
- At the end of the leaseback, the asset and any remaining liability are derecognized, with any difference in profit or loss.

#### Presentation and Cash Flows

- A sale produces an investing cash inflow for the proceeds. A failed sale produces a **financing** inflow.
- IFRS 16.53(i) requires disclosure of gains or losses arising from sale and leaseback transactions. ASC 842 requires disclosure of sale and leaseback gains and losses and related terms (ASC 842-20-50 and 842-40-50).
- Lessee disclosures cover the nature of the transaction, the significant judgments in concluding sale versus financing, and the main terms.

---

### Worked Examples: Sale and Leaseback

#### Example E: Same Facts, Different Gain (IFRS 16 versus ASC 842)

**Example**

A seller-lessee sells a building with a carrying amount of $600,000 for $1,000,000, which equals its fair value. The building has a 40-year remaining economic life. It leases back the building for 10 years at $100,000 per year in arrears, which is the market rent. The rate is 6.00%. There is no purchase option or ownership transfer. Control transfers under IFRS 15 or ASC 606.

- $PV_{LP} = 100{,}000 \times 7.360087 \approx 736{,}009$, which is 73.6% of fair value.
- Under ASC 842, the term is 25% of economic life and the present value ratio is below 90%, so the leaseback is an **operating lease** and the transfer qualifies as a sale.
- Total gain: $1{,}000{,}000 - 600{,}000 = 400{,}000$

**IFRS 16:**

- ROU asset: $600{,}000 \times 736{,}009 / 1{,}000{,}000 \approx 441{,}605$
- Gain relating to rights transferred: $400{,}000 \times (1{,}000{,}000 - 736{,}009)/1{,}000{,}000 \approx 105{,}596$
- Gain relating to the retained right (not recognized): $294,404

```text
IFRS 16, transaction date:
  Dr Cash                          1,000,000
  Dr ROU asset                       441,605
      Cr Building (carrying amount)             600,000
      Cr Lease liability                        736,009
      Cr Gain on sale and leaseback             105,596

ASC 842, transaction date (operating leaseback):
  Dr Cash                          1,000,000
  Dr ROU asset                       736,009
      Cr Building (carrying amount)             600,000
      Cr Lease liability                        736,009
      Cr Gain on sale and leaseback             400,000
```

**Output**

| Item | IFRS 16 | ASC 842 (operating leaseback) |
| --- | --- | --- |
| Gain recognized at transfer | $105,596 | $400,000 |
| ROU asset at commencement | $441,605 | $736,009 |
| Lease liability at commencement | $736,009 | $736,009 |
| Year 1 lease expense in profit or loss | $88,322 (interest $44,161, depreciation $44,161) | $100,000 (single straight-line cost) |
| Total expense over 10 years | $705,596 | $1,000,000 |
| Total expense net of gain | $600,000 | $600,000 |

Year 1 depreciation is $44,160.50 before rounding. Over the lease term both frameworks produce the same total net effect of $600,000 (cash rents of $1,000,000 less a gain of $400,000). IFRS 16 defers $294,404 of the gain into lower depreciation, while ASC 842 recognizes it at the transaction date.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 380" width="680" height="380" role="img" aria-label="Seller-lessee gain at transfer, IFRS 16 versus ASC 842 (svg_diagram)">
<title>Seller-Lessee Gain at Transfer: IFRS 16 vs ASC 842 (svg_diagram)</title>
<text x="340" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Seller-Lessee Gain at Transfer: IFRS 16 vs ASC 842 (svg_diagram)</text>
<text x="22" y="160" font-size="12" fill="currentColor" transform="rotate(-90 22 160)" text-anchor="middle">Gain (USD thousands)</text>
<line x1="90" y1="270" x2="620" y2="270" stroke="currentColor" stroke-opacity="0.5" />
<line x1="90" y1="215" x2="620" y2="215" stroke="currentColor" stroke-opacity="0.15" />
<line x1="90" y1="160" x2="620" y2="160" stroke="currentColor" stroke-opacity="0.15" />
<line x1="90" y1="105" x2="620" y2="105" stroke="currentColor" stroke-opacity="0.15" />
<line x1="90" y1="50" x2="620" y2="50" stroke="currentColor" stroke-opacity="0.15" />
<line x1="90" y1="50" x2="90" y2="270" stroke="currentColor" stroke-opacity="0.5" />
<text x="82" y="274" font-size="12" text-anchor="end" fill="currentColor">0</text>
<text x="82" y="219" font-size="12" text-anchor="end" fill="currentColor">100</text>
<text x="82" y="164" font-size="12" text-anchor="end" fill="currentColor">200</text>
<text x="82" y="109" font-size="12" text-anchor="end" fill="currentColor">300</text>
<text x="82" y="54" font-size="12" text-anchor="end" fill="currentColor">400</text>
<rect x="170" y="211.9" width="120" height="58.1" fill="#2b7bb9" />
<rect x="170" y="50" width="120" height="161.9" fill="#d9534f" fill-opacity="0.45" stroke="#d9534f" stroke-dasharray="5 3" />
<rect x="390" y="50" width="120" height="220" fill="#2b7bb9" />
<text x="230" y="245" font-size="12" text-anchor="middle" fill="#ffffff">105.6</text>
<text x="230" y="125" font-size="12" text-anchor="middle" fill="currentColor">294.4 not recognized</text>
<text x="230" y="141" font-size="11" text-anchor="middle" fill="currentColor">(lower ROU asset)</text>
<text x="450" y="165" font-size="12" text-anchor="middle" fill="#ffffff">400.0</text>
<text x="230" y="292" font-size="12" text-anchor="middle" fill="currentColor">IFRS 16</text>
<text x="450" y="292" font-size="12" text-anchor="middle" fill="currentColor">ASC 842</text>
<rect x="120" y="318" width="14" height="14" fill="#2b7bb9" />
<text x="141" y="330" font-size="12" fill="currentColor">Recognized at transfer</text>
<rect x="340" y="318" width="14" height="14" fill="#d9534f" fill-opacity="0.45" stroke="#d9534f" stroke-dasharray="3 2" />
<text x="361" y="330" font-size="12" fill="currentColor">Not recognized: reflected in lower ROU asset</text>
<text x="340" y="362" font-size="11" text-anchor="middle" fill="currentColor">Carrying amount 600, fair value and price 1,000, PV of market rent 736. Bars start at zero.</text>
</svg>

**Conclusion**

The framework changes the profit recognized on day one by $294,404 for identical economics. Identifying which framework applies, and whether a leaseback is operating, determines whether the gain falls in the transaction period or over the lease term.

#### Example F: Off-Market Terms (Above-Market Price)

**Example**

Using the facts of Example E (carrying amount $600,000, fair value $1,000,000, market rent $100,000 per year for 10 years at 6%), the buyer-lessor pays a price of $1,147,201 and the seller-lessee pays rent of $120,000 per year. The premium over fair value is recovered through the above-market rent.

- Price premium: $1{,}147{,}201 - 1{,}000{,}000 = 147{,}201$
- PV of contractual payments: $120{,}000 \times 7.360087 \approx 883{,}210$
- PV of market payments: $736,009
- Difference in PV: $883{,}210 - 736{,}009 = 147{,}201$, which equals the price premium, so both measures agree.

The $147,201 is **additional financing** from the buyer-lessor. The $20,000 annual excess rent repays that financing.

```text
IFRS 16 (ROU = 600,000 x 736,009 / 1,000,000 = 441,605; gain = 400,000 x 26.4% = 105,596):
  Dr Cash                          1,147,201
  Dr ROU asset                       441,605
      Cr Building (carrying amount)             600,000
      Cr Lease liability                        736,009
      Cr Financial liability (additional financing) 147,201
      Cr Gain on sale and leaseback             105,596

ASC 842 (operating leaseback, full gain on the fair-value-adjusted price):
  Dr Cash                          1,147,201
  Dr ROU asset                       736,009
      Cr Building (carrying amount)             600,000
      Cr Lease liability                        736,009
      Cr Financial liability (additional financing) 147,201
      Cr Gain on sale and leaseback             400,000
```

**Output**

| Item | IFRS 16 | ASC 842 |
| --- | --- | --- |
| Sale price recognized as sale consideration | $1,000,000 (fair value) | $1,000,000 (fair value) |
| Additional financing (financial liability) | $147,201 | $147,201 |
| Gain recognized | $105,596 | $400,000 |
| Gain if the premium were left in the price | $252,797 (IFRS 16 formula applied to the $1,147,201 price, an overstatement) | $547,201 (an overstatement) |

Ignoring the off-market adjustment would overstate the gain by $147,201, because the premium is financing the seller-lessee must repay through the above-market rent.

#### Example G: Failed Sale from a Repurchase Option

**Example**

A seller-lessee transfers the building from Example E to a buyer-lessor for $1,000,000 and leases it back for 10 years at $50,000 per year. The seller-lessee holds an option to repurchase the building at the end of year 10 for a fixed price of $1,000,000. The exercise price is not the fair value at exercise, so under ASC 842 the sale is precluded (under IFRS 15, the call option means control has not transferred). The transaction is a financing.

```text
Transaction date (seller-lessee):
  Dr Cash                          1,000,000
      Cr Financial liability                  1,000,000
  (Building stays on the balance sheet at 600,000 and continues to be depreciated.)

Each year:
  Dr Interest expense               50,000
      Cr Cash                                  50,000
  (Interest is capped at the payment so the liability does not grow.)
```

At a stated market rate of 6%, year 1 interest would be $60,000, which exceeds the $50,000 payment, so the liability would increase (negative amortization). Under ASC 842-40-30-6 the effective rate is adjusted to no more than 5%, at which interest equals the payment and the liability stays at $1,000,000 until the repurchase price is paid.

The buyer-lessor does not recognize the building. It records a receivable of $1,000,000 and interest income.

**Conclusion**

A single repurchase right turns a $400,000 gain transaction into a financing with no gain and a $1,000,000 liability. Disclosure and enforceability of repurchase rights, including those in side letters, is a primary forensic focus.

#### Fair Value Sensitivity of the Sale Conclusion (ASC 842)

The classification test, and therefore the sale conclusion, depends on the appraised fair value. The leaseback is assumed to be 10 years at $100,000 per year (present value $736,009 at 6%) on a building with a long remaining economic life. The rent is assumed to be market rent in every row, which is itself a judgment. The price equals the appraised fair value, and the carrying amount is $600,000.

| Appraised fair value | PV of rent ÷ fair value | Leaseback classification | Outcome | Gain at transfer |
| --- | --- | --- | --- | --- |
| $780,000 | 94.4% | Finance | Failed sale (financing) | None |
| $817,000 | 90.1% | Finance | Failed sale (financing) | None |
| $820,000 | 89.8% | Operating | Sale | $220,000 |
| $1,000,000 | 73.6% | Operating | Sale | $400,000 |

The break-even fair value is $736{,}009 / 0.90 \approx 817{,}788$. A 0.4% increase in appraised value (from $817,000 to $820,000) moves the transaction from a financing to a sale with a $220,000 gain.

---

### Disclosure Summary

| Area | IFRS 16 | ASC 842 |
| --- | --- | --- |
| Lessee modifications | Effects within lease liability movements, ROU asset movements, and depreciation and interest disclosures. Gains or losses on partial or full termination in profit or loss | Lessee lease cost components, weighted-average discount rate, remeasurement impacts in qualitative and quantitative notes |
| Sale and leaseback | Gains or losses arising from sale and leaseback transactions (IFRS 16.53(i)). Additional information on main terms (IFRS 16.59) | Gains or losses and key terms of sale and leaseback transactions. Significant judgments on sale versus financing |
| Lessor | Lease income by lease type, net investment movements, maturity analyses | Lease income by lease type, net investment movements, maturity analyses, credit-quality disclosures |

---

### Comparison: IFRS 16 versus ASC 842

| Area | IFRS 16 | ASC 842 |
| --- | --- | --- |
| Separate lease test | Adds right to use one or more underlying assets, and price rises commensurately | Additional right of use, and price rises commensurately with standalone price |
| Discount rate on modification | Revised at the effective date | Revised at the effective date (risk-free rate for eligible elections) |
| Lessee classification on modification | Not applicable (single model) | Reassessed at the effective date |
| Partial termination | Decrease ROU asset to reflect termination. Gain or loss in profit or loss | ROU asset reduced proportionately. Difference from the liability reduction is a gain or loss |
| Lessor finance lease modification | Separate lease, new operating lease, or IFRS 9 | Separate contract, new operating lease, or remeasured net investment |
| Lessor operating lease modification | New lease from the effective date | New lease from the effective date (or sales-type or direct financing if reclassified) |
| Sale determination | IFRS 15 control transfer. A leaseback resembling a finance lease does not by itself preclude sale | ASC 606 control transfer. Finance lease leaseback (or sales-type from the buyer's view) precludes sale |
| Repurchase option | Seller-lessee right generally precludes sale | Precluded unless fair value exercise price and readily available substitute assets |
| Gain on sale | Limited to rights transferred | Full gain or loss, adjusted for off-market terms |
| ROU asset after sale | Proportion of previous carrying amount retained | Equal to lease liability adjusted for prepaid rent |
| Off-market adjustments | Prepayment or additional financing | Prepayment or additional financing |
| Failed sale | Financial liability and financial asset (IFRS 9) | Financial liability and financial asset, with interest rate constraints |
| Subsequent measurement of leaseback liability | 2022 amendment: no gain or loss recognized on the retained right through remeasurement | Standard lessee accounting |

---

### Transition (Summary)

- **IFRS 16:** sale and leaseback transactions entered into before the date of initial application were not reassessed. Seller-lessees did not restate the gain or loss on those transactions. The 2022 amendment applies retrospectively to sale and leaseback transactions entered into after the date of initial application of IFRS 16.
- **ASC 842:** an entity was not required to reassess whether transfers in earlier sale and leaseback transactions qualified as sales. Previously deferred gains or losses were adjusted through opening retained earnings in the adoption period.
- **Modifications:** both frameworks apply the new modification guidance to modifications effective after adoption. Contracts modified before adoption were accounted for under the transition approach selected.

---

### Forensic Accounting Perspective

Modifications and sale and leaseback transactions are exposed to manipulation because they involve subjective inputs (fair value, market rent, standalone price, effective date) combined with thresholds that change the accounting model or recognize a large gain at a point in time.

**Effects to understand before testing**

- A sale conclusion converts a financing into a gain. Under ASC 842 the full gain is recognized immediately. Under IFRS 16, part of the gain is deferred.
- Inflated fair values increase the gain and lower the present value ratio used in the ASC 842 leaseback classification, which pushes toward sale accounting.
- Off-market terms can hide financing as a gain. An above-market price recovered through above-market rent is a loan.
- Gains from sale and leasebacks do not produce operating cash flow. Proceeds are investing inflows (sale) or financing inflows (failed sale).

| Area | Possible manipulation | Indicator | Procedure |
| --- | --- | --- | --- |
| **Sale versus financing structuring** | Structuring the leaseback so that the present value ratio stays just under 90%, or omitting terms that would indicate a repurchase right | Present value ratios clustered just below thresholds [Inference: a heuristic, not proof], late amendments before closing | Recompute classification, inspect side letters and all agreements between the parties |
| **Hidden repurchase or put rights** | Undocumented call or put options, guarantees of the buyer's return | Verbal assurances, buyer-lessor financed by seller, unusual indemnities | Obtain confirmations from the buyer-lessor, review all related agreements and correspondence |
| **Fair value appraisals** | Inflating fair value to raise the gain or to avoid finance classification | Appraisals from related or compensated valuers, values near break-even $PV/0.9$ | Obtain independent valuations, compare to comparable transactions, compute the break-even fair value |
| **Off-market terms** | Offsetting an inflated price with above-market rent so the premium appears as gain | Rents above market comparables, price above appraised value | Benchmark rent and price, recompute the additional financing, confirm it is recognized as a liability |
| **Related-party or controlled buyers** | Selling to a special-purpose entity or affiliate the seller effectively controls, recognizing a gain that would be eliminated on consolidation | Buyer financed or guaranteed by the seller, common directors or owners | Evaluate consolidation, related-party disclosures, and funding sources of the buyer |
| **Cutoff and timing** | Closing transactions near period-end to meet targets, backdating the effective date | Gains clustered in the last weeks of a period, dates of agreement after period-end | Test the date control transferred, cash receipt date, and legal title transfer |
| **Cash flow classification** | Presenting failed-sale proceeds as investing inflows | Large investing inflows with no derecognition of the asset | Trace proceeds to the accounting conclusion and cash flow statement |
| **Modification effective date and completeness** | Backdating or omitting informal rent changes, treating modifications as nonevents | Rent payments that differ from the lease register, concessions without documentation | Compare payments to contracts, search for amendments and side letters |
| **Modification discount rate** | Using stale rates at remeasurement | Rate at the effective date unchanged from commencement despite market moves | Recompute the IBR at each effective date using term-matched curves |
| **Separate-lease test** | Pricing added space just below or above standalone to select the measurement model | Prices clustered near standalone thresholds, no support for discounts | Obtain market evidence for standalone price and test the adjustment for circumstances |
| **Serial modifications** | Repeated short extensions to avoid reclassification or reassessment | A pattern of consecutive amendments on one lease | Aggregate amendments over time and re-test classification on the cumulative terms |
| **Partial termination gains** | Overstating gains through an inflated liability or understated ROU asset | Gains on modification with no documented reduction in space or term | Recompute the proportion and the ROU asset carrying amount, and check for prior impairment |
| **Lessor reclassification** | Not reassessing classification or net investment on modification | Interest income continuing on stale schedules after amendments | Re-perform classification and net investment on modified terms |

**Threshold fair value test.** For each sale and leaseback, compute the break-even fair value $FV^{*} = PV_{LP} / 0.90$ and compare the appraised fair value to it. Appraisals that land just above $FV^{*}$ in an unusual share of transactions warrant lease-level review. In Example E, $FV^{*} = \$817{,}788$.

**Gain screening test.** Compare the gain as a share of proceeds to gains on comparable cash sales of similar assets. A high ratio can indicate an inflated price or off-market terms.

**Modification rate test.** Compare the rate used at each modification to the IBR at the effective date. A rate equal to the commencement rate across periods of material market change indicates a stale rate [Inference: a screening heuristic that requires lease-level confirmation].

**Substantive procedures**

1. Obtain the population of sale and leaseback transactions and modifications for the period and reconcile it to board minutes, legal records, and the lease register.
2. Re-perform the sale versus financing conclusion with the full set of agreements, including options, guarantees, and side letters.
3. Recompute gains, ROU assets, and lease liabilities under the applicable framework.
4. Challenge fair value and market rent evidence with independent data.
5. Test the effective date, the revised discount rate, and the allocation of consideration for a sample of modifications.
6. Evaluate consolidation and related-party relationships with the buyer-lessor.
7. Test controls over lease administration systems and the approval of lease amendments. System behavior varies by vendor and configuration.

---

### Common Pitfalls

- Treating a term extension on the same asset as a separate lease.
- Failing to update the discount rate at the modification effective date.
- Not reassessing ASC 842 lessee classification after a modification.
- Recording a partial termination without the proportionate ROU reduction and the gain or loss.
- Treating an option exercise as a modification, or a modification as a mere reassessment.
- Ignoring informal or undocumented concessions.
- Applying lessor modification rules without checking whether the modified lease would have been operating at inception.
- Recognizing the full gain on a sale and leaseback under IFRS 16 instead of the gain for rights transferred.
- Ignoring a leaseback finance lease classification (ASC 842) or a repurchase right when concluding a sale.
- Skipping the off-market adjustment, or booking above-market price as gain.
- Presenting failed-sale proceeds as investing cash flows or failing to keep the asset on the balance sheet.
- Failing to consider consolidation of a buyer-lessor that the seller controls.

---

**Conclusion**

Modifications and sale and leasebacks both depend on identifying what changed and what truly transferred. A modification is a separate lease only when it adds an asset at about its standalone price. Otherwise the liability is remeasured at a revised rate, with proportionate reductions for terminated scope and, under ASC 842, a fresh classification test. A sale and leaseback is a sale only when control passes and, under ASC 842, the leaseback is not a finance lease. Off-market terms are adjusted as prepaid rent or financing, and a qualifying sale produces a limited gain under IFRS 16 and a full gain under ASC 842. Forensic review concentrates on effective dates, appraised values, repurchase rights, rate selection, and the thresholds that change the accounting model.

**Related Topics**

- Lessee Classification and Accounting under ASC 842
- Lessee Accounting under IFRS 16
- Lessor Accounting and Classification
- Discount Rates and Variable Lease Payments
- Lease Term Assessment and Reasonably Certain Options
- Repurchase Agreements and Control Transfer under IFRS 15 and ASC 606
- Impairment of ROU Assets and Long-Lived Assets
- Consolidation of Special-Purpose Entities and Variable Interest Entities
- Fair Value Measurement of Real Estate and Equipment
- Forensic Analytics for Lease Modifications and Sale and Leaseback Gains
- Lease Accounting Controls, ICFR, and Lease Administration Systems