## Anomaly Detection and Environmental Assumption Violations


### Overview

**Anomaly detection** is the family of techniques that identify observations, sequences, or system states that deviate from an expected notion of "normal." An **environmental assumption violation** is the specific condition in which the world the system operates in no longer matches the conditions assumed by its design-time verification, validation, and safety analysis. The two are tightly linked: anomaly detectors are the principal *practical mechanism* for detecting assumption violations that cannot be checked by a simple predicate, because the assumption is statistical, high-dimensional, or only indirectly observable.

Two refreshers on foundational concepts used throughout this item:

- **Environmental assumption:** a statement about the operating environment (inputs, disturbances, other actors, terrain, weather, network behavior) under which a verification or validation result was obtained. Formally, a guarantee has the assume-guarantee shape $\mathcal{A}_{\text{env}} \Rightarrow \mathcal{G}$; the guarantee $\mathcal{G}$ is only justified while $\mathcal{A}_{\text{env}}$ holds.
- **Operational Design Domain (ODD):** the explicitly specified set of operating conditions (environment, geography, speed range, weather, actors, infrastructure) under which a system is designed and validated to function.

The relationship can be stated compactly. Let $P_{\text{design}}$ denote the distribution (or set) of environment behaviors covered by the design-time evidence and $P_{\text{run}}$ the distribution encountered in operation. An environmental assumption violation is a situation where

$$P_{\text{run}} \notin \mathcal{P}_{\text{assumed}} \quad\text{or}\quad \text{support}(P_{\text{run}}) \not\subseteq \text{support}(P_{\text{design}})$$

Anomaly detection tests for evidence of this mismatch from observed data.

**Key Points**

- **Anomaly ≠ assumption violation.** An anomaly is a statistical or behavioral deviation; an assumption violation is a *semantic* failure of the safety argument. Some anomalies are harmless (novel but benign), and some assumption violations produce no statistical anomaly (a violation that stays within the data distribution but breaks a causal or physical assumption).
- **Three complementary detection families:** (1) *specification/predicate* checks for well-defined assumptions, (2) *model-based* residual and observer checks for physical assumptions, and (3) *data-driven* anomaly and out-of-distribution (OOD) detectors for statistical and high-dimensional assumptions.
- **Detection is always a trade-off** between false alarms (availability loss) and missed detections (unsupported guarantees). The threshold is a safety-relevant design parameter.
- **A detector's own validity rests on assumptions** (stationarity, exchangeability, model correctness) that can themselves be violated; detectors need validation and, ideally, diversity.
- **Detection is only useful with a bound response:** each alarm class should map to a defined reaction (log, restrict, degrade, fallback, stop).

---

### Anomaly Types

| Type | Description | Example |
| --- | --- | --- |
| **Point anomaly** | A single observation is abnormal relative to the rest | A lidar range reading of 0 m in an open field |
| **Contextual anomaly** | Abnormal only in a given context (time, location, mode) | 30 m/s speed is normal on a highway, anomalous in a warehouse |
| **Collective anomaly** | A group of observations is abnormal though each element may be normal | A flatlined but plausible-looking sensor stream; an unusual sequence of maneuvers |
| **Distributional / covariate shift** | Input distribution changes, $P_{\text{run}}(x) \neq P_{\text{design}}(x)$ | Night-time images for a daytime-trained detector |
| **Concept drift** | The relationship between inputs and outputs changes, $P_{\text{run}}(y \mid x) \neq P_{\text{design}}(y \mid x)$ | Tire wear changes vehicle dynamics |
| **Novelty / OOD** | Inputs from classes or regimes never seen in design | A never-seen obstacle category |
| **Behavioral anomaly** | Other agents behave outside assumed models | Pedestrian moving far faster or more erratically than the assumed model |
| **Adversarial / malicious** | Inputs crafted to evade or mislead | Physical adversarial patches, spoofed GNSS |
| **Slow drift** | Gradual change that stays under per-sample thresholds | Sensor bias accumulating over hours |
| **Abrupt change** | Sudden regime change | Sensor failure, sudden weather event |

---

### Taxonomy of Environmental Assumptions and Their Observability

