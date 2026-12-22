## Seasonal Planning and Markdown Dynamics


### Overview and Scope

Seasonal planning is the discipline of committing inventory, capacity, and capital against demand that is concentrated in a short selling window and has a hard end date. Markdown dynamics describe how permanent price reductions are used to convert the inventory that planning did not sell at full price. In consumer goods, retail, and apparel supply chains the two are one control loop. Planning decisions made 9 to 14 months before the season, which commit capacity at Tier-1 factories, fabric at Tier-2 mills, and fiber at Tier-3, determine how much inventory must later be cleared and how deep the markdowns will be.

Three terms recur throughout and are defined here:

- **Sell-through (ST):** the share of received units sold in a period, $ST_t = \frac{\sum_{\tau \le t} u_\tau}{\sum_{\tau \le t} r_\tau}$, where $u_\tau$ is units sold and $r_\tau$ is units received.
- **Open-to-Buy (OTB):** the remaining purchase budget for a period after existing commitments, usually expressed at retail value.
- **Initial Markup (IMU):** the planned markup on the original ticket price, $IMU = \frac{\text{retail} - \text{cost}}{\text{retail}}$.

**Key Points**

- Seasonal supply chains are **commitment-driven**: most cost and inventory risk is locked in upstream, long before demand signals exist.
- The tier structure matters because **lead time and risk compound up the chain**. Fabric and yarn commitments precede garment POs, so flexibility is cheapest at the point where the product is least differentiated.
- Markdown is not a failure mode in itself. It is the **price of forecast error**, and optimizing it means balancing margin, sell-through, and brand equity against a deadline.
- The best markdown outcome is usually decided in the **buy and allocation stages**, not at the markdown stage.
- Optimal markdown timing is a dynamic problem. More time left raises the value of waiting, and more inventory left lowers the price.

### Seasonality Archetypes

| Archetype | Example | Lead time | Forecast difficulty | Typical markdown exposure | Dominant strategy |
| --- | --- | --- | --- | --- | --- |
| Fashion apparel (trend-driven) | Seasonal dresses, novelty knitwear | Long (6-12 months) | Very high (no history, attribute-driven) | High, with deep end-of-season clearance | Small initial buy, chase capacity, test-and-repeat |
| Seasonal core (weather-driven) | Outerwear, swimwear | Long | High (weather-sensitive) | Medium to high | Commit core colors early, defer fashion colors, weather-triggered reallocation |
| Basics / continuity | T-shirts, socks | Medium | Low | Low | Replenishment, safety stock, carryover |
| Holiday / event CPG | Seasonal confectionery, gift sets | Medium to long | Medium (promotion-driven) | Medium (post-event clearance, buy-backs) | Sell-in/sell-through alignment, post-season returns terms |
| Seasonal beverage / sun care | Summer drinks, sunscreen | Short to medium | Medium (weather) | Medium | Regional weather-driven allocation |
| Perishable-seasonal | Fresh seasonal produce, bakery | Very short | Medium | Near-expiry dynamic markdown | Shelf-life-aware markdown |

Fast-fashion variants (short design-to-shelf loops with frequent drops) compress the cycle and shift weight from forecasting toward in-season response. The test-and-repeat model used by some ultra-fast retailers is often described as starting with very small production batches [Unverified, since details are not publicly confirmed and vary by company].

### The Tiered Supply Structure Behind a Season

A seasonal buy propagates commitments down a multi-tier network. Each tier converts a forecast into a binding commitment, and each commitment has a cancellation window and a liability rule.

| Tier | Role | Typical commitment instrument | Flexibility (qualitative) |
| --- | --- | --- | --- |
| Tier 0 (brand/retailer) | Design, line plan, demand ownership, pricing | Financial plan, buy plan | Highest control over assortment and price |
| Tier 1 | Cut-make-trim assembly, finished goods | Purchase order with ex-factory date | Capacity reserved in advance, and late PO changes are limited |
| Tier 2 | Fabric mills, dye houses, trim, labels | Fabric booking, forecast commitment | Low once greige or dyed fabric is committed |
| Tier 3 | Yarn spinners, fiber processors | Yarn forward commitment | Very low, with long lead times |
| Tier 4 | Raw materials (cotton, polyester feedstock, leather) | Commodity buying, hedges | Market-driven, and exposed to commodity price and crop cycles |

Several architectural features follow from this structure:

