## Heijunka and Level Scheduling

### Definition and Purpose

Heijunka (平準化) is the Toyota Production System practice of leveling production by both volume and product mix, spreading production evenly across a planning period rather than producing in large batches of one item followed by large batches of another, or allowing daily/weekly production volume to fluctuate sharply with raw customer order patterns. Heijunka is a foundational enabling practice for both Just-In-Time and Kanban pull systems, since both depend on relatively stable, predictable consumption patterns to function effectively — highly volatile, batch-oriented scheduling directly undermines the small-batch, low-inventory operating model JIT and Kanban require.

### Why Leveling Is Necessary

**Key Points**

- Raw, unleveled customer demand is typically "lumpy" — batched into large orders, seasonal surges, or end-of-month/end-of-quarter spikes — and if production schedules mirror this pattern directly, upstream processes and suppliers experience the same volatility, amplified further by the bullwhip effect
- Highly variable production schedules require either large capacity buffers (idle capacity most of the time, strained capacity during peaks) or large inventory buffers (building ahead during slow periods) — both of which are the "just in case" waste JIT is designed to eliminate
- Heijunka deliberately decouples the *production schedule* from the *raw pattern of incoming customer orders*, using finished goods buffering (where appropriate) or schedule smoothing techniques to present a stable, predictable production rate to the shop floor and supply base, even when actual customer demand itself fluctuates

```mermaid
flowchart TD
    A[Volatile Customer Order Pattern] -->|Unleveled| B[Volatile Production Schedule]
    B --> C[Capacity Strain During Peaks / Idle Capacity During Troughs]
    B --> D[Amplified Variability to Suppliers - Bullwhip Effect]
    A -->|Heijunka Leveling| E[Stable, Smoothed Production Schedule]
    E --> F[Consistent Capacity Utilization]
    E --> G[Stable, Predictable Signal to Suppliers]
```

### Two Dimensions of Leveling: Volume and Mix

#### Volume Leveling (Heijunka by Quantity)

Volume leveling smooths the *total* quantity produced per period (day, shift) to a consistent rate, rather than allowing daily output to swing with order intake.

$$\text{Leveled Daily Rate} = \frac{\text{Total Planning Period Demand}}{\text{Number of Working Days in Period}}$$

For example, if monthly demand for a product family is 4,400 units over 22 working days, the leveled daily production rate target is 200 units/day, regardless of whether actual daily order intake was 350 units on Monday and 90 units on Tuesday.

#### Mix Leveling (Heijunka by Sequence)

Mix leveling goes further, interspersing production of different product variants throughout the day/shift in small increments, rather than running large single-product batches sequentially.

**Traditional (unleveled) batch sequence:**

$$AAAAA \, BBBBB \, CCCCC$$

**Heijunka (leveled mix) sequence:**

$$ABC \, ABC \, ABC \, ABC \, ABC$$

**Key Points**

- Mix leveling requires that setup/changeover times between different variants be short enough to make frequent switching economically practical — directly dependent on SMED (Single-Minute Exchange of Die) setup-reduction capability
- The leveled sequence presents a much smoother, more consistent demand signal to upstream/component-supplying processes: instead of a large surge of demand for Component A's inputs followed by none, upstream processes see steady, evenly distributed demand for all variants' components throughout the day
- Mix leveling is often considered the more operationally demanding but more powerful of the two leveling dimensions, since it enables shorter customer lead times (any variant can be ready soon after being ordered, rather than only after its batch turn comes around) while simultaneously smoothing upstream demand

### The Heijunka Box (Leveling Box)

A **Heijunka box** is a physical (or increasingly, digital/electronic) scheduling tool consisting of a grid of slots — rows typically representing product variants, columns representing fixed time intervals — into which production Kanban cards are placed to establish and visually communicate the leveled production sequence.

```mermaid
flowchart LR
    subgraph HeijunkaBox[Heijunka Box - svg_diagram]
    direction TB
    R1["Variant A: Slot 1 | Slot 2 | Slot 3 | Slot 4"]
    R2["Variant B: Slot 1 | Slot 2 | Slot 3 | Slot 4"]
    R3["Variant C: Slot 1 | Slot 2 | Slot 3 | Slot 4"]
    end
    HeijunkaBox --> PULL[Cards Pulled in Time-Sequence Order to Trigger Production]
```

**Key Points**

- Kanban cards are placed into the box in the desired leveled sequence and pulled out in strict time order, giving operators a clear, unambiguous "what to produce next" signal that inherently enforces the leveled mix
- The Heijunka box operationalizes the connection between Kanban (pull signal mechanics) and Heijunka (leveled scheduling) — it is the physical mechanism by which leveling is enforced within a pull system, rather than being a separate, disconnected scheduling document

### Calculating Pitch (Time Interval Per Kanban Slot)

**Pitch** is the fixed time interval represented by each column/slot in the Heijunka box, typically calculated from the container quantity and the customer takt time.

$$\text{Pitch} = \text{Container Quantity} \times \text{Takt Time}$$

Where **takt time** (from the German *Takt*, meaning rhythm/pace) is the rate at which a unit must be completed to match customer demand:

$$\text{Takt Time} = \frac{\text{Available Working Time per Period}}{\text{Customer Demand per Period}}$$

