## Segregation of Duties


### Overview

Segregation of Duties (SoD) is the internal control principle requiring that no single individual holds sufficient combined authority to both execute and control (or otherwise improperly influence) a complete business transaction without independent oversight. Within an ERP/MRP system, SoD is enforced primarily through the authorization architecture established under Role Based Access Control, but extends into a distinct governance discipline of its own — defining conflict rules, detecting violations, and managing remediation across the organization's full access landscape.

### The Control Principle Behind SoD

**Key Points**

- The underlying objective is risk mitigation through independent checks: requiring two or more people to collude, rather than one person acting alone, to commit fraud, conceal error, or bypass intended business controls
- SoD is one of the most fundamental and widely mandated internal controls across financial reporting frameworks (including Sarbanes-Oxley for public companies), procurement integrity standards, and general audit best practice, making it a near-universal compliance requirement rather than an optional best practice
- Distinct from, but closely related to, the least privilege principle discussed under Role Based Access Control and Authorization Concepts — least privilege limits what any single role can do; SoD specifically examines whether *combinations* of otherwise individually-reasonable permissions create an inappropriate concentration of control

### Categories of SoD Conflicts

#### Transaction Initiation vs. Approval

**Key Points**

- The most classic SoD conflict pattern: a single individual able to both create and approve the same transaction, most commonly examined in procurement (purchase requisition/order creation and approval) and in disbursements (payment creation and approval)
- In MRP-adjacent processes, this extends to planning override authority combined with the approval authority for resulting purchase or work orders — a planner able to both firm an unusually large planned order and approve its conversion to a purchase order without independent review

#### Custody vs. Recording

- Separates physical or system custody of an asset (inventory, cash) from the recording/accounting function that tracks it, preventing an individual from both controlling an asset and adjusting the records that would reveal its misappropriation
- MRP-relevant example: separating inventory transaction recording (receipts, issues, adjustments) from physical inventory custody roles (warehouse access), and further separating both from the cycle counting/reconciliation function that validates recorded balances against physical reality

#### Master Data Maintenance vs. Transaction Processing

**Key Points**

- Separates the authority to create or modify master data (vendor master, item master, price/cost master) from the authority to process transactions that reference that master data, preventing an individual from, for example, creating a fictitious vendor and then processing payments to it
- Particularly relevant to MRP given the planning-critical nature of item master and BOM data — an individual able to both modify component cost/lead time master data and approve resulting purchase decisions could manipulate planning outcomes for personal benefit or to conceal performance issues

#### Configuration vs. Operational Use

- Separates the authority to configure system parameters governing a control (e.g., approval threshold amounts, tolerance limits) from the authority to operate within those controls, preventing an individual from lowering their own approval threshold requirement and then approving transactions under the newly lowered bar
- Often overlooked relative to the more commonly examined transactional SoD conflicts, but represents a meaningful control gap if configuration change authority is not itself subject to SoD analysis

### SoD Conflict Matrix Example

| Function A | Function B | Conflict Type | Risk if Combined |
| --- | --- | --- | --- |
| Create purchase requisition | Approve purchase order | Initiation vs. Approval | Self-approved procurement without independent review |
| Maintain vendor master | Process vendor payment | Master Data vs. Transaction | Fictitious vendor creation and payment |
| Post inventory adjustment | Approve inventory write-off | Initiation vs. Approval | Concealment of inventory shrinkage or theft |
| Maintain item standard cost | Approve cost variance | Master Data vs. Transaction | Manipulation of cost data to mask variance |
| Set approval threshold configuration | Approve transactions | Configuration vs. Operational | Self-adjustment of control boundaries |

**Key Points**

- SoD conflict matrices should be developed collaboratively between internal audit/compliance, business process owners, and security/IT, since defining what constitutes an unacceptable conflict requires both control expertise and genuine business process understanding
- The matrix is organization-specific in its risk tolerance calibration — some conflicts may be accepted with compensating controls (see below) rather than strictly prohibited, depending on organizational size, risk appetite, and available staffing to fully separate every function

### SoD Detection and Analysis Process

```mermaid
flowchart TD
    A[Define SoD Conflict Rule Matrix] --> B[Map Rules to System Transactions/Permissions]
    B --> C[Analyze Role Definitions Against Rule Matrix]
    C --> D{Conflicts Within Single Roles?}
    D -->|Yes| E[Flag Role-Level Conflict]
    D -->|No| F[Analyze Multi-Role User Assignments]
    F --> G{Conflicts Across Combined Roles?}
    G -->|Yes| H[Flag User-Level Conflict]
    G -->|No| I[No Conflict Identified]
    E --> J[Remediation Assessment]
    H --> J
    J --> K{Remediation Approach}
    K -->|Role Redesign Feasible| L[Split Role Definition]
    K -->|Role Redesign Not Feasible| M[Implement Compensating Control]
    K -->|Risk Accepted| N[Document Risk Acceptance with Approval]
    L --> O[Re-Validate Against Rule Matrix]
    M --> O
    N --> O
```

