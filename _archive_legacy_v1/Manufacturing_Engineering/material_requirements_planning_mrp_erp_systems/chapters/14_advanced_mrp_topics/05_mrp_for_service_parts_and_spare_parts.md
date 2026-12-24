## MRP for Service Parts and Spare Parts


### Overview

Service parts and spare parts planning addresses a demand pattern fundamentally different from the dependent, BOM-driven demand that classical MRP was originally designed around. Spare parts demand is typically **independent, intermittent, and driven by equipment failure or maintenance schedules** rather than by a production plan. This shifts the emphasis from deterministic netting against a known production schedule toward statistical forecasting, service-level-driven safety stock, and specialized demand classification techniques suited to sparse, irregular consumption patterns.

### Key Points

- Spare parts demand is usually **independent demand** (forecast-driven), not dependent demand derived from a BOM explosion, even though the part itself may also appear as a BOM component for original equipment manufacturing.
- Demand patterns are frequently **intermittent** (many periods with zero demand, punctuated by occasional non-zero demand) or **lumpy** (variable demand size in addition to intermittency), which breaks the assumptions behind standard forecasting methods like exponential smoothing.
- Service-level targets, not simple cost minimization, typically drive spare parts inventory policy, because stockouts can cause extended equipment downtime with costs far exceeding the part's own value.
- Criticality classification (not just volume/value ABC classification) is central to spare parts strategy — a low-value part whose absence halts a production line may warrant much higher service levels than its cost would otherwise justify.

### Core Concepts

#### 1. Demand Pattern Classification

Spare parts demand is commonly classified along two axes: **inter-demand interval** (how often demand occurs) and **demand size variability** (how much the quantity varies when it does occur). The most widely referenced framework is the Syntetos-Boylan classification:

| Category | Demand Interval | Demand Size Variability | Recommended Forecast Method |
| --- | --- | --- | --- |
| Smooth | Regular, frequent | Low variability | Standard exponential smoothing |
| Erratic | Regular, frequent | High variability | Exponential smoothing with wider safety stock |
| Intermittent | Irregular, infrequent | Low variability | Croston's method or SBA (Syntetos-Boylan Approximation) |
| Lumpy | Irregular, infrequent | High variability | Croston's method / SBA, often with judgmental overlay |

This classification determines which forecasting technique is statistically appropriate — applying standard exponential smoothing to lumpy demand systematically produces biased (typically over-forecasted) results, since smoothing methods implicitly assume demand occurs every period.

#### 2. Croston's Method and Variants

**Croston's Method** is the foundational technique for intermittent demand forecasting. Rather than smoothing the raw demand series (which contains many zeros), it separately smooths two component series:

1. **Demand size**, updated only in periods where demand occurs
2. **Inter-demand interval**, updated only in periods where demand occurs

The forecast is then the demand-size estimate divided by the interval estimate:

$$\hat{z}_t = \frac{\hat{Y}_t}{\hat{p}_t}$$

where $\hat{Y}_t$ is the smoothed non-zero demand size and $\hat{p}_t$ is the smoothed inter-demand interval, both updated only when a non-zero demand occurs (using exponential smoothing with a small smoothing constant $\alpha$, typically $0.1$ to $0.2$).

The **Syntetos-Boylan Approximation (SBA)** corrects a known positive bias in Croston's original method by applying a correction factor:

$$\hat{z}_t^{SBA} = \left(1 - \frac{\alpha}{2}\right) \times \frac{\hat{Y}_t}{\hat{p}_t}$$

[Unverified] The exact bias correction and its magnitude depend on the underlying demand process assumptions and can vary in practical benchmarking studies, though SBA is broadly accepted in the forecasting literature as an improvement over naive Croston's for lumpy demand.

#### 3. Service-Level-Driven Safety Stock

Because a stockout of a critical spare part can trigger costly equipment downtime, spare parts safety stock is frequently set by **target service level** (e.g., 98% probability of not stocking out during lead time) rather than a fixed cost-minimizing EOQ-style formula:

$$\text{SafetyStock} = z_{\alpha} \times \sigma_{LT}$$

where $z_\alpha$ is the standard normal deviate corresponding to the target service level, and $\sigma_{LT}$ is the standard deviation of demand during the replenishment lead time. For intermittent demand, $\sigma_{LT}$ estimation is non-trivial because standard normal-distribution assumptions may not hold; **Poisson** or **negative binomial** distributions are more appropriate for low-volume, discrete-count spare parts demand.

For very low-demand, high-criticality parts, a common alternative is to directly specify a **minimum stock level (e.g., always keep at least 2 units on hand)** based on risk tolerance rather than a statistically derived safety stock, since the sample size of historical demand is often too small for reliable statistical estimation.

#### 4. Criticality-Based Classification (Beyond ABC)

Standard ABC classification (based on consumption value) is often supplemented or replaced by a **criticality matrix** that considers the operational impact of a stockout, independent of the part's cost:

```mermaid
flowchart TD
    subgraph Matrix["Criticality vs. Consumption Value Matrix (svg_diagram)"]
        direction TB
        A["High Value / High Criticality:<br/>Tight control, high service level"]
        B["Low Value / High Criticality:<br/>Simple but strict min-stock rules"]
        C["High Value / Low Criticality:<br/>Cost-optimized, lower service level"]
        D["Low Value / Low Criticality:<br/>Loose control, bulk reorder"]
    end
```

A common approach (sometimes called **VED analysis** — Vital, Essential, Desirable) classifies parts by criticality:

- **Vital**: Stockout causes immediate production/equipment stoppage; near-100% service level target regardless of cost.
- **Essential**: Stockout causes degraded operation or delay but not immediate stoppage; high but not maximal service level.
- **Desirable**: Stockout causes minor inconvenience; standard cost-based inventory policy applies.

