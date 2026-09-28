## Shop Floor Data Collection and Labor Reporting


Shop Floor Data Collection (SFDC) is the discipline of capturing what actually happens on the production floor (labor time, quantities produced, scrap, machine status, material consumption) and feeding it back into the MRP/ERP system in a timely, accurate, and structured manner. Labor reporting is the subset of SFDC that records who worked on what, for how long, and at what activity type, forming the basis for job costing, payroll integration, capacity analysis, and performance measurement.

Without reliable SFDC, the planning loop of MRP II is open: plans are issued to the shop, but actual results never return to update order status, inventory balances, costs, or capacity availability. SFDC is therefore the "feedback" half of closed-loop MRP.

---

### Purpose and Business Value

**Key Points**

- **Order status visibility:** Real-time knowledge of which operation each shop order is at, enabling accurate promise dates and expediting decisions.
- **Inventory accuracy:** Backflushing and issue transactions depend on reported completions and scrap; unreported movements produce phantom inventory.
- **Actual costing:** Labor, machine, and overhead absorption require actual hours by work center, operation, and employee.
- **Performance measurement:** Efficiency, utilization, and productivity metrics are derived directly from collected data.
- **Capacity planning feedback:** Actual routing times refine standard times and improve future capacity requirements planning (CRP).
- **Quality and traceability:** Lot/serial genealogy, defect codes, and operator attribution support quality management and regulatory compliance.
- **Payroll and compliance:** Labor hours may feed payroll, union-rule calculations, and labor-law reporting (overtime, breaks).

---

### Position in the Closed-Loop MRP Architecture

```mermaid
flowchart LR
    MPS[Master Production Schedule] --> MRP[MRP Planning]
    MRP --> PO[Planned Orders]
    PO --> REL[Release Shop Orders]
    REL --> SFC[Shop Floor Control / Dispatch List]
    SFC --> EXEC[Production Execution]
    EXEC --> SFDC[Shop Floor Data Collection]
    SFDC --> INV[Inventory Update]
    SFDC --> COST[Cost Accounting / WIP]
    SFDC --> CRP[Capacity Feedback / Standards Review]
    SFDC --> PAY[Payroll Interface]
    SFDC --> QM[Quality Management]
    INV --> MRP
    CRP --> MRP
```

---

### Categories of Shop Floor Data

| Data Category | Typical Data Elements | Downstream Consumer |
| --- | --- | --- |
| Labor | Employee ID, shop order, operation, work center, start/stop time, labor type, indirect activity code | Costing, payroll, efficiency |
| Quantity | Good quantity, scrap quantity, rework quantity, yield | Inventory, order status, quality |
| Machine | Setup start/end, run start/end, downtime reason, cycle counts, spindle time | OEE, maintenance, capacity |
| Material | Component issues, lot/serial numbers, backflush confirmation, returns | Inventory, traceability |
| Quality | Inspection results, defect codes, measurements (SPC) | QM, supplier feedback |
| Movement | Move ticket, queue-to-queue transfers, location changes | Dispatching, WIP tracking |
| Tooling | Tool/fixture ID, tool life counters | Tool management, maintenance |

---

### Labor Reporting Fundamentals

#### Direct vs. Indirect Labor

- **Direct labor:** Time charged against a specific shop order and operation. Contributes to product cost.
- **Indirect labor:** Time on non-order activities such as cleaning, training, maintenance, waiting for material, meetings. Charged to overhead or cost-center accounts via indirect activity codes.

#### Time Types Within an Operation

| Time Type | Description | Costing Treatment |
| --- | --- | --- |
| Setup | Preparing machine/work center for the run | Usually charged once per operation/lot |
| Run | Processing time on units | Charged per unit or per hour |
| Teardown | Post-run cleanup/changeover | Often bundled with setup or indirect |
| Wait/Queue | Idle time between operations | Typically not costed as direct labor |
| Rework | Time spent correcting defects | Charged to rework/variance accounts |

#### Labor Reporting Methods

