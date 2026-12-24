## Vendor Managed Inventory and Consignment Arrangements


### Definition and Purpose

Vendor Managed Inventory (VMI) and Consignment Stock are collaborative supply chain arrangements that shift inventory ownership, replenishment responsibility, or both, from the buying organization toward the supplier. Both models aim to reduce inventory carrying cost, improve service levels, and streamline replenishment execution, but they differ in *who decides how much to ship and when* versus *who owns the inventory until consumption*. These arrangements represent an alternative supply model to standard purchase-order-driven procurement, altering how MRP interacts with the replenishment cycle for the materials involved.

### Vendor Managed Inventory (VMI)

**Definition:** An arrangement in which the supplier, rather than the buyer, is responsible for monitoring the buyer's inventory levels and determining replenishment quantities and timing, typically against a mutually agreed min/max range, service level target, or consumption-based signal.

**Operating Mechanism**

1. Buyer shares inventory visibility data with the supplier — on-hand stock, consumption/usage rates, forecasted demand — via EDI, a supplier portal, or direct system integration.
2. Supplier monitors this data against agreed **min/max inventory thresholds** or a target days-of-supply level.
3. Supplier decides shipment quantity and timing to keep buyer inventory within the agreed range, without waiting for a traditional purchase order to trigger each shipment.
4. Buyer typically still owns the inventory upon receipt (unless VMI is combined with consignment — see below), and standard invoicing/payment terms apply at time of delivery.

**Key Points**

- VMI shifts the **planning burden** to the supplier but does not necessarily shift **ownership** — this distinguishes plain VMI from VMI-with-consignment, a common point of confusion.
- VMI is most effective for items with stable, well-understood consumption patterns and a supplier with sufficient capability/systems maturity to manage buyer-side inventory competently; poor supplier forecasting capability can undermine the arrangement's core value proposition.

### Consignment Stock

**Definition:** An arrangement in which the supplier retains legal ownership of inventory physically located at the buyer's premises (or a buyer-designated location) until the buyer actually consumes/withdraws the material, at which point ownership transfers and the buyer becomes liable for payment.

**Operating Mechanism**

1. Supplier ships inventory to the buyer's location (or a dedicated consignment stocking area) without an invoice being generated at time of physical receipt.
2. The ERP system tracks this stock separately (often as "non-valuated" or "vendor-owned" stock) — it appears in the buyer's physical inventory records for planning/visibility purposes but is excluded from the buyer's balance sheet inventory valuation.
3. As the buyer **consumes** the material (e.g., issues it to a production order), a consumption transaction triggers automatic invoicing/liability recognition at the pre-agreed consignment price.
4. Ownership and financial liability transfer occurs precisely at the point of consumption, not at physical receipt.

$$Buyer\ Liability = \sum (Quantity\ Consumed\ from\ Consignment\ Stock \times Agreed\ Consignment\ Price)$$

**Key Points**

- Consignment fundamentally shifts **inventory carrying cost and risk of obsolescence** to the supplier for as long as the material remains unconsumed.
- Consignment stock is still physically available for MRP to consider as on-hand supply (satisfying gross requirements) even though it has not yet been financially "purchased" — a distinction requiring correct configuration of stock type in the ERP's inventory management module.

### VMI and Consignment Combined

The two models are frequently combined ("VMI with consignment") — the supplier both decides replenishment timing/quantity *and* retains ownership until consumption — representing the furthest shift of both planning responsibility and financial risk toward the supplier. This combined model is common in high-volume, low-value component categories (fasteners, standard electronic components) where transaction-level purchasing overhead would otherwise be disproportionate to item value.

### Comparison of Replenishment Models

| Attribute | Standard PO/Scheduling Agreement | VMI (without consignment) | Consignment (without VMI) | VMI + Consignment |
| --- | --- | --- | --- | --- |
| Replenishment Decision | Buyer (via MRP) | Supplier | Buyer (via MRP) | Supplier |
| Inventory Ownership Until Consumption | Buyer (upon receipt) | Buyer (upon receipt) | Supplier | Supplier |
| Buyer Inventory Carrying Cost | Full | Full | None until consumption | None until consumption |
| Data Sharing Requirement | Low | High (consumption/forecast visibility) | Low-Moderate | High |
| Best Fit | Standard procurement, moderate complexity | Stable, high-volume items with capable supplier | Items where buyer wants to defer cash outlay | High-volume, low-value, standardized components |

### VMI/Consignment Process Flow

```mermaid
flowchart TD
    A[Buyer Shares Inventory Visibility Data] --> B[Supplier Monitors Consumption / Stock Levels]
    B --> C{Stock Below Min Threshold?}
    C -->|No| B
    C -->|Yes| D[Supplier Determines Replenishment Quantity]
    D --> E[Supplier Ships to Buyer Location]
    E --> F{Consignment Arrangement?}
    F -->|Yes| G[Goods Receipt as Vendor-Owned Stock - No Invoice Yet]
    F -->|No| H[Goods Receipt as Buyer-Owned Stock - Standard Invoice Triggered]
    G --> I[Material Physically Available; MRP Sees as On-Hand Supply]
    I --> J{Consumed by Production or Sales Order?}
    J -->|Yes| K[Consumption Transaction Posted]
    K --> L[Ownership Transfers; Liability/Invoice Generated]
    J -->|No| I
    H --> M[Standard Three-Way Match and Payment Cycle]
```

