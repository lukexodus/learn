## MRP Performance Measures: Schedule Adherence and Plan Stability

### Overview

Schedule Adherence and Plan Stability are the two performance measures most specific to evaluating the *health of the planning process itself*, as distinct from broader supply chain outcome metrics like fill rate or inventory turns. **Schedule adherence** measures whether orders execute according to their planned dates and quantities. **Plan stability** measures how much the plan itself changes between successive MRP runs, independent of whether those changes are ultimately "correct." Together, these two measures diagnose whether the planning system is producing a plan that is both accurate (adherence) and usable (stable) — a plan can fail on either dimension independently, and the two failure modes require different corrective responses.

### Key Points

- **Schedule adherence** answers the question: *did execution match the plan?* It is typically measured by comparing actual completion/receipt dates and quantities against the originally planned or firmed dates and quantities for a representative sample of orders over a period.
- **Plan stability (the inverse of "nervousness")** answers a different question: *how much did the plan itself change before execution occurred?* A plan can be perfectly adhered to (every order executed exactly as its *final* version specified) while still having been highly unstable — churning through many revisions before settling — which creates real operational cost (wasted communication, repeated supplier/shop floor replanning) even though the adherence metric alone wouldn't reveal it.
- **Why both metrics are needed together**: Optimizing for adherence alone can be gamed by simply not changing the plan even when changes are warranted (yielding perfect "adherence" to a plan that no longer reflects reality) — this is why plan stability must be measured as a complementary, not substitute, metric. Conversely, optimizing purely for stability (freezing the plan aggressively) sacrifices the plan's ability to respond to genuine, warranted change.
- **Common schedule adherence metrics**:
  - *On-Time Delivery/Completion Rate*: Percentage of orders received/completed on or before their planned due date.
  - *Quantity Adherence*: Percentage of orders received/completed at the exact planned quantity (versus over- or under-delivery).
  - *Schedule Variance (days)*: Average or distribution of the difference between planned and actual completion date, capturing not just whether an order was late/early but by how much.
  - *First-Pass Schedule Adherence*: Percentage of orders that required zero reschedule messages between initial planning and final execution — a stricter measure than simple on-time completion, since it also penalizes orders that were late-but-eventually-rescheduled-to-match rather than truly stable from the start.
- **Common plan stability / nervousness metrics**:
  - *Reschedule Frequency*: Count or percentage of open orders receiving a reschedule (in or out) message per MRP run or per period.
  - *Reschedule Magnitude*: Average number of days an order's date changes when rescheduled — distinguishing minor date drift from major schedule disruption.
  - *Planned Order Volatility*: For still-planned (unreleased) orders, the frequency and magnitude of quantity/date changes across successive MRP regenerations before the order is eventually released.
  - *Firm Order Change Rate*: Specifically tracking how often *firm/released* orders (which should be more stable by design) still receive reschedule/cancel recommendations — a higher-severity signal than churn among still-planned orders, since firm order changes carry real re-communication and re-commitment costs.
- **Segmentation matters for both metrics**: Aggregate, company-wide adherence and stability figures can mask significant variation by item class, supplier, or product line; a chronically unstable subset of items can be hidden within an otherwise healthy overall average, so both metrics are typically most useful when reported at a segmented level (by ABC/XYZ class, by supplier, by planner portfolio) alongside the aggregate.
- **Root-cause linkage back to earlier chapter content**: Poor schedule adherence commonly traces back to inaccurate lead times, unreliable supplier performance, or capacity infeasibility not caught before release; poor plan stability commonly traces back to overly reactive time fence settings, lot-sizing rules mismatched to demand variability, or forecast volatility feeding directly into the plan without adequate smoothing — connecting these measures directly back to the parameter tuning and sensitivity analysis process.

### Illustrative Metric Definitions

**On-Time Delivery Rate:**

$$OTD = \frac{\text{Orders Completed On or Before Planned Due Date}}{\text{Total Orders Completed}} \times 100\%$$

**Reschedule Frequency Rate:**

$$RFR = \frac{\text{Number of Orders Receiving a Reschedule Message}}{\text{Total Open Orders}} \times 100\%$$

**First-Pass Schedule Adherence** — the intersection metric capturing both dimensions simultaneously:

$$FPSA = \frac{\text{Orders Completed On-Time With Zero Reschedules}}{\text{Total Orders}} \times 100\%$$

### Example: Interpreting the Two Metrics Together

A planner's portfolio shows the following quarterly results for two different item categories:

