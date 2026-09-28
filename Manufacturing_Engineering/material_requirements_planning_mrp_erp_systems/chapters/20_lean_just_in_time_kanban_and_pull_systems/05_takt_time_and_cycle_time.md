## Takt Time and Cycle Time

### Definition and Purpose

Takt time and cycle time are two of the most fundamental pacing metrics in Lean/JIT manufacturing, and the relationship between them is the primary diagnostic tool for identifying bottlenecks, overcapacity, and line-balancing opportunities. **Takt time** is the rate at which a product must be completed to exactly match customer demand — it is derived entirely from the customer side of the equation. **Cycle time** is the actual time a process or operator takes to complete one unit of work — it is derived entirely from the process/operator side. Comparing the two reveals whether a process is paced correctly relative to what the customer actually requires.

### Takt Time

**Definition**: Takt time (from the German *Takt*, meaning rhythm, beat, or pulse) is the maximum allowable time per unit to produce a product in order to meet customer demand exactly, with no more and no less capacity than needed.

$$\text{Takt Time} = \frac{\text{Available Working Time per Period}}{\text{Customer Demand per Period}}$$

**Key Points**

- Available working time should reflect actual planned production time, net of scheduled breaks and planned downtime (e.g., shift changes) — not the full clock-time duration of a shift
- Takt time is a customer-demand-derived number; it changes whenever customer demand changes (a change in the denominator), or when available working time changes (e.g., adding/removing a shift, changing break policy)
- Takt time is not a target for how fast a process *can* run — it is the pace at which the *system as a whole* must average output to exactly satisfy demand, neither underproducing (creating shortages/expediting) nor overproducing (creating the overproduction waste central to Lean)

**Worked Example**: A plant operates one 8-hour shift (480 minutes), with 30 minutes of scheduled breaks, and daily customer demand is 225 units.

$$\text{Available Time} = 480 - 30 = 450 \text{ minutes}$$



$$\text{Takt Time} = \frac{450 \text{ min}}{225 \text{ units}} = 2.0 \text{ min/unit}$$

This means, on average, one unit must be completed every 2 minutes for the line to exactly match customer demand.

### Cycle Time

**Definition**: Cycle time is the actual elapsed time required to complete one full cycle of a process or operation — the time from when work begins on a unit at a given step until it is ready to move to the next step.

**Key Points**

- Cycle time is measured, not calculated from demand — it reflects the real, observed (or engineered/standard) duration of the work itself, including manual work content, machine processing time, and any inherent wait built into the process step
- In a multi-station line, each station typically has its own cycle time; the slowest station's cycle time (the bottleneck) determines the maximum output rate of the entire line, regardless of how fast other stations can run
- Cycle time can be reduced through work content reduction (eliminating unnecessary steps), work redistribution (rebalancing tasks across stations), automation, or improved methods — but unlike takt time, it is not automatically dictated by external demand

### The Central Comparison: Cycle Time vs. Takt Time

```mermaid
flowchart TD
    A[Compare Cycle Time to Takt Time] --> B{Cycle Time vs Takt Time}
    B -->|CT > TT| C[Bottleneck: Cannot Meet Demand - Understaffed/Undercapacity]
    B -->|CT = TT| D[Perfectly Balanced: Exactly Matches Demand]
    B -->|CT < TT much less| E[Overcapacity: Idle Time, Potential Overproduction Risk]
```

| Relationship | Interpretation | Typical Response |
| --- | --- | --- |
| Cycle Time > Takt Time | The process cannot keep pace with customer demand; this station is a bottleneck | Add capacity/labor, reduce work content, rebalance tasks to other stations, or investigate automation |
| Cycle Time = Takt Time | The process is precisely paced to customer demand — the theoretical ideal balance point | Maintain; monitor for demand or process drift |
| Cycle Time < Takt Time (substantially) | The process has more capacity than needed for current demand | Rebalance work from a bottleneck station to this one, or reduce staffing/resource allocation here (avoid producing ahead just because capacity exists — that reintroduces overproduction waste) |

### Line Balancing Using Takt Time

Takt time serves as the target benchmark against which every station in a multi-step process is evaluated and rebalanced, a practice called **line balancing**.

**Line Balancing Efficiency**

$$\text{Line Efficiency} = \frac{\sum \text{Cycle Times of All Stations}}{\text{Number of Stations} \times \text{Takt Time}}$$

**Key Points**

- The goal of line balancing is to distribute total work content across stations such that each station's cycle time is as close to (but not exceeding) takt time as possible, minimizing both bottlenecks and idle capacity
- A perfectly balanced line has every station operating at exactly takt time; in practice, some imbalance is normal and is addressed through cross-training (allowing operators to assist neighboring stations) or minor task reassignment
- The theoretical minimum number of stations required for a process is calculated as:

$$\text{Minimum Number of Stations} = \left\lceil \frac{\text{Total Work Content (sum of all task times)}}{\text{Takt Time}} \right\rceil$$

### Worked Line Balancing Example

**Scenario**: A five-station assembly process has the following measured cycle times, and the calculated takt time (from the earlier example) is 2.0 minutes/unit:

| Station | Cycle Time (min) | vs. Takt Time (2.0 min) |
| --- | --- | --- |
| 1 | 1.6 | Below takt — some idle capacity |
| 2 | 2.3 | **Above takt — bottleneck** |
| 3 | 1.9 | Slightly below takt |
| 4 | 1.4 | Below takt — significant idle capacity |
| 5 | 2.0 | Exactly at takt |

