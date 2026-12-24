## Cross Docking and Flow Through Networks


### Overview

**Cross docking** is a distribution practice in which inbound freight is unloaded at a facility and moved directly, or after only brief staging, onto outbound transport. It is not put away into storage and picked later. In most definitions the dwell time is under 24 hours, and often only a few hours. Definitions of the cutoff vary by company and sector.

**Flow-through** is a closely related term, used heavily in grocery and general retail. It usually means that goods arrive already allocated to specific stores (pre-allocated), so they pass through the distribution center on conveyors or pallet lanes with no storage step. Some organizations use "flow-through" and "cross-dock" interchangeably, and others reserve "flow-through" for the pre-allocated case only.

A **flow-through network** is a distribution network designed so that most volume moves through such nodes. Storage is concentrated in a small number of upstream locations, or pushed to the point of sale, instead of being spread across every echelon.

Cross-dock nodes sit at the boundary between supply tiers: between a supplier tier and a customer tier, or between the primary and secondary echelons of a distribution network. The node does not hold stock. It converts many inbound lanes into a smaller number of fuller, better-targeted outbound lanes.

**Key Points**

- A cross dock replaces storage, put-away, and order picking with receiving, sorting, and loading. This removes most handling steps and most holding cost.
- The benefits come from transport consolidation (fuller trucks on both legs), shorter lead time, lower inventory, and fewer touches per unit.
- A cross dock has no inventory buffer, so it gives up the risk-pooling benefit of a stocking warehouse. It works best when demand is predictable, volumes per lane are high, and information quality is strong.
- Success depends on synchronization. Inbound arrivals, sort capacity, and outbound departures must be planned as one coordinated system.
- Most real networks are hybrids: fast-moving, predictable items flow through, and slow or erratic items are stored in a distribution center and merged onto the same outbound loads.
- Costs, thresholds, and design rules depend on the product, geography, and carrier market. The figures in this reference are illustrative, and behavior varies by implementation.

---

### Network Position

The diagram contrasts a point-to-point network with a network routed through a cross dock. With $m$ origins and $n$ destinations, direct shipping needs $m \cdot n$ lanes, and a single intermediate node needs only $m + n$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 430" role="img" aria-labelledby="xdt1">
<title id="xdt1">Direct Versus Cross Dock Topology (svg_diagram)</title>
<rect x="0" y="0" width="1000" height="430" fill="#ffffff" />
<text x="500" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Direct Versus Cross Dock Topology (svg_diagram)</text>
<line x1="500" y1="45" x2="500" y2="360" stroke="#9ca3af" stroke-width="1" stroke-dasharray="5 4" />
<text x="250" y="62" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111827">Point-to-point: 3 x 3 = 9 lanes</text>
<text x="750" y="62" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111827">Through a cross dock: 3 + 3 = 6 lanes</text>
<g stroke="#9ca3af" stroke-width="1.5">
<line x1="120" y1="130" x2="380" y2="130" />
<line x1="120" y1="130" x2="380" y2="230" />
<line x1="120" y1="130" x2="380" y2="330" />
<line x1="120" y1="230" x2="380" y2="130" />
<line x1="120" y1="230" x2="380" y2="230" />
<line x1="120" y1="230" x2="380" y2="330" />
<line x1="120" y1="330" x2="380" y2="130" />
<line x1="120" y1="330" x2="380" y2="230" />
<line x1="120" y1="330" x2="380" y2="330" />
</g>
<rect x="30" y="110" width="90" height="40" rx="6" fill="#dbeafe" stroke="#1e40af" stroke-width="2" />
<text x="75" y="135" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Supplier A</text>
<rect x="30" y="210" width="90" height="40" rx="6" fill="#dbeafe" stroke="#1e40af" stroke-width="2" />
<text x="75" y="235" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Supplier B</text>
<rect x="30" y="310" width="90" height="40" rx="6" fill="#dbeafe" stroke="#1e40af" stroke-width="2" />
<text x="75" y="335" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Supplier C</text>
<rect x="380" y="110" width="90" height="40" rx="6" fill="#fae8ff" stroke="#86198f" stroke-width="2" />
<text x="425" y="135" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Store 1</text>
<rect x="380" y="210" width="90" height="40" rx="6" fill="#fae8ff" stroke="#86198f" stroke-width="2" />
<text x="425" y="235" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Store 2</text>
<rect x="380" y="310" width="90" height="40" rx="6" fill="#fae8ff" stroke="#86198f" stroke-width="2" />
<text x="425" y="335" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Store 3</text>
<g stroke="#374151" stroke-width="2" fill="none">
<line x1="620" y1="130" x2="688" y2="228" marker-end="url(#xdarr)" />
<line x1="620" y1="230" x2="688" y2="230" marker-end="url(#xdarr)" />
<line x1="620" y1="330" x2="688" y2="232" marker-end="url(#xdarr)" />
<line x1="810" y1="228" x2="878" y2="130" marker-end="url(#xdarr)" />
<line x1="810" y1="230" x2="878" y2="230" marker-end="url(#xdarr)" />
<line x1="810" y1="232" x2="878" y2="330" marker-end="url(#xdarr)" />
</g>
<rect x="530" y="110" width="90" height="40" rx="6" fill="#dbeafe" stroke="#1e40af" stroke-width="2" />
<text x="575" y="135" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Supplier A</text>
<rect x="530" y="210" width="90" height="40" rx="6" fill="#dbeafe" stroke="#1e40af" stroke-width="2" />
<text x="575" y="235" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Supplier B</text>
<rect x="530" y="310" width="90" height="40" rx="6" fill="#dbeafe" stroke="#1e40af" stroke-width="2" />
<text x="575" y="335" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Supplier C</text>
<rect x="690" y="190" width="120" height="80" rx="8" fill="#fef9c3" stroke="#854d0e" stroke-width="2" />
<text x="750" y="226" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Cross dock</text>
<text x="750" y="246" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#374151">no storage</text>
<rect x="880" y="110" width="90" height="40" rx="6" fill="#fae8ff" stroke="#86198f" stroke-width="2" />
<text x="925" y="135" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Store 1</text>
<rect x="880" y="210" width="90" height="40" rx="6" fill="#fae8ff" stroke="#86198f" stroke-width="2" />
<text x="925" y="235" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Store 2</text>
<rect x="880" y="310" width="90" height="40" rx="6" fill="#fae8ff" stroke="#86198f" stroke-width="2" />
<text x="925" y="335" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Store 3</text>

