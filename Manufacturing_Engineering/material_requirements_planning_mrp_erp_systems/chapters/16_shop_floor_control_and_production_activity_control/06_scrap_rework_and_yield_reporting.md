## Scrap, Rework, and Yield Reporting


Scrap, rework, and yield reporting is the discipline of capturing, classifying, costing, and analyzing the units that do not pass through production as planned. In a Material Requirements Planning (MRP) and ERP environment, these transactions are the mechanism by which the gap between planned quantities (start quantity, BOM quantities, routing standards) and actual results (good output, defective output, material consumed) is recorded and fed back into inventory, costing, planning, and quality systems.

- **Scrap** is material that has been irrecoverably lost or rejected and will not be converted into a sellable or usable item (or will be sold or disposed of at salvage value).
- **Rework** is nonconforming material that is reprocessed, repaired, or re-inspected to bring it to specification, consuming additional labor, machine time, and possibly material.
- **Yield** is the ratio of good output to input, quantifying how much of what was started emerged as acceptable product.

These three concepts are tightly coupled: every unit started ends up as good output, scrap, or rework (which later resolves into good or scrap). Reporting them accurately is essential for closed-loop MRP, since MRP time-phases requirements using planned yield and scrap factors, and the shop floor is the only source of truth on whether those assumptions hold.

---

### Purpose and Business Value

**Key Points**

- **Inventory accuracy:** Scrap and rework movements adjust WIP and stock balances; unreported scrap creates phantom inventory that later surfaces as shortages.
- **Planning accuracy:** MRP relies on scrap/yield factors to inflate gross requirements. Actual reporting validates or corrects those factors.
- **Cost accuracy:** Scrap and rework represent cost of poor quality (COPQ) and must be captured in job costing, variance analysis, and product cost rollups.
- **Order completion control:** Shortfalls due to scrap may require order completion of a reduced quantity, an additional replacement order, or a rework operation.
- **Quality improvement:** Reason codes, defect codes, and Pareto analysis direct corrective action toward the largest loss drivers.
- **Traceability and compliance:** Nonconforming material dispositions must be documented in regulated industries (for example, aerospace, medical devices, food, pharmaceuticals).
- **Supplier and process feedback:** Scrap attributed to purchased material supports supplier performance reviews; scrap attributed to process supports engineering changes.

---

### Core Definitions and Concepts

| Term | Definition | Typical System Treatment |
| --- | --- | --- |
| Scrap | Units or material rejected and not reprocessed | Reduces WIP quantity, posts cost to scrap expense (or salvage) |
| Rework | Reprocessing of nonconforming units to meet specification | Adds cost to the order, routes units through rework operations |
| Repair | Action on nonconforming product that makes it usable but not fully to original spec | Often requires concession/deviation approval |
| Regrind / Recycle | Reprocessing scrap material into raw input (common in plastics, metals) | Returns material to inventory or feeds back into the process |
| Yield | Good output divided by total input | KPI and planning parameter |
| First-Pass Yield (FPY) | Good units produced first time without rework | Quality and process capability indicator |
| Rolled Throughput Yield (RTY) | Product of FPY across sequential operations | Multi-step process yield |
| Shrinkage | Planned or expected loss (often a BOM or routing percentage) | Applied in MRP requirement calculation |
| Salvage / Scrap value | Recoverable value from sold or recycled scrap | Credited against scrap loss |
| Nonconformance | Item or lot that fails to meet requirements | Triggers disposition (use-as-is, rework, scrap, return to vendor) |
| Disposition | Decision made regarding nonconforming material | Recorded transaction with authority and reason |

#### Planned vs. Actual Loss

| Category | Origin | Example |
| --- | --- | --- |
| Planned (expected) scrap | Engineering-defined factor in BOM or routing | 3% component scrap factor for a stamped part |
| Unplanned (abnormal) scrap | Random or assignable-cause event | Tool failure ruins a batch |
| Normal rework | Known, budgeted repair step | Touch-up paint operation |
| Abnormal rework | Unexpected defect requiring extra processing | Weld defects found at inspection |

Normal losses are typically absorbed into the standard cost of good units; abnormal losses are typically charged to a period expense or variance account, subject to the company's costing policy and applicable accounting standards [Unverified for any specific jurisdiction; confirm with accounting policy].

---

### Scrap, Rework, and Yield in the Manufacturing Flow

```mermaid
flowchart TD
    A[Units In Operation] --> B{Inspection / Result}
    B -- Conforming --> C[Good Qty: Move to Next Op]
    B -- Nonconforming --> D{Disposition Decision}
    D -- Scrap --> E[Scrap Transaction: Reason Code, Cost to Scrap Expense]
    D -- Rework --> F[Rework Operation: Additional Labor and Material]
    D -- Use As Is / Concession --> G[Deviation Approval: Continue]
    D -- Return to Vendor --> H[RTV Transaction]
    F --> I{Re-Inspection}
    I -- Pass --> C
    I -- Fail --> D
    E --> J[Update WIP Qty and Order Shortfall]
    J --> K{Shortfall Action}
    K -- Complete Short --> L[Close at Reduced Qty]
    K -- Replace --> M[Add Qty or Create Replacement Order]
```

---

### Yield Fundamentals

#### Basic Yield Formulas

