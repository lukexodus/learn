## Information Security Standards: ISO 27001 and SOC 2


### Overview

ISO 27001 and SOC 2 are the two most widely recognized information security assurance frameworks applicable to ERP/MRP systems, providing structured methodologies for establishing, operating, and independently validating an organization's information security control environment. Where Sarbanes-Oxley addresses financial reporting integrity and GDPR/CCPA address personal data privacy rights, ISO 27001 and SOC 2 address the broader information security posture protecting the ERP/MRP system and the data it holds from unauthorized access, disclosure, alteration, or loss.

### ISO 27001

#### Framework Structure

**Key Points**

- International standard specifying requirements for establishing, implementing, maintaining, and continually improving an Information Security Management System (ISMS) — a comprehensive, risk-based management framework rather than a fixed checklist of specific technical controls
- Built on a Plan-Do-Check-Act (PDCA) continuous improvement cycle, requiring ongoing risk assessment, control implementation, monitoring, and refinement rather than a one-time certification achievement
- Annex A of the standard provides a reference set of security controls organized into domains (access control, cryptography, operations security, supplier relationships, incident management, business continuity, and others), from which organizations select and implement controls appropriate to their specific risk assessment findings

#### ISMS Scope for ERP/MRP Environments

**Key Points**

- Organizations typically scope their ISMS to cover the specific systems, data, and processes most critical to their operations — for a manufacturer, this commonly includes the ERP/MRP production environment, supporting infrastructure, and the data governance and access control disciplines discussed throughout this chapter
- Risk assessment methodology requires identifying and evaluating information security risks specific to the ERP/MRP environment — unauthorized access to planning-critical data, disruption to MRP processing affecting production continuity, or compromise of financially significant transactional data
- Statement of Applicability documents which Annex A controls the organization has selected as relevant to its risk assessment, with justification for any controls deliberately excluded — directly connecting to the risk-based control selection principle underlying the entire framework

#### ISO 27001 Certification Process

```mermaid
flowchart TD
    A[Define ISMS Scope] --> B[Conduct Risk Assessment]
    B --> C[Select Controls from Annex A Based on Risk]
    C --> D[Document Statement of Applicability]
    D --> E[Implement Selected Controls]
    E --> F[Internal Audit of ISMS]
    F --> G{Gaps Identified?}
    G -->|Yes| H[Remediate Gaps]
    H --> F
    G -->|No| I[Management Review]
    I --> J[External Certification Audit — Stage 1]
    J --> K[External Certification Audit — Stage 2]
    K --> L{Certified?}
    L -->|Yes| M[Certification Issued — 3-Year Cycle]
    L -->|No| N[Address Findings, Re-Audit]
    M --> O[Ongoing Surveillance Audits]
    O --> P[Recertification Audit at Cycle End]
```

**Key Points**

- Certification, once achieved, is typically valid for three years but requires periodic surveillance audits (commonly annual) demonstrating continued ISMS operation, reinforcing the standard's emphasis on continuous management rather than point-in-time compliance
- The PDCA cycle means ISO 27001 compliance directly reinforces and formalizes several disciplines already discussed in this chapter — access management (Role Based Access Control), change management (Incident, Problem, and Change Management Using ITIL), and audit evidence (Audit Trails and Change Logs) all map to specific Annex A control domains

### SOC 2

#### Framework Structure and Trust Service Criteria

**Key Points**

- Developed by the American Institute of CPAs (AICPA), SOC 2 is an attestation framework (not a certification in the ISO sense) resulting in an independent auditor's report on an organization's controls relevant to one or more Trust Service Criteria
- The five Trust Service Criteria are Security (mandatory baseline for any SOC 2 report), Availability, Processing Integrity, Confidentiality, and Privacy — organizations select which criteria beyond Security are relevant to their specific service offering and customer commitments
- Particularly relevant for organizations providing or relying on cloud/SaaS ERP platforms, since SOC 2 reports are the standard mechanism by which SaaS vendors demonstrate their security posture to customers performing vendor due diligence — directly relevant to the cloud release cycle and vendor relationship considerations discussed under Cloud Release Cycles and Regression Readiness

#### SOC 2 Report Types

| Report Type | Coverage | Typical Use Case |
| --- | --- | --- |
| Type I | Control design effectiveness at a single point in time | Initial assurance snapshot, often a precursor to Type II |
| Type II | Control operating effectiveness over a defined period (typically 6-12 months) | Stronger assurance, generally preferred by customers performing vendor due diligence |

**Key Points**

- Type II reports directly parallel the operating effectiveness testing concept discussed under Sarbanes Oxley and Internal Controls, applying similar evidentiary rigor (sampling, evidence collection) but scoped to the Trust Service Criteria rather than financial statement assertions
- For organizations using cloud/SaaS ERP platforms, the vendor's SOC 2 Type II report is typically the primary due diligence artifact for assessing the vendor's control environment, since the customer organization generally lacks direct audit access to the vendor's internal infrastructure and operations

### Comparative Framework

| Dimension | ISO 27001 | SOC 2 |
| --- | --- | --- |
| Nature | Certifiable management system standard | Attestation report (not a certification) |
| Geographic origin/recognition | International | Primarily U.S.-originated, increasingly recognized internationally |
| Scope flexibility | Organization defines ISMS scope | Organization selects applicable Trust Service Criteria |
| Output | Certificate (pass/fail against standard) | Auditor's report with detailed findings, not a simple pass/fail |
| Renewal cycle | 3-year certification with annual surveillance | Typically renewed annually (report covers a defined period) |
| Primary use case | Demonstrates comprehensive security management system | Demonstrates specific control operation, often for vendor/customer due diligence |

