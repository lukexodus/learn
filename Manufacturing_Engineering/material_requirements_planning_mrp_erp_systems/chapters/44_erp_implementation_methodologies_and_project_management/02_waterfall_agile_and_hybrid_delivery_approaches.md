## Waterfall, Agile, and Hybrid Delivery Approaches


### Overview

Delivery methodology selection determines how the phases of the ERP project lifecycle are sequenced, iterated, and governed. The three dominant approaches — Waterfall, Agile, and Hybrid — represent fundamentally different assumptions about requirements stability, stakeholder engagement patterns, and risk management, and the choice materially affects project governance structure, contract design, and team composition. Most modern ERP implementations, particularly for cloud/SaaS platforms, now default toward hybrid approaches rather than pure Waterfall or pure Agile.

### Waterfall Methodology

#### Core Characteristics

Waterfall structures the project as a strict linear sequence of phases (per the ERP Project Lifecycle Phases model), where each phase completes fully — with formal sign-off — before the next begins. Requirements, design, and scope are locked early, and change is managed through formal change control rather than iterative refinement.

$$Requirements \rightarrow Design \rightarrow Build \rightarrow Test \rightarrow Deploy$$

#### When Waterfall Fits ERP Implementation

- **Well-understood, stable business processes** — common in mature functional domains like core financial accounting, where regulatory and accounting standard requirements are fixed and well-documented in advance
- **Regulatory/compliance-driven implementations** — where the process must be fully specified and validated before build, often for audit or regulatory approval reasons
- **Fixed-price contracting models** — Waterfall's defined-scope-upfront nature aligns naturally with fixed-price commercial structures, since both parties need scope certainty to price the engagement
- **Organizations with limited capacity for iterative engagement** — Waterfall front-loads stakeholder requirements-gathering effort, requiring less continuous business-user availability during build than Agile does

#### Waterfall Strengths

- Clear milestone-based progress tracking and payment structuring
- Well-suited to fixed-price commercial arrangements with defined deliverables
- Comprehensive documentation produced as a natural byproduct of formal phase gates
- Easier to plan and staff resources against a fixed, sequential schedule

#### Waterfall Weaknesses

- Requirements locked early in the project may not reflect what stakeholders actually need once they see the system in the build/test phase
- Late discovery of design gaps (often not surfacing until UAT) is expensive to correct, since correction requires revisiting earlier signed-off phases
- Limited stakeholder engagement during the long build phase can reduce organizational buy-in and readiness for change
- Poor fit for rapidly evolving business requirements or organizations still refining their target operating model

### Agile Methodology

#### Core Characteristics

Agile structures delivery as a series of short, iterative cycles (sprints, typically 2–4 weeks), each producing a working, demonstrable increment of functionality. Requirements are refined continuously through a prioritized backlog rather than being fully locked upfront, and stakeholder feedback is incorporated cycle-over-cycle.

```mermaid
flowchart LR
    A[Product Backlog] --> B[Sprint Planning]
    B --> C[Sprint Execution - Build & Test]
    C --> D[Sprint Review/Demo]
    D --> E[Sprint Retrospective]
    E --> B
    D --> F[Backlog Refinement]
    F --> A
```

#### Core Agile Roles and Ceremonies (Scrum Framework, most common in ERP Agile adaptations)

| Role/Ceremony | Function |
| --- | --- |
| Product Owner | Prioritizes the backlog and represents business stakeholder needs, making scope trade-off decisions |
| Scrum Master/Delivery Lead | Facilitates the process, removes impediments, protects team focus |
| Sprint Planning | Defines the scope of work for the upcoming sprint |
| Daily Stand-up | Brief daily synchronization on progress and blockers |
| Sprint Review/Demo | Stakeholder review of the working increment at sprint end |
| Sprint Retrospective | Team reflection on process improvement opportunities |

#### When Agile Fits ERP Implementation

- **Rapidly evolving or unclear target-state requirements** — where business stakeholders benefit from seeing working functionality early to refine what they actually need
- **Modular/configurable cloud ERP platforms** — SaaS ERP systems designed for iterative configuration (rather than heavy custom code) fit naturally with iterative build-review cycles
- **High business-user availability** — Agile requires sustained, frequent business stakeholder engagement (sprint reviews, backlog refinement) throughout the project, not only at defined milestone gates
- **Organizations prioritizing early value delivery** — deploying a working subset of functionality early, then iterating, rather than waiting for a single "big bang" release

