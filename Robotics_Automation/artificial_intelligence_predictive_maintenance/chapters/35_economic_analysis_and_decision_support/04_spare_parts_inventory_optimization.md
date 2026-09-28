## Spare Parts Inventory Optimization

### Overview

Spare parts inventory optimization is the quantitative discipline concerned with determining how many units of each spare part to stock, when to reorder, and where to position inventory across a network, in order to balance the cost of holding inventory against the cost of stockouts (unavailable parts delaying maintenance action). In predictive-maintenance-augmented settings, this problem is distinguished from classical inventory theory by the availability of forward-looking demand signals — RUL estimates and failure probability forecasts — that shift spare parts demand forecasting from a purely historical, statistical exercise toward a model-informed, anticipatory one, directly connecting this topic to the maintenance scheduling and risk-based prioritization work covered elsewhere in this chapter.

### Key Points

- Spare parts inventory decisions are governed by a fundamental trade-off: holding cost (capital tied up, storage, obsolescence risk) versus stockout cost (extended downtime while awaiting parts, expedited shipping premiums, potential safety/production consequence per the risk-based prioritization framework).
- Spare parts demand is frequently **intermittent** (many periods with zero demand, punctuated by occasional non-zero demand) rather than following the smooth, continuous demand patterns assumed by classical inventory models, requiring specialized intermittent-demand forecasting methods.
- [Inference] The single largest practical opportunity predictive maintenance offers to spare parts inventory management is converting demand forecasting from a reactive, historically-averaged process to an anticipatory one driven by RUL/failure-probability forecasts — in principle allowing inventory to be positioned ahead of a specific anticipated failure rather than sized purely against historical failure-rate averages.
- Multi-echelon inventory considerations (central warehouse vs. regional/site-level stock) add substantial complexity beyond single-location inventory models, particularly relevant for geographically distributed asset fleets.
- Criticality classification (connecting directly to risk-based maintenance prioritization) should inform differentiated inventory policy — high-consequence-failure parts warrant different stocking logic than low-consequence, easily-substitutable parts, even at similar demand volumes.

### Classical Inventory Models as Foundation

**Economic Order Quantity (EOQ)**

The foundational deterministic-demand model, balancing ordering cost against holding cost:

$$EOQ = \sqrt{\frac{2DS}{H}}$$

where $D$ is annual demand, $S$ is fixed cost per order, and $H$ is annual holding cost per unit. [Inference] EOQ's core deterministic-demand assumption is frequently violated by spare parts demand patterns, limiting its direct applicability, but it remains a useful conceptual baseline and building block for more realistic models.

**Reorder Point with Safety Stock**

$$ROP = \mu_L \cdot L + z \cdot \sigma_L \cdot \sqrt{L}$$

where $\mu_L$ is mean demand rate, $L$ is lead time, $z$ is the safety factor corresponding to a target service level, and $\sigma_L$ is demand standard deviation over the lead time — the standard formula for triggering a reorder while maintaining a target probability of not stocking out during replenishment lead time.

**Newsvendor Model**

