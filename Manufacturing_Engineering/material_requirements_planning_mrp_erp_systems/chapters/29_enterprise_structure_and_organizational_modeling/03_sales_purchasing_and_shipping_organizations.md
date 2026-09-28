## Sales, Purchasing, and Shipping Organizations


### Overview

Sales organizations, purchasing organizations, and shipping points are the organizational units that govern how demand signals enter the system and how supply is sourced and physically dispatched. Together with plants and storage locations, they complete the enterprise structure layer that determines the organizational context in which MRP-generated planned orders and purchase requisitions are executed. Sales organizations shape the demand side (independent/customer requirements feeding MRP), purchasing organizations shape the external supply side (vendor sourcing for MRP-generated requisitions), and shipping points govern outbound physical execution once MRP-driven production or procurement has fulfilled a requirement.

### Organizational Hierarchy

```mermaid
flowchart TD
    A[Company Code] --> B[Sales Organization 1000]
    A --> C[Purchasing Organization 1000]
    B --> D[Distribution Channel: Wholesale]
    B --> E[Distribution Channel: Retail]
    D --> F[Division: Electronics]
    D --> G[Division: Appliances]
    C --> H[Purchasing Group: Raw Materials]
    C --> I[Purchasing Group: Packaging]
    J[Plant 1000] --> K[Shipping Point 1000]
    J --> L[Shipping Point 1001]
    C -.->|Assigned to| J
```

### Sales Organization Structure

| Element | Definition | MRP Relevance |
| --- | --- | --- |
| Sales Organization | The highest sales structure unit; responsible for distribution of goods/services and legally liable for sales transactions | Origin of sales orders that generate customer requirements |
| Distribution Channel | The method by which goods reach the customer (wholesale, retail, direct/online) | Segregates demand and pricing; can affect requirement type assignment |
| Division | A product-line grouping within a distribution channel | Sales reporting granularity; can restrict material assignment |
| Sales Area | The combination of Sales Organization + Distribution Channel + Division, the actual level at which a sales order is created | Determines requirement class and MRP-relevant requirement type |

A sales organization is assigned to exactly one company code (for financial posting) but can sell materials sourced from multiple plants across different company codes via **plant assignment** to the sales organization/distribution channel combination.

```mermaid
flowchart LR
    A[Sales Order Entry] --> B[Sales Area:<br/>Sales Org + Dist Channel + Division]
    B --> C[Delivering Plant Determined]
    C --> D[Requirement Type Assigned]
    D --> E[Independent/Customer<br/>Requirement Passed to MRP]
    E --> F[MRP Net Requirements Calculation]
```

#### Sales-to-MRP Demand Signal Flow

- A sales order line item's **requirement type** (derived from strategy group settings on the material master and the sales item category) determines whether the order creates a make-to-order requirement, consumes an existing make-to-stock forecast, or both.
- The **delivering plant**, determined during sales order processing (typically defaulted from a plant assignment on the customer-material info record or sales area), is the plant whose MRP run will see and plan against this requirement — meaning sales organization structure indirectly determines *which* plant's MRP is triggered.

$$Requirement_{plant} = f(SalesArea, DeliveringPlant, MaterialStrategyGroup)$$

**Key Points**

- The sales organization itself does not run MRP; it is a demand-origination and commercial/legal structure. The delivering plant it resolves to is where the actual MRP netting occurs.
- Distribution channel and division primarily affect pricing, reporting, and material extension scope — they influence *whether* a sales order can be created for a given material, not directly *how* MRP nets that demand.
- Multiple sales organizations can share the same delivering plant, meaning MRP at that plant aggregates demand originating from potentially several distinct sales channels.

### Purchasing Organization Structure

| Element | Definition | MRP Relevance |
| --- | --- | --- |
| Purchasing Organization | The organizational unit responsible for procurement activities, negotiating conditions, and legally executing purchase contracts | Determines which vendor master records and contracts are available for MRP-generated requisition conversion |
| Purchasing Group | A buyer or buying team responsible for specific material categories, cutting across purchasing organizations | Assigned on the purchase requisition/order for workflow routing and buyer accountability |
| Plant Assignment | Links a purchasing organization to one or more plants | Determines which purchasing organization's source list/conditions apply when MRP generates a requisition for a given plant |

#### Purchasing Organization Assignment Models

| Model | Structure | Use Case |
| --- | --- | --- |
| Plant-specific purchasing organization | One purchasing organization assigned to exactly one plant | Decentralized procurement, plant-level autonomy |
| Cross-plant (centralized) purchasing organization | One purchasing organization assigned to multiple plants, often across company codes | Centralized/strategic sourcing, volume consolidation for negotiating leverage |
| Company-code-independent purchasing organization | Purchasing organization not tied to a specific company code, procures for multiple company codes | Shared services / global procurement centers |

```mermaid
flowchart TD
    A[MRP Run: Plant 1000] --> B[Purchase Requisition Generated]
    B --> C[Purchasing Organization Assigned<br/>via Plant Link]
    C --> D[Source Determination:<br/>Source List / Quota Arrangement / Vendor Master]
    D --> E[Purchase Order Created]
    E --> F[Goods Receipt at Plant 1000]
```

**Key Points**

