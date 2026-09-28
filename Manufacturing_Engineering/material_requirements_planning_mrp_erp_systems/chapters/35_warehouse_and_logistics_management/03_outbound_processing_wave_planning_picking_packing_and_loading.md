## Outbound Processing: Wave Planning, Picking, Packing, and Loading

### Overview

Outbound Processing encompasses the sequence of warehouse operations that convert a confirmed sales order, transfer order, or stock transport order into a physically shipped, system-relieved delivery. This process is the fulfillment-side counterpart to Inbound Processing, and functions as the terminal execution layer of the Order-to-Cash cycle: it governs how unrestricted stock is selected, consolidated, verified, and released to a carrier while maintaining synchronization with the delivery document, billing trigger, and — critically for MRP — the stock reduction that updates available quantity for subsequent net requirements calculations.

Where inbound processing determines *how stock enters* the system of record, outbound processing determines *how efficiently and accurately it exits*, and is typically the single largest labor cost center within warehouse operations.

### Key Points

- Outbound processing is triggered by a delivery-relevant document (Outbound Delivery, Transfer Order, or Stock Transport Order) generated from an upstream sales order, transfer requirement, or replenishment signal — it does not originate demand, it fulfills it
- **Wave Planning** is the batching and sequencing layer that groups individual delivery requirements into optimized, resource-schedulable execution units before picking begins — skipping wave planning (direct, order-by-order release) is viable only at low volume
- Picking, packing, and loading are logically sequential but can be physically parallelized or merged (e.g., pick-and-pack in one motion) depending on warehouse layout and order profile
- Goods Issue (GI) posting is the final system event in outbound processing — it relieves inventory, triggers billing-relevant status in O2C, and is the point at which stock formally leaves the MRP-visible unrestricted stock pool

### Process Stages

#### 1. Wave Planning

- Aggregates multiple outbound deliveries into a **wave** — a schedulable batch of picking work released to the floor together, based on criteria such as carrier cutoff time, shipping route/zone, priority (expedited orders), storage area, or order profile (single-line vs. multi-line orders)
- Wave release timing is typically driven backward from a **carrier pickup deadline**, ensuring picking, packing, and staging complete within the available window
- Wave sizing balances labor efficiency (larger waves enable batch/cluster picking efficiencies) against warehouse congestion and pick-face contention (excessively large waves overload staging areas)
- **Wave strategies**:
  - **Discrete Wave**: one order per pick, straightforward but lower labor efficiency
  - **Batch/Cluster Wave**: multiple orders picked simultaneously by one picker/cart, sorted at a downstream point (pick-to-cart, pick-and-sort)
  - **Zone Wave**: picker assigned to a fixed storage zone, picking their zone's items across multiple orders, which are consolidated downstream

#### 2. Picking

- **Discrete/Order Picking**: one picker completes one order end-to-end; simplest to manage, lowest travel efficiency for high-order-volume operations
- **Batch Picking**: one picker retrieves items for multiple orders in a single pick tour, using a cart with order-segregated totes; requires accurate pick-to-order allocation logic
- **Zone Picking**: warehouse divided into fixed zones, each picker works exclusively within their zone; orders spanning multiple zones require downstream consolidation
- **Wave + Zone + Batch combinations** are common in high-volume distribution centers, layering strategies to optimize both travel distance and consolidation complexity
- **Pick confirmation** (barcode/RFID scan or voice-pick confirmation) updates system quantity at the bin level in real time, decrementing available stock and generating exception alerts for short-picks (insufficient bin quantity found)
- **Pick sequencing** typically follows an optimized pick-path algorithm minimizing aisle traversal (e.g., serpentine/S-shape routing) rather than storage-bin numerical order

#### 3. Packing

- Picked items are consolidated, verified against the delivery document (pack verification/scan-pack), and packed into shipping units (cartons, pallets)
- **Pack station configuration** may include automated cartonization logic (system-recommended carton size/type based on item dimensions) to minimize dimensional weight shipping cost
- Packing generates **Handling Units (HUs)** or equivalent shipping-container identifiers, each carrying a unique license plate/barcode linking physical contents to the system delivery document — critical for downstream carrier scanning and proof-of-delivery reconciliation
- Multi-carton shipments require **HU hierarchy management** (e.g., cartons nested under a pallet HU) to maintain traceability through transit

#### 4. Staging and Load Building

