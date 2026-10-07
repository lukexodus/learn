## ISO/IEC 27001 Alignment with OT

### Overview

ISO/IEC 27001 is an international standard specifying requirements for establishing, implementing, maintaining, and continually improving an **Information Security Management System (ISMS)**. It is management-system-focused rather than technical-control-focused, meaning it defines *how an organization should manage* security risk (governance, processes, continual improvement) rather than prescribing specific technical safeguards. Because Operational Technology environments have historically been governed by engineering rather than IT security functions, aligning ISO/IEC 27001's ISMS approach with OT requires deliberate scoping and interpretation decisions.

### ISO/IEC 27001 Structure

**Key Points**

- Built on the Plan-Do-Check-Act (PDCA) continual improvement cycle
- Clauses 4–10 specify mandatory ISMS requirements: Context of the Organization, Leadership, Planning, Support, Operation, Performance Evaluation, Improvement
- **Annex A** (referencing ISO/IEC 27002 for implementation guidance) provides a catalog of controls — 93 controls in the 2022 revision, organized into four themes: Organizational, People, Physical, Technological (a restructure from the 14-domain layout in the 2013 edition)
- Certification is achieved by an accredited third party auditing conformance to Clauses 4–10 and the applicability of Annex A controls via a **Statement of Applicability (SoA)**

```mermaid
flowchart TD
    PLAN["Plan (svg_diagram)<br/>Risk Assessment, SoA, Objectives"]
    DO["Do<br/>Implement Controls & Treatment Plan"]
    CHECK["Check<br/>Internal Audit, Monitoring, Review"]
    ACT["Act<br/>Corrective Action, Continual Improvement"]

    PLAN --> DO --> CHECK --> ACT --> PLAN
```

### Why Direct Application to OT Is Insufficient

ISO/IEC 27001 was written from an information-security (data confidentiality/integrity/availability of information) perspective. OT introduces priorities the base standard does not natively address:

| Gap Area | ISO/IEC 27001 Base Assumption | OT Requirement |
| --- | --- | --- |
| Risk priority | CIA — Confidentiality first | AIC/safety — Availability and physical safety first |
| Asset scope | IT hardware, applications, data | PLCs, RTUs, safety systems, physical process equipment |
| Risk assessment method | Generic asset-based (ISO/IEC 27005) | Consequence-driven, including safety/environmental impact |
| Patching (Annex A 8.8) | Timely patch application expected | Patching constrained by validated change windows, vendor certification |
| Physical/logical boundary | Corporate network segmentation | Purdue Model zones, air-gapped or unidirectional links |

This is why ISO/IEC 27001 is typically **not applied to OT in isolation** — it is either scoped to explicitly exclude/include OT with tailored controls, or supplemented by **ISO/IEC TR 27019** (originally for energy utilities, providing OT-specific control interpretation) or IEC 62443.

### ISO/IEC 27019: The OT-Relevant Extension

- ISO/IEC TR 27019 provides guidance for information security management specific to the **energy utility industry**, extending ISO/IEC 27002 controls with process control system considerations
- Adds guidance on topics such as protection of process control domains, safety instrumented systems, and legacy system handling that base ISO/IEC 27002 does not address
- [Inference] Organizations outside the energy sector (e.g., manufacturing, water/wastewater) sometimes still reference 27019 informally for its OT-specific interpretive guidance even though it was written with energy utilities as the primary audience, since equivalent generic OT annexes are not otherwise present in the 27001/27002 family.

### Practical Alignment Approach for OT

#### 1. Scope Definition (Clause 4.3)

- Organizations must explicitly define ISMS scope: whether OT is **included**, **excluded**, or handled under a **separate OT-specific ISMS**
- A common pattern is a single overarching ISMS scope statement that explicitly incorporates OT environments as an asset class, with a dedicated risk treatment methodology for that class

#### 2. Risk Assessment (Clause 6.1.2, informed by ISO/IEC 27005)

- Base ISO/IEC 27005 risk methodology (likelihood × impact against confidentiality/integrity/availability) is extended in OT contexts to weight **availability and safety consequence** far more heavily than confidentiality
- Risk assessments commonly incorporate a **consequence-of-loss** methodology aligned with IEC 62443-3-2 rather than pure asset-value-based scoring

#### 3. Statement of Applicability (SoA) Tailoring

- Annex A controls are mapped against OT reality; some controls require **compensating controls** rather than direct implementation (e.g., 8.8 Management of Technical Vulnerabilities — a legacy PLC that cannot be patched requires network isolation and monitoring as compensating measures, documented in the SoA justification)
- Physical security controls (Annex A, "Physical" theme) frequently map directly to existing plant physical security programs, requiring integration rather than duplication

#### 4. Control Mapping to IEC 62443

**Example**

A crosswalk approach commonly used in practice:

| ISO/IEC 27001 Annex A Control | IEC 62443 Equivalent |
| --- | --- |
| A.5.7 Threat intelligence | SR 6.2 (Continuous monitoring), IEC 62443-2-1 |
| A.8.9 Configuration management | IEC 62443-2-3 (Patch management), IEC 62443-3-3 SR 7 |
| A.8.20 Networks security | IEC 62443-3-3 zones/conduits (FR 5 — Restricted Data Flow) |
| A.5.19–5.23 Supplier relationships | IEC 62443-2-4 (Service provider requirements), IEC 62443-4-1 (Secure development) |

### Certification Considerations in OT

- Organizations pursuing ISO/IEC 27001 certification that includes OT scope must ensure auditors have relevant competence to assess OT-specific compensating controls — a generic IT auditor may not correctly evaluate risk treatment decisions unique to industrial environments
- It is common for organizations to certify the **enterprise/IT ISMS** under ISO/IEC 27001 while managing OT security maturity separately via IEC 62443 conformance or NIST CSF Profiles, then documenting the interface/boundary between the two programs as part of the ISMS scope statement — this avoids forcing OT into an audit framework not designed for it while still demonstrating governance linkage

### Integration with Broader Framework Landscape

```mermaid
flowchart LR
    ISMS["ISO/IEC 27001 (svg_diagram)<br/>Enterprise ISMS Governance"]
    CSF["NIST CSF<br/>Risk Communication Layer"]
    IEC["IEC 62443<br/>OT Technical Controls"]
    TR["ISO/IEC TR 27019<br/>Energy OT Control Guidance"]

    ISMS -->|scopes and governs| CSF
    ISMS -->|references for OT controls| TR
    CSF -->|maps subcategories to| IEC
    TR -->|informs Annex A tailoring for| ISMS
```

### Conclusion

ISO/IEC 27001 provides a robust, auditable management-system backbone for organizational cybersecurity governance, but its Annex A controls and underlying CIA-oriented risk model require deliberate reinterpretation before being applied to OT environments. Effective alignment typically involves scoping decisions at the ISMS level, consequence-driven risk assessment tailored to safety and availability priorities, use of ISO/IEC TR 27019 or equivalent OT interpretive guidance, and a documented crosswalk to a technically prescriptive OT standard such as IEC 62443 to fill the gap between ISO/IEC 27001's "what" and OT's specific "how."

**Related Topics**

- ISO/IEC 27005 Risk Assessment Methodology Applied to OT
- IEC 62443-3-2 Risk Assessment for System Design
- Statement of Applicability (SoA) Development for Hybrid IT/OT Scope
- Compensating Controls for Unpatchable Legacy OT Assets
- ISO/IEC TR 27019 Deep Dive for Energy Utilities
- Auditor Competence Requirements for OT-Inclusive ISMS Certification
- Crosswalking ISO/IEC 27001 Annex A to NIST SP 800-53 ICS Overlay