<text x="500" y="395" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#374151`">Each line is one transport lane. Consolidation fills trailers on the shared legs.</text>

<text x="500" y="415" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#374151`">The extra stop adds handling and possible detour distance, so the trade-off must be quantified.</text>

</svg>

A multi-echelon flow-through network can use several node types at once:

```mermaid
flowchart LR
    S1["Supplier A"] --> CC["Supplier consolidation point"]
    S2["Supplier B"] --> CC
    S3["Supplier C"] --> PX["Primary cross-dock"]
    CC --> PX
    DC["Distribution center for slow movers"] --> PX
    PX --> SX1["Regional cross-dock 1"]
    PX --> SX2["Regional cross-dock 2"]
    PX --> R3["Large store, direct load"]
    SX1 --> R1["Stores in region 1"]
    SX2 --> R2["Stores in region 2"]
```

Each added echelon adds one handling event and some delay. It is justified only when it increases consolidation by more than it costs.

---

### Variants and Terminology

| Variant | Description | Typical setting |
| --- | --- | --- |
| Consolidation (many-to-one) | Freight from many origins is merged into fuller loads for one destination or region | Inbound supplier consolidation, manufacturing supply |
| Deconsolidation or break-bulk (one-to-many) | Large inbound loads are split by destination | Retail replenishment, distributors |
| Pre-allocated (push) | Supplier ships already labeled and sorted by destination, so the cross dock only routes | Grocery flow-through, promotions |
| Post-allocated (pull) | Bulk arrives and is allocated to destinations after arrival, based on current orders or demand | Distributors, variable demand |
| Pallet-level | Full pallets move door to door | High-volume SKUs |
| Case-level | Pallets are broken down and rebuilt as mixed-SKU store pallets | Retail store replenishment |
| Piece-level | Parcels or items are sorted on conveyors | Parcel hubs, e-commerce sortation |
| Manufacturing cross-dock | Parts from several suppliers are consolidated or sequenced for the production line | Automotive and assembly |
| Transportation terminal | Carrier-operated hub that merges and redistributes less-than-truckload (LTL) or parcel freight | Hub-and-spoke carriers |
| Opportunistic | Normally stored goods bypass storage when an open order exists for them | Warehouses with a flow-through rule |
| Transloading | Freight is moved between transport modes or container types, such as ocean container to domestic trailer | Ports, container freight stations |
| Merge-in-transit | Components from different origins are combined in the network and delivered as one order | Configure-to-order electronics |
| Returns cross-dock | Returned goods are collected and routed to the right disposition without storage | Reverse logistics |

---

### Cross Docking Versus Alternatives

| Attribute | Traditional warehouse | Cross-dock or flow-through | Direct store delivery | Drop-ship |
| --- | --- | --- | --- | --- |
| Storage | Yes | Minimal or none | At supplier or store | At supplier |
| Handling touches per pallet | Receive, put away, replenish, pick, stage, load (4 to 6) | Receive and load (about 2 to 3) | Supplier-managed | Supplier-managed |
| Inventory location | Distribution center | Upstream or at store | Store | Supplier |
| Replenishment lead time | Longest | Short | Short | Variable |
| Transport utilization | Good outbound, depends on inbound | Good on both legs when planned | Often poor per stop | Often poor |
| Flexibility for demand surprises | High (buffer exists) | Low unless a hybrid buffer exists | Moderate | Moderate |
| Information requirement | Moderate | High (advance notice, labels, allocation) | Moderate | Moderate |
| Best fit | Slow, erratic, seasonal, or long-lead items | Fast, predictable, high-volume lanes | Perishables, high-frequency suppliers | Long-tail catalog items |

A cross dock saves the cost of storage and picking but loses the risk-pooling effect of a central stock. If demand at $n$ independent locations has the same variability, pooled safety stock at one location is about $1/\sqrt{n}$ of the sum of the separate safety stocks. A cross dock holds no stock, so it cannot capture that saving. This is why flow-through suits predictable demand and why slow or erratic items are often stored centrally.

---

### Process Architecture

#### Core Flow

1. **Advance notice:** the supplier sends an advance ship notice (ASN) with pallet identifiers and purchase-order references.
2. **Allocation:** the cross-dock warehouse management system (WMS) matches inbound quantities to outbound destinations (pre- or post-allocated).
3. **Scheduling:** inbound appointments and outbound load plans are booked against door and labor capacity.
4. **Arrival and check-in:** the yard or gate team verifies the carrier and assigns an inbound door.
5. **Unload and identify:** pallets or cartons are scanned (typically by their SSCC label) and the system returns the outbound lane.
6. **Move and stage:** freight goes to an outbound lane or conveyor chute, consolidated by destination, route, or store.
7. **Verify and load:** outbound loads are checked against plan, loaded in reverse delivery-stop order, and sealed.
8. **Dispatch and notify:** the outbound ASN and estimated arrival go to the receiver.

