## Lot, Batch, and Serial Number Tracking


Lot, batch, and serial number tracking assigns identity to inventory at a granularity finer than the item number. An item number (SKU or part number) says *what* a material is; a lot, batch, or serial number says *which specific quantity or unit* of it. This identity enables traceability (where did this come from, where did it go), quality containment (which units are affected by a defect or recall), shelf-life control (which units expire first), regulatory compliance, warranty administration, and accurate stock control at the level where errors and risks actually occur.

Terminology is used inconsistently across industries and vendors. In some systems "lot" and "batch" are synonyms; in others they are distinct concepts (for example, a *batch* as a single production run and a *lot* as a supplier's shipment or a subdivision of a batch). The definitions below reflect widely used conventions; confirm the terminology and behavior of your specific ERP and industry standards.

### Core Definitions

| Concept | Identifies | Quantity per identifier | Typical use |
| --- | --- | --- | --- |
| Lot | A quantity of material received, produced, or handled together and sharing common characteristics | Many units | Purchased materials, raw materials, components |
| Batch | A quantity produced in one production run under uniform conditions | Many units | Process industries (chemicals, food, pharma, paint) |
| Serial number | One individual unit | Exactly one unit | Equipment, electronics, medical devices, high-value goods |

Related identifiers:

- **Supplier (vendor) lot:** The lot number assigned by the supplier, retained for supplier traceability.
- **Internal lot:** The lot number assigned by the receiving organization, often unique across the company.
- **Heat number, mill certificate number, or cast number:** Metallurgical lot identifiers used for material certification.
- **Date code:** Manufacturing week/year, common in electronics.
- **License plate (LPN), SSCC, or handling unit ID:** Identifier for a pallet or container; it identifies the *package*, not the material lot, though the two are linked.
- **Unique Device Identifier (UDI):** A regulatory identifier for medical devices that typically combines a device identifier and production identifiers such as lot and serial numbers (requirements vary by jurisdiction).

**Key Points**

- Tracking level is chosen *per item* (no tracking, lot-tracked, serial-tracked), and changing it after transactions exist is difficult, so decide during item master setup.
- Lot tracking is a many-to-many relationship over the supply chain: one lot can be split across many customers, and one finished lot can consume many component lots.
- Serial tracking is one-to-one but generates far more data volume.

### Why Track at Lot and Serial Level

- **Traceability and recall:** Identify affected units and their locations within a defined time.
- **Quality control:** Attach inspection results, certificates of analysis (CoA), and nonconformance records to the lot.
- **Shelf-life management:** Enforce FEFO (first-expired, first-out) or FIFO issue rules.
- **Regulatory compliance:** Meet requirements in food (for example, one-step-back and one-step-forward traceability principles), pharmaceuticals, medical devices, aerospace, and automotive. Specific obligations vary by jurisdiction and regulator.
- **Warranty and service:** Link installed products to serial numbers, service history, and warranty coverage.
- **Inventory accuracy:** Reconcile and count at the level where mix-ups happen, and detect status errors (for example, a rejected lot sitting in unrestricted stock).
- **Anti-counterfeiting and theft control:** Serial numbers support authentication and loss investigation.

### Tracking Level Decision

```mermaid
flowchart TD
    A[New item] --> B{Regulated, safety-critical,<br/>or recall-sensitive?}
    B -- Yes --> C{Individually identifiable<br/>and high value or service-tracked?}
    B -- No --> D{Shelf-life, quality cert,<br/>or supplier traceability needed?}
    C -- Yes --> S[Serial-tracked]
    C -- No --> L[Lot/batch-tracked]
    D -- Yes --> L
    D -- No --> N[No lot/serial tracking]
    S --> E[Consider lot AND serial for full genealogy]
    L --> F[Define lot attributes: expiry, potency, grade]
```

A cost-benefit view: tracking adds transaction time, data storage, labeling, training, and error opportunities. Track only where the traceability, compliance, or control benefit justifies the overhead.

### Lot and Batch Attributes

A lot record typically carries attributes beyond its identifier:

| Attribute | Purpose |
| --- | --- |
| Lot number (internal and supplier) | Identity and supplier linkage |
| Manufacturing / production date | Age calculation |
| Expiry / best-before / retest date | Shelf-life control |
| Country of origin | Trade and compliance |
| Grade, potency, or characteristic values | Allocation to demand needing specific quality |
| Certificate of analysis reference | Quality documentation |
| Status (unrestricted, inspection, blocked) | Availability control, usually held at the stock-status level per lot |
| Supplier / vendor | Supplier traceability |
| Parent lot(s) | Genealogy |

**Shelf-Life Calculation**

Remaining shelf-life at time $t$:

$$RSL_t = D_{exp} - t$$

Remaining shelf-life percentage:

$$RSL\% = \frac{D_{exp} - t}{D_{exp} - D_{mfg}} \times 100\%$$

**Example**

A lot was manufactured on 2026-01-01 and expires on 2027-01-01 (365 days total). On 2026-09-21 (263 days after manufacture), the remaining shelf-life is 102 days:

$$RSL\% = \frac{102}{365} \times 100\% \approx 27.9\%$$

If a customer contract requires at least 30% remaining shelf-life at delivery, this lot would not qualify for that customer. Minimum remaining shelf-life (MRSL) rules like this are typically configured per customer or per item.

### Serial Number Management

**Serial number profiles** define how serials are assigned and controlled:

- **Assignment timing:** At receipt, at production confirmation, at goods issue, or at shipment, depending on where the unit's identity must first be captured.
- **Uniqueness scope:** Unique per item, per item and plant, or globally across the enterprise. Global uniqueness is safest for traceability.
- **Format:** Manufacturer-defined patterns, check digits, or GS1 serialization (for example, GTIN plus serial).
- **Generation:** Sequential, random (for anti-counterfeiting), or supplied externally by the vendor.
- **Serial status:** Typically tracked as a lifecycle state such as *in stock*, *issued/shipped*, *installed*, *in repair*, *returned*, or *scrapped*.

**Serial Lifecycle**

```mermaid
stateDiagram-v2
    [*] --> Created: Serial generated / received
    Created --> InStock: Goods receipt / production confirmation
    InStock --> Reserved: Allocated to order
    Reserved --> Shipped: Goods issue / delivery
    Shipped --> Installed: Customer installation / activation
    Installed --> InRepair: RMA / service
    InRepair --> InStock: Repaired and restocked
    InRepair --> Scrapped: Beyond repair
    Shipped --> Returned: Customer return
    Returned --> InStock: Inspected and restocked
    Returned --> Scrapped: Rejected
    Scrapped --> [*]
```

**Key Points**

- A serial number must be captured at *every* relevant movement or the genealogy has gaps. Quantity-level transactions on serial-tracked items should be disallowed by the system.
- For serial-tracked items, on-hand quantity equals the count of serial records in stock:

$$Q_{on-hand} = \left| \{ s : status(s) = \text{in stock} \} \right|$$

This gives a built-in cross-check: any mismatch between the quantity balance and the serial count indicates a data integrity error.

### Traceability and Genealogy

**Forward and Backward Traceability**

- **Backward trace (upstream, "where did it come from"):** From a finished lot or serial to the component lots, supplier lots, and process records used.
- **Forward trace (downstream, "where did it go"):** From a supplier or component lot to all finished lots, customers, and locations that received material from it.

**Genealogy Structure**

Genealogy is a directed graph: nodes are lots or serials; edges are consumption or transformation relationships (component lot → finished lot).

```mermaid
flowchart LR
    S1[Supplier Lot A-101] --> C1[Component Lot C-500]
    S2[Supplier Lot B-207] --> C1
    S3[Supplier Lot B-208] --> C2[Component Lot C-501]
    C1 --> F1[Finished Batch F-9001]
    C2 --> F1
    C1 --> F2[Finished Batch F-9002]
    F1 --> CU1[Customer X - Shipment 44]
    F1 --> CU2[Customer Y - Shipment 51]
    F2 --> CU3[Customer Z - Shipment 60]
```

In this graph, a recall on Supplier Lot A-101 triggers a forward trace: A-101 → C-500 → F-9001 and F-9002 → Customers X, Y, and Z. A complaint on F-9001 triggers a backward trace: F-9001 → C-500 and C-501 → A-101, B-207, and B-208.

**Recursive Trace Query (Conceptual)**

A forward trace is a graph traversal. In SQL this is commonly done with a recursive common table expression:

```sql
WITH RECURSIVE forward_trace AS (
    SELECT parent_lot, child_lot, 1 AS depth
    FROM lot_genealogy
    WHERE parent_lot = :recalled_lot

    UNION ALL

    SELECT g.parent_lot, g.child_lot, ft.depth + 1
    FROM lot_genealogy g
    JOIN forward_trace ft ON g.parent_lot = ft.child_lot
    WHERE ft.depth < 20
)
SELECT DISTINCT child_lot, MIN(depth) AS depth
FROM forward_trace
GROUP BY child_lot
ORDER BY depth, child_lot;
```

The depth limit guards against cycles caused by data errors. Recursive query syntax and performance vary by database engine.

**Trace Performance Measure**

Many regulated organizations set a target time to complete a trace (for example, within hours). The trace effectiveness can be summarized by:

$$\text{Traceability rate} = \frac{\text{units located}}{\text{units in affected lots}} \times 100\%$$

Mass balance is a complementary check. For a recalled lot of quantity $Q_{lot}$:

$$Q_{lot} = Q_{on-hand} + Q_{shipped} + Q_{consumed} + Q_{scrapped} + Q_{unaccounted}$$

A nonzero $Q_{unaccounted}$ signals a record accuracy problem that must be investigated.

### Lot and Serial Transactions Across the Supply Chain

| Process | Lot/serial handling |
| --- | --- |
| Purchase receiving | Capture supplier lot, assign internal lot, record expiry, attach CoA; capture vendor serials |
| Inspection | Inspection lots linked to material lots; results and usage decision recorded per lot |
| Putaway | Location assigned per lot; mixed-lot bins controlled by policy |
| Production issue (component) | Specify the lot or serial consumed; backflush may need lot-determination rules |
| Production confirmation | Create finished lot or serial; record parent components (genealogy) |
| Picking and shipping | Allocate specific lots per FEFO/FIFO, customer lot restrictions, or MRSL; capture serials at pick/pack |
| Returns | Re-identify returned lot/serial, inspect, and decide disposition |
| Transfers | Lot and serial retained across plants/locations |
| Physical count | Count by item, location, and lot; verify serials |
| Adjustments | Posted against the specific lot or serial |

### Lot Allocation and Picking Strategies

- **FIFO (first-in, first-out):** Oldest received lot issued first.
- **FEFO (first-expired, first-out):** Earliest expiry issued first; standard for perishable and dated goods.
- **LIFO (last-in, first-out):** Rarely used physically; may apply to specific materials.
- **Lot-specific allocation:** Customer or order specifies a lot or lot attributes (for example, a grade).
- **Minimum remaining shelf life (MRSL) filter:** Exclude lots that will not satisfy the customer's freshness requirement.
- **Lot merge and split rules:** Permit or forbid combining lots; blending lots creates a new lot with multiple parents and requires genealogy recording.

**Example**

An order requires 300 units with MRSL of 60 days. Available lots (today is day 0):

| Lot | Qty | Days to expiry |
| --- | --- | --- |
| L-101 | 200 | 45 |
| L-102 | 250 | 90 |
| L-103 | 400 | 150 |

L-101 fails the MRSL filter (45 < 60). Under FEFO among qualifying lots, L-102 is picked first (250 units), then 50 units from L-103. The allocation is recorded per lot so the shipment is traceable.

### Data Model (Conceptual)

```plaintext
ITEM_MASTER(item_id, tracking_type, shelf_life_days, min_remaining_shelf_life,
            lot_uniqueness_scope, serial_profile)
  -- tracking_type IN ('NONE','LOT','SERIAL','LOT_AND_SERIAL')

LOT_MASTER(item_id, lot_no, supplier_id, supplier_lot_no, mfg_date, expiry_date,
           country_of_origin, attributes_json, coa_ref, created_at)

SERIAL_MASTER(item_id, serial_no, lot_no, status, current_location,
              customer_id, ship_date, warranty_end)

STOCK_BALANCE(item_id, plant, location, lot_no, status, qty_on_hand, uom)

LOT_GENEALOGY(parent_item, parent_lot, child_item, child_lot, qty_consumed,
              production_order, txn_time)

SERIAL_GENEALOGY(parent_item, parent_serial, child_item, child_serial,
                 production_order, txn_time)

LOT_TXN(txn_id, item_id, lot_no, serial_no, txn_type, from_loc, to_loc,
        qty, ref_doc, user_id, txn_time)
```

Design notes:

- Index lot and serial lookups on `(item_id, lot_no)` and `(item_id, serial_no)`, plus genealogy edges in both directions to keep forward and backward traces fast.
- Keep the transaction history immutable (append-only) for audit purposes.
- Serial-level data volume can be very large, so plan retention, archiving, and partitioning early.

### Implementation Example: Lot-Aware Allocation

```python
from dataclasses import dataclass
from datetime import date

@dataclass
class Lot:
    lot_no: str
    qty: float
    expiry: date
    status: str  # 'UNRESTRICTED', 'BLOCKED', 'QUALITY_INSPECTION'

def allocate_fefo(lots: list[Lot], required: float, today: date, mrsl_days: int = 0):
    eligible = [
        l for l in lots
        if l.status == "UNRESTRICTED"
        and (l.expiry - today).days >= mrsl_days
        and l.qty > 0
    ]
    eligible.sort(key=lambda l: l.expiry)  # earliest expiry first

    allocation, remaining = [], required
    for l in eligible:
        take = min(l.qty, remaining)
        if take > 0:
            allocation.append((l.lot_no, take))
            remaining -= take
        if remaining <= 0:
            break

    return allocation, max(remaining, 0)

today = date(2026, 9, 21)
lots = [
    Lot("L-101", 200, date(2026, 11, 5), "UNRESTRICTED"),
    Lot("L-102", 250, date(2026, 12, 20), "UNRESTRICTED"),
    Lot("L-103", 400, date(2027, 2, 18), "UNRESTRICTED"),
    Lot("L-104", 100, date(2026, 12, 1), "BLOCKED"),
]

alloc, short = allocate_fefo(lots, 300, today, mrsl_days=60)
print("Allocation:", alloc)
print("Shortfall:", short)
```

**Output**

```plaintext
Allocation: [('L-102', 250), ('L-103', 50)]
Shortfall: 0
```

L-101 expires in 45 days and fails the 60-day MRSL filter; L-104 is excluded because it is blocked.

### Labeling, Barcodes, and Data Capture

- **GS1 standards:** GS1-128 and GS1 DataMatrix barcodes encode Application Identifiers (AIs) such as (01) GTIN, (10) batch/lot, (17) expiry date, and (21) serial number. This allows a single scan to capture item, lot, expiry, and serial. Verify the current GS1 General Specifications for exact formats.
- **Label content:** Item ID, description, lot number, expiry, quantity, and a scannable barcode, following any customer or regulatory labeling requirements.
- **Scan-based validation:** Mobile terminals should validate that the scanned lot exists, has acceptable status, is not expired, and matches the expected pick.
- **RFID:** Can capture serial-level data in bulk, but read reliability depends on materials and environment, so pilot before depending on it.
- **Manual entry risk:** Keyed lot numbers are a leading source of transposition errors. Prefer scanning, and use check digits where available.

### Impact on Inventory Record Accuracy

- **Count at lot level:** A physical count that records only item and location cannot detect lot mix-ups. Counts should confirm item, location, lot, and status.
- **Typical lot-level errors:** Wrong lot selected at issue (system relieves lot A, the operator physically takes lot B), receipts booked to the wrong lot, unrecorded lot splits, and lots with negative quantities.
- **Negative lot balances:** A lot showing negative stock signals an issue posted against a lot that was never received or was over-issued, and should be treated as a priority exception.
- **Cross-lot variances:** A shortage in one lot offset by an overage in another (same item and location) yields zero item-level variance but two real lot-level errors.
- **Serial reconciliation:** Compare the physical scan of serials against the serial master. Missing serials and unexpected serials are both variances.

**Lot-Level Variance Example**

| Lot | Book | Counted | Variance |
| --- | --- | --- | --- |
| L-201 | 100 | 88 | -12 |
| L-202 | 50 | 62 | +12 |
| Item total | 150 | 150 | 0 |

Item-level accuracy appears perfect, yet the FEFO logic and any recall trace would be wrong for both lots. The likely cause is picking from the wrong lot with the system relieving the other. The corrective action includes lot-level adjustments and retraining or scan enforcement.

### Recall and Containment Workflow

```mermaid
flowchart TD
    A[Recall trigger: supplier alert, complaint, test failure] --> B[Identify affected lot/serial range]
    B --> C[Immediate hold: block stock on hand]
    C --> D[Forward trace: shipments, customers, downstream lots]
    D --> E[Backward trace: root cause, related lots]
    E --> F[Notify customers and authorities as required]
    F --> G[Retrieve, quarantine, and reconcile returned quantities]
    G --> H[Mass balance check: located vs. total produced]
    H --> I{Fully accounted?}
    I -- No --> J[Investigate unaccounted quantity]
    J --> H
    I -- Yes --> K[Disposition: rework, scrap, or release]
    K --> L[Corrective and preventive action, close recall]
```

Regulatory notification timelines and content requirements vary by industry and jurisdiction, and should be defined in the organization's recall procedure.

### Industry Considerations

- **Food and beverage:** Lot traceability, expiry, allergen segregation, and one-step-back/one-step-forward traceability are common requirements.
- **Pharmaceutical:** Batch records, batch release, serialization at the saleable-unit level in some markets, and strict quarantine control.
- **Medical devices:** UDI, lot and serial capture, and complaint/service traceability.
- **Electronics:** Date codes, serial numbers for warranty and counterfeit protection, and component lot genealogy for failure analysis.
- **Aerospace and defense:** Serialized and lot-controlled parts, certificates of conformance, and configuration tracking.
- **Chemicals and process manufacturing:** Batch potency or concentration attributes, blending, and hazardous material controls.

### Common Pitfalls

- Enabling lot tracking without enforcing lot capture at every movement, leaving gaps in genealogy.
- Reusing lot numbers across suppliers without a supplier prefix or uniqueness rule, leading to collisions.
- Backflushing components without lot determination, so consumed lots are guesses.
- Allowing lot merges without creating a new lot and genealogy record.
- Serial numbers assigned but not scanned at shipment, breaking customer linkage.
- Expiry dates entered incorrectly at receipt, propagating into wrong FEFO decisions.
- Treating the pallet or license plate ID as the lot number.
- Neglecting lot-level status, so a blocked lot's quantity is still counted as available.

### Metrics and Monitoring

| Metric | Purpose |
| --- | --- |
| Lot-level inventory record accuracy | Accuracy measured at item-location-lot granularity |
| Negative lot balance count | Detect capture and posting errors |
| Trace exercise time and completeness | Validate recall readiness through mock recalls |
| Expired or near-expiry stock value | Waste and write-off exposure |
| FEFO/FIFO compliance rate | Percentage of picks that followed the allocation rule |
| Serial capture rate at shipment | Warranty and traceability completeness |
| Lot data completeness | Percentage of lots with required attributes (expiry, CoA, supplier lot) |

### Best Practices

- Decide the tracking level per item during item master design, and apply it consistently.
- Enforce lot and serial capture in the transaction UI or mobile workflow; disallow posting without it for tracked items.
- Use barcode scanning (preferably GS1-based) with validation at receipt, pick, and count.
- Record complete genealogy at production and blending, including quantities consumed.
- Segregate lots physically or by location so that mixing is prevented or visible.
- Include lot and status in every physical count and cycle count.
- Run periodic mock recalls to measure trace time and mass balance, and fix the gaps they reveal.
- Retain lot, serial, and genealogy history for the period required by regulation and company policy.
- Test ERP behavior for lot determination, expiry handling, and serial uniqueness in a sandbox, since capabilities differ by vendor and version.

### Conclusion

Lot, batch, and serial number tracking makes inventory identifiable at the level where quality, safety, compliance, and accuracy are decided. Lots and batches group material with shared characteristics, serial numbers identify individual units, and genealogy links them across purchasing, production, and distribution. Effective implementation depends on a deliberate tracking-level decision, disciplined capture at every movement, lot-aware allocation rules such as FEFO and MRSL, lot-level counting and reconciliation, and rehearsed recall procedures. When done well, tracking turns a potentially costly recall or audit finding into a bounded, fast, and well-documented response, while also improving day-to-day inventory record accuracy.

### Related Topics

- Recall Management and Mock Recall Exercises
- GS1 Barcode Standards and Serialization (GTIN, SSCC, Application Identifiers)
- Shelf-Life Management and Expiry Controls
- Batch Records, Batch Release, and Certificates of Analysis
- Genealogy and Where-Used/Where-Produced Reporting
- Warranty, RMA, and Service Serial Tracking
- Regulatory Traceability Frameworks (Food, Pharma, Medical Device, Aerospace)
- Lot-Level Cycle Counting
- FEFO/FIFO Picking and Warehouse Allocation Logic
- Warehouse Data Capture: Barcode, RFID, and Mobile Workflows