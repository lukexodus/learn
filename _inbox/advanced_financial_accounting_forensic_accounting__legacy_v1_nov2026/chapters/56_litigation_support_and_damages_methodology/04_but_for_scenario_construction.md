## But For Scenario Construction


### Overview

A **but-for scenario** (also called the *but-for world*, *counterfactual*, or *butfor case*) is the reconstruction of the financial position a claimant would have occupied had the alleged wrongful conduct not occurred. In compensatory damages, the loss is the difference between that hypothetical position and what actually happened. The actual outcome is observed. The but-for outcome must be estimated, so the credibility of a damages opinion depends mostly on how well the but-for scenario is built, supported, and tested.

**Key Points**

- Damages are measured as but-for minus actual. The uncertainty sits almost entirely in the but-for side.
- The but-for world removes the *wrongful* act and replaces it with the *lawful alternative* conduct. It does not usually remove the defendant, the market, or unrelated events.
- The scenario must match the plaintiff's liability theory. A model that measures harm from conduct the court has not found wrongful does not fit the case.
- A defensible scenario is anchored in contemporaneous evidence (plans, budgets, historical performance, benchmarks) and tested against alternative explanations.
- No single method is correct in every case. Triangulating with several methods and reporting sensitivity is standard practice.
- Information treatment (what was known or knowable on the breach date versus hindsight data), burdens of proof, and certainty standards vary by jurisdiction and claim type. Counsel determines governing law. This material is not legal advice.

### Conceptual Foundation

#### Core Identity

For each period $t$ in the damages period, the loss on a metric $Y$ (revenue, profit, cash flow, price paid, or value) is:

$$L_t = Y_t^{BF} - Y_t^{A}$$

where $Y_t^{BF}$ is the estimated but-for outcome and $Y_t^{A}$ is the actual outcome. For lost profits, $Y$ is net incremental profit and the actual figure already reflects the plaintiff's mitigation results.

A refined version separates the lost gross benefit from the costs saved by the wrong:

$$\text{Lost Profit}_t = \left(R_t^{BF} - R_t^{A}\right) - \left(C_t^{BF,inc} - C_t^{A,inc}\right)$$

Here $R$ is revenue and $C^{inc}$ is incremental cost, meaning the cost that varies with the lost volume. Costs that would have been incurred anyway are not deducted.

#### Lawful Alternative Conduct

The but-for world is not a world where nothing happened. It is the world in which the defendant acted lawfully. The distinction matters because the lawful alternative often still changes the plaintiff's outcome.

| Claim Type | But-For World (Lawful Alternative) | Common Damages Metric |
| --- | --- | --- |
| Breach of contract | Contract performed according to its terms | Expectation: lost profits, cost to cure |
| Fraudulent inducement | Plaintiff not induced to transact, or transacts at true value | Out-of-pocket loss, rescissory measure |
| Securities fraud | Truthful and timely disclosure | Price inflation per share |
| Antitrust (price fixing, exclusion) | Competitive market conduct | Overcharge, lost profits |
| Patent infringement | No infringing sales, or a negotiated license | Lost profits, reasonable royalty |
| Trade secret misappropriation | No misuse, or independent development on its own timeline | Lost profits, unjust enrichment, head-start value |
| Wrongful termination | Continued employment or a lawful termination at the proper time | Back pay, front pay |
| Insurance business interruption | The insured peril did not occur | Loss of income and extra expense per policy terms |

Example: in an exclusionary-conduct case, the but-for world is not necessarily one where the plaintiff wins every customer. It is one where the defendant competes lawfully, which may mean lower prices and a smaller plaintiff gain than a naive "no defendant" scenario implies.

#### Actual World Adjustments

The actual-world figures should be stated on a basis comparable to the but-for scenario:

- Remove nonrecurring items unrelated to the claim.
- Reflect mitigation actually undertaken and, where relevant, reasonable mitigation that was available.
- Exclude revenue and costs from activities outside the claim's scope.
- Align accounting policies (revenue recognition, capitalization) between actual and but-for figures.

### Legal and Evidentiary Constraints

