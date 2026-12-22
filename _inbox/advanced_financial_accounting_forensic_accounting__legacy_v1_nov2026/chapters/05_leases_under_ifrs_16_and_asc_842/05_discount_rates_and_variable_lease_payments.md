## Discount Rates and Variable Lease Payments


### Scope and Purpose

IFRS 16 (*Leases*, IASB) and ASC 842 (*Leases*, FASB Accounting Standards Codification) both require a lessee to measure a **lease liability** at the present value of lease payments not yet paid. Two inputs drive that number: the **discount rate** and the **composition of lease payments**. Whether a payment is fixed, index-linked, or variable determines whether it is capitalized in the liability or expensed as incurred.

This item covers how each framework selects and updates the discount rate and how each treats variable lease payments. It focuses on the lessee. Lessor accounting is outside its scope.

For forensic accountants, both inputs are unobservable, management-controlled estimates. A lower or higher rate, or a payment relabeled as "variable," changes reported liabilities, leverage ratios, expense timing, and sometimes classification, while the cash flows stay the same.

**Key Points**

- The liability is measured as $LL = \sum_{t=1}^{n} \frac{LP_t}{(1+r)^t}$, so the rate $r$ and the set of included payments $LP_t$ jointly determine the result.
- The rate implicit in the lease is used if readily determinable. Lessees rarely can determine it, so the **incremental borrowing rate (IBR)** is the practical default.
- ASC 842 lets lessees that are not public business entities elect a **risk-free rate** by class of underlying asset. IFRS 16 has no equivalent election.
- Variable payments based on an **index or rate** are included in the liability using the index or rate at commencement (the "spot" approach). Forecasts are not used.
- Variable payments based on **usage, sales, or performance** are excluded from the liability and expensed when the triggering event occurs.
- Payments that are variable in form but unavoidable in substance (**in-substance fixed payments**) are treated as fixed and included in the liability.
- When index or rate changes take effect, IFRS 16 remeasures the liability. ASC 842 does not remeasure for index or rate changes alone and expenses the change as variable lease cost.
- Application is contract-specific, and behavior in lease administration software varies by vendor and configuration.

---

### Foundational Concepts (Refresher)

- **Lease liability:** the present value of unpaid lease payments, discounted at the lease's discount rate. It is accreted with interest and reduced by payments.
- **Right-of-use (ROU) asset:** the lessee's right to use the underlying asset, initially equal to the liability plus prepaid payments and initial direct costs, less incentives received.
- **Lease payments:** fixed payments (including in-substance fixed), index- or rate-based variable payments measured at the commencement index or rate, reasonably certain purchase option prices, termination penalties reflected in the lease term, and residual value guarantee amounts (probable of being owed under ASC 842, expected to be payable under IFRS 16), less incentives receivable.
- **Dual model (ASC 842):** a lease is either a finance lease (interest plus amortization, front-loaded) or an operating lease (single straight-line lease cost). **Single model (IFRS 16):** every lease is accounted for like a finance lease (interest plus depreciation).
- **Remeasurement:** a recalculation of the liability, with an offsetting adjustment to the ROU asset, triggered by specified events.

---

## Part 1: Discount Rates

### Role of the Discount Rate

