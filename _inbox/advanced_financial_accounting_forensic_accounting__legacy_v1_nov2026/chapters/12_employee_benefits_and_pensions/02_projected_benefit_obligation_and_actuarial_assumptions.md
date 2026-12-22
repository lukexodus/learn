## Projected Benefit Obligation and Actuarial Assumptions


### Overview

The **projected benefit obligation (PBO)** is the actuarial present value of pension benefits attributed to employee service rendered to date, measured using assumptions about future compensation levels. It is the central measurement in defined benefit (DB) pension accounting, because it determines the liability recognized, the service cost and interest cost charged to earnings, and the funded status reported on the balance sheet. IFRS uses the equivalent term **defined benefit obligation (DBO)**.

A PBO is only as reliable as the **actuarial assumptions** behind it. Small changes in the discount rate, salary growth, or mortality can move the obligation by double-digit percentages, so assumptions are also the main area of judgment, audit focus, and manipulation risk.

This topic covers the measurement concepts, the projected unit credit method, each category of assumption, the accounting for actuarial gains and losses, worked examples, disclosures, and a forensic accounting lens.

**Key Points**

- The PBO is measured with the **projected unit credit method**, which projects benefits using future salary increases and attributes them to service rendered to date.
- The PBO differs from the **accumulated benefit obligation (ABO)**, which uses current salaries, and from the **vested benefit obligation (VBO)**, which includes only vested benefits.
- Financial assumptions (discount rate, salary growth, inflation) reflect market expectations at the measurement date. Demographic assumptions (mortality, turnover, retirement) reflect plan and population experience.
- Under both IFRS and US GAAP, assumptions must be unbiased or best-estimate and internally consistent.
- The discount rate has the greatest effect on the PBO. Its effect grows with the duration of the obligation.
- Differences between expected and actual outcomes, and changes in assumptions, create actuarial gains and losses that are recognized in other comprehensive income (OCI) and, under US GAAP, later amortized.
- Forensic risk concentrates in assumption selection, participant census data, plan terms that create substantive commitments, and consistency between the actuarial report and the financial statements.

---

### Obligation Measures

| Measure | Definition | Compensation basis | Used for |
| --- | --- | --- | --- |
| PBO (US GAAP) | Actuarial present value of benefits attributed to service to date | Projected future compensation (for pay-related plans) | Balance sheet funded status, service cost, interest cost |
| DBO (IFRS) | Present value of defined benefit obligations attributed to service to date | Projected future salaries | Net defined benefit liability (asset), service cost, net interest |
| ABO | Present value of benefits attributed to service to date | Current compensation, no future salary growth | Disclosure and certain measurement tests (US GAAP) |
| VBO | Present value of benefits to which employees are entitled regardless of future service | Current compensation, vested benefits only | Disclosure and funding analysis |

For a plan whose benefit does not depend on future pay (for example, a flat dollar amount per year of service), the PBO and the ABO are equal, because no salary projection is needed.

**Relationship:** for a pay-related plan, $PBO \geq ABO \geq VBO$ in general, with the gap between PBO and ABO widening as expected salary growth and the time to retirement increase.

---

### The Projected Unit Credit Method

#### Concept

Under the projected unit credit method (called the **benefit/years-of-service method** in US GAAP):

1. Each year of service is treated as giving rise to an additional unit of benefit entitlement.
2. Each unit is measured separately.
3. The benefit is **projected** to the expected retirement date using assumed salary increases.
4. The projected benefit is discounted to the measurement date, adjusted for the probability of survival and of remaining in service.

#### Core Formulas

For a single participant, with a benefit formula of accrual rate $f$ per year of service applied to final salary:

$$S_R = S_x \times (1 + g)^{R - x}$$



$$B_R = f \times n_R \times S_R$$



$$PBO_x = \frac{n_x}{n_R} \times B_R \times \ddot{a}_R \times (1+i)^{-(R-x)} \times {}_{R-x}p_x$$

