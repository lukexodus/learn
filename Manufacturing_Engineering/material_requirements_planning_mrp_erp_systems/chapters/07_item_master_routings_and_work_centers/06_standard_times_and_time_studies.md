## Standard Times and Time Studies

### Overview

Standard Time is the amount of time a qualified worker, working at a normal pace under defined conditions, should require to complete a specified task or operation. Standard times are the foundational input that populates routing operation records (setup time, run time — see Routings and Operations: Setup, Run, Queue, Move, and Wait Times) and, by extension, drive capacity planning, scheduling, labor costing, and efficiency measurement throughout the ERP system. A Time Study is the formal methodology used to observe, measure, and calculate these standard times. Without accurately established and periodically validated standard times, every downstream calculation that depends on routing data — lead time, capacity load, standard cost — inherits systematic error.

### Why Standard Times Matter to MRP/ERP

- **Routing data accuracy**: Standard times populate the setup and run time fields on every routing operation; inaccurate standards distort lead time and capacity calculations at the source.
- **Capacity Requirements Planning**: CRP compares planned order load (derived from standard times × quantities) against available work center capacity; unreliable standards produce unreliable capacity plans regardless of scheduling algorithm sophistication.
- **Standard costing**: Labor cost in the cost roll-up is calculated as standard time × labor rate; inflated or deflated standards directly distort product cost and subsequent variance analysis (see Standard Cost Roll-Up from the BOM).
- **Performance measurement**: Actual-to-standard comparison is the basis for labor efficiency variance reporting and production performance dashboards.
- **Incentive and staffing systems**: In some manufacturing environments, standard times underpin piece-rate compensation or staffing level determination.

### Time Study Methodologies

```mermaid
flowchart TD
    A[Time Study Methods] --> B[Direct Time Study - Stopwatch]
    A --> C[Predetermined Motion Time Systems - PMTS]
    A --> D[Work Sampling]
    A --> E[Historical/Statistical Analysis]
    A --> F[Standard Data Systems]
```

#### 1. Direct Time Study (Stopwatch Time Study)

**Key Points**

