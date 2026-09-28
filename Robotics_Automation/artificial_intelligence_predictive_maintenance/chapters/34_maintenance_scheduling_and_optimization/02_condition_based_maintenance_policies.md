## Condition Based Maintenance Policies

### Overview

Condition-Based Maintenance (CBM) is a maintenance strategy in which maintenance actions are triggered by the observed or inferred health state of an asset, rather than by fixed time intervals (time-based maintenance) or only after failure occurs (reactive/corrective maintenance). CBM policies use real-time or periodically sampled condition-monitoring data — vibration, temperature, oil analysis, acoustic emission, or sensor-derived health indicators — to decide when intervention is warranted. CBM forms the direct policy layer that sits between raw condition-monitoring/predictive model outputs and the maintenance scheduling formulation, translating a continuous health signal into a discrete maintenance trigger decision.

### Key Points

- CBM is distinguished from purely predictive maintenance in emphasis: CBM policies are typically threshold- or rule-based, triggered by current or near-term observed condition, whereas fully predictive approaches project further forward using RUL distributions; in practice, the terms overlap substantially and modern CBM implementations increasingly incorporate predictive RUL estimates as their triggering signal.
- The central design decision in any CBM policy is where to set the intervention threshold on the observed degradation/health indicator, trading off two costs: intervening too early (wasting remaining useful life, unnecessary maintenance cost) versus intervening too late (risking failure, unplanned downtime, potential safety consequences).
- [Inference] CBM policies are generally preferred over time-based maintenance when degradation is highly variable across nominally identical assets (making a fixed replacement interval inefficient) and condition monitoring is technically and economically feasible; time-based maintenance remains preferable when monitoring cost/complexity is high relative to the asset's criticality.
- CBM policy design is a formal decision-theoretic problem, most classically framed using renewal theory and Markov/semi-Markov degradation models, providing the mathematical basis for optimal threshold selection.
- CBM is often implemented as a layer that consumes the outputs of upstream anomaly detection, RUL prediction, or classification models and converts them into the binary or discrete action decisions required by maintenance scheduling formulations.

### Maintenance Policy Taxonomy

```mermaid
flowchart TD
    A[Maintenance Policy Types] --> B[Corrective / Reactive]
    A --> C[Time-Based / Preventive]
    A --> D[Condition-Based]
    A --> E[Predictive]
    B --> B1[Act only after failure occurs]
    C --> C1[Fixed interval regardless of actual condition]
    D --> D1[Triggered by observed/inferred health indicator crossing threshold]
    E --> E1[Triggered by projected RUL / failure probability from predictive model]
    D --> F[Overlaps substantially with E in modern implementations]
    E --> F
```

### Degradation Modeling Foundations

CBM policy design generally rests on a model of how a health indicator $X(t)$ evolves over time. Common formulations include:

**Stochastic degradation processes**

Gamma processes and Wiener (Brownian motion with drift) processes are widely used to model monotonic and non-monotonic degradation respectively:

$$X(t) \sim \text{Gamma-process:} \quad X(t) - X(s) \sim \text{Gamma}\big(\alpha(t-s), \beta\big), \quad t > s$$



$$X(t) = X(0) + \mu t + \sigma W(t) \quad \text{(Wiener process with drift } \mu\text{)}$$

where $W(t)$ is standard Brownian motion. The Gamma process is preferred when degradation is strictly increasing (e.g., cumulative wear), while the Wiener process accommodates fluctuating signals (e.g., vibration amplitude that can transiently decrease).

**Markov and semi-Markov degradation states**

Discretizes asset health into a finite set of states (e.g., "healthy," "degraded," "critical," "failed") with transition probabilities or transition rate matrices $Q$, allowing CBM thresholds to be defined at the state level rather than on a continuous signal:

$$Q = \begin{pmatrix} -q_{12} & q_{12} & 0 \\ 0 & -q_{23} & q_{23} \\ 0 & 0 & 0 \end{pmatrix}$$

### Threshold-Based CBM Policy Structure

The canonical CBM policy defines two thresholds on the health indicator: a **warning/inspection threshold** $L$ and a **failure/maintenance threshold** $D$ (with $L < D$ for a degradation-increasing indicator):

