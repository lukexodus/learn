## Pull Based Replenishment versus Forecast Based Push


### Two Fundamentally Different Inventory Logics

Forecast-based push and pull-based replenishment represent opposing answers to a single question: what triggers the decision to produce or ship inventory? Push systems answer this by predicting future demand and manufacturing or shipping ahead of that predicted demand. Pull systems answer it by replenishing only what has actually been consumed, triggered by real, observed consumption events rather than a forecast. Constraint Theory's application to distribution and supply chain — commonly implemented as TOC Replenishment or Dynamic Buffer Management in this context — is built on the pull principle, extending the same Drum-Buffer-Rope logic used in production scheduling to inventory positioning across a distribution network.

### Forecast-Based Push: Mechanics

In a push system, each node in the supply chain (factory, regional distribution center, retail location) independently forecasts its own future demand, typically over a period of weeks to months, and orders or produces inventory to meet that forecast plus a safety-stock margin:

$$\text{Order Quantity} = \text{Forecasted Demand} + \text{Safety Stock} - \text{Current Inventory}$$

Each node's forecast is generated somewhat independently, often based on its own historical sales pattern at that location, and orders flow upstream (retail to distribution center to factory) based on these independently generated forecasts rather than on synchronized, real-time consumption data.

### Why Forecast-Based Push Systematically Underperforms Under Variable Demand

**Forecast error compounds with distance from point of consumption.** A forecast made further upstream in the supply chain (e.g., the factory forecasting total regional demand months ahead) is inherently less accurate than a forecast made close to the actual point of sale, because it aggregates more uncertainty across more downstream variability sources — yet push systems frequently place the largest, most committed production/ordering decisions at exactly this least-accurate forecasting point.

**The Bullwhip Effect** amplifies small demand fluctuations at the point of consumption into progressively larger swings as orders propagate upstream through independent forecasting and reordering decisions at each node:

$$\text{Order Variance at Node}_n > \text{Order Variance at Node}_{n-1}$$

Each node, reacting to its own local order pattern rather than true end-consumer demand, tends to over-order during upswings (to avoid stockout, sometimes compounded by order batching or promotional distortion) and under-order during downswings, and each layer of independent forecasting adds its own amplification.

**Inventory misallocation across the network** results from each location optimizing its own forecast independently: one location can be severely overstocked on a SKU while another location, selling the identical SKU to a similar customer base, is stocked out — because push allocates inventory according to forecast at order time, not according to where actual consumption is currently occurring.

### Pull-Based Replenishment: Mechanics

In a pull system, inventory is held primarily at a strategic buffer point (commonly upstream, close to the factory or a central distribution hub, rather than dispersed across every downstream location) and released to downstream locations only in response to actual consumption — a sale, a withdrawal, a confirmed order — replenishing exactly what left the system, ideally on a short, frequent cycle.

$$\text{Replenishment Order} = \text{Actual Units Consumed Since Last Replenishment Cycle}$$

This is structurally the same Rope logic used in production Drum-Buffer-Rope: material (here, inventory) moves in response to actual downstream pull, not a pre-built schedule or forecast pushed from upstream.

### Buffer Positioning: The Core Structural Difference

TOC Replenishment concentrates inventory as a single, centrally held buffer (or a small number of strategically positioned buffers) rather than distributing full safety stock at every downstream node. This works specifically because aggregated demand across multiple downstream locations is statistically more stable (lower coefficient of variation) than any single location's demand viewed in isolation — a direct consequence of the statistical law that variance of a sum grows more slowly than the sum of variances for independent or weakly correlated demand streams.

$$\sigma_{aggregate} < \sum_{i=1}^{n} \sigma_i$$

A single upstream buffer sized against aggregate demand variability can therefore protect the same overall service level using substantially less total inventory than the sum of individually forecasted safety stocks that a push system would require at each downstream node.

### Comparison Table

| Dimension | Forecast-Based Push | Pull-Based Replenishment (TOC) |
| --- | --- | --- |
| Trigger | Predicted future demand | Actual observed consumption |
| Inventory location | Distributed across every downstream node | Concentrated at strategic upstream buffer |
| Forecasting horizon required | Long (weeks/months ahead) | Short or none — reacts to real consumption |
| Bullwhip exposure | High — amplifies through each independent forecast layer | Low — replenishment tied directly to actual sell-through |
| Total system inventory for a given service level | Higher (aggregated independent safety stocks) | Lower (single buffer sized against aggregate variability) |
| Responsiveness to demand shift | Slow — requires forecast revision and order-cycle lag | Fast — buffer status reflects real-time consumption |
| Replenishment frequency | Typically periodic, often batch-sized to minimize order frequency | Frequent, small, continuous replenishment cycles preferred |

### Worked Illustration of the Aggregation Benefit

Three retail locations each independently carry safety stock sized to their own demand variability (standard deviation of 15 units/week each, uncorrelated):

$$\text{Push total safety stock} \approx 3 \times (z \times 15) = 45z$$

Under pull-based aggregation, if the three locations' demand streams are independent, the combined standard deviation is:

$$\sigma_{aggregate} = \sqrt{15^2 + 15^2 + 15^2} = \sqrt{675} \approx 25.98$$



$$\text{Pull central buffer} \approx z \times 25.98$$

For the same service-level multiplier $z$, the pull system's required buffer (≈26 units-equivalent) is substantially smaller than the sum of three independently sized push safety stocks (45 units-equivalent) — roughly a 42% reduction in this illustrative case, achieved purely through aggregation and centralization rather than any change in underlying demand.

### Diagram: Push vs. Pull Flow Structure

```mermaid
flowchart TD
    subgraph Push System
        F1[Factory: forecasts demand,<br/>produces to forecast] --> D1[DC: forecasts demand,<br/>orders to own forecast]
        D1 --> R1[Retail: forecasts demand,<br/>orders to own forecast]
        R1 -.->|Actual sale, weakly linked<br/>to upstream forecast| C1[Consumer]
    end

    subgraph Pull System
        C2[Consumer: actual sale] -->|Triggers replenishment| R2[Retail: pulls exactly<br/>what was consumed]
        R2 -->|Rope: consumption signal<br/>travels upstream immediately| D2[Central Buffer:<br/>sized to aggregate variability]
        D2 -->|Replenishes retail<br/>based on real consumption| R2
        D2 -->|Production triggered by<br/>buffer consumption, not forecast| F2[Factory]
    end
```

### When Forecast-Based Push Remains Appropriate

Pull-based replenishment is not universally superior in every context. [Inference] Push retains practical advantages in situations where replenishment lead time is very long relative to the demand cycle (making real-time pull signals arrive too late to act on meaningfully), where products are highly seasonal or promotional with genuinely predictable, non-stationary demand patterns that a well-constructed forecast can capture better than a reactive buffer, or where minimum order quantities and production batch economics make frequent small pull-triggered replenishment cycles impractical. In these cases, forecast quality and batch-economics optimization remain the more relevant levers than a pull conversion, though even here, TOC practice generally recommends holding buffer stock as far downstream-adjacent as lead times allow, minimizing the portion of the chain still dependent on long-horizon forecast accuracy.

### Related Topics

- Buffer sizing methods and dynamic buffer trimming
- Dynamic Buffer Sizing Over Time
- The Market Constraint as the System Drum
- Order Based Release and the Full Kit Concept
- Aggregation and the statistical benefit of centralized inventory buffers