## Supplier Quality Management


### Overview

Supplier Quality Management (SQM) is the set of ERP-integrated processes for qualifying, monitoring, and controlling the quality of materials and components received from external suppliers. It spans supplier approval and certification, incoming inspection, non-conformance handling, corrective action tracking, and ongoing supplier performance scoring. In an MRP context, SQM directly affects material availability: a lot placed on quality hold is not nettable, so MRP must react to unplanned shortages caused by supplier quality failures.

### Core Concepts

#### Approved Supplier List (ASL) / Approved Vendor List (AVL)

An ASL governs which suppliers are permitted to ship a specific item, often with a status hierarchy:

- **Approved**: Fully qualified, unrestricted sourcing.
- **Conditional/Probation**: Permitted with increased inspection or reduced allocation.
- **Disqualified/Blocked**: Procurement blocked at the PO creation stage.

The ERP typically enforces this at the purchasing document level — attempting to source a controlled item from a non-approved supplier triggers a system block or warning message.

#### Supplier Qualification Process

Qualification usually requires:

1. **Documentation review**: Quality certifications (ISO 9001, IATF 16949, AS9100), regulatory registrations.
2. **Sample/First Article Inspection (FAI)**: Initial production samples evaluated against full specification before production releases.
3. **Audit**: On-site or remote supplier quality system audit, often scored against a standardized checklist.
4. **Trial Period**: Limited-volume orders with heightened inspection before full approval status is granted.

### Incoming Inspection Integration

When an item is flagged for quality inspection in the item master, goods receipt does not immediately post to unrestricted/available stock. Instead:

$$Receipt \rightarrow Quality\ Inspection\ Stock \rightarrow \begin{cases} Usage\ Decision: Accept \rightarrow Unrestricted \\ Usage\ Decision: Reject \rightarrow Blocked/Return \\ Usage\ Decision: Partial \rightarrow Split\ Lot \end{cases}$$

Inspection can be configured as:

- **100% Inspection**: Every unit checked — used for critical or new suppliers.
- **Sampling Inspection**: Statistical sampling plans (commonly based on ANSI/ASQ Z1.4 or ISO 2859-1 AQL tables) determine sample size and acceptance/rejection thresholds based on lot size and inspection severity level.
- **Skip-Lot Inspection**: Suppliers with sustained high quality earn reduced inspection frequency (e.g., inspect 1 in every 5 lots), dynamically adjusted by the system based on historical pass rate.

#### AQL Sampling Example

For a lot size of 2,000 units at General Inspection Level II, AQL 1.0 (per ANSI/ASQ Z1.4 tables), a typical sample size code gives a sample of 125 units with an acceptance number of 3 and rejection number of 4:

$$\text{Accept lot if defects} \leq 3, \quad \text{Reject lot if defects} \geq 4$$

### Non-Conformance and Corrective Action Workflow

```mermaid
flowchart TD
    A[Goods Receipt] --> B[Incoming Inspection]
    B --> C{Pass?}
    C -- Yes --> D[Post to Unrestricted Stock]
    C -- No --> E[Create Non-Conformance Report - NCR]
    E --> F[Material Review Board Disposition]
    F --> G{Disposition}
    G -- Use As-Is --> D
    G -- Rework --> H[Return to Supplier or Internal Rework]
    G -- Reject --> I[Return to Vendor / Scrap]
    E --> J[Issue Supplier Corrective Action Request - SCAR]
    J --> K[Supplier Root Cause Analysis - 8D/5-Why]
    K --> L[Corrective Action Implementation]
    L --> M[Verification of Effectiveness]
    M --> N[Update Supplier Quality Record]
    N --> O[Recalculate Supplier Scorecard]
```

#### Supplier Corrective Action Request (SCAR)

A formal, tracked request issued to the supplier following a non-conformance, typically following the **8D methodology**:

1. D1 — Team formation
2. D2 — Problem description
3. D3 — Containment action
4. D4 — Root cause identification
5. D5 — Permanent corrective action selection
6. D6 — Implementation and validation
7. D7 — Preventive action (systemic)
8. D8 — Closure and team recognition

ERP quality modules track SCAR status, due dates, and escalation rules (e.g., auto-escalate to procurement management if unresolved past a threshold).

