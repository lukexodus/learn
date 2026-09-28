## CONWIP and Paced Systems

### Overview

CONWIP (**CON**stant **W**ork-**I**n-**P**rocess) is a hybrid pull-control mechanism in which a fixed number of authorization cards (or an equivalent signal) circulate around an entire production line or segment, capping total work-in-process at a constant level rather than controlling inventory at each individual workstation as kanban does. A card is attached to a unit released at the line's first operation; when a finished unit exits the line at the last operation, its card is detached and returned to the front of the line, authorizing release of a new unit. Paced systems are a related class of flow-control mechanisms in which movement through the line is governed by a fixed **takt time** or **cycle time**, synchronizing every station to a common rhythm regardless of local card/bin signals.

### Key Points

- **CONWIP** controls WIP at the **system level** (single loop spanning the entire line), whereas classical kanban controls WIP at **each stage** individually (multiple loops, one per workstation pair).
- CONWIP cards are **generic** (not part-number specific in the simplest form), authorizing production of whatever is next in the sequence, whereas kanban cards are typically tied to a specific part number and container quantity.
- **Paced systems** (also called **takt-based** or **synchronized flow**) move all units through the line at a fixed interval; CONWIP is a WIP-cap mechanism and can operate with or without strict pacing — the two concepts are complementary, not identical.
- CONWIP is well suited to environments with **high product-mix variability** where maintaining a separate kanban loop per part number/station pair would be impractical or would proliferate too many card types.
- CONWIP is often classified as a **hybrid push-pull mechanism**: release at the front of the line is "pushed" in the sense that the scheduling sequence is predetermined (often MRP or a leveled schedule), but the *timing* of that release is "pulled," gated by card availability from a completed unit exiting.

### CONWIP vs. Kanban vs. Push (MRP) Comparison

| Dimension | Push (MRP) | Kanban | CONWIP |
| --- | --- | --- | --- |
| WIP control point | None inherent (schedule-driven) | Each station/stage individually | Entire line as one loop |
| Card/signal specificity | N/A (work order driven) | Part-number and container specific | Generic, sequence-position specific |
| Number of control loops | N/A | One per stage/part combination | One per line (or per family) |
| Best fit | Long lead-time, low-volume, complex BOM | Stable, repetitive, limited part variety per stage | High product mix, variable routing lengths, job shops |
| Sequencing flexibility | High (schedule can reorder freely) | Low (each stage pulls independently) | Moderate (release sequence fixed at line entry, WIP capped) |
| Response to bottleneck shift | Slow (replanning cycle) | Local — can cause upstream starvation if unmanaged | Global WIP cap naturally throttles the whole line to bottleneck pace |

### CONWIP Mechanics

**Basic control loop:**

```mermaid
flowchart LR
    CARD[Card Pool<br/>N cards total] -->|authorizes release| REL[Line Release<br/>Station 1]
    REL --> S2[Station 2]
    S2 --> S3[Station 3]
    S3 --> S4[Station 4]
    S4 --> EXIT[Finished Unit Exits]
    EXIT -->|card detached, returned| CARD
    SCHED[Backlog / Sequence List<br/>MRP or leveled schedule] -.determines next part.-> REL
```

The number of cards $N$ in circulation directly determines the maximum WIP permitted in the loop. Using **Little's Law**, the relationship between WIP, throughput, and cycle time governs CONWIP sizing:

$$WIP = TH \times CT$$

Where $WIP$ = work in process (units), $TH$ = throughput rate (units/time), and $CT$ = average cycle time per unit (time).

Rearranged to size the card count for a target throughput:

$$N = \frac{TH_{target} \times CT_{avg}}{1}$$

In practice, a safety margin is added:

$$N = TH_{target} \times CT_{avg} \times (1 + \beta)$$

Where $\beta$ is a buffer factor (commonly 10–20%) accounting for variability in processing times and unplanned stoppages.

**Sizing procedure:**

1. Measure or estimate average cycle time through the full loop ($CT_{avg}$) under normal operating conditions.
2. Determine desired throughput rate ($TH_{target}$) from demand/takt requirements.
3. Calculate baseline card count via Little's Law.
4. Add a buffer for variability (queueing theory suggests higher $\beta$ when process time variance is high, per the VUT equation relating variability, utilization, and time).
5. Pilot at calculated $N$, monitor actual cycle time and throughput, adjust $N$ iteratively — too high a card count re-introduces excess WIP (defeating the purpose), too low starves downstream stations.

