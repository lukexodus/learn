## Cutover Readiness and Go No Go Criteria


### Overview

Cutover readiness and go/no-go criteria establish the formal decision framework and validation checkpoints that determine whether an MRP/ERP implementation is prepared to transition from the legacy environment to production go-live. This represents the culmination of all prior testing activities — configuration testing, SIT, UAT, performance testing, and security testing — consolidated into a structured, defensible go-live decision.

### Cutover Readiness in the Overall Program Lifecycle

```mermaid
flowchart LR
    A[All Prior Testing<br/>Phases Complete] --> B[Cutover Readiness<br/>Assessment]
    B --> C[Go/No-Go<br/>Decision Meeting]
    C -->|Go| D[Execute Cutover<br/>Plan]
    C -->|No-Go| E[Remediate Gaps,<br/>Reschedule Decision Point]
    D --> F[Go-Live]
    F --> G[Hypercare/<br/>Post-Go-Live Support]
```

### What Cutover Readiness Encompasses

**Key Points**

- Cutover readiness is broader than testing completion alone — it encompasses **technical readiness** (system tested and stable), **data readiness** (data migration validated and complete), **process readiness** (business processes documented and understood), **people readiness** (users trained and available), and **operational readiness** (support structures in place for go-live and beyond)
- A common and serious failure pattern is treating "testing is done" as synonymous with "ready to go live" — technical test completion is a necessary but not sufficient condition for cutover readiness, which must also validate organizational and operational preparedness
- The go/no-go decision should be a **formal, structured governance event**, not an informal judgment call made under schedule pressure — the criteria should be defined well in advance (ideally at project inception, as part of the overall test strategy) rather than negotiated reactively as the go-live date approaches

### Go/No-Go Criteria Categories

```mermaid
flowchart TB
    A[Go/No-Go Criteria] --> B[Test Completion &<br/>Defect Status]
    A --> C[Data Migration<br/>Validation]
    A --> D[Performance &<br/>Capacity Confirmation]
    A --> E[Security &<br/>Compliance Sign-Off]
    A --> F[Training &<br/>Change Management Readiness]
    A --> G[Cutover Plan &<br/>Rollback Readiness]
    A --> H[Support Structure<br/>Readiness]
```

#### Test Completion and Defect Status Criteria

**Key Points**

- Common criteria include: all planned test cases across SIT and UAT executed with defined pass rate thresholds (e.g., 95%+), zero open Critical severity defects, a defined maximum threshold for open High severity defects (often zero, or a small number with documented, stakeholder-approved workarounds), and explicit disposition (fix, workaround, or accepted risk) for every open Medium/Low severity defect
- **UAT formal sign-off** (per User Acceptance Testing) from business process owners is typically a required, non-negotiable criterion — proceeding to go-live without business stakeholder acceptance undermines both the technical validation process and organizational buy-in
- Defect trend data (per Defect Management and Triage) — discovery rate, resolution rate, aging of open defects — provides supporting evidence for the go/no-go decision beyond simple point-in-time counts, since a rapidly worsening trend late in the schedule is a meaningful risk signal even if absolute counts remain within nominal thresholds

#### Data Migration Validation Criteria

**Key Points**

- Confirmation that data migration from legacy systems has been executed and validated, typically including reconciliation counts (record counts matching between source and target), spot-check validation of critical data (financial balances, open transactions, inventory quantities), and sign-off from data owners on migration accuracy
- **Cutover-specific data considerations**: since some data (open transactions, in-flight orders) must be migrated at the actual cutover moment rather than during earlier test cycles, readiness criteria should specifically address the mock cutover rehearsal results (see below) validating this final, time-critical migration step

#### Performance and Capacity Confirmation

**Key Points**

- Confirmation that performance testing (per Performance, Load, and Stress Testing) demonstrated the system meets defined SLAs under expected production load, with adequate headroom for anticipated near-term growth
- Batch window validation specifically for MRP and other critical batch processes, confirming they complete reliably within required timeframes under production-representative data volume

#### Security and Compliance Sign-Off

**Key Points**

- Confirmation that security and authorization testing (per Security and Authorization Testing) has been completed, including SoD conflict resolution, penetration testing findings addressed or formally risk-accepted, and any required regulatory/compliance sign-offs obtained (particularly relevant for financial systems subject to SOX or similar frameworks)

#### Training and Change Management Readiness

**Key Points**

- Confirmation that end-user training has been delivered and completion tracked, training materials are finalized and accessible for post-go-live reference, and organizational change management activities (communication, stakeholder alignment) have been executed
- **User readiness assessment**: beyond simply confirming training sessions occurred, some organizations assess actual user readiness through post-training knowledge checks or observed proficiency during UAT participation, providing a more substantive readiness signal than attendance tracking alone

#### Cutover Plan and Rollback Readiness

**Key Points**

- A detailed, sequenced **cutover plan** documenting every step required to transition from legacy to new system — data migration execution, system configuration finalization, legacy system freeze/decommission timing, and go-live verification steps — with clear ownership and time estimates for each step
- A **rollback plan** defining the criteria and process for reverting to the legacy system if critical issues emerge during or immediately after cutover — this should be genuinely viable and rehearsed, not merely a theoretical document, since rollback feasibility often diminishes rapidly once cutover has progressed
- **Mock cutover rehearsal**: executing a full or substantially complete dry-run of the cutover plan (often multiple times) in advance of actual go-live, validating that the plan's timing estimates are realistic, all steps are correctly sequenced, and the team executing cutover is genuinely prepared — mock cutover results are frequently a specific, explicit go/no-go criterion in their own right

