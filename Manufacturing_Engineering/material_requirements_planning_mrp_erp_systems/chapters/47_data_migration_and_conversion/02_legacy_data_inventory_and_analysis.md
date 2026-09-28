## Legacy Data Inventory and Analysis


### Definition and Purpose

Legacy Data Inventory and Analysis is the discovery discipline that identifies, catalogs, and profiles all data residing in the systems being replaced or integrated, forming the factual foundation upon which Data Migration Strategy and Scope decisions are made. Where migration strategy defines *what should* be migrated and under what governance, inventory and analysis first establishes *what actually exists* — its location, structure, volume, quality condition, and relationships — since strategy decisions made without this factual grounding risk being based on incomplete or inaccurate assumptions about the legacy landscape.

This discipline typically occurs early, often overlapping with Business Process Workshops and Design Sessions, since understanding current-state data realities frequently surfaces process and system details that inform both As-Is documentation and Fit-Gap Analysis.

### Position in the Implementation Lifecycle

```mermaid
flowchart LR
    A[Business Process Workshops] --> B[Legacy Data Inventory and Analysis]
    B --> C[Data Migration Strategy and Scope]
    C --> D[Conversion Object Design]
    D --> E[Mock Data Load Cycles]
```

### Core Inventory and Analysis Activities

```mermaid
flowchart TD
    Analysis[Legacy Data Inventory and Analysis] --> Discovery[System and Source Discovery]
    Analysis --> Cataloging[Data Object Cataloging]
    Analysis --> Profiling[Data Profiling and Quality Assessment]
    Analysis --> Relationship[Relationship and Dependency Mapping]
    Analysis --> Volume[Volume and Growth Analysis]
```

### System and Source Discovery

The first step identifies every system, spreadsheet, database, or manual record source that currently holds data relevant to the business processes in scope for the new ERP implementation.

**Key Points**

- Discovery frequently surfaces "shadow" data sources not initially anticipated — departmental spreadsheets, standalone databases, or manual paper records that have accumulated as informal workarounds around legacy system limitations, often the same limitations later formally documented as pain points during Business Process Workshops
- A common discovery finding is that a single logical data object (e.g., "customer") is actually fragmented across multiple disconnected systems with no authoritative single source, directly informing the data ownership and system-of-record decisions that must be resolved in Data Migration Strategy and Scope

**Discovery Output Structure:**

| System/Source | Data Domain | Technical Platform | Business Owner | In-Scope for Migration? |
| --- | --- | --- | --- | --- |
| Legacy ERP (Finance module) | GL, AP, AR | On-premise relational database | Finance Director | Yes |
| Regional CRM System | Customer master, contacts | Cloud SaaS | Sales Operations | Yes (customer data only) |
| Departmental Spreadsheet | Vendor certifications | Local file, unmanaged | Procurement Manager | Under review |

### Data Object Cataloging

Once sources are discovered, each distinct data object within them is cataloged with sufficient technical and business detail to support later mapping and conversion design.

**Standard Catalog Fields:**

| Field | Content |
| --- | --- |
| Object Name | Business-recognizable name (e.g., "Customer Master," "Open Sales Orders") |
| Source System/Table | Technical location within the source system |
| Record Count | Current volume, informing later performance and effort estimation |
| Field Inventory | Complete list of fields/attributes captured for the object |
| Business Criticality | Relative importance to ongoing operations (informing migration priority within scope) |
| Known Data Owner | Business individual or function accountable for the object's accuracy |

**Key Points**

- Cataloging should capture not only "clean" production fields but also any custom or non-standard fields added to the legacy system over time, since these often carry business-critical information not reflected in the legacy system's original design documentation and may be easily overlooked without direct technical inspection

### Data Profiling and Quality Assessment

Data profiling applies analytical techniques to actual data content — not just structure — to assess real-world data quality condition ahead of migration planning.

**Common Profiling Techniques:**

| Technique | Purpose |
| --- | --- |
| Completeness Analysis | Identifies the percentage of records with populated (non-null) values for each field |
| Uniqueness/Duplicate Analysis | Identifies potential duplicate records based on matching logic (exact match or fuzzy matching on key fields) |
| Format Consistency Analysis | Identifies inconsistent formatting within a single field (e.g., phone numbers stored in multiple formats) |
| Referential Integrity Analysis | Identifies orphaned records referencing a parent object that no longer exists or was never properly linked |
| Value Distribution Analysis | Examines the range and frequency of values in a field, surfacing outliers or clearly erroneous entries |

