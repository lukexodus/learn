## System Landscapes: Development, Quality, Production, and Sandbox

### Definition

A **system landscape** is the set of parallel, functionally identical (or near-identical) environments an ERP deployment maintains, each serving a distinct purpose in the software change lifecycle — building and testing changes safely before they reach the live system that runs the actual business. This is the organizational and operational discipline that manages *change* to an ERP system over time, complementing the structural architecture topics discussed elsewhere in this chapter (layers, database design, extension languages) by governing how modifications to any of those layers move safely from idea to live use.

```mermaid
flowchart LR
    Sandbox[Sandbox (svg_diagram)] -->|Validated concept| Dev[Development]
    Dev -->|Code complete| QA[Quality/Test]
    QA -->|Tested and approved| Prod[Production]
    Prod -.Periodic refresh.-> QA
    Prod -.Periodic refresh.-> Dev
```

### Development Environment

**Purpose**: Where developers write and unit-test new configuration, customization, and extension code (in ABAP, X++, Java, Python, or other extension languages discussed in the extension languages topic) before it is considered functionally complete.

**Key Points**

- **Isolated from live data and users**: Development environments typically run on non-production data — either synthetic test data or a sanitized/anonymized copy of production data — to avoid any risk of accidentally corrupting live business records during active coding and experimentation.
- **Frequent, unstable state**: Because active development work is happening continuously, the development environment is expected to be in flux, sometimes broken mid-change, and is not relied upon for any actual business operation.
- **Version control integration**: Custom code changes developed here are typically tracked in a version control system, with the development environment serving as the target for the earliest, most frequent deployments in the promotion pipeline.

### Quality (QA/Test) Environment

**Purpose**: Where completed development work is formally tested — functional testing, integration testing, user acceptance testing (UAT) — before being approved for promotion to production.

**Key Points**

- **Higher data fidelity than development**: Quality environments typically use data that more closely mirrors production in volume and structure (often a recent full copy of production data, appropriately masked for sensitive fields) specifically so that testing catches issues that only manifest with realistic data volumes or edge cases present in real business data.
- **Formal test types performed here**:
  - **Functional testing**: Does the new feature/configuration behave as specified?
  - **Regression testing**: Does the change break any existing functionality? Particularly critical given the upgrade-debt risk discussed in Business Benefits and Limitations of ERP and the extension languages topic — regression testing is the primary safeguard against custom code breaking after a vendor update.
  - **User Acceptance Testing (UAT)**: Business users (not just IT/developers) validate that the change meets actual business requirements before sign-off.
  - **Performance/load testing**: Particularly relevant for changes affecting high-volume transactional processes (e.g., MRP regeneration logic changes), testing that new logic performs acceptably at production-like data volumes.
- **Change approval gate**: The quality environment is typically where formal sign-off occurs — a change is not promoted to production until it has passed defined testing criteria and received documented approval, a control point directly relevant to the audit/compliance objectives discussed in Definition, Scope, and Objectives of ERP.

### Production Environment

**Purpose**: The live system on which actual business transactions occur — the environment discussed implicitly throughout every other topic in this chapter, since it is the system whose availability, performance, and data integrity directly determine business operations.

**Key Points**

