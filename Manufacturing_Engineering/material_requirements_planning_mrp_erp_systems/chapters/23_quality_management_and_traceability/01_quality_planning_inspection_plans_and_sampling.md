## Quality Planning, Inspection Plans, and Sampling


### Overview

Quality Planning, Inspection Plans, and Sampling form the structural backbone of Quality Management (QM) modules within ERP systems. They define what must be checked, when, how, and to what statistical rigor, across procurement (incoming inspection), production (in-process inspection), and shipping (outgoing inspection). These functions integrate tightly with Material Requirements Planning because quality inspection lots can place material on hold, delaying availability for MRP netting and production release.

### Position in the Quality Management Data Model

```mermaid
flowchart TD
    A[Material Master - Quality View] --> B[Inspection Plan]
    B --> C[Inspection Characteristics]
    C --> D[Sampling Procedure]
    D --> E[Inspection Lot]
    E --> F[Results Recording]
    F --> G[Usage Decision]
    G --> H1[Stock Posting - Unrestricted]
    G --> H2[Stock Posting - Blocked/Scrap]
    G --> I[Quality Notification if Defect]
```

### Quality Planning

Quality planning establishes the master-data foundation that governs how inspections are triggered and executed.

**Key Master Data Objects**

- **Material Specification**: Defines quality-relevant attributes of a material (dimensional tolerances, chemical composition, performance thresholds)
- **Inspection Type**: Classifies the trigger context — goods receipt inspection, in-process inspection, final inspection, goods issue inspection, periodic/audit inspection
- **Catalog/Code Groups**: Standardized defect codes, causes, and corrective action codes used for consistent defect classification across the organization
- **Master Inspection Characteristics (MIC)**: Reusable characteristic definitions (e.g., "Tensile Strength," "Surface Finish") that can be referenced across multiple inspection plans, ensuring consistency and reducing redundant setup

**Inspection Setup Types**

- **Quality Info Record (QIR)**: Vendor/material-specific quality agreements — defines whether a vendor is approved, blocked, or under specific inspection requirements for a given material
- **Quality Plan Assignment**: Linking inspection plans to material-plant combinations so the system knows which plan to invoke when an inspection lot is created

### Inspection Plans

An inspection plan is the operational routing for quality inspection — analogous to a production routing, but for quality checks rather than production operations.

**Structure of an Inspection Plan**

```mermaid
flowchart LR
    A[Inspection Plan Header] --> B[Operation 0010]
    A --> C[Operation 0020]
    B --> D1[Characteristic: Dimension A]
    B --> D2[Characteristic: Dimension B]
    C --> D3[Characteristic: Visual Defects]
    D1 --> E1[Sampling Procedure + Control Method]
    D2 --> E2[Sampling Procedure + Control Method]
    D3 --> E3[Sampling Procedure + Control Method]
```

**Key Elements**

- **Header**: Material/plant assignment, plan usage (which inspection types the plan applies to), validity dates
- **Operations**: Logical groupings of characteristics, often mapped to physical inspection stations or process steps
- **Characteristics**: The individual quality attributes being tested — each characteristic specifies:
  - Target value, tolerance range (upper/lower specification limits)
  - Unit of measure
  - Sampling procedure reference
  - Whether the characteristic is quantitative (measured value) or qualitative (attribute/pass-fail)
  - Control indicators (e.g., whether the characteristic triggers automatic rejection, requires 100% inspection, or feeds SPC)

**Characteristic Control Indicators (typical set)**

- Required characteristic (mandatory for lot disposition)
- Scrap-relevant (defect triggers automatic scrap quantity posting)
- SPC-relevant (results feed statistical process control charts)
- Classing/rating relevant (defect severity classification: critical/major/minor)

### Sampling Procedures

Sampling determines how much of a lot is physically inspected, balancing inspection cost against risk of accepting defective material.

**Common Sampling Methodologies**

| Method | Description | Use Case |
| --- | --- | --- |
| Fixed Sample Size | Constant sample size regardless of lot size | Low-risk, stable processes |
| Sampling Scheme (ANSI/ASQ Z1.4, formerly MIL-STD-105E) | Sample size scales with lot size via AQL (Acceptable Quality Level) tables | Standard incoming/outgoing inspection |
| Sampling by Attributes | Pass/fail classification against AQL | Visual defects, go/no-go checks |
| Sampling by Variables (ANSI/ASQ Z1.9) | Uses measured continuous data with statistical distribution assumptions | Dimensional/performance characteristics requiring tighter statistical control |
| 100% Inspection | Every unit inspected | Safety-critical or regulatory-mandated characteristics |
| Skip-Lot Sampling | Inspection frequency reduced based on demonstrated vendor/process reliability | Mature, trusted supply relationships |

**AQL-Based Sample Size Determination**

Under ANSI/ASQ Z1.4 (attribute sampling), sample size and acceptance/rejection numbers are determined by:

1. Lot size (determines the sample size code letter)
2. Inspection level (I, II, III — general inspection level II is standard)
3. AQL value (e.g., 1.0%, 2.5%, 4.0% — the maximum defect rate considered acceptable as a process average)

