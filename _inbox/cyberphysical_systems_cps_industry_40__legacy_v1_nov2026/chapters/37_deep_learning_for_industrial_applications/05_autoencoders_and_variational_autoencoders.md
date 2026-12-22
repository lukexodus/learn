## Autoencoders and Variational Autoencoders


### Overview and Industrial Motivation

An **autoencoder (AE)** is a neural network trained to reproduce its input after passing it through a constrained intermediate representation (the *bottleneck* or *latent code*). A **variational autoencoder (VAE)** is a probabilistic generalization: it learns a distribution over latent codes, which makes it a generative model with a principled training objective.

In Cyber-Physical Systems (CPS) and Industry 4.0 settings, these models matter for four practical reasons:

- **Labels are scarce, normal data is abundant.** Plants record years of healthy operation, but failures are rare, diverse, and often unlabeled. AEs and VAEs train on normal data only (one-class or semi-supervised learning) and flag deviations.
- **Sensor data is high-dimensional and redundant.** Hundreds of correlated tags (temperature, pressure, vibration, current) typically lie near a low-dimensional manifold determined by the physics of the process.
- **Edge deployment is common.** Small dense or convolutional AEs fit on PLCs, industrial PCs, and gateways, enabling local inference with low latency.
- **Latent spaces serve many tasks.** The same representation supports anomaly detection, compression, denoising, imputation, virtual sensing, clustering of operating regimes, and synthetic data generation.

**Key Points**

- AEs learn a compressed representation by minimizing reconstruction error; anomalies are inputs the model reconstructs poorly.
- VAEs add a probabilistic latent space regularized toward a prior, enabling sampling, uncertainty-aware scoring, and smoother latent geometry.
- Success in industrial use depends less on architecture than on data discipline: clean training data, per-regime normalization, careful thresholding, and drift monitoring.

---

### Autoencoder Fundamentals

#### Architecture

An AE has two parametric functions:

- **Encoder** $f_\theta: \mathbb{R}^{n} \to \mathbb{R}^{d}$ maps input $x$ to latent code $z = f_\theta(x)$.
- **Decoder** $g_\phi: \mathbb{R}^{d} \to \mathbb{R}^{n}$ maps $z$ to reconstruction $\hat{x} = g_\phi(z)$.

Training minimizes a reconstruction loss over the training set:

$$\mathcal{L}(\theta,\phi) = \frac{1}{N}\sum_{i=1}^{N} \left\lVert x_i - g_\phi\!\left(f_\theta(x_i)\right)\right\rVert_2^2$$

For binary or $[0,1]$-normalized data (for example, normalized images), binary cross-entropy is an alternative. The squared-error loss corresponds to a Gaussian likelihood with fixed isotropic variance.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 270" width="100%" role="img" aria-label="Autoencoder architecture (svg_diagram)" font-family="sans-serif" font-size="14" color="#555">
<title>Autoencoder architecture (svg_diagram)</title>
<text x="300" y="24" text-anchor="middle" fill="currentColor" font-weight="bold">Autoencoder architecture (svg_diagram)</text>
<rect x="20" y="80" width="40" height="100" fill="none" stroke="currentColor" stroke-width="2" />
<text x="40" y="205" text-anchor="middle" fill="currentColor">x</text>
<polygon points="80,70 240,110 240,150 80,190" fill="none" stroke="currentColor" stroke-width="2" />
<text x="160" y="135" text-anchor="middle" fill="currentColor">Encoder f_θ</text>
<rect x="260" y="105" width="60" height="50" fill="none" stroke="currentColor" stroke-width="2" />
<text x="290" y="135" text-anchor="middle" fill="currentColor">z</text>
<text x="290" y="175" text-anchor="middle" fill="currentColor" font-size="12">bottleneck</text>
<polygon points="340,110 500,70 500,190 340,150" fill="none" stroke="currentColor" stroke-width="2" />
<text x="425" y="135" text-anchor="middle" fill="currentColor">Decoder g_φ</text>
<rect x="520" y="80" width="40" height="100" fill="none" stroke="currentColor" stroke-width="2" />
<text x="540" y="205" text-anchor="middle" fill="currentColor">x̂</text>
<line x1="60" y1="130" x2="80" y2="130" stroke="currentColor" stroke-width="2" marker-end="url(#arrAE)" />
<line x1="240" y1="130" x2="260" y2="130" stroke="currentColor" stroke-width="2" marker-end="url(#arrAE)" />
<line x1="320" y1="130" x2="340" y2="130" stroke="currentColor" stroke-width="2" marker-end="url(#arrAE)" />
<line x1="500" y1="130" x2="520" y2="130" stroke="currentColor" stroke-width="2" marker-end="url(#arrAE)" />
<text x="300" y="245" text-anchor="middle" fill="currentColor">Loss: ‖x − x̂‖²</text>
</svg>

#### Why the Bottleneck Matters

If the latent code had capacity equal to or larger than the input and no regularization, the network could learn the identity function and reconstruct everything, including anomalies, perfectly. The model must therefore be constrained so that it learns structure of the *normal* data distribution. Constraints include:

