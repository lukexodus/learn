## Billing and Invoicing


### Overview

Billing and Invoicing is the process step that converts a completed delivery (or, in some scenarios, a completed service or milestone) into a formal financial document requesting payment from the customer. It is the point where the Order-to-Cash cycle transitions from a logistics/fulfillment focus to a financial/receivables focus, generating both the customer-facing invoice and the corresponding revenue recognition entries in the general ledger.

### Key Points

- The **billing document** (invoice) is created with reference to one or more source documents — typically a delivery (for goods) or a sales order/contract milestone (for services) — inheriting quantities and pricing rather than requiring re-entry.
- **Billing relevance** is configured at the item/document category level: some items are billed on delivery (standard goods), others on order creation (e.g., down payments), and others on a periodic or milestone basis (services, subscriptions, project billing).
- **Invoice consolidation/split logic** determines whether multiple deliveries for the same customer combine into a single invoice or remain separate, driven by rules such as differing payment terms, currencies, or billing addresses that force a split even when consolidation is generally preferred.
- Billing triggers the core revenue recognition accounting entry (debit Accounts Receivable, credit Revenue) and, for goods already shipped, this typically occurs after — not before — the COGS/inventory reduction already posted at goods issue.
- **Billing plans** (periodic billing, milestone billing) decouple the timing of invoice creation from a single fulfillment event, used heavily in subscription, project-based, and long-term contract billing scenarios.

### Billing Process Flow

```mermaid
flowchart TD
    A[Source Document Billing-Relevant] --> B{Trigger Type}
    B -->|Delivery Goods Issue Posted| C[Delivery-Based Billing]
    B -->|Order Creation - Down Payment| D[Order-Based Billing]
    B -->|Billing Plan Date Reached| E[Periodic/Milestone Billing]
    C --> F[Billing Due List Generated]
    D --> F
    E --> F
    F --> G{Consolidation Rules Check}
    G -->|Same Customer, Terms, Currency| H[Multiple Deliveries Combined into One Invoice]
    G -->|Differing Terms/Currency/Address| I[Separate Invoices Created]
    H --> J[Pricing Re-Determined or Copied from Source]
    I --> J
    J --> K[Tax Calculation Applied]
    K --> L[Invoice Document Created]
    L --> M[Accounting Document Posted]
    M --> N[Dr. Accounts Receivable]
    M --> O[Cr. Revenue]
    N --> P[Invoice Output Generated]
    O --> P
    P --> Q[Print / Email / EDI / E-Invoicing Portal Transmission]
    Q --> R[Invoice Sent to Customer]
    R --> S[Open Item Posted to Customer AR Sub-Ledger]
    S --> T[Awaiting Payment / Cash Application]
```

### Billing Document Types by Trigger

| Billing Type | Trigger Event | Common Use Case |
| --- | --- | --- |
| Delivery-related billing | Goods issue posted against a delivery | Standard product sales |
| Order-related billing | Sales order or contract created/confirmed | Services with no physical delivery, down payments |
| Periodic billing | Recurring date defined in a billing plan | Subscriptions, rentals, maintenance contracts |
| Milestone billing | Project milestone completion confirmed | Construction, engineering, long-term project contracts |
| Pro-forma invoice | Manually or automatically generated before actual billing-relevant event | Customs/export documentation, advance payment requests (non-accounting-relevant) |
| Credit/debit memo | Linked to a credit or debit memo request | Returns, price corrections, additional charges |

### Accounting Entry at Invoice Creation

**Standard sale (goods already shipped, COGS previously posted at goods issue):**



```
Dr. Accounts Receivable            $X
    Cr. Revenue                        $X
    Cr. Tax Payable (if tax collected)  $Tax
```

Because COGS and inventory reduction were already recognized at the earlier goods issue step, the billing document's accounting impact is purely the revenue-side recognition plus the receivable — the two events (goods issue and billing) together completing the full economic picture of the sale.

### Invoice Consolidation and Split Logic

Consolidation rules typically evaluate multiple header-level fields for compatibility before combining deliveries into one invoice:

$$\text{Consolidation Eligible} = (\text{Same Payer}) \land (\text{Same Currency}) \land (\text{Same Payment Terms}) \land (\text{Same Billing Date}) \land (\text{Same Tax Jurisdiction})$$

If any of these header-level attributes differ across deliveries destined for the same customer, most systems will force a split into separate invoices even if the sales rep or customer would prefer a single consolidated bill — since combining incompatible header attributes onto one document would create ambiguity in how the invoice should be paid or taxed.

### Example

A customer receives three separate deliveries in the same week: a standard product shipment (Net 30 terms, USD), a rush order shipment (also Net 30, USD, but shipped from a different plant), and a services engagement milestone (Net 45 terms, USD). The billing due list picks up all three as billing-relevant.

- The two product shipments share identical payment terms, currency, and payer — they consolidate into a single invoice covering both deliveries.
- The services milestone, despite being for the same customer, carries different payment terms (Net 45 vs. Net 30) and originates from an order-related billing trigger rather than a delivery — this generates a separate invoice.

Result: two invoices are generated instead of one, not due to a system limitation but because the consolidation rule correctly identified that combining a Net 30 product invoice with a Net 45 services invoice onto a single document would create conflicting due-date expectations on one piece of paper.

### Periodic and Milestone Billing Plans

**Periodic Billing Plan**

