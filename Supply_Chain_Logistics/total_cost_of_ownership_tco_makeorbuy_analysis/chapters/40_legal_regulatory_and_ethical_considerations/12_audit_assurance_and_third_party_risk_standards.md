## Audit, Assurance, and Third Party Risk Standards


### Overview

Audit, assurance, and third-party risk standards form the control framework organizations use to verify that Total Cost of Ownership (TCO) estimates and Make-or-Buy decisions rest on trustworthy financial, operational, and vendor data. In outsourcing and procurement contexts, an organization's own cost model is only as reliable as the third-party attestations, audit reports, and risk assessments underpinning the "Buy" side of the analysis.

### Core Standards Landscape

**SOC 1, SOC 2, and SOC 3 (SSAE 18 / AT-C 320, AICPA)**

- SOC 1 reports address controls relevant to a vendor's impact on the client's financial reporting (relevant to TCO cost-data integrity).
- SOC 2 reports assess controls across security, availability, processing integrity, confidentiality, and privacy (the "Trust Services Criteria") — critical when Buy options involve cloud or SaaS providers.
- SOC 3 is a public-facing summary of SOC 2 results, useful for high-level vendor shortlisting before deeper due diligence.
- Reports are issued as **Type I** (design of controls at a point in time) or **Type II** (operating effectiveness over a period, typically 6–12 months). Type II is materially more valuable for Make-or-Buy risk scoring because it demonstrates sustained control performance, not just documented intent.

**ISO/IEC 27001 and ISO/IEC 27701**

- ISO 27001 certifies an Information Security Management System (ISMS); ISO 27701 extends this to privacy information management.
- Certification implies a certified body has audited the vendor's ISMS against Annex A controls, but certification scope statements must be checked — a narrow scope (e.g., one data center) does not cover an entire vendor offering.

**ISAE 3402 / ISAE 3000**

- International equivalents to SSAE 18, used for cross-border vendor assurance where the client organization operates outside the US. ISAE 3000 applies to non-financial assurance engagements (e.g., sustainability, cybersecurity) and is increasingly cited in ESG-linked TCO models.

**NIST SP 800-53 / NIST Cybersecurity Framework (CSF)**

- Not certifications per se, but common control baselines against which third-party risk questionnaires are mapped, especially for US government-adjacent LGU (Local Government Unit) or public sector procurement, as is relevant to systems like document management platforms serving municipal government.

**PCI DSS**

- Mandatory when a Buy option processes, stores, or transmits payment card data — relevant if a document management or e-governance platform later integrates fee payment modules.

### Third-Party Risk Management (TPRM) Frameworks

**NIST SP 800-161 (Cyber Supply Chain Risk Management)**

- Provides a lifecycle model for assessing and monitoring the risk that a vendor, subcontractor, or software dependency introduces into the client's environment — directly informs the "hidden cost" layer of TCO (breach remediation, compliance penalties, business continuity risk).

**ISO 27036**

- Specifically addresses information security in supplier relationships, offering a structured approach to vendor risk categorization by criticality tier.

**Shared Assessments SIG (Standardized Information Gathering) Questionnaire**

- A widely adopted standardized due-diligence questionnaire that reduces duplicated audit effort across multiple client organizations assessing the same vendor.

### Mapping Standards to TCO/Make-or-Buy Decision Points

$$TCO_{Buy} = C_{contract} + C_{integration} + C_{compliance} + C_{residual\ risk}$$

Where $C_{compliance}$ includes audit and certification maintenance costs passed through by the vendor (directly or indirectly via pricing), and $C_{residual\ risk}$ is the expected cost of control gaps identified in SOC 2 exceptions, audit qualifications, or unremediated findings.

```mermaid
flowchart TD
    A[Vendor Shortlist] --> B{Request Audit Artifacts}
    B --> C[SOC 2 Type II Report]
    B --> D[ISO 27001 Certificate + Scope Statement]
    B --> E[TPRM Questionnaire Response]
    C --> F{Exceptions or Qualified Opinion?}
    D --> F
    E --> F
    F -->|Yes| G[Adjust Residual Risk Cost in TCO]
    F -->|No| H[Baseline Risk Cost]
    G --> I[Make-or-Buy Recommendation]
    H --> I
```

### Key Points

- **Type I vs. Type II distinction** materially changes the confidence level assignable to a vendor's control claims; Type I should be treated as a weaker signal in risk-adjusted TCO.
- **Scope statements** in ISO certifications and SOC reports must be read in full — a certification covering only a subset of infrastructure does not extend assurance to the entire service being procured. [Inference: organizations frequently over-generalize certification scope during vendor evaluation, inflating perceived assurance.]
- **Right-to-audit clauses** in vendor contracts are a control mechanism that shifts some assurance cost from continuous monitoring to contractual enforcement — their presence or absence should be an explicit TCO risk variable.
- **Subcontractor/fourth-party risk** (a vendor's own vendors) is frequently underweighted in Make-or-Buy analysis but is explicitly addressed in NIST SP 800-161 and ISO 27036.
- For **public sector procurement** (e.g., government or LGU-facing systems), audit requirements may be layered with jurisdiction-specific data sovereignty and records-retention regulations in addition to the standards above; these add a compliance cost dimension distinct from generic commercial vendor risk.

### Example

A municipal document management system evaluating a cloud storage vendor for the Buy option would request: (1) a current SOC 2 Type II report covering Security and Availability criteria, (2) the ISO 27001 Statement of Applicability with scope covering the specific data center region, and (3) a completed SIG questionnaire addressing data residency and subcontractor use. A qualified opinion or unremediated exception in the SOC 2 report — for instance, around access-control testing — would raise the $C_{residual\ risk}$ term in the TCO model, potentially shifting the analysis toward a Make (in-house) decision or toward a different vendor.

### Related Topics

- Vendor Contract Risk Clauses (SLAs, right-to-audit, indemnification)
- Data Sovereignty and Records Retention Regulations for Public Sector Systems
- Continuous Controls Monitoring vs. Point-in-Time Audit
- Fourth-Party (Subcontractor) Risk Aggregation
- ESG and Sustainability Assurance in Vendor Selection (ISAE 3000)