```mermaid
flowchart TD
    A[Environmental assumptions] --> B[Physical environment]
    A --> C[Other agents]
    A --> D[Sensing conditions]
    A --> E[Infrastructure and communication]
    A --> F[Data distribution for learned components]
    B --> B1[Weather, terrain, surface friction, temperature, lighting]
    C --> C1[Speed and acceleration bounds, intent models, rule compliance]
    D --> D1[Noise bounds, occlusion rates, calibration, visibility]
    E --> E1[Network latency, loss rates, GNSS availability, map accuracy]
    F --> F1[Training and validation distribution, label semantics]
```

| Assumption class | Example statement | Observability | Primary detection family |
| --- | --- | --- | --- |
| **Physical bounds** | "Surface friction $\mu \ge 0.4$" | Indirect (estimated from wheel slip response) | Model-based estimation and residuals |
| **Agent behavior** | "Lead vehicle decelerates at most $b_{\max}$" | Direct (measured) | Temporal-logic / predicate monitor |
| **Sensor noise bounds** | "Lidar range noise $\sigma \le 0.05$ m" | Statistical (estimated over windows) | Statistical tests, innovation checks |
| **Visibility / lighting** | "Scenes are daylight, no dense fog" | Indirect (from image statistics, dedicated sensors) | OOD / context classifiers |
| **Communication** | "No more than 2 consecutive message losses" | Direct | Sequence-number and timing monitors |
| **Data distribution** | "Inputs resemble validation data" | Statistical, high-dimensional | OOD / drift detectors |
| **Map / infrastructure** | "Lane geometry matches the stored map" | Indirect (perception versus map) | Consistency checks |
| **Rule compliance by others** | "Other drivers obey traffic signals" | Direct, contextual | Behavioral monitors |
| **Rare-event environment** | "No animal crossing at speed" | Only weakly observable | Accepted residual risk, margin |

Assumptions with **weak or no observability** cannot be reliably monitored and must be covered by design margins, ODD restriction, procedure, or explicit acceptance in the safety case.

---

### Detection Families

```mermaid
flowchart TD
    A[Detecting environmental assumption violations] --> B[Specification-based]
    A --> C[Model-based]
    A --> D[Data-driven]
    A --> E[Hybrid and ensemble]
    B --> B1[Predicates and interval checks]
    B --> B2[Temporal-logic monitors]
    C --> C1[Residual and innovation tests]
    C --> C2[Set-membership observers]
    C --> C3[Parameter estimation]
    D --> D1[Density and distance methods]
    D --> D2[Reconstruction-based]
    D --> D3[Ensemble and uncertainty]
    D --> D4[Change-point and drift detection]
    D --> D5[Conformal methods]
    E --> E1[Multiple detectors plus supervisor]
```

#### 1. Specification-Based Detection

For assumptions expressible as formal properties over observable signals, use predicates and temporal-logic monitors. These give interpretable verdicts and, for safety-form properties, conclusive violations.

**Example**

Assumption: "the lead vehicle's deceleration never exceeds $b_{\max}$ and no vehicle cuts in with a gap smaller than $g_{\min}$."

$$\mathbf{G}\,\big(a_{\text{lead}} \ge -b_{\max}\big) \;\wedge\; \mathbf{G}\,\big(\text{cut\_in} \rightarrow \text{gap} \ge g_{\min}\big)$$

A violation means the environment contradicted the assumption under which a braking controller was verified.

Strengths: soundness with respect to the specification, clear semantics. Limitations: requires the assumption to be explicitly formalized and directly observable.

#### 2. Model-Based Detection

Compare predicted behavior (from the design-time model) against observed behavior. With nominal model $x_{k+1} = f(x_k, u_k)$ and output $y_k = h(x_k)$, the residual is

$$r_k = y_k - h\big(f(\hat x_{k-1}, u_{k-1})\big)$$

If the model assumptions (parameters, disturbance bound $\bar w$, noise bound $\bar v$) hold, then $\|r_k\| \le \bar r$ for a derivable $\bar r$. Persistent excursions signal violation of a physical or disturbance assumption.

