## Value Stream Mapping

### Definition and Purpose

Value Stream Mapping (VSM) is a Lean visualization technique that documents every step — both value-adding and non-value-adding — required to bring a product or service from raw material/order receipt through to delivery to the customer, capturing both material flow and information flow on a single diagram. VSM's purpose is to make waste visible at the system level, exposing problems (excess inventory, waiting, poor information flow) that are invisible when individual process steps are examined in isolation within their own functional silos.

### Why Map Both Material AND Information Flow

**Key Points**

- Traditional process mapping often documents only the physical transformation steps; VSM deliberately also maps how *information* (customer orders, forecasts, production schedules, Kanban signals) flows between customer, planning function, and each process step
- This dual-flow view exposes a common but easily overlooked source of waste and delay: disconnects or delays in information flow (e.g., a weekly batch MRP run creating information lag) that cause material flow problems downstream, even when the physical processes themselves are efficient
- The combined view is what allows VSM to reveal the full, true lead time — the total elapsed time from raw material/order to delivery — rather than just the sum of individual process times

### The Value Stream Mapping Process

```mermaid
flowchart TD
    A[Select Product Family / Value Stream Scope] --> B[Walk the Process: Gemba Observation]
    B --> C[Draw Current State Map]
    C --> D[Calculate Lead Time and Value-Added Ratio]
    D --> E[Identify Waste and Improvement Opportunities]
    E --> F[Design Future State Map]
    F --> G[Develop Implementation Plan]
    G --> H[Execute Kaizen Initiatives]
    H --> I[Re-map: New Current State]
    I -->|Continuous Improvement| F
```

#### Step 1: Select the Product Family / Scope

VSM is performed for a specific product family (products that share similar processing steps and equipment), not the entire facility at once — attempting to map every product simultaneously produces an unmanageably complex diagram with little actionable insight.

#### Step 2: Walk the Process (Gemba Observation)

Data for the current state map is gathered by physically walking the actual process flow (a practice rooted in the Lean concept of "Gemba" — going to the actual place where work happens), directly observing and timing each step, rather than relying solely on documented standard times or system data, which frequently diverge from actual practice.

#### Step 3: Draw the Current State Map

The current state map documents, for each process step:

| Data Element | Description |
| --- | --- |
| Cycle Time (C/T) | Actual time to complete one unit at this step |
| Changeover Time (C/O) | Time required to switch between product variants at this step |
| Uptime / Availability | Percentage of scheduled time the process is actually available (not down for breakdown/maintenance) |
| Number of Operators | Staffing at this step |
| Inventory Between Steps | Quantity of WIP sitting between this step and the next, converted to a time equivalent |
| Batch Size | Typical lot/batch quantity processed at this step |

Standard VSM icons represent processes (boxes), inventory (triangles), push arrows (striped arrows) vs. pull/Kanban flow (different arrow styles), information flow (thin lines, often with a lightning bolt for electronic transmission), and a timeline at the bottom separating value-adding time from waiting/inventory time.

#### Step 4: Calculate Total Lead Time and Value-Added Ratio

$$\text{Total Lead Time} = \sum(\text{Process Cycle Times}) + \sum(\text{Inventory Wait Time Between Steps})$$



$$\text{Value-Added Ratio} = \frac{\sum \text{Process Cycle Times (Value-Adding)}}{\text{Total Lead Time}}$$

This calculation, positioned along the timeline at the bottom of the map, is typically the single most illuminating output of a VSM exercise, frequently revealing that value-adding time represents a small fraction of total lead time.

#### Step 5: Identify Waste and Design the Future State

Using the current state map, the team identifies specific waste sources (excess inventory triangles, long changeover times, information flow delays, disconnected push-based scheduling) and designs a **future state map** depicting the target process after planned improvements — incorporating pull/Kanban flow, reduced batch sizes, leveled scheduling, and continuous flow cells where feasible.

#### Step 6: Develop and Execute the Implementation Plan

The future state map is translated into a prioritized set of Kaizen initiatives (e.g., a SMED event to reduce a specific changeover, a Kanban implementation between two specific process steps), each targeting a specific gap between current and future state.

### Key VSM Symbols and What They Represent

| Symbol Concept | Represents |
| --- | --- |
| Process Box | A single process step (often with a data box beneath showing C/T, C/O, uptime, operators) |
| Inventory Triangle | WIP or finished goods inventory sitting between steps, with quantity and/or days of supply noted |
| Push Arrow (striped) | Material pushed forward regardless of downstream readiness (traditional MRP-driven movement) |
| Pull/Kanban Arrow | Material moved only in response to a downstream consumption signal |
| Supermarket | A controlled, capped inventory buffer from which downstream processes pull, replenished by upstream production |
| Information Flow Line | Represents schedules, forecasts, or orders flowing between customer, planning function (e.g., MRP/ERP), and process steps |
| Electronic Information Flow (lightning bolt) | Information transmitted via EDI/system integration rather than manual/paper-based communication |
| Timeline (bottom of map) | Visual separation of value-adding time (below the line) from non-value-adding wait/inventory time (above the line), used to calculate total lead time and value-added ratio |

