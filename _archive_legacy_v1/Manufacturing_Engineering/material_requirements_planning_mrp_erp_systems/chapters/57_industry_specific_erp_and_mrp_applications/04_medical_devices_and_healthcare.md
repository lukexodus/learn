## Medical Devices and Healthcare


### Conceptual Foundations

Medical Device manufacturing ERP/MRP requirements share substantial regulatory DNA with pharmaceutical manufacturing — GMP-equivalent quality system regulation, batch/lot traceability, electronic records validation — but differ in critical structural ways driven by the device industry's predominantly **discrete manufacturing** nature (assembled hardware/electromechanical products rather than formulated batch chemistry), **risk-classification-driven regulatory rigor** that scales requirements to device risk level, and **Unique Device Identification (UDI)** requirements that parallel but are architecturally distinct from pharmaceutical serialization. Where pharma ERP centers on batch quality release, medical device ERP centers on **design control traceability** — the ability to trace a manufactured unit's conformance back through design inputs, verification, and validation activities, not merely back through raw material lots.

### Risk-Based Regulatory Classification

Most medical device regulatory regimes (FDA device classification in the US, EU Medical Device Regulation classification, and broadly harmonized equivalents) classify devices by risk level, with regulatory and quality system rigor scaling accordingly:

| Class | Risk Level | Example | Typical Regulatory Burden |
| --- | --- | --- | --- |
| **Class I** | Low risk | Bandages, non-electric wheelchairs | Minimal premarket requirements, general controls |
| **Class II** | Moderate risk | Infusion pumps, surgical instruments | Premarket clearance typically required, more extensive quality system controls |
| **Class III** | High risk (life-sustaining/supporting or significant injury risk) | Implantable pacemakers, heart valves | Most rigorous premarket approval and quality system requirements |

This risk-tiering has direct ERP implications: master data must carry device classification as a governing attribute that determines which quality workflows, documentation requirements, and traceability granularity apply to a given item — a Class III implantable component requires materially more rigorous ERP-enforced controls (design history linkage, full device history record completeness, stricter change control) than a Class I disposable item, even though both may be manufactured on the same production floor within the same ERP instance.

### Design Control and Design History File Traceability

A defining requirement largely unique to medical devices (relative to pharma's batch-genealogy focus or automotive's as-built configuration focus) is **design control** traceability — regulatory requirement (in the US, under the Quality System Regulation / QSR, increasingly harmonized toward ISO 13485-aligned Quality Management System requirements) that a device's design process itself be documented and traceable, and that manufactured units be traceable back to the specific, approved design that governed their production.

```mermaid
flowchart TB
    UN[User Needs] --> DI[Design Inputs - Requirements Specification]
    DI --> DO[Design Outputs - Drawings, Specifications, BOM]
    DO --> DV[Design Verification - Does output meet input?]
    DV --> DVAL[Design Validation - Does device meet user needs?]
    DVAL --> DHF[Design History File]
    DHF --> DMR[Device Master Record - Manufacturing Specifications]
    DMR --> DHR[Device History Record - As-Built per Unit/Lot]
    DHR --> TRACE[Traceable to Governing Design Revision]
```

**Design History File (DHF)**: The complete record of the design process — requirements, design reviews, verification/validation results, design changes — for a given device design.

**Device Master Record (DMR)**: The compiled specifications (BOM, routing, manufacturing procedures, acceptance criteria) that constitute "how to build" the device as designed — directly analogous to a pharma Master Batch Record but for discrete/electromechanical assembly rather than formulation, and is the artifact typically most directly reflected in ERP BOM/routing master data.

**Device History Record (DHR)**: The as-built record for a specific manufactured unit or lot, demonstrating it was built according to the DMR — the device-industry equivalent of the pharma Electronic Batch Record, capturing actual manufacturing and test results against DMR-specified requirements.

This DHF → DMR → DHR traceability chain must be maintained such that, given a manufactured unit's identifier, an organization can trace back not only to its manufacturing lot/serial data (DHR) but ultimately to the specific approved design revision (DMR, tied to DHF) that governed it — relevant when a design change occurs mid-production-life and different serial number ranges were built to different design revisions, structurally similar to the aerospace effectivity-based BOM pattern.

### Quality Management System Integration (ISO 13485 / QSR)

Medical device ERP quality module configuration is typically built around **ISO 13485** (the medical-device-specific quality management standard, broadly analogous to but distinct from pharma GMP frameworks and from AS9100 in aerospace) or equivalent regulatory quality system requirements:

- **CAPA (Corrective and Preventive Action) workflow integration**: Nonconformances identified in production, complaints, or post-market surveillance must trigger formal CAPA investigation and resolution workflows, with the ERP's quality module tracking CAPA status, root cause, and effectiveness verification — often linked back to specific device lots/serial numbers and, where design-related, back to the DHF
- **Supplier quality management**: Given medical devices' reliance on purchased components and, in many cases, contract manufacturing, supplier qualification, incoming inspection, and supplier corrective action tracking are typically more tightly integrated into core procurement workflows than in less regulated sectors
- **Post-market surveillance and complaint handling**: Regulatory requirements for tracking and, where thresholds are met, reporting adverse events/complaints associated with fielded devices require ERP or adjacent quality systems to maintain traceable linkage between a field complaint and the specific manufactured lot/serial number and its DHR

