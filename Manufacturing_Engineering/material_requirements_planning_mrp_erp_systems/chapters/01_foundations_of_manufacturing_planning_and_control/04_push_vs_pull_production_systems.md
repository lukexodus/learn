## Push vs Pull Production Systems


### Introduction

Every production system must answer a basic control question: **what authorizes work to start?** Two fundamentally different answers define the push and pull paradigms.

- **Push system**: Production is authorized by a **schedule computed in advance** from forecasts and orders. Work is released to a stage because the plan says it should be done, and output is *pushed* to the next stage regardless of whether that stage is ready for it. MRP is the archetypal push system.
- **Pull system**: Production is authorized by a **signal from a downstream process** indicating that material has been consumed. Work is released only to *replace* what was used, so output is *pulled* through the system by actual demand. Kanban is the archetypal pull system.

The distinction concerns **control logic**, not physical direction of material flow. In both systems, material moves from upstream to downstream. What differs is the direction of the **authorization to produce**.

**Key Points**

- **Push** = schedule-driven (time-based); release is decided by a central plan.
- **Pull** = consumption-driven (event-based); release is decided locally by a downstream signal.
- Push controls **release** and lets WIP float; pull controls **WIP** and lets release float.
- Neither is universally superior. Most real plants use a **hybrid**: MRP for planning and material visibility, pull for execution.
- Behavior and performance claims depend on demand stability, product mix, setup times, and lead-time variability, and vary by implementation.

---

### Definitions and Formal Characterization

**Push**

A production authorization is issued at time $t$ according to a schedule:

$$\text{Release}_j = \text{Due date}_j - \text{Planned lead time}_j$$

The release date is **independent of the current state of the downstream stage**. If the downstream stage is congested, the released work simply queues.

**Pull**

A production authorization is issued when a downstream **consumption event** occurs:

$$\text{Authorization}_j = f(\text{downstream withdrawal})$$

The release date is **dependent on the state of the downstream stage**. If the downstream stage stops consuming, the upstream stage stops producing once its buffer is full.

**WIP behavior**

| System | What is controlled | What floats |
| --- | --- | --- |
| Push | Release timing and quantity (rate of input) | WIP level |
| Pull | WIP level (number of cards or buffer size) | Release timing |

This is the key operational insight: pull systems **cap WIP** by design; push systems do not.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 470" width="900" height="470" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Push vs Pull Information and Material Flow (svg_diagram)</title>
<rect x="0" y="0" width="900" height="470" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold">Push vs Pull Information and Material Flow (svg_diagram)</text>

<text x="450" y="60" text-anchor="middle" font-weight="bold">PUSH (schedule-driven)</text>

<rect x="320" y="72" width="260" height="44" rx="6" fill="`#e8f1fb`" stroke="`#4a78b5`" />

<text x="450" y="99" text-anchor="middle">Central schedule (MRP / MPS)</text>

<rect x="60" y="160" width="150" height="55" rx="6" fill="`#dff0df`" stroke="`#4f9a4f`" />

<text x="135" y="192" text-anchor="middle">Stage 1</text>

<rect x="375" y="160" width="150" height="55" rx="6" fill="`#dff0df`" stroke="`#4f9a4f`" />

<text x="450" y="192" text-anchor="middle">Stage 2</text>

<rect x="690" y="160" width="150" height="55" rx="6" fill="`#dff0df`" stroke="`#4f9a4f`" />

<text x="765" y="192" text-anchor="middle">Stage 3</text>

<line x1="210" y1="187" x2="375" y2="187" stroke="#333" marker-end="url(#m1)" />

<line x1="525" y1="187" x2="690" y2="187" stroke="#333" marker-end="url(#m1)" />

<text x="292" y="180" text-anchor="middle" font-size="11">material</text>

<text x="607" y="180" text-anchor="middle" font-size="11">material</text>

<line x1="400" y1="116" x2="150" y2="160" stroke="`#c0392b`" stroke-dasharray="4 3" marker-end="url(#m2)" />

<line x1="450" y1="116" x2="450" y2="160" stroke="`#c0392b`" stroke-dasharray="4 3" marker-end="url(#m2)" />