$$Y = \frac{Q_{good}}{Q_{in}}$$



$$\text{Scrap Rate} = \frac{Q_{scrap}}{Q_{in}} = 1 - Y \quad \text{(when there is no rework or WIP remaining)}$$

Where the operation has rework in play, the following relationships hold for a period or lot:

$$Q_{in} = Q_{good,first} + Q_{rework} + Q_{scrap}$$



$$FPY = \frac{Q_{good,first}}{Q_{in}}$$



$$Y_{final} = \frac{Q_{good,first} + Q_{rework,recovered}}{Q_{in}}$$

**Example**

An operation starts 1,000 units. Inspection finds 900 good the first time, 70 requiring rework, and 30 scrapped. Of the 70 reworked units, 60 pass re-inspection and 10 are scrapped.

$$FPY = \frac{900}{1000} = 0.90 \; (90\%)$$



$$Q_{scrap,total} = 30 + 10 = 40$$



$$Y_{final} = \frac{900 + 60}{1000} = 0.96 \; (96\%)$$

**Output**

| Metric | Value |
| --- | --- |
| First-pass yield | 90.0% |
| Rework rate | 7.0% |
| Rework recovery rate | 60 ÷ 70 = 85.7% |
| Total scrap | 40 units (4.0%) |
| Final yield | 96.0% |

#### Rolled Throughput Yield

For a sequence of $n$ operations with first-pass yields $FPY_1, \ldots, FPY_n$:

$$RTY = \prod_{k=1}^{n} FPY_k$$

**Example**

Three operations have FPY of 98%, 95%, and 92%.

$$RTY = 0.98 \times 0.95 \times 0.92 = 0.8565 \; (85.7\%)$$

Although each step appears healthy, only about 85.7% of units emerge defect-free without rework, which illustrates how hidden rework accumulates across a routing.

#### Cumulative Yield and Start Quantity

To obtain a target good quantity $Q_{target}$ from a routing whose operation yields are $y_1, \ldots, y_n$, the required start quantity is:

$$Q_{start} = \frac{Q_{target}}{\prod_{k=1}^{n} y_k}$$

**Example**

A customer order requires 500 good units. Operation yields are 0.97, 0.94, and 0.99.

$$\prod y_k = 0.97 \times 0.94 \times 0.99 \approx 0.9027$$



$$Q_{start} = \frac{500}{0.9027} \approx 553.9 \Rightarrow 554 \text{ units}$$

This is the essence of how scrap allowances inflate MRP planned order quantities.

---

### Scrap and Yield in MRP Planning Parameters

MRP uses scrap and yield assumptions to inflate planned quantities so that expected losses do not create shortages. These parameters are defined at different levels, and terminology varies across ERP products.

| Parameter Level | Description | Effect |
| --- | --- | --- |
| Item-level yield / shrinkage factor | Percentage loss for the item as produced | Inflates planned order quantity |
| Component scrap factor (BOM line) | Percentage loss of a component when consumed | Increases component gross requirement |
| Operation scrap / yield (routing) | Expected loss at a specific operation | Inflates quantity at earlier operations only |
| Fixed scrap quantity | Setup scrap independent of lot size | Adds constant quantity per order |
| Lot-size dependent scrap | Percentage applied to order quantity | Scales with order size |

#### Component Requirement with Scrap Factor

$$R_{comp} = Q_{parent} \times \frac{BOMQty}{BaseQty} \times (1 + s_{comp})$$

where $s_{comp}$ is the component scrap factor expressed as a fraction.

Some systems define scrap as a percentage of gross input rather than of net output. The two conventions differ:

$$\text{Gross-based:} \quad R = \frac{Q_{net}}{1 - s} \qquad \text{Net-based:} \quad R = Q_{net} \times (1 + s)$$

**Example**

Net requirement is 1,000 units and scrap is 5%.

$$\text{Net-based: } R = 1000 \times 1.05 = 1050$$



$$\text{Gross-based: } R = \frac{1000}{0.95} \approx 1052.6$$

The difference is small at low scrap rates but grows as scrap increases. Which convention applies depends on the ERP product and its configuration [behavior varies by system and version].

#### Operation-Level Scrap Effect on Upstream Quantities

Scrap at operation $k$ inflates the required quantity for operations $1$ through $k$ but not for later operations. For a routing with operation yields $y_1, \ldots, y_n$ and a target good output $Q_{target}$, the quantity that must enter operation $k$ is:

$$Q_{in,k} = \frac{Q_{target}}{\prod_{j=k}^{n} y_j}$$

**Example**

Target 500 good units. Yields: Op 10 = 0.97, Op 20 = 0.94, Op 30 = 0.99.

| Operation | Yield | Qty In (required) |
| --- | --- | --- |
| Op 30 | 0.99 | 500 ÷ 0.99 ≈ 505.1 |
| Op 20 | 0.94 | 505.1 ÷ 0.94 ≈ 537.3 |
| Op 10 | 0.97 | 537.3 ÷ 0.97 ≈ 553.9 |

---

### Scrap Reporting Transactions

**Key Points**

