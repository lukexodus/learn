## Generative Adversarial Networks and Synthetic Data


### Overview and Industrial Motivation

A **generative adversarial network (GAN)** is a pair of neural networks trained against each other: a **generator** $G$ maps random noise to synthetic samples, and a **discriminator** (or *critic*) $D$ tries to tell synthetic samples from real ones. Training pushes the generator's output distribution $p_g$ toward the real data distribution $p_{data}$ without ever writing down $p_{data}$ explicitly. **Synthetic data** is artificially produced data that mimics the statistical, structural, or physical properties of real data. It may come from physics-based simulators, statistical resampling, or learned generative models such as GANs.

In Cyber-Physical Systems (CPS) and Industry 4.0, synthetic data addresses recurring problems:

- **Rare failures and class imbalance.** Plants run normally almost all the time, so fault examples are scarce, expensive, or unsafe to collect.
- **Labeling cost.** Annotating defect images or fault segments requires domain experts. Synthetic generation can produce labels as a by-product, for example from a defect mask.
- **Privacy and confidentiality.** Process data can expose recipes, throughput, or customer information. Synthetic surrogates can support data sharing among suppliers, integrators, and researchers, subject to rigorous privacy evaluation.
- **Simulation-to-reality gap.** Simulators and digital twins are cheap and controllable, but their outputs differ from real sensor and image statistics. GAN-based refinement and domain translation can narrow the gap.
- **Testing and validation.** Synthetic scenarios (sensor faults, cyberattack traces, unusual operating conditions) let teams stress-test monitoring and control software before deployment.
- **Small datasets for new assets.** A newly commissioned machine has little history. Generators trained or fine-tuned on related machines can supplement it.

**Key Points**

- GANs learn to sample from a data distribution through an adversarial game rather than an explicit likelihood.
- Synthetic data is only valuable if it is validated for fidelity, utility, privacy, and physical plausibility against held-out *real* data.
- GANs are one tool among several (simulators, VAEs, flows, diffusion models, oversampling). The best industrial solution is often a hybrid of physics and learning.

---

### Synthetic Data Taxonomy

| Family | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| **Physics-based simulation / digital twin** | Solve ODE/PDE, FEM, discrete-event, or multibody models | Physically consistent, controllable, labels are exact, can create unsafe scenarios | Model-form error; simulation-to-reality gap; calibration effort |
| **Classical augmentation** | Jitter, scaling, time warping, window slicing, cropping, flipping, color shifts | Cheap, no training needed | Limited novelty; can break physics (for example, flipping a time series with a causal direction) |
| **Interpolation / oversampling (SMOTE and variants)** | Interpolate between minority-class neighbors | Simple for tabular data | Ignores temporal structure; can create samples in invalid regions |
| **Statistical models** | Copulas, Gaussian mixtures, Bayesian networks, autoregressive models | Interpretable, fast | Limited capacity for high-dimensional nonlinear data |
| **Deep generative models** | GANs, VAEs, normalizing flows, diffusion models, autoregressive transformers | Capture complex distributions | Need data, careful validation, risk of memorization or implausible samples |
| **Hybrid** | Simulator output refined or constrained by a learned model; physics-informed losses | Combines realism and consistency | More complex pipeline |

---

### GAN Fundamentals

#### The Adversarial Game

Let $z\sim p_z$ be noise (typically $\mathcal{N}(0,I)$), $G_\theta(z)$ the generator, and $D_\phi(x)\in(0,1)$ the discriminator's estimated probability that $x$ is real. The original GAN objective is a two-player minimax game:

$$\min_G\max_D\; V(D,G)=\mathbb{E}_{x\sim p_{data}}\left[\log D(x)\right]+\mathbb{E}_{z\sim p_z}\left[\log\left(1-D(G(z))\right)\right]$$

For a fixed generator, the optimal discriminator is:

$$D^*(x)=\frac{p_{data}(x)}{p_{data}(x)+p_g(x)}$$

Substituting $D^*$ gives:

$$V(D^*,G)=-\log 4+2\,\mathrm{JS}\left(p_{data}\,\Vert\,p_g\right)$$

where $\mathrm{JS}$ is the Jensen-Shannon divergence. In theory, the global optimum is $p_g=p_{data}$ with $D^*(x)=\tfrac{1}{2}$. In practice, networks have finite capacity, optimization is not performed to optimality in the inner loop, and the game need not converge.

#### Non-Saturating Generator Loss

Early in training the discriminator easily rejects fakes, so $\log(1-D(G(z)))$ saturates and gives weak gradients. The standard fix is to train the generator to maximize $\log D(G(z))$ instead:

$$\mathcal{L}_G=-\mathbb{E}_{z}\left[\log D(G(z))\right]$$

#### Training Loop

