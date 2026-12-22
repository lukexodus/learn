## Physics-Based and Data-Driven Prognostics


### Introduction and Scope

Prognostics is the branch of Prognostics and Health Management (PHM) that predicts how an asset's condition will evolve and when it will stop performing its required function. In a Cyber-Physical System (CPS), the physical asset (a bearing, gearbox, battery, cutting tool, or power module) is instrumented, networked, and mirrored by computational models. The prognostic engine consumes sensor data and produces a forecast of future health, usually expressed as a Remaining Useful Life (RUL) distribution.

Two refreshers on concepts used throughout:

- **Remaining Useful Life (RUL):** the time from the present until the asset reaches End of Life (EOL), defined as $\text{RUL}(t)=T-t$ where $T$ is the first time a degradation state $X(t)$ crosses a failure threshold $w$.
- **Health Indicator (HI):** a scalar or low-dimensional quantity derived from sensor data that tracks progression from healthy operation toward failure.

Approaches to producing the forecast are conventionally grouped by how much they rely on physical knowledge versus data:

| Approach | Knowledge source | Core mechanism |
| --- | --- | --- |
| Physics-based (model-based) | Governing laws of damage, wear, aging | Propagate a mechanistic model, with parameters identified from measurements |
| Data-driven | Historical sensor and failure data | Learn the mapping from signals to health or RUL statistically |
| Hybrid (fusion) | Both | Combine mechanistic structure with learned components |

**Key Points**

- Physics-based prognostics extrapolate well and need little failure data, but require a validated model structure and identifiable parameters.
- Data-driven prognostics need little physical knowledge, but require representative run-to-failure (RTF) histories and extrapolate poorly outside the training distribution.
- Hybrid methods trade off both weaknesses and are the natural fit for digital-twin-supported assets.
- In every approach, the result should be a probability distribution of RUL with explicit assumptions on failure threshold and future load, not a bare point value.
- The selection of approach is dictated by data availability, physical understanding, interpretability and certification requirements, and compute budget at the edge.

### Position in the CPS and Industry 4.0 Architecture

ISO 13374 and the MIMOSA OSA-CBM specification define a layered processing chain: data acquisition, data manipulation, state detection, health assessment, prognostics assessment, and advisory generation. Prognostics occupy the penultimate layer and feed maintenance decisions. ISO 13381-1 provides general guidance on prognostics, and IEEE 1856 gives a PHM framework for electronic systems.

```mermaid
flowchart LR
    S["Sensors and operating data"] --> E["Edge: features, HI, filters"]
    E --> PB["Physics-based branch: damage model plus parameter estimation"]
    E --> DD["Data-driven branch: statistical or ML model"]
    PB --> F["Fusion and uncertainty combination"]
    DD --> F
    F --> R["RUL distribution with assumptions"]
    R --> A["Advisory: maintenance, spares, load adaptation"]
    R --> T["Digital twin and dashboards"]
    A --> L["Outcome logging: failures, repairs, censoring"]
    L --> PB
    L --> DD
```

### Physics-Based Prognostics

#### Principle

A physics-based prognostic model encodes a damage evolution law $\dot{D}=g(D,\mathbf{u},\boldsymbol{\theta})$, where $D$ is a damage state (crack length, wear depth, capacity loss), $\mathbf{u}$ are loads and environment, and $\boldsymbol{\theta}$ are material or system parameters. Prognosis proceeds in three steps:

1. **Damage state estimation:** infer the current $D_t$ from measurements.
2. **Parameter identification:** estimate $\boldsymbol{\theta}$ from the observed degradation so far.
3. **Forward propagation:** integrate the law under the assumed future load until $D$ reaches the critical value $D_c$.

#### Common Damage Models