- **Decoupling (commit) point:** the stage at which inventory becomes product-specific. Holding undyed greige fabric or generic yarn upstream, and finishing (dyeing, printing, cutting) after early sales signals arrive, moves the decoupling point later and cuts markdown exposure. This is called postponement.
- **Risk allocation by contract:** who owns unused fabric or finished goods after a cancellation depends on the contract, such as fabric liability clauses, cancellation windows, minimum order quantities (MOQs), and agreed reimbursement. Terms vary widely.
- **Order-batching amplification:** seasonal ordering concentrates demand into a few windows, so upstream tiers see lumpier and more volatile orders than end-consumer demand implies. This is a form of the bullwhip effect.
- **Sub-tier visibility:** Tier-2 and Tier-3 commitments are often invisible to the brand unless fabric booking data is shared. Without it, the brand cannot see its own aggregate upstream exposure.

### The Planning Cascade

```mermaid
flowchart TD
    A["Financial plan: sales, margin, inventory"] --> B["Line plan and assortment plan"]
    B --> C["Open-to-buy and buy plan"]
    C --> D["Tier-1 purchase orders"]
    D --> E["Tier-2 fabric and trim booking"]
    E --> F["Tier-3 yarn and fiber commitments"]
    D --> G["Production, QA, inbound logistics"]
    G --> H["DC receipt and hold-back decision"]
    H --> I["Initial allocation to stores and channels"]
    I --> J["In-season tracking: pace to plan"]
    J --> K{"Pace vs plan"}
    K -- "On plan" --> J
    K -- "Ahead" --> L["Chase reorder or reallocate"]
    K -- "Behind" --> M["Markdown decision"]
    L --> J
    M --> N["Markdown ladder: M1, M2, M3"]
    N --> O["Clearance and exit channels"]
    O --> P["Season post-mortem"]
    P --> A
```

### Back-Planning Calendar

The following timeline is illustrative for a Fall/Holiday season landing in stores in September. Actual timings vary by category, sourcing region, shipping mode, and business model.

| Time before floor-set (illustrative) | Activity | Tier involved | Commitment level |
| --- | --- | --- | --- |
| T-14 to T-12 months | Trend review, financial plan, line plan | Tier 0 | None (planning only) |
| T-12 to T-9 months | Design, tech packs, sampling, line review, fabric development | Tier 0, 1, 2 | Low (development costs) |
| T-9 to T-7 months | Fabric/trim booking, capacity reservation | Tier 1, 2 | Medium to high (fabric liability begins) |
| T-7 to T-5 months | PO placement, costing finalized | Tier 1 | High (PO is binding) |
| T-5 to T-3 months | Cutting, sewing, QA | Tier 1 | Sunk |
| T-3 to T-1 months | Ocean/air freight, customs, DC receiving | Logistics | Sunk, with some mode flexibility (air upgrade) |
| T-0 | Floor-set, initial allocation | Tier 0 | n/a |
| In-season (weeks 1-26) | Pace-to-plan, chase reorders (4-8 week quick response where available), markdowns | Tier 0, 1 | Reorders only where flex capacity exists |

### Financial Planning Mathematics

#### Open-to-Buy (OTB)

At retail value, planned purchases for a period balance sales, reductions, and the change in inventory:

$$\text{Planned Purchases} = \text{Planned Sales} + \text{Planned Markdowns} + \text{Planned EOM Inventory} - \text{Planned BOM Inventory}$$



$$OTB = \text{Planned Purchases} - \text{On Order}$$

Here EOM and BOM mean end-of-month and beginning-of-month inventory. Converting to cost uses the IMU: $\text{Cost} = \text{Retail} \times (1 - IMU)$.

**Example**

For one category-month, with all values at retail:

| Item | Value |
| --- | --- |
| Planned sales | $4,000,000 |
| Planned markdowns | $600,000 |
| Planned EOM inventory | $5,000,000 |
| Planned BOM inventory | $4,200,000 |
| On order | $1,500,000 |
| IMU | 60% |

**Output**

- Planned purchases (retail) = 4.0 + 0.6 + 5.0 − 4.2 = $5,400,000
- OTB (retail) = 5.4 − 1.5 = $3,900,000
- OTB (cost) = 3.9 × (1 − 0.60) = $1,560,000

#### Maintained Markup and the Cost of Markdowns

Maintained markup (MMU) is the margin actually realized after reductions. If reductions are a fraction $R$ of net sales:

$$MMU = IMU - R(1 - IMU)$$

With $IMU = 0.60$ and reductions of 25% of net sales, $MMU = 0.60 - 0.25 \times 0.40 = 0.50$. Ten points of margin are lost to reductions, which is why markdown planning is a first-order financial lever.

