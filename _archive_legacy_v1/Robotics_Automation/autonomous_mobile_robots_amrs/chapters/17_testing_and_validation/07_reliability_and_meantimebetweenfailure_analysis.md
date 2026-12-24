## Reliability and Mean-Time-Between-Failure Analysis


### Overview

Reliability engineering quantifies how likely an Autonomous Mobile Robot (AMR) or a fleet of AMRs is to perform its required function, without failure, for a stated duration under stated conditions. Mean Time Between Failures (MTBF) is the most widely quoted summary metric. It is also one of the most misused, so it has to be paired with a clear failure definition, an operating profile, and a statistical treatment of the data.

For AMRs the analysis is harder than for a fixed machine. Failures come from mechanics (drivetrain, casters), electronics (compute, sensors, power), software (localization, planning, fleet communication), the environment (floors, Wi-Fi, lighting), and human interaction (blocked aisles, misloaded totes). Software and environment-driven faults do not "wear out" in the classical sense, so a single MTBF number cannot describe the whole system without care.

> Numerical values in this reference are illustrative teaching values, not data from any specific product. Behavior of libraries, standards editions, and field data will vary by version and deployment.

**Key Points**

- MTBF applies to **repairable** systems. Its non-repairable counterpart is Mean Time To Failure (MTTF).
- $MTBF = 1/\lambda$ holds only when the failure rate $\lambda$ is constant (exponential model, homogeneous Poisson process).
- Under a constant failure rate, only about 36.8% of units survive to a time equal to the MTBF. MTBF is **not** a guaranteed lifetime.
- Wear-out items (motors, bearings, wheels, batteries) should be characterized with Weibull analysis and $B_{10}$ life, not MTBF alone.
- An MTBF claim needs a stated confidence level, exposure (operating hours, distance, or missions), failure-scoring rules, and a check that the rate is stable over time.
- Availability combines reliability (MTBF) and maintainability (MTTR); fleet-level availability also depends on redundancy (spare robots).

### Core Definitions

| Metric | Symbol / Formula | Meaning for AMRs |
| --- | --- | --- |
| Reliability function | $R(t)=P(T>t)$ | Probability a unit operates without failure through time $t$ |
| Failure rate (hazard) | $\lambda(t)=f(t)/R(t)$ | Instantaneous failure intensity given survival to $t$ |
| MTTF | $\int_0^\infty R(t)\,dt$ | Expected life of a non-repairable item (a motor, a bearing) |
| MTBF | Total operating time / number of failures | Mean operating time between failures of a repairable robot or fleet |
| MTTR | Total repair time / number of repairs | Mean time to restore function after a failure |
| MTBI | Operating time / number of interventions | Mean time between human interventions (includes recoverable faults that needed a person) |
| MDBF | Total distance / number of failures | Mean distance between failures; normalizes for speed and duty |
| MMBF | Missions / number of failures | Mean missions between failures; normalizes for task count |
| Inherent availability | $A_i=\dfrac{MTBF}{MTBF+MTTR}$ | Steady-state fraction of uptime, ignoring logistics delays |
| Operational availability | $A_o=\dfrac{\text{uptime}}{\text{uptime}+\text{all downtime}}$ | Includes waiting for parts, technicians, and charging policy |
| $B_{10}$ life | Time by which 10% of units fail | Wear-out design life metric (also written L10) |
| MTTFd | ISO 13849-1 quantity | Mean time to *dangerous* failure of a safety channel, used in safety performance level (PL) determination |

**Choosing the exposure unit.** State it explicitly, because the same fleet log gives different "MTBF" values under different bases:

- **Powered-on hours** include idle and charging time and give the most optimistic MTBF.
- **Operating (mission-active) hours** are the usual basis for AMR MTBF.
- **Moving hours or distance** suit mechanical wear.
- **Missions or picks** suit application-level KPIs.

Converting between bases needs an average speed or duty cycle: $\lambda_{km}=\lambda_{h}/\bar v$, where $\bar v$ is average speed in km/h.

### Failure Modes in AMRs