- Because a purchase requisition generated by MRP always carries the plant for which it was planned, the purchasing organization it routes to is determined by the plant-to-purchasing-organization assignment — this is a foundational configuration decision made before MRP is even run.
- Centralized purchasing organizations enable MRP-driven demand from multiple plants to be consolidated for vendor negotiation purposes (e.g., aggregate purchase requisition quantities across plants to qualify for volume discounts), though this typically requires an additional consolidation step outside the individual plant-level MRP run itself.
- Purchasing groups provide a cross-cutting accountability layer independent of the formal organizational hierarchy, useful for category management reporting regardless of which purchasing organization or plant a requisition originated from.

### Shipping Points and Outbound Logistics

A **shipping point** is the organizational unit responsible for outbound delivery processing — packing, loading, and goods issue — and is assigned to a plant (potentially multiple shipping points per plant, differentiated by shipping condition, loading equipment, or route).

| Element | Definition | Relevance |
| --- | --- | --- |
| Shipping Point | Physical or organizational location from which deliveries are executed | Determined during sales order/delivery processing based on shipping condition, loading group, and delivering plant |
| Loading Point | A further subdivision within a shipping point | Dock-door level assignment for loading |
| Route | The transportation path and mode from shipping point to customer/destination | Determines transit time, factored into delivery scheduling backward from customer request date |

```mermaid
flowchart LR
    A[Delivery Due Date] --> B[Backward Scheduling]
    B --> C[Transit Time - Route]
    B --> D[Loading Time - Shipping Point]
    B --> E[Pick/Pack Time - Warehouse]
    B --> F[Production/Procurement<br/>Lead Time]
    F --> G[Material Availability Date<br/>Fed to MRP]
```

#### Shipping Points and Delivery Scheduling's Feedback to MRP

While shipping points are primarily an outbound execution concept, they participate in the **backward scheduling** calculation that determines a sales order's **material availability date** — a date that is itself a critical input governing when MRP expects requirements to be satisfied:

$$MaterialAvailabilityDate = DeliveryDate - TransitTime - LoadingTime - PickPackTime$$

If this backward-scheduled material availability date falls before the current date (or before the earliest date MRP can feasibly supply the material given lead times), the sales order is flagged for rescheduling, and MRP's exception messages will typically surface this as a date conflict.

**Key Points**

- Shipping points influence MRP indirectly through the delivery scheduling calculation, not through direct netting logic — MRP does not "plan by shipping point."
- Route determination (and its transit time) is a key lever operations planners can adjust to relax or tighten the effective material availability date MRP must meet.
- Multiple shipping points per plant allow differentiated outbound logistics (e.g., a separate shipping point for hazardous materials or export shipments) without altering the underlying plant-level MRP planning scope.

### Integrated Example: Order-to-Requisition Flow Across All Three Structures

**Example**

A distribution company's Sales Organization 2000 (Wholesale) receives a customer order for a configured appliance:

1. The sales order is created in Sales Area 2000/10/00 (Sales Org / Distribution Channel "Wholesale" / Division "Appliances"), determining Plant 4000 as the delivering plant via the customer-material info record.
2. The order's requirement type flags it as make-to-order; MRP at Plant 4000 nets this customer requirement against on-hand stock and generates a planned order for the missing component quantity.
3. A raw material shortage triggers a purchase requisition; because Plant 4000 is assigned to centralized Purchasing Organization 9000, the requisition routes to a corporate buyer in Purchasing Group "Raw Materials" rather than a plant-local buyer.
4. The buyer converts the requisition to a purchase order against a negotiated contract; goods receipt posts to Plant 4000's storage location.
5. Once production completes, the finished appliance is picked and packed at Shipping Point 4010 (assigned to Plant 4000), with Route "Regional Truck – Zone C" determining the transit time that was originally used to backward-schedule the customer's promised delivery date.

### Cross-Structure Integration Summary

| Organizational Object | Assigned To | Primary MRP Interaction |
| --- | --- | --- |
| Sales Organization | Company Code | Indirect — resolves to a delivering plant, origin of demand |
| Distribution Channel / Division | Sales Organization | Indirect — affects requirement type, pricing, reporting |
| Purchasing Organization | Company Code / Plant(s) | Direct — receives MRP-generated purchase requisitions for conversion |
| Purchasing Group | Cross-cutting (Purchasing Org) | Buyer assignment on MRP-generated requisitions |
| Shipping Point | Plant | Indirect — feeds backward scheduling that sets material availability dates MRP must satisfy |

[Inference] The specific object names (sales organization, distribution channel, division, purchasing organization, purchasing group, shipping point, loading point) follow SAP ERP/S4HANA enterprise structure conventions as a widely referenced implementation pattern; other platforms (Oracle Cloud SCM's "business unit" for procurement or "warehouse" for shipping) use analogous but differently named constructs, while the underlying demand-origination, sourcing, and outbound-execution separation principles are common across ERP architectures.

### Next Steps

- **Related Topics**:
  - Requirement Types and Strategy Groups (Make-to-Order vs. Make-to-Stock)
  - Source Determination: Source Lists, Quota Arrangements, and Vendor Evaluation
  - Backward and Forward Scheduling in Sales Order Processing
  - Centralized vs. Decentralized Procurement Organization Design
  - Delivery Processing and Route Determination
  - Available-to-Promise (ATP) and Customer Requirement Consumption Logic