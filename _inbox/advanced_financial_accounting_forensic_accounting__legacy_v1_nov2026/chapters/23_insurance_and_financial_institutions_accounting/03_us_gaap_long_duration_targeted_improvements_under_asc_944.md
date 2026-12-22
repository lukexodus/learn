## US GAAP Long Duration Targeted Improvements under ASC 944


### Scope and Background

**Long-Duration Targeted Improvements (LDTI)** is the common name for Accounting Standards Update (ASU) 2018-12, *Financial Services, Insurance (Topic 944): Targeted Improvements to the Accounting for Long-Duration Contracts*. It is the most significant revision to US GAAP for life insurers, annuity writers, long-term care (LTC) writers and similar entities since the original insurance model was codified. It amends ASC 944 (Financial Services, Insurance), mainly subtopics 944-30 (acquisition costs), 944-40 (liabilities), and 944-80 (separate accounts).

**Refresher on foundational terms**

| Term | Concise meaning |
| --- | --- |
| Long-duration contract | A contract not expected to terminate or be fully settled within a short period, with terms fixed and guaranteed. Insurers cannot freely reprice it or cancel it in the short term. |
| Traditional contract | A long-duration contract such as term life, whole life, payout annuity, LTC or disability income. Premiums are typically fixed, and benefits are paid on insured events. |
| Limited-payment contract | A long-duration contract whose premiums are collected over a period shorter than the benefit period. |
| Universal life-type (UL-type) contract | A contract with a policyholder account balance (PAB) credited with interest and charged for expenses and cost of insurance. |
| Liability for future policy benefits (LFPB) | The reserve for expected future benefits less expected future net premiums on traditional and limited-payment contracts. |
| Deferred acquisition costs (DAC) | Capitalised incremental direct costs of acquiring contracts (for example, commissions and underwriting), amortised over time. |
| Accumulated other comprehensive income (AOCI) | The equity component holding items recognised in other comprehensive income (OCI) rather than net income. |
| Separate account | Segregated investment funds held for contract holders who bear the investment risk. |

#### Why the Standard Was Issued

Before LDTI, US GAAP for long-duration contracts had features that users and the FASB found difficult to understand and that made results hard to compare:

- Cash flow assumptions for traditional contracts were set at issue and generally **locked in**, with a provision for adverse deviation (PAD). They were reviewed only for premium deficiency.
- The discount rate was based on the expected investment yield of the underlying portfolio, not on a market rate for the liability.
- DAC for UL-type and investment contracts was amortised in proportion to estimated gross profits, and it was unlocked and impaired using complex mechanics.
- **Shadow accounting** adjusted DAC and reserves for unrealised gains on available-for-sale (AFS) assets.
- Contract guarantees with capital market exposure were measured inconsistently, as embedded derivatives, additional liabilities or off-balance-sheet exposures.

#### Standard-Setting and Effective Date Timeline

| Date | Document | Effect |
| --- | --- | --- |
| August 2018 | ASU 2018-12 | Issued the LDTI model. Original effective date was fiscal years beginning after 15 December 2020 for public business entities (PBEs). |
| November 2019 | ASU 2019-09 | Deferred the effective date (PBEs 2022; others 2024). |
| November 2020 | ASU 2020-11 | Deferred again. PBEs that are not smaller reporting companies (SRCs) adopt for fiscal years beginning after 15 December 2022. SRCs and all other entities adopt for fiscal years beginning after 15 December 2024. |
| December 2022 | ASU 2022-05 | Added a transition election for contracts derecognised through sale or disposal before the transition date. |

**Key Points**

- The **transition date** is the beginning of the earliest period presented. For a calendar-year PBE presenting three years, adopting in 2023, this is 1 January 2021. It varies with the number of periods presented.
- LDTI does not change contract classification (short-duration versus long-duration), and it does not change statutory accounting principles or risk-based capital requirements. [Inference: statutory frameworks are separate and unaffected by this ASU, but entities should confirm with their regulators.]

### The Five Targeted Improvements