| Subsystem | Typical failure modes | Dominant behavior | Recommended metric |
| --- | --- | --- | --- |
| Drive train (motors, gearboxes, bearings) | Bearing wear, brush/winding degradation, gear backlash | Wear-out (increasing hazard) | Weibull, $B_{10}$ |
| Wheels, casters, suspension | Tread wear, delamination, debris jamming | Wear-out plus random | Weibull, distance-based life |
| Encoders and cabling | Connector fretting, cable flex fatigue | Fatigue (increasing hazard) | Weibull, flex cycles |
| Battery and charging | Capacity fade, contactor wear, BMS faults | Cycle and calendar aging | Cycle life, state of health trend |
| Range sensors (LiDAR, depth cameras) | Window contamination, motor bearing failure, interference | Mixed | MTBF plus contamination rate |
| Compute and electronics | Thermal stress, power-supply failure, SD/SSD wear | Early life plus random plus wear | MTBF (parts count), Arrhenius acceleration |
| Safety system | Scanner faults, safety controller faults, false trips | Random | MTTFd, PFH (IEC 61508-style) |
| Localization and mapping | Kidnapped-robot events, repetitive-aisle ambiguity, map drift | Scenario-driven | Faults per km or per mission |
| Navigation and planning | Deadlocks, oscillation, costmap corruption | Scenario-driven | Faults per mission |
| Fleet communication | Wi-Fi roaming dropouts, broker outages | Environment-driven | Downtime per hour, dropout rate |
| Software platform | Memory leaks, thread starvation, watchdog trips | Age-dependent (leaks) or random | Uptime between restarts, failures per operating hour |

**Key Points**

- Mechanical items age. Software and environment faults follow scenario exposure rather than elapsed time, and the rate can change abruptly after a software release or a layout change.
- A constant-rate model is a reasonable *working assumption* for a mixed system only after trend testing supports it.

### Failure Classification and Scoring

Before computing anything, fix the failure definition and scoring rules. A Failure Review Board (or equivalent process) typically classifies every event.

| Category | Counted in MTBF? | Examples |
| --- | --- | --- |
| Relevant, chargeable failure | Yes | Component fault, software crash, localization loss requiring recovery |
| Relevant, non-chargeable | Usually no, but reported | Fault from a documented misuse that the design should have tolerated is debatable; agree on the rule in advance |
| Non-relevant | No | Test-equipment fault, operator error outside the specification, external power outage |
| Recovered fault | Counted in *fault* rate, not in *intervention* rate | Autonomous re-localization that succeeded without human help |
| Repeat or dependent failure | Counted once per root cause | Secondary damage from the same initiating fault |

**Autonomous recovery coverage.** If the fault rate is $\lambda_f$ and a fraction $c$ of faults are recovered without human involvement, the intervention rate is

$$\lambda_i=\lambda_f(1-c)$$

so the MTBI is $MTBI=\dfrac{1}{\lambda_f(1-c)}$. Raising $c$ from 0.80 to 0.90 halves the intervention rate. For autonomy-heavy products, improving recovery coverage is often cheaper than eliminating faults.

**Suggested event record (JSON):**

```json
{
  "event_id": "2026-09-14-R07-0031",
  "robot_id": "R07",
  "site": "warehouse-A",
  "sw_version": "4.2.1",
  "hw_revision": "C",
  "timestamp_utc": "2026-09-14T03:22:41Z",
  "operating_hours_at_event": 312.6,
  "odometer_km_at_event": 401.2,
  "subsystem": "localization",
  "failure_mode": "lost_pose_repetitive_aisle",
  "classification": "relevant_chargeable",
  "autonomous_recovery": false,
  "repair_minutes": 45,
  "root_cause_ref": "FRB-2026-118"
}
```

Diagnostics can be sourced from ROS 2 `diagnostic_msgs/DiagnosticArray` topics, watchdog logs, and `rosbag2` recordings kept for post-mortem analysis. Field names and topics depend on your stack.

### Mathematical Foundations

**Reliability, failure density, and hazard.** For a lifetime random variable $T$ with density $f(t)$ and cumulative distribution $F(t)$:

$$R(t)=1-F(t),\qquad \lambda(t)=\frac{f(t)}{R(t)},\qquad R(t)=\exp\!\left(-\int_0^t\lambda(u)\,du\right)$$

**Exponential model (constant hazard).** With $\lambda(t)=\lambda$:

$$R(t)=e^{-\lambda t},\qquad MTBF=\frac{1}{\lambda},\qquad R(MTBF)=e^{-1}\approx 0.368$$

The exponential distribution is memoryless: a robot that has survived 1000 hours has the same remaining-life distribution as a new one. That is appropriate for random faults and inappropriate for wear-out.

**Weibull model.** With shape $\beta$ and scale (characteristic life) $\eta$:

$$R(t)=\exp\!\left[-\left(\frac{t}{\eta}\right)^{\beta}\right],\qquad \lambda(t)=\frac{\beta}{\eta}\left(\frac{t}{\eta}\right)^{\beta-1},\qquad MTTF=\eta\,\Gamma\!\left(1+\frac{1}{\beta}\right)$$



$$B_{p}\ \text{life}:\quad t_p=\eta\left[-\ln(1-p)\right]^{1/\beta}$$

