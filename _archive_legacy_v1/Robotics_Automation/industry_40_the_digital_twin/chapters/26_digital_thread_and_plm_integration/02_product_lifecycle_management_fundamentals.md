## Product Lifecycle Management Fundamentals


### Overview

Product Lifecycle Management (PLM) is the discipline and enterprise software category that governs the creation, storage, versioning, and controlled evolution of all data describing a product from initial concept through design, manufacturing, service, and retirement. PLM is the primary system of record supplying the "as-designed" and "as-planned" states referenced by the Digital Thread, and it is the authoritative source of engineering data that a Digital Twin's static/structural model is typically initialized from.

### Core Domains of PLM

1. **Product Data Management (PDM)** — CAD file management, revision control, and part numbering; the foundational, narrower predecessor of full PLM.
2. **Bill of Materials (BOM) Management** — Structured hierarchical part lists, existing in multiple views: EBOM (Engineering BOM, design-oriented), MBOM (Manufacturing BOM, production-oriented), and SBOM (Service BOM, maintenance-oriented).
3. **Change Management** — Formal workflows (Engineering Change Request → Engineering Change Order → Engineering Change Notice) governing how modifications propagate through the product record.
4. **Configuration Management** — Tracking of product variants, effectivity (which configuration applies to which serial number/date range), and baseline definitions.
5. **Requirements Management** — Linking functional/regulatory requirements to design elements (often overlapping with MBSE tooling).
6. **Compliance and Quality** — Regulatory documentation, material compliance (e.g., RoHS, REACH), and quality records (non-conformance reports, corrective actions).

### The PLM Lifecycle Stages

```mermaid
flowchart LR
    A[Concept &<br/>Requirements] --> B[Design &<br/>Development]
    B --> C[Engineering<br/>Change Control]
    C --> D[Manufacturing<br/>Planning - MBOM]
    D --> E[Production &<br/>As-Built Records]
    E --> F[Service &<br/>Maintenance]
    F --> G[Retirement /<br/>Disposal]
    F -.Feedback.-> A
```

### Key Points

- **PDM is a subset of PLM, not a synonym**: PDM manages CAD/document files and revisions; PLM extends this to full lifecycle governance including change control, compliance, and cross-department collaboration (engineering, manufacturing, quality, service).
- **EBOM vs. MBOM distinction is foundational**: The EBOM reflects how a product is *designed* (functional groupings); the MBOM reflects how it is *actually built* (assembly sequence, purchased vs. fabricated parts, packaging). Reconciling these two views is a core PLM function.
- **Effectivity governs configuration over time**: A part or design change is not simply "current" or "obsolete" — it is effective for a specific date range, serial number range, or lot, which is essential for supporting field units built under different configurations.
- **Engineering Change workflows are formally staged**: An Engineering Change Request (ECR) proposes a change and captures justification; on approval it becomes an Engineering Change Order (ECO) authorizing implementation; the resulting Engineering Change Notice (ECN) documents what was actually changed and where.
- **PLM feeds, but does not replace, ERP and MES**: PLM governs *what* the product is (design intent, structure, compliance); ERP governs *resource planning and cost* (inventory, procurement, scheduling); MES governs *shop-floor execution* (work orders, as-built capture). These three systems are commonly integrated but serve distinct systems-of-record roles.

### Example: Engineering Change Order (ECO) State Machine

```mermaid
stateDiagram-v2
    [*] --> Draft
    Draft --> Submitted : Engineer submits ECR
    Submitted --> UnderReview : Change board assigns reviewers
    UnderReview --> Rejected : Impact analysis fails
    UnderReview --> Approved : Impact analysis passes
    Approved --> Implemented : ECO executed, ECN issued
    Implemented --> [*]
    Rejected --> [*]
```

### Example: BOM Reconciliation Logic (Python)

A simplified illustration of comparing an EBOM and MBOM to flag discrepancies requiring reconciliation before release to manufacturing.