| # | Area | Pre-LDTI | Post-LDTI |
| --- | --- | --- | --- |
| 1 | LFPB, traditional and limited-payment | Locked-in assumptions, PAD, expected investment yield, premium deficiency test | Assumptions updated at least annually, no PAD, cohort net premium ratio, current-rate discounting through OCI |
| 2 | Market risk benefits (MRBs) | Mixed treatment (embedded derivatives, additional liabilities, off-balance-sheet) | Single fair value model, with instrument-specific credit risk through OCI |
| 3 | DAC, VOBA, DSI, unearned revenue | Amortisation tied to premiums or gross profits, interest accretion, impairment testing | Constant-level amortisation, no interest accretion, no impairment testing |
| 4 | Shadow adjustments and related items | DAC and reserves adjusted for AFS unrealised gains | Shadow adjustments eliminated |
| 5 | Disclosure | Limited roll-forwards | Disaggregated roll-forwards, weighted-average rates, durations, judgements |

### Liability for Future Policy Benefits

#### Cohort Unit of Account

Contracts are grouped into **annual cohorts**, typically by issue year and similar product features. The net premium ratio, cash flow assumptions and remeasurement are all computed at cohort level. A cohort cannot be combined across issue years, and a profitable cohort cannot offset losses in a loss-making cohort.

#### Net Premium Ratio

The **net premium ratio (NPR)** is the proportion of gross premiums needed to fund expected benefits and related claim adjustment expenses:

$$NPR = \frac{PVB}{PVGP}$$

where $PVB$ is the present value of actual historical and expected future benefits and related claim adjustment expenses, and $PVGP$ is the present value of actual historical and expected future gross premiums. Both are discounted at the cohort's **original (locked-in) discount rate**. The NPR is capped at 100%. If expected benefits exceed expected gross premiums, the cohort is recorded as if no future profit is expected, and the shortfall is recognised as a loss in net income. This cap replaces the old premium deficiency test for these contracts. [Inference: a floor of 0% also applies as a mathematical bound.]

Net premium for a period is $NPR \times$ gross premium. Profit therefore emerges as the difference between gross and net premium, which is the premium margin.

#### Liability Formulas

At any date, the liability at the original rate and at the current rate are:

$$L^{orig}_t = PVB^{orig}_t - NPR_t \times PVGP^{orig}_t$$



$$L^{cur}_t = PVB^{cur}_t - NPR_t \times PVGP^{cur}_t$$

The NPR is always calculated at the original rate, and it is applied to present values at either rate. Interest accretes at the original rate:

$$I_t = L^{orig}_{t-1} \times r_{orig}$$

The **remeasurement gain or loss** recognised in net income is the difference between the liability under the revised NPR and the carrying amount before remeasurement:

$$RG_t = L^{rev}_t - L^{pre}_t$$

The effect of moving from the original rate to the current rate goes to OCI:

$$OCI_t = L^{cur}_t - L^{orig}_t$$

#### Assumption Updating

- **Cash flow assumptions** (mortality, morbidity, lapse, expenses) are reviewed at least annually, at the same time each year, and updated when evidence indicates a change.
- **Actual experience** flows into the NPR each reporting period.
- **PADs are prohibited.** Assumptions must be best estimates.
- Changes are applied retrospectively at cohort level. The cumulative catch-up is recognised in net income as part of the remeasurement gain or loss.

#### Discount Rate

The current discount rate is the yield on an **upper-medium grade (low-credit-risk) fixed-income instrument**, in practice commonly interpreted as single-A rated, reflecting the liability's duration characteristics. The entity maximises use of observable inputs and extrapolates beyond observable maturities. [Inference: the exact curve-construction methodology is a judgement, and practice varies.]

- The rate is updated at **each reporting date, including interim periods**, for the balance sheet measurement.
- The **original rate** used for interest accretion and the NPR is locked in at cohort issue, typically as a weighted average across the cohort's issue dates.

A rise in rates lowers the current-rate liability and produces an AOCI gain. A fall in rates raises the liability and produces an AOCI loss. For a first-order check, the OCI effect is approximately:

