## Master Data Domains: Material, Customer, Vendor, Employee, Asset, and Finance


### Overview

Master data is the durable, low-volatility reference data that transactional records (orders, invoices, work orders) point to. In ERP/MRP contexts, master data quality directly determines planning accuracy, financial integrity, and reporting consistency. Unlike transactional data, which is high-volume and time-stamped (an order placed today), master data changes infrequently but has system-wide blast radius — a single incorrect material master field can distort MRP runs, costing calculations, and procurement across every plant that uses it.

### Domain Architecture

```mermaid
flowchart TD
    subgraph Core["Core Master Data Domains (svg_diagram)"]
        MAT[Material]
        CUST[Customer]
        VEND[Vendor]
        EMP[Employee]
        ASSET[Asset]
        FIN[Finance / GL]
    end

    MAT -->|consumed by| SALES[Sales Orders]
    MAT -->|consumed by| PROC[Purchase Orders]
    MAT -->|consumed by| PROD[Production Orders]
    CUST -->|consumed by| SALES
    VEND -->|consumed by| PROC
    EMP -->|consumed by| PROD
    EMP -->|consumed by| PAYROLL[Payroll/HR Transactions]
    ASSET -->|consumed by| MAINT[Maintenance Orders]
    FIN -->|posted to by| SALES
    FIN -->|posted to by| PROC
    FIN -->|posted to by| PAYROLL
```



```
### 1. Material Master

The material master is the most planning-critical domain, since MRP, capacity planning, and costing all key off it.

#### Key Views/Segments (SAP-style organization, generalizable to other ERPs)

| View | Governs | Example Fields |
|---|---|---|
| Basic Data | Cross-plant identity | Material number, description, base UoM, material group |
| Sales | Sales-relevant attributes | Sales UoM, delivery plant, tax classification |
| MRP | Planning behavior | MRP type, lot size, safety stock, planned delivery time, reorder point |
| Purchasing | Procurement defaults | Purchasing group, source list, over/under-delivery tolerance |
| Work Scheduling | Production execution | Production scheduling profile, in-house production time |
| Accounting | Costing/valuation | Standard price, moving average price, valuation class |
| Costing | Cost roll-up | Costing lot size, overhead group |

**Key Points**
- Material type (finished good, raw material, semi-finished, service) determines which views are mandatory.
- MRP type (e.g., PD = MRP-driven, VB = reorder-point-based, ND = no planning) directly controls whether a material generates planned orders at all.
- Lot-sizing procedure (lot-for-lot, fixed lot size, period lot sizing, economic order quantity) determines how demand is batched into planned order quantities — an incorrect setting here is a very common source of planning noise.

#### Example: Lot Size Impact

For a component with weekly gross requirements of 100, 150, 0, 200 units:
- Lot-for-lot (EX): generates planned orders of 100, 150, 0, 200 — exact match to demand.
- Fixed lot size (FX) of 300: generates orders of 300, 0 (150 carried in inventory), 0, 300 — introduces excess/shortfall depending on timing.

$$\text{Planned Order Qty} = \begin{cases} \text{Net Requirement} & \text{if lot-for-lot} \\ \lceil \text{Net Requirement} / \text{Lot Size} \rceil \times \text{Lot Size} & \text{if fixed lot size} \end{cases}$$

### 2. Customer Master

Governs sales order processing, credit management, and revenue recognition.

#### Key Segments

- **General Data**: name, address, communication, tax jurisdiction — shared across the organization.
- **Sales Area Data**: pricing procedure, sales district, delivery priority, shipping conditions — specific to each sales organization/distribution channel/division combination.
- **Company Code Data**: reconciliation account (GL account for AR), payment terms, dunning procedure, credit control area.

**Key Points**
- Customer master is typically partitioned by organizational level (general vs. sales-area vs. company-code) so the same legal entity can have different commercial terms per sales channel.
- Credit management fields (credit limit, risk category) gate whether a sales order can be created or must be blocked pending credit review.

### 3. Vendor Master

Mirror-image structure to the customer master, governing procurement and accounts payable.

#### Key Segments

- **General Data**: name, address, bank details, tax ID (e.g., VAT/TIN).
- **Purchasing Organization Data**: order currency, incoterms, minimum order value, vendor evaluation scores.
- **Company Code Data**: reconciliation account (GL account for AP), payment terms, withholding tax indicators.

**Key Points**
- Vendor evaluation data (on-time delivery %, quality score, price competitiveness) often feeds sourcing decisions in APS source-of-supply determination.
- Bank/payment data in the vendor master is a common target for fraud (vendor bank-detail-change attacks) — segregation of duties on this field is a standard internal control.

### 4. Employee Master (HR Master Data)

Relevant to ERP/MRP primarily through capacity planning, labor costing, and shop-floor execution authorization.

#### Key Attributes

- Organizational assignment (cost center, plant, work center qualification)
- Work schedule / shift calendar
- Labor rate / cost rate (for activity-based costing in production orders)
- Skill/certification codes (used in capacity planning to match qualified labor to work centers)

**Key Points**
- In discrete manufacturing, employee master data intersects with work center capacity: available capacity = (number of qualified employees) × (shift hours) × (efficiency factor), which is a direct input to finite capacity scheduling in APS.
- HR master data is often governed by a separate HCM system (SuccessFactors, Workday) and integrated into the ERP/MRP landscape via interface rather than natively maintained.

### 5. Asset Master (Fixed Assets / Equipment Master)

Two related but distinct sub-domains:

- **Fixed Asset Master (Finance)**: depreciation area, useful life, acquisition value — governs financial depreciation postings.
- **Equipment Master (Plant Maintenance)**: technical object hierarchy (functional location → equipment → components), maintenance plan assignment, warranty data.

**Key Points**
- The equipment master links to work centers for capacity planning — a machine's planned maintenance downtime is a capacity constraint that APS/MRP must respect.
- Depreciation area configuration (straight-line, declining balance) affects standard cost calculations that flow into product costing, indirectly influencing planning valuation.

### 6. Finance Master Data (Chart of Accounts / GL)

The financial backbone that every other domain's transactions ultimately post against.

#### Key Structures

- **Chart of Accounts**: hierarchical list of GL accounts (asset, liability, equity, revenue, expense).
- **Cost Center Master**: organizational unit for cost collection, used in overhead allocation.
- **Profit Center Master**: used for internal profitability reporting, often mapped 1:1 or many:1 with plants/business units.

**Key Points**
- Every material master's valuation class maps to specific GL accounts via automatic account determination (e.g., SAP's OBYC) — a mapping error here causes goods movements to post to the wrong account without any visible transactional error.
- Cost center and profit center assignments on work centers and materials determine how production variances are attributed in management reporting.

### Cross-Domain Governance Principles

```mermaid
flowchart LR
    A[Data Steward Defines Standard (svg_diagram)] --> B[Field-Level Ownership Assigned]
    B --> C[Creation Workflow with Approval]
    C --> D[Mandatory Field Validation]
    D --> E[Periodic Data Quality Audit]
    E --> F{Drift Detected?}
    F -->|Yes| G[Remediation Workflow]
    F -->|No| E
    G --> B
```
```

**Key Points**

- **Single Responsible Owner**: each domain should have one accountable business owner (e.g., Purchasing owns vendor master, Sales owns customer master) even when IT maintains the technical schema.
- **Field-Level Governance**: not every field needs the same rigor — MRP-relevant fields (lot size, lead time) warrant stricter change control than descriptive fields (long text).
- **Duplicate Prevention**: fuzzy-matching logic (name, tax ID, address) at creation time is standard to prevent duplicate vendor/customer records, a leading cause of fragmented spend/sales analysis.
- **Extensibility vs. Standardization**: custom fields (Z-fields in SAP) should be minimized and governed, since they often escape standard data quality tooling and complicate future upgrades or system migrations.

### Master Data Lifecycle

| Stage | Activity | Typical Control |
| --- | --- | --- |
| Creation | New record request | Workflow approval, mandatory field checklist |
| Maintenance | Field updates | Change log/audit trail, dual control on sensitive fields |
| Extension | Adding org-level views (e.g., new plant) | Reuse existing base record, extend views only |
| Deactivation | Flag as obsolete/blocked | Block indicator rather than deletion, to preserve historical transaction integrity |
| Archival | Long-term retention | Governed by legal/tax retention requirements, not deleted outright |

### Common Pitfalls

**Key Points**

- Creating duplicate material/vendor/customer masters due to inconsistent naming conventions or lack of fuzzy-search at creation.
- Leaving MRP-relevant material fields at system defaults rather than deliberately configuring them, causing silent planning errors.
- Treating master data governance as a one-time cleanup project rather than an ongoing operating discipline.
- Under-segregating duties on vendor bank detail changes, creating fraud exposure.
- Allowing HR/equipment master data to drift out of sync with the ERP due to weak interface monitoring between HCM/EAM systems and the core ERP.

### Related Topics

- MRP type configuration and lot-sizing procedures in material master setup
- Automatic account determination and GL integration (e.g., SAP OBYC)
- Data governance operating models: centralized vs. federated stewardship
- Duplicate detection and fuzzy-matching techniques for master data
- Work center capacity modeling and its dependency on employee and equipment master data
- Master Data Management (MDM) tools and their integration with transactional ERP