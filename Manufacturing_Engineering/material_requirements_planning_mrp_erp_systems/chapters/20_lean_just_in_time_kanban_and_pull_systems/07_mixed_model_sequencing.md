## Mixed Model Sequencing

### Definition and Purpose

Mixed Model Sequencing (MMS) is the practice of determining the specific order in which different product variants are produced on a shared production line, so that multiple models can be built on the same line, in small quantities, interspersed with one another, rather than in large single-model batches. Mixed Model Sequencing is the detailed, unit-by-unit implementation mechanism that operationalizes the mix-leveling dimension of Heijunka — while Heijunka establishes the leveling philosophy and target ratios, Mixed Model Sequencing solves the specific combinatorial problem of exactly which unit goes in which position on the line.

### Relationship to Heijunka Mix Leveling

**Key Points**

- Heijunka mix leveling establishes *that* production should alternate between variants rather than run in large batches, and calculates the target ratio (e.g., 5:3:2) based on relative demand
- Mixed Model Sequencing solves the more detailed problem of the *actual sequence* of individual units, accounting for constraints beyond simple ratio-matching: variation in labor content between models at each station, material/component availability constraints, and the goal of avoiding two consecutive high-workload-content units at any single station
- MMS is what makes a Heijunka box's slot assignments operationally feasible on a real assembly line where different models genuinely require different amounts of work at different stations, rather than assuming every model takes identical time everywhere

```mermaid
flowchart TD
    A[Heijunka: Establish Target Mix Ratio from Demand] --> B[Mixed Model Sequencing: Determine Exact Unit-by-Unit Order]
    B --> C[Constraint: Station Workload Balancing]
    B --> D[Constraint: Component/Material Availability]
    B --> E[Constraint: Avoid Consecutive Difficult Units]
    C --> F[Final Production Sequence]
    D --> F
    E --> F
```

### Why Simple Ratio-Based Sequencing Is Often Insufficient

A naive approach to mixed model sequencing simply repeats the demand ratio evenly (e.g., for a 5:3:2 ratio of models A:B:C, spacing them as evenly as possible). However, this approach ignores a critical real-world complication: **different models typically require different amounts of work content at different stations**, meaning even a perfectly ratio-matched sequence can create station-level workload spikes if difficult units happen to cluster.

**Key Points**

- If Model B requires significantly more labor time than Model A or C at Station 4 specifically, sequencing two Model B units consecutively (or even close together) can cause Station 4's operator to fall behind, even though the overall daily ratio is matheatically correct
- The goal of true mixed-model sequencing is not merely matching the aggregate ratio, but **smoothing station-level workload** across the entire sequence — sometimes called "load smoothing" or minimizing the variation in cumulative workload at each station over any rolling window of units

### The Goal Chasing Method (Toyota's Sequencing Approach)

One of the most well-documented mixed-model sequencing algorithms, originating from Toyota's own practice, is the **Goal Chasing Method**, which sequences units one position at a time by selecting, at each step, the model that brings the cumulative production ratio closest to the ideal target ratio.

**Goal Chasing Algorithm Logic (simplified)**

For each position $k$ in the sequence, and for each candidate model $i$:

$$\text{Deviation}_i = \left| \frac{k \times D_i}{D_{total}} - \text{Units of } i \text{ Produced So Far} \right|$$

Where:

- $D_i$ = total period demand for model $i$
- $D_{total}$ = total period demand across all models
- $k$ = current sequence position being filled

At each step, the model with the **largest deviation** (i.e., the model most "behind" its ideal cumulative proportion at this point in the sequence) is selected next, which naturally produces a well-distributed sequence approximating the target ratio as closely as possible at every point along the way, not just at the end of the full run.

**Key Points**

- This method minimizes the maximum deviation from the ideal ratio at any point in the sequence, which is what keeps station workload smooth throughout the day rather than only balanced in aggregate
- More advanced variants of the goal chasing method incorporate station-level workload data directly (rather than only the aggregate ratio), explicitly seeking to minimize the variance in labor content across any rolling window of consecutive units

### Worked Example: Simple Goal Chasing Sequence

**Scenario**: Three models with a demand ratio of A:B:C = 5:3:2 (total 10 units in the base sequence).

| Position | A (target 0.5/pos) | B (target 0.3/pos) | C (target 0.2/pos) | Selected | Cumulative A/B/C |
| --- | --- | --- | --- | --- | --- |
| 1 | Deviation from 0.5 | Deviation from 0.3 | Deviation from 0.2 | **A** (largest initial deviation, tie-break by ratio) | 1/0/0 |
| 2 | 1.0−1=... | 0.6−0=0.6 | 0.4−0=0.4 | **B** | 1/1/0 |
| 3 | 1.5−1=0.5 | 0.9−1=−0.1 | 0.6−0=0.6 | **C** | 1/1/1 |
| 4 | 2.0−1=1.0 | 1.2−1=0.2 | 0.8−1=−0.2 | **A** | 2/1/1 |
| 5 | 2.5−2=0.5 | 1.5−1=0.5 | 1.0−1=0 | **A** (tie-break) | 3/1/1 |
| ... | ... | ... | ... | ... | ... |

Resulting sequence tends toward a well-distributed pattern such as: $A, B, C, A, A, B, C, A, B, A$ — where no two units of the same model (particularly the higher-volume Model A) cluster excessively, and the cumulative ratio tracks the 5:3:2 target closely throughout, not just at the end.

[Inference] The exact resulting sequence depends on tie-breaking rules used when multiple models have equal deviation; different implementations of goal chasing may produce slightly different but similarly well-distributed sequences from the same input ratio.

### Constraints Layered onto the Sequencing Problem

