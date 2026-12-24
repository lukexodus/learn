## Unsupervised Learning: Clustering and Dimensionality Reduction


### Introduction

Unsupervised learning discovers structure in unlabeled data $\{x_i\}_{i=1}^{n}$, $x_i \in \mathbb{R}^d$, without target labels $y_i$. Two of its central families are:

- **Clustering**: partition samples into groups so that samples within a group are more similar to each other than to samples in other groups.
- **Dimensionality reduction (DR)**: map high-dimensional data to a lower-dimensional representation $z_i \in \mathbb{R}^k$ ($k \ll d$) that preserves useful structure (variance, neighborhoods, or reconstruction fidelity).

In Cyber-Physical Systems (CPS) and Industry 4.0, labels are scarce, delayed, or expensive: failures are rare, maintenance logs are coarse, and operating modes are rarely annotated. Unsupervised methods therefore support:

| Application | Technique Family | Typical Output |
| --- | --- | --- |
| Operating-mode discovery (startup, steady state, load levels, product recipes) | Clustering (GMM, k-means, HDBSCAN) | Mode label per window or cycle |
| Fleet segmentation (grouping machines with similar behavior) | Clustering on machine-level feature summaries | Asset groups for shared models and thresholds |
| Anomaly and novelty detection | Density-based, PCA residuals, autoencoders | Anomaly score per sample |
| Process monitoring (multivariate statistical process control) | PCA, PLS with $T^2$ and SPE statistics | Control charts and fault contributions |
| Sensor-data compression and denoising | PCA, autoencoders | Compact representation, reconstruction |
| Visualization of high-dimensional condition data | PCA, t-SNE, UMAP | 2-D or 3-D embeddings |
| Health-indicator construction | PCA, autoencoder bottleneck, distance to healthy cluster | Scalar degradation index |
| Label-efficient learning | Clustering for pseudo-labels, representation learning | Initial labels for experts to confirm |
| Sensor redundancy and selection | Correlation clustering, feature agglomeration | Reduced sensor sets |

**Key Points**

- Unsupervised results have no ground truth to compare against, so validity depends on internal indices, stability analysis, domain interpretation, and (when available) a small labeled subset for external validation.
- Distance, scaling, and representation choices usually matter more than the algorithm: the same data can cluster into very different groups depending on features and normalization.
- Clusters found in data are hypotheses about structure, not facts. A cluster may reflect a real operating mode, a sensor artifact, a recording session, or a machine identity (a shortcut).
- DR methods preserve different things: PCA preserves global variance, t-SNE and UMAP preserve local neighborhoods, and autoencoders preserve whatever the loss and architecture favor.
- Both clustering and DR should be fit on training data only and applied to new data through a defined transform, otherwise evaluation leaks information.

---

### Unsupervised Workflow for CPS

```mermaid
flowchart LR
    A["Sensor and process data"] --> B["Cleaning, alignment, windowing"]
    B --> C["Feature extraction and scaling"]
    C --> D["Dimensionality reduction"]
    D --> E["Clustering or density modeling"]
    E --> F["Validation: internal indices, stability, domain review"]
    F --> G["Interpretation: mode labels, anomaly scores, health index"]
    G --> H["Deployment: assign new samples, monitor drift"]
    H --> I["Retraining and cluster maintenance"]
    I --> C
```

---

### Data Preparation for Unsupervised Learning

#### Feature Representation

Unsupervised algorithms operate directly on whatever representation they are given, so the representation determines the result.

- **Engineered features**: time-domain statistics (RMS, kurtosis, crest factor), spectral band powers, rolling process statistics, and cycle-level descriptors. These are compact, interpretable, and usually the best starting point.
- **Raw windows**: fixed-length segments of signals. High-dimensional, shift-sensitive, and dominated by noise unless reduced or compared with an elastic distance.
- **Learned representations**: autoencoder bottlenecks or self-supervised embeddings.
- **Operating-condition variables** (speed, load, ambient temperature) strongly shape sensor features. Decide deliberately whether they are inputs (so clusters represent regimes) or confounders to regress out (so clusters represent health states).

#### Scaling and Distance

Euclidean distance is dominated by features with large numeric ranges.

| Scaling | Formula | Notes |
| --- | --- | --- |
| Standardization | $(x-\mu)/\sigma$ | Default for PCA, k-means, GMM |
| Robust scaling | $(x-\text{median})/\text{IQR}$ | Preferred with outliers and spikes |
| Min–max | $(x-x_{\min})/(x_{\max}-x_{\min})$ | Sensitive to extremes |
| Log or Box–Cox transform | $\log(x)$ | Reduces skew in power or amplitude features |
| Whitening | $\Sigma^{-1/2}(x-\mu)$ | Removes correlation, equalizes variance |

Common distance and similarity measures:

| Measure | Definition | Use |
| --- | --- | --- |
| Euclidean | $\lVert x-y\rVert_2$ | Default for compact, scaled features |
| Manhattan | $\lVert x-y\rVert_1$ | More robust to outlying coordinates |
| Mahalanobis | $\sqrt{(x-y)^\top\Sigma^{-1}(x-y)}$ | Accounts for correlation and scale |
| Cosine | $1-\frac{x^\top y}{\lVert x\rVert\lVert y\rVert}$ | Shape of a spectrum regardless of amplitude |
| Dynamic Time Warping (DTW) | Minimum-cost alignment of two sequences | Cycle shapes with timing variation |
| Correlation distance | $1-\rho(x,y)$ | Grouping sensors by co-movement |
| Jensen–Shannon / Wasserstein | Distance between distributions | Comparing histograms or spectra |

**The curse of dimensionality.** As $d$ grows, distances between points concentrate: the ratio of the nearest to the farthest distance approaches 1, so distance-based methods lose discrimination. Reduce dimension, select informative features, or use subspace methods before clustering high-dimensional data.

---

### Clustering

#### Taxonomy

| Family | Examples | Cluster Shape | Needs $k$? | Handles Noise? |
| --- | --- | --- | --- | --- |
| Centroid-based | k-means, k-medoids (PAM), k-means++ | Convex, similar size | Yes | No |
| Model-based | Gaussian Mixture Models (GMM), Hidden Markov Models | Ellipsoidal (GMM) | Yes (or via BIC) | Partial |
| Density-based | DBSCAN, HDBSCAN, OPTICS | Arbitrary | No | Yes |
| Hierarchical | Agglomerative, divisive | Depends on linkage | Cut level | Limited |
| Spectral / graph-based | Spectral clustering, community detection | Non-convex | Yes | Limited |
| Distribution/mode-seeking | Mean shift | Arbitrary | No | Partial |
| Time-series specific | k-Shape, DTW k-means, shapelet clustering | Shape-based | Yes | Depends |
| Deep clustering | DEC, autoencoder plus k-means | Learned | Usually | Depends |

#### k-means

k-means minimizes the within-cluster sum of squares (inertia):

$$J = \sum_{j=1}^{k}\sum_{x_i\in C_j}\lVert x_i-\mu_j\rVert^2$$

Lloyd's algorithm alternates two steps until assignments stop changing:

1. **Assign** each point to its nearest centroid.
2. **Update** each centroid to the mean of its assigned points.

Properties and caveats:

- It converges to a local minimum, so use **k-means++** initialization and multiple restarts (`n_init`).
- It implicitly assumes spherical, similarly sized clusters with similar density, and is sensitive to outliers and scaling.
- Cost is roughly $O(n\,k\,d)$ per iteration, which suits large datasets and edge assignment (assigning a new point costs $O(kd)$).
- **Mini-batch k-means** trades some accuracy for speed on streaming or large data.
- **k-medoids** uses actual samples as centers and supports arbitrary distances and greater outlier robustness.

#### Gaussian Mixture Models

A GMM models the density as a weighted sum of Gaussians:

$$p(x)=\sum_{j=1}^{k}\pi_j\,\mathcal{N}(x\mid\mu_j,\Sigma_j),\qquad \sum_j\pi_j=1$$

It is fitted with the **Expectation–Maximization (EM)** algorithm. The E-step computes responsibilities:

$$r_{ij}=\frac{\pi_j\,\mathcal{N}(x_i\mid\mu_j,\Sigma_j)}{\sum_{l}\pi_l\,\mathcal{N}(x_i\mid\mu_l,\Sigma_l)}$$

and the M-step re-estimates $\pi_j,\mu_j,\Sigma_j$ from the weighted samples.

Advantages for CPS:

- **Soft assignments** express uncertainty at transitions between operating modes.
- Elliptical covariance captures correlated sensors.
- The log-likelihood $\log p(x)$ doubles as an **anomaly score** (low density means novel).
- Model selection through BIC or AIC:

$$\text{BIC}=p\ln n-2\ln\hat{L}$$

where $p$ is the number of free parameters and $\hat{L}$ the maximized likelihood. Lower is better.

Covariance structure options (`full`, `tied`, `diag`, `spherical`) trade flexibility against parameter count, which matters when $n$ is small relative to $d$. EM can converge to singular covariances, so apply covariance regularization (`reg_covar`).

#### Density-Based Clustering: DBSCAN and HDBSCAN

**DBSCAN** has two parameters: neighborhood radius $\varepsilon$ and minimum neighbors `min_samples`. Points are classified as:

- **Core**: at least `min_samples` points within $\varepsilon$.
- **Border**: within $\varepsilon$ of a core point but not core itself.
- **Noise**: neither (label $-1$).

Clusters are connected components of core points. DBSCAN finds arbitrarily shaped clusters and flags noise, but a single global $\varepsilon$ fails when clusters have different densities.

**HDBSCAN** builds a hierarchy over varying density thresholds and extracts a stable flat clustering, so it handles variable density and needs mainly `min_cluster_size`. It is often the stronger default for operating-mode discovery with outliers. Both methods use neighborhood searches that scale poorly in high dimensions, so apply DR first.

Selecting $\varepsilon$ for DBSCAN: plot the sorted $k$-nearest-neighbor distance (with $k=$ `min_samples`) and look for the "knee".

#### Hierarchical Clustering

