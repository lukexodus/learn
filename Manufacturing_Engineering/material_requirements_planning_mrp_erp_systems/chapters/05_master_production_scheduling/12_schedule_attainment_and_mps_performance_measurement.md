## Schedule Attainment and MPS Performance Measurement


### Definition and Purpose

Schedule attainment is the measurement of how closely actual production output matched the Master Production Schedule's planned quantities and timing, serving as the primary performance indicator for evaluating whether the master scheduling process is producing schedules that are both accurate in their planning assumptions and reliably executed on the shop floor. MPS performance measurement is the broader discipline encompassing schedule attainment alongside related metrics — forecast accuracy at the item level, planning stability, and order promising reliability — that together diagnose whether the master scheduling function is fulfilling its core role as the disciplined link between aggregate S&OP plans and detailed execution.

Distinguishing schedule attainment from forecast accuracy is important: forecast accuracy asks whether the *plan* correctly anticipated demand, while schedule attainment asks whether *execution* actually delivered what the plan called for — a well-forecast schedule can still show poor attainment due to execution failures (material shortages, capacity disruptions, quality issues), and conversely, high attainment against a poorly forecast schedule doesn't indicate a well-functioning planning process either.

### Core Schedule Attainment Metrics

```mermaid
flowchart TD
    A[MPS Performance Measurement] --> B[Schedule Attainment Metrics]
    A --> C[Item-Level Forecast Accuracy Metrics]
    A --> D[Schedule Stability Metrics]
    A --> E[Order Promising Reliability Metrics]

    B --> B1[Quantity Attainment %, Timing Attainment %, Composite Attainment %]
    C --> C1[Item-level MAPE, Bias]
    D --> D1[Schedule Change Frequency, Frozen Zone Breach Rate]
    E --> E1[On-Time Delivery vs Promise, ATP Accuracy]
```

**1. Quantity Attainment**

Measures whether the planned MPS quantity was actually produced, independent of timing:

$$QuantityAttainment_t = \frac{Actual\ Production_t}{MPS\ Planned\ Quantity_t} \times 100\%$$

A result significantly below 100% indicates underproduction (potential material, capacity, or quality issues); a result significantly above 100% may indicate schedule overproduction, which itself can signal poor discipline or a deliberate build-ahead decision that should be reflected in the plan rather than appearing as an "attainment" anomaly.

**2. Timing Attainment**

Measures whether production was completed within the scheduled time bucket, regardless of exact quantity match:

$$TimingAttainment = \frac{Number\ of\ MPS\ Lines\ Completed\ On\ Schedule}{Total\ Number\ of\ MPS\ Lines} \times 100\%$$

**3. Composite/Combined Schedule Attainment**

A stricter measure requiring both quantity and timing to match within defined tolerances simultaneously — often the most operationally meaningful metric, since a schedule that is right on quantity but late, or on time but short on quantity, both represent genuine execution gaps:

$$CompositeAttainment = \frac{MPS\ Lines\ Meeting\ Both\ Quantity\ and\ Timing\ Tolerance}{Total\ MPS\ Lines} \times 100\%$$

### Worked Example

| MPS Line | Planned Qty | Planned Week | Actual Qty | Actual Week | Quantity Attainment | Timing Met? | Composite Result |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Item A, Wk 1 | 500 | 1 | 480 | 1 | 96% | Yes | Met (within 5% tolerance) |
| Item A, Wk 2 | 500 | 2 | 500 | 3 | 100% | No | Not Met (late) |
| Item B, Wk 1 | 300 | 1 | 300 | 1 | 100% | Yes | Met |
| Item B, Wk 2 | 300 | 2 | 240 | 2 | 80% | Yes | Not Met (quantity shortfall exceeds tolerance) |

$$CompositeAttainment = \frac{2}{4} \times 100\% = 50\%$$

This example illustrates why composite attainment is often the more revealing metric: both quantity-only (average 94%) and timing-only (75% on-time) views individually look reasonably strong, but the combined requirement reveals only half of the schedule lines genuinely met both dimensions.

### Diagnosing Attainment Gaps: Root Cause Categories

**Key Points**

- **Material availability failures**: A shortfall traced to missing components or raw materials points back to either a material planning execution issue or, more fundamentally, a forecast/MPS quantity that changed too late for procurement to respond (a time fence discipline issue).
- **Capacity constraint failures**: A shortfall traced to insufficient available capacity at execution time, despite RCCP validation having shown feasibility, suggests either a data currency problem (RCCP validated against stale capacity assumptions) or an unplanned capacity loss (equipment downtime, absenteeism).
- **Quality/yield failures**: Output shortfalls due to scrap, rework, or failed quality checks are execution issues generally outside the master scheduling process itself, though chronic yield problems should be reflected in future MPS quantities (planning for expected yield loss) rather than repeatedly causing attainment misses.
- **Schedule instability-induced failures**: If the MPS itself changed after production had already begun executing against an earlier version, resulting "attainment" misses are actually a symptom of inadequate freeze/rescheduling policy discipline rather than a pure execution failure — this is why attainment measurement should be interpreted alongside schedule stability metrics, not in isolation.

