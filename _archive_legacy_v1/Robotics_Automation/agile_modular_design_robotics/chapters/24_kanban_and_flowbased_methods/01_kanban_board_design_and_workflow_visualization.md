## Kanban Board Design and Workflow Visualization


### Overview

A Kanban board is the central visual artifact of the Kanban method, representing the flow of work items through a series of defined stages from initiation to completion. Unlike Scrum's Sprint-based, timeboxed structure, Kanban is a continuous-flow method with no prescribed iteration length — work items move through the board individually as capacity allows, rather than being batched into fixed-duration cycles. Effective board design is foundational to Kanban's core mechanisms (visualizing flow, limiting work in progress, and managing flow), since the board is both the primary communication tool and the data source for the flow metrics that drive process improvement.

### Core Purpose of Visualization

**Key Points**

- The foundational Kanban practice of "visualize the workflow" exists to make otherwise invisible knowledge work tangible — while physical manufacturing work is inherently visible (a part sitting on a shop floor is observably present), software and knowledge work has no natural physical form, so a board makes work status, bottlenecks, and blockers visible to the entire team and stakeholders.
- Visualization serves a diagnostic function beyond simple status tracking: a well-designed board reveals where work is accumulating (a bottleneck), where work sits idle waiting for the next stage, and how work items of different types or sizes move differently through the same process.

### Basic Board Structure

#### Columns Representing Workflow Stages

A minimal Kanban board consists of columns representing the sequential stages a work item passes through, typically including at minimum a "To Do," "In Progress," and "Done" structure, though real-world boards typically use a more granulated set of stages reflecting the team's actual process.

```mermaid
flowchart LR
    A[Backlog] --> B[Ready]
    B --> C[In Analysis/Design]
    C --> D[In Development]
    D --> E[In Review/Test]
    E --> F[Ready for Release]
    F --> G[Done]
```

**Key Points**

- Column granularity should reflect genuinely distinct stages in the team's actual workflow, not an arbitrary subdivision — a stage should exist as its own column when work sitting at that stage represents a meaningfully different state (e.g., "waiting for stakeholder sign-off" is a distinct and useful state to visualize separately from "actively being coded"), rather than splitting columns simply to have more of them.
- Columns are often split into two sub-columns per stage — an "active" sub-column and a "done/waiting" sub-column — to distinguish work someone is actively pulling forward from work that has completed one stage but is queued waiting to be pulled into the next, since this distinction is often where hidden bottlenecks actually accumulate.

#### Cards Representing Work Items

- Each work item is represented by a card (physical or digital) that moves across the board from left to right as it progresses through the workflow stages.
- Cards typically display key information at a glance: a brief title/description, an assignee (if applicable), a size/estimate, a work item type indicator (often via color-coding), and any relevant due date or aging indicator.

### Swimlanes: Adding a Second Dimension

**Key Points**

- Swimlanes are horizontal rows layered across the board's columns, typically used to separate different classes of work (e.g., feature work vs. bug fixes vs. technical debt), different teams or workstreams sharing a single board, or different priority tiers requiring visually distinct handling.
- A common swimlane pattern reserves a dedicated top lane for "expedite" or urgent items that bypass normal prioritization, making it immediately visually apparent when urgent work is present and how much of it is competing with regular flow.
- **[Inference]** Overuse of swimlanes can undermine the board's core value of simple, at-a-glance visualization — a board fragmented into many narrow swimlanes for many work-item categories can become harder to read at a glance than one with fewer, more meaningful lanes, so swimlane structure should be driven by genuinely useful visual distinctions rather than an attempt to categorize every possible work dimension.

### Work-in-Progress (WIP) Limits

#### Purpose

**Key Points**

- WIP limits cap the number of items allowed in a given column (or stage) at any one time, and are one of Kanban's most distinctive practices relative to other flow-visualization approaches — a board without WIP limits is a status board, while a board with enforced WIP limits actively manages flow.
- The underlying rationale draws on queueing theory and lean manufacturing principles: limiting work in progress reduces multitasking and context-switching, surfaces bottlenecks quickly (a column hitting its WIP limit becomes an immediately visible, undeniable signal that downstream capacity is constrained), and tends to reduce overall cycle time even though it may feel counterintuitive to deliberately restrict how much work can be started.
- WIP limits are typically displayed directly on the board as a number attached to each column header (e.g., "In Development (WIP: 3)"), and a column exceeding its limit is a clear, actionable signal that the team should focus on completing existing work rather than starting new work in that stage.

