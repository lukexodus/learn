## Types of Inventory: Raw Material, WIP, Finished Goods, MRO, Pipeline, and Anticipation


### Overview

Inventory classification is the foundational framework for how an ERP system tracks, values, and plans materials as they move through the manufacturing and supply chain process. Different inventory types serve distinct functional purposes, carry different valuation and planning logic, and appear on different sides of the balance sheet and operational reports. Understanding these classifications is prerequisite to configuring accurate MRP planning parameters, inventory valuation methods, and warehouse management structures, since the ERP system must treat each type differently in terms of where it is planned, how it is costed, and what triggers its replenishment.

### The Core Inventory Classification Framework

```mermaid
flowchart LR
    A[Raw Material] --> B[Work-in-Process / WIP]
    B --> C[Finished Goods]
    D[MRO Inventory] -.->|Supports production but not consumed into product| B
    E[Pipeline Inventory] -.->|In transit between stages| A
    E -.-> C
    F[Anticipation Inventory] -.->|Held ahead of known future need| C
```

### 1. Raw Materials

**Definition**: Raw materials are purchased items that have not yet entered the production process — the unprocessed or minimally processed inputs that will be transformed, assembled, or consumed to create higher-level items.

**Key Points**

- Sourced externally from suppliers; typically the lowest level in the BOM structure (level-zero purchased items with no further BOM explosion beneath them).
- Valued at purchase cost (plus applicable landed costs such as freight, duty, and handling, depending on the organization's costing policy).
- Planning is typically governed by purchasing lead time and lot sizing rules on the item master (see Planning Attributes: Lead Time, Lot Size, Safety Stock, and Planning Policy).
- Raw material inventory levels are a common target for reduction initiatives (e.g., just-in-time delivery, vendor-managed inventory) since they represent capital tied up before any value-adding process has occurred.

**Example**

Steel coil, plastic resin pellets, electronic components (resistors, capacitors), fabric rolls, and chemical precursors are all typical raw materials — items purchased in their base form before any manufacturing transformation.

### 2. Work-in-Process (WIP)

**Definition**: WIP inventory represents items that have entered the production process but have not yet been completed as finished goods — material that has been issued to a work order and has undergone at least some processing, but remains incomplete.

**Key Points**

- WIP exists at intermediate BOM levels and within the physical production floor — it includes sub-assemblies awaiting further processing, partially completed units at any operation in a routing, and components that have been kitted or staged for an in-progress work order.
- WIP valuation is more complex than raw material or finished goods valuation because it must capture a *partial* accumulation of cost: the material cost of components consumed so far, plus the labor and overhead cost of operations already completed, but not costs for operations not yet performed.
- **WIP tracking granularity** varies by ERP configuration: some systems track WIP at a high level (aggregate value per open work order), while more sophisticated configurations track WIP by specific completed operation, enabling more precise partial-completion costing and better visibility into where bottlenecks or delays are occurring on the shop floor.
- Excessive WIP is a classic lean manufacturing waste category, since it represents capital tied up in incomplete goods, extends effective lead time, and can mask underlying process problems (a large WIP buffer between operations hides the impact of an upstream bottleneck).

**Formula — Partial WIP Valuation (Operation-Level Tracking)**

$$WIP\ Value = \sum (\text{Material Cost Issued}) + \sum_{\text{completed ops}} (\text{Labor} + \text{Overhead})$$

**Example**

A work order for 100 units has consumed $4,500 in material and completed 2 of 4 routing operations, with labor+overhead of $800 per operation:

$$WIP\ Value = \$4{,}500 + (2 \times \$800) = \$4{,}500 + \$1{,}600 = \$6{,}100$$

### 3. Finished Goods

**Definition**: Finished goods are completed items that have finished all production operations and are available for sale, shipment, or transfer — the output of the manufacturing process, ready to satisfy customer demand.

**Key Points**

- Valued at full standard (or actual) cost, incorporating the complete rolled-up material, labor, and overhead cost accumulated through the entire routing (see Standard Cost Roll-Up from the BOM).
- Planning for finished goods in make-to-stock environments typically relies on demand forecasting and safety stock policy, since production is completed in advance of a specific customer order.
- In make-to-order or assemble-to-order environments, finished goods inventory may be minimal or transient, since production is triggered directly by confirmed customer orders rather than held in anticipation.
- Finished goods inventory turnover and days-of-supply are common KPIs used to evaluate whether inventory levels are appropriately balanced against demand and service level targets.

### 4. MRO Inventory (Maintenance, Repair, and Operations)

**Definition**: MRO inventory consists of items used to support production and facility operations but that are not consumed into the product being manufactured — spare parts, maintenance supplies, tools, and consumables that keep equipment and facilities running.

**Key Points**

- Distinctly different planning logic from production materials: MRO items typically do not appear on any product BOM, so they are not driven by MRP's dependent-demand calculation; instead, they are usually planned via reorder point or min-max logic (independent demand), since their consumption is driven by equipment maintenance schedules or operational usage rather than production order volume.
- Includes: spare parts for production equipment, lubricants, safety supplies, cleaning supplies, office and facility maintenance materials, and replacement components for non-product-related equipment.
- Criticality classification matters significantly for MRO items — a critical spare part for a bottleneck machine may warrant very high safety stock or dedicated on-hand quantity despite low usage frequency, because the cost of an unplanned equipment stockout (production downtime) can vastly exceed the carrying cost of the spare part itself.
- MRO inventory is sometimes managed in a separate ERP module or inventory category from production materials, reflecting its distinct planning and criticality logic. [Inference: the degree of separation between MRO and production inventory management varies by ERP system and organizational practice; some organizations fully integrate MRO into the same item master and planning structure as production materials, while others use dedicated MRO/EAM (Enterprise Asset Management) modules.]

### 5. Pipeline Inventory

**Definition**: Pipeline inventory (also called in-transit inventory or transportation inventory) represents material that has left one location but has not yet arrived at its destination — goods physically in motion within the supply chain, whether between a supplier and the receiving plant, between plants in a multi-site network, or between a distribution center and a customer.

**Key Points**

- Pipeline inventory exists specifically because transportation is not instantaneous; the longer the transit time and the higher the shipment volume, the larger the pipeline inventory position at any given moment.
- Ownership and valuation responsibility for pipeline inventory depends on shipping terms (Incoterms) — under terms like FOB Origin, the buyer may own and must value the inventory while it is still in transit; under terms like FOB Destination, the seller retains ownership until arrival.
- MRP treats pipeline inventory as a **scheduled receipt** — a known, dated future addition to on-hand inventory — factored into the net requirements calculation just as an open purchase order or open production order would be:

$$\text{Net Requirement} = \text{Gross Requirement} - \text{On-Hand} - \text{Scheduled Receipts (incl. Pipeline)}$$

- Accurate pipeline visibility (via carrier tracking integration, advance shipment notices from suppliers) improves the precision of the scheduled receipt date used in this calculation, directly improving MRP output reliability.

### 6. Anticipation Inventory (Anticipation Stock)

**Definition**: Anticipation inventory is stock deliberately built up ahead of a known or expected future need that exceeds normal operating capacity or supply capability during the period when the need will occur — a proactive buffer built in advance of a predictable demand spike or supply constraint.

**Key Points**

- Distinct from safety stock: safety stock buffers against *uncertainty* (unpredictable variability in demand or supply), while anticipation inventory buffers against a *known, predictable* future condition (a seasonal demand peak, a planned plant shutdown, an anticipated supplier disruption, a planned price increase).
- Common triggers for building anticipation inventory: seasonal demand patterns (e.g., building holiday-season inventory during the preceding months when production capacity is not the constraint), planned facility shutdowns for maintenance (building ahead so customer demand can still be met during the downtime), anticipated labor strikes or supplier disruptions, and planned promotional events with predictable demand surges.
- Anticipation inventory decisions are typically driven by Sales & Operations Planning (S&OP) processes at a higher planning level than day-to-day MRP execution, since they require cross-functional judgment about future business conditions rather than purely algorithmic calculation from historical demand variability.

**Example**

A consumer goods manufacturer with a fixed production capacity anticipates a demand surge of 40% above normal during a six-week holiday season, but production capacity can only support a 15% increase during that window. The S&OP process directs building anticipation inventory during the preceding three months to cover the capacity gap during the peak period.

### Comparative Summary Table

| Inventory Type | Location in Process | Primary Planning Driver | Valuation Basis |
| --- | --- | --- | --- |
| Raw Material | Pre-production (purchased) | Purchasing lead time, lot sizing | Purchase cost + landed cost |
| WIP | Mid-production | Work order status, routing progress | Partial accumulated material + labor + overhead |
| Finished Goods | Post-production | Demand forecast, safety stock | Full standard/actual rolled-up cost |
| MRO | Supports production, not part of product | Reorder point, criticality classification | Purchase cost |
| Pipeline | In transit between any two points | Scheduled receipt logic | Cost basis per shipping terms/ownership rules |
| Anticipation | Pre-built ahead of known future need | S&OP judgment, seasonal/planned event forecasting | Same as finished goods/raw material depending on stage held |

### Interaction Across Inventory Types in Planning

```mermaid
flowchart TD
    A[Supplier Ships Raw Material] --> B[Pipeline Inventory - In Transit]
    B --> C[Raw Material Inventory - Received]
    C --> D[Issued to Work Order]
    D --> E[WIP Inventory]
    E --> F[Operations Complete]
    F --> G[Finished Goods Inventory]
    H[MRO Inventory] -.->|Supports equipment used in| D
    G --> I{Demand Pattern}
    I -->|Predictable seasonal surge known in advance| J[Anticipation Inventory Built Ahead]
    I -->|Normal variable demand| G
```

### Common Pitfalls

- **Treating MRO items with the same planning logic as production materials**: Applying dependent-demand MRP logic to items that have no BOM relationship to any product, when reorder point or criticality-based planning is more appropriate.
- **Underestimating pipeline inventory visibility gaps**: Relying on static, unvalidated lead time assumptions for scheduled receipts rather than actual shipment tracking data, causing MRP's net requirement calculation to be based on stale or inaccurate receipt date assumptions.
- **Confusing anticipation inventory with safety stock in planning policy**: Using a single blended buffer calculation that doesn't distinguish between uncertainty-driven safety stock and known-future-event-driven anticipation inventory, potentially under-building for a known seasonal peak while over-carrying safety stock during normal periods, or vice versa.
- **Excessive WIP masking process problems**: Allowing large WIP buffers to accumulate between operations, which can hide the true impact of bottlenecks or quality issues at upstream operations — a classic lean manufacturing observation about the relationship between inventory buffers and visibility into process problems.
- **Inconsistent inventory type classification across reporting**: Different reports or system modules classifying borderline items (e.g., a partially processed item awaiting outside processing) inconsistently as either WIP or in-transit/pipeline inventory, causing reconciliation difficulties between inventory valuation reports and physical inventory counts.
- **No formal governance over anticipation inventory build/liquidation decisions**: Anticipation stock built without a clear plan for how and when it will be consumed or liquidated after the anticipated event passes, risking it becoming effectively obsolete excess inventory if the anticipated demand or disruption doesn't materialize as expected.

### Related Topics

- Planning Attributes: Lead Time, Lot Size, Safety Stock, and Planning Policy
- Standard Cost Roll-Up from the BOM
- Manufacturing Lead Time Components
- Inventory Valuation Methods (Standard, Actual, Moving Average, FIFO)
- Sales & Operations Planning (S&OP)
- Reorder Point vs. MRP-Planned Items
- Lean Manufacturing and WIP Reduction
- Cycle Counting and Inventory Record Accuracy