## Vesting Conditions, Modifications, and Cancellations


### Purpose and Scope

IFRS 2 *Share-based Payment* and ASC 718 *Compensation, Stock Compensation* both fix the cost of an equity-settled award at its **grant-date fair value**. Three later events can change how much of that cost is recognized, and when:

- **Vesting conditions:** the requirements the counterparty must satisfy to become entitled to the award. They determine how many awards ultimately vest and over what period the cost is spread.
- **Modifications:** changes to the terms of an outstanding award, such as repricing, extending the term, changing the number of instruments, or altering vesting conditions.
- **Cancellations and settlements:** the termination of an award before it vests or is exercised, with or without a payment or replacement award.

The unifying idea is the **grant-date floor**. For equity-settled awards, the entity generally recognizes at least the grant-date fair value of the original award as long as the original service and non-market performance conditions are satisfied. Modification accounting can only *add* cost on top of that floor (when the change benefits the employee), and in specific circumstances can replace it (when an award that was not expected to vest is made achievable).

**Key Points**

- Service and non-market performance conditions are **not** in fair value. They adjust the **quantity** of awards expected to vest.
- Market conditions are **in** fair value. They do **not** adjust the quantity, so cost is not reversed when a market condition fails.
- Beneficial modifications add incremental fair value. Non-beneficial modifications are ignored, except that reducing the number of instruments is treated as a cancellation.
- A cancellation without replacement **accelerates** all unrecognized cost, and payments to settle the award are charged to equity up to fair value, with any excess expensed.

### Vesting Conditions: Taxonomy

| Condition type | Definition | IFRS 2 treatment | ASC 718 treatment |
| --- | --- | --- | --- |
| **Service condition** | Counterparty must complete a specified period of service. | Excluded from fair value. Adjusts number expected to vest. | Excluded from fair value. Reflected through the forfeiture policy (estimate or as incurred). |
| **Performance condition (non-market)** | Vesting depends on the entity's own operations or the operations of another group entity (for example revenue, EBITDA, EPS, an IPO, or a sales target). | Excluded from fair value. Adjusts number expected to vest using the best estimate of the outcome. | Excluded from fair value. Cost recognized only when achievement is **probable**, reassessed each period. |
| **Market condition** | Vesting or exercisability depends on the share price or a measure based on it (for example a price target or relative total shareholder return). | Included in fair value. Cost recognized if service and non-market conditions are met, even if the market condition is not. | Same: included in fair value, and cost is not reversed solely because the market condition fails. |
| **Non-vesting condition** (IFRS 2 term) | A condition that is neither a service nor a performance condition, for example a requirement to keep contributing to a savings plan, or to refrain from competing after leaving. | Included in fair value. If it is not met, the failure is treated as a **cancellation** and the remaining cost is accelerated. | No separate label. Features are either one of the three vesting condition categories, or are reflected in fair value or classification. [Inference: the practical result for typical savings-plan features is similar, but the mechanism differs.] |

**Performance condition boundaries (IFRS 2).** A performance condition must also include an explicit or implicit service requirement, and it must be defined by reference to the entity's own activities. A target tied to the share price of the entity is a market condition. A target tied to a *market index of other entities* that does not reflect the entity's own performance is generally a non-vesting condition, because it is outside the entity's operations. [Inference: classification of hybrid targets, for example an index of the entity's own sector combined with an internal metric, depends on the specific wording and should be assessed on the facts.]

