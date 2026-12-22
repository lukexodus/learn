## Service Cost, Net Interest, and Remeasurements


### Scope and Core Framework

This topic covers how the cost of a **defined benefit (DB) plan** is split into components and where each component is reported. The IFRS framework (IAS 19 *Employee Benefits*) divides the change in the net defined benefit liability (asset) into three categories: service cost, net interest, and remeasurements. US GAAP (ASC 715-30, 715-60) uses different building blocks, termed **net periodic benefit cost (NPBC)** and **other comprehensive income (OCI)** items, but arrives at an analogous economic result with different timing.

Paragraph references reflect the standards as commonly published. Verify against the current text, and note that behavior of actuarial software and local regulation may vary.

| Term | Definition |
| --- | --- |
| **Net defined benefit liability (asset)** | Present value of the defined benefit obligation (DBO), minus the fair value of plan assets, adjusted for any effect of the asset ceiling |
| **Current service cost** | Increase in the DBO from employee service in the current period |
| **Past service cost (PSC)** | Change in the DBO from a plan amendment or curtailment relating to prior-period service |
| **Settlement gain or loss** | Difference between the DBO settled and the settlement price, including plan assets transferred and payments made directly by the entity |
| **Net interest** | Discount rate multiplied by the net defined benefit liability (asset), measured at the start of the period |
| **Remeasurements** | Actuarial gains and losses, return on plan assets excluding interest income, and changes in the effect of the asset ceiling excluding interest |
| **Projected unit credit (PUC) method** | Actuarial method that attributes benefit to each service period and measures each unit of benefit separately |
| **Discount rate** | Rate based on market yields on high-quality corporate bonds (or government bonds where no deep market exists), matched to the currency and term of the obligation |
| **EROA (US GAAP)** | Expected long-term rate of return on plan assets |
| **MRV (US GAAP)** | Market-related value of plan assets, either fair value or a calculated value smoothing gains and losses over up to five years |

#### Component Structure and Presentation

IAS 19.120 requires the following components to be recognized in profit or loss or OCI.

| Component | Includes | Recognition (IFRS) |
| --- | --- | --- |
| Service cost | Current service cost, past service cost, gains or losses on settlement | Profit or loss |
| Net interest on net DB liability (asset) | Interest cost on the DBO, less interest income on plan assets, plus interest on the effect of the asset ceiling | Profit or loss |
| Remeasurements | Actuarial gains and losses, return on plan assets excluding interest income, change in asset ceiling effect excluding interest | OCI, never recycled to profit or loss |

Remeasurements recognized in OCI may be transferred within equity, for example to retained earnings. IAS 19 does not prescribe where service cost and net interest appear in the income statement, and entities typically present them by function, though an entity may choose to present net interest within finance costs [Inference: classification varies in practice and should be applied consistently and disclosed].

#### Roll-Forward of the Net Liability

$$NDB_t = NDB_{t-1} + SC_t + PSC_t + SG_t + NI_t + RM_t - C_t \pm FX_t$$

Here $SC_t$ is current service cost, $PSC_t$ is past service cost, $SG_t$ is settlement loss (gain), $NI_t$ is net interest, $RM_t$ is remeasurements, $C_t$ is employer contributions, and $FX_t$ is currency translation effects. Benefits paid reduce both the DBO and plan assets by equal amounts and do not change the net liability, except where paid directly by the employer, which is treated as a contribution.

```mermaid
flowchart TD
    A["Opening net DB liability or asset"] --> B["Add current service cost: profit or loss"]
    B --> C["Add past service cost and settlement items: profit or loss"]
    C --> D["Add net interest: profit or loss"]
    D --> E["Add remeasurements: OCI, no recycling"]
    E --> F["Subtract employer contributions and direct benefit payments"]
    F --> G["Closing net DB liability or asset"]
```

**Key Points**

- Three IFRS categories exhaust the change in the net liability: service cost, net interest, and remeasurements.
- Benefits paid are a transfer between DBO and plan assets and do not affect net position.
- Remeasurements bypass profit or loss permanently.

