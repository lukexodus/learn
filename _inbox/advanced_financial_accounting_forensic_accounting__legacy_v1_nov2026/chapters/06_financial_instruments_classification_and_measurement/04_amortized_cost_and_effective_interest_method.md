## Amortized Cost and Effective Interest Method


### Purpose and Conceptual Framework

Amortised cost is the measurement basis IFRS 9 *Financial Instruments* uses for financial assets held in a hold-to-collect business model whose cash flows are solely payments of principal and interest (SPPI), and for most financial liabilities. The **effective interest method** is the technique that calculates amortised cost and allocates interest revenue or interest expense over the instrument's expected life.

The method produces a **constant periodic yield on the carrying amount**. It spreads the following over the instrument's life rather than recognising them at the start or end:

- premiums and discounts to the maturity amount;
- fees paid or received that are integral to the instrument;
- directly attributable transaction costs.

| Where amortised cost applies | Reference | Comment |
| --- | --- | --- |
| Financial assets meeting the hold-to-collect business model and SPPI conditions | IFRS 9.4.1.2 | Interest revenue by the effective interest method, with impairment under the expected credit loss (ECL) model |
| Debt assets at fair value through other comprehensive income (FVOCI) | IFRS 9.4.1.2A, 5.7.10 | Interest revenue, ECL and foreign exchange are computed as if the asset were at amortised cost. Only the fair value difference goes to OCI |
| Financial liabilities, other than those at fair value through profit or loss (FVTPL) and certain exceptions | IFRS 9.4.2.1 | Interest expense by the effective interest method |
| Hedge accounting adjustments to amortised cost items | IFRS 9.6.5.10 | Amortisation of fair value hedge adjustments uses a revised effective interest rate |

**Key Points**

- **Amortised cost** equals the initial amount, minus principal repayments, plus or minus cumulative amortisation of any difference between the initial and maturity amounts (using the effective interest method), adjusted for any loss allowance for assets.
- The **effective interest rate (EIR)** is the rate that exactly discounts estimated future cash payments or receipts over the expected life to the gross carrying amount of an asset, or to the amortised cost of a liability.
- Interest revenue on most assets is the EIR applied to the **gross carrying amount**. For credit-impaired assets it is applied to **amortised cost** (net of the loss allowance).
- The EIR is **fixed at initial recognition** for fixed-rate instruments. Changes in estimated cash flows are handled by a cumulative catch-up adjustment, not by changing the rate.
- Paragraph references follow IFRS 9 and the related Application Guidance as understood at the time of writing. Verify them against the version effective for the reporting period and any local endorsement. Application to specific contracts may vary with facts and jurisdiction.

### Core Definitions

| Term | Meaning (paraphrased from IFRS 9 Appendix A) |
| --- | --- |
| **Amortised cost** | The initial measurement amount, minus principal repayments, plus or minus cumulative amortisation using the effective interest method of any difference between the initial amount and the maturity amount, and for assets, adjusted for any loss allowance |
| **Gross carrying amount** | The amortised cost of a financial asset *before* adjusting for any loss allowance |
| **Effective interest method** | The method of calculating the amortised cost of a financial asset or liability and of allocating and recognising interest revenue or expense over the relevant period |
| **Effective interest rate** | The rate that exactly discounts estimated future cash payments or receipts through the expected life to the gross carrying amount (asset) or amortised cost (liability). Expected credit losses are not considered, except for credit-adjusted rates |
| **Credit-adjusted effective interest rate** | The rate that discounts estimated future cash flows (including expected credit losses) to the amortised cost of a purchased or originated credit-impaired asset |
| **Purchased or originated credit-impaired (POCI) asset** | An asset that is credit-impaired on initial recognition |
| **Credit-impaired asset** | An asset for which one or more events with a detrimental impact on estimated future cash flows have occurred (for example, significant financial difficulty of the issuer or a breach of contract such as default or past-due status) |
| **Transaction costs** | Incremental costs directly attributable to the acquisition, issue or disposal of a financial asset or liability (IFRS 9.B5.4.8) |
| **Loss allowance** | The allowance for expected credit losses on assets measured at amortised cost |
| **Write-off** | Direct reduction of the gross carrying amount when there are no reasonable expectations of recovering all or part of the asset |

**Stage refresher.** Under the ECL model, **Stage 1** assets carry a 12-month ECL allowance, **Stage 2** assets (significant increase in credit risk) carry lifetime ECL, and **Stage 3** assets (credit-impaired) carry lifetime ECL and a different interest revenue basis.

The central equations are:

$$\text{GCA}_0 = \sum_{t=1}^{n}\frac{CF_t}{(1+r)^t}$$



$$\text{GCA}_t = \text{GCA}_{t-1}\times(1+r) - CF_t$$

