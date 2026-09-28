## Changeover and Downtime Costs

### Overview

Changeover and Downtime Costs quantify the financial impact of the time an asset spends not producing good output — whether due to planned product changeovers, unplanned equipment failures, or other stoppages. This category directly drives the Availability factor within Overall Equipment Effectiveness (OEE) and is one of the most commonly underestimated cost categories in Total Cost of Ownership (TCO) analysis, since its cost is largely opportunity-based rather than a direct cash outlay, making it easy to omit from simple budget-line cost models.

### Taxonomy of Downtime

**Key Points**

- **Planned Downtime**: scheduled stoppage excluded from Planned Production Time in most OEE conventions (e.g., scheduled maintenance windows, shift breaks with no production intent).
- **Changeover Downtime**: time spent reconfiguring equipment between product runs, including tooling exchange, program loading, and first-article verification — overlaps directly with the setup cost category in Tooling, Fixtures, and Setup Costs.
- **Unplanned/Breakdown Downtime**: unscheduled equipment failure requiring repair before production can resume.
- **Minor Stops**: brief interruptions (jams, misfeeds) typically under a few minutes, often not individually logged but cumulatively significant — captured in the Performance factor of OEE rather than Availability.
- **Starvation/Blocking Downtime**: a station stopped because it lacks upstream material (starved) or cannot output to a full downstream buffer (blocked) — a system-level rather than equipment-level downtime cause.

### Cost of Downtime Model

#### Direct Downtime Cost

$$C_{downtime} = T_{downtime} \times (R_{machine\ burden} + R_{labor\ idle})$$

Where $R_{machine\ burden}$ is the equipment's annualized ownership cost expressed hourly (depreciation, cost of capital, facility allocation) and $R_{labor\ idle}$ captures any operator labor cost incurred while the machine is down but staff remain paid.

#### Opportunity Cost of Lost Throughput

For downtime at a system bottleneck, the more significant cost is typically the lost contribution margin from foregone production, following the same bottleneck-costing logic introduced in Throughput and Capacity Cost Analysis:

$$C_{opportunity} = T_{downtime} \times Throughput_{rate} \times Contribution\ Margin_{unit}$$



$$C_{downtime,total} = C_{downtime,direct} + C_{opportunity}$$

**Example**

An unplanned two-hour breakdown occurs at a bottleneck station producing 85 units/hour with a $4.50/unit contribution margin, machine burden rate of $60/hour, and two idle operators at $28/hour each:

$$C_{direct} = 2 \times (60 + 2 \times 28) = 2 \times 116 = \$232$$



$$C_{opportunity} = 2 \times 85 \times 4.50 = \$765$$



$$C_{total} = 232 + 765 = \$997$$

The opportunity cost component ($765) substantially exceeds the direct cost component ($232) in this bottleneck scenario, illustrating why downtime cost estimates based only on labor and machine burden rates routinely understate the true financial impact when the affected equipment constrains system throughput.

### Changeover Cost Structure

Changeover cost combines the setup labor/tooling cost already modeled in Tooling, Fixtures, and Setup Costs with the throughput opportunity cost of the downtime itself:

$$C_{changeover,total} = C_{setup} + (T_{changeover} \times Throughput_{rate} \times Contribution\ Margin_{unit})$$

This total changeover cost, not merely the direct labor/tooling portion, is the correct figure to use when evaluating SMED (Single-Minute Exchange of Die) investment or when determining optimal batch size via the Economic Order Quantity (EOQ) framework, since the throughput opportunity cost is frequently the larger of the two components at a bottleneck resource.

### Breakdown Cost and Maintenance Strategy Trade-off

The relationship between maintenance investment and breakdown frequency/severity underlies the choice between reactive, preventive, and predictive maintenance strategies:

$$Total\ Maintenance-Related\ Cost = C_{PM} + C_{breakdown} \times f_{breakdown}$$

