## Sales and Distribution Module


### Overview

The Sales and Distribution (SD) module manages the customer-facing commercial process from quotation through order fulfillment and billing — commonly referred to as the **order-to-cash (O2C)** cycle, the same process introduced as the canonical example of end-to-end process ownership in Process Oriented vs Functional Organization. It overlaps substantially with the order management and fulfillment functions discussed in the Supply Chain and Logistics Module, but centers specifically on the commercial/customer-relationship dimension — pricing, contracts, and revenue recognition — rather than the physical/inventory dimension.

### Customer Master Data and Sales Organization Structure

**Key Points**

- **Customer master data**: As discussed in Integrated Database and Single Source of Truth, the customer master record is referenced by every sales transaction rather than duplicated — including shipping addresses, billing addresses (which may differ), payment terms, and assigned sales representative.
- **Sales organization structure**: Larger ERP deployments define a formal sales organization hierarchy — sales organization, distribution channel, and division — allowing the same underlying customer and product master data to be viewed and reported on differently depending on which commercial unit is transacting, relevant particularly for organizations selling the same products through multiple channels (direct, distributor, e-commerce) or business units.

### Quotation and Contract Management

**Key Points**

- **Sales quotations**: A formal, often time-bound price and terms offer to a customer prior to order commitment, which can be converted directly into a sales order upon customer acceptance — preserving the negotiated pricing and terms rather than requiring re-entry.
- **Contracts and scheduling agreements**: For customers with ongoing, recurring purchasing relationships, the module can maintain longer-term contracts (fixed pricing/terms over a contract period, against which individual releases/orders are placed) or scheduling agreements (a framework specifying delivery quantities and dates over a horizon, common in industries with predictable recurring demand such as automotive supply).
- **CRM boundary**: As discussed in Enterprise Systems Landscape, earlier-stage sales activity — lead generation, opportunity tracking, competitive positioning — typically lives in a separate CRM system; the SD module's quotation functionality generally begins once a specific, structured commercial offer is being formalized, with the CRM-to-SD handoff occurring at the quote-to-order transition.

### Pricing and Condition Technique

**Key Points**

- **Multi-factor pricing determination**: Sales pricing is rarely a single static price per item — modern ERP pricing engines evaluate a hierarchy of pricing conditions (base price, customer-specific discounts, volume-based discounts, promotional pricing, freight surcharges, taxes) in a defined sequence to arrive at a final net price for each order line.
- **Pricing condition records as configurable master data**: Rather than hard-coding pricing logic, most ERP systems implement pricing as configurable "condition records" (e.g., "Customer X receives a 5% discount on Product Category Y") — a form of business-user-configurable logic conceptually related to the low-code configuration approach discussed in Low Code and No Code Platforms, though typically implemented through dedicated pricing configuration tools rather than general-purpose low-code platforms.
- **Tax determination**: Sales tax, VAT, or GST calculation depends on the specific combination of ship-from location, ship-to location, customer tax status, and product taxability — a sufficiently complex, jurisdiction-specific domain that many organizations integrate a specialized third-party tax calculation service (connecting to the composable ERP / packaged business capability pattern discussed in Microservices and Composable ERP) rather than relying solely on native ERP tax logic.

```mermaid
flowchart TD
    Base[Base List Price (svg_diagram)] --> Disc1[Customer-Specific Discount]
    Disc1 --> Disc2[Volume Discount]
    Disc2 --> Promo[Promotional Pricing if applicable]
    Promo --> Freight[Freight/Surcharge]
    Freight --> Tax[Tax Calculation]
    Tax --> NetPrice[Final Net Price]
```

### Sales Order Processing

**Key Points**

- **Order entry and validation**: A sales order captures customer, items, quantities, requested delivery date, and pricing, with validation checks including the credit limit check discussed in Presentation, Application, and Database Layers and the Finance and Accounting Module's Accounts Receivable credit management function.
- **Availability check and delivery scheduling**: As detailed in the Supply Chain and Logistics Module, the order triggers an ATP (or CTP, for make-to-order scenarios) check to determine feasible delivery dates, with the SD module typically owning the customer-facing communication of that promised date even though the underlying inventory/capacity logic is shared with the supply chain module.
- **Order types beyond standard sales orders**: Return orders (customer returns, often triggering a credit memo and, if applicable, physical return logistics), free-of-charge deliveries (samples, replacements), and consignment orders (goods delivered to a customer location but remaining company-owned inventory until consumed) each follow distinct process variants within the module.

### Delivery and Shipping Integration

**Key Points**

