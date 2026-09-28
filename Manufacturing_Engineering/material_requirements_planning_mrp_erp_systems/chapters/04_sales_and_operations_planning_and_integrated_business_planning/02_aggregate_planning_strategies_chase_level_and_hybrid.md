## Aggregate Planning Strategies: Chase, Level, and Hybrid


### Definition and Purpose

Aggregate planning is the process of determining the optimal levels of production, workforce, and inventory over a medium-term planning horizon (typically 3 to 18 months) to meet forecasted aggregate demand at the lowest total cost, while operating within capacity constraints. It is termed "aggregate" because planning occurs at the level of product families or overall production volume (e.g., total units, labor hours) rather than individual SKUs, deferring detailed item-level scheduling to the subsequent Master Production Schedule (MPS) stage. Aggregate planning strategies represent the fundamental policy choices an organization makes regarding how it will absorb demand variability — primarily through adjusting the workforce/production rate, allowing inventory to fluctuate, or some combination of the two.

### The Core Trade-off: Demand Variability Absorption

**Key Points**

Aggregate demand for most products and services varies over the planning horizon due to seasonality, trend, or other cyclical factors. An organization has three fundamental "levers" available to reconcile this variable demand with production capacity:

1. **Vary the workforce/production rate** to match demand period by period (hiring/layoffs, overtime/undertime).
2. **Vary inventory levels** by producing at a constant rate and allowing inventory to build during low-demand periods and deplete during high-demand periods.
3. **Vary demand itself** through pricing, promotions, or backordering, shifting demand toward periods of available capacity rather than adjusting supply-side factors.

The three named aggregate planning strategies — Chase, Level, and Hybrid — represent different combinations and emphases across these levers.

### Chase Strategy

**Key Points**

- The Chase strategy matches the production rate as closely as possible to the demand forecast in each period, meaning production output is deliberately varied period-to-period to "chase" the demand curve.
- The primary mechanism for varying production output is adjusting workforce levels (hiring during demand upswings, layoffs during downswings) and/or extensively using overtime and undertime (short-time work).
- **Advantage**: Inventory levels remain low and relatively stable throughout the planning horizon, minimizing inventory holding costs and the risk of obsolescence.
- **Disadvantages**:
  - High costs associated with hiring, training, and layoffs (severance, unemployment insurance implications, recruitment/training costs for new hires).
  - Workforce morale and productivity impacts from repeated hiring/layoff cycles, which can also damage employer reputation and complicate future recruitment.
  - Overtime premiums add direct labor cost during high-demand periods.
  - May not be feasible where skilled labor requires significant training lead time, making rapid workforce scaling impractical regardless of cost.

**Example**

| Month | Forecasted Demand (units) | Workforce Required | Action |
| --- | --- | --- | --- |
| 1 | 1,000 | 20 workers | Baseline |
| 2 | 1,400 | 28 workers | Hire 8 workers |
| 3 | 800 | 16 workers | Lay off 12 workers |
| 4 | 1,200 | 24 workers | Hire 8 workers |

Under a pure Chase strategy, the workforce is adjusted essentially every period to match the corresponding month's demand, producing exactly (or very close to) the forecasted quantity each period with minimal carried inventory.

### Level Strategy

**Key Points**

- The Level strategy maintains a constant production rate (and correspondingly, a stable workforce) across the entire planning horizon, regardless of period-to-period demand fluctuation.
- Demand variability is absorbed primarily through inventory: producing above demand during low-demand periods builds inventory, which is then drawn down during high-demand periods when production remains flat but below current demand.
- **Advantage**: Stable workforce avoids the hiring/layoff costs and morale/productivity disruptions associated with the Chase strategy; consistent production rate can support more efficient, predictable operations and better utilization of fixed capacity.
- **Disadvantages**:
  - Higher inventory carrying costs, since substantial inventory must be built and held during low-demand periods.
  - Risk of inventory obsolescence, particularly for perishable goods, fashion/seasonal items, or products subject to rapid technological change.
  - Requires sufficient warehouse/storage capacity to hold the peak accumulated inventory.
  - If demand exceeds the constant production rate for extended periods and inventory is depleted, backorders or lost sales may result unless the constant rate is set conservatively high (which then increases average excess inventory in low-demand periods).