<line x1="500" y1="116" x2="750" y2="160" stroke="`#c0392b`" stroke-dasharray="4 3" marker-end="url(#m2)" />

<text x="450" y="245" text-anchor="middle" font-size="11" fill="`#c0392b`">Release authorizations issued from the plan to every stage independently</text>

<line x1="40" y1="270" x2="860" y2="270" stroke="#999" stroke-dasharray="6 4" />

<text x="450" y="300" text-anchor="middle" font-weight="bold">PULL (consumption-driven)</text>

<rect x="60" y="330" width="150" height="55" rx="6" fill="`#fbecd9`" stroke="`#c98a3d`" />

<text x="135" y="362" text-anchor="middle">Stage 1</text>

<rect x="375" y="330" width="150" height="55" rx="6" fill="`#fbecd9`" stroke="`#c98a3d`" />

<text x="450" y="362" text-anchor="middle">Stage 2</text>

<rect x="690" y="330" width="150" height="55" rx="6" fill="`#fbecd9`" stroke="`#c98a3d`" />

<text x="765" y="362" text-anchor="middle">Stage 3</text>

<line x1="210" y1="352" x2="375" y2="352" stroke="#333" marker-end="url(#m1)" />

<line x1="525" y1="352" x2="690" y2="352" stroke="#333" marker-end="url(#m1)" />

<line x1="690" y1="372" x2="525" y2="372" stroke="`#c0392b`" stroke-dasharray="4 3" marker-end="url(#m2)" />

<line x1="375" y1="372" x2="210" y2="372" stroke="`#c0392b`" stroke-dasharray="4 3" marker-end="url(#m2)" />

<text x="607" y="396" text-anchor="middle" font-size="11" fill="`#c0392b`">signal</text>

<text x="292" y="396" text-anchor="middle" font-size="11" fill="`#c0392b`">signal</text>

<text x="450" y="440" text-anchor="middle" font-size="11" fill="`#c0392b`">Production signals travel upstream from actual consumption; solid arrows are material</text>

</svg>

---

### Push Systems in Depth

#### Operating logic

1. Forecasts and customer orders are consolidated into a master schedule.
2. MRP explodes the schedule through the BOM, nets against inventory, and offsets by planned lead time.
3. Planned orders are released to the shop floor and to suppliers **on schedule**.
4. Each stage processes what it receives and passes it downstream.

```mermaid
flowchart LR
    F[Forecast and orders] --> M[MPS]
    M --> R[MRP explosion and offsetting]
    R --> P1[Release order: Stage 1]
    R --> P2[Release order: Stage 2]
    R --> P3[Release order: Stage 3]
    P1 --> P2
    P2 --> P3
    P3 --> C[Finished goods]
    C -.->|actual vs plan feedback| M
```

#### Characteristics

| Aspect | Push Behavior |
| --- | --- |
| Trigger | Time (schedule) |
| Information source | Forecast and planned lead times |
| Control locus | Central planning |
| WIP | Uncapped; grows with release rate exceeding throughput |
| Lead time | Emerges from queues; often padded in planning parameters |
| Response to disruption | Requires replanning; downstream congestion is not automatically detected |
| Visibility | High: future requirements are computed and shared with suppliers |
| Suited to | Variable demand, complex structures, long lead times, make-to-order |

#### Strengths

- **Forward visibility**: MRP produces time-phased plans for materials, capacity, and purchasing.
- **Handles complexity**: Deep BOMs, many components, and many end items can be managed centrally.
- **Handles demand variability and change**: Schedules can be revised when forecasts or orders change.
- **Supports long-lead purchasing**: Suppliers receive advance schedules.
- **Enables capacity and financial planning**: Load and cost projections come from the same calculation.

#### Weaknesses

