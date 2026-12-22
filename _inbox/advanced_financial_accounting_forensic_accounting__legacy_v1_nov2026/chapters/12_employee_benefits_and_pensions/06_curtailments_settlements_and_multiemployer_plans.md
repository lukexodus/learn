## Curtailments, Settlements, and Multiemployer Plans


### Scope and Core Framework

This topic covers three situations that change how a sponsor accounts for a **defined benefit (DB) plan**:

- **Settlements**, which transfer part or all of the obligation out of the sponsor's responsibility.
- **Curtailments**, which reduce expected future service or benefit accrual.
- **Multiemployer plans**, in which several unrelated employers pool plan assets and obligations.

The frameworks are:

- **US GAAP:** ASC 715-30 (pension settlements and curtailments), ASC 715-60 (other postretirement benefits, which use parallel rules), ASC 715-80 (multiemployer plans), and ASC 450 (contingencies, for withdrawal liabilities).
- **IFRS:** IAS 19 *Employee Benefits* (settlements, past service cost including curtailments, multi-employer plans, group plans) and IAS 37 (restructuring provisions and contingent liabilities).

Paragraph references reflect the standards as commonly published. Verify against current text, the jurisdiction's pension regulation, and the plan documents. Behavior of actuarial software and entity policy elections may vary.

| Term | Definition |
| --- | --- |
| **Settlement (US GAAP)** | A transaction that is an irrevocable action, relieves the employer (or the plan) of primary responsibility for a pension obligation, and eliminates significant risks related to the obligation and to the assets used to effect the settlement |
| **Settlement (IFRS)** | A transaction that eliminates all further legal or constructive obligation for part or all of the benefits under a DB plan, other than payments to or on behalf of employees under plan terms and included in the actuarial assumptions |
| **Curtailment (US GAAP)** | An event that significantly reduces the expected years of future service of present employees, or eliminates for a significant number of employees the accrual of defined benefits for some or all of their future service |
| **Curtailment (IFRS)** | A significant reduction by the entity in the number of employees covered by a plan. It is treated as a source of past service cost, usually negative |
| **PBO / DBO** | Projected benefit obligation (US GAAP) / defined benefit obligation (IFRS) |
| **AOCI** | Accumulated other comprehensive income, which holds unamortized net gains or losses and prior service cost or credit under US GAAP |
| **Prior service cost (PSC)** | Cost of benefit improvements for past service, recognized in OCI and amortized under US GAAP |
| **Multiemployer plan** | A plan to which two or more unrelated employers contribute, usually under collective bargaining agreements (CBAs), with pooled assets that may be used for employees of any contributing employer |
| **Withdrawal liability** | An employer's share of the plan's unfunded vested benefits, assessed when it ceases or significantly reduces its obligation to contribute |
| **UVB** | Unfunded vested benefits: vested benefits of the plan in excess of plan assets, measured on the plan's actuarial basis |
| **PPA zone status** | Funding classification of a US multiemployer plan under the Pension Protection Act of 2006 (green, yellow, orange, red) |
| **Pension risk transfer (PRT)** | Lump-sum windows, buy-outs, and buy-ins that move longevity, investment, and interest rate risk to participants or insurers |

#### Event Classification

```mermaid
flowchart TD
    A["Event affecting a DB plan"] --> B{"Irrevocably relieves primary responsibility for part or all of the obligation and eliminates significant risks?"}
    B -- "Yes" --> S["Settlement: gain or loss recognition rules apply"]
    B -- "No" --> C{"Insurance contract kept as a plan asset with the employer still obligated?"}
    C -- "Yes" --> BI["Buy-in or similar: plan asset at fair value, not a settlement"]
    C -- "No" --> D{"Significantly reduces expected future service or eliminates benefit accrual for a significant number of employees?"}
    D -- "Yes" --> CU["Curtailment: PSC write-off and PBO change"]
    D -- "No" --> E{"Change in the benefit formula for past service?"}
    E -- "Yes" --> PA["Plan amendment: prior service cost or credit"]
    E -- "No" --> R["Routine event: ordinary benefit payments or assumption changes"]
```

**Key Points**

- Classification drives timing and presentation, so it is the first analytical step.
- A single transaction can combine events. A full plan termination typically involves both a curtailment and a settlement.
- Insurance contracts require reading the contract terms to decide between plan asset (buy-in) and settlement (buy-out).

### Settlements

#### US GAAP Accounting (ASC 715-30-35)

Typical settlements:

- Lump-sum cash payments to participants in satisfaction of their accrued benefits.
- Purchase of **nonparticipating annuity contracts** for vested benefits.

Rules:

- **Participating annuity contracts** qualify as settlements only if the employer does not retain significant risk. The cost of the settlement is the purchase price less the amount attributed to the participation right, which remains a plan asset [Inference: classification depends on contract terms].
- **Regular lump-sum payments** count as settlements under US GAAP, unlike IFRS. They enter the annual threshold test.

**Threshold test.** Settlement accounting is required for a plan in a year when the cost of all settlements for that plan exceeds the sum of that plan's service cost and interest cost for the year:

