## Order Promising and Available to Promise Across Tiers

### Definition

Order promising is the process by which a company determines whether and when it can commit to fulfilling a customer order, based on current or projected inventory and production capacity. Available-to-Promise (ATP) is the specific calculation method used to answer this question: the uncommitted portion of on-hand inventory and planned production that can be promised to a new order without impacting previously committed customer orders. Extending order promising across tiers means the ATP calculation incorporates not just a single company's own inventory and production plan, but visibility into upstream supplier availability and capacity constraints, so that a promise made to a downstream customer reflects genuine feasibility across the extended supply chain rather than only internal resources.

A concise refresher: this builds directly on capacity planning and capacity commitment (which determines whether sufficient production/supplier capacity exists) and cross-tier Material Requirements Planning (which calculates material timing and quantity); order promising is the customer-facing decision layer that consumes the outputs of both.

### Basic ATP Calculation

The foundational ATP calculation determines, for a given period, how much of the planned production or inventory is still uncommitted:

$$ATP_t = OH + \sum_{i=1}^{t} MPS_i - \sum_{i=1}^{t} CO_i$$

Where $ATP_t$ is available-to-promise through period $t$, $OH$ is on-hand inventory, $MPS_i$ is planned production (Master Production Schedule quantity) in period $i$, and $CO_i$ is customer orders already committed in period $i$. This is commonly calculated using a "discrete" method, where ATP is computed only at points where new production is scheduled to arrive, rather than as a continuously declining balance:

$$ATP_{discrete,k} = MPS_k - \sum CO_{i} \quad \text{for periods } i \text{ between production event } k \text{ and the next production event}$$

This discrete ATP calculation is a standard, well-established technique in production and order management systems.

### ATP vs. CTP (Capable-to-Promise)

| Concept | Basis | Answers |
| --- | --- | --- |
| **ATP (Available-to-Promise)** | Existing inventory and already-scheduled production | "What can I promise from what's already planned?" |
| **CTP (Capable-to-Promise)** | Available capacity and material that *could* be scheduled | "What can I promise if I create new production/purchase orders?" |

CTP extends ATP by evaluating whether additional production could be scheduled using available capacity and material, even if not already reflected in the current Master Production Schedule — a more computationally intensive calculation typically requiring integration with capacity requirements planning and, in cross-tier implementations, supplier capacity visibility.

```mermaid
flowchart TB
    OrderRequest[Incoming Customer Order Request] --> ATPCheck{ATP Sufficient?}
    ATPCheck -->|Yes| Promise[Promise from Existing Plan]
    ATPCheck -->|No| CTPCheck{CTP Feasible?}
    CTPCheck -->|Yes: Capacity + Material Available| NewOrder[Generate New Production/Purchase Order, Then Promise]
    CTPCheck -->|No| Reject[Cannot Promise / Offer Alternate Date]
```

### Single-Enterprise vs. Cross-Tier Order Promising

| Dimension | Single-Enterprise ATP/CTP | Cross-Tier ATP/CTP |
| --- | --- | --- |
| **Data scope** | Internal inventory, MPS, capacity only | Extends to upstream supplier inventory, capacity, and lead times |
| **Promise reliability** | Assumes unconstrained material/component supply beyond internal buffer | Reflects genuine upstream constraint, reducing risk of broken promises |
| **Calculation complexity** | Single-node calculation | Multi-node, potentially multi-echelon BOM-aware calculation |
| **Typical enabler** | ERP order management module | Advanced Planning System (APS) with multi-tier network model |

### Cross-Tier ATP Architecture

```mermaid
flowchart TB
    subgraph Customer[Customer-Facing Layer (svg_diagram)]
        OrderReq[Order Request]
        PromiseEngine[Order Promising Engine]
    end

    subgraph Internal[OEM Internal Data]
        InternalInv[Internal Inventory]
        InternalMPS[Master Production Schedule]
        InternalCap[Internal Capacity]
    end

    subgraph Tier1[Tier 1 Supplier Data]
        T1ATP[Tier 1 Available-to-Promise]
        T1Cap[Tier 1 Capacity Status]
    end

    subgraph Tier2[Tier 2 Supplier Data]
        T2ATP[Tier 2 Available-to-Promise]
    end

    OrderReq --> PromiseEngine
    InternalInv --> PromiseEngine
    InternalMPS --> PromiseEngine
    InternalCap --> PromiseEngine
    PromiseEngine -.->|Query if Internal ATP Insufficient| T1ATP
    T1Cap --> T1ATP
    T1ATP -.->|Query if Insufficient| T2ATP
    T1ATP -->|Response| PromiseEngine
    T2ATP -->|Response| T1ATP
    PromiseEngine --> Promise[Order Promise Date/Quantity]
```

The defining architectural feature of cross-tier order promising is that the ATP/CTP query itself propagates upstream in real-time or near-real-time when internal availability is insufficient, rather than the promising engine relying solely on static, periodically-updated internal assumptions about supplier availability.

### Multi-Level ATP (Component-Level Promising)

For complex, engineered, or configure-to-order products, order promising may need to check availability not just of the finished good, but of critical components across the BOM — particularly where a bottleneck component (rather than the finished item itself) is the true constraint.

