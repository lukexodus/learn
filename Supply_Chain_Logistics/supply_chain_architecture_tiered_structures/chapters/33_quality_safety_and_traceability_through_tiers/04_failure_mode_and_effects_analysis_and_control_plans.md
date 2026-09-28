## Failure Mode and Effects Analysis and Control Plans


### Overview

Failure Mode and Effects Analysis (FMEA) is a structured, systematic methodology for identifying how a design or process could fail, assessing the consequences and likelihood of each failure mode, and prioritizing risk-reduction action before failures occur in the field or on the production line. The **Control Plan** is FMEA's operational output — it translates the risk-prioritized failure modes into a concrete, documented set of process controls, inspection points, and reaction plans that govern actual production. Together they form the risk-identification-to-risk-control pipeline that feeds directly into the APQP phases and PPAP submission elements covered earlier in this chapter: Design FMEA and Process FMEA are explicit APQP deliverables, and the Control Plan is itself a required PPAP element.

### Two FMEA Types

| Type | Scope | Primary Question |
| --- | --- | --- |
| **Design FMEA (DFMEA)** | The product design itself, independent of any specific manufacturing process | "How could this design fail to perform its intended function?" |
| **Process FMEA (PFMEA)** | The manufacturing/assembly process used to produce the design | "How could this process step fail to produce a conforming part?" |

**Key Points**

- DFMEA and PFMEA are complementary, not redundant — a design can be inherently robust (low DFMEA risk) yet still fail in the field due to a process control gap (high PFMEA risk), and vice versa; a supply chain quality architecture must track both as distinct analyses linked to the same part, not a single merged risk assessment.
- DFMEA is typically owned by the design-responsible party (often the OEM or the design-authority tier), while PFMEA is typically owned by whichever tier actually performs the manufacturing process — meaning PFMEA responsibility, unlike DFMEA, cascades through the supply chain to whichever tier controls each specific process step.

### FMEA Methodology: Risk Priority Number (RPN)

The traditional FMEA scoring approach assigns three independently rated factors to each identified failure mode, each typically scored on a 1–10 scale:

$$\text{RPN} = \text{Severity} \times \text{Occurrence} \times \text{Detection}$$

- **Severity (S)** — how serious the consequence of the failure mode is if it reaches the customer/end user (1 = no discernible effect, 10 = safety/regulatory hazard without warning).
- **Occurrence (O)** — how likely the failure mode's cause is to occur (1 = extremely unlikely, 10 = near certain based on historical data).
- **Detection (D)** — how likely current controls are to detect the failure mode before it reaches the customer (1 = virtually certain detection, 10 = no detection mechanism exists).

**Key Points**

- A high RPN does not always correspond to genuine high risk, and a low RPN does not always correspond to genuine low risk — the multiplicative structure means a failure mode with high severity but currently rated low occurrence/detection can produce a moderate RPN that masks the fact that severity alone (a safety-critical consequence) may warrant action regardless of the calculated composite score. This is a widely recognized limitation of the classic RPN approach.
- **[Unverified]** More recent revisions of the AIAG-VDA FMEA methodology have moved toward an **Action Priority (AP)** table approach — using severity, occurrence, and detection ratings to look up a qualitative High/Medium/Low action priority rather than relying on a raw multiplied RPN score, explicitly to address the RPN-masking limitation described above — but the specific version/edition of the FMEA methodology a given program uses (classic RPN vs. AIAG-VDA Action Priority) should be confirmed against the customer's specified requirements rather than assumed, since both remain in active use across different industries and programs.

```mermaid
flowchart TD
    A[Identify Function / Requirement] --> B[Identify Potential Failure Mode]
    B --> C[Identify Potential Effect of Failure]
    C --> D[Rate Severity]
    B --> E[Identify Potential Cause of Failure]
    E --> F[Rate Occurrence]
    B --> G[Identify Current Controls: Prevention and Detection]
    G --> H[Rate Detection]
    D --> I[Calculate RPN or Determine Action Priority]
    F --> I
    H --> I
    I --> J{Risk Level Warrants Action?}
    J -->|Yes| K[Define Recommended Action, Owner, Target Date]
    J -->|No| L[Document as Acceptable, Monitor]
    K --> M[Implement Action]
    M --> N[Re-Rate Severity/Occurrence/Detection Post-Action]
    N --> O[Update Control Plan with New/Revised Controls]
    L --> O
```

### From FMEA to Control Plan

**Key Points**

- The Control Plan is the direct downstream artifact of PFMEA — every process control identified as necessary to prevent or detect a PFMEA-identified failure mode should be reflected as a specific line item in the Control Plan, creating explicit traceability between "risk identified" and "control implemented," rather than the two documents existing independently.
- Control Plans exist in staged versions corresponding to product/process maturity, mirroring the APQP phase structure: a **prototype control plan** (early development, limited controls), a **pre-launch control plan** (increased inspection/controls during pilot/trial runs, often with tighter sampling than eventual production), and a **production control plan** (the steady-state control regime once the process is validated and stable).

### Control Plan Structure

A Control Plan documents, for each process step, the specific characteristics being controlled and how:

| Element | Description |
| --- | --- |
| **Process step** | The specific operation in the process flow (e.g., "CNC mill – bore diameter") |
| **Characteristic (product/process)** | The specific dimension, parameter, or feature being controlled |
| **Special characteristic designation** | Flag indicating whether this is a customer-designated critical/key/significant characteristic requiring heightened control |
| **Specification/tolerance** | The acceptance criteria for the characteristic |
| **Measurement technique** | The method/equipment used to measure the characteristic |
| **Sample size and frequency** | The sampling plan governing how often and how many units are checked |
| **Control method** | How the process is controlled (e.g., SPC chart, 100% inspection, automated poka-yoke/error-proofing device) |
| **Reaction plan** | The specific documented response required when the characteristic is found out of specification |