#### 5. Multi-Echelon Spare Parts Networks

Spare parts are frequently stocked at multiple echelons (central warehouse, regional depots, field service vehicles), and planning must consider **pooling effects** — consolidating safety stock at a central location reduces total network inventory (due to statistical risk pooling) at the cost of longer emergency response time to the field:

$$\sigma_{\text{pooled}} = \sqrt{\sum_{i=1}^{n} \sigma_i^2}$$

which is generally less than $\sum_i \sigma_i$ (the sum of individually held safety stocks), illustrating why centralizing slow-moving, high-criticality spares at a regional or central hub — supplemented by expedited shipping for emergencies — is often more cost-effective than holding full safety stock at every field location. [Inference] The magnitude of the pooling benefit depends on the correlation structure of demand across locations; the formula above assumes independence.

#### 6. End-of-Life and Obsolescence Planning

Spare parts for equipment nearing end-of-support present a distinct planning problem: demand doesn't taper to a smooth decline but often continues sporadically for years after the parent equipment is no longer sold, while the part itself may become harder to source (supplier discontinuation). Common approaches:

- **Last-time-buy (LTB) calculation**: Estimating total remaining lifetime demand for a part before a supplier discontinues it, and placing a single large final order sized to cover that demand.
- **Service parts demand forecasting** for LTB decisions often blends statistical intermittent-demand methods with survival-analysis-style models of the installed equipment base (how many units of the parent equipment remain in service, and their expected remaining failure rate).

$$\text{LastTimeBuyQty} = \sum_{t=1}^{T_{\text{remaining life}}} \hat{z}_t$$

where $\hat{z}_t$ is the forecast demand in each remaining period until the equipment's expected retirement, and $T_{\text{remaining life}}$ is the estimated remaining service life of the installed base.

### Example

**Scenario**: An industrial equipment manufacturer stocks a hydraulic valve used across its installed base of compressors. Historical monthly demand: 0, 0, 3, 0, 0, 0, 1, 0, 2, 0, 0, 1 units — clearly intermittent.

1. Standard exponential smoothing would smooth across the zero periods and likely under- or over-forecast depending on parameterization; instead, the planner applies **Croston's method / SBA**.
2. Non-zero demand periods are 3, 1, 2, 1 (average size $\hat{Y} \approx 1.75$), with intervals between non-zero periods averaging $\hat{p} \approx 3$ months.
3. Base forecast: $\hat{z} = 1.75 / 3 \approx 0.58$ units/month, adjusted downward slightly by the SBA correction factor to counter Croston's known bias.
4. Because this valve is classified as **Vital** (its absence halts compressor field repairs, an urgent, high-cost service disruption for the customer), the target service level is set at 98% rather than a standard 90–95% used for less critical parts.
5. Given the low-volume, count-based nature of demand, safety stock is derived using a **Poisson-based** service-level calculation rather than the normal-distribution formula, since normal approximations perform poorly at such low average demand rates.
6. The company maintains one unit at each of 5 regional service depots plus a pooled buffer of 3 units at the central warehouse, using the pooling principle to avoid holding 5 independent full safety stocks while accepting slightly longer response time for the rare stockout event resolved via central-to-regional expedite.

### Common Pitfalls

- **Applying standard forecasting methods to intermittent demand**: Exponential smoothing and moving averages systematically misestimate intermittent/lumpy demand; using Croston's method or SBA (or equivalent) is standard practice once demand is classified as intermittent.
- **Using cost-only ABC classification for criticality decisions**: A cheap, low-volume part that is operationally critical can be under-stocked if only consumption-value ABC classification drives policy, ignoring criticality.
- **Normal-distribution safety stock formulas at very low demand volumes**: The standard $z_\alpha \times \sigma_{LT}$ safety stock formula assumes a roughly normal demand distribution during lead time, which breaks down for very low-count, discrete spare parts demand; Poisson or negative binomial-based approaches are more appropriate in this regime.
- **No last-time-buy process for discontinued parts**: Failing to calculate and execute a final purchase before supplier discontinuation risks stranding the installed equipment base without spare parts support for its remaining service life.
- **Ignoring risk-pooling opportunities in network design**: Independently setting full safety stock at every field/depot location, without considering centralization and pooling, typically results in excess total network inventory for a given service level.

### System-Specific Notes

- **SAP S/4HANA**: Service parts planning is often handled via `SAP Service Parts Management (SPM)` extensions or `SAP IBP for Demand`, which include native support for intermittent demand forecasting profiles distinct from standard MRP forecasting models.
- **Oracle Fusion Cloud SCM**: `Oracle Demantra` and `Oracle Fusion Demand Management` support intermittent-demand-specific forecasting methods for spares; `Maintenance` module integration ties equipment failure history to spare parts demand signals.
- Specialized **spare parts optimization** tools (e.g., Syncron, Servigistics/PTC, Baxter Planning) are frequently layered on top of core ERP/MRP specifically because native MRP forecasting engines are often built primarily for smooth, dependent-demand manufacturing scenarios rather than intermittent independent demand. [Unverified] Exact native intermittent-demand capability varies by ERP version and configuration.

### Related Topics

- Croston's Method and Syntetos-Boylan Approximation (SBA) in Depth
- VED / Criticality Analysis vs. ABC Classification
- Multi-Echelon Inventory Optimization and Risk Pooling
- Last-Time-Buy and End-of-Life Parts Planning
- Poisson and Negative Binomial Demand Modeling for Low-Volume Items
- Reliability-Centered Maintenance (RCM) and Failure-Driven Demand Signals
- Service-Level Agreements and Fill-Rate Metrics in Spare Parts Management