Where:

- $S_x$ is current salary, $g$ is the assumed salary growth rate, $R$ is the assumed retirement age, and $x$ is current age.
- $n_x$ is service completed to date and $n_R$ is total service at retirement.
- $B_R$ is the projected annual benefit at retirement.
- $\ddot{a}_R$ is the actuarial present value at retirement of a life annuity of 1 per year.
- $i$ is the discount rate.
- ${}_{R-x}p_x$ is the probability of surviving (and remaining in service) from age $x$ to $R$.

In practice the calculation sums over every possible decrement (death, withdrawal, disability, retirement at each eligible age), weighting each by its probability.

**Service cost** is the present value of the benefit attributed to the current year of service:

$$SC = \frac{1}{n_R} \times B_R \times \ddot{a}_R \times (1+i)^{-(R-x)} \times {}_{R-x}p_x$$

**Accumulated benefit obligation** for the same participant uses current salary and service:

$$ABO_x = f \times n_x \times S_x \times \ddot{a}_R \times (1+i)^{-(R-x)} \times {}_{R-x}p_x$$

**Interest cost** is the unwinding of the discount on the opening obligation, adjusted for the timing of service cost and benefit payments:

$$IC \approx i \times PBO_{\text{beg}}$$

#### Attribution of Benefits

- **IFRS (IAS 19):** benefit is attributed to periods of service using the plan's benefit formula, unless service in later years leads to a materially higher level of benefit than in earlier years, in which case a straight-line basis is used. Attribution runs from the date service first leads to benefits to the date further service leads to no material further benefits.
- **IFRIC agenda decision on attribution (IAS 19):** for a plan that requires employment at retirement and caps the benefit at a maximum number of years of service, the benefit is attributed only to the final years of service up to the cap. This is an agenda decision, not part of the standard, but it is widely applied.
- **US GAAP (ASC 715-30):** benefits are attributed to years of service according to the plan's benefit formula, and plans with substantive commitments beyond the written terms are measured on the basis of that commitment.

#### Substantive Plan and Constructive Obligation

Both frameworks look beyond the written plan. If an employer has a pattern of increasing benefits (for example, regular cost-of-living increases to retirees or periodic increases in a flat-dollar benefit), the obligation may need to include the expected increases. In IFRS this is a **constructive obligation**, and in US GAAP it is the **substantive plan**.

---

### Roll-forward of the PBO

$$PBO_{\text{end}} = PBO_{\text{beg}} + SC + IC + PSC - B + \text{Actuarial Loss (Gain)} \pm \text{Settlements and Curtailments}$$

Where $PSC$ is prior service cost from plan amendments and $B$ is benefits paid.

**Sources of actuarial gains and losses**

| Source | Description |
| --- | --- |
| Changes in financial assumptions | Discount rate, salary growth, inflation |
| Changes in demographic assumptions | Mortality tables, turnover, retirement patterns |
| Experience (actual versus assumed) | Actual salary increases, actual terminations, actual retirements, actual benefit payments |
| Data corrections | Census clean-up, participant data changes |

---

### Actuarial Assumptions

#### Categories

| Category | Examples | Basis |
| --- | --- | --- |
| Financial | Discount rate, salary growth, inflation, cost-of-living adjustments, interest crediting rate (cash balance plans), expected return on assets (US GAAP) | Market expectations at the measurement date |
| Demographic | Mortality and longevity improvement, withdrawal (turnover), retirement age, disability, form of payment (lump sum versus annuity), marital status | Plan and population experience, published tables |
| Other | Administrative expenses, PBGC premiums, expected plan changes required by law | Plan terms and expectations |

#### Principles for Assumption Selection

