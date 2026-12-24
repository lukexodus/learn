## Number Ranges, Document Types, and Status Management


### Definition and Purpose

Number Ranges, Document Types, and Status Management are three interrelated, cross-module configuration mechanisms that provide the foundational control layer underneath nearly every transactional object in an ERP system — sales orders, purchase orders, production orders, financial documents, and deliveries alike. Rather than being specific to any single functional domain (Finance, Logistics, Production), these mechanisms recur identically in structure across every module already discussed, which is why they are treated as a unified configuration topic rather than duplicated within each functional area.

Document types classify a transaction category and determine its behavior; number ranges assign unique, often audit-relevant identifiers to each document instance; and status management governs which actions are permitted at each stage of a document's lifecycle. Together, they form the structural skeleton that every other configuration domain (Finance Configuration, Logistics Configuration, Production Configuration) builds upon.

### Position in the Implementation Lifecycle

```mermaid
flowchart LR
    A[Enterprise Structure Configuration] --> B[Number Ranges, Document Types, and Status Management]
    B --> C[Finance Configuration]
    B --> D[Logistics Configuration]
    B --> E[Production Configuration]
    C --> F[Unit Testing]
    D --> F
    E --> F
```

This topic is configured early and referenced continuously, since document type and number range objects are prerequisites for the more functionally specific configuration activities covered elsewhere (e.g., sales document types referenced in Logistics Configuration, production order types referenced in Production Configuration).

### The Three Components as a Unified System

```mermaid
flowchart TD
    DT[Document Type] --> NR[Number Range Assignment]
    DT --> SM[Status Management Scheme]
    NR --> Doc[Individual Document Instance Created]
    SM --> Doc
    Doc --> Status1[Status: Created]
    Status1 --> Status2[Status: Released/Approved]
    Status2 --> Status3[Status: Completed/Closed]
```

### Document Types

A document type is the classification object that determines a transaction's category and, through that classification, its field behavior, permitted follow-on activities, and default processing rules. Document types have already appeared throughout other configuration domains in this chapter — sales document types (quotation, standard order, credit memo request), purchasing document types (standard PO, contract, scheduling agreement), production order types (standard production, rework), and financial document types (vendor invoice, customer payment, GL journal entry).

**Common Document Type Configuration Elements:**

| Element | Purpose |
| --- | --- |
| Document Category | Broad classification determining fundamental document behavior (e.g., order vs. delivery vs. billing document) |
| Number Range Assignment | Links the document type to a specific number range object |
| Screen Layout/Field Control | Determines which fields are mandatory, optional, or hidden for this document category |
| Copy Control Rules | Defines what data is carried forward when one document type generates a follow-on document (e.g., PO to goods receipt, sales order to delivery) |
| Partner/Account Determination Relevance | Determines which partner roles (ship-to, bill-to, vendor) or account determination logic applies |

**Key Points**

- Copy control configuration is a frequently underestimated aspect of document type design, since it governs data integrity and consistency across document chains (e.g., ensuring pricing conditions carry correctly from a sales order to its billing document) — misconfigured copy control is a common source of data discrepancy discovered during end-to-end integration testing
- Document type proliferation (creating excessive custom document type variants for minor process differences) increases long-term configuration maintenance burden; a common design discipline is to differentiate document types only where genuinely distinct downstream behavior (numbering, approval, account determination) is required, rather than for cosmetic labeling differences alone

### Number Ranges

A number range is the configuration object defining the numeric or alphanumeric interval from which sequential document identifiers are assigned, along with whether assignment is internal (system-generated) or external (manually entered, e.g., matching a pre-printed form or legacy reference).

**Key Configuration Elements:**

| Element | Purpose |
| --- | --- |
| Number Range Interval | Defines the lower and upper bound of the numbering sequence |
| Internal vs. External Assignment | Internal: system assigns the next available number automatically. External: user or interface provides the number |
| Number Range Object | The technical grouping to which one or more document types are assigned, sharing a common numbering pool |
| Year-Dependent vs. Year-Independent | Determines whether numbering resets annually (common for statutory-relevant documents) or continues indefinitely |

```mermaid
flowchart LR
    A[Number Range Object] --> B[Interval: 4500000000-4599999999]
    B --> C[Document Type: Standard PO]
    B --> D[Document Type: Contract]
    A2[Number Range Object] --> E[Interval: 1900000000-1999999999]
    E --> F[Document Type: Vendor Invoice]
```

**Key Points**

