## Warehouse, Transportation, Order and Manufacturing Execution Systems


### Scope and Purpose

Order Management Systems (OMS), Warehouse Management Systems (WMS), Transportation Management Systems (TMS) and Manufacturing Execution Systems (MES) form the **execution layer** of a supply chain information architecture. Planning systems decide what should happen (forecasts, supply plans, aggregate schedules). The Enterprise Resource Planning (ERP) system records the financial and inventory-valuation consequences. The execution layer makes things happen minute by minute (promising and routing orders, directing warehouse labor, moving freight, running production orders) and produces the event data that makes physical flows visible.

A *tier* is a position relative to a focal company. Tier-1 suppliers sell directly to the focal company, Tier-2 suppliers sell to Tier-1 suppliers, and so on upstream toward raw materials. Every tier runs its own execution systems, so the focal company's order is a Tier-1 sales order, the Tier-1's component purchase is a Tier-2 sales order, and the physical product moves through a chain of warehouses, vehicles and production lines operated by different legal entities. Tiered visibility is therefore built from the *interfaces between* the execution systems of different organizations: advance ship notices, shipment status events, lot genealogy and inventory positions.

The four systems answer four questions:

1. **OMS:** What was ordered, what can we promise, and from which node should it be fulfilled?
2. **WMS:** Where is the inventory, and what must each person, machine and dock door do next?
3. **TMS:** How should shipments be consolidated, routed, tendered, tracked and paid for?
4. **MES:** What is being produced right now, with which materials, on which equipment, and was it made to specification?

**Key Points**

- Execution systems are systems of *action and event capture*. They are authoritative for short-horizon state (current pick task, current load status, current work order step) and feed the ERP and analytics layers with confirmed facts.
- OMS owns the order and the customer promise, WMS owns physical inventory location and status, TMS owns shipments and freight cost, and MES owns production state and material genealogy.
- Clean handoffs, with a defined owner for each state transition, matter more than any single product's feature list.
- Cross-tier traceability depends on globally unique identifiers (GTIN, GLN, SSCC, lot numbers) and on recording which input lots were consumed into which output lots.
- Execution data is high-volume and time-sensitive, so latency, idempotency and offline resilience are first-class architectural requirements.

---

### Conceptual Foundations

#### Planning, Execution and Record

| Layer | Question Answered | Time Horizon | Typical Systems | Example Output |
| --- | --- | --- | --- | --- |
| Strategic and network planning | Where should facilities, lanes and capacity be? | Years | Network design tools | Facility footprint |
| Tactical planning (S&OP, demand and supply planning) | What should we make and buy? | Weeks to months | APS, demand planning | Supply plan |
| Execution | What do we do right now? | Seconds to days | OMS, WMS, TMS, MES, WCS | Pick task, load tender, work order dispatch |
| Control (equipment) | How does the machine behave? | Milliseconds to seconds | PLC, SCADA, robot controllers | Conveyor divert, machine setpoint |
| Record | What happened financially and legally? | Real time to period close | ERP | Goods issue posting, invoice |

#### ISA-95 Functional Hierarchy (IEC 62264)

ISA-95 (published as the IEC 62264 series) defines a functional hierarchy between enterprise systems and plant-floor control. It was written for manufacturing, and applying its level vocabulary to warehouses and transportation is a common analogy rather than part of the standard.

| Level | Name | Scope | Examples |
| --- | --- | --- | --- |
| 4 | Business planning and logistics | Plant scheduling, order processing, inventory valuation | ERP, APS |
| 3 | Manufacturing operations management | Dispatching, detailed scheduling, quality, genealogy | MES (also called MOM) |
| 2 | Monitoring and supervisory control | Operator interface, alarms, batch supervision | SCADA, HMI, DCS |
| 1 | Sensing and manipulating | Closed-loop control, sensors, actuators | PLC, drives |
| 0 | Physical process | The production process itself | Machines, tanks, conveyors |

In warehouse and logistics settings, WMS, OMS and TMS are commonly treated as Level 3-equivalent execution systems, while warehouse control systems and equipment controllers occupy Levels 1 to 2.

#### Comparative Positioning

| Dimension | OMS | WMS | TMS | MES |
| --- | --- | --- | --- | --- |
| Core purpose | Capture, promise and orchestrate orders | Control inventory and warehouse work | Plan, execute and settle freight | Control and record production |
| Primary entities | Order, order line, fulfillment group, promise | Location, license plate, task, wave, inventory record | Shipment, load, stop, carrier, rate | Work order, operation, lot, equipment, specification |
| System of record for | Customer order state and promise date | Physical stock by location, lot and status | Freight execution status and freight cost | Production actuals and lot genealogy |
| Time orientation | Real time (promising) plus lifecycle | Real time (RF tasks, events) | Planning cycles plus real-time tracking | Real time at machine and shift level |
| Main external parties | Customers, channels, marketplaces | Suppliers (inbound), carriers (outbound), 3PL clients | Carriers, forwarders, brokers, customs | Equipment, operators, quality labs |
| Tier relevance | Links a tier's sales order to the next tier's purchase order | ASN receipt and ship confirmation between tiers | Shipment status between tiers | Lot genealogy across tiers |

---

### Order Management Systems

#### Role and Lifecycle

An OMS captures orders from every channel (e-commerce, EDI, sales representatives, marketplaces, stores, customer portals), validates them, determines when and from where they can be fulfilled, orchestrates fulfillment across nodes, and tracks each order to completion, including changes, cancellations and returns. A *distributed order management* (DOM) capability extends this across multiple warehouses, stores, drop-ship suppliers and third-party logistics providers (3PLs).

```mermaid
stateDiagram-v2
    [*] --> Captured
    Captured --> Validated: validation passed
    Captured --> Rejected: validation failed
    Validated --> OnHold: credit or fraud hold
    OnHold --> Validated: hold released
    Validated --> Promised: availability check
    Promised --> Released: sourcing and allocation
    Released --> Backordered: shortage
    Backordered --> Released: supply arrives
    Released --> PartiallyShipped
    PartiallyShipped --> Shipped
    Released --> Shipped
    Shipped --> Delivered
    Delivered --> Closed
    Delivered --> ReturnRequested
    ReturnRequested --> Closed: return completed
    Rejected --> [*]
    Closed --> [*]
```

State names and transitions vary by product and implementation.

#### Core Capabilities

| Capability | Description | Typical Rules or Data |
| --- | --- | --- |
| Multichannel capture | Normalize orders from web, EDI, API, call center | Canonical order model, channel attributes |
| Validation and enrichment | Address cleansing, customer and item checks, pricing validation | Customer master, price lists, compliance screening |
| Credit and fraud checks | Hold orders that exceed limits or trigger fraud scores | Credit exposure from ERP, fraud service |
| Order promising | Determine feasible quantity and date | Availability, capacity, transit times |
| Sourcing and allocation | Select fulfillment nodes and reserve inventory | Cost, speed, node capacity, split-shipment penalties |
| Orchestration | Release fulfillment requests, track milestones, manage exceptions | Event handling, timers, retry logic |
| Order modification | Changes, cancellations, substitutions, backorders | Cut-off rules by state |
| Returns and exchanges | Authorize, receive, disposition, refund | Return reasons, restocking rules |
| Customer communication | Confirmations, tracking updates, delay alerts | Notification templates, event subscriptions |

#### Order Promising

*Available to promise* (ATP) is the uncommitted supply available to satisfy new demand. A cumulative ATP calculation for period $t$ is:

$$ATP_t = OH + \sum_{\tau \le t} S_\tau - \sum_{\tau \le t} D_\tau$$

where $OH$ is on-hand stock, $S_\tau$ is scheduled supply (receipts, production completions) and $D_\tau$ is committed demand in period $\tau$.

*Capable to promise* (CTP) extends the check to unplanned production or procurement capacity. *Profitable to promise* additionally weighs order margin. A promise date is composed of the stages that must elapse:

$$T_{promise} = T_{supply} + T_{process} + T_{transit}$$

where $T_{supply}$ is when stock becomes available, $T_{process}$ is warehouse or production handling time and $T_{transit}$ is transportation time to the customer.

**Example: Cumulative ATP**

On-hand stock is 100 units.

| Period | Scheduled Receipts | Committed Orders | Cumulative ATP |
| --- | --- | --- | --- |
| 1 | 0 | 60 | $100 - 60 = 40$ |
| 2 | 50 | 30 | $40 + 50 - 30 = 60$ |
| 3 | 0 | 20 | $60 - 20 = 40$ |

A new order for 45 units can be promised in period 2 but not period 1, unless the order is split or substituted.

At the inventory-visibility service, a common formulation of *available to sell* (ATS) for a node is:

$$ATS = OH - A - Q - SS + I_{conf}$$

where $A$ is allocated stock, $Q$ is quarantined or held stock, $SS$ is safety stock and $I_{conf}$ is confirmed inbound supply inside the promise horizon. With $OH=500$, $A=120$, $Q=30$, $SS=50$ and $I_{conf}=200$, then $ATS = 500 - 120 - 30 - 50 + 200 = 500$.

#### Sourcing and Orchestration Logic

Sourcing selects the fulfillment node (or nodes) per order line. Common objectives and constraints are:

