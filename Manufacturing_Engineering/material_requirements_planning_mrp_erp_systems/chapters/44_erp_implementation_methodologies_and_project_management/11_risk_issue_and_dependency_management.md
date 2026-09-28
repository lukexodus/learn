## Risk, Issue, and Dependency Management


### Overview

Risk, issue, and dependency management constitute the ongoing discipline of identifying, assessing, and controlling the uncertainties and interdependencies that threaten ERP project delivery. While often referenced together, these are three distinct project management artifacts serving different purposes: **risks** are potential future events that have not yet occurred; **issues** are problems that have already materialized and require active resolution; and **dependencies** are structural relationships between work items whose sequencing or completion affects other work, representing a distinct category of exposure separate from either risks or issues.

This discipline connects directly to budgeting and contingency management (contingency reserve is sized against the risk register), governance structures (escalation paths route unresolved risks/issues to the appropriate authority level), and the WBS/schedule (dependencies are structurally embedded in schedule sequencing).

### Risk Management

#### Risk Identification

Risk identification should occur continuously throughout the project, not only during initial planning, since new risks emerge as design decisions are made and testing surfaces unanticipated complexity. Common ERP-specific risk sources include:

- **Technical risks** — integration complexity, performance under production load, data migration quality issues, customization compatibility with future upgrades
- **Organizational/change risks** — inadequate change readiness, resistance from affected business units, insufficient training effectiveness
- **Resource risks** — key personnel unavailability or turnover (customer SMEs or partner consultants), inadequate backfill for seconded staff
- **Scope/requirements risks** — incomplete or ambiguous requirements discovered late, scope creep through uncontrolled change requests
- **Vendor/partner risks** — implementation partner financial instability, product roadmap changes, subcontractor dependency
- **External/environmental risks** — regulatory changes affecting required functionality, budget cycle constraints, organizational restructuring during the project timeline

#### Risk Assessment: Probability and Impact

Each identified risk is typically assessed along two dimensions — probability of occurrence and impact if it occurs — often using a qualitative scale to enable rapid, consistent assessment across a diverse risk set:

| Probability | Description |
| --- | --- |
| High | More likely than not to occur (>50%) |
| Medium | Roughly even chance (25-50%) |
| Low | Unlikely but plausible (<25%) |

| Impact | Description |
| --- | --- |
| Critical | Threatens overall project viability, major cost/schedule impact |
| High | Significant cost/schedule impact, may affect go-live date |
| Medium | Moderate impact, manageable within existing contingency |
| Low | Minor impact, easily absorbed |

#### Risk Scoring and Prioritization

A simple risk score (Probability × Impact, using a numeric scale such as 1-5 per dimension) produces a prioritized risk ranking, often visualized as a risk heat map:

```mermaid
flowchart TD
    A[Risk Register] --> B{Probability x Impact Score}
    B -->|High Score 15-25| C[Priority 1: Active mitigation, Steering Committee visibility]
    B -->|Medium Score 8-14| D[Priority 2: Monitored mitigation, PMO tracking]
    B -->|Low Score 1-7| E[Priority 3: Accepted/monitored, periodic review]
```

#### Risk Response Strategies

For each significant risk, a deliberate response strategy should be selected rather than defaulting to passive monitoring:

| Strategy | Description | Example |
| --- | --- | --- |
| Avoid | Change the project approach to eliminate the risk entirely | Choosing a phased rollout instead of big-bang to avoid the risk of organization-wide disruption from a single failed cutover |
| Mitigate | Reduce probability or impact through proactive action | Additional data cleansing effort scheduled earlier, given known legacy data quality concerns |
| Transfer | Shift risk exposure to another party, typically contractually | Negotiating vendor liability/indemnification terms for specific technical risk categories |
| Accept | Consciously accept the risk, typically for low-priority items, with contingency reserve allocated | Accepting a low-probability, low-impact risk without dedicated mitigation action, covered by general contingency |

#### The Risk Register as a Living Document

The risk register should be reviewed and updated on a regular cadence (commonly aligned with PMO reporting cycles), with each entry tracking: risk description, category, probability/impact assessment, response strategy, owner, mitigation actions and status, and a trigger condition indicating when the risk should be considered to have materialized into an issue.

### Issue Management

#### Distinguishing Issues from Risks

