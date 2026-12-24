## Test Data Management


### Overview

Test Data Management (TDM) is the discipline of creating, maintaining, protecting, and provisioning the data used across all test phases of an MRP/ERP implementation — from unit and configuration testing through SIT, UAT, and performance testing. Given that ERP test quality is fundamentally constrained by test data quality, TDM is a foundational enabling capability that spans and supports every other testing activity discussed elsewhere in this chapter.

### Why Test Data Management Matters

**Key Points**

- Test results are only as trustworthy as the data used to produce them: unrealistic, incomplete, or poorly structured test data can mask genuine defects (false confidence) or produce misleading failures unrelated to the functionality actually being tested (false negatives)
- Different test phases have **fundamentally different data needs** — configuration testing benefits from small, precisely controlled data, while performance testing requires production-scale volume, and these competing needs must be deliberately managed rather than served by a single generic dataset
- ERP test data spans **highly interdependent domains** (item master, BOM, customer, vendor, transactional history) where inconsistency or referential integrity gaps between systems can cause test failures that are actually data problems, not genuine defects — consuming disproportionate diagnostic effort if not managed carefully

### Test Data Needs by Test Phase

| Test Phase | Data Characteristics Needed |
| --- | --- |
| Unit/Configuration Testing | Small, precisely controlled, targeting specific edge cases and boundary values |
| String/E2E Scenario Testing | Realistic process-representative data, moderate volume, covering standard and variant paths |
| System Integration Testing | Consistent, cross-system-compatible data with matching keys across all connected systems |
| UAT | Production-like volume and variety, appropriately masked, representative of real business scenarios |
| Performance/Load Testing | Production-scale volume and complexity (item counts, BOM depth, transaction history) |
| Regression Testing | Stable, maintained dataset supporting repeatable, comparable test execution across cycles |

```mermaid
flowchart TB
    A[Test Data Management] --> B[Data Sourcing Strategy]
    A --> C[Data Masking &<br/>Anonymization]
    A --> D[Data Provisioning &<br/>Refresh Process]
    A --> E[Referential Integrity<br/>Management]
    A --> F[Data Governance<br/>& Access Control]
```

### Data Sourcing Strategies

#### Production Data Copies (Masked)

**Key Points**

- Using a masked/anonymized copy of production data provides the highest degree of **realism** — genuine data patterns, edge cases, and volume that synthetic data generation often struggles to replicate accurately
- Requires robust **data masking** (see below) to protect sensitive information, and typically requires substantial storage and refresh infrastructure to maintain, particularly for large ERP datasets
- Best suited for performance testing (where realistic scale and complexity matter most) and UAT (where business user confidence benefits from recognizable, realistic scenarios)

#### Synthetic/Generated Test Data

**Key Points**

- Purpose-built, artificially generated data designed to exercise specific test scenarios, particularly valuable for configuration and unit testing where precise control over specific edge cases and boundary values is more important than volume or realism
- Avoids data privacy concerns entirely, since no real customer, vendor, or employee data is used — simplifying compliance with data protection regulations
- Can struggle to replicate the genuine complexity and "messiness" of real production data (unusual but valid combinations, legacy data artifacts, edge cases that emerge only from years of real operational use), potentially missing defects that only manifest with production-realistic data patterns

#### Hybrid Approaches

**Key Points**

- Many ERP testing programs combine both approaches: masked production data as a realistic baseline, supplemented with deliberately constructed synthetic records targeting specific edge cases or scenarios not well-represented in the production baseline (e.g., a newly designed process with no production history yet)
- This hybrid approach balances the realism of production-sourced data with the precise control needed for targeted edge-case and boundary-value testing

### Data Masking and Anonymization

```mermaid
flowchart LR
    A[Production Data<br/>Extract] --> B[Identify Sensitive<br/>Fields]
    B --> C[Apply Masking Technique:<br/>Substitution, Shuffling, Encryption]
    C --> D[Validate Masking<br/>Completeness]
    D --> E[Masked Data<br/>Provisioned to Test Environment]
```

**Key Points**

- **Sensitive field identification**: customer PII (names, addresses, contact details), payment/financial data, employee data, and in some contexts proprietary product/pricing data must be identified and masked before use in non-production environments
- **Masking techniques**: common approaches include **substitution** (replacing real values with realistic but fictional equivalents), **shuffling** (redistributing real values across records so individual record linkage is broken while aggregate data patterns are preserved), and **encryption/tokenization** (replacing sensitive values with reversible tokens, typically reserved for scenarios requiring the ability to re-identify data under controlled conditions)
- **Referential consistency in masking**: masking must preserve referential integrity — e.g., if a customer's name is masked, all records referencing that customer (orders, invoices, shipments) must consistently reference the same masked identity, not independently randomized values that would break test scenario coherence
- **Masking validation**: after masking, validation should confirm completeness (no sensitive fields were missed) and consistency (referential integrity preserved) — an incompletely masked field is a common and serious oversight, as noted in Security and Authorization Testing

### Referential Integrity Across Systems

**Key Points**

