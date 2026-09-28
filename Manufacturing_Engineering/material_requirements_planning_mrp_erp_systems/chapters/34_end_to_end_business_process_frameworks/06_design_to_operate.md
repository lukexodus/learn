## Design to Operate

### Overview

Design to Operate (D2O) is an end-to-end business process framework that governs the complete lifecycle of a physical asset or facility, spanning from initial engineering design through construction, commissioning, operational use, maintenance, and eventual decommissioning. Within an MRP/ERP context, D2O integrates engineering data (bills of materials, specifications, drawings) with procurement, project systems, plant maintenance, and asset accounting modules to ensure that what is designed is accurately reflected in what is built, operated, and maintained.

D2O is most prominent in capital-intensive industries — utilities, oil & gas, chemicals, heavy manufacturing, and infrastructure — where the cost of design-operations misalignment (e.g., as-built deviating from as-designed) creates significant downstream maintenance, safety, and compliance risk.

### Key Points

- **Scope**: Covers the full asset lifecycle — Design → Procure → Build/Construct → Commission → Operate → Maintain → Decommission.
- **Core integration**: Engineering Bill of Materials (EBOM) must reconcile with Manufacturing/Maintenance BOM (MBOM) and the as-built equipment master in the ERP's Plant Maintenance (PM) or Enterprise Asset Management (EAM) module.
- **Master data backbone**: Functional Location, Equipment Master, and Material Master records anchor the transition from project-based design data into operational asset records.
- **Handover event**: The critical control point is the "Design-to-Operate handover" (or "Golden Handover"), where project/engineering data is formally transferred into the operational systems of record.
- **Change control**: Engineering Change Management (ECM) processes must propagate changes across design, procurement, and maintenance records to prevent configuration drift.

### Process Stages

**1. Design Stage**

- Engineering teams create EBOM, technical specifications, drawings (CAD/PLM), and equipment classification schemes.
- Data typically resides in a PLM (Product Lifecycle Management) system, later interfaced to ERP.
- Outputs: EBOM, equipment tag numbers, functional location hierarchy proposal, material specifications.

**2. Procure Stage**

- EBOM items are converted into purchasable Material Master records.
- Procurement (MM module) issues Purchase Requisitions/Orders against project WBS elements (in Project Systems, PS).
- Vendor documentation (O&M manuals, certificates, spare parts lists) is captured for later handover to maintenance.

**3. Build/Construct Stage**

- Physical construction or assembly occurs; project costs are tracked against WBS elements.
- As-built deviations from design are logged and reconciled against the EBOM.
- Progress and milestone billing tracked via Project Systems.

**4. Commissioning Stage**

- Equipment is tested, punch-listed, and formally accepted.
- Functional Locations and Equipment Master records are created or finalized in the EAM/PM module.
- Bills of Material convert from EBOM/project structure to a Maintenance BOM tied to Functional Location/Equipment.

**5. Operate Stage**

- Asset enters productive use; Plant Maintenance executes preventive/corrective maintenance against the Equipment Master.
- Asset Accounting (FI-AA) begins depreciation based on capitalized project costs (Asset Under Construction → Fixed Asset settlement).

**6. Maintain Stage**

- Maintenance Plans, Task Lists, and spare parts BOMs reference the operational Equipment Master and Material Master.
- Reliability data (failure codes, MTBF/MTTR) feeds back into engineering for design improvement — closing the loop.

**7. Decommission Stage**

- Asset retirement, equipment master deactivation, and asset accounting write-off/disposal.

### Master Data Relationships

| Design-Side Object | Operate-Side Object | Reconciliation Mechanism |
| --- | --- | --- |
| Engineering BOM (EBOM) | Maintenance BOM (MBOM) | BOM transfer/conversion program |
| Project WBS Element | Asset Under Construction (AUC) | Settlement rule |
| Design Equipment Tag | Equipment Master / Functional Location | Handover mapping table |
| Technical Specification | Material Master (Classification/Class System) | Characteristic value transfer |
| Vendor O&M Documentation | Document Management System (DMS) link on Equipment Master | Document Info Record linkage |

### Diagram: D2O Process Flow (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 260">
<text x="450" y="20" text-anchor="middle" font-size="14" font-weight="bold">Design to Operate — End-to-End Flow (svg_diagram)</text>
<g font-size="11" text-anchor="middle">
<rect x="10" y="60" width="100" height="50" fill="#dbeafe" stroke="#1e3a8a" />
<text x="60" y="90">Design<tspan x="60" dy="14">(EBOM/PLM)</tspan></text>



