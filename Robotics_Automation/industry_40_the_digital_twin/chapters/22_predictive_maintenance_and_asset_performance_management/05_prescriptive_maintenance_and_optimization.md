## Prescriptive Maintenance and Optimization


### Definition and Scope

Prescriptive maintenance extends predictive maintenance by not only forecasting when an asset is likely to fail but also recommending the specific optimal action, timing, and resource allocation to address it, typically incorporating cost, operational constraints, and multi-asset scheduling considerations into the decision. Where predictive maintenance answers "when will this fail," prescriptive maintenance answers "what should be done, when, and with what resources, to minimize overall cost or risk." It represents the most analytically mature tier in the maintenance strategy spectrum, sitting above condition-based and predictive maintenance and typically requiring both a reliable Remaining Useful Life (RUL) estimate and an optimization layer that reasons over decision variables such as labor availability, spare parts inventory, and production schedule impact.

### Core Concepts

**Key Points**

- Prescriptive maintenance systems generally combine three inputs: a prognostic model output (RUL or failure probability distribution), a cost/constraint model (labor, parts, downtime cost), and an optimization or decision engine that searches for the action and timing that minimizes expected total cost or risk.
- The distinction from predictive maintenance is not always sharp in commercial tooling; a system is genuinely prescriptive when its output includes an actionable recommendation with justification (e.g., "replace bearing during the scheduled shutdown in 12 days rather than immediately"), not merely a forecast.
- Prescriptive systems frequently operate at the fleet or facility level rather than single-asset level, since optimal scheduling often depends on coordinating maintenance windows, shared technician resources, and spare parts availability across multiple assets simultaneously.

### Architecture

```mermaid
flowchart TD
    RUL[RUL / Failure Probability Estimate] --> OPT[Optimization Engine]
    COST[Cost Model: Labor, Parts, Downtime] --> OPT
    CONSTRAINT[Operational Constraints: Schedule, Crew, Inventory] --> OPT
    OPT --> SCENARIO[Scenario Evaluation]
    SCENARIO --> RECOMMEND[Prescriptive Recommendation]
    RECOMMEND --> ACTION[Specific Action + Timing]
    RECOMMEND --> JUSTIFY[Cost/Risk Justification]
    ACTION --> CMMS[(CMMS Work Order)]
```

**Component roles:**

- **Optimization Engine**: Applies mathematical optimization (linear programming, mixed-integer programming) or simulation-based approaches (Monte Carlo scenario evaluation) to search the space of possible maintenance timing and action decisions.
- **Cost Model**: Quantifies the economic trade-offs between premature replacement (wasted remaining life), reactive failure (unplanned downtime cost, secondary damage risk), and various scheduled intervention windows.
- **Constraint Layer**: Encodes practical limitations such as technician availability, spare parts lead time, and production schedule commitments that a purely technical RUL-based recommendation would otherwise ignore.

### Cost-Based Optimization Formulation

**Key Points**

A standard formulation for optimal maintenance timing balances the expected cost of premature intervention against the expected cost of failure, as a function of the chosen maintenance time $t_m$:

$$E[C(t_m)] = C_p \cdot R(t_m) + C_f \cdot (1 - R(t_m))$$

where $C_p$ is the cost of a planned/preventive intervention, $C_f$ is the cost of an unplanned failure (typically substantially higher, incorporating downtime and secondary damage), and $R(t_m)$ is the reliability function (probability of survival to time $t_m$) derived from the underlying reliability model. The optimal maintenance time minimizes this expected cost function, generally found where the marginal cost of waiting equals the marginal risk-weighted cost of failure.

This age-replacement-style cost model is a standard, well-established formulation in reliability and maintenance optimization literature; the specific optimal point depends on the shape of $R(t_m)$, which is why an accurate reliability or RUL model (as established in reliability engineering fundamentals) is a prerequisite for meaningful prescriptive output.

### Practical Example: Multi-Asset Maintenance Scheduling

**Scenario**: A facility with 15 pumps, each with an individual RUL estimate from its performance twin, must schedule maintenance interventions within a limited number of available technician-days per month, minimizing total expected cost while respecting a single upcoming planned production shutdown window.

**Example** (simplified optimization formulation):

```python
from scipy.optimize import linprog
import numpy as np

def prescriptive_schedule(asset_ruls, planned_shutdown_day, cost_preventive,
                           cost_reactive_per_day_early_risk, available_tech_days):
    """
    Simplified linear cost trade-off: scheduling far before RUL wastes
    remaining life (opportunity cost); scheduling after RUL risks
    reactive failure cost. This example scores candidate schedule days
    per asset and selects the least-cost feasible combination.
    """
    n_assets = len(asset_ruls)
    candidate_days = np.arange(0, planned_shutdown_day + 5)

    # Cost matrix: cost of scheduling each asset on each candidate day
    cost_matrix = np.zeros((n_assets, len(candidate_days)))
    for i, rul in enumerate(asset_ruls):
        for j, day in enumerate(candidate_days):
            if day < rul:
                # Opportunity cost of wasted remaining life
                cost_matrix[i, j] = cost_preventive + (rul - day) * 0.5
            else:
                # Risk-weighted reactive cost for scheduling after RUL
                overdue = day - rul
                cost_matrix[i, j] = cost_preventive + overdue * cost_reactive_per_day_early_risk

    # Selecting the minimum-cost feasible day per asset, subject to
    # available_tech_days capacity per day, is handled by the
    # optimization solver (integer programming in a full implementation)
    return cost_matrix
```