- **Highest stability and change control requirements**: Changes reach production only after passing through development and quality gates; direct, untested modification of production is a serious risk avoided through disciplined landscape management.
- **Strict access control**: Production environments typically have the most restrictive access controls of any environment in the landscape — segregation of duties (a concept discussed in Business Benefits and Limitations of ERP's compliance discussion) is often most rigorously enforced here, since production is where real financial and operational consequences occur.
- **Change windows and cutover planning**: Promoting changes to production, especially larger releases, is typically scheduled during defined maintenance windows to minimize business disruption, with rollback plans prepared in case an issue emerges post-deployment that wasn't caught in quality testing.
- **Monitoring and incident response**: Production is the environment subject to the most active operational monitoring (performance, error rates, system availability), since issues here have immediate business impact, unlike issues in development or quality environments.

### Sandbox Environment

**Purpose**: An isolated environment for experimentation, proof-of-concept work, and training — distinct from development in that it is not necessarily part of the formal code-promotion pipeline at all, but rather a space for exploring "what if" scenarios without any commitment to eventually promoting the resulting work to production.

**Key Points**

- **Exploratory, not necessarily linear**: Unlike the development → quality → production promotion path, a sandbox is often a dead-end by design — used to validate whether an idea is worth pursuing (e.g., testing whether a new SAP Build low-code workflow, as discussed in Low Code and No Code Platforms, is feasible) before committing to formal development.
- **Training and demonstration use**: Sandboxes are also commonly used to train end users on new functionality or demonstrate proposed changes to stakeholders without any risk to development, quality, or production environments.
- **Refresh cadence**: [Inference] Because sandbox environments are exploratory rather than part of the controlled promotion path, they are often refreshed from production data periodically (to keep the exploration environment reasonably realistic) rather than being carefully version-controlled and tracked the way development and quality environments are.

### Comparative Summary

| Environment | Primary Purpose | Data Characteristics | Stability Expectation | Access Control |
| --- | --- | --- | --- | --- |
| Sandbox | Experimentation, proof-of-concept, training | Refreshed periodically from production, often less rigorously managed | Low — expected to be exploratory/unstable | Broader (often includes business users experimenting) |
| Development | Active coding and unit testing | Synthetic or sanitized test data | Low — frequently changing, sometimes broken mid-work | Restricted to developers |
| Quality/Test | Formal testing, UAT, regression, performance validation | Production-like (masked/anonymized) | Moderate — stable enough for reliable test execution | Restricted to testers, QA, and UAT business participants |
| Production | Live business operations | Real, live business data | Highest — changes only via controlled promotion | Most restrictive; strict segregation of duties |

### The Promotion Pipeline and Change Governance

```mermaid
sequenceDiagram
    participant Dev as Development
    participant QA as Quality
    participant Prod as Production
    Dev->>Dev: Write and unit-test change
    Dev->>QA: Promote change (code complete)
    QA->>QA: Functional, regression, UAT, performance testing
    QA->>QA: Formal approval / sign-off
    QA->>Prod: Promote change (scheduled window)
    Prod->>Prod: Monitor post-deployment
    alt Issue detected
        Prod->>Prod: Execute rollback plan
    end
```

**Key Points**

- **Why this discipline matters especially for ERP**: Given ERP's role as the single source of truth (discussed in Integrated Database and Single Source of Truth) touching nearly every business process, an untested change reaching production carries disproportionately high risk relative to a similar change in a narrower-scope system — a defect in MRP netting logic or a financial posting rule, if it reached production untested, could corrupt planning data or financial records across the entire integrated system rather than a single isolated function.
- **Interaction with extension and low-code development**: The promotion pipeline applies not only to traditional hand-coded extensions (ABAP, X++, discussed in the extension languages topic) but increasingly to low-code/no-code citizen-developed workflows as well — mature low-code governance (discussed in Low Code and No Code Platforms) typically includes its own lightweight version of this same development-to-production promotion discipline, even if less formal than traditional IT change management.
- **Periodic production-to-lower-environment refresh**: To keep quality and development environments realistic for testing purposes, organizations periodically refresh them with a recent copy of production data — a process that must carefully handle data privacy/masking requirements (e.g., masking customer PII or financial account details) given that quality/development environments typically have broader and less controlled access than production.

**Example**

A company needs to change its MRP safety stock calculation logic to account for a new supplier lead-time variability factor. A developer implements the change in the development environment, unit-testing the calculation logic against sample data. Once code-complete, the change is promoted to the quality environment, where it undergoes regression testing (confirming existing MRP runs still produce correct results for unaffected items), performance testing (confirming the added calculation doesn't meaningfully slow the full MRP regeneration run given production-scale data volumes), and UAT with the planning team (confirming the new safety stock values match planner expectations for a sample of test items). Only after formal sign-off is the change promoted to production during a scheduled maintenance window, with the prior calculation logic retained as a documented rollback option in case unexpected issues emerge in the first live MRP run.

**Conclusion**

The development-quality-production-sandbox landscape is the operational discipline that makes safe, controlled change possible in a system as deeply integrated and business-critical as ERP. It is the practical mechanism by which the customization and extension capabilities discussed throughout this chapter — extension languages, low-code platforms, database schema changes — can be exercised without compromising the stability, data integrity, and compliance posture that are among ERP's core objectives, as established in Definition, Scope, and Objectives of ERP.

**Related Topics**

- Change Management and Release Management Processes for ERP
- Data Masking and Anonymization Techniques for Non-Production Environments
- DevOps and CI/CD Pipeline Adaptation for ERP Extension Code
- Segregation of Duties and Access Control Design Across Environments
- Rollback and Disaster Recovery Planning for Production ERP Changes