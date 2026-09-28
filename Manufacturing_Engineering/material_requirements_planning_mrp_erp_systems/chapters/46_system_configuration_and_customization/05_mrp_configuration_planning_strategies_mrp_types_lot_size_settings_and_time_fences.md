## MRP Configuration: Planning Strategies, MRP Types, Lot Size Settings, and Time Fences


### Definition and Purpose

MRP (Material Requirements Planning) Configuration is the set of Implementation Guide activities and material master parameter settings that govern how the ERP system calculates net requirements, generates planned orders and purchase requisitions, and sequences production or procurement to meet demand. It represents the detailed, material-level configuration layer beneath the broader Production Planning Configuration activities, and directly determines the behavior of the periodic or continuous planning run that drives supply chain execution.

Because MRP behavior emerges from the interaction of multiple parameters set at the material master level (planning strategy, MRP type, lot size, time fences) rather than a single configuration screen, MRP Configuration is frequently the logistics domain requiring the most iterative validation through Conference Room Pilot cycles before parameters are considered production-ready.

### Position in the Implementation Lifecycle

```mermaid
flowchart LR
    A[Production Planning Configuration] --> B[MRP Configuration]
    B --> C[Material Master Parameter Assignment]
    C --> D[Conference Room Pilot Validation]
    D --> E{Parameters Validated?}
    E -->|No| C
    E -->|Yes| F[Cutover / Go-Live]
```

### Core MRP Configuration Components

```mermaid
flowchart TD
    MRP[MRP Configuration] --> PS[Planning Strategies]
    MRP --> MT[MRP Types]
    MRP --> LS[Lot Size Settings]
    MRP --> TF[Time Fences]
```

### Planning Strategies

A planning strategy defines the fundamental relationship between forecasted (planned independent) demand and actual customer orders, determining whether and how production/procurement is triggered ahead of firm demand.

**Common Planning Strategy Categories:**

| Strategy Category | Description | Typical Use Case |
| --- | --- | --- |
| Make-to-Stock (Forecast-Based) | Production/procurement driven by forecast, independent of individual customer orders | High-volume standard products with predictable demand |
| Make-to-Order | Production triggered only upon receipt of a specific customer sales order | Customized or low-volume, high-value products |
| Planning with Final Assembly | Components planned to forecast; final assembly triggered by actual customer order | Products with long lead-time components but fast final configuration (e.g., configurable equipment) |
| Planning without Final Assembly | Forecast drives planning at a planning level distinct from the sales level, common in make-to-order environments needing anticipatory component planning | Complex products where full forecast-to-SKU-level planning is impractical |

```mermaid
flowchart TD
    A[Demand Signal] --> B{Planning Strategy}
    B -->|Make-to-Stock| C[Forecast Consumed by Sales Orders]
    B -->|Make-to-Order| D[Sales Order Directly Triggers Planning]
    B -->|Planning with Final Assembly| E[Components to Forecast, Assembly to Order]
```

**Key Points**

- Planning strategy selection is a direct configuration realization of the demand fulfillment approach decided during Business Process Workshops and Solution Architecture Design; changing planning strategy for a material after significant transaction history exists is generally disruptive, since it changes how existing planned and firmed orders are interpreted
- A single organization commonly uses different planning strategies across its material portfolio (e.g., make-to-stock for standard catalog items, make-to-order for custom-configured items), requiring careful mapping between material master data governance and planning strategy assignment rather than a single global default

### MRP Types

The MRP type is a material master parameter that determines the specific planning procedure applied to a given material during the planning run — whether requirements are calculated dynamically, triggered by a simple reorder point, or excluded from automatic planning entirely.

**Common MRP Type Categories:**

| MRP Type | Procedure | Typical Use Case |
| --- | --- | --- |
| Deterministic/MRP Proper | Net requirements calculated based on actual and forecasted demand, exploded through BOM levels | Components with dependent demand from parent assemblies |
| Reorder Point Planning | Replenishment triggered when stock falls below a defined reorder point threshold | Low-value, steady-consumption items (e.g., MRO/consumable supplies) |
| Forecast-Based Planning | Planning driven purely by statistical or manually entered forecast, without formal dependent-demand explosion | Independent-demand finished goods with less BOM complexity |
| No Planning (Manual) | Material excluded from automatic planning run; procurement/production triggered manually | Very low-volume, non-critical, or obsolete materials |

**Key Points**

- MRP type assignment should generally follow a value/volume classification approach (commonly an ABC or XYZ classification of materials by value and demand variability) rather than being assigned uniformly across the entire material master, since applying full deterministic MRP to low-value, stable-consumption items is disproportionate to their planning complexity relative to the transactional overhead involved
- Reorder point calculation itself depends on safety stock, average consumption, and replenishment lead time parameters that must be separately maintained and periodically reviewed — a static reorder point becomes inaccurate as actual consumption patterns drift

### Lot Size Settings

Lot size procedures determine how the calculated net requirement quantity is converted into an actual planned order or purchase requisition quantity — whether exactly matching the requirement, rounded to a fixed batch size, or accumulated across multiple periods.

**Common Lot Size Procedure Categories:**