**Key Points**

- Many organizations, particularly SaaS vendors serving both international and U.S. markets, pursue both frameworks simultaneously given their differing geographic recognition and use cases, leveraging substantial control overlap between the two to reduce duplicate compliance effort
- Neither framework is mutually exclusive with SOX compliance (see Sarbanes Oxley and Internal Controls) — a publicly traded company operating a SaaS ERP platform may pursue SOX compliance for its own financial reporting while also obtaining SOC 2 reports to satisfy its customers' vendor due diligence requirements, with substantial control overlap (particularly around ITGC domains) reducing the incremental effort of pursuing multiple frameworks concurrently

### ERP/MRP-Specific Control Mapping

**Key Points**

- **Access Control Domain**: Both frameworks require documented access management controls directly corresponding to the Role Based Access Control and Authorization Concepts and Segregation of Duties disciplines established earlier in this chapter
- **Change Management Domain**: Both frameworks require controlled, documented change processes mapping directly to Incident, Problem, and Change Management Using ITIL, with particular attention to production configuration changes affecting planning-critical or financially significant functionality
- **Operations Security / Availability**: SOC 2's Availability criterion and ISO 27001's operations security domain both address business continuity and disaster recovery capability, directly relevant to the batch job monitoring and computer operations controls discussed under IT General Controls and Application Controls, and to sustaining MRP regeneration reliability specifically
- **Audit Logging**: Both frameworks require audit trail and monitoring capability directly corresponding to Audit Trails and Change Logs, since demonstrating control operation to an external auditor depends on the same evidentiary infrastructure

### Vendor Due Diligence for Cloud/SaaS ERP

**Key Points**

- Organizations evaluating or operating a cloud/SaaS ERP platform should request and review the vendor's current SOC 2 Type II report (and ISO 27001 certification, where applicable) as a standard component of vendor risk assessment, examining not only whether a report exists but its specific scope, any noted exceptions or findings, and management's response to identified issues
- A SOC 2 report's Complementary User Entity Controls (CUEC) section specifies controls the customer organization is expected to independently implement for the vendor's control environment to be fully effective — reviewing and implementing applicable CUECs is a customer-side responsibility often overlooked in vendor due diligence, representing a gap where the vendor's control effectiveness assumption is not actually validated by the customer's own practice
- Given the vendor-controlled release cadence discussed under Cloud Release Cycles and Regression Readiness, an organization's ongoing vendor security posture monitoring should include periodic review of updated SOC 2 reports (typically issued annually) rather than treating initial due diligence as a one-time assessment

### Governance and Ownership

| Responsibility | Typical Owner |
| --- | --- |
| ISMS/framework program ownership | CISO or dedicated information security function |
| Control implementation for ERP/MRP-relevant domains | IT/Security function, often coordinated through the Center of Excellence |
| Internal audit and readiness assessment | Internal audit, often coordinated with the SOX compliance program given control overlap |
| Vendor SOC 2/ISO 27001 report review (for cloud/SaaS platforms) | IT/Security or vendor risk management function |
| External certification/audit coordination | Information security function, working with external certification body or audit firm |

**Key Points**

- Given the substantial control domain overlap with SOX ITGC requirements discussed earlier, mature organizations frequently coordinate ISO 27001/SOC 2 compliance activity with SOX ITGC testing to reduce duplicative evidence collection and control documentation effort, recognizing that access management, change management, and audit logging controls largely serve multiple compliance frameworks simultaneously
- MRP/planning-specific risk assessment input remains valuable within the broader ISO 27001 risk assessment process, ensuring that planning-critical data and process risks (unauthorized modification of planning parameters, disruption to MRP regeneration availability) receive appropriate consideration alongside more generically defined information security risks

**Example**

An organization evaluating a new cloud MRP module add-on requests the vendor's SOC 2 Type II report as part of due diligence. Review of the report identifies the Security and Availability Trust Service Criteria in scope, with no significant exceptions noted, but flags several Complementary User Entity Controls the organization is expected to implement — including a specific requirement that the customer organization maintain its own access review process for users provisioned into the vendor's system, directly reinforcing (rather than replacing) the periodic access certification discipline discussed under Role Based Access Control. The organization's information security function documents this CUEC alongside its existing access review process, confirming the vendor's control effectiveness assumption is genuinely supported by the organization's own practice rather than left as an unverified assumption.

**Conclusion**

ISO 27001 and SOC 2 provide complementary, widely recognized frameworks for establishing and independently validating information security control effectiveness, with substantial overlap in the underlying control domains — access management, change management, operations security, and audit logging — already established throughout this chapter's other topics. For organizations operating or evaluating cloud/SaaS ERP platforms specifically, vendor SOC 2 and ISO 27001 assurance artifacts represent an essential due diligence input, with particular attention warranted to Complementary User Entity Controls that specify the customer organization's own responsibility for the vendor's control environment to function as intended.

**Related Topics**

- IT General Controls and Application Controls
- Sarbanes Oxley and Internal Controls
- Audit Trails and Change Logs
- Governance, Risk, and Compliance Tools
- Cloud Release Cycles and Regression Readiness