Here $\text{GCA}_0$ is the initial gross carrying amount (fair value adjusted for fees and transaction costs), $r$ is the EIR, $CF_t$ is the estimated cash flow at time $t$ (positive for receipts by the lender), and $n$ is the expected life. Interest revenue in period $t$ is $r \times \text{GCA}_{t-1}$.

### Process Overview

```mermaid
flowchart TD
    A["Initial recognition"] --> B["Measure at fair value"]
    B --> C["Add or deduct directly attributable transaction costs and integral fees"]
    C --> D["Estimate cash flows over expected life, including prepayment and extension options, excluding ECL"]
    D --> E["Solve for EIR: PV of estimated cash flows equals initial carrying amount"]
    E --> F["Each period: interest = EIR x opening carrying amount"]
    F --> G["Closing = opening + interest - cash received or paid"]
    G --> H{"Estimates of cash flows revised?"}
    H -- "Fixed-rate: yes" --> I["Recompute carrying amount at original EIR; catch-up to profit or loss"]
    H -- "Floating-rate: market rate reset" --> J["Re-estimate cash flows; EIR changes prospectively"]
    H -- "No" --> F
    I --> F
    J --> F
```

### Initial Measurement: The Starting Amount

#### General Rule (IFRS 9.5.1.1)

At initial recognition, an entity measures a financial asset or liability that is **not** at FVTPL at its **fair value plus or minus transaction costs** that are directly attributable to its acquisition or issue. For FVTPL items, transaction costs are expensed as incurred.

#### Trade Receivables (IFRS 9.5.1.3)

Trade receivables with no significant financing component, as determined under IFRS 15, are measured at their **transaction price**. A practical expedient lets an entity ignore a financing component if the period between transfer of goods or services and payment is expected to be one year or less (IFRS 15.63). Receivables with a significant financing component are discounted and accrete through the effective interest method.

#### Day-One Differences (IFRS 9.5.1.1A, 5.1.2A)

If the fair value at initial recognition differs from the transaction price:

- If fair value is evidenced by a **Level 1 quoted price** or a valuation technique that uses **only observable market data**, the difference is recognised as a gain or loss.
- Otherwise, the difference is **deferred** and recognised only to the extent it arises from a change in a factor (including time) that market participants would consider in pricing.

Below-market loans are a common case. When the stated rate is below market, the initial fair value is the present value of the contractual cash flows at a market rate, and the difference is accounted for according to its substance.

**Example**

An entity lends CU 100,000 to an unrelated employee, interest-free, repayable in a single payment in 2 years. The market rate for a comparable loan is 8%.

**Output**

$$FV_0 = \frac{100{,}000}{1.08^{2}} = \text{CU } 85{,}734$$

| Date | Entry | Debit (CU) | Credit (CU) |
| --- | --- | --- | --- |
| Inception | Loan receivable (amortised cost) | 85,734 |  |
|  | Prepaid employee benefit (day-one difference) | 14,266 |  |
|  | Cash |  | 100,000 |

| Year | Opening (CU) | Interest at 8% (CU) | Closing (CU) |
| --- | --- | --- | --- |
| 1 | 85,734 | 6,859 | 92,593 |
| 2 | 92,593 | 7,407 | 100,000 |

The CU 14,266 is accounted for according to the nature of the relationship. For an employee loan it is typically a prepaid employee benefit, expensed over the loan term. A loan to a subsidiary in the lender's separate financial statements increases the investment in the subsidiary, and a loan to a shareholder acting as a shareholder is typically treated as a distribution. [Inference] The entity's policy and the facts determine the entry, so confirm the substance before posting.

### Components of the EIR: Fees, Costs, Premiums and Discounts

#### What Enters the Calculation

The EIR calculation includes **all fees and points paid or received** between the contracting parties that are an integral part of the EIR, **transaction costs**, and **all other premiums or discounts** (IFRS 9 Appendix A and B5.4.1–B5.4.3).

#### Fees: Integral versus Not Integral

| Treatment | Examples (IFRS 9.B5.4.1–B5.4.3) |
| --- | --- |
| **Integral to the EIR** (spread over the expected life) | Origination fees received for activities such as evaluating the borrower's financial condition, evaluating guarantees or collateral, negotiating terms, preparing and processing documents, and closing the transaction |
|  | Commitment fees received to originate a loan, when the commitment is not at FVTPL and it is probable that a specific lending arrangement will be entered into (the fee is deferred and included in the EIR when the loan is drawn) |
|  | Origination fees paid on issuing financial liabilities measured at amortised cost |
| **Not integral** (accounted for under IFRS 15 or other relevant Standards) | Fees for servicing a loan |
|  | Commitment fees where it is unlikely that a specific lending arrangement will be entered into |
|  | Loan syndication fees received by an arranger that retains no part of the loan package, or retains a part at the same EIR for comparable risk |

If a commitment expires without the loan being made, the fee is recognised as revenue on expiry (IFRS 9.B5.4.2).

#### Transaction Costs (IFRS 9.B5.4.8)

