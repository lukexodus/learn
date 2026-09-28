## Warranty and Service Contracts

### Overview

**Key Points**

- Warranty and service contract management is the subsystem that governs post-sale obligations tied to a manufactured or purchased item, linking the item's serial/lot identity, its bill of materials at time of sale, and the entitlements owed to the customer or owed by a supplier
- Sits at the intersection of MRP/ERP master data (item masters, serial/lot tracking, BOMs), CRM (customer and case management), and field service or commerce modules
- Two symmetric flows exist in most ERP implementations: **outbound warranty** (what the selling company owes its customers) and **inbound/supplier warranty** (what the company can claim back from its own vendors for defective components)
- Service contracts extend the warranty concept into paid, contractual coverage (extended warranties, maintenance agreements, SLAs) with billing, renewal, and entitlement-consumption logic

### Data Model Foundations

Warranty and service contract functionality depends on several MRP/ERP master data structures being correctly linked at the point of sale or shipment.

#### Core Entities

- **Item Master** — defines whether an item is warrantable, default warranty duration/terms, and whether warranty is by serial number, lot, or item class
- **Serial/Lot Master** — the specific instance record; warranty start date is typically stamped here at ship confirmation or customer acceptance, not at production completion
- **Installed Base (IB)** — a record of where a serialized/lotted item currently resides (customer, site, position in an asset hierarchy); warranty and contract entitlement checks query the installed base
- **Contract Header** — the commercial agreement: contract type, customer, coverage dates, billing terms, renewal rules
- **Contract Line / Coverage** — links contract to specific items, serial numbers, or asset classes; defines response time, coverage type (parts, labor, both), and entitlement limits (e.g., number of service calls, hours)
- **Entitlement Rule Engine** — evaluated at case/service-order creation to determine if a customer's item is covered and under what terms

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" font-family="Arial, sans-serif">
<title>Warranty Data Model Relationships (svg_diagram)</title>
<rect x="20" y="20" width="180" height="60" rx="6" fill="#e8f0fe" stroke="#4472c4" stroke-width="1.5" />
<text x="110" y="45" text-anchor="middle" font-size="13" font-weight="bold">Item Master</text>
<text x="110" y="62" text-anchor="middle" font-size="10">warranty template</text>
<rect x="20" y="160" width="180" height="60" rx="6" fill="#e8f0fe" stroke="#4472c4" stroke-width="1.5" />
<text x="110" y="185" text-anchor="middle" font-size="13" font-weight="bold">Serial/Lot Master</text>
<text x="110" y="202" text-anchor="middle" font-size="10">warranty start date</text>
<rect x="20" y="300" width="180" height="60" rx="6" fill="#e8f0fe" stroke="#4472c4" stroke-width="1.5" />
<text x="110" y="325" text-anchor="middle" font-size="13" font-weight="bold">Installed Base</text>
<text x="110" y="342" text-anchor="middle" font-size="10">customer/site link</text>
<rect x="360" y="20" width="200" height="60" rx="6" fill="#fce8e6" stroke="#c0392b" stroke-width="1.5" />
<text x="460" y="45" text-anchor="middle" font-size="13" font-weight="bold">Contract Header</text>
<text x="460" y="62" text-anchor="middle" font-size="10">customer, dates, billing</text>
<rect x="360" y="160" width="200" height="60" rx="6" fill="#fce8e6" stroke="#c0392b" stroke-width="1.5" />
<text x="460" y="185" text-anchor="middle" font-size="13" font-weight="bold">Contract Line</text>
<text x="460" y="202" text-anchor="middle" font-size="10">coverage, entitlement</text>
<rect x="680" y="90" width="200" height="60" rx="6" fill="#eaf6e8" stroke="#2e7d32" stroke-width="1.5" />
<text x="780" y="115" text-anchor="middle" font-size="13" font-weight="bold">Entitlement Engine</text>
<text x="780" y="132" text-anchor="middle" font-size="10">runtime evaluation</text>
<rect x="360" y="300" width="200" height="60" rx="6" fill="#fff4e0" stroke="#b8860b" stroke-width="1.5" />
<text x="460" y="325" text-anchor="middle" font-size="13" font-weight="bold">Service Order / Case</text>
<text x="460" y="342" text-anchor="middle" font-size="10">checks entitlement</text>
<line x1="110" y1="80" x2="110" y2="160" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="110" y1="220" x2="110" y2="300" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="200" y1="330" x2="360" y2="330" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="460" y1="80" x2="460" y2="160" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="460" y1="220" x2="460" y2="300" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="560" y1="190" x2="680" y2="130" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="560" y1="330" x2="780" y2="330" stroke="#333" stroke-width="1.5" />
<line x1="780" y1="330" x2="780" y2="150" stroke="#333" stroke-width="1.5" marker-end="url(#arrow)" />
</svg>

### Warranty Types

#### By Origin

- **Manufacturer (OEM) Warranty** — issued by the company that built the item; obligation flows from the company outward to the customer
- **Supplier/Vendor Warranty** — the company's right to reclaim cost from its own upstream suppliers for defective purchased components; requires linking a failed serial/lot back to the originating purchase order and supplier lot
- **Extended/Purchased Warranty** — a commercial product sold separately (often at time of sale or shortly after), with its own price, term, and revenue recognition treatment

#### By Coverage Structure

