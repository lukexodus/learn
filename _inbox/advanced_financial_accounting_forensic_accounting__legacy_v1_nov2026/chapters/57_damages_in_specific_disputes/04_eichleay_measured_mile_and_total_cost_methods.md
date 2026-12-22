## Eichleay, Measured Mile, and Total Cost Methods


### Scope and Purpose

Three quantification techniques recur in construction damages work, and each answers a different question:

| Method | Question Answered | Cost Category | Evidence Tier |
| --- | --- | --- | --- |
| Eichleay formula | How much home office overhead went unabsorbed because compensable delay left the contractor on standby? | Unabsorbed (extended) home office overhead | Formula-based allocation |
| Measured mile | How many labor hours were lost because productivity in an impacted period was worse than in an unimpacted period of the same work? | Loss of productivity (disruption) | Project-specific comparison, the preferred tier |
| Total cost / modified total cost | What is the residual overrun after removing everything that is not the other party's responsibility? | Aggregate cost overrun | Last-resort, cost-based approach |

Each method sits downstream of **entitlement**. Entitlement is the determination, usually by a forensic scheduler and counsel, that an event for which the other party bears risk caused delay or disruption. The methods here only quantify the money once responsibility is assigned.

**Key Points**

- Eichleay is an allocation formula, not proof that overhead was actually unabsorbed. Under federal case law, recovery typically requires standby and an inability to take on replacement work.
- The measured mile is the most widely accepted productivity method because it uses the contractor's own project data. Its reliability depends on how comparable the unimpacted period really is.
- Total cost methods infer damages from the gap between actual cost and the bid. Courts treat them as a last resort because they implicitly assume the bid was perfect, costs were reasonable, and the claimant caused none of the overrun.
- The methods can overlap. A measured mile loss already captures inefficiency, so adding a separate overtime fatigue claim for the same hours, or a total cost claim that includes the same hours, double counts.
- Legal standards vary by jurisdiction, forum, and contract form. Verify them with counsel as of the engagement date.

---

### Foundations and Definitions

| Term | Meaning |
| --- | --- |
| Home office overhead (HOOH) | Company-level costs not attributable to a single project, such as executive salaries, accounting, estimating, rent, and general insurance |
| Unabsorbed overhead | HOOH that a delayed project would have absorbed through billings had it progressed on schedule, but which was not recovered because billings were suspended or slowed |
| Standby | A condition in which the contractor must remain ready to resume work immediately on short notice, with the duration of the suspension uncertain |
| Compensable delay | Excusable delay for which the contract grants both time and money |
| Productivity | Output per unit of input, for labor typically installed quantity per labor hour |
| Unimpacted period | A period of the same work free of the claimed disruption events |
| Impacted period | A period during which the claimed disruption occurred |
| Bid / budget | The estimated cost of the work at award, often adjusted for approved changes |
| Total cost method | Claim equal to actual cost minus bid |
| Modified total cost method | Total cost claim adjusted for bid errors, contractor-caused cost, and amounts already compensated |
| Burdened labor rate | Hourly wage plus payroll taxes, insurance, and fringe benefits |

---

### Eichleay Formula

#### Origin and Purpose

The formula originates in *Eichleay Corp.*, ASBCA No. 5183 (1960). It allocates a share of total company overhead to a delayed contract on the basis of that contract's proportion of company billings, then converts the allocated amount to a daily rate and multiplies by the days of compensable delay.

#### Three-Step Formula

$$A = \frac{CB}{TB} \times HOOH_{period}$$



$$B = \frac{A}{DP}$$



$$C = B \times DD$$

| Symbol | Meaning |
| --- | --- |
| $CB$ | Billings of the delayed contract for the contract performance period |
| $TB$ | Total company billings for the same period (including the delayed contract) |
| $HOOH_{period}$ | Total company home office overhead for the same period |
| $DP$ | Days of actual contract performance |
| $DD$ | Days of compensable delay |
| $A$ | Overhead allocable to the contract |
| $B$ | Daily contract overhead |
| $C$ | Eichleay claim |

#### Federal Prerequisites

In federal practice, the Federal Circuit has treated Eichleay as the exclusive method for unabsorbed overhead in cases where it applies, subject to a two-part prima facie showing (*Wickham Contracting Co. v. Fischer*, Fed. Cir. 1994; *P.J. Dick Inc. v. Principi*, Fed. Cir. 2003; *Melka Marine v. United States*, Fed. Cir. 1999) [Unverified: confirm current Federal Circuit requirements, because later decisions have refined them]:

1. **Government-caused delay** that extended the contract performance period, or an equivalent compensable suspension.
2. **Standby**: the contractor was required to be ready to resume work at once, and was unable to take on replacement work during the delay.

