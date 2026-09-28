## Multi Company, Multi Currency, and Multi Language Setup


### Overview

Multi-company, multi-currency, and multi-language configuration extends the enterprise structure to support global operations spanning multiple legal jurisdictions, transaction currencies, and user languages within a single ERP instance. This is not a separate module but a set of cross-cutting configuration dimensions layered onto the company code, controlling area, and plant structures already established. For MRP specifically, these dimensions introduce currency conversion considerations in cost-relevant planning parameters, cross-company intercompany stock transfer complexity, and master data translation requirements — none of which alter MRP's core netting logic but all of which affect the accuracy and usability of its output in a global deployment.

### Multi-Company Architecture

```mermaid
flowchart TD
    A[Global Enterprise / Client] --> B[Company Code 1000 - US<br/>Currency: USD]
    A --> C[Company Code 2000 - Germany<br/>Currency: EUR]
    A --> D[Company Code 3000 - Japan<br/>Currency: JPY]
    B --> E[Plant 1010]
    C --> F[Plant 2010]
    D --> G[Plant 3010]
    E -.->|Intercompany<br/>Stock Transfer| F
    F -.->|Intercompany<br/>Stock Transfer| G
```

#### Intercompany Structures for Cross-Border MRP

When MRP-driven supply relationships span company codes (e.g., a US plant sourcing a component from a German plant within the same corporate group), the transaction is not a simple internal stock movement — it is modeled as an **intercompany sale**, since each company code must independently record the transaction for statutory and tax purposes.

| Element | Purpose | MRP Relevance |
| --- | --- | --- |
| Intercompany Stock Transport Order | A purchase order in the receiving company code matched to a sales order/outbound delivery in the supplying company code | MRP in the receiving plant treats this as a scheduled receipt; MRP in the supplying plant treats the linked sales order as a customer requirement |
| Intercompany Pricing Condition | Transfer price used for intercompany billing, often distinct from external sales pricing | Does not affect MRP quantity netting but drives inventory valuation in the receiving company code |
| Transfer Pricing / Cost-Plus Markup | Regulatory/tax-driven pricing method for intercompany transactions | May cause the receiving plant's standard cost to differ from the supplying plant's cost, a common source of confusion when comparing MRP-driven cost variances across the group |

```mermaid
flowchart LR
    A[Plant 2010 - Germany:<br/>MRP identifies excess capacity] --> B[Intercompany Sales Order]
    B --> C[Outbound Delivery - Germany]
    C --> D[Goods Issue - Germany,<br/>Customer Requirement Consumed]
    D --> E[In-Transit Stock]
    E --> F[Goods Receipt - Plant 1010 US]
    F --> G[MRP - US: Scheduled Receipt<br/>Satisfies Net Requirement]
```

**Key Points**

- Each company code involved in an intercompany stock transfer runs its own independent MRP; there is no single "global" MRP run spanning company codes — coordination is achieved through the intercompany order chain, not shared planning logic.
- Lead time for an intercompany transfer (production/procurement lead time at the source plus transit and customs clearance time) must be maintained accurately in the special procurement key, or MRP at the receiving plant will systematically miscalculate the material availability date.
- Cross-border intercompany transfers introduce additional lead time volatility (customs, freight consolidation) that is often underestimated in static lead time master data, a common cause of expedite/premium-freight cycles in global supply chains.

### Multi-Currency Configuration

#### Currency Types in the Enterprise Structure

| Currency Type | Definition | Where Maintained |
| --- | --- | --- |
| Company Code (Local) Currency | The statutory reporting currency for a given legal entity | Company code configuration |
| Controlling Area (Object) Currency | The currency used for internal cost accounting; can match a lead company code's currency or be independently set | Controlling area configuration |
| Group Currency | A single currency used for consolidated group reporting across all company codes | Client-level configuration |
| Transaction Currency | The currency in which an individual document (PO, sales order, invoice) is posted | Document-level, converted to local currency at posting |

$$Value_{local} = Value_{transaction} \times ExchangeRate_{transaction \to local}$$

For a cross-company code controlling area spanning multiple currencies, cost objects (production orders, cost centers) typically carry values simultaneously in transaction currency, company code (local) currency, and controlling area (object) currency, requiring the exchange rate type and rate date to be consistently configured to avoid reporting distortions.

#### Currency's Interaction with MRP-Adjacent Data

MRP's own netting calculation (gross requirement minus stock minus scheduled receipts) is a **quantity-based** calculation and is currency-agnostic. However, several MRP-adjacent parameters and downstream processes are currency-sensitive:

| Parameter/Process | Currency Sensitivity |
| --- | --- |
| Standard Cost Estimate | Maintained in company code currency; used for inventory valuation of MRP-driven production output |
| Purchase Price / Info Record Price | Maintained per vendor, often in the vendor's currency; converted at goods receipt/invoice posting using the exchange rate valid on the posting date |
| Purchase Requisition Value | Estimated value shown on MRP-generated requisitions, calculated using the info record price and current exchange rate — informational, not a factor in the requisition's timing or quantity |
| Intercompany Transfer Price | Set per transfer pricing agreement, may itself be currency-converted from a group-standard pricing currency |

**Key Points**