- **Fixed-term warranty** — coverage runs from a start date (ship date, install date, or activation date) for a fixed duration (e.g., 12 months)
- **Usage-based warranty** — coverage terminates at the earlier of a time limit or a usage limit (e.g., 24 months or 50,000 km/hours, whichever comes first); requires meter/usage reading integration
- **Parts-only vs. parts-and-labor** — determines what the entitlement check authorizes on a service order
- **Pro-rated warranty** — remaining coverage value declines over the term, common in battery, tire, and consumable-wear contexts; the entitlement engine calculates a partial credit rather than full replacement value

### Service Contract Types

- **Time & Materials (T&M) with no contract** — baseline; every service event is billed individually
- **Fixed-fee maintenance contract** — flat periodic fee for defined coverage (preventive maintenance visits, parts, labor up to a cap)
- **Block/Bucket-of-hours contract** — customer pre-purchases a pool of service hours or credits that are decremented as work orders are closed
- **SLA-based contract** — defines response time and resolution time commitments by severity tier, often with penalty/credit clauses for breach
- **Usage-based/consumption contract** — billing tied to metered output (e.g., cost-per-copy for printers, cost-per-hour for equipment)

### Entitlement Checking Logic

When a service request or case is created, the system must determine coverage before authorizing work. A simplified entitlement decision sequence:

```mermaid
flowchart TD
    A[Service Case Created] --> B{Serial/Lot Found in Installed Base?}
    B -- No --> C[Flag: Unregistered Asset]
    B -- Yes --> D{Active Warranty or Contract Line Exists?}
    D -- No --> E[Route to T&M Billing]
    D -- Yes --> F{Coverage Type Matches Request?}
    F -- No --> G[Partial Entitlement / Manual Review]
    F -- Yes --> H{Entitlement Balance Available?}
    H -- No --> E
    H -- Yes --> I[Authorize Covered Service Order]
    I --> J[Decrement Entitlement Balance]
    J --> K[Close Case / Generate Claim if Supplier-Recoverable]
```

**Example**

A field technician logs a case against Serial Number `SN-88213`. The entitlement engine:

1. Resolves the serial to its installed base record, finding install date $t_0$
2. Computes elapsed coverage as $t_{now} - t_0$
3. Compares against the contract line's term limit $T$ and usage limit $U$ (if usage-based)
4. If $t_{now} - t_0 \leq T$ and meter reading $\leq U$, the case is authorized as covered; otherwise it is routed to billable T&M

### Warranty Claims and Supplier Recovery

A distinguishing MRP/ERP-specific capability (versus a pure CRM warranty module) is **supplier claim traceability**, which depends on lot/serial genealogy already maintained for production and quality purposes:

- Failed component's serial/lot is traced back through the as-built BOM to the receiving transaction and originating supplier lot
- A supplier warranty claim (debit memo or RMA-to-vendor) is generated referencing the original purchase order line
- Recovery amount may be full replacement cost, negotiated percentage, or per a supplier quality agreement (SQA) chargeback schedule
- This closes the loop between **traceability data captured during production** (Module: Lot/Serial Tracking & Traceability) and **financial recovery** processed through accounts payable

### Financial and Accounting Treatment

- **Warranty reserve/accrual** — at the point of sale, a liability is accrued based on historical failure rate and expected cost per claim; this is a standard cost-accounting practice, not merely a configuration option
- **Deferred revenue** — for purchased extended warranties and service contracts, revenue is recognized over the contract term rather than at the point of sale, following standard revenue-recognition principles (e.g., ASC 606/IFRS 15 treatment of distinct performance obligations) [Unverified: exact recognition method depends on jurisdiction, contract terms, and whether the extended warranty is judged a separate performance obligation — this varies by accounting policy and should be confirmed with the organization's controller]
- **Cost of warranty** — actual claim costs (parts consumed, labor hours, freight) are charged against the accrued liability; variance between accrual and actual cost is tracked as a KPI

### Integration Points Within ERP

| Module | Integration Purpose |
| --- | --- |
| Inventory/MRP | Reserves and issues warranty replacement parts without customer billing; may trigger unplanned demand affecting MRP net requirements |
| Production/Quality | Supplies genealogy data for root-cause and supplier recovery |
| CRM/Case Management | Originates the service request; queries entitlement engine |
| Field Service | Executes on-site work orders; consumes entitlement balances |
| Billing/AR | Invoices T&M work; manages contract renewal billing |
| Finance/GL | Posts warranty accruals, cost variances, deferred revenue schedules |

### Implementation Considerations

- **Data quality dependency**: entitlement accuracy is only as good as installed-base and serial-tracking data; gaps (unregistered products, missing install dates) are the most common cause of incorrect coverage determinations [Inference: this is a widely reported implementation risk across ERP/CRM warranty deployments, though the specific failure rate depends on the organization's data governance practices]
- **Contract renewal automation**: mature implementations auto-generate renewal quotes ahead of expiration based on installed base and historical usage
- **Multi-tier coverage stacking**: an asset may simultaneously carry manufacturer warranty, a purchased extended warranty, and a separate service contract; the entitlement engine must apply a precedence order (e.g., manufacturer warranty first, then extended warranty, then contract) to avoid double-billing or double-claiming
- **Serialization requirement**: usage-based and asset-specific warranties require serial-level tracking; lot-level tracking alone is insufficient for individual asset coverage history

### Related Topics

- Lot/Serial Tracking & Traceability
- Installed Base Management
- Field Service Work Order Management
- Return Merchandise Authorization (RMA) Processing
- Revenue Recognition for Bundled Products and Services
- Supplier Quality Agreements and Chargeback Management
- Preventive Maintenance Scheduling