```mermaid
flowchart TD
    A["Inbound trailer arrives"] --> B["Gate check-in and door assignment"]
    B --> C["Unload and scan SSCC labels"]
    C --> D{"Matched to outbound allocation?"}
    D -->|"Yes"| E["Move to outbound lane"]
    D -->|"No"| F["Hold in exception area"]
    F --> G{"Allocation released within hold limit?"}
    G -->|"Yes"| E
    G -->|"No"| H["Put away to reserve storage or return to carrier"]
    E --> I["Consolidate by destination and verify"]
    I --> J["Load outbound trailer"]
    J --> K["Seal, document, and dispatch"]
```

#### Coordination Sequence

```mermaid
sequenceDiagram
    participant S as Supplier
    participant X as Cross-dock WMS
    participant T as TMS
    participant C as Carrier
    participant R as Store
    S->>X: ASN with SSCC and PO references
    X->>X: Match ASN to store allocations
    X->>T: Request outbound loads by route and cutoff
    T-->>X: Load plan and appointment slots
    C->>X: Inbound truck arrives at gate
    X-->>C: Assign inbound door
    C->>X: Unload and scan pallets
    X->>X: Direct each pallet to its outbound lane
    X->>C: Outbound trailer loaded and sealed
    X->>R: Outbound ASN with ETA
    C->>R: Deliver
    R-->>X: Receipt confirmation
```

#### Outbound Load Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Planned
    Planned --> Scheduled: Door and time slot booked
    Scheduled --> Loading: Trailer at door
    Loading --> Staged: Allocation complete
    Staged --> Sealed: Verification passed
    Sealed --> Departed: Gate check-out
    Departed --> Delivered: Store receipt
    Loading --> Short: Inbound not arrived by cutoff
    Short --> Sealed: Dispatch partial load
    Short --> Held: Wait for next wave
    Held --> Loading
    Delivered --> [*]
```

#### Dock-to-Dock Time

The time a pallet spends in the building is the sum of its handling stages:

$$T_{d2d} = t_{unload} + t_{id} + t_{sort} + t_{stage} + t_{load}$$

**Example:** for a 20-pallet inbound trailer, $t_{unload} = 45$ min, $t_{id} = 10$ min, $t_{sort} = 30$ min, $t_{stage} = 60$ min (waiting for the outbound load to fill), and $t_{load} = 60$ min. Then:

$$T_{d2d} = 45 + 10 + 30 + 60 + 60 = 205 \text{ min} \approx 3.4 \text{ h}$$

#### Synchronizing Inbound and Outbound

An outbound cutoff must leave enough time for the latest scheduled inbound pallet to cross the building, plus a buffer for arrival variability:

$$T_{cutoff} \ge T_{arrival}^{latest} + T_{d2d} + b, \qquad b = z\,\sigma_a$$

**Example:** the latest scheduled inbound arrival is 04:00, $T_{d2d} = 205$ min, and arrival delay has a standard deviation $\sigma_a = 20$ min at service factor $z = 1.65$. The buffer is $b = 1.65 \times 20 = 33$ min, rounded to 35 min. The earliest safe cutoff is $04{:}00 + 3{:}25 + 0{:}35 = 08{:}00$.

---

### Facility Design

(svg_diagram) An I-shaped cross dock puts inbound doors on one face and outbound doors on the opposite face. Freight crosses the building width $w$ and shifts sideways along the dock.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 460" role="img" aria-labelledby="xdt2">
<title id="xdt2">I-Shaped Cross Dock Layout (svg_diagram)</title>
<rect x="0" y="0" width="1000" height="460" fill="#ffffff" />
<text x="500" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">I-Shaped Cross Dock Layout (svg_diagram)</text>
<text x="500" y="48" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#374151">Inbound trailers (receiving face)</text>
<rect x="100" y="140" width="800" height="180" fill="#f3f4f6" stroke="#374151" stroke-width="2" />
<text x="500" y="236" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111827" stroke="#f3f4f6" stroke-width="4" paint-order="stroke">Staging and sort zone</text>
<g font-family="sans-serif" font-size="11" fill="#111827" text-anchor="middle">
<rect x="165" y="60" width="70" height="60" rx="4" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="200" y="95">In 1</text>
<rect x="285" y="60" width="70" height="60" rx="4" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="320" y="95">In 2</text>
<rect x="405" y="60" width="70" height="60" rx="4" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="440" y="95">In 3</text>
<rect x="525" y="60" width="70" height="60" rx="4" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="560" y="95">In 4</text>
<rect x="645" y="60" width="70" height="60" rx="4" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="680" y="95">In 5</text>
<rect x="765" y="60" width="70" height="60" rx="4" fill="#dcfce7" stroke="#166534" stroke-width="2" />
<text x="800" y="95">In 6</text>
</g>
<g fill="#16a34a" stroke="#14532d" stroke-width="1.5">
<rect x="180" y="134" width="40" height="12" />
<rect x="300" y="134" width="40" height="12" />
<rect x="420" y="134" width="40" height="12" />
<rect x="540" y="134" width="40" height="12" />
<rect x="660" y="134" width="40" height="12" />
<rect x="780" y="134" width="40" height="12" />
</g>
<g fill="#a21caf" stroke="#581c87" stroke-width="1.5">
<rect x="180" y="314" width="40" height="12" />
<rect x="300" y="314" width="40" height="12" />
<rect x="420" y="314" width="40" height="12" />
<rect x="540" y="314" width="40" height="12" />
<rect x="660" y="314" width="40" height="12" />
<rect x="780" y="314" width="40" height="12" />
</g>
<g font-family="sans-serif" font-size="11" fill="#111827" text-anchor="middle">
<rect x="165" y="340" width="70" height="60" rx="4" fill="#fae8ff" stroke="#86198f" stroke-width="2" />
<text x="200" y="375">Out 1</text>
<rect x="285" y="340" width="70" height="60" rx="4" fill="#fae8ff" stroke="#86198f" stroke-width="2" />
<text x="320" y="375">Out 2</text>
<rect x="405" y="340" width="70" height="60" rx="4" fill="#fae8ff" stroke="#86198f" stroke-width="2" />
<text x="440" y="375">Out 3</text>
<rect x="525" y="340" width="70" height="60" rx="4" fill="#fae8ff" stroke="#86198f" stroke-width="2" />
<text x="560" y="375">Out 4</text>
<rect x="645" y="340" width="70" height="60" rx="4" fill="#fae8ff" stroke="#86198f" stroke-width="2" />
<text x="680" y="375">Out 5</text>
<rect x="765" y="340" width="70" height="60" rx="4" fill="#fae8ff" stroke="#86198f" stroke-width="2" />
<text x="800" y="375">Out 6</text>
</g>
<g stroke="#374151" stroke-width="2" fill="none" opacity="0.85">
<line x1="200" y1="150" x2="200" y2="308" marker-end="url(#xdarr2)" />
<line x1="320" y1="150" x2="440" y2="308" marker-end="url(#xdarr2)" />
<line x1="440" y1="150" x2="320" y2="308" marker-end="url(#xdarr2)" />
<line x1="680" y1="150" x2="800" y2="308" marker-end="url(#xdarr2)" />
</g>
<line x1="70" y1="140" x2="70" y2="320" stroke="#6b7280" stroke-width="1.5" marker-start="url(#xdarr3)" marker-end="url(#xdarr3)" />
<text x="56" y="236" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#374151">w</text>

<text x="500" y="420" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#374151`">Outbound trailers (shipping face)</text>

