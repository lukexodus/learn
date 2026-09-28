## Preventive, Predictive, and Corrective Maintenance Economics


### Overview

Preventive, predictive, and corrective maintenance are the three primary maintenance strategies used to manage asset reliability and availability, each with a distinct cost structure and a different relationship to the failure patterns described under Failure Rates and the Bathtub Curve. Choosing among them — or, more commonly, blending them across different components of a system — is a central economic decision in reliability and maintenance economics, since the wrong strategy applied to a given failure mode can mean spending on maintenance that provides little benefit, or conversely under-maintaining a component in a way that produces avoidable downtime cost.

### The Three Maintenance Strategies Defined

- **Corrective maintenance (CM)**: maintenance performed only after a failure has occurred, aiming to restore the system to operational status. Sometimes called "run-to-failure" or reactive maintenance.
- **Preventive maintenance (PM)**: maintenance performed on a fixed schedule (time-based or usage-based, e.g., every 6 months or every 10,000 operating hours) regardless of the component's actual condition, intended to prevent failure before it occurs.
- **Predictive maintenance (PdM)**: maintenance triggered by monitored condition data (vibration, temperature, performance degradation, error rates) rather than a fixed schedule, intended to intervene only when evidence indicates failure risk is rising — sometimes called condition-based maintenance (CBM).

**Key Points**

- These three strategies are not mutually exclusive at the system level — most real systems apply different strategies to different components or failure modes, based on which strategy is most cost-effective for that specific case.
- The appropriate strategy for a given component depends heavily on which phase of the bathtub curve that component's failure behavior corresponds to: corrective maintenance is often appropriate during the useful-life (constant failure rate) phase, since failures are random and not preventable by schedule; preventive maintenance is more appropriate for components with a clear, predictable wear-out phase; predictive maintenance is valuable wherever a measurable precursor to failure exists, regardless of which phase the failure mode corresponds to.

```mermaid
flowchart TD
    A["Failure Mode Characteristics (svg_diagram)"] --> B{Random, Constant-Rate Failure?}
    B -->|Yes| C[Corrective Maintenance Often Appropriate]
    B -->|No: Age-Related Wear-Out| D{Measurable Failure Precursor Exists?}
    D -->|Yes| E[Predictive Maintenance]
    D -->|No| F[Preventive Scheduled Maintenance]
```

### Corrective Maintenance Economics

**Key Points**

- Corrective maintenance minimizes routine maintenance spending (no scheduled intervention cost) but maximizes downtime risk exposure, since failures occur unpredictably and are addressed only after they impact operations.
- This strategy is economically rational for components with low failure consequence (a failure is cheap and quick to fix, with minimal downtime impact), components with genuinely random constant-rate failure behavior (where scheduled replacement would not reduce failure probability), and low-value or easily substitutable components where the cost of monitoring or scheduling exceeds the cost of occasional failure.
- The total cost under a pure corrective strategy is the expected number of failures (driven by MTBF, as covered under Mean Time Between Failures and Mean Time to Repair) multiplied by the cost per failure event (repair cost plus downtime cost, as covered under Availability and Downtime Cost Modeling).

$$C_{CM} = \frac{\text{Operating Time}}{MTBF} \times (C_{repair} + C_{downtime})$$

### Preventive Maintenance Economics

**Key Points**

- Preventive maintenance trades routine, planned maintenance spending for reduced (but not eliminated) unplanned failure risk — it does not prevent all failures, since some will still occur before the scheduled interval, but it aims to intercept most wear-out-driven failures before they happen.
- This strategy is economically rational for components with a well-characterized wear-out phase (a Weibull shape parameter meaningfully greater than 1, per the failure rate modeling discussed under failure rates and the bathtub curve), where failure probability rises predictably with age or usage.
- The optimal preventive maintenance interval balances two opposing cost effects: intervening too early wastes remaining useful component life and incurs unnecessary maintenance cost; intervening too late allows failure probability (and the associated downtime/repair cost) to rise. The total cost function under a preventive strategy with interval $T$:

$$C_{PM}(T) = \frac{C_{scheduled}}{T} + \frac{Q(T)}{T} \times (C_{repair} + C_{downtime} - C_{scheduled})$$

Where $C_{scheduled}$ is the cost of a scheduled preventive intervention, $Q(T)$ is the probability of failure before reaching interval $T$ (increasing with $T$ for a wear-out failure mode), and the second term captures the added expected cost when a failure occurs before the scheduled maintenance is performed. The optimal interval $T^*$ minimizes this total cost function.