| Shape $\beta$ | Hazard trend | Interpretation |
| --- | --- | --- |
| $\beta<1$ | Decreasing | Infant mortality (manufacturing defects, burn-in candidates) |
| $\beta\approx 1$ | Constant | Random failures, exponential model valid |
| $\beta>1$ | Increasing | Wear-out (bearings, brushes, wheels) |

**The bathtub curve.** A population of components often shows three regimes: early-life failures, a constant-rate useful life, and wear-out.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 370" width="640" height="370" role="img" font-family="sans-serif" font-size="13">
<title>Bathtub Curve of Failure Rate (svg_diagram)</title>
<text x="340" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Bathtub Curve of Failure Rate (svg_diagram)</text>
<line x1="70" y1="50" x2="70" y2="310" stroke="currentColor" stroke-width="2" />
<line x1="70" y1="310" x2="610" y2="310" stroke="currentColor" stroke-width="2" />
<text x="24" y="180" transform="rotate(-90 24 180)" text-anchor="middle" fill="currentColor">Failure rate λ(t)</text>
<text x="340" y="348" text-anchor="middle" fill="currentColor">Operating time</text>
<line x1="210" y1="50" x2="210" y2="310" stroke="currentColor" stroke-width="1" stroke-dasharray="5,5" />
<line x1="470" y1="50" x2="470" y2="310" stroke="currentColor" stroke-width="1" stroke-dasharray="5,5" />
<path d="M 70 80 C 110 220, 150 265, 210 268 L 470 268 C 530 268, 570 200, 610 70" fill="none" stroke="currentColor" stroke-width="3" />
<text x="140" y="288" text-anchor="middle" fill="currentColor">Infant mortality</text>
<text x="140" y="304" text-anchor="middle" fill="currentColor">β&lt;1</text>
<text x="340" y="288" text-anchor="middle" fill="currentColor">Useful life</text>
<text x="340" y="304" text-anchor="middle" fill="currentColor">β≈1, MTBF=1/λ valid</text>
<text x="540" y="288" text-anchor="middle" fill="currentColor">Wear-out</text>
<text x="540" y="304" text-anchor="middle" fill="currentColor">β&gt;1</text>
</svg>

**Repairable systems and the power-law (Crow-AMSAA) model.** A repairable robot is modeled as a counting process $N(t)$ of failures. If failures follow a Non-Homogeneous Poisson Process (NHPP) with the power-law intensity

$$u(t)=\lambda\beta t^{\beta-1}$$

then $\beta<1$ indicates reliability growth (failure intensity decreasing), $\beta=1$ is a Homogeneous Poisson Process (constant MTBF), and $\beta>1$ indicates deterioration. The instantaneous MTBF is $1/u(t)$. For a time-terminated test to time $T$ with $n$ failures at times $t_i$, the maximum-likelihood estimates are

$$\hat\beta=\frac{n}{\sum_{i=1}^{n}\ln(T/t_i)},\qquad \hat\lambda=\frac{n}{T^{\hat\beta}},\qquad MTBF_{cum}=\frac{T}{n},\qquad MTBF_{inst}=\frac{T}{n\hat\beta}$$

**Trend test (Laplace).** Before quoting a single MTBF, test whether the failure rate is stable. For a time-terminated observation to $T$:

$$U=\frac{\frac{1}{n}\sum_{i=1}^{n}t_i-\frac{T}{2}}{T\sqrt{\frac{1}{12n}}}$$

$U\approx 0$ supports a constant rate. $U>1.96$ suggests deterioration and $U<-1.96$ suggests improvement, at roughly the 5% significance level (normal approximation, best with a moderate number of failures).

### System-Level Modeling

**Series system** (any subsystem failure stops the robot). For independent subsystems:

$$R_{sys}(t)=\prod_{i}R_i(t)$$

and with constant rates $\lambda_{sys}=\sum_i\lambda_i$, so $MTBF_{sys}=1/\sum_i\lambda_i$.

**Parallel (active redundant) system** (all must fail for system failure):

$$R_{sys}=1-\prod_{i}\left(1-R_i\right)$$

**$k$-out-of-$n$ system** (at least $k$ of $n$ identical units of reliability $p$ must work):

$$R=\sum_{j=k}^{n}\binom{n}{j}p^{j}(1-p)^{n-j}$$

**Common-cause failures.** Redundant channels often share a cause (a shared power rail, the same software bug, the same contamination). The beta-factor model assigns a fraction $\beta_{cc}$ of each channel's failure rate to a common cause that defeats all channels at once, which caps the benefit of redundancy.