- **Set-membership / interval observers:** maintain a guaranteed enclosure of the state consistent with model and bounds. An *empty* consistent set proves that some assumption is violated (a sound detection, relative to the stated bounds).
- **Kalman-filter innovation tests:** the normalized innovation squared $\epsilon_k = \nu_k^\top S_k^{-1}\nu_k$ follows a $\chi^2$ distribution with $\dim(\nu)$ degrees of freedom when filter assumptions hold. [Inference] The statistical guarantee depends on the linearization and noise assumptions being approximately valid.
- **Online parameter estimation:** estimate mass, friction, or gain and alarm when estimates leave verified ranges.
- **Disturbance estimation:** estimate a lumped disturbance $\hat w$ and compare against the assumed $w_{\max}$.

#### 3. Data-Driven Detection

For high-dimensional or statistical assumptions, learn a model of normal data and score deviations.

| Method family | Idea | Typical use | Key limitation |
| --- | --- | --- | --- |
| **Density / distance** | Fit a density or use distances in feature space (Mahalanobis, kernel density, nearest neighbors) | OOD inputs to perception | Curse of dimensionality; density in raw pixel space is unreliable |
| **Reconstruction-based** | Autoencoders or PCA; high reconstruction error indicates novelty | Sensor streams, images | Models may reconstruct anomalies well; threshold sensitivity |
| **One-class methods** | One-class SVM, Deep SVDD boundary around normal data | Novelty detection | Sensitive to hyperparameters |
| **Ensemble / uncertainty** | Disagreement among ensemble members, MC dropout variance | Learned component reliability | Uncertainty can be miscalibrated under shift |
| **Isolation-based** | Isolation Forest; anomalies isolated with fewer random splits | Tabular telemetry | Less effective for sequential structure |
| **Sequence models** | Predict next values; large prediction error signals anomaly (LSTM, transformer, autoregressive) | Time-series telemetry | Requires representative normal data; may adapt to slow drift |
| **Change-point / drift detection** | Sequential tests (CUSUM, Page–Hinkley, ADWIN-style windows) on statistics of a stream | Slow or abrupt drift | Choice of monitored statistic |
| **Conformal methods** | Calibrated p-values with finite-sample coverage under exchangeability | Threshold calibration | Guarantee assumes exchangeability |
| **Classifier-based context detection** | Train classifiers of environmental context (weather, scene type) | ODD membership | Requires labeled context data |

#### 4. Hybrid and Ensemble Detection

No single detector covers all assumption types. Combining detectors with different failure modes (predicate + model residual + data-driven) and aggregating with a conservative supervisor improves both coverage and diagnosis.

---

### Key Algorithms

#### Mahalanobis-Distance Novelty Scoring

For feature vector $z$ with training mean $\mu$ and covariance $\Sigma$:

$$d_M^2(z) = (z - \mu)^\top \Sigma^{-1} (z - \mu)$$

Under a Gaussian model in $p$ dimensions, $d_M^2 \sim \chi^2_p$, providing a principled threshold: flag when $d_M^2 > \chi^2_{p,\,1-\alpha}$. Real features are rarely exactly Gaussian, so thresholds are better calibrated empirically on held-out in-distribution data.

**Example**

```python
import numpy as np

class MahalanobisDetector:
    """Fits a Gaussian to design-time features; flags inputs with large
    squared Mahalanobis distance. Threshold calibrated on held-out
    in-distribution data (empirical percentile), not assumed chi-square."""
    def fit(self, train_feats, calib_feats, percentile=99.0):
        self.mu = train_feats.mean(axis=0)
        cov = np.cov(train_feats, rowvar=False) + 1e-6 * np.eye(train_feats.shape[1])
        self.prec = np.linalg.inv(cov)
        d2 = np.array([self._d2(f) for f in calib_feats])
        self.threshold = np.percentile(d2, percentile)
        return self

    def _d2(self, f):
        d = f - self.mu
        return float(d @ self.prec @ d)

    def score(self, f):
        return self._d2(f)

    def is_anomalous(self, f):
        return self._d2(f) > self.threshold

rng = np.random.default_rng(0)
train = rng.normal(0, 1, (4000, 6))
calib = rng.normal(0, 1, (1000, 6))
det = MahalanobisDetector().fit(train, calib)

print("in-dist :", det.is_anomalous(rng.normal(0, 1, 6)))     # typically False
print("shifted :", det.is_anomalous(rng.normal(4, 1, 6)))     # typically True
```

