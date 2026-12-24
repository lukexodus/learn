## Cost Behavior, Incremental Costs, and Mitigation


### Overview

Lost revenue is not lost profit. Converting a revenue shortfall into a recoverable loss depends on three linked questions:

1. How do the claimant's costs behave when volume changes (**cost behavior**)?
2. Which costs would actually have been incurred to earn the lost revenue (**incremental costs**)?
3. What did the claimant do, or reasonably should have done, to reduce the loss after the wrongful act (**mitigation**)?

Errors in any of these produce a loss estimate that is too high or too low, however good the but-for revenue forecast is. In most damages disputes, the cost deduction and the mitigation credit are among the most contested inputs after the but-for revenue itself.

**Key Points**

- Lost profit equals lost revenue minus the costs *avoided* because of the lost volume, plus any additional costs *caused* by the wrong, minus the incremental profit from genuine mitigation.
- Only **incremental** (avoided or avoidable) costs are deducted. Costs that continue regardless of the wrong, such as most rent, salaried management, and depreciation, are not deducted.
- The accounting label of a cost (COGS, SG&A, overhead) does not determine its economic behavior. Behavior depends on the cost driver, the volume range, the time horizon, and management's actual and reasonable responses.
- Cost behavior is only valid inside a **relevant range**. Lost volume that pushes the but-for world past plant, staff, or system capacity triggers **step costs** that must be included.
- Mitigation credit applies only to the **incremental** profit from replacement activity. Replacement business the claimant would have earned anyway is not mitigation.
- Reasonable costs of mitigation efforts are generally recoverable, and loss the claimant could have avoided with reasonable effort is generally not. The allocation of the burden varies by jurisdiction.
- Price erosion on units still sold avoids almost no cost, so it flows nearly dollar-for-dollar to lost profit.
- Legal standards for overhead, mitigation, lost-volume status, and hindsight vary by jurisdiction and claim type. Counsel determines the governing law. This material is not legal advice.

### Conceptual Foundation

#### Where Costs Enter the Lost-Profit Calculation

**Refresher: but-for scenario.** The but-for scenario is the reconstruction of the claimant's results under the lawful alternative conduct by the defendant. Lost profit is the but-for result minus the actual result, and the actual result already reflects whatever mitigation occurred.

For each period $t$:

$$LP_t = \left(R_t^{BF} - R_t^{A}\right) - \left(C_t^{BF} - C_t^{A}\right)$$

where $R$ is revenue and $C$ is the costs incurred in each world. The cost difference is mostly *incremental* cost. The explicit build-up of the same loss from its components is:

$$NL_t = \underbrace{(p_t - v_t)\,\Delta Q_t}_{\text{gross lost contribution}} + \underbrace{PE_t}_{\text{price erosion}} - \underbrace{S_t}_{\text{step costs avoided}} + \underbrace{E_t}_{\text{costs caused by the wrong}} + \underbrace{K_t}_{\text{mitigation costs}} - \underbrace{M_t}_{\text{incremental mitigation contribution}}$$

Here $p$ is price per unit, $v$ is variable cost per unit, $\Delta Q$ is lost volume, $PE$ is price erosion on units actually sold, $S$ is any capacity-related step cost the but-for volume would have required, $E$ is extra costs the wrong caused (rework, expediting, replacement sourcing, transition costs), $K$ is reasonable mitigation expense, and $M$ is the incremental contribution earned from mitigation. When the loss is computed as but-for minus actual, $E$, $K$, and $M$ are already embedded in actual results. The explicit form is useful for building the model and for cross-checking it.

#### Terminology

| Term | Meaning | Damages Relevance |
| --- | --- | --- |
| Variable cost | Changes in proportion to a cost driver (units, hours, miles) | Deducted from lost revenue |
| Fixed cost | Constant over the relevant range and time horizon | Generally not deducted |
| Semi-variable (mixed) cost | Has a fixed floor and a variable component | Split into fixed and variable parts |
| Step cost | Constant within a capacity band, then jumps (added shift, supervisor, line) | Included only if the but-for volume crosses the step |
| Incremental cost | Cost that differs between the but-for and actual worlds | The correct deduction |
| Avoided cost | Cost not incurred in the actual world because of the lost volume | Deducted |
| Avoidable cost | Cost the claimant could reasonably have eliminated after the wrong | Deducted as mitigation |
| Sunk cost | Already incurred before the wrong and not recoverable by any action | Not avoided. Its treatment depends on the damages measure (expectation versus reliance) |
| Committed fixed cost | Long-term obligations (leases, debt service, depreciation) | Usually continues |
| Discretionary fixed cost | Set by periodic management decision (advertising, R&D, training) | May be avoidable depending on facts |
| Opportunity cost | Value of the best alternative use of a constrained resource | Determines whether replacement business is incremental |
| Caused cost | Extra expense the wrong itself created | Added to the loss |

#### Legal and Evidentiary Framework