Once the contractor makes this showing, the burden shifts to the government to show that it was not impracticable for the contractor to obtain replacement work or to reduce its overhead. Standby requires an uncertain delay period and the government's requirement that the contractor remain ready to resume. The requirement of uncertain duration is why a known, fixed suspension may fail the standby test, and why the contractor may be able to recover only costs it can prove directly.

Eichleay is not available where the contract was extended but the work was not suspended, or where the contractor's performance period was extended without a standby condition. Instead, direct proof of actual overhead may be required.

#### Example 1: Standard Eichleay Calculation

**Facts**: A $12,000,000 contract performed over 540 days. The government's compensable suspension lasted 50 days and left the contractor on standby. Total company billings for the 540-day period were $80,000,000. Total company HOOH for the period was $6,400,000.

**Calculation**:

- Allocable overhead: $A = \frac{12,000,000}{80,000,000} \times 6,400,000 = \$960,000$
- Daily overhead: $B = \frac{960,000}{540} \approx \$1,777.78$
- Claim: $C = \$1,777.78 \times 50 \approx \$88,888.89$

#### Example 2: Why Billing Base Selection Matters

**Facts**: Same company, but the analyst must decide whether the contract period billings $TB$ should include only construction revenue or also revenue from a separate real estate division. Real estate billings of $20,000,000 sit in the same period, and HOOH of $6,400,000 covers only the construction division.

| Scenario | $TB$ | Allocable HOOH $A$ |
| --- | --- | --- |
| Construction billings only | $80,000,000 | $960,000 |
| All company billings | $100,000,000 | $768,000 |

Matching the numerator, denominator, and overhead pool to the same business unit is critical. If HOOH excludes the real estate division, the billing base should also exclude it. A mismatch understates or overstates the claim.

#### Adjustments to the HOOH Pool

Before applying the formula, the analyst typically:

1. Starts with total company overhead from the general ledger or financial statements for the contract period.
2. **Removes direct costs** that were charged to jobs (so they are not double counted).
3. **Removes unallowable or non-recoverable items**, for example interest and financing costs under the federal cost principles (FAR 31.205-20), entertainment, certain legal and claim prosecution costs (FAR 31.205-47), and lobbying.
4. **Removes extended field overhead** already claimed separately, because it would be counted twice.
5. **Removes overhead not truly fixed**, such as costs that moved with volume, since the formula assumes fixed overhead.
6. Aligns the pool and the performance period dates.

#### Hudson and Emden Formulas (UK and Commonwealth Origin)

These formulas apply a percentage mark-up to the contract sum rather than allocating actual overhead.

**Hudson**:

$$HOOH_{Hudson} = \frac{h}{100} \times \frac{c}{cp} \times pd$$

where $h$ is the overhead and profit percentage in the tender, $c$ the contract sum, $cp$ the contract period, and $pd$ the period of delay (consistent time units).

**Emden** uses the same structure, but $h$ is the actual overhead and profit percentage drawn from the contractor's accounts for the delay period rather than from the tender:

$$h = \frac{HOOH_{period} + Profit_{period}}{Turnover_{period}} \times 100$$

**Example 3 (Hudson and Emden Comparison)**: Using Example 1's facts:

- Hudson with tender-stage $h = 9\%$: $0.09 \times \frac{12,000,000}{540} \times 50 = \$100,000$
- Emden with actual $h$ computed from accounts. If company overhead and profit were 7.5% of turnover, then $0.075 \times \frac{12,000,000}{540} \times 50 = \$83,333.33$

