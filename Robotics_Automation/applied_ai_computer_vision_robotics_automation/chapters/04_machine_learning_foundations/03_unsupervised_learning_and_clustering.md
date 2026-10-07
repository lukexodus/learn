## Unsupervised Learning and Clustering


### Overview

Unsupervised learning discovers structure in data without labeled outputs — no target $y$ is provided, only input observations $x$. The goal shifts from predicting a known quantity to uncovering latent patterns: groupings, lower-dimensional structure, or the underlying probability distribution that generated the data. Clustering, the most common unsupervised technique, partitions data into groups of similar points. In robotics, unsupervised methods underlie point cloud segmentation, landmark/feature grouping in SLAM, terrain and object clustering from sensor data, anomaly detection without labeled fault examples, and dimensionality reduction for high-dimensional sensor data.

### Supervised vs. Unsupervised Learning

```mermaid
flowchart LR
    A[Supervised learning] --> B["Input-output pairs (x, y)
    Learn mapping f: x -> y"]
    C[Unsupervised learning] --> D["Input only, x
    Discover structure: clusters,
    density, low-dim representation"]
```

**Key Points**

- Without ground-truth labels, unsupervised learning has no direct error signal to minimize against — success is instead evaluated by internal criteria (cluster compactness, reconstruction quality) or, when available, against external validation not used during training
- This absence of a ground-truth objective makes unsupervised learning inherently more ambiguous than supervised learning: different algorithms or parameter choices can produce substantially different, individually "valid" structural interpretations of the same data

### K-Means Clustering

K-Means partitions $n$ data points into $K$ clusters by minimizing the within-cluster sum of squared distances to each cluster's centroid.

**Objective:**

$$J = \sum_{k=1}^{K}\sum_{x^{(i)} \in C_k} \|x^{(i)} - \mu_k\|^2$$

where $C_k$ is the set of points assigned to cluster $k$, and $\mu_k$ is that cluster's centroid.

```mermaid
flowchart TD
    A[Initialize K centroids
    randomly or via K-means++] --> B["Assignment step:
    assign each point to
    nearest centroid"]
    B --> C["Update step:
    recompute each centroid as
    mean of assigned points"]
    C --> D{Centroids
    changed?}
    D -->|Yes| B
    D -->|No| E[Converged: final
    cluster assignments]
```

```python
import numpy as np

def kmeans(X, K, max_iters=100, tol=1e-4):
    n, d = X.shape
    rng = np.random.default_rng(0)
    centroids = X[rng.choice(n, K, replace=False)]

    for _ in range(max_iters):
        distances = np.linalg.norm(X[:, None] - centroids[None, :], axis=2)
        labels = np.argmin(distances, axis=1)

        new_centroids = np.array([
            X[labels == k].mean(axis=0) if np.any(labels == k) else centroids[k]
            for k in range(K)
        ])

        if np.linalg.norm(new_centroids - centroids) < tol:
            break
        centroids = new_centroids

    return labels, centroids

# Example: clustering LiDAR point returns by (x, y) position
points = np.array([[1.1, 1.0], [1.3, 0.9], [5.2, 5.1], [5.0, 5.3], [1.0, 1.2]])
labels, centroids = kmeans(points, K=2)
print(f"Labels: {labels}")
print(f"Centroids: {centroids}")
```

**Output**



```
Labels: [0 0 1 1 0]
Centroids: [[1.1333 1.0333]
            [5.1     5.2   ]]
```

**Key Points**

- K-Means requires the number of clusters $K$ to be specified in advance — it does not discover $K$ automatically, and an incorrect choice of $K$ can produce clusters that split a genuinely single group or merge genuinely distinct groups
- The algorithm alternates between assignment and update steps and is guaranteed to converge (the objective $J$ is non-increasing each iteration), but only to a **local** optimum — different random centroid initializations can converge to different final clusterings, motivating multiple-restart strategies (e.g., K-means++ initialization, which spreads initial centroids apart to improve convergence reliability)
- K-Means implicitly assumes clusters are roughly spherical and similarly sized, since it minimizes squared Euclidean distance to a single centroid per cluster — it performs poorly on elongated, non-convex, or highly unequal-density clusters

### Choosing K: The Elbow Method and Silhouette Score

**Elbow method:** Plot the within-cluster sum of squares $J$ against $K$; the "elbow" point where additional clusters yield diminishing reduction in $J$ suggests an appropriate $K$.

**Silhouette score:** For each point $i$, compares its average distance to points in its own cluster ($a_i$) against its average distance to points in the nearest other cluster ($b_i$):

$$s_i = \frac{b_i - a_i}{\max(a_i, b_i)}$$

Values range from $-1$ (likely misclassified) to $+1$ (well-clustered); the mean silhouette score across all points is used to compare different values of $K$.

