## Order Splitting, Lap Phasing, and Overlapping Operations


Order splitting, lap phasing, and overlapping operations are three related lead-time compression techniques used in Production Activity Control (PAC) and shop floor scheduling. Each addresses the same underlying problem: in a conventional job-shop routing, an entire lot must finish one operation before any unit can begin the next, so a lot of $Q$ units spends most of its manufacturing lead time waiting rather than being processed. These techniques allow work on the same order to proceed in parallel across operations or across machines, reducing elapsed time (the calendar time from start to finish) without necessarily reducing the total work content (the sum of processing hours).

- **Order splitting** divides a single shop order's quantity into two or more sub-lots that are processed simultaneously on parallel resources, or processed sequentially in smaller batches.
- **Overlapping operations** allows a successor operation to begin before its predecessor has finished the entire lot, by passing partial quantities forward.
- **Lap phasing** is the scheduling and control mechanism that determines the offset (lap) between the start of a predecessor operation and the start of its successor, and how quantities are phased forward between them. Terminology varies across textbooks and ERP products; in many sources "lap phasing" and "overlapping" are used interchangeably, while in others lap phasing refers specifically to the formal computation of the lap offset within backward/forward scheduling [terminology varies by source and ERP product].

These techniques are closely related to, but distinct from, **transfer batches** (also called move batches or process batches), where the quantity moved between operations differs from the quantity processed at each operation.

---

### Purpose and Business Value

**Key Points**