#### Other Core Metrics

$$GMROI = \frac{\text{Gross Margin (\$)}}{\text{Average Inventory at Cost (\$)}}$$



$$WOS = \frac{\text{On-Hand Units}}{\overline{u}_{4wk}}$$

Here $WOS$ is weeks of supply and $\overline{u}_{4wk}$ is the trailing four-week average weekly unit sales. Forecast quality is tracked with weighted absolute percentage error and bias:

$$WMAPE = \frac{\sum |A_i - F_i|}{\sum A_i}, \qquad Bias = \frac{\sum (F_i - A_i)}{\sum A_i}$$

Positive bias means over-forecasting, which in a seasonal business translates directly into excess inventory and later markdowns.

### Demand Forecasting for Seasonal Products

Seasonal items usually have little or no sales history, so forecasting combines several techniques:

- **Like-item (analog) forecasting:** match new styles to prior styles by attributes (category, silhouette, color family, price tier, fabric) and borrow their sell-through shape.
- **Seasonal and life-cycle profiles:** decompose the forecast into a total-season quantity and a weekly profile (launch ramp, peak, decay). The weekly seasonality index is $S_w = \frac{\bar{y}_w}{\bar{y}}$, the mean sales in week $w$ divided by the overall mean.
- **Hierarchical forecasting and reconciliation:** forecast at category and style-color level, then reconcile to size, store cluster, and channel so that levels sum consistently.
- **Early-sales reforecasting:** early actuals are the most valuable signal. Fisher and Raman (1996, *Operations Research*) showed, in the context of an outerwear manufacturer, that responding to early sales can reduce the cost of demand uncertainty. A simple Gaussian update blends the prior with extrapolated early sales:

$$\hat{\theta} = w \cdot \frac{S_{early}}{f} + (1 - w)\,\mu_0, \qquad w = \frac{\sigma_0^2}{\sigma_0^2 + \sigma_e^2}$$

Here $\mu_0$ and $\sigma_0^2$ describe the prior season-demand estimate, $S_{early}$ is units sold over the early fraction $f$ of the season, and $\sigma_e^2$ is the variance of the extrapolated early-sales estimate. As early data accumulates, $\sigma_e^2$ shrinks and the posterior moves toward observed pace.

- **Censored demand correction:** stock-outs and size breakage hide true demand. Sales during stock-out weeks should be down-weighted or imputed before they enter elasticity or profile estimation.

### Initial Buy Sizing: The Newsvendor Model

For a single-period decision with one buy and a single salvage outcome, the critical ratio determines the service level at which to buy:

$$CR = \frac{C_u}{C_u + C_o}, \qquad C_u = p - c, \quad C_o = c - s$$

Here $p$ is the full price, $c$ the landed cost, and $s$ the salvage value per leftover unit. If demand is $N(\mu, \sigma^2)$, the optimal quantity is:

$$Q^* = \mu + z\sigma, \qquad z = \Phi^{-1}(CR)$$

Expected leftover units are $E[(Q-D)^+] = \sigma\,[z\Phi(z) + \varphi(z)]$.

**Example**

```python
from statistics import NormalDist

p, c, s = 80.0, 32.0, 20.0        # full price, landed cost, salvage value per unit
mu, sigma = 10_000, 2_500         # season demand assumption

cu, co = p - c, c - s
cr = cu / (cu + co)
nd = NormalDist()
z = nd.inv_cdf(cr)
q_star = mu + z * sigma

phi, Phi = nd.pdf(z), nd.cdf(z)
exp_leftover = sigma * (z * Phi + phi)
exp_sales = q_star - exp_leftover
exp_profit = p * exp_sales + s * exp_leftover - c * q_star

print(f"CR={cr:.3f}  z={z:.4f}  Q*={q_star:,.0f}")
print(f"Expected leftover={exp_leftover:,.0f}  expected sales={exp_sales:,.0f}")
print(f"Expected profit={exp_profit:,.0f}")
```

**Output**

Approximate values from the closed-form formulas (run the script to confirm):

- $CR = 0.800$, $z \approx 0.8416$, $Q^* \approx 12{,}104$ units
- Expected leftover ≈ 2,383 units, expected sales ≈ 9,721 units
- Expected profit ≈ $438,000

Buying exactly the mean (10,000 units) under the same assumptions yields roughly $420,000, because underage costs ($48 per unit) exceed overage costs ($12 per unit).

