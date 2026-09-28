## Inbound Processing: ASN, Receiving, Inspection, and Putaway

### Overview

Inbound Processing encompasses the sequence of warehouse operations that occur from the moment a supplier confirms shipment through the point at which received goods become available, unrestricted stock in the ERP/MRP system. This process is the physical and system-level counterpart to the procurement cycle: while Procure-to-Pay governs the financial and contractual commitment (PO issuance, invoice matching), Inbound Processing governs the physical reception, verification, and system posting that converts an expected delivery into usable inventory.

The process directly affects MRP accuracy — until goods are received and posted, MRP continues to treat the open PO as a scheduled receipt rather than available stock, and any delay or discrepancy at inbound propagates immediately into net requirements calculations for dependent demand.

### Key Points

- Inbound processing is triggered by an expected receipt reference (a Purchase Order, Scheduling Agreement, or Production Order for in-house receipts) — unplanned/unreferenced receipts are handled as exceptions requiring manual reconciliation
- The **Advance Shipping Notice (ASN)** is the critical pre-arrival data event that allows the warehouse to plan labor, dock scheduling, and put-away in advance of physical arrival — without ASN, receiving is purely reactive
- Quality inspection can occur at multiple points in the flow depending on configuration: before putaway (blocking stock until released), after putaway to a dedicated QI storage area, or skip-lot/sampling-based (not every receipt inspected)
- Putaway completes the inbound cycle by transferring stock from a temporary goods-receipt/staging status into a definitive storage bin, at which point it becomes available for picking and, in most configurations, available for MRP/ATP consumption

### Process Stages

#### 1. Advance Shipping Notice (ASN)

- Electronic notification sent by the supplier (via EDI 856, API, or supplier portal) prior to physical shipment arrival, containing expected delivery date/time, packed quantities, carrier and tracking information, and often packaging hierarchy (pallet/case/each)
- ASN data pre-populates the inbound delivery document in the ERP system, allowing the warehouse to plan dock door assignment, labor scheduling, and in advanced setups, pre-determine putaway bin assignment before the truck arrives
- ASN accuracy directly determines receiving efficiency: a high-fidelity ASN enables **cross-docking** or **direct putaway** flows that skip staging entirely

#### 2. Dock Scheduling & Appointment Management

- Inbound deliveries are scheduled against dock door capacity and labor availability, often via a **Yard Management** or **Dock Appointment Scheduling** function
- Prevents dock congestion and supports **Just-In-Time (JIT)** receiving windows for production-critical materials feeding directly into MRP-driven production schedules

#### 3. Physical Receiving

- Goods are unloaded and matched against the ASN or, in its absence, directly against the open PO
- **Goods Receipt (GR) posting** creates the system transaction that increases stock quantity, typically initially into a **blocked** or **quality inspection** stock status rather than immediately unrestricted
- Receiving discrepancies are logged at this stage:
  - **Quantity variance**: received quantity differs from ASN/PO quantity (over-receipt, under-receipt)
  - **Damage**: physical condition issues identified during unloading
  - **Wrong material**: received item doesn't match the PO line

#### 4. Quality Inspection

- Inspection Lot creation (in QM-integrated flows) is triggered automatically by the Goods Receipt posting when the material master or PO indicates inspection is required
- Inspection strategies:
  - **100% Inspection**: every unit/lot inspected — typical for critical, regulated, or historically high-defect materials
  - **Sampling Inspection**: statistical sample size determined by lot size and an Acceptable Quality Level (AQL) table (commonly per ANSI/ASQ Z1.4 or ISO 2859)
  - **Skip-Lot Inspection**: inspection frequency reduced based on sustained supplier quality performance (e.g., inspect 1 in every 5 lots after N consecutive passing lots)
- Inspection outcomes:
  - **Usage Decision — Accept**: stock transferred from quality/blocked status to unrestricted-use stock
  - **Usage Decision — Reject**: stock moved to blocked/scrap status, triggering a supplier quality notification or return delivery process
  - **Partial Acceptance**: quantity split between accepted and rejected stock, requiring separate putaway and disposition

#### 5. Putaway