- **Undercomplete bottleneck** ($d < n$).
- **Explicit regularization** (sparsity, contractive penalty, weight decay).
- **Input corruption** (denoising).
- **Probabilistic regularization** (VAE KL term).

#### Relationship to PCA

A linear AE with a single hidden layer of width $d$, trained with squared error, learns the same $d$-dimensional subspace as the top-$d$ principal components of the data (Baldi and Hornik, 1989). Its weights need not be orthonormal, but the subspace is the same. Nonlinear activations let AEs capture curved manifolds, which is why they extend PCA-based process monitoring to nonlinear plants.

| Aspect | PCA | Autoencoder |
| --- | --- | --- |
| Mapping | Linear | Nonlinear (with activations) |
| Solution | Closed form (SVD) | Iterative optimization |
| Latent axes | Orthogonal, ordered by variance | Not ordered or orthogonal by default |
| Monitoring statistics | Hotelling's $T^2$, SPE ($Q$) | Reconstruction error, latent-space $T^2$ |
| Data needs | Low | Moderate to high |
| Interpretability | High | Lower |

---

### Autoencoder Variants

| Variant | Mechanism | Industrial relevance |
| --- | --- | --- |
| **Undercomplete AE** | Narrow bottleneck forces compression | Baseline for tabular sensor snapshots |
| **Sparse AE** | Penalty such as $\lambda\lVert z\rVert_1$ or a KL sparsity target encourages few active units | Feature discovery in vibration spectra |
| **Denoising AE (DAE)** | Input corrupted with noise; target is the clean input | Robust to sensor noise; denoising signals; imputation |
| **Contractive AE (CAE)** | Penalty $\lambda\lVert J_f(x)\rVert_F^2$ makes the encoder locally insensitive to small perturbations | Robust embeddings |
| **Stacked / deep AE** | Multiple hidden layers (historically greedy layer-wise pretraining, now usually end-to-end) | High-dimensional process data |
| **Convolutional AE (CAE-Conv)** | Conv/transposed-conv layers exploit spatial or temporal locality | Visual inspection, spectrograms, 1D vibration |
| **Recurrent / LSTM AE** | Sequence encoder compresses a window to a vector; sequence decoder reconstructs it | Multivariate time series windows |
| **Temporal convolutional AE** | Dilated 1D convolutions | Long windows with parallel training |
| **Adversarial AE** | Discriminator matches the aggregate latent distribution to a prior | Generative use with flexible priors |

**Sparse AE objective** (L1 form):

$$\mathcal{L}_{\text{sparse}} = \frac{1}{N}\sum_{i}\lVert x_i - \hat{x}_i\rVert_2^2 + \lambda \frac{1}{N}\sum_i \lVert z_i\rVert_1$$

**Denoising AE objective**, with corruption $\tilde{x} \sim q(\tilde{x}\mid x)$:

$$\mathcal{L}_{\text{DAE}} = \mathbb{E}_{x}\,\mathbb{E}_{\tilde{x}\sim q(\cdot\mid x)}\left\lVert x - g_\phi\!\left(f_\theta(\tilde{x})\right)\right\rVert_2^2$$



---

### Variational Autoencoders

#### Probabilistic Model

A VAE assumes data is generated by a latent variable model:

$$p_\theta(x,z) = p(z)\,p_\theta(x\mid z), \qquad p(z)=\mathcal{N}(0, I)$$

The true posterior $p_\theta(z\mid x)$ is intractable, so an **encoder network** parameterizes an approximate posterior:

$$q_\phi(z\mid x) = \mathcal{N}\!\left(\mu_\phi(x),\ \operatorname{diag}\!\left(\sigma^2_\phi(x)\right)\right)$$