```mermaid
flowchart TD
    A[Schedule Attainment Gap Identified] --> B{Root Cause Category}
    B --> C[Material Availability]
    B --> D[Capacity Constraint]
    B --> E[Quality/Yield Issue]
    B --> F[Schedule Instability]
    C --> G[Review Time Fence Discipline and Procurement Lead Time]
    D --> H[Review RCCP Data Currency and Unplanned Capacity Loss]
    E --> I[Incorporate Yield Assumptions into Future MPS Quantities]
    F --> J[Review Freeze Policy and Rescheduling Governance]
```

### Item-Level Forecast Accuracy as a Complementary Metric

**Key Points**

- While schedule attainment measures execution against the *plan as issued*, item-level forecast accuracy (MAPE, bias — as discussed in S&OP Metrics and Performance Reviews, but applied at the individual end-item or option level rather than the product family level) measures whether the underlying demand assumptions driving the MPS were themselves sound.
- Item-level forecast accuracy is generally expected to be *lower* (higher error) than family-level forecast accuracy, consistent with the statistical aggregation principle — this is an expected and normal pattern, not necessarily a sign of poor forecasting, and should be interpreted relative to appropriate item-level benchmarks rather than compared directly to family-level accuracy targets.
- A pattern of poor item-level forecast accuracy combined with good schedule attainment suggests the master scheduler is successfully absorbing forecast noise (perhaps through safety stock or lot sizing buffers) without passing it through to execution disruption — itself a sign of effective master scheduling practice even though the underlying forecast is imperfect.

### Schedule Stability as a Complementary Metric

**Key Points**

- As discussed in MPS Stability, Freezing, and Rescheduling Policies, tracking the frequency and magnitude of MPS changes — particularly changes occurring within or breaching the frozen zone — provides essential context for interpreting attainment results.
- A **frozen zone breach rate** (the frequency with which the Demand Time Fence is formally breached via exception approval) is a specific, trackable metric that, if trending upward, signals either declining forecast quality close to execution or eroding governance discipline around exception approval.

### Example Performance Scorecard

| Metric | Target | Actual (Trailing Period) | Status |
| --- | --- | --- | --- |
| Composite Schedule Attainment | ≥90% | 78% | Below target |
| Quantity Attainment (avg) | ≥95% | 94% | Near target |
| Timing Attainment (avg) | ≥95% | 82% | Below target |
| Frozen Zone Breach Rate | ≤5% of MPS lines | 11% | Below target |
| Item-Level Forecast Accuracy (avg MAPE) | ≤25% | 28% | Near target |

In this illustrative scorecard, the elevated frozen zone breach rate (11% against a 5% target) combined with weak timing attainment (82%) suggests schedule instability, rather than pure execution capability, is a likely significant contributor to the overall attainment shortfall — pointing the root-cause investigation toward freeze/rescheduling governance rather than solely toward shop floor execution issues.

### Common Pitfalls

- **Measuring quantity attainment alone**: Reporting only aggregate quantity attainment can mask significant timing problems (as in the worked example above), giving a falsely reassuring picture of schedule performance.
- **Punitive use of attainment metrics without root-cause investigation**: Using attainment shortfalls to assign blame to production or purchasing without investigating whether the underlying cause was actually schedule instability or unreasonable forecast assumptions can misdirect improvement efforts and damage cross-functional trust.
- **Ignoring the interaction between forecast accuracy and attainment**: Evaluating schedule attainment in isolation from item-level forecast accuracy and schedule stability metrics risks misattributing a forecast quality or governance problem to an execution capability problem, or vice versa.
- **Setting attainment targets without item-appropriate tolerances**: Applying a single, uniform attainment tolerance across items with very different lead times, lot sizes, and demand volatility can produce misleading comparisons — a long-lead-time, highly customized item may reasonably warrant a different tolerance than a high-volume, stable-demand item. [Inference: appropriate tolerance-setting methodology varies by industry and item characteristics, and should be calibrated to the specific cost of variance for each item category rather than applied as a single company-wide standard]

**Conclusion**

Schedule attainment and MPS performance measurement together provide the feedback loop that closes the master scheduling process: verifying not just whether the schedule was well-planned (forecast accuracy) but whether it was reliably executed (attainment), while schedule stability metrics provide essential context for correctly attributing gaps to either planning quality or execution/governance discipline. A mature measurement approach examines all three dimensions together rather than any single metric in isolation, driving targeted, correctly-attributed continuous improvement.

### Related Topics

- MPS Stability, Freezing, and Rescheduling Policies
- Purpose and Role of the Master Production Schedule
- S&OP Metrics and Performance Reviews
- Demand Time Fence and Planning Time Fence
- Rough Cut Capacity Planning Validation
- Order Policies and Lot Sizing in the MPS