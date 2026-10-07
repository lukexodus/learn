## Uncertainty Quantification for Perception and Control


### Overview

**Uncertainty quantification (UQ)** is the practice of estimating, representing, and propagating the confidence a model or system has in its outputs. For ML components in software and robotic systems, UQ answers the question: *how much should downstream logic trust this prediction?*

In Verification & Validation (V&V), UQ serves three roles:

1. **Validation of predictive reliability:** measuring whether stated confidence matches observed correctness (calibration).
2. **Runtime monitoring:** supplying signals that trigger fallback, degraded modes, or human handover when the model is unreliable.
3. **Safe decision-making:** allowing planners and controllers to reason over uncertain perception outputs with quantified margins, rather than treating predictions as ground truth.

In a typical robotic stack, perception produces estimates (object positions, classes, free space), and control or planning consumes them. Errors and uncertainty in perception propagate through prediction, planning, and actuation. UQ makes that propagation explicit and testable.

**Key Points**

- A point prediction without an uncertainty estimate cannot support risk-aware decisions.
- Uncertainty estimates are themselves model outputs and must be validated, not assumed correct.
- Different uncertainty types call for different responses: more data reduces epistemic uncertainty; better sensors or averaging reduces aleatoric uncertainty only to a limit.
- Uncertainty must be *consumed*: an estimate that no downstream component uses provides no safety benefit.

---

### Sources and Types of Uncertainty

| Type | Also Called | Origin | Reducible with More Data? | Typical Signal |
| --- | --- | --- | --- | --- |
| **Aleatoric** | Data, irreducible | Sensor noise, occlusion, inherent ambiguity, label noise | No (bounded by the noise floor) | High predictive variance even with abundant data |
| **Epistemic** | Model, knowledge | Limited training data, model misspecification, unseen regions of input space | Yes | Disagreement between plausible models |
| **Distributional** | Out-of-distribution | Input differs from training distribution | Yes, via data collection | Novelty or OOD scores |
| **Parameter / algorithmic** | Optimization, implementation | Training randomness, numerical precision, quantization | Partly | Run-to-run variation |
| **Dynamics / process** | Model-form uncertainty in plants | Unmodeled physics, wear, environment change | Partly | Prediction residuals |
| **Specification** | Requirement ambiguity | Unclear operating conditions or labels | Via specification work | Annotator disagreement |

**Aleatoric uncertainty** is further split into **homoscedastic** (constant across inputs) and **heteroscedastic** (input-dependent, for example larger noise at long range or in low light).

**Total predictive uncertainty decomposition** (variance form for regression, with $\theta$ the model parameters):

$$\text{Var}[y \mid x] = \underbrace{\mathbb{E}_{\theta}\left[\sigma^2(x;\theta)\right]}_{\text{aleatoric}} + \underbrace{\text{Var}_{\theta}\left[\mu(x;\theta)\right]}_{\text{epistemic}}$$

For classification, the analogue uses entropy: total entropy $\mathcal{H}[\mathbb{E}_\theta\, p(y|x,\theta)]$ equals expected entropy (aleatoric) plus mutual information (epistemic).

---

### Uncertainty in the Perception-to-Control Pipeline

```mermaid
flowchart LR
    S[Sensors<br/>camera, LiDAR, radar, IMU] --> P[Perception<br/>detection, segmentation, localization]
    P --> T[Tracking and State Estimation<br/>Kalman / particle filters]
    T --> F[Prediction<br/>agent trajectories]
    F --> PL[Planning<br/>risk-aware, chance-constrained]
    PL --> C[Control<br/>robust, stochastic MPC]
    C --> A[Actuators]

    P -. per-object uncertainty .-> T
    T -. state covariance .-> F
    F -. trajectory distributions .-> PL
    PL -. safety margins .-> C

    M[Runtime Monitor<br/>calibration, OOD, consistency] -. gates .-> PL
    M -. triggers .-> FB[Fallback or Safe Stop]
    P --> M
    T --> M
```

Each stage both **consumes** uncertainty from upstream and **adds** its own. A common failure pattern is *uncertainty collapse*: a stage discards the upstream uncertainty (for example, a tracker that takes only detector class labels and boxes with no confidence), so downstream stages act on overconfident inputs.

---

### Calibration

A probabilistic classifier is **calibrated** if its stated confidence matches empirical accuracy:

$$\mathbb{P}\left(\hat{y} = y \;\middle|\; \hat{p} = p\right) = p \quad \forall\, p \in [0,1]$$

For example, among all predictions made with 80% confidence, about 80% should be correct.

