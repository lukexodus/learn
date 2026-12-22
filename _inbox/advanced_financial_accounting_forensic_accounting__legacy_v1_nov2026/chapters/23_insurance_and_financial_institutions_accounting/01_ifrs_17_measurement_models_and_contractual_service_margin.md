## IFRS 17 Measurement Models and Contractual Service Margin


### Overview

IFRS 17 *Insurance Contracts* is the IASB standard that governs recognition, measurement, presentation, and disclosure of insurance contracts. It replaced IFRS 4 and applies to annual reporting periods beginning on or after January 1, 2023. The standard was issued in May 2017 and amended in June 2020 and December 2021 (the latter for comparative information when IFRS 17 and IFRS 9 are first applied together).

IFRS 17 replaces locally varied, often cost-based practices with a current-value measurement of insurance liabilities. The central outcome is that **profit on an insurance contract is not recognized at inception. It is deferred in a liability component, the Contractual Service Margin (CSM), and released to profit or loss as the entity provides insurance contract services.**

**Key Points**

- Three measurement models exist: the **General Measurement Model (GMM)**, also called the building block approach; the **Variable Fee Approach (VFA)**, a mandatory adaptation of the GMM for contracts with direct participation features; and the **Premium Allocation Approach (PAA)**, an optional simplification.
- Under the GMM and VFA, the liability for a group of contracts is the sum of **fulfilment cash flows** and the **CSM**.
- The CSM is the unearned profit. It absorbs changes in estimates that relate to future service, and it is released using **coverage units**.
- Onerous contracts are an exception: expected losses are recognized in profit or loss immediately through a **loss component**.
- The CSM is highly judgmental, which makes it a central area for actuarial review, audit focus, and forensic analysis.

### Scope and Core Concepts

IFRS 17 applies to insurance contracts issued, reinsurance contracts held, and investment contracts with discretionary participation features (provided the entity also issues insurance contracts). An insurance contract is a contract under which one party accepts significant insurance risk from another by agreeing to compensate the policyholder if a specified uncertain future event adversely affects the policyholder.

#### Level of Aggregation

| Level | Description |
| --- | --- |
| Portfolio | Contracts subject to similar risks and managed together |
| Group | Within a portfolio, contracts are divided into at least three groups: (1) onerous at initial recognition, (2) no significant possibility of becoming onerous, and (3) remaining contracts |
| Annual cohort | A group may not include contracts issued more than one year apart (jurisdictional exemptions exist, for example the EU endorsement carve-out for certain contracts. [Verify the current scope of the exemption]) |

The group is the unit of account for measuring the CSM and the loss component. Groups are not re-evaluated after initial recognition, and profit in one group cannot offset losses in another.

#### Recognition and Contract Boundary

- A group is recognized at the earliest of: the beginning of the coverage period, the date the first payment from a policyholder becomes due (or is received if there is no due date), and, for onerous groups, the date the group becomes onerous.
- Cash flows are included only if they are **within the contract boundary**. A boundary ends when the entity has the practical ability to reassess the risks of the policyholder (or portfolio) and set a price that fully reflects those risks, or when the entity has a substantive right to cease providing coverage.

