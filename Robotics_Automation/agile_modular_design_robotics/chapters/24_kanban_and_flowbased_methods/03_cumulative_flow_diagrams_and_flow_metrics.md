## Cumulative Flow Diagrams and Flow Metrics

### Overview

A cumulative flow diagram (CFD) is a stacked area chart that plots the count of work items in each workflow state against time. It is the primary visualization for Kanban systems because it makes work-in-progress (WIP), throughput, and lead time simultaneously visible from a single artifact, which is particularly relevant for robotics teams managing hardware-software co-development where physical prototyping introduces variable-length bottlenecks (e.g., a mechanical part waiting on 3D-print turnaround).

### Anatomy of a CFD

**Key Points**

- X-axis: time (days or sprints)
- Y-axis: cumulative count of work items
- Each band represents one workflow state (e.g., Backlog, Design, Fabrication, Firmware Integration, Testing, Done)
- Bands are stacked such that the topmost line is the cumulative count of items *created*, and the bottommost line is the cumulative count of items *done*
- Bands never decrease — an item leaving a state simply increments the count of the next state, so all lines are monotonically non-decreasing

The vertical distance between two adjacent band boundaries at a given time $t$ is the number of items currently in that state (the WIP for that state). The horizontal distance between two boundaries at a given cumulative count is the average time an item spent in that state.

```mermaid
graph TD
    A[Backlog] --> B[Mechanical Design]
    B --> C[Fabrication / Print Queue]
    C --> D[Firmware Integration]
    D --> E[Bench Testing]
    E --> F[Done]
```

### Reading a CFD

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400" font-family="sans-serif">
<text x="20" y="20" font-size="14" font-weight="bold">Cumulative Flow Diagram (svg_diagram)</text>
<line x1="60" y1="360" x2="600" y2="360" stroke="black" stroke-width="1.5" />
<line x1="60" y1="40" x2="60" y2="360" stroke="black" stroke-width="1.5" />
<text x="300" y="390" font-size="12">Time</text>
<text x="15" y="200" font-size="12" transform="rotate(-90 15,200)">Cumulative Items</text>

<polygon points="60,360 600,360 600,320 60,355" fill="#4CAF50" opacity="0.8" />

<polygon points="60,355 600,320 600,270 60,340" fill="#8BC34A" opacity="0.8" />

<polygon points="60,340 600,270 600,210 60,300" fill="#FFC107" opacity="0.8" />

<polygon points="60,300 600,210 600,120 60,220" fill="#FF9800" opacity="0.8" />

<polygon points="60,220 600,120 600,80 60,140" fill="#03A9F4" opacity="0.8" />

<polygon points="60,140 600,80 600,50 60,60" fill="#9E9E9E" opacity="0.8" />

<text x="560" y="65" font-size="11" fill="white">Backlog</text>

<text x="560" y="100" font-size="11">Design</text>

<text x="560" y="165" font-size="11">Fabrication</text>

<text x="560" y="240" font-size="11">Firmware</text>

<text x="560" y="295" font-size="11">Testing</text>

<text x="560" y="340" font-size="11" fill="white">Done</text>

<text x="200" y="180" font-size="11" font-style="italic">Widening band = bottleneck</text>

<line x1="300" y1="185" x2="330" y2="200" stroke="black" stroke-width="1" marker-end="url(#arrow)" />

</svg>

**Key Points**

- A band that widens over time indicates items are accumulating in that state faster than they are leaving it — a growing bottleneck
- A band that narrows or flattens indicates the state is draining, either because throughput increased or because upstream input slowed
- Parallel, evenly spaced bands indicate a stable, balanced flow
- A vertical "cliff" in the top line (total items created) indicates a batch of items was added at once, which can distort short-term interpretation

### Core Flow Metrics

#### 1. Work in Progress (WIP)

$$WIP_s(t) = \text{(cumulative entries into state } s\text{)} - \text{(cumulative exits from state } s\text{)}$$

Read directly off the CFD as the vertical thickness of a band at time $t$. Teams enforce WIP limits per column (common in Kanban board implementations) specifically to keep this value bounded, which in turn bounds lead time per Little's Law below.

#### 2. Throughput

Throughput is the count of items completed per unit time. On the CFD, it is the slope of the "Done" (bottommost) line:

$$Throughput = \frac{\Delta(\text{Done count})}{\Delta t}$$

For robotics-adjacent projects with heterogeneous item sizes (a "replace a resistor" ticket vs. a "redesign the gripper linkage" ticket), throughput is typically measured in item *count*, not story points, since Kanban flow metrics are explicitly designed to avoid estimation overhead.

#### 3. Lead Time and Cycle Time

- **Lead time**: total elapsed time from when an item is requested (enters Backlog) to when it is Done.
- **Cycle time**: elapsed time from when active work begins (enters the first active state, e.g., "Design") to when it is Done.

On the CFD, lead/cycle time for a specific item is read as the horizontal distance between the point where its count crosses the entry-state line and where it crosses the Done line.