- Exchange rate volatility does not change *when* or *how much* MRP plans to procure or produce (a purely quantity-driven decision), but it does affect the financial valuation of that plan when reported in a consolidated currency.
- Exchange rate type and rate date configuration (e.g., using a monthly average rate for costing vs. a daily spot rate for invoice posting) should be applied consistently across company codes sharing an MRP-driven supply chain to avoid artificial cost variances that reflect currency timing rather than genuine operational variance.
- For vendors invoicing in a foreign currency, a purchasing organization's info record price should be reviewed periodically; stale foreign-currency pricing combined with a shifted exchange rate can distort the estimated value MRP-generated requisitions display, even though the underlying planned quantity remains correct.

### Multi-Language Configuration

Multi-language support in ERP operates at two distinct levels: **user interface language** (the language in which menus, field labels, and system messages display to an individual user) and **master data translation** (language-dependent text fields on master records, such as material descriptions or long text).

```mermaid
flowchart TD
    A[Material Master:<br/>Language-Independent Fields] --> B[MRP Type, Lot Size,<br/>Safety Stock, Valuation Class]
    C[Material Master:<br/>Language-Dependent Fields] --> D[Material Description]
    C --> E[Long Text / Notes]
    C --> F[Sales Text]
    B --> G[MRP Run:<br/>Uses Language-Independent Fields Only]
    D & E & F -.->|Displayed per<br/>user's logon language| H[User Interface]
```

#### Master Data Translation and MRP

- All fields that MRP's netting and scheduling algorithm actually consumes (MRP type, lot size, safety stock, planned delivery time, BOM component quantities, routing operation times) are **language-independent** — stored as numeric or coded values, not free text.
- **Language-dependent fields** (material short/long descriptions, purchase order text, notification long text) are maintained per language and displayed based on the requesting user's logon language, but have no bearing on MRP's calculation.
- A material created without a translation into a given user's logon language typically displays a fallback (often the original creation language or the material number itself) rather than blocking any MRP-related transaction.

**Key Points**

- Multi-language configuration is a usability and compliance concern (e.g., some jurisdictions require purchase orders or shipping documents in the local language) rather than a factor in MRP's planning accuracy.
- The primary MRP-related risk from multi-language environments is not calculation error but **user comprehension error** — a planner unfamiliar with a material's description in an untranslated language may misinterpret an MRP exception message or make an incorrect manual planning decision.
- Standard text modules and long text used in output forms (purchase orders, order confirmations) require translation maintenance as part of a global rollout, though this is a print/output-layer concern separate from the underlying planning engine.

### Combined Multi-Company, Multi-Currency, Multi-Language Example

**Example**

A global electronics group operates Company Code 1000 (US, USD, English), Company Code 2000 (Germany, EUR, German), and Company Code 3000 (Japan, JPY, Japanese), all under a single cross-company Controlling Area 1000 (object currency: USD) and sharing one operating chart of accounts.

1. Plant 3010 (Japan) identifies, via its local MRP run, a component shortage that can be sourced from Plant 2010 (Germany) via an existing intercompany agreement.
2. An intercompany stock transport order is created: a purchase order in JPY at Plant 3010, matched to an intercompany sales order in EUR at Plant 2010.
3. The transfer price is set per the group's transfer pricing policy (cost-plus 8%), converted from EUR to JPY using the exchange rate type designated for intercompany transactions.
4. Lead time for the transfer (Germany production completion + sea freight + customs clearance in Japan) is maintained in the special procurement key at Plant 3010, ensuring MRP's scheduled receipt date reflects realistic cross-border logistics rather than a domestic-transfer assumption.
5. The Japanese production planner, working in a Japanese-language logon, sees the material description and any long text in Japanese (where translated), while the underlying MRP type, safety stock, and lot-sizing parameters — identical in structure to those used at the German or US plants — drive the actual planning calculation unaffected by language.
6. At month-end, Controlling Area 1000 consolidates production order costs from all three plants into its object currency (USD) for group-level cost center and profit center reporting, applying the configured exchange rate type consistently across all three currency conversions.

### Cross-Structure Integration Summary

| Dimension | Configuration Level | MRP Interaction |
| --- | --- | --- |
| Multi-Company | Company Code, Controlling Area | Indirect — each company code's plants run independent MRP; intercompany orders bridge cross-company supply |
| Multi-Currency | Company Code, Controlling Area, Vendor/Info Record | No effect on MRP quantity netting; affects valuation, costing, and requisition value display |
| Multi-Language | Client-wide (user), Material Master (data) | No effect on MRP calculation; affects planner usability and output document compliance |

[Inference] The specific mechanisms described (intercompany stock transport orders, controlling area object currency, language-dependent vs. language-independent material master fields) follow SAP ERP/S4HANA global enterprise structure conventions as a widely referenced implementation pattern; other platforms (Oracle Cloud SCM's intercompany transfer pricing, Microsoft Dynamics 365's "legal entity" currency configuration) implement analogous capabilities under different terminology, while the underlying principle that MRP's quantity-based netting logic remains currency- and language-agnostic is a general architectural characteristic of ERP planning engines.

### Next Steps

- **Related Topics**:
  - Intercompany Stock Transport Orders and Special Procurement Keys
  - Transfer Pricing and Intercompany Billing Configuration
  - Exchange Rate Types and Currency Translation in Costing
  - Global Template Rollout Strategies for Multi-Country ERP
  - Material Master Language-Dependent Fields and Translation Maintenance
  - Cross-Company Code Controlling Area Design Considerations