| Included | Excluded |
| --- | --- |
| Fees and commissions paid to agents (including employees acting as selling agents), advisers, brokers and dealers | Debt premiums or discounts |
| Levies by regulatory agencies and securities exchanges | Financing costs |
| Transfer taxes and duties | Internal administrative or holding costs |

Costs qualify only if they are **incremental**: they would not have been incurred had the entity not acquired, issued or disposed of the instrument. [Inference] Allocating part of a salaried employee's compensation, or of branch overheads, typically fails this test, and entities generally require clear evidence that the cost is directly linked to an individual instrument or a homogeneous portfolio.

#### Estimating Cash Flows and Expected Life

- The entity estimates cash flows considering **all contractual terms** (prepayment, extension, call and similar options) but **not** future credit losses, except when calculating the credit-adjusted EIR for POCI assets.
- Cash flows and expected life are presumed to be **reliably estimable**. In rare cases where they are not, the entity uses the **contractual cash flows over the full contractual term**.
- If fees, premiums or discounts relate to a **shorter period**, for example a variable-rate instrument where a fee reflects market spread changes up to the next repricing date, that shorter period is the amortisation period (IFRS 9.B5.4.4).

### Computing the EIR and Amortised Cost Schedules

#### Solving for the EIR

For level or irregular cash flows the EIR is a solution of an internal rate of return equation. Practical tools include:

- Spreadsheet functions: `RATE` (level payments), `IRR` (periodic cash flows) and `XIRR` (dated cash flows).
- Numerical methods such as bisection or Newton-Raphson.

The following Python sketch illustrates the calculation. The first element of `cfs` is the negative initial outlay.

```python
def pv(rate, cfs):
    return sum(cf / (1 + rate) ** t for t, cf in enumerate(cfs))

def eir(cfs, lo=-0.5, hi=1.0, tol=1e-12):
    # Bisection: pv() is decreasing in rate when later cash flows are positive
    for _ in range(200):
        mid = (lo + hi) / 2
        if pv(mid, cfs) > 0:
            lo = mid
        else:
            hi = mid
        if hi - lo < tol:
            break
    return (lo + hi) / 2

def schedule(initial, future_cfs, rate):
    carrying, rows = initial, []
    for t, cf in enumerate(future_cfs, start=1):
        interest = carrying * rate
        closing = carrying + interest - cf
        rows.append((t, round(carrying), round(interest), cf, round(closing)))
        carrying = closing
    return rows

r = eir([-947514, 50000, 50000, 1050000])   # approximately 0.07
```

Run with the bond data from Worked Example 1, this returns a rate of about 7.00% and reproduces the schedule below, apart from rounding.

#### Worked Example 1: Bond Purchased at a Discount

**Example**

An entity buys a 3-year bond with a face value of CU 1,000,000 and a 5% annual coupon paid in arrears. It pays CU 940,000 plus transaction costs of CU 7,514, so the initial carrying amount is CU 947,514. The bond is in a hold-to-collect business model, passes the SPPI test, and is measured at amortised cost. The EIR is 7.00%.

**Output**

Check of the EIR:

$$\frac{50{,}000}{1.07}+\frac{50{,}000}{1.07^2}+\frac{1{,}050{,}000}{1.07^3} \approx 947{,}514$$

| Year | Opening (CU) | Interest at 7% (CU) | Coupon received (CU) | Closing before principal (CU) |
| --- | --- | --- | --- | --- |
| 1 | 947,514 | 66,326 | (50,000) | 963,840 |
| 2 | 963,840 | 67,469 | (50,000) | 981,309 |
| 3 | 981,309 | 68,691 | (50,000) | 1,000,000 |

The Year 3 interest includes a CU 1 rounding adjustment so the asset reaches CU 1,000,000. Principal of CU 1,000,000 is then received. Total interest revenue is CU 202,486, which equals CU 150,000 of coupons plus the CU 52,486 discount (including transaction costs) accreted over the life.

| Date | Entry | Debit (CU) | Credit (CU) |
| --- | --- | --- | --- |
| Acquisition | Financial asset (amortised cost) | 947,514 |  |
|  | Cash |  | 947,514 |
| End of Year 1 | Cash | 50,000 |  |
|  | Financial asset | 16,326 |  |
|  | Interest revenue |  | 66,326 |

