## Document and Specification Management


### Overview

**Key Points**

- Document and specification management governs the controlled creation, versioning, approval, distribution, and retrieval of the non-CAD documentation that accompanies a product through its lifecycle — specifications, work instructions, quality records, test reports, certificates, and regulatory submissions
- Distinct from CAD/PDM file management (covered earlier): while PDM focuses on geometric design data, document management covers the broader universe of text, procedural, and compliance documentation that both originates from and references that design data
- Functions as connective tissue between PLM (where authoritative specifications originate), ERP/MRP (where documents are referenced during execution — work orders, receiving inspection, shipping), and quality management systems (where document control is often subject to formal regulatory requirements)

### Categories of Managed Documents

| Category | Examples | Typical Origin System |
| --- | --- | --- |
| Design specifications | Engineering specs, material specs, tolerance standards | PLM/Engineering |
| Manufacturing documents | Work instructions, standard operating procedures (SOPs), routing sheets | Manufacturing Engineering/ERP |
| Quality records | Inspection plans, control plans, FMEA, Certificates of Conformance/Analysis | Quality/QMS |
| Regulatory/compliance | Material declarations, REACH/RoHS certificates, regulatory submissions | Quality/Regulatory Affairs |
| Supplier documents | Supplier quality agreements, incoming inspection specs | Procurement/Quality |
| Customer-facing documents | Warranty terms, product manuals, installation guides | Product/Service (see earlier CRM module) |

### Document Control Fundamentals

Document control is the formal discipline ensuring that only current, approved versions of controlled documents are in use, and that obsolete versions cannot be mistakenly referenced — a requirement with direct regulatory weight in many industries (ISO 9001, AS9100, ISO 13485, and other quality management standards mandate formal document control).

#### Core Document Control Elements