<text x="500" y="445" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#374151`">Travel distance between doors = |door offset| + w. Arrows show pallet flows from inbound to outbound doors.</text>

</svg>

#### Dock Shape

Dock shape determines how far freight must travel and how much congestion builds up inside the building.

| Shape | Typical use | Characteristic |
| --- | --- | --- |
| I | Small to medium docks | Shortest average travel for modest door counts, simple flow, limited expansion |
| L and U | Sites with land constraints or two-sided road access | More door frontage, longer internal paths |
| T and H | Medium to large docks | Added frontage with some travel penalty |
| X | Very large docks | Shortens average travel for large door counts but creates congestion near the center |

Analytical studies on dock shape (for example, by Bartholdi and Gue) suggest that I-shaped docks perform well for smaller door counts, and that T-shaped and X-shaped docks become attractive as door counts rise into the hundreds. Those results depend on assumed freight patterns, so site-specific simulation is recommended before a shape is chosen.

#### Sizing the Number of Doors

$$N_{doors} = \left\lceil \frac{T \cdot t_{door}}{H \cdot u} \right\rceil$$

where $T$ is trucks per day, $t_{door}$ is average occupancy time per truck in hours, $H$ is the operating hours over which trucks are served, and $u$ is the target door utilization (commonly below 100% to absorb arrival peaks).

**Example:** 20 inbound trucks at 1.0 h each, 20 outbound trucks at 1.5 h each, $H = 10$ h, and $u = 0.70$.

- Inbound doors: $\lceil 20 \times 1.0 / (10 \times 0.70) \rceil = \lceil 2.86 \rceil = 3$
- Outbound doors: $\lceil 20 \times 1.5 / (10 \times 0.70) \rceil = \lceil 4.29 \rceil = 5$
- Total 8, plus about 10% spare for peaks and maintenance, gives roughly 9 doors.

Trucks arrive in waves, not uniformly, so simulation or queueing analysis gives a tighter answer than this average-based formula.

#### Staging Area Sizing

By Little's Law, the average number of pallets on the dock equals the arrival rate times the average dwell time:

$$L = \lambda W$$

**Example:** 400 pallets over a 16-hour operating day gives $\lambda = 25$ pallets/h. With an average dwell $W = 4$ h, $L = 25 \times 4 = 100$ pallets on the floor on average.

A 48 x 40 in pallet occupies about 1.24 m² (1.22 m x 1.02 m). Allowing a factor of about 2 for aisles and maneuvering, and 1.5 for peaks:

$$A \approx 100 \times 1.24 \times 2 \times 1.5 \approx 372 \text{ m}^2$$

These factors are rules of thumb. Actual requirements depend on lane design, stacking rules, and arrival patterns.

#### Door Assignment

Assigning trailers to doors to minimize internal travel is a quadratic-assignment-type problem, which is NP-hard in general. It is solved with heuristics, mixed-integer models, or simulation.

$$\min \sum_{i \in I} \sum_{j \in O} f_{ij}\, d\big(\sigma(i), \tau(j)\big)$$

Here $f_{ij}$ is the flow in pallets from inbound trailer $i$ to outbound trailer $j$, and $\sigma$ and $\tau$ assign trailers to doors. The distance function $d$ gives the travel distance between two doors.

**Example:** two inbound trailers (I1, I2) and two outbound trailers (O1, O2) with these daily flows:

| Flow | Pallets |
| --- | --- |
| I1 to O1 | 30 |
| I1 to O2 | 10 |
| I2 to O1 | 10 |
| I2 to O2 | 30 |

