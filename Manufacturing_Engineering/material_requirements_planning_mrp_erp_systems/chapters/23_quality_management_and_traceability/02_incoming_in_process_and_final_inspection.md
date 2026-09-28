## Incoming, In Process, and Final Inspection


### Overview

Incoming, In Process, and Final Inspection represent the three primary inspection checkpoints positioned along the material and production flow within an ERP Quality Management system. Each checkpoint has a distinct trigger event, objective, and integration point with MRP/inventory, and together they form a chain of quality gates that determine whether material progresses to the next stage of the supply chain or production process.

### Position Across the Material Flow

```mermaid
flowchart LR
    A[Purchase Order] --> B[Goods Receipt]
    B --> C{Incoming Inspection}
    C -->|Accept| D[Raw Material Unrestricted Stock]
    C -->|Reject| E[Return to Vendor / Blocked Stock]
    D --> F[Production Order Release]
    F --> G[Operation 1]
    G --> H{In-Process Inspection}
    H -->|Pass| I[Operation 2]
    H -->|Fail| J[Rework / Scrap]
    I --> K[Production Confirmation]
    K --> L{Final Inspection}
    L -->|Accept| M[Finished Goods Unrestricted Stock]
    L -->|Reject| N[Blocked Stock / Scrap / Rework]
    M --> O[Shipping]
```

### Incoming Inspection

**Purpose**

Verifies that purchased materials, components, or subcontracted items conform to specification before being accepted into unrestricted-use inventory. Serves as the primary defense against introducing defective material into production.

**Trigger Event**

Goods Receipt (GR) against a Purchase Order, typically at the point of goods movement posting.

**Typical Process Flow**

1. Goods receipt posted in the system (quantity, batch/lot, delivery reference captured)
2. Inspection lot automatically or manually created, referencing the assigned inspection plan for the material
3. Sample drawn per the configured sampling procedure
4. Characteristics measured/evaluated against specification (dimensional, visual, chemical, functional, documentation-based such as Certificate of Analysis review)
5. Results recorded against each characteristic
6. Usage decision made — accept, reject, or partial acceptance
7. Stock posting executed based on usage decision

**Stock Status Implications**

Material typically resides in **Quality Inspection Stock** from goods receipt until usage decision, meaning it is generally excluded from unrestricted-use availability and, depending on configuration, may or may not be MRP-relevant during this hold period. This is a critical integration point: extended incoming inspection cycle times directly reduce available supply visible to MRP netting logic, potentially triggering unnecessary expedite or reorder signals.

**Common Incoming Inspection Techniques**

- Dimensional verification (calipers, CMM, gauges) against drawing tolerances
- Visual/cosmetic inspection against defect catalogs
- Documentation review (Certificate of Conformance, material certs, RoHS/REACH compliance docs)
- Functional/performance testing (electrical, mechanical, chemical assay)
- Reduced inspection or skip-lot logic for high-performing, certified vendors

**Example**

A component supplier delivers 5,000 fasteners against a PO. Incoming inspection plan specifies AQL 1.0%, General Inspection Level II. Per ANSI/ASQ Z1.4, this yields a sample size of 200 units with Ac=5/Re=6. Inspector measures thread pitch and tensile strength on the sample; 3 units fail tensile spec. Since 3 ≤ Ac(5), the lot is accepted, but the defect data is logged for vendor quality scorecarding.

### In-Process Inspection

**Purpose**

Detects defects during production before further value is added to non-conforming material, preventing the propagation of defects downstream and reducing scrap/rework cost (the earlier a defect is caught, the lower the cost of correction — a foundational quality economics principle).

**Trigger Event**

Typically tied to specific operations within a production/process order routing — either at defined milestone operations or continuously via in-line/automated measurement.

**Typical Process Flow**

1. Inspection lot created at the routing operation(s) flagged as inspection-relevant (or a standalone in-process inspection type triggered manually)
2. Sample drawn per operation-specific sampling procedure (often smaller/more frequent samples than incoming inspection, reflecting process monitoring rather than lot acceptance)
3. Results recorded — often feeding Statistical Process Control (SPC) charts in addition to simple pass/fail disposition
4. Disposition: continue processing, hold for review, rework, or scrap
5. If SPC-relevant, control chart evaluated for out-of-control signals (points beyond control limits, run rules such as 7 consecutive points on one side of the mean) independent of individual lot acceptance

**In-Process vs. Incoming: Key Differences**

| Aspect | Incoming Inspection | In-Process Inspection |
| --- | --- | --- |
| Trigger | Goods receipt | Production operation milestone |
| Primary Goal | Accept/reject supplier lot | Monitor process stability, catch defects early |
| Typical Sampling | Formal AQL-based lot sampling | Smaller, more frequent samples; SPC-oriented |
| Disposition Scope | Entire receipt lot | In-process WIP quantity at that operation |
| Data Use | Vendor quality scorecard | Process capability, control chart trending |