| Method | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Job-clock (start/stop) | Operator logs on/off each operation | High accuracy, real-time | Requires discipline, terminals |
| Batch / paper reporting | Daily time tickets keyed later | Low infrastructure | Delay, transcription errors |
| Attendance-based allocation | Clock in/out only, hours allocated to jobs by supervisor | Simple | Poor operation-level accuracy |
| Automatic (machine-driven) | Machine signals infer run time and count | No operator burden | Cannot capture setup nuances or indirect time |
| Exception-based | Only variances from standard reported | Minimal data volume | Depends on standards being valid |

---

### Data Capture Technologies

#### Manual and Semi-Automated

- **Paper travelers/time tickets:** Legacy approach; data keyed by clerks.
- **Fixed keyboard terminals:** Wall-mounted or bench terminals with badge readers.
- **Touchscreen kiosks:** Operator interfaces designed for gloves and industrial environments.

#### Automatic Identification

- **Barcodes (1D/2D):** Scan employee badge, shop order barcode, operation barcode.
- **RFID:** Badge/tag reads without line of sight; used for work-in-process tracking through zones.
- **NFC/QR on mobile devices:** Tablet-based execution screens.

#### Machine Integration

- **PLC/CNC connectivity:** Cycle counts, part counts, alarms, spindle-on time.
- **OPC UA / MTConnect:** Standardized industrial protocols for machine data.
- **IIoT gateways:** Edge devices aggregating sensor and machine data before forwarding to MES/ERP.
- **Weight scales, gauges:** Direct digital capture of measurements and counts.

#### Architecture Layers

```mermaid
flowchart TB
    subgraph L0[Level 0-1: Devices and Control]
        M1[CNC / PLC]
        M2[Sensors and Scales]
        M3[Barcode / RFID Readers]
    end
    subgraph L2[Level 2-3: Shop Floor Systems]
        GW[Edge Gateway / OPC UA Server]
        SFDC[SFDC / MES Application]
        BUF[Local Buffer / Store-and-Forward]
    end
    subgraph L4[Level 4: Enterprise]
        ERP[ERP: Production, Inventory, Costing, HR/Payroll]
    end
    M1 --> GW
    M2 --> GW
    M3 --> SFDC
    GW --> SFDC
    SFDC --> BUF
    BUF --> ERP
    ERP --> SFDC
```

---

### Core Transaction Types

**Key Points**

| Transaction | Trigger | Primary Effects |
| --- | --- | --- |
| Clock-in / Clock-out (attendance) | Shift start/end | Payroll hours, presence |
| Job start (logon) | Operator begins operation | Opens labor record, sets operation status to In Process |
| Job stop / pause (logoff) | Interruption or completion | Closes labor record, calculates elapsed hours |
| Setup start/end | Setup activity | Setup labor/machine time |
| Quantity report (completion) | Good pieces produced | Updates completed qty, advances order, triggers backflush |
| Scrap report | Defects identified | Updates scrap qty, reason code, cost variance |
| Rework report | Units routed to rework | Rework order or operation created |
| Move transaction | Lot moved to next work center | Updates queue location, WIP status |
| Downtime report | Machine/line stoppage | Downtime reason, OEE, maintenance triggers |
| Material issue/return | Component consumption | Inventory decrement, lot tracking |
| Operation complete | Final quantity confirmed | Closes operation, releases next operation to queue |

---

### Labor Transaction Lifecycle

```mermaid
stateDiagram-v2
    [*] --> ClockedIn: Badge scan (attendance)
    ClockedIn --> SetupActive: Start setup on operation
    SetupActive --> RunActive: End setup, start run
    RunActive --> Paused: Pause (break, material wait)
    Paused --> RunActive: Resume
    RunActive --> OperationComplete: Report qty and close
    OperationComplete --> SetupActive: Next job (setup)
    OperationComplete --> RunActive: Next job (no setup)
    OperationComplete --> Indirect: Indirect activity
    Indirect --> RunActive: Return to job
    OperationComplete --> ClockedOut: End of shift
    ClockedOut --> [*]
```

