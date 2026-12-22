## Debt Modifications and Extinguishments


### Overview

A **debt modification** changes the contractual terms of an existing borrowing (interest rate, maturity, principal, collateral, covenants, embedded features). A **debt exchange** replaces an existing instrument with a new one. A **debt extinguishment** ends the original obligation through payment, legal release, or a change so large that the original instrument is treated as gone and a new one has taken its place. The accounting consequence is large: an extinguishment removes the old liability, records the new liability at fair value, and recognizes an immediate gain or loss. A non-substantial modification keeps the old liability, shifts the effective yield going forward, and, depending on the framework, recognizes either no gain or loss (US GAAP) or an immediate catch-up adjustment (IFRS 9).

Three questions drive every analysis:

1. Is the original obligation settled, released, or replaced with a substantially different instrument?
2. If not, how are changes in cash flows, fees, and costs reflected in the carrying amount and future interest expense?
3. Do special models apply, such as troubled debt restructurings, convertible debt, debt-for-equity swaps, or covenant and classification issues?

**Key Points**

- **IFRS 9** derecognizes a financial liability when it is extinguished (discharged, cancelled, or expired), including when terms are substantially different, which a 10% test (plus qualitative factors) is used to assess.
- **US GAAP** separates settlement and legal release (ASC 405-20), modifications and exchanges with a 10% cash flow test (ASC 470-50), troubled debt restructurings by debtors (ASC 470-60), and convertible debt (ASC 470-20).
- In a **non-substantial modification**, IFRS 9 recalculates the carrying amount at the present value of modified cash flows at the *original* effective interest rate and books the difference in profit or loss. US GAAP records no gain or loss and sets a new effective yield.
- **Fees and costs** are treated differently by outcome: extinguishment treats lender fees as part of the gain or loss, while a modification amortizes lender fees (US GAAP) and expenses third-party costs (US GAAP) or adjusts the carrying amount for all costs (IFRS).
- A US GAAP **troubled debt restructuring (TDR)** can result in no gain even when the creditor grants a significant concession, because the model compares *undiscounted* future cash payments with the carrying amount.
- Current US GAAP remains unchanged for now, but the FASB has an active project that tentatively eliminates the 10% test and the debtor TDR model.
- Forensic risk concentrates in threshold engineering, sequenced amendments, misclassified fees, related-party forgiveness, covenant waiver timing, and gains from distressed exchanges.

---

### Core Terminology

| Term | Meaning |
| --- | --- |
| Effective interest rate (EIR) | Rate that discounts expected future cash payments over the liability's expected life to its amortized cost |
| Net carrying amount | Principal plus or minus unamortized premium or discount, less unamortized debt issuance costs |
| Reacquisition price | Amount paid to extinguish debt, including call premiums, plus miscellaneous costs; for exchanges, generally the fair value of new debt plus other consideration |
| Substantially different terms | Threshold at which an exchange or modification is accounted for as an extinguishment (10% test and, under IFRS, qualitative factors) |
| Troubled debt restructuring (TDR) | A restructuring in which the creditor grants a concession because of the debtor's financial difficulties |
| Induced conversion | Changed conversion terms offered for a limited time to encourage holders to convert convertible debt |
| Legal defeasance | Debtor is legally released from the primary obligation, typically by placing assets in a trust, with the creditor's release or a court's |
| In-substance defeasance | Assets set aside to service the debt without legal release; not an extinguishment under US GAAP |
| Liability management exercise | Out-of-court exchange, buyback, or amendment designed to reduce, extend, or reprice debt |
| Cancellation of debt (COD) income | Taxable amount arising when debt is forgiven or settled for less than its tax basis, subject to exclusions |

---

### Standards Landscape

| Framework | Key Provisions |
| --- | --- |
| IFRS 9 *Financial Instruments* | 3.3.1–3.3.4 (derecognition of financial liabilities), B3.3.1–B3.3.8 (application guidance, including the 10% test in B3.3.6), B5.4.6 (modified cash flows), 5.7.7 and 5.7.9 (own credit) |
| IAS 32 *Financial Instruments: Presentation* | Compound instruments; AG32–AG35 (early redemption, conversion, induced conversion) |
| IFRIC 19 | Extinguishing financial liabilities with equity instruments |
| IAS 1 *Presentation of Financial Statements* | Current versus non-current classification, including covenants (amendments effective 2024) |
| IAS 7 and IFRS 7 | Financing liabilities reconciliation, supplier finance, risk disclosures |
| US GAAP ASC 405-20 | Extinguishments of liabilities |
| US GAAP ASC 470-50 | Modifications and extinguishments of debt |
| US GAAP ASC 470-60 | Troubled debt restructurings by debtors |
| US GAAP ASC 470-20 | Debt with conversion and other options; induced conversions |
| US GAAP ASC 470-10 | Classification, covenant violations, refinancing of short-term obligations |
| US GAAP ASC 835-30 | Debt issuance costs and discounts as direct deductions from the liability |
| US GAAP ASC 230 and ASU 2016-15 | Cash flow classification of extinguishment costs |
| US GAAP ASC 815 and ASC 815-40 | Embedded derivatives, warrants, equity classification |
| ASU 2020-06, ASU 2021-04, ASU 2024-04 | Convertible instruments; modifications of equity-classified written call options; induced conversions |
| SEC Regulation S-X Rule 4-08(c) | Disclosure of defaults and covenant breaches |

*Paragraph and ASU references are provided for orientation. Verify them against the current text of each standard, because requirements and numbering may vary by edition and jurisdiction.*

---

### IFRS 9: Derecognition of Financial Liabilities

#### Extinguishment

A financial liability (or part of one) is removed from the statement of financial position when the obligation is **discharged, cancelled, or expires**. Discharge includes payment to the creditor and legal release by the creditor or a court. An entity that repurchases its own debt extinguishes it, even if it plans to resell it later, and a later resale is treated as a new issuance.