### Supplier Quality Metrics

#### Parts Per Million (PPM) Defect Rate

$$PPM = \frac{\text{Defective Units}}{\text{Total Units Received}} \times 1{,}000{,}000$$

#### Lot Acceptance Rate

$$LAR\% = \frac{\text{Lots Accepted}}{\text{Total Lots Received}} \times 100$$

#### Supplier Quality Index (Composite)

$$SQI = w_1(PPM_{score}) + w_2(LAR) + w_3(SCAR\ Closure\ Rate) + w_4(Audit\ Score)$$

Weights are configured by commodity criticality; safety-critical components often weight PPM and audit score more heavily than cost-related factors.

### Impact on MRP and Planning

Quality holds directly affect net available inventory:

$$Available\ to\ Promise = On\text{-}Hand\ Stock - Quality\ Hold\ Stock - Allocated\ Stock$$

A lot rejected during inspection effectively vanishes from the MRP net requirements calculation, which can trigger:

- Emergency reorder or expedite action against the same or alternate supplier.
- Exception messages in the MRP exception report (e.g., "Reschedule In" or "Order Immediately").
- Safety stock policy adjustment for chronically unreliable items, increasing carrying cost as a hedge against future rejections.

### Module Implementation by ERP System

- **SAP S/4HANA**: Quality Management (QM) module integrated with Materials Management; Inspection Lots (`QA32`), Quality Notifications (`QM01`), Vendor Evaluation (`ME6x` / Fiori Vendor Evaluation apps), Results Recording against Master Inspection Characteristics.
- **Oracle Fusion Cloud SCM**: Supplier Quality Management (SQM) module with Quality Issues, Quality Actions, and integrated Inspection app; Supplier Scorecards under Procurement.
- **Microsoft Dynamics 365 Supply Chain Management**: Quality associations and quality orders tied to purchase order lines; Vendor collaboration for corrective actions.
- **NetSuite**: Quality Management SuiteApp (native or via partner solutions) with inspection plans tied to item receipts.

Exact configuration paths, transaction codes, and standard report names may vary by release and localization; validate against current vendor documentation for the specific version deployed.

### Worked Example

A supplier ships a lot of 5,000 fasteners. Incoming inspection samples 200 units (AQL 1.5, acceptance number 7, rejection number 8) and finds 9 defective units.

**Decision**: $9 \geq 8$ (rejection number) → **Lot Rejected**.

**System actions triggered**:

1. Lot status set to "Blocked" — not nettable by MRP.
2. NCR auto-generated, linked to the goods receipt document and supplier record.
3. MRP re-runs and generates an exception message for the affected planned/production orders that were relying on this lot.
4. SCAR issued to supplier with an 8D response due in 10 business days (configurable).
5. Supplier's rolling PPM metric recalculated: if this pushes the supplier below the minimum quality threshold (e.g., PPM > 5,000), the system may automatically flag the supplier for probationary status on the ASL, subject to configured business rules [Inference — auto-flagging behavior depends on specific workflow rule configuration, which varies by implementation].

### Common Pitfalls

- **Disconnected Quality and Procurement Data**: Quality holds not visible to buyers in real time, leading to duplicate expediting.
- **Static ASL Status**: Supplier approval status not re-evaluated periodically despite degrading performance.
- **Inspection Bottlenecks**: 100% inspection policies applied broadly without risk-based tiering, creating receiving dock backlogs.
- **SCAR Follow-Through Gaps**: Corrective actions logged but not verified for effectiveness, allowing recurrence.
- **Metric Gaming**: Suppliers negotiating "use as-is" dispositions to avoid PPM impact, masking true quality trends if not tracked separately from rejection data.

### Related Topics

- Lot Genealogy and Forward/Backward Traceability
- Supplier Lead Time and Reliability Management
- Incoming Inspection and Sampling Plan Configuration
- Material Review Board (MRB) Disposition Processes
- Supplier Scorecards and Vendor Rating Models
- Statistical Process Control (SPC) for Incoming Materials
- Return to Vendor (RTV) and Debit Memo Processing
- ISO 9001 / IATF 16949 Quality System Requirements