| Factor | Examples |
| --- | --- |
| Cost | Shipping, handling, labor rate, split-shipment penalty |
| Service | Delivery date commitment, node cut-off times |
| Capacity | Node daily order capacity, labor availability |
| Inventory policy | Protecting store safety stock, avoiding stock-outs on high-velocity items |
| Business rules | Customer-designated warehouse, regulated-goods nodes, country-of-origin constraints |
| Node type | Distribution center, store, drop-ship supplier, 3PL |

**Example: Cost-and-Speed Node Selection (Python)**

```python
from dataclasses import dataclass

@dataclass
class Node:
    node_id: str
    on_hand: int
    ship_cost: float
    handling_cost: float
    transit_days: int

DAY_PENALTY = 1.00  # cost-equivalent of each transit day

def score(n: Node) -> float:
    return n.ship_cost + n.handling_cost + DAY_PENALTY * n.transit_days

def source_line(nodes, qty):
    eligible = [n for n in nodes if n.on_hand >= qty]  # no split shipments
    if not eligible:
        return None
    return min(eligible, key=score)

nodes = [
    Node("DC-East", 8, 6.20, 1.50, 2),
    Node("DC-West", 40, 11.80, 1.50, 4),
    Node("Store-12", 12, 8.50, 3.00, 1),
]
best = source_line(nodes, 10)
print(best.node_id, round(score(best), 2))
```

**Output**

```text
Store-12 12.5
```

DC-East is cheapest but cannot cover 10 units without a split. Of the eligible nodes, Store-12 beats DC-West on the combined score ($8.50 + 3.00 + 1.00 \times 1 = 12.50$ versus $11.80 + 1.50 + 1.00 \times 4 = 17.30$). Production OMS sourcing engines add split logic, capacity checks and policy rules, and typically evaluate whole orders rather than single lines.

#### Order Data Model

```json
{
  "orderId": "SO-100234",
  "channel": "B2B_EDI",
  "customerId": "CUST-5521",
  "orderDate": "2026-11-07T08:15:00Z",
  "state": "RELEASED",
  "lines": [
    {
      "lineNo": 1,
      "sku": "SKU-77881",
      "gtin": "09506000134352",
      "qty": 120,
      "uom": "EA",
      "requestedDate": "2026-11-14",
      "promisedDate": "2026-11-13",
      "fulfillmentGroupId": "FG-100234-1"
    }
  ],
  "fulfillmentGroups": [
    {
      "id": "FG-100234-1",
      "node": "DC03",
      "nodeType": "DISTRIBUTION_CENTER",
      "shipTo": { "gln": "9521141000014", "country": "US" },
      "state": "ALLOCATED"
    }
  ],
  "references": { "customerPO": "PO-4500012345", "erpSalesOrder": "0000778812" }
}
```

Identifiers are illustrative. The `customerPO` reference is the key that ties the supplier's sales order to the customer's purchase order.

#### B2B Order Exchange

| Business Document | ANSI X12 | UN/EDIFACT | Direction at the Seller |
| --- | --- | --- | --- |
| Purchase order | 850 | ORDERS | Inbound |
| Purchase order acknowledgment | 855 | ORDRSP | Outbound |
| Purchase order change | 860 | ORDCHG | Inbound |
| Advance ship notice | 856 | DESADV | Outbound |
| Invoice | 810 | INVOIC | Outbound (usually from ERP) |
| Inventory advice | 846 | INVRPT | Outbound (consigned or vendor-managed inventory) |

#### Tier Implications of Orders

In a tiered chain, each tier's sales order is the next tier's purchase order. Order batching, forecast updating and safety-stock reactions at each tier amplify demand variability moving upstream, which is known as the *bullwhip effect*. The amplification ratio for stage $k$ is:

$$BWE_k = \frac{Var(O_k)}{Var(D)}$$

where $O_k$ is the order quantity placed by stage $k$ and $D$ is end-customer demand. Under a stylized model (independent and identically distributed demand, moving-average forecasting over $p$ periods, order-up-to policy, no information sharing), a lower bound across $k$ stages with lead times $L_i$ is:

$$BWE_k \ge \prod_{i=1}^{k}\left(1 + \frac{2L_i}{p} + \frac{2L_i^2}{p^2}\right)$$