### Service Cost

#### Current Service Cost

Current service cost is the present value of benefits attributed to the current period under the projected unit credit method.

Under PUC, each period of service gives rise to an additional unit of benefit entitlement, and each unit is measured separately to build up the final obligation. The attribution follows the plan benefit formula. If the formula gives materially higher benefits in later years (back-ended), the entity attributes benefit on a straight-line basis from the date when service first leads to benefits until the date when further service leads to no material additional benefit (IAS 19.70).

For a lump sum benefit at retirement based on final salary, the DBO at time $t$ for an employee of current age $a$ with $n$ years of service is:

$$DBO_t = \frac{n}{N} \cdot B_N \cdot v^{(R-a)} \cdot {}_{R-a}p_a \cdot \ddot{a}_R$$

where $N$ is total expected service at retirement, $B_N$ is the projected benefit at retirement, $v$ is the discount factor, ${}_{R-a}p_a$ is the probability of survival to retirement age $R$, and $\ddot{a}_R$ is the annuity factor at retirement for annuity benefits (or 1 for lump sums). Current service cost is the present value of the single year of attribution:

$$SC = \frac{1}{N} \cdot B_N \cdot v^{(R-a)} \cdot {}_{R-a}p_a \cdot \ddot{a}_R$$

Key properties of current service cost:

- It is measured using assumptions fixed at the **start of the annual reporting period** (IAS 19.122A), unless a remeasurement event occurs.
- The discount rate used is the one at the start of the period. Using the rate from the prior year-end is why service cost is not volatile with intra-year yield changes.
- It includes projected salary growth where the benefit formula depends on future salary.
- Contributions from employees or third parties linked to service reduce service cost. Contributions that are independent of the number of years of service may be deducted from service cost in the period the related service is rendered. Contributions that vary with years of service must be attributed to periods of service using the same attribution as the benefit (IAS 19.93).
- Administrative costs not related to investment management are generally expensed as incurred or included in service cost depending on policy [Inference: practice varies].

#### Past Service Cost

Past service cost arises from a **plan amendment** (introduction, withdrawal, or change in benefits) or a **curtailment** (a significant reduction in the number of covered employees).

- It is recognized in profit or loss at the **earlier** of: when the plan amendment or curtailment occurs, and when the entity recognizes related restructuring costs or termination benefits (IAS 19.103).
- Both positive (benefit increases) and negative (benefit reductions) past service costs are recognized immediately, regardless of vesting status.
- Following the 2018 amendment to IAS 19, when a plan amendment, curtailment, or settlement occurs, the entity uses **updated assumptions** to determine current service cost and net interest for the remainder of the period (IAS 19.123A-126). It also determines past service cost and settlement gains and losses **without considering the effect of the asset ceiling**.

Illustration of the amendment effect (USD thousands): A plan amendment on 30 June increases the DBO by 800 (before any ceiling consideration). The entity recognizes 800 as past service cost in profit or loss. It then revalues the net liability on that date with updated assumptions and computes service cost and net interest for the second half-year using the updated figures.

#### Settlements

A settlement is a transaction that eliminates all further legal or constructive obligation for part or all of the benefits under a DB plan, other than benefit payments to or on behalf of employees under the plan terms. Examples include the purchase of a non-participating annuity contract (buy-out) and a lump sum cash-out offered to members in lieu of future pension rights.

$$\text{Settlement gain (loss)} = DBO_{settled} - \left(\text{Plan assets transferred} + \text{Other payments directly by entity}\right)$$

Routine lump sum payments made according to plan terms are not settlements. A gain or loss on settlement is recognized in profit or loss when the settlement occurs (IAS 19.110). A buy-in (insurer policy that remains a plan asset and does not extinguish the obligation) is generally not a settlement; accounting depends on whether the policy qualifies as a plan asset or a reimbursement right [Inference: classification depends on contract terms].

#### US GAAP Service Cost

Under ASC 715-30, service cost is the actuarial present value of benefits attributed to services rendered in the period. It is measured using the PBO method (projected unit credit with projected salary where applicable). Key differences from IFRS:

- Service cost is measured at the discount rate at the **beginning of the year** (consistent with IFRS), and assumptions are updated for interim remeasurements only when required, for example on a significant settlement or curtailment.
- Under **ASU 2017-07**, service cost is presented in the same line items as other compensation costs for the covered employees (typically operating income). All other components of NPBC are presented outside operating income. Only service cost is eligible for capitalization into assets such as inventory or self-constructed property.
- **Prior service cost** from plan amendments is recognized in OCI when arising, then amortized into NPBC over the average remaining service period of active participants (or the remaining life expectancy for plans with mostly inactive participants), generally using the straight-line or the accelerated "years-of-service" method.
- Curtailment gains and losses and settlement gains and losses follow separate recognition rules (ASC 715-30-35). A settlement requires recognition of a pro-rata share of the net gain or loss in AOCI when the cost of all settlements in a year exceeds the sum of service cost and interest cost (the threshold test).

**Key Points**

- Current service cost uses assumptions set at the start of the period.
- Past service cost is recognized immediately under IFRS and amortized from OCI under US GAAP.
- Settlement gains and losses exclude the effect of the asset ceiling under IFRS following the 2018 amendment.

### Net Interest

#### IFRS Net Interest

Net interest is the change during the period in the net defined benefit liability (asset) that arises from the passage of time. It is computed once, using the net liability (asset) and discount rate at the start of the period, with adjustments for movements during the period.

$$NI = r_0 \times \left(DBO_0 - FVPA_0 + ACE_0\right) + \text{adjustment for cash flows during the period}$$

Equivalently, net interest decomposes into three parts:

$$NI = r_0 \cdot DBO_0 - r_0 \cdot FVPA_0 + r_0 \cdot ACE_0$$

- **Interest cost** is $r_0 \cdot DBO_0$ (plus time-weighted interest on benefits paid and service cost accruing during the year).
- **Interest income on plan assets** is $r_0 \cdot FVPA_0$ (plus time-weighted interest on contributions and benefit payments).
- **Interest on the asset ceiling effect** is $r_0 \cdot ACE_0$.

When contributions or benefit payments occur at specific dates, the entity adjusts each flow for the portion of the year remaining, as follows:

$$\text{Adjustment} = r_0 \times \left( \text{Net flow}_{(k)} \right) \times \frac{\text{months remaining}}{12}$$

where net flow is positive for service cost accruals (which raise the DBO) and negative for contributions (which reduce the net liability). If an interim remeasurement occurs, net interest is split into two sub-periods, each computed with the net liability and discount rate at the start of the sub-period.

The effect is that the **expected return on assets does not exist as a concept under IFRS**. The plan assets earn the discount rate by assumption, and any deviation (actual return minus interest income) is a remeasurement in OCI. A high-risk portfolio does not produce higher pension income, because the discount rate does the work.

#### US GAAP Interest Cost and Expected Return

US GAAP calculates two separate components rather than a net amount.

- **Interest cost** is the discount rate times the PBO (adjusted for timing of flows).
- **Expected return on plan assets** is the EROA times the MRV (adjusted for contributions and payments). It reduces NPBC.

$$NPBC = SC + IC - EROA \times MRV + AmortPSC + AmortG/L \pm \text{settlements and curtailments}$$

The EROA is set by management based on the long-term target allocation and historical or forward-looking returns, so a higher EROA directly lowers NPBC. The gap between expected and actual return is a gain or loss deferred through AOCI and the corridor.

A common practical election, permitted under ASU 2015-04 and ASC 715-30-35, uses the **month-end closest to the fiscal year-end** for measuring plan assets and obligations when that is more convenient. This election should be applied consistently.

Another election, introduced for discount rate determination under ASU 2015-xx guidance on **spot rate / full yield curve approach** [Unverified: the exact standard citation], allows interest cost and service cost to be measured by applying individual spot rates along the yield curve to each projected benefit cash flow rather than a single weighted-average rate. This approach is a change in estimate and is applied prospectively.

