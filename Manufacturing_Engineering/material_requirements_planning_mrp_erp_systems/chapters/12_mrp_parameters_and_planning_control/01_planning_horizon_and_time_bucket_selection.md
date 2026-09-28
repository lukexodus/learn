## Planning Horizon and Time Bucket Selection


### Definition and Purpose

Planning horizon and time bucket selection are two foundational configuration parameters that determine the temporal structure of an MRP system's time-phased planning records. The **planning horizon** defines how far into the future the MRP system generates net requirements and planned orders — the total span of time covered by each planning run. The **time bucket** defines the granularity of that horizon — the size of each individual period into which the horizon is divided (e.g., daily, weekly, monthly). Together, these two parameters shape every downstream MRP calculation: net requirements, lot sizing, planned order timing, and capacity requirements planning all operate within the periods and span established by these settings.

### Planning Horizon

**Definition**

The planning horizon is the total length of time, measured forward from the current date, over which the MRP system calculates requirements and generates planned orders. It must be long enough to cover the **cumulative lead time** of the items being planned — the total time required to procure or manufacture an item through all levels of its Bill of Materials (BOM), from raw material procurement through final assembly.

**Cumulative Lead Time Relationship:**

$$\text{Planning Horizon} \geq \text{Cumulative Lead Time of Longest BOM Path}$$

If the planning horizon is shorter than an item's cumulative lead time, the MRP system cannot generate a valid planned order for the lowest-level components in time to meet a due date — the system would need to have already placed that order *before* the current planning run even begins, an infeasible situation sometimes referred to as a "lead time overrun" or "past-due" condition at the component level.

**Example**

Suppose Product X has a BOM with the following cumulative lead time path:

| BOM Level | Item | Lead Time (weeks) |
| --- | --- | --- |
| 0 | Product X (Final Assembly) | 2 |
| 1 | Subassembly Y | 3 |
| 2 | Component Z | 4 |
| 3 | Raw Material W | 5 |

$$\text{Cumulative Lead Time} = 2+3+4+5 = 14 \text{ weeks}$$

For the MRP system to generate a feasible, fully time-phased plan for Product X — including a valid planned order for Raw Material W at the bottom of the structure — the planning horizon must extend at least 14 weeks into the future. A shorter horizon (e.g., 8 weeks) would truncate the plan before reaching the point where Raw Material W's order would need to be placed, producing an infeasible or incomplete plan for that item.

**Key Points**

- The planning horizon must be evaluated against the *longest* cumulative lead time path across all items and BOM structures the MRP system is planning — not simply the lead time of any single item.
- A planning horizon that is too short relative to cumulative lead time results in systematically infeasible planned orders at lower BOM levels, since the system runs out of visible time before reaching the point where those orders would need to be released.
- A planning horizon that is excessively long relative to actual need increases computational load (more periods to calculate, more records to maintain) without adding meaningful planning value, since demand visibility (from firm orders or reliable forecasts) typically degrades in accuracy the further into the future it extends.

### Time Buckets

**Definition**

A time bucket is the discrete period length into which the planning horizon is divided for the purposes of aggregating net requirements, scheduling planned orders, and reporting MRP output. Common time bucket sizes include:

- **Daily buckets** — one period per calendar or working day
- **Weekly buckets** — one period per week
- **Monthly (or "bucketless") buckets** — one period per month, or a continuous, non-bucketed time-stamped approach in more advanced systems

**Trade-Offs by Bucket Size**

| Bucket Size | Precision | Data Volume / Computational Load | Typical Use Case |
| --- | --- | --- | --- |
| Daily | Highest — captures exact day-level timing of requirements and releases | Highest — most periods to calculate and store across the horizon | Short-term execution horizon; items with short lead times or tight scheduling needs |
| Weekly | Moderate — aggregates requirements within each week | Moderate | Most common default for mid-term MRP planning; balances precision and system load |
| Monthly | Lowest — aggregates requirements within each month, obscuring within-month timing detail | Lowest | Longer-term, rough-cut planning; less precision-sensitive items or long planning horizons |

**Key Points**

- Finer time buckets (daily) provide more precise timing information but increase the volume of data the MRP system must process and store — every additional period across every item and BOM level multiplies computational load.
- Coarser time buckets (monthly) reduce computational load but can obscure meaningful within-period timing differences — for example, a monthly bucket cannot distinguish between a requirement due on the 2nd of the month versus the 28th, both of which would appear as "due this month."
- Many MRP systems use a **variable bucket structure**: finer (daily or weekly) buckets near the current date, where precision matters most for near-term execution, transitioning to coarser (monthly) buckets further out in the horizon, where forecast uncertainty already limits the value of high precision. This approach balances computational efficiency against planning accuracy across the horizon [Unverified — the specific implementation and prevalence of variable bucket structures varies by ERP platform and is a design pattern documented in MRP/production-planning literature rather than a universal standard].