| Element | Description |
| --- | --- |
| Shop order / operation | Where the loss occurred, which determines accumulated cost at that point |
| Quantity and unit of measure | Number of units or weight scrapped |
| Scrap reason code | Standardized cause (see taxonomy below) |
| Responsibility / cost center | Department, machine, supplier, or operator group associated with the cause |
| Lot / serial number | Identification of affected units for traceability |
| Disposition | Scrap, salvage, regrind, return to vendor, hold |
| Reporter and timestamp | Operator ID, device, server-side time |
| Salvage value | Recoverable amount, if applicable |
| Approval | Supervisor or quality approval above a defined threshold |

#### Scrap Reason Code Taxonomy

| Category | Example Codes | Typical Owner |
| --- | --- | --- |
| Material | Supplier defect, wrong material, damaged in handling, expired | Purchasing / Supplier Quality |
| Machine | Tool wear, machine malfunction, calibration drift | Maintenance / Engineering |
| Method | Incorrect routing step, inadequate work instruction | Manufacturing Engineering |
| Operator | Setup error, handling damage, missed step | Production / Training |
| Design | Tolerance stack-up, unmanufacturable feature | Product Engineering |
| Measurement | Gauge error, false reject | Quality |
| Environment | Contamination, temperature, humidity | Facilities / Process |
| Planned | Setup scrap, first-piece adjustment, trim | Process Engineering |

This aligns with a Ishikawa-style (6M) classification: Material, Machine, Method, Man, Measurement, Mother Nature (environment).

#### Scrap Timing and Cost Accumulation

Scrap carries the accumulated cost of every operation completed up to the point of detection.

$$C_{scrap} = Q_{scrap} \times \sum_{k=1}^{j} c_k - V_{salvage}$$

where $c_k$ is the per-unit cost accumulated at operation $k$, $j$ is the operation where scrap is recorded, and $V_{salvage}$ is any recoverable value.

**Example**

Per-unit accumulated costs: Op 10 = $4.00, Op 20 = $6.00, Op 30 = $9.00, Op 40 = $5.00. Twelve units are scrapped at Op 40, with salvage of $1.50 per unit.

$$C_{scrap} = 12 \times (4 + 6 + 9 + 5) - 12 \times 1.50 = 12 \times 24 - 18 = 288 - 18 = \$270$$

**Output**

| Item | Amount |
| --- | --- |
| Gross scrap cost | $288.00 |
| Salvage recovery | $18.00 |
| Net scrap loss | $270.00 |

**Key Points**

- Detecting defects early (for example, inspection at Op 10 rather than Op 40) reduces per-unit scrap cost; this is the economic argument for in-process inspection and poka-yoke devices.

---

### Rework Reporting

#### Rework Handling Methods

| Method | Description | Pros | Cons |
| --- | --- | --- | --- |
| Rework operation on the same order | An added or existing rework operation in the routing | Simple, keeps cost on the original order | Distorts routing standards and lead-time if used heavily |
| Separate rework order | A distinct order created to repair specific units | Clear cost isolation, own status and tracking | More administration, needs linkage to the parent order |
| Rework via disassembly | Units are disassembled and components returned or re-issued | Recovers components | Labor-intensive, requires component tracking |
| Reprocess (return to earlier operation) | Units re-enter the routing at an earlier operation | Uses standard operations | Can create WIP loops and queue confusion |
| Off-line repair cell | Dedicated area with its own labor and reporting | Specialized skills, measurable | Requires transfer transactions |

#### Rework Cost Treatment

$$C_{rework} = H_{rework} \times R_{labor} + M_{rework} + OH_{rework}$$

where $H_{rework}$ is rework labor hours, $R_{labor}$ is the labor rate, $M_{rework}$ is additional material consumed, and $OH_{rework}$ is applied overhead.

**Example**

Rework of a lot takes 6.5 hours at $32/hour, uses $45 of additional material, and applies overhead at 120% of labor.

$$C_{labor} = 6.5 \times 32 = \$208$$



$$OH = 1.20 \times 208 = \$249.60$$



$$C_{rework} = 208 + 45 + 249.60 = \$502.60$$

**Output**

| Component | Amount |
| --- | --- |
| Rework labor | $208.00 |
| Rework material | $45.00 |
| Applied overhead | $249.60 |
| Total rework cost | $502.60 |

#### Rework Decision Economics

Rework is economical only when the cost to recover a unit is lower than the loss from scrapping it (net of replacement cost):

$$c_{rework,unit} < c_{scrap,unit} - V_{salvage} + c_{replace,unit}$$

If this inequality does not hold, scrapping is typically preferable [Inference; ignores non-financial factors such as schedule, customer commitment, quality risk, and regulatory limits on rework loops].

**Key Points**

- Many regulated industries cap the number of rework cycles or require formal approval and documentation for each rework instance.
- Rework introduces added handling and process variation; reworked units may carry a higher latent defect risk, which can influence disposition policy [Inference; varies by product and process].

---

### Nonconformance and Disposition Workflow

