## Lost Profits Methods including Before and After and Yardstick


### Overview

**Lost profits** are the net profits a claimant would have earned had the alleged wrongful conduct not occurred, minus the profits it actually earned (which already reflect any mitigation). The actual side is observed. The but-for side must be estimated, and each lost-profits method is a different way of building that estimate. The two classic approaches are the **before-and-after method** (the claimant's own pre-wrong history is projected forward) and the **yardstick method**, also called the benchmark method (an unaffected comparable firm, market, or index stands in for the claimant's but-for performance). Market-share, regression, difference-in-differences, synthetic control, and bottom-up driver methods supplement or replace them.

**Key Points**

- Lost profits equal but-for profit minus actual profit. The uncertainty lies almost entirely in the but-for estimate.
- Before-and-after assumes the claimant's own past is a reliable guide to its unaffected future. It fails when other factors changed at the same time or the business had no stable history.
- Yardstick assumes the benchmark experienced the same non-wrongful forces as the claimant and was itself unaffected by the wrongful conduct. It fails when the benchmark is not comparable or is contaminated.
- Lost revenue is not lost profit. Only the **incremental margin** (revenue minus the costs the claimant avoided because of the lost volume) is recoverable, not the accounting net margin.
- Price erosion, which is lower price on sales actually made, flows almost entirely to profit because no costs are avoided.
- Triangulating with two or more independent methods, backtesting, and sensitivity analysis are standard practice. A single method with unsupported assumptions is the most common reason lost-profit opinions are challenged.
- Legal standards (certainty, foreseeability, mitigation, treatment of hindsight data, burden of proof) vary by jurisdiction and claim type. Counsel determines governing law, and this material is not legal advice.

### Conceptual Foundation

#### The Lost-Profits Identity

For each period $t$ in the damages period:

$$LP_t = \Pi_t^{BF} - \Pi_t^{A}$$

where $\Pi^{BF}$ is but-for profit and $\Pi^{A}$ is actual profit. Expanded in terms of revenue and incremental cost:

$$LP_t = \left(R_t^{BF} - R_t^{A}\right) - \left(C_t^{BF,inc} - C_t^{A,inc}\right)$$

Here $R$ is revenue and $C^{inc}$ is cost that varies with the volume at issue. Costs that would have been incurred regardless of the wrong (rent, salaried management, most depreciation) are not deducted. Costs the claimant incurred *because of* the wrong (extra freight, rework, replacement sourcing) increase the loss.

**Refresher: but-for scenario.** The but-for scenario is the reconstruction of the claimant's results under the lawful alternative conduct by the defendant. It removes the wrongful act, not the market, the defendant's lawful competition, or unrelated events.

#### Categories of Lost Profits

| Category | Economic Mechanism | Typical Method Emphasis |
| --- | --- | --- |
| Lost sales (volume) | Customers or units lost because of the conduct | Before-and-after, yardstick, market share, customer-level build |
| Price erosion | Lower prices on units that were still sold | Price comparison to pre-wrong or benchmark prices, regression |
| Lost growth | Expansion that did not occur | Yardstick, bottom-up, market share |
| Increased costs | Added expense caused by the conduct | Cost tracing, account analysis |
| Lost opportunity / delayed launch | Profits deferred or foregone | Bottom-up, comparable-launch yardstick |
| Combined effects | Volume loss plus price erosion plus cost increase | Integrated model with interaction effects |

#### Legal and Evidentiary Constraints

| Principle | Substance | Examples of Authority |
| --- | --- | --- |
| Certainty of fact versus amount | The fact of damage must be shown with reasonable certainty. The amount may be a reasonable approximation, especially where the defendant's conduct created the uncertainty. | *Story Parchment Co. v. Paterson Parchment Paper Co.* (1931); *Bigelow v. RKO Radio Pictures* (1946); Restatement (Second) of Contracts §352 |
| Expectation measure | Loss in value, plus other loss, less cost or other loss avoided. | Restatement (Second) of Contracts §347 |
| Foreseeability | Contract damages are limited to losses within the parties' reasonable contemplation. | *Hadley v. Baxendale* (1854); Restatement (Second) of Contracts §351; UCC §2-715 (sales of goods) |
| Avoidable loss | Loss the plaintiff could have avoided with reasonable effort is generally not recoverable. | Restatement (Second) of Contracts §350 |
| Fit with liability theory | A damages model must measure only harm that flows from the theory of liability. | *Comcast Corp. v. Behrend* (2013) |
| Expert reliability | Testimony must rest on sufficient facts or data, reliable methods, and reliable application. In U.S. federal courts the proponent must show this is more likely than not. | Fed. R. Evid. 702 (amended effective December 1, 2023); *Daubert v. Merrell Dow* (1993); *General Electric v. Joiner* (1997); *Kumho Tire v. Carmichael* (1999) |

