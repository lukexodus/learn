## Work in Process Tracking


Work in Process (WIP) tracking is the continuous monitoring of the location, status, quantity, and accumulated cost of materials that have been released to production but have not yet been completed and received into finished goods or semi-finished stock. In an MRP/ERP environment, WIP tracking links shop order execution, inventory balances, cost accounting, and scheduling so that planners, supervisors, and accountants share a single, consistent view of what is on the floor.

WIP is a distinct inventory state. Components leave stores and become WIP when issued (or backflushed) to a shop order; WIP is consumed as operations are completed; and WIP is relieved when finished quantities are received into stock. Accurate tracking of this state prevents phantom inventory, supports realistic lead-time promises, and provides the basis for period-end valuation.

---

### Purpose and Business Value

**Key Points**

- **Order visibility:** Knowing where every shop order sits (queue, setup, run, inspection, move, hold) supports dispatching, expediting, and accurate customer promise dates.
- **Inventory accuracy:** Components issued to the floor must remain accounted for; untracked WIP shows up as unexplained inventory shrinkage.
- **Financial valuation:** WIP is a balance-sheet asset. Material, labor, and overhead absorbed to date must be valued at period end.
- **Lead-time management:** Queue and wait time typically dominates total manufacturing lead time; tracking exposes where time is lost.
- **Bottleneck identification:** Accumulations of WIP in front of a work center indicate constrained capacity.
- **Cash and working-capital control:** Excess WIP ties up cash; monitoring supports lean/flow initiatives.
- **Traceability and compliance:** Lot and serial genealogy through intermediate states supports recalls and regulated-industry requirements.

---

### What Constitutes WIP

| Component | Description | Source of Accumulation |
| --- | --- | --- |
| Material | Raw materials and components issued to the order, including intermediate (semi-finished) parts | Issue transactions, backflush |
| Labor | Direct labor hours valued at standard or actual rates | Labor reporting |
| Machine / Burden | Machine hours and applied overhead | Machine time reporting, overhead rates |
| Outside processing | Costs of subcontracted operations in progress | Purchase order receipts / accruals |
| Tooling and consumables (if job-costed) | Order-specific tooling charges | Direct charges |

#### WIP Inventory States

```mermaid
stateDiagram-v2
    [*] --> Released: Shop order released
    Released --> Queue: Material available, waiting at work center
    Queue --> Setup: Operator starts setup
    Setup --> Run: Setup complete
    Run --> Inspection: Quality check required
    Run --> Queue: Move to next operation
    Inspection --> Queue: Pass, move to next operation
    Inspection --> Rework: Fail, rework
    Inspection --> Scrapped: Fail, scrap
    Rework --> Inspection: Re-inspect
    Queue --> OnHold: Material shortage, engineering hold
    OnHold --> Queue: Hold released
    Run --> OutsideProcess: Subcontract operation
    OutsideProcess --> Queue: Received back
    Queue --> Completed: Final operation done
    Completed --> [*]: Received to stock
    Scrapped --> [*]
```

---

### WIP Tracking Granularity

The level at which WIP is tracked is a fundamental design decision that trades accuracy against data-collection burden.

| Granularity | Description | Typical Use | Trade-off |
| --- | --- | --- | --- |
| Order level | Only order header status (released, in process, complete) | Simple environments, low-value parts | Minimal effort, low visibility |
| Operation level | Quantity and status at each routing operation | Discrete manufacturing, job shops | Balanced accuracy and effort |
| Work-center / location level | Tracks physical queue location and moves | Multi-area plants, high-mix | Higher move-transaction volume |
| Lot / batch level | Tracks lot identity through operations | Process, regulated, food/pharma | Strong traceability, more data |
| Serial / unit level | Tracks each individual unit through every step | Aerospace, medical devices, electronics | Highest accuracy and cost |
| Container / kanban level | Tracks standard containers of parts | Repetitive and lean flows | Fits pull-based systems |

---

### Tracking Methods

#### Transaction-Based Tracking

Each physical event generates an explicit transaction: material issue, operation start, operation complete, move, scrap, receipt. This is the most precise method and the foundation for job-shop environments.