```mermaid
flowchart LR
    B["Battery + BMS"] --> P["Power distribution"]
    P --> C["Main compute"]
    C --> D1["Drive channel L"]
    C --> D2["Drive channel R"]
    C --> S1["Safety scanner A"]
    C --> S2["Safety scanner B"]
    D1 --> W["Wheels + casters"]
    D2 --> W
    S1 --> Z["Safe stop function"]
    S2 --> Z
    C --> N["Nav + localization stack"]
    N --> M["Mission completes"]
    W --> M
    Z --> M
```

In this reliability block diagram the two drive channels are in series (a differential-drive robot cannot continue with one wheel dead), while the two safety scanners form a redundant pair for the safe-stop function.

**Parts-count prediction.** Handbook methods (for example MIL-HDBK-217F, FIDES, Telcordia SR-332) sum component failure rates adjusted by quality and environment factors. MIL-HDBK-217F has not been updated since the 1990s and is widely criticized for absolute accuracy, so predictions are best used for **relative ranking** of design alternatives and for setting priors, not as a substitute for test data.

**Example**

Illustrative assumed rates for a hypothetical AMR, in failures per $10^6$ operating hours:

| Subsystem | $\lambda$ per $10^6$ h |
| --- | --- |
| Drive motor + encoder (2 units, 40 each) | 80 |
| Motor drivers | 25 |
| LiDAR | 30 |
| Main compute | 20 |
| Battery + BMS | 35 |
| Safety controller | 10 |
| Wi-Fi radio | 15 |
| Miscellaneous sensors | 25 |
| Software faults (navigation and localization, estimated) | 120 |
| **Total** | **360** |

$$MTBF_{pred}=\frac{10^6}{360}\approx 2778\ \text{h}$$

Field MTBF is commonly lower than a parts-count prediction because prediction methods omit integration faults, environmental abuse, and process-driven failures [Inference, based on general reliability-engineering experience]. The gap between predicted and observed MTBF is itself a useful diagnostic.

**Temperature acceleration (Arrhenius).** For electronics, thermally driven mechanisms accelerate by

$$AF=\exp\!\left[\frac{E_a}{k_B}\left(\frac{1}{T_{use}}-\frac{1}{T_{stress}}\right)\right]$$

with $E_a$ the activation energy (eV), $k_B=8.617\times10^{-5}$ eV/K, and temperatures in kelvin. The right $E_a$ depends on the failure mechanism and must be justified, not assumed.

### Availability and Maintainability

**Two-state model.** A repairable robot alternates between Up and Down. With failure rate $\lambda=1/MTBF$ and repair rate $\mu=1/MTTR$, steady-state availability is

$$A=\frac{\mu}{\lambda+\mu}=\frac{MTBF}{MTBF+MTTR}$$

```mermaid
stateDiagram-v2
    [*] --> Up
    Up --> Down: failure rate 1/MTBF
    Down --> Up: repair rate 1/MTTR
```

**Fleet availability.** If a site needs at least $k$ working robots out of $n$ deployed, and each robot is independently available with probability $A$, fleet capacity availability follows the $k$-out-of-$n$ formula. Independence is an assumption. A shared-cause event such as a Wi-Fi outage or a bad software release violates it.

**Example**

A fleet of $n=10$ robots, each with $A=0.98$, must keep $k=8$ running:

$$P(\ge 8)=\sum_{j=8}^{10}\binom{10}{j}0.98^{j}\,0.02^{10-j}\approx 0.8171+0.1668+0.0153\approx 0.9991$$

Two spare robots lift capacity availability far above the single-robot 0.98. The cost is idle capital, so spares are sized against the cost of a capacity shortfall.

**Maintainability levers for MTTR:** modular field-replaceable units (wheel modules, battery packs, LiDAR), tool-less access, remote diagnostics, on-board self-tests that localize the fault, and a defined spare-parts pool. Operational availability drops sharply if parts or technicians are not on site.

### Estimating MTBF from Data

**Point estimate.** For total exposure $T$ (fleet operating hours, distance, or missions) and $r$ relevant failures:

$$\widehat{MTBF}=\frac{T}{r}$$

**Confidence bounds (exponential model, time-terminated test).** With $\chi^2_{q,\nu}$ denoting the $q$-quantile of the chi-square distribution with $\nu$ degrees of freedom, and $\alpha=1-C$ for confidence level $C$:

$$\text{One-sided lower bound:}\quad MTBF_L=\frac{2T}{\chi^2_{C,\,2r+2}}$$



$$\text{Two-sided:}\quad \left[\frac{2T}{\chi^2_{1-\alpha/2,\,2r+2}},\ \frac{2T}{\chi^2_{\alpha/2,\,2r}}\right]$$

