## Uncertainty Quantification in Deep Learning


### Overview and Motivation

Standard deep neural networks produce point predictions (a class label, a scalar, a bounding box) with no principled indication of how trustworthy each prediction is. In Cyber-Physical Systems (CPS) and Industry 4.0 settings, predictions drive physical actions such as stopping a line, scheduling maintenance, rejecting a part, or moving a robot arm, so a confidently wrong prediction can be costly or unsafe.

**Uncertainty Quantification (UQ)** equips a model with the ability to answer "how sure am I?" in a form that is:

- **Calibrated**: stated confidence matches observed frequency of correctness.
- **Decomposable**: separable into noise-driven and knowledge-driven components.
- **Actionable**: usable for decisions such as deferral to a human, fallback to a safe controller, or active data collection.

**Key Points**

- Deep networks are frequently overconfident, especially under distribution shift. Softmax probabilities are not reliable measures of confidence by default.
- UQ is a system-level capability: model-level estimates must be calibrated, monitored, and wired into decision logic.
- No single method dominates. The choice depends on latency budget, data regime, required guarantees, and whether epistemic uncertainty must be separated from aleatoric uncertainty.
- Statistical guarantees (for example, conformal prediction) and expressive uncertainty (for example, ensembles) are complementary and are often combined.

### Taxonomy of Uncertainty

| Type | Source | Reducible with more data? | Typical industrial example |
| --- | --- | --- | --- |
| **Aleatoric** (data uncertainty) | Inherent stochasticity: sensor noise, process variability, label ambiguity | No | Vibration sensor noise; natural variation of part dimensions |
| **Epistemic** (model uncertainty) | Limited data, ambiguous parameters, insufficient model capacity | Yes | A failure mode never seen during training; a new machine variant |
| **Distributional** (shift/OOD) | Inputs differ from the training distribution | Partly (by collecting representative data) | New material batch, sensor replacement, seasonal drift |
| **Model misspecification** | The model class cannot represent the true process | Partly (by changing the model) | Linear surrogate for a strongly nonlinear plant |

Aleatoric uncertainty is subdivided into **homoscedastic** (constant noise across inputs) and **heteroscedastic** (noise depends on the input, for example noise growing with operating speed). In practice the boundary between aleatoric and epistemic is model-dependent: noise from an unmeasured variable looks aleatoric to one model and could become epistemic if that variable were added as a feature.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 340" role="img" font-family="sans-serif" font-size="12">
<text x="320" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Epistemic vs Aleatoric Uncertainty (svg_diagram)</text>
<line x1="50" y1="290" x2="610" y2="290" stroke="currentColor" stroke-width="1.5" />
<line x1="50" y1="40" x2="50" y2="290" stroke="currentColor" stroke-width="1.5" />
<text x="330" y="313" text-anchor="middle" fill="currentColor">Input (for example, operating load)</text>
<text x="16" y="165" text-anchor="middle" fill="currentColor" transform="rotate(-90 16 165)">Output (for example, health index)</text>
<polygon points="60,153 100,123 140,103 180,101 220,111 260,131 300,151 340,168 380,171 420,166 460,150 500,128 540,103 580,76 580,224 540,227 500,232 460,234 420,230 380,219 340,202 300,185 260,165 220,145 180,135 140,137 100,157 60,187" fill="#f59e0b" fill-opacity="0.30" stroke="none" />
<polygon points="60,153 100,123 140,103 180,101 220,111 260,131 300,151 340,168 380,178 420,181 460,175 500,163 540,148 580,133 580,167 540,182 500,197 460,209 420,215 380,212 340,202 300,185 260,165 220,145 180,135 140,137 100,157 60,187" fill="#3b82f6" fill-opacity="0.35" stroke="none" />
<polyline points="60,170 100,140 140,120 180,118 220,128 260,148 300,168 340,185 380,195 420,198 460,192 500,180 540,165 580,150" fill="none" stroke="#1d4ed8" stroke-width="2.5" />
<g fill="currentColor">
<circle cx="70" cy="165" r="3" /><circle cx="90" cy="150" r="3" /><circle cx="110" cy="128" r="3" /><circle cx="130" cy="125" r="3" /><circle cx="150" cy="112" r="3" /><circle cx="170" cy="126" r="3" /><circle cx="190" cy="112" r="3" /><circle cx="210" cy="135" r="3" /><circle cx="230" cy="125" r="3" /><circle cx="250" cy="152" r="3" /><circle cx="270" cy="142" r="3" /><circle cx="290" cy="175" r="3" /><circle cx="310" cy="160" r="3" /><circle cx="330" cy="190" r="3" /><circle cx="345" cy="178" r="3" />
</g>
<line x1="360" y1="40" x2="360" y2="290" stroke="currentColor" stroke-width="1" stroke-dasharray="5 4" />
<text x="205" y="58" text-anchor="middle" fill="currentColor">Training-data region</text>
<text x="485" y="58" text-anchor="middle" fill="currentColor">Out-of-distribution region</text>
<rect x="70" y="326" width="12" height="8" fill="#3b82f6" fill-opacity="0.5" />
<text x="88" y="334" fill="currentColor">Aleatoric band (noise)</text>
<rect x="250" y="326" width="12" height="8" fill="#f59e0b" fill-opacity="0.5" />
<text x="268" y="334" fill="currentColor">Epistemic widening (lack of knowledge)</text>
<line x1="480" y1="330" x2="504" y2="330" stroke="#1d4ed8" stroke-width="2.5" />
<text x="510" y="334" fill="currentColor">Predicted mean</text>
</svg>