**Output**

An in-distribution sample is usually accepted, and a strongly shifted sample is usually flagged. [Inference] Results depend on the random seed and on how well the Gaussian assumption fits real features.

#### Sequential Change Detection (CUSUM)

For detecting a shift in the mean of a monitored statistic from $\mu_0$ toward $\mu_1$ (for example, a sensor bias appearing), the one-sided CUSUM statistic is

$$S_k = \max\!\big(0,\; S_{k-1} + (x_k - \mu_0 - \kappa)\big), \qquad \text{alarm when } S_k > h$$

with reference value (allowance) $\kappa$ (often $\approx (\mu_1-\mu_0)/2$) and decision threshold $h$. Choosing $h$ trades **average run length to false alarm** against **detection delay**. CUSUM is well suited to detecting slow drift that per-sample thresholds miss.

**Example**

```python
import numpy as np

class CusumDetector:
    """One-sided CUSUM for upward mean shift of a standardized statistic."""
    def __init__(self, mu0=0.0, sigma=1.0, kappa=0.5, h=5.0):
        self.mu0, self.sigma, self.kappa, self.h = mu0, sigma, kappa, h
        self.s = 0.0

    def update(self, x):
        z = (x - self.mu0) / self.sigma
        self.s = max(0.0, self.s + z - self.kappa)
        return self.s > self.h, self.s

rng = np.random.default_rng(3)
det = CusumDetector(kappa=0.5, h=5.0)
stream = np.concatenate([rng.normal(0.0, 1, 200),      # nominal
                         rng.normal(1.0, 1, 200)])     # slow bias appears at k=200
for k, x in enumerate(stream):
    alarm, s = det.update(x)
    if alarm:
        print(f"CUSUM alarm at sample {k} (S={s:.2f}); change began at 200")
        break
```

**Output**

The alarm typically fires some samples after index 200, with the delay depending on the shift size and threshold. [Inference] A small chance of a false alarm before index 200 exists and is controlled by $h$.

#### Conformal Calibration of Anomaly Thresholds

Given calibration scores $s_1,\ldots,s_n$ from in-distribution data, the conformal p-value for a new score $s$ is

$$p(s) = \frac{1 + |\{i : s_i \ge s\}|}{n + 1}$$

If test data are exchangeable with calibration data, $\Pr[p(s) \le \alpha] \le \alpha$. Flagging when $p < \alpha$ gives a controlled false-alarm rate on in-distribution data. Under genuine drift, exchangeability fails and the guarantee no longer applies, which is the situation being detected. Practical use: monitor the **windowed rate** of low p-values and alarm when the rate significantly exceeds $\alpha$.

```python
import numpy as np
from collections import deque

class ConformalWindowMonitor:
    def __init__(self, calib_scores, alpha=0.01, window=100, rate_trip=0.05):
        self.calib = np.sort(np.asarray(calib_scores))
        self.alpha, self.rate_trip = alpha, rate_trip
        self.buf = deque(maxlen=window)

    def p_value(self, s):
        n = len(self.calib)
        n_ge = n - np.searchsorted(self.calib, s, side="left")
        return (1 + n_ge) / (n + 1)

    def update(self, score):
        self.buf.append(self.p_value(score) < self.alpha)
        full = len(self.buf) == self.buf.maxlen
        rate = sum(self.buf) / len(self.buf)
        return {"flag_rate": round(rate, 3), "violated": full and rate > self.rate_trip}

rng = np.random.default_rng(7)
mon = ConformalWindowMonitor(rng.normal(0, 1, 5000) ** 2, alpha=0.01, window=100, rate_trip=0.05)
for _ in range(120):
    r = mon.update(rng.normal(0, 1) ** 2)
print("nominal :", r)
for _ in range(120):
    r = mon.update(rng.normal(2.5, 1) ** 2)
print("shifted :", r)
```

**Output**

In the nominal phase the flag rate stays near $\alpha$ and `violated` is `False`; after the shift, the rate rises well above the trip level and `violated` becomes `True`.

#### Residual-Based Physical Assumption Check

