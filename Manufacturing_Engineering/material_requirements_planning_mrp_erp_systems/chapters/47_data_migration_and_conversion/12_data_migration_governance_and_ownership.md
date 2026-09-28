## Data Migration Governance and Ownership


Data migration governance is the **system of decision rights, policies, standards, roles, controls, and escalation paths** that ensures migrated data is accurate, compliant, and fit for business use in a target ERP/MRP system. Ownership is the assignment of **named accountability** for each data object, rule, defect, and sign-off. Together they answer three recurring questions on every migration program: *Who decides?* (decision rights), *Who is accountable for the data?* (ownership), and *How do we prove it was done correctly?* (evidence and controls).

In an MRP/ERP context, governance is unusually consequential because migrated master data (item masters, BOMs, routings, work centers, lead times, lot-sizing rules, vendor and customer records) directly drives planning logic, procurement, production, costing, and inventory valuation. A wrong lead time or an orphaned BOM component is not merely a data defect; it becomes a wrong planned order, a stock-out, or a misstated balance sheet. Technical excellence in extraction and loading cannot compensate for unresolved ownership disputes, undefined rules, or absent sign-off authority.

### Core Concepts

**Key Points**

- **Governance** defines *how decisions are made and enforced*; **ownership** defines *who is accountable* for specific data and outcomes; **management** is the day-to-day execution within those boundaries.
- Migration is **a business initiative, not an IT task**: IT/migration teams execute extraction, transformation, and load, but the business must own definitions, cleansing decisions, and acceptance.
- Governance must be **established before the first mapping workshop**, not retrofitted after defects accumulate.
- Governance operates at **three levels**: strategic (steering and policy), tactical (design authority, standards, change control), and operational (object-level ownership, defect triage, execution).
- Migration governance should **connect to, and transition into, ongoing master data governance** after go-live so data quality does not decay.
- Every decision that affects data content, scope, or acceptance needs an **auditable record**: who decided, on what basis, and when.

### Terminology

| Term | Definition |
| --- | --- |
| **Data governance** | Framework of policies, roles, and processes for managing data as an enterprise asset |
| **Migration governance** | Governance scoped to the migration program: scope, rules, quality, cutover, and acceptance |
| **Data owner** | Business executive accountable for a data domain's definition, quality, and use |
| **Data steward** | Business-side practitioner responsible for day-to-day data quality and cleansing decisions |
| **Data custodian** | Technical role responsible for storage, security, and movement of data (typically IT) |
| **Data producer/consumer** | Party creating or using the data; consumers define fitness-for-use |
| **Decision rights** | Explicit authority to approve, veto, or escalate specific decisions |
| **Design authority** | Body governing data model, mapping standards, and cross-object consistency |
| **RACI** | Responsibility matrix: Responsible, Accountable, Consulted, Informed |
| **Data domain** | Logical grouping of data owned together (e.g., material, vendor, customer, finance) |
| **Data quality rule** | Testable statement of acceptable data (format, domain, referential, business logic) |
| **Golden record / system of record** | Authoritative version of a data entity after consolidation |
| **Waiver / exception** | Formally approved deviation from a rule or exit criterion |
| **Sign-off** | Documented acceptance by an accountable owner |

### Governance Layers

```mermaid
flowchart TD
    A[Executive Sponsor and Steering Committee] --> B[Data Governance Council / Migration Board]
    B --> C[Design Authority]
    B --> D[Data Quality and Cutover Board]
    C --> E[Domain Data Owners]
    D --> E
    E --> F[Data Stewards per Domain]
    F --> G[Migration Team: ETL, Load, Validation]
    G --> H[Defect Triage and Issue Log]
    H --> D
    D -->|Escalations| B
    B -->|Escalations| A
```

| Layer | Body | Focus | Typical Cadence |
| --- | --- | --- | --- |
| **Strategic** | Steering Committee / Executive Sponsor | Scope, budget, risk appetite, go/no-go, waivers of material impact | Monthly and at gates |
| **Governance** | Data Governance Council / Migration Board | Policies, standards, cross-domain conflicts, disposition and retention decisions | Bi-weekly |
| **Tactical** | Design Authority; Data Quality and Cutover Board | Mapping standards, rule approval, defect severity policy, cycle readiness | Weekly and per mock cycle |
| **Operational** | Domain owners, stewards, migration team | Object-level cleansing, rule execution, defect resolution, reconciliation | Daily / per sprint |

### Ownership Model

#### Ownership Dimensions

Ownership is not a single role; distinct accountabilities must be assigned separately.

| Dimension | Question Answered | Typical Owner |
| --- | --- | --- |
| **Definition ownership** | What does this field/object mean and what values are valid? | Business data owner |
| **Quality ownership** | Is the data accurate, complete, and consistent? | Data owner via data steward |
| **Rule ownership** | Which validation and transformation rules apply, and who approves changes? | Data owner with design authority |
| **Technical ownership** | Is the extract/transform/load correct, secure, and performant? | Migration/ETL lead (custodian) |
| **Acceptance ownership** | Is this data fit for go-live? | Data owner (business sign-off) |
| **Financial ownership** | Do balances reconcile to the general ledger? | Finance / Controller |
| **Compliance ownership** | Do retention, privacy, and audit obligations hold? | Legal / Compliance / DPO |
| **Post-go-live ownership** | Who maintains the data afterward? | Master data governance function |

