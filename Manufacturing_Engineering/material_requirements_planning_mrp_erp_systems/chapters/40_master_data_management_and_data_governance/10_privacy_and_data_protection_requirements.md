## Privacy and Data Protection Requirements


### Overview

Privacy and data protection requirements govern how personal data — information relating to an identified or identifiable individual — is collected, processed, stored, and retained within ERP/MRP systems. Unlike the general master data quality and governance disciplines covered earlier, privacy regulation is externally imposed and legally binding, with significant financial and operational penalties for non-compliance. This is directly relevant to ERP master data because the Customer, Vendor, and Employee domains discussed earlier routinely contain personal data (contact names, addresses, bank details, national ID numbers), which places substantial portions of ordinary master data under active regulatory scope.

### Why This Intersects Directly with ERP Master Data

**Key Points**

- Customer master records (contact names, phone numbers, delivery addresses) and Employee master records (national ID, bank details, home address) are personal data by definition under most privacy frameworks.
- Vendor master records containing named individual contacts (rather than only corporate entities) also fall under personal data scope.
- Because master data is distributed across multiple systems via the integration architectures and hub patterns already discussed, a privacy obligation (e.g., a deletion request) triggered against one record can require coordinated action across every downstream system that received a synchronized copy — not just the system of record.

### GDPR: The Reference Framework

The EU's General Data Protection Regulation is the most comprehensive and widely referenced data protection regulation, and its structure is commonly used as the template other jurisdictions' laws are compared against. GDPR governs how organizations collect, process, store, and share personal data of individuals within the EU, and applies to the processing of personal data wherever the data subject is in the EU or EEA — regardless of where the processing organization itself is located.

#### The Seven Core Principles (GDPR Article 5)

| Principle | Meaning | ERP Master Data Implication |
| --- | --- | --- |
| Lawfulness, fairness, transparency | A valid legal basis must exist for processing, and processing must be transparent to the individual | Customer/vendor onboarding must document the lawful basis for capturing personal contact data |
| Purpose limitation | Data collected for one purpose cannot be repurposed arbitrarily | Personal data captured for order fulfillment cannot be silently repurposed for unrelated marketing without a new basis |
| Data minimization | Only the data actually needed should be collected | Master data fields capturing personal detail beyond operational necessity increase compliance exposure without business benefit |
| Accuracy | Personal data must be accurate and kept up to date | Directly reinforces the accuracy dimension already covered under data quality metrics |
| Storage limitation | Personal data should not be retained longer than necessary | Directly intersects with the retention schedules covered under data lifecycle/archiving — here as a *maximum*, not a minimum |
| Integrity and confidentiality | Appropriate technical/organizational safeguards must protect data from unauthorized access, loss, or destruction | Access control design on Customer/Employee master data views |
| Accountability | The organization must be able to demonstrate compliance with all the above on demand | Requires documented governance processes, not just technical controls |

**Key Points**

- The storage limitation principle directly conflicts, in scope, with the financial/tax retention *minimums* discussed under data lifecycle and archiving — reconciling a legally mandated minimum retention (e.g., 7 years for tax records) against a privacy-driven maximum retention typically requires anonymizing or pseudonymizing the personal-data components of a record while retaining the transactional/financial data itself.
- Under the accountability principle, being able to *prove* compliance — via documented records, technical and organizational measures (TOMs), and audit trails — is treated as a distinct obligation from simply being compliant in practice; this is why the metadata/lineage capabilities discussed earlier become directly relevant to privacy compliance, not just data quality.

#### Data Subject Rights

GDPR grants data subjects several enforceable rights that organizations must be operationally ready to honor, with defined response deadlines rather than aspirational goals.

```mermaid
flowchart TD
    A[Data Subject Rights (svg_diagram)] --> B[Right to Access]
    A --> C[Right to Rectification]
    A --> D[Right to Erasure]
    A --> E[Right to Portability]
    A --> F[Right to Object]
    A --> G[Rights re: Automated Decision-Making]
```