Where $C_{PM}$ is the annual cost of preventive/predictive maintenance activity and $f_{breakdown}$ is the expected frequency of unplanned failures under that maintenance regime.

```mermaid
flowchart TD
    A[Maintenance Strategy Choice] --> B[Reactive: Run to Failure]
    A --> C[Preventive: Time/Usage-Based]
    A --> D[Predictive: Condition-Based]
    B --> B1[Low PM Cost, High Breakdown Frequency and Severity]
    C --> C1[Moderate PM Cost, Reduced Breakdown Frequency]
    D --> D1[Higher Sensing/Analytics Cost, Lowest Breakdown Frequency]
    B1 --> E[Total Downtime Cost Curve]
    C1 --> E
    D1 --> E
    E --> F{Minimum Total Cost Point}
```

[Inference] The cost-minimizing maintenance strategy is generally not the one with the lowest direct maintenance spend, since under-investment in preventive or predictive maintenance typically shifts cost into higher-frequency, higher-severity breakdown events whose opportunity cost — particularly at bottleneck resources — often exceeds the maintenance investment that would have prevented them; the specific optimal balance is equipment- and application-dependent.

### Mean Time Between Failures and Mean Time to Repair

Two standard reliability metrics feed directly into downtime cost forecasting:

$$MTBF = \frac{Total\ Operating\ Time}{Number\ of\ Failures}$$



$$MTTR = \frac{Total\ Repair\ Time}{Number\ of\ Failures}$$



$$Expected\ Annual\ Downtime = \frac{Operating\ Hours_{annual}}{MTBF} \times MTTR$$

These metrics are standard inputs to Capital Equipment Selection Analysis, since equipment alternatives with published or vendor-referenced MTBF/MTTR data allow expected downtime cost to be modeled and compared prior to purchase, rather than discovered after the fact.

### Downtime Cost in TCO and Related Analyses

**Key Points**

- Downtime cost is one of the primary inputs to the Availability factor in Overall Equipment Effectiveness and Cost Impact, and should use the same bottleneck-aware opportunity-cost logic established in Throughput and Capacity Cost Analysis rather than a flat machine-rate calculation applied uniformly across all stations.
- Spare parts inventory and service contract decisions (evaluated as part of ongoing maintenance cost in Machine and Equipment Ownership Costs) directly affect MTTR, and should be sized against the opportunity cost of extended downtime rather than parts cost alone.
- In Automation and Robotics Economics, automated equipment often introduces new failure modes (controller faults, sensor drift, communication errors) with different MTBF/MTTR profiles than the manual process it replaces, and this should be explicitly modeled rather than assumed equivalent to the baseline process's downtime history.

### Common Pitfalls

**Key Points**

- Estimating downtime cost using only direct machine and labor burden rates, omitting the opportunity cost of lost throughput at bottleneck resources.
- Applying a uniform downtime cost rate across all stations in a line rather than distinguishing bottleneck downtime (full opportunity cost exposure) from non-bottleneck downtime (largely buffer-absorbed).
- Selecting a maintenance strategy based on minimizing direct maintenance spend without modeling the resulting breakdown frequency and its associated opportunity cost.
- Failing to separately track and cost minor stops, since their cumulative Performance-factor impact can exceed that of infrequent but individually larger breakdown events.
- Assuming vendor-published MTBF/MTTR figures transfer directly to the specific operating environment and maintenance practices of the purchasing organization. [Unverified] Actual field MTBF/MTTR often diverges from vendor test-bench figures due to differences in duty cycle, environmental conditions, and maintenance program maturity.

**Related Topics**

- Overall Equipment Effectiveness and Cost Impact
- Throughput and Capacity Cost Analysis
- Tooling, Fixtures, and Setup Costs
- Machine and Equipment Ownership Costs
- Predictive and Preventive Maintenance Cost Modeling
- Reliability-Centered Maintenance (RCM)
- Capital Equipment Selection Analysis