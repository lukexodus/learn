## CAD to ERP Integration

### Overview

**Key Points**

- CAD-to-ERP integration is the specific technical pathway by which data authored in Computer-Aided Design tools (SolidWorks, Autodesk Inventor, Creo, CATIA, NX, Autodesk Fusion) becomes usable manufacturing data (item masters, BOMs, routings) inside an ERP/MRP system
- Distinct from the broader PLM-to-ERP integration discussed previously: CAD-to-ERP can occur **with or without an intermediate PDM/PLM layer** — smaller manufacturers without full PLM often integrate CAD directly to ERP, while larger organizations route CAD data through PDM/PLM first (CAD → PDM/PLM → ERP)
- The core technical challenge is extracting structured, planning-usable data (part numbers, quantities, structure, material) from CAD-native formats that are optimized for geometric representation, not transactional planning

### CAD-to-ERP Without PDM/PLM (Direct Integration)

Many small-to-mid-size manufacturers, particularly those using SolidWorks or similar desktop CAD without a full PLM investment, integrate CAD directly to ERP.

#### Typical Data Extracted from CAD

- **Part/assembly structure** — the CAD assembly tree, which becomes the basis for an as-designed BOM structure
- **Part properties/custom properties** — CAD systems allow custom metadata fields on parts (part number, description, material, revision, weight) that can be mapped directly to ERP item master fields
- **Quantities per assembly** — how many of each component appear in a parent assembly, extracted from the CAD BOM table
- **Drawing references** — associated 2D drawing files/PDFs for manufacturing reference

#### Direct Integration Architecture

```mermaid
flowchart LR
    A[CAD Assembly - SolidWorks/Inventor] --> B[CAD BOM Export]
    B --> C{Integration Method}
    C -- Native Connector --> D[ERP CAD Connector/Add-in]
    C -- File Export --> E[CSV/XML Export]
    C -- API --> F[CAD API - e.g. SolidWorks API]
    D --> G[ERP Item Master]
    E --> G
    F --> G
    G --> H[ERP Engineering/Manufacturing BOM]
```

- **Native ERP connectors/add-ins** — many mid-market ERPs (e.g., NetSuite, Epicor, SYSPRO) and manufacturing-focused ERPs offer CAD add-ins that read the active CAD assembly and push structure directly into ERP, often as an in-CAD-application toolbar/plugin
- **File-based export/import** — CAD BOM exported as CSV, Excel, or XML and imported into ERP via a mapping template; simpler but manual and prone to human error in the transfer step
- **API-driven custom integration** — CAD systems (SolidWorks API, Inventor API via .NET) expose programmatic access to assembly structure and custom properties, enabling custom scripts/middleware to push data to ERP APIs; common where off-the-shelf connectors don't fit the specific ERP or CAD combination

### CAD-to-ERP Through PDM/PLM (Mediated Integration)

Where PDM/PLM is in place (see prior module), CAD does not integrate directly to ERP; instead, CAD data flows into PDM/PLM first, and the previously-described EBOM-to-MBOM transformation governs what reaches ERP.

```mermaid
flowchart LR
    A[CAD Files] --> B[PDM Vault - Check-in/Version Control]
    B --> C[PLM EBOM]
    C --> D[Release/ECO Approval]
    D --> E[EBOM-to-MBOM Transformation]
    E --> F[ERP Item Master + MBOM]
```

This mediated path is generally preferred at scale because it introduces formal revision control and change management (ECR/ECO/ECN) between the CAD author's working file and the ERP-consumed data — direct CAD-to-ERP integration typically lacks this governance layer.

### Field Mapping Between CAD and ERP

A central and often underestimated integration task is mapping CAD-native metadata fields to ERP item master fields, since the two systems model parts for different purposes.

| CAD Concept | Typical ERP Mapping | Notes |
| --- | --- | --- |
| Custom property: Part Number | Item Number | Often requires a numbering scheme reconciliation if CAD allows free-text part numbers |
| Custom property: Description | Item Description | May need truncation/formatting to fit ERP field length limits |
| Material property | Item attribute: Material | Used for costing and sourcing in ERP |
| Assembly BOM quantity | BOM line quantity | Usually 1:1, but assemblies with configurable/suppressed components require care |
| Revision/version | Item Revision | Requires an agreed revision-naming convention shared across CAD and ERP |
| Reference/virtual parts (weldments, sketches) | Excluded from ERP BOM | CAD assemblies often include non-physical modeling artifacts that must be filtered out before ERP import |
| Configuration/variant name | ERP configured item or option code | Complex CAD configurations may require an explicit mapping table to ERP option/variant codes |

