## Data Cleansing and Enrichment


### Definition and Purpose

Data Cleansing and Enrichment is the discipline of correcting, standardizing, and augmenting legacy data before or during migration, addressing the quality issues surfaced during Legacy Data Inventory and Analysis and preparing data to meet the completeness and accuracy standards a new ERP system requires. Where the Extract, Transform, and Load Processes topic addressed the technical mechanics of moving and reshaping data, Cleansing and Enrichment addresses the distinct question of *improving* data — removing duplicates, correcting inconsistencies, and adding information the legacy system never captured but the target system requires.

This discipline occupies a deliberately separated position in the migration lifecycle: cleansing and enrichment are generally planned and executed as their own governed activity, feeding clean input into ETL transformation logic, rather than being conflated with the transformation rules themselves.

### Position in the Implementation Lifecycle

```mermaid
flowchart LR
    A[Legacy Data Inventory and Analysis] --> B[Data Quality Findings]
    B --> C[Data Cleansing and Enrichment]
    C --> D[Data Mapping and Transformation Rules]
    D --> E[Extract, Transform, and Load Processes]
    E --> F[Mock Load Cycle Validation]
```

### Cleansing vs. Enrichment: A Foundational Distinction

**Key Points**

- **Cleansing**: Correcting or removing data that is inaccurate, inconsistent, or duplicated — working with information the legacy system already captured, but captured imperfectly
- **Enrichment**: Adding data that the legacy system never captured at all but the target system requires — filling genuine information gaps rather than correcting existing errors
- Both activities are informed directly by the Data Quality Scorecard produced during Legacy Data Inventory and Analysis, but they typically require different techniques, different data sources, and often different accountable business owners, since enrichment frequently requires new business input rather than simply reprocessing existing data

### Core Cleansing Techniques

```mermaid
flowchart TD
    Cleansing[Data Cleansing] --> Dedup[Deduplication]
    Cleansing --> Standard[Standardization]
    Cleansing --> Correction[Error Correction]
    Cleansing --> Integrity[Referential Integrity Repair]
```

### Deduplication

Identifies and resolves records that represent the same real-world entity but exist as separate, redundant records in the legacy system — a quality issue commonly quantified in the Data Quality Scorecard's duplicate rate metric.

**Common Deduplication Approaches:**

| Approach | Description |
| --- | --- |
| Exact Match | Identifies records with identical values in defined key fields (e.g., identical tax ID or exact name and address match) |
| Fuzzy Match | Identifies likely duplicates despite minor variation (e.g., "Acme Corp" vs. "Acme Corporation" vs. "ACME CORP.") using similarity scoring algorithms |
| Business Rule-Based Match | Applies domain-specific logic beyond simple field comparison (e.g., matching customers by a combination of partial address and phone number when name formatting varies significantly) |

```mermaid
flowchart TD
    A[Candidate Duplicate Pairs Identified] --> B{Match Confidence Level}
    B -->|High Confidence| C[Automatic Merge with Audit Log]
    B -->|Medium Confidence| D[Flagged for Business Review]
    B -->|Low Confidence| E[Retained as Separate Records]
    D --> F{Business Confirms Duplicate?}
    F -->|Yes| C
    F -->|No| E
```

**Key Points**

- Automatic merging should generally be reserved for genuinely high-confidence matches, since an incorrect automatic merge (combining two genuinely distinct entities) can be more damaging and harder to detect after the fact than leaving a lower-confidence duplicate pair for business review
- Merge logic must define a clear "survivorship" rule determining which record's field values are retained when duplicates are merged (e.g., most recently updated record wins, or a defined field-by-field precedence rule), since simply picking one record arbitrarily risks losing more accurate data captured in the record not selected

### Standardization

Normalizes inconsistent formatting within a data field to a single, consistent standard, directly addressing the format consistency issues identified during data profiling.

**Common Standardization Examples:**

| Field Type | Inconsistency Example | Standardized Form |
| --- | --- | --- |
| Address | "123 Main St." / "123 Main Street" / "123 MAIN ST" | Consistent format per defined addressing standard |
| Phone Number | "(555) 123-4567" / "555.123.4567" / "5551234567" | Single consistent format, often per country-specific convention |
| Name Casing | "JOHN SMITH" / "john smith" / "John Smith" | Consistent proper-case formatting |
| Country/Region Codes | Free-text country names vs. standardized ISO codes | Standardized reference code per target system requirement |

**Key Points**

- Standardization rules should be defined once and applied consistently across all cleansing activity, ideally leveraging the same reference/lookup tables that will govern data entry standards in the live target system post-go-live, ensuring the migrated data baseline is consistent with ongoing data governance standards rather than representing a one-time historical anomaly

### Error Correction

Addresses data that is clearly incorrect (not merely inconsistently formatted or duplicated) — values that fail validation against known business rules or reference data.

**Key Points**

- Error correction should distinguish between errors correctable through automated logic (e.g., a postal code that can be validated and corrected against a reference database) and errors requiring genuine business judgment (e.g., an incorrect credit limit value that only the business owner can authoritatively correct)
- Bulk automated correction should be applied cautiously and only where the correction logic has high confidence; ambiguous cases are better routed to business review than resolved through an automated best-guess correction that could introduce a new, undetected error

