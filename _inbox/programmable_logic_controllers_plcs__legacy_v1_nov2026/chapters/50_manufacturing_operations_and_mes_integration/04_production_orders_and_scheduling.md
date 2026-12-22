## Production Orders and Scheduling


### Introduction

A **production order** (also called a work order, manufacturing order, or process order) is an authorization to make a specific quantity of a specific product, using defined materials, operations, and resources, within a defined time window. **Scheduling** decides when and on which equipment each order, and each operation of that order, will run.

Production orders originate in the ERP (Enterprise Resource Planning) system. Scheduling is shared between the ERP, an APS (Advanced Planning and Scheduling) tool, and the MES (Manufacturing Execution System) or MOM (Manufacturing Operations Management) layer. The PLC (Programmable Logic Controller) executes the order on the machine and reports what actually happened.

A PLC does not schedule. It receives a small, validated work instruction, executes it deterministically, and produces counts, states, and events. Everything above that boundary decides what to run next and why.

**Key Points**

- A production order is a business object with a lifecycle. The PLC sees only a thin, machine-ready slice of it (order ID, product, target quantity, recipe, timing hints).
- Planning (what and how much) is separated from scheduling (when and where) and from dispatching (releasing work to a specific equipment queue).
- ISA-95 (IEC 62264) provides the standard vocabulary: production schedule, production request, segment requirement, production performance.
- Schedules are plans, not guarantees. Execution feedback (downtime, shortages, scrap) continuously invalidates them, so rescheduling logic and a stable PLC interface are both required.
- The PLC must remain safe and functional when the schedule is late, stale, or missing.

---

### Planning and Scheduling Hierarchy

Production orders sit in the middle of a chain that runs from demand forecasts down to machine control. Each step narrows the time horizon and increases detail.

```mermaid
flowchart TD
    SOP[Sales and Operations Planning]
    MPS[Master Production Schedule]
    MRP[Material Requirements Planning]
    PO[Production Order Creation and Release]
    FCS[Finite Capacity Scheduling: sequencing and assignment]
    DSP[Dispatching: equipment work queues]
    EXE[Execution: PLC control]
    TRK[Tracking: actuals and confirmations]
    SOP --> MPS --> MRP --> PO --> FCS --> DSP --> EXE --> TRK
    TRK -.->|Feedback| FCS
    TRK -.->|Confirmations| MRP
```

| Stage | Horizon | Owner (typical) | Output |
| --- | --- | --- | --- |
| Sales and operations planning | Months | ERP/planning | Aggregate volumes |
| Master production schedule (MPS) | Weeks | ERP/APS | Planned quantities per product and period |
| Material requirements planning (MRP) | Days to weeks | ERP | Planned orders, purchase requisitions |
| Order release | Days | ERP | Released production orders |
| Detailed (finite) scheduling | Shifts to days | APS or MES | Sequenced operations with start/end times |
| Dispatching | Hours to shifts | MES | Per-equipment work queues |
| Execution | Seconds to hours | PLC/SCADA | Running machine, counters, events |

ISA-95 Part 3 describes these manufacturing-operations activities as detailed production scheduling, production dispatching, production execution management, production data collection, and production tracking, among others. Many plants collapse several of them into one product.

---

### Anatomy of a Production Order

#### Header, Operations, and Components

| Section | Typical contents | Used by PLC/shop floor? |
| --- | --- | --- |
| Header | Order ID, order type, plant, material, target quantity, unit of measure, basic start/finish dates, priority, status | Order ID, material, quantity, priority |
| Operations (routing) | Operation number, work center, setup time, run time per unit, labor, control key | Operation number, equipment mapping, ideal cycle time |
| Components (BOM) | Component material, quantity per unit, storage location, backflush flag | Usually via MES (material verification) |
| Quality plan | Inspection characteristics and limits | Via MES/quality system |
| Costing | Planned vs. actual cost | No |
| Status | Created, released, confirmed, delivered, closed | Summarized as a state code |

#### Order Types

| Type | Description | Notes |
| --- | --- | --- |
| Discrete production order | Fixed quantity of countable units | Most common in discrete manufacturing |
| Process order | Batch-oriented, recipe-driven, often with phases | Process industries, aligned with ISA-88 concepts |
| Repetitive / run-rate order | Continuous flow of the same product at a rate | Packaging, assembly lines |
| Rework order | Reprocess nonconforming material | Needs a separate cost and genealogy link |
| Campaign / batch order | A series of batches of one product | Reduces changeovers |
| Subcontract order | Work performed externally | No PLC involvement |

#### Status Lifecycle

Status names differ by ERP (for example, SAP uses system statuses such as CRTD, REL, CNF, DLV, TECO, and CLSD; exact status sets vary by product and release). The following generic lifecycle captures the common states.

```mermaid
stateDiagram-v2
    [*] --> Planned
    Planned --> Firmed : Planner firms the order
    Firmed --> Released : Release after material check
    Released --> Scheduled : Finite scheduling assigns slot
    Scheduled --> Dispatched : Sent to equipment queue
    Dispatched --> Scheduled : Recalled by MES
    Dispatched --> InProgress : PLC accepts and starts
    InProgress --> OnHold : Hold request
    OnHold --> InProgress : Resume
    InProgress --> Completed : Target reached or operator closes
    InProgress --> Aborted : Abort
    Aborted --> Closed : Partial confirmation posted
    Completed --> Closed : Confirmation and variance settled
    Planned --> Cancelled
    Released --> Cancelled
    Scheduled --> Cancelled
    Cancelled --> [*]
    Closed --> [*]
```

**Key Points**