| Principle | Substance | Source Examples |
| --- | --- | --- |
| Certainty of fact versus amount | The fact of damage must be established with reasonable certainty. The amount may be a reasonable approximation, especially where the defendant's conduct created the uncertainty. | *Story Parchment Co. v. Paterson Parchment Paper Co.* (1931); *Bigelow v. RKO Radio Pictures* (1946); Restatement (Second) of Contracts §352 |
| Expectation measure | Loss in value, plus other loss, minus costs and losses avoided. | Restatement (Second) of Contracts §347 |
| Foreseeability | Contract damages are limited to losses within the parties' reasonable contemplation. | *Hadley v. Baxendale* (1854); Restatement (Second) of Contracts §351 |
| Avoidability | Loss the plaintiff could reasonably have avoided is not recoverable. | Restatement (Second) of Contracts §350 |
| Model fit | A damages model must measure only harm consistent with the plaintiff's theory of liability. | *Comcast Corp. v. Behrend* (2013) |
| Expert reliability | Testimony must rest on sufficient facts, reliable methods, and a reliable application of those methods. | Fed. R. Evid. 702 (as amended effective Dec. 1, 2023); *Daubert v. Merrell Dow* (1993); *Kumho Tire v. Carmichael* (1999) |
| Speculation | Opinions linked to the data only by the expert's assertion may be excluded. | *General Electric Co. v. Joiner* (1997) |

**New and unproven businesses.** Many jurisdictions historically restricted lost-profit recovery for ventures without an operating history. Modern practice generally permits it where the evidence provides a reasonable basis (market studies, comparable startups, signed customer commitments), but scrutiny is highest here and the but-for scenario needs more external support.

**Foresight versus hindsight.** Some courts require the but-for projection to rest on information available when the wrong occurred. Others allow later data to confirm or refine the projection. The treatment varies, so the expert should state which approach is followed and, where uncertain, present the results both ways.

### Construction Workflow

```mermaid
flowchart TD
    A["Define wrongful act and lawful alternative conduct"] --> B["Set damages period and valuation date"]
    B --> C["Choose unit of analysis and metric"]
    C --> D["Select baseline window and gather data"]
    D --> E["Select one or more but-for methods"]
    E --> F["Build but-for projection"]
    F --> G["Control for non-wrongful factors"]
    G --> H["Validate: backtest, reasonableness checks, triangulation"]
    H --> I{"Reliable and consistent with liability theory?"}
    I -- "No" --> E
    I -- "Yes" --> J["Subtract actual, deduct avoided costs, reflect mitigation"]
    J --> K["Run sensitivity and alternative scenarios"]
    K --> L["Document assumptions and report"]
```

#### Step 1: Define the Wrongful Act and the Lawful Alternative

Obtain from counsel a precise statement of the conduct alleged to be wrongful, the date it began and ended, and what the defendant should have done instead. Every later modeling choice depends on this definition. Where the liability theory has alternative versions (for example, different breach dates), build the scenario so that it can be re-run for each.

#### Step 2: Set the Damages Period and Valuation Date

- **Start date:** when the wrongful conduct first affected the plaintiff.
- **End date:** when the effect ceased, when the contract would have expired, or when the plaintiff could have fully recovered. A permanent impairment calls for a valuation of the business or asset rather than a finite period.
- **Valuation date:** the date at which past losses are accumulated and future losses are discounted. Prejudgment interest and discounting conventions follow from this choice. Statute, contract, or court practice may dictate it.

#### Step 3: Choose the Unit of Analysis and Metric

Pick the level at which the effect of the conduct can be observed: company, segment, product line, customer, store, geography, or transaction. Analyzing at too high a level mixes affected and unaffected activity. Analyzing at too low a level may leave too little data. The metric (revenue, units, margin, cash flow, price) should match the damages measure.

#### Step 4: Select the Baseline Window

The baseline (estimation or benchmark window) is the period used to learn how the plaintiff would behave absent the wrong.

| Consideration | Guidance |
| --- | --- |
| Contamination | Exclude periods already affected by the wrong or by anticipation of it. |
| Length | Long enough to capture seasonality and a business cycle where possible, but not so long that it includes structurally different operations. |
| Structural breaks | Identify acquisitions, divestitures, new products, regulatory changes, and accounting changes. Test for breaks (for example, with a Chow-type test) and adjust or truncate the window. |
| Representativeness | Normalize one-time events (a large one-off customer, a plant outage). |
| Consistency | Document why the window was chosen and test sensitivity to alternatives. Unexplained window selection invites a cherry-picking challenge. |

