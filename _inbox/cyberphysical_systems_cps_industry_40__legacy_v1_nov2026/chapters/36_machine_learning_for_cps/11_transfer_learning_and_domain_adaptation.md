## Transfer Learning and Domain Adaptation


### Overview

**Transfer learning** reuses knowledge learned in one setting (the *source*) to improve learning in another (the *target*). **Domain adaptation (DA)** is the special case in which the task stays the same but the data distribution changes between source and target, for example the same fault-classification task applied to a different machine, a different plant, or real hardware instead of a simulator.

In Cyber-Physical Systems (CPS), meaning systems that couple sensing, computation, networking, and physical actuation, data is rarely identically distributed across the places a model must run. Every machine has its own sensor mounting, calibration, wear history, and operating profile. Labeled faults are scarce on any single asset. Transfer learning and domain adaptation are the main tools for making a model trained where data exists work where it is needed.

**Key Points**

- Transfer is a response to distribution shift between units, plants, operating conditions, sensors, simulation and reality, or time. It is not a single algorithm.
- The most reliable first steps are cheap: per-unit normalization, pretrained encoders with fine-tuning, and batch-normalization statistics re-estimated on the target.
- Alignment methods (CORAL, MMD, adversarial training) need unlabeled target data and can **hurt** when class proportions or fault types differ between domains.
- Always benchmark against a source-only model and a target-only model. A transfer method that cannot beat the target-only baseline at the available label budget should not be deployed.
- In CPS, adapting on unlabeled target data that contains undetected faults can teach the model that faults are normal. Adaptation data must be screened.

### Why Transfer Is Central in CPS

| Scenario | Source | Target | Typical shift |
| --- | --- | --- | --- |
| Machine-to-machine | Instrumented fleet units with labeled faults | New unit of the same model | Sensor offset and gain, mounting, wear state |
| Plant-to-plant | Mature site | New site | Environment, operating practice, maintenance policy, prevalence |
| Operating-condition transfer | Conditions with labeled data | Other loads, speeds, temperatures | Input distribution (covariate shift), sometimes fault signature |
| Simulation-to-reality (sim-to-real) | Simulator or digital twin | Physical asset | Unmodeled dynamics, noise, sensor behavior |
| Sensor or hardware change | Old sensor suite | Upgraded sensors | Different sampling rate, channels, noise floor |
| Test-rig-to-field | Lab seeded-fault experiments | Field operation | Load profile, background noise, fault evolution |
| Time (concept drift) | Past data | Future data | Wear, seasonal effects, process or firmware changes |
| Task transfer | Forecasting or reconstruction on abundant unlabeled data | Fault classification on scarce labels | Different output, shared representation |
| Fault-type transfer | Known fault classes | New fault classes | Label set differs |

### Formal Framework

A **domain** is $\mathcal{D} = \{\mathcal{X}, P(X)\}$, a feature space and a marginal distribution over it. A **task** is $\mathcal{T} = \{\mathcal{Y}, P(Y\mid X)\}$, a label space and a conditional distribution. With source $(\mathcal{D}_S, \mathcal{T}_S)$ and target $(\mathcal{D}_T, \mathcal{T}_T)$, transfer learning aims to improve the target predictor using knowledge from the source, where $\mathcal{D}_S \ne \mathcal{D}_T$ or $\mathcal{T}_S \ne \mathcal{T}_T$.

#### Settings

| Setting | Source labels | Target labels | Domains | Tasks |
| --- | --- | --- | --- | --- |
| Inductive transfer | Available or not | Some available | Same or different | Different (for example, pretrain on forecasting, fine-tune on classification) |
| Transductive transfer / domain adaptation | Available | Unavailable (unsupervised DA) or few (semi-supervised DA) | Different | Same |
| Unsupervised transfer | Not needed | Unavailable | Different | Different (clustering, anomaly detection) |
| Homogeneous |  |  | Same feature space |  |
| Heterogeneous |  |  | Different feature spaces (for example, different sensor sets) |  |
| Multi-source | Several source domains | Target |  |  |
| Domain generalization | Several source domains | No target data at training time |  |  |
| Source-free DA | Only a trained source model, no source data | Unlabeled target data |  |  |

#### Types of Shift

Let $P_S$ and $P_T$ denote source and target joint distributions over $(X, Y)$.

| Shift | What changes | Example |
| --- | --- | --- |
| Covariate shift | $P(X)$ changes, $P(Y\mid X)$ is the same | Different load distribution, same fault physics |
| Prior (label) shift | $P(Y)$ changes, $P(X\mid Y)$ is the same | Fault prevalence differs between plants |
| Conditional shift | $P(X\mid Y)$ changes | Same fault looks different because of sensor placement |
| Concept shift | $P(Y\mid X)$ changes | Degradation mechanism or labeling policy changes |
| Support mismatch | Target has regions or classes not in the source | New operating regime, novel fault |

Real deployments combine several of these. Methods designed for one type can fail under another. For example, importance weighting assumes pure covariate shift, and feature alignment assumes class proportions are similar.

#### A Generalization Bound for Domain Adaptation

A classical bound (Ben-David and colleagues) relates target error to source error for a hypothesis $h$ in a class $\mathcal{H}$:

$$\varepsilon_T(h) \le \varepsilon_S(h) + \tfrac{1}{2}\, d_{\mathcal{H}\Delta\mathcal{H}}(\mathcal{D}_S, \mathcal{D}_T) + \lambda, \qquad \lambda = \min_{h'\in\mathcal{H}} \big[\varepsilon_S(h') + \varepsilon_T(h')\big]$$

Three terms matter:

1. **Source error** $\varepsilon_S(h)$: how well the model fits the source, which labeled data lets you reduce.
2. **Divergence** $d_{\mathcal{H}\Delta\mathcal{H}}$: how distinguishable the two domains are by classifiers in $\mathcal{H}$. Alignment methods try to shrink it.
3. **Joint optimal error** $\lambda$: whether any single hypothesis can do well on both domains. If the domains disagree on the labeling function (concept shift), $\lambda$ is large and no alignment can fix it.

The practical lesson: aligning marginal feature distributions can lower the middle term while raising $\lambda$, which is how negative transfer happens.

### Families of Methods

| Family | Idea | Needs | Examples |
| --- | --- | --- | --- |
| Parameter-based (model transfer) | Reuse pretrained weights, fine-tune | Some target labels | Linear probing, fine-tuning, adapters |
| Instance-based | Reweight source samples to resemble the target | Unlabeled target data | Importance weighting, KMM, KLIEP, uLSIF |
| Feature-based (representation) | Learn or transform features that are shared across domains | Unlabeled target data | CORAL, MMD, TCA, subspace alignment, DANN, optimal transport |
| Normalization-based | Remove domain-specific statistics | Target statistics | Per-unit normalization, AdaBN |
| Test-time / source-free | Adapt a deployed model online | Unlabeled target stream | TENT, SHOT, BN adaptation |
| Simulation-based | Randomize or calibrate a simulator | Simulator, some real data | Domain randomization, system identification, residual learning |
| Meta / few-shot | Learn to adapt quickly | Many small tasks | MAML, prototypical networks |
| Domain generalization | Train for unseen targets | Multiple source domains | Invariant risk minimization, group DRO, augmentation |

```mermaid
flowchart TD
    A["Define source, target, and what differs: units, conditions, sensors, simulation, time"] --> B{"Labeled target data available?"}
    B -- "Yes, some" --> C{"Source and target tasks and label sets match?"}
    B -- "No labels, unlabeled target data" --> D["Unsupervised domain adaptation"]
    B -- "No target data at all" --> E["Domain generalization: randomization, invariance, multi-source training"]
    C -- "Yes" --> F["Fine-tune pretrained model, per-unit normalization, importance weighting"]
    C -- "No, new head or classes" --> G["Pretrain encoder, replace head, linear probe then fine-tune"]
    D --> H{"What kind of shift dominates?"}
    H -- "Input statistics only" --> I["Per-unit normalization, AdaBN, CORAL, importance weighting"]
    H -- "Complex deep-feature shift" --> J["Adversarial or discrepancy-based alignment such as DANN, MMD, MCD"]
    H -- "Fault classes differ" --> K["Partial or open-set adaptation, anomaly-aware methods"]
    F --> L["Compare against target-only and source-only baselines"]
    G --> L
    I --> L
    J --> L
    K --> L
    E --> L
    L --> M["Check for negative transfer, recalibrate, monitor drift"]
```

### Diagnosing the Shift Before Choosing a Method

Quantify how different the domains are, and in what way, before applying an alignment method.

- **Per-feature comparisons**: two-sample Kolmogorov-Smirnov tests or Population Stability Index (PSI) on each engineered feature, to find which features moved.
- **Domain classifier test**: train a classifier to distinguish source windows from target windows. Cross-validated accuracy near 50% means the domains are hard to tell apart, and high accuracy means a large shift. The **proxy A-distance** converts the classifier error $\epsilon$ into a divergence estimate:

$$\hat d_A = 2\,(1 - 2\epsilon)$$

which ranges from 0 (indistinguishable) to 2 (perfectly separable).

- **Maximum Mean Discrepancy (MMD)** between feature distributions, defined next.
- **Class-conditional checks**: when some target labels exist, compare class-conditional feature distributions and class proportions, since marginal comparisons hide conditional and label shift.

```python
import numpy as np
from sklearn.linear_model import LogisticRegression
from sklearn.model_selection import cross_val_score
from sklearn.pipeline import make_pipeline
from sklearn.preprocessing import StandardScaler

def proxy_a_distance(X_src, X_tgt, cv=5):
    """Domain-classifier based shift estimate. Returns (proxy A-distance, balanced accuracy)."""
    X = np.vstack([X_src, X_tgt])
    d = np.r_[np.zeros(len(X_src)), np.ones(len(X_tgt))]
    clf = make_pipeline(StandardScaler(),
                        LogisticRegression(max_iter=1000, class_weight="balanced"))
    bal_acc = cross_val_score(clf, X, d, cv=cv, scoring="balanced_accuracy").mean()
    err = 1.0 - bal_acc
    return 2.0 * (1.0 - 2.0 * err), bal_acc
```

If windows from the same machine fall on both sides of the cross-validation split, the domain classifier can memorize machine identity and report an inflated divergence. Use group-aware folds when each domain is a set of units.

The maximum mean discrepancy between distributions $P$ and $Q$ with kernel $k$ and feature map $\phi$ is

$$\text{MMD}^2(P, Q) = \big\| \mathbb{E}_{x\sim P}[\phi(x)] - \mathbb{E}_{y\sim Q}[\phi(y)] \big\|_{\mathcal{H}}^2$$

and its unbiased empirical estimate from samples $\{x_i\}_{i=1}^n$, $\{y_j\}_{j=1}^m$ is

$$\widehat{\text{MMD}}^2 = \frac{1}{n(n-1)}\sum_{i\ne i'} k(x_i, x_{i'}) + \frac{1}{m(m-1)}\sum_{j\ne j'} k(y_j, y_{j'}) - \frac{2}{nm}\sum_{i,j} k(x_i, y_j)$$

```python
import numpy as np
from sklearn.metrics import pairwise_distances
from sklearn.metrics.pairwise import rbf_kernel

def rbf_mmd2(X, Y, gamma=None):
    """Unbiased MMD^2 estimate with an RBF kernel (median heuristic for the bandwidth)."""
    if gamma is None:
        med = np.median(pairwise_distances(np.vstack([X, Y])))
        gamma = 1.0 / (2.0 * med ** 2 + 1e-12)
    Kxx = rbf_kernel(X, X, gamma=gamma)
    Kyy = rbf_kernel(Y, Y, gamma=gamma)
    Kxy = rbf_kernel(X, Y, gamma=gamma)
    n, m = len(X), len(Y)
    np.fill_diagonal(Kxx, 0.0)
    np.fill_diagonal(Kyy, 0.0)
    return Kxx.sum() / (n * (n - 1)) + Kyy.sum() / (m * (m - 1)) - 2.0 * Kxy.mean()
```

