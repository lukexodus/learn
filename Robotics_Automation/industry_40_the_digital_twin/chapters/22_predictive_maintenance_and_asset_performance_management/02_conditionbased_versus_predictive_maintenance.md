## Condition-Based Versus Predictive Maintenance

### Definition and Scope

Condition-based maintenance (CBM) and predictive maintenance (PdM) are two related but distinct maintenance strategies that use asset condition data, rather than fixed time intervals, to trigger maintenance actions. Both stand in contrast to reactive maintenance (run-to-failure) and preventive maintenance (scheduled at fixed intervals regardless of actual condition). While the terms are sometimes used interchangeably in industry practice, they represent different levels of analytical sophistication and are frequently distinguished within Industry 4.0 asset performance management frameworks.

### Core Distinction

**Key Points**

- **Condition-based maintenance (CBM)**: Maintenance is triggered when a monitored condition indicator crosses a predefined threshold, reflecting the asset's *current* measured state. CBM answers the question: "Is the asset currently outside acceptable operating parameters?"
- **Predictive maintenance (PdM)**: Uses condition data combined with statistical or machine learning models to forecast *future* degradation trajectory and estimate time-to-failure or Remaining Useful Life (RUL), triggering maintenance proactively before a threshold is reached. PdM answers the question: "When will this asset likely fail, and how much time remains to act?"

The relationship is generally hierarchical: predictive maintenance is built upon condition monitoring infrastructure and typically extends CBM's threshold-based logic with a prognostic layer, rather than replacing it.

### Maintenance Strategy Spectrum

```mermaid
flowchart LR
    A[Reactive Maintenance] --> B[Preventive Maintenance]
    B --> C[Condition-Based Maintenance]
    C --> D[Predictive Maintenance]
    D --> E[Prescriptive Maintenance]

    A -.->|Fix after failure| A1[Highest downtime cost]
    B -.->|Fixed time intervals| B1[Risk of unnecessary service]
    C -.->|Threshold-triggered| C1[Reactive to current state]
    D -.->|Forecasts future state| D1[Proactive scheduling]
    E -.->|Recommends specific action| E1[Optimized decision support]
```

- **Reactive maintenance**: No condition monitoring; repair occurs after failure.
- **Preventive maintenance**: Scheduled at fixed calendar or usage intervals, independent of actual condition.
- **Condition-based maintenance**: Triggered by real-time or periodic condition measurement against thresholds.
- **Predictive maintenance**: Adds forecasting/prognostics on top of condition data.
- **Prescriptive maintenance**: An emerging extension that not only predicts failure but recommends the specific corrective action and optimal timing, often incorporating cost and operational constraints.

### Technical Architecture Comparison

**Condition-Based Maintenance Pipeline**

```mermaid
flowchart TD
    SENSOR[Sensor: Vibration/Temp/Pressure] --> COMPARE{Compare to Threshold}
    COMPARE -->|Within Limits| CONTINUE[Continue Operation]
    COMPARE -->|Threshold Exceeded| ALERT[Trigger Maintenance Alert]
    ALERT --> WO[Generate Work Order]
```

**Predictive Maintenance Pipeline**

```mermaid
flowchart TD
    SENSOR[Sensor: Vibration/Temp/Pressure] --> FEATURE[Feature Extraction]
    FEATURE --> MODEL[Prognostic Model: Statistical/ML]
    HIST[Historical Failure Data] --> MODEL
    MODEL --> RUL[RUL Estimation]
    RUL --> OPTIMIZE{Optimize Maintenance Timing}
    OPTIMIZE --> SCHEDULE[Schedule Maintenance Before Failure]
    SCHEDULE --> WO[Generate Work Order with Lead Time]
```

The key architectural difference is that CBM operates on a direct comparison logic (current value vs. threshold), while PdM introduces a modeling layer that projects the condition trajectory forward in time, requiring historical failure or degradation data for model training.

### Threshold-Based Logic (CBM) Example

**Practical Example**: A CBM system monitoring bearing vibration.

```python
def cbm_check(vibration_rms, warning_threshold=4.5, alarm_threshold=7.1):
    """
    Thresholds in mm/s RMS, consistent with common ISO 10816-class
    vibration severity guidance for the relevant machine class.
    """
    if vibration_rms >= alarm_threshold:
        return "ALARM: Immediate maintenance required"
    elif vibration_rms >= warning_threshold:
        return "WARNING: Schedule inspection"
    else:
        return "NORMAL: Continue operation"
```

**Output**: This logic reacts only to the current measurement; a reading of 4.8 mm/s RMS today triggers the same "WARNING" response regardless of whether the trend is rapidly rising or has been stable for months, since the current threshold-check has no memory of trajectory.

### Trajectory-Based Logic (PdM) Example

**Practical Example**: A PdM system extending the same bearing monitoring with trend-based RUL estimation.

```python
import numpy as np
from scipy.optimize import curve_fit

def exponential_degradation(t, a, b):
    return a * np.exp(b * t)

def estimate_rul(time_history, vibration_history, failure_threshold=7.1):
    """
    Fits an exponential degradation trend to historical vibration
    readings and projects forward to the failure threshold.
    """
    params, _ = curve_fit(exponential_degradation, time_history, vibration_history)
    a, b = params

    # Solve for t where degradation curve crosses failure_threshold
    t_failure = np.log(failure_threshold / a) / b
    current_time = time_history[-1]
    rul = t_failure - current_time
    return max(rul, 0), params
```