#### Comparison of IFRS Net Interest and US GAAP Expected Return

| Feature | IFRS | US GAAP |
| --- | --- | --- |
| Return on assets in P&L | Discount rate × plan assets | EROA × MRV |
| Basis for plan asset return | Market yield on high-quality bonds | Management's long-term assumption |
| Difference vs. actual return | Remeasurement in OCI, no recycling | Deferred in AOCI, amortized via corridor |
| Impact of asset allocation on P&L | None | Direct, via EROA choice |
| Presentation | Often in finance cost or by function [Inference] | Outside operating income (ASU 2017-07) |

**Key Points**

- IFRS net interest applies one rate to the net balance, so P&L is not sensitive to asset mix.
- US GAAP's EROA allows asset-mix-driven income and thus management discretion.
- Both frameworks measure interest using start-of-period inputs, adjusted for intra-period cash flows.

### Remeasurements

#### IFRS Components

Remeasurements (IAS 19.127) comprise:

1. **Actuarial gains and losses** from changes in actuarial assumptions and experience adjustments (differences between assumed and actual outcomes).
2. **Return on plan assets** excluding amounts included in net interest (that is, actual return minus interest income at the discount rate).
3. **Change in the effect of the asset ceiling**, excluding amounts included in net interest.

Actuarial gains and losses divide into two kinds:

| Type | Examples |
| --- | --- |
| **Financial assumption changes** | Discount rate, salary growth, inflation, pension increases |
| **Demographic assumption changes** | Mortality, retirement age, withdrawal (turnover), disability |
| **Experience adjustments** | Actual salary increases differ from expected, actual member movement differs from assumed |

Return on plan assets for remeasurement purposes is **net of** costs of managing plan assets and taxes payable by the plan (other than taxes reflected in actuarial assumptions).

$$RM_t = \underbrace{(DBO^{end}_{actual} - DBO^{end}_{expected})}_{\text{Actuarial G/L}} - \underbrace{(R_t - r_0 \cdot FVPA_0)}_{\text{Return excl. interest}} + \Delta ACE_t^{excl. interest}$$

Sign convention: positive items increase the net liability (a remeasurement loss), and subtracting the asset return excess reflects that higher returns reduce the net liability.

Remeasurements are recognized in OCI in the period incurred and are **never reclassified** to profit or loss in subsequent periods (IAS 19.122). The cumulative amount may be transferred within equity.

#### US GAAP Gains and Losses

Under ASC 715-30-35, gains and losses arise from changes in the amount of either the PBO or plan assets resulting from experience different from assumed, and from changes in assumptions.

- They are recorded in OCI when they occur and carried in AOCI.
- Amortization begins when the cumulative unamortized net gain or loss exceeds the **corridor**: 10% of the greater of the PBO and the MRV at the start of the year.
- Amortization amount is the excess divided by the average remaining service period of active employees (or remaining life expectancy if almost all participants are inactive).

$$\text{Amort}_{G/L} = \frac{\max\left(0,\; |\text{Net G/L}_0| - 0.10 \times \max(PBO_0, MRV_0)\right)}{\text{ARSP}}$$

Entities may adopt a **faster systematic amortization** method (for example, amortizing the full unamortized net loss, or using a shorter period) if applied consistently to both gains and losses. Some entities use **mark-to-market (MTM) accounting**, recognizing all gains and losses in earnings immediately at year-end or at interim remeasurement dates. MTM is a permitted accounting policy election and is seen among certain large US sponsors [Inference].

MRV smoothing allows asset gains and losses to be recognized in the MRV over up to five years, which dampens the pace at which the corridor test is influenced by asset experience.

#### Sensitivity of Remeasurements to Discount Rate

A change in the discount rate dominates actuarial remeasurements for most plans. A first-order approximation uses the duration of the DBO:

$$\Delta DBO \approx -D_{mod} \times \Delta r \times DBO_0 + \tfrac{1}{2} C \times (\Delta r)^2 \times DBO_0$$