Agglomerative clustering starts with each sample as its own cluster and repeatedly merges the closest pair. The linkage defines cluster-to-cluster distance:

| Linkage | Distance Between Clusters | Behavior |
| --- | --- | --- |
| Single | Minimum pairwise distance | Chaining, finds elongated clusters, sensitive to noise |
| Complete | Maximum pairwise distance | Compact clusters |
| Average | Mean pairwise distance | Compromise |
| Ward | Increase in within-cluster variance | Compact, similar-size clusters, Euclidean only |

The result is a **dendrogram**, which supports choosing the number of clusters by cutting at a height and is well suited to machine-fleet taxonomy and sensor grouping. Memory and time scale at least as $O(n^2)$, so it suits thousands rather than millions of samples.

#### Spectral Clustering

Spectral clustering builds a similarity graph, forms the graph Laplacian $L = D - W$ (or a normalized variant), computes its smallest eigenvectors, and runs k-means in that spectral embedding. It captures non-convex structure (for example, ring-shaped manifolds of operating states), but eigendecomposition limits it to moderate $n$ and it requires a choice of the similarity kernel and $k$.

#### Time-Series Clustering

Raw sensor windows are poorly served by plain Euclidean distance because of phase shifts and speed variation.

| Approach | Description |
| --- | --- |
| Feature-based | Extract features per window, then use any standard clusterer (most robust and scalable) |
| DTW-based | DTW distance with k-medoids, hierarchical, or DBA (DTW barycenter averaging) k-means |
| k-Shape | Shape-based distance via normalized cross-correlation, centroid by shape extraction |
| Model-based | Cluster by fitted model parameters (AR coefficients, HMM states) |
| Subsequence clustering | Cluster sliding subsequences, which is known to produce misleading results when the windows overlap heavily [Inference: widely reported pitfall, so prefer non-overlapping windows or motif-aware methods] |
| Representation-learning-based | Cluster autoencoder or self-supervised embeddings |

**Regime segmentation with sequence models.** A Hidden Markov Model (HMM) adds temporal structure: hidden states with a transition matrix $A$ and emission distributions (often Gaussian or GMM). HMMs segment a process into modes with persistence, which avoids the rapid flicker between clusters that independent per-sample clustering produces. Change-point detection is a complementary approach for finding mode boundaries.

#### Choosing the Number of Clusters

| Criterion | Principle | Notes |
| --- | --- | --- |
| Elbow method | Plot inertia vs. $k$, look for diminishing returns | Often ambiguous |
| Silhouette | $s(i)=\dfrac{b(i)-a(i)}{\max\{a(i),b(i)\}}$, $a$ = mean intra-cluster distance, $b$ = mean distance to nearest other cluster | Range $[-1,1]$, favors convex clusters |
| Calinski–Harabasz | Ratio of between- to within-cluster dispersion | Higher is better, favors convex clusters |
| Davies–Bouldin | Average similarity of each cluster to its most similar one | Lower is better |
| BIC / AIC | Penalized likelihood for GMM | Model-based, assumes the Gaussian model fits |
| Gap statistic | Compares inertia with a null reference distribution | More expensive |
| Stability | Re-cluster on bootstrap or subsamples and measure agreement (ARI) | Tests reproducibility |
| Domain knowledge | Known number of recipes, load levels, machine types | Often the most trustworthy input |

Internal indices tend to favor convex, well-separated clusters and may not agree with each other. Treat the chosen $k$ as a hypothesis and review the clusters with process experts.

#### Cluster Validation with and without Labels

**Internal** (no labels): silhouette, Calinski–Harabasz, Davies–Bouldin, DBCV (for density-based clusters).

**External** (when some reference labels exist, such as known operating modes):

| Index | Description |
| --- | --- |
| Adjusted Rand Index (ARI) | Pair-counting agreement corrected for chance, range about $[-1,1]$ |
| Normalized Mutual Information (NMI) | Information shared between clusterings |
| Homogeneity, completeness, V-measure | Whether each cluster contains one class, and each class falls in one cluster |
| Fowlkes–Mallows | Geometric mean of pairwise precision and recall |

**Stability and robustness checks**: bootstrap agreement, sensitivity to scaling and feature subsets, consistency across machines or time periods.

#### Example: Operating-Mode Discovery with GMM, k-means, and HDBSCAN

The code generates synthetic process data with three known operating modes, standardizes it, and compares clustering methods. The modes are known only to the evaluation step.