The **decoder network** parameterizes the likelihood $p_\theta(x\mid z)$, typically Gaussian for continuous sensor data and Bernoulli for binary data.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 270" width="100%" role="img" aria-label="Variational autoencoder architecture (svg_diagram)" font-family="sans-serif" font-size="14" color="#555">
<title>Variational autoencoder architecture (svg_diagram)</title>
<text x="340" y="20" text-anchor="middle" fill="currentColor" font-weight="bold">Variational autoencoder architecture (svg_diagram)</text>
<rect x="20" y="100" width="40" height="80" fill="none" stroke="currentColor" stroke-width="2" />
<text x="40" y="200" text-anchor="middle" fill="currentColor">x</text>
<polygon points="80,90 220,120 220,160 80,190" fill="none" stroke="currentColor" stroke-width="2" />
<text x="150" y="145" text-anchor="middle" fill="currentColor">Encoder q_φ</text>
<rect x="250" y="95" width="70" height="36" fill="none" stroke="currentColor" stroke-width="2" />
<text x="285" y="118" text-anchor="middle" fill="currentColor">μ</text>
<rect x="250" y="150" width="70" height="36" fill="none" stroke="currentColor" stroke-width="2" />
<text x="285" y="173" text-anchor="middle" fill="currentColor">log σ²</text>
<line x1="220" y1="140" x2="250" y2="113" stroke="currentColor" stroke-width="2" marker-end="url(#arrVAE)" />
<line x1="220" y1="140" x2="250" y2="168" stroke="currentColor" stroke-width="2" marker-end="url(#arrVAE)" />
<rect x="330" y="35" width="100" height="30" fill="none" stroke="currentColor" stroke-width="2" />
<text x="380" y="55" text-anchor="middle" fill="currentColor">ε ~ N(0, I)</text>
<circle cx="380" cy="140" r="34" fill="none" stroke="currentColor" stroke-width="2" />
<text x="380" y="138" text-anchor="middle" fill="currentColor">z</text>
<text x="380" y="154" text-anchor="middle" fill="currentColor" font-size="11">μ + σ⊙ε</text>
<line x1="380" y1="65" x2="380" y2="106" stroke="currentColor" stroke-width="2" marker-end="url(#arrVAE)" />
<line x1="320" y1="113" x2="350" y2="128" stroke="currentColor" stroke-width="2" marker-end="url(#arrVAE)" />
<line x1="320" y1="168" x2="351" y2="152" stroke="currentColor" stroke-width="2" marker-end="url(#arrVAE)" />
<polygon points="450,120 590,90 590,190 450,160" fill="none" stroke="currentColor" stroke-width="2" />
<text x="520" y="145" text-anchor="middle" fill="currentColor">Decoder p_θ</text>
<line x1="414" y1="140" x2="450" y2="140" stroke="currentColor" stroke-width="2" marker-end="url(#arrVAE)" />
<rect x="620" y="100" width="40" height="80" fill="none" stroke="currentColor" stroke-width="2" />
<text x="640" y="200" text-anchor="middle" fill="currentColor">x̂</text>
<line x1="590" y1="140" x2="620" y2="140" stroke="currentColor" stroke-width="2" marker-end="url(#arrVAE)" />
<text x="340" y="245" text-anchor="middle" fill="currentColor">Loss: reconstruction + β · KL( q(z|x) ‖ N(0, I) )</text>
</svg>

#### Evidence Lower Bound (ELBO)

For any $q_\phi$, the log-evidence decomposes as:

$$\log p_\theta(x) = \underbrace{\mathbb{E}_{q_\phi(z\mid x)}\!\left[\log p_\theta(x\mid z)\right] - D_{\mathrm{KL}}\!\left(q_\phi(z\mid x)\,\Vert\,p(z)\right)}_{\text{ELBO}(x;\theta,\phi)} + D_{\mathrm{KL}}\!\left(q_\phi(z\mid x)\,\Vert\,p_\theta(z\mid x)\right)$$

Because the final KL term is non-negative, the ELBO is a lower bound on $\log p_\theta(x)$. Maximizing it simultaneously improves the generative model and tightens the approximate posterior. The two ELBO terms:

- **Reconstruction term** $\mathbb{E}_{q}[\log p_\theta(x\mid z)]$ rewards faithful decoding.
- **Regularization (rate) term** $D_{\mathrm{KL}}(q_\phi(z\mid x)\Vert p(z))$ keeps codes close to the prior.

**KL divergence** $D_{\mathrm{KL}}(q\Vert p)$ measures how much distribution $q$ differs from $p$; it is zero only when they are identical. For a diagonal Gaussian posterior and standard normal prior it has a closed form:

$$D_{\mathrm{KL}} = -\frac{1}{2}\sum_{j=1}^{d}\left(1 + \log\sigma_j^2 - \mu_j^2 - \sigma_j^2\right)$$

#### Reparameterization Trick

Sampling $z\sim q_\phi(z\mid x)$ is not differentiable with respect to $\phi$. Rewriting the sample as a deterministic function of the parameters and an independent noise variable moves the randomness outside the computation graph:

$$z = \mu_\phi(x) + \sigma_\phi(x)\odot\epsilon,\qquad \epsilon\sim\mathcal{N}(0,I)$$

Gradients then flow through $\mu_\phi$ and $\sigma_\phi$ by ordinary backpropagation.

#### From ELBO to a Practical Loss

With a Gaussian decoder of fixed variance $\sigma_x^2$, the negative log-likelihood is proportional to squared error:

$$-\log p_\theta(x\mid z) = \frac{1}{2\sigma_x^2}\lVert x-\hat{x}\rVert_2^2 + \text{const}$$

The training loss becomes:

$$\mathcal{L}_{\beta\text{-VAE}} = \mathbb{E}_{q_\phi(z\mid x)}\!\left[\lVert x-\hat{x}\rVert_2^2\right] + \beta\, D_{\mathrm{KL}}\!\left(q_\phi(z\mid x)\,\Vert\,p(z)\right)$$

where $\beta$ absorbs the likelihood variance. Setting $\beta=1$ with a summed squared error corresponds to $\sigma_x^2 = 0.5$. The weight $\beta$ trades reconstruction fidelity (distortion) against latent regularity (rate). This is the rate-distortion view of the VAE.

#### Common Training Pathologies

| Problem | Symptom | Mitigation |
| --- | --- | --- |
| **Posterior collapse** | KL near zero; decoder ignores $z$ | KL annealing (warm-up of $\beta$ from 0 to target), free bits, weaker decoder, smaller $\beta$ |
| **Blurry or over-smoothed reconstructions** | Loss of fine detail (for example, small surface defects) | Lower $\beta$, perceptual or SSIM losses, convolutional decoders, hierarchical latents |
| **Over-regularization** | Poor reconstruction for all samples | Reduce $\beta$, increase latent dimension |
| **Unused latent dimensions** | Many dimensions with KL close to 0 | Expected to some degree; prune or reduce $d$ |
| **Variance explosion or collapse** | NaN losses with learned decoder variance | Clamp `logvar`, use fixed variance, lower learning rate |