#### Building Blocks

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" aria-label="IFRS 17 Building Blocks (svg_diagram)">
<title>IFRS 17 Building Blocks (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">IFRS 17 Building Blocks (svg_diagram)</text>
<rect x="60" y="60" width="300" height="60" fill="#e8f0fe" stroke="#3b5998" />
<text x="210" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Present value of future cash flows</text>
<text x="210" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Unbiased, probability-weighted, current estimates, discounted</text>
<rect x="60" y="120" width="300" height="45" fill="#e6f4ea" stroke="#2e7d32" />
<text x="210" y="147" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Risk adjustment for non-financial risk</text>
<rect x="60" y="165" width="300" height="60" fill="#fff4e5" stroke="#b26a00" />
<text x="210" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Contractual Service Margin (CSM)</text>
<text x="210" y="211" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Unearned profit, released as services are provided</text>
<line x1="375" y1="60" x2="375" y2="165" stroke="#3b5998" stroke-width="2" />
<text x="385" y="118" font-family="Arial, sans-serif" font-size="12" fill="#222222">Fulfilment cash flows</text>
<line x1="395" y1="60" x2="395" y2="225" stroke="#6a1b9a" stroke-width="2" stroke-dasharray="5,4" />
<text x="405" y="145" font-family="Arial, sans-serif" font-size="12" fill="#222222">Liability for remaining coverage</text>
<text x="405" y="162" font-family="Arial, sans-serif" font-size="12" fill="#222222">(fulfilment cash flows + CSM)</text>
<rect x="60" y="250" width="300" height="40" fill="#f3e8fd" stroke="#6a1b9a" />
<text x="210" y="275" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Liability for incurred claims</text>
<text x="640" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Onerous group: loss in profit or loss, CSM is zero</text>
</svg>

### Fulfilment Cash Flows

$$FCF = PV(\text{future cash flows}) + RA$$

#### Estimates of Future Cash Flows

- Explicit, unbiased, probability-weighted estimates of cash inflows and outflows within the contract boundary, using current assumptions.
- Include premiums, claims, benefits, directly attributable insurance acquisition cash flows, claim handling costs, policy administration and maintenance costs, and an allocation of fixed and variable overheads directly attributable to fulfilling contracts.
- Exclude investment returns (they are not insurance cash flows), income taxes (unless specifically charged to the policyholder), and general overheads not directly attributable to the contracts.
- Reflect expected policyholder behavior (lapses, surrenders, option exercises) and use observable market data for market variables.

#### Discount Rates

Discount rates reflect the time value of money, the characteristics of the cash flows, and the liquidity characteristics of the insurance contracts, and are consistent with observable current market prices. Two construction approaches are used in practice:

| Approach | Method |
| --- | --- |
| Bottom-up | Start with a liquid risk-free yield curve and add an illiquidity premium |
| Top-down | Start with the yield on a reference portfolio of assets, then remove factors not relevant to the liability (for example credit risk) |

#### Risk Adjustment (RA)

The risk adjustment is the compensation the entity requires for bearing uncertainty about the amount and timing of cash flows arising from **non-financial** risk (such as insurance, lapse, and expense risk). IFRS 17 does not prescribe a technique. The entity must disclose the confidence level corresponding to the RA result (for example, the equivalent percentile of the distribution).

### Contractual Service Margin (CSM)

#### Definition and Initial Measurement

The CSM represents the unearned profit the entity will recognize as it provides services under a group of contracts.

$$CSM_0 = \max(0,\ -FCF_0)$$

Where $FCF_0$ is measured at initial recognition after taking into account any acquisition cash flow asset derecognized and other cash flows already arisen at that date. If $FCF_0$ is a net outflow, the group is **onerous** and the net outflow is recognized immediately as a loss, with a loss component established for the group.

#### CSM Characteristics

- The CSM cannot be negative. When estimates change adversely by more than the CSM balance, the excess is a loss in profit or loss.
- The CSM is measured by group (not portfolio).
- The CSM is released to profit or loss over the coverage period based on **coverage units**.

#### Coverage Units

Coverage units reflect the quantity of benefits provided under the contracts in the group and their expected coverage period.

$$\text{CSM release} = CSM_{pre\text{-}release} \times \frac{CU_{current}}{CU_{current} + CU_{future}}$$

Key judgments:

1. Identify the quantity of benefits (for example, sum assured, expected claims, or other drivers) per contract.
2. Reflect the expected coverage duration, including lapses and expected renewals within the boundary.
3. Decide whether to discount coverage units. The standard does not prescribe an approach, and practice varies, so the policy must be applied consistently and be supportable. [Practice diversity; verify current IFRS Interpretations Committee agenda decisions.]
4. For contracts that include an investment component or investment-return service, coverage units consider the insurance coverage and the investment-return service (or investment-related service for direct participating contracts), as clarified by the 2020 amendments.

### The General Measurement Model (GMM)

#### Subsequent Measurement of the Liability

| Component | Measurement |
| --- | --- |
| Liability for remaining coverage (LRC) | Fulfilment cash flows relating to future service plus CSM |
| Liability for incurred claims (LIC) | Fulfilment cash flows relating to past service (claims incurred, not yet paid) |

#### CSM Rollforward under the GMM

$$CSM_{close} = CSM_{open} + CSM_{new} + Accretion + \Delta FCF_{future} + FX - Release$$

| Movement | Treatment |
| --- | --- |
| New contracts added to the group | Increase CSM at initial recognition of those contracts |
| Interest accretion | Accreted at the discount rate locked in at initial recognition (applied to nominal cash flows that do not vary with underlying items), using a weighted-average rate for groups issued over a period |
| Changes in fulfilment cash flows relating to future service | Adjust CSM, measured at the locked-in discount rate. This includes changes in estimates of PV of future cash flows in the LRC, premium experience adjustments relating to future service, and changes in RA relating to future service |
| Currency exchange differences | Adjust CSM for groups denominated in a foreign currency |
| Release for services provided | Recognized in profit or loss using coverage units |

#### What Goes to Profit or Loss Instead of the CSM

- Experience adjustments relating to current or past service (for example, claims actually incurred in the period that differ from expectation).
- Changes in estimates of the fulfilment cash flows in the LIC.
- Effects of the time value of money and financial risk (for example, changes in current discount rates), which go to insurance finance income or expense, in profit or loss or OCI depending on the accounting policy choice.

#### Onerous Groups and the Loss Component

- If a group is onerous at initial recognition, the loss is recognized in profit or loss and a loss component is established in the LRC. The CSM is zero.
- Later, if changes in estimates relating to future service exceed the CSM balance, the CSM is reduced to zero and the excess is recognized as a loss and added to the loss component.
- Subsequent favorable changes first reverse the loss component. Only after the loss component is eliminated is a CSM rebuilt.
- The loss component is allocated systematically between insurance service expenses and the remaining LRC, and it is excluded from the insurance revenue calculation.

#### Insurance Finance Income or Expense and the OCI Option

Insurance finance income or expense (IFIE) includes the unwinding of discount and the effects of changes in discount rates and financial assumptions. The entity chooses by portfolio whether to present the entire IFIE in profit or loss or to disaggregate it between profit or loss (using a systematic allocation, such as the discount rate locked in at initial recognition or the effective yield) and OCI.

### The Variable Fee Approach (VFA)

#### Eligibility (Mandatory When Met)

A contract has direct participation features if, at inception:

1. the contractual terms specify that the policyholder participates in a share of a clearly identified pool of **underlying items**;
2. the entity expects to pay the policyholder an amount equal to a substantial share of the fair value returns on the underlying items; and
3. the entity expects a substantial proportion of any change in the amounts paid to the policyholder to vary with the change in the fair value of the underlying items.

#### Concept

Under the VFA, the entity's obligation to the policyholder is effectively a share of the underlying items. The entity's compensation is a **variable fee**: its share of the fair value of the underlying items less fulfilment cash flows that do not vary with the underlying items.

#### CSM Rollforward under the VFA

$$CSM_{close} = CSM_{open} + CSM_{new} + \Delta(\text{Entity share of FV of underlying items}) + \Delta FCF_{future}^{non\text{-}varying} + FX - Release$$

| Difference | GMM | VFA |
| --- | --- | --- |
| Discount rate for CSM | Locked-in at initial recognition, interest accreted | Current. No locked-in rate or accretion line |
| Financial market changes | Mostly through IFIE in profit or loss or OCI | Changes in the entity's share of underlying items adjust the CSM |
| Financial guarantees and non-varying cash flows | Time value and financial risk go to IFIE | Changes in these cash flows relating to future service adjust the CSM (including financial risk effects) |
| Risk mitigation option | Not applicable | Available when derivatives (and certain reinsurance or financial instruments) mitigate financial risk, so that the fair value changes go to profit or loss instead of adjusting the CSM, if documented risk management criteria are met |
| IFIE presentation | Policy choice, profit or loss or disaggregated with OCI | Disaggregation can match the accounting for the underlying items (for example, current period book yield) |

[Verify the application of the risk mitigation option to specific hedging programs.]

### The Premium Allocation Approach (PAA)

#### Eligibility (Optional, Group by Group)

The PAA may be applied if:

- the coverage period of each contract in the group is one year or less; or
- the entity reasonably expects the measurement of the LRC under the PAA would not differ materially from that under the GMM.

The PAA cannot be used if, at inception, the entity expects significant variability in fulfilment cash flows that would affect the LRC measurement during the period before a claim is incurred.

#### Measurement

| Item | Measurement |
| --- | --- |
| LRC at initial recognition | Premiums received, less insurance acquisition cash flows (unless the entity elects to expense them immediately for groups with a coverage period of one year or less), adjusted for any derecognized acquisition cash flow asset |
| LRC subsequent | Opening LRC plus premiums received, less acquisition cash flows paid, plus amortization of acquisition cash flows, less insurance revenue recognized, plus a financing component adjustment if the time between payment and coverage is more than one year |
| LIC | Fulfilment cash flows for incurred claims, with discounting and an RA. Discounting may be omitted if claims are expected to be settled within one year of the date incurred |
| Onerous test | Required if facts and circumstances indicate that the group is onerous. A loss component is recognized if the carrying amount of the LRC is lower than the fulfilment cash flows relating to remaining coverage |
| CSM | No explicit CSM. Profit is deferred implicitly through unearned premium |

Insurance revenue under the PAA is the expected premium receipts (excluding investment components) allocated to each period, based on the passage of time or, if the expected pattern of risk release differs significantly, on the expected timing of incurred insurance service expenses.

### Reinsurance Contracts Held

- Measured using a model that mirrors the GMM or the PAA. The VFA cannot be applied to reinsurance contracts held.
- Estimates of future cash flows include the effect of the reinsurer's risk of non-performance. The RA represents the risk transferred to the reinsurer.
- The CSM for reinsurance held represents the **net cost or net gain of purchasing reinsurance**. A net cost is deferred in the CSM (as an asset position), unless it relates to events that occurred before purchase, in which case it is recognized immediately as an expense.
- Following the 2020 amendments, when an entity recognizes a loss on initial recognition of an onerous group of underlying contracts (or adds onerous contracts to a group) and a reinsurance contract held covers them on a proportionate basis and is entered into before or at the same time, the entity recognizes a **gain** and establishes a loss-recovery component, offsetting the loss.
- The CSM of reinsurance held is adjusted for changes in fulfilment cash flows relating to future service, except for changes arising from underlying onerous contracts that are reflected in the loss-recovery component.

### Model Selection Flow

```mermaid
flowchart TD
    A["Contract within IFRS 17 scope?"] -- No --> Z["Apply other IFRS, for example IFRS 9 or IFRS 15"]
    A -- Yes --> B{"Reinsurance contract held?"}
    B -- Yes --> C["Use GMM-style measurement or PAA if eligible. VFA not permitted"]
    B -- No --> D{"Direct participation features?"}
    D -- Yes --> E["VFA is mandatory"]
    D -- No --> F{"Coverage period of one year or less, or PAA not materially different from GMM?"}
    F -- Yes --> G["PAA available as an election by group"]
    F -- No --> H["General Measurement Model"]
    F -- Yes --> H2["Entity may still choose the GMM"]
```

### CSM Rollforward Flow

```mermaid
flowchart LR
    A["Opening CSM"] --> B["Add: new contracts in the group"]
    B --> C["Add: interest accretion at locked-in rate (GMM) or entity share of underlying items change (VFA)"]
    C --> D["Adjust: changes in fulfilment cash flows relating to future service"]
    D --> E["Adjust: currency exchange differences"]
    E --> F{"Adjustment exceeds CSM balance?"}
    F -- Yes --> G["CSM reduced to zero. Excess is a loss and loss component"]
    F -- No --> H["CSM before release"]
    G --> H
    H --> I["Release to insurance revenue using coverage units"]
    I --> J["Closing CSM"]
```

### Presentation in the Financial Statements

#### Statement of Profit or Loss

| Line | Content |
| --- | --- |
| Insurance revenue | Consideration for services provided in the period, excluding investment components |
| Insurance service expenses | Incurred claims and other directly attributable expenses (excluding investment components), amortization of insurance acquisition cash flows, losses and reversals on onerous groups, and changes relating to past service |
| Insurance service result | Insurance revenue less insurance service expenses (and net result of reinsurance contracts held, presented separately or net by policy choice) |
| Insurance finance income or expense | Unwinding of discount and effects of changes in discount rates and financial assumptions, subject to the OCI option |

Under the GMM, insurance revenue is the sum of:

$$\text{Insurance revenue} = \text{Expected claims and expenses} + \text{RA release} + \text{CSM release} + \text{Allocation of acquisition cash flows}$$

Expected claims and expenses exclude amounts allocated to the loss component and investment components. Investment components (amounts the entity must repay to the policyholder regardless of whether an insured event occurs) are excluded from revenue and expenses.

#### Statement of Financial Position

Portfolios of insurance contracts that are liabilities and those that are assets are presented separately (at the portfolio level, following the 2020 amendments), and the carrying amount includes the LRC, LIC, and any insurance acquisition cash flow assets.

### Disclosure Requirements

- Reconciliations of the opening to closing balances for (a) the LRC (excluding the loss component), the loss component, and the LIC, and (b) the estimates of the PV of future cash flows, the RA, and the CSM.
- Expected recognition of the CSM in profit or loss in appropriate time bands.
- Effect of contracts initially recognized in the period (new business), including the CSM and onerous contracts.
- Methods, inputs, and assumptions: discount rates, RA technique and confidence level, estimation approach.
- Sensitivity analysis of the effect of reasonably possible changes in risk variables on profit or loss and equity, and information on concentrations of insurance and financial risks.
- Transition disclosures: approaches applied and amounts of the CSM and insurance revenue recognized under each approach.

### Transition

| Approach | Description | CSM at transition |
| --- | --- | --- |
| Full retrospective approach (FRA) | Apply IFRS 17 as if it had always applied | Computed from initial recognition forward |
| Modified retrospective approach (MRA) | Permitted if FRA is impracticable. Uses reasonable and supportable information, aims to approach FRA outcome as closely as possible | Estimated using prescribed modifications |
| Fair value approach (FVA) | Used if FRA is impracticable and MRA not elected or not available | Fair value of the group (IFRS 13) less fulfilment cash flows |

The transition date is the beginning of the annual reporting period immediately preceding the date of initial application (January 1, 2022 for calendar-year entities applying IFRS 17 from January 1, 2023). The December 2021 amendment allows a classification overlay for financial assets when applying IFRS 17 and IFRS 9 for the first time to eliminate accounting mismatches in comparatives.

### Worked Example 1: GMM Initial Recognition and First-Year Rollforward

**Example**

A group of contracts is issued on January 1, 20X1 with a three-year coverage period. Amounts are in currency units (CU).

- Premium received on day 1: CU 1,000.
- Directly attributable acquisition cash flows paid on day 1: CU 50.
- Expected claims and expenses paid at the end of each year: CU 280 (year 1), CU 300 (year 2), and CU 320 (year 3).
- Discount rate: 5% (flat curve and locked-in rate).
- Risk adjustment at initial recognition: CU 30, released straight-line at CU 10 per year. (For simplicity, the RA unwinding is ignored.)
- Coverage units are equal in each year (no lapses).

**Step 1: Initial measurement**

| Component | CU |
| --- | --- |
| PV of year-1 claims: 280 / 1.05 | 266.7 |
| PV of year-2 claims: 300 / 1.05² | 272.1 |
| PV of year-3 claims: 320 / 1.05³ | 276.4 |
| PV of claims | 815.2 |
| Acquisition cash flows | 50.0 |
| PV of outflows | 865.2 |
| PV of premium inflow | (1,000.0) |
| Risk adjustment | 30.0 |
| **Fulfilment cash flows (net inflow)** | **(104.8)** |
| **CSM** | **104.8** |
| LRC at initial recognition | 0.0 |

The group is not onerous because the fulfilment cash flows are a net inflow. No day-one profit is recognized, and the unearned profit of CU 104.8 is carried in the CSM.

After the day-1 cash settlement (premium of 1,000 received and acquisition costs of 50 paid), the LRC equals fulfilment cash flows of 845.2 (PV of claims 815.2 plus RA 30.0) plus CSM 104.8, which equals CU 950.0.

**Step 2: Year-end experience and estimate changes**

- Actual year-1 claims paid: CU 290 (CU 10 above expectation).
- Expected claims for year 2 are revised to CU 310 and for year 3 to CU 330 (each CU 10 higher). Current discount rates remain 5%.

**Step 3: CSM rollforward for year 1**

| Movement | CU |
| --- | --- |
| Opening CSM | 104.80 |
| Interest accretion at locked-in rate: 5% × 104.80 | 5.24 |
| Change in fulfilment cash flows relating to future service: 10 / 1.05 + 10 / 1.05² | (18.59) |
| CSM before release | 91.44 |
| Release: 1/3 of 91.44 (one of three equal coverage units) | (30.48) |
| **Closing CSM** | **60.96** |

The CU 10 claims overrun in year 1 relates to current service and goes to profit or loss. It does not adjust the CSM.

**Step 4: Profit or loss for year 1**

| Line | CU |
| --- | --- |
| Expected claims and expenses | 280.00 |
| RA release | 10.00 |
| CSM release | 30.48 |
| Allocation of acquisition cash flows (50 / 3) | 16.67 |
| **Insurance revenue** | **337.15** |
| Incurred claims | (290.00) |
| Amortization of acquisition cash flows | (16.67) |
| **Insurance service expenses** | **(306.67)** |
| **Insurance service result** | **30.48** |
| Unwinding of discount on PV of claims: 5% × 815.2 | (40.76) |
| Interest accretion on CSM | (5.24) |
| **Insurance finance expense** | **(46.00)** |

The insurance service result of CU 30.48 equals the CSM release (30.48) plus RA release (10.00) less the claims experience variance (10.00).

**Output**

Closing position at December 31, 20X1:

| Component | CU |
| --- | --- |
| PV of future claims at 5%: 310 / 1.05 + 330 / 1.05² | 594.6 |
| Risk adjustment (30 − 10) | 20.0 |
| Fulfilment cash flows | 614.6 |
| CSM | 61.0 |
| **LRC** | **675.5** |

Reconciliation check: the liability fell from 950.0 to 675.5 (a decrease of 274.5) while the entity paid claims of 290.0 in cash. The change in equity before investment income on backing assets is therefore −290.0 + 274.5 = −15.5, which equals the insurance service result of 30.48 less the insurance finance expense of 46.00 (−15.52, rounding aside). Investment income on the assets backing the liability is accounted for under IFRS 9 and sits outside IFRS 17.

**Onerous variant:** suppose instead that the revised future claims increased the fulfilment cash flows relating to future service by a PV of CU 140. The CSM before this adjustment is 104.80 + 5.24 = 110.04. The CSM is reduced to zero, and the excess of 29.96 is recognized immediately in insurance service expenses as a loss and included in a loss component. No CSM is released in later periods until the loss component is reversed.

### Worked Example 2: VFA CSM Movement

**Example**

A group of participating contracts has opening CSM of CU 80. The entity retains 10% of the return on the underlying items, and the contracts have four years of coverage remaining at the start of the period (equal coverage units). The fair value of the underlying items rises by CU 60 during the year. Expected fixed administration costs (not varying with the underlying items) increase by a PV of CU 4 for future service.

| Movement | CU |
| --- | --- |
| Opening CSM | 80.0 |
| Entity share of change in fair value of underlying items: 10% × 60 | 6.0 |
| Change in non-varying fulfilment cash flows relating to future service | (4.0) |
| CSM before release | 82.0 |
| Release: 82.0 / 4 coverage units | (20.5) |
| **Closing CSM** | **61.5** |

There is no accretion line under the VFA. Investment performance reaches the CSM through the entity's share of the underlying items.

### Worked Example 3: PAA

**Example**

A one-year policy is issued on October 1, 20X1 with a CU 1,200 premium received at inception and CU 120 of acquisition cash flows paid at inception. The reporting date is December 31, 20X1 (three months of coverage). Revenue is recognized on a passage-of-time basis.

| Item | Capitalize acquisition cash flows | Expense acquisition cash flows immediately |
| --- | --- | --- |
| Premium received | 1,200 | 1,200 |
| Acquisition cash flows | (120) | Expensed (120) at inception |
| Insurance revenue: 3/12 × 1,200 | (300) | (300) |
| Amortization of acquisition cash flows: 3/12 × 120 | 30 | Not applicable |
| **LRC at December 31, 20X1** | **810** | **900** |

The expensing election is available for groups with a coverage period of one year or less. The entity must also assess whether facts and circumstances indicate the group is onerous and, if so, compare the LRC with the fulfilment cash flows for remaining coverage.

### Forensic Accounting Perspective

The CSM defers profit, absorbs estimate changes, and is released through judgmental drivers, so it is a natural channel for earnings management and misstatement.

#### Key Judgment Areas and Risks

| Area | Possible manipulation or error | Forensic procedure |
| --- | --- | --- |
| Level of aggregation | Grouping profitable and onerous contracts together to avoid loss recognition | Review portfolio definitions, grouping criteria, and the onerous test at initial recognition |
| Coverage unit pattern | Front-loading or back-loading release to manage reported profit | Recompute release, test the quantity-of-benefits driver and the treatment of lapses, and compare with peers |
| Future-service estimate changes | Favorable assumption changes that increase CSM, or deferral of adverse changes | Back-test assumptions (lapse, mortality, expenses) against actual experience and claims development |
| Classification of changes | Treating current-service variances as future-service (or the reverse) | Trace experience variances to P&L versus CSM using the standard's criteria |
| Risk adjustment | Lowering the confidence level to increase profit | Review disclosed confidence level over time and its sensitivity to assumptions |
| Discount rates | Illiquidity premium increases to lower the liability. Misapplying the locked-in rate | Compare curves to market data and peers, and test the locked-in rate weighting |
| Model classification | Selecting the VFA or GMM, or applying the PAA, to alter income pattern | Test the direct participation criteria and the PAA eligibility documentation |
| Contract boundary | Including or excluding renewal cash flows to adjust CSM | Review boundary assessments and renewal assumptions |
| Reinsurance held | Overstated loss-recovery component or ignoring non-performance risk | Test the proportionate coverage conditions and counterparty credit assumptions |
| Transition | Choosing the FVA to reset the CSM lower or higher than a retrospective view | Compare transition CSM to new business CSM margins and peers, and review the quality of data |
| Acquisition cash flow asset | Insufficient recoverability testing for expected renewals | Re-perform recoverability assessments |

#### Red Flags

1. CSM growth far exceeding new business CSM and accretion, which suggests repeated favorable estimate changes.
2. Stable or rising CSM release rates despite shrinking in-force coverage.
3. Persistent favorable assumption changes without corresponding experience.
4. Falling RA confidence level or RA-to-fulfilment cash flow ratio without a change in risk profile.
5. Unusually large OCI recognition relative to peers or unexplained policy changes in the IFIE presentation.
6. A new business CSM margin that diverges materially from product pricing or industry norms.
7. Late changes in models, assumptions, or aggregation shortly before reporting dates.
8. Disclosures of "adjusted" metrics (for example, operating profit or CSM-based measures) that are not reconcilable to the IFRS 17 statements. [Where reported alongside IFRS statements, entities should consider applicable alternative performance measure rules.]

#### Analytical Procedures

1. **CSM rollforward re-performance:** recompute each movement (new business, accretion, future-service changes, release) from actuarial model outputs.
2. **Coverage unit testing:** verify the quantity-of-benefits driver and the expected duration, and test lapse and persistency assumptions.
3. **Experience analysis:** compare expected versus actual claims, lapses, and expenses by cohort and test for systematic bias.
4. **Assumption governance:** review actuarial committee minutes and approvals, and the consistency of assumptions across valuation, pricing, capital, and planning.
5. **Peer benchmarking:** compare CSM-to-liability ratios, new business margins, RA confidence levels, and discount curves.
6. **Model and data validation:** test reconciliations from policy administration data to actuarial models and to the general ledger.
7. **Sensitivity and scenario analysis:** quantify the effect of reasonable changes in key assumptions on the CSM, profit, and equity.
8. **Disclosure consistency:** compare CSM expected-recognition disclosures with the pattern implied by the in-force book.

### Common Pitfalls

1. Applying the CSM to current-service experience variances instead of recognizing them in profit or loss.
2. Using the wrong discount rate for CSM adjustments (current rather than the locked-in rate under the GMM).
3. Applying the GMM to contracts that meet the direct participation criteria, which are required to use the VFA.
4. Offsetting profitable and onerous contracts within a group, or failing to establish and unwind the loss component correctly.
5. Ignoring investment components when computing insurance revenue and expenses.
6. Applying the PAA without a documented eligibility assessment (where the coverage period exceeds one year).
7. Failing to reflect the entity's share of underlying items correctly in the VFA CSM when assets are held through consolidated vehicles.
8. Inconsistent treatment of coverage unit discounting across groups.
9. Not recognizing a loss-recovery component for qualifying reinsurance held.
10. Weak data lineage between source systems and actuarial models.

### Developments and Considerations

- Entities have reported under IFRS 17 since annual periods beginning January 1, 2023. The IASB has been conducting or preparing a post-implementation review of IFRS 17. [Verify the current status and any proposed amendments.]
- Supervisory and market focus has included coverage unit determination, discount rate and RA methodology, transition choices, and the consistency of CSM-based performance metrics.
- Entities that are foreign private issuers reporting under IFRS as issued by the IASB can file IFRS 17 financial statements with the SEC without reconciliation to U.S. GAAP, subject to staff review. [Verify the applicable filing requirements.]

**Conclusion**

IFRS 17 measures insurance contracts at the present value of expected cash flows plus a risk adjustment, and defers any unearned profit in the CSM. The GMM, VFA, and PAA differ mainly in how they treat the discount rate, financial market changes, and the pattern of profit release. Correct application depends on the aggregation structure, the discount curves, the risk adjustment, the coverage unit pattern, and the classification of estimate changes between the CSM and profit or loss. Preparers, auditors, and forensic accountants should treat the CSM rollforward as an integrated control and analytical tool: it ties actuarial assumptions to reported profit, and divergences between experience, assumptions, and reported margins are the primary indicators of potential bias or misstatement.

[Standard paragraph references, amendments, and regulatory positions reflect the author's understanding as of the preparation date and may change through IASB, IFRS Interpretations Committee, or regulatory action. Verify against the current IFRS 17 text and jurisdictional endorsements before relying on them for a specific reporting period.]

**Related Topics**

- IFRS 17 Transition Approaches and Fair Value Approach Mechanics
- Risk Adjustment for Non-Financial Risk Techniques and Confidence Levels
- Discount Rate Construction: Top-Down and Bottom-Up Approaches
- IFRS 17 and IFRS 9 Interaction for Insurers
- Reinsurance Contracts Held and Loss-Recovery Components
- Insurance Finance Income or Expense and the OCI Disaggregation Option
- Actuarial Model Governance and Assumption Setting
- Auditing Insurance Contract Liabilities and Critical Audit Matters
- Forensic Analytics for Reserving and CSM Manipulation