where $D_{mod}$ is modified duration and $C$ is convexity. For a DBO of 9,600, modified duration of 14 years, and a 50 basis point fall in the discount rate, the approximate increase is $14 \times 0.005 \times 9{,}600 \approx 672$ (about 7%), ignoring convexity. Plan assets invested in matching bonds or swaps offset part of this movement, producing a smaller net remeasurement. This is the economic basis of **liability-driven investing (LDI)**.

#### Presentation of Gains and Losses in OCI

| Item | IFRS | US GAAP |
| --- | --- | --- |
| Actuarial G/L | OCI, no recycling | OCI, amortized through NPBC (corridor) unless MTM |
| Return on assets above or below expectation | OCI, no recycling | OCI, amortized through NPBC (corridor) unless MTM |
| Prior/past service cost | Profit or loss immediately | OCI, amortized through NPBC |
| Effect of asset ceiling | OCI | Not applicable |

**Key Points**

- IFRS remeasurements are permanent OCI items. US GAAP defers and amortizes them, unless the entity uses MTM.
- The discount rate drives the majority of actuarial volatility.
- Actual return on plan assets, excluding interest income, is always a remeasurement under IFRS.

### Illustration

#### Comprehensive IFRS Example

**Example**

Assumptions (USD thousands, discount rate 5% at start of year, 4.5% at year-end, flows at year-end for simplicity, no asset ceiling effect):

- Opening DBO 8,000. Opening plan assets 7,000. Opening net liability 1,000.
- Current service cost 600.
- Past service cost 100 (plan amendment on 1 July, ignoring interim remeasurement for simplicity).
- Benefits paid from plan assets 500.
- Employer contributions 400.
- Actual return on plan assets 420.
- Actuarial loss on DBO arising from the discount rate fall and experience: 700.

Calculations:

Interest cost:

$$IC = 5\% \times 8{,}000 = 400$$

Interest income on plan assets:

$$II = 5\% \times 7{,}000 = 350$$

Net interest:

$$NI = 400 - 350 = 50 \quad \text{(check: } 5\% \times 1{,}000 = 50\text{)}$$

Return on plan assets excluding interest income:

$$420 - 350 = 70$$

Closing DBO:

$$8{,}000 + 600 + 100 + 400 - 500 + 700 = 9{,}300$$

Closing plan assets:

$$7{,}000 + 350 + 70 + 400 - 500 = 7{,}320$$

Closing net liability: $9{,}300 - 7{,}320 = 1{,}980$.

Check via roll-forward: $1{,}000 + 600 + 100 + 50 + RM - 400 = 1{,}980$, so $RM = 630$ loss.

Remeasurements: actuarial loss 700 less return excluding interest 70 gives a net loss of **630**.

**Output**

| Item | DBO | Plan assets | Net DB liability |
| --- | --- | --- | --- |
| Opening | 8,000 | (7,000) | 1,000 |
| Current service cost | 600 | – | 600 |
| Past service cost | 100 | – | 100 |
| Interest cost / (income) | 400 | (350) | 50 |
| Remeasurements | 700 | (70) | 630 |
| Employer contributions | – | (400) | (400) |
| Benefits paid | (500) | 500 | – |
| **Closing** | **9,300** | **(7,320)** | **1,980** |

- **Profit or loss:** service cost 600, past service cost 100, net interest 50 give a total expense of **750**.
- **OCI:** remeasurement loss of **630**.
- **Balance sheet:** net DB liability of **1,980**.

Journal entries (pre-tax, simplified):

| Account | Debit | Credit |
| --- | --- | --- |
| Employee benefit expense (service cost) | 700 |  |
| Finance cost (net interest) | 50 |  |
| OCI: remeasurement loss | 630 |  |
| Cash |  | 400 |
| Net defined benefit liability |  | 980 |

Check: total debits $700 + 50 + 630 = 1{,}380$ equal total credits $400 + 980 = 1{,}380$.

#### Comprehensive US GAAP Example

**Example**

Assumptions (USD thousands): discount rate 5%, EROA 7%, MRV equal to opening fair value.

