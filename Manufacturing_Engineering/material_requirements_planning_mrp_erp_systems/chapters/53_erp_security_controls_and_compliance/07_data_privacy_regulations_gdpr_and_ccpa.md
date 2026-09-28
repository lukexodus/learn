## Data Privacy Regulations: GDPR and CCPA


### Overview

The General Data Protection Regulation (GDPR) and the California Consumer Privacy Act (CCPA) are the two most influential data privacy regulatory frameworks affecting ERP/MRP systems that process personal data — most commonly customer, employee, and business contact records embedded within sales orders, HR-integrated modules, vendor/contact records, and CRM-adjacent functionality. While distinct from the financial-reporting-focused controls covered under Sarbanes-Oxley, these regulations impose their own compliance requirements directly affecting system design, access governance, and data lifecycle management.

### Regulatory Scope and Applicability

#### GDPR

**Key Points**

- European Union regulation, effective 2018, governing the processing of personal data belonging to individuals in the EU/EEA, with extraterritorial reach — applying to any organization processing such data regardless of where the organization itself is headquartered
- Defines "personal data" broadly, encompassing any information relating to an identified or identifiable natural person — within an ERP/MRP context, this includes customer contact records, employee data (where HR functionality is integrated), and in some interpretations, individual business contacts at vendor/customer organizations
- Establishes specific individual rights (detailed below) and imposes significant penalties for non-compliance (up to the greater of €20 million or 4% of global annual revenue for the most serious violations), creating substantial organizational incentive for robust compliance

#### CCPA (and CPRA Amendments)

**Key Points**

- California state law, effective 2020 and subsequently expanded by the California Privacy Rights Act (CPRA), governing personal information of California residents, with applicability thresholds based on organizational revenue, data volume, or data-sale activity
- Shares conceptual similarity with GDPR (individual rights over personal data, transparency requirements) but differs in specific mechanics, applicability thresholds, and enforcement approach — organizations subject to both frameworks must navigate requirements that are similar in spirit but not identical in implementation detail
- [Unverified] Other U.S. states have enacted similar privacy legislation with varying requirements; organizations should confirm current applicable state-level requirements against their specific operating footprint, as this area continues to evolve

### Individual Rights Relevant to ERP/MRP Systems

| Right | GDPR Term | CCPA Term | System Implication |
| --- | --- | --- | --- |
| Right to access | Right of Access | Right to Know | System must support retrieval of all personal data held about a specific individual |
| Right to deletion | Right to Erasure ("Right to be Forgotten") | Right to Delete | System must support identification and deletion/anonymization of an individual's data, subject to legal retention exceptions |
| Right to correction | Right to Rectification | Right to Correct | System must support data correction workflows for personal data fields |
| Right to portability | Right to Data Portability | (Limited equivalent) | System must support export of an individual's data in a structured, commonly used format |
| Right to opt-out | (Consent-based model) | Right to Opt-Out of Sale/Sharing | System must track and enforce consent/opt-out status where applicable |

**Key Points**

- Fulfilling these rights within an ERP/MRP context requires the system to support identifying all locations where a given individual's personal data resides — a non-trivial requirement given personal data's tendency to be embedded across multiple modules (sales orders, contact records, potentially service/support history) rather than centralized in a single location
- The right to deletion in particular creates tension with other regulatory and business retention requirements — SOX (see Sarbanes Oxley and Internal Controls) and general audit/financial retention requirements may mandate retaining transactional records containing personal data (e.g., a sales order with customer contact information) beyond what a pure privacy-rights deletion request would otherwise require, necessitating careful legal and compliance coordination on retention exception handling rather than a purely system-automated deletion response

### ERP/MRP-Specific Personal Data Categories

**Key Points**

- **Customer Master Data**: Contact names, addresses, phone numbers, email addresses embedded in customer records supporting sales order processing
- **Employee Data**: Where HR or payroll functionality is integrated with the core ERP platform, employee personal data (compensation, personal identifiers, performance data) falls within scope, though this often sits in a more tightly controlled module than general transactional data
- **Vendor/Supplier Contact Data**: Individual contact names and details at vendor organizations, sometimes overlooked in privacy scoping exercises that focus primarily on customer-facing data
- **Embedded Personal Data in Free-Text Fields**: Notes fields, comments, or other unstructured data entry where personal data may be entered inconsistently and is consequently harder to systematically locate and manage than structured master data fields

### Data Privacy Compliance Framework for ERP/MRP

#### Data Mapping and Inventory

1. **Identify Personal Data Locations**: Systematic inventory of every module, table, and field containing personal data, extending the master data governance discipline discussed elsewhere in this curriculum into a privacy-specific inventory exercise
2. **Classify Data Sensitivity**: Categorize identified personal data by sensitivity level and applicable regulatory scope (GDPR, CCPA, or both, given differing applicability criteria)
3. **Map Data Flows**: Document how personal data moves between the ERP/MRP system and other integrated systems (interfaces discussed under IT General Controls and Application Controls), since data flowing to third-party systems or across borders introduces additional regulatory considerations
4. **Document Legal Basis and Retention**: For GDPR specifically, document the legal basis for processing each category of personal data and the applicable retention period, reconciling privacy-driven retention limits against the compliance retention requirements discussed under Audit Trails and Change Logs

#### Privacy-by-Design in System Configuration

**Key Points**