$$\Delta L_{OCI} \approx -D_{mod} \times \Delta y \times L$$

where $D_{mod}$ is the liability's modified duration and $\Delta y$ is the change in the discount rate.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img" aria-labelledby="lfpb1">
<title id="lfpb1">LFPB Measurement Layers (svg_diagram)</title>
<rect x="0" y="0" width="760" height="340" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">LFPB Measurement Layers (svg_diagram)</text>
<rect x="40" y="55" width="400" height="60" fill="#cfe2f3" stroke="#1f4e79" stroke-width="1.5" />
<text x="240" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">Layer 1: Liability at original rate</text>
<text x="240" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PV benefits minus NPR x PV gross premiums</text>
<rect x="500" y="55" width="220" height="60" fill="#d9ead3" stroke="#38761d" stroke-width="1.5" />
<text x="610" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Net income</text>
<text x="610" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Interest accretion, remeasurement</text>
<line x1="440" y1="85" x2="498" y2="85" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="240" y1="115" x2="240" y2="148" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="40" y="150" width="400" height="60" fill="#fce5cd" stroke="#b45f06" stroke-width="1.5" />
<text x="240" y="177" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">Layer 2: Discount rate remeasurement</text>
<text x="240" y="197" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Original rate to current upper-medium grade rate</text>
<rect x="500" y="150" width="220" height="60" fill="#efefef" stroke="#555555" stroke-width="1.5" />
<text x="610" y="177" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Other comprehensive income</text>
<text x="610" y="197" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Accumulates in AOCI</text>
<line x1="440" y1="180" x2="498" y2="180" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="240" y1="210" x2="240" y2="243" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="40" y="245" width="400" height="60" fill="#e6d9f2" stroke="#674ea7" stroke-width="1.5" />
<text x="240" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">Layer 3: Reported balance sheet liability</text>
<text x="240" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Measured at the current discount rate</text>
</svg>

```mermaid
flowchart TD
    A["Group contracts into annual issue-year cohorts"] --> B["Lock in original discount rate for the cohort"]
    B --> C["At issue: NPR = PV benefits / PV gross premiums at original rate"]
    C --> D{"NPR above 100 percent?"}
    D -- "Yes" --> E["Cap NPR at 100 percent and recognise the resulting loss"]
    D -- "No" --> F["Use computed NPR"]
    E --> G["Each reporting period: update NPR for actual experience"]
    F --> G
    G --> H["At least annually: update future cash flow assumptions, no PAD"]
    H --> I["Recompute NPR and liability at original rate"]
    I --> J["Remeasurement gain or loss to net income"]
    J --> K["Remeasure liability at current upper-medium grade rate"]
    K --> L["Difference between current and original rate measurement to OCI"]
    L --> M["Report liability at current rate on the balance sheet"]
```

#### Limited-Payment Contracts

For limited-payment contracts, gross premiums exceed net premiums over the premium-paying period, and the excess is deferred rather than recognised immediately. At issue:

$$DPL_0 = P_{gross} - NPR \times P_{gross}$$

The resulting **deferred profit liability (DPL)** is:

- Accreted with interest at the original discount rate.
- Released to income in proportion to insurance in force (for life-contingent contracts) or expected benefit payments (for annuity-type contracts).
- Kept separate from the LFPB in the roll-forward.

For example, a single-premium contract of $100,000 with an NPR of 85\% has a net premium of $85,000 and a DPL at issue of $15,000.

#### Eliminated Concepts

- **Premium deficiency (loss recognition) testing** for traditional contracts is replaced by the NPR cap.
- **Shadow adjustments** for LFPB are eliminated, and unrealised gains and losses on AFS assets no longer create reserve adjustments.

**Key Points**

- The NPR approach holds the profit margin as a **proportion of premium** at a constant level, while the retrospective catch-up trues up for experience and assumption changes.
- Discount rate effects bypass net income, which reduces the accounting mismatch with AFS assets measured through OCI. A rate-driven mismatch can still remain for liabilities and assets with different durations.

