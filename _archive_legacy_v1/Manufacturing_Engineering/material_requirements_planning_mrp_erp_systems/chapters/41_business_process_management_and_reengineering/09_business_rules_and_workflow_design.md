## Business Rules and Workflow Design


### Overview

Business rules and workflow design translate the process maps, BPR principles, and to-be process models covered throughout this chapter into the specific technical constructs that actually govern system behavior: business rules encode the discrete logic that determines outcomes (what threshold triggers escalation, what condition auto-approves a transaction), while workflow design encodes the routing and orchestration logic that moves work between people and systems. Where process mapping notations (BPMN, EPC, flowcharts) document *what should happen*, business rules and workflow configuration are *how it is actually implemented* in the ERP system — the last mile connecting process design to executable system behavior.

### Business Rules vs. Workflow: A Necessary Distinction

```mermaid
flowchart LR
    A[To-Be Process Model (svg_diagram)] --> B[Business Rules: Decision Logic]
    A --> C[Workflow: Routing and Orchestration]
    B --> D["e.g., Auto-approve if PO value < $5,000"]
    C --> E["e.g., Route rejected PRs to requester's manager, then to Finance"]
    B -.informs.-> C
```



```
**Key Points**
- **Business rules** are discrete, evaluable conditions that produce a specific outcome — they answer "what decision applies given these inputs?" independent of who or what executes the resulting action.
- **Workflow** is the sequencing and routing logic that determines *who* (or what system) performs each step, in what order, and under what handoff conditions — it answers "where does work go next?"
- The two are tightly coupled but distinct: a business rule (e.g., "if PO value exceeds $50,000, dual approval is required") typically *triggers* a workflow branch (the routing changes based on the rule's outcome) — this is the same connection point discussed under master data creation workflows, where tiered risk-based approval combines a business rule (risk threshold) with a workflow (routing to the appropriate approver).

### Business Rules: Structure and Design

#### Anatomy of a Business Rule

```mermaid
flowchart LR
    A["IF Condition(s) (svg_diagram)"] --> B["THEN Action/Outcome"]
    A --> C["ELSE Alternative Outcome"]
```
```

| Component | Description | Example |
| --- | --- | --- |
| Condition | The evaluable logical test | Purchase order value > $10,000 |
| Action/Outcome | What happens when the condition is true | Route to Finance Director for approval |
| Alternative (Else) | What happens when the condition is false | Auto-approve without additional review |
| Priority/Precedence | Which rule applies when multiple rules could match | Higher-value threshold rules evaluated before lower-value ones |

**Key Points**

- Business rules should be atomic and independently testable where possible — a single rule evaluating a single, clear condition is easier to validate, maintain, and troubleshoot than a compound rule bundling multiple unrelated conditions into one opaque block of logic.
- Rule precedence/conflict resolution must be explicitly defined when multiple rules could apply to the same transaction — an undocumented precedence order is a common source of unpredictable system behavior that surfaces only when an edge case triggers two rules simultaneously.

#### Categories of Business Rules in ERP/MRP Contexts

| Category | Function | Example |
| --- | --- | --- |
| Validation Rules | Reject or flag data that violates a constraint | Reject a material master record missing a mandatory MRP field (as covered under data quality dimensions) |
| Calculation Rules | Derive a value from other data | Compute planned order quantity from lot-sizing procedure and net requirements (as covered under material master data) |
| Authorization/Approval Rules | Determine who must approve an action and under what condition | Tiered approval thresholds discussed under master data creation workflows |
| Routing Rules | Determine where a transaction or task is directed | Route a purchase requisition to the buyer assigned to that material's purchasing group |
| Exception/Escalation Rules | Trigger alternate handling when a normal-path condition isn't met | Escalate an unapproved purchase requisition after a defined SLA elapses |

**Key Points**

- Calculation rules directly implement the mathematical logic discussed elsewhere in this course (e.g., the lot-sizing and MRP net requirement formulas covered under material master data) — a business rule engine is, in effect, where those formulas are actually executed against live transactional data.
- Exception/escalation rules are what operationalize the SLA targets discussed under master data creation workflows — an SLA target without a corresponding automated escalation rule is a policy statement without enforcement.