For a failure-terminated test (stopping at the $r$-th failure), use $2r$ degrees of freedom in the lower bound as well.

**Zero-failure case.** With $r=0$ the one-sided lower bound reduces to

$$MTBF_L=\frac{T}{\ln\!\left(1/\alpha\right)}$$

**Test sizing.** To demonstrate $MTBF\ge M$ at confidence $C$ while allowing up to $c$ failures:

$$T_{req}=\frac{M\,\chi^2_{C,\,2c+2}}{2}$$

For $c=0$ this is $T_{req}=M\ln\!\left(\dfrac{1}{1-C}\right)$.

**Example**

Demonstrating $M=1000$ h at $C=0.90$:

- Zero failures allowed: $T_{req}=1000\ln 10\approx 2303$ h, or about 192 h each for 12 robots.
- One failure allowed: $T_{req}=1000\times7.779/2\approx 3890$ h.

Allowing a failure buys a lower chance of a false rejection at the price of about 69% more exposure.

**Sequential probability ratio test (SPRT).** Instead of a fixed duration, a sequential plan updates a decision after each failure or interval. Let $\theta_0$ be the acceptable MTBF, $\theta_1<\theta_0$ the unacceptable MTBF, $\alpha$ the producer's risk, and $\delta$ the consumer's risk. Define

$$k=\ln\frac{\theta_0}{\theta_1},\qquad s=\frac{1/\theta_1-1/\theta_0}{k}$$

Then, with $r$ failures accumulated over exposure $T$:

$$\text{Reject if } r\ge \frac{\ln\!\left[(1-\delta)/\alpha\right]}{k}+sT,\qquad \text{Accept if } r\le \frac{\ln\!\left[\delta/(1-\alpha)\right]}{k}+sT$$

For $\theta_0=1000$ h, $\theta_1=500$ h, and $\alpha=\delta=0.10$: the reject line is $r\ge 3.17+0.001443\,T$ and the accept line is $r\le -3.17+0.001443\,T$. Acceptance with zero failures is first possible at $T\approx 2197$ h. Practical plans also add a truncation rule (a maximum exposure or failure count) so the test always ends; MIL-HDBK-781-style plans are a standard reference.

**Bayesian estimation for sparse data.** Early in a program there may be few or no field failures. With a Gamma prior on $\lambda$ (shape $a_0$, rate $b_0$ in hours) and a Poisson likelihood, the posterior is

$$\lambda\mid\text{data}\sim\text{Gamma}\left(a_0+r,\ b_0+T\right)$$

A prior equivalent to $a_0$ failures observed over $b_0$ hours can be built from parts-count predictions or from a predecessor platform. The prior's weight must be chosen deliberately: a strong prior from a different design can mask real problems.

**Right-censored data and component life.** Components that have not yet failed when the analysis ends (censored units) still carry information. Discarding them biases life estimates pessimistically. Use maximum-likelihood Weibull fitting with censoring, or Kaplan-Meier for nonparametric survival curves.

**Assumption checks.**

- *Trend:* Laplace test (above), or plot cumulative failures versus cumulative hours; a straight line supports a constant rate.
- *Homogeneity:* Robots, sites, and software versions often differ. Compare rates across groups. Excess variance relative to Poisson (overdispersion) indicates heterogeneity, and pooling then overstates confidence.
- *Independence:* Common-cause events (a network outage hitting all robots) are counted as one event with fleet-wide exposure impact, not as many independent failures.

### Reliability Test Planning and Growth

```mermaid
flowchart TD
    A["Define failure criteria + operating profile"] --> B["Reliability prediction + FMEA"]
    B --> C["Bench and accelerated tests on components"]
    C --> D["Integration tests + simulation fault injection"]
    D --> E["Pilot or endurance run in representative site"]
    E --> F["Score failures via review board"]
    F --> G["Estimate MTBF, MTTR, trend, confidence bounds"]
    G --> H{"Target met with confidence?"}
    H -- "No" --> I["Root cause + corrective action"]
    I --> J["Verify fix, update design and software"]
    J --> E
    H -- "Yes" --> K["Release + continue field monitoring"]
```

**Operating profile.** Define what the robot does during the test: payloads, speeds, ramps, docking and charging cycles, floor types, aisle traffic, ambient temperature, and Wi-Fi conditions. MTBF is only meaningful relative to this profile.

**Component and accelerated testing.**