Doors are one unit apart along each face, and the building width is $w = 3$ units. The distance between an inbound door at position $a$ and an outbound door at position $b$ is $|a - b| + w$.

| Assignment | Calculation | Total pallet-units |
| --- | --- | --- |
| A: I1 at 1, I2 at 2, O1 at 1, O2 at 2 | $30 \times 3 + 10 \times 4 + 10 \times 4 + 30 \times 3$ | 260 |
| B: I1 at 1, I2 at 2, O1 at 2, O2 at 1 | $30 \times 4 + 10 \times 3 + 10 \times 3 + 30 \times 4$ | 300 |

Assignment A cuts internal travel by 40 pallet-units (13.3%). If one unit is 4 m, that is 1,040 m per day versus 1,200 m per day, so A saves 160 m of pallet travel daily.

#### Other Design Elements

- **Door and apron geometry:** adequate truck apron depth, trailer turning space, and separate lanes for inbound, outbound, and yard traffic.
- **Dock equipment:** levelers, seals or shelters, trailer restraints, and lighting. Temperature-controlled operations add insulated dock enclosures.
- **Staging lanes:** floor-marked lanes labeled by route or store, or conveyor chutes feeding outbound trailers.
- **Exception area:** space for mislabeled, damaged, or unallocated freight, with a time limit on how long it may stay.
- **Yard:** parking for waiting trailers, drop-trailer pools, and a gate with check-in automation.
- **Value-added zone:** small areas for relabeling, ticketing, repalletizing, and light kitting that do not interrupt flow.

---

### Network Design and Economics

#### Lane Reduction

With $m$ suppliers and $n$ stores:

$$L_{direct} = m \cdot n, \qquad L_{xd} = m + n$$

**Example:** 10 suppliers and 20 stores need 200 direct lanes but only 30 lanes through one cross dock. For a hub-and-spoke network of $n$ nodes, a full mesh needs $n(n-1)/2$ links, so 20 nodes need 190 links versus 20 spokes through a hub.

#### Per-Pallet Transport Trade-Off

Let $c$ be the cost per truck-kilometer, $Q$ the trailer capacity in pallets, $\phi$ the average fill fraction, $d$ distance, and $h$ the handling cost at the cross dock. A cross dock at node $k$ lowers cost when:

$$\frac{c\, d_{ij}}{Q\, \phi_{d}} > \frac{c}{Q}\left(\frac{d_{ik}}{\phi_{in}} + \frac{d_{kj}}{\phi_{out}}\right) + h$$

**Example (illustrative):** $c = \$2.10$ per truck-km, $Q = 26$, direct distance $d_{ij} = 800$ km at fill $\phi_d = 0.30$, and a routing through the cross dock with $d_{ik} = 500$ km, $d_{kj} = 400$ km (a detour factor of $900/800 = 1.125$), fills $\phi_{in} = \phi_{out} = 0.85$, and $h = \$12$ per pallet.

- Direct: $2.10 \times 800 / (26 \times 0.30) = 1680 / 7.8 \approx \$215.38$ per pallet
- Via cross dock: $(2.10/26) \times (500/0.85 + 400/0.85) + 12 \approx 85.52 + 12 = \$97.52$ per pallet

The cross dock saves about $117.86 per pallet (54.7%) in this case. If the detour were much larger or the direct fill much higher, the result would reverse.

#### Network Cost Comparison

**Example**

```python
import math

suppliers, stores = 10, 20
pallets_per_pair = 2          # pallets per supplier-store pair per day
truck_cap = 26                # pallets per 53 ft trailer

# Direct shipping: one LTL shipment per supplier-store pair
direct_shipments = suppliers * stores
ltl_cost = 180.0              # per 2-pallet LTL shipment
direct_cost = direct_shipments * ltl_cost

total_pallets = suppliers * stores * pallets_per_pair

# Cross-dock: full-truck inbound per supplier, full-truck outbound per store
inbound_trucks = suppliers * math.ceil(stores * pallets_per_pair / truck_cap)
outbound_trucks = stores * math.ceil(suppliers * pallets_per_pair / truck_cap)
inbound_cost = inbound_trucks * 800.0
outbound_cost = outbound_trucks * 650.0
handling = total_pallets * 6.0
fixed = 1500.0                # daily fixed cost of the cross-dock
xd_cost = inbound_cost + outbound_cost + handling + fixed

in_fill = total_pallets / (inbound_trucks * truck_cap)
out_fill = total_pallets / (outbound_trucks * truck_cap)
saving = direct_cost - xd_cost

print(f"Direct (LTL): shipments={direct_shipments} cost=${direct_cost:,.2f} per pallet=${direct_cost/total_pallets:.2f}")
print(f"Cross-dock:   inbound trucks={inbound_trucks} outbound trucks={outbound_trucks}")
print(f"              cost=${xd_cost:,.2f} per pallet=${xd_cost/total_pallets:.2f}")
print(f"Fill: inbound={in_fill:.1%} outbound={out_fill:.1%}")
print(f"Daily saving: ${saving:,.2f} ({saving/direct_cost:.1%})")
```

**Output**

```text
Direct (LTL): shipments=200 cost=$36,000.00 per pallet=$90.00
Cross-dock:   inbound trucks=20 outbound trucks=20
              cost=$32,900.00 per pallet=$82.25
Fill: inbound=76.9% outbound=76.9%
Daily saving: $3,100.00 (8.6%)
```

#### Break-Even Volume

Treating costs as roughly linear, the cross dock beats direct shipping above a break-even daily volume $V^{*}$:

$$V^{*} = \frac{F}{c_{direct} - c_{xd,var}}$$