```mermaid
stateDiagram-v2
    [*] --> Detected: Defect found at operation or inspection
    Detected --> Quarantined: Material tagged and moved to hold location
    Quarantined --> UnderReview: Nonconformance record opened
    UnderReview --> Scrap: Disposition - scrap
    UnderReview --> Rework: Disposition - rework
    UnderReview --> UseAsIs: Disposition - use as is (concession)
    UnderReview --> ReturnToVendor: Disposition - return to vendor
    UnderReview --> Regrade: Disposition - downgrade / sell as second
    Rework --> ReInspection: Rework complete
    ReInspection --> Released: Pass
    ReInspection --> UnderReview: Fail
    UseAsIs --> Released
    Regrade --> Released
    Scrap --> Closed: Scrap posted
    ReturnToVendor --> Closed: RTV posted
    Released --> Closed
    Closed --> [*]
```

**Key Points**

- **Quarantine location:** Nonconforming material should be physically and systemically segregated so it cannot be consumed by subsequent operations.
- **Authority levels:** Disposition rights are typically restricted by role and value threshold (for example, operator can report, quality engineer can disposition, materials review board approves high-value scrap).
- **Corrective action linkage:** Significant or repeat nonconformances are linked to corrective and preventive action (CAPA) records.

---

### Inventory and Accounting Effects

#### Quantity Effects

| Event | WIP Qty | Stock Qty | Order Qty Status |
| --- | --- | --- | --- |
| Scrap reported at operation | Decrease | No change | Good qty shortfall vs. order qty |
| Scrap of raw material in stores | No change | Decrease | Not order-related |
| Rework send to rework operation | Moves within order | No change | No change until resolved |
| Rework recovery | Moves forward | No change | Restores good qty |
| Return to vendor (purchased component) | Decrease or none | Decrease | Vendor debit/credit memo |
| Regrind returned to inventory | Decrease | Increase (regrind item) | Recycled material |

#### Journal Entries

**Example**

| Event | Debit | Credit |
| --- | --- | --- |
| Normal scrap (absorbed in standard) | Scrap Expense / Manufacturing Variance | WIP |
| Abnormal scrap | Abnormal Loss / Period Expense | WIP |
| Salvage sale of scrap | Cash / Receivable, Scrap Recovery | Scrap Expense (or Other Income) |
| Rework labor posted | WIP (or Rework Expense) | Labor Absorbed |
| Rework material issued | WIP (or Rework Expense) | Raw Materials |
| Regrind returned to stock | Regrind Inventory | WIP |
| Supplier-related scrap recovery (claim) | Vendor Receivable | Purchase Price Variance / Scrap Expense |

Classification of losses as normal versus abnormal, and inclusion in inventory cost versus period expense, follows applicable accounting policy and standards [Unverified for any specific jurisdiction; confirm with accounting policy].

---

### Data Model Overview

```mermaid
erDiagram
    SHOP_ORDER ||--|{ ORDER_OPERATION : contains
    ORDER_OPERATION ||--o{ SCRAP_TXN : records
    ORDER_OPERATION ||--o{ REWORK_TXN : records
    ORDER_OPERATION ||--o{ YIELD_SUMMARY : summarizes
    REASON_CODE ||--o{ SCRAP_TXN : classifies
    REASON_CODE ||--o{ REWORK_TXN : classifies
    NONCONFORMANCE ||--o{ SCRAP_TXN : dispositions
    NONCONFORMANCE ||--o{ REWORK_TXN : dispositions
    EMPLOYEE ||--o{ SCRAP_TXN : reports
    SCRAP_TXN {
        bigint scrap_id PK
        int shop_order_id FK
        int operation_seq FK
        decimal qty_scrapped
        varchar uom
        varchar reason_code FK
        varchar disposition
        decimal accumulated_cost
        decimal salvage_value
        varchar lot_number
        int reported_by FK
        timestamp reported_ts
        varchar status
    }
    REWORK_TXN {
        bigint rework_id PK
        int shop_order_id FK
        int operation_seq FK
        decimal qty_reworked
        decimal qty_recovered
        decimal qty_scrapped_after
        varchar reason_code FK
        int rework_cycle
        timestamp started_ts
        timestamp closed_ts
    }
    YIELD_SUMMARY {
        bigint yield_id PK
        int shop_order_id FK
        int operation_seq FK
        decimal qty_in
        decimal qty_good_first
        decimal qty_rework
        decimal qty_scrap
        decimal fpy
        decimal final_yield
    }
```

#### Example DDL

**Example**

