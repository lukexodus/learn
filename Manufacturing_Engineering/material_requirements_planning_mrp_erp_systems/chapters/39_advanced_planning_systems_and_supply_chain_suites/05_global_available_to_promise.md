## Global Available to Promise

### Overview

Global Available-to-Promise (Global ATP) is the real-time order commitment capability that determines whether, and when, a customer order can be fulfilled — checking not just current inventory but production capacity, in-transit supply, and alternative sourcing options across an entire global network simultaneously.

**Key Points**

- "Global" refers to checking across multiple plants, DCs, and sourcing locations in a single query — not merely geographic scope
- ATP answers "can I promise this order?" while its extension, Capable-to-Promise (CTP), answers "can I *make* this happen if current supply is insufficient?"
- Sits at the intersection of order management, supply planning, and production scheduling — it must return an answer fast enough to support live order-entry conversations (seconds, not minutes)

### ATP vs. CTP vs. PTP

| Capability | Checks | Answers |
| --- | --- | --- |
| ATP (Available-to-Promise) | Existing/planned inventory and confirmed supply | "What can I ship, and when, from what's already planned?" |
| CTP (Capable-to-Promise) | Available production capacity and material to *create* new supply | "Can I build more, and when, if current supply is insufficient?" |
| PTP (Profitable-to-Promise) | Order profitability alongside availability | "Should I promise this order given its margin impact?" |

### Core Calculation Logic

#### Basic ATP Formula (Single Location, Single Period)

$$ATP_t = I_{t-1} + \text{ScheduledReceipts}_t - \text{CommittedDemand}_t$$

Where $I_{t-1}$ is beginning inventory, ScheduledReceipts$_t$ includes confirmed production/purchase receipts in period $t$, and CommittedDemand$_t$ is demand already promised against that period.

#### Cumulative ATP

Rather than checking each period in isolation, cumulative ATP carries forward any surplus/shortfall across periods, since a shortage in one week may be offset by surplus in an adjacent week within an acceptable delivery window:

$$CumulativeATP_t = CumulativeATP_{t-1} + ATP_t$$

### Global ATP Architecture

```mermaid
flowchart TD
    A[Order Entry / CRM] --> B[Global ATP Engine]
    B --> C[Inventory Availability Check - All Locations]
    B --> D[In-Transit / Scheduled Receipts Check]
    B --> E[Allocation & Priority Rules Engine]
    E -->|Sufficient Supply| F[Confirm Order: ATP]
    E -->|Insufficient Supply| G[CTP: Check Production Capacity]
    G -->|Capacity Available| H[Confirm Order: CTP-based Date]
    G -->|No Capacity| I[Reject / Alternative Date Proposal]
    F --> J[Order Confirmation to Customer]
    H --> J
```

**Key Points**

- The engine must query multiple potential fulfillment locations simultaneously, not just the customer's "home" DC
- Real-time performance typically requires an in-memory data model of current inventory positions and supply schedules, refreshed continuously or near-continuously, rather than querying live transactional ERP tables on every order
- Global ATP checks are typically embedded directly into order-entry/CRM workflows so sales reps or e-commerce checkout flows get an immediate, reliable promise date

### Sourcing and Location Determination Logic

When multiple locations could fulfill an order, Global ATP applies sourcing rules to determine which:

- **Nearest/Least-Cost Location**: minimizes transportation cost or lead time
- **Preferred Source Hierarchy**: business-defined ranking (primary plant, then backup plant, then external supplier)
- **Split Shipment Logic**: partially fulfilling from one location, remainder from another, when no single location has full quantity
- **Substitution/Alternate Item Logic**: checking availability of approved substitute SKUs when the exact requested item is unavailable

### Allocation and Priority Rules

Global ATP frequently operates under supply-constrained conditions, requiring rules to determine *whose* order gets confirmed first when supply is scarce.

| Rule Type | Logic |
| --- | --- |
| Customer Priority Tiering | Strategic/key accounts confirmed before general accounts |
| Channel Priority | E.g., contracted B2B orders prioritized over spot/retail orders |
| First-Come-First-Served | Simple chronological order sequencing |
| Fair-Share Allocation | Proportional distribution of scarce supply across competing demand |
| Order Value/Margin-Based | Higher-margin or higher-value orders prioritized (edges into PTP logic) |

$$\text{AllocatedQty}_c = \text{AvailableSupply} \times w_c \times \frac{\text{RequestedQty}_c}{\sum_c w_c \cdot \text{RequestedQty}_c}$$

