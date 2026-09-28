## Data Cleansing and Deduplication


### Overview

Data cleansing and deduplication are the remediation processes that correct data quality defects identified through monitoring (completeness, accuracy, consistency, uniqueness — as previously defined) and consolidate redundant records into a single authoritative version. In ERP/MRP contexts, this work is typically triggered either proactively (a governance-driven cleanup initiative, often ahead of a system migration or ERP implementation) or reactively (a specific defect identified through monitoring or an operational incident, such as a duplicate payment).

### Cleansing vs. Deduplication: Scope Distinction

**Key Points**

- **Data Cleansing** corrects defects *within* a single record — fixing formatting, filling gaps, correcting invalid values — without necessarily involving comparison to other records.
- **Deduplication** identifies and consolidates *multiple records representing the same real-world entity* — a cross-record problem requiring comparison and matching logic.
- The two are frequently run as a combined pipeline, since cleansing standardizes data into a form that makes deduplication matching more reliable (e.g., normalizing "St." vs "Street" before address matching).

### The Data Cleansing Pipeline

```mermaid
flowchart LR
    A[Raw/Dirty Data (svg_diagram)] --> B[Profiling]
    B --> C[Parsing & Standardization]
    C --> D[Validation]
    D --> E[Enrichment]
    E --> F[Correction/Transformation]
    F --> G[Clean Data Output]
```



```
#### 1. Data Profiling

Analyzing existing data to understand its actual condition before designing cleansing rules.

- Frequency distributions (how many distinct values exist in a field intended to be an enumerated list?)
- Pattern analysis (what formats does the "phone number" field actually contain across the dataset?)
- Null/blank rate per field
- Cross-field dependency violations (e.g., records where "ship-to country" contradicts "tax jurisdiction")

**Key Points**
- Profiling should precede rule design, not follow it — rules built on assumptions about the data rather than observed patterns typically miss significant portions of real-world variation.

#### 2. Parsing and Standardization

Decomposing free-text or inconsistently formatted fields into normalized components.

- **Example**: splitting a single "Contact Name" field ("Dr. Juan A. Dela Cruz Jr.") into structured components (title, first name, middle name, last name, suffix).
- **Example**: normalizing address components into a standard structure (street, unit, city, province, postal code) using address-parsing libraries or postal reference databases.

#### 3. Validation

Applying the validity rules defined in governance policy (data type, range, allowed value sets — as covered in the quality dimensions).

- Reject/flag records violating hard constraints (e.g., invalid tax ID checksum).
- Flag (but do not necessarily reject) records violating soft constraints requiring human judgment (e.g., an unusually high lead time value).

#### 4. Enrichment

Supplementing records with data from authoritative external or internal reference sources.

- **Example**: appending standardized geocode/postal data from a postal service API.
- **Example**: appending a verified tax ID status from a government business registry.

#### 5. Correction and Transformation

Applying deterministic fixes (standardization rules) and, where necessary, human-reviewed corrections for ambiguous cases.

### Deduplication Methodology

```mermaid
flowchart TD
    A[Candidate Record Pairs (svg_diagram)] --> B[Blocking/Indexing]
    B --> C[Similarity Scoring]
    C --> D{Score Threshold}
    D -->|High Confidence| E[Auto-Merge]
    D -->|Medium Confidence| F[Human Review Queue]
    D -->|Low Confidence| G[Not a Duplicate]
    E --> H[Survivorship Rule Application]
    F -->|Confirmed| H
    H --> I[Golden Record]
```
```

#### 1. Blocking / Indexing

Comparing every record against every other record is computationally infeasible at scale ($O(n^2)$ comparisons). Blocking reduces the comparison space by grouping records sharing a key attribute (e.g., same postal code, same first three characters of company name) before applying detailed matching.

$$\text{Total Comparisons (naive)} = \binom{n}{2} = \frac{n(n-1)}{2}$$

Blocking reduces this to comparisons only within each block, at the cost of potentially missing true duplicates that don't share the blocking key (a tunable precision/recall tradeoff).

#### 2. Similarity Scoring / Matching Algorithms

| Technique | Use Case | Notes |
| --- | --- | --- |
| Exact match | Structured identifiers (tax ID, bank account) | High precision, low recall for messy fields |
| Levenshtein distance | Free-text name/description fields | Measures character-level edit distance |
| Jaro-Winkler | Name matching | Weighted toward matching prefixes; common for personal/company names |
| Soundex / Metaphone | Phonetic name matching | Catches spelling variants that sound alike |
| Token-based matching | Address matching | Compares matched sets of tokens regardless of order |
| Probabilistic record linkage (Fellegi-Sunter) | Multi-field composite matching | Weighs agreement/disagreement across several fields simultaneously |

**Example**: comparing "Acme Corporation" vs. "Acme Corp." using Levenshtein distance:

$$\text{Levenshtein}(\text{"Acme Corporation"}, \text{"Acme Corp."}) = 7$$

A raw edit-distance score alone is often normalized against string length to produce a comparable similarity percentage, since absolute edit distance is not meaningful across strings of different lengths.

