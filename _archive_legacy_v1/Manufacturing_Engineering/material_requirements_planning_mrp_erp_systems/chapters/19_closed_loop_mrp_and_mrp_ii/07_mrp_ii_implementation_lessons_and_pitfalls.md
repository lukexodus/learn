## MRP II Implementation Lessons and Pitfalls


### Definition and Purpose

MRP II implementation is widely recognized in operations management practice as a socio-technical undertaking — one where the technology (software, database, calculation logic) is often the easier half of the project, while organizational, data, and behavioral change represent the harder and more failure-prone half. This topic synthesizes the recurring lessons and pitfalls documented across decades of MRP II/ERP implementation experience, most notably formalized through the Oliver Wight "Proven Path" methodology and the ABCD Checklist's emphasis on distinguishing genuine process transformation from mere software installation.

### The Core Implementation Lesson: Technology Is Necessary But Not Sufficient

**Key Points**

- Installing MRP II software creates the *capability* for closed-loop, integrated planning, but does not by itself produce the behavioral and data disciplines required to use that capability effectively
- The Class A/B/C/D classification framework exists precisely because many organizations achieve full software installation (technically complete) while remaining at Class C or D performance (process/behavior incomplete)
- Successful implementations treat MRP II as a business transformation program with a technology component, not a technology project with business implications

```mermaid
flowchart TD
    A[Software/Technology Implementation] --> B{Sufficient for Success?}
    B -->|No, alone| C[Class C/D: System Installed, Not Effectively Used]
    A --> D[+ Data Integrity Discipline]
    A --> E[+ Process Redesign]
    A --> F[+ Organizational/Behavioral Change]
    A --> G[+ Executive Sponsorship]
    D --> H[Class A: Integrated, Sustained Performance]
    E --> H
    F --> H
    G --> H
```

### Pitfall Category 1: Data Integrity Failures

**Key Points**

- MRP's entire calculation logic (gross-to-net requirements, time-phasing) depends on accurate BOM, inventory, and lead time master data; inaccurate data produces confidently wrong plans rather than obviously wrong ones, which is more dangerous because planners may trust incorrect output
- Inventory record accuracy is one of the most common initial failure points — organizations frequently discover on-hand balances, location data, or BOM structures are significantly less accurate than assumed once formal measurement begins
- Bill of Materials errors (missing components, incorrect quantities-per, stale engineering revisions) propagate directly into incorrect MRP netting at every level below the error
- Lead time master data is often set once at initial implementation and never systematically updated based on actual performance feedback, causing planning accuracy to degrade over time even after a technically successful go-live

**Lesson**: Data accuracy must be measured, targeted, and sustained as an ongoing discipline (cycle counting programs, BOM audit procedures) rather than treated as a one-time data cleanup task performed only before go-live.

### Pitfall Category 2: Treating Implementation as an IT Project

**Key Points**

- When MRP II/ERP implementation is led primarily by IT with limited operations, sales, and finance ownership, the resulting system often reflects technical completeness without matching the actual planning processes the business needs to run
- Cross-functional integration (the "one set of numbers" principle) requires sales, manufacturing, and finance to jointly define and commit to shared planning processes — a business process design exercise, not a software configuration exercise
- Organizations that under-invest in business process redesign alongside the technology implementation frequently end up automating pre-existing dysfunctional processes rather than improving them

**Lesson**: Executive and cross-functional business ownership of the implementation, with IT in a supporting/enabling role, is a recurring differentiator between successful and unsuccessful implementations.

### Pitfall Category 3: Insufficient Education and Training

**Key Points**

- MRP II's logic (time-phasing, netting, lead time offsetting, exception-based management) is often unintuitive to planners accustomed to simpler reorder-point or intuition-based methods
- Without adequate education, planners may not trust or correctly interpret system-generated action messages, reverting to manual spreadsheet-based planning that runs parallel to (and inconsistent with) the system
- The Oliver Wight Proven Path explicitly places "Education and Training" as a distinct early phase, reflecting the recognized need for organization-wide understanding before process redesign and go-live, not just end-user training on screen navigation

**Lesson**: Training must cover the underlying planning logic and philosophy (why the system recommends what it recommends), not merely transactional "how to click" instruction, so that planners can exercise appropriate judgment when reviewing exception messages.

### Pitfall Category 4: Lack of Executive Sponsorship and Sustained Commitment

**Key Points**

- Case studies of successful Class A implementations consistently emphasize senior leadership setting explicit performance targets and personally championing the initiative over a sustained multi-year period, not treating it as a delegated IT initiative
- Without visible executive commitment, cross-functional friction (e.g., sales resisting production constraints, manufacturing resisting demand volatility) tends to resurface and undermine the integrated planning process
- Sustained performance (the "consistently attaining" requirement in Class A criteria) requires ongoing management attention after go-live, not just a successful initial launch

**Lesson**: Executive sponsorship must be sustained through the full multi-year maturation period, not concentrated only at project kickoff.

### Pitfall Category 5: Skipping or Rushing Capacity Validation

**Key Points**

- Organizations sometimes implement MRP for material planning while neglecting Capacity Requirements Planning (CRP) and Rough-Cut Capacity Planning (RCCP), effectively reverting to open-loop behavior despite having "closed loop" software capability available
- This produces materially feasible but capacity-infeasible plans — the system recommends orders assuming infinite capacity, and the resulting schedule cannot actually be executed on the shop floor
- Skipping capacity validation is often a scope-reduction decision made under implementation time pressure, without recognizing that it undermines the fundamental value proposition of closed-loop planning

**Lesson**: Capacity feedback loops (RCCP, CRP) are not optional enhancements to MRP II — omitting them reverts the system to the fundamental limitations of basic open-loop MRP regardless of what the software is technically capable of.