The unbiased estimate can be slightly negative for similar distributions. Bandwidth choice affects sensitivity, and behavior may vary with feature scaling.

### Cheap, Strong Baselines: Normalization-Based Adaptation

#### Per-Unit Normalization

Much unit-to-unit variation in CPS is a nuisance offset and scale from sensor mounting, calibration, and baseline wear. Standardizing each unit's signals or features with that unit's own **healthy-baseline** statistics removes a large part of this variation:

$$\tilde{x} = \frac{x - \mu_{\text{unit,healthy}}}{\sigma_{\text{unit,healthy}}}$$

Practical points:

- Estimate $\mu$ and $\sigma$ from a period known to be healthy (commissioning, post-maintenance). Using the full recent history can absorb a developing fault into the baseline.
- When no healthy period is certain, use robust statistics (median and median absolute deviation) over a long window and accept some risk.
- Keep the normalization inside the evaluation pipeline: statistics must come from data available at deployment time, not from the future.
- Normalization removes information too. If absolute level encodes the fault (a temperature rise), per-unit normalization can erase the signal, so verify with ablation.

#### Adaptive Batch Normalization (AdaBN)

Batch normalization layers store running means and variances estimated on the source data. **AdaBN** replaces these with statistics computed on target data, with no change to the weights. It is cheap and is often a strong baseline for covariate shift in deep models.

```python
import torch
import torch.nn as nn

@torch.no_grad()
def adapt_batchnorm(model, target_loader, device="cpu"):
    """Recompute BatchNorm statistics on target data (cumulative average). Weights are unchanged."""
    bn_layers = [m for m in model.modules() if isinstance(m, nn.modules.batchnorm._BatchNorm)]
    model.eval()                              # keep dropout etc. off
    for m in bn_layers:
        m.reset_running_stats()
        m.momentum = None                     # cumulative moving average over all batches
        m.train()                             # BN uses batch statistics and updates running stats
    for x, *_ in target_loader:
        model(x.to(device))
    for m in bn_layers:
        m.momentum = 0.1                      # restore default in case training resumes
    model.eval()
    return model
```

**Key Points**

- Compute the statistics from **healthy or representative** target data. Statistics computed over a stream that includes faults will normalize the fault away.
- AdaBN assumes shift is mostly in first- and second-order statistics of intermediate activations. It does not address concept shift or label shift.
- For layer-normalized and transformer-style models, which have no batch statistics, comparable ideas apply to per-domain input normalization.

### Parameter-Based Transfer: Pretraining and Fine-Tuning

#### Sources of Pretrained Knowledge

- **Models trained on other units, plants, or conditions** with abundant labeled data.
- **Simulation-trained models** on digital-twin data, later adapted to real data.
- **Self-supervised pretraining** on unlabeled sensor streams (masked reconstruction, contrastive learning, forecasting), then fine-tuning on few labels.
- **Public benchmark datasets**, for example bearing vibration sets, turbofan degradation sets (C-MAPSS), and process-fault benchmarks. Their usefulness depends on similarity to the target asset.
- **Time-series foundation models**: large models pretrained on diverse series (examples include Chronos, TimesFM, Moirai, and MOMENT), used zero-shot or fine-tuned for forecasting, classification, or anomaly detection. This landscape changes quickly, and their effectiveness on high-frequency industrial signals such as vibration is dataset-dependent. Verify current model availability, licenses, and benchmarks before relying on one.

#### Fine-Tuning Strategies

| Strategy | What is trained | When it fits |
| --- | --- | --- |
| Feature extraction / linear probing | New head only, encoder frozen | Very few target labels, source and target close |
| Partial fine-tuning | Head plus top encoder layers | Moderate target data |
| Full fine-tuning | All layers, small learning rate | More target labels, larger shift |
| Gradual unfreezing | Unfreeze layers top-down over stages | Reduces forgetting, stabilizes training |
| Discriminative learning rates | Lower rates for lower layers | Preserves generic early features |
| Parameter-efficient tuning (adapters, LoRA-style low-rank updates, BN-only or bias-only tuning) | Small added or selected parameters | Very small target data, many target units sharing one backbone |
| Regularization toward the pretrained weights (L2-SP) | All layers, penalized for drift | Prevents overwriting source knowledge |

The L2-SP penalty adds a term that keeps weights near their pretrained values $\theta_0$:

$$\Omega(\theta) = \frac{\alpha}{2}\,\|\theta - \theta_0\|_2^2$$

As a rough heuristic (an [Inference] rather than a rule), fewer target labels and smaller shift favor training fewer parameters, and more target labels and larger shift favor deeper fine-tuning. Validate this on a target validation set.