- Only orders in a released (or later) status should be eligible for dispatch to the shop floor. Planned orders are proposals that can change freely.
- Cancelling or changing an order that has already started requires an explicit abort or change procedure, with partial actuals confirmed.
- The ERP remains the system of record for order status. The MES and PLC maintain execution state that is reconciled back to it.

---

### ISA-95 Mapping

Brief refresher: ISA-95 (IEC 62264) is the standard that defines the functional hierarchy and information models used between enterprise and manufacturing systems. Its object models describe what is requested (schedule/request) and what happened (performance/response).

| ISA-95 object | Meaning | Production order equivalent |
| --- | --- | --- |
| Production Schedule | A collection of production requests for a period | Dispatch list or schedule version for a plant/line |
| Production Request | A request to make a product | Production order header |
| Segment Requirement | Resources needed for one step | Operation with equipment, material, and personnel requirements |
| Material Requirement | Material consumed, produced, or consumed-and-produced | BOM component or produced item |
| Equipment Requirement | Equipment needed for a segment | Work center / equipment assignment |
| Production Performance | Reported results | Confirmation set |
| Production Response / Segment Response | Actual results for a request or segment | Confirmed yield, scrap, times, consumption |

B2MML (Business To Manufacturing Markup Language, maintained by MESA International) is an XML implementation of these models. Element names and required fields vary by schema version and vendor profile, so validate against the schema your platform supports.

---

### Core Scheduling Concepts

#### Lead Time Components

Order lead time is the sum of its parts:

$$LT = T_{queue} + T_{setup} + T_{run} + T_{wait} + T_{move}$$

Queue time (waiting for the resource) is frequently the largest component in congested job shops, though this varies widely by plant [Inference].

#### Infinite vs. Finite Capacity

- **Infinite-capacity planning** (classic MRP) schedules orders against lead times without checking whether the machine has free time. It can produce overloaded periods.
- **Finite-capacity scheduling** respects resource calendars, setups, and conflicts, so each resource handles one order (or a defined number) at a time.

#### Forward and Backward Scheduling

- **Forward scheduling** starts from an earliest start and computes the finish: $F_k = S_k + T_k$, where $S_k$ is the start of operation $k$ and $T_k$ is its duration. It answers "when can we finish?"
- **Backward scheduling** starts from the due date and computes the latest start for each operation. It answers "when must we start?"

**Example**

A three-operation order is due at 17:00. Durations: Operation 10 is 1.5 h, Operation 20 is 3 h, Operation 30 is 2 h. A 0.5 h queue buffer sits between operations. Assume a continuous calendar for simplicity.

- Operation 30: finish 17:00, start 15:00
- Queue buffer: 14:30 to 15:00
- Operation 20: finish 14:30, start 11:30
- Queue buffer: 11:00 to 11:30
- Operation 10: finish 11:00, start 09:30

**Output**

The latest start for the order is 09:30. Real calendars add shift breaks, holidays, and planned maintenance, which push the start earlier.

#### Capacity and Slot Duration

The time a machine must be reserved for an order depends on the quantity, ideal rate, performance, quality yield, and availability:

$$R_{eff} = R_{ideal} \times P \times Q$$



$$T_{run} = \frac{N_{good}}{R_{eff}}, \qquad T_{slot} = T_{setup} + \frac{T_{run}}{A}$$

where $R_{ideal}$ is the ideal rate (units per hour), $P$ is the performance ratio, $Q$ is the quality yield, $A$ is expected availability, and $N_{good}$ is the required good quantity.

**Example**

Required good quantity is 12,000 units, ideal cycle time is 2 s per unit ($R_{ideal} = 1800$ units/h), $P = 0.95$, $Q = 0.98$, $A = 0.90$, and setup is 0.75 h.

- $R_{eff} = 1800 \times 0.95 \times 0.98 = 1675.8$ good units per hour
- $T_{run} = 12000 / 1675.8 \approx 7.161$ h
- $T_{slot} = 0.75 + 7.161 / 0.90 \approx 0.75 + 7.957 = 8.707$ h

**Output**

The scheduler should reserve about 8.71 h. Using the ideal cycle time alone would predict 6.67 h and produce an unrealistic schedule.

#### Utilization, Queues, and Work in Process

