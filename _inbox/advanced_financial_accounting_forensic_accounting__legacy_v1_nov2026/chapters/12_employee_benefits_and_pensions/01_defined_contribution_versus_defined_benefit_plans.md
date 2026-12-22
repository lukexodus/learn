## Defined Contribution versus Defined Benefit Plans


### Overview

Post-employment plans fall into two broad families. In a **defined contribution (DC) plan**, the employer pays fixed contributions and the employee's retirement benefit depends on those contributions and the investment results. In a **defined benefit (DB) plan**, the employer promises a specified benefit, usually based on salary and service, and bears the risk that the funding and investment performance will be insufficient.

The distinction matters for four reasons:

- **Risk allocation:** who bears investment, longevity, and inflation risk.
- **Accounting:** DC accounting is simple and cash-like, while DB accounting requires actuarial valuation and recognizes a net asset or liability.
- **Earnings and balance sheet volatility:** DB plans can swing reported income, equity, and leverage.
- **Fraud and error risk:** DB plans carry estimation and manipulation risk, while DC plans carry cash-handling and fiduciary risk.

This topic covers classification, accounting under IFRS (IAS 19) and US GAAP (ASC 715), worked examples, disclosures, the regulatory limits that frame each plan type, and a forensic accounting lens.

**Key Points**

- Classification follows the **substance** of the employer's obligation, not the plan's label. A plan that guarantees an outcome may be a DB plan even if it looks like a DC plan.
- DC accounting recognizes an expense equal to contributions earned by employees in the period, and accrues any unpaid portion.
- DB accounting measures the obligation with the projected unit credit method, measures plan assets at fair value, and recognizes the net funded position.
- IFRS and US GAAP differ on how actuarial gains and losses, expected returns, and past service cost reach profit or loss.
- Multi-employer plans, hybrid plans (such as cash balance plans), and guarantees are the main areas where classification is judgmental.
- Forensic risk concentrates in DB assumptions (discount rate, expected return, mortality), Level 3 plan assets, and, for DC plans, failures to remit employee deferrals.

---

### Risk Allocation

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 340" width="720" height="340" role="img">
<title>Risk Allocation in DC and DB Plans (svg_diagram)</title>
<rect x="0" y="0" width="720" height="340" fill="#ffffff" />
<text x="360" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Risk Allocation in DC and DB Plans (svg_diagram)</text>
<text x="350" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Defined Contribution</text>
<text x="590" y="72" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Defined Benefit</text>
<text x="20" y="118" font-family="Arial, sans-serif" font-size="13" fill="#111111">Investment risk</text>
<rect x="240" y="95" width="220" height="36" rx="6" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="1.5" />
<text x="350" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Employee</text>
<rect x="480" y="95" width="220" height="36" rx="6" fill="#fdf2e3" stroke="#c05621" stroke-width="1.5" />
<text x="590" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Employer</text>
<text x="20" y="164" font-family="Arial, sans-serif" font-size="13" fill="#111111">Longevity risk</text>
<rect x="240" y="141" width="220" height="36" rx="6" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="1.5" />
<text x="350" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Employee</text>
<rect x="480" y="141" width="220" height="36" rx="6" fill="#fdf2e3" stroke="#c05621" stroke-width="1.5" />
<text x="590" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Employer</text>
<text x="20" y="210" font-family="Arial, sans-serif" font-size="13" fill="#111111">Benefit adequacy risk</text>
<rect x="240" y="187" width="220" height="36" rx="6" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="1.5" />
<text x="350" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Employee</text>
<rect x="480" y="187" width="220" height="36" rx="6" fill="#fdf2e3" stroke="#c05621" stroke-width="1.5" />
<text x="590" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Employer</text>
<text x="20" y="256" font-family="Arial, sans-serif" font-size="13" fill="#111111">Employer cost volatility</text>
<rect x="240" y="233" width="220" height="36" rx="6" fill="#eaf7ec" stroke="#2f855a" stroke-width="1.5" />
<text x="350" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Low: fixed contributions</text>
<rect x="480" y="233" width="220" height="36" rx="6" fill="#fdf2e3" stroke="#c05621" stroke-width="1.5" />
<text x="590" y="256" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">High: assumptions and markets</text>
<text x="20" y="302" font-family="Arial, sans-serif" font-size="13" fill="#111111">Balance sheet effect</text>
<rect x="240" y="279" width="220" height="36" rx="6" fill="#eaf7ec" stroke="#2f855a" stroke-width="1.5" />
<text x="350" y="302" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Accrued contribution only</text>
<rect x="480" y="279" width="220" height="36" rx="6" fill="#fdf2e3" stroke="#c05621" stroke-width="1.5" />
<text x="590" y="302" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Net DB liability (asset)</text>
</svg>

