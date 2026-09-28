## Integration with CRM and E-Commerce Platforms


### Overview

MRP/ERP systems must synchronize with front-office systems that generate demand: **Customer Relationship Management (CRM)** platforms managing sales pipeline and customer data, and **e-commerce platforms** processing direct online orders. These integrations close the loop between demand capture and supply planning, ensuring MRP operates on accurate, current order and customer data.

### Integration Landscape Overview

```mermaid
flowchart TB
    CRM[CRM<br/>Sales Pipeline & Customer Data] -->|Opportunities, Quotes,<br/>Customer Master| ERP[MRP/ERP Core]
    ERP -->|Order Status, Credit,<br/>Product Availability| CRM
    ECOM[E-Commerce Platform<br/>Online Storefront] -->|Sales Orders, Payments| ERP
    ERP -->|Inventory Availability,<br/>Pricing, Order Status| ECOM
```

### CRM Integration

#### Purpose and Data Exchanged

CRM systems (Salesforce, Microsoft Dynamics 365, HubSpot) own the customer relationship lifecycle: leads, opportunities, quotes, and customer communication history. ERP owns the transactional and financial system of record: sales orders, invoices, and fulfillment.

**Key Points**

- **CRM → ERP**: won opportunities converted to sales orders, customer master updates (contact info, addresses), quote-to-order conversions, contract terms
- **ERP → CRM**: order status, shipment tracking, invoice/payment status, product availability (available-to-promise), pricing, credit hold status
- Bidirectional customer master synchronization is common but requires a clearly defined **system of record**: typically CRM owns pre-sale customer/prospect data, while ERP owns post-sale financial customer data (credit terms, tax IDs, payment history)

#### Typical CRM-ERP Data Flow

```mermaid
flowchart LR
    A[CRM: Opportunity Won] -->|Quote-to-Order| B[ERP: Sales Order Created]
    B -->|MRP Demand Signal| C[MRP: Planned Order Generation]
    B -->|Order Confirmation,<br/>Ship Date| D[CRM: Opportunity Closed,<br/>Order Visible to Sales Rep]
    E[ERP: Invoice Generated] -->|Payment Status| D
```

#### Integration Patterns

- **Quote-to-cash (QTC) integration**: CRM-generated quotes (often using CPQ — Configure, Price, Quote — tools) convert directly into ERP sales orders, avoiding manual re-entry and reducing order errors
- Typically implemented via **REST APIs** (both CRM and ERP vendors generally expose modern REST APIs) or middleware/iPaaS platforms (MuleSoft, Dell Boomi, Workato) that handle field mapping and transformation
- **Near-real-time** is generally preferred for order status and inventory availability data flowing to CRM, since sales reps need current information during customer conversations; customer master sync can often tolerate batch/scheduled updates (e.g., hourly)

#### Integration Considerations

- **Duplicate customer records**: without strict key matching (e.g., external ID mapping tables), CRM-ERP sync frequently creates duplicate customer records — a common and costly data quality issue
- **Available-to-Promise (ATP) exposure**: exposing real-time inventory/capacity data to CRM allows sales reps to commit to realistic delivery dates during quoting, directly improving the accuracy of demand signals feeding MRP
- **Credit and compliance checks**: ERP-side credit hold or compliance flags must propagate back to CRM promptly to prevent sales reps from continuing to quote against blocked accounts

### E-Commerce Platform Integration

#### Purpose and Data Exchanged

E-commerce platforms (Shopify, Magento/Adobe Commerce, BigCommerce, SAP Commerce Cloud) handle the online storefront, cart, checkout, and payment processing. Integration ensures orders placed online flow into ERP for fulfillment and planning, while product/inventory data flows outward to keep the storefront accurate.

**Key Points**

- **E-commerce → ERP**: sales orders, payment confirmations, customer accounts, returns/RMA requests
- **ERP → E-commerce**: product catalog data, pricing, inventory availability, order status/tracking updates
- High transaction volume and customer-facing immediacy make this one of the most latency-sensitive integrations in the ERP landscape — customers expect near-instant inventory accuracy and order confirmation

#### Typical E-Commerce Integration Flow

```mermaid
flowchart LR
    A[ERP: Item Master,<br/>Pricing, Inventory] -->|Product Feed /<br/>Real-Time API| B[E-Commerce Platform:<br/>Storefront Catalog]
    C[Customer: Places Order] --> B
    B -->|Order Webhook / API Call| D[ERP: Sales Order Created]
    D -->|MRP Demand Signal| E[MRP: Planning]
    D -->|Fulfillment| F[WMS: Pick/Pack/Ship]
    F -->|Tracking Info| B
```