$$\text{Settlement cost}_{year} > SC_{year} + IC_{year}$$

Entities commonly adopt a consistently applied policy of applying settlement accounting even when the threshold is not exceeded [Inference: confirm the policy against the codification and the entity's disclosures].

**Recognition.** The maximum gain or loss subject to recognition equals the net gain or loss in AOCI, plus any net gain or loss arising from remeasuring the PBO and plan assets at the settlement date, plus any remaining unrecognized transition asset. **Unamortized prior service cost is not recycled on a settlement.** The employer recognizes a pro rata portion equal to the percentage reduction in the PBO:

$$\text{Settlement G/L} = \frac{PBO_{settled}}{PBO_{before}} \times \text{Net G/L in AOCI}_{at\ settlement}$$

Mechanics:

- Plan assets and the PBO are remeasured at the settlement date so the gain or loss is measured on current values.
- Cost for the rest of the year (service cost, interest cost, expected return) is generally recomputed using the updated measurement [Inference: practice for post-remeasurement cost varies by entity].
- The settlement entry itself does not change funded status. It moves an amount from AOCI to earnings.
- Under ASU 2017-07, settlement gains and losses are presented outside operating income with the other components of net periodic benefit cost.
- Entities using **mark-to-market (MTM)** accounting have no deferred AOCI balance to recycle, so settlement effects are largely limited to the remeasurement they already record.

#### IFRS Accounting (IAS 19.99, 101A, 109-110, 122A-123A)

$$\text{Settlement G/L} = DBO_{settled} - \left(\text{Plan assets transferred} + \text{Other payments made directly by the entity}\right)$$

A positive result is a gain.

- The gain or loss is recognized in **profit or loss** when the settlement occurs.
- Before measuring it, the entity remeasures the net defined benefit liability (asset) using current fair values and current assumptions.
- Following the 2018 amendment to IAS 19, the **effect of the asset ceiling is ignored** when determining settlement gains and losses and past service cost. Changes in the effect of the asset ceiling after the event are recognized in OCI.
- After the event, **current service cost and net interest** for the rest of the period use the updated assumptions and the updated net liability.
- Routine payments made under plan terms and already reflected in the actuarial assumptions are **not** settlements.
- If an insurance policy does not meet the plan asset definition, a reimbursement right may be recognized as a separate asset (IAS 19.116-119). Whether a transaction is a settlement turns on whether the entity's obligation is eliminated.

#### Risk Transfer Structures

| Structure | Obligation extinguished? | Typical accounting |
| --- | --- | --- |
| **Lump-sum window** | Yes, for participants who accept | Settlement under both frameworks, since a one-time offer is not a routine payment |
| **Buy-out (nonparticipating annuity, plan or employer pays insurer)** | Yes | Settlement. The gain or loss is the settlement price versus the obligation (IFRS), or a pro rata AOCI recycle (US GAAP) |
| **Buy-in (policy held by the plan, plan remains obligated)** | No | Policy is a plan asset at fair value, or a reimbursement right if it fails the qualifying tests. The difference from the obligation flows through remeasurements (IFRS) or gains and losses (US GAAP) |
| **Participating annuity** | Depends on retained risk | Evaluate contract terms. Part may be a settlement and part a plan asset |
| **Plan termination** | Yes | Settlement and curtailment, with all related amounts recognized [Inference: the sequence (curtailment first, then settlement) is commonly applied, so verify] |

**Key Points**

- US GAAP uses a threshold test and a pro rata AOCI recycle. IFRS recognizes the price-versus-obligation difference immediately.
- Under US GAAP, lump sums count toward the threshold. Under IFRS, routine lump sums are not settlements.
- A settlement does not change funded status itself. It changes the timing of earnings recognition.

### Curtailments

#### Triggering Events

| Event | Curtailment? |
| --- | --- |
| Plant closure or discontinued operation that terminates many covered employees earlier than expected | Usually yes |
| **Hard freeze** (no further benefit accrual for all or a significant number of employees) | Yes, if significant |
| **Soft freeze** (closed to new entrants, existing members continue to accrue) | Generally no, because accrual of current employees is unaffected [Inference: facts determine significance] |
| Early retirement or voluntary severance program with benefit enhancements | Special or contractual termination benefits, and possibly a curtailment |
| Plan amendment that reduces future accrual rates for a significant number of employees | Possibly, if it eliminates accrual of defined benefits for a significant number of employees |

#### US GAAP Accounting (ASC 715-30-35)

A curtailment can produce two effects, and they are measured separately.

**1. Prior service cost write-off (loss).** The portion of unamortized prior service cost in AOCI associated with years of service no longer expected to be rendered is recognized as a curtailment loss.

$$\text{Curtailment loss}_{PSC} = PSC_{unamortized} \times \frac{\text{Service years eliminated}}{\text{Expected remaining service years}}$$

**2. Change in the PBO.** A decrease in the PBO is offset first against any unrecognized net loss in AOCI, and only the excess is a curtailment gain. Symmetrically, an increase in the PBO is offset first against any unrecognized net gain, and only the excess is a loss.

$$\text{Curtailment gain} = \max\left(0,\ \Delta PBO_{decrease} - \text{Net loss}_{AOCI}\right)$$

Timing:

- A **curtailment loss** is recognized when the curtailment is probable and the effects can be reasonably estimated.
- A **curtailment gain** is recognized when the related employees terminate or the plan suspension or amendment is adopted, that is, when realized.
- Gains and losses from a single event are combined to determine the net amount.
- After a curtailment, the amortization period for remaining prior service cost and net gains and losses reflects the changed service profile [Inference: a revised average remaining service period is typically applied].
- Curtailment effects are presented outside operating income under ASU 2017-07. Special and contractual termination benefits are also recognized as part of the cost but their income statement classification requires reading the standard and the facts [Inference].

#### IFRS Accounting (IAS 19.102-105, 99)

- A curtailment is a source of **past service cost**. A significant reduction in covered employees usually decreases the DBO, which produces **negative past service cost** (a gain).
- Past service cost is recognized in profit or loss at the **earlier** of: when the plan amendment or curtailment occurs, and when the entity recognizes related restructuring costs (IAS 37) or termination benefits.
- Recognition does not depend on vesting.
- The entity remeasures the net defined benefit liability (asset) with current assumptions and fair values before measuring the effect, and ignores the asset ceiling when measuring it.
- Restructuring costs recognized under IAS 37 and curtailment effects often arise together. The earlier trigger determines the recognition date.

#### Special and Contractual Termination Benefits

| Type | US GAAP trigger | IFRS (IAS 19.159-171 for termination benefits) |
| --- | --- | --- |
| **Special termination benefits** (offered for a short period, for example an early retirement window) | When employees accept the offer and the amount can be reasonably estimated | At the earlier of when the entity can no longer withdraw the offer and when it recognizes related restructuring costs |
| **Contractual termination benefits** (required by the plan terms on a specified event) | When it is probable that employees will be entitled to benefits and the amount can be estimated | Similar earlier-of rule |

**Key Points**

- US GAAP separates a PSC write-off from a PBO change and offsets the PBO change against AOCI net losses or gains before recognizing a gain or loss.
- IFRS treats the curtailment as past service cost recognized in profit or loss at the earlier of the event and related restructuring or termination recognition.
- Gains and losses may be recognized at different dates under US GAAP (probable versus realized).

### Multiemployer Plans

#### Plan Types and Why the Distinction Matters

| Plan type | Characteristics | Typical accounting |
| --- | --- | --- |
| **Single-employer** | One sponsor with its own obligation and assets | Full DB accounting |
| **Multiple-employer (US)** | Pooled administration, but each employer's assets and obligations are identifiable or allocated | Generally accounted for by each employer as a single-employer plan for its share [Inference: depends on the plan's structure] |
| **Multiemployer (US)** | Unrelated employers, commonly under CBAs, with pooled assets used for any participating employer's employees | Contributions expensed, with disclosure (ASC 715-80) |
| **Multi-employer (IFRS)** | Pooled assets of entities not under common control, with contribution and benefit levels set without regard to which entity employs the member | DB accounting for the proportionate share if information is sufficient. Otherwise DC accounting with extra disclosure (IAS 19.32-39) |
| **Group plan (IFRS)** | Entities under common control share risks | Follow the contractual agreement or stated policy for charging net cost. If none, the legal sponsor recognizes the net cost and others recognize their contribution (IAS 19.40-42) |
| **State plan (IFRS)** | Established by legislation, operated by government | Treated like a multi-employer plan (IAS 19.43-45) |

