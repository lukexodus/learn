## Advanced Product Quality Planning and Production Part Approval


### Overview

Advanced Product Quality Planning (APQP) and the Production Part Approval Process (PPAP) are a paired framework, originating in the automotive industry under IATF 16949, for planning quality into a new product before production begins and then formally demonstrating that a supplier's production process actually meets requirements before shipping production volumes. APQP is the **planning phase** — a structured, phased methodology spanning concept through production launch. PPAP is the **approval gate** — the specific submission package and sign-off event that occurs at the end of APQP (and again whenever a significant change occurs) before a part is authorized for production shipment. Architecturally, this pair functions as the quality-domain equivalent of a staged release-gate process: no production shipment is permitted to cross the gate without a formally approved, evidenced submission.

### APQP: Five-Phase Structure

APQP is organized around five sequential phases, each with defined inputs, activities, and outputs feeding the next phase:

```mermaid
flowchart TD
    A[Phase 1: Plan and Define Program] --> B[Phase 2: Product Design and Development]
    B --> C[Phase 3: Process Design and Development]
    C --> D[Phase 4: Product and Process Validation]
    D --> E[Phase 5: Feedback, Assessment, and Corrective Action]
    E -->|Ongoing production monitoring feeds back| C
    D --> F[PPAP Submission at End of Phase 4]
    F --> G{Customer Approval?}
    G -->|Approved| H[Production Shipment Authorized]
    G -->|Rejected / Conditional| I[Return to Phase 3/4 for Remediation]
    I --> D
```

- **Phase 1: Plan and Define Program** — establishes customer requirements, voice-of-customer inputs, preliminary quality objectives, and initial program timing.
- **Phase 2: Product Design and Development** — design FMEA, design reviews, prototype build control plans, engineering drawings and specifications finalized.
- **Phase 3: Process Design and Development** — process flow charts, process FMEA, control plans (pre-launch), packaging specifications, measurement systems analysis planning.
- **Phase 4: Product and Process Validation** — production trial run, measurement systems analysis (MSA) execution, preliminary process capability study, production validation testing, PPAP submission and approval.
- **Phase 5: Feedback, Assessment, and Corrective Action** — ongoing production evaluation of variation, delivery, and customer satisfaction, feeding continual improvement and corrective action back into the process.

**Key Points**

- APQP's core purpose is to shift quality assurance activity earlier in the product lifecycle — identifying and resolving design and process risks during planning and development, before production tooling and volume commitments make changes expensive — rather than relying primarily on inspection to catch defects after production has started.

### PPAP: The Submission Package

PPAP formalizes evidence across (in the standard automotive framework) up to eighteen elements, though not all elements are required for every submission level:

| Element Category | Examples |
| --- | --- |
| **Design records** | Drawings, engineering specifications |
| **Engineering change documentation** | Records of any authorized deviations from the design record |
| **Process documentation** | Process flow diagram, process FMEA, control plan |
| **Measurement system analysis** | Gage R&R studies confirming measurement equipment reliability |
| **Dimensional results** | Full dimensional layout results against the design record |
| **Material/performance test results** | Material certifications, functional/performance test data |
| **Initial process studies** | Preliminary process capability indices (e.g., Cpk) for identified special/key characteristics |
| **Qualified laboratory documentation** | Accreditation evidence for any lab performing required testing |
| **Appearance approval report** | Where applicable, for appearance-relevant parts |
| **Sample production parts** | Physical samples from the actual production run being validated |
| **Master sample** | Retained reference sample |
| **Checking aids** | Documentation of any part-specific gauges/fixtures used |
| **Customer-specific requirements records** | Evidence of compliance with any OEM-specific PPAP requirements |
| **Part Submission Warrant (PSW)** | The summary document formally requesting approval, signed by the supplier |

**Key Points**

- The Part Submission Warrant (PSW) is the operational anchor of a PPAP submission — it summarizes the submission, declares the supplier's assessment of conformance, and is the document the customer formally signs to grant (or withhold) approval, even though the substantive evidence sits in the other elements.

### PPAP Submission Levels

Not every PPAP submission requires all eighteen elements physically delivered to the customer — five standard submission levels define what must be submitted versus merely retained at the supplier's facility:

| Level | What Is Submitted |
| --- | --- |
| **Level 1** | Only the Part Submission Warrant (PSW) submitted to customer |
| **Level 2** | PSW with product samples and limited supporting data |
| **Level 3** | PSW with product samples and complete supporting data (most common default level) |
| **Level 4** | PSW and other requirements as defined by the customer |
| **Level 5** | PSW with product samples and complete supporting data available for review at the supplier's facility (not physically submitted) |

**Key Points**

- The customer specifies the required submission level per part/program — a supplier does not unilaterally choose the level, and the same supplier may face different required levels for different customers or even different parts for the same customer, depending on the part's criticality and the customer's risk assessment.

### PPAP Triggering Events

A new PPAP submission (or resubmission) is required not only for an entirely new part, but whenever specified change categories occur, since the approval is tied to a specific, validated combination of design, process, and source — not to the part number in the abstract:

- New part or product introduction.
- Correction of a discrepancy on a previously submitted part.
- Engineering change to design records, specifications, or materials.
- Change of sub-supplier for a component or material, or a change in a sub-supplier's manufacturing location.
- Tooling transferred to a different facility, replaced, refurbished, or inactive for an extended period.
- Change in process, methods, or manufacturing location for the part.
- Change to test/inspection methods.