- *Life tests on wear items:* motor-gearbox dynamometer runs, caster and wheel drum tests, connector and cable flex-cycle tests, battery cycling. Analyze with Weibull.
- *Accelerated Life Testing (ALT):* elevate stress (temperature, load, vibration) and extrapolate with a validated acceleration model such as Arrhenius or an inverse power law. Extrapolation is only as good as the failure-mechanism match.
- *HALT/HASS:* Highly Accelerated Life Testing exposes design weaknesses quickly (thermal cycling, multi-axis vibration) and is a discovery tool, not an MTBF estimator. Highly Accelerated Stress Screening (HASS) screens production units for infant-mortality defects.

**System-level testing.**

- *Endurance and soak runs:* fleet operation in a representative mockup or pilot site with logging.
- *Software fault injection in simulation:* inject sensor dropouts, message loss, clock skew, localization initialization errors, and dynamic obstacles in a simulator, and measure recovery coverage $c$. Simulation results estimate *coverage* and *robustness*; they do not replace hardware exposure for MTBF.
- *Regression and soak testing per release:* tracking failures per operating hour by software version exposes reliability regressions.

**Reliability growth (Test-Analyze-And-Fix, TAAF).** As root causes are found and fixed, the failure intensity falls. The Crow-AMSAA model (above) tracks this: plot cumulative failures versus cumulative hours on log-log axes, where a straight line of slope $\beta<1$ indicates growth. The Duane postulate is the earlier empirical form of the same idea. Fixes should be verified; a growth trend that stalls suggests remaining failure modes are not being addressed.

### FMEA and Fault Tree Analysis

**Failure Mode and Effects Analysis (FMEA)** enumerates failure modes bottom-up and ranks them. The classical Risk Priority Number is

$$RPN=S\times O\times D$$

with Severity, Occurrence, and Detection each rated 1 to 10.

**Example**

| Failure mode | Effect | S | O | D | RPN | Action |
| --- | --- | --- | --- | --- | --- | --- |
| Localization ambiguity in repetitive aisles | Robot stops, needs assist | 7 | 6 | 6 | 252 | Add reflectors or a second localization source, improve recovery |
| LiDAR window contamination | Degraded localization, false stops | 6 | 7 | 4 | 168 | Contamination detection, cleaning schedule |
| Battery contactor wear | Power loss mid-mission | 8 | 3 | 5 | 120 | Cycle counting, preventive replacement |
| Encoder cable flex fatigue | Odometry loss, stop | 7 | 4 | 3 | 84 | Strain relief, flex-rated cable |
| Wi-Fi roaming dropout | Temporary stall | 4 | 8 | 2 | 64 | Roaming tuning, local autonomy during dropouts |
| Safety scanner false trip | Nuisance stop | 5 | 5 | 2 | 50 | Field-set review, filtering |

RPN has known weaknesses (different combinations of S, O, D can give the same product, and severity should dominate). The AIAG and VDA FMEA Handbook (2019) replaces RPN with an Action Priority table. Treat RPN as a screening aid.

**Fault Tree Analysis (FTA)** works top-down from an undesired event. For independent basic events with probabilities $p_i$:

$$\text{AND gate: } P=\prod_i p_i,\qquad \text{OR gate: } P=1-\prod_i(1-p_i)\approx\sum_i p_i\ \ (\text{rare events})$$

```mermaid
flowchart TD
    T["TOP: AMR stops mid-mission, intervention needed"] --> O1{"OR"}
    O1 --> A["Localization loss unrecovered"]
    O1 --> B["Drive fault"]
    O1 --> C["Power loss"]
    O1 --> D["Safety stop not clearable"]
    A --> A1{"AND"}
    A1 --> A2["Pose ambiguity event"]
    A1 --> A3["Auto re-localization fails"]
    B --> B1{"OR"}
    B1 --> B2["Motor or driver failure"]
    B1 --> B3["Encoder or cable failure"]
    C --> C1{"OR"}
    C1 --> C2["Battery or BMS fault"]
    C1 --> C3["Contactor failure"]
```

### Implementation

The following Python module computes exposure-based MTBF, confidence bounds, sizing, SPRT lines, Laplace trend, Crow-AMSAA, Bayesian credible intervals, and Weibull component life with censoring. It requires `numpy`, `scipy`, and `lifelines`; API details (for example `lifelines` attribute names) can vary by library version.