**Example:** direct cost per pallet is $90.00. The cross-dock variable cost per pallet is $(16{,}000 + 13{,}000 + 2{,}400)/400 = \$78.50$, and the fixed cost is $F = \$1{,}500$ per day.

$$V^{*} = \frac{1500}{90 - 78.50} \approx 130.4$$

The cross dock pays off at roughly 131 pallets per day or more. [Inference: truck counts rise in whole steps, so the true break-even is irregular, and this figure is only indicative.]

#### Inventory Effect

**Example:** the network moves 400 pallets per day with an assumed value of $1,000 per pallet, so daily throughput value is $400,000. The annual inventory carrying rate is 20%.

- Warehouse holding 6 days of stock: average inventory $2,400,000, carrying cost $480,000 per year.
- Flow-through holding 0.5 days: average inventory $200,000, carrying cost $40,000 per year.

The carrying cost saving is about $440,000 per year, before counting avoided put-away and picking labor. The saving must be weighed against higher stockout risk when there is no central buffer.

#### Hub Location

For a single cross-dock location serving points $i$ with weights $w_i$ (volume) at coordinates $x_i$:

- **Center of gravity** (minimizes weighted squared distance): $x^{*} = \dfrac{\sum_i w_i x_i}{\sum_i w_i}$
- **Weber problem** (minimizes weighted Euclidean distance) uses the Weiszfeld iteration:

$$x^{(k+1)} = \frac{\sum_i w_i x_i / d_i^{(k)}}{\sum_i w_i / d_i^{(k)}}$$

where $d_i^{(k)}$ is the distance from the current estimate to point $i$. Real siting also considers road networks, land cost, labor market, and service-time limits. Multi-node problems use p-median or hub-location optimization models.

#### Multi-Echelon Condition

An additional cross-dock echelon is worthwhile only when the added consolidation savings exceed the extra handling cost, delay, and any detour:

$$\Delta C_{transport} > h_{extra} + \Delta C_{delay} + \Delta C_{detour}$$



---

### Suitability and Hybrid Segmentation

```mermaid
flowchart TD
    Q1{"Demand predictable and high volume per lane?"} -->|"Yes"| Q2{"Supplier ASN and labeling reliable?"}
    Q1 -->|"No"| W["Use warehouse with storage"]
    Q2 -->|"Yes"| Q3{"Inbound and outbound can be time-synchronized?"}
    Q2 -->|"No"| W
    Q3 -->|"Yes"| Q4{"Enough volume to fill outbound trucks?"}
    Q3 -->|"No"| H["Hybrid: cross-dock with buffer storage"]
    Q4 -->|"Yes"| X["Cross-dock or flow-through"]
    Q4 -->|"No"| H
```

#### Segmentation Guide

| Segment | Characteristics | Suggested route |
| --- | --- | --- |
| Fast movers, stable demand | High volume per lane, low variability, pre-allocatable | Flow-through |
| Promotional or seasonal peaks | Known quantities, short window | Flow-through with pre-allocation |
| Perishables with short shelf life | Needs minimal dwell and cold-chain continuity | Flow-through in temperature-controlled dock |
| Medium movers | Moderate volume or variability | Hybrid: cross-dock with limited buffer |
| Slow, erratic, or long-tail items | Low volume per lane, high variability | Stock in a distribution center, then merge onto store loads |
| Items needing inspection or kitting | Quality hold or complex preparation | Warehouse or value-added zone |
| High-value or high-theft goods | Needs controlled custody | Secure warehouse or secured dock with strict controls |

A common hybrid design stores slow movers in a central distribution center and ships them to the cross dock, where they are merged with flow-through items onto mixed store loads.

#### Preconditions for Success

- Reliable, accurate ASNs received before arrival
- Standardized pallet and carton labels (for example, GS1 SSCC and GS1-128 barcodes)
- High supplier compliance with delivery windows and label specifications
- Stable demand and allocation rules that can be applied quickly
- Sufficient volume per lane to fill outbound trailers
- Systems that connect the WMS, transportation management system (TMS), and yard management system (YMS)
- Door, labor, and equipment capacity matched to peak waves

---

### Planning and Control

#### Allocation Rules

When inbound quantity is less than total store requirements, the system must allocate. Common policies include:

- **Pro-rata:** each store receives the same fraction of its request.
- **Priority:** higher-priority stores or customers are filled first.
- **Fair share by sales velocity:** allocation weighted by recent sell-through.
- **Minimum-pack constraints:** allocation rounded to case, layer, or pallet quantities.

**Example**

```python
from math import floor

def allocate(available, orders):
    total = sum(orders.values())
    if available >= total:
        return dict(orders)
    raw = {s: available * q / total for s, q in orders.items()}
    alloc = {s: floor(v) for s, v in raw.items()}
    leftover = available - sum(alloc.values())
    # largest-remainder rule distributes the leftover units
    for s in sorted(raw, key=lambda k: raw[k] - alloc[k], reverse=True)[:leftover]:
        alloc[s] += 1
    return alloc

print(allocate(100, {"S1": 60, "S2": 50, "S3": 40}))
```

**Output**

```text
{'S1': 40, 'S2': 33, 'S3': 27}
```

The inbound quantity is 100 cases against 150 requested, so each store receives two-thirds of its order. The largest-remainder rule gives the one leftover case to the store with the largest fractional remainder.

#### Dock Scheduling and Wave Planning

- Use **appointment windows** for inbound carriers, sized to door and labor capacity.
- Group inbound arrivals into **waves** aligned with outbound departure cutoffs.
- Keep **drop-trailer** pools for flexibility, so doors are not tied to a driver's schedule.
- Apply **detention rules** to carriers that miss windows.
- Track real-time estimated arrival times (telematics, carrier portals) so outbound plans can adapt.

