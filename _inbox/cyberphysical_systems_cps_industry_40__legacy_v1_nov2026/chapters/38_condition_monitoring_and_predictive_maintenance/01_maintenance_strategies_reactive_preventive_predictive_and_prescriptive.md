## Maintenance Strategies: Reactive, Preventive, Predictive, and Prescriptive


### Overview and Motivation

A **maintenance strategy** is the rule that decides what maintenance is performed on an asset, when, and why. Four strategies form the standard progression in industrial practice:

- **Reactive** (run-to-failure, corrective): act after the asset fails.
- **Preventive** (time- or usage-based): act at fixed intervals regardless of actual condition.
- **Predictive**: act based on measured condition and a forecast of future health, usually expressed as Remaining Useful Life (RUL).
- **Prescriptive**: go beyond forecasting to recommend the best action, its timing, and the required resources under cost, risk, and capacity constraints.

In Cyber-Physical Systems (CPS) and Industry 4.0, sensors, industrial connectivity, edge computing, and analytics make the later strategies technically feasible. The central engineering question is not "which strategy is best" but "which strategy is cheapest and safest for each failure mode of each asset".

**Key Points**

- Strategies are selected per **failure mode**, not per plant. A single machine typically carries a mix: run-to-failure for a cheap lamp, time-based replacement for a wear item, condition monitoring for a bearing, and optimized scheduling for a critical compressor.
- Only failure modes with **age-related wear-out** (an increasing hazard rate) benefit from time-based preventive replacement. For random failures, fixed-interval replacement adds cost without reducing failure probability.
- Predictive maintenance needs a **detectable precursor** and a **P-F interval** longer than the time needed to plan and execute the repair.
- Prescriptive maintenance adds decision optimization on top of prediction. Its value comes from coordinating maintenance with production, spares, labor, and risk limits.
- Higher maturity is not automatically better. Each step adds instrumentation, data, modeling, and organizational cost, so the economics must justify it.
- Predictions create value only if the organization can **act on them in time**. A perfect RUL forecast with a six-week spare-part lead time and a two-week warning is worthless.

### Terminology and Core Metrics

| Term | Meaning |
| --- | --- |
| **Failure mode** | The specific way a function is lost (for example, bearing outer-race spall, seal leak, winding insulation breakdown) |
| **Functional failure** | The asset can no longer perform a required function to a specified standard |
| **Hazard rate** $h(t)$ | Instantaneous failure rate at age $t$, given survival to $t$ |
| **Reliability** $R(t)$ | Probability of surviving beyond time $t$ |
| **MTTF / MTBF** | Mean time to failure (non-repairable) / mean time between failures (repairable) |
| **MTTR** | Mean time to repair |
| **Availability** | Fraction of time an asset is able to operate |
| **OEE** | Overall Equipment Effectiveness: availability, performance, and quality combined |
| **Health indicator (HI)** | A scalar derived from sensor data that tracks degradation |
| **P-F interval** | Time between the point where degradation becomes detectable (P) and functional failure (F) |
| **RUL** | Remaining useful life: the random time from now until failure (or until a defined threshold) |
| **Planned vs. unplanned downtime** | Downtime scheduled in advance vs. downtime forced by a failure |
| **Criticality** | A ranking of consequence severity (safety, environment, production, cost) for an asset or failure mode |

$$R(t)=\exp\left(-\int_0^t h(u)\,du\right)$$

For a Weibull life distribution with shape $\beta$ and scale $\eta$:

$$R(t)=\exp\left[-\left(\frac{t}{\eta}\right)^{\beta}\right],\qquad h(t)=\frac{\beta}{\eta}\left(\frac{t}{\eta}\right)^{\beta-1},\qquad \text{MTTF}=\eta\,\Gamma\!\left(1+\frac{1}{\beta}\right)$$

Inherent availability and OEE:

$$A_i=\frac{\text{MTBF}}{\text{MTBF}+\text{MTTR}},\qquad \text{OEE}=A\times P\times Q$$

Operational availability additionally counts logistics and administrative delay, so $A_o=\text{MTBM}/(\text{MTBM}+\text{MDT})$, where MTBM is the mean time between maintenance and MDT the mean downtime. Predictive and prescriptive strategies mostly improve MDT (shorter, planned downtime) and failure frequency.

Terminology differs between organizations and standards. EN 13306 (maintenance terminology) classifies maintenance as **corrective** or **preventive**, and places *condition-based* and *predictive* maintenance as subtypes of preventive maintenance. Industrial vendors often use "preventive" for time-based work only. Confirm the vocabulary in use before comparing programs.

### Failure Behavior and Why It Drives Strategy

The **hazard rate** over an asset's life determines which strategy can work.

| Weibull shape $\beta$ | Hazard behavior | Typical cause | Strategy implication |
| --- | --- | --- | --- |
| $\beta<1$ | Decreasing | Infant mortality, installation or maintenance-induced defects | Burn-in, better commissioning, quality control. Replacing on a schedule makes it worse |
| $\beta\approx 1$ | Constant | Random external events (shocks, contamination, operator error) | Age-based replacement gives no benefit. Use inspection, redundancy, or reactive |
| $\beta>1$ | Increasing | Wear, fatigue, corrosion, aging | Age-based replacement and condition monitoring are both effective |

**Six classical hazard patterns.** Nowlan and Heap (reliability-centered maintenance origins, based on civil aviation components) described six patterns of failure probability versus age: (A) bathtub, (B) constant then wear-out, (C) gradually increasing, (D) low then rapid rise, (E) constant, (F) infant mortality followed by constant. In their aviation data the large majority of components followed patterns with no distinct wear-out age (E and F). The exact percentages are specific to that dataset and are not universal for industrial plants, but the lesson generalizes: **many failure modes are not age-related**, so scheduled overhauls can add risk through maintenance-induced failures.