```python
"""amr_reliability.py - fleet reliability utilities for AMR operating logs."""
from __future__ import annotations

import numpy as np
from scipy import stats
from scipy.special import gamma as gamma_fn
from lifelines import WeibullFitter


def mtbf_point(exposure: float, failures: int) -> float:
    return np.inf if failures == 0 else exposure / failures


def mtbf_bounds(exposure: float, failures: int, confidence: float = 0.90,
                time_terminated: bool = True):
    """Chi-square bounds for a constant-rate (HPP) model.

    Returns (two_sided_lower, two_sided_upper, one_sided_lower).
    """
    alpha = 1.0 - confidence
    df_lo = 2 * failures + 2 if time_terminated else 2 * failures
    if df_lo == 0:
        raise ValueError("Failure-terminated bounds need at least one failure.")
    two_lo = 2 * exposure / stats.chi2.ppf(1 - alpha / 2, df_lo)
    one_lo = 2 * exposure / stats.chi2.ppf(confidence, df_lo)
    two_hi = np.inf if failures == 0 else \
        2 * exposure / stats.chi2.ppf(alpha / 2, 2 * failures)
    return two_lo, two_hi, one_lo


def required_exposure(target_mtbf: float, allowed_failures: int = 0,
                      confidence: float = 0.90) -> float:
    """Exposure needed to demonstrate MTBF >= target with c allowed failures."""
    return target_mtbf * stats.chi2.ppf(confidence, 2 * allowed_failures + 2) / 2.0


def sprt_lines(theta0: float, theta1: float, alpha: float = 0.10,
               delta: float = 0.10):
    """Return (slope, reject_intercept, accept_intercept) for r vs. exposure T."""
    k = np.log(theta0 / theta1)
    slope = (1 / theta1 - 1 / theta0) / k
    reject_b = np.log((1 - delta) / alpha) / k
    accept_b = np.log(delta / (1 - alpha)) / k
    return slope, reject_b, accept_b


def laplace_trend(failure_times, T: float) -> float:
    """Laplace U statistic for a time-terminated observation to T."""
    t = np.asarray(failure_times, dtype=float)
    n = len(t)
    return (t.mean() - T / 2) / (T * np.sqrt(1.0 / (12 * n)))


def crow_amsaa(failure_times, T: float):
    """Power-law NHPP MLE. Times are cumulative operating hours.

    Pooling a fleet on cumulative fleet-hours assumes units age roughly in
    lockstep; otherwise use a multi-system estimator with per-unit ages.
    """
    t = np.sort(np.asarray(failure_times, dtype=float))
    n = len(t)
    beta = n / np.sum(np.log(T / t))
    lam = n / T ** beta
    return {"beta": beta, "lambda": lam,
            "mtbf_cumulative": T / n, "mtbf_instantaneous": T / (n * beta)}


def bayes_mtbf(prior_failures: float, prior_hours: float, exposure: float,
               failures: int, cred: float = 0.90):
    """Gamma-Poisson posterior credible interval for MTBF (hours)."""
    post = stats.gamma(a=prior_failures + failures,
                       scale=1.0 / (prior_hours + exposure))
    lam_lo = post.ppf((1 - cred) / 2)
    lam_hi = post.ppf(1 - (1 - cred) / 2)
    return 1.0 / lam_hi, 1.0 / lam_lo


def fit_weibull(durations, observed):
    """Weibull MLE with right-censoring. observed=1 failure, 0 censored."""
    wf = WeibullFitter().fit(durations, event_observed=observed)
    eta, beta = float(wf.lambda_), float(wf.rho_)
    return {"eta": eta, "beta": beta,
            "mttf": eta * gamma_fn(1 + 1 / beta),
            "b10": eta * (-np.log(0.9)) ** (1 / beta)}


if __name__ == "__main__":
    robots, hours_each = 12, 480.0
    T = robots * hours_each                       # 5760 fleet operating hours
    km = 6912.0                                   # fleet distance
    repair_min = [35, 50, 20, 75, 40, 60, 25, 45, 55]
    r = len(repair_min)

    mtbf = mtbf_point(T, r)
    mttr_h = np.mean(repair_min) / 60.0
    lo2, hi2, lo1 = mtbf_bounds(T, r, 0.90)
    slope, rej, acc = sprt_lines(1000, 500)

    print(f"Exposure T            : {T:.1f} h")
    print(f"Relevant failures r   : {r}")
    print(f"MTBF (point)          : {mtbf:.1f} h")
    print(f"MDBF (point)          : {km / r:.1f} km")
    print(f"MTTR                  : {mttr_h:.2f} h")
    print(f"Inherent availability : {mtbf / (mtbf + mttr_h):.4f}")
    print(f"90% two-sided MTBF CI : [{lo2:.1f}, {hi2:.1f}] h")
    print(f"90% one-sided lower   : {lo1:.1f} h")
    print(f"Exposure for 1000 h, 0 failures, 90%: {required_exposure(1000, 0):.0f} h")
    print(f"SPRT: reject r >= {rej:.2f} + {slope:.6f}*T ; accept r <= {acc:.2f} + {slope:.6f}*T")
```