The diagram is stylized. Aleatoric uncertainty stays roughly constant because it reflects measurement noise. Epistemic uncertainty is small where training data is dense and grows where the model has no evidence.

### Probabilistic Foundations

**Bayesian predictive distribution.** Given training data $\mathcal{D}$ and network parameters $\theta$, the predictive distribution marginalizes over the posterior:

$$p(y^*\mid x^*,\mathcal{D})=\int p(y^*\mid x^*,\theta)\,p(\theta\mid\mathcal{D})\,d\theta$$

The integral is intractable for deep networks, so every Bayesian-flavored method (MC Dropout, ensembles, variational inference, Laplace, SWAG) approximates it with a finite sum over $T$ parameter samples $\theta_t$:

$$p(y^*\mid x^*,\mathcal{D})\approx\frac{1}{T}\sum_{t=1}^{T}p(y^*\mid x^*,\theta_t)$$

**Regression decomposition (law of total variance).** If each sampled model outputs a mean $\mu_{\theta}(x)$ and a variance $\sigma^2_{\theta}(x)$:

$$\mathrm{Var}[y^*]=\underbrace{\mathbb{E}_{\theta}\left[\sigma^2_{\theta}(x^*)\right]}_{\text{aleatoric}}+\underbrace{\mathrm{Var}_{\theta}\left[\mu_{\theta}(x^*)\right]}_{\text{epistemic}}$$

**Classification decomposition (information-theoretic).** With $\bar{p}=\frac{1}{T}\sum_t p_t$ as the mean predictive probability vector:

$$\underbrace{\mathcal{H}[\bar{p}]}_{\text{total}}=\underbrace{\frac{1}{T}\sum_{t=1}^{T}\mathcal{H}[p_t]}_{\text{aleatoric (expected entropy)}}+\underbrace{\mathcal{H}[\bar{p}]-\frac{1}{T}\sum_{t=1}^{T}\mathcal{H}[p_t]}_{\text{epistemic (mutual information)}}$$

The mutual information term is also known as the BALD score. It is high when individual samples are each confident but disagree with each other.

**Heteroscedastic Gaussian negative log-likelihood (NLL).** Training a network to output $\mu(x)$ and $\log\sigma^2(x)$ minimizes:

$$\mathcal{L}=\frac{1}{N}\sum_{i=1}^{N}\left[\frac{(y_i-\mu(x_i))^2}{2\sigma^2(x_i)}+\frac{1}{2}\log\sigma^2(x_i)\right]$$

Predicting $\log\sigma^2$ rather than $\sigma^2$ keeps the variance positive and numerically stable.

### Method Landscape

| Method | Captures | Training cost | Inference cost | Strengths | Limitations |
| --- | --- | --- | --- | --- | --- |
| Heteroscedastic head | Aleatoric | 1x | 1 pass | Simple, single pass | No epistemic; can be miscalibrated |
| Mixture Density Network | Aleatoric (multimodal) | 1x | 1 pass | Multimodal outputs | Mode collapse, instability |
| Quantile regression | Aleatoric (intervals) | 1x | 1 pass | Distribution-free intervals | Quantile crossing; no epistemic |
| MC Dropout | Epistemic (approximate) | 1x | $T$ passes | Easy retrofit | Quality depends on dropout rate and placement |
| Deep Ensembles | Epistemic + aleatoric | $M\times$ | $M$ passes | Strong empirical baseline | Memory and compute scale with $M$ |
| Variational BNN (Bayes by Backprop) | Epistemic | ~2x | $T$ passes | Principled | Hard to tune; underfitting risk |
| Laplace approximation | Epistemic | 1x + post-hoc | 1 to $T$ passes | Post-hoc on a trained model | Approximations (last-layer, KFAC) |
| SWAG | Epistemic | ~1x + extra epochs | $T$ passes | Cheap posterior from SGD trajectory | Gaussian assumption |
| SNGP / DUQ | Distance-aware epistemic | ~1x | 1 pass | Single pass, OOD-aware | Architectural constraints |
| Evidential DL | Both (parametric) | 1x | 1 pass | Single pass | Published analyses question the reliability of its epistemic estimates |
| Conformal prediction | Coverage guarantee | Post-hoc | 1 pass | Finite-sample marginal guarantee | Marginal, not conditional; needs exchangeability |