### Remediation Approaches

#### Role Redesign

**Key Points**

- The preferred remediation where organizationally feasible: splitting a conflicting role into two separate roles, each held by different individuals, eliminating the conflict at its structural source
- Directly connects to the Role Based Access Control discipline of role definition — SoD analysis is properly an input to role design, not solely a downstream check performed after roles are already defined and assigned
- Constrained in smaller organizations or specialized functions where insufficient staffing exists to genuinely separate every conflicting function, requiring alternative remediation

#### Compensating Controls

- Where structural role separation is not feasible (commonly in smaller organizations, remote/single-person plant locations, or highly specialized roles), an alternative independent oversight mechanism substitutes for true separation
- Examples include mandatory secondary review of transactions processed by a conflicted role holder, exception reporting that flags all transactions where the same individual both created and approved, or periodic audit sampling specifically targeting known conflict areas
- Compensating controls should be documented, approved through formal risk acceptance governance, and themselves subject to periodic effectiveness review — an undocumented or unreviewed compensating control provides false assurance rather than genuine risk mitigation

#### Risk Acceptance

**Key Points**

- For low-materiality conflicts or situations where remediation cost genuinely exceeds the risk being mitigated, formal, documented risk acceptance by an appropriate authority (typically internal audit, compliance, or senior finance leadership) may be the organizationally appropriate outcome
- Risk acceptance should never be the default or silent outcome for unaddressed conflicts — undocumented, unapproved conflict tolerance represents a genuine control gap rather than a deliberate, governed risk decision

### SoD Monitoring and Ongoing Governance

**Key Points**

- SoD conflict analysis is not a one-time implementation activity but an ongoing monitoring discipline, since role definitions, user assignments, and organizational structure all continue changing throughout the system's operational life — directly paralleling the periodic access review cadence established under Role Based Access Control
- Automated SoD monitoring tooling (native platform capability, or third-party governance risk and compliance tools) can continuously scan role definitions and user assignments against the conflict matrix, surfacing new conflicts as they emerge from routine role changes rather than relying solely on periodic manual review cycles
- New conflicts frequently emerge not from deliberate poor design but from incremental accumulation — a user granted a temporary additional role during a coverage gap that is never removed, or a role definition modified through change management (see Incident, Problem, and Change Management Using ITIL) that inadvertently introduces a new permission combination
- SoD conflict review should be integrated into the standard change management approval process for any role or permission change, checking proposed changes against the conflict matrix before implementation rather than discovering conflicts only through subsequent periodic audit

### Governance Structure

| Responsibility | Typical Owner |
| --- | --- |
| SoD conflict matrix definition and maintenance | Internal audit/compliance, with business process input |
| Ongoing conflict monitoring | Security/IT function, often via automated GRC tooling |
| Remediation decision (redesign vs. compensating control vs. acceptance) | Business process owner with compliance/audit approval |
| Compensating control execution | Designated control owner (e.g., a supervisor performing secondary review) |
| Periodic effectiveness review of compensating controls | Internal audit |

**Key Points**

- Effective SoD governance requires close coordination across the Center of Excellence (or equivalent IT governance function), internal audit/compliance, and business process owners — no single function possesses both the technical access data and the control expertise needed to manage SoD effectively in isolation
- MRP/planning-specific SoD analysis benefits from the same domain-aware review emphasized throughout this curriculum's discussion of planning-related governance, since planning override authority combinations can create subtle conflicts (e.g., ability to both override a system-recommended lot size and approve the resulting purchase order) not always captured by generic, non-domain-specific conflict matrices

**Example**

An organization's quarterly automated SoD scan flags fourteen new conflicts since the prior review, tracing investigation to a recent reorganization where several planners were temporarily granted buyer-role access to cover a staffing gap during a colleague's leave, with the temporary grants never formally revoked upon the colleague's return. Nine of the fourteen are remediated through immediate role reassignment correction; the remaining five, occurring at a small satellite plant with genuinely insufficient staffing to fully separate planning and buying functions, are addressed through a documented compensating control requiring the plant manager's secondary review and sign-off on any purchase order where the creating buyer also holds planning override authority for that item, formally approved as a risk acceptance by the internal audit function given the plant's staffing constraints.

**Conclusion**

Segregation of Duties provides a critical internal control layer that examines not just individual permission appropriateness but the risk created by permission *combinations*, whether concentrated within a single role or accumulated across a user's multiple role assignments. Sustained effectiveness requires treating SoD as an ongoing monitoring discipline integrated into change management and periodic review processes, with structural role redesign preferred where feasible and documented, governed compensating controls or risk acceptance applied deliberately — never silently — where true separation cannot be achieved.

**Related Topics**

- Role Based Access Control and Authorization Concepts
- Incident, Problem, and Change Management Using ITIL
- Audit Trail and Transaction Logging Requirements
- Regulatory Compliance Frameworks for ERP Systems
- Data Governance and Master Data Stewardship