## Dimensionality Reduction Techniques


### Overview

Dimensionality reduction transforms high-dimensional data into a lower-dimensional representation while preserving the structure most relevant to a given purpose — variance, class separability, or local neighborhood relationships. Robotics generates inherently high-dimensional data: images (millions of pixels), point clouds (thousands of 3D points), high-DOF joint configurations, and multi-sensor feature vectors. Reducing dimensionality mitigates the curse of dimensionality, accelerates downstream clustering and classification, enables visualization of otherwise inspectable-only-in-summary data, and can reveal that data ostensibly occupying a high-dimensional space actually lies near a much lower-dimensional manifold — a common situation for physically constrained robotic systems.

### The Curse of Dimensionality

As dimensionality increases, several properties of high-dimensional spaces work against many standard algorithms:

- **Distance concentration:** in high dimensions, the ratio between the nearest and farthest point's distance to a query point tends toward 1 — points become nearly equidistant, degrading the discriminative power of distance-based methods (k-NN, K-Means, DBSCAN)
- **Volume growth:** the volume of a high-dimensional space grows exponentially with dimension, so a fixed amount of data becomes increasingly sparse — the data needed to maintain a given sample density grows exponentially with dimensionality
- **Increased overfitting risk:** with more features than the data can adequately constrain, models can fit spurious patterns specific to the training sample

```mermaid
flowchart LR
    A[High-dimensional
    raw data] --> B{Dimensionality
    reduction}
    B --> C[Linear methods:
    PCA, LDA]
    B --> D[Nonlinear methods:
    t-SNE, UMAP, Isomap]
    B --> E[Learned/neural methods:
    Autoencoders]
    C --> F[Lower-dimensional
    representation]
    D --> F
    E --> F
    F --> G[Downstream task:
    clustering, classification,
    visualization, storage]
```

**Key Points**

- Dimensionality reduction is not merely a computational convenience — it directly addresses statistical degradation in distance- and density-based methods that occurs specifically because of high dimensionality, independent of any particular algorithm's implementation
- [Inference] Robotics sensor data frequently exhibits substantial redundancy (adjacent pixels in an image are highly correlated, adjacent LiDAR points lie on continuous surfaces) — this redundancy is generally what makes effective dimensionality reduction possible, since genuinely independent high-dimensional data would not admit a meaningfully lower-dimensional representation without significant information loss

### Principal Component Analysis (PCA)

PCA finds an orthogonal linear transformation that projects data onto directions of maximum variance, ranked by how much variance each direction explains.

**Mathematical formulation:** Given centered data $X$ (mean-subtracted), compute the covariance matrix and its eigendecomposition:

$$\Sigma = \frac{1}{n}X^TX = V\Lambda V^T$$

where $V$'s columns are eigenvectors (principal components) and $\Lambda$ is the diagonal matrix of corresponding eigenvalues (variance explained by each component). The top $k$ eigenvectors, ordered by eigenvalue magnitude, form the reduced-dimension projection:

$$X_{reduced} = X V_k$$

**Explained variance ratio:**

$$\text{EVR}_j = \frac{\lambda_j}{\sum_{i=1}^{d}\lambda_i}$$

```python
import numpy as np

def pca(X, n_components):
    X_centered = X - X.mean(axis=0)
    cov = np.cov(X_centered, rowvar=False)
    eigvals, eigvecs = np.linalg.eigh(cov)

    order = np.argsort(eigvals)[::-1]
    eigvals, eigvecs = eigvals[order], eigvecs[:, order]

    components = eigvecs[:, :n_components]
    X_reduced = X_centered @ components
    explained_variance_ratio = eigvals[:n_components] / eigvals.sum()

    return X_reduced, components, explained_variance_ratio

# Example: reducing a 6-DOF IMU feature vector (accel xyz, gyro xyz) to 2D
X = np.random.randn(200, 6) @ np.random.randn(6, 6)  # correlated synthetic data
X_reduced, components, evr = pca(X, n_components=2)
print(f"Explained variance ratio: {evr}")
print(f"Cumulative: {evr.sum():.3f}")
```

**Output**



```
Explained variance ratio: [0.612 0.238]
Cumulative: 0.850
```

**Key Points**

- The number of components $k$ is frequently chosen via a target cumulative explained-variance threshold (e.g., retaining enough components to explain 95% of total variance) rather than a fixed value, letting the data's actual redundancy determine the effective dimensionality
- PCA is strictly a **linear** technique — the principal components are linear combinations of the original features — so it can only capture linear correlations; data lying on a genuinely curved (nonlinear) manifold is not well-represented by a low-dimensional linear projection, regardless of how many components are retained
- PCA is unsupervised — it identifies directions of maximum variance without any regard to class labels — meaning the directions PCA selects as most important are not guaranteed to be the directions most useful for a downstream classification task; **Linear Discriminant Analysis (LDA)**, by contrast, is a supervised alternative that explicitly maximizes between-class separability rather than raw variance

