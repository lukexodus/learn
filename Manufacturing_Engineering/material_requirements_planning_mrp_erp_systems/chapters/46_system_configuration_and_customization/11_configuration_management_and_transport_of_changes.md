## Configuration Management and Transport of Changes


### Definition and Purpose

Configuration Management and Transport of Changes is the discipline governing how configuration settings and custom development objects move in a controlled, sequenced, and auditable manner across the system landscape — from initial development, through quality assurance testing, to production. Where prior configuration topics addressed *what* to configure within each functional domain, this topic addresses *how changes are safely propagated* once made, ensuring that what was tested in a non-production environment is exactly what reaches production, with no untracked drift between environments.

This discipline is the operational backbone that makes every other configuration and development activity in this chapter trustworthy: without controlled transport, a successful test result in QA provides no reliable guarantee about production behavior, since the two environments could silently diverge.

### Position in the Implementation Lifecycle

```mermaid
flowchart LR
    A[Configuration/Development in Dev Environment] --> B[Transport Object Creation]
    B --> C[Transport to Quality Assurance]
    C --> D[QA Testing and Sign-Off]
    D --> E[Transport to Production]
    E --> F[Production Verification]
```

### The System Landscape

Configuration Management operates across a defined sequence of environments, each serving a distinct purpose in the change lifecycle.

```mermaid
flowchart LR
    DEV[Development] -->|Transport| QA[Quality Assurance / Test]
    QA -->|Transport| STAGE[Staging / Pre-Production - if used]
    STAGE -->|Transport| PROD[Production]
```

**Standard Environment Roles:**

| Environment | Purpose | Change Policy |
| --- | --- | --- |
| Development | Initial configuration and custom development work | Open for direct change by configuration/development teams |
| Quality Assurance/Test | Validation of transported changes before production release | Generally closed to direct configuration; changes arrive only via transport |
| Staging/Pre-Production (where used) | Final rehearsal environment, often used for cutover mock runs and performance testing | Closed to direct configuration; mirrors production as closely as possible |
| Production | Live operational environment | Strictly closed to direct configuration outside emergency change process |

**Key Points**

- The number and naming of environments varies by ERP platform and project scale, but the underlying principle — that changes flow through a defined, one-directional sequence rather than being made independently in each environment — is consistent across virtually all ERP implementation methodologies
- A "closed" environment for direct configuration does not mean read-only; it means configuration changes must arrive via the controlled transport mechanism rather than being entered directly through the Implementation Guide in that environment

### Transport Objects

A transport object (also called a change request, migration set, or deployment package depending on platform terminology) is the technical container that bundles related configuration and/or development changes for movement between environments as a single, atomic unit.

**Key Configuration Elements:**

| Element | Purpose |
| --- | --- |
| Transport Type | Classifies the nature of the change (configuration/customizing, custom development/workbench, or a combination) |
| Object List | The specific configuration tables or development objects included in the transport |
| Sequence/Dependency | Defines the order in which multiple related transports must be applied, when interdependent |
| Release/Lock Status | Controls whether the transport is still open for additional changes or has been finalized and released for movement |

```mermaid
flowchart TD
    A[Transport Object: TR-00042] --> B[Configuration Change: New GL Account Group]
    A --> C[Configuration Change: Related Number Range Assignment]
    A --> D[Dependency Note: Must apply after TR-00038]
```

**Key Points**

- Bundling related changes into a single transport (rather than many small, disconnected transports) reduces the risk of a partial or out-of-sequence application that leaves an environment in an inconsistent intermediate state — for example, transporting a new document type without its corresponding number range assignment in the same package
- Transport sequencing discipline becomes increasingly critical as project scale grows and multiple configuration teams work in parallel, since transports created independently by different functional teams may have unrecognized cross-dependencies (e.g., a Finance transport depending on an Enterprise Structure transport not yet applied)

### Change Documentation and Traceability

Every transport should carry documentation linking it back to its originating requirement, consistent with the traceability discipline established in the Requirements Traceability Matrix and reinforced throughout Functional and Technical Specifications.

**Standard Transport Documentation Fields:**

| Field | Content |
| --- | --- |
| Transport ID | Unique identifier |
| Requirement ID Reference | Link back to the Requirements Traceability Matrix |
| Description | Business/technical summary of the change |
| Author | Individual who created the change |
| Approval Reference | Sign-off or change request approval authorizing the transport |
| Target Environment History | Log of which environments the transport has already been applied to, and when |