- **Forecast dependence**: Errors propagate to every dependent item.
- **Fixed-lead-time assumption**: Standard MRP uses planned lead times that do not respond to actual congestion, which can create a feedback loop (queues lengthen, planners lengthen lead times, releases move earlier, queues lengthen further). [Inference: this "lead time syndrome" is widely described in the literature but severity varies by plant.]
- **Infinite-capacity planning step**: MRP does not, by itself, check capacity when releasing; overload is discovered afterward through CRP or on the floor.
- **WIP accumulation and inventory**: Work released early sits in queues.
- **Nervousness**: Small changes at the top cascade into many rescheduling messages.
- **Data dependency**: Accurate BOM, routing, inventory, and lead-time data are required.

---

### Pull Systems in Depth

#### Operating logic

1. A downstream process **consumes** material from a defined buffer (a container, a bin, a marked floor space, a supermarket).
2. The consumption generates a **signal** (card, empty container, electronic message, empty square).
3. The signal authorizes the **upstream** process to produce or deliver exactly what was consumed.
4. The upstream process produces only when it receives a signal, and stops when its output buffer is full.

```mermaid
flowchart RL
    C[Customer demand] -->|withdraws finished goods| FG[Finished goods buffer]
    FG -->|empty container or card| S3[Stage 3 production]
    S3 -->|withdraws from WIP buffer| B2[Buffer 2]
    B2 -->|empty container or card| S2[Stage 2 production]
    S2 -->|withdraws from WIP buffer| B1[Buffer 1]
    B1 -->|empty container or card| S1[Stage 1 production]
    S1 -->|replenishes| B1
    S2 -->|replenishes| B2
    S3 -->|replenishes| FG
```

#### Characteristics

| Aspect | Pull Behavior |
| --- | --- |
| Trigger | Consumption event (signal) |
| Information source | Actual downstream usage |
| Control locus | Local, at each stage |
| WIP | Capped by number of cards or buffer capacity |
| Lead time | Bounded and more predictable when WIP is capped |
| Response to disruption | Downstream stoppage halts upstream automatically once buffers fill |
| Visibility | Low beyond the immediate buffer; no long-range plan by itself |
| Suited to | Stable, repetitive demand; high volume; low variety; short setups; reliable flow |

#### Strengths

- **WIP control**: Limits inventory between stages.
- **Simplicity**: Visual signals reduce planning and data overhead.
- **Self-regulation**: Overproduction is prevented by buffer limits.
- **Problem exposure**: Low buffers surface quality, breakdown, and setup problems quickly. This is the "lower the water level to expose the rocks" principle.
- **Shorter, more predictable lead times**: A consequence of Little's Law (below) when WIP is bounded.
- **Reduced reliance on forecast accuracy at the shop-floor level**.

#### Weaknesses

- **Limited advance visibility**: Pull reacts to consumption and does not, by itself, plan materials or capacity ahead.
- **Sensitive to demand variability and mix**: Wide swings in volume or mix require larger buffers or re-sized card counts.
- **Assumes short setups and stable processes**: Large changeovers force large lots, which undermine pull.
- **Poor fit for low-volume, high-variety, or make-to-order items**: Buffers for many rarely used items are uneconomic.
- **Supplier lead time constraints**: Long external lead times cannot be covered by a small kanban loop without planning support.

---

### Little's Law and the WIP Relationship

Little's Law relates average WIP, throughput, and flow time in a stable system:

$$WIP = TH \times CT$$

where $WIP$ is the average work in process, $TH$ is the average throughput rate, and $CT$ is the average cycle time (flow time). Rearranged:

$$CT = \frac{WIP}{TH}$$

**Implication for push vs pull**

- In a **push** system with a fixed release rate, if throughput falls (for example, a breakdown), WIP rises and cycle time rises. WIP is not bounded.
- In a **pull** system with a WIP cap, if throughput falls, WIP stays at its cap and the upstream stage stops. Cycle time is bounded by $CT = WIP_{cap} / TH$, and it rises only as far as throughput falls.

**Example**

A line completes $TH = 20$ units per hour with an average of $WIP = 100$ units.

$$CT = \frac{100}{20} = 5 \text{ hours}$$

If a pull cap of $WIP = 60$ is imposed and throughput holds at 20 per hour, then $CT = 60/20 = 3$ hours. If throughput drops to 10 per hour, the cap keeps $WIP = 60$ and $CT = 6$ hours. Under an uncapped push release of 20 per hour, WIP would grow without bound until the release is corrected.