### LFPB Worked Example

**Example**

A cohort of 1,000 term-style contracts is issued on 1 January 20X1 with these assumptions:

- Gross premium of $1,000 per contract per year, paid at the start of each of three years, so $1,000,000 per year in total.
- Expected benefits paid at the end of years 1, 2 and 3 of $300,000, $400,000 and $500,000.
- Original discount rate of 4%. No lapses, for simplicity.

**Step 1: NPR at issue**

$$PVGP = 1{,}000{,}000 \times \left(1 + \frac{1}{1.04} + \frac{1}{1.04^2}\right) = 2{,}886{,}095$$



$$PVB = \frac{300{,}000}{1.04} + \frac{400{,}000}{1.04^2} + \frac{500{,}000}{1.04^3} = 1{,}102{,}782$$



$$NPR = \frac{1{,}102{,}782}{2{,}886{,}095} = 38.21\%$$

The net premium collected at issue is $0.3821 \times 1{,}000{,}000 = 382{,}102$, which is the opening liability.

**Step 2: Year 1 experience and assumption changes**

At the end of year 1, immediately after the second premium is received:

- Actual year 1 benefits were $350,000 against an expectation of $300,000.
- Future benefit assumptions are revised upward by 10%, to $440,000 for year 2 and $550,000 for year 3.
- The current single-A discount rate is 3%.

**Step 3: Carrying amount before remeasurement** (original 4% rate, original NPR)

$$382{,}102 + 15{,}284 + 382{,}102 - 350{,}000 = 429{,}488$$

**Step 4: Revised NPR**

$$NPR_{rev} = \frac{\frac{350{,}000}{1.04} + \frac{440{,}000}{1.04^2} + \frac{550{,}000}{1.04^3}}{2{,}886{,}095} = 42.70\%$$

**Step 5: Revised liability at the original rate**

$$L^{rev} = \left(\frac{440{,}000}{1.04} + \frac{550{,}000}{1.04^2}\right) - 0.4270 \times \frac{1{,}000{,}000}{1.04} = 931{,}583 - 410{,}553 = 521{,}030$$

**Step 6: Decompose the remeasurement loss**

| Component | Amount ($) |
| --- | --- |
| Actual variance only (NPR 39.88%, liability 463,471 less carrying 429,488) | 33,983 |
| Future cash flow assumption change (521,030 less 463,471) | 57,559 |
| **Total remeasurement loss (net income)** | **91,542** |

**Step 7: Roll-forward and OCI**

| Line | Amount ($) |
| --- | --- |
| Opening balance at issue (original rate) | 382,102 |
| Interest accretion at 4% (net income) | 15,284 |
| Net premium collected | 382,102 |
| Benefit payments (actual) | (350,000) |
| Carrying amount before remeasurement | 429,488 |
| Remeasurement loss (net income) | 91,542 |
| **Ending balance at original rate** | **521,030** |
| Effect of discount rate change to 3% (OCI loss) | 10,044 |
| **Ending balance at current rate** | **531,074** |

**Output**

- Net income bears interest accretion of $15,284 and a remeasurement loss of $91,542.
- OCI bears a loss of $10,044 because rates fell from 4% to 3%.
- The balance sheet liability is $531,074.

[Inference] This example is simplified: the period's net premium is shown at the original NPR and the catch-up is measured at the reporting date. Published roll-forwards often present the effect of assumption changes and experience variances on the adjusted opening balance, so line-item sequencing and amounts can differ. Actual implementations also vary by system design.

### Market Risk Benefits

#### Definition and Scope

A **market risk benefit (MRB)** is a contract or contract feature that both:

1. Protects the contract holder from other-than-nominal capital market risk, and
2. Exposes the insurer to other-than-nominal capital market risk.

Typical examples are guaranteed minimum withdrawal benefits (GMWB), guaranteed minimum income benefits (GMIB), guaranteed minimum accumulation benefits (GMAB), and many guaranteed minimum death benefits (GMDB) that guarantee an amount above the account balance. These features are often found in variable annuities and some indexed or fixed annuities.

