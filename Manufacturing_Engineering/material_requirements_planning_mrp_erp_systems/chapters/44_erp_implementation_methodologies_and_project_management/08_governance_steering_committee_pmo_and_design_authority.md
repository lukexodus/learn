## Governance: Steering Committee, PMO, and Design Authority


### Overview

ERP project governance structures establish the decision-making bodies, escalation paths, and accountability mechanisms that operate throughout the implementation lifecycle. Where the project charter and WBS establish *what* the project will deliver, governance structures establish *who decides* — which body resolves which category of issue, at what threshold decisions escalate upward, and how the many cross-functional conflicts inherent to ERP implementations (competing departmental priorities, disputed design decisions, budget/scope trade-offs) get authoritatively settled rather than left unresolved or resolved inconsistently.

Three governance bodies recur across virtually all ERP implementations, though their specific names and formal structures vary by organization: the **Steering Committee** (strategic oversight and major decision authority), the **Project Management Office/PMO** (day-to-day project management discipline and reporting), and the **Design Authority** (technical/functional design decision consistency). Each addresses a distinct governance need, and conflating their roles is a common source of project dysfunction.

### Steering Committee

#### Purpose and Composition

The Steering Committee is the senior governing body providing strategic oversight, resolving escalated issues beyond the project team's authority, and holding ultimate accountability for the project's alignment with organizational objectives. It typically comprises:

- **Executive sponsor** (chair) — the individual accountable for the investment's success, per the sponsorship structure established during business case approval
- **Business process owners/department heads** — representing the major functional areas in scope (Finance, HR, Procurement, etc.), each accountable for their domain's process design decisions and change adoption
- **IT/Technical leadership** — representing technical feasibility, architecture, and infrastructure considerations
- **Implementation partner leadership** — typically the partner's engagement/program director, representing delivery-side perspective and accountability
- **Project Manager** (often non-voting/presenting member) — providing status reporting and escalating issues requiring committee decision

#### Core Responsibilities