```
- **Right to Access**: individuals can request a copy of the personal data held about them; organizations have one month to respond to a Subject Access Request (SAR), extendable to three months in complex cases.
- **Right to Rectification**: if data is inaccurate, individuals can request correction — this is operationally the same mechanism as the change-workflow processes covered under master data creation and approval workflows, but triggered by the data subject rather than an internal steward.
- **Right to Erasure ("Right to Be Forgotten")**: individuals can request deletion of their data in specific circumstances, such as when consent is withdrawn and no other legal basis for processing exists.
- **Right to Portability**: in certain cases, individuals can request their data in a machine-readable format to transfer it to another provider.
- **Right to Object**: individuals can object to processing based on legitimate interests or direct marketing.

**Key Points**
- The right to erasure creates a direct operational tension with archiving and retention policy: a customer's erasure request cannot simply be honored if the customer's transaction history is still within a legally mandated financial retention period — this is precisely the reconciliation scenario flagged under data lifecycle management, where personal identifiers may need to be anonymized while the underlying transactional record is retained.
- Fulfilling a SAR against a master data hub-and-spoke landscape (as covered earlier) requires querying every downstream system that received a copy of the individual's data, not just the golden record in the hub — incomplete downstream discovery is a common source of incomplete or late SAR responses.

#### Enforcement and Penalties

Non-compliance carries substantial financial exposure: more serious infringements (violations involving consent, data subject rights, and international data transfers) carry fines of up to €20 million or 4% of global annual turnover for the preceding year, whichever is higher. Aside from financial penalties, supervisory authorities can also impose corrective actions including formal reprimands and restrictions on data processing.

[Unverified] Aggregate cumulative GDPR enforcement figures and individual case penalty amounts continue to evolve; specific figures should be verified against current regulatory sources rather than treated as static.

### Controller vs. Processor Distinction

- **Data Controller**: the organization that determines the purpose and means of processing personal data — if an organization decides what data to collect and why, it is the controller.
- **Data Processor**: an organization that processes data on behalf of a controller, such as a cloud hosting provider or a third-party analytics platform.

**Key Points**
- Both roles carry compliance obligations, though the controller generally carries the heavier accountability burden.
- This distinction is directly relevant to ERP hosting and SaaS-delivered APS/MDM platforms discussed earlier: when an organization's ERP or master data hub is cloud-hosted by a third party, that vendor is typically a processor, and a Data Processing Agreement (DPA) governing the vendor's obligations is a standard required control.

### Beyond GDPR: Other Frameworks

**Key Points**
- Other jurisdictions maintain their own frameworks with broadly analogous principles but differing specifics (thresholds, exact rights, enforcement bodies) — e.g., US state-level privacy laws (California's CCPA/CPRA and similar state statutes), Brazil's LGPD, and various Asia-Pacific national frameworks.
- Multi-jurisdictional ERP landscapes must reconcile these differing requirements, often by applying the strictest applicable standard globally as a practical simplification, rather than maintaining separate compliance logic per region within the same master data domain.
- [Unverified] The exact number and specific requirements of active regional privacy frameworks change over time as new jurisdictions adopt legislation; current status should be verified against up-to-date regulatory tracking sources for any specific jurisdiction in scope.

### Technical and Organizational Measures (TOMs) in ERP Context

```mermaid
flowchart TD
    A[Privacy Requirement (svg_diagram)] --> B[Access Control: Field-Level Masking]
    A --> C[Encryption at Rest and in Transit]
    A --> D[Audit Logging of Personal Data Access]
    A --> E[Data Minimization in Field Design]
    A --> F[Consent/Lawful-Basis Tracking]
    A --> G[Cross-System Discovery for SAR/Erasure]
```
```

- **Field-level access control**: restricting which roles can view sensitive personal data fields (e.g., an employee's national ID) independent of broader table/object access, often requiring more granular authorization design than standard transactional access control provides.
- **Encryption**: personal data fields at rest and in transit, particularly for financially or medically sensitive attributes.
- **Audit logging**: who accessed or changed personal data fields and when — this connects directly to the administrative metadata category covered earlier.
- **Consent/lawful-basis tracking**: recording which lawful basis applies to a given personal data element, since different fields captured from the same individual may rest on different legal grounds (contractual necessity for a delivery address vs. consent for marketing communications).
- **Cross-system discovery tooling**: the ability to locate every instance of a given individual's personal data across the ERP, hub, APS, and any downstream reporting systems — a direct application of the lineage/metadata capabilities discussed previously.

### Privacy-by-Design in Master Data Governance

**Key Points**

- Embedding privacy requirements into the creation/approval workflows already covered — rather than treating privacy as a separate bolt-on review — is the practical implementation of "privacy by design": e.g., a new customer master creation workflow can require lawful-basis selection as a mandatory field at point of entry, rather than reconstructing that determination retroactively.
- Data minimization at the field-design stage (only including personal data fields genuinely required for operational purposes) reduces downstream compliance surface area more effectively than remediation after the fact — directly analogous to the "prevention over detection" principle discussed under master data creation workflows.
- Privacy considerations should be an explicit criterion in the RACI/governance council structure discussed earlier (e.g., involving a Data Protection Officer or equivalent role in domain governance decisions for Customer and Employee master data), not a separate, disconnected compliance function.

### Common Pitfalls

**Key Points**

- Treating privacy compliance as a one-time legal/IT project rather than an ongoing operational capability embedded in master data governance workflows.
- Failing to account for downstream system propagation when fulfilling erasure or access requests, leaving personal data present in APS, reporting, or hub-distributed copies even after the source system record is addressed.
- Applying financial/tax retention minimums and privacy retention maximums as if they were independent, unrelated policies rather than reconciling them per data category (typically via anonymization of personal identifiers within an otherwise-retained record).
- Capturing more personal data in master data fields than operationally necessary, expanding compliance exposure without corresponding business value.
- Underestimating the field-level access control granularity required — standard object-level ERP authorization is often insufficiently granular for personal data protection requirements on its own.
- Assuming a single jurisdiction's framework (e.g., GDPR) covers all compliance obligations for a multi-national customer/employee base, when other regional frameworks may impose distinct or conflicting requirements.

### Related Topics

- Data Processing Agreements (DPAs) and controller/processor obligations for SaaS ERP/APS hosting
- Subject Access Request (SAR) fulfillment workflows across hub-and-spoke master data landscapes
- Anonymization and pseudonymization techniques for reconciling retention minimums and maximums
- Field-level access control and data masking design in ERP authorization models
- Data Protection Officer (DPO) role and integration into master data governance councils
- Multi-jurisdictional privacy framework comparison (GDPR, CCPA/CPRA, LGPD, and others)