#### Backflush-Based Tracking

WIP is inferred from completion reports. Component consumption is computed from the BOM when finished quantities are reported, rather than through individual issues. This reduces transaction volume but lowers intermediate accuracy.

$$Q_{consumed} = (Q_{good} + Q_{scrap}) \times \frac{BOMQty}{BaseQty} \times (1 + \text{ScrapFactor})$$

#### Milestone / Count-Point Tracking

Only selected control points (for example, start of line and end of line) generate transactions. WIP between points is estimated rather than measured. This is common in repetitive manufacturing.

#### Automatic Tracking

Barcodes, RFID, and machine signals record movement and completion without manual keying, reducing latency and errors.

| Method | Accuracy | Data Burden | Best Fit |
| --- | --- | --- | --- |
| Full transactional | High | High | Job shop, engineer-to-order |
| Backflush | Medium | Low | Repetitive, high-volume |
| Milestone / count-point | Medium-Low | Very Low | Flow lines, short cycle times |
| Automatic (RFID / machine) | High | Low (after setup) | Automated, high-value, regulated |

---

### Core WIP Transactions

**Key Points**

| Transaction | Effect on WIP Quantity | Effect on WIP Value |
| --- | --- | --- |
| Material issue to order | Increase (component qty) | Debit WIP material |
| Material return from order | Decrease | Credit WIP material |
| Operation move (queue to queue) | Shifts location, no total change | None |
| Operation complete | Advances qty to next op | Labor/overhead absorbed |
| Labor / machine time posting | None (qty) | Debit WIP labor and overhead |
| Scrap report | Decrease good qty | Credit WIP, debit scrap expense |
| Rework report | Moves qty to rework op | Additional labor/material debited |
| Outside processing receipt | Advances qty | Debit WIP outside-processing cost |
| Completion to stock (receipt) | Decrease WIP | Credit WIP, debit finished goods |
| Order close / variance posting | Zeroes residual | Variance to P&L accounts |

---

### WIP Quantity Tracking by Operation

At any moment, the quantity in an operation is derived from the flow of units in and out.

For operation $k$ of a shop order:

$$WIP_k = Q_{in,k} - Q_{good,k} - Q_{scrap,k}$$

where $Q_{in,k}$ is the cumulative quantity moved into operation $k$, $Q_{good,k}$ is the cumulative quantity completed and moved out, and $Q_{scrap,k}$ is the cumulative quantity scrapped at that operation.

Total order WIP across $n$ operations:

$$WIP_{order} = \sum_{k=1}^{n} WIP_k$$

**Example**

A shop order for 500 units has three operations:

| Operation | Qty In | Good Out | Scrap | WIP at Operation |
| --- | --- | --- | --- | --- |
| 10 - Cut | 500 | 490 | 10 | 0 |
| 20 - Machine | 490 | 300 | 5 | 185 |
| 30 - Assemble | 300 | 100 | 0 | 200 |

**Output**

$$WIP_{order} = 0 + 185 + 200 = 385 \text{ units}$$

Of the 500 released, 15 units are scrapped, 100 have completed the last operation, and 385 remain in process.

---

### WIP Valuation

#### Cost Components

WIP value for an order is the sum of accumulated material, labor, machine, overhead, and outside-processing costs, apportioned to the units still in process.

$$V_{WIP} = C_{material} + C_{labor} + C_{overhead} + C_{outside}$$

#### Equivalent Units (Process Manufacturing / Repetitive)

When units are partially complete, equivalent units convert partial progress into whole-unit equivalents:

$$EU_{material} = Q_{complete} + Q_{WIP} \times \%_{material}$$



$$EU_{conversion} = Q_{complete} + Q_{WIP} \times \%_{conversion}$$



$$\text{Cost per EU} = \frac{\text{Costs incurred}}{EU}$$

**Example**

A period has 800 units completed and 200 units in WIP. WIP is 100% complete for material and 40% complete for conversion. Material cost incurred is $26,000; conversion cost incurred is $21,000.

$$EU_{material} = 800 + 200 \times 1.0 = 1000$$