#### Core Comparison

| Feature | Defined contribution | Defined benefit |
| --- | --- | --- |
| Employer promise | Fixed contributions (a formula for what goes in) | Specified benefit (a formula for what comes out) |
| Benefit at retirement | Account balance (contributions plus investment results) | Typically salary and service based, or a fixed amount per year of service |
| Investment risk | Employee | Employer |
| Longevity risk | Employee (may outlive savings) | Employer (pays for life) |
| Accounting complexity | Low | High, requires actuarial valuation |
| Employer cost predictability | High | Low |
| Portability | Typically portable | Typically less portable, often vested after a service period |
| Typical vehicles | 401(k), 403(b), profit-sharing, defined contribution pensions, many provident funds | Final-salary plans, career-average plans, cash balance plans (US), traditional pensions |
| Funding rules (US) | Contribution limits, nondiscrimination testing | Minimum funding, PBGC insurance, benefit limits |

---

### Classification

#### IFRS (IAS 19)

IAS 19 defines the two plan types by the employer's remaining obligation.

- **Defined contribution plans:** post-employment benefit plans under which the entity pays fixed contributions into a separate entity and has **no legal or constructive obligation** to pay further contributions if the fund does not hold enough assets to pay all employee benefits relating to current and prior service.
- **Defined benefit plans:** all post-employment benefit plans other than DC plans.

**Classification principles**

- **Substance over form:** the classification depends on the plan's economic substance as expressed in its terms and conditions, and on any constructive obligation created by past practice or statements.
- **Guarantees:** if the employer guarantees a minimum return or a minimum benefit, or is otherwise exposed to funding shortfalls, the plan generally has DB characteristics.
- **Multi-employer plans:** classified as DC or DB by their terms. If the plan is DB but there is insufficient information to account for it as DB, the entity accounts for it as a DC plan and discloses that fact and the available information.
- **State plans:** accounted for as DC when the entity's obligation is limited to the contributions it is required to pay.
- **Group plans:** where a parent and subsidiaries share a DB plan, the allocation of cost depends on whether a contractual arrangement or stated policy exists for charging the net DB cost.
- **Insured benefits:** a plan funded through insurance is DC only if the employer has no legal or constructive obligation to pay further amounts if the insurer fails to pay all benefits.

#### US GAAP (ASC 715)

| Topic | Codification |
| --- | --- |
| DB pension plans | ASC 715-30 |
| Other postretirement benefits (such as retiree health) | ASC 715-60 |
| Defined contribution plans | ASC 715-70 |
| Multi-employer plans | ASC 715-80 |
| General disclosures | ASC 715-20 |

US GAAP classifies a plan as DB if it provides a benefit determined by a formula (typically related to compensation and service) and as DC if it provides an individual account with benefits based on contributions, investment results, and forfeitures.

#### Classification Decision Flow

```mermaid
flowchart TD
    A["Post-employment benefit arrangement"] --> B{"Is the employer obligation limited to fixed contributions to a separate entity?"}
    B -- Yes --> C{"Any legal or constructive obligation for further contributions or guaranteed outcomes?"}
    C -- No --> D["Defined contribution plan"]
    C -- Yes --> E["Defined benefit plan"]
    B -- No --> E
    A --> F{"Is it a multi-employer plan?"}
    F -- Yes --> G{"Sufficient information to apply DB accounting?"}
    G -- Yes --> E
    G -- No --> H["Account as DC and disclose the limitation"]
    D --> I["Expense equals contributions earned, accrue unpaid amounts"]
    E --> J["Projected unit credit, plan assets at fair value, recognize net position"]
```

---

### Accounting for Defined Contribution Plans

#### IFRS (IAS 19, Paragraphs 50–54)

