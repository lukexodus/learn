## Intercompany Processes and Eliminations


### Overview

Intercompany processes govern transactions between legal entities (company codes) within the same corporate group, while eliminations are the consolidation-layer adjustments required to remove the financial effects of those internal transactions from group-level statutory reporting. This topic builds directly on the multi-company and intercompany stock transport concepts introduced previously, focusing now on the full transactional lifecycle — order creation, billing, settlement — and the downstream consolidation mechanics that ensure a group's external financial statements are not inflated by internal buying and selling. For MRP, intercompany processes are the mechanism by which cross-plant, cross-company-code supply relationships are executed; eliminations are a pure finance-consolidation concern with no direct MRP interaction, but understanding them is necessary to correctly interpret plant-level cost and margin data that MRP-adjacent reporting surfaces.

### The Intercompany Transaction Lifecycle

```mermaid
flowchart TD
    A[MRP: Plant B identifies<br/>shortage, sourced from Plant A] --> B[Intercompany Purchase Order<br/>Company Code 2 / Plant B]
    B --> C[Intercompany Sales Order<br/>Company Code 1 / Plant A]
    C --> D[Outbound Delivery - Plant A]
    D --> E[Goods Issue:<br/>Reduces Plant A Stock,<br/>Creates In-Transit Stock]
    E --> F[Intercompany Billing Document<br/>Company Code 1 revenue]
    F --> G[Goods Receipt - Plant B:<br/>Increases Plant B Stock]
    G --> H[Intercompany Invoice Verification<br/>Company Code 2 expense/inventory]
    H --> I[Both Company Codes:<br/>Independent Statutory Postings]
```

#### Core Documents in the Chain

| Document | Company Code Context | Financial Effect |
| --- | --- | --- |
| Intercompany Purchase Order | Receiving company code (Plant B) | Creates a scheduled receipt visible to MRP at the receiving plant |
| Intercompany Sales Order | Supplying company code (Plant A) | Creates a customer requirement visible to MRP at the supplying plant |
| Outbound Delivery + Goods Issue | Supplying company code | Reduces supplying plant's stock; posts cost of goods sold (intercompany) |
| Intercompany Billing Document | Supplying company code | Recognizes intercompany revenue at the agreed transfer price |
| Goods Receipt | Receiving company code | Increases receiving plant's stock at the transfer price (its acquisition cost) |
| Intercompany Invoice Verification | Receiving company code | Posts the corresponding intercompany payable/expense |

**Key Points**

- The intercompany sales order and intercompany purchase order are two independently created but linked documents — there is no single "master" transaction; each company code's own MRP and financial processes operate on its half of the pair.
- The supplying plant's MRP sees the intercompany sales order exactly as it would see any external customer order (a customer requirement consuming available stock), meaning intercompany demand competes with external customer demand for the same production capacity and materials unless explicitly prioritized.
- The transfer price recognized in the intercompany billing document becomes the receiving company code's inventory acquisition cost, which then feeds that plant's own standard cost calculations and, ultimately, its own MRP-adjacent costing and margin reporting.

### Transfer Pricing Methods

