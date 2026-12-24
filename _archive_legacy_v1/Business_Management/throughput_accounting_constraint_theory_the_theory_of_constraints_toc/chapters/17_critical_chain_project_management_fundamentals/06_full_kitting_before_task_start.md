## Full Kitting Before Task Start

### Overview

Full kitting is the Critical Chain Project Management (CCPM) practice of ensuring that every prerequisite an assigned resource needs to complete a task — materials, information, approvals, access, equipment, and completed predecessor deliverables — is fully assembled and verified available *before* that task is allowed to formally begin, rather than allowing work to start with some prerequisites still pending. The term is borrowed by analogy from manufacturing "kitting," where all parts needed for an assembly operation are gathered into a single kit prior to the operation starting, and is applied in CCPM as a discipline specifically intended to prevent tasks from consuming critical chain time while stalled on missing inputs.

### The Problem Full Kitting Addresses

**Key Points**

- A task that starts without all its prerequisites in place frequently does not actually make productive progress during the period it is nominally "in progress" — instead, the resource works partially, then stalls waiting on a missing input, then resumes once the input arrives, consuming elapsed schedule time without corresponding productive effort.
- This stalled time is particularly damaging on the critical chain, because any elapsed delay on a critical chain task consumes Project Buffer even when the delay's root cause (a missing input) had nothing to do with the actual technical difficulty of the task itself.
- Starting a task prematurely can also create a false signal of progress: a task reported as "started" may appear on-track in status reporting even though it is effectively blocked, obscuring the real state of the project from anyone monitoring buffer consumption or critical chain progress.
- [Inference] Because CCPM's relay-race work ethic asks resources to begin critical chain tasks immediately upon becoming available and work them to completion without interruption, an unkitted task directly undermines that discipline — a resource cannot sustain focused, uninterrupted execution on a task that is missing inputs it needs partway through.

### What "Full Kitting" Requires

**Key Points**

- A task is considered fully kitted only when every element required for the assigned resource to work the task from start to finish without external interruption has been verified present, not merely requested or assumed to be forthcoming.
- Common categories of prerequisites checked during kitting include: physical materials or components; required information, specifications, or design documents; necessary approvals, sign-offs, or regulatory clearances; access to required systems, facilities, or equipment; and completed, quality-verified outputs from predecessor tasks (not merely predecessor tasks marked "complete" in a status system, but genuinely usable deliverables).
- Kitting verification is typically performed by a role distinct from the resource who will execute the task — often a project or resource coordinator — specifically so the check is not subject to the same optimism bias that can affect a resource eager to begin (or report starting) their assigned work.
- A kitting check is generally performed with enough lead time before the task's scheduled start that any missing item can be resolved *before* the critical chain reaches that task, rather than discovered only at the moment the task is due to begin.

**Example**

Before a "Install control panel firmware" task on a critical chain is allowed to start, a kitting check might verify: the firmware build has passed QA sign-off (not merely "development complete"), the target hardware units have arrived and passed incoming inspection, the technician has current facility access credentials, the installation procedure document reflects the latest revision, and any required safety or regulatory sign-off has been obtained. If the firmware QA sign-off is still pending, the task is held — not started at partial readiness — and the gap is escalated for resolution before the critical chain reaches that point.

### Kitting Verification Flow

```mermaid
flowchart TD
    A[Task approaches
on critical chain] --> B[Kitting check performed
by coordinator, not executor]
    B --> C{All prerequisites
verified present?}
    C -- No --> D[Task held
gap escalated for resolution]
    D --> E[Prerequisite resolved]
    E --> B
    C -- Yes --> F[Task formally released
to resource]
    F --> G[Relay-race execution:
uninterrupted work to completion]
```

### Timing of Kitting Relative to the Schedule

**Key Points**

- Kitting is deliberately performed with lead time ahead of a task's scheduled start — often timed to align with the same advance-notice window used for Resource Buffer alerts — so that both the resource and the task's material/informational prerequisites are simultaneously confirmed ready.
- This creates a natural coordination point between two distinct CCPM mechanisms: the Resource Buffer ensures the *person* is available at the right time, while full kitting ensures the *inputs* are available at the right time — both addressing readiness gaps that pure schedule-logic (task duration and dependency sequencing alone) does not capture.
- A task should not be marked as "ready to start" on the schedule until kitting is confirmed complete; conflating "scheduled start date reached" with "actually ready to start" reintroduces exactly the stalled-task risk full kitting is designed to prevent.

### Full Kitting as a Cultural and Process Discipline

**Key Points**

- Full kitting requires organizational commitment to *not* start visible work early for the sake of appearing responsive or productive — a discipline that can run counter to instincts favoring early starts, and is one of the more behaviorally demanding aspects of CCPM adoption.
- Because kitting failures are often diagnosable in advance (a missing approval, an incomplete predecessor deliverable, a component still in transit), a mature kitting process functions as an early-warning system for the project overall, surfacing supply, information, or approval bottlenecks before they consume schedule time rather than after.
- [Unverified] The specific lead-time window used for kitting checks (how many days ahead of scheduled start a check is performed) is generally treated as an implementation-specific parameter tuned to the organization's typical procurement, approval, or information-gathering cycle times, rather than a fixed universal figure prescribed by CCPM methodology.

### Full Kitting versus Premature Start: Comparison

| Aspect | Task Started Without Full Kitting | Task Started Only After Full Kitting |
| --- | --- | --- |
| Apparent progress reporting | May show as "in progress" while actually stalled | Accurately reflects genuine, uninterrupted progress |
| Buffer consumption risk | Elapsed time consumed by stalls unrelated to task difficulty | Buffer consumption reflects actual task variability |
| Visibility of upstream problems | Often discovered only when the resource hits the gap mid-task | Discovered and escalated before critical chain impact |
| Compatibility with relay-race execution | Undermined — work cannot proceed uninterrupted | Supported — resource can work to completion without external blocks |
| Root-cause traceability of delay | Obscured (delay attributed to the task itself) | Clear (delay attributed to the specific missing prerequisite) |

**Conclusion**

Full kitting is a preventive discipline rather than a reactive one: it shifts the discovery of missing prerequisites to a point before they can consume critical chain schedule time, aligning with CCPM's broader philosophy of protecting the project's committed due date through structural safeguards rather than relying on individual task-level diligence alone. Paired with Resource Buffers (which ensure the *person* is ready) and the relay-race work ethic (which requires uninterrupted execution once started), full kitting closes the remaining gap of ensuring the *inputs* are ready — together addressing the three distinct readiness dimensions (person, inputs, and sequencing) a critical chain task depends on.

**Related Topics**

- Resource Contention and Multitasking Problems
- Project Buffers, Feeding Buffers, and Resource Buffers
- Relay-Race Work Ethic and Task Handoff Discipline in CCPM
- Student Syndrome and Parkinson's Law in Estimating
- Buffer Management and Buffer Status Zones (Red/Yellow/Green)
- Early-Warning Signal Design in Project Execution Monitoring