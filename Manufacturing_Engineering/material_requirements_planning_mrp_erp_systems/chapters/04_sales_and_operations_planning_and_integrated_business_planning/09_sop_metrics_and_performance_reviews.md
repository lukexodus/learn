## S&OP Metrics and Performance Reviews


### Definition and Purpose

S&OP metrics and performance reviews comprise the measurement system used to evaluate both the *outputs* of the planning process (forecast accuracy, plan adherence, service levels) and the *health of the process itself* (meeting discipline, decision closure rates, cycle time). Performance reviews are the structured mechanism — typically embedded within the Data Gathering step and revisited at the Executive meeting — by which these metrics are tracked over time, root-caused, and used to drive continuous improvement in the planning cycle.

A critical distinction underlying this topic: S&OP metrics fall into two categories that are often conflated but serve different purposes — **process/outcome metrics** (did the plan match reality) and **process health/governance metrics** (is the process itself being executed with discipline). A mature review examines both, since a process can produce accurate forecasts yet still be governed poorly, or vice versa.

### Metrics Taxonomy

```mermaid
flowchart TD
    A[SOP Metrics] --> B[Forecast Accuracy Metrics]
    A --> C[Plan Adherence Metrics]
    A --> D[Service and Inventory Metrics]
    A --> E[Financial Metrics]
    A --> F[Process Health Metrics]

    B --> B1[MAPE, WMAPE, Bias, FVA]
    C --> C1[Demand Plan vs Actual, Supply Plan vs Actual]
    D --> D1[Fill Rate, OTIF, Days of Inventory]
    E --> E1[Margin Variance vs Budget, Revenue Variance]
    F --> F1[Meeting Attendance, Decision Closure Rate, Cycle Time]
```

### Forecast Accuracy Metrics

**Key Points**

- **MAPE (Mean Absolute Percentage Error)**: The most common forecast accuracy metric, expressed as the average absolute percentage deviation between forecast and actual.

$$MAPE = \frac{1}{n}\sum_{t=1}^{n}\left|\frac{A_t - F_t}{A_t}\right| \times 100\%$$

where $A_t$ is actual demand and $F_t$ is forecast demand in period $t$.

- **WMAPE (Weighted MAPE)**: Preferred over simple MAPE for aggregate/family-level review because it avoids the distortion that standard MAPE suffers when individual actuals are near zero (a known mathematical weakness of MAPE for low-volume items):

$$WMAPE = \frac{\sum_{t=1}^{n}|A_t - F_t|}{\sum_{t=1}^{n}A_t} \times 100\%$$

- **Bias**: Measures systematic over- or under-forecasting direction (unlike MAPE, which is direction-agnostic):

$$Bias = \frac{1}{n}\sum_{t=1}^{n}\frac{F_t - A_t}{A_t} \times 100\%$$

A persistent positive bias indicates chronic over-forecasting (typically driving excess inventory); a persistent negative bias indicates chronic under-forecasting (typically driving stockouts and expediting costs).

- **Forecast Value Added (FVA)**: Measures whether manual/judgmental adjustments to the statistical baseline forecast actually improve accuracy — a critical metric for evaluating whether the demand planning/consensus process is adding value or introducing noise.

$$FVA = MAPE_{statistical\ baseline} - MAPE_{final\ consensus\ forecast}$$

A positive FVA justifies the resource cost of the consensus process; a persistently negative or near-zero FVA is a signal that manual overrides should be reduced or that the override process needs redesign.

**Example** — Forecast accuracy tracking:

| Product Family | Statistical Baseline MAPE | Consensus Forecast MAPE | FVA | Bias |
| --- | --- | --- | --- | --- |
| Family A | 18% | 12% | +6% | -2% (slight under-forecast) |
| Family B | 14% | 16% | -2% | +9% (over-forecast) |
| Family C | 22% | 15% | +7% | -1% |

Family B's negative FVA and high positive bias signal that the consensus overrides are degrading accuracy and systematically over-forecasting — a candidate for process investigation.

### Plan Adherence Metrics

**Key Points**

- **Demand Plan Adherence**: Compares the *approved* S&OP demand plan (not the raw statistical forecast) against actual sales, measuring whether the organization executed to what it committed.
- **Supply Plan Adherence**: Compares planned production/supply output against actual output, isolating execution failures (e.g., unplanned downtime, material shortages) from planning failures.
- Distinguishing plan adherence from forecast accuracy is important: a demand forecast can be reasonably accurate while supply still fails to execute to the resulting plan, and these require different corrective actions (demand sensing improvements versus operational execution improvements).

### Service and Inventory Metrics