**Worked Example**: If available working time is 480 minutes/day and customer demand is 240 units/day:

$$\text{Takt Time} = \frac{480 \text{ min}}{240 \text{ units}} = 2 \text{ min/unit}$$

If the standard container quantity is 10 units:

$$\text{Pitch} = 10 \times 2 \text{ min} = 20 \text{ minutes}$$

This means the Heijunka box uses 20-minute time slots, and a Kanban card representing one container's worth of production is pulled from the box every 20 minutes, in the pre-established leveled sequence.

### Relationship to Takt Time

**Key Points**

- Takt time is the pacing heartbeat of the entire leveled system — every process step in a JIT/Heijunka-controlled line is designed to complete work at or faster than takt time, ensuring the line as a whole can sustain the leveled output rate
- Takt time is derived directly from customer demand, distinguishing it from cycle time (how long a process actually takes) — the goal of process design is to bring actual cycle time as close to takt time as possible at each step, eliminating both understaffed bottlenecks (cycle time > takt time) and wasteful overcapacity (cycle time far below takt time)
- Because takt time is recalculated whenever customer demand changes materially, the Heijunka box pitch and overall leveled schedule must be periodically revisited to remain aligned with actual demand rates — a static Heijunka design becomes miscalibrated over time just as a static Kanban card count does

### Relationship to MRP/ERP and Aggregate Planning

**Key Points**

- Heijunka's volume-leveling logic parallels the "level production" strategy discussed in aggregate Production Planning (constant production rate, inventory absorbing demand variability) — Heijunka can be understood as the shop-floor-execution-level implementation of a level production strategy chosen at the S&OP/Production Plan level
- MRP/DRP systems typically generate time-phased gross requirements based on the underlying demand pattern; when a Heijunka-leveled schedule is used for execution, the MPS itself should reflect the leveled (not raw, lumpy) production quantities, so that MRP's component-level explosion inherits the smoothing rather than re-amplifying volatility at the detailed material planning level
- Some ERP/APS systems provide native Heijunka/leveling scheduling functionality that sits between the MPS and shop-floor Kanban execution, automatically generating a leveled sequence from the MPS's aggregate period quantities

### Example

**Scenario**: An appliance manufacturer produces three washing machine models (Standard, Deluxe, Premium) on a single assembly line. Monthly demand: Standard 2,200 units, Deluxe 1,320 units, Premium 880 units, totaling 4,400 units over 22 working days (200 units/day; ratio 5:3:2).

**Without Heijunka**: The line runs in large weekly batches — all Standard units for the week, then all Deluxe, then all Premium — because changeover between models historically took 45 minutes, making frequent switching costly. This creates a highly uneven demand signal to the component supply chain: sub-suppliers of Premium-specific components see no orders for two weeks, then a large surge, then nothing again.

**Heijunka implementation**:

1. **Takt time calculation**: With 480 minutes available per day and 200 units/day demand: $\text{Takt Time} = 480/200 = 2.4$ minutes/unit
2. **SMED initiative**: Changeover time between models is reduced from 45 minutes to 4 minutes through systematic setup-reduction work, making frequent model-switching economically practical
3. **Mix-leveled sequence**: Based on the 5:3:2 demand ratio, a repeating leveled sequence is established: $S, D, S, P, D, S, D, S, P$ (repeating every 9 units, approximately matching the 5:3:2 ratio), rather than large single-model batches
4. **Heijunka box implementation**: A physical Heijunka box with slots for each model is used by the scheduling coordinator to release production Kanban cards in this sequence at the calculated pitch interval
5. **Result**: Component suppliers for all three models now see steady, small, evenly distributed daily demand instead of alternating feast-and-famine order patterns; work-in-process inventory between assembly and sub-component fabrication is reduced since the fabrication cell no longer needs to buffer for the multi-week gaps between batches of any given model

[Inference] The specific sequence ratio and resulting supplier/inventory benefits are illustrative of how mix-leveling is typically applied; actual optimal sequencing and the magnitude of downstream benefit depend on each product's specific component commonality, changeover characteristics, and supply chain structure.

### Common Pitfalls

**Key Points**

- Attempting mix leveling before addressing setup/changeover times, making frequent model-switching operationally and economically impractical and causing the Heijunka initiative to stall
- Leveling the production schedule internally while the MPS/MRP system upstream still reflects raw, lumpy demand, causing the material planning system to generate volatile component requirements that contradict the leveled execution schedule
- Failing to recalculate takt time and pitch when customer demand shifts materially, leaving a Heijunka box calibrated to outdated volume/mix assumptions
- Treating Heijunka as purely a scheduling technique disconnected from the broader JIT/Jidoka philosophy, missing that leveling is specifically what makes small-batch, low-inventory, pull-based operation sustainable
- Over-leveling in environments with fundamentally low product commonality or extremely long, unavoidable setup times, where the cost of frequent switching may genuinely outweigh the benefits of a fully mixed sequence without first re-engineering the process

**Next Steps**

- Just-In-Time (JIT) Philosophy
- Kanban System Design and Card Calculation
- Single-Minute Exchange of Die (SMED)
- Takt Time and Line Balancing
- Lean Manufacturing Principles and Waste Categories
- Production Planning Strategies: Level, Chase, and Hybrid
- Hybrid Push-Pull Planning Architectures