**Output**

Values are rounded and may differ marginally with library version:



```
Exposure T            : 5760.0 h
Relevant failures r   : 9
MTBF (point)          : 640.0 h
MDBF (point)          : 768.0 km
MTTR                  : 0.75 h
Inherent availability : 0.9988
90% two-sided MTBF CI : [366.8, 1226.8] h
90% one-sided lower   : 405.5 h
Exposure for 1000 h, 0 failures, 90%: 2303 h
SPRT: reject r >= 3.17 + 0.001443*T ; accept r <= -3.17 + 0.001443*T
```

The 9 failures in 5760 h give a point MTBF of 640 h, but with 90% one-sided confidence the data only supports claiming about 405 h. The two-sided interval spans more than a 3x range, which is typical when the failure count is small.

**Example** (component wear-out analysis)

A drive-wheel bearing fitted with $\beta=2.1$ and $\eta=8000$ h:

$$MTTF=8000\,\Gamma(1+1/2.1)\approx 8000\times0.886\approx 7090\ \text{h}$$



$$R(5000)=\exp\!\left[-\left(\tfrac{5000}{8000}\right)^{2.1}\right]\approx 0.69,\qquad B_{10}=8000\,(0.1054)^{1/2.1}\approx 2740\ \text{h}$$

A maintenance policy driven by the $B_{10}$ life (about 2740 h) is much more protective than one derived from the 7090 h mean. For wear-out items, an exponential "MTBF" of 7090 h would badly overstate early reliability.

### Common Pitfalls

- **Treating MTBF as expected lifetime.** With a constant rate, 63.2% of units fail before reaching the MTBF.
- **Ignoring the exposure basis.** Powered-on hours, moving hours, kilometers, and missions give different numbers for the same fleet.
- **Quoting a point estimate with no confidence bound.** Small failure counts create wide intervals.
- **Mixing failure classes.** Averaging wear-out mechanics, random electronics, and scenario-driven software faults hides the dominant contributors. Report rates per subsystem.
- **Skipping the trend test.** A growing or shrinking failure rate invalidates a single MTBF.
- **Pooling heterogeneous data.** Different sites, floors, payloads, and software versions can differ by large factors.
- **Dropping censored units** in life analysis.
- **Counting correlated failures as independent** (fleet-wide network or release incidents).
- **Extrapolating accelerated tests** beyond the validated failure mechanism.
- **Confusing reliability with safety.** Safety-related metrics (MTTFd, PFH, diagnostic coverage under ISO 13849-1 or IEC 61508) address *dangerous* failures and follow their own rules. A high MTBF does not demonstrate functional safety.

### Relevant Standards and References

Editions and titles change; verify current versions before citing.

- IEC 60605-4: statistical procedures for estimating exponential-distribution reliability parameters.
- IEC 61124: compliance tests for constant failure rate and constant failure intensity.
- IEC 61649: Weibull analysis.
- IEC 61710: power-law model, goodness-of-fit tests and estimation.
- IEC 61014 and IEC 61164: reliability growth programmes and statistical methods.
- MIL-HDBK-781: reliability test methods, plans, and environments (sequential test plans).
- MIL-HDBK-338B: electronic reliability design handbook.
- MIL-HDBK-189C: reliability growth management.
- ISO 13849-1 and IEC 61508: safety-related control systems (MTTFd, PFH).
- ANSI/RIA R15.08, ISO 3691-4, and ANSI/UL 3100: industrial mobile robot, driverless truck, and automated mobile platform safety.

**Conclusion**

Reliability analysis for AMRs is a chain of decisions: define failures and exposure clearly, decompose the robot into subsystems with appropriate lifetime models, gather data under a representative operating profile, and report MTBF with confidence bounds after checking the constant-rate assumption. Pair MTBF with MTTR to get availability, use Weibull and $B_{10}$ life for wear-out parts, use fault-tolerance coverage to reduce interventions, and use growth tracking to show that corrective actions are actually working.

**Related Topics**

- Weibull analysis and parameter estimation with censored data
- Accelerated life testing and acceleration-factor modeling
- HALT/HASS test design
- Reliability growth modeling (Crow-AMSAA, Duane, multi-system estimators)
- Functional safety metrics (MTTFd, PFH, diagnostic coverage, safety integrity levels)
- Fault injection and chaos testing for robotics middleware
- Predictive maintenance and remaining useful life estimation
- Battery state-of-health and degradation modeling
- Fleet-level availability modeling and spare-robot sizing
- Warranty analysis and field-data reliability reporting