#### The P-F Curve

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 345" role="img" font-family="sans-serif" font-size="12">
<text x="320" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">P-F Curve and Inspection Window (svg_diagram)</text>
<line x1="70" y1="290" x2="600" y2="290" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="40" x2="70" y2="290" stroke="currentColor" stroke-width="1.5" />
<text x="335" y="313" text-anchor="middle" fill="currentColor">Time (operating hours)</text>
<text x="22" y="165" text-anchor="middle" fill="currentColor" transform="rotate(-90 22 165)">Asset condition (declining)</text>
<line x1="70" y1="250" x2="600" y2="250" stroke="#b91c1c" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="80" y="243" fill="currentColor">Functional failure threshold</text>
<path d="M70,80 L220,80 C280,82 320,105 360,145 C400,185 440,230 480,250" fill="none" stroke="#1d4ed8" stroke-width="2.5" />
<text x="80" y="102" fill="currentColor">Healthy operation</text>
<line x1="298" y1="98" x2="298" y2="290" stroke="currentColor" stroke-width="1" stroke-dasharray="5 4" />
<line x1="480" y1="250" x2="480" y2="290" stroke="currentColor" stroke-width="1" stroke-dasharray="5 4" />
<circle cx="298" cy="98" r="5" fill="#f59e0b" />
<circle cx="480" cy="250" r="5" fill="#b91c1c" />
<text x="300" y="68" text-anchor="middle" fill="currentColor">P: potential failure (detectable)</text>
<text x="490" y="240" fill="currentColor">F: functional failure</text>
<line x1="308" y1="272" x2="470" y2="272" stroke="currentColor" stroke-width="1.5" />
<polygon points="298,272 308,267 308,277" fill="currentColor" />
<polygon points="480,272 470,267 470,277" fill="currentColor" />
<text x="389" y="265" text-anchor="middle" fill="currentColor">P-F interval</text>
<text x="335" y="336" text-anchor="middle" fill="currentColor">Inspect more often than the P-F interval, and leave time to plan the repair.</text>
</svg>

The curve is stylized. Condition monitoring converts a sudden failure into a managed event only if the monitoring interval is shorter than the P-F interval and the remaining time covers planning, parts, and execution.

If inspections occur every $I$ time units and each inspection detects the degradation with probability $d$ once it is past point P, the probability of at least one detection before failure is approximately:

$$P_{detect}\approx 1-(1-d)^{\lfloor PF/I\rfloor}$$

A common RCM guideline is to set the inspection interval to a fraction of the P-F interval (often one half). The warning time actually available after detection then ranges from $PF-I$ to $PF$.

### The Strategy Spectrum

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 405" role="img" font-family="sans-serif" font-size="12">
<text x="340" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Maintenance Strategy Maturity Ladder (svg_diagram)</text>
<rect x="30" y="290" width="140" height="70" fill="#ef4444" fill-opacity="0.30" stroke="currentColor" stroke-width="1" />
<rect x="190" y="235" width="140" height="125" fill="#f59e0b" fill-opacity="0.30" stroke="currentColor" stroke-width="1" />
<rect x="350" y="180" width="140" height="180" fill="#3b82f6" fill-opacity="0.30" stroke="currentColor" stroke-width="1" />
<rect x="510" y="125" width="140" height="235" fill="#16a34a" fill-opacity="0.30" stroke="currentColor" stroke-width="1" />
<text x="100" y="282" text-anchor="middle" fill="currentColor">Fix after failure</text>
<text x="260" y="227" text-anchor="middle" fill="currentColor">Service on a schedule</text>
<text x="420" y="172" text-anchor="middle" fill="currentColor">Forecast the failure</text>
<text x="580" y="117" text-anchor="middle" fill="currentColor">Recommend the action</text>
<text x="100" y="314" text-anchor="middle" font-weight="bold" fill="currentColor">Reactive</text>
<text x="100" y="332" text-anchor="middle" fill="currentColor">Run to failure</text>
<text x="100" y="348" text-anchor="middle" fill="currentColor">Lowest data need</text>
<text x="260" y="259" text-anchor="middle" font-weight="bold" fill="currentColor">Preventive</text>
<text x="260" y="277" text-anchor="middle" fill="currentColor">Time or usage based</text>
<text x="260" y="293" text-anchor="middle" fill="currentColor">Fixed task intervals</text>
<text x="420" y="204" text-anchor="middle" font-weight="bold" fill="currentColor">Predictive</text>
<text x="420" y="222" text-anchor="middle" fill="currentColor">Condition data,</text>
<text x="420" y="238" text-anchor="middle" fill="currentColor">health models,</text>
<text x="420" y="254" text-anchor="middle" fill="currentColor">RUL forecast</text>
<text x="580" y="149" text-anchor="middle" font-weight="bold" fill="currentColor">Prescriptive</text>
<text x="580" y="167" text-anchor="middle" fill="currentColor">Optimized action,</text>
<text x="580" y="183" text-anchor="middle" fill="currentColor">timing, and resources</text>
<text x="580" y="199" text-anchor="middle" fill="currentColor">under constraints</text>
<line x1="30" y1="376" x2="640" y2="376" stroke="currentColor" stroke-width="1.5" />
<polygon points="650,376 640,371 640,381" fill="currentColor" />
<text x="340" y="396" text-anchor="middle" fill="currentColor">Increasing data, analytics, and automation</text>
</svg>

**Condition-based maintenance (CBM)** sits between preventive and predictive. It triggers work when a measured condition crosses a threshold (for example, vibration velocity above an alarm level). Predictive maintenance forecasts where the condition is heading and plans accordingly. Prescriptive maintenance additionally decides among alternative actions and schedules under constraints.

### Reactive Maintenance (Run-to-Failure)

**Definition.** Maintenance is performed only after a failure has occurred. In EN 13306 terms this is corrective maintenance, either immediate or deferred.

**When it is rational**

- Consequences are low: no safety, environmental, or quality impact, and the failure does not stop production.
- The component is cheap, quickly replaceable, and spares are on the shelf.
- Failures are random (constant hazard), so scheduled replacement gives no benefit.
- Redundancy absorbs the failure (for example, an N+1 pump configuration).
- Monitoring or inspection costs more than the expected failure cost.

**Advantages**: no monitoring investment, no planning effort, full use of component life.

**Limitations**

- Unplanned downtime, emergency labor and expediting costs, and potential secondary damage to neighboring components.
- Safety and quality exposure if the failure mode is hazardous.
- Unpredictable spare-part demand, leading to either excess inventory or long outages.

The expected cost rate of pure run-to-failure for a renewal process with failure cost $c_f$ and mean life $\mu$ is:

$$C_{RTF}=\frac{c_f}{\mu}$$

Even under a reactive strategy, **failure data should be captured** (failure code, cause, time to repair, cost). Poorly coded work orders in a Computerized Maintenance Management System (CMMS) are the most common obstacle to later reliability analysis.

### Preventive Maintenance (Time- and Usage-Based)