Little's Law holds for a system in steady state and requires consistent definitions of boundaries. It is a relationship, not a control policy; the pull system uses the cap to implement the control.

---

### Kanban: The Canonical Pull Mechanism

**Kanban** (Japanese for "signboard" or "card") is the signaling technique most associated with pull. Originating in Toyota's production system, it uses cards or equivalent signals to authorize production and movement.

#### Card types

| Card Type | Function |
| --- | --- |
| Production kanban | Authorizes the upstream process to produce a specified quantity of a specified item |
| Withdrawal (move) kanban | Authorizes a container of parts to be moved from an upstream buffer to a downstream process |
| Signal kanban | Triggers a batch production run when the buffer falls to a trigger level (used for processes with setups) |
| Supplier kanban | Authorizes replenishment from an external supplier |

#### Loop mechanics (two-card system)

1. The downstream process takes a full container from the upstream supermarket and removes the **withdrawal kanban** attached to it.
2. The withdrawal kanban travels to the upstream process and is attached to a replacement full container.
3. The **production kanban** that was on the container in the supermarket is detached and posted at the upstream process's board.
4. Upstream production starts only for production kanbans on the board, in board sequence.

#### Number of kanbans

The standard sizing formula for a single loop:

$$N = \frac{D \cdot (L_w + L_p)\,(1 + \alpha)}{C}$$

where:

- $N$ is the number of kanban cards (containers) in the loop, rounded up
- $D$ is the demand rate (units per unit time)
- $L_w$ is the waiting time of a card before production starts
- $L_p$ is the processing time per container plus transport
- $\alpha$ is a policy or safety factor (for example, 0.10)
- $C$ is the container capacity (units per container)

Common simplified form:

$$N = \left\lceil \frac{D \cdot L \cdot (1 + \alpha)}{C} \right\rceil$$

with $L$ the total replenishment lead time.

**Example**

Demand is $D = 240$ units per hour. Replenishment lead time, including waiting, processing, and transport, is $L = 0.5$ hours. Container capacity is $C = 20$ units. Safety factor is $\alpha = 0.10$.

$$N = \left\lceil \frac{240 \times 0.5 \times 1.10}{20} \right\rceil = \left\lceil \frac{132}{20} \right\rceil = \lceil 6.6 \rceil = 7$$

Seven kanban cards circulate. The maximum inventory in the loop is $7 \times 20 = 140$ units, which is the upper WIP bound.

**Rules commonly associated with kanban**

1. The downstream process withdraws only what it needs, when it needs it.
2. The upstream process produces only what was withdrawn.
3. Defective parts are not passed downstream.
4. The number of kanbans is minimized over time.
5. Kanban is used to fine-tune production; it is not a planning tool for large demand swings.

**Prerequisites** (commonly cited): stable and leveled schedule, short setup times, reliable equipment, high quality, standardized containers and quantities, and disciplined adherence to rules.

**Kanban and MRP data**

Kanban loops are usually configured in ERP as a **replenishment strategy** on the item or on the control cycle, with the number of cards, container size, and supply source (in-house production, transfer, or external procurement) held in master data. Details and terminology vary by vendor.

---

### Other Pull-Type and Hybrid Mechanisms

#### CONWIP (Constant Work In Process)

A **card-based or count-based WIP cap on an entire line or routing**, rather than at each stage. A new job is released into the line only when a job completes and leaves it.

$$WIP_{line} = K \quad \text{(constant)}$$

- Simpler than stage-by-stage kanban.
- Works in routings with varying job types, including some job shop and make-to-order settings.
- Requires a **released-job sequence** (often from MRP or a schedule) to decide *which* job enters next.
- The cap $K$ is often set using Little's Law: $K \approx TH^{*} \times CT^{*}$ with target throughput and cycle time.

CONWIP is often described as a **hybrid**: the release *sequence* is push (schedule-driven), while the release *timing* is pull (completion-driven).

