## IFRS 9 Expected Credit Loss Model and Three Stage Approach


### Overview and Rationale

IFRS 9 *Financial Instruments* (effective for annual periods beginning on or after 1 January 2018) replaced the **incurred loss** impairment model of IAS 39 with a **forward-looking expected credit loss (ECL)** model. Under IAS 39, a loss allowance was recognised only after objective evidence of impairment (a "trigger event"). This produced the "too little, too late" criticism that emerged from the 2007–2009 financial crisis. IFRS 9 requires entities to recognise credit losses **from the moment a financial asset is originated or purchased**, and to update the allowance at every reporting date as credit risk changes.

**Key Points**

- ECL is a **probability-weighted, discounted estimate** of credit losses, where a credit loss is the present value of the difference between contractual cash flows due and cash flows expected to be received.
- The general approach uses a **three-stage model** that determines whether the loss allowance equals **12-month ECL** or **lifetime ECL**.
- The stage depends on the **change in credit risk since initial recognition**, not on the absolute level of credit risk.
- Simplified approaches (provision matrices) exist for trade receivables, contract assets and lease receivables.
- ECL estimation requires significant judgement, which makes it a high-risk area for earnings management and a frequent focus of forensic review.

### Scope of the Impairment Requirements

| Instrument | Treatment under IFRS 9 impairment |
| --- | --- |
| Debt instruments at amortised cost (loans, bonds, deposits, receivables) | In scope; loss allowance reduces carrying amount |
| Debt instruments at fair value through other comprehensive income (FVOCI) | In scope; loss allowance recognised in OCI and does not reduce the fair-valued carrying amount |
| Lease receivables (IFRS 16) | In scope; policy choice between general and simplified approach |
| Contract assets (IFRS 15) | In scope; simplified approach (policy choice if a significant financing component exists) |
| Loan commitments (not at FVTPL) | In scope; allowance presented as a provision (liability) |
| Financial guarantee contracts (not at FVTPL) | In scope; allowance presented as a provision (liability) |
| Equity instruments | Out of scope (no impairment under IFRS 9) |
| Financial assets at fair value through profit or loss (FVTPL) | Out of scope (credit risk is already reflected in fair value) |

### Core Measurement Principles

IFRS 9 (paragraph 5.5.17) requires that ECL measurement reflect:

1. **An unbiased and probability-weighted amount** determined by evaluating a range of possible outcomes (not merely the most likely outcome or a worst case).
2. **The time value of money**, with cash shortfalls discounted at the **original effective interest rate (EIR)**, or the credit-adjusted EIR for purchased or originated credit-impaired assets. For floating-rate assets, the current EIR is used.
3. **Reasonable and supportable information** available at the reporting date **without undue cost or effort**, covering **past events, current conditions and forecasts of future economic conditions**.

A **credit loss** is the difference between all contractual cash flows due and all cash flows the entity expects to receive, discounted as above. A **cash shortfall** can arise from a default, but also from a delay in payment or a restructuring.