- **Delivery document as the execution bridge**: Once a sales order is ready for fulfillment, a delivery document is created, which drives the physical pick/pack/ship process discussed in the Supply Chain and Logistics Module — the delivery document is the specific artifact linking the commercial sales order to the physical warehouse execution.
- **Partial and multiple deliveries**: A single sales order may be fulfilled via multiple partial deliveries (as illustrated in the Supply Chain and Logistics Module's distributor example) if full quantity isn't immediately available, with the SD module tracking delivery status and remaining open quantity per order line.

### Billing and Invoicing

**Key Points**

- **Billing document generation**: Following shipment confirmation, a billing document (invoice) is generated — as illustrated in Definition, Scope, and Objectives of ERP's order-to-cash example, this step automatically triggers the corresponding Accounts Receivable posting discussed in the Finance and Accounting Module, without manual re-entry.
- **Billing plans for complex scenarios**: For situations where billing doesn't align simply with a single shipment — milestone billing on long-term projects, periodic billing for subscriptions or service contracts, or partial billing tied to percentage completion — the module supports configurable billing plans that determine when and how much to invoice relative to the underlying order or contract.
- **Revenue recognition considerations**: [Inference] For subscription, multi-element, or long-term contract arrangements, when revenue is recognized (for financial reporting purposes, under standards like ASC 606/IFRS 15) may not coincide exactly with when billing occurs — some ERP systems include dedicated revenue recognition functionality to manage this timing difference separately from the billing/invoicing transaction itself, reflecting a genuine accounting complexity distinct from simple point-of-sale revenue recognition.

```mermaid
sequenceDiagram
    participant Cust as Customer
    participant SD as Sales & Distribution
    participant SCL as Supply Chain/Logistics
    participant Fin as Finance/AR
    Cust->>SD: Places Sales Order
    SD->>SD: Credit Check, Pricing Determination
    SD->>SCL: ATP Check / Delivery Scheduling
    SCL->>SCL: Pick, Pack, Ship
    SCL-->>SD: Shipment Confirmed
    SD->>Fin: Generate Billing Document
    Fin->>Fin: Post AR Invoice, Update GL
```

### Sales Analytics and Reporting

**Key Points**

- **Order-to-cash cycle metrics**: As introduced conceptually in Process Oriented vs Functional Organization, total O2C cycle time (from order entry to cash collection) is a common cross-functional performance metric spanning this module, supply chain fulfillment, and Accounts Receivable collection.
- **Sales performance analysis**: Revenue by customer, product, region, or sales representative; discount/margin analysis by pricing condition applied; and backorder/fill-rate reporting (connecting to the backorder management discussed in the Supply Chain and Logistics Module) are standard analytical outputs, often surfaced through role-based sales workspaces as discussed in User Experience: Web, Mobile, and Role Based Workspaces.

### Comparative Summary: SD Module Functions Across the Order-to-Cash Cycle

| Stage | SD Module Responsibility | Cross-Module Connection |
| --- | --- | --- |
| Quotation | Formal price/terms offer to customer | CRM handoff (Enterprise Systems Landscape) |
| Order Entry | Order capture, credit check, pricing determination | Finance (AR credit management) |
| Availability/Scheduling | Delivery date promising | Supply Chain (ATP/CTP, Manufacturing CRM) |
| Delivery Execution | Delivery document creation, status tracking | Supply Chain/Logistics (pick/pack/ship) |
| Billing | Invoice generation | Finance (AR posting, revenue recognition) |

**Example**

A distributor's sales representative issues a quotation to a customer for 500 units of a product at a negotiated volume discount price. Upon acceptance, the quotation converts directly to a sales order, preserving the negotiated pricing without re-entry. The order passes a credit check against the customer's established credit limit (Finance module integration), and an ATP check (Supply Chain module integration) confirms 300 units are available immediately with the remaining 200 arriving via inbound purchase order in one week — resulting in a planned partial delivery schedule communicated back to the customer. As each partial shipment is confirmed, a corresponding partial billing document is generated automatically, posting revenue and the associated Accounts Receivable balance to the Finance module without manual intervention at any integration point in this chain.

**Conclusion**

The Sales and Distribution module operationalizes the commercial side of the order-to-cash process — pricing determination, order validation, delivery coordination, and billing — as a tightly integrated sequence rather than the disconnected departmental handoffs characteristic of pre-ERP, purely functional organization (as discussed in Process Oriented vs Functional Organization). Its effectiveness depends heavily on close integration with Finance (credit management, AR posting) and Supply Chain/Logistics (availability checking, physical fulfillment), illustrating that no core ERP module functions as a meaningful standalone unit — each is best understood as one stage in a cross-functional process the underlying integrated database and application architecture makes seamless.

**Related Topics**

- Condition Technique and Pricing Configuration Design
- Revenue Recognition (ASC 606/IFRS 15) in Complex Billing Scenarios
- CRM-to-SD Quote-to-Order Integration Patterns
- Consignment and Special Order Type Processing
- Order-to-Cash Cycle Time Analysis and Bottleneck Identification