---

### Data Model Overview

A typical relational model for SFDC and labor reporting centers on a labor transaction table linked to order operations, employees, and work centers.

```mermaid
erDiagram
    EMPLOYEE ||--o{ LABOR_TXN : reports
    SHOP_ORDER ||--|{ ORDER_OPERATION : contains
    ORDER_OPERATION ||--o{ LABOR_TXN : receives
    WORK_CENTER ||--o{ ORDER_OPERATION : performs
    WORK_CENTER ||--o{ MACHINE_EVENT : generates
    ORDER_OPERATION ||--o{ QTY_TXN : records
    INDIRECT_CODE ||--o{ LABOR_TXN : classifies
    LABOR_TXN {
        bigint txn_id PK
        int employee_id FK
        int shop_order_id FK
        int operation_seq FK
        varchar work_center FK
        varchar time_type
        timestamp start_ts
        timestamp end_ts
        decimal hours
        varchar indirect_code FK
        varchar status
        varchar source_device
    }
    QTY_TXN {
        bigint qty_txn_id PK
        int shop_order_id FK
        int operation_seq FK
        decimal good_qty
        decimal scrap_qty
        varchar scrap_reason
        timestamp reported_ts
    }
```

#### Example DDL

**Example**

```sql
CREATE TABLE labor_txn (
    txn_id          BIGSERIAL PRIMARY KEY,
    employee_id     INT           NOT NULL REFERENCES employee(employee_id),
    shop_order_id   INT           REFERENCES shop_order(shop_order_id),
    operation_seq   INT,
    work_center     VARCHAR(20)   NOT NULL REFERENCES work_center(wc_code),
    time_type       VARCHAR(10)   NOT NULL CHECK (time_type IN ('SETUP','RUN','TEARDOWN','REWORK','INDIRECT')),
    indirect_code   VARCHAR(10)   REFERENCES indirect_code(code),
    start_ts        TIMESTAMPTZ   NOT NULL,
    end_ts          TIMESTAMPTZ,
    hours           NUMERIC(8,4),
    status          VARCHAR(10)   NOT NULL DEFAULT 'OPEN' CHECK (status IN ('OPEN','CLOSED','APPROVED','POSTED')),
    source_device   VARCHAR(30),
    created_by      VARCHAR(30),
    CONSTRAINT chk_direct_needs_order
        CHECK (time_type = 'INDIRECT' OR (shop_order_id IS NOT NULL AND operation_seq IS NOT NULL)),
    CONSTRAINT chk_indirect_needs_code
        CHECK (time_type <> 'INDIRECT' OR indirect_code IS NOT NULL)
);

CREATE INDEX ix_labor_emp_open ON labor_txn (employee_id) WHERE status = 'OPEN';
CREATE INDEX ix_labor_order_op ON labor_txn (shop_order_id, operation_seq);
```

---

### Processing Logic

#### Elapsed Time Calculation

Hours for a closed labor transaction are computed from timestamps, excluding unpaid or non-productive intervals as defined by policy:

$$H = \frac{t_{end} - t_{start} - t_{break}}{3600}$$

where times are expressed in seconds and $t_{break}$ is the deducted break time.

#### Standard vs. Actual Comparison

For an operation with standard setup time $S_{std}$, standard run time per unit $r_{std}$, and quantity completed $Q$:

$$H_{earned} = S_{std} + r_{std} \times Q$$



$$\text{Labor Efficiency} = \frac{H_{earned}}{H_{actual}} \times 100\%$$



$$\text{Utilization} = \frac{H_{direct}}{H_{attendance}} \times 100\%$$

Labor variances used in cost accounting:

$$\text{Rate Variance} = (R_{actual} - R_{std}) \times H_{actual}$$



$$\text{Efficiency Variance} = (H_{actual} - H_{earned}) \times R_{std}$$

#### Example Calculation