```sql
CREATE TABLE reason_code (
    code         VARCHAR(10) PRIMARY KEY,
    category     VARCHAR(20) NOT NULL
        CHECK (category IN ('MATERIAL','MACHINE','METHOD','OPERATOR','DESIGN','MEASUREMENT','ENVIRONMENT','PLANNED')),
    description  VARCHAR(100) NOT NULL,
    applies_to   VARCHAR(10) NOT NULL CHECK (applies_to IN ('SCRAP','REWORK','BOTH')),
    is_planned   BOOLEAN NOT NULL DEFAULT FALSE,
    active       BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE scrap_txn (
    scrap_id          BIGSERIAL PRIMARY KEY,
    shop_order_id     INT           NOT NULL REFERENCES shop_order(shop_order_id),
    operation_seq     INT           NOT NULL,
    qty_scrapped      NUMERIC(14,4) NOT NULL CHECK (qty_scrapped > 0),
    uom               VARCHAR(6)    NOT NULL,
    reason_code       VARCHAR(10)   NOT NULL REFERENCES reason_code(code),
    disposition       VARCHAR(15)   NOT NULL DEFAULT 'SCRAP'
        CHECK (disposition IN ('SCRAP','SALVAGE','REGRIND','RTV','HOLD')),
    accumulated_cost  NUMERIC(14,4),
    salvage_value     NUMERIC(14,4) NOT NULL DEFAULT 0,
    lot_number        VARCHAR(30),
    reported_by       INT           NOT NULL REFERENCES employee(employee_id),
    reported_ts       TIMESTAMPTZ   NOT NULL DEFAULT now(),
    status            VARCHAR(10)   NOT NULL DEFAULT 'PENDING'
        CHECK (status IN ('PENDING','APPROVED','POSTED','REVERSED')),
    idempotency_key   VARCHAR(64)   UNIQUE
);

CREATE TABLE rework_txn (
    rework_id            BIGSERIAL PRIMARY KEY,
    shop_order_id        INT           NOT NULL REFERENCES shop_order(shop_order_id),
    operation_seq        INT           NOT NULL,
    qty_reworked         NUMERIC(14,4) NOT NULL CHECK (qty_reworked > 0),
    qty_recovered        NUMERIC(14,4) NOT NULL DEFAULT 0,
    qty_scrapped_after   NUMERIC(14,4) NOT NULL DEFAULT 0,
    reason_code          VARCHAR(10)   NOT NULL REFERENCES reason_code(code),
    rework_cycle         INT           NOT NULL DEFAULT 1,
    started_ts           TIMESTAMPTZ   NOT NULL DEFAULT now(),
    closed_ts            TIMESTAMPTZ,
    CONSTRAINT chk_rework_balance
        CHECK (qty_recovered + qty_scrapped_after <= qty_reworked)
);

CREATE INDEX ix_scrap_order_op ON scrap_txn (shop_order_id, operation_seq);
CREATE INDEX ix_scrap_reason   ON scrap_txn (reason_code, reported_ts);
```

#### Scrap Posting Logic

**Example**

```python
SUPERVISOR_APPROVAL_VALUE = 500.00   # illustrative threshold

def report_scrap(db, order_id, op_seq, qty, reason_code, employee_id, now, idem_key,
                 lot=None, salvage_per_unit=0.0):
    if db.exists_scrap_txn(idem_key):
        return db.get_scrap_txn(idem_key)          # idempotent replay

    wip = db.get_wip(order_id, op_seq)
    if wip is None or wip["qty_on_hand"] < qty:
        raise ValueError("Scrap quantity exceeds WIP at this operation")

    code = db.get_reason_code(reason_code)
    if code is None or not code["active"] or code["applies_to"] not in ("SCRAP", "BOTH"):
        raise ValueError("Invalid scrap reason code")

    unit_cost = db.accumulated_unit_cost(order_id, op_seq)       # sum of c_k up to op_seq
    gross_cost = qty * unit_cost
    net_cost = gross_cost - qty * salvage_per_unit

    status = "APPROVED" if net_cost < SUPERVISOR_APPROVAL_VALUE else "PENDING"

    with db.transaction():
        scrap_id = db.insert_scrap(order_id, op_seq, qty, reason_code, lot,
                                   accumulated_cost=gross_cost,
                                   salvage_value=qty * salvage_per_unit,
                                   reported_by=employee_id, reported_ts=now,
                                   status=status, idem_key=idem_key)
        db.adjust_wip(order_id, op_seq, -qty)
        if status == "APPROVED":
            db.post_scrap_cost(scrap_id, net_cost)              # WIP -> Scrap Expense
        db.update_order_shortfall(order_id)                     # compare good qty vs. order qty

    return {"scrap_id": scrap_id, "status": status, "net_cost": round(net_cost, 2)}
```

**Output**

```json
{
  "scrap_id": 90417,
  "status": "PENDING",
  "net_cost": 612.0
}
```

The transaction above exceeds the illustrative approval threshold, so it is held pending supervisor approval; WIP quantity is already reduced but the cost posting waits for approval.

---

### Yield Reporting and Analysis

#### Yield Calculation Query

**Example**

```sql
SELECT
    o.shop_order_id,
    o.operation_seq,
    y.qty_in,
    y.qty_good_first,
    y.qty_rework,
    y.qty_scrap,
    ROUND(y.qty_good_first / NULLIF(y.qty_in, 0) * 100, 2)                     AS fpy_pct,
    ROUND((y.qty_in - y.qty_scrap) / NULLIF(y.qty_in, 0) * 100, 2)             AS final_yield_pct
FROM yield_summary y
JOIN order_operation o
  ON o.shop_order_id = y.shop_order_id AND o.operation_seq = y.operation_seq
WHERE o.shop_order_id = 40217
ORDER BY o.operation_seq;
```

**Output**

| shop_order_id | operation_seq | qty_in | qty_good_first | qty_rework | qty_scrap | fpy_pct | final_yield_pct |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 40217 | 10 | 1000 | 985 | 5 | 10 | 98.50 | 99.00 |
| 40217 | 20 | 990 | 940 | 30 | 20 | 94.95 | 97.98 |
| 40217 | 30 | 970 | 895 | 55 | 20 | 92.27 | 97.94 |

Note that final yield here treats rework as recovered (only scrap reduces yield); this differs from FPY, which counts reworked units as failures.

