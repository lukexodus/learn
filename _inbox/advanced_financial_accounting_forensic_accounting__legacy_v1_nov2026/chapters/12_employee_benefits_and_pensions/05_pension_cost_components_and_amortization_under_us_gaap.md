## Pension Cost Components and Amortization


### Scope and Core Framework

This topic covers how a sponsor of a **defined benefit (DB) pension plan** measures and reports **net periodic pension cost (NPPC)** under US GAAP (ASC 715-30, *Compensation, Retirement Benefits, Defined Benefit Plans, Pension*). The same architecture applies to other postretirement plans under ASC 715-60, with different terminology (net periodic postretirement benefit cost, NPPBC).

US GAAP uses a **delayed recognition** model. Funded status is recognized on the balance sheet in full. Gains, losses, and prior service cost or credit first enter **other comprehensive income (OCI)**, accumulate in **accumulated other comprehensive income (AOCI)**, and are then **amortized** ("recycled") into NPPC over time. Paragraph references below reflect the standards as commonly published. Verify against the current codification, and note that actuarial software conventions and entity policy elections may vary.

| Term | Definition |
| --- | --- |
| **PBO** | Projected benefit obligation: actuarial present value of benefits attributed to service rendered to date, using assumed future salary levels where the formula depends on them |
| **ABO** | Accumulated benefit obligation: same as PBO but based on current salary levels |
| **Service cost** | Actuarial present value of benefits attributed to service rendered in the current period |
| **Interest cost** | Increase in the PBO from the passage of time, computed as the discount rate multiplied by the PBO (with adjustments for flows) |
| **EROA** | Expected long-term rate of return on plan assets |
| **MRV** | Market-related value of plan assets: either fair value or a calculated value that recognizes asset gains and losses over a period not exceeding five years |
| **Prior service cost (credit)** | Cost (credit) of benefit changes granted to employees for prior service, recognized in OCI when the amendment occurs |
| **Net gain or loss** | Cumulative effect of experience differing from assumptions and of changes in assumptions |
| **AOCI** | Accumulated other comprehensive income: balance sheet equity component holding unamortized prior service cost and net gains or losses (and any transition amounts) |
| **ARSP** | Average remaining service period of active plan participants expected to receive benefits |
| **Corridor** | Threshold equal to 10% of the greater of the PBO and MRV, within which net gains or losses are not amortized |
| **Reclassification adjustment** | Amount moved from AOCI into NPPC as amortization |

### Components of Net Periodic Pension Cost

ASC 715-30-35-4 identifies the following components.

$$NPPC = SC + IC - EROA \times MRV + AmortPSC + AmortG/L + AmortTA$$

| Component | Sign effect on cost | Source |
| --- | --- | --- |
| Service cost | Increases | Current-period benefit accrual |
| Interest cost | Increases | Discount rate × PBO |
| Expected return on plan assets | Decreases | EROA × MRV |
| Amortization of prior service cost (credit) | Increases (decreases) | Balance in AOCI |
| Amortization of net loss (gain) | Increases (decreases) | Balance in AOCI beyond the corridor |
| Amortization of transition asset or obligation | Increases (decreases) | Legacy balance from adoption of earlier standards, now largely fully amortized |
| Gain or loss recognized due to settlement or curtailment | Increases (decreases) | Event-driven |
| Special or contractual termination benefits | Increases | Event-driven |

#### Presentation Under ASU 2017-07

ASU 2017-07 changed where NPPC components appear in the income statement.

- **Service cost** is presented in the same line item(s) as other compensation cost arising from services rendered by the covered employees, typically within operating income.
- **All other components** (interest cost, expected return, amortization, settlement and curtailment effects) are presented **outside operating income**, in a separate line item or items, and the line items used must be disclosed if not separately presented.
- Only the **service cost component** is eligible for capitalization into assets such as inventory or self-constructed property, plant, and equipment.
- The standard applies retrospectively for presentation and prospectively for capitalization eligibility.

#### Flow of Amounts Through Net Periodic Cost and OCI