- **IFRS (IAS 19):** actuarial assumptions must be unbiased (neither imprudent nor excessively conservative) and mutually compatible. Financial assumptions are based on market expectations at the end of the reporting period for the period over which the obligations are to be settled.
- **US GAAP (ASC 715-30):** each significant assumption reflects the best estimate solely with respect to that individual assumption, and assumptions are presumed to continue the plan absent evidence otherwise. Assumptions should be consistent with each other, particularly inflation.
- **Actuarial standards of practice (United States):** ASOP No. 4 (measuring pension obligations), ASOP No. 27 (selection of economic assumptions), and ASOP No. 35 (selection of demographic and other noneconomic assumptions) guide the actuary's work.
- **Management responsibility:** although the actuary recommends assumptions, management is responsible for the financial statements and for approving the assumptions used.

#### Discount Rate

The discount rate is the most influential assumption.

**IFRS (IAS 19):**

- Based on market yields at the reporting date on **high-quality corporate bonds**.
- The currency and term must match the currency and estimated term of the obligation.
- Where there is no deep market in high-quality corporate bonds in that currency, the yields on government bonds are used.
- Rates for long maturities beyond the observable market are extrapolated along the yield curve.

**US GAAP (ASC 715-30):**

- The rate at which the pension benefits **could be effectively settled**, determined by reference to current prices of annuity contracts or high-quality fixed-income investments with cash flows matching the benefit payments.
- SEC staff expectations on discount rate selection (originally communicated through EITF Topic D-36) point to rates of high-quality (AA or better) fixed-income debt. [Verify the current codification location of this guidance.]

**Common methods**

| Method | Description |
| --- | --- |
| Single equivalent rate from a yield curve | Discounts the plan's projected benefit cash flows using a published or custom curve and solves for the single rate that gives the same present value |
| Bond matching or portfolio approach | Constructs a hypothetical portfolio of high-quality bonds whose cash flows match the projected benefit payments |
| Spot-rate (full yield curve) approach to service and interest cost | Applies each spot rate on the curve to the corresponding cash flow when measuring service cost and interest cost, rather than a single rate |

**Accounting for a move to the spot-rate approach:** it is commonly treated as a change in accounting estimate (US GAAP), applied prospectively. The obligation at the measurement date does not change, but service cost and interest cost typically do.