#### Exchange or substantial modification

An exchange between an existing borrower and lender of debt instruments with **substantially different terms**, or a substantial modification of the terms of an existing liability (or part of it), is accounted for as an **extinguishment of the original liability and recognition of a new financial liability** (IFRS 9 3.3.2).

**The 10% test (B3.3.6):** the terms are substantially different if the discounted present value of the cash flows under the new terms, **including any fees paid net of any fees received** and discounted at the **original effective interest rate**, is at least 10% different from the discounted present value of the remaining cash flows of the original liability.

$$\Delta = \frac{PV_{\text{new}}(\text{original EIR}) + \text{Net fees paid} - PV_{\text{original}}(\text{original EIR})}{PV_{\text{original}}(\text{original EIR})}, \qquad |\Delta| \ge 10\% \Rightarrow \text{extinguishment}$$

**Qualitative factors.** IFRS 9 does not list specific qualitative factors, but practice considers whether the change creates a different instrument even when the 10% test is not met. Commonly considered changes include currency, a switch between fixed and floating rate, adding or removing an equity conversion feature, a change in subordination or in the counterparty, and a change in significant covenant or collateral terms. [Inference: weight given to qualitative factors varies in practice, and IFRS 9 gives no bright line.] Where the 10% test is met, extinguishment follows regardless of qualitative factors.

**Floating-rate debt.** For floating-rate liabilities, preparers commonly estimate cash flows using the current rate or forward curve and discount at the original EIR. [Inference: practice varies, so document the policy and apply it consistently.]

#### Accounting outcomes

| Outcome | Accounting |
| --- | --- |
| **Extinguishment** (substantially different) | Derecognize the original liability. Recognize the new liability at fair value. Recognize the difference between the carrying amount extinguished and the consideration paid (including non-cash assets transferred and new liabilities assumed) in profit or loss. All costs and fees incurred are recognized as part of the gain or loss on extinguishment. |
| **Not substantially different** (modification) | The liability continues. Recalculate the amortized cost as the **present value of the modified contractual cash flows discounted at the original EIR**. Recognize the difference from the previous carrying amount in profit or loss (B5.4.6). Costs and fees adjust the carrying amount and are amortized over the remaining term of the modified liability. |
| **Settlement for cash or assets** | Gain or loss equals carrying amount less consideration paid, in profit or loss. |
| **Liabilities designated at fair value through profit or loss** | Own credit changes accumulated in OCI are not recycled, but may be transferred within equity on derecognition. |

#### Debt-for-equity swaps (IFRIC 19)

When a debtor issues equity instruments to extinguish all or part of a financial liability, the equity instruments are treated as **consideration paid** and are measured at their fair value. If fair value cannot be reliably measured, the fair value of the liability extinguished is used. The difference between the liability's carrying amount and the consideration is recognized in profit or loss. If the creditor is acting in its capacity as an existing shareholder (for example, a parent), the transaction may be an equity contribution instead, which is outside the interpretation.

#### Convertible debt (IAS 32)

For a compound instrument with liability and equity components, early redemption or repurchase allocates the consideration paid and any transaction costs to the components using the same method used at initial recognition. If the entity amends terms to **induce early conversion**, the fair value of the additional consideration is recognized as an expense in profit or loss (IAS 32 AG35).

#### Recent change: settlement date and electronic payments