**Key Points**

- **Accountability cannot be delegated to IT** for business correctness; IT owns *movement fidelity*, the business owns *content correctness*.
- Ownership should be assigned to **named individuals with alternates**, not to departments or committees.
- A data owner needs **authority and time**; nominal owners without capacity are a leading cause of stalled cleansing.

### Data Ownership by MRP/ERP Domain

| Data Domain / Object | Typical Business Owner | Steward / Contributors | Key Ownership Concerns |
| --- | --- | --- | --- |
| **Item/Material master** | Supply Chain / Materials Management head | Materials planners, engineering, purchasing | Classification, UoM, MRP parameters, lot sizing, lead times, safety stock |
| **Bill of Materials** | Engineering / Product Data Management head | Design and manufacturing engineers | Structure accuracy, effectivity, revision control, phantom logic |
| **Routings / Work centers** | Manufacturing / Operations head | Industrial engineers, production planners | Standard times, capacity, operation sequence, cost centers |
| **Vendor master** | Procurement head | Buyers, accounts payable | Duplicates, tax IDs, payment terms, bank details |
| **Customer master** | Sales / Customer Service head | Sales ops, credit control | Sold-to/ship-to structure, credit terms, pricing groups |
| **Inventory balances** | Warehouse / Logistics head plus Finance | Inventory control, cost accounting | Physical vs. book quantities, valuation, batch/serial status |
| **Open purchase orders** | Procurement head | Buyers | Open quantity, dates, price, vendor validity |
| **Open sales orders** | Sales head | Order management | Remaining quantity, delivery dates, pricing |
| **Open work/production orders** | Production head | Planners, shop floor supervisors | Status, remaining components/operations |
| **Quality data (specs, inspection plans, lot history)** | Quality head | QA engineers | Regulatory traceability, inspection characteristics |
| **Financial opening balances** | Controller / CFO | Accounting, cost accounting | Trial balance, sub-ledger tie-out, valuation |
| **Pricing/cost data** | Finance and Procurement/Sales jointly | Cost accountants, pricing analysts | Standard costs, price lists, conditions |
| **Reference/organizational data** | IT plus functional owners | Functional consultants | Plants, storage locations, calendars, UoM, currencies |

[Inference: actual owners depend on organizational structure and industry; the mapping above shows common patterns, not a universal assignment.]

### Roles and Responsibilities

| Role | Key Responsibilities |
| --- | --- |
| **Executive Sponsor** | Secures resources, resolves escalations, owns final business case and go/no-go outcome |
| **Steering Committee** | Approves scope, budget, risk posture, major waivers, and go/no-go |
| **Data Governance Council / Migration Board** | Sets policies and standards, arbitrates cross-domain conflicts, approves dispositions |
| **Design Authority** | Owns target data model conformance, mapping standards, naming, and cross-object rules |
| **Migration Program Manager** | Plans and tracks the migration workstream; manages dependencies and risks |
| **Data Owner (per domain)** | Accountable for definition, quality, rule approval, and acceptance sign-off |
| **Data Steward** | Executes cleansing, resolves rejects, enriches data, reviews mapping semantics |
| **Migration Lead / ETL Architect** | Designs pipelines, implements rules, ensures technical integrity and performance |
| **ETL Developers / Data Engineers** | Build and run extraction, transformation, load, and reconciliation jobs |
| **Functional Consultants** | Ensure target configuration and process fit; translate business rules into mappings |
| **Data Quality Analyst** | Profiles data, maintains rules, measures and reports quality metrics |
| **Legacy SMEs** | Explain source semantics, hidden logic, and undocumented dependencies |
| **Finance / Controller** | Owns financial reconciliation, valuation acceptance, and GL tie-out |
| **Legal / Compliance / DPO** | Defines retention, privacy, and regulatory requirements; approves disposal |
| **Security Officer** | Sets access, masking, encryption, and environment controls |
| **Cutover Manager** | Owns cutover runbook, timing, gates, and communications |
| **Test/UAT Lead** | Coordinates business validation and acceptance testing of migrated data |
| **Change/Training Lead** | Prepares users for new data structures, ownership, and stewardship duties |
| **Internal Audit / QA** | Independent assurance over controls and evidence |
| **Hypercare Lead** | Runs post-go-live data issue intake and stabilization |

### RACI Matrix for Key Migration Activities

R = Responsible, A = Accountable, C = Consulted, I = Informed.