```
<rect x="130" y="60" width="100" height="50" fill="#dbeafe" stroke="#1e3a8a" />
<text x="180" y="90">Procure<tspan x="180" dy="14">(MM/PS)</tspan></text>

<rect x="250" y="60" width="100" height="50" fill="#dbeafe" stroke="#1e3a8a" />
<text x="300" y="90">Build<tspan x="300" dy="14">(PS/WBS)</tspan></text>

<rect x="370" y="60" width="100" height="50" fill="#fef3c7" stroke="#92400e" />
<text x="420" y="90">Commission<tspan x="420" dy="14">(Handover)</tspan></text>

<rect x="490" y="60" width="100" height="50" fill="#dcfce7" stroke="#166534" />
<text x="540" y="90">Operate<tspan x="540" dy="14">(EAM/PM)</tspan></text>

<rect x="610" y="60" width="100" height="50" fill="#dcfce7" stroke="#166534" />
<text x="660" y="90">Maintain<tspan x="660" dy="14">(PM/CMMS)</tspan></text>

<rect x="730" y="60" width="100" height="50" fill="#fee2e2" stroke="#991b1b" />
<text x="780" y="90">Decommission<tspan x="780" dy="14">(FI-AA)</tspan></text>

<line x1="110" y1="85" x2="130" y2="85" stroke="black" marker-end="url(#arrow)" />
<line x1="230" y1="85" x2="250" y2="85" stroke="black" marker-end="url(#arrow)" />
<line x1="350" y1="85" x2="370" y2="85" stroke="black" marker-end="url(#arrow)" />
<line x1="470" y1="85" x2="490" y2="85" stroke="black" marker-end="url(#arrow)" />
<line x1="590" y1="85" x2="610" y2="85" stroke="black" marker-end="url(#arrow)" />
<line x1="710" y1="85" x2="730" y2="85" stroke="black" marker-end="url(#arrow)" />

<path d="M 660 110 Q 400 180 60 110" fill="none" stroke="#7c2d12" stroke-dasharray="4,3" marker-end="url(#arrow)" />
<text x="360" y="195" fill="#7c2d12">Reliability feedback loop to Engineering</text>
```

</g>
</svg>

### Diagram: Handover Data Model

```mermaid
erDiagram
    PROJECT_WBS ||--o{ EQUIPMENT_MASTER : "settles to / creates"
    EBOM ||--o{ MBOM : "converts to"
    EQUIPMENT_MASTER ||--o{ FUNCTIONAL_LOCATION : "installed at"
    EQUIPMENT_MASTER ||--o{ MAINTENANCE_PLAN : "maintained by"
    MATERIAL_MASTER ||--o{ MBOM : "component of"
    EQUIPMENT_MASTER ||--o{ ASSET_MASTER : "capitalized as"
    VENDOR_DOC ||--o{ EQUIPMENT_MASTER : "attached to"
```

### Example

A utility company builds a new substation transformer:

1. **Design**: Engineering creates the EBOM for the transformer assembly in the PLM system, including bushings, cooling fans, and protection relays as line items.
2. **Procure**: The EBOM feeds Material Requirements Planning; a Purchase Order for the transformer is placed against WBS element `PRJ-2026-SUBSTATION-04`.
3. **Build**: The transformer is delivered and installed; construction costs post to the Asset Under Construction (AUC) account tied to the WBS.
4. **Commission**: Field testing confirms the unit meets spec. Functional Location `SUB04-TXF-01` is created, and Equipment Master record `10004521` is generated, referencing the EBOM-derived MBOM.
5. **Operate**: The AUC balance settles to a Fixed Asset record; depreciation begins.
6. **Maintain**: A preventive maintenance plan (annual oil test, thermal scan) is scheduled against Equipment `10004521`.
7. **Feedback**: After three thermal-related failures across the fleet, reliability engineering flags the cooling fan model for redesign — closing the loop back to Design.

### Common Pitfalls

- **Data silos**: PLM and ERP treated as disconnected systems, causing manual re-entry and transcription errors during handover.
- **Incomplete handover packages**: Missing O&M manuals, spare parts lists, or warranty data at commissioning, discovered only after first failure.
- **BOM divergence**: EBOM never reconciled against as-built reality, leading to inaccurate MBOM and incorrect spare parts stocking.
- **Premature capitalization**: Assets settled to Fixed Asset before commissioning is complete, causing incorrect depreciation start dates.
- **Orphaned Functional Locations**: Structures created without linkage back to originating project, breaking cost traceability.

### Governance Considerations

- A formal **handover checklist/gate review** is standard practice, requiring sign-off from Engineering, Construction, and Operations/Maintenance before an asset transitions to "operate" status. [Inference — specific gate names and approval matrices vary significantly by organization and industry standard (e.g., ISO 55000 asset management framework) rather than being a universal fixed requirement.]
- ISO 55000 (Asset Management) and ISO 15926 (data integration for process industries) are commonly referenced standards for structuring D2O data governance, though exact adoption depends on the organization's industry and maturity level.

### Related Topics

- Engineering Change Management (ECM) and its propagation into MRP/BOM structures
- Plant Maintenance (PM) master data: Functional Locations vs. Equipment Master
- Asset Under Construction (AUC) settlement and Fixed Asset capitalization
- Product Lifecycle Management (PLM) to ERP integration patterns
- Reliability-Centered Maintenance (RCM) and feedback loops to design
- Idea to Market and Plan to Fulfill as adjacent end-to-end frameworks