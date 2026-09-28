## Accounts Receivable and Credit Management


### Overview

Accounts Receivable (AR) is the subledger responsible for recording and collecting amounts owed by customers, forming the financial mirror-image of Accounts Payable on the order-to-cash side of the business. Credit Management is the closely coupled control function that governs how much unsecured exposure the organization is willing to extend to a given customer before requiring payment, order holds, or additional security. Together, AR and Credit Management represent the point at which customer demand — the same demand signals that generate independent and customer requirements consumed by MRP — is converted into collected cash, and where a customer's financial reliability can directly constrain whether an MRP-driven fulfillment plan is allowed to execute at all.

### The Order-to-Cash Cycle and AR's Position Within It

```mermaid
flowchart TD
    A[Sales Order Created] --> B{Credit Check}
    B -->|Passed| C[Order Confirmed:<br/>Feeds MRP as Customer Requirement]
    B -->|Failed/Blocked| D[Order on Credit Hold]
    C --> E[MRP Plans Fulfillment]
    E --> F[Delivery / Goods Issue]
    F --> G[Billing Document Created]
    G --> H[Invoice Posted to<br/>Accounts Receivable]
    H --> I[Customer Payment Received]
    I --> J[Cash Application /<br/>Open Item Clearing]
    D --> K[Manual Review:<br/>Release, Reduce Quantity,<br/>or Require Prepayment]
    K --> B
```

### Credit Management: The Upstream Control Point

Credit management is unique among the financial topics in this chapter because it can intervene **before** MRP ever sees the demand — a sales order blocked for credit reasons does not generate a customer requirement that MRP nets against, meaning credit control directly gates whether planning-relevant demand materializes at all.

| Credit Check Element | Definition | Effect on MRP-Relevant Demand |
| --- | --- | --- |
| Credit Limit | Maximum outstanding exposure (open orders + open deliveries + open invoices) permitted for a customer | Orders exceeding the limit are blocked before reaching MRP as a firm requirement |
| Credit Exposure Calculation | Running total of a customer's open sales value across all stages of the order-to-cash cycle | Recalculated dynamically as orders, deliveries, and invoices are created or cleared |
| Risk Category | Classification of a customer's creditworthiness, often driving different check sensitivity | Determines automatic vs. manual review thresholds |
| Credit Hold / Block | A sales order or delivery flagged as blocked pending credit release | Prevents the order from being confirmed as a firm customer requirement, or prevents an already-planned order from shipping |

$$CreditExposure = OpenOrders + OpenDeliveries + OpenInvoices + OpenItemsOverdue$$



$$CreditCheckResult = \begin{cases} Pass & \text{if } CreditExposure + NewOrderValue \leq CreditLimit \\ Block & \text{otherwise} \end{cases}$$

**Key Points**

- A credit-blocked sales order does not typically appear to MRP as a firm requirement (depending on requirement type/strategy configuration), meaning MRP may either ignore it entirely or treat it as a lower-priority planning signal until credit release occurs — a distinction that must be understood clearly by planners reconciling MRP's view of demand against the sales team's view of the order book.
- Releasing a credit hold is a decision that sits with finance/credit management, not with production planning, even though the practical consequence of a delayed release is a delayed (or entirely missed) MRP-driven fulfillment cycle — making cross-functional communication between credit and planning teams operationally important during periods of credit tightening.
- Automatic credit checks are commonly configured with multiple checkpoints (order creation, delivery creation, goods issue) rather than a single check at order entry, meaning a customer's deteriorating credit position discovered after MRP has already planned and even begun producing for that order can still halt fulfillment at the delivery stage.

### Credit Management Organizational Scope

```mermaid
flowchart TD
    A[Credit Control Area] --> B[Company Code 1]
    A --> C[Company Code 2]
    A --> D[Customer Credit Master]
    D --> E[Credit Limit]
    D --> F[Risk Category]
    D --> G[Credit Representative]
```