**Expected Calibration Error (ECE)** with $M$ confidence bins $B_m$:

$$\text{ECE} = \sum_{m=1}^{M} \frac{|B_m|}{n}\,\left|\text{acc}(B_m) - \text{conf}(B_m)\right|$$

**Other calibration and scoring metrics**

| Metric | Definition | Notes |
| --- | --- | --- |
| **ECE** | Weighted average of per-bin | accuracy − confidence |
| **MCE** | Maximum per-bin gap | Worst-case view; relevant to safety |
| **Brier score** | $\frac{1}{n}\sum_i \sum_k (p_{ik} - \mathbb{1}[y_i = k])^2$ | Proper scoring rule; combines calibration and sharpness |
| **Negative log-likelihood (NLL)** | $-\frac{1}{n}\sum_i \log p(y_i \mid x_i)$ | Proper scoring rule; penalizes confident errors heavily |
| **Reliability diagram** | Plot of accuracy vs. confidence per bin | Visual diagnostic |
| **Classwise / adaptive ECE** | ECE per class or with equal-mass bins | Reduces binning artifacts |
| **Calibration error for regression** | Compare nominal vs. empirical coverage of predicted intervals | See regression section |

```python
import numpy as np


def expected_calibration_error(probs: np.ndarray, labels: np.ndarray, n_bins: int = 15):
    """
    probs: (N, K) predicted class probabilities
    labels: (N,) integer ground-truth labels
    Returns ECE and per-bin (accuracy, confidence, count).
    """
    conf = probs.max(axis=1)
    pred = probs.argmax(axis=1)
    correct = (pred == labels).astype(float)

    edges = np.linspace(0.0, 1.0, n_bins + 1)
    ece, bins = 0.0, []
    for lo, hi in zip(edges[:-1], edges[1:]):
        mask = (conf > lo) & (conf <= hi)
        if mask.sum() == 0:
            bins.append((np.nan, np.nan, 0))
            continue
        acc, c = correct[mask].mean(), conf[mask].mean()
        ece += (mask.sum() / len(conf)) * abs(acc - c)
        bins.append((acc, c, int(mask.sum())))
    return ece, bins


def brier_score(probs: np.ndarray, labels: np.ndarray) -> float:
    onehot = np.eye(probs.shape[1])[labels]
    return float(np.mean(np.sum((probs - onehot) ** 2, axis=1)))
```

#### Post-Hoc Recalibration

- **Temperature scaling:** divide logits by a scalar $T > 0$ fitted on a held-out validation set by minimizing NLL:

$$\hat{p}_k = \frac{\exp(z_k / T)}{\sum_j \exp(z_j / T)}$$

A single parameter preserves the arg-max (so accuracy is unchanged) and often reduces ECE substantially for modern deep networks.

- **Vector / matrix scaling:** per-class scaling parameters.
- **Isotonic regression and Platt scaling:** non-parametric or logistic mapping of scores to probabilities.
- **Histogram binning and Dirichlet calibration:** alternative multiclass recalibration methods.

```python
import torch
import torch.nn as nn
import torch.nn.functional as F


class TemperatureScaler(nn.Module):
    def __init__(self):
        super().__init__()
        self.log_T = nn.Parameter(torch.zeros(1))  # T = exp(log_T) > 0

    def forward(self, logits):
        return logits / self.log_T.exp()

    def fit(self, val_logits: torch.Tensor, val_labels: torch.Tensor, max_iter: int = 100):
        opt = torch.optim.LBFGS([self.log_T], lr=0.1, max_iter=max_iter)

        def closure():
            opt.zero_grad()
            loss = F.cross_entropy(self(val_logits), val_labels)
            loss.backward()
            return loss

        opt.step(closure)
        return self.log_T.exp().item()
```

**Key Points**

- Calibrate on a **held-out** set that is disjoint from training data and from the final test set.
- Calibration is **not** transferable across distribution shift: a model calibrated on daytime data may be badly miscalibrated at night or under sensor degradation. [Inference] Calibration quality typically degrades as shift severity increases, though the degree varies by model and shift type.
- Aggregate ECE can hide poor calibration on safety-critical subgroups (pedestrians, small objects, long range). Report calibration stratified by class, range, occlusion, and environmental condition.

---

### Uncertainty Estimation Methods for Neural Networks

