## Consignment Stock and Vendor Managed Inventory


### Definition and Purpose

**Consignment stock** and **Vendor Managed Inventory (VMI)** are related but distinct inventory ownership and replenishment models used to reduce carrying cost, improve fill rates, and shift risk between trading partners. Both are core configurations in MRP/ERP inventory modules because they change *who owns* stock, *who plans* replenishment, and *when a financial transaction (invoice/payment) is triggered* — all of which the system must track separately from ordinary owned inventory.

- **Consignment stock**: physical inventory is held at the buyer's location (or a third-party site) but remains the **legal/financial property of the supplier** until it is consumed, sold, or withdrawn. No liability or payable is created at receipt — only at the point of consumption.
- **Vendor Managed Inventory (VMI)**: a replenishment *responsibility* model in which the **supplier**, not the buyer's planner, monitors stock levels (often via shared data/EDI) and decides when and how much to ship. VMI is orthogonal to ownership — VMI stock can be either consigned (supplier-owned until use) or owned outright by the buyer upon receipt. In practice the two are frequently combined ("VMI with consignment"), but an ERP system must model them as two independent flags.

### Why MRP/ERP Systems Must Distinguish Them

Ordinary MRP logic assumes:

1. The buyer owns all stock the moment it's received.
2. The buyer's planner (or MRP run) generates the replenishment signal (purchase requisition/order).
3. Financial liability (AP) is created at goods receipt or invoice receipt.

Consignment and VMI each break one or more of these assumptions, requiring the system to carry additional attributes at the item-vendor or item-location level:

| Attribute | Standard Purchased Stock | Consignment Stock | VMI |
| --- | --- | --- | --- |
| Ownership at receipt | Buyer | Supplier | Buyer or Supplier (configurable) |
| Replenishment trigger | Buyer's MRP/planner | Buyer's MRP/planner | Supplier (via shared demand visibility) |
| AP liability creation | At receipt or invoice | At consumption | At receipt or consumption, per ownership flag |
| Inventory valuation | On buyer's balance sheet at receipt | Off buyer's balance sheet until consumption | Depends on ownership flag |

### Consignment Stock: Detailed Mechanics

#### Inventory Ownership Flag

The item master or item-vendor cross-reference record carries a **consignment indicator**, often alongside a **consignment vendor ID**. Physical receipt into a warehouse location increases on-hand quantity as normal (for availability/MRP visibility) but posts to a **non-valuated or supplier-owned quantity bucket** rather than the buyer's owned-inventory G/L account.

$$\text{OnHand}_{\text{total}} = \text{OnHand}_{\text{owned}} + \text{OnHand}_{\text{consigned}}$$

Only $\text{OnHand}_{\text{owned}}$ carries value on the buyer's balance sheet at any point in time; $\text{OnHand}_{\text{consigned}}$ is tracked for quantity/availability purposes only (often in a memo or statistical ledger).

#### Consumption-Triggered Liability

The core transaction difference: instead of a **Goods Receipt (GR)** creating a payable, a **consumption/withdrawal transaction** — issuing the material to a production order, a sales order, or a physical count showing usage — is what triggers:

1. Transfer of ownership from supplier to buyer (consigned → owned bucket)
2. Creation of the accounts payable liability
3. Often, automatic generation of a **self-billing invoice** (buyer generates the invoice on the supplier's behalf, since the supplier may not know consumption timing) or an **Evaluated Receipt Settlement (ERS)** process

#### Periodic Settlement

Many systems run a **consignment settlement** batch process (daily, weekly, or monthly) that:

1. Aggregates all consumption transactions since the last settlement
2. Values them at the agreed consignment price (which may differ from standard PO price)
3. Posts the liability and inventory ownership transfer in bulk
4. Optionally generates the self-billing document sent to the supplier

#### Example

A buyer holds 500 units of a fastener on consignment from Supplier X at $0.12/unit.

- Day 1: Receive 500 units → on-hand increases by 500, but $0 inventory value posted; no AP created.
- Day 5: Production consumes 120 units → system posts: Dr. Inventory (owned) $14.40, Cr. AP $14.40; consigned bucket reduces by 120, owned bucket increases by 120.
- End of month: Settlement run consolidates all consumption transactions into one AP invoice/ERS document to Supplier X.

### Vendor Managed Inventory: Detailed Mechanics

#### Demand Visibility Sharing

VMI requires the buyer's system to expose consumption/demand data to the supplier — historically via **EDI 852 (Product Activity Data)** and **EDI 830 (Planning Schedule/Forecast)** transactions, increasingly via **API/portal-based data sharing** or a shared cloud platform. The buyer's ERP must be able to generate and transmit:

- Current on-hand by location
- Consumption history (daily/weekly usage)
- Open sales orders / forecast (for demand-driven VMI)
- Min/max or reorder point parameters agreed contractually

#### Supplier-Side Replenishment Decision

The supplier's planning system (which may itself be an MRP/ERP or a specialized VMI/DRP tool) consumes this data and determines shipment quantity/timing, typically constrained by **min/max levels**, **days-of-supply targets**, or **safety stock floors** agreed in the VMI contract. This decision is transmitted back as an **EDI 856 Advance Ship Notice (ASN)** ahead of physical delivery, allowing the buyer's system to pre-stage a receipt.

#### Buyer-Side System Configuration

On the buyer's ERP, the item-location record is typically flagged as **"supplier-planned"** or **"VMI-controlled"**, which:

- Suppresses normal MRP-generated purchase requisitions/orders for that item (MRP still calculates net requirements for visibility but does not auto-create a planned order, or creates it in a "supplier-visible" status only)
- Routes the demand/consumption data extract to the VMI data-exchange process instead
- Accepts inbound ASNs and matches them against expected replenishment windows

#### VMI Process Flow

```mermaid
flowchart TD
    A["Buyer: Daily Consumption/POS Data Captured"] --> B["Buyer ERP: Generate EDI 852 / API Feed"]
    B --> C["Supplier: Receives Demand & On-Hand Data"]
    C --> D["Supplier Planning: Compare vs Min/Max Agreement"]
    D --> E{"Replenishment Needed?"}
    E -->|No| F["No Action - Monitor Next Cycle"]
    E -->|Yes| G["Supplier: Generate Shipment"]
    G --> H["EDI 856 ASN Sent to Buyer"]
    H --> I["Buyer ERP: Pre-Stage Expected Receipt"]
    I --> J["Physical Receipt at Buyer Dock"]
    J --> K{"Consignment Terms?"}
    K -->|Yes| L["Receipt to Consigned Bucket, No AP"]
    K -->|No| M["Receipt to Owned Bucket, AP Created"]
```

### SVG Diagram: Ownership and Control Matrix (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" font-family="Helvetica, Arial, sans-serif">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">Ownership vs. Replenishment Control (svg_diagram)</text>
<line x1="100" y1="60" x2="100" y2="280" stroke="#333" stroke-width="1.5" />
<line x1="100" y1="280" x2="580" y2="280" stroke="#333" stroke-width="1.5" />

<text x="60" y="70" font-size="12" text-anchor="end">Buyer Owns</text>

<text x="60" y="270" font-size="12" text-anchor="end">Supplier Owns</text>

<text x="150" y="300" font-size="12">Buyer Plans</text>

<text x="480" y="300" font-size="12">Supplier Plans (VMI)</text>

<rect x="120" y="70" width="200" height="90" fill="#dce8f5" stroke="#2e5c9e" />
<text x="140" y="95" font-size="12" font-weight="bold">Standard Purchasing</text>
<text x="140" y="115" font-size="11">Buyer MRP creates POs</text>
<text x="140" y="132" font-size="11">Buyer owns at receipt</text>
<rect x="360" y="70" width="200" height="90" fill="#d6ecd6" stroke="#2e7d4f" />
<text x="380" y="95" font-size="12" font-weight="bold">VMI (Buyer-Owned)</text>
<text x="380" y="115" font-size="11">Supplier ships based</text>
<text x="380" y="132" font-size="11">on shared demand data</text>
<rect x="120" y="190" width="200" height="90" fill="#f5e6c8" stroke="#b8860b" />
<text x="140" y="215" font-size="12" font-weight="bold">Consignment (Buyer-Planned)</text>
<text x="140" y="235" font-size="11">Buyer requests, supplier</text>
<text x="140" y="252" font-size="11">retains ownership until use</text>
<rect x="360" y="190" width="200" height="90" fill="#f5d0d0" stroke="#c0392b" />
<text x="380" y="215" font-size="12" font-weight="bold">VMI + Consignment</text>
<text x="380" y="235" font-size="11">Supplier plans AND owns</text>
<text x="380" y="252" font-size="11">until consumption (most common</text>
<text x="380" y="266" font-size="11">combined model)</text>
</svg>

### Comparison Table

| Dimension | Consignment (standalone) | VMI (standalone) | VMI + Consignment |
| --- | --- | --- | --- |
| Who decides replenishment qty/timing | Buyer | Supplier | Supplier |
| Who owns stock at buyer's dock | Supplier (until consumed) | Buyer (typically) | Supplier (until consumed) |
| When AP liability arises | At consumption | At receipt | At consumption |
| Data sharing requirement | Low (periodic usage reporting) | High (continuous demand/on-hand feed) | High |
| Typical industries | Automotive, medical devices, MRO/hardware | Retail, CPG, automotive tier suppliers | Automotive OEM-supplier, high-volume manufacturing |

### Key Points

- **Consignment ≠ VMI.** Consignment is an ownership/financial model; VMI is a planning-responsibility model. They are frequently bundled contractually but must be configured as separate flags in the ERP.
- The **consumption transaction** (not the receipt transaction) is the critical trigger point for consignment — this changes standard three-way match (PO/Receipt/Invoice) logic to a consumption-based match.
- VMI does not eliminate the buyer's need for MRP — the buyer's system still calculates net requirements internally for visibility, budgeting, and exception monitoring, but suppresses the auto-generation of buyer-initiated purchase orders for VMI-flagged items.
- **Min/max or safety stock agreements** in a VMI contract function as a service-level constraint the supplier's planning system must respect; breach of these levels (stockout or overstock) is typically a contractual KPI tracked by the buyer.
- Physical cycle counting still applies to consigned stock even though it isn't on the buyer's books — accuracy of the consigned quantity bucket directly determines the accuracy of the periodic settlement invoice.

### Common Pitfalls

- Treating a consignment receipt like a normal PO receipt and posting inventory value/AP immediately — this double-counts liability once the consumption/settlement process also posts.
- Failing to reconcile consigned on-hand between buyer and supplier systems periodically; discrepancies compound because neither party's ERP is the sole source of truth for a bucket that legally belongs to one party but is physically controlled by another.
- Allowing MRP to generate a planned order for a VMI-controlled item without the "supplier-planned" flag correctly suppressing purchase requisition creation, resulting in duplicate/conflicting replenishment signals.
- Omitting VMI/consignment items from standard **excess and obsolescence (E&O) reporting** — since the stock may not appear as an owned asset, planners can lose visibility into slow-moving consigned inventory sitting at their own site.
- Currency/price discrepancies at settlement — the consignment agreement price may drift from the current PO price list if not actively maintained, causing settlement variances. [Inference — the specific variance-handling workflow (auto-adjust vs. hold-for-review) is vendor/configuration-dependent.]

### Related Topics

- Evaluated Receipt Settlement (ERS) and Self-Billing Invoices
- EDI Transaction Sets (852, 830, 856) in Supply Chain Integration
- Min/Max and Reorder Point Replenishment Methods
- Third-Party Logistics (3PL) and Bonded/Consignment Warehousing
- Excess and Obsolescence (E&O) Reporting for Non-Owned Inventory
- Supplier Collaboration Portals and Demand-Sensing Platforms
- Cycle Counting Procedures for Consigned and Non-Valuated Stock
- Distribution Requirements Planning (DRP) as a Supplier-Side Complement to VMI