Where $w_c$ is the priority weight assigned to customer/channel $c$.

### Capable-to-Promise (CTP) Extension

When ATP alone cannot confirm sufficient supply, CTP extends the check into production feasibility:

**Key Points**

- Requires real-time (or near-real-time) visibility into finite production capacity — effectively invoking a lightweight version of detailed scheduling logic within the ATP query
- Checks material availability for the *components* needed to build the requested item, not just the finished item itself (component-level ATP, sometimes called "multi-level ATP")
- CTP responses are inherently more computationally expensive than simple inventory-check ATP, since they may require simulating a feasible production schedule insertion

```mermaid
flowchart LR
    A[Order Request: Qty, Date] --> B{Finished Good ATP Sufficient?}
    B -->|Yes| C[Confirm from Stock]
    B -->|No| D{Component Availability Sufficient?}
    D -->|Yes| E{Production Capacity Available?}
    D -->|No| F[Check Component Supplier Lead Time]
    E -->|Yes| G[Confirm via CTP: New Production Date]
    E -->|No| H[Propose Alternative Date / Reject]
    F --> E
```

### Multi-Level / Component ATP

For make-to-order or configure-to-order products, availability must be checked down through the BOM structure, since the finished good itself may not exist in inventory at all.

$$ATP_{\text{finished good}} = \min_{k \in \text{components}} \left( \frac{ATP_k}{\text{QtyPer}_k} \right)$$

The finished-good ATP is bounded by whichever component has the least available quantity relative to its required quantity-per-assembly — the classic "weakest link" constraint in multi-level availability checking.

### Order Promising Time Fences

Global ATP typically respects planning time fences to avoid disrupting orders already committed within a frozen or firm planning zone:

- **Frozen Zone**: no new orders can consume supply already allocated to committed production/shipments in this near-term window
- **Firm Zone**: changes possible but require exception handling or planner approval
- **Flexible Zone**: full re-optimization/re-allocation possible without disruption risk

### Integration Points

```mermaid
flowchart LR
    CRM[CRM / Order Entry / E-Commerce] --> ATP[Global ATP Engine]
    ERP[ERP: Inventory, Scheduled Receipts] --> ATP
    SNP[Supply Network Planning] --> ATP
    PPDS[Detailed Scheduling] --> ATP
    ATP --> ERP2[ERP: Order Confirmation, Allocation]
    ATP --> CRM2[CRM: Promise Date to Customer]
```

**Key Points**

- Consumes real-time inventory and scheduled receipt data from ERP, and capacity/schedule feasibility from SNP/PP-DS layers
- Publishes confirmed order allocations back to ERP (consuming the promised supply) and the promise date back to the ordering channel
- Because ATP consumes supply the moment an order is confirmed, tight integration latency matters — a stale ATP data snapshot can lead to over-promising (confirming the same unit of supply to two different customers)

### Common Implementation Pitfalls

- **Stale data windows**: batch-refreshed ATP data (e.g., nightly) creates a window where double-booking of the same supply can occur across channels
- **Ignoring in-transit/supplier lead time granularity**: treating supplier lead time as a single fixed number rather than a distribution understates promise-date risk
- **Overly aggressive CTP promising**: confirming orders based on theoretical production capacity without accounting for realistic yield loss, changeover time, or existing schedule congestion
- **No allocation governance**: without explicit priority/fair-share rules, ATP defaults to first-come-first-served, which may not align with actual business priorities (e.g., a strategic account order arriving after inventory is already promised to a lower-priority spot order)

### Best Practices

- Keep the ATP data model as close to real-time as system architecture allows, given that stale snapshots directly risk over-commitment
- Explicitly define and govern allocation/priority rules rather than defaulting to chronological order processing
- Extend ATP to component/multi-level checking for make-to-order or configured products, rather than only checking finished-goods inventory
- Treat CTP promise dates as probabilistic, incorporating realistic yield and schedule congestion buffers rather than theoretical maximum capacity
- Monitor promise-date reliability (confirmed-date vs. actual-ship-date variance) as an ongoing KPI, not just at implementation go-live

**Related Topics**

- Multi-Level / Component-Based ATP for Configure-to-Order Products
- Allocation and Fair-Share Rules Engine Design
- Capable-to-Promise (CTP) and Finite Scheduling Integration
- Order Promising Time Fences and Frozen/Firm/Flexible Zones
- Profitable-to-Promise (PTP) and Margin-Based Order Prioritization
- Real-Time Data Architecture for Order Management Systems