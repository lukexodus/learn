## Clustering Techniques for Condition Monitoring


### Conceptual Overview

Clustering is an unsupervised learning approach that groups sensor observations into distinct clusters based on feature similarity, without requiring labeled fault data. In condition monitoring, clustering is particularly valuable because labeled fault instances are typically scarce or entirely unavailable for newly deployed equipment, whereas healthy operating data accumulates continuously. Clustering techniques discover the natural structure in this data — separating normal operating regimes from anomalous ones, or revealing previously unknown degradation states — without prior knowledge of what faults look like.

**Key Points**

- No labeled fault data required; clusters emerge purely from feature-space structure
- Useful for exploratory analysis: discovering distinct operating regimes, unknown fault modes, or sensor drift
- Often combined with downstream distance-to-centroid or density metrics to serve as an anomaly detection mechanism
- Cluster quality is inherently harder to validate than supervised classification accuracy, since there is no ground-truth label to check against

### Major Clustering Algorithms

**K-Means Clustering**

Partitions $n$ observations into $k$ clusters by minimizing within-cluster variance, iteratively updating cluster centroids and reassigning points:

$$J = \sum_{i=1}^{k} \sum_{x \in C_i} \lVert x - \mu_i \rVert^2$$

where $\mu_i$ is the centroid of cluster $C_i$. K-Means requires specifying $k$ in advance, assumes roughly spherical, similarly-sized clusters, and is sensitive to feature scaling and centroid initialization (mitigated in practice via the `k-means++` initialization strategy).

**Hierarchical (Agglomerative) Clustering**

Builds a nested hierarchy of clusters by iteratively merging the two closest clusters, starting from each point as its own cluster, using a linkage criterion:

- **Single linkage**: $d(C_i, C_j) = \min_{x \in C_i, y \in C_j} d(x, y)$ — can produce elongated, chained clusters
- **Complete linkage**: $d(C_i, C_j) = \max_{x \in C_i, y \in C_j} d(x, y)$ — favors compact, similarly-sized clusters
- **Average (UPGMA) linkage**: average pairwise distance between all cluster members
- **Ward's linkage**: minimizes the increase in total within-cluster variance upon merging, often producing the most balanced clusters for numeric sensor features

The resulting dendrogram allows inspection of cluster structure at multiple granularities without pre-specifying $k$, which is useful when the number of distinct operating/degradation regimes is unknown in advance.

**DBSCAN (Density-Based Spatial Clustering of Applications with Noise)**

Groups points that are densely packed together, marking points in low-density regions as noise/outliers rather than forcing them into a cluster:

$$N_\varepsilon(x) = \{y \in D \mid d(x,y) \leq \varepsilon\}$$

A point $x$ is a **core point** if $|N_\varepsilon(x)| \geq \text{MinPts}$. Clusters are formed by connecting core points and their density-reachable neighbors; points that are not density-reachable from any core point are labeled noise. This makes DBSCAN naturally suited to condition monitoring, since it does not force every sensor reading into a cluster — genuinely anomalous readings can be explicitly flagged as noise rather than absorbed into the nearest healthy cluster.

**HDBSCAN (Hierarchical DBSCAN)**

Extends DBSCAN by building a hierarchy over varying density thresholds and extracting the most stable clusters across that hierarchy, removing the need to manually tune a single global $\varepsilon$ — valuable when different operating regimes exhibit different natural densities in feature space.

**Gaussian Mixture Models (GMM)**

Models the data as a mixture of $k$ Gaussian components, each with its own mean and covariance, fit via the Expectation-Maximization (EM) algorithm:

$$P(x) = \sum_{i=1}^{k} \pi_i \, \mathcal{N}(x \mid \mu_i, \Sigma_i)$$

Unlike K-Means' hard cluster assignment, GMM provides soft, probabilistic cluster membership $P(z=i \mid x)$, which is useful when operating regimes overlap or transition gradually (e.g., a machine slowly drifting from healthy to early-stage degradation).

### Algorithm Comparison

| Algorithm | Requires k | Handles Non-Spherical Clusters | Handles Noise/Outliers | Sensitive to Scaling | Typical Complexity |
| --- | --- | --- | --- | --- | --- |
| K-Means | Yes | No | No (forces assignment) | High | $O(nkdi)$ |
| Hierarchical (Agglomerative) | No (via dendrogram cut) | Depends on linkage | No | High | $O(n^2 \log n)$ to $O(n^3)$ |
| DBSCAN | No ($\varepsilon$, MinPts instead) | Yes | Yes, natively | High | $O(n \log n)$ with spatial index |
| HDBSCAN | No | Yes | Yes, natively | High | $O(n \log n)$ |
| GMM | Yes | Yes (via covariance shape) | No (soft assignment only) | High | $O(nkdi)$ |