An issue is a risk that has materialized, or a problem that arose without having been previously identified as a risk at all. The distinction matters operationally: risk management is proactive and probabilistic (planning for what might happen), while issue management is reactive and immediate (resolving what has happened). A mature risk management practice reduces the proportion of issues that arise "from nowhere" (i.e., issues with no corresponding prior risk entry), since these indicate a gap in risk identification.

#### Issue Log Structure

| Field | Purpose |
| --- | --- |
| Issue description | Clear, specific statement of the problem |
| Date raised / Raised by | Traceability and accountability for identification |
| Severity/Priority | Urgency and impact classification, often using the same severity tiers as SLA incident management (Critical/High/Medium/Low) |
| Owner | Individual accountable for driving resolution (not necessarily who caused or will personally fix it) |
| Related risk (if applicable) | Cross-reference to the risk register if this issue corresponds to a previously identified risk |
| Resolution plan and target date | Specific action plan and expected resolution timeframe |
| Status | Open, In Progress, Resolved, Escalated |
| Resolution/closure notes | What was actually done, for future reference and lessons-learned purposes |

#### Issue Escalation

Issues that cannot be resolved at the level where they are identified should escalate per the governance escalation paths established under project governance (Design Authority for design-related issues, Steering Committee for cross-departmental or strategic issues). Effective issue management defines explicit escalation triggers — for example, an issue unresolved after a defined number of days, or an issue whose severity assessment increases, should automatically trigger escalation rather than relying on ad hoc judgment.

### Dependency Management

#### Types of Dependencies

- **Mandatory (hard) dependencies** — inherent to the nature of the work, cannot be resequenced (e.g., system configuration must precede testing of that configuration)
- **Discretionary (soft) dependencies** — sequencing choices made for best practice or preference reasons, which could technically be resequenced if needed (e.g., choosing to complete Finance module configuration before beginning Procurement configuration due to shared master data, when technically some parallel work is possible)
- **External dependencies** — dependencies on parties or events outside the project team's direct control (e.g., a legacy system vendor's cooperation for data extraction, a regulatory approval, a hardware delivery timeline)
- **Internal dependencies** — dependencies between work packages within the project team's own control, forming the natural sequencing logic of the WBS-derived schedule

#### Cross-Workstream Dependency Risk in ERP

ERP implementations are particularly dependency-dense because of the interconnected nature of modules and workstreams:

```mermaid
flowchart LR
    A[Chart of Accounts Design] --> B[Finance Configuration]
    A --> C[Procurement Configuration]
    A --> D[Reporting Setup]
    E[Master Data Migration Strategy] --> F[Data Migration Execution]
    F --> G[Integration Testing]
    B --> G
    C --> G
    H[Security Role Design] --> I[User Provisioning]
    G --> J[UAT]
    I --> J
```

A design decision made early (such as chart-of-accounts structure) can create downstream dependencies across multiple workstreams — Finance, Procurement, and Reporting configuration may all depend on that single upstream decision, meaning a delay or late change to it cascades across several parallel workstreams simultaneously. This is precisely the kind of cross-module interdependency that the Design Authority (covered under project governance) exists to manage proactively.

#### Dependency Tracking

A dependency log or dependency matrix, separate from but linked to the risk and issue logs, tracks:

- The dependent work package/deliverable
- The item it depends upon
- Whether the dependency is internal or external
- The owner responsible for the depended-upon item
- Target date by which the dependency must be resolved to avoid schedule impact
- Current status and any risk of delay

External dependencies in particular warrant deliberate tracking and proactive follow-up, since the project team has less direct control over resolution timing — a dependency on a third-party legacy system vendor's cooperation, for example, benefits from early engagement and buffer time rather than being tracked passively until it becomes a critical-path blocker.

### Integration Across Risk, Issue, and Dependency Management

These three disciplines are most effective when integrated into a single coherent tracking and reporting rhythm rather than managed as disconnected artifacts:

| Discipline | Nature | Primary Governance Link |
| --- | --- | --- |
| Risk Register | Proactive, probabilistic | Sizes contingency reserve; escalates per priority score |
| Issue Log | Reactive, confirmed | Escalates per severity and resolution timeframe |
| Dependency Log | Structural, sequencing-based | Feeds schedule risk assessment; external dependencies often become risk register entries in their own right |

A well-run PMO reviews all three logs together at each reporting cycle, since they are interrelated: an unresolved external dependency often *is* a risk entry (tracked probabilistically until its resolution date approaches), and a risk that materializes becomes an issue log entry while typically remaining cross-referenced to its originating risk register entry for traceability.

