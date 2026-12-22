## Postretirement and Termination Benefits


### Scope and Definitions

Employers promise employees benefits that extend beyond active service. Two families of promise are covered here: postretirement benefits other than pensions, and termination benefits. They differ in their legal basis, their measurement approach and their opportunities for earnings manipulation.

| Term | Definition |
| --- | --- |
| **Postretirement benefits other than pensions (OPEB)** | Benefits provided to retirees and their dependents. They include health care, prescription drugs, dental and vision coverage, life insurance, tuition assistance, legal services and housing subsidies. Retiree health care is the dominant component. |
| **Termination benefits** | Benefits provided in exchange for ending employment, whether voluntarily (early-retirement windows) or involuntarily (severance, plant closures). |
| **Other postemployment benefits** | Benefits paid after employment but before retirement, such as disability benefits, salary continuation, severance and continued health coverage for former employees. |
| **Expected postretirement benefit obligation (EPBO)** | The actuarial present value, at a given date, of benefits expected to be paid to or for the employee, dependents and beneficiaries. |
| **Accumulated postretirement benefit obligation (APBO)** | The portion of the EPBO attributed to service rendered to date. Before the full eligibility date, APBO is a fraction of EPBO. On and after that date, APBO equals EPBO. |
| **Full eligibility date** | The date an employee has rendered all service needed to earn all benefits expected under the plan. Further service does not increase those benefits. |
| **Service cost** | The EPBO attributed to service in the current period. |
| **Substantive plan** | The plan as understood by the employer and its participants, including documented terms plus communicated or past-practice cost-sharing changes. |
| **Net periodic postretirement benefit cost (NPPBC)** | The annual expense recognized under US GAAP for OPEB. |

### Authoritative Guidance Map

| Subject | US GAAP | IFRS |
| --- | --- | --- |
| OPEB (defined benefit) | ASC 715-60, ASC 715-20 (disclosure) | IAS 19 (post-employment benefits) |
| Special and contractual termination benefits tied to pension or OPEB plans | ASC 715-30, ASC 715-60 | IAS 19 (termination benefits) |
| Ongoing severance and other postemployment benefits | ASC 712 | IAS 19 (termination or other long-term benefits) |
| One-time involuntary termination benefits | ASC 420 | IAS 19 with IAS 37 (restructuring) |
| Presentation of cost components | ASC 715 as amended by ASU 2017-07 | IAS 19, IAS 1 |
| Business combinations | ASC 805 | IFRS 3 |
| Governmental entities | GASB 74 and GASB 75 | IPSAS 39 |

[Unverified] Paragraph-level citations vary by Codification version, and standards can be amended after this material was written. Confirm against the current Codification and IFRS Accounting Standards.

### Postretirement Benefits Other Than Pensions

#### How OPEB Differs from Pensions

| Feature | Pension (defined benefit) | OPEB (retiree health) |
| --- | --- | --- |
| Benefit form | Fixed formula, usually in dollars | Variable: depends on future medical costs, utilization and cost-sharing |
| Funding | Often funded in trusts, with ERISA minimum funding | Usually unfunded (pay-as-you-go), or partly funded via a VEBA or similar trust |
| Legal protection | Vested benefits are legally protected | Often not vested, and the employer may reserve the right to amend (subject to contracts and collective bargaining) |
| Key assumptions | Discount rate, salary growth, mortality, return on assets | Discount rate, health care cost trend, per capita claims cost, participation, Medicare coordination, mortality |
| Attribution period | Hire date to expected retirement (benefit formula) | Hire date (or later credit date) to full eligibility date |
| Plan assets | Typically large | Typically small or nil |

#### The Substantive Plan Concept

US GAAP measures OPEB under the substantive plan rather than only the written plan. Evidence includes:

- the history of cost-sharing changes, such as regular increases in retiree premiums
- communications to participants about future changes
- caps on employer contributions that the employer has committed to or is expected to enforce
- the employer's ability to enforce a reservation of rights

An employer that consistently shifts cost to retirees may reflect that pattern in its assumptions. An employer with a history of absorbing cost increases despite a written right to change the plan generally cannot ignore that practice.

[Inference] Courts interpret retiree-benefit promises under ordinary contract principles. *M&G Polymers USA, LLC v. Tackett* (U.S. 2015) rejected a presumption that retiree health benefits vest for life when a collective bargaining agreement is silent. Legal exposure and accounting assumptions should be evaluated together, and actual outcomes depend on contract language and jurisdiction.

#### Measurement Framework

Attribution assigns the expected benefit to service periods. The usual approach is:

1. Estimate the benefits expected to be paid from the full eligibility date onward (EPBO).
2. Attribute that EPBO in equal annual amounts, subject to the plan's benefit formula, from the date of hire (or the later date service begins to count) to the full eligibility date.
3. At each valuation date, APBO equals the fraction of EPBO attributed to service rendered so far.

$$APBO_k = \frac{k}{N} \times EPBO_k$$