Beyond pure ratio-smoothing, real mixed-model sequencing must often satisfy additional operational constraints:

| Constraint Type | Description |
| --- | --- |
| Station Workload Balancing | Avoid sequences where cumulative workload at any single station exceeds available capacity within a rolling time window |
| Component/Material Availability | Some model variants may depend on components with limited daily supply (e.g., a constrained sub-assembly), requiring sequencing to respect availability timing |
| Changeover/Setup Minimization | Where certain model transitions require non-trivial setup (e.g., paint color changes), sequencing may need to group similar-setup variants nearby, partially trading off against pure ratio-smoothing |
| Minimum/Maximum Spacing Rules | Business rules such as "no more than 2 consecutive units of the same high-complexity model" imposed directly as hard constraints |
| Labor/Ergonomic Balancing | Avoiding sequences that place several physically demanding units consecutively at a manual station, for ergonomic/fatigue reasons |

**Key Points**

- These constraints frequently compete with pure ratio-optimal sequencing (e.g., grouping same-color paint jobs together conflicts with maximum mix-smoothing), requiring the sequencing logic to balance multiple objectives rather than optimize a single metric in isolation
- More sophisticated implementations use constrained optimization or heuristic search methods (rather than pure goal chasing) when multiple competing constraints must be satisfied simultaneously

### Integration with ERP/MES Systems

**Key Points**

- The MPS establishes the aggregate period quantities and mix ratio per model (informed by the Sales Plan and demand forecast); Mixed Model Sequencing then operates as a detailed scheduling layer between the MPS and actual line execution, often implemented within a Manufacturing Execution System (MES) or a dedicated sequencing module rather than within MRP's own time-phased netting logic
- Sequencing decisions must be finalized and frozen sufficiently far in advance of actual production (a sequencing time fence) to allow upstream suppliers — especially those using supplier Kanban or JIT sequenced delivery — enough lead time to deliver components in the exact build sequence, a practice called **In-Sequence Delivery** or **Just-in-Sequence (JIS)**
- Just-in-Sequence extends the sequencing discipline beyond the assembly line itself to the supply base: certain suppliers (commonly for large, variant-specific components like seats, cockpits, or engines in automotive assembly) receive the exact build sequence electronically and deliver components in that precise order, directly to the line, often with very short lead time windows

```mermaid
flowchart LR
    MPS[MPS: Aggregate Model Mix/Volume] --> SEQ[Mixed Model Sequencing Engine]
    SEQ -->|Frozen Sequence| MES[MES: Line Execution Control]
    SEQ -->|Sequence Broadcast| JIS[Just-in-Sequence Suppliers]
    JIS -->|Components Delivered in Exact Order| MES
    MES --> LINE[Assembly Line]
```

### Example

**Scenario**: An automotive final assembly line builds three trim levels (Base, Sport, Luxury) with a daily demand ratio of 6:3:1 (60 Base, 30 Sport, 10 Luxury out of 100 units/day). Luxury trim requires significantly more labor content at the interior-trim station (Station 12) — nearly double the cycle time of Base trim at that station — while Sport requires a distinctive, more time-consuming paint process at Station 3.

**Naive ratio sequencing** (simple repeating pattern) risks clustering: if the basic repeating unit places two Luxury units close together due to rounding in a short repeating block, Station 12 could face a workload spike exceeding takt time for several consecutive units, causing the line to fall behind.

**Goal-chasing with constraints applied**:

1. The base goal-chasing algorithm distributes Base, Sport, and Luxury according to the 6:3:1 ratio, minimizing deviation at every sequence position
2. An additional constraint layer prevents two Luxury units from appearing within any 8-unit rolling window, directly addressing the Station 12 workload risk
3. A separate constraint attempts to cluster Sport units (same paint color family) where possible without violating the Luxury-spacing constraint or excessively distorting the overall ratio, partially reducing Station 3 paint changeover frequency
4. The finalized sequence is frozen 4 hours before the start of the shift and transmitted electronically to the Just-in-Sequence seat supplier, who begins building and delivering seats in the exact frozen order, timed to arrive at the line in sync with each specific vehicle's arrival at the seat-installation station

**Result** [Inference — illustrative]: Station 12 avoids sustained overload despite Luxury trim's higher labor content, Station 3's paint changeover frequency is reduced without significantly distorting the target mix ratio, and the Just-in-Sequence seat supplier eliminates the need for a large on-site seat inventory buffer since seats arrive matched to the exact vehicle sequence — though the specific achievable balance between these competing objectives depends on the real workload data and constraint tightness of each implementation.

### Common Pitfalls

**Key Points**

- Sequencing purely to the aggregate ratio without accounting for station-level workload variation between models, allowing hidden bottleneck spikes even when the overall daily mix is mathematically correct
- Failing to establish a sequencing time fence sufficient for Just-in-Sequence suppliers' actual lead time, causing supplier delivery misses when the sequence changes too close to the required delivery time
- Over-constraining the sequence (e.g., excessive changeover-minimization grouping) to the point where it significantly distorts the mix ratio, undermining the smoothing benefit Heijunka and mixed-model sequencing are meant to provide
- Treating mixed-model sequencing as a one-time algorithm configuration rather than an ongoing recalibration need as product mix, demand ratio, or station workload content changes over time
- Implementing sequencing logic disconnected from the MPS/MRP aggregate plan, causing the detailed sequence to drift from the volumes and ratios the broader planning system assumes

**Next Steps**

- Heijunka and Level Scheduling
- Takt Time and Cycle Time
- Kanban System Design and Card Calculation
- Just-In-Time (JIT) Philosophy
- Single-Minute Exchange of Die (SMED)
- Just-in-Sequence (JIS) Supplier Integration
- Value Stream Mapping