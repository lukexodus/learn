## Data Mapping and Transformation Rules


### Definition and Purpose

Data Mapping and Transformation Rules is the technical design discipline that defines, field by field, how each legacy data element identified during Legacy Data Inventory and Analysis is converted into the structure and values required by the target ERP system. Where inventory and analysis established *what exists* and Data Migration Strategy and Scope established *what should move and under what governance*, mapping and transformation rules define the precise, executable logic that a Conversion RICEFW object implements — the field-level bridge between legacy source and target structure.

This discipline is where abstract migration scope becomes concrete technical specification, and it is typically the most detailed and time-consuming documentation activity within the Conversion category of RICEFW objects, since even a single data object commonly involves dozens of individual field-level mapping decisions.

### Position in the Implementation Lifecycle

```mermaid
flowchart LR
    A[Legacy Data Inventory and Analysis] --> B[Data Migration Strategy and Scope]
    B --> C[Data Mapping and Transformation Rules]
    C --> D[Conversion Object Technical Specification]
    D --> E[Mock Load Cycle Execution]
    E --> F[Data Quality Validation]
```

### Core Mapping Categories

```mermaid
flowchart TD
    Mapping[Data Mapping and Transformation] --> Direct[Direct One-to-One Mapping]
    Mapping --> ValueXform[Value Transformation Mapping]
    Mapping --> Structural[Structural Transformation Mapping]
    Mapping --> Derived[Derived/Calculated Field Mapping]
    Mapping --> Default[Default Value Assignment]
```

### Direct One-to-One Mapping

The simplest mapping category, where a legacy field's value is copied directly into the corresponding target field without transformation, typically applying only when both systems represent the same data element in an identical, compatible format.

**Key Points**

- Even seemingly straightforward direct mappings should be explicitly documented rather than assumed, since undocumented "obvious" mappings are a common source of confusion during technical build when a developer unfamiliar with the source system's field semantics makes an incorrect assumption

### Value Transformation Mapping

Applies when the legacy and target fields represent the same underlying concept but use different coded values, formats, or units, requiring an explicit translation table or conversion formula.

**Common Value Transformation Examples:**

| Transformation Type | Example |
| --- | --- |
| Code Value Translation | Legacy status code "A" (Active) maps to target status code "10" (Released) |
| Unit of Measure Conversion | Legacy quantity in pounds converted to target system's kilogram-based unit of measure |
| Date Format Conversion | Legacy date format MM/DD/YYYY converted to target system's required YYYY-MM-DD format |
| Currency/Rounding Rule Application | Legacy amount rounded per target system's statutory rounding convention (referenced in Finance Configuration) |

**Value Translation Table Example:**

| Legacy Value | Target Value | Notes |
| --- | --- | --- |
| "A" | "10" (Released) | Active status |
| "I" | "20" (Blocked) | Inactive status |
| "P" | "05" (Draft) | Pending status |
| (blank/null) | "05" (Draft) | Default applied per business rule when legacy value missing |

**Key Points**

- Value translation tables should be reviewed and approved by the business data owner identified during Data Migration Strategy and Scope, not solely determined by the technical migration team, since the business meaning of a legacy code value is not always self-evident from the code itself and may require institutional knowledge to interpret correctly

### Structural Transformation Mapping

Applies when the legacy and target systems organize related data differently at a structural level — for example, where the legacy system stores data in a single flat table that the target system splits across multiple related objects, or vice versa.

```mermaid
flowchart LR
    subgraph Legacy["Legacy Structure"]
        A[Single Customer Record: Name, Address, Credit Terms, Contact combined]
    end
    subgraph Target["Target Structure"]
        B[Customer Master: Name, Address]
        C[Customer Credit Profile: Credit Terms]
        D[Customer Contact: Contact Details]
    end
    A --> B
    A --> C
    A --> D
```

**Key Points**

- Structural transformation is typically the most technically complex mapping category, since it requires the transformation logic to correctly split, merge, or restructure relationships between records — not merely translate individual field values — and errors here are more likely to produce referential integrity issues discovered during validation rather than simple value-level discrepancies

### Derived and Calculated Field Mapping

Applies when a target field has no direct legacy equivalent but can be calculated or derived from a combination of other legacy fields or business rules.

**Common Derivation Patterns:**