$$EU_{conversion} = 800 + 200 \times 0.4 = 880$$



$$\text{Material cost per EU} = \frac{26000}{1000} = \$26.00$$



$$\text{Conversion cost per EU} = \frac{21000}{880} \approx \$23.86$$



$$V_{WIP} = 200 \times 26.00 + 200 \times 0.4 \times 23.86 = 5200 + 1909 = \$7{,}109 \text{ (approx.)}$$

**Output**

| Item | Value |
| --- | --- |
| Material in WIP | $5,200 |
| Conversion in WIP | $1,909 |
| Total WIP value | $7,109 (approx.) |

#### Valuation at Standard vs. Actual

| Approach | Description | Notes |
| --- | --- | --- |
| Standard cost | WIP valued at standard rates for operations completed | Variances captured separately at order close |
| Actual cost | WIP valued at actual issue costs and actual labor | Requires complete, timely reporting |
| Cost-to-date with percent complete | Value based on percentage of standard cost earned | Common for long-cycle or project work |

**Key Points**

- Standard-cost systems typically accumulate WIP at standard for completed operations and track variances (usage, efficiency, rate) separately.
- Costing method choice affects financial statements; the applicable accounting standards and policies determine acceptable practice [Unverified for any specific jurisdiction; confirm with accounting policy].

---

### WIP Accounting Flow

```mermaid
flowchart LR
    RM[Raw Material Inventory] -->|Issue / Backflush| WIP[WIP Inventory Account]
    LAB[Direct Labor Applied] --> WIP
    OH[Applied Overhead] --> WIP
    OSP[Outside Processing] --> WIP
    WIP -->|Completion Receipt| FG[Finished Goods Inventory]
    WIP -->|Scrap| SCR[Scrap Expense]
    WIP -->|Order Close| VAR[Manufacturing Variances]
```

#### Typical Journal Entries

**Example**

| Event | Debit | Credit |
| --- | --- | --- |
| Issue components to order | WIP - Material | Raw Materials |
| Post direct labor | WIP - Labor | Payroll Clearing / Labor Absorbed |
| Apply overhead | WIP - Overhead | Overhead Absorbed |
| Receive finished goods | Finished Goods | WIP |
| Report scrap | Scrap Expense | WIP |
| Close order with residual | Variance account | WIP |

---

### Data Model Overview

```mermaid
erDiagram
    SHOP_ORDER ||--|{ ORDER_OPERATION : contains
    ORDER_OPERATION ||--o{ WIP_BALANCE : holds
    ORDER_OPERATION ||--o{ WIP_MOVE_TXN : generates
    SHOP_ORDER ||--o{ MATERIAL_ISSUE : consumes
    SHOP_ORDER ||--o{ WIP_COST_ENTRY : accumulates
    LOCATION ||--o{ WIP_BALANCE : stores
    WIP_BALANCE {
        bigint wip_id PK
        int shop_order_id FK
        int operation_seq FK
        varchar location_code FK
        varchar lot_number
        decimal qty_on_hand
        varchar status
        timestamp last_updated
    }
    WIP_MOVE_TXN {
        bigint move_id PK
        int shop_order_id FK
        int from_operation FK
        int to_operation FK
        varchar from_location
        varchar to_location
        decimal qty_moved
        varchar txn_type
        timestamp txn_ts
    }
    WIP_COST_ENTRY {
        bigint cost_id PK
        int shop_order_id FK
        int operation_seq FK
        varchar cost_element
        decimal amount
        varchar basis
        timestamp posted_ts
    }
```

#### Example DDL

**Example**