- **Lead-time compression:** Lowers manufacturing lead time, improving customer responsiveness and reducing planned lead-time offsets used by MRP.
- **WIP reduction:** Smaller transfer batches reduce the quantity of material sitting in queue, lowering inventory holding cost (see Little's Law: $WIP = TH \times CT$).
- **Expediting capability:** Enables rush orders to be completed faster without changing total work content.
- **Load balancing:** Splitting across parallel machines uses otherwise idle capacity and relieves bottlenecks.
- **Earlier feedback:** Passing partial quantities forward exposes downstream quality or fit problems earlier.
- **Improved due-date performance:** Shorter, more predictable flow times reduce due-date variance.
- **Trade-offs:** These techniques increase material handling, setup count, scheduling complexity, and data-collection burden, and may raise unit cost through additional setups.

---

### Conceptual Foundation: Why Lots Wait

In a traditional serial routing with lot size $Q$, operations $1 \ldots n$, setup time $S_k$, per-unit run time $r_k$, queue time $W_k$, and move time $M_k$, the elapsed time is:

$$T_{serial} = \sum_{k=1}^{n} \left( W_k + S_k + Q \cdot r_k + M_k \right)$$

Every unit in the lot must wait for the slowest unit's predecessor operation to finish the entire lot. For a lot of 100 units where each unit needs 3 minutes at each of three operations, the last operation cannot start until 100 units have finished the second operation, even though the first unit was ready much earlier.

```mermaid
gantt
    title Serial (Non-Overlapped) Processing of a 100-Unit Lot
    dateFormat  HH:mm
    axisFormat  %H:%M
    section Op 10
    Run 100 units (300 min) :a1, 00:00, 300m
    section Op 20
    Run 100 units (300 min) :a2, after a1, 300m
    section Op 30
    Run 100 units (300 min) :a3, after a2, 300m
```

Total elapsed processing time: 900 minutes (setup, queue, and move time excluded for clarity).

---

### Techniques Overview

| Technique | What Changes | Setups | Resource Use | Typical Benefit |
| --- | --- | --- | --- | --- |
| Order splitting (parallel) | Lot divided across parallel machines | One per machine | Multiple machines simultaneously | Shorter elapsed time at one operation |
| Order splitting (sequential sub-lots) | Lot divided into smaller batches processed one after another | One per sub-lot (or shared) | Same machine, sequential | Enables partial release downstream |
| Overlapping (transfer batches) | Partial quantity moves to next operation before predecessor completes | Unchanged per operation | Successor starts earlier | Shorter total flow time |
| Lap phasing | Formal scheduling offset between operations | Unchanged | Coordinated timing | Predictable overlap windows |
| Operations splitting (multi-operator) | Same operation performed by several operators on the same order | Depends on tooling | More labor, same machine or cell | Shorter operation duration |

```mermaid
flowchart TD
    A[Lead-Time Compression Need] --> B{Where is the delay?}
    B -- Single long operation at bottleneck --> C[Order Splitting Across Parallel Resources]
    B -- Lot waits for full predecessor completion --> D[Overlapping Operations / Transfer Batches]
    B -- Timing offsets unclear across operations --> E[Lap Phasing Schedule]
    C --> F[Evaluate Extra Setup Cost and Capacity]
    D --> G[Evaluate Handling and Move Cost]
    E --> H[Compute Lap Offsets Using Rate Relationship]
    F --> I[Adjust Schedule and Release Sub-Orders]
    G --> I
    H --> I
    I --> J[Execute and Report Partial Completions]
```

---

### Order Splitting

#### Definition and Variants

Order splitting divides an order of quantity $Q$ into sub-lots $q_1, q_2, \ldots, q_m$ where $\sum q_i = Q$.

| Variant | Description | Typical Use |
| --- | --- | --- |
| Parallel split at one operation | Sub-lots run simultaneously on different machines/work centers | Bottleneck relief, rush jobs |
| Full-routing split | Entire order becomes multiple independent child orders | Large orders, multi-site production |
| Sequential split | Sub-lots run in series so early sub-lots proceed downstream | Enables overlapping |
| Split by destination | Sub-lots earmarked for different customers or locations | Multi-customer orders |
| Quality-driven split | Suspect units separated from good units | Nonconformance handling |

#### Elapsed Time with Parallel Splitting

For an operation with setup time $S$ and per-unit run time $r$, splitting quantity $Q$ equally across $m$ identical parallel machines (each requiring its own setup):

$$T_{op}(m) = S + \frac{Q \cdot r}{m}$$

(assuming each machine is available at the same time and setups run concurrently, one per machine)

Total resource hours consumed across all machines:

$$H_{total}(m) = m \cdot S + Q \cdot r$$

**Example**

An operation has setup $S = 1.5$ h, per-unit run time $r = 0.05$ h, and lot size $Q = 400$ units.

$$T_{op}(1) = 1.5 + 400 \times 0.05 = 21.5 \text{ h}$$



$$T_{op}(2) = 1.5 + \frac{400 \times 0.05}{2} = 1.5 + 10 = 11.5 \text{ h}$$



$$T_{op}(4) = 1.5 + \frac{400 \times 0.05}{4} = 1.5 + 5 = 6.5 \text{ h}$$



$$H_{total}(1) = 1.5 + 20 = 21.5 \text{ h}; \quad H_{total}(2) = 3 + 20 = 23 \text{ h}; \quad H_{total}(4) = 6 + 20 = 26 \text{ h}$$

**Output**

| Machines ($m$) | Elapsed Time (h) | Total Machine Hours (h) | Elapsed Reduction vs. $m=1$ | Extra Hours Consumed |
| --- | --- | --- | --- | --- |
| 1 | 21.5 | 21.5 | 0% | 0 |
| 2 | 11.5 | 23.0 | 46.5% | +1.5 |
| 4 | 6.5 | 26.0 | 69.8% | +4.5 |

Splitting reduces elapsed time with diminishing returns, while total resource hours rise linearly with each additional setup.

#### Economic Trade-Off

The incremental cost of splitting into $m$ machines, relative to one machine, is:

$$\Delta C(m) = (m-1) \cdot \left( S \cdot R_{setup} \right) + \text{handling and coordination cost}$$

The benefit is the value of reduced lead time (lower WIP carrying cost, avoided late-delivery penalty, or earned rush premium). Splitting is justified when:

$$\Delta C(m) < \text{Value of time saved}$$

The value of time saved depends on the environment and is often estimated rather than measured [Inference; value of lead-time reduction is context-specific].

#### Selecting the Number of Splits

With a finite number of available machines $m_{max}$, and a required completion time $T_{req}$ for the operation:

$$m_{min} = \left\lceil \frac{Q \cdot r}{T_{req} - S} \right\rceil \quad \text{(for } T_{req} > S \text{)}$$

**Example**

Same operation ($S = 1.5$ h, $r = 0.05$ h, $Q = 400$). The operation must finish within 8 hours.

$$m_{min} = \left\lceil \frac{400 \times 0.05}{8 - 1.5} \right\rceil = \left\lceil \frac{20}{6.5} \right\rceil = \lceil 3.08 \rceil = 4 \text{ machines}$$

Check: $T_{op}(4) = 6.5$ h $\le 8$ h. With 3 machines, $T_{op}(3) = 1.5 + 20/3 = 8.17$ h, which exceeds 8 h, so four are required.

#### Uneven Splits and Machine Rates

When machines have different run rates $r_i$ (hours per unit), assign quantities $q_i$ so all machines finish simultaneously. The balancing condition, ignoring differing setups, is:

$$q_i \cdot r_i = T_{run} \quad \Rightarrow \quad q_i = \frac{T_{run}}{r_i}, \qquad T_{run} = \frac{Q}{\sum_{i=1}^{m} \frac{1}{r_i}}$$

**Example**

A lot of 300 units is split across two machines. Machine A runs at $r_A = 0.04$ h/unit; Machine B runs at $r_B = 0.06$ h/unit.

$$\sum \frac{1}{r_i} = \frac{1}{0.04} + \frac{1}{0.06} = 25 + 16.67 = 41.67 \text{ units/h}$$



$$T_{run} = \frac{300}{41.67} = 7.2 \text{ h}$$



$$q_A = \frac{7.2}{0.04} = 180 \text{ units}, \qquad q_B = \frac{7.2}{0.06} = 120 \text{ units}$$

**Output**

| Machine | Rate (h/unit) | Assigned Qty | Run Time (h) |
| --- | --- | --- | --- |
| A | 0.04 | 180 | 7.2 |
| B | 0.06 | 120 | 7.2 |

Both machines finish simultaneously, minimizing elapsed time.

---

### Overlapping Operations

#### Concept

Overlapping allows operation $k+1$ to start once a **transfer batch** of size $t$ has been completed at operation $k$, rather than waiting for the full process lot $Q$. Units flow forward in batches of size $t$, where $1 \le t \le Q$. When $t = Q$ there is no overlap (serial); when $t = 1$ the flow is continuous unit-by-unit (one-piece flow).

```mermaid
gantt
    title Overlapped Processing with Transfer Batch of 25 Units (Q=100, 3 min/unit at each op)
    dateFormat  HH:mm
    axisFormat  %H:%M
    section Op 10
    Run 100 units (300 min) :b1, 00:00, 300m
    section Op 20
    Starts after first 25 (75 min), runs 300 min :b2, 01:15, 300m
    section Op 30
    Starts after Op 20 has 25 units (75 more min), runs 300 min :b3, 02:30, 300m
```

Total elapsed processing time drops from 900 minutes (serial) to 2:30 offset + 5:00 = 450 minutes.

#### Equal-Rate Overlap

When all operations have the same per-unit run time $r$, and transfer batch size is $t$, the elapsed time for $n$ operations is:

$$T_{overlap} = Q \cdot r + (n - 1) \cdot t \cdot r$$

The serial time is $T_{serial} = n \cdot Q \cdot r$. The saving is:

$$\Delta T = T_{serial} - T_{overlap} = (n-1) \cdot (Q - t) \cdot r$$

**Example**

$Q = 100$, $r = 3$ min/unit, $n = 3$ operations, transfer batch $t = 25$.

$$T_{serial} = 3 \times 100 \times 3 = 900 \text{ min}$$



$$T_{overlap} = 100 \times 3 + (3-1) \times 25 \times 3 = 300 + 150 = 450 \text{ min}$$



$$\Delta T = 2 \times (100 - 25) \times 3 = 450 \text{ min} \; (50\% \text{ reduction})$$

**Output**

| Transfer Batch $t$ | Elapsed Time (min) | Reduction vs. Serial |
| --- | --- | --- |
| 100 (serial) | 900 | 0% |
| 50 | 600 | 33.3% |
| 25 | 450 | 50.0% |
| 10 | 360 | 60.0% |
| 1 | 306 | 66.0% |

#### Unequal Rates: Lap Offset Between Two Operations

When predecessor and successor have different per-unit run times, the offset (lap) required so that the successor never starves depends on which operation is faster. Let $r_A$ be the predecessor's per-unit time, $r_B$ the successor's, $Q$ the lot size, and $t$ the transfer batch.

**Case 1: Successor is slower or equal ($r_B \ge r_A$).** The successor is the constraint; it can start once the first transfer batch is ready and will never catch up to the predecessor:

$$\text{Lap} = t \cdot r_A$$



$$T_{finish,B} = t \cdot r_A + Q \cdot r_B$$

**Case 2: Successor is faster ($r_B < r_A$).** The successor could catch up and starve if started too early. To guarantee continuous running of the successor once started, it must not be allowed to consume units faster than they arrive, so its start is delayed such that it finishes its last batch just after the predecessor finishes its last batch:

$$\text{Lap} = Q \cdot r_A - (Q - t) \cdot r_B$$



$$T_{finish,B} = Q \cdot r_A + t \cdot r_B$$

**Example (Case 1)**

$Q = 200$, $t = 40$, $r_A = 0.02$ h/unit, $r_B = 0.03$ h/unit (successor slower).

$$\text{Lap} = 40 \times 0.02 = 0.8 \text{ h}$$



$$T_{finish,B} = 0.8 + 200 \times 0.03 = 6.8 \text{ h}$$

Compare to serial: $200 \times 0.02 + 200 \times 0.03 = 4 + 6 = 10$ h. Saving: 3.2 h (32%).

**Example (Case 2)**

$Q = 200$, $t = 40$, $r_A = 0.03$ h/unit, $r_B = 0.02$ h/unit (successor faster).

$$\text{Lap} = 200 \times 0.03 - (200 - 40) \times 0.02 = 6.0 - 3.2 = 2.8 \text{ h}$$



$$T_{finish,B} = 200 \times 0.03 + 40 \times 0.02 = 6.0 + 0.8 = 6.8 \text{ h}$$

Compare to serial: $6 + 4 = 10$ h. Saving: 3.2 h (32%).

**Output**

| Case | $r_A$ | $r_B$ | Lap (h) | Finish of Successor (h) | Serial (h) | Saving |
| --- | --- | --- | --- | --- | --- | --- |
| 1: Successor slower | 0.02 | 0.03 | 0.8 | 6.8 | 10.0 | 32% |
| 2: Successor faster | 0.03 | 0.02 | 2.8 | 6.8 | 10.0 | 32% |

**Key Points**

- When the successor is faster, starting it "as soon as the first batch arrives" causes it to idle waiting for further batches; the lap must be lengthened so it runs continuously once started, or accept idle time and start early.
- The formulas assume no setup time between batches, no queue interference from other orders, and continuous resource availability. Real shops rarely satisfy all of these; overlap times should be treated as best-case estimates [Inference].
- Setup and teardown times are generally not overlapped in the equations above; if the successor's setup can be done while the predecessor is still running, the setup may be absorbed within the lap.

#### Overlap with Setup Times

If the successor's setup $S_B$ can be completed during the predecessor's run, the successor's operation can start (in terms of run) at:

$$t_{start,B} = \max\left( t \cdot r_A, \; S_B \right) \quad \text{(relative to start of run at A)}$$

when the setup is performed concurrently, and at $t \cdot r_A + S_B$ if the setup must be done after the first batch arrives.

**Example**

Successor setup $S_B = 1.2$ h; first batch is ready at $t \cdot r_A = 0.8$ h.

- Setup started at time 0 (concurrent): run starts at $\max(0.8, 1.2) = 1.2$ h.
- Setup started when first batch arrives: run starts at $0.8 + 1.2 = 2.0$ h.

Pre-staging the setup saves 0.8 h of elapsed time.

---

### Lap Phasing

#### Definition

Lap phasing (lap-phasing schedule) is the systematic assignment of start and finish times to each operation in a routing when operations overlap. It establishes:

1. The lap (offset) between successive operation starts.
2. The transfer batch size and move frequency.
3. The resulting start/finish timestamps for each operation, used by dispatching, capacity planning, and PAC.

In routing data, overlap is typically expressed using one or more of the following parameters (names vary by product):

| Parameter | Meaning |
| --- | --- |
| Overlap percentage | Percent of the predecessor's quantity that must be complete before the successor may start |
| Overlap quantity (transfer batch) | Fixed number of units to be completed before forwarding |
| Minimum send-ahead quantity | Smallest quantity permitted to move on |
| Standard lap time | Fixed time offset between operation starts |
| Splitting indicator / number of splits | Instructs the scheduler to divide the order across parallel resources |

Because these parameters differ by ERP product, the specific fields and their semantics must be confirmed in the target system's documentation [behavior varies by ERP product and version].

#### Multi-Operation Lap Phasing Schedule

For a routing with $n$ operations, run times per unit $r_1, \ldots, r_n$, and a common transfer batch $t$, the start time of operation $k$ (run portion) relative to the start of operation 1 is built recursively using the pairwise lap between adjacent operations:

$$Start_1 = 0$$



$$Start_{k+1} = Start_k + \text{Lap}_{k,k+1}$$

with

$$\text{Lap}_{k,k+1} = \begin{cases} t \cdot r_k & \text{if } r_{k+1} \ge r_k \\ Q \cdot r_k - (Q - t) \cdot r_{k+1} & \text{if } r_{k+1} < r_k \end{cases}$$

The finish time of operation $k$ is:

$$Finish_k = Start_k + Q \cdot r_k$$

**Example**

Routing with $Q = 120$ units, transfer batch $t = 20$, and three operations:

| Operation | $r_k$ (min/unit) |
| --- | --- |
| 10 | 2.0 |
| 20 | 3.0 |
| 30 | 1.5 |

Lap between Op 10 and Op 20 ($r_{20} = 3.0 \ge r_{10} = 2.0$):

$$\text{Lap}_{10,20} = 20 \times 2.0 = 40 \text{ min}$$

Lap between Op 20 and Op 30 ($r_{30} = 1.5 < r_{20} = 3.0$):

$$\text{Lap}_{20,30} = 120 \times 3.0 - (120 - 20) \times 1.5 = 360 - 150 = 210 \text{ min}$$

Start and finish times:

$$Start_{10} = 0, \quad Finish_{10} = 120 \times 2.0 = 240$$



$$Start_{20} = 0 + 40 = 40, \quad Finish_{20} = 40 + 120 \times 3.0 = 400$$



$$Start_{30} = 40 + 210 = 250, \quad Finish_{30} = 250 + 120 \times 1.5 = 430$$

**Output**

| Operation | Start (min) | Finish (min) | Duration (min) |
| --- | --- | --- | --- |
| 10 | 0 | 240 | 240 |
| 20 | 40 | 400 | 360 |
| 30 | 250 | 430 | 180 |

Serial elapsed time would be $240 + 360 + 180 = 780$ min; the lap-phased schedule finishes at 430 min, a reduction of 350 min (about 45%). Note that Op 30 finishes only $t \cdot r_{30} = 30$ min after Op 20 finishes (400 → 430), consistent with the fast-successor formula.

```mermaid
gantt
    title Lap-Phased Schedule (minutes from start)
    dateFormat  X
    axisFormat  %s
    section Op 10 (2.0 min/unit)
    Run 240 min :c1, 0, 240
    section Op 20 (3.0 min/unit)
    Run 360 min :c2, 40, 400
    section Op 30 (1.5 min/unit)
    Run 180 min :c3, 250, 430
```

---

### Combining Splitting and Overlapping

Splitting and overlapping can be combined: an order is split into parallel sub-lots at a bottleneck operation, while sub-lots are overlapped downstream.

```mermaid
flowchart LR
    S[Order Qty 400 Released] --> O10[Op 10 - Cut]
    O10 --> SPLIT{Split at Op 20}
    SPLIT -->|200 units| O20A[Op 20 - Machine A]
    SPLIT -->|200 units| O20B[Op 20 - Machine B]
    O20A -->|Transfer batches of 50| O30[Op 30 - Assemble]
    O20B -->|Transfer batches of 50| O30
    O30 --> R[Receipt to Stock]
```

**Key Points**

- The bottleneck operation is split to raise its effective rate; downstream operations then receive units from two sources.
- Downstream start can be triggered by the first transfer batch from either machine, further compressing lead time.
- Sub-lot identity (lot/serial) must be preserved or deliberately merged at the joining operation, depending on traceability requirements.

**Example**

An order of 400 units passes Op 10 (0.02 h/unit), Op 20 (0.10 h/unit, setup 1.0 h), Op 30 (0.03 h/unit). Compare unsplit versus split at Op 20 across two identical machines (ignoring queue and move times, transfer batch 50 into Op 30).

*Unsplit, overlapped (Op 20 is the bottleneck, slower than both neighbors):*

$$T_{op20} = 1.0 + 400 \times 0.10 = 41.0 \text{ h}$$

Op 20 starts after the first transfer batch from Op 10: $50 \times 0.02 = 1.0$ h. Op 30 then completes its last batch $50 \times 0.03 = 1.5$ h after Op 20 finishes.

$$T_{total} = 1.0 + 41.0 + 1.5 = 43.5 \text{ h} \quad \text{(approximate, setup assumed after first batch arrives)}$$

*Split at Op 20 across two machines (200 units each, setup 1.0 h each, in parallel):*

$$T_{op20} = 1.0 + 200 \times 0.10 = 21.0 \text{ h}$$



$$T_{total} \approx 1.0 + 21.0 + 1.5 = 23.5 \text{ h}$$

**Output**

| Scenario | Op 20 Duration (h) | Approx. Total (h) | Machine Hours at Op 20 |
| --- | --- | --- | --- |
| Overlap only | 41.0 | 43.5 | 41.0 |
| Overlap + split (2 machines) | 21.0 | 23.5 | 42.0 |

The split roughly halves elapsed time at the cost of one additional setup hour. These figures are simplified estimates that assume idle machines, no queue delays, and Op 30 not being capacity-constrained by the two-source arrival pattern [Inference].

---

### Effect on MRP Lead-Time Offsets and Scheduling

MRP uses planned lead times to offset planned order releases from due dates. Overlapping and splitting change the lead time actually required.

| Lead-Time Element | Effect of Overlap / Split |
| --- | --- |
| Queue time | Unchanged per operation, but may increase if more sub-lots compete for the same work centers |
| Setup time | Increases with splits (one setup per resource) |
| Run time (elapsed) | Decreases with splitting; run work content unchanged |
| Move time | Frequency of moves increases with smaller transfer batches |
| Wait time | Reduced, since successors need not wait for the full lot |
| Total manufacturing lead time | Typically decreases; planners may shorten the routing lead time or use a reduced-lead-time flag [behavior varies by ERP product] |

#### Scheduling Direction

- **Backward scheduling** from the due date uses lap offsets to compute latest start times for each operation; overlapped operations may share the same calendar window.
- **Forward scheduling** from the release date computes earliest finish, respecting lap offsets.
- **Finite capacity scheduling** must check that overlapped operations do not require the same resource simultaneously, and that split sub-lots have available parallel resources.

$$LT_{routing,overlap} = Finish_n - Start_1 + \text{queue and move allowances}$$

**Key Points**

- Systems that schedule overlapped operations but load capacity on a per-operation basis (using total operation hours) may misstate short-term load if they do not spread hours across the actual overlapped window [behavior varies by system].
- Capacity requirements planning (CRP) buckets should reflect the overlap so that load appears in the correct periods.

---

### Data Model and Configuration

#### Routing Parameters

```mermaid
erDiagram
    ROUTING ||--|{ ROUTING_OPERATION : contains
    ROUTING_OPERATION ||--o| OVERLAP_RULE : defines
    ROUTING_OPERATION ||--o| SPLIT_RULE : defines
    SHOP_ORDER ||--|{ ORDER_OPERATION : contains
    ORDER_OPERATION ||--o{ SUB_LOT : splits_into
    SUB_LOT ||--o{ TRANSFER_BATCH : moves_as
    ROUTING_OPERATION {
        int routing_id FK
        int operation_seq PK
        varchar work_center
        decimal setup_hours
        decimal run_hours_per_unit
    }
    OVERLAP_RULE {
        int routing_id FK
        int operation_seq FK
        decimal overlap_pct
        decimal transfer_batch_qty
        decimal min_send_ahead_qty
        decimal standard_lap_hours
    }
    SPLIT_RULE {
        int routing_id FK
        int operation_seq FK
        int max_splits
        decimal min_split_qty
        varchar split_basis
    }
    SUB_LOT {
        bigint sub_lot_id PK
        int shop_order_id FK
        int operation_seq FK
        varchar work_center
        decimal qty_planned
        decimal qty_completed
        varchar status
    }
    TRANSFER_BATCH {
        bigint batch_id PK
        bigint sub_lot_id FK
        decimal qty
        timestamp released_ts
        timestamp received_ts
    }
```

**Example**

```sql
CREATE TABLE overlap_rule (
    routing_id           INT           NOT NULL,
    operation_seq        INT           NOT NULL,
    overlap_pct          NUMERIC(5,2)  CHECK (overlap_pct BETWEEN 0 AND 100),
    transfer_batch_qty   NUMERIC(14,4) CHECK (transfer_batch_qty > 0),
    min_send_ahead_qty   NUMERIC(14,4) CHECK (min_send_ahead_qty >= 0),
    standard_lap_hours   NUMERIC(8,4)  CHECK (standard_lap_hours >= 0),
    PRIMARY KEY (routing_id, operation_seq),
    FOREIGN KEY (routing_id, operation_seq)
        REFERENCES routing_operation (routing_id, operation_seq)
);

CREATE TABLE split_rule (
    routing_id      INT          NOT NULL,
    operation_seq   INT          NOT NULL,
    max_splits      INT          NOT NULL CHECK (max_splits >= 1),
    min_split_qty   NUMERIC(14,4) NOT NULL CHECK (min_split_qty > 0),
    split_basis     VARCHAR(15)  NOT NULL DEFAULT 'EQUAL'
        CHECK (split_basis IN ('EQUAL','RATE_BALANCED','MANUAL')),
    PRIMARY KEY (routing_id, operation_seq),
    FOREIGN KEY (routing_id, operation_seq)
        REFERENCES routing_operation (routing_id, operation_seq)
);

CREATE TABLE sub_lot (
    sub_lot_id      BIGSERIAL PRIMARY KEY,
    shop_order_id   INT           NOT NULL REFERENCES shop_order(shop_order_id),
    operation_seq   INT           NOT NULL,
    work_center     VARCHAR(20)   NOT NULL,
    qty_planned     NUMERIC(14,4) NOT NULL CHECK (qty_planned > 0),
    qty_completed   NUMERIC(14,4) NOT NULL DEFAULT 0 CHECK (qty_completed >= 0),
    status          VARCHAR(12)   NOT NULL DEFAULT 'PLANNED'
        CHECK (status IN ('PLANNED','QUEUED','SETUP','RUN','COMPLETE','CANCELLED')),
    CONSTRAINT chk_sub_lot_qty CHECK (qty_completed <= qty_planned)
);

CREATE TABLE transfer_batch (
    batch_id       BIGSERIAL PRIMARY KEY,
    sub_lot_id     BIGINT        NOT NULL REFERENCES sub_lot(sub_lot_id),
    qty            NUMERIC(14,4) NOT NULL CHECK (qty > 0),
    released_ts    TIMESTAMPTZ   NOT NULL DEFAULT now(),
    received_ts    TIMESTAMPTZ
);
```

#### Split Quantity Calculation

**Example**

```python
import math

def split_quantities(total_qty, rates, min_split_qty=1):
    """
    Rate-balanced order split so all machines finish simultaneously.
    rates: list of run hours per unit for each candidate machine.
    Returns integer quantities that sum to total_qty.
    """
    speeds = [1.0 / r for r in rates]
    total_speed = sum(speeds)
    raw = [total_qty * s / total_speed for s in speeds]

    # Floor, then distribute remainder to machines with largest fractional parts
    qtys = [int(math.floor(x)) for x in raw]
    remainder = total_qty - sum(qtys)
    order = sorted(range(len(raw)), key=lambda i: raw[i] - qtys[i], reverse=True)
    for i in order[:remainder]:
        qtys[i] += 1

    # Drop machines assigned less than the minimum split quantity and rebalance
    if any(q < min_split_qty for q in qtys):
        keep = [i for i, q in enumerate(qtys) if q >= min_split_qty]
        if not keep:
            keep = [max(range(len(rates)), key=lambda i: speeds[i])]
        return split_quantities(total_qty, [rates[i] for i in keep], min_split_qty)

    return qtys

print(split_quantities(300, [0.04, 0.06]))   # -> [180, 120]
```

**Output**

```text
[180, 120]
```

#### Lap Schedule Calculation

**Example**

```python
def lap_schedule(Q, t, run_per_unit):
    """
    Compute start/finish (in the same time unit as run_per_unit) for each operation
    using pairwise lap offsets. Assumes no setup, no queue, resources available.
    """
    starts, finishes = [0.0], [Q * run_per_unit[0]]
    for k in range(len(run_per_unit) - 1):
        rA, rB = run_per_unit[k], run_per_unit[k + 1]
        if rB >= rA:
            lap = t * rA
        else:
            lap = Q * rA - (Q - t) * rB
        start_next = starts[k] + lap
        starts.append(start_next)
        finishes.append(start_next + Q * rB)
    return list(zip(starts, finishes))

schedule = lap_schedule(Q=120, t=20, run_per_unit=[2.0, 3.0, 1.5])
for i, (s, f) in enumerate(schedule, start=1):
    print(f"Op {i*10}: start={s:.0f} finish={f:.0f}")
```

**Output**

```text
Op 10: start=0 finish=240
Op 20: start=40 finish=400
Op 30: start=250 finish=430
```

---

### Shop Floor Execution and Control

Overlapping and splitting complicate execution because a single order now has multiple simultaneous active states.

#### Required Transaction Capabilities

| Capability | Description |
| --- | --- |
| Partial operation completion | Report quantity completed at operation $k$ before the operation is fully complete |
| Partial move / transfer batch | Move a batch to the next operation queue with a tracked quantity |
| Sub-lot creation and merge | Split an order into sub-lots and later consolidate at a join operation |
| Concurrent operation status | Operation $k$ and $k+1$ both "In Process" for the same order |
| Sub-lot level labor and machine reporting | Time and quantities assigned to the correct sub-lot |
| Partial completion receipts | Optional receipt of finished units into stock before the order fully completes |

#### Operation Status Model with Overlap

```mermaid
stateDiagram-v2
    [*] --> Released
    Released --> InProcess: First transfer batch available
    InProcess --> InProcess: Additional batches received or completed
    InProcess --> WaitingForBatch: Successor consumed all forwarded units
    WaitingForBatch --> InProcess: Next batch arrives
    InProcess --> Complete: Total qty completed and moved
    Complete --> [*]
```

**Key Points**

- The "waiting for batch" state (starvation) is normal in overlapped flow when the successor is faster than the predecessor and should not trigger a shortage alarm.
- Dispatch lists must display the quantity currently available to work on (the accumulated transfer batches), not merely the total order quantity, otherwise operators may be shown work that is not yet physically present.

#### Available-to-Work Quantity

$$Q_{avail,k+1}(\tau) = Q_{moved,k \to k+1}(\tau) - Q_{completed,k+1}(\tau) - Q_{scrap,k+1}(\tau)$$

where $\tau$ is the current time. The dispatch list for operation $k+1$ should be sorted by priority among orders where $Q_{avail}$ is positive.

**Example**

At time $\tau$, Op 10 has moved 60 units into the queue at Op 20; Op 20 has completed 45 units and scrapped 1.

$$Q_{avail,20} = 60 - 45 - 1 = 14 \text{ units}$$

The operator sees 14 units ready to work, not the full lot of 200.

#### Dispatching Considerations

- **Priority rules** (earliest due date, critical ratio, slack per remaining operation) apply at the sub-lot or operation level; overlapped operations can allow tighter due dates to be met without resequencing the entire order.
- **Setup grouping:** Splitting increases the number of setups; sequencing sub-lots of similar items back-to-back may recover some of the lost efficiency.
- **Material staging:** Move frequency rises with smaller transfer batches; containers, carts, or conveyors sized to the transfer batch reduce handling burden.
- **Expediting:** A "hot" order can be split out of a larger lot as a rush sub-lot without disturbing the remainder.

---

### Cost, Inventory, and Traceability Considerations

| Area | Impact | Mitigation |
| --- | --- | --- |
| Setup cost | One setup per split resource increases total setup labor and possibly scrap | Restrict splitting to cases where time value exceeds added cost |
| Handling cost | More frequent, smaller moves | Standardize container sizes; use automated transport |
| Data collection | More transactions per order (sub-lot, batch, partial completions) | Barcode/RFID capture; default transfer batch sizes |
| Cost accumulation | Labor and machine hours must be allocated to sub-lots or aggregated to the parent order | Define whether costs collect at parent order level or sub-lot level |
| Lot/serial traceability | Sub-lots may carry different lot numbers or process histories | Assign child lot IDs linked to the parent; preserve genealogy at merge |
| Quality | Different machines may produce slightly different output; mixing sub-lots may hide machine-specific defects | Record machine/sub-lot on inspection records; hold sub-lots separate until inspected if required |
| WIP valuation | Units are spread across more locations and states | Location-level WIP tracking and periodic reconciliation |
| Partial receipts | Finished goods enter stock before order closure | Rules for costing partial receipts (standard cost or accumulated cost to date) |

**Key Points**

- Where parallel machines differ in condition or tooling, splitting a serialized or tightly toleranced order across them may be restricted by quality or regulatory requirements [requirements vary by industry and product].
- Accumulated cost for partially completed sub-lots should be tracked so that scrap or rework on one sub-lot does not misstate the cost of another.

---

### Integration with Other ERP Modules

| Module | Interaction |
| --- | --- |
| MRP / Planning | Uses lead-time offsets; may be adjusted downward when overlap and splitting are standard practice |
| Capacity Requirements Planning | Must reflect overlapped and split load in the correct time buckets |
| Shop Floor Control / PAC | Creates sub-lots, dispatches partial quantities, tracks concurrent operations |
| Inventory Management | Handles partial receipts and location transfers for transfer batches |
| Cost Accounting | Allocates setup and run costs across sub-lots; values partial output |
| Quality Management | Inspection may occur per sub-lot or per transfer batch |
| Shop Floor Data Collection | Captures partial completion and move transactions |
| Advanced Planning and Scheduling (APS) | Uses finite-capacity logic to optimize split counts and overlap offsets |

---

### Related Lean and Flow Concepts

| Concept | Relationship |
| --- | --- |
| One-piece flow | Limit case of overlapping with transfer batch $t = 1$ |
| Process batch vs. transfer batch | Overlapping separates the quantity processed (process batch) from the quantity moved (transfer batch) |
| Cellular manufacturing | Co-located operations make small transfer batches practical, reducing move time |
| Kanban and CONWIP | Pull-based release limits WIP and often implies small fixed transfer quantities |
| Theory of Constraints | Splitting at the bottleneck and using small transfer batches downstream align with drum-buffer-rope thinking (transfer batches need not equal process batches) |
| SMED (Single-Minute Exchange of Die) | Reducing setup time lowers the penalty for splitting and small batches |

---

### Illustration: Serial vs. Overlapped vs. Split Timelines

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 400" role="img" aria-label="Serial versus overlapped versus split timelines">
<title>Serial vs. Overlapped vs. Split Timelines (svg_diagram)</title>
<rect x="0" y="0" width="820" height="400" fill="#ffffff" stroke="#cccccc" />
<text x="410" y="26" font-family="Arial, sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="#222">Serial vs. Overlapped vs. Split Timelines (svg_diagram)</text>

<text x="20" y="62" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222">A. Serial</text>

<rect x="120" y="45" width="200" height="22" fill="`#fdf3dc`" stroke="`#c48a10`" />

<text x="220" y="61" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#222">Op 10</text>

<rect x="320" y="72" width="200" height="22" fill="`#fdf3dc`" stroke="`#c48a10`" />

<text x="420" y="88" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#222">Op 20</text>

<rect x="520" y="99" width="200" height="22" fill="`#fdf3dc`" stroke="`#c48a10`" />

<text x="620" y="115" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#222">Op 30</text>

<text x="760" y="115" font-family="Arial, sans-serif" font-size="11" fill="#555">T = 600</text>

<text x="20" y="182" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222">B. Overlapped</text>

<rect x="120" y="165" width="200" height="22" fill="`#e8f1fb`" stroke="`#2f6fb5`" />

<text x="220" y="181" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#222">Op 10</text>

<rect x="170" y="192" width="200" height="22" fill="`#e8f1fb`" stroke="`#2f6fb5`" />

<text x="270" y="208" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#222">Op 20</text>

<rect x="220" y="219" width="200" height="22" fill="`#e8f1fb`" stroke="`#2f6fb5`" />

<text x="320" y="235" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#222">Op 30</text>

<text x="460" y="235" font-family="Arial, sans-serif" font-size="11" fill="#555">T = 300 (lap = transfer batch time)</text>

<text x="20" y="302" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222">C. Split + Overlap</text>

<rect x="120" y="285" width="100" height="22" fill="`#e6f5e9`" stroke="`#2e8b45`" />

<text x="170" y="301" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#222">Op 10</text>

<rect x="145" y="312" width="100" height="22" fill="`#e6f5e9`" stroke="`#2e8b45`" />

<text x="195" y="328" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#222">Op 20 M-A</text>

<rect x="145" y="339" width="100" height="22" fill="`#e6f5e9`" stroke="`#2e8b45`" />

<text x="195" y="355" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#222">Op 20 M-B</text>

<rect x="170" y="366" width="100" height="22" fill="`#e6f5e9`" stroke="`#2e8b45`" />

<text x="220" y="382" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#222">Op 30</text>

<text x="310" y="382" font-family="Arial, sans-serif" font-size="11" fill="#555">Shortest elapsed time, most setups and handling</text>

</svg>

---

### Design Considerations and Best Practices

**Key Points**

- **Apply selectively:** Use splitting and overlapping on orders or operations where the lead-time benefit clearly outweighs the added setup, handling, and complexity; bottleneck operations and rush orders are the usual candidates.
- **Define transfer batch sizes deliberately:** Base them on container size, move economics, and the ratio of setup time to run time; avoid arbitrary defaults.
- **Keep the lap consistent with actual rates:** Validate routing run times regularly, since incorrect standards produce laps that starve or flood downstream operations.
- **Account for setup absorption:** Schedule successor setups during the lap where feasible to avoid adding setup time to the critical path.
- **Ensure resource availability:** Overlap assumes the successor work center is idle when the first batch arrives; check load and dispatch conflicts (finite scheduling).
- **Limit splits to a practical count:** Diminishing time returns plus linear setup cost imply an optimal small number of splits.
- **Keep sub-lot integrity:** Preserve lot and serial identity across splits and merges; document merge rules.
- **Reflect overlap in lead times:** Update MRP planned lead times and CRP load profiles to avoid overstating lead time and misplacing capacity load.
- **Provide accurate dispatch information:** Show operators the available-to-work quantity rather than the full order quantity.
- **Report partial completions promptly:** Timely partial-quantity reporting prevents WIP location errors and stale order status.
- **Protect quality:** Inspect at appropriate points (first-piece, per sub-lot) since overlapping forwards suspect units earlier; define hold rules if defects appear.
- **Measure results:** Track actual lead time, WIP, setup count, and handling effort before and after adoption to validate the benefit [effects are environment-specific].
- **Keep configuration synchronized:** Overlap and split parameters must be consistent across routing, scheduling, capacity planning, and shop floor execution modules.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Splitting without considering setup cost | Higher total cost, negligible net benefit | Compare $\Delta C(m)$ with the value of time saved |
| Assuming overlap saves time when the successor is the bottleneck and already busy | No actual gain; queue delays remain | Check successor availability and load |
| Ignoring the faster-successor case | Successor starves and sits idle after starting too early | Use the correct lap formula or accept idle time knowingly |
| Overlap parameters not honored by capacity planning | Load appears in wrong buckets; false overloads | Use overlap-aware CRP or finite scheduling |
| Dispatch list shows full order quantity | Operators start work with no material present | Display available-to-work quantity |
| Transfer batch too small for the move method | Excess handling, transport becomes the constraint | Size batches to container and transport capability |
| Lot/serial identity lost at merge | Traceability gaps | Enforce genealogy links at split and merge operations |
| Mixed machine output merged before inspection | Machine-specific defects hidden | Inspect or hold by sub-lot where required |
| Partial completions not reported | WIP and inventory records lag reality | Point-of-activity scan and reporting |
| Treating theoretical lap times as guaranteed | Schedule slips due to breakdowns, queues, and variability | Use overlap as a planning estimate with buffers [Inference] |

---

### Conclusion

Order splitting, lap phasing, and overlapping operations compress manufacturing lead time by breaking the assumption that an entire lot must finish one operation before the next begins. Splitting spreads an order across parallel resources to shorten a long operation; overlapping forwards partial quantities as transfer batches so successive operations run concurrently; lap phasing provides the scheduling logic that computes the offset between operations, depending on whether the successor runs slower or faster than the predecessor. Each technique trades reduced elapsed time and WIP against higher setup count, more frequent handling, greater scheduling complexity, and heavier shop floor reporting. Effective use requires accurate routing standards, overlap-aware scheduling and capacity planning, dispatch lists that show available-to-work quantities, controlled sub-lot traceability, and prompt partial-completion reporting. Parameter names, terminology (notably "lap phasing"), scheduling algorithms, and configuration options vary by ERP/MES product and version and should be confirmed against the target system's documentation.

---

**Related Topics**

- Dispatch Lists and Operation Sequencing
- Finite Capacity Scheduling and Advanced Planning and Scheduling (APS)
- Capacity Requirements Planning (CRP) and Load Profiles
- Manufacturing Lead-Time Components: Queue, Setup, Run, Wait, and Move
- Transfer Batch Sizing and Process Batch Optimization
- Theory of Constraints and Drum-Buffer-Rope
- Cellular Manufacturing and One-Piece Flow
- Setup Reduction and SMED
- Shop Floor Data Collection and Labor Reporting
- Work in Process Tracking
- Lot and Serial Traceability and Genealogy
- Priority Rules: Earliest Due Date, Critical Ratio, and Slack-Based Dispatching