```mermaid
flowchart LR
    A[Mock Cutover<br/>Rehearsal 1] --> B[Identify Issues:<br/>Timing, Sequencing, Gaps]
    B --> C[Refine Cutover Plan]
    C --> D[Mock Cutover<br/>Rehearsal 2]
    D --> E{Plan Executes<br/>Reliably & Within<br/>Time Window?}
    E -->|Yes| F[Cutover Plan<br/>Confirmed Ready]
    E -->|No| G[Further Refinement<br/>Required]
```

#### Support Structure Readiness

**Key Points**

- Confirmation that post-go-live support structures are in place: hypercare team staffed and briefed, escalation paths defined, help desk/support ticketing processes established, and known issues/workarounds documented for the support team's reference
- **Hypercare planning**: the immediate post-go-live period typically requires elevated support intensity (dedicated on-site or readily available support staff, accelerated defect resolution processes) given the higher likelihood of previously undetected issues surfacing under genuine production conditions and full user load

### Go/No-Go Decision Meeting

```mermaid
flowchart TD
    A[Present Status Against<br/>Each Criteria Category] --> B[Review Outstanding<br/>Risks & Open Items]
    B --> C{Stakeholder<br/>Consensus}
    C -->|All Criteria Met<br/>or Acceptable Risk| D[GO Decision]
    C -->|Significant Gaps<br/>Remain| E[NO-GO Decision]
    E --> F[Define Remediation Plan<br/>& Revised Decision Date]
    D --> G[Proceed to<br/>Cutover Execution]
```

**Key Points**

- The go/no-go decision meeting should bring together **all relevant stakeholders**: project sponsor, business process owners, technical leadership, and testing leadership — ensuring the decision reflects a complete, cross-functional view rather than a single team's assessment
- **Risk-based judgment, not pure checkbox compliance**: while defined criteria provide essential structure, the actual decision often requires weighing the genuine business risk of proceeding with known open items against the cost and disruption of delaying go-live — this is a judgment call informed by, but not mechanically determined by, the criteria checklist
- **Conditional go decisions**: some organizations use a "go with conditions" outcome — proceeding to go-live while explicitly tracking specific open items requiring resolution within a defined post-go-live window — as a middle ground between an unconditional go and a full delay, though this requires disciplined follow-through to avoid conditions being forgotten once go-live pressure subsides

### Common Criteria Document Structure

| Criteria Category | Example Metric | Typical Threshold |
| --- | --- | --- |
| SIT/UAT completion | % test cases executed and passed | 95%+ |
| Critical defects | Open Critical severity defect count | 0 |
| High defects | Open High severity defect count | 0 or documented exceptions |
| Data migration | Record reconciliation match rate | 100% for critical data |
| Performance | Batch window / response time SLA compliance | Meets defined NFR targets |
| Training | % target users trained | Defined completion threshold (e.g., 90%+) |
| Mock cutover | Successful completion within time window | Rehearsed and validated |

### Post-Go-Live Considerations

**Key Points**

- Go/no-go criteria and readiness assessment should extend slightly beyond the go-live moment itself: defining what **hypercare success** looks like (e.g., defect resolution SLAs during the hypercare period, defined criteria for transitioning from hypercare to standard support) provides continuity between the go-live decision and the immediate post-go-live operational period
- **Lessons learned capture**: regardless of the ultimate go/no-go outcome, capturing lessons from the readiness assessment process itself (what criteria proved most predictive, what gaps were underestimated) informs future phases or future implementation waves in multi-phase rollouts

### Common Pitfalls

- **Treating test completion alone as sufficient for go-live readiness**: overlooking data migration validation, training completion, and operational support readiness as equally essential readiness dimensions, not secondary to technical testing
- **Defining go/no-go criteria too late or too vaguely**: establishing specific, measurable criteria only shortly before the decision point, under schedule pressure, risks criteria being shaped to justify a predetermined outcome rather than objectively assessing readiness
- **Skipping or under-rehearsing mock cutover**: proceeding to actual cutover without a genuine rehearsal risks discovering timing, sequencing, or resource gaps during the live cutover window itself, when there is far less room to recover
- **No genuinely viable rollback plan**: treating rollback planning as a formality rather than a rehearsed, realistic option significantly increases risk if critical issues emerge during or immediately after cutover
- **Informal or under-attended go/no-go decision meetings**: making the final decision without full cross-functional stakeholder representation risks an incomplete risk picture and insufficient organizational buy-in for the decision made
- **"Conditional go" without disciplined follow-through**: using conditional go-live as an escape valve for schedule pressure without genuinely tracking and resolving the stated conditions afterward effectively defers unresolved risk indefinitely

**Related Topics**

- User Acceptance Testing
- Defect Management and Triage
- Test Strategy and Test Planning
- Data Migration Testing and Validation
- Hypercare and Post-Go-Live Support Planning
- Change Management and Training Program Design
- Performance, Load, and Stress Testing