**Definition.** Maintenance tasks are performed at predetermined intervals defined by calendar time, operating hours, cycles, distance, or throughput, regardless of the asset's actual condition.

**Typical task types**

- Scheduled replacement (filters, belts, seals, lubricants).
- Scheduled overhaul or restoration.
- Scheduled inspection and servicing (lubrication, calibration, cleaning).
- **Failure-finding tasks** for hidden functions (protective devices, alarms, emergency stops) that reveal failures only when demanded.

**Interval selection approaches**

- Manufacturer recommendations (a starting point, not an optimum).
- Statistical analysis of failure data (Weibull fitting) for cost-optimal intervals.
- Reliability-Centered Maintenance (RCM) decision logic.
- Usage-based triggers (hours, cycles) rather than calendar time where wear is load-driven.
- **Opportunistic or grouped maintenance**, bundling tasks into planned downtime windows to reduce setup and downtime cost.

#### Cost-Optimal Age Replacement

Under an age replacement policy, an item is replaced at failure or when it reaches age $T$, whichever comes first. With planned replacement cost $c_p$ and failure replacement cost $c_f>c_p$, the long-run expected cost per unit time (renewal-reward theorem) is:

$$C(T)=\frac{c_p\,R(T)+c_f\,\left(1-R(T)\right)}{\int_0^{T}R(t)\,dt}$$

Setting the derivative to zero gives the first-order condition for the optimal age $T^*$:

$$h(T^*)\int_0^{T^*}R(t)\,dt-F(T^*)=\frac{c_p}{c_f-c_p}$$

This condition has a finite solution only when the hazard rate is increasing and large enough that $h(\infty)\,\mu>\dfrac{c_f}{c_f-c_p}$. For a constant hazard ($\beta=1$), no finite optimum exists and replacing on age never beats run-to-failure.

A useful equivalent form at the optimum is:

$$h(T^*)=\frac{C(T^*)}{c_f-c_p}$$

In words, replace when the instantaneous hazard rate exceeds the optimal cost rate divided by the extra cost of an unplanned failure. This threshold rule generalizes to condition-based and predictive policies, where a condition-dependent hazard replaces the age-based hazard.

**Example**

```python
import numpy as np
from math import gamma
from scipy.integrate import quad
from scipy.optimize import minimize_scalar

def weibull_R(t, beta, eta):
    return np.exp(-(t / eta) ** beta)

def age_replacement_cost_rate(T, beta, eta, c_p, c_f):
    R_T = weibull_R(T, beta, eta)
    expected_cost = c_p * R_T + c_f * (1.0 - R_T)
    expected_length = quad(lambda t: weibull_R(t, beta, eta), 0.0, T)[0]
    return expected_cost / expected_length

def optimal_age(beta, eta, c_p, c_f):
    res = minimize_scalar(
        lambda T: age_replacement_cost_rate(T, beta, eta, c_p, c_f),
        bounds=(1e-3 * eta, 5.0 * eta), method="bounded",
    )
    return res.x, res.fun

beta, eta = 3.0, 1000.0          # wear-out failure mode, hours
c_p, c_f = 1000.0, 10000.0       # planned vs. unplanned cost

T_star, C_star = optimal_age(beta, eta, c_p, c_f)
mttf = eta * gamma(1.0 + 1.0 / beta)
C_rtf = c_f / mttf
cycle_len = quad(lambda t: weibull_R(t, beta, eta), 0.0, T_star)[0]

print(f"T* = {T_star:.0f} h, C(T*) = {C_star:.2f} per h")
print(f"Run-to-failure: {C_rtf:.2f} per h  (MTTF = {mttf:.0f} h)")
print(f"Expected cycle length at T*: {cycle_len:.0f} h ({cycle_len / mttf:.0%} of MTTF)")
```

**Output** (values from a hand-checked series evaluation of the same model; rerun to confirm)

```text
T* = 383 h, C(T*) = 3.95 per h
Run-to-failure: 11.20 per h  (MTTF = 893 h)
Expected cycle length at T*: 379 h (42% of MTTF)
```

The example shows both the strength and the weakness of time-based maintenance. The optimal interval cuts the long-run cost rate by roughly two thirds relative to run-to-failure, yet it replaces components after only about 40% of their mean life. That unused life is the economic opening for condition-driven strategies.

**Advantages of preventive maintenance**: simple planning, predictable spare demand and workload, no sensing infrastructure required, effective for true wear-out modes.

**Limitations**

- **Over-maintenance**: healthy components are replaced early, wasting life and labor.
- **Maintenance-induced failures**: intrusive work can introduce errors, contamination, or infant-mortality defects.
- **Residual failures**: random failures still occur between interventions.
- Intervals are based on fleet averages and ignore the individual asset's load, environment, and actual condition.

### Condition-Based Maintenance

CBM performs work when monitored parameters indicate degradation, using inspection rounds, portable instruments, or permanently installed sensors. It is the first step that makes maintenance **asset-specific**.

**Common condition-monitoring techniques**

| Technique | Detects | Typical assets |
| --- | --- | --- |
| Vibration analysis (overall level, spectra, envelope) | Imbalance, misalignment, looseness, bearing and gear faults | Motors, pumps, fans, gearboxes, spindles |
| Motor current signature analysis (MCSA) | Rotor bar defects, eccentricity, some load and mechanical faults | Induction motors |
| Thermography and temperature trending | Loose connections, overload, insulation and cooling problems | Electrical cabinets, motors, bearings |
| Oil and lubricant analysis | Wear particles, contamination, viscosity and additive degradation | Gearboxes, hydraulics, engines |
| Acoustic emission and ultrasound | Early friction and leak signatures, steam trap and valve leaks | Bearings, compressed-air and steam systems |
| Process-variable trending (pressure, flow, efficiency) | Fouling, wear, performance loss | Pumps, heat exchangers, compressors |
| Partial discharge and insulation resistance | Insulation aging | Transformers, cables, generators |

Vibration severity limits for rotating machinery are defined in the ISO 20816 series (successor to ISO 10816). Confirm the applicable part and edition for the machine class.

**Example**