### Handling CAD-Specific Structures Not Meaningful to ERP

- **Reference geometry and sketches** — CAD assembly trees often include non-physical items (sketches, reference planes, weld symbols) that must be filtered out during export; an unfiltered CAD BOM export will pollute the ERP BOM with non-procurable, non-manufacturable line items
- **Phantom/virtual assemblies** — some CAD assemblies exist purely for design organization and do not correspond to a physically built or purchased sub-assembly; these must either be flagged as ERP "phantom" BOM items (exploded during MRP planning rather than separately planned/stocked) or excluded entirely
- **Multi-body parts** — a single CAD part file can contain multiple physical bodies (common in weldment or sheet metal design); this requires a defined rule for whether each body becomes a separate ERP item or remains a single item, since ERP's item master assumes one master record per discretely planned/stocked item
- **Configurations/design tables** — CAD systems supporting design tables (e.g., SolidWorks configurations) generate multiple part variants from one base file; each configuration intended for manufacture typically requires its own ERP item number, and the mapping from CAD configuration name to ERP item number must be explicit and maintained

### Synchronization Triggers and Timing

- **Manual/on-demand push** — an engineer explicitly triggers the CAD-to-ERP sync when a design is ready, common in direct (non-PLM) integrations
- **Release-triggered sync** — in PLM-mediated integrations, the sync fires automatically when an ECO is approved/released, not when the CAD file is merely saved, preventing unreleased/in-work design changes from reaching ERP planning
- **Revision-triggered sync** — a new CAD revision automatically creates or updates a corresponding ERP item revision, often requiring effectivity-date handling identical to that discussed under PLM-ERP integration

### Common Failure Modes

- **Duplicate or orphaned item creation** — if the CAD-to-ERP mapping is not idempotent (re-running an import creates a new item instead of updating the existing one), duplicate item masters accumulate in ERP; a stable, unique key (typically the part number, consistently enforced between CAD and ERP) is required to prevent this
- **BOM structure mismatch** — importing the CAD assembly structure as-is into ERP without adapting it to a manufacturing sequence produces an MBOM unsuitable for shop floor use (see EBOM-to-MBOM discussion in the prior module); this is the most common reason organizations move from direct CAD-ERP integration to a PLM-mediated approach as complexity grows
- **Unit of measure and precision mismatches** — CAD systems typically model dimensions in engineering units (mm, inches) with high geometric precision; ERP costing/planning may use different units of measure (each, kg, length) requiring explicit conversion logic
- **Uncontrolled revision proliferation** — without governance, every minor CAD save can be mistaken for a revision-worthy change if the integration syncs too eagerly; standard practice is to sync only at defined release milestones, not on every file save

### Implementation Considerations

- **Direct integration is a starting point, not necessarily an end state**: organizations frequently outgrow direct CAD-to-ERP integration as product complexity, variant count, or change-control requirements increase, migrating to a PDM/PLM-mediated architecture; recognizing this trajectory early can inform initial tool selection [Inference: this progression is commonly observed and recommended in manufacturing systems implementation practice, though the specific threshold at which direct integration becomes insufficient varies by organization size and product complexity]
- **Governance of the "as-designed to as-planned" translation**: regardless of whether PLM sits in the middle, some human or rules-based judgment is required to convert a CAD assembly (optimized for geometric/functional clarity) into an ERP BOM (optimized for procurement and shop floor sequencing); this logic should be documented and consistently applied, not left to ad hoc interpretation at each export
- **Testing with representative complexity**: CAD-to-ERP integrations that work cleanly on simple assemblies often fail on real-world complexity (multi-configuration files, weldments, purchased hardware mixed with fabricated parts); validation should specifically include these edge cases before production rollout
- **Data ownership after go-live**: once ERP is populated from CAD, a policy must define whether ERP-side item attributes (cost, lead time, sourcing) can be edited independently in ERP without needing to round-trip through CAD, since CAD systems have no native concept of these manufacturing/planning attributes

### Related Topics

- PLM and PDM Fundamentals
- EBOM-to-MBOM Transformation Rules
- Bill of Materials Structures in MRP
- Item Master Data Governance
- Engineering Change Order (ECO) Workflow Design
- Configuration Management for Variant Products