```sql
CREATE TABLE wip_balance (
    wip_id          BIGSERIAL PRIMARY KEY,
    shop_order_id   INT           NOT NULL REFERENCES shop_order(shop_order_id),
    operation_seq   INT           NOT NULL,
    location_code   VARCHAR(20)   NOT NULL,
    lot_number      VARCHAR(30),
    qty_on_hand     NUMERIC(14,4) NOT NULL CHECK (qty_on_hand >= 0),
    status          VARCHAR(15)   NOT NULL
        CHECK (status IN ('QUEUE','SETUP','RUN','INSPECTION','REWORK','HOLD','OUTSIDE','COMPLETE')),
    last_updated    TIMESTAMPTZ   NOT NULL DEFAULT now(),
    UNIQUE (shop_order_id, operation_seq, location_code, lot_number, status)
);

CREATE TABLE wip_move_txn (
    move_id         BIGSERIAL PRIMARY KEY,
    shop_order_id   INT           NOT NULL REFERENCES shop_order(shop_order_id),
    from_operation  INT,
    to_operation    INT,
    from_location   VARCHAR(20),
    to_location     VARCHAR(20),
    qty_moved       NUMERIC(14,4) NOT NULL CHECK (qty_moved > 0),
    txn_type        VARCHAR(15)   NOT NULL
        CHECK (txn_type IN ('MOVE','COMPLETE','SCRAP','REWORK','RETURN','RECEIPT')),
    txn_ts          TIMESTAMPTZ   NOT NULL DEFAULT now(),
    idempotency_key VARCHAR(64)   UNIQUE
);

CREATE INDEX ix_wip_order_op ON wip_balance (shop_order_id, operation_seq);
CREATE INDEX ix_wip_location ON wip_balance (location_code, status);
```

#### Move Transaction Logic

**Example**

```python
def move_wip(db, order_id, from_op, to_op, qty, scrap_qty, now, idem_key):
    # Idempotency: ignore replayed transactions
    if db.exists_txn(idem_key):
        return db.get_txn(idem_key)

    src = db.get_wip(order_id, from_op, status="RUN")
    if src is None or src["qty_on_hand"] < (qty + scrap_qty):
        raise ValueError("Insufficient WIP quantity at source operation")

    with db.transaction():
        # Decrement source
        db.adjust_wip(src["wip_id"], -(qty + scrap_qty))

        # Increment destination queue
        db.upsert_wip(order_id, to_op, status="QUEUE", delta=qty)

        # Record scrap if any
        if scrap_qty > 0:
            db.insert_txn(order_id, from_op, None, scrap_qty, "SCRAP", now, idem_key + ":S")

        db.insert_txn(order_id, from_op, to_op, qty, "MOVE", now, idem_key)

        # Post standard cost absorption for completed operation
        db.post_operation_cost(order_id, from_op, qty)

    return {"status": "ok", "moved": qty, "scrapped": scrap_qty}
```

---

### Location and Physical Control

WIP is physical inventory and requires physical controls in addition to system records.

**Key Points**

- **Defined WIP locations:** Staging areas, machine-side queues, inspection holds, rework benches, and outside-processing dock, each with a location code.
- **Visual controls:** Floor markings, labeled racks, kanban squares, and container tags.
- **Standardized containers and labels:** Each container carries an order number, operation, quantity, and lot barcode.
- **Cycle counting of WIP:** Periodic counts reconcile system quantities to physical quantities; discrepancies trigger adjustment transactions.
- **Quarantine areas:** Nonconforming or held material is segregated and status-flagged to prevent inadvertent consumption.

#### Data Capture at Move Points

| Capture Point | Technology | Data Recorded |
| --- | --- | --- |
| Start of operation | Barcode scan of traveler / work order | Order, operation, operator, start time |
| Completion of operation | Scan + quantity entry or count from machine | Good qty, scrap qty, reason |
| Movement between areas | RFID portal or location-tag scan | From/to location, timestamp |
| Inspection gate | Quality terminal | Pass/fail, defect codes |
| Outside processing send/receive | Shipping/receiving scan | Vendor, qty, lot, PO |

---

### WIP Metrics and Analysis

#### Little's Law

For a stable production system, average WIP, throughput, and cycle time are related by:

$$WIP_{avg} = TH \times CT$$

where $TH$ is average throughput (units per unit time) and $CT$ is average cycle time (time from release to completion).

**Example**

A line completes 40 units per day (TH) and the average shop order takes 6 days from release to completion (CT):

$$WIP_{avg} = 40 \times 6 = 240 \text{ units}$$

If the plant reduces cycle time to 4 days at the same throughput:

$$WIP_{avg} = 40 \times 4 = 160 \text{ units}$$

This is a reduction of 80 units, or about 33%, of average WIP.

#### Key WIP Indicators

| KPI | Formula / Definition | Insight |
| --- | --- | --- |
| Average WIP | Time-averaged units or value on floor | Overall floor loading |
| WIP turnover | Cost of goods manufactured ÷ average WIP value | Speed of conversion |
| WIP days | Average WIP value ÷ daily COGM | Days of cost tied in production |
| Manufacturing cycle time | Order release to completion | Lead-time performance |
| Queue time ratio | Queue time ÷ total cycle time | Share of time waiting |
| Manufacturing cycle efficiency | Value-added time ÷ total cycle time | Flow quality |
| Aged WIP | Value or count of orders exceeding age threshold | Stalled or forgotten jobs |
| WIP accuracy | Cycle-count matches ÷ counts performed | Reliability of tracking |
| Work-center WIP load | Queue hours ÷ available capacity hours | Bottleneck detection |

**Example**

A work center has 96 hours of queued work and 32 hours of available capacity per day.

$$\text{Queue Days} = \frac{96}{32} = 3 \text{ days}$$

Newly arriving orders should expect roughly three days of queue time at this work center, assuming stable arrivals and capacity [Inference; actual delay depends on dispatch rules and variability].

---

### WIP Aging and Exception Management

Orders that sit unchanged are often symptoms of shortages, quality holds, or lost paperwork. A systematic aging report surfaces these.

**Example**

```sql
SELECT
    w.shop_order_id,
    w.operation_seq,
    w.location_code,
    w.status,
    w.qty_on_hand,
    now() - w.last_updated AS idle_duration
FROM wip_balance w
WHERE w.qty_on_hand > 0
  AND w.status IN ('QUEUE','HOLD','INSPECTION')
  AND w.last_updated < now() - INTERVAL '72 hours'
ORDER BY idle_duration DESC;
```

**Output**

| shop_order_id | operation_seq | location_code | status | qty_on_hand | idle_duration |
| --- | --- | --- | --- | --- | --- |
| 40217 | 30 | INSP-02 | INSPECTION | 120 | 6 days 04:12:00 |
| 40193 | 20 | CNC-QUEUE | QUEUE | 85 | 4 days 11:40:00 |
| 40255 | 40 | HOLD-A | HOLD | 60 | 3 days 02:05:00 |

#### Exception Categories

| Exception | Detection Rule | Typical Action |
| --- | --- | --- |
| Stalled order | No transaction for a set threshold | Expedite, investigate shortage |
| Negative WIP | Computed quantity below zero | Correct unreported receipts or missed issue |
| Overissue | Issued qty exceeds requirement beyond tolerance | Review usage variance, BOM accuracy |
| Unreceived completion | Final op complete, no stock receipt | Post receipt to stock |
| Orphan WIP | Balance exists on closed/cancelled order | Return to stock, scrap, or adjust |
| Cost without quantity | Labor posted, no qty progress | Audit reporting practice |

---

### Reconciliation and Period-End Procedures

```mermaid
flowchart TD
    A[Period-End Cutoff] --> B[Post All Pending Labor and Material Transactions]
    B --> C[Run Physical or Cycle Count of WIP]
    C --> D{System vs Physical Match?}
    D -- No --> E[Investigate Variances]
    E --> F[Post Adjustment Transactions]
    F --> G[Recalculate WIP Value]
    D -- Yes --> G
    G --> H[Compare Subledger to General Ledger WIP Account]
    H --> I{Balanced?}
    I -- No --> J[Reconcile and Correct Postings]
    J --> H
    I -- Yes --> K[Close Period and Report WIP Valuation]
```

**Key Points**

- The WIP subledger (sum of order-level accumulated costs) should reconcile to the general-ledger WIP control account.
- Orders that are physically complete but not yet closed distort WIP value and must be identified before period end.
- Adjustments for count differences should carry reason codes to support audit review.

---

### Integration with MRP/ERP Modules

