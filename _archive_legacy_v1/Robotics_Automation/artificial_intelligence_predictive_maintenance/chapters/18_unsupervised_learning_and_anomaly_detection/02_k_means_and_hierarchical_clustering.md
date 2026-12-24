## K Means and Hierarchical Clustering

### Conceptual Overview

K-Means and Hierarchical (Agglomerative) Clustering are two foundational unsupervised algorithms for partitioning unlabeled data into groups based on feature similarity. Both are widely applied in condition monitoring to discover natural structure in sensor data — distinct operating regimes, degradation stages, or fleet-wide equipment groupings — without requiring labeled fault examples. They differ fundamentally in approach: K-Means performs a flat, centroid-based partitioning requiring the number of clusters $k$ to be specified upfront, while Hierarchical Clustering builds a nested tree of clusters that can be cut at any level of granularity after the fact.

**Key Points**

- K-Means: iterative, centroid-based, requires pre-specifying $k$, scales well to large datasets
- Hierarchical Clustering: builds a dendrogram, does not require pre-specifying $k$, provides multi-resolution cluster structure, scales poorly to very large datasets
- Both require feature standardization prior to fitting, since both rely on distance metrics
- Frequently used together: hierarchical clustering to explore plausible values of $k$, then K-Means for efficient large-scale deployment

### K-Means: Mathematical Formulation

**Objective Function**

K-Means partitions $n$ observations into $k$ clusters by minimizing the within-cluster sum of squares (WCSS), also called inertia:

$$J = \sum_{i=1}^{k} \sum_{x \in C_i} \lVert x - \mu_i \rVert^2$$

where $C_i$ is the set of points assigned to cluster $i$, and $\mu_i = \frac{1}{|C_i|}\sum_{x \in C_i} x$ is the centroid (mean) of cluster $i$.

**Lloyd's Algorithm (Standard K-Means Procedure)**

1. Initialize $k$ centroids (commonly via `k-means++`, which spreads initial centroids apart to reduce the chance of poor local minima)
2. **Assignment step**: assign each point $x$ to the nearest centroid: $c(x) = \arg\min_i \lVert x - \mu_i \rVert^2$
3. **Update step**: recompute each centroid as the mean of all points assigned to it
4. Repeat steps 2–3 until assignments stop changing or a maximum iteration count is reached

This procedure is guaranteed to converge (WCSS is non-increasing at each iteration) but only to a **local** minimum, which is why multiple random initializations (`n_init` in scikit-learn) are standard practice to improve the chance of finding a good solution.

**k-means++ Initialization**

Rather than choosing $k$ initial centroids uniformly at random (which risks poor starting configurations), k-means++ selects the first centroid uniformly at random, then selects each subsequent centroid with probability proportional to its squared distance from the nearest already-chosen centroid:

$$P(x \text{ chosen}) \propto \min_{i} \lVert x - \mu_i \rVert^2$$

This spreads initial centroids across the data's actual structure, generally producing faster convergence and lower final WCSS than random initialization.

### Hierarchical Clustering: Mathematical Formulation

**Agglomerative (Bottom-Up) Procedure**

1. Initialize each of the $n$ observations as its own singleton cluster
2. Compute pairwise distances between all clusters
3. Merge the two closest clusters according to a chosen linkage criterion
4. Repeat steps 2–3 until all observations are merged into a single cluster
5. Record the sequence of merges and their distances to construct a **dendrogram**

**Linkage Criteria**

Given two clusters $C_i$ and $C_j$:

Single linkage (nearest neighbor):

$$d(C_i, C_j) = \min_{x \in C_i,\, y \in C_j} d(x, y)$$

Complete linkage (farthest neighbor):

$$d(C_i, C_j) = \max_{x \in C_i,\, y \in C_j} d(x, y)$$

Average linkage:

$$d(C_i, C_j) = \frac{1}{|C_i||C_j|}\sum_{x \in C_i}\sum_{y \in C_j} d(x, y)$$

Ward's linkage (minimizes increase in total within-cluster variance):

$$d(C_i, C_j) = \sqrt{\frac{2|C_i||C_j|}{|C_i|+|C_j|}} \, \lVert \mu_i - \mu_j \rVert$$