```python
ebom = {
    "PART-100": {"qty": 1, "description": "Housing Assembly"},
    "PART-101": {"qty": 4, "description": "M4 Bolt"},
    "PART-102": {"qty": 1, "description": "PCB Assembly"}
}

mbom = {
    "PART-100": {"qty": 1, "description": "Housing Assembly"},
    "PART-101": {"qty": 6, "description": "M4 Bolt"},   # extra bolts for fixturing
    "PART-103": {"qty": 1, "description": "Shipping Foam Insert"}  # packaging-only, no EBOM equivalent
}

def reconcile_boms(ebom, mbom):
    discrepancies = []
    all_parts = set(ebom) | set(mbom)
    for part in all_parts:
        e_qty = ebom.get(part, {}).get("qty")
        m_qty = mbom.get(part, {}).get("qty")
        if e_qty != m_qty:
            discrepancies.append({
                "part": part,
                "ebom_qty": e_qty,
                "mbom_qty": m_qty
            })
    return discrepancies

result = reconcile_boms(ebom, mbom)
```

**Output**:

```python
[
    {'part': 'PART-101', 'ebom_qty': 4, 'mbom_qty': 6},
    {'part': 'PART-102', 'ebom_qty': 1, 'mbom_qty': None},
    {'part': 'PART-103', 'ebom_qty': None, 'mbom_qty': 1}
]
```

This flags: extra bolts added for manufacturing fixturing (expected), a PCB present in design but missing from the manufacturing plan (requires investigation), and a packaging-only part with no design equivalent (expected, since packaging is typically MBOM-only).

### PLM Data Model Comparison

| Concept | EBOM | MBOM | SBOM |
| --- | --- | --- | --- |
| Perspective | Design/functional | Manufacturing/assembly | Service/maintenance |
| Owning Discipline | Engineering | Manufacturing Engineering | Field Service |
| Typical Grouping | By function/subsystem | By assembly sequence | By replaceable unit |
| Includes Packaging/Consumables | No | Yes | Partial (service kits) |

### Illustration: PLM as Central Hub (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300">
\<style\>
.hub { fill: #1e293b; stroke: #a78bfa; stroke-width: 3; rx: 10; }
.box { fill: #1e293b; stroke: #60a5fa; stroke-width: 2; rx: 8; }
.label { fill: #f1f5f9; font-family: monospace; font-size: 12px; }
.arrow { stroke: #94a3b8; stroke-width: 2; fill: none; }
.title { fill: #f8fafc; font-family: monospace; font-size: 14px; font-weight: bold; }
\</style\>
<text x="230" y="24" class="title">PLM as Central Hub (svg_diagram)</text>
<rect x="270" y="120" width="160" height="60" class="hub" />
<text x="295" y="155" class="label">PLM Core</text>
<rect x="270" y="20" width="160" height="50" class="box" />
<text x="285" y="50" class="label">Requirements (ALM)</text>
<rect x="20" y="120" width="160" height="50" class="box" />
<text x="45" y="150" class="label">ERP (Cost/Supply)</text>
<rect x="520" y="120" width="160" height="50" class="box" />
<text x="545" y="150" class="label">MES (Shop Floor)</text>
<rect x="270" y="230" width="160" height="50" class="box" />
<text x="290" y="260" class="label">Digital Twin / CMMS</text>
<path d="M350 70 V120" class="arrow" />
<path d="M270 150 H180" class="arrow" />
<path d="M430 150 H520" class="arrow" />
<path d="M350 180 V230" class="arrow" />
</svg>

### [Inference] Integration Considerations

Because PLM, ERP, and MES are typically procured from different vendors with divergent data models, most enterprise deployments rely on middleware integration platforms or standardized exchange formats (such as ISO 10303 STEP or vendor-specific connectors) to keep BOM structures and change records synchronized across systems, since achieving true real-time consistency across independently-owned databases generally requires an explicit integration layer rather than direct database coupling.

### Conclusion

PLM fundamentals establish the authoritative "as-designed" and "as-planned" product record that everything downstream — manufacturing execution, field service, and digital twin initialization — ultimately depends on. Its rigor in change control, BOM reconciliation, and effectivity management directly determines whether the broader Digital Thread can maintain trustworthy traceability across a product's full lifecycle.

**Related Topics**

- Engineering Change Order (ECO) workflow automation
- EBOM-to-MBOM transformation and reconciliation tooling
- Configuration effectivity and serial-number-based baselining
- Integration patterns between PLM, ERP, and MES
- Model-Based Definition (MBD) and the shift away from 2D drawings
- Compliance tracking (RoHS/REACH) within PLM systems
- PLM's role in Digital Twin initialization and static model provisioning