If a 12-month ECL allowance of CU 2,400 is recognised at the end of Year 1, the entry is Dr Impairment loss 2,400; Cr Loss allowance 2,400. Interest revenue for Year 2 is still calculated on the **gross** carrying amount of CU 963,840.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 330" width="100%" role="img" aria-label="Carrying amount accretes towards face value under the effective interest method (svg_diagram)">
<title>Carrying Amount Accretion of a Discount Bond (svg_diagram)</title>
<rect x="0" y="0" width="700" height="330" fill="#ffffff" />
<text x="350" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Carrying Amount Accretion of a Discount Bond (svg_diagram)</text>
<line x1="60" y1="60" x2="660" y2="60" stroke="#c62828" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="655" y="52" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#b71c1c">Face value CU 1,000,000</text>
<line x1="60" y1="260" x2="660" y2="260" stroke="#37474f" stroke-width="1.5" />
<rect x="100" y="235" width="80" height="25" fill="#bbdefb" stroke="#1565c0" stroke-width="1.5" />
<rect x="240" y="181" width="80" height="79" fill="#bbdefb" stroke="#1565c0" stroke-width="1.5" />
<rect x="380" y="122" width="80" height="138" fill="#bbdefb" stroke="#1565c0" stroke-width="1.5" />
<rect x="520" y="60" width="80" height="200" fill="#c8e6c9" stroke="#2e7d32" stroke-width="1.5" />
<text x="140" y="227" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">947,514</text>
<text x="280" y="173" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">963,840</text>
<text x="420" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">981,309</text>
<text x="560" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">1,000,000</text>
<text x="140" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Initial</text>
<text x="280" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">End Year 1</text>
<text x="420" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">End Year 2</text>
<text x="560" y="280" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">End Year 3</text>
<text x="350" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="11.5" fill="#455a64">Vertical axis truncated at CU 940,000 for legibility; carrying amounts shown before principal receipt</text>
</svg>

#### Effective Interest Method versus Straight-Line Amortisation

Straight-line amortisation of the same discount does not produce a constant yield and is not permitted as a substitute, apart from immaterial differences.

| Year | EIR interest (CU) | Straight-line interest (CU) | Difference (CU) |
| --- | --- | --- | --- |
| 1 | 66,326 | 67,495 | +1,169 |
| 2 | 67,469 | 67,495 | +26 |
| 3 | 68,691 | 67,496 | (1,195) |

Straight-line accretion front-loads revenue for a discount instrument, and the distortion grows with the size of the discount, the term and the number of upfront fees.

#### Worked Example 2: Loan with Origination Fee and Direct Costs

**Example**

A lender advances a 2-year loan with a principal of CU 1,000,000 and a 6% annual coupon in arrears, with principal repaid at maturity. The lender charges a 2% origination fee (CU 20,000), integral to the loan, and incurs CU 5,000 of incremental direct costs. The initial carrying amount is $1{,}000{,}000 - 20{,}000 + 5{,}000 = \text{CU } 985{,}000$.

**Output**

The EIR solves

$$\frac{60{,}000}{1+r}+\frac{1{,}060{,}000}{(1+r)^2}=985{,}000,$$

giving $r \approx 6.8276\%$.

| Year | Opening (CU) | Interest at 6.8276% (CU) | Coupon received (CU) | Closing before principal (CU) |
| --- | --- | --- | --- | --- |
| 1 | 985,000 | 67,252 | (60,000) | 992,252 |
| 2 | 992,252 | 67,748 | (60,000) | 1,000,000 |

The Year 2 interest includes a CU 1 rounding adjustment. Total interest of CU 135,000 equals coupons of CU 120,000 plus the net fee of CU 15,000 recognised over the loan's life.

| Date | Entry | Debit (CU) | Credit (CU) |
| --- | --- | --- | --- |
| Advance | Loan receivable | 985,000 |  |
|  | Cash (CU 980,000 advanced net of fee, plus CU 5,000 costs paid) |  | 985,000 |
| End of Year 1 | Cash | 60,000 |  |
|  | Loan receivable | 7,252 |  |
|  | Interest revenue |  | 67,252 |

#### Worked Example 3: Financial Liability with Issue Costs

**Example**

An entity issues a 3-year bond with a face value of CU 1,000,000 and a 4% annual coupon for CU 960,000, and pays issue costs of CU 13,461. The initial carrying amount is $960{,}000 - 13{,}461 = \text{CU } 946{,}539$, and the EIR is 6.00%.

**Output**

| Year | Opening (CU) | Interest expense at 6% (CU) | Coupon paid (CU) | Closing before repayment (CU) |
| --- | --- | --- | --- | --- |
| 1 | 946,539 | 56,792 | (40,000) | 963,331 |
| 2 | 963,331 | 57,800 | (40,000) | 981,131 |
| 3 | 981,131 | 58,869 | (40,000) | 1,000,000 |

Year 3 includes a CU 1 rounding adjustment. Total interest expense is CU 173,461, which equals CU 120,000 of coupons plus the CU 53,461 of discount and issue costs. Unlike a fee received by a lender, issue costs increase the effective cost of borrowing.

#### Instruments with Non-Level Cash Flows

