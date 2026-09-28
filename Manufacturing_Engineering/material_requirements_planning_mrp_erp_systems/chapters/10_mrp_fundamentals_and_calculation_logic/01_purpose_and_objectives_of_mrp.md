## Purpose and Objectives of MRP


### Definition

Material Requirements Planning (MRP) is a time-phased, demand-driven planning methodology that calculates what materials and components are needed, in what quantities, and by when, to satisfy a production plan or set of independent demand requirements — while simultaneously accounting for existing inventory, open supply, and item lead times. MRP translates a **master production schedule (MPS)** for finished goods into a synchronized, exploded schedule of **dependent demand** for every subordinate component, subassembly, and raw material in the product structure.

MRP was developed to solve a specific historical problem: prior to its widespread adoption (formalized by Joseph Orlicky in the 1970s and popularized through APICS), manufacturers commonly used reorder-point/statistical replenishment methods designed for independent demand items, applied inappropriately to dependent demand items — components whose need is derived entirely from a parent item's build schedule, not from an independent consumption pattern.

### The Core Distinction: Independent vs. Dependent Demand

$$\text{Dependent Demand}_c = \sum_{p} \left( \text{QtyPer}_{p,c} \times \text{PlannedOrderQty}_p \right)$$

where $c$ is a component and $p$ ranges over all parent items in which $c$ is used, per the effective BOM.

| Demand Type | Definition | Appropriate Planning Method |
| --- | --- | --- |
| Independent | Demand not derived from another item's production (finished goods, spare parts sold directly) | Forecasting, reorder point, statistical safety stock |
| Dependent | Demand derived mathematically from a parent item's BOM and planned build quantity | MRP time-phased explosion |

Applying reorder-point logic to dependent-demand components produces systematically wrong results because component demand is inherently **lumpy and discontinuous** (driven by discrete parent order releases) rather than continuous and statistically distributable — a fundamental insight that MRP was purpose-built to address.

### The Three Core Objectives of MRP

#### 1. Ensure Material Availability for Production and Delivery

MRP's primary objective is to guarantee that the right materials are available in the right quantity at the right time to support the production schedule — without which manufacturing cannot execute on schedule. This is achieved by calculating **net requirements** at every level of the BOM, accounting for on-hand inventory and scheduled receipts before generating new planned orders.

$$\text{NetRequirement}_t = \max\left(0, \; \text{GrossRequirement}_t - \text{OnHand}_{t-1} - \text{ScheduledReceipts}_t\right)$$

#### 2. Maintain the Lowest Possible Inventory Levels

MRP's second core objective — distinguishing it sharply from older reorder-point methods — is to **minimize inventory investment** by ordering components only in the quantity and at the time actually needed, rather than maintaining continuous buffer stock for every item. This is the origin of MRP's characterization as a "just-in-time-enabling" or lot-for-lot-capable planning method, in contrast to statistical reorder systems that inherently carry safety stock for every independent-demand assumption applied to every item.

#### 3. Plan Manufacturing Activities, Delivery Schedules, and Purchasing Activities

MRP's third objective is coordinative: it synchronizes **when** components must be ordered or manufacturing operations must be released, working backward from required completion dates using **lead time offsetting**, so that all subordinate activities across every BOM level complete in time to support the top-level schedule.

$$\text{PlannedOrderRelease}_t = \text{PlannedOrderReceipt}_{t} - \text{LeadTime}$$

### The MRP Logic Flow

```mermaid
flowchart TD
    A["Master Production Schedule (MPS)"] --> B["Gross Requirements for Top-Level Item"]
    B --> C["Net Against On-Hand + Scheduled Receipts"]
    C --> D["Generate Planned Order Receipt"]
    D --> E["Offset by Lead Time to Get Planned Order Release"]
    E --> F["BOM Explosion: Gross Requirements for Components"]
    F --> G{"More BOM Levels?"}
    G -->|Yes| C
    G -->|No| H["Time-Phased Planned Orders at All Levels"]
    H --> I["Purchasing: Planned Purchase Orders"]
    H --> J["Production: Planned Production Orders"]
```

### The Three Primary Inputs to MRP

| Input | Description |
| --- | --- |
| Master Production Schedule (MPS) | Statement of what end items will be built and when |
| Bill of Materials (BOM) | Product structure defining components and quantities per parent |
| Inventory Records (Item Master) | On-hand quantity, scheduled receipts, lead time, lot sizing rule, safety stock |

These three inputs are sometimes referred to as the "MRP triad" — MRP cannot function correctly if any one input is inaccurate, which is why **inventory record accuracy**, **BOM accuracy**, and **routing/lead-time accuracy** are treated as prerequisites to a functioning MRP system rather than optional refinements.