- Opening PBO 10,000. Opening plan assets 8,000. Funded status (2,000).
- Opening net loss in AOCI 1,600. Opening unamortized prior service cost 300. Average remaining service period 10 years.
- Service cost 450. Benefits paid 600. Employer contributions 500.
- Actual return on plan assets 480. Actuarial loss on PBO 350.
- Prior service cost amortization 30.

Calculations:

$$IC = 5\% \times 10{,}000 = 500$$



$$\text{Expected return} = 7\% \times 8{,}000 = 560$$

Corridor: $10\% \times \max(10{,}000,\ 8{,}000) = 1{,}000$. Excess: $1{,}600 - 1{,}000 = 600$. Amortization: $600 / 10 = 60$.

$$NPBC = 450 + 500 - 560 + 30 + 60 = 480$$

Asset experience loss: $480 - 560 = -80$.

Closing PBO: $10{,}000 + 450 + 500 - 600 + 350 = 10{,}700$.

Closing plan assets: $8{,}000 + 480 + 500 - 600 = 8{,}380$.

**Output**

- Closing funded status: $8{,}380 - 10{,}700 = $ **(2,320)**.
- Net loss arising in OCI: $350 + 80 = 430$. Amortization reclassified from AOCI: 60 (net loss) and 30 (prior service cost).
- Closing AOCI net loss: $1{,}600 + 430 - 60 = 1{,}970$. Closing prior service cost: $300 - 30 = 270$.
- Presentation: service cost 450 in operating income. Other components $(500 - 560 + 30 + 60) = 30$ outside operating income.

Entry (pre-tax):

| Account | Debit | Credit |
| --- | --- | --- |
| Operating expense (service cost) | 450 |  |
| Non-operating pension cost (other components) | 30 |  |
| OCI, net loss arising in period | 430 |  |
| OCI, reclassification of amortization |  | 90 |
| Cash |  | 500 |
| Accrued pension liability |  | 320 |

Check: debits $450 + 30 + 430 = 910$ equal credits $90 + 500 + 320 = 910$.

Roll-forward check: $2{,}000 + 480 - 500 + 340 = 2{,}320$, where 340 is the net OCI loss ($430 - 90$).

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 360" width="820" height="360" role="img" aria-labelledby="svgTitle2">
<title id="svgTitle2">Where Each Defined Benefit Cost Component Is Reported (svg_diagram)</title>
<rect x="0" y="0" width="820" height="360" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">IAS 19 Cost Components and Their Destination (svg_diagram)</text>
<text x="410" y="46" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">Figures from the IFRS worked example, USD thousands</text>
<rect x="300" y="70" width="220" height="50" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<text x="410" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Change in net DB liability</text>
<text x="410" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">before contributions: 1,380</text>
<line x1="350" y1="120" x2="130" y2="176" stroke="#374151" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="410" y1="120" x2="410" y2="176" stroke="#374151" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="470" y1="120" x2="690" y2="176" stroke="#374151" stroke-width="1.5" marker-end="url(#arrow2)" />
<rect x="30" y="180" width="200" height="70" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="130" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Service cost</text>
<text x="130" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Current 600 + past 100</text>
<text x="130" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">700 to profit or loss</text>
<rect x="310" y="180" width="200" height="70" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="410" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Net interest</text>
<text x="410" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">400 cost - 350 income</text>
<text x="410" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">50 to profit or loss</text>
<rect x="590" y="180" width="200" height="70" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="690" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Remeasurements</text>
<text x="690" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Actuarial loss 700 - asset gain 70</text>
<text x="690" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">630 to OCI, no recycling</text>
<line x1="130" y1="250" x2="130" y2="290" stroke="#374151" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="410" y1="250" x2="130" y2="290" stroke="#374151" stroke-width="1.5" marker-end="url(#arrow2)" />
<rect x="30" y="292" width="200" height="40" fill="#fef9c3" stroke="#a16207" stroke-width="1.5" />
<text x="130" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Profit or loss expense</text>
<text x="130" y="326" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Total 750</text>
<line x1="690" y1="250" x2="690" y2="290" stroke="#374151" stroke-width="1.5" marker-end="url(#arrow2)" />
<rect x="590" y="292" width="200" height="40" fill="#fef9c3" stroke="#a16207" stroke-width="1.5" />
<text x="690" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Other comprehensive income</text>
<text x="690" y="326" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Loss 630</text>
</svg>