| Principle | Substance | Examples of Authority |
| --- | --- | --- |
| Expectation measure net of avoided cost | Loss in value plus other loss, less cost or other loss avoided | Restatement (Second) of Contracts §347 |
| Avoidable loss | Damages are not recoverable for loss the injured party could have avoided without undue risk, burden, or humiliation. Reasonable but unsuccessful efforts do not bar recovery, and their cost is recoverable. | Restatement (Second) of Contracts §350 |
| No piling up of damages | A party may not continue performance after clear repudiation merely to increase its recovery | *Rockingham County v. Luten Bridge Co.* (4th Cir. 1929) |
| Seller's profit including overhead | Where the standard measure is inadequate, damages may be the seller's profit "including reasonable overhead" | UCC §2-708(2) |
| Resale and cover | Resale and cover measures credit the substitute transaction | UCC §§2-706, 2-712 |
| Incidental and consequential damages | Incidental damages are recoverable. Consequential damages exclude loss that could reasonably have been prevented by cover or otherwise. | UCC §§2-710, 2-715 |
| Lost-volume seller | A seller with capacity and supply to make both sales is not necessarily made whole by a resale | *Neri v. Retail Marine Corp.* (N.Y. 1972) |
| Incremental income in IP cases | Federal courts have accepted deduction of only incremental costs in patent lost profits | e.g., *Paper Converting Machine Co. v. Magna-Graphics Corp.* (Fed. Cir. 1984) |
| Employment interim earnings | Interim earnings, or amounts earnable with reasonable diligence, reduce back pay | 42 U.S.C. §2000e-5(g)(1) (Title VII) |
| Certainty and reliability | Amount may be approximated, but opinions must rest on sufficient facts and reliable methods | Restatement (Second) of Contracts §352; Fed. R. Evid. 702 (amended effective December 1, 2023); *Daubert* (1993); *Joiner* (1997) |

Whether "reasonable overhead" is added back, deducted, or excluded, who bears the burden on mitigation, and how hindsight evidence is treated all vary by jurisdiction and claim type.

### Cost Behavior Analysis

#### Behavior Patterns

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 380" width="680" role="img" aria-labelledby="cbTitle">
<title id="cbTitle">Cost Behavior: Fixed, Variable, and Step Components (svg_diagram)</title>
<text x="340" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Cost Behavior: Fixed, Variable, and Step Components (svg_diagram)</text>
<rect x="140" y="50" width="240" height="250" fill="#4C78A8" fill-opacity="0.10" />
<text x="260" y="66" text-anchor="middle" font-size="12" fill="currentColor">Relevant range</text>
<line x1="60" y1="300" x2="640" y2="300" stroke="currentColor" stroke-width="1" />
<line x1="60" y1="50" x2="60" y2="300" stroke="currentColor" stroke-width="1" />
<text x="350" y="326" text-anchor="middle" font-size="12" fill="currentColor">Volume (units)</text>
<text x="22" y="175" text-anchor="middle" font-size="12" fill="currentColor" transform="rotate(-90 22 175)">Total cost</text>
<polyline points="60,240 400,240 400,210 640,210" fill="none" stroke="#9E9E9E" stroke-width="2.5" stroke-dasharray="7 4" />
<polyline points="60,240 400,170 400,140 640,91" fill="none" stroke="#E45756" stroke-width="2.5" />
<line x1="500" y1="210" x2="500" y2="123" stroke="currentColor" stroke-width="1" />
<text x="508" y="170" font-size="12" fill="currentColor">Vertical gap =</text>
<text x="508" y="185" font-size="12" fill="currentColor">variable cost</text>
<text x="100" y="262" font-size="12" fill="currentColor">Fixed cost (to capacity limit)</text>
<text x="415" y="228" font-size="12" fill="currentColor">Fixed + step cost</text>
<text x="415" y="108" font-size="12" fill="currentColor">Total cost</text>
<text x="402" y="272" font-size="12" fill="currentColor">Capacity step: added line or shift</text>
<line x1="400" y1="266" x2="400" y2="215" stroke="currentColor" stroke-dasharray="3 3" />
<line x1="30" y1="350" x2="60" y2="350" stroke="#E45756" stroke-width="2.5" />
<text x="68" y="354" font-size="12" fill="currentColor">Total cost</text>
<line x1="160" y1="350" x2="190" y2="350" stroke="#9E9E9E" stroke-width="2.5" stroke-dasharray="7 4" />
<text x="198" y="354" font-size="12" fill="currentColor">Fixed and step cost</text>
<text x="340" y="374" text-anchor="middle" font-size="12" fill="currentColor">Inside a capacity band the total-cost slope is the incremental (variable) cost per unit.</text>
</svg>

| Pattern | Cost Function | Typical Examples | Treatment of Lost Volume |
| --- | --- | --- | --- |
| Variable | $C = vQ$ | Materials, freight, commissions, piece-rate labor | Deduct $v$ per lost unit |
| Fixed | $C = F$ | Rent, insurance, salaried management | Do not deduct within the range |
| Mixed | $C = F + vQ$ | Utilities, maintenance, supervision | Deduct only the variable part |
| Step | $C = F_0 + S\cdot\max\left(0,\lceil (Q-Q_0)/K\rceil\right)$ | Added shift, line, supervisor, warehouse | Deduct if lost volume would cross a step |
| Curvilinear | Marginal cost rises or falls with volume | Overtime premiums, quantity discounts, learning effects | Use marginal cost across the actual volume change |
| Committed vs. discretionary | Depends on management decision | Lease versus advertising budget | Test whether management would have changed it |

