## Throughput Dollar Days and Inventory Dollar Days

### Overview

Throughput Dollar Days ($TDD$) and Inventory Dollar Days ($IDD$) are diagnostic control metrics developed within Throughput Accounting to measure the *severity* and *duration* of scheduling failures in a constraint-based production system. Where standard Throughput Accounting metrics (Throughput, Inventory, Operating Expense) measure the static financial state of an organization, $TDD$ and $IDD$ measure dynamic performance failures — specifically, broken promises to customers and excess capital tied up in unplanned inventory. They were introduced as part of the Drum-Buffer-Rope (DBR) scheduling methodology to give plant managers a quantifiable way to prioritize corrective action.

### Key Points

- Both metrics combine a dollar magnitude with a time duration, producing a unit of "dollar-days"
- They are not accounting entries in the formal financial sense; they are internal management control signals
- They exist specifically to combat two chronic manufacturing pathologies: late shipments and stagnant work-in-process (WIP)
- Both metrics are most meaningful when tracked by *responsible department or resource*, not just at the plant level, since this creates local accountability without reintroducing harmful local efficiency measurements

### Throughput Dollar Days ($TDD$)

#### Definition

Throughput Dollar Days quantifies the impact of missing a shipping commitment. It is calculated as the throughput value of a late order multiplied by the number of days the order is overdue.

$$TDD = T \times D_{late}$$

Where:

- $T$ = Throughput value of the specific order (Sales Price − Totally Variable Cost, usually raw material cost, for that order)
- $D_{late}$ = Number of days the order is past its committed due date

#### Purpose

$TDD$ is designed to answer the question: *"Which late orders are hurting us the most, and where is the responsible bottleneck?"* A small, low-value order that is ten days late may generate a smaller $TDD$ score than a large, high-throughput order that is only two days late. This lets management rank corrective priorities by actual financial exposure rather than by superficial measures like "number of days late" or "number of late orders."

In DBR scheduling terms, $TDD$ is typically assigned to whichever resource caused the delay — often traced back to the constraint (bottleneck) resource that failed to protect its buffer, or to a non-constraint resource whose local disruption ate into buffer time.

#### Example

An order has a Throughput value of $4,000 (Sales Price $10,000 − Totally Variable Cost $6,000). The order ships 5 days after its committed date.

$$TDD = \$4{,}000 \times 5 = \$20{,}000 \text{ dollar-days}$$

Compare this to a second order with Throughput of $1,000 that ships 15 days late:

$$TDD = \$1{,}000 \times 15 = \$15{,}000 \text{ dollar-days}$$

Even though the second order is three times later in raw days, the first order represents a greater cumulative business impact and should be prioritized higher in root-cause investigation.

### Inventory Dollar Days ($IDD$)

#### Definition

Inventory Dollar Days quantifies the cost impact of inventory sitting in the wrong place for longer than scheduled — typically WIP or finished goods that have exceeded their buffer time at a given location.

$$IDD = I \times D_{excess}$$

Where:

- $I$ = Inventory dollar value of the item (valued at Totally Variable Cost, consistent with the Throughput Accounting definition of Inventory — no allocated overhead or labor is added)
- $D_{excess}$ = Number of days the inventory has remained at a location beyond its scheduled or buffer-allotted time

#### Purpose

$IDD$ answers a complementary question to $TDD$: *"Where is capital being needlessly tied up, and for how long?"* Unlike $TDD$, which is triggered by a customer-facing failure (a missed ship date), $IDD$ is triggered by an internal failure — material overstaying its planned position in the process, which signals either overproduction upstream, a stalled downstream resource, or a broken buffer.

$IDD$ is calculated per inventory location or per work-order and accumulates daily until the item moves. Because it uses Totally Variable Cost rather than market or sales value, it deliberately does not reward local departments for "protecting" high-value finished goods; it measures capital efficiency, not local asset value.

#### Example

