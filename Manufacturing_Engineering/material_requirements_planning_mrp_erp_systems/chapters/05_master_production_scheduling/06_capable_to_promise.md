## Capable to Promise

### Definition and Purpose

Capable-to-Promise (CTP) is an advanced order promising methodology that extends beyond Available-to-Promise by checking not only existing scheduled supply (the MPS and inventory) but also the organization's genuine ability to *produce* additional quantity — evaluating raw material availability, component availability, and open capacity at critical resources — to determine the earliest feasible delivery date for a customer order that current ATP figures cannot satisfy. Where ATP answers "how much of what's already planned is still uncommitted," CTP answers the more ambitious question: "if what's already planned isn't enough, what is the earliest date we could realistically produce more?"

CTP is generally considered a capability of more sophisticated Advanced Planning and Scheduling (APS) systems rather than a standard feature of basic MRP/ERP order promising logic, since it requires real-time or near-real-time visibility into material and capacity constraints simultaneously, rather than a static, pre-calculated ATP figure.

### CTP vs. ATP: Conceptual Distinction

```mermaid
flowchart TD
    A[New Customer Order Inquiry] --> B{Sufficient ATP available?}
    B -->|Yes| C[Promise from existing ATP - no CTP check needed]
    B -->|No| D{CTP capability available?}
    D -->|No| E[Reject, delay, or manually negotiate delivery date]
    D -->|Yes| F[CTP Engine: Check material availability]
    F --> G[CTP Engine: Check capacity availability at critical resources]
    G --> H[CTP Engine: Check supplier lead times for missing materials]
    H --> I[Calculate earliest feasible completion date]
    I --> J[Promise based on CTP-derived date]
```

**Key Points**

- ATP is fundamentally a **lookup against existing plans** — it is fast and simple but bounded by what has already been scheduled.
- CTP is fundamentally a **forward-looking feasibility simulation** — it considers whether new capacity could be allocated, whether materials could be procured or reallocated, and whether a new production order could realistically be inserted into the schedule, making it computationally more intensive and dependent on richer, more current data.
- CTP is typically invoked only as a *fallback* when standard ATP cannot satisfy a request, since running a full feasibility check for every order inquiry would be unnecessarily resource-intensive when existing supply is already sufficient.

### Core Components of a CTP Calculation

**Key Points**

- **Material/Component Availability Check**: Verifies whether the raw materials and components required by the item's Bill of Materials are on hand, on order, or can be newly procured within a timeframe that supports the requested delivery.
- **Capacity Availability Check**: Verifies whether critical resources (bottleneck work centers, key equipment, key labor) have open capacity in the relevant time buckets to produce the additional quantity, similar in principle to the rough-cut/detailed capacity checks discussed in earlier planning stages but applied at the level of a single new order rather than the aggregate plan.
- **Lead Time Aggregation**: Combines procurement lead time (for any missing materials), production lead time (accounting for available capacity), and any queue/transit time to derive a total feasible completion date.
- **Constraint Prioritization**: In environments with a clear bottleneck resource, CTP logic often focuses primarily on that single constraining resource (consistent with Theory of Constraints thinking), since capacity at non-bottleneck resources is typically assumed sufficient. [Inference: the degree to which CTP engines explicitly model a single bottleneck versus a fuller multi-resource network varies by platform sophistication]

### Simplified CTP Logic Illustration

$$CTP_{date} = \max(MaterialReady_{date},\ CapacityAvailable_{date}) + ProductionLeadTime$$

where $MaterialReady_{date}$ is the date by which all required materials/components will be available (either from stock, open purchase orders, or newly triggered procurement), and $CapacityAvailable_{date}$ is the earliest date sufficient open capacity exists at the constraining resource to produce the order.

**Example — CTP Feasibility Check:**

An order for 500 units arrives requesting delivery in Week 3, but ATP shows only 200 units available in Week 3 (a shortfall of 300 units). The CTP engine evaluates:

| Constraint Check | Result |
| --- | --- |
| Component X (long-lead item) — currently in stock | 150 units available; 150 short |
| Component X — supplier lead time for shortfall | 2 weeks |
| Bottleneck resource (Assembly Line) — open capacity | Week 4: 200 units of open capacity available |
| Earliest feasible completion (component constraint) | Week 5 (2-week procurement + buffer) |
| Earliest feasible completion (capacity constraint) | Week 4 |
| **CTP Result** | Week 5 (the later, binding constraint) |

Since the component procurement constraint (Week 5) is later than the capacity constraint (Week 4), Week 5 becomes the realistic CTP-derived promise date — illustrating that CTP must evaluate multiple constraint types and identify the binding one, not simply the first constraint checked.