#### Agile Strengths

- Early and continuous stakeholder feedback reduces the risk of late-stage discovery that the built system doesn't meet actual needs
- Working software delivered incrementally provides tangible progress visibility rather than documentation-based status reporting
- Greater flexibility to reprioritize scope as organizational understanding matures during the project
- Can surface and resolve design/configuration issues earlier, when they are cheaper to correct

#### Agile Weaknesses

- Harder to fit to fixed-price, fixed-scope commercial contract structures, since scope is intentionally flexible
- Requires substantially higher, sustained business stakeholder time commitment throughout the project
- Cross-module integration testing (a core ERP challenge, since modules are highly interdependent) can be harder to structure within short, module-focused sprints
- Risk of scope/backlog sprawl without strong product ownership discipline
- Data migration and cutover activities are inherently more Waterfall-like (sequential, all-or-nothing events) and don't naturally decompose into iterative sprints

[Inference] The common industry observation that ERP is harder to deliver in "pure" Agile than greenfield software development is generally attributed to the tightly interdependent nature of ERP modules (a change in one area frequently has cross-module financial or data implications) combined with the inherently sequential nature of data migration and cutover — though the degree of difficulty varies by platform and organizational context.

### Hybrid Delivery Approaches

#### Core Characteristics

Hybrid methodologies combine Waterfall's overall phase-gate structure and governance discipline with Agile's iterative build-and-review cycles nested within specific phases — most commonly within the Design and Build/Configuration phases of the broader lifecycle.

A common hybrid pattern:

```mermaid
flowchart TD
    A[Waterfall: Initiation/Discovery] --> B[Waterfall: High-Level Design/Blueprint]
    B --> C[Agile: Iterative Build Sprints per Module]
    C --> D[Agile: Sprint Reviews with Business Owners]
    D --> C
    C --> E[Waterfall: Formal System Integration Testing]
    E --> F[Waterfall: UAT]
    F --> G[Waterfall: Cutover & Go-Live]
    G --> H[Waterfall: Hypercare/Stabilization]
```

#### Named Vendor Hybrid Methodologies

Most major ERP vendors have formalized their own hybrid methodology, generally following this same underlying pattern with vendor-specific branding and tooling:

- **SAP Activate** — combines phase-gate project governance (Prepare, Explore, Realize, Deploy, Run) with iterative "sprint" cycles within the Explore/Realize phases, built around SAP's Best Practice content and fit-to-standard workshops
- **Oracle's implementation methodologies** (e.g., successor approaches to the legacy AIM/OUM frameworks, adapted for Oracle Cloud/Fusion applications) similarly structure iterative configuration cycles within an overarching phase-gate governance model
- **Microsoft Success by Design** (for Dynamics 365) emphasizes iterative, sprint-based configuration validated against defined solution-design principles within a broader phased governance structure