**Limitations:** the salvage value $s$ is treated as a constant. In practice it depends on the markdown path actually taken, which couples the buy decision to the markdown model below.

### Flexible Capacity and Commit Mix

A single buy is rarely optimal when quick-response capacity exists. The standard hedge is to split the buy:

- **Commit early (speculative):** a share of total expected units, concentrated in lower-risk items (core colors, proven styles).
- **Defer (reactive):** the remainder is held as uncommitted fabric capacity, greige fabric, or factory slots, and converted into POs after early sales are observed.

The deferred portion usually carries a higher unit cost (expedite premium, air freight, smaller runs), so the value of flexibility is the reduction in expected markdown and lost sales minus this premium. Illustrative committed shares are high for basics and much lower for trend items, but the right split is business-specific and should be derived from forecast error by category rather than from rules of thumb.

Related levers include late-stage differentiation (piece-dyed or garment-dyed finishing), pre-pack and size-curve optimization at the factory, and holding a portion of received units at the DC as an allocation hold-back for in-season steering.

### In-Season Execution: Allocation, Tracking, and Reallocation

- **Initial allocation:** distribute units to stores and channels using store clusters (volume, climate, demographics), size curves that vary by cluster, and presentation minimums. Size-curve mismatch creates size breakage, where sold-out sizes strand the remaining sizes and drive markdown.
- **Hold-back:** keeping a share of receipts at the DC allows flow to follow demand. The appropriate share varies by category and network design [Inference, since no universal benchmark applies].
- **Pace-to-plan monitoring:** compare actual cumulative sell-through with the planned curve by style, color, and cluster each week.
- **Reallocation:** shift units from slow clusters to fast ones, via inter-store transfer or channel re-pooling, before resorting to markdown. Transfers cost freight and handling, so the decision compares transfer cost with expected markdown savings.

#### SQL: Weekly Sell-Through, Weeks of Supply, and Markdown Triggers

```sql
WITH weekly AS (
    SELECT sf.style_id, sf.fiscal_week, SUM(sf.units_sold) AS units_sold
    FROM sales_fact sf
    WHERE sf.season_code = 'FW26'
    GROUP BY sf.style_id, sf.fiscal_week
),
inv AS (
    SELECT i.style_id, i.fiscal_week,
           SUM(i.on_hand_units)  AS on_hand_units,
           SUM(i.receipt_units)  AS receipt_units
    FROM inventory_snapshot i
    WHERE i.season_code = 'FW26'
    GROUP BY i.style_id, i.fiscal_week
),
joined AS (
    SELECT w.style_id, w.fiscal_week, w.units_sold, v.on_hand_units,
           SUM(w.units_sold)    OVER (PARTITION BY w.style_id ORDER BY w.fiscal_week) AS cum_sold,
           SUM(v.receipt_units) OVER (PARTITION BY w.style_id ORDER BY w.fiscal_week) AS cum_receipts,
           AVG(w.units_sold)    OVER (PARTITION BY w.style_id ORDER BY w.fiscal_week
                                      ROWS BETWEEN 3 PRECEDING AND CURRENT ROW)      AS avg_4wk_units,
           sc.season_end_week - w.fiscal_week AS weeks_remaining
    FROM weekly w
    JOIN inv v ON v.style_id = w.style_id AND v.fiscal_week = w.fiscal_week
    JOIN season_calendar sc ON sc.season_code = 'FW26'
)
SELECT j.style_id, j.fiscal_week,
       j.cum_sold * 1.0 / NULLIF(j.cum_receipts, 0)        AS sell_through,
       p.planned_sell_through,
       j.on_hand_units * 1.0 / NULLIF(j.avg_4wk_units, 0)  AS weeks_of_supply,
       j.weeks_remaining,
       CASE
         WHEN j.on_hand_units * 1.0 / NULLIF(j.avg_4wk_units, 0) > 1.25 * j.weeks_remaining
              AND (p.planned_sell_through - j.cum_sold * 1.0 / NULLIF(j.cum_receipts, 0)) > 0.05
         THEN 'REVIEW_MARKDOWN'
         ELSE 'MONITOR'
       END AS action_flag
FROM joined j
JOIN st_plan_curve p
  ON p.style_id = j.style_id AND p.fiscal_week = j.fiscal_week;
```

Table and column names are illustrative, and the thresholds (1.25 and 5 points) are policy parameters that should be calibrated per category. Sell-through definitions vary (receipts-based versus available-to-sell-based), so align the denominator with the planning system's convention.

### Markdown Dynamics

#### Types of Price Reductions