#### Variants and Extensions

- **$\beta$-VAE**: $\beta>1$ strengthens the prior constraint and is often used to encourage disentangled factors.
- **Conditional VAE (CVAE)**: conditions encoder and decoder on side information $c$ (operating mode, product recipe, fault class), so $q_\phi(z\mid x,c)$ and $p_\theta(x\mid z,c)$.
- **VQ-VAE**: replaces the continuous latent with a learned discrete codebook; useful for compact discrete representations.
- **Wasserstein AE and InfoVAE**: replace or augment the KL term with other divergence penalties.
- **Recurrent and temporal VAEs**: encode sequences with LSTM or temporal convolution; some models place dynamics on the latent state.

---

### Anomaly Detection Workflow

#### Core Principle

Train on healthy operation only. At inference, compute an anomaly score per sample or window and compare it to a threshold calibrated on held-out healthy data.

#### Scoring Functions

| Score | Definition | Notes |
| --- | --- | --- |
| **Reconstruction error** (AE) | $s(x)=\lVert x-\hat{x}\rVert_2^2$ | Simple and fast; sensitive to feature scaling |
| **Per-feature residual** | $r_j=(x_j-\hat{x}_j)^2/\hat{\sigma}_j^2$ | Enables attribution to specific sensors |
| **Negative ELBO** (VAE) | $-\text{ELBO}(x)$ | Combines reconstruction and KL |
| **Reconstruction probability** (VAE) | Average of $p_\theta(x\mid z)$ over several $z\sim q_\phi(z\mid x)$ | Accounts for posterior uncertainty (An and Cho, 2015) |
| **SPE / $Q$ statistic** | Squared norm of the residual, as in PCA monitoring | Equivalent to reconstruction error |
| **Latent Hotelling's $T^2$** | $(z-\bar{z})^\top\Sigma_z^{-1}(z-\bar{z})$ | Detects unusual codes with normal-looking reconstruction |

Hotelling's $T^2$ is the Mahalanobis distance of a point from the training mean, scaled by the training covariance. Used together with SPE, it mirrors classical multivariate statistical process control, with the nonlinear encoder replacing the linear projection.

#### Threshold Selection

- **Percentile rule**: threshold at the 99th to 99.9th percentile of scores on healthy validation data. The choice sets the expected false-alarm rate.
- **Mean plus $k$ standard deviations**: simple but assumes roughly Gaussian scores. Reconstruction errors are typically right-skewed, so this can be poorly calibrated.
- **Extreme value theory (peaks over threshold)**: fits a generalized Pareto distribution to the score tail for more principled extreme quantiles.
- **Alarm persistence logic**: require $k$ of $m$ consecutive windows above threshold to suppress transient false alarms, a common industrial practice.
- **Regime-specific thresholds**: separate thresholds per operating mode when score distributions differ by regime.

#### End-to-End Deployment Pipeline

```mermaid
flowchart LR
    S[Sensors / PLC / OPC UA] --> B[Edge gateway: buffering and windowing]
    B --> P[Preprocessing: scaling and imputation]
    P --> M[AE / VAE inference]
    M --> R[Residual and latent scores]
    R --> T{Score above threshold?}
    T -- No --> H[Historian / digital twin update]
    T -- Yes --> A[Alarm with feature attribution]
    A --> O[Operator HMI / maintenance ticket]
    H --> D[Drift monitor and retraining trigger]
    D --> M
```

---

### Implementation Examples (PyTorch)

All code below is a reference implementation. Exact behavior and numeric results vary with library version, hardware, random seed, and data.

#### Data Preparation Utilities

```python
import numpy as np
import torch
import torch.nn as nn
import torch.nn.functional as F
from torch.utils.data import DataLoader, TensorDataset
from sklearn.preprocessing import StandardScaler


def make_windows(arr: np.ndarray, window: int, stride: int = 1) -> np.ndarray:
    """Slice a (T, n_features) array into (n_windows, window, n_features)."""
    starts = np.arange(0, len(arr) - window + 1, stride)
    return np.stack([arr[s:s + window] for s in starts]).astype(np.float32)


def simulate(n: int, rng: np.random.Generator, drift: bool = False) -> np.ndarray:
    """Synthetic plant: 6 sensors driven by 2 latent process factors."""
    t = np.arange(n)
    factors = np.stack([np.sin(2 * np.pi * t / 200),
                        np.cos(2 * np.pi * t / 57)], axis=1)        # (n, 2)
    mixing = np.array([[1.0, 0.2], [0.8, -0.5], [-0.3, 1.1],
                       [0.5, 0.9], [1.2, 0.1], [-0.7, 0.6]])         # (6, 2)
    x = factors @ mixing.T + 0.05 * rng.standard_normal((n, 6))
    if drift:                                   # slow drift on sensor index 2
        x[1000:, 2] += np.linspace(0.0, 1.5, n - 1000)
    return x.astype(np.float32)
```

