## Planning Parameter Tuning and Sensitivity Analysis


### Overview

MRP and ERP planning engines expose a large set of configurable parameters — safety stock levels, lead times, lot-sizing rules, time fences, forecast smoothing constants, and reorder points — each of which independently and jointly affects planning output quality. **Planning parameter tuning** is the disciplined process of adjusting these inputs toward values that best balance competing objectives (service level, inventory investment, schedule stability, planner workload). **Sensitivity analysis** is the analytical technique used to understand how much a given output (e.g., inventory turns, stockout frequency, planned order volatility) changes in response to a change in a given input parameter — identifying which parameters matter most and where diminishing or even counterproductive returns set in.

### Key Points

- **Parameters are rarely independent**: Changing safety stock interacts with lot-sizing policy (larger lot sizes can substitute for safety stock in some contexts), which interacts with lead time variability, which interacts with the planning time fence. Tuning one parameter in isolation without considering its interaction effects is a common source of unstable or unintended planning behavior.
- **The core tuning trade-off triangle**: Most MRP parameter tuning ultimately balances three competing objectives:
  1. **Service level** (fill rate, on-time delivery, stockout frequency)
  2. **Inventory investment** (carrying cost, working capital tied up in stock)
  3. **Planning/schedule stability** (nervousness — frequency and magnitude of planned order changes between MRP runs)
- **Nervousness as a tuning signal**: Excessive plan nervousness (planned orders changing quantity or timing between consecutive MRP runs without an underlying real-world change) is often the first symptom that parameters are mistuned — commonly caused by lot-sizing rules that are too granular relative to demand variability, or time fences set too short relative to supplier/production lead times.
- **Common parameters subject to tuning**:
  - Safety stock quantity or safety stock method (fixed quantity, dynamic/statistical, coverage-days-based)
  - Safety lead time (time buffer, as opposed to quantity buffer)
  - Reorder point and reorder quantity (in order-point-based systems)
  - Lot-sizing rule and lot-sizing parameters (fixed order quantity size, min/max order quantity, period order quantity interval)
  - Planning/demand time fence day-counts
  - Forecast smoothing constants (alpha for exponential smoothing, trend/seasonality smoothing factors)
  - Planning frequency (how often MRP regenerates: nightly, weekly, net-change vs. regenerative)
- **Sensitivity analysis methods**:
  - *One-at-a-time (OAT) analysis*: Vary a single parameter across a range while holding all others constant, observing the output metric's response curve. Simple but misses interaction effects.
  - *Design of Experiments (DOE) / factorial analysis*: Systematically vary multiple parameters in combination to detect interaction effects, not just main effects.
  - *Scenario/what-if simulation*: Run parallel "sandbox" MRP simulations with different parameter sets against the same demand/supply data, comparing resulting KPIs side by side before committing changes to the live planning parameters.
  - *Monte Carlo / stochastic simulation*: For parameters governing safety stock and service level, simulate many random draws of demand and lead-time variability to estimate the probability distribution of stockout events under different parameter settings, rather than relying on a single deterministic run.
- **Diminishing returns and marginal analysis**: Sensitivity analysis frequently reveals that a given service-level improvement (e.g., moving from 95% to 98% fill rate) requires a disproportionately larger increase in safety stock investment than the prior increment (e.g., 90% to 95%) — a consequence of the underlying statistical relationship between service level and safety factor in most inventory models (the safety factor $z$ grows non-linearly as target service level approaches 100%).

### Key Formulas Used in Sensitivity Analysis

**Safety stock under statistical (cycle-service-level) method:**

$$SS = z \cdot \sigma_{LT} \cdot \sqrt{L}$$

where $z$ is the safety factor corresponding to the target service level, $\sigma_{LT}$ is the standard deviation of demand during lead time, and $L$ is the lead time. Sensitivity analysis on this formula typically examines how $SS$ responds to changes in $z$ (service level policy), $\sigma_{LT}$ (demand/supply variability — often the most impactful and most controllable through process improvement), and $L$ (lead time — often the least controllable in the short term).

**Economic Order Quantity (EOQ) sensitivity:**

$$EOQ = \sqrt{\frac{2DS}{H}}$$

where $D$ is annual demand, $S$ is ordering/setup cost, and $H$ is annual holding cost per unit. Because EOQ scales with the square root of the cost ratio, sensitivity analysis typically shows the total cost curve is relatively flat near the optimum — meaning moderate errors in estimating $S$ or $H$ produce only small increases in total relevant cost, which is a frequently cited justification for not over-investing in precise cost estimation before setting lot sizes.