A batch of components with a Totally Variable Cost of $2,500 was scheduled to spend no more than 2 days at the constraint's input buffer, but it actually sat for 6 days.

$$D_{excess} = 6 - 2 = 4 \text{ days}$$



$$IDD = \$2{,}500 \times 4 = \$10{,}000 \text{ dollar-days}$$

### Comparative Function of $TDD$ and $IDD$

| Dimension | Throughput Dollar Days | Inventory Dollar Days |
| --- | --- | --- |
| Triggers on | Late shipment to customer | Excess dwell time in process |
| Value basis | Throughput ($T$, includes margin) | Inventory ($I$, cost only) |
| Faces | External (customer-facing failure) | Internal (capital-efficiency failure) |
| Primary use | Prioritize expediting and root-cause of delays | Prioritize reduction of excess WIP/overproduction |
| Typical owner | Resource/department causing the delay | Location/department holding excess stock |

Both metrics share the same mathematical structure — a monetary value multiplied by a duration — which is intentional. It allows plant management to compare disparate problems (a late shipment vs. a pile of unnecessary WIP) on a single, additive scale, since both are expressed in the same "dollar-days" unit.

### Diagram: Where Each Metric Applies in the Flow

```mermaid
flowchart LR
    RM[Raw Material Release] -->|"scheduled buffer time"| CCR[Constraint / CCR]
    CCR -->|"post-constraint buffer"| ASM[Assembly]
    ASM -->|"shipping buffer"| SHIP[Customer Shipment]

    RM -. "excess dwell = IDD" .-> RM
    CCR -. "excess dwell = IDD" .-> CCR
    ASM -. "excess dwell = IDD" .-> ASM
    SHIP -. "missed due date = TDD" .-> SHIP
```

### Organizational Use: Buffer Management Reports

$TDD$ and $IDD$ are the quantitative backbone of DBR **Buffer Management** reporting. Operationally:

- Every order or inventory location whose buffer penetration exceeds a warning threshold (commonly the buffer's "red zone") is logged
- $TDD$/$IDD$ scores are aggregated weekly or monthly by resource, product line, or department
- Resources or departments that consistently generate the highest cumulative $TDD$/$IDD$ scores become the focus of Five Focusing Steps analysis, since a resource repeatedly causing high dollar-day accumulation is exhibiting behavior consistent with an unmanaged constraint or a chronically disrupted process step
- Because both metrics compound with *time*, a manager reviewing them daily gets an early warning: a problem that is small today (low dollar-days) but persists will visibly worsen in the report, prompting action before it becomes a large, embedded loss

[Inference] Some organizations weight or cap the daily accumulation (e.g., diminishing returns after a certain number of days) to prevent a single very old and very high-value stuck order from dominating the report and masking smaller, more numerous problems; this is a supplementary refinement, not part of Goldratt's original formulation, and specific weighting schemes vary by implementation.

### Common Pitfalls

- **Confusing $IDD$ with standard inventory carrying cost**: $IDD$ is a scheduling-deviation signal, not a financial carrying-cost calculation (which would include capital cost rate, storage, insurance, etc.)
- **Valuing $I$ at sales price instead of Totally Variable Cost**: this reintroduces the same distortion Throughput Accounting was designed to eliminate — treating unsold inventory as if it already generated profit
- **Using $TDD$/$IDD$ as an individual performance-punishment metric**: the intent is systemic root-cause identification (tied to the Five Focusing Steps), not local blame assignment, since the true cause of a delay often lies upstream of the resource where the delay becomes visible

**Related Topics**

- Drum-Buffer-Rope (DBR) Scheduling Methodology
- Buffer Management and Buffer Penetration Zones (Red/Yellow/Green)
- Totally Variable Cost (TVC) as the Inventory Valuation Basis
- The Five Focusing Steps of Constraint Management
- Throughput, Inventory, and Operating Expense (T, I, OE) — Core Definitions