## Issue Triage and Stabilization

### Overview

Issue triage and stabilization is the systematic process of classifying, prioritizing, diagnosing, and resolving defects and operational issues that surface during and after go-live, with the objective of driving the system from initial post-cutover volatility to steady, predictable performance. It is the working discipline that hypercare's organizational structure exists to execute.

### Relationship to Hypercare

**Key Points**

- Hypercare (see hypercare support model) defines *who* is staffed and *when*; issue triage and stabilization defines *how* incoming issues are actually processed, classified, and resolved
- Stabilization is the measurable outcome the triage process is optimizing for — a declining, increasingly predictable issue volume and severity mix over time, which in turn informs the go/no-go-style exit criteria for hypercare tapering
- A well-designed triage process prevents the two most common hypercare failure modes: resource misallocation (spending equal effort on trivial and critical issues) and silent issue accumulation (issues logged but never systematically reviewed for pattern or root cause)

### Issue Intake Channels

**Key Points**

- **Help Desk Ticketing System**: Formal, logged submissions from end users, providing the primary structured intake channel
- **Proactive Monitoring Alerts**: Issues surfaced by the hypercare team's own monitoring of MRP exception volume, data quality, and interface health rather than user-reported
- **On-Floor Super User Observation**: Issues identified by embedded super users watching real-time transaction entry, often before a formal ticket would be filed
- **Automated System Alerts**: Batch job failures, interface errors, or threshold breaches (e.g., exception message count exceeding expected range) generated directly by system monitoring tools

### Triage Classification Dimensions

#### Severity (Business Impact)

Uses the same severity tiering established for hypercare (Critical/High/Medium/Low), determining response urgency.

#### Issue Type

| Type | Description | Typical Resolution Path |
| --- | --- | --- |
| Data Defect | Incorrect or incomplete master/transactional data (e.g., wrong lead time, missing BOM component) | Data correction, often requiring root-cause trace to migration or manual entry error |
| Configuration Defect | System setup not matching designed business process (e.g., incorrect lot-sizing rule default) | Configuration change request, subject to change control |
| Training/Knowledge Gap | User does not know correct procedure; system is functioning as designed | Targeted retraining or job aid reinforcement, not a system change |
| Process Design Gap | The designed process itself does not fit actual operational reality, discovered only under live conditions | Process redesign, typically requiring steering committee involvement |
| Technical/Interface Defect | Software bug, integration failure, or performance issue | Technical remediation, potentially requiring vendor/developer engagement |

**Key Points**

- Correctly distinguishing issue type is the single highest-leverage triage decision — a data defect misclassified as a training gap results in repeated retraining that never fixes the underlying data, while a training gap escalated as a system defect consumes technical resources unnecessarily
- MRP-related issues are disproportionately prone to type misclassification because a single symptom (an unexpected exception message) can stem from any of the five categories, requiring a planning-knowledgeable triager to correctly diagnose root cause rather than surface symptom

### Triage Workflow

```mermaid
flowchart TD
    A[Issue Reported or Detected] --> B[Log in Tracking System]
    B --> C[Initial Severity Classification]
    C --> D[Initial Type Classification]
    D --> E{Type}
    E -->|Data Defect| F[Route to Data/Migration Specialist]
    E -->|Configuration Defect| G[Route to Technical/Config Team]
    E -->|Training Gap| H[Route to Training Lead]
    E -->|Process Design Gap| I[Escalate to Steering Committee]
    E -->|Technical Defect| J[Route to Technical/Development Team]
    F --> K[Diagnose Root Cause]
    G --> K
    H --> K
    J --> K
    K --> L[Implement Resolution]
    L --> M[Validate Fix]
    M --> N{Resolved?}
    N -->|No| K
    N -->|Yes| O[Close Issue & Log Resolution]
    O --> P[Pattern Review for Recurrence]
    I --> Q[Business Decision on Process Change]
    Q --> L
```

### Root Cause Analysis for Recurring Issues

**Key Points**