| Module | Interaction with WIP Tracking |
| --- | --- |
| MRP / Planning | Treats open shop-order quantities as scheduled receipts; WIP status informs net requirements and rescheduling |
| Shop Floor Control | Provides dispatch lists and operation status; source of move and completion transactions |
| Inventory Management | Maintains WIP as an inventory state; handles issues, returns, and completion receipts |
| Cost Accounting | Accumulates and values WIP; posts variances at order close |
| Quality Management | Places lots on hold, records inspection results, drives rework/scrap dispositions |
| Purchasing | Outside-processing orders create WIP outside the plant |
| Capacity Planning | Uses WIP queue hours to assess load and projected completion |
| Maintenance | Machine downtime creates queue buildup and is correlated to WIP accumulation |

---

### Special Cases

#### Rework and Repair

- Units failing inspection are either routed to a rework operation (additional labor and material charged to the same order) or to a separate rework order.
- Rework cost should be visible separately so that quality cost is measurable.

#### Scrap

- Scrap reduces WIP quantity and moves cost from WIP to a scrap expense account.
- Scrap reported at a later operation carries more accumulated cost than scrap at an early operation, so location of scrap is significant.

$$C_{scrap} = Q_{scrap} \times \sum_{k=1}^{j} c_k$$

where $c_k$ is the per-unit cost accumulated at operation $k$ and $j$ is the operation where scrap is detected.

**Example**

Per-unit cost accumulation is $4 (Op 10), $6 (Op 20), and $9 (Op 30). Five units are scrapped at Op 30:

$$C_{scrap} = 5 \times (4 + 6 + 9) = 5 \times 19 = \$95$$

#### Co-Products and By-Products

- Co-products share joint costs, allocated by a defined basis (for example, relative sales value or physical yield).
- By-products may be valued at net realizable value and credited to WIP.

#### Outside Processing (Subcontracting)

- Material shipped to a vendor remains company-owned WIP; it is tracked in an "at vendor" location.
- The receipt from the vendor adds processing cost and returns quantity to in-house WIP.
- Vendor-held WIP should be periodically confirmed with the supplier.

#### Engineer-to-Order and Long-Cycle Projects

- WIP may span many months and be valued using percentage-of-completion or cost-to-date approaches, subject to applicable accounting standards [Unverified for specific standards; confirm with accounting policy].

#### Repetitive and Flow Manufacturing

- Individual shop orders may be replaced by rate-based schedules and periodic count-point or backflush reporting.
- WIP is often estimated from line counts between reporting points.

---

### Illustration: WIP Accumulation Across a Routing

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 320" role="img" aria-label="WIP accumulation across routing">
<title>WIP Accumulation Across a Routing (svg_diagram)</title>
<rect x="0" y="0" width="780" height="320" fill="#ffffff" stroke="#cccccc" />
<text x="390" y="26" font-family="Arial, sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="#222">WIP Accumulation Across a Routing (svg_diagram)</text>
<rect x="30" y="90" width="110" height="70" rx="6" fill="#e8f1fb" stroke="#2f6fb5" />
<text x="85" y="120" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#222">Stores</text>
<text x="85" y="138" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#444">Raw Material</text>
<rect x="200" y="90" width="110" height="70" rx="6" fill="#fdf3dc" stroke="#c48a10" />
<text x="255" y="120" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#222">Op 10 Cut</text>
<text x="255" y="138" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#444">Queue + Run</text>
<rect x="370" y="90" width="110" height="70" rx="6" fill="#fdf3dc" stroke="#c48a10" />
<text x="425" y="120" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#222">Op 20 Machine</text>
<text x="425" y="138" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#444">Queue + Run</text>
<rect x="540" y="90" width="110" height="70" rx="6" fill="#fdf3dc" stroke="#c48a10" />
<text x="595" y="120" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#222">Op 30 Assemble</text>
<text x="595" y="138" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#444">Queue + Run</text>
<rect x="690" y="90" width="70" height="70" rx="6" fill="#e6f5e9" stroke="#2e8b45" />
<text x="725" y="120" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#222">FG</text>
<text x="725" y="138" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#444">Stock</text>
<line x1="140" y1="125" x2="200" y2="125" stroke="#555" stroke-width="1.5" />
<line x1="310" y1="125" x2="370" y2="125" stroke="#555" stroke-width="1.5" />
<line x1="480" y1="125" x2="540" y2="125" stroke="#555" stroke-width="1.5" />
<line x1="650" y1="125" x2="690" y2="125" stroke="#555" stroke-width="1.5" />