#### Pareto Analysis of Scrap Causes

**Example**

```sql
SELECT
    r.category,
    r.code,
    r.description,
    SUM(s.qty_scrapped)                                   AS total_qty,
    SUM(s.accumulated_cost - s.salvage_value)             AS total_net_cost,
    ROUND(100.0 * SUM(s.accumulated_cost - s.salvage_value)
          / SUM(SUM(s.accumulated_cost - s.salvage_value)) OVER (), 2) AS pct_of_total
FROM scrap_txn s
JOIN reason_code r ON r.code = s.reason_code
WHERE s.reported_ts >= date_trunc('month', now())
  AND s.status IN ('APPROVED','POSTED')
GROUP BY r.category, r.code, r.description
ORDER BY total_net_cost DESC;
```

**Output**

| category | code | description | total_qty | total_net_cost | pct_of_total |
| --- | --- | --- | --- | --- | --- |
| MACHINE | M03 | Tool wear | 410 | 6,150.00 | 38.4 |
| MATERIAL | S12 | Supplier dimensional defect | 220 | 4,180.00 | 26.1 |
| OPERATOR | O07 | Setup error | 95 | 2,470.00 | 15.4 |
| METHOD | T05 | Incorrect fixture | 60 | 1,860.00 | 11.6 |
| PLANNED | P01 | First-piece adjustment | 300 | 1,340.00 | 8.4 |
| Other | - | - | 25 | 0.00 | 0.1 |

The Pareto principle (a small number of causes drive most of the loss) commonly, though not universally, applies to scrap data [Inference; distribution is data-dependent].

---

### Key Performance Indicators

| KPI | Formula / Definition | Insight |
| --- | --- | --- |
| Scrap rate | Scrap qty ÷ total input qty | Overall material loss |
| Scrap cost rate | Net scrap cost ÷ production cost | Financial impact of scrap |
| Rework rate | Reworked qty ÷ total input qty | Hidden factory size |
| Rework recovery rate | Recovered qty ÷ reworked qty | Effectiveness of rework process |
| First-pass yield (FPY) | Good first-time qty ÷ input qty | Process capability |
| Rolled throughput yield (RTY) | Product of step FPYs | Multi-step quality health |
| Final yield | (Input − scrap) ÷ input | Net output efficiency |
| Cost of poor quality (COPQ) | Scrap + rework + inspection + warranty costs | Total quality-related loss |
| Scrap by cause (Pareto) | Loss grouped by reason code | Prioritization of corrective actions |
| Scrap reporting latency | Time from event to system record | Data freshness |
| Reporting compliance | Orders with scrap/yield reported ÷ orders completed | Reporting discipline |
| Planned vs. actual scrap variance | Actual scrap % − planned scrap % | Validity of MRP factors |

#### Feedback to Planning Parameters

$$s_{actual} = \frac{\sum Q_{scrap}}{\sum Q_{in}} \quad \text{(over a statistically meaningful sample)}$$



$$\Delta s = s_{actual} - s_{planned}$$

If $\Delta s$ is persistently positive, MRP under-plans input quantities and shortages appear; if persistently negative, MRP over-plans and excess inventory results. Scrap factors should be reviewed on a defined schedule using real data.

**Example**

Over the last 20 orders, 24,000 units were started and 1,320 were scrapped. The planned scrap factor in the routing is 4%.

$$s_{actual} = \frac{1320}{24000} = 0.055 \; (5.5\%)$$



$$\Delta s = 5.5\% - 4.0\% = +1.5\%$$

The routing under-allows scrap by 1.5 percentage points, so planned orders are systematically short, and the factor should be investigated (either correct the factor or address the root cause of excess scrap).

---

### Order Completion and Shortfall Handling

When scrap reduces good quantity below the order quantity, the system and planners must decide how to close the gap.

| Option | Description | Considerations |
| --- | --- | --- |
| Complete short | Close order at reduced good quantity | Acceptable if within order tolerance or demand can be short-supplied |
| Add quantity to the existing order | Increase start quantity and reissue material | Requires additional component issue, may need re-release |
| Create a replacement order | Launch a new order for the shortfall | Clear cost separation; schedule impact |
| Draw from safety stock | Cover shortfall from inventory | Temporary; depletes buffer |
| Notify sales / customer | Revise promise date or split shipment | Customer-service impact |

**Key Points**

- Order over/under-completion tolerances (for example, ±5%) are commonly configured; completions within tolerance may be closed without reissue [behavior varies by system].
- MRP typically detects the shortfall in the next planning run, but manual intervention is often needed sooner for critical demands.
- Pegging (linking supply to demand) helps identify which customer orders are affected by a scrap event.

---

### Backflushing and Scrap

When component consumption is backflushed, scrap interacts with the calculated consumption.

$$Q_{comp} = (Q_{good} + Q_{scrap}) \times \frac{BOMQty}{BaseQty} \times (1 + s_{comp})$$

| Approach | Behavior | Consideration |
| --- | --- | --- |
| Backflush on good qty only | Consumes components for good units only | Understates consumption if scrap occurred after components were used |
| Backflush on good plus scrap | Consumes for all units started | More accurate when scrap occurs after component consumption |
| Backflush at reporting point with operation-specific scrap | Consumes only components issued at or before the scrap operation | Most accurate but requires scrap-operation reporting |
| Manual component scrap transaction | Separate issue/scrap for specific components | Precise, higher transaction volume |

