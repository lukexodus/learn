## Intercompany Sales and Third Party Drop Shipment


### Overview

Intercompany Sales and Third Party Drop Shipment are Order-to-Cash variants where the entity taking the customer's order is not the same entity that physically fulfills it. Intercompany sales involve two or more legal entities within the same corporate group in the fulfillment chain, while drop shipment (whether intercompany or with an external vendor) involves goods shipping directly from a third party to the end customer, bypassing the selling entity's own warehouse entirely.

### Key Points

- **Intercompany sales** occur when the selling entity (customer-facing) and the delivering entity (physical fulfillment) are different legal entities within the same corporate group, requiring parallel customer-facing and intercompany-facing transaction documents.
- **Drop shipment** is a fulfillment method where goods ship directly from a supplier or another group entity to the end customer, never physically passing through the selling entity's own warehouse — the selling entity's role is purely transactional/financial for that leg of the flow.
- Intercompany drop shipment combines both patterns: the customer orders from Entity A, Entity A places a corresponding intercompany order with Entity B (a different legal entity in the same group), and Entity B ships directly to the end customer while still generating separate documentation for both the external customer sale and the internal intercompany sale.
- **Transfer pricing** governs the price at which goods move between related legal entities in an intercompany transaction, subject to tax and regulatory compliance requirements distinct from standard external customer pricing.
- Proper document flow design ensures the external customer never sees intercompany pricing or the fulfilling entity's identity, while both entities still generate legally and fiscally compliant transaction records for their respective jurisdictions.

### Intercompany Sales Process Flow

```mermaid
flowchart TD
    A[Customer Places Order with Selling Entity A] --> B[Sales Order Created in Entity A]
    B --> C{Fulfillment Source}
    C -->|Entity A's Own Stock| D[Standard Fulfillment - No Intercompany Needed]
    C -->|Entity B Has Stock/Capability| E[Intercompany Order Auto-Generated to Entity B]
    E --> F[Entity B Creates Intercompany Sales Order]
    F --> G[Entity B Picks, Packs, Ships from Its Location]
    G --> H[Goods Delivered to End Customer]
    H --> I[Entity B Posts Intercompany Goods Issue]
    I --> J[Entity B Bills Entity A at Transfer Price]
    J --> K[Entity A Receives Intercompany Invoice - Books as Intercompany Payable/COGS]
    B --> L[Entity A Bills End Customer at External List Price]
    L --> M[Entity A Books Revenue and Customer Receivable]
    K --> N[Intercompany Reconciliation and Elimination at Consolidation]
    M --> N
```

### Intercompany Sales Accounting Entries

**Entity B (fulfilling entity) — intercompany sale at transfer price:**



```
Dr. Intercompany Accounts Receivable (from Entity A)   $TP
    Cr. Intercompany Revenue                                $TP
Dr. Intercompany Cost of Goods Sold                     $C
    Cr. Inventory                                           $C
```

**Entity A (selling entity) — external sale at list/retail price:**



```
Dr. Accounts Receivable (from End Customer)   $LP
    Cr. Revenue                                    $LP
Dr. Cost of Goods Sold (Intercompany Purchase)  $TP
    Cr. Intercompany Accounts Payable (to Entity B)  $TP
```

Where $TP$ = transfer price and $LP$ = external list price, with $LP > TP$ representing Entity A's margin on the transaction.

**At consolidation**, intercompany revenue/COGS/receivable/payable balances between Entity A and Entity B must be eliminated so the consolidated group financials reflect only the single external sale to the end customer at the external price, with the group's true COGS being Entity B's original cost ($C$), not the intermediate transfer price.

### Drop Shipment Process Flow (Third-Party Vendor)