where $k$ is the years of service rendered and $N$ is the length of the attribution period.

Service cost for year $k$ is $EPBO_k / N$. Interest cost is $r \times APBO_{k-1}$.

```mermaid
flowchart LR
    A["Plan terms and substantive plan"] --> B["Census data: hire dates, ages, dependents, status"]
    B --> C["Assumptions: discount rate, trend, claims cost, mortality, participation"]
    C --> D["Project benefit payments by participant"]
    D --> E["EPBO: present value of expected benefits"]
    E --> F["Attribute to service: hire date to full eligibility date"]
    F --> G["APBO and service cost"]
    G --> H["Funded status: plan assets minus APBO"]
    H --> I["NPPBC in income and gains/losses in OCI"]
```

#### Illustration of Attribution

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 380" width="660" height="380" role="img" aria-label="EPBO versus APBO over the attribution period">
<title>EPBO vs APBO Over the Attribution Period (svg_diagram)</title>
<text x="330" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">EPBO vs APBO Over the Attribution Period (svg_diagram)</text>
<line x1="70" y1="300" x2="590" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="40" x2="70" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="170" x2="590" y2="170" stroke="currentColor" stroke-width="0.5" stroke-dasharray="4 4" opacity="0.4" />
<line x1="70" y1="40" x2="590" y2="40" stroke="currentColor" stroke-width="0.5" stroke-dasharray="4 4" opacity="0.4" />
<polyline points="70,239.8 156.7,223.2 243.3,202 330,174.9 416.7,140.4 503.3,96.3 590,40" fill="none" stroke="#d97706" stroke-width="3" />
<polyline points="70,300 156.7,287.2 243.3,267.3 330,237.5 416.7,193.6 503.3,130.2 590,40" fill="none" stroke="#2563eb" stroke-width="3" />
<text x="70" y="320" text-anchor="middle" font-size="12" fill="currentColor">0</text>
<text x="156.7" y="320" text-anchor="middle" font-size="12" fill="currentColor">5</text>
<text x="243.3" y="320" text-anchor="middle" font-size="12" fill="currentColor">10</text>
<text x="330" y="320" text-anchor="middle" font-size="12" fill="currentColor">15</text>
<text x="416.7" y="320" text-anchor="middle" font-size="12" fill="currentColor">20</text>
<text x="503.3" y="320" text-anchor="middle" font-size="12" fill="currentColor">25</text>
<text x="590" y="320" text-anchor="middle" font-size="12" fill="currentColor">30</text>
<text x="330" y="345" text-anchor="middle" font-size="13" fill="currentColor">Years of service from hire to full eligibility date</text>
<text x="62" y="304" text-anchor="end" font-size="12" fill="currentColor">0</text>
<text x="62" y="174" text-anchor="end" font-size="12" fill="currentColor">0.5</text>
<text x="62" y="44" text-anchor="end" font-size="12" fill="currentColor">1.0</text>
<text x="18" y="170" text-anchor="middle" font-size="12" fill="currentColor" transform="rotate(-90 18 170)">Fraction of final EPBO (5% discount rate)</text>
<line x1="100" y1="62" x2="130" y2="62" stroke="#d97706" stroke-width="3" />
<text x="136" y="66" font-size="12" fill="currentColor">EPBO (rises only through discount unwinding)</text>
<line x1="100" y1="82" x2="130" y2="82" stroke="#2563eb" stroke-width="3" />
<text x="136" y="86" font-size="12" fill="currentColor">APBO = (k/30) x EPBO</text>
<text x="585" y="58" text-anchor="end" font-size="12" fill="currentColor">APBO = EPBO at full eligibility</text>
</svg>

#### Worked Example: EPBO, APBO and Service Cost

**Example**

An employee is hired on January 1, Year 1, and reaches full eligibility after 30 years. At that date, retiree health coverage is expected to cost $8,000 per year for 20 years. The discount rate is 5%, and costs are assumed level for simplicity.

Present value at full eligibility:

$$8{,}000 \times \frac{1 - 1.05^{-20}}{0.05} = 8{,}000 \times 12.4622 \approx 99{,}698$$

| Year-end | EPBO | Service cost ($EPBO/30$) | Interest cost (5% x prior APBO) | APBO |
| --- | --- | --- | --- | --- |
| 1 | $24,221 | $807 | $0 | $807 |
| 2 | $25,432 | $848 | $40 | $1,695 |
| 30 | $99,698 | n/a | n/a | $99,698 |

**Check:** APBO for Year 2 is $\tfrac{2}{30} \times 25{,}432 \approx 1{,}695$, which agrees with $807 + 40 + 848$.

**Key Points**

- A rate decrease affects young employees far more than near-eligible ones because their EPBO is discounted over more years. A 50 basis point drop from 5% to 4.5% raises the EPBO at date of hire from about $23,068 to about $27,787 (+20%). It raises the EPBO at full eligibility only from about $99,698 to about $104,064 (+4%).
- Service cost is highest, in present-value terms, for employees with the longest remaining attribution period.

