## Self-Supervised and Foundation Models for Time Series


Industrial cyber-physical systems (CPS) produce huge volumes of **unlabeled** sensor streams (temperature, vibration, current, pressure, flow) but very few labeled events such as confirmed faults. Two ideas address this imbalance:

1. **Self-supervised learning (SSL)** creates training signals from the data itself, so no human labels are needed.
2. **Foundation models** are pretrained once on large, diverse corpora and then adapted cheaply to many tasks. Time series foundation models (TSFMs) are pretrained models that forecast, classify, impute, and detect anomalies without needing a separate model for every dataset or industry. [aimultiple](https://aimultiple.com/time-series-foundation-models)

The field moves quickly, and this reference reflects the landscape as of October 24, 2026. Licenses, version numbers, and benchmark rankings change often and should be re-checked before any production decision.

---

### 1. Learning Roadmap and Prerequisites

We need the prerequisites first because every design choice in a time series foundation model (patching, scaling, quantile heads, attention masks) is a response to one of these basics. If one of them is shaky, the later material will feel arbitrary.

| Prerequisite | Why it comes first | 30-second refresher |
| --- | --- | --- |
| Time series and sampling | Foundation models assume a regular time grid; irregular data must be resampled | A series is $y_1,\dots,y_T$ sampled at a fixed interval. A pump temperature read every 10 s gives 8,640 points per day. |
| Supervised vs. self-supervised learning | SSL is the engine behind pretraining | Supervised learning needs human labels; SSL builds labels from the data (hide a piece, predict it). |
| Self-attention and Transformers | Nearly every TSFM backbone is a Transformer | Each token weighs every other token: $\mathrm{Attn}(Q,K,V)=\mathrm{softmax}\left(\frac{QK^\top}{\sqrt{d_k}}\right)V$ |
| Tokens and patches | Decides what the model "sees" | A token is one input unit; a patch is a short window of consecutive values treated as one token. |
| Normalization | Lets one model handle bar, °C, and RPM | Rescale each series (subtract mean, divide by std or mean-absolute value), then undo the scaling on outputs. |
| Quantiles and pinball loss | Modern TSFMs output uncertainty, not just a single number | The 0.9-quantile is the value the series stays under 90% of the time. |
| Forecast metrics | Needed to judge claims honestly | MASE (scaled error), WQL/CRPS (probabilistic error), interval coverage. |
| Zero-shot / in-context / fine-tuning | Defines how pretrained models are used | Zero-shot: no weight updates. Fine-tuning: update some or all weights. |

**Learning arc:** SSL pretext tasks → scaling pretraining across many series → foundation model design space → adaptation strategies → industrial deployment and governance.

---

### 2. Why Industrial Systems Need These Models

- **Label scarcity:** Failures are rare and expensive; a plant may have thousands of sensors and a handful of labeled breakdowns.
- **Cold start:** A newly commissioned machine has days of history, not years. A model pretrained on many series can forecast it immediately.
- **Heterogeneity:** One site may contain thousands of distinct sensor types and sampling rates. Training and maintaining a model per sensor does not scale.
- **Drift and regime changes:** Product changes, maintenance, and seasonal load shift the data. Pretrained models start from broad temporal knowledge and often need less retraining.
- **Uncertainty needs:** Maintenance planning and energy purchasing need prediction intervals, not single numbers.

**Example:** A plant has 5,000 temperature and current sensors. A classical workflow fits an ARIMA or exponential-smoothing model per sensor and re-tunes it as behavior drifts. A foundation-model workflow sends each sensor's recent history to one shared pretrained model and gets quantile forecasts back. Per-sensor tuning disappears, and the main remaining work is validation and monitoring.

---

### 3. Self-Supervised Learning

#### 3.1 Core Idea (Concrete First)

Take ten consecutive temperature readings and hide three of them. Train a network to fill in the hidden values from the visible ones. No human labeled anything, because the hidden readings are the answer key. To fill the gaps well, the network must learn daily cycles, drifts, and typical noise. Those learned regularities form a representation that can later be reused for fault classification or forecasting.

The hide-and-predict task is the **pretext task**. The useful by-product is the learned **representation** (an embedding vector summarizing a window of data).

#### 3.2 Families of Pretext Tasks

```mermaid
flowchart TD
    SSL["Self-supervised pretext tasks"] --> GEN["Generative"]
    SSL --> CON["Contrastive"]
    SSL --> HYB["Hybrid and consistency"]
    GEN --> G1["Masked patch reconstruction: TST, PatchTST SSL, MOMENT, SimMTM"]
    GEN --> G2["Next-patch forecasting: TimesFM, Moirai 2.0, Toto"]
    CON --> C1["Instance contrast: SimCLR-style NT-Xent"]
    CON --> C2["Temporal and hierarchical: TS2Vec, TS-TCC, CPC"]
    HYB --> H1["Time-frequency consistency: TF-C"]
    HYB --> H2["Reconstruction plus contrast"]
```

#### 3.3 Masked Reconstruction

Split a normalized series into patches, replace a random subset $M$ of patches with a learnable mask token, and train the model to reconstruct the hidden patches:

$$\mathcal{L}_{\text{MAE}}=\frac{1}{|M|}\sum_{i\in M}\left\|x_i-\hat{x}_i\right\|_2^2$$

Key design choices:

- **Patching** groups $P$ consecutive samples into one token. A 512-step series with $P=32$ yields 16 tokens. Self-attention cost scales with the square of the token count, so the number of attention pairs falls from $512^2=262{,}144$ to $16^2=256$, a 1,024× reduction. Patches also give each token local shape information (a short waveform) rather than a single number.
- **Mask ratio:** Time series are smooth and redundant, so a very low ratio can be solved by simple interpolation. Moderate-to-high ratios force the model to learn longer-range structure. The best value is data-dependent and should be tuned.
- **Instance normalization** (per-window standardization, as in RevIN) removes scale and offset so the model learns shape, not units: $\hat{x}=\gamma\frac{x-\mu}{\sqrt{\sigma^2+\epsilon}}+\beta$.
- **Channel independence** (as popularized by PatchTST) treats each sensor channel as its own sequence sharing the same weights. This is simple and robust, but it ignores cross-sensor relationships unless the architecture adds them.

#### 3.4 Contrastive Learning

Contrastive methods pull together embeddings of two **views** of the same underlying signal (positives) and push apart embeddings of different signals (negatives). The common objective, NT-Xent/InfoNCE, is:

$$\ell_i=-\log\frac{\exp\left(\mathrm{sim}(z_i,z_i^{+})/\tau\right)}{\sum_{k\neq i}\exp\left(\mathrm{sim}(z_i,z_k)/\tau\right)}$$

where $\mathrm{sim}$ is cosine similarity and $\tau$ is a temperature.

Representative methods:

- **CPC:** predicts future latent states and contrasts them against negatives.
- **TS2Vec:** contrasts representations hierarchically (at multiple temporal scales) using overlapping random crops and timestamp masking, yielding a representation per timestamp.
- **TS-TCC:** uses weak and strong augmentations with temporal and contextual contrasting.
- **TF-C:** requires the time-domain and frequency-domain embeddings of the same sample to be consistent in a shared latent space.

**Augmentations are where industrial data bites back.** Augmentations that are harmless for images can destroy physical meaning in sensor data:

| Augmentation | Effect | Industrial risk |
| --- | --- | --- |
| Jitter (noise) | Adds Gaussian noise | Low if below sensor resolution; can mask small fault signatures if too strong |
| Scaling | Multiplies amplitude | **High:** amplitude often encodes severity (e.g., vibration RMS) |
| Permutation / segment shuffle | Reorders segments | **High** for ordered processes such as batch phases |
| Time warping | Stretches or compresses time | **High** for rotating machinery: it shifts the fundamental frequency |
| Random window crop (no resize) | Sub-window views | Low to moderate: windows should cover at least one process cycle |
| Masking / dropout | Zeros some timestamps | Low: resembles real sensor dropouts |
| Frequency perturbation | Alters spectral components | Moderate: keep fault-relevant bands intact |

#### 3.5 Forecasting as the Bridge to Foundation Models

Predicting the next patch from past patches is itself a self-supervised task, since the "label" is the future of the same series. This autoregressive pretext task is used by several decoder-only foundation models. Foundation models are therefore best understood as SSL (or SSL-like training) at very large scale, plus mechanisms for broad adaptation.

#### 3.6 Evaluating Learned Representations

- **Linear probe:** freeze the encoder and train only a linear classifier on embeddings. This measures representation quality directly.
- **kNN / clustering:** check whether similar machine states cluster together.
- **Label-efficiency curve:** compare performance with 1%, 10%, and 100% of labels against a supervised-from-scratch baseline.
- **Control baseline:** always compare against a **randomly initialized** encoder with the same architecture. Random encoders can be surprisingly strong, so this guards against false claims of learning.

#### 3.7 Worked Example: Masked Patch Autoencoder (PyTorch)

This is a minimal, self-contained pretraining run on synthetic multi-frequency signals.

```python
import math
import torch
import torch.nn as nn
import torch.nn.functional as F

torch.manual_seed(0)

def make_signals(n_series=2048, length=256):
    t = torch.arange(length).float()
    freq = torch.empty(n_series, 1).uniform_(0.01, 0.12)
    phase = torch.empty(n_series, 1).uniform_(0, 2 * math.pi)
    amp = torch.empty(n_series, 1).uniform_(0.5, 2.0)
    slope = torch.empty(n_series, 1).uniform_(-0.002, 0.002)
    x = amp * torch.sin(2 * math.pi * freq * t + phase) + slope * t
    return x + 0.1 * torch.randn(n_series, length)

class PatchMAE(nn.Module):
    def __init__(self, patch_len=16, n_patches=16, d_model=64, n_heads=4, depth=3, mask_ratio=0.4):
        super().__init__()
        self.patch_len, self.mask_ratio = patch_len, mask_ratio
        self.embed = nn.Linear(patch_len, d_model)
        self.pos = nn.Parameter(torch.zeros(1, n_patches, d_model))
        self.mask_token = nn.Parameter(torch.zeros(1, 1, d_model))
        layer = nn.TransformerEncoderLayer(d_model, n_heads, 4 * d_model, 0.1,
                                           batch_first=True, norm_first=True)
        self.encoder = nn.TransformerEncoder(layer, depth, enable_nested_tensor=False)
        self.head = nn.Linear(d_model, patch_len)
        nn.init.trunc_normal_(self.pos, std=0.02)
        nn.init.trunc_normal_(self.mask_token, std=0.02)

    def _patches(self, x):
        # instance normalisation: shape only, no units
        x = (x - x.mean(1, keepdim=True)) / (x.std(1, keepdim=True) + 1e-5)
        B, L = x.shape
        P = L // self.patch_len
        return x[:, : P * self.patch_len].reshape(B, P, self.patch_len)

    def forward(self, x):
        patches = self._patches(x)
        B, P, _ = patches.shape
        tokens = self.embed(patches)
        ids = torch.rand(B, P, device=x.device).argsort(dim=1)[:, : int(self.mask_ratio * P)]
        mask = torch.zeros(B, P, dtype=torch.bool, device=x.device)
        mask.scatter_(1, ids, torch.ones_like(ids, dtype=torch.bool))
        tokens = torch.where(mask.unsqueeze(-1), self.mask_token.expand(B, P, -1), tokens)
        z = self.encoder(tokens + self.pos[:, :P])
        return F.mse_loss(self.head(z)[mask], patches[mask])   # loss on hidden patches only

    @torch.no_grad()
    def encode(self, x):
        patches = self._patches(x)
        z = self.encoder(self.embed(patches) + self.pos[:, : patches.size(1)])
        return z.mean(dim=1)                                    # (B, d_model) embedding

data = make_signals()
model = PatchMAE()
opt = torch.optim.AdamW(model.parameters(), lr=1e-3, weight_decay=1e-2)

for epoch in range(20):
    model.train()
    perm = torch.randperm(data.size(0))
    total = 0.0
    for i in range(0, data.size(0), 128):
        batch = data[perm[i:i + 128]]
        loss = model(batch)
        opt.zero_grad()
        loss.backward()
        opt.step()
        total += loss.item() * batch.size(0)
    print(f"epoch {epoch + 1:02d}  masked-patch MSE {total / data.size(0):.4f}")
```

**Output:** The masked-patch MSE should trend downward over epochs. Exact values vary with seed, hardware, and library version.

**Linear probe with a random-init control:**

```python
from sklearn.linear_model import LogisticRegression
from sklearn.model_selection import train_test_split

def make_labeled(n=800, length=256):
    x = make_signals(n, length)
    y = (torch.rand(n) < 0.5).long()
    fault = torch.zeros(n, length)
    fault[:, ::32] = 1.5                       # periodic impulses: synthetic "bearing defect"
    return x + y.unsqueeze(1) * fault, y

x, y = make_labeled()
for name, enc in [("pretrained", model.eval()), ("random init", PatchMAE().eval())]:
    feats = enc.encode(x).numpy()
    Xtr, Xte, ytr, yte = train_test_split(feats, y.numpy(), test_size=0.5,
                                          random_state=0, stratify=y.numpy())
    clf = LogisticRegression(max_iter=1000).fit(Xtr, ytr)
    print(f"{name:12s} probe accuracy: {clf.score(Xte, yte):.3f}")
```

This exercise demonstrates the workflow. The outcome depends on training length and seed, so the comparison between pretrained and random-init encoders is the quantity of interest, not any single accuracy figure.

**Contrastive building blocks:**

```python
def nt_xent(z1, z2, tau=0.2):
    z1, z2 = F.normalize(z1, dim=1), F.normalize(z2, dim=1)
    z = torch.cat([z1, z2], dim=0)                      # (2B, D)
    sim = z @ z.t() / tau
    sim.fill_diagonal_(float("-inf"))                   # exclude self-similarity
    B = z1.size(0)
    targets = torch.cat([torch.arange(B, 2 * B), torch.arange(0, B)]).to(z.device)
    return F.cross_entropy(sim, targets)

def jitter(x, sigma=0.03):
    return x + sigma * torch.randn_like(x)

def random_window(x, win=192):                          # crop without resizing: preserves frequencies
    s = torch.randint(0, x.size(1) - win + 1, (1,)).item()
    return x[:, s:s + win]

# One training step, assuming `encoder` maps (B, L) -> (B, D) and is trainable:
# z1 = encoder(jitter(random_window(batch)))
# z2 = encoder(jitter(random_window(batch)))
# loss = nt_xent(z1, z2, tau=0.2)
```

**Checkpoint 1 (answer before moving on; answers are at the end):**

1. Why does masked reconstruction need no human labels?
2. Why is time warping a risky augmentation for a gearbox vibration signal?
3. Compute the pinball loss $\rho_\tau(y,q)=\max\left(\tau(y-q),(\tau-1)(y-q)\right)$ for $\tau=0.9$, $y=10$ with a predicted quantile of $q=8$, then with $q=12$. What does the asymmetry mean?

---

### 4. Foundation Models for Time Series

#### 4.1 Lineage

1. **Per-series statistical models** (ARIMA, ETS): one fit per series, strong on short, clean data.
2. **Global deep models** (trained per dataset): share weights across series in one dataset but must be retrained for each new dataset.
3. **Pretrained foundation models:** trained once on a broad corpus, applied zero-shot or lightly adapted to new datasets.

#### 4.2 The Pretrain-then-Adapt Pipeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 250" width="100%" role="img" aria-label="Pretrain-then-adapt pipeline for time series foundation models (svg_diagram)">
<title>Pretrain-then-Adapt Pipeline (svg_diagram)</title>
<rect x="0" y="0" width="900" height="250" rx="10" fill="#ffffff" stroke="#cfd8dc" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#102027">Pretrain-then-Adapt Pipeline (svg_diagram)</text>
<rect x="15" y="50" width="150" height="130" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="1.5" />
<text x="90" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#102027">Unlabeled data</text>
<text x="90" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">SCADA / historian logs</text>
<text x="90" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Public corpora</text>
<text x="90" y="146" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Synthetic series</text>
<rect x="195" y="50" width="150" height="130" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="270" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#102027">Pretraining</text>
<text x="270" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Masked reconstruction</text>
<text x="270" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Contrastive learning</text>
<text x="270" y="146" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Next-patch quantiles</text>
<rect x="375" y="50" width="150" height="130" rx="8" fill="#fff3e0" stroke="#ef6c00" stroke-width="1.5" />
<text x="450" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#102027">Foundation model</text>
<text x="450" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Patch tokenizer</text>
<text x="450" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Transformer backbone</text>
<text x="450" y="146" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Quantile / embed heads</text>
<rect x="555" y="50" width="150" height="130" rx="8" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="1.5" />
<text x="630" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#102027">Adaptation</text>
<text x="630" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Zero-shot</text>
<text x="630" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">In-context learning</text>
<text x="630" y="146" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Probe / LoRA / full FT</text>
<rect x="735" y="50" width="150" height="130" rx="8" fill="#ffebee" stroke="#c62828" stroke-width="1.5" />
<text x="810" y="75" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#102027">Industrial tasks</text>
<text x="810" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Forecasting</text>
<text x="810" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Anomaly detection</text>
<text x="810" y="146" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Classification, RUL</text>
<text x="810" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Imputation</text>
<line x1="166" y1="115" x2="194" y2="115" stroke="#37474f" stroke-width="2" marker-end="url(#ah)" />
<line x1="346" y1="115" x2="374" y2="115" stroke="#37474f" stroke-width="2" marker-end="url(#ah)" />
<line x1="526" y1="115" x2="554" y2="115" stroke="#37474f" stroke-width="2" marker-end="url(#ah)" />
<line x1="706" y1="115" x2="734" y2="115" stroke="#37474f" stroke-width="2" marker-end="url(#ah)" />
<text x="450" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Label scarcity is addressed upstream: pretraining uses unlabeled data.</text>
<text x="450" y="234" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#102027">Labels, if any, are needed only during adaptation.</text>
</svg>

#### 4.3 The Design Space

**Tokenization and scaling.**

- *Binning (original Chronos):* scale each series by the mean of its absolute values, then quantize scaled values into a discrete vocabulary and train a language-model-style network with cross-entropy.
- *Patching (TimesFM, Moirai, Chronos-Bolt, Chronos-2, Toto):* feed continuous patches through a learned linear or residual embedding.

**Worked example (mean scaling):** For the context $[10,12,11,40]$, the scale is $s=\frac{10+12+11+40}{4}=18.25$. The scaled values are approximately $[0.548,\,0.658,\,0.603,\,2.192]$. A bearing temperature in °C and a pressure in bar both become dimensionless shapes, and the model multiplies by $s$ at the end to return to original units. The outlier (40) stays moderate after scaling because the scale is the mean absolute value rather than the maximum.

**Backbone.**

| Backbone | Typical members | Property |
| --- | --- | --- |
| Encoder-only | Chronos-2, MOMENT, Moirai 1.x | Bidirectional context; natural for masked training and direct multi-step output |
| Decoder-only | TimesFM, Moirai 2.0, Toto, Lag-Llama, Timer | Causal; trained by next-patch prediction |
| Encoder–decoder | Original Chronos (T5), Chronos-Bolt | Inherited from language-model architectures |
| MLP-mixer based | IBM Tiny Time Mixers (TTM) | Very small models, CPU-friendly |

**Output head.** Quantile heads trained with pinball loss are now dominant. The original Chronos used categorical tokens, Moirai 1.x used mixture distributions, and Lag-Llama used a Student-t head. Toto 2.0 replaced the Student-t mixture head of Toto 1.0 with a quantile head. Moirai 2.0 likewise dropped mixture-distribution outputs in favor of a quantile loss. [emergentmind](https://www.emergentmind.com/topics/toto-2-0)[arxiv](https://arxiv.org/pdf/2511.11698v3)

The pinball loss and its link to the CRPS (continuous ranked probability score) are:

$$\rho_\tau(y,q)=\max\left(\tau(y-q),(\tau-1)(y-q)\right),\qquad \mathrm{CRPS}\approx\frac{2}{K}\sum_{k=1}^{K}\rho_{\tau_k}(y,\hat q_{\tau_k})$$

**Worked example:** with $\tau=0.9$ and $y=10$, a predicted quantile $q=8$ (too low) costs $0.9\times2=1.8$, while $q=12$ (too high) costs only $0.1\times2=0.2$. The asymmetry is how the model learns that the 0.9-quantile should sit above most outcomes. Independently trained quantile outputs can cross (for instance, $\hat q_{0.9}<\hat q_{0.5}$), and a common remedy is to sort the quantiles at inference.

**Multivariate handling.**

| Approach | How | Consequence |
| --- | --- | --- |
| Channel-independent | Forecast each variate separately with shared weights | Simple, scalable; ignores cross-sensor dependencies. In one benchmark, univariate models were applied by flattening multivariate data into independent univariate sequences. |
| Variate-aware attention | Extra attention across variates | Captures sensor coupling. Toto 2.0 alternates attention over time and over variates. TimesFM 3.0 uses variate attention. |
| Group attention | Attention across series in a group at each patch index, controlled by group IDs | Covers multivariate, covariates, and cross-learning in one mechanism (Chronos-2) [It's TIME: Towards the Next Generation of Time Series Forecasting Benchmarks +2](https://arxiv.org/pdf/2602.12147) |

**Decoding.** *Autoregressive* models predict a patch, append it to the context, and repeat. A 96-step horizon with 32-step output patches needs 3 rollouts, and errors can compound. *Direct multi-step* models emit the whole horizon at once. Moirai 2.0 pairs quantile forecasting with multi-token prediction. [arxiv](https://arxiv.org/abs/2511.11698v1)

**Pretraining data.** Real corpora (energy, traffic, retail, cloud metrics, web traffic) are mixed with synthetic series. Chronos-2 acquired its general multivariate capability by training on synthetic datasets that impose varied multivariate structures on univariate series. Toto 2.0 base models were pretrained on internal observability metrics plus synthetic data, with no public time series. [awesomepapers](https://awesomepapers.io/large-language-models/publications/ansari2025chronos)[emergentmind](https://www.emergentmind.com/topics/toto-2-0)

A simplified analogue of Chronos's KernelSynth idea (random Gaussian-process kernels combined by addition or multiplication) is useful for generating domain-flavored synthetic pretraining data. This is an illustrative sketch, not the official implementation.

```python
import numpy as np

def rbf(t, ls):
    return np.exp(-0.5 * (t[:, None] - t[None, :]) ** 2 / ls ** 2)

def periodic(t, p, ls):
    return np.exp(-2 * np.sin(np.pi * np.abs(t[:, None] - t[None, :]) / p) ** 2 / ls ** 2)

def linear(t, c):
    return (t[:, None] - c) * (t[None, :] - c) * 1e-4

def kernel_synth(length=256, rng=None):
    rng = rng or np.random.default_rng()
    t = np.arange(length, dtype=float)
    bank = [
        lambda: rbf(t, rng.uniform(5, 60)),
        lambda: periodic(t, rng.choice([12, 24, 48, 96]), rng.uniform(0.5, 2.0)),
        lambda: linear(t, rng.uniform(0, length)),
    ]
    K = bank[rng.integers(len(bank))]()
    for _ in range(rng.integers(1, 4)):
        other = bank[rng.integers(len(bank))]()
        K = K + other if rng.random() < 0.5 else K * other   # sums and products of PSD kernels stay PSD
    K += 1e-4 * np.eye(length)                               # jitter for numerical stability
    return np.linalg.cholesky(K) @ rng.standard_normal(length)

series = np.stack([kernel_synth(rng=np.random.default_rng(i)) for i in range(5)])
print(series.shape)   # (5, 256)
```

#### 4.4 Model Landscape (as of October 24, 2026)

| Model | Org | Backbone | Output | Multivariate / covariates | Notes |
| --- | --- | --- | --- | --- | --- |
| Chronos / Chronos-Bolt | Amazon | T5-family; Bolt is patch-based | Tokens (Chronos); direct quantiles (Bolt) | Univariate natively | Bolt is a faster patch-based variant |
| Chronos-2 | Amazon | Encoder-only | Quantiles | Native, with group attention | Zero-shot with covariates |
| TimesFM 1.x–2.5 | Google | Decoder-only, patched | Point + quantiles | Univariate | 2.5 weights remain permissively licensed |
| TimesFM 3.0 | Google | Stacked mixing Transformer with variate attention | Point + 9 quantiles | Native multivariate and covariates | Non-commercial weights license |
| Moirai 1.x / 2.0 | Salesforce | Masked encoder (1.x) / decoder-only (2.0) | Mixture (1.x) / quantiles (2.0) | Any-variate attention (1.x) | Pretrained on LOTSA (1.x) |
| Toto 1.0 / 2.0 | Datadog | Decoder-only, patched | Mixture (1.0) / quantiles (2.0) | Time + variate attention | Observability focus |
| MOMENT | CMU | T5 encoder, masked patch reconstruction | Reconstruction / task heads | Per-channel | Multi-task: forecast, classify, detect anomalies, impute |
| Lag-Llama | Open-source collaboration | Decoder-only with lag features | Student-t | Univariate | Probabilistic |
| TTM | IBM | MLP-mixer style | Point forecasts | Channel mixing options | Tiny models suited to CPU |
| TimeGPT family | Nixtla | Proprietary, hosted API | Point + intervals | Supported via API | Check data-residency terms |
| Time-MoE / Timer | Academic | Sparse MoE / decoder-only | Point | Univariate | Scaling studies |

**Key facts from current sources:**

- **Chronos-2:** It is a 120M-parameter, encoder-only model inspired by the T5 encoder, producing multi-step quantile forecasts, with over 300 forecasts per second on a single A10G GPU and support for both GPU and CPU inference. It was released on October 20, 2025 and reported the best results among pretrained models on fev-bench, GIFT-Eval, and Chronos Benchmark II. The model card metadata lists an Apache-2.0 license. [Time Series Forecasting +2](https://huggingface.co/amazon/chronos-2/blob/main/README.md)
- **TimesFM licensing:** Code is Apache-2.0 and weights up to version 2.5 remain Apache-2.0, but TimesFM 3.0 pretrained weights are under a separate non-commercial license that bars commercial or production use of the default weights. This has direct consequences for industrial deployment. [pypi](https://pypi.org/project/timesfm/3.0.0/)
- **TimesFM 3.0 design:** It uses a stacked mixing Transformer with variate attention and iterative RevIN, with 20 layers, model dimension 1280, 16 heads, a context patch length of 32, and a forecast patch length of 64. It was released on August 31, 2026 with 330M parameters, native support for multiple targets plus past and past-future covariates, and a point forecast plus nine quantiles (10th to 90th percentile). [huggingface](https://huggingface.co/gubernac/timesfm-3.0-pytorch)[llmreference](https://www.llmreference.com/model/timesfm-3)
- **Moirai 2.0:** It is decoder-only, trained on 36M series, and is reported as twice as fast and thirty times smaller than Moirai 1.0-Large while performing better. Its authors note diminishing returns from parameter scaling and degraded performance as forecast horizons lengthen. [arxiv](https://arxiv.org/abs/2511.11698v1)[arxiv](https://arxiv.org/pdf/2511.11698)
- **Toto 2.0:** It is a family of open-weight models built on a decoder-only patched Transformer backbone. [emergentmind](https://www.emergentmind.com/topics/toto-2-0)
- **Benchmarking breadth:** The TIME benchmark paper evaluated 12 time series foundation models zero-shot using their official checkpoints. [arxiv](https://arxiv.org/pdf/2602.12147)
- **Other options:** A 2026 industry overview also lists IBM Granite time-series models, Nixtla's TimeGPT 2 family, and NVIDIA's NV-Tesseract among current options. [ai-souken](https://www.ai-souken.com/article/what-is-time-series-foundation-model)
- **Rankings:** [Unverified] Secondary coverage reports that TimesFM 3.0 attains the best average rank on GIFT-Eval, fev-bench, and TIME ahead of Chronos-2 and Toto 2.0 (reported by third-party articles citing Google's claims). I cannot independently verify this, and rankings shift with each release. [beri](https://www.beri.net/article/timesfm-vs-chronos-vs-moirai-time-series-foundation-model-licence-bigquery-sagemaker-cost-2026)[aiweekly](https://aiweekly.co/alerts/google-timesfm-3-tops-forecast-benchmarks-non-commercial)
- **Platforms:** [Unverified] A single secondary source reports that Chronos-2 is available on Amazon SageMaker JumpStart and AutoGluon-Cloud, and that TimesFM is callable from BigQuery via AI.FORECAST (source). Confirm with the vendors' documentation before relying on it. [beri](https://www.beri.net/article/timesfm-vs-chronos-vs-moirai-time-series-foundation-model-licence-bigquery-sagemaker-cost-2026)

#### 4.5 Deep Dive: Chronos-2

Chronos-2 is a useful case study because it unifies univariate, multivariate, and covariate-informed forecasting in one zero-shot model.

- Its central component is group attention, which aggregates information across time series that belong to the same group at a given patch index. A group can be a set of targets, past-only covariates, and known covariates. [arxiv](https://arxiv.org/pdf/2510.15821)
- Group IDs are mapped internally to an attention mask so aggregation happens only within groups, and positional embeddings are omitted in this layer because series in a group have no natural order. [arxiv](https://arxiv.org/pdf/2510.15821)
- Each transformer block alternates a time attention layer (across patches within one series) with a group attention layer (across series within a group at each patch index). [arxiv](https://arxiv.org/html/2510.15821v1)
- A special REG token is inserted between historical context and future patches as an attention sink and separator. [arxiv](https://arxiv.org/pdf/2605.21504)

```mermaid
flowchart TD
    X["Raw context: targets plus covariates, with group IDs"] --> N["Robust scaling per series"]
    N --> T["Patching and embedding"]
    T --> R["Insert REG token between history and future patches"]
    R --> L1["Time attention: across patches of one series"]
    L1 --> L2["Group attention: across series in the same group at each patch index"]
    L2 --> L3["Repeat alternating blocks"]
    L3 --> Y["Future-patch embeddings of target dimensions"]
    Y --> Q["Residual block: direct multi-step quantile forecast"]
    Q --> U["Unscale to original units"]
```

**Why this matters for industry:** Three pumps on the same line can be placed in one group, so a forecast for pump A can draw on pumps B and C in the same request (**cross-learning**, via in-context learning, with no weight updates). A planned production schedule can be passed as a known-future covariate. Because group size is flexible, the same checkpoint serves both a single sensor and a 50-sensor machine.

#### 4.6 Adaptation Strategies

| Strategy | Weights updated | Data needed | Cost | Use when |
| --- | --- | --- | --- | --- |
| Zero-shot | None | History only | Lowest | Cold start; baseline; thousands of assets |
| In-context with related series and covariates | None | Related series and known-future drivers in the request | Low | Assets share dynamics; schedules known |
| Linear probe / head tuning | Head only | Small labeled set | Low | Classification, RUL from embeddings |
| Parameter-efficient fine-tuning (LoRA, adapters) | A few percent | Moderate | Medium | Domain shift (e.g., 1 Hz process data) |
| Full fine-tuning | All | Large domain corpus | High | Big fleet, stable domain |
| Continued SSL pretraining on own data | All | Lots of unlabeled data | High | Signals far from public corpora |
| Distillation / quantization | Student model | Teacher outputs | Medium | Edge gateways, PLC-adjacent hardware |

**LoRA** freezes a weight matrix $W$ and learns a low-rank update:

$$W'=W+\frac{\alpha}{r}BA,\qquad B\in\mathbb{R}^{d_{out}\times r},\ A\in\mathbb{R}^{r\times d_{in}}$$

**Worked example:** For a $512\times512$ linear layer with a bias, the frozen parameters number $512\cdot512+512=262{,}656$. With rank $r=8$, the adapter adds $8\cdot512+512\cdot8=8{,}192$ trainable parameters, about 3.0% of the layer's 270,848 total.

```python
import torch
import torch.nn as nn

class LoRALinear(nn.Module):
    def __init__(self, base: nn.Linear, r=8, alpha=16):
        super().__init__()
        self.base = base
        for p in self.base.parameters():
            p.requires_grad = False
        self.A = nn.Parameter(torch.randn(r, base.in_features) * 0.01)
        self.B = nn.Parameter(torch.zeros(base.out_features, r))   # zero init: starts equal to base
        self.scale = alpha / r

    def forward(self, x):
        return self.base(x) + self.scale * (x @ self.A.t()) @ self.B.t()

layer = LoRALinear(nn.Linear(512, 512), r=8)
trainable = sum(p.numel() for p in layer.parameters() if p.requires_grad)
total = sum(p.numel() for p in layer.parameters())
print(trainable, total, f"{100 * trainable / total:.1f}%")   # 8192 270848 3.0%
```

**Cautions:**

- Wrapping layers inside fused library modules can bypass the adapter at inference. Verify that adapter gradients are nonzero and that outputs change after training.
- [Inference] Fine-tuning does not always beat a strong zero-shot baseline, especially with little data. Always compare against the zero-shot result on a time-ordered holdout.
- Split data chronologically. Random splits leak future information into training.

**Checkpoint 2 (answer before moving on):**

4. A 512-step series is cut into patches of 32. How many tokens result, and by what factor do attention pairs shrink compared with one token per timestep?

5. What can group attention do that a channel-independent model cannot?

6. Give two reasons a leaderboard rank might not transfer to your plant.

---

### 5. Hands-On: Zero-Shot Forecasting with Covariates

This example forecasts the next 24 hours of motor temperature for two machines, using a planned load schedule as a known-future covariate.

```python
import numpy as np
import pandas as pd
from chronos import Chronos2Pipeline          # pip install "chronos-forecasting>=2.0"

pipeline = Chronos2Pipeline.from_pretrained("amazon/chronos-2", device_map="cpu")   # "cuda" if available

rng = np.random.default_rng(0)
hours = pd.date_range("2026-01-01", periods=24 * 21, freq="h")   # use "H" on older pandas
H = 24

def make_machine(machine_id, base_temp):
    k = np.arange(len(hours))
    load = 0.6 + 0.3 * np.sin(2 * np.pi * k / 24) + 0.05 * rng.standard_normal(len(hours))
    temp = base_temp + 25 * load + 0.5 * rng.standard_normal(len(hours))
    return pd.DataFrame({"id": machine_id, "timestamp": hours, "target": temp, "load": load})

full = pd.concat([make_machine("M1", 40.0), make_machine("M2", 45.0)], ignore_index=True)
cutoff = hours[-H]
context_df = full[full["timestamp"] < cutoff]
future_df = full[full["timestamp"] >= cutoff].drop(columns="target")   # known-future covariate only

pred_df = pipeline.predict_df(
    context_df,
    future_df=future_df,
    prediction_length=H,
    quantile_levels=[0.1, 0.5, 0.9],
    id_column="id",
    timestamp_column="timestamp",
    target="target",
)
print(pred_df.head())
```

[Unverified] The keyword names above follow the project README as I recall it, and only the beginning of the call was visible in the sources I retrieved. Confirm parameter names and output column names against the documentation for your installed version.

**Output:** The prediction DataFrame typically holds the series ID, timestamp, and forecast columns for the requested quantiles. Exact column names may vary by version.

**Evaluation helpers and a per-machine report:**

```python
def pinball(y, q, tau):
    d = y - q
    return float(np.mean(np.maximum(tau * d, (tau - 1) * d)))

def mase(y, yhat, y_train, m=24):
    scale = np.mean(np.abs(y_train[m:] - y_train[:-m]))      # in-sample seasonal-naive error
    return float(np.mean(np.abs(y - yhat)) / scale)

def coverage(y, lo, hi):
    return float(np.mean((y >= lo) & (y <= hi)))

truth = full[full["timestamp"] >= cutoff][["id", "timestamp", "target"]]
res = pred_df.merge(truth, on=["id", "timestamp"])
print(res.columns.tolist())   # [Unverified] quantile columns are often named by level, e.g. "0.5"; confirm here

for mid, g in res.groupby("id"):
    train = context_df.loc[context_df["id"] == mid, "target"].to_numpy()
    y = g["target"].to_numpy()
    print(mid,
          "MASE(m=24):", round(mase(y, g["0.5"].to_numpy(), train, 24), 3),
          "| 10-90 coverage:", round(coverage(y, g["0.1"].to_numpy(), g["0.9"].to_numpy()), 2),
          "| pinball@0.9:", round(pinball(y, g["0.9"].to_numpy(), 0.9), 3))
```

**How to read the results:**

- A MASE below 1 means the forecast beats the in-sample seasonal-naive baseline on average.
- A well-calibrated 10–90 interval should cover about 80% of outcomes. With only 24 points per machine, the standard error of the coverage estimate is about $\sqrt{0.8\cdot0.2/24}\approx0.08$, so a single day cannot confirm calibration. Evaluate over many rolling origins.

---

### 6. Hands-On: Forecast-Residual Anomaly Detection

**Concept:** Forecast what the sensor *should* do, then flag observations that fall far outside the predicted band. The 10–90 interval of a normal distribution spans $2\times1.2816\sigma=2.5631\sigma$, so a scale estimate is $\hat\sigma=(\hat q_{0.9}-\hat q_{0.1})/2.5631$, and the anomaly score is:

$$s_t=\frac{|y_t-\hat q_{0.5,t}|}{\hat\sigma_t}$$

This is an approximation, because real predictive distributions are rarely exactly normal. The code below uses a seasonal-naive forecaster as a runnable stand-in. Any TSFM wrapper returning `(q10, q50, q90)` arrays can replace it.

```python
import numpy as np

def seasonal_naive(ctx, horizon, period=24):
    reps = int(np.ceil(horizon / period))
    base = np.tile(ctx[-period:], reps)[:horizon]
    resid = ctx[period:] - ctx[:-period]
    lo, hi = np.quantile(resid, [0.1, 0.9])
    return base + lo, base, base + hi            # (q10, q50, q90)

def rolling_anomaly_scores(y, forecast_fn, context_len=168, horizon=6, min_sigma=1e-6):
    scores = np.full(len(y), np.nan)
    for t in range(context_len, len(y) - horizon + 1, horizon):   # non-overlapping windows
        q10, q50, q90 = forecast_fn(y[t - context_len:t], horizon)
        sigma = np.maximum((q90 - q10) / 2.5631, min_sigma)
        scores[t:t + horizon] = np.abs(y[t:t + horizon] - q50) / sigma
    return scores

rng = np.random.default_rng(1)
n = 24 * 30
t = np.arange(n)
y = 50 + 5 * np.sin(2 * np.pi * t / 24) + 0.5 * rng.standard_normal(n)
y[600:606] += 8.0                                # injected overheating episode

scores = rolling_anomaly_scores(y, seasonal_naive, context_len=24 * 7, horizon=6)
print("alarm indices:", np.where(scores > 4)[0])
```

**Expected behavior (reasoned, not executed here):** [Inference] Indices 600–605 should exceed the threshold. Indices 624–629 may also alarm, because the spike sits inside the last 24 hours of context and the seasonal-naive forecast "repeats" it. This is the **context contamination echo**, and TSFMs are not immune to it.

**Mitigations:**

- Replace flagged points with interpolated or masked values before reusing them as context.
- Use a robust seasonal reference, such as the median across the last several seasons.
- Require persistence (for example, $k$ exceedances out of $n$ windows) before raising an alarm, to limit alarm fatigue.
- Tune thresholds against the cost of false alarms versus missed faults, not a fixed z-score.

**Other TSFM-based anomaly strategies:** reconstruction error from masked models (such as MOMENT-style architectures), embedding-distance scoring against a healthy-state reference, and quantile-exceedance counting.

**Domain-fit caveat:** [Inference] Public pretraining corpora are dominated by business, energy, web, and monitoring metrics, typically at sub-hourly or slower cadences. For example, one model family lists 10-second metrics as its finest resolution in its observability mix. Raw kHz-rate vibration signals are therefore likely far from this distribution. A common pattern is to compute lower-rate condition indicators (RMS, kurtosis, band energies) and apply a TSFM to those, or to run domain-specific SSL on the raw waveform. [emergentmind](https://www.emergentmind.com/topics/toto-2-0)

---

### 7. Industrial Application Patterns

| Use case | Typical data | Recommended starting point |
| --- | --- | --- |
| Energy and load forecasting | Meter data, tariffs, production schedule | Covariate-capable TSFM zero-shot; benchmark against a gradient-boosted global model |
| Cold-start for new assets | Days of history from a new machine | Zero-shot, with sister machines grouped in context |
| Process anomaly detection | Temperatures, pressures, flows | Forecast-residual scoring or masked reconstruction |
| Predictive maintenance / RUL | Condition indicators, few failures | SSL pretraining on healthy and unlabeled data, then probe or fine-tune on scarce labels |
| Soft sensing / imputation | Gaps from sensor dropouts | Masked-reconstruction models |
| Fleet condition monitoring | Many similar assets | Shared encoder, per-asset heads or thresholds |
| Digital-twin surrogates | Control inputs plus responses | Covariate-informed forecaster with control signals as known-future inputs |
| Edge inference | Gateways, limited compute | Small models (such as TTM-class), distillation, quantization |

**Reference architecture:**

```mermaid
flowchart LR
    subgraph Edge["Edge / OT layer"]
        S["Sensors, PLCs"] --> G["Gateway: OPC UA / MQTT"]
    end
    subgraph Data["Data layer"]
        G --> H["Time-series DB / Historian"]
        H --> P["Resample, clean, unit-normalize"]
    end
    subgraph Inference["Model layer"]
        P --> R["Model registry: pinned TSFM versions"]
        R --> I["Inference service: batch + streaming"]
        I --> Q["Quantile forecasts / embeddings"]
    end
    subgraph Decision["Decision layer"]
        Q --> A["Anomaly scoring and alarm logic"]
        Q --> O["Planning: energy, maintenance, scheduling"]
        A --> M["CMMS / MES / operator HMI"]
        O --> M
    end
    M --> F["Feedback: confirmed faults, overrides"]
    F --> H
    I --> D["Monitoring: error, calibration, drift"]
    D --> R
```

---

### 8. Choosing an Approach

```mermaid
flowchart TD
    A["New industrial time-series task"] --> B{"Enough history per asset: several seasonal cycles?"}
    B -- No --> C["Zero-shot TSFM, group sister assets in context"]
    B -- Yes --> D{"Strong drivers known in the future?"}
    D -- Yes --> E["Covariate-capable TSFM or global GBM with features"]
    D -- No --> F{"Zero-shot beats seasonal-naive and AutoETS in backtest?"}
    F -- Yes --> G["Ship zero-shot, monitor calibration"]
    F -- No --> H{"Sampling rate or physics far from public corpora?"}
    H -- Yes --> I["SSL pretrain on own unlabeled data, then probe or fine-tune"]
    H -- No --> J["PEFT or fine-tune a TSFM on own assets"]
    C --> K["Backtest against baselines before deployment"]
    E --> K
```

---

### 9. Evaluation and Benchmarking Practices

- **Benchmarks to know:** GIFT-Eval, fev-bench, Chronos Benchmark II, the Monash Forecasting Archive, BOOM (observability), and the newer TIME benchmark. They differ in domain mix, covariate coverage, and rules.
- **Leakage awareness:** Pretraining corpora can overlap with test sets. The TimesFM 3.0 model card, for example, states that it excluded pretraining datasets overlapping with fev-bench. Treat any benchmark result without a clear leakage policy cautiously. [huggingface](https://huggingface.co/gubernac/timesfm-3.0-pytorch)
- **Metrics:** MASE for point accuracy, weighted quantile loss or CRPS for probabilistic accuracy, and interval coverage for calibration.
- **Protocol:** Use rolling-origin backtests (many forecast origins), not a single split. Slice results by asset class, sampling rate, and operating regime.
- **Baselines:** Seasonal-naive, AutoETS, AutoARIMA, and a gradient-boosted global model with lag features. A TSFM that cannot beat these on your data is not justified.
- **Task-specific metrics:** For anomaly detection, report precision, recall, and event-level detection delay against maintenance records, not just point-wise F1.

---

### 10. Limitations, Risks, and Governance

- **Distribution shift:** Out-of-domain frequencies, units, or dynamics degrade zero-shot quality in ways that standard benchmarks will not reveal.
- **Horizon and scaling limits:** The Moirai 2.0 authors report degraded accuracy at longer horizons and diminishing returns from added parameters. [arxiv](https://arxiv.org/pdf/2511.11698)
- **Correlation, not causation:** A forecaster conditioned on historical patterns does not know what happens when an operator changes a setpoint. Intervention effects must enter as covariates, and counterfactual reasoning is not guaranteed.
- **Calibration and tails:** [Inference] Rare fault regimes are underrepresented in pretraining, so predicted tails may be too narrow exactly where safety matters. Monitor coverage continuously.
- **Context contamination:** Anomalies inside the context window can corrupt later forecasts, as the echo example showed.
- **Licensing:** Weights and code often carry different licenses, and licenses can change between versions (see the TimesFM 3.0 restriction above). Record the license of every pinned checkpoint.
- **Data governance:** Hosted-API models send your data to a vendor. Confirm data-residency, retention, and contractual terms; many plants require on-premises inference.
- **Safety and security:** [Inference] A probabilistic learned model should not be the sole basis of a safety function. Keep it advisory, with hard-coded limits, interlocks, and a fallback to simple rules. Apply your organization's OT security controls (such as the IEC 62443 family) to the inference service and model supply chain.
- **Leaderboard volatility:** Sources differ on which model leads, and the answer changes with each release. Re-run your own backtests when a new version appears.

---

### 11. Deployment and Operations

- **Serving patterns:** scheduled batch (hourly or daily fleet forecasts), streaming microservice for near-real-time scoring, and distilled or small models at the edge.
- **Throughput planning:** Chronos-2's published figure is over 300 forecasts per second on one A10G GPU, with CPU inference also supported. This comfortably covers thousands of assets in batch mode. Measure on your hardware, because throughput depends on context length, group size, and batching. [huggingface](https://huggingface.co/amazon/chronos-2/blob/main/README.md)
- **Preprocessing:** Resample to a regular grid, align time zones, convert units consistently, flag stuck or flat-lined sensors, and handle missing values explicitly. Context length is a tunable parameter, and longer is not always better.
- **Versioning:** Pin model checkpoints and library versions, store checksums, and keep a registry entry per deployed model with its license and backtest results.
- **Monitoring:** Track forecast error, interval coverage, input data quality, and drift. Run new models in shadow mode before they influence decisions.
- **Fallbacks:** Keep a seasonal-naive or classical forecaster ready for degraded operation.

---

### Checkpoint Answer Key

1. The "labels" are the hidden patches themselves, taken from the series, so no human annotation is needed.
2. Gear-mesh and shaft-related frequencies are physically tied to rotation speed. Time warping shifts those frequencies, creating "views" that represent physically different machine states and teaching the model the wrong invariances.
3. With $q=8$: $\max(0.9\times2,\,-0.1\times2)=1.8$. With $q=12$: $\max(0.9\times(-2),\,-0.1\times(-2))=0.2$. Under-predicting the 0.9-quantile is penalized nine times more, which pushes the model to set that quantile above most outcomes.
4. $512/32=16$ tokens. Attention pairs shrink from $512^2=262{,}144$ to $16^2=256$, a factor of 1,024.
5. Group attention lets forecasts for one series use information from related series, variates, and covariates within the same request, enabling multivariate dependencies, covariates, and cross-learning. A channel-independent model forecasts each variate separately.
6. Examples: the benchmark domain mix differs from your sensors; sampling rates are far from the training distribution; test data may overlap with pretraining data; benchmark metrics average over series and can hide poor performance on your critical assets; your data has regime shifts or interventions not represented in benchmarks.

---

**Key Points**

- Self-supervised learning turns unlabeled sensor streams into training signals through masked reconstruction, contrastive objectives, or next-patch forecasting.
- Foundation models are SSL-style pretraining at scale, followed by adaptation: zero-shot, in-context, probing, parameter-efficient tuning, or full fine-tuning.
- The main design choices are tokenization (patching), backbone (encoder-only or decoder-only), probabilistic output head (quantiles), normalization, and how multivariate structure and covariates are handled.
- Chronos-2's group attention shows how one model can serve univariate, multivariate, and covariate-informed tasks through in-context learning.
- Industrial success depends on domain fit (sampling rate, physics), calibrated uncertainty, honest baselines, licensing checks, and monitoring, not on leaderboard rank.

**Conclusion**

Self-supervised and foundation models change time series work from "train a model per sensor" to "select, validate, and operate a shared pretrained model." They are strongest for cold-start forecasting, fleet-scale monitoring, and settings with scarce labels. They are weakest where signals are far from public pretraining data, where tails matter most, or where licensing and data governance block deployment. A disciplined backtest against simple baselines is the deciding evidence.

**Next Steps**

- Reproduce the masked autoencoder and probe experiment on a real historian export and compare against the random-init control.
- Backtest at least two TSFMs and two classical baselines on your own assets over many rolling origins, and report coverage as well as error.
- Prototype the forecast-residual anomaly detector with context-cleaning and persistence logic.
- Document the license, data-residency terms, and version pins for every candidate checkpoint.

**Related Topics**

- Probabilistic forecasting and conformal prediction for calibrated intervals
- Anomaly detection and remaining useful life estimation for predictive maintenance
- Parameter-efficient fine-tuning (LoRA, adapters) for sequence models
- Edge AI: quantization, distillation, and deployment on industrial gateways
- Multivariate and covariate-informed forecasting with graph and variate attention
- MLOps for CPS: model registries, drift monitoring, and shadow deployment
- Digital twins and surrogate modeling with learned dynamics
- Time series benchmarks, leakage analysis, and evaluation methodology

**Sources and Verification Notes**

- Model facts for Chronos-2 (arXiv:2510.15821), Moirai 2.0 (arXiv:2511.11698), TimesFM 3.0 (official model card and PyPI notice), Toto 2.0, and the TIME benchmark (arXiv:2602.12147) come from documents retrieved in October 2026. Version-specific details may change.
- [Unverified] Foundational references named from memory and not re-checked this session: Chronos (arXiv:2403.07815), Moirai (arXiv:2402.02592), MOMENT (arXiv:2402.03885), Lag-Llama (arXiv:2310.08278), PatchTST (arXiv:2211.14730), TS2Vec (arXiv:2106.10466), TS-TCC (arXiv:2106.14112), TF-C (arXiv:2206.08496), CPC (arXiv:1807.03748), TTM (arXiv:2401.03955). Confirm identifiers and details before citing.
- Code behavior may vary across library versions and hardware. The synthetic-data examples illustrate workflows and do not demonstrate performance on real plants.