**New and unproven businesses.** Courts have historically been most skeptical of lost-profit claims for ventures with no operating history. Many jurisdictions now permit recovery where the evidence gives a reasonable basis (comparable ventures, market studies, signed commitments). Before-and-after is usually unavailable in that setting, which makes yardstick and bottom-up approaches the main options, and they receive the heaviest scrutiny. Standards vary by jurisdiction.

### Method Landscape

| Method | But-For Logic | Core Assumption | Best Fit | Main Vulnerability |
| --- | --- | --- | --- | --- |
| Before-and-after | Project the claimant's own pre-wrong performance | Past pattern would have continued absent the wrong | Established business with stable history | Concurrent unrelated changes, growth fade, structural breaks |
| Yardstick (benchmark) | Scale an unaffected comparable's results to the claimant | Comparable faced the same non-wrongful forces and was unaffected | Industry-wide conditions, thin history, new units | Comparability, contamination of benchmark |
| Market share | But-for share times market size | Share would have been stable or followed a stated path | Antitrust, IP, exclusion | Share stability is assumed, not observed |
| Regression / interrupted time series | Estimate effect with conduct indicator and controls | Correct specification, no omitted drivers | Rich data, multiple drivers | Specification risk, omitted variables |
| Difference-in-differences | Treated versus control, before versus after | Parallel trends absent the conduct | Partial impacts (some stores, regions, customers) | Control contamination, diverging trends |
| Synthetic control | Weighted combination of unaffected units | Pre-period fit carries forward | One affected unit, several potential controls | Donor-pool sensitivity |
| Bottom-up driver build | Build volume, price, and cost from specific drivers | Drivers are supportable by documents and data | New products, contract-specific claims | Many assumptions to support |
| Contemporaneous projections | Adjust the claimant's pre-dispute budgets | Plans were reasonable and consistent with track record | Documented, credible plans | Optimism bias, litigation-driven revisions |

```mermaid
flowchart TD
    A["Define lawful alternative conduct and damages period"] --> B{"Stable pre-wrong operating history?"}
    B -- "Yes" --> C{"Unaffected comparable available?"}
    B -- "No: new or changing business" --> D{"Comparable firms or markets available?"}
    C -- "Yes" --> E["Before-and-after plus yardstick: triangulate"]
    C -- "No" --> F["Before-and-after with controls: trend or regression"]
    D -- "Yes" --> G["Yardstick adjusted for life-cycle stage and scale"]
    D -- "No" --> H["Bottom-up driver build with documented evidence"]
    E --> I["Backtest, reasonableness checks, sensitivity"]
    F --> I
    G --> I
    H --> I
    I --> J["Convert to incremental profit, adjust for mitigation, interest, discounting"]
```

### Before-and-After Method

#### Logic and Variants

The method compares the claimant's performance during the period affected by the wrong with its performance before (and sometimes after) that period. The three windows are:

- **Pre-period (baseline):** unaffected history used to learn the claimant's pattern.
- **Impact period:** the damages period, from the first effect of the wrong to the end of its effect.
- **Post-period (recovery):** the time after the effect ends, if observable.

| Variant | Comparison | When Useful |
| --- | --- | --- |
| Before-and-during (trend projection) | Project the pre-period pattern through the impact period | Default form: the wrong is ongoing or recently ended |
| During-and-after (back-cast) | Use post-recovery level to infer the but-for level | Pre-period is thin or contaminated. Relies on hindsight data, and acceptance of hindsight varies by jurisdiction |
| Before-during-after (bracketing) | Interpolate the but-for path between pre-period and post-period levels | Temporary disruption with full recovery |
| Interrupted time series regression | Estimate the level or trend shift with intervention indicators and controls | Enough observations, concurrent drivers to control |

#### Constructing the Projection

**Trend extrapolation.** The compound annual growth rate over a baseline of $T$ years is:

$$g = \left(\frac{Y_T}{Y_0}\right)^{1/T} - 1, \qquad Y_t^{BF} = Y_T\,(1+g)^{t-T}$$

A linear alternative fits $Y_t = \alpha + \beta t + \varepsilon_t$ by ordinary least squares and projects $\hat{Y}_t^{BF} = \hat{\alpha} + \hat{\beta} t$. A linear trend adds a constant absolute amount per period, while compound growth adds a constant percentage. The choice drives the answer and needs a business rationale, not only a better statistical fit.

**Seasonality.** With monthly or quarterly data, a multiplicative decomposition separates trend $T_t$, a seasonal index $S_{m(t)}$ (month or quarter $m$), and noise:

$$Y_t = T_t \cdot S_{m(t)} \cdot \varepsilon_t$$

Comparing an impact-period quarter with a non-comparable pre-period quarter confuses seasonality with harm. Either deseasonalize the series or compare like periods.

