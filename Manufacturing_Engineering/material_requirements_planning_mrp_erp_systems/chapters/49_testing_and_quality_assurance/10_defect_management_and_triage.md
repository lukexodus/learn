## Defect Management and Triage


### Overview

Defect management and triage is the systematic process of identifying, documenting, classifying, prioritizing, resolving, and verifying defects discovered throughout MRP/ERP testing and operation. While defect capture occurs across every test phase discussed in this chapter, a consistent, well-governed defect management process is what transforms scattered individual findings into a coordinated, trackable quality improvement effort.

### Defect Lifecycle

```mermaid
flowchart LR
    A[New: Defect<br/>Identified & Logged] --> B[Triaged: Severity/Priority<br/>Assigned, Owner Determined]
    B --> C[In Progress:<br/>Root Cause & Fix Underway]
    C --> D[Fixed: Ready<br/>for Retest]
    D --> E{Retest<br/>Passed?}
    E -->|Yes| F[Closed/Verified]
    E -->|No| B
    B -->|Not a Defect /<br/>Duplicate / Won't Fix| G[Rejected/Deferred]
```

### Defect Logging

#### What a Well-Formed Defect Record Contains

**Key Points**

- **Clear, reproducible description**: precise steps to reproduce the issue, expected outcome, and actual outcome — vague descriptions ("the report is wrong") significantly slow diagnosis compared to specific, reproducible detail ("the inventory valuation report shows $0 for item X when filtered by plant Y, expected $12,450")
- **Environment and configuration context**: which environment (test environment name, configuration version), which system(s) involved (particularly important for cross-system defects surfaced during SIT), and relevant test data references
- **Evidence**: screenshots, log extracts, transaction IDs, or data exports supporting the description and enabling efficient diagnosis without requiring the developer to first reproduce the issue independently
- **Traceability linkage**: connection to the originating requirement, test case, or business process (per traceability concepts in Test Strategy and Test Planning), supporting both root cause analysis and coverage assessment

#### Common Defect Logging Pitfalls to Avoid

**Key Points**

- Insufficiently detailed reproduction steps are among the most common causes of delayed defect resolution, since developers must spend time reconstructing the issue before they can even begin diagnosing it
- Logging **duplicate defects** for the same underlying issue (often because the same root cause manifests differently across multiple test scenarios) creates administrative overhead and can fragment resolution effort — a review step to identify likely duplicates before logging new defects helps manage this

### Severity and Priority Classification

#### Severity vs Priority: A Critical Distinction

**Key Points**

- **Severity** reflects the **technical or functional impact** of the defect on the system — how badly does it break something, independent of business urgency
- **Priority** reflects the **urgency of resolution** relative to other work — how soon does this need to be fixed, which may be influenced by severity but is also shaped by business timing, workarounds, and release schedules
- A defect can be **high severity but lower priority** (e.g., a critical bug in a rarely-used year-end report, discovered well before year-end, with ample time to fix) or **lower severity but high priority** (e.g., a cosmetic defect on the primary UAT sign-off screen that must be fixed before a scheduled stakeholder demo)

#### Standard Severity Classification

| Severity | Definition | Example |
| --- | --- | --- |
| Critical | System unusable, data corruption, no workaround available | MRP run crashes and corrupts planning data |
| High | Major function impaired, workaround exists but is burdensome | Incorrect costing calculation requiring manual correction |
| Medium | Minor function impaired, workaround readily available | A field validation is too permissive, allowing minor invalid entries |
| Low | Cosmetic or negligible impact | Misaligned label on a rarely-used screen |

```mermaid
flowchart TD
    A[Defect Identified] --> B{Assess Technical Impact}
    B -->|System Unusable/<br/>Data Corruption| C[Critical Severity]
    B -->|Major Function<br/>Impaired| D[High Severity]
    B -->|Minor Function<br/>Impaired| E[Medium Severity]
    B -->|Cosmetic Only| F[Low Severity]
    C --> G{Assess Business<br/>Urgency}
    D --> G
    E --> G
    F --> G
    G --> H[Assign Priority:<br/>Independent of Severity Alone]
```

### Defect Triage Process

#### Triage Meeting Cadence and Structure

**Key Points**

- Regular **triage meetings** (often daily during active, high-volume test cycles such as SIT or UAT) bring together representatives from testing, development, and business stakeholders to review newly logged defects, confirm severity/priority classification, and assign ownership
- Triage should be **timely**: defects sitting unreviewed in a backlog delay resolution and can obscure the true state of test progress, particularly when exit criteria (per Test Strategy and Test Planning) depend on open defect counts by severity
- Effective triage requires the right participants present: technical staff who can assess feasibility and effort, and business stakeholders who can weigh in on business impact and urgency — triage decisions made without both perspectives risk misprioritization

#### Triage Decision Outcomes

```mermaid
flowchart LR
    A[Defect Reviewed<br/>in Triage] --> B{Valid Defect?}
    B -->|Yes| C[Confirm Severity/Priority,<br/>Assign Owner]
    B -->|No - Not a Defect| D[Reject: Working as Designed]
    B -->|No - Duplicate| E[Merge with<br/>Existing Defect]
    B -->|Valid but Out of Scope| F[Defer to Future<br/>Release/Backlog]
```

**Key Points**

- Not every logged issue is a genuine defect: some findings reflect a misunderstanding of intended behavior, a test data issue, or a legitimate requirement gap (as discussed in User Acceptance Testing) rather than a system defect — triage is where this determination is made
- **Deferral decisions** require explicit governance: deferring a defect to a post-go-live backlog should be a deliberate, documented decision with appropriate stakeholder agreement, not an informal way to avoid addressing inconvenient findings under schedule pressure

