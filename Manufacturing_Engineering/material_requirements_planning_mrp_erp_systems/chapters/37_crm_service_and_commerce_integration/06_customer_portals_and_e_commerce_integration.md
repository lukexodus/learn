## Customer Portals and E-Commerce Integration


### Overview

**Key Points**

- Customer portals and e-commerce integration form the external-facing layer through which customers interact directly with ERP/MRP data — placing orders, checking stock, tracking shipments, viewing invoices, and self-servicing account information without human intervention
- Architecturally distinct from internal ERP modules: portals sit in a demilitarized/edge zone, expose only a curated subset of data, and require real-time or near-real-time synchronization with core MRP/ERP transactional data (available-to-promise, pricing, order status)
- The core engineering challenge is **exposing live, consistent operational data to an external audience at web scale** while protecting the transactional integrity of the ERP system

### Architectural Patterns

#### Integration Topologies

- **Direct API exposure** — the e-commerce/portal front end calls ERP APIs (REST/OData/SOAP) directly for every transaction; simplest to build, but couples front-end availability and latency to ERP system load
- **Middleware/iPaaS-mediated** — an integration platform (e.g., MuleSoft, Boomi, Azure Integration Services) sits between the storefront and ERP, handling transformation, throttling, retries, and protocol translation; the dominant pattern in mid-to-large implementations
- **Replicated/cached data layer** — a read-optimized store (search index, cache, or replicated database) holds product, pricing, and inventory data synchronized from ERP on a schedule or via event stream; orders are written back to ERP asynchronously. This decouples storefront performance from ERP load and is the standard approach for high-traffic B2C
- **Headless commerce with ERP as system of record** — a headless commerce platform (e.g., commercetools, Shopify Plus, SAP Commerce) manages catalog/cart/checkout experience while ERP remains authoritative for inventory, pricing rules, and order fulfillment

```mermaid
flowchart LR
    subgraph Edge["Customer-Facing Layer"]
        A[Web Storefront]
        B[Customer Portal]
        C[Mobile App]
    end
    subgraph Mid["Integration Layer"]
        D[API Gateway]
        E[iPaaS / ESB]
        F[Cache / Search Index]
    end
    subgraph Core["ERP / MRP Core"]
        G[Order Management]
        H[Inventory / ATP Engine]
        I[Pricing Engine]
        J[Customer Master]
    end
    A --> D
    B --> D
    C --> D
    D --> E
    D --> F
    E --> G
    E --> H
    E --> I
    E --> J
    F -.sync.-> H
    F -.sync.-> I
```

### Core Functional Components

#### Customer Portal Capabilities

- **Order visibility** — order status, shipment tracking, delivery ETA pulled from ERP order/shipment tables
- **Self-service account management** — address books, payment methods, user roles/delegated access (common in B2B where a corporate account has multiple buyers)
- **Document access** — invoices, packing slips, certificates of conformance, warranty documents (see prior module) rendered from ERP-generated records
- **Case/service request submission** — feeds into CRM case management, often checking entitlement (warranty/contract) at submission time
- **Reordering and templates** — repeat-order and "order guide" functionality reading historical order lines directly from ERP sales history

#### E-Commerce-Specific Components

- **Product Information Management (PIM) sync** — item master attributes, descriptions, images, and specifications are enriched and syndicated from ERP item master (or a PIM layer sitting atop it) to the storefront catalog
- **Available-to-Promise (ATP) / Capable-to-Promise (CTP) exposure** — the storefront must query real or near-real-time inventory and MRP-derived availability rather than a stale nightly snapshot, especially for make-to-order items
- **Dynamic pricing and promotions** — customer-specific price lists, contract pricing, and quantity breaks maintained in ERP pricing engines must be resolved consistently between storefront checkout and ERP order entry to avoid price mismatches
- **Tax and shipping calculation** — typically delegated to specialized services (e.g., Avalara, Vertex) but must reconcile with ERP tax determination logic at order posting

### Order Flow: Storefront to Fulfillment