- Recognize the contribution payable for service rendered in the period as a **liability** (accrued expense), after deducting contributions already paid.
- Recognize the corresponding cost as an **expense**, unless another IFRS requires inclusion in the cost of an asset (for example, inventory or property, plant and equipment).
- If contributions are not expected to be settled wholly within twelve months after the end of the period in which service is rendered, **discount** them using the high-quality corporate bond rate required for DB plans.
- If paid contributions exceed the amount due, recognize the excess as a **prepaid asset** to the extent it will reduce future payments or produce a cash refund.
- Disclose the expense recognized for DC plans, and separately the amount for key management personnel (IAS 24).

#### US GAAP (ASC 715-70)

- Cost recognized for the period equals the **contribution called for** in that period.
- If a plan requires contributions for periods after an employee retires or terminates, the estimated cost is accrued during the employee's service.
- Disclose the amount of cost recognized for DC plans separately from DB plans, and describe the nature of the plan, including any significant changes such as a change in employer matching.

#### Typical Features That Affect the Expense

| Feature | Accounting effect |
| --- | --- |
| Employer matching contributions | Expense as employees earn the match |
| Non-elective (profit-sharing) contributions | Expense when the obligation arises, often accrued over the service period |
| Vesting schedules and forfeitures | Forfeitures applied to fund contributions reduce the employer's cash cost. Follow the plan terms and policy |
| Discretionary contributions determined after year-end | Accrue when probable and estimable, using the relevant guidance for the obligation |
| Capitalizable labor | Include in asset cost where compensation is capitalized (inventory, self-constructed assets) |

---

### Accounting for Defined Benefit Plans

#### Measurement Under IFRS (IAS 19)

1. **Projected unit credit method** to measure the present value of the defined benefit obligation (DBO) and the related current service cost and past service cost.
2. **Attribution of benefit** to periods of service based on the plan's benefit formula, or on a straight-line basis if later service leads to a materially higher benefit level.
3. **Unbiased and mutually compatible actuarial assumptions**, with the discount rate based on market yields on high-quality corporate bonds (government bonds if there is no deep market for such corporate bonds).
4. **Plan assets measured at fair value**, which exclude unpaid employer contributions and non-transferable financial instruments issued by the entity.

**Net defined benefit liability (asset)**

$$\text{Net DB Liability (Asset)} = \text{PV of DBO} - \text{FV of Plan Assets}$$

If the result is an asset, it is limited by the **asset ceiling**: the present value of economic benefits available as refunds from the plan or reductions in future contributions (IFRIC 14 provides guidance, including on minimum funding requirements).

**Components of defined benefit cost**

| Component | Where recognized |
| --- | --- |
| Current service cost | Profit or loss |
| Past service cost (plan amendments, curtailments) | Profit or loss, at the earlier of the amendment or curtailment date and the date related restructuring or termination costs are recognized |
| Gain or loss on settlement | Profit or loss |
| Net interest on the net DB liability (asset) | Profit or loss |
| Remeasurements: actuarial gains and losses, return on plan assets excluding interest, change in the effect of the asset ceiling excluding interest | Other comprehensive income, never reclassified to profit or loss (entities may transfer within equity) |

**Roll-forward formulas**

$$DBO_{\text{end}} = DBO_{\text{beg}} + SC + IC + PSC - B \pm \text{Settlements} + \text{Remeasurement}_{DBO}$$



$$IC = r \times DBO_{\text{beg}} \; (\text{adjusted for timing of benefit payments and changes})$$



$$PA_{\text{end}} = PA_{\text{beg}} + II + C - B + \text{Remeasurement}_{PA}$$



$$II = r \times PA_{\text{beg}} \; (\text{same discount rate } r)$$



$$\text{Remeasurement}_{PA} = \text{Actual Return} - II$$

Where $SC$ is current service cost, $IC$ is interest cost, $PSC$ is past service cost, $B$ is benefits paid, $II$ is interest income on plan assets, and $C$ is contributions.

**Plan amendment, curtailment, or settlement:** after such an event, the entity uses the updated assumptions to determine current service cost and net interest for the remainder of the reporting period.

#### Measurement Under US GAAP (ASC 715-30)