### Modeling Aleatoric Uncertainty

#### Heteroscedastic Regression

**Example**

```python
import torch
import torch.nn as nn

class HeteroscedasticMLP(nn.Module):
    def __init__(self, in_dim, hidden=128, p_drop=0.1):
        super().__init__()
        self.body = nn.Sequential(
            nn.Linear(in_dim, hidden), nn.ReLU(), nn.Dropout(p_drop),
            nn.Linear(hidden, hidden), nn.ReLU(), nn.Dropout(p_drop),
        )
        self.mu = nn.Linear(hidden, 1)
        self.log_var = nn.Linear(hidden, 1)

    def forward(self, x):
        h = self.body(x)
        return self.mu(h), self.log_var(h)

def gaussian_nll(mu, log_var, y):
    return (0.5 * torch.exp(-log_var) * (y - mu) ** 2 + 0.5 * log_var).mean()

def train(model, loader, epochs=50, lr=1e-3):
    opt = torch.optim.Adam(model.parameters(), lr=lr)
    for _ in range(epochs):
        model.train()
        for x, y in loader:
            opt.zero_grad()
            mu, log_var = model(x)
            loss = gaussian_nll(mu, log_var, y)
            loss.backward()
            opt.step()
```

Practical notes:

- Clamp `log_var` (for example, to $[-10,10]$) to avoid numerical blow-up.
- Joint NLL training can let the network explain errors with large variance. Variants such as $\beta$-NLL, which reweights per-sample losses by a power of the variance, and warm-up with MSE before NLL are common mitigations.
- Standardize targets so the variance head operates at a sensible scale.

#### Mixture Density Networks and Quantile Regression

- **Mixture Density Networks** output mixture weights, means, and variances, which is useful when the same operating condition can lead to multiple outcomes (for example, bimodal wear outcomes).
- **Quantile regression** trains with the pinball loss for quantile level $\tau$:

$$\rho_\tau(y,\hat{q})=\max\left(\tau(y-\hat{q}),(\tau-1)(y-\hat{q})\right)$$

Predicting the quantiles $\tau=\alpha/2$ and $\tau=1-\alpha/2$ gives a prediction interval without assuming Gaussian noise.

### Modeling Epistemic Uncertainty

#### Monte Carlo Dropout

Dropout is kept active at inference, and $T$ stochastic forward passes are aggregated. Under a particular variational interpretation (Gal and Ghahramani), this approximates Bayesian inference. The approximation quality depends on architecture and dropout configuration.

**Example**

```python
@torch.no_grad()
def mc_dropout_predict(model, x, T=50):
    model.eval()
    for m in model.modules():          # re-enable only dropout layers
        if isinstance(m, nn.Dropout):
            m.train()
    mus, vars_ = [], []
    for _ in range(T):
        mu, log_var = model(x)
        mus.append(mu)
        vars_.append(log_var.exp())
    mus, vars_ = torch.stack(mus), torch.stack(vars_)
    mean = mus.mean(0)
    aleatoric = vars_.mean(0)                    # E[sigma^2]
    epistemic = mus.var(0, unbiased=False)       # Var[mu]
    return mean, aleatoric, epistemic
```

Re-enable only `nn.Dropout` modules. Calling `model.train()` globally would also change BatchNorm behavior (running statistics would be updated, and batch statistics used instead of running ones).

#### Deep Ensembles

Train $M$ independently initialized networks, typically with different random seeds and data shuffling, optionally with bootstrapping or adversarial training. Combine them as a uniformly weighted mixture. Deep ensembles are widely reported to be a strong baseline for both accuracy and uncertainty quality.

**Example**