| Type | Description | Reversible? | Typical purpose |
| --- | --- | --- | --- |
| Permanent markdown | Lowered base price for the rest of the season | No | Align price with demand |
| Promotional discount | Time-boxed offer (event, coupon, tier loyalty) | Yes | Traffic, short-term lift |
| Clearance | Final deep reductions on residual stock | No | Exit inventory by end of season |
| Cadence markdown | Pre-planned ladder of steps | No | Predictable, operationally simple |
| Dynamic / algorithmic | Prices set by model from state (stock, time, pace) | Policy-dependent | Maximize revenue under stock and time constraints |

#### Price Elasticity and the Inventory Shadow Price

A common demand model is constant elasticity:

$$D(p) = D_0\left(\frac{p}{p_0}\right)^{-\varepsilon}$$

where $D_0$ is demand at reference price $p_0$ and $\varepsilon > 0$ is the elasticity. For a seller with unit cost $c$, the profit-maximizing price when $\varepsilon > 1$ is $p^* = \frac{\varepsilon}{\varepsilon - 1}c$. For seasonal inventory the purchase cost is sunk, so the relevant marginal cost is the opportunity value of a unit, the **shadow price** $\mu$ of inventory. This gives the markdown principle:

$$p^*(\mu) = \frac{\varepsilon}{\varepsilon - 1}\,\mu$$

When a unit has a high expected future value (lots of time left, little stock), $\mu$ is high and the price stays high. When time runs short or stock is large, $\mu$ falls toward the salvage value and the optimal price falls with it.

#### Dynamic Programming Formulation

Let $V_t(x, k)$ be the maximum expected revenue from week $t$ with $x$ units on hand and current price-ladder index $k$. The irreversibility of markdowns requires the next price index $k' \ge k$. With weekly demand $D \sim \text{Poisson}(\lambda_t(k'))$:

$$V_t(x, k) = \max_{k' \ge k} \; E\left[\, p_{k'}\min(D, x) + V_{t+1}\big(x - \min(D, x),\, k'\big) \right]$$

with terminal condition $V_T(x, k) = s\,x$, where $s$ is the salvage value. This is a discrete-time analogue of the intensity-control problem of Gallego and van Ryzin (1994, *Management Science*). Smith and Achabal (1998, *Management Science*) addressed clearance pricing across a retail chain.

**Example**

```python
import math

BASE_PRICE = 80.0
SALVAGE    = 20.0
WEEKS      = 12
LADDER     = [1.00, 0.80, 0.60, 0.40]     # price as fraction of original price
EPSILON    = 2.0                          # assumed constant elasticity
BASE_RATE  = 18.0                         # weekly units at full price, seasonality index 1.0
SEASON_IDX = [0.7, 0.9, 1.1, 1.3, 1.3, 1.2, 1.1, 1.0, 0.9, 0.8, 0.7, 0.6]
MAX_INV    = 300

def demand_pmf(lam, x):
    """P(D=d) for d in 0..x-1, plus tail P(D>=x)."""
    pmf, p = [], math.exp(-lam)
    for d in range(x):
        pmf.append(p)
        p *= lam / (d + 1)
    return pmf, max(0.0, 1.0 - sum(pmf))

def solve():
    L = len(LADDER)
    V = [[[0.0] * L for _ in range(MAX_INV + 1)] for _ in range(WEEKS + 1)]
    policy = [[[0] * L for _ in range(MAX_INV + 1)] for _ in range(WEEKS)]
    for x in range(MAX_INV + 1):
        for k in range(L):
            V[WEEKS][x][k] = SALVAGE * x
    for t in range(WEEKS - 1, -1, -1):
        for x in range(MAX_INV + 1):
            for k in range(L):
                if x == 0:
                    policy[t][x][k] = k
                    continue
                best_val, best_k = -1.0, k
                for k2 in range(k, L):            # markdowns only go down
                    price = BASE_PRICE * LADDER[k2]
                    lam = BASE_RATE * SEASON_IDX[t] * LADDER[k2] ** (-EPSILON)
                    pmf, tail = demand_pmf(lam, x)
                    val = sum(pr * (price * d + V[t + 1][x - d][k2])
                              for d, pr in enumerate(pmf))
                    val += tail * (price * x + V[t + 1][0][k2])
                    if val > best_val:
                        best_val, best_k = val, k2
                V[t][x][k] = best_val
                policy[t][x][k] = best_k
    return V, policy

V, policy = solve()
x, k = MAX_INV, 0
print(f"Expected revenue from {x} units: {V[0][x][k]:,.0f}")
for t in range(WEEKS):                            # walk the mean-demand path
    k = policy[t][x][k]
    lam = BASE_RATE * SEASON_IDX[t] * LADDER[k] ** (-EPSILON)
    sold = min(x, round(lam))
    print(f"week {t+1:2d}  price={BASE_PRICE*LADDER[k]:5.1f}  expected_units={sold:3d}  on_hand_before={x}")
    x -= sold
```

The script is illustrative, and exact outputs depend on the assumed parameters. Under the standard assumptions of this model, the optimal price is nonincreasing in remaining inventory and nondecreasing in remaining time. Raising `MAX_INV` relative to full-price demand pulls the first markdown earlier, and lengthening the season delays it.

#### Cadence, Depth, and Timing

A typical cadence ladder takes the original price to a first reduction, a second reduction, and finally clearance. A representative ladder is 25-30% off, then 40-50%, then 60-70%, though real ladders vary by category, brand positioning, and channel. Key trade-offs:

- **Early and shallow versus late and deep:** earlier reductions have more selling days left to generate volume, so a shallower cut may suffice. Late cuts must be deeper to produce the same unit lift because the remaining demand window is shorter [Inference, consistent with the DP structure above but dependent on the actual demand profile].
- **Step size and spacing:** frequent small steps are operationally costly (re-ticketing, price-file pushes, customer confusion), while rare large steps lose resolution. Cadence is usually weekly or biweekly with a fixed price-change window.
- **Price-point architecture:** prices typically snap to a defined set of price endings, which constrains the ladder.

#### Behavioral Dynamics

- **Strategic customers:** shoppers who learn that markdowns follow a predictable schedule wait for them, lowering full-price sell-through (see Su, 2007, *Management Science*, on intertemporal pricing with strategic customers).
- **Reference price effects:** repeated discounting lowers the price consumers consider normal, which weakens future full-price demand.
- **Cannibalization and halo:** discounting one style can pull demand from related full-price styles or, in some cases, lift attached sales.
- **Channel conflict:** e-commerce price visibility forces cross-channel consistency, and uncoordinated markdowns shift volume between channels.

#### Elasticity Estimation Pitfalls

- **Endogeneity:** prices are set in response to inventory and pace, so naive regressions confound price effects with demand shocks.
- **Promotion confounding:** coupons, email blasts, and merchandising changes coincide with price cuts.
- **Censoring:** stock-outs and size breakage truncate observed sales.
- **Cross-effects:** substitution among items is hard to separate without hierarchical or choice-based models.

A minimal log-log estimate, adequate only as a starting point:

```python
import numpy as np

# Replace with real data, with stock-out weeks removed
price_idx  = np.array([...])   # price as fraction of original
season_idx = np.array([...])   # weekly seasonality index
units      = np.array([...])   # observed units

y = np.log(units / season_idx)
x = np.log(price_idx)
slope, intercept = np.polyfit(x, y, 1)
epsilon_hat = -slope
```

Price-ladder experiments (randomized or staggered across store clusters) are the most reliable way to obtain unbiased elasticities, though they carry revenue risk.

#### Markdown Policy Guardrails

Optimization output is usually constrained by business rules, expressed as configuration:

```yaml
markdown_policy:
  season: FW26
  review_cadence: weekly
  eligibility:
    min_weeks_on_floor: 4
    exclude_classes: [core_basics, new_arrivals_under_6_weeks]
  triggers:
    wos_vs_remaining_weeks_ratio: 1.25
    sell_through_gap_pts: 5
  ladder:
    - step: M1
      depth_from_original: 0.25
      earliest_week: 8
    - step: M2
      depth_from_original: 0.40
      min_weeks_since_prior: 3
    - step: M3
      depth_from_original: 0.60
      min_weeks_since_prior: 3
  guardrails:
    max_single_step_increase_pts: 20
    min_price_floor_pct_of_cost: 100      # illustrative; set per category and brand policy
    price_endings: [".00", ".99"]
  compliance:
    prior_price_lookback_days: 30         # per local pricing-reference rules
```

All values are illustrative and must be set per category, brand, and jurisdiction.

#### Pricing Compliance Considerations

Markdown communication is regulated. In the EU, the Omnibus Directive (2019/2161) amended the Price Indication Directive so that an announced price reduction must reference the lowest price applied in the preceding 30 days, with Member State options for perishables and progressive reductions. In the US, the FTC Guides Against Deceptive Pricing (16 CFR Part 233) address "former price" comparisons, and state laws add further requirements. This is general information rather than legal advice, so confirm requirements with counsel for each market.

### Upstream Propagation of Markdown Risk

Markdown cost does not stay with the retailer in many commercial structures:

- **Vendor markdown allowances / margin support:** in some wholesale relationships (for example, brands selling to department stores), the vendor funds part of the retailer's markdown to protect the retailer's margin.
- **Chargebacks and returns:** unsold goods may be returned or charged back under agreed terms.
- **Cancellation and fabric liability:** when a brand reduces or cancels a PO, Tier-1 factories may claim reimbursement for committed fabric and trims, and Tier-2 mills may claim for yarn already bought.
- **Capacity risk transfer:** unused reserved capacity can carry penalties or loss of preferential allocation next season.
- **CPG equivalents:** buy-back agreements, unsaleable allowances, and trade promotion funding for post-season clearance.

Design patterns that reduce this propagation include shared forecasts with sub-tier visibility, vendor-managed inventory or consignment for selected items, postponement of fabric finishing, formal flexibility bands in supplier contracts (for example, a percentage of volume adjustable within a defined window), and joint markdown planning.

### Architecture: Systems and Data Flow

#### Markdown Lifecycle

```mermaid
stateDiagram-v2
    [*] --> FullPrice
    FullPrice --> Review: WOS or sell-through trigger
    Review --> FullPrice: Back on plan
    Review --> Markdown1: Approved first reduction
    Markdown1 --> Markdown2: Pace still behind
    Markdown2 --> Clearance: Pace still behind
    FullPrice --> SoldOut: Inventory depleted
    Markdown1 --> SoldOut: Inventory depleted
    Markdown2 --> SoldOut: Inventory depleted
    Clearance --> Exit: Season end or residual stock
    Clearance --> SoldOut: Inventory depleted
    Exit --> [*]
    SoldOut --> [*]
```

#### System Landscape

| Capability | Typical system | Key inputs | Key outputs |
| --- | --- | --- | --- |
| Product lifecycle management (PLM) | PLM platform | Designs, BOMs, tech packs | Style attributes, cost sheets |
| Merchandise financial planning | Planning suite | Strategy, history | Sales, margin, OTB by period |
| Assortment and line planning | Planning suite | Attributes, space, price tiers | Style-color counts, price architecture |
| Demand forecasting | Forecasting engine | Sales history, attributes, weather, events | Style/location/week forecasts |
| Supplier collaboration | Procurement/ERP, portal | POs, fabric bookings | Commitments, ex-factory dates |
| Allocation and replenishment | Allocation engine | Forecast, size curves, store clusters | Distribution plan, hold-back |
| Pricing and markdown optimization | Pricing engine | Elasticity, stock, pace, rules | Recommended price changes |
| Order and inventory management | OMS, WMS | Orders, stock positions | Fulfillment, inventory snapshots |
| Execution | POS, e-commerce, ticketing | Price files | Live price, signage |

#### Core Data Entities

- **Product:** style, color, size, season, category, attributes.
- **Location and calendar:** store, DC, channel, fiscal week.
- **Supplier network:** supplier ID, tier, parent supplier, country, capacity.
- **Commitment:** PO lines, fabric bookings, ex-factory dates, status.
- **Facts:** weekly sales, inventory snapshots (on-hand, in-transit, on-order), price events with reason codes.
- **Plan:** sell-through curves, OTB, markdown budget.

Data flows are mostly batch (nightly), with an increasingly event-driven layer for inventory, price, and order events. System behavior, latency, and price-push windows vary by implementation.

### KPIs and Governance

| KPI | Definition | Use |
| --- | --- | --- |
| Full-price sell-through | Units sold at original price ÷ receipts | Buy accuracy and demand quality |
| Markdown rate | Markdown dollars ÷ net sales | Cost of forecast error |
| Maintained markup | $MMU = IMU - R(1 - IMU)$ | Realized margin |
| Season-end residual | Units on hand at season end ÷ receipts | Final overbuy measure |
| Aged inventory | Share of inventory older than a defined age | Risk concentration |
| WMAPE and bias | See formulas above | Forecast quality by level |
| GMROI | Gross margin ÷ average inventory at cost | Capital productivity |
| Reaction time | Weeks from trigger to price or allocation change | In-season agility |
| Supplier flex utilization | Reorder volume delivered ÷ flex capacity reserved | Value of upstream flexibility |

Governance typically combines a weekly trading meeting (pace review, reallocations, markdown approvals), an integrated business planning cycle that links sales, merchandising, sourcing, and finance, and stage gates at line plan, fabric commitment, PO placement, and first markdown.

### Worked End-to-End Scenario

**Example**

A seasonal jacket style has 12,000 units received for a 26-week season, with original price $80. At week 6:

- Planned cumulative sell-through is 30%, but actual is 22%, which is 2,640 units sold.
- On-hand is 9,360 units (ignoring in-transit).
- Trailing four-week average sales are 330 units per week.
- Weeks remaining are 20, and assumed elasticity is $\varepsilon = 2.0$.

Calculations:

1. $WOS = 9{,}360 / 330 \approx 28.4$ weeks, which exceeds $1.25 \times 20 = 25$, so the style is flagged for markdown review.
2. At the current rate, 20 weeks × 330 = 6,600 more units sell, leaving 2,760 units at season end.
3. To sell everything, the weekly rate must rise to 9,360 ÷ 20 = 468 units, a 41.8% lift. Under constant elasticity, $(p/p_0)^{-2} = 1.418$, so $p/p_0 = 1.418^{-0.5} \approx 0.84$.

**Output**

| Option | Revenue estimate |
| --- | --- |
| Do nothing: 6,600 units at $80 plus 2,760 units at $20 salvage | $583,200 |
| Uniform 16% markdown now (price ≈ $67.20): 9,360 units | ≈ $628,990 |

The earlier markdown yields roughly $45,800 more revenue in this simplified model. Because the purchase cost is sunk, the revenue difference is also the margin difference.

**Caveats:** the elasticity is assumed, demand is treated as stationary across the remaining weeks, and cannibalization and reference-price effects are ignored. Real demand typically decays late in a season, so the required depth is likely larger than 16% [Inference]. A cadence ladder (for example, a first step now and a second later) can approximate this outcome with less brand risk.

### Common Failure Modes

- **Markdown as the first lever:** discounting before attempting reallocation or targeted promotion destroys margin that transfers could preserve.
- **Overcommitting upstream:** locking most of the buy at fabric booking removes the ability to respond to early sales.
- **Late first markdown:** waiting until the final weeks forces deep clearance cuts.
- **Predictable cadence:** fixed, visible markdown calendars train customers to wait.
- **Size-curve mismatch:** stranded sizes depress sell-through even when the style itself performs.
- **Ignoring sub-tier exposure:** unseen Tier-2 and Tier-3 commitments surface as liability claims after cancellations.
- **Optimizing markdowns in isolation:** treating salvage value as fixed hides the link between buy size and clearance depth.
- **Uncorrected censored demand:** training forecasts and elasticity models on stock-out-affected sales underestimates demand.

### Sustainability and Regulatory Context

Unsold inventory carries environmental and legal consequences. The EU Ecodesign for Sustainable Products Regulation (Regulation (EU) 2024/1781) includes a prohibition on destroying unsold apparel, clothing accessories, and footwear, along with disclosure obligations for discarded unsold consumer products, with application dates differing by company size [Unverified: confirm exact dates and implementing acts]. France's anti-waste law restricts destruction of unsold non-food goods. These rules strengthen the case for lower-overage buying, flexible capacity, and structured exit channels.

A typical residual-disposition hierarchy runs from higher to lower recovery: transfer to outlet or other regions, off-price and liquidation channels, resale or rework, donation and recycling, and carryover of non-trend items to the next season. Carryover has a holding cost and depends on the item not being trend-dependent.

**Conclusion**

Seasonal planning and markdown management form a single optimization loop spanning a multi-tier supply network. Upstream commitments set the size of the markdown problem, and in-season pace tracking, reallocation, and structured markdown ladders determine how much margin is recovered. The most effective architectures combine early-sales reforecasting, deferred commitment through postponement and quick-response capacity, constraint-aware markdown optimization, and shared visibility across supplier tiers.

**Related Topics**

- Open-to-Buy mechanics and multi-period merchandise financial planning
- Quick-response sourcing and flexible capacity contracts
- Postponement and late-stage customization strategies
- Size-curve and pack optimization
- Assortment optimization and attribute-based forecasting
- Hierarchical forecasting and reconciliation
- Price elasticity estimation and experimentation design
- Omnichannel allocation and ship-from-store fulfillment
- Vendor markdown allowances, chargebacks, and fabric liability terms
- Sub-tier supplier visibility and traceability
- Perishable-goods dynamic markdown and shelf-life pricing
- Returns, liquidation, and circular retail models
- Integrated business planning and stage-gate governance