1. Sample a minibatch of real data $\{x_i\}$ and noise $\{z_i\}$.
2. Update $D$ to increase its ability to separate real from generated samples (one or several steps).
3. Update $G$ to make $D$ misclassify its samples.
4. Repeat, monitoring sample quality and diagnostic metrics (loss curves alone are weak indicators of quality).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320" width="100%" role="img" aria-label="Conditional GAN architecture (svg_diagram)" font-family="sans-serif" font-size="14" color="#555">
<title>Conditional GAN architecture (svg_diagram)</title>
<text x="350" y="22" text-anchor="middle" fill="currentColor" font-weight="bold">Conditional GAN architecture (svg_diagram)</text>
<rect x="20" y="75" width="90" height="36" fill="none" stroke="currentColor" stroke-width="2" />
<text x="65" y="98" text-anchor="middle" fill="currentColor">z ~ N(0, I)</text>
<rect x="20" y="135" width="90" height="36" fill="none" stroke="currentColor" stroke-width="2" />
<text x="65" y="158" text-anchor="middle" fill="currentColor">condition y</text>
<polygon points="150,85 290,105 290,165 150,185" fill="none" stroke="currentColor" stroke-width="2" />
<text x="220" y="140" text-anchor="middle" fill="currentColor">Generator G</text>
<line x1="110" y1="93" x2="150" y2="115" stroke="currentColor" stroke-width="2" marker-end="url(#arrGAN)" />
<line x1="110" y1="153" x2="150" y2="150" stroke="currentColor" stroke-width="2" marker-end="url(#arrGAN)" />
<rect x="315" y="115" width="70" height="40" fill="none" stroke="currentColor" stroke-width="2" />
<text x="350" y="140" text-anchor="middle" fill="currentColor">fake x̃</text>
<line x1="290" y1="135" x2="315" y2="135" stroke="currentColor" stroke-width="2" marker-end="url(#arrGAN)" />
<rect x="315" y="230" width="70" height="40" fill="none" stroke="currentColor" stroke-width="2" />
<text x="350" y="255" text-anchor="middle" fill="currentColor">real x</text>
<polygon points="430,100 570,125 570,185 430,210" fill="none" stroke="currentColor" stroke-width="2" />
<text x="500" y="160" text-anchor="middle" fill="currentColor">Discriminator D</text>
<line x1="385" y1="135" x2="430" y2="145" stroke="currentColor" stroke-width="2" marker-end="url(#arrGAN)" />
<line x1="385" y1="250" x2="440" y2="195" stroke="currentColor" stroke-width="2" marker-end="url(#arrGAN)" />
<rect x="600" y="135" width="85" height="40" fill="none" stroke="currentColor" stroke-width="2" />
<text x="642" y="160" text-anchor="middle" fill="currentColor">real / fake</text>
<line x1="570" y1="155" x2="600" y2="155" stroke="currentColor" stroke-width="2" marker-end="url(#arrGAN)" />
<path d="M 500,112 L 500,55 L 220,55 L 220,95" fill="none" stroke="currentColor" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrGAN)" />
<text x="360" y="48" text-anchor="middle" fill="currentColor" font-size="12">gradient signal to G</text>
<text x="350" y="305" text-anchor="middle" fill="currentColor">D learns to separate real from fake · G learns to fool D</text>
</svg>

#### Why GAN Training Is Hard

| Problem | Description | Typical mitigations |
| --- | --- | --- |
| **Mode collapse** | The generator produces a few high-reward samples (for example, only the most common operating regime) and ignores other modes, including rare faults | WGAN-GP, minibatch discrimination, unrolled GANs, conditioning on class or regime, PacGAN-style packing |
| **Vanishing gradients** | A near-perfect discriminator provides little useful gradient | Non-saturating loss, Wasserstein loss, balanced update schedules, instance noise |
| **Non-convergence and oscillation** | Simultaneous gradient dynamics can cycle rather than converge | Two time-scale update rule (different learning rates for $G$ and $D$), spectral normalization, gradient penalties, exponential moving average of generator weights |
| **Overfitting of $D$ on small datasets** | Industrial datasets are small, so $D$ memorizes the training set | Differentiable augmentation, adaptive discriminator augmentation, dropout, smaller critic, early stopping |
| **Uninformative loss curves** | GAN losses do not track sample quality monotonically (except approximately for the Wasserstein critic) | Track task-level metrics, fixed-seed sample grids, statistical tests |
| **Memorization / leakage** | The generator can reproduce training records | Distance-to-closest-record checks, membership inference tests, differentially private training (with utility cost) |

---

### Loss Functions and GAN Variants

#### Loss Variants

| Variant | Core idea | Key equation or rule |
| --- | --- | --- |
| **Standard (JS) GAN** | Binary cross-entropy discrimination | $V(D,G)$ above |
| **LSGAN** | Least-squares loss gives non-vanishing gradients for samples far from the decision boundary | $\min_D \tfrac12\mathbb{E}[(D(x)-1)^2]+\tfrac12\mathbb{E}[D(G(z))^2]$ |
| **Hinge GAN** | Margin-based loss, widely used with spectral normalization | $\mathcal{L}_D=\mathbb{E}[\max(0,1-D(x))]+\mathbb{E}[\max(0,1+D(G(z)))]$ |
| **WGAN** | Critic approximates the Wasserstein-1 distance | See below |
| **WGAN-GP** | Gradient penalty enforces approximate 1-Lipschitz critic | See below |
| **R1 regularization** | Penalizes critic gradient on real data | $\tfrac{\gamma}{2}\mathbb{E}_{x\sim p_{data}}\lVert\nabla_x D(x)\rVert_2^2$ |

