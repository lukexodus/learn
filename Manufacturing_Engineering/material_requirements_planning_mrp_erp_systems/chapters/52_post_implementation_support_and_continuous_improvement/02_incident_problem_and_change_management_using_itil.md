## Incident, Problem, and Change Management Using ITIL


### Overview

Incident, problem, and change management are three interconnected ITIL (Information Technology Infrastructure Library) service management practices that provide the formal governance structure for operating a production ERP/MRP system. Where Application Management Services and Support Tiers defines the organizational structure that handles issues, these three ITIL practices define the disciplined *processes* that structure govern.

### The Three Practices Distinguished

**Key Points**

- **Incident Management**: Restores normal service operation as quickly as possible following a disruption, with the immediate goal of minimizing business impact — it addresses the symptom
- **Problem Management**: Investigates the underlying root cause of one or more incidents to prevent recurrence — it addresses the disease
- **Change Management**: Controls the introduction of modifications to the production environment (configuration, code, infrastructure) to minimize risk of new disruption
- The three practices are deliberately sequenced and interlinked: incidents often reveal problems, problems are resolved via changes, and changes themselves are governed to avoid creating new incidents

### Incident Management

#### Process Flow

1. **Detection and Logging**: Incident identified via user report, monitoring alert, or automated detection and recorded in the incident management system with a unique identifier
2. **Categorization and Prioritization**: Classified by service/module affected (e.g., MRP planning, procurement, inventory) and prioritized based on impact and urgency, consistent with the severity framework established in issue triage and stabilization
3. **Diagnosis**: Initial diagnosis at the appropriate support tier (see Application Management Services and Support Tiers), using known error records where available
4. **Resolution and Recovery**: Workaround or permanent fix applied to restore service; workarounds are explicitly flagged as temporary and linked to a problem record for permanent resolution
5. **Closure**: Confirmed with the reporting user or through monitoring validation, then formally closed with resolution details documented

#### Priority Matrix (Impact × Urgency)

|  | Low Urgency | Medium Urgency | High Urgency |
| --- | --- | --- | --- |
| **Low Impact** | Priority 4 | Priority 3 | Priority 2 |
| **Medium Impact** | Priority 3 | Priority 2 | Priority 1 |
| **High Impact** | Priority 2 | Priority 1 | Priority 1 |

**Key Points**

- Impact reflects the scope of business disruption (single user vs. entire planning function vs. entire plant); urgency reflects how quickly consequences will materialize if unresolved
- An MRP regeneration failure affecting the entire plant's planning cycle the night before a scheduled run is high impact and high urgency (Priority 1), while a single planner's report formatting issue is low impact and low urgency (Priority 4), even though both may be reported with similar user-perceived frustration

### Problem Management

#### Reactive vs. Proactive Problem Management

**Key Points**

- **Reactive**: Triggered by analysis of one or more already-occurred incidents, seeking the common root cause behind a pattern (directly extending the pattern review discipline established during issue triage and stabilization into steady-state operations)
- **Proactive**: Triggered by trend analysis or monitoring that identifies a potential future incident source before it causes disruption — e.g., identifying a data quality trend in lead time fields that has not yet caused a major incident but is trending toward one

#### Root Cause Analysis Techniques

- **Five Whys**: Iteratively asking "why" to trace from symptom to underlying cause, well-suited to straightforward, single-cause problems
- **Fishbone (Ishikawa) Diagram**: Structured categorization of potential causes (people, process, technology, data) for more complex, multi-factor problems — particularly relevant to MRP issues where a symptom (exception message anomaly) can stem from data, configuration, or process factors simultaneously
- **Timeline Reconstruction**: Sequencing related events chronologically to identify the triggering change or condition, especially useful when a problem emerged coincident with an unrelated system or data change

#### Known Error Database (KEDB)

**Key Points**

- A documented record of a diagnosed problem, including its root cause and any available workaround, made accessible to Tier 1/Tier 2 support staff to accelerate future incident resolution without repeating full diagnosis
- Directly extends the hypercare issue resolution knowledge base referenced in transition to business as usual support into a permanent, governed ITIL artifact
- A known error entry remains open (with workaround documented) until a permanent fix is delivered via formal change management, at which point it is closed

#### Problem Management Process Flow

```mermaid
flowchart TD
    A[Incident Pattern Detected] --> B[Problem Record Created]
    B --> C[Root Cause Investigation]
    C --> D{Root Cause Identified?}
    D -->|No| E[Continue Investigation / Escalate]
    E --> C
    D -->|Yes| F[Document in Known Error Database]
    F --> G[Workaround Published to Support Tiers]
    G --> H[Permanent Fix Proposed via Change Management]
    H --> I[Change Implemented]
    I --> J[Validate Incident Recurrence Eliminated]
    J --> K[Close Problem Record]
```

### Change Management

#### Change Categories

**Key Points**