```python
import torch
import torch.nn as nn

class Encoder1D(nn.Module):
    def __init__(self, in_ch, width=32, emb=64):
        super().__init__()
        def block(ci, co, k, s):
            return nn.Sequential(nn.Conv1d(ci, co, k, s, padding=k // 2),
                                 nn.BatchNorm1d(co), nn.ReLU())
        self.blocks = nn.Sequential(block(in_ch, width, 7, 2),
                                    block(width, 2 * width, 5, 2),
                                    block(2 * width, 4 * width, 3, 2))
        self.proj = nn.Linear(4 * width, emb)

    def forward(self, x):                       # x: (batch, channels, time)
        return self.proj(self.blocks(x).mean(dim=-1))   # global average pooling over time

class Classifier(nn.Module):
    def __init__(self, in_ch, n_classes, emb=64):
        super().__init__()
        self.encoder = Encoder1D(in_ch, emb=emb)
        self.head = nn.Linear(emb, n_classes)

    def forward(self, x):
        return self.head(self.encoder(x))

def set_trainable(module, flag):
    for p in module.parameters():
        p.requires_grad = flag

def build_optimizer(model, lr_head=1e-3, lr_encoder=1e-4, wd=1e-4):
    groups = []
    enc = [p for p in model.encoder.parameters() if p.requires_grad]
    if enc:                                      # skip the encoder group while it is frozen
        groups.append({"params": enc, "lr": lr_encoder})
    groups.append({"params": list(model.head.parameters()), "lr": lr_head})
    return torch.optim.AdamW(groups, weight_decay=wd)

def run_epochs(model, loader, opt, epochs, freeze_bn=False):
    loss_fn = nn.CrossEntropyLoss()
    for _ in range(epochs):
        model.train()
        if freeze_bn:
            model.encoder.eval()                 # frozen encoder must not update BN statistics
        for x, y in loader:
            opt.zero_grad()
            loss_fn(model(x), y).backward()
            opt.step()

# --- Two-stage transfer: linear probe, then low-rate fine-tuning ---
# Assumes target_loader (labeled target windows, training split) and a source checkpoint exist.
model = Classifier(in_ch=3, n_classes=4)
model.load_state_dict(torch.load("source_pretrained.pt"))
model.head = nn.Linear(64, n_target_classes)     # new head if the label set differs

set_trainable(model.encoder, False)              # stage 1: head only
run_epochs(model, target_loader, build_optimizer(model), epochs=20, freeze_bn=True)

set_trainable(model.encoder, True)               # stage 2: encoder at a lower learning rate
run_epochs(model, target_loader, build_optimizer(model, lr_encoder=1e-5), epochs=10)
```

Two details prevent common bugs. A frozen layer in training mode still updates its batch-normalization statistics, so put it in evaluation mode explicitly (re-applied after every `model.train()` call). And an optimizer built before unfreezing does not contain the newly unfrozen parameters, so rebuild it at each stage.

**Catastrophic forgetting** is the loss of source knowledge during fine-tuning. It matters when the model must keep serving the source domain too, or when target data is small and noisy. Mitigations include lower encoder learning rates, L2-SP, early stopping on a target validation set, and mixing source replay samples into target batches.

### Instance-Based Transfer: Importance Weighting

Under pure covariate shift ($P_S(Y\mid X) = P_T(Y\mid X)$), the target risk equals a reweighted source risk:

$$\mathbb{E}_{(x,y)\sim P_T}\big[\ell(f(x), y)\big] = \mathbb{E}_{(x,y)\sim P_S}\Big[ w(x)\,\ell(f(x), y)\Big], \qquad w(x) = \frac{p_T(x)}{p_S(x)}$$

so training minimizes a weighted loss $\frac{1}{n}\sum_i w(x_i)\,\ell_i$. The weights can be estimated with a **domain classifier** that predicts whether a sample comes from the source ($d=0$) or the target ($d=1$). By Bayes' rule,

$$w(x) = \frac{P(d=1\mid x)}{P(d=0\mid x)}\cdot\frac{n_S}{n_T}$$

Direct density-ratio estimators include Kernel Mean Matching (KMM), KLIEP, and uLSIF.

```python
import numpy as np
from sklearn.linear_model import LogisticRegression
from sklearn.model_selection import cross_val_predict
from sklearn.pipeline import make_pipeline
from sklearn.preprocessing import StandardScaler

def domain_classifier_weights(X_src, X_tgt, clip=(0.05, 20.0), C=1.0):
    """Importance weights for source samples via a domain classifier (out-of-fold predictions)."""
    X = np.vstack([X_src, X_tgt])
    d = np.r_[np.zeros(len(X_src)), np.ones(len(X_tgt))]
    clf = make_pipeline(StandardScaler(), LogisticRegression(C=C, max_iter=1000))
    p = cross_val_predict(clf, X, d, cv=5, method="predict_proba")[:, 1]
    p_src = np.clip(p[:len(X_src)], 1e-6, 1 - 1e-6)
    w = (p_src / (1.0 - p_src)) * (len(X_src) / len(X_tgt))
    w = np.clip(w, *clip)
    return w / w.mean()

def effective_sample_size(w):
    return float(w.sum() ** 2 / np.sum(w ** 2))

# Usage: weights = domain_classifier_weights(Xs, Xt)
#        model.fit(Xs, ys, sample_weight=weights)
#        print(effective_sample_size(weights), "of", len(Xs))
```

**Key Points**

- Importance weighting needs **overlap**: every region of target space must have source support. Where the target has operating regimes the source never visited, weights are undefined or explode.
- Large weights make the estimate high-variance. Clip them, and watch the effective sample size, which falls as weights become uneven.
- It does nothing about concept shift. If the same input has a different correct label in the target, reweighting the source cannot help.
- For **prior (label) shift** the weight depends only on the label, $w(y) = p_T(y)/p_S(y)$. Because target labels are unknown, it can be estimated from the classifier's confusion matrix and the distribution of its predictions on target data (black-box shift estimation), assuming $P(X\mid Y)$ is unchanged.

### Feature-Based Transfer: Statistical Alignment

#### CORAL

Correlation Alignment (CORAL) matches second-order statistics. It transforms source features so their covariance equals the target covariance: whiten the source with $C_S^{-1/2}$, then re-color with $C_T^{1/2}$.

```python
import numpy as np

def _mat_pow(C, p):
    vals, vecs = np.linalg.eigh(C)
    return (vecs * vals ** p) @ vecs.T

def coral(Xs, Xt, reg=1.0):
    """Align source features to target mean and covariance. Requires at least 2 features."""
    mu_s, mu_t = Xs.mean(axis=0), Xt.mean(axis=0)
    Xs_c, Xt_c = Xs - mu_s, Xt - mu_t
    d = Xs.shape[1]
    Cs = np.cov(Xs_c, rowvar=False) + reg * np.eye(d)
    Ct = np.cov(Xt_c, rowvar=False) + reg * np.eye(d)
    return Xs_c @ _mat_pow(Cs, -0.5) @ _mat_pow(Ct, 0.5) + mu_t
```