| Mechanism | Model | Notes |
| --- | --- | --- |
| Fatigue crack growth | Paris law: $\dfrac{da}{dN}=C(\Delta K)^m$ with $\Delta K=Y\Delta\sigma\sqrt{\pi a}$ | $C$ and $m$ are material-dependent and strongly correlated |
| Crack growth with threshold and instability | NASGRO-type equations | Add threshold $\Delta K_{th}$ and fracture toughness terms |
| Sliding wear | Archard: $V=\dfrac{kFs}{H}$ | Wear coefficient $k$ varies widely and is usually identified online |
| Thermal aging | Arrhenius: $L=A\exp\left(\dfrac{E_a}{k_BT}\right)$ | The "life halves per 10 K" rule is an approximation [Inference] |
| Cumulative fatigue | Miner: $D=\sum_i n_i/N_i$, failure at $D\ge1$ | Linear, ignores load-sequence effects |
| Rolling contact fatigue | Lundberg–Palmgren / ISO 281 life ($L_{10}$) | A population-level life model, not an individual-state model |
| Battery capacity fade | Empirical double exponential, e.g. $Q_k=a e^{bk}+c e^{dk}$ | Parameters tracked online; EOL at a fraction of nominal capacity |
| Power electronics solder fatigue | Coffin–Manson: $N_f=A(\Delta T)^{-n}$ | Cycles to failure versus thermal swing |
| Corrosion | Rate laws based on environment | Environment-specific; often empirical |

#### Closed-Form Remaining Life under the Paris Law

For constant geometry factor $Y$, stress range $\Delta\sigma$, and $m\neq2$, integrating from current crack length $a_t$ to critical length $a_c$ gives

$$N_{\text{rem}}=\frac{a_c^{\,1-m/2}-a_t^{\,1-m/2}}{C\left(1-\frac{m}{2}\right)\left(Y\Delta\sigma\sqrt{\pi}\right)^{m}}$$

Variable-amplitude loading requires cycle counting (for example rainflow) and cycle-by-cycle integration, and load-interaction effects such as retardation after overloads are not captured by the simple form.

#### Parameter Identification and State Updating

Physics-based prognostics are made individual by tuning parameters to each unit's observed degradation. Typical estimators are nonlinear least squares, maximum likelihood, and Bayesian filters (Extended Kalman Filter, Unscented Kalman Filter, particle filter) with parameters appended to the state vector:

$$\mathbf{x}_k=\begin{bmatrix}D_k\\ \boldsymbol{\theta}_k\end{bmatrix},\qquad D_k=g_d(D_{k-1},\boldsymbol{\theta}_{k-1},\mathbf{u}_k)+w_k,\quad \boldsymbol{\theta}_k=\boldsymbol{\theta}_{k-1}+\boldsymbol{\eta}_k,\quad z_k=h(D_k)+v_k$$

Artificial parameter evolution ($\boldsymbol{\eta}_k$) prevents parameter degeneracy in particle filters. Parameter observability should be checked, because several parameters may be inseparable from the available measurements (for example $C$ and $m$ from a short crack-growth record).

#### Correlated Parameter Sampling

In the Paris law, $\ln C$ and $m$ are strongly negatively correlated because they describe one fitted line. Sampling them independently yields unphysical combinations and inflated spread. A practical remedy is to parameterize by the growth rate at a reference stress-intensity range, $r_{ref}=C\,\Delta K_{ref}^{\,m}$, and sample $(m,r_{ref})$ instead of $(m,C)$.

**Example**

```python
import numpy as np
rng = np.random.default_rng(1)

def paris_remaining_cycles(a_t, a_c, C, m, dsigma, Y=1.12):
    """a in m, dsigma in MPa, C in (m/cycle)/(MPa*sqrt(m))^m. Valid for m != 2."""
    e = 1.0 - m / 2.0
    k = C * (Y * dsigma * np.sqrt(np.pi)) ** m
    return (a_c ** e - a_t ** e) / (k * e)

n = 20000
dK_ref = 10.0                                    # MPa*sqrt(m), pivot for (m, C) correlation
m = rng.normal(3.0, 0.1, n)
r_ref = rng.lognormal(np.log(6.9e-9), 0.3, n)    # growth rate at dK_ref (illustrative magnitude)
C = r_ref / dK_ref ** m
dsig = rng.normal(100.0, 5.0, n)                 # future load-scenario uncertainty

N = paris_remaining_cycles(a_t=0.002, a_c=0.020, C=C, m=m, dsigma=dsig)
print("Nominal:", paris_remaining_cycles(0.002, 0.020, 6.9e-12, 3.0, 100.0))
print("RUL cycles 5/50/95 %:", np.percentile(N, [5, 50, 95]).round(-3))
```