#### US GAAP Accounting (ASC 715-80)

Multiemployer plans differ from single-employer plans in three ways that drive the accounting:

- Assets contributed by one employer may be used to provide benefits to employees of other participating employers.
- If an employer stops contributing, it may be obligated to fund its share of the plan's unfunded obligation.
- If other employers stop contributing, the remaining employers may bear the unfunded obligation.

Recognition rules:

- **Net periodic pension cost** equals the contractually required contribution for the period. A liability is recognized for any contribution accrued and unpaid.
- No share of the plan's PBO, assets, or funded status is recorded on the employer's balance sheet.
- If it is probable that the employer will withdraw, or the employer has committed to a course of action (for example, a plant closure) that triggers withdrawal, ASC 450-20 or ASC 420 applies. The **withdrawal liability** is recognized when probable and reasonably estimable, and disclosed when reasonably possible.
- Whether the liability is measured on a discounted or undiscounted basis depends on policy and the timing certainty of the payments [Inference].

#### Withdrawal Liability Mechanics (US ERISA, Title IV)

These rules are statutory and amended periodically. Confirm current requirements.

- **Complete withdrawal:** the employer permanently ceases its obligation to contribute, or permanently ceases covered operations.
- **Partial withdrawal:** includes a significant decline in contribution base units, commonly tested as a drop of 70% or more, or a partial cessation such as closing a facility while continuing to contribute elsewhere.
- **Allocation:** the employer's share of the plan's UVB is determined by the plan's chosen method: presumptive, modified presumptive, rolling-5, direct attribution, or another method approved by the PBGC.
- **Payment schedule:** annual payments equal the highest contribution rate in the past 10 years multiplied by the highest three-year average of contribution base units in the same window. Payments are capped at 20 years even if the liability is not fully amortized.
- **Mass withdrawal:** when all employers withdraw or the plan terminates by mass withdrawal, the 20-year cap does not apply and reallocation liability can arise.
- **Estimates:** a plan administrator must provide an estimate of withdrawal liability on request, subject to timing and frequency limits.
- **Asset sale exemption:** a sale of assets may avoid withdrawal if the buyer assumes the contribution obligation and statutory conditions such as a bond or escrow are met (ERISA §4204).