The IASB amended IFRS 9 in May 2024 to clarify when financial liabilities and assets should be derecognized, particularly those settled through electronic payment systems, and the amendments apply to annual periods beginning on or after 1 January 2026. Liabilities settled through electronic payment systems are generally derecognized on the settlement date, unless the entity elects an accounting policy choice, system by system, to derecognize earlier when specified criteria are met. Those criteria include the entity having no practical ability to withdraw, stop, or cancel the payment instruction and the settlement risk of the payment system being insignificant. Period-end cut-off for payables is therefore a current control and audit focus. [Amendments to IFRS 9 on Derecognition of Financial Liabilities +2](https://www.bdo.co.uk/en-gb/insights/audit-and-assurance/financial-reporting-solutions/amendments-to-ifrs-9-on-derecognition-of-financial-liabilities)

```mermaid
flowchart TD
    A["Change to or settlement of a financial liability"] --> B{"Discharged, cancelled, or expired?"}
    B -->|Yes| C["Derecognise; gain or loss = carrying amount minus consideration paid"]
    B -->|No| D{"Exchange or modification with the existing lender?"}
    D -->|No| Z["No change in accounting"]
    D -->|Yes| E{"Substantially different terms? 10% test with net fees, plus qualitative factors"}
    E -->|Yes| F["Extinguish original; recognise new liability at fair value; costs and fees in gain or loss"]
    E -->|No| G["Recalculate carrying amount at PV of modified cash flows at original EIR; adjustment in profit or loss; costs and fees adjust carrying amount"]
```

---

### IFRS Classification and Covenants (IAS 1)

Modifications, waivers, and covenant breaches change whether a liability is current or non-current.

- A liability is non-current only if the entity has a **right at the end of the reporting period** to defer settlement for at least twelve months.
- Covenants that must be complied with **on or before the reporting date** affect classification, even if tested after that date. Covenants to be met only after the reporting date do not affect classification, but require disclosure of their nature and the risk that the liability may become repayable within twelve months.
- If a covenant is breached at the reporting date and a waiver or amendment is obtained *after* that date, the liability is generally current at the reporting date.
- Amendments applicable from 2024 also require disclosures about covenants, such as the carrying amount of liabilities subject to covenants and facts indicating difficulty complying. [Inference: confirm the scope of required disclosures against the current text of IAS 1.]

---

### US GAAP Framework

#### Step 1: Extinguishment by payment or legal release (ASC 405-20)

A debtor derecognizes a liability if and only if it has been **extinguished**:

- The debtor pays the creditor and is relieved of the obligation (using cash, other financial assets, goods or services, or by reacquiring its outstanding debt securities, whether the securities are canceled or held as treasury bonds).
- The debtor is **legally released** from being the primary obligor, judicially or by the creditor.

**In-substance defeasance does not extinguish debt.** Placing assets in an irrevocable trust used to service the debt is not an extinguishment unless the debtor is also legally released. A debtor that becomes secondarily liable after a release recognizes a guarantee obligation at fair value.

**Gain or loss** (ASC 470-50-40-2): the difference between the **reacquisition price** and the **net carrying amount** of the debt (principal adjusted for unamortized discount, premium, and issuance costs). It is recognized in income of the period of extinguishment, within income from continuing operations (extraordinary-item presentation was eliminated in 2015).

$$\text{Gain or (loss)} = \text{Net carrying amount} - \text{Reacquisition price}$$

For a **partial** extinguishment, unamortized costs and discount are written off in proportion to the portion extinguished. If a consolidated subsidiary acquires the parent's debt, the debt is extinguished in the consolidated financial statements.

#### Step 2: Is the restructuring a TDR? (ASC 470-60)

A restructuring is a TDR if, for economic or legal reasons related to the debtor's **financial difficulties**, the creditor grants a **concession** it would not otherwise consider. A TDR is evaluated under ASC 470-60, not the 10% test in ASC 470-50.

| TDR form | Debtor accounting |
| --- | --- |
| Transfer of assets in full settlement | Gain equals the carrying amount of the debt minus the fair value of the assets transferred, plus a separate gain or loss on the transferred assets (difference between fair value and carrying amount) |
| Grant of an equity interest in full settlement | Equity interest recorded at fair value; gain equals the carrying amount of the debt minus that fair value |
| Modification of terms | Compare the **total undiscounted future cash payments** under the new terms (including contingent payments) with the carrying amount. If total payments are **lower**, reduce the carrying amount to the total future payments, recognize a gain, and record no future interest expense. If total payments are **equal or higher**, recognize no gain and compute a new effective rate that equates the PV of future payments to the carrying amount |
| Combination | Apply the settlement accounting first, then the modification accounting for the remaining debt |

Direct costs of a TDR (such as legal fees) reduce the gain or are expensed, and are not capitalized as debt costs. Whether a TDR exists requires judgment about financial difficulty and concession.

#### Step 3: Convertible debt (ASC 470-20)

| Event | Treatment |
| --- | --- |
| Conversion according to original terms | No gain or loss. The carrying amount (net of unamortized costs) is credited to equity |
| **Induced conversion** | Expense recognized equal to the fair value of all securities and other consideration transferred in excess of the fair value of securities issuable under the original conversion terms |
| Repurchase or extinguishment of convertible debt | Gain or loss based on the reacquisition price compared with the net carrying amount. Where a separate equity component or a bifurcated feature exists, the consideration is allocated between components based on fair values. [Inference: confirm allocation mechanics in ASC 470-20-40 for the instrument's specific accounting model after ASU 2020-06.] |
| Modification | Evaluate under ASC 470-50. Under ASU 2020-06 the beneficial conversion feature model no longer exists. Assess whether a **substantive conversion option** was added or eliminated and whether the change in the conversion option's fair value triggers the substantially different threshold. [Inference: confirm the current codification mechanics in ASC 470-50-40-10 through 40-12A.] |

**Induced conversion criteria under ASU 2024-04.** To qualify as an induced conversion, the settlement must occur under revised conversion terms exercisable for a limited period, and the instrument must have a substantive conversion feature both at issuance and when the inducement offer is accepted, whether or not it is currently convertible. The inducement offer must also deliver all of the consideration, in form and amount, that was issuable under the existing conversion terms. The ASU is effective for all entities for annual periods beginning after December 15, 2025, including interim periods within those years. Early adoption is permitted for entities that have adopted ASU 2020-06, and under prospective transition the amendments apply to settlements after the effective date, for example from January 1, 2026 for calendar-year entities. The amendments also extend induced conversion accounting to certain settlements involving cash conversion features. [induced conversion of convertible debt +4](https://www.grantthornton.com/insights/articles/audit/2024/snapshot/december/induced-conversion-of-convertible-debt)

#### Step 4: Exchanges and modifications (ASC 470-50)

**Scope.** ASC 470-50 applies to modifications and exchanges of debt that are not TDRs and not extinguishments by legal release or payment. It applies on a **creditor-by-creditor** basis, and an exchange or modification is evaluated against the debt immediately before the change.

**The 10% cash flow test.** The original and new debt instruments are **substantially different** if the present value of the cash flows under the new terms, **including amounts paid to the creditor less amounts received from the creditor as fees**, differs by at least 10% from the present value of the remaining cash flows under the original terms. The discount rate is the **effective interest rate of the original debt**. Specific rules apply to refine the calculation:

- For variable-rate debt, cash flows use the variable rate in effect at the date of the exchange or modification.
- For callable or puttable debt, cash flows are computed separately under each exercise assumption, and the assumption yielding the smallest change is used.
- Contingent payment terms are included based on the specific rules for contingencies resolved or unresolved at the test date.
- Changes that affect an embedded conversion option are considered in addition to the cash flow test, as described above.

**Accounting outcomes.**

| Outcome | Debt | Fees paid to or received from the creditor | Third-party costs |
| --- | --- | --- | --- |
| **Extinguishment** (substantially different) | Old debt derecognized. New debt recorded at fair value, which is also used to measure the gain or loss | Included in the gain or loss on extinguishment | Capitalized as costs of the new debt and amortized over its term using the effective interest method |
| **Modification** (not substantially different) | Debt continues at its carrying amount. A new effective yield is computed from the carrying amount (adjusted for fees) and the new cash flows | Deferred and amortized as an adjustment of interest expense over the remaining term | Expensed as incurred |

**Revolving and line-of-credit arrangements.** Special guidance compares the **borrowing capacity** under the old and new arrangement. If the new capacity is equal to or greater than the old capacity, unamortized fees and costs of the old arrangement continue to be deferred and are amortized over the term of the new arrangement. If capacity decreases, unamortized costs are written off in proportion to the decrease. Debt issuance costs of line-of-credit arrangements may be presented as an asset. [Inference: confirm SEC staff views and the current codification wording when applying to specific arrangements.]

```mermaid
flowchart TD
    A["Change to or settlement of a debt instrument"] --> B{"Paid, or legally released by the creditor or a court?"}
    B -->|Yes| C["ASC 405-20: extinguishment; gain or loss = net carrying amount minus reacquisition price"]
    B -->|No| D{"Exchange or modification of the existing debt?"}
    D -->|No| Z["No change in accounting"]
    D -->|Yes| E{"Debtor in financial difficulty and creditor grants a concession?"}
    E -->|Yes| F["ASC 470-60: troubled debt restructuring model for debtors"]
    E -->|No| G{"Convertible debt converted per original terms or induced?"}
    G -->|"Per original terms"| H["ASC 470-20: no gain or loss; carrying amount to equity"]
    G -->|"Induced conversion"| I["ASC 470-20: expense for fair value of the sweetener"]
    G -->|Neither| J{"10% cash flow test or substantive conversion option change?"}
    J -->|"Substantially different"| K["ASC 470-50: extinguish old debt, record new at fair value, recognise gain or loss"]
    J -->|"Not substantially different"| L["ASC 470-50: modification, new effective yield, no gain or loss"]
```

#### Classification, covenants, and refinancing (ASC 470-10)

- Long-term debt that is callable because of a covenant violation at the balance sheet date is classified as **current** unless the creditor has waived or lost the right to demand repayment for **more than one year** from the balance sheet date (or, for violations with a grace period, it is probable the violation will be cured within the grace period).
- Short-term obligations can be classified as non-current if the entity **intends** to refinance on a long-term basis and demonstrates the **ability**, through issuing long-term debt or equity after the balance sheet date and before the financial statements are issued, or through a qualifying financing agreement.
- Defaults, covenant waivers, and going concern considerations also trigger disclosure (including SEC Regulation S-X Rule 4-08(c)) and the going concern assessment in ASC 205-40.

---

### Visualizing the 10% Threshold

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 320" width="900" height="320" role="img" aria-label="Ten percent test spectrum (svg_diagram)">
<title>Ten Percent Test Spectrum (svg_diagram)</title>
<rect width="900" height="320" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Ten Percent Test Spectrum (svg_diagram)</text>
<rect x="60" y="100" width="234" height="70" fill="#fdecea" stroke="#b3261e" stroke-width="2" />
<rect x="294" y="100" width="312" height="70" fill="#e6f4ea" stroke="#1e7e34" stroke-width="2" />
<rect x="606" y="100" width="234" height="70" fill="#fdecea" stroke="#b3261e" stroke-width="2" />
<text x="177" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Extinguishment</text>
<text x="177" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PV change of 10% or more</text>
<text x="450" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Modification</text>
<text x="450" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PV change below 10%</text>
<text x="723" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Extinguishment</text>
<text x="723" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PV change of 10% or more</text>
<line x1="60" y1="190" x2="840" y2="190" stroke="#333333" stroke-width="2" />
<line x1="60" y1="184" x2="60" y2="196" stroke="#333333" stroke-width="2" />
<line x1="294" y1="184" x2="294" y2="196" stroke="#333333" stroke-width="2" />
<line x1="450" y1="184" x2="450" y2="196" stroke="#333333" stroke-width="2" />
<line x1="606" y1="184" x2="606" y2="196" stroke="#333333" stroke-width="2" />
<line x1="840" y1="184" x2="840" y2="196" stroke="#333333" stroke-width="2" />
<text x="60" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">-25%</text>
<text x="294" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">-10%</text>
<text x="450" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">0%</text>
<text x="606" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">+10%</text>
<text x="840" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">+25%</text>
<circle cx="404" cy="135" r="7" fill="#1a4fa0" />
<text x="404" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Example 1: -2.97%</text>
<text x="404" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(modification)</text>
<circle cx="160" cy="135" r="7" fill="#1a4fa0" />
<text x="160" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Example 3: -18.6%</text>
<text x="160" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(extinguishment)</text>
<text x="450" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Axis: PV of new cash flows (plus net fees paid) vs PV of remaining original cash flows, at the original effective rate</text>
</svg>

---

### Worked Examples

#### Example 1: Non-Substantial Modification Under IFRS 9 and US GAAP

**Example**

Entity M has a USD 10,000,000 bullet loan at 6% annual coupon, issued at par (EIR 6%), with 3 years remaining and no unamortized costs. It agrees with the lender to:

- Reduce the coupon to 5%.
- Extend maturity by one year (4 years remaining).
- Pay a USD 50,000 fee to the lender at the modification date.

Neither a financial difficulty concession nor a convertible feature exists, so the TDR and induced conversion models do not apply.

**Step 1: 10% test at the original EIR of 6%**

| Item | Amount |
| --- | --- |
| PV of remaining original cash flows | 10,000,000 |
| PV of new coupons (500,000 × 3.465106) | 1,732,553 |
| PV of new principal (10,000,000 × 0.792094) | 7,920,937 |
| PV of new cash flows | 9,653,490 |
| Plus fee paid to lender | 50,000 |
| **PV of new terms including fees** | **9,703,490** |
| Difference versus original | (296,510), or **-2.97%** |

The difference is below 10%, so both frameworks treat the change as a **modification** (absent qualitative factors under IFRS).

**Step 2: IFRS 9 accounting (B5.4.6)**

The carrying amount is recalculated at the PV of modified cash flows at the original EIR, with the difference in profit or loss. The fee adjusts the carrying amount and is amortized through a revised EIR.

| Entry | Debit | Credit |
| --- | --- | --- |
| Loan payable (old carrying amount) | 10,000,000 |  |
| Loan payable (modified, PV at 6%) |  | 9,653,490 |
| Gain on modification (profit or loss) |  | 346,510 |
| Loan payable (fee paid to lender reduces carrying amount) | 50,000 |  |
| Cash |  | 50,000 |

Resulting carrying amount is 9,603,490. The revised EIR that equates that amount to the new cash flows is about **6.15%**, so year-1 interest expense is about 590,600 against a 500,000 coupon.

**Step 3: US GAAP accounting (ASC 470-50, modification)**

No gain or loss is recognized. The lender fee is deferred and amortized as a yield adjustment.

| Entry | Debit | Credit |
| --- | --- | --- |
| Debt discount (contra-liability, lender fee) | 50,000 |  |
| Cash |  | 50,000 |

Resulting carrying amount is 9,950,000. The new effective yield is about **5.15%**, so year-1 interest expense is about 512,400 against a 500,000 coupon.

**Output**

| Metric | IFRS 9 | US GAAP |
| --- | --- | --- |
| Gain at modification date | 346,510 | 0 |
| Carrying amount after modification | 9,603,490 | 9,950,000 |
| New effective rate | about 6.15% | about 5.15% |
| Year-1 interest expense (approx.) | 590,600 | 512,400 |
| Total pre-tax income effect over loan life | Same cash flows, but IFRS front-loads a gain and recognizes higher later interest | Smoothed through the effective rate |

Totals over the life are approximately equal because both frameworks recognize the same total cash flows. The frameworks differ in timing. Rates and balances are approximations rounded for illustration.

#### Example 2: Extinguishment by Repayment at a Premium (US GAAP)

**Example**

Entity N repays USD 10,000,000 of term notes at 102% of face value, funded by new borrowings. Unamortized debt issuance costs on the old notes are USD 100,000.

$$\text{Net carrying amount} = 10{,}000{,}000 - 100{,}000 = 9{,}900{,}000$$



$$\text{Reacquisition price} = 10{,}000{,}000 \times 1.02 = 10{,}200{,}000$$



$$\text{Loss} = 9{,}900{,}000 - 10{,}200{,}000 = (300{,}000)$$

**Output**

| Entry | Debit | Credit |
| --- | --- | --- |
| Notes payable | 10,000,000 |  |
| Loss on extinguishment of debt (income from continuing operations) | 300,000 |  |
| Unamortized debt issuance costs |  | 100,000 |
| Cash |  | 10,200,000 |

The 200,000 call premium and any fees paid to the old creditor are financing cash outflows under ASU 2016-15, and the loss is a non-cash adjustment in the operating section of an indirect-method cash flow statement. Third-party costs of the new borrowings are capitalized against the new debt.

#### Example 3: Substantial Modification versus TDR

**Example**

Entity P has USD 10,000,000 of notes at 6% (carrying amount equals par, EIR 6%) with 3 years remaining. Under a restructuring, the coupon falls to 3% and maturity extends to 8 years from the modification date. Assume the market rate for comparable new debt is 7%.

**10% test at the original EIR**

| Item | Amount |
| --- | --- |
| PV of new coupons (300,000 × 6.209794) | 1,862,938 |
| PV of new principal (10,000,000 × 0.627412) | 6,274,124 |
| PV of new cash flows | 8,137,062 |
| Difference versus 10,000,000 | (1,862,938), or **-18.6%** |

The change is 10% or more, so the new terms are **substantially different**.

**Case A: Not in financial difficulty (extinguishment under IFRS 9 and ASC 470-50)**

New debt is recorded at fair value at the 7% market rate:

$$FV = 300{,}000 \times 5.971299 + 10{,}000{,}000 \times 0.582009 \approx 7{,}611{,}481$$

| Entry | Debit | Credit |
| --- | --- | --- |
| Old notes payable (carrying amount) | 10,000,000 |  |
| New notes payable at fair value |  | 7,611,481 |
| Gain on extinguishment |  | 2,388,519 |

Subsequent interest expense accrues at 7% on the initial carrying amount of 7,611,481, a higher expense than the 3% coupon, which accretes the discount.

**Case B: Debtor in financial difficulty, creditor concession (US GAAP TDR under ASC 470-60)**

Total future cash payments under the new terms are 300,000 × 8 + 10,000,000 = 12,400,000, which **exceeds** the carrying amount of 10,000,000, so the TDR model records **no gain**. The carrying amount stays at 10,000,000, and the new effective rate is **3.0%** (equal to the coupon because the carrying amount equals par).

**Output**

| Metric | Case A (extinguishment) | Case B (US GAAP TDR) |
| --- | --- | --- |
| Gain at restructuring | 2,388,519 | 0 |
| Carrying amount after | 7,611,481 | 10,000,000 |
| Year-1 interest expense (approx.) | 532,800 (7%) | 300,000 (3%) |

The contrast shows why the FASB project described below matters: eliminating the TDR model would move restructurings like Case B toward Case A, with an early gain followed by higher interest expense.

#### Example 4: Induced Conversion

**Example**

Entity Q has USD 10,000,000 of convertible notes (net carrying amount USD 9,850,000 after USD 150,000 of unamortized issuance costs) convertible at USD 10 per share, giving 1,000,000 shares. To induce prompt conversion for a 30-day window, Entity Q lowers the conversion price to USD 8, giving 1,250,000 shares. The share price on the acceptance date is USD 9, and the holder converts.

$$\text{Inducement expense} = (1{,}250{,}000 - 1{,}000{,}000) \times 9 = 2{,}250{,}000$$

**Output**

| Entry | Debit | Credit |
| --- | --- | --- |
| Convertible notes payable | 10,000,000 |  |
| Induced conversion expense | 2,250,000 |  |
| Unamortized debt issuance costs |  | 150,000 |
| Common stock and additional paid-in capital |  | 12,100,000 |

If the transaction instead failed the induced conversion criteria and were treated as an extinguishment, the loss would be 11,250,000 (fair value of all shares issued) less 9,850,000 (net carrying amount), or 1,400,000. The difference illustrates why classification matters and why ASU 2024-04 clarified the criteria. IAS 32 AG35 produces a similar expense for the fair value of the additional consideration.

#### Example 5: Debt-for-Equity Swap

**Example**

Entity R has a loan with a carrying amount of USD 5,000,000. The lender accepts 1,000,000 newly issued shares with a fair value of USD 3,800,000 in full settlement, and is not acting as an existing shareholder.

**Output**

| Entry | Debit | Credit |
| --- | --- | --- |
| Loan payable | 5,000,000 |  |
| Share capital and share premium (fair value of shares) |  | 3,800,000 |
| Gain on extinguishment of debt (profit or loss) |  | 1,200,000 |

IFRIC 19 and US GAAP (ASC 470-50 or ASC 470-60, depending on whether the restructuring is a TDR) reach the same arithmetic result here. If the shares' fair value cannot be reliably measured under IFRS, the fair value of the liability extinguished is used instead.

---

### Fees and Costs: Summary Comparison

| Situation | IFRS 9 | US GAAP (ASC 470-50) |
| --- | --- | --- |
| Extinguishment, fees paid to lender | In gain or loss | In gain or loss |
| Extinguishment, third-party costs | In gain or loss | Capitalized with the new debt |
| Modification, fees paid to lender | Adjust the carrying amount, amortized over the remaining term | Deferred and amortized as a yield adjustment |
| Modification, third-party costs | Adjust the carrying amount, amortized over the remaining term | Expensed as incurred |
| Modification, fees received from lender | Adjust the carrying amount | Included in yield adjustment |
| TDR, legal and other direct costs | Not applicable (no separate model) | Reduce the gain or are expensed, not capitalized |

---

### Related Accounting Effects

- **Hedges:** Extinguishment of a hedged liability ends the hedging relationship. For cash flow hedges, accumulated amounts in OCI are reclassified to earnings when the hedged forecast transactions are no longer expected to occur, and for fair value hedges, basis adjustments to the carrying amount are included in the gain or loss on extinguishment.
- **Embedded derivatives:** A modification can add, remove, or change features that require separate evaluation. For example, adding a conversion option indexed to the entity's own shares triggers equity classification analysis under ASC 815-40 or IAS 32.
- **Warrants issued with debt:** The effect of modifying equity-classified warrants issued with debt is accounted for under ASU 2021-04 in a way that follows the debt transaction (adjustment of carrying amount for a debt modification, or part of the loss for an extinguishment). [Inference: confirm the specific recognition pattern in the ASU for the facts.]
- **Benchmark rate reform:** IFRS 9 provides a practical expedient for changes required by interest rate benchmark reform. The US GAAP relief in ASC 848 expired at the end of 2024, so reference rate changes are now evaluated under normal modification guidance. [Inference: verify the current status for each jurisdiction and contract.]
- **Taxes:** Tax rules differ from book rules. A "significant modification" for US federal income tax purposes can be triggered by changes in yield beyond a specified threshold, and cancellation of debt income may be taxable or excludable (for example, for insolvent or bankrupt taxpayers) with attribute reduction. Book–tax differences produce deferred tax effects. [Inference: confirm tax rules with a tax specialist because thresholds and exclusions vary.]
- **Cash flows:** Under US GAAP, debt prepayment and extinguishment costs are financing outflows, and payments of accreted interest on zero-coupon debt split between operating (interest portion) and financing (principal portion). Debt-for-equity swaps are non-cash investing and financing disclosures. Under IFRS, changes in liabilities from financing activities, including non-cash changes, are reconciled under IAS 7.

---

### Recent and Pending Developments

**FASB project on debt modifications, exchanges, and TDRs.** On August 26, 2026, the FASB added a project to reconsider how borrowers account for debt modifications, exchanges, and troubled debt restructurings, and it is pursuing a tentative approach that would eliminate the current 10% cash flow test. Under that tentative approach, modifications and exchanges within ASC 470-50 that change the timing or amount of cash flows, or the fair value of an embedded conversion option, would be accounted for as extinguishments. The Board also tentatively decided to remove the debtor TDR model in ASC 470-60, to give non-public entities an election to initially measure qualifying new or modified debt at principal amount, and to expand disclosures. The effective date, transition, and scope details remain undecided, and current US GAAP stays unchanged until a standard is issued. [FASB adds project on accounting for changes in debt +3](https://www.rsmus.com/insights/financial-reporting/fasb-adds-project-accounting-changes-debt)

**Debt exchanges proposal.** The FASB's April 2025 proposed update would have required exchanges involving multiple creditors, repaid and reissued on market terms, to be accounted for as extinguishments without applying the 10% test. That separate debt exchanges project was previously exposed for comment and remains paused while the Board considers whether to fold it into the broader project. Entities should not apply the proposal until a final standard is issued. [rsmus](https://www.rsmus.com/insights/financial-reporting/fasb-adds-project-accounting-changes-debt)

**Induced conversions.** ASU 2024-04, described earlier, is effective for annual periods beginning after December 15, 2025, so it is now in effect for calendar-year entities in 2026.

**IFRS 9.** The 2024 amendments on electronic payments, described earlier, apply from annual periods beginning on or after 1 January 2026.

---

### Disclosures

| Area | Typical Content |
| --- | --- |
| Debt agreements | Terms, interest rates, maturities, collateral, covenants, and restrictions; future maturities schedule |
| Modifications and extinguishments | Description of the transaction, gain or loss recognized and its income statement line, treatment of fees and costs, and the basis for the modification-versus-extinguishment conclusion |
| TDRs (US GAAP) | Description of the restructuring, gain recognized, and amounts of future cash payments recognized as interest or carrying amount reductions |
| Covenant compliance and defaults | Nature of covenants, breaches, waivers obtained, and classification consequences (including S-X Rule 4-08(c) for SEC registrants) |
| Going concern | Conditions raising substantial doubt and management's plans, including refinancing or restructuring |
| IFRS financing reconciliation | Opening to closing reconciliation of financing liabilities with cash and non-cash changes (IAS 7) |
| Fair value | Fair value of debt and hierarchy level, and the inputs used to value new debt in an extinguishment |
| Supplier finance and settlement terms | Disclosures for arrangements that extend payment terms, where relevant to liquidity risk |

---

### IFRS and US GAAP Comparison

| Topic | IFRS 9 | US GAAP |
| --- | --- | --- |
| Extinguishment by payment or release | Discharge, cancellation, or expiry | Payment or legal release (ASC 405-20) |
| Threshold for exchange or modification | 10% test with net fees, plus qualitative factors | 10% cash flow test and conversion option considerations; no explicit qualitative factors |
| Non-substantial modification gain or loss | Immediate catch-up gain or loss at original EIR | No gain or loss; new effective yield |
| Costs and fees, modification | All costs and fees adjust the carrying amount | Lender fees deferred; third-party costs expensed |
| Costs and fees, extinguishment | All in gain or loss | Lender fees in gain or loss; third-party costs capitalized with new debt |
| Distressed restructurings | No separate TDR model; the 10% test and general guidance apply | ASC 470-60 TDR model; gain only if total undiscounted future payments are below the carrying amount |
| Debt-for-equity swaps | IFRIC 19; equity at fair value | ASC 470-50 or ASC 470-60 depending on TDR status |
| Convertible debt induced conversion | Expense for the fair value of additional consideration (IAS 32 AG35) | Expense for the fair value of the sweetener (ASC 470-20), with criteria clarified by ASU 2024-04 |
| In-substance defeasance | Not addressed as a distinct concept; derecognition requires discharge | Not an extinguishment without legal release |
| Covenant classification | Right to defer at the reporting date; covenants tested on or before the date matter | Violation requires current classification unless waiver exceeds one year or cure is probable |
| Settlement date for electronic payments | Policy option under 2024 amendments (effective 2026) | No equivalent standard |

---

### Forensic Accounting Perspective

#### Distortion patterns

| Pattern | Description | Why it matters |
| --- | --- | --- |
| Threshold engineering | Adjusting fees, rate, or maturity so that the 10% test just misses (or just clears) to avoid (or obtain) extinguishment accounting | Controls whether a gain or loss is recognized immediately |
| Sequenced amendments | A series of small modifications, each below 10%, that together are substantive | Avoids extinguishment accounting and may hide distress |
| Misclassified fees and costs | Shifting amounts between lender fees and third-party costs, or between expense and capitalization | Changes the amount recognized in gain or loss versus future yield |
| Distressed-exchange gains | Gains recognized on exchanges at a discount, sometimes funded by new debt on similar economics | Boosts earnings or covenant metrics without improving liquidity |
| Convertible debt classification | Characterizing a settlement as an induced conversion or an extinguishment to control expense | Affects the amount and presentation of expense |
| Related-party forgiveness | Booking forgiveness by a shareholder or affiliate as income rather than a capital contribution | Overstates earnings |
| Debt-for-equity swap valuation | Using favorable share values or related-party prices | Moves the gain or loss and equity |
| Covenant waiver timing | Obtaining waivers after the reporting date and classifying debt as non-current, or failing to disclose breaches | Hides liquidity risk and misclassifies liabilities |
| Off-balance-sheet defeasance or escrow | Asserting in-substance defeasance to remove debt | Understates leverage |
| Presentation of gains | Presenting extinguishment gains in operating income or hiding them in other income | Inflates operating performance |
| Period-end payment cut-off | Treating payments as settled when only initiated, in light of the IFRS electronic payment timing rules | Understates payables and misstates working capital |

Liability management exercises, such as exchange offers and amend-and-extend transactions in distressed credits, are a common setting where the modification-versus-extinguishment question is contested, and the FASB's active project reflects stakeholder concerns about outcomes that differ depending on whether the creditor is existing or new.

#### Red flags and procedures

| Red flag | Possible scheme | Forensic procedure |
| --- | --- | --- |
| Multiple amendments to a facility within a short period | Sequenced modifications | Obtain all amendments, compute the 10% test cumulatively and against original terms, and read board and lender correspondence |
| Computed test results clustering just below 10% | Threshold engineering | Recompute the test independently and review sensitivity to rates, fees, and the original EIR used |
| Gains on debt in an otherwise weak period, followed by higher interest expense | Front-loaded gains | Trace the new debt's fair value inputs, rate assumptions, and effective interest schedules |
| Fees reclassified between lender fees and third-party costs | Misclassification | Examine invoices, engagement letters, and who ultimately received the payment |
| Waivers dated after period end for covenants tested at period end | Classification manipulation | Test covenant calculations and waiver dates, and review subsequent events and lender communications |
| "Forgiveness" income from affiliates or shareholders | Related-party gain recognition | Identify the creditor's relationship and capacity, review shareholder agreements, and test equity versus income presentation |
| Debt-for-equity swap with share prices that differ sharply from quoted or recent transaction prices | Valuation bias | Reperform fair value, test against market data, and check for side agreements |
| Asserted defeasance without a legal release | Off-balance-sheet debt | Request the release documents and trust agreements |
| Large "other income" gains disclosed in aggregate | Hidden extinguishment gains | Disaggregate other income and trace to specific debt transactions |
| Settlement of payables right at period end through electronic channels | Cut-off manipulation | Compare payment initiation and bank settlement dates and test the policy applied |

#### 10% test screening script

The script below recomputes the 10% test from cash flow schedules and screens a portfolio of results for outcomes clustered just under the threshold. It is a screening aid, and results require review of contract terms, effective rates, and qualitative factors.

```python
def pv(cashflows, rate):
    """cashflows: list of (time_in_years, amount)."""
    return sum(amount / (1 + rate) ** t for t, amount in cashflows)


def ten_percent_test(original_cfs, new_cfs, original_eir, net_fees_paid=0.0):
    """Return (ratio, substantially_different).

    net_fees_paid: fees paid to the creditor minus fees received (positive = paid).
    """
    pv_original = pv(original_cfs, original_eir)
    pv_new = pv(new_cfs, original_eir) + net_fees_paid
    ratio = (pv_new - pv_original) / pv_original
    return ratio, abs(ratio) >= 0.10


def screen_portfolio(results, low=0.08, threshold=0.10):
    """results: list of (deal_id, ratio). Flags results just under the threshold."""
    flagged = [(d, r) for d, r in results if low <= abs(r) < threshold]
    share = len(flagged) / len(results) if results else 0.0
    return flagged, share


if __name__ == "__main__":
    original = [(1, 600_000), (2, 600_000), (3, 10_600_000)]
    modified = [(1, 500_000), (2, 500_000), (3, 500_000), (4, 10_500_000)]
    ratio, substantial = ten_percent_test(original, modified, 0.06, net_fees_paid=50_000)
    print(f"Change in PV: {ratio:.2%}; substantially different: {substantial}")

    sample = [("D1", -0.0297), ("D2", -0.0951), ("D3", -0.0982), ("D4", 0.0120), ("D5", -0.186)]
    flagged, share = screen_portfolio(sample)
    print("Just-under-threshold deals:", flagged, f"({share:.0%} of portfolio)")
```

Running the example reproduces the -2.97% result from Example 1. A cluster of deals with results between 8% and 10% merits review of how the assumptions were set.

```mermaid
flowchart TD
    A["Obtain debt agreements, all amendments, and lender correspondence"] --> B["Map each change to the debt: modification, exchange, TDR, or settlement"]
    B --> C["Recompute the 10% test, including cumulative effects of sequenced amendments"]
    C --> D{"Outcome consistent with management's accounting?"}
    D -->|No| E["Challenge classification; quantify gain or loss and yield effects"]
    D -->|Yes| F["Test treatment of fees and third-party costs by payee"]
    E --> F
    F --> G["Verify fair value of new debt, equity issued, and related-party terms"]
    G --> H["Test covenant compliance, waiver dates, and current versus non-current classification"]
    H --> I["Review presentation of gains and cash flow classification"]
    I --> J["Document findings and quantify potential misstatement"]
```

**Documentation checklist for a debt modification or extinguishment assessment:**

- Executed amendments, term sheets, lender correspondence, and the sequence of all changes since original issuance.
- Original effective interest rate, carrying amount, unamortized costs, and the remaining cash flows.
- Financial difficulty and concession analysis for TDR evaluation (US GAAP).
- The 10% test calculation, qualitative factors considered (IFRS), and conversion option analysis.
- Fair value of new debt, equity instruments, or other consideration, with inputs and valuation approach.
- Payee analysis for all fees and costs, with supporting invoices.
- Journal entries, new effective interest schedules, and presentation and cash flow classification.
- Covenant calculations, waivers, classification conclusions, and going concern assessment.
- Hedge relationships, embedded derivatives, and warrants affected.

---

### Common Pitfalls

- Applying the 10% test to the wrong baseline, such as the contractual principal instead of the PV of remaining cash flows, or using the new market rate instead of the original effective rate as the discount rate.
- Omitting fees from the test, or including fees received from the creditor with the wrong sign.
- Treating a TDR as an ordinary modification, or the reverse, without a documented financial difficulty and concession analysis.
- Capitalizing third-party costs on a non-substantial modification under US GAAP, where they are expensed.
- Applying the US GAAP "no gain or loss" outcome for non-substantial modifications in IFRS financial statements, where a catch-up adjustment applies.
- Ignoring qualitative factors under IFRS, such as a change from fixed to floating rate or the addition of a conversion feature.
- Ignoring that modifications are evaluated against the debt immediately before the change, and failing to consider sequenced changes together when the substance is a single restructuring.
- Treating in-substance defeasance or a funded escrow as an extinguishment under US GAAP.
- Misapplying induced conversion accounting without checking that the changed terms were temporary, that the original consideration was preserved, and that a substantive conversion feature existed.
- Not reclassifying debt as current when a covenant is breached at the balance sheet date and no qualifying waiver exists.
- Recording forgiveness by a shareholder as income when the creditor acts in its capacity as owner.
- Relying on proposed or tentative FASB guidance before it is issued as a final standard.

---

**Conclusion**

Debt modification and extinguishment accounting turns on whether the original obligation has been settled, legally released, or replaced by a substantially different instrument, and on how fees, costs, and fair value are reflected. IFRS 9 and US GAAP use a similar 10% cash flow threshold but differ on the treatment of non-substantial modifications, the role of qualitative factors, fee and cost handling, and the debtor TDR model. Current US GAAP remains unchanged while the FASB considers removing the 10% test and the TDR model, and recent standards, including the IFRS 9 electronic payment amendments and ASU 2024-04, are now in effect for 2026 reporting. Forensic work concentrates on threshold engineering, sequenced amendments, fee classification, valuation of new debt and equity, covenant and waiver timing, and the presentation of resulting gains and losses.

**Related Topics**

- Effective interest method and amortized cost measurement
- Debt issuance costs and discounts (ASC 835-30)
- Convertible debt, compound instruments, and equity classification (IAS 32, ASC 470-20, ASC 815-40)
- Troubled debt restructurings from the creditor's perspective and credit loss accounting
- Going concern evaluation and covenant compliance
- Fair value measurement of debt and Level 3 inputs
- Hedge accounting discontinuation upon extinguishment of hedged debt
- Debt-for-equity swaps and related-party financing
- Cash flow statement classification for debt transactions
- Supplier finance arrangements and settlement-date accounting
- Cancellation of debt income and tax effects of restructurings
- Financial statement fraud involving debt covenants, liability management, and off-balance-sheet financing