### Interaction Between Horizon and Bucket Size

**Example**

Consider two configurations for the same item, with a required planning horizon of 12 weeks:

| Configuration | Bucket Size | Number of Periods | Data Points to Maintain (per item, single horizon) |
| --- | --- | --- | --- |
| A | Daily | 84 days | 84 periods |
| B | Weekly | 12 weeks | 12 periods |

Configuration A provides seven times the timing precision of Configuration B for the same horizon length, but requires maintaining and calculating seven times as many discrete period records for every item being planned — a trade-off that compounds significantly across a full item master with thousands of items, each potentially at multiple BOM levels.

### Horizon and Bucket Configuration Decision Flow

```mermaid
flowchart TD
    A[Identify Cumulative Lead Time for Longest BOM Path] --> B[Set Planning Horizon Greater Than or Equal to Cumulative Lead Time]
    B --> C{Near-Term Execution Precision Required?}
    C -- Yes --> D[Apply Finer Time Buckets, e.g. Daily or Weekly, Near Current Date]
    C -- No --> E[Apply Coarser Time Buckets Throughout Horizon]
    D --> F{Does Forecast Reliability Decline Further Out in Horizon?}
    F -- Yes --> G[Transition to Coarser Buckets, e.g. Monthly, for Distant Periods]
    F -- No --> H[Maintain Consistent Bucket Size Throughout Horizon]
    E --> H
    G --> I[Finalize Variable or Uniform Bucket Structure]
    H --> I
    I --> J[Validate Total Data Volume Against System Computational Capacity]
    J --> K[Confirm Configuration Supports Feasible Planned Orders at All BOM Levels]
```

### Advantages and Limitations

**Key Points**

Advantages of appropriately configured horizon and buckets:

- A horizon that properly covers cumulative lead time ensures the MRP system can generate feasible, executable planned orders at every BOM level, avoiding systematic infeasibility at lower-level components.
- Time bucket selection tailored to the precision needs of the planning environment balances scheduling accuracy against computational and data-management overhead.
- Variable bucket structures (fine near-term, coarse long-term) can capture the practical reality that near-term plans require execution-level precision while long-term plans are inherently more uncertain and do not benefit proportionally from the same precision.

Limitations:

- Determining the correct planning horizon requires accurate knowledge of cumulative lead times across all BOM structures, which itself depends on accurate, up-to-date lead time data at every level — stale or inaccurate lead time data can silently undermine an otherwise well-configured horizon [Inference — this follows directly from the mechanical dependency of horizon adequacy on cumulative lead time accuracy described above].
- Excessively long horizons increase computational load and data storage requirements without necessarily improving planning quality, particularly in the more distant periods where demand forecasts are typically less reliable.
- Excessively fine time buckets across the entire horizon can create unnecessary system load and generate a volume of planned order detail that exceeds what is operationally useful, particularly for items or periods far from current execution.
- Bucket size that is too coarse for the item's actual lead time or scheduling precision needs (e.g., monthly buckets for an item with a lead time measured in days) can produce planned orders that lack the timing precision needed for effective execution and coordination with suppliers or production schedules.

### Practical Implementation Notes

- **ERP Configuration:** Planning horizon length and time bucket structure are typically set as system-wide or planning-group-level parameters in ERP/MRP systems, though some systems allow more granular configuration (e.g., different bucket structures for different item categories or planning areas).
- **Periodic Horizon Review:** Cumulative lead times can change as sourcing strategies, supplier performance, or manufacturing processes evolve; planning horizon length should be periodically reviewed and validated against current lead time data rather than treated as a fixed, one-time configuration decision.
- **"Bucketless" and Continuous Time-Stamped Systems:** More advanced MRP/APS systems sometimes use a continuous, date-stamped ("bucketless") approach rather than discrete buckets, tracking exact requirement and order dates rather than aggregating into periods — this eliminates bucket-size trade-offs entirely but requires more sophisticated underlying data structures and processing [Unverified — the prevalence and specific mechanics of bucketless MRP implementations vary by ERP/APS vendor and system generation].
- **Interaction with Time Fences:** Planning horizon and time bucket configuration interact with time fence settings (which define zones of decreasing planning flexibility near the current date) — a well-designed configuration considers both parameters together rather than in isolation, since a fine-bucket near-term zone often corresponds to the firm or frozen time fence zone where execution precision matters most.

### Related Topics

- Cumulative Lead Time Calculation Across BOM Levels
- Time Fences: Frozen, Firm, and Flexible Planning Zones
- Bill of Materials (BOM) Explosion and Multi-Level MRP Logic
- MRP System Nervousness and Replanning Frequency
- Capacity Requirements Planning (CRP) and Bucket Granularity
- Master Production Schedule (MPS) Time-Phasing
- Lot Sizing Effects on Lower Level Demand
- Rolling Horizon Planning and Re-Planning Cadence