- In a multi-system MRP/ERP landscape (per the Integration and Interfaces chapter), test data referential integrity must be maintained **across system boundaries**, not just within a single system's database — an item, customer, or order referenced in ERP test data must correspondingly exist with matching keys in WMS, MES, CRM, or e-commerce test data
- This typically requires a **coordinated, sequenced data load process** respecting master data dependencies: item master before BOM, customer master before sales orders, and so on — loading data out of dependency order commonly produces orphaned or invalid records
- **Cross-system key mapping**: since different systems may use different native keys for the same conceptual entity (per Master Data Synchronization), test data provisioning must correctly populate and maintain the cross-reference mappings the integration layer depends upon

### Data Provisioning and Refresh

#### Provisioning Approaches

**Key Points**

- **Full environment refresh**: periodically reloading an entire test environment's data from a source baseline (typically masked production) — ensures data freshness and realism but risks overwriting in-progress test configuration or data setup if not carefully coordinated
- **Incremental/targeted provisioning**: adding or modifying specific test data subsets without a full environment reset — better suited for ongoing, active test cycles where a full refresh would be disruptive, but requires careful management to avoid data drift and inconsistency over time
- **On-demand/self-service provisioning**: more mature TDM practices provide testers self-service tools to provision specific test data scenarios on demand, reducing dependency on centralized data management teams and improving testing velocity — though this requires investment in tooling and governance to prevent uncoordinated conflicts in shared environments

#### Refresh Coordination Challenges

```mermaid
flowchart TD
    A[Refresh Scheduled] --> B{Active Test Cycles<br/>In Progress?}
    B -->|Yes| C[Coordinate Timing:<br/>Avoid Disrupting<br/>In-Progress Testing]
    B -->|No| D[Proceed with<br/>Full/Partial Refresh]
    C --> E[Communicate Refresh<br/>Window to Test Teams]
    E --> D
    D --> F[Validate Post-Refresh<br/>Data Integrity]
```

**Key Points**

- Refresh timing must be carefully coordinated across all teams using a shared environment, since an uncoordinated refresh can silently invalidate in-progress test scenarios or configuration changes made specifically to support ongoing testing
- **Post-refresh validation**: after any refresh, validating basic data integrity and referential consistency (particularly for cross-system environments) before resuming test execution helps avoid wasting test cycles diagnosing data issues introduced by the refresh itself rather than genuine system defects

### Data Governance and Access Control

**Key Points**

- Access to test data — particularly masked production copies still containing realistic (if not directly identifiable) business information — should be governed by appropriate access controls, consistent with the organization's broader data governance policies
- **Change control for shared test data**: in environments used by multiple testers or teams simultaneously, uncoordinated data modifications by one party can silently break another party's in-progress test scenario; lightweight governance (data change logs, communication protocols, or environment/data segmentation by team) mitigates this common source of test friction
- **Data retention and disposal**: test data, particularly masked production copies, should follow defined retention policies, with secure disposal when no longer needed — consistent with broader organizational data governance and compliance requirements

### Test Data for Specific MRP/ERP Scenarios

**Example**

Provisioning test data for a multi-level BOM planning scenario requires careful sequencing:

1. **Item master** records created first for all components, subassemblies, and finished goods referenced in the scenario
2. **BOM structure** data loaded next, referencing the already-created item master records — loading BOM data before item master would create orphaned references
3. **Routing/operations** data loaded, referencing items and work centers
4. **Inventory balances** established for raw materials and components at appropriate levels to support the intended test scenario (e.g., a shortage scenario requires deliberately insufficient on-hand inventory for a specific component)
5. **Open orders/demand** data loaded last, creating the actual planning signal (sales orders, forecasts) that will trigger the MRP run being tested

Each layer depends on the prior layer's successful load; TDM processes for MRP-specific scenarios should explicitly document and enforce this dependency sequence to avoid data integrity failures that would otherwise manifest as confusing, seemingly unrelated test failures downstream.

### Comparative Summary: Data Sourcing Approaches

| Approach | Realism | Privacy Risk | Control Over Edge Cases | Typical Best Fit |
| --- | --- | --- | --- | --- |
| Masked production data | High | Requires careful masking | Limited to what production contains | Performance testing, UAT |
| Synthetic/generated data | Lower (unless carefully designed) | None | High | Unit/configuration testing |
| Hybrid | Moderate-High | Requires masking for production component | High | String/E2E, SIT |

### Common Pitfalls

- **Using unrealistic or trivially simple test data**: masks genuine defects that only manifest with realistic data complexity, volume, or edge-case patterns present in actual production data
- **Incomplete or inconsistent masking**: partially masked sensitive fields, or masking that breaks referential consistency across related records, creates both data protection risk and test scenario coherence problems
- **Uncoordinated environment refreshes**: silently overwriting in-progress test configuration or data setup disrupts active test cycles and wastes testing effort
- **Loading data out of dependency sequence**: attempting to load transactional or structural data before the master data it depends on creates orphaned references and confusing, hard-to-diagnose test failures
- **No referential integrity validation across systems**: in multi-system SIT scenarios, mismatched or missing cross-system keys are a frequent cause of test failures that are actually data problems rather than genuine integration defects
- **Underinvesting in TDM tooling/process maturity**: relying on ad hoc, manual data provisioning across a large ERP program creates significant testing bottlenecks and inconsistency, particularly as test team size and environment count grow

**Related Topics**

- Master Data Synchronization
- Security and Authorization Testing (Data Masking)
- System Integration Testing
- Data Migration Testing and Validation
- Test Strategy and Test Planning
- Performance, Load, and Stress Testing
- Environment and Configuration Management for ERP Programs