### Reporting Cadence and Governance Integration

| Reporting Level | Frequency | Content |
| --- | --- | --- |
| Working-level tracking | Weekly | Full risk register, issue log, and dependency log detail reviewed by PMO and workstream leads |
| Steering Committee reporting | Monthly (or per governance cadence) | Top-priority risks, open critical/high issues, at-risk external dependencies, with clear escalation asks |
| Ad hoc escalation | As triggered | Specific risk materialization, critical issue, or dependency failure requiring immediate governance-level decision |

### Common ERP-Specific Risk and Dependency Patterns

- **Data quality risk materializing during migration** — a risk commonly identified early ("legacy data may have quality issues") that frequently materializes as an issue during mock conversion cycles, underscoring the value of early mock conversions specifically to surface this risk before it threatens the cutover timeline
- **Chart-of-accounts or master-data design dependency bottlenecks** — as illustrated above, a single foundational design decision creating fan-out dependencies across multiple workstreams, making early resolution of these foundational decisions a high-leverage risk mitigation action
- **Vendor/partner resource dependency** — dependency on specific named partner consultants (see Project Team Structure and Roles) representing both a resourcing risk and a genuine schedule dependency if those specific individuals hold critical, hard-to-transfer solution knowledge
- **External system/vendor cooperation dependency** — data extraction or integration testing dependent on a third-party legacy system vendor's availability and cooperation, particularly risky when that vendor has no direct contractual relationship with the ERP implementation and thus no accountability for the ERP project's own timeline

### Public Sector / LGU-Specific Considerations

- **Budget cycle dependency risk**: Because LGU project budgets are typically bound to annual appropriation cycles (as discussed under Budgeting, Cost Control, and Contingency), a schedule delay that pushes significant spend across a fiscal year boundary can itself become a major risk requiring specific tracking and early escalation, distinct from a purely private-sector schedule delay
- **Inter-agency/inter-office dependencies**: LGU ERP implementations often depend on cooperation from other government offices or agencies outside the direct project team's authority (e.g., a national government data-sharing requirement, cooperation from a separate treasury or COA system for integration purposes) — these external dependencies warrant particularly deliberate tracking given the more limited leverage a project team may have to expedite another government entity's cooperation
- **Administrative transition risk as a structural project risk**: Given electoral or administrative transition cycles, a multi-year LGU ERP implementation should explicitly carry administrative transition timing as a tracked risk (not merely an assumption), with mitigation actions such as institutionalized governance structures (as discussed under project governance) rather than reliance on specific individuals' continued tenure

[Unverified] The specific inter-agency dependencies, applicable national government data-sharing requirements, and administrative transition timing relevant to a given LGU's ERP implementation depend on that LGU's specific circumstances, term calendar, and relationships with national government agencies, and should be assessed directly with the LGU's own planning and legal offices rather than assumed generically.

### Common Pitfalls

- **Risk register created once and never revisited** — treating risk identification as a one-time initiation-phase activity rather than a continuously updated living document throughout the project
- **No distinction maintained between risks and issues** — conflating the two categories in a single undifferentiated log, losing the proactive/reactive distinction that gives each its specific management value
- **Issues arising with no corresponding risk entry** — a high proportion of "surprise" issues (with no prior risk register entry) signals a systemic gap in risk identification practice that should itself prompt a review of the risk identification process
- **Dependencies tracked only implicitly within the schedule** — relying solely on schedule logic to represent dependencies without an explicit dependency log, losing visibility into external dependencies specifically, which are not always well-represented in a schedule tool alone
- **Passive risk acceptance without contingency linkage** — accepting risks without ensuring the risk register's cumulative exposure is actually reflected in the sizing of the contingency reserve, breaking the connection between risk management and budget governance
- **External dependencies followed up too late** — treating external dependencies passively until they become critical-path blockers, rather than proactively engaging external parties with buffer time given the project team's more limited control over their resolution timing

### Related Topics

- Budgeting, Cost Control, and Contingency
- Governance: Steering Committee, PMO, and Design Authority
- Project Charter, Scope, and Work Breakdown Structure
- Data Migration Strategy and Methodology
- Reference Checks and Due Diligence
- Cutover Planning and Go-Live Readiness Assessment
- Project Team Structure and Roles