**Example**

An operation has $S_{std} = 0.5$ h, $r_{std} = 0.02$ h/unit, $Q = 400$ units. The operator reports $H_{actual} = 9.2$ h. Standard rate $R_{std} = \$30$/h; actual rate $R_{actual} = \$31$/h.

$$H_{earned} = 0.5 + 0.02 \times 400 = 8.5 \text{ h}$$



$$\text{Efficiency} = \frac{8.5}{9.2} \times 100\% \approx 92.4\%$$



$$\text{Efficiency Variance} = (9.2 - 8.5) \times 30 = \$21 \text{ (unfavorable)}$$



$$\text{Rate Variance} = (31 - 30) \times 9.2 = \$9.20 \text{ (unfavorable)}$$

**Output**

| Metric | Value |
| --- | --- |
| Earned hours | 8.5 h |
| Actual hours | 9.2 h |
| Efficiency | 92.4% |
| Efficiency variance | $21.00 U |
| Rate variance | $9.20 U |

#### Sample Auto-Close and Validation Logic

**Example**

```python
from datetime import datetime, timedelta

MAX_SHIFT = timedelta(hours=14)

def close_labor(txn, end_ts, breaks_minutes=0):
    if txn["status"] != "OPEN":
        raise ValueError("Transaction is not open")
    if end_ts <= txn["start_ts"]:
        raise ValueError("End time precedes start time")

    elapsed = end_ts - txn["start_ts"] - timedelta(minutes=breaks_minutes)
    if elapsed > MAX_SHIFT:
        txn["flag"] = "EXCEEDS_MAX_DURATION"   # route to supervisor review
    txn["end_ts"] = end_ts
    txn["hours"] = round(elapsed.total_seconds() / 3600, 4)
    txn["status"] = "CLOSED"
    return txn

def sweep_orphans(open_txns, now, cutoff=timedelta(hours=16)):
    """Flag open transactions left running beyond a cutoff (e.g., operator forgot to log off)."""
    for t in open_txns:
        if now - t["start_ts"] > cutoff:
            t["flag"] = "ORPHANED"
    return open_txns
```

---

### Concurrency: Multiple Operators and Multiple Jobs

| Scenario | Handling Approach |
| --- | --- |
| One operator, one job | Standard 1:1 labor record |
| One operator, multiple simultaneous jobs (e.g., tending several machines) | Allocate elapsed time across jobs by split percentage or by machine-tending rules; avoid double-counting attendance |
| Multiple operators, one job (crew) | Separate labor records per operator against same operation; crew size recorded |
| Shared/indirect support (setup technician) | Charge to setup time type on the order or to an indirect code, per policy |

**Key Points**

- Total direct plus indirect hours per employee per day should reconcile to attendance hours within tolerance.
- Simultaneous-job allocation rules must be explicit; otherwise cost is inflated and efficiency is misstated.

---

### Reconciliation and Data Integrity

#### Common Data Quality Problems

| Problem | Cause | Mitigation |
| --- | --- | --- |
| Missing log-offs | Operator forgets to stop job | Auto-close at shift end, orphan sweep, supervisor exception queue |
| Wrong order/operation | Mis-scan or keying error | Validate against dispatch list; only allow open, released operations |
| Duplicate transactions | Network retry, double-scan | Idempotency keys, uniqueness constraints |
| Unreported scrap | Cultural or process gap | Mandatory scrap prompt on completion, reason-code audits |
| Time "smoothing" | Operators reporting standard rather than actual | Cross-check with machine data, periodic audits |
| Late/batched entry | Paper-based flow | Move to point-of-activity capture |
| Clock drift | Unsynchronized terminal clocks | Server-side timestamps, NTP |

#### Reconciliation Controls

- Daily labor hours (direct + indirect) versus payroll/attendance hours.
- Completed quantities versus inventory receipts into stock.
- Machine run time versus operator run-time reports.
- Backflushed component consumption versus expected BOM quantities at reported completions.

---

