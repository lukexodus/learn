## Phantom Handling and Reservations in MRP


### Overview

Phantom handling and reservations represent two distinct but related MRP mechanisms that govern how intermediate assemblies and allocated inventory move through the planning system. **Phantom assemblies** are transient sub-assemblies that exist momentarily on the production floor (or not at all as discrete inventory) but appear in the Bill of Materials (BOM) structure purely for engineering/costing clarity — MRP is configured to "see through" them rather than plan and stock them independently. **Reservations** are the mechanism by which on-hand or incoming inventory is earmarked (allocated) against a specific demand — a sales order, production order, or transfer — so that MRP's available-inventory calculation reflects committed, not merely gross, quantities.

### Part 1: Phantom Assemblies

#### Key Points

- A **phantom item** (also called a phantom assembly, transient sub-assembly, or blow-through item) is a BOM component that is never actually stocked or independently planned — it is consumed immediately upon creation in the same production run as its parent, typically because it exists only momentarily on a sub-assembly line or is built directly into the next level up.
- Phantoms are used primarily for **BOM structuring and engineering clarity** — grouping related components under a logical sub-assembly name — without incurring the overhead of separate work orders, inventory transactions, or lead-time offsetting for that intermediate level.
- **MRP "explodes through" phantoms**: rather than planning the phantom item itself (generating planned orders with its own lead time), MRP passes demand straight through to the phantom's own components, as if the phantom's BOM level didn't exist for planning purposes. This is often called **BOM blow-through** or **pass-through explosion**.
- **Lead time treatment**: A properly configured phantom typically carries **zero (or near-zero) lead time** in the item master, since it is not separately scheduled — its components are scheduled to be available in time for the parent's build, not the phantom's own hypothetical due date.
- **Lot-sizing override**: Even if a phantom item has a lot-sizing rule defined (for costing or occasional standalone-build purposes), MRP planning logic for phantoms typically uses lot-for-lot (discrete, exact-quantity) logic when blowing through, ignoring standard lot-sizing rules like fixed order quantity or period order quantity — because the phantom is never actually replenished to stock in economic-order-quantity batches.
- **Exception case — on-hand phantom inventory**: If a phantom item unexpectedly has an on-hand balance (e.g., leftover from a partial disassembly or an override build), most systems will net that on-hand quantity against demand before blowing through to lower-level components, rather than ignoring it.
- **Contrast with pseudo/planning BOMs**: Phantoms are distinct from planning BOMs (used for forecast disaggregation at the S&OP level) — phantoms operate at the execution/MRP explosion level, while planning BOMs operate at the aggregate forecasting level.

#### Example

BOM structure for Finished Good "Control Panel Assembly":



```
Control Panel Assembly (Make, LT = 3 days)
├── Wiring Harness Sub-Assembly (Phantom, LT = 0)
│   ├── Connector Set A (Buy, LT = 10 days)
│   └── Cable Bundle (Make, LT = 2 days)
└── Housing (Buy, LT = 5 days)
```

When MRP runs for 100 units of Control Panel Assembly:

- No planned order is generated for "Wiring Harness Sub-Assembly" itself.
- Demand for 100 units passes straight through to Connector Set A (100 units, buy, 10-day lead time) and Cable Bundle (100 units, make, 2-day lead time), each offset from the Control Panel Assembly's need date — **not** from a hypothetical Wiring Harness due date.
- If the planner later wants to build and stock Wiring Harness Sub-Assembly as inventory for a special repair/service order, most systems support an override flag on the individual order to force discrete planning of the phantom for that specific case.

### Part 2: Reservations

#### Key Points

- A **reservation** (also called an allocation or commitment) is a system record that earmarks a specific inventory quantity — on-hand or on a scheduled receipt — against a specific demand source (sales order line, production order component requirement, transfer order, or project).
- Reservations reduce **available-to-promise (ATP)** and **net available inventory** without physically moving the material — the stock remains in its location/lot but is no longer considered "free" for other demands.
- **Reservation types**:
  - *Manual reservations*: Planner or order-entry staff explicitly reserves stock against a specific order (common for make-to-order or VIP customer allocations).
  - *Automatic/system-generated reservations*: Created automatically when a production order is released, reserving the component quantities required by that order's BOM against on-hand stock.
  - *Hard vs. soft reservations*: A hard reservation locks a specific lot/serial/batch; a soft reservation reserves quantity generically from any available lot, leaving lot selection to picking time.