### Business Rule Implementation Approaches

```mermaid
flowchart TD
    A[Business Rule Defined (svg_diagram)] --> B{Implementation Approach}
    B --> C[Embedded in ERP Standard Configuration]
    B --> D[Dedicated Business Rules Engine / BRE]
    B --> E[Custom Code]
```



```
| Approach | Description | Trade-offs |
|---|---|---|
| Standard ERP Configuration | Rules expressed through native configuration options (e.g., release strategy conditions, tolerance limits) | Lowest customization risk, directly aligned with the fit-to-standard bias discussed under best practice adoption |
| Dedicated Business Rules Engine (BRE) | A separate rules-management layer (e.g., a decision table or rules repository) that can be modified by business users without code changes | Enables business-user-maintainable rule changes; adds an integration point and governance responsibility |
| Custom Code | Rule logic hard-coded into custom development | Highest flexibility, but falls into the highest-risk tier of the customization spectrum discussed under best practice adoption vs. customization |

**Key Points**
- Externalizing frequently-changing business rules into a dedicated rules engine or configuration table — rather than hard-coding them — is a specific application of the Clean Core extensibility principle discussed under process customization: it allows the rule's logic to be updated without a code change or full regression-testing cycle, directly reducing the compounding retest cost that makes deep customization expensive over time.
- The decision of which implementation approach to use for a given rule should follow the same governance and TCO evaluation discussed under best practice adoption vs. customization — not every business rule justifies a dedicated rules-engine investment, but frequently-changing, business-owned rules (pricing conditions, approval thresholds) are strong candidates for externalization.

### Workflow Design Principles

#### Core Workflow Components

```mermaid
flowchart TD
    A[Trigger Event (svg_diagram)] --> B[Task Assignment]
    B --> C[Actor Performs Task]
    C --> D{Decision Point}
    D -->|Path A| E[Next Task]
    D -->|Path B| F[Alternate Task or Escalation]
    E --> G[Completion / Next Workflow Step]
    F --> G
```
```

| Component | Description |
| --- | --- |
| Trigger | The event that initiates the workflow (e.g., "Purchase Requisition Created" — directly analogous to an EPC event, as covered under process notation) |
| Task/Activity | A unit of work assigned to an actor (human or system) |
| Actor/Role Assignment | Who performs the task — often role-based rather than person-specific, so the workflow remains valid despite personnel changes |
| Decision Point | Where workflow logic branches based on a business rule evaluation |
| Timeout/Escalation | What happens if a task isn't completed within a defined SLA window |
| Completion/Terminal State | The defined end condition(s) of the workflow |

**Key Points**

- Role-based rather than person-specific actor assignment is a standard workflow design practice, since binding a workflow step to a specific named individual creates a single point of failure when that person is unavailable, changes roles, or leaves the organization — the workflow should reference "Purchasing Manager for Plant 1000" as a role, resolved to a specific person only at runtime.
- Timeout/escalation handling should be a first-class design element for every workflow step with a human actor, not an afterthought — an approval step with no timeout behavior can stall a process indefinitely if the assigned approver is unavailable, directly undermining the SLA targets discussed under master data creation workflows.

#### Workflow Patterns

| Pattern | Description | Example |
| --- | --- | --- |
| Sequential | Steps execute strictly one after another | Single-approver sign-off chain |
| Parallel | Multiple steps execute simultaneously, workflow proceeds once all complete | Simultaneous Purchasing and Finance review, as discussed under master data creation workflows' parallel approval pattern |
| Conditional Branching | Path taken depends on a business rule evaluation | Tiered approval routing based on transaction value |
| Iterative/Loop | A step repeats until a condition is satisfied | Repeated resubmission cycle after a rejection with required corrections |
| Sub-Process/Call Activity | A workflow invokes a separate, reusable workflow as a component step | A "Credit Check" sub-workflow reused across multiple parent processes (sales order, customer master creation) |

**Key Points**