Frames the stocking decision as a single-period trade-off between overstocking cost $c_o$ (holding a part that isn't needed) and understocking cost $c_u$ (lacking a part when needed), yielding the optimal stocking quantile:

$$Q^* = F^{-1}\left(\frac{c_u}{c_u + c_o}\right)$$

where $F^{-1}$ is the inverse cumulative distribution function of demand — directly relevant to spare parts since it naturally incorporates the asymmetric cost structure (stockout cost during a critical failure typically far exceeds holding cost) characteristic of maintenance-critical spares.

### Intermittent Demand Forecasting

Since spare parts demand is frequently intermittent — many zero-demand periods interspersed with occasional demand spikes — classical smoothing methods (simple exponential smoothing) tend to perform poorly, motivating specialized methods:

**Croston's Method**

Separately forecasts demand size (when demand occurs) and inter-demand interval (time between demand occurrences), combining the two into a demand-rate estimate:

$$\hat{Z}_t = \alpha Z_t + (1-\alpha)\hat{Z}_{t-1} \quad \text{(demand size, updated only when demand occurs)}$$



$$\hat{p}_t = \alpha p_t + (1-\alpha)\hat{p}_{t-1} \quad \text{(inter-demand interval)}$$



$$\hat{D}_t = \hat{Z}_t / \hat{p}_t \quad \text{(demand rate estimate)}$$

```python
def croston_forecast(demand_series, alpha=0.1):
    demand_sizes = []
    intervals = []
    periods_since_last = 0

    z_hat, p_hat = None, None
    for d in demand_series:
        periods_since_last += 1
        if d > 0:
            if z_hat is None:
                z_hat, p_hat = d, periods_since_last
            else:
                z_hat = alpha * d + (1 - alpha) * z_hat
                p_hat = alpha * periods_since_last + (1 - alpha) * p_hat
            periods_since_last = 0

    forecast_rate = z_hat / p_hat if p_hat else 0
    return forecast_rate
```

**Syntetos-Boylan Approximation (SBA)**

A bias-corrected variant of Croston's method addressing a known positive bias in the original formulation:

$$\hat{D}_t^{SBA} = \left(1 - \frac{\alpha}{2}\right) \frac{\hat{Z}_t}{\hat{p}_t}$$

### Predictive-Maintenance-Informed Demand Forecasting

The key extension enabled by predictive maintenance is replacing or augmenting historically-derived demand forecasts with forward-looking, asset-specific failure probability forecasts:

```mermaid
flowchart TD
    A[Classical approach] --> B[Forecast demand from historical failure/replacement rate]
    C[Predictive-maintenance-informed approach] --> D[Aggregate per-asset RUL/failure probability forecasts across fleet]
    D --> E[Derive expected part demand over upcoming period from aggregated forecasts]
    E --> F[Incorporate uncertainty: use calibrated probability distribution, not point estimate]
    B --> G[Set inventory policy]
    F --> G
```

$$\mathbb{E}[\text{Demand for Part}_k \text{ in period } t] = \sum_{i \in \text{Assets using Part}_k} P(\text{Failure}_i \text{ in period } t) \cdot n_{k,i}$$

where $n_{k,i}$ is the quantity of part $k$ required per failure event for asset $i$, and $P(\text{Failure}_i)$ is the calibrated failure probability from the predictive model — directly aggregating individual asset-level predictive outputs into a fleet-level parts demand forecast.

### Illustration: Demand-Driven Inventory Positioning (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300">
<text x="320" y="20" text-anchor="middle" font-size="14" font-weight="bold" font-family="sans-serif">Predictive vs. Reactive Spare Parts Positioning (svg_diagram)</text>

<text x="60" y="55" font-size="11" font-weight="bold" font-family="sans-serif">Reactive: uniform safety stock</text>

<rect x="60" y="70" width="60" height="40" fill="`#93c5fd`" />

<text x="90" y="95" text-anchor="middle" font-size="9" font-family="sans-serif">Site A</text>

<rect x="140" y="70" width="60" height="40" fill="`#93c5fd`" />

<text x="170" y="95" text-anchor="middle" font-size="9" font-family="sans-serif">Site B</text>

<rect x="220" y="70" width="60" height="40" fill="`#93c5fd`" />

<text x="250" y="95" text-anchor="middle" font-size="9" font-family="sans-serif">Site C</text>

<text x="190" y="130" text-anchor="middle" font-size="9" font-family="sans-serif" fill="`#1e3a8a`">Equal stock regardless of predicted risk</text>

<text x="60" y="180" font-size="11" font-weight="bold" font-family="sans-serif">Predictive: risk-weighted positioning</text>

<rect x="60" y="195" width="60" height="20" fill="`#bfdbfe`" />

<text x="90" y="230" text-anchor="middle" font-size="9" font-family="sans-serif">Site A (low risk)</text>

<rect x="140" y="195" width="60" height="60" fill="`#3b82f6`" />

<text x="170" y="270" text-anchor="middle" font-size="9" font-family="sans-serif">Site B (high risk)</text>

<rect x="220" y="195" width="60" height="35" fill="`#60a5fa`" />

<text x="250" y="245" text-anchor="middle" font-size="9" font-family="sans-serif">Site C (moderate)</text>

</svg>

### Multi-Echelon Considerations

For geographically distributed fleets, inventory positioning across a central warehouse and regional/site-level stocking points introduces a network optimization dimension beyond single-location reorder logic:

$$\min \sum_{\text{location } l} \Big[ H_l \cdot Q_l + \text{Transshipment Cost}_l \Big] \quad \text{s.t. service level} \geq \text{target across all sites}$$

```mermaid
flowchart TD
    A[Central Warehouse] --> B[Regional Depot 1]
    A --> C[Regional Depot 2]
    B --> D[Site A]
    B --> E[Site B]
    C --> F[Site C]
    C --> G[Site D]
    A -.emergency transshipment.-> F
    B -.lateral transshipment.-> C
```

[Inference] Multi-echelon optimization generally favors pooling safety stock centrally for low-criticality, slow-moving parts (risk-pooling benefit reduces total system-wide inventory) while favoring forward-positioning high-criticality parts at or near the site level, since the stockout cost of a critical part during an active high-risk-window failure typically outweighs the risk-pooling holding-cost savings — directly connecting inventory positioning decisions to the risk-based prioritization framework.

### Criticality-Differentiated Policy (ABC/XYZ-Style Segmentation)

Extending classical ABC (value-based) inventory segmentation with criticality (consequence-based) and demand-predictability dimensions relevant to maintenance spares:

| Segment | Demand Predictability | Failure Consequence | Recommended Policy |
| --- | --- | --- | --- |
| High predictability, low criticality | Regular, forecastable | Low | Standard EOQ / reorder-point policy, centrally pooled |
| High predictability, high criticality | Regular, forecastable | High | Reorder-point with elevated service level target |
| Low predictability, low criticality | Intermittent | Low | Croston/SBA forecasting, centrally pooled, accept moderate stockout risk |
| Low predictability, high criticality | Intermittent | High | Predictive-model-informed anticipatory stocking, forward-positioned, high service level despite low volume |

### Worked Example: Predictive-Informed Reorder Point

```python
import numpy as np
from scipy.stats import norm

def predictive_informed_rop(asset_failure_probs, qty_per_failure, lead_time_periods,
                              service_level=0.95):
    """
    asset_failure_probs: array of per-asset failure probabilities over lead time,
                          from the calibrated predictive model
    """
    expected_demand = np.sum(asset_failure_probs) * qty_per_failure
    # Variance treating each asset's failure as an independent Bernoulli-like event
    demand_variance = np.sum(
        asset_failure_probs * (1 - asset_failure_probs)
    ) * qty_per_failure ** 2

    z = norm.ppf(service_level)
    rop = expected_demand + z * np.sqrt(demand_variance)
    return rop

failure_probs = np.array([0.02, 0.15, 0.04, 0.30, 0.01])  # from predictive model, 5 assets
rop = predictive_informed_rop(failure_probs, qty_per_failure=1,
                                lead_time_periods=4, service_level=0.95)
```

### Integration with Maintenance Scheduling

Spare parts availability is itself frequently a binding resource constraint in the maintenance scheduling formulation covered elsewhere in this chapter — a maintenance action cannot be executed without the required part in stock, creating a direct feedback loop:

```mermaid
flowchart LR
    A[Predictive model: RUL / failure probability per asset] --> B[Aggregate fleet-level parts demand forecast]
    B --> C[Spare parts inventory policy: reorder point, safety stock]
    A --> D[Maintenance scheduling formulation]
    C --> E[Parts availability constraint]
    E --> D
    D --> F[Scheduled maintenance action]
    F --> G[Realized parts consumption feeds back into inventory tracking]
    G --> C
```

### Limitations and Caveats

- [Inference] The value of predictive-model-informed demand forecasting for spare parts is contingent on the predictive model's own calibration quality; a poorly calibrated failure probability forecast propagates directly into inventory over- or under-stocking, reinforcing the dependency of this topic on the calibration methodology rather than being an independent source of forecasting accuracy.
- Intermittent demand forecasting methods (Croston's, SBA) still generally require a meaningful history of demand occurrences to parameterize reliably; genuinely rare-event parts (very low historical failure counts) may have insufficient data for either classical or predictive-informed forecasting to be statistically reliable, requiring expert-judgment-based stocking decisions as a supplement.
- Multi-echelon network optimization models add substantial computational and data-integration complexity (requiring visibility into transshipment costs, lead times, and demand correlation across sites) that may not be justified for organizations with a small number of sites or geographically concentrated operations.
- Aggregating individual asset failure probabilities into fleet-level parts demand assumes failures are independent across assets; where stochastic dependence exists between assets (as discussed in multi-asset maintenance planning), naive aggregation can understate the true variance of parts demand, potentially leading to under-provisioned safety stock for correlated-failure scenarios.

**Related Topics**

- Risk Based Maintenance Prioritization
- Maintenance Scheduling Problem Formulation
- Multi Asset Maintenance Planning
- Uncertainty Quantification Methods
- Multi-Echelon Inventory Network Optimization
- Intermittent Demand Forecasting Methods
- Cost Benefit Analysis of Predictive Maintenance