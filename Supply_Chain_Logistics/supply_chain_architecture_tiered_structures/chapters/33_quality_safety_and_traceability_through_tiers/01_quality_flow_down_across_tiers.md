## Quality Flow Down Across Tiers


### Overview

Quality flow-down is the mechanism by which a prime manufacturer's quality requirements — specifications, process controls, acceptance criteria, and applicable standards — are propagated contractually and operationally to every supplier tier that contributes a component, material, or process step to a finished product. It is the quality-domain counterpart to the compliance flow-down architecture covered earlier in this document: the same structural problem (liability/responsibility concentrated at the prime party, controlling data and process distributed across upstream tiers) recurs here, but the object flowing down is a technical/process requirement rather than a legal/regulatory obligation, and the verification mechanism is inspection and quality-system audit rather than documentary evidence review.

### Why Quality Requirements Must Flow Down Explicitly

**Key Points**

- A finished product's quality is not solely a function of the prime manufacturer's own processes — it is the cumulative result of every upstream tier's material quality, process control, and inspection discipline. A defect introduced at Tier 3 (a raw material impurity, an out-of-tolerance machining step) surfaces in the finished product regardless of how rigorous the prime's own final assembly and test processes are.
- Without explicit flow-down, a Tier 1 supplier's own sub-tier sourcing and process decisions are invisible to the prime and are governed only by the Tier 1 supplier's own internal standards, which may not match the prime's requirements — the same "screening obligation strong at OEM/Tier 1; visibility and enforcement weakens at Tier 2+" pattern already identified for compliance regimes in this document applies structurally to quality as well.
- Quality flow-down is typically formalized through a **Supplier Quality Agreement (SQA)** or equivalent contractual quality clause set, referencing specific standards, specifications, and inspection/reporting requirements, functioning as the quality-domain analog to the flow-down clause structure covered earlier.

```mermaid
flowchart TD
    A[Prime Manufacturer Defines Quality Requirements] --> B[Requirements Codified: Specs, Standards, Acceptance Criteria]
    B --> C[Flowed to Tier 1 via SQA / Quality Clauses]
    C --> D[Tier 1 Implements Process Controls to Meet Requirements]
    D --> E{Tier 1 Sources from Tier 2?}
    E -->|Yes| F[Tier 1 Flows Equivalent/Derived Requirements to Tier 2]
    E -->|No| G[Tier 1 Directly Responsible for Full Requirement Set]
    F --> H[Tier 2 Implements Process Controls]
    H --> I{Further Upstream Tiers?}
    I -->|Yes| F
    I -->|No| G
    G --> J[Inspection and Test Data Generated]
    J --> K[Data Flows Back Up Through Tiers]
    K --> L[Prime Aggregates Full-Chain Quality Record]
```

### Core Quality Standards Referenced in Flow-Down

Flow-down clauses typically reference established quality management system (QMS) standards, either as a baseline certification requirement for the supplier or as the specific framework governing the flowed-down requirements:

| Standard | Domain | Typical Flow-Down Use |
| --- | --- | --- |
| **ISO 9001** | General QMS | Baseline supplier qualification requirement across most industries |
| **IATF 16949** | Automotive | Required QMS certification for automotive Tier 1/2/3 suppliers, builds on ISO 9001 |
| **AS9100** | Aerospace | Required QMS certification across the aerospace supply chain, builds on ISO 9001 |
| **ISO 13485** | Medical devices | Required QMS certification for medical device supply chains |
| **AS9102 (First Article Inspection)** | Aerospace | Specific first-article inspection reporting format flowed down for new/changed parts |

**Key Points**

- Certification to a baseline standard (e.g., ISO 9001) establishes that a supplier has *a* functioning quality management system, but does not by itself specify the *product-specific* requirements (dimensional tolerances, material specifications, test methods) that must be separately flowed down via drawings, specifications, and purchase order quality clauses.
- Industry-specific QMS standards (IATF 16949, AS9100) typically incorporate their own mandatory flow-down requirements as part of the standard itself — meaning a certified supplier is contractually and certification-bound to flow equivalent requirements to its own sub-tier suppliers, not merely encouraged to do so.

### What Flows Down: Requirement Categories

- **Specifications and drawings** — dimensional tolerances, material composition, surface finish, and other product-defining technical requirements.
- **Process requirements** — specific manufacturing process controls (e.g., heat treatment parameters, welding procedures, cleanroom classification) where the process itself, not just the output, affects quality or safety.
- **Special process approvals** — flow-down often requires that specific process steps (plating, heat treatment, non-destructive testing) be performed only by sources holding a specific accreditation (e.g., Nadcap in aerospace), rather than allowing the supplier discretion in process-source selection.
- **Inspection and test requirements** — required inspection points, sampling plans, acceptance criteria, and specific test methods (referencing standards such as ASTM or ISO test methods).
- **Traceability requirements** — lot/batch/serial number traceability obligations, often themselves the mechanism that makes quality flow-down auditable after the fact.
- **Change notification requirements** — obligation to notify the prime before making a process, material, or sub-supplier change that could affect form, fit, or function (commonly formalized as a **Production Part Approval Process (PPAP)** re-submission trigger in automotive, or an equivalent engineering change notification in other industries).
- **Documentation and record retention requirements** — certificates of conformance, material certifications, inspection records, retained for a specified period and producible on request.

### Special Process Control and Approved Source Lists

**Key Points**