Train the classifier on `coral(Xs, Xt)` with source labels and apply it to the original target features. The regularization term keeps the covariance matrices invertible, and its scale relative to feature variance matters, so standardize features first.

**Deep CORAL** adds a differentiable penalty to the training loss so that deep features are aligned during training:

$$\mathcal{L}_{\text{CORAL}} = \frac{1}{4d^2}\,\|C_S - C_T\|_F^2$$

where $C_S$ and $C_T$ are covariance matrices of source and target feature batches, $d$ is the feature dimension, and $\|\cdot\|_F$ is the Frobenius norm. The total loss is the classification loss on source labels plus a weighted $\mathcal{L}_{\text{CORAL}}$.

#### MMD-Based Alignment and Other Classical Methods

- **MMD minimization** adds $\widehat{\text{MMD}}^2$ between source and target feature batches to the training loss (Deep Adaptation Network and related methods), often using a mixture of kernel bandwidths. Joint and class-conditional variants (using pseudo-labels for the target) align class-wise distributions.
- **Transfer Component Analysis (TCA)** finds a low-dimensional subspace in which source and target MMD is small while data variance is preserved.
- **Subspace alignment** maps the source principal-component subspace onto the target subspace.
- **Optimal transport (Wasserstein) adaptation** learns a mapping or coupling that moves source samples toward the target distribution, with the option of using source labels to keep class structure.

### Adversarial Domain Adaptation

**Domain-Adversarial Neural Networks (DANN)** learn features that are good for the task but make the domains indistinguishable. A shared feature extractor $G_f$ feeds two heads: a label predictor $G_y$ trained on labeled source data, and a domain classifier $G_d$ that tries to tell source from target. A **gradient reversal layer (GRL)** between $G_f$ and $G_d$ acts as the identity in the forward pass and multiplies gradients by $-\lambda$ in the backward pass, so $G_f$ is trained to confuse the domain classifier while $G_d$ trains normally. The objective is a saddle point:

$$\min_{\theta_f,\,\theta_y}\ \max_{\theta_d}\ \ \mathcal{L}_y(\theta_f,\theta_y) - \lambda\,\mathcal{L}_d(\theta_f,\theta_d)$$

where $\mathcal{L}_y$ is the label loss on source samples and $\mathcal{L}_d$ is the domain-classification loss on source and target samples. A common schedule ramps $\lambda$ from 0 to 1 as training progresses with $p \in [0,1]$ the training progress:

$$\lambda_p = \frac{2}{1 + e^{-10p}} - 1$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" width="800" height="340" role="img" aria-labelledby="dann-title">
<title id="dann-title">Domain-Adversarial Network with Gradient Reversal (svg_diagram)</title>
<rect x="0" y="0" width="800" height="340" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#222222">Domain-Adversarial Network with Gradient Reversal (svg_diagram)</text>
<rect x="20" y="140" width="125" height="60" fill="#E8E8E8" stroke="#222222" />
<text x="82" y="163" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Input window x</text>
<text x="82" y="180" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#222222">source: labeled</text>
<text x="82" y="194" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#222222">target: unlabeled</text>
<line x1="145" y1="170" x2="178" y2="170" stroke="#222222" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="180" y="125" width="140" height="90" fill="#CFE3F7" stroke="#2F5D8A" stroke-width="2" />
<text x="250" y="165" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#222222">Feature extractor G_f</text>
<text x="250" y="184" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#222222">(shared encoder)</text>
<line x1="320" y1="170" x2="350" y2="170" stroke="#222222" stroke-width="1.5" />
<text x="335" y="160" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">z</text>
<line x1="350" y1="170" x2="408" y2="95" stroke="#222222" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="350" y1="170" x2="408" y2="245" stroke="#222222" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="410" y="65" width="150" height="60" fill="#D5EBD0" stroke="#3C7A2F" stroke-width="2" />
<text x="485" y="100" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#222222">Label predictor G_y</text>
<line x1="560" y1="95" x2="608" y2="95" stroke="#222222" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="610" y="65" width="170" height="60" fill="#F2F2F2" stroke="#222222" />
<text x="695" y="90" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Fault class</text>
<text x="695" y="108" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#222222">loss on source labels only</text>
<rect x="410" y="215" width="70" height="60" fill="#F6D5D5" stroke="#A33333" stroke-width="2" />
<text x="445" y="250" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#222222">GRL</text>
<line x1="480" y1="245" x2="508" y2="245" stroke="#222222" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="510" y="215" width="140" height="60" fill="#FBE3C8" stroke="#B8651B" stroke-width="2" />
<text x="580" y="250" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" fill="#222222">Domain classifier G_d</text>
<line x1="650" y1="245" x2="678" y2="245" stroke="#222222" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="680" y="215" width="100" height="60" fill="#F2F2F2" stroke="#222222" />
<text x="730" y="240" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">Source vs.</text>
<text x="730" y="257" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">target label</text>
<text x="400" y="305" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">GRL: forward pass is the identity, backward pass multiplies the gradient by -lambda</text>
<text x="400" y="323" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#222222">so G_f learns features that G_d cannot use to tell the domains apart</text>
</svg>