Features that are derivatives under ASC 815 (derivatives and hedging) are scoped out. Equity-indexed crediting is the usual example, and it continues to be measured as an embedded derivative. [Inference: the precise scope boundaries, including death benefits driven predominantly by insurance risk, require contract-level analysis.]

```mermaid
flowchart TD
    A["Contract feature identified"] --> B{"Protects holder from, and exposes insurer to, other-than-nominal capital market risk?"}
    B -- "No" --> C["Not an MRB: evaluate under other long-duration guidance"]
    B -- "Yes" --> D{"Meets derivative definition under ASC 815 or other scope exception?"}
    D -- "Yes" --> E["Apply derivative or other applicable guidance"]
    D -- "No" --> F["Measure as MRB at fair value under ASC 820"]
    F --> G["Changes in fair value to net income"]
    F --> H["Instrument-specific credit risk portion to OCI"]
```

#### Measurement

- MRBs are measured at **fair value** (ASC 820, Fair Value Measurement) at each reporting date. Valuation typically uses risk-neutral stochastic projections, with policyholder behaviour assumptions (lapse, withdrawal utilisation, mortality). These are usually **Level 3** inputs.
- Fair value represents the present value of expected benefit payments in excess of the account value, less the present value of **attributed fees**:

$$FV_{MRB} = E^{Q}\left[\sum_t df_t \times (B_t - A_t)\right]$$