**Analysis**: Station 2, at 2.3 minutes, is the bottleneck — the entire line's actual output rate is capped at one unit per 2.3 minutes, not the desired 2.0-minute takt time, meaning the line as currently balanced cannot meet customer demand.

$$\text{Line Efficiency} = \frac{1.6 + 2.3 + 1.9 + 1.4 + 2.0}{5 \times 2.0} = \frac{9.2}{10.0} = 92\%$$

**Rebalancing action**: A portion of Station 2's work content is reassigned to Station 4 (which has 0.6 minutes of idle capacity relative to takt time), reducing Station 2's cycle time to approximately 2.0 minutes and increasing Station 4's to approximately 1.8 minutes — bringing every station at or below takt time and enabling the line to meet the demand-driven pace.

[Inference] This rebalancing assumes the work content at Station 2 is divisible and transferable to Station 4 without violating precedence constraints (some tasks must occur in a fixed sequence) or requiring retooling; real line-balancing exercises must account for these constraints, which can limit how freely work can be reassigned.

### Relationship to Heijunka, Kanban, and Pitch

**Key Points**

- Takt time is the foundational input to the Heijunka pitch calculation ($\text{Pitch} = \text{Container Quantity} \times \text{Takt Time}$), directly linking the pacing concept covered here to level scheduling design
- Kanban container sizing and card-count calculations implicitly assume the supplying process can sustain a cycle time at or below takt time; if cycle time exceeds takt time, no amount of Kanban card recalculation can compensate for the underlying capacity shortfall — the pull system will simply reveal chronic shortages until the bottleneck itself is resolved
- This is a direct expression of JIT's philosophy of exposing rather than masking problems: a Kanban system operating against a bottleneck process (cycle time > takt time) will visibly and persistently signal shortage, forcing attention to the root capacity constraint rather than allowing a buffer to hide it

### Distinguishing Takt Time from Related Time Metrics

| Metric | Definition | Derived From |
| --- | --- | --- |
| Takt Time | Required pace to exactly match customer demand | Customer demand ÷ available time |
| Cycle Time | Actual time to complete one unit at a given process/station | Direct measurement/observation of the process |
| Lead Time | Total elapsed time from order/material release to completion, including all wait/queue time | End-to-end value stream measurement |
| Processing Time | The pure value-adding work time within a cycle, excluding any embedded wait | Direct measurement, subset of cycle time |

**Key Points**

- Lead time is typically much longer than cycle time in traditional (non-Lean) environments, since lead time includes all the waiting, queueing, and transportation waste between value-adding steps — this gap is precisely what value stream mapping is designed to expose
- Confusing cycle time with lead time is a common practical error: a station's cycle time of 2 minutes says nothing directly about how long a unit sits waiting in queue before or after that station

### Example: Full Diagnostic Sequence

**Scenario**: A contract electronics manufacturer's customer increases order volume, requiring the production line's daily output to increase from 180 to 240 units within an unchanged 450-minute available working day.

1. **Recalculate takt time**:
   - Previous: $450/180 = 2.5$ min/unit
   - New: $450/240 = 1.875$ min/unit
2. **Compare to current cycle times**: The line's five stations currently have cycle times of 2.4, 2.3, 2.5, 2.0, and 2.2 minutes — all were previously at or below the old 2.5-minute takt time, but every single station now exceeds the new 1.875-minute takt time
3. **Diagnosis**: The line as currently designed cannot meet the new demand rate at any station — this is not a single-bottleneck rebalancing problem but a system-wide capacity shortfall
4. **Response options evaluated**: Add a sixth station to redistribute total work content across more stations (reducing average cycle time per station), add a second shift (increasing available working time and reducing the takt time requirement back toward feasibility), or invest in automation/method improvement to reduce total work content
5. **Selected solution**: The company adds a sixth station, redistributing the total work content (previously ~11.4 minutes across 5 stations) across 6 stations, achieving stations averaging approximately 1.9 minutes each — very close to the new 1.875-minute takt time, restoring the line's ability to meet demand

[Inference] The specific resolution chosen (adding a station vs. a shift vs. automation) is a business decision depending on capital cost, labor availability, and space constraints specific to each situation; the takt time recalculation and gap diagnosis process itself, however, is a standard and consistent methodology.

### Common Pitfalls

**Key Points**

- Treating takt time as a fixed, one-time calculation rather than recalculating it whenever customer demand or available working time changes
- Confusing cycle time with takt time — cycle time is what a process *does*; takt time is what the *customer requires*; conflating them obscures whether the line is actually capable of meeting demand
- Balancing a line to the current takt time without accounting for known future demand changes, requiring immediate rebalancing again shortly after implementation
- Attempting to run every station significantly faster than takt time under the assumption that "faster is always better," which produces overproduction waste and WIP buildup between stations rather than genuine benefit
- Ignoring precedence and sequencing constraints when reassigning work content during line balancing, proposing theoretically balanced solutions that are not physically executable

**Next Steps**

- Heijunka and Level Scheduling
- Kanban System Design and Card Calculation
- Line Balancing Methodologies
- Value Stream Mapping Methodology
- Lean Manufacturing Principles and Waste Categories
- Single-Minute Exchange of Die (SMED)
- Just-In-Time (JIT) Philosophy