- **Obligation:** the projected benefit obligation (PBO) measured using the projected unit credit method for pay-related plans, and the accumulated benefit obligation (ABO) for certain disclosures and minimum liability concepts.
- **Funded status:** the entity recognizes the overfunded status as an asset and the underfunded status as a liability, with no asset ceiling. The balance sheet reflects the difference between the fair value of plan assets and the PBO.
- **Discount rate:** rates at which the pension benefits could be effectively settled, generally by reference to high-quality fixed-income investments.
- **Expected long-term rate of return on plan assets** is used to compute the expected return component.

**Net periodic pension cost (NPPC)**

$$NPPC = SC + IC - ERA + \text{Amort}_{PSC} + \text{Amort}_{G/L} \pm \text{Settlement and Curtailment Effects}$$

Where $ERA$ is the expected return on plan assets, equal to the expected long-term rate of return multiplied by the market-related value of plan assets (MRVA). The MRVA is either fair value or a calculated value that recognizes changes in fair value systematically over a period of up to five years.

**Delayed recognition through OCI**

- Actuarial gains and losses and prior service cost arising in the period but not yet recognized in NPPC are recognized in **other comprehensive income** (accumulated in AOCI) and later amortized into NPPC.
- **Corridor approach:** if the unrecognized net gain or loss at the start of the year exceeds 10% of the greater of the PBO and the MRVA, the excess is amortized over the average remaining service period of active employees (or the average remaining life expectancy if most participants are inactive).

$$\text{Minimum Amortization} = \frac{\left|\text{Net Gain/Loss}\right| - 10\% \times \max(PBO,\ MRVA)}{\text{Average Remaining Service Period}}$$

- **Faster recognition:** a consistently applied systematic method that recognizes gains and losses faster is permitted, including immediate recognition in earnings at year-end (often called mark-to-market accounting).

**Income statement presentation (ASU 2017-07)**

- The **service cost** component is presented in the same line item(s) as other compensation costs arising from services rendered by the covered employees.
- The **other components** (interest cost, expected return on assets, amortization, settlement and curtailment effects) are presented separately outside income from operations.
- Only the service cost component is eligible for capitalization.

**Settlement accounting:** a settlement (such as a lump-sum payout program or an annuity purchase that relieves the employer of the obligation) triggers recognition of a pro rata portion of the AOCI net loss or gain when the cost of all settlements in the year exceeds the sum of the service cost and interest cost components (the threshold test), unless the entity has elected to apply settlement accounting regardless of that threshold.

#### IFRS and US GAAP Comparison for DB Plans

| Topic | IFRS (IAS 19) | US GAAP (ASC 715) |
| --- | --- | --- |
| Obligation measurement | Projected unit credit, DBO | Projected unit credit, PBO (ABO for specific purposes) |
| Balance sheet | Net DB liability (asset), asset ceiling applies | Funded status, no asset ceiling |
| Actuarial gains and losses | OCI, never recycled to profit or loss | OCI (AOCI), amortized through NPPC via corridor or faster methods |
| Return on plan assets in earnings | Discount rate multiplied by plan assets (net interest) | Expected long-term return multiplied by MRVA |
| Past service cost | Immediately in profit or loss | AOCI, then amortized, generally over remaining service |
| Presentation in profit or loss | Service cost and net interest recognized in profit or loss | Service cost with compensation, other components outside operations |
| Settlement | Gain or loss in profit or loss at settlement | Recognized once the settlement threshold is met |
| Discount rate | High-quality corporate bonds (government bonds if no deep market) | Rate at which benefits could be effectively settled, high-quality fixed income |
| Disclosure | IAS 19.135–147 | ASC 715-20-50 |

---

### Actuarial Assumptions

| Assumption | Effect on DBO and cost | Typical source |
| --- | --- | --- |
| Discount rate | Lower rate increases DBO. Sensitivity grows with the duration of the obligation | Market yields on high-quality corporate bonds at the measurement date |
| Salary growth | Higher growth increases DBO for pay-related plans | Company policy, inflation, and labor market data |
| Mortality and longevity | Longer lives increase DBO | Standard mortality tables with improvement scales, adjusted for plan experience |
| Inflation | Affects indexed benefits and salary growth | Market-implied inflation or economic forecasts |
| Employee turnover and retirement age | Affects vesting and benefit timing | Plan experience |
| Expected return on assets (US GAAP) | Higher expected return reduces NPPC | Asset allocation and long-term capital market assumptions |
| Interest crediting rate (cash balance plans) | Drives the projected account balances | Plan terms |