#### Actuarial Assumptions

| Assumption | Basis | Direction of risk |
| --- | --- | --- |
| **Discount rate** | Rates on high-quality fixed-income investments whose cash flows match the timing and amount of expected benefit payments. Entities often use a spot-rate yield curve or a bond-matching approach. | A higher rate lowers APBO and cost. |
| **Health care cost trend** | An initial rate that grades down to an ultimate rate by a specified year. External references include national health expenditure projections and the SOA Long-Term Healthcare Cost Trends Model (Getzen model). | Lower trend lowers APBO. |
| **Per capita claims cost** | Age-graded claims experience, adjusted for plan design, cost-sharing and Medicare coordination. | Understated claims lower APBO. |
| **Participation and coverage rates** | Share of eligible retirees and spouses who elect coverage. | Lower rates lower APBO. |
| **Medicare coordination** | Whether the plan pays secondary to Medicare, how Part D drug coverage is provided, and subsidies. | Greater Medicare offset lowers APBO. |
| **Mortality and improvement** | Current mortality tables and an improvement scale. | Longer life expectancy raises APBO. |
| **Retirement and turnover** | Age at eligibility and election of retirement. | Later retirement can lower APBO for some designs. |
| **Employer cost caps** | Contractual or substantive limits on employer contributions. | A cap reached early lowers APBO. |
| **Expected return on assets** | Expected long-term return on plan assets, if funded. | Higher return lowers cost. |

[Unverified] Federal changes to Medicare Part D (including provisions of the Inflation Reduction Act of 2022) may affect employer-sponsored retiree drug plans and their subsidies. Evaluate the effect with the plan actuary.

#### Components of Net Periodic Postretirement Benefit Cost

| Component | Description | Direction |
| --- | --- | --- |
| Service cost | EPBO attributed to the current year | Increases cost |
| Interest cost | Discount rate multiplied by beginning-of-year APBO, adjusted for payments | Increases cost |
| Expected return on plan assets | Expected long-term rate multiplied by market-related value of assets | Reduces cost |
| Amortization of prior service cost or credit | From plan amendments, over remaining years to full eligibility of active participants | Increases or reduces cost |
| Amortization of net gain or loss | Amount outside the corridor, over average remaining service of active participants | Increases or reduces cost |
| Settlement or curtailment gain or loss | Recognized when the event qualifies | Increases or reduces cost |
| Special termination benefits | Enhancements offered for a limited period | Increases cost |

$$NPPBC = SC + IC - ERA \pm AM_{PSC} \pm AM_{G/L} \pm \text{Settlement/Curtailment} + STB$$

Under ASU 2017-07, only the service cost component is presented within operating income, alongside compensation cost for the same employees, and only that component is eligible for capitalization. The other components are presented outside operating income.

#### Funded Status and Accumulated Other Comprehensive Income

US GAAP requires the funded status of each plan to be recognized on the balance sheet:

$$\text{Funded Status} = FVPA - APBO$$

- An underfunded plan is recognized as a liability, and an overfunded plan as an asset.
- A portion of an underfunded liability may be classified as current. It is the amount by which the next year's expected benefit payments exceed the fair value of plan assets.
- Gains and losses not yet in cost, and prior service cost or credit, are recorded in accumulated other comprehensive income (AOCI), net of tax, and amortized into NPPBC.

**Corridor test for net gain or loss:**

$$C = 0.10 \times \max(APBO_{begin},\ MRVA_{begin})$$

Amortization of net gain or loss equals $(|\text{Net G/L}| - C) / ARSP$, where $ARSP$ is the average remaining service period of active participants expected to receive benefits. If almost all participants are inactive, average remaining life expectancy is used instead. Entities may elect systematic methods that recognize gains and losses faster, if applied consistently.

#### Worked Example: Annual Accounting for a Funded OPEB Plan

**Example**

Facts (all pre-tax, with benefits and contributions assumed to occur at year-end):

| Item | Amount |
| --- | --- |
| Beginning APBO | $10,000,000 |
| Beginning fair value of plan assets (FVPA) | $3,000,000 |
| Discount rate | 5% |
| Expected return on assets | 7% (market-related value equals fair value) |
| Service cost | $400,000 |
| Benefits paid from plan assets | $600,000 |
| Employer contribution to plan | $500,000 |
| Actual return on plan assets | $300,000 |
| Actuarial loss from lower year-end discount rate | $350,000 |
| Beginning AOCI: prior service cost | $200,000 (amortization: $50,000) |
| Beginning AOCI: net loss | $1,500,000 |
| Average remaining service period | 10 years |

**Computation:**

- Interest cost: $5\% \times 10{,}000{,}000 = \$500{,}000$
- Expected return: $7\% \times 3{,}000{,}000 = \$210{,}000$
- Corridor: $10\% \times \max(10{,}000{,}000,\ 3{,}000{,}000) = \$1{,}000{,}000$
- Net loss amortization: $(1{,}500{,}000 - 1{,}000{,}000) / 10 = \$50{,}000$