### Approval and Posting Workflow

```mermaid
flowchart TD
    A[Operator Reports Time / Qty] --> B{Automated Validation}
    B -- Pass --> C[Status: CLOSED]
    B -- Fail --> X[Exception Queue]
    X --> S[Supervisor Review and Correction]
    S --> C
    C --> D{Approval Required?}
    D -- Yes --> E[Supervisor Approval]
    D -- No --> F[Auto-Approve]
    E --> G[Status: APPROVED]
    F --> G
    G --> H[Period-End / Daily Posting Run]
    H --> I[Post to Job Cost / WIP]
    H --> J[Post to Payroll Interface]
    H --> K[Update Efficiency Metrics]
    I --> L[Status: POSTED - Locked]
    J --> L
    K --> L
```

**Key Points**

- Posted transactions are typically immutable; corrections are made through reversing and adjusting entries to preserve audit trails.
- Approval thresholds (e.g., variance beyond a tolerance) can trigger mandatory supervisor review.

---

### Integration with ERP Modules

| ERP Module | Data Consumed from SFDC | Result |
| --- | --- | --- |
| Production / Shop Order Management | Operation status, completed qty | Order progress, next-operation release |
| Inventory Management | Completions, scrap, backflush, lot/serial | Stock and WIP balances |
| Cost Accounting | Labor hours, machine hours, scrap value | WIP, variances, absorbed overhead |
| Payroll / HR | Approved labor hours by employee, pay codes | Wage calculation, overtime, shift premiums |
| Quality Management | Defect codes, inspection results | Nonconformance, corrective action |
| Maintenance (EAM/CMMS) | Machine run hours, downtime, cycle counts | Preventive maintenance triggers |
| Advanced Planning / CRP | Actual times, actual capacity consumed | Standard refinement, finite scheduling |

#### Integration Patterns

- **Synchronous API calls:** Real-time validation (e.g., check order status at logon).
- **Asynchronous messaging/queue:** Store-and-forward for resilience when ERP is unavailable.
- **Batch interface files:** Periodic export of approved labor to payroll.
- **Event-driven:** Machine events streamed through an IIoT platform into MES, then summarized to ERP.

---

### Implementation Example: Job Logon API

**Example**

```python
# Illustrative REST-style service logic (framework-agnostic)

def job_logon(db, employee_id, shop_order_id, operation_seq, time_type, device_id, now):
    # 1. Validate employee is clocked in
    if not db.is_clocked_in(employee_id):
        return error("Employee is not clocked in")

    # 2. Validate operation is released and open for reporting
    op = db.get_operation(shop_order_id, operation_seq)
    if op is None or op["status"] not in ("RELEASED", "IN_PROCESS"):
        return error("Operation not available for reporting")

    # 3. Enforce single open direct transaction per employee (unless multi-job allowed)
    open_txn = db.get_open_labor(employee_id)
    if open_txn and not db.allows_concurrent_jobs(employee_id):
        db.close_labor(open_txn["txn_id"], end_ts=now)   # auto-close previous

    # 4. Create labor record
    txn_id = db.insert_labor(
        employee_id=employee_id,
        shop_order_id=shop_order_id,
        operation_seq=operation_seq,
        work_center=op["work_center"],
        time_type=time_type,
        start_ts=now,          # server-side timestamp
        source_device=device_id,
        status="OPEN",
    )

    # 5. Advance operation status on first start
    if op["status"] == "RELEASED":
        db.set_operation_status(shop_order_id, operation_seq, "IN_PROCESS")

    return ok({"txn_id": txn_id})
```

**Output**

```json
{
  "status": "ok",
  "txn_id": 1048823,
  "operation_status": "IN_PROCESS",
  "start_ts": "2026-09-22T06:58:14Z"
}
```

---

### Quantity Reporting and Backflushing

Quantity confirmations drive inventory and order progress. When backflushing is enabled, component consumption is computed from the BOM at the time of completion:

$$Q_{comp} = (Q_{good} + Q_{scrap}) \times \frac{BOMQty}{BaseQty} \times (1 + \text{ScrapFactor})$$

**Example**

An assembly reports $Q_{good} = 95$, $Q_{scrap} = 5$. The BOM requires 2 units of component C per assembly, base quantity 1, component scrap factor 2%.

$$Q_{comp} = (95 + 5) \times \frac{2}{1} \times 1.02 = 204 \text{ units}$$

**Key Points**

- Whether scrapped units consume components depends on the point in the process at which scrap occurs and on system configuration; many systems allow scrap to be reported at a specific operation so only upstream components are consumed.
- Lot- or serial-controlled components require the operator (or the system via FIFO/FEFO rules) to identify which lots were consumed, to maintain traceability.

---

### Machine Data and OEE

Automatic machine data enriches and cross-checks manual labor reporting. Overall Equipment Effectiveness combines three factors:

$$OEE = A \times P \times Q$$



$$A = \frac{\text{Run Time}}{\text{Planned Production Time}}, \quad P = \frac{\text{Ideal Cycle Time} \times \text{Total Count}}{\text{Run Time}}, \quad Q = \frac{\text{Good Count}}{\text{Total Count}}$$

**Example**

Planned production time is 480 min; downtime is 60 min (so run time 420 min); ideal cycle time is 0.5 min/unit; total count is 760; good count is 722.

$$A = \frac{420}{480} = 0.875, \quad P = \frac{0.5 \times 760}{420} \approx 0.905, \quad Q = \frac{722}{760} = 0.95$$



$$OEE = 0.875 \times 0.905 \times 0.95 \approx 0.752 \; (75.2\%)$$



---

### Key Performance Indicators

| KPI | Formula / Definition | Insight |
| --- | --- | --- |
| Labor efficiency | Earned hours ÷ actual hours | Performance vs. standard |
| Labor utilization | Direct hours ÷ attendance hours | How much paid time is productive |
| Schedule adherence | On-time operation completions ÷ scheduled | Dispatch effectiveness |
| First-pass yield | Good units first time ÷ units started | Quality of process |
| Scrap rate | Scrap qty ÷ (good + scrap) | Material and labor waste |
| Reporting latency | Time between event and system record | Data freshness |
| Data accuracy rate | Audited transactions correct ÷ audited total | Trustworthiness of data |
| Setup time ratio | Actual setup ÷ standard setup | Changeover performance |

---

### Design Considerations and Best Practices

**Key Points**

- **Capture at the point of activity:** Delay increases error and reduces usefulness for real-time dispatching.
- **Minimize operator keystrokes:** Use badge scans, barcode scans, and pick-lists instead of typing.
- **Use server-side timestamps:** Avoid dependence on terminal clocks.
- **Validate at entry:** Reject invalid orders, closed operations, and out-of-range quantities immediately.
- **Design for offline tolerance:** Terminals and gateways should buffer transactions during network or ERP outages and replay them idempotently.
- **Make exceptions visible:** Provide supervisors a queue of open, orphaned, or out-of-tolerance transactions.
- **Align standards with reality:** Use collected actuals to periodically revise routing standards.
- **Protect against gaming:** Cross-verify with machine data and audit sampling.
- **Handle labor regulations:** Support overtime rules, mandatory breaks, and union agreements in payroll-facing calculations. Specific legal requirements vary by jurisdiction [Unverified for any particular jurisdiction; consult local labor law].
- **Security and audit:** Role-based access; immutable audit trail on edits, approvals, and corrections.
- **Change management:** Operator buy-in, training, and clear communication of how data is used are critical to data quality.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Over-collection of data | Operator fatigue, poor accuracy | Collect only what downstream processes consume |
| Under-collection | Cannot cost, trace, or schedule accurately | Map data needs from each consuming process before design |
| Treating SFDC as payroll-only | Job-level insight lost | Separate attendance from job reporting |
| Ignoring indirect time | Overstated utilization, hidden losses | Provide easy indirect codes and reasons |
| No process for corrections | Errors persist or are edited unsafely | Formal correction workflow with audit trail |
| Standards never updated | Chronic variances lose meaning | Scheduled standards review |