#### Load Building

- Load outbound trailers in **reverse stop order**, so the first delivery stop is nearest the doors.
- Respect weight, cube, and axle limits.
- Separate incompatible goods (for example, food and chemicals, or hazardous classes).
- Build store pallets in a **store-friendly sequence**, such as heavy items at the bottom and aisle-grouped for the receiving store's layout.

---

### Information and Data Architecture

#### Electronic Messages

| Purpose | ANSI X12 | EDIFACT |
| --- | --- | --- |
| Purchase order | 850 | ORDERS |
| Advance ship notice | 856 | DESADV |
| Warehouse shipping order | 940 | not a direct equivalent in all cases |
| Warehouse shipping advice | 945 | not a direct equivalent in all cases |
| Stock transfer shipment advice | 943 | varies |
| Stock transfer receipt advice | 944 | varies |
| Motor carrier load tender | 204 | IFTMIN |
| Response to load tender | 990 | varies |
| Shipment status | 214 | IFTSTA |

Message usage and mappings vary by trading partner and system version. API and event-streaming integrations increasingly supplement or replace EDI, especially for appointment booking, carrier tracking, and real-time status.

#### Identification Standards

- **GTIN:** identifies a trade item.
- **SSCC:** identifies a logistic unit such as a pallet or carton, enabling scan-to-route.
- **GLN:** identifies locations such as docks, stores, and warehouses.
- **EPCIS:** a GS1 standard for sharing event data (what, where, when, why) between partners.

#### Data Model Sketch

```sql
CREATE TABLE xd_inbound_shipment (
    shipment_id   BIGINT PRIMARY KEY,
    supplier_gln  CHAR(13) NOT NULL,
    asn_ref       VARCHAR(40) NOT NULL,
    eta_ts        TIMESTAMP NOT NULL,
    arrival_ts    TIMESTAMP,
    door_id       VARCHAR(10),
    status        VARCHAR(12) NOT NULL
        CHECK (status IN ('ANNOUNCED','ARRIVED','UNLOADING','CLEARED','EXCEPTION'))
);

CREATE TABLE xd_outbound_load (
    load_id          BIGINT PRIMARY KEY,
    route_code       VARCHAR(20) NOT NULL,
    cutoff_ts        TIMESTAMP NOT NULL,
    door_id          VARCHAR(10),
    capacity_pallets SMALLINT NOT NULL DEFAULT 26,
    status           VARCHAR(12) NOT NULL
        CHECK (status IN ('PLANNED','SCHEDULED','LOADING','STAGED','SEALED','DEPARTED','DELIVERED'))
);

CREATE TABLE xd_pallet (
    sscc             CHAR(18) PRIMARY KEY,
    shipment_id      BIGINT NOT NULL REFERENCES xd_inbound_shipment(shipment_id),
    gtin             VARCHAR(14),
    qty_cases        INTEGER NOT NULL,
    dest_gln         CHAR(13),
    outbound_load_id BIGINT REFERENCES xd_outbound_load(load_id),
    received_ts      TIMESTAMP,
    loaded_ts        TIMESTAMP
);
```

Find pallets whose dwell exceeds the 24-hour limit (syntax varies by database):

```sql
SELECT p.sscc, p.received_ts,
       COALESCE(p.loaded_ts, CURRENT_TIMESTAMP) - p.received_ts AS dwell
FROM xd_pallet p
WHERE p.received_ts IS NOT NULL
  AND COALESCE(p.loaded_ts, CURRENT_TIMESTAMP) - p.received_ts > INTERVAL '24 hours';
```

Check planned fill of outbound loads against capacity:

```sql
SELECT l.load_id, l.route_code, l.cutoff_ts,
       COUNT(p.sscc) AS pallets_assigned,
       l.capacity_pallets,
       ROUND(100.0 * COUNT(p.sscc) / l.capacity_pallets, 1) AS fill_pct
FROM xd_outbound_load l
LEFT JOIN xd_pallet p ON p.outbound_load_id = l.load_id
GROUP BY l.load_id, l.route_code, l.cutoff_ts, l.capacity_pallets
ORDER BY l.cutoff_ts;
```

---

### Technology and Automation

| Technology | Role |
| --- | --- |
| Warehouse management system (WMS) | Cross-dock allocation, scan-to-route, lane assignment, exception handling |
| Transportation management system (TMS) | Load planning, carrier tendering, route optimization, tracking |
| Yard management system (YMS) and dock scheduling | Appointments, trailer location, door assignment, detention tracking |
| Barcode and RFID scanning | Pallet and carton identification at the door and at lanes |
| Conveyors and sortation (tilt-tray, cross-belt, sliding-shoe) | High-speed piece or case routing to destination chutes |
| Automated guided vehicles and autonomous mobile robots | Pallet movement between doors and lanes |
| Telematics and ETA prediction | Real-time inbound arrival forecasts |
| Control tower or visibility platform | Cross-partner exception monitoring |
| Simulation and digital twin | Testing door counts, wave timing, and layouts before building |

Automation raises capital cost and lowers variable cost, so it generally pays back only at high and stable throughput.

---

### Quality, Safety, and Compliance