**Example** (same demand pattern, Level strategy):

| Month | Forecasted Demand | Constant Production Rate | Ending Inventory |
| --- | --- | --- | --- |
| 1 | 1,000 | 1,100 | 100 |
| 2 | 1,400 | 1,100 | -200 (drawn from prior inventory, net 0 minimum if buffered) |
| 3 | 800 | 1,100 | 300 |
| 4 | 1,200 | 1,100 | 200 |

The constant rate (1,100 units/month in this illustration) is set based on average demand over the horizon, with inventory absorbing the period-to-period variation around that average — requiring an appropriate starting/buffer inventory to avoid stockouts during the higher-demand months.

### Hybrid (Mixed) Strategy

**Key Points**

- A Hybrid strategy combines elements of both Chase and Level approaches, using a mix of workforce adjustment, overtime/undertime, inventory fluctuation, and potentially demand-management tactics (backordering, subcontracting) simultaneously, in whatever combination minimizes total cost while respecting practical constraints.
- In practice, the large majority of real-world aggregate plans are hybrid strategies rather than pure Chase or pure Level, since pure strategies are often either prohibitively costly (pure Chase, due to labor transition costs) or operationally infeasible (pure Level, due to storage capacity or obsolescence constraints).
- Common hybrid tactics combined in varying degrees:
  - A stable **core workforce** sized to meet a baseline demand level, supplemented by overtime or temporary/contract labor during peak periods.
  - Moderate inventory buffering to smooth out some, but not all, demand variability, reducing the extent of workforce/overtime adjustment needed relative to a pure Chase approach.
  - **Subcontracting** a portion of peak-period production to external suppliers rather than fully internalizing the demand swing.
  - **Backordering** during peak periods, allowing some orders to be fulfilled with a delay rather than expanding capacity or drawing down inventory to zero.
  - **Demand shaping** through pricing/promotional strategies to shift some demand from peak periods into slower periods (complementary demand management, discussed further in demand management topics).

### Comparison Table: Chase vs. Level vs. Hybrid

| Attribute | Chase Strategy | Level Strategy | Hybrid Strategy |
| --- | --- | --- | --- |
| Production rate | Varies to match demand each period | Constant across horizon | Partially varies; blends both |
| Primary absorption mechanism | Workforce (hire/layoff), overtime | Inventory build/drawdown | Combination: workforce, inventory, subcontracting, backorder |
| Inventory levels | Low and stable | High variability, peaks before high-demand periods | Moderate |
| Workforce stability | Low (frequent hiring/layoffs) | High (constant) | Moderate |
| Primary cost driver | Hiring/layoff/training/overtime costs | Inventory carrying and obsolescence costs | Balanced mix of both cost types |
| Typical suitability | Labor easily scaled, low training lead time, high inventory carrying cost or perishable goods | Stable/skilled workforce important, low storage cost, non-perishable goods | Most real-world manufacturing environments |

### Aggregate Planning Cost Categories

**Key Points**

Selecting among Chase, Level, and Hybrid approaches (and specific parameter choices within a Hybrid approach) is fundamentally a cost-minimization exercise, typically evaluating the following cost categories:

- **Regular-time production cost**: The base cost per unit produced during standard working hours.
- **Overtime cost**: Typically a premium (e.g., 1.5x) over regular-time labor cost for production beyond standard hours.
- **Hiring cost**: Recruitment, onboarding, and training costs per worker added to the workforce.
- **Layoff cost**: Severance, unemployment insurance impact, and potential unionized-labor contractual penalties per worker removed.
- **Inventory holding/carrying cost**: Cost of capital tied up in inventory, storage, insurance, obsolescence risk, typically expressed as a cost per unit per period held.
- **Backorder/stockout cost**: Cost associated with delayed fulfillment, including potential lost customer goodwill, expediting costs, or contractual penalties.
- **Subcontracting cost**: Typically a premium per unit relative to internal production cost, paid in exchange for external capacity flexibility.