**Output**

For the nominal parameters ($m=3$, $C=6.9\times10^{-12}$, $\Delta\sigma=100$ MPa, crack growth from 2 mm to 20 mm) the remaining life is approximately $5.7\times10^{5}$ cycles. The Monte Carlo interval is wide and right-skewed because life depends on the load range raised to the power $m$. Parameter values are illustrative and must be replaced by material- and environment-specific data for any real assessment.

#### Particle-Filter Prognosis of a Physics Model

**Example**

```python
import numpy as np
rng = np.random.default_rng(5)

def paris_step(a, lnC, m, dsig, dN, Y=1.12):
    dK = Y * dsig * np.sqrt(np.pi * a)
    return a + np.exp(lnC) * dK ** m * dN

def pf_paris(a_obs, dsig, dN, a_c, n=4000, r_obs=2e-4, horizon=4000):
    """Joint state-parameter particle filter on crack length a and parameters (lnC, m)."""
    a = rng.normal(a_obs[0], r_obs, n)
    m = rng.normal(3.0, 0.15, n)
    lnC = np.log(6.9e-9 / 10.0 ** m) + rng.normal(0, 0.3, n)   # pivoted prior, see text
    w = np.full(n, 1.0 / n)
    for z in a_obs[1:]:
        a = paris_step(a, lnC, m, dsig, dN) + rng.normal(0, 5e-6, n)   # process noise
        lnC += rng.normal(0, 0.005, n)                                   # artificial evolution
        m += rng.normal(0, 0.002, n)
        w *= np.exp(-0.5 * ((z - a) / r_obs) ** 2) + 1e-300
        w /= w.sum()
        if 1.0 / np.sum(w ** 2) < n / 2:                                  # resample
            u = (rng.random() + np.arange(n)) / n
            idx = np.minimum(np.searchsorted(np.cumsum(w), u), n - 1)
            a, lnC, m = a[idx], lnC[idx], m[idx]
            w = np.full(n, 1.0 / n)
    # forward propagation to threshold under the assumed future load
    rul = np.full(n, horizon * dN)
    alive = a < a_c
    for k in range(1, horizon + 1):
        a = np.where(alive, paris_step(a, lnC, m, dsig, dN), a)
        hit = alive & (a >= a_c)
        rul[hit] = k * dN
        alive &= ~hit
        if not alive.any():
            break
    order = np.argsort(rul)
    cdf = np.cumsum(w[order])
    return {p: float(np.interp(p, cdf, rul[order])) for p in (0.05, 0.5, 0.95)}
```

Noise levels, step size $\Delta N$, and priors are tuning choices that should be validated on held-out units. The pivoted prior shown makes $\ln C$ and $m$ consistent with the reference-rate parameterization, and the results depend on how well the Paris structure matches the real growth mechanism.

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Needs little or no failure history | Requires a validated mechanism and geometry/material knowledge |
| Extrapolates to new loads and operating profiles | Model-form error is not captured by parameter tuning |
| Parameters carry physical meaning, supporting certification | Complex assets have many interacting failure modes |
| Natural coupling to digital twins and what-if analysis | Development effort per asset class is high |
| Uncertainty is traceable to physical sources | Damage often is not directly measurable, so state estimation is indirect |

### Data-Driven Prognostics

#### Principle

Data-driven prognostics learn the degradation behavior from historical data without an explicit damage law. Training data are run-to-failure (RTF) or run-to-censoring histories $\{(\mathbf{x}_{j,k},\ k=1,\dots,N_j)\}$ across units $j$. Three problem formulations dominate:

| Formulation | Output | Example methods |
| --- | --- | --- |
| Indirect (HI extrapolation) | Future HI trajectory, then threshold crossing | Wiener, Gamma, random-effects, Kalman, GPR, LSTM forecasters |
| Direct RUL regression | RUL at the end of the input window | CNN, LSTM, Transformer, gradient boosting |
| Survival and hazard modeling | Time-to-event distribution | Weibull, Cox, joint longitudinal-survival models, deep survival nets |

#### Statistical Degradation Models