```python
import numpy as np
import pandas as pd
from sklearn.cluster import KMeans, HDBSCAN
from sklearn.metrics import (adjusted_rand_score, calinski_harabasz_score,
                             davies_bouldin_score, silhouette_score)
from sklearn.mixture import GaussianMixture
from sklearn.pipeline import make_pipeline
from sklearn.preprocessing import RobustScaler

rng = np.random.default_rng(0)

# Three operating modes in (speed, load, vibration_rms, temperature) space
modes = {
    0: ([1200, 30, 0.8, 55], [30, 4, 0.05, 2.0], 600),
    1: ([1800, 60, 1.4, 70], [40, 5, 0.08, 2.5], 600),
    2: ([1800, 85, 2.6, 88], [40, 6, 0.30, 3.5], 300),
}
rows, truth = [], []
for m, (mu, sd, n) in modes.items():
    rows.append(rng.normal(mu, sd, size=(n, 4)))
    truth += [m] * n
X = np.vstack(rows)
truth = np.array(truth)

# Add 2% sensor-glitch outliers
out = rng.uniform(X.min(0) - 3 * X.std(0), X.max(0) + 3 * X.std(0),
                  size=(int(0.02 * len(X)), 4))
X = np.vstack([X, out])
truth = np.concatenate([truth, -np.ones(len(out), dtype=int)])

Xs = RobustScaler().fit_transform(X)

results = {}
for k in range(2, 7):
    km = KMeans(n_clusters=k, n_init=10, random_state=0).fit(Xs)
    gm = GaussianMixture(n_components=k, covariance_type="full",
                         n_init=5, random_state=0).fit(Xs)
    results[k] = dict(
        kmeans_sil=silhouette_score(Xs, km.labels_),
        gmm_bic=gm.bic(Xs),
    )
print(pd.DataFrame(results).T.round(3))

km = KMeans(n_clusters=3, n_init=10, random_state=0).fit(Xs)
gm = GaussianMixture(n_components=3, n_init=5, random_state=0).fit(Xs)
hd = HDBSCAN(min_cluster_size=50).fit(Xs)      # sklearn >= 1.3; or use the hdbscan package

mask = truth >= 0                                # evaluate on non-glitch points only
for name, lab in [("kmeans", km.labels_), ("gmm", gm.predict(Xs)), ("hdbscan", hd.labels_)]:
    print(name, "ARI=%.3f" % adjusted_rand_score(truth[mask], lab[mask]))

print("HDBSCAN noise fraction: %.3f" % (hd.labels_ == -1).mean())

# GMM log-likelihood as an anomaly score for new data
scores = gm.score_samples(Xs)
print("Lowest-density 2%% threshold: %.2f" % np.quantile(scores, 0.02))
```

**Output**

Exact numbers depend on the seed and library versions. The expected qualitative behavior is that BIC and silhouette both favor $k=3$ with this setup, that all three methods recover the modes with high ARI, that HDBSCAN labels most injected glitches as noise ($-1$), and that k-means assigns each glitch to its nearest mode, which shifts centroids slightly. `sklearn.cluster.HDBSCAN` exists in scikit-learn 1.3 and later, so check the installed version.

---

### Dimensionality Reduction

#### Motivations and Taxonomy

DR serves four purposes: **visualization**, **noise reduction and compression**, **decorrelation** (stabilizing downstream models), and **preprocessing for clustering** (mitigating distance concentration).

| Method | Type | Preserves | Out-of-Sample Transform? |
| --- | --- | --- | --- |
| PCA | Linear | Global variance | Yes |
| Kernel PCA | Nonlinear | Variance in feature space | Yes (approximate) |
| ICA | Linear | Statistical independence | Yes |
| NMF | Linear, parts-based | Non-negative additive structure | Yes |
| Factor analysis | Linear, probabilistic | Shared variance with sensor-specific noise | Yes |
| Classical MDS / Isomap | Manifold | Pairwise (geodesic) distances | Limited |
| LLE | Manifold | Local linear reconstructions | Limited |
| t-SNE | Nonlinear, neighbor embedding | Local neighborhoods | No standard transform |
| UMAP | Nonlinear, graph-based | Local structure, partly global | Yes (`transform`) |
| Autoencoders (AE, VAE, denoising, sparse) | Nonlinear, learned | Reconstruction fidelity | Yes |
| Random projection | Linear, randomized | Pairwise distances (Johnson–Lindenstrauss) | Yes |
| Feature selection / agglomeration | Subset or grouping | Original-feature meaning | Yes |

#### Principal Component Analysis

PCA finds orthogonal directions of maximum variance. For centered data matrix $X\in\mathbb{R}^{n\times d}$ with covariance $\Sigma=\frac{1}{n-1}X^\top X$, the principal directions are eigenvectors of $\Sigma$:

$$\Sigma\, v_j=\lambda_j v_j,\qquad \lambda_1\ge\lambda_2\ge\dots\ge\lambda_d$$

Equivalently, through the singular value decomposition $X=U S V^\top$, the columns of $V$ are the loadings, the scores are $Z = X V_k$, and $\lambda_j = s_j^2/(n-1)$.

**Explained variance ratio** of component $j$:

$$\text{EVR}_j=\frac{\lambda_j}{\sum_{l=1}^{d}\lambda_l}$$

**Reconstruction** from $k$ components: $\hat{X}=Z V_k^\top$ (plus the mean). The reconstruction error minimizes the squared Frobenius norm among all rank-$k$ linear approximations.

Choosing $k$:

- Cumulative explained variance threshold (for example 90–99%, depending on noise tolerance).
- Scree plot elbow.
- **Parallel analysis** or the Kaiser rule (eigenvalues above the average).
- Cross-validated reconstruction error (**PRESS**).
- Downstream task performance.

Practical points:

- **Center always, and scale in most cases.** Without scaling, high-variance channels dominate the components. With mixed units (°C, bar, mm/s), standardize first.
- PCA is sensitive to outliers because it uses variance. Use robust PCA, trimming, or outlier removal before fitting.
- Components are linear combinations of all inputs, so interpretation relies on **loadings** and sign conventions are arbitrary.
- Variance is not relevance: low-variance directions can hold the discriminative signal, such as a small incipient-fault signature.
- **Incremental PCA** and randomized SVD handle large or streaming data.
- Sparse PCA yields loadings with few nonzero entries, which improves interpretability.

#### PCA for Multivariate Process Monitoring

Fit PCA on healthy (in-control) data with $k$ components. For a new sample $x$ (centered and scaled), two statistics monitor the process:

**Hotelling's $T^2$** (variation inside the model subspace):

$$T^2=\sum_{j=1}^{k}\frac{t_j^2}{\lambda_j}$$

**Squared Prediction Error** (SPE, also called $Q$; variation outside the subspace):

$$\text{SPE}=\lVert x-\hat{x}\rVert^2=\lVert (I-V_kV_k^\top)x\rVert^2$$

Control limits are derived from F and (approximate) $\chi^2$ distributions under Gaussian assumptions, or estimated empirically as high quantiles of healthy-data statistics, which is more robust when data is non-Gaussian. $T^2$ alarms indicate an unusual magnitude within known correlation structure (for example an extreme load). SPE alarms indicate a **broken correlation structure** (for example a sensor fault or new failure mode). **Contribution plots** attribute an alarm to the variables most responsible, supporting fault isolation, though the attribution can smear across correlated variables. [Inference: smearing is a commonly reported limitation of contribution plots].

Variants: **dynamic PCA** (augment with lagged variables for autocorrelated processes), **recursive PCA** (adapts to slow drift), **kernel PCA** (nonlinear processes), and **multiway PCA** (batch processes, unfolding batch × variable × time).

#### Kernel PCA and Nonlinear Manifold Methods