<text x="170" y="115" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#555">Issue</text>

<text x="340" y="115" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#555">Move</text>

<text x="510" y="115" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#555">Move</text>

<text x="670" y="115" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#555">Receipt</text>

<rect x="200" y="220" width="450" height="14" fill="#f3e8f7" stroke="#8a3fa0" />
<text x="425" y="250" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#222">WIP boundary: from material issue until receipt to finished goods</text>
<text x="425" y="285" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#444">Cost accumulates at each operation: material + labor + overhead</text>
</svg>

---

### Design Considerations and Best Practices

**Key Points**

- **Track at the level that decisions require:** Over-granular tracking creates noise; under-granular tracking hides bottlenecks.
- **Prefer point-of-activity capture:** Scans at the work center beat end-of-shift batch entry for accuracy and timeliness.
- **Enforce transaction integrity:** Prevent moves exceeding available quantity; use idempotency keys for replay safety.
- **Define explicit statuses:** Distinguish queue, run, hold, inspection, rework, and outside processing so reports are meaningful.
- **Limit WIP deliberately:** Techniques such as CONWIP, kanban, and drum-buffer-rope cap WIP to shorten lead times [behavior and benefit vary by environment and implementation].
- **Reconcile routinely:** Cycle-count WIP and compare subledger to general ledger, not only at year-end.
- **Close orders promptly:** Completed but open orders accumulate stale WIP and distort variances.
- **Segregate held material:** Quality holds and quarantine must block consumption in the system.
- **Keep routings and standards current:** Stale standards distort WIP valuation and earned-hour calculations.
- **Provide supervisor exception queues:** Aging, negative WIP, and orphan balances need visible ownership.
- **Audit trail:** Log every quantity and cost change with user, device, and timestamp.
- **Manage change:** Operator training on why moves must be reported drives data quality more than any technology.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Unreported moves | System shows material at the wrong operation | Scan-based moves, dispatch validation |
| Late scrap reporting | Cost misallocated, false availability | Mandatory scrap prompt at completion |
| Backflushing with inaccurate BOMs | Inventory drift between stores and WIP | BOM accuracy audits, usage variance review |
| Open orders never closed | Inflated WIP value, stale variances | Automated close rules, aged-order review |
| No physical WIP locations | Material "lost" on the floor | Defined locations and labeled containers |
| Ignoring outside-processing WIP | Understated on-hand at vendors | Vendor-held location and periodic confirmation |
| Treating WIP as unlimited | Long lead times, cash tied up | WIP limits, pull-based release |
| Mixing rework and production cost | Hidden quality cost | Separate rework operations or orders |

---

### Conclusion

Work in Process tracking connects the physical flow of material on the shop floor with the quantity, status, and financial records in the ERP system. Effective implementations choose a tracking granularity that matches decision needs, capture movements at the point of activity, maintain rigorous transaction integrity, value WIP consistently at period end, and continuously reconcile system records to physical counts and the general ledger. Metrics such as WIP turnover, cycle time, queue ratios, and aged WIP convert tracking data into actionable insight for bottleneck removal and lead-time reduction. Specific transaction names, statuses, and configuration options vary by ERP/MES product and version.

---

**Related Topics**

- Shop Floor Data Collection and Labor Reporting
- Dispatch Lists and Operation Sequencing
- Backflushing Strategies and Inventory Accuracy
- Standard Costing, Variance Analysis, and Job Costing
- Lot and Serial Traceability and Genealogy
- Kanban, CONWIP, and Pull-Based WIP Control
- Theory of Constraints and Drum-Buffer-Rope
- Cycle Counting and Inventory Reconciliation
- Outside Processing and Subcontract Manufacturing
- Manufacturing Execution Systems (MES) Integration