$$NPPBC = 400{,}000 + 500{,}000 - 210{,}000 + 50{,}000 + 50{,}000 = \$790{,}000$$

**Roll-forwards:**

- Ending APBO: $10{,}000{,}000 + 400{,}000 + 500{,}000 - 600{,}000 + 350{,}000 = \$10{,}650{,}000$
- Ending FVPA: $3{,}000{,}000 + 300{,}000 + 500{,}000 - 600{,}000 = \$3{,}200{,}000$
- Ending funded status: $3{,}200{,}000 - 10{,}650{,}000 = -\$7{,}450{,}000$ (liability), compared with a beginning liability of $7,000,000
- Asset gain versus expected: $300{,}000 - 210{,}000 = \$90{,}000$
- Net loss arising in OCI: $350{,}000 - 90{,}000 = \$260{,}000$

**Journal entry (pre-tax):**

| Account | Debit | Credit |
| --- | --- | --- |
| Net periodic postretirement benefit cost | 790,000 |  |
| OCI: net loss arising in period | 260,000 |  |
| Cash (contribution) |  | 500,000 |
| OCI: amortization of prior service cost (reclassification) |  | 50,000 |
| OCI: amortization of net loss (reclassification) |  | 50,000 |
| Accrued postretirement benefit liability |  | 450,000 |

**Output**

- The change in the liability of $450,000 equals the change in funded status ($-7{,}000{,}000 \to -7{,}450{,}000$).
- Ending AOCI balances: prior service cost $150,000 and net loss $1,710,000.
- The accrued cost not yet in AOCI rises by $290,000, which equals $790,000 of expense less $500,000 of cash.

#### Plan Amendments and Prior Service Cost

A plan amendment that increases benefits for service already rendered creates prior service cost. Its effect on APBO is recorded in OCI and amortized into cost over the remaining years to full eligibility of the active participants affected, or over remaining life expectancy if most participants are inactive. An amendment that reduces benefits creates a prior service credit, which first offsets any existing prior service cost in AOCI.

#### Settlements and Curtailments

| Event | Definition | Typical accounting |
| --- | --- | --- |
| **Settlement** | An irrevocable action that relieves the employer of primary responsibility for an obligation and eliminates significant risk, such as a lump-sum cash payment or the purchase of a nonparticipating annuity | Recognize a gain or loss in earnings from the pro rata share of net gain or loss in AOCI. [Inference] A practical expedient in pension guidance (settlement accounting not required when total settlements in a year do not exceed the sum of service and interest cost) is generally applied by analogy; confirm applicability to OPEB. |
| **Curtailment** | An event that significantly reduces expected years of future service of present employees, or eliminates the accrual of benefits for a significant number of employees | Losses are recognized when probable and estimable. Gains are recognized when realized. Prior service cost related to services no longer expected is recognized, and the APBO change is reflected. |
| **Special termination benefits** | Enhanced benefits offered for a short period in exchange for employees accepting termination | Recognized when employees accept and the amount is reasonably estimable. Measured as the incremental APBO plus any lump sums. |

#### Taxes

Under US tax law, OPEB costs are generally deductible when paid, or when contributed to a qualifying trust within statutory limits, rather than when accrued. The book liability therefore creates a deferred tax asset. Its realizability, and the need for a valuation allowance, depend on future taxable income. In practice, plan-related balances in AOCI are recorded net of tax.

#### Disclosure Highlights

Under ASC 715-20-50, the principal disclosures are:

- reconciliations of beginning to ending APBO and of beginning to ending fair value of plan assets
- funded status and the amounts recognized in the balance sheet
- components of net periodic benefit cost and amounts recognized in OCI
- weighted-average assumptions (discount rate, expected return, initial and ultimate health care cost trend rates, and the year the ultimate rate is reached)
- the fair value hierarchy of plan assets
- expected benefit payments for the next five years and the aggregate for the following five years
- expected contributions for the next year

ASU 2018-14 modified the disclosure framework for defined benefit plans, including removing certain disclosures such as the effect of a one-percentage-point change in assumed health care cost trend rates. SEC registrants also address pension and OPEB estimates as critical accounting estimates in MD&A, including sensitivity to assumption changes.

### Termination Benefits

#### Types and Applicable Guidance

| Type | Description | Guidance | Recognition trigger |
| --- | --- | --- | --- |
| **Special termination benefits** | Offered for a limited period in exchange for voluntary termination (for example, an early-retirement window) | ASC 712-10, ASC 715-30, ASC 715-60 | When employees accept and the amount is reasonably estimable |
| **Contractual termination benefits** | Required by plan terms if a specified event occurs (for example, a plant closing) | ASC 712-10, ASC 715 | When it is probable that employees will be entitled to benefits and the amount is reasonably estimable |
| **Ongoing arrangement severance** | Paid under an existing written policy, a formula or a substantive practice | ASC 712-10 (ASC 450-20 principles) | When probable and reasonably estimable |
| **One-time termination benefits** | Provided under a plan communicated to employees that is not an ongoing arrangement | ASC 420-10 | At the communication date, or ratably over the future service period (see below) |

