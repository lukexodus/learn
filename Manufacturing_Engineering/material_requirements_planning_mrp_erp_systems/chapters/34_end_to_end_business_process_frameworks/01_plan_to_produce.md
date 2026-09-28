## Plan to Produce

<syllabot_broad_topic/>

### Overview

Plan to Produce (P2Produce, sometimes called Plan-to-Manufacture or Demand-to-Deliver depending on the framework vendor) is the end-to-end business process spanning demand forecasting through finished goods completion. It integrates demand planning, supply/production planning, materials requirements planning (MRP), shop floor execution, and quality management into a single connected value chain, functioning as the manufacturing-side counterpart to Procure-to-Pay and Order-to-Cash.

### Key Points

- Plan to Produce begins with **demand signals** (sales forecasts, actual orders, or a combination under different planning strategies) and ends with **finished goods available for sale or shipment**, with production execution as the core transformation step in between.
- The process integrates multiple planning horizons: **long-term** (sales & operations planning, capacity strategy), **medium-term** (master production scheduling, MRP), and **short-term** (shop floor scheduling, dispatch).
- **Make-to-Stock (MTS)**, **Make-to-Order (MTO)**, **Assemble-to-Order (ATO)**, and **Engineer-to-Order (ETO)** are the four dominant production strategies, each shifting the point at which customer demand actually drives production versus forecast-driven inventory building.
- **Materials Requirements Planning (MRP)** is the calculation engine that translates a production plan into specific, time-phased purchase and production orders for every component and raw material in the bill of materials.
- Plan to Produce connects directly to both Procure-to-Pay (raw material/component sourcing) and Order-to-Cash (finished goods availability driving sales order fulfillment), making it the structural bridge between these two other end-to-end processes.

### Plan to Produce Process Flow

```mermaid
flowchart TD
    A[Demand Forecast / Sales Orders] --> B[Sales and Operations Planning - S&OP]
    B --> C[Aggregate Demand-Supply Balance at Business Unit Level]
    C --> D[Master Production Schedule - MPS Created]
    D --> E[Materials Requirements Planning - MRP Run]
    E --> F{Component Type}
    F -->|Purchased Component| G[Purchase Requisition Generated]
    F -->|Manufactured Component/Sub-Assembly| H[Planned Production Order Generated]
    G --> I[Feeds into Procure-to-Pay Process]
    H --> J[Production Order Released to Shop Floor]
    J --> K[Work Center Scheduling / Dispatch]
    K --> L[Material Issue to Production]
    L --> M[Production Execution - Operations Performed]
    M --> N[In-Process Quality Checks]
    N -->|Pass| O[Operation Confirmation Posted]
    N -->|Fail| P[Rework or Scrap Processing]
    O --> Q{All Operations Complete?}
    Q -->|No| K
    Q -->|Yes| R[Final Quality Inspection]
    R -->|Pass| S[Goods Receipt to Finished Goods Inventory]
    R -->|Fail| P
    S --> T[Production Order Settlement - Cost Variance Calculated]
    S --> U[Finished Goods Available for Order-to-Cash Fulfillment]
```

### Production Strategy Comparison

| Strategy | Trigger for Production | Inventory Held | Lead Time to Customer | Typical Industries |
| --- | --- | --- | --- | --- |
| Make-to-Stock (MTS) | Forecast/planned stock levels | Finished goods | Shortest — ships from existing stock | Consumer goods, retail |
| Assemble-to-Order (ATO) | Customer order, using pre-built components/modules | Sub-assemblies/components | Moderate — final assembly only | Computers, industrial equipment with configurable options |
| Make-to-Order (MTO) | Customer order, full production from raw materials | Raw materials only | Longer — full production cycle | Custom furniture, specialty machinery |
| Engineer-to-Order (ETO) | Customer order, including design/engineering | Minimal, project-specific | Longest — design plus production | Construction, shipbuilding, large capital equipment |

### Planning Horizon Layers

**Sales & Operations Planning (S&OP)**

- A recurring (typically monthly) executive-level process balancing aggregate demand and supply plans across the business, reconciling sales forecasts, production capacity, financial targets, and inventory strategy at a family/category level rather than individual SKU detail.

**Master Production Schedule (MPS)**

- Translates the S&OP-approved aggregate plan into a specific, time-phased schedule of what finished products (or key sub-assemblies) will be produced and when, at the individual item level.

**Materials Requirements Planning (MRP)**

