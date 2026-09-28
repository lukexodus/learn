## Dimensionality Reduction Techniques


### Overview

Dimensionality reduction transforms a high-dimensional feature space — typically hundreds of time-domain, frequency-domain, and time-frequency features extracted per sensor per window — into a lower-dimensional representation that retains the information relevant to degradation state while discarding redundancy, noise, and collinearity. In condition monitoring, this step addresses three concrete problems: the curse of dimensionality when training prognostic models on limited run-to-failure datasets, redundancy among correlated features (e.g., RMS and variance are near-duplicates), and the need to fuse multi-sensor, multi-domain features into a compact representation suitable for Health Indicator Construction or direct input to RUL models.

### Role in the Pipeline

```mermaid
flowchart LR
    A[Raw Multi-Sensor Signals] --> B[Feature Extraction]
    B --> C[High-Dimensional Feature Vector]
    C --> D[Dimensionality Reduction]
    D --> E[Compact Latent Representation]
    E --> F[Health Indicator Construction]
    E --> G[RUL Prediction Models]
    E --> H[Fault Classification]
```

### Taxonomy of Methods

```mermaid
flowchart TD
    DR[Dimensionality Reduction] --> L[Linear]
    DR --> NL[Nonlinear / Manifold]
    DR --> SUP[Supervised]
    DR --> NN[Neural / Deep Learning]
    L --> L1[PCA]
    L --> L2["ICA (Independent Component Analysis)"]
    L --> L3["Factor Analysis"]
    NL --> N1["Kernel PCA"]
    NL --> N2["Isomap"]
    NL --> N3["LLE (Locally Linear Embedding)"]
    NL --> N4["t-SNE"]
    NL --> N5["UMAP"]
    SUP --> S1["LDA (Linear Discriminant Analysis)"]
    SUP --> S2["PLS (Partial Least Squares)"]
    NN --> A1["Autoencoders"]
    NN --> A2["Variational Autoencoders"]
```

### Linear Methods

#### Principal Component Analysis (PCA)

PCA finds an orthogonal basis that maximizes variance along successive axes. Given a standardized feature matrix $X \in \mathbb{R}^{N \times d}$, PCA solves the eigenvalue problem on the covariance matrix:

$$\Sigma = \frac{1}{N-1} X^\top X, \qquad \Sigma v_k = \lambda_k v_k$$

The first $k$ eigenvectors $v_1, \dots, v_k$ (ranked by eigenvalue $\lambda_k$) form the projection matrix $W$, and the reduced representation is:

$$Z = X W, \quad W = [v_1, \dots, v_k]$$

The number of components $k$ is typically chosen via the cumulative explained variance ratio:

$$\text{EVR}(k) = \frac{\sum_{i=1}^{k}\lambda_i}{\sum_{i=1}^{d}\lambda_i}$$

selecting the smallest $k$ such that $\text{EVR}(k) \geq 0.90$–$0.95$, or via a scree-plot elbow. PCA is the standard baseline for feature fusion in condition monitoring, and it also underlies the Q-statistic/SPE and T² Hotelling statistics used directly as Health Indicators (formal linkage to the previous Health Indicator Construction item: PCA reconstruction residual serves as a raw HI).

**Key Points**

- Assumes linear relationships among features; degrades when degradation manifests as nonlinear feature interactions.
- Sensitive to feature scaling — always standardize (z-score) features before fitting.
- Interpretable via loading vectors: each component is a linear combination of original features, allowing inspection of which sensors/statistics dominate a component.

#### Independent Component Analysis (ICA)

ICA seeks a linear unmixing matrix $W$ such that $S = WX$ produces statistically independent (not merely uncorrelated) source signals, typically maximizing non-Gaussianity (e.g., via negentropy or kurtosis maximization, as in the FastICA algorithm). In condition monitoring, ICA is primarily used for **source separation** — isolating an individual fault signature (e.g., a specific bearing defect frequency) from a mixed vibration signal containing multiple superimposed sources — rather than general-purpose dimensionality compaction.

#### Partial Least Squares (PLS) — Supervised Linear

Unlike PCA, PLS is supervised: it finds latent components that maximize covariance between the feature matrix $X$ and a target variable $Y$ (e.g., known degradation stage or RUL label), making it more directly optimized for prognostic relevance when labeled degradation data is available:

$$\max_{w} \text{Cov}(Xw, Y)$$

### Nonlinear / Manifold Methods

Degradation processes often produce nonlinear feature trajectories (e.g., a fault signature that appears abruptly in a nonlinear combination of spectral bands). Manifold methods address this at increased computational and interpretability cost.

#### Kernel PCA

Applies the kernel trick to perform PCA in an implicit high-dimensional feature space, using a kernel function (RBF, polynomial) to compute the Gram matrix without explicit mapping:

$$K_{ij} = \kappa(x_i, x_j) = \exp\left(-\gamma \|x_i - x_j\|^2\right)$$

Captures nonlinear structure but loses direct interpretability of loadings, and the choice of kernel bandwidth $\gamma$ requires tuning.

#### Isomap and Locally Linear Embedding (LLE)

Both preserve local neighborhood geometry: Isomap preserves geodesic (manifold) distances via a neighborhood graph and multidimensional scaling; LLE reconstructs each point as a locally linear combination of neighbors and finds a low-dimensional embedding preserving those reconstruction weights. These are used when degradation trajectories are hypothesized to lie on a smooth low-dimensional manifold embedded in the high-dimensional feature space — for example, tracking a bearing's degradation path as a curve in a 2D or 3D embedded space for visualization.