```mermaid
flowchart TD
    A[Customer Places Order with Selling Company] --> B[Sales Order Created]
    B --> C[Corresponding Purchase Order Auto-Generated to Drop-Ship Vendor]
    C --> D[Vendor Receives PO with End-Customer Ship-To Address]
    D --> E[Vendor Ships Directly to End Customer]
    E --> F[Vendor Sends Ship Confirmation / ASN to Selling Company]
    F --> G[Selling Company Posts Statistical Goods Receipt - No Physical Inventory Movement]
    G --> H[Selling Company Creates Billing Document to End Customer]
    D --> I[Vendor Invoices Selling Company for Drop-Shipped Goods]
    I --> J[Selling Company Processes Vendor Invoice via Standard AP/Three-Way Match]
    H --> K[Customer Receives Goods and Invoice Separately - Never Sees Vendor Identity]
```

### Drop Shipment Mechanics

- **Statistical/notional goods receipt**: since goods never physically arrive at the selling company's warehouse, most ERP systems use a special goods receipt type that updates the transaction status (enabling billing) without creating an actual physical inventory increase.
- **Purchase order and sales order linkage**: the drop-ship sales order and the corresponding purchase order to the vendor are linked so that vendor ship confirmation automatically updates the sales order's delivery status, since there's no independent warehouse pick/pack step to trigger it otherwise.
- **Vendor invoice matching**: despite no physical receipt occurring at the selling company, the vendor's invoice for the drop-shipped goods still typically flows through standard three-way match logic (PO, statistical/notional GR, invoice) rather than bypassing procurement controls entirely.
- **Packing slip/branding control**: a common commercial requirement is a "blind" drop shipment, where the packing slip and any shipment documentation show the selling company's branding rather than the actual fulfilling vendor's identity, preserving the customer relationship appearance.

### Comparison: Standard Fulfillment vs. Intercompany vs. Drop Shipment

| Attribute | Standard Fulfillment | Intercompany Sale | Third-Party Drop Shipment |
| --- | --- | --- | --- |
| Physical inventory movement at selling entity | Yes | No (fulfilled by related entity) | No (fulfilled by external vendor) |
| Number of financial documents generated | 1 sales-side document set | 2 document sets (external + intercompany) | 2 document sets (external sale + vendor purchase) |
| Requires transfer pricing | No | Yes | No (standard vendor cost, not transfer price) |
| Consolidation elimination required | No | Yes | No |
| Typical trigger for billing | Own goods issue | Intercompany goods issue (Entity B) | Vendor ship confirmation / statistical GR |

### Example — Intercompany Drop Shipment (Combined Scenario)

A US-based selling entity (Entity A) receives a customer order for equipment that only the group's manufacturing subsidiary in Germany (Entity B) has in stock. Rather than Entity B shipping to Entity A's US warehouse for re-shipment to the customer, the group uses an intercompany drop-ship configuration: Entity B ships directly from Germany to the US customer's location.

**Document flow:**