```python
@torch.no_grad()
def ensemble_predict(models, x):
    mus, vars_ = [], []
    for m in models:
        m.eval()
        mu, log_var = m(x)
        mus.append(mu)
        vars_.append(log_var.exp())
    mus, vars_ = torch.stack(mus), torch.stack(vars_)
    mean = mus.mean(0)
    aleatoric = vars_.mean(0)
    epistemic = mus.var(0, unbiased=False)
    total_std = (aleatoric + epistemic).sqrt()
    return mean, aleatoric, epistemic, total_std

# Training M members with different seeds
models = []
for seed in range(5):
    torch.manual_seed(seed)
    m = HeteroscedasticMLP(in_dim=16)
    train(m, train_loader)
    models.append(m)
```

Mitigations when $M$ is too costly for edge devices:

- Ensemble members that share a frozen backbone and differ only in their last layers (a "multi-head" or "last-layer ensemble").
- Ensemble distillation into a single student that predicts mean and variance.
- Fewer members. Small ensembles (for example, 3 to 5) are commonly used, but the best size is problem-dependent.

#### Variational Bayesian Neural Networks

Bayes by Backprop learns a factorized Gaussian posterior $q_\phi(\theta)=\mathcal{N}(\mu_\phi,\mathrm{diag}(\sigma_\phi^2))$ by maximizing the evidence lower bound (ELBO):

$$\mathcal{L}_{\text{ELBO}}(\phi)=\mathbb{E}_{q_\phi(\theta)}\left[\log p(\mathcal{D}\mid\theta)\right]-\mathrm{KL}\left(q_\phi(\theta)\,\|\,p(\theta)\right)$$

Weights are sampled with the reparameterization trick $\theta=\mu_\phi+\sigma_\phi\odot\epsilon$, $\epsilon\sim\mathcal{N}(0,I)$. Libraries such as Pyro, TensorFlow Probability, and Bayesian-Torch provide layers for this. Variational BNNs may underfit at scale, and [Inference] mean-field approximations often yield underestimated epistemic uncertainty compared to ensembles.

#### Laplace Approximation and SWAG

- **Laplace approximation** fits a Gaussian around the trained maximum a posteriori (MAP) weights $\theta^*$ with covariance given by the inverse Hessian (or an approximation such as the generalized Gauss-Newton (GGN), Kronecker-factored (KFAC), diagonal, or last-layer-only). It is post-hoc, so existing trained models can be retrofitted.
- **SWAG** (Stochastic Weight Averaging-Gaussian) fits a Gaussian to the SGD iterate trajectory near the end of training.

**Example** (using the `laplace-torch` library; API details may vary by version, so verify against the installed release)

```python
from laplace import Laplace

la = Laplace(model, "regression",
             subset_of_weights="last_layer",
             hessian_structure="kron")
la.fit(train_loader)
la.optimize_prior_precision(method="marglik")
f_mu, f_var = la(x_test)       # predictive mean and functional variance
```

#### Single-Pass Distance-Aware Methods

For latency-critical CPS loops, single-forward-pass methods are attractive:

- **SNGP** (Spectral-normalized Neural Gaussian Process): spectral normalization of hidden layers preserves input-distance information, and a Gaussian-process output layer provides distance-aware uncertainty.
- **DUQ** (Deterministic Uncertainty Quantification): uses radial basis function (RBF) kernels around class centroids; uncertainty is the distance to the nearest centroid.
- **Feature-space density methods** (for example, fitting Gaussian mixtures on penultimate-layer features, as in Deep Deterministic Uncertainty) estimate epistemic uncertainty from feature density.

#### Evidential Deep Learning

Instead of predicting a point estimate, the network predicts parameters of a higher-order distribution.

- **Regression** (Amini et al.): outputs $(\gamma,\nu,\alpha,\beta)$ of a Normal-Inverse-Gamma distribution, with:

$$\text{prediction}=\gamma,\quad \text{aleatoric}=\frac{\beta}{\alpha-1},\quad \text{epistemic}=\frac{\beta}{\nu(\alpha-1)}$$

- **Classification** (Sensoy et al.): outputs Dirichlet concentration parameters $\boldsymbol{\alpha}$ with total strength $S=\sum_k\alpha_k$. Uncertainty mass is $u=K/S$ for $K$ classes.

Evidential methods are single-pass and cheap, but several published analyses argue that their epistemic estimates can be unreliable or can reflect regularizer design rather than true model uncertainty. Validate them empirically on OOD data before relying on them.

### Uncertainty for Classification

Softmax outputs are not reliable uncertainty measures: a network can produce near-1.0 confidence for inputs far from the training data, because ReLU networks can extrapolate with ever-growing logits.