Average queue time grows sharply as utilization approaches 100%. A widely used approximation (Kingman's formula, for a single-server queue) is:

$$W_q \approx \frac{\rho}{1-\rho} \cdot \frac{c_a^2 + c_s^2}{2} \cdot t_s$$

where $\rho$ is utilization, $c_a$ and $c_s$ are the coefficients of variation of arrival and service times, and $t_s$ is the mean service time. This is an approximation and real shop behavior differs, but it explains why scheduling a bottleneck at 100% of nominal capacity leads to long, unpredictable lead times.

Little's Law relates work in process, throughput, and flow time:

$$WIP = TH \times CT$$

**Example**

Throughput is 120 units/h and average flow time is 0.5 h, so $WIP = 120 \times 0.5 = 60$ units.

#### Takt Time

For paced assembly or packaging lines:

$$T_{takt} = \frac{\text{Available production time}}{\text{Customer demand}}$$

**Example**

A line has 450 available minutes and a demand of 900 units, so $T_{takt} = 450 / 900 = 0.5$ min per unit (30 s). The line's cycle time must not exceed this.

---

### Net Requirements and Order Creation

MRP converts demand into planned orders. The net requirement for an item in a period is:

$$NR = GR - OH - SR + SS$$

where $GR$ is gross requirements, $OH$ is on-hand inventory, $SR$ is scheduled receipts (open orders), and $SS$ is safety stock.

**Example**

Gross requirement is 1,200 units, on hand is 300, scheduled receipts are 100, and safety stock is 50.

$$NR = 1200 - 300 - 100 + 50 = 850$$

With a fixed lot size of 500, the planned order quantity is 1,000 (two lots). MRP then offsets the order start by the lead time and, when the planner converts or the system auto-converts the planned order, it becomes a production order.

#### Time Fences

| Fence | Purpose |
| --- | --- |
| Frozen / firm zone | No automatic changes; changes require planner approval |
| Planning time fence | Inside it, MRP does not create new orders automatically |
| Release horizon | How far ahead orders are released to the shop floor |

Frozen zones protect the shop floor from schedule nervousness. A related concept applies at dispatch level: entries already loaded in a PLC or equipment queue should change only through an explicit recall.

---

### Scheduling Methods

| Method | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Dispatch rules (FIFO, SPT, EDD, CR, slack) | Sort the queue by a priority rule | Simple, transparent, fast | Local decisions, ignores setups unless extended |
| Sequence-dependent setup heuristics | Group similar products to cut changeover | Large setup savings | May delay urgent orders |
| Finite-capacity forward/backward scheduling | Place operations on resource calendars | Realistic dates | Needs good master data |
| Theory of Constraints (drum-buffer-rope) | Schedule the bottleneck, buffer and pace others | Focus and stability | Requires bottleneck identification and discipline |
| Pull / Kanban | Replenishment signals trigger production | Low WIP, simple | Less suited to high-mix, low-volume |
| Johnson's rule | Optimal sequence for a two-machine flow shop (minimize makespan) | Provably optimal for its case | Narrow applicability |
| Mathematical optimization (MILP, constraint programming) | Solve scheduling as an optimization model | Handles complex constraints | Modeling effort, solve-time limits |
| Metaheuristics (genetic algorithms, simulated annealing, tabu search) | Search large solution spaces | Flexible, good solutions | Not guaranteed optimal, tuning needed |
| Simulation-based scheduling | Evaluate candidate schedules in a model | What-if analysis | Needs calibrated model |

#### Dispatch Rule Definitions

| Rule | Priority key | Tends to optimize |
| --- | --- | --- |
| FIFO | Arrival order | Fairness |
| SPT (shortest processing time) | Smallest $p_j$ first | Mean flow time, WIP |
| EDD (earliest due date) | Smallest $d_j$ first | Maximum lateness |
| CR (critical ratio) | Smallest $CR_j$ first | Balanced urgency |
| Slack | Smallest $d_j - t - p_j$ first | Urgent jobs |

$$CR_j = \frac{d_j - t}{p_j^{rem}}$$

where $d_j$ is the due date, $t$ is the current time, and $p_j^{rem}$ is the remaining processing time. A value below 1 means the job is behind schedule.

#### Scheduling Performance Metrics

$$C_j = \text{completion time of job } j$$



$$L_j = C_j - d_j, \qquad T_j = \max(0, L_j)$$



$$C_{max} = \max_j C_j \;\; (\text{makespan})$$

**Example**

Four orders run on one machine starting at $t = 0$ (hours):

| Order | Processing time | Due |
| --- | --- | --- |
| A | 5 | 9 |
| B | 2 | 14 |
| C | 4 | 7 |
| D | 3 | 12 |

The following Python script evaluates four rules (the critical ratio is evaluated statically at $t = 0$).

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Job:
    order_id: str
    proc_time: float   # hours
    due: float         # hours from t = 0

JOBS = [Job("A", 5, 9), Job("B", 2, 14), Job("C", 4, 7), Job("D", 3, 12)]

def evaluate(sequence):
    t = 0.0
    flows, tard = [], []
    for j in sequence:
        t += j.proc_time
        flows.append(t)
        tard.append(max(0.0, t - j.due))
    n = len(sequence)
    return {
        "sequence": "-".join(j.order_id for j in sequence),
        "makespan": t,
        "mean_flow": sum(flows) / n,
        "total_tardiness": sum(tard),
        "max_tardiness": max(tard),
        "tardy_jobs": sum(1 for x in tard if x > 0),
    }

RULES = {
    "FIFO": lambda js: list(js),
    "SPT":  lambda js: sorted(js, key=lambda j: j.proc_time),
    "EDD":  lambda js: sorted(js, key=lambda j: j.due),
    "CR":   lambda js: sorted(js, key=lambda j: j.due / j.proc_time),
}

for name, rule in RULES.items():
    m = evaluate(rule(JOBS))
    print(f"{name:<5} {m['sequence']:<8} flow={m['mean_flow']:.2f} "
          f"totTard={m['total_tardiness']:.1f} maxTard={m['max_tardiness']:.1f} "
          f"tardyJobs={m['tardy_jobs']}")
```

**Output**

```plaintext
FIFO  A-B-C-D  flow=9.25 totTard=6.0 maxTard=4.0 tardyJobs=2
SPT   B-D-C-A  flow=7.50 totTard=7.0 maxTard=5.0 tardyJobs=2
EDD   C-A-D-B  flow=9.75 totTard=0.0 maxTard=0.0 tardyJobs=0
CR    C-A-D-B  flow=9.75 totTard=0.0 maxTard=0.0 tardyJobs=0
```

The makespan is 14 h for every sequence (a single machine with no setups, so total work is fixed). SPT minimizes mean flow time but produces two late orders. EDD and CR meet every due date here at the cost of a higher mean flow time. No single rule dominates, and the objective (on-time delivery, WIP, or throughput) determines the choice.

#### Sequence-Dependent Changeovers

When changeover time depends on the (from, to) product pair, order sequence changes the total setup time. The general problem resembles the traveling salesman problem and is NP-hard, so heuristics are common.

**Example**

Changeover times in minutes (rows are the current product, columns are the next product):

| From \ To | P1 | P2 | P3 |
| --- | --- | --- | --- |
| P1 | 0 | 30 | 45 |
| P2 | 20 | 0 | 15 |
| P3 | 40 | 10 | 0 |

The machine currently runs P1 and must run P2 and P3 next.

- P1 → P2 → P3: $30 + 15 = 45$ min
- P1 → P3 → P2: $45 + 10 = 55$ min

**Output**

The first sequence saves 10 min of changeover. A nearest-neighbor heuristic picks the cheapest next changeover at each step and gives the first sequence here, though greedy choices are not optimal in general.

Product families with similar setups (same color, same pack size, same tooling) are often scheduled together as campaigns, balanced against due-date risk.

---

### Finite Capacity Gantt View

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Finite Capacity Gantt Schedule (svg_diagram)</title>
<rect x="0" y="0" width="800" height="330" fill="#ffffff" stroke="#999999" />
<text x="20" y="26" font-size="16" font-weight="bold" fill="#111111">Finite Capacity Gantt Schedule (svg_diagram)</text>
<text x="150" y="52" font-size="11" fill="#111111" text-anchor="middle">06:00</text>
<text x="225" y="52" font-size="11" fill="#111111" text-anchor="middle">07:00</text>
<text x="300" y="52" font-size="11" fill="#111111" text-anchor="middle">08:00</text>
<text x="375" y="52" font-size="11" fill="#111111" text-anchor="middle">09:00</text>
<text x="450" y="52" font-size="11" fill="#111111" text-anchor="middle">10:00</text>
<text x="525" y="52" font-size="11" fill="#111111" text-anchor="middle">11:00</text>
<text x="600" y="52" font-size="11" fill="#111111" text-anchor="middle">12:00</text>
<text x="675" y="52" font-size="11" fill="#111111" text-anchor="middle">13:00</text>
<text x="750" y="52" font-size="11" fill="#111111" text-anchor="middle">14:00</text>
<line x1="150" y1="58" x2="150" y2="250" stroke="#cccccc" />
<line x1="225" y1="58" x2="225" y2="250" stroke="#cccccc" />
<line x1="300" y1="58" x2="300" y2="250" stroke="#cccccc" />
<line x1="375" y1="58" x2="375" y2="250" stroke="#cccccc" />
<line x1="450" y1="58" x2="450" y2="250" stroke="#cccccc" />
<line x1="525" y1="58" x2="525" y2="250" stroke="#cccccc" />
<line x1="600" y1="58" x2="600" y2="250" stroke="#cccccc" />
<line x1="675" y1="58" x2="675" y2="250" stroke="#cccccc" />
<line x1="750" y1="58" x2="750" y2="250" stroke="#cccccc" />
<text x="20" y="100" font-size="13" font-weight="bold" fill="#111111">Line 1</text>
<text x="20" y="170" font-size="13" font-weight="bold" fill="#111111">Line 2</text>
<text x="20" y="240" font-size="13" font-weight="bold" fill="#111111">Line 3</text>
<rect x="150" y="75" width="225" height="40" fill="#bcd7ff" stroke="#333333" />
<text x="262" y="99" font-size="12" fill="#111111" text-anchor="middle">Order 1001 (3.0 h)</text>
<rect x="375" y="75" width="37" height="40" fill="#ffe0a3" stroke="#333333" />
<text x="393" y="99" font-size="11" fill="#111111" text-anchor="middle">CO</text>
<rect x="412" y="75" width="263" height="40" fill="#bcd7ff" stroke="#333333" />
<text x="543" y="99" font-size="12" fill="#111111" text-anchor="middle">Order 1004 (3.5 h)</text>
<rect x="150" y="145" width="300" height="40" fill="#bcd7ff" stroke="#333333" />
<text x="300" y="169" font-size="12" fill="#111111" text-anchor="middle">Order 1002 (4.0 h)</text>
<rect x="450" y="145" width="56" height="40" fill="#ffe0a3" stroke="#333333" />
<text x="478" y="169" font-size="11" fill="#111111" text-anchor="middle">CO</text>
<rect x="506" y="145" width="225" height="40" fill="#bcd7ff" stroke="#333333" />
<text x="618" y="169" font-size="12" fill="#111111" text-anchor="middle">Order 1005 (3.0 h)</text>
<rect x="150" y="215" width="75" height="40" fill="#ffffff" stroke="#333333" stroke-dasharray="4,3" />
<text x="187" y="239" font-size="11" fill="#111111" text-anchor="middle">Idle</text>
<rect x="225" y="215" width="375" height="40" fill="#bcd7ff" stroke="#333333" />
<text x="412" y="239" font-size="12" fill="#111111" text-anchor="middle">Order 1003 (5.0 h)</text>
<rect x="600" y="215" width="75" height="40" fill="#d9d9d9" stroke="#333333" />
<text x="637" y="239" font-size="11" fill="#111111" text-anchor="middle">PM</text>
<rect x="150" y="285" width="16" height="12" fill="#bcd7ff" stroke="#333333" />
<text x="172" y="296" font-size="11" fill="#111111">Production</text>
<rect x="260" y="285" width="16" height="12" fill="#ffe0a3" stroke="#333333" />
<text x="282" y="296" font-size="11" fill="#111111">CO = changeover</text>
<rect x="420" y="285" width="16" height="12" fill="#d9d9d9" stroke="#333333" />
<text x="442" y="296" font-size="11" fill="#111111">PM = planned maintenance</text>
<rect x="610" y="285" width="16" height="12" fill="#ffffff" stroke="#333333" stroke-dasharray="4,3" />
<text x="632" y="296" font-size="11" fill="#111111">Idle (waiting)</text>
</svg>

**Key Points**

- A Gantt view shows each resource as a row, each order or setup as a block, and idle time as gaps. Gaps and overlaps reveal conflicts and opportunities.
- Changeovers and planned maintenance are first-class schedule items, not afterthoughts.
- A schedule shown this way is a plan. Actual start and end times will drift, which is why tracking and rescheduling are needed.

---

### Calendars, Shifts, and Time

Scheduling quality depends heavily on calendar data.

| Calendar element | Why it matters |
| --- | --- |
| Shift patterns | Define available working time per resource |
| Breaks and meal periods | Determine whether lines stop or continue |
| Holidays and shutdowns | Remove capacity for specific dates |
| Planned maintenance | Reserves time for preventive work |
| Resource calendars | Different lines may run different shifts |
| Time zone and DST | Shift and day boundaries move on DST changes |

Recommended practice is to store and exchange timestamps in UTC and convert to the plant time zone only for display and shift attribution. A 23-hour or 25-hour day on a DST transition otherwise corrupts daily totals and shift reports. Controllers should be time-synchronized (for example via NTP or PTP) so that event timestamps align with the schedule.

---

### Dispatching to the Shop Floor

Dispatching is the step that turns a scheduled operation into a machine-ready work instruction in an equipment queue.

#### What the PLC Needs

| Field | Purpose |
| --- | --- |
| Order ID and operation number | Identify the work and tag all events and counts |
| Material/product ID | Product being made |
| Target quantity and UOM | Stop condition |
| Recipe or program ID | Machine parameters to load |
| Ideal cycle time or rate | Performance calculation |
| Priority / sequence | Position in the queue |
| Setup family | Changeover type |
| Planned start/end (informational) | Display and look-ahead |
| Interface version | Compatibility check |

Business data such as cost, customer, or full BOMs generally stays in the MES or ERP.

#### Dispatch List Message

**Example**

An illustrative dispatch list (JSON) sent from the MES to an edge/PLC interface layer. Field names are examples, not a standard.

```json
{
  "messageId": "2e0b5b9e-8a4f-4f6e-9c2b-6a0b2d6d7a11",
  "type": "DispatchList",
  "schemaVersion": "1.0",
  "generatedAtUtc": "2026-11-17T05:45:00Z",
  "equipmentId": "FILLER-LINE-01",
  "scheduleVersion": 17,
  "frozenUntilUtc": "2026-11-17T09:45:00Z",
  "entries": [
    {
      "sequence": 1,
      "orderId": "1000045678",
      "operation": "0010",
      "materialId": "FG-1042",
      "targetQty": 12000,
      "uom": "EA",
      "recipeId": 42,
      "idealCycleTimeMs": 2000,
      "setupFamily": 3,
      "priority": 2,
      "plannedStartUtc": "2026-11-17T06:00:00Z",
      "plannedEndUtc": "2026-11-17T10:30:00Z"
    },
    {
      "sequence": 2,
      "orderId": "1000045701",
      "operation": "0010",
      "materialId": "FG-1043",
      "targetQty": 9000,
      "uom": "EA",
      "recipeId": 43,
      "idealCycleTimeMs": 2000,
      "setupFamily": 4,
      "priority": 3,
      "plannedStartUtc": "2026-11-17T10:45:00Z",
      "plannedEndUtc": "2026-11-17T13:30:00Z"
    }
  ]
}
```

#### PLC Interface Design Principles

- **Queue, do not push one order at a time.** Preloading the next order lets the machine prepare (recipe preload, changeover) without waiting for a network round trip.
- **Handshake with level signals and sequence numbers.** A request/acknowledge pair that the sender holds until acknowledged survives missed scans and polls. Single-scan pulse bits can be lost.
- **Validate in the PLC.** The PLC rejects an order that conflicts with machine state, missing recipes, or invalid quantities, and returns a reason code.
- **Keep the schedule out of control logic.** The PLC runs the entry the MES designates. It does not re-prioritize based on due dates.
- **Never let upper layers override safety or interlocks.** A dispatched order is a request, not a command that bypasses machine permissives.
- **Free-running counters.** Expose monotonically increasing good and reject counters and let consumers compute per-order deltas.
- **Heartbeat.** Exchange a heartbeat so each side detects a stalled partner. The PLC should finish the current order safely and hold the queue if the MES disappears.

#### PLC Order Queue

**Example**

The following IEC 61131-3 Structured Text sketch implements a small order queue with a request/acknowledge push handshake. Data types, string comparison, and loop behavior vary by platform, so verify against your controller's documentation.

```iecst
TYPE ST_QueueEntry :
STRUCT
    Used        : BOOL;
    OrderId     : STRING[20];
    Operation   : STRING[4];
    MaterialId  : STRING[18];
    TargetQty   : UDINT;
    RecipeId    : UINT;
    Priority    : UINT;       // informational; sequencing is decided by the MES
    SetupFamily : UINT;
    Seq         : UDINT;      // MES-assigned position; lowest runs first
END_STRUCT
END_TYPE
```

```iecst
FUNCTION_BLOCK FB_OrderQueue
VAR_INPUT
    PushReq    : BOOL;              // level signal, held by MES until PushAck is seen
    Entry      : ST_QueueEntry;     // must remain stable while PushReq is TRUE
END_VAR
VAR_OUTPUT
    PushAck    : BOOL;
    PushResult : UINT;              // 0=none, 1=queued, 2=duplicate, 3=queue full
    Count      : UINT;
    NextIdx    : INT;               // slot index of the next order to run, -1 if empty
END_VAR
VAR
    Slots      : ARRAY[0..7] OF ST_QueueEntry;
    i          : INT;
    freeIdx    : INT;
    dupFound   : BOOL;
    minSeq     : UDINT;
END_VAR

// Push handshake
IF PushReq AND NOT PushAck THEN
    freeIdx  := -1;
    dupFound := FALSE;
    FOR i := 0 TO 7 DO
        IF Slots[i].Used THEN
            IF (Slots[i].OrderId = Entry.OrderId) AND
               (Slots[i].Operation = Entry.Operation) THEN
                dupFound := TRUE;
            END_IF;
        ELSIF freeIdx < 0 THEN
            freeIdx := i;
        END_IF;
    END_FOR;

    IF dupFound THEN
        PushResult := 2;
    ELSIF freeIdx < 0 THEN
        PushResult := 3;
    ELSE
        Slots[freeIdx]      := Entry;
        Slots[freeIdx].Used := TRUE;
        PushResult          := 1;
    END_IF;
    PushAck := TRUE;
ELSIF (NOT PushReq) AND PushAck THEN
    PushAck := FALSE;
END_IF;

// Count and select next entry (lowest Seq among used slots)
Count   := 0;
NextIdx := -1;
minSeq  := 16#FFFFFFFF;
FOR i := 0 TO 7 DO
    IF Slots[i].Used THEN
        Count := Count + 1;
        IF Slots[i].Seq < minSeq THEN
            minSeq  := Slots[i].Seq;
            NextIdx := i;
        END_IF;
    END_IF;
END_FOR;
```

**Key Points**

- The duplicate check makes re-sent dispatch messages harmless (idempotent behavior at the PLC boundary).
- Removing an entry (recall) and clearing a completed entry are implemented the same way with their own request/acknowledge pairs.
- Persist the queue in retentive memory if it must survive a controller restart, and define what happens to the running order after a power cycle [Inference: behavior depends on the retentive-memory configuration of the controller].
- Eight slots is arbitrary. Size the queue to the longest expected communication outage plus the look-ahead the process needs.

---

### Order Execution and Machine States

The order runs while the machine moves through its own state model. PackML (ISA-TR88.00.02) is a common state model for packaging and other discrete machines, with states such as Idle, Starting, Execute, Held, Suspended, Aborted, Stopped, and Complete.

| Machine state group | OEE category | Schedule implication |
| --- | --- | --- |
| Execute (producing) | Run time | Order progresses |
| Held / Suspended (waiting for upstream/downstream) | Availability loss (blocked/starved) | Schedule slips; may require reschedule |
| Stopped / Aborted (fault) | Downtime | Count as unplanned downtime |
| Idle (no order loaded) | Not scheduled or schedule gap | Look for a missing dispatch |
| Starting / Resetting | Changeover or startup | Compare with planned changeover |

An order should carry its identifier through every state change and count event so that the MES can attribute time and quantity to the correct order and operation.

---

### Handling Order Changes

| Event | Recommended handling |
| --- | --- |
| Quantity increase or decrease | MES sends an update with a new sequence number; PLC validates against current progress (target cannot fall below the quantity already produced) |
| Order hold | MES sets a hold request; PLC transitions to a held condition at a safe point |
| Order cancel (not started) | MES recalls the queue entry; PLC removes it and acknowledges |
| Order abort (running) | Operator or MES triggers an abort; PLC stops safely; partial counts are reported; ERP receives a partial confirmation |
| Order split | MES creates child orders with traceable parent reference |
| Order merge | MES combines compatible orders; quantity and genealogy tracked |
| Priority change / rush order | MES re-sequences unfrozen entries; entries already in the PLC queue change only via recall and re-push |
| Material shortage | MES defers the order and brings the next feasible order forward |
| Recipe or engineering change | Reject or re-validate; require recipe version match before start |

---

### Rescheduling

#### Triggers

| Trigger | Example |
| --- | --- |
| Machine downtime | Fault longer than a defined threshold |
| Material delay or shortage | Component not available at line side |
| Quality hold | Lot placed on hold |
| Rush order | New high-priority customer order |
| Late completion or early completion | Operation ran longer or shorter than planned |
| Labor change | Operator absence |
| Plan change from ERP | Quantity, date, or status change |

#### Rescheduling Policies

- **Periodic (rolling horizon):** Regenerate the schedule at fixed intervals (for example every shift). Simple and predictable.
- **Event-driven:** Regenerate on triggers. Responsive but can cause schedule nervousness, where frequent changes confuse operators and material handlers.
- **Right-shift repair:** Keep the sequence and shift later operations to absorb a delay. Stable but not always optimal.
- **Full regeneration:** Recompute the unfrozen portion of the schedule. Optimal in principle but more disruptive.

```mermaid
sequenceDiagram
    participant PLC
    participant MES
    participant SCH as Scheduler (APS)
    participant ERP
    PLC-->>MES: Downtime event (reason, start time)
    MES->>MES: Evaluate impact on running and queued orders
    MES->>SCH: Reschedule request (equipment, horizon)
    SCH->>SCH: Re-sequence unfrozen orders
    SCH-->>MES: Proposed schedule version N+1
    MES->>PLC: Updated queue (frozen entries unchanged)
    PLC-->>MES: Acknowledge per entry
    MES->>ERP: Revised dates and status notifications
```

**Key Points**

- Version every schedule (`scheduleVersion`) so that each side knows which plan an order belongs to and stale updates can be rejected.
- Define a frozen window per equipment so that nearby orders (already being prepared) do not change at short notice.
- Provide operators with a clear display of the current and next order, with reason codes when the sequence changes.

---

### Feedback: Tracking and Confirmation

Execution data flows upward to update the order status, ERP records, and the schedule.

| Data | PLC/MES source | Use |
| --- | --- | --- |
| Good and reject counts | PLC free-running counters, aggregated per order | Yield and scrap confirmation |
| Start and end times | PLC state events | Actual run time, schedule adherence |
| Downtime events and reason codes | PLC/operator | Availability, reschedule triggers |
| Material consumption | PLC meters, scanners, MES | Backflush or actual goods issue |
| Quality results | PLC/inspection | Inspection lots, holds |
| Lot and serial identifiers | Scanners, vision | Genealogy |

**Example**

An illustrative production confirmation from the MES to the integration layer:

```json
{
  "messageId": "b7f0c6f2-3c51-4a1c-9a11-0d2f8d5d9c42",
  "type": "ProductionConfirmation",
  "orderId": "1000045678",
  "operation": "0010",
  "workCenter": "FILL01",
  "yieldQty": 11940,
  "scrapQty": 60,
  "uom": "EA",
  "machineTimeMin": 372.5,
  "startedAtUtc": "2026-11-17T06:04:10Z",
  "confirmedAtUtc": "2026-11-17T12:31:40Z",
  "final": false
}
```

Confirmations may be partial (periodic or per shift) or final (at completion). The frequency is a business and ERP-load decision [Inference: practices range from per-shift to per-operation depending on inventory visibility needs].

---

### Data Model Sketch

A minimal relational model for the order and its dispatch state (illustrative):

```sql
CREATE TABLE production_order (
    order_id        VARCHAR(20)   PRIMARY KEY,
    order_type      VARCHAR(12)   NOT NULL,
    material_id     VARCHAR(18)   NOT NULL,
    target_qty      NUMERIC(13,3) NOT NULL,
    uom             VARCHAR(3)    NOT NULL,
    priority        SMALLINT      NOT NULL DEFAULT 5,
    due_utc         TIMESTAMP     NOT NULL,
    erp_status      VARCHAR(12)   NOT NULL,
    mes_status      VARCHAR(12)   NOT NULL DEFAULT 'NEW',
    schedule_ver    INT           NOT NULL DEFAULT 0
);

CREATE TABLE order_operation (
    order_id        VARCHAR(20)   NOT NULL REFERENCES production_order(order_id),
    operation_no    VARCHAR(4)    NOT NULL,
    work_center     VARCHAR(8)    NOT NULL,
    equipment_id    VARCHAR(24),
    setup_min       NUMERIC(8,2)  NOT NULL DEFAULT 0,
    ideal_ct_ms     INT           NOT NULL,
    planned_start   TIMESTAMP,
    planned_end     TIMESTAMP,
    actual_start    TIMESTAMP,
    actual_end      TIMESTAMP,
    good_qty        NUMERIC(13,3) NOT NULL DEFAULT 0,
    scrap_qty       NUMERIC(13,3) NOT NULL DEFAULT 0,
    PRIMARY KEY (order_id, operation_no)
);

CREATE TABLE dispatch_queue (
    equipment_id    VARCHAR(24)   NOT NULL,
    seq             INT           NOT NULL,
    order_id        VARCHAR(20)   NOT NULL,
    operation_no    VARCHAR(4)    NOT NULL,
    state           VARCHAR(12)   NOT NULL DEFAULT 'PENDING',  -- PENDING, PUSHED, ACKED, RUNNING, DONE, RECALLED
    last_ack_utc    TIMESTAMP,
    reason_code     SMALLINT,
    PRIMARY KEY (equipment_id, seq)
);
```

---

### Master Data Quality

Scheduling output is only as good as the master data it uses.

| Data item | Problem if wrong |
| --- | --- |
| Routing standard times | Schedules too optimistic or pessimistic |
| Setup matrix | Poor sequencing; unrealistic changeover estimates |
| Work center to equipment mapping | Orders dispatched to the wrong line |
| Capacity and calendars | Overloaded or underused resources |
| Yield / scrap factors | Wrong start quantities and material requirements |
| Unit of measure conversions | Order-of-magnitude quantity errors |
| BOM accuracy | Shortages at run time despite a "feasible" schedule |

Compare standard times to actual measured times from PLC and MES data on a regular schedule and feed corrections back into the routing, so schedules self-correct over time.

---

### Industry Variants

| Environment | Characteristics | Scheduling emphasis |
| --- | --- | --- |
| Discrete, high-mix | Many products, short runs | Sequencing, setup reduction, dispatch rules |
| Discrete, high-volume | Few products, long runs | Line balancing, takt, material flow |
| Repetitive / packaging | Rate-based production | Changeover grouping, run-rate planning |
| Batch / process | Recipes, vessels, cleaning | Equipment availability, campaigning, cleaning validity, ISA-88 phases |
| Continuous | Steady flow, grade changes | Grade transition sequencing, long cycles |
| Make-to-order | Customer-specific orders | Due-date promising, order tracking |
| Make-to-stock | Forecast-driven | Inventory-driven lot sizing |

In batch environments the "order" is typically a process order that is expanded by the batch system into a control recipe, and the PLC executes equipment phases with downloaded parameters.

---

### Performance Indicators

| KPI | Definition |
| --- | --- |
| Schedule attainment | Quantity produced as a percentage of planned quantity in a period |
| On-time start / on-time finish | Fraction of orders starting or finishing within tolerance of plan |
| On-time delivery (OTD) | Fraction of orders delivered by due date |
| Changeover time | Actual vs. planned setup duration |
| Schedule stability | Number of changes to the frozen window per period |
| WIP | Work in process at a point in time |
| Lead time | Order release to completion |
| Capacity utilization | Productive time as a share of available time |

$$\text{Schedule attainment} = \frac{N_{actual}}{N_{planned}} \times 100\%$$

**Example**

A line planned 48,000 units and produced 45,600, so attainment is $45600 / 48000 = 0.95$, or 95%.

---

### Security and Integrity

- Limit which services may write to the PLC queue and interface tags, and use dedicated service accounts.
- Prefer outbound-initiated connections and an intermediate broker or gateway instead of exposing PLCs to enterprise networks.
- Use authenticated, encrypted transport (for example OPC UA Sign and Encrypt, TLS for MQTT or HTTPS).
- Log every dispatch, recall, change, and abort with the originating identity and a UTC timestamp.
- Version the interface definition and test changes before deployment, because a layout change can silently misalign order fields.
- Flag manual (operator-entered) orders so that data produced without a scheduled order is reconciled rather than lost.

---

### Testing and Commissioning

| Test | Method | Expected result |
| --- | --- | --- |
| Nominal order | Release, schedule, dispatch, run, confirm | Quantities and times match in PLC, MES, and ERP |
| Duplicate dispatch | Re-send the same entry | Queue shows one entry; result code indicates duplicate |
| Queue full | Push more entries than slots | Rejection with a "queue full" reason; no overwrite |
| Recall before start | Recall a queued entry | Entry removed and acknowledged |
| Abort during run | Abort the running order | Safe stop; partial counts reported |
| Quantity change | Reduce target below produced quantity | PLC rejects or closes the order per defined rule |
| Communication loss | Disconnect MES mid-order | PLC finishes the current order and holds; events buffered |
| Controller restart | Power-cycle the PLC | Queue and counters behave per the retentive design |
| DST transition | Run across a clock change in a test environment | Shift totals remain correct (UTC handling) |
| Stale schedule version | Send an older version | Update rejected |
| Rush order | Insert a high-priority order | Unfrozen sequence changes; frozen entries untouched |

Use simulation of the upper layers and PLC simulators for early testing, and confirm critical timing and write behavior on real hardware.

---

### Common Pitfalls

- Treating the ERP due date as machine-ready: ERP dates ignore setups, shift calendars, and real performance.
- Scheduling at 100% of nominal capacity, which leaves no buffer for variability.
- Using ideal cycle times instead of effective rates when estimating durations.
- Ignoring sequence-dependent changeovers on high-mix lines.
- Letting the PLC resequence orders on its own, which conflicts with MES material staging.
- Single-scan pulse handshakes that lose dispatch or acknowledge messages.
- Resetting counters per order, which loses counts if a reset coincides with a read.
- No frozen window, so frequent reschedules confuse operators and material handlers.
- Stale master data (routings, setup matrix, calendars) that makes schedules unrealistic.
- Missing time zone and DST handling in shift and day boundaries.
- No handling of manual orders and no reconciliation of their data.

---

### Troubleshooting Guide

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Order never starts on the PLC | Stale or missing sequence, machine not idle, recipe missing, queue entry rejected | Read the reason code, queue state, and machine state |
| Wrong order runs next | MES `Seq` values duplicated or not updated; recall not completed | Inspect queue contents and `Seq` ordering |
| Schedule always optimistic | Standard times too low, availability not modeled | Compare planned and actual durations; update routings |
| Frequent late orders | Overloaded bottleneck, long changeovers, frozen window too short | Analyze utilization and changeover history |
| Confirmed quantity differs from machine count | Counter reset, missed events, manual adjustment, duplicate posting | Compare free-running counters, event sequence numbers, and ERP documents |
| Orders dispatched to the wrong line | Work center mapping error | Audit the work center to equipment mapping |
| Orders stuck in "PUSHED" | Missing acknowledgment, PLC queue full, communication fault | Check heartbeat, `PushAck` and `PushResult`, network status |
| Wrong shift attribution | Time zone or clock mismatch | Verify UTC timestamps and controller time synchronization |

---

### Best Practices Checklist

- Keep scheduling logic in the APS/MES. Keep the PLC interface small, versioned, and validated.
- Use finite-capacity scheduling and model setups, calendars, and maintenance explicitly.
- Schedule with effective rates and expected availability, and leave capacity buffer, especially on the bottleneck.
- Dispatch a short queue ahead of the machine and define a frozen window.
- Use request/acknowledge handshakes and unique, idempotent messages.
- Expose free-running counters and compute per-order deltas upstream.
- Version schedules and reject stale updates.
- Choose dispatch rules deliberately against the primary objective (on-time delivery, flow time, or throughput).
- Close the loop: feed actual times, yields, and downtime back into master data.
- Use UTC timestamps and synchronized clocks.
- Define behavior for communication loss, controller restart, and manual operation before commissioning.
- Monitor schedule attainment, queue depth, changeover time, and reconciliation variance.

---

**Conclusion**

Production orders carry the business intent (what to make, how much, by when), and scheduling turns that intent into a feasible plan against real resources, calendars, and changeovers. The ERP owns order creation and status, the APS or MES owns detailed sequencing and dispatching, and the PLC executes a validated slice of each order and reports back precise actuals. Reliable systems combine realistic master data, finite-capacity logic, frozen windows, and a handshake-protected PLC interface with idempotent messaging and clean feedback of counts, times, and events. Behavior varies by ERP, MES, and controller platform, so verify statuses, message formats, and PLC data-handling semantics against your specific products and versions.

**Related Topics**

- ISA-95 (IEC 62264) production schedule and performance object models
- B2MML message structures for schedules and performance
- ISA-88 recipe management and batch scheduling
- Advanced Planning and Scheduling (APS) and constraint-based optimization
- MRP/MRP II, lot-sizing techniques, and time fences
- Theory of Constraints and drum-buffer-rope scheduling
- Kanban and pull-based production control
- Changeover reduction (SMED) and setup matrix modeling
- PackML state model and mode management
- OEE calculation and downtime reason-code design
- Traceability, genealogy, and lot/serial tracking
- Shift calendars, time synchronization, and DST handling
- ERP-specific order interfaces (production order BAPIs, OData APIs, IDocs)
- Digital twins and simulation-based scheduling