An approximation for analytical exposure:

$$\widehat{L} \approx \frac{C_{employer}}{C_{plan}} \times UVB_{plan}$$

[Inference: this is a screening approximation. The statutory allocation depends on the method and on the contribution history, not only the current-year share.]

The payment term for a liability $L$ paid in annual installments $P$ at interest rate $i$ satisfies:

$$L = P \cdot \frac{1-(1+i)^{-n}}{i} \quad\Rightarrow\quad n = \frac{-\ln\left(1 - \dfrac{L \cdot i}{P}\right)}{\ln(1+i)}$$

#### PPA Funding Zones (US)

Zone certifications are issued annually by the plan's actuary. The details below are simplified. Confirm the thresholds and test conditions in the statute.

| Zone | Meaning (simplified) | Employer consequence |
| --- | --- | --- |
| **Green** | Neither endangered nor critical | No funding improvement obligations |
| **Yellow (endangered)** | Funded percentage below 80% or a projected funding deficiency | Funding improvement plan (FIP) |
| **Orange (seriously endangered)** | Both endangered tests failed | FIP with stronger requirements |
| **Red (critical)** | Funded percentage below 65% combined with other tests, or near-term insolvency indicators | Rehabilitation plan (RP), contribution surcharges (commonly 5% in the first year and 10% thereafter until the CBA adopts the plan schedule), possible benefit adjustments |
| **Critical and declining** | Critical status with projected insolvency within a defined horizon [Unverified: confirm the horizon] | Additional tools such as benefit suspensions and eligibility for special financial assistance programs |

Special financial assistance programs enacted in 2021 and later changed plan funding for many troubled plans. Plan-specific effects on employer exposure require plan-level review [Unverified: effect varies by plan].

#### IFRS Accounting (IAS 19.32-39, 148)

- **Multi-employer DB plan with sufficient information:** account for the entity's proportionate share of the DBO, plan assets, and cost as for any DB plan.
- **Insufficient information:** if the entity lacks sufficient information to apply DB accounting, it accounts for the plan as a DC plan and discloses the fact, the reason, the expected contributions, and information about the plan's surplus or deficit (IAS 19.34-36 and 148).
- **Contractual agreement on surplus or deficit:** if an agreement between the plan and participants determines how a surplus is distributed or a deficit funded, the entity recognizes the asset or liability that arises from that agreement (IAS 19.37-39).
- **Contingent liabilities:** where the entity may be liable for other participants' obligations, it considers IAS 37 contingent liability disclosure.
- **Withdrawal:** a withdrawal obligation is a provision when the IAS 37 criteria are met.

```mermaid
flowchart TD
    A["Plan pools assets from employers"] --> B{"Employers under common control?"}
    B -- "Yes" --> G["Group plan: follow contractual agreement or stated policy, otherwise legal sponsor recognizes net cost"]
    B -- "No" --> C{"Framework"}
    C -- "US GAAP ASC 715-80" --> U1["Expense required contributions for the period"]
    U1 --> U2{"Withdrawal probable and estimable?"}
    U2 -- "Yes" --> U3["Recognize withdrawal liability under ASC 450 or ASC 420"]
    U2 -- "Reasonably possible" --> U4["Disclose nature and estimate or state not estimable"]
    C -- "IFRS IAS 19" --> I1{"Defined benefit or defined contribution?"}
    I1 -- "Defined contribution" --> I2["Expense contributions"]
    I1 -- "Defined benefit" --> I3{"Sufficient information for proportionate share?"}
    I3 -- "Yes" --> I4["Apply DB accounting for the entity's share"]
    I3 -- "No" --> I5["Account as DC and make the IAS 19.148 disclosures"]
    I3 -- "Contractual deficit agreement" --> I6["Recognize liability arising from the agreement"]
```

**Key Points**

- US GAAP multiemployer accounting is contribution-based. The off-balance-sheet exposure is disclosed, not recognized, until withdrawal is probable.
- IFRS requires DB accounting for a proportionate share when information is sufficient, so recognized balances are more likely under IFRS.
- Withdrawal liability can be large relative to annual contributions, and the exposure is joint in a mass withdrawal.

### Comparison of IFRS and US GAAP

