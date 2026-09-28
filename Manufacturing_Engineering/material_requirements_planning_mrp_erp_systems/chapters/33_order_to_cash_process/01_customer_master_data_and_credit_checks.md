## Customer Master Data and Credit Checks

### Overview

Customer Master Data is the centralized, authoritative record of a customer's identifying, financial, and transactional attributes within an ERP system, serving as the foundation for every downstream Order-to-Cash (O2C) transaction. Credit Checks are the automated controls applied against this master data to evaluate a customer's ability to pay before an order is allowed to proceed, protecting the organization from bad debt exposure while balancing sales velocity.

### Key Points

- Customer master data is typically organized into three data domains: **General data** (name, address, tax ID — shared across the organization), **Sales area data** (pricing terms, sales office, delivery preferences — specific to a sales organization/distribution channel), and **Company code/financial data** (payment terms, credit limit, reconciliation account — specific to the legal entity billing the customer).
- Credit checks are typically executed at multiple points in the O2C cycle — most critically at **sales order creation** and again at **delivery/goods issue** — to catch credit exposure changes that occur between order entry and shipment.
- **Credit limit** is the maximum outstanding exposure (open orders + open deliveries + open invoices + AR balance) an organization will tolerate for a given customer before blocking further transactions.
- Credit checks can be **static** (a single check against master data at one point in time) or **dynamic** (continuously factoring in a rolling horizon of open items across the full order-to-cash pipeline, not just posted invoices).
- Duplicate or poorly maintained customer master records are a leading cause of both credit check failures and downstream cash application/collections difficulty.

### Customer Master Data Structure

| Data Domain | Example Fields | Scope |
| --- | --- | --- |
| General Data | Customer name, address, tax ID/VAT number, industry classification | Client-wide (shared across all sales areas and company codes) |
| Sales Area Data | Sales district, currency, incoterms, pricing group, delivery priority | Specific to sales organization/distribution channel/division |
| Company Code Data | Payment terms, reconciliation account, dunning procedure, credit control area assignment | Specific to the legal entity issuing invoices |
| Credit Management Data | Credit limit, risk category, credit group, last review date | Held at credit control area or customer-overall level, depending on ERP |

### Credit Check Process Flow

```mermaid
flowchart TD
    A[Sales Order Created] --> B[Credit Exposure Calculated]
    B --> C{Exposure Formula}
    C --> D[Open Orders]
    C --> E[Open Deliveries]
    C --> F[Open Billing Documents]
    C --> G[Open AR Items]
    D --> H[Total Credit Exposure]
    E --> H
    F --> H
    G --> H
    H --> I{Exposure vs Credit Limit}
    I -->|Within Limit| J[Order Released Automatically]
    I -->|Exceeds Limit| K{Check Type}
    K -->|Hard Block| L[Order Blocked - Requires Credit Manager Release]
    K -->|Warning Only| M[Order Proceeds with Warning Flag]
    J --> N[Order Proceeds to Delivery]
    L --> O[Credit Manager Reviews]
    O -->|Approved| N
    O -->|Rejected| P[Order Cancelled/Held]
    N --> Q[Second Credit Check at Delivery/Goods Issue]
    Q -->|Still Within Limit| R[Goods Issued, Invoice Created]
    Q -->|Limit Now Exceeded| S[Delivery Blocked - Re-Review Required]
```

### Credit Exposure Formula

$$\text{Total Credit Exposure} = \text{Open Sales Orders} + \text{Open Deliveries (Not Yet Invoiced)} + \text{Open Invoices (Not Yet Paid)} + \text{Overdue AR Balance}$$

A dynamic credit check evaluates this full formula continuously, whereas a simpler static check might only compare the current order value against the customer's remaining open AR balance, missing exposure already committed in the pipeline (orders and deliveries not yet billed).

### Credit Check Types

**Simple/Static Credit Check**

- Compares a single snapshot value (e.g., current AR balance plus the new order) against the credit limit.
- Fast and low-overhead, but can allow a customer to accumulate excessive exposure across multiple simultaneous open orders before any single check catches it.

**Dynamic Credit Check**

- Continuously recalculates exposure across the entire pipeline (orders, deliveries, invoices, AR) in real time or near-real time.
- Provides more accurate risk visibility but requires more system processing and more careful configuration of what counts toward exposure (e.g., whether to include unconfirmed/backordered quantities).

**Automatic Credit Control with Risk Categories**

- Customers are assigned a risk category (e.g., low, medium, high risk) which determines which checking rules apply — high-risk customers might face checks at order creation *and* delivery, while low-risk, long-tenured customers might only be checked at order creation, or at higher exposure thresholds.

### Example

A customer has a credit limit of $100,000. Their current position is:

- Open, unbilled orders: $30,000
- Delivered but not yet invoiced: $20,000
- Open (unpaid) invoices: $35,000
- Overdue AR (>30 days past due): $10,000