Formal aggregate planning optimization (e.g., via linear programming or the Transportation Method of aggregate planning, common in operations management coursework) seeks the combination of production rate, workforce level, inventory, and subcontracting/backorder quantities across all periods that minimizes the sum of these cost categories, subject to capacity, workforce transition, and inventory constraints.

### Illustrative Diagram: Chase vs. Level Production and Inventory Pattern (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Chase vs. Level Strategy Comparison (svg_diagram)</text>
<line x1="60" y1="300" x2="650" y2="300" stroke="#333" stroke-width="2" />
<line x1="60" y1="300" x2="60" y2="60" stroke="#333" stroke-width="2" />
<text x="355" y="325" text-anchor="middle" font-size="12" fill="#333">Period</text>
<text x="25" y="180" text-anchor="middle" font-size="12" fill="#333" transform="rotate(-90 25,180)">Units</text>


<polyline points="100,220 220,120 340,250 460,150 580,200" fill="none" stroke="#333" stroke-width="2" stroke-dasharray="6,3" />

<text x="600" y="200" font-size="11" fill="#333">Demand</text>



<polyline points="100,220 220,120 340,250 460,150 580,200" fill="none" stroke="`#2266aa`" stroke-width="3" />

<text x="150" y="105" font-size="11" fill="`#2266aa`">Chase: Production = Demand</text>


<line x1="100" y1="188" x2="580" y2="188" stroke="#cc4444" stroke-width="3" />
<text x="500" y="180" font-size="11" fill="#cc4444">Level: Constant Production</text>
<circle cx="100" cy="220" r="4" fill="#333" />
<circle cx="220" cy="120" r="4" fill="#333" />
<circle cx="340" cy="250" r="4" fill="#333" />
<circle cx="460" cy="150" r="4" fill="#333" />
<circle cx="580" cy="200" r="4" fill="#333" />
</svg>

### Relationship to Broader Planning Hierarchy

**Key Points**

- Aggregate planning strategy decisions are typically established or reaffirmed within the S&OP process (particularly the Supply Review and Executive S&OP stages), setting the overall production/workforce policy framework within which the more detailed Master Production Schedule is subsequently built.
- Where aggregate planning operates at the product family/volume level over a medium-term horizon, the MPS translates this aggregate plan into specific end-item quantities and time-phased schedule dates, a process often referred to as **disaggregation**.
- The choice of aggregate strategy has direct downstream implications for MPS stability and time fence policy: a Level strategy's stable production rate generally supports a more stable, less "nervous" MPS, while a Chase strategy's period-to-period production changes can introduce more frequent schedule and capacity adjustments at the MPS level.

### Limitations and Practical Considerations

- Pure Chase and pure Level strategies represent theoretical extremes primarily useful for illustrating the underlying cost trade-offs; nearly all practical implementations are some form of Hybrid strategy calibrated to the organization's specific cost structure, labor market conditions, and product characteristics.
- Aggregate planning models generally assume a reasonably accurate aggregate demand forecast as an input; forecast error at the aggregate level propagates directly into workforce and inventory planning errors regardless of which strategy is selected (see Forecast Accuracy Metrics).
- Labor market conditions and regulatory environment (union contracts, employment law regarding hiring/layoffs, minimum notice periods) can significantly constrain the practical feasibility of Chase-oriented strategies in some jurisdictions or industries, independent of the pure cost calculation.
- [Inference] The specific optimal mix of chase, level, and hybrid tactics for a given organization depends on its particular cost structure, labor market, and product characteristics, and general strategy comparisons of the kind presented here should be treated as illustrating trade-off principles rather than prescribing a universally optimal configuration.

**Related Topics**

- S&OP Purpose and Maturity Models
- Master Production Scheduling (MPS)
- Rough-Cut Capacity Planning
- Workforce Planning and Labor Cost Management
- Inventory Carrying Cost and Economic Order Quantity (EOQ)
- Linear Programming and the Transportation Method for Aggregate Planning
- Subcontracting and Outsourcing Decisions in Production Planning