#### Setting Appropriate WIP Limits

**[Inference]** There is no universally correct WIP limit value — appropriate limits depend on team size, the nature of the work, and the stage in question, and are typically established through experimentation and adjustment over time based on observed flow behavior rather than calculated from a fixed formula. A commonly cited starting heuristic sets a column's WIP limit roughly equal to or slightly below the number of people who can meaningfully work on items in that stage, though this should be treated as a starting point for experimentation rather than a fixed rule, since the appropriate limit for a specific team's context should be validated against that team's own observed flow metrics.

### Board Design Patterns for Different Workflow Types

#### Simple Linear Flow

Appropriate for straightforward, single-path workflows where every item follows the same sequence of stages without branching or rework loops.

#### Boards with Explicit Blocked/Waiting States

```mermaid
flowchart LR
    A[Ready] --> B[In Progress]
    B --> C{Blocked?}
    C -- Yes --> D[Blocked - visually flagged]
    D --> B
    C -- No --> E[In Review]
    E --> F[Done]
```

- **Key Points**
  - A dedicated visual treatment for blocked items (commonly a distinct color, an icon, or a dedicated sub-lane) prevents blocked work from silently occupying a normal "In Progress" slot while appearing to be actively worked, which would otherwise obscure a real flow problem.
  - Explicitly visualizing blockers supports one of Kanban's core management practices — making process policies and impediments explicit — by ensuring blocked work is immediately visible to the whole team rather than only known to the individual who encountered the blocker.

#### Boards Reflecting Multiple Work-Item Classes of Service

- Some boards use distinct visual treatment (card color, dedicated swimlane, or separate WIP limits) for different classes of service — for example, "expedite" items handled with different urgency rules than "standard" items, or "fixed date" items tied to an external deadline handled differently from items with flexible scheduling.
- **[Inference]** Classes of service are a more advanced Kanban design pattern intended for teams whose work genuinely has meaningfully different risk/urgency profiles across item types; introducing this complexity for a team whose work is largely homogeneous in urgency and risk profile may add board complexity without a corresponding benefit, so this pattern should be adopted based on the team's actual work variety rather than by default.

### Comparative Summary: Board Design Elements

| Design Element | Purpose | When to Use |
| --- | --- | --- |
| Basic columns | Represent sequential workflow stages | Every board |
| Active/waiting sub-columns | Distinguish actively-worked from queued-completed work | When queue buildup between stages is a common bottleneck source |
| Swimlanes | Separate distinct work classes, teams, or priority tiers | When genuinely distinct categories of work benefit from visual separation |
| WIP limits | Actively constrain and manage flow, surface bottlenecks | Always, once the team is ready to move beyond pure visualization to active flow management |
| Blocked-item visual treatment | Surface impediments immediately and distinctly | Any workflow where blockers are a recurring source of hidden delay |
| Classes of service | Differentiate handling for items with different urgency/risk profiles | Teams with genuinely heterogeneous work-item risk/urgency, not by default |