| Topic | IFRS (IAS 19) | US GAAP (ASC 715) |
| --- | --- | --- |
| Settlement recognition | Immediately in profit or loss: obligation settled minus settlement price | Pro rata recycle of AOCI net gain or loss, once the threshold is exceeded or by policy |
| Settlement threshold | None | Annual cost of settlements exceeds service plus interest cost |
| Routine lump sums | Not settlements if per plan terms and assumed | Count as settlements and enter the threshold test |
| Unamortized prior service cost on settlement | Not applicable (recognized immediately when it arises) | Not recycled |
| Curtailment | Negative (or positive) past service cost in profit or loss | PSC write-off plus PBO change offset against AOCI net gain or loss |
| Curtailment timing | Earlier of the event and related restructuring or termination cost recognition | Loss when probable and estimable, gain when realized |
| Asset ceiling interaction | Ignored when measuring PSC and settlements | Not applicable (no ceiling) |
| Multiemployer DB, information available | Proportionate share DB accounting | Contribution expense plus disclosure |
| Withdrawal obligation | IAS 37 provision when criteria are met | ASC 450 when probable and estimable |
| Classification of effects | Policy-driven (often by function or finance cost) | Outside operating income (ASU 2017-07) |

### Worked Examples

#### Example 1: US GAAP Settlement with Threshold and Pro Rata Recycling

**Example**

Assumptions (USD thousands):

- At the settlement date, after remeasurement: PBO 20,000, plan assets 17,000, funded status (3,000).
- Net loss in AOCI 3,000. Unamortized prior service cost 400 (not recycled).
- Annual service cost 800 and interest cost 1,000, so the threshold is 1,800.
- A lump-sum window pays 3,000 from plan assets, equal to the PBO settled.

Threshold test: $3{,}000 > 1{,}800$, so settlement accounting is required.

Reduction in PBO:

$$\frac{3{,}000}{20{,}000} = 15\%$$

Settlement loss:

$$15\% \times 3{,}000 = 450$$

**Output**

| Account | Debit | Credit |
| --- | --- | --- |
| Settlement loss (outside operating income) | 450 |  |
| OCI, reclassification of net loss |  | 450 |

- The lump-sum payments reduce the PBO by 3,000 and plan assets by 3,000. No entry is needed in the employer's books beyond the funded status presentation, because the net position is unchanged.
- After the settlement: PBO 17,000, plan assets 14,000, funded status **(3,000)** (unchanged).
- AOCI net loss: $3{,}000 - 450 = 2{,}550$. Prior service cost remains 400.
- Illustrative effect on next year's net loss amortization (ARSP 10 years, using opening balances): before, the corridor is $10\% \times \max(20{,}000, 17{,}000) = 2{,}000$ and amortization is $(3{,}000 - 2{,}000)/10 = 100$. After, the corridor is $10\% \times \max(17{,}000, 14{,}000) = 1{,}700$ and amortization is $(2{,}550 - 1{,}700)/10 = 85$.

Variant: if the lump sums had totaled 1,500 (at or below 1,800), settlement accounting would not be required without a policy election. The 3,000 AOCI loss would stay in AOCI and continue to amortize through the corridor.

#### Example 2: US GAAP Curtailment

**Example**

Assumptions (USD thousands):

- A plant closure terminates employees earlier than expected.
- Unamortized prior service cost in AOCI: 600, associated with 1,000 expected remaining service years. The closure eliminates 300 of those years.
- The curtailment decreases the PBO by 700.
- Net loss in AOCI at the curtailment date (after remeasurement): 400.
- The loss is probable and the employees terminate at the same date, so both effects are recognized now.

Prior service cost write-off:

$$600 \times \frac{300}{1{,}000} = 180 \text{ (loss)}$$

Curtailment gain on the PBO decrease:

$$700 - 400 = 300 \text{ (gain)}$$

**Output**

| Account | Debit | Credit |
| --- | --- | --- |
| Accrued pension liability (PBO decrease) | 700 |  |
| Curtailment loss | 180 |  |
| OCI, net loss absorbed |  | 400 |
| OCI, prior service cost reclassified |  | 180 |
| Curtailment gain |  | 300 |

Check: debits $700 + 180 = 880$ equal credits $400 + 180 + 300 = 880$.

- Net effect in earnings: gain 300 less loss 180 gives a **net curtailment gain of 120**, presented outside operating income.
- AOCI after the event: net loss 0, prior service cost 420.
- Equity check: net income +120 and AOCI +580 total +700, equal to the PBO decrease.

#### Example 3: IFRS Curtailment and Settlement with Updated Assumptions

**Example**

Assumptions (USD thousands):

- Opening 1 January: DBO 20,000, plan assets 18,000, net liability 2,000. Discount rate 5.0%.
- First half: current service cost 300, interest cost 500, interest income 450, actuarial loss 200, return on assets excluding interest income +50, employer contribution 400 at 30 June. Benefit payments are ignored for clarity.
- At 30 June, before the events: DBO $20{,}000 + 300 + 500 + 200 = 21{,}000$. Plan assets $18{,}000 + 450 + 50 + 400 = 18{,}900$. Net liability 2,100.
- 30 June events: a restructuring curtailment reduces the DBO by 600. A bulk annuity buy-out settles pensioner obligations of 5,000 for a price of 5,250 paid from plan assets.
- Updated discount rate after 30 June: 4.8%. Second-half current service cost: 250. Employer contribution at 31 December: 300. No further remeasurements.

