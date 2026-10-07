## Work-in-Progress (WIP) Limits and Flow Efficiency


### Overview

Work-in-progress (WIP) limits are the practice of explicitly capping the number of work items allowed to be in a given stage or state at any one time. While board visualization (covered separately) makes work visible, WIP limits are the mechanism that actively manages that work — transforming a passive status board into an active flow-control system. This document examines the theoretical basis for WIP limits, their relationship to flow efficiency, and practical guidance for setting and tuning them.

### Why Limiting Work in Progress Improves Flow

#### The Multitasking Cost Problem

**Key Points**

- When individuals or teams work on multiple items simultaneously rather than sequentially, context-switching between tasks introduces overhead that is not present when work is completed one item at a time before starting the next — this overhead includes time spent reorienting to a task's context after an interruption, as well as increased error rates from divided attention.
- **[Inference]** Unconstrained work-starting (no WIP limit) tends to encourage this multitasking pattern by default, since without an explicit cap, it is easy and often locally rational for an individual to start a new item while waiting on a blocker for a current one, even though this behavior increases total system-wide context-switching overhead across the team.
- Constraining WIP forces a more disciplined pattern: rather than starting new work while blocked, team members are incentivized to help unblock or complete existing in-progress work, or to collaborate on a shared bottleneck, since starting new work in an already-full column is explicitly disallowed.

#### Little's Law: The Formal Relationship

Little's Law, a fundamental result from queueing theory, provides the formal mathematical relationship underlying why WIP limits affect flow speed:

$$L = \lambda \times W$$

where $L$ is the average number of items in the system (WIP), $\lambda$ is the average arrival/departure rate (throughput), and $W$ is the average time an item spends in the system (cycle time). Rearranged to solve for cycle time:

$$W = \frac{L}{\lambda}$$

**Key Points**

- This relationship shows that for a given throughput rate, reducing the average WIP ($L$) directly reduces average cycle time ($W$) — fewer items in progress simultaneously means each individual item spends less time waiting in the system before completion, all else being equal.
- Conversely, if WIP grows while throughput remains constant (or decreases due to the multitasking overhead described above), cycle time necessarily increases — items take longer to complete not because any individual item requires more actual work, but because more items are competing for the same finite processing capacity at once.
- **[Inference]** Little's Law is a long-run average relationship derived from stable-state queueing systems; it provides directional intuition and a useful mental model for why constraining WIP tends to reduce cycle time, but real-world work systems have variability (in item size, arrival rate, and available capacity) that Little's Law's simple form does not directly capture, so it should be treated as a conceptual guide rather than a precise predictive formula for any specific team's exact cycle time.

### Flow Efficiency: Distinguishing Active Work from Waiting

#### Definition

$$\text{Flow Efficiency} = \frac{\text{Active Work Time}}{\text{Total Cycle Time}} \times 100\%$$

**Key Points**

- Flow efficiency measures the proportion of an item's total time in the system that was spent in genuinely active, value-adding work, versus time spent waiting in a queue between stages.
- **[Speculation]** It is commonly reported in various process-improvement literature that many real-world knowledge-work processes exhibit surprisingly low flow efficiency — sometimes cited figures suggest single-digit to low double-digit percentages, meaning most of an item's total lifecycle time is spent waiting rather than being actively worked on — but exact figures vary enormously by industry, process maturity, and measurement methodology, and any specific percentage claim should be treated as illustrative of a general pattern rather than a precise universal benchmark applicable to a particular team without that team's own measurement.
- This distinction matters directly for WIP-limit tuning: if most of an item's cycle time is spent waiting (low flow efficiency) rather than being actively worked, reducing WIP to shrink queue sizes often has a larger impact on overall cycle time than attempting to speed up the active work itself.

### Setting WIP Limits: Practical Approaches

#### Person-Capacity Heuristic

- A commonly used starting heuristic sets a column's WIP limit at or slightly below the number of people capable of meaningfully working on items in that stage — for example, a column worked by three people might start with a WIP limit of 2–3.
- **[Inference]** This heuristic assumes person-hours are the binding constraint on that stage's throughput; it may not hold in stages constrained by other resources (shared equipment, external dependencies, approval bottlenecks), where the appropriate limit should instead reflect that resource's actual capacity rather than headcount.

#### Whole-Board (System-Level) WIP Limits

- Some teams apply a single WIP limit across the entire board (or across a set of columns) rather than, or in addition to, per-column limits, constraining the total number of items in progress across the whole workflow at once rather than at each individual stage.
- **[Inference]** A system-level limit can be a simpler starting point for teams new to WIP limiting, since it avoids the need to calibrate multiple separate per-column limits immediately, though it provides less granular signal about exactly which stage is the current bottleneck compared to per-column limits.

#### Iterative Tuning Based on Observed Flow

```mermaid
flowchart TD
    A[Set initial WIP limit - heuristic-based guess] --> B[Observe flow over several cycles]
    B --> C{Column frequently empty / starved?}
    C -- Yes --> D[Consider lowering upstream WIP or increasing this stage's limit]
    C -- No --> E{Column frequently at or over limit, causing blockage?}
    E -- Yes --> F[Investigate root cause: capacity shortfall, external dependency, skill bottleneck]
    F --> G[Address root cause, or adjust WIP limit if root cause is addressed]
    E -- No --> H[Current limit appears well-calibrated; continue monitoring]
    D --> B
    G --> B
    H --> B
```

**Key Points**