**12-month ECL** is the portion of lifetime ECL that results from default events possible **within 12 months after the reporting date** (or a shorter period if the instrument's expected life is shorter). It is **not** the cash shortfall expected in the next 12 months. It is the lifetime loss on defaults that occur in that window, weighted by the probability of that default.

### The Three Stage General Approach

The general approach classifies assets into three stages according to credit deterioration since initial recognition.

| Feature | Stage 1 | Stage 2 | Stage 3 |
| --- | --- | --- | --- |
| Label | Performing | Underperforming | Non-performing (credit-impaired) |
| Credit risk trigger | No significant increase in credit risk (SICR) since initial recognition | SICR since initial recognition, but not credit-impaired | Objective evidence of credit impairment / default |
| Loss allowance | 12-month ECL | Lifetime ECL | Lifetime ECL |
| Interest revenue basis | EIR × **gross** carrying amount | EIR × **gross** carrying amount | EIR × **amortised cost (net of allowance)** |
| Typical indicators | Current, low arrears, stable ratings | 30+ days past due (rebuttable presumption), watchlist, rating downgrade, forbearance | 90+ days past due (rebuttable presumption), bankruptcy, significant financial difficulty |
| Assessment basis | Collective or individual | Collective or individual | Typically individual for significant exposures |

```mermaid
flowchart TD
    A["Initial recognition of financial asset"] --> B{"Purchased or originated credit-impaired?"}
    B -- "Yes" --> P["POCI: credit-adjusted EIR, cumulative change in lifetime ECL recognised"]
    B -- "No" --> S1["Stage 1: 12-month ECL, interest on gross carrying amount"]
    S1 -- "Significant increase in credit risk" --> S2["Stage 2: Lifetime ECL, interest on gross carrying amount"]
    S2 -- "Credit-impaired event or default" --> S3["Stage 3: Lifetime ECL, interest on net carrying amount"]
    S1 -- "Credit-impaired event or default" --> S3
    S3 -- "Cure: no longer credit-impaired" --> S2
    S2 -- "Credit risk improves, SICR criteria no longer met" --> S1
    S3 -- "No reasonable expectation of recovery" --> W["Write-off: reduce gross carrying amount and allowance"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" role="img" aria-label="IFRS 9 three stage model">
<title>IFRS 9 Three Stage Model (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">IFRS 9 Three Stage Model (svg_diagram)</text>
<rect x="20" y="50" width="210" height="150" rx="8" fill="#e6f4ea" stroke="#2e7d32" stroke-width="2" />
<text x="125" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Stage 1: Performing</text>
<text x="125" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Loss allowance: 12-month ECL</text>
<text x="125" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Interest: EIR x gross amount</text>
<text x="125" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">No SICR since origination</text>
<rect x="275" y="50" width="210" height="150" rx="8" fill="#fff4e0" stroke="#ef6c00" stroke-width="2" />
<text x="380" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Stage 2: Underperforming</text>
<text x="380" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Loss allowance: Lifetime ECL</text>
<text x="380" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Interest: EIR x gross amount</text>
<text x="380" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">SICR, not yet credit-impaired</text>
<rect x="530" y="50" width="210" height="150" rx="8" fill="#fdeaea" stroke="#c62828" stroke-width="2" />
<text x="635" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Stage 3: Credit-impaired</text>
<text x="635" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Loss allowance: Lifetime ECL</text>
<text x="635" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Interest: EIR x net amount</text>
<text x="635" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Default / objective evidence</text>
<line x1="230" y1="110" x2="273" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<line x1="485" y1="110" x2="528" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#arr)" />
<text x="380" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Migration is reversible: if criteria are no longer met, the asset moves back to the earlier stage</text>
<text x="380" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Purchased or originated credit-impaired (POCI) assets follow a separate treatment</text>
</svg>

### Assessing Significant Increase in Credit Risk (SICR)

#### Principle

At each reporting date, the entity compares the **risk of a default occurring over the expected life** of the instrument at the **reporting date** with the same risk **at initial recognition**. This is a **relative** test. An asset that was originally high-risk might remain in Stage 1 if its risk has not significantly increased, while a low-risk asset can move to Stage 2 after a smaller absolute change.

Lifetime-default risk may be approximated using 12-month default risk, unless circumstances indicate that the 12-month figure is not an appropriate proxy (for example, for instruments whose default risk is concentrated beyond the next 12 months, such as bullet loans).

#### Quantitative and Qualitative Indicators

| Category | Examples of indicators |
| --- | --- |
| Quantitative | Change in lifetime or 12-month PD beyond a threshold (relative multiple and/or absolute increase), internal rating notch downgrades, credit spread or CDS widening, days past due |
| Qualitative | Watchlist inclusion, forbearance or concession granted, covenant breach or expected breach, adverse changes in business, financial or economic conditions, decline in collateral value, sector-level stress, reduction in financial support from parent |
| Backstops | **More than 30 days past due** (rebuttable presumption that SICR has occurred) |

**Operational simplification: low credit risk.** An entity may assume that credit risk has not increased significantly if the instrument has **low credit risk** at the reporting date (an investment-grade rating is an example, not a requirement). Entities cannot compel the use of this simplification and must apply it consistently.

**Collective assessment.** If individual information is not available without undue cost or effort, SICR may be assessed on a **collective basis** by grouping exposures with **shared credit risk characteristics** (instrument type, credit rating, collateral type, date of initial recognition, remaining term, industry, geography, loan-to-value). Staging must still reflect SICR on an individual-exposure basis where information indicates it. Entities should avoid letting portfolio-level assessment mask exposures that have deteriorated.

#### Reversal (Cure)

If, at a later reporting date, the criteria for lifetime ECL are no longer met, the entity reverts to **12-month ECL** at that date (IFRS 9 paragraph 5.5.7). IFRS 9 does not itself prescribe a minimum "probation" or cure period. Some entities and regulators apply probation periods for prudential or governance reasons, and these should be applied consistently and disclosed.

### Definition of Default and Credit-impaired Assets

IFRS 9 does not define "default" in a single prescriptive way. The entity must apply a definition **consistent with its internal credit risk management** and consider qualitative indicators (for example, financial covenants). There is a **rebuttable presumption that default does not occur later than 90 days past due**, unless the entity has reasonable and supportable information demonstrating that a later date is more appropriate.

A financial asset is **credit-impaired** when one or more events with a detrimental effect on its estimated future cash flows have occurred. Evidence includes:

- Significant financial difficulty of the issuer or borrower
- A breach of contract, such as default or past-due event
- The lender granting a concession for economic or contractual reasons relating to the borrower's financial difficulty that the lender would not otherwise consider
- Probability that the borrower will enter bankruptcy or other financial reorganisation
- The disappearance of an active market for the financial asset because of financial difficulties
- The purchase or origination of a financial asset at a deep discount that reflects incurred credit losses

Entities often align the Stage 3 definition with the **regulatory definition of default** (for example, the Basel framework) to promote consistency, although the definitions need not be identical.

### Purchased or Originated Credit-impaired (POCI) Assets

POCI assets are credit-impaired at initial recognition. The treatment differs from the general three-stage approach:

- A **credit-adjusted EIR** is computed using **expected cash flows** (including initial expected credit losses), not contractual cash flows.
- No loss allowance is recognised at initial recognition, since the initial expected losses are embedded in the credit-adjusted EIR.
- At each reporting date, the entity recognises as an impairment gain or loss only the **cumulative changes in lifetime ECL since initial recognition**. Favourable changes (gains) are recognised even if they exceed previously recognised losses.
- Interest revenue is calculated by applying the credit-adjusted EIR to the **amortised cost**.

### Simplified Approach

The simplified approach removes the stage assessment and requires a loss allowance at **lifetime ECL** at all times.

| Asset type | Approach |
| --- | --- |
| Trade receivables / contract assets **without** a significant financing component | **Mandatory** simplified approach |
| Trade receivables / contract assets **with** a significant financing component | Accounting policy choice (simplified or general) |
| Lease receivables | Accounting policy choice (simplified or general), applied separately to finance and operating lease receivables |

Because no stage tracking is needed, entities commonly use a **provision matrix**, which applies historical loss rates by days-past-due bucket, adjusted for current conditions and forward-looking information.

### ECL Measurement Mechanics

#### Core Formula

For each future period $t$ over the exposure's expected life (or the 12-month horizon for Stage 1):

$$ECL = \sum_{t=1}^{T} PD_t \times LGD_t \times EAD_t \times DF_t$$

where:

- $PD_t$ = marginal (unconditional) probability of default in period $t$
- $LGD_t$ = loss given default, expressed as a fraction of EAD, net of expected recoveries and collateral realisations
- $EAD_t$ = exposure at default (drawn balance plus expected draw-down of undrawn commitments, including accrued interest where relevant)
- $DF_t = \dfrac{1}{(1+EIR)^{t}}$ = discount factor at the EIR

#### Probability of Default Term Structure

Given a cumulative default probability $CPD_t$ (probability of default by the end of period $t$), the marginal PD is:

$$mPD_t = CPD_t - CPD_{t-1}$$

and the conditional (hazard) default rate, which is the probability of default in period $t$ given survival until $t-1$, is:

$$h_t = \frac{mPD_t}{1 - CPD_{t-1}}$$

IFRS 9 PDs must be **point-in-time (PIT)** (conditioned on current and forecast economic conditions) rather than through-the-cycle (TTC) as typically used in regulatory capital models. Regulatory (Basel) models usually need adjustments to be used for IFRS 9: removal of conservatism or floors, PIT conversion, lifetime extension, and forward-looking overlays.

#### Probability Weighting Across Scenarios

$$ECL_{weighted} = \sum_{s=1}^{S} w_s \times ECL_s, \qquad \sum_{s=1}^{S} w_s = 1$$

Typical scenario sets include a base case, an upside and one or more downside scenarios. Where loss outcomes are **non-linear** with respect to macroeconomic variables, a single base-case estimate generally understates ECL, which is why multiple scenarios are needed.

#### Expected Life and Revolving Facilities

The maximum period to consider is the **maximum contractual period** over which the entity is exposed to credit risk, including extension options held by the borrower. For **revolving credit facilities** such as credit cards and overdrafts that include both a loan and an undrawn commitment component, where the lender's contractual ability to demand repayment and cancel the commitment does not limit its exposure, the entity measures ECL over the **period it expects to be exposed to credit risk** and that would not be mitigated by credit risk management actions (a behavioural life). This is an exception to the contractual-period rule.

#### Exposure at Default for Undrawn Commitments

$$EAD = Drawn + CCF \times Undrawn$$

where $CCF$ is the credit conversion factor representing the expected portion of undrawn amounts that will be drawn before default.

### Specific Instrument Considerations

**Loan commitments.** ECL is the present value of the difference between contractual cash flows due if the holder draws down the loan and the cash flows expected if the loan is drawn down. The allowance is presented as a **provision**. If the entity cannot separately identify ECL on the commitment and on the loan component, it presents the combined allowance against the **gross carrying amount of the loan component**, with any excess shown as a provision.

**Financial guarantee contracts.** ECL is the **expected payments to reimburse the holder** for a credit loss it incurs, less any amounts the entity expects to recover from the holder, the debtor or any other party.

**Debt instruments at FVOCI.** The loss allowance is recognised in **profit or loss** with the corresponding amount in **OCI**. The asset's balance sheet carrying amount stays at fair value, so the allowance is not netted against it. On derecognition, cumulative OCI is recycled to profit or loss.

**Intragroup and related-party financial assets.** Lifetime ECL, in practice, depends on the lender's recovery expectations, including parent support and subordination. In separate financial statements, intragroup loans and financial guarantees given on behalf of subsidiaries are in scope.

### Modifications and Write-offs

#### Modifications

If contractual cash flows are renegotiated or otherwise modified without leading to derecognition:

- The entity **recalculates the gross carrying amount** as the present value of the modified contractual cash flows discounted at the **original EIR**, and recognises a **modification gain or loss** in profit or loss.
- The SICR assessment compares the risk of default at the reporting date (based on the **modified** terms) with the risk at initial recognition (based on the **original** terms).

If the modification results in **derecognition**, the new asset is recognised at fair value. It is treated as newly originated (Stage 1 unless POCI), and that fresh start for staging is why derecognition judgements attract scrutiny.

#### Write-offs

A write-off occurs when the entity has **no reasonable expectations of recovering** the financial asset in its entirety or a portion of it. It constitutes a **derecognition event**. The gross carrying amount and the related allowance are reduced, and later recoveries are recognised as impairment gains. Enforcement activity may continue after write-off.

### Worked Examples

#### Example 1: Stage 1 and Stage 2 ECL on a Term Loan

**Example**

A bank holds a three-year bullet loan with the following inputs:

- Gross carrying amount (EAD): $1,000,000 (constant, bullet repayment)
- EIR: 5%
- LGD: 40%
- Marginal unconditional PDs: Year 1 = 2%, Year 2 = 3%, Year 3 = 4%
- Default is assumed to occur at the end of each year for discounting

**Stage 1: 12-month ECL**

$$ECL_{12m} = 0.02 \times 0.40 \times 1{,}000{,}000 \times \frac{1}{1.05} = 7{,}619.05$$

**Stage 2: lifetime ECL**

| Year | $PD_t$ | $LGD$ | $EAD$ | Undiscounted loss | $DF_t$ | Discounted ECL |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | 2% | 40% | $1,000,000 | $8,000 | 0.952381 | $7,619.05 |
| 2 | 3% | 40% | $1,000,000 | $12,000 | 0.907029 | $10,884.35 |
| 3 | 4% | 40% | $1,000,000 | $16,000 | 0.863838 | $13,821.41 |
| **Total** |  |  |  |  |  | **$32,324.81** |

**Output**

| Event | Journal entry | Amount |
| --- | --- | --- |
| Origination (Stage 1) | Dr Impairment loss (P&L) / Cr Loss allowance | $7,619.05 |
| Transfer to Stage 2 (SICR) | Dr Impairment loss (P&L) / Cr Loss allowance | $24,705.76 ($32,324.81 − $7,619.05) |

Interest revenue in both stages is the EIR applied to the gross carrying amount: $1{,}000{,}000 \times 5\% = 50{,}000$ per year.

#### Example 2: Stage 3 Interest Revenue

**Example**

The loan above becomes credit-impaired. The lifetime ECL allowance is $300,000.

$$\text{Net amortised cost} = 1{,}000{,}000 - 300{,}000 = 700{,}000$$



$$\text{Interest revenue} = 700{,}000 \times 5\% = 35{,}000$$

**Output**

Interest revenue falls from $50,000 (on the gross basis) to $35,000 (on the net basis). The $15,000 difference is the effect of the Stage 3 interest rule, and it is **not** a separate impairment charge.

#### Example 3: Probability-weighted Scenarios

**Example**

| Scenario | Weight | Lifetime ECL |
| --- | --- | --- |
| Upside | 10% | $20,000 |
| Base | 60% | $30,000 |
| Downside | 30% | $45,000 |

$$ECL_{weighted} = 0.10(20{,}000) + 0.60(30{,}000) + 0.30(45{,}000) = 2{,}000 + 18{,}000 + 13{,}500 = 33{,}500$$

**Output**

The weighted ECL is $33,500, which exceeds the base-case $30,000 because the downside scenario is more severe than the upside scenario is favourable.

#### Example 4: Provision Matrix (Simplified Approach)

**Example**

| Days past due | Gross receivables | Loss rate | ECL |
| --- | --- | --- | --- |
| Current | $1,200,000 | 0.5\% | $6,000 |
| 1–30 | $400,000 | 2.0\% | $8,000 |
| 31–60 | $200,000 | 6.0\% | $12,000 |
| 61–90 | $120,000 | 15.0\% | $18,000 |
| Over 90 | $80,000 | 40.0\% | $32,000 |
| **Total** | **$2,000,000** | 3.8\% (average) | **$76,000** |

**Output**

The closing loss allowance is $76,000. Historical loss rates must then be **adjusted for forward-looking information**. For example, if a forecast economic deterioration is expected to increase default rates by 20\% relative to history, the entity would scale the rates and recompute the allowance (here, $76{,}000 \times 1.20 = 91{,}200$ if uniformly applied).

#### Example 5: Exposure at Default for a Revolving Facility

**Example**

A credit card limit is $10,000, drawn balance is $6,000, undrawn is $4,000, and the CCF is 50%.

$$EAD = 6{,}000 + 0.50 \times 4{,}000 = 8{,}000$$

**Output**

ECL for the revolving facility is calculated on EAD of $8,000 rather than the $6,000 drawn balance, over the expected behavioural life rather than the contractual term.

### Presentation and Disclosure

**Presentation**

- Impairment losses and reversals are presented in profit or loss, and the standards require separate presentation of impairment losses (including reversals and gains) determined under IFRS 9 in the statement of profit or loss.
- For amortised cost assets, the allowance is presented as a deduction from the gross carrying amount (commonly shown net on the face of the balance sheet with detail in notes).
- For loan commitments and financial guarantees, the allowance is a provision within liabilities.

**Disclosure (IFRS 7, paragraphs 35A–35N)**

Disclosure objectives are to help users understand the effect of credit risk on the amount, timing and uncertainty of future cash flows. Principal requirements include:

| Disclosure | Content |
| --- | --- |
| Credit risk management practices | How SICR is assessed, definition of default, write-off policy, modification policy, how forward-looking information is incorporated |
| Inputs, assumptions and estimation techniques | Estimation methods, changes in techniques and significant assumptions during the period |
| Loss allowance reconciliation | Opening-to-closing reconciliation by class, showing movements between 12-month ECL, lifetime ECL, credit-impaired and simplified approach balances |
| Changes in gross carrying amount | Explanation of how significant changes (new originations, repayments, write-offs, modifications) affected the allowance |
| Credit risk exposure | Gross carrying amount (or notional for commitments) by credit risk rating grade and by stage |
| Collateral and credit enhancements | Description, quantification and effect on ECL |
| Modified assets | Amortised cost before modification and net modification gain or loss, and subsequent re-migration to 12-month ECL |
| Write-offs | Amounts written off still subject to enforcement activity |

### Comparison with US GAAP CECL (ASC 326)

| Dimension | IFRS 9 ECL | US GAAP CECL (ASC 326-20) |
| --- | --- | --- |
| Staging | Three-stage (12-month vs lifetime) | No stages; lifetime expected credit losses from day 1 |
| Initial allowance | 12-month ECL for performing assets | Lifetime expected losses at origination |
| Forecast horizon | Reasonable and supportable information; no mandated reversion method | Reasonable and supportable forecast period, then reversion to historical experience |
| Discounting | Required (EIR) | Not required; discounted cash flow or non-DCF methods permitted |
| Available-for-sale debt securities | FVOCI with ECL allowance | Allowance limited to the difference between amortised cost and fair value |
| Scope | Amortised cost, FVOCI, commitments, guarantees, leases, contract assets | Amortised cost, certain off-balance-sheet exposures, net investments in leases, AFS debt securities |

### Forensic Accounting Considerations

ECL requires extensive management judgement (PD, LGD, EAD, scenarios, weights, staging thresholds, overlays). It is therefore a recognised avenue for **earnings management**, particularly in banks and lenders, where the allowance is large relative to earnings and capital.

#### Typical Manipulation Schemes

| Scheme | Mechanism | Red flag |
| --- | --- | --- |
| Cookie-jar reserves | Over-provisioning in strong years, releasing in weak years to smooth earnings | Allowance builds while credit quality indicators are stable, then releases coincide with earnings shortfalls |
| Big bath | Excessive provisioning during a restructuring or management change | Sharp one-time increase around leadership transitions |
| Staging manipulation | Raising SICR thresholds, delaying Stage 2/3 migration, or using cure rules aggressively | Stage 2 and Stage 3 balances fall while past-due or watchlist balances rise |
| Evergreening and forbearance | Restructuring distressed loans to keep them performing or reset staging | High modification volumes, new loans used to repay old ones, derecognition of modified loans |
| Model parameter tuning | Recalibrating PD/LGD late in the period to obtain a desired allowance | Late changes with weak documentation, back-testing results ignored |
| Scenario weighting bias | Shifting weights toward optimistic scenarios | Weights change without a corresponding change in outlook or in peer practice |
| Management overlays | Unsupported post-model adjustments used as a plug | Large overlays without a documented methodology, which persist or reverse at convenient times |
| Delayed write-offs | Keeping unrecoverable loans on balance sheet | Write-offs fall below peers while Stage 3 stays elevated for long periods |
| Collateral valuation inflation | Stale or inflated appraisals reduce LGD | Valuations from related or unqualified valuers, no update in declining markets |

#### Forensic Analytical Procedures

1. **Coverage ratios:** compare the allowance to gross loans, to Stage 3 exposures and to non-performing loans against peers and prior periods.

$$\text{Stage 3 coverage} = \frac{\text{Allowance on Stage 3 exposures}}{\text{Gross Stage 3 exposures}}$$



$$\text{Cost of risk} = \frac{\text{Impairment charge}}{\text{Average gross loans}}$$

2. **Stage migration analysis:** build transition matrices across periods and test whether migration rates are consistent with past-due and rating data.
3. **Roll-rate and vintage analysis:** examine movement across delinquency buckets and loss emergence by origination cohort.
4. **Back-testing:** compare prior-period ECL and PD estimates with realised defaults and losses. Persistent bias in one direction suggests either model weakness or intentional estimation bias.
5. **Overlay review:** inspect size, governance, approval, duration and the data supporting each management overlay.
6. **Benford and anomaly testing:** run digit and outlier analysis on account-level data feeding the model (balances, days past due, collateral values).
7. **Source data integrity:** reconcile data supplied to the ECL model to the general ledger and loan subledger, and test for manipulated delinquency fields.
8. **Journal entry testing:** look for manual top-side entries to the allowance near period end.
9. **Related-party and concentration review:** test connected-party exposures for appropriate staging and SICR assessment.
10. **Disclosure consistency:** compare IFRS 7 credit risk disclosures with internal risk reports and regulatory submissions.

Behaviour and outcomes of these indicators vary by institution, portfolio and economic cycle, so they are screening signals requiring follow-up, not proof of misstatement.

### Common Pitfalls

- Treating 12-month ECL as the expected losses over the next 12 months instead of the probability-weighted loss on defaults possible in that window.
- Using regulatory TTC PDs and floors without converting to point-in-time, unbiased estimates.
- Discounting at the wrong rate (a risk-free rate rather than the EIR).
- Relying solely on 30 days past due as the SICR criterion and ignoring forward-looking qualitative indicators.
- Using a single base-case scenario when loss outcomes are non-linear.
- Applying historical loss rates in a provision matrix without forward-looking adjustment.
- Calculating Stage 3 interest on the gross carrying amount.
- Ignoring the credit-adjusted EIR for POCI assets.
- Netting the ECL allowance against fair value for FVOCI assets instead of recognising it in OCI.
- Applying inconsistent definitions of default across credit risk management, regulatory reporting and accounting.

**Conclusion**

The IFRS 9 ECL model moves impairment from a backward-looking, trigger-based approach to a forward-looking framework. Its core is a three-stage classification driven by changes in credit risk since initial recognition, measured as a probability-weighted, discounted shortfall in contractual cash flows. The framework is only as reliable as its inputs and governance (staging criteria, PD/LGD/EAD models, scenario design and overlays), which is why robust controls, back-testing and forensic scrutiny are essential. Paragraph references above follow the IFRS 9 and IFRS 7 structure, and readers should confirm them against the current IFRS Foundation text when citing the standard.

**Related Topics**

- Simplified approach and provision matrix construction for trade receivables
- PD, LGD and EAD model development, validation and back-testing
- Macroeconomic scenario design and forward-looking information governance
- Management overlays and post-model adjustments
- Loan modifications, forbearance and derecognition assessment
- Regulatory capital (Basel) versus IFRS 9 provisioning interaction
- US GAAP CECL (ASC 326) implementation
- IFRS 7 credit risk disclosures and reconciliation of loss allowance
- Earnings management and financial statement fraud in loan loss provisioning
- Audit of accounting estimates (ISA 540) applied to ECL