**Wasserstein GAN.** The Wasserstein-1 (earth mover's) distance has the Kantorovich-Rubinstein dual form:

$$W_1(p_r,p_g)=\sup_{\lVert f\rVert_L\le 1}\;\mathbb{E}_{x\sim p_r}\left[f(x)\right]-\mathbb{E}_{x\sim p_g}\left[f(x)\right]$$

The critic $f$ is not a probability (no sigmoid) and must be 1-Lipschitz. It provides useful gradients even when $p_r$ and $p_g$ have non-overlapping support, which is common for low-dimensional manifolds embedded in sensor space.

**WGAN-GP** enforces the Lipschitz constraint softly with a gradient penalty on interpolated points:

$$\mathcal{L}_{critic}=\mathbb{E}_{\tilde{x}\sim p_g}\left[D(\tilde{x})\right]-\mathbb{E}_{x\sim p_r}\left[D(x)\right]+\lambda\,\mathbb{E}_{\hat{x}}\left[\left(\lVert\nabla_{\hat{x}}D(\hat{x})\rVert_2-1\right)^2\right]$$

with $\hat{x}=\epsilon x+(1-\epsilon)\tilde{x}$, $\epsilon\sim U[0,1]$, and commonly $\lambda=10$. The generator minimizes $-\mathbb{E}[D(G(z))]$. The critic is usually updated several times per generator step (commonly 5). Batch normalization in the critic is avoided because the penalty is defined per sample; layer normalization or no normalization is typical.

#### Conditional GANs (cGAN)

A conditional GAN feeds side information $y$ (fault class, operating regime, product recipe, load level, defect mask) to both networks:

$$\min_G\max_D\;\mathbb{E}_{x,y}\left[\log D(x\mid y)\right]+\mathbb{E}_{z,y}\left[\log\left(1-D(G(z\mid y)\mid y)\right)\right]$$

Conditioning is the standard way to **target rare classes** or **specific regimes** and to prevent a single mode from dominating.

#### Architecture Families Relevant to Industry

| Family | Data type | Notes |
| --- | --- | --- |
| **DCGAN** | Images | Convolutional generator/discriminator with strided and transposed convolutions; baseline for defect images |
| **StyleGAN family** | High-resolution images | Style-based generator; adaptive discriminator augmentation helps with small datasets |
| **Pix2Pix** | Paired image-to-image | Mask-to-image or sketch-to-image; objective $\mathcal{L}_{cGAN}+\lambda\lVert y-G(x)\rVert_1$ |
| **CycleGAN** | Unpaired image-to-image | Simulation-to-real translation; adds cycle consistency (below) |
| **SimGAN-style refiners** | Simulated images or signals | Refine simulator output while preserving annotations (below) |
| **RGAN / RCGAN** | Time series | Recurrent generator and discriminator; conditional variant for labeled series |
| **TimeGAN** | Multivariate time series | Combines adversarial training with an embedding space and supervised next-step loss |
| **1D-Conv / TCN GANs** | Time series, vibration | Parallel training, large receptive fields via dilation |
| **CTGAN / CTAB-GAN** | Mixed-type tabular | Mode-specific normalization and conditional sampling for imbalanced categories |
| **GAIN** | Tabular with missing values | Generator imputes, discriminator identifies which entries were imputed |

**CycleGAN cycle-consistency loss.** Two generators $G:X\to Y$ and $F:Y\to X$ are trained with adversarial losses and:

$$\mathcal{L}_{cyc}=\mathbb{E}_{x}\left\lVert F(G(x))-x\right\rVert_1+\mathbb{E}_{y}\left\lVert G(F(y))-y\right\rVert_1$$

**SimGAN-style refinement.** A refiner $R_\theta$ transforms simulated samples $x$ into more realistic ones $\tilde{x}=R_\theta(x)$ while a discriminator separates refined from real samples. A self-regularization term keeps the refinement close to the input, so labels derived from the simulator remain valid:

$$\mathcal{L}_R=\sum_i \ell_{adv}\left(\tilde{x}_i\right)+\lambda\left\lVert\tilde{x}_i-x_i\right\rVert_1$$

**TimeGAN components** (Yoon et al., 2019). An *embedding network* maps sequences to a latent space and a *recovery network* maps back. A *generator* produces latent sequences, a *supervisor* predicts the next latent step from the current one (to learn temporal dynamics), and a *discriminator* operates on latent sequences. Training combines a reconstruction loss $\mathcal{L}_R$, a supervised loss $\mathcal{L}_S$, and an adversarial (unsupervised) loss $\mathcal{L}_U$. The exact loss weighting and schedules differ across implementations.

---

### Synthetic Data Generation Workflow

```mermaid
flowchart TD
    A["Real data: historian, images, event logs"] --> B["Split by time into train, validation, test"]
    B --> C["Preprocess: clean, scale, window, attach regime labels"]
    C --> D["Fit generator on TRAIN split only"]
    D --> E["Sample synthetic data, optionally conditioned on rare classes"]
    E --> F{"Quality gates"}
    F -->|Fidelity| G1["Marginals, correlations, spectra"]
    F -->|Utility| G2["TSTR on real validation data"]
    F -->|Privacy| G3["Distance to closest record, membership inference"]
    F -->|Physics| G4["Constraint checks, expert review"]
    G1 --> H{"All gates pass?"}
    G2 --> H
    G3 --> H
    G4 --> H
    H -->|No| D
    H -->|Yes| I["Tag as synthetic, version, store with lineage"]
    I --> J["Use: augmentation, testing, sharing, simulation refinement"]
    J --> K["Final evaluation on untouched real TEST split"]
```

**Rule of leakage control.** Split the real data into train, validation, and test sets *before* fitting any generator. Fit the generator on the training split only. Never place synthetic samples in the validation or test sets. Time-series data must be split chronologically, not randomly.

---

### Implementation Examples (PyTorch)

All code below is a reference implementation. Exact behavior and numeric results vary with library version, hardware, random seed, and data.

#### Synthetic Sensor Windows (Toy Dataset)

```python
import numpy as np
import torch
import torch.nn as nn
import torch.nn.functional as F
from torch.utils.data import DataLoader, TensorDataset
from sklearn.model_selection import train_test_split

T, C, N_CLASSES, Z_DIM = 64, 4, 3, 32


def simulate_windows(n, cls, rng):
    """Class 0: healthy. Class 1: high-frequency harmonic fault. Class 2: DC offset fault."""
    t = np.linspace(0, 1, T, endpoint=False)
    out = np.empty((n, C, T), dtype=np.float32)
    for i in range(n):
        f0 = rng.uniform(4, 6)
        base = np.sin(2 * np.pi * f0 * t + rng.uniform(0, 2 * np.pi))
        sig = np.stack([base,
                        0.6 * np.roll(base, 3),
                        0.3 * base ** 2,
                        0.5 * np.cos(2 * np.pi * f0 * t)])
        if cls == 1:
            sig[0] += 0.4 * np.sin(2 * np.pi * 5 * f0 * t)
        if cls == 2:
            sig[2] += 0.5
        out[i] = sig + 0.05 * rng.standard_normal((C, T))
    return out
```

#### Conditional 1D-Convolutional Generator and Critic

```python
class Generator(nn.Module):
    def __init__(self, z_dim=Z_DIM, n_classes=N_CLASSES, channels=C, length=T, base=64):
        super().__init__()
        self.length, self.base = length, base
        self.embed = nn.Embedding(n_classes, z_dim)
        self.fc = nn.Linear(2 * z_dim, base * 4 * (length // 4))
        self.net = nn.Sequential(
            nn.ConvTranspose1d(base * 4, base * 2, 4, 2, 1), nn.BatchNorm1d(base * 2), nn.ReLU(),
            nn.ConvTranspose1d(base * 2, base, 4, 2, 1), nn.BatchNorm1d(base), nn.ReLU(),
            nn.Conv1d(base, channels, 3, 1, 1), nn.Tanh(),   # outputs in [-1, 1]
        )

    def forward(self, z, y):
        h = torch.cat([z, self.embed(y)], dim=1)
        h = self.fc(h).view(-1, self.base * 4, self.length // 4)
        return self.net(h)                                    # (B, C, T)


class Critic(nn.Module):
    """WGAN critic: no sigmoid, no batch norm."""
    def __init__(self, n_classes=N_CLASSES, channels=C, length=T, base=64):
        super().__init__()
        self.embed = nn.Embedding(n_classes, length)
        self.net = nn.Sequential(
            nn.Conv1d(channels + 1, base, 4, 2, 1), nn.LeakyReLU(0.2),
            nn.Conv1d(base, base * 2, 4, 2, 1), nn.LeakyReLU(0.2),
            nn.Conv1d(base * 2, base * 4, 4, 2, 1), nn.LeakyReLU(0.2),
            nn.Flatten(),
            nn.Linear(base * 4 * (length // 8), 1),
        )

    def forward(self, x, y):
        y_map = self.embed(y).unsqueeze(1)                    # (B, 1, T) label channel
        return self.net(torch.cat([x, y_map], dim=1)).squeeze(1)
```

#### Gradient Penalty and Training Loop

```python
def gradient_penalty(critic, real, fake, y, lam=10.0):
    eps = torch.rand(real.size(0), 1, 1, device=real.device)
    x_hat = (eps * real + (1 - eps) * fake).requires_grad_(True)
    d_hat = critic(x_hat, y)
    grads = torch.autograd.grad(outputs=d_hat, inputs=x_hat,
                                grad_outputs=torch.ones_like(d_hat),
                                create_graph=True)[0]
    grad_norm = grads.flatten(1).norm(2, dim=1)
    return lam * ((grad_norm - 1.0) ** 2).mean()


def train_wgan_gp(G, D, x, y, epochs=200, batch=64, n_critic=5, lr=1e-4, device="cpu"):
    G.to(device); D.to(device)
    opt_g = torch.optim.Adam(G.parameters(), lr=lr, betas=(0.0, 0.9))
    opt_d = torch.optim.Adam(D.parameters(), lr=lr, betas=(0.0, 0.9))
    loader = DataLoader(TensorDataset(x, y), batch_size=batch, shuffle=True, drop_last=True)
    step = 0
    for _ in range(epochs):
        for xb, yb in loader:
            xb, yb = xb.to(device), yb.to(device)

            # --- critic update ---
            z = torch.randn(batch, Z_DIM, device=device)
            with torch.no_grad():
                fake = G(z, yb)
            d_loss = D(fake, yb).mean() - D(xb, yb).mean() + gradient_penalty(D, xb, fake, yb)
            opt_d.zero_grad(set_to_none=True)
            d_loss.backward()
            opt_d.step()

            # --- generator update every n_critic critic steps ---
            step += 1
            if step % n_critic == 0:
                z = torch.randn(batch, Z_DIM, device=device)
                g_loss = -D(G(z, yb), yb).mean()
                opt_g.zero_grad(set_to_none=True)
                g_loss.backward()
                opt_g.step()
    return G


@torch.no_grad()
def generate(G, cls, n, device="cpu"):
    G.eval()
    z = torch.randn(n, Z_DIM, device=device)
    y = torch.full((n,), cls, dtype=torch.long, device=device)
    return G(z, y).cpu().numpy()
```

#### Imbalanced Dataset, Rare-Class Augmentation, and TSTR Evaluation

```python
from sklearn.ensemble import RandomForestClassifier
from sklearn.metrics import f1_score

rng = np.random.default_rng(0)
torch.manual_seed(0)

counts = {0: 2000, 1: 120, 2: 120}                  # heavy class imbalance
xs = [simulate_windows(n, c, rng) for c, n in counts.items()]
ys = [np.full(n, c) for c, n in counts.items()]
x_all, y_all = np.concatenate(xs), np.concatenate(ys)

# 1) Split FIRST (stratified here; use chronological splits for real time series)
x_tr, x_te, y_tr, y_te = train_test_split(x_all, y_all, test_size=0.3,
                                          stratify=y_all, random_state=0)

# 2) Scale to [-1, 1] per channel using TRAIN statistics only
lo = x_tr.min(axis=(0, 2), keepdims=True)
hi = x_tr.max(axis=(0, 2), keepdims=True)
scale = lambda a: np.clip(2 * (a - lo) / (hi - lo + 1e-8) - 1, -1, 1).astype(np.float32)
x_tr_s, x_te_s = scale(x_tr), scale(x_te)

# 3) Train the conditional generator on the training split
G, D = Generator(), Critic()
G = train_wgan_gp(G, D, torch.from_numpy(x_tr_s), torch.from_numpy(y_tr).long(), epochs=150)

# 4) Generate synthetic windows for the minority classes
n_major = int((y_tr == 0).sum())
syn_x = [generate(G, c, n_major - int((y_tr == c).sum())) for c in (1, 2)]
syn_y = [np.full(len(a), c) for a, c in zip(syn_x, (1, 2))]
syn_x, syn_y = np.concatenate(syn_x), np.concatenate(syn_y)


def macro_f1(x_fit, y_fit, x_eval, y_eval):
    clf = RandomForestClassifier(n_estimators=200, random_state=0)
    clf.fit(x_fit.reshape(len(x_fit), -1), y_fit)
    return f1_score(y_eval, clf.predict(x_eval.reshape(len(x_eval), -1)), average="macro")


# Baseline vs augmented, ALWAYS evaluated on real held-out data
f1_real_only = macro_f1(x_tr_s, y_tr, x_te_s, y_te)
f1_augmented = macro_f1(np.concatenate([x_tr_s, syn_x]),
                        np.concatenate([y_tr, syn_y]), x_te_s, y_te)

# TSTR: Train on Synthetic only, Test on Real
x_syn_all = np.concatenate([generate(G, c, 500) for c in range(N_CLASSES)])
y_syn_all = np.repeat(np.arange(N_CLASSES), 500)
f1_tstr = macro_f1(x_syn_all, y_syn_all, x_te_s, y_te)

print("Real only:", f1_real_only, "| Real + synthetic:", f1_augmented, "| TSTR:", f1_tstr)
```

**Output**

Numeric values depend on seed, epochs, and library versions, so no fixed numbers are guaranteed. Qualitative expectations (illustrative):

- The augmented model's macro-F1 on the real test split may improve over the real-only baseline when the generator captures minority-class structure. It may also show no gain, or degrade, if the generator collapses or produces implausible samples.
- TSTR close to the real-only baseline indicates the synthetic data preserves class-discriminative information. A large gap indicates missing structure.
- Improvement must be judged on real held-out data with repeated seeds; a single run is weak evidence.

#### Fidelity and Privacy Diagnostics

```python
from scipy.stats import ks_2samp
from sklearn.neighbors import NearestNeighbors


def marginal_ks(real, syn):
    """Per-channel two-sample KS statistic on pooled values (lower is closer)."""
    return [ks_2samp(real[:, c].ravel(), syn[:, c].ravel()).statistic
            for c in range(real.shape[1])]


def corr_gap(real, syn):
    """Mean absolute difference of inter-channel correlation matrices."""
    def corr(a):
        return np.corrcoef(a.transpose(1, 0, 2).reshape(a.shape[1], -1))
    return float(np.abs(corr(real) - corr(syn)).mean())


def mean_psd(x):
    """Average power spectrum per channel; compare real vs synthetic spectral shape."""
    return (np.abs(np.fft.rfft(x, axis=-1)) ** 2).mean(axis=0)


def dcr(x_syn, x_ref):
    """Distance to closest record from each synthetic sample to a reference set."""
    nn_ = NearestNeighbors(n_neighbors=1).fit(x_ref.reshape(len(x_ref), -1))
    d, _ = nn_.kneighbors(x_syn.reshape(len(x_syn), -1))
    return d.ravel()


# Memorization check: synthetic samples should NOT be systematically closer to the
# training set than to a real holdout set of the same size.
# np.median(dcr(syn_x, x_tr_s)) vs np.median(dcr(syn_x, x_te_s))
```

If synthetic samples are markedly closer to training records than to holdout records, the generator may be memorizing. Distance-based checks are a screening heuristic, not a formal privacy guarantee.

#### Tabular Data with CTGAN (Library Usage)

```python
# pip install ctgan   (API details differ between package versions; check the docs)
from ctgan import CTGAN
import pandas as pd

df = pd.read_csv("process_snapshots.csv")          # mixed continuous + categorical columns
discrete = ["machine_mode", "fault_code"]

model = CTGAN(epochs=300)
model.fit(df, discrete_columns=discrete)
synthetic_df = model.sample(5000)

# Conditional sampling of a rare category is supported in some versions:
# model.sample(500, condition_column="fault_code", condition_value="F07")
```

CTGAN handles multimodal continuous columns with *mode-specific normalization* (a per-column mixture model assigns each value to a mode and normalizes within it) and handles imbalanced categorical columns with a *conditional vector* and *training-by-sampling*. PLC state variables, setpoints, and alarm codes are typical discrete columns.

---

### Evaluating Synthetic Data

Evaluation must cover four axes at once. Strong performance on one axis does not imply the others.

| Axis | Question | Methods |
| --- | --- | --- |
| **Fidelity** | Does synthetic data look statistically like real data? | Marginal tests (KS, Wasserstein), correlation matrix difference, autocorrelation and cross-correlation, power spectral density, PCA or t-SNE overlay, MMD, FID for images |
| **Diversity / coverage** | Does it cover the full real distribution, including rare modes? | Precision and recall for distributions (k-NN manifold estimates), density and coverage metrics, per-class and per-regime comparisons |
| **Utility** | Is it useful for the downstream task? | TSTR (train on synthetic, test on real), TRTS (train on real, test on synthetic), augmentation gain on real validation data, discriminative and predictive scores |
| **Privacy** | Does it leak real records or attributes? | Distance to closest record, membership inference attacks, attribute inference, differentially private training (accepting a utility cost) |
| **Physical plausibility** | Does it obey domain constraints? | Conservation laws, range and rate-of-change limits, interlock logic, expert review, simulator consistency checks |

**Metrics worth knowing**

- **TimeGAN-style discriminative score.** Train a post-hoc classifier to separate real from synthetic sequences; report $\lvert\text{accuracy}-0.5\rvert$ on a held-out set (lower is better).
- **Predictive score.** Train a sequence predictor on synthetic data, test on real data; report error (for example, mean absolute error).
- **Fréchet Inception Distance (FID)** for images:

$$\mathrm{FID}=\lVert\mu_r-\mu_g\rVert_2^2+\mathrm{Tr}\left(\Sigma_r+\Sigma_g-2\left(\Sigma_r\Sigma_g\right)^{1/2}\right)$$

where $\mu,\Sigma$ are the mean and covariance of deep features for real ($r$) and generated ($g$) images. A known caveat is domain mismatch: features pretrained on natural images may not reflect industrial image statistics, so domain-specific feature extractors or task-based evaluation are often needed.

- **Maximum Mean Discrepancy (MMD).** A kernel-based two-sample statistic. Kernel choice and bandwidth affect sensitivity.

---

### Industrial Applications

| Application | Data | Typical model | Notes |
| --- | --- | --- | --- |
| **Rare-fault augmentation for classification** | Vibration, current, acoustic windows | Conditional 1D-Conv GAN, TimeGAN, RCGAN | Condition on fault class; validate on real faults only |
| **Surface defect synthesis** | Images of metal, textile, wafers, PCB | StyleGAN with adaptive augmentation, Pix2Pix from masks, defect-inpainting GANs | Mask-conditioned generation yields pixel-level labels; check that synthetic defects match real defect appearance |
| **Simulation-to-real refinement** | Digital-twin renders or simulated signals | SimGAN-style refiner, CycleGAN | Preserve simulator labels via self-regularization |
| **Privacy-preserving data sharing** | Historian tables, process snapshots | CTGAN, TimeGAN, differentially private variants | Requires formal privacy evaluation; synthetic does not automatically mean anonymous |
| **Intrusion-detection data for ICS / CPS** | Network flows, actuator and sensor traces | cGAN, sequence GANs | Generate attack variants for testing; generated traces may not reflect real attacker behavior, so validate carefully |
| **GAN-based anomaly detection** | Images, multivariate series | AnoGAN, f-AnoGAN, GANomaly, MAD-GAN | See below |
| **Missing-data imputation** | Sensors with dropouts | GAIN | Mask-aware generator and discriminator |
| **Super-resolution / signal restoration** | Low-rate or noisy sensing | SRGAN-style conditional GANs | Check that restored high-frequency content is physically meaningful, not hallucinated |
| **Digital twin scenario generation** | Operating scenarios and disturbances | Conditional generative models plus simulator | Use for stress testing; keep scenarios within validated operating envelopes |
| **Virtual metrology / virtual sensing augmentation** | Process variables with sparse lab measurements | Conditional generators | Treat generated targets as supplementary, never as ground truth |

#### GAN-Based Anomaly Detection

- **AnoGAN.** Train a GAN on normal data only. At test time, search for a latent code $z_\gamma$ whose generated sample best matches the query $x$, and score $A(x)=(1-\lambda)R(x)+\lambda\,D_{feat}(x)$, with residual loss $R(x)=\lVert x-G(z_\gamma)\rVert_1$ and a feature-matching discrimination loss $D_{feat}$. The per-sample latent search is slow.
- **f-AnoGAN.** Adds an encoder trained to map $x$ to $z$, replacing iterative search with a fast forward pass.
- **GANomaly.** Uses an encoder-decoder-encoder generator. Anomaly score is the distance between the latent code of the input and the latent code of its reconstruction.
- **MAD-GAN.** Applies LSTM GANs to multivariate time series and combines reconstruction and discrimination scores.

GAN-based detectors are generally harder to train and calibrate than autoencoder-based detectors. Choose them when adversarial sharpness is valuable (for example, fine image texture) and compare against simpler baselines.

---

### Choosing a Generative Approach

| Criterion | GAN | VAE | Normalizing flow | Diffusion model | Simulator / twin |
| --- | --- | --- | --- | --- | --- |
| Sample sharpness | High | Often blurrier | Moderate to high | High | Exact (within model assumptions) |
| Training stability | Fragile | Stable | Stable | Stable | Not applicable |
| Exact likelihood | No | Lower bound | Yes | Bound or approximate | Not applicable |
| Sampling cost | Fast (one pass) | Fast | Fast | Slow (iterative) | Varies |
| Mode coverage | Prone to mode dropping | Good | Good | Good | By construction |
| Needs real data | Yes | Yes | Yes | Yes | Needs calibration data only |
| Physical consistency | Not guaranteed | Not guaranteed | Not guaranteed | Not guaranteed | Built in |

[Inference] Diffusion-based generators are increasingly applied to images and time series because of their coverage and stability, at higher sampling cost. Which model family wins depends on the dataset, so benchmark on your data.

**Selection heuristics**

- Rare-fault classification from tabular snapshots: start with SMOTE-style baselines and CTGAN/TVAE, then compare on real validation data.
- Short multivariate sensor windows with labels: conditional 1D-Conv GAN or conditional VAE; TimeGAN for longer dynamics.
- Defect images with masks: mask-conditioned GAN or inpainting; compare against copy-paste augmentation of real defects.
- Existing validated simulator: refine the simulator output (SimGAN, CycleGAN) rather than generating from scratch.
- Strict safety or physical constraints: prefer simulator-driven generation with learned residual corrections.

---

### Physics-Informed and Constrained Generation

Purely data-driven generators can produce samples that violate conservation laws, actuator limits, or interlock logic. Common countermeasures:

- **Physics-based loss terms.** Add a penalty $\lambda_{phys}\,\mathbb{E}\left[\lVert\mathcal{R}(G(z,y))\rVert^2\right]$, where $\mathcal{R}$ is the residual of a known equation or constraint.
- **Hard output transforms.** Use bounded activations or projection layers to enforce ranges, monotonicity, or sign constraints.
- **Residual modeling.** Let the generator learn the difference between a simulator and reality, so the physics baseline is retained.
- **Post-hoc filtering.** Reject samples that fail rule-based validation, and track the rejection rate as a quality signal.
- **Conditioning on physical parameters.** Condition on load, speed, temperature, or recipe so that generated signals correspond to a specified operating point.
- **Domain-expert review.** Have engineers inspect random and worst-case samples, since automated metrics can miss physically meaningless signals.

---

### Design Guidelines and Heuristics

These are common engineering heuristics, not guarantees; validate each on your own data.

- **Start simple.** Test classical augmentation and oversampling baselines first. A GAN is justified only if it outperforms them on real held-out data.
- **Normalize carefully.** Scale to the generator's output range (for example, $[-1,1]$ with `tanh`) using training statistics only. Keep scaler parameters for inverse transformation.
- **Window to match dynamics.** Window length should cover the dominant process cycles. Overlapping windows create correlated samples, so split by time before windowing.
- **Condition on what matters.** Class, regime, and operating-point conditioning reduces mode collapse and supports targeted generation of rare cases.
- **Stabilize training.** Common starting points are WGAN-GP or hinge loss with spectral normalization, Adam with $\beta_1\in[0,0.5]$ and a learning rate around $10^{-4}$ to $2\times10^{-4}$, several critic steps per generator step, and an exponential moving average of generator weights for sampling.
- **Handle small datasets.** Use differentiable augmentation or adaptive discriminator augmentation, smaller networks, early stopping, and transfer learning from related machines or simulators.
- **Monitor beyond the loss.** Log fixed-noise sample grids, per-class statistics, spectra, and a periodic TSTR score.
- **Control the mixing ratio.** The ratio of synthetic to real samples is an empirical hyperparameter. Tune it on real validation data, because too much synthetic data can shift the training distribution away from reality.
- **Preserve rare modes.** Evaluate per class, not only on average, so that a collapsed rare class is visible.
- **Document provenance.** Record generator version, training data window, seed, hyperparameters, and validation metrics.

---

### Risks, Limitations, and Governance

- **Circular validation.** Evaluating a synthetic-data-trained model only on synthetic data hides failures. Final claims must use untouched real data.
- **Train-test leakage.** Fitting the generator on data that later appears in the test set inflates results.
- **Amplified bias and blind spots.** A generator reproduces the coverage of its training data. Fault modes never observed cannot be reliably synthesized; generated "novel" faults are extrapolations, not evidence.
- **Physically implausible samples.** Realistic-looking statistics do not guarantee that samples are achievable by the plant.
- **Privacy is not automatic.** Memorization and membership inference can leak training records. Treat privacy as a measured property with documented tests, and consider formal mechanisms such as differentially private training where required. The legal status of synthetic data under data-protection regimes depends on jurisdiction and assessment; consult legal and compliance experts.
- **Label noise.** For conditional generation, generated samples may not truly belong to the requested class. Audit a sample of each class.
- **Distribution drift.** Generators trained on last year's process become outdated when equipment, materials, or conditions change. Schedule retraining with change-management review.
- **Safety-critical use.** Models trained or tested mainly on synthetic data should not be the sole basis for safety functions. Use certified safety systems, established validation procedures, and real-world acceptance testing.
- **Mislabeled provenance.** Synthetic records mixed into historians or datasets without tags can contaminate later analyses. Mark synthetic data explicitly at the schema level.

---

### Operational Considerations (MLOps for CPS)

- **Lineage and versioning.** Store generator weights, scalers, conditioning vocabularies, training-data ranges, seeds, and evaluation reports as one versioned artifact.
- **Data catalog tagging.** Add a mandatory `is_synthetic` attribute and a generator identifier to every synthetic record or file.
- **Quality gates in CI.** Automate fidelity, utility, privacy, and constraint checks, and block release of datasets that fail thresholds.
- **Reproducibility.** GAN training is sensitive to initialization and non-deterministic GPU kernels; report results over multiple seeds.
- **Compute and deployment.** Training is typically done centrally or in the cloud. Inference for sampling is cheap, so synthetic data can be produced on demand for testing pipelines. Exported generators (for example, via ONNX) require numerical parity checks.
- **Human-in-the-loop.** Feed expert judgments about implausible samples back into constraints and filters.
- **Access control.** Even synthetic datasets can carry residual information, so apply access policies proportionate to the privacy evaluation outcome.

---

**Key Points**

- A GAN trains a generator and a discriminator adversarially; at the theoretical optimum the generator matches the data distribution, but practical training is fragile and needs stabilizing techniques (WGAN-GP, spectral normalization, augmentation, TTUR).
- Conditional GANs are the main tool for targeted generation of rare faults and specific operating regimes; TimeGAN-style, 1D-convolutional, and CTGAN-style models address time series and mixed-type tabular data.
- Synthetic data must be evaluated on fidelity, diversity, utility (TSTR and augmentation gain on real held-out data), privacy, and physical plausibility.
- The generator must be fit on the training split only; synthetic samples never belong in validation or test sets.
- Hybrid approaches that combine simulators or digital twins with learned refinement and physics-informed constraints are often more reliable than purely data-driven generation.

**Conclusion**

GANs and related generative models give industrial teams a way to alleviate data scarcity, class imbalance, and data-sharing constraints in CPS and Industry 4.0 settings. Their value is realized only through disciplined practice: leakage-free splits, simple baselines, conditional and constraint-aware generation, multi-axis evaluation against real held-out data, privacy testing, and clear provenance tracking. Used this way, synthetic data complements, but never replaces, real measurements and physical understanding of the process.

**Related Topics**

- Variational autoencoders, conditional VAEs, and VAE-based synthetic data
- Diffusion models and score-based generative models for time series and images
- Normalizing flows for density estimation and sampling
- Differential privacy and DP-SGD for generative models
- Membership inference and privacy auditing for synthetic data
- Domain adaptation and sim-to-real transfer learning
- Physics-informed neural networks and constrained generative modeling
- Digital twin calibration and scenario generation
- Data augmentation for time series (time warping, window slicing, magnitude warping)
- SMOTE variants and imbalanced learning
- Few-shot and transfer learning for new industrial assets
- Anomaly detection with generative models (AnoGAN, GANomaly, MAD-GAN)
- Synthetic data standards, provenance, and governance frameworks