$$\text{Requirement ID} \rightarrow \text{Configuration/RICEFW Object} \rightarrow \text{Transport ID} \rightarrow \text{Environment Application History}$$

This extends the traceability chain established earlier in the course one final step, allowing any production configuration or code object to be traced back not only to its originating requirement, but to the specific controlled transport event that introduced it.

### Transport Governance and Approval

**Key Points**

- Movement of a transport into Quality Assurance typically requires minimal governance (often just developer/consultant self-release once unit testing is complete), while movement into Production typically requires formal approval, reflecting the escalating risk and reduced reversibility of production changes
- A Change Advisory Board or equivalent governance function is commonly established to review and approve production transports in a batched, scheduled cadence (e.g., weekly transport windows) rather than allowing continuous, ad hoc production changes — balancing responsiveness against the stability risk of frequent, unreviewed production modification
- Emergency transport processes (expedited approval for urgent production fixes) should exist as a formally defined exception path, with retrospective review, rather than being used as a routine bypass of standard governance

```mermaid
flowchart TD
    A[Transport Ready in QA] --> B[QA Testing Complete and Signed Off]
    B --> C[Change Advisory Board Review]
    C --> D{Approved for Production?}
    D -->|Yes, Standard Window| E[Scheduled Production Transport]
    D -->|Yes, Emergency| F[Expedited Transport with Retrospective Review]
    D -->|No| G[Return to Development for Rework]
```

### Environment Consistency and Drift Prevention

**Key Points**

- Environment drift — where an environment's actual configuration state no longer matches what the transport history suggests it should be — typically arises from direct, untransported changes made in a supposedly "closed" environment, often during urgent troubleshooting under time pressure
- Periodic environment comparison/reconciliation (comparing configuration state across Dev, QA, and Production) is a standard control practice to detect drift before it causes a test-versus-production discrepancy, since undetected drift undermines the core value proposition of the transport discipline: that QA testing reliably predicts production behavior
- Direct production configuration, even when technically permitted through emergency access as discussed in Authorization and Role Design, should always be immediately backfilled into a proper transport and reflected in the standard Development environment to prevent long-term drift accumulation

### Coordination with Realization Phase Planning

Configuration Management activities do not occur independently of the broader Realization phase schedule; transport windows and freeze periods must be planned jointly with the overall project timeline, particularly around key testing milestones and cutover.

**Key Points**

- A "configuration freeze" or "code freeze" — a defined period during which only critical defect-fix transports are permitted — is commonly declared ahead of major testing milestones (e.g., before User Acceptance Testing begins, and again before final cutover), ensuring the environment under test remains stable throughout the testing cycle rather than continuously shifting underneath testers
- Transport activity during a freeze period typically requires elevated, exception-level approval, reinforcing the same governance escalation principle applied to production changes generally

### Configuration Management Register Example

| Transport ID | Requirement ID | Type | Description | Approval | Environment Status |
| --- | --- | --- | --- | --- | --- |
| TR-00042 | FIN-0033 | Configuration | New GL account group + number range | Functional Lead | Dev → QA → Prod |
| TR-00043 | RICEFW-E-009 | Development | Custom BAdI implementation for credit hold | Change Advisory Board | Dev → QA |
| TR-00044 | (Emergency Fix) | Configuration | Corrected tax code assignment | Emergency Approval (Retrospective Review Pending) | Dev → Prod (Direct) |

### Common Pitfalls

- Making direct, untransported changes in Quality Assurance or Production environments to resolve urgent issues quickly, creating undetected environment drift
- Transporting interdependent configuration objects out of sequence or in separate, uncoordinated transports, leaving an environment in an inconsistent intermediate state
- Insufficient transport documentation, breaking the traceability chain back to the originating requirement and complicating future audit or troubleshooting
- Allowing continuous, unscheduled production transports without a defined governance cadence, increasing production instability risk
- Failing to declare and enforce a configuration freeze ahead of major testing milestones, undermining the stability testers need to produce reliable results

**Next Steps**

- Configuration Fundamentals and Implementation Guide Structures
- Requirements Traceability Matrix
- Design Sign Off and Baselining
- Unit Testing and Test Case Design
- Cutover Planning and Execution
- Custom Development and Enhancement Techniques