Calculations:

$$\text{Net interest}_{H1} = 5.0\% \times 2{,}000 \times \tfrac{6}{12} = 50$$



$$\text{Past service cost (curtailment)} = -600 \text{ (gain)}$$



$$\text{Settlement loss} = 5{,}000 - 5{,}250 = -250 \text{ (loss)}$$

After the events: DBO $21{,}000 - 600 - 5{,}000 = 15{,}400$. Plan assets $18{,}900 - 5{,}250 = 13{,}650$. Net liability 1,750.

$$\text{Net interest}_{H2} = 4.8\% \times 1{,}750 \times \tfrac{6}{12} = 42$$

Closing net liability: $1{,}750 + 250 + 42 - 300 = 1{,}742$.

**Output**

| Item | DBO | Plan assets | Net DB liability |
| --- | --- | --- | --- |
| Opening | 20,000 | (18,000) | 2,000 |
| Current service cost (300 + 250) | 550 | – | 550 |
| Interest cost / (income), net interest 92 | 870 | (778) | 92 |
| Remeasurements (actuarial loss 200, asset return 50) | 200 | (50) | 150 |
| Past service cost, curtailment | (600) | – | (600) |
| Settlement | (5,000) | 5,250 | 250 |
| Employer contributions (400 + 300) | – | (700) | (700) |
| **Closing** | **16,020** | **(14,278)** | **1,742** |

- **Profit or loss:** current service cost 550, net interest 92, curtailment gain (600), settlement loss 250, for a net expense of **292**.
- **OCI:** remeasurement loss **150**, never recycled.
- **Balance sheet:** net DB liability of **1,742**.
- Roll-forward check: $2{,}000 + 292 + 150 - 700 = 1{,}742$.
- Second-half cost uses the 30 June assumptions and net liability. Using the opening balances for the full year would be an error.

#### Example 4: US GAAP Multiemployer Plan and Withdrawal Exposure

**Example**

Assumptions (USD thousands):

- The employer contributes under a CBA to a regional trades pension fund: base contribution 1,200 per year, plus a 5% surcharge of 60 because the plan is in critical (red) status under a rehabilitation plan.
- Total contributions by all employers: 100,000 per year. Plan UVB: 500,000.
- Plan interest rate for withdrawal liability: 6.0%. The annual withdrawal payment equals 1,200.
- Management is evaluating closing the covered facility, which would trigger a complete withdrawal.

Annual expense and entry:

| Account | Debit | Credit |
| --- | --- | --- |
| Pension and compensation expense (contributions) | 1,260 |  |
| Cash |  | 1,260 |

Employer share and exposure estimate:

$$\frac{1{,}200}{100{,}000} = 1.2\% \qquad \widehat{L} \approx 1.2\% \times 500{,}000 = 6{,}000$$

Payment term:

$$n = \frac{-\ln\left(1 - \dfrac{6{,}000 \times 0.06}{1{,}200}\right)}{\ln(1.06)} = \frac{-\ln(0.7)}{0.0583} \approx 6.1 \text{ years}$$

This is well within the 20-year cap.

**Output**

- If the withdrawal is only reasonably possible: disclose the nature of the exposure and an estimate or a statement that one cannot be made. No liability is recorded.
- If the closure is approved and withdrawal is probable and estimable:

| Account | Debit | Credit |
| --- | --- | --- |
| Withdrawal liability expense | 6,000 |  |
| Withdrawal liability |  | 6,000 |

- Whether the liability is measured at the undiscounted 6,000 or at a discounted amount depends on policy and facts [Inference].
- **Analyst adjustment** for the unrecognized exposure at a 25% tax rate: after-tax debt-like item $6{,}000 \times (1 - 0.25) = 4{,}500$. If reported net debt is 20,000 and EBITDA is 8,000, leverage moves from $20{,}000/8{,}000 = 2.50\times$ to $(20{,}000 + 4{,}500)/8{,}000 \approx 3.06\times$.

Disclosure items for this plan include its name, EIN and plan number, red zone status with an implemented rehabilitation plan, surcharge paid, contributions for each year presented, and the CBA expiration dates.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 330" width="820" height="330" role="img" aria-labelledby="svgTitleS">
<title id="svgTitleS">Pro Rata Settlement Recycling of AOCI Net Loss (svg_diagram)</title>
<rect x="0" y="0" width="820" height="330" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">Pro Rata Settlement Recycling of AOCI Net Loss (svg_diagram)</text>
<text x="410" y="46" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">Figures from Example 1, USD thousands. Both bars drawn to scale: 15% settled, 85% remaining</text>
<text x="60" y="84" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">PBO before settlement: 20,000</text>
<rect x="60" y="92" width="90" height="50" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<rect x="150" y="92" width="510" height="50" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="105" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">15%</text>
<text x="405" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Remaining PBO: 17,000 (85%)</text>
<text x="60" y="160" font-family="Arial, sans-serif" font-size="12" fill="#111827">Settled by lump sums: 3,000 (15% of PBO)</text>
<text x="60" y="200" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Net loss in AOCI before settlement: 3,000</text>
<rect x="60" y="208" width="90" height="50" fill="#fef9c3" stroke="#a16207" stroke-width="1.5" />
<rect x="150" y="208" width="510" height="50" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<text x="105" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">15%</text>
<text x="405" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Remains in AOCI: 2,550 (85%)</text>
<text x="60" y="276" font-family="Arial, sans-serif" font-size="12" fill="#111827">Recognized in earnings as settlement loss: 450 (15% of 3,000)</text>
<line x1="150" y1="88" x2="150" y2="262" stroke="#111827" stroke-width="1" stroke-dasharray="4,3" />
<text x="410" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#374151">Settlement loss = (3,000 / 20,000) x 3,000 = 450. Funded status stays (3,000)</text>
</svg>

