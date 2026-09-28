## Kanban System Design and Card Calculation

### Definition and Purpose

Kanban is a visual, signal-based pull system used to control the flow and replenishment of materials and production between successive process steps, authorizing production or movement of a specific quantity only when a downstream consumption signal is received — rather than pushing material forward based on a forecast or centrally issued schedule. The word "kanban" (Japanese for "signboard" or "visual card") originally referred to physical cards, though modern implementations frequently use electronic signals, bins, or system-based triggers accomplishing the same function. Kanban system design encompasses both the conceptual pull mechanism and the specific quantitative calculations required to size the number of cards (or containers) needed to support a given production/consumption rate.

### The Pull Mechanism

```mermaid
flowchart LR
    C[Customer/Downstream Process Consumes] -->|Empty Container + Kanban Card Returned| P[Upstream Process]
    P -->|Authorization to Produce| PROD[Production Triggered]
    PROD -->|Full Container + Kanban Card| BUFFER[Kanban Buffer/Supermarket]
    BUFFER --> C
```

**Key Points**

- A Kanban card is only returned upstream when the downstream process actually consumes the material it authorized — the card is both an inventory record and a production/movement authorization simultaneously
- No production or movement occurs without an active Kanban signal — this "no card, no production" discipline is what enforces the pull (rather than push) behavior
- The number of Kanban cards in circulation for a given item directly caps the maximum WIP/inventory level for that item in the loop — this is a deliberate design constraint, not an incidental side effect

### Types of Kanban Signals

| Kanban Type | Mechanism | Common Use Case |
| --- | --- | --- |
| Production Kanban | Authorizes an upstream process to produce a specific quantity | Internal work-center-to-work-center replenishment |
| Withdrawal (Conveyance) Kanban | Authorizes movement of material from one location/process to another | Moving completed containers from a supplying process to a supermarket or point of use |
| Signal (Triangle) Kanban | Triggers production only when inventory reaches a reorder-point-like trigger level, typically for batch processes | Processes with significant setup times where continuous single-unit signaling is impractical |
| Supplier Kanban | Extends the pull signal to an external supplier, triggering replenishment shipment | JIT-integrated supplier relationships with frequent small deliveries |
| Electronic Kanban (e-Kanban) | System-generated signal (via ERP/MES) replacing physical cards | Modern digital manufacturing environments, especially across multiple sites or with electronic visibility requirements |

### Two-Bin (or Multi-Bin) Kanban Systems

A common physical implementation uses two (or more) standardized containers/bins per item: while one bin is being consumed, the other is either full (in reserve) or being replenished. When a bin empties, it (or its card) is returned as the signal to produce/replenish exactly one bin's worth of material.

```mermaid
flowchart TD
    A[Bin 1: In Use at Point of Consumption] -->|Empties| B[Bin 1 Returned as Signal]
    B --> C[Replenishment Triggered for Bin 1]
    D[Bin 2: Full, Staged as Backup] -->|Consumption Switches to Bin 2| E[Bin 2 In Use]
    C -->|Bin 1 Refilled| F[Bin 1 Becomes New Backup]
```

### Core Kanban Card Calculation

The fundamental Kanban sizing calculation determines the number of cards (and thus the total authorized inventory/WIP) needed to reliably support a given consumption rate while accounting for replenishment lead time and desired safety margin.

**Standard Kanban Formula**

$$N = \frac{D \times LT \times (1 + \alpha)}{C}$$

Where:

- $N$ = number of Kanban cards (containers) required
- $D$ = average demand rate per unit time (e.g., units per day)
- $LT$ = replenishment lead time (time from Kanban signal issuance to container refill, in the same time unit as $D$)
- $\alpha$ = safety factor (expressed as a decimal, e.g., 0.10 for 10% safety margin), covering demand variability and process uncertainty
- $C$ = container (bin) capacity — the standard quantity held per Kanban card/container

**Key Points**

- The result $N$ is always rounded up to the nearest whole number, since a fractional Kanban card is not a physically meaningful quantity
- The safety factor $\alpha$ plays a role analogous to safety stock in traditional inventory theory, but is applied at the Kanban-loop level rather than as a separately tracked stock
- Total authorized inventory for the item in this loop is: $\text{Max WIP} = N \times C$

### Worked Card Calculation Example

**Scenario**: A work center consumes an average of 240 units per day of a component. Replenishment lead time (time from signal to container being refilled and available) is 1.5 days. Container capacity is standardized at 40 units per container. A 15% safety factor is applied to cover normal demand variability.

$$N = \frac{240 \times 1.5 \times (1 + 0.15)}{40}$$



$$N = \frac{240 \times 1.5 \times 1.15}{40} = \frac{414}{40} = 10.35$$

Rounded up: **$N = 11$ Kanban cards/containers**

$$\text{Maximum WIP/Inventory} = 11 \times 40 = 440 \text{ units}$$

This means the system will never hold more than 440 units of this component in the loop, regardless of forecast — a hard, self-enforcing ceiling that traditional MRP-driven push replenishment does not inherently provide.

### Determining Container Size ($C$)

Container/bin size is itself a design decision balancing several considerations, not an arbitrary input:

**Key Points**

- Smaller containers reduce the maximum WIP and improve responsiveness (faster feedback when a problem occurs, since fewer units are "in flight" before detection), aligning with JIT's philosophy of minimal buffers
- Very small containers increase the frequency of material handling and Kanban card transactions, which has its own handling/labor cost
- Container size is often constrained by physical factors: standard packaging quantities, ergonomic handling limits, or point-of-use storage space at the consuming work center
- A common design guideline is to size containers so that no single container represents more than approximately 10% of the total daily demand [Inference: this is a commonly cited practitioner guideline rather than a universal mathematical requirement, and actual optimal sizing depends on the specific tradeoffs between handling frequency and WIP responsiveness in each environment]