#### Dense Autoencoder

```python
class DenseAE(nn.Module):
    def __init__(self, n_features: int, latent_dim: int = 3, hidden=(32, 16)):
        super().__init__()
        h1, h2 = hidden
        self.encoder = nn.Sequential(
            nn.Linear(n_features, h1), nn.ReLU(),
            nn.Linear(h1, h2), nn.ReLU(),
            nn.Linear(h2, latent_dim),
        )
        self.decoder = nn.Sequential(
            nn.Linear(latent_dim, h2), nn.ReLU(),
            nn.Linear(h2, h1), nn.ReLU(),
            nn.Linear(h1, n_features),
        )

    def forward(self, x):
        z = self.encoder(x)
        return self.decoder(z), z


def fit_ae(model, x_train, x_val, epochs=60, lr=1e-3, batch=128, patience=8):
    opt = torch.optim.Adam(model.parameters(), lr=lr)
    loader = DataLoader(TensorDataset(torch.from_numpy(x_train)),
                        batch_size=batch, shuffle=True)
    xv = torch.from_numpy(x_val)
    best, bad, best_state = float("inf"), 0, None
    for _ in range(epochs):
        model.train()
        for (xb,) in loader:
            x_hat, _ = model(xb)
            loss = F.mse_loss(x_hat, xb)
            opt.zero_grad()
            loss.backward()
            opt.step()
        model.eval()
        with torch.no_grad():
            val = F.mse_loss(model(xv)[0], xv).item()
        if val < best - 1e-6:
            best, bad = val, 0
            best_state = {k: v.clone() for k, v in model.state_dict().items()}
        else:
            bad += 1
            if bad >= patience:
                break
    model.load_state_dict(best_state)
    return model


@torch.no_grad()
def recon_scores(model, x):
    model.eval()
    xt = torch.from_numpy(x)
    x_hat, _ = model(xt)
    err = (x_hat - xt) ** 2
    return err.mean(dim=1).numpy(), err.numpy()    # per-sample, per-feature
```

#### Variational Autoencoder

```python
class VAE(nn.Module):
    def __init__(self, n_features: int, latent_dim: int = 3, hidden: int = 32):
        super().__init__()
        self.enc = nn.Sequential(
            nn.Linear(n_features, hidden), nn.ReLU(),
            nn.Linear(hidden, hidden), nn.ReLU(),
        )
        self.fc_mu = nn.Linear(hidden, latent_dim)
        self.fc_logvar = nn.Linear(hidden, latent_dim)
        self.dec = nn.Sequential(
            nn.Linear(latent_dim, hidden), nn.ReLU(),
            nn.Linear(hidden, hidden), nn.ReLU(),
            nn.Linear(hidden, n_features),
        )

    def encode(self, x):
        h = self.enc(x)
        return self.fc_mu(h), self.fc_logvar(h).clamp(-10.0, 10.0)

    @staticmethod
    def reparameterize(mu, logvar):
        std = torch.exp(0.5 * logvar)
        return mu + torch.randn_like(std) * std

    def decode(self, z):
        return self.dec(z)

    def forward(self, x):
        mu, logvar = self.encode(x)
        z = self.reparameterize(mu, logvar)
        return self.decode(z), mu, logvar


def vae_loss(x, x_hat, mu, logvar, beta=1.0):
    recon = F.mse_loss(x_hat, x, reduction="none").sum(dim=1)            # (B,)
    kl = -0.5 * torch.sum(1 + logvar - mu.pow(2) - logvar.exp(), dim=1)  # (B,)
    return (recon + beta * kl).mean(), recon.mean(), kl.mean()


def fit_vae(model, x_train, epochs=80, lr=1e-3, batch=128,
            beta_max=1.0, warmup=20):
    opt = torch.optim.Adam(model.parameters(), lr=lr)
    loader = DataLoader(TensorDataset(torch.from_numpy(x_train)),
                        batch_size=batch, shuffle=True)
    for ep in range(epochs):
        beta = beta_max * min(1.0, (ep + 1) / warmup)    # KL annealing
        model.train()
        for (xb,) in loader:
            x_hat, mu, logvar = model(xb)
            loss, _, _ = vae_loss(xb, x_hat, mu, logvar, beta)
            opt.zero_grad()
            loss.backward()
            opt.step()
    return model


@torch.no_grad()
def vae_scores(model, x, n_samples=16, beta=1.0):
    """Monte Carlo estimate of reconstruction + beta * KL (a negative-ELBO score)."""
    model.eval()
    xt = torch.from_numpy(x)
    mu, logvar = model.encode(xt)
    kl = -0.5 * torch.sum(1 + logvar - mu.pow(2) - logvar.exp(), dim=1)
    recon = torch.zeros(len(xt))
    for _ in range(n_samples):
        z = model.reparameterize(mu, logvar)
        recon += ((model.decode(z) - xt) ** 2).sum(dim=1)
    recon /= n_samples
    return (recon + beta * kl).numpy(), recon.numpy(), kl.numpy()
```

#### Putting It Together

