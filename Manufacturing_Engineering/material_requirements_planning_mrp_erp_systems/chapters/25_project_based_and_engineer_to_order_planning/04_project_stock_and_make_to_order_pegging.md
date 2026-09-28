## Project Stock and Make to Order Pegging

### Overview

Project Stock and Make-to-Order (MTO) Pegging are the inventory segregation and demand-supply linkage mechanisms that allow ERP/MRP systems to guarantee that materials procured or produced for a specific project or sales order are reserved exclusively for that demand — preventing cross-consumption by unrelated orders and preserving full cost and configuration traceability through to the specific customer commitment.

### The Core Problem: Anonymous vs. Individual Requirements

Standard MRP nets demand against a single anonymous stock pool at the plant/storage location level — any sales order can consume any unit of available stock. This breaks down in ETO/project and configure-to-order environments because:

- Materials may be **customer-specific** (custom-configured, non-returnable, non-resellable to another customer)
- Costs must be **traceable** to a specific project/sales order for accurate margin and revenue recognition
- Components may be **engineered or procured specifically** for one order and must not be diverted, even temporarily, to fulfill another

The solution is **special stock**: inventory that is physically identical to normal stock but logically segregated and valuated against a specific demand element (a sales order line or a WBS element).

### Special Stock Types

| Special Stock Indicator | Segregation Level | Typical Use |
| --- | --- | --- |
| Sales Order Stock (E) | Sales order + line item | Make-to-order, configure-to-order components |
| Project Stock (Q) | WBS element | Engineer-to-order project materials |
| Individual Customer Stock | Order/project + customer | Consignment-adjacent project scenarios |

Both project stock and sales-order stock behave similarly in MRP logic; the difference is the **owning object** — a WBS element vs. a sales document line — which determines which downstream object cost and revenue postings roll up to.

### Pegging Mechanics

**Pegging** is the explicit system-maintained link between a specific supply element (stock, planned order, purchase requisition, production order) and the specific demand element (sales order line, WBS element, or dependent requirement) that caused it to be planned.

#### Direct (Fixed) Pegging

When a requirement is planned as individual/project stock, MRP creates supply elements that carry a **pegging account assignment** back to the originating demand:



```
Sales Order 90001, Item 10 (Custom Gearbox, Qty 1)
  └─ Planned Order 4711 (peg: SO 90001/10)
       └─ Purchase Requisition 5501 (peg: SO 90001/10)
            └─ Purchase Order 4501234 (peg: SO 90001/10)
                 └─ Goods Receipt → Sales Order Stock (peg: SO 90001/10)
```

Every object in this chain is exclusively reserved — MRP will not consider this supply when netting requirements for any other sales order or project, even if that other order needs the identical part number.

#### Dynamic Pegging

Some planning engines (notably APS systems like SAP APO/IBP, Oracle ASCP, Kinaxis) support **dynamic pegging**: rather than hard-coding the link at creation time, the system recalculates the optimal supply-to-demand assignment on each planning run based on current priorities, dates, and availability. This allows automatic re-pegging when priorities shift (e.g., an urgent order can "steal" pegged supply from a lower-priority order if business rules allow), without manual reassignment.

[Inference] Dynamic pegging is generally an APS/advanced-planning capability rather than a standard feature of core transactional ERP MRP, though the exact availability varies by system and module license.

### Project Stock in MRP: Requirement and Supply Flow

```mermaid
flowchart TD
    WBS[WBS Element<br/>Network Activity Component] -->|dependent requirement| MRP[MRP Run<br/>Project-Specific]
    MRP -->|nets against| PS[Project Stock<br/>Special Stock Q]
    PS -->|shortfall triggers| SUP[Planned Order /<br/>Purchase Requisition]
    SUP -->|account assigned + pegged to| WBS
    SUP --> PO[Purchase Order]
    PO --> GR[Goods Receipt]
    GR -->|posts to| PS
    PS -->|consumed by| GI[Goods Issue<br/>to Network Activity]
```

Key behavior: MRP runs **per project/segment**, netting only within that project's stock and open supply — it does not net project A's shortage against project B's surplus of the identical material, even in the same plant.

### Valuation of Project/Sales Order Stock

Special stock can be valuated:

- **At the same price as anonymous stock** (standard cost or moving average shared across stock types)
- **Separately valuated**: project stock carries its own valuation (common when the material is a custom build with a unique cost basis that shouldn't blend with standard/anonymous inventory valuation)

Separate valuation is typically mandatory when:

- The item is configured/customized and has no standard cost applicable to other orders
- Project accounting requires exact cost traceability into the revenue recognition calculation (see cost-to-cost POC)

### Requirements Segregation: Configuration Example

**Example**

A machine builder has three simultaneous projects, each needing a "Drive Motor, 15kW" — a standard catalog part normally kept in anonymous stock, but each project requires 2 units:

| Project | Demand | Pegged Stock/Supply | MRP Behavior |
| --- | --- | --- | --- |
| Project A (WBS Q-1001) | 2 units | Project stock under Q-1001 | Only nets against Q-1001 stock/POs |
| Project B (WBS Q-1002) | 2 units | Project stock under Q-1002 | Only nets against Q-1002 stock/POs |
| Project C (WBS Q-1003) | 2 units | Project stock under Q-1003 | Only nets against Q-1003 stock/POs |

If Project A has 2 units sitting in its project stock and Project B has zero, MRP will still generate a new purchase requisition for Project B — it will **not** suggest transferring Project A's stock to cover Project B, even though the part is identical. A **stock transfer posting** (special-stock-to-special-stock transfer) is the only way to reassign that inventory, and it requires deliberate planner action, not an automatic MRP suggestion.

This is the fundamental trade-off of project/sales order stock: **guaranteed availability and cost traceability**, at the cost of **reduced inventory pooling efficiency** across simultaneous projects.

### Mixed Strategies: Collective + Individual Requirements

Many ETO BOMs mix both approaches at different levels:

- **High-value, long-lead, or customer-specific items** (custom-machined housings, configured control panels) → Project/sales order stock (individual requirements)
- **Common, low-value, standard components** (fasteners, standard bearings, off-the-shelf electrical parts) → Anonymous/collective stock, shared across all demand

This is controlled at the material master level (via the **individual/collective requirements indicator**) and can be overridden per BOM item or per project if needed.

### Pegging and Rescheduling Propagation

Because supply elements are explicitly pegged to demand, a date change on the demand side (e.g., the network activity requiring the component is delayed) **propagates automatically through the pegged chain** during the next MRP run:

1. Network activity reschedules → dependent requirement date shifts
2. MRP recalculates → pegged planned order/purchase requisition date shifts to match
3. If already converted to a purchase order, MRP generates a **reschedule exception message** (since POs typically require manual action to change, unlike planned orders which reschedule automatically)

This propagation is what keeps procurement synchronized with the evolving project network schedule — see the WBS/Network Planning cost-and-schedule linkage.

### Reporting and Traceability

Project/sales-order stock enables reporting not possible with anonymous stock:

- **Project stock/WIP valuation reports**: total inventory value tied up per WBS element at any point in time
- **Full genealogy tracing**: from raw material goods receipt through production consumption to the specific customer shipment
- **Committed cost visibility**: open purchase requisitions/orders pegged to a project are visible as commitments against that project's budget, even before actual cost posts

### Key Points

- Special stock (project stock "Q" / sales order stock "E") segregates inventory to a specific demand element, distinct from anonymous plant stock
- Pegging is the explicit link connecting each supply element in a chain back to its originating demand, preserved through planned order → requisition → PO → goods receipt
- MRP nets requirements *within* a segregated stock, never across segregated stocks for different demands, even for identical part numbers
- Separate valuation is often required for customized/configured project stock to maintain accurate cost-to-revenue traceability
- Mixed individual/collective strategies balance traceability (for critical/custom items) against pooling efficiency (for common items)
- Rescheduling on the demand side propagates through pegged supply automatically via MRP, with exception messages where manual PO changes are needed

**Conclusion**

Project Stock and MTO Pegging solve the fundamental conflict between ERP's default anonymous-pooling logic and the ETO requirement for guaranteed, traceable, order-specific material commitment. By tagging every level of the supply chain — from dependent requirement through goods receipt — with an explicit link back to its WBS element or sales order, the system ensures materials, costs, and schedule changes all stay correctly attributed to the project that drove them, at the deliberate cost of some inventory pooling flexibility.

**Related Topics**

- Individual vs. Collective Requirements Indicator Configuration
- Special Stock Transfer Postings and Stock Reassignment
- Dynamic Pegging in Advanced Planning Systems (APS/APO/IBP)
- Configure-to-Order (CTO) and Variant Configuration Interaction with Pegging
- Project Stock Valuation Methods and WIP Reporting
- MRP Exception Messages and Reschedule Propagation
- Engineer-to-Order BOM Structuring for Mixed Requirement Types