**Duration sensitivity:** for small rate changes, the DBO moves approximately inversely with the discount rate.

$$\Delta DBO \approx -D \times \Delta r \times DBO$$

Where $D$ is the modified duration of the obligation. A plan with a 14-year duration and a DBO of $555m would see an increase of roughly $78m (14% of $555m) for a 1 percentage point fall in the discount rate, before any offsetting change in plan assets.

---

### Regulatory and Funding Context (United States)

Accounting expense and funding are separate concepts. Funding obligations arise from ERISA and the Internal Revenue Code, while expense arises from ASC 715 or IAS 19.

**Defined contribution limits for 2026.** The 2026 elective deferral limit for 401(k), 403(b), and 457(b) plans is $24,500, the age-50 catch-up is $8,000, the catch-up for participants turning 60 to 63 is $11,250, the Section 415(c) limit on total annual contributions to a DC plan is $72,000, the Section 415(b) limit on the annual benefit under a DB plan is $290,000, and the compensation limit under Section 401(a)(17) is $360,000. [jdsupra](https://www.jdsupra.com/legalnews/irs-announces-2026-retirement-plan-9385923/)

| Limit (2026) | Amount |
| --- | --- |
| Elective deferrals (401(k), 403(b), 457(b)) | $24,500 |
| Catch-up contribution (age 50 and older) | $8,000 |
| Catch-up contribution (ages 60 to 63) | $11,250 |
| Annual additions to a DC plan (Section 415(c)) | $72,000 |
| Annual benefit under a DB plan (Section 415(b)) | $290,000 |
| Annual compensation limit (Section 401(a)(17)) | $360,000 |
| Highly compensated employee threshold | $160,000 |

Under the SECURE 2.0 rules, high earners' catch-up contributions generally must be made as Roth contributions, and a plan without a Roth feature would prevent those participants from making catch-up contributions. The wage threshold for that rule is $150,000 of prior-year FICA wages. [carmodylaw](https://www.carmodylaw.com/irs-publishes-2026-retirement-plan-limits/)

**Other regulatory features**

- **DC plans:** nondiscrimination testing (ADP and ACP tests unless a safe harbor design is used), fiduciary duties under ERISA, and timely remittance of participant contributions.
- **DB plans:** minimum funding requirements under the Internal Revenue Code and ERISA, Pension Benefit Guaranty Corporation (PBGC) coverage and premiums, and annual actuarial certification.
- **Annual reporting:** Form 5500 filings for most plans, with an independent audit generally required for plans with 100 or more participants.

[Verify: dollar limits, thresholds, and participant-count rules change over time, so confirm current-year figures and effective dates.]

---

### Worked Examples

#### Example 1: Defined Contribution Plan Expense

**Example**

An entity sponsors a 401(k) plan with these terms:

- Employer matching: 100% of the first 3% of pay deferred, plus 50% of the next 2%, so a maximum match of 4% of pay.
- Non-elective contribution: 2% of pay for all eligible employees.
- Total eligible payroll: $50.0m, of which $40.0m belongs to participants who defer at least 5% of pay.

Calculation:

$$\text{Match} = 4\% \times 40.0 = 1.6$$



$$\text{Non-elective} = 2\% \times 50.0 = 1.0$$



$$\text{Total expense} = 1.6 + 1.0 = 2.6$$

The entity deposited $2.2m by year-end and deposited the remaining $0.4m in January.

| Account | Debit | Credit |
| --- | --- | --- |
| Employee benefit expense | 2.6 |  |
| Cash |  | 2.2 |
| Accrued pension contributions |  | 0.4 |

**Output**

Expense is $2.6m, with $0.4m accrued as a liability at year-end. Disclosure states that the entity recognized $2.6m as expense for DC plans.

#### Example 2: Defined Benefit Plan Under IFRS (IAS 19)

**Example**

Amounts in $m. The discount rate is 5%.

| Item | Amount |
| --- | --- |
| DBO, beginning | 500.0 |
| Plan assets, beginning | 430.0 |
| Current service cost | 40.0 |
| Employer contributions | 35.0 |
| Benefits paid | 28.0 |
| Actual return on plan assets | 15.0 |
| Actuarial loss on DBO (discount rate decline) | 18.0 |

Timing of cash flows within the year is ignored for simplicity.

DBO roll-forward:

| Item | Amount |
| --- | --- |
| Beginning DBO | 500.0 |
| Current service cost | 40.0 |
| Interest cost (5% × 500.0) | 25.0 |
| Benefits paid | (28.0) |
| Actuarial loss | 18.0 |
| **Ending DBO** | **555.0** |

Plan asset roll-forward:

| Item | Amount |
| --- | --- |
| Beginning plan assets | 430.0 |
| Interest income (5% × 430.0) | 21.5 |
| Employer contributions | 35.0 |
| Benefits paid | (28.0) |
| Remeasurement (15.0 actual − 21.5 interest income) | (6.5) |
| **Ending plan assets** | **452.0** |

Net DB liability: $555.0 - 452.0 = 103.0$ (opening net liability: $500.0 - 430.0 = 70.0$).

Profit or loss and OCI:

| Item | Amount |
| --- | --- |
| Current service cost | 40.0 |
| Net interest (25.0 − 21.5) | 3.5 |
| **Charge to profit or loss** | **43.5** |
| Remeasurement loss on DBO | 18.0 |
| Remeasurement loss on plan assets | 6.5 |
| **Loss in OCI** | **24.5** |

Journal entries:

| Account | Debit | Credit |
| --- | --- | --- |
| Employee benefit expense (service cost) | 40.0 |  |
| Finance cost (net interest) | 3.5 |  |
| Remeasurement loss in OCI | 24.5 |  |
| Net defined benefit liability |  | 68.0 |
| Net defined benefit liability | 35.0 |  |
| Cash (employer contributions) |  | 35.0 |

**Output**

The reconciliation holds: $70.0 + 43.5 + 24.5 - 35.0 = 103.0$. Both profit or loss and equity are affected, but only $43.5m runs through profit or loss, while the $24.5m remeasurement loss goes to OCI and is not recycled.

#### Example 3: The Same Plan Under US GAAP (ASC 715)

**Example**

Use the same data as Example 2, with these additional US GAAP inputs:

- Expected long-term rate of return on assets: 7%, applied to an MRVA equal to fair value of $430.0m at the start of the year.
- Opening AOCI: net actuarial loss of $65.0m and unamortized prior service cost of $2.0m (to be amortized this year).
- Average remaining service period: 10 years.

Expected return on assets: $7\% \times 430.0 = 30.1$.

Corridor:

$$10\% \times \max(500.0,\ 430.0) = 50.0$$



$$\text{Excess} = 65.0 - 50.0 = 15.0$$



$$\text{Amortization of net loss} = \frac{15.0}{10} = 1.5$$

Net periodic pension cost:

| Component | Amount |
| --- | --- |
| Service cost | 40.0 |
| Interest cost | 25.0 |
| Expected return on plan assets | (30.1) |
| Amortization of prior service cost | 2.0 |
| Amortization of net loss | 1.5 |
| **NPPC** | **38.4** |

Under ASU 2017-07, service cost of $40.0m is presented within operating compensation costs, and the other components, a net credit of $1.6m ($25.0 - 30.1 + 2.0 + 1.5 = -1.6$), are presented outside operating income.

Gains and losses arising in the year:

| Item | Amount |
| --- | --- |
| Asset loss (15.0 actual − 30.1 expected) | (15.1) |
| Liability loss (discount rate decline) | (18.0) |
| **New net loss recognized in OCI** | **(33.1)** |
| Reclassification of amortization to NPPC (1.5 + 2.0) | 3.5 |
| **Net OCI effect** | **(29.6)** |

**Output**

Funded status is still a $103.0m deficit. Reconciliation: $70.0 + 38.4 + 29.6 - 35.0 = 103.0$. The balance sheet liability equals the IFRS result, but profit or loss bears $38.4m (versus $43.5m under IFRS) because of the expected return convention and the amortization pattern, and the deferred portion sits in AOCI.

#### Example 4: Illustrative DB Plan Disclosure Extract

**Example**

> *Defined benefit plans.* The group sponsors funded DB plans that provide benefits based on final pensionable salary. The plans expose the group to investment, interest rate, longevity, and inflation risks. At year-end the DBO was $555.0m (prior year: $500.0m) and the fair value of plan assets was $452.0m (prior year: $430.0m), resulting in a net liability of $103.0m. The weighted-average discount rate was 5.0\%. A 0.5 percentage point decrease in the discount rate would increase the DBO by approximately $40m. The group expects to contribute $38.0m in the next year. The weighted-average duration of the obligation is 14 years.

---

### Multi-employer Plans

| Aspect | IFRS (IAS 19) | US GAAP (ASC 715-80) |
| --- | --- | --- |
| Accounting | Classify by plan terms. If DB but insufficient information, account as DC | Recognize contributions required for the period as cost |
| Withdrawal obligations | Consider provisions and contingent liabilities | Recognize when withdrawal is probable and reasonably estimable under contingency guidance [Verify: confirm applicable criteria for the specific plan] |
| Key disclosures | Nature, funding arrangements, expected contributions, surplus or deficit effects | Plan name, identification number, funded status zone, contributions by plan, rehabilitation or funding improvement plan status |

Multi-employer plans are a classic source of **hidden liabilities** because one employer's withdrawal can trigger an allocation of unfunded vested benefits.

---

### Hybrid and Evolving Arrangements

- **Cash balance plans** credit a hypothetical account with pay credits and interest credits. They are DB plans for accounting because the employer bears the investment and interest crediting risk.
- **Market-return cash balance plans:** On 10 June 2026 the FASB issued a proposed update to amend ASC 715-30 for certain market-based cash balance plans, setting the discount rate equal to the assumed interest crediting rate when measuring the PBO, with parallel changes for plan accounting under ASC 960, and comments were due by 10 August 2026. The proposal would apply prospectively starting at the next pension measurement date. [Unverified: whether the proposal has been finalized or revised, so confirm the current status.] [milliman](https://milliman.com/en/insight/fasb-proposes-accounting-changes-market-based-cash-balance)[milliman](https://milliman.com/en/insight/fasb-proposes-accounting-changes-market-based-cash-balance)
- **IFRS and asset-return-dependent benefits:** The IASB researched whether to amend IAS 19 for pension benefits that depend on asset returns, but decided not to develop amendments because its research did not find enough evidence that such benefits are widely offered across jurisdictions. [ifrs](https://www.ifrs.org/content/ifrs/home/projects/work-plan/pension-benefits-that-depend-on-asset-returns.html)
- **DC plans with guarantees:** a guaranteed minimum return or benefit can turn a nominal DC plan into a DB plan for accounting.
- **Pension risk transfer:** annuity purchases (buy-ins and buy-outs), lump-sum windows, and plan terminations. Settlement accounting can accelerate recognition of deferred losses (US GAAP) or produce settlement gains and losses (IFRS).
- **Freezes and curtailments:** closing a plan to new entrants or future accruals triggers curtailment or amendment accounting and changes the actuarial assumptions.
- **Non-qualified plans:** unfunded or informally funded executive plans (such as rabbi trust arrangements) have their own consolidation and measurement considerations.

---

### Financial Statement Analysis

| Metric | Formula or approach | Interpretation |
| --- | --- | --- |
| Funded ratio | $\dfrac{FV(PA)}{PBO\ \text{or}\ DBO}$ | Below 100% indicates a deficit |
| Deficit relative to equity | Net DB liability divided by total equity | Balance sheet exposure |
| Deficit relative to market capitalization or EBITDA | Net DB liability divided by market cap or EBITDA | Scale of exposure |
| Contribution coverage | Employer contributions divided by service cost | Whether contributions exceed the cost of new accruals |
| Assumption gap | Entity discount rate or expected return versus peers and benchmark yields | Aggressiveness |
| Asset mix | Share of equities, fixed income, and Level 3 assets | Risk and valuation uncertainty |
| Duration | Weighted-average duration of the obligation | Interest-rate sensitivity |

**Analyst adjustments:** analysts commonly treat an after-tax DB deficit as debt-like, and may normalize earnings by replacing the expected return with a market-based return.

---

### Forensic Accounting Perspective

Defined benefit plans are estimate-intensive and highly sensitive to assumptions, so they attract earnings management risk. Research has found that firms' expected-return assumptions and the way DB plans interact with earnings and investment decisions can be informative about manipulation incentives (for example, Bergstresser, Desai, and Rauh, 2006).

Defined contribution plans carry different risks: cash-handling failures, fiduciary breaches, and diversion of participant money.

#### Red Flags and Procedures

| Area | Red flag | Forensic procedure |
| --- | --- | --- |
| Discount rate | Rate above the yield on comparable high-quality bonds, or a rate that moves without a corresponding market change | Rebuild the rate from the yield curve and the plan's cash flow profile. Compare to actuary benchmarks and peers |
| Expected return on assets (US GAAP) | Expected return exceeding what the asset mix could plausibly deliver, or increases timed to lift earnings | Compare to capital market assumptions and the realized long-term return. Test allocation-based reasonableness |
| Mortality assumptions | Outdated tables or reduced improvement scales | Compare to current published tables and plan experience |
| Salary growth and benefit assumptions | Reduced after a freeze or restructuring without support | Compare to HR data and historical increases |
| Plan classification | A plan with guarantees treated as DC, or a multi-employer DB plan treated as DC without disclosure | Read plan documents, insurance contracts, and board communications for guarantees and constructive obligations |
| Level 3 plan assets | Valuations of private equity, real estate, and hedge funds with limited support | Test valuation inputs, audited fund statements, net asset value practical expedient use, and lag adjustments |
| Related-party assets | Plan invests in employer stock or related-party property | Review investment policy and prohibited transaction rules |
| Contribution timing | Large contributions near period-end that lift reported plan assets or tax deductions | Review board approvals, cash flow, and timing relative to measurement date |
| Settlement and curtailment timing | Lump-sum windows or settlements timed to recognize or avoid losses | Compare timing to earnings targets and settlement thresholds |
| Remittance of DC deferrals | Employee deferrals withheld from pay but not deposited promptly | Trace payroll withholdings to plan deposits. Compare to the DOL's timing expectations [Verify: current regulatory timing standards] |
| Plan audit scope | Limited-scope audits that exclude certified investment information | Understand the scope, request supporting investment certifications, and review service organization reports |
| Fees and fiduciary conduct | Excessive recordkeeping or investment fees, or undisclosed revenue sharing | Benchmark fees, review service agreements, and test conflicts of interest |
| Actuarial reports | Valuation reports inconsistent with the financial statements | Reconcile actuarial reports to the general ledger and disclosures |

#### Controls to Examine

- Review and approval of actuarial assumptions by an independent function, with documentation.
- Reconciliation of participant census data, which drives the DBO, to payroll and HR records.
- Independent verification of plan asset valuations.
- Payroll-to-plan remittance controls, with exception reporting.
- Oversight of third-party administrators and actuaries (service organization reports).

---

### Common Pitfalls

- Treating a plan as DC because of its label without testing for guarantees or constructive obligations.
- Using a discount rate that does not match the plan's duration and currency.
- Ignoring the asset ceiling (IFRS) or minimum funding requirements.
- Mixing IFRS and US GAAP conventions, such as using expected return instead of the discount rate for IFRS interest income.
- Failing to update assumptions on a settlement, curtailment, or amendment (IFRS requires remeasurement for the rest of the period).
- Capitalizing non-service cost components under US GAAP.
- Overlooking multi-employer plan withdrawal exposure.
- Failing to disclose sensitivity and risk information that users need.
- Omitting prior-year comparatives or the plan-specific disclosures for multiple plans with different characteristics.

---

**Conclusion**

Defined contribution plans transfer investment and longevity risk to employees, so the employer's accounting is limited to recognizing contributions earned. Defined benefit plans leave the risk with the employer, so accounting requires actuarial measurement, fair value plan assets, and a net funded position that can move materially with discount rates, markets, and longevity. IFRS and US GAAP reach the same balance sheet position in broad terms, but differ on how remeasurements and returns reach earnings. Classification, assumptions, plan asset valuation, and multi-employer exposures are the main areas of judgment, and therefore the main focus for analysts, auditors, and forensic examiners.

**Related Topics**

- Other postretirement benefits (retiree health and life insurance)
- Termination benefits, curtailments, and settlements
- Other long-term employee benefits
- Deferred taxes on pension balances
- Asset ceiling and minimum funding requirements (IFRIC 14)
- Pension risk transfer, buy-ins, and buy-outs
- Fair value measurement of plan assets (Level 3 and net asset value)
- ERISA fiduciary duties and Form 5500 reporting
- Stock-based and executive deferred compensation
- Forensic analytics for pension assumptions and plan asset valuation