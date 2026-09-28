## Role Based Access Control and Authorization Concepts


### Overview

Role Based Access Control (RBAC) is the foundational authorization model governing who can access which functions, transactions, and data within an ERP/MRP system. Rather than granting permissions individually to each user, RBAC assigns permissions to defined roles, which are in turn assigned to users — providing a scalable, auditable, and maintainable approach to access governance across an organization's entire user population.

### Core RBAC Concepts

#### Fundamental Components

**Key Points**

- **User**: An individual system account, typically mapped one-to-one with an employee, contractor, or system service account
- **Role**: A named collection of permissions representing a job function or responsibility (e.g., "Materials Planner," "AP Clerk"), directly extending the role mapping concept introduced in role mapping and job aids from a training-scoping tool into a formal security construct
- **Permission (or Authorization Object)**: A discrete right to perform a specific action on a specific object or data type — execute a transaction, view a report, modify a field, approve a document
- **Role Assignment**: The linkage connecting a user to one or more roles, determining that user's actual effective access

#### Why RBAC Over Direct Permission Assignment

**Key Points**

- Assigning permissions directly to individual users at scale becomes unmanageable — RBAC's indirection through roles means a permission change affecting a job function updates once at the role level rather than requiring individual updates across every user holding that function
- Provides a natural mapping to organizational structure and job design, making access reviews and audits tractable by reasoning about roles (a manageable, finite set) rather than the full cross-product of users and permissions
- Supports consistent enforcement of least-privilege and segregation-of-duties principles by design, since roles can be constructed and reviewed against these principles at definition time rather than validated permission-by-permission for every user

### RBAC Architecture Patterns

#### Flat/Single-Role Model

- Each user holds exactly one role that fully defines their access, simplest to administer but least flexible for users whose actual job spans multiple functional areas
- Practical primarily in smaller organizations or highly standardized job functions with minimal cross-functional overlap

#### Composite/Multi-Role Model

**Key Points**

- Users are assigned multiple roles, with effective access being the union (or, in some platforms, a more complex combination) of all assigned roles' permissions
- Better reflects real-world job complexity — a "Senior Planner" role combined with an "Approver" role for a specific threshold, for example — without requiring a proliferation of bespoke composite roles for every possible combination
- Introduces additional complexity in reasoning about a user's total effective access, since it now requires aggregating across multiple role definitions rather than reading a single role

#### Hierarchical Role Model

- Roles are organized in an inheritance structure, where a senior role automatically includes all permissions of subordinate roles plus additional elevated permissions
- Reduces role definition duplication (a "Senior Planner" role need not redefine base planner permissions, only the incremental additions) but requires careful hierarchy design to avoid unintended permission inheritance
- Common in platforms supporting derived or composite role structures built from a base role template

#### Attribute-Based Extensions (ABAC Hybrid)

**Key Points**