```mermaid
flowchart TD
    A["Benefit linked to employee separation"] --> B{"Provided under an existing plan, policy or substantive practice?"}
    B -- "Yes" --> C{"Triggered by a specified event in the plan terms?"}
    C -- "Yes" --> D["Contractual termination benefit: recognize when probable and estimable"]
    C -- "No" --> E["Ongoing arrangement under ASC 712: recognize when probable and estimable"]
    B -- "No" --> F{"Voluntary offer open for a short period?"}
    F -- "Yes" --> G["Special termination benefit: recognize when employees accept and amount is estimable"]
    F -- "No" --> H{"Involuntary plan meets ASC 420 criteria and is communicated?"}
    H -- "Yes" --> I{"Service required beyond minimum retention period?"}
    I -- "No" --> J["Recognize full liability at communication date"]
    I -- "Yes" --> K["Recognize ratably over future service period"]
    H -- "No" --> L["No liability yet: monitor as criteria are met"]
```

#### One-Time Termination Benefits (ASC 420)

A plan of termination meets the criteria when all of the following hold:

1. Management with the authority to do so commits to the plan.
2. The plan identifies the number of employees to be terminated, their job classifications or functions, their locations and the expected completion date.
3. The plan establishes the terms of the benefits in enough detail that employees can determine the type and amount they will receive.
4. It is unlikely that significant changes to the plan will be made or that the plan will be withdrawn.
5. The plan has been communicated to employees.

Timing depends on whether employees must render service beyond the **minimum retention period**, which is the legal notification period or 60 days if there is no legal requirement:

- If no service is required beyond the minimum retention period, the liability is recognized at fair value at the communication date.
- If service is required beyond that period, the liability is recognized ratably over the future service period.

**Example**

A manufacturer approves a plan on March 1 to eliminate 200 positions at an average severance of $18,000, for a total of $3,600,000. Employees are notified on March 1.

- **Scenario A:** Employees are released on April 15 (45 days, within the 60-day minimum retention period). The company recognizes $3,600,000 on March 1.
  - Dr Severance expense (restructuring) 3,600,000
  - Cr Accrued severance liability 3,600,000
- **Scenario B:** Employees must work until December 31 (10 months) to receive severance. The company recognizes about $360,000 per month over March through December.

#### Special Termination Benefit Example

**Example**

A company with a retiree health plan offers a three-month window during which employees aged 55 or older may retire early and receive subsidized coverage before Medicare eligibility. Fifty employees accept. The actuary determines that the enhancement increases APBO by $1,200,000 (APBO immediately after the offer less APBO immediately before).

- Dr Special termination benefit expense 1,200,000
- Cr Accrued postretirement benefit liability 1,200,000

The loss is recognized when employees accept, not when the offer is announced. The effect on APBO also flows into the plan's reconciliation of benefit obligation.

#### Other Postemployment Benefits (ASC 712)

Examples include severance under an established policy, salary continuation, supplemental unemployment benefits, disability-related benefits, job training and continued health or life coverage for former employees.

- If the obligation relates to services already rendered, the rights vest or accumulate, payment is probable and the amount can be reasonably estimated, the entity accrues the liability.
- Otherwise, accrual follows loss contingency principles when payment is probable and the amount is reasonably estimable. Event-driven benefits (such as disability) are generally recognized when the triggering event occurs.

#### Executive Severance and Related Arrangements