```python
import numpy as np

class ResidualAssumptionMonitor:
    """
    Nominal scalar model  x_{k+1} = a x_k + b u_k + w_k, |w_k| <= w_max, y_k = x_k + v_k, |v_k| <= v_max.
    One-step prediction from the previous *measurement* implies
|y_{k+1} - (a y_k + b u_k)| <= w_max + (1 + |a|) v_max.
    Exceeding this bound proves at least one assumption (dynamics parameters,
    disturbance bound, or noise bound) is violated.
    """
    def __init__(self, a, b, w_max, v_max):
        self.a, self.b = a, b
        self.bound = w_max + (1.0 + abs(a)) * v_max
        self.prev = None

    def step(self, y, u):
        result = {"residual": None, "violated": False}
        if self.prev is not None:
            y_prev, u_prev = self.prev
            r = y - (self.a * y_prev + self.b * u_prev)
            result = {"residual": round(float(r), 4), "violated": abs(r) > self.bound}
        self.prev = (y, u)
        return result

mon = ResidualAssumptionMonitor(a=0.95, b=0.4, w_max=0.05, v_max=0.02)
ys = [1.00, 0.97, 0.94, 0.60, 0.58]      # sudden plant change (e.g., lost traction)
us = [0.0] * len(ys)
for y, u in zip(ys, us):
    print(mon.step(y, u))
```

**Output**

Early steps stay within the bound; at the abrupt change the residual is large and `violated` is `True`. The detection is sound only relative to the stated $w_{\max}$ and $v_{\max}$; if those bounds are themselves wrong, the monitor's guarantee is weakened.

---

### Anomaly Detection for Learning-Enabled Components

Learned components (perception, prediction, policies) carry an implicit environmental assumption: deployment inputs resemble the training and validation data.

#### Where to Detect

| Location | Signal | Pros | Cons |
| --- | --- | --- | --- |
| **Raw input** | Image/point-cloud statistics, sensor health | Independent of the model | Weak semantic sensitivity |
| **Feature space** | Penultimate-layer embeddings | Semantically meaningful; strong OOD signal in practice | Depends on the network; can fail with feature collapse |
| **Output / logits** | Softmax entropy, max-logit, energy score | Cheap, no extra model | Overconfidence on OOD is common |
| **Ensemble disagreement** | Variance across members | Good epistemic-uncertainty proxy | Compute cost |
| **Input reconstruction** | Autoencoder error | Model-independent novelty signal | Can generalize to anomalies |
| **Downstream behavior** | Temporal consistency, plausibility of predictions | Detects functional impact | Later in the pipeline |
| **Context classification** | Weather, lighting, scene classifiers vs. validated ODD | Directly tied to ODD | Needs labeled context data |

**Practical observations (widely reported in the OOD literature):**

- Softmax-confidence baselines are weak; energy-based and feature-space distance scores generally perform better, though performance varies substantially across datasets and shift types. [Unverified] Relative rankings of OOD methods are benchmark-dependent and should be re-evaluated on data representative of the target deployment.
- Detectors often separate *far-OOD* (obviously different) inputs far better than *near-OOD* (subtle, semantically adjacent shifts), which are frequently the more dangerous case.
- Corruptions (noise, blur, weather) typically degrade accuracy *gradually*, so a detector calibrated on a single threshold may miss the region where accuracy has already dropped but the score is still moderate.

#### Linking Detection to Verified Regions

If a formal verification result applies to an input set $\mathcal{X}_{\text{ver}}$ (for example, an $\ell_\infty$ ball around nominal inputs or a partitioned ODD region), a **membership monitor** checks $x \in \mathcal{X}_{\text{ver}}$ directly. This is a specification-style check and does not require statistical inference. Outside $\mathcal{X}_{\text{ver}}$, the formal guarantee is silent, and the system should treat its output with reduced confidence.

#### Temporal and Cross-Modal Consistency

- **Temporal consistency:** tracked objects should persist plausibly across frames; unexplained dropouts suggest perception failure in unfamiliar conditions.
- **Cross-modal consistency:** camera, lidar, and radar detections should agree; systematic disagreement is a strong environmental-anomaly signal (for example, fog degrading lidar and camera differently).
- **Physical plausibility:** predicted or perceived object motion should obey kinematic limits.

---

### From Anomaly Score to Assumption Verdict