#### Drum-Buffer-Rope (DBR)

From the Theory of Constraints. The **drum** is the constraint's schedule (the pace-setter); the **buffer** is time-protection placed before the constraint (and shipping); the **rope** is the release signal tying raw-material release to the constraint's consumption rate.

- The rope acts as a pull signal from the bottleneck to the gate.
- Non-constraint resources are not scheduled individually; they follow the release.
- Time buffers are commonly sized as a fraction of lead time. [Inference: sizing rules vary by author and implementation.]

```mermaid
flowchart LR
    G[Material release gate] --> A[Non-constraint A]
    A --> B[Non-constraint B]
    B --> BUF[Time buffer]
    BUF --> X[Constraint resource - the drum]
    X --> D[Downstream]
    D --> S[Shipping buffer and shipping]
    X -.->|rope: release signal| G
```

#### Demand-Driven MRP (DDMRP)

A methodology that combines MRP-style planning with **strategically positioned decoupling buffers** sized from demand variability, lead time, and item characteristics. Replenishment is triggered by **net flow position** relative to buffer zones (green, yellow, red) rather than by forecast-driven net requirements everywhere.

$$\text{Net flow position} = \text{On-hand} + \text{On-order} - \text{Qualified spike demand}$$

Buffer profiles (top of red, yellow, and green) are derived from average daily usage, decoupled lead time, and variability and lead-time factors. Adoption results vary by context; published claims should be evaluated case by case.

#### Base-stock and order-up-to policies

Replenishment signals restore inventory position to a target level:

$$\text{Order quantity} = S - \text{Inventory position}$$

This pull-type policy is common in distribution and finished-goods replenishment.

#### Make-to-order with pull sequencing (for example, heijunka)

**Heijunka** (production leveling) smooths volume and mix into a repeating pattern so that pull systems can operate under fluctuating demand. A **heijunka box** distributes kanban cards by time slot to define the production sequence.

---

### Push-Pull Boundary (Decoupling Point)

Many supply chains are neither purely push nor purely pull. The **push-pull boundary** (also called the **decoupling point** or **customer order penetration point**) is the stage at which control changes from forecast-driven (push) upstream to order-driven (pull) downstream.

```mermaid
flowchart LR
    RM[Raw material purchase] --> FAB[Component fabrication]
    FAB --> SUB[Subassembly]
    SUB --> FA[Final assembly]
    FA --> SH[Shipping]
    subgraph PUSH[Push: forecast-driven, build to stock]
        RM
        FAB
        SUB
    end
    subgraph PULL[Pull: customer-order-driven]
        FA
        SH
    end
    SUB -.->|push-pull boundary: stocked subassemblies| FA
```

| Strategy | Push-Pull Boundary | Upstream (Push) | Downstream (Pull) |
| --- | --- | --- | --- |
| Make-to-stock (MTS) | At finished goods | Everything | Customer withdraws from stock |
| Assemble-to-order (ATO) | At component or module inventory | Purchase, fabrication, subassembly | Final assembly triggered by order |
| Make-to-order (MTO) | At raw material or purchased parts | Purchasing of stock materials | Fabrication and assembly by order |
| Engineer-to-order (ETO) | At design or before | Little or none | Design and build per order |

**Choosing the boundary**

- Move the boundary **downstream** (toward the customer) for **short delivery lead times** and stable, forecastable demand: more stock, faster response.
- Move the boundary **upstream** (toward suppliers) for **high variety and volatile demand**: less stock risk, longer delivery lead time.
- Positioning at a **point of commonality** (for example, a generic subassembly shared by many end items) exploits demand pooling to reduce variability.

**Risk pooling effect** (intuition): for $n$ independent demand streams with equal standard deviation $\sigma$, holding stock at a common upstream point faces standard deviation $\sqrt{n}\,\sigma$ instead of $n\,\sigma$ if held separately for each stream, so required safety stock scales with $\sqrt{n}$ rather than $n$. This assumes independence and comparable lead times.

---

### Comparative Analysis