| Metric | Definition | Typical Use |
| --- | --- | --- |
| Fill Rate | % of demand fulfilled from available stock without backorder | Customer service level indicator |
| OTIF (On-Time-In-Full) | % of orders delivered complete and on the promised date | Combined service and reliability measure |
| Days of Inventory (DOI) | Average inventory measured in days of forward supply/consumption | Working capital and obsolescence risk indicator |
| Inventory Turns | Ratio of COGS to average inventory value over a period | Capital efficiency indicator |

### Financial Performance Metrics

**Key Points**

- **Revenue and Margin Variance vs. Budget/AOP**: The primary financial output metric reviewed at the Executive/Management Business Review level, decomposed via the margin bridge (volume, price/mix, cost variances) discussed in financial reconciliation.
- **Rolling Financial Forecast (RFF) Accuracy**: Measures how accurately the monthly reforecast, produced through the S&OP/IBP cycle, predicted actual financial results — a key metric for evaluating whether the process is genuinely improving business predictability, which is often cited as IBP's primary value proposition to the CFO.

### Process Health Metrics

**Key Points**

- **Meeting cadence adherence**: Percentage of scheduled S&OP/IBP meetings held on time without cancellation or key-attendee absence — a leading indicator of governance erosion.
- **Decision closure rate**: Percentage of decisions logged at the Executive meeting that were actually implemented by their target date, directly measuring whether governance is producing binding action rather than only discussion.
- **Escalation ratio**: Proportion of gaps resolved at the working/Pre-SOP level versus those requiring executive escalation — a rising escalation ratio over time can indicate either genuinely increasing business volatility or declining working-level decision authority/discipline.
- **Cycle time**: Elapsed time from month-end close to Executive meeting completion; extended cycle times reduce the plan's relevance by the time it is approved, particularly in volatile demand environments.

**Example** — Process health scorecard:

| Metric | Target | Actual (Trailing 3-Month Avg) | Status |
| --- | --- | --- | --- |
| Meeting Cadence Adherence | 100% | 92% | Below target |
| Decision Closure Rate | ≥90% | 78% | Below target |
| Escalation Ratio (gaps to Exec) | ≤15% | 22% | Below target |
| Cycle Time (close to Exec meeting) | ≤10 business days | 12 business days | Below target |

### Performance Review Cadence and Structure

```mermaid
flowchart LR
    A[Monthly: Metrics reviewed within Data Gathering step] --> B[Monthly: Executive meeting reviews prior decision closure]
    B --> C[Quarterly: Deeper root-cause review of accuracy/adherence trends]
    C --> D[Annually: Process maturity assessment and governance recalibration]
```

**Key Points**

- Metrics should be reviewed at the frequency matching the decision they inform: forecast accuracy and plan adherence are naturally reviewed monthly (aligned to the S&OP cycle), while process health and maturity are often better assessed quarterly or annually to avoid over-reacting to single-month noise.
- Root-cause analysis, not just metric reporting, is what converts a scorecard into process improvement — a metric review that identifies a miss without a documented corrective action rarely changes subsequent performance.
- Benchmarking against industry-typical ranges (commonly cited targets are family-level forecast accuracy in the 70–85% range, i.e., MAPE roughly 15–30%, depending on industry volatility) provides useful external calibration, though targets should ultimately be set based on the specific cost of forecast error in a given business context. [Inference: benchmark ranges vary considerably by industry (e.g., fashion/short-lifecycle goods versus stable industrial commodities), and cited industry figures should be treated as general orientation rather than precise targets]

### Common Pitfalls

- **Metric overload**: Tracking too many metrics dilutes management attention; a focused scorecard with a small number of well-understood, decision-linked metrics is generally more effective than a comprehensive but unused dashboard.
- **Measuring accuracy without measuring value-add (skipping FVA)**: Without FVA, organizations cannot distinguish a demand planning process that is genuinely improving forecasts from one that is adding cost and noise through excessive manual override.
- **Ignoring process health metrics**: Focusing exclusively on forecast accuracy while ignoring meeting cadence, decision closure, and escalation ratio metrics can mask a governance breakdown even while output metrics look acceptable in the short term.
- **Punitive use of accuracy metrics**: Using forecast accuracy metrics to assign blame rather than to drive process improvement typically causes sandbagging behavior (deliberately padding or lowering forecasts to protect individual performance metrics), which degrades the very data the process depends on.

**Conclusion**

A well-designed S&OP metrics and performance review system measures both whether the plan matched reality (accuracy, adherence, service, financial variance) and whether the process itself is functioning with discipline (cadence, decision closure, escalation behavior) — and uses both views together to drive targeted, root-caused continuous improvement rather than simple scorekeeping.

### Related Topics

- Monthly S&OP Cycle: Data, Demand, Supply, Pre-Meeting, and Executive Meeting
- Financial Reconciliation and Scenario Planning
- Executive Decision Making and Governance
- Forecast Value Added (FVA) Methodology
- Demand Sensing and Statistical Forecasting Techniques
- Inventory Optimization and Service Level Trade-offs