$$\text{Action}(t) = \begin{cases} \text{Continue operation} & X(t) < L \\ \text{Increase inspection frequency / schedule PM} & L \leq X(t) < D \\ \text{Immediate maintenance required} & X(t) \geq D \end{cases}$$

```mermaid
flowchart TD
    A[Observe health indicator X(t)] --> B{X(t) < L?}
    B -->|Yes| C[Continue normal operation, normal inspection interval]
    B -->|No| D{X(t) < D?}
    D -->|Yes| E[Warning zone: increase monitoring frequency, plan maintenance window]
    D -->|No| F[Failure threshold breached: trigger immediate maintenance]
    E --> A
    C --> A
```

### Illustration: CBM Threshold Policy over Degradation Trajectory (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 300">
<text x="340" y="20" text-anchor="middle" font-size="14" font-weight="bold" font-family="sans-serif">CBM Threshold Policy on Health Indicator (svg_diagram)</text>
<line x1="60" y1="260" x2="620" y2="260" stroke="#333" stroke-width="1" />
<line x1="60" y1="260" x2="60" y2="40" stroke="#333" stroke-width="1" />
<text x="340" y="285" text-anchor="middle" font-size="12" font-family="sans-serif">operating time</text>
<text x="30" y="150" text-anchor="middle" font-size="12" font-family="sans-serif" transform="rotate(-90 30 150)">health indicator X(t)</text>
<line x1="60" y1="180" x2="620" y2="180" stroke="#facc15" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="625" y="184" font-size="10" font-family="sans-serif" fill="#a16207">L (warning)</text>
<line x1="60" y1="90" x2="620" y2="90" stroke="#dc2626" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="625" y="94" font-size="10" font-family="sans-serif" fill="#dc2626">D (failure)</text>

<path d="M 60,250 Q 200,240 300,210 Q 400,175 480,130 Q 540,100 570,85" fill="none" stroke="`#1e3a8a`" stroke-width="2.5" />

<circle cx="480" cy="130" r="4" fill="#a16207" />
<text x="480" y="115" text-anchor="middle" font-size="9" font-family="sans-serif" fill="#a16207">crosses L</text>
<circle cx="565" cy="90" r="4" fill="#dc2626" />
<text x="565" y="75" text-anchor="middle" font-size="9" font-family="sans-serif" fill="#dc2626">maintenance triggered</text>
<line x1="565" y1="90" x2="565" y2="260" stroke="#dc2626" stroke-width="1" stroke-dasharray="2,2" />
</svg>

### Optimal Threshold Determination

The core CBM optimization problem selects the threshold(s) minimizing long-run expected cost per unit time, typically via renewal-reward theory:

$$\min_{L} \; \frac{\mathbb{E}[\text{Cost per renewal cycle}]}{\mathbb{E}[\text{Length of renewal cycle}]}$$

Expected cost per cycle typically decomposes as:

$$\mathbb{E}[\text{Cost}] = c_{PM} \cdot P(\text{preventive replacement}) + c_{CM} \cdot P(\text{failure replacement}) + c_{insp} \cdot \mathbb{E}[\text{number of inspections}]$$

```python
import numpy as np
from scipy.optimize import minimize_scalar
from scipy.stats import norm

def expected_cost_per_unit_time(L, mu, sigma, c_PM, c_CM, c_insp, insp_interval, D):
    """
    Simplified Wiener-process degradation CBM cost model.
    L: warning/PM threshold, D: hard failure threshold
    """
    # Probability degradation reaches D before next inspection reveals L crossing
    # (illustrative simplified closed-form approximation)
    time_to_L = L / mu
    time_to_D = D / mu
    p_fail_before_pm = norm.cdf((time_to_D - time_to_L) / (sigma * np.sqrt(time_to_L)))

    expected_cycle_cost = (
        c_PM * (1 - p_fail_before_pm) +
        c_CM * p_fail_before_pm +
        c_insp * (time_to_L / insp_interval)
    )
    expected_cycle_length = time_to_L
    return expected_cycle_cost / expected_cycle_length

result = minimize_scalar(
    expected_cost_per_unit_time,
    bounds=(1, 90),  # search over threshold L
    method="bounded",
    args=(0.5, 0.1, 800, 6000, 50, 7, 100),
)
optimal_L = result.x
```