| Activity | Sponsor | Steering | Data Owner | Data Steward | Migration Lead | Func. Consultant | Finance | Legal/Comp. | Cutover Mgr |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Define migration scope and object list | A | C | R | C | R | C | C | C | I |
| Assign data owners and stewards | A | C | R | I | I | I | I | I | I |
| Disposition (migrate/archive/purge) | I | C | A | R | C | C | C | R | I |
| Approve mapping specifications | I | I | A | R | R | R | C | I | I |
| Define validation rules and thresholds | I | I | A | R | C | C | C | C | I |
| Cleanse source data | I | I | A | R | C | I | I | I | I |
| Build and execute extract/load | I | I | C | C | A/R | C | I | I | C |
| Reconcile counts and values | I | I | C | R | A/R | C | R | I | C |
| Financial reconciliation and GL tie-out | I | I | C | C | C | C | A/R | I | I |
| Triage defects and set severity | I | I | A | R | R | C | C | I | I |
| Approve waivers/exceptions | C | A | R | C | C | C | C | C | I |
| Retention and privacy decisions | I | C | C | C | I | I | C | A/R | I |
| Business sign-off of each mock/cutover | I | C | A/R | R | C | C | R | I | C |
| Go/No-Go decision | A | R | C | C | C | C | C | C | R |
| Post-go-live data ownership handover | A | C | A/R | R | R | C | C | C | I |

**Key Points**

- Each row has **exactly one Accountable** party; multiple "A" entries in a row signal unclear accountability [Inference: some rows above show "A/R" pairs for the same role, which is valid; a row with two different accountable roles should be resolved].
- The Accountable party for **acceptance of data content is the business owner**, not the migration lead.

### Decision Rights Framework

Explicit decision rights prevent stalled workshops and shadow decisions.

| Decision Type | Proposed By | Decided By | Escalation Path | Evidence |
| --- | --- | --- | --- | --- |
| Object in/out of migration scope | Data owner | Governance Council | Steering Committee | Scope register entry |
| Disposition: migrate vs. archive vs. purge | Data steward | Data owner with Legal | Governance Council | Disposition register |
| Field mapping and transformation rule | Functional/ETL | Data owner + Design Authority | Governance Council | Signed mapping spec |
| Default values for missing mandatory data | Steward | Data owner | Governance Council | Rule log |
| Duplicate resolution (merge survivor) | Steward | Data owner | Governance Council | Merge decision log |
| Severity classification of a defect | Data quality analyst | Data owner | Cutover Board | Defect register |
| Acceptance of residual defects (waiver) | Migration lead | Data owner + Finance (if financial) | Steering Committee | Waiver form |
| Change to signed mapping after freeze | Requester | Change Control Board | Governance Council | Change request |
| Mock/cycle exit approval | Migration lead | Data owner + Cutover Board | Steering Committee | Exit checklist |
| Go/No-Go | Cutover Manager | Steering Committee / Sponsor | Executive leadership | Go/no-go record |

### Governance Artifacts and Registers

| Artifact | Purpose | Owner |
| --- | --- | --- |
| **Migration charter and governance plan** | Establishes scope, bodies, cadence, decision rights | Program manager |
| **Data owner and steward register** | Names owners, alternates, backups per object | Governance Council |
| **Data inventory and scope register** | Lists all objects, volumes, disposition status | Migration lead |
| **Data standards and naming conventions** | Consistent definitions, formats, naming | Design Authority |
| **Data dictionary / business glossary** | Shared definitions of fields and terms | Data owners |
| **Mapping specifications** | Source-to-target rules, versioned and signed | Data owner + Functional |
| **Validation rule catalog** | Rule ID, description, severity, owner, threshold | Data quality analyst |
| **Decision log** | Records decisions, rationale, approver, date | Program manager |
| **Assumptions, risks, issues, dependencies (RAID) log** | Tracks program risks and blockers | Program manager |
| **Defect register** | Tracks data defects through lifecycle | Migration lead |
| **Waiver/exception register** | Approved deviations with justification and expiry | Steering Committee |
| **Change control log** | Tracks post-baseline changes | Change control board |
| **Reconciliation and sign-off reports** | Evidence of accuracy and acceptance | Data owners, Finance |
| **Retention and disposal schedule** | Legal-driven archive and purge rules | Legal/Compliance |
| **Lessons learned register** | Improves later cycles and future programs | Program manager |

### Policies and Standards

Governance is enforced through policies that are short, testable, and owned.

| Policy Area | Example Policy Statements |
| --- | --- |
| **Scope and disposition** | Only data with an approved business need or retention obligation is migrated or archived; all else is purged with documented approval |
| **Data quality** | No object proceeds to production load with open S1 defects; S2 defects require an approved waiver |
| **Ownership** | Every data object has a named business owner and steward before mapping begins |
| **Change control** | Mapping and rule changes after baseline require a change request and impact assessment |
| **Security and privacy** | Production-derived data in non-production environments must be masked or protected per the security standard |
| **Traceability** | Every load is traceable to versioned mapping, code, source extract, and cut-off timestamp |
| **Sign-off** | Business sign-off is required per object per cycle; verbal approvals are not accepted as evidence |
| **Segregation of duties** | The person who loads data does not solely approve its acceptance |
| **Retention** | Archive and disposal follow the approved retention schedule and legal hold status |
| **Naming and definitions** | Fields and values follow the business glossary and target data model standards |