### Paced Systems and Takt Time

**Takt time** is the rate at which a unit must be completed to match customer demand:

$$Takt = \frac{Available\ Production\ Time}{Customer\ Demand\ Rate}$$

In a **paced** line, every station is designed (via line balancing) to complete its assigned work content within one takt interval, and a common pacing mechanism (conveyor movement, a timed signal, or an andon-based rhythm) advances all units simultaneously, station cycle time by station cycle time.

- **Rigid pacing** (fixed conveyor speed): guarantees synchronization but is intolerant of station-to-station variability — a single slow station stalls the whole line unless buffer positions exist.
- **Flexible pacing** (each station has slight buffer, target rhythm enforced via visual signal/andon rather than mechanical conveyor): tolerates minor variability while preserving overall rhythm.

CONWIP and pacing are **complementary but distinct**:

- A line can be CONWIP-controlled (fixed total WIP cap) without being strictly paced (stations run at their own local rate, gated only by the overall card cap and local queue availability).
- A line can be paced (fixed takt) without formal CONWIP cards, if station buffers are simply sized to a fixed maximum by design.
- Many lean implementations combine both: a paced line to enforce rhythm/line balance, with a CONWIP loop as the WIP-cap safety mechanism preventing buildup when a station's actual cycle time drifts above takt.

### Extended CONWIP Variants

- **POLCA (Paired-cell Overlapping Loops of Cards with Authorization)**: A hybrid combining CONWIP-like card loops with MRP-generated high-level scheduling; commonly used in high-mix, low-volume, custom job-shop environments where full kanban is impractical but pure MRP dispatch causes excessive WIP. Cards are paired between adjacent cell pairs rather than spanning the entire line, giving more localized control than classical CONWIP while retaining generic (non-part-specific) authorization.
- **Generic Kanban / GKCS (Generalized Kanban Control System)**: A theoretical hybrid blending kanban's part-specific signaling with CONWIP's WIP-cap philosophy, studied extensively in queueing-theoretic production control literature.
- **Base Stock Control**: Related pull mechanism authorizing replenishment order the instant a unit is consumed (rather than waiting for container-level triggers), often compared against CONWIP in analytical throughput/WIP studies.

### Worked Example

A machine shop produces custom brackets in 15 variants sharing a common 5-station routing (cut → drill → deburr → weld → inspect). Because kanban would require 15 separate card sets per station-pair (75 total loops), the shop adopts CONWIP instead.

- Measured average cycle time through all 5 stations: $CT_{avg} = 3.2$ hours.
- Target throughput to meet demand: $TH_{target} = 12$ units/hour.
- Baseline card count: $N = 12 \times 3.2 = 38.4 \approx 39$ cards.
- Applying a 15% variability buffer: $N = 39 \times 1.15 \approx 45$ cards.

The shop releases work at Station 1 only when a card is available (45 in circulation), regardless of which of the 15 variants is next in the sequence list (sequence determined by a leveled MRP-derived schedule). As a card returns from a finished unit exiting inspection, the next queued job is released. Over several weeks, actual average cycle time is monitored; if it consistently exceeds 3.2 hours (signaling the line is running slower than assumed), the card count is recalculated downward to prevent WIP creep, or bottleneck capacity is investigated.

### Common Pitfalls

- Setting the card count too high, which effectively recreates uncontrolled push-system WIP buildup and defeats CONWIP's purpose.
- Ignoring Little's Law recalibration — card counts set once during initial rollout become stale as demand, product mix, or process capability change.
- Assuming CONWIP eliminates the need for sequencing logic — CONWIP controls *how much* WIP is in the system, not *what order* jobs run in; a separate dispatch/sequencing rule (often MRP-derived) is still required at the release point.
- Applying rigid mechanical pacing to a line with highly variable manual operation times without adequate station buffers, causing frequent full-line stoppages.
- Confusing CONWIP with kanban in cross-functional discussions — CONWIP's single-loop, generic-card design is fundamentally different from kanban's per-stage, part-specific design, and the sizing math, failure modes, and best-fit environments differ accordingly.

### Related Topics

- Little's Law and queueing theory in production control
- POLCA and hybrid card-based control for high-mix job shops
- Takt time calculation and line balancing
- Kanban card sizing formulas
- Bottleneck management and Theory of Constraints (Drum-Buffer-Rope)
- Andon systems and visual pacing signals
- Hybrid Push-Pull Systems and MRP Integration