```mermaid
flowchart LR
    A[Order Shortfall: 300 units needed] --> B[Material Constraint: Week 5 earliest]
    A --> C[Capacity Constraint: Week 4 earliest]
    B --> D{Binding Constraint = Later Date}
    C --> D
    D --> E[CTP Promise Date: Week 5]
```

### CTP in Different Manufacturing Environments

| Environment | CTP Emphasis |
| --- | --- |
| Make-to-Stock (MTS) | Primarily an ATP environment; CTP used less frequently, mainly for large/unusual orders exceeding normal stocking levels |
| Assemble-to-Order (ATO) | CTP often checks module/component availability plus final assembly capacity, since modules are pre-planned but final configuration is order-triggered |
| Make-to-Order (MTO) / Engineer-to-Order (ETO) | CTP (or a fuller feasibility/scheduling simulation) is often the primary order promising mechanism, since little or no finished/module inventory exists to check via simple ATP |

### System and Data Requirements

**Key Points**

- CTP requires **integrated, real-time (or near-real-time) visibility** across inventory, open purchase orders, supplier lead times, and detailed capacity/routing data simultaneously — a materially higher data integration bar than basic ATP, which only requires the MPS and order backlog.
- Advanced Planning and Scheduling (APS) systems and dedicated order promising modules within platforms such as SAP (Global Available-to-Promise, which includes CTP/Production-based checks), Oracle, Kinaxis RapidResponse, and similar advanced planning suites typically provide native CTP functionality; standalone/legacy MRP systems generally do not support it without a bolt-on APS layer. [Inference: specific product names, module architectures, and feature scope for CTP capability vary across ERP/APS vendors and change over release cycles — verify current capability against vendor documentation before relying on it for implementation decisions]
- Because CTP calculations can be computationally intensive (potentially simulating a full or partial reschedule to test feasibility), many implementations use **rules-based simplifications** (checking only the known bottleneck resource and long-lead materials) rather than a full finite-capacity simulation for every inquiry, to keep response times acceptable for real-time order entry use. [Inference: the specific performance/accuracy trade-off design varies by implementation]

### Relationship to Rough-Cut and Detailed Capacity Planning

**Key Points**

- CTP operates at a different granularity than the aggregate capacity checks discussed in S&OP (Rough-Cut Capacity Planning) and the detailed Capacity Requirements Planning performed after MRP explosion — CTP is invoked reactively for a single specific order inquiry, whereas RCCP and CRP are performed proactively across the entire plan.
- A well-functioning CTP process depends on accurate, current capacity data that is fundamentally the same underlying resource and routing data used in RCCP/CRP — inconsistency between the capacity assumptions used in aggregate planning and those used in CTP order promising can produce contradictory signals (e.g., CTP promises an order that the next capacity planning run then shows as infeasible in aggregate).

### Common Pitfalls

- **Treating CTP as universally available**: Assuming CTP functionality exists when the underlying ERP/planning system only supports basic ATP leads to unrealistic expectations for order promising flexibility; this should be verified against actual system capability before being relied upon in commercial commitments.
- **Stale capacity or material data feeding the CTP engine**: Since CTP's value depends entirely on the currency of its underlying data, infrequently updated capacity or inventory feeds can produce confidently wrong promise dates.
- **Ignoring the binding constraint principle**: Promising based on only one constraint type (e.g., checking capacity but not material lead time, or vice versa) rather than identifying the true binding constraint, as illustrated in the worked example, produces unreliable commitments.
- **Overusing CTP for routine orders**: Invoking a full CTP feasibility check for every order, including those well within existing ATP, adds unnecessary system load and latency to the order entry process without added benefit.

**Conclusion**

Capable-to-Promise extends order promising beyond the boundaries of the existing master schedule by simulating genuine production feasibility — material availability, capacity, and lead times — to answer what ATP alone cannot: when could this order actually be fulfilled if it exceeds what's already planned. Its value depends heavily on integrated, current data and is most critical in Make-to-Order, Engineer-to-Order, and high-mix Assemble-to-Order environments where simple ATP against pre-built inventory is often insufficient.

### Related Topics

- Available to Promise Logic: Discrete and Cumulative
- Purpose and Role of the Master Production Schedule
- Resource and Rough Capacity Requirements at the Aggregate Level
- Make-to-Stock, Assemble-to-Order, and Make-to-Order Strategies
- Theory of Constraints and Bottleneck Management
- Advanced Planning and Scheduling (APS) System Architecture