A raw anomaly score is not yet an assumption verdict. A structured pipeline:

```mermaid
flowchart LR
    A[Raw signals and features] --> B[Detectors: predicate, residual, statistical, learned]
    B --> C[Scores and per-detector flags]
    C --> D[Temporal filtering: debounce, windows, hysteresis]
    D --> E[Assumption-level evidence: which assumption is implicated]
    E --> F[Fusion and confidence: conservative aggregation]
    F --> G[Verdict: holds / suspect / violated / unknown]
    G --> H[Response policy: log, restrict, degrade, fallback, stop]
    G --> I[Assurance case and field logging]
```

Elements of the pipeline:

1. **Scoring:** each detector produces a score or flag.
2. **Temporal filtering:** require persistence (consecutive samples or window rate) to suppress noise-induced false alarms; use hysteresis to avoid chatter.
3. **Attribution:** map detector outputs to the specific assumption(s) they implicate, using the assumption register (for example, "OOD score high + lighting classifier = night" implicates the lighting/ODD assumption).
4. **Fusion:** combine detectors with a conservative rule; treat "detector unavailable" as its own state.
5. **Verdict semantics:** use at least four states: **holds**, **suspect** (early warning), **violated**, and **unknown** (insufficient or unavailable evidence). Collapsing "unknown" into "holds" silently trusts missing evidence.
6. **Response:** proportional to assumption criticality and time budget.

**Example (fusion)**

```python
from enum import Enum

class V(Enum):
    HOLDS = 0
    SUSPECT = 1
    VIOLATED = 2
    UNKNOWN = 3

def fuse(evidence, critical=False):
    """
    evidence: list of (name, state) with state in V.
    Conservative fusion:
      any VIOLATED                    -> VIOLATED
      any UNKNOWN and critical        -> UNKNOWN (cannot claim assumption holds)
      any SUSPECT                     -> SUSPECT
      any UNKNOWN (non-critical)      -> SUSPECT
      else                            -> HOLDS
    """
    states = [s for _, s in evidence]
    if V.VIOLATED in states:
        return V.VIOLATED
    if V.UNKNOWN in states and critical:
        return V.UNKNOWN
    if V.SUSPECT in states or V.UNKNOWN in states:
        return V.SUSPECT
    return V.HOLDS

print(fuse([("ood", V.SUSPECT), ("residual", V.HOLDS), ("lighting", V.HOLDS)]).name)
print(fuse([("ood", V.HOLDS), ("residual", V.UNKNOWN)], critical=True).name)
print(fuse([("ood", V.VIOLATED), ("residual", V.HOLDS)]).name)
```

**Output**

`SUSPECT`, then `UNKNOWN` (critical assumption with missing evidence), then `VIOLATED`.

---

### Response Strategies

| Assumption status | Typical response |
| --- | --- |
| **Holds with margin** | Normal operation |
| **Suspect** | Increase conservatism (lower speed/authority, larger margins), raise sampling of diagnostics, alert operator, enable extra logging |
| **Violated, non-critical** | Degrade non-essential functions; record; notify |
| **Violated, critical, recoverable** | Switch to a fallback controller or reduced-capability mode whose *own* assumptions still hold; restrict ODD |
| **Violated, critical, unrecoverable** | Minimal-risk maneuver (controlled stop or move to a safe location) |
| **Unknown, critical** | Treat conservatively: restrict operation, seek independent evidence, or transition to a mode not dependent on the unobservable assumption |
| **Unobservable by design** | Rely on margin or procedure; document as residual risk |

Design considerations:

- **Verify fallback preconditions** before switching: a fallback whose assumptions are also violated provides no protection.
- **Graded response** avoids binary all-or-nothing behavior and reduces nuisance stops.
- **Latching:** critical violations typically latch until a verified restart or maintenance action.
- **Learning from violations:** logged violations feed scenario libraries, retraining, ODD redefinition, and re-verification.

---

### Timing and Detection Latency

The detector must detect early enough for the reaction to complete before the hazard becomes unavoidable:

$$T_{\text{onset-to-detect}} + T_{\text{decide}} + T_{\text{react}} \;\le\; T_{\text{hazard}}$$