#### t-SNE and UMAP

t-SNE and UMAP are primarily **visualization** tools rather than production feature-reduction stages: they preserve local neighborhood structure well but distort global distances and are not naturally invertible or stable for streaming/online reduction of new incoming samples. [Inference: because t-SNE embeddings are not parametric, applying them to new incoming condition-monitoring data typically requires refitting or an approximate out-of-sample extension, which limits their use for online HI construction compared to PCA or autoencoders.] UMAP is comparatively more scalable and has an approximate transform for new points, making it more viable than t-SNE for exploratory fleet-level degradation clustering, though still less common than PCA/autoencoders for production HI pipelines.

### Supervised Method: Linear Discriminant Analysis (LDA)

LDA finds projections that maximize between-class separability relative to within-class scatter, useful when discrete health states (e.g., healthy / degraded / faulty) are labeled:

$$J(w) = \frac{w^\top S_B w}{w^\top S_W w}$$

where $S_B$ is the between-class scatter matrix and $S_W$ is the within-class scatter matrix. LDA is most applicable to fault classification tasks with discrete labels, and less suited to continuous degradation tracking, where PCA-family or autoencoder methods are preferred.

### Neural / Deep Learning Methods

#### Autoencoders

An autoencoder learns an encoder $f_\theta: \mathbb{R}^d \to \mathbb{R}^k$ ($k \ll d$) and decoder $g_\phi: \mathbb{R}^k \to \mathbb{R}^d$ jointly trained to minimize reconstruction loss:

$$\mathcal{L} = \|x - g_\phi(f_\theta(x))\|^2$$

The bottleneck activation $z = f_\theta(x)$ serves as the reduced representation, and — as previously covered under Health Indicator Construction — the reconstruction error itself can double as a degradation-sensitive scalar HI when trained only on healthy-state data. Autoencoders generalize PCA (a linear autoencoder with no nonlinear activation recovers the PCA subspace) and can capture nonlinear feature interactions with nonlinear activations (ReLU, tanh) in hidden layers.

Variants relevant to condition monitoring:

- **Denoising autoencoders**: trained to reconstruct clean input from artificially noised input, improving robustness to sensor noise.
- **Variational autoencoders (VAE)**: impose a probabilistic prior on the latent space, useful when a smooth, continuous degradation trajectory in latent space is desired for RUL regression.
- **LSTM/1D-CNN autoencoders**: operate directly on raw or lightly processed time-series windows rather than pre-extracted statistical features, learning both feature extraction and dimensionality reduction jointly.

### Comparative Guidance

| Method | Linear/Nonlinear | Supervision | Interpretability | Typical CM Use Case |
| --- | --- | --- | --- | --- |
| PCA | Linear | Unsupervised | High | Feature fusion, HI via SPE/T² |
| ICA | Linear | Unsupervised | Medium | Fault source separation |
| PLS | Linear | Supervised | Medium | RUL-relevant feature compaction |
| Kernel PCA | Nonlinear | Unsupervised | Low | Nonlinear fault manifolds |
| Isomap / LLE | Nonlinear | Unsupervised | Low | Degradation trajectory visualization |
| UMAP / t-SNE | Nonlinear | Unsupervised | Low | Exploratory clustering, visualization |
| LDA | Linear | Supervised | Medium | Discrete fault-state classification |
| Autoencoder | Nonlinear | Unsupervised/self-sup. | Low-Medium | HI construction, nonlinear fusion |

### Worked Example: PCA Component Selection for Vibration Feature Fusion

**Example**

Given 24 extracted vibration features per window (time-domain statistics + spectral band energies) across a bearing run-to-failure dataset:

1. Standardize each feature to zero mean, unit variance using healthy-baseline statistics.
2. Fit PCA on the healthy-state subset; compute eigenvalues $\lambda_1, \dots, \lambda_{24}$.
3. Compute cumulative EVR; suppose EVR(3) = 0.94 — retain $k=3$ components.
4. Project the full lifecycle feature matrix onto these 3 components to obtain $Z \in \mathbb{R}^{N \times 3}$.

**Output**

A compact 3-dimensional trajectory replacing the original 24-dimensional feature stream, from which the Q-statistic (reconstruction residual) or T² statistic can be computed as a scalar Health Indicator, or the 3 components can be fed directly as inputs to a downstream RUL regressor.

### Common Pitfalls

- **Fitting on the full lifecycle rather than the healthy baseline**: fitting PCA/autoencoders on data spanning healthy through failed states biases the reduced space toward capturing degradation variance itself, weakening its use as a *reference* against which degradation is measured.
- **Ignoring feature scale**: unstandardized features with different units/magnitudes dominate the principal components arbitrarily.
- **Over-reduction**: selecting too few components discards fault-relevant variance; too many retains noise and reintroduces the curse of dimensionality it was meant to solve.
- **Nonlinear method misuse for online deployment**: methods without a stable out-of-sample transform (raw t-SNE, LLE in some formulations) are unsuitable for streaming production pipelines where new samples must be embedded incrementally. [Inference: suitability for streaming deployment depends on the specific implementation's support for out-of-sample extension, and should be verified against the library used.]

**Related Topics**

- Health Indicator Construction (PCA/autoencoder-based fusion)
- Feature Selection vs. Feature Extraction Trade-offs
- Autoencoder-Based Anomaly Scoring for Condition Monitoring
- Multi-Sensor Data Fusion Architectures
- Remaining Useful Life (RUL) Estimation Models
- Degradation Trend Extraction and Knee-Point Detection