### Forensic Analysis

Settlements, curtailments, and multiemployer participation create timing discretion in earnings and, for multiemployer plans, large exposures that sit outside the balance sheet.

#### Risk Areas

| Risk area | Mechanism |
| --- | --- |
| Settlement threshold management | Staging lump sums across years to stay just under or deliberately exceed the service plus interest cost threshold, controlling when AOCI losses reach earnings |
| Opportunistic recycling of AOCI | Timing lump-sum windows or partial annuity purchases for a weak-earnings year to take a charge that is later excluded from adjusted earnings, or for a strong year to absorb it |
| Pro rata calculation errors | Using unremeasured balances, or including prior service cost in the recycled amount |
| Buy-in versus buy-out classification | Treating a transaction as a settlement (or not) to accelerate or defer AOCI recognition |
| Curtailment timing | Using the "probable" test for losses and the "realized" test for gains selectively, or timing closure announcements and approvals around earnings targets |
| Curtailment gains in operating income | Presenting gains within operating income despite ASU 2017-07, or netting them against restructuring charges |
| Restructuring and pension interplay | Combining IAS 37 or ASC 420 charges with pension effects to obscure the amounts |
| Special termination offers | Early retirement windows structured to produce curtailment gains that offset enhancement costs |
| Unrecognized multiemployer exposure | Contributions expensed while a large share of unfunded vested benefits is disclosed only qualitatively |
| Withdrawal liability recognition | Delaying the "probable" conclusion despite a decision to close or sell the covered operation |
| IFRS "insufficient information" claim | Using the DC exemption (IAS 19.34-36) without having genuinely sought the data |
| Zone status and surcharge effects | Rising contributions and surcharges in a critical plan understate the economic cost of continuing participation |
| Sale of a business | Triggering withdrawal liability through asset sales, or mishandling the ERISA §4204 exemption, with the liability left with the seller or buyer unrecognized |

#### Analytical Tests

1. **Threshold proximity ratio.** Compute $\text{Settlement cost}/(SC + IC)$ for each plan and year. Clustering just below 1.0 across years (for example 0.97) warrants inquiry into whether payments were timed to avoid settlement accounting.
2. **AOCI recycling pattern.** Compare settlement charges with the AOCI net loss balance and the corridor. Large settlements in weak-earnings years, or charges that always coincide with restructuring announcements, indicate discretionary timing.
3. **Pro rata recomputation.** Recompute $PBO_{settled}/PBO_{before} \times \text{AOCI net G/L}$. Differences reveal use of the wrong base, an omitted remeasurement, or inclusion of prior service cost.
4. **Roll-forward reconciliation.** In the disclosed roll-forwards, the settlement line in the PBO and in plan assets should be close. A material gap implies a gain, loss, or an unrelated transfer.
5. **Curtailment reconstruction.** Tie the reported curtailment effect to headcount reductions, prior service cost balances and expected remaining service, and restructuring notes. Recompute the PSC write-off ratio and the offset against AOCI net loss.
6. **Presentation test.** Confirm that settlement and curtailment effects appear outside operating income under US GAAP and that adjusted earnings measures treat them consistently across periods.
7. **Multiemployer exposure screen.** Estimate $\widehat{L} \approx (C_{employer}/C_{plan}) \times UVB_{plan}$ from disclosed contributions and the plan's Form 5500 data. Compare with equity, net debt, and EBITDA. Illustration: an estimated 6,000 exposure against annual contributions of 1,260 is about 4.8 years of contributions.
8. **Zone and trend review.** Track PPA zone status, funded percentage, rehabilitation plan status, surcharges, and the employer's share of total contributions across years. A deteriorating zone with a rising surcharge is a leading indicator.
9. **CBA expiration cliff.** Cluster of CBA expirations within one or two years signals renegotiation risk and potential withdrawal decisions.
10. **Cross-document consistency.** Tie the disclosed contributions to Form 5500 filings, plan administrator withdrawal liability estimate letters, and CBAs. Differences between the employer's reported contributions and plan records need explanation.

[Inference] Cutoffs for "unusual" threshold proximity or exposure size are judgment-based and vary by industry and plan.

#### Investigative and Audit Procedures