- **Abrupt violations** (sensor failure, cut-in) demand low-latency detectors: predicates, residual checks, and per-sample scores.
- **Gradual violations** (drift, degradation) can use windowed statistics and change-point detectors, whose detection delay is a design parameter tied to $T_{\text{hazard}}$.
- **Window length trade-off:** longer windows give statistical power but add delay; shorter windows react faster but produce more false alarms.
- **Detection delay for change-point methods** scales roughly inversely with the size of the shift; small drifts may take long to detect. [Inference] The exact relationship depends on the detector and noise level; characterize it empirically for the relevant shift magnitudes.

---

### Evaluating Detectors

| Metric | Meaning | Note |
| --- | --- | --- |
| **Detection latency** | Time from violation onset to alarm | Compare to $T_{\text{hazard}}$ |
| **False-alarm rate** | Alarms per hour or km under nominal conditions | Drives availability; measure on long nominal data |
| **Missed-detection rate** | Violations not flagged | Assess via injection and replay; rare events are hard to bound |
| **AUROC / AUPR** | Threshold-free separability of nominal vs. anomalous | Useful for comparison, but the deployed threshold matters for safety |
| **TPR at fixed FPR** (for example, TPR at 5% FPR) | Detection power at an operating point | Closer to deployment reality than AUROC |
| **Coverage** | Fraction of monitorable assumptions with a detector | From the assumption register |
| **Robustness of the detector** | Behavior under sensor faults, adversarial inputs, and shift in the detector's own calibration | The detector is itself a component that can fail |
| **Calibration stability** | Whether thresholds remain valid over time and across units | Drift in the detector's baseline |

Evaluation practices:

- **Held-out shift benchmarks:** evaluate on realistic shifts (weather, sensor degradation, new environments), not just synthetic noise.
- **Fault and shift injection:** systematically inject sensor faults, timing faults, and environmental changes of controlled magnitude and record detection latency and detection probability as functions of magnitude.
- **Replay of field logs** with labeled incidents and near-misses.
- **Nominal soak tests** to characterize false alarms and the availability cost.
- **Adversarial evaluation** for security-relevant assumptions (spoofing, patches).
- [Inference] Because anomalies are rare and diverse, performance measured on a finite benchmark should be reported with its coverage limits rather than as a general guarantee.

---

### Integration With Assurance and Lifecycle

- **Assumption register linkage:** each detector traces to the assumption(s) it monitors and the evidence (proofs, test campaigns, validation studies) that depend on them. A fired detector identifies which claims are at risk.
- **Dynamic assurance:** claim status (supported / at risk / unsupported) can follow detector verdicts.
- **ODD management:** repeated violations of an ODD-related assumption indicate either that the ODD definition is too broad or that operation is drifting outside it; the response can be ODD restriction or revalidation.
- **Continuous learning cycle:** logged anomalies become scenarios for testing, data for retraining, and evidence for updating assumptions and margins. Any retraining requires re-verification and re-calibration of the detectors trained on the old data.
- **Fleet-level analytics:** aggregate detector outputs across units to detect emerging environmental changes (for example, a new construction pattern or a regional weather regime) faster than a single unit can.
- **Standards context:** for road vehicles, ODD monitoring and detection of performance limitations align with safety-of-the-intended-functionality style arguments; for industrial and service robots, environmental limits in the applicable robot-safety standards are natural monitoring targets. [Unverified] How much assurance credit a given standard or assessor grants an anomaly detector depends on the standard, integrity level, and evidence provided.

---

### Common Pitfalls