where $B_t$ is expected excess benefit payments, $A_t$ is attributed fees, $df_t$ is the discount factor (including the entity's non-performance risk), and $E^{Q}$ is the risk-neutral expectation.

- **Attributed fees** are the portion of total contract fees that cover the MRB. At inception they are set so the MRB's fair value is zero, but they cannot exceed the total fees collected. If the MRB would still be a liability at inception, the difference is a day-one loss. [Unverified: confirm current attributed-fee mechanics for day-one gains and losses in the codification.]
- Changes in fair value are recognised in net income, **except** changes due to **instrument-specific credit risk** (the entity's own non-performance risk), which go to OCI. Cumulative credit-risk amounts are reclassified to net income when the MRB is extinguished. [Inference: confirm reclassification mechanics at derecognition.]
- MRB assets and MRB liabilities are presented separately on the balance sheet.

#### MRB Worked Example

**Example**

A GMWB rider on a variable annuity block has an opening MRB liability of $100,000. The year's roll-forward is:

| Roll-forward line | Amount ($) |
| --- | --- |
| Opening balance | 100,000 |
| Interest accrual | 4,000 |
| Attributed fees collected | 9,000 |
| Benefit payments | (5,000) |
| Effect of changes in interest rates | 20,000 |
| Effect of changes in equity markets | (30,000) |
| Actual policyholder behaviour different from expected | 6,000 |
| Changes in future expected policyholder behaviour | 7,000 |
| **Balance before instrument-specific credit risk** | **111,000** |
| Effect of changes in instrument-specific credit risk | (8,000) |
| **Ending balance** | **103,000** |

**Output**

- The $8,000 reduction comes from the entity's own credit spread widening, which lowers the fair value of its liability. It is recognised in OCI as a gain.
- Other fair value movements are recognised in net income. A decrease in rates produced a loss, and an equity rally produced a gain.
- The presentation of attributed fees, benefit payments and interest accrual in income varies by entity. This table shows the balance sheet roll-forward, not the income statement.

The MRB approach does not use the shadow-accounting mechanics that previously applied to some of these guarantees.

#### Reinsurance of MRBs

Ceded MRBs are measured at fair value on a basis consistent with the underlying MRB and are presented separately. Reinsurance recoverables are subject to expected credit loss allowances under ASC 326 (credit losses on financial instruments).

### DAC, VOBA, DSI and Unearned Revenue

#### Amortisation Model

**Deferred acquisition costs (DAC)**, **value of business acquired (VOBA)**, **deferred sales inducements (DSI)** and **unearned revenue liabilities (URL)** are amortised on a **constant-level basis** over the expected term of the related contracts. Key features:

- **Not tied to premiums or gross profits.** The basis is a measure such as policies in force, face amount, or other constant-level units, aligned to the benefit period, applied at cohort level.
- **No interest accretion** on the balance.
- **No impairment test.** Under LDTI the balances are not separately tested for impairment, although they remain subject to the liability measurement of the related contracts. [Inference]
- **Unexpected terminations** are recognised in the period they occur, and assumption changes about future terminations are applied **prospectively** without a catch-up.
- Capitalisation of incremental direct acquisition costs continues unchanged.

A general amortisation formula is:

$$A_t = DAC_{t-1} \times \frac{U_t}{U_t + \sum_{k>t} E_k}$$

where $U_t$ is actual units in period $t$ (for example, policy-years in force) and $E_k$ are expected future units.

**Example**

A cohort has capitalised DAC of $600,000 with expected policy-years in force of 9,500, 8,500 and 7,500 in years 1 to 3. Year 1 actual policy-years were 9,300. Assumptions for years 2 and 3 are then revised for higher lapses, to 7,800 and 6,700. Assume year 2 experience matches the revised expectation.

| Year | Calculation | Amortisation ($) | Closing DAC ($) |
| --- | --- | --- | --- |
| 1 | 600,000 x 9,300 / (9,300 + 8,500 + 7,500) | 220,553 | 379,447 |
| 2 | 379,447 x 7,800 / (7,800 + 6,700) | 204,116 | 175,331 |
| 3 | Remaining balance | 175,331 | 0 |

**Output**

- Amortisation totals $600,000 across three years.
- The year 1 shortfall in policy-years reduced the numerator, and the revised lapse assumptions changed the later pattern prospectively. No catch-up was booked.
- The amortisation basis is a policy election subject to disclosure. The allowed methods and behaviour can vary across entities.

### Policyholder Account Balances and Separate Accounts

#### Policyholder Account Balances

For UL-type and investment contracts, the **policyholder account balance** continues to be measured at the account value (deposits plus credited interest less charges). LDTI refines the surrounding framework:

- Separate disclosure of PAB roll-forwards, weighted-average crediting rates, cash surrender value, net amount at risk, and ranges of guaranteed minimum crediting rates versus current rates.
- Guarantee features meeting the MRB definition are carved out of other liability measurement and measured at fair value.
- **Additional liabilities** for insurance benefit features in UL-type contracts, such as no-lapse guarantees, continue to be recognised using an approach based on a benefit ratio of the present value of expected excess payments to the present value of expected assessments:

$$BR = \frac{PV(\text{excess payments})}{PV(\text{assessments})}$$

These additional liabilities follow updated assumptions with cohort-level retrospective catch-up recognised in net income. [Unverified: the specific discount rate and OCI treatment for these liabilities. Confirm in ASC 944-40 before applying.]

#### Separate Accounts

Separate account assets continue to be measured at fair value, and the related liabilities reflect the contract holder's interest in those assets. Guarantees provided by the general account are evaluated separately, generally as MRBs. Separate account roll-forwards are among the new disclosures.

### Transition

#### Methods

| Element | Modified retrospective (default) | Full retrospective (permitted) |
| --- | --- | --- |
| LFPB (traditional, limited-payment) | Cohort opening balances established at the transition date with specified simplifications. Remeasurement at the transition-date discount rate goes to opening AOCI. [Unverified: confirm how the original discount rate is determined for in-force contracts under ASC 944-40-65-2.] | Restate as if LDTI had always applied, using historical information |
| MRBs | Measured at fair value at transition. The difference from prior carrying amounts goes to opening retained earnings, except the instrument-specific credit risk portion, which goes to AOCI. | Restate retrospectively |
| DAC, VOBA, DSI, URL | Existing balances (excluding shadow adjustments) amortised prospectively on the new basis | Restate as if the new basis had always applied |
| Shadow adjustments | Eliminated through opening AOCI | Eliminated retrospectively |

- Entities can elect **full retrospective** transition, though most use the modified retrospective method because of data constraints. [Inference]
- **ASU 2022-05** allows an entity to elect, on a transaction-by-transaction basis, not to apply LDTI to contracts that were derecognised through sale or disposal before the transition date.
- Adoption produces a one-time adjustment to opening equity, with movements between retained earnings and AOCI.

### Presentation and Disclosure

| Area | Principal disclosures |
| --- | --- |
| LFPB | Roll-forwards of the present value of expected net premiums and expected future benefits, weighted-average duration, original and current discount rates, undiscounted expected gross premiums and benefits, revenue and interest recognised |
| DPL | Roll-forward showing accretion and release |
| MRBs | Roll-forward by asset and liability, including the effect of credit-risk changes, fair value hierarchy information, net amount at risk, attained age |
| PAB | Roll-forward, weighted-average crediting rate, cash surrender value, ranges of guaranteed minimum rates |
| DAC, DSI, URL | Roll-forwards by major product category |
| Separate accounts | Roll-forwards and reconciliation of assets to liabilities |
| Judgements | Significant inputs, methods and changes, plus reconciliation to the balance sheet |

**Income statement**: remeasurement gains and losses and interest accretion on the LFPB are shown as identifiable items, and MRB fair value changes are presented separately from policy benefits.

**AOCI components after LDTI**: AFS unrealised gains and losses, discount rate effects on LFPB, instrument-specific credit risk on MRBs, and other items such as hedges and pensions. DAC and reserve shadow adjustments no longer appear.

### Interaction With Other Guidance

| Standard | Interaction |
| --- | --- |
| ASC 815 | Equity-indexed and other derivative-type features remain embedded derivatives and are excluded from MRBs |
| ASC 820 | Governs MRB fair value measurement and hierarchy disclosure |
| ASC 326 | Expected credit losses on reinsurance recoverables |
| ASC 740 | Deferred taxes recomputed. Tax effects of OCI items are recorded in OCI. |
| ASC 944-80 | Separate account measurement and roll-forwards |
| IFRS 17 (*Insurance Contracts*, the IASB's insurance model) | See comparison below |

#### Comparison With IFRS 17

IFRS 17 measures insurance contracts using fulfilment cash flows, a risk adjustment and a contractual service margin (CSM, the unearned profit of a group of contracts).

| Dimension | LDTI | IFRS 17 |
| --- | --- | --- |
| Unit of account | Annual issue-year cohort | Portfolio, annual cohort and profitability group |
| Profit pattern | Constant NPR margin, no CSM | CSM released over coverage units |
| Risk adjustment | None | Explicit risk adjustment for non-financial risk |
| Discount rate | Original rate for accretion, current upper-medium grade rate through OCI | Current rate with OCI option, locked-in rate for some measurement |
| Guarantee features | MRBs at fair value | Variable fee approach or general model |
| Loss recognition | NPR cap | Onerous contract loss |
| Acquisition costs | DAC amortised constant-level | Insurance acquisition cash flows allocated to groups |

### Judgement Areas

- **Discount curve construction**: selection of the single-A index or portfolio, extrapolation beyond observable maturities, and consistency with the liability duration.
- **Cohort definition**: grouping inside the issue year, and consistent application over time.
- **Assumption review timing**: annual review timing, and what triggers an off-cycle update.
- **MRB valuation**: stochastic model design, behavioural assumptions, volatility surfaces, own-credit spread and attributed fee allocation.
- **DAC basis**: choice between policy count, face amount or other basis, and unexpected termination treatment.

### Forensic Accounting Perspective

LDTI introduces judgement-heavy estimates that move through net income and OCI, so it creates earnings management and misclassification risks.

| Indicator | Possible implication | Forensic procedure |
| --- | --- | --- |
| Persistent favourable remeasurement gains | Optimistic assumption updates | Compare assumption updates to emerging experience, peer data and prior-year disclosures |
| NPR just below 100% across several cohorts | Avoidance of loss recognition | Recompute NPR by cohort with independent assumptions, and test cohort definitions |
| Discount rate curve differs from market single-A yields | Understated liability or manipulated OCI | Reconcile to an independent index and test curve changes against market |
| OCI effect inconsistent with duration x yield change | Model or data error | Apply $\Delta L_{OCI} \approx -D_{mod} \times \Delta y \times L$ and investigate large differences |
| Large Level 3 MRB movements not explained by market | Valuation model bias | Rebuild the MRB valuation for a sample block and test behavioural assumptions |
| Heavy classification of guarantees as non-MRB | Avoiding fair value volatility | Review contract terms against the MRB definition and scope exceptions |
| Large gains attributed to own credit risk in OCI | Misattribution of fair value changes between net income and OCI | Test the instrument-specific credit risk calculation and spreads used |
| Changes in the DAC amortisation basis | Smoothing of expense | Review policy documentation and recompute amortisation |
| Adjusted operating earnings excluding MRB or remeasurement items | Non-GAAP presentation distortion | Reconcile to GAAP net income and review consistency across periods under SEC non-GAAP rules |
| Related-party or funds-withheld reinsurance of MRB blocks | Transferring volatility or hiding exposure | Examine ceded MRB measurement and counterparty credit |
| Unusual use of transition elections | Selective application of transition relief | Review the ASU 2022-05 election documentation and transition-date measurement support |

**Key Points**

- Recompute roll-forwards (LFPB, MRB, DAC) and tie disclosures to the primary statements. Inconsistency between the two is itself a red flag.
- Test the documentation dates for policy elections and assumption approvals.
- Compare assumption change patterns across periods and against peers where public disclosures allow.

### Common Pitfalls

- Treating the discount rate used for interest accretion and the NPR as the **current** rate. They use the original rate.
- Taking discount rate effects through net income instead of OCI.
- Building a PAD into assumptions.
- Computing NPR at a level coarser than the annual cohort, or offsetting cohorts.
- Applying amortisation interest or an impairment test to DAC.
- Classifying embedded derivatives (for example, indexed crediting) as MRBs, or MRBs as derivatives.
- Putting all MRB fair value changes in net income without separating instrument-specific credit risk.
- Making DAC catch-ups for revised termination assumptions, when they are prospective.
- Ignoring shadow adjustment elimination in the transition-date equity bridge.

**Conclusion**

LDTI replaces a locked-in, premium- and profit-driven model with a more current and transparent one. The LFPB for traditional contracts is remeasured with updated assumptions at cohort level, with market-rate effects routed through OCI. MRBs are reported at fair value, with the entity's own credit risk in OCI. DAC is amortised in a simpler constant-level way, and shadow accounting is removed. The result is greater sensitivity of reported liabilities and net income to experience and markets, supported by more granular roll-forward disclosures. The standard relies heavily on estimates, so rigorous review of cohort definitions, discount curves, assumption updates, MRB models and amortisation policies is central to both preparers and forensic reviewers.

**Related Topics**

- Short-duration contract accounting: unearned premium and claims liabilities
- Insurance contract measurement under IFRS 17: premium allocation and variable fee approaches
- ASC 815 embedded derivatives in insurance and annuity contracts
- ASC 820 fair value measurement and Level 3 valuation models for MRBs
- Reinsurance accounting: ceded balances, funds withheld and credit losses under ASC 326
- Principle-based reserving and statutory accounting for life insurers
- Deferred taxes and AOCI under ASC 740 for insurers
- Non-GAAP performance measures of insurers (adjusted operating earnings)
- Insurance reserve adequacy analytics and actuarial review

**Next Steps**

- Build a cohort-level LFPB model with NPR, remeasurement and OCI calculations, and test sensitivity to rate and assumption changes.
- Extend the MRB example with a stochastic valuation and an own-credit-risk calculation.
- Practise recomputing roll-forwards from an insurer's published LDTI disclosures and tying them to the primary statements.
- Study the transition footnotes of insurers that adopted LDTI to compare the opening balance effects across AOCI and retained earnings.