#### Drivers, Relevant Range, and Time Horizon

**Cost driver.** Each cost should be tied to the activity that causes it (units produced, machine hours, orders processed, headcount, customers). Using revenue as the only driver can hide real behavior. Freight varies with weight and distance, not dollars of sales.

**Relevant range.** Cost relationships hold over the volume range observed in the data. Using a fitted relationship to extrapolate far outside the observed range is a common source of error. If but-for volume exceeds historical volume, the analysis needs engineering or capacity evidence.

**Time horizon.** Costs that are fixed in the short run often become avoidable over a longer damages period. A long lost-profit period (for example, ten years of a terminated contract) lets management resize facilities, renegotiate leases, and redeploy staff.

| Horizon | Typical Behavior |
| --- | --- |
| Very short (weeks) | Most costs fixed except direct materials and some hourly labor |
| Short to medium (months to 2 years) | Labor, supplies, and some overhead semi-variable. Leases and equipment fixed |
| Long (several years) | Most costs adjustable. Incremental margin approaches the margin at fully allocated cost, as capacity is expanded or reduced |

This is why an incremental margin measured from a one-year dataset may overstate recoverable profit when applied unchanged to a long damages period. The expert should state the horizon and test whether fixed costs would have grown with the but-for volume.

#### Estimation Methods

| Method | Description | Strengths | Limits |
| --- | --- | --- | --- |
| Account analysis | Classify each ledger account as fixed, variable, or mixed using contracts, invoices, and management interviews | Transparent, ties to documents | Subjective, and labor and overhead classifications are contestable |
| High-low | Use the highest- and lowest-volume periods to estimate $v$ and $F$ | Simple, quick screening | Uses two points, and sensitive to outliers |
| Regression | Estimate $C_t = F + vQ_t + \mathbf{Z}_t\boldsymbol{\lambda} + \varepsilon_t$ from historical data | Uses all observations, gives statistical precision | Needs enough data, and misspecification and multicollinearity risks |
| Engineering (industrial) method | Build costs bottom-up from bills of materials, labor standards, and machine rates | Works for new products or out-of-range volume | Standards may differ from actual performance |
| Contribution analysis by product or customer | Compute margin on the specific lost product line or contract | Targets the actual lost volume | Needs product-level cost data |
| Capacity and step analysis | Compare but-for volume with physical, labor, and financial capacity | Identifies when step costs bind | Needs operational evidence |

**High-low formulas.** With high point $(Q_H, C_H)$ and low point $(Q_L, C_L)$:

$$v = \frac{C_H - C_L}{Q_H - Q_L}, \qquad F = C_H - vQ_H$$

**Regression specification.** For a cost series with volume and additional drivers:

$$C_t = F + vQ_t + \mathbf{Z}_t\boldsymbol{\lambda} + \varepsilon_t$$

Diagnostics to run include the following:

- **Fit and precision:** $R^2$, standard error of the regression, and confidence interval on $v$.
- **Timing mismatches:** costs recorded with a lag (accruals, bonuses, maintenance) can distort the relationship, so align periods.
- **Allocated costs:** allocated overhead moves with the allocation base rather than with true behavior and should not be regressed as if it were causal.
- **Structural change:** acquisitions, automation, or contract changes can alter cost structure, and a Chow-type test can check for a break.
- **Residual checks:** autocorrelation, heteroskedasticity, and influential points.

**Log-log cost functions and elasticity.** If $\ln C = a + e\ln Q$, then marginal cost is:

$$\frac{dC}{dQ} = e \cdot \frac{C}{Q}$$

An elasticity $e < 1$ indicates economies of scale, so incremental cost per unit is below average cost. An elasticity $e > 1$ indicates rising marginal cost.

**Learning and scale effects.** Where unit costs fall with cumulative output, the unit cost of the $x$th unit follows $Y_x = a x^{b}$, with $b = \log_2(\text{learning rate})$. For a 90% learning rate, $b = \log_2(0.9) \approx -0.152$. Lost volume in a learning-curve business may also mean lost learning (higher future unit costs), which is an additional causal effect that needs separate support.

```mermaid
flowchart TD
    A["Obtain cost ledger for actual and but-for periods"] --> B["Map each account to a cost driver"]
    B --> C{"Does the cost change with the lost volume?"}
    C -- "Yes, proportionally" --> D["Variable: deduct"]
    C -- "Partly" --> E["Mixed: split fixed and variable using regression or account analysis"]
    C -- "In jumps" --> F{"Would but-for volume cross a capacity step?"}
    F -- "Yes" --> G["Include step cost in the but-for world"]
    F -- "No" --> H["Treat as fixed: do not deduct"]
    C -- "No" --> I{"Avoidable by reasonable management action in the damages period?"}
    I -- "Yes" --> J["Treat as avoidable: deduct or credit as mitigation"]
    I -- "No" --> H
    D --> K["Cross-check against contracts, interviews, and capacity data"]
    E --> K
    G --> K
    H --> K
    J --> K
    K --> L["Compute incremental margin and run sensitivity"]
```