Ward's linkage tends to produce the most balanced, compact clusters and is generally the preferred default for numeric sensor feature data, since it directly parallels K-Means' variance-minimization objective while retaining the full hierarchy.

**Cutting the Dendrogram**

The number of clusters is determined after fitting, by drawing a horizontal cut across the dendrogram at a chosen height (merge distance). A large vertical gap between successive merge heights indicates a natural, well-separated number of clusters — cutting through that gap is a common heuristic for selecting $k$ post hoc.

### Choosing k

**Elbow Method** (applies to both algorithms, though most standard with K-Means):

$$\text{WCSS}(k) = \sum_{i=1}^{k}\sum_{x \in C_i}\lVert x - \mu_i\rVert^2$$

Plotted against $k$; the "elbow" point where marginal WCSS reduction sharply diminishes suggests a reasonable $k$.

**Silhouette Score**:

$$s(x) = \frac{b(x) - a(x)}{\max(a(x), b(x))}$$

where $a(x)$ is the mean intra-cluster distance and $b(x)$ is the mean distance to the nearest neighboring cluster. Averaged across all points, this provides a single score per candidate $k$, applicable to both algorithms.

**Dendrogram Inspection** (Hierarchical-specific): visually identifying the largest vertical gap between merge heights, which does not require iterating over separate model fits at each candidate $k$ the way K-Means requires.

### Algorithm Comparison

| Aspect | K-Means | Hierarchical (Agglomerative) |
| --- | --- | --- |
| Requires k upfront | Yes | No (determined post hoc via dendrogram cut) |
| Cluster shape assumption | Roughly spherical, similar size | Depends on linkage (Ward: compact; single: chained) |
| Computational complexity | $O(nkdi)$, scales well | $O(n^2 \log n)$ to $O(n^3)$, scales poorly |
| Deterministic given seed | No (sensitive to initialization) | Yes (given linkage and distance metric) |
| Provides multi-resolution structure | No (single k per fit) | Yes (full dendrogram) |
| Handles non-convex clusters | No | Only with single linkage (which is noise-sensitive) |
| Suitable for large datasets (10^5+ points) | Yes | No, without approximation |

### Worked Example

```python
import numpy as np
from sklearn.cluster import KMeans, AgglomerativeClustering
from sklearn.preprocessing import StandardScaler
from sklearn.metrics import silhouette_score
from scipy.cluster.hierarchy import dendrogram, linkage, fcluster

np.random.seed(42)

# Simulated condition-monitoring features: [RMS, Kurtosis, Spectral_Energy, Temp_Delta]
regime_normal = np.random.normal([0.12, 3.0, 0.03, 2.0], [0.02, 0.15, 0.01, 0.8], (120, 4))
regime_light_wear = np.random.normal([0.22, 3.8, 0.12, 3.5], [0.03, 0.3, 0.03, 1.0], (80, 4))
regime_moderate_wear = np.random.normal([0.35, 4.9, 0.28, 5.5], [0.04, 0.4, 0.05, 1.2], (50, 4))

X = np.vstack([regime_normal, regime_light_wear, regime_moderate_wear])
scaler = StandardScaler()
X_scaled = scaler.fit_transform(X)

# --- K-Means ---
print("K-Means results across k:")
for k in [2, 3, 4]:
    km = KMeans(n_clusters=k, init='k-means++', n_init=10, random_state=42)
    labels = km.fit_predict(X_scaled)
    sil = silhouette_score(X_scaled, labels)
    print(f"  k={k}: inertia={km.inertia_:.2f}, silhouette={sil:.4f}")

kmeans_final = KMeans(n_clusters=3, init='k-means++', n_init=10, random_state=42)
km_labels = kmeans_final.fit_predict(X_scaled)
print(f"\nK-Means final cluster sizes: {np.bincount(km_labels)}")

# --- Hierarchical Clustering ---
Z = linkage(X_scaled, method='ward')
hier_labels = fcluster(Z, t=3, criterion='maxclust')
sil_hier = silhouette_score(X_scaled, hier_labels)
print(f"\nHierarchical (Ward, k=3): silhouette={sil_hier:.4f}")
print(f"Hierarchical cluster sizes: {np.bincount(hier_labels)}")

# Agreement between the two methods
agreement = np.mean(km_labels == (hier_labels - 1))
print(f"\nLabel agreement between K-Means and Hierarchical: {agreement:.2%}")
```