- Entity A creates a standard sales order for the US customer at the external list price of $50,000.
- The system automatically generates a corresponding intercompany purchase order from Entity A to Entity B.
- Entity B creates an intercompany sales order and ships the equipment directly to the customer's US address (not to Entity A's warehouse), at the agreed transfer price of $38,000.
- Entity B posts goods issue upon shipment and bills Entity A the $38,000 intercompany invoice.
- Entity A posts a statistical goods receipt (no physical inventory increase, since the goods never touched Entity A's location) and bills the end customer $50,000.

**Financial result:**

- Entity B recognizes $38,000 intercompany revenue and its own manufacturing cost as COGS.
- Entity A recognizes $50,000 external revenue and $38,000 intercompany COGS, yielding a $12,000 gross margin at the Entity A level.
- At consolidation, the $38,000 intercompany revenue/COGS and the corresponding intercompany receivable/payable are eliminated, leaving the consolidated group financials showing $50,000 external revenue against Entity B's true manufacturing cost — the single economically real transaction with the end customer.

This structure also carries **cross-border considerations**: since Entity B (Germany) is shipping directly to a US customer, this may trigger specific customs, VAT/import duty, and transfer pricing documentation requirements that a purely domestic intercompany or drop-ship scenario would not. [Note: specific cross-border tax and customs treatment is jurisdiction- and transaction-specific, and generally requires review by qualified tax/trade compliance professionals rather than being resolved by ERP configuration alone.]

### Transfer Pricing Considerations

- **Arm's length principle**: most tax jurisdictions require intercompany transfer prices to approximate what unrelated parties would charge in a comparable transaction, to prevent profit-shifting between jurisdictions with different tax rates.
- **Transfer pricing methods** commonly referenced in tax compliance (e.g., cost-plus, resale price, comparable uncontrolled price) determine how the transfer price itself is set, though the specific method and required documentation depend on applicable tax regulations in the relevant jurisdictions. [Unverified: specific transfer pricing regulatory requirements vary significantly by country and are subject to ongoing regulatory change, so this should be treated as a general conceptual overview rather than current compliance guidance.]
- **Transfer price maintenance in the ERP**: typically stored as a distinct condition/price type from external customer pricing, often reviewed and updated periodically (e.g., annually) in coordination with the tax/finance function rather than being freely adjustable by sales operations.

### Common Implementation Challenges

- **Duplicate/phantom inventory risk**: if statistical goods receipt logic isn't configured correctly in a drop-ship scenario, some implementations risk incorrectly incrementing actual inventory records for goods that were never physically received, distorting inventory accuracy.
- **Billing timing mismatches**: if the vendor's or intercompany partner's ship confirmation is delayed or never received, the selling entity's ability to bill the end customer can be blocked indefinitely, since standard configuration ties billing relevance to that confirmation event.
- **Currency and intercompany elimination complexity**: multi-currency intercompany transactions add FX translation complexity to the consolidation elimination process, particularly when the transfer price currency differs from either entity's functional currency.
- **Customer-facing document leakage**: a failure in "blind" drop-ship configuration (e.g., a vendor's packing slip or branding inadvertently included in the shipment) can expose the underlying fulfillment arrangement to the end customer, potentially creating commercial or contractual complications.
- **Statutory/tax reporting duplication**: without correct intercompany elimination, consolidated financial statements risk overstating both revenue and costs by counting the same underlying economic transaction multiple times across entities.

### System Implementation Notes

- **SAP SD/MM (Intercompany)**: Intercompany sales use dedicated intercompany billing document types, with automatic account determination posting the intercompany payable/receivable; drop shipment is configured via third-party item categories that trigger automatic purchase requisition creation from the sales order.
- **Oracle Fusion**: Intercompany transactions are managed through Oracle's Intercompany module, generating balanced intercompany invoices; drop-ship order flows are configured within Order Management with linked purchasing documents to the drop-ship vendor.
- **Microsoft Dynamics 365**: Intercompany trade agreements and direct delivery (drop-ship) order types support similar linked sales-order-to-purchase-order flows, with automated intercompany invoice matching.
- **Consolidation/EPM platforms** (e.g., SAP Group Reporting, Oracle FCCS, OneStream): Handle the intercompany elimination logic at the group financial reporting layer, reconciling intercompany balances across entities before producing consolidated statements — a function generally separate from the transactional ERP itself. [Inference: whether elimination is handled within the core ERP or a dedicated consolidation platform depends on the specific corporate group's system architecture and reporting complexity.]

### Conclusion

Intercompany Sales and Third Party Drop Shipment enable a business to fulfill customer orders from wherever inventory or capability actually exists — whether at a related legal entity or an external vendor — without requiring goods to physically flow through the selling entity's own warehouse. Both patterns require careful document flow design to keep customer-facing and internal/vendor-facing transactions properly separated, correct transfer pricing or vendor cost treatment, and, for intercompany scenarios specifically, disciplined consolidation elimination to ensure group financial statements reflect the true, single economic transaction with the end customer rather than double-counting value created at each internal step.

### Related Topics

- Transfer Pricing Methods and Arm's Length Compliance
- Intercompany Elimination in Financial Consolidation
- Third-Party Item Categories and Automatic Purchase Requisition Generation
- Statistical Goods Receipt and Notional Inventory Postings
- Cross-Border VAT, Customs, and Import Duty Considerations
- Blind Shipment and Packing Slip Branding Control
- Multi-Entity ERP Architecture and Intercompany Document Flow
- Consolidation/EPM Platform Integration (Group Reporting, FCCS, OneStream)