- **Impact on MRP netting**: Reserved quantities are typically **excluded from the "available for other demand" pool** but are still counted in the raw on-hand balance. This means the MRP netting formula must account for reservations as a *deduction* from on-hand before comparing against unrelated gross requirements — otherwise the same physical unit could appear to satisfy two independent demands simultaneously.
- **Reservation date/expiry**: Reservations are often tied to a required-by date; systems may auto-release expired reservations back into the free pool if the corresponding order is cancelled, delayed indefinitely, or the reservation validity window lapses, depending on configured policy.
- **Interaction with backflushing**: In backflush environments, reservations may be created and consumed almost instantaneously at production completion, making them transient/invisible to planners except in real-time inventory queries.
- **Component reservation vs. sales order allocation**: Component reservations (production order pulling raw materials) and sales order allocations (finished goods promised to a customer) both function as reservations but sit at different BOM levels and serve different planning purposes — conflating them is a common source of ATP calculation errors.

#### Example

An item has:

- On-hand: 200 units
- Reserved against Production Order #4521 (releasing tomorrow): 80 units
- Reserved against Sales Order #9832 (VIP customer, ships next week): 50 units

**Available for other demand** = 200 − 80 − 50 = **70 units**

If a new MRP run generates a fresh gross requirement of 100 units for a different production order due in 3 days, MRP will net against the 70 *available* units (not the raw 200 on-hand), correctly signaling a shortage of 30 units requiring a new planned order or expedite action — rather than falsely assuming the full 200 units are free.

### Diagram: Phantom Explosion vs. Reservation Netting (svg_diagram)

```mermaid
flowchart TD
    subgraph Phantom["Phantom BOM Explosion"]
    A[Parent Item Gross Requirement] --> B{Component is Phantom?}
    B -->|Yes| C[Blow Through: Pass Demand to Phantom's Components]
    B -->|No| D[Plan Normally: Generate Planned Order with Own Lead Time]
    C --> E[Offset Components from Parent's Need Date]
    end
    subgraph Reservation["Reservation Netting"]
    F[Raw On-Hand Balance] --> G[Subtract Active Reservations]
    G --> H[Net Available Inventory]
    H --> I[Compare Against New Gross Requirements]
    I --> J{Shortage?}
    J -->|Yes| K[Generate Planned Order / Exception]
    J -->|No| L[No Action Needed]
    end
```

### Common Pitfalls

- **Assigning a non-zero lead time to a phantom item**: Causes MRP to insert an artificial delay at the phantom's BOM level, pushing lower-level component due dates earlier than necessary and potentially causing false expedite signals.
- **Failing to override phantom lot-sizing when standalone builds occur**: If a phantom is occasionally built and stocked for service/repair purposes without switching its planning logic, batch-sizing rules may generate unintended overproduction or underproduction relative to the actual one-off need.
- **Orphaned reservations**: Reservations left active against cancelled or completed orders artificially depress available inventory, causing phantom (in the colloquial, not technical, sense) shortages and unnecessary expedite/planned-order generation elsewhere in the system.
- **Double-counting in ATP calculations**: Treating raw on-hand as available without deducting reservations overstates what can be promised to new customer orders, risking downstream broken promises and expedite firefighting.
- **Confusing phantom items with make-to-order sub-assemblies**: A true make-to-order sub-assembly should be independently planned (own lead time, own work order); forcing it into phantom status purely to simplify BOM structure removes valid scheduling visibility. [Inference — the appropriateness of phantom classification is a design judgment specific to each BOM's manufacturing process, not a universal rule]

### Related Topics

- Bill of Materials (BOM) Structuring: Phantom vs. Pseudo vs. Planning BOMs
- Available-to-Promise (ATP) and Capable-to-Promise (CTP) Calculations
- Lot-Sizing Rules (Lot-for-Lot, Fixed Order Quantity, Period Order Quantity)
- Backflushing and Automatic Component Consumption
- Make-to-Order vs. Make-to-Stock Planning Strategies
- Low-Level Coding and BOM Explosion Logic
- Sales Order Allocation and Order Promising Workflows