### Incremental Costs and Incremental Margin

**Refresher: incremental margin.** Incremental margin is the share of each lost revenue dollar that would have become profit after deducting only the costs that vary with the lost volume. It is usually higher than the accounting net margin, because fixed costs continue.

$$m^{inc} = 1 - \frac{C(Q^{BF}) - C(Q^{A})}{R^{BF} - R^{A}} = 1 - \frac{\Delta C}{\Delta R}$$

Within a range with no capacity step, this reduces to the contribution margin ratio:

$$m^{inc} = \frac{p - v}{p}$$

#### Treatment of Common Cost Lines

| Cost Line | Usual Treatment | Considerations |
| --- | --- | --- |
| Direct materials | Variable | Check quantity discounts and scrap rates |
| Direct labor | Often semi-variable | Salaried or contract workers may not be laid off, while overtime premiums are variable and can raise marginal cost |
| Sales commissions | Variable | Contract terms determine the rate and clawbacks |
| Freight and packaging | Variable | Driven by weight, distance, or shipments |
| Manufacturing overhead | Mixed | Split utilities, indirect labor, and maintenance |
| Depreciation | Fixed | Becomes incremental only if added equipment is required |
| SG&A | Mostly fixed | Test selling, billing, and customer service costs that scale with volume |
| Marketing | Discretionary | Test whether but-for volume required additional spend |
| Bad debts, warranty | Variable | Scale with sales |
| Interest | Fixed unless the but-for volume needed more working capital or capital investment | See financing, below |

**[Inference]** In practice, most disputes over incremental margin concern semi-fixed labor and overhead, because they sit between clearly variable and clearly fixed costs.

#### Capacity and Financing Checks

But-for volume must be producible with the assets, labor, and financing the claimant had or could reasonably have obtained:

$$Q_t^{BF} \le \text{Capacity}_t \quad \text{(or capacity expansion costs are added to the but-for world)}$$

If but-for volume exceeds capacity, the profit-maximizing feasible option should be modeled. Options include (a) limiting volume to capacity, (b) adding capacity with a step cost, and (c) paying a premium for overtime, outsourcing, or rush services. A claimant that could not have financed expansion may be limited to option (a) or (c). The financing cost of added capital, and the risk of the expanded operation, belong in the but-for world.

#### Overhead and the "Reasonable Overhead" Question

