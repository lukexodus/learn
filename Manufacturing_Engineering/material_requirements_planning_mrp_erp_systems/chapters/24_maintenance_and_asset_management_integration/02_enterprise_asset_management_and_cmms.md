## Enterprise Asset Management and CMMS


### Overview

Enterprise Asset Management (EAM) and Computerized Maintenance Management Systems (CMMS) are the software backbone for managing the full lifecycle of physical assets — from acquisition through operation, maintenance, and disposal. While often used interchangeably, EAM typically refers to broader, multi-site, financially-integrated asset lifecycle management (often embedded within ERP suites), whereas CMMS traditionally focuses narrowly on maintenance work order management. In modern ERP/MRP contexts, the distinction has blurred as CMMS functionality is frequently a module within a larger EAM/ERP platform.

### Core Concepts

**Asset Register / Equipment Master**

The system of record for every maintainable asset: identification, location, classification, manufacturer data, warranty, financial value, and parent-child hierarchy (functional location structure).

**Functional Location**

A hierarchical representation of where an asset is installed (plant → area → line → machine → component), distinct from the physical equipment itself, allowing equipment to be swapped without losing maintenance history tied to the location.

**Work Order Management**

The core CMMS function: creating, scheduling, assigning, executing, and closing maintenance work orders (corrective, preventive, predictive, or project-based).

**Asset Lifecycle Management**

Tracking an asset from capital acquisition (often integrated with Fixed Asset Accounting) through commissioning, operation, depreciation, and eventual decommissioning/disposal.

**Total Cost of Ownership (TCO)**

Aggregated cost view combining acquisition cost, maintenance labor/parts, downtime cost, and disposal cost — a key EAM analytical output.

### EAM vs. CMMS: Scope Comparison

| Dimension | CMMS | EAM |
| --- | --- | --- |
| Primary Focus | Maintenance work order execution | Full asset lifecycle + financial integration |
| Typical Scope | Single site or maintenance department | Multi-site, enterprise-wide |
| Financial Integration | Limited or none | Deep integration with Fixed Assets, GL, Capital Planning |
| Asset Hierarchy | Often flat or simple | Complex functional location hierarchies |
| Reliability Analytics | Basic reporting | FMEA, RCM, MTBF/MTTR trending, criticality analysis |
| Procurement Integration | Basic parts reordering | Full integration with Procurement, Contracts, Warranty Claims |

### System Architecture

```mermaid
flowchart TB
    subgraph Core["EAM/CMMS Core"]
        A[Asset Register]
        B[Functional Location Hierarchy]
        C[Work Order Management]
        D[Maintenance Planning]
        E[Inventory - Spare Parts]
    end
    subgraph Integration["ERP Integration Points"]
        F[Fixed Asset Accounting]
        G[Procurement / Purchasing]
        H[MRP / Inventory Management]
        I[Production Scheduling / APS]
        J[HR / Workforce Management]
        K[Quality Management]
    end
    subgraph DataSources["Data Sources"]
        L[IoT Sensors / SCADA]
        M[Manual Inspections]
        N[Warranty/OEM Data]
    end

    A --> B
    B --> C
    D --> C
    C --> E
    E --> H
    C --> G
    A --> F
    C --> I
    C --> J
    C --> K
    L --> D
    M --> D
    N --> A
```

### Key Modules and Functions

**Asset/Equipment Master Data Management**

- Unique asset ID, serial number, manufacturer, model
- Technical specifications and classification codes
- Warranty terms and expiration tracking
- Criticality rating (often A/B/C or FMEA-derived)

**Work Order Lifecycle**

1. Request/Notification created (manual, PM-triggered, or PdM-triggered)
2. Planning — parts, labor, tools, permits identified
3. Scheduling — assigned to a maintenance window/technician
4. Execution — technician records findings, parts consumed, labor hours
5. Completion — technical close (history updated) and business close (costs settled)

**Spare Parts Inventory Integration**

Maintenance-critical spares are typically flagged in the material master with a maintenance-relevant indicator, allowing MRP to apply differentiated safety stock policies (criticality-based rather than pure demand-based) since stockouts of critical spares can halt entire production lines.

**Permit-to-Work and Safety Integration**

Lockout/Tagout (LOTO), confined space entry, and hot work permits are frequently embedded in the work order workflow as mandatory approval gates before execution can begin.

**Mobile CMMS**

Field technicians use mobile apps for work order receipt, parts lookup, barcode/QR asset scanning, and digital completion recording — reducing paper-based data loss and enabling real-time status updates back to the scheduling engine.

### Integration with MRP/Production Planning

- **Capacity Blocking** — Scheduled maintenance windows are published to the production scheduling/APS system as unavailable capacity
- **Dependent Demand for Spares** — Maintenance BOMs generate dependent demand through standard MRP explosion logic, identical in mechanism to production BOM explosion
- **Downtime Feedback Loop** — Actual downtime recorded against work orders feeds back into capacity planning assumptions (planned vs. actual machine availability), refining future scheduling accuracy
- **Cost Roll-up** — Maintenance labor and parts costs post to cost centers/asset accounts, informing make-vs-buy and replace-vs-repair decisions

### Example: Functional Location Hierarchy



```
Plant 1000 (Functional Location)
 └── Area: Stamping (FL-1000-STMP)
      └── Line: Press Line 2 (FL-1000-STMP-L2)
           └── Equipment: Press #214 (EQ-00214)
                └── Component: Die Set A (EQ-00214-DIE-A)
```

When Press #214 is replaced with a rebuilt unit, the new equipment record is installed at the same functional location, preserving the maintenance and failure history tied to "Press Line 2" position rather than the physical asset serial number — critical for trend analysis over the life of the production position.

### Key Points

- EAM/CMMS selection (standalone vs. embedded ERP module) is a major architectural decision: standalone CMMS often offers deeper maintenance-specific functionality, while embedded EAM offers tighter MRP/financial integration without middleware
- Master data governance (avoiding duplicate equipment records, consistent functional location naming) is consistently cited as the leading cause of CMMS implementation failure
- Mobile and IoT integration have shifted CMMS from a record-keeping system toward a real-time operational system
- Reliability metrics (MTBF, MTTR, OEE contribution) generated by EAM/CMMS are frequently consumed by Quality Management and Continuous Improvement processes

[Inference] The degree of native integration between EAM/CMMS and MRP varies significantly by vendor and deployment (single-instance ERP suite vs. best-of-breed CMMS connected via middleware/API); specific integration mechanics should be validated against the target platform's documentation.

### Related Topics

- Reliability Centered Maintenance (RCM) Methodology
- Maintenance Bill of Materials (BOM) Structuring
- Overall Equipment Effectiveness (OEE) Measurement
- Fixed Asset Accounting and Depreciation Integration
- IoT Sensor Integration and Historian Platforms
- Spare Parts Inventory Optimization and Criticality Classification