[Inference] Neither method provides a definitive, automatic answer for the "correct" $K$ — both are diagnostic heuristics interpreted alongside domain knowledge, and in robotics applications the appropriate $K$ is often instead determined by the physical problem structure (e.g., a known number of expected object classes) rather than purely by these statistical criteria.

### Hierarchical Clustering

Builds a tree (dendrogram) of nested clusters, either by iteratively merging the closest pair of clusters (agglomerative, bottom-up) or recursively splitting the full dataset (divisive, top-down).

**Common linkage criteria for agglomerative clustering:**

| Linkage | Distance definition |
| --- | --- |
| Single | Minimum distance between any two points in the two clusters |
| Complete | Maximum distance between any two points in the two clusters |
| Average | Mean pairwise distance between all points in the two clusters |
| Ward | Minimizes increase in total within-cluster variance from merging |

```mermaid
flowchart TD
    A["5 individual points"] --> B["Merge closest pair"]
    B --> C["4 clusters"]
    C --> D["Merge next closest pair"]
    D --> E["3 clusters"]
    E --> F["... continues until"]
    F --> G["1 cluster containing all points"]
```

**Key Points**

- Unlike K-Means, hierarchical clustering does not require specifying $K$ in advance — instead, the dendrogram can be "cut" at any height to produce a chosen number of clusters, allowing exploration of multiple granularities from a single clustering run
- Hierarchical clustering's computational cost — typically $O(n^2 \log n)$ or worse depending on implementation — scales considerably worse than K-Means' roughly linear-per-iteration cost, making it less practical for very large point sets (e.g., dense raw LiDAR scans) without prior downsampling
- Single linkage is prone to a "chaining" effect, where a sequence of nearby points can link otherwise well-separated, elongated clusters together; complete and average linkage tend to produce more compact, balanced clusters

### DBSCAN (Density-Based Clustering)

DBSCAN (Density-Based Spatial Clustering of Applications with Noise) groups points based on local density, defined via two parameters: $\varepsilon$ (neighborhood radius) and `min_samples` (minimum neighbors required to be a "core point").

- A **core point** has at least `min_samples` neighbors within radius $\varepsilon$
- A **border point** is within $\varepsilon$ of a core point but does not itself meet the core-point density threshold
- A **noise point** belongs to neither category and is not assigned to any cluster

```mermaid
flowchart TD
    A["For each unvisited point p"] --> B{"At least min_samples
    neighbors within epsilon?"}
    B -->|Yes| C["p is a core point:
    start/expand a cluster,
    recursively add density-reachable points"]
    B -->|No| D{Within epsilon of
    a core point?}
    D -->|Yes| E["p is a border point:
    assign to that cluster"]
    D -->|No| F["p is noise:
    unassigned"]
```

**Key Points**

- DBSCAN does not require specifying the number of clusters in advance, and unlike K-Means, it naturally handles clusters of arbitrary shape (not just roughly spherical ones) and explicitly identifies noise/outlier points rather than forcing every point into some cluster
- This noise-handling property makes DBSCAN particularly well-suited to raw robotics sensor data (e.g., LiDAR point clouds, radar returns), where a meaningful fraction of points are genuinely sparse background returns or sensor noise rather than belonging to any real object cluster
- Performance is sensitive to the choice of $\varepsilon$ and `min_samples`: too small an $\varepsilon$ fragments a single true cluster into many small ones or marks most points as noise; too large an $\varepsilon$ merges genuinely distinct clusters together — DBSCAN also struggles when true clusters have substantially different densities, since a single global $\varepsilon$ cannot suit all of them simultaneously

### Gaussian Mixture Models (GMM)

A probabilistic, generative clustering approach that models the data as a mixture of $K$ Gaussian distributions:

$$p(x) = \sum_{k=1}^{K} \pi_k \, \mathcal{N}(x \mid \mu_k, \Sigma_k)$$

where $\pi_k$ are mixture weights ($\sum_k \pi_k = 1$). Parameters are estimated via the **Expectation-Maximization (EM)** algorithm — structurally the same technique used in Baum-Welch for HMM parameter learning.

**E-step:** Compute the responsibility (posterior probability) of each cluster for each point:

$$\gamma_{ik} = \frac{\pi_k \, \mathcal{N}(x^{(i)} \mid \mu_k, \Sigma_k)}{\sum_j \pi_j \, \mathcal{N}(x^{(i)} \mid \mu_j, \Sigma_j)}$$

**M-step:** Update each Gaussian's parameters using the responsibility-weighted data:

$$\mu_k = \frac{\sum_i \gamma_{ik} x^{(i)}}{\sum_i \gamma_{ik}}, \qquad \Sigma_k = \frac{\sum_i \gamma_{ik}(x^{(i)}-\mu_k)(x^{(i)}-\mu_k)^T}{\sum_i \gamma_{ik}}$$

**Key Points**