```python
import numpy as np
import torch
import torch.nn as nn
import torch.nn.functional as F

class GradReverse(torch.autograd.Function):
    @staticmethod
    def forward(ctx, x, lambd):
        ctx.lambd = lambd
        return x.view_as(x)

    @staticmethod
    def backward(ctx, grad_output):
        return -ctx.lambd * grad_output, None

def grad_reverse(x, lambd=1.0):
    return GradReverse.apply(x, lambd)

class DANN(nn.Module):
    """Reuses Encoder1D from the fine-tuning example."""
    def __init__(self, in_ch, n_classes, emb=64):
        super().__init__()
        self.encoder = Encoder1D(in_ch, emb=emb)
        self.classifier = nn.Linear(emb, n_classes)
        self.domain_head = nn.Sequential(nn.Linear(emb, 64), nn.ReLU(), nn.Linear(64, 1))

    def forward(self, x, lambd=1.0):
        z = self.encoder(x)
        return self.classifier(z), self.domain_head(grad_reverse(z, lambd)).squeeze(-1)

def lambda_schedule(progress, gamma=10.0):
    return 2.0 / (1.0 + np.exp(-gamma * progress)) - 1.0

def train_dann(model, src_loader, tgt_loader, epochs=30, lr=1e-3, device="cpu"):
    """src_loader yields (x, y). tgt_loader yields (x, ...) and its labels are never used."""
    model.to(device)
    opt = torch.optim.Adam(model.parameters(), lr=lr)
    n_steps = epochs * min(len(src_loader), len(tgt_loader))
    step = 0
    for _ in range(epochs):
        model.train()
        for (xs, ys), (xt, *_) in zip(src_loader, tgt_loader):
            xs, ys, xt = xs.to(device), ys.to(device), xt.to(device)
            lam = lambda_schedule(step / n_steps)
            step += 1
            logits_s, dom_s = model(xs, lam)
            _, dom_t = model(xt, lam)
            loss_cls = F.cross_entropy(logits_s, ys)
            loss_dom = (F.binary_cross_entropy_with_logits(dom_s, torch.zeros_like(dom_s)) +
                        F.binary_cross_entropy_with_logits(dom_t, torch.ones_like(dom_t)))
            loss = loss_cls + loss_dom           # the GRL turns this into the min-max game
            opt.zero_grad()
            loss.backward()
            opt.step()
```

Passing source and target batches through the network separately gives each domain its own batch statistics in the normalization layers during training, which acts as a built-in, partial AdaBN effect.

#### Variants

| Method | Idea |
| --- | --- |
| Conditional DANN (CDAN) | Condition the domain discriminator on classifier predictions to align class-conditional distributions |
| ADDA | Adversarially train a separate target encoder against a frozen source encoder |
| Maximum Classifier Discrepancy (MCD) | Two classifiers whose disagreement on target data is maximized and then minimized by the encoder, pushing target features away from decision boundaries |
| Image/signal translation (CycleGAN-style) | Translate source samples to look like target samples (or the reverse) without paired data, used in sim-to-real |
| Self-training with pseudo-labels | Label confident target samples with the current model and train on them |

#### Risks of Alignment

- **Class-conditional misalignment**: marginal alignment can map one class in the source onto a different class in the target, especially when class proportions differ (label shift). A model can achieve perfect domain confusion while swapping classes.
- **Information loss**: forcing invariance can discard features that matter for the target task. The bound above shows target error also depends on how well one hypothesis can fit both domains.
- **Training instability**: min-max training can oscillate. Use a $\lambda$ ramp, gradient clipping, a modest domain-head capacity, and early stopping based on validation data.
- **No target labels for model selection**: stopping and tuning without target labels are the central difficulty (see the evaluation section).

### Label-Set Mismatch: Partial, Open-Set, and Universal Adaptation

CPS rarely has identical fault catalogs across domains.

| Scenario | Description | CPS example | Handling |
| --- | --- | --- | --- |
| Closed-set DA | Same classes in both domains | Same fault types across two identical machines | Standard DA |
| Partial DA | Target classes are a subset of source classes | A new machine only exhibits two of the source's six fault types | Down-weight source classes absent from the target (class-level weights from the average predicted target class distribution) |
| Open-set DA | Target has classes unseen in the source | New failure mode at the new site | Add an "unknown" class, use rejection or threshold on confidence, anomaly-aware alignment that excludes suspected unknowns |
| Universal DA | Overlap unknown in advance | Fleet-wide deployment | Combine uncertainty-based rejection with alignment of the common classes |

Aligning all target data to all source classes in the partial and open-set cases forces unrelated samples together and causes negative transfer. A model deployed on safety-relevant equipment should have a mechanism to say "this is not a fault I recognize."

### Test-Time and Source-Free Adaptation

When source data is unavailable (confidentiality, storage) or the target distribution keeps changing, adapt the deployed model on the unlabeled target stream.

- **BN statistics adaptation**: the AdaBN approach above, applied continuously with a moving average.
- **TENT** (test-time entropy minimization) updates only the normalization layers' affine parameters to minimize the prediction entropy on incoming batches:

$$\mathcal{L}_{\text{ent}} = -\sum_{c} \hat p_c(x)\,\log \hat p_c(x)$$

- **SHOT** and related source-free methods freeze the classifier head and adapt the encoder using information maximization (confident, class-balanced predictions) and pseudo-labels.

Reliable use requires guardrails:

- Entropy minimization rewards confident predictions, whether or not they are correct. On shifted data, early errors become self-reinforcing (confirmation bias), and a model can collapse to predicting a single class.
- A fault that is present in the stream will be adapted *into* the "normal" statistics. Gate adaptation using an independent anomaly or health indicator, adapt only during periods confirmed healthy or representative, and cap the adaptation rate.
- Keep the last known-good model and revert if monitoring shows degraded behavior.

### Multi-Source Adaptation and Domain Generalization

When several labeled source domains exist (many machines, many plants), they can be used jointly.

- **Multi-source DA** combines sources, often weighting each source by its similarity to the target, and aligning each source to the target. Pooling dissimilar sources without weighting can hurt.
- **Domain generalization (DG)** trains for target domains that are not seen at all during training, a common requirement when a model ships to many sites. Approaches include:
  - Training on pooled sources with strong, physically motivated augmentation and domain randomization.
  - Learning features whose predictive relationship with the label is stable across sources (Invariant Risk Minimization, risk extrapolation).
  - Worst-group optimization (group distributionally robust optimization), which minimizes the loss on the worst source domain instead of the average.
  - Style or statistics mixing across domains (feature-statistics perturbation).