### Worked Example: Building a Simplified Current State Map

**Scenario**: A component manufacturer's process flow: Raw Material Receiving → Machining → WIP Buffer → Welding → WIP Buffer → Finishing → Finished Goods → Shipping. The MRP system generates weekly production schedules pushed to each department independently.

**Data collected via Gemba walk:**

| Step | Cycle Time | Changeover | Uptime | Inventory Before Step |
| --- | --- | --- | --- | --- |
| Machining | 1.8 min/unit | 35 min | 88% | 2 days raw material |
| Welding | 2.4 min/unit | 15 min | 95% | 4 days WIP (Machining output) |
| Finishing | 1.1 min/unit | 10 min | 92% | 3 days WIP (Welding output) |
| Shipping | — | — | — | 1.5 days finished goods |

**Lead time calculation:**

$$\text{Total Lead Time} = (2 + 4 + 3 + 1.5) \text{ days of inventory} + (1.8 + 2.4 + 1.1) \text{ min processing}$$

Converting processing time to days is negligible compared to inventory dwell time, so:

$$\text{Total Lead Time} \approx 10.5 \text{ days}$$



$$\text{Value-Added Ratio} = \frac{5.3 \text{ minutes}}{10.5 \text{ days} \times 1440 \text{ min/day}} \approx 0.035\%$$

**Diagnosis**: The overwhelming majority of lead time is inventory dwell time between steps, not actual processing — directly pointing improvement focus toward reducing the WIP buffers (via pull/Kanban implementation) rather than toward speeding up the already-fast processing steps themselves. The information flow analysis further reveals that each department receives its own independent weekly MRP-pushed schedule with no pull signal connecting them, explaining why WIP buffers have grown to buffer against schedule misalignment between departments rather than reflecting genuine process-flow decoupling needs.

**Future state design**: The future state map replaces the independent weekly push schedules between Machining, Welding, and Finishing with Kanban-controlled supermarkets sized using the card-calculation methodology, and schedules only the pacemaker process (typically the process closest to the customer) directly from MRP/MPS, allowing upstream processes to be pulled rather than independently scheduled.

[Inference] The specific value-added ratio and lead time figures in this example are illustrative; actual current-state measurements vary enormously by industry, process type, and existing level of Lean maturity, and must be derived from direct observation rather than assumed from any generic benchmark.

### Relationship to Other Lean/JIT Concepts Covered

**Key Points**

- VSM is the diagnostic tool that identifies *where* to apply Kanban, Heijunka, SMED, and takt-time-based line balancing — it precedes and directs those specific interventions rather than being an alternative to them
- The "pacemaker process" concept in future-state VSM design (the single point in the value stream that receives the external schedule, typically from MRP/MPS, with all upstream/downstream steps pulling from or to it) is the direct structural link between MRP-based planning and Kanban-based execution discussed in the JIT and Kanban topics
- VSM's information-flow mapping is what typically reveals whether MRP-generated push schedules are being sent redundantly to every process step (a common unleveled, uncoordinated pattern) versus correctly directed only to the pacemaker process in a well-designed pull system

### Common Pitfalls

**Key Points**

- Mapping the current state from memory, documented standard times, or system data alone, rather than physically observing the actual process (Gemba), often missing significant undocumented waste or informal workarounds
- Attempting to map an entire facility or multiple unrelated product families simultaneously, producing an unmanageably complex map that fails to generate actionable insight
- Mapping only material flow while omitting information flow, missing scheduling and communication-driven sources of delay that are often as significant as physical process waste
- Creating a current state map and future state map but failing to develop and execute a concrete, prioritized implementation plan, leaving VSM as a documentation exercise rather than a driver of actual improvement
- Treating VSM as a one-time exercise rather than a periodic re-mapping discipline — since a future state, once achieved, becomes the new current state and should be re-evaluated for further improvement (consistent with Lean's "pursue perfection" principle)

**Next Steps**

- Lean Manufacturing Principles and Waste Categories
- Kanban System Design and Card Calculation
- Heijunka and Level Scheduling
- Takt Time and Cycle Time
- Single-Minute Exchange of Die (SMED)
- Just-In-Time (JIT) Philosophy
- Hybrid Push-Pull Planning Architectures