**Interrupted time series regression.** A regression uses all observations and an indicator $D_t$ equal to 1 in the impact period:

$$\ln Y_t = \alpha + \beta t + \sum_{m=2}^{12}\theta_m M_{m,t} + \mathbf{X}_t\boldsymbol{\lambda} + \gamma D_t + \varepsilon_t$$

where $M_{m,t}$ are month indicators and $\mathbf{X}_t$ are controls for non-wrongful drivers (market demand, input prices, competitor actions). The effect is $e^{\hat{\gamma}}-1$ in percentage terms. Predicted but-for levels set $D_t=0$, and retransforming from logs to levels requires a bias correction such as Duan's smearing estimator.

**Bracketing interpolation.** If the effect has ended and the claimant returned to its unaffected path, a linear interpolation between the last pre-period level $Y_{t_0}$ and the first recovered level $Y_{t_1}$ gives:

$$Y_t^{BF} = Y_{t_0} + \frac{t-t_0}{t_1-t_0}\left(Y_{t_1}-Y_{t_0}\right)$$

This assumes the post-period level is free of lingering harm and of catch-up effects (pent-up demand, rebuilt inventory).

**Prediction uncertainty.** For a simple linear trend, a prediction interval at $x_0$ is:

$$\hat{y}_0 \pm t_{\alpha/2,\,n-2}\; s\sqrt{1+\frac{1}{n}+\frac{(x_0-\bar{x})^2}{\sum_i (x_i-\bar{x})^2}}$$

This interval captures statistical noise only. It does not capture the risk that the model itself is wrong, such as a structural change in the business.

#### Window and Normalization Choices

| Issue | Guidance |
| --- | --- |
| Contamination | Exclude periods already affected by the wrong or by anticipation of it. |
| Length | Long enough to capture seasonality and, where possible, a business cycle, but not so long that it includes a structurally different business. No universal minimum exists, and data availability often governs. |
| Structural breaks | Identify acquisitions, divestitures, new products, regulation, and accounting changes. Test for breaks and truncate or adjust the window. |
| Nonrecurring items | Normalize one-time events (a large one-off order, a plant outage, insurance recoveries). |
| Frequency | Monthly or quarterly data give more observations and expose seasonality, while annual data hide timing and may not support statistical testing. |
| Consistency | Document why the window was chosen and test alternatives. An unexplained window invites a cherry-picking challenge. |

A **Chow test** checks whether the relationship changed at a candidate break date. With restricted residual sum of squares $RSS_p$ (pooled), subsample residual sums $RSS_1$ and $RSS_2$, $k$ parameters, and $n_1+n_2$ observations:

$$F = \frac{\left(RSS_p - RSS_1 - RSS_2\right)/k}{\left(RSS_1+RSS_2\right)/\left(n_1+n_2-2k\right)}$$

A significant $F$ before the alleged wrong suggests that the baseline is not a single regime.

#### Strengths and Weaknesses

| Strengths | Weaknesses |
| --- | --- |
| Uses the claimant's own data, which tends to be available and auditable | Assumes the past is a reliable guide, so it is vulnerable to anything else that changed |
| Controls for claimant-specific characteristics (customers, cost structure, geography) | Cannot separate the wrong from concurrent industry-wide or macroeconomic shocks without added controls |
| Simple to explain and replicate | Extrapolating peak historical growth is a frequent target of challenge |
| Supports bracketing when recovery is observed | Unusable for new businesses and weak for volatile or short histories |

### Yardstick Method

#### Logic

The yardstick method estimates the claimant's but-for results from the observed results of an **unaffected comparable**: another firm, a group of firms, a different geographic market, the claimant's own unaffected product line or location, or an industry index. The benchmark absorbs market-wide and macroeconomic forces, which is its main advantage over a pure before-and-after projection.

#### Benchmark Types

| Benchmark | Description | Typical Use |
| --- | --- | --- |
| Comparable firm(s) | Companies similar in size, products, customers, and geography | Lost profits for businesses with identifiable peers |
| Industry aggregate or index | Published industry sales, margins, or price indices | Broad conditions and growth rates |
| Unaffected geography | Same business in a market the conduct did not reach | Regional impacts |
| Unaffected units of the claimant | Other stores, plants, or product lines of the same company | Partial impacts (also the basis of difference-in-differences) |
| Franchise or dealer networks | Peer units under the same brand and terms | Franchise and distribution disputes |
| Other time period or market | A market before or after an industry-wide conduct (for example, a cartel period) | Conduct that affected the entire benchmark universe |

#### Comparability and Independence Criteria

A benchmark should satisfy two tests: it is *comparable* to the claimant, and it was *unaffected* by the wrongful conduct.