```python
class ConditionAlarm:
    """Two-level alert on a health indicator with EWMA smoothing and hysteresis."""
    def __init__(self, warn, alarm, lam=0.2, clear_ratio=0.9, confirm=3):
        self.warn, self.alarm, self.lam = warn, alarm, lam
        self.clear_ratio, self.confirm = clear_ratio, confirm
        self.ewma, self.level, self._streak = None, 0, 0   # level: 0 normal, 1 warning, 2 alarm

    def update(self, x):
        self.ewma = x if self.ewma is None else self.lam * x + (1 - self.lam) * self.ewma
        target = 2 if self.ewma >= self.alarm else 1 if self.ewma >= self.warn else 0
        if target > self.level:
            self._streak += 1
            if self._streak >= self.confirm:          # require consecutive confirmations
                self.level, self._streak = target, 0
        elif target < self.level:
            limit = (self.alarm if self.level == 2 else self.warn) * self.clear_ratio
            if self.ewma < limit:                     # hysteresis prevents alert flapping
                self.level, self._streak = target, 0
        else:
            self._streak = 0
        return self.level, self.ewma
```

Fixed thresholds are easy to explain and audit, but they are blind to trends and ignore operating regime (load and speed change vibration levels). Their usual failure modes are false alarms from regime changes and late warnings from thresholds set too high.

### Predictive Maintenance

**Definition.** Predictive maintenance (PdM) estimates the current health state of an asset and forecasts its future degradation, usually as an RUL distribution, so that maintenance can be planned at the best time before failure.

The RUL at time $t$ is the random remaining time to failure conditioned on all observed history $\mathcal{H}_t$:

$$\text{RUL}(t)=T_f-t\ \Big|\ T_f>t,\ \mathcal{H}_t$$

It is a distribution, not a single number. Reporting a point estimate without an uncertainty interval hides the risk that drives the decision.

#### Prognostics Pipeline

The functional layers of condition monitoring and prognostics are standardized in ISO 13374 and OSA-CBM (Open System Architecture for Condition-Based Maintenance). Prognostic concepts are covered by the ISO 13381 series, and general condition-monitoring guidance by ISO 17359. Confirm current editions.

| Layer | Function | Typical output |
| --- | --- | --- |
| Data acquisition | Sensors, sampling, synchronization, context (load, speed, recipe) | Raw signals plus operating state |
| Data manipulation | Filtering, feature extraction, normalization | Features such as RMS, kurtosis, spectral band energies |
| State detection | Compare features with baselines | Normal, abnormal, anomaly score |
| Health assessment | Diagnose fault type and severity | Fault label, health index |
| Prognostic assessment | Forecast degradation and RUL | RUL distribution, confidence |
| Advisory generation | Translate to recommendation | Alert, work-order proposal |

#### Modeling Approaches

| Approach | Idea | Strengths | Limitations |
| --- | --- | --- | --- |
| **Trend extrapolation** | Fit a curve to a health indicator and extrapolate to a threshold | Simple, interpretable | Sensitive to noise and to non-linear degradation |
| **Statistical process control** (EWMA, CUSUM, control charts) | Detect departures from baseline | Good for detection and baseline drift | Detection only, no RUL on its own |
| **Physics-based models** | Damage laws such as Paris' law for crack growth, $\frac{da}{dN}=C(\Delta K)^m$, Archard wear, Arrhenius thermal aging, Palmgren-Miner damage accumulation | Extrapolates beyond observed data, needs little failure data | Requires domain knowledge and parameter identification |
| **Survival analysis** (Cox models, Weibull accelerated failure time, Kaplan-Meier) | Model time-to-event with covariates and **censored** data | Handles assets that have not yet failed | Needs adequate event counts and careful covariate design |
| **Data-driven ML** (gradient boosting, CNN, LSTM, Transformers; autoencoders for anomalies) | Learn degradation patterns from run-to-failure or labeled data | Flexible, handles high-dimensional signals | Needs labeled failures, prone to leakage, may extrapolate poorly |
| **Hybrid and digital-twin approaches** | Combine physics with data-driven calibration (for example, particle filters on a physics model) | Better extrapolation and uncertainty handling | Highest modeling effort |

Choose the approach based on the data actually available. Many industrial fleets have thousands of operating hours and very few failures, which favors anomaly detection, physics-informed methods, and survival models over supervised classifiers that need many failure labels.

#### The Central Decision Rule

When a model provides a condition-dependent hazard $h(t\mid\mathcal{H}_t)$, a one-step look-ahead argument yields the same structure as age replacement. Waiting for a short time $\Delta$ gains about $\lambda\Delta$ of useful life (where $\lambda$ is the long-run optimal cost rate) and risks a failure with probability about $h\,\Delta$ that costs an extra $c_f-c_p$. Act now when:

$$h(t\mid\mathcal{H}_t)>\frac{\lambda}{c_f-c_p}$$

Predictive maintenance outperforms age-based maintenance because this hazard is sharper and asset-specific. It is high only for assets that are actually degrading, so healthy assets keep running.

#### Data Requirements and Practicalities

- **Operating context** (load, speed, product, ambient conditions) must accompany sensor data, because health indicators are regime-dependent.
- **Maintenance and failure history** (what failed, when, how it was fixed, what was replaced) is needed for labels. Maintenance actions reset degradation and must be modeled as such.
- **Sampling.** Vibration-based bearing analysis typically needs high-rate waveform capture (kHz range), while temperature and process variables need only slow sampling. Match the sampling rate to the physics of the fault.
- **Sensor health.** Sensors fail too. A flat-lined or drifting sensor can mimic a healthy machine.
- **Label construction.** Typical targets are "failure within the next $H$ hours" (classification), RUL (regression), or time-to-event (survival). The horizon $H$ must be at least the time needed to act.

### Prescriptive Maintenance

**Definition.** Prescriptive maintenance answers "what should we do, and when?" It consumes the predictive model's uncertain forecast and produces a recommended action, timing, and resource assignment that minimizes expected cost or risk subject to operational constraints.

**What it adds beyond prediction**

- **Action selection** among alternatives: continue, adjust operating parameters (derate, reduce speed), perform minor service (lubricate, clean, retighten), replace a component, or replace the whole unit.
- **Timing against windows**: planned stops, shift changes, production schedules, weather or logistics constraints.
- **Resource coordination**: technician availability and skills, spare-part stock and lead time, crane or tool access.
- **Risk limits**: bounds on failure probability, safety constraints, and regulatory obligations.
- **Fleet-level optimization** across many assets that compete for the same labor and downtime.

#### Decision Models

For a single asset and a set of candidate windows $w$, the expected cost of choosing window $w$ can be written as:

$$\mathbb{E}[C(w)]=c_{win}(w)+P(\text{RUL}\le w)\,c_{extra}+\lambda_{waste}\,\mathbb{E}\left[\max(\text{RUL}-w,0)\right]$$

Here $c_{win}(w)$ is the planned cost of doing the job in window $w$ (labor, overtime, expedited parts, lost production), $c_{extra}$ is the additional cost of an unplanned failure beforehand, and $\lambda_{waste}$ is the value per hour of useful life discarded by acting early. A risk constraint $P(\text{RUL}\le w)\le p_{max}$ can be added.

For a fleet, assigning assets $i$ to windows $k$ with limited capacity becomes an integer program:

$$\min_{x}\ \sum_{i,k}\mathbb{E}[C_{ik}]\,x_{ik}\quad\text{s.t.}\quad \sum_{k}x_{ik}=1\ \ \forall i,\qquad \sum_{i}x_{ik}\le N_k\ \ \forall k,\qquad x_{ik}\in\{0,1\}$$

where $N_k$ is the capacity (crew-hours or number of jobs) of window $k$. Sequential decision problems with evolving health states can be formulated as a Markov Decision Process (or a Partially Observable MDP when the true health state is hidden):

$$V(s)=\min_{a}\left[c(s,a)+\gamma\sum_{s'}P(s'\mid s,a)\,V(s')\right]$$

and solved with dynamic programming or reinforcement learning when a validated simulator exists.

**Example**

```python
import numpy as np

def prescribe(rul_samples, windows, window_cost, unplanned_extra,
              wasted_life_value, p_fail_max=1.0):
    """Choose the maintenance window with the lowest expected cost under a risk limit.
    rul_samples: samples of remaining useful life in hours (from the prognostic model)
    windows: candidate start times (hours from now), already filtered for spare lead time
    window_cost: planned cost of the job in each window
    unplanned_extra: additional cost if failure happens before the chosen window
    wasted_life_value: value per hour of unused life when intervening early
    """
    best = None
    for w, cw in zip(windows, window_cost):
        p_fail = float(np.mean(rul_samples <= w))
        if p_fail > p_fail_max:
            continue                                      # violates the risk limit
        wasted = float(np.mean(np.maximum(rul_samples - w, 0.0)))
        expected = cw + p_fail * unplanned_extra + wasted_life_value * wasted
        if best is None or expected < best["expected_cost"]:
            best = dict(window_h=float(w), expected_cost=round(expected),
                        p_fail=round(p_fail, 3), expected_wasted_h=round(wasted))
    return best      # None means no window meets the risk limit: derate, escalate, or stop

rng = np.random.default_rng(0)
rul = rng.lognormal(mean=np.log(120.0), sigma=0.35, size=20000)   # median RUL about 120 h
windows = np.array([48.0, 96.0, 168.0, 336.0])                    # for example shift gap, weekend, ...
cost_w = np.array([3000.0, 1200.0, 1000.0, 1000.0])               # earlier windows cost more (overtime, expedited parts)

print(prescribe(rul, windows, cost_w, unplanned_extra=6000.0, wasted_life_value=1.2))
print(prescribe(rul, windows, cost_w, unplanned_extra=6000.0, wasted_life_value=1.2, p_fail_max=0.10))
```

**Output** (approximate values from analytical evaluation of the lognormal model; sampled results will differ slightly)

```text
{'window_h': 96.0, 'expected_cost': 2815, 'p_fail': 0.262, 'expected_wasted_h': 36}
{'window_h': 48.0, 'expected_cost': 3122, 'p_fail': 0.004, 'expected_wasted_h': 80}
```

Without a risk limit, the cost-minimizing choice accepts a roughly 26% chance of failing before the 96-hour window. With a 10% failure-probability cap, the recommendation shifts to the earlier, more expensive window. This illustrates how a prescriptive layer encodes risk policy explicitly instead of leaving it to implicit judgment.

**Prescriptive maturity levels in practice**

1. **Rule-based advisories**: if-then recommendations from an expert-defined rule set.
2. **Optimization-based recommendations**: cost and risk optimization as above.
3. **Closed-loop**: the system creates work orders, reserves spares, and adjusts schedules, with human approval gates.
4. **Autonomous adaptation**: the system also modifies operating parameters (derating, load balancing) in the control loop. This crosses into control engineering and needs a safety case.

### Comparative Analysis

| Dimension | Reactive | Preventive | Predictive | Prescriptive |
| --- | --- | --- | --- | --- |
| **Trigger** | Failure | Calendar time or usage | Condition and forecast RUL | Optimized decision from forecast, cost, and constraints |
| **Question answered** | What broke? | Is it due? | When will it fail? | What is the best action and time? |
| **Data need** | Failure records | Failure history for interval setting | Sensor, context, and maintenance history | All of the above plus cost, schedule, inventory, and resource data |
| **Planning horizon** | None | Fixed schedule | Days to weeks | Days to months, fleet-wide |
| **Useful-life utilization** | High | Often low | High | High, balanced against risk |
| **Unplanned downtime** | Highest | Reduced for wear-out modes | Reduced where precursors exist | Lowest achievable under constraints |
| **Up-front investment** | Minimal | Low | Medium to high (sensors, platform, skills) | Highest (adds optimization and integration) |
| **Main risk** | Safety and cost of surprise failures | Over-maintenance, induced failures, residual random failures | False alarms, missed detections, model drift | Model error compounded by decision error, low user trust |
| **Best fit** | Low-consequence, random failures | Predictable wear-out, cheap tasks | Gradual degradation with detectable precursor, expensive failures | Critical, resource-constrained, interdependent assets |

### Selecting a Strategy per Failure Mode

A defensible selection process starts from consequences, then examines failure behavior, detectability, and economics.

**Reliability-Centered Maintenance (RCM)** (SAE JA1011 and JA1012 define the criteria for an RCM process) asks seven questions for each asset:

1. What are its functions and performance standards?
2. In what ways can it fail to fulfill them (functional failures)?
3. What causes each functional failure (failure modes)?
4. What happens when each failure occurs (effects)?
5. How does each failure matter (consequences: safety, environment, operations, cost)?
6. What can be done to predict or prevent each failure (proactive tasks)?
7. What if no suitable proactive task exists (default actions: failure-finding, redesign, or run-to-failure)?

Failure Mode and Effects Analysis (FMEA/FMECA, see IEC 60812) supports the criticality ranking. A Risk Priority Number $RPN=S\times O\times D$ (severity, occurrence, detection) is widely used, though it has known weaknesses (equal ratings can hide very different risks), and some industries have moved to action-priority schemes.

```mermaid
flowchart TD
    A["Failure mode identified via FMEA or FMECA"] --> B{"Hidden function: failure only revealed on demand?"}
    B -->|"Yes"| C["Scheduled failure-finding test"]
    B -->|"No"| D{"Detectable precursor with P-F interval longer than response time?"}
    D -->|"Yes"| E{"Sufficient data and expertise for forecasting?"}
    E -->|"No"| F["Condition-based maintenance with thresholds, improve data"]
    E -->|"Yes"| G{"Many interacting assets with shared constraints?"}
    G -->|"No"| H["Predictive maintenance"]
    G -->|"Yes"| I["Prescriptive maintenance"]
    D -->|"No"| J{"Increasing hazard and cost ratio favoring planned action?"}
    J -->|"Yes"| K["Preventive: age or usage-based replacement"]
    J -->|"No"| L{"Safety, environmental, or severe consequence?"}
    L -->|"Yes"| M["Redesign, redundancy, or protective devices"]
    L -->|"No"| N["Reactive: run to failure"]
```

**Example**

```python
from dataclasses import dataclass
from typing import Optional

@dataclass
class FailureMode:
    name: str
    c_f: float                              # cost of unplanned failure
    c_p: float                              # cost of planned intervention
    response_h: float                       # time to plan and execute the intervention
    weibull_beta: Optional[float] = None    # None if unknown
    has_precursor: bool = False
    pf_h: Optional[float] = None            # typical P-F interval in hours
    hidden_failure: bool = False
    safety_critical: bool = False
    data_quality_ok: bool = False
    resource_constrained: bool = False

def select_strategy(fm: FailureMode) -> str:
    """Illustrative decision logic. Thresholds are placeholders and must come from your own RCM study."""
    ratio = fm.c_f / max(fm.c_p, 1e-9)
    if fm.hidden_failure:
        return "Failure-finding task (scheduled functional test)"
    if fm.has_precursor and fm.pf_h is not None and fm.pf_h > 2.0 * fm.response_h:
        if fm.data_quality_ok and fm.resource_constrained:
            return "Prescriptive (optimize action, timing, resources)"
        if fm.data_quality_ok:
            return "Predictive (health model and RUL)"
        return "Condition-based (threshold alarms) and improve data quality"
    if fm.weibull_beta is not None and fm.weibull_beta > 1.5 and ratio > 3.0:
        return "Preventive (age or usage based)"
    if fm.safety_critical:
        return "Redesign, redundancy, or protective devices"
    if ratio <= 3.0:
        return "Reactive (run to failure)"
    return "Preventive inspection while collecting data"
```

The classification feeds a living maintenance plan. Reassess it when failure data accumulate, when instrumentation is added, and after any design or duty change.

**Failure-finding intervals.** For a protective device with exponential failure behavior and low unavailability, the mean unavailability under periodic testing at interval $FFI$ is approximately $FFI/(2\cdot MTTF)$. The test interval for a target unavailability $U$ is therefore approximately:

$$FFI\approx 2\,U\cdot MTTF_{device}$$

Safety instrumented functions follow the quantitative methods of IEC 61511 and IEC 61508, which supersede this approximation for certified safety functions.

### Economics and Return on Investment

A transparent business case compares the **baseline** (current strategy) with the **candidate** strategy using measurable inputs.

**Cost components**

- Direct failure cost: parts, labor, emergency premiums.
- Consequential cost: lost production, scrap, contractual penalties, secondary damage, safety and environmental impact.
- Preventive cost: labor, parts, planned downtime, risk of maintenance-induced failures.
- Programme cost: sensors, connectivity, platform, integration, analytics staff, model upkeep, training.
- Alert cost: inspection of every false alarm.

For a predictive programme with baseline failure frequency $N_f$ per year, recall $r$ (fraction of failures caught with enough lead time), $N_{fa}$ false alarms per year at cost $c_{fa}$ each, and recurring cost $c_{run}$:

$$\text{Benefit}_{year}=N_f\,r\,(c_f-c_p)-N_{fa}\,c_{fa}-c_{run}$$



$$\text{Payback}=\frac{I}{\text{Benefit}_{year}}$$

where $I$ is the up-front investment.

**Example**

Suppose a fleet of 200 pumps with 0.1 failures per pump-year ($N_f=20$), $40,000 per unplanned failure, $6,000 per planned replacement, 70% recall, 15 false alarms per year at $800 each, $60,000 recurring programme cost, and $250,000 investment:

$$\text{Benefit}_{year}=20\times0.7\times34{,}000-15\times800-60{,}000=404{,}000$$



$$\text{Payback}=\frac{250{,}000}{404{,}000}\approx 0.62\ \text{years}\approx 7.4\ \text{months}$$

All inputs are illustrative. The sensitivity is the point of the exercise: halving recall or the failure rate changes the outcome drastically, and the model is valid only for failure modes where early detection is physically possible. Treat consultancy or vendor-quoted savings percentages with caution and derive estimates from your own failure history. [Unverified] Published industry savings figures vary widely and are not reliably transferable across plants.

### Worked Workflow: Comparing Strategies by Simulation

A Monte Carlo simulation lets you compare strategies on the same synthetic failure population before investing in instrumentation. The model below uses Weibull-distributed lives, with degradation that grows linearly to a failure threshold and noisy health measurements. It is an idealized setting, so treat the predictive result as an optimistic bound.

**Example**

```python
import numpy as np

rng = np.random.default_rng(42)

def draw_life(n, beta=3.0, eta=1000.0):
    return eta * rng.weibull(beta, size=n)

def reactive(t_f, c_p, c_f):
    return np.full_like(t_f, c_f), t_f.copy()

def preventive(t_f, c_p, c_f, T):
    failed = t_f < T
    return np.where(failed, c_f, c_p), np.where(failed, t_f, T)

def predictive(t_f, c_p, c_f, sigma=0.08, dt=10.0, lead=100.0, t_min=150.0):
    """Noisy health index h(t) = t / t_f. Fit a line through the origin, extrapolate to h = 1,
    and intervene when the predicted remaining time drops below the required lead time."""
    costs = np.empty_like(t_f)
    durs = np.empty_like(t_f)
    for i, tf in enumerate(t_f):
        grid = np.arange(dt, tf, dt)                       # observation times before failure
        if grid.size == 0:
            costs[i], durs[i] = c_f, tf
            continue
        y = grid / tf + rng.normal(0.0, sigma, grid.size)
        slope = np.cumsum(grid * y) / np.cumsum(grid ** 2)
        t_hat = np.where(slope > 1e-9, 1.0 / np.maximum(slope, 1e-9), np.inf)
        trigger = (grid >= t_min) & ((t_hat - grid) < lead)
        if trigger.any():
            costs[i], durs[i] = c_p, grid[np.argmax(trigger)]
        else:
            costs[i], durs[i] = c_f, tf
    return costs, durs

N, c_p, c_f = 20000, 1000.0, 10000.0
t_f = draw_life(N)

strategies = {
    "Reactive": reactive(t_f, c_p, c_f),
    "Preventive (T=383 h)": preventive(t_f, c_p, c_f, 383.0),
    "Predictive (lead=100 h)": predictive(t_f, c_p, c_f),
}
for name, (c, d) in strategies.items():
    print(f"{name:26s} cost rate = {c.sum() / d.sum():5.2f} per h | "
          f"unplanned share = {(c == c_f).mean():5.1%}")
```

**Output** (illustrative synthetic values, approximate expectations for this model rather than a benchmark result)

```text
Reactive                   cost rate = 11.20 per h | unplanned share = 100.0%
Preventive (T=383 h)       cost rate =  3.95 per h | unplanned share =   5.5%
Predictive (lead=100 h)    cost rate =  1.4  per h | unplanned share =  ~2%
```

The ordering (reactive worst, preventive in the middle, predictive best) is the typical qualitative result when a wear-out failure mode has a reliable precursor. Real programmes usually realize less benefit than this idealized simulation, because degradation is not perfectly linear, sensors drift, operating regimes change, and lead times vary. Try the following experiments:

- Increase the measurement noise `sigma` and observe more premature triggers and more missed failures.
- Increase `lead` and observe the trade-off between fewer failures and more discarded life.
- Change `beta` to 1.0 and observe that the preventive policy loses its advantage while the predictive one depends entirely on whether a precursor still exists.

### System Architecture for Predictive and Prescriptive Maintenance

```mermaid
flowchart LR
    subgraph FIELD["Asset and Field Level"]
        S1["Vibration, temperature, current, pressure sensors"]
        S2["PLC and control data with operating context"]
    end
    subgraph EDGE["Edge Level"]
        E1["Acquisition and feature extraction"]
        E2["Local anomaly detection and alarms"]
    end
    subgraph PLATFORM["Data Platform"]
        P1["Time-series historian and data lake"]
        P2["Asset registry and failure-mode library"]
    end
    subgraph ANALYTICS["Analytics Layer"]
        A1["Health assessment and diagnostics"]
        A2["Prognostics: RUL distribution"]
        A3["Digital twin and simulation"]
    end
    subgraph DECISION["Decision Layer"]
        D1["Prescriptive optimizer: action, window, spares, crew"]
        D2["Risk limits and approval rules"]
    end
    subgraph ENTERPRISE["Enterprise Systems"]
        M1["CMMS or EAM work orders"]
        M2["ERP spares and procurement"]
        M3["MES production schedule"]
    end
    S1 --> E1
    S2 --> E1
    E1 --> E2
    E1 --> P1
    E2 --> A1
    P1 --> A1
    P2 --> A1
    A1 --> A2
    A3 --> A2
    A2 --> D1
    M2 --> D1
    M3 --> D1
    D1 --> D2
    D2 --> M1
    M1 --> F["Execution by technicians with feedback on findings and outcomes"]
    F --> P2
    F --> P1
```

**Design principles**

- **Close the loop.** Technician findings (what was actually wrong, what was replaced) must flow back to the data platform as labels. Without this feedback, models cannot be validated or improved.
- **Keep context with the data.** Load, speed, recipe, and ambient conditions must be stored alongside sensor streams.
- **Separate estimation from policy.** The prognostic model estimates RUL. A separate decision layer encodes costs, risk limits, and constraints, so business rules can change without retraining.
- **Standardize the plumbing.** OPC UA (information-modeled access to controllers), MQTT (lightweight telemetry), and CMMS/EAM APIs are common integration paths. Asset identities should be consistent across historian, CMMS, and ERP.
- **Place computation by latency need.** Fast anomaly screening runs at the edge, while fleet-wide prognostics and optimization run on plant or cloud servers.
- **Keep humans in the loop** at the start. Explainable recommendations (which signal changed, how confident the forecast is, what the alternatives cost) build the trust needed for adoption.

### Key Performance Indicators

| Category | KPI | Notes |
| --- | --- | --- |
| Reliability | MTBF, MTTR, failure frequency | Segment by asset class and failure mode |
| Availability and output | Availability, OEE, unplanned downtime hours | Primary outcome measures |
| Work management | Planned vs. reactive work ratio, schedule compliance, backlog, wrench time | Show execution maturity |
| Cost | Maintenance cost per unit output, share of replacement asset value, emergency-work premium | Compare against the baseline strategy |
| Preventive effectiveness | Preventive-task compliance, failures per preventive task, maintenance-induced failure rate | Detect over-maintenance and induced failures |
| Predictive performance | Recall at required lead time, precision, false alarms per asset-year, lead-time distribution | Measure on held-out assets |
| Prescriptive performance | Recommendation acceptance rate, override reasons, realized vs. predicted cost | Indicates trust and decision quality |
| Inventory | Spare-part service level, stock-out events, inventory value | Linked to prescriptive scheduling |

### Evaluating Predictive Models Correctly

Standard classification accuracy is a poor measure for PdM because failures are rare and timing matters.

- **Split by asset (and by time), not by random rows.** Rows from one asset in both training and test sets leak asset-specific patterns and inflate results.
- **Respect censoring.** Assets still running have unknown failure times, and dropping them biases estimates toward early failure. Survival methods handle this correctly.
- **Evaluate at the decision horizon.** Measure recall and precision for "failure within $H$ hours", where $H$ matches the real planning lead time.
- **Report lead time**, the distribution of warning time before failure. An alert fired one hour before failure counts as a miss operationally.
- **Count false alarms per asset-year** and attach a cost to each.
- **Use asymmetric RUL scoring.** Late predictions (overestimating RUL) are normally worse than early ones. A widely used example is the PHM08 challenge score with $d_i=\widehat{RUL}_i-RUL_i$:

$$s=\sum_i s_i,\qquad s_i=\begin{cases}e^{-d_i/13}-1,& d_i<0\\ e^{d_i/10}-1,& d_i\ge 0\end{cases}$$

For production use, replace the fixed constants with a cost-based loss derived from $c_f$, $c_p$, and the cost of discarded life.

- **Check calibration** of predicted RUL intervals. A "90% interval" that contains the true RUL only 60% of the time leads to systematically risky decisions.
- **Test under regime and maintenance changes.** Performance after recipe changes, sensor replacement, or overhauls often differs from the validation period.

### Implementation Roadmap

1. **Baseline and data audit.** Inventory assets, failure codes, work-order quality, downtime records, and existing sensors. Fix failure-coding practices first.
2. **Criticality ranking.** Use FMEA/FMECA or an RCM study to rank assets and failure modes by consequence and frequency.
3. **Quick wins.** Remove unnecessary preventive tasks, move clearly random failure modes to run-to-failure, and add failure-finding tasks where hidden failures exist.
4. **Pilot on selected failure modes** with a known precursor, adequate P-F interval, and measurable cost (for example, bearings on critical rotating machines).
5. **Instrumentation and data pipeline.** Add sensors and context signals where the physics requires them, and establish time synchronization and asset identity.
6. **Start simple.** Begin with thresholds, trend alarms, and baseline anomaly detection, then add RUL models once the data and labels justify them.
7. **Integrate with workflow.** Connect alerts to the CMMS, with defined response procedures, owners, and feedback fields.
8. **Measure against the baseline** using the KPIs above, and scale only when the pilot shows net benefit.
9. **Add prescriptive logic** where several assets and constraints interact, starting with decision support and moving toward automation as trust grows.
10. **Govern the models.** Monitor drift, retrain on new failures, version models, and review thresholds and costs periodically.

### Maturity Model

| Level | Description | Typical practice | Technology |
| --- | --- | --- | --- |
| 0 | Reactive | Fix after failure, little data | CMMS at most |
| 1 | Planned preventive | Calendar and usage schedules, basic KPIs | CMMS with work planning |
| 2 | Condition-based | Route-based inspection, threshold alarms | Portable instruments, basic online monitoring |
| 3 | Predictive | Health indices, RUL forecasts, risk-ranked alerts | Connected sensors, historian, analytics platform |
| 4 | Prescriptive | Optimized actions, windows, spares, and crews | Optimization, digital twin, integration with MES and ERP |
| 5 | Adaptive or autonomous | Closed-loop adjustment of operation and maintenance | Validated simulators, safety-certified automation |

Organizations rarely sit at one level. Report maturity per asset class and failure mode.

### Common Pitfalls and Best Practices

**Pitfalls**

- Buying sensors or platforms before defining which failure modes, decisions, and savings they support.
- Applying machine learning with very few failure examples and no physical reasoning.
- Treating time-based replacement as universally safe, which ignores maintenance-induced failures and the roughly constant hazard of many failure modes.
- Predicting failures with less warning than it takes to plan and execute the repair.
- Alert fatigue from poorly tuned thresholds, which leads staff to ignore all alerts including real ones.
- Using random train/test splits that leak asset identity, and then overestimating performance.
- Ignoring operating regime, so that normal load changes are flagged as degradation.
- Ignoring sensor faults, which can silently produce a "healthy" signal.
- Not feeding technician findings back into the data, which freezes model quality.
- Treating prescriptive recommendations as authoritative without uncertainty, explanation, or override paths.
- Neglecting cybersecurity and safety for connected monitoring and automated work-order or control actions (IEC 62443 provides the industrial security framework).

**Best practices**

- Start from consequences and economics, then pick the cheapest strategy that controls the risk for each failure mode.
- Use RCM and FMEA to document why each task exists, and prune tasks with no justification.
- Choose inspection and monitoring intervals relative to the P-F interval and the planning lead time.
- Prefer hybrid models (physics plus data) where failure data are scarce.
- Express predictions as distributions and carry that uncertainty into the decision logic.
- Encode costs and risk limits explicitly in a decision layer that can be audited and changed.
- Validate on held-out assets and time periods, and track false alarms and lead time as first-class metrics.
- Keep humans in the loop, with explainable recommendations and tracked overrides, until performance is demonstrated.
- Review the strategy mix regularly, since failure behavior, instrumentation, and costs change over the asset's life.

Behavior and benefit of each strategy vary with failure mechanism, data quality, operating context, and organizational execution, so validate each claim on your own assets before generalizing.

**Conclusion**

Reactive, preventive, predictive, and prescriptive maintenance form a spectrum of increasing information use. Reactive maintenance accepts failure when consequences are low. Preventive maintenance reduces failure probability for wear-out modes by fixed schedules, at the price of discarded life and induced failures. Predictive maintenance uses condition data and RUL forecasts to intervene asset by asset, which is economically powerful when a detectable precursor and a sufficient P-F interval exist. Prescriptive maintenance turns forecasts into optimized decisions that balance cost, risk, resources, and production. A mature programme assigns strategies per failure mode using consequence analysis and economics, builds the data and feedback loop that sustains the models, and measures results against a clear baseline.

**Related Topics**

- Reliability-Centered Maintenance (RCM) and FMEA/FMECA in depth
- Weibull Analysis and Survival Analysis for Reliability Data
- Condition Monitoring Techniques: Vibration, Thermography, Oil Analysis, MCSA
- Health Indicator Construction and Degradation Modeling
- Remaining Useful Life Estimation: Statistical, Physics-Based, and Deep Learning Methods
- Anomaly Detection for Machine Health
- Uncertainty Quantification for RUL and Maintenance Decisions
- Maintenance Optimization: Scheduling, Spare-Parts Inventory, and Opportunistic Maintenance
- Markov Decision Processes and Reinforcement Learning for Maintenance Policies
- Digital Twins for Asset Health and What-If Analysis
- CMMS/EAM Integration, OPC UA, and MQTT for Maintenance Data
- Total Productive Maintenance (TPM) and OEE
- Asset Management Standards (ISO 55000 series) and Maintenance Terminology (EN 13306)
- Functional Safety and Hidden-Failure Testing (IEC 61508, IEC 61511)