The system looks up the code letter, then references the Ac/Re (Accept/Reject) table:

$$n = f(\text{Lot Size}, \text{Inspection Level})$$



$$\text{Accept if defects} \leq Ac, \quad \text{Reject if defects} \geq Re$$

**Example**

A lot of 2,000 units, General Inspection Level II, AQL 1.5%:

- Code letter (per ANSI Z1.4 table): L
- Sample size: 200 units
- Accept number (Ac): 7
- Reject number (Re): 8

If 7 or fewer defective units are found in the 200-unit sample, the lot is accepted; 8 or more triggers rejection or further disposition (e.g., 100% sort, return to vendor).

**Sampling Procedure Configuration Elements**

- Sample size calculation rule (fixed, formula-based, or table-based per standard)
- Valid quantity range (defines lot size brackets and corresponding code letters)
- Draw procedure (random, systematic, stratified)
- Reference to Ac/Re table or statistical parameters

### Inspection Lot Lifecycle

```mermaid
flowchart TD
    A[Trigger Event: GR / Production Confirm / Shipment] --> B[Inspection Lot Created]
    B --> C[Sample Determined per Sampling Procedure]
    C --> D[Results Recorded Against Characteristics]
    D --> E{All Required Characteristics Passed?}
    E -->|Yes| F[Usage Decision: Accept]
    E -->|No| G[Usage Decision: Reject / Partial]
    F --> H[Stock Posted to Unrestricted-Use]
    G --> I[Stock Posted to Blocked/Scrap/Return]
    G --> J[Quality Notification Created]
```

**Integration with MRP/Inventory**

- Material under inspection is typically posted to **Quality Inspection Stock**, a distinct inventory status not available for unrestricted use or MRP-relevant availability (depending on configuration)
- This directly affects Available-to-Promise (ATP) and MRP net requirements calculations — material physically received but pending usage decision may not count as available supply until disposition
- Prolonged inspection cycle times can therefore create artificial supply shortages in MRP if not actively managed

### Statistical Process Control (SPC) Linkage

Characteristics flagged as SPC-relevant feed control charts (X-bar/R, X-bar/S, p-charts, c-charts depending on data type) used to monitor process stability independent of individual lot accept/reject decisions. This supports:

$$UCL = \bar{X} + A_2\bar{R}, \quad LCL = \bar{X} - A_2\bar{R}$$

Where $UCL$/$LCL$ are upper/lower control limits, $\bar{X}$ is the process mean, $\bar{R}$ is the average range, and $A_2$ is a constant based on subgroup size.

[Inference] Specific SPC chart types and constant tables (e.g., $A_2$, $D_3$, $D_4$) follow standard statistical process control methodology (per ASTM/ASQ references) rather than being ERP-vendor-specific, though implementation of chart configuration varies by system.

### Vendor Quality Integration

- **Quality Info Records** link sampling stringency to vendor performance history — vendors with strong quality track records may qualify for skip-lot or reduced sampling
- **Certificate of Analysis (CoA) / Certificate of Conformance (CoC)** processing can be configured to substitute for or supplement physical sampling for trusted, certified suppliers
- Vendor quality ratings (often derived from historical inspection lot pass/reject rates) feed back into Approved Vendor List (AVL) / Approved Manufacturer List (AML) management

### Common ERP Implementations

- **SAP QM (Quality Management)**: Inspection plans, master inspection characteristics, sampling procedures per catalog-based configuration, tightly integrated with MM (goods receipt) and PP (production confirmation)
- **Oracle Fusion Quality Management**: Quality plans, collection plans, and inspection workflows integrated with Oracle Inventory and Manufacturing Cloud
- **Infor QMS / CloudSuite Quality**: Inspection plan and sampling configuration integrated with supply chain execution
- **Dedicated QMS platforms** (e.g., MasterControl, ETQ, Arena) integrated via middleware to core ERP for regulated industries requiring deeper CAPA/document control than native ERP QM modules provide

[Inference] Exact module names, configuration terminology, and available sampling standard libraries vary by ERP vendor and release version; current vendor documentation should be consulted for implementation-specific configuration steps.

### Common Implementation Pitfalls

- Over-inspecting low-risk characteristics (100% inspection where statistical sampling would suffice), inflating inspection lead time and cost
- Under-configuring sampling for safety-critical or regulated characteristics where sampling risk is legally or contractually unacceptable
- Failing to synchronize inspection lot stock status with MRP-relevant stock categories, causing false material shortages
- Inconsistent defect coding (free-text instead of standardized catalogs), which undermines quality trend analysis and vendor scorecards
- Static sampling plans that never incorporate vendor/process performance feedback (no skip-lot progression for high-performing suppliers)

### Related Topics

- Statistical Process Control (SPC) and Control Charts
- Quality Notifications and Corrective/Preventive Action (CAPA)
- Vendor Quality Rating and Approved Vendor Lists
- Inspection Lot Stock Status and MRP Availability Impact
- Certificate of Analysis / Certificate of Conformance Processing
- ANSI/ASQ Z1.4 and Z1.9 Sampling Standards
- Batch Traceability and Genealogy
- Non-Conformance Management and Material Review Board Processes