| Method | Uncertainty Captured | Cost | Notes |
| --- | --- | --- | --- |
| **Softmax confidence** | Mostly aleatoric (poorly calibrated) | Free | Baseline only |
| **Heteroscedastic output heads** | Aleatoric | Negligible | Network predicts mean and variance |
| **MC Dropout** | Epistemic (approximate) | $T$ forward passes | Easy to add; quality depends on dropout placement |
| **Deep ensembles** | Epistemic | $M\times$ training and inference | Often the strongest practical baseline |
| **Bayesian neural networks (variational, Laplace)** | Epistemic | Moderate to high | Laplace approximation can be applied post hoc |
| **SWAG / snapshot ensembles** | Epistemic | Low to moderate | Cheaper approximations of ensembles |
| **Evidential deep learning** | Aleatoric and epistemic | Single pass | Sensitive to training objective; can be unreliable |
| **Gaussian processes / deep kernel learning** | Epistemic | Scales poorly with data | Principled but limited scalability |
| **Test-time augmentation** | Input-sensitivity | $T$ forward passes | Captures robustness to transforms |
| **Conformal prediction** | Distribution-free coverage | Low (needs calibration set) | Provides statistical guarantees under exchangeability |

#### Heteroscedastic Regression (Aleatoric)

The network outputs a mean $\mu(x)$ and log-variance $s(x) = \log \sigma^2(x)$. Training minimizes the Gaussian negative log-likelihood:

$$\mathcal{L}(\theta) = \frac{1}{N}\sum_{i=1}^{N}\left[\frac{(y_i - \mu(x_i))^2}{2\,\sigma^2(x_i)} + \frac{1}{2}\log\sigma^2(x_i)\right]$$

Predicting $\log \sigma^2$ instead of $\sigma^2$ improves numerical stability.

```python
import torch
import torch.nn as nn


class HeteroscedasticRegressor(nn.Module):
    def __init__(self, in_dim: int, hidden: int = 128):
        super().__init__()
        self.body = nn.Sequential(nn.Linear(in_dim, hidden), nn.ReLU(),
                                  nn.Linear(hidden, hidden), nn.ReLU())
        self.mu = nn.Linear(hidden, 1)
        self.log_var = nn.Linear(hidden, 1)

    def forward(self, x):
        h = self.body(x)
        return self.mu(h), self.log_var(h)


def gaussian_nll(mu, log_var, y):
    return (0.5 * torch.exp(-log_var) * (y - mu) ** 2 + 0.5 * log_var).mean()
```

#### Deep Ensembles for Regression

Each of $M$ members outputs $(\mu_m, \sigma_m^2)$. The ensemble is approximated as a Gaussian mixture, with moment-matched mean and variance:

$$\mu_* = \frac{1}{M}\sum_m \mu_m, \qquad \sigma_*^2 = \underbrace{\frac{1}{M}\sum_m \sigma_m^2}_{\text{aleatoric}} + \underbrace{\frac{1}{M}\sum_m \mu_m^2 - \mu_*^2}_{\text{epistemic}}$$

```python
import torch


@torch.no_grad()
def ensemble_predict(models, x):
    mus, vars_ = [], []
    for m in models:
        m.eval()
        mu, log_var = m(x)
        mus.append(mu)
        vars_.append(log_var.exp())
    mus, vars_ = torch.stack(mus), torch.stack(vars_)       # (M, N, 1)
    mean = mus.mean(0)
    aleatoric = vars_.mean(0)
    epistemic = mus.var(0, unbiased=False)
    return mean, aleatoric, epistemic, aleatoric + epistemic
```

#### Monte Carlo Dropout

Keep dropout active at inference and average $T$ stochastic passes. This is a cheap approximation to Bayesian inference, but the resulting uncertainty depends heavily on dropout rate and layer placement. [Inference] MC Dropout is generally considered a weaker epistemic estimator than deep ensembles, though it is far cheaper to deploy.

**Key Points**

- **Cost versus benefit:** ensembles multiply memory and latency, which is often prohibitive on embedded robotic hardware. Options include shared-backbone multi-head ensembles, distillation of ensemble uncertainty into a single network, or post-hoc Laplace approximations.
- Behavior of these methods varies with architecture, dataset, and training regime; validate each empirically for the target component.

---

### Uncertainty in Perception Tasks

#### Image Classification

Output-level uncertainty (softmax entropy, mutual information) plus calibration. Rejection or selective classification can be based on thresholded uncertainty.

#### Object Detection

Detection has several uncertainty dimensions:

| Component | Uncertainty | Common Approach |
| --- | --- | --- |
| **Classification** | Class probability, background vs. object | Calibrated class scores, ensemble variance |
| **Localization** | Box coordinates and extent | Predict Gaussian or Laplace distribution over box parameters |
| **Existence** | Whether an object is present (false positives) | Objectness score calibration |
| **Missed detections** | False negatives | Hard to quantify from outputs alone; requires recall-oriented evaluation and OOD/anomaly monitoring |

