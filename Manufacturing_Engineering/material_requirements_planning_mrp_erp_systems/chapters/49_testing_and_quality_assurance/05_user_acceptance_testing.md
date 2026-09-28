## User Acceptance Testing


### Overview

User Acceptance Testing (UAT) is the test phase where actual business users — not testers or technical staff — validate that the MRP/ERP system correctly supports their real-world business processes and meets documented requirements. UAT represents the final functional validation gate before go-live, shifting the testing perspective from "does the system work as technically specified" (validated in earlier phases) to "does the system work as the business actually needs."

### UAT's Position in the Test Lifecycle

```mermaid
flowchart LR
    A[Unit/Configuration<br/>Testing] --> B[String/E2E<br/>Scenario Testing]
    B --> C[System Integration<br/>Testing - SIT]
    C --> D[User Acceptance<br/>Testing - UAT]
    D --> E[Performance Testing /<br/>Final Readiness]
    E --> F[Go-Live]
```

**Key Points**

- By the time UAT begins, technical correctness (configuration accuracy, interface reliability, data transformation) should already be substantially validated by prior test phases — UAT is not intended to be where basic technical defects are first discovered, since this wastes limited business user time and undermines confidence in the system
- UAT's distinguishing characteristic is that it is **executed by business process owners and end users**, bringing tacit business knowledge and real-world judgment that technical testers may lack — a business user may recognize that a technically "correct" output is nonetheless operationally impractical or inconsistent with how the business actually functions
- UAT is typically a **formal, documented sign-off gate**: successful completion and business stakeholder approval is often a contractual or governance prerequisite for proceeding to go-live

### UAT Objectives

**Key Points**

- **Business process validation**: confirming the system supports actual day-to-day business operations end-to-end, not just individual technical transactions
- **Requirements confirmation**: verifying the delivered system matches documented business requirements, surfacing any gaps between what was specified and what was actually built/configured
- **Usability and operational fit**: assessing whether the system is practically usable by the people who will operate it daily — screen navigation, report clarity, workflow efficiency — beyond pure functional correctness
- **Building user confidence and readiness**: UAT serves a dual purpose beyond defect detection — it is often users' first substantial hands-on exposure to the new system, contributing directly to change management and go-live readiness

### UAT Planning

#### Defining UAT Scope and Scenarios

```mermaid
flowchart TD
    A[Business Process<br/>Requirements] --> B[Translate into<br/>UAT Scenarios]
    B --> C[Prioritize by<br/>Business Criticality]
    C --> D[Assign Business<br/>Users to Scenarios]
    D --> E[Schedule UAT<br/>Execution Window]
    E --> F[Define Sign-Off<br/>Criteria]
```

**Key Points**

- UAT scenarios should be written in **business language**, describing the process from the user's operational perspective (e.g., "process a rush customer order with expedited shipping") rather than technical system steps
- Scenario prioritization should align with **business risk and process criticality**: core, high-volume processes (order entry, production execution, invoicing) warrant more thorough UAT coverage than infrequent, lower-impact processes
- Selecting the right **business user participants** matters significantly: participants should be representative of actual future system users (not just process experts or project team members who may have unrepresentative familiarity with the system) to surface realistic usability and process-fit issues

#### UAT Test Case / Scenario Design

**Key Points**

- UAT scenarios typically build directly on the string/end-to-end scenarios validated in earlier phases, but are re-executed by business users with an emphasis on **business outcome correctness and practical usability**, rather than technical mechanics
- Scenarios should reflect **realistic business situations**, including common exceptions and variants the business regularly encounters (not just idealized standard-path transactions)
- Test scripts for UAT should provide sufficient structure to guide execution and enable consistent defect capture, while allowing enough flexibility for business users to explore and validate using their own operational judgment — overly rigid, purely prescriptive scripts can suppress the very tacit-knowledge-based feedback UAT is designed to elicit

### UAT Environment and Data

**Key Points**

- UAT environments should closely mirror production configuration, since users forming their go-live confidence and readiness assessment based on UAT need that experience to be representative
- **Production-like test data** (realistic volume, variety, and business scenarios, appropriately masked for sensitive fields) improves the realism and value of UAT feedback compared to artificially simple test data
- Environment stability during the UAT window is particularly important: mid-cycle configuration changes or environment instability can invalidate in-progress user testing and erode business user confidence in the process

### UAT Execution

```mermaid
flowchart LR
    A[Business User Executes<br/>Scenario] --> B{Outcome Matches<br/>Business Expectation?}
    B -->|Yes| C[Mark Scenario<br/>Passed/Accepted]
    B -->|No| D[Log Defect or<br/>Feedback Item]
    D --> E{Defect or<br/>Requirement Gap?}
    E -->|Defect| F[Route to Development<br/>Team for Fix]
    E -->|Requirement Gap| G[Route to Business Analysis<br/>for Clarification/Change Request]
    F --> H[Retest]
    G --> H
```