```mermaid
flowchart TB
    FGCheck[Finished Good ATP Check] --> Sufficient{Sufficient?}
    Sufficient -->|Yes| PromiseFG[Promise from Finished Goods]
    Sufficient -->|No| ComponentCheck[Multi-Level Component ATP Check]
    ComponentCheck --> CriticalComp[Check Critical/Bottleneck Component ATP]
    CriticalComp --> SupplierQuery[Query Tier 1 Supplier ATP for Component]
    SupplierQuery --> ComponentSufficient{Component Available?}
    ComponentSufficient -->|Yes| PromiseAssemble[Promise Based on Assembly Lead Time]
    ComponentSufficient -->|No| PromiseSupplierLT[Promise Based on Supplier Lead Time + Assembly]
```

This pattern is directly relevant to industries with well-documented single-component bottlenecks (e.g., semiconductor-constrained electronics manufacturing, as referenced under capacity commitment through tiers), where finished-good ATP alone would give a false picture of true fulfillment feasibility.

### Order Promising Rules and Allocation Logic

When ATP is insufficient to cover all incoming demand, businesses apply allocation rules to determine which orders receive priority:

| Allocation Rule | Description |
| --- | --- |
| **First-Come-First-Served (FCFS)** | Orders promised strictly in the sequence received |
| **Customer Priority Tiering** | Strategic or high-value customers receive priority access to constrained ATP |
| **Proportional Allocation** | Available quantity is allocated proportionally across competing demand (e.g., by historical order share) |
| **Margin/Priority Optimization** | Constrained-optimization-based allocation maximizing a defined business objective (margin, strategic fit) across competing orders |

[Inference] The specific allocation methodology used varies significantly by industry, customer relationship structure, and whether the allocation decision is manual or system-automated; proportional and priority-tiered approaches are commonly referenced in supply chain literature, but no single method is universally standard.

### Example: Cross-Tier CTP in Industrial Equipment Manufacturing

**Scenario**: An industrial equipment manufacturer receives a large custom order request for a machine configuration that exceeds its current finished-goods and sub-assembly ATP.

1. **Finished goods ATP check**: The order promising engine first checks finished-goods inventory and already-scheduled MPS output; insufficient quantity is available to meet the requested date.
2. **CTP evaluation**: The engine evaluates whether additional production could be scheduled using available internal capacity and material, triggering a multi-level component ATP check for a critical hydraulic subassembly sourced from a Tier 1 supplier.
3. **Cross-tier query**: A real-time API query is sent to the Tier 1 supplier's own ATP system, checking whether sufficient hydraulic subassembly quantity is available or can be produced within the required window.
4. **Supplier capacity constraint identified**: The Tier 1 supplier's response indicates insufficient current ATP, but confirms feasible CTP if a new production order is placed, with an associated lead time.
5. **Promise calculation**: The order promising engine combines the Tier 1 supplier's confirmed CTP lead time with internal assembly and test lead time to generate a final feasible promise date, communicated to the customer as a single committed delivery date reflecting genuine multi-tier feasibility rather than an internally-optimistic estimate.

[Unverified] Real-time, system-to-system cross-tier ATP/CTP query capability of this kind requires substantial system integration maturity between the buyer and supplier; many real-world implementations still rely on periodically-refreshed (rather than truly real-time) supplier availability data due to integration cost and complexity, particularly with smaller or less digitally mature upstream suppliers.

### Technology Enablers

- **Advanced Planning Systems (APS)**: Most commonly provide the multi-level, multi-tier ATP/CTP calculation engine, since this requires optimization and network-modeling capability beyond standard ERP order management modules.
- **API-based real-time supplier queries**: Increasingly used in place of static, periodically-refreshed supplier availability data feeds, enabling genuinely current cross-tier promise calculations.
- **Digital twin / network simulation models**: Some mature implementations maintain a simulated model of the multi-tier network's inventory and capacity state, allowing rapid what-if promise evaluation without querying every tier synchronously for every order. [Inference] This pattern is more commonly associated with sophisticated, large-scale industrial or automotive supply networks than with broad general practice.

### Benefits of Cross-Tier Order Promising

- **Reduced broken promises**: Promises reflect genuine upstream feasibility rather than internally-optimistic assumptions, reducing the frequency of missed delivery commitments.
- **Improved customer trust and planning**: Customers receive more reliable delivery dates, supporting their own downstream planning (a beneficial extension of the general value of cross-tier information sharing).
- **Better constrained-resource allocation**: Visibility into true upstream bottlenecks supports more informed allocation decisions when demand exceeds available supply.
- **Faster response to configure-to-order or engineer-to-order requests**: Multi-level CTP capability enables meaningful promise dates for complex products that could not be reliably promised from finished-goods ATP alone.

### Limitations and Implementation Challenges

- **Data latency and integration cost**: Genuine real-time cross-tier ATP/CTP querying requires significant system integration investment; many implementations rely on periodically-updated rather than live supplier data, introducing promise risk during the update interval.
- **Supplier data willingness**: Requires suppliers to expose availability and capacity data external to their own organization, subject to the same competitive sensitivity barriers relevant to cross-tier information sharing generally.
- **Calculation complexity at scale**: Multi-level, multi-tier CTP calculations across complex BOMs can be computationally intensive, requiring optimized algorithms or approximation methods to return promise dates within an acceptable response time for customer-facing use.
- **Promise volatility**: If upstream tier availability changes frequently, previously issued promises may require renegotiation, introducing a variant of the planning nervousness problem relevant to frozen zone design.

**Related Topics**

- Capacity Planning and Capacity Commitment Through Tiers
- Material Requirements Planning Across Tiers
- Advanced Planning Systems (APS) and finite capacity scheduling
- Supplier Scheduling Agreements and Frozen Zones
- Demand Signal Propagation Through Tiers
- Configure-to-Order and Engineer-to-Order fulfillment strategies
- Multi-tier supply chain control towers