| Metric | Category A (Fasteners) | Category B (Custom Electronics) |
| --- | --- | --- |
| On-Time Delivery Rate | 97% | 82% |
| Reschedule Frequency Rate | 3% | 41% |
| First-Pass Schedule Adherence | 95% | 38% |

**Interpretation**:

- *Category A* shows both high adherence and high stability — the plan is accurate and rarely needs to change, indicating well-tuned parameters and reliable supply for this category.
- *Category B* shows moderate-but-imperfect adherence (82%) alongside very high instability (41% reschedule rate) — the low First-Pass Schedule Adherence (38%) reveals that most on-time deliveries in this category were only achieved *after* significant replanning, not because the original plan was accurate. This pattern typically points toward genuinely volatile demand, unreliable custom-component lead times, or both — warranting a targeted sensitivity analysis and possibly a differentiated planning parameter policy (e.g., larger safety stock, longer planning buffers) specifically for Category B rather than treating it identically to Category A.

This contrast illustrates why relying on On-Time Delivery Rate alone would have significantly understated the planning difficulty and operational cost associated with Category B — the plan stability metric surfaces a problem the adherence metric alone conceals.

### Diagram: Schedule Adherence and Plan Stability as Complementary Diagnostics (svg_diagram)

```mermaid
flowchart TD
    A[MRP Performance Measurement] --> B[Schedule Adherence]
    A --> C[Plan Stability]
    B --> D[On-Time Delivery Rate]
    B --> E[Quantity Adherence]
    B --> F[Schedule Variance in Days]
    C --> G[Reschedule Frequency]
    C --> H[Reschedule Magnitude]
    C --> I[Firm Order Change Rate]
    D --> J{Both High?}
    G --> J
    J -->|Yes| K[Well-Tuned, Reliable Plan]
    J -->|Adherence High, Stability Low| L[Plan Achieved Only Through Heavy Replanning - Hidden Cost]
    J -->|Adherence Low, Stability High| M[Plan Consistently Wrong But Not Being Corrected]
    J -->|Both Low| N[Fundamentally Unreliable Planning Environment]
    L --> O[Investigate Demand Volatility / Supplier Reliability]
    M --> P[Investigate Whether Time Fence Suppresses Needed Changes]
    N --> Q[Comprehensive Parameter and Root-Cause Review]
```

### Common Pitfalls

- **Reporting adherence without stability, or vice versa**: Either metric in isolation can present a misleadingly favorable picture, as the Category B example demonstrates — a complete performance picture requires both.
- **Setting stability targets that discourage warranted change**: If planners are evaluated primarily on minimizing reschedule counts, they may become reluctant to accept or generate legitimate reschedule messages even when conditions genuinely warrant it, sacrificing plan accuracy to protect a stability score.
- **Aggregating across heterogeneous item populations**: A single company-wide adherence or stability figure blending highly stable commodity items with highly volatile custom items produces a number that doesn't represent the true performance of either group well, and can mask a specific problem category needing attention.
- **Ignoring the cost asymmetry between planned-order churn and firm-order churn**: Treating all reschedule activity as equally significant fails to recognize that instability among still-planned (unreleased) orders is a normal, low-cost part of MRP's iterative refinement, while instability among *firm* orders carries real re-communication and re-commitment costs and deserves separate, more serious tracking.
- **Using these metrics purely for individual planner performance evaluation without systemic context**: Since adherence and stability often reflect underlying parameter tuning, supplier reliability, and demand volatility factors substantially outside an individual planner's direct control, evaluating planners solely on these aggregate metrics without accounting for portfolio composition can produce unfair or counterproductive incentives. [Inference — the appropriate weighting of systemic versus individual factors in performance evaluation is an organizational design choice, not a universal formula]
- **No trend tracking over time**: Point-in-time snapshots of adherence and stability miss whether the situation is improving or deteriorating; both metrics are most valuable when tracked as a trend line correlated against known changes (parameter adjustments, supplier changes, new product introductions) to assess whether corrective actions are actually working.

### Related Topics

- System Nervousness and Planning Parameter Tuning
- Secondary Reports: Exception, Performance, and Planning Reports
- Action Messages: Release, Reschedule In, Reschedule Out, and Cancel
- Order Release and Firming Decisions
- Planning Parameter Tuning and Sensitivity Analysis
- ABC/XYZ Segmentation for Differentiated Performance Targets
- Supplier Performance Management and Lead Time Reliability