**[Unverified]** The precise list and thresholds of triggering events, and their interaction with any given customer's specific-requirement documents, can vary by customer/program and by the exact AIAG PPAP manual revision in effect; the categories above represent the standard, commonly recognized set rather than an exhaustive customer-agnostic list.

### Data Model for APQP/PPAP-Aware Supply Chain Systems

```typescript
interface ApqpProgram {
  programId: string;
  partOrComponentId: string;
  customerId: string;
  currentPhase: 1 | 2 | 3 | 4 | 5;
  phaseGateStatus: Record<string, 'NOT_STARTED' | 'IN_PROGRESS' | 'COMPLETE'>;
  keyMilestoneDates: {
    designFreezeDate?: string;
    trialRunDate?: string;
    ppapSubmissionDueDate?: string;
    productionLaunchDate?: string;
  };
}

interface PpapSubmission {
  submissionId: string;
  apqpProgramId: string;
  submissionLevel: 1 | 2 | 3 | 4 | 5;
  triggerReason: 'NEW_PART' | 'ENGINEERING_CHANGE' | 'SUB_SUPPLIER_CHANGE' |
                 'TOOLING_CHANGE' | 'PROCESS_LOCATION_CHANGE' | 'DISCREPANCY_CORRECTION' |
                 'TEST_METHOD_CHANGE';
  submittedElements: PpapElement[];
  partSubmissionWarrant: {
    supplierAssessment: 'CONFORMS' | 'DEVIATION_NOTED';
    submittedDate: string;
    signedBy: string;
  };
  customerApprovalStatus: 'PENDING' | 'APPROVED' | 'CONDITIONAL_APPROVAL' | 'REJECTED';
  approvalDate?: string;
}

interface PpapElement {
  elementType: 'DESIGN_RECORDS' | 'PROCESS_FLOW_DIAGRAM' | 'PROCESS_FMEA' | 'CONTROL_PLAN' |
               'MSA_STUDY' | 'DIMENSIONAL_RESULTS' | 'MATERIAL_TEST_RESULTS' |
               'INITIAL_PROCESS_STUDY' | 'QUALIFIED_LAB_DOCS' | 'SAMPLE_PARTS' |
               'MASTER_SAMPLE' | 'CHECKING_AIDS' | 'CSR_COMPLIANCE_RECORDS';
  documentRef: string;
  status: 'COMPLETE' | 'INCOMPLETE' | 'NOT_APPLICABLE';
}

interface ProcessCapabilityStudy {
  submissionId: string;
  characteristic: string; // the specific dimension/parameter studied
  isSpecialOrKeyCharacteristic: boolean;
  cpkValue: number;
  meetsMinimumRequirement: boolean; // against customer-specified Cpk threshold
}
```

### Interaction With Other Quality Domain Items

**Key Points**

- PPAP's control plan element directly operationalizes the inspection requirements and traceability level already modeled in the quality flow-down architecture covered earlier in this chapter — the control plan is, in effect, the detailed execution specification for what was flowed down as a general `InspectionRequirement`.
- The sub-supplier change and tooling-location change triggering events mean PPAP status must be re-evaluated whenever the Approved Supplier List / Approved Process Source List referenced in quality flow-down changes — a special-process source substitution at Tier 2 is simultaneously a quality flow-down event (verifying the new source's accreditation) and a PPAP-triggering event (requiring resubmission for any part affected by that process change), meaning these two data models should be integrated rather than tracked independently to avoid a resubmission requirement being missed.
- **[Inference]** Because QMS certification standards covered earlier (specifically IATF 16949) embed PPAP as a mandatory element of certification compliance, a supplier's failure to execute required PPAP resubmissions following a triggering event represents both a program-specific quality risk and, potentially, a certification-conformance gap that could itself surface during the supplier's own IATF 16949 surveillance audit.

### Practical Example

An automotive Tier 1 supplier's quality system manages a part through APQP and into a mid-life engineering change:

1. `ApqpProgram` created at Phase 1 for a new stamped bracket, `phaseGateStatus` tracked as each phase's exit criteria (design FMEA complete, process FMEA complete, trial run executed) are satisfied in sequence.
2. At Phase 4 completion, `PpapSubmission` created with `submissionLevel: 3` (per customer requirement), `triggerReason: NEW_PART` — dimensional results, initial process capability study, and MSA data are compiled as `PpapElement` records, and the Part Submission Warrant is signed and submitted.
3. Customer returns `customerApprovalStatus: APPROVED`; production shipment is authorized.
4. Eighteen months into production, the supplier proposes relocating a specific stamping operation to a different facility for capacity reasons — this is checked against the PPAP triggering-event list, correctly identified as `PROCESS_LOCATION_CHANGE`, requiring a new `PpapSubmission` before the relocated process may ship production parts.
5. The relocation is cross-checked against the quality flow-down `ApprovedSourceList` for the relevant process, confirming the new facility holds equivalent process qualification; a new PPAP submission is generated, referencing updated `ProcessCapabilityStudy` data gathered from trial runs at the new location before customer re-approval is granted and production resumes at the new site.

### Next Steps

- **Design and Process FMEA Methodology and Risk Priority Number (RPN) Scoring**
- **Measurement Systems Analysis (MSA) and Gage R&R Study Design**
- **Process Capability Indices (Cpk/Ppk) Calculation and Minimum Threshold Standards**
- **Control Plan Development: Pre-Launch vs Production Control Plans**
- **Engineering Change Notification (ECN) Workflow and PPAP Resubmission Triggers**
- **Customer-Specific PPAP Requirements Across Major Automotive OEMs**