- Some modern platforms extend pure RBAC with attribute-based conditions — access granted not purely by role but by role combined with contextual attributes (e.g., a planner role's access limited to items within their assigned plant or product line)
- Particularly relevant to multi-plant MRP environments where the same functional role (Materials Planner) requires data-scoped access restriction (only Plant A's items) rather than uniform access across the entire organization's item master
- Increases access control precision at the cost of increased configuration and review complexity, requiring the security design to account for both functional role and data scope dimensions simultaneously

### RBAC Design Process

```mermaid
flowchart TD
    A[Analyze Business Process & Organizational Structure] --> B[Identify Distinct Job Functions]
    B --> C[Define Required Transactions per Function]
    C --> D[Group Transactions into Role Definitions]
    D --> E[Apply Least Privilege Principle]
    E --> F[Apply Segregation of Duties Rules]
    F --> G{SoD Conflicts Identified?}
    G -->|Yes| H[Redesign Role Boundaries]
    H --> D
    G -->|No| I[Validate Roles Against Actual Job Requirements]
    I --> J[Map Users to Roles]
    J --> K[Periodic Access Review Cycle]
    K --> L{Role Still Accurate?}
    L -->|No| M[Update Role Definition or Reassignment]
    M --> K
    L -->|Yes| K
```

### Authorization Concepts Beyond Basic RBAC

#### Least Privilege Principle

**Key Points**

- Users and roles are granted only the minimum access necessary to perform their job function, rather than broad access "to be safe" or to accommodate hypothetical future need
- Requires deliberate, function-specific role design rather than defaulting to broad access templates, and benefits from periodic review against actual usage patterns (paralleling the usage-driven evaluation approach described in license optimization) to identify over-provisioned access
- Directly reduces both security exposure and segregation-of-duties conflict risk, since narrower roles inherently limit the combinations of powerful permissions any single role can hold

#### Segregation of Duties (SoD)

- Formal constraint preventing a single role (or combination of roles held by one user) from holding conflicting permissions that would allow that individual to both execute and approve/control the same business transaction without independent oversight
- Classic MRP/procurement example: a role permitting both purchase order creation and purchase order approval above a financial threshold, allowing a single individual to originate and self-approve a transaction without check
- Requires SoD rule definition (which permission combinations are considered conflicting) informed by both internal control policy and applicable regulatory/audit requirements, then systematic checking of role definitions and multi-role user assignments against those rules

#### Data-Level (Row-Level) Security

**Key Points**

- Restricts access not merely to functions/transactions (what a user can do) but to specific data records within those functions (which items, plants, customers, or vendors a user can act upon)
- Essential in multi-entity organizations where functional role alone (e.g., "Buyer") is insufficient to prevent a user in one business unit or plant from viewing or acting on another unit's data
- Implementation approach varies significantly by platform — some support native organizational-unit-based data scoping, others require custom authorization object configuration or attribute-based extension

#### Field-Level Security

- Restricts visibility or edit capability of specific fields within an otherwise accessible transaction or record, distinct from restricting the transaction itself
- Commonly applied to sensitive fields (cost data, personally identifiable information, certain pricing fields) that should remain hidden or read-only for roles otherwise authorized to view the broader record

### Provisioning and Deprovisioning Lifecycle

**Key Points**

- **Onboarding**: New user role assignment driven by the role mapping structure, ideally integrated with HR systems to trigger provisioning automatically upon role/hire confirmation rather than relying on manual, ad hoc request processes
- **Role Change**: Transfer or promotion triggers reassessment of role assignment, removing prior role access no longer applicable rather than accumulating access across successive roles (a common source of unintended privilege accumulation, sometimes termed "access creep")
- **Offboarding**: Prompt deactivation upon departure, directly connected to the license optimization discussion's finding that incomplete offboarding integration is a common source of both security exposure and unnecessary license cost
- Provisioning workflow should itself be governed and auditable — who approved a given access grant, and on what basis — supporting both operational accountability and compliance audit requirements

### Periodic Access Review

**Key Points**

- Recurring (commonly quarterly or semi-annual) recertification process where role assignments are reviewed by managers or process owners to confirm continued appropriateness, catching access creep and role-mapping drift before it accumulates into significant exposure
- Distinct from and complementary to the license optimization usage analysis — access review focuses on authorization appropriateness (should this person have this access) while license optimization focuses on cost efficiency (is this access being used), and the two disciplines benefit from coordinated data sharing
- Should be owned within the governance structure established through the Center of Excellence or equivalent function, with clear accountability for follow-through on identified discrepancies rather than review findings going unaddressed

### RBAC Governance Structure

| Responsibility | Typical Owner |
| --- | --- |
| Role definition and maintenance | Security/IT team in coordination with business process owners |
| SoD rule definition | Internal audit/compliance in coordination with business |
| Role assignment (provisioning) | Manager request, HR-triggered workflow, or formal access request process |
| Periodic access review | Business process owners/managers, coordinated by security/compliance function |
| SoD conflict monitoring | Ongoing automated or periodic review, typically security/compliance owned |

**Key Points**

- RBAC governance is not a purely technical/IT concern — business process owners hold essential accountability for confirming that role definitions and assignments genuinely reflect appropriate access for their functional area, mirroring the shared ownership model established for data governance and other cross-functional controls
- MRP/planning role design specifically benefits from planning domain expertise during definition (echoing the recurring theme that planning-related governance decisions require specialist input beyond generalist IT or security review) given the potential for both under-restriction (planning override authority granted too broadly) and over-restriction (legitimate exception-handling authority unnecessarily constrained) if designed without domain input

**Example**

A multi-plant manufacturer's RBAC redesign, conducted as part of a Center of Excellence-led security review, discovers that the "Materials Planner" role, originally defined during initial implementation, grants planning override authority across all plants' item masters rather than being scoped to each planner's assigned plant — a data-level security gap rather than a functional permission issue. The redesign introduces attribute-based plant scoping layered onto the existing functional role, and a subsequent SoD review of the role catalog identifies and resolves two additional roles where purchase requisition creation and approval authority had been inadvertently combined through overlapping composite role assignments accumulated via undocumented role changes over several years.

**Conclusion**

Role Based Access Control provides the structural foundation for scalable, auditable authorization management, extending the organizational role mapping established during implementation into an enforced security and compliance control. Its effectiveness depends on disciplined role design grounded in least privilege and segregation of duties principles, appropriate use of data-level scoping for multi-entity environments, and a sustained provisioning, deprovisioning, and periodic review lifecycle that prevents the natural tendency toward access creep over an ERP/MRP system's operational life.

**Next Steps**

- Segregation of Duties Analysis and Conflict Remediation
- Data Governance and Master Data Stewardship
- Role Mapping and Job Aids
- Audit Trail and Transaction Logging Requirements
- Regulatory Compliance Frameworks for ERP Systems