- Packed shipping units are moved to a staging area organized by carrier, route, or dock door assignment, awaiting final loading
- **Load building** sequences HUs for loading in reverse-delivery order (last-loaded = first-delivered) for multi-stop routes, and validates weight/volume against vehicle capacity constraints

#### 5. Loading and Goods Issue

- Physical loading onto the outbound carrier, confirmed via scan at the dock door or loading point
- **Goods Issue (GI) posting** is the definitive system transaction: it reduces on-hand stock quantity, posts the corresponding financial movement (cost of goods sold recognition in most configurations), updates the delivery document status to "goods issued," and — in O2C-integrated systems — releases the billing-relevant flag enabling invoice creation
- Post-GI, the stock is no longer part of MRP's available-stock calculation; any remaining open demand against that material is now evaluated against post-issue inventory levels in the next MRP run

### Outbound Process Flow Diagram (svg_diagram)

```mermaid
flowchart TD
    A[Outbound Delivery Created svg_diagram] --> B[Wave Planning /Grouped by Carrier Cutoff, Zone, Priority]
    B --> C{Picking Strategy}
    C -- Discrete --> D[Order Picking]
    C -- Batch --> E[Multi-Order Cart Picking]
    C -- Zone --> F[Zone-Based Picking]
    D --> G[Pick Confirmation /Bin Stock Decremented]
    E --> G
    F --> G
    G --> H{Short Pick?}
    H -- Yes --> I[Exception /Backorder or Substitute]
    H -- No --> J[Packing /Pack Verification & HU Creation]
    J --> K[Staging /Carrier & Dock Assignment]
    K --> L[Load Building /Sequenced by Route]
    L --> M[Loading & Goods Issue /Stock Relieved, Billing Triggered]
```

### Key Metrics

| Metric | Definition |
| --- | --- |
| Pick Rate | Units or lines picked per labor hour — primary productivity KPI |
| Order Cycle Time | Elapsed time from wave release to Goods Issue |
| Short-Pick Rate | Percentage of pick lines with insufficient bin quantity at pick attempt |
| Dock-to-Stock / Wave-to-Ship | End-to-end throughput time for the outbound cycle |
| Fill Rate | Percentage of ordered quantity actually shipped complete |

### Example

A distribution center processes 800 orders for a 14:00 carrier cutoff. Wave Planning groups orders by carrier and route zone, releasing three waves at 08:00, 10:00, and 12:00, sized to balance picker capacity against staging area throughput.

The 08:00 wave uses **batch picking**: pickers retrieve items for 20 orders simultaneously via cart, sorted into order-specific totes at pick time using pick-to-light or RF-directed logic. Upon completing the pick tour, totes move to pack stations where each order is verified against its delivery document via barcode scan-pack, generating one Handling Unit per carton.

A short-pick occurs on one line (bin shows system quantity of 12, but physical count is 8) — the system generates a short-pick exception, the order is either partially shipped (triggering a backorder for the remaining 4 units, feeding into the next MRP run as unfulfilled demand) or held for a cycle-count correction if the discrepancy suggests a data-integrity issue rather than genuine stock depletion.

Completed HUs stage at the assigned dock door; at 13:30, load building sequences cartons for the delivery route (last-stop cartons loaded first), and loading confirmation triggers Goods Issue — relieving inventory and releasing the sales order for billing.

### [Inference] Practical Considerations

- Wave sizing is one of the most consequential and least intuitive configuration decisions in outbound operations: waves too small underutilize batch/cluster picking efficiency gains, while waves too large create downstream packing and staging bottlenecks that can paradoxically increase total cycle time despite higher pick-phase throughput [Unverified — optimal sizing is highly warehouse-specific and typically requires empirical tuning or simulation]
- Short-pick rate is a leading indicator of underlying inventory accuracy problems (cycle count discrepancies, un-posted goods movements) rather than a picking-process defect in isolation — treating short-picks purely as a labor/process issue without investigating root-cause data integrity often fails to reduce recurrence

### Related Topics

- Pick-Path Optimization Algorithms (Serpentine, Optimal TSP-based Routing)
- Handling Unit Management and License Plate Tracking
- Available-to-Promise (ATP) and Backorder Processing
- Carrier Integration and Small-Parcel Rate Shopping
- Cartonization and Dimensional Weight Optimization
- Labor Management Systems and Engineered Pick-Rate Standards
- Cross-Docking as an Outbound-Bypass Fulfillment Strategy