### Data Quality Governance

Quality must be **defined, measured, reported, and owned**.

#### Quality Dimensions

| Dimension | Definition | MRP/ERP Example |
| --- | --- | --- |
| **Completeness** | Required data is present | Every purchased item has a lead time and procurement type |
| **Validity** | Values conform to allowed formats and domains | UoM exists in target UoM table |
| **Accuracy** | Data reflects real-world truth | BOM quantities match engineering intent |
| **Consistency** | No contradictions across fields or systems | Weight units consistent with net/gross weight |
| **Uniqueness** | No unintended duplicates | One vendor record per legal entity and tax ID |
| **Integrity** | Referential relationships hold | BOM components exist in item master |
| **Timeliness** | Data is current as of cut-off | Inventory balances reflect the freeze timestamp |

#### Quality Metrics

$$Completeness = \frac{N_{populated\ required}}{N_{required}} \times 100\%$$



$$ValidityRate = \frac{N_{passing\ rules}}{N_{total}} \times 100\%$$



$$DuplicateRate = \frac{N_{duplicates}}{N_{total}} \times 100\%$$

A composite data quality score for an object can weight dimensions by business criticality:

$$DQS = \sum_{d=1}^{D} w_d \cdot s_d, \qquad \sum_{d=1}^{D} w_d = 1$$

where $s_d$ is the score for dimension $d$ and $w_d$ is a weight agreed by the data owner [Inference: weights and pass thresholds are project-specific and should be documented rather than assumed].

#### Defect Severity Policy

| Severity | Definition | Governance Consequence |
| --- | --- | --- |
| **S1 Critical** | Corrupts financials, blocks planning/production/shipping, or violates compliance | Must be fixed before go-live; no waiver without Steering Committee |
| **S2 High** | Significant functional impact with workaround | Fix or approved waiver by data owner (and Finance if applicable) |
| **S3 Medium** | Limited impact | Fix in later cycle or post-go-live backlog |
| **S4 Low** | Cosmetic | Opportunistic |

### Governance Workflow: From Issue to Resolution

```mermaid
stateDiagram-v2
    [*] --> Raised
    Raised --> Triaged: Data quality analyst assigns severity and domain
    Triaged --> OwnerReview: Routed to data owner
    OwnerReview --> Cleanse: Source data issue
    OwnerReview --> RuleChange: Mapping or rule issue
    OwnerReview --> ConfigChange: Target configuration issue
    OwnerReview --> Waiver: Accept as-is with justification
    Cleanse --> Retest
    RuleChange --> ChangeControl
    ChangeControl --> Retest: Approved
    ConfigChange --> Retest
    Waiver --> WaiverApproval
    WaiverApproval --> Closed: Approved and logged
    WaiverApproval --> OwnerReview: Rejected
    Retest --> Closed: Passes
    Retest --> OwnerReview: Fails
    Closed --> [*]
```

### Ownership and Cleansing Accountability

A frequent governance failure is unclear accountability for cleansing. A clear model:

| Cleansing Activity | Accountable | Responsible | Notes |
| --- | --- | --- | --- |
| Deduplicate vendor/customer/item | Data owner | Data steward | Merge survivor rules approved in advance |
| Fill missing mandatory attributes | Data owner | Data steward | Defaults require owner approval |
| Standardize descriptions, UoM, classification | Data owner | Data steward | Follow glossary and target standards |
| Correct BOM/routing errors | Engineering/Manufacturing owner | Engineers | Cannot be fully automated |
| Validate open-order data | Procurement/Sales/Production owner | Buyers/order managers | Time-sensitive; tied to freeze |
| Confirm inventory quantities and value | Warehouse owner + Finance | Inventory control, cost accounting | Often requires physical count alignment |

**Key Points**

- Cleansing should occur **at the source where possible** so the legacy system and target converge; otherwise, transformation-layer fixes must be documented as rules and approved.
- Automated corrections (e.g., default lead time) are **business decisions** encoded in technology; they require owner approval and traceability.

### Change Control for Data Rules and Mappings

After mapping baselines, uncontrolled changes destabilize mock cycles and invalidate reconciliation evidence.

```mermaid
flowchart TD
    A[Change Request Raised] --> B[Impact Assessment: objects, rules, timing, downstream]
    B --> C{Within tolerance and low risk?}
    C -- Yes --> D[Data Owner + Design Authority Approve]
    C -- No --> E[Change Control Board / Governance Council]
    E --> D
    D --> F[Update Mapping Spec and Rule Catalog: new version]
    F --> G[Implement and Unit Test]
    G --> H[Regression Validate in Next Mock]
    H --> I[Record in Change Log and Decision Log]
```