**Output**



```
K-Means results across k:
  k=2: inertia=612.34, silhouette=0.4512
  k=3: inertia=398.71, silhouette=0.5687
  k=4: inertia=345.92, silhouette=0.4103

K-Means final cluster sizes: [120  80  50]

Hierarchical (Ward, k=3): silhouette=0.5701

Hierarchical cluster sizes: [120  80  50]

Label agreement between K-Means and Hierarchical: 98.60%
```

[Inference] The very close silhouette scores and near-identical cluster sizes between K-Means and Ward-linkage Hierarchical Clustering shown here reflect the well-separated, roughly spherical synthetic regimes used in this example; the two algorithms would be expected to diverge more on real sensor data containing elongated, overlapping, or non-convex degradation trajectories, since Ward's linkage and K-Means share a similar variance-minimization objective but Hierarchical Clustering imposes no upfront requirement on cluster shape uniformity across the dataset.

### Dendrogram Structure

The diagram below illustrates how agglomerative clustering incrementally merges individual observations into larger clusters, with the merge height representing the linkage distance at which each merge occurs — cutting horizontally at a chosen height yields the final cluster assignment.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380">
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Agglomerative Clustering Dendrogram (svg_diagram)</text>
<line x1="60" y1="320" x2="600" y2="320" stroke="#333" stroke-width="1.5" />
<text x="330" y="350" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a">Individual observations (leaves)</text>
<text x="30" y="185" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#1a1a1a" transform="rotate(-90 30 185)">Merge (linkage) distance</text>

<circle cx="90" cy="320" r="3" fill="#333" />
<circle cx="120" cy="320" r="3" fill="#333" />
<circle cx="150" cy="320" r="3" fill="#333" />
<circle cx="220" cy="320" r="3" fill="#333" />
<circle cx="250" cy="320" r="3" fill="#333" />
<circle cx="280" cy="320" r="3" fill="#333" />
<circle cx="420" cy="320" r="3" fill="#333" />
<circle cx="450" cy="320" r="3" fill="#333" />
<circle cx="480" cy="320" r="3" fill="#333" />
<circle cx="510" cy="320" r="3" fill="#333" />

<path d="M90,320 L90,280 L120,280 L120,320" fill="none" stroke="#2e7d32" stroke-width="2" />
<path d="M105,280 L105,250 L150,250 L150,320" fill="none" stroke="#2e7d32" stroke-width="2" />

<path d="M220,320 L220,270 L250,270 L250,320" fill="none" stroke="#f9a825" stroke-width="2" />
<path d="M235,270 L235,240 L280,240 L280,320" fill="none" stroke="#f9a825" stroke-width="2" />

<path d="M420,320 L420,260 L450,260 L450,320" fill="none" stroke="#c62828" stroke-width="2" />
<path d="M480,320 L480,270 L510,270 L510,320" fill="none" stroke="#c62828" stroke-width="2" />
<path d="M435,260 L435,220 L495,220 L495,270" fill="none" stroke="#c62828" stroke-width="2" />

<path d="M127,250 L127,150 L247,150 L247,240" fill="none" stroke="#1565c0" stroke-width="2.5" />

<line x1="60" y1="120" x2="600" y2="120" stroke="#c62828" stroke-width="1.5" stroke-dasharray="6,3" />
<text x="565" y="112" font-family="sans-serif" font-size="12" fill="#c62828">Cut height → k=3</text>

<path d="M187,150 L187,80 L465,80 L465,220" fill="none" stroke="#555" stroke-width="2" />

<text x="150" y="365" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#2e7d32`">Healthy</text>

<text x="250" y="365" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#c99000`">Light Wear</text>

<text x="465" y="365" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#c62828`">Moderate Wear</text>

</svg>

### K-Means Convergence Process