- Executive agreements with change-in-control or severance provisions may fall under contractual termination benefits or deferred compensation, depending on terms.
- In the United States, Internal Revenue Code Section 280G limits deductibility of certain "excess parachute payments," and Section 4999 imposes an excise tax on recipients.
- Supplemental executive retirement plans and "rabbi trusts" (grantor trusts that remain subject to the employer's creditors) raise measurement, presentation and funding-protection issues. Review plan documents and trust terms.

### IFRS Treatment Under IAS 19

#### Classification

IAS 19 divides employee benefits into four categories: short-term, post-employment, other long-term and termination benefits.

- Retiree medical and life benefits are post-employment benefits. If the employer retains the actuarial and investment risk, as with a typical retiree health plan, they are accounted for as defined benefit plans.
- Defined benefit obligations are measured by the projected unit credit method. Attribution follows the plan's benefit formula. If later service leads to a materially higher level of benefit, attribution is on a straight-line basis.
- The discount rate is based on market yields on high-quality corporate bonds at the end of the reporting period (government bonds if there is no deep market in such bonds).

#### Cost Components

| Component | Where recognized |
| --- | --- |
| Current service cost | Profit or loss |
| Past service cost and gains or losses on settlement | Profit or loss, immediately |
| Net interest (discount rate multiplied by beginning net defined benefit liability or asset) | Profit or loss |
| Remeasurements: actuarial gains and losses, return on plan assets above or below interest income, changes in the asset ceiling | Other comprehensive income, never reclassified to profit or loss (transfers within equity are permitted) |

Past service cost is recognized at the earlier of (a) when the plan amendment or curtailment occurs and (b) when the entity recognizes related restructuring costs or termination benefits. Amendments to IAS 19 (2018) require the entity to use updated assumptions to determine current service cost and net interest for the rest of the period after a plan amendment, curtailment or settlement.

An asset ceiling limits the recognition of an overfunded plan to the present value of available economic benefits, interpreted by IFRIC 14.

#### IFRS Termination Benefits

An entity recognizes a termination benefit liability at the earlier of:

1. when it can no longer withdraw the offer of those benefits; and
2. when it recognizes costs for a restructuring within the scope of IAS 37 that involves the payment of termination benefits.

For an offer to encourage voluntary redundancy, the entity can no longer withdraw the offer at the earlier of employee acceptance and the date a legal, regulatory or contractual restriction takes effect. For involuntary terminations, the date is when the plan has been communicated to affected employees and meets criteria similar to those for restructuring plans. Benefits expected to be settled more than 12 months after the reporting period are discounted.

#### Other Long-Term Benefits

Benefits such as long-service awards or long-term disability benefits are measured similarly, but remeasurements are recognized in profit or loss rather than OCI.

#### Illustration: Same Facts, Different Presentation

**Example**

Apply the funded OPEB example (beginning APBO $10,000,000, FVPA $3,000,000, 5% rate, $400,000 service cost, $300,000 actual return, $350,000 actuarial loss, $500,000 contribution) to IAS 19. Assume no unamortized prior service cost or net loss carried in OCI.

| Item | US GAAP | IFRS |
| --- | --- | --- |
| Service cost | $400,000 | $400,000 |
| Interest or net interest | $500,000 interest cost less $210,000 expected return | $350,000 (5\% x $7,000,000 net liability) |
| Amortization from AOCI | $100,000 | none |
| **Expense in profit or loss** | **$790,000** | **$750,000** |
| OCI for the year | $260,000 loss arising, less $100,000 reclassified | $200,000 remeasurement loss ($350,000 actuarial loss less $150,000 return above interest income) |

In both frameworks the net liability increases from $7,000,000 to $7,450,000. Only the split between profit or loss and OCI differs. The comparison is illustrative, and real differences also arise from different assumptions and attribution methods.

### US GAAP and IFRS Comparison

| Topic | US GAAP | IFRS (IAS 19) |
| --- | --- | --- |
| Attribution | To the full eligibility date | Per plan formula, or straight-line when later service yields materially higher benefits |
| Actuarial gains and losses | OCI, then amortized beyond a corridor | OCI immediately, no recycling |
| Return on plan assets in expense | Expected return on market-related value | Interest income at the discount rate |
| Prior service cost | OCI, then amortized | Profit or loss immediately |
| Overfunded plans | Asset recognized without a ceiling | Subject to asset ceiling and IFRIC 14 |
| Termination benefits | By type (ASC 420, ASC 712, ASC 715) | Earlier of no longer able to withdraw and restructuring cost recognition |
| Operating vs. non-operating split | Service cost in operating, other components outside | No required split; accounting policy and presentation choices apply |

### Related Accounting Contexts

- **Business combinations:** Under ASC 805 and IFRS 3, an acquirer recognizes the assumed OPEB obligation at funded status (plan assets less APBO, or the defined benefit obligation under IFRS) at the acquisition date. Prior unrecognized items are eliminated.
- **Bankruptcy:** Section 1114 of the U.S. Bankruptcy Code requires the debtor to continue paying retiree benefits during a Chapter 11 case unless modified through court procedures. OPEB claims and the effect of modification on balance sheet obligations require legal and actuarial analysis.
- **Divestitures and restructurings:** Transfers of employees can create settlement, curtailment and special termination effects. Plans sold with a business require evaluation of which party retains the obligation.
- **Governmental entities:** GASB Statements 74 and 75 require governments to recognize the net OPEB liability on the face of the statement of net position, which differs from the corporate approach.

### Forensic Accounting Perspective

OPEB and termination benefits are estimate-intensive and drive large, long-dated liabilities. These features make them a recurring area for earnings management, covenant management and misstatement.

#### Risk Matrix

| Area | Manipulation technique | Effect | Forensic indicator |
| --- | --- | --- | --- |
| **Discount rate** | Selecting a rate above peer or benchmark rates, or switching methodology without justification | Lower APBO and cost | Rate exceeds high-quality bond yield curve for matching cash flows; rate moves differently from market yields |
| **Health care cost trend** | Low initial trend or fast grading to a low ultimate rate | Understates APBO | Trend below company's actual cost experience or below external projections |
| **Per capita claims cost** | Outdated or unrepresentative claims data | Understates obligation | Claims experience deviates from actuary's assumption; adverse actual-versus-expected variances year after year |
| **Mortality** | Outdated tables or lack of improvement scale | Understates APBO | Table or scale is older than industry practice |
| **Expected return on assets** | Optimistic return assumption on VEBA assets | Lowers cost | Return exceeds what target allocation and capital market assumptions support |
| **Substantive plan assertions** | Assuming cost-sharing increases or caps that management has not enforced | Understates APBO | Contradiction between assumption and past practice, communications or collective bargaining terms |
| **Plan amendments** | Timing of benefit reductions to create prior service credits | Boosts earnings in amortization periods | Amendments near period-end or quarter-end, and amendments inconsistent with participant communications |
| **Restructuring reserves** | Over-accruing severance in a "big bath" period and reversing later | Smooths or inflates future income | Reserve reversals that exceed cash paid, repeated "adjustments" to liability roll-forward |
| **Termination benefits recognition** | Recognizing a liability before ASC 420 criteria are met, or in the wrong period | Shifts expense across periods | No board approval or communication evidence on the claimed date |
| **Census and eligibility data** | Errors that understate participants, dependents or eligibility | Understates obligation | Deceased retirees on the payment roll, duplicate records, dependents who are not eligible |
| **Classification** | Presenting recurring costs as non-recurring or restructuring charges | Inflates adjusted earnings | Termination or "restructuring" charges every year |

#### Red Flags

- Assumption changes that coincide with covenant tests, earnings targets or compensation thresholds.
- OPEB expense decreasing while payroll, headcount or claims costs increase.
- A discount rate that differs materially from the yield on a matching high-quality bond portfolio or from peers with similar plan duration.
- Large, repeated actuarial gains that reduce the APBO without corresponding changes in plan terms or experience.
- Restructuring reserves that are never fully utilized, or that are reversed through operating expenses.
- Roll-forwards of the termination liability whose "adjustment" line is large and poorly explained.
- Disclosures of assumptions that differ between the notes, the actuarial report and MD&A.
- Delays or turnover in the plan actuary or in the plan's third-party administrator.

#### Forensic Procedures

1. **Obtain the source documents:** actuarial valuation reports, plan documents, summary plan descriptions, collective bargaining agreements, board minutes, employee communications and TPA claims reports.
2. **Recompute the roll-forwards:** APBO, plan assets, funded status, AOCI, corridor amortization and NPPBC. Confirm that the numbers reconcile to the general ledger and the notes.
3. **Benchmark assumptions:** compare the discount rate to a published high-quality corporate bond yield curve applied to the plan's expected cash flows. Compare the trend rate to external projections and the plan's claims experience.
4. **Test census data:** compare participant counts to HR and payroll systems. Test deceased-participant status, dependent eligibility, hire dates and service credit.
5. **Evaluate substantive plan evidence:** compare accounting assumptions with legal documents, communications to retirees and history of cost-sharing changes.
6. **Test termination benefits:** agree the headcount and per-employee amounts to approved plans, communication dates, payroll registers and actual payments. Verify the timing of recognition against the ASC 420 criteria.
7. **Analyze reserve movements:** for each reserve roll-forward, examine charges, cash payments, reversals and reclassifications. Ask whether a reversal is a change in estimate or the correction of an intentionally overstated reserve, which would be an error.
8. **Assess actuarial reliance:** under auditing standards for using the work of a specialist (for example PCAOB AS 1210 and AS 2501, or AU-C 620 and 540 for non-issuers), evaluate the specialist's competence, data and methods.
9. **Examine related parties and executives:** review severance, change-in-control payments and supplemental plans for approval and proper accounting.
10. **Quantify the effect:** rerun results using independently supported assumptions and measure the impact on earnings, equity, covenants and compensation metrics.

#### Sensitivity Estimation

For a rough estimate, the change in APBO from a change in discount rate is:

$$\Delta APBO \approx -D \times \Delta r \times APBO$$

where $D$ is the modified duration of the obligation (convexity ignored).

**Example**

With an APBO of $500 million, an illustrative duration of 11 and a 50 basis point difference between the company's rate and an independently supported rate:

$$\Delta APBO \approx -11 \times 0.005 \times 500{,}000{,}000 = -\$27{,}500{,}000$$

If management's rate is 50 basis points too high, the obligation could be understated by roughly $27.5 million before taxes, plus effects on interest and service cost. [Inference] Actual duration depends on plan demographics and the benefit design.

#### Case-Style Example: Restructuring Reserve Reversal

**Example**

A company records a $10,000,000 severance charge in Year 1 for 400 employees ($25,000 each).

| Roll-forward | Year 1 |
| --- | --- |
| Charge | $10,000,000 |
| Cash paid (330 employees at an average of $24,000) | ($7,920,000) |
| **Reserve at year-end** | **$2,080,000** |

In Year 2, the company reverses the $2,080,000 through operating expenses, lifting earnings that period.

**Analysis questions:**

- Were 400 employees actually identified in the plan, with documentation of job classifications, locations and completion dates at the communication date?
- Did 70 employees leave voluntarily or transfer, which would indicate that the original estimate included people not covered by the plan?
- Does the $25,000 estimate agree with the actual benefit formula? Was the average payout ($24,000) known during Year 1?
- Is the reversal a change in estimate under ASC 250, or does evidence of intentional over-accrual make it an error that requires restatement?
- Does the required reconciliation of the restructuring liability (beginning balance, costs incurred, costs paid or settled, adjustments with explanation) appear in the disclosures, and does it match the ledger?

#### Python Sketch for Recomputing and Stress-Testing an APBO Schedule

```python
def annuity_pv(payment, rate, years):
    return payment * (1 - (1 + rate) ** -years) / rate

def apbo_schedule(annual_cost, post_ret_years, attribution_years, rate):
    value_at_full_elig = annuity_pv(annual_cost, rate, post_ret_years)
    rows = []
    prior_apbo = 0.0
    for k in range(1, attribution_years + 1):
        epbo = value_at_full_elig / (1 + rate) ** (attribution_years - k)
        service_cost = epbo / attribution_years
        interest_cost = rate * prior_apbo
        apbo = prior_apbo + service_cost + interest_cost
        rows.append((k, epbo, service_cost, interest_cost, apbo))
        prior_apbo = apbo
    return rows

for rate in (0.05, 0.045):
    rows = apbo_schedule(8000, 20, 30, rate)
    print(f"rate={rate:.3f} year1_service_cost={rows[0][2]:.2f} final_apbo={rows[-1][4]:.2f}")
```

**Output** (approximate)

- At 5.0%, year-1 service cost is about 807.37 and final APBO is about 99,697.7.
- At 4.5%, year-1 service cost rises to about 968 and final APBO to about 104,063.

Behavior of this sketch depends on its simplifying assumptions (level cost, a single participant, no mortality or turnover decrements). Production actuarial models differ.

### Common Pitfalls

- Attributing OPEB cost to the retirement date rather than the full eligibility date.
- Treating retiree health benefits as a pay-as-you-go expense with no balance sheet obligation.
- Ignoring substantive plan evidence, including a history of cost-sharing changes or enforceable caps.
- Using a single discount rate without verifying that it reflects the timing of the plan's cash flows.
- Recognizing termination benefits at the wrong date, such as when management decides rather than when ASC 420 criteria are met and the plan is communicated.
- Treating ongoing severance policies as one-time ASC 420 arrangements, or the reverse.
- Mixing the US GAAP concept of amortization through AOCI with the IFRS concept of immediate OCI remeasurement without recycling.
- Failing to reflect the deferred tax asset on the OPEB liability, or failing to assess its realizability.
- Failing to evaluate settlements, curtailments and special termination benefits that arise from restructurings.

### Key Points

- OPEB, chiefly retiree health care, is a defined benefit obligation measured by attributing the expected benefit to service from hire to the full eligibility date.
- US GAAP requires the funded status to be recognized on the balance sheet, with gains, losses and prior service cost in AOCI and amortized into NPPBC. IAS 19 recognizes remeasurements in OCI immediately and past service cost in profit or loss immediately.
- Discount rate, health care cost trend, claims cost, mortality and substantive plan terms drive the obligation, and small changes can move liabilities by tens of millions of dollars.
- Termination benefits are classified into special, contractual, ongoing-arrangement and one-time types. The classification determines the recognition date.
- ASC 420 requires a committed and communicated plan with specific criteria. Recognition at the communication date or ratably over future service depends on whether service beyond the minimum retention period is required.
- Forensic risk concentrates in assumption selection, substantive plan assertions, restructuring reserves, census data quality and the timing of plan amendments.

### Conclusion

Postretirement and termination benefits convert promises about future events into balance sheet obligations and income statement charges. The accounting depends on plan terms, actuarial assumptions and recognition criteria, all of which require judgment, so understanding the mechanics is the basis for detecting aggressive or erroneous reporting. A forensic reviewer should be able to recompute the roll-forwards, benchmark the assumptions, test the underlying data and evaluate whether liabilities and reserves were recognized in the proper period and in the proper amount.

### Related Topics

- Defined benefit pension accounting: projected benefit obligation, plan assets and the corridor
- Multiemployer and multiple-employer plans, and withdrawal liabilities
- Share-based and deferred compensation, including supplemental executive retirement plans
- Restructuring and exit cost accounting (ASC 420, IAS 37) and asset impairment interactions
- Income tax accounting for employee benefits and valuation allowances
- Actuarial valuation methods and assumptions, including mortality and health care trend models
- Earnings management: cookie jar reserves, big bath accounting and income smoothing
- Auditing accounting estimates and using the work of specialists
- SEC enforcement themes involving estimates and reserves
- GASB 75 and public-sector OPEB reporting
- Business combination accounting for employee benefit obligations