| Element | Scope | Purpose |
| --- | --- | --- |
| Credit Control Area | Can span one or multiple company codes | The organizational unit within which credit limits and exposure are managed for a customer |
| Customer Credit Master | Maintained per customer per credit control area | Holds the credit limit, risk category, and responsible credit representative |
| Credit Representative Group | Assigns responsibility for credit decisions to specific individuals or teams | Routes credit hold review and release workflow |

**Key Points**

- A credit control area spanning multiple company codes allows a single global view of a customer's total exposure across business units — relevant for customers who place orders against multiple plants or sales organizations that might otherwise each independently and incompletely assess a fraction of the true total exposure.
- The credit representative's release decision is fundamentally a business risk judgment (extend more credit vs. delay/reduce the order), distinct from any operational planning judgment MRP performs — the two processes run in parallel but are governed by entirely different decision criteria.

### Billing and Invoice Creation

```mermaid
flowchart LR
    A[Goods Issue /<br/>Delivery Confirmed] --> B[Billing Document Created]
    B --> C[Revenue Recognized:<br/>Dr Accounts Receivable<br/>Cr Revenue]
    C --> D[Invoice Sent to Customer]
    D --> E[Open Item in AR<br/>Awaiting Payment]
```

| Billing Element | Description | Relevance to MRP-Driven Fulfillment |
| --- | --- | --- |
| Billing Document | The formal invoice generated after delivery/goods issue | Created only after MRP-driven production/procurement has resulted in a physical shipment, marking the transition from operational fulfillment to financial collection |
| Revenue Recognition Timing | Point at which revenue is recorded (typically at goods issue/delivery for standard goods sales) | Distinct from, and later than, the point at which MRP's planning objective — timely material availability — was achieved |
| Billing Plan | For milestone or periodic billing (e.g., partial shipments, service contracts) | Can decouple the timing of AR posting from the timing of any single MRP-driven delivery, spreading revenue recognition across a schedule |

**Key Points**