```python
rng = np.random.default_rng(42)
torch.manual_seed(42)

train_raw = simulate(8000, rng)
test_raw = simulate(2000, rng, drift=True)

# Fit the scaler on healthy training data only.
split = int(0.8 * len(train_raw))
scaler = StandardScaler().fit(train_raw[:split])
x_tr = scaler.transform(train_raw[:split]).astype(np.float32)
x_val = scaler.transform(train_raw[split:]).astype(np.float32)
x_te = scaler.transform(test_raw).astype(np.float32)

# Autoencoder
ae = fit_ae(DenseAE(n_features=6, latent_dim=3), x_tr, x_val)
val_scores, _ = recon_scores(ae, x_val)
threshold = np.percentile(val_scores, 99.5)         # calibrated on healthy data

test_scores, test_feat_err = recon_scores(ae, x_te)
alarms = test_scores > threshold
print("Alarm rate before drift onset:", alarms[:1000].mean())
print("Alarm rate after drift onset: ", alarms[1000:].mean())

# Feature attribution for the last alarmed sample
if alarms.any():
    idx = np.where(alarms)[0][-1]
    print("Most anomalous sensor index:", int(test_feat_err[idx].argmax()))

# VAE
vae = fit_vae(VAE(n_features=6, latent_dim=3), x_tr)
v_val, _, _ = vae_scores(vae, x_val)
v_thr = np.percentile(v_val, 99.5)
v_test, _, _ = vae_scores(vae, x_te)
print("VAE alarm rate after drift onset:", (v_test[1000:] > v_thr).mean())
```

**Output**

The numeric values depend on seed, training duration, and library version, so no fixed numbers are guaranteed. Expected qualitative behavior (illustrative):

- The alarm rate before drift onset stays near the calibrated false-alarm level (about 0.5% for a 99.5th-percentile threshold).
- The alarm rate after drift onset rises as the drift on sensor index 2 grows, because the residual on that channel increases.
- The attribution step tends to point to sensor index 2.

#### LSTM Autoencoder for Multivariate Windows

```python
class LSTMAE(nn.Module):
    def __init__(self, n_features, hidden=64, latent=16, num_layers=1):
        super().__init__()
        self.encoder = nn.LSTM(n_features, hidden, num_layers, batch_first=True)
        self.to_latent = nn.Linear(hidden, latent)
        self.from_latent = nn.Linear(latent, hidden)
        self.decoder = nn.LSTM(hidden, hidden, num_layers, batch_first=True)
        self.out = nn.Linear(hidden, n_features)

    def forward(self, x):                       # x: (B, T, n_features)
        _, T, _ = x.shape
        _, (h, _) = self.encoder(x)             # h: (num_layers, B, hidden)
        z = self.to_latent(h[-1])               # (B, latent)
        dec_in = self.from_latent(z).unsqueeze(1).repeat(1, T, 1)
        dec_out, _ = self.decoder(dec_in)
        return self.out(dec_out), z

# Window-level score: mean squared error over time and features
# x_hat, _ = model(windows); score = ((x_hat - windows) ** 2).mean(dim=(1, 2))
```

#### Convolutional Autoencoder for Visual Inspection

```python
class ConvAE(nn.Module):
    """Expects (B, 1, 64, 64) inputs normalized to [0, 1]."""
    def __init__(self, latent_dim=128):
        super().__init__()
        self.enc = nn.Sequential(
            nn.Conv2d(1, 32, 4, 2, 1), nn.ReLU(),     # 32x32
            nn.Conv2d(32, 64, 4, 2, 1), nn.ReLU(),    # 16x16
            nn.Conv2d(64, 128, 4, 2, 1), nn.ReLU(),   # 8x8
            nn.Flatten(),
            nn.Linear(128 * 8 * 8, latent_dim),
        )
        self.fc = nn.Linear(latent_dim, 128 * 8 * 8)
        self.dec = nn.Sequential(
            nn.ConvTranspose2d(128, 64, 4, 2, 1), nn.ReLU(),
            nn.ConvTranspose2d(64, 32, 4, 2, 1), nn.ReLU(),
            nn.ConvTranspose2d(32, 1, 4, 2, 1), nn.Sigmoid(),
        )

    def forward(self, x):
        z = self.enc(x)
        h = self.fc(z).view(-1, 128, 8, 8)
        return self.dec(h), z

# Pixel-wise squared error maps highlight defect locations:
# anomaly_map = (x - x_hat) ** 2
```

#### Denoising Training Step

```python
def dae_step(model, xb, opt, noise_std=0.1):
    x_noisy = xb + noise_std * torch.randn_like(xb)
    x_hat, _ = model(x_noisy)
    loss = F.mse_loss(x_hat, xb)       # target is the clean input
    opt.zero_grad()
    loss.backward()
    opt.step()
    return loss.item()
```

#### Generating Synthetic Samples

```python
@torch.no_grad()
def sample_vae(model, n, latent_dim):
    z = torch.randn(n, latent_dim)       # draw from the prior N(0, I)
    return model.decode(z)               # decode to sensor space (scaled units)

# Invert scaling: scaler.inverse_transform(sample_vae(vae, 100, 3).numpy())
```

Synthetic samples from a VAE trained on a single regime reflect only that regime. For rare-fault augmentation, a CVAE conditioned on fault class is a more typical choice. The physical plausibility of generated samples should be validated, for example with domain constraints or a downstream-task evaluation.

