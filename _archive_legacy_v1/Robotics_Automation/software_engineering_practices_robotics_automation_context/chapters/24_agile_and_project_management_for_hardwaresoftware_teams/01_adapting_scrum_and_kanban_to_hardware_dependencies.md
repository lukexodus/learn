## Adapting Scrum and Kanban to Hardware Dependencies


### Overview

Adapting Scrum and Kanban to hardware dependencies addresses how agile process frameworks — originally designed for software-only teams where work items are largely independent and reversible — must be modified when a team's work is coupled to physical constraints: long lead times for components, shared physical test rigs, irreversible fabrication steps, and hardware iteration cycles that are orders of magnitude slower than a software deploy cycle. Applying these frameworks unmodified to hardware-coupled teams tends to produce process friction, since the core assumptions underlying sprint planning and flow-based work visualization do not hold when a task's completion depends on a part that has not yet arrived.

### Why Standard Agile Assumptions Break Down

**Key Points**

- **Sprint-length mismatch**: A typical two-week software sprint assumes a task can be started, worked, and completed within that window; a hardware task blocked on a six-week component lead time cannot be meaningfully sprint-planned the same way.
- **Irreversibility of physical work**: Software work can generally be redone or reverted cheaply; a machined part cut incorrectly, a PCB fabricated with a design flaw, or a physical assembly step performed out of sequence can represent unrecoverable cost and time loss, changing the risk calculus around iteration speed.
- **Shared, scarce physical resources**: A hardware-in-the-loop test rig, a single prototype unit, or specialized lab equipment is a shared, contended resource in a way that a software team's CI infrastructure typically is not, since physical resources cannot be trivially scaled by provisioning more instances.
- **Cross-team dependency chains**: A robotics feature often depends on mechanical design, electrical design, firmware, and application software being ready simultaneously, creating dependency chains across teams operating on different cadences that a single team's sprint board does not naturally represent.
- **Uncertain estimation for novel hardware work**: Estimating hardware task duration is often more uncertain than software estimation because physical fabrication, supplier lead times, and first-time integration issues introduce variability that a team's own velocity history may not capture, especially for genuinely novel hardware.

### Adapting Scrum for Hardware-Coupled Teams

**Key Points**

- **Decoupling sprint cadence from hardware lead time**: Rather than forcing a hardware task into a single sprint, some teams treat sprints as checkpoints for software/firmware-side progress while hardware procurement and fabrication run on their own longer timeline, tracked separately but reviewed at the same sprint boundary.
- **Hardware-readiness gating in sprint planning**: A task requiring a specific physical component or test rig slot is only pulled into a sprint once its hardware dependency is confirmed available, rather than being planned optimistically and discovered blocked mid-sprint.
- **Separate backlogs for hardware-blocked and software-only work**: Maintaining a distinct backlog category for work blocked on external hardware lead time allows the team to continue planning software-only work at normal sprint cadence without hardware delays stalling the entire sprint's throughput.
- **Extended or hybrid sprint lengths**: Some hardware-coupled teams adopt longer sprint lengths (three to four weeks) or hybrid cadences — shorter sprints for software-only work nested within a longer hardware-milestone cadence — rather than forcing a single sprint length across fundamentally different work types.

**Example** — a hybrid cadence structure:

```mermaid
gantt
    title Hybrid Sprint and Hardware Milestone Cadence
    dateFormat YYYY-MM-DD
    section Software Sprints
    Sprint 12 (2wk) :s12, 2026-09-01, 14d
    Sprint 13 (2wk) :s13, after s12, 14d
    Sprint 14 (2wk) :s14, after s13, 14d
    section Hardware Milestone
    RevC PCB Fabrication :h1, 2026-09-01, 28d
    RevC Assembly + Bring-up :h2, after h1, 14d
    Integration Sprint :h3, after h2, 14d
```

### Adapting Kanban for Hardware-Coupled Teams

Kanban's flow-based, pull-oriented model often adapts more naturally to hardware dependencies than fixed-length sprints, since it does not require forcing hardware work into artificial time boxes, but still requires modification to represent physical constraints accurately.

**Key Points**

- **Explicit "blocked on hardware" swimlane or state**: Rather than allowing a hardware-dependent card to sit ambiguously in an "in progress" column, an explicit blocked state with the specific hardware dependency noted makes the constraint visible to the whole team and prevents false signals about work-in-progress capacity.
- **Physical resource lanes**: For teams sharing scarce physical resources (a HIL rig, a single prototype unit), a dedicated swimlane or resource-allocation board tracks which task currently holds the resource and what is queued behind it, extending the standard Kanban board with a physical-resource dimension software-only Kanban does not need.
- **WIP limits calibrated to physical constraints**: Work-in-progress limits on hardware-dependent columns may need to be set lower than software-only columns, reflecting genuine physical throughput constraints (e.g., only one unit can occupy the test rig at a time) rather than an arbitrary process choice.
- **Class-of-service differentiation**: Distinguishing between software-only tasks (fast, flexible cadence) and hardware-coupled tasks (long lead time, higher cost of delay once started) as different classes of service on the same board, each with different expedite and prioritization rules.