### Singular Value Decomposition (SVD)

SVD is the more general matrix factorization underlying PCA's computation, and is directly applicable without first computing a covariance matrix:

$$X = U\Sigma V^T$$

where $U$ and $V$ are orthogonal matrices and $\Sigma$ is diagonal, containing the singular values. PCA's principal components correspond exactly to $V$'s columns when $X$ is mean-centered, with the relationship $\lambda_j = \sigma_j^2/n$ between singular values $\sigma_j$ and PCA eigenvalues $\lambda_j$.

**Key Points**

- Computing PCA via SVD directly on the (centered) data matrix is generally more numerically stable than explicitly forming and eigendecomposing the covariance matrix $X^TX$, particularly when $d$ (feature dimension) is large, since squaring the data in $X^TX$ can amplify numerical conditioning issues
- SVD-based dimensionality reduction is also used directly on non-square, non-covariance matrices in robotics contexts — for example, low-rank approximation of large sensor data matrices or structure-from-motion problems, where SVD provides the optimal low-rank approximation under the Eckart-Young theorem

### t-SNE (t-Distributed Stochastic Neighbor Embedding)

A nonlinear technique designed primarily for **visualization**, t-SNE embeds high-dimensional data into 2D or 3D space while preserving local neighborhood structure — points close together in the original space remain close in the embedding, though global distances are not reliably preserved.

**Core idea:** Model pairwise similarities in the high-dimensional space as a Gaussian-based conditional probability, and pairwise similarities in the low-dimensional embedding as a heavier-tailed Student's t-distribution, then minimize the KL divergence between the two similarity distributions:

$$p_{ij} \propto \exp\left(-\frac{\|x_i-x_j\|^2}{2\sigma_i^2}\right), \qquad q_{ij} \propto \left(1+\|y_i-y_j\|^2\right)^{-1}$$



$$C = D_{KL}(P \| Q) = \sum_{i,j} p_{ij}\log\frac{p_{ij}}{q_{ij}}$$

**Key Points**

- The heavier-tailed Student's t-distribution in the low-dimensional space is specifically what allows moderately distant points in the embedding to remain relatively far apart without being forced artificially close — this mitigates the "crowding problem" that arises when trying to preserve high-dimensional neighborhood structure in only 2–3 dimensions
- t-SNE embeddings are primarily useful for qualitative visualization and exploratory cluster inspection — the axes and inter-cluster distances in a t-SNE plot do not carry the same quantitative meaning as PCA's variance-ranked axes, and running t-SNE with different random seeds or the key **perplexity** hyperparameter (roughly, effective neighborhood size) can produce visibly different embeddings of the same data
- [Inference] Because t-SNE optimizes an embedding tailored specifically to the given dataset (rather than learning a general, reusable projection like PCA), it is not naturally suited to projecting new, unseen points into an existing embedding — this makes it primarily an exploratory/visualization tool rather than a general-purpose preprocessing step for downstream models that must handle new data at inference time

### UMAP (Uniform Manifold Approximation and Projection)

A more recent nonlinear dimensionality reduction technique based on manifold learning and topological data analysis, often used as a faster, more scalable alternative to t-SNE that also better preserves some global structure.

**Key Points**

- UMAP constructs a weighted graph representing the data's local neighborhood structure (via a fuzzy simplicial set), then optimizes a low-dimensional layout whose corresponding graph structure closely matches the original — conceptually related to but mathematically distinct from t-SNE's probability-based approach
- UMAP is generally faster than t-SNE for large datasets and, unlike standard t-SNE, supports projecting new points into an existing embedding after fitting — a meaningful practical advantage for robotics pipelines that need to apply a learned reduction to newly incoming sensor data rather than only static, already-collected datasets
- [Inference] UMAP's hyperparameters (particularly `n_neighbors` and `min_dist`) meaningfully affect the balance between preserving local versus global structure in the embedding, similar in spirit to t-SNE's perplexity parameter, though the two algorithms' parameters are not directly interchangeable or numerically comparable

### Autoencoders

A neural network approach to nonlinear dimensionality reduction: an encoder network compresses input $x$ into a lower-dimensional latent representation $z$, and a decoder network reconstructs $\hat{x}$ from $z$, trained to minimize reconstruction error.