```mermaid
flowchart TD
    A["Plan events: amendments, assumption changes, experience differences, asset returns"] --> B{"Type of item"}
    B -- "Benefit change for past service" --> C["Prior service cost or credit recognized in OCI"]
    B -- "Gain or loss from assumptions or experience" --> D["Net gain or loss recognized in OCI"]
    C --> E["AOCI: unamortized prior service cost"]
    D --> F["AOCI: unamortized net gain or loss"]
    E --> G["Amortize over ARSP or other permitted period"]
    F --> H{"Exceeds corridor of 10% of greater of PBO and MRV?"}
    H -- "No" --> I["No amortization this year"]
    H -- "Yes" --> J["Amortize excess over ARSP or faster permitted method"]
    G --> K["Reclassification into net periodic pension cost"]
    J --> K
    K --> L["Net periodic pension cost, outside operating income except service cost"]
```

**Key Points**

- Cost components fall into three groups: those reflecting the current accrual (service cost), those reflecting the carrying cost and expected earnings of the plan (interest cost and expected return), and those reflecting delayed recognition (amortization).
- The balance sheet is not affected by amortization alone, because amortization moves amounts from AOCI to retained earnings via net income. The net effect on total equity is zero for the reclassification itself.
- Only service cost may be capitalized.

### Service Cost and Interest Cost

#### Service Cost

Service cost is determined under the **projected unit credit (PUC)** method using the benefit formula. Assumptions are set at the measurement date at the **start of the fiscal year**.

$$SC = \frac{1}{N} \cdot B_N \cdot v^{(R-a)} \cdot {}_{R-a}p_a \cdot \ddot{a}_R$$

where $N$ is total expected service at retirement, $B_N$ is the projected benefit at retirement, $v$ is the discount factor, ${}_{R-a}p_a$ is the probability of surviving to retirement age $R$, and $\ddot{a}_R$ is the annuity factor at retirement (equal to 1 for lump sums). Where the formula is back-ended, attribution follows the plan formula unless it assigns a disproportionate share of benefits to later years, in which case straight-line attribution applies [Inference: practice depends on specific plan design and actuarial judgment].

#### Interest Cost

$$IC = r_0 \times PBO_0 + \text{timing adjustments}$$

Interest cost also reflects interest on service cost accrued during the year and a reduction for benefit payments made during the year, weighted by timing. The same logic applies to the asset side for expected return.

#### Discount Rate Methods

The discount rate reflects rates at which the pension benefits could be effectively settled, based on high-quality fixed-income investments (ASC 715-30-35-43). Two approaches are common.

| Approach | Description |
| --- | --- |
| **Single weighted-average rate** | One rate derived from a yield curve or a bond portfolio matched to expected benefit cash flows, applied to both service cost and interest cost |
| **Spot rate (full yield curve) approach** | Individual spot rates applied to each projected cash flow for service cost and interest cost separately |

The spot rate approach is a change in estimate under US GAAP, applied prospectively, and can produce a lower or higher cost than the single-rate method depending on the shape of the yield curve [Inference: effect varies by curve shape and duration profile].

### Expected Return on Plan Assets and Market-Related Value

#### Mechanics

$$ERPA = EROA \times MRV_0 + \text{timing adjustments for contributions and benefit payments}$$

The EROA is set by management using the long-term target asset allocation and historical and forward-looking return expectations. It must be disclosed, along with the basis for selection.

- The expected return is **not** the actual return. The difference is an **asset gain or loss**, recognized in OCI in the period (unless the entity uses mark-to-market accounting).
- The **MRV** may be fair value or a calculated value. If a calculated value, it must recognize the difference between actual and expected return systematically, usually over up to five years, and the method must be applied consistently to all classes of assets.

#### Illustration of a Five-Year Smoothed MRV

Assume the entity recognizes asset gains and losses at 20% per year. Plan assets at fair value are 10,000, and the expected return is 7% (700) while the actual return is 1,200, giving an asset gain of 500 (USD thousands).

| Year | Gain recognized into MRV | Cumulative unrecognized gain |
| --- | --- | --- |
| Year of gain | 100 | 400 |
| Year 2 | 100 | 300 |
| Year 3 | 100 | 200 |
| Year 4 | 100 | 100 |
| Year 5 | 100 | 0 |

After the year of gain, MRV is lower than fair value by the unrecognized balance (400 at the first year-end, assuming no other gains or losses). MRV therefore lags fair value, which delays the effect on both expected return and the corridor test.

**Key Points**

- The EROA applies to the MRV, so a smoothed MRV lowers the volatility of expected return.
- Fair value, not MRV, appears on the balance sheet.
- An entity cannot choose different MRV methods for different asset classes.

