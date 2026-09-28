## Transportation Planning and Load Building


### Overview

Transportation Planning and Load Building is the process of converting planned distribution requirements (from DRP/deployment) into executable shipments — deciding *what* ships, *when*, in *what mode*, and *how it is physically consolidated* into loads (trucks, containers, rail cars) to minimize freight cost while meeting service-level and delivery-window constraints.

**Key Points**

- Sits downstream of DRP/deployment: once quantities are allocated to a destination, transportation planning determines the physical execution
- Load building is the specific sub-process of grouping individual shipment lines into optimally filled transport units
- Bridges planning systems (ERP/DRP) and execution systems (TMS — Transportation Management System)

---

### Position in the Planning-to-Execution Flow

```mermaid
flowchart TD
    A[DRP Net Requirements] --> B[Deployment / Fair Share Allocation]
    B --> C[Planned Shipment Lines<br/>by Source-Destination-Item-Date]
    C --> D[Transportation Planning]
    D --> E[Load Building /<br/>Consolidation Engine]
    E --> F[Carrier Selection &<br/>Rating]
    F --> G[Tendering to Carrier]
    G --> H[Execution: Pickup,<br/>In-Transit, Delivery]
```

Transportation planning typically executes as a distinct planning run after DRP/SNP because it operates on a different constraint set (vehicle capacity, freight lanes, carrier contracts) than inventory/production planning.

---

### Core Objectives

1. **Cost minimization** — reduce total freight spend, primarily by maximizing vehicle/container fill and minimizing the number of partial (LTL) shipments
2. **Service compliance** — ensure loads depart/arrive within the delivery windows required by downstream DRP timing
3. **Constraint satisfaction** — respect physical (weight, cube, pallet count), regulatory (hours of service, hazmat), and contractual (carrier capacity, routing guide) limits
4. **Consolidation** — combine multiple smaller shipments going to the same destination or along the same route into fewer, fuller loads

---

### Load Building Mechanics

#### Shipment Consolidation Logic

Load building groups outbound shipment lines using a hierarchy of matching criteria, typically evaluated in this order:

1. **Ship-from location** (must match, or be within a defined multi-pickup route)
2. **Ship-to location** or delivery zone/route
3. **Required ship date / delivery date window**
4. **Mode compatibility** (can't mix ocean and parcel in one "load")
5. **Equipment compatibility** (dry van vs. reefer vs. flatbed)

#### Capacity Constraints

A load is validated against multiple simultaneous limits — whichever binds first determines maximum load size:

$$Load_{feasible} = \min\left(\frac{W_{max}}{w_i},\ \frac{V_{max}}{v_i},\ \frac{P_{max}}{p_i}\right)$$

Where:

- $W_{max}$ = maximum legal/vehicle weight capacity, $w_i$ = weight per unit
- $V_{max}$ = maximum cube/volume capacity, $v_i$ = volume per unit
- $P_{max}$ = maximum pallet positions, $p_i$ = pallet positions per unit

**Example**

A standard 53-ft dry van: $W_{max}$ = 45,000 lb, $V_{max}$ = 3,800 ft³, $P_{max}$ = 26 pallet positions.

Item SKU-200: 40 lb/unit, 2.5 ft³/unit, packed 40 units/pallet.

- Weight-constrained max: $45{,}000 / 40 = 1{,}125$ units
- Cube-constrained max: $3{,}800 / 2.5 = 1{,}520$ units
- Pallet-constrained max: $26 \times 40 = 1{,}040$ units

The binding constraint is pallet positions (1,040 units) — the truck "cubes/pallets out" before it "weighs out," which is typical for lightweight, bulky goods (common for paper-based/document supplies in a records-management context, packaging, or dry goods).

#### Load Optimization Approaches

- **Greedy/heuristic fill:** Add shipments to a load in priority order (largest first, or earliest-due first) until a constraint binds; fast but not globally optimal
- **Bin-packing / mixed-integer optimization:** Treats load building as a multi-dimensional bin-packing problem (weight, cube, pallet count as simultaneous dimensions); used by commercial TMS load-optimization engines for higher fill rates at the cost of computation time
- **Rule-based consolidation windows:** Group shipments only within a configured date tolerance (e.g., "hold and consolidate for up to 2 days") to trade a small service-level delay for meaningfully better fill rates

[Inference] The specific algorithm (heuristic vs. true bin-packing solver) used by any given commercial TMS is a vendor/version implementation detail, not a standardized specification — verify against the specific product's documentation before making claims about a particular tool's optimization method.

---

### Mode and Carrier Selection

Once load composition is determined, the planning engine selects how to move it:

| Mode | Typical Use Case | Cost Profile |
| --- | --- | --- |
| **FTL (Full Truckload)** | Single destination, full trailer | Lowest per-unit cost at full utilization |
| **LTL (Less-than-Truckload)** | Partial loads, multiple shippers share trailer | Higher per-unit cost, priced by weight/class |
| **Parcel** | Small packages, direct-to-location or direct-to-consumer | Highest per-unit cost, fastest for small qty |
| **Rail/Intermodal** | Long-haul, non-urgent, high volume | Lowest cost per mile, longer transit time |
| **Milk run / multi-stop route** | Multiple destinations on a fixed circuit from one source | Reduces per-stop cost vs. individual LTL |

**Mode selection logic** typically evaluates:

$$Mode_{selected} = \arg\min_{m \in Modes} \left( Cost_m \right) \quad \text{subject to} \quad TransitTime_m \leq DeliveryWindow$$

Carrier selection within a chosen mode layers in:

- **Routing guide compliance** — a pre-negotiated primary/backup carrier sequence per lane
- **Contracted rate tables** — rate per mile, per hundredweight (cwt), or flat lane rate
- **Carrier capacity/tender acceptance history** — deprioritizing carriers with historically low tender acceptance rates to avoid load rejection delays

---

### Multi-Stop Route Building (Milk Runs)

For networks with many small-volume, geographically clustered destinations (e.g., distributing supplies to multiple barangay offices from a single city warehouse), building a single multi-stop route can be more cost-effective than separate LTL shipments to each.

```mermaid
flowchart LR
    A[Central Warehouse] --> B[Stop 1: Branch Office A]
    B --> C[Stop 2: Branch Office B]
    C --> D[Stop 3: Branch Office C]
    D --> E[Return to Warehouse]
```

Route building here becomes a variant of the **Vehicle Routing Problem (VRP)**, optimizing stop sequence to minimize total distance/time subject to:

- Vehicle capacity (can't exceed truck capacity across all stops combined)
- Time windows at each stop (delivery appointment constraints)
- Maximum route duration (driver hours-of-service limits)

[Unverified] Whether a given DRP/ERP module includes native VRP-based route optimization or requires a separate TMS/routing tool integration depends entirely on the specific system's scope — many ERP DRP modules stop at "shipment planning" and hand off routing to a dedicated TMS.

---

### Worked Example: Load Building from Deployment Output

**Scenario:** Following a deployment run, three shipment lines are ready for the same required ship date, all from Central DC:

| Shipment | Destination | Weight (lb) | Cube (ft³) | Pallets |
| --- | --- | --- | --- | --- |
| S-1 | WH-North | 12,000 | 900 | 8 |
| S-2 | WH-North | 8,000 | 600 | 5 |
| S-3 | WH-South | 15,000 | 1,100 | 10 |

**Step 1 — Group by destination.** S-1 and S-2 share WH-North; S-3 is a separate destination.

**Step 2 — Consolidate same-destination shipments into one load.** S-1 + S-2 combined: 20,000 lb, 1,500 ft³, 13 pallets — well within a 53-ft van's limits (45,000 lb / 3,800 ft³ / 26 pallets). This becomes **Load-001**, a single FTL to WH-North.

**Step 3 — Evaluate S-3 independently.** 15,000 lb, 1,100 ft³, 10 pallets to WH-South — below FTL economic threshold alone. Planning checks for other WH-South-bound shipments in the consolidation window; if none exist, it may route via LTL or hold for consolidation per policy.

**Output**

| Load ID | Destination | Mode | Total Weight | Total Cube | Pallets | Fill % (pallet-based) |
| --- | --- | --- | --- | --- | --- | --- |
| Load-001 | WH-North | FTL | 20,000 lb | 1,500 ft³ | 13 | 50% |
| Load-002 | WH-South | LTL (pending consolidation) | 15,000 lb | 1,100 ft³ | 10 | 38% |

Load-001 shows moderate fill; a real system would typically hold it briefly (within its consolidation window) to see if additional WH-North-bound orders arrive before the cutoff, improving fill rate before final tender.

---

### Integration Points with DRP/SNP

- **Inbound trigger:** Transportation planning consumes the *deployed* (post-fair-share) quantities, not raw net requirements — it only plans what was actually allocated
- **Feedback loop:** Transit lead times used in transportation planning must reconcile with the lead times assumed in the destination's original DRP net-requirements calculation; a mismatch causes systematic early/late deployment
- **Capacity feedback:** If transportation capacity is itself constrained (e.g., limited trucks/carriers available in a period), this can become a hard constraint fed back into the deployment/fair-share step rather than treated as infinite capacity — this is the basis of integrated **Transportation-Constrained Deployment**

---

### Common Pitfalls

- Treating transportation as infinite-capacity during DRP/deployment, then discovering at load-building time that no carrier capacity exists for the planned ship date
- Over-consolidating (excessive hold-and-wait windows) in pursuit of fill rate, causing missed delivery windows and downstream stockouts
- Ignoring dimensional ("cube-out") constraints and planning purely on weight, especially problematic for low-density goods
- Failing to align load-building lead time assumptions with the transit times encoded in the destination location's DRP parameters, creating a systemic planning-execution gap

---

**Related Topics**

- Deployment and Fair Share Allocation
- Transportation Management System (TMS) architecture and TMS-ERP integration
- Vehicle Routing Problem (VRP) algorithms
- Freight rating and carrier contract management
- Cross-docking and consolidation center design
- Available-to-Promise (ATP) with transportation lead-time constraints
- Warehouse outbound scheduling and dock appointment management