**Output**: Given a rising vibration trend over the past 30 days, the model projects the failure threshold will be crossed in approximately 18 days, allowing maintenance planners to schedule a repair window proactively rather than reacting only once the threshold is already exceeded, which is the central practical advantage of PdM over CBM.

### Comparison Table

| Aspect | Condition-Based Maintenance | Predictive Maintenance |
| --- | --- | --- |
| Trigger logic | Current value vs. fixed threshold | Forecasted trajectory vs. failure point |
| Data requirement | Real-time/periodic condition data | Condition data + historical failure/degradation data |
| Lead time | Minimal (reactive to breach) | Extended (proactive scheduling window) |
| Modeling complexity | Low (comparison logic) | Moderate to high (statistical/ML prognostics) |
| False alarm handling | Binary threshold crossing | Probabilistic confidence intervals possible |
| Typical implementation cost | Lower | Higher (requires historical data, model development/maintenance) |
| Maintenance planning benefit | Avoids unnecessary scheduled service | Enables optimized scheduling with lead time |

### When Each Approach Is Appropriate

**Key Points**

- CBM is generally sufficient when: sensor thresholds are well-established by standards or OEM guidance (e.g., ISO 10816 vibration severity charts), historical failure data is sparse, or the cost of building and maintaining a prognostic model exceeds the value gained from additional lead time.
- PdM is generally justified when: the asset is high-value or high-criticality (unplanned downtime cost is significant), sufficient historical run-to-failure or degradation data exists to train a reliable model, and there is operational benefit to advance scheduling (parts procurement lead time, planned downtime coordination).
- [Inference] Many industrial deployments begin with CBM as a foundational layer and incrementally add predictive capability once sufficient historical data has accumulated, since PdM model quality is directly dependent on data volume and label quality that often does not exist at initial deployment.

### Common Pitfalls

- **Conflating the two terms in vendor claims**: Some commercial systems marketed as "predictive maintenance" implement only threshold-based CBM logic without genuine forecasting; verifying whether a system produces a time-to-failure estimate versus a simple threshold alert clarifies which category it actually falls into.
- **Threshold-only false alarms in CBM**: Fixed thresholds that do not account for normal operating envelope variation (e.g., seasonal temperature effects, load-dependent baseline vibration) can generate excessive false alarms, reducing operator trust in the system.
- **Overfitting PdM models on limited failure data**: Prognostic models trained on a small number of historical failure events often generalize poorly to new failure modes or operating conditions; model behavior should be validated against held-out data and monitored for drift, since accuracy claims based only on training data are not representative of field performance.
- **Ignoring model uncertainty in PdM outputs**: A single-point RUL estimate without a confidence interval can create false precision in maintenance planning; presenting a probability distribution or confidence range is standard practice for responsible prognostic reporting.

### Illustrative Diagram: CBM vs PdM Decision Timing

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320" font-family="sans-serif">
<text x="350" y="25" font-size="16" font-weight="bold" text-anchor="middle">CBM Alert vs PdM Lead Time (svg_diagram)</text>
<line x1="60" y1="270" x2="650" y2="270" stroke="#333" stroke-width="1.5" />
<line x1="60" y1="270" x2="60" y2="60" stroke="#333" stroke-width="1.5" />
<text x="355" y="300" font-size="12" text-anchor="middle">Time</text>
<text x="25" y="165" font-size="12" text-anchor="middle" transform="rotate(-90, 25, 165)">Condition Signal</text>
<path d="M 60 250 Q 300 240 450 150 Q 550 90 620 70" fill="none" stroke="#2c5f8a" stroke-width="2.5" />
<line x1="60" y1="150" x2="650" y2="150" stroke="#a02c2c" stroke-dasharray="5" stroke-width="1.5" />
<text x="600" y="143" font-size="11" fill="#a02c2c">Failure Threshold</text>
<circle cx="490" cy="150" r="5" fill="#a3771a" />
<text x="490" y="175" font-size="11" text-anchor="middle" fill="#a3771a">CBM Alert</text>
<text x="490" y="190" font-size="11" text-anchor="middle" fill="#a3771a">(at breach)</text>
<circle cx="340" cy="200" r="5" fill="#3a8a3a" />
<text x="340" y="225" font-size="11" text-anchor="middle" fill="#3a8a3a">PdM Alert</text>
<text x="340" y="240" font-size="11" text-anchor="middle" fill="#3a8a3a">(forecasted)</text>
<line x1="340" y1="200" x2="490" y2="150" stroke="#3a8a3a" stroke-width="1.5" stroke-dasharray="3" />
<text x="415" y="165" font-size="10" fill="#3a8a3a">Lead time gained</text>
</svg>

### Related Topics

- Reliability engineering fundamentals and Weibull-based degradation modeling
- Remaining Useful Life (RUL) estimation techniques
- Prescriptive maintenance and maintenance action optimization
- Vibration analysis standards (ISO 10816/20816) for threshold setting
- Sensor selection for condition monitoring applications
- Model drift detection and prognostic model retraining strategies
- Maintenance work order integration with CMMS/EAM systems