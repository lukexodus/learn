## Predictive and Prescriptive Analytics


### Definition and Context

Predictive analytics uses statistical and machine learning models to forecast future states of the supply chain—demand, lead time, supplier risk, disruption likelihood—based on historical and real-time data patterns. Prescriptive analytics extends this further: rather than only forecasting what is likely to happen, it recommends or determines the specific action that should be taken in response, typically by combining a predictive forecast with an optimization or decision-logic layer. For tiered network architecture, this distinction is foundational: predictive analytics informs planning, while prescriptive analytics informs (and, in more automated deployments, executes) decisions—the latter is the analytical foundation underlying the self-healing and agentic systems described elsewhere in this chapter.

### The Analytics Maturity Spectrum

| Stage | Question Answered | Example Output |
| --- | --- | --- |
| Descriptive | What happened? | Historical on-time delivery rate by supplier |
| Diagnostic | Why did it happen? | Root-cause analysis of a lead-time spike |
| Predictive | What is likely to happen? | Forecasted demand, probability of supplier disruption |
| Prescriptive | What should we do about it? | Recommended reallocation, reorder quantity, or sourcing switch |

Most mature supply chain organizations operate across all four stages simultaneously for different decision types, but the architectural frontier—and the focus of ongoing investment—lies in extending prescriptive capability into a larger share of routine and exception-handling decisions.

### Core Predictive Analytics Applications

**Key Points**

- **Demand forecasting**: time-series and machine learning models predicting future demand at varying levels of granularity (SKU, region, channel), increasingly incorporating external signals (weather, macroeconomic indicators, social sentiment) alongside historical sales data
- **Uncertainty-aware forecasting**: rather than producing a single point estimate, modern predictive systems generate a range of outcomes (e.g., P10/P50/P90 percentile forecasts) that capture volatility across demand, lead time, and supply signals, giving planners and downstream optimization models a realistic view of forecast confidence rather than false precision
- **Supplier and disruption risk scoring**: predictive models estimating the likelihood of supplier financial distress, quality failure, or geopolitical disruption based on structured and unstructured (e.g., news, filings) data
- **Lead-time and transit-time prediction**: forecasting expected transit duration accounting for current corridor conditions (see Maritime Chokepoints and Corridor Risk), rather than relying on static historical averages
- **Predictive maintenance**: forecasting equipment or facility failure likelihood to enable proactive intervention before a disruption occurs

### Core Prescriptive Analytics Applications

- **Constraint-aware optimization**: using techniques such as mixed-integer linear programming and optimization solvers to produce resilient, feasible operational plans (inventory allocation, production scheduling, transportation routing) that respect real-world constraints like capacity, cost, and lead time
- **Scenario-based plan selection**: running parallel demand or disruption scenarios and automatically selecting an optimal procurement or allocation plan rather than presenting a single static plan for manual selection
- **Recommended corrective actions**: generating specific, actionable recommendations (which alternate supplier to activate, how much buffer stock to release) in response to a detected deviation, rather than merely flagging that a deviation occurred
- **Dynamic reordering and rebalancing recommendations**: continuously recalculating optimal reorder points and safety stock levels as new demand and supply signals arrive, rather than relying on static, periodically recalculated parameters

### Predictive-to-Prescriptive Pipeline

```mermaid
flowchart TD
    A[Data Ingestion: Internal + External Signals] --> B[Predictive Layer: Forecast with Uncertainty Range]
    B --> C[Prescriptive Layer: Constraint-Aware Optimization]
    C --> D[Candidate Action or Plan Generated]
    D --> E{Validated via Simulation or Digital Twin?}
    E -->|Yes| F{Within Autonomous Action Guardrails?}
    E -->|No| G[Refine Constraints, Re-Optimize]
    F -->|Yes| H[Execute Recommended Action]
    F -->|No| I[Present Recommendation to Human Planner]
    G --> C
    I --> J{Planner Approves?}
    J -->|Yes| H
    J -->|No| K[Log Rationale, Adjust Model Feedback]
    H --> L[Monitor Outcome vs. Prediction]
    K --> L
    L --> A
```

### Architectural Placement Within the Broader Technology Stack

- Predictive and prescriptive analytics form the analytical core beneath the broader capabilities described in Artificial Intelligence in Supply Chain Decision Making and the autonomous execution layer described in Autonomous Supply Chains and Self Healing Networks—the forecasting and optimization engines referenced in those topics are, architecturally, this discipline in applied form
- These capabilities feed the signal-monitoring layer of Continuous Architecture Review and Refresh, where deviation from predicted performance is the trigger that initiates a review cycle
- Prescriptive outputs that recommend structural network changes (rather than routine operational adjustments) should be routed through Architecture Governance and Compliance Review before implementation, since the materiality of a prescriptive recommendation can range from a routine reorder to a major sourcing shift

### Example: Prescriptive Response to a Forecasted Demand Spike

A retailer's predictive layer forecasts a demand spike for a seasonal product category, with a wide uncertainty range reflecting historical volatility in that category's demand pattern.

1. The predictive model outputs a P10/P50/P90 forecast range rather than a single number, flagging that the P90 scenario would exceed current committed supply by a material margin
2. The prescriptive optimization layer evaluates several response options against this uncertainty range: increasing safety stock, expediting a portion of the order via faster (costlier) transportation, and pre-negotiating flexible capacity with the primary supplier
3. Given cost constraints, the optimization engine recommends a blended response: moderate safety stock increase plus a flexible-capacity clause with the supplier, rather than the most expensive full-expedite option
4. Because the recommended action involves a supplier contract modification above the routine autonomous threshold, it is routed to a human category manager for approval rather than executed automatically
5. The category manager approves the recommendation; actual demand outcomes are tracked against the forecast range afterward to calibrate the model for future seasonal cycles

[Inference] The specific forecast ranges, response options, and approval outcome in this example are illustrative; actual prescriptive recommendations depend on the specific product category, cost structure, and supplier relationship, and require empirical validation against realized demand.

### Metrics for Analytics Program Effectiveness

- Forecast accuracy metrics (e.g., mean absolute percentage error) tracked by category and compared against uncertainty range calibration (whether realized outcomes fall within predicted P10/P90 bounds at the expected rate)
- Percentage of prescriptive recommendations accepted without modification by human decision-makers, tracked over time as a proxy for model trust and quality
- Reduction in exception-handling cycle time attributable to prescriptive recommendations versus prior manual planning processes
- Realized cost or service-level improvement from prescriptive-recommended actions versus a baseline of standard/default responses

### Common Pitfalls

- Relying on single-point forecasts without uncertainty quantification, giving downstream optimization and human decision-makers a false sense of precision
- Deploying prescriptive recommendations without adequate digital twin or simulation validation, risking infeasible or counterproductive recommended actions
- Treating all prescriptive outputs as equally suited for autonomous execution, rather than calibrating the human-approval boundary to the materiality of each recommendation type
- Failing to track realized outcomes against predictions systematically, missing the feedback loop needed to improve model calibration and prescriptive recommendation quality over time

**Related Topics**

- Artificial Intelligence in Supply Chain Decision Making
- Autonomous Supply Chains and Self Healing Networks
- Digital Twin Modeling for Supply Chain Networks
- Continuous Architecture Review and Refresh
- Strategic Inventory and Buffer Stock Design