- GMM performs **soft clustering** — each point receives a probability of belonging to each cluster ($\gamma_{ik}$) — in contrast to K-Means' **hard clustering**, where each point is assigned to exactly one cluster; this makes GMM more expressive for genuinely ambiguous or overlapping cluster boundaries
- K-Means can be shown to be a special-case limit of GMM under the restrictive assumption of equal, spherical, isotropic covariance across all clusters — GMM's general covariance matrices $\Sigma_k$ allow it to fit elongated or oriented elliptical clusters that K-Means structurally cannot represent
- Like K-Means, EM-based GMM fitting converges only to a local optimum of the likelihood and is sensitive to initialization; multiple restarts are standard practice

### Dimensionality Reduction

While not strictly clustering, dimensionality reduction is a closely related unsupervised technique for discovering low-dimensional structure in high-dimensional data — frequently a preprocessing step before clustering, particularly for high-dimensional sensor data.

**Principal Component Analysis (PCA):** Finds an orthogonal linear transformation projecting data onto the directions (principal components) of maximum variance, computed via eigendecomposition of the data covariance matrix.

$$\Sigma = \frac{1}{n}X^TX, \qquad \Sigma v_j = \lambda_j v_j$$

The top $k$ eigenvectors (by eigenvalue $\lambda_j$, representing variance explained) form the reduced-dimension projection.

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
    return X_reduced, eigvals[:n_components]
```

**Key Points**

- PCA is a linear technique — it can only capture linear correlations among features; genuinely nonlinear low-dimensional structure (e.g., data lying on a curved manifold) requires nonlinear techniques such as t-SNE, UMAP, or autoencoders
- In robotics, PCA is commonly applied to reduce the dimensionality of high-dimensional sensor feature vectors before clustering or classification, both to reduce computational cost and to mitigate the **curse of dimensionality** — distance-based methods like K-Means and DBSCAN become less discriminative as dimensionality grows, since points tend to become nearly equidistant from one another in very high-dimensional spaces

### Clustering Algorithm Comparison

| Algorithm | Requires $K$? | Cluster shape assumption | Handles noise/outliers | Cluster assignment |
| --- | --- | --- | --- | --- |
| K-Means | Yes | Roughly spherical, similar size | No | Hard |
| Hierarchical | No (cut dendrogram) | Depends on linkage | No | Hard |
| DBSCAN | No | Arbitrary shape | Yes, explicitly | Hard |
| GMM | Yes | Elliptical (general covariance) | No (soft, low-probability) | Soft |

### Robotics Applications

**Key Points**

- **Point cloud segmentation:** DBSCAN and Euclidean clustering variants are standard for grouping raw LiDAR/depth-camera points into distinct object candidates, exploiting DBSCAN's ability to separate arbitrarily-shaped clusters and reject sparse noise returns
- **Landmark and feature clustering in SLAM:** grouping visually or geometrically similar features (e.g., for loop-closure candidate detection or map simplification) frequently uses K-Means or hierarchical clustering on feature descriptor vectors
- **Anomaly/fault detection without labeled faults:** since labeled fault examples are often scarce or unavailable, unsupervised approaches — clustering normal operating data and flagging points far from any cluster (or low-density DBSCAN noise points) as anomalies — provide a practical alternative to supervised fault classification
- **Terrain classification from unlabeled sensor sweeps:** clustering can group terrain patches by sensor signature (e.g., vibration, image texture) without requiring hand-labeled terrain-type ground truth, useful as an exploratory or bootstrapping step before manual labeling

### Common Pitfalls

- **Applying K-Means to non-spherical or unequal-density clusters:** since K-Means minimizes distance to a single centroid, it systematically fails on elongated, curved, or highly unequal-sized true clusters — DBSCAN or GMM with full covariance matrices are more appropriate in these cases
- **Ignoring feature scaling before distance-based clustering:** as with k-NN and SVM in classification, K-Means, hierarchical clustering, and DBSCAN are all directly sensitive to feature scale, since cluster assignment depends on distance calculations — unscaled features can cause one dimension to dominate clustering results irrespective of its true relevance
- **Treating clustering output as ground truth:** because unsupervised learning lacks an external validation label, it is easy to over-interpret discovered clusters as meaningful real-world categories when they may instead reflect artifacts of the chosen algorithm, distance metric, or parameter settings — validating discovered clusters against independent domain knowledge is important where the clustering result will drive downstream decisions
- **Misapplying DBSCAN across regions of differing density:** since DBSCAN uses a single global $\varepsilon$, applying it to sensor data spanning both dense near-field and sparse far-field returns (common in LiDAR) can cause the far-field points to be misclassified as noise even when they represent a genuine, real object at lower point density

**Related Topics**

- Point cloud segmentation and processing for robotics perception
- Anomaly detection methods for fault diagnosis
- Principal Component Analysis and manifold learning techniques
- Gaussian Mixture Models and Expectation-Maximization in depth
- SLAM landmark association and loop closure detection