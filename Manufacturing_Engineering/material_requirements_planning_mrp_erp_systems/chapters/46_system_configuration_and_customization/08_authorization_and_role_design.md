## Authorization and Role Design


### Definition and Purpose

Authorization and Role Design is the configuration discipline that determines which users can perform which actions on which data within the ERP system, translating the security architecture principles established during Solution Architecture Design into concrete, assignable role objects. Where Number Ranges, Document Types, and Status Management enforce control at the transaction-object level, Authorization and Role Design enforces control at the user level — determining who is permitted to trigger a given status transition, execute a given transaction, or view a given data segment in the first place.

This configuration domain carries particular weight because it is the primary technical mechanism through which Segregation of Duties (SoD) requirements — repeatedly referenced throughout Finance, Logistics, and Production Configuration — are actually enforced, rather than merely documented.

### Position in the Implementation Lifecycle

```mermaid
flowchart LR
    A[Solution Architecture Design: Security Architecture] --> B[SoD Matrix Definition]
    B --> C[Role Design]
    C --> D[Authorization Object Assignment]
    D --> E[Role-to-User Assignment]
    E --> F[SoD Conflict Testing]
    F --> G[Go-Live Readiness Review]
```

### Core Authorization Concepts

```mermaid
flowchart TD
    User[User Account] --> Role[Role/Security Group]
    Role --> AuthObj[Authorization Object]
    AuthObj --> Field1[Field: Transaction/Activity]
    AuthObj --> Field2[Field: Organizational Value - Company Code, Plant]
    AuthObj --> Field3[Field: Data Sensitivity Level]
```

**Key Points**

- **User**: An individual system account, typically mapped one-to-one with an employee or, in limited cases, a service/technical account for integration purposes
- **Role**: A named bundle of authorizations representing a job function or responsibility, assigned to one or more users
- **Authorization Object**: The underlying technical permission unit, typically combining a transaction/activity with contextual field restrictions (e.g., "post journal entry" restricted to "Company Code US01 only")
- Most modern ERP platforms distinguish between coarse-grained role assignment (what a user can generally do) and fine-grained field-level or data-level restriction (what specific data within that function a user can access), with both layers required for genuinely precise access control

### Role Design Methodologies

**Key Points**

- **Job/Position-Based Role Design**: Roles are built to mirror actual job positions or functions (e.g., "Accounts Payable Clerk," "Warehouse Supervisor"), each bundling the full set of transactions that position requires
- **Task-Based (Single/Composite) Role Design**: Granular "single" roles are built around individual, narrow tasks (e.g., "Create Purchase Order," "Approve Purchase Order"), then combined into "composite" roles assigned to users, allowing flexible recombination without duplicating authorization logic across multiple job-based roles
- Task-based design is generally favored for large or complex organizations because it isolates SoD-sensitive functions into distinct, individually assignable single roles, making conflict detection and remediation more precise than adjusting a monolithic job-based role; [Inference] the practical trade-off is increased initial design complexity and a larger number of role objects to maintain, which is why smaller organizations sometimes favor job-based design despite its coarser SoD granularity

```mermaid
flowchart TD
    subgraph TaskBased["Task-Based Design"]
        S1[Single Role: Create PO] --> C1[Composite Role: Buyer]
        S2[Single Role: Approve PO] --> C2[Composite Role: Purchasing Manager]
        S3[Single Role: Display PO] --> C1
        S3 --> C2
    end
```

### Segregation of Duties (SoD) Integration

Role design cannot be performed independently of the SoD matrix established during Solution Architecture Design; every proposed role must be validated against known conflicting function pairs before deployment.

**Standard SoD Validation Process:**

```mermaid
flowchart TD
    A[Draft Role Design] --> B[Run SoD Conflict Analysis]
    B --> C{Conflicts Detected?}
    C -->|Yes| D{Conflict Acceptable with Mitigating Control?}
    D -->|Yes| E[Document Mitigating Control, Approve with Exception]
    D -->|No| F[Redesign Role to Eliminate Conflict]
    F --> B
    C -->|No| G[Role Approved for Build]
```

**Key Points**

- SoD conflict analysis is typically performed using specialized GRC (Governance, Risk, and Compliance) tooling that cross-references every authorization combination within a role against a maintained library of known conflicting function pairs, since manual review of complex composite roles against a large conflict matrix is impractical at scale
- A detected conflict is not automatically disqualifying; some conflicts are accepted with a documented mitigating control (e.g., a compensating detective control such as periodic transaction review by an independent party) when eliminating the conflict entirely is operationally impractical — but this acceptance should be a formal, documented risk decision rather than a default outcome