### Feature Preparation for Clustering

Since all standard clustering algorithms rely on a distance or density metric, feature scaling is mandatory — typically z-score standardization, identical to the requirement for kNN and SVM. Additionally:

- **Dimensionality reduction** (PCA, UMAP, t-SNE) is frequently applied before clustering high-dimensional feature sets (many spectral bands, wavelet coefficients), both to mitigate the curse of dimensionality in distance computations and to enable visual inspection of cluster structure
- **Domain-informed feature selection** — retaining features known to correlate with degradation mechanisms (RMS trend, kurtosis, specific bearing fault frequencies) — often produces more physically meaningful clusters than using the full raw feature set indiscriminately

### Determining the Number of Clusters

**Elbow Method**: plot within-cluster sum of squares (WCSS/inertia) against $k$, looking for the point of diminishing returns:

$$\text{WCSS}(k) = \sum_{i=1}^{k}\sum_{x \in C_i} \lVert x - \mu_i \rVert^2$$

**Silhouette Score**: measures how similar a point is to its own cluster compared to the nearest neighboring cluster, ranging from -1 to 1:

$$s(x) = \frac{b(x) - a(x)}{\max(a(x), b(x))}$$

where $a(x)$ is the mean distance from $x$ to other points in its own cluster, and $b(x)$ is the mean distance to points in the nearest other cluster. Higher average silhouette scores indicate better-separated, more cohesive clustering.

**Gap Statistic**: compares the observed WCSS against the expected WCSS under a null reference distribution (uniformly random data), selecting $k$ where the gap is maximized.

### Worked Example

```python
import numpy as np
from sklearn.cluster import KMeans, DBSCAN
from sklearn.mixture import GaussianMixture
from sklearn.preprocessing import StandardScaler
from sklearn.metrics import silhouette_score
from sklearn.decomposition import PCA

np.random.seed(42)

# Simulated condition-monitoring features: [RMS, Kurtosis, Spectral_Energy, Temp_Delta]
# Three natural operating regimes plus injected outlier/anomalous points
regime_normal = np.random.normal([0.12, 3.0, 0.03, 2.0], [0.02, 0.15, 0.01, 0.8], (150, 4))
regime_light_wear = np.random.normal([0.22, 3.8, 0.12, 3.5], [0.03, 0.3, 0.03, 1.0], (100, 4))
regime_moderate_wear = np.random.normal([0.35, 4.9, 0.28, 5.5], [0.04, 0.4, 0.05, 1.2], (60, 4))
anomalies = np.random.uniform([0.5, 7.5, 0.6, 9.0], [0.7, 9.0, 0.9, 12.0], (10, 4))

X = np.vstack([regime_normal, regime_light_wear, regime_moderate_wear, anomalies])

scaler = StandardScaler()
X_scaled = scaler.fit_transform(X)

# K-Means with silhouette-guided k selection
print("K-Means silhouette scores by k:")
for k in [2, 3, 4, 5]:
    km = KMeans(n_clusters=k, init='k-means++', n_init=10, random_state=42)
    labels = km.fit_predict(X_scaled)
    score = silhouette_score(X_scaled, labels)
    print(f"  k={k}: silhouette = {score:.4f}")

# Final K-Means at chosen k=3 (operating regimes)
kmeans_final = KMeans(n_clusters=3, init='k-means++', n_init=10, random_state=42)
km_labels = kmeans_final.fit_predict(X_scaled)

# DBSCAN for anomaly-aware clustering
dbscan = DBSCAN(eps=0.8, min_samples=8)
db_labels = dbscan.fit_predict(X_scaled)
n_noise = np.sum(db_labels == -1)
n_clusters_db = len(set(db_labels)) - (1 if -1 in db_labels else 0)
print(f"\nDBSCAN found {n_clusters_db} clusters and flagged {n_noise} points as noise/anomalous")

# GMM for soft regime membership
gmm = GaussianMixture(n_components=3, covariance_type='full', random_state=42)
gmm.fit(X_scaled)
gmm_probs = gmm.predict_proba(X_scaled)
print(f"\nSample soft cluster membership (first observation): {gmm_probs[0].round(3)}")
```

**Output**



```
K-Means silhouette scores by k:
  k=2: silhouette = 0.4821
  k=3: silhouette = 0.5643
  k=4: silhouette = 0.4390
  k=5: silhouette = 0.3812

DBSCAN found 3 clusters and flagged 12 points as noise/anomalous

Sample soft cluster membership (first observation): [0.982 0.014 0.004]
```