**SPC Application**

In-process inspection is the most common location for control chart monitoring, since it observes a continuous process rather than a discrete incoming lot:

$$\bar{X} \text{ chart centerline} = \bar{\bar{X}}, \quad UCL = \bar{\bar{X}} + A_2\bar{R}, \quad LCL = \bar{\bar{X}} - A_2\bar{R}$$

An out-of-control signal (a point outside $UCL$/$LCL$, or a non-random pattern) triggers investigation even if individual measured units are within specification tolerance — distinguishing process control from simple conformance checking.

**Example**

A machining operation has an in-process inspection at Operation 0030 checking bore diameter every 30 minutes (subgroup size n=5). The X-bar/R chart shows the last 3 subgroup means trending upward toward UCL. Even though all individual parts remain within tolerance, the trend triggers a process adjustment (tool wear compensation) before parts actually go out of spec — illustrating SPC's preventive function versus reactive lot rejection.

### Final Inspection

**Purpose**

Confirms that the completed product meets all specifications before being posted to finished-goods unrestricted stock and made available for shipment — the last quality gate before the product leaves manufacturing control.

**Trigger Event**

Final production confirmation, or a dedicated final/outgoing inspection type triggered upon order completion.

**Typical Process Flow**

1. Inspection lot created upon production order confirmation (final operation) or goods receipt of the finished product into inventory
2. Comprehensive characteristic check — may include all critical-to-quality characteristics accumulated across the routing, not just the final operation's output
3. Functional/performance testing representing end-use conditions
4. Packaging and labeling compliance verification (where applicable)
5. Usage decision and stock posting to finished-goods unrestricted stock (or blocked/scrap/rework disposition)
6. Batch/serial record finalization for traceability (often required for regulated industries)

**Regulatory and Compliance Considerations**

In regulated industries (medical devices, aerospace, pharmaceuticals, automotive), final inspection frequently requires:

- 100% inspection of critical/safety characteristics rather than sampling
- Complete batch record review and electronic signature sign-off (e.g., FDA 21 CFR Part 11 contexts)
- Certificate of Conformance generation for the customer-facing shipment
- Full traceability linkage back through in-process results to incoming raw material lots

[Inference] Specific regulatory citation requirements (Part 11, AS9100, IATF 16949, ISO 13485) depend on industry and jurisdiction; applicable standards should be verified against current regulatory text for the specific product and market.

**Example**

A medical device finished-goods lot completes final inspection requiring 100% visual and functional test per company SOP (driven by risk classification). All 150 units in the lot are tested; 2 fail functional test and are segregated to a Material Review Board (MRB) hold status, while the remaining 148 units pass and are posted to unrestricted stock with a finalized Device History Record (DHR) linking back to component lot numbers used in that batch.

### Comparative Summary

| Checkpoint | Trigger | Primary Risk Mitigated | Typical Stock Impact |
| --- | --- | --- | --- |
| Incoming | Goods Receipt | Defective purchased material entering production | Raw material held in QI stock pending disposition |
| In-Process | Routing operation milestone | Defect propagation through value-added steps | WIP hold at specific operation; SPC monitoring |
| Final | Order confirmation / FG receipt | Non-conforming product reaching customer | Finished goods held pending disposition before ship |

### Integration with MRP and Availability

All three checkpoints can create temporary supply gaps if inspection cycle times are not accounted for in planning parameters:

- **Incoming**: Goods Receipt Processing Time (a standard MRP lead time component) should reflect realistic inspection duration, or MRP may assume material availability earlier than actual unrestricted-stock posting
- **In-Process**: Extended in-process holds can delay downstream operation start dates, affecting capacity planning and order due-date reliability
- **Final**: Delayed final inspection disposition directly delays Available-to-Promise (ATP) for customer order commitments

### Common Implementation Pitfalls

- Setting Goods Receipt Processing Time to zero or unrealistically low values, causing MRP to assume material is available before incoming inspection actually completes
- Applying uniform sampling rigor across all three checkpoints rather than tailoring sample size/frequency to the risk and cost-of-failure profile at each stage
- Treating in-process inspection purely as lot accept/reject rather than leveraging SPC for process stability trending
- Insufficient traceability linkage between final inspection results and the specific incoming material lots/in-process results that contributed to the finished unit
- Failing to route rejected material through a formal disposition process (MRB), resulting in ad hoc, undocumented rework decisions

### Related Topics

- Quality Planning, Inspection Plans, and Sampling
- Statistical Process Control (SPC) and Control Charts
- Batch Traceability and Genealogy
- Quality Notifications and Corrective/Preventive Action (CAPA)
- Material Review Board (MRB) and Non-Conformance Disposition
- Goods Receipt Processing Time and MRP Lead Time Elements
- Available-to-Promise (ATP) and Quality Stock Status Impact
- Regulatory Compliance in Quality Management (FDA, AS9100, IATF 16949)