- Individual issue resolution addresses the immediate symptom; pattern review across the accumulated issue log identifies systemic root causes affecting multiple reported issues (e.g., a cluster of "wrong lead time" data defects across many items tracing back to a single flawed migration transformation rule)
- A daily or twice-daily pattern review, distinct from individual issue resolution, is a core stabilization activity — without it, teams resolve the same underlying defect repeatedly across many individual tickets rather than fixing it once at the source
- Recurring issue clusters are a leading indicator for prioritizing systemic fixes (e.g., a bulk data correction script) over one-by-one manual correction, significantly improving resolution efficiency at scale

### Stabilization Metrics

| Metric | What It Indicates |
| --- | --- |
| New issue intake rate (per day) | Declining trend indicates approaching stabilization; flat or rising trend indicates unresolved systemic issues |
| Issue resolution rate vs. intake rate | Resolution rate should exceed or match intake rate to avoid backlog accumulation |
| Mean time to resolution by severity | Should hold steady or improve; a lengthening trend suggests triage or specialist capacity constraints |
| Issue type distribution over time | A shift from data/config defects toward training gaps typically signals underlying system stability improving, with residual issues being adoption-related rather than system-related |
| Recurrence rate (issues re-opened or duplicated) | High recurrence indicates root-cause fixes are not being effectively implemented or validated |

**Key Points**

- These metrics collectively feed the hypercare exit criteria and, on a longer horizon, the broader adoption metrics and sustainment framework — issue triage and stabilization data is the near-term leading indicator that adoption metrics later confirm at a steady-state level
- A stabilization trend should be assessed over multiple consecutive measurement periods, not a single day's data, since day-to-day issue volume is naturally noisy (e.g., a Monday morning MRP run after a weekend may spike exception volume independent of any underlying defect)

### Change Control During Stabilization

**Key Points**

- Configuration and process changes identified through triage must still pass through a defined change control process, even under stabilization time pressure, to prevent uncoordinated fixes that introduce new defects or conflict with other in-flight changes
- Emergency change procedures (expedited approval for Critical/S1 issues) should be predefined and distinct from standard change control, balancing stabilization urgency against the risk of unreviewed changes
- Every implemented fix should be logged against the original issue and validated post-implementation, closing the loop rather than assuming resolution based on the fix being deployed

### Common Triage Pitfalls

**Key Points**

- **Generalist-Only Triage**: Routing all issues through a single, non-specialized intake process without planning domain expertise leads to systematic misclassification of MRP-related issues
- **No Pattern Review Cadence**: Resolving issues purely one-by-one without periodic clustering analysis misses opportunities for efficient systemic fixes
- **Severity Inflation or Deflation**: Users or triagers assigning severity based on personal frustration rather than objective business impact criteria, distorting resource allocation
- **Untracked Resolution Validation**: Marking issues "resolved" based on the fix being deployed rather than confirming the reporting user or downstream process actually confirms the issue no longer occurs

**Example**

During week one of hypercare, the triage team logs 23 separate tickets reporting "incorrect lead time causing early exception messages" across different purchased items. Rather than correcting each item's lead time individually as tickets arrive, the pattern review identifies that all 23 items share a common supplier whose lead time was migrated using an incorrect unit conversion (weeks mistakenly loaded as days). A single bulk correction script resolves all 23 tickets simultaneously and prevents an estimated 40 additional tickets that would have surfaced from the same root cause across the supplier's remaining unaffected items.

**Conclusion**

Issue triage and stabilization is the operational engine that converts the elevated issue volume of go-live into a managed, declining trend toward steady-state operation. Its effectiveness rests on accurate issue-type classification (distinguishing data, configuration, training, process, and technical causes), disciplined pattern review to catch systemic root causes, and metrics-driven tracking that objectively signals when the system has genuinely stabilized rather than merely aged past the go-live date.

**Related Topics**

- Hypercare Support Model
- Adoption Metrics and Sustainment
- Change Control and Configuration Governance Post-Go-Live
- Root Cause Analysis Techniques for Data and Configuration Defects
- Initial MRP Run Validation and Exception Review Post-Cutover