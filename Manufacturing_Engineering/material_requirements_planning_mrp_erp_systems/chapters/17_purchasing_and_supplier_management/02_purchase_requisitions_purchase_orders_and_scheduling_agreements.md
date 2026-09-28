## Purchase Requisitions, Purchase Orders, and Scheduling Agreements


### Definition and Purpose

Purchase Requisitions, Purchase Orders, and Scheduling Agreements are the three principal document types that formalize procurement activity within an ERP system, each representing a different stage of commitment and a different pattern of demand. Understanding their distinct roles, data structures, and lifecycle states is foundational to Purchasing and Supplier Management, since MRP output must be correctly routed into the appropriate document type based on the nature of the underlying demand (one-time vs. recurring, low-value vs. strategic, ad hoc vs. contracted).

### Purchase Requisition (PR)

**Definition:** An internal document requesting that Purchasing procure a specified quantity of a material or service by a specified date. A PR has no legal standing with any external party — it is purely an internal authorization and planning instrument.

**Sources of Creation**

1. **MRP-generated:** When a planning run determines a purchased item's net requirement exceeds available supply, it creates a **Planned Order**, which is converted (automatically or via planner firming) into a Purchase Requisition.
2. **Manual:** Employees raise PRs directly for unplanned needs (MRO, services, capital items) via a requisition form or self-service procurement portal.
3. **Reorder Point-triggered:** For items managed by reorder point rather than time-phased MRP, a PR is generated automatically when on-hand + on-order inventory falls below the reorder point.

**Key Data Elements**

- Material/service number and description
- Requisitioned quantity and unit of measure
- Required delivery date
- Requesting cost center / GL account / internal order
- Suggested/fixed source of supply (optional)
- Requisitioner and approver

**Lifecycle States:** Created → Released/Approved (may involve multi-level approval workflow based on value thresholds) → Converted to PO (fully or partially) → Closed.

**Key Points**

- A single PR line can be partially converted into multiple POs (split across vendors) or a single PO can consolidate multiple PR lines from different requisitioners, provided delivery terms are compatible — a standard "requisition pooling" pattern used to gain volume leverage.
- PRs tied to MRP planned orders retain a **pegging link** back to the originating demand (sales order, production order, or independent forecast), preserving traceability through the full procurement cycle.

### Purchase Order (PO)

**Definition:** A legally binding document issued by the buying organization to a supplier, constituting an offer to purchase specific goods/services at specific prices, quantities, and delivery terms. Upon supplier acceptance (explicit acknowledgment or implicit fulfillment), the PO becomes a binding contract.

**Key Data Elements**

- Header: Vendor, purchasing organization, payment terms, currency, incoterms
- Line item(s): Material/service, quantity, net price, delivery date, plant/storage location, account assignment (for non-stock/expense purchases)
- Reference to source PR and, where applicable, the RFQ/quotation used to establish pricing

**PO Types**

| Type | Characteristics | Typical Use Case |
| --- | --- | --- |
| Standard PO | Single delivery, fixed quantity/price/date | One-time or infrequent purchases |
| Blanket/Framework PO | Value or time-limited umbrella; individual releases drawn against it | Recurring purchases from a preferred vendor without repeated negotiation |
| Service PO | Tied to a Statement of Work rather than physical quantity | Contracted labor, maintenance, consulting |
| Subcontracting PO | Includes company-owned components shipped to a vendor for value-added processing | Outsourced manufacturing operations |
| Consignment PO | Vendor-owned stock held at buyer's location, invoiced upon consumption | Vendor-managed inventory (VMI) arrangements |

**Lifecycle States:** Created → Approved/Released → Transmitted (EDI/print/portal) → Acknowledged by vendor → Goods Receipt (partial or full) → Invoice Receipt → Three-Way Match → Payment → Closed.

**Amendments:** Quantity, price, or date changes post-issuance are typically tracked via a formal **PO change/version history**, since unilateral changes without vendor re-acknowledgment can create contractual ambiguity.

### Scheduling Agreement (SA)

**Definition:** A long-term outline purchasing arrangement with a single vendor for a specific material (or material group), under which delivery quantities and dates are communicated via periodic **delivery schedules** rather than individual purchase orders. Scheduling Agreements are the standard mechanism for high-volume, repetitive, JIT (Just-In-Time), or JIS (Just-In-Sequence) sourcing relationships, particularly common in automotive and other high-cadence discrete manufacturing.

**Structural Components**

- **Header Agreement:** Vendor, validity period, target quantity, overall pricing conditions (negotiated once for the life of the agreement)
- **Delivery Schedule (Schedule Lines):** A rolling set of specific quantity/date pairs, regenerated and re-transmitted to the vendor at each MRP run (or a defined release cycle), reflecting the current time-phased requirement

**Two Common Release Mechanisms**

1. **Forecast Delivery Schedule (FRC):** Longer-horizon, less firm quantities used for vendor capacity planning.
2. **Just-in-Time Delivery Schedule (JIT):** Short-horizon, firm, often daily or shift-level quantities used for immediate execution — sometimes further split into **Forecast Schedule** and **JIT Schedule** categories within a single agreement, with different firmed/frozen zone rules for each.

**Key Points**

- Unlike a standard PO, a Scheduling Agreement does not require a new document to be issued for each delivery; only the schedule lines are updated, drastically reducing transactional overhead for high-frequency repetitive procurement.
- Scheduling Agreements typically interact directly with MRP's time-phased planning output: each planning run recalculates net requirements and updates the schedule lines automatically, provided the vendor and pricing conditions are pre-established in the agreement.

### Comparative Summary

| Attribute | Purchase Requisition | Purchase Order | Scheduling Agreement |
| --- | --- | --- | --- |
| Legal Standing | None (internal only) | Binding upon acceptance | Binding framework; releases are executing instructions |
| Typical Volume | One demand event | One demand event or one release | Continuous/repetitive demand stream |
| Vendor Visibility | Not visible to vendor | Fully visible | Fully visible (schedule lines transmitted) |
| Pricing | Estimated/suggested | Fixed per PO | Negotiated once, applied across releases |
| Document Frequency | Per demand event | Per demand event or release | Single agreement; schedule lines updated repeatedly |
| Best Fit | Ad hoc or first-pass internal approval | Infrequent/one-time buys | High-frequency, repetitive, JIT/JIS buys |

### Document Relationship and MRP Integration Flow

```mermaid
flowchart TD
    A[MRP Planning Run] --> B{Sourcing Strategy on Material Master}
    B -->|No Fixed Source| C[Planned Order]
    C --> D[Purchase Requisition]
    D --> E{Approval Required?}
    E -->|Yes| F[Approval Workflow]
    E -->|No / Auto-Release| G[Convert to Purchase Order]
    F --> G
    G --> H[Standard PO Issued to Vendor]

    B -->|Scheduling Agreement Exists| I[Direct Schedule Line Generation]
    I --> J[Delivery Schedule Updated]
    J --> K[Transmitted to Vendor via EDI/Portal]

    H --> L[Goods Receipt]
    K --> L
    L --> M[Invoice Verification]
    M --> N[Payment]
```

### Procurement Document Hierarchy (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" font-family="Arial, sans-serif">
<text x="400" y="25" text-anchor="middle" font-size="16" font-weight="bold">Procurement Document Hierarchy and Commitment Level (svg_diagram)</text>
<rect x="40" y="70" width="200" height="70" rx="6" fill="#dbeafe" stroke="#1e40af" />
<text x="140" y="98" text-anchor="middle" font-size="12" font-weight="bold">Purchase Requisition</text>
<text x="140" y="115" text-anchor="middle" font-size="10">Internal Request Only</text>
<text x="140" y="130" text-anchor="middle" font-size="10">No Legal Commitment</text>
<rect x="300" y="70" width="200" height="70" rx="6" fill="#fef3c7" stroke="#92400e" />
<text x="400" y="98" text-anchor="middle" font-size="12" font-weight="bold">Purchase Order</text>
<text x="400" y="115" text-anchor="middle" font-size="10">Single Transaction</text>
<text x="400" y="130" text-anchor="middle" font-size="10">Legally Binding</text>
<rect x="560" y="70" width="200" height="70" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="660" y="98" text-anchor="middle" font-size="12" font-weight="bold">Scheduling Agreement</text>
<text x="660" y="115" text-anchor="middle" font-size="10">Continuous Framework</text>
<text x="660" y="130" text-anchor="middle" font-size="10">Rolling Release Schedule</text>
<line x1="240" y1="105" x2="300" y2="105" stroke="#333" stroke-width="1.5" marker-end="url(#arrow3)" />
<rect x="60" y="200" width="680" height="90" rx="6" fill="#f3f4f6" stroke="#6b7280" />
<text x="400" y="225" text-anchor="middle" font-size="11" font-weight="bold">Increasing Repetition / Decreasing Transaction Overhead</text>
<line x1="90" y1="250" x2="710" y2="250" stroke="#333" stroke-width="2" marker-end="url(#arrow3)" />
<text x="140" y="270" text-anchor="middle" font-size="9">One-off need</text>
<text x="400" y="270" text-anchor="middle" font-size="9">Occasional/negotiated buy</text>
<text x="660" y="270" text-anchor="middle" font-size="9">High-frequency JIT/JIS supply</text>
</svg>

### Integration with MRP and Material Master Settings

1. **Source of Supply Determination:** The material master's procurement type (in-house vs. external) and the presence of a source list, info record, or active scheduling agreement determine which document type MRP defaults to when converting a planned order.
2. **Firmed vs. Forecast Zones:** Scheduling Agreements typically define a **firmed (frozen) zone** near-term, within which MRP will not automatically alter schedule lines without planner intervention, and a **forecast zone** further out where quantities remain flexible — mirroring the time-fence concepts used in production scheduling.
3. **Automatic vs. Manual Conversion:** Organizations configure whether MRP-generated PRs auto-convert to POs/schedule releases (common for low-risk, low-value, contracted items) or require manual buyer review (common for high-value, non-contracted, or first-time purchases).
4. **Consumption-Based Documents:** For scheduling agreements, each MRP run typically does not create a new document but instead updates existing schedule lines — a key operational difference that reduces both system transaction volume and vendor-side order processing burden.

### Common Implementation Pitfalls

- **Requisition Approval Bottlenecks:** Overly restrictive or slow multi-level approval workflows on MRP-generated requisitions can erode effective vendor lead time, since the clock on delivery does not start until the PO is actually issued.
- **Misapplied Document Type:** Using standard POs for genuinely repetitive high-frequency demand (instead of a scheduling agreement) creates excessive transactional overhead and pricing inconsistency across multiple one-off orders.
- **Stale Scheduling Agreement Pricing:** Because pricing is negotiated once and applied across many releases, failure to periodically renegotiate/update agreement pricing can result in systematic overpayment relative to current market rates.
- **Firmed Zone Misconfiguration:** An improperly short firmed zone on a scheduling agreement can expose the organization to vendor capacity risk (insufficient reaction time); an improperly long one can create excess inflexibility and inventory risk if demand shifts.

**Related Topics**

- Purchasing Process Overview (Procure-to-Pay Cycle)
- Source Lists, Info Records, and Quota Arrangements
- Time Fences and Firmed Planning Zones in MRP
- Just-in-Time (JIT) and Just-in-Sequence (JIS) Supply Models
- Vendor-Managed Inventory (VMI) and Consignment Stock
- Subcontracting and Outsourced Manufacturing Procurement
- Electronic Data Interchange (EDI) for Delivery Schedules