**Wiener process with drift.** $X(t)=x_0+\mu t+\sigma B(t)$ has independent Gaussian increments. With distance to threshold $d=w-x_t>0$, the RUL follows an Inverse Gaussian law:

$$f(u)=\frac{d}{\sqrt{2\pi\sigma^2u^3}}\exp\left(-\frac{(d-\mu u)^2}{2\sigma^2u}\right),\qquad \mathbb{E}[\text{RUL}]=\frac{d}{\mu}$$

**Gamma process.** For strictly monotone damage, increments $\sim\text{Gamma}(\alpha\Delta t,\beta)$ (shape, rate), and $P(\text{RUL}\le u)=Q(\alpha u,\beta d)$ with $Q$ the regularized upper incomplete gamma function.

**Random-effects regression.** A unit-specific exponential-type signal such as $S(t)=\phi+\theta\exp(\beta t+\epsilon(t))$ with lognormal $\theta$ and Gaussian $\beta$ captures unit-to-unit variability. Taking logarithms gives a linear model whose population prior is updated per unit with closed-form conjugate posteriors.

**Weibull and Cox models.** When only lifetimes (with censoring) and covariates exist,

$$S(t)=\exp\left(-\left(\frac{t}{\eta}\right)^{\beta}\right),\qquad h(t\mid\mathbf{z})=h_0(t)\exp(\boldsymbol{\beta}^{\top}\mathbf{z})$$

and the conditional RUL for an asset of age $t$ is $S(t+u)/S(t)$.

#### Gaussian Process Regression for Trend Extrapolation