| Criterion | Questions |
| --- | --- |
| Product and service mix | Do the same products, price tiers, and channels drive revenue? |
| Customers and geography | Similar customer base, regional demand, regulation? |
| Size and scale | Similar scale, or can the difference be adjusted for? |
| Cost structure | Similar fixed-to-variable cost mix, capacity utilization? |
| Life cycle | Similar maturity (startup, growth, mature, declining)? |
| Accounting | Same revenue recognition, capitalization, and fiscal year? |
| Independence | Did the defendant's conduct affect the benchmark too (spillover, industry-wide conspiracy)? |
| Pre-period tracking | Did the benchmark and the claimant move together before the wrong? |

```mermaid
flowchart TD
    A["Candidate pool of comparables"] --> B["Screen: product, customer, geography, size, life cycle"]
    B --> C["Screen: unaffected by the wrongful conduct"]
    C --> D["Pre-period test: correlation, tracking error, growth comparison"]
    D --> E{"Tracks claimant before the wrong?"}
    E -- "No" --> F["Adjust, reweight, or drop candidate"]
    F --> D
    E -- "Yes" --> G["Placebo test on a pseudo-wrong date"]
    G --> H{"Predicts actual without a wrong?"}
    H -- "No" --> F
    H -- "Yes" --> I["Adopt benchmark and run sensitivity"]
```

#### Constructing the But-For Estimate

**Constant-ratio form.** Compute the claimant-to-benchmark ratio over the unaffected pre-period and apply it to the benchmark's impact-period results $B_t$:

$$\rho = \frac{\bar{Y}^{pre}}{\bar{B}^{pre}}, \qquad Y_t^{BF} = \rho\,B_t$$

**Indexed-growth form.** Anchor to the claimant's last unaffected level and apply the benchmark's growth since then:

$$Y_t^{BF} = Y_{t_0}\cdot\frac{B_t}{B_{t_0}}$$

**Regression form.** Estimate the relationship between the claimant and the benchmark in the pre-period, then predict from the benchmark's impact-period values:

$$\ln Y_t = a + b\ln B_t + \mathbf{Z}_t\mathbf{c} + \varepsilon_t \quad (t \in \text{pre-period})$$

This allows a claimant-to-benchmark elasticity $b$ different from 1, which handles a claimant that was growing faster (or slower) than its benchmark.

**Margin yardstick.** When the claimant's own margin in the impact period is contaminated (for example, by predatory pricing against it), the but-for margin may be set from peers: $\Pi_t^{BF} = R_t^{BF}\cdot m^{bench}$. Use incremental, not average, margins when the question is lost volume.

**Multiple benchmarks.** A set of peers can be averaged, medianed, or weighted so the weighted combination tracks the claimant in the pre-period. The weighted version is the basis of the synthetic control method.

#### Adjustments to Benchmarks

- **Scale:** express as ratios, per-store or per-unit values, or growth rates rather than levels.
- **Accounting:** align revenue recognition, capitalization, and fiscal year-ends.
- **Geography:** adjust for price levels, demographics, and regulation.
- **Mix:** reweight segments where product mix differs.
- **Survivorship:** if peers that failed are excluded, the benchmark overstates typical performance.

#### Industry-Wide Conduct

When the wrongful conduct affected the whole industry, a same-market, same-period benchmark is contaminated. Alternatives are a benchmark from another geography or product market, the same market before or after the conduct, or a model with controls. Each alternative introduces its own comparability assumptions that require support.

#### Strengths and Weaknesses

| Strengths | Weaknesses |
| --- | --- |
| Absorbs concurrent market and macroeconomic effects | Benchmark selection is judgmental and attacked as cherry-picked |
| Works with limited or no claimant history (new units, new businesses) | No two businesses are identical, so comparability is always imperfect |
| Allows an independent check on a before-and-after result | Benchmark may be contaminated by the same conduct |
| Can supply margins and cost ratios when claimant data are tainted | Data on private comparables may be sparse or unaudited |

### Complementary Methods

**Market share.** $Y_t^{BF}=s_t^{BF}\cdot M_t$, where $M_t$ is market size and $s_t^{BF}$ the but-for share. Holding share at the pre-wrong level is common. Whether that is conservative depends on whether the claimant was gaining or losing share.

**Difference-in-differences.** The estimator is:

$$\hat{\delta}=\left(\bar{Y}_{T,post}-\bar{Y}_{T,pre}\right)-\left(\bar{Y}_{C,post}-\bar{Y}_{C,pre}\right)$$

where $T$ denotes affected (treated) units and $C$ unaffected (control) units. It assumes the two groups would have moved in parallel absent the conduct. It is effectively a yardstick built on a before-and-after comparison.

**Synthetic control.** $\hat{Y}_{1t}^{BF}=\sum_j w_j Y_{jt}$ with $w_j\ge 0$ and $\sum_j w_j=1$, where weights are chosen so the combination tracks the affected unit in the pre-period.

**Bottom-up driver build.** Decompose into customers, contracts, price, and quantity, and apply a capacity check:

$$R_t^{BF}=\min\left(\text{Demand}_t,\ \text{Capacity}_t\right), \qquad \text{Demand}_t=\sum_k N_{k,t}\,p_{k,t}\,q_{k,t}$$

The capacity term ensures the but-for volume could have been produced with the assets, labor, and financing the claimant had or could reasonably have obtained.

**Contemporaneous projections.** Pre-dispute budgets and plans can support the but-for scenario, but only after testing their historical accuracy. Plans prepared after the dispute arose deserve much less weight.

**Probability-weighted outcomes.** $E[LP]=\sum_k p_k LP_k$ is suitable only when outcomes are discrete and probabilities can be supported by evidence (for example, historical contract renewal rates). Acceptance of expected-value approaches versus a most-likely scenario varies by court.

### From Lost Revenue to Lost Profit

**Refresher: incremental margin.** Incremental margin is the share of each lost revenue dollar that would have become profit after deducting only the costs that vary with the lost volume. It is generally higher than accounting net margin because fixed costs continue regardless.

| Cost Type | Treatment | Examples |
| --- | --- | --- |
| Variable | Deduct in full | Materials, freight, sales commissions, piece-rate labor |
| Fixed | Do not deduct (continues anyway) | Rent, salaried management, most depreciation, insurance |
| Semi-variable | Deduct the variable share | Utilities, overtime-sensitive labor, some overhead |
| Step costs | Deduct only if lost volume would have crossed the step | Added shift, added supervisor, equipment capacity |

Approaches to measure cost behavior: account analysis (classifying ledger accounts with contracts and management interviews), regression of cost on volume, and capacity analysis. The accounting classification of a cost as "COGS" or "SG&A" does not determine whether it varies.

**Price erosion.** When the harm is lower prices on units still sold, no costs are avoided:

$$LP_t^{price}=\left(P_t^{BF}-P_t^{A}\right)\cdot Q_t^{A}$$

**Combined volume and price effects.** Where both occur, price erosion applies to actual volume, and the volume effect applies to the lost units at the but-for unit margin. Do not apply price erosion to the lost units as well, which would double count.

**Capacity and financing.** If the but-for volume would have required additional plant, staff, or working capital, subtract the incremental cost of that investment or limit but-for volume to what existing capacity supports.

**Mitigation.** Actual results already include replacement business. Credit only the *incremental* profit from mitigation, meaning profit that did not use capacity the lost business would have used. Reasonable mitigation costs are generally recoverable. The party bearing the burden on avoidable loss varies by jurisdiction, though it commonly falls on the defendant.

### Time, Interest, and Overlap Adjustments

- **Past losses** are accumulated to the valuation date, typically with prejudgment interest at a rate set by statute, contract, or court practice.
- **Future losses** are discounted to present value at a rate matching the risk of the lost cash flows:

$$PV=\sum_{t=1}^{T}\frac{LP_t}{(1+r)^t}$$

- **Pre-tax versus after-tax:** treatment depends on jurisdiction and on how the award will be taxed. State the assumption explicitly.
- **Permanent impairment:** where the business will never recover, lost profits become a lost-business-value claim. Awarding both lost profits for the same future period and diminution in value double counts the same stream.
- **Duration:** the end of the damages period is an input that needs support (contract expiry, time to rebuild customer base, product life cycle).

### Validation and Reliability Testing

| Test | Purpose |
| --- | --- |
| Backtest (hold-out) | Fit the model on part of the pre-period and predict the remaining pre-period. Compare predictions with actuals. |
| Placebo test | Apply the method at a pseudo-wrong date or to a group that was not affected. A real method should find roughly zero effect. |
| Triangulation | Compare independent methods and explain the gap |
| Implied-value reasonableness | Check implied growth, share, margin, customer count, and capacity utilization against history and industry norms |
| Sensitivity analysis | Vary the baseline window, growth path, benchmark selection, margin, discount rate, and damages end date |
| Residual diagnostics | Check autocorrelation, heteroskedasticity, and influential observations in regression-based approaches |
| Document reconciliation | Tie assumptions to contracts, board materials, customer communications, and testimony |

A common forecast-accuracy metric for backtests is the mean absolute percentage error:

$$MAPE=\frac{1}{n}\sum_{t=1}^{n}\left|\frac{A_t-F_t}{A_t}\right|$$

### Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 390" width="680" role="img" aria-labelledby="lpTitle">
<title id="lpTitle">Before-and-After versus Yardstick But-For Paths (svg_diagram)</title>
<text x="340" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Before-and-After versus Yardstick But-For Paths (svg_diagram)</text>
<rect x="260" y="50" width="200" height="250" fill="#E45756" fill-opacity="0.08" />
<line x1="60" y1="300" x2="640" y2="300" stroke="currentColor" stroke-width="1" />
<line x1="60" y1="50" x2="60" y2="300" stroke="currentColor" stroke-width="1" />
<line x1="260" y1="50" x2="260" y2="300" stroke="currentColor" stroke-dasharray="5 4" />
<line x1="460" y1="50" x2="460" y2="300" stroke="currentColor" stroke-dasharray="5 4" />
<text x="160" y="66" text-anchor="middle" font-size="12" fill="currentColor">Pre-period (baseline)</text>
<text x="360" y="66" text-anchor="middle" font-size="12" fill="currentColor">Impact period</text>
<text x="550" y="66" text-anchor="middle" font-size="12" fill="currentColor">Post-period (recovery)</text>
<text x="350" y="324" text-anchor="middle" font-size="12" fill="currentColor">Time</text>
<text x="22" y="175" text-anchor="middle" font-size="12" fill="currentColor" transform="rotate(-90 22 175)">Revenue</text>
<polyline points="260,204 640,117" fill="none" stroke="#54A24B" stroke-width="2.5" stroke-dasharray="7 4" />
<polyline points="260,204 360,190 460,180 560,172 640,166" fill="none" stroke="#F58518" stroke-width="2.5" stroke-dasharray="7 4" />
<polyline points="60,250 110,240 160,228 210,216 260,204 310,236 360,246 410,248 460,244 510,232 560,218 610,206 640,200" fill="none" stroke="#4C78A8" stroke-width="2.5" />
<text x="470" y="122" font-size="12" fill="currentColor">Before-and-after path</text>
<text x="470" y="156" font-size="12" fill="currentColor">Yardstick path (benchmark growth)</text>
<text x="360" y="268" text-anchor="middle" font-size="12" fill="currentColor">Actual (observed)</text>
<line x1="30" y1="345" x2="60" y2="345" stroke="#4C78A8" stroke-width="2.5" />
<text x="68" y="349" font-size="12" fill="currentColor">Actual</text>
<line x1="140" y1="345" x2="170" y2="345" stroke="#54A24B" stroke-width="2.5" stroke-dasharray="7 4" />
<text x="178" y="349" font-size="12" fill="currentColor">But-for: own trend continues</text>
<line x1="370" y1="345" x2="400" y2="345" stroke="#F58518" stroke-width="2.5" stroke-dasharray="7 4" />
<text x="408" y="349" font-size="12" fill="currentColor">But-for: tracks unaffected benchmark</text>
<text x="340" y="374" text-anchor="middle" font-size="12" fill="currentColor">The gap between the two dashed paths is the method-driven uncertainty to be reconciled.</text>
</svg>

### Worked Examples

#### Example 1: Before-and-After with a Linear Trend

**Example**

A manufacturer alleges that a supplier's wrongful conduct depressed its revenue during 2024 and 2025. Liability and causation are assumed for the analysis. Revenue ($M): 2019 10.0, 2020 10.8, 2021 11.5, 2022 12.5, 2023 13.2. Actual revenue: 2024 11.0 and 2025 11.9. Incremental margin: 35%. Prejudgment interest: 5% annually. Valuation date: December 31, 2025. Flows are assumed to occur at year-end (a simplification).

**Step 1: Fit the baseline trend.** Center the year index at 2021 ($x=-2,\dots,2$). The mean revenue is 11.6, $\sum xy=8.1$, and $\sum x^2=10$, so:

$$\hat{\beta}=\frac{8.1}{10}=0.81,\qquad \hat{y}(x)=11.6+0.81x$$

**Step 2: Project.** The 2024 value ($x=3$) is 14.03 and the 2025 value ($x=4$) is 14.84.

**Step 3: Shortfall.** The revenue shortfall is $14.03-11.0=3.03$ for 2024 and $14.84-11.9=2.94$ for 2025.

**Step 4: Lost profit.** Multiply by the 35% incremental margin to get $1.0605M and $1.0290M.

**Step 5: Interest.** Accumulate the 2024 loss for one year at 5%: $1.0605\times1.05=1.1135$. Add the 2025 loss: $1.1135+1.0290\approx2.14$. Lost profits are about **$2.14M**.

**Statistical uncertainty.** The residual sum of squares is 0.019, so the standard error is $s=\sqrt{0.019/3}\approx0.0796$. The 95% prediction interval for 2024 is $14.03\pm3.182\times0.0796\times\sqrt{2.1}\approx14.03\pm0.37$. This interval reflects only fit noise from five data points. It does not cover the risk that the trend would not have continued.

#### Example 2: Yardstick and Triangulation

**Example**

An industry benchmark composed of unaffected peers had revenue ($M) of 20.0, 21.2, 22.0, 23.5, and 24.4 for 2019 to 2023, followed by 25.0 in 2024 and 25.5 in 2025. The peers were screened for comparability and for independence from the conduct.

