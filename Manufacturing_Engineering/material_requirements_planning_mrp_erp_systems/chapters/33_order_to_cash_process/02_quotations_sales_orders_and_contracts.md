## Quotations, Sales Orders, and Contracts


### Overview

Quotations, Sales Orders, and Contracts are the sequential (though not strictly linear) sales document types that initiate and govern the commercial relationship in the Order-to-Cash cycle. Each carries a different legal and operational weight: a quotation is a non-binding offer, a sales order is a confirmed commitment to deliver and bill, and a contract establishes a longer-term agreement framework governing multiple future transactions.

### Key Points

- A **quotation** is a formal, time-bound offer of price and terms to a customer, typically not yet triggering inventory reservation, credit checks, or fulfillment activity.
- A **sales order** is the confirmed customer commitment to purchase, and is the document that actually drives downstream logistics (delivery creation), credit checking, and billing.
- A **contract** (in ERP terminology, often called a **sales contract**, **scheduling agreement**, or **outline agreement**) establishes negotiated terms — pricing, quantities, validity period — against which individual sales orders or releases are created over time, without renegotiating terms each time.
- Document flow and copy control mechanisms allow data (customer, pricing, items) to flow forward from quotation → sales order → delivery → billing, minimizing re-entry and preserving an auditable document chain.
- Contracts differ structurally from one-time sales orders primarily in that they represent a framework/commitment over time rather than a single discrete transaction, even though the underlying data model (customer, pricing conditions, item master references) is largely shared across all three document types.

### Document Type Comparison

| Attribute | Quotation | Sales Order | Contract |
| --- | --- | --- | --- |
| Legal Binding | Non-binding offer | Binding commitment to transact | Binding framework agreement |
| Triggers Credit Check | Typically no | Yes | Depends — often at release/order level, not contract header |
| Triggers Delivery/Fulfillment | No | Yes | No (individual releases/orders under it do) |
| Inventory Reservation | Typically no | Yes | No (unless releases are created) |
| Validity Period | Fixed, often 30–90 days | N/A (single transaction) | Extended (months to years) |
| Typical Follow-On Document | Sales Order | Delivery → Billing | Release Order / Call-Off / Scheduling Agreement Delivery |

### Document Flow

```mermaid
flowchart TD
    A[Customer Inquiry] --> B[Quotation Created]
    B --> C{Customer Accepts?}
    C -->|No| D[Quotation Expires/Rejected]
    C -->|Yes| E[Quotation Converted to Sales Order]
    F[Negotiated Framework Agreement] --> G[Sales Contract/Outline Agreement Created]
    G --> H[Contract Defines: Pricing, Total Quantity, Validity Period]
    H --> I[Individual Release Order Created Against Contract]
    E --> J[Sales Order Header and Line Items Confirmed]
    I --> J
    J --> K[Credit Check Executed]
    K -->|Pass| L[Availability Check / ATP]
    K -->|Fail| M[Order Blocked - Credit Review]
    L -->|Available| N[Delivery Document Created]
    L -->|Not Available| O[Backorder Processing]
    N --> P[Goods Issue Posted]
    P --> Q[Billing Document Created]
    Q --> R[Invoice Sent to Customer]
    H -.Tracks Cumulative Quantity/Value Against Contract.-> I
```

### Quotation Mechanics

- **Validity period**: quotations carry an expiration date after which the offered pricing/terms are no longer guaranteed, protecting the seller from cost fluctuations (e.g., material cost increases) between quote and acceptance.
- **Quotation-to-order conversion rate**: a commonly tracked sales KPI measuring what percentage of issued quotations convert into actual sales orders, used to assess sales team effectiveness and pricing competitiveness.
- **Probability/weighting fields**: many CRM-integrated quotation processes assign a win-probability percentage to open quotations, feeding into sales pipeline forecasting even before conversion.
- **Free-of-charge/sample quotations**: a variant quotation type used for providing samples or complimentary items, typically excluded from standard revenue-recognition and billing flows.

### Sales Order Mechanics

**Sales Order Header Data**

- Sold-to party, ship-to party, bill-to party, payer (these four partner roles can differ — e.g., a corporate headquarters as bill-to/payer while a regional warehouse is the ship-to), order date, requested delivery date, and overall order status.

**Sales Order Line Item Data**

- Material/item, quantity, pricing (often inherited from pricing conditions, contracts, or price lists), plant/shipping point, and item-level delivery scheduling.

**Availability Check (ATP — Available to Promise)**

- Executed at order entry to confirm whether requested quantities can be fulfilled by the requested date, checking on-hand stock, planned receipts, and existing allocation commitments.
- A failed ATP check typically triggers backorder processing, partial shipment scheduling, or an alternative delivery date proposal back to the customer.

**Order Types and Their Configuration Impact**

- Standard order, rush order, return order, and free-of-charge delivery order are common sales order type variants, each carrying different copy control, credit check, and billing-relevance settings — for example, a return order typically reverses billing relevance rather than creating a new invoice.

### Contract Mechanics

**Quantity Contract**