**Example**

```python
@torch.no_grad()
def classification_uncertainty(prob_samples):
    """prob_samples: tensor of shape (T, N, K) of softmax outputs."""
    eps = 1e-12
    mean_p = prob_samples.mean(0)                                   # (N, K)
    total = -(mean_p * (mean_p + eps).log()).sum(-1)                # H[E p]
    aleatoric = -(prob_samples * (prob_samples + eps).log()).sum(-1).mean(0)  # E[H p]
    epistemic = total - aleatoric                                   # mutual information
    return mean_p, total, aleatoric, epistemic
```

Interpretation guide:

- Low total, low epistemic: confident and consistent.
- High aleatoric, low epistemic: the models agree the input is intrinsically ambiguous (for example, a borderline defect).
- Low aleatoric, high epistemic: the models are individually confident but disagree, a classic signature of novelty or OOD input.

### Calibration

A classifier is **calibrated** if, among predictions made with confidence $p$, a fraction $p$ are correct:

$$\mathbb{P}(\hat{Y}=Y\mid\hat{P}=p)=p$$

**Expected Calibration Error (ECE)** partitions predictions into $B$ confidence bins:

$$\mathrm{ECE}=\sum_{b=1}^{B}\frac{|\mathcal{B}_b|}{n}\left|\mathrm{acc}(\mathcal{B}_b)-\mathrm{conf}(\mathcal{B}_b)\right|$$

**Example**

```python
def expected_calibration_error(probs, labels, n_bins=15):
    conf, pred = probs.max(dim=1)
    correct = pred.eq(labels).float()
    edges = torch.linspace(0, 1, n_bins + 1)
    ece = torch.zeros(1)
    for lo, hi in zip(edges[:-1], edges[1:]):
        mask = (conf > lo) & (conf <= hi)
        if mask.any():
            gap = (correct[mask].mean() - conf[mask].mean()).abs()
            ece += mask.float().mean() * gap
    return ece.item()

class TemperatureScaler(nn.Module):
    def __init__(self):
        super().__init__()
        self.log_T = nn.Parameter(torch.zeros(1))
    def forward(self, logits):
        return logits / self.log_T.exp()

def fit_temperature(val_logits, val_labels):
    scaler = TemperatureScaler()
    opt = torch.optim.LBFGS([scaler.log_T], lr=0.1, max_iter=100)
    ce = nn.CrossEntropyLoss()
    def closure():
        opt.zero_grad()
        loss = ce(scaler(val_logits), val_labels)
        loss.backward()
        return loss
    opt.step(closure)
    return scaler.log_T.exp().item()
```

Calibration facts and cautions:

- **Temperature scaling** divides logits by a single scalar $T>0$ fitted on held-out validation data. It does not change the argmax, so accuracy is unchanged.
- ECE is sensitive to binning and ignores per-class and sharpness effects. Complement it with NLL, the Brier score, and reliability diagrams.
- Calibration on in-distribution validation data typically degrades under distribution shift. Recalibrate or monitor continuously in production.
- For regression, check calibration through interval coverage: a nominal 90% interval should contain the truth roughly 90% of the time.

### Conformal Prediction

Conformal prediction wraps any trained model and produces prediction sets or intervals with a finite-sample **marginal coverage** guarantee, assuming calibration and test data are exchangeable:

$$\mathbb{P}\left(Y_{n+1}\in\mathcal{C}(X_{n+1})\right)\ge1-\alpha$$

**Split conformal regression**

1. Fit the model on a training set.
2. On a disjoint calibration set of size $n$, compute scores $s_i=|y_i-\hat{y}_i|$.
3. Take $\hat{q}$ as the $\lceil(n+1)(1-\alpha)\rceil/n$ empirical quantile of the scores.
4. Output $[\hat{y}-\hat{q},\hat{y}+\hat{q}]$.

**Example**

```python
import numpy as np

def split_conformal_interval(y_cal, pred_cal, pred_test, alpha=0.1):
    scores = np.abs(y_cal - pred_cal)
    n = len(scores)
    k = int(np.ceil((n + 1) * (1 - alpha)))
    q = np.inf if k > n else np.sort(scores)[k - 1]
    return pred_test - q, pred_test + q

def normalized_conformal_interval(y_cal, mu_cal, sigma_cal, mu_test, sigma_test, alpha=0.1):
    """Uses a model's predicted sigma so interval width adapts to the input."""
    scores = np.abs(y_cal - mu_cal) / sigma_cal
    n = len(scores)
    k = int(np.ceil((n + 1) * (1 - alpha)))
    q = np.inf if k > n else np.sort(scores)[k - 1]
    return mu_test - q * sigma_test, mu_test + q * sigma_test

def cqr_interval(y_cal, qlo_cal, qhi_cal, qlo_test, qhi_test, alpha=0.1):
    """Conformalized Quantile Regression (Romano et al.)."""
    scores = np.maximum(qlo_cal - y_cal, y_cal - qhi_cal)
    n = len(scores)
    k = int(np.ceil((n + 1) * (1 - alpha)))
    q = np.inf if k > n else np.sort(scores)[k - 1]
    return qlo_test - q, qhi_test + q
```