| Dimension | Push | Pull |
| --- | --- | --- |
| Authorization | Schedule (time) | Consumption signal (event) |
| Basis | Forecast and planned orders | Actual downstream usage |
| Control variable | Release rate | WIP level |
| WIP | Uncapped | Capped |
| Planning horizon | Long; computes future requirements | Short; reacts to current consumption |
| Information system | MRP/ERP, master data heavy | Visual signals, light data |
| Lead time | Planned (fixed parameter) | Result of capped WIP; shorter and more stable when the system is stable |
| Inventory | Tends to be higher (early releases, safety stock) | Tends to be lower (buffer caps) |
| Response to demand change | Replan and reissue | Buffer depletion triggers automatically, within buffer sizing |
| Response to disruption | Congestion builds silently | Upstream stops when buffers fill; problem is visible |
| Demand suitability | Variable, lumpy, seasonal, long lead time | Stable, repetitive, high volume |
| Product suitability | High variety, complex BOMs, low volume | Low variety, standard products |
| Setup sensitivity | Tolerates larger lots | Requires short setups |
| Supplier coordination | Advance schedule | Replenishment signals; often needs forward schedule as well |
| Risk | Overproduction, obsolescence, shortages of wrong items | Stockouts if demand exceeds buffers; instability under high variability |
| Typical tools | MRP, MRP II, APS | Kanban, CONWIP, DDMRP buffers, base stock |

**Performance implications** (general tendencies; actual results vary by implementation)

| Outcome | Tendency in Push | Tendency in Pull |
| --- | --- | --- |
| Inventory investment | Higher | Lower |
| Manufacturing lead time | Longer, more variable | Shorter, more predictable |
| Service level under stable demand | Adequate with good data | High |
| Service level under volatile demand | Manageable with replanning and safety stock | Risk of stockouts unless buffers are enlarged |
| Planning effort | High | Low at execution; planning still needed for capacity and suppliers |

---

### Worked Example: Same Line, Push vs Pull

**Setup**: Three-stage serial line. Each stage processes 10 units per hour when running. Demand at the end is 10 units per hour. Stage 2 experiences a 2-hour breakdown.

**Push behavior**

- Stage 1 continues to be released 10 units per hour per the schedule and passes output to Stage 2.
- During the 2-hour breakdown, Stage 2 processes nothing; Stage 1 output accumulates: $2 \times 10 = 20$ extra units in the queue in front of Stage 2.
- After repair, Stage 2 has a backlog of 20 units plus continuing arrivals of 10 per hour. With a capacity of 10 per hour it cannot clear the backlog. The queue persists until schedule adjustments or overtime.
- Downstream Stage 3 starves during the breakdown and then receives a steady 10 per hour with a delay equal to the backlog time.

$$\text{Backlog clearance time} = \frac{\text{Backlog}}{\text{Capacity} - \text{Arrival rate}} = \frac{20}{10 - 10} = \infty$$

With capacity exactly equal to the arrival rate, the backlog never clears without extra capacity. With capacity 12 per hour it would clear in $20 / (12 - 10) = 10$ hours.

**Pull behavior** (buffer cap of 10 units between stages)

- When Stage 2 breaks down, its input buffer fills (10 units), after which Stage 1 stops producing (its output buffer is full). No further WIP accumulates.
- Stage 3 continues to draw from the buffer between Stage 2 and Stage 3 until it empties, then starves.
- After repair, Stage 2 resumes, refills its downstream buffer, and Stage 1 restarts as space opens. Backlog is limited to the buffer size (10 units), and total WIP never exceeds the cap.

**Comparison**

| Metric | Push | Pull |
| --- | --- | --- |
| Peak WIP before Stage 2 | 20 units above normal and growing | Capped at 10 |
| Upstream response | Continues producing | Stops automatically |
| Visibility of the problem | Queue builds; may not be noticed until late | Upstream stoppage makes the issue visible immediately |
| Lost output at Stage 1 | None (but excess WIP created) | Stage 1 idles (capacity is not the bottleneck, so this loss is acceptable) |

This example reflects general behavior in a simplified serial line; real outcomes depend on layout, buffer sizes, and recovery capacity.

---