- WIP limits are not meant to be set once and left permanently fixed — they should be treated as a hypothesis to be tested and adjusted based on observed flow behavior over time, consistent with Kanban's broader emphasis on evolutionary, incremental process improvement.
- A column that is frequently starved (empty, with downstream capacity idle waiting for upstream work) suggests either the WIP limit is too low for that stage relative to its true capacity, or an upstream bottleneck is failing to supply work at a matching rate — distinguishing between these two causes typically requires examining the broader flow pattern rather than adjusting the single column's limit in isolation.
- A column persistently at or above its WIP limit, with items visibly stuck, signals a genuine bottleneck requiring investigation — the appropriate response is not automatically to raise the WIP limit (which would merely mask the underlying capacity constraint) but to first understand whether the constraint is addressable (e.g., adding capacity, resolving an external dependency) before deciding whether the limit itself needs adjustment.

### Cumulative Flow Diagrams and WIP Visualization

**Key Points**

- A Cumulative Flow Diagram (CFD) — plotting the count of items in each workflow stage over time as stacked bands — visually reveals WIP trends: a band's width at any point in time represents the number of items in that stage at that moment.
- A widening band over time for a particular stage is a direct visual indicator that WIP is accumulating there faster than it's being processed onward, providing an at-a-glance diagnostic for identifying which stage's WIP limit (or underlying capacity) needs attention.
- **[Inference]** Because CFDs derive directly from the same stage-transition data WIP limits are meant to constrain, teams using WIP limits typically benefit from also tracking a CFD (or equivalent flow visualization) as a complementary diagnostic tool — WIP limits constrain the system prospectively, while the CFD reveals retrospectively whether that constraint is actually holding and having the intended effect.

### WIP Limits and Throughput: A Non-Monotonic Relationship

**Key Points**

- Reducing WIP does not indefinitely increase throughput — there is generally an optimal WIP range for a given system's capacity: too little WIP leaves capacity idle (workers waiting for the next item to become available), while too much WIP causes the multitasking and queueing delays described above.
- **[Speculation]** This relationship is sometimes conceptually illustrated as an inverted-U or similar curve relating WIP level to throughput, with throughput rising as WIP increases from very low levels (utilizing previously idle capacity) up to a point, then declining as WIP grows further past the system's effective capacity (multitasking and queueing overhead beginning to dominate) — the specific shape and optimal WIP level for this curve is highly system-specific and should be determined empirically for a given team's actual workflow rather than assumed from a generic theoretical curve.

### Illustration: WIP Level vs. Cycle Time and Throughput (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 300">
<text x="340" y="20" text-anchor="middle" font-size="14" font-weight="bold">WIP vs Cycle Time and Throughput (svg_diagram)</text>
<line x1="80" y1="260" x2="620" y2="260" stroke="black" stroke-width="2" />
<line x1="80" y1="260" x2="80" y2="40" stroke="black" stroke-width="2" />
<text x="350" y="285" text-anchor="middle" font-size="10">WIP Level (increasing →)</text>
<path d="M 100 240 Q 200 150 300 120 Q 400 100 550 60" stroke="red" stroke-width="2" fill="none" />
<text x="560" y="55" font-size="9" fill="red">Cycle Time (rises with WIP)</text>
<path d="M 100 250 Q 200 180 300 130 Q 400 130 550 200" stroke="blue" stroke-width="2" fill="none" />
<text x="500" y="215" font-size="9" fill="blue">Throughput (peaks, then declines)</text>
<line x1="300" y1="40" x2="300" y2="260" stroke="gray" stroke-dasharray="4,3" />
<text x="300" y="35" text-anchor="middle" font-size="8" fill="gray">Approx. optimal WIP zone</text>
</svg>

### Common Pitfalls in WIP Limit Implementation

**Key Points**

- **Setting limits too loosely to ever bind:** A WIP limit set far above the team's actual typical WIP level provides no real constraint and fails to produce the flow-focusing behavior WIP limits are intended to create — the limit should be tight enough to occasionally be reached, since a limit never actually hit is not functioning as a genuine constraint.
- **Raising limits reflexively when blocked:** Treating a full column as a problem to be solved by raising its WIP limit, rather than as a signal prompting investigation into the underlying capacity or dependency issue, undermines the diagnostic value WIP limits are meant to provide.
- **Ignoring WIP limits under schedule pressure:** Allowing exceptions to WIP limits during periods of perceived urgency defeats their purpose — the moments of highest pressure are often precisely when the multitasking and context-switching costs WIP limits are designed to prevent are most damaging to overall throughput.
- **Applying identical limits across structurally different stages:** Copying a WIP limit value from one column to another without considering that stage's actual capacity constraints (person-based vs. equipment-based vs. external-dependency-based) risks setting a limit that doesn't reflect that stage's true bottleneck dynamics.

### Considerations for Modular Hardware/Robotics Workflows

**[Inference]** WIP limits in modular robotic hardware development contexts may need to account for resource types beyond person-capacity more often than in typical software contexts — a fabrication or testing stage's true capacity constraint might be a single piece of shared equipment (a specific test rig, an environmental chamber, a 3D printer) rather than available engineer-hours, meaning the person-capacity heuristic commonly used as a WIP-limit starting point in software Kanban implementations may be a poor fit for hardware-heavy workflow stages. In such cases, the WIP limit for that stage should more directly reflect the shared resource's actual processing capacity (e.g., how many items that single test rig can process per unit time) rather than the number of people who could theoretically work on items in that stage, since the resource — not the people — is the binding constraint in that scenario.

**Next Steps**

- Kanban board design and workflow visualization as the foundation WIP limits build upon
- Cumulative Flow Diagrams and other flow-metric visualizations in practice
- Little's Law applications and limitations in real-world variable-demand systems
- Classes of service and expedite handling within a WIP-limited workflow
- Setting equipment/resource-constrained WIP limits for fabrication-dependent hardware stages