**Key Points**

- UAT execution requires active facilitation: a UAT coordinator or test lead should support business users, capture feedback consistently, and triage issues in real time to keep the cycle on schedule
- **Distinguishing defects from requirement gaps** is an important triage step unique to UAT: a "failure" in UAT may indicate a genuine system defect, or it may reveal a previously undocumented or misunderstood business requirement — these require different resolution paths (bug fix vs scope/requirements discussion)
- **Structured feedback capture**: beyond formal pass/fail results, UAT should capture qualitative usability feedback, since this input is often unique to this test phase and valuable for refining training materials, documentation, and minor UX improvements before go-live

### UAT Defect Triage Considerations

**Key Points**

- UAT defects should be triaged with the same severity/priority framework used in earlier test phases, but often carry additional urgency given the proximity to go-live
- Not every UAT finding warrants a pre-go-live fix: some issues may be appropriately deferred to a post-go-live enhancement backlog if they are low-severity and do not block core business operation — this requires clear governance and stakeholder agreement to avoid indefinitely delaying go-live over minor issues
- **Scope creep risk**: UAT can surface legitimate new requirements or "nice-to-have" requests from business users; a disciplined change control process is needed to evaluate these against project scope, timeline, and budget rather than informally expanding scope during UAT execution

### UAT Sign-Off

**Key Points**

- Formal sign-off typically requires documented business stakeholder approval, confirming that UAT scenarios were executed, results reviewed, and the system is accepted as meeting business requirements (with any agreed-upon deferred items explicitly documented)
- **Sign-off criteria** should be defined in advance (as part of test strategy — see Test Strategy and Test Planning) rather than negotiated informally under go-live schedule pressure, which risks inconsistent or rushed acceptance decisions
- Common sign-off criteria: a defined percentage of UAT scenarios passed (e.g., 95%+), no open Critical or High severity defects, and explicit stakeholder agreement on the disposition of any remaining open items

### Change Management and UAT

**Key Points**

- UAT often serves as a **de facto change management milestone**: it is frequently the first time a broad set of actual end users interact meaningfully with the new system, making it a critical input to training material refinement and go-live readiness assessment beyond pure defect detection
- Positive UAT experiences (well-facilitated, realistic scenarios, responsive defect resolution) contribute meaningfully to user confidence and organizational buy-in ahead of go-live; conversely, a poorly organized or overly defect-ridden UAT cycle can undermine stakeholder confidence even if underlying defects are eventually resolved
- Feedback gathered during UAT frequently informs **training material and documentation updates**, since business users' points of confusion during UAT often predict where broader end-user populations will struggle post-go-live

### Comparative Summary: UAT vs Prior Test Phases

| Dimension | SIT | UAT |
| --- | --- | --- |
| Primary executor | QA/technical testers | Business users/process owners |
| Primary focus | Technical integration correctness | Business process and requirement fit |
| Defect type surfaced | Interface, data, connectivity issues | Requirement gaps, usability issues, business logic mismatches |
| Environment maturity expected | Stabilizing | Should be stable and production-like |
| Typical outcome | Technical readiness confirmation | Formal business sign-off for go-live |

### Common Pitfalls

- **Conducting UAT before SIT defects are resolved**: exposing business users to basic technical integration failures wastes their limited time and damages confidence in the system unnecessarily
- **Unrepresentative UAT participants**: using only project team members or subject matter experts (rather than actual future end users) risks missing usability and process-fit issues that a broader, more representative user base would surface
- **Overly rigid UAT scripts**: scripts so prescriptive that business users cannot apply their own judgment or explore natural variations suppress the tacit-knowledge-based feedback UAT is specifically designed to capture
- **No clear process for distinguishing defects from requirement gaps**: treating every UAT finding as a simple bug report, without a distinct path for legitimate requirement clarification or scope discussion, causes confusion and delayed resolution
- **Underestimating business user time commitment**: UAT requires substantial, often full-time, commitment from business users who also have ongoing operational responsibilities; insufficient planning for this commitment is a frequent and significant project risk
- **Allowing scope creep without governance**: treating every UAT-surfaced enhancement request as an immediate requirement, rather than routing it through proper change control, risks uncontrolled schedule and budget impact

**Related Topics**

- Test Strategy and Test Planning
- System Integration Testing
- Change Management and Training Program Design
- Defect Triage and Severity/Priority Classification
- Requirements Traceability Matrix (RTM) Design
- Go-Live Readiness Assessment Criteria
- Post-Go-Live Support and Hypercare Planning