| Change Control Element | Requirement |
| --- | --- |
| **Baseline** | Mapping specs, rule catalog, and runbook versioned and frozen at defined milestones |
| **Impact assessment** | Identify affected objects, dependencies, timing, and reconciliation logic |
| **Approval authority** | Tiered by risk; data owner for content, Design Authority for structure, board for material changes |
| **Freeze windows** | Tight controls before dress rehearsal and cutover; exceptions require senior approval |
| **Traceability** | Each load references the exact spec and code versions used |

### Sign-Off Governance

Sign-off is the formal transfer of accountability from the migration team to the business.

| Sign-Off Type | Signatory | Evidence Required |
| --- | --- | --- |
| **Mapping specification approval** | Data owner, Design Authority | Reviewed specification with versions |
| **Cleansing completion** | Data owner | Data quality scorecard and defect status |
| **Mock cycle exit** | Data owner per object, Cutover Board | Reconciliation report, defect summary, timing results |
| **Financial reconciliation** | Controller | Inventory valuation and balance tie-out to GL |
| **Functional data validation** | Process owners | MRP, costing, and transaction scenario results |
| **Archive and retention approval** | Legal/Compliance, data owner | Disposition and retention schedule |
| **Go/No-Go** | Steering Committee, Sponsor | Readiness scorecard, risk register, rollback plan |
| **Post-go-live acceptance** | Data owner | Hypercare defect trend and stability metrics |

Example sign-off record:

```yaml
signoff_id: SO-ITEM-MOCK3-001
object: Item Master
cycle: MOCK3
scope:
  records_extracted: 52004
  records_excluded: 3792
  records_rejected: 5
  records_loaded: 48207
reconciliation:
  unexplained_delta: 0
  field_level_mismatches: 0
defects:
  s1_open: 0
  s2_open: 2
  s2_waivers_approved: [WV-014, WV-015]
mapping_spec_version: 3.2
rule_catalog_version: 3.4
data_owner:
  name: "Head of Materials Management"
  decision: APPROVED_WITH_CONDITIONS
  conditions:
    - "Correct lead times for vendor group VG-22 before dress rehearsal"
  signed_at: "2025-03-18T16:42:00Z"
finance_concurrence: N/A
```

**Key Points**

- Sign-off should be **conditional and specific** rather than blanket; conditions must be tracked to closure.
- Evidence attached to sign-off (reports, versions, timestamps) makes the decision **auditable**.

### Waiver and Exception Management

Not every defect will be eliminated by go-live; governance determines which residual risks are acceptable.

| Waiver Element | Content |
| --- | --- |
| **Description** | Defect or rule deviation being accepted |
| **Business impact** | Effect on planning, financials, compliance, or operations |
| **Workaround** | Interim procedure to mitigate impact |
| **Risk rating** | Likelihood and impact assessment |
| **Approver** | Data owner; Finance if financial; Steering Committee if S1 or material |
| **Expiry / remediation date** | Date by which the issue must be closed |
| **Monitoring** | How the exception is tracked in hypercare |

Risk-weighted residual exposure across waived items can be summarized as:

$$Exposure = \sum_{k=1}^{K} P_k \times I_k$$

where $P_k$ is the estimated probability and $I_k$ the estimated impact of waived item $k$ [Inference: probability and impact estimates are judgment-based and should be presented as ranges rather than precise values].

### Privacy, Security, and Compliance Governance

| Concern | Governance Control |
| --- | --- |
| **Personal data in migration** | Data protection assessment, minimization, lawful basis review, retention limits |
| **Non-production data exposure** | Masking/anonymization standard for mock environments; access restrictions |
| **Access to migration tools and staging** | Least privilege, role-based access, approval workflow, periodic review |
| **Segregation of duties** | Separate loader from approver; separate administrator from auditor |
| **Data transfer and storage** | Encryption in transit and at rest; controlled file transfer paths |
| **Audit trail** | Log extraction, transformation, load, and access events |
| **Regulatory evidence** | Retain reconciliation, sign-off, and decision records per policy |
| **Third-party/vendor access** | Contracts, NDAs, data processing agreements, monitored access for system integrators |

[Inference: applicable regulations (privacy, financial reporting, industry traceability) vary by jurisdiction and sector; requirements must be confirmed with legal and compliance.]

### Governance Cadence and Reporting

| Forum | Frequency | Inputs | Outputs |
| --- | --- | --- | --- |
| **Daily migration stand-up** | Daily | Defect list, load status, blockers | Immediate actions |
| **Data owner review** | Weekly | Quality scorecards, cleansing progress, open decisions | Rulings, prioritization |
| **Design Authority** | Weekly | Mapping changes, cross-object issues | Approved designs and standards |
| **Cutover and Data Quality Board** | Weekly / per cycle | Cycle results, exit criteria, timing | Cycle exit decisions |
| **Governance Council** | Bi-weekly | Escalations, policy issues, waivers | Policy decisions, arbitration |
| **Steering Committee** | Monthly and at gates | Program health, risk, readiness | Scope, budget, go/no-go decisions |