| Instrument feature | EIR treatment |
| --- | --- |
| **Zero-coupon note** | The whole return arises from discount accretion. Interest is EIR times opening carrying amount, with no cash coupon |
| **Step-up coupons** (for example, 4%, 5%, 6% over three years at par) | A single EIR is applied over the life. For that profile it is approximately 4.97%, so early-year interest revenue exceeds the cash coupon and the asset accretes upward before declining |
| **Floating-rate** | Cash flows are re-estimated as market rates reset, which changes the EIR prospectively (IFRS 9.B5.4.5). If initially recognised at an amount equal to principal, re-estimation normally does not significantly change the carrying amount |
| **Payment-in-kind (PIK) interest** | Interest accrues to the carrying amount at the EIR, and the cash payment is deferred |
| **Prepayable instruments** | The expected life and cash flows reflect the entity's estimate of prepayments |
| **Instruments with fees at inception that relate to a shorter period** | The relevant fee is amortised over that shorter period |

### Subsequent Measurement of Financial Assets

#### Interest Revenue Basis (IFRS 9.5.4.1–5.4.2)

```mermaid
flowchart TD
    A["Asset at amortised cost or FVOCI debt"] --> B{"Purchased or originated credit-impaired?"}
    B -- "Yes" --> C["Credit-adjusted EIR applied to amortised cost, net of loss allowance"]
    B -- "No" --> D{"Credit-impaired at reporting date, Stage 3?"}
    D -- "Yes" --> E["Original EIR applied to amortised cost, net of loss allowance"]
    D -- "No" --> F["Original EIR applied to gross carrying amount"]
    E --> G{"No longer credit-impaired?"}
    G -- "Yes" --> F
    G -- "No" --> E
```

| Asset population | Rate | Base for interest revenue |
| --- | --- | --- |
| Stage 1 and Stage 2 | Original EIR | Gross carrying amount |
| Stage 3 (credit-impaired after initial recognition) | Original EIR | Amortised cost (gross carrying amount less loss allowance) |
| POCI | Credit-adjusted EIR | Amortised cost from initial recognition |
| Stage 3 asset that later cures | Original EIR | Reverts to gross carrying amount once it is no longer credit-impaired (IFRS 9.5.4.2) |

The loss allowance is an **ECL** measure, which is the probability-weighted present value of expected credit shortfalls.

#### Worked Example 4: Stage 3 Interest Revenue

**Example**

A loan has a gross carrying amount of CU 1,000,000 at the start of the year and a loss allowance of CU 300,000 because it is credit-impaired (Stage 3). The EIR is 8%.

**Output**

| Basis | Computation | Interest revenue (CU) |
| --- | --- | --- |
| Gross basis (incorrect for Stage 3) | $0.08 \times 1{,}000{,}000$ | 80,000 |
| Amortised cost basis (required for Stage 3) | $0.08 \times (1{,}000{,}000 - 300{,}000)$ | **56,000** |
| Difference |  | 24,000 |

Contractual interest of CU 80,000 may still accrue legally. One illustrative presentation is Dr Loan (gross) 80,000; Cr Interest revenue 56,000; Cr Loan loss allowance 24,000. The CU 24,000 is not recognised as revenue. [Inference] IFRS 9 does not prescribe the journal mechanics for the difference, and practice varies between entities. It is typically presented consistently with the IFRS 7 reconciliation requirements.

#### Worked Example 5: Purchased or Originated Credit-Impaired (POCI) Asset

**Example**

An entity buys a deeply distressed loan for CU 600,000. At purchase it expects to receive CU 300,000 at the end of Year 1 and CU 450,000 at the end of Year 2. No loss allowance is recognised at initial recognition, because the expected losses are reflected in the credit-adjusted EIR.

**Output**

The credit-adjusted EIR solves

$$\frac{300{,}000}{1+r}+\frac{450{,}000}{(1+r)^2}=600{,}000,$$

giving $r \approx 15.1388\%$.

| Year | Opening amortised cost (CU) | Interest at 15.1388% (CU) | Cash received (CU) | Closing (CU) |
| --- | --- | --- | --- | --- |
| 1 | 600,000 | 90,833 | (300,000) | 390,833 |

Assume that at the end of Year 1 the expected Year 2 receipt falls to CU 400,000 from CU 450,000. The amortised cost is reset to the present value of the revised cash flows at the original credit-adjusted EIR:

$$\frac{400{,}000}{1.151388} \approx \text{CU } 347{,}407$$

| Item | Amount (CU) |
| --- | --- |
| Gross carrying amount | 390,833 |
| Revised present value of expected cash flows | 347,407 |
| Loss allowance and impairment loss to profit or loss | 43,426 |

| Date | Entry | Debit (CU) | Credit (CU) |
| --- | --- | --- | --- |
| End of Year 1 | Impairment loss | 43,426 |  |
|  | Loss allowance |  | 43,426 |

Interest revenue for Year 2 is $0.151388 \times 347{,}407 = \text{CU } 52{,}593$, so the closing amount before receipt is CU 400,000. If the expected cash flows improve, the favourable change is recognised as an impairment gain. [Inference] Favourable changes are recognised in profit or loss as an impairment gain and do not alter the credit-adjusted EIR.