### Integrating Push and Pull: Hybrid Architectures

A common and effective pattern is **MRP for planning, pull for execution**:

| Function | Provided By |
| --- | --- |
| Long-range demand, capacity, and supplier planning | MRP / S&OP (push) |
| Master schedule and leveled build plan | MPS and heijunka (push) |
| Shop-floor release and replenishment | Kanban, CONWIP (pull) |
| Supplier long-term schedules and forecasts | MRP-generated schedules (push) |
| Supplier day-to-day replenishment | Supplier kanban or vendor-managed inventory (pull) |

**Integration techniques**

1. **Kanban items marked in the MRP item master**: MRP still calculates future requirements for these items but does not create planned orders for them, or it creates them only for capacity and supplier visibility. The kanban loop handles the actual replenishment.
2. **Planning bills and pull-through for repetitive families**: The MPS is stated as a rate; the line pulls components using kanban.
3. **Back-flushing**: Component consumption is recorded automatically when finished units are reported complete, reducing transaction volume in pull lines.
4. **Card-count adjustment driven by MRP**: Periodically resize kanban quantities based on the average demand from the master schedule and observed lead times.
5. **Supplier scheduling**: Suppliers receive MRP-based forecasts for capacity planning and kanban-based signals for daily shipment quantities.

```mermaid
flowchart TD
    A[Demand forecast and orders] --> B[S&OP and MPS: leveled rate]
    B --> C[MRP: material and capacity visibility, supplier schedules]
    C --> D[Suppliers: forward schedule for planning]
    B --> E[Line pull: kanban, CONWIP, or DDMRP buffers]
    E --> F[Actual consumption signals]
    F --> G[Replenishment of components and subassemblies]
    F -.->|actual usage feedback| C
    G --> H[Finished goods]
```

**Selection guidance**

| Condition | Favors Push (MRP) | Favors Pull (Kanban or similar) |
| --- | --- | --- |
| Demand pattern | Lumpy, seasonal, project-based | Stable, repetitive |
| Product variety | High | Low to moderate |
| Volume per item | Low | High |
| Setup times | Long | Short (or reducible) |
| BOM structure | Deep, complex | Shallow, standardized |
| Lead-time variability | High | Low |
| Supplier lead time | Long | Short, or supply through planned schedule with kanban at the last stage |
| Process reliability | Variable | High |
| Customer lead-time requirement | Longer allowed | Short required |

---

### ERP and MRP Implementation Considerations

**Configuration elements**

| Element | Push (MRP) | Pull (Kanban and related) |
| --- | --- | --- |
| Item planning method | MRP-driven, net requirements, lot size procedure | Kanban replenishment, reorder-level, or buffer-based |
| Release mechanism | Planned order conversion to production or purchase orders | Kanban signal, container status change, or electronic trigger |
| Lead time | Planned lead time in item or routing master | Replenishment lead time used in kanban sizing |
| Card or container data | Not applicable | Container size, number of kanbans, supply area, supply source |
| Repetitive or rate-based production | Planning by rate and period (repetitive manufacturing mode) | Line rate and takt-based schedules |
| Completion reporting | Order confirmation by operation | Back-flush upon finished-good receipt |

Terminology and functionality differ by ERP product and version. Many ERPs offer kanban or lean modules that coexist with standard MRP in one plant.

**Kanban size review**

Kanban counts should be reviewed periodically as demand and lead times change:

$$N_{\text{new}} = \left\lceil \frac{D_{\text{new}} \cdot L_{\text{observed}} \cdot (1 + \alpha)}{C} \right\rceil$$

**Data required**

- Push: accurate BOM, routing, inventory, planned lead times, lot-size rules, safety stock, and time fences.
- Pull: stable daily rate, container standardization, card or signal integrity, defined supermarket locations, and supply routes.

---

### Metrics for Evaluating Push and Pull Performance