#### Migration Governance Dashboard

| KPI | Definition | Desired Trend |
| --- | --- | --- |
| **Ownership coverage** | Objects with named owner and steward / total objects | 100% before mapping |
| **Disposition coverage** | Objects with approved disposition / total inventoried | 100% |
| **Mapping approval rate** | Signed mapping specs / total mappings | 100% before mock 2 |
| **Data quality score** | Weighted composite by object ($DQS$) | Rising |
| **Open defects by severity** | Count of S1–S4 open | S1 → 0; falling |
| **Defect aging** | Days open per severity | Falling |
| **Reconciliation variance** | $\lvert V \rvert$ vs. tolerance | Within tolerance |
| **Cleansing burn-down** | Remaining records needing cleansing / total | Falling |
| **Decision latency** | Average days from issue raised to decision | Falling |
| **Waiver count and exposure** | Number and risk-weighted exposure of active waivers | Falling by go-live |
| **Change request volume** | New change requests per week | Falling after baseline |
| **Sign-off completion** | Objects signed off / total objects | 100% at go/no-go |

### Practical Examples

#### Example 1: Ownership and Steward Register (SQL)

```sql
CREATE TABLE migration_owner_register (
    object_id         VARCHAR(30) PRIMARY KEY,
    object_name       VARCHAR(100),
    data_domain       VARCHAR(50),
    business_owner    VARCHAR(100),
    owner_alternate   VARCHAR(100),
    data_steward      VARCHAR(100),
    steward_alternate VARCHAR(100),
    technical_lead    VARCHAR(100),
    disposition       VARCHAR(20),    -- MIGRATE | ARCHIVE | PURGE | TBD
    approval_status   VARCHAR(20),    -- PENDING | APPROVED
    approved_on       DATE
);

-- Governance gap check: objects lacking accountable ownership or disposition
SELECT object_id, object_name,
       CASE WHEN business_owner IS NULL OR owner_alternate IS NULL THEN 'MISSING OWNER/ALTERNATE' END AS owner_gap,
       CASE WHEN data_steward   IS NULL THEN 'MISSING STEWARD' END                                    AS steward_gap,
       CASE WHEN disposition = 'TBD' OR approval_status <> 'APPROVED' THEN 'DISPOSITION NOT APPROVED' END AS disposition_gap
FROM migration_owner_register
WHERE business_owner IS NULL
   OR owner_alternate IS NULL
   OR data_steward IS NULL
   OR disposition = 'TBD'
   OR approval_status <> 'APPROVED';
```

**Output**

```text
object_id   object_name            owner_gap                steward_gap       disposition_gap
----------  ---------------------  -----------------------  ----------------  --------------------------
OBJ-014     Routing Operations     MISSING OWNER/ALTERNATE  NULL              NULL
OBJ-022     Quality Inspection     NULL                     MISSING STEWARD   DISPOSITION NOT APPROVED
OBJ-031     Historical POs         NULL                     NULL              DISPOSITION NOT APPROVED
```

**Key Points**

- Running a gap check before each governance forum gives an objective agenda of unresolved accountability.
- Alternates prevent single-person dependency during vacations and cutover weekends.

#### Example 2: Rule Catalog with Ownership and Severity (YAML)

```yaml
rules:
  - rule_id: ITM-001
    object: Item Master
    description: "Base unit of measure must exist in target UoM table"
    dimension: Validity
    severity: S1
    owner: "Head of Materials Management"
    steward: "Materials Data Steward"
    automated: true
    threshold: "0 failures allowed"
    version: 2
    approved_on: 2025-02-11

  - rule_id: ITM-014
    object: Item Master
    description: "Purchased items must have planned delivery time > 0"
    dimension: Completeness
    severity: S2
    owner: "Head of Materials Management"
    steward: "Procurement Data Steward"
    automated: true
    threshold: "<= 0.5% failures without approved waiver"
    default_policy: "No auto-default; steward must supply value"
    version: 3
    approved_on: 2025-02-25

  - rule_id: BOM-007
    object: Bill of Materials
    description: "No circular references in multi-level BOM"
    dimension: Integrity
    severity: S1
    owner: "Head of Engineering"
    steward: "PDM Data Steward"
    automated: true
    threshold: "0 failures allowed"
    version: 1
    approved_on: 2025-02-11

  - rule_id: VEN-003
    object: Vendor Master
    description: "No two active vendors share the same tax ID and country"
    dimension: Uniqueness
    severity: S2
    owner: "Head of Procurement"
    steward: "AP Data Steward"
    automated: true
    threshold: "0 unresolved duplicates at dress rehearsal"
    version: 2
    approved_on: 2025-03-04
```

**Key Points**

- Every rule carries an **owner, severity, threshold, and version**, connecting technical checks to business accountability.
- The `default_policy` field records a governance decision (no silent defaults) that otherwise gets lost in code.

