## Nonconformance and Corrective and Preventive Action


### Overview

Nonconformance management and Corrective and Preventive Action (CAPA) form the closed-loop quality system that governs how defects, deviations, and quality failures are identified, contained, investigated, resolved, and prevented from recurring. While inspection (incoming, in-process, final) detects nonconformances, CAPA is the structured process that determines root cause and drives systemic improvement — the difference between "fixing the part" and "fixing the process that made the bad part."

### Position in the Quality Management Flow

```mermaid
flowchart TD
    A[Defect Detected: Inspection, Audit, Customer Complaint] --> B[Nonconformance Report / Quality Notification]
    B --> C[Containment / Immediate Correction]
    C --> D[Material Disposition]
    D --> E1[Use As Is]
    D --> E2[Rework]
    D --> E3[Scrap]
    D --> E4[Return to Vendor]
    B --> F{Severity / Recurrence Threshold Met?}
    F -->|Yes| G[CAPA Initiated]
    F -->|No| H[Closed - Correction Only]
    G --> I[Root Cause Analysis]
    I --> J[Corrective Action Plan]
    I --> K[Preventive Action Plan]
    J --> L[Action Implementation]
    K --> L
    L --> M[Effectiveness Verification]
    M --> N{Effective?}
    N -->|Yes| O[CAPA Closed]
    N -->|No| I
```

### Nonconformance Management

**Definition**

A nonconformance (NC) is any deviation from a specified requirement — a product, process, or documentation failing to meet its defined specification, procedure, or standard.

**Nonconformance Report (NCR) / Quality Notification**

The formal record capturing the nonconformance event. Typical data captured:

- Material/part number, batch/lot/serial number, quantity affected
- Defect description, defect code (from standardized catalog), severity classification
- Detection point (incoming, in-process, final, customer return, audit)
- Source reference (inspection lot, production order, purchase order)
- Disposition decision and responsible party

**Severity/Defect Classification (common scheme)**

| Class | Description | Typical Disposition Path |
| --- | --- | --- |
| Critical | Safety, regulatory, or catastrophic failure risk | Immediate containment, mandatory CAPA, possible field action |
| Major | Significant functional impact, likely to cause failure or dissatisfaction | Disposition required, CAPA likely if recurring |
| Minor | Cosmetic or low-impact deviation, unlikely to affect function | Disposition required, CAPA only if trending |

**Material Review Board (MRB)**

A cross-functional team (typically Quality, Engineering, Production, and sometimes Customer/Supplier representation) authorized to disposition nonconforming material. Standard MRB disposition categories:

- **Use-As-Is (UAI)**: Deviation accepted, often requiring engineering waiver/concession documentation
- **Rework**: Returned to a defined process to bring the item into conformance
- **Repair**: Restored to a usable condition that may not fully meet original specification (common in regulated/aerospace contexts, distinct from rework)
- **Scrap**: Item destroyed/removed from usable inventory
- **Return to Vendor (RTV)**: Defective incoming material returned to supplier, often triggering supplier corrective action request (SCAR)

**Containment**

Immediate action taken to prevent further shipment or use of suspect material while investigation proceeds — commonly includes stock segregation/quarantine, hold flags on affected lots/serials, and notification to downstream operations or customers if product may already be in the field.

### Corrective and Preventive Action (CAPA)

**Corrective Action vs. Preventive Action — Key Distinction**

| Aspect | Corrective Action | Preventive Action |
| --- | --- | --- |
| Trigger | A nonconformance has already occurred | A potential nonconformance is identified before occurrence |
| Objective | Eliminate the root cause to prevent recurrence | Eliminate the root cause of a potential nonconformance |
| Typical Source | NCRs, customer complaints, audit findings | Risk assessments, trend analysis, near-miss reports, FMEA outputs |

[Inference] Under ISO 9001:2015, the formal "preventive action" clause was largely superseded by risk-based thinking embedded throughout the standard rather than a standalone requirement; however, many organizations retain preventive action as a practical CAPA category, and terminology usage varies by organization and industry.

**CAPA Trigger Criteria**

Organizations typically define explicit thresholds for when a CAPA (versus a simple correction) is required:

- Critical defect classification (any occurrence)
- Major defect recurrence beyond a defined frequency (e.g., 3 occurrences within 90 days)
- Customer complaint tied to a systemic (non-isolated) cause
- Audit finding (internal or external/regulatory)
- Regulatory reportable event

### Root Cause Analysis Methods

CAPA effectiveness depends heavily on rigorous root cause analysis rather than addressing symptoms.

**5 Whys**

Iterative questioning drilling from the observed problem to the underlying systemic cause.

**Example**

- Problem: Shipped units failed customer incoming inspection
- Why? Dimensional tolerance out of spec
- Why? Machining fixture wear not detected
- Why? Fixture inspection interval too long
- Why? Preventive maintenance schedule not risk-based
- Why? PM intervals set generically at equipment install, never revised — **root cause**: PM schedule not tied to actual wear/usage data