**Variant B: indexed growth.** Anchor to the claimant's 2023 revenue and apply the benchmark's growth:

- 2024: $13.2\times25.0/24.4=13.525$, so the shortfall is $13.525-11.0=2.525$.
- 2025: $13.2\times25.5/24.4=13.795$, so the shortfall is $13.795-11.9=1.895$.

Lost profit with interest is $2.525\times0.35\times1.05+1.895\times0.35=0.928+0.663\approx1.59$, or **$1.59M**.

**Variant C: average pre-period ratio.** The claimant-to-benchmark ratios are 0.500, 0.509, 0.523, 0.532, and 0.541, averaging 0.521. This gives but-for revenue of $0.521\times25.0=13.025$ for 2024 and $0.521\times25.5=13.286$ for 2025. Lost profit with interest is about **$1.23M**.

**Reproducible calculation of Examples 1 and 2**

```python
import numpy as np

years_pre = np.array([2019, 2020, 2021, 2022, 2023])
plaintiff_pre = np.array([10.0, 10.8, 11.5, 12.5, 13.2])   # revenue, millions
bench_pre = np.array([20.0, 21.2, 22.0, 23.5, 24.4])        # benchmark revenue, millions
bench_post = {2024: 25.0, 2025: 25.5}
actual_post = {2024: 11.0, 2025: 11.9}
margin, interest, valuation_year = 0.35, 0.05, 2025

def lost_profit(bf_by_year):
    shortfall = {y: bf_by_year[y] - actual_post[y] for y in actual_post}
    total_rev = sum(shortfall.values())
    lp = sum(s * margin * (1 + interest) ** (valuation_year - y)
             for y, s in shortfall.items())
    return total_rev, lp

# A: before-and-after, linear trend on pre-period
slope, intercept = np.polyfit(years_pre, plaintiff_pre, 1)
bf_trend = {y: intercept + slope * y for y in actual_post}

# B: yardstick, indexed to last unaffected actual
bf_index = {y: plaintiff_pre[-1] * bench_post[y] / bench_pre[-1] for y in actual_post}

# C: yardstick, average pre-period ratio
avg_ratio = float(np.mean(plaintiff_pre / bench_pre))
bf_ratio = {y: avg_ratio * bench_post[y] for y in actual_post}

print(f"Pre-period trend slope: {slope:.2f} (millions per year)")
for label, bf in [("A before-and-after (linear trend)", bf_trend),
                  ("B yardstick (indexed to last actual)", bf_index),
                  ("C yardstick (average pre-period ratio)", bf_ratio)]:
    rev, lp = lost_profit(bf)
    print(f"{label}: revenue shortfall={rev:.2f}; lost profit incl. interest={lp:.2f}")
```

**Output**

```text
Pre-period trend slope: 0.81 (millions per year)
A before-and-after (linear trend): revenue shortfall=5.97; lost profit incl. interest=2.14
B yardstick (indexed to last actual): revenue shortfall=4.42; lost profit incl. interest=1.59
C yardstick (average pre-period ratio): revenue shortfall=3.41; lost profit incl. interest=1.23
```

**Interpretation.** The results range from $1.23M to $2.14M (millions), and the gap reflects assumptions rather than arithmetic:

- **Method A** adds about $0.81M of revenue each year, roughly 6\% growth in 2024. The benchmark grew only about 2.5\% in 2024 and 2.0\% in 2025, so Method A may attribute an industry slowdown to the defendant. The $0.55M difference between A and B ($2.14M minus $1.59M) is the effect of that benchmark deceleration.
- **Method B** assumes the claimant grew at the benchmark's rate. Before the wrong, however, the claimant's compound growth was about 7.2% against about 5.1% for the benchmark, so B may understate if that outperformance would have continued.
- **Method C** holds the claimant at its *average* historical ratio, but that ratio was rising throughout the pre-period, so C is the most conservative and the least consistent with the evidence.

A defensible report would explain why the claimant outperformed the benchmark (for example, a documented new customer program), test whether the outperformance persisted, consider a regression-based yardstick that estimates the claimant-to-benchmark elasticity, and present a supported range.

#### Example 3: Incremental Margin Instead of Net Margin

**Example**

A claimant's actual-year revenue is $22.0M and it lost $3.0M of revenue because of the wrong. A cost review gives:

| Cost Line | Amount ($M) | Variable Share (illustrative) | Incremental Cost ($M) |
| --- | --- | --- | --- |
| Materials | 7.00 | 100% | 7.00 |
| Direct labor | 4.00 | 60% | 2.40 |
| Sales commissions | 1.00 | 100% | 1.00 |
| Freight | 0.80 | 100% | 0.80 |
| Manufacturing overhead | 3.00 | 10% | 0.30 |
| SG&A | 3.00 | 5% | 0.15 |
| Depreciation | 1.00 | 0% | 0.00 |
| **Total** | **19.80** |  | **11.65** |