1. **Equating "anomaly" with "unsafe."** Novel-but-benign inputs cause needless degradation; unsafe-but-in-distribution conditions go undetected. Tie detectors to specific assumptions and hazards.
2. **Threshold chosen only to minimize false alarms** (or only to maximize detection) without reference to hazard time budgets and severity.
3. **Detector validated only on far-OOD data.** Near-OOD and gradual shifts are the harder, often more important, cases.
4. **Circular monitoring.** Using the same perception stack whose reliability is in question to decide whether its assumptions hold; use independent or diverse evidence where possible.
5. **Stationary calibration in a nonstationary world.** Sensor aging, seasonal effects, and software updates shift the baseline; plan recalibration and re-validation.
6. **Ignoring joint conditions.** Each assumption may hold separately while a combination (for example, high speed with low friction) falls outside the validated region.
7. **Assuming exchangeability under shift.** Conformal and other statistical guarantees weaken exactly when drift occurs; treat them as calibrated alarms, not guarantees under shift.
8. **Overconfidence in softmax or uncertainty outputs** as OOD indicators without calibration under shift.
9. **Adversarially fragile detectors.** Detectors can be evaded or spoofed; for security-relevant assumptions, include adversarial evaluation and diverse detectors.
10. **Collapsing "unknown" into "holds."** Missing or stale evidence must be surfaced explicitly and handled conservatively for critical assumptions.
11. **Alarm fatigue and disabled detectors** resulting from unmanaged false-alarm rates.
12. **No response plan or unsafe fallback,** including fallbacks whose own assumptions fail in the same environmental condition (for example, both controllers verified only for dry surfaces).
13. **Unvalidated detector software and training pipelines,** including leakage between calibration and test data, which inflates measured performance.
14. **Confusing sensor faults with environmental change.** A stuck sensor can mimic a distribution shift; attribution logic should distinguish platform faults from environmental ones (for example, by cross-checking redundant sensors).

---

### Design Checklist

1. **Enumerate environmental assumptions** from proofs, simulations, safety analyses, ODD definitions, and ML data provenance; record identifiers, owners, and dependent evidence.
2. **Classify each assumption** by observability (direct, indirect, statistical, unobservable) and by criticality.
3. **Choose the detection family** per assumption: predicates/temporal logic, model-based residuals or observers, data-driven detectors, or a hybrid.
4. **Determine detection budgets** from $T_{\text{hazard}}$: which assumptions need per-sample detection, which can use windowed statistics.
5. **Design thresholds and temporal filtering** (debounce, windows, hysteresis), calibrating on held-out in-distribution data and, where possible, realistic shifted data.
6. **Define verdict semantics** including suspect and unknown states, and a conservative fusion rule.
7. **Bind responses** with graded severity; verify fallback preconditions and transition safety.
8. **Ensure independence and diversity** of detectors for critical assumptions; distinguish platform faults from environmental shifts.
9. **Validate** with fault and shift injection, replay of field data, nominal soak tests, and adversarial evaluation; report latency, false-alarm, and missed-detection characteristics with coverage limits.
10. **Link to the assurance case** and dynamic claim status; document unobservable assumptions as residual risk.
11. **Plan maintenance:** recalibration, drift in detector baselines, re-verification after retraining or software updates.
12. **Log with context** (pre-trigger buffers, detector scores, attributed assumptions) to support triage and lifecycle feedback.

---

### Summary

Anomaly detection is the practical means of noticing that an operating environment has departed from the assumptions under which a system's verification and validation evidence was produced. Simple, well-defined assumptions can be checked with predicates and temporal-logic monitors; physical assumptions can be checked with model residuals and observers; and statistical, high-dimensional assumptions, especially for learning-enabled components, require data-driven detectors with calibrated thresholds, drift detection, and consistency checks. Raw anomaly scores must be filtered, attributed to specific assumptions, fused conservatively, and mapped to proportional responses, with explicit handling of unknown and unobservable cases. The reliability of the whole arrangement depends on assumption quality, detector validation, appropriate latency relative to hazard time budgets, independence from the components being supervised, and integration into the assurance case and lifecycle feedback loop.

---

**Related Topics**

- Operational design domain (ODD) specification and runtime membership monitoring
- Out-of-distribution detection methods for deep networks (energy scores, feature-space distances, ensembles)
- Sequential change-point detection (CUSUM, Page–Hinkley, ADWIN, Bayesian online change-point detection)
- Conformal prediction and calibrated alarm thresholds under exchangeability
- Set-membership estimation, interval observers, and Kalman-filter consistency tests
- Design-time assumption checking at runtime and assume-guarantee contracts
- Sensor fault detection, isolation, and diagnosis versus environmental anomaly attribution
- Adversarial robustness of anomaly detectors and spoofing detection
- Dynamic assurance cases and safety cases at runtime
- Fleet-level analytics, near-miss analysis, and continuous validation
- Scenario mining and test-suite generation from logged anomalies