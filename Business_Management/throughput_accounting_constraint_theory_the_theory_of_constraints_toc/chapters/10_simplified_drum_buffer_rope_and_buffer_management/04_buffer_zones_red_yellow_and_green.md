## Buffer Zones Red Yellow and Green

### Purpose Within Buffer Management

Buffer zones are the color-coded segmentation of a time buffer (constraint buffer, shipping buffer, or the single order/throughput buffer in S-DBR) used to convert raw buffer-penetration data into an immediate, unambiguous priority and action signal. Rather than tracking abstract percentages, the zone system translates buffer consumption into a three-state traffic-light model that any operator, planner, or manager can interpret instantly without needing to consult the underlying schedule or perform calculation — this is the primary execution mechanism of buffer management, distinct from buffer *sizing* (the analytical determination of how large a buffer should be).

### Zone Definitions

A buffer is divided into three equal (or near-equal) thirds, measured as elapsed buffer consumption from the release point toward the due date/constraint arrival point:

$$\text{Zone} = \begin{cases} \text{Green} & 0\% \leq \text{Buffer Consumed} < 33\% \\ \text{Yellow} & 33\% \leq \text{Buffer Consumed} < 67\% \\ \text{Red} & 67\% \leq \text{Buffer Consumed} \leq 100\%+ \end{cases}$$

**Green Zone (0–33% consumed)**: The order/job is well within its protective time allowance. No action required; normal processing priority.

**Yellow Zone (33–67% consumed)**: The order has used a meaningful portion of its buffer but remains within planned tolerance. This zone functions as an early-warning signal — attention warranted, but not yet urgent intervention.

**Red Zone (67–100%+ consumed)**: The order is at high risk of missing its protected due date or constraint arrival time. Immediate expediting priority is required; red-zone items are worked ahead of yellow and green items regardless of their position in a first-in-first-out queue.

### Calculating Buffer Penetration

For an order released at $T_{release}$ with a buffer of size $T_{buffer}$, currently at time $T_{now}$ and having consumed processing/elapsed time up to its current position in the routing:

$$\text{Buffer Consumed \%} = \frac{T_{now} - T_{release}}{T_{buffer}} \times 100$$

An alternative and often more operationally useful formulation tracks **remaining buffer relative to remaining work**, since an order that has consumed 50% of its buffer time but has already completed 90% of its required processing is in a materially different risk position than one that has consumed 50% of its buffer while only 20% of processing is complete:

$$\text{Effective Risk} = \frac{\text{Buffer Consumed \%}}{\text{Work Completed \%}}$$

An effective risk ratio greater than 1 indicates the order is consuming buffer faster than it is completing work — a leading indicator worth flagging even within the yellow zone, before the raw percentage alone would trigger red-zone status.

### Worked Example

An order with a 12-day order buffer, released on Day 0, due on Day 12 (assuming for simplicity the buffer equals the full lead time allowance):

| Day | Buffer Consumed | Zone | Work Completed | Effective Risk |
| --- | --- | --- | --- | --- |
| 3 | 25% | Green | 30% | 0.83 (ahead of pace) |
| 6 | 50% | Yellow | 45% | 1.11 (slightly behind) |
| 9 | 75% | Red | 55% | 1.36 (significantly behind — escalate) |

At Day 9, the raw zone classification (Red) already triggers expedite priority; the effective risk ratio confirms the order is genuinely falling behind pace rather than merely deep in a buffer that was oversized to begin with, reinforcing the urgency signal.

### Zone-Based Actions by Role

| Zone | Shop Floor Priority | Planner/Scheduler Action | Management Escalation |
| --- | --- | --- | --- |
| Green | Normal queue position | No action; monitor | None |
| Yellow | Elevated attention; verify no emerging blockers | Confirm next process step is staffed and material-ready | None, unless yellow-zone volume trending up system-wide |
| Red | Top priority; work ahead of green/yellow items at the same resource | Actively remove obstacles (expedite material, reassign labor) | Daily/shift-level visibility; root-cause tracked if recurring |

### Aggregate Buffer Status as a System-Level Signal

Individual order zone status drives execution priority; the **distribution of orders across zones system-wide** is a separate, higher-level signal used for capacity and process-health monitoring, particularly relevant under the Simplified DBR single-buffer model discussed for the market-as-drum condition:

- A **stable or falling proportion of red-zone orders** over time indicates the system's protective capacity is adequate and buffer sizing is well calibrated
- A **rising proportion of red-zone orders**, especially concentrated around a specific resource or product family, is an early warning that either an internal capacity constraint is emerging (worth revisiting capacity-versus-demand analysis) or that buffers were sized too aggressively relative to actual process variability
- A **persistently high proportion of green-zone orders with very low buffer consumption at completion** suggests buffers may be oversized, tying up more lead time and WIP than necessary — a signal to consider buffer reduction (see buffer sizing/trimming practices)

```mermaid
flowchart TD
    A[Track buffer consumption %<br/>for every active order] --> B{Classify each order<br/>into Green / Yellow / Red}
    B --> C[Green: normal priority]
    B --> D[Yellow: monitor, confirm readiness]
    B --> E[Red: expedite immediately,<br/>work ahead of queue]
    B --> F[Aggregate zone distribution<br/>across all active orders]
    F --> G{Red-zone proportion<br/>trending up?}
    G -->|Yes| H[Investigate emerging constraint<br/>or undersized buffer]
    G -->|No| I[System protective capacity<br/>adequate; continue monitoring]
```

### Zone Boundaries Are Heuristic, Not Fixed

The 33%/67% thirds split is the standard starting convention, but boundary placement can be adjusted based on the variability characteristics of the specific environment. Processes with high variance in cycle time may warrant an earlier yellow-zone trigger (e.g., 25%) to provide more reaction time before red-zone urgency; highly stable, low-variance processes can tolerate a later yellow trigger without meaningfully increasing due-date risk. [Inference] Adjusting zone boundaries without first validating that the underlying buffer size itself is appropriate risks masking a sizing problem with a triggering-threshold change — a persistently high red-zone rate is more often a signal to revisit buffer size than to simply shift where red begins.

### Common Implementation Pitfalls

- **Treating zone color as a static label rather than continuously recalculated status** — buffer consumption must be updated as work progresses, not set once at release and left unchanged
- **Allowing local efficiency metrics to override zone-based priority** — a supervisor sequencing work by setup-time convenience rather than by red-zone priority undermines the entire buffer management system's purpose
- **Applying identical zone boundaries across resources or order types with very different variability profiles**, producing false urgency signals on inherently more variable process paths and false complacency on inherently stable ones
- **Reacting only to color transitions rather than trend within a zone** — an order moving rapidly through green toward yellow within a single day carries different urgency than one that has sat at the same yellow-zone percentage for several days, even though both display identically colored status at a single snapshot

### Related Topics

- Differences Between Classic and Simplified Drum Buffer Rope
- The Market Constraint as the System Drum
- Order Based Release and the Full Kit Concept
- Buffer sizing methods and dynamic buffer trimming
- Capacity versus demand analysis techniques