#### Step 5: Select the Method

Each method makes a different identifying assumption. The assumption should be stated and tested.

| Method | But-For Logic | Core Assumption | Typical Use | Main Weakness |
| --- | --- | --- | --- | --- |
| Trend extrapolation (before-and-after) | Project the pre-wrong trend forward | Past trend would have continued | Lost profits with stable history | Ignores concurrent changes, growth fade, mean reversion |
| Yardstick / benchmark | Scale the plaintiff to an unaffected comparable firm, market, or index | The benchmark experienced the same non-wrongful forces | Lost profits, antitrust | Comparability of the benchmark |
| Market share | But-for share times market size | Share would have been stable or followed a stated path | Antitrust, IP, exclusion | Share stability is an assumption |
| Regression | Estimate the relation between the metric and drivers, with a conduct variable | Model is correctly specified, no key omitted variables | Overcharge, discrimination, pricing | Specification and omitted-variable risk |
| Difference-in-differences | Compare affected versus unaffected units, before versus after | Parallel trends absent the conduct | Store, region, or customer-group effects | Control contamination, trend divergence |
| Synthetic control | Weighted combination of unaffected units that matches the plaintiff's pre-period | The pre-period fit carries into the post-period | Single affected unit, few comparators | Sensitive to donor pool selection |
| Bottom-up driver build | Build volume, price, and cost from specific drivers (customers, contracts, pipeline, capacity) | Drivers are supportable by evidence | New products, contract-specific claims, new businesses | Many assumptions to support |
| Contemporaneous projections | Use the plaintiff's pre-dispute budgets and plans, adjusted for reliability | Management plans were reasonable and consistent with track record | Claims with documented plans | Optimism bias, litigation-driven revisions |
| Probability-weighted scenarios | Weight several but-for paths by likelihood | Probabilities are supportable | Uncertain outcomes (a license renewal, a regulatory approval) | Subjective weights |
| Hypothetical negotiation | Estimate the price parties would have agreed | Rational parties, comparable licenses | Reasonable royalty | Comparability of agreements |

### Technique Detail

#### Trend Extrapolation

The compound growth rate from a baseline of $T$ years is:

$$g = \left(\frac{Y_T}{Y_0}\right)^{1/T} - 1$$

and the but-for projection is $Y_t^{BF} = Y_{T}(1+g)^{t-T}$ for $t > T$. Straight-line extrapolation of a historical growth rate is the most common vulnerability. Growth rates often regress toward industry or economy-wide rates over time, businesses reach capacity limits, and S-curve adoption flattens. A more defensible approach lets the growth rate fade toward a long-term benchmark, with support for the fade path.

#### Yardstick and Benchmark

Let $B_t$ be the benchmark metric. Compute the plaintiff-to-benchmark ratio over the unaffected pre-period:

$$\rho = \frac{\bar{Y}^{pre}}{\bar{B}^{pre}}, \qquad Y_t^{BF} = \rho \, B_t$$

The benchmark should be unaffected by the wrongful conduct. Where the conduct was industry-wide (for example, an alleged conspiracy), a benchmark from a different geography, a different time, or a different market is required, and its comparability needs separate support.

#### Market Share

$$Y_t^{BF} = s_t^{BF} \cdot M_t$$

where $M_t$ is the market size and $s_t^{BF}$ is the but-for share. Holding share at its pre-wrong level is a common conservative choice when the plaintiff was gaining share, but whether it is conservative depends on the facts.

#### Regression Approach

A common specification uses a conduct indicator $D_t$ (1 during the wrongful period, 0 otherwise):

$$\ln Y_t = \alpha + \mathbf{X}_t \boldsymbol{\beta} + \gamma D_t + \varepsilon_t$$

where $\mathbf{X}_t$ are control variables (demand shifters, input costs, seasonality, competitor actions). The coefficient $\gamma$ estimates the conduct's effect. The but-for prediction sets $D_t = 0$. Points to observe:

- In a log-linear model, a coefficient $\gamma$ implies a percentage effect of $e^{\gamma}-1$, not $\gamma$ itself.
- Retransforming predictions from log to level introduces bias unless corrected (for example, Duan's smearing estimator).
- Report confidence or prediction intervals for the but-for estimate, not just the point estimate.
- Test robustness: alternative controls, alternative windows, and checks for autocorrelation and heteroskedasticity.

#### Difference-in-Differences

$$\hat{\delta} = \left(\bar{Y}_{T,post} - \bar{Y}_{T,pre}\right) - \left(\bar{Y}_{C,post} - \bar{Y}_{C,pre}\right)$$

The estimator assumes that, absent the conduct, treated and control units would have moved in parallel. Support the assumption with pre-period trend comparisons and placebo tests (applying the same method to a period or group where no effect is expected). The regression form, $Y_{it} = \alpha_i + \lambda_t + \delta\,(Treat_i \times Post_t) + \varepsilon_{it}$, allows controls and clustered standard errors.

#### Synthetic Control

A weighted average of control units approximates the affected unit's but-for path:

$$\hat{Y}_{1t}^{BF} = \sum_{j=2}^{J+1} w_j Y_{jt}, \qquad w_j \ge 0, \quad \sum_j w_j = 1$$

Weights are chosen so the synthetic unit tracks the affected unit closely in the pre-period.

#### Bottom-Up Driver Build

When history is thin, decompose the metric into verifiable drivers:

$$R_t^{BF} = \min\left(\text{Demand}_t,\ \text{Capacity}_t\right), \qquad \text{Demand}_t = \sum_{k} N_{k,t} \cdot p_{k,t} \cdot q_{k,t}$$

where $N$ is customers (or contracts), $p$ price, and $q$ quantity per customer for segment $k$. The $\min$ term enforces a **capacity check**: the but-for volume must be producible by the plaintiff with the assets, labor, and financing it had or could reasonably have obtained.

#### Probability-Weighted Scenarios

$$E[L] = \sum_{k=1}^{K} p_k L_k, \qquad \sum_k p_k = 1$$

Use only where outcomes are discrete and the probabilities can be supported by evidence (for example, historical renewal rates). Arbitrary weights are weak support. Some courts prefer a most-likely scenario, and others accept expected values, so the approach needs counsel's input.

#### Cost Side

Lost revenue becomes lost profit only after deducting costs the plaintiff avoided. Approaches include:

- **Account analysis:** classify ledger accounts as fixed, variable, or semi-variable using contracts, invoices, and management interviews.
- **Regression of cost on volume** to estimate the incremental cost per unit.
- **Step-cost analysis** for costs that jump at capacity thresholds.
- **Capacity analysis** to determine whether but-for volume would have required additional capital or staff, with its financing cost.

#### Time Value

Past but-for shortfalls are carried forward to the valuation date at the applicable interest rate. Future shortfalls are discounted at a rate that reflects the risk of the lost cash flows:

$$PV = \sum_{t=1}^{T} \frac{L_t}{(1+r)^t}$$

A but-for forecast built from optimistic management projections should not be discounted at a low risk-free rate. The cash-flow risk and the discount rate need to be consistent.

### Handling Concurrent Factors

Many losses have multiple causes. **Apportionment** (also called disaggregation) is the separation of a loss into the part attributable to the wrongful conduct and the part attributable to other factors. A but-for scenario that holds non-wrongful factors at their actual values handles most concurrent causes automatically. Where those factors cannot be observed directly, adjust explicitly:

| Concurrent Factor | Treatment |
| --- | --- |
| Market-wide downturn | Use a benchmark or include a market control in the regression |
| Loss of an unrelated customer | Remove that customer's revenue from the shortfall or model it separately |
| Competitor entry | Include in the but-for world if it would have occurred anyway |
| Plaintiff's own management decisions | Reflect in the but-for world where they would have occurred regardless of the wrong |
| Regulatory change | Hold constant at actual values in both worlds, unless the change resulted from the wrong |
| Supply shocks | Model the effect on both actual and but-for worlds |

The burden of proving that part of the loss stems from non-wrongful causes can differ across jurisdictions and claim types.

### Plaintiff Conduct and Mitigation

- Include the revenue and profit from replacement business in the actual world. If replacement activity used capacity that would have been used for the lost business anyway, it is not incremental and should not be credited as mitigation. If it used otherwise idle capacity, it is.
- Evaluate whether reasonable alternative mitigation was available but not pursued. The burden of proof on avoidable losses typically sits with the defendant, though this varies.
- Costs of reasonable mitigation efforts are generally recoverable as part of the loss.

### Validation and Reliability Testing

| Test | Purpose |
| --- | --- |
| Backtest (hold-out) | Fit the model on part of the pre-period and predict the rest. Compare predicted and actual values. |
| Forecast-error metric | Measure fit, for example $MAPE = \frac{1}{n}\sum_{t} \left|\frac{A_t - F_t}{A_t}\right|$ |
| Reasonableness of implied values | Check implied share, growth, margin, customer count, and capacity utilization against history and industry norms |
| Triangulation | Compare results from two or more independent methods and explain gaps |
| Placebo and falsification | Apply the method where no effect should exist |
| Sensitivity analysis | Vary baseline window, growth rate, margin, discount rate, and benchmark. Present the range. |
| Management-forecast track record | Compare past plans with actual outcomes to measure bias |
| Reconciliation to documents | Tie assumptions to contracts, board materials, customer communications, and testimony |

```mermaid
flowchart LR
    S["Method A: trend"] --> T["Compare results"]
    U["Method B: benchmark"] --> T
    V["Method C: market share"] --> T
    T --> W{"Results converge?"}
    W -- "Yes" --> X["Report central estimate and range"]
    W -- "No" --> Y["Investigate drivers of difference and reassess assumptions"]
    Y --> T
```

### Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 360" width="680" role="img" aria-labelledby="bfTitle">
<title id="bfTitle">But-For Versus Actual Performance (svg_diagram)</title>
<text x="340" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">But-For Versus Actual Performance (svg_diagram)</text>
<line x1="60" y1="300" x2="640" y2="300" stroke="currentColor" stroke-width="1" />
<line x1="60" y1="60" x2="60" y2="300" stroke="currentColor" stroke-width="1" />
<text x="350" y="332" text-anchor="middle" font-size="12" fill="currentColor">Time</text>
<text x="22" y="180" text-anchor="middle" font-size="12" fill="currentColor" transform="rotate(-90 22 180)">Revenue</text>
<rect x="60" y="60" width="240" height="240" fill="#4C78A8" fill-opacity="0.08" />
<text x="180" y="78" text-anchor="middle" font-size="12" fill="currentColor">Baseline window</text>
<line x1="300" y1="60" x2="300" y2="300" stroke="currentColor" stroke-dasharray="5 4" />
<text x="300" y="52" text-anchor="middle" font-size="12" fill="currentColor">Wrongful act</text>
<polygon points="300,200 640,120 640,225 540,235 440,240 360,230" fill="#E45756" fill-opacity="0.25" />
<polyline points="60,240 120,228 180,218 240,208 300,200" fill="none" stroke="#4C78A8" stroke-width="2.5" />
<polyline points="300,200 640,120" fill="none" stroke="#54A24B" stroke-width="2.5" stroke-dasharray="7 4" />
<polyline points="300,200 360,230 440,240 540,235 640,225" fill="none" stroke="#E45756" stroke-width="2.5" />
<text x="560" y="104" text-anchor="middle" font-size="12" fill="currentColor">But-for (estimated)</text>
<text x="560" y="254" text-anchor="middle" font-size="12" fill="currentColor">Actual (observed)</text>
<text x="520" y="190" text-anchor="middle" font-size="12" fill="currentColor">Shortfall: gross loss</text>
<text x="520" y="205" text-anchor="middle" font-size="12" fill="currentColor">before cost and mitigation adjustments</text>
<text x="180" y="270" text-anchor="middle" font-size="12" fill="currentColor">Observed pre-period used to estimate the but-for path</text>
</svg>

### Worked Examples

#### Example 1: Lost Profits from a Terminated Distribution Agreement (Triangulation)

**Example**

A distributor's exclusive distribution rights were wrongfully terminated effective January 1, 2025, with three years remaining on the agreement. Liability is assumed for purposes of the analysis. Facts:

- Revenue from the line in 2024: $10.0M, having grown about 10% annually in the preceding years.
- Regional market size in 2024: $100M (plaintiff share 10%). Market growth: 5% per year.
- Incremental (contribution) margin on lost revenue: 40%.
- Mitigation: replacement activity using freed capacity produced net contribution of $1.0M, $1.5M, and $2.0M in 2025 to 2027.
- Plaintiff's documented capacity supports up to $15M of annual revenue.
- Valuation date: December 31, 2024. Discount rate: 10%. Year-end cash flows (simplifying assumption).

**Three but-for revenue paths ($M):**

| Scenario | Assumption | 2025 | 2026 | 2027 |
| --- | --- | --- | --- | --- |
| A | Historical 10% growth continues | 11.000 | 12.100 | 13.310 |
| B | Growth fades: 8%, 6%, 5% toward market growth | 10.800 | 11.448 | 12.020 |
| C | Constant 10% share of a market growing 5% | 10.500 | 11.025 | 11.576 |

All three paths stay below the $15M capacity ceiling, so the capacity check does not bind.

**Calculation for Scenario B:** lost contribution is revenue times 40%, less mitigation.

- 2025: $10.800 \times 0.40 - 1.0 = 3.320$
- 2026: $11.448 \times 0.40 - 1.5 = 3.079$
- 2027: $12.020 \times 0.40 - 2.0 = 2.808$

$$PV_B = \frac{3.320}{1.10} + \frac{3.079}{1.10^{2}} + \frac{2.808}{1.10^{3}} \approx 3.018 + 2.545 + 2.110 = 7.673 \text{ (\$M)}$$

```python
base_rev = 10.0
margin = 0.40
r = 0.10
mitigation = [1.0, 1.5, 2.0]

def growth_path(rates):
    rev, path = base_rev, []
    for g in rates:
        rev *= 1 + g
        path.append(rev)
    return path

market_2024, share, market_growth = 100.0, 0.10, 0.05
scenarios = {
    "A trend (10% growth continues)": growth_path([0.10, 0.10, 0.10]),
    "B fading growth (8%, 6%, 5%)": growth_path([0.08, 0.06, 0.05]),
    "C constant market share (10%)": [market_2024 * (1 + market_growth) ** t * share
                                      for t in (1, 2, 3)],
}

pvs = []
for name, revs in scenarios.items():
    lost = [rv * margin - m for rv, m in zip(revs, mitigation)]
    nominal = sum(lost)
    pv = sum(l / (1 + r) ** t for t, l in enumerate(lost, start=1))
    pvs.append(pv)
    print(f"{name}: nominal={nominal:.2f}, pv={pv:.2f}")

weights = [0.2, 0.5, 0.3]  # illustrative only; real weights need evidentiary support
print(f"Probability-weighted PV (illustrative): {sum(w * p for w, p in zip(weights, pvs)):.2f}")
```

**Output**

```text
A trend (10% growth continues): nominal=10.06, pv=8.35
B fading growth (8%, 6%, 5%): nominal=9.21, pv=7.67
C constant market share (10%): nominal=8.74, pv=7.29
Probability-weighted PV (illustrative): 7.69
```

The three methods give present values between about $7.3M and $8.3M ($M). Scenario A is the most aggressive because it assumes growth does not fade, and Scenario C is the most conservative because it holds share flat even though share had been rising. Scenario B is the middle case, and its growth path would need support from industry data. The spread shows how much the result depends on the growth assumption rather than on arithmetic.

#### Example 2: Difference-in-Differences for a Partial Store Impact

**Example**

A supplier wrongfully withdrew a product line from 20 of a retailer's 60 stores for 26 weeks. The other 40 stores were unaffected. Average weekly sales per store ($ thousands):

| Group | Pre-period | Post-period | Change |
| --- | --- | --- | --- |
| Affected stores (treated) | 50 | 42 | -8 |
| Unaffected stores (control) | 48 | 47 | -1 |

**Calculation**

$$\hat{\delta} = (42 - 50) - (47 - 48) = -8 - (-1) = -7 \text{ (\$K per store-week)}$$

- Store-weeks affected: $20 \times 26 = 520$
- Revenue loss: $7 \times 520 = 3{,}640$ ($K), or $3.64M
- At a 30% incremental margin: $3.64M × 0.30 = $1.092M

A simple before-and-after comparison would attribute the entire $8K weekly decline to the wrong: $8 \times 520 = 4{,}160$ ($K), or $4.16M of revenue and $1.248M of margin. That overstates the loss by $0.52M of revenue ($0.156M of margin) because it ignores the $1K decline that also hit the unaffected stores. The result rests on the parallel-trends assumption, which should be tested with pre-period weekly data, and on the control stores being unaffected (for example, no customers shifting between affected and control stores).

#### Example 3: Regression-Based But-For Price

**Example**

In a price-fixing claim, a purchaser bought $40M of product during the alleged conspiracy period. A log-price regression with controls for input costs, demand, and seasonality, plus a conduct indicator, yields $\hat{\gamma} = 0.0625$ [illustrative value].

**Calculation**

Because the dependent variable is the log of price, actual price equals but-for price multiplied by $e^{\hat{\gamma}}$:

$$\text{Overcharge share of actual spend} = 1 - e^{-\hat{\gamma}} = 1 - e^{-0.0625} \approx 0.0606$$

Overcharge on actual purchases: $40M × 0.0606 ≈ $2.42M.

Applying the coefficient directly as a percentage of actual spend (6.25% × $40M = $2.50M) would overstate the overcharge by about $0.08M, because the coefficient measures the increase over the but-for price, not over the actual price. This overcharge measure covers only the price effect on purchases actually made. A fuller but-for world may also include volume effects and pass-through considerations, which require separate analysis.

### Documentation and Reporting

- **Assumption register:** list each assumption, its source, its owner (expert, counsel, or client), and the sensitivity of the result to it.
- **Data lineage:** record where each dataset came from, how it was cleaned, and what was excluded.
- **Reproducibility:** retain code, model files, and version history so another expert can replicate the but-for estimate.
- **Alternative explanations:** show the alternatives considered and why they were or were not incorporated.
- **Assumption language:** state clearly which liability and causation findings are assumed, and present results under alternative findings where they matter.
- **Reporting rules:** in U.S. federal civil cases, Fed. R. Civ. P. 26(a)(2)(B) requires a complete statement of opinions and their basis, the facts or data considered, and exhibits. Confirm the rules and professional standards (for example, the AICPA forensic and valuation standards) in force for the engagement.

### Common Errors

| Error | Consequence | Remedy |
| --- | --- | --- |
| Extrapolating peak historical growth indefinitely | Overstated losses, exclusion risk | Fade growth toward benchmark rates with support |
| Using a contaminated baseline period | Understates or distorts the but-for path | Exclude periods affected by the wrong or by anticipation of it |
| Ignoring concurrent causes | Attributes unrelated losses to the defendant | Control for or remove non-wrongful factors |
| Removing the defendant entirely instead of modeling lawful conduct | Unrealistic but-for world | Model what the defendant would have done lawfully |
| No capacity or financing check | But-for volume that the plaintiff could not have delivered | Test against capacity, staffing, and funding |
| Failing to deduct avoided costs | Gross rather than net loss | Perform an incremental cost analysis |
| Optimistic management projections taken at face value | Unreliable but-for forecast | Test against track record and external benchmarks |
| Mismatched discount rate and cash-flow risk | Misstated present value | Align the rate with the risk of the but-for cash flows |
| Single-method reliance | Easy to attack | Triangulate with independent methods |
| Model that does not fit the liability theory | Exclusion or rejection | Confirm the theory and elements before modeling |
| Mixing actual and but-for accounting policies | Spurious differences | Normalize policies across both worlds |
| Double counting (lost profits plus lost value of the same stream) | Overlapping recovery | Choose one consistent measure or reconcile |

**Conclusion**

A but-for scenario is a structured argument about what the claimant's financial results would have been under lawful conduct by the defendant. It is built by fixing the liability theory and the lawful alternative, defining the damages period, selecting a baseline free of contamination, choosing methods whose assumptions can be tested, controlling for non-wrongful factors, and validating the result through backtesting, reasonableness checks, and sensitivity analysis. The estimate is stronger when several independent methods converge, when each assumption ties to documents or data, and when the report states clearly which findings of fact and law are assumed. Most challenges to damages opinions attack the but-for scenario rather than the arithmetic, so the assumptions and their support deserve the greatest effort.

**Related Topics**

- Lost profits quantification and incremental cost analysis
- Apportionment and disaggregation of concurrent causes
- Regression and econometric methods for damages estimation
- Difference-in-differences and synthetic control methods
- Event study methodology for price effects
- Discount rate selection and prejudgment interest
- Forecast reliability and management projection testing
- Mitigation analysis and avoidable consequences
- Business valuation as a damages measure
- Reasonable royalty and hypothetical negotiation frameworks
- Sensitivity, scenario, and Monte Carlo analysis for litigation models
- Admissibility standards for damages experts and expert report preparation