**Market context.** For the 100 largest US corporate pension plans in the Milliman index, the monthly discount rate rose 47 basis points in September 2026 to 6.47%, up from 5.36% a year earlier, the highest level since May 2009, while the funded ratio reached 114.5% with a projected benefit obligation of $1.103 trillion against assets of $1.263 trillion. This illustrates how a large movement in the discount rate drives the PBO. [milliman](https://www.milliman.com/id-ID/insight/pension-funding-index-october-2026)

**Duration and sensitivity**

$$\frac{\Delta PBO}{PBO} \approx -D \times \Delta i + \tfrac{1}{2} C \times (\Delta i)^2$$

Where $D$ is modified duration and $C$ is convexity. Plans with younger active populations or deferred vested participants have longer duration and therefore greater sensitivity.

#### Salary Growth

- Applies only to pay-related plans.
- Components: general inflation, productivity, merit increases, and promotion scales, often varying by age or service.
- Must be consistent with the inflation and discount rate assumptions.
- Reductions in the salary growth assumption can reduce the PBO substantially, so changes require support (for example, a freeze on future pay-related accruals or documented compensation policy changes).

#### Mortality and Longevity

| Element | Description |
| --- | --- |
| Base table | Reflects current mortality for the population, for example the SOA Pri-2012 tables for US private-sector plans or Pub-2010 tables for public plans |
| Improvement scale | Projects future reductions in mortality rates, for example the SOA MP-2021 scale |
| Adjustments | Plan-specific factors for occupation, income, or gender mix, based on credible experience |
| Generational versus static | Generational tables build in improvement for each future year, while static tables fix improvement at a point in time |

**Recent developments (United States):**

- The SOA's Retirement Plans Experience Committee (RPEC) 2026 update found that mortality at ages 65 and over has generally returned to the levels expected by projecting 2019 mortality rates using MP-2021, and RPEC will not release a new mortality improvement scale in 2026. [soa](https://www.soa.org/resources/research-reports/2026/rpec-mortality-improvement-update/)
- A secondary summary of the report states that mortality at ages 65 and over for July 2025 through June 2026 was 98.7% of the MP-2021 projection, and that a successor scale built by RPEC's traditional method is unlikely before fall 2030. [Unverified: confirm these figures against the SOA report.]
- **Funding versus accounting:** IRS funding rules adopted Pri-2012 base tables with an adjusted MP-2021 scale that applies the 0.78% cap on mortality improvement imposed by SECURE 2.0. That cap applies to **funding** calculations. Accounting measurement under IAS 19 and ASC 715 uses best-estimate or unbiased assumptions and is not bound by the funding table. [asc-net](https://asc-net.com/?p=17119)

**Sensitivity rule of thumb:** an increase of one year in life expectancy at retirement typically increases the PBO by several percent. [Inference: the size varies with plan design, discount rate, and participant mix.]

#### Other Demographic Assumptions

- **Withdrawal (turnover):** affects vesting and the number of participants who reach retirement.
- **Retirement age:** earlier retirement increases the PBO where early retirement benefits are subsidized.
- **Form of payment and lump sum elections:** the conversion rates in the plan or in tax regulations determine the lump sum value, which can differ from the annuity valuation.
- **Disability and spousal benefits:** relevant where the plan pays survivor benefits.

#### Expected Return on Plan Assets (US GAAP)

The expected long-term rate of return on plan assets does not affect the PBO, but it drives net periodic pension cost through the expected return component. Under IFRS, interest income on plan assets uses the discount rate, so no separate expected return assumption exists.

#### Interest Crediting Rate (Cash Balance Plans)

For cash balance plans, the PBO depends on the assumed interest crediting rate used to project the hypothetical account balances. On 10 June 2026 the FASB issued a proposed update for certain market-based cash balance plans that would set the discount rate used to measure the PBO equal to the assumed interest crediting rate, with comments due by 10 August 2026. [Unverified: whether the proposal has been finalized or changed.] [milliman](https://milliman.com/en/insight/fasb-proposes-accounting-changes-market-based-cash-balance)

---

### Measurement Date and Remeasurement

| Topic | IFRS (IAS 19) | US GAAP (ASC 715) |
| --- | --- | --- |
| Measurement date | The end of the reporting period | The fiscal year-end, with a practical expedient permitting the nearest month-end |
| Interim remeasurement | Required after a plan amendment, curtailment, or settlement. Updated assumptions are used for current service cost and net interest for the remainder of the period | Required on a settlement, curtailment, or significant event as defined by the standard |
| Roll-forward of the valuation | Permitted where results are not materially different from a full valuation | Permitted where results are not materially different from a full valuation |

---

### Visualizing the Measurement Process

```mermaid
flowchart TD
    A["Plan document and benefit formula"] --> B["Participant census data"]
    B --> C["Select financial and demographic assumptions"]
    C --> D["Project salary and service to expected exit ages"]
    D --> E["Apply probabilities of death, withdrawal, disability and retirement"]
    E --> F["Discount projected benefits using high-quality bond yields"]
    F --> G["Attribute benefit to service rendered to date"]
    G --> H["PBO and service cost"]
    H --> I["Roll forward: interest cost, benefits paid, amendments"]
    I --> J["Analyze actuarial gains and losses"]
    J --> K["Recognize in OCI, amortize under US GAAP, disclose assumptions and sensitivity"]
```

---

### Worked Examples

#### Example 1: Single-Participant PBO, ABO, and Service Cost

**Example**

An employee has these characteristics:

- Age 55, with 20 years of service, expected to retire at 65 with 30 years of total service.
- Current salary: $100,000, with assumed salary growth of 3% per year.
- Benefit: 1.5% of final salary per year of service, payable as a life annuity from age 65.
- Assumed discount rate: 5%.
- Annuity factor at age 65 at 5%: 12.0 (assumed).
- Probability of surviving and remaining in service from 55 to 65: 92%.

Salary at retirement:

$$S_R = 100{,}000 \times 1.03^{10} \approx 134{,}392$$

Projected annual benefit:

$$B_R = 0.015 \times 30 \times 134{,}392 \approx 60{,}476$$

Present value at retirement and today:

$$60{,}476 \times 12.0 \approx 725{,}715$$



$$725{,}715 \times 1.05^{-10} \times 0.92 \approx 409{,}884$$

Attribution to service to date (20 of 30 years):

$$PBO = 409{,}884 \times \frac{20}{30} \approx 273{,}256$$



$$SC = \frac{409{,}884}{30} \approx 13{,}663$$

ABO (current salary and service):

$$ABO = 0.015 \times 20 \times 100{,}000 \times 12.0 \times 1.05^{-10} \times 0.92 \approx 203{,}328$$

**Output**

| Measure | Amount |
| --- | --- |
| PBO | $273,256 |
| ABO | $203,328 |
| Service cost for the year | $13,663 |
| Difference between PBO and ABO | $69,928, caused by projected salary growth |

#### Example 2: Sensitivity to Assumptions

**Example**

Using Example 1 as the base, change one assumption at a time:

| Scenario | Change | PBO | Change in PBO |
| --- | --- | --- | --- |
| Base | None | $273,256 |  |
| Lower discount rate | 5% to 4% (annuity factor 12.0 to 13.0) | $325,755 | +19.2% |
| Higher salary growth | 3% to 4% | $300,975 | +10.1% |
| Longer life expectancy | Annuity factor 12.0 to 12.5 | $284,642 | +4.2% |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 250" width="720" height="250" role="img">
<title>PBO Sensitivity to Single Assumption Changes (svg_diagram)</title>
<rect x="0" y="0" width="720" height="250" fill="#ffffff" />
<text x="360" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">PBO Sensitivity to Single Assumption Changes (svg_diagram)</text>
<line x1="270" y1="55" x2="270" y2="210" stroke="#444444" stroke-width="1.5" />
<text x="20" y="95" font-family="Arial, sans-serif" font-size="12" fill="#111111">Discount rate down 1 pp (5% to 4%)</text>
<rect x="270" y="75" width="192" height="30" fill="#c53030" />
<text x="470" y="95" font-family="Arial, sans-serif" font-size="12" fill="#111111">+19.2%</text>
<text x="20" y="145" font-family="Arial, sans-serif" font-size="12" fill="#111111">Salary growth up 1 pp (3% to 4%)</text>
<rect x="270" y="125" width="101" height="30" fill="#c05621" />
<text x="379" y="145" font-family="Arial, sans-serif" font-size="12" fill="#111111">+10.1%</text>
<text x="20" y="195" font-family="Arial, sans-serif" font-size="12" fill="#111111">Annuity factor up 0.5 (12.0 to 12.5)</text>
<rect x="270" y="175" width="42" height="30" fill="#2b6cb0" />
<text x="320" y="195" font-family="Arial, sans-serif" font-size="12" fill="#111111">+4.2%</text>
<text x="360" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Base PBO is 273,256 for one participant. Bar scale: 10 pixels per 1 percent change.</text>
</svg>

**Output**

The discount rate has the largest effect. A one percentage point decline raises the obligation by almost one-fifth for a participant with a 10-year time to retirement and a life annuity at retirement. For a plan with a younger population, the effect would be larger.

#### Example 3: Plan-level PBO Roll-forward and Actuarial Loss Analysis

**Example**

Amounts in $m. The discount rate at the start of the year is 5.0%.

| Item | Amount |
| --- | --- |
| Opening PBO | 800.0 |
| Service cost | 52.0 |
| Interest cost (5.0% × 800.0, timing ignored) | 40.0 |
| Prior service cost from a plan amendment | 10.0 |
| Benefits paid | (45.0) |
| Actuarial loss: discount rate decrease from 5.0% to 4.5% | 46.0 |
| Actuarial gain: salary growth assumption lowered from 3.5% to 3.25% | (9.0) |
| Actuarial loss: updated mortality assumption | 14.0 |
| Actuarial gain: favorable turnover and retirement experience | (6.0) |
| Actuarial gain: pay increases lower than assumed | (4.0) |
| **Net actuarial loss** | **41.0** |
| **Closing PBO** | **898.0** |

Check: $800.0 + 52.0 + 40.0 + 10.0 - 45.0 + 41.0 = 898.0$.

**Output**

- The PBO grew 12.25% in the year, with the net actuarial loss of $41.0m (about 5.1% of the opening PBO) driven mainly by the discount rate decrease.
- Under US GAAP, the $41.0m loss and the $10.0m prior service cost are recognized in OCI and later amortized into net periodic pension cost. Under IFRS, the $41.0m loss is a remeasurement recognized in OCI and not recycled, and the $10.0m past service cost is recognized immediately in profit or loss.

#### Example 4: Single Discount Rate versus Spot-Rate Approach

**Example**

A plan has four simplified projected benefit cash flows (amounts in $m) and a yield curve of high-quality bond spot rates:

| Year | Cash flow | Spot rate | Present value |
| --- | --- | --- | --- |
| 1 | 60 | 4.0% | 57.69 |
| 5 | 100 | 4.5% | 80.25 |
| 10 | 150 | 5.0% | 92.09 |
| 20 | 250 | 5.5% | 85.68 |
| **Total** |  |  | **315.70** |

The single equivalent discount rate that gives the same present value is approximately 5.20%.

Interest cost for the next year under each approach:

- **Single rate:** $5.20\% \times 315.70 \approx 16.42$.
- **Spot-rate approach:** $0.04 \times 57.69 + 0.045 \times 80.25 + 0.05 \times 92.09 + 0.055 \times 85.68 \approx 15.24$.

**Output**

The PBO is the same ($315.70m) under both approaches, but interest cost is about $1.18m (7.2%) lower under the spot-rate approach, because near-term cash flows carry lower rates. This illustrates why the choice of method affects earnings but not the balance sheet obligation at the measurement date.

#### Example 5: Illustrative Assumptions Disclosure

**Example**

| Weighted-average assumptions | Benefit obligation at year-end | Net periodic cost for the year |
| --- | --- | --- |
| Discount rate | 4.50% | 5.00% |
| Rate of compensation increase | 3.25% | 3.50% |
| Expected long-term return on plan assets | n/a | 6.75% |
| Mortality | Pri-2012 base tables with MP-2021 improvement | Pri-2012 base tables with MP-2021 improvement |

A sensitivity disclosure (IFRS style) might state: a 0.5 percentage point decrease in the discount rate would increase the obligation by approximately $55m, and a one-year increase in life expectancy would increase the obligation by approximately $30m.

---

### Computation Aid

```python
def pbo_single(salary, g, accrual, service_now, service_ret,
               years_to_ret, annuity_factor, disc, survival):
    salary_ret = salary * (1 + g) ** years_to_ret
    benefit = accrual * service_ret * salary_ret
    pv_total = benefit * annuity_factor / (1 + disc) ** years_to_ret * survival
    pbo = pv_total * service_now / service_ret
    sc = pv_total / service_ret
    abo = (accrual * service_now * salary * annuity_factor
           / (1 + disc) ** years_to_ret * survival)
    return {"PBO": round(pbo), "SC": round(sc), "ABO": round(abo)}

base = dict(salary=100000, g=0.03, accrual=0.015, service_now=20,
            service_ret=30, years_to_ret=10, annuity_factor=12.0,
            disc=0.05, survival=0.92)
print("Base:", pbo_single(**base))
print("Disc 4%:", pbo_single(**{**base, "disc": 0.04, "annuity_factor": 13.0}))
print("Salary 4%:", pbo_single(**{**base, "g": 0.04}))
print("Annuity 12.5:", pbo_single(**{**base, "annuity_factor": 12.5}))
```

**Output**

```text
Base: {'PBO': 273256, 'SC': 13663, 'ABO': 203328}
Disc 4%: {'PBO': 325755, 'SC': 16288, 'ABO': 244316}
Salary 4%: {'PBO': 300975, 'SC': 15049, 'ABO': 203328}
Annuity 12.5: {'PBO': 284642, 'SC': 14232, 'ABO': 211800}
```

The function covers one participant with a single decrement. A production valuation sums over all participants, uses multiple decrements and full mortality tables, and projects benefit payments for the plan as a whole.

---

### Disclosures

#### IFRS (IAS 19, Paragraphs 135–147)

- Characteristics of the plans and the risks to which the entity is exposed.
- Reconciliations of the opening to closing DBO, plan assets, and the net defined benefit liability (asset), including service cost, interest, remeasurements, contributions, and benefits paid.
- **Significant actuarial assumptions** at the end of the reporting period (discount rates, salary growth, medical cost trend rates, mortality).
- **Sensitivity analysis** for each significant actuarial assumption, showing how the DBO would have been affected by changes that were reasonably possible at the reporting date, with the methods and assumptions used and any limitations.
- Information on the amount, timing, and uncertainty of future cash flows, including expected contributions and the weighted-average duration of the obligation.

#### US GAAP (ASC 715-20-50)

- Reconciliation of the benefit obligation and plan assets, and the funded status.
- The **ABO** for plans where it differs from the PBO.
- **Weighted-average assumptions** used for the benefit obligation (discount rate, rate of compensation increase) and for net periodic benefit cost (discount rate, expected return, rate of compensation increase).
- Under the ASU 2018-14 disclosure framework changes, explanations of the reasons for significant gains and losses affecting the benefit obligation for the period, and interest crediting rates for cash balance plans. [Verify the full list of added and removed disclosures.]
- Expected benefit payments for the next five years and in aggregate for the following five years.

---

### Governance and Use of Specialists

| Responsibility | Management | Actuary | Auditor |
| --- | --- | --- | --- |
| Plan terms and census data | Provides complete and accurate data | Validates reasonableness of data | Tests data completeness and accuracy |
| Assumption selection | Approves and owns assumptions | Recommends and documents support | Evaluates reasonableness, often with its own specialist |
| Valuation | Reviews outputs and reconciles to ledger | Performs the valuation | Re-performs or reviews through a specialist |
| Disclosures | Prepares disclosures | Supplies disclosure inputs | Audits disclosures |

Auditors rely on guidance for the use of specialists (for example, PCAOB AS 1210, AU-C 620, and ISA 620) when evaluating the work of the actuary.

---

### Forensic Accounting Perspective

Because the PBO is an estimate built on subjective assumptions, plan sponsors have an incentive to select assumptions that reduce reported obligations and expense. Academic research has found that pension assumptions can be related to managerial incentives (for example, Bergstresser, Desai, and Rauh, 2006). A forensic examiner should treat assumption selection and data integrity as primary risk areas.

#### Red Flags and Procedures

| Area | Red flag | Forensic procedure |
| --- | --- | --- |
| Discount rate | Rate above benchmark curves without support, or rate selection that changes method or index to raise the rate | Rebuild the rate from a recognized high-quality bond curve using the plan's cash flows. Compare to peers and to published indices |
| Method changes | Change from single rate to spot-rate approach, or change in the bond universe, timed to improve earnings | Quantify the effect of the change on service and interest cost. Review the documented rationale |
| Salary growth | Lower salary growth with no change in compensation practice | Compare to actual historical pay increases and HR budgets |
| Mortality | Older base tables or reduced improvement, or table not updated when new data is available | Compare to current published tables and the plan's own experience |
| Withdrawal and retirement | Higher turnover or later retirement than experience supports | Compare to plan experience studies |
| Plan terms | Informal benefit increases or past practice not included in the PBO | Review board minutes, communications to retirees, and history of benefit increases for substantive plan indicators |
| Census data | Duplicate participants, deceased participants still counted, missing records, inconsistent birth dates or hire dates | Reconcile census to payroll and HR systems. Test for deceased participants. Sample participant records to source documents |
| Benefit calculations | Errors in benefit formulas, final average pay, or service crediting | Re-perform individual benefit calculations for a sample |
| Actuarial report reconciliation | Differences between the actuarial report and the general ledger or footnote | Reconcile each line of the roll-forward to the report |
| Disclosure consistency | Sensitivity disclosures that are not consistent with the valuation | Re-compute sensitivities using the valuation model or an independent model |
| Unusual actuarial gains | Large gains in OCI without a clear driver | Decompose the gain by source and test each assumption change |
| Timing of changes | Assumption changes near debt covenant tests, bonus targets, or settlement events | Compare timing to incentive and covenant calendars |

#### Analytical Tests

- Compare the **ratio of PBO to ABO** over time and against peers. A rising gap may signal growing salary assumptions, while a shrinking gap with no plan change can indicate reduced assumptions.
- Compare **actuarial gains and losses** to the PBO in each year. Persistent gains in years of falling market yields suggest bias.
- Compare the plan's **discount rate** to a benchmark of the same duration at the same date.
- Track **implied duration** by dividing the effect of a 1% discount rate change by the PBO.

#### Controls to Examine

- An assumption-setting process with documented sign-off by an appropriate level of management and, where applicable, an audit committee.
- Controls over the participant census, including reconciliation to payroll and HR records and review of changes.
- Independent review of the actuary's output, with a reconciliation to the financial statements.
- Change management for plan amendments, ensuring that amendments are communicated to the actuary and reflected in the valuation.

---

### Common Pitfalls

- Using ABO-based assumptions (no salary growth) for a pay-related plan's PBO.
- Using a discount rate that does not match the currency, duration, or cash flow profile of the plan.
- Applying a funding mortality table or funding interest rate in the accounting measurement.
- Applying inconsistent inflation assumptions across the discount rate, salary growth, and cost-of-living adjustments.
- Ignoring plan amendments, informal benefit increases, or substantive commitments.
- Failing to remeasure after a settlement, curtailment, or plan amendment.
- Relying on incomplete or uncleansed census data.
- Treating a change to a spot-rate approach as a change in the obligation rather than a change in estimate affecting service and interest cost.
- Failing to provide sensitivity analyses that match the actual valuation model (IFRS).

---

**Conclusion**

The projected benefit obligation translates a promise of future benefits into a present liability using the projected unit credit method. Its measurement depends on a coherent set of financial and demographic assumptions, with the discount rate and mortality assumptions typically the most powerful and most scrutinized. IFRS and US GAAP agree on the core concept, while differing in how actuarial gains and losses and related costs reach profit or loss. Because small changes in assumptions can produce large changes in the obligation, assumption governance, data integrity, and independent challenge are the core of both reliable reporting and effective forensic review.

**Related Topics**

- Plan assets, expected return, and fair value measurement
- Net periodic pension cost and the corridor approach
- Actuarial gains and losses, OCI, and amortization
- Prior service cost and plan amendments
- Settlements, curtailments, and pension risk transfer
- Other postretirement benefits and health care cost trend rates
- Asset ceiling and minimum funding requirements (IFRIC 14)
- Cash balance and hybrid plan accounting
- Deferred taxes on pension balances
- Forensic analytics for pension assumptions and census data