| Metric | Definition | Use |
| --- | --- | --- |
| WIP level | Average units in process | Compare capped and uncapped systems |
| Manufacturing lead time | Average time from release to completion | Track flow performance |
| Throughput | Units completed per period | Check output |
| Inventory turns | $\text{COGS} / \text{Average inventory}$ | Overall inventory efficiency |
| On-time delivery | Orders shipped on or before promise date / total orders | Service |
| Stockout frequency | Number of stockouts per period | Buffer adequacy in pull |
| Schedule adherence | Orders completed as scheduled / total scheduled | Push plan quality |
| Kanban card count changes | Number and reason for card adjustments | Loop stability |
| Expedite count | Orders expedited per period | Indicator of push planning strain or pull buffer shortage |
| Buffer penetration (DDMRP) | Portion of buffer consumed | Early-warning signal |

---

### Common Pitfalls and Misconceptions

| Pitfall | Explanation | Remedy |
| --- | --- | --- |
| "Pull means no planning" | Pull governs execution; capacity and supplier planning still require forward visibility | Use MRP or S&OP for planning, pull for release |
| "Push means always overproducing" | Push overproduces when release exceeds throughput or forecasts are biased; accurate data and capacity-aware release mitigate this | Capacity checks, time fences, closed-loop feedback |
| Applying kanban to high-variety, low-volume items | Buffer cost outweighs benefit | Use MRP or make-to-order for these items |
| Kanban with long setups | Forces large lots and inflates buffers | Reduce setups (SMED) or use signal kanban with lot sizing |
| Card count never revisited | Loop size drifts away from actual demand and lead time | Periodic recalculation and adjustment |
| Ignoring demand leveling | Volatile demand overwhelms the fixed loop size | Heijunka, leveled MPS, or larger buffers |
| Mixing push and pull without clear boundaries | Conflicting signals cause overproduction or shortages | Define the decoupling point and the signal owner for each item |
| Treating physical flow as "push vs pull" | Material always flows downstream; the distinction is in authorization | Analyze the release trigger |
| Assuming pull removes the need for accurate data | Buffers, cards, and lead times still depend on reliable inventory and consumption data | Maintain data discipline |
| Blaming the method for poor execution | Both push and pull fail when their prerequisites are absent | Assess prerequisites before adoption |

---

### Historical and Conceptual Context

- **Push** is associated with the development of MRP in the 1960s and 1970s (Orlicky, Plossl, Wight and others), then MRP II and ERP.
- **Pull** is associated with the Toyota Production System developed by Taiichi Ohno and colleagues, popularized in the West as Just-in-Time (JIT) and lean manufacturing in the 1980s.
- **Hybrids** (CONWIP, Drum-Buffer-Rope, DDMRP, and MRP-with-kanban) emerged as practitioners and researchers sought to combine planning visibility with WIP control.

The push versus pull contrast should be read as a spectrum of control policies rather than a binary choice.

---

**Conclusion**

Push and pull differ in **what authorizes production**: a computed schedule (push) or a downstream consumption signal (pull). Push offers forward visibility, handles complexity and volatility, and supports long-lead purchasing, but leaves WIP uncapped and depends on forecasts and planned lead times. Pull caps WIP, exposes problems, and stabilizes lead times, but relies on stable, leveled demand, short setups, and reliable processes, and provides limited forward visibility on its own. Little's Law explains why bounding WIP shortens and stabilizes flow time. In practice, effective systems place a **push-pull boundary** deliberately and combine MRP-based planning with pull-based execution, using mechanisms such as kanban, CONWIP, Drum-Buffer-Rope, or DDMRP as fit to the product, demand, and process characteristics.

---

**Related Topics**

- Kanban system design, card sizing, and supermarket layout
- CONWIP and other WIP-cap release policies
- Drum-Buffer-Rope and the Theory of Constraints
- Demand-Driven MRP (DDMRP) buffer positioning and sizing
- Heijunka, production leveling, and takt time
- Just-in-Time and lean manufacturing principles
- Setup reduction (SMED) as an enabler of pull
- Decoupling points and customer order penetration point
- Little's Law and queueing effects on lead time
- Repetitive manufacturing and rate-based planning in ERP
- Vendor-managed inventory and supplier kanban
- MRP nervousness, planned lead time inflation, and lead time syndrome