- Used for subscriptions, equipment rentals, or maintenance contracts where a fixed amount bills on a recurring schedule (e.g., monthly) over the life of a contract, independent of any discrete delivery event.
- The billing plan stores the recurring dates and amounts; the system automatically generates an invoice at each scheduled date without requiring a new sales order or delivery per billing cycle.

**Milestone Billing Plan**

- Used for long-duration project contracts where billing is tied to the completion of defined project stages (e.g., 30% on contract signing, 40% on material delivery, 30% on final acceptance) rather than a calendar schedule.
- Requires a manual or system-triggered milestone confirmation step before the corresponding billing plan line becomes due, tying billing directly to demonstrated project progress rather than time alone.

$$\text{Milestone Invoice Amount} = \text{Total Contract Value} \times \text{Milestone Percentage}$$

### Pro-Forma Invoices

- A **pro-forma invoice** resembles a standard invoice in format and content but is not accounting-relevant — it does not post to Accounts Receivable or Revenue, and does not represent a legally binding payment demand.
- Common uses include providing a customs-required document for international shipments before actual billing occurs, or providing a customer with an advance estimate for pre-payment purposes before the final, accounting-relevant invoice is generated.

### Tax Determination at Billing

- Tax calculation at billing typically re-validates or re-determines tax based on the ship-to/ship-from jurisdiction, product tax classification, and customer tax-exemption status, since tax rules (especially in jurisdictions with frequent rate changes) can shift between order entry and actual billing date.
- **Tax exemption certificate validation**: business customers claiming tax-exempt status typically require a valid, non-expired exemption certificate on file in the customer master; billing systems commonly block automatic tax exemption application if the certificate has lapsed, requiring manual review.
- Multi-jurisdictional businesses often integrate a dedicated tax engine (e.g., Vertex, Avalara) rather than relying solely on native ERP tax tables, particularly where tax rules span many states, provinces, or countries with frequent regulatory changes.

### Invoice Output and Transmission

| Output Method | Description |
| --- | --- |
| Print/Mail | Traditional paper invoice, decreasingly common as a sole channel |
| Email/PDF | Common for small-to-mid-size B2B customers |
| EDI (810 Invoice) | Structured electronic transmission directly into the customer's AP system, common with large retail/enterprise trading partners |
| E-Invoicing Portal/Clearance | Government-mandated structured invoice submission for tax compliance in jurisdictions with e-invoicing requirements |
| Customer Self-Service Portal | Customer retrieves invoices directly from a buyer- or seller-hosted portal rather than receiving a pushed transmission |

### Common Exceptions and Corrections

- **Invoice cancellation**: a fully posted invoice found to be materially incorrect is typically not edited directly but reversed via a cancellation document, followed by a fresh, corrected invoice — preserving the audit trail of both the error and its correction.
- **Credit memo requests**: used to reduce a previously billed amount (e.g., for a partial return or price dispute), requiring its own approval workflow before the actual credit memo document is created and posted.
- **Debit memo requests**: the inverse — used to bill an additional amount not captured in the original invoice (e.g., an under-billed freight charge discovered after the fact).
- **Duplicate billing prevention**: system controls (billing status flags on the source delivery/order) prevent the same delivery from being billed twice, a critical control given the direct revenue and customer-trust impact of duplicate invoicing.
- **Unbilled/blocked billing due list items**: deliveries or milestones that fail to bill automatically due to missing pricing conditions, incomplete customer master tax data, or billing blocks manually applied pending dispute resolution — these accumulate in a billing due list exception queue requiring periodic review.

### System Implementation Notes

- **SAP SD**: Billing documents are created via `VF01` (individually) or `VF04` (mass billing run against the due list), with billing plans configured at the sales document item level for periodic/milestone scenarios.
- **Oracle Fusion**: Billing is managed through Receivables' AutoInvoice process, which imports transaction data from Order Management (and other source systems) to generate invoices, with contract billing schedules supporting milestone/periodic scenarios.
- **Microsoft Dynamics 365**: Sales order and project invoicing are handled through dedicated invoice proposal and posting processes, with project-based milestone billing supported through the Project Operations module.
- **Subscription/recurring billing platforms** (e.g., Zuora, Chargebee): Often deployed alongside or instead of native ERP billing for subscription-heavy businesses requiring more sophisticated proration, usage-based billing, and plan-change handling than standard ERP billing plans typically support natively. [Inference: this comparative positioning reflects common industry practice for subscription-heavy business models rather than a universal requirement for all such businesses.]

### Conclusion

Billing and Invoicing formally converts fulfilled commitments into financial claims against the customer, applying the correct consolidation logic, tax treatment, and timing (delivery-based, order-based, periodic, or milestone) to ensure revenue is recognized accurately and invoices reflect a coherent, payable document from the customer's perspective. Because this step directly drives both revenue recognition and the receivable that Collections will later need to pursue, disciplined billing-relevance configuration and exception monitoring are essential to keeping the downstream cash application and collections process manageable.

### Related Topics

- Revenue Recognition Standards and Their Impact on Billing Timing (ASC 606/IFRS 15)
- Credit and Debit Memo Processing
- E-Invoicing Government Mandates and Clearance Models
- Subscription and Usage-Based Billing Platforms
- Tax Engine Integration (Vertex, Avalara)
- EDI 810 Invoice Transactions
- Milestone and Periodic Billing Plan Configuration
- Accounts Receivable Sub-Ledger and Open Item Management