### Prior Service Cost and Credit

#### Recognition

Plan amendments that increase benefits for prior service create **prior service cost**. Those that decrease benefits create **prior service credit**. Both are recognized in OCI at the amendment date (ASC 715-30-25-4 and 35-10). Prior service credits first offset any existing unamortized prior service cost in AOCI.

#### Amortization Methods

ASC 715-30-35-10 through 35-13 specifies the following.

1. **Years-of-service method (default).** Allocate cost to each future period in which active participants expected to receive benefits are expected to render service. The amortization fraction in period $t$ is:

$$\text{Amort}_t = PSC \times \frac{S_t}{\sum_{k=t}^{T} S_k}$$

where $S_t$ is the expected number of service years rendered by the group in period $t$ and the denominator is the remaining expected service years from the beginning of period $t$ to the end of the group's service period.

2. **Straight-line over ARSP (permitted alternative).** Amortize evenly over the average remaining service period of active participants. Consistent use is required.
3. **Remaining life expectancy.** If all or almost all plan participants are inactive, amortize over the average remaining life expectancy of those participants.
4. **Faster systematic method.** Permitted if consistently applied, for example amortizing over a shorter period.

Prior service cost and credit amortization for different amendments is tracked in layers, with each layer amortized separately from its date of origination.

#### Illustration

A plan amendment on 1 January increases benefits for past service. The prior service cost is 900 (USD thousands). The plan has 300 active employees, and the ARSP is 9 years.

- Straight-line: $900 / 9 = 100$ per year.
- Years-of-service method with a declining workforce: if expected service years are 300 in Year 1 and 2,700 total across all years, Year 1 amortization is $900 \times 300 / 2{,}700 = 100$. If the workforce shrinks faster than assumed in later years, the years-of-service method allocates more to early years than straight-line [Inference: depends on the demographic profile].

### Net Gains and Losses and the Corridor

#### Sources of Gains and Losses

| Source | Example |
| --- | --- |
| Assumption changes | Lower discount rate raises PBO and creates a loss |
| Demographic experience | Mortality, turnover, or retirement patterns differ from assumptions |
| Salary experience | Actual salary increases differ from assumed |
| Asset experience | Actual return minus expected return |

Gains and losses are recognized in OCI as they arise. The **cumulative net gain or loss** in AOCI at the start of the period is tested against the corridor.

#### Corridor Mechanics

$$Corridor = 10\% \times \max(PBO_0,\ MRV_0)$$



$$\text{Excess} = \max\left(0,\ |NetG/L_0| - Corridor\right)$$



$$\text{Amort}_{G/L} = \frac{\text{Excess}}{ARSP}$$

Amortization is a cost when the net amount is a loss and a reduction in cost when the net amount is a gain. The calculation uses beginning-of-year balances, and amortization is applied to the **excess only**, not to the whole accumulated amount.

- Gains and losses are **netted** within a single plan's net gain or loss balance.
- If almost all participants are inactive, the remaining life expectancy replaces ARSP.
- Gains and losses arising in the current year do not enter the corridor test until the following year.

```mermaid
flowchart TD
    A["Start of year: unamortized net gain or loss in AOCI"] --> B["Compute corridor: 10 percent of greater of PBO and MRV at start of year"]
    B --> C{"Absolute net gain or loss greater than corridor?"}
    C -- "No" --> D["Amortization = 0"]
    C -- "Yes" --> E["Excess = absolute net amount minus corridor"]
    E --> F["Amortization = Excess divided by ARSP, or by faster permitted period"]
    F --> G{"Net amount is loss or gain?"}
    G -- "Loss" --> H["Increase net periodic pension cost"]
    G -- "Gain" --> I["Decrease net periodic pension cost"]
```

#### Alternative Policies

| Policy | Description | Notes |
| --- | --- | --- |
| **Minimum corridor method (default)** | Amortize only the excess over the corridor, over ARSP | Most common baseline |
| **Faster systematic amortization** | Amortize the full unamortized balance or use a shorter period, consistently applied to both gains and losses | Must be systematic and consistent |
| **Immediate recognition** | Recognize gains and losses in income immediately | Permitted if applied consistently and disclosed |
| **Mark-to-market (MTM) accounting** | Recognize all gains and losses in earnings at year-end or interim remeasurement dates, with no AOCI deferral of these items | Policy election. Seen among certain large US sponsors [Inference] |