#### 4. Little's Law

The formal relationship tying WIP, throughput, and lead time together:

$$Lead\ Time = \frac{WIP}{Throughput}$$

**Example**

If a firmware integration queue holds a steady $WIP = 6$ items and the team completes $Throughput = 2$ items/day out of that state, average lead time through that state is:

$$Lead\ Time = \frac{6}{2} = 3 \text{ days}$$

This is the mathematical justification for WIP limits: reducing $WIP$ directly reduces $Lead\ Time$ for a fixed $Throughput$, and conversely, an unbounded WIP queue (e.g., parts sitting in a fabrication backlog) guarantees unbounded lead time regardless of how fast any single step executes. [Inference: Little's Law holds exactly only under steady-state conditions — constant arrival rate and stable throughput over the measurement window — which rarely holds precisely in practice but is a reliable first-order approximation for process tuning.]

#### 5. Flow Efficiency

$$Flow\ Efficiency = \frac{\text{Active (touch) time}}{\text{Total lead time}} \times 100\%$$

Distinguishes time an item spends being actively worked from time spent waiting in a queue (e.g., a PCB waiting in a fabrication queue vs. being actively soldered). Flow efficiency below roughly 15-20% is common in unmanaged systems and indicates most lead time is queue-wait, not work — a strong signal to reduce WIP or add capacity at the identified bottleneck rather than to "work faster."

### Constructing a CFD from Raw Data

**Example**

Given a state-transition log:



```
item_id, state,        timestamp
R-101,   Backlog,       2026-09-01
R-101,   Design,        2026-09-02
R-101,   Fabrication,   2026-09-05
R-101,   Testing,       2026-09-11
R-101,   Done,          2026-09-12
R-102,   Backlog,       2026-09-01
R-102,   Design,        2026-09-03
...
```

Construction steps:

1. For each state $s$ and each day $t$, compute the cumulative count of items that have *ever entered* $s$ by day $t$.
2. Plot each cumulative series as a stacked area, ordered from the terminal state (bottom) to the initial state (top).
3. Derive WIP per state as the vertical gap between adjacent series.
4. Derive throughput as the day-over-day delta of the terminal ("Done") series.

A minimal computation (pseudocode):

```python
from collections import defaultdict

def build_cfd(transitions, states_ordered, date_range):
    # transitions: list of (item_id, state, date)
    cumulative = defaultdict(lambda: defaultdict(int))
    first_entry = {}
    for item_id, state, date in transitions:
        key = (item_id, state)
        if key not in first_entry:
            first_entry[key] = date

    for date in date_range:
        for item_id, state in first_entry:
            if first_entry[(item_id, state)] <= date:
                cumulative[date][state] += 1

    return cumulative  # {date: {state: cumulative_count}}
```

### Diagnosing Common CFD Patterns

**Key Points**

- **Bulging middle band**: a bottleneck state — capacity there is lower than inflow rate. In hardware-inclusive workflows this is frequently a physical constraint (single 3D printer, one test rig) rather than a process constraint, so the remediation may be capacity investment, not process tuning.
- **Flat top line**: intake has stopped — either the backlog is genuinely empty or work is not being logged.
- **Parallel bottom and top lines with growing gap**: total WIP is growing unboundedly, meaning intake rate persistently exceeds completion rate; per Little's Law this guarantees growing lead time.
- **Staircase steps in Done line**: batching effects, e.g., items are only marked Done during a weekly review rather than continuously — indicates a reporting lag, not necessarily a real completion lag.
- **Converging bands (crossing lines)**: a data or process anomaly — cumulative counts should never decrease, so a visual crossing indicates either items were moved backward in workflow (rework) or a logging error.

### Applying CFD/Flow Metrics to Robotics Development

Robotics projects combine software Kanban states (Code Review, CI, Merge) with physical states (Fabrication, Assembly, Calibration, Field Test) on the same board. Flow metrics remain valid across this mixed board, but two adaptations are common:

1. **Class-of-service swimlanes feeding separate CFDs**: physical-fabrication items and pure-firmware items often have structurally different cycle times; blending them into one throughput number obscures both. Segmenting the CFD by item class (e.g., "Hardware," "Firmware," "Integration") avoids averaging away this distinction.
2. **Blocked-time tracking as a distinct sub-state**: since hardware items are frequently "blocked" waiting on parts or lab equipment rather than actively queued, some teams add an explicit "Blocked" sub-band to the CFD so flow efficiency calculations correctly separate queue-wait from blocked-wait, since the two usually require different interventions (WIP limit vs. supply-chain/scheduling fix).

**Next Steps**

- Kanban board design and explicit WIP limits per column
- Class-of-service policies (expedite, standard, fixed-date) for mixed hardware/software backlogs
- Service Level Expectations (SLEs) and percentile-based forecasting (Monte Carlo simulation from historical cycle time distributions)
- Aging work-in-progress charts as a complementary real-time diagnostic to the CFD
- Theory of Constraints and bottleneck identification in physical fabrication pipelines