#### Integration Patterns

- **Real-time inventory sync**: essential to prevent overselling; typically implemented via webhooks (e-commerce platform notifies ERP/middleware on order events) combined with periodic full-catalog reconciliation
- **Order webhook pattern**: most modern e-commerce platforms (Shopify, BigCommerce) support webhooks that fire immediately on order creation, which middleware consumes and transforms into ERP sales order API calls
- **Product Information Management (PIM)** is frequently introduced as an intermediary layer, since ERP item master data (SKU, cost, basic attributes) is typically insufficient for e-commerce needs (marketing descriptions, images, SEO metadata, variant structures)

```mermaid
flowchart LR
    ERP[ERP: Core Item Data<br/>SKU, Cost, Inventory] --> PIM[PIM: Enriched Product Data<br/>Descriptions, Images, Variants]
    PIM --> ECOM[E-Commerce Platform]
    ECOM -->|Orders| ERP
```

#### Integration Considerations

- **Multi-channel inventory allocation**: when the same inventory pool serves both e-commerce and traditional B2B channels, allocation logic must prevent one channel from depleting stock the other channel has committed to fulfill
- **Payment gateway reconciliation**: payment confirmations from the e-commerce platform's payment processor (Stripe, PayPal, Adyen) must reconcile against ERP accounts receivable, often requiring a separate integration thread from the order flow itself
- **Returns/RMA handling**: e-commerce returns typically require a distinct integration path (return authorization, reverse logistics, inventory disposition) separate from the forward order flow
- **Marketplace complexity**: selling through marketplaces (Amazon, eBay) adds another integration layer, often mediated by specialized marketplace-management middleware rather than direct ERP connections

### Comparative Summary

| Dimension | CRM Integration | E-Commerce Integration |
| --- | --- | --- |
| Primary data to ERP | Won opportunities, customer master, quotes | Sales orders, payments, returns |
| Primary data from ERP | Order status, ATP, credit status, pricing | Product catalog, inventory, order tracking |
| Typical latency need | Near-real-time (order/inventory), batch (customer master) | Real-time (inventory, order creation) |
| Volume profile | Lower volume, higher value per transaction (B2B) | Higher volume, often lower value per transaction (B2C) |
| Common failure mode | Duplicate customer records | Overselling due to inventory sync lag |
| Typical middleware | iPaaS (MuleSoft, Boomi, Workato) | iPaaS + PIM layer, webhook consumers |

### Architectural Considerations

**Key Points**

- **System of record clarity**: explicitly defining which system owns which data field (customer master, pricing, inventory) prevents circular sync conflicts and "last write wins" data corruption
- **Idempotent order creation**: both CRM-to-ERP and e-commerce-to-ERP order flows must handle duplicate webhook/API deliveries without creating duplicate sales orders — typically achieved via external order ID deduplication checks
- **Inventory reservation timing**: e-commerce checkout flows often need to reserve/soft-allocate inventory at cart or checkout initiation (not just at order confirmation) to prevent overselling during high-traffic periods, which requires the ERP or an intermediary inventory service to expose fast-read availability endpoints
- **API rate limiting and throttling**: high-volume e-commerce integrations must respect both the e-commerce platform's and ERP's API rate limits, often necessitating message queuing to smooth traffic spikes (e.g., flash sales) rather than direct synchronous calls

### Common Pitfalls

- **Batch-only inventory sync for e-commerce**: nightly inventory updates to a storefront are a frequent cause of overselling and customer dissatisfaction; this integration point generally warrants real-time or near-real-time investment even when other integrations remain batch
- **Not modeling multi-channel demand correctly in MRP**: if e-commerce and CRM-sourced orders are not properly flagged/segmented, demand forecasting and safety stock calculations can misattribute channel-specific demand patterns
- **Ignoring tax and regulatory complexity in e-commerce**: multi-jurisdiction tax calculation (often requiring a dedicated tax engine like Avalara or Vertex) is a frequently underestimated integration dependency alongside the core ERP connection
- **Underinvesting in error monitoring**: failed order syncs between e-commerce/CRM and ERP directly translate to lost revenue or fulfillment delays, making proactive alerting on integration failures a high-priority operational concern

**Related Topics**

- Quote-to-Cash (QTC) Process Integration
- Product Information Management (PIM) Systems
- Available-to-Promise (ATP) and Capable-to-Promise (CTP) Logic
- Multi-Channel Inventory Allocation Strategies
- Webhook-Based Integration Patterns
- Master Data Governance for Customer and Item Records
- Tax Engine Integration for Multi-Jurisdiction Commerce