### Organizational-Level Restriction (Field-Level Authorization)

Beyond determining *what* transactions a role can execute, authorization design typically also restricts *which organizational data* a role can access — a user might be authorized to create purchase orders in general, but restricted to only the plants and purchasing organizations relevant to their actual responsibility.

**Common Organizational Restriction Dimensions:**

| Dimension | Example Restriction |
| --- | --- |
| Company Code | User can only post financial transactions within their assigned legal entity |
| Plant/Site | User can only manage inventory or production for their assigned physical location |
| Sales Organization | User can only view or process orders within their assigned commercial unit |
| Cost Center/Profit Center | User can only view management accounting data for their assigned responsibility area |

**Key Points**

- Organizational-level restriction is what allows a single global role definition (e.g., "Accounts Payable Clerk") to be reused across multiple company codes or countries without granting inappropriate cross-entity access, directly supporting the Global Template Design and Localization Strategy goal of standardized role design deployed consistently across countries while respecting local access boundaries

### Sensitive/Critical Access Management

Certain authorization combinations carry elevated risk regardless of formal SoD conflict status — broad system administration access, direct table-level data maintenance, or the ability to modify security roles themselves.

**Key Points**

- Sensitive access (sometimes termed "critical access" or "SAP_ALL"-equivalent broad access in various platforms) should be restricted to a minimal named set of individuals, typically limited to system administrators and a defined emergency access process, rather than distributed broadly for convenience during Realization and Testing phases
- A firefighter/emergency access process — temporary, logged, and independently reviewed elevated access for exceptional situations (e.g., urgent production issue resolution) — is a common compensating control for organizations that cannot practically eliminate all broad-access scenarios, providing an audit trail even when standard role restrictions are temporarily bypassed

### Authorization Testing

Role design should be validated through dedicated testing distinct from functional process testing, since a functionally correct process test executed under an overly permissive test-environment user ID (a common shortcut during early testing cycles) will not reveal authorization gaps that would block a real end user in production.

**Key Points**

- Authorization/role testing should be performed using actual assigned production-equivalent roles, not administrative or broadly-privileged test accounts, to genuinely validate that the designed role set supports every process step the assigned user population needs to perform
- Missing authorization discovered late (e.g., during User Acceptance Testing or, worse, post-go-live) is a common and disruptive finding when role testing is deferred or performed with insufficiently representative test user permissions

### Role Design Register Example

| Role ID | Role Name | Type | Key Transactions | SoD Conflict Status | Org Restriction |
| --- | --- | --- | --- | --- | --- |
| Z_AP_CLERK | Accounts Payable Clerk | Composite (Task-Based) | Invoice entry, vendor master display | No conflict | Company Code-restricted |
| Z_BUYER | Buyer | Composite (Task-Based) | Create PO, display vendor | Conflict with Z_AP_APPROVER if combined | Purchasing Org-restricted |
| Z_PROD_SUPERVISOR | Production Supervisor | Job-Based | Release order, confirm operation | No conflict | Plant-restricted |
| Z_FIREFIGHTER | Emergency Access | Sensitive/Critical | Broad, time-limited, logged | N/A - controlled exception process | Time-boxed, all org values |

### Common Pitfalls

- Deferring SoD conflict analysis until after role build is substantially complete, resulting in costly redesign rather than conflict prevention during initial design
- Testing functional processes using administrative or over-privileged test accounts, masking authorization gaps that surface only when real end-user roles are used in production
- Excessive role granularity without corresponding governance discipline, creating a large, difficult-to-maintain role inventory that is harder to audit than a well-structured composite role model
- Accepting SoD conflicts without documenting a genuine, verifiable mitigating control, turning a formal risk-acceptance decision into an undocumented gap
- Failing to align organizational-level restriction design with the Global Template Design and Localization Strategy's centralization/decentralization decisions, resulting in either inappropriate cross-entity access or excessive access fragmentation

**Next Steps**

- Solution Architecture Design
- Number Ranges, Document Types, and Status Management
- Global Template Design and Localization Strategy
- User Acceptance Testing (UAT) Script Design
- Segregation of Duties (SoD) and Role Design
- Governance, Risk, and Compliance (GRC) Tooling