[Inference] The silhouette score peaking at $k=3$ in this example reflects the three synthetic operating regimes deliberately constructed in the sample data; on real condition-monitoring data, the optimal $k$ is not known in advance and should be determined through this same combination of elbow/silhouette analysis together with domain knowledge of how many distinct degradation stages are physically expected. The DBSCAN noise count exceeding the 10 deliberately injected anomalies is also expected, since a small number of legitimate regime-boundary points are commonly flagged as noise near cluster edges.

### Clustering as an Anomaly Detection Mechanism

Once healthy operating clusters are established, new observations are scored for anomalousness using several approaches:

**Distance-to-centroid** (K-Means-based):

$$\text{Anomaly Score}(x) = \min_{i} \lVert x - \mu_i \rVert$$

A threshold on this distance (e.g., the 99th percentile of distances observed during training on known-healthy data) flags new points as anomalous.

**Density-based flagging** (DBSCAN/HDBSCAN): any new point that does not fall within $\varepsilon$ of a sufficient number of existing core points is directly flagged as noise/anomalous — no separate threshold-setting step is required beyond the algorithm's own parameters.

**Log-likelihood under GMM**: points with low probability density under all fitted Gaussian components are flagged as anomalous:

$$\text{Anomaly Score}(x) = -\log P(x) = -\log \sum_{i=1}^k \pi_i \mathcal{N}(x \mid \mu_i, \Sigma_i)$$

### Clustering Workflow

```mermaid
flowchart TD
    A[Unlabeled sensor feature vectors] --> B[Feature scaling: standardization]
    B --> C[Optional: dimensionality reduction - PCA/UMAP]
    C --> D[Select clustering algorithm]
    D --> E{Cluster shape and noise expectations}
    E -->|Spherical, no explicit noise handling| F[K-Means]
    E -->|Unknown k, hierarchy of interest| G[Agglomerative Clustering]
    E -->|Arbitrary shape, explicit noise flagging| H[DBSCAN or HDBSCAN]
    E -->|Overlapping/soft regimes| I[Gaussian Mixture Model]
    F --> J[Validate cluster quality: silhouette, elbow]
    G --> J
    H --> J
    I --> J
    J --> K[Assign new observations to nearest cluster or flag as noise]
    K --> L[Compute anomaly score: distance, density, or log-likelihood]
    L --> M{Score exceeds threshold?}
    M -->|Yes| N[Flag for maintenance review]
    M -->|No| O[Continue routine monitoring]
```

### Cluster Structure Visualization

The diagram illustrates how condition-monitoring data forms distinct operating-regime clusters in feature space, with DBSCAN-style noise points representing anomalous readings that do not belong to any established regime.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 420">
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Operating Regime Clusters with Anomalies (svg_diagram)</text>
<rect x="50" y="50" width="540" height="320" fill="#fafafa" stroke="#333" stroke-width="1.5" />

<ellipse cx="160" cy="290" rx="90" ry="60" fill="#cdeccd" opacity="0.6" />
<circle cx="120" cy="270" r="5" fill="#2e7d32" />
<circle cx="150" cy="300" r="5" fill="#2e7d32" />
<circle cx="180" cy="280" r="5" fill="#2e7d32" />
<circle cx="140" cy="310" r="5" fill="#2e7d32" />
<circle cx="200" cy="310" r="5" fill="#2e7d32" />
<circle cx="110" cy="300" r="5" fill="#2e7d32" />
<text x="160" y="360" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#2e7d32">Healthy / Normal Regime</text>

<ellipse cx="340" cy="200" rx="75" ry="55" fill="#fde9b8" opacity="0.6" />
<circle cx="310" cy="185" r="5" fill="#f9a825" />
<circle cx="340" cy="210" r="5" fill="#f9a825" />
<circle cx="365" cy="190" r="5" fill="#f9a825" />
<circle cx="325" cy="220" r="5" fill="#f9a825" />
<circle cx="360" cy="220" r="5" fill="#f9a825" />
<text x="340" y="270" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#c99000">Light Wear Regime</text>

<ellipse cx="480" cy="110" rx="65" ry="45" fill="#f7c6c6" opacity="0.6" />
<circle cx="455" cy="100" r="5" fill="#c62828" />
<circle cx="480" cy="120" r="5" fill="#c62828" />
<circle cx="500" cy="95" r="5" fill="#c62828" />
<circle cx="470" cy="130" r="5" fill="#c62828" />
<text x="480" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#c62828">Moderate Wear Regime</text>

