## Data Migration and Validation Exercise


### Purpose and Scope

This capstone exercise simulates the data migration and validation phase that follows blueprint sign-off — the work of extracting master and transactional data from legacy systems, transforming it to fit the target ERP's data model, loading it into the new system, and validating that the migrated data is complete, accurate, and functionally correct. Where the fit-gap and blueprint workshop decides *how the system will work*, this exercise ensures the system has the *correct data to work with* — specifically the Item Master, BOM, Routing, and inventory balance structures established across this chapter's earlier labs, migrated from a simulated legacy source rather than built fresh in the sandbox.

### Position in the Implementation Lifecycle

| Phase | Relationship to This Exercise |
| --- | --- |
| Blueprint | Defines which data objects and fields are required by the to-be process design |
| **Data Migration** | **Extracts, transforms, loads, and validates the actual data populating those objects** |
| Testing | Uses migrated data as the basis for test script execution |
| Go-Live | Migrated data becomes the live production dataset |

**Key Points**

- Data migration is consistently cited as one of the highest-risk phases of ERP implementation precisely because it is often underestimated in early planning — legacy data is frequently incomplete, inconsistent, or encodes business rules (undocumented conventions, informal workarounds) that are not obvious until extraction begins. This exercise is designed to surface that risk directly rather than assume clean source data.

### The ETL Framework: Extract, Transform, Load

| Stage | Activity |
| --- | --- |
| Extract | Pull data from legacy source systems (databases, spreadsheets, flat files) into a staging area |
| Transform | Cleanse, map, and reformat extracted data to match the target ERP's data model and validation rules |
| Load | Insert transformed data into the target system, typically via a data migration/loading tool or API |
| Validate | Confirm loaded data is complete, accurate, and functionally correct within the target system |
| Reconcile | Compare record counts and key values between source and target to confirm nothing was lost or corrupted |

### Step 1: Define Migration Scope and Object Sequence

**1a.** Identify which data objects require migration for the manufacturing planning scope established in this chapter: Item Master, BOM, Routing, Production Versions, on-hand inventory balances, open purchase orders, and open production orders (scheduled receipts).

**1b.** Sequence migration by dependency order — this mirrors the low-level-code dependency logic from the MRP netting labs: objects with no dependencies migrate first, dependent objects follow.

| Sequence | Object | Depends On |
| --- | --- | --- |
| 1 | Unit of Measure / UoM Conversions | None |
| 2 | Work Centers | None |
| 3 | Item Master | UoM |
| 4 | Bill of Materials | Item Master |
| 5 | Routing | Work Centers, Item Master |
| 6 | Production Versions | BOM, Routing |
| 7 | On-Hand Inventory Balances | Item Master |
| 8 | Open Purchase Orders (Scheduled Receipts) | Item Master |
| 9 | Open Production Orders (Scheduled Receipts) | Production Versions |

**Key Points**

- Loading a BOM before its component items exist in the Item Master, or a Production Version before its referenced BOM and Routing alternatives exist, will fail at load time or — worse — load silently with broken references that only surface later during an MRP run, echoing the exact "why won't this order release" diagnostic pattern from the end-to-end MRP cycle lab.

### Step 2: Extract and Profile Legacy Data

**Simulated legacy source**: a flat-file export (CSV) of the legacy Item Master, deliberately including realistic data quality issues for the exercise.

| Legacy Item ID | Description | UoM | Lead Time | Lot Size | Issue Type |
| --- | --- | --- | --- | --- | --- |
| A-1001 | Widget Assembly | EA | 10 |  | Missing lot size |
| A-1002 | widget assembly, sub | ea | 5 | 50 | Inconsistent casing, duplicate-looking description of A-1001 |
| A-1003 | Bracket, Steel | EA |  | 100 | Missing lead time |
| A-1003B | Bracket, Steel (Rev B) | EA | 3 | 100 | Likely duplicate/superseded item |
| A-1004 | Fastener M6 | BOX | 1 | 500 | UoM "BOX" requires conversion factor to target system's base EA |

**2a.** Profile the extracted data: count total records, identify null/blank critical fields, flag likely duplicates (via fuzzy matching on description text), and identify UoM values requiring conversion mapping.

**Key Points**

- **Data profiling before transformation** is the step most commonly skipped under project time pressure, and its omission is a leading cause of "garbage in, garbage out" migrations — loading incomplete or duplicated data quickly, then discovering the problems only once MRP runs produce nonsensical output, is significantly more expensive to remediate than catching it at the profiling stage.

### Step 3: Build the Transformation and Mapping Rules

| Legacy Field | Target Field | Transformation Rule |
| --- | --- | --- |
| Legacy Item ID | Item Number | Direct copy, uppercase-normalized |
| Description (mixed case) | Description | Normalize to consistent case per target system's naming standard |
| UoM (legacy "BOX") | Base UoM + Conversion Factor | Map "BOX" → "EA" with conversion factor (e.g., 1 BOX = 24 EA), requiring lookup against a legacy packaging reference table |
| Lead Time (blank) | Planned Delivery Time | Apply default value per item category, or flag for manual completion — must NOT silently default to zero, since a zero lead time produces an immediately-due Planned Order Release in MRP, a subtle but serious downstream error |
| Lot Size (blank) | Lot Sizing Procedure + Fixed Lot Size | Apply Lot-for-Lot as default procedure when no legacy lot size exists, rather than guessing a fixed quantity |