### SVG Diagram: MRP Inputs and Output (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" font-family="Helvetica, Arial, sans-serif">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">MRP Core Inputs and Output (svg_diagram)</text>
<rect x="40" y="60" width="160" height="60" fill="#dce8f5" stroke="#2e5c9e" />
<text x="120" y="85" text-anchor="middle" font-size="12" font-weight="bold">Master Production</text>
<text x="120" y="102" text-anchor="middle" font-size="12" font-weight="bold">Schedule (MPS)</text>
<rect x="40" y="150" width="160" height="60" fill="#d6ecd6" stroke="#2e7d4f" />
<text x="120" y="175" text-anchor="middle" font-size="12" font-weight="bold">Bill of Materials</text>
<text x="120" y="192" text-anchor="middle" font-size="12" font-weight="bold">(BOM)</text>
<rect x="40" y="240" width="160" height="50" fill="#f5e6c8" stroke="#b8860b" />
<text x="120" y="262" text-anchor="middle" font-size="12" font-weight="bold">Inventory Records</text>
<text x="120" y="278" text-anchor="middle" font-size="11">(on-hand, lead time)</text>
<line x1="200" y1="90" x2="320" y2="150" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="200" y1="180" x2="320" y2="165" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="200" y1="265" x2="320" y2="185" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="330" y="130" width="260" height="80" fill="#e8dcf5" stroke="#7d3c98" />
<text x="460" y="155" text-anchor="middle" font-size="13" font-weight="bold">MRP Engine</text>
<text x="460" y="175" text-anchor="middle" font-size="11">Netting + Lead Time Offset</text>
<text x="460" y="192" text-anchor="middle" font-size="11">+ BOM Explosion</text>
<line x1="460" y1="210" x2="460" y2="240" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="360" y="240" width="200" height="50" fill="#fde2e2" stroke="#c0392b" />
<text x="460" y="270" text-anchor="middle" font-size="12" font-weight="bold">Time-Phased Planned Orders</text>
</svg>

### MRP's Position Within Broader Manufacturing Planning

MRP does not operate in isolation. It sits within a hierarchy commonly described (per APICS/ASCM terminology) as:

| Level | Planning Horizon | Focus |
| --- | --- | --- |
| Sales & Operations Planning (S&OP) | 12–24+ months | Aggregate demand/supply balancing, resource planning |
| Master Production Schedule (MPS) | Weeks to months | Specific end-item build quantities and timing |
| Material Requirements Planning (MRP) | Days to months | Component-level time-phased requirements |
| Capacity Requirements Planning (CRP) | Same horizon as MRP | Validates planned orders against available capacity |
| Shop Floor Control / Execution | Days | Order release, dispatching, tracking |

MRP is purely a **material-focused, infinite-capacity** calculation by design in its classical form — it does not consider whether sufficient machine or labor capacity exists to execute the planned orders it generates. This is a deliberate scope boundary: **Capacity Requirements Planning (CRP)** is the complementary process that validates MRP's output against finite capacity, and the combined discipline extends into **Manufacturing Resource Planning (MRP II)**.

### Evolution: MRP → MRP II → ERP

- **MRP (Material Requirements Planning)**: material planning only — the original 1960s–70s scope.
- **MRP II (Manufacturing Resource Planning)**: extends MRP to include capacity planning, shop floor control, and financial integration (cost accounting tied to production activity), formalized through the 1980s.
- **ERP (Enterprise Resource Planning)**: extends MRP II beyond manufacturing to integrate finance, HR, CRM, and other enterprise functions on a unified data platform, becoming the dominant terminology from the 1990s onward.

MRP's original objectives — material availability, minimum inventory, and coordinated scheduling — remain embedded as the calculation core inside virtually every modern ERP system's manufacturing/planning module, even though the surrounding system now covers vastly more functional scope.

### Key Points

- MRP's three core objectives are: **ensure material availability**, **minimize inventory investment**, and **plan manufacturing/purchasing/delivery activities** in coordinated fashion.
- MRP is specifically designed for **dependent demand** items; applying it to independent-demand items (or vice versa) produces systematically incorrect results.
- MRP requires three accurate inputs — **MPS, BOM, and inventory records** — and its output quality is entirely bounded by the accuracy of these inputs ("garbage in, garbage out").
- Classical MRP assumes **infinite capacity**; capacity validation is a separate, complementary process (CRP).
- MRP is a subset of the broader MRP II and ERP evolution, but its core netting/explosion/offset logic remains foundational to modern planning engines.

### Common Pitfalls

- Running MRP against inaccurate on-hand inventory data, producing planned orders that are either redundant (false shortage) or missing (false availability).
- Treating MRP output as a firm commitment rather than a **planning recommendation** requiring planner review — MRP generates suggestions (planned orders) that typically require conversion to firm orders by a planner, especially near the order horizon.
- Ignoring capacity constraints because classical MRP does not check them, resulting in materially feasible but operationally infeasible schedules.
- Allowing BOM or routing inaccuracies to persist, since MRP's explosion and offset logic directly inherits any errors in these master data structures.

### Related Topics

- Bill of Materials Structure and BOM Accuracy
- Master Production Scheduling (MPS)
- Lead Time Offsetting and Planned Order Logic
- Lot Sizing Techniques (Lot-for-Lot, EOQ, Period Order Quantity)
- Capacity Requirements Planning (CRP)
- Manufacturing Resource Planning (MRP II)
- Independent vs. Dependent Demand Planning Methods
- Safety Stock and Safety Lead Time in MRP