**Mixed conditions.** Where an award has several conditions (for example three years' service **and** an EPS target **and** a TSR hurdle), each is classified separately. The TSR hurdle is valued into the grant-date fair value, and the EPS target and service condition drive the quantity expected to vest.

```mermaid
flowchart TD
    A["Condition attached to the award"] --> B{"Requires counterparty to complete a period of service?"}
    B -- "Yes, only that" --> S["Service condition: quantity adjusts, not in fair value"]
    B -- "Also requires a target" --> C{"Target based on entity's own operations or activities?"}
    C -- "Yes" --> D{"Target based on share price or share-price measure?"}
    D -- "Yes" --> M["Market condition: in fair value, no reversal if missed"]
    D -- "No" --> P["Performance condition: quantity adjusts, not in fair value"]
    C -- "No (outside entity's control or activities)" --> N["Non-vesting condition (IFRS 2): in fair value, failure treated as cancellation"]
```

### Recognition Mechanics Under Vesting Conditions

**Equity-settled formula (service and non-market performance conditions)**

$$E_t = N_t \times FV_g \times \frac{t}{T} - \sum_{i=1}^{t-1} E_i$$

where $E_t$ is expense in period $t$, $N_t$ is the best estimate of awards expected to vest at the end of period $t$, $FV_g$ is the fixed grant-date fair value per award, and $T$ is the (expected) vesting period. In the final period, $N_T$ equals the actual number that vest.

**Attribution when the vesting period is uncertain**

- **Variable vesting period, non-market performance condition (IFRS 2):** estimate the expected length of the vesting period at grant date based on the most likely outcome of the performance condition, and revise it if later information shows the period will differ.
- **Variable vesting period, market condition (IFRS 2):** estimate the expected vesting period consistently with the assumptions used to measure fair value. Do **not** revise that estimate afterwards, even if the market condition is achieved earlier or later than expected.
- **ASC 718 market conditions:** the **derived service period** is the median time to achieve the market condition, taken from the valuation simulation. Cost is recognized over the derived service period. If the employee leaves before the derived service period ends, previously recognized cost is reversed. If the employee remains for the derived service period, cost is not reversed even if the market condition never occurs. Where an award has both an explicit service period and a market condition, the requisite service period is the longer of the explicit and derived periods.

**Example (variable vesting period, non-market performance)**

An entity grants 1,000 shares to each of 100 employees. Grant-date fair value is $30 per share. The shares vest at the end of year 2 if cumulative EPS growth reaches a target, and otherwise at the end of year 3 if a higher cumulative target is reached. At the end of year 1 management expects the first target to be met, so it uses a 2-year vesting period and expects 92 employees to remain. At the end of year 2 the first target is missed, so the expected vesting period becomes 3 years and 91 employees are expected to remain. The higher target is met in year 3 and 89 employees vest.

**Output**

| Year | Calculation | Cumulative | Annual expense |
| --- | --- | --- | --- |
| 1 | 92,000 × $30 × 1/2 | $1,380,000 | $1,380,000 |
| 2 | 91,000 × $30 × 2/3 | $1,820,000 | $440,000 |
| 3 | 89,000 × $30 × 3/3 | $2,670,000 | $850,000 |

The total $2,670,000 equals actual vested shares multiplied by the fixed grant-date fair value. Year 2 expense is lower than year 1 because the vesting period was extended and the denominator changed.

**Example (market condition, ASC 718 derived service period)**

Options vest only if the share price reaches 2.0 times the grant-date price, with a 5-year contractual term. A Monte Carlo simulation (20,000 paths, daily steps, 40% volatility, 3.5% risk-free rate, 1% dividend yield, seed 11) produces these results.

**Output**

| Simulation measure | Result |
| --- | --- |
| Share of paths reaching the price hurdle within 5 years | about 33% |
| Median time to reach the hurdle (paths that reach it) | about 2.0 years |
| Mean time to reach the hurdle (paths that reach it) | about 2.2 years |

The derived service period would be about 2.0 years. Cost is recognized over roughly that period, whether or not the hurdle is met, provided the employee stays through it. [Inference: the exact derived service period depends on the simulation design, such as step size and path count, and an entity should document how it was determined. The figures above are specific to these inputs.]

**Probable versus best estimate.** ASC 718 recognizes cost for a performance condition when achievement is *probable* (likely to occur), reassessed each period. IFRS 2 uses a best estimate of the number of awards expected to vest. [Inference: for awards where outcomes are near the threshold, the two frameworks can produce different timing of recognition, though the final cumulative cost, based on awards that actually vest, is the same.]

**Awards with multiple possible payouts.** Where a performance target has tiers (for example 0%, 50%, or 100% of units vest depending on results), IFRS 2 uses the best estimate of the number of units expected to vest. ASC 718 recognizes cost for the outcome that is probable. Each period the estimate is updated, with a cumulative catch-up adjustment.

### Non-Vesting Conditions and Cancellations by the Counterparty

Under IFRS 2, a non-vesting condition that is not met means the entity continues to recognize the grant-date fair value (which already reflects the chance of failure) *unless* the failure is the counterparty's own choice or the entity's, in which case it is a cancellation.

**Example**

Employees receive options if they contribute monthly to a savings plan for 3 years. Grant-date fair value, reflecting the savings feature, is $6 per option, with 1,000 options per employee. One employee stops contributing at the end of year 2.

**Output**

| Step | Amount |
| --- | --- |
| Cumulative expense through year 2 (2/3 × 1,000 × $6) | $4,000 |
| Remaining unrecognized cost accelerated at cancellation (1/3 × 1,000 × $6) | $2,000 |
| Total expense for this employee | $6,000 |

Total cost equals the grant-date fair value even though the employee never completed the plan, because failure of a non-vesting condition is treated as a cancellation, which triggers acceleration instead of reversal.

### Modifications: General Principles

A modification is a change to the terms and conditions of an outstanding award. The standards ask three questions in sequence:

1. **Does the change affect the award's value, vesting conditions, or classification?** (ASC 718 requires modification accounting only if any of these change, per ASU 2017-09. IFRS 2 has no equivalent threshold, though changes with no effect produce no incremental value.)
2. **Is the change beneficial to the employee?**
3. **For ASC 718, was the original award expected to vest, and is the modified award expected to vest?**

The cost recognized is at least the grant-date fair value of the original award, **unless** the original vesting conditions (other than market conditions under IFRS 2) were not expected to be, or were not, satisfied.

**Exceptions to modification accounting**

- **Equity restructurings under pre-existing terms:** under ASC 718, an anti-dilution adjustment (for example for a stock split or special dividend) made under existing plan terms, with fair value, vesting and classification unchanged and all holders treated equally, is not a modification requiring incremental cost. A discretionary adjustment, or one that changes fair value, is accounted for as a modification. IFRS 2 similarly looks to whether the adjustment is required by the original terms. [Inference: judgment is needed where the plan language gives the board discretion.]
- **Changes with no effect on fair value, vesting or classification** (ASC 718, post-ASU 2017-09): no modification accounting, though disclosure of the nature of the change is still required.

### IFRS 2 Modification Rules

| Type of change | Accounting |
| --- | --- |
| **Increases fair value** of the instruments (for example lower exercise price, longer term) | Recognize the **incremental fair value** (fair value of modified instrument less fair value of original, both measured at the modification date) over the period from modification date to the end of the (modified) vesting period. If already vested, recognize immediately. The original grant-date cost continues. |
| **Increases the number of instruments** | Recognize the fair value of the additional instruments at modification date over the remaining vesting period. |
| **Reduces fair value** (for example higher exercise price) | Ignore. Continue to account as though not modified. |
| **Reduces the number of instruments** | Treat as a **cancellation** of that portion. |
| **Modifies vesting conditions beneficially** (shorter period, lower target, removing a condition) | Take the modified conditions into account when estimating the number expected to vest and the vesting period. |
| **Modifies vesting conditions non-beneficially** (longer period, higher target) | Ignore the change. |
| **Modifies a market condition** | Included in fair value, so assess as a change in fair value. |
| **Change in classification** (equity to cash, or cash to equity) | Separate guidance. See the classification section below. |

**Minimum cost principle.** If the original service or non-market performance conditions are satisfied, the entity recognizes at least the grant-date fair value of the original award, **even if the modification would otherwise reduce value** or the entity cancels the award. If the original conditions are not satisfied, no cost is recognized for the original award, whether or not the modification occurred.

### ASC 718 Modification Rules

If modification accounting applies, the **incremental compensation cost** is:

$$\text{Incremental cost} = FV_{\text{modified, at modification date}} - FV_{\text{original, immediately before modification}}$$

Both values are measured at the modification date, using inputs at that date. The total recognized cost depends on the award's vesting expectations before and after the change.

| Type | Before → after expectation | Accounting |
| --- | --- | --- |
| **Type I** | Probable → probable | Continue recognizing the original grant-date cost. Add any incremental cost (if positive) over the remaining requisite service period. |
| **Type II** | Probable → improbable | Recognize the original grant-date fair value if the **original** vesting conditions are met. Cost for the modified award is recognized only if the modified conditions are met. |
| **Type III** | Improbable → probable | Ignore the original grant-date fair value. Recognize the **modification-date fair value** of the modified award over the remaining requisite service period. |
| **Type IV** | Improbable → improbable | No cost is recognized unless the modified award vests, then at the modification-date fair value. |

```mermaid
flowchart TD
    M["Award modified"] --> Q{"Fair value, vesting conditions or classification changed?"}
    Q -- "No" --> N["No modification accounting. Disclose the change"]
    Q -- "Yes" --> P{"Original award expected to vest before the change?"}
    P -- "Yes" --> P2{"Modified award expected to vest?"}
    P -- "No" --> P3{"Modified award expected to vest?"}
    P2 -- "Yes" --> T1["Type I: original cost + incremental fair value"]
    P2 -- "No" --> T2["Type II: original cost if original conditions met"]
    P3 -- "Yes" --> T3["Type III: modification-date fair value replaces original"]
    P3 -- "No" --> T4["Type IV: cost only if modified award vests"]
```

**Additional ASC 718 points**

- **Shortening the vesting period** and **lowering a performance target** are typically modifications of vesting conditions that need the probable-to-probable or improbable-to-probable analysis.
- **Extension of the post-termination exercise period** of vested options for an employee who is leaving can be an improbable-to-probable (Type III) modification when the options would otherwise have expired unexercised.
- **Awards that become fully vested through modification** with a new vesting schedule that spreads cost: recognition runs over the remaining requisite service period of the modified award.
- **Total cost can be less than the original grant-date fair value** in Type III and Type IV cases, because the original value is discarded.

### Worked Example: Repricing of Underwater Options (Type I / IFRS 2 Beneficial Modification)

**Example**

An entity grants 1,000 options to each of 200 employees. The options have a 3-year cliff service condition. Grant-date fair value is $18.39 per option (share price $50, exercise price $50, expected term 5 years, volatility 40\%, risk-free rate 3.5\%, dividend yield 1\%). At the start of year 2 the share price has fallen to $30, and the entity reduces the exercise price from $50 to $30 for all employees. Remaining expected term is 4 years, and other inputs are unchanged.

Fair values at the modification date:

- Original terms (exercise price $50): $5.26 per option
- Modified terms (exercise price $30): $9.97 per option
- Incremental fair value: $4.71 per option

Employees expected to vest: 180 at the end of year 1, 170 at the end of year 2, and 160 actually vest at the end of year 3. The incremental cost is recognized over the 2 remaining years.

**Output**

| Year | Original cost (cumulative) | Incremental cost (cumulative) | Total cumulative | Annual expense |
| --- | --- | --- | --- | --- |
| 1 | $1,103,400 | $0 | $1,103,400 | $1,103,400 |
| 2 | $2,084,200 | $400,350 | $2,484,550 | $1,381,150 |
| 3 | $2,942,400 | $753,600 | $3,696,000 | $1,211,450 |

Without the repricing, total cost would be $2,942,400 (160,000 × $18.39). The repricing adds $753,600 (160,000 × $4.71), giving $3,696,000.

Calculation details:

- Year 2 original: 170,000 × $18.39 × 2/3 = $2,084,200
- Year 2 incremental: 170,000 × $4.71 × 1/2 = $400,350
- Year 3 incremental: 160,000 × $4.71 × 2/2 = $753,600

**Example (script)**

```python
import math
from statistics import NormalDist

N = NormalDist().cdf
r, s, q = 0.035, 0.40, 0.01

def bsm(S, K, T):
    d1 = (math.log(S / K) + (r - q + 0.5 * s * s) * T) / (s * math.sqrt(T))
    d2 = d1 - s * math.sqrt(T)
    return S * math.exp(-q * T) * N(d1) - K * math.exp(-r * T) * N(d2)

gdfv = round(bsm(50, 50, 5), 2)                 # 18.39
inc = round(bsm(30, 30, 4) - bsm(30, 50, 4), 2)  # 4.71

est = {1: 180, 2: 170, 3: 160}
prior = 0.0
for t in (1, 2, 3):
    n = est[t] * 1000
    cum = n * gdfv * min(t / 3, 1) + n * inc * max(t - 1, 0) / 2
    print(t, round(cum), round(cum - prior))
    prior = cum
```

**Output**



```
1 1103400 1103400
2 2484550 1381150
3 3696000 1211450
```

**Journal entry (year 2)**



```
Dr  Share-based payment expense        1,381,150
    Cr  Equity (share-based payment reserve)   1,381,150
```

### Worked Example: Type III Modification (Improbable to Probable, ASC 718)

**Example**

An entity grants 10,000 restricted stock units (RSUs) with a grant-date fair value of $40 per unit. They vest after 3 years of service **and** achievement of a revenue target. At the end of year 1 the target is judged improbable, so no cost has been recognized. At the start of year 2, the entity lowers the revenue target and now judges achievement probable. The share price at that date is $30, and 2 years of service remain.

**Output**

| Item | Amount |
| --- | --- |
| Cost under original terms | None recognized (improbable) |
| Modification-date fair value per unit | $30 |
| Total cost recognized | 10,000 × $30 = $300,000 |
| Annual expense (years 2 and 3) | $150,000 |
| Original grant-date value that is **not** recognized | 10,000 × $40 = $400,000 |

The entity does not use the $40 grant-date fair value because the original award was not expected to vest. This is why Type III total cost can be lower than the original grant-date fair value. [Inference: the same fact pattern under IFRS 2 would continue to apply the grant-date fair value floor only if the original vesting conditions were expected to be met, so for an award where the original performance condition was not expected to be satisfied, the result would depend on the best-estimate assessment and the treatment of the revised target as a beneficial change in vesting conditions.]

### Cancellations and Settlements

#### IFRS 2 Rules

- **Cancellation or settlement during the vesting period** (by the entity or the counterparty) is treated as an **acceleration of vesting**. The entity immediately recognizes the amount that would otherwise have been recognized over the remainder of the vesting period.
- **Payment on cancellation:**
  - Up to the fair value of the equity instruments at the cancellation date: a **deduction from equity** (repurchase of an equity interest).
  - Any excess over that fair value: recognized as an **expense**.
- **Replacement awards:** if the entity identifies a new award as a replacement for the cancelled award, the transaction is accounted for as a **modification** of the original. Incremental fair value equals the fair value of the replacement less the net fair value of the cancelled instrument at the replacement date (fair value of cancelled less any cash paid that is deducted from equity).
- **Cancellation of an award where original vesting conditions are not satisfied:** the acceleration applies to the cost that would be recognized for expected vesting. [Inference: where the original non-market performance condition was not expected to be met, acceleration applies only to amounts the entity would have recognized, which can be nil. Practice and facts determine the outcome.]

#### ASC 718 Rules

- **Cancellation without concurrent replacement:** recognize any previously unrecognized grant-date cost at the cancellation date (acceleration), except where the award was not expected to vest because of an improbable performance condition. [Inference: widely applied practice holds that no cost is recognized in that case, as the performance condition was not probable at the cancellation date. The point should be confirmed against the specific facts.]
- **Cancellation with concurrent replacement:** treat as a modification of the original award (typically Type I, II, III or IV, depending on vesting expectations).
- **Repurchase of equity instruments:** consideration paid up to the fair value of the instruments at the repurchase date reduces equity. Consideration above fair value is additional compensation cost. A repurchase of an unvested award is treated as a cancellation.
- **Forfeitures:** an award that lapses because the employee leaves before vesting is a forfeiture, not a cancellation. The cost is reversed (or never recognized, under the as-incurred policy).

#### Worked Example: Cancellation With Cash Payment (IFRS 2)

**Example**

An entity granted 100,000 options with a grant-date fair value of $12 per option and a 3-year cliff service condition. At the end of year 2, it cancels all options for cash. Management expects all 100,000 to vest at the time of cancellation. The fair value of the options at the cancellation date is $9, and the entity pays $10 per option.

**Output**

| Step | Calculation | Amount |
| --- | --- | --- |
| Accelerate remaining cost | 100,000 × $12 × 1/3 | $400,000 |
| Payment deducted from equity (up to fair value) | 100,000 × $9 | $900,000 |
| Excess payment expensed | 100,000 × ($10 − $9) | $100,000 |
| Total cash paid | 100,000 × $10 | $1,000,000 |
| Total expense over life of the award | $1,200,000 + $100,000 | $1,300,000 |

**Journal entries**



```
Acceleration:
Dr  Share-based payment expense        400,000
    Cr  Equity (share-based payment reserve)   400,000

Settlement:
Dr  Equity (share-based payment reserve)   900,000
Dr  Share-based payment expense            100,000
    Cr  Cash                                     1,000,000
```

#### Worked Example: Reduction in Number of Options

An entity reduces a grant of 100,000 options (grant-date fair value $12, 3-year cliff) to 70,000 at the end of year 2, with no compensation to the employees. The 30,000 options removed are treated as cancelled.

**Output**

Remaining unrecognized cost for the cancelled portion is accelerated immediately: 30,000 × $12 × 1/3 = **$120,000**. This is recognized in the period of cancellation. The remaining 70,000 options continue to vest under normal rules. [Inference: this treatment assumes the 30,000 options were expected to vest before the reduction, per the IFRS 2 rule that a reduction in instruments is a cancellation.]

#### Worked Example: Replacement Award

An entity cancels 100,000 options (fair value at the replacement date $9 per option, no cash paid) and issues replacement options with a fair value of $14 per option on the same date, designated as a replacement.

**Output**

| Item | Amount |
| --- | --- |
| Incremental fair value per option | $14 − $9 = $5 |
| Total incremental cost | 100,000 × $5 = $500,000 |
| Recognition | Over the remaining vesting period of the replacement (immediately if already vested), **in addition to** the original grant-date cost |

### Modifications That Change Classification

| Scenario | IFRS 2 | ASC 718 |
| --- | --- | --- |
| **Equity-settled to cash-settled** | Treated as a settlement of the equity award by issuing a liability. Recognize the liability at fair value at modification date. Charge equity for the portion corresponding to services received to date, and any excess of the liability over the equity amount as an expense. | A liability is recognized at fair value. Cost is recognized for the greater of the original grant-date value (if the original is expected to vest) and the modified fair value over service. Treated as a repurchase of the original. [Inference: fact patterns vary and require analysis of the specific terms.] |
| **Cash-settled to equity-settled** | The liability is derecognized, and equity is recognized at the modification-date fair value for the portion of service rendered. The difference goes to profit or loss. | The liability is remeasured at the modification date and reclassified to equity. Subsequent cost uses the modification-date fair value. |
| **Cash to equity with a different vesting period** | Account for the portion of services rendered to date as above, and recognize the remainder over the modified period. | Similar, with the remaining cost recognized over the remaining requisite service period. |

### Accelerated Vesting

Early vesting is a common modification and cancellation outcome.

- **Under IFRS 2**, if the vesting period is shortened, the cost is recognized over the shortened period. If vesting is accelerated on cancellation, the remaining cost is expensed immediately.
- **Under ASC 718**, acceleration of vesting is a modification of the vesting condition. If the original award was expected to vest, the remaining unrecognized cost is recognized over the shortened requisite service period (Type I). If the original award was not expected to vest (for example because an employee would otherwise have left), the acceleration may be a Type III modification that replaces the original cost with the modification-date fair value.
- **Change-in-control and severance provisions:** acceleration provided for in the original plan terms is generally not a modification, although it may change the expected service period when the triggering event becomes probable. [Inference: for ASC 718, cost for contingent acceleration on a change in control is typically recognized only when the event occurs, because it is not considered probable until it happens.]
- **Historical context:** before adoption of the 2004 revision to the US stock compensation standard (FAS 123R), many companies accelerated vesting of unvested, out-of-the-money options in 2005 to avoid recognizing their cost under the new rule. The SEC staff addressed disclosure of such actions. This is a documented practice that illustrates how acceleration can be used for reporting reasons.

### Income Tax Effects

- **Incremental cost from modifications** typically creates or adjusts a deferred tax asset based on the extra recognized cost (ASC 718) or on the estimated future deduction (IAS 12, usually intrinsic value at the reporting date).
- **Cash payments to cancel awards** may be deductible when paid. The deduction is recorded against the portion charged to equity and the portion expensed, according to the applicable framework.
- Jurisdictions differ on whether repricing resets a holding period or changes tax treatment of the option. [Unverified: local tax rules, which can differ materially, should be confirmed with a tax specialist.]

### Disclosure Requirements

Both frameworks require disclosure of:

- **Description of modifications:** an explanation of each significant modification, including the terms changed and the number of employees affected.
- **Incremental fair value** granted and **how it was measured** (model and inputs at modification date).
- **Total incremental compensation cost** recognized in the period.
- **Cancellations and settlements:** number of awards cancelled, payments made, and amounts charged to equity and to expense.
- **Forfeitures and changes in expectations** for performance conditions that affect cost in the period.
- **Vesting conditions** of each arrangement, including market and non-market conditions.
- **Unrecognized compensation cost and weighted-average remaining period** (ASC 718).

### Forensic Accounting Perspective

Vesting conditions, modifications and cancellations are the points at which management can change reported cost **after** the grant, so they warrant targeted review.

**Common manipulation and error patterns**

- **Repricing after price declines.** Resetting exercise prices when shares are underwater, with the incremental fair value understated by using stale or favorable valuation inputs on the modification date.
- **Informal or undocumented modifications.** Extending exercise periods, adjusting targets or granting side-letter concessions with no accounting entry.
- **Probability manipulation for performance conditions.** Under ASC 718, delaying the assessment that a target has become probable to defer cost, or accelerating recognition to shift expense into a favorable period. Frequent large catch-up adjustments are a red flag.
- **Targets lowered mid-stream.** Reducing a performance target after results are known to ensure payout, without accounting for the change as a modification.
- **Misclassifying market conditions as performance conditions** (or the reverse) so that cost is reversed on failure, or so that fair value excludes a hurdle that should have been included.
- **Cancelling awards to avoid cost.** Cancelling an award with an improbable performance condition so that no expense is booked, then replacing it with a similar award after a short delay. Concurrent or closely timed replacement should be treated as a modification.
- **Timing of acceleration and cancellation** around period-ends, change-of-control events, accounting standard transitions, or earnings targets, to move cost between periods.
- **Cash settlements above fair value** recorded entirely against equity, where the excess should be expensed.
- **Forfeiture assumptions** that are inconsistent with turnover data, particularly low expected forfeitures that front-load cost for awards management expects to cancel later.
- **Market-condition award misvalued.** Applying a simple model that ignores the hurdle, so grant-date fair value is overstated or understated relative to a simulation-based value.

**Forensic procedures**

1. **Modification inventory.** Obtain board and compensation committee minutes, plan amendments, employment and severance agreements, and email communications, and compare each change with the accounting records. Test completeness of the modification population.
2. **Recompute incremental fair value** at the modification date using inputs observable at that date (share price, volatility, term, rate), and compare with the amount recorded.
3. **Shortfall test on probability.** Compare management's performance probability assessments with budgets, forecasts, board packs, and actual results, and test for assessments that change near period-ends.
4. **Rollforward testing.** Reconcile awards outstanding, granted, exercised, forfeited, cancelled, and modified, and recompute cost by tranche.
5. **Replacement-award linkage.** Search for awards granted within a short window after a cancellation for the same employees, and test whether they should be treated as replacements.
6. **Settlement payments.** Compare cash paid on cancellation with the fair value of the awards at that date, and test the equity versus expense split.
7. **Cut-off and timing analysis.** Identify modifications, accelerations, and cancellations that cluster near period-ends or earnings thresholds.
8. **Forfeiture back-testing.** Compare the estimated forfeiture rate with actual outcomes by cohort, and examine true-up patterns for earnings management.
9. **Market condition valuation review.** Confirm that awards with share-price or TSR hurdles are valued by simulation, and test the derived service period assumption.
10. **Policy consistency.** Check that elections (for example forfeiture policy, attribution method) are applied consistently and disclosed.

**Example (script for a cancellation-with-payment test)**

```python
def cancellation_split(n, gdfv, vest_years, elapsed_years, fv_at_cancel, cash_per_award):
    unrecognized = n * gdfv * (vest_years - elapsed_years) / vest_years
    equity_charge = n * min(cash_per_award, fv_at_cancel)
    expense_excess = n * max(cash_per_award - fv_at_cancel, 0)
    return unrecognized, equity_charge, expense_excess

acc, eq, exc = cancellation_split(100_000, 12, 3, 2, 9, 10)
print(acc, eq, exc, 100_000 * 12 + exc)
```

**Output**



```
400000.0 900000 100000 1300000
```

### Practical Implementation Checklist

1. **Classify every vesting condition** as service, non-market performance, market, or (IFRS 2) non-vesting, with the wording of each condition documented.
2. **Build the expense model** with separate treatment for quantity-driven conditions (true-up) and fair-value-driven conditions (no true-up).
3. **Document the vesting period assumption** for awards with variable vesting periods, including the derived service period for market conditions.
4. **Monitor all changes to outstanding awards** through a formal change-control process requiring committee approval, legal documentation and accounting review.
5. **For each change, test** whether fair value, vesting conditions, or classification are affected (ASC 718), and whether the change is beneficial (IFRS 2).
6. **Measure incremental fair value** at the modification date using current inputs and an appropriate model.
7. **Determine the ASC 718 modification type** (I to IV) by assessing vesting expectations immediately before and after the change.
8. **Handle cancellations explicitly:** acceleration of unrecognized cost, equity versus expense split on any payment, and linkage to any replacement award.
9. **Update tax accounting** for incremental cost, settlement payments, and revised deduction estimates.
10. **Prepare disclosures** of modifications, incremental cost, cancellations, and the awards rollforward, and retain support for the audit trail.

**Conclusion**

Vesting conditions decide which part of an award's cost is locked at grant (market conditions and non-vesting features, through fair value) and which part is adjusted with outcomes (service and non-market performance, through quantity). Modifications can raise cost through incremental fair value, but the original grant-date cost remains a floor in most cases, and ASC 718 provides a distinct path (Type III and IV) where an award that was not expected to vest is made achievable. Cancellations accelerate unrecognized cost, and any payment above fair value becomes expense. Because each of these events depends on management's assessments and on documentation of changes to terms, they are high-value targets for forensic review.

**Related Topics**

- Equity-settled and cash-settled award accounting under IFRS 2 and ASC 718
- Grant-date fair value and option pricing models
- Monte Carlo simulation for total shareholder return and market-condition awards
- Forfeiture estimation policies and true-up adjustments
- Share-based payment replacement awards in business combinations (IFRS 3 and ASC 805)
- Equity restructurings, anti-dilution adjustments and special dividends
- Change-in-control provisions and severance-related acceleration
- Deferred taxes on share-based payments (IAS 12 and ASC 740)
- Option repricing, backdating and spring-loading investigations
- Clawback provisions and recoupment of incentive compensation