### Changes in Estimates, Floating Rates and Modifications

#### Revised Cash Flow Estimates (IFRS 9.B5.4.6)

For fixed-rate instruments, if an entity revises its estimates of payments or receipts (excluding changes in ECL), it recalculates the gross carrying amount (or amortised cost of a liability) as the **present value of the revised estimated cash flows discounted at the original EIR**. The adjustment is recognised in profit or loss as income or expense. This applies to both assets and liabilities. The equivalent adjustment for changes in ECL on non-POCI assets is made through the loss allowance, not through this paragraph.

**Example**

Using the discount bond from Worked Example 1, at the end of Year 1 (after the coupon) the carrying amount is CU 963,840. The entity now expects the issuer to exercise a prepayment option at face value at the end of Year 2, when the remaining cash flow is CU 1,050,000 (the final coupon plus CU 1,000,000 of principal). The option is consistent with SPPI.

**Output**

$$\text{Revised carrying amount} = \frac{1{,}050{,}000}{1.07} = \text{CU } 981{,}308$$

| Item | Amount (CU) |
| --- | --- |
| Revised carrying amount | 981,308 |
| Carrying amount before revision | 963,840 |
| Catch-up adjustment to profit or loss (gain) | 17,468 |

| Account | Debit (CU) | Credit (CU) |
| --- | --- | --- |
| Financial asset | 17,468 |  |
| Profit or loss (catch-up adjustment) |  | 17,468 |

Year 2 interest is $0.07 \times 981{,}308 = \text{CU } 68{,}692$, which brings the closing amount to CU 1,050,000, equal to the expected receipt. The EIR remains 7.00%.

#### Floating-Rate Instruments (IFRS 9.B5.4.5)

Periodic re-estimation of cash flows to reflect changes in market rates **changes the EIR prospectively**, and no catch-up adjustment arises. If a floating-rate asset is recognised initially at an amount equal to principal, re-estimating the future interest payments normally has no significant effect on the carrying amount.

#### Modification of a Financial Asset That Is Not Derecognised (IFRS 9.5.4.3)

When contractual cash flows are renegotiated or modified and the asset is not derecognised, the entity recalculates the gross carrying amount as the **present value of the modified contractual cash flows discounted at the original EIR** (or credit-adjusted EIR for POCI assets, or the revised rate for certain hedges). The **modification gain or loss** goes to profit or loss. Costs or fees incurred adjust the carrying amount and are amortised over the remaining term.

Whether a modification results in derecognition is judgmental. [Inference] IFRS 9 gives no detailed quantitative test for assets, and practice considers qualitative factors such as a change of counterparty or currency, whether the new terms fail SPPI, and the magnitude of commercial change, so entities should document a consistent policy.

**Example**

A loan has a gross carrying amount of CU 1,000,000, a 6% coupon, an EIR of 6%, and 3 years remaining with principal at maturity. After financial difficulty, the coupon is reduced to 3% for the remaining term, with principal unchanged, and the asset is not derecognised.

**Output**

$$PV = 30{,}000 \times 2.673012 + 1{,}000{,}000 \times 0.839619 \approx \text{CU } 919{,}809$$

| Item | Amount (CU) |
| --- | --- |
| Gross carrying amount before modification | 1,000,000 |
| Present value of modified cash flows at original EIR of 6% | 919,809 |
| Modification loss to profit or loss | 80,191 |

| Account | Debit (CU) | Credit (CU) |
| --- | --- | --- |
| Profit or loss (modification loss) | 80,191 |  |
| Loan receivable (gross carrying amount) |  | 80,191 |

Interest revenue in the next year, on a gross basis, is $0.06 \times 919{,}809 = \text{CU } 55{,}189$, against a cash coupon of CU 30,000, so the carrying amount accretes back toward CU 1,000,000. IFRS 7 requires disclosure of the amortised cost before modification and the net modification gain or loss for assets modified while the loss allowance was at lifetime ECL.

#### Modification and Exchange of Financial Liabilities (IFRS 9.3.3.2, B3.3.6)

An exchange or modification of debt with **substantially different terms** is accounted for as an extinguishment of the original liability and recognition of a new one. Terms are substantially different if the present value of the cash flows under the new terms, **discounted at the original EIR** and including any fees paid net of fees received, differs by **at least 10 per cent** from the present value of the remaining cash flows of the original liability (the "10 per cent test"). A qualitative assessment may also be required. [Inference] The 10 per cent test is a quantitative threshold and does not by itself rule out a qualitative conclusion that terms are substantially different.

| Outcome | Treatment |
| --- | --- |
| Substantially different | Derecognise the old liability and recognise the new liability at fair value. The difference, together with any unamortised costs and fees, goes to profit or loss |
| Not substantially different | The liability is not derecognised. The carrying amount is adjusted to the present value of modified cash flows at the original EIR, with the gain or loss in profit or loss (IFRS 9.B5.4.6; IFRS 9 Basis for Conclusions BC4.252), and costs or fees adjust the carrying amount and are amortised over the remaining term |