- Explodes the MPS through each item's Bill of Materials (BOM) to calculate exact quantities and timing for every component, raw material, and sub-assembly required, net of existing inventory and open orders.

**Shop Floor Scheduling/Dispatch**

- The shortest-horizon layer, sequencing specific production orders onto specific work centers/machines based on capacity, priority, and setup optimization considerations.

### MRP Calculation Logic

$$\text{Net Requirement} = \text{Gross Requirement} + \text{Safety Stock} - \text{On-Hand Inventory} - \text{Scheduled Receipts}$$

Where gross requirement is derived from the MPS (for top-level items) or from exploding a parent item's requirement through its BOM (for components), and the calculation cascades through every BOM level, offsetting each requirement backward by the item's lead time to determine when a purchase or production order must be released.

### Example — MRP Explosion

A company plans to produce 500 units of a finished product (Product X) in Week 6, per the MPS. Product X's Bill of Materials requires 2 units of Component A per finished unit, with Component A having a 2-week procurement lead time.

**Gross requirement for Component A:**

$$500 \text{ units} \times 2 = 1,000 \text{ units of Component A needed by Week 6}$$

**Current position**: 150 units on hand, 200 units on an open purchase order scheduled to arrive Week 4.

$$\text{Net Requirement} = 1,000 - 150 - 200 = 650 \text{ units}$$

**Order release timing** (working backward from the Week 6 need date by the 2-week lead time):

$$\text{Order Must Be Released by} = \text{Week 6} - 2 \text{ weeks} = \text{Week 4}$$

MRP therefore generates a planned purchase requisition for 650 units of Component A, flagged to be released (converted to an actual purchase order) no later than Week 4 to ensure availability by the Week 6 production need date. If this component itself has sub-components, the same net requirement and lead-time offset logic cascades further down through each additional BOM level.

### Bill of Materials (BOM) and Routing