- Statutory and audit requirements in many jurisdictions mandate that certain financial document categories (particularly invoices) be sequentially numbered without gaps — a requirement first raised in Finance Configuration's General Ledger discussion — making internal, gapless number range assignment a compliance-relevant configuration decision rather than a purely technical convenience choice
- External number assignment is typically reserved for scenarios requiring alignment with a source outside direct system control (e.g., a legacy document reference during a phased migration, or a pre-numbered physical form still in use), and introduces additional validation requirements to prevent duplicate or invalid manual entry
- Number range exhaustion (running out of available numbers within a defined interval) is a preventable but recurring operational issue; interval sizing should account for realistic multi-year transaction volume projections rather than being set to an arbitrary default

### Status Management

Status management defines the permitted lifecycle states of a document and the specific system actions allowed or blocked at each state, providing a system-enforced process control layer that reduces reliance on purely manual process discipline. This concept has already appeared in functional context within Production Configuration's order status discussion; this section generalizes it as a cross-module configuration pattern.

**Common Status Categories (generic pattern across document types):**

| Status | Typical Meaning | Common Restrictions |
| --- | --- | --- |
| Created/Draft | Initial entry, not yet approved for downstream processing | Follow-on documents (goods receipt, delivery, payment) typically blocked |
| Released/Approved | Passed required approval workflow | Follow-on processing enabled; core header data typically locked from further edit |
| In Process/Partially Completed | Follow-on activity has begun but is not fully complete | Partial reversal or further follow-on processing permitted within defined rules |
| Completed/Technically Complete | All planned follow-on activity finished | Further transactional postings against the document typically blocked |
| Closed/Archived | Document fully settled and locked from any further change | No further postings or edits permitted under any circumstance |

```mermaid
flowchart LR
    A[Created] --> B[Released]
    B --> C[In Process]
    C --> D[Completed]
    D --> E[Closed]
    B -.blocked without release.-> F[Follow-On Document Creation]
```

**Key Points**

- Status-dependent field and action control is a primary mechanism by which Segregation of Duties and internal control requirements (raised during Business Process Workshops and reflected in Solution Architecture Design's security architecture) are technically enforced at the transaction level, rather than relying solely on role-based authorization
- User-defined status schemes (supplementing the standard system status) allow organizations to layer additional, business-specific status tracking (e.g., "Pending Quality Review") onto the standard lifecycle without requiring custom development, representing a configuration-level extension of status management within Clean Core-compliant boundaries

### Interaction Across the Three Components

The three components function as an integrated control system rather than independent settings; a single document type configuration decision typically has simultaneous implications across all three:

| Document Type Decision | Number Range Implication | Status Management Implication |
| --- | --- | --- |
| New document type for "Emergency Purchase Order" | Requires dedicated number range for audit segregation from standard POs | Requires expedited approval status flow, potentially bypassing standard multi-level release strategy |
| New document type for "Intercompany Sales Order" | May require external or specially segmented number range to align with intercompany reconciliation reporting | Requires status linkage ensuring both selling and buying entity documents remain synchronized |

### Configuration Register Example

| Config ID | Element | Object | Requirement ID | Setting | Status |
| --- | --- | --- | --- | --- | --- |
| NRT-001 | Number Range | Vendor Invoice Documents | (Statutory Audit Trail Requirement) | Internal, gapless, year-dependent | Complete |
| NRT-002 | Document Type | Sales Order: Standard | (Order Process Design) | OR - Standard sequence, standard copy control to delivery | Complete |
| NRT-003 | Status Management | Production Order | (Quality Process Design) | Custom user status: "Pending QA Hold" | In Build |

### Common Pitfalls

- Using external number assignment where internal, gapless numbering is statutorily required, creating an audit trail compliance gap
- Under-sizing number range intervals relative to realistic multi-year transaction volume, risking exhaustion mid-project
- Misconfigured copy control between related document types, causing data inconsistency across a document chain that surfaces only during end-to-end integration testing
- Excessive document type proliferation for minor cosmetic differences, inflating long-term configuration maintenance burden without genuine functional justification
- Relying solely on document type and status configuration for control enforcement without corresponding role-based authorization design, leaving gaps where a technically permitted status transition is not matched by an appropriately restricted user role

**Next Steps**

- Finance Configuration
- Logistics Configuration
- Production Configuration: Order Types, Routings, and Confirmation Parameters
- Segregation of Duties (SoD) and Role Design
- Configuration Fundamentals and Implementation Guide Structures
- Integration Testing and Cross-Module Validation