### Root Cause Analysis

**Key Points**

- For significant or recurring defects, **root cause analysis** goes beyond fixing the immediate symptom to understand why the defect occurred — was it a configuration error, a gap in the original specification, a code defect, or a test data issue — informing both the specific fix and potentially broader process improvements
- Categorizing defects by root cause type over time can reveal **systemic patterns** — e.g., a cluster of defects traced to unclear configuration specifications may indicate a need to improve specification documentation practices, not just fix individual instances

### Defect Resolution and Retest

```mermaid
flowchart LR
    A[Defect Assigned<br/>to Owner] --> B[Root Cause<br/>Identified]
    B --> C[Fix Implemented:<br/>Config Change or Code Fix]
    C --> D[Fix Deployed to<br/>Test Environment]
    D --> E[Original Tester<br/>Retests]
    E --> F{Issue<br/>Resolved?}
    F -->|Yes| G[Closed/Verified]
    F -->|No| H[Reopened,<br/>Returns to Development]
```

**Key Points**

- **Retest by the original reporter** (or another qualified tester with equivalent context) is a strong practice, since the person who found the original issue is well-positioned to confirm the specific reported behavior is genuinely resolved, not just that the fix compiles or deploys without error
- **Regression consideration on fix**: any defect fix carries its own regression risk (per Regression Testing) — a fix should be evaluated for whether it could affect other functionality, and relevant regression tests re-executed alongside the specific retest
- Defects should only be closed after retest confirmation, not simply marked resolved upon fix deployment — this distinction (resolved vs verified/closed) is important for accurate defect status reporting

### Defect Metrics and Reporting

**Key Points**

- **Defect trend tracking**: monitoring defect discovery rate, resolution rate, and open defect counts by severity over time provides visibility into overall test progress and quality trends, supporting go/no-go decisions at test phase gates
- **Defect density by module/area**: tracking defect concentration across functional areas can highlight higher-risk components warranting additional testing attention or signaling underlying design/implementation quality concerns in that area
- **Aging analysis**: tracking how long defects remain open, particularly high-severity defects, helps identify bottlenecks in the resolution process and supports proactive escalation before defects become blocking issues near critical milestones
- Defect metrics should feed directly into **exit criteria evaluation** (per Test Strategy and Test Planning) — e.g., confirming no open Critical/High severity defects before progressing from SIT to UAT, or before go-live

### Defect Management Tooling

**Key Points**

- Most ERP programs use a dedicated defect/issue tracking tool (e.g., Jira, Azure DevOps, HP ALM/Quality Center, or vendor-specific ERP testing tools) providing structured fields for severity, priority, status, ownership, and traceability linkage
- Integration between defect tracking tools and test management tools (linking defects directly to the test case that surfaced them) strengthens traceability and simplifies retest planning and coverage reporting
- **Workflow configuration** within the tool (defined states, required fields at each state, approval gates for closure) should reflect the organization's actual defect management process, providing consistent enforcement rather than relying solely on manual process discipline

### Escalation Paths

**Key Points**

- Defects that stall in triage, remain unresolved beyond expected timeframes, or involve cross-team ambiguity about ownership (particularly common for SIT defects spanning multiple systems, per System Integration Testing) require a clear **escalation path** to program leadership for resolution
- Escalation criteria should be defined in advance (e.g., "any Critical severity defect open more than 48 hours automatically escalates") rather than relying on ad hoc judgment calls under schedule pressure, ensuring consistent and timely attention to the highest-risk open items

### Comparative Summary: Severity vs Priority Decision Matrix

| Severity | Priority | Example Scenario | Typical Handling |
| --- | --- | --- | --- |
| Critical | High | Core planning process broken, affecting daily operations | Immediate, drop other work |
| Critical | Lower (rare) | Severe issue in a feature not yet in active use, ample time before go-live | Scheduled fix, monitored closely |
| Low | High | Cosmetic issue on a screen central to an imminent executive demo | Quick fix prioritized despite low technical severity |
| Low | Low | Minor cosmetic issue on infrequently used screen | Standard backlog, addressed as capacity allows |

### Common Pitfalls

- **Conflating severity and priority**: treating these as the same dimension leads to poor prioritization decisions that don't account for genuine business urgency independent of technical impact
- **Insufficiently detailed defect logging**: vague descriptions and missing reproduction steps significantly slow resolution, consuming disproportionate developer time simply reconstructing the issue
- **Closing defects without proper retest**: marking a defect resolved based on the fix being deployed, without independent verification against the original reported scenario, risks false closure of issues that aren't actually fixed
- **No clear escalation criteria**: allowing high-severity defects to stall indefinitely in ambiguous ownership or unaddressed triage queues, particularly for cross-system defects, without a defined escalation trigger
- **Informal, undocumented deferral decisions**: deferring inconvenient defects to "post-go-live" without explicit stakeholder agreement and documentation risks accumulating unaddressed risk that surfaces unexpectedly after go-live
- **Not tracking defect trends and metrics**: relying solely on individual defect status without aggregate trend visibility makes it difficult to make informed go/no-go decisions at test phase gates or anticipate resolution bottlenecks before they become critical

**Related Topics**

- Test Strategy and Test Planning
- System Integration Testing
- User Acceptance Testing
- Regression Testing
- Root Cause Analysis (RCA) and the 5 Whys
- Requirements Traceability Matrix (RTM) Design
- Release and Change Management Governance