Under MTM, the cost components recognized ratably during the year are service cost, interest cost, and the **expected** return (or, in some entities, actual return recognized at remeasurement). The MTM adjustment is recognized outside operating income, and is not amortized.

**Key Points**

- The corridor is a minimum threshold, and entities may amortize faster but not slower.
- Corridor inputs are beginning-of-year values.
- Amortization period is ARSP, unless nearly all participants are inactive.

### Settlements, Curtailments, and Special Termination Benefits

#### Settlements (ASC 715-30-35-79 through 35-83)

A settlement is an irrevocable action that relieves the employer of primary responsibility for a PBO and eliminates significant risks related to the obligation and assets used to effect the settlement. Examples include lump-sum cash-outs and the purchase of non-participating annuity contracts.

- **Threshold test:** Settlement accounting is required if the cost of all settlements in a year exceeds the sum of service cost and interest cost for that year. This is an annual aggregate test. Entities may elect to apply settlement accounting even when the threshold is not exceeded, if applied consistently [Inference: policy election should be disclosed].
- **Recognition:** The employer recognizes a pro-rata portion of the unamortized net gain or loss (and sometimes the transition asset) equal to the percentage reduction in PBO attributable to the settlement.

$$\text{Settlement G/L} = \frac{PBO_{settled}}{PBO_{before}} \times \text{Unamortized Net G/L}$$

- Participating annuity contracts, where the employer retains risk, are not settlements. Whether a contract qualifies depends on its terms.
- On settlement, the associated amounts are reclassified from AOCI to earnings, and the settlement charge is presented outside operating income.

#### Curtailments (ASC 715-30-35-92 through 35-94)

A curtailment is an event that significantly reduces the expected years of future service of present employees or eliminates the accrual of defined benefits for a significant number of employees.

- **Curtailment loss** includes the write-off of unamortized prior service cost attributable to years of service no longer expected to be rendered, and is recognized when the loss is probable and reasonably estimable.
- **Curtailment gain** reduces the obligation and is recognized when the related employees terminate or the plan suspension or amendment is adopted. Under ASC 715-30-35-82 and 35-83, the net effect is combined with the unamortized gain or loss as needed. A gain reduces PBO net of any unrecognized net loss, and is recognized only when realized.

#### Special and Contractual Termination Benefits

- **Special termination benefits** (offered for a short period, for example an early-retirement window) are recognized when the employees accept the offer and the amount can be reasonably estimated.
- **Contractual termination benefits** are recognized when it is probable that employees will be entitled to benefits and the amount can be estimated.
- Both are recognized as components of NPPC outside service cost, in some presentation analyses [Inference: classification of these charges within the income statement requires careful reading of ASU 2017-07 and facts].

**Key Points**

- Settlement accounting is gated by a threshold test on an aggregate annual basis.
- Curtailment and settlement events trigger interim remeasurement when significant.
- Gains and losses from these events accelerate amounts out of AOCI.

### Comprehensive Worked Example

**Example**

Assumptions (USD thousands):

- Discount rate 5.0%. EROA 7.0%. ARSP 10 years.
- MRV is a smoothed value, opening MRV 9,000 versus opening fair value 9,500.
- Opening PBO 12,000. Opening plan assets (fair value) 9,500. Funded status (2,500).
- Opening AOCI: net loss 2,100. Prior service cost 500, layered from a single amendment with 5 years remaining under straight-line amortization over 10 years originally (annual amortization 50, but recomputed below for the year).
- Service cost 700.
- Benefits paid 800 (from plan assets). Employer contributions 600. All flows are at year-end for simplicity.
- Actual return on plan assets 380. Actuarial loss on PBO 450.
- MRV recognizes 20% of the asset loss each year (the current-year loss enters MRV in the following period).

Step 1: Interest cost.

$$IC = 5\% \times 12{,}000 = 600$$

Step 2: Expected return on assets.

$$ERPA = 7\% \times 9{,}000 = 630$$