- These patterns map directly onto the BPMN gateway types discussed under process notation (Exclusive Gateway for conditional branching, Parallel Gateway for parallel execution) — workflow design is, in practice, the configuration-time realization of the BPMN model produced during to-be process design.
- Sub-process reuse (the same "Credit Check" logic invoked from multiple parent workflows) is a direct application of the "capture information once" and consistency principles discussed under BPR — duplicating rule logic across multiple independent workflow definitions creates the same maintenance and consistency risk as duplicating master data across systems without a governing hub.

### Designing for Exception Handling

```mermaid
flowchart TD
    A[Normal Path Designed (svg_diagram)] --> B{What if...}
    B --> C[Approver Unavailable? -> Timeout/Delegate Rule]
    B --> D[Data Fails Validation? -> Return to Requestor with Reason]
    B --> E[Conflicting Rules Match? -> Precedence Resolution]
    B --> F[External System Unavailable? -> Retry/Queue Logic]
```



```
**Key Points**
- A workflow design that only addresses the "happy path" (the normal, expected sequence with no complications) is incomplete — the As-Is discovery discipline discussed earlier specifically emphasizes capturing exceptions and workarounds precisely because these are what a workflow design must explicitly account for, not merely the idealized flow.
- Exception paths deserve the same design rigor as the primary path: an undefined behavior for "approver unavailable" or "external system timeout" doesn't mean the exception won't occur — it means the system's actual behavior in that case is unplanned and unpredictable.

### Governance of Business Rules and Workflow Configuration

**Key Points**
- Business rules and workflow configurations should be version-controlled and change-managed with the same rigor as the master data change approval workflows discussed earlier — an unreviewed rule change (e.g., silently raising an approval threshold) can materially alter financial control posture without appropriate oversight.
- A rules/workflow change log, documenting who changed what rule or routing logic and when, directly parallels the audit trail requirements discussed under master data creation workflows — this is frequently a specific control point reviewed during SOX-aligned internal control audits, since approval workflow logic is itself a financial control.
- Rule and workflow definitions should be treated as governed artifacts with clear ownership (typically the process owner, per the RACI structure discussed under data governance frameworks) — not left as tribal knowledge understood only by whichever configuration consultant originally built them.

### Testing Business Rules and Workflows

**Key Points**
- Because business rules frequently involve boundary conditions (a threshold exactly at $10,000, a date exactly at an SLA deadline), test case design should explicitly include boundary-value testing — verifying behavior just above, just below, and exactly at each threshold — rather than only testing clearly-in-range and clearly-out-of-range values.
- Workflow testing should validate not only the happy path but the exception paths designed above (timeout behavior, escalation routing, rejection-and-resubmission cycles) — this directly extends the To-Be process model's role as test-script basis, discussed under As-Is/To-Be modeling, into rule- and workflow-specific test scenarios.

### Common Pitfalls

**Key Points**
- Hard-coding business rules that change frequently (pricing thresholds, approval limits) into custom code rather than externalizing them into configuration or a rules engine, incurring unnecessary customization TCO as discussed under best practice adoption vs. customization.
- Designing workflows that address only the happy path, leaving exception handling (timeouts, unavailable approvers, failed validations) as undefined, unpredictable system behavior.
- Binding workflow steps to specific named individuals rather than roles, creating single points of failure when personnel change.
- Failing to define explicit precedence/conflict resolution when multiple business rules could apply to the same transaction, producing unpredictable outcomes in edge cases.
- Allowing business rule or workflow configuration changes to occur without change control or audit logging, creating both operational risk and compliance exposure.
- Duplicating the same rule or sub-process logic across multiple independent workflows rather than designing for reuse, creating a maintenance burden where a single logical change must be replicated in multiple places — and is easily missed in one of them.

### Related Topics
- BPMN gateway semantics as the direct precursor to workflow branching logic (covered under process notation)
- Clean Core extensibility frameworks for externalizing business rules from custom code
- SLA design and escalation rule configuration (introduced under master data creation workflows)
- Audit trail and change control requirements for financially sensitive rule/workflow configuration
- Boundary-value and exception-path test case design methodology
- Sub-process/reusable workflow component design for cross-process consistency


```