Allocated overhead is a recurring dispute. The defendant may argue that a fully loaded margin should be used because the claimant would have incurred overhead to support the volume. The claimant may argue that fixed overhead continued unchanged and the lost contribution is the correct measure. Practical tests include whether the overhead actually declined in the actual world, whether the but-for volume would have required added support staff or systems, and whether the contract or statute expressly includes overhead in the measure (as UCC §2-708(2) does for the seller's profit). The resolution is a matter of law and fact in the jurisdiction.

#### Price Erosion

When the harm is a lower price on units still sold, no costs are avoided:

$$PE_t = \left(P_t^{BF} - P_t^{A}\right)\cdot Q_t^{A}$$

Where lost volume and price erosion both occur, apply price erosion to actual units and apply the but-for unit margin to the lost units. Applying price erosion to the lost units as well double counts.

#### Costs Caused by the Wrong

Costs the claimant incurred because of the wrong *increase* the loss. These costs must be tied to the wrongful act by documents (invoices, payroll records, change orders) and should be reasonable.

| Category | Examples |
| --- | --- |
| Remediation | Rework, repair, replacement of defective inputs |
| Substitution premium | Higher price for cover purchases or expedited supply |
| Transition | Wind-down, severance, relocation, retraining |
| Investigation and mitigation effort | Customer-recovery marketing, sales effort to replace business |
| Financing | Added borrowing cost caused by lost cash flow (subject to foreseeability) |

Ordinary litigation costs are typically a separate matter governed by fee-shifting rules and are not part of the damages model unless the law provides otherwise.

### Mitigation

#### Concept and Legal Framing

**Mitigation** is the set of actions a claimant takes, or reasonably should take, after the wrongful act to reduce its loss. The doctrine has two sides: loss avoided through reasonable efforts is credited against damages, and the reasonable cost of those efforts is generally recoverable. The claimant is not required to act at undue risk, burden, or humiliation, and the success of the mitigation need not be guaranteed. The standard is reasonableness, judged on the facts. Who must prove failure to mitigate (commonly the defendant) and how much must be shown vary by jurisdiction.

**Distinctions.**

| Concept | Description |
| --- | --- |
| Mitigation | Reasonable steps after the wrong that reduce the loss |
| Collateral source benefits | Payments from third parties (for example, insurance). Many jurisdictions do not reduce damages for these, though subrogation may apply |
| Offsets and credits | Value received from the defendant, settlements, or recoveries |
| Avoided costs | Costs not incurred because volume was lost. These are a deduction from lost revenue and not mitigation |
| Lost-volume status | Whether a replacement sale was incremental or would have occurred anyway |

#### Forms of Mitigation

| Form | Mechanism | Measurement |
| --- | --- | --- |
| Replacement sales | New customers or contracts using freed capacity | Incremental contribution on replacement revenue |
| Resale of goods (seller) | Selling the goods to another buyer | Contract price minus resale price, plus incidental costs, less expenses saved (UCC §2-706) |
| Cover (buyer) | Purchasing substitute goods or services | Cover price minus contract price, plus incidental and consequential damages, less expenses saved (UCC §2-712) |
| Capacity redeployment | Moving staff, equipment, or inventory to other profitable use | Incremental margin of the redeployed use |
| Cost reduction | Laying off staff, cutting discretionary spend, subleasing space | Savings net of implementation costs |
| Re-employment | New job, self-employment, or training | Interim earnings, or amounts earnable with reasonable diligence |
| Temporary operations | Interim workarounds after a disaster or breach | Incremental revenue and extra expense |

#### Quantifying the Mitigation Credit

Only *incremental* profit from replacement activity is credited. Let replacement activity $j$ generate revenue $R_j^{rep}$ and incremental cost $C_j^{rep}$, and let $\theta_j \in [0,1]$ be the share of that activity that the claimant could not have earned in the but-for world:

$$M_t = \sum_j \theta_j \left(R_{j,t}^{rep} - C_{j,t}^{rep}\right)$$

Setting $\theta_j$ requires an economic and operational judgment:

- **Capacity-constrained claimant:** replacement work competes with the lost work for the same scarce capacity. Replacement profit is incremental in the sense that it substitutes for lost profit, so $\theta$ is high.
- **Claimant with idle capacity that could have served both:** replacement business the claimant would have won anyway is not mitigation, and $\theta$ is low.
- **Effort-based mitigation:** where replacement business arose from new sales effort made necessary by the wrong, $\theta$ is high, and the sales effort cost belongs in $K_t$.

```mermaid
flowchart TD
    A["Identify post-wrong replacement activity"] --> B{"Would the claimant have earned it anyway in the but-for world?"}
    B -- "Yes: spare capacity, independent opportunity" --> C["Not mitigation: no credit"]
    B -- "Partly" --> D["Credit only the incremental share"]
    B -- "No: displaced the lost business or needed new effort" --> E["Credit the incremental contribution"]
    D --> F["Deduct incremental costs of the replacement activity"]
    E --> F
    F --> G["Add reasonable mitigation costs to the loss"]
    G --> H{"Was reasonable mitigation available but not taken?"}
    H -- "Yes" --> I["Reduce loss by the hypothetical incremental contribution, if supported (burden commonly on the defendant)"]
    H -- "No" --> J["Net loss after actual mitigation"]
    I --> J
```

#### Failure to Mitigate and Hypothetical Mitigation

A defendant alleging that the claimant failed to mitigate typically must identify what reasonable alternative existed (a specific replacement customer, a market for the goods, a comparable job), show it was available and accessible, and estimate the loss it would have avoided. The quantification mirrors the actual-mitigation calculation, using hypothetical replacement contribution. A forensic accountant evaluating the allegation should consider timing (how quickly could the alternative have been captured), cost and risk of pursuing it, whether it would have conflicted with other opportunities, and whether it is consistent with the claimant's business model.

#### Mitigation Costs and Timing

- Reasonable costs of mitigation efforts, including unsuccessful ones, are generally part of the loss.
- The mitigation window matters. Replacement activity usually ramps up over time, so early-period loss is typically larger than later-period loss.
- Hindsight data (what the claimant actually achieved) is often relevant for evaluating mitigation. The weight given to it varies by jurisdiction and by whether the question concerns what was reasonable at the time.

#### Lost-Volume Sellers

A **lost-volume seller** is one who, after a buyer's breach, resells the item but who would have made both sales had the buyer performed. Because the resale is an additional sale and not a substitute, the resale proceeds do not eliminate the seller's lost profit. The doctrine is commonly applied under tests along these lines:

1. The seller had the capacity and supply to make both sales.
2. The seller would have made both sales.
3. The second sale would have been profitable.

Courts differ in the details of the test and in who bears the burden of showing these elements. The same logic appears in the "incremental share" concept ($\theta$) for replacement business.

### Context-Specific Treatment

| Context | Cost and Mitigation Emphasis |
| --- | --- |
| Breach of supply or sales contract | Incremental margin on lost units, cover or resale credit, incidental costs, foreseeability limits on consequential loss |
| Patent lost profits | Incremental income approach, capacity to meet the lost demand, price erosion on units sold |
| Antitrust (exclusion, lost sales) | Incremental margin, capacity to have served lost demand, damages period tied to the effect of the conduct |
| Business interruption insurance | Policy language governs. Commonly the measure is net income plus continuing normal operating expenses, plus extra expense incurred to resume or reduce the loss. Resumption and mitigation duties are typically policy conditions |
| Construction delay or suspension | Unabsorbed fixed overhead may be claimed, sometimes using the Eichleay formula, with eligibility conditions that depend on the contract and case law |
| Employment | Back pay equals but-for wages and benefits minus interim earnings (and amounts earnable with reasonable diligence). Search efforts and equivalent-position standards are examined |
| Fraud or embezzlement | Direct loss with little cost avoided. Recoveries, restitution, and insurance receipts are handled as offsets or collateral sources depending on jurisdiction |
| Business torts with lasting impairment | Lost-profit stream versus diminution in business value. Mitigation includes the claimant's reasonable rebuilding steps |

**Eichleay-style allocation (illustrative structure).** The formula allocates home-office overhead to a delayed contract by billings, converts it to a daily rate, and multiplies by the days of delay:

$$\text{Allocable overhead} = \frac{\text{Contract billings}}{\text{Total billings (contract period)}} \times \text{Total home-office overhead (contract period)}$$



$$\text{Daily rate} = \frac{\text{Allocable overhead}}{\text{Days of performance}}, \qquad \text{Recovery} = \text{Daily rate} \times \text{Days of delay}$$

Eligibility typically requires standby and an inability to take on other work, and applicability varies by contract type and forum.

### Worked Examples

#### Example 1: Estimating Cost Behavior and the Effect of Average-Cost Margins

**Example**

A manufacturer lost a customer because of a supplier's wrongful conduct. Liability and causation are assumed for the analysis. Monthly output (thousand units) and total cost ($K) for the six pre-dispute months are below. The product sells for $45K per thousand units ($45 per unit). The lost customer represented 4 thousand units per month for 12 months, and but-for volume (about 19 thousand units) remains inside the observed 10 to 20 thousand range.

| Month | Output (thousand units) | Total Cost ($K) |
| --- | --- | --- |
| 1 | 10 | 500 |
| 2 | 12 | 542 |
| 3 | 14 | 575 |
| 4 | 16 | 622 |
| 5 | 18 | 655 |
| 6 | 20 | 700 |

**Calculation**

High-low: $v = (700-500)/(20-10) = 20.0$ and $F = 700 - 20(20) = 300$.

Least squares: mean output is 15 and mean cost is 599. With $S_{xx} = 70$ and $S_{xy} = 1{,}386$:

$$\hat{v} = \frac{1{,}386}{70} = 19.8, \qquad \hat{F} = 599 - 19.8(15) = 302$$

The residual sum of squares is 49.2, giving $R^2 \approx 0.998$ and a standard error of about 3.51 ($K).

- Contribution per unit: $45 - 19.8 = 25.2$ ($ per unit).
- Lost contribution: $25.2 \times 4 \times 12 = 1{,}209.6$ ($K).
- Using average total cost instead: average cost at mean volume is $599/15 \approx 39.93$, so margin is $45 - 39.93 \approx 5.07$ per unit and the loss is $5.07 \times 4 \times 12 \approx 243.2$ ($K).

```python
import numpy as np

q = np.array([10, 12, 14, 16, 18, 20], dtype=float)        # thousand units per month
c = np.array([500, 542, 575, 622, 655, 700], dtype=float)   # total cost, $K per month

hi, lo = q.argmax(), q.argmin()
v_hl = (c[hi] - c[lo]) / (q[hi] - q[lo])
f_hl = c[hi] - v_hl * q[hi]

v, f = np.polyfit(q, c, 1)
resid = c - (f + v * q)
sse = float(resid @ resid)
r2 = 1 - sse / float(((c - c.mean()) ** 2).sum())
se = (sse / (len(q) - 2)) ** 0.5

price, dq, months = 45.0, 4.0, 12
loss_inc = (price - v) * dq * months
avg_cost = c.mean() / q.mean()
loss_avg = (price - avg_cost) * dq * months

print(f"High-low: v = {v_hl:.2f}, F = {f_hl:.1f}")
print(f"Least squares: v = {v:.2f}, F = {f:.1f}, R^2 = {r2:.4f}, std. error = {se:.2f}")
print(f"Incremental-margin loss: {loss_inc:.1f}")
print(f"Average-total-cost loss: {loss_avg:.1f}")
print(f"Understatement: {loss_inc - loss_avg:.1f}")
```

**Output**

```text
High-low: v = 20.00, F = 300.0
Least squares: v = 19.80, F = 302.0, R^2 = 0.9982, std. error = 3.51
Incremental-margin loss: 1209.6
Average-total-cost loss: 243.2
Understatement: 966.4
```

Using average total cost understates the loss by about $966K, because it deducts fixed cost per unit even though that fixed cost (about $302K per month) continued regardless of the lost customer. The conclusion depends on the volume staying within the relevant range and on the fixed cost truly continuing over the 12 months. Six data points are thin, so a real analysis would use more observations, test alternative drivers, and corroborate with account analysis.

#### Example 2: Capacity Limits and Step Costs

**Example**

A manufacturer sells at $50 per unit with variable cost of $30 per unit (contribution $20). Annual capacity on the existing line is 100,000 units, actual sales were 90,000 units, and the wrongful conduct caused 30,000 units of lost sales, so but-for volume is 120,000. Idle capacity covers 10,000 of the lost units. The remaining 20,000 require one of three options:

- **A:** No expansion. Lost sales are limited to the 10,000 units that existing capacity supports.
- **B:** Add a second line at an annual step cost of $250,000 (capacity of 50,000 units).
- **C:** Use overtime or subcontracting at a premium variable cost of $44 per unit.

```python
price, var_cost, premium_var_cost = 50.0, 30.0, 44.0
capacity, actual, lost = 100_000, 90_000, 30_000
step_cost = 250_000

idle = capacity - actual
excess = lost - idle

options = {
    "A: no expansion (capacity-limited)": idle * (price - var_cost),
    "B: add second line": lost * (price - var_cost) - step_cost,
    "C: overtime or subcontract premium": idle * (price - var_cost) + excess * (price - premium_var_cost),
}
naive = lost * (price - var_cost)

for name, value in options.items():
    print(f"{name}: {value:,.0f}")
print(f"Ignoring capacity (naive): {naive:,.0f}")
best = max(options, key=options.get)
print(f"Profit-maximizing feasible option: {best}")
```

**Output**

```text
A: no expansion (capacity-limited): 200,000
B: add second line: 350,000
C: overtime or subcontract premium: 320,000
Ignoring capacity (naive): 600,000
Profit-maximizing feasible option: B: add second line
```

The naive calculation of $600,000 overstates the loss by $250,000 relative to Option B, because it ignores the step cost needed to produce the extra 20,000 units. The profit-maximizing feasible option is B at $350,000. If the claimant could not have financed the second line, a defensible fallback is Option C ($320,000) or A ($200,000). The choice is a causation and feasibility judgment that must be supported by capacity, staffing, and financing evidence.

#### Example 3: Mitigation Credit, Mitigation Costs, and Hypothetical Mitigation

**Example**

A subcontractor's contract with $8.0M of annual revenue had two years remaining when it was wrongfully terminated. Incremental cost on the contract is 62\% of revenue, so contribution is 38\% ($3.04M per year). Replacement activity:

- Year 1: replacement revenue $3.0M, of which $1.2M would have been won anyway because the claimant had spare capacity.
- Year 2: replacement revenue $4.5M, of which $1.5M would have been won anyway.
- Contribution margin on replacement work: 25% (lower prices and rush costs).
- Year 1 costs caused by the wrong (transition and wind-down): $0.20M.
- Year 1 mitigation costs (sales and marketing effort): $0.15M.
- Valuation date at the start of Year 1, year-end cash flows (simplification), discount rate 9%.

Three scenarios are compared:

- **A:** Credit only incremental mitigation (the "anyway" revenue is excluded).
- **B:** Credit all replacement contribution (an overstatement of mitigation).
- **C:** Scenario A plus a defendant's claim that unpursued reasonable mitigation would have earned an additional $0.40M of contribution in Year 2.

```python
r = 0.09
gross = [8.0 * 0.38] * 2          # 3.04 per year
wrong_costs = [0.20, 0.0]
mit_costs = [0.15, 0.0]
rep_rev = [3.0, 4.5]
anyway = [1.2, 1.5]
rep_margin = 0.25

def pv(nets):
    return sum(n / (1 + r) ** t for t, n in enumerate(nets, start=1))

def nets_for(mitigation):
    return [g + w + k - m for g, w, k, m in zip(gross, wrong_costs, mit_costs, mitigation)]

mit_incremental = [(rr - a) * rep_margin for rr, a in zip(rep_rev, anyway)]   # [0.45, 0.75]
mit_all = [rr * rep_margin for rr in rep_rev]                                  # [0.75, 1.125]
mit_hypothetical = [mit_incremental[0], mit_incremental[1] + 0.40]            # extra unmade mitigation

for label, m in [("A incremental mitigation only", mit_incremental),
                 ("B credits all replacement contribution", mit_all),
                 ("C adds hypothetical unmade mitigation", mit_hypothetical)]:
    n = nets_for(m)
    print(f"{label}: nets = {n[0]:.3f}, {n[1]:.3f}; PV = {pv(n):.2f}")
```

**Output**

```text
A incremental mitigation only: nets = 2.940, 2.290; PV = 4.62
B credits all replacement contribution: nets = 2.640, 1.915; PV = 4.03
C adds hypothetical unmade mitigation: nets = 2.940, 1.890; PV = 4.29
```

Crediting all replacement contribution (Scenario B) understates the loss by about $0.59M ($ millions, present value) because it treats business the claimant would have won anyway as mitigation. Scenario C shows how a supported failure-to-mitigate argument would reduce the loss by about $0.34M. Its support (a specific available opportunity, its accessibility, and its margin) is the evidentiary question, and its burden commonly sits with the defendant. The share of replacement revenue that is "anyway" business ($1.2M and $1.5M) is an assumption that needs support from pipeline data, capacity utilization, and customer records.

#### Example 4: Lost-Volume Seller versus Resale Offset

**Example**

A dealer contracted to sell a vehicle for $40,000. Vehicle cost is $33,000 and the sales commission is $1,000 (variable). The buyer repudiated, and the dealer resold the same model for $40,000 to another buyer. The dealer incurred $400 of incidental costs (extra storage and advertising). Assume the dealer has ample supply and capacity to have made both sales.

**Calculation**

- **If the resale is treated as a substitute (no lost-volume status):** contract price minus resale price is $0, so damages equal the incidental costs of $400.
- **If the dealer qualifies as a lost-volume seller:** the dealer would have made both sales, so the lost profit on the breached sale is $40{,}000 - 33{,}000 - 1{,}000 = 6{,}000$. Adding incidental costs gives $6,400.

The commission is deducted because the dealer would have paid commissions on both sales but paid only one in the actual world. Fixed overhead (showroom, salaried staff) is not deducted, consistent with the UCC's reference to profit "including reasonable overhead." Whether the dealer qualifies depends on proving capacity, ability to make both sales, and profitability under the governing jurisdiction's test. The $6,000 difference between the two outcomes is entirely a mitigation and lost-volume determination, not an arithmetic one.

### Validation and Reporting

| Test | Purpose |
| --- | --- |
| Account-analysis cross-check | Reconcile regression-based variable costs with the ledger classification |
| Contract and invoice tie-out | Verify unit costs, commission rates, and freight terms against source documents |
| Operational interviews | Confirm what would have changed with volume (headcount, shifts, equipment, supervision) |
| Capacity reconciliation | Compare but-for volume with plant, labor, and working-capital capacity |
| Actual-world cost check | Compare costs before and after the loss of volume to see which costs actually moved |
| Sensitivity analysis | Vary the incremental margin, step-cost assumptions, mitigation share $\theta$, and damages period |
| Residual diagnostics | Test regression-based cost estimates for autocorrelation, heteroskedasticity, and structural breaks |
| Reasonableness of implied margins | Compare implied incremental margin with peer firms, bid margins, and the claimant's own contract pricing |

**Data sources.** General ledger and subledgers, job-cost and product-cost records, payroll and headcount data, purchasing and vendor contracts, production schedules and capacity reports, bid and pricing files, management interviews, and customer-level sales records.

**Reporting.** In U.S. federal civil cases, Fed. R. Civ. P. 26(a)(2)(B) requires a report with a complete statement of opinions and their basis, the facts or data considered, and exhibits. The report should include an assumption register that lists each cost classification and mitigation judgment, its source, and its effect on the result. It should also state which liability and causation findings are assumed. Confirm the procedural rules and professional standards in force for the engagement, such as AICPA forensic and valuation standards.

### Common Errors

| Error | Consequence | Remedy |
| --- | --- | --- |
| Deducting fully allocated cost or net margin by default | Understated loss | Perform account analysis or regression to isolate incremental cost |
| Treating all overhead as fixed without testing | Overstated loss | Test whether but-for volume would have required added support |
| Extrapolating cost relationships outside the relevant range | Unreliable cost estimate | Use engineering or capacity evidence beyond observed volumes |
| Ignoring capacity limits and step costs | But-for volume the claimant could not have delivered | Run capacity and financing checks, and model the profit-maximizing feasible option |
| Applying a one-year incremental margin to a long damages period | Overstated long-run profit | Test whether fixed costs would have scaled over the horizon |
| Crediting non-incremental replacement business as mitigation | Understated loss | Estimate the incremental share $\theta$ with capacity and pipeline evidence |
| Ignoring mitigation altogether | Overstated loss | Document actual mitigation and reasonable alternatives |
| Omitting mitigation costs and caused costs | Understated loss | Trace and document reasonable costs caused by the wrong |
| Assuming a resale always eliminates loss | Misstated loss for lost-volume sellers | Evaluate lost-volume status under the governing test |
| Applying price erosion to lost units as well as sold units | Double counting | Apply price effect to actual volume and margin effect to lost volume |
| Mixing pre-tax and after-tax elements | Inconsistent measure | State and apply the tax assumption consistently |
| Hypothetical mitigation without specific support | Speculative reduction | Require an identified, available, accessible alternative with quantified margin |

**Conclusion**

Converting lost revenue into a defensible loss depends on three disciplined judgments. Cost behavior analysis determines which costs move with the lost volume, within a stated relevant range and time horizon. Incremental cost analysis applies that result to the but-for world, adding step costs when capacity limits bind and costs caused by the wrong when they exist. Mitigation analysis credits only genuinely incremental replacement profit, adds reasonable mitigation costs, and tests any claim that reasonable mitigation was available but not taken. Each judgment should be supported by documents, operational evidence, and sensitivity analysis, and the report should state the assumptions openly. Jurisdictional differences in overhead treatment, lost-volume doctrine, hindsight, and burden of proof make early coordination with counsel essential.

**Related Topics**

- Lost profits methods, including before-and-after and yardstick
- But-for scenario construction and counterfactual modeling
- Regression and econometric methods for cost estimation
- Capacity analysis and financing feasibility in damages models
- Price erosion and price-volume-mix analysis
- Lost business value versus lost profits
- Discount rate selection and prejudgment interest
- Business interruption and extra expense claims
- Employment damages and interim earnings offsets
- Reasonable royalty and incremental income in IP damages
- Sensitivity, scenario, and Monte Carlo analysis for litigation models
- Admissibility standards for damages experts and expert report preparation