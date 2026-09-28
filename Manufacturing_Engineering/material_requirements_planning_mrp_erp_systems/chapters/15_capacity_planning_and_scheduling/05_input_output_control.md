## Input Output Control

### Overview

Input/Output Control (I/O Control) is a shop floor capacity management technique used to monitor and regulate the flow of work into and out of a work center, ensuring that planned input rates and planned output rates align with actual measured rates over time. Developed prominently within MRP II methodology (notably by Oliver Wight), I/O Control complements Capacity Requirements Planning (CRP) by providing the feedback mechanism that CRP lacks: while CRP forecasts required capacity, I/O Control measures whether that capacity plan is actually being executed, and diagnoses *why* queues and lead times deviate from plan.

The central insight behind I/O Control is that **queue (backlog) at a work center, not the work center's processing rate alone, is the primary driver of manufacturing lead time**. If input to a work center consistently exceeds output, queue grows, lead time inflates, and due-date performance degrades — even if the work center's throughput rate itself hasn't changed.

### Position in the Planning Hierarchy

```mermaid
flowchart TD
    A[Master Production Schedule MPS] --> B[Material Requirements Planning MRP]
    B --> C[Capacity Requirements Planning CRP]
    C --> D[Planned Input/Output Rates per Work Center]
    D --> E[Input/Output Control - Execution Monitoring]
    E -->|On Plan| F[Continue Execution]
    E -->|Variance Detected| G[Diagnose: Input Source or Output Capacity]
    G --> H[Corrective Action]
    H --> E
```

### Core Concepts

- **Key Points**
  - **Input**: the rate at which work (hours or units) arrives at a work center, driven by upstream operations, order releases, and vendor deliveries
  - **Output**: the rate at which work actually leaves a work center, i.e., the work center's actual completed throughput
  - **Queue**: the backlog of unstarted work waiting at a work center; mathematically, queue is the accumulated difference between cumulative input and cumulative output
  - **Planned vs. Actual**: I/O reports track both planned (from CRP/routing data) and actual (from shop floor transactions) input and output, exposing variances
  - I/O Control does not by itself increase capacity — it is a **monitoring and diagnostic tool** that tells planners when and where intervention is needed

### The Input-Output-Queue Relationship

The fundamental relationship governing queue behavior at any work center is:

$$Q_t = Q_{t-1} + I_t - O_t$$

Where:

- $Q_t$ = queue (backlog) at the end of period $t$
- $Q_{t-1}$ = queue at the end of the prior period
- $I_t$ = actual input received during period $t$
- $O_t$ = actual output completed during period $t$

This directly implies:

- If $I_t > O_t$: queue grows, lead time increases
- If $I_t < O_t$: queue shrinks, lead time decreases (but risk of starving the work center if it continues)
- If $I_t = O_t$: queue is stable, lead time remains constant

Since manufacturing lead time is heavily influenced by queue time (often the largest single component of total lead time in job shop environments), controlling queue via I/O balance is a direct lever for controlling lead time.

### The I/O Control Report

The standard I/O Control report is structured as a cumulative variance table per work center, typically covering a rolling multi-week horizon.

**Output**

| Period | Planned Input | Actual Input | Cum. Input Variance | Planned Output | Actual Output | Cum. Output Variance | Actual Queue (hrs) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Week 1 | 400 | 420 | +20 | 400 | 380 | -20 | 220 |
| Week 2 | 400 | 410 | +30 | 400 | 390 | -30 | 250 |
| Week 3 | 400 | 390 | +20 | 400 | 400 | -20 | 240 |
| Week 4 | 400 | 380 | 0 | 400 | 410 | -10 | 210 |

**Reading the report:**

- **Cumulative Input Variance** tracks whether more or less work has arrived than planned, in total, since the start of the tracking horizon
- **Cumulative Output Variance** tracks whether the work center is keeping pace with its planned output rate
- Growing queue (Week 1 → Week 2: 220 → 250 hrs) combined with a negative cumulative output variance signals the work center is falling behind, not that too much work is arriving

```mermaid
xychart-beta
    title "I/O Control - Cumulative Variance Trend (svg_diagram)"
    x-axis [Week1, Week2, Week3, Week4]
    y-axis "Cumulative Hours Variance" -40 --> 40
    line [20, 30, 20, 0]
    line [-20, -30, -20, -10]
```

### Diagnosing Variance: Input Problem vs. Output Problem

A key discipline in I/O Control is correctly diagnosing the *source* of a variance before selecting a corrective action, since input-side and output-side problems require different fixes.

