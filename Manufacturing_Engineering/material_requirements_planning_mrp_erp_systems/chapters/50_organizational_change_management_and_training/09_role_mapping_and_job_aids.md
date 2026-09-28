## Role Mapping and Job Aids

### Overview

Role mapping and job aids translate the abstract ERP/MRP security and process model into concrete, individual-level guidance: who touches which transaction, and what quick-reference material supports them at the moment of need. This pairing bridges formal training (which builds understanding) and daily execution (which requires speed and accuracy).

### Role Mapping

#### Purpose

Role mapping links each organizational position to the specific system roles, security permissions, transactions, and training curriculum required to perform that job in the ERP/MRP system. It is the foundation for provisioning access, scoping training, and defining job aids.

#### Core Components

**Key Points**

- **Business Role**: The functional job title (e.g., Materials Planner, Production Scheduler, Buyer, Shop Floor Supervisor)
- **System Role(s)**: One or more security roles/profiles assigned in the ERP that grant transaction access (e.g., `MRP_PLANNER_01`, `PURCH_BUYER_STD`)
- **Transaction Set**: The specific list of transactions or screens the role can execute (e.g., run MRP regeneration, firm planned orders, release purchase requisitions, adjust safety stock parameters)
- **Segregation of Duties (SoD) Constraints**: Rules preventing a single role from holding conflicting permissions (e.g., a planner who can both create and approve a purchase order above a threshold)
- **Curriculum Mapping**: The training modules and sandbox exercises assigned to that role, ensuring learners are only trained on (and tested against) transactions relevant to their job

#### Role Mapping Matrix Structure

| Business Role | System Role | Core Transactions | SoD Flag | Training Track |
| --- | --- | --- | --- | --- |
| Materials Planner | MRP_PLANNER | Run MRP, review exceptions, firm/unfirm planned orders | — | Planner Core + Exception Handling |
| Buyer | PURCH_BUYER | Convert planned order to PO, maintain vendor lead times | Cannot approve own POs | Procurement Core |
| Shop Floor Operator | SHOPFLOOR_EXEC | Report labor, backflush components, complete operations | — | Shop Floor Basics |
| Plant Manager | APPROVER_L2 | Approve POs above threshold, release blocked orders | Cannot create POs | Approver Track |

#### Building the Role Map

1. Extract the target-state process design (from business process workshops) to identify every transaction in scope
2. Group transactions into logical role clusters based on organizational structure and SoD requirements
3. Cross-reference with the security/authorization model already configured in the ERP (roles, profiles, or permission sets, depending on platform)
4. Validate with department leads that the mapping reflects actual staffing (one person may hold multiple business roles, e.g., a small-plant planner who also buys)
5. Feed the finalized map into both the provisioning/security team and the training team as the single source of truth

**Example**

A mid-sized discrete manufacturer maps its "Senior Planner" business role to two system roles: `MRP_PLANNER` (standard planning transactions) and `MRP_PLANNER_ADVANCED` (permission to override system-suggested lot sizing and lead times). The role map flags that this combination requires the full Planner Core curriculum plus an "Advanced Override Policy" micro-module, since the elevated permission carries governance risk if used without policy training.

### Job Aids

#### Definition and Purpose

Job aids are concise, task-specific reference materials designed for use *at the point of work*, not for learning from scratch. They assume the user has already completed formal training and need only a memory trigger or step confirmation.

#### Types of Job Aids

**Key Points**

- **Quick Reference Guide (QRG)**: One- to two-page step-by-step instructions for a single transaction (e.g., "How to Firm a Planned Order"), typically screenshot-annotated
- **Process Flow Card**: Visual summary of a multi-step process showing decision points (e.g., exception message disposition tree)
- **Cheat Sheet**: Condensed list of navigation paths, transaction codes, or keyboard shortcuts
- **Field Definition Glossary**: Explains system field meanings and valid value ranges (e.g., what "firm order" vs. "planned order" means, acceptable lot-sizing rule codes)
- **Decision Job Aid**: Structured guidance for judgment-based tasks (e.g., a flowchart for when to expedite vs. substitute a component during a shortage)
- **Embedded/Contextual Help**: In-application tooltips or walkthrough overlays triggered directly within the ERP screen (where the platform supports it)

#### Design Principles

- Scoped to a single task or decision — a job aid covering an entire module defeats its purpose and becomes a mini-manual
- Written in the second person, imperative voice ("Click Firm Order," not "The user should click Firm Order")
- Visually distinct from full training manuals (shorter, more white space, larger annotated screenshots)
- Versioned and tied to the specific ERP release/configuration in use, since UI paths and field labels change across upgrades
- Distributed at the point of need: linked from the ERP help menu, posted at physical workstations for shop floor roles, or embedded in the LMS as post-training reinforcement

#### Job Aid Governance

**Key Points**

- Ownership assigned to a named process/content owner per functional area (not left ambiguous)
- Change control tied to system configuration changes — any workflow, field, or screen change triggers a job aid review, not just a training material review
- Central repository (document management system or LMS resource library) with a single current version per job aid; superseded versions archived, not left co-mingled
- Periodic audit cadence (e.g., semi-annual) to catch drift between documented steps and actual system behavior

### Role Mapping to Job Aid Traceability

```mermaid
flowchart LR
    A[Business Role] --> B[System Role / Security Profile]
    B --> C[Transaction Set]
    C --> D[Training Curriculum]
    C --> E[Job Aid Library]
    D --> F[Sandbox Exercises]
    E --> G[Point-of-Work Reference]
    F --> H[Competency Validation]
    G --> H
```

**Conclusion**

Role mapping establishes *who is authorized and trained to do what*, while job aids ensure that authorization and training translate into consistent, correct execution at the moment of transaction entry. Without a maintained role map, job aids proliferate inconsistently across roles; without job aids, role-based training decays quickly once formal sessions end.

**Next Steps**

- Segregation of Duties (SoD) Analysis and Conflict Remediation
- Security Role Design and Provisioning Workflow
- Training Curriculum Mapping by Business Role
- Job Aid Version Control and Post-Upgrade Content Review
- Super User Network Design and Escalation Paths