With $L=2$ periods and $p=5$ at every stage, the bound is $2.12$ at stage 1, $2.12^2 \approx 4.49$ at stage 2 and $2.12^3 \approx 9.53$ at stage 3. [Inference: real supply chains deviate from the model's assumptions, so treat the numbers as an illustration of compounding rather than a forecast.] Sharing point-of-sale demand and inventory positions upstream through OMS, WMS and EDI or API feeds is a standard mitigation.

---

### Warehouse Management Systems

#### Role and Scope

A WMS directs and records the movement and storage of inventory inside a warehouse or distribution center: receiving, putaway, storage, replenishment, picking, packing, staging, loading and shipping, plus cycle counting, returns and value-added services (kitting, labeling, light assembly). It maintains inventory at a granularity finer than the ERP: by location, handling unit (pallet, case, tote), lot, serial number and status.

```mermaid
flowchart TD
    subgraph Inbound
        A["ASN received"] --> B["Dock appointment and check-in"]
        B --> C["Unload and receive against ASN or PO"]
        C --> D["Quality inspection or quarantine"]
        D --> E["Putaway directed by rules"]
    end
    subgraph Outbound
        F["Fulfillment request released by OMS or ERP"] --> G["Allocation and wave or task creation"]
        G --> H["Replenishment check"]
        H --> I["Pick"]
        I --> J["Pack and label"]
        J --> K["Stage and load"]
        K --> L["Ship confirm and outbound ASN"]
    end
    E --> M["Storage and replenishment"]
    M --> G
```

#### Core Capabilities

| Capability | Description |
| --- | --- |
| Receiving | Receive against ASN, purchase order or return authorization, capture lot, serial and expiry data, handle discrepancies |
| Putaway | Direct each handling unit to a storage location by rule (zone, velocity, hazard class, cube, weight) |
| Inventory control | Track quantity, location, status and ownership; cycle count; adjust with audit trail |
| Allocation | Reserve inventory to orders using rules (FIFO, FEFO, LIFO, lot-specific, minimum shelf life) |
| Replenishment | Move stock from reserve to forward pick locations on minimum or demand triggers |
| Picking | Generate and direct pick tasks via RF terminals, voice, pick-to-light or robots |
| Packing and cartonization | Select cartons, pack items, print labels and documents |
| Shipping | Stage, load, confirm shipment, produce bills of lading and ASNs |
| Cross-docking | Move inbound goods directly to outbound without storage (flow-through) or after sorting and merging |
| Labor management | Engineered standards, task interleaving, productivity tracking |
| Yard and dock management | Appointments, door assignment, trailer tracking |
| Value-added services | Kitting, relabeling, light assembly, returns processing |
| Slotting | Assign items to locations to minimize travel and handling |
| Multi-client (3PL) | Client-specific rules, inventory segregation, activity-based billing |

#### Inventory Identification and Status

Warehouse inventory is tracked against a *license plate number* (LPN), a unique identifier of a handling unit. The GS1 Serial Shipping Container Code (SSCC, 18 digits) is the standard globally unique LPN for logistics units exchanged between organizations.

| Inventory Status | Meaning | Available for Allocation |
| --- | --- | --- |
| Available | Stored and unrestricted | Yes |
| Allocated or reserved | Committed to an order or task | No |
| Picked or staged | Removed from storage, awaiting packing or loading | No |
| Quarantine or quality hold | Pending inspection or disposition | No |
| Damaged or blocked | Unusable or restricted | No |
| Expired or near-expiry | Past or approaching shelf-life threshold | Depends on customer shelf-life rule |
| Returned pending disposition | Received from customer, awaiting restock or scrap decision | No |
| Consigned or vendor-owned | Physically present, owned by the supplier until consumed | Policy-dependent |

Ownership matters in tiered chains: in consignment and vendor-managed inventory, a Tier-1 supplier's stock sits in the focal company's warehouse but remains the supplier's asset until consumption, so the WMS must carry an *owner* attribute separate from *location* and *status*.

#### Putaway and Allocation Rules

```yaml
putaway_rules:
  - name: hazmat-class-3
    match: { hazmat_class: "3" }
    zone: FLAMMABLE
    strategy: nearest_empty
  - name: fast-movers
    match: { velocity_class: A }
    zone: FORWARD_PICK
    strategy: fixed_slot_then_replenish
  - name: default-pallet
    match: { handling_unit: PALLET }
    zone: RESERVE
    strategy: closest_to_dock_by_cube
```

Rule syntax is illustrative, and every WMS product has its own rule engine and configuration model.

| Allocation Strategy | Logic | Typical Use |
| --- | --- | --- |
| FIFO | Oldest received first | General goods |
| FEFO | Earliest expiry first | Food, pharmaceuticals, chemicals |
| LIFO | Newest received first | Some bulk or non-perishable cases |
| Lot-specific | Only designated lots | Customer-specified lots, recalls, regulated goods |
| Minimum remaining shelf life | Exclude stock below a customer threshold | Retail and food distribution |
| Serial-controlled | Allocate specific serial numbers | High-value goods, warranty tracking |

#### Picking Methods

| Method | Description | Strengths | Trade-offs |
| --- | --- | --- | --- |
| Discrete (single-order) | One picker completes one order | Simple, low error | Travel-heavy for small orders |
| Batch | Pick multiple orders' items in one pass, sort later | Reduces travel | Needs sortation or put wall |
| Zone | Pickers stay in zones, orders pass between zones | Short travel, familiarity | Consolidation and balancing complexity |
| Wave | Release groups of orders at set times | Aligns work to carrier cut-offs | Idle time between waves, peaks |
| Waveless or continuous | Release work as orders arrive and capacity allows | Smooth workload | Needs real-time planning |
| Cluster | Pick several orders into separate totes on one cart | Good for medium orders | Cart handling |
| Goods-to-person | Automation brings stock to a stationary picker | High throughput, low walking | Capital cost |
| Robot-assisted | Autonomous mobile robots guide or carry | Flexible scaling | Integration and fleet orchestration |

#### Slotting

Slotting assigns items to storage locations. The *cube-per-order index* (COI) ranks items by space required relative to pick frequency:

$$COI_i = \frac{c_i}{f_i}$$

where $c_i$ is the cube (storage volume) required for item $i$ and $f_i$ is its pick frequency per period. Lower COI items are placed in the most accessible locations. For item A with a cube of 0.5 m³ and 100 picks per week, $COI = 0.005$. For item B with 0.2 m³ and 20 picks, $COI = 0.010$. Item A gets the prime slot. Practical slotting also considers weight, product affinity (items frequently ordered together), ergonomics and replenishment cost.

#### Warehouse Execution and Control Layers

| Layer | Function | Examples |
| --- | --- | --- |
| WMS | Order and inventory planning, task rules, financially relevant events | Allocation, wave planning, putaway rules |
| Warehouse execution system (WES) | Real-time orchestration of work across manual and automated resources | Dynamic task assignment, workload balancing |
| Warehouse control system (WCS) | Equipment-level routing and coordination | Conveyor diverters, sorters, AS/RS cranes |
| Equipment controllers | Device control | PLCs, robot fleet managers |

Product boundaries between WMS, WES and WCS overlap and differ by vendor.

#### WMS Data Model

| Entity | Key Attributes |
| --- | --- |
| Location | Warehouse, zone, aisle, bay, level, position, capacity, type (reserve, forward, staging, dock) |
| Item (SKU) | Dimensions, weight, UOM hierarchy, storage class, velocity class, lot or serial control |
| Inventory record | Item, location, LPN, lot, serial, quantity, status, owner, expiry |
| Handling unit | LPN or SSCC, type, contents, parent unit (for example case on pallet) |
| Task | Type (pick, putaway, replenish, count, move), source, destination, priority, assignee, state |
| Wave or work release | Included orders or lines, cut-off time, status |
| Receipt | ASN or PO reference, received quantities, discrepancies |
| Shipment | Carrier, tracking numbers, handling units, weights, seal numbers |

**Example: Pick Task Record**

```json
{
  "taskId": "T-20261107-004512",
  "taskType": "PICK",
  "warehouse": "DC03",
  "priority": 3,
  "waveId": "W-1107-AM2",
  "orderRef": { "fulfillmentId": "FG-100234-1", "line": 2 },
  "sku": "SKU-77881",
  "lot": null,
  "qty": 6,
  "uom": "EA",
  "fromLocation": "A-12-03-B",
  "toContainer": "TOTE-0098213",
  "allocationRule": "FEFO",
  "assignedTo": "user:jlopez",
  "state": "RELEASED"
}
```

**Example: Ledger-Based On-Hand Query**

Many WMS designs record every inventory change as a signed transaction and derive on-hand from the ledger (others maintain a current-state table with a transaction history).

```sql
SELECT location_id, sku, lot_no, SUM(qty_delta) AS on_hand
FROM inventory_txn
WHERE warehouse_id = 'WH-01'
GROUP BY location_id, sku, lot_no
HAVING SUM(qty_delta) <> 0;
```

A ledger gives a complete audit trail and supports point-in-time reconstruction, at the cost of aggregate query load, which is usually mitigated with snapshots or materialized views.

#### Warehouse Metrics

| Metric | Formula | Interpretation |
| --- | --- | --- |
| Inventory accuracy | $\dfrac{N_{match}}{N_{counted}}$ | Share of counted locations or SKUs where count equals system quantity |
| Pick accuracy | $\dfrac{\text{lines picked correctly}}{\text{lines picked}}$ | Quality of picking |
| Lines per labor hour | $\dfrac{\text{order lines picked}}{\text{direct labor hours}}$ | Picking productivity |
| Dock-to-stock time | Receipt confirmed time minus truck arrival time | Receiving speed |
| Order cycle time | Ship confirm time minus order release time | Fulfillment speed inside the node |
| Cost per order | $\dfrac{\text{warehouse operating cost}}{\text{orders shipped}}$ | Efficiency |
| Perfect order rate | $\dfrac{N_{perfect}}{N_{orders}}$ | Orders on time, in full, damage-free and with correct documents |

An order is perfect only if every condition holds. When component rates are independent, the perfect order rate approximates their product. With on-time 95%, in-full 97%, damage-free 99% and documentation-accurate 98%: $0.95 \times 0.97 \times 0.99 \times 0.98 \approx 0.894$, or 89.4%. Real components are often correlated, so the order-level measurement is the accurate figure and the product is a rough estimate.

---

### Transportation Management Systems

#### Role and Scope

A TMS plans, executes and settles the movement of goods between facilities: inbound from suppliers, outbound to customers, and transfers between nodes. It selects modes and carriers, consolidates shipments into loads, optimizes routes, tenders freight, schedules appointments, tracks shipments, audits carrier invoices and produces freight-cost analytics.

```mermaid
flowchart LR
    A["Shipment demand from OMS, ERP or WMS"] --> B["Consolidation and load building"]
    B --> C["Mode and carrier selection"]
    C --> D["Tender to carrier"]
    D -->|Accepted| E["Appointment and dock scheduling"]
    D -->|Rejected| C2["Next carrier in routing guide"]
    C2 --> D
    E --> F["Pickup and in-transit tracking"]
    F --> G["Delivery and proof of delivery"]
    G --> H["Freight audit and settlement"]
    H --> I["Cost and performance analytics"]
```

#### Core Capabilities

| Capability | Description |
| --- | --- |
| Planning and optimization | Consolidation, mode selection, route and stop sequencing, multi-leg and multi-stop loads |
| Rating and carrier selection | Contract and spot rate lookup, service-level constraints, routing guides |
| Tendering | Electronic offers to carriers with acceptance timers and cascading fallback |
| Appointment and yard coordination | Dock slot booking with shipping and receiving sites |
| Execution and documentation | Bills of lading, labels, customs documents, hazardous-material paperwork |
| Visibility | Milestone events, GPS and telematics, estimated time of arrival (ETA), exception alerts |
| Freight audit and payment | Match carrier invoice to rated shipment, resolve disputes, settle |
| Claims | Loss and damage claim workflow |
| Analytics | Cost per unit, carrier performance, lane analysis, carbon emissions |
| Fleet and private-fleet management | Driver assignment, hours-of-service constraints, backhaul planning |

#### Modes and Rating

| Mode | Typical Rating Basis | Notes |
| --- | --- | --- |
| Parcel | Weight (actual or dimensional), zone, service level | Surcharges for residential delivery, size, peak periods |
| Less-than-truckload (LTL) | Weight, freight class (in North America, based on density, stowability, handling and liability), lane | Terminal-based network |
| Full truckload (FTL) | Per mile or flat per lane, equipment type | Dedicated vehicle per shipment |
| Intermodal rail | Per container or trailer, lane | Longer transit, lower cost |
| Ocean FCL | Per container, port pair | Surcharges and local charges |
| Ocean LCL | Per cubic meter or tonne | Consolidated at freight stations |
| Air freight | Chargeable weight, route | Highest speed and cost |

Parcel and air carriers charge on the greater of actual and volumetric weight:

$$M_{chg} = \max\left(M_{act},\ \frac{l \cdot w \cdot h}{D}\right)$$

where $l$, $w$, $h$ are package dimensions and $D$ is the carrier's dimensional divisor. Divisors vary by carrier, mode and contract. Air freight commonly uses 6,000 cm³ per kg. For a 60 × 40 × 50 cm carton (120,000 cm³) with an actual weight of 18 kg, the volumetric weight is $120000/6000 = 20$ kg, so the chargeable weight is 20 kg.

**Example: Truckload Cost Build-Up**

| Component | Basis | Amount (USD) |
| --- | --- | --- |
| Linehaul | 850 miles × $2.10 per mile | $1,785.00 |
| Fuel surcharge | 18% of linehaul | $321.30 |
| Accessorial (liftgate) | Flat | $75.00 |
| **Total** |  | **$2,181.30** |

With 24 pallets on the load, cost per pallet is $2181.30 / 24 \approx \$90.89$.

#### Load Consolidation and Routing

Consolidating shipments into fewer loads is a bin-packing problem, and sequencing multi-stop routes is a vehicle routing problem (VRP). A capacitated VRP (CVRP) with depot $0$, customer set $C$, travel cost $c_{ij}$, demand $q_i$ and vehicle capacity $Q$ is:

$$\min \sum_{i}\sum_{j \ne i} c_{ij}\,x_{ij}$$

subject to every customer being entered and left exactly once, the demand on each route not exceeding $Q$, and subtours being eliminated, where $x_{ij} \in \{0,1\}$ indicates that a vehicle drives directly from $i$ to $j$. The problem is NP-hard, so TMS engines use heuristics and metaheuristics. A classic constructive heuristic is the Clarke-Wright savings algorithm, which merges routes in order of the savings:

$$s_{ij} = c_{0i} + c_{0j} - c_{ij}$$

Production planning engines add time windows, driver hours-of-service, equipment compatibility, pickup and delivery pairing and cost trade-offs between mode and service.

**Example: First-Fit-Decreasing Load Building (Python)**

```python
CAPACITY = 12000  # kg per truck
shipments = {"S1": 8000, "S2": 6000, "S3": 5000, "S4": 4000, "S5": 3000, "S6": 2500}

def first_fit_decreasing(items, cap):
    bins = []  # each bin: [remaining_capacity, [shipment_ids]]
    for sid, w in sorted(items.items(), key=lambda kv: kv[1], reverse=True):
        for b in bins:
            if b[0] >= w:
                b[0] -= w
                b[1].append(sid)
                break
        else:
            bins.append([cap - w, [sid]])
    return bins

bins = first_fit_decreasing(shipments, CAPACITY)
for i, (rem, ids) in enumerate(bins, 1):
    print(f"Truck {i}: {ids} load={CAPACITY - rem}")
total = sum(shipments.values())
print(f"Utilization={total / (len(bins) * CAPACITY):.1%}")
```

**Output**

```text
Truck 1: ['S1', 'S4'] load=12000
Truck 2: ['S2', 'S3'] load=11000
Truck 3: ['S5', 'S6'] load=5500
Utilization=79.2%
```

The total weight is 28,500 kg, so three trucks is the minimum. The example ignores volume, delivery windows, stop sequence and product compatibility, all of which a production TMS considers.

#### Tendering and Routing Guides

A *routing guide* ranks carriers per lane, usually with primary, secondary and tertiary choices and volume allocation targets. The TMS sends a tender to the primary carrier with a response timer. On rejection or timeout it cascades to the next carrier, and eventually to a spot-market or broker channel. Typical tracked metrics are tender acceptance rate, first-tender acceptance rate and spot-market share.

#### Incoterms and Control of Transportation

Incoterms 2020 rules, published by the International Chamber of Commerce, divide tasks, costs and risk between seller and buyer. They determine which party's TMS plans each leg.

| Rule | Who Arranges Main Carriage | Implication for Execution Systems |
| --- | --- | --- |
| EXW (Ex Works) | Buyer | Buyer's TMS plans pickup at the supplier's dock |
| FCA (Free Carrier) | Buyer | Buyer's TMS plans main carriage, seller delivers to named place |
| CPT, CIP | Seller | Seller's TMS plans, buyer needs shipment visibility feeds |
| DAP (Delivered at Place) | Seller | Seller's TMS plans to the destination |
| DDP (Delivered Duty Paid) | Seller | Seller also handles import clearance and duties |
| FOB, CIF (sea-only rules) | Buyer (FOB), Seller (CIF) | Port-to-port ocean visibility and customs events become critical |

When a Tier-1 supplier ships EXW or FCA, the focal company's TMS needs the supplier's ready-to-ship data (from the supplier's WMS) to plan inbound freight. When the supplier ships DAP, the focal company depends on the supplier's TMS or carrier events for inbound visibility.

#### TMS Data Model

| Entity | Key Attributes |
| --- | --- |
| Transportation requirement or order release | Origin, destination, ready date, delivery window, handling units, weights, volumes, service level |
| Shipment | Consolidated requirement(s), mode, carrier, equipment, status |
| Load or trip | Ordered stops, equipment, driver or carrier reference |
| Stop | Location, appointment, activities (pickup, delivery), arrival and departure times |
| Carrier | SCAC or other identifier, modes, equipment, insurance, performance |
| Lane and rate | Origin-destination, rate basis, validity, surcharges |
| Tracking event | Type, timestamp, position, source, confidence |
| Freight invoice | Carrier, shipment reference, charges, audit result |

#### Standards and Interfaces

| Business Document | ANSI X12 | UN/EDIFACT | Notes |
| --- | --- | --- | --- |
| Load tender | 204 | IFTMIN (instruction) | Shipper to carrier |
| Tender response | 990 | Application response | Carrier acceptance or rejection |
| Shipment status | 214 | IFTSTA | Carrier milestone events |
| Freight invoice | 210 | IFTFCC / INVOIC | Carrier to shipper |
| Bill of lading | 211 | IFTMIN | Shipping instruction and receipt |
| Warehouse shipping order and advice | 940 and 945 | Per implementation | Shipper-to-3PL and 3PL-to-shipper |

Ocean and air have additional data standards. The Digital Container Shipping Association (DCSA) publishes standard APIs and data models for ocean carrier events and booking, and IATA ONE Record is a data model and API standard for air cargo. Many carriers and visibility platforms also expose proprietary REST APIs. Message codes and support differ by trading partner and implementation guide.

#### Transportation Metrics

| Metric | Formula | Interpretation |
| --- | --- | --- |
| Load utilization | $\dfrac{\text{load weight or cube}}{\text{equipment capacity}}$ | Consolidation efficiency |
| Freight cost per unit | $\dfrac{\text{total freight cost}}{\text{units shipped}}$ | Cost to serve |
| Tender acceptance rate | $\dfrac{\text{tenders accepted}}{\text{tenders offered}}$ | Carrier-network health |
| On-time pickup and delivery | $\dfrac{\text{on-time stops}}{\text{total stops}}$ | Carrier service |
| Empty-mile percentage | $\dfrac{\text{empty miles}}{\text{total miles}}$ | Network balance (private fleets) |
| Invoice audit variance | $\dfrac{\text{billed} - \text{rated}}{\text{rated}}$ | Billing accuracy |
| Emissions intensity | $\dfrac{\text{CO}_2\text{e}}{\text{tonne-km}}$ | Sustainability reporting basis |

---

### Manufacturing Execution Systems

#### Role and Scope

An MES controls and records production at the shop-floor level. It receives production orders from the ERP, decomposes them into operations, schedules them in detail against equipment, labor and materials, dispatches work, collects actuals (quantities, scrap, times, parameters), enforces quality and procedural checks, tracks product and material genealogy, and reports confirmations back to the ERP. ISA-95 uses the broader term *manufacturing operations management* (MOM) for four operation categories: production, maintenance, quality and inventory.

#### Core Functions

The MESA International functional model describes eleven MES functions that remain a common checklist:

| Function | Description | Typical Data Produced |
| --- | --- | --- |
| Resource allocation and status | Track and assign machines, tools, labor, materials | Equipment status, reservations |
| Operations and detailed scheduling | Sequence operations against finite resources | Schedule, sequence |
| Dispatching production units | Release jobs, lots and batches to work centers | Dispatch lists, work instructions |
| Document control | Manage work instructions, specifications, recipes | Controlled documents, versions |
| Data collection and acquisition | Capture process and production data | Counts, parameters, cycle times |
| Labor management | Track attendance, skills, certification, labor time | Operator logs, qualifications |
| Quality management | In-process inspection, SPC, nonconformance handling | Inspection results, defects, holds |
| Process management | Monitor and, where applicable, direct the process | Alarms, parameter deviations |
| Maintenance management | Schedule and record maintenance | Work orders, downtime causes |
| Product tracking and genealogy | Record what was made from what, where and when | Lot, serial and material genealogy |
| Performance analysis | Compare actuals to targets | OEE, yield, schedule adherence |

#### Production Types

| Aspect | Discrete | Batch Process | Continuous Process |
| --- | --- | --- | --- |
| Unit of work | Work order, serial number | Batch, lot | Run or campaign |
| Control model | Routings, operations | Recipes (ISA-88 batch control) | Setpoints and flows |
| Tracking | Serial or lot per unit | Batch record, material lots | Time-based sampling, tag history |
| Typical record | Traveler, routing history | Electronic batch record | Process historian trends |
| Typical industries | Automotive, electronics, machinery | Food, chemicals, pharmaceuticals | Refining, paper, power |

#### ISA-95 Information Model

ISA-95 Part 2 defines object models that structure information exchanged between enterprise and plant systems:

| Model | Contents |
| --- | --- |
| Equipment | Enterprise, site, area, work center, work unit hierarchy |
| Material | Material definitions, lots, sublots |
| Personnel | Roles, qualifications, persons |
| Physical asset | Individual assets (tools, fixtures) and their classes |
| Process segment | Reusable production steps with resource requirements |
| Product definition | Bills of material and resources for each product segment |
| Production schedule and performance | Requests (what to make) and responses (what was made) |

Part 5 defines business-to-manufacturing transactions using verb-based patterns (such as Get, Process, Change, Cancel and Sync). MESA's B2MML is an XML implementation of the ISA-95 models, widely used for ERP-to-MES integration.

**Example: Production Work Order Message (illustrative)**

```json
{
  "workOrderId": "WO-9041",
  "erpProductionOrder": "1000045812",
  "product": { "sku": "BRK-ASM-220", "revision": "C" },
  "plannedQty": 2600,
  "uom": "EA",
  "plannedStart": "2026-11-09T06:00:00Z",
  "plannedEnd": "2026-11-11T18:00:00Z",
  "operations": [
    { "seq": 10, "workCenter": "WC-CAST-INSPECT", "ideal_cycle_sec": 20 },
    { "seq": 20, "workCenter": "WC-MACHINE-04", "ideal_cycle_sec": 45 },
    { "seq": 30, "workCenter": "WC-ASSY-02", "ideal_cycle_sec": 60 }
  ],
  "materials": [
    { "sku": "CASTING-HOUSING-A", "qtyPer": 1, "backflush": false, "lotControlled": true }
  ],
  "state": "DISPATCHED"
}
```

#### Shop-Floor Data Collection

| Technology | Role |
| --- | --- |
| OPC UA (IEC 62541) | Vendor-neutral, information-modelled machine and PLC data access |
| MQTT (ISO/IEC 20922) | Lightweight publish-subscribe for edge-to-platform telemetry |
| Sparkplug B | Specification that defines payloads, topic structure and state management on MQTT for industrial use |
| Machine and operator terminals | Manual declarations (start, stop, downtime reason, scrap) |
| Auto-ID | Barcode, 2D codes, RFID for material and product identification |
| Historian | Time-series store for high-frequency process data |

An MQTT topic naming convention following the equipment hierarchy keeps data discoverable, for example `acme/plant01/assembly/line2/cell4/oee`. A *unified namespace* approach centralizes such topics on a broker as the shared real-time data layer. Topic design varies by organization.

#### Quality Management and Process Capability

In-process quality combines inspection plans, statistical process control (SPC) and automatic holds. For an X-bar chart with subgroup size $n$, the control limits around the grand mean $\bar{\bar{x}}$ with process standard deviation $\sigma$ are:

$$UCL, LCL = \bar{\bar{x}} \pm 3\frac{\sigma}{\sqrt{n}}$$

Process capability is commonly summarized by $C_{pk}$:

$$C_{pk} = \min\left(\frac{USL-\mu}{3\sigma},\ \frac{\mu-LSL}{3\sigma}\right)$$

For a dimension with $USL=10.30$, $LSL=9.70$, $\mu=10.02$ and $\sigma=0.06$: the upper index is $0.28/0.18 \approx 1.56$, the lower index is $0.32/0.18 \approx 1.78$, so $C_{pk} \approx 1.56$. Customers in tiered supply chains frequently require suppliers to report $C_{pk}$ on critical characteristics, and the MES is the usual source.

#### Overall Equipment Effectiveness

OEE measures how well scheduled production time is used:

$$OEE = A \times P \times Q$$



$$A = \frac{T_{run}}{T_{planned}},\qquad P = \frac{t_{ideal} \cdot N_{total}}{T_{run}},\qquad Q = \frac{N_{good}}{N_{total}}$$

where $T_{planned}$ is planned production time, $T_{run}$ is actual run time after stops, $t_{ideal}$ is the ideal cycle time, $N_{total}$ is total units produced and $N_{good}$ is units that passed quality.

**Example: OEE Calculation**

A line has 480 minutes of planned time and 60 minutes of downtime. The ideal cycle time is 0.5 minutes per unit. The line produced 760 units, of which 722 were good.

```python
planned_min = 480
downtime_min = 60
ideal_cycle_min = 0.5
total_count = 760
good_count = 722

run_min = planned_min - downtime_min
availability = run_min / planned_min
performance = (ideal_cycle_min * total_count) / run_min
quality = good_count / total_count
oee = availability * performance * quality

print(f"availability={availability:.3f} performance={performance:.3f} "
      f"quality={quality:.3f} oee={oee:.3f}")
```

**Output**

```text
availability=0.875 performance=0.905 quality=0.950 oee=0.752
```

The line delivers about 75.2% of its theoretical output. Definitions of planned time and ideal cycle time must be agreed in advance, because OEE values are not comparable across plants that count them differently.

#### Flow Metrics

Little's Law relates average work-in-process to throughput and cycle time:

$$WIP = TH \times CT$$

A cell with throughput of 50 units per hour and an average cycle time of 4 hours holds about 200 units of WIP. Reducing cycle time at constant throughput reduces WIP proportionally.

#### MES Integration Patterns

| Interaction | Direction | Content |
| --- | --- | --- |
| Production order release | ERP to MES | Order, BOM, routing, quantities, dates |
| Production confirmation | MES to ERP | Good quantity, scrap, activity times, material consumption |
| Material staging request | MES to WMS | Components and quantities required at line-side by time |
| Finished goods receipt | MES to WMS and ERP | Lot, quantity, quality status, storage destination |
| Specification and recipe download | MES to equipment | Setpoints, program numbers |
| Genealogy publication | MES to quality, traceability and customer systems | Input lots consumed per output lot |
| Maintenance and downtime | MES to maintenance system | Failure codes, downtime events |

*Backflushing* automatically deducts components from inventory based on the BOM when a quantity is confirmed. It reduces transaction effort but can distort inventory when actual consumption deviates from the BOM, so critical lot-controlled components are often scanned and consumed explicitly.

#### Genealogy and Traceability

*Forward tracing* identifies every output lot and shipment that includes a given input lot. *Backward tracing* identifies every input lot used to make a given output lot.

**Example: Forward Trace Query (PostgreSQL syntax)**

```sql
WITH RECURSIVE fwd AS (
    SELECT g.input_lot, g.output_lot, 1 AS depth
    FROM lot_genealogy g
    WHERE g.input_lot = 'SUPLOT-A-2026-1107'
  UNION ALL
    SELECT g.input_lot, g.output_lot, f.depth + 1
    FROM fwd f
    JOIN lot_genealogy g ON g.input_lot = f.output_lot
    WHERE f.depth < 10
)
SELECT DISTINCT s.shipment_id, s.customer_id, s.ship_date
FROM fwd f
JOIN shipment_lot s ON s.lot_no = f.output_lot
ORDER BY s.ship_date;
```

The depth cap guards against cycles from bad data. Genealogy is normally a directed acyclic graph, because a lot cannot be an ancestor of itself. Backward tracing swaps the join direction. Recursive syntax varies across database engines, and very large genealogies are often handled in graph databases or precomputed.

---

### Integrated Architecture

#### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 540" width="960" height="540" font-family="Arial, Helvetica, sans-serif">
<title>Execution Systems Reference Architecture (svg_diagram)</title>
<rect x="0" y="0" width="960" height="540" fill="#FFFFFF" />
<text x="20" y="30" font-size="18" font-weight="bold" fill="#111111">Execution Systems Reference Architecture (svg_diagram)</text>
<rect x="20" y="48" width="640" height="84" rx="8" fill="#E8F1FB" stroke="#444444" />
<text x="34" y="70" font-size="14" font-weight="bold" fill="#111111">Planning and Enterprise Layer (ISA-95 Level 4)</text>
<rect x="34" y="82" width="196" height="40" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="44" y="99" font-size="12" font-weight="bold" fill="#111111">ERP</text>
<text x="44" y="114" font-size="11" fill="#111111">Finance, procurement, MRP</text>
<rect x="246" y="82" width="196" height="40" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="256" y="99" font-size="12" font-weight="bold" fill="#111111">APS and S&amp;OP</text>
<text x="256" y="114" font-size="11" fill="#111111">Demand and supply plans</text>
<rect x="458" y="82" width="196" height="40" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="468" y="99" font-size="12" font-weight="bold" fill="#111111">S2P and SRM</text>
<text x="468" y="114" font-size="11" fill="#111111">Sourcing, supplier management</text>
<rect x="20" y="144" width="640" height="104" rx="8" fill="#E6F5E9" stroke="#444444" />
<text x="34" y="166" font-size="14" font-weight="bold" fill="#111111">Supply Chain Execution Layer (ISA-95 Level 3 equivalent)</text>
<rect x="34" y="180" width="140" height="56" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="44" y="197" font-size="12" font-weight="bold" fill="#111111">OMS</text>
<text x="44" y="212" font-size="11" fill="#111111">Promising, sourcing,</text>
<text x="44" y="226" font-size="11" fill="#111111">orchestration</text>
<rect x="190" y="180" width="140" height="56" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="200" y="197" font-size="12" font-weight="bold" fill="#111111">WMS</text>
<text x="200" y="212" font-size="11" fill="#111111">Receiving, putaway,</text>
<text x="200" y="226" font-size="11" fill="#111111">picking, shipping</text>
<rect x="346" y="180" width="140" height="56" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="356" y="197" font-size="12" font-weight="bold" fill="#111111">TMS</text>
<text x="356" y="212" font-size="11" fill="#111111">Planning, tendering,</text>
<text x="356" y="226" font-size="11" fill="#111111">tracking, audit</text>
<rect x="502" y="180" width="140" height="56" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="512" y="197" font-size="12" font-weight="bold" fill="#111111">MES</text>
<text x="512" y="212" font-size="11" fill="#111111">Work orders, tracking,</text>
<text x="512" y="226" font-size="11" fill="#111111">quality, genealogy</text>
<rect x="20" y="260" width="640" height="60" rx="8" fill="#F3E8FA" stroke="#444444" />
<text x="34" y="282" font-size="14" font-weight="bold" fill="#111111">Integration and Event Backbone</text>
<text x="34" y="304" font-size="12" fill="#111111">APIs, event streaming, EDI and cXML gateway, iPaaS, file transfer</text>
<rect x="20" y="332" width="640" height="96" rx="8" fill="#FDEFD9" stroke="#444444" />
<text x="34" y="354" font-size="14" font-weight="bold" fill="#111111">Equipment and Control Layer (ISA-95 Levels 0 to 2)</text>
<rect x="34" y="366" width="140" height="52" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="44" y="383" font-size="12" font-weight="bold" fill="#111111">WES and WCS</text>
<text x="44" y="398" font-size="11" fill="#111111">Equipment control,</text>
<text x="44" y="411" font-size="11" fill="#111111">task orchestration</text>
<rect x="190" y="366" width="140" height="52" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="200" y="383" font-size="12" font-weight="bold" fill="#111111">SCADA and PLC</text>
<text x="200" y="398" font-size="11" fill="#111111">Line supervision,</text>
<text x="200" y="411" font-size="11" fill="#111111">machine control</text>
<rect x="346" y="366" width="140" height="52" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="356" y="383" font-size="12" font-weight="bold" fill="#111111">Automation</text>
<text x="356" y="398" font-size="11" fill="#111111">AMR, AS/RS, sorters,</text>
<text x="356" y="411" font-size="11" fill="#111111">forklifts</text>
<rect x="502" y="366" width="140" height="52" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="512" y="383" font-size="12" font-weight="bold" fill="#111111">Auto-ID and IoT</text>
<text x="512" y="398" font-size="11" fill="#111111">Scanners, RFID, GPS,</text>
<text x="512" y="411" font-size="11" fill="#111111">sensors, telematics</text>
<rect x="20" y="440" width="640" height="84" rx="8" fill="#EEEEEE" stroke="#444444" />
<text x="34" y="462" font-size="14" font-weight="bold" fill="#111111">Data and Analytics Layer</text>
<text x="34" y="484" font-size="12" fill="#111111">Master data management (items, locations, partners, calendars)</text>
<text x="34" y="502" font-size="12" fill="#111111">Event store and EPCIS repository, lakehouse, KPI marts, lineage</text>
<line x1="662" y1="290" x2="698" y2="290" stroke="#333333" stroke-width="2" marker-start="url(#arrowhead)" marker-end="url(#arrowhead)" />
<rect x="700" y="48" width="240" height="476" rx="8" fill="#FFF8D6" stroke="#444444" />
<text x="712" y="70" font-size="14" font-weight="bold" fill="#111111">External Ecosystem</text>
<rect x="712" y="82" width="216" height="54" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="104" font-size="12" font-weight="bold" fill="#111111">Customers and Channels</text>
<text x="722" y="122" font-size="11" fill="#111111">Retail, B2B, marketplaces</text>
<rect x="712" y="144" width="216" height="54" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="166" font-size="12" font-weight="bold" fill="#111111">Tier-1 Suppliers</text>
<text x="722" y="184" font-size="11" fill="#111111">ASN, quality data, lots</text>
<rect x="712" y="206" width="216" height="54" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="228" font-size="12" font-weight="bold" fill="#111111">Tier-2 and Tier-3 Suppliers</text>
<text x="722" y="246" font-size="11" fill="#111111">Declared or networked data</text>
<rect x="712" y="268" width="216" height="54" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="290" font-size="12" font-weight="bold" fill="#111111">Carriers and 3PLs</text>
<text x="722" y="308" font-size="11" fill="#111111">Tenders, status, POD</text>
<rect x="712" y="330" width="216" height="54" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="352" font-size="12" font-weight="bold" fill="#111111">Ports, Customs, Terminals</text>
<text x="722" y="370" font-size="11" fill="#111111">Clearance and milestones</text>
<rect x="712" y="392" width="216" height="54" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="414" font-size="12" font-weight="bold" fill="#111111">Visibility Networks</text>
<text x="722" y="432" font-size="11" fill="#111111">Control towers, track and trace</text>
<rect x="712" y="454" width="216" height="54" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="476" font-size="12" font-weight="bold" fill="#111111">Regulators and Auditors</text>
<text x="722" y="494" font-size="11" fill="#111111">Traceability, safety records</text>
</svg>

#### Deployment Archetypes

| Archetype | Description | Advantages | Trade-offs |
| --- | --- | --- | --- |
| ERP-embedded modules | The ERP vendor's native warehouse, transportation and production modules | Single data model, fewer interfaces | Functional depth may lag specialized products |
| Best-of-breed execution | Separate WMS, TMS, OMS and MES, integrated through middleware | Best functional fit per domain | Highest integration and governance burden |
| Suite from a supply chain vendor | Several execution systems from one vendor on a common platform | Pre-integrated, consistent data | Vendor dependence, uneven depth across modules |
| 3PL-hosted | The logistics provider operates WMS and TMS and exposes data to the client | Fast start, variable cost | Data access and control depend on the contract |
| Composable or event-driven | Capabilities exposed as services orchestrated through an event backbone | Flexibility, incremental change | Needs strong data governance and engineering maturity |
| Edge plus cloud | MES and warehouse control at the edge with cloud-hosted orchestration and analytics | Plant autonomy with central visibility | Synchronization and operational complexity |

Representative products change with acquisitions and rebranding, so verify current offerings. The market includes ERP vendors' native modules, dedicated WMS and TMS vendors, OMS platforms and MES or MOM suites.

#### End-to-End Document and Event Flow

```mermaid
sequenceDiagram
    participant Cust as Customer or Channel
    participant OMS
    participant ERP
    participant MES
    participant WMS
    participant TMS
    participant Car as Carrier
    Cust->>OMS: Submit order
    OMS->>OMS: Validate, promise and source
    OMS->>ERP: Create sales order and check credit
    ERP-->>OMS: Credit approved
    alt Make-to-order or stock shortage
        OMS->>ERP: Request production
        ERP->>MES: Release production order
        MES-->>ERP: Production confirmation and lot data
        MES->>WMS: Finished goods receipt notice
    end
    OMS->>WMS: Release fulfillment request
    WMS->>WMS: Allocate, pick, pack
    WMS->>TMS: Shipment ready with weights and dimensions
    TMS->>Car: Tender load
    Car-->>TMS: Accept tender
    WMS->>WMS: Load and ship confirm
    WMS-->>OMS: Shipment confirmation
    WMS-->>ERP: Goods issue posting
    Car-->>TMS: Status events and proof of delivery
    TMS-->>OMS: Delivery status
    OMS-->>Cust: Tracking and delivery notification
```

#### Handoff Ownership

| Handoff | From | To | Owner of the State Transition | Typical Failure Mode |
| --- | --- | --- | --- | --- |
| Fulfillment release | OMS | WMS | OMS until WMS acknowledges | Duplicate release on retry |
| Shipment-ready notice | WMS | TMS | WMS | Missing weights or dimensions causing wrong rating |
| Tender | TMS | Carrier | TMS | Timeout without response |
| Ship confirm | WMS | OMS and ERP | WMS | Goods issue posted but order not updated |
| Production confirmation | MES | ERP | MES | Backflush quantity mismatch |
| Finished goods receipt | MES | WMS | MES until WMS confirms receipt | Lot status lost in transit |
| Delivery event | Carrier | TMS | Carrier | Late or missing status scans |

#### Event Catalog

| Event | Typical Producer | Typical Consumers |
| --- | --- | --- |
| OrderPromised, OrderReleased, OrderCancelled | OMS | WMS, ERP, customer notifications |
| AsnReceived, GoodsReceived, PutawayCompleted | WMS | ERP, OMS, supplier portal |
| PickConfirmed, ShipmentConfirmed | WMS | OMS, TMS, ERP |
| TenderAccepted, TenderRejected | TMS | OMS, WMS, control tower |
| ArrivedAtStop, DepartedStop, ProofOfDelivery | TMS (from carrier) | OMS, customers, analytics |
| ProductionStarted, ProductionCompleted, LotConsumed | MES | ERP, WMS, traceability |
| QualityHold, QualityRelease | MES or WMS | OMS (availability), ERP |
| MachineStateChanged | MES or equipment | OEE analytics, maintenance |

**Example: Canonical Event**

```json
{
  "eventType": "wms.shipment.confirmed",
  "eventId": "9f3c1b0e-5d6a-4c1e-9b7f-2a6d1e4c8a10",
  "occurredAt": "2026-11-07T09:42:17Z",
  "producer": "WMS-DC03",
  "schemaVersion": "1.2",
  "correlation": {
    "salesOrderId": "SO-100234",
    "fulfillmentId": "FG-100234-1",
    "shipmentId": "SHP-778812"
  },
  "payload": {
    "carrier": "CARRIER-0042",
    "handlingUnits": [
      { "sscc": "003412345600000012", "gross_kg": 412.5, "contents": [{ "gtin": "09506000134352", "lot": "L-2026-0881", "qty": 120 }] }
    ]
  }
}
```

Identifiers are fictional.

#### Integration Design Rules

- **At-least-once delivery with idempotent consumers:** every event carries a unique `eventId`, and consumers deduplicate on it.
- **Ordering per business key:** partition streams by order, shipment or lot so that events for one entity are processed in order.
- **Outbox pattern:** write the business change and the outgoing event in the same database transaction, then publish from the outbox.
- **Sagas for cross-system consistency:** a long-running business transaction (promise, allocate, release, ship, invoice) is coordinated by compensating actions rather than distributed locks.
- **Schema governance:** versioned schemas with backward-compatibility checks.
- **Asynchronous by default for execution events, synchronous for promise and availability calls:** a customer-facing availability check needs a low-latency response, while a pick confirmation does not.
- **Time handling:** store timestamps in UTC with the originating time zone where local time matters (dock appointments, shift calendars).

---

### Information and Data Architecture

#### Data Domains and System of Record

| Data Object | Authoritative System (typical) | Consumers | Notes |
| --- | --- | --- | --- |
| Customer order and promise | OMS | WMS, ERP, customer service | ERP holds the financial sales document |
| Item master | ERP or PLM with MDM | OMS, WMS, TMS, MES | Dimensions and weights drive slotting, cartonization and rating |
| Location and partner master | MDM | All execution systems | GLN-based identification supports cross-company exchange |
| Physical inventory by location, lot, status | WMS (warehouse), MES (WIP) | OMS (availability), ERP (valuation) | ERP often holds quantity and value only at storage-location level |
| Available-to-sell | OMS or inventory visibility service | Channels, customer service | Derived from WMS, ERP and supply data |
| Shipment and freight cost | TMS | ERP (accruals, settlement), analytics | Carrier events enter here |
| Production actuals and genealogy | MES | ERP, quality, customers | Basis for recalls and certificates |
| Specifications, recipes, work instructions | MES, PLM | Operators, equipment | Under document control |
| Financial postings | ERP | Auditors, reporting | Execution systems send confirmed events |

#### Identification Standards

| Standard | Identifies | Use in Execution |
| --- | --- | --- |
| GTIN | Trade item | Scanning, order lines, catalog |
| GLN | Party or location | Ship-from, ship-to, dock doors, warehouses |
| SSCC | Logistics unit (pallet, parcel, container) | LPN, ASN contents, tracking across organizations |
| Lot or batch number (GS1 application identifier 10) | Production lot | Genealogy, recall, expiry control |
| Serial number (application identifier 21) | Individual unit | Serialization regimes, warranty |
| GS1-128 and GS1 DataMatrix | Barcode carriers for the above | Labels on cases, pallets, items |
| GS1 EPCIS and Core Business Vocabulary (CBV) | Event data model and vocabulary (what, where, when, why) | Cross-organization traceability events |

**Example: EPCIS 2.0 Transformation Event (illustrative)**

A transformation event records inputs consumed and outputs produced, which is the basic building block of genealogy across organizations.

```json
{
  "@context": ["https://ref.gs1.org/standards/epcis/2.0.0/epcis-context.jsonld"],
  "type": "EPCISDocument",
  "schemaVersion": "2.0",
  "creationDate": "2026-11-07T08:00:00Z",
  "epcisBody": {
    "eventList": [
      {
        "type": "TransformationEvent",
        "eventTime": "2026-11-07T06:30:00Z",
        "eventTimeZoneOffset": "+00:00",
        "inputQuantityList": [
          { "epcClass": "https://id.gs1.org/01/09506000134352/10/I-501", "quantity": 500, "uom": "KGM" }
        ],
        "outputQuantityList": [
          { "epcClass": "https://id.gs1.org/01/09506000134369/10/C-910", "quantity": 480, "uom": "C62" }
        ],
        "bizStep": "urn:epcglobal:cbv:bizstep:creating_class_instance",
        "readPoint": { "id": "https://id.gs1.org/414/9521141000014" }
      }
    ]
  }
}
```

Identifiers, check digits and quantities are fictional. Validate real payloads against the published EPCIS and CBV specifications.

#### Inventory Views and Reconciliation

The same stock appears in several systems at different granularities:

| View | Granularity | Update Latency | Purpose |
| --- | --- | --- | --- |
| WMS physical inventory | Location, LPN, lot, status | Seconds | Operations |
| ERP inventory | Plant and storage location, quantity and value | Seconds to batch | Financial valuation |
| OMS availability | SKU by node or region, net of reservations | Seconds to minutes | Customer promising |
| MES WIP | Work order, operation, lot | Seconds | Production control |
| TMS in-transit | Shipment, estimated arrival | Minutes | Pipeline visibility |

Differences between these views (*inventory drift*) arise from timing, failed messages, manual adjustments and counting errors. Standard controls are event-driven synchronization, periodic full-snapshot reconciliation, tolerance-based alerts and a defined owner for each adjustment type.

#### Master Data Requirements

| Master Data | Needed By | Consequence of Poor Quality |
| --- | --- | --- |
| Item dimensions, weight, unit-of-measure conversions | WMS, TMS, OMS | Wrong cartonization, mis-rated freight, failed pallet building |
| Location hierarchy and capacity | WMS | Bad putaway, congested zones |
| Partner addresses and GLNs | OMS, TMS | Misdelivery, customs delays |
| Calendar and cut-off times | OMS, WMS, TMS | Inaccurate promises |
| Transit-time and lane data | OMS, TMS | Unreliable promise dates |
| Hazard and regulatory attributes | WMS, TMS | Compliance violations |
| BOM, routing, work centers | MES, ERP | Incorrect production dispatch |

#### Data Latency and Storage

- **Operational stores:** relational databases with strong consistency for inventory and order state. Row contention on hot SKUs is a known scalability issue, often addressed through reservation services with optimistic concurrency.
- **Event streams:** durable logs for execution events, with retention matched to replay needs.
- **Time-series stores:** machine and telematics data, with downsampling policies.
- **Analytical stores:** lakehouse or warehouse with conformed dimensions (item, location, partner, calendar) for cross-system KPIs.
- **Graph stores:** lot genealogy and multi-tier supplier relationships, where traversal depth is variable.

---

### Tiered Supply Chain Implications

#### What Each Tier Operates

| Tier | Typical Execution Systems | Data Typically Exported Upstream or Downstream |
| --- | --- | --- |
| Focal company | OMS, WMS, TMS, MES, ERP | Forecasts, purchase orders, inventory positions, quality requirements |
| Tier-1 | ERP, WMS, MES, often a TMS or 3PL | Order confirmations, ASNs, shipment status, lot certificates, performance data |
| Tier-2 | ERP and MES, simpler WMS, often carrier-provided tracking | Order confirmations, ASNs, material certificates, lot identification |
| Tier-3 and raw materials | Minimal systems, spreadsheets, scale tickets, bulk logistics | Mill or batch certificates, declared origin, shipment advice |

System sophistication generally decreases with depth, so an architecture that assumes API-grade integration at every tier will stall. Practical designs offer multiple onboarding paths: portal entry for small suppliers, EDI or API for larger ones, and network or scanner-based event capture where available.

#### Cross-Tier Lot Traceability

```mermaid
flowchart LR
    T3["Tier-3 smelter: ingot lot I-501"] -->|Shipment SSCC-A| T2R["Tier-2 foundry receipt"]
    T2R -->|Consumed in work order WO-77| T2P["Tier-2 casting lots C-910 to C-912"]
    T2P -->|Shipment SSCC-B| T1R["Tier-1 receipt"]
    T1R -->|Consumed in work order WO-312| T1P["Tier-1 brake assembly lots B-2207, B-2208"]
    T1P -->|Shipment SSCC-C| FC["Focal company receipt"]
    FC -->|Consumed in work order WO-9041| FG["Finished vehicle batch V-88"]
```

The chain works only if each link records two things: the **shipment link** (which logistics units carried which lots from seller to buyer, from the seller's WMS and the buyer's receipt) and the **consumption link** (which input lots went into which output lots, from each tier's MES). Missing either link at any tier breaks end-to-end traceability.

**Example: Containment Scope After a Tier-3 Quality Escape**

Suppose ingot lot I-501 is found nonconforming. Assuming one casting per brake assembly and one assembly per vehicle, the units needing action at each node are (illustrative numbers):

| Node | Material Produced or Received | Still in Own Stock or WIP | Already Passed Downstream |
| --- | --- | --- | --- |
| Tier-2 foundry | 4,800 castings produced | 900 | 3,900 shipped to Tier-1 |
| Tier-1 | 3,900 castings received, 2,600 assemblies built | 1,300 castings + 600 assemblies | 2,000 assemblies shipped to focal company |
| Focal company | 2,000 assemblies received | 500 assemblies | 1,500 installed in vehicles |

Containment scope: 900 + 1,300 + 600 + 500 = 3,300 units to quarantine in stock or WIP, plus 1,500 vehicles that may require a field action. Without lot-level genealogy at every node, the only safe response is a much broader recall. This is the practical value of the consumption and shipment links above.

#### Visibility Mechanisms

| Mechanism | Description | Limitation |
| --- | --- | --- |
| Advance ship notice and receipt confirmation | Seller's WMS to buyer, buyer's WMS confirmation back | Covers direct trading partners only |
| Carrier event feeds and visibility platforms | Shared milestone and ETA data across carriers | Event quality varies by mode and region |
| Lot certificates and electronic quality documents | MES-generated certificates of conformance or analysis shared with customers | Format harmonization needed |
| EPCIS event sharing | Standardized what-where-when-why events between partners | Requires adoption by the partners |
| Supplier portals | Manual or batch input for suppliers lacking integration | Latency, data quality |
| Control tower | Aggregated cross-system and cross-party monitoring and exception management | Only as good as the feeds beneath it |

#### Data Sharing Considerations

- **Confidentiality:** suppliers may be unwilling to expose customers, prices or capacity to other tiers. Architectures should share only the minimum necessary fields and enforce partner-scoped access.
- **Data ownership and contracts:** agreements should specify which events and attributes are shared, retention, permitted uses and liability for inaccurate data.
- **Interoperability:** adopt open identifiers and event formats (GS1, EPCIS, DCSA, ISA-95-based messages) so each additional partner adds incremental effort rather than a new integration.
- **Confidence and provenance:** data captured through scans or equipment is more reliable than declared data. Store the source with each event so downstream analytics can weight it.

---

### Security, Reliability and Compliance

#### Security Architecture

| Concern | Practice |
| --- | --- |
| IT and OT separation | Segment plant and warehouse-control networks from enterprise networks, with a demilitarized zone between Level 3 and Level 4 systems, following the zone-and-conduit model of IEC 62443 |
| API security | OAuth 2.0 or mutual TLS, scoped credentials per partner, rate limiting |
| Partner access | Role-based access scoped to the partner's own orders, shipments and lots |
| Device security | Managed RF terminals and scanners, certificate-based device identity, patching plans for equipment controllers |
| Segregation of duties | Inventory adjustment authority separated from counting, receiving separated from payment approval |
| Audit trail | Immutable logs of inventory adjustments, order changes, quality dispositions and recipe changes |
| Data protection | Delivery addresses and driver data can be personal data, requiring lawful basis, minimization and retention limits |

#### Reliability and Resilience

- **Offline operation:** warehouses and plants must continue operating if the wide-area link or cloud service fails. Typical designs use local caches, store-and-forward queues for events and local autonomy for MES dispatch and warehouse control.
- **Failover and recovery:** define recovery time and recovery point objectives per system. Order promising and warehouse execution generally have stricter targets than reporting.
- **Peak handling:** peak seasons stress wave release, label printing, carrier APIs and inventory reservation. Load testing at multiples of expected peak volume is standard practice.
- **Graceful degradation:** when a carrier API is slow, fall back to cached rates or a default carrier rather than blocking packing.

#### Compliance Drivers

| Driver | Relevance |
| --- | --- |
| Electronic records and signatures (for example 21 CFR Part 11 in US-regulated life sciences) | MES electronic batch records, validation and audit-trail requirements |
| Good manufacturing and distribution practices (GxP) and computerized-system validation (for example GAMP 5 guidance) | Validation effort for MES and WMS in pharmaceutical and medical-device supply chains |
| Serialization and track-and-trace regimes (pharmaceuticals, food) | Unit- and lot-level event capture and exchange |
| Hazardous materials and dangerous goods regulations | WMS storage segregation rules, TMS documentation and carrier eligibility |
| Customs and trade security programs | TMS and forwarder data exchange for filings and milestones |
| Supply chain due diligence and product-passport initiatives | Upstream material and origin data capture |

Specific regulations, scope and dates differ by jurisdiction and change over time, so verify current requirements for each country and product category.

---

### Implementation Approach

#### Phased Roadmap

| Phase | Focus | Representative Deliverables |
| --- | --- | --- |
| 1. Foundation | Process baseline, master data cleanup, identification standards | Item and location data quality, label standards, ownership model |
| 2. Core execution | WMS and MES deployment at pilot sites, ERP integration | Receiving, putaway, picking, production confirmation live |
| 3. Order and transport | OMS promising and orchestration, TMS planning and tendering | Promise service, routing guides, carrier connectivity |
| 4. Integration backbone | Event streaming, canonical models, reconciliation | Event catalog, schema registry, monitoring |
| 5. Extended visibility | Supplier and carrier feeds, lot genealogy exchange | ASN and EPCIS exchange, control tower |
| 6. Optimization | Slotting, load optimization, predictive alerts, automation | KPI improvements, automation orchestration |

#### Selection Criteria

- Fit with the ERP landscape and existing master data model.
- Data model flexibility: handling units, ownership, lot and serial attributes, multi-tier relationship links.
- Openness: documented APIs, event publication and bulk data export.
- Scalability for peak volume and multi-site operation.
- Industry fit: regulated-industry validation support, process versus discrete manufacturing, 3PL multi-client features.
- Equipment and carrier connectivity: automation vendor integrations, carrier networks and visibility providers.
- Total cost of ownership: licensing, integration, hardware, training and ongoing support.

#### Testing and Cutover

1. Unit and integration testing for every interface, including failure and retry paths.
2. Volume and peak simulation using production-like order profiles.
3. Mock cutovers with inventory loaded by location, lot and status, and with open orders, open shipments and open work orders migrated.
4. Parallel counts and reconciliation between legacy and new systems before go-live.
5. Phased go-live by site or flow (for example inbound first), with hypercare staffing on the floor.
6. Post-go-live monitoring of exception queues, inventory accuracy and order cycle time.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Unclear system of record for inventory | Overselling, phantom stock | Define owners per view and reconcile on a schedule |
| Poor item dimensions and weights | Wrong cartonization, rating errors, failed putaway | Master data governance with measurement validation at receiving |
| Treating WMS and TMS as separate worlds | Late shipment-ready data, rework | Define handoff events and required attributes |
| Genealogy captured only inside a plant | Broad recalls, unverifiable customer claims | Capture shipment and consumption links at every tier |
| Synchronous point-to-point integrations | Cascading failures at peak | Event-driven integration with retries and queues |
| Backflush used for critical components | Inventory distortion and lost traceability | Explicit lot consumption for critical items |
| No offline strategy | Plant or warehouse stoppage during outages | Local autonomy and store-and-forward design |
| Over-customized rules | Upgrade difficulty, hidden defects | Configure standard capabilities first, isolate extensions |
| Ignoring supplier capability differences | Low adoption at deeper tiers | Multiple onboarding paths and phased requirements |
| KPIs without agreed definitions | Disputes and false comparisons | Document formulas, data sources and inclusion rules |

---

### Emerging Directions

- **Robotics and automation orchestration:** autonomous mobile robots, goods-to-person systems and automated storage require coordinated work allocation between WMS, WES and fleet managers.
- **AI-assisted optimization:** demand-sensitive slotting, labor forecasting, ETA prediction and anomaly detection in execution events. [Inference: benefits and accuracy depend heavily on data quality and use case, and results vary between deployments.]
- **Digital twins and simulation:** virtual models of warehouses, networks and production lines used to test layouts, policies and schedules before changing the physical operation.
- **Unified namespace and edge computing:** standardized real-time data topics for manufacturing and warehouse data, with processing close to equipment.
- **Real-time multi-party visibility:** standardized event sharing (EPCIS, DCSA, ONE Record) replacing point-to-point status messaging.
- **Composable execution architecture:** API-first, event-driven services replacing monolithic suites, which raises the importance of data contracts and governance.
- **Product-level data requirements:** emerging regulations such as the EU Digital Product Passport increase demand for structured material and process data across tiers. [Inference: data content, scope and timelines depend on product-specific regulations still being defined.]
- **Autonomous vehicles in logistics:** automation in yard and long-haul transport. [Speculation: adoption timing and scope remain uncertain.]

---

**Key Points**

- OMS, WMS, TMS and MES together convert plans into physical flows and record what actually happened. Each owns a distinct state (order promise, physical inventory, freight execution, production actuals), and clear handoffs prevent conflicting data.
- Accurate item, location and partner master data underpins slotting, cartonization, freight rating, promise dates and production dispatch.
- Promising and sourcing quality depends on trustworthy availability data derived from WMS, ERP, MES and inbound supply.
- Event-driven integration with idempotent consumers, ordered keys and reconciliation controls keeps systems consistent at scale.
- Multi-tier visibility relies on globally unique identifiers and two recorded links at each tier: shipment links between organizations and consumption links within each plant.
- Execution systems require operational resilience, including offline modes, peak-load capacity and IT-OT security separation.

**Conclusion**

Order, warehouse, transportation and manufacturing execution systems are the operational core of a supply chain information architecture. Their value is realized not by any single product but by the way they are connected: an OMS that promises against reliable inventory, a WMS that turns releases into precise physical work, a TMS that moves and pays for freight efficiently, and an MES that records exactly how each lot was made. Extending this beyond the focal company requires standard identifiers, shared event semantics and lot-level links across organizational boundaries, together with onboarding paths that match each tier's technical capability. Organizations that treat execution data as a governed enterprise asset can respond faster to disruptions, contain quality events precisely and give customers dependable promises.

**Related Topics**

- ISA-95 and ISA-88 information models in depth
- Order promising algorithms and inventory visibility services
- Warehouse automation and warehouse execution system design
- Transportation optimization, vehicle routing and network design
- Freight audit, payment and carrier performance management
- Manufacturing operations management and OEE analytics
- Lot genealogy, recall management and serialization
- GS1 identification, barcodes, and EPCIS event design
- EDI, API and event-streaming integration patterns
- Control towers and multi-party visibility platforms
- Vendor-managed inventory, consignment and cross-docking models
- Industrial cybersecurity (IEC 62443) and IT-OT segmentation
- Digital twins and supply chain simulation
- Computerized system validation in regulated supply chains