**Example** — a Kanban board structure reflecting hardware dependency states:

```mermaid
flowchart LR
    A[Backlog] --> B[Ready - Hardware Confirmed]
    A --> C[Blocked - Awaiting Component]
    C -->|Component Arrives| B
    B --> D[In Progress - Software/Firmware]
    D --> E[Ready for HIL Rig]
    E --> F[On HIL Rig - WIP Limit 1]
    F --> G[Integration Review]
    G --> H[Done]
```

### Cross-Team Dependency Management

Because hardware-coupled robotics work typically spans mechanical, electrical, firmware, and application software teams operating on different cadences, explicit dependency-management practices are needed beyond what a single team's sprint or Kanban board captures:

- **Dependency mapping at the program level**: Maintaining a program-level view (sometimes a Program Increment board in scaled agile frameworks, or a simpler cross-team dependency chart) showing which team's deliverable blocks which other team's work, reviewed at a cadence coarser than individual team sprints.
- **Milestone-based synchronization points**: Defining shared integration milestones (e.g., "RevC hardware bring-up complete") that multiple teams plan toward jointly, rather than assuming independent team-level planning will naturally align.
- **Early interface freezing**: Given long hardware lead times, teams often freeze interface contracts (electrical pinouts, communication protocols) earlier and more rigidly than a pure-software team would freeze an API, since a late interface change on the hardware side can invalidate an already-fabricated component.

### Estimation and Planning Adjustments

**Key Points**

- **Separate estimation models for hardware and software tasks**: Applying standard software estimation techniques (story points based on team velocity) directly to hardware tasks often produces poor estimates, since hardware task duration is frequently dominated by external lead time and first-time integration uncertainty rather than pure engineering effort.
- **Buffer allocation for hardware uncertainty**: Deliberately building schedule buffer around hardware-dependent milestones, reflecting the empirically higher variance of physical fabrication and integration timelines compared to software-only estimation variance.
- **Risk-adjusted prioritization**: Prioritizing early validation of the highest-uncertainty hardware dependencies first, since discovering a hardware integration problem late in a program is typically far more costly to correct than discovering it early, a variant of the general agile principle of tackling highest-risk items first applied specifically to physical risk.

### Retrospective Adaptations

Hardware-coupled team retrospectives often benefit from explicitly separating discussion of software-process issues from hardware-dependency issues, since the corrective actions available differ substantially — a software process issue might be addressed through a team practice change, while a hardware dependency issue (e.g., a supplier lead-time surprise) may require a procurement or design decision outside the immediate team's control, and conflating the two in a single retrospective can lead to proposed action items that do not match the actual root cause category.

[Inference] Teams new to hardware-coupled development commonly underestimate how much of their apparent process friction stems from applying software-native agile assumptions to physical constraints rather than from genuine team dysfunction, since the framework mismatch can visually resemble poor sprint execution (frequent carryover, blocked tasks) even when the underlying software-side execution is sound.

### Common Anti-Patterns

- **Forcing hardware tasks into fixed sprint boxes**: Planning a hardware-dependent task as if it will complete within a standard sprint length, leading to repeated carryover and a demoralizing pattern of missed sprint commitments that reflects a planning mismatch rather than a team performance problem.
- **Invisible hardware blocking**: Allowing hardware-blocked work to sit in an ambiguous "in progress" state rather than an explicit blocked state, obscuring true team capacity and creating false signals in velocity or flow metrics.
- **Uniform WIP limits across physical and software work**: Applying the same work-in-progress limits to hardware-dependent and software-only board columns, ignoring genuine physical throughput constraints such as single-unit test rig availability.
- **Treating cross-team hardware dependencies as a single team's planning problem**: Failing to establish program-level dependency visibility, leading to a team discovering a blocking dependency on another team's deliverable only after their own sprint has already begun.

**Related Topics**

- Interface Control Documents and early interface freezing practices
- Hardware-in-the-loop (HIL) testing infrastructure and shared resource scheduling
- DevOps culture applied to hardware-coupled teams
- Configuration management for firmware and parameter versioning
- Risk-adjusted prioritization and program-level dependency mapping
- Retrospective facilitation for cross-functional hardware/software teams