### Illustration: Kanban Board with WIP Limits and Swimlanes (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300">
<text x="350" y="20" text-anchor="middle" font-size="14" font-weight="bold">Kanban Board Layout Example (svg_diagram)</text>
<rect x="30" y="40" width="640" height="30" fill="tomato" fill-opacity="0.3" stroke="black" />
<text x="45" y="60" font-size="9" font-weight="bold">Expedite Lane</text>
<rect x="30" y="80" width="640" height="90" fill="lightblue" fill-opacity="0.2" stroke="black" />
<text x="45" y="100" font-size="9" font-weight="bold">Feature Work</text>
<rect x="30" y="180" width="640" height="90" fill="lightyellow" fill-opacity="0.4" stroke="black" />
<text x="45" y="200" font-size="9" font-weight="bold">Bug Fixes</text>
<line x1="130" y1="40" x2="130" y2="270" stroke="gray" stroke-dasharray="3,3" />
<line x1="270" y1="40" x2="270" y2="270" stroke="gray" stroke-dasharray="3,3" />
<line x1="410" y1="40" x2="410" y2="270" stroke="gray" stroke-dasharray="3,3" />
<line x1="550" y1="40" x2="550" y2="270" stroke="gray" stroke-dasharray="3,3" />
<text x="80" y="35" text-anchor="middle" font-size="8" font-weight="bold">Ready</text>
<text x="200" y="35" text-anchor="middle" font-size="8" font-weight="bold">In Dev (WIP:3)</text>
<text x="340" y="35" text-anchor="middle" font-size="8" font-weight="bold">In Review (WIP:2)</text>
<text x="480" y="35" text-anchor="middle" font-size="8" font-weight="bold">Ready to Ship</text>
<text x="620" y="35" text-anchor="middle" font-size="8" font-weight="bold">Done</text>
<rect x="150" y="90" width="45" height="20" fill="white" stroke="black" />
<rect x="200" y="90" width="45" height="20" fill="white" stroke="black" />
<rect x="150" y="115" width="45" height="20" fill="orange" stroke="black" />
<text x="172" y="129" text-anchor="middle" font-size="6">Blocked</text>
</svg>

### Flow Metrics Enabled by Board Data

**Key Points**

- A well-designed board, particularly one tracking when cards enter and exit each column, provides the raw data underlying key Kanban flow metrics: cycle time (time from work starting to completion), lead time (time from request to completion), and throughput (items completed per unit time).
- Cumulative Flow Diagrams (CFDs), a common visualization derived from board history, plot the number of items in each workflow stage over time, and are a primary diagnostic tool for spotting growing bottlenecks — a widening band in the CFD corresponding to a particular stage indicates work is accumulating there faster than it is being pulled forward.
- **[Inference]** Digital Kanban tools typically capture this stage-transition data automatically, whereas physical boards require manual logging to derive these metrics — this is a practical consideration when choosing between physical and digital board implementations for a team that intends to actively use flow metrics for process improvement, since physical boards' simplicity trades off against this data-capture convenience.

### Physical vs. Digital Boards

| Consideration | Physical Board | Digital Board |
| --- | --- | --- |
| Setup cost | Low (whiteboard, sticky notes) | Requires tool selection/configuration |
| Remote/distributed team support | Poor (requires co-location or photo-sharing) | Strong (accessible from anywhere) |
| Automatic metrics capture | None (manual tracking required) | Often built-in (cycle time, CFD, etc.) |
| Tactile/visibility impact | High (persistent, ambient visibility in shared space) | Depends on team habits (must be actively opened/checked) |
| Ease of reconfiguration | Easy (redraw columns, move notes) | Varies by tool, sometimes more rigid |

### Considerations for Modular Hardware/Robotics Workflows

**[Inference]** Kanban board design for modular robotic hardware development likely benefits from swimlanes or distinct board sections separating disciplines with genuinely different flow characteristics — for instance, mechanical design and fabrication work often has meaningfully longer and less flexible cycle times (bounded by machining or 3D-printing lead times) than firmware or software work on the same modular system, and combining both into a single undifferentiated column structure risks obscuring discipline-specific bottlenecks that a separated view would make visible. Similarly, WIP limits for a fabrication-dependent column may need to account for physical equipment or fabrication-slot capacity constraints rather than purely person-capacity, since a team could have available engineering hours to work on multiple items but be capacity-constrained by a single 3D printer or a shared fabrication resource instead — this distinction should be reflected in how WIP limits are set for hardware-heavy workflow stages rather than assuming the software-oriented person-capacity heuristic applies unmodified.

**Related Topics**

- WIP limit tuning and the relationship between WIP, cycle time, and Little's Law
- Cumulative Flow Diagrams and other flow-metric visualizations derived from board history
- Classes of service and expedite-lane management for heterogeneous work item risk profiles
- Adapting Kanban board design for fabrication-bound modular hardware workflow stages
- Comparing Kanban's continuous flow to Scrum's timeboxed Sprint structure