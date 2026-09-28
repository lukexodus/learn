## Descriptive, Diagnostic, Predictive, and Prescriptive Analytics


### Overview

Industrial analytics maturity is commonly framed as a four-stage progression, each stage answering a distinct question about plant operations and requiring increasingly sophisticated data, modeling, and computational capability. This maturity model is often visualized as an ascending curve where value and complexity increase together.

```mermaid
flowchart LR
    A[Descriptive
What happened?] --> B[Diagnostic
Why did it happen?]
    B --> C[Predictive
What will happen?]
    C --> D[Prescriptive
What should we do?]
```

### The Four Stages

| Stage | Core Question | Typical Technique | Output |
| --- | --- | --- | --- |
| Descriptive | What happened? | Aggregation, dashboards, reporting | Historical KPIs, trend charts |
| Diagnostic | Why did it happen? | Drill-down, correlation analysis, root cause analysis | Causal explanations |
| Predictive | What will happen? | Statistical/ML forecasting, regression, classification | Probability of future events |
| Prescriptive | What should we do? | Optimization, simulation, reinforcement learning | Recommended actions |

### Descriptive Analytics

**Key Points**

- Summarizes historical and current data into human-interpretable metrics
- Relies on aggregation functions (sum, average, count) applied to time-series and transactional data
- Typically surfaced via dashboards, historians' trend views, and scheduled reports
- Answers: "What was our OEE last shift?", "How many units did Line 3 produce this week?"

**Example**

$$OEE = \text{Availability} \times \text{Performance} \times \text{Quality}$$

A descriptive dashboard would display this computed value per shift, per line, without explaining *why* OEE dropped on a given day — that explanation belongs to the diagnostic stage.

### Diagnostic Analytics

**Key Points**

- Investigates the root cause behind a descriptive observation
- Techniques include drill-down/slice-and-dice (breaking a metric down by sub-dimensions), correlation analysis between process variables, and formal root cause analysis (RCA) methods such as the 5 Whys or fishbone (Ishikawa) diagrams
- Requires contextualized, joined data across multiple sources (e.g., correlating a quality defect spike against a specific machine's temperature log and a specific operator shift)
- Answers: "Why did OEE drop 12% on Tuesday's second shift?"

**Example**

A diagnostic workflow might correlate defect rate against injection molding barrel temperature:



```
SELECT date_trunc('hour', ts) AS hour,
       AVG(barrel_temp) AS avg_temp,
       SUM(defect_count) AS defects
FROM silver.production_events
WHERE line_id = 'L3'
GROUP BY 1
ORDER BY 1
```

A statistically significant correlation between elevated `avg_temp` and `defects` would point toward a diagnostic hypothesis (e.g., thermal drift in the heating element) worth validating physically.

### Predictive Analytics

**Key Points**

- Uses historical patterns to estimate the likelihood or timing of future events
- Common industrial applications: predictive maintenance (remaining useful life estimation, failure probability), demand forecasting, quality yield prediction
- Techniques range from classical statistical models (ARIMA, exponential smoothing) to machine learning (gradient boosting, random forests) to deep learning (LSTM, temporal convolutional networks) for sequential sensor data
- Requires labeled historical failure/event data for supervised approaches, or unsupervised anomaly detection when failure labels are scarce

**Example**

A simplified remaining useful life (RUL) regression setup:

```python
from sklearn.ensemble import GradientBoostingRegressor

# features: rolling statistics of vibration, temperature, load
X_train = features_df[['vib_rms_1h', 'temp_avg_1h', 'load_avg_1h', 'cycle_count']]
y_train = labels_df['remaining_useful_life_hours']

model = GradientBoostingRegressor(n_estimators=200, max_depth=4)
model.fit(X_train, y_train)

predicted_rul = model.predict(X_test)
```

Model behavior and accuracy depend heavily on feature engineering quality, training data representativeness, and the specific failure modes present in the historical dataset; predictions should be validated against domain expert judgment rather than deployed as sole decision authority in safety-critical contexts.

### Prescriptive Analytics

**Key Points**

- Recommends or automates specific actions to achieve a desired outcome, going beyond forecasting into decision optimization
- Techniques include mathematical optimization (linear/mixed-integer programming), simulation-based what-if analysis (often powered by a digital twin), and reinforcement learning for sequential decision problems
- In Industry 4.0 contexts, prescriptive analytics is frequently implemented as a digital twin simulation loop: the twin models candidate interventions before they are applied to the physical asset
- Answers: "Given predicted bearing failure in 240 hours, when should maintenance be scheduled to minimize both failure risk and production disruption?"

**Example**

A simplified maintenance scheduling optimization framed as a cost-minimization problem:

$$\min_{t_m} \; C_{total}(t_m) = C_{downtime}(t_m) + P_{failure}(t_m) \cdot C_{failure}$$

where $t_m$ is the scheduled maintenance time, $C_{downtime}$ is the planned cost of taking the asset offline at that time, and $P_{failure}(t_m) \cdot C_{failure}$ is the expected cost of failure risk if maintenance is delayed past $t_m$.

```mermaid
flowchart TD
    A[Predictive Model: Failure Probability Curve] --> B[Digital Twin Simulation]
    B --> C{Evaluate Candidate
Maintenance Windows}
    C --> D[Window 1: Cost/Risk]
    C --> E[Window 2: Cost/Risk]
    C --> F[Window 3: Cost/Risk]
    D --> G[Select Minimum-Cost Window]
    E --> G
    F --> G
    G --> H[Recommended Action to Operator/CMMS]
```

### Data and Infrastructure Requirements by Stage

| Stage | Data Requirement | Infrastructure |
| --- | --- | --- |
| Descriptive | Aggregated historical data | Data warehouse, BI tools |
| Diagnostic | Joined, contextualized multi-source data | Data lake, query engines |
| Predictive | Labeled historical events, feature-engineered time series | ML platform, feature store |
| Prescriptive | Predictive model outputs, simulation model, cost/constraint parameters | Digital twin, optimization solver |

### Relationship to the Digital Twin

A digital twin serves as a natural substrate for progressing through all four stages on a single platform: it holds descriptive state (current sensor values), supports diagnostic drill-down (historical state replay), hosts or consumes predictive models (failure forecasting), and enables prescriptive simulation (testing candidate interventions in the virtual model before committing them physically). This is frequently cited as a core value proposition of digital twins over siloed analytics tools, since the four stages share the same underlying contextualized asset model rather than requiring separate integration efforts per stage.

### Common Pitfalls

- Attempting predictive or prescriptive analytics before descriptive/diagnostic foundations (clean, contextualized, historically deep data) are in place
- Treating a predictive model's output as a decision rather than an input to a decision, skipping human or automated validation
- Building prescriptive optimization on a simulation model (digital twin) that has not been validated against real physical behavior, leading to recommendations that look sound analytically but fail under real constraints
- Conflating diagnostic correlation with causation without further validation (e.g., controlled experimentation or domain-expert confirmation)

**Related Topics**

- Root cause analysis methods (5 Whys, fishbone/Ishikawa diagrams)
- Remaining useful life (RUL) estimation techniques
- Digital twin simulation-based decision support
- Feature engineering for time-series predictive maintenance
- Reinforcement learning for industrial process optimization
- OEE and manufacturing KPI frameworks