Operating profit is $22.0-19.8=2.2$, a 10% net margin. The variable shares are illustrative and would need support from account analysis or cost regression.

**Calculation**

$$\text{Incremental margin}=1-\frac{11.65}{22.0}=\frac{10.35}{22.0}\approx0.4705$$

- Using incremental margin: $3.0\times0.4705\approx1.41$ ($M).
- Using net margin: $3.0\times0.10=0.30$ ($M).

Applying the accounting net margin would understate the loss by about $1.11M, because fixed costs continue even when volume is lost. If the lost volume would also have required adding a shift (a step cost), part of the $0.30M of fixed overhead would become incremental and the margin would fall.

#### Example 4: Price Erosion Combined with Lost Volume

**Example**

Absent the wrong, the claimant would have sold 520,000 units at $20.00. Actually it sold 500,000 units at $19.00. Variable cost is $11.00 per unit.

**Calculation**

- Price erosion on units actually sold: $(20.00-19.00)\times500{,}000=500{,}000$.
- Lost volume at the but-for unit margin: $(520{,}000-500{,}000)\times(20.00-11.00)=180{,}000$.
- Total lost profit: $680,000.

**Check by totals:** but-for profit is $520{,}000\times9.00=4{,}680{,}000$ and actual profit is $500{,}000\times8.00=4{,}000{,}000$, a difference of $680,000. Applying price erosion to the 20,000 lost units as well would double count $20,000.

### Documentation and Reporting

- **Assumption register:** list each assumption, its source, who owns it (expert, counsel, client), and the sensitivity of the result to it.
- **Data lineage:** record dataset origins, cleaning steps, and exclusions, including comparables considered and rejected.
- **Reproducibility:** retain code, spreadsheets, and version history so another expert can replicate the estimate.
- **Assumed findings:** state which liability and causation findings are assumed and present alternatives where they change the result.
- **Rules and standards:** in U.S. federal civil cases, Fed. R. Civ. P. 26(a)(2)(B) requires a complete statement of opinions and their basis, the facts or data considered, and exhibits. Confirm the procedural rules and professional standards (for example, AICPA forensic and valuation standards) in force for the engagement.

### Common Errors

| Error | Consequence | Remedy |
| --- | --- | --- |
| Extrapolating peak historical growth indefinitely | Overstated loss, exclusion risk | Fade growth toward benchmark or market rates with support |
| Contaminated baseline window | Distorted but-for path | Exclude periods affected by the wrong or by anticipation of it |
| Ignoring concurrent unrelated causes | Unrelated loss attributed to the defendant | Add controls, use a benchmark, or remove unrelated items |
| Cherry-picked benchmark | Credibility attack, possible exclusion | Document the screening, show the full candidate pool, test alternatives |
| Benchmark affected by the same conduct | Biased but-for estimate | Use an unaffected market or period, or a control-based model |
| Using net margin or gross margin by default | Misstated loss | Perform account analysis for incremental cost |
| Skipping the capacity check | But-for volume the claimant could not have delivered | Test capacity, staffing, and financing |
| Counting mitigation that used capacity of the lost business | Understated loss | Credit only incremental mitigation profit |
| Mismatch between discount rate and cash-flow risk | Misstated present value | Align the rate with the but-for cash-flow risk |
| Double counting lost profits and lost business value | Overlapping recovery | Choose one consistent measure or reconcile explicitly |
| Applying price erosion to lost units as well as sold units | Double counting | Apply price effect to actual volume and margin effect to lost volume |
| Single-method reliance | Easy to challenge | Triangulate with independent methods and show sensitivity |

**Conclusion**

Lost-profits methods answer one question: what would the claimant's profits have been under lawful conduct? Before-and-after uses the claimant's own history and is strongest when the business was stable and nothing else changed. The yardstick method borrows an unaffected comparable and is strongest when the claimant's history is thin or when market-wide forces confound the trend. Neither is self-validating. Each rests on assumptions (continuity of the past, comparability and independence of the benchmark) that must be tested through backtests, placebo tests, and sensitivity analysis. A defensible opinion converts lost revenue to profit using incremental margins, credits only genuine mitigation, aligns discounting and interest with risk and the valuation date, avoids double counting, and presents a supported range with the assumptions stated openly.

**Related Topics**

- But-for scenario construction and counterfactual modeling
- Market share and projection-based lost profits methods
- Regression and econometric approaches for damages
- Difference-in-differences and synthetic control methods
- Incremental cost and account analysis
- Mitigation analysis and avoidable consequences
- Discount rate selection and prejudgment interest
- Lost business value versus lost profits
- Price erosion and price-volume-mix analysis
- Forecast reliability and management projection testing
- Sensitivity, scenario, and Monte Carlo analysis
- Admissibility standards for damages experts and expert report preparation