**3a.** For likely-duplicate items (A-1003 / A-1003B in the example), the transformation step requires an explicit business decision — not an automated resolution — on which record is authoritative and how historical transactions referencing the superseded item ID will be handled. This decision should be documented as a mapping/crosswalk table (old ID → new authoritative ID) for traceability.

### Step 4: Load and Reconcile

**4a.** Load transformed data into the target sandbox using the ERP's standard data migration tooling (e.g., batch input programs, data migration cockpit/workbench tools, or API-based bulk load) rather than manual entry, since manual entry at data-migration volumes is both impractical and highly error-prone.

**4b.** Immediately reconcile record counts between source and target:

| Object | Legacy Record Count | Target Loaded Count | Variance | Explanation Required? |
| --- | --- | --- | --- | --- |
| Item Master | 1,240 | 1,198 | -42 | Yes — likely duplicate consolidation (A-1003/A-1003B pattern), must be documented, not assumed |
| BOM Lines | 4,850 | 4,850 | 0 | No |
| Open Purchase Orders | 310 | 305 | -5 | Yes — investigate whether 5 records failed load due to referencing a consolidated/retired item ID |

**Key Points**

- Any non-zero variance requires an explicit, documented explanation before the migration is considered complete — an unexplained count mismatch is one of the clearest signals of a migration defect, and "the numbers are close enough" is not an acceptable validation standard for master data feeding a planning engine.

### ETL and Validation Flow

```mermaid
flowchart TD
    Legacy["Legacy Source Data (svg_diagram)"] --> Extract["Extract to Staging"]
    Extract --> Profile["Data Profiling: Nulls, Duplicates, Format Issues"]
    Profile --> Transform["Transform: Mapping and Cleansing Rules"]
    Transform --> DupeCheck{"Duplicate/Conflicting Records?"}
    DupeCheck -->|"Yes"| BizDecision["Business Decision: Authoritative Record + Crosswalk"]
    DupeCheck -->|"No"| Load
    BizDecision --> Load["Load into Target Sandbox"]
    Load --> Reconcile["Reconcile Record Counts: Source vs Target"]
    Reconcile --> VarianceCheck{"Variance Explained?"}
    VarianceCheck -->|"No"| Investigate["Investigate Load Failures"]
    VarianceCheck -->|"Yes, documented"| FunctionalValidate["Functional Validation"]
    Investigate --> Load
    FunctionalValidate --> MRPTest["Run Test MRP Cycle Against Migrated Data"]
```

### Step 5: Functional Validation

**5a.** Beyond record-count reconciliation, run a functional validation pass: spot-check a sample of migrated BOMs for correct component quantities against the legacy source, confirm migrated Routings produce reasonable total lead times, and confirm UoM conversions compute correctly (e.g., verify that an inventory balance of "10 BOX" correctly displays/calculates as 240 EA in the target system).

**5b.** Execute a test MRP run (using the same net-change/regenerative logic from the end-to-end MRP cycle lab) against the migrated dataset. This is the most powerful validation technique available: a migrated dataset that produces sensible planned orders, correctly time-phased and correctly quantified, has implicitly validated hundreds of interdependent data relationships (BOM, Routing, Production Version links, lead times, on-hand balances) that would be impractical to check field-by-field.

**5c.** Specifically inspect the test MRP run's exception messages and error log for the same failure signatures diagnosed in the end-to-end MRP lab (no planned order generated, wrong-period demand, conversion failures) — but now treat each one as a potential data migration defect rather than a master-data configuration error, since the underlying symptom is identical and the diagnostic path is the same.

### Common Lab Errors and Diagnostics

**Key Points**

- **Defaulting blank critical fields (lead time, lot size) to zero or an arbitrary value without flagging for review**: as noted in Step 3, a silently-defaulted zero lead time is a particularly dangerous error because it does not cause a load failure — it loads successfully and only manifests as incorrect MRP timing much later.
- **Skipping the duplicate/superseded item resolution step**: loading both A-1003 and A-1003B without a crosswalk decision risks splitting historical demand and BOM references across two item records, corrupting both the migrated inventory position and any BOM using the older item ID as a component.
- **Treating record-count reconciliation as sufficient validation on its own**: a load can match source and target counts exactly while still containing transformation errors (e.g., a UoM conversion factor applied backward, inflating or deflating quantities by the conversion ratio) — count reconciliation confirms completeness, not correctness, and must be paired with the functional/MRP-run validation in Step 5.
- [Inference] Because migrated data quality issues are frequently rooted in undocumented legacy business rules rather than simple technical errors, courses commonly design this exercise with at least one "trap" data quality issue (as with the A-1003/A-1003B duplicate pair above) specifically requiring a business judgment call rather than a mechanical transformation rule — reinforcing that data migration is as much a business decision process as a technical ETL exercise, though the specific traps used vary by course design.

### Related Topics

**Related Topics**

- Master Data Governance and Ongoing Data Quality Management Post-Go-Live
- ETL Tooling and Data Migration Cockpit/Workbench Patterns
- Cutover Planning: Sequencing Final Data Loads Against Go-Live Timing
- Legacy System Decommissioning and Historical Data Archival
- Test Script Design Traceable to Blueprint Decisions
- Capstone: Full ERP Implementation Roadmap from Selection Through Go-Live