### Referential Integrity Repair

Addresses orphaned records identified during profiling — records that reference a parent object no longer present or never properly linked.

**Common Resolution Options:**

| Resolution | When Appropriate |
| --- | --- |
| Re-link to Correct Parent | When the correct parent relationship can be confidently identified through other available data |
| Create Placeholder Parent Record | When the orphaned record's data is still valuable but the correct parent cannot be determined, with the placeholder flagged for future correction |
| Exclude from Migration | When the orphaned record's value is low enough, and correction effort high enough, that exclusion is the pragmatic choice, consistent with the scope boundaries set in Data Migration Strategy and Scope |

### Core Enrichment Techniques

```mermaid
flowchart TD
    Enrichment[Data Enrichment] --> Manual[Manual Business Input Campaign]
    Enrichment --> Derived[Derivation from Existing Data]
    Enrichment --> External[External Reference Data Sourcing]
    Enrichment --> Default[Governed Default Assignment]
```

### Manual Business Input Campaign

Where a required target field has no legacy equivalent and cannot be reliably derived, a structured campaign is organized to collect the missing information directly from business stakeholders or process owners.

**Key Points**

- Manual enrichment campaigns should be scoped and time-boxed as a defined project workstream with clear ownership and deadlines, since open-ended requests for business input without structure and accountability frequently stall and become a critical path risk to the overall migration timeline
- Prioritizing which records receive manual enrichment effort (rather than attempting universal completion) is often necessary given practical resource constraints, typically informed by the business criticality field captured during Legacy Data Inventory and Analysis's cataloging activity

### Derivation from Existing Data

Where new required information can be reasonably inferred from data the legacy system already holds, derivation logic (as also described under Data Mapping and Transformation Rules) is preferred over manual campaigns, since it requires no additional business effort.

**Key Points**

- Derivation-based enrichment should be validated by the business data owner even though it requires no direct business data entry effort, since the derivation logic itself embeds a business assumption that should be confirmed as reasonable before being applied at scale

### External Reference Data Sourcing

Some enrichment needs are satisfied not by internal business input but by matching legacy records against external, authoritative reference datasets.

**Key Points**

- Common examples include validating and standardizing addresses against postal service reference databases, or enriching vendor records with standardized industry classification codes from a recognized external taxonomy
- External reference sourcing should be evaluated against the same Gap Resolution and Third-Party Add-On considerations discussed elsewhere in this course when the sourcing requires ongoing, ERP-integrated capability rather than a one-time migration-phase lookup

### Governed Default Assignment

As introduced in Data Mapping and Transformation Rules, default value assignment is itself a form of enrichment when applied deliberately and with business governance, though it should be viewed as the least preferred enrichment technique given its risk of embedding inaccurate assumptions into migrated data.

### Cleansing and Enrichment Effort Estimation

Cleansing and enrichment effort should be estimated directly from the Data Quality Scorecard metrics established during Legacy Data Inventory and Analysis, translating quality findings into a concrete workplan.

| Data Object | Quality Issue | Volume Affected | Technique | Estimated Effort |
| --- | --- | --- | --- | --- |
| Customer Master | 6% estimated duplicates | ~3,000 records | Fuzzy match deduplication + business review | Medium |
| Vendor Master | 12% estimated duplicates, inconsistent address formatting | ~1,800 records | Deduplication + standardization | High |
| Material Master | Missing new required classification field | ~12,000 records | Manual business input campaign, prioritized by criticality | High |

### Validation Against Mock Load Cycles

Cleansing and enrichment effectiveness should be validated by re-measuring data quality metrics after each mock load cycle, confirming genuine improvement rather than assuming cleansing rules worked as designed.

$$\text{Quality Improvement} = \text{Post-Cleansing Completeness/Accuracy Rate} - \text{Pre-Cleansing Baseline Rate}$$

**Key Points**

- A mock load cycle that shows little or no improvement in a targeted quality metric despite cleansing effort indicates either an ineffective cleansing rule or a deeper data issue not fully understood during the original profiling, warranting further investigation rather than proceeding to the next cycle unchanged

### Common Pitfalls

- Applying automated deduplication or correction logic too aggressively, merging genuinely distinct records or introducing new errors through low-confidence automated fixes
- Launching open-ended manual enrichment campaigns without defined scope, ownership, and deadlines, creating an uncontrolled critical path risk
- Failing to validate derivation-based enrichment logic with business data owners, embedding unconfirmed assumptions into migrated data at scale
- Treating cleansing and enrichment as a one-time pre-migration activity rather than iteratively validating effectiveness across successive mock load cycles
- Prioritizing manual enrichment effort without reference to business criticality, spreading limited resources evenly rather than focusing on the highest-value records first

**Next Steps**

- Legacy Data Inventory and Analysis
- Data Mapping and Transformation Rules
- Extract, Transform, and Load Processes
- Data Migration Strategy and Scope
- Master Data Configuration and Governance
- Cutover Planning and Execution