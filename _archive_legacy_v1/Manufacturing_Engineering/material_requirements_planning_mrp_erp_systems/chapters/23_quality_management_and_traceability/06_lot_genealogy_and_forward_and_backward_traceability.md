## Lot Genealogy and Forward and Backward Traceability

### Overview

Lot genealogy is the ERP/MRP mechanism for recording and reconstructing the complete parent-child lineage of every batch, lot, or serialized unit as it moves through procurement, production, and distribution. It underpins **backward traceability** (tracing a finished good back to its component lots and suppliers) and **forward traceability** (tracing a raw material lot forward to every finished good and customer it touched). This capability is mandatory in regulated industries — pharmaceuticals, food and beverage, aerospace, automotive, medical devices — and is central to recall management, quality investigations, and regulatory compliance (e.g., FDA 21 CFR Part 11, FSMA 204, IATF 16949).

### Core Concepts

#### Lot/Batch Control

A **lot** (or batch) is a defined quantity of material produced under uniform conditions, assigned a unique identifier at receipt or production. ERP systems enforce lot control at the item level — once an item is flagged as lot-controlled, every inventory transaction (receipt, issue, transfer, consumption) must reference a lot number.

#### Genealogy Record Structure

Genealogy is built from **where-used** (backward) and **where-consumed** (forward) links captured at each transaction. The core data entities are:

- **Lot Master**: Lot number, item, quantity, status, expiration/manufacture date, supplier lot reference.
- **Lot Transaction History**: Every movement (receipt, issue to production, transfer, adjustment, shipment) tied to a lot.
- **Production Order Consumption Record**: Links component lots consumed to the parent lot/serial produced (the backflush or manual issue record).
- **Genealogy/Pedigree Table**: A derived or queryable structure that traverses these links to reconstruct the full tree.

#### Serial vs. Lot Traceability

- **Lot Traceability**: Tracks a batch of many units as one group; granularity is at the batch level.
- **Serial Traceability**: Tracks each individual unit uniquely; required for high-value or safety-critical items (aerospace components, medical implants).
- **Hybrid (Lot + Serial)**: A serialized unit that also carries a lot reference to its source batch — common in electronics and medical devices.

### Backward Traceability (Where-Used, Upstream)

Backward traceability answers: *"Given this finished good lot, what raw material lots, supplier lots, and process parameters went into it?"*

The traversal follows consumption records upward through the Bill of Materials (BOM) structure at each production level:

$$Genealogy_{backward}(Lot_{FG}) = \bigcup_{i} Component\ Lots\ Consumed\ at\ each\ Production\ Order \rightarrow WO_i$$

This is a recursive tree walk: each production order consumed component lots, and each of those component lots may itself have been produced from sub-component lots (multi-level BOM), so the query recurses until it reaches purchased raw material lots tied to supplier lots.

### Forward Traceability (Where-Consumed, Downstream)

Forward traceability answers: *"Given this raw material lot (or supplier lot), which production orders consumed it, and ultimately which finished good lots and customer shipments contain it?"*

$$Genealogy_{forward}(Lot_{raw}) = \bigcup_{j} Production\ Orders\ Consuming\ Lot_{raw} \rightarrow FG\ Lots_j \rightarrow Shipments_j \rightarrow Customers_j$$

This is the traversal used for recall scope determination — identifying every downstream lot and customer shipment affected by a contaminated or defective input lot.

### Genealogy Tree Structure

```mermaid
flowchart TD
    S1[Supplier Lot: Raw Material A - Lot RM-1001] --> PO1[Production Order WO-5001]
    S2[Supplier Lot: Raw Material B - Lot RM-2002] --> PO1
    PO1 --> SF1[Semi-Finished Lot: SF-3001]
    SF1 --> PO2[Production Order WO-5050]
    S3[Supplier Lot: Packaging - Lot RM-3003] --> PO2
    PO2 --> FG1[Finished Good Lot: FG-9001]
    FG1 --> SH1[Shipment: SO-7001 - Customer X]
    FG1 --> SH2[Shipment: SO-7002 - Customer Y]
```

Reading this tree **backward from FG-9001** yields full upstream genealogy (RM-1001, RM-2002, RM-3003, intermediate SF-3001). Reading **forward from RM-1001** yields every downstream consumer, ultimately reaching Customer X and Customer Y shipments.

### Transaction-Level Capture Mechanics

For genealogy to be reconstructable, every relevant transaction must be lot-linked at the point of execution:

1. **Goods Receipt**: Supplier lot number captured, optionally mapped to an internally generated lot number (lot cross-reference).
2. **Issue to Production**: Component lot(s) consumed against a specific production/work order — either manually recorded or via backflushing (automatic consumption based on the BOM quantity when the operation is confirmed).
3. **Production Confirmation**: Output lot number assigned to the finished/semi-finished quantity produced from that order.
4. **Transfer/Repack**: If a lot is split or combined (e.g., blending two lots), the system must record the **lot split** or **lot merge** relationship — this is often the most complex genealogy scenario because a resulting lot may inherit lineage from multiple parent lots.
5. **Shipment**: Outbound delivery lot allocation links the finished good lot to the sales order and customer.