- The billing document is the formal handoff point from logistics execution (which MRP directly influences) to AR (which does not itself have visibility into MRP's planning parameters, only the resulting shipped quantity and agreed price).
- For configurable or make-to-order products (referenced in the PLM/variant configuration discussion), the billing document typically carries the same configuration-specific pricing determined at sales order entry, meaning AR's invoice value traces back through the same order structure that originally drove MRP's configured-BOM explosion.

### Open Item Management and Dunning

Once an invoice posts to AR, it becomes an **open item** — an unpaid, tracked receivable — until the customer's payment is received and matched against it.

```mermaid
flowchart TD
    A[Open AR Item] --> B{Payment Received<br/>by Due Date?}
    B -->|Yes| C[Cash Application:<br/>Item Cleared]
    B -->|No| D[Overdue Item]
    D --> E[Dunning Process:<br/>Escalating Reminder Levels]
    E --> F{Payment Received<br/>After Dunning?}
    F -->|Yes| C
    F -->|No| G[Escalation:<br/>Collections, Legal, or<br/>Credit Hold on Future Orders]
```

| Process | Description |
| --- | --- |
| Cash Application | Matching an incoming customer payment to the specific open invoice(s) it settles |
| Dunning | A staged, increasingly formal series of payment reminders sent to customers with overdue open items |
| Aging Analysis | Categorization of open AR items by how long they have been outstanding (e.g., current, 30/60/90+ days overdue) |
| Bad Debt Provision | An accounting estimate for receivables unlikely to be collected, based on aging and historical collection experience |

**Key Points**

- A customer accumulating significant overdue open items and escalating through dunning levels is a strong candidate for a tightened credit limit or an outright credit hold on future orders — directly feeding back into the credit management gate that determines whether that customer's future demand will ever reach MRP as a plannable requirement.
- Aging analysis of AR, while a pure finance process, is frequently reviewed alongside sales and operations data because a customer whose payment behavior is deteriorating may also be signaling broader business distress that could affect future order volume — a demand-planning-relevant insight that originates entirely from the AR function rather than any MRP or forecasting process.

### Credit Management's Feedback Loop to Demand Planning

While credit management operates independently of MRP's calculation engine, sustained patterns in credit holds and payment behavior can indirectly inform demand planning assumptions:

| Signal | Source | Potential Demand Planning Implication |
| --- | --- | --- |
| Rising frequency of credit holds for a customer | Credit Management | Future order volume from this customer may be less reliable than historical patterns suggest |
| Reduced credit limit for a key account | Credit Management | A previously large, MRP-relevant demand source may shrink, warranting a forecast adjustment |
| Improved payment history and credit limit increase | Credit Management / AR | May support extending more optimistic demand assumptions for that customer in forward planning |

**Key Points**

- This feedback loop is organizational and analytical rather than a direct system integration — there is no standard automated mechanism by which AR aging data directly adjusts MRP's forecast or safety stock parameters, but mature sales and operations planning (S&OP) processes often incorporate credit and collections signals into the broader demand review.

### Integrated Example

**Example**

A distributor's key account, historically a reliable customer, places a large order that would bring their total credit exposure to $480,000 against a credit limit of $500,000.

1. The order passes the automatic credit check and is confirmed, creating a customer requirement that MRP nets against available finished goods stock at the delivering plant, triggering a planned order for the shortfall quantity.
2. Before the goods issue/delivery step, the customer places an additional smaller order that would push total exposure to $515,000, exceeding the $500,000 limit; this second order is automatically blocked and routed to the assigned credit representative for review.
3. Investigation reveals the customer has two invoices from a prior period now 45 days overdue, already in the second dunning level; the credit representative declines to release the new order without either a partial payment or a credit limit increase backed by additional review.
4. The customer remits payment for the overdue invoices, reducing their exposure; cash application clears the open items, and the credit representative subsequently releases the blocked order, which now proceeds to MRP for planning.
5. This episode is later referenced by the sales and operations planning team when reviewing this customer's forecast reliability, noting the payment delay as a data point alongside (but separate from) the pure order-volume history normally used to set the demand forecast MRP consumes.

### Cross-Structure Integration Summary

| AR/Credit Element | Owning Process | MRP-Related Interaction |
| --- | --- | --- |
| Credit Check / Credit Hold | Sales Order Processing | Gates whether demand becomes a firm customer requirement visible to MRP at all |
| Credit Control Area | Company Code / Cross-Company | Defines the scope within which a customer's total exposure (and its blocking effect on MRP-relevant demand) is assessed |
| Billing Document | Order-to-Cash, post-delivery | Financial handoff occurring after MRP-driven fulfillment is physically complete |
| Open Item Aging / Dunning | AR Operations | Indirect feedback signal to demand planning assumptions, not a direct MRP system integration |
| Bad Debt Provision | Finance/Accounting | No direct MRP interaction — a purely financial reserve estimate |

[Inference] The specific terminology (credit control area, dunning levels, credit representative group) follows conventions common to SAP ERP/S4HANA's financial supply chain management and general order-to-cash industry practice as a widely referenced implementation pattern; other platforms (Oracle Cloud's "credit management cloud," Microsoft Dynamics 365's "credit and collections") implement functionally equivalent controls under different terminology, while the underlying principle that credit risk assessment can gate demand before it becomes plannable is a standard architectural characteristic across ERP systems.

### Next Steps

- **Related Topics**:
  - Credit Control Area Design and Multi-Company Credit Exposure
  - Dunning Procedure Configuration and Collections Workflow
  - Revenue Recognition Timing and Billing Plans for Configured Products
  - Sales and Operations Planning (S&OP) Integration of Financial Risk Signals
  - Available-to-Promise (ATP) Interaction with Credit-Blocked Orders
  - Bad Debt Provisioning and Aging Analysis Methodologies