[Inference] This closed-form treatment is illustrative; production CBM threshold optimization for non-trivial degradation processes typically relies on Monte Carlo simulation of the degradation process combined with numerical optimization, since closed-form expected-cost expressions are only tractable for simplified degradation models.

### Inspection Policy Design

CBM effectiveness depends jointly on the threshold *and* the inspection interval/monitoring frequency, since a threshold breach is only actionable once observed:

- **Periodic inspection**: fixed-interval condition checks; simple but may delay detection of threshold crossing between inspections.
- **Continuous monitoring**: enabled by IoT sensor deployments providing real-time or near-real-time health indicator values, eliminating inspection-interval delay at the cost of sensor infrastructure investment.
- **Adaptive/sequential inspection**: inspection frequency increases as the health indicator approaches the warning threshold $L$, balancing monitoring cost against detection delay — directly analogous to the "increase inspection frequency" branch in the threshold policy structure above.

### CBM Policy Variants

| Policy Variant | Trigger Mechanism | Typical Use Case |
| --- | --- | --- |
| Single-threshold CBM | One hard threshold triggers replacement | Simple, well-understood degradation modes |
| Two-threshold (warning + failure) | Warning threshold triggers inspection/planning, failure threshold triggers action | Most common industrial implementation |
| Multi-state Markov CBM | Discrete health states with state-dependent maintenance policy | Systems with categorical condition ratings (e.g., oil analysis grades) |
| Proportional hazards CBM | Threshold defined on failure hazard rate incorporating covariates (load, environment) | Assets with strong operating-condition dependence |
| RUL-distribution CBM | Threshold defined on predicted RUL or failure probability from ML model | Modern ML-augmented CBM, connects directly to predictive maintenance model outputs |

### Integration with Predictive Maintenance Models

Where classical CBM relies on directly-observed physical indicators (vibration RMS, oil particle count) compared against empirically or physically derived thresholds, ML-augmented CBM substitutes the health indicator with a model-derived quantity:

```mermaid
flowchart LR
    A[Raw sensor streams] --> B[Feature extraction / predictive model]
    B --> C[Health indicator: anomaly score, failure probability, or RUL estimate]
    C --> D{Compare against CBM policy thresholds}
    D -->|Below warning threshold| E[Continue monitoring]
    D -->|Above warning threshold| F[Trigger inspection / schedule PM]
    D -->|Above failure threshold| G[Trigger immediate maintenance action]
    F --> H[Feed decision into maintenance scheduling formulation]
    G --> H
```

This connects directly to the maintenance scheduling problem formulation, where the CBM-triggered maintenance requirement becomes an input constraint or urgency parameter (e.g., the time-window constraint $[T_i^{min}, T_i^{max}]$) rather than a scheduling decision made from scratch each period.

### Limitations and Caveats

- [Inference] Threshold-based CBM policies derived from simplified degradation process assumptions (Gamma, Wiener) may not capture more complex, multi-mode degradation behavior observed in some mechanical systems (e.g., degradation with distinct acceleration phases), potentially requiring more flexible, ML-derived health indicators rather than classical stochastic process models.
- Threshold selection is sensitive to the accuracy of the underlying degradation/RUL model; miscalibrated thresholds (see calibration content) can systematically bias a CBM policy toward excessive conservatism or excessive risk.
- CBM policies assume condition-monitoring data is a reliable proxy for actual asset health; sensor failures, drift, or fouling can produce false threshold crossings independent of true asset condition, motivating sensor health monitoring as a prerequisite to trustworthy CBM.
- Optimal threshold values derived under one operating regime (load, environmental conditions) may not transfer to a different regime without recalibration, a concern connected to the non-stationarity issues discussed in calibration and uncertainty quantification content.

**Related Topics**

- Maintenance Scheduling Problem Formulation
- Degradation Modeling: Gamma and Wiener Stochastic Processes
- Renewal Theory and Optimal Replacement Policies
- Remaining Useful Life Estimation Methods
- Proportional Hazards Models for Reliability Analysis
- Sensor Health Monitoring and Data Quality Assurance
- Reinforcement Learning for Adaptive Maintenance Thresholds