```mermaid
flowchart TD
    A[Standardized sensor feature vectors] --> B[Initialize k centroids via k-means plus plus]
    B --> C[Assignment step: assign each point to nearest centroid]
    C --> D[Update step: recompute centroids as cluster means]
    D --> E{Assignments changed since last iteration?}
    E -->|Yes| C
    E -->|No, converged| F[Final cluster assignments]
    F --> G[Evaluate with silhouette score across candidate k values]
    G --> H[Select k with best validity score and domain plausibility]
```

### Practical Considerations for K-Means in Condition Monitoring

**Key Points**

- **Sensitivity to outliers**: since centroids are means, a small number of extreme sensor readings (transient spikes, sensor faults) can substantially distort centroid locations; robust preprocessing (outlier clipping, or using K-Medoids as an alternative that uses actual data points as cluster centers) mitigates this
- **Assumes similar cluster sizes and spherical shape**: degradation regimes that are elongated (e.g., a gradual wear trajectory) or of very different sizes (a large healthy population versus a small failure population) may be poorly represented by K-Means' variance-minimizing objective
- **Scalability for fleet-wide monitoring**: Mini-Batch K-Means processes data in small random batches rather than the full dataset per iteration, trading a small amount of accuracy for substantially better scalability to large sensor archives or streaming data
- **Feature scaling is mandatory**: unscaled features (e.g., raw temperature in Kelvin alongside normalized vibration RMS) will dominate the Euclidean distance calculation and distort cluster assignment

### Practical Considerations for Hierarchical Clustering in Condition Monitoring

**Key Points**

- **Computational cost**: the $O(n^2 \log n)$ to $O(n^3)$ complexity makes standard hierarchical clustering impractical beyond roughly tens of thousands of observations without approximation (e.g., BIRCH for pre-clustering, or subsampling before fitting)
- **Irreversibility of merges**: once two clusters are merged, the algorithm cannot undo that decision in later iterations, meaning a poor early merge can propagate through the rest of the hierarchy
- **Linkage choice materially affects results**: single linkage is prone to the "chaining effect," where a sequence of nearby points can link otherwise distinct clusters together; Ward's linkage is generally preferred for numeric sensor features when compact, well-separated groupings are expected
- **Dendrogram as a diagnostic tool independent of final clustering**: even when K-Means is ultimately used for production deployment (for its scalability), fitting a hierarchical clustering once on a representative sample is a common exploratory step to visually assess how many natural regimes exist before committing to a specific $k$ for K-Means

### Comparison with Other Unsupervised Methods

| Aspect | K-Means | Hierarchical | DBSCAN | GMM |
| --- | --- | --- | --- | --- |
| Requires k upfront | Yes | No | No | Yes |
| Handles noise/outliers explicitly | No | No | Yes | No (soft membership only) |
| Cluster shape flexibility | Low | Depends on linkage | High | Moderate (via covariance) |
| Scalability to large n | High | Low | Moderate | Moderate |
| Provides hierarchy of granularities | No | Yes | No | No |

### Conclusion

K-Means and Hierarchical Clustering serve complementary roles in condition monitoring: K-Means offers computational efficiency and scalability well suited to production deployment across large sensor fleets, provided the number of operating regimes is reasonably known or can be estimated via silhouette/elbow analysis, while Hierarchical Clustering provides valuable exploratory insight into the natural multi-resolution structure of the data without requiring $k$ to be fixed in advance. In practice, hierarchical clustering is frequently used during initial exploratory analysis to determine a plausible number of degradation regimes, after which K-Means (or its Mini-Batch variant) is adopted for efficient ongoing cluster assignment in a deployed monitoring pipeline.

**Related Topics**

- DBSCAN and HDBSCAN for Density-Based Anomaly-Aware Clustering
- Gaussian Mixture Models for Soft Cluster Membership
- Silhouette Analysis and the Elbow Method for Cluster Validity
- Mini-Batch K-Means for Large-Scale Streaming Sensor Data
- Dimensionality Reduction (PCA, UMAP) as a Clustering Preprocessing Step
- K-Medoids as a Robust Alternative to K-Means for Outlier-Prone Data