- **Evaluation for DG**: leave-one-domain-out (leave-one-machine-out, leave-one-plant-out), with the held-out domain never used for any decision. Report the distribution of scores across held-out domains, not just the mean.

### Simulation-to-Reality Transfer

Simulators and digital twins can generate abundant labeled data for fault scenarios that are dangerous or rare in practice, but a simulator is never the real system.

| Technique | Idea | Notes |
| --- | --- | --- |
| Domain randomization | Randomize simulator parameters (masses, friction, stiffness, delays, noise level, sensor bias) widely so reality falls within the training distribution | Needs physically sensible ranges. Excess randomization makes the task harder or removes signal |
| System identification and calibration | Fit simulator parameters to real data to shrink the gap | Reduces gap for modeled effects only |
| Residual (hybrid) learning | Keep the physics model, learn only the discrepancy from real data | Smaller learning problem, interpretable |
| Fine-tuning on a small real set | Pretrain on simulation, adapt on real data | Often the most dependable option |
| Adversarial adaptation / signal translation | Make simulated data statistically resemble real data | Needs unlabeled real data, check for artifacts and label drift |
| Noise and sensor-model injection | Add measured sensor noise, quantization, latency, and dropouts to simulated signals | Cheap, and addresses part of the gap |

A model trained and tested only in simulation says little about performance on hardware. The final test set must be real data from units not used for calibration or adaptation.

### Heterogeneous Transfer: Different Sensors and Sampling Rates

When source and target measure different channels or at different rates, direct weight transfer fails. Options:

- **Sensor-agnostic representations**: engineered features with consistent physical meaning across hardware, such as order-tracked spectra, envelope-spectrum energy at kinematic fault frequencies, band energies on a normalized frequency axis, or physical residuals.
- **Resampling and band-limiting** to a common effective rate, taking care that the fault-related band lies below the lowest Nyquist frequency.
- **Channel-independent models**: process each channel with shared weights and aggregate, so the number and order of channels can change.
- **Shared latent spaces** learned from paired or unpaired data with alignment losses, when a subset of sensors overlaps.
- **Masking-based pretraining** that teaches the model to cope with missing channels.

### Transfer in Prognostics and Degradation Modeling

Remaining useful life (RUL) prediction faces strong shift: units degrade differently, operating conditions vary, and run-to-failure data is scarce. Turbofan degradation benchmarks (C-MAPSS) comprise subsets that differ in operating conditions and in fault modes, so transferring between subsets is a common experiment. Practical points:

- Normalize sensor readings per operating condition before transfer. Otherwise operating-condition shift swamps degradation signals.
- Degradation *shapes* may transfer better than absolute levels. Health-indicator trajectories scaled to a common range often generalize across units.
- Fine-tune on the early portion of the target unit's life (the only part observable in advance), and evaluate on the later portion, since adapting on data from near end of life would leak the outcome.
- Target-domain RUL labels are unavailable until failure. This makes unsupervised DA and semi-supervised methods especially relevant, along with physics-based degradation models whose parameters are updated online.

### Evaluating Transfer and Domain Adaptation

#### Baselines and Reporting

| Reference | Meaning |
| --- | --- |
| Source-only | Train on source, apply to target unchanged. The "no adaptation" floor |
| Target-only | Train from scratch on the labeled target data available. The fair competitor when some target labels exist |
| Transfer / DA method | Candidate technique |
| Oracle (target supervised) | Train on abundant labeled target data. The ceiling, usually unavailable in practice |

Report:

$$\text{Transfer gain} = M_{\text{transfer}} - M_{\text{target-only}}$$

where $M$ is a metric appropriate to the task, such as PR-AUC for rare faults, with results across **units** (not just pooled windows), and with uncertainty (intervals computed by resampling units, not individual windows). **Negative transfer** occurs when this gain is negative, or when the method underperforms source-only.

#### Learning Curves Over Target Label Budget

Transfer benefit is largest when target labels are scarce and fades as they grow. Plot performance against the number of labeled target samples for target-only, source-only, and transfer methods. The curves reveal the label budget below which transfer pays off, and whether a transfer method is hurting at larger budgets.

```python
import numpy as np

def stratified_subsample(y, n_per_class, rng):
    idx = []
    for c in np.unique(y):
        cls_idx = np.where(y == c)[0]
        idx.append(rng.choice(cls_idx, size=min(n_per_class, len(cls_idx)), replace=False))
    return np.concatenate(idx)

def target_label_sweep(fit_target_only, fit_transfer, X_t, y_t, X_test, y_test,
                       metric, per_class_sizes=(2, 5, 10, 25, 50), seeds=range(5)):
    """fit_* take (X, y) and return a fitted model with predict_proba. Returns a list of result rows."""
    rows = []
    for n in per_class_sizes:
        for s in seeds:
            rng = np.random.default_rng(s)
            idx = stratified_subsample(y_t, n, rng)
            for name, fit in (("target_only", fit_target_only), ("transfer", fit_transfer)):
                model = fit(X_t[idx], y_t[idx])
                score = metric(y_test, model.predict_proba(X_test)[:, 1])
                rows.append({"method": name, "n_per_class": n, "seed": s, "score": score})
    return rows
```

Windows from the same event are strongly correlated, so draw labeled target subsets by event, unit, or time block, not by individual window. Otherwise the apparent label budget is far larger than the real one.

#### Model Selection Without Target Labels

In unsupervised DA the usual practice of tuning on target accuracy is unavailable, and using target test labels for tuning is leakage. Options:

- **Source validation accuracy**: a weak proxy, since it ignores shift.
- **Importance-weighted cross-validation (IWCV)**: compute validation loss on source samples weighted by $w(x)$, so it estimates target risk under covariate shift.
- **Deep Embedded Validation (DEV)** refines importance weighting with a control variate to reduce variance.
- **Reverse validation**: train a model on pseudo-labeled target data, apply it back to the source, and check source accuracy.
- **A small labeled target validation set** (even tens of events) is often the most trustworthy option. It must be disjoint from the final test set.
- **Unsupervised proxies** such as target prediction entropy or domain-classifier accuracy are only indirectly related to correctness. Do not use them as the sole criterion.