- **Strategic alignment oversight** — ensuring the project remains aligned with the original business case objectives throughout execution, not only at initiation
- **Major decision authority** — approving significant scope changes, budget adjustments, and timeline modifications beyond the project manager's or design authority's independent approval threshold
- **Risk and issue escalation resolution** — serving as the authoritative body for issues the project team and design authority cannot resolve independently, particularly cross-departmental conflicts (e.g., disputed process standardization decisions between departments)
- **Resource commitment enforcement** — ensuring committed business resources (subject matter experts, process owners' time for workshops and UAT) are actually made available as planned, using committee authority to resolve resource conflicts with competing organizational priorities
- **Go/no-go decision authority** — for major milestones, particularly go-live, the steering committee typically holds final go/no-go decision authority based on the readiness assessment presented by the project team

#### Meeting Cadence and Structure

Steering committees typically meet on a defined cadence — commonly monthly during steady-state project execution, with increased frequency (biweekly or weekly) during high-risk periods such as final testing, cutover planning, and the immediate pre/post-go-live window. Standing agenda items typically include: overall project health/status (schedule, budget, risk), escalated issues requiring decision, and any requests for scope/budget/timeline change requiring committee approval.

```mermaid
flowchart TD
    A[Steering Committee] --> B[Executive Sponsor - Chair]
    A --> C[Business Process Owners]
    A --> D[IT/Technical Leadership]
    A --> E[Implementation Partner Leadership]
    F[Project Team/PMO] -->|Status Reports & Escalations| A
    G[Design Authority] -->|Escalated Design Disputes| A
    A -->|Decisions & Direction| F
    A -->|Decisions & Direction| G
```

### Project Management Office (PMO)

#### Purpose and Function

The PMO provides the day-to-day project management discipline, coordination, and reporting infrastructure that keeps the implementation on track between steering committee meetings. Depending on organizational scale, the PMO may be a single dedicated project manager, a small team, or — for larger, multi-workstream implementations — a formal office with distinct roles.

#### Core PMO Responsibilities

- **Schedule management** — maintaining the project schedule (built from the WBS), tracking progress against baseline, and identifying and communicating schedule variance
- **Budget/cost tracking** — monitoring actual spend against the approved budget, tracking change-order costs, and forecasting cost-to-complete
- **Risk and issue management** — maintaining the project risk register and issue log, tracking mitigation actions and resolution status
- **Status reporting** — producing regular status reports for the steering committee and other stakeholders, synthesizing progress, risks, and decisions needed across all workstreams
- **Resource coordination** — coordinating resource allocation and availability across workstreams, identifying and escalating resource conflicts
- **Change control administration** — administering the formal change request process (submission, impact assessment, routing for approval, baseline updates upon approval)
- **Quality assurance/methodology compliance** — ensuring the project follows its defined delivery methodology (whether SAP Activate, Oracle TCM, a hybrid Waterfall/Agile approach, or another framework) and that phase-gate exit criteria are genuinely met before proceeding

#### PMO Organizational Models

| Model | Description | Best Fit |
| --- | --- | --- |
| Single Project Manager | One PM handles all coordination, reporting, and administration | Smaller implementations, single-module or limited-scope projects |
| Joint Customer/Partner PMO | Customer PM and partner PM co-manage, often with a formal joint governance charter | Most mid-to-large implementations; ensures both parties are accountable for coordination |
| Dedicated Program Management Office | A formal office with distinct roles (schedule manager, risk manager, reporting analyst) supporting a Program Director | Large, multi-module, multi-wave, or multi-year implementations; programs spanning several concurrent workstreams |
| Independent Third-Party PMO/QA | An independent oversight function separate from both customer and implementation partner | Particularly valuable in large public-sector engagements requiring objective status reporting to a governing/oversight body |

[Inference] The use of an independent third-party PMO or QA function is more commonly recommended for large public-sector engagements specifically because it addresses a structural conflict of interest inherent in partner-led status reporting (the partner reporting on their own performance) — though whether this model is adopted depends on project scale, budget, and the specific governance requirements of the procuring organization rather than being a universal requirement.

### Design Authority

#### Purpose and Function

The Design Authority (sometimes called a Solution Design Authority, Architecture Review Board, or Change Advisory Board depending on organizational terminology) is the governance body responsible for ensuring consistency, coherence, and adherence to architectural and design principles across all functional and technical design decisions made during the implementation. Its core purpose is preventing the accumulation of inconsistent, siloed design decisions made independently by different functional workstreams without visibility into their cross-module or cross-process implications.

#### Why a Design Authority Is Necessary in ERP Specifically

ERP systems are highly interdependent — a configuration decision made within the Finance module (e.g., a chart-of-accounts structure choice) can have downstream implications for Procurement, Inventory, and Reporting that the Finance-focused workstream team may not have visibility into. Without a cross-functional design authority reviewing decisions for consistency, this interdependency risk manifests as costly rework discovered only during system integration testing — a design decision that seemed locally reasonable within one module proves incompatible with a decision made independently in another.

#### Core Design Authority Responsibilities

- **Design decision review and approval** — reviewing proposed configuration, customization, and integration design decisions for consistency with established architectural principles and cross-module implications
- **Gap resolution arbitration** — for fit-gap decisions (adopt standard functionality vs. customize vs. workaround), providing a consistent, principled basis for these trade-off decisions across the whole project rather than allowing each workstream to make inconsistent local trade-offs
- **Customization governance** — applying consistent scrutiny to customization requests, since uncontrolled, workstream-by-workstream customization approval is a primary driver of long-term technical debt and TCO increase
- **Standards and pattern consistency** — ensuring naming conventions, data standards, security/role design patterns, and integration patterns remain consistent across all functional areas
- **Escalation to Steering Committee** — for design disputes the Design Authority cannot resolve at its own level (typically significant cross-departmental business process disagreements rather than pure technical/architectural questions), escalating to the Steering Committee with a clear recommendation

#### Typical Design Authority Composition

- **Lead Solution Architect** (chair) — often from the implementation partner, holding overall technical/functional design accountability
- **Functional leads** per major module/workstream
- **Technical/integration architect** — representing infrastructure, integration, and technical architecture considerations
- **Data/security architect** — representing data model and security/segregation-of-duties consistency

#### Design Authority vs. Steering Committee: Division of Labor

| Dimension | Design Authority | Steering Committee |
| --- | --- | --- |
| Decision domain | Technical/functional design consistency, gap-resolution trade-offs, customization approval | Strategic scope/budget/timeline decisions, cross-departmental business conflicts, go/no-go |
| Typical composition | Solution architects, functional/technical leads | Executive sponsor, business process owners, senior leadership |
| Meeting frequency | Often weekly or aligned to sprint/workshop cadence during Explore/Design and Realize/Build phases | Monthly, with increased frequency at high-risk milestones |
| Escalation direction | Escalates unresolved design disputes upward to Steering Committee | Escalates unresolved strategic/organizational conflicts upward to Executive Sponsor individually, or defers to governing body (e.g., Board, Sanggunian) for matters beyond its own authority |

### RACI Matrix as a Governance Tool

A RACI matrix (Responsible, Accountable, Consulted, Informed) is commonly developed to formalize which governance body or role holds which type of authority for specific categories of decisions, preventing ambiguity about where a given decision should be routed:

| Decision Type | Responsible | Accountable | Consulted | Informed |
| --- | --- | --- | --- | --- |
| Module-level configuration decision | Functional Lead | Design Authority | Business Process Owner | PMO |
| Cross-module design conflict | Design Authority | Design Authority Chair | Affected Functional Leads | Steering Committee |
| Scope change request | PMO (administers) | Steering Committee | Design Authority (impact assessment) | All stakeholders |
| Go-live readiness | Project Manager | Steering Committee | Design Authority, QA/Testing Lead | Executive Sponsor, all stakeholders |

### Escalation Path Design

A well-designed governance structure defines explicit escalation criteria and timeframes at each level, so that issues do not stall indefinitely at a level unable to resolve them:

```mermaid
flowchart BT
    A[Workstream/Functional Team] -->|Cannot resolve within X days| B[Design Authority]
    B -->|Cannot resolve within X days, or exceeds design scope| C[Steering Committee]
    C -->|Requires organizational/governing body decision| D[Executive Sponsor / Governing Body]
```

Defining specific escalation timeframes (e.g., "issues unresolved at the workstream level after 3 business days escalate automatically to Design Authority") prevents issues from languishing due to ambiguity about when escalation should occur, rather than relying on ad hoc judgment calls by individual team members.

### Governance Cadence Across the Project Lifecycle

Governance intensity and focus shift across implementation phases:

| Phase | Steering Committee Focus | Design Authority Focus | PMO Focus |
| --- | --- | --- | --- |
| Initiation/Prepare | Charter approval, resource commitment | Establishing design principles and standards | Baseline schedule/budget setup |
| Design/Explore | Cross-departmental process standardization disputes | Fit-gap resolution consistency, customization approval | Requirements traceability tracking |
| Build/Realize | Major scope/budget change approval | Configuration/build consistency review | Progress tracking, risk/issue management |
| Testing | Go/no-go readiness input | Defect severity/resolution consistency | Test cycle coordination, defect log management |
| Deployment | Go-live go/no-go decision | Cutover technical readiness sign-off | Cutover coordination, command center |
| Stabilization/Run | Hypercare exit approval | Post-go-live enhancement request governance | Hypercare issue tracking, transition to standard support |

### Public Sector / LGU-Specific Considerations

- **Formal governance body alignment with statutory structures**: For LGU ERP implementations, the Steering Committee's authority and composition often needs to align with or be formally chartered by existing statutory governance structures (e.g., a resolution establishing the committee's authority, alignment with the local finance committee or ICT steering structure), rather than existing as a purely internal, informally-constituted body
- **Political/administrative transition resilience**: Given electoral and administrative transition risk in government contexts, institutionalizing the Steering Committee's authority through formal office/resolution structures (rather than relying solely on named individuals) helps sustain governance continuity across a multi-year implementation that may span an administrative transition
- **Independent oversight expectations**: Government ERP programs, particularly larger ones, may be subject to independent audit or Commission on Audit (COA) oversight review in parallel with internal project governance — the PMO's reporting structure and documentation practices should anticipate this external oversight layer, distinct from and in addition to the internal Steering Committee reporting line
- **Design Authority and public compliance requirements**: For an LGU, the Design Authority's standards and pattern consistency role should explicitly incorporate compliance requirements specific to government financial management (e.g., alignment with the New Government Accounting System chart-of-accounts structure or equivalent applicable government accounting standards) as a design principle alongside general technical/functional consistency