Hudson has been criticized in some UK decisions (for example, *Hudson's Building and Engineering Contracts*, as discussed in *Whittal Builders v. Chester-le-Street DC*, 1987) for relying on tender figures that may not reflect actual overhead, though courts have also noted that proof of actual loss of other work is required before any formula is awarded [Unverified: confirm current UK authority].

#### Alternative Overhead Approaches

| Approach | Idea | Use |
| --- | --- | --- |
| Actual direct proof | Identify specific overhead costs actually incurred because of the delay | Strongest where records support it, and required in some jurisdictions in place of formulas |
| Allocation by labor base or direct cost base | Allocate by direct labor or direct cost instead of billings | Used where billings poorly reflect the overhead burden |
| Daily overhead rate from the bid | Use bid-stage overhead per day | Simpler but vulnerable to bid-quality challenge |
| Contractually specified rate | Use contract percentage or rate | Controlling where the contract provides it |

#### Critiques of Eichleay

- The formula assumes overhead is fixed and spreads it by billings. In reality, much overhead varies with volume.
- It does not prove that overhead was actually unabsorbed or that the company could not obtain other work.
- Billing allocations can distort when the delayed contract is a small fraction of the company's work.
- Costs allocated by the formula can overlap with the extended field overhead claimed on the same days.
- It generally excludes profit and does not measure lost opportunity.

---

### Measured Mile Method

#### Concept

The measured mile compares the contractor's productivity during a period unaffected by the claimed disruption (the "mile") with its productivity during the impacted period, for the same kind of work on the same project. The difference in productivity is applied to the impacted quantity to compute lost hours.

#### Formulas

Baseline productivity (hours per unit):

$$P_{unimp} = \frac{H_{unimp}}{Q_{unimp}}$$

Expected hours for the impacted quantity:

$$H_{expected} = P_{unimp} \times Q_{imp}$$

Lost hours and percentage loss:

$$LostHours = H_{imp} - H_{expected}, \qquad LossPct = \frac{LostHours}{H_{expected}}$$

Cost of lost productivity:

$$Cost = LostHours \times R_{burdened}$$

where $H$ is labor hours, $Q$ is installed quantity, "unimp" is the unimpacted period, and "imp" is the impacted period.

An equivalent productivity-factor form is:

$$PF = \frac{P_{imp}}{P_{unimp}}, \qquad LostHours = H_{imp} \times \left(1 - \frac{1}{PF}\right)$$

A productivity factor above 1.00 on an hours-per-unit basis indicates a loss. Because $PF = \frac{H_{imp}/Q_{imp}}{H_{unimp}/Q_{unimp}} = \frac{H_{imp}}{H_{expected}}$, both forms give the same answer.

#### Example 4: Basic Measured Mile

**Facts**: Conduit installation. The unimpacted period installed 2,000 linear feet (LF) using 400 labor hours. The impacted period installed 6,000 LF using 1,620 hours. Burdened rate is $68 per hour.

**Calculation**:

- Baseline productivity: $400/2,000 = 0.20$ hours per LF
- Expected hours: $0.20 \times 6,000 = 1,200$
- Lost hours: $1,620 - 1,200 = 420$
- Loss percentage: $420/1,200 = 35\%$
- Cost: $420 \times \$68 = \$28,560$
- Productivity factor: $PF = 1,620/1,200 = 1.35$. Check: $1,620 \times (1 - 1/1.35) = 1,620 \times 0.25926 = 420$

#### Criteria for Selecting the Comparison Period

| Criterion | Reason |
| --- | --- |
| Same work type, crew make-up, and tools | Productivity depends on method |
| Similar conditions (season, height, access, working space) | Environmental factors move productivity |
| Not affected by the claimed disruption events | Defines the baseline |
| Not affected by contractor-caused inefficiency | Otherwise it understates the baseline, or shifts responsibility |
| Long enough to be representative (often several weeks of data) | Avoids anomalies |
| Free of startup learning-curve effects, or adjusted for them | Early-phase productivity is typically lower |
| Reliable quantity and hour data | Quantities must be field-verified, not merely progress billings |

#### Variants of the Method

| Variant | Description | Typical Use |
| --- | --- | --- |
| Same-activity, different location or time | Compare unimpacted floors or zones to impacted floors or zones | Most common and strongest |
| Same-activity, same period, different crews | Compare crews with and without disruption | Where crews have identical scopes |
| Same-activity, earlier or later phase | Compare early unimpacted phase to later impacted phase | Requires care on learning curves |
| Cumulative comparison | Compare cumulative productivity trend lines | Useful for visualizing the break point |
| Rolling average productivity | Use moving averages to reveal when productivity degraded | Supports causation timing |

#### Example 5: Break-Point Identification with Rolling Productivity

**Facts**: Weekly data for pipe installation, in hours per LF:

| Week | LF Installed | Hours | Hours/LF |
| --- | --- | --- | --- |
| 1 | 520 | 108 | 0.208 |
| 2 | 540 | 111 | 0.206 |
| 3 | 510 | 104 | 0.204 |
| 4 | 530 | 109 | 0.206 |
| 5 (design change issued) | 380 | 118 | 0.311 |
| 6 | 360 | 121 | 0.336 |
| 7 | 390 | 125 | 0.321 |
| 8 | 370 | 119 | 0.322 |

**Analysis**:

- Unimpacted (weeks 1–4): $H = 432$, $Q = 2,100$, $P_{unimp} = 0.2057$ hours/LF
- Impacted (weeks 5–8): $H = 483$, $Q = 1,500$
- Expected hours: $0.2057 \times 1,500 = 308.6$
- Lost hours: $483 - 308.6 = 174.4$ (loss of about 56.5%)
- Cost at $68 per hour: about $11,859

The productivity break at week 5 coincides with the design change. This temporal correlation supports causation, but it does not by itself establish that the owner event was the only cause. Alternative explanations (weather, crew turnover, rework, material shortages) must be tested.

#### Adjusting for Non-Comparable Conditions

Where some differences remain, the analyst may apply an explicit adjustment factor to the baseline:

$$H_{expected,adj} = P_{unimp} \times Q_{imp} \times (1 + a)$$

where $a$ is the adjustment for known contractor-responsible or neutral factors (for example, winter conditions). The adjustment must be supported by data or an independent method. Unsupported adjustments invite challenge [Inference: no universally accepted default percentage exists for weather or learning curve effects].

#### Statistical Support

A measured mile should be tested for reliability. Useful tests include:

1. **Comparison of means** between periods using weekly productivity observations.

$$t = \frac{\bar{p}_{imp} - \bar{p}_{unimp}}{\sqrt{\frac{s_{imp}^2}{n_{imp}} + \frac{s_{unimp}^2}{n_{unimp}}}}$$

2. **Control charts** showing the process mean and variation, to identify the break point.
3. **Regression** of productivity on quantity, time, and disruption indicators, which can also isolate multiple causes (see below).
4. **Sensitivity** to the choice of comparison period.

With only a handful of weekly observations, statistical tests have low power, so the analyst should explain the data limits rather than overstate precision.

#### Example 6: Regression-Based Productivity Model

A regression approach models weekly hours-per-unit as a function of explanatory variables:

$$p_t = \beta_0 + \beta_1 D_t + \beta_2 W_t + \beta_3 O_t + \beta_4 L_t + \varepsilon_t$$

where $D_t$ is a disruption indicator, $W_t$ is a weather index, $O_t$ is overtime percentage, and $L_t$ is a learning-curve term. The coefficient $\beta_1$ estimates the disruption effect after controlling for the other factors. The model requires enough observations, avoids multicollinearity among the explanatory variables, and should be validated by the analyst before use in a report [Inference: regression approaches are well-regarded in the literature but acceptance varies by tribunal].

#### Limitations and Common Challenges

- No clean unimpacted period exists (disruption was project-wide).
- The unimpacted period includes learning-curve start-up, so the baseline understates the achievable productivity.
- Quantity measurement is unreliable (percent complete estimates instead of installed quantities).
- Work content differs between the periods.
- Contractor-caused factors (rework, late crews, poor planning) coincide with the impacted period.
- Weather, extended overtime, or other neutral factors may explain part of the loss.

#### Measured Mile and Other Productivity Methods

AACE International Recommended Practice 25R-03 (Estimating Lost Labor Productivity in Construction Claims) groups methods by reliability, with project-specific studies (measured mile, baseline productivity, earned value, work sampling) preferred above project comparisons, industry studies, and cost-based methods [Unverified: confirm current revision and tier labels].

| Method | Basis | Notes |
| --- | --- | --- |
| Measured mile | Same project, unimpacted vs. impacted | Generally preferred |
| Baseline productivity from a unimpacted period elsewhere | Same contractor, similar project | Requires comparability showing |
| Earned value analysis | Budgeted hours vs. earned hours vs. actual hours | Depends on credible budget |
| Work sampling / time studies | Observed activity distribution | Labor intensive, rarely available after the fact |
| Industry studies (MCAA, NECA, Business Roundtable, Leonard) | Published loss factors | Corroborative, often challenged as general |
| Expert or estimator judgment | Subjective estimate | Weakest |

---

### Total Cost Method

#### Concept

The total cost method claims the difference between the contractor's actual total cost and its original bid (plus profit, in some versions):

$$TC = Cost_{actual} - Bid_{cost}$$

It assumes that every dollar of overrun is the owner's responsibility. Because that assumption rarely holds, courts and boards typically permit the method only when specific elements are met.

#### Four-Part Test

Under federal precedent, a contractor must generally show (*Servidone Construction Corp. v. United States*, Fed. Cir. 1991; *Propellex Corp. v. Brownlee*, Fed. Cir. 2003; *WRB Corp. v. United States*, Ct. Cl. 1968) [Unverified: confirm current formulation and the treatment of the test as strict or flexible in the forum]:

| Element | What Must Be Shown | Typical Evidence |
| --- | --- | --- |
| 1. Impracticability of proving actual losses directly | It is not feasible to segregate the added costs, usually because of the nature of the disruption or the state of the records | Explanation of why segregation fails, cost coding limits, documented attempts to segregate |
| 2. Reasonable bid | The estimate was realistic and competently prepared | Estimating files, quantity takeoffs, subcontractor quotes, comparison to other bids, estimator testimony |
| 3. Reasonable actual costs | Actual costs were not inflated or wasteful | Cost audit, rate comparison, procurement records |
| 4. Lack of responsibility for added costs | The contractor did not cause the overrun | Root-cause analysis separating contractor and owner events |

Courts have noted that the contractor bears the burden of establishing each element, and that failing any element defeats the method. In some decisions, courts permit recovery of some portion of a total cost claim by adjusting for deficiencies, which is the basis of the modified total cost method.

#### Modified Total Cost Method

$$MTC = Cost_{actual} - Cost_{adjusted\,bid} - Cost_{contractor\,responsible} - Cost_{already\,compensated}$$

where:

- $Cost_{adjusted\,bid}$ is the bid corrected for estimating errors and unreasonable assumptions, and adjusted for approved scope changes
- $Cost_{contractor\,responsible}$ covers rework, poor sequencing, supervision failures, labor inefficiencies not attributable to the owner, and similar costs
- $Cost_{already\,compensated}$ covers change orders and claims already paid

Some practitioners distinguish "modified total cost" from "jury verdict" or "adjusted total cost" approaches depending on how the adjustments are derived. Terminology varies by forum.

#### Example 7: Modified Total Cost with Sensitivity

**Facts**: Actual cost $5,850,000. Original bid cost $5,000,000. Approved change orders added $200,000 of scope (bid adjusted to $5,200,000).

| Step | Amount |
| --- | --- |
| Actual cost | $5,850,000 |
| Adjusted bid budget | ($5,200,000) |
| **Gross overrun** | **$650,000** |
| Less: bid deficiency (underestimated quantities) | ($90,000) |
| Less: contractor-caused inefficiency | ($180,000) |
| Less: amounts already compensated beyond the budget adjustment | ($120,000) |
| **Modified total cost before markup** | **$260,000** |

**Sensitivity** on the contested items:

| Scenario | Bid Deficiency | Contractor Inefficiency | Modified Total Cost |
| --- | --- | --- | --- |
| Contractor's view | $40,000 | $100,000 | $390,000 |
| Base case | $90,000 | $180,000 | $260,000 |
| Owner's view | $150,000 | $300,000 | $80,000 |

Computation of the owner's view: $650,000 - 150,000 - 300,000 - 120,000 = \$80,000$. Contractor's view: $650,000 - 40,000 - 100,000 - 120,000 = \$390,000$.

Because the claim is a residual of subtractions, it is highly sensitive to the contested adjustments. Presenting a range makes the analysis more useful for settlement and for testing credibility.

#### Example 8: Bid Reasonableness Test

**Facts**: Concrete work was bid at 11,000 labor hours based on 22,000 cubic yards at 0.50 hours per CY. Industry reference data, the contractor's history on three comparable projects, and competing bids suggest productivity ranging from 0.58 to 0.66 hours per CY for the project type.

**Analysis**:

- Bid hours: $22,000 \times 0.50 = 11,000$
- Hours at the low end of the reference range: $22,000 \times 0.58 = 12,760$
- Hours at the high end: $22,000 \times 0.66 = 14,520$
- Bid deficiency range: $1,760$ to $3,520$ hours
- At $68 per hour: $119,680 to $239,360 of the overrun is attributable to underbidding

The deficiency is removed from the claim, because the contractor, not the owner, bears the risk of an unreasonably low bid.

#### Why Courts Disfavor Total Cost

| Weakness | Explanation |
| --- | --- |
| Assumes bid perfection | Bids are forecasts, and competitive pressure often produces low bids |
| Assumes zero contractor responsibility | Contractor inefficiency, supervision, and subcontractor performance all affect costs |
| Aggregates causes | Does not link specific events to specific costs |
| Rewards poor cost accounting | If the contractor could have segregated costs, the claim should be proved directly |
| Invites double counting | Overrun may include costs already compensated through change orders |

#### Alternatives to Total Cost

When records permit, analysts prefer:

1. **Discrete event costing**: tie specific events to specific cost items using cost coding and daily reports.
2. **Measured mile** or other project-specific productivity analysis for labor loss.
3. **Earned value reconstruction** with segregation of owner-responsible factors.
4. **Jury verdict approach**: a reasonable estimate when causation is established but quantification is imprecise, available only where the forum allows it and where the claimant proves entitlement and a reasonable basis for the estimate.

---

### Comparative Analysis and Method Selection

```mermaid
flowchart TD
    A["Entitlement established for owner-caused delay or disruption"] --> B{"What loss type?"}
    B -- "Unabsorbed home office overhead" --> C{"Standby and inability to take other work shown?"}
    C -- "Yes" --> D["Eichleay (federal) or Emden/Hudson (UK style) with checks"]
    C -- "No" --> E["Direct proof of actual overhead, or no recovery"]
    B -- "Lost labor productivity" --> F{"Unimpacted comparison period available?"}
    F -- "Yes" --> G["Measured mile"]
    F -- "No" --> H{"Reliable budget and hours data?"}
    H -- "Yes" --> I["Earned value or baseline productivity method"]
    H -- "No" --> J["Industry study corroboration with stated limits"]
    B -- "Aggregate overrun, causes not separable" --> K{"Four-part test satisfied?"}
    K -- "Yes" --> L["Modified total cost with documented adjustments"]
    K -- "No" --> M["Discrete costing or jury verdict where allowed"]
    D --> N["Test for double counting across all categories"]
    G --> N
    I --> N
    L --> N
```

#### Method Comparison

| Attribute | Eichleay | Measured Mile | Total Cost / Modified |
| --- | --- | --- | --- |
| Measures | Unabsorbed overhead | Lost labor hours | Residual aggregate overrun |
| Primary data | Company financials, billings | Hours and installed quantities | Job cost ledger, bid, estimate |
| Causation link | Via delay and standby | Via temporal and condition comparison | Weak, by assumption |
| Judicial acceptance | Accepted in federal practice with prerequisites | Widely accepted | Disfavored, last resort |
| Main vulnerability | No proof overhead was truly unabsorbed | Non-comparable baseline | Bid, cost, and responsibility assumptions |
| Typical overlap risk | Field overhead and markup | Overtime and acceleration claims | Everything |

---

### Integrated Example: Combined Claim and Overlap Controls

#### Example 9: Three Methods on One Project

**Facts**: A $12,000,000 hospital pavilion project. Compensable delay is 50 days. The contractor submits:

- Eichleay home office overhead (Example 1): $88,888.89
- Measured mile productivity loss on conduit (Example 4): $28,560
- A modified total cost claim on the remaining trades (Example 7 base case): $260,000

**Overlap tests**:

1. **Eichleay vs. field overhead**: confirm HOOH pool excludes extended field overhead claimed on the same 50 days.
2. **Measured mile vs. modified total cost**: the conduit labor hours already compensated through the measured mile must be removed from the total cost trades, or the total cost claim must exclude conduit entirely. If conduit overrun of $28,560 sits inside the $650,000 gross overrun, subtract it from the modified total cost residual:

$$260,000 - 28,560 = \$231,440$$

3. **Eichleay vs. total cost**: home office overhead is not a direct job cost, so it should not appear in the job cost overrun. Confirm that no overhead allocation was charged to the job ledger.
4. **Markup**: determine whether the contract permits markup on productivity and total cost amounts, and avoid applying a markup on Eichleay.

**Adjusted claim**:

| Component | Amount |
| --- | --- |
| Eichleay home office overhead | $88,888.89 |
| Measured mile conduit loss | $28,560.00 |
| Modified total cost (remaining trades after removing conduit) | $231,440.00 |
| **Total before markup, interest, and fees** | **$348,888.89** |

#### Example 10: Probability-Weighted Valuation

Because the legal acceptability of each element varies, a settlement valuation may weight the components:

| Component | Claimed | Probability of Recovery | Weighted |
| --- | --- | --- | --- |
| Eichleay | $88,888.89 | 0.45 | $40,000.00 |
| Measured mile | $28,560.00 | 0.80 | $22,848.00 |
| Modified total cost | $231,440.00 | 0.35 | $81,004.00 |
| **Expected value** |  |  | **$143,852.00** |

These probabilities are illustrative inputs supplied by counsel or judgment, not outputs of the calculations [Speculation: actual probabilities depend on forum, record quality, and notice compliance].

---

### Python Illustration: Method Calculations

The code is illustrative and does not replace a documented, auditable model. Results depend on the quality of the input data.

```python
def eichleay(contract_billings, total_billings, total_hooh, perf_days, delay_days):
    allocable = contract_billings / total_billings * total_hooh
    daily = allocable / perf_days
    return round(allocable, 2), round(daily, 2), round(daily * delay_days, 2)

def hudson(h_pct, contract_sum, contract_days, delay_days):
    return round(h_pct / 100 * contract_sum / contract_days * delay_days, 2)

def measured_mile(h_unimp, q_unimp, h_imp, q_imp, rate):
    base = h_unimp / q_unimp
    expected = base * q_imp
    lost = h_imp - expected
    return {
        "baseline_hr_per_unit": round(base, 4),
        "expected_hours": round(expected, 2),
        "lost_hours": round(lost, 2),
        "loss_pct": round(lost / expected, 4),
        "cost": round(lost * rate, 2),
    }

def modified_total_cost(actual, adj_bid, deductions):
    gross = actual - adj_bid
    return gross, gross - sum(deductions)

print(eichleay(12_000_000, 80_000_000, 6_400_000, 540, 50))
print(hudson(9, 12_000_000, 540, 50))
print(measured_mile(400, 2000, 1620, 6000, 68))
print(measured_mile(432, 2100, 483, 1500, 68))

low = modified_total_cost(5_850_000, 5_200_000, [150_000, 300_000, 120_000])
mid = modified_total_cost(5_850_000, 5_200_000, [90_000, 180_000, 120_000])
high = modified_total_cost(5_850_000, 5_200_000, [40_000, 100_000, 120_000])
print(low, mid, high)
```

**Output** (expected):



```
(960000.0, 1777.78, 88888.89)
100000.0
{'baseline_hr_per_unit': 0.2, 'expected_hours': 1200.0, 'lost_hours': 420.0, 'loss_pct': 0.35, 'cost': 28560.0}
{'baseline_hr_per_unit': 0.2057, 'expected_hours': 308.57, 'lost_hours': 174.43, 'loss_pct': 0.5653, 'cost': 11861.14}
(650000, 80000) (650000, 260000) (650000, 390000)
```

The measured mile cost for the weekly pipe data prints as $11,861.14 because the code does not round the baseline before multiplying, while the table in Example 5 rounded the baseline to four decimals and produced about $11,859. The small difference is a rounding artifact, and a production model should keep full precision and round only at presentation.

---

### Data Integrity and Testing Procedures

#### For Eichleay

1. Reconcile company billings to audited financial statements and tax filings.
2. Verify the contract period dates and the number of performance days against the schedule.
3. Rebuild the HOOH pool from the general ledger, and document each exclusion.
4. Test whether the contractor in fact obtained other work during the delay, and whether it could have reduced overhead (for example, through layoffs or office closures).
5. Compare the daily overhead to the company's overhead trend before and after the delay.

#### For Measured Mile

1. Obtain native timekeeping, payroll, and cost code records and reconcile hours to payroll.
2. Verify installed quantities with field measurements, quantity reports, or survey data rather than percent complete billings.
3. Confirm the cost codes isolate the work type and exclude rework, change order work, and travel.
4. Document the selection criteria for the comparison period and run alternative periods for sensitivity.
5. Cross-reference productivity changes to the daily reports, RFIs, drawing revision logs, and other event records.

#### For Total Cost

1. Reconcile the job cost ledger to the general ledger and work-in-progress schedules.
2. Obtain the full estimate file, including takeoffs, quotes, and any bid adjustments or buyout savings.
3. Compare the bid to the other bids and to the owner's estimate.
4. Identify every change order, claim, and amount already paid.
5. Review the contractor's own internal reports for statements acknowledging contractor-caused problems.
6. Recompute actual cost by category for consistency with invoices and payroll.

---

### Defense-Side Review Checklist

1. **Standby proof**: Did the contractor demonstrate the owner required it to remain ready to resume work, and that replacement work was unavailable?
2. **Overhead pool**: Does it include unallowable or variable costs, or costs already claimed elsewhere?
3. **Billing base**: Do the numerator and denominator match the same period and business unit?
4. **Comparison period**: Is the measured mile period truly unimpacted and comparable? Test alternate periods.
5. **Hours reliability**: Are productivity hours supported by payroll and not allocated by estimate?
6. **Contractor-caused factors**: Rework, turnover, weather, material delays, and supervision problems.
7. **Bid reasonableness**: Was the bid unrealistically low, unbalanced, or based on aggressive productivity?
8. **Prior compensation**: Change orders, releases, and accord-and-satisfaction language.
9. **Double counting** across all three methods.
10. **Contractual limits**: Waivers of consequential damages, no-damages-for-delay clauses, and markup caps.

#### Common Methodological Errors to Test For

- Applying Eichleay without any evidence of standby
- Using a billing base that includes unrelated business units
- Leaving extended field overhead inside the HOOH pool
- Choosing a measured mile period that follows another disruption
- Ignoring learning-curve effects in the baseline
- Using billing-based percent complete in place of installed quantities
- Treating the bid as presumptively reasonable without testing it
- Failing to deduct contractor-responsible costs in a total cost claim
- Calculating a total cost claim that includes costs already claimed through other methods

---

### Accounting and Reporting Considerations

| Issue | Treatment Summary |
| --- | --- |
| Contractor claim revenue (ASC 606 / IFRS 15) | A claim is a form of variable consideration or contract modification. Revenue is recognized only to the extent it is probable that a significant reversal will not occur (ASC 606-10-32-11) [Unverified: confirm the paragraph references for the reporting framework in use]. Total cost estimates with weak support usually fail this threshold. |
| Gain contingency | A pending claim not qualifying as variable consideration is generally not recognized until realized (ASC 450-30) |
| Cost overruns | Raise estimated cost at completion, reducing percentage of completion under cost-to-cost, and may trigger a loss provision for the entire anticipated loss (ASC 605-35-25-45) |
| Owner-side exposure (ASC 450-20 / IAS 37) | Accrue probable and estimable amounts, and disclose reasonably possible exposures |
| Federal cost principles | Unabsorbed overhead recoveries must align with FAR Part 31 allowability. Interest is unallowable under FAR 31.205-20, and claim prosecution costs under FAR 31.205-47. |

---

### Fraud and Claim Inflation Indicators

| Indicator | Possible Implication |
| --- | --- |
| Total cost claim equals nearly the entire overrun | Reflexive total cost claim without adjustments |
| Bid revised after award or after the dispute arose | Bid reconstructed to appear reasonable |
| Measured mile period selected only after reviewing results | Cherry-picking the baseline |
| Productivity hours exceed payroll hours | Overstated labor hours |
| HOOH pool contains items later disclosed as unallowable | Pool inflation |
| Identical productivity loss percentages across unrelated trades | Estimated rather than measured loss |
| Overhead claimed for months when the contractor was fully engaged on other projects | Unfounded standby claim |
| Increased overhead coinciding with the claim preparation period | Claim preparation costs shifted into overhead |
| Claimed quantities inconsistent with the surveyed or accepted installed quantities | Quantity manipulation |

Knowing misstatement in claims against the federal government can create exposure under the Contract Disputes Act anti-fraud provision (41 U.S.C. §7103(c)(2)) and the False Claims Act (31 U.S.C. §§3729–3733).

---

### Expert Report and Testimony Considerations

#### Report Components

1. Assignment, scope, and materials relied upon
2. Qualifications and compensation
3. Summary of opinions
4. Data sources and validation procedures
5. Methodology for each method, with each assumption flagged as provided by counsel, derived from data, or an expert judgment
6. Results with sensitivity analysis (alternate comparison periods, alternate overhead pools, alternate bid reasonableness conclusions)
7. Overlap and double counting analysis across methods
8. Limitations and reservation to update
9. Exhibits and summaries compliant with FRE 1006

#### Admissibility Pressure Points (FRE 702 / Daubert)

Federal Rule of Evidence 702 was amended in 2023 to clarify that the proponent must show it is more likely than not that the testimony satisfies the reliability requirements. Common challenges:

- Is the comparison period selected using disclosed, objective criteria?
- Does the total cost presentation satisfy each element of the test, or does it merely assume them?
- Is the Eichleay allocation supported by evidence of standby, not only arithmetic?
- Does the expert rely on counsel-supplied assumptions without an evidentiary foundation?
- Can another analyst reproduce the result from the produced data?
- Does the model measure only what the liability theory supports (*Comcast Corp. v. Behrend*, 2013, applied by analogy to damages models in class contexts)?

**Conclusion**

Eichleay, measured mile, and total cost techniques occupy different positions in the evidentiary hierarchy. The measured mile, built from project-specific data, is generally the most credible way to quantify lost productivity. Eichleay and its UK counterparts provide an allocation for unabsorbed overhead, but only where the prerequisites (compensable delay, standby, and inability to obtain replacement work in federal practice) are met and the overhead pool is clean. Total cost and modified total cost are fallback approaches whose value depends on the contractor's ability to prove an impracticability of direct proof, a reasonable bid, reasonable actual costs, and no contractor responsibility. A credible analysis states the legal measure, documents every assumption, shows sensitivity ranges, and tests for overlap among the methods. Rules vary by jurisdiction and contract, so each engagement should verify current law and contract terms with counsel.

**Related Topics**

- Construction Delay and Disruption Claims
- Forensic Schedule Analysis and Critical Path Methodology
- Extended Field Overhead and Time-Related Cost Quantification
- Hudson and Emden Formulas in Commonwealth Jurisdictions
- Productivity Loss Studies: MCAA, NECA, Business Roundtable, and Leonard
- Earned Value Analysis in Claims
- Constructive Acceleration and Overtime Productivity Effects
- Bid Reasonableness and Estimate Reconstruction
- Jury Verdict Method of Damages Estimation
- Federal Contract Cost Principles (FAR Part 31) and Allowability
- Revenue Recognition for Construction Claims and Variable Consideration
- Claim Inflation and Construction Fraud Detection
- Daubert and FRE 702 Standards for Damages Experts