| Pattern | Example |
| --- | --- |
| Concatenation | Target "Full Address" field derived by concatenating legacy Street, City, and Postal Code fields |
| Conditional Logic | Target "Customer Risk Category" derived from a combination of legacy credit history and order volume fields, applying a defined business rule |
| Aggregation | Target "Year-to-Date Sales" derived by summing legacy transaction records within the current fiscal year |
| Reference Lookup | Target field populated by looking up a value in a separately migrated reference/configuration table (e.g., mapping a legacy region code to a newly configured Sales Organization from Enterprise Structure Configuration) |

**Key Points**

- Derived field logic should be documented with the same rigor as any Functional Specification business rule section, including explicit handling of edge cases (e.g., what value is derived when a required source field for the calculation is itself missing or invalid)

### Default Value Assignment

Applies when a target field is mandatory but has no legacy source data available at all, requiring an agreed default value or a defined business process to populate it post-migration.

**Key Points**

- Default value assignment should be a deliberate, documented business decision rather than a technical convenience chosen unilaterally by the migration team, since an inappropriate default (e.g., defaulting all migrated customers to a specific payment term without business validation) can introduce systematic errors that are difficult to detect after the fact, since the data appears complete even though its values are not accurate
- Where a genuinely appropriate default cannot be determined, an alternative approach is defining a post-migration remediation task list, migrating the record with a flag indicating manual enrichment is required rather than a potentially misleading default value

### Data Mapping Document Structure

A complete Data Mapping and Transformation specification typically follows a structured format, cross-referenced to its Conversion RICEFW object and originating Requirement ID.

| Field | Content |
| --- | --- |
| Mapping ID | Unique reference, linked to Conversion RICEFW ID |
| Legacy Source Field | Source system, table, and field name |
| Target Field | Target system object and field name |
| Mapping Type | Direct, value transformation, structural, derived, or default |
| Transformation Logic | Precise rule, formula, or lookup table reference |
| Data Owner Approval | Business sign-off confirming mapping accuracy |
| Exception Handling | Defined behavior when source data does not conform to expected mapping conditions |

### Example Mapping Specification Excerpt

**Object**: Customer Master | **Conversion RICEFW ID**: RICEFW-C-003

| Legacy Field | Target Field | Mapping Type | Logic |
| --- | --- | --- | --- |
| CUST_NAME | Customer Name | Direct | Copy as-is |
| CUST_STATUS | Account Status | Value Transformation | "A"→"10", "I"→"20", blank→"05" (see translation table) |
| STREET, CITY, ZIP | Full Address | Derived (Concatenation) | Concatenate with defined delimiter and formatting rule |
| (no legacy equivalent) | Customer Risk Category | Default | Default to "Standard" pending post-migration credit review |
| REGION_CODE | Sales Organization | Derived (Reference Lookup) | Lookup against Enterprise Structure region-to-SalesOrg mapping table |

### Validation Against Mock Load Results

Mapping rules should be validated iteratively against the mock load cycle structure established in Data Migration Strategy and Scope, since theoretical mapping logic frequently reveals edge cases only when applied against the full, real data volume and variety profiled during Legacy Data Inventory and Analysis.

```mermaid
flowchart TD
    A[Mapping Rules Applied in Mock Load Cycle] --> B[Validation Against Target Data Requirements]
    B --> C{Exceptions or Failures Found?}
    C -->|Yes| D[Refine Mapping Rule or Escalate for Business Decision]
    D --> A
    C -->|No| E[Mapping Rule Confirmed for Cutover]
```

### Common Pitfalls

- Leaving "obvious" direct mappings undocumented, causing confusion or incorrect assumptions during technical build by developers unfamiliar with legacy field semantics
- Determining value translation tables or default values unilaterally within the technical team without business data owner validation, embedding incorrect business assumptions into migrated data
- Underestimating structural transformation complexity, leading to referential integrity issues that surface only during mock load validation rather than during design
- Failing to document exception handling for derived and calculated fields, leaving undefined behavior when required source data is missing or malformed
- Treating the first draft of mapping rules as final rather than iteratively refining them against real mock load cycle results and the full data quality profile from Legacy Data Inventory and Analysis

**Next Steps**

- Data Migration Strategy and Scope
- Legacy Data Inventory and Analysis
- RICEFW Objects: Reports, Interfaces, Conversions, Enhancements, Forms, and Workflows
- Functional and Technical Specifications
- Data Cleansing and Enrichment Techniques
- Master Data Configuration and Governance