- **Version/revision control** — every controlled document carries a unique identifier and revision level; revisions are never overwritten, only superseded
- **Approval workflow** — controlled documents require defined approval (often role-based, e.g., "requires Quality Manager and Engineering Manager sign-off") before release, mirroring the ECR/ECO approval discipline covered for engineering changes
- **Effective date and obsolescence** — a released document has a defined effective date, and its predecessor is marked obsolete as of that date, not simply deleted (audit trail preservation)
- **Distribution control** — ensuring the current revision reaches every point of use (shop floor terminal, supplier portal, inspector's workstation) and that obsolete copies (physical or cached digital) are removed from circulation
- **Access control and audit trail** — who can view, edit, or approve each document class, with a full audit log of who accessed or changed what and when

```mermaid
flowchart TD
    A[Document Drafted] --> B[Review Cycle]
    B --> C{Approved?}
    C -- No --> A
    C -- Yes --> D[Released - Effective Date Set]
    D --> E[Distributed to Points of Use]
    E --> F[Active Use]
    F --> G{Revision Triggered?}
    G -- Yes --> H[New Revision Drafted]
    H --> B
    D --> I[Prior Revision - Obsoleted, Archived]
```

### Integration Architecture Across PLM, ERP, and QMS

```mermaid
flowchart LR
    subgraph PLM["PLM"]
        A[Engineering Specifications]
        B[Drawing Documents]
    end
    subgraph QMS["QMS / Document Control System"]
        C[Controlled Document Repository]
        D[Approval Workflow Engine]
    end
    subgraph ERP["ERP / MRP"]
        E[Work Order - Doc Reference]
        F[Receiving Inspection - Spec Reference]
        G[Item Master - Attached Spec Link]
    end
    A --> C
    B --> C
    C --> D
    D --> C
    C -.reference link.-> E
    C -.reference link.-> F
    C -.reference link.-> G
```

A recurring architectural principle: ERP transactions **reference** the controlled document rather than duplicating or embedding it, so there is a single authoritative source and revision history, regardless of how many ERP transactions point to it.

### Where Documents Attach to ERP/MRP Transactions

- **Item master** — a released specification, material declaration, or drawing is linked to the item master record, so anyone viewing the item in ERP can navigate to the authoritative current document
- **Work order/routing operations** — manufacturing work instructions and SOPs are referenced at the specific routing operation level, so the shop floor worker executing a step accesses the correct, current instruction rather than a personally retained (and potentially outdated) printed copy
- **Purchase orders/receiving** — incoming inspection specifications and supplier quality requirements are referenced at receipt, ensuring receiving inspection is performed against the current specification revision
- **Quality/nonconformance records** — inspection results and nonconformance reports typically reference the specific document revision the item was inspected against, which matters for later root-cause analysis if a specification later changes

### Effectivity and Revision Synchronization with Engineering Change

Document revisions are frequently *triggered by* the same ECO process covered in the engineering change workflow module — a design change often requires corresponding updates to work instructions, inspection plans, and specifications, not just the BOM/routing.

**Example**

An ECO changes a critical dimension tolerance on a machined part. The change workflow must trigger:

1. The engineering drawing/specification revision in PLM (source document)
2. A corresponding revision to the manufacturing work instruction if the tolerance change affects the machining process parameters
3. A corresponding revision to the receiving/in-process inspection plan reflecting the new tolerance
4. All three documents carry the same or coordinated effectivity date as the BOM/MBOM change itself, so that units built or inspected after the effectivity date are checked against consistent, updated criteria across engineering, manufacturing, and quality documentation simultaneously — a documentation-side desynchronization (e.g., BOM updated but inspection plan still reflecting the old tolerance) is a common and serious quality escape risk

### Regulatory and Compliance Document Requirements

Certain industries impose formal, auditable document control requirements as a condition of certification or market access:

- **ISO 9001 / AS9100 (aerospace) / ISO 13485 (medical device)** — all require documented procedures for document control as a core clause; auditors specifically test whether obsolete documents are genuinely inaccessible at points of use, not merely marked obsolete in a system while old copies remain available
- **FDA 21 CFR Part 11 (electronic records, life sciences)** — imposes specific requirements on electronic signatures and audit trails for controlled documents in FDA-regulated environments [Unverified: specific applicability depends on the product classification and regulatory pathway; organizations in regulated industries should confirm exact requirements with regulatory/quality counsel rather than relying on general ERP/PLM document control features alone]
- **Material compliance declarations** — RoHS, REACH, conflict minerals (Dodd-Frank Section 1502) declarations often must be tracked per component and rolled up to finished-good level, requiring document management to be linked to the BOM structure so compliance status can be calculated across the full product structure, not just at the top level

### Document Management vs. Records Management

A frequently conflated but distinct concept:

- **Document management** governs living, revisable documents (specifications, work instructions) that continue to be updated over time
- **Records management** governs the retention of point-in-time evidence (a specific inspection result, a signed test report, a specific unit's build record) that must **never** be altered once created, only retained, archived, and eventually disposed of per a retention schedule
- ERP/MRP systems typically generate significant volumes of records (as-built configuration per serial number, inspection results, certificates issued) that must be retained and remain retrievable against the specific document revision that was in effect at the time — reinforcing why obsolete document revisions must be archived, not deleted

### Common Failure Modes

- **Shop floor "tribal" copies**: printed or locally saved copies of work instructions that are not updated when the controlled revision changes, leading to production against obsolete instructions despite the system-of-record being current — a primary reason many quality systems mandate electronic-only access at the point of use with no local printing/saving permitted
- **Orphaned document-to-item links**: when an item is superseded or a document is revised, links from ERP transactions (open work orders, in-process inspection records) may not automatically update, requiring an explicit process to verify and update references as part of the change workflow rather than assuming automatic propagation
- **Fragmented document repositories**: when specifications live in PLM, work instructions live in a separate QMS or shop floor system, and supplier documents live in a procurement portal with no unified reference architecture, cross-referencing becomes manual and error-prone, undermining the "single authoritative source" principle
- **Approval workflow bypass under schedule pressure**: similar to the ECO gate-enforcement risk noted in the NPI module, document approval workflows that can be informally bypassed for urgent releases erode the control system's actual reliability, regardless of its documented design

### Implementation Considerations

- **Reference architecture over duplication**: ERP should link to the authoritative document in PLM/QMS rather than storing a copy; this requires the integration to support persistent, stable reference identifiers (not just a point-in-time file attachment) so links remain valid across revisions
- **Point-of-use access design**: document control system design should account for how documents will actually be accessed at the point of use (shop floor terminal, mobile device, supplier portal) and ensure that access path always resolves to the current revision, since control policy alone does not prevent obsolete-copy circulation if the access mechanism doesn't enforce it
- **Coordinated effectivity across document types**: as illustrated above, an engineering change frequently cascades into multiple document types (specification, work instruction, inspection plan) that must share effectivity dates; the change management workflow (ECO process) should be the single trigger coordinating all affected document revisions rather than treating each document type as independently maintained [Inference: this coordinated-effectivity practice is widely recommended in quality/document control literature, though the degree of system-level automation supporting it varies by platform]
- **Retention policy definition before volume accumulates**: records retention schedules (how long inspection records, certificates, and as-built data must be retained, often driven by regulatory or contractual requirements) should be defined early, since retrofitting a retention/archival strategy onto years of accumulated, inconsistently structured records is significantly more difficult than designing for it from the outset

### Related Topics

- PLM and PDM Fundamentals
- Engineering Change Workflow Between PLM and ERP
- Quality Management Systems (QMS) & ISO Standards
- Supplier Qualification and PPAP Processes
- Warranty and Service Contracts
- New Product Introduction Process
- Material Compliance and Regulatory Traceability