[Unverified] The precise current phase names, tooling, and specific ceremony structures for vendor-specific methodologies (e.g., SAP Activate, Oracle's current implementation framework, Microsoft Success by Design) are subject to vendor updates over time; the specific current-version details should be verified against the vendor's current official methodology documentation rather than assumed static.

#### Why Hybrid Has Become the Dominant Default

- **Fit-to-standard workshops** (iterative, Agile-style review of standard functionality against business requirements) pair naturally with an overarching Waterfall governance structure that still requires formal sign-off gates for audit, budget, and contractual accountability
- **Cloud/SaaS ERP platforms**, which favor configuration over customization, are well-suited to rapid iterative configuration-and-review cycles, while still requiring a linear, carefully sequenced cutover and go-live event
- **Contractual and governance requirements** (particularly in public-sector procurement, where milestone-based payment and formal audit trails are often required) favor retaining Waterfall-style phase gates even while the underlying build work proceeds iteratively

#### Hybrid Strengths

- Retains governance rigor (formal milestones, sign-offs, auditability) valued by sponsors, finance, and oversight bodies
- Captures Agile's early-feedback benefit during the design/build phases, reducing late-stage discovery risk
- More naturally accommodates the sequential, non-iterative nature of data migration, integration testing, and cutover
- Generally easier to reconcile with milestone-based commercial contract structures than pure Agile

#ub Hybrid Weaknesses

- Can suffer from "worst of both" execution if not deliberately designed — e.g., Agile ceremonies performed superficially without genuine iterative flexibility, or Waterfall gates that become mere formalities
- Requires more sophisticated project management capability to manage the transition points between iterative and linear phases
- Governance and reporting can become more complex, tracking both sprint-level progress and overall phase-gate milestone status simultaneously

### Comparative Summary

| Dimension | Waterfall | Agile | Hybrid |
| --- | --- | --- | --- |
| Requirements stability assumption | Fixed upfront | Continuously refined | Fixed at a high level, refined in detail iteratively |
| Business stakeholder engagement pattern | Concentrated at defined gates | Continuous, high-frequency | Continuous during build; gate-based at governance milestones |
| Commercial contract fit | Fixed-price, milestone-based | Time-and-materials, capacity-based | Milestone-based with capacity-based build phases |
| Change management approach | Formal change control | Backlog reprioritization | Formal change control for scope; backlog reprioritization within sprints |
| Best fit for | Stable, regulatory-driven, on-premises implementations | Highly iterative greenfield builds with high business availability | Most mainstream cloud/SaaS ERP implementations |
| Data migration/cutover treatment | Naturally sequential, fits methodology | Requires separate/adapted treatment outside sprint structure | Sequential, treated as Waterfall-style regardless of build approach |

### Selecting a Delivery Approach

Key factors informing methodology selection:

1. **Deployment model** — SaaS/cloud implementations generally favor hybrid; heavily customized on-premises implementations may favor Waterfall or Waterfall-dominant hybrid
2. **Requirements maturity** — well-documented, stable requirements favor Waterfall elements; evolving or unclear target-state requirements favor Agile elements
3. **Contractual structure** — fixed-price contracts favor Waterfall-dominant approaches; capacity-based/T&M contracts more easily accommodate Agile
4. **Organizational change readiness** — organizations needing early, iterative exposure to the new system to build change readiness favor Agile/hybrid approaches
5. **Governance and audit requirements** — public-sector or heavily regulated environments typically require retained phase-gate discipline regardless of build-phase methodology
6. **Implementation partner capability** — the partner's genuine (not merely marketed) Agile delivery maturity should inform whether Agile elements will be substantively or superficially applied

### Public Sector / LGU-Specific Considerations

- **Milestone-based payment alignment**: Public procurement commonly requires milestone-based payment structures tied to specific, auditable deliverables, which naturally favors retaining Waterfall-style phase gates even when build work proceeds iteratively within a hybrid model
- **Procurement scope definition requirements**: Competitive bidding processes generally require reasonably well-defined scope at contract award, which can create tension with Agile's intentionally flexible scope approach — hybrid models that fix high-level scope while allowing iterative detail-level refinement tend to reconcile this tension more readily than pure Agile
- **Audit trail and documentation expectations**: Government audit requirements often expect formal sign-off documentation at each major phase, favoring hybrid or Waterfall-dominant approaches with clear documented gates over lightweight Agile documentation practices

[Unverified] The specific extent to which Agile or hybrid methodologies are compatible with a given jurisdiction's public procurement law (particularly around milestone-based payment and scope-definition requirements at contract award) depends on the applicable procurement regulations and should be confirmed with the Bids and Awards Committee or legal office rather than assumed.

### Common Pitfalls

- **"Agile-washing"** — labeling a project Agile while retaining fully Waterfall-style fixed scope, fixed price, and infrequent stakeholder engagement, without genuine iterative flexibility
- **Applying pure Agile to data migration and cutover** — treating inherently sequential, all-or-nothing activities as if they could be iteratively sprint-planned, leading to poor coordination at the most risk-critical project moments
- **Underestimating required business stakeholder time in Agile/hybrid models** — planning stakeholder availability at Waterfall-level intensity while executing an Agile/hybrid build phase requiring much higher engagement frequency
- **Contractual mismatch** — signing a fixed-price contract while planning to execute using genuine Agile flexibility, creating friction over scope changes that a Waterfall contract structure isn't designed to accommodate
- **Superficial hybrid execution** — running sprint ceremonies without genuine backlog prioritization authority or iterative design flexibility, effectively delivering Waterfall while incurring Agile's higher coordination overhead

### Related Topics

- ERP Project Lifecycle Phases
- Contract Negotiation and Service Level Agreements
- Implementation Partner Selection
- Change Management and User Adoption Strategies
- Requirements Traceability Matrix Development
- Cutover Planning and Go-Live Readiness Assessment
- Project Governance Structures and Steering Committees