- Following acceptance (or immediately after GR if no inspection is required), stock is transferred from the goods-receipt staging area to a definitive storage bin per the configured put-away strategy (fixed bin, random/chaotic, addition to existing stock — see storage strategy configuration)
- Putaway completion posts the final movement that makes stock available for picking and, depending on system configuration, for MRP net requirements and ATP calculations
- **Directed putaway** (system-determined bin assignment) versus **undirected putaway** (warehouse worker discretion within general rules) is a configuration decision balancing system control against operational flexibility

### Inbound Process Flow Diagram (svg_diagram)

```mermaid
flowchart TD
    A[Supplier Ships Goods svg_diagram] --> B[ASN Transmitted /EDI 856 or API]
    B --> C[Dock Appointment Scheduled]
    C --> D[Physical Arrival /Unloading]
    D --> E[Goods Receipt Posted /Matched to PO or ASN]
    E --> F{Quantity/Condition Match?}
    F -- Discrepancy --> G[Exception Handling /Variance Notification to Buyer]
    F -- Match --> H{Inspection Required?}
    H -- No --> K[Putaway to Storage Bin]
    H -- Yes --> I[Inspection Lot Created]
    I --> J{Usage Decision}
    J -- Accept --> K
    J -- Reject --> L[Blocked/Scrap Stock /Supplier Quality Notification]
    K --> M[Unrestricted Stock /Available for MRP & ATP]
```

### Goods Receipt Data Model

| Field | Purpose |
| --- | --- |
| Reference Document | PO number, Scheduling Agreement, or Production Order the receipt is posted against |
| Movement Type | System code determining the accounting and stock-status effect (e.g., GR against PO vs. GR without reference) |
| Storage Location | Initial system location, often a staging/GR area distinct from final storage |
| Batch/Lot Number | Required for batch-managed materials; carries expiration/manufacture date for FEFO picking |
| Stock Status | Unrestricted, Quality Inspection, Blocked — determines whether the quantity is consumable by MRP/ATP |

### Example

A production plant expects a delivery of a critical raw material feeding tomorrow's MRP-driven production run. The supplier transmits an ASN two days prior, specifying 500 units across 10 pallets, arriving via a specific carrier at 08:00.

The warehouse system pre-assigns a dock door and, because this material is configured for **direct putaway** (high-trust supplier, skip-lot inspection currently active), pre-determines putaway bins based on the ASN's packaging data before the truck arrives.

On arrival, the receiving clerk confirms the physical count matches the ASN (500 units, no damage) and posts Goods Receipt against the PO. Because the material is in an active skip-lot inspection cycle (last 8 lots passed with no defects) and this lot falls outside the sampling interval, no inspection lot is created — GR posting automatically transitions stock to unrestricted status. Putaway executes immediately per the pre-assigned bins, and the stock becomes available for the day's MRP run and production order consumption within minutes of physical arrival.

Contrast: had a quantity variance been detected (e.g., 480 units received instead of 500), the system would route the variance to the buyer for supplier follow-up while posting only the confirmed quantity, and MRP would recalculate net requirements reflecting the shortfall — potentially triggering an expedite message or alternate sourcing exception.

### [Inference] Practical Considerations

- ASN data quality (accuracy of quantities, timing, and packaging hierarchy) is frequently the weakest link in inbound process performance — suppliers with inconsistent EDI implementations force warehouses back into reactive, unplanned receiving even when the ASN infrastructure technically exists [Unverified — supplier EDI maturity varies widely by industry and trading-partner tier]
- The choice of inspection point (before vs. after putaway) involves a trade-off: pre-putaway inspection delays stock availability but prevents rejected material from ever occupying picking-accessible storage, while post-putaway inspection (stock placed directly into a dedicated QI storage type) speeds putaway throughput at the cost of requiring a reversal movement if material is rejected

### Related Topics

- EDI Standards for Supply Chain Transactions (856, 850, 810)
- Three-Way Match: PO, Goods Receipt, Invoice Reconciliation
- Sampling Inspection Plans and AQL Tables (ANSI/ASQ Z1.4, ISO 2859)
- Supplier Quality Management and Skip-Lot Inspection Rules
- Cross-Docking and Direct-Ship Flow-Through Processes
- Yard Management and Dock Appointment Scheduling
- Batch Management and Shelf-Life Tracking