#### Exporting for Edge Inference

```python
ae.eval()
dummy = torch.randn(1, 6)
torch.onnx.export(
    ae, dummy, "ae_monitor.onnx",
    input_names=["sensors"], output_names=["reconstruction", "latent"],
    dynamic_axes={"sensors": {0: "batch"}},
)
```

ONNX export options, supported operators, and quantization workflows differ across PyTorch and runtime versions. Verify numerical parity between the exported and original models on a held-out set before deployment.

---

### Industrial Applications

| Application | Data | Model choice | Notes |
| --- | --- | --- | --- |
| **Predictive maintenance (rotating machinery)** | Vibration, current, acoustic emission | 1D Conv-AE or spectrogram Conv-AE | Train on healthy-state data; track score trend for degradation |
| **Process monitoring** | Multivariate historian tags (for example, the Tennessee Eastman benchmark) | Dense AE, VAE, LSTM-AE | Pair residual score with latent $T^2$; per-tag attribution for root cause |
| **Visual surface inspection** | Images of parts, wafers, textiles (for example, the MVTec AD benchmark) | Conv-AE, Conv-VAE | Anomaly map by pixel residual; blur limits detection of fine defects |
| **Cybersecurity of ICS/CPS** | Network flows, actuator and sensor traces (for example, the SWaT testbed) | LSTM-AE, VAE | Detects sensor spoofing and process-aware attacks that violate learned correlations |
| **Virtual sensing and imputation** | Partially observed sensor vectors | Denoising AE, VAE with masked inputs | Reconstruct missing or failed channels |
| **Signal denoising** | Noisy measurements | Denoising AE | Preserve signal structure while removing noise |
| **Data compression at the edge** | High-rate streams | Undercomplete AE, VQ-VAE | Trade fidelity for bandwidth; reconstruct on the server |
| **Operating regime discovery** | Long historian records | VAE latent embedding plus clustering | Segment start-up, steady state, grade changes |
| **Remaining useful life (RUL) features** | Run-to-failure data (for example, NASA C-MAPSS) | AE-derived health indicator feeding a regressor | Latent trajectory or error trend as a degradation proxy |
| **Digital twin synchronization** | Twin-versus-plant sensor streams | VAE as learned observation or surrogate model | Residuals indicate twin-plant divergence |
| **Synthetic data generation** | Scarce fault records | CVAE | Validate realism before use for training |

**Example**

A bearing monitoring system on a conveyor drive samples three-axis accelerometer data at several kHz. A pipeline segments the stream into fixed-length windows, computes a log-magnitude spectrogram per window, and feeds it to a Conv-AE trained only on a month of healthy operation. Windows whose reconstruction error exceeds the 99.9th percentile of healthy validation scores for several consecutive windows raise a maintenance alert. The score trend over weeks is displayed alongside temperature and load, so engineers can distinguish gradual degradation from load-induced transients.

---

### Choosing Between AE and VAE

| Criterion | Autoencoder | Variational Autoencoder |
| --- | --- | --- |
| Objective | Reconstruction error | ELBO (reconstruction plus KL) |
| Latent code | Deterministic point | Distribution $q_\phi(z\mid x)$ |
| Generative sampling | Not principled | Sample from prior and decode |
| Latent space structure | Can be irregular | Regularized toward the prior; smoother interpolation |
| Training stability | Simple | Needs attention to KL balance and collapse |
| Reconstruction sharpness | Typically sharper | Typically blurrier at high $\beta$ |
| Anomaly score | Residual | Residual, negative ELBO, or reconstruction probability |
| Uncertainty | None built-in | Posterior variance available |
| Typical use | Fast, simple monitoring | Generative needs, uncertainty, structured latent space |

**Comparison with other generative approaches** (for orientation):

| Model family | Training | Likelihood | Sampling | Notes |
| --- | --- | --- | --- | --- |
| VAE | Stable | Lower bound (ELBO) | Fast, single pass | Blurry outputs are common |
| GAN | Adversarial, can be unstable | None | Fast | Sharp samples; mode coverage concerns |
| Normalizing flow | Stable | Exact | Fast | Architectural constraints (invertibility) |
| Diffusion model | Stable | Bound or approximate | Slow (iterative) | High fidelity; heavier compute |

---

### Design Guidelines and Heuristics

These are common engineering heuristics, not guarantees; validate each on your own data.

- **Latent dimension**: start from the number of independent process degrees of freedom you expect, or from the PCA component count that explains most variance. Then tune on validation reconstruction error and anomaly-detection performance. Too small a latent dimension raises the false-alarm rate on normal data; too large allows the model to reconstruct anomalies.
- **Normalization**: fit scalers on healthy training data only. Use per-sensor standardization or robust scaling. Reconstruction error is scale-dependent, so unscaled tags with large ranges dominate the score.
- **Window length**: should span the dominant dynamics (for example, several cycles of a periodic process). Overlapping windows increase sample count but create correlated samples; split train and validation by time rather than randomly to avoid leakage.
- **Training data hygiene**: remove known faults, start-ups, and maintenance periods or model them as separate regimes. Contamination teaches the model to reconstruct faults.
- **Regimes**: if normal operation is multimodal (different products, speeds, loads), add regime indicators as inputs, train a CVAE, or train per-regime models. Otherwise a regime change can look like an anomaly.
- **Regularization**: use weight decay, dropout, or noise injection; apply early stopping on healthy validation loss.
- **Optimization**: Adam with a learning rate near $10^{-3}$ is a common starting point; reduce on plateau.
- **VAE specifics**: use KL annealing, monitor KL per latent dimension, clamp `logvar`, and tune $\beta$ on anomaly-detection validation metrics rather than reconstruction alone.
- **Score smoothing**: apply exponentially weighted moving averages or persistence rules to reduce alarm chatter in noisy signals.