**Example**

An assembly consumes 2 units of component C per unit (scrap factor 2%). 100 assemblies are started; 95 pass and 5 are scrapped after component C was installed.

$$Q_{comp} = (95 + 5) \times 2 \times 1.02 = 204$$

If the system backflushed on good quantity only, it would consume $95 \times 2 \times 1.02 = 193.8$, leaving roughly 10.2 units of component C consumed physically but not recorded, a discrepancy that surfaces later as an inventory variance.

---

### Special Cases

#### Setup Scrap

- Units consumed in machine setup and first-piece adjustment are typically fixed per order rather than proportional to lot size.
- Setup scrap should be reported with a distinct planned reason code so it can be separated from process scrap in analysis.

$$Q_{in} = \frac{Q_{target} + Q_{setup\_scrap}}{y}$$

**Example**

Target 1,000 good units, setup scrap 20 units, yield 0.96:

$$Q_{in} = \frac{1000 + 20}{0.96} \approx 1062.5 \Rightarrow 1063 \text{ units}$$

#### Process Industries: Yield Variance and Co-Products

- Theoretical yield is compared to actual yield; the difference is yield variance.

$$\text{Yield Variance} = (Q_{actual\ output} - Q_{expected\ output}) \times C_{std,unit}$$

**Example**

Input of 2,000 kg should produce 1,900 kg (95% expected yield) at a standard cost of $3.20/kg. Actual output is 1,850 kg.

$$\text{Yield Variance} = (1850 - 1900) \times 3.20 = -\$160 \text{ (unfavorable)}$$

- Co-product and by-product output is recorded as additional output lines; scrap and waste may be handled by regulatory disposal streams with their own documentation.

#### Serial-Controlled and Regulated Products

- Scrapped serial numbers must be retired or marked so they cannot re-enter the supply chain.
- Rework of serialized units should preserve genealogy, recording each rework cycle against the serial number.
- Some regulations require documented approval of each nonconformance and limit repeated reworking [Unverified for any particular regulation; confirm applicable requirements].

#### Supplier-Attributed Scrap

- Scrap caused by defective purchased material can be recovered through supplier chargebacks or returns.
- Tracking the supplier and lot on scrap records supports supplier scorecards and claims.

#### Hazardous or Regulated Scrap

- Certain scrap streams (chemicals, biological material, electronics) carry disposal, environmental, and documentation obligations [requirements vary by jurisdiction; consult applicable regulations].

#### Regrind and Recycle Loops

- Regrind returned to the process can create circular material flows; systems model this using a regrind item, maximum regrind percentage, and yield tracking on the recycle loop.

#### Scrap Detected After Completion

- Defects discovered after receipt into stock, or after shipment, require scrap or return transactions against finished goods or customer returns rather than WIP.
- Cost flows differ: the loss is charged from finished goods inventory or warranty/returns accounts, not from WIP.

---

### Illustration: Yield Cascade Across a Routing

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" role="img" aria-label="Yield cascade across a routing">
<title>Yield Cascade Across a Routing (svg_diagram)</title>
<rect x="0" y="0" width="800" height="340" fill="#ffffff" stroke="#cccccc" />
<text x="400" y="26" font-family="Arial, sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="#222">Yield Cascade Across a Routing (svg_diagram)</text>
<rect x="30" y="80" width="120" height="70" rx="6" fill="#e8f1fb" stroke="#2f6fb5" />
<text x="90" y="108" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#222">Start Qty</text>
<text x="90" y="128" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#222">554</text>
<rect x="200" y="80" width="120" height="70" rx="6" fill="#fdf3dc" stroke="#c48a10" />
<text x="260" y="104" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#222">Op 10</text>
<text x="260" y="122" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#444">Yield 97%</text>
<text x="260" y="140" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#444">Out: 537</text>
<rect x="370" y="80" width="120" height="70" rx="6" fill="#fdf3dc" stroke="#c48a10" />
<text x="430" y="104" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#222">Op 20</text>
<text x="430" y="122" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#444">Yield 94%</text>
<text x="430" y="140" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#444">Out: 505</text>
<rect x="540" y="80" width="120" height="70" rx="6" fill="#fdf3dc" stroke="#c48a10" />
<text x="600" y="104" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#222">Op 30</text>
<text x="600" y="122" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#444">Yield 99%</text>
<text x="600" y="140" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#444">Out: 500</text>
<rect x="700" y="80" width="80" height="70" rx="6" fill="#e6f5e9" stroke="#2e8b45" />
<text x="740" y="108" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#222">Good</text>
<text x="740" y="128" font-family="Arial, sans-serif" font-size="12" font-weight="bold" text-anchor="middle" fill="#222">500</text>
<line x1="150" y1="115" x2="200" y2="115" stroke="#555" stroke-width="1.5" />
<line x1="320" y1="115" x2="370" y2="115" stroke="#555" stroke-width="1.5" />
<line x1="490" y1="115" x2="540" y2="115" stroke="#555" stroke-width="1.5" />
<line x1="660" y1="115" x2="700" y2="115" stroke="#555" stroke-width="1.5" />
<line x1="260" y1="150" x2="260" y2="210" stroke="#b03030" stroke-width="1.5" />
<line x1="430" y1="150" x2="430" y2="210" stroke="#b03030" stroke-width="1.5" />
<line x1="600" y1="150" x2="600" y2="210" stroke="#b03030" stroke-width="1.5" />
<rect x="215" y="210" width="90" height="40" rx="6" fill="#fbe9e9" stroke="#b03030" />
<text x="260" y="228" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#222">Scrap 17</text>
<text x="260" y="242" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#666">Cost: low</text>
<rect x="385" y="210" width="90" height="40" rx="6" fill="#fbe9e9" stroke="#b03030" />
<text x="430" y="228" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#222">Scrap 32</text>
<text x="430" y="242" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#666">Cost: medium</text>
<rect x="555" y="210" width="90" height="40" rx="6" fill="#fbe9e9" stroke="#b03030" />
<text x="600" y="228" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#222">Scrap 5</text>
<text x="600" y="242" font-family="Arial, sans-serif" font-size="10" text-anchor="middle" fill="#666">Cost: high</text>