### Pitfall Category 6: Action Message Fatigue and Poor Exception Management

**Key Points**

- Poorly tuned system parameters (overly sensitive rescheduling logic, unrealistic time fences) generate excessive volumes of action messages, overwhelming planners
- When planners cannot process the message volume, they tend to ignore messages wholesale, defeating the purpose of exception-based management and potentially masking genuinely critical exceptions
- This is frequently a parameter-tuning and change-management issue discovered only after go-live under real transaction volumes, rather than something fully anticipated during design

**Lesson**: Exception message volume and relevance should be actively monitored and tuned post-go-live, treating this as an ongoing system health metric rather than a one-time configuration task.

### Pitfall Category 7: Parallel/Shadow Systems Undermining the "One Set of Numbers" Principle

**Key Points**

- When planners or finance don't fully trust the new system (often due to unresolved data integrity or training gaps), they frequently maintain parallel spreadsheets as a "real" plan, defeating MRP II's core integration value
- This creates two competing versions of the plan, actively working against the reconciliation and feedback mechanisms the system is designed to provide
- Shadow systems are a symptom rather than a root cause — they typically emerge from unresolved trust issues stemming from earlier data quality, training, or change management gaps

**Lesson**: The persistence of shadow spreadsheet planning after go-live is a reliable diagnostic signal that underlying trust/data/training issues remain unresolved, and should trigger investigation rather than being tolerated as a workaround.

### Pitfall Category 8: Underestimating the Time Required for Sustained Class A Performance

**Key Points**

- Documented implementations show significant multi-month to multi-year timeframes to progress from initial (often poor, in the 5-60% range) performance to sustained Class A-level (95%+) performance across key metrics
- Organizations that treat go-live as the finish line, rather than the starting point of a sustained improvement and measurement discipline, tend to see initial gains erode over time
- The Proven Path's structure (assessment → education → process design → implementation → sustained measurement) explicitly treats post-go-live measurement and continuous improvement as an ongoing phase, not a project closeout milestone

**Lesson**: Implementation success should be measured by sustained performance over an extended period, not by go-live completion or short-term post-launch metrics alone.

### Consolidated Implementation Success Framework

```mermaid
flowchart TD
    A[Assessment: Baseline KPIs vs. Target] --> B[Executive Sponsorship Secured]
    B --> C[Education and Training - Organization-Wide]
    C --> D[Cross-Functional Process Design]
    D --> E[Data Integrity Program: BOM, Inventory, Lead Times]
    E --> F[Full Closed-Loop Implementation incl. CRP/RCCP]
    F --> G[Go-Live]
    G --> H[Exception Message Tuning]
    H --> I[Sustained KPI Measurement]
    I -->|Below Target| J[Root Cause Analysis & Correction]
    J --> I
    I -->|Sustained 95%+| K[Class A Performance Achieved]
```

### Example

**Scenario**: A mid-sized discrete manufacturer implements an MRP II/ERP system over 9 months, achieving technical go-live on schedule with all modules (MPS, MRP, CRP, financial integration) configured. Six months post-go-live, the following issues emerge:

1. **Data integrity gap discovered**: A post-go-live inventory accuracy audit reveals only 78% record accuracy, far below the required threshold for reliable MRP netting — the initial data cleanup before go-live was insufficient and no ongoing cycle counting program was established
2. **Shadow planning persists**: Planners, distrustful of MRP output due to the data accuracy issue, continue maintaining parallel spreadsheets, meaning the "one set of numbers" principle is not actually operating despite the system being technically live
3. **Capacity feedback bypassed**: To meet the original go-live timeline, CRP was descoped and deferred to "phase 2," meaning MRP continues generating planned orders without validating detailed work-center capacity — production schedules are frequently infeasible, causing expediting and firefighting that further erodes planner trust in the system
4. **Root cause diagnosis**: Leadership commissions an assessment (mirroring the ABCD Checklist approach) and identifies that the implementation, while technically complete, is operating at approximately Class C/D maturity — the software capability exists, but data integrity, capacity validation, and cross-functional trust deficits prevent the closed-loop benefits from being realized
5. **Corrective path**: The organization launches a dedicated cycle-counting program to systematically drive inventory accuracy toward the 95%+ threshold, completes the deferred CRP implementation, and institutes weekly exception-message review meetings to rebuild planner confidence in system output — treating this as a renewed Proven Path cycle rather than abandoning the original implementation

[Inference] This scenario synthesizes commonly documented implementation failure patterns into a composite illustrative example; specific timelines, percentages, and root causes vary substantially across real implementations and should not be read as predictive of any particular organization's experience.

### Common Pitfalls (Summary)

**Key Points**

- Treating go-live as project completion rather than the start of a sustained performance-improvement discipline
- Under-resourcing data integrity (inventory accuracy, BOM accuracy, lead time accuracy) both before and after go-live
- Descoping capacity validation (CRP/RCCP) under implementation time pressure, reverting to open-loop behavior
- Insufficient organization-wide education on planning logic and philosophy, not just system navigation
- Allowing shadow spreadsheet systems to persist post-go-live without diagnosing the underlying trust/data issue driving them
- Under-investing in cross-functional process design relative to technical system configuration
- Lacking sustained, visible executive sponsorship through the full multi-year maturation period

**Next Steps**

- Oliver Wight ABCD Checklist and Class A Performance
- Closed Loop MRP Feedback Mechanisms
- Inventory Record Accuracy and Cycle Counting
- MRP II Modules and Scope
- Change Management in ERP/MRP II Implementations
- Master Data Governance for Manufacturing Systems
- Sales & Operations Planning (S&OP) Process Design