- **Kernel PCA** applies PCA in a feature space defined by a kernel $\kappa(x,x')$, such as RBF, using the centered kernel matrix. It captures nonlinear structure, but the kernel matrix scales as $n\times n$ and pre-image reconstruction is nontrivial.
- **Isomap** uses geodesic distances on a neighborhood graph and unrolls manifolds, but is sensitive to short-circuit edges caused by noise.
- **LLE** preserves local linear reconstruction weights.

These methods are best used for exploration on moderate-size data and need careful neighborhood-size selection.

#### ICA, NMF, and Factor Analysis

- **Independent Component Analysis (ICA)** separates a mixture into statistically independent non-Gaussian sources: $x=As$. A classic CPS use is **blind source separation** for vibration signals measured by several sensors, isolating contributions from distinct machine components. It needs at least as many sensors as sources and cannot recover source scale or order.
- **Non-negative Matrix Factorization (NMF)** factorizes $X\approx WH$ with $W,H\ge0$, giving additive, parts-based components. It is a natural fit for spectrograms and power spectra (non-negative), where components act like spectral templates and activations track their presence over time.
- **Factor analysis** models $x=\Lambda f+\varepsilon$ with sensor-specific noise variances, which is more appropriate than PCA when sensors have different noise levels.

#### t-SNE

t-SNE converts pairwise distances into neighbor probabilities in the input space (Gaussian kernel with a per-point bandwidth set by **perplexity**) and in the embedding space (Student-$t$ kernel), then minimizes the Kullback–Leibler divergence:

$$\text{KL}(P\,\Vert\,Q)=\sum_{i\ne j}p_{ij}\log\frac{p_{ij}}{q_{ij}}$$

Guidelines:

- Perplexity (roughly the effective neighbor count, typically 5–50) changes the picture, so test several values.
- **Distances between well-separated clusters and cluster sizes in the plot are not reliably meaningful.** Only local neighborhood relationships are preserved, and t-SNE can create apparent clusters from noise.
- Results depend on initialization and random seed. PCA initialization improves stability.
- There is no natural out-of-sample mapping, so t-SNE is best for visualization and not as a preprocessing step in deployed pipelines.
- Cost is $O(n\log n)$ with Barnes–Hut or FFT-based approximations, but still heavy for very large $n$.

#### UMAP

UMAP builds a weighted nearest-neighbor graph (fuzzy simplicial set) in the input space and optimizes a low-dimensional layout with a similar graph. Key hyperparameters are `n_neighbors` (local vs. global emphasis), `min_dist` (how tightly points pack), and the metric.

Compared with t-SNE, UMAP generally runs faster, often retains more global structure when well initialized, and supports `transform` for new samples. It shares the same caution: the apparent cluster sizes and inter-cluster distances should not be over-interpreted, and results vary with hyperparameters and seed [Inference: commonly reported behavior, which depends on data and settings]. A frequent pattern is **UMAP followed by HDBSCAN** for operating-mode discovery, which works well but can overstate separation, so validate clusters in the original feature space.

#### Autoencoders

An autoencoder learns an encoder $z=f_\phi(x)$ and decoder $\hat{x}=g_\theta(z)$ minimizing reconstruction loss:

$$\mathcal{L}=\frac{1}{n}\sum_{i}\lVert x_i-g_\theta(f_\phi(x_i))\rVert^2$$

| Variant | Mechanism | Use |
| --- | --- | --- |
| Undercomplete AE | Bottleneck $k<d$ | Nonlinear compression, health indicators |
| Denoising AE | Reconstruct clean input from corrupted input | Robust features, sensor-noise tolerance |
| Sparse AE | Sparsity penalty on activations | Parts-like features |
| Variational AE (VAE) | Probabilistic latent space with KL regularizer | Generative modeling, smooth latent space, anomaly scoring through ELBO |
| Convolutional / LSTM / Transformer AE | Sequence-aware architectures | Raw signal windows, spectrograms |
| Contrastive / self-supervised encoders | Learn invariances without a decoder | Embeddings for clustering and few-shot classification |

A linear autoencoder with squared loss spans the same subspace as PCA. Nonlinear versions can capture curved manifolds but require more data, tuning, and validation. For anomaly detection, an AE trained on normal data should reconstruct normal inputs well, and a large reconstruction error signals novelty. **Overgeneralization** is a known failure: a powerful AE may reconstruct anomalies too, so control capacity and validate on injected or known faults.

#### Random Projection and Feature Agglomeration

- **Random projection** exploits the Johnson–Lindenstrauss lemma: $n$ points can be mapped to $O(\log n/\epsilon^2)$ dimensions while approximately preserving pairwise distances. It is cheap and data-independent, so it suits streaming or very high-dimensional features.
- **Feature agglomeration** clusters correlated features (for example redundant sensors) and replaces each group by its mean, preserving interpretability.

#### Choosing a DR Method

```mermaid
flowchart TD
    A["Goal of dimensionality reduction?"] --> B{"Purpose"}
    B -->|"Visualization only"| C["UMAP or t-SNE, initialized with PCA"]
    B -->|"Preprocessing for models or clustering"| D{"Structure"}
    B -->|"Process monitoring and fault isolation"| E["PCA with T2 and SPE, dynamic or recursive variants"]
    B -->|"Source separation"| F["ICA"]
    B -->|"Spectra or parts-based interpretation"| G["NMF"]
    D -->|"Approximately linear"| H["PCA, factor analysis"]
    D -->|"Curved manifold, enough data"| I["Kernel PCA, autoencoder, UMAP"]
    D -->|"Extremely high dimension, streaming"| J["Random projection, incremental PCA"]
    A --> K["Need interpretable original features?"]
    K -->|"Yes"| L["Feature selection, sparse PCA, agglomeration"]
```

#### Example: PCA Monitoring, UMAP Embedding, and Reconstruction-Based Health Index

```python
import numpy as np
import pandas as pd
from scipy import stats
from sklearn.decomposition import PCA
from sklearn.preprocessing import StandardScaler

rng = np.random.default_rng(3)

# Healthy data: 12 correlated sensors driven by 3 latent process factors
n_train, n_test, d, k_true = 2000, 400, 12, 3
A = rng.normal(size=(k_true, d))
def simulate(n, noise=0.15):
    F = rng.normal(size=(n, k_true))
    return F @ A + rng.normal(scale=noise, size=(n, d))

X_train = simulate(n_train)
X_test = simulate(n_test)

# Inject a drift fault into sensor 4 in the second half of the test data
X_fault = X_test.copy()
drift = np.linspace(0, 2.5, n_test // 2)
X_fault[n_test // 2:, 4] += drift

scaler = StandardScaler().fit(X_train)       # fit on healthy training data only
Xs_train = scaler.transform(X_train)
Xs_fault = scaler.transform(X_fault)

pca = PCA(n_components=0.95, svd_solver="full").fit(Xs_train)
print("components kept:", pca.n_components_,
      "| cumulative EVR: %.3f" % pca.explained_variance_ratio_.sum())

def t2_spe(model, X):
    Z = model.transform(X)
    t2 = np.sum(Z ** 2 / model.explained_variance_, axis=1)
    resid = X - model.inverse_transform(Z)
    spe = np.sum(resid ** 2, axis=1)
    return t2, spe

t2_tr, spe_tr = t2_spe(pca, Xs_train)
t2_lim = np.quantile(t2_tr, 0.99)            # empirical limits, robust to non-Gaussianity
spe_lim = np.quantile(spe_tr, 0.99)

t2_te, spe_te = t2_spe(pca, Xs_fault)
alarm = (t2_te > t2_lim) | (spe_te > spe_lim)
half = n_test // 2
print("false alarm rate (healthy half): %.3f" % alarm[:half].mean())
print("detection rate (faulty half):    %.3f" % alarm[half:].mean())

# Contribution of each variable to SPE at the last sample
Z = pca.transform(Xs_fault[-1:])
resid = Xs_fault[-1:] - pca.inverse_transform(Z)
contrib = pd.Series((resid ** 2).ravel(), index=[f"s{i}" for i in range(d)])
print(contrib.sort_values(ascending=False).head(3))

# Reconstruction-error health index (smoothed)
health = pd.Series(spe_te).rolling(25, min_periods=1).mean()
```

```python
# Optional: UMAP + HDBSCAN pipeline (requires the umap-learn package)
import umap
from sklearn.cluster import HDBSCAN

emb = umap.UMAP(n_neighbors=30, min_dist=0.1, n_components=2,
                random_state=0).fit(Xs_train)
Z2 = emb.embedding_
labels = HDBSCAN(min_cluster_size=40).fit_predict(Z2)
Z2_new = emb.transform(Xs_fault)             # out-of-sample mapping
```

**Output**

Numbers vary with the seed and library versions. Expected behavior: PCA keeps about three components because three latent factors generate the data, the false alarm rate in the healthy half is close to the 1% limit for each statistic (and somewhat higher for the combined rule), and the detection rate rises as the drift magnitude grows. The SPE contribution at the final sample points to sensor 4, since the drift breaks the learned correlation structure. A drift in a single sensor mainly raises SPE rather than $T^2$, which illustrates why both statistics are tracked.

---

### Anomaly and Novelty Detection as Applied Unsupervised Learning

Several methods in this chapter naturally produce anomaly scores:

| Method | Score | Notes |
| --- | --- | --- |
| PCA | $T^2$, SPE | Linear, interpretable, contribution plots |
| GMM | Negative log-likelihood | Multimodal normal behavior |
| k-means | Distance to nearest centroid | Simple, assumes convex modes |
| DBSCAN / HDBSCAN | Noise label, outlier scores (GLOSH) | No separate training phase |
| Isolation Forest | Average path length to isolate a point | Fast, handles moderate dimension |
| Local Outlier Factor (LOF) | Local density ratio | Needs neighbor search |
| One-Class SVM | Distance to a learned boundary | Kernel and $\nu$ tuning |
| Autoencoders | Reconstruction error | Capacity control essential |

Choose thresholds from healthy-data quantiles or from a target false alarm rate, since there are usually no labels to optimize against. In multi-regime plants, a single global model flags legitimate mode changes as anomalies. Cluster the operating regimes first, then fit **per-regime** normal models, or include operating variables as context.

---

### Applications in CPS

| Application | Pipeline | Practical Notes |
| --- | --- | --- |
| Operating-mode identification | Features, scaling, GMM or HDBSCAN, HMM smoothing | Validate modes against shift logs, recipe IDs, or controller states |
| Condition monitoring of rotating machinery | Spectral features, PCA, $T^2$/SPE | Normalize by speed and load, monitor trend over weeks |
| Fleet analysis | Machine-level summaries, hierarchical clustering | Group machines to share models and thresholds, spot outlier assets |
| Batch process monitoring | Multiway PCA or PLS, DTW alignment | Align batches of unequal length |
| Sensor validation and redundancy | Correlation clustering, PCA residuals | Detect stuck or drifting sensors by broken correlation |
| Energy-load profiling | k-means or k-Shape on daily load curves | Typical-day patterns for demand planning |
| Quality inspection | Autoencoder or PCA on images and spectra | Detect deviations from golden samples |
| Network and cyber-security monitoring | Clustering and density models over traffic and process telemetry | Adversaries can adapt, so combine with other defenses |
| Pseudo-labeling for supervised learning | Cluster, review exemplars with experts, train classifier | Expert confirmation prevents propagating artifacts |
| Digital-twin calibration | Embeddings to compare simulated and real behavior | Reveals sim-to-real gaps |

---

### Interpretation, Validity, and Pitfalls

**Interpreting clusters**

- Profile each cluster: per-feature means, medians, and distributions compared with the global population (for example standardized differences or a quick decision tree trained to predict cluster membership).
- Cross-tabulate clusters against **metadata** (machine ID, shift, product, season, recording session). A cluster that aligns perfectly with machine ID or day suggests an identity or batch artifact, not a physical state.
- Review exemplars (medoids) and boundary cases with engineers.

**Common pitfalls**

1. **Unscaled mixed-unit features**, which let a single large-range channel dominate distances and variance.
2. **Treating operating conditions as health states** (or the reverse): load changes produce clusters that look like faults.
3. **Clustering overlapping windows** from a smooth signal, which produces artificial structure and temporal smearing.
4. **Over-reading t-SNE and UMAP plots**: cluster sizes, gaps, and relative positions are not reliable quantities.
5. **Assuming that clusters correspond to real categories**: k-means will partition any data, including pure noise, into $k$ groups.
6. **Selecting $k$ by one index only**, instead of combining indices, stability, and domain input.
7. **Fitting DR or clustering on all data before splitting**, which leaks test information into preprocessing. Fit on training data, then transform.
8. **PCA on outlier-contaminated or non-stationary data**, giving components that reflect faults or drift, not normal behavior.
9. **Ignoring temporal structure**: independent per-sample assignments flicker between modes, so add smoothing, HMMs, or minimum-dwell rules.
10. **Concept drift**: cluster centroids and PCA bases go stale as equipment ages. Monitor assignment distributions and reconstruction error, and define refit rules.
11. **Sensor-set changes** (added, removed, or replaced sensors) invalidate fitted models, so version the feature schema.
12. **Hyperparameter sensitivity left untested** (UMAP `n_neighbors`, DBSCAN $\varepsilon$, perplexity).

---

### Deployment and Operations

```mermaid
flowchart LR
    A["Streaming sensor data"] --> B["Preprocessing: causal filters, scaling with stored parameters"]
    B --> C["Projection: stored PCA or encoder"]
    C --> D["Assignment: nearest centroid, GMM posterior, or HDBSCAN approximate prediction"]
    C --> E["Monitoring statistics: T2, SPE, reconstruction error"]
    D --> F["Mode label and confidence"]
    E --> G["Anomaly score and alarm logic"]
    F --> H["Dashboards, adaptive thresholds, model selection"]
    G --> H
    H --> I["Drift monitor: assignment distribution, score distribution"]
    I --> J{"Refit needed?"}
    J -->|"Yes"| K["Offline refit, validation, versioned release"]
    J -->|"No"| B
    K --> B
```

**Key considerations**

- **Persist the full transformation chain**: scaler parameters, PCA components and mean, cluster centers or GMM parameters, and thresholds. Inference must replay it exactly, with feature code identical to training.
- **Edge feasibility**: k-means and PCA inference cost $O(kd)$ and $O(dk)$ per sample, which fits microcontrollers. GMMs with full covariances, UMAP transforms, and deep encoders need more memory and compute.
- **New-sample assignment**: k-means and GMM have natural `predict` methods. HDBSCAN supports approximate prediction in some implementations, and t-SNE has no standard transform.
- **Unknown-mode handling**: add a rejection rule (distance or likelihood threshold) so unseen operating states are flagged as "unknown" and not forced into an existing cluster.
- **Cluster identity stability**: cluster indices change between refits. Map new clusters to old ones (for example by centroid matching) and keep stable names so dashboards and downstream rules remain valid.
- **Online and incremental updates**: mini-batch k-means, incremental PCA, recursive PCA, and streaming clustering (for example micro-cluster approaches) adapt to drift, but unsupervised adaptation can absorb slow faults into the "normal" model, so freeze reference models or compare adapted and frozen versions.
- **Monitoring**: track assignment frequencies, cluster occupancy, mean distance to centroid, $T^2$/SPE distributions, and the fraction flagged unknown. Large shifts suggest process changes, sensor issues, or data-quality failures.
- **Human-in-the-loop**: present clusters with exemplars and let domain experts name, merge, or reject them. Feed confirmed labels back into supervised models.
- **Governance**: version data windows, preprocessing, hyperparameters, and validation results. Document the assumptions that the clusters depend on.

---

### Best Practices Checklist

1. Define the purpose first (mode discovery, anomaly detection, visualization, compression), because it determines the method and the validation strategy.
2. Choose and test the representation: engineered features usually beat raw windows, and operating variables must be treated deliberately.
3. Scale appropriately (robust scaling when spikes exist) and select a distance that matches the data.
4. Reduce dimension before distance-based clustering when $d$ is large, and keep PCA as the default linear baseline.
5. Compare several algorithms (k-means, GMM, HDBSCAN, hierarchical) because their assumptions differ.
6. Select $k$ and hyperparameters using multiple internal indices, BIC where applicable, stability analysis, and domain input.
7. Cross-tabulate clusters against metadata to detect shortcut structure (machine, session, shift).
8. Treat t-SNE and UMAP as exploratory visualization, and confirm findings in the original feature space.
9. Fit all preprocessing, DR, and clustering on training data only, and transform held-out data.
10. Add temporal smoothing or sequence models when states persist in time.
11. Set anomaly thresholds from healthy-data quantiles or target false alarm rates, and use per-regime models in multi-mode plants.
12. Monitor drift, define refit triggers, preserve cluster identity across versions, and keep humans in the loop for validation.

**Conclusion**

Clustering and dimensionality reduction let CPS teams extract operating modes, health indicators, anomaly scores, and visualizations from unlabeled sensor data. PCA and its monitoring statistics provide an interpretable, edge-friendly foundation, GMM and density-based methods handle soft and irregular modes, and nonlinear embeddings and autoencoders extend the toolbox for curved structure and raw signals. Because no labels confirm the results, rigor comes from careful representation and scaling, multiple validation lenses, metadata cross-checks, leakage-free fitting, and ongoing drift monitoring. Used this way, unsupervised learning becomes a dependable bridge between raw industrial data and the labeled, decision-ready models built on top of it.

**Related Topics**

- Anomaly detection and one-class learning for sparse fault labels
- Feature engineering for sensor and signal data
- Hidden Markov Models and regime-switching models for mode segmentation
- Change-point detection and concept drift adaptation
- Autoencoders, variational autoencoders, and self-supervised representation learning
- Multivariate statistical process control (PCA, PLS, multiway methods)
- Time-series clustering with DTW and k-Shape
- Semi-supervised learning and pseudo-labeling
- Manifold learning and topological data analysis
- Transfer learning and domain adaptation across machines
- Explainability for unsupervised models (cluster profiling, contribution analysis)
- Streaming and online clustering for edge deployment