Notes:

- The guarantee is **marginal** (averaged over inputs), not conditional on a specific $x$. Coverage can be uneven across operating regimes.
- Exchangeability is violated by distribution shift and by autocorrelated time series, both common in plants. For streaming data, variants such as Adaptive Conformal Inference adjust $\alpha$ online.
- Libraries such as MAPIE implement several conformal variants. Verify API details for your installed version.
- Combining an ensemble's predicted $\sigma$ with normalized conformal scores gives intervals that are both input-adaptive and coverage-calibrated.

### Out-of-Distribution Detection and Selective Prediction

**OOD scoring approaches**

- Predictive entropy or mutual information from ensembles or MC Dropout.
- **Max softmax probability** (baseline) and **energy score** $E(x)=-T\log\sum_k e^{f_k(x)/T}$.
- **Mahalanobis distance** in feature space using class-conditional Gaussians.
- Reconstruction error from autoencoders, and density estimates on learned features.

**Selective prediction (reject option).** The model abstains when uncertainty exceeds a threshold $\tau$. Performance is summarized by the **risk-coverage curve**: risk (error rate on accepted samples) versus coverage (fraction accepted). A good uncertainty measure yields low risk at moderate coverage.

**Example**

```python
import numpy as np

def risk_coverage(uncertainty, errors):
    """uncertainty: (N,), errors: (N,) 0/1 loss. Lower uncertainty accepted first."""
    order = np.argsort(uncertainty)
    sorted_err = errors[order]
    n = len(errors)
    coverage = np.arange(1, n + 1) / n
    risk = np.cumsum(sorted_err) / np.arange(1, n + 1)
    return coverage, risk
```

### Evaluation Metrics

| Metric | Task | Measures | Notes |
| --- | --- | --- | --- |
| Negative Log-Likelihood (NLL) | Both | Quality of the full predictive distribution | A proper scoring rule |
| Brier score | Classification | Squared error of probabilities | Proper scoring rule |
| ECE / reliability diagram | Classification | Calibration | Binning-sensitive |
| PICP (Prediction Interval Coverage Probability) | Regression | Fraction of targets inside intervals | Compare against the nominal level |
| MPIW (Mean Prediction Interval Width) | Regression | Sharpness | Report together with PICP |
| Interval (Winkler) score | Regression | Width plus penalty for misses | Proper for central intervals |
| CRPS | Regression | Distance between predictive CDF and the observation | Proper scoring rule |
| AUROC / AUPR for OOD | Detection | Separation of in-distribution and OOD inputs | Depends on the chosen OOD set |
| Risk-coverage / AURC | Selective prediction | Usefulness of the uncertainty ranking | Directly decision-relevant |

The interval score for a $(1-\alpha)$ interval $[l,u]$ is:

$$\mathrm{IS}_\alpha=(u-l)+\frac{2}{\alpha}(l-y)\mathbb{1}[y<l]+\frac{2}{\alpha}(y-u)\mathbb{1}[y>u]$$

For a Gaussian predictive distribution $\mathcal{N}(\mu,\sigma^2)$ with $z=(y-\mu)/\sigma$, the CRPS has a closed form:

$$\mathrm{CRPS}=\sigma\left[z\left(2\Phi(z)-1\right)+2\varphi(z)-\frac{1}{\sqrt{\pi}}\right]$$

where $\Phi$ and $\varphi$ are the standard normal CDF and PDF. Always evaluate under shift (held-out machines, later time periods, new sensor batches) and not only on random i.i.d. splits, because i.i.d. evaluation tends to overstate real-world UQ quality.

### Industrial Applications in CPS and Industry 4.0