### Number of Kanban Loops vs. Number of Cards Per Loop

**Key Points**

- A "Kanban loop" refers to the full cycle from a specific consuming process back to a specific supplying process for a specific item; a facility typically has many parallel Kanban loops, one per item/process pair
- Each loop's card count ($N$) is calculated independently using that loop's specific demand rate, lead time, and container size — there is no single facility-wide Kanban card count
- Loops with highly variable demand or unreliable replenishment lead times require careful attention to the safety factor $\alpha$, or may be poor candidates for pure Kanban control without first addressing the underlying variability (consistent with JIT's philosophy of exposing and resolving root causes rather than buffering around them)

### Determining Replenishment Lead Time ($LT$)

The lead time input to the Kanban formula must reflect the *actual, full* cycle time from signal to replenished availability, which is often longer than the pure processing time:

$$LT = T_{signal\_transmission} + T_{queue} + T_{setup} + T_{run} + T_{move}$$

**Key Points**

- Using only the machine run time (ignoring queue, setup, and transport time) systematically undersizes the Kanban count, leading to stockouts at the point of consumption
- Reducing $LT$ (through SMED setup reduction, layout improvement, or signal-transmission speed) directly reduces the required $N$ and therefore the WIP ceiling — this is the quantitative link between JIT's setup-reduction practices and Kanban sizing
- In electronic Kanban systems, signal transmission time approaches zero, removing one component of $LT$ that exists in manual card-based systems (e.g., physical card transport time back to the supplying process)

### Kanban Board Visual Management (Broader Application)

While originally developed for physical production replenishment, the Kanban *visual pull board* concept (columns representing workflow stages, cards representing work items, WIP limits per column) has been broadly adapted beyond manufacturing into software development and knowledge work, retaining the core principles of visualizing flow, limiting WIP, and pulling work only when downstream capacity is available.

```mermaid
flowchart LR
    A[To Do] --> B[In Progress - WIP Limit: 3]
    B --> C[Review - WIP Limit: 2]
    C --> D[Done]
```

[Inference] This generalized Kanban board application shares the pull/WIP-limit philosophy with manufacturing Kanban but does not use the same card-count formula described above, since it typically does not involve standardized physical container quantities.

### Integration with MRP/ERP Systems

**Key Points**

- Many modern ERP systems support electronic Kanban (e-Kanban) functionality, allowing Kanban signals to be generated, tracked, and reported within the same system used for MRP planning, bridging the push-planning and pull-execution paradigms
- MRP typically remains responsible for longer-horizon capacity and material feasibility planning (ensuring suppliers and capacity can support the aggregate demand rate $D$ used in the Kanban calculation), while the Kanban loop itself controls short-term execution timing
- Kanban card/loop parameters ($N$, $C$, $\alpha$) require periodic recalculation as demand rate $D$ or lead time $LT$ changes materially — a static Kanban design will become miscalibrated (too much WIP or too many stockouts) if underlying demand or lead time shifts significantly without a corresponding recalculation

### Example

**Scenario**: A manufacturer's final assembly line consumes an average of 180 sub-assemblies per day from an upstream fabrication cell, currently using a two-bin system with each bin holding 60 units. The company measures actual replenishment lead time (from bin-empty signal to bin refilled) at 1.2 days, and wants to apply a 20% safety factor given some day-to-day demand fluctuation.

$$N = \frac{180 \times 1.2 \times 1.20}{60} = \frac{259.2}{60} = 4.32 \rightarrow 5 \text{ cards}$$



$$\text{Maximum WIP} = 5 \times 60 = 300 \text{ units}$$

The company reviews this against its current (undesigned, informally grown) practice of holding approximately 480 units in buffer between the two processes — revealing that the informal buffer significantly exceeds what the calculated Kanban design requires. After implementing the 5-card system, WIP is deliberately reduced to the 300-unit ceiling; within the first two weeks, an intermittent fabrication cell tooling issue that had previously been masked by the larger buffer begins causing near-misses on stockout, surfacing a previously hidden reliability problem consistent with JIT's "expose problems by removing the water level" principle. The maintenance team addresses the tooling issue, after which the 5-card system operates reliably at the reduced WIP level.

[Inference] The specific reduction in WIP and the emergence of a previously hidden issue is illustrative of commonly reported Kanban implementation experiences; not every Kanban implementation surfaces a distinct problem of this kind, and outcomes depend on the specific process's pre-existing hidden variability.

### Common Pitfalls

**Key Points**

- Calculating $N$ using only nominal processing time rather than full replenishment lead time (including queue, setup, and transport time), resulting in undersized Kanban counts and chronic stockouts
- Setting the safety factor $\alpha$ arbitrarily high to avoid the discomfort of stockouts, which defeats Kanban's purpose of maintaining a tight, deliberately minimal WIP ceiling that exposes problems
- Failing to recalculate $N$ when demand rate or lead time changes materially, leaving a stale Kanban design that no longer matches actual operating conditions
- Applying Kanban to items or processes with highly unstable, unpredictable demand or unreliable supply without first addressing that instability, since Kanban's fixed-card design assumes reasonably stable, predictable consumption patterns
- Treating container size as fixed by historical packaging convention rather than actively evaluating the WIP-responsiveness vs. handling-frequency tradeoff it represents

**Next Steps**

- Just-In-Time (JIT) Philosophy
- Lean Manufacturing Principles and Waste Categories
- Single-Minute Exchange of Die (SMED) and setup reduction
- Heijunka and Level Scheduling
- Electronic Kanban (e-Kanban) system architecture
- Hybrid Push-Pull Planning Architectures
- Supermarket and Pull-System Layout Design