**Output**: Rather than scheduling each pump for maintenance immediately upon reaching a fixed RUL threshold, the optimization engine recommends consolidating seven of the fifteen pumps into the upcoming planned shutdown window (even though a few have moderate remaining RUL margin), since doing so avoids separate unplanned downtime events and reduces total technician mobilization cost, illustrating the characteristic prescriptive output: a specific, justified action plan rather than a per-asset threshold alert.

### Prescriptive vs. Predictive: Output Comparison

| Aspect | Predictive Maintenance Output | Prescriptive Maintenance Output |
| --- | --- | --- |
| Primary output | RUL estimate or failure probability | Specific recommended action + timing |
| Decision scope | Single asset | Often multi-asset/fleet-level |
| Considers cost/constraints | Not inherently | Yes, explicitly optimized |
| Typical consumer | Maintenance engineer (interprets forecast) | Maintenance planner (executes recommendation) |
| Underlying technique | Statistical/ML forecasting | Forecasting + optimization/decision engine |

### Common Pitfalls

- **Optimizing on an inaccurate cost model**: Prescriptive recommendations are only as good as the underlying cost assumptions; underestimating the true cost of unplanned downtime (including secondary damage, safety risk, or contractual penalties) systematically biases the optimizer toward under-maintaining assets.
- **Ignoring constraint interdependencies**: A recommendation that appears cost-optimal at the single-asset level can be infeasible or suboptimal at the facility level if it does not account for shared constraints such as technician certification requirements or spare parts shared across multiple asset types.
- **Treating optimizer output as infallible**: [Inference] Because prescriptive systems combine multiple modeling layers (prognostics, cost estimation, optimization), compounding uncertainty across these layers means the recommended action should generally be reviewed by an experienced maintenance planner rather than executed fully automatically, particularly for safety-critical or high-consequence assets, though the appropriate level of human oversight varies by organizational risk tolerance and asset criticality.
- **Static cost parameters**: Cost models that are not periodically updated to reflect current labor rates, parts pricing, or production value can produce increasingly outdated recommendations over time; treating the cost model as a living input, refreshed alongside the reliability model, is standard practice for maintaining recommendation quality.

### Illustrative Diagram: Cost Trade-off Curve for Optimal Maintenance Timing

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320" font-family="sans-serif">
<text x="350" y="25" font-size="16" font-weight="bold" text-anchor="middle">Expected Cost vs Maintenance Timing (svg_diagram)</text>
<line x1="60" y1="270" x2="650" y2="270" stroke="#333" stroke-width="1.5" />
<line x1="60" y1="270" x2="60" y2="60" stroke="#333" stroke-width="1.5" />
<text x="355" y="300" font-size="12" text-anchor="middle">Maintenance Time (t_m)</text>
<text x="25" y="165" font-size="12" text-anchor="middle" transform="rotate(-90, 25, 165)">Expected Cost</text>
<path d="M 100 90 Q 250 250 350 260" fill="none" stroke="#3a8a3a" stroke-width="2" stroke-dasharray="4" />
<text x="140" y="80" font-size="11" fill="#3a8a3a">Wasted-Life Cost (early)</text>
<path d="M 350 260 Q 450 250 600 90" fill="none" stroke="#a02c2c" stroke-width="2" stroke-dasharray="4" />
<text x="560" y="80" font-size="11" fill="#a02c2c">Failure Risk Cost (late)</text>
<path d="M 100 200 Q 250 155 350 155 Q 450 155 600 200" fill="none" stroke="#2c5f8a" stroke-width="3" />
<text x="350" y="140" font-size="11" text-anchor="middle" fill="#2c5f8a">Total Expected Cost</text>
<circle cx="350" cy="155" r="5" fill="#6a3fa0" />
<text x="350" y="180" font-size="11" text-anchor="middle" fill="#6a3fa0" font-weight="bold">Optimal t_m</text>
</svg>

### Related Topics

- Remaining useful life estimation techniques and uncertainty quantification
- Reliability engineering fundamentals and age-replacement cost models
- Mixed-integer optimization for multi-asset maintenance scheduling
- Condition-based versus predictive maintenance strategy selection
- Spare parts inventory optimization linked to prognostics
- CMMS/EAM integration for automated work-order generation
- Human-in-the-loop decision review for safety-critical maintenance actions