| Use case | Prediction | How UQ is used |
| --- | --- | --- |
| Predictive maintenance / Remaining Useful Life (RUL) | RUL in cycles or hours | Schedule maintenance on a lower quantile of the RUL distribution rather than the mean; widen safety margins when epistemic uncertainty is high |
| Visual quality inspection | Defect class or segmentation | Route low-confidence or high-mutual-information parts to manual inspection; flag novel defect types |
| Soft sensors / virtual metrology | Estimate of an unmeasured quantity | Propagate prediction intervals to process controllers; trigger lab measurement when the interval is too wide |
| Digital twin surrogates | Fast approximation of simulation | Use epistemic uncertainty to decide when to call the expensive physics solver (active learning, adaptive fidelity) |
| Robotics and AGVs | Perception, grasp success, trajectory | Slow down or hand over to a safe fallback controller when perception uncertainty is high |
| Anomaly detection | Anomaly score | Distinguish "unusual but explainable by noise" (aleatoric) from "unseen regime" (epistemic) |
| Energy and load forecasting | Probabilistic forecasts | Quantile forecasts for reserve sizing and scheduling |
| Process optimization | Surrogate objective | Bayesian optimization uses uncertainty to balance exploration and exploitation |

**Example: risk-aware maintenance gate**

```python
import numpy as np
from scipy.stats import norm

def maintenance_decision(rul_mean, rul_total_std, epistemic_std,
                         horizon=50.0, risk_level=0.05, max_epistemic=15.0):
    """Illustrative decision logic. Thresholds must be derived from your own cost model."""
    if epistemic_std > max_epistemic:
        return "ESCALATE_TO_ENGINEER"            # model may be out of its competence
    z = norm.ppf(risk_level)                      # negative value, for example -1.645
    rul_lower = rul_mean + z * rul_total_std      # conservative lower bound
    if rul_lower < horizon:
        return "SCHEDULE_MAINTENANCE"
    return "CONTINUE_OPERATION"
```

The Gaussian lower bound assumes approximately Gaussian predictive errors. For safety-relevant decisions, replace it with a conformal or quantile-based bound whose coverage has been validated empirically.

### System Architecture for Uncertainty-Aware CPS

```mermaid
flowchart TD
    S["Sensors and Data Acquisition"] --> P["Preprocessing and Feature Extraction"]
    P --> M["Probabilistic Model: ensemble, MC Dropout, or single-pass"]
    M --> U["Uncertainty Decomposition: aleatoric and epistemic"]
    U --> C["Calibration Layer: temperature scaling or conformal wrapper"]
    C --> G{"Decision Gate"}
    G -->|"Low uncertainty"| A["Automated Action: control or scheduling"]
    G -->|"Moderate uncertainty"| F["Conservative Fallback: safe controller or wider margin"]
    G -->|"High epistemic or OOD"| H["Human-in-the-Loop Review"]
    A --> L["Logging and Monitoring"]
    F --> L
    H --> L
    L --> D["Drift Detection and Recalibration"]
    D --> R["Retraining and Active Data Collection"]
    R --> M
```

Design principles:

- Separate the **estimation** of uncertainty from the **policy** that consumes it, so thresholds can be changed without retraining.
- Log uncertainty values with every prediction. Monitor rolling coverage, ECE, and the distribution of uncertainty scores as health indicators for the model itself.
- Feed high-epistemic samples into an active-learning queue for labeling.

### Deployment Considerations

- **Latency.** MC Dropout and ensembles multiply inference cost by $T$ or $M$. Batch the stochastic passes on the accelerator where possible. Typical mitigations are last-layer-only sampling, ensemble distillation, and single-pass methods.
- **Memory.** Ensembles multiply parameter storage, which is relevant for resource-constrained programmable logic controller (PLC) gateways and microcontrollers. Quantization and pruning can reduce this, though their effect on calibration should be re-measured.
- **Determinism.** Stochastic inference yields run-to-run variability. Fix seeds for validation and record the number of samples used.
- **Edge-to-cloud split.** A lightweight single-pass uncertainty proxy can run on the edge while heavy ensemble evaluation runs in the cloud on escalated samples.
- **Data streams.** Industrial data is usually non-stationary and autocorrelated. Use rolling calibration windows or online conformal methods, and track how performance changes after maintenance events, recipe changes, or sensor replacement.

### Safety, Standards, and Assurance

- UQ supports, but does not by itself constitute, a safety argument. Functional safety standards such as IEC 61508 and, for automotive-style perception, ISO 21448 (SOTIF) require systematic hazard analysis and evidence beyond a model's self-reported confidence. Guidance on AI in functional safety is also emerging (for example, ISO/IEC TR 5469). Confirm applicability to your sector and the current edition.
- Treat the uncertainty estimator as a safety-relevant component: it can fail silently (for example, producing overconfident estimates under shift), so it needs its own validation and monitoring.
- Document the assumptions behind each guarantee (for example, exchangeability for conformal prediction) and the operating domain where they have been verified.