### Forensic Analysis

Service cost, net interest, and remeasurements involve long-dated estimates and discretion, which creates concentrated manipulation and earnings-quality risk.

#### Risk Areas

| Risk area | Mechanism |
| --- | --- |
| Discount rate selection | A higher rate reduces the DBO, service cost, and interest cost simultaneously. Selecting a favorable bond universe, a longer-term index, or an inappropriate duration match produces a more favorable result |
| Aggressive EROA (US GAAP) | Raising the assumed return directly increases pension income without any economic change |
| Salary growth and benefit-increase assumptions | Understated assumptions reduce both service cost and DBO |
| Mortality and demographic assumptions | Optimistic longevity or turnover assumptions understate the obligation |
| Timing of plan amendments | Benefit reductions booked as negative past service cost generate immediate gains, and amendments may be timed around earnings targets |
| Settlement and curtailment timing | Lump-sum windows and buy-outs timed to trigger or avoid gain or loss recognition |
| Classification of cost components | Placing net interest or other components in operating income (or outside it) to manage operating margins |
| Capitalization of service cost | Capitalizing a larger share of pension cost into inventory or fixed assets defers expense |
| Use of OCI | IFRS remeasurement losses routed to OCI bypass earnings, and cumulative OCI deficits may signal understated ongoing cost |
| Smoothing choices | MRV, corridor, and amortization period policies that delay loss recognition |
| Mid-year assumption changes | Remeasuring at a favorable date or only when the change reduces expense |

#### Analytical Tests

1. **Expense reconstruction.** Rebuild service cost, interest cost, and expected return from disclosed assumptions, opening balances, and flows. Material unexplained differences suggest undisclosed adjustments or timing conventions.
2. **Discount rate benchmarking.** Compare the rate with published high-quality corporate bond curves at the same duration and currency, and with peer companies that have similar plan terms. Illustration: a 30 basis point favorable gap on a DBO of 9,300 with a modified duration of 14 lowers the DBO by about $14 \times 0.003 \times 9{,}300 \approx 391$ (about 4.2%).
3. **EROA reasonableness.** Compare with realized multi-year returns and the return implied by the target allocation. Illustration: an EROA of 7.0% against a realized five-year average of 4.5% on plan assets of 8,000 overstates annual income by about $2.5\% \times 8{,}000 = 200$. On pre-tax income of 2,000 this is about 10%.
4. **Pension income share of earnings.** Track pension income or expense divided by pre-tax income over time. A sustained non-operating pension income contribution is a quality-of-earnings flag.
5. **Service cost trend analysis.** Service cost should track headcount, salary levels, and benefit formulas. A falling service cost without corresponding plan or workforce changes warrants investigation. A service cost to payroll ratio provides a quick benchmark.
6. **OCI accumulation.** A growing cumulative remeasurement loss (IFRS) or unamortized loss relative to the corridor (US GAAP) indicates deferred cost that may reach earnings later. Compute AOCI pension loss as a percentage of equity.
7. **Sensitivity disclosure review.** Compare IFRS sensitivity analyses (IAS 19.145) across periods and against peers. An unusually small sensitivity to the discount rate for a long-duration plan may signal an inconsistent calculation.
8. **Experience adjustment review.** Persistent experience losses in the same direction (for example, salary or mortality) suggest systematically biased assumptions.
9. **Cross-document consistency.** Tie disclosures to actuarial valuation reports, trustee and custodian statements, and regulatory filings (for example, US Form 5500).

[Inference] Thresholds for what counts as "aggressive" are judgment-based and vary by plan maturity, geography, and period.

#### Investigative and Audit Procedures