The rate converts a stream of future payments into a balance sheet amount. For a given payment stream, a higher rate lowers the liability and ROU asset, and a lower rate raises them. The rate also feeds the ASC 842 finance-lease classification test (the present value of payments compared with the asset's fair value) and the interest and depreciation profile.

### Selection Hierarchy

```mermaid
flowchart TD
    A["Lease commencement or remeasurement date"] --> B{"Rate implicit in the lease readily determinable?"}
    B -- Yes --> C["Use rate implicit in the lease"]
    B -- No --> D{"ASC 842 only: lessee is not a public business entity and elected the risk-free rate for this asset class?"}
    D -- "Yes" --> E["Use risk-free rate for a term similar to the lease term"]
    D -- "No, or IFRS 16" --> F["Use incremental borrowing rate"]
    F --> G["Build-up: reference rate + credit spread + security adjustment + term, currency, and payment-profile adjustments"]
```

### Rate Implicit in the Lease

The implicit rate is the rate that equates the lessor's expected inflows with the lessor's investment.

**IFRS 16** (rate implicit in the lease): the rate at which the present value of lease payments plus the **unguaranteed residual value** equals the fair value of the underlying asset plus the lessor's initial direct costs.

$$\sum_{t=1}^{n}\frac{LP_t}{(1+i)^t} + \frac{URV}{(1+i)^n} = FV_{\text{asset}} + IDC_{\text{lessor}}$$

**ASC 842** (rate implicit in the lease): the rate at which the present value of lease payments plus the amount the lessor expects to derive from the underlying asset after the lease term equals the asset's fair value (less any investment tax credit retained by the lessor) plus the lessor's deferred initial direct costs.

$$\sum_{t=1}^{n}\frac{LP_t}{(1+i)^t} + \frac{RV_{\text{expected}}}{(1+i)^n} = FV_{\text{asset}} - ITC_{\text{retained}} + IDC_{\text{deferred, lessor}}$$

In practice, lessees seldom know the lessor's expected residual value, initial direct costs, or tax credit position. The implicit rate is therefore usually not "readily determinable," and the lessee falls back to the IBR. An exception is a lease where the lessor discloses its rate or the lease contains an explicit financing rate.

### Incremental Borrowing Rate

| Feature | IFRS 16 | ASC 842 |
| --- | --- | --- |
| Definition | Rate the lessee would pay to borrow, over a **similar term** and with **similar security**, the funds necessary to obtain an asset of **similar value to the ROU asset** in a similar economic environment | Rate the lessee would pay to borrow on a **collateralized basis** over a **similar term** an **amount equal to the lease payments** in a similar economic environment |
| Measurement anchor | Value of the ROU asset | Amount of the lease payments |
| Security | "Similar security" | Collateralized |
| Whose credit | Lessee's (entity-specific) | Lessee's (entity-specific) |

The two definitions are close in effect. The difference in anchor (asset value versus payment amount) matters most for leases with large nonlease components, prepayments, or heavily back-loaded payment profiles.

### Building the IBR

A common observable-input build-up is:

$$IBR = r_{\text{ref}} + s_{\text{credit}} + a_{\text{security}} + a_{\text{term}} + a_{\text{ccy}}$$

where $r_{\text{ref}}$ is a benchmark curve rate (government or swap curve) for the relevant term and currency, $s_{\text{credit}}$ is the lessee's credit spread, $a_{\text{security}}$ is the adjustment for collateral, $a_{\text{term}}$ is the adjustment for term and payment profile, and $a_{\text{ccy}}$ is the adjustment for currency or country.

**Example**

A lessee leases equipment for 7 years in USD. All inputs are hypothetical.

| Component | Basis | Rate |
| --- | --- | --- |
| Benchmark rate, 7-year, USD | Government or swap curve at commencement | 4.00% |
| Credit spread | Lessee's credit standing (e.g., a BBB-equivalent synthetic rating), 7-year | +1.85% |
| Unsecured borrowing rate | Subtotal | 5.85% |
| Security adjustment | Collateral is the asset itself, which lowers lender risk | −0.45% |
| Term and payment-profile adjustment | Amortizing payments have shorter duration than a 7-year bullet | −0.10% |
| Currency or country adjustment | USD lease, no adjustment | 0.00% |
| **IBR** |  | **5.30%** |

**Practical considerations**

- **Term match:** the rate should reflect the lease term, not the maturity of the lessee's actual debt. Interpolate between curve tenors where needed.
- **Payment profile:** level, back-loaded, or balloon payment structures change effective duration, so a single bullet-tenor rate can misstate the appropriate rate.
- **Collateral:** the rate reflects borrowing secured by an asset similar to the underlying asset (real estate is mortgage-like, equipment is asset-backed). A rate based on unsecured corporate debt overstates the IBR where collateral would reduce lender risk.
- **Currency:** use the rate for the currency in which lease payments are denominated.
- **Entities without rated debt:** spreads are often derived from synthetic ratings, comparable-issuer matrix pricing, or regression on financial metrics. These are estimates and the method should be documented.
- **Subsidiaries:** the IBR reflects the lessee entity's own credit standing. Whether a parent guarantee or other credit support may be reflected is a judgment based on contract facts and the substance of the arrangement.
- **Frequency and banding:** entities typically refresh curves monthly or quarterly and apply rate bands by term, currency, and asset class.
- **Governance:** a written IBR policy, approval of inputs, retained evidence of market data, and periodic independent review reduce estimation risk.

### Portfolio Approach

IFRS 16 allows a portfolio approach (IFRS 16.B1) for leases with similar characteristics when the effect is not expected to differ materially from lease-by-lease application. ASC 842 contains an equivalent portfolio expedient. At IFRS 16 transition, a single discount rate may be applied to a portfolio of leases with reasonably similar characteristics, such as remaining term, class of asset, and economic environment (IFRS 16.C10(a)). In ongoing practice, entities commonly apply rate bands by term, currency, and asset class.

### ASC 842 Risk-Free Rate Election

A lessee that is **not a public business entity** may elect, by class of underlying asset, to use a risk-free rate for a term comparable to the lease term. ASU 2016-02 originally allowed this for private companies. ASU 2021-09 (*Discount Rate for Lessees That Are Not Public Business Entities*) extended the election to all lessees that are not public business entities, effective for fiscal years beginning after December 15, 2021.

- The election is made by asset class and applies to all leases in the class.
- Risk-free rates are lower than IBRs, so the election produces larger liabilities and ROU assets.
- Disclosure requires stating the policy election.

### When the Rate Is Set and Updated

| Event | IFRS 16 discount rate | ASC 842 discount rate |
| --- | --- | --- |
| Commencement | Rate implicit in the lease if readily determinable, otherwise IBR | Same, or risk-free rate (non-public business entity election) |
| Change in lease term or purchase option assessment | **Revised** rate at date of reassessment | **Revised** rate at date of the event |
| Lease modification not accounted for as a separate contract | **Revised** rate at effective date | **Revised** rate at effective date |
| Change in residual value guarantee amount | Unchanged | Unchanged |
| Change in index or rate-based payments | Unchanged, except revised if caused by a **floating interest rate** change | No remeasurement for index or rate change alone |
| Variable payments that become fixed | Commonly unchanged rate [Inference: practice-based, confirm against facts] | Unchanged rate |
| Market-only changes in interest rates | No update | No update |

IFRS 16 remeasurement guidance appears in paragraphs 40 to 43. ASC 842 remeasurement guidance is in ASC 842-20-35.

### Sensitivity of the Liability to the Rate

For payments, a first-order approximation using modified duration is:

$$\frac{\Delta LL}{LL} \approx -D_{\text{mod}} \times \Delta r$$

**Example**

A 10-year lease has annual payments of $200,000 in arrears. The liability is:

$$LL = 200{,}000 \times \frac{1-(1+r)^{-10}}{r}$$

**Output** (Year 1 figures under IFRS 16, or an ASC 842 finance lease, with straight-line ROU amortization over 10 years)

| Discount rate | Lease liability | Change vs. 6% | Year 1 interest | Year 1 depreciation or amortization | Year 1 total expense |
| --- | --- | --- | --- | --- | --- |
| 4% | $1,622,179 | +10.2% | $64,887 | $162,218 | $227,105 |
| 6% | $1,472,017 | Base | $88,321 | $147,202 | $235,523 |
| 8% | $1,342,016 | −8.8% | $107,361 | $134,202 | $241,563 |
| 10% | $1,228,913 | −16.5% | $122,891 | $122,891 | $245,782 |

A 100 basis point change moves the liability by roughly 4.5% for a 10-year level annuity at these rates. A higher rate lowers the balance sheet but raises Year 1 total expense under the interest-plus-depreciation profile, because interest on the opening balance rises faster than depreciation falls. Total expense over the lease term is the same ($2,000,000) at every rate.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 340" width="680" height="340" role="img" aria-label="Lease liability by discount rate (svg_diagram)">
<title>Lease Liability by Discount Rate (svg_diagram)</title>
<text x="340" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Lease Liability by Discount Rate (svg_diagram)</text>
<text x="22" y="160" font-size="12" fill="currentColor" transform="rotate(-90 22 160)" text-anchor="middle">Lease liability (USD thousands)</text>
<line x1="90" y1="270" x2="620" y2="270" stroke="currentColor" stroke-opacity="0.5" />
<line x1="90" y1="196.7" x2="620" y2="196.7" stroke="currentColor" stroke-opacity="0.15" />
<line x1="90" y1="123.3" x2="620" y2="123.3" stroke="currentColor" stroke-opacity="0.15" />
<line x1="90" y1="50" x2="620" y2="50" stroke="currentColor" stroke-opacity="0.15" />
<line x1="90" y1="50" x2="90" y2="270" stroke="currentColor" stroke-opacity="0.5" />
<text x="82" y="274" font-size="12" text-anchor="end" fill="currentColor">0</text>
<text x="82" y="200.7" font-size="12" text-anchor="end" fill="currentColor">600</text>
<text x="82" y="127.3" font-size="12" text-anchor="end" fill="currentColor">1,200</text>
<text x="82" y="54" font-size="12" text-anchor="end" fill="currentColor">1,800</text>
<rect x="130" y="71.7" width="80" height="198.3" fill="#2b7bb9" />
<rect x="250" y="90.1" width="80" height="179.9" fill="#2b7bb9" />
<rect x="370" y="106" width="80" height="164" fill="#2b7bb9" />
<rect x="490" y="119.8" width="80" height="150.2" fill="#2b7bb9" />
<text x="170" y="65" font-size="12" text-anchor="middle" fill="currentColor">1,622</text>
<text x="290" y="83" font-size="12" text-anchor="middle" fill="currentColor">1,472</text>
<text x="410" y="99" font-size="12" text-anchor="middle" fill="currentColor">1,342</text>
<text x="530" y="113" font-size="12" text-anchor="middle" fill="currentColor">1,229</text>
<text x="170" y="292" font-size="12" text-anchor="middle" fill="currentColor">4%</text>
<text x="290" y="292" font-size="12" text-anchor="middle" fill="currentColor">6%</text>
<text x="410" y="292" font-size="12" text-anchor="middle" fill="currentColor">8%</text>
<text x="530" y="292" font-size="12" text-anchor="middle" fill="currentColor">10%</text>
<text x="340" y="320" font-size="11" text-anchor="middle" fill="currentColor">10 annual payments of 200 (USD thousands) in arrears. Bars start at zero.</text>
</svg>

### Worked Example: Revising the Rate on a Lease Term Extension

**Example**

A lessee holds a lease with 3 remaining annual payments of $100,000 and a liability measured at 5.00%:

$$LL_{\text{before}} = 100{,}000 \times \frac{1-(1.05)^{-3}}{0.05} \approx 272{,}325$$

The lessee now becomes reasonably certain to exercise a 2-year extension at $100,000 per year. This is a reassessment of the lease term. The IBR at the reassessment date for the 5-year remaining term is 6.50%.

$$LL_{\text{after}} = 100{,}000 \times \frac{1-(1.065)^{-5}}{0.065} \approx 415{,}568$$

**Output**

| Item | Amount |
| --- | --- |
| Liability before remeasurement | $272,325 |
| Liability after remeasurement at the revised 6.50% rate | $415,568 |
| Increase in liability (and ROU asset) | $143,243 |
| Liability if the original 5.00% rate were incorrectly retained | $432,948 |
| Overstatement from retaining the original rate | $17,380 |

```text
Remeasurement date:
  Dr ROU asset                   143,243
      Cr Lease liability                 143,243
```

**Conclusion**

Term reassessments require updating the rate. Retaining a stale rate misstates the liability, ROU asset, and subsequent interest.

---

## Part 2: Variable Lease Payments

### Taxonomy and Basic Treatment

| Payment type | Examples | Included in the liability? | Subsequent treatment |
| --- | --- | --- | --- |
| **Fixed** | Stated base rent, scheduled step-ups | Yes | Part of the liability schedule |
| **In-substance fixed** | "Variable" payments with a floor or structure that makes them unavoidable | Yes | As fixed |
| **Index or rate-based** | CPI-linked escalators, payments tied to SOFR or another reference rate, market rent reviews | Yes, measured at the **index or rate at commencement** | IFRS 16 remeasures when payments change. ASC 842 expenses the change as variable cost |
| **Usage-based** | Per-mile charges, machine hours, units produced | No | Expensed when the triggering event occurs |
| **Performance-based** | Percentage of sales, revenue share, profit share | No | Expensed when the triggering event occurs |
| **Nonlease components** | Maintenance, services, common-area maintenance | Depends on separation or combination election | Fixed portion included if combined, otherwise separate expense |
| **Pass-through costs** | Lessor's property taxes or insurance | Fixed amounts are included. Actual-cost-based amounts are variable | Variable portion expensed when incurred |

```mermaid
flowchart TD
    A["Payment under the lease contract"] --> B{"Fixed in form, or unavoidable in substance?"}
    B -- Yes --> C["Fixed or in-substance fixed: include in lease liability"]
    B -- No --> D{"Depends on an index or rate?"}
    D -- Yes --> E["Include using the index or rate at commencement date"]
    D -- No --> F{"Depends on usage, sales, or performance?"}
    F -- Yes --> G["Exclude from liability: recognize as variable lease cost when incurred"]
    F -- No --> H["Evaluate separately: nonlease component, option price, termination penalty, or residual value guarantee"]
```

### Governing Guidance

| Topic | IFRS 16 | ASC 842 |
| --- | --- | --- |
| Inclusion of index or rate-based payments | IFRS 16.27(b) | ASC 842-10-30-5 |
| In-substance fixed payments | IFRS 16.27(a), B42 | ASC 842 glossary definition of lease payments |
| Expensing of excluded variable payments | IFRS 16.38(b) | ASC 842-20-25-5 |
| Remeasurement | IFRS 16.40 to 43 | ASC 842-20-35 |
| Expense disclosure | IFRS 16.53(e) | ASC 842-20-50-4 |
| Qualitative disclosure on variable payments | IFRS 16.59, B49 | ASC 842-20-50-3 |

### Index and Rate-Based Payments: The Spot Method

Both frameworks measure index- or rate-based payments using the index or rate **at the commencement date**. Forecasts are not used. For a payment that escalates with an index:

$$P = P_{\text{base}} \times \frac{I_{\text{current}}}{I_{\text{base}}}$$

At commencement, $I_{\text{current}}$ is set to the commencement-date index for all future periods. A CPI-escalated lease is therefore initially measured as if CPI never changes after commencement.

**Consequences**

- The liability is likely to understate the economic obligation in inflationary conditions, because expected escalation is not captured.
- Subsequent index increases are not "surprises" in cash terms, but they enter the books only when they take effect.
- When a remeasurement occurs for another reason (such as a term change), remaining payments are recomputed using the index or rate **at the remeasurement date**.

**Floors, caps, and collars.** Where payments are the greater of an index-based amount or a fixed minimum, the fixed minimum is generally treated as part of lease payments, and an index-based amount in excess of the minimum is variable. When the commencement-date index already results in a payment above the floor, the index-based payment is used. Contract structures vary, and the facts at commencement drive the result [Inference: commonly applied practice; confirm against the specific contract].

**Market rent resets.** IFRS 16 explicitly treats changes to reflect market rental rates following a market rent review as a change in an index or rate (IFRS 16.42(b)), remeasured when the reset takes effect. Under ASC 842, treatment of resets to fair market rent depends on whether the reset is viewed as dependent on a rate, and practice differs [Inference: confirm against current authoritative guidance and the contract].

### Floating Interest Rate Payments

When a change in payments results from a change in a **floating interest rate** (such as a SOFR-based rent), IFRS 16 requires the lessee to use a **revised discount rate** that reflects the change in the interest rate when remeasuring. Index changes that are not floating interest rates (e.g., CPI) use the unchanged discount rate. ASC 842 does not remeasure for the rate change alone and expenses the change in payments as variable lease cost.

Benchmark reform (the transition away from IBORs) has produced IFRS 16 relief for changes in the basis for determining lease payments required by the reform (the Phase 2 amendments). For ASC 842, the optional relief in ASC 848 expired on December 31, 2024 under ASU 2022-06.

### In-Substance Fixed Payments

Payments that include variability in form but are unavoidable in substance are included in the liability as fixed. Typical patterns include:

- **No genuine variability:** a payment is contingent on an event that is certain to occur, or on the underlying asset being "capable of operating as intended" when it already is.
- **Multiple sets of payments with only one realistic set:** the realistic set is the in-substance fixed payment.
- **Multiple sets of payments where at least one set must be made:** the lowest set is treated as in-substance fixed.
- **Take-or-pay or minimum-volume commitments** where the minimum is certain to be reached or is payable regardless of use.

Management has discretion to label payments in contract negotiations, and substance prevails over form.

### Usage and Performance-Based Payments

Payments driven by usage, sales, or other performance are excluded from the liability because they depend on future events that are not within an index or rate. They are:

- recognized in profit or loss in the period in which the event or condition triggering the payment occurs (IFRS 16.38(b)) or when the obligation is incurred (ASC 842-20-25-5);
- included in the cost of another asset where another standard requires it (e.g., IAS 2 inventories, or the equivalent US GAAP inventory guidance);
- disclosed as variable lease cost.

### Worked Example: CPI-Linked Lease under IFRS 16 and ASC 842

**Example**

A lessee enters a 10-year lease with annual payments in arrears. The Year 1 payment is $100,000, and later payments escalate with CPI. At commencement all payments are measured at $100,000, using the commencement-date index. The discount rate is 6%.

$$LL_0 = 100{,}000 \times \frac{1-(1.06)^{-10}}{0.06} \approx 736{,}009$$

At the end of Year 1, after the first payment, CPI rises 3.0%. Payments for Years 2 to 10 become $103,000 (9 payments).

- Liability at the end of Year 1: $736,009 plus interest of $44,161 less the payment of $100,000 equals $680,169.
- **IFRS 16:** the adjustment takes effect, so the liability is remeasured at the unchanged 6% rate: $103{,}000 \times 6.801692 \approx 700{,}574$. The increase is $20,405, with a corresponding increase in the ROU asset.
- **ASC 842:** no remeasurement. The extra $3,000 is expensed as variable lease cost when incurred.

**Output** (Year 2)

| Item | IFRS 16 | ASC 842 finance lease | ASC 842 operating lease |
| --- | --- | --- | --- |
| Liability at start of Year 2, before change | $680,169 | $680,169 | $680,169 |
| Remeasurement | +$20,405 | None | None |
| Liability after remeasurement | $700,574 | $680,169 | $680,169 |
| Interest or accretion (6%) | $42,034 | $40,810 | $40,810 (within straight-line cost) |
| Depreciation or amortization | $75,868 | $73,601 | Within straight-line cost |
| Straight-line lease cost (fixed payments) | None | None | $100,000 |
| Variable lease cost | None (the $3,000 settles the liability) | $3,000 | $3,000 |
| **Total Year 2 expense** | **$117,902** | **$117,411** | **$103,000** |
| Closing liability, end of Year 2 | $639,608 | $620,979 | $620,979 |

Under IFRS 16, the ROU asset after Year 1 depreciation of $73,601 is $662,408. Adding the $20,405 remeasurement gives $682,813, which is depreciated over the remaining 9 years at $75,868 per year.

```text
IFRS 16, when the CPI adjustment takes effect:
  Dr ROU asset                    20,405
      Cr Lease liability                  20,405

ASC 842, Year 2 payment (operating or finance):
  Dr Lease liability             100,000
  Dr Variable lease cost           3,000
      Cr Cash                             103,000
```

### Worked Example: Floating Rate Payments under IFRS 16 (Revised Discount Rate)

**Example**

A lease has 3 remaining annual payments of $100,000, discounted at 5.00% (liability $272,325). A reference rate rises 0.75 percentage points, so the payments reset to $110,000. The revised discount rate reflecting the interest rate change is 5.75%. All rates are hypothetical.

$$LL_{\text{new}} = 110{,}000 \times \frac{1-(1.0575)^{-3}}{0.0575} \approx 295{,}397$$

**Output**

| Item | Amount |
| --- | --- |
| Liability before | $272,325 |
| Liability after, using the revised 5.75% rate (IFRS 16) | $295,397 |
| Increase in liability and ROU asset | $23,072 |
| Liability if the discount rate were left at 5.00% | $299,557 |
| Difference caused by the revised rate | $4,160 |
| ASC 842 treatment | No remeasurement. The $10,000 annual excess is variable lease cost when incurred |

### Worked Example: Percentage Rent Structures

**Example**

A retail lease runs 10 years with a minimum annual rent of $60,000 and a 6% sales-based component. The discount rate is 6%. Two alternative structures are compared:

- **Structure 1 (greater-of):** the lessee pays the greater of $60,000 or 6% of sales.
- **Structure 2 (base plus overage):** the lessee pays $60,000 plus 6% of sales above $800,000.

In both structures only the $60,000 minimum is a lease payment included in the liability: $60{,}000 \times 7.360087 \approx 441{,}605$.

**Output**

| Annual sales | Structure 1 payment | Structure 1 variable (excluded) | Structure 2 payment | Structure 2 variable (excluded) |
| --- | --- | --- | --- | --- |
| $700,000 | $60,000 | $0 | $60,000 | $0 |
| $1,000,000 | $60,000 | $0 | $72,000 | $12,000 |
| $1,200,000 | $72,000 | $12,000 | $84,000 | $24,000 |

Variable amounts are expensed when sales occur. They are excluded from the liability and the maturity table. If sales were contractually or economically assured above the minimum, the nature of the payment would require reassessment as possibly in-substance fixed.

### Variable Payments That Become Fixed

When a contingency resolves so that previously variable payments become fixed, the payments are brought into the liability from that point and the liability is remeasured. Under ASC 842 the original discount rate is generally retained. IFRS practice is generally the same [Inference: confirm against the facts of the arrangement].

### Sale-and-Leaseback Note

Under the 2022 amendments to IFRS 16 (*Lease Liability in a Sale and Leaseback*, effective January 1, 2024), a seller-lessee determines "lease payments" for variable payments that do not depend on an index or rate so that it recognizes no gain or loss on the right of use it retains. This is a narrow exception to the general rule that such payments are excluded from the liability.

---

### Presentation and Disclosure

**ASC 842 (ASC 842-20-50-4)** requires disclosure of:

- variable lease cost, short-term lease cost, finance lease cost, and operating lease cost;
- weighted-average remaining lease term and **weighted-average discount rate** for each lease type;
- a maturity analysis of undiscounted payments with reconciliation to the liability (the difference is imputed interest);
- the policy election for the risk-free rate, where applicable.

The weighting basis for the average rate is not prescribed. Weighting by lease liability is common practice:

$$\bar{r} = \frac{\sum_i r_i \times LL_i}{\sum_i LL_i}$$

**IFRS 16 (IFRS 16.53, 58, 59, B49)** requires disclosure of:

- expense for variable lease payments not included in the liability;
- an undiscounted maturity analysis of lease liabilities;
- qualitative and quantitative information on variable payments: why they are used and how prevalent they are, their magnitude relative to fixed payments, the key variables that drive them, and how payments are expected to vary with changes in those variables.

IFRS 16 does not require a weighted-average discount rate disclosure in ongoing reporting, though entities disclose a weighted-average rate at transition and many do so voluntarily.

Because variable payments are excluded from the liability, the maturity analysis does not include them in either framework.

---

### Comparison: IFRS 16 versus ASC 842

| Area | IFRS 16 | ASC 842 |
| --- | --- | --- |
| Implicit rate | Includes unguaranteed residual value and lessor initial direct costs | Includes expected residual value, net of retained investment tax credit, and deferred lessor initial direct costs |
| IBR anchor | Funds needed to obtain an asset similar in value to the ROU asset, with similar security | Amount equal to lease payments, collateralized |
| Risk-free rate election | Not available | Available by asset class to lessees that are not public business entities |
| Initial measurement of index or rate-based payments | Index or rate at commencement | Index or rate at commencement |
| Remeasurement for index or rate changes | Yes, when the adjustment takes effect | No, unless triggered by another event |
| Discount rate on index remeasurement | Unchanged, except revised for floating rate changes | Not applicable |
| Excluded variable payments | Expensed when triggered | Expensed when obligation is incurred |
| Residual value guarantee | Expected to be payable | Probable of being owed |
| Weighted-average discount rate disclosure | Not required in ongoing reporting | Required |
| Variable payment qualitative disclosure | Extensive (IFRS 16.59, B49) | Qualitative information about variable payment terms |

---

### Forensic Accounting Perspective

Discount rates and variable payments are persistent vulnerabilities because the inputs are estimates and small changes alter reported balances. The effects also differ by framework and lease type.

**Effects to understand before testing**

- A higher rate lowers the liability and ROU asset, which reduces reported leverage.
- A higher rate also lowers the present value ratio in the ASC 842 finance-lease classification test, which makes finance classification less likely. A lower rate has the opposite effect.
- Under IFRS 16 and ASC 842 finance leases, fixed lease payments appear as depreciation and interest, which sit below EBITDA. Variable payments sit within operating expenses, which sit above EBITDA. Relabeling or restructuring payments therefore changes EBITDA under those models. Under ASC 842 operating leases, both fixed and variable payments are operating costs, so relabeling mainly changes the liability.

| Area | Possible manipulation | Indicator | Procedure |
| --- | --- | --- | --- |
| **IBR selection** | Low or high rates to manage leverage or classification | Weighted-average rate well outside peer ranges, rates unchanged during large market rate moves, one rate applied to all terms and currencies | Rebuild the IBR from term-matched, currency-matched benchmark curves plus credit spread. Run a ±100 basis point sensitivity |
| **Stale rates** | Not refreshing rate tables or not updating rates at remeasurement | Remeasurements recorded at original commencement rates | Compare rates used at each remeasurement date to market data on that date |
| **Subsidiary credit** | Using a parent's stronger credit for a weaker subsidiary lessee | Rates identical across entities of differing credit quality | Evaluate guarantees and the legal basis for credit support |
| **Risk-free election** | Public business entity or ineligible lessee using the election | Disclosed use of risk-free rates by an ineligible entity | Confirm entity status and asset-class election scope |
| **Variable relabeling** | Calling fixed payments "variable" to keep them off the balance sheet | Floors, minimum volumes, or "variable" payments that never vary in practice | Review contract terms and historical payment patterns for in-substance fixed characteristics |
| **Spot method abuse** | Using forecast indices to inflate or deflate the liability | Index assumptions that differ from the commencement-date index | Recompute using commencement-date indices |
| **Index remeasurement errors** | Failing to remeasure under IFRS 16, or remeasuring under ASC 842 | Liability not moving after documented escalations, or ASC reporter remeasuring on CPI | Trace escalator dates to payment changes and accounting entries |
| **Variable cost completeness** | Understating or delaying variable rent | Variable lease cost ratio to sales declining without contract change | Recompute percentage rent from sales data and compare to landlord statements |
| **Resolved contingencies** | Variable payments that become fixed but are not brought into the liability | Payment histories showing consistent minimums | Review for triggering of fixed amounts |
| **Disclosure consistency** | Disclosed rates inconsistent with balances | Disclosed weighted-average rate does not reconcile to the maturity table and liability | Back-solve the implied rate (below) |

**Disclosure back-solve test.** Given an undiscounted maturity table and the reported liability, solve for the implied rate $r$ in $LL = \sum_t CF_t/(1+r)^t$ and compare it with the disclosed weighted-average discount rate.

**Example**

A maturity table shows 5 payments of $100,000 and a reported liability of $421,236. Imputed interest is $78,764.

- The implied rate is 6.00%.
- If the entity discloses a weighted-average rate of 4.0%, consistent discounting would give a liability of $445,182, a difference of $23,946.

A gap can arise legitimately from mixed lease terms, payment timing, mid-period commencement, or different rates across leases [Inference: the test is a screening heuristic, not proof, and requires lease-level confirmation].

**Substantive procedures**

1. Reconcile the lease register's rates and payment schedules to source contracts and the general ledger.
2. Recompute a sample of liabilities using independently derived IBRs.
3. Test escalator and variable-payment terms against actual billings and index publications.
4. Analyze variable lease cost trends against sales, volumes, or other drivers.
5. Review rate-setting policy, approvals, update frequency, and use of external specialists.
6. Test controls over lease administration software, including remeasurement triggers and rate tables. Behavior varies by vendor and configuration.

---

### Common Pitfalls

- Applying the parent's IBR to a subsidiary without support for credit enhancement.
- Using an unsecured borrowing rate with no security adjustment.
- Using a rate for a term that does not match the lease term or payment profile.
- Failing to update the discount rate when the lease term, purchase option assessment, or lease is modified.
- Updating the discount rate for CPI-driven remeasurements under IFRS 16, where the rate should be unchanged.
- Remeasuring for index changes under ASC 842 when no other trigger exists.
- Forecasting future index values for initial measurement instead of using the commencement index.
- Treating in-substance fixed payments as excluded variable payments.
- Including usage or sales-based payments in the liability.
- Omitting variable lease cost, or the qualitative variable-payment disclosures required under IFRS 16, from the notes.
- Applying the ASC 842 risk-free election without confirming the entity is not a public business entity, or applying it to individual leases rather than asset classes.

---

**Conclusion**

The discount rate and the payment composition together determine the lease liability. Both IFRS 16 and ASC 842 use the implicit rate when readily determinable and otherwise the IBR, with ASC 842 adding a risk-free election for lessees that are not public business entities. Both measure index- and rate-based payments at commencement-date values and exclude usage- and performance-based payments, but they diverge on remeasurement: IFRS 16 remeasures when index or rate-based payments change (with a revised rate only for floating interest rate changes), while ASC 842 expenses those changes as variable cost. Forensic review focuses on rate construction and refresh, the substance of payments labeled variable, correct remeasurement mechanics, and consistency between disclosed rates and reported balances.

**Related Topics**

- Lessee Classification and Accounting under ASC 842
- Lessee Accounting under IFRS 16
- Lease Modifications and Remeasurements
- Lease Term Assessment and Reasonably Certain Options
- Embedded Lease Identification and Contract Analytics
- Residual Value Guarantees and Purchase Options
- Sale-and-Leaseback Transactions
- Impairment of ROU Assets
- Lessor Accounting under IFRS 16 and ASC 842
- Forensic Analytics for Lease Accounting Manipulation
- Lease-Adjusted Leverage and EBITDA Normalization