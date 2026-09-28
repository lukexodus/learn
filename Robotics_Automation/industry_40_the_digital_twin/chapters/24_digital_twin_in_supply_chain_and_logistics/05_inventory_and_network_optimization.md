## Inventory and Network Optimization


### Definition and Scope

Inventory and network optimization is the discipline of determining optimal inventory levels, positioning, and replenishment policies across a distribution network to minimize total cost (holding, ordering, and stockout costs) while meeting target service levels. Within a digital twin-enabled supply chain, this optimization draws directly on demand forecasting twins for demand uncertainty inputs, logistics network twins for network topology and capacity constraints, and supply chain risk simulation for disruption-related buffer requirements, integrating these into a unified inventory and network design decision rather than optimizing each dimension in isolation.

### Core Inventory Concepts

**Key Points**

- **Safety stock**: Buffer inventory held to protect against demand and supply uncertainty, sized to achieve a target service level given the variability the network actually experiences.
- **Reorder point**: The inventory level at which a new replenishment order is triggered, calculated to cover expected demand during the replenishment lead time plus the safety stock buffer.
- **Economic Order Quantity (EOQ)**: The order quantity that minimizes the combined cost of ordering (fixed cost per order) and holding (cost per unit per time period) inventory.
- **Service level**: The target probability of not experiencing a stockout during a replenishment cycle, commonly expressed as a percentage (e.g., 95% cycle service level) and directly determining the safety stock multiplier required.

### Standard Inventory Formulas

**Key Points**

The Economic Order Quantity, a foundational and well-established formula in inventory theory, is calculated as:

$$EOQ = \sqrt{\frac{2DS}{H}}$$

where $D$ is annual demand, $S$ is the fixed cost per order, and $H$ is the annual holding cost per unit.

Safety stock under normally distributed demand and lead time uncertainty is commonly calculated as:

$$SS = z \times \sigma_{LT} \times \sqrt{L}$$

where $z$ is the service-level factor from the standard normal distribution (e.g., $z = 1.65$ for a 95% service level), $\sigma_{LT}$ is the standard deviation of demand during the lead time, and $L$ is the average lead time. When both demand and lead time are variable, a more complete formulation accounts for both sources of variability:

$$SS = z \times \sqrt{L \times \sigma_D^2 + \bar{D}^2 \times \sigma_L^2}$$

where $\bar{D}$ is average demand, $\sigma_D$ is the standard deviation of demand, and $\sigma_L$ is the standard deviation of lead time. This combined formulation is standard practice when lead time variability, not only demand variability, is a material contributor to total uncertainty, which is common when disruption risk (as characterized in supply chain risk simulation) significantly affects delivery reliability.

### Network Optimization Architecture

```mermaid
flowchart TD
    DEMAND_IN[Demand Forecast + Uncertainty] --> INVOPT[Inventory Optimization Engine]
    NETWORK_IN[Network Topology / Logistics Twin] --> INVOPT
    RISK_IN[Risk-Adjusted Lead Time Variability] --> INVOPT
    COST_IN[Holding / Ordering / Stockout Costs] --> INVOPT

    INVOPT --> SAFETY[Safety Stock Calculation]
    INVOPT --> POSITION[Inventory Positioning Decision]
    INVOPT --> POLICY[Replenishment Policy Selection]

    POSITION --> NETDESIGN{Network Design Decision}
    NETDESIGN -->|Centralize| CENTRAL[Fewer, Larger DCs]
    NETDESIGN -->|Decentralize| DECENTRAL[More, Smaller DCs Near Demand]

    SAFETY --> EXECUTE[WMS / Replenishment Execution]
    POLICY --> EXECUTE
```

### Inventory Positioning: Centralization vs. Decentralization

**Key Points**

A central trade-off in network optimization is inventory positioning, governed by the **square root law of inventory**, a well-established principle in inventory theory: aggregate safety stock required across a network scales approximately with the square root of the number of stocking locations, for a given total demand and desired service level. This means consolidating inventory from many decentralized locations into fewer, centralized locations generally reduces total safety stock requirements (since demand variability partially cancels out across a larger, pooled demand base), but this reduction must be weighed against increased transportation cost and delivery lead time to end customers from more centralized locations.

$$\frac{SS_{consolidated}}{SS_{decentralized}} \approx \sqrt{\frac{n_{consolidated}}{n_{decentralized}}}$$

### Practical Example: Multi-Echelon Safety Stock Optimization

**Scenario**: A retailer with a two-echelon network (regional distribution centers replenishing local stores) optimizes safety stock placement, accounting for lead time variability informed by the logistics network twin's carrier reliability data.

**Example** (simplified multi-echelon safety stock calculation):