**Fishbone (Ishikawa) Diagram**

Categorizes potential causes across standard dimensions — commonly the "6M" framework: Man, Machine, Material, Method, Measurement, Mother Nature (Environment) — to structure brainstorming before narrowing to root cause.

**Fault Tree Analysis (FTA)**

Top-down deductive analysis mapping logical combinations of lower-level events that could lead to the top-level failure, often used for safety-critical or complex multi-causal failures.

**Failure Mode and Effects Analysis (FMEA)**

Proactive/preventive tool scoring potential failure modes by:

$$RPN = S \times O \times D$$

Where $S$ = Severity, $O$ = Occurrence probability, $D$ = Detection difficulty (each typically rated 1–10). Higher $RPN$ values prioritize preventive action focus.

[Inference] Some FMEA methodologies (notably AIAG-VDA FMEA, widely adopted in automotive) have moved toward an Action Priority (AP) matrix (High/Medium/Low) rather than a pure multiplicative RPN ranking; the specific scoring approach used depends on the standard/methodology the organization has adopted.

### Supplier Corrective Action Request (SCAR)

When root cause traces to a supplier's process, a formal SCAR is issued requesting the supplier's own root cause analysis and corrective action plan, typically following an 8D (Eight Disciplines) format:

```mermaid
flowchart TD
    D1[D1: Establish Team] --> D2[D2: Describe Problem]
    D2 --> D3[D3: Interim Containment Action]
    D3 --> D4[D4: Root Cause Analysis]
    D4 --> D5[D5: Choose Permanent Corrective Action]
    D5 --> D6[D6: Implement Corrective Action]
    D6 --> D7[D7: Prevent Recurrence]
    D7 --> D8[D8: Recognize Team]
```

### Effectiveness Verification

A CAPA is not considered closed simply upon implementation of the corrective action — effectiveness must be verified over a defined monitoring period, confirming the nonconformance has not recurred and the fix did not introduce new issues. This typically involves:

- Defined monitoring period (e.g., 3 production cycles, 90 days)
- Trend data review (defect rate before/after implementation)
- Re-audit or re-inspection sampling confirming sustained conformance

**Reopening Criteria**

If the original nonconformance (or a closely related one) recurs within the monitoring window, the CAPA is typically reopened rather than a new CAPA created, preserving the investigation history and avoiding masking systemic failure through record fragmentation.

### Integration with Broader ERP/Quality Systems

- **Traceability linkage**: CAPA records should reference the specific batch/lot/serial numbers and inspection lot records involved, enabling full genealogy tracing for potential field action or recall scope determination
- **Vendor quality scorecards**: SCAR frequency and closure timeliness feed supplier performance ratings, which can influence future sampling stringency (Quality Info Record adjustments) and vendor sourcing decisions
- **Document control**: CAPA-driven changes to work instructions, specifications, or control plans typically route through formal engineering change management (ECM/ECO) to ensure updated documents are properly released and obsolete versions withdrawn
- **Training records**: Where root cause involves human error/method deviation, CAPA closure may require verified retraining, linked to training record management

### Common ERP/QMS Implementations

- **SAP QM**: Quality Notifications (types Q1–Q3 for customer complaint, internal problem, vendor complaint) with linked task/action management
- **Oracle Fusion Quality Management**: Issue and action management integrated with supplier quality workflows
- **Dedicated eQMS platforms** (MasterControl, ETQ Reliance, Veeva Quality, Arena QMS): Often preferred over native ERP CAPA in heavily regulated industries (pharma, medical device) due to deeper electronic signature, workflow routing, and validation (21 CFR Part 11) support, integrated to core ERP via middleware for material/batch data

[Inference] Exact notification type codes, workflow terminology, and module names vary by ERP vendor and version; current vendor documentation should be consulted for implementation specifics.

### Common Implementation Pitfalls

- Treating correction (fixing the immediate defective item) as equivalent to corrective action (fixing the systemic cause) — closing NCRs without ever triggering root cause analysis
- Root cause analysis stopping at the first plausible cause rather than continuing to the true systemic/process-level cause
- CAPA closure without effectiveness verification, allowing recurrence to go undetected until the next customer complaint
- Disconnected systems where quality notifications, MRB disposition, and CAPA tracking live in separate tools without traceability linkage back to affected lots
- Generic, non-risk-based CAPA trigger thresholds that either overwhelm the quality team with low-value CAPAs or fail to escalate genuinely systemic issues

### Related Topics

- Incoming, In Process, and Final Inspection
- Quality Planning, Inspection Plans, and Sampling
- Batch Traceability and Genealogy
- Statistical Process Control (SPC) and Control Charts
- Failure Mode and Effects Analysis (FMEA)
- Supplier Quality Management and Vendor Scorecards
- Engineering Change Management (ECM/ECO)
- Regulatory Compliance in Quality Management (FDA, AS9100, IATF 16949, ISO 9001)