---

### Illustration: Data Flow from Operator to Ledger

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" role="img" aria-label="SFDC data flow">
<title>SFDC Data Flow (svg_diagram)</title>
<rect x="0" y="0" width="760" height="300" fill="#ffffff" stroke="#cccccc" />
<text x="380" y="24" font-family="Arial, sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="#222">Shop Floor Data Flow (svg_diagram)</text>
<rect x="20" y="70" width="120" height="60" rx="6" fill="#e8f1fb" stroke="#2f6fb5" />
<text x="80" y="96" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#222">Operator</text>
<text x="80" y="114" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#444">Badge + Scan</text>
<rect x="20" y="170" width="120" height="60" rx="6" fill="#e8f1fb" stroke="#2f6fb5" />
<text x="80" y="196" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#222">Machine / PLC</text>
<text x="80" y="214" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#444">Counts, States</text>
<rect x="200" y="110" width="140" height="80" rx="6" fill="#fdf3dc" stroke="#c48a10" />
<text x="270" y="140" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#222">SFDC / MES</text>
<text x="270" y="158" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#444">Validate, Buffer,</text>
<text x="270" y="172" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#444">Calculate Hours</text>
<rect x="400" y="60" width="140" height="50" rx="6" fill="#e6f5e9" stroke="#2e8b45" />
<text x="470" y="90" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#222">Shop Order Status</text>
<rect x="400" y="125" width="140" height="50" rx="6" fill="#e6f5e9" stroke="#2e8b45" />
<text x="470" y="155" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#222">Inventory / WIP</text>
<rect x="400" y="190" width="140" height="50" rx="6" fill="#e6f5e9" stroke="#2e8b45" />
<text x="470" y="220" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#222">Job Costing</text>
<rect x="590" y="110" width="140" height="80" rx="6" fill="#f3e8f7" stroke="#8a3fa0" />
<text x="660" y="140" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#222">Payroll / HR</text>
<text x="660" y="158" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#444">Approved Hours</text>
<line x1="140" y1="100" x2="200" y2="140" stroke="#555" stroke-width="1.5" />
<line x1="140" y1="200" x2="200" y2="165" stroke="#555" stroke-width="1.5" />
<line x1="340" y1="135" x2="400" y2="85" stroke="#555" stroke-width="1.5" />
<line x1="340" y1="150" x2="400" y2="150" stroke="#555" stroke-width="1.5" />
<line x1="340" y1="165" x2="400" y2="215" stroke="#555" stroke-width="1.5" />
<line x1="540" y1="150" x2="590" y2="150" stroke="#555" stroke-width="1.5" />
</svg>

---

### Conclusion

Shop floor data collection and labor reporting close the feedback loop between planned and actual production. Effective implementations balance accuracy, timeliness, and operator burden by using automatic identification and machine integration wherever possible, enforcing validation at entry, separating attendance from job-level labor, and providing structured exception handling and approval workflows. The resulting data underpins inventory accuracy, actual costing, payroll integration, capacity planning, and continuous improvement. Specific behavior of SFDC modules, transaction names, and configuration options varies by ERP/MES product and version.

---

**Related Topics**

- Dispatch Lists and Operation Sequencing
- Backflushing Strategies and Inventory Accuracy
- Work-in-Process (WIP) Tracking and Valuation
- Standard Costing, Variance Analysis, and Job Costing
- Manufacturing Execution Systems (MES) and ERP Integration
- Overall Equipment Effectiveness (OEE) and Downtime Analysis
- Lot and Serial Traceability and Genealogy
- Capacity Requirements Planning (CRP) and Routing Standards Maintenance
- Payroll Integration, Overtime Rules, and Labor Compliance
- OPC UA, MTConnect, and IIoT Data Ingestion Patterns