The transfer price is the value at which goods move between company codes and is typically governed by tax/regulatory transfer pricing rules (e.g., OECD arm's-length principle) rather than by operational MRP considerations.

| Method | Basis | Characteristic |
| --- | --- | --- |
| Cost-Plus | Supplying plant's standard cost plus a fixed markup percentage | Simple, commonly used for manufacturing-to-manufacturing transfers |
| Resale Price | Final resale price to external customer, minus a standard margin | Common for distribution/sales entities purchasing finished goods intercompany |
| Comparable Uncontrolled Price (CUP) | Market price for equivalent goods/services between unrelated parties | Used when a reliable external market comparison exists |
| Negotiated/Market-Based | Internally agreed price approximating market conditions | Common in decentralized profit-center-driven organizations |

$$TransferPrice = StandardCost_{supplying\;plant} \times (1 + MarkupRate)$$

**Key Points**

- The transfer pricing method chosen has no bearing on MRP's quantity-based netting logic at either plant, but it directly determines the receiving plant's inventory valuation and, consequently, any cost variance reporting derived from MRP-driven production at that plant.
- A markup embedded in the transfer price means the receiving plant's standard cost for a transferred component will structurally exceed the supplying plant's cost for the same item — a discrepancy that is expected and must be understood by anyone comparing unit costs across plants in a global cost report.
- Transfer pricing documentation requirements (increasingly stringent under global tax authority scrutiny) are a compliance obligation layered on top of the operational intercompany process, generally managed by tax/finance functions independent of supply chain planning.

### Elimination Mechanics in Consolidation

When a corporate group consolidates its company codes into a single external financial statement, intercompany transactions must be **eliminated** — the internal "sale" and "purchase" did not create any real revenue or cost from the group's external perspective, and reporting both sides without elimination would double-count activity and inflate consolidated revenue and inventory value.

```mermaid
flowchart LR
    A[Company Code 1:<br/>Intercompany Revenue +100] --> C[Consolidation Layer]
    B[Company Code 2:<br/>Intercompany COGS/Inventory +100] --> C
    C --> D[Elimination Entry:<br/>Revenue -100, COGS/Inventory -100]
    D --> E[Consolidated Group Statement:<br/>Net Effect = 0<br/>Only Unrealized Margin in Inventory Remains]
```

#### Types of Eliminations

| Elimination Type | What It Removes | Complexity Driver |
| --- | --- | --- |
| Intercompany Revenue/Expense Elimination | Matches and offsets intercompany sales revenue against the corresponding intercompany cost of sales/purchase | Requires reconciling document flows across company codes, often via intercompany reconciliation reports |
| Intercompany Payables/Receivables Elimination | Offsets the intercompany invoice payable in one company code against the receivable in the other | Straightforward if both sides post consistently and timely |
| Unrealized Intercompany Profit Elimination (Inventory) | Removes the markup embedded in inventory that has been transferred intercompany but **not yet sold externally** | The most operationally significant for MRP-adjacent reporting, since it depends on knowing how much of the transferred inventory remains on hand at period-end |

$$UnrealizedProfit = InventoryQuantity_{on\;hand} \times (TransferPrice - StandardCost_{supplying\;plant})$$

**Key Points**

- Unrealized intercompany profit elimination requires visibility into how much of the intercompany-sourced stock is still sitting in the receiving plant's inventory at period-end — a quantity that is directly available from the same inventory management data MRP consumes for its own netting calculation, even though MRP itself plays no role in calculating the elimination.
- If the receiving plant's MRP-driven consumption pattern leads to holding large buffer stock of intercompany-sourced components, the unrealized profit elimination adjustment grows correspondingly larger — an indirect link between inventory policy (informed by MRP safety stock and lot-sizing parameters) and the magnitude of a routine consolidation adjustment.
- Eliminations are performed at the consolidation/group reporting layer (often a separate consolidation module or tool), not within the individual company code's own ledger — each company code's local financial statements continue to show the full intercompany revenue/expense, correctly, for local statutory purposes.

### Intercompany Reconciliation

Before eliminations can be posted accurately, the two sides of each intercompany transaction must reconcile — meaning both company codes agree on the quantities and values recorded for the same underlying physical movement.

| Reconciliation Check | What It Verifies |
| --- | --- |
| Quantity Match | Goods issue quantity at supplying plant equals goods receipt quantity at receiving plant (accounting for legitimate in-transit timing differences at period cutoff) |
| Value Match | Intercompany billing document value equals the intercompany invoice verification value posted at the receiving side |
| Timing Cutoff | Transactions in transit at period-end are consistently classified as in-transit stock rather than being prematurely recognized as received inventory on one side only |

**Key Points**

- In-transit stock at period cutoff is a common reconciliation challenge: MRP at the receiving plant may already be treating the shipment as a scheduled receipt with high confidence, while financially the goods have not yet been formally received — a timing distinction significant for period-end reporting even though it does not disrupt the operational planning sequence.
- Persistent reconciliation discrepancies (quantity or value mismatches between the two sides) often trace back to master data inconsistencies — the same class of root cause discussed in cross-module data flow integration — such as a stale transfer price condition record or a unit-of-measure conversion mismatch between the two plants.

### Integrated Example

**Example**

Company Code 1000 (US) manufactures a subassembly at Plant 1010 and transfers it intercompany to Company Code 2000 (Mexico), Plant 2010, for final assembly and external sale.

1. Plant 2010's MRP identifies a net requirement for the subassembly and, via a special procurement key configured for intercompany sourcing, generates an intercompany purchase order routed to Plant 1010.
2. Plant 1010's MRP sees the resulting intercompany sales order as a customer requirement, nets it against available stock, and if insufficient, creates a planned order for additional production.
3. The transfer price is set at Plant 1010's standard cost plus a 12% cost-plus markup, per the group's documented transfer pricing policy.
4. At month-end, 400 units have been transferred, but only 250 have been consumed in Plant 2010's assembly process for external sales; 150 units remain in Plant 2010's raw material inventory.
5. The consolidation team calculates unrealized intercompany profit on those 150 units (150 × the 12% markup portion of the transfer price) and posts an elimination entry reducing consolidated inventory and cost of sales by that amount, ensuring the group's external financial statements reflect only the value that would exist had the subassembly been produced and consumed within a single entity.
6. Plant 2010's own local MRP and standard costing continue, unaffected, to use the full transfer price (including markup) as that plant's acquisition cost for local planning and reporting purposes — the elimination exists purely at the consolidation layer.

### Cross-Structure Integration Summary

| Process/Object | Owning Layer | MRP Interaction |
| --- | --- | --- |
| Intercompany Sales/Purchase Order Pair | Company Code (transactional) | Direct — appears as customer requirement (supplying plant) and scheduled receipt (receiving plant) in respective MRP runs |
| Transfer Pricing | Company Code / Tax-Finance Policy | Indirect — sets receiving plant's inventory valuation, no effect on MRP quantities |
| Intercompany Reconciliation | Finance / Shared Services | Indirect — in-transit stock timing affects period-end reporting, not ongoing MRP scheduling |
| Unrealized Profit Elimination | Group Consolidation | No direct MRP interaction — depends on period-end inventory quantity, a byproduct of MRP-driven stocking decisions |

[Inference] The specific mechanisms described (intercompany billing documents, special procurement keys for intercompany sourcing, unrealized profit elimination calculation) follow SAP ERP/S4HANA and general IFRS/US-GAAP consolidation conventions as widely referenced implementation and accounting patterns; other platforms and consolidation tools (Oracle Hyperion, Microsoft Dynamics 365 with a separate consolidation add-on) implement analogous capabilities under different terminology, while the underlying principle that intercompany transactions must be eliminated at consolidation while remaining fully posted at the local company code level is a standard accounting requirement across jurisdictions.

### Next Steps

- **Related Topics**:
  - Special Procurement Keys and Intercompany Stock Transport Orders
  - Transfer Pricing Policy Design and Tax Compliance (OECD Guidelines)
  - Group Consolidation Processes and Elimination Automation
  - In-Transit Stock Valuation and Period-End Cutoff Procedures
  - Profit Center Accounting Across Intercompany Supply Chains
  - Master Data Governance for Cross-Company Master Data Consistency