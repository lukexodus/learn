## Shop Packets and Work Order Documentation

### Definition and Purpose

**Key Points**

- A shop packet (also called a traveler, router packet, or work order package) is the physical or digital document set generated at production order release that carries all information the shop floor needs to execute an order without needing separate system lookups.
- Shop packets serve as the primary interface between the ERP's transactional data and the shop-floor worker, translating structured database records (routing steps, BOM lines, order attributes) into a human-readable execution artifact.
- Accurate, complete shop packet documentation directly affects execution quality: missing or outdated information on a traveler is a common root cause of rework, quality escapes, and schedule slippage.

### Standard Shop Packet Components

#### 1. Order Header Information

- Production order number, item number/description, order quantity, due date, and priority/expedite flag.
- Customer reference (for make-to-order environments) or stocking location (for make-to-stock).
- Revision level of the item and BOM/routing, critical for engineering-change-controlled environments.

#### 2. Traveler/Router (Operation Sequence)

The traveler lists each routing operation in sequence, typically including:

- Operation number and description.
- Work center/machine assignment.
- Standard setup time and run time (per unit and/or per order).
- Required tooling, fixtures, or programs (e.g., CNC program number).
- Space for operator sign-off, quantity completed/scrapped, and actual time recording at each step.

#### 3. Material/Component Pick List

Derived from the BOM explosion at order creation, listing:

- Component part numbers, descriptions, and required quantities.
- Warehouse/bin locations for picking.
- Lot/serial number fields for traceability-required industries (pharmaceutical, aerospace, medical device).
- Unit of measure and any component-specific handling instructions (e.g., ESD-sensitive, hazardous material).

#### 4. Quality and Inspection Instructions

- In-process inspection checkpoints tied to specific operations (e.g., "inspect dimension X after Operation 30").
- Acceptance criteria, tolerances, or reference to a separate quality control plan/inspection standard document.
- Nonconformance/rejection reporting fields or reference to a disposition process.

#### 5. Engineering and Process Documentation References

- Drawing numbers and revision levels.
- Work instructions, standard operating procedures (SOPs), or setup sheets (directly supporting the standardized work outputs from SMED implementation — see Setup Reduction and SMED).
- Safety notes or special handling requirements specific to the operation.

```mermaid
flowchart TD
    A[Production Order Released in ERP] --> B[Shop Packet Generation]
    B --> C[Order Header Info]
    B --> D[Traveler / Router - Operation Sequence]
    B --> E[Material Pick List]
    B --> F[Quality/Inspection Instructions]
    B --> G[Engineering Doc References]
    C --> H[Printed or Digital Packet Delivered to Floor]
    D --> H
    E --> H
    F --> H
    G --> H
    H --> I[Operator Executes and Records Actuals]
    I --> J[Data Captured Back to ERP - Labor, Quantity, Quality]
```

### Physical (Paper) vs. Digital Shop Packets

| Dimension | Paper Traveler | Digital/Electronic Work Instructions (EWI) |
| --- | --- | --- |
| Data currency | Snapshot at print time; can go stale if order changes after printing | Real-time; reflects latest revision automatically |
| Data capture | Manual transcription back into ERP (transaction lag, transcription error risk) | Direct entry via terminal, tablet, barcode/RFID scan — reduces re-keying |
| Revision control | Risk of an operator using an outdated printed revision | System enforces current-revision-only access |
| Traceability | Physical document filing/archiving required for audit | Automatic digital archival, searchable |
| Mobility/flexibility | No infrastructure dependency (works during system downtime) | Requires floor terminals, tablets, or mobile devices and network connectivity |

[Inference] Digital work instruction systems are widely viewed as reducing transcription error and improving revision control, but paper travelers remain common in smaller shops or as a fallback for system downtime; the appropriate choice depends heavily on shop size, regulatory traceability requirements, and capital availability rather than a universal best practice.

### Barcode and Auto-ID Integration

Modern shop packets frequently embed barcodes or QR codes on the order header and each operation line to enable:

- **Labor reporting**: Scan operator badge + operation barcode to clock in/out of a specific operation, feeding actual labor hours directly to the order without manual data entry.
- **Material issue/backflush confirmation**: Scan component barcode/lot at pick or point-of-use to confirm correct part and update inventory transactions.
- **Quantity completion reporting**: Scan completed-quantity confirmation to trigger move to the next operation or final receipt.
- **Genealogy/traceability**: Serial or lot number scans build a full as-built genealogy record linking specific raw material lots to specific finished units — essential in regulated industries.

### Data Elements Required at Packet Generation Time

For a shop packet to be generated (typically triggered at order release — see Production Order Creation, Release, and Closing), the ERP system must have already resolved:

1. The specific BOM and routing revision effective for the order's build date (effectivity-dated BOM/routing logic).
2. Work center assignments, including any alternate routing decisions made during capacity leveling.
3. Confirmed component lot/location assignments if lot-controlled inventory is used.
4. Any order-specific engineering deviations or customer-specific notes (common in make-to-order/engineer-to-order environments).

### Quantitative Example

**Example**

A traveler for a 200-unit production order lists 4 sequential operations. At each operation, the operator scans a barcode to log start/stop and reports quantity:

| Operation | Standard Time/Unit (min) | Reported Qty Good | Reported Qty Scrap | Actual Total Time (min) |
| --- | --- | --- | --- | --- |
| 10 - Cut | 0.8 | 198 | 2 | 165 |
| 20 - Weld | 1.2 | 196 | 2 | 245 |
| 30 - Finish | 0.5 | 195 | 1 | 102 |
| 40 - Inspect | 0.3 | 195 | 0 | 58 |

This operation-level actual data, captured directly through the shop packet's barcode/terminal integration, feeds labor cost accumulation and quantity reconciliation at order closing, and provides the granular time-study data used to validate or revise standard times in the routing master data.

### Common Failure Modes

- **Stale printed travelers**: An engineering change or routing correction issued after a paper packet is printed but before it's executed, resulting in operators working to outdated instructions unless a formal reprint/recall process is enforced.
- **Incomplete pick list accuracy**: Inventory location data errors on the pick list send operators to empty or wrong bins, causing floor delays traceable back to master data quality (the same dependency noted in Bottleneck Identification and Management's discussion of routing/master-data accuracy).
- **Manual transcription lag**: Paper-based systems where actuals are batch-entered at shift end (rather than real-time) create a data latency window during which ERP capacity and inventory visibility does not reflect true shop-floor status.
- **Missing revision/traceability linkage**: In regulated industries, a shop packet lacking proper lot/serial capture fields can create audit and recall-traceability gaps discovered only during a compliance review.

### Related Topics

- Production Order Creation, Release, and Closing
- Backflushing and Material Issue Transactions
- Setup Reduction and SMED
- Lot and Serial Number Traceability
- Bottleneck Identification and Management
- Engineering Change Control and BOM/Routing Effectivity