- **Bill of Materials (BOM)**: the structured, often multi-level list of every raw material, component, and sub-assembly required to produce one unit of a parent item, forming the backbone of the MRP explosion calculation.
- **Routing**: defines the sequence of operations, work centers, and standard time required to actually manufacture the item, driving both capacity planning and shop floor scheduling.
- **Phantom assemblies**: a BOM structuring technique for sub-assemblies that are never actually stocked (they're consumed immediately into the next level), allowing MRP to explode through them without generating a separate planned order for the phantom item itself.

### Production Execution and Shop Floor Control

```mermaid
flowchart TD
    A[Production Order Released] --> B[Material Availability Check]
    B -->|Available| C[Material Staged/Issued to Shop Floor]
    B -->|Shortage| D[Expedite or Reschedule Order]
    C --> E[Operation 1 Executed at Work Center]
    E --> F[Time/Quantity Confirmation Posted]
    F --> G{Quality Check Required at This Operation?}
    G -->|Yes| H[In-Process Inspection]
    G -->|No| I[Move to Next Operation]
    H -->|Pass| I
    H -->|Fail| J[Rework Order or Scrap Posting]
    I --> K{More Operations Remaining?}
    K -->|Yes| E
    K -->|No| L[Final Operation Confirmed]
    L --> M[Goods Receipt to Finished Goods Warehouse]
    M --> N[Production Order Technically Complete]
    N --> O[Order Settlement - Actual Cost vs Standard Cost Variance]
```

### Production Cost and Variance Analysis

At production order settlement, actual costs incurred (material, labor, overhead) are compared against standard costs to isolate variances:

$$\text{Total Production Variance} = \text{Actual Cost} - \text{Standard Cost}$$

This total variance is typically decomposed into distinct sub-variances for management analysis:

| Variance Type | Formula | Interpretation |
| --- | --- | --- |
| Material Usage Variance | (Actual Qty − Standard Qty) × Standard Price | Measures efficiency of material consumption, independent of price |
| Material Price Variance | (Actual Price − Standard Price) × Actual Qty | Measures procurement pricing performance (see Purchase Price Variance) |
| Labor Efficiency Variance | (Actual Hours − Standard Hours) × Standard Rate | Measures labor productivity against standard time estimates |
| Labor Rate Variance | (Actual Rate − Standard Rate) × Actual Hours | Measures wage rate deviation from standard |
| Overhead Volume Variance | Based on actual production volume vs. planned capacity utilization | Measures the impact of over/under-utilizing fixed capacity |

### Quality Management Integration

- **Incoming inspection**: quality checks on raw materials/components at goods receipt, before they're available for production consumption — a control point shared with the Procure-to-Pay process.
- **In-process inspection**: quality checks at defined points within the routing, catching defects before additional value (labor, further materials) is added to a defective unit.
- **Final inspection**: quality confirmation before finished goods are received into inventory and become available for sale, often required for regulated industries (pharmaceuticals, aerospace, food) as a compliance checkpoint rather than solely a quality-optimization practice.
- **Statistical Process Control (SPC)**: ongoing monitoring of process variation using control charts and control limits, used to detect process drift before it produces defective output, particularly in high-volume repetitive manufacturing.

### Connection to Procure-to-Pay and Order-to-Cash

```mermaid
flowchart LR
    A[Order-to-Cash: Demand Signal] --> B[Plan to Produce: S&OP / MPS / MRP]
    B --> C[Procure-to-Pay: Purchase Requisitions for Materials]
    C --> D[Materials Received into Inventory]
    D --> B
    B --> E[Production Execution]
    E --> F[Finished Goods Inventory]
    F --> A
```

Plan to Produce functions as the connective tissue between the two other major end-to-end processes: demand originating in Order-to-Cash (sales forecasts and confirmed orders) drives the planning calculations, MRP output generates the purchase requisitions that feed into Procure-to-Pay, and the resulting finished goods flow back into Order-to-Cash as available-to-promise inventory for customer order fulfillment.

### Common Implementation Challenges

- **Forecast accuracy and bullwhip effect**: demand variability amplifies as it propagates backward through multi-tier BOMs and supply chains, causing component-level order volatility far exceeding actual end-customer demand fluctuation — a well-documented systemic planning challenge rather than a simple forecasting error.
- **Capacity constraint conflicts**: MRP's standard logic assumes infinite capacity at each work center unless paired with finite capacity scheduling/capable-to-promise functionality, meaning a technically "feasible" MRP-generated plan may not actually be executable given real machine and labor constraints.
- **Master data quality dependency**: inaccurate BOMs, routings, or lead times propagate directly into flawed MRP output, making master data governance a foundational (if less visible) requirement for reliable planning output.
- **Planning nervousness**: frequent re-planning runs can generate constantly shifting order quantities and dates for the same underlying requirement as minor input changes ripple through the calculation, requiring dampening/firming logic to avoid excessive shop floor disruption from planning "noise."

### System Implementation Notes

- **SAP PP/MRP**: Materials Requirements Planning is executed via `MD01`/`MD02` (MRP run), with production orders managed through `CO01`-series transactions; S&OP capability is increasingly delivered through SAP Integrated Business Planning (IBP) rather than legacy APO.
- **Oracle Fusion**: Supply Planning Cloud handles MRP and S&OP-level planning, integrated with Manufacturing Cloud for shop floor execution and Oracle Quality Management for inspection workflows.
- **Microsoft Dynamics 365**: Master planning and MRP calculations are handled within Supply Chain Management, with production control and routing management supporting discrete, process, and lean manufacturing execution modes.
- **Advanced Planning Systems (APS)** (e.g., Kinaxis RapidResponse, o9 Solutions, Blue Yonder): Often layered on top of core ERP MRP for organizations requiring more sophisticated, capacity-constrained, scenario-based planning than standard infinite-capacity MRP logic provides natively. [Inference: this comparative positioning reflects common industry practice for complex, high-variability manufacturing and supply chain environments rather than a universal requirement for all manufacturers.]

### Conclusion

Plan to Produce integrates demand signals, multi-horizon planning, materials calculation, and shop floor execution into the manufacturing core of an ERP-driven business, translating what the market wants into what gets physically built and when. Its effectiveness depends on the interaction of several layers working together — accurate master data feeding reliable MRP calculations, realistic capacity awareness preventing infeasible plans, and disciplined quality checkpoints ensuring the finished goods that eventually flow into Order-to-Cash actually meet specification — making it as much an integration and data-governance challenge as a scheduling one.

### Related Topics

- Materials Requirements Planning (MRP) Calculation Logic
- Sales and Operations Planning (S&OP) Process Design
- Bill of Materials (BOM) and Routing Master Data Management
- Make-to-Stock vs. Make-to-Order vs. Engineer-to-Order Strategies
- Production Order Variance Analysis (Material, Labor, Overhead)
- Finite Capacity Scheduling and Capable-to-Promise Integration
- Bullwhip Effect and Demand Planning Accuracy
- Statistical Process Control and Quality Management Integration