### Example: Sensitivity Analysis Walkthrough

A planner suspects safety stock policy for a critical purchased component is either too conservative (tying up capital) or too aggressive (risking stockouts). The component has:

- Average weekly demand: 500 units, $\sigma$ (demand) = 80 units/week
- Lead time: 4 weeks, $\sigma_{LT}$ (lead time variability, converted to demand-during-lead-time terms) ≈ 160 units

Running a one-at-a-time sensitivity sweep on target service level:

| Target Service Level | $z$ | Safety Stock (units) | Approx. Stockout Events/Year (simulated) |
| --- | --- | --- | --- |
| 90% | 1.28 | 205 | ~5.2 |
| 95% | 1.65 | 264 | ~2.6 |
| 98% | 2.05 | 328 | ~1.0 |
| 99% | 2.33 | 373 | ~0.5 |
| 99.9% | 3.09 | 494 | ~0.05 |

The sensitivity table shows that the marginal safety stock cost of moving from 98% to 99.9% service level (+166 units) is nearly as large as the entire safety stock at 90% service level (205 units) — informing the planner that near-perfect service levels for this item are disproportionately expensive, and prompting a segmentation decision (e.g., apply 99.9% only to items with high stockout cost consequences, per an ABC/XYZ classification).

### Diagram: Parameter Tuning and Sensitivity Analysis Cycle (svg_diagram)

```mermaid
flowchart TD
    A[Baseline Planning Parameters] --> B[Run MRP / Simulation]
    B --> C[Measure Output KPIs: Service Level, Inventory $, Nervousness]
    C --> D{Sensitivity Analysis}
    D --> E[One-at-a-Time Parameter Sweep]
    D --> F[Multi-Parameter DOE / Factorial]
    D --> G[Monte Carlo Demand-Variability Simulation]
    E --> H[Identify High-Impact Parameters]
    F --> H
    G --> H
    H --> I{Trade-off Acceptable?}
    I -->|No| J[Adjust Parameter Values]
    J --> B
    I -->|Yes| K[Commit Parameters to Production Planning]
    K --> L[Monitor KPIs Over Time]
    L --> M{Drift or New Nervousness Detected?}
    M -->|Yes| A
    M -->|No| L
```

### Common Pitfalls

- **Tuning parameters in isolation**: Adjusting safety stock without re-examining lot-sizing or time fence settings can produce unexpected nervousness or cost outcomes, since the parameters interact rather than acting independently.
- **Chasing 100% service level uniformly**: Applying maximum safety stock/service-level targets across all items regardless of value or criticality ignores the non-linear cost-service relationship and typically produces poor return on inventory investment; ABC/XYZ segmentation is the standard corrective approach.
- **Confusing symptom with cause when addressing nervousness**: Tightening the planning time fence to suppress visible plan changes can mask rather than resolve the underlying volatility driver (e.g., genuinely unstable demand or unreliable supplier lead times), effectively hiding a real problem from the planner rather than solving it. [Inference — whether time-fence tightening masks or genuinely stabilizes the plan depends on the specific root cause and is not automatic]
- **Testing parameter changes only on aggregate/average demand data**: Sensitivity analysis based solely on mean demand ignores the variability that safety stock and lead time buffers are specifically designed to protect against; simulations must incorporate demand and lead-time variance, not just averages.
- **Failing to re-baseline after major supply chain changes**: Parameters tuned under one supplier base, lead-time profile, or demand pattern can become stale and mistuned after supplier changes, new product introductions, or demand shifts — periodic re-sensitivity-testing is required, not a one-time exercise.
- **Ignoring the cost of planner attention as an output metric**: Sensitivity analysis often focuses purely on inventory $ and service level, neglecting that excessive nervousness or exception volume consumes planner time and erodes trust in system-generated recommendations — a real, if harder-to-quantify, cost.

### Related Topics

- Safety Stock Methodologies (Fixed, Statistical/Cycle-Service-Level, Coverage-Days)
- System Nervousness and Time Fence Policy Interaction
- ABC/XYZ Inventory Classification for Differentiated Parameter Policies
- Lot-Sizing Techniques and Their Cost Trade-offs (EOQ, FOQ, POQ, Lot-for-Lot)
- Forecast Error Measurement (MAD, MAPE, Bias) as Sensitivity Analysis Inputs
- Monte Carlo Simulation for Inventory Policy Evaluation
- Key Performance Indicators for MRP/ERP Planning Effectiveness