#### Protocol and Leakage

- In **transductive** unsupervised DA, unlabeled target windows used for adaptation may include the windows you later evaluate. This is legitimate only if deployment would also let you adapt on that data. For a deployment-realistic estimate, adapt on an earlier target period and test on a later one.
- Keep target **units** used for final testing separate from units used for tuning, label selection, and early stopping.
- Do not compute normalization, alignment, or importance-weight models on test-period data that would not exist at adaptation time.
- Check calibration after adaptation: predicted probabilities often degrade under shift and with alignment, so recalibrate on a labeled target validation set where possible and re-evaluate the decision threshold.

### Deployment Considerations

- **Adaptation data hygiene**: screen target data with an anomaly detector and maintenance records before using it to compute statistics or adapt. Fault-contaminated adaptation data teaches the model that faults are normal.
- **Safe adaptation loops**: bound the change per update, require a minimum amount of data, keep a rollback model, and alert when adaptation moves parameters or statistics further than a set tolerance.
- **Monitoring**: track input-feature drift, prediction distribution, and alarm rate per unit, so that re-adaptation or retraining is triggered by evidence.
- **Fleet architecture**: a shared backbone with per-unit lightweight components (normalization statistics, adapters, calibration layers) lets one model serve many units cheaply, and reduces storage and update cost on edge devices.
- **Federated transfer**: where raw data cannot leave a site, share model updates or source-free models instead of data, noting that heterogeneous sites bring their own distribution shifts and that updates can leak information.
- **Versioning and reproducibility**: record which source data, checkpoint, and adaptation data produced each deployed model.

### Recommended Workflow

1. Define the shift: what differs between source and target (units, conditions, sensors, simulation, time) and what the label sets are.
2. Quantify it with per-feature statistics, domain-classifier accuracy, and MMD, and check class proportions where labels exist.
3. Fix the evaluation: unit-level holdout, a deployment-realistic time split, and source-only and target-only baselines.
4. Apply per-unit normalization and a pretrained encoder with AdaBN.
5. If labels exist in the target, fine-tune progressively (head, then top layers, then more if data allows), and compare against target-only.
6. If no target labels exist, try importance weighting and CORAL for simple shift, and adversarial or discrepancy-based alignment for complex deep-feature shift, with checks for class-conditional misalignment.
7. Handle label-set mismatch explicitly with partial or open-set methods and an "unknown" option.
8. Select models with a small labeled target validation set where possible, otherwise with importance-weighted validation, and never with test labels.
9. Recalibrate probabilities and thresholds on target validation data.
10. Deploy with guarded adaptation, drift monitoring, and rollback.

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| No source-only or target-only baseline | Gains cannot be interpreted | Always report both, plus the label-budget sweep |
| Aligning marginals under label shift | Classes swapped or merged in the target | Estimate and correct class proportions, use class-conditional alignment cautiously |
| Importance weights with poor overlap | Exploding weights, tiny effective sample size | Clip weights, restrict to overlapping regions, collect target-like source data |
| Adapting on fault-contaminated data | Faults absorbed into "normal" statistics | Screen adaptation data, use healthy periods, gate adaptation |
| Tuning on target test labels | Optimistic target performance | Separate target validation set, importance-weighted validation |
| Random window splits within target units | Inflated target performance | Split by unit and time, draw label subsets by event |
| Frozen layers in training mode | BN statistics silently drift | Put frozen modules in evaluation mode every epoch |
| Optimizer not rebuilt after unfreezing | New layers never train | Rebuild the optimizer at each stage |
| Large learning rate when fine-tuning | Source knowledge destroyed (forgetting) | Discriminative rates, L2-SP, early stopping |
| Pooling dissimilar sources | Worse than the best single source | Weight sources by similarity, or choose a subset |
| Simulation-only validation | Strong in simulation, weak on hardware | Real held-out test units |
| Entropy-minimization collapse | Predictions converge to one class | Class-balance regularization, adapt only normalization parameters, limit steps |
| Ignoring concept shift | No method closes the gap | Diagnose conditional shift with a few target labels, then collect target labels or change features |
| Per-unit normalization erasing the signal | Faults tied to absolute level are missed | Ablate, and keep absolute-level features alongside normalized ones |
| Treating alignment metrics as accuracy | Low MMD assumed to mean good transfer | Measure task performance on target-labeled validation data |

**Conclusion**

Transfer learning and domain adaptation turn the unavoidable heterogeneity of CPS data from a barrier into something manageable. Begin by measuring the shift and by using cheap, robust steps: per-unit normalization, pretrained encoders with careful fine-tuning, and re-estimated normalization statistics. Move to importance weighting, statistical alignment, or adversarial training only when diagnostics show a shift they can address and when evaluation against source-only and target-only baselines confirms a gain. Be explicit about label-set mismatch, protect adaptation from fault-contaminated data, select models without touching test labels, and evaluate on held-out units in a deployment-realistic time order. Done this way, a model trained where data is plentiful can serve new machines, plants, and conditions with far fewer labels, and with explicit safeguards against negative transfer.

**Related Topics**

- Self-supervised and contrastive pretraining for sensor time series
- Few-shot learning and meta-learning for new machines and fault types
- Domain generalization and invariant representation learning
- Physics-informed and hybrid (gray-box) models for transfer
- Digital twins and sim-to-real validation
- Concept drift detection and continual learning
- Federated learning for multi-site industrial data
- Open-set recognition and out-of-distribution detection for fault diagnosis
- Probability calibration under distribution shift
- Time-series foundation models and parameter-efficient fine-tuning
- Prognostics and remaining useful life estimation across operating conditions
- Optimal transport methods for domain alignment