```mermaid
flowchart TD
    A[Raw Legacy Data] --> B[Completeness Analysis]
    A --> C[Duplicate Analysis]
    A --> D[Format Consistency Analysis]
    A --> E[Referential Integrity Analysis]
    B --> F[Data Quality Findings Report]
    C --> F
    D --> F
    E --> F
    F --> G[Input to Cleansing Strategy in Migration Planning]
```

**Data Quality Scorecard Example:**

| Data Object | Completeness | Duplicate Rate | Format Consistency | Referential Integrity |
| --- | --- | --- | --- | --- |
| Customer Master | 94% | 6% estimated duplicates | Moderate (phone/address formats vary) | 98% (2% orphaned records) |
| Material Master | 88% | Low | High | 99% |
| Vendor Master | 91% | 12% estimated duplicates | Low (significant free-text address entry) | 95% |

$$\text{Completeness Rate} = \frac{\text{Records with Populated Required Field}}{\text{Total Records}} \times 100\%$$

**Key Points**

- Profiling findings directly quantify the cleansing effort that Data Migration Strategy and Scope must plan for; a data object profiled with high duplicate rates or poor referential integrity requires meaningfully more cleansing effort and schedule allowance than one already in good condition
- Profiling should be performed using actual production data extracts rather than sample or test data, since legacy systems frequently accumulate quality issues unevenly across record populations (e.g., older records entered under prior data entry standards may show materially different quality characteristics than recently created records)

### Relationship and Dependency Mapping

Beyond individual object quality, inventory analysis must document how data objects relate to and depend on one another, since migration sequencing (established in Data Migration Strategy and Scope) depends on faithfully preserving these relationships.

```mermaid
flowchart TD
    Customer[Customer Master] --> SalesOrder[Sales Order History]
    Material[Material Master] --> SalesOrder
    Material --> BOM[Bill of Materials]
    Vendor[Vendor Master] --> PO[Purchase Order History]
    Material --> PO
```

**Key Points**

- Dependency mapping directly determines migration sequencing requirements: a transactional object like Sales Order History cannot be meaningfully migrated before its referenced master data objects (Customer Master, Material Master) are already present and correctly mapped in the target system
- Undiscovered or undocumented relationships are a common source of migration defects discovered only during mock load cycles, when referential integrity failures surface unexpected dependency gaps not identified during the initial inventory phase

### Volume and Growth Analysis

Understanding data volume — both current state and historical growth trend — informs migration technical design decisions such as batch sizing, extraction performance planning, and target system sizing considerations referenced in Solution Architecture Design's technical architecture.

**Key Points**

- Volume analysis should distinguish between master data volume (typically stable, slower-growing) and transactional data volume (often substantially larger and faster-growing), since these categories carry materially different migration performance and technical design implications
- Historical growth trend analysis helps validate whether a chosen migration approach (e.g., full historical load vs. limited historical window, as decided in Data Migration Strategy and Scope) remains technically feasible within available migration execution windows, particularly for big-bang cutover scenarios with fixed downtime constraints

### Inventory and Analysis Deliverable Structure

| Deliverable | Content |
| --- | --- |
| System/Source Inventory | Complete catalog of all legacy systems and data sources, including shadow/informal sources |
| Data Object Catalog | Detailed field-level inventory per in-scope data object |
| Data Quality Scorecard | Profiling results per object, quantifying completeness, duplication, consistency, and integrity |
| Relationship/Dependency Map | Documented cross-object dependencies informing migration sequencing |
| Volume and Growth Summary | Current volume and historical trend per object, informing technical design |

### Common Pitfalls

- Relying solely on legacy system documentation or data dictionaries rather than direct profiling of actual production data, missing quality issues that documentation does not reveal
- Overlooking shadow data sources (spreadsheets, standalone databases) that hold business-critical information outside the formally recognized legacy system landscape
- Profiling using unrepresentative sample data rather than full production extracts, understating true data quality issues that vary across the record population
- Failing to document cross-object relationships thoroughly, leading to referential integrity failures discovered late during mock load cycles rather than anticipated during planning
- Treating inventory and analysis as a one-time exercise rather than revisiting findings as migration scope or business requirements evolve during later Data Migration Strategy and Scope refinement

**Next Steps**

- Data Migration Strategy and Scope
- Data Cleansing and Enrichment Techniques
- RICEFW Objects: Reports, Interfaces, Conversions, Enhancements, Forms, and Workflows
- Master Data Configuration and Governance
- Business Process Workshops and Design Sessions
- Solution Architecture Design