[Unverified] The specific statutory or regulatory requirements governing formal project governance body composition, authority, and oversight reporting lines for LGU ERP implementations vary by jurisdiction and applicable local government code provisions, and should be confirmed with the LGU's legal, ICT, and audit offices rather than assumed from general private-sector governance practice.

### Common Pitfalls

- **Steering Committee meeting only nominally** — scheduling regular meetings that become status-reporting formalities rather than genuine decision-making forums, leaving real decisions to be made informally outside the governance structure
- **No clear division between Design Authority and Steering Committee** — routing pure technical/functional design questions to the Steering Committee (overloading a body that lacks the technical depth to adjudicate efficiently) or, conversely, allowing the Design Authority to make decisions that are genuinely strategic/organizational in nature without Steering Committee visibility
- **PMO treated as purely administrative** — underutilizing the PMO's risk/issue management and methodology-compliance function, reducing it to calendar scheduling and status-report formatting rather than genuine project control
- **Undefined escalation timeframes** — lacking explicit criteria for when an issue must escalate, leading to issues stalling indefinitely at a level unable to resolve them
- **Design Authority without genuine cross-functional representation** — populating the Design Authority solely with technical architects, without functional/business representation, resulting in technically consistent but business-process-incoherent design decisions
- **Governance structure not surviving personnel transitions** — relying on specific named individuals for governance roles without institutionalizing the structure itself, leaving governance continuity vulnerable to staff turnover or (in government contexts) administrative transition

### Related Topics

- Executive Sponsorship and Business Case Approval
- Project Charter, Scope, and Work Breakdown Structure
- Implementation Partner Selection
- Fit-Gap Analysis and Business Process Design Workshops
- Change Management and User Adoption Strategies
- Risk Register Development for ERP Projects
- Cutover Planning and Go-Live Readiness Assessment