$$\text{Current Exposure} = \$30,000 + \$20,000 + \$35,000 + \$10,000 = \$95,000$$

The customer places a new order for $8,000.

$$\text{Exposure After New Order} = \$95,000 + \$8,000 = \$103,000$$

Since $103,000 exceeds the $100,000 credit limit, the order is blocked under a dynamic credit check, even though no single existing document alone appears delinquent — the aggregate pipeline exposure is what triggers the hold. The order routes to a credit manager, who might release it anyway if, for example, the $10,000 overdue balance is confirmed as being paid that same week, temporarily justifying an exception to the hard limit.

### Credit Management Organizational Structures

- **Credit Control Area**: an organizational unit (commonly used in SAP) representing the scope within which credit limits are managed — a company may have one credit control area covering all customers, or multiple areas if credit risk is managed separately by region, business unit, or legal entity.
- **Credit Groups**: classify transaction types (e.g., standard order vs. rush order vs. return) to allow different checking rules per transaction type, since a return document, for instance, typically shouldn't trigger the same credit block logic as a new sales order.
- **Risk Category Assignment**: often driven by external credit scoring (e.g., Dun & Bradstreet, Experian Business), payment history within the organization, or industry/geographic risk factors, and periodically re-evaluated rather than set once and left static.

### Customer Master Data Governance

- **Duplicate prevention**: fuzzy-matching logic on tax ID, address, and legal name during customer creation prevents the same legal entity from being onboarded multiple times under slightly different master records — a common root cause of fragmented credit exposure visibility (since exposure calculated per duplicate record understates true aggregate risk).
- **Data ownership and approval**: customer master creation/changes are typically subject to their own segregation-of-duties control, since the ability to create a new customer or change a credit limit is a common fraud vector (e.g., creating fictitious customers, or inflating a colluding customer's credit limit).
- **Periodic data cleansing**: inactive customer records, outdated addresses, and stale credit review dates are typically flagged through periodic data quality audits, since master data degrades naturally over time as customers merge, relocate, or go out of business.
- **Integration with external credit bureaus**: many organizations integrate customer master credit review workflows with third-party credit rating feeds to trigger automatic re-review when a customer's external credit rating changes materially.

### Common Exceptions and Overrides

- **Manual credit release**: authorized credit managers can override a block for a specific order, typically requiring documented justification logged for audit purposes.
- **Temporary credit limit increase**: a time-bound increase (e.g., for a large seasonal order) rather than a permanent limit change, requiring the limit to automatically revert after a set period.
- **Credit hold cascading**: when a customer is placed on full credit hold (e.g., due to severe delinquency), this typically blocks *all* open and new orders across every sales area linked to that customer record, not just the triggering transaction.
- **Parent/subsidiary credit aggregation**: for corporate customer hierarchies, some organizations aggregate credit exposure across all subsidiary accounts under a parent company's limit, requiring the customer master structure to support hierarchical relationships (a more complex configuration than flat, independent customer records).

### System Implementation Notes

- **SAP SD/FSCM**: Credit management is handled through SAP Credit Management (FSCM-CR) in modern S/4HANA implementations, replacing the older SD-FI credit check functionality; credit control areas, risk categories, and automatic credit checks are configured centrally with real-time exposure calculation.
- **Oracle Fusion**: Credit management is handled through Oracle Receivables' credit check rules, integrated with Order Management to block or hold orders exceeding configured customer credit profiles.
- **Microsoft Dynamics 365**: Customer credit limits are set at the customer record level, with credit hold checks configurable at sales order confirmation and invoicing stages.
- **Dedicated credit management platforms** (e.g., HighRadius, Emagia): Often layer on top of core ERP credit functionality to provide more sophisticated risk scoring, external bureau integration, and workflow-driven credit review processes than native ERP modules offer out of the box. [Inference: this comparative capability framing reflects common vendor positioning in the credit-to-cash automation space rather than a formally benchmarked comparison across every ERP version.]

### Conclusion

Customer Master Data and Credit Checks together form the risk-management gateway of the Order-to-Cash cycle — accurate, well-governed master data ensures credit exposure is calculated against the true, consolidated picture of a customer relationship, while properly configured credit checks (static or dynamic) balance the organization's need to protect against bad debt with the commercial need to avoid unnecessarily blocking legitimate sales. Weaknesses in either layer — fragmented duplicate customer records or overly simplistic credit logic — tend to surface downstream as either uncontrolled bad debt exposure or excessive, sales-limiting order blocks.

### Related Topics

- Credit Control Areas and Risk Category Configuration
- Dynamic vs. Static Credit Checking Logic
- Customer Master Data Governance and Duplicate Prevention
- Days Sales Outstanding (DSO) and Collections Management
- Dunning Procedures and Overdue Account Escalation
- Parent/Subsidiary Credit Hierarchy Management
- Integration with External Credit Bureaus
- Segregation of Duties in Customer Master Maintenance