**Key Points**

- **Special/key/critical characteristics** — features whose failure would have safety, regulatory, or major functional consequences — typically require the most stringent control method (frequently mandating SPC or 100% automated inspection rather than periodic sampling) and are the same characteristics flagged for initial process capability studies (Cpk) in the PPAP submission covered earlier in this chapter.
- **Poka-yoke (error-proofing)** devices — mechanical or automated features that physically prevent a defect from occurring or from passing undetected — are generally preferred as a control method over reliance on human inspection alone, since detection-based controls depend on inspection diligence remaining consistent over time, whereas a well-designed poka-yoke removes the failure mode's opportunity to occur or escape entirely.

### Data Model for FMEA/Control Plan-Aware Supply Chain Systems

```typescript
interface FmeaAnalysis {
  fmeaId: string;
  fmeaType: 'DESIGN' | 'PROCESS';
  partOrProcessId: string;
  ownerTier: number; // which tier owns this analysis - typically design-authority for DFMEA, process-owner for PFMEA
  revisionNumber: string;
  lastReviewedDate: string;
  failureModes: FailureModeEntry[];
}

interface FailureModeEntry {
  entryId: string;
  function: string;
  failureMode: string;
  potentialEffect: string;
  severityRating: number; // 1-10
  potentialCause: string;
  occurrenceRating: number; // 1-10
  currentControls: string;
  detectionRating: number; // 1-10
  rpn?: number; // classic method
  actionPriority?: 'HIGH' | 'MEDIUM' | 'LOW'; // AIAG-VDA method alternative
  isSpecialCharacteristic: boolean;
  recommendedAction?: string;
  actionOwner?: string;
  targetCompletionDate?: string;
  postActionSeverity?: number;
  postActionOccurrence?: number;
  postActionDetection?: number;
  linkedControlPlanLineId?: string; // traceability to the resulting control
}

interface ControlPlan {
  controlPlanId: string;
  partOrProcessId: string;
  stage: 'PROTOTYPE' | 'PRE_LAUNCH' | 'PRODUCTION';
  revisionNumber: string;
  lines: ControlPlanLine[];
}

interface ControlPlanLine {
  lineId: string;
  processStep: string;
  characteristic: string;
  characteristicType: 'PRODUCT' | 'PROCESS';
  isSpecialCharacteristic: boolean;
  specificationTolerance: string;
  measurementTechnique: string;
  sampleSize: string;
  sampleFrequency: string;
  controlMethod: 'SPC' | 'FULL_INSPECTION' | 'POKA_YOKE' | 'PERIODIC_SAMPLING';
  reactionPlan: string;
  sourceFmeaEntryId: string; // traceability back to the PFMEA entry that generated this control
}
```

### Living Documents: Revision and Field-Feedback Loop

**Key Points**

- FMEA and Control Plans are not one-time deliverables generated solely for PPAP submission — they are intended as living documents, revised when new failure modes are identified (including from actual field/warranty data), when process changes occur, or when the APQP Phase 5 feedback loop surfaces production variation not adequately addressed by the existing control set.
- This creates a direct architectural link to the PPAP triggering-event model covered earlier: an engineering change or process change that triggers PPAP resubmission should, in the same workflow, trigger a corresponding FMEA and Control Plan revision review — treating these as three separately-tracked artifacts that happen to often update together risks the same kind of missed-linkage failure already identified for the quality-flow-down-and-PPAP integration gap earlier in this chapter.

### Practical Example

A Tier 1 automotive supplier manages a PFMEA and Control Plan for a plastic-injection-molded connector housing:

1. `FmeaAnalysis` (type `PROCESS`) identifies a failure mode: incomplete mold fill leading to a wall-thickness defect, rated Severity 7 (functional failure risk, not safety-critical), Occurrence 4 (moderate, based on historical scrap data), Detection 3 (currently caught reliably via visual inspection) — RPN of 84 flags for review under the program's action threshold.
2. Recommended action: implement an automated in-mold sensor to detect short-shot conditions in real time rather than relying on downstream visual inspection — assigned to the tooling engineer with a target date ahead of production launch.
3. Post-action re-rating drops Detection from 3 to 1 (near-certain automated detection), reducing RPN substantially; the `linkedControlPlanLineId` connects this FMEA entry to a new `ControlPlanLine` specifying `controlMethod: POKA_YOKE` for the mold-fill sensor.
4. The corresponding `ControlPlanLine` also designates wall thickness as `isSpecialCharacteristic: true`, consistent with its flagging in the PPAP initial process capability study, ensuring the same characteristic is treated consistently as high-priority across the FMEA, Control Plan, and PPAP submission.
5. Eighteen months into production, a field-return pattern is traced back to a different, previously unidentified failure mode at the same process step; this triggers a PFMEA revision, a corresponding Control Plan update, and — since the change affects a special characteristic's control method — a PPAP resubmission per the triggering-event framework covered earlier in this chapter.

### Next Steps

- **AIAG-VDA FMEA Handbook: Action Priority Methodology and Migration from Classic RPN**
- **Special Characteristic Designation and Symbol Standards Across Automotive OEMs**
- **Poka-Yoke Design Principles and Common Error-Proofing Device Categories**
- **Statistical Process Control (SPC) Chart Selection and Out-of-Control Reaction Rules**
- **Warranty/Field-Failure Data Integration into FMEA Revision Triggers**
- **Control Plan Stage Transition Criteria: Prototype to Pre-Launch to Production**