- Applying preventive maintenance to a component with genuinely random, constant-rate failure behavior tends to waste cost without meaningfully reducing failure probability, since scheduled replacement does not address random failure causes — this is a common and avoidable inefficiency when preventive maintenance policies are applied uniformly across a system without accounting for each component's actual failure behavior.

### Predictive Maintenance Economics

**Key Points**

- Predictive maintenance requires an upfront investment in condition-monitoring capability (sensors, monitoring software, data analysis) that neither corrective nor pure preventive strategies require, making it economically favorable primarily where this monitoring investment is offset by more efficient timing of interventions.
- The core economic advantage of predictive maintenance over preventive maintenance is more precise timing: rather than intervening on a fixed schedule that may be too early (wasting remaining life) or too late (risking failure), predictive maintenance intervenes closer to the actual point of rising failure risk, reducing both wasted component life and unplanned failure risk simultaneously.
- The total cost under a predictive strategy includes the monitoring infrastructure cost (often largely fixed, amortized across many components or a longer time horizon) plus the cost of interventions triggered by condition data, which should be lower in expectation than the failure-event cost avoided:

$$C_{PdM} = C_{monitoring} + \sum(\text{Triggered Interventions} \times C_{scheduled})$$

- Predictive maintenance is most cost-effective for high-value, high-consequence-of-failure components where the cost of unplanned downtime is large relative to the monitoring investment required, and where a measurable, reliable leading indicator of failure exists (vibration signatures for rotating machinery, temperature trends, error rate increases in software/hardware systems). Where no reliable leading indicator exists for a given failure mode, predictive maintenance cannot be applied to that failure mode regardless of monitoring investment.
- For software and IT systems specifically, predictive maintenance analogues include monitoring resource utilization trends, error rate trends, and performance degradation metrics to trigger proactive intervention (scaling, patching, component replacement) before a threshold-driven failure or outage occurs.

### Comparative Cost Structure

| Strategy | Upfront/Fixed Cost | Ongoing Routine Cost | Unplanned Failure Risk | Best Suited For |
| --- | --- | --- | --- | --- |
| Corrective | None | None (reactive only) | Highest | Random failures, low consequence, easily substitutable components |
| Preventive | Low | Moderate, scheduled | Moderate — some failures still occur before interval | Predictable wear-out with no available condition data |
| Predictive | High (monitoring investment) | Lower, precisely timed | Lowest | High-value, high-consequence components with measurable failure precursors |

### Selecting a Strategy: A Decision Framework

1. Characterize the failure mode's behavior (random/constant-rate vs. age-related wear-out) using available failure data or, absent sufficient data, engineering judgment about the underlying physical or technical failure mechanism.
2. For random, constant-rate failure modes, default toward corrective maintenance unless failure consequence (downtime cost, safety risk) is high enough to justify redundancy or other mitigation instead.
3. For age-related wear-out failure modes, evaluate whether a reliable, cost-effective condition-monitoring indicator exists; if so, predictive maintenance is likely to be more cost-effective than fixed-interval preventive maintenance, particularly for high-consequence components.
4. Where no condition-monitoring indicator is available for a wear-out failure mode, use preventive maintenance with an interval optimized against the total cost function balancing scheduled cost against expected failure risk.
5. Reassess strategy assignment periodically as failure data accumulates, since a component initially treated as random-failure may reveal an age-related pattern (or vice versa) once sufficient operational history exists.

### Example: LGU Document Management System

Applying these strategies to different components of a document management system (DMS) deployment:

- **Corrective maintenance**: applied to low-consequence, easily substitutable components such as individual user workstations, where failure is quickly remedied and downtime impact is limited to a single user.
- **Preventive maintenance**: applied to storage drives with a known, manufacturer-documented wear-out characteristic, replaced on a fixed schedule (e.g., before reaching a specified operating-hour threshold) rather than waiting for failure, since drive wear-out is reasonably predictable by age/usage even without granular condition monitoring.
- **Predictive maintenance**: applied to the core database server, where monitoring disk health metrics (reallocated sector counts, read/write error rates), memory error rates, and performance degradation trends allows the IT office to schedule proactive replacement or intervention before an unplanned failure disrupts citizen-facing document services — justified by the high downtime cost (as estimated under Availability and Downtime Cost Modeling) associated with this particular, business-critical component.

**Next Steps**

- Failure Rates and the Bathtub Curve
- Mean Time Between Failures and Mean Time to Repair
- Availability and Downtime Cost Modeling
- Reliability-Centered Maintenance (RCM) Methodology
- Condition Monitoring Technology and Sensor Investment Justification
- Optimal Preventive Maintenance Interval Optimization