Evaluation metrics specific to probabilistic detection include **Probability-based Detection Quality (PDQ)** and **Localization Recall Precision (LRP)**. [Unverified] Details of these metrics and their standard implementations should be confirmed against the original publications.

#### Semantic Segmentation

Per-pixel predictive entropy or mutual information produces an **uncertainty map**. Uncertainty tends to concentrate on object boundaries (aleatoric) and unfamiliar objects (epistemic). Evaluate with per-pixel calibration and with region-level analysis for safety-relevant classes.

#### Depth Estimation and Regression Tasks

Predict per-pixel mean and variance (heteroscedastic loss). Uncertainty typically grows with distance and in textureless or reflective regions.

#### LiDAR and Point Cloud Perception

Uncertainty arises from sparsity at range, occlusion, and reflection artifacts. Methods include ensembles over point-cloud detectors and per-box variance predictions.

#### Localization and State Estimation

Classical probabilistic filters produce **explicit covariance** and are a natural UQ backbone for robotics:

- **Kalman filter (KF):** exact for linear-Gaussian systems.
- **Extended and Unscented Kalman filters (EKF/UKF):** nonlinear approximations.
- **Particle filters:** represent arbitrary posteriors with weighted samples.

**Kalman filter update** (state $x$, covariance $P$, measurement $z$, measurement model $H$, measurement noise $R$):

$$K = P^-H^\top (H P^- H^\top + R)^{-1}$$



$$\hat{x} = \hat{x}^- + K(z - H\hat{x}^-), \qquad P = (I - KH)P^-$$

A learned perception module can supply the measurement noise $R$ (for example, from a heteroscedastic head), so that the filter weights each measurement by its reliability.

```python
import numpy as np


def kalman_update(x_prior, P_prior, z, H, R):
    """Standard Kalman measurement update. R can be predicted per-measurement by a learned model."""
    S = H @ P_prior @ H.T + R
    K = P_prior @ H.T @ np.linalg.inv(S)
    innovation = z - H @ x_prior
    x_post = x_prior + K @ innovation
    P_post = (np.eye(len(x_prior)) - K @ H) @ P_prior
    return x_post, P_post, innovation, S


def nis(innovation, S):
    """Normalized Innovation Squared: should follow chi-square with dim(z) dof if the filter is consistent."""
    return float(innovation.T @ np.linalg.inv(S) @ innovation)
```