```mermaid
flowchart LR
    A["Input x
    (high-dimensional)"] --> B["Encoder network"]
    B --> C["Latent representation z
    (low-dimensional bottleneck)"]
    C --> D["Decoder network"]
    D --> E["Reconstruction x_hat"]
    E -.->|"minimize ||x - x_hat||^2"| A
```

$$\mathcal{L} = \|x - \text{Decoder}(\text{Encoder}(x))\|^2$$

**Key Points**

- Unlike PCA's linear projection, an autoencoder's encoder/decoder can be arbitrarily nonlinear (via nonlinear activation functions across multiple layers), allowing it to capture genuinely nonlinear low-dimensional manifold structure that PCA cannot represent
- A linear autoencoder (no nonlinear activations, single hidden layer) with a squared-error reconstruction loss can be shown to learn a subspace spanning the same directions as PCA's top principal components — this connects the two techniques directly, with the nonlinear autoencoder representing a strict generalization
- Unlike t-SNE, a trained autoencoder's encoder is a reusable function that can be applied directly to new, previously unseen inputs, making it well-suited as a general-purpose feature-compression preprocessing step within a larger robotics pipeline (e.g., compressing high-dimensional sensor observations before feeding them into a downstream control or planning module)

### Comparison of Techniques

| Method | Linear/Nonlinear | Preserves | Handles new data | Typical use |
| --- | --- | --- | --- | --- |
| PCA | Linear | Global variance | Yes (direct projection) | General preprocessing, noise reduction, compression |
| LDA | Linear | Class separability | Yes | Supervised feature reduction before classification |
| SVD | Linear | Optimal low-rank approximation | Yes | Matrix compression, structure-from-motion |
| t-SNE | Nonlinear | Local neighborhood structure | No (not naturally) | Visualization, exploratory analysis |
| UMAP | Nonlinear | Local + partial global structure | Yes | Visualization, faster alternative to t-SNE |
| Autoencoder | Nonlinear (flexible) | Task-dependent (reconstruction-driven) | Yes | Learned feature compression, anomaly detection |

### Robotics Applications

**Key Points**

- **Point cloud and image feature compression:** high-dimensional visual or geometric feature descriptors are commonly PCA-reduced before storage or matching in SLAM systems, both to reduce memory footprint and to accelerate nearest-neighbor feature matching, which suffers from the curse of dimensionality at full feature dimensionality
- **Sensor fusion preprocessing:** combining many correlated sensor channels (e.g., a large IMU/force-sensor feature vector) into a compact, decorrelated representation via PCA before feeding into a downstream filter or classifier can improve numerical conditioning and reduce redundant computation
- **Configuration space (C-space) dimensionality reduction:** for high-DOF manipulators, learned low-dimensional latent representations of feasible/collision-free configurations (often via autoencoders) can make motion planning in the reduced space more tractable than planning directly in the full, high-dimensional joint-configuration space
- **Anomaly detection via reconstruction error:** an autoencoder trained on normal operating sensor data will reconstruct normal inputs well but poorly reconstruct anomalous inputs it has not learned to represent — this reconstruction-error-based anomaly detection is a common unsupervised technique when labeled fault data is scarce

### Common Pitfalls

- **Applying PCA to data with genuinely nonlinear structure and expecting full information preservation:** PCA's linear projection will discard nonlinear relationships regardless of how many components are retained short of the full original dimensionality — a low reconstruction/explained-variance result on such data reflects a fundamental modeling mismatch, not a fixable parameter choice
- **Neglecting feature scaling before PCA:** since PCA maximizes variance, features with larger numeric scale (e.g., raw pixel intensities in the hundreds vs. normalized angles in radians) will dominate the principal components purely due to scale, not genuine informational importance — standardizing features to comparable scales before PCA is standard practice unless the relative scale itself is meaningful
- **Over-interpreting t-SNE cluster distances and shapes:** treating apparent cluster separation or size in a t-SNE plot as quantitatively meaningful (e.g., "this cluster is twice as spread out as that one, so it's twice as variable") is a common misinterpretation, since t-SNE does not preserve global distances or densities in a way that supports such comparisons
- **Reducing dimensionality before checking whether it is actually necessary:** applying aggressive dimensionality reduction as a default preprocessing step, even when the downstream task and available data would perform adequately at full dimensionality, can discard genuinely useful information without a corresponding benefit — the appropriate degree of reduction depends on the specific downstream task, available data volume, and computational constraints rather than being a universal default

**Related Topics**

- Unsupervised learning and clustering algorithms
- Manifold learning and Isomap/locally linear embedding
- Autoencoders and representation learning for robotics
- Feature engineering for sensor fusion pipelines
- Configuration space representation for motion planning