- Field-level security (see Role Based Access Control and Authorization Concepts) applied specifically to personal data fields, restricting visibility to only those roles with a genuine business need, extending the least privilege principle into a privacy-specific application
- Data minimization principle — configuring the system to collect and retain only personal data genuinely necessary for defined business purposes, rather than capturing broader personal data than operationally required "in case it's useful"
- Anonymization or pseudonymization capability for scenarios where personal data is needed for analytical or testing purposes (e.g., using production data in a test/sandbox environment for regression testing per Cloud Release Cycles and Regression Readiness) without exposing actual identifiable individual data in lower-security environments

#### Subject Rights Request Fulfillment Process

```mermaid
flowchart TD
    A[Data Subject Rights Request Received] --> B[Verify Requestor Identity]
    B --> C{Request Type}
    C -->|Access/Know| D[Query Personal Data Inventory Across Systems]
    C -->|Deletion| E[Identify Data Subject to Deletion]
    C -->|Correction| F[Locate and Update Relevant Records]
    C -->|Portability| G[Extract Data in Structured Format]
    D --> H[Compile and Deliver Response]
    E --> I{Retention Exception Applies?}
    I -->|Yes — Legal/Regulatory Hold| J[Document Exception, Retain with Restricted Access]
    I -->|No| K[Execute Deletion/Anonymization]
    F --> H
    G --> H
    K --> H
    J --> H
    H --> L[Log Request Fulfillment for Compliance Evidence]
```

### Retention Conflict Resolution

**Key Points**

- Where privacy regulation deletion rights conflict with SOX, tax, or other regulatory retention mandates, the resolution generally favors documented retention with access restriction over deletion, provided the retention basis is legally defensible and specifically documented — an approach requiring close coordination between privacy/legal counsel and the compliance function managing SOX and audit retention requirements
- This conflict resolution process should itself be documented and consistently applied, since ad hoc, inconsistent handling of retention conflicts across different requests represents its own compliance risk
- The audit trail and change log architecture discussed earlier provides the evidence trail needed to demonstrate that deletion requests were properly evaluated and, where retention exceptions applied, appropriately documented and access-restricted rather than simply ignored

### Governance and Ownership

| Responsibility | Typical Owner |
| --- | --- |
| Overall privacy compliance program | Legal/Privacy Officer (Data Protection Officer under GDPR, where required) |
| Personal data inventory and system configuration | IT/Security function, often within the Center of Excellence |
| Subject rights request fulfillment | Cross-functional — privacy office coordinates, business process owners execute |
| Retention conflict resolution | Legal/Privacy Officer jointly with internal audit/compliance |
| Data processing agreements with third-party interfaces/vendors | Legal/Procurement, informed by IT's data flow mapping |

**Key Points**

- GDPR specifically may require formal appointment of a Data Protection Officer depending on the organization's processing scale and nature, a role distinct from but closely coordinated with the ERP/MRP Center of Excellence and IT governance functions discussed throughout this chapter
- Privacy compliance intersects meaningfully with the GRC tooling discussed earlier — some GRC platforms extend to privacy-specific capability (personal data discovery, subject rights request workflow), though this represents an additional capability dimension beyond the access/SoD focus emphasized in the earlier GRC discussion

### Common Data Privacy Compliance Pitfalls in ERP/MRP Contexts

**Key Points**

- **Incomplete Personal Data Inventory**: Free-text and unstructured fields (notes, comments) containing personal data overlooked in systematic data mapping exercises focused primarily on structured master data fields
- **Deletion Requests Executed Without Retention Exception Review**: Automated or hastily executed deletion fulfilling privacy rights requests without checking against SOX, tax, or other legal retention holds, creating a separate compliance violation in the effort to resolve the privacy request
- **Third-Party Interface Data Flows Unmapped**: Personal data flowing to integrated third-party systems (shipping providers, payment processors, CRM platforms) without corresponding data processing agreements or visibility into that third party's own compliance posture
- **Test/Sandbox Environments Using Unmasked Production Data**: Personal data copied into lower-security test or training environments (including the sandbox environments discussed under Training Delivery Methods and Sandbox Practice) without anonymization, expanding the effective exposure surface for personal data beyond the production environment's more tightly governed access controls

**Example**

An organization receives a GDPR right-to-erasure request from a former customer. The privacy office's fulfillment process identifies the individual's contact data present in the customer master record and in several completed sales order records. Cross-referencing against SOX financial retention requirements (see Sarbanes Oxley and Internal Controls) identifies that the sales order records, while containing personal data, are within the mandatory financial record retention period and cannot be deleted outright. The resolution anonymizes the customer master contact record (removing directly identifying fields no longer needed for any ongoing business or legal purpose) while retaining the sales order transactional records with the personal data fields access-restricted to only the finance/audit roles requiring them for compliance purposes, with the entire evaluation and action documented and logged as compliance evidence of the request's proper handling.

**Conclusion**

GDPR and CCPA compliance introduces a distinct regulatory dimension to ERP/MRP governance, centered on individual data subject rights that can directly conflict with the financial and operational retention requirements emphasized elsewhere in this chapter. Effective compliance requires systematic personal data inventory extending beyond structured master data into unstructured fields, privacy-by-design configuration practices including field-level security and data minimization, and a well-governed process for resolving retention conflicts between privacy deletion rights and other legally mandated retention — coordinated closely between legal/privacy functions and the same IT governance and compliance structures established throughout this chapter's other topics.

**Related Topics**

- Audit Trails and Change Logs
- Role Based Access Control and Authorization Concepts
- Sarbanes Oxley and Internal Controls
- Data Governance and Master Data Stewardship
- Governance, Risk, and Compliance Tools