<text x="400" y="290" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#222">Later-stage scrap carries more accumulated cost per unit; start qty is inflated by upstream yield losses</text>

<text x="400" y="312" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#555">Values are rounded illustrations of the 500-unit target example</text>

</svg>

---

### Design Considerations and Best Practices

**Key Points**

- **Mandatory reason codes:** Require a valid reason code on every scrap and rework transaction; avoid a generic "other" bucket that grows unchecked.
- **Report at the point of detection:** Late reporting misallocates cost and distorts yield metrics.
- **Report at the correct operation:** Scrap location determines accumulated cost and which upstream components were consumed.
- **Separate planned and unplanned loss:** Distinct reason categories let planners refine MRP factors without polluting root-cause analysis.
- **Enforce quarantine:** Nonconforming units must be physically and systemically blocked from further processing until dispositioned.
- **Control approval thresholds:** High-value scrap requires supervisor or quality approval; low-value scrap can auto-approve to reduce friction.
- **Limit rework loops:** Track rework cycle count and require escalation after a defined maximum.
- **Reconcile quantities:** Verify that good + rework + scrap + remaining WIP equals input for each operation.
- **Use idempotent transactions:** Prevent duplicate scrap postings from device retries.
- **Close the loop with planning:** Periodically compare actual scrap and yield to planned factors and update BOM/routing parameters.
- **Feed quality and supplier systems:** Push supplier-attributed scrap into supplier scorecards and claims.
- **Protect against under-reporting:** Cross-check against material variance, machine counts, and physical scrap-bin weights, since operators may underreport when scrap is stigmatized.
- **Audit trail:** Log all creations, approvals, reversals, and cost postings with user, device, and timestamp.
- **Culture:** Emphasize that accurate scrap reporting is for improvement, not punishment; reporting accuracy depends on it.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Unreported scrap | Phantom inventory, unexplained shortages | Mandatory reporting, scrap-bin audits, variance investigation |
| Scrap reported at the wrong operation | Incorrect cost and component consumption | Validate against dispatch and routing, train operators |
| Hiding rework inside run time | Understated defect rate, inflated labor per unit | Dedicated rework operations and reason codes |
| Stale planning scrap factors | Chronic shortages or excess | Scheduled review against actual yield data |
| Over-reliance on final yield | Rework burden hidden | Track FPY and RTY alongside final yield |
| Generic reason codes | Analysis cannot identify root causes | Structured taxonomy with ownership |
| No quarantine control | Nonconforming units consumed downstream | Hold locations and system blocks |
| Treating all scrap as expense immediately | Distorts inventory cost policy | Separate normal and abnormal loss treatment |
| Unlimited rework loops | Latent quality risk, hidden cost | Cycle limits and approvals |
| Ignoring salvage and regrind value | Overstated loss | Record recoveries against scrap cost |
| Double-counting scrap in backflush | Negative inventory or overstated consumption | Clear backflush policy on scrap treatment |

---

### Conclusion

Scrap, rework, and yield reporting closes the loop between the quantities MRP assumes and the results the shop floor actually achieves. Effective implementations capture losses at the point of detection with structured reason codes and dispositions, value them at the accumulated cost of the operation where they occurred, route nonconforming material through controlled quarantine and approval workflows, and analyze the resulting data through metrics such as FPY, RTY, final yield, and cost of poor quality. The most valuable outcome is feedback: actual scrap and yield data should continually recalibrate planning parameters and direct corrective action toward the largest loss drivers. Specific transaction names, scrap-factor conventions, costing treatments, and configuration options vary by ERP/MES product and version.

---

**Related Topics**

- Shop Floor Data Collection and Labor Reporting
- Work in Process Tracking
- Nonconformance Management and Disposition Authority
- Corrective and Preventive Action (CAPA)
- Statistical Process Control (SPC) and In-Process Inspection
- Cost of Poor Quality (COPQ) Analysis
- Standard Costing, Variance Analysis, and Yield Variances
- Backflushing Strategies and Inventory Accuracy
- Supplier Quality Management and Chargebacks
- Lot and Serial Traceability and Genealogy
- Process Manufacturing: Co-Products, By-Products, and Yield Management