A Gaussian process (GP) places a prior over functions with kernel $k(t,t')$ and returns a predictive mean and variance at any future time:

$$\mu_*=\mathbf{k}_*^{\top}(K+\sigma_n^2I)^{-1}\mathbf{y},\qquad \sigma_*^2=k(t_*,t_*)-\mathbf{k}_*^{\top}(K+\sigma_n^2I)^{-1}\mathbf{k}_*$$

Kernels such as a linear plus RBF or a rational quadratic capture trend plus local variation. GP predictions revert to the prior mean away from data, so long-horizon extrapolation of a monotone trend requires an explicit mean function (for example a parametric exponential) [Inference].

#### Machine and Deep Learning for Direct RUL

| Architecture | Characteristics |
| --- | --- |
| Gradient boosting / random forest on engineered features | Strong tabular baselines, edge-friendly, quick inference |
| 1D-CNN / Temporal Convolutional Network | Local temporal patterns, parallelizable, efficient on gateways |
| LSTM / GRU | Sequence memory, widely used for RTF sequences |
| Transformer | Global attention over long windows, higher compute and data demand |
| Autoencoder + regressor | Learns a compact health representation, then maps it to RUL |
| Siamese / metric learning | Learns embeddings where distance reflects relative health |
| Deep survival models | Output a hazard or time-to-event distribution directly, handling censoring |

**Target design.** Early in life the true RUL is not observable, since a healthy machine looks the same 400 or 300 cycles before failure. A piecewise-linear target

$$y_k=\min\left(R_{max},\ N-k\right)$$

with a cap $R_{max}$ chosen where degradation becomes visible (values near 125 are common on turbofan benchmarks) prevents the model from fitting an unobservable quantity.

**Data handling rules.** Split by unit, never by random windows (adjacent windows are nearly identical). Compute normalization statistics on training units only. Normalize per operating regime when several exist. Evaluate on the last window of each test unit and across life fractions.

**Example**

```python
import numpy as np
import torch
import torch.nn as nn

def make_windows(df, feats, win=30, rul_cap=125):
    """df columns: unit, cycle, plus sensor features."""
    X, y = [], []
    for _, g in df.groupby("unit"):
        g = g.sort_values("cycle")
        F = g[feats].to_numpy(dtype=np.float32)
        rul = np.minimum((g["cycle"].max() - g["cycle"]).to_numpy(), rul_cap).astype(np.float32)
        for k in range(win - 1, len(g)):
            X.append(F[k - win + 1:k + 1])
            y.append(rul[k])
    return np.stack(X), np.array(y, dtype=np.float32)

QS = torch.tensor([0.05, 0.50, 0.95])

def pinball(pred, y, qs=QS):
    e = y.unsqueeze(1) - pred
    return torch.mean(torch.maximum(qs * e, (qs - 1.0) * e))

class QuantileLSTM(nn.Module):
    def __init__(self, n_feat, hidden=64, layers=2, p=0.2, n_q=3):
        super().__init__()
        self.rnn = nn.LSTM(n_feat, hidden, layers, batch_first=True, dropout=p)
        self.head = nn.Sequential(nn.Linear(hidden, 32), nn.ReLU(), nn.Linear(32, n_q))
    def forward(self, x):
        out, _ = self.rnn(x)
        return torch.sort(self.head(out[:, -1]), dim=1).values   # non-crossing quantiles

def train(model, X, y, epochs=30, lr=1e-3, bs=256):
    X = torch.tensor(X); y = torch.tensor(y)
    opt = torch.optim.Adam(model.parameters(), lr=lr)
    for _ in range(epochs):
        perm = torch.randperm(len(X))
        for i in range(0, len(X), bs):
            idx = perm[i:i + bs]
            opt.zero_grad()
            pinball(model(X[idx]), y[idx]).backward()
            opt.step()
    return model
```

#### Uncertainty Quantification in Data-Driven Models

- **Quantile regression** (pinball loss) outputs interval bounds directly.
- **Deep ensembles** and **Monte Carlo dropout** approximate predictive variance.
- **Heteroscedastic heads** (Gaussian or Weibull) are trained by negative log-likelihood.
- **Split conformal prediction** wraps any point predictor with intervals of approximately guaranteed coverage under exchangeability. Windows within a unit are strongly dependent, so calibration should use whole held-out units and coverage should be verified empirically.

#### Similarity-Based Prognostics

A library of historical HI trajectories $\{h_j\}$ is searched for segments resembling the recent window $\mathbf{q}$ of a new unit. For the best match in unit $j$ ending at $\tau_j$, the implied RUL is $N_j-\tau_j$, and the $k$ closest matches are combined:

$$\widehat{\text{RUL}}=\sum_{j\in\mathcal{K}}\omega_j(N_j-\tau_j),\qquad \omega_j\propto\exp\left(-\frac{d_j^2}{\lambda^2}\right)$$

This is simple and handles multiple degradation shapes, but depends on library coverage and unit-to-unit offsets, so the HI should be normalized to each unit's healthy baseline first.

#### Transfer Learning and Data Scarcity

The main industrial obstacle is the small number of failures per asset type. Typical remedies include pretraining on simulation or laboratory data and fine-tuning on field data, domain-adversarial training to align feature distributions across machines or sites, censored-data likelihoods, and population priors in Bayesian hierarchical models.

#### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Needs no explicit damage law | Needs representative RTF histories, which are scarce |
| Handles high-dimensional multivariate signals | Extrapolates poorly to unseen regimes or failure modes |
| Quick to build when data exist | Black-box behavior complicates validation and certification |
| Scales across large homogeneous fleets | Sensitive to concept drift after maintenance or retrofit |
| Supports edge-friendly inference after training | Learned labels bake in the failure definition |

### Hybrid Prognostics

Hybrid approaches combine mechanistic structure with learned components so that each compensates for the other's weakness.

| Hybrid pattern | Mechanism |
| --- | --- |
| Physics-informed parameter tracking | A filter identifies parameters of a physics model online, and the tracked parameter acts as the HI |
| Residual learning (physics + ML correction) | An ML model predicts the discrepancy between model output and measurement, correcting systematic bias |
| Data-driven state, physics propagation | ML estimates the current damage state from signals, and physics propagates it to EOL |
| Physics-informed neural networks (PINNs) | Add physics residuals or monotonicity/rate bounds to the loss |
| Simulation-augmented learning | A digital twin generates synthetic degradation for rare failure modes, pretraining ML models adapted later to field data |
| Ensemble or Bayesian model averaging | Weighted combination of physics and data-driven RUL distributions |
| Constrained learning | Predictions are restricted to satisfy irreversibility (wear never decreases) and bounded rates |

A physics-informed loss for a network $\hat{D}_\phi(t)$ predicting damage can be written

$$\mathcal{L}=\underbrace{\frac{1}{n}\sum_k\left(\hat{D}_\phi(t_k)-z_k\right)^2}_{\text{data fit}}+\lambda_p\underbrace{\frac{1}{n_c}\sum_c\left(\frac{d\hat{D}_\phi}{dt}\Big|_{t_c}-g\left(\hat{D}_\phi(t_c),\mathbf{u}_c,\boldsymbol{\theta}\right)\right)^2}_{\text{physics residual}}$$

where $t_c$ are collocation points and $\boldsymbol{\theta}$ may be learned jointly. The weight $\lambda_p$ balances fidelity to measurement against fidelity to the law, and tuning it is dataset-dependent.

**Example**

```python
import numpy as np
from sklearn.ensemble import GradientBoostingRegressor

def paris_cycles_to_failure(a, m, C, dsig, a_c=0.02, Y=1.12):
    e = 1.0 - m / 2.0
    k = C * (Y * dsig * np.sqrt(np.pi)) ** m
    return np.maximum((a_c ** e - a ** e) / (k * e), 0.0)

class ResidualHybrid:
    """RUL = physics_prediction + learned correction (trained on historical RUL residuals)."""
    def __init__(self):
        self.gbr = GradientBoostingRegressor(n_estimators=300, max_depth=3,
                                             learning_rate=0.05, subsample=0.8)
    def fit(self, phys_rul, feats, true_rul):
        resid = np.asarray(true_rul) - np.asarray(phys_rul)
        self.gbr.fit(np.column_stack([phys_rul, feats]), resid)
        return self
    def predict(self, phys_rul, feats):
        corr = self.gbr.predict(np.column_stack([phys_rul, feats]))
        return np.asarray(phys_rul) + corr

# Training units must be disjoint from evaluation units, and the correction must be
# validated across load regimes to confirm it generalizes beyond the training range.
```

### Choosing an Approach

```mermaid
flowchart TD
    A["Start: define EOL, failure mode, load scenario"] --> B{"Validated damage model and identifiable parameters?"}
    B -- Yes --> C{"Residual model error significant?"}
    C -- No --> D["Physics-based with online filtering"]
    C -- Yes --> E["Hybrid: physics plus learned correction"]
    B -- No --> F{"Run-to-failure histories available?"}
    F -- "Many units" --> G{"High-dimensional multivariate input?"}
    G -- Yes --> H["Deep sequence model with uncertainty quantification"]
    G -- No --> I["Stochastic process or random-effects model on HI"]
    F -- "Few units" --> J["Similarity-based, Bayesian with informative priors, or simulation-pretrained model"]
    F -- "Only lifetimes" --> K["Survival models: Weibull or Cox"]
```

| Criterion | Physics-based | Data-driven | Hybrid |
| --- | --- | --- | --- |
| Failure data needed | Low | High | Medium |
| Physical knowledge needed | High | Low | Medium |
| Interpretability | High | Low to medium | Medium |
| Extrapolation to new loads | Good | Poor | Better than pure ML |
| Handling of unmodeled effects | Poor | Good (within training range) | Good |
| Development effort | High per asset class | Moderate, data pipeline heavy | Highest |
| Edge deployment cost | Low to medium | Medium (model size) | Medium |
| Certification and audit | Easier | Harder | Intermediate |

Typical matches by asset (patterns, not rules):

| Asset | Common practice |
| --- | --- |
| Structures, airframe components | Physics-based crack growth with filter updating |
| Rolling bearings | HI-based stochastic models or deep learning from vibration, with defect-growth physics in hybrids |
| Li-ion batteries | Hybrid: equivalent-circuit or empirical fade model plus filter, with ML on early-cycle features |
| Cutting tools | Data-driven from force, acoustic, and power signals, with wear-law priors |
| Power electronics (IGBT) | Physics-of-failure thermal fatigue models plus parameter tracking (on-state voltage, thermal resistance) |
| Turbofan engines (simulated benchmark) | Deep learning and similarity-based methods on multi-sensor data |
| Pumps and motors | HI plus Wiener or Gamma process, with survival fallback |

### Prognostic Performance Evaluation

Let $d_i=\widehat{\text{RUL}}_i-\text{RUL}^{*}_i$, where positive $d_i$ is a late, optimistic prediction.

$$\text{RMSE}=\sqrt{\frac{1}{n}\sum_i d_i^2},\qquad s=\sum_i\begin{cases}e^{-d_i/13}-1,& d_i<0\\ e^{d_i/10}-1,& d_i\ge0\end{cases}$$

The second expression is the asymmetric score from the 2008 PHM data challenge, which penalizes late predictions more. Prognostic-specific metrics (Saxena and colleagues) include:

| Metric | Meaning |
| --- | --- |
| Prognostic Horizon (PH) | How early predictions remain within a $\pm\alpha$ band of true RUL |
| $\alpha$–$\lambda$ accuracy | Whether predictions at life fraction $\lambda$ lie within $\pm\alpha$ of true RUL |
| Relative Accuracy (RA) | Normalized error at specific time points |
| Convergence | How quickly error shrinks as data accumulate |

For probabilistic forecasts, add interval coverage, sharpness, Probability Integral Transform (PIT) histograms, and the Continuous Ranked Probability Score (CRPS). Physics-based and data-driven methods often differ in how their errors evolve: physics-based predictions may start biased but converge smoothly, while learned predictions may be accurate near the training distribution and fail abruptly outside it [Inference]. Evaluation should therefore include out-of-regime tests, not only random held-out units.

### Uncertainty Handling Across Approaches

| Uncertainty source | Physics-based treatment | Data-driven treatment |
| --- | --- | --- |
| Measurement noise | Observation model in filter | Smoothing, noise-robust features, heteroscedastic loss |
| Parameter uncertainty | Posterior over $\boldsymbol{\theta}$ | Ensembles, Bayesian networks, bootstrap |
| Model-form error | Discrepancy terms, model ensembles | Epistemic uncertainty via ensembles |
| Unit-to-unit variability | Parameter distributions per population | Random effects, hierarchical models |
| Future load and environment | Scenario-based propagation | Scenario-conditioned inputs or forecasts |
| Threshold definition | Probabilistic threshold | Label definition and threshold sensitivity analysis |

Prediction should always be conditioned on a stated future load profile, because degradation rate usually depends on stress, and "what-if" RUL under alternative profiles is a major benefit of mechanistic and hybrid models.

### Deployment in Industry 4.0 Systems

| Tier | Prognostic functions |
| --- | --- |
| Edge (gateway or PLC-adjacent IPC) | High-rate acquisition, feature and HI computation, lightweight filters, quantized inference |
| Fog (plant server) | Per-asset prognostics, twin synchronization, model serving |
| Cloud | Fleet-level training, population priors, hyperparameter search, model registry, simulation-based data generation |
| Enterprise (MES, ERP, CMMS) | Work-order generation, spare-parts planning, scheduling |

Interoperability: publish RUL quantiles, assumptions, and model version through OPC UA variables, MQTT topics with a stable schema, or an Asset Administration Shell submodel.

```json
{
  "assetId": "gearbox-042",
  "timestamp": "2026-10-24T08:15:00Z",
  "prognostics": {
    "method": "hybrid-physics-residual",
    "rul": {"p05": 3.1e5, "p50": 5.4e5, "p95": 8.8e5, "unit": "cycles"},
    "assumptions": {"threshold": "crack_length>=20mm", "loadScenario": "duty-profile-B"}
  },
  "modelVersion": "paris-pf-1.4.0",
  "quality": "GOOD"
}
```

| Concern | Practice |
| --- | --- |
| Maintenance resets | Detect interventions from CMMS records. Treat full renewal as a new life and partial repair as a state update |
| Concept drift | Monitor input and HI distributions, re-baseline after retrofit, trigger retraining |
| Twin synchronization | Re-identify parameters periodically and on detected model-measurement divergence |
| Security and integrity | Authenticated, encrypted transport; signed model artifacts; tamper-evident logging |
| Governance | Version models, thresholds, and assumptions, and keep audit trails for maintenance decisions |
| Safety-critical use | Certification regimes (for example in aerospace) generally favor transparent models with bounded uncertainty. Requirements vary by domain and regulator |
| Closed-loop learning | Log failures, replacements, and removals to refine priors and parameters |

### End-to-End Workflow Example

**Example**

Scenario: a gearbox fleet where tooth-root cracking is the dominant failure mode, with a handful of historical failures and a validated crack-growth model.

1. **Define EOL:** critical crack length $a_c$ from fracture mechanics and a safety margin, with threshold uncertainty.
2. **Estimate the current state:** a data-driven regressor maps vibration residual features to crack length, calibrated on teardown inspections.
3. **Identify parameters:** a particle filter updates $(\ln C,m)$ from the crack-length estimates, using the pivoted parameterization to respect their correlation.
4. **Propagate:** simulate forward under each candidate duty profile to obtain RUL distributions per scenario.
5. **Correct bias:** a gradient-boosted residual model, trained on historical units, corrects systematic physics error, validated on units not used for training.
6. **Cross-check:** compare with a Wiener-process RUL computed on the vibration HI, and flag disagreement beyond the stated intervals.
7. **Decide:** choose the intervention time as the quantile $F^{-1}\left(\frac{c_e}{c_e+c_l}\right)$ of the RUL distribution, where $c_e$ is the cost of unused life and $c_l$ the cost of late intervention, and compare with the parts and crew lead time.
8. **Publish and learn:** send quantiles and assumptions to the CMMS and twin, and after teardown update the models and check calibration.

**Output**

A dashboard with the estimated crack length against $a_c$, a fan chart of RUL quantiles per load scenario narrowing over time, and an advisory such as "reduce torque to scenario B and schedule replacement within the next planned stop" when the decision quantile falls below the lead time.

### Common Pitfalls and Best Practices

- **Undefined EOL:** state threshold, failure mode, and load scenario explicitly.
- **Model-form blindness:** parameter tuning cannot repair a wrong damage law, so test residual structure for systematic patterns.
- **Unidentifiable parameters:** verify observability, use informative priors, or reparameterize.
- **Data leakage:** split by unit, and calibrate conformal or ensemble intervals on whole held-out units.
- **Extrapolation overreach:** do not apply a learned model outside the regimes represented in training without checks such as novelty detection.
- **Ignoring censoring:** discarding units that did not fail biases lifetimes downward.
- **Overconfident intervals:** include parameter, model-form, and load uncertainty, and verify coverage.
- **Threshold misuse:** alarm limits derived from healthy statistics are not EOL thresholds.
- **Optimizing the wrong metric:** minimize expected maintenance cost, not only RMSE, since late errors usually cost more.
- **Stale models:** maintenance, retrofits, and new regimes change degradation behavior, so monitor and retrain.
- **Opaque alerts:** retain physically interpretable indicators so engineers can verify a prediction.

Statements about typical behavior, parameter magnitudes, and recommended settings are general patterns. Actual behavior varies with asset design, sensing, operating regime, and data quality, and every model should be validated on the target asset class.

**Conclusion**

Physics-based prognostics supply mechanistic structure, extrapolation to new conditions, and interpretability, at the price of model development and identifiability effort. Data-driven prognostics supply flexibility and scalability across fleets, at the price of data demands and weaker extrapolation. Hybrid designs, increasingly implemented through digital twins, combine the two and are often the pragmatic choice in Industry 4.0 settings. Whichever route is taken, credible prognostics require an explicit EOL definition, calibrated uncertainty, evaluation that covers accuracy and timeliness, and integration with cost-aware maintenance decisions.

**Related Topics**

- Health indicator construction, selection, and fusion
- Remaining Useful Life estimation and prognostic metrics
- Particle filtering and sequential Monte Carlo for joint state-parameter estimation
- Bayesian hierarchical models and fleet-level learning
- Physics-informed neural networks and neural ordinary differential equations
- Digital twin synchronization and model updating
- Physics-of-failure for electronics and reliability prediction handbooks
- Fracture mechanics, fatigue analysis, and rainflow cycle counting
- Transfer learning, domain adaptation, and simulation-to-real methods for PHM
- Conformal prediction and uncertainty calibration for time series
- Survival analysis and deep survival models
- Maintenance optimization: condition-based and predictive policies, cost models
- Standards: ISO 13374, ISO 13381-1, ISO 17359, IEEE 1856
- OPC UA information models and Asset Administration Shell for prognostic data exchange