#### Lot Split and Merge Handling

$$Lot_{child} = f(Lot_{parent1}, Lot_{parent2}, ..., Lot_{parentN})$$

When lots are blended (common in food, chemicals, and bulk pharma), the genealogy record must preserve a many-to-many relationship rather than a simple parent-child pair. ERP systems typically handle this via a **lot composition table** that records percentage or quantity contribution from each parent lot into the resulting blended lot.

### Where-Used / Where-Consumed Query Logic (Pseudocode)



```
FUNCTION trace_backward(lot_id):
    tree = {}
    consumption_records = GET production_orders WHERE output_lot = lot_id
    FOR each order IN consumption_records:
        component_lots = GET issued_lots WHERE production_order = order.id
        FOR each component_lot IN component_lots:
            tree[component_lot] = trace_backward(component_lot)  // recurse upward
    RETURN tree

FUNCTION trace_forward(lot_id):
    tree = {}
    consuming_orders = GET production_orders WHERE consumed_lot = lot_id
    FOR each order IN consuming_orders:
        output_lots = GET output_lots WHERE production_order = order.id
        FOR each output_lot IN output_lots:
            tree[output_lot] = trace_forward(output_lot)  // recurse downward
    shipments = GET shipments WHERE lot = lot_id
    tree['shipments'] = shipments
    RETURN tree
```

### Module Implementation by ERP System

- **SAP S/4HANA**: Batch Management module; genealogy via `MB56` (batch where-used list) and `RSMB` traceability reports; Batch Information Cockpit (`BMBC`) provides visual genealogy trees; integrates with Advanced Track and Trace for Pharmaceuticals for serialization.
- **Oracle Fusion Cloud SCM**: Genealogy tracked via Lot/Serial attributes and the Genealogy workbench in Manufacturing; Product Genealogy REST APIs expose forward/backward trees.
- **Microsoft Dynamics 365 Supply Chain Management**: Batch/serial tracking dimensions; Trace tracing (where-used/where-consumed) reports under Inventory Management.
- **NetSuite**: Lot Numbered/Serialized inventory with Bin/Lot Traceability reports and Work Order component consumption linkage.

Exact report names, transaction codes, and traversal depth limits may vary by version and configured genealogy depth settings, so behavior should be validated against the specific system release in use.

### Regulatory Drivers

- **FDA 21 CFR Part 11 / Part 820**: Electronic records and signatures for pharma/medical device genealogy.
- **FSMA 204 (Food Traceability Rule)**: Requires Critical Tracking Events (CTEs) and Key Data Elements (KDEs) for high-risk foods, with one-up/one-back traceability minimum, though genealogy systems typically maintain full-chain records.
- **IATF 16949**: Automotive quality standard requiring lot traceability for recall capability.
- **EU Falsified Medicines Directive (FMD) / DSCSA (US)**: Serialized pharmaceutical traceability requirements.

### Worked Example — Recall Scenario

A supplier notifies the buyer that Supplier Lot `RM-1001` (an active pharmaceutical ingredient) failed a retrospective potency test.

1. **Forward trace on RM-1001** returns: consumed in `WO-5001` → produced `SF-3001` → consumed in `WO-5050` → produced `FG-9001`.
2. **Shipment trace on FG-9001** returns: `SO-7001` (Customer X, 500 units) and `SO-7002` (Customer Y, 300 units).
3. **Quarantine action**: System places `FG-9001` and any remaining `SF-3001` and `RM-1001` stock on quality hold, blocking further picking/shipping.
4. **Recall notice scope**: Limited precisely to the two identified sales orders rather than a blanket recall of all finished goods — this precision is the primary business value of maintained genealogy, and it directly reduces recall cost and scope versus systems without lot-level traceability [Inference — recall cost reduction is a widely cited industry benefit but magnitude is company- and incident-specific].

### Common Pitfalls

- **Broken Chains from Manual Overrides**: Manually adjusting inventory without lot reference breaks genealogy continuity.
- **Backflushing Without Lot Determination Logic**: Automatic backflushing can consume the wrong lot (e.g., not FIFO/FEFO-consistent) if lot determination rules aren't configured, distorting genealogy accuracy even though quantities remain correct.
- **Non-Lot-Controlled Intermediate Steps**: If a semi-finished item is not flagged for lot control, the genealogy chain has a gap at that level.
- **Blending Without Composition Tracking**: Treating a blended lot as a single new lot without recording parent contribution percentages loses backward traceability precision.
- **Report Depth Limits**: Some systems impose a default multi-level query depth for performance reasons, silently truncating deep genealogy trees unless explicitly reconfigured.

### Related Topics

- FEFO/FIFO Lot Allocation Strategies
- Quality Hold and Quarantine Management
- Recall Management Workflows
- Serialization and Unique Device Identification (UDI)
- Backflushing Configuration in Production Orders
- Supplier Certificate of Analysis (CoA) Integration
- Bill of Materials (BOM) Multi-Level Explosion
- Regulatory Compliance Reporting (FSMA, DSCSA, IATF 16949)