**Filter consistency checks** (V&V of the estimator's uncertainty):

- **NIS (Normalized Innovation Squared):** measurements vs. predicted innovation covariance.
- **NEES (Normalized Estimation Error Squared):** requires ground truth; tests whether the estimated covariance matches actual error.
- Both should be approximately $\chi^2$-distributed with the appropriate degrees of freedom when the filter is consistent. Persistent NIS/NEES above the expected range indicates **overconfidence**.

---

### Conformal Prediction

**Conformal prediction** produces prediction *sets* or *intervals* with a finite-sample marginal coverage guarantee, without assuming a specific model form. The main assumption is **exchangeability** of calibration and test data.

**Split conformal prediction for regression:**

1. Split data into a proper training set and a calibration set of size $n$.
2. Compute nonconformity scores on the calibration set, e.g. $s_i = |y_i - \hat{\mu}(x_i)|$.
3. Let $\hat{q}$ be the $\lceil (n+1)(1-\alpha) \rceil / n$ empirical quantile of $\{s_i\}$.
4. For a new $x$, output the interval $[\hat\mu(x) - \hat q,\; \hat\mu(x) + \hat q]$.

The resulting guarantee is:

$$\mathbb{P}\left(y_{\text{new}} \in C(x_{\text{new}})\right) \ge 1 - \alpha$$

```python
import numpy as np


def split_conformal_interval(cal_pred, cal_true, test_pred, alpha=0.1):
    """Symmetric absolute-residual conformal intervals."""
    scores = np.abs(cal_true - cal_pred)
    n = len(scores)
    q_level = min(1.0, np.ceil((n + 1) * (1 - alpha)) / n)
    q_hat = np.quantile(scores, q_level, method="higher")
    return test_pred - q_hat, test_pred + q_hat


def split_conformal_classification(cal_probs, cal_labels, test_probs, alpha=0.1):
    """Prediction sets using score = 1 - p(true class)."""
    n = len(cal_labels)
    scores = 1.0 - cal_probs[np.arange(n), cal_labels]
    q_level = min(1.0, np.ceil((n + 1) * (1 - alpha)) / n)
    q_hat = np.quantile(scores, q_level, method="higher")
    return [np.where(1.0 - p <= q_hat)[0] for p in test_probs]
```

**Key Points**

- Coverage is **marginal** (averaged over inputs), not conditional on each input. Coverage for specific subgroups or difficult inputs can be lower.
- Under distribution shift, exchangeability is violated and the guarantee no longer holds as stated. Extensions exist (adaptive conformal inference, weighted conformal for covariate shift, conformal for time series), each with its own assumptions.
- Set size is informative: large sets indicate high uncertainty. Set-size statistics are a useful runtime signal.
- Conformal prediction wraps around any base model, which makes it attractive for V&V of legacy or third-party components.

---

### Uncertainty Propagation Through Control

#### Robust, Stochastic, and Chance-Constrained Formulations

| Approach | Uncertainty Model | Guarantee Type | Typical Use |
| --- | --- | --- | --- |
| **Robust control / robust MPC** | Bounded set (worst-case) | Hard constraint satisfaction within the set | Bounded disturbances; conservative |
| **Stochastic MPC** | Probability distribution | Expected cost, probabilistic constraints | Gaussian or sampled noise |
| **Chance-constrained optimization** | Distribution with risk level $\epsilon$ | $\mathbb{P}(\text{constraint violated}) \le \epsilon$ | Collision avoidance under perception uncertainty |
| **Risk-sensitive control (CVaR, entropic risk)** | Distribution, tail-aware | Bounds on tail losses | Safety-critical planning |
| **Scenario / sampling-based MPC** | Sampled scenarios | Probabilistic guarantee via scenario theory | Non-Gaussian uncertainty |
| **Adaptive and learning-based control with uncertainty** | Learned model with epistemic bounds | Depends on model class (GP, ensembles) | Uncertain or changing dynamics |

**Chance constraint example** (collision avoidance): let $d(x_t)$ be the distance to an obstacle whose position is uncertain. Require:

$$\mathbb{P}\left(d(x_t) \ge d_{\min}\right) \ge 1 - \epsilon$$

For a Gaussian-distributed obstacle position with covariance $\Sigma$, and a linearized distance, this can be converted to a deterministic tightened constraint:

$$\bar{d}(x_t) \ge d_{\min} + \Phi^{-1}(1-\epsilon)\,\sqrt{a^\top \Sigma\, a}$$

where $\bar{d}$ is the nominal distance, $a$ the gradient of the distance with respect to the obstacle position, and $\Phi^{-1}$ the standard normal quantile function. Larger perception covariance therefore automatically enlarges the safety margin.

```python
import numpy as np
from scipy.stats import norm


def tightened_min_distance(d_min: float, obstacle_cov: np.ndarray,
                           direction: np.ndarray, epsilon: float) -> float:
    """
    Required nominal clearance so that P(dist >= d_min) >= 1 - epsilon,
    assuming a Gaussian obstacle-position error and a linearized distance
    along the unit vector `direction` (from obstacle to ego).
    """
    a = direction / np.linalg.norm(direction)
    sigma_d = float(np.sqrt(a @ obstacle_cov @ a))
    return d_min + norm.ppf(1.0 - epsilon) * sigma_d


cov = np.diag([0.30**2, 0.15**2])            # meters^2, from perception / tracker
req = tightened_min_distance(d_min=1.0, obstacle_cov=cov,
                             direction=np.array([1.0, 0.0]), epsilon=0.01)
print(f"Required nominal clearance: {req:.2f} m")
```

**Output**

```text
Required nominal clearance: 1.70 m
```

The value follows from $1.0 + 2.326 \times 0.30 \approx 1.70$ m under the stated Gaussian and linearization assumptions.

#### Uncertainty-Aware Planning Patterns

- **Inflate obstacles** according to per-object covariance or conformal radius.
- **Speed modulation:** reduce velocity as perceptual uncertainty rises, to preserve stopping-distance margin.
- **Information-gathering behavior:** choose actions that reduce uncertainty (slow down, reposition sensors, take a different viewpoint).
- **Belief-space planning (POMDPs):** plan over probability distributions of state rather than point estimates; exact solutions are intractable in general, so approximations are used.
- **Contingency planning:** maintain a safe fallback trajectory valid under the uncertainty set.

#### Learning-Based Control and Model Uncertainty

For learned dynamics models $\hat{f}_\theta(x,u)$:

- Use ensembles or Gaussian processes to estimate epistemic uncertainty of predicted next states.
- **Penalize or constrain** actions that drive the system into regions of high model disagreement (pessimistic or conservative model-based RL).
- Use **Lyapunov- or control-barrier-function-based safety filters** that override the learned controller when uncertainty-inflated safety conditions may be violated.
- [Inference] Combining learned controllers with a verified safety filter generally provides stronger assurance arguments than relying on uncertainty estimates alone, since the filter's guarantees do not depend on the learned model's calibration.

---

### Runtime Monitoring with Uncertainty Signals

A monitor consumes uncertainty and consistency signals and decides whether the ML component's output can be trusted.

| Signal | Detects | Notes |
| --- | --- | --- |
| **Predictive entropy / mutual information** | Ambiguity, novelty | Requires calibration to set thresholds |
| **Ensemble disagreement** | Epistemic uncertainty | Higher cost |
| **OOD score** | Distribution shift | See related OOD topic |
| **Conformal set size** | Difficulty relative to calibration data | Statistically grounded threshold |
| **Filter NIS / innovation gating** | Perception inconsistent with dynamics model | Cheap, well-understood |
| **Cross-sensor consistency** | Sensor fault or perception error | Camera vs. LiDAR vs. radar |
| **Temporal consistency** | Flickering detections, track instability | Sequence-level check |
| **Self-diagnostics** | Sensor health (blockage, degraded SNR) | Hardware-level indicators |

```python
from dataclasses import dataclass


@dataclass
class UncertaintyGate:
    """Simple gating logic mapping uncertainty signals to a supervisory mode."""
    entropy_warn: float = 0.8
    entropy_stop: float = 1.4
    nis_limit: float = 9.21       # chi-square(2 dof) at 99%; adapt to dim(z)

    def decide(self, entropy: float, nis_value: float, sensors_agree: bool) -> str:
        if entropy > self.entropy_stop or nis_value > 3 * self.nis_limit or not sensors_agree:
            return "SAFE_STOP"
        if entropy > self.entropy_warn or nis_value > self.nis_limit:
            return "DEGRADED"      # reduce speed, widen margins
        return "NOMINAL"
```

The thresholds above are placeholders; real values must be derived from calibration data and a hazard analysis.

**Selective prediction** (learning to defer) trades coverage for accuracy. Evaluate with a **risk–coverage curve**: plot error rate against the fraction of inputs on which the model makes a prediction, sorted by decreasing confidence. The **area under the risk–coverage curve (AURC)** summarizes ranking quality of the uncertainty signal.

---

### Evaluating the Quality of Uncertainty Estimates

Uncertainty estimates are only useful if they are *informative* (rank errors well) and *calibrated* (numerically meaningful).

| Property | Question | Metric / Test |
| --- | --- | --- |
| **Calibration** | Does 90% confidence mean 90% correct? | ECE, reliability diagram, coverage of intervals |
| **Sharpness** | Are intervals or sets as tight as possible while valid? | Mean interval width, average set size |
| **Ranking / discrimination** | Are errors assigned higher uncertainty than correct predictions? | AUROC of error detection, AURC, AUPR |
| **Proper scoring** | Overall probabilistic quality | NLL, Brier score, CRPS (regression) |
| **Robustness to shift** | Does quality survive shift? | Metrics under corruption and domain shift |
| **Downstream utility** | Does using uncertainty improve safety or task performance? | Collision rate, mission success, intervention rate |
| **Consistency of filters** | Are covariances statistically consistent? | NIS, NEES |
| **Coverage under shift** | Do conformal guarantees hold empirically? | Empirical coverage per subgroup and per condition |

**Regression coverage test.** For nominal level $1-\alpha$, compute the **prediction interval coverage probability (PICP)** on test data:

$$\text{PICP} = \frac{1}{n}\sum_{i=1}^{n}\mathbb{1}\left[y_i \in [\ell_i, u_i]\right]$$

and compare to $1-\alpha$. Report alongside mean interval width so that trivially wide intervals are not rewarded.

```python
import numpy as np


def interval_metrics(y, lower, upper, alpha=0.1):
    covered = (y >= lower) & (y <= upper)
    return {
        "nominal": 1 - alpha,
        "PICP": float(covered.mean()),
        "mean_width": float((upper - lower).mean()),
    }


def risk_coverage_curve(confidence, correct):
    """Returns coverage and selective risk (error rate among retained samples), ordered by confidence."""
    order = np.argsort(-confidence)
    correct_sorted = correct[order].astype(float)
    n = len(correct_sorted)
    coverage = np.arange(1, n + 1) / n
    risk = 1.0 - np.cumsum(correct_sorted) / np.arange(1, n + 1)
    return coverage, risk
```

---

### V&V Process for Uncertainty Quantification

```mermaid
flowchart TD
    A[Identify safety-relevant<br/>uncertainty consumers<br/>planner, controller, monitor] --> B[Specify UQ requirements<br/>calibration targets, coverage,<br/>latency, conditions]
    B --> C[Select UQ method<br/>heteroscedastic, ensemble,<br/>conformal, filter covariance]
    C --> D[Train and calibrate on<br/>disjoint data splits]
    D --> E[Validate on stratified test sets<br/>class, range, weather, sensor state]
    E --> F[Stress test under shift<br/>corruptions, sensor faults, OOD]
    F --> G{Requirements met<br/>across ODD?}
    G -- No --> H[Improve model, data,<br/>recalibrate, or restrict ODD]
    H --> C
    G -- Yes --> I[Integrate with planner<br/>and safety monitor]
    I --> J[System-level testing<br/>simulation and closed-loop]
    J --> K[Deploy with runtime<br/>calibration monitoring]
    K --> L[Collect field data,<br/>detect drift, recalibrate]
    L --> E
```

**Key Points**

- **Specify requirements quantitatively**, for example: "For pedestrian detections at range 10–40 m in daylight and rain, the localization 95% prediction intervals shall achieve empirical coverage between 93% and 97% on the validation set."
- **Separate data splits:** training, calibration, and final test must be disjoint; calibration data reused for testing yields optimistic results.
- **Stratify results** across the operational design domain; average metrics can mask failures in rare but critical conditions.
- **Evaluate end to end.** Improvement in ECE does not guarantee improved closed-loop safety. Test in simulation and hardware-in-the-loop with metrics such as collision rate, minimum time-to-collision, and intervention rate.
- **Monitor calibration in operation.** Where delayed ground truth is available (for example, from later sensor measurements or human review), track rolling calibration and coverage.

---

### Uncertainty in Simulation-Based and Statistical Validation

UQ also applies to the *validation process itself*:

- **Statistical confidence in test results:** a measured failure rate from $n$ trials has sampling uncertainty. For zero observed failures in $n$ independent trials, the one-sided upper bound at confidence $1-\delta$ (the "rule of three" approximation when $\delta = 0.05$) is approximately:

$$p_{\text{upper}} \approx \frac{-\ln \delta}{n} \;\; \left(\approx \frac{3}{n} \text{ for } \delta = 0.05\right)$$

- **Clopper–Pearson (exact binomial) intervals** provide conservative confidence bounds for failure probability.
- **Simulation-to-reality gap:** simulator fidelity is itself an uncertain quantity; evidence from simulation should be weighted with an explicit model of that gap. [Inference] Validating a small sample of simulated scenarios against real-world replays helps to bound the gap, but does not eliminate it.
- **Importance sampling and rare-event simulation** (for example, cross-entropy methods, subset simulation) estimate small failure probabilities more efficiently than naive Monte Carlo.
- **Sensitivity analysis** (Sobol indices, Morris screening) identifies which uncertain parameters most influence safety metrics.

```python
import numpy as np
from scipy.stats import beta


def clopper_pearson_upper(failures: int, n: int, confidence: float = 0.95) -> float:
    """Exact one-sided upper confidence bound on failure probability."""
    if failures >= n:
        return 1.0
    return float(beta.ppf(confidence, failures + 1, n - failures))


print(f"Upper bound with 0 failures in 3000 runs: {clopper_pearson_upper(0, 3000):.5f}")
```

**Output**

```text
Upper bound with 0 failures in 3000 runs: 0.00100
```

This bound assumes independent, identically distributed trials drawn from the operational distribution of interest; scenario sets chosen adversarially or non-representatively do not support this interpretation.

---

### Selecting an Approach

| Situation | Reasonable Approach | Rationale |
| --- | --- | --- |
| Frozen third-party classifier, no retraining | Temperature scaling plus conformal prediction | Post-hoc, model-agnostic, minimal integration effort |
| Regression output feeding a filter | Heteroscedastic head, or ensemble, feeding $R$ into a Kalman filter | Natural fit with probabilistic state estimation |
| Safety-critical detection, ample compute | Deep ensemble with calibration and OOD monitor | Strong empirical epistemic estimates |
| Embedded, tight latency | Single-pass heteroscedastic model, temperature scaling, lightweight monitors | Low overhead |
| Need distribution-free coverage guarantee | Split conformal prediction with subgroup evaluation | Finite-sample marginal guarantee |
| Learned dynamics in MPC | GP or ensemble dynamics model with chance constraints or safety filter | Propagates epistemic uncertainty into decisions |
| Sequential or drifting data | Adaptive conformal inference, rolling recalibration | Handles non-stationarity |
| Assurance argument required | Combine learned UQ with an independent verified safety layer | Reduces dependence on the learned estimates' correctness |

---

### Tooling Landscape

| Tool / Library | Focus | Notes |
| --- | --- | --- |
| **Uncertainty Baselines / Torch-Uncertainty** | Ensembles, MC Dropout, evidential, calibration metrics | Reference implementations |
| **Laplace Redux (laplace-torch)** | Post-hoc Laplace approximations | Bayesian uncertainty on pretrained networks |
| **MAPIE** | Conformal prediction for scikit-learn-style models | Regression and classification |
| **TorchCP / crepes / puncc** | Conformal prediction toolkits | Various nonconformity scores |
| **netcal** | Calibration methods and metrics | Temperature scaling, histogram binning, ECE |
| **GPyTorch / GPflow** | Gaussian processes | Scalable GP inference |
| **Pyro / NumPyro / TensorFlow Probability** | Probabilistic programming and Bayesian models | Flexible modeling |
| **FilterPy / GTSAM / robot_localization (ROS)** | State estimation with covariance | Kalman, factor graph, sensor fusion |
| **CasADi / acados / do-mpc** | MPC frameworks | Support for stochastic and robust formulations |
| **UQ360** | Uncertainty quantification toolkit | Metrics, methods, and explanations |

APIs, supported versions, and available features change over time. [Unverified] Confirm function signatures and default behaviors against the documentation of the installed version.

---

### Common Pitfalls

- **Reporting only ECE.** A low aggregate ECE can coexist with poor calibration on rare classes, long range, or adverse conditions.
- **Calibrating and testing on the same data,** producing optimistic calibration estimates.
- **Assuming calibration transfers under shift.** Recalibrate or re-validate whenever the deployment domain, sensor, or preprocessing changes.
- **Uncertainty collapse in the pipeline,** where an intermediate module drops covariance or confidence information.
- **Confusing aleatoric and epistemic uncertainty,** for example collecting more data to reduce noise that is irreducible.
- **Overconfident filters:** underestimated process or measurement noise leads to covariances that are too small and a filter that ignores valid measurements or fails to gate outliers.
- **Assuming Gaussianity** for heavy-tailed or multimodal errors, which underestimates tail risk. Consider mixture models, quantile regression, or sampling-based methods.
- **Ignoring correlations** between errors across objects or time steps, which makes independence-based safety calculations optimistic.
- **Interpreting conformal guarantees as conditional.** Marginal coverage does not imply coverage for every input or subgroup.
- **Applying learned uncertainty in the safety argument without independent verification** of the uncertainty estimator itself.
- **Trivially wide intervals or large sets** that satisfy coverage but are useless operationally; always report sharpness and set size.
- **Ignoring latency and compute cost** of UQ methods on target hardware.
- **Treating uncertainty thresholds as fixed** rather than as parameters that need periodic revalidation and hazard-analysis justification.

---

### Conclusion

Uncertainty quantification converts an ML component from an opaque point-estimate generator into a source of statistically meaningful confidence information that perception, planning, control, and supervisory monitors can act on. Effective V&V practice separates aleatoric from epistemic sources, chooses a UQ method matched to compute and assurance needs, calibrates on disjoint data, validates calibration and coverage stratified across the operational design domain and under distribution shift, and verifies that uncertainty is propagated and consumed correctly by state estimators, chance-constrained planners, and runtime monitors. Because uncertainty estimators are themselves fallible ML components, they should be paired with independent safeguards such as verified safety filters, redundancy, and OOD monitoring within a defense-in-depth safety architecture.

**Related Topics**

- Out-of-distribution and novelty detection
- Conformal prediction: advanced variants (adaptive, weighted, conditional)
- Bayesian deep learning and approximate inference
- Probabilistic state estimation and sensor fusion consistency testing
- Chance-constrained and stochastic model predictive control
- Control barrier functions and runtime assurance (Simplex architectures)
- Belief-space planning and POMDPs
- Statistical model checking and rare-event simulation
- Sensitivity analysis and global uncertainty propagation
- Selective prediction and learning to defer
- Safety cases and assurance arguments for ML components
- Domain shift, drift monitoring, and periodic revalidation