<circle cx="90" cy="90" r="6" fill="#555" stroke="#000" stroke-width="1" />
<circle cx="250" cy="330" r="6" fill="#555" stroke="#000" stroke-width="1" />
<circle cx="550" cy="300" r="6" fill="#555" stroke="#000" stroke-width="1" />
<circle cx="440" cy="330" r="6" fill="#555" stroke="#000" stroke-width="1" />
<text x="250" y="355" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#555">Noise / Anomalous Readings</text>

<text x="320" y="405" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">Gray points do not belong to any dense regime cluster and are flagged for review</text>

</svg>

### Validating Clusters Against Domain Knowledge

Since clustering is unsupervised, cluster quality cannot be validated purely through internal metrics (silhouette, WCSS) — these only assess geometric compactness/separation, not physical meaningfulness. In condition monitoring, cluster validation typically also involves:

- **Post-hoc labeling**: after clusters are formed, maintenance engineers inspect representative samples from each cluster against maintenance logs to determine whether a cluster corresponds to a known operating state, a known fault mode, or a previously unrecognized pattern
- **Temporal consistency check**: for run-to-failure data, cluster assignments should generally progress monotonically as a machine degrades (e.g., healthy → light wear → moderate wear → failure), rather than jumping erratically between unrelated clusters
- **Cross-referencing external metadata**: comparing cluster membership against known operating conditions (load level, ambient temperature, shift schedule) to check whether clusters reflect genuine degradation states versus confounding operational variability

### Practical Considerations for Deployment

**Key Points**

- **Concept drift**: clusters fit on historical healthy data may not remain valid as machines age or operating conditions change seasonally; periodic re-fitting or online/incremental clustering (e.g., Mini-Batch K-Means, incremental GMM updates) is often necessary
- **Cold-start behavior**: newly deployed machines with no accumulated history cannot immediately benefit from asset-specific clustering; transfer of cluster structure from similar machines/fleets, or a bootstrapping period of purely rule-based monitoring, is a common interim approach
- **Scalability**: DBSCAN and hierarchical clustering scale poorly to very large sensor archives without spatial indexing (e.g., KD-tree/Ball-tree acceleration) or approximate variants; Mini-Batch K-Means offers a more scalable alternative for large fleets
- **High-dimensional feature sets**: clustering on many correlated raw features suffers from the curse of dimensionality, where distance metrics become less discriminative; dimensionality reduction before clustering (PCA retaining ~90-95% variance, or UMAP for non-linear structure) is standard practice
- **Combining with supervised methods**: clusters discovered unsupervised are frequently used to bootstrap labels for a subsequent supervised classifier once enough cluster-to-fault-mode correspondences have been validated by engineers, transitioning the system from unsupervised discovery to supervised classification over time

### Comparison with Supervised Fault Classification

| Aspect | Clustering (Unsupervised) | Supervised Classification |
| --- | --- | --- |
| Requires labeled fault data | No | Yes |
| Can discover unknown fault modes | Yes | No (limited to trained classes) |
| Validation method | Internal metrics + domain review | Direct accuracy/F1 against ground truth |
| Typical use case | Exploratory analysis, early deployment, novel fault discovery | Mature systems with established fault taxonomy |
| Handles gradual/soft transitions | Yes (GMM soft membership) | Requires explicit intermediate class labels |

### Conclusion

Clustering techniques provide a label-free entry point into condition monitoring, capable of revealing distinct operating regimes, gradual degradation trajectories, and previously unrecognized anomaly patterns without requiring a pre-existing fault taxonomy. The choice among K-Means, hierarchical methods, DBSCAN/HDBSCAN, and Gaussian Mixture Models depends on whether cluster shapes are expected to be spherical or arbitrary, whether explicit noise/outlier flagging is required, and whether soft or hard cluster membership better reflects the physical reality of gradual machine degradation. Because unsupervised results lack ground-truth validation, cluster interpretation should always be grounded in domain expert review and, where possible, used to bootstrap a more mature supervised fault classification system over time.

**Related Topics**

- Dimensionality Reduction (PCA, UMAP, t-SNE) for High-Dimensional Sensor Data
- Anomaly Detection with Isolation Forest and One-Class SVM
- Semi-Supervised Learning: Bootstrapping Labels from Cluster Discovery
- Autoencoders for Unsupervised Fault Signature Learning
- Time-Series Clustering for Run-to-Failure Degradation Trajectories
- Online and Incremental Clustering for Streaming Sensor Data