#### Example 3: Governance Scorecard Computation (Python)

```python
import pandas as pd

objects = pd.DataFrame([
    # object, owner_named, steward_named, disposition_approved, mapping_signed, s1_open, s2_open, dqs
    ("Item Master",       True,  True,  True,  True,  0, 2, 0.981),
    ("Bill of Materials", True,  True,  True,  True,  0, 5, 0.962),
    ("Routings",          True,  False, True,  False, 3, 9, 0.914),
    ("Vendor Master",     True,  True,  True,  True,  0, 1, 0.988),
    ("Open POs",          True,  True,  False, False, 1, 7, 0.936),
], columns=["object", "owner_named", "steward_named",
            "disposition_approved", "mapping_signed", "s1_open", "s2_open", "dqs"])

n = len(objects)
kpis = {
    "ownership_coverage_pct": (objects.owner_named & objects.steward_named).sum() / n * 100,
    "disposition_coverage_pct": objects.disposition_approved.sum() / n * 100,
    "mapping_approval_pct": objects.mapping_signed.sum() / n * 100,
    "objects_with_open_s1": int((objects.s1_open > 0).sum()),
    "total_s2_open": int(objects.s2_open.sum()),
    "avg_dqs": round(objects.dqs.mean(), 3),
}

# Readiness gate: all S1 closed, all mappings signed, all ownership assigned
ready = (
    kpis["objects_with_open_s1"] == 0
    and kpis["mapping_approval_pct"] == 100
    and kpis["ownership_coverage_pct"] == 100
)

for k, v in kpis.items():
    print(f"{k:28s}: {v}")
print("Governance readiness gate  :", "PASS" if ready else "FAIL")

print("\nObjects blocking readiness:")
blockers = objects[(objects.s1_open > 0) | (~objects.mapping_signed) |
                   (~objects.owner_named) | (~objects.steward_named)]
print(blockers[["object", "steward_named", "mapping_signed", "s1_open"]].to_string(index=False))
```

**Output**

```text
ownership_coverage_pct      : 80.0
disposition_coverage_pct    : 80.0
mapping_approval_pct        : 60.0
objects_with_open_s1        : 2
total_s2_open               : 24
avg_dqs                     : 0.956
Governance readiness gate  : FAIL

Objects blocking readiness:
    object  steward_named  mapping_signed  s1_open
  Routings          False           False        3
  Open POs           True           False        1
```

**Key Points**

- Encoding readiness gates as executable logic makes governance criteria **objective and repeatable** across cycles.
- Gate definitions themselves (which KPIs, which thresholds) are governance decisions and must be approved, not chosen ad hoc by the migration team.

#### Example 4: Waiver Register Entry

```yaml
waiver_id: WV-014
object: Item Master
rule_ref: ITM-014
description: "112 purchased items in vendor group VG-22 lack planned delivery time"
severity: S2
business_impact: >
  MRP will use default lead time of the plant, potentially causing late
  requirements coverage for the affected items.
workaround: >
  Planners run a weekly exception report for the 112 items and manually
  adjust purchase requisitions until lead times are corrected.
risk_rating: Medium
requested_by: "Migration Lead"
approved_by:
  - role: Data Owner (Materials Management)
    decision: APPROVED
    date: 2025-03-17
expiry_date: 2025-05-15
remediation_owner: "Procurement Data Steward"
monitoring: "Hypercare exception report; weekly review at Data Quality Board"
status: ACTIVE
```

### Alignment with Program Methodology

| Methodology Element | Governance Interaction |
| --- | --- |
| **Project phases/gates** | Governance criteria embedded in phase exits (e.g., scope, design, build, test, cutover) |
| **Agile/iterative delivery** | Product-owner-style data owners prioritize backlog items; definition of done includes data quality criteria |
| **Testing strategy** | Data validation and reconciliation are formal test types with owner-approved acceptance criteria |
| **Mock loads/dress rehearsals** | Governance defines exit criteria and sign-off at each cycle |
| **Training and change management** | Owners and stewards trained on responsibilities before cutover |
| **Risk management** | Data risks in the RAID log; waivers tied to risk acceptance |
| **Vendor/system integrator management** | Contractual responsibility split: integrator delivers pipelines; client owns data content and acceptance |

### Transition to Ongoing Master Data Governance

Migration governance should hand off to a sustained model; otherwise cleansed data degrades after go-live.

```mermaid
flowchart LR
    A[Migration Governance: program-based, time-boxed] --> B[Hypercare Stabilization]
    B --> C[Handover Review: owners, rules, metrics, open issues]
    C --> D[Ongoing Master Data Governance: BAU]
    D --> E[Data Quality Monitoring and Stewardship]
    D --> F[Master Data Change and Creation Workflows]
    D --> G[Periodic Audit and Policy Review]
    E --> H[Continuous Improvement]
    F --> H
    G --> H
```