- Certain manufacturing processes are considered to have quality/safety outcomes that cannot be fully verified by inspecting the finished part alone (e.g., internal heat-treatment microstructure, weld penetration, plating adhesion) — for these, flow-down requirements commonly mandate that the process be performed by a **specifically approved source**, verified via an independent accreditation scheme, rather than leaving source selection to the supplier's general discretion.
- This creates an **Approved Supplier List (ASL) / Approved Process Source List** architecture that must itself flow down: a Tier 1 supplier cannot substitute an unapproved plating vendor merely because it meets the prime's general supplier qualification bar — the specific process approval is a separate, narrower gate.

### Data Model for Quality Flow-Down Systems

```typescript
interface QualityRequirementSet {
  requirementSetId: string;
  contractOrSqaId: string;
  applicablePartOrComponentId: string;
  qmsCertificationRequired?: 'ISO_9001' | 'IATF_16949' | 'AS9100' | 'ISO_13485';
  specifications: SpecificationReference[];
  processRequirements: ProcessRequirement[];
  inspectionRequirements: InspectionRequirement[];
  traceabilityLevel: 'LOT' | 'BATCH' | 'SERIAL' | 'NONE';
  changeNotificationRequired: boolean; // PPAP-equivalent trigger
}

interface SpecificationReference {
  specId: string;
  specType: 'DRAWING' | 'MATERIAL_SPEC' | 'PROCESS_SPEC' | 'TEST_METHOD';
  revision: string;
  toleranceOrCriteria: string;
}

interface ProcessRequirement {
  processType: string; // e.g., 'heat treatment', 'welding', 'plating', 'NDT'
  requiresApprovedSource: boolean;
  approvedSourceAccreditation?: string; // e.g., 'Nadcap'
  approvedSourceListId?: string;
}

interface InspectionRequirement {
  inspectionPoint: string; // e.g., 'incoming', 'in-process', 'final'
  samplingPlan: string;
  acceptanceCriteria: string;
  requiredReportFormat?: 'FAIR' | 'COC' | 'MATERIAL_CERT'; // First Article Inspection Report, Certificate of Conformance
}

interface TierQualityRecord {
  recordId: string;
  supplierId: string;
  tier: number;
  requirementSetId: string; // the requirement this record demonstrates conformance to
  cascadedFromTier?: number; // if requirement originated from a higher-tier flow-down
  conformanceStatus: 'CONFORMING' | 'NON_CONFORMING' | 'PENDING_INSPECTION';
  inspectionData?: InspectionResult[];
  approvedSourceUsed?: string; // for special-process requirements
}

interface InspectionResult {
  characteristic: string;
  measuredValue: string;
  specLimits: string;
  passFail: 'PASS' | 'FAIL';
  inspectedDate: string;
  inspectorOrEquipmentId: string;
}
```

### Flow-Down Verification: Audit vs. Data Receipt

**Key Points**

- Quality flow-down is verified through two complementary mechanisms, analogous to but distinct from the documentary-evidence-review pattern used for regulatory compliance elsewhere in this document: **supplier quality system audits** (periodic on-site or remote assessment of whether the supplier's QMS and process controls actually satisfy the flowed-down requirements) and **incoming/receiving inspection data review** (verifying that the specific lot/batch delivered actually conforms, via the certificates and inspection data the supplier is contractually required to provide).
- **[Inference]** Neither mechanism alone is sufficient — a supplier can pass a periodic system audit while a specific delivered lot still fails to conform (process drift between audits), and incoming inspection alone cannot verify that upstream Tier 2+ sub-suppliers are meeting flowed-down requirements unless the receiving inspection specifically samples for characteristics that only a sub-tier failure would produce, which is not always practical or possible to detect at receiving inspection — this mirrors the general chain-of-custody verification-gap pattern already identified for compliance flow-down.

### Practical Example

An automotive Tier 1 supplier's quality system processes a new component sourced through two additional upstream tiers:

1. `QualityRequirementSet` created for a cast aluminum bracket, referencing the prime OEM's drawing revision, IATF 16949 QMS certification requirement, and a process requirement flagging heat treatment as requiring a Nadcap-accredited source.
2. Tier 1 supplier's own casting process is directly responsible (`cascadedFromTier: null`) for the base casting requirements, but the heat treatment step is subcontracted to a Tier 2 process house — `ProcessRequirement.requiresApprovedSource: true` is checked against the `approvedSourceListId`, confirming the selected Tier 2 heat treater holds current Nadcap accreditation.
3. Incoming inspection at Tier 1 upon receipt of heat-treated castings generates `InspectionResult` records against the specified hardness and microstructure acceptance criteria — all pass, `conformanceStatus: CONFORMING`.
4. A periodic supplier quality audit of the Tier 1 facility separately verifies that Tier 1's own supplier-approval process correctly requires and checks Nadcap accreditation currency for its heat-treatment sub-suppliers, rather than relying solely on the Tier 2 supplier's self-declaration.
5. `TierQualityRecord` data rolls up to the prime OEM's quality system, supporting the finished vehicle's overall traceability record should a field issue later require tracing a specific bracket lot back through both the casting and heat-treatment process steps.

### Next Steps

- **Production Part Approval Process (PPAP) Structure and Submission Levels**
- **Nadcap and Special Process Accreditation Schemes Across Industries**
- **Supplier Quality Audit Methodology: Scheduling, Scope, and Finding Remediation**
- **First Article Inspection (FAIR/AS9102) Data Architecture**
- **Certificate of Conformance vs Full Material Test Report: When Each Is Required**
- **Quality Flow-Down Verification Gap: Sub-Tier Sampling Strategy Design**