- The classical method: an analyst directly observes and times a worker performing the task, typically across multiple repetitions (cycles) to establish a representative average.
- Involves breaking the task into discrete, observable elements, timing each element separately across several cycles, and averaging.
- The observed average time is then adjusted by a **performance rating factor** (rating the observed worker's pace relative to "normal" pace) to normalize for the specific individual observed.
- Further adjusted by an **allowance factor** to account for personal time, fatigue, and unavoidable delays.

**Formula**

$$\text{Normal Time} = \text{Observed Time} \times \text{Performance Rating}$$



$$\text{Standard Time} = \text{Normal Time} \times (1 + \text{Allowance Factor})$$

**Example**

An analyst observes an average cycle time of 2.40 minutes for an assembly operation. The worker is rated at 110% pace (slightly faster than normal). An allowance factor of 15% is applied for personal/fatigue/delay time.

$$\text{Normal Time} = 2.40 \times 1.10 = 2.64 \text{ minutes}$$



$$\text{Standard Time} = 2.64 \times (1 + 0.15) = 2.64 \times 1.15 = 3.036 \text{ minutes}$$

| Component | Value |
| --- | --- |
| Observed Time | 2.40 min |
| Performance Rating | 110% |
| Normal Time | 2.64 min |
| Allowance Factor | 15% |
| **Standard Time** | **3.036 min** |

#### 2. Predetermined Motion Time Systems (PMTS)

**Key Points**

- Rather than observing an actual worker, PMTS methods (such as MTM — Methods-Time Measurement, or MOST — Maynard Operation Sequence Technique) break a task into basic fundamental motions (reach, grasp, move, position, release) and assign standard time values to each motion from pre-established tables derived from extensive prior research.
- Advantages: does not require an existing worker/process to observe (useful for new product/process design before production begins), inherently normalized (no performance rating subjectivity needed), highly consistent across analysts.
- Disadvantages: requires specialized training to apply correctly, more time-consuming to construct initially than a simple stopwatch study for straightforward tasks.
- Commonly used in engineer-to-order and new product introduction contexts where no historical production data yet exists to time.

#### 3. Work Sampling

**Key Points**

- A statistical method that takes a large number of random, instantaneous observations of a worker or work center over an extended period, categorizing each observation (e.g., "working," "idle," "material handling," "waiting").
- Does not produce a precise per-cycle standard time directly but is highly effective at determining the **proportion of time spent in each activity category**, useful for identifying non-value-added time and validating utilization/efficiency assumptions used in work center capacity calculations (see Work Center and Resource Definition).
- Requires a sufficiently large sample size to achieve statistical confidence; sample size is calculated based on desired confidence level and acceptable margin of error.

#### 4. Historical/Statistical Analysis

**Key Points**

- Derives standard times from analysis of actual production transaction history already captured in the ERP system (labor reporting, work order completion timestamps).
- Advantage: reflects real operating conditions and inherently captures the actual variability of the process; requires no new observation effort if labor reporting data already exists and is reliable.
- Disadvantage: perpetuates any inefficiencies embedded in current practice unless deliberately filtered; requires sufficiently clean and complete historical transaction data to be reliable — a data quality dependency similar to that discussed in BOM Accuracy Auditing.
- Often used as an ongoing standard-time validation method even when the initial standard was set via stopwatch study or PMTS.

#### 5. Standard Data Systems

**Key Points**

- Builds a reusable library of previously established time values for common, recurring task elements (e.g., "install M4 fastener," "apply label," "load part into fixture") that can be combined to construct standard times for new operations without a full new time study.
- Significantly accelerates standard-setting for new items that reuse common assembly elements from existing products — common in high product-variety manufacturing environments.

### The Time Study Process Flow

```mermaid
flowchart TD
    A[Select Operation to Study] --> B[Break Down into Elements]
    B --> C[Observe/Measure Multiple Cycles]
    C --> D[Apply Performance Rating]
    D --> E[Calculate Normal Time]
    E --> F[Apply Allowance Factor]
    F --> G[Calculate Standard Time]
    G --> H[Load into Routing Operation Record]
    H --> I[Validate Against Actual Production Reporting]
    I --> J{Significant Variance?}
    J -->|Yes| K[Re-Study / Investigate Root Cause]
    J -->|No| L[Standard Confirmed - Periodic Review Scheduled]
    K --> B
```

### Allowance Factor Categories

| Allowance Type | Purpose | Typical Range |
| --- | --- | --- |
| Personal Allowance | Restroom breaks, water, personal needs | 5% |
| Fatigue Allowance | Physical/mental fatigue recovery, especially for physically demanding tasks | 4–15% (task-dependent) |
| Delay Allowance | Unavoidable minor delays (waiting for material, minor equipment adjustment) | 2–5% |

[Inference: specific allowance percentages vary substantially by industry, labor agreement terms, and internal industrial engineering policy; the ranges above reflect commonly cited industrial engineering practice conventions rather than a single universal standard.]

### Standard Time vs. Actual Time: The Efficiency Relationship

$$\text{Efficiency \%} = \frac{\text{Standard Time Earned}}{\text{Actual Time Taken}} \times 100$$

**Example**

An operation has a standard time of 3.0 minutes/unit. A shift produces 150 units in 8 hours (480 minutes).

$$\text{Standard Time Earned} = 150 \times 3.0 = 450 \text{ minutes}$$



$$\text{Efficiency \%} = \frac{450}{480} \times 100 = 93.75\%$$

This efficiency figure feeds into labor efficiency variance reporting and can also be used as the work center's efficiency factor for future capacity planning calculations (see Work Center and Resource Definition).

### Maintaining Standard Time Accuracy Over Time

**Key Points**

- **Periodic re-validation**: Standards should be reviewed on a recurring cycle (commonly annual, or triggered by process changes) and compared against actual production reporting trends to detect drift.
- **Trigger-based re-study**: A significant and sustained variance between standard and actual time (positive or negative) should trigger investigation — this may indicate either a stale standard or an emerging process problem (tooling wear, material quality issue, training gap).
- **ECO-triggered updates**: Any Engineering Change Order altering the manufacturing process, materials, or tooling should trigger a mandatory routing/standard time review (see Engineering Change Management: ECR, ECO, and ECN) — an ECO that changes the process without a corresponding standard time update leaves routing data silently stale.
- **Learning curve consideration**: For new products or newly trained operators, standards may need explicit learning-curve adjustment for an initial ramp-up period rather than being held to a mature-process standard from day one.

### Common Pitfalls

- **Standards set once at product launch and never revisited**: Time studies performed during initial process design but never re-validated as the process matures, tooling wears, or operators become more proficient, causing standards to drift from reality over the product's life.
- **Inconsistent rating/allowance application across analysts**: Different industrial engineers applying performance ratings or allowance factors inconsistently, producing standards that are not comparable across the routing database.
- **Standards derived from a single, unrepresentative observation**: A stopwatch study conducted during atypical conditions (new operator, equipment issue, small sample size) generating a standard that doesn't reflect normal operating conditions.
- **Ignoring the connection between standard time and lot sizing economics**: Not recognizing that setup time standards directly influence optimal lot size calculations (see Planning Attributes: Lead Time, Lot Size, Safety Stock, and Planning Policy) — an inflated setup standard can distort EOQ-based lot sizing recommendations.
- **Using standards for punitive performance management without addressing systemic causes**: Applying efficiency variance reporting solely to evaluate individual worker performance without investigating whether the standard itself, equipment condition, or material quality is the actual root cause of variance. [Behavior and outcomes here may vary significantly by organizational culture and labor relations context.]
- **No reconciliation between time-study-derived standards and actual ERP labor transaction data**: Standards maintained in isolation from the labor reporting module, missing the opportunity to continuously validate and refine standards using real production data.

### Related Topics

- Routings and Operations: Setup, Run, Queue, Move, and Wait Times
- Work Center and Resource Definition
- Standard Cost Roll-Up from the BOM
- Capacity Requirements Planning (CRP)
- Labor Efficiency and Rate Variance Analysis
- Engineering Change Management: ECR, ECO, and ECN
- Lean Manufacturing and Continuous Improvement Methodologies
- Shop Floor Data Collection and Labor Reporting