| Handover Element | Description |
| --- | --- |
| **Ownership confirmation** | Owners and stewards confirmed as business-as-usual roles with capacity and mandate |
| **Rule catalog transfer** | Validation rules become ongoing data quality and creation rules |
| **Workflow adoption** | Migration-derived standards embedded in master data creation/change workflows |
| **Metrics continuity** | Quality scorecards continue with agreed thresholds |
| **Open issue transfer** | Residual defects and waivers assigned to owners with dates |
| **Knowledge transfer** | Glossary, mapping documentation, and lessons learned handed over |
| **Tooling** | Profiling and monitoring tools retained or replaced |
| **Audit readiness** | Migration evidence archived per retention policy |

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating migration as an IT project | Business does not engage; content errors surface late | Assign business owners with explicit accountability and time allocation |
| Owners named but not empowered | Stalled cleansing and undecided rules | Secure executive mandate; include ownership duties in objectives and workload planning |
| Committees as owners | Diffused accountability | Assign a named individual with an alternate |
| Governance set up after defects accumulate | Rework and disputes over past decisions | Establish governance in program initiation |
| Unclear decision rights | Slow arbitration; shadow decisions | Publish and maintain a decision rights matrix |
| Undocumented decisions | No audit trail; repeated debates | Maintain a decision log with rationale and approver |
| Uncontrolled mapping changes | Unstable cycles; invalid reconciliations | Baseline and enforce change control |
| Silent defaulting of missing data | Wrong data masks quality problems | Require owner-approved default policies and traceability |
| Sign-off by the migration team only | Business rejects data after go-live | Require business sign-off per object with evidence |
| Cleansing left to the end | Compressed schedule and quality risk | Start profiling and cleansing early; track burn-down |
| Ignoring segregation of duties | Control weaknesses and audit findings | Separate load, approval, and audit roles |
| Waivers without expiry | Permanent hidden risk | Time-box waivers and track in hypercare |
| Unaddressed privacy in test environments | Compliance breach | Masking policy and access controls for non-production |
| Governance disbanded at go-live | Data quality decays | Formal handover to ongoing master data governance |
| Single point of failure in ownership | Delays when key person unavailable | Named alternates and cross-training |
| Overly heavy governance | Decision latency slows the program | Tier decision rights by risk; delegate low-risk decisions |
| Vendor/integrator assumed responsible for data content | Accountability gap | Contractually and operationally separate delivery responsibility from data ownership |

### Governance Maturity View

| Level | Characteristics |
| --- | --- |
| **1. Ad hoc** | No defined owners; decisions by whoever is present; quality unmeasured |
| **2. Defined** | Roles and forums exist; rules documented; sign-offs inconsistent |
| **3. Managed** | Named owners, RACI, change control, KPI dashboards, formal sign-offs |
| **4. Measured** | Quality trends drive decisions; waivers risk-quantified; audit evidence complete |
| **5. Sustained** | Migration governance merged into enterprise master data governance with continuous improvement |

[Inference: maturity models are conceptual aids; specific level definitions vary across frameworks and organizations.]

### Governance Readiness Checklist

- Executive sponsor and steering committee established with defined decision rights.
- Data governance council or migration board chartered, with cadence and escalation paths.
- Design authority established with mapping and data standards.
- Every in-scope object has a named business owner, steward, technical lead, and alternates.
- Disposition (migrate, archive, purge) approved for every inventoried object.
- Business glossary and data dictionary published and agreed.
- Validation rule catalog approved, versioned, and assigned owners and severities.
- Defect severity policy and waiver process approved.
- Change control process and baseline/freeze schedule defined.
- Segregation of duties, security, and privacy controls documented and enforced.
- Sign-off templates and evidence requirements agreed for each cycle and gate.
- Governance dashboard and reporting cadence operating.
- Retention and legal hold policy agreed with legal and compliance.
- Handover plan to ongoing master data governance defined with target owners.
- Integrator/vendor responsibilities separated from data ownership in contracts and plans.

### Conclusion

Effective data migration governance combines clear decision rights, named business ownership, enforceable policies, controlled change, measurable quality, and auditable sign-off. Technical teams move and transform data, but the business defines what correct means, cleanses what is wrong, and accepts the result. Layered forums resolve issues at the lowest appropriate level, while RACI matrices, rule catalogs, decision logs, waiver registers, and scorecards make accountability visible and defensible. Governance that starts early, scales with risk, and hands over to sustained master data governance protects planning accuracy, financial integrity, and compliance long after cutover. Specific structures, thresholds, and regulatory obligations vary by organization, industry, jurisdiction, and ERP platform, and should be confirmed with the relevant stakeholders.

### Related Topics

- Master Data Governance and Stewardship After Go-Live
- Data Quality Management and Profiling
- Data Migration Scoping and Object Prioritization
- Cutover Planning and Go/No-Go Decision Frameworks
- Change Control and Configuration Management for Migration Assets
- Data Privacy, Masking, and Compliance in Migration
- Migration Risk Management and RAID Logging
- Vendor and System Integrator Management in Migration Programs