- Engage an **actuary or valuation specialist** to independently recompute the DBO, service cost, and sensitivities, and to challenge demographic assumptions.
- Obtain the **actuarial valuation report** and census data, and test data completeness and accuracy (headcount, salary, service dates, retirees).
- Review **board and compensation committee minutes** for plan amendments, early retirement programs, and settlement decisions near period end.
- Evaluate **plan amendment and curtailment events** for the proper measurement date and the use of updated assumptions after the event.
- Test **expense classification** and capitalization policies for consistency and compliance with the applicable standard.
- Review **intra-year remeasurements**, including whether interim valuations were performed when required and whether timing appears opportunistic.

**Key Points**

- Reconstruct each component from first principles and compare to the reported figures.
- The discount rate and EROA are the highest-impact judgment inputs.
- Cumulative OCI balances reveal deferred economic cost that earnings do not show.

### Disclosure Requirements

IFRS (IAS 19.135-147) and US GAAP (ASC 715-20-50) require, with details varying by standard version and entity type:

- Reconciliations of opening to closing balances for the DBO and plan assets, showing separately current service cost, past service cost, interest cost, interest income, remeasurements, contributions, benefits paid, settlements, and foreign exchange effects.
- The components of cost recognized in profit or loss and the amounts recognized in OCI (IFRS), or NPBC components and other changes recognized in OCI (US GAAP).
- Significant actuarial assumptions, including discount rate, salary growth, inflation, mortality, and EROA (US GAAP).
- Sensitivity analyses (IFRS) of the DBO to reasonably possible changes in significant assumptions, with the methods and limitations.
- Information about the weighted-average duration of the DBO and the maturity profile.
- Amounts in AOCI expected to be recognized as components of NPBC in the next year (US GAAP).
- The line items of the income statement in which each component is included, including where the other components of NPBC are presented (US GAAP, per ASU 2017-07).

### Common Errors and Pitfalls

- Computing net interest using the closing net liability or the closing discount rate rather than opening balances adjusted for flows.
- Including an expected return concept under IFRS instead of interest income at the discount rate.
- Failing to measure return on plan assets net of administration and investment management costs when determining remeasurements.
- Recycling IFRS remeasurements through profit or loss.
- Ignoring the 2018 IAS 19 amendment that requires updated assumptions for service cost and net interest after a plan amendment, curtailment, or settlement.
- Letting the asset ceiling affect past service cost or settlement gain and loss measurement.
- Recognizing past service cost over vesting periods (under IFRS it is recognized immediately regardless of vesting).
- Misapplying the corridor by using the closing PBO and MRV rather than the opening balances.
- Mixing up the sign of remeasurements so that an asset return above interest income is treated as a loss.
- Presenting all US GAAP NPBC components within operating income, contrary to ASU 2017-07.
- Treating routine lump sum payments as settlements.
- Failing to attribute employee or third-party contributions linked to service against service cost.

**Conclusion**

Service cost, net interest, and remeasurements divide the movement in a DB plan's net liability into the cost of employee service, the time value cost of carrying the net position, and the effects of changes in estimates and market experience. The key issues are:

- **Service cost:** driven by the PUC attribution, start-of-period assumptions, and immediate recognition of past service cost under IFRS.
- **Net interest:** a single-rate calculation under IFRS, in contrast with US GAAP's separate interest cost and expected return.
- **Remeasurements:** permanent OCI items under IFRS, deferred and amortized under US GAAP unless MTM is used.
- **Forensic exposure:** assumption-driven income, discretionary timing of amendments and settlements, and cumulative OCI balances.

**Related Topics**

- Projected unit credit method and attribution of benefits
- Defined benefit obligation measurement and actuarial assumptions
- Plan assets, funded status, and the asset ceiling
- IFRIC 14 minimum funding requirement and additional liability
- Net periodic benefit cost and the corridor approach (US GAAP)
- Settlements, curtailments, and plan amendments
- Mark-to-market pension accounting policy election
- Discount rate determination: yield curves and spot rate approach
- Liability-driven investing and pension de-risking
- Forensic analysis of pension assumptions and earnings quality