**Example**

A borrower has a liability with a carrying amount of CU 1,000,000, a 5% coupon, an EIR of 5% and 3 years remaining. Two alternative modifications are tested.

**Output**

| Case | New coupon | PV of new cash flows at 5% (CU) | Difference from CU 1,000,000 | Conclusion |
| --- | --- | --- | --- | --- |
| A | 2% | $20{,}000 \times 2.723248 + 863{,}838 = 918{,}303$ | 8.17% | Not substantially different. Gain of CU 81,697 to profit or loss and carrying amount reset to CU 918,303 |
| B | 1% | $10{,}000 \times 2.723248 + 863{,}838 = 891{,}070$ | 10.89% | Substantially different. Extinguishment accounting applies |

### Write-Off and Derecognition

- A **write-off** reduces the gross carrying amount directly when there is no reasonable expectation of recovery (IFRS 9.5.4.4). It constitutes a derecognition event.
- Write-off does not stop enforcement activity, and later recoveries are recognised in profit or loss as impairment gains.
- On derecognition of a financial asset at amortised cost, the difference between carrying amount and consideration is recognised in profit or loss. IFRS 7 requires an analysis of the gains and losses and the reasons for derecognition.

### Foreign Currency and Hedge Interactions

- For **monetary items** in a foreign currency, amortised cost is computed in the foreign currency. Interest is translated at the transaction-date or average rate, and the closing amortised cost is retranslated at the closing rate, with exchange differences in profit or loss (IAS 21.23, 28).
- For **fair value hedges**, an adjustment to the hedged item's carrying amount is amortised to profit or loss using a revised EIR recalculated at the date amortisation begins, which may start as soon as an adjustment exists and no later than when the hedged item ceases to be adjusted for hedging gains and losses (IFRS 9.6.5.10).
- For **FVOCI debt**, amortised cost and EIR calculations run in parallel with fair value measurement. Interest revenue, ECL and foreign exchange follow the amortised cost basis, and the balance of fair value changes is recognised in OCI and recycled on derecognition.

### Presentation and Disclosure

| Requirement | Reference | Content |
| --- | --- | --- |
| Interest revenue calculated using the effective interest method | IAS 1.82(a) | Presented as a separate line item in profit or loss. [Unverified] Presentation requirements are being replaced by IFRS 18 for annual periods beginning on or after 1 January 2027, so check the line-item guidance applicable to the reporting period |
| Total interest revenue and expense (by the effective interest method) for items not at FVTPL | IFRS 7.20(b) | Aggregate amounts |
| Fee income and expense not included in the EIR | IFRS 7.20(c) | Amounts arising on financial instruments not at FVTPL, and on trust and fiduciary activities |
| Carrying amounts by measurement category | IFRS 7.8 | Amortised cost, FVOCI, FVTPL |
| Derecognised assets at amortised cost | IFRS 7.20A | Gains and losses on derecognition and the reasons |
| ECL and credit risk | IFRS 7.35A–35N | Reconciliations of loss allowance and gross carrying amount, including modification disclosures (IFRS 7.35J) |
| Significant accounting judgments and estimates | IAS 1 | Expected lives, prepayment assumptions, fee treatment |

### Forensic Accounting Perspective

Interest revenue is often the largest income line for lenders, and the effective interest method depends on estimates of cash flows, expected life, fees and costs. A forensic examiner re-performs the calculation independently and tests whether revenue is consistent with cash and with credit quality.

| Red flag | Concern | Forensic procedure |
| --- | --- | --- |
| Origination fees recognised upfront as revenue | Revenue acceleration | Obtain the fee schedule and re-compute the EIR including fees. Compare policy to IFRS 9.B5.4.1–B5.4.3 |
| Selling commissions and internal salaries capitalised as transaction costs | Overstated carrying amount and deferred expense | Test whether each cost is incremental and directly attributable, and reconcile capitalised costs to external invoices and agent payments |
| Straight-line amortisation of discounts or premiums | Misstated revenue pattern | Recompute with a constant-yield schedule and compare to the ledger |
| Stage 3 loans still accruing interest on the gross carrying amount | Overstated interest revenue | Recompute interest on amortised cost net of the loss allowance for credit-impaired loans |
| Repeated or large catch-up adjustments from changes in prepayment or expected life assumptions | Earnings management through estimates | Compare assumptions to observed prepayment behaviour, review adjustment history by period, and test for reversals |
| Forbearance or modifications that reset past-due status or avoid credit-impaired classification | Delayed impairment and interest overstatement | Review modification policies and rates of re-default, and test the modification gain or loss calculation |
| Below-market related-party loans carried at nominal amount | Missing day-one difference and understated imputed interest | Re-measure at market rate and test the accounting for the difference |
| Day-one gains on illiquid instruments using unobservable inputs | Premature profit recognition | Test whether the valuation technique uses only observable inputs and whether the difference was deferred |
| Interest revenue growing while cash interest collected stays flat | Capitalised interest ("evergreening") or fictitious accruals | Reconcile interest revenue to cash received and changes in accrued interest, and test borrower-level payment histories |
| Commitment fees deferred indefinitely for loans that are never drawn | Revenue deferral misuse | Track expiry dates and recognise on expiry as required |