### Common Pitfalls and Best Practices

**Pitfalls**

- Treating softmax confidence as probability of correctness without calibration.
- Using MC Dropout with a dropout rate chosen only for regularization, then trusting the resulting variance.
- Evaluating only on i.i.d. test data and missing failures under shift.
- Reporting PICP without MPIW (trivially wide intervals achieve perfect coverage).
- Reusing the calibration set for model selection, which invalidates conformal and calibration guarantees.
- Interpreting aleatoric/epistemic splits as exact. They are model-dependent estimates.
- Ignoring temporal leakage when splitting sensor time series (calibration data must not precede or overlap training data in ways that violate the deployment setting).

**Best practices**

- Start with a strong baseline: a small deep ensemble with heteroscedastic heads, calibrated with temperature scaling or conformal prediction.
- Evaluate with proper scoring rules (NLL, CRPS, interval score) plus calibration and coverage diagnostics.
- Test on deliberately shifted data: held-out machines, different shifts or seasons, synthetic corruptions, and simulated sensor faults.
- Wire uncertainty into decisions and measure the downstream effect (cost, downtime, scrap rate), not only statistical metrics.
- Re-validate calibration on a schedule and after any process or hardware change.

Behavior of all methods above may vary with architecture, data regime, library version, and hardware, so verify each estimator empirically on your own data.

### Worked Workflow

**Example: RUL prediction with ensemble plus conformal calibration**

```python
import numpy as np
import torch

# 1. Split run-to-failure data BY MACHINE (avoids leakage across units)
#    train_units / cal_units / test_units are disjoint sets of machines.

# 2. Train an ensemble of heteroscedastic models
models = []
for seed in range(5):
    torch.manual_seed(seed)
    m = HeteroscedasticMLP(in_dim=X_train.shape[1])
    train(m, train_loader)
    models.append(m)

# 3. Predict on calibration units
mu_cal, alea_cal, epi_cal, std_cal = ensemble_predict(models, X_cal)
mu_cal = mu_cal.squeeze(-1).numpy()
std_cal = std_cal.squeeze(-1).numpy()

# 4. Normalized conformal calibration at 90 percent nominal coverage
mu_te, alea_te, epi_te, std_te = ensemble_predict(models, X_test)
lo, hi = normalized_conformal_interval(
    y_cal.numpy(), mu_cal, std_cal,
    mu_te.squeeze(-1).numpy(), std_te.squeeze(-1).numpy(), alpha=0.1
)

# 5. Evaluate coverage and sharpness on test units
y_te = y_test.numpy()
picp = np.mean((y_te >= lo) & (y_te <= hi))
mpiw = np.mean(hi - lo)
print(f"PICP={picp:.3f}  MPIW={mpiw:.2f}")
```

**Output** (illustrative synthetic values only, not a benchmark result)

```text
PICP=0.897  MPIW=34.60
```

A PICP close to the nominal 0.90 indicates the calibrated intervals have approximately the intended coverage. The achieved coverage on any specific test set will fluctuate, and it can fall below nominal when test machines differ from the calibration machines.

**Conclusion**

Uncertainty Quantification turns a deep learning model from a black-box point predictor into a decision-support component that can state when it is likely right, when it is guessing, and when it is facing something it has never seen. In industrial CPS this capability enables risk-aware maintenance, human-in-the-loop inspection, safe robot behavior, and efficient data collection. A robust approach combines (1) a probabilistic model that separates aleatoric and epistemic effects, (2) a calibration or conformal layer for trustworthy confidence and coverage, (3) shift-aware evaluation using proper scoring rules, and (4) explicit decision logic and continuous monitoring in production.

**Related Topics**

- Bayesian Neural Networks and Variational Inference in depth
- Conformal Prediction for time series and adaptive coverage under drift
- Out-of-Distribution Detection and Open-Set Recognition
- Concept Drift Detection and Online Recalibration
- Active Learning and Bayesian Optimization for Industrial Experiments
- Probabilistic Forecasting with Quantile and Distributional Models
- Gaussian Processes and Deep Kernel Learning
- Physics-Informed Neural Networks with uncertainty
- Safe Reinforcement Learning and Uncertainty-Aware Control
- Functional Safety Assurance for ML Components (IEC 61508, SOTIF)
- Explainable AI (XAI) combined with uncertainty reporting
- Edge Deployment of Probabilistic Models (quantization, distillation)