Step 3: Prior service cost amortization. The layer has 500 remaining over 5 years remaining, so amortization is $500 / 5 = 100$ per year. (The layer's original term was shorter than ARSP because the amortization period was set by the then-remaining service of the amendment group.)

Step 4: Corridor test.

$$Corridor = 10\% \times \max(12{,}000,\ 9{,}000) = 1{,}200$$



$$\text{Excess} = 2{,}100 - 1{,}200 = 900$$



$$AmortG/L = 900 / 10 = 90$$

Step 5: Net periodic pension cost.

$$NPPC = 700 + 600 - 630 + 100 + 90 = 860$$

Step 6: Roll-forward of balances.

Closing PBO: $12{,}000 + 700 + 600 - 800 + 450 = 12{,}950$.

Closing plan assets: $9{,}500 + 380 + 600 - 800 = 9{,}680$.

Closing funded status: $9{,}680 - 12{,}950 = (3{,}270)$.

Step 7: OCI items arising in the period.

- Asset loss: actual return minus expected return, using the amount the plan recognizes in the cost calculation. Actual 380 against expected 630 gives a loss of 250.
- Actuarial loss on PBO: 450.
- Total net loss arising in OCI: $450 + 250 = 700$.

Step 8: AOCI roll-forward.

| AOCI component | Opening | Arising in period | Amortized into NPPC | Closing |
| --- | --- | --- | --- | --- |
| Net loss | 2,100 | 700 | (90) | 2,710 |
| Prior service cost | 500 | – | (100) | 400 |
| **Total (pre-tax)** | **2,600** | **700** | **(190)** | **3,110** |

**Output**

- **Net periodic pension cost:** 860, of which service cost 700 is presented in operating income and the remaining components total 160 ($600 - 630 + 100 + 90$) are presented outside operating income.
- **Balance sheet:** funded status liability of **3,270**.
- **OCI (pre-tax):** net loss arising 700, less reclassification of 190, gives net OCI loss of **510**.

Roll-forward check on the funded status liability: opening 2,500 plus NPPC 860 less contributions 600 plus net OCI loss 510 equals **3,270**.

Journal entry (pre-tax, simplified):

| Account | Debit | Credit |
| --- | --- | --- |
| Compensation expense (service cost) | 700 |  |
| Non-operating pension cost (other components) | 160 |  |
| OCI: net loss arising in period | 700 |  |
| OCI: reclassification of amortization |  | 190 |
| Cash |  | 600 |
| Accrued pension liability |  | 770 |

Check: debits $700 + 160 + 700 = 1{,}560$ equal credits $190 + 600 + 770 = 1{,}560$. The liability increase of 770 equals NPPC less contributions plus net OCI loss less nothing else ($860 - 600 + 510 = 770$).

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 400" width="820" height="400" role="img" aria-labelledby="svgTitle3">
<title id="svgTitle3">Net Periodic Pension Cost Build-Up and AOCI Reclassification (svg_diagram)</title>
<rect x="0" y="0" width="820" height="400" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">NPPC Build-Up and AOCI Reclassification (svg_diagram)</text>
<text x="410" y="46" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">Figures from the worked example, USD thousands</text>
<rect x="30" y="70" width="150" height="56" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="105" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Service cost</text>
<text x="105" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">+700</text>
<rect x="195" y="70" width="150" height="56" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="270" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Interest cost</text>
<text x="270" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">+600</text>
<rect x="360" y="70" width="150" height="56" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="435" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Expected return</text>
<text x="435" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">-630</text>
<rect x="525" y="70" width="130" height="56" fill="#fef9c3" stroke="#a16207" stroke-width="1.5" />
<text x="590" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Prior service cost</text>
<text x="590" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">+100</text>
<rect x="670" y="70" width="130" height="56" fill="#fef9c3" stroke="#a16207" stroke-width="1.5" />
<text x="735" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Net loss amortization</text>
<text x="735" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">+90</text>
<line x1="105" y1="126" x2="410" y2="186" stroke="#374151" stroke-width="1.5" marker-end="url(#arrow3)" />
<line x1="270" y1="126" x2="410" y2="186" stroke="#374151" stroke-width="1.5" marker-end="url(#arrow3)" />
<line x1="435" y1="126" x2="420" y2="186" stroke="#374151" stroke-width="1.5" marker-end="url(#arrow3)" />
<line x1="590" y1="126" x2="430" y2="186" stroke="#374151" stroke-width="1.5" marker-end="url(#arrow3)" />
<line x1="735" y1="126" x2="440" y2="186" stroke="#374151" stroke-width="1.5" marker-end="url(#arrow3)" />
<rect x="310" y="190" width="200" height="56" fill="#e5e7eb" stroke="#374151" stroke-width="1.5" />
<text x="410" y="212" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Net periodic pension cost</text>
<text x="410" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">860</text>
<line x1="360" y1="246" x2="200" y2="296" stroke="#374151" stroke-width="1.5" marker-end="url(#arrow3)" />
<line x1="460" y1="246" x2="620" y2="296" stroke="#374151" stroke-width="1.5" marker-end="url(#arrow3)" />
<rect x="60" y="300" width="280" height="60" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="200" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Within operating income</text>
<text x="200" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Service cost 700</text>
<rect x="480" y="300" width="280" height="60" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="620" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Outside operating income</text>
<text x="620" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Other components 160</text>
<text x="410" y="384" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#374151">Amortization 190 (100 + 90) is reclassified from AOCI into the cost above</text>
</svg>

### Forensic Analysis

The delayed recognition model gives sponsors several levers that can shift reported earnings across periods and between operating and non-operating lines.

#### Risk Areas

| Risk area | Mechanism |
| --- | --- |
| Aggressive EROA | Raising the assumed return directly reduces NPPC without any economic change |
| Discount rate selection | A higher rate reduces the PBO, service cost, and interest cost simultaneously |
| Smoothed MRV | A calculated MRV lagging a falling market keeps expected return high and delays recognition of losses |
| Corridor and amortization policy | Choosing the slowest permitted method, or a long ARSP, defers loss recognition |
| Amortization period for prior service cost | A longer period than supportable reduces annual cost |
| Timing of plan amendments | Benefit cuts create immediate prior service credits that may be amortized into income, or accelerated through curtailment gains |
| Settlement threshold management | Timing lump-sum windows to stay below the threshold (avoiding settlement charges) or to trigger gains |
| Classification of components | Placing recurring costs outside operating income inflates operating margins (a common and permitted result of ASU 2017-07, which analysts should adjust for) |
| Capitalization | Capitalizing service cost into inventory or fixed assets defers expense |
| MTM election changes | Switching accounting policy may remove accumulated AOCI losses from future earnings, though a preferability justification is required |
| Mortality and demographic assumptions | Optimistic longevity or turnover assumptions understate the PBO |

#### Analytical Tests

1. **Expense reconstruction.** Rebuild each component from disclosed assumptions, balances, and flows. Material unexplained gaps signal undisclosed methods or timing conventions.
2. **EROA reasonableness.** Compare the EROA with realized multi-year returns and the return implied by the disclosed target allocation. Illustration: an EROA of 7.0% against a realized five-year average of 4.0% on plan assets of 9,500 overstates annual income by about $3.0\% \times 9{,}500 = 285$. On pre-tax income of 2,500 this is about 11%.
3. **MRV versus fair value gap.** A large positive gap (fair value below MRV) means unrecognized asset losses are still to flow into expected return and the corridor test.
4. **Unamortized loss to corridor ratio.** Compute $|NetG/L| / Corridor$. A ratio above 1 means future cost increases from amortization, and a large ratio indicates substantial deferred cost.
5. **Deferred AOCI loss as a share of equity.** A high ratio indicates the balance sheet has absorbed losses that earnings have not yet reflected.
6. **Discount rate benchmarking.** Compare with published high-quality corporate bond curves at the same duration and peer disclosures. Illustration: for a PBO of 12,950 with modified duration 12, a 25 basis point favorable gap understates the PBO by roughly $12 \times 0.0025 \times 12{,}950 \approx 388$ (about 3%).
7. **Amortization period consistency.** Compare ARSP disclosure year to year and against headcount trends. A lengthening ARSP without workforce changes warrants inquiry.
8. **Pension income and cost relative to earnings.** Track NPPC divided by pre-tax income and the contribution of non-operating pension components to earnings.
9. **Cash versus expense comparison.** Persistent employer contributions well below expense, or expense well below service cost plus interest cost, signals reliance on expected return and deferral.
10. **Cross-document consistency.** Tie disclosed balances to actuarial valuation reports, trustee and custodian statements, and regulatory filings such as US Form 5500.

[Inference] Thresholds for "aggressive" depend on asset mix, plan maturity, and market regime, and are judgment-based.

#### Investigative and Audit Procedures

- Obtain the **actuarial valuation report** and census data, and test data completeness and accuracy.
- Engage an **actuary or valuation specialist** to recompute the PBO, service cost, and sensitivity to the discount rate and EROA.
- Reconcile the **MRV calculation** to the policy and to the underlying asset gains and losses, confirming consistent application across asset classes.
- Test **layered amortization schedules** for prior service cost and net gain or loss, and confirm no layer is amortized below its balance.
- Review **board minutes** for plan amendments, early retirement windows, and lump-sum offerings near period end, and recompute the settlement threshold.
- Evaluate the **income statement classification** of each component, including capitalization eligibility.
- Examine any **change in accounting policy** (MTM election, MRV method, discount rate approach) for preferability support and retrospective application where required.

**Key Points**

- Reconstruct cost components independently, and compare to reported figures.
- EROA, discount rate, and amortization policy are the highest-impact discretionary inputs.
- Deferred AOCI balances reveal cost that has not yet reached earnings.

### Disclosure Requirements

ASC 715-20-50 requires, with details varying by entity type and standard version:

- Reconciliations of opening to closing PBO (or ABO and APBO for postretirement) and plan assets, showing service cost, interest cost, actuarial gains and losses, benefits paid, contributions, plan amendments, settlements, and curtailments.
- The components of net periodic benefit cost, and the line items in which they are presented.
- Amounts recognized in OCI during the period, and reclassification adjustments from AOCI.
- Amounts in AOCI not yet recognized as components of net periodic cost, split between net gain or loss and prior service cost or credit.
- Estimated amounts in AOCI expected to be recognized as components of cost in the next fiscal year.
- Weighted-average assumptions: discount rate, rate of compensation increase, and EROA.
- Description of the basis for the EROA selection.
- Fair value of plan assets by class and by fair value hierarchy level, with NAV practical expedient items reconciled.
- Target and actual asset allocations, and investment policy.
- Expected contributions and expected benefit payments for the next five years and for the following five-year period in aggregate.
- Accounting policy elections, such as MTM, faster amortization, and the MRV method.

### Common Errors and Pitfalls

- Applying the corridor to closing rather than opening balances.
- Amortizing the entire accumulated net loss instead of only the excess over the corridor.
- Using fair value instead of MRV (or vice versa) when the entity's policy specifies otherwise for expected return.
- Using the greater of PBO and **plan assets at fair value** rather than the greater of PBO and **MRV** in the corridor test.
- Ignoring the requirement that gains and losses arising in the current year enter the corridor test only in the following year.
- Presenting all components within operating income, contrary to ASU 2017-07.
- Capitalizing components other than service cost.
- Reclassifying amortization without removing it from AOCI, so the item is double counted.
- Allowing prior service credits to offset net losses rather than first offsetting existing prior service cost.
- Amortizing prior service cost over a period longer than the ARSP without support.
- Failing to apply the settlement threshold test on an aggregate annual basis.
- Netting overfunded and underfunded plans on the balance sheet. Overfunded plans are aggregated as assets and underfunded plans as liabilities.
- Presenting a settlement charge within operating income.
- Forgetting the deferred tax effect on OCI and AOCI items in the full financial statements, which are presented net of tax.

**Conclusion**

US GAAP pension cost combines current-period accrual, the time value of the obligation, an expected rather than actual asset return, and systematic recycling of previously deferred amounts from AOCI. The key issues are:

- **Components:** service cost, interest cost, expected return, and amortization of prior service cost and net gains or losses, with only service cost in operating income and eligible for capitalization.
- **Amortization:** prior service cost follows the years-of-service or straight-line approach, and net gains and losses follow the 10% corridor over ARSP, with faster or immediate recognition permitted if consistent.
- **Events:** settlements and curtailments accelerate AOCI recycling.
- **Forensic exposure:** EROA, discount rate, MRV smoothing, amortization policy, and event timing shape reported earnings and warrant independent recomputation.

**Related Topics**

- Projected unit credit method and benefit attribution
- Plan assets, funded status, and the asset ceiling under IFRS
- Service cost, net interest, and remeasurements under IAS 19
- Mark-to-market pension accounting policy election
- Settlements, curtailments, and termination benefits
- Other postretirement benefits (ASC 715-60) and health care cost trend rates
- Discount rate determination: yield curve and spot rate approach
- Deferred taxes on pension OCI items
- Pension de-risking, annuity purchases, and lump-sum windows
- Forensic analysis of pension assumptions and earnings quality