#### Re-Performance Example: Upfront Fee Recognition

**Example**

For the loan in Worked Example 2, management recognises the net fee of CU 15,000 (CU 20,000 fee less CU 5,000 costs) on day one and accrues interest at the 6% coupon rate.

**Output**

| Year | Revenue under EIR (CU) | Revenue with upfront fee (CU) | Difference (CU) |
| --- | --- | --- | --- |
| 1 | 67,252 | 75,000 | +7,748 (overstated) |
| 2 | 67,748 | 60,000 | (7,748) (understated) |

Total revenue over the life is the same, but the pattern accelerates income into the earlier period. A portfolio with continuing origination can sustain this overstatement indefinitely.

#### Reasonableness Test: Stage 3 Interest

**Example**

A bank's Stage 1 and Stage 2 loans have an average gross carrying amount of CU 460,000,000. Its Stage 3 loans have an average gross carrying amount of CU 40,000,000 and a loss allowance of CU 25,000,000. The portfolio EIR is 7.0%. Reported interest revenue is CU 35,000,000.

**Output**

| Component | Computation | Expected interest (CU) |
| --- | --- | --- |
| Stage 1 and 2 | $0.07 \times 460{,}000{,}000$ | 32,200,000 |
| Stage 3 (net basis) | $0.07 \times (40{,}000{,}000 - 25{,}000{,}000)$ | 1,050,000 |
| **Expected total** |  | **33,250,000** |
| Reported |  | 35,000,000 |
| Unexplained excess |  | 1,750,000 |

The excess equals $0.07 \times 25{,}000{,}000 = \text{CU } 1{,}750{,}000$, which is the interest on the Stage 3 loss allowance. This is consistent with Stage 3 interest being accrued on the gross carrying amount. The examiner should confirm by sampling Stage 3 loans and re-performing their interest calculation. Averages and a single portfolio EIR are simplifications, so the result is an indicator that needs loan-level follow-up.

### Common Pitfalls

- Treating the **stated coupon** as the EIR when fees, costs or discounts exist.
- Including **expected credit losses** in the EIR for ordinary assets. Only POCI assets use a credit-adjusted rate.
- Using **straight-line** amortisation of premiums, discounts or fees.
- Applying the **gross carrying amount** basis to Stage 3 assets.
- Revising the EIR for a fixed-rate instrument instead of recognising a **catch-up adjustment** in profit or loss.
- Capitalising costs that are not **incremental** or directly attributable.
- Treating servicing fees or fees where no loan will be drawn as integral to the EIR.
- Ignoring the **expected life** and **prepayment options** when estimating cash flows.
- Applying the 10 per cent test using the new rate instead of the **original EIR**.
- Failing to reverse to the gross basis when a Stage 3 asset **cures**.

**Conclusion**

Amortised cost and the effective interest method allocate the economic return on an instrument over its expected life at a constant yield. A reliable approach follows these steps:

1. Establish the **initial carrying amount**: fair value adjusted for directly attributable transaction costs and integral fees, with day-one differences assessed by substance.
2. Estimate **cash flows and expected life** using all contractual terms, excluding ECL (except for POCI assets).
3. Solve for the **EIR** and build the schedule: interest equals EIR times the opening carrying amount, and the closing balance equals opening plus interest less cash.
4. Apply the correct **interest revenue base**: gross carrying amount for Stage 1 and Stage 2, amortised cost for Stage 3 and POCI assets.
5. Handle **revised estimates** with a catch-up at the original EIR, **floating rates** with a prospective EIR change, and **modifications** by the asset or liability rules, including the 10 per cent test for liabilities.
6. Provide the IFRS 7 and presentation disclosures for interest, fees, derecognition and ECL.

Forensically, the highest-risk areas are upfront fee recognition, capitalised internal costs, Stage 3 interest accrual, estimate-driven catch-up adjustments, forbearance modifications and below-market related-party lending.

**Related Topics**

- Expected credit loss model: staging, significant increase in credit risk and forward-looking information
- Business model assessment and the SPPI test
- Financial liabilities at amortised cost and the fair value option
- Derecognition of financial assets and liabilities
- Modification accounting, forbearance and troubled debt restructurings
- Hedge accounting: fair value hedge adjustments and revised EIR
- Fair value measurement and day-one gain or loss deferral
- Foreign currency monetary items under IAS 21
- IFRS 15 treatment of fees outside the EIR
- Forensic analytics of interest revenue, evergreening and loan-book quality