- **Standard Change**: Pre-authorized, low-risk, well-understood, and repeatable (e.g., adding a new item master record following the documented procedure) — follows a pre-approved template without individual change advisory review
- **Normal Change**: Requires assessment and approval through the standard change process, appropriate for most configuration changes (e.g., modifying a lot-sizing rule default, adjusting a workflow approval threshold)
- **Emergency Change**: Expedited approval process for changes required to resolve a Priority 1 incident, balancing urgency against the risk of insufficiently reviewed changes — mirrors the emergency change procedures referenced during hypercare stabilization, now formalized as a permanent process

#### Change Advisory Board (CAB)

- Cross-functional body (typically including IT, key business process owners, and relevant functional specialists) that reviews and approves Normal Changes above a defined risk or impact threshold
- For MRP/planning-related changes, CAB representation should include planning domain expertise, since configuration changes to lot-sizing logic, safety stock calculation, or lead time handling carry planning-specific risk that generalist IT reviewers may not fully assess
- Reviews proposed changes for risk, business impact, implementation plan, rollback plan, and scheduling conflicts with other planned changes

#### Change Process Flow

1. **Request for Change (RFC) Submitted**: Documented with business justification, technical description, risk assessment, and rollback plan
2. **Impact and Risk Assessment**: Evaluated against affected modules, integration points, and (for MRP-relevant changes) planning logic implications
3. **CAB Review and Approval**: Normal changes reviewed at scheduled CAB meetings; emergency changes reviewed through expedited emergency CAB process
4. **Scheduling**: Implementation scheduled to minimize business disruption, commonly avoiding periods of high transaction volume or proximity to period-end close
5. **Implementation**: Executed per the documented plan, with the rollback plan ready for immediate use if validation fails
6. **Post-Implementation Review (PIR)**: Confirms the change achieved its intended outcome without unintended side effects, closing the loop back to the originating problem record where applicable

```mermaid
flowchart TD
    A[Request for Change Submitted] --> B{Change Category}
    B -->|Standard| C[Pre-Approved — Implement per Template]
    B -->|Normal| D[Impact & Risk Assessment]
    B -->|Emergency| E[Expedited Emergency CAB Review]
    D --> F[Change Advisory Board Review]
    F --> G{Approved?}
    G -->|No| H[Return to Requester with Feedback]
    G -->|Yes| I[Schedule Implementation]
    E --> I
    C --> I
    I --> J[Implement Change]
    J --> K[Post-Implementation Review]
    K --> L{Successful?}
    L -->|No| M[Execute Rollback Plan]
    L -->|Yes| N[Close Change Record]
    M --> O[Return to Problem/Incident Process]
```

### Integration Across the Three Practices

**Key Points**

- A recurring incident (e.g., repeated MRP exception message anomalies on a specific item category) triggers a problem investigation, which identifies a root cause (e.g., an incorrect lot-sizing configuration), which is resolved through a formal change (updating the configuration), which is then validated through post-implementation review to confirm the originating incidents no longer recur
- This closed loop — incident to problem to change to validated resolution — is what distinguishes mature ITIL-based operations from the more improvised issue resolution appropriate during early hypercare, representing the governance maturity expected once transition to business as usual support is complete
- Change management's rollback planning requirement directly parallels the rollback criteria and contingency planning discipline established during cutover, now applied as standing practice for every production change rather than solely the initial go-live event

### MRP-Specific ITIL Application Considerations

**Key Points**

- Planning configuration changes (lot sizing rules, safety stock formulas, lead time calculation methods) warrant elevated CAB scrutiny given their potential to silently affect planning accuracy across a broad item population rather than a single isolated transaction
- Problem management's proactive discipline is particularly valuable for MRP given the pattern-based nature of planning data issues (see issue triage and stabilization) — a single incorrect unit-of-measure conversion rule, for example, can generate dozens of individually reported incidents before problem management identifies and resolves the common cause
- Standard change templates for MRP-relevant activities (e.g., routine item master additions following a validated procedure) reduce CAB overhead for high-frequency, low-risk changes, preserving CAB attention for genuinely higher-risk planning logic changes

**Example**

A recurring Priority 2 incident pattern — MRP suggesting excessive small-batch purchase orders for a specific commodity category — generates eleven incidents over three weeks. Problem management investigation using a fishbone analysis identifies that a recent, improperly-reviewed standard change had altered the default lot-sizing rule for that commodity category from "lot-for-lot with minimum order quantity" to "lot-for-lot" without the minimum quantity override, inadvertently removing an important planning parameter. A Normal Change is submitted to restore the correct configuration, reviewed by the CAB with planning specialist input this time, implemented during a low-transaction-volume window, and validated through post-implementation review confirming no further related incidents over the following two planning cycles.

**Conclusion**

Incident, problem, and change management together provide the disciplined, closed-loop governance framework that sustains a stable, continuously improving ERP/MRP production environment. Incident management minimizes immediate business disruption, problem management prevents recurrence through root cause resolution, and change management ensures that the resulting fixes — and all other production modifications — are implemented with appropriate risk assessment and rollback protection.

**Related Topics**

- Application Management Services and Support Tiers
- Issue Triage and Stabilization
- Continuous Improvement and Post-Implementation Audit Cycles
- Data Governance and Master Data Stewardship
- Vendor Support Contract Management and SLA Negotiation