- Obtain **plan administrator estimates of withdrawal liability** and zone certification letters. Request them in writing and note the estimate date and the method used.
- Review **board minutes, closure and divestiture plans** to assess when withdrawal became probable and when a curtailment trigger occurred.
- Obtain **lump-sum window communications** and participant elections. Reconcile payments to the PBO reduction and the settlement entries.
- Read **annuity contracts** for participation features and retained risk to classify buy-ins and buy-outs.
- Reperform the **remeasurement and pro rata calculation** with a valuation specialist and test the updated discount rate used for post-event cost.
- Review **CBAs** for contribution rate escalators, surcharge obligations, and withdrawal-related terms.
- For IFRS reporters, challenge any **DC treatment of a multi-employer DB plan** by requesting evidence that the entity requested information and that none sufficient was available.
- Confirm **legal and ERISA counsel** views on partial withdrawal risk after sales, layoffs, or facility closures.

**Key Points**

- Settlement timing and the threshold test are the main discretionary levers on US GAAP earnings.
- Multiemployer exposure is largely off the balance sheet until withdrawal is probable, so analysts must estimate it.
- Independent recomputation of the pro rata amount and the PSC write-off is straightforward and high-value.

### Disclosure Requirements

**US GAAP (ASC 715-20-50 and 715-80-50):**

- The effects of settlements and curtailments on net periodic benefit cost, and their line items in the income statement.
- Roll-forward lines for settlements, curtailments, and special termination benefits in the PBO and plan assets.
- Amounts recycled from AOCI, and amounts expected to be recognized from AOCI in the next fiscal year.
- Multiemployer plans: a description of how participation risks differ from single-employer plans, plus, for each individually significant plan, the plan name, EIN and plan number, PPA zone status and year, FIP or RP status, the employer's contributions for each year, whether a surcharge was imposed, and CBA expiration dates.
- Whether the employer's contributions exceeded 5% of total plan contributions per the most recent Form 5500.
- Aggregate information for individually insignificant plans, and the nature of any probable or reasonably possible withdrawal liability.

**IFRS (IAS 19.135-148):**

- Reconciliations that show past service cost (including curtailments) and settlement gains and losses separately.
- Where the plan is multi-employer: the funding arrangement, the extent of liability for other entities' obligations, and the agreed allocation of any surplus or deficit on wind-up or withdrawal.
- For a multi-employer DB plan accounted for as DC: the fact, the reason information is insufficient, expected contributions, and the entity's level of participation.
- Contingent liabilities under IAS 37 that arise from multi-employer participation.

### Common Errors and Pitfalls

- Applying settlement accounting to a plan without performing the annual threshold test, or aggregating settlements across plans instead of testing each plan.
- Recycling unamortized prior service cost on a settlement. Only net gain or loss (and the legacy transition asset) is in scope.
- Using the pre-remeasurement AOCI balance or PBO in the pro rata calculation.
- Treating a buy-in as a settlement, or a buy-out with retained risk as a settlement.
- Under IFRS, treating routine plan-term payments as settlements, or including the asset ceiling effect when measuring settlement and past service cost.
- Computing post-event service cost and net interest with the opening assumptions after a curtailment or settlement.
- Under US GAAP, offsetting a PBO decrease against AOCI net loss in the wrong direction, or recognizing the PBO gain before the employees terminate.
- Netting a curtailment gain and loss that arise at different dates.
- Presenting curtailment or settlement effects within operating income under US GAAP.
- Expensing multiemployer contributions but ignoring a probable withdrawal when the closure decision has been made.
- Recording a share of a multiemployer plan's unfunded obligation under US GAAP, or omitting it under IFRS when sufficient information exists.
- Overlooking that an asset sale can trigger withdrawal liability absent a qualifying exemption.
- Forgetting the deferred tax effects on the AOCI reclassifications in the full financial statements.

**Conclusion**

Settlements and curtailments convert deferred or estimated pension amounts into recognized earnings, while multiemployer participation shifts the visible accounting to contributions and leaves the economic exposure in disclosures. The key issues are:

- **Settlements:** a pro rata AOCI recycle after a threshold test under US GAAP, versus immediate recognition of the price-versus-obligation difference under IFRS.
- **Curtailments:** a prior service cost write-off and a PBO change offset against AOCI under US GAAP, versus negative past service cost recognized at the earlier of the event and related restructuring costs under IFRS.
- **Multiemployer plans:** contribution accounting and ASC 450 withdrawal liability under US GAAP, versus proportionate DB accounting or an information-limited DC exemption under IFRS.
- **Forensic exposure:** threshold and timing management, classification, unrecognized withdrawal exposure, and disclosure completeness.

**Related Topics**

- Net periodic pension cost, amortization, and the corridor approach
- Service cost, net interest, and remeasurements under IAS 19
- Plan assets, funded status, and the asset ceiling
- Plan amendments and past service cost
- Termination benefits and restructuring provisions (IAS 37, ASC 420, ASC 712)
- Pension risk transfer: buy-ins, buy-outs, and lump-sum windows
- Mark-to-market pension accounting policy election
- Multiemployer plan funding rules, PPA zones, and withdrawal liability allocation methods
- Other postretirement benefits (ASC 715-60) settlements and curtailments
- Analyst adjustments for off-balance-sheet pension exposures