### Ownership and Cash Flow Timing (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 320" font-family="Arial, sans-serif">
<text x="400" y="25" text-anchor="middle" font-size="16" font-weight="bold">Ownership Transfer Point: Standard vs. Consignment (svg_diagram)</text>

<text x="200" y="60" text-anchor="middle" font-size="12" font-weight="bold">Standard Purchase</text>

<line x1="60" y1="100" x2="340" y2="100" stroke="#333" stroke-width="1.5" marker-end="url(#arrow4)" />

<circle cx="100" cy="100" r="5" fill="`#2563eb`" />

<text x="100" y="120" text-anchor="middle" font-size="9">Order Placed</text>

<circle cx="220" cy="100" r="5" fill="`#dc2626`" />

<text x="220" y="120" text-anchor="middle" font-size="9" font-weight="bold">Goods Receipt =</text>

<text x="220" y="132" text-anchor="middle" font-size="9" font-weight="bold">Ownership Transfers</text>

<circle cx="320" cy="100" r="5" fill="`#166534`" />

<text x="320" y="120" text-anchor="middle" font-size="9">Payment</text>

<text x="200" y="190" text-anchor="middle" font-size="12" font-weight="bold">Consignment Arrangement</text>

<line x1="60" y1="230" x2="500" y2="230" stroke="#333" stroke-width="1.5" marker-end="url(#arrow4)" />

<circle cx="100" cy="230" r="5" fill="`#2563eb`" />

<text x="100" y="250" text-anchor="middle" font-size="9">Order/Release</text>

<circle cx="220" cy="230" r="5" fill="`#f59e0b`" />

<text x="220" y="250" text-anchor="middle" font-size="9">Goods Receipt</text>

<text x="220" y="262" text-anchor="middle" font-size="9">(Vendor Still Owns)</text>

<circle cx="420" cy="230" r="5" fill="`#dc2626`" />

<text x="420" y="250" text-anchor="middle" font-size="9" font-weight="bold">Consumption =</text>

<text x="420" y="262" text-anchor="middle" font-size="9" font-weight="bold">Ownership Transfers</text>

<circle cx="490" cy="230" r="5" fill="`#166534`" />

<text x="490" y="250" text-anchor="middle" font-size="9">Payment</text>

<text x="260" y="290" text-anchor="middle" font-size="10" fill="`#7f1d1d`">Gap between receipt and consumption = deferred buyer cash outlay</text>

</svg>

### Integration with MRP Systems

1. **Stock Type Segregation:** ERP inventory management must distinguish consignment (vendor-owned) stock from company-owned stock at the storage location/batch level, since financial reporting excludes the former from balance sheet inventory value while MRP planning logic still counts it as available physical supply satisfying gross requirements.
2. **Special Procurement Key / Source Category:** Materials sourced via VMI or consignment typically carry a distinct special procurement indicator in the material master, altering how MRP treats replenishment responsibility — for pure VMI, MRP planning may be deliberately suppressed or run in "informational only" mode for the buyer, since the supplier (not the buyer's MRP output) drives replenishment decisions.
3. **Consumption-Triggered Settlement:** Automated consignment settlement runs (typically periodic — e.g., weekly or monthly) scan consumption transactions and generate self-billing invoices or settlement documents, since the supplier does not issue a traditional invoice per shipment.
4. **Demand Visibility Sharing:** Effective VMI requires the buyer's MRP-generated forecast and consumption data to be shared with the supplier (via EDI 830/852 transactions, a supplier portal, or direct system-to-system integration), effectively extending the buyer's planning transparency beyond the traditional PO boundary.
5. **Safety Stock Reallocation:** Because supply risk under consignment shifts substantially to the supplier, buyer-side safety stock policy for consignment-sourced items can sometimes be reduced relative to standard-purchased equivalents, reflecting the supplier's now-direct financial incentive to avoid buyer stockouts.

### Common Implementation Pitfalls

- **Ownership/Planning Confusion:** Conflating VMI (a planning responsibility shift) with consignment (an ownership shift) leads to incorrect system configuration — e.g., financially valuing consignment stock as owned inventory, or expecting a plain-VMI supplier to accept ownership risk they never agreed to.
- **Data Visibility Gaps:** VMI performance depends entirely on data quality and timeliness; stale or infrequent consumption data shared with the supplier undermines their ability to replenish accurately, often producing worse service levels than the standard PO process it replaced.
- **Inadequate Consumption Reconciliation:** Under consignment, failure to reconcile physical consumption against system-posted consumption transactions on a disciplined cadence creates a growing gap between physical stock and financial liability, complicating both supplier payment and inventory audits.
- **Over-Reliance Without Governance:** Ceding replenishment control entirely to the supplier without periodic performance review (fill rate, inventory turns, obsolescence incidents) can allow a VMI arrangement to silently degrade in effectiveness over time.

**Related Topics**

- Blanket Orders and Long Term Agreements
- Sourcing Strategies and Make vs. Buy Analysis
- Supplier Selection, Evaluation, and Scorecards
- Safety Stock and Reorder Point Planning
- Electronic Data Interchange (EDI) in Procurement
- Purchase Requisitions, Purchase Orders, and Scheduling Agreements