### Unique Device Identification (UDI)

Most major regulatory jurisdictions require **Unique Device Identification (UDI)** — a standardized identifier (device identifier plus, often, production identifiers such as lot/serial number and expiration date) applied to device labeling and submitted to regulatory UDI databases, intended to improve device traceability, adverse event reporting accuracy, and recall effectiveness.

[Unverified] Specific UDI regulatory requirements, database systems (e.g., the FDA's GUDID in the US, EUDAMED in the EU), and compliance timelines vary by jurisdiction and risk class, and continue to evolve; the following describes the general architectural pattern rather than a jurisdiction-specific current compliance summary.

ERP implications of UDI:

- Item master data must support the structured UDI data elements (device identifier, and variable production identifiers such as lot number, serial number, expiration date, manufacture date) as governed attributes, not free-text labeling data
- UDI assignment and label generation must integrate with production/packaging execution, ensuring the correct UDI (tied to the correct lot/serial and expiration data) is applied at the point of packaging
- Regulatory UDI database submission (where required) typically requires structured data export/integration from the ERP's item and production master data to the relevant regulatory database, keeping regulatory records synchronized with actual product master data changes

```mermaid
flowchart LR
    ITEM[Item Master - Device Identifier] --> PROD[Production Order]
    PROD --> LOT[Lot/Serial Assignment]
    LOT --> UDI[UDI Generated - DI + PI: Lot, Serial, Exp Date]
    UDI --> LABEL[Applied to Device Label/Packaging]
    UDI --> SUBMIT[Submitted to Regulatory UDI Database]
    UDI --> DHR[Linked to Device History Record]
```

### Combination Products and Cross-Regulatory Complexity

Some products (e.g., a drug-device combination such as a pre-filled injector, or a device incorporating biological material) are regulated as **combination products**, subject to overlapping device and pharmaceutical (or biologic) regulatory frameworks simultaneously. This creates a distinctive ERP challenge: the product's manufacturing and quality data must satisfy both device-style design control/DHR traceability and pharma-style batch quality release/genealogy requirements concurrently, often requiring the ERP's quality and traceability data model to be flexible enough to support both paradigms for a single product line — an integration challenge not present for organizations manufacturing purely one product type or the other.

### Key Points

- Medical device ERP is distinguished by design control traceability (DHF → DMR → DHR) — tracing manufactured units back to the governing approved design, not merely back through material lots.
- Risk-based device classification (Class I/II/III or regional equivalents) should govern which quality workflows and traceability granularity apply to a given item within the same ERP instance, scaling rigor to actual risk rather than applying uniform controls.
- Device Master Record and Device History Record are the device-industry structural analogs to pharma's Master Batch Record and Electronic Batch Record, adapted for discrete/electromechanical manufacturing rather than batch formulation.
- Unique Device Identification (UDI) requires item master data to carry structured, governed identifier attributes and integrates with production/packaging execution and, where mandated, regulatory database submission.
- CAPA workflow integration linking nonconformances, complaints, and post-market surveillance data back to specific device lots/serials and design records is a core ISO 13485/QSR-driven ERP quality requirement.
- Combination products requiring both device-style and pharma-style traceability paradigms simultaneously represent a distinctive cross-regulatory ERP data-model integration challenge.

### Sector-Specific Challenges

- **Design change impact traceability**: When an engineering change occurs to an in-production device, precisely identifying which manufactured units were built under which design revision (relevant for both regulatory compliance and potential recall scoping) requires disciplined effectivity management structurally similar to aerospace practice, but layered onto typically higher-volume, more standardized production than aerospace's low-volume model.
- **Software as a Medical Device (SaMD) and embedded software traceability**: [Inference] Increasing device software content (embedded firmware, companion software applications) introduces a parallel software version traceability requirement, analogous to the automotive software-defined-vehicle challenge, that many device-industry ERP configurations — historically oriented around hardware/BOM traceability — are still maturing to handle as rigorously as physical component traceability.
- **Global regulatory divergence**: Differing device classification schemes, UDI database requirements, and quality system expectations across major regulatory jurisdictions require multinational device manufacturers to maintain ERP master data and workflows capable of satisfying multiple, not fully harmonized, regulatory regimes for products sold in multiple markets.
- **Contract manufacturing quality oversight**: Given substantial reliance on contract manufacturers in the device industry, maintaining DHR-equivalent traceability and quality data integrity when manufacturing execution occurs outside the brand owner's own ERP instance requires robust data integration or quality agreement-driven data-sharing architecture between the brand owner and contract manufacturer systems.

### Related Topics

- Design History File / Device Master Record / Device History Record system architecture
- CAPA workflow design and post-market surveillance integration
- UDI database integration (GUDID, EUDAMED, and regional equivalents)
- ISO 13485 quality management system configuration in ERP
- Combination product cross-regulatory data model design
- Software as a Medical Device (SaMD) version traceability