| Symptom | Likely Cause | Typical Corrective Action |
| --- | --- | --- |
| Actual input > planned input | Upstream work center releasing early/late, poor order release discipline, vendor over-delivery | Tighten order release timing, review upstream scheduling |
| Actual input < planned input | Upstream shortage, vendor delay, prior operation behind schedule | Expedite upstream supply, do not cut capacity prematurely |
| Actual output < planned output (queue growing) | Insufficient capacity, downtime, absenteeism, quality issues/rework, tooling problems | Add capacity: overtime, extra shift, alternate routing, address root cause of downtime |
| Actual output > planned output (queue shrinking) | Overcapacity relative to current input, or catching up from prior backlog | Confirm queue isn't being depleted below planned safety level; consider reallocating capacity |

[Inference] The specific corrective action thresholds (e.g., how many hours of cumulative variance triggers escalation) are typically defined by company policy and are not universal standards, so they vary by organization and work center criticality.

### Setting Planned Queue Levels

I/O Control relies on a **planned queue** target per work center, which is not zero — a small planned queue is intentional and serves to:

- Buffer against short-term input variability (avoid starving the work center)
- Provide sequencing flexibility for the scheduler/dispatcher
- Absorb minor upstream disruptions without immediately impacting output

However, planned queue is deliberately kept as low as feasible because:

$$Lead\ Time \approx Queue\ Time + Setup\ Time + Run\ Time + Move\ Time$$

Since queue time is frequently the dominant component of total lead time in discrete, job-shop-style manufacturing, reducing planned queue (where capacity stability allows) is a direct and often underused lever for **lead time compression** — a principle central to both MRP II I/O Control philosophy and later Lean/JIT approaches.

### I/O Control and Capacity Decisions

I/O Control reports feed directly into the same resolution toolkit as CRP, but with an execution-focused, near-term lens:

- **Persistent negative output variance** → escalate capacity increase decisions (overtime, extra shift, subcontracting) sooner rather than waiting for the next CRP cycle
- **Persistent positive input variance** → investigate and correct upstream order release practices, since excess input inflates queue regardless of the work center's own performance
- **Stable, on-plan I/O** → validates that CRP's capacity assumptions are holding in practice, reinforcing confidence in the broader MRP/CRP plan

### I/O Control vs. CRP

| Aspect | CRP | I/O Control |
| --- | --- | --- |
| Time orientation | Forward-looking (forecasts required capacity) | Backward/present-looking (measures actual vs. planned) |
| Primary output | Load report (required hours vs. available hours) | I/O report (actual input/output vs. planned, plus queue) |
| Purpose | Plan capacity before execution | Monitor and control execution against the plan |
| Frequency | Typically run after each MRP cycle | Typically monitored continuously/daily or weekly on the shop floor |
| Key metric | Utilization % | Cumulative input/output variance, queue hours |

### Implementation in ERP/MES Systems

I/O Control requires accurate, timely **actual transaction data** from the shop floor (job start/completion, quantities, timestamps), which is typically captured through:

- Shop floor data collection terminals or barcode/RFID scanning integrated with the ERP's production module
- Manufacturing Execution System (MES) integration, where MES captures real-time actuals and feeds them back to the ERP for I/O reporting
- Manual transaction entry in smaller or less automated environments (higher latency, higher error risk)

[Inference] Native, out-of-the-box I/O Control reporting is less universally available as a standalone named feature in modern cloud ERP systems compared to classic MRP II systems; many contemporary implementations reconstruct equivalent input/output/queue analysis using work-in-process (WIP) tracking, MES data, and custom analytics/BI reporting rather than a dedicated "I/O Control" module. Current vendor documentation should be checked for exact feature availability.

### Common Pitfalls

- Reacting to output variance by cutting capacity (reducing shifts/staff) during a temporary low-queue period, then being unable to respond when input rebounds
- Treating all variance as an output/capacity problem when the actual cause is an input-side upstream issue
- Setting planned queue to zero, which eliminates buffering and makes the work center highly sensitive to any input disruption
- Failing to reconcile I/O Control actuals with the same routing/standard data used by CRP, causing the two reports to tell inconsistent stories
- Monitoring I/O data too infrequently, allowing queue and lead time problems to compound before detection

**Next Steps**

- Capacity Requirements Planning (CRP) and load reporting
- Queue time and manufacturing lead time components
- Theory of Constraints (TOC) and drum-buffer-rope scheduling
- Manufacturing Execution Systems (MES) and shop floor data collection
- Order release strategies and their effect on input rate discipline
- Lean/JIT approaches to lead time and WIP reduction
- Work center capacity calendars and finite scheduling