#### 3. Composite Scoring

Real-world matching rarely relies on a single field. A composite match score typically weights multiple attributes:

$$\text{Match Score} = \sum_{i=1}^{n} w_i \cdot s_i$$

where $s_i$ is the similarity score for attribute $i$ (name, address, tax ID, phone) and $w_i$ is its weight — a matching tax ID typically carries far more weight than a matching city name.

**Key Points**

- Thresholds are typically tiered: above a high threshold, auto-merge; within a middle band, route to human review; below a low threshold, treat as distinct.
- False positives (merging genuinely distinct entities) are often more costly than false negatives (missing a duplicate) in financial master data, since incorrect merges can misattribute transaction history — threshold tuning should reflect this asymmetry where relevant to the domain.

### Survivorship Rules

When records are confirmed as duplicates, a survivorship rule determines which values populate the resulting "golden record."

| Rule Type | Logic | Example |
| --- | --- | --- |
| Most Recent | Latest updated value wins | Most recently changed address |
| Most Complete | Record with fewer blank fields wins | Record with a populated phone number over one without |
| Source Priority | Designated authoritative source wins | ERP value overrides self-service portal value |
| Most Frequent | Value appearing across the most source records wins | Company name spelling used by majority of duplicate records |
| Manual | Steward manually selects per field | Used for high-stakes/ambiguous financial fields |

**Key Points**

- Survivorship logic should be defined and approved by the data owner *before* deduplication execution, not decided ad hoc during merge — inconsistent survivorship decisions reduce trust in the resulting golden record.
- Merged/losing records should be retained in an archive/crosswalk table (old ID → surviving ID) rather than deleted, to preserve traceability for historical transactions referencing the retired record.

### Handling Downstream Transaction Reassignment

A critical and often underestimated step: when Vendor B is merged into Vendor A, every historical purchase order, invoice, and payment record referencing Vendor B must either be reassigned to Vendor A or linked via a crosswalk, or historical reporting will fragment.

```mermaid
flowchart LR
    A[Duplicate Confirmed: Vendor B -> Vendor A (svg_diagram)] --> B[Crosswalk Table Created]
    B --> C[Open Transactions Reassigned]
    C --> D[Historical Transactions Linked via Crosswalk]
    D --> E[Vendor B Marked Obsolete/Blocked]
    E --> F[Vendor B Retained, Not Deleted]
```



```
**Key Points**
- Open transactions (unpaid invoices, open purchase orders) generally require active reassignment to the surviving record so ongoing processes function correctly.
- Closed/historical transactions are more commonly left pointing to the retired record but linked via crosswalk for reporting continuity, since reassigning closed financial documents can create audit complications.

### Cleansing/Deduplication in ERP Migration and Implementation Projects

- Typically executed as a distinct pre-go-live workstream: **Extract → Profile → Cleanse → Deduplicate → Validate → Load**.
- Iterative: an initial cleansing pass is profiled again to measure improvement, with remaining defects addressed in subsequent passes rather than assuming one pass suffices.
- [Inference] Data cleansing/migration workstreams are commonly cited as a significant source of ERP implementation schedule risk, since the true condition of legacy data is often underestimated until profiling is actually performed — exact prevalence figures are implementation-specific and not independently verifiable here.

### Tooling Landscape

| Category | Examples | Function |
|---|---|---|
| Data Quality/Profiling | Informatica Data Quality, Talend Data Quality, SAP MDG | Profiling, rule-based validation, matching |
| Dedicated Deduplication | Melissa Data, Experian Aperture, OpenRefine (self-service) | Specialized matching and merge tooling |
| MDM Platforms (integrated) | SAP Master Data Governance, Informatica MDM, Reltio | Combine cleansing, matching, workflow, and golden-record management |
| ETL/Migration Tools | SAP Data Services, Talend, custom scripts | Bulk load pipelines incorporating cleansing steps |

### Common Pitfalls

**Key Points**
- Designing cleansing rules based on assumed data patterns rather than actual profiling results, missing significant real-world variation.
- Running deduplication as a one-time project without addressing the root-cause process gap (e.g., lack of fuzzy-match at creation) that allowed duplicates to accumulate in the first place — the duplicate rate simply regrows afterward.
- Deleting merged/losing records outright rather than archiving with a crosswalk, breaking historical transaction traceability.
- Setting overly aggressive auto-merge thresholds, causing false-positive merges that corrupt transaction history attribution.
- Underestimating the downstream transaction reassignment effort, treating deduplication as complete once the master record merge occurs while dependent transactional data remains unreconciled.
- Failing to re-profile data after a cleansing pass to confirm defect reduction, losing visibility into whether the remediation was actually effective.

### Related Topics
- Probabilistic record linkage (Fellegi-Sunter model) for multi-attribute matching
- Golden record management and survivorship rule governance in MDM platforms
- ETL/data migration methodology for ERP cutover projects
- Address standardization and postal validation services
- Root-cause process controls to prevent duplicate creation (fuzzy-match at point of entry)
- Data archiving and crosswalk table design for merged master records


```