- **Cold chain:** temperature-controlled products need unbroken temperature control, cold dock enclosures, defined maximum staging times, and temperature logging. Follow applicable food-safety and good-distribution-practice requirements.
- **Hazardous materials:** keep segregation and placarding rules in the dock layout and load planning.
- **Inspection gap:** because freight does not enter storage, quality checks must rely on supplier certification, sampling at the door, or checks at the receiving store.
- **Damage control:** every extra touch raises damage risk, so use correct pallet quality, wrapping, and handling equipment.
- **Security:** control access, seal verification, and chain of custody, especially for high-value goods.
- **Customs and cross-border:** bonded cross-docks and container freight stations allow transshipment under customs control. Rules vary by country.
- **Labor and safety:** forklift traffic, trailer entry, and peak-wave congestion create safety risks, and dock safety procedures and training are required.

---

### Commercial Models

Cross-dock operations may be company-owned, 3PL-operated for one client (dedicated), or shared among several clients (multi-user).

| Pricing element | Description |
| --- | --- |
| Handling charge | Per pallet, per case, or per piece crossed |
| Door or dock fee | Per trailer handled or per door-hour reserved |
| Free storage window | A number of hours included before storage fees start |
| Storage fee | Charged after the free window or when freight is held |
| Accessorials | Relabeling, repalletizing, stretch wrapping, ticketing, kitting |
| Detention and demurrage | Charges when trailers or containers are held beyond agreed times |
| Minimum volume commitment | Guaranteed throughput tied to fixed-cost recovery |
| Service levels | Dock-to-dock time, mis-sort rate, on-time departure, damage |

**Vendor compliance programs:** receivers often impose chargebacks on suppliers for missing or late ASNs, bad labels, wrong pallet configuration, or missed delivery windows, because the cross dock depends on clean inbound data. Terms vary by receiver.

---

### Performance Metrics

| Metric | Definition |
| --- | --- |
| Dock-to-dock time | Time from inbound unload start to outbound load complete |
| Dwell time | Time a pallet spends in the building |
| Percent flow-through | Pallets crossed without storage ÷ total pallets handled |
| Door utilization | Door-occupied hours ÷ available door hours |
| Trailer fill (cube and weight) | Loaded volume or weight ÷ capacity |
| Mis-sort rate | Pallets routed to the wrong lane or load ÷ total pallets |
| Inbound ASN accuracy | ASNs matching physical receipts ÷ total ASNs |
| On-time departure | Outbound loads leaving by cutoff ÷ total loads |
| Labor productivity | Pallets or cases handled per labor hour |
| Cost per pallet crossed | Total cross-dock cost ÷ pallets handled |
| Damage rate | Damaged units ÷ units handled |
| Store in-stock rate | Share of store-item days with product available |
| Detention cost | Detention charges ÷ total transport cost |

---

### Risks and Failure Modes

| Risk | Description | Mitigation |
| --- | --- | --- |
| Synchronization failure | Late inbound trailers cause partial or late outbound loads | Appointment windows, arrival buffers, fallback buffer storage |
| Poor inbound data | Missing or wrong ASNs and labels stall routing | Vendor compliance program, label audits, scan-at-dock validation |
| Volume surges | Peaks exceed door or labor capacity | Surge labor pools, overflow yard, wave smoothing |
| Mis-sort | Freight is routed to the wrong store or lane | Scan verification at the lane and at the trailer |
| Low outbound fill | Insufficient volume per route leaves trucks partly empty | Route redesign, hybrid storage, multi-stop loads |
| No inventory buffer | Supply disruption goes straight to stores | Safety stock at stores or a hybrid distribution center |
| Single point of failure | One node serves a whole region | Alternate cross-dock, cross-trained labor, continuity plans |
| Cold-chain excursion | Temperature rises during staging | Dock enclosure, maximum dwell, temperature monitoring |
| Excess touches and damage | Repalletizing and re-handling harm goods | Standard pallet configurations, pre-built store pallets |
| Over-extension of echelons | Too many cross-dock tiers add handling and delay | Test each tier against its incremental savings |

---

### Implementation Roadmap

1. **Assess flows:** profile SKUs by velocity, variability, shelf life, and supplier compliance.
2. **Model the network:** compare direct, warehouse, and cross-dock options using the cost and inventory models.
3. **Design the facility:** set door counts, shape, staging area, and material handling from simulated waves.
4. **Align suppliers:** specify ASN, labeling, and delivery-window requirements and test with pilot suppliers.
5. **Configure systems:** integrate WMS, TMS, and YMS, and set allocation, exception, and dwell rules.
6. **Pilot:** start with a limited set of suppliers and routes, and measure dock-to-dock time, mis-sorts, and fill.
7. **Scale and tune:** add lanes, adjust waves, and review segmentation and door assignment as volume shifts.
8. **Review regularly:** re-test the design as demand patterns, carrier rates, and customer requirements change.

**Conclusion**

Cross docking and flow-through networks reduce storage, handling, and inventory by making freight pass through a node in hours instead of days. They also raise trailer fill on both legs. Those gains depend on predictable demand, accurate advance information, and tight time synchronization, and they sacrifice the buffer and risk-pooling that a stocking warehouse provides. Most networks therefore segment their flows, with fast and predictable items crossing the dock and slow or erratic items stored centrally and merged onto shared loads. Costs, thresholds, and regulatory requirements vary by industry, geography, and carrier market, so each design should be validated with local data and simulation.

**Related Topics**

- Hub-and-spoke and multi-echelon network design
- Dock scheduling, yard management, and appointment systems
- Merge-in-transit and postponement strategies
- Milk runs and supplier consolidation hubs
- Vendor compliance programs and ASN quality management
- Multi-echelon inventory optimization and risk pooling
- Warehouse sortation and conveyor system design
- Cold chain logistics and temperature-controlled cross-docking
- Transloading, container freight stations, and bonded cross-docks
- Returns consolidation and reverse logistics flows