- Specifies a total committed quantity to be purchased over the contract's validity period, without fixed delivery dates; individual release orders draw down against this total until it's exhausted or the contract expires.

**Value Contract**

- Specifies a total committed monetary value rather than quantity, often used for service agreements or when the specific item mix will vary but a spend commitment is fixed.

**Scheduling Agreement**

- A contract variant with pre-defined delivery schedules (specific dates and quantities agreed upfront), commonly used in manufacturing/automotive supply chains where the customer provides a rolling forecast of exact delivery requirements rather than issuing discrete orders each time.

**Cumulative Quantity Tracking**

$$\text{Remaining Contract Balance} = \text{Total Contracted Quantity (or Value)} - \sum(\text{Quantities/Values Released to Date})$$

The contract document tracks this running balance, and most ERP systems will warn or block a release order attempt that would exceed the remaining contract balance, depending on configured tolerance.

### Example

A distributor negotiates an annual quantity contract with a customer for 50,000 units of a product at a fixed contract price of $8.00/unit, valid January 1 through December 31.

**Contract header:**

- Total contracted quantity: 50,000 units
- Contract price: $8.00/unit (locked regardless of standard price list changes during the year)
- Validity: full calendar year

Throughout the year, the customer issues individual release orders (call-offs) against this contract:

- March release: 12,000 units → cumulative released: 12,000 / 50,000
- June release: 15,000 units → cumulative released: 27,000 / 50,000
- September release: 20,000 units → cumulative released: 47,000 / 50,000

By October, only 3,000 units remain available under the contract. If the customer submits a release order for 5,000 units, the system flags that this exceeds the remaining contract balance by 2,000 units — depending on configuration, this either blocks the release entirely, allows it with a warning, or splits it into 3,000 units at the contract price and 2,000 units at standard/current pricing. [Inference: the specific handling of over-quota releases is a configuration choice rather than a fixed system behavior, varying by ERP and by how the organization has set contract tolerance rules.]

### Copy Control and Data Inheritance

- **Copy control** (or "document flow" configuration) governs what data carries forward automatically when one document type generates another — e.g., whether pricing is re-determined fresh at sales order creation or copied unchanged from the source quotation/contract.
- This matters commercially: if a contract locked in a price and copy control is misconfigured to re-determine pricing at the release-order level, the customer could be inadvertently billed at current (possibly higher) prices rather than the contracted rate — a common configuration/testing risk point.
- Document flow also preserves full transaction traceability, letting a biller or auditor trace an invoice backward through delivery → sales order → originating quotation or contract release.

### Common Variations and Edge Cases

- **Partial shipments/deliveries**: a single sales order line can generate multiple delivery documents over time if full quantity isn't available at once, each delivery independently triggering its own billing document (or consolidated, depending on billing configuration).
- **Cross-selling/up-selling prompts**: some sales order entry systems surface related-item recommendations at order creation, a commercial (not structural) feature layered onto the core document flow.
- **Consignment orders**: a sales order variant where goods are shipped to the customer but ownership (and therefore billing) doesn't transfer until the customer actually consumes/sells the goods, requiring separate consignment issue and settlement processes distinct from standard billing-on-delivery logic.
- **Intercompany sales orders**: where the selling and delivering entities are different legal entities within the same corporate group, requiring both a customer-facing sales order and a parallel intercompany billing document.

### System Implementation Notes

- **SAP SD**: Quotations (`VA21`), Sales Orders (`VA01`), and Outline Agreements (contracts/scheduling agreements, `VA41`) share a common document category framework, with copy control (`VTAA`) governing field-level inheritance between document types.
- **Oracle Fusion**: Quotes and Orders are managed within Order Management Cloud, with Blanket Purchase/Sales Agreements serving the contract role, tracking cumulative release quantities against agreement terms.
- **Microsoft Dynamics 365**: Sales quotes, orders, and Trade Agreements (serving a similar role to contracts for negotiated pricing) are managed within the Sales and Procurement modules, with quote-to-order conversion built into the standard sales workflow.
- **Salesforce/CRM-integrated flows**: In many organizations, quotations originate in a CRM system (e.g., Salesforce CPQ) and are only pushed into the core ERP as a sales order upon customer acceptance, keeping non-binding pipeline activity outside the transactional ERP system entirely.

### Conclusion

Quotations, Sales Orders, and Contracts form a graduated commitment structure within the Order-to-Cash cycle — from non-binding offer, to confirmed single transaction, to a longer-term framework governing repeated transactions — each carrying distinct triggers for credit checking, fulfillment, and billing. Sound configuration of document flow and copy control between these types is what preserves pricing integrity and full transaction traceability as a deal moves from initial offer through to final invoice.

### Related Topics

- Copy Control and Document Flow Configuration
- Available-to-Promise (ATP) and Backorder Processing
- Pricing Conditions and Condition Technique in Sales Documents
- Scheduling Agreements in Manufacturing Supply Chains
- Consignment Sales Processing
- Intercompany Sales and Billing
- CRM-to-ERP Quote Integration (CPQ Systems)
- Partner Function Roles: Sold-To, Ship-To, Bill-To, Payer