```python
import numpy as np
from scipy.stats import norm

def calculate_safety_stock(avg_demand, demand_std, avg_lead_time,
                             lead_time_std, service_level=0.95):
    z = norm.ppf(service_level)
    safety_stock = z * np.sqrt(
        avg_lead_time * demand_std**2 + avg_demand**2 * lead_time_std**2
    )
    return safety_stock

def evaluate_consolidation(current_locations, consolidated_locations,
                             current_ss_per_location):
    ratio = np.sqrt(consolidated_locations / current_locations)
    total_current = current_ss_per_location * current_locations
    total_consolidated = total_current * ratio
    reduction_pct = (1 - (total_consolidated / total_current)) * 100
    return {
        "total_current_safety_stock": round(total_current, 0),
        "total_consolidated_safety_stock": round(total_consolidated, 0),
        "reduction_pct": round(reduction_pct, 1)
    }

# Example: consolidating from 40 regional stocking points to 8 DCs
result = evaluate_consolidation(
    current_locations=40, consolidated_locations=8,
    current_ss_per_location=120
)
```

**Output**: Consolidating from 40 decentralized stocking points to 8 regional distribution centers is projected to reduce total network safety stock by approximately 55%, based on the square root law relationship, providing a quantified starting point for evaluating whether the resulting holding cost savings outweigh the increased transportation cost and extended delivery lead time to end customers that centralization introduces.

### Optimization Method Comparison

| Method | Scope | Complexity | Typical Use Case |
| --- | --- | --- | --- |
| EOQ / single-echelon safety stock | Single stocking location | Low | Baseline replenishment policy for independent locations |
| Multi-echelon inventory optimization (MEIO) | Full network, considering echelon interdependencies | High | Networks with regional DCs feeding local stocking points |
| Square root law analysis | Network consolidation trade-off evaluation | Moderate | Strategic network design/redesign decisions |
| Simulation-based optimization | Complex networks with non-normal demand or correlated risk | High | Networks with significant disruption risk or intermittent demand |

### Integration with Digital Twin Systems

Inventory optimization within a digital twin-enabled supply chain differs from traditional static inventory planning primarily in its use of continuously updated inputs: demand uncertainty parameters are recalibrated using the demand forecasting twin's live forecast error tracking rather than a periodically-refreshed historical estimate, and lead time variability inputs incorporate the risk simulation twin's disruption probability modeling rather than assuming a static, historically-averaged lead time distribution. This allows safety stock and network design recommendations to adapt as actual network conditions evolve, rather than remaining fixed until the next periodic strategic review cycle.

### Common Pitfalls

- **Assuming normally distributed demand for intermittent or low-volume SKUs**: The standard safety stock formula assumes normally distributed demand; for intermittent demand patterns (frequent zero-demand periods), this assumption breaks down and can produce systematically incorrect safety stock recommendations, generally requiring specialized intermittent-demand models rather than the standard formula.
- **Ignoring lead time variability in favor of average lead time alone**: Using only average lead time in reorder point and safety stock calculations, without incorporating lead time variability, understates required safety stock whenever supply-side variability (as captured in supply chain risk simulation) is a meaningful contributor to total uncertainty.
- **Applying the square root law without accounting for service differentiation**: The square root law assumes relatively homogeneous demand pooling benefits; if consolidation would meaningfully degrade delivery lead time to certain customer segments with strict service requirements, the theoretical safety stock reduction may not translate into acceptable actual service outcomes without additional expedited shipping cost.
- **Treating inventory optimization as a one-time exercise**: [Inference] Static safety stock parameters set during an initial optimization project and not subsequently revisited tend to drift out of alignment with actual demand and supply variability over time, since both typically change as product lifecycles, supplier relationships, and market conditions evolve; the appropriate recalibration frequency depends on how quickly these underlying conditions are changing for a given business.

### Illustrative Diagram: Centralization Trade-off Curve

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300" font-family="sans-serif">
<text x="350" y="25" font-size="16" font-weight="bold" text-anchor="middle">Inventory Cost vs Number of Stocking Locations (svg_diagram)</text>
<line x1="70" y1="260" x2="650" y2="260" stroke="#333" stroke-width="1.5" />
<line x1="70" y1="260" x2="70" y2="60" stroke="#333" stroke-width="1.5" />
<text x="360" y="285" font-size="12" text-anchor="middle">Number of Stocking Locations</text>
<text x="30" y="160" font-size="12" text-anchor="middle" transform="rotate(-90, 30, 160)">Total Cost</text>
<path d="M 100 90 Q 250 130 400 175 Q 500 205 620 230" fill="none" stroke="#2c5f8a" stroke-width="2.5" />
<text x="150" y="80" font-size="11" fill="#2c5f8a">Safety Stock Cost (decreases)</text>
<path d="M 100 230 Q 250 200 400 160 Q 500 130 620 90" fill="none" stroke="#a02c2c" stroke-width="2.5" />
<text x="500" y="80" font-size="11" fill="#a02c2c">Transportation Cost (increases)</text>
<path d="M 100 175 Q 250 150 400 150 Q 500 155 620 170" fill="none" stroke="#3a8a3a" stroke-width="3" />
<text x="350" y="135" font-size="11" text-anchor="middle" fill="#3a8a3a">Total Cost (optimal point)</text>
<circle cx="400" cy="150" r="5" fill="#6a3fa0" />
</svg>

### Related Topics

- Multi-echelon inventory optimization (MEIO) methods
- Digital twins for demand forecasting and uncertainty quantification
- Warehouse and logistics network twins
- Supply chain risk simulation and resilience
- Square root law of inventory and network consolidation analysis
- Intermittent demand forecasting and inventory modeling
- Sales and Operations Planning (S&OP) integration