---

### Evaluation

| Metric | Use |
| --- | --- |
| **AUROC / AUPRC** | Threshold-free ranking quality; AUPRC is more informative under heavy class imbalance |
| **Precision, recall, F1 at a threshold** | Operational performance at the chosen alarm setting |
| **False alarms per day (or per 1000 hours)** | The metric operators care about most |
| **Detection delay / lead time** | How early before failure an alert fires |
| **Reconstruction error on held-out healthy data** | Sanity check against overfitting |
| **Attribution accuracy** | Whether top residual features match the true faulty component |

Time-series anomaly evaluation is sensitive to protocol. The "point-adjust" convention, which counts an entire anomaly segment as detected if any point is flagged, has been reported in the literature to inflate scores. Report segment-level metrics and detection delay alongside point-wise numbers, and always use time-ordered splits.

---

### Failure Modes and Limitations

- **Over-generalization**: a sufficiently expressive AE can reconstruct anomalies well, producing missed detections. Reduce capacity, add denoising, or use latent-space scores.
- **Out-of-distribution likelihood issues**: deep generative models, VAEs included, have been reported to assign high likelihood to some out-of-distribution inputs (for example, simpler images). Reconstruction-based scores are therefore not a guarantee of detection; validate against realistic fault scenarios.
- **Distribution shift and drift**: sensor aging, recalibration, seasonal conditions, and process changes shift the healthy distribution and raise false alarms. Monitor score distributions, and schedule controlled retraining with change-management review.
- **Weak interpretability**: residual attribution is indicative, not causal. A fault in one component can propagate residuals to correlated sensors. Treat attribution as a triage aid.
- **Threshold fragility**: percentile thresholds depend on the size and representativeness of the validation set.
- **Silent sensor faults**: if a dead or stuck sensor appears during training, the model learns it as normal. Include data-quality checks upstream.
- **Safety-critical use**: unsupervised anomaly detectors are advisory components. For safety functions, rely on certified safety systems and engineering standards, and treat ML scores as decision support.

---

### Operational Considerations (MLOps for CPS)

- **Latency and footprint**: small dense, 1D-conv, or compact LSTM models are typically feasible on industrial PCs and gateways; benchmark on target hardware, since throughput varies by device and runtime.
- **Quantization and pruning**: 8-bit quantization can reduce memory and latency; verify the effect on threshold calibration, because reconstruction-error distributions can shift.
- **Data interfaces**: sensor values commonly arrive via OPC UA or MQTT; ensure consistent timestamps, sampling rates, and handling of missing values between training and inference.
- **Versioning and lineage**: store model weights, scaler parameters, thresholds, training-data ranges, and window configuration together as one versioned artifact.
- **Monitoring**: track input feature statistics, score distributions, alarm rates, and operator feedback; use these as triggers for review and retraining.
- **Human-in-the-loop**: feed confirmed false and true alarms back into threshold tuning and, where available, into semi-supervised refinement.

---

**Key Points**

- AEs learn compressed representations by reconstructing inputs; the bottleneck or regularizer prevents trivial identity mapping.
- VAEs maximize the ELBO: reconstruction quality minus a KL penalty that keeps the posterior near a prior, using the reparameterization trick for gradient flow.
- Anomaly detection trains on healthy data and scores new data by reconstruction error, negative ELBO, or latent-space distance.
- Practical success depends on data hygiene, regime handling, threshold calibration, and drift monitoring more than on model depth.

**Conclusion**

Autoencoders offer a simple, fast, label-efficient route to monitoring and representation learning on industrial sensor and image data, while variational autoencoders add generative capability, uncertainty-aware scoring, and a regularized latent space. Choosing between them depends on whether the application needs sampling and structured latents (VAE) or maximal reconstruction sharpness and simplicity (AE). In both cases, disciplined evaluation on time-ordered data and operational monitoring determine real-world value.

**Related Topics**

- Conditional VAEs and regime-aware anomaly detection
- $\beta$-VAE, disentanglement, and information bottleneck theory
- VQ-VAE and discrete latent representations
- Temporal and sequential VAEs for multivariate time series
- Normalizing flows, GANs, and diffusion models for industrial data synthesis
- Multivariate statistical process control (PCA, Hotelling's $T^2$, SPE) as classical baselines
- Extreme value theory for threshold setting
- Explainability for anomaly detection (residual attribution, SHAP on reconstruction scores)
- Edge AI deployment: ONNX, quantization, and model compression
- Concept drift detection and continual learning for CPS
- Digital twins with learned surrogate and latent state models