```mermaid
sequenceDiagram
    participant C as Customer
    participant S as Storefront/Portal
    participant M as Middleware
    participant E as ERP Order Mgmt
    participant I as Inventory/MRP
    C->>S: Add to cart, checkout
    S->>M: Validate price and ATP
    M->>E: Query pricing engine
    M->>I: Query available-to-promise
    I-->>M: Quantity available / lead time
    E-->>M: Confirmed price
    M-->>S: Price and availability confirmed
    C->>S: Submit order
    S->>M: Create order request
    M->>E: Post sales order
    E->>I: Reserve/allocate inventory
    E-->>M: Order confirmation number
    M-->>S: Order confirmed
    S-->>C: Order confirmation page
```

### Data Synchronization Strategies

#### By Latency Requirement

- **Real-time (synchronous API call)** — required for pricing and ATP checks at checkout where stale data causes overselling or customer-facing price errors; typically REST/OData calls with strict timeout and fallback handling
- **Near-real-time (event-driven)** — inventory level changes, order status updates propagated via message queue/event bus (e.g., Kafka, Azure Service Bus) so the storefront cache updates within seconds rather than on a batch cycle
- **Batch/scheduled** — catalog data (descriptions, images, less-volatile attributes), customer master updates, and historical order data often sync on scheduled intervals (hourly/nightly) since staleness tolerance is higher

#### Consistency Considerations

- **Overselling risk**: if inventory shown on the storefront is cached and not re-validated at order submission, concurrent orders can oversell a limited-stock item; standard mitigation is a final synchronous ATP re-check immediately before order confirmation, with a compensating backorder/cancellation workflow if the check fails
- **Idempotency**: order creation calls from storefront to ERP must be idempotent (using a client-generated order reference/idempotency key) to prevent duplicate order creation on network retry

### Security and Authentication

- **Customer identity separation** — portal/storefront authentication (often via an external identity provider or CIAM — Customer Identity and Access Management — solution) is kept separate from internal ERP user authentication; a service account or OAuth client credentials flow mediates the ERP-side API calls, never exposing internal ERP credentials to the browser
- **Field-level data exposure control** — API/middleware layer must enforce that only authorized fields (no internal cost data, no cross-customer visibility) are returned to the portal, independent of what the underlying ERP role could technically access
- **Multi-entity/B2B account hierarchies** — larger B2B portals require role-based access reflecting the customer's own organizational structure (e.g., a purchasing agent sees only their cost center's orders), which must map to ERP customer/ship-to hierarchies

### Common Integration Standards and Protocols

| Standard/Protocol | Typical Use |
| --- | --- |
| REST/JSON | Most modern storefront-to-middleware and middleware-to-ERP calls |
| OData | Common for SAP and Microsoft Dynamics ERP exposure |
| SOAP/XML | Legacy ERP integrations, still common in older manufacturing ERPs |
| EDI (X12/EDIFACT) | B2B order/invoice exchange with large trading partners, often alongside a portal |
| Webhooks | Event notification from ERP to storefront (order status change, shipment created) |

### Implementation Considerations

- **MRP visibility for make-to-order/engineer-to-order**: for non-stock items, the portal must expose a computed lead time derived from MRP planning (routing time, component availability, capacity) rather than a static promise date; this requires exposing a subset of CTP logic to the customer-facing layer, which is architecturally more complex than simple ATP for stocked items
- **Master data governance**: item master and pricing changes made in ERP must propagate through the sync pipeline before storefront checkout reflects them; a governance process (change freeze windows, sync monitoring/alerting) is typically required to prevent customer-visible discrepancies [Inference: standard practice across mature implementations, though the specific tooling and cadence vary by organization]
- **Return and RMA integration**: portal-initiated returns must create ERP-side RMA transactions that flow into inventory receipt and warranty/entitlement checks (see prior module) rather than being handled as a disconnected front-end-only process
- **Performance under load**: storefront traffic patterns (flash sales, seasonal peaks) can exceed typical internal ERP transaction volumes by orders of magnitude; the caching/replication layer exists specifically to prevent storefront load from degrading core ERP transaction processing for internal users

### Related Topics

- Available-to-Promise and Capable-to-Promise Logic
- Product Information Management (PIM) Systems
- EDI and B2B Trading Partner Integration
- Order Management and Fulfillment Workflows
- API Gateway and Middleware Architecture Patterns
- Master Data Governance
- Return Merchandise Authorization (RMA) Processing