| Lot Size Procedure | Description | Trade-off |
| --- | --- | --- |
| Lot-for-Lot (Exact Requirement) | Order quantity exactly matches net requirement for each period | Minimizes inventory holding cost; may increase order/setup frequency |
| Fixed Lot Size | Order quantity is always a predetermined fixed amount, regardless of exact requirement | Simplifies procurement/production batching; may create excess or insufficient coverage per period |
| Period Lot Sizing (Daily/Weekly/Monthly) | Requirements across a defined period are accumulated into a single combined order | Reduces order/setup frequency at the cost of higher average inventory |
| Optimum Lot Sizing (e.g., Economic Order Quantity-based) | System calculates an optimal order quantity balancing ordering cost against holding cost | Requires accurate cost parameter input to be effective |

**Economic Order Quantity Reference Formula** (a common analytical basis for optimum lot sizing logic):

$$EOQ = \sqrt{\frac{2DS}{H}}$$

Where $D$ is annual demand, $S$ is the fixed cost per order/setup, and $H$ is the annual holding cost per unit.

**Key Points**

- Lot size procedure selection directly interacts with planning strategy and MRP type: a fixed lot size on a make-to-order material with highly variable demand can produce systematic over- or under-coverage, since the lot size procedure does not "know" the underlying demand variability pattern it is being applied against
- Rounding values and minimum/maximum lot size parameters are commonly layered on top of the base lot size procedure to reflect practical constraints (e.g., a supplier's minimum order quantity, or a production batch's minimum economical run size)

### Time Fences

Time fences define protected planning horizons during which the system restricts or modifies automatic planning changes, balancing planning stability (protecting near-term execution from disruptive replanning) against planning responsiveness (allowing the system to react to genuine demand changes).

**Common Time Fence Types:**

| Time Fence Type | Description | Purpose |
| --- | --- | --- |
| Planning Time Fence | Period during which the system will not automatically create or reschedule planned orders without planner review | Protects near-term production/procurement commitments from system-driven disruption |
| Firming Type | Determines whether orders within the time fence are automatically "firmed" (converted from flexible planned orders to fixed commitments) | Provides execution stability for orders about to be released |
| Frozen Zone | The most rigid near-term period in which no automatic system changes are permitted at all | Protects imminent execution (e.g., today's production schedule) from any automated disruption |

```mermaid
flowchart LR
    subgraph Frozen["Frozen Zone (No Changes)"]
        A[Today]
    end
    subgraph PTF["Planning Time Fence (Review Required)"]
        B[Near-Term Horizon]
    end
    subgraph Open["Open Planning Horizon (Full Automatic Replanning)"]
        C[Longer-Term Horizon]
    end
    Frozen --> PTF --> Open
```

**Key Points**

- Time fence length represents a direct trade-off: too short a planning time fence exposes near-term execution to disruptive automatic replanning; too long a planning time fence delays the system's ability to react to genuine, legitimate demand changes, potentially causing stockouts or excess inventory
- Time fence configuration should be aligned with actual supplier lead times and internal production lead times documented during Business Process Workshops, rather than set to an arbitrary default value, since a time fence shorter than genuine procurement lead time provides no real execution protection

### Parameter Interaction Example

The four parameter categories interact to produce overall planning behavior; misalignment between them is a common source of planning instability discovered during Conference Room Pilot validation.

| Material | Planning Strategy | MRP Type | Lot Size | Time Fence | Rationale |
| --- | --- | --- | --- | --- | --- |
| Finished Good A (High Volume) | Make-to-Stock | Forecast-Based | Period Lot Size (Weekly) | 2 weeks | Stable demand, batching reduces changeover frequency |
| Component B (Critical, Long Lead Time) | Dependent Demand from A | Deterministic MRP | Lot-for-Lot | 4 weeks (matches supplier lead time) | Minimize excess inventory of expensive component |
| MRO Supply C (Low Value) | N/A | Reorder Point | Fixed Lot Size | None | Low planning overhead appropriate to low value |
| Custom Product D | Make-to-Order | No Planning (Manual) | N/A | N/A | Order-specific, no forecast basis |

### Validation Through Conference Room Pilot

**Key Points**

- MRP parameter settings are difficult to fully validate through static requirement review alone, since planning behavior only becomes apparent when the planning run is executed against realistic, multi-period demand and supply data
- Conference Room Pilot cycles for MRP typically involve loading representative historical or simulated demand data, executing the planning run, and having planners review resulting planned orders for reasonableness before parameters are finalized
- Iterative tuning across multiple CRP cycles is the norm rather than the exception for MRP parameters, distinguishing this configuration domain from more deterministic areas like Enterprise Structure Configuration where correct values can typically be determined analytically in a single pass

### Common Pitfalls

- Applying uniform MRP type and lot size settings across the entire material portfolio without value/volume-based differentiation, creating disproportionate planning overhead for low-value items
- Setting time fences shorter than actual supplier or production lead times, providing no genuine protection against disruptive near-term replanning
- Finalizing MRP parameters based solely on theoretical analysis without Conference Room Pilot validation against realistic demand data
- Misaligning lot size procedure with genuine demand variability pattern (e.g., fixed lot sizing applied to highly variable make-to-order demand)
- Failing to periodically review and recalibrate reorder points and forecast parameters as actual consumption patterns drift from initial assumptions

**Next Steps**

- Logistics Configuration
- Fit Gap Analysis Techniques
- Bill of Material and Routing Configuration
- Demand Forecasting Methods and Statistical Models
- Inventory Optimization and Safety Stock Calculation
- Master Data Configuration and Governance