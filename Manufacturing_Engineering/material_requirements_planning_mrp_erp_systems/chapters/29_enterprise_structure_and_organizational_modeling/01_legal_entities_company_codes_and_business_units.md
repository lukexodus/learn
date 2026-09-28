## Legal Entities, Company Codes, and Business Units


### Overview

Enterprise structure modeling is the foundational configuration layer of any ERP implementation, defining how a real-world corporate structure — legal entities, financial reporting units, and operational business units — is represented as a hierarchy of organizational objects within the system. This structure is established before any master data or transactional configuration (including MRP) can be built, because virtually every other organizational element (plants, storage locations, sales organizations, purchasing organizations) is assigned beneath a company code, and MRP runs are executed at the plant level, which itself rolls up into this hierarchy.

### Organizational Hierarchy Layers

```mermaid
flowchart TD
    A[Client / Enterprise] --> B[Legal Entity / Company]
    B --> C[Company Code 1]
    B --> D[Company Code 2]
    C --> E[Plant 1]
    C --> F[Plant 2]
    D --> G[Plant 3]
    E --> H[Storage Location 1A]
    E --> I[Storage Location 1B]
    F --> J[Storage Location 2A]
    E --> K[Purchasing Organization]
    E --> L[Sales Organization]
```

#### Layer Definitions

| Layer | Definition | Governs |
| --- | --- | --- |
| Client / Enterprise | The highest organizational level; a self-contained system environment with its own master data and configuration | Data isolation, cross-company consolidation scope |
| Legal Entity / Company | A legally registered business entity (may consolidate multiple company codes for group reporting) | Legal ownership, group consolidation |
| Company Code | The smallest organizational unit for which a complete, independent set of financial accounts (balance sheet, P&L) can be drawn | Statutory financial reporting, tax jurisdiction, currency |
| Plant | An operational/logistics unit representing a physical or logical production, storage, or distribution location | MRP execution scope, inventory valuation, production |
| Storage Location | A physical or logical subdivision within a plant where stock is kept | Inventory management granularity |
| Business Unit / Division | A cross-cutting classification often used for management reporting, not always tied 1:1 to legal structure | Segment reporting, product-line P&L |

### Legal Entity vs. Company Code Distinction

A common point of confusion is the difference between a **legal entity** and a **company code**:

- A **legal entity** is a real-world, legally incorporated organization (subsidiary, holding company) recognized by a jurisdiction's corporate and tax law.
- A **company code** is the ERP system's representation of an entity for which independent statutory financial statements can be produced. In most implementations, one legal entity maps to exactly one company code, but exceptions exist:
  - A single legal entity operating across multiple currencies or requiring segmented reporting may be split into multiple company codes for internal reasons, provided a consolidation layer reconciles them back to one legal statutory filing.
  - Rarely, multiple very small legal entities are consolidated into a single company code when independent statutory reporting is not legally required, though this is generally discouraged as it complicates audit and tax compliance.

$$Company_{legal} = \bigcup_{i=1}^{n} CompanyCode_i \quad \text{(consolidation mapping, } n \geq 1\text{)}$$

**Key Points**

- Company code is the pivotal object for financial posting; every financial document (invoice, goods movement with value impact, payroll posting) must be assigned to exactly one company code.
- Cross-company code transactions (e.g., a plant in Company Code A shipping to a plant in Company Code B) require special intercompany billing and stock transfer configuration, since MRP itself does not natively handle financial settlement.
- Currency, fiscal year variant, and chart of accounts are all assigned at the company code level, making it the anchor for all statutory and tax reporting logic.

### The Plant as the MRP Execution Boundary

While company code governs financial reporting, the **plant** is the organizational unit most directly relevant to MRP:

- MRP runs are always executed **per plant** (or per MRP area, a finer subdivision within or across plants introduced for more granular planning scope).
- Material master records carry plant-specific views (MRP view, Purchasing view, Work Scheduling view), meaning the same material number can have entirely different planning parameters (lot size, safety stock, MRP type) in different plants.
- Stock levels, reservations, and available-to-promise calculations are plant-specific by default; inter-plant stock transfers must be explicitly modeled as a supply relationship (special procurement key) for MRP to plan them correctly.

```mermaid
flowchart LR
    A[Company Code 1000] --> B[Plant 1010 - Assembly]
    A --> C[Plant 1020 - Warehouse/Distribution]
    B -->|Special Procurement:<br/>Stock Transfer| C
    B --> D[MRP Run - Plant 1010]
    C --> E[MRP Run - Plant 1020]
    D -.->|Dependent Requirement<br/>via Transfer| E
```

#### MRP Area Concept

An **MRP area** is a refinement that allows planning below the plant level (e.g., a specific storage location, or a subcontractor's external stock) or, less commonly, across plants for a shared planning pool:

| MRP Area Type | Scope | Use Case |
| --- | --- | --- |
| Plant MRP Area | Entire plant (default) | Standard single-plant planning |
| Storage Location MRP Area | Single storage location within a plant | Segregating consignment stock or a specific production line's buffer |
| Subcontractor MRP Area | Stock at an external subcontractor's site | Planning materials provided to a subcontract manufacturer |

### Business Units and Divisions

**Business units** (sometimes called divisions, segments, or profit centers depending on the platform) represent a management-reporting overlay that frequently cuts across the legal/company code structure rather than nesting neatly beneath it.

- A **division** in sales/distribution context groups materials or services for sales reporting and can restrict which sales organizations sell which product lines.
- A **profit center** is a management accounting object that can span multiple plants or even multiple company codes, used to evaluate internal profitability of a business line independent of legal structure.
- A **business area** (where distinct from company code) allows balance sheet and P&L reporting across company code boundaries for a given business line, useful for matrix organizations.

```plaintext
===MERMAID_DIAGRAM">
```

**Key Points**

- Business units are typically a reporting classification, not a transactional execution boundary — MRP does not run "per business unit" the way it runs per plant.
- Profit centers and business areas allow the same physical plant's output to be sliced and reported along product-line or divisional dimensions without duplicating the underlying logistics structure.
- Designing the business unit/division structure independently from the legal/company code structure gives finance and operations reporting flexibility without forcing redundant plant or company code proliferation.

### Cross-Structure Integration with MRP

| Organizational Object | Assigned To | MRP Relevance |
| --- | --- | --- |
| Company Code | Client | Financial posting scope; indirect (via plant assignment) |
| Plant | Company Code | Direct — MRP execution unit, material master plant view |
| Storage Location | Plant | MRP area scoping (if used), stock segregation |
| Purchasing Organization | Company Code / Plant | Vendor source determination for MRP-generated purchase requisitions |
| Sales Organization | Company Code | Demand signal origin (sales orders feeding independent/customer requirements) |
| Division / Business Unit | Cross-cutting | Reporting only; no direct MRP execution role |

**Example**

A manufacturing group has one legal entity ("Acme Manufacturing GmbH") operating in Germany with two distinct product lines: automotive components and consumer electronics.

1. The legal entity maps to a single Company Code (DE01) for statutory German GAAP and tax reporting.
2. Two plants are defined beneath DE01: Plant 1000 (automotive components) and Plant 2000 (consumer electronics), each with independent MRP runs since they have distinct material masters, work centers, and BOMs.
3. Two profit centers are defined (PC-AUTO, PC-ELEC) cutting across both plants' cost centers, allowing management to evaluate segment profitability even though both product lines share company code DE01 for legal reporting.
4. A shared raw material (steel sheet) used by both plants is planned independently in each plant's MRP run, since plant-specific safety stock and lot-sizing parameters differ based on each line's demand volatility.

**Key Points**

- The enterprise structure decision (how many company codes, how many plants) has long-term consequences for MRP granularity, reporting flexibility, and system maintenance overhead — restructuring after go-live is a major undertaking.
- Over-fragmentation (too many company codes/plants) increases master data duplication and intercompany complexity; under-fragmentation can force artificial consolidation of operationally distinct businesses.

[Inference] The specific object names (company code, MRP area, business area, profit center) follow SAP ERP/S4HANA enterprise structure conventions as a widely referenced implementation pattern; other platforms (Oracle Cloud, Microsoft Dynamics 365, Infor) use analogous but differently named constructs (e.g., "legal entity" and "business unit" in Oracle Fusion, "legal entity" and "operating unit" in Dynamics), while the underlying hierarchical governance principles are common across ERP architectures.

### Next Steps

- **Related Topics**:
  - Plant and Storage Location Configuration
  - MRP Areas and Multi-Plant Planning Scenarios
  - Purchasing Organization and Sales Organization Structures
  - Profit Center Accounting and Segment Reporting
  - Intercompany Stock Transfer and Billing Processes
  - Chart of Accounts and Fiscal Year Variant Design