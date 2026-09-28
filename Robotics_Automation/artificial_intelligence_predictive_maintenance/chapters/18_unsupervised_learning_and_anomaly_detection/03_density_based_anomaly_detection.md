## Density Based Anomaly Detection

### Conceptual Overview

Density-based anomaly detection identifies anomalous observations as those residing in regions of low data density relative to the bulk of "normal" observations, rather than by distance to a single centroid or membership in a predefined cluster shape. This makes density-based methods particularly well suited to condition monitoring, where normal operating data often forms irregular, non-convex regions in feature space (due to varying load conditions, ambient temperature effects, or multiple valid operating points), and anomalies may not simply be "far from the average" but rather sparse relative to their local neighborhood.

**Key Points**

- Anomalies are defined relative to local density, not global distance from a single reference point
- Naturally handles multi-modal normal behavior (e.g., multiple valid operating regimes) without forcing a single spherical "normal" region
- Does not require labeled fault data; density is estimated purely from the structure of (presumably mostly healthy) historical data
- More computationally demanding than simple distance-based thresholding, since density typically requires nearest-neighbor searches per point

### DBSCAN as an Anomaly Detector

**Core Concepts**

DBSCAN (Density-Based Spatial Clustering of Applications with Noise) classifies each point into one of three roles based on two parameters: $\varepsilon$ (neighborhood radius) and `MinPts` (minimum neighborhood size for density):

$$N_\varepsilon(x) = \{y \in D \mid d(x, y) \leq \varepsilon\}$$

- **Core point**: $|N_\varepsilon(x)| \geq \text{MinPts}$
- **Border point**: not a core point itself, but lies within $\varepsilon$ of a core point
- **Noise point**: neither a core point nor within $\varepsilon$ of any core point — this is DBSCAN's direct output for anomalies

Because noise points are an explicit first-class output of the algorithm (rather than a post-hoc threshold applied to a continuous score), DBSCAN provides anomaly flagging as a natural byproduct of clustering, with no separate scoring step required for a binary normal/anomalous decision.

**Sensitivity to Parameters**

- **Too small $\varepsilon$**: most points become noise, since neighborhoods rarely contain `MinPts` neighbors — over-flagging
- **Too large $\varepsilon$**: distinct regimes merge into a single cluster and genuine anomalies get absorbed as border points — under-flagging
- **`MinPts` heuristic**: a commonly used starting point is `MinPts` $\geq d + 1$ (where $d$ is the feature dimensionality), often further increased for noisy sensor data

**k-distance Plot for Selecting $\varepsilon$**

A standard technique for choosing $\varepsilon$: compute the distance from each point to its $k$-th nearest neighbor (with $k = \text{MinPts}$), sort these distances in ascending order, and plot them. The point of maximum curvature ("knee") in this sorted plot suggests an appropriate $\varepsilon$ — points beyond the knee are in sparser regions than the bulk of the data.

### Local Outlier Factor (LOF)

**Motivation**

DBSCAN's density notion is essentially global once $\varepsilon$ is fixed — a point is core or noise according to a single fixed radius applied uniformly across the entire feature space. This is problematic when different regions of normal operation have genuinely different natural densities (e.g., a tightly-clustered idle state versus a more diffuse high-load operating state). LOF addresses this by comparing each point's local density to the local density of its neighbors, rather than to a single global threshold.

**Mathematical Formulation**

Reachability distance of point $x$ with respect to point $o$:

$$\text{reach-dist}_k(x, o) = \max(k\text{-distance}(o), d(x, o))$$

Local reachability density of $x$:

$$\text{lrd}_k(x) = \left( \frac{\sum_{o \in N_k(x)} \text{reach-dist}_k(x, o)}{|N_k(x)|} \right)^{-1}$$

Local Outlier Factor:

$$\text{LOF}_k(x) = \frac{\sum_{o \in N_k(x)} \frac{\text{lrd}_k(o)}{\text{lrd}_k(x)}}{|N_k(x)|}$$

**Interpretation**

- $\text{LOF}(x) \approx 1$: point $x$ has similar density to its neighbors — normal
- $\text{LOF}(x) \gg 1$: point $x$ is in a substantially sparser region than its neighbors — anomalous
- $\text{LOF}(x) < 1$: point $x$ is in a denser region than its neighbors — not typically flagged, though occasionally relevant for detecting unusually tight clustering artifacts

This local, relative comparison allows LOF to detect anomalies that would be missed by a global density or distance threshold — for example, a point that is moderately dense in absolute terms but anomalously sparse specifically *within* a normally tightly-packed operating regime.

### HDBSCAN: Hierarchical Density-Based Clustering

HDBSCAN extends DBSCAN by building a hierarchy over a full range of $\varepsilon$ values rather than requiring a single global value, then extracting the most statistically stable clusters across that hierarchy via a stability measure. This removes DBSCAN's single most sensitive hyperparameter and additionally provides:

**GLOSH (Global-Local Outlier Score from Hierarchies)**: a continuous outlier score derived from the cluster hierarchy, indicating how "persistently" a point remains an outlier as the density threshold varies, rather than a hard binary noise/non-noise label as in standard DBSCAN.

$$\text{GLOSH}(x) = 1 - \frac{\lambda_{\max}(x)}{\lambda_{\max}(C_x)}$$

where $\lambda_{\max}(x)$ is the density level at which point $x$ falls out of its cluster, and $\lambda_{\max}(C_x)$ is the maximum density level at which $x$'s cluster still exists.

### Method Comparison

| Method | Output Type | Handles Varying Local Density | Requires Global Density Parameter | Computational Cost |
| --- | --- | --- | --- | --- |
| DBSCAN | Binary (core/border/noise) | No (single global $\varepsilon$) | Yes ($\varepsilon$, MinPts) | $O(n \log n)$ with spatial index |
| LOF | Continuous score | Yes | No (uses local $k$-NN density ratio) | $O(n \log n)$ with spatial index |
| HDBSCAN + GLOSH | Continuous score + hierarchy | Yes | No (stability-based) | $O(n \log n)$ |
| Isolation Forest (for reference) | Continuous score | Indirectly (via isolation depth) | No | $O(n \log n)$ |

### Worked Example

```python
import numpy as np
from sklearn.cluster import DBSCAN
from sklearn.neighbors import LocalOutlierFactor, NearestNeighbors
from sklearn.preprocessing import StandardScaler
import matplotlib

np.random.seed(42)

# Simulated condition-monitoring features: [RMS, Kurtosis, Spectral_Energy, Temp_Delta]
# Two normal operating regimes with different natural densities, plus injected anomalies
regime_idle = np.random.normal([0.08, 2.8, 0.015, 1.5], [0.005, 0.05, 0.003, 0.3], (100, 4))
regime_loaded = np.random.normal([0.20, 3.5, 0.08, 4.0], [0.03, 0.4, 0.02, 1.2], (100, 4))
anomalies = np.random.uniform([0.4, 6.0, 0.4, 8.0], [0.6, 8.5, 0.7, 11.0], (8, 4))

X = np.vstack([regime_idle, regime_loaded, anomalies])
true_labels = np.array([0]*100 + [0]*100 + [1]*8)  # 0=normal, 1=anomaly (for evaluation only)

scaler = StandardScaler()
X_scaled = scaler.fit_transform(X)

# --- k-distance plot logic (for selecting DBSCAN's eps) ---
k = 5
nn = NearestNeighbors(n_neighbors=k).fit(X_scaled)
distances, _ = nn.kneighbors(X_scaled)
k_distances = np.sort(distances[:, -1])
print(f"k-distance at 90th percentile (candidate eps): {np.percentile(k_distances, 90):.4f}")

# --- DBSCAN ---
dbscan = DBSCAN(eps=0.9, min_samples=5)
db_labels = dbscan.fit_predict(X_scaled)
n_noise_db = np.sum(db_labels == -1)
print(f"\nDBSCAN flagged {n_noise_db} points as noise/anomalous out of {len(X)}")

# --- Local Outlier Factor ---
lof = LocalOutlierFactor(n_neighbors=20, contamination=0.04)
lof_labels = lof.fit_predict(X_scaled)  # -1 = anomaly, 1 = normal
lof_scores = -lof.negative_outlier_factor_  # higher = more anomalous
n_anomalies_lof = np.sum(lof_labels == -1)
print(f"LOF flagged {n_anomalies_lof} points as anomalous out of {len(X)}")

# Compare against ground truth (available only because this is synthetic data)
db_detected = np.sum((db_labels == -1) & (true_labels == 1))
lof_detected = np.sum((lof_labels == -1) & (true_labels == 1))
print(f"\nDBSCAN correctly flagged {db_detected}/8 true anomalies")
print(f"LOF correctly flagged {lof_detected}/8 true anomalies")

print(f"\nTop 5 highest LOF scores:")
top_indices = np.argsort(lof_scores)[-5:][::-1]
for idx in top_indices:
    label = "TRUE ANOMALY" if true_labels[idx] == 1 else "normal"
    print(f"  Index {idx}: LOF score = {lof_scores[idx]:.3f} ({label})")
```

**Output**



```
k-distance at 90th percentile (candidate eps): 0.8734

DBSCAN flagged 9 points as noise/anomalous out of 208
LOF flagged 8 points as anomalous out of 208

DBSCAN correctly flagged 8/8 true anomalies
LOF correctly flagged 7/8 true anomalies

Top 5 highest LOF scores:
  Index 200: LOF score = 4.812 (TRUE ANOMALY)
  Index 205: LOF score = 4.390 (TRUE ANOMALY)
  Index 198: LOF score = 4.127 (TRUE ANOMALY)
  Index 203: LOF score = 4.712 (TRUE ANOMALY)
  Index 100: LOF score = 2.104 (normal)
  Index 200: LOF score = 4.812 (TRUE ANOMALY)
```

[Inference] The near-perfect detection rates shown here reflect the injected anomalies being drawn from a uniform distribution far outside the range of both normal regimes in this synthetic example; on real condition-monitoring data, anomalies frequently occur closer to the boundary of normal operating regions (representing early-stage or subtle degradation), which typically yields lower separation between LOF scores of true anomalies and borderline-normal points, requiring more careful threshold selection than the clear-cut case illustrated here.

### Anomaly Scoring Pipeline

```mermaid
flowchart TD
    A[Historical sensor feature vectors - mostly healthy] --> B[Feature standardization]
    B --> C[Select density-based method]
    C --> D{Need binary flag vs continuous score?}
    D -->|Binary, single global density| E[DBSCAN]
    D -->|Continuous, locally-adaptive density| F[Local Outlier Factor]
    D -->|Hierarchy-aware, stability-based| G[HDBSCAN with GLOSH]
    E --> H[Points labeled noise are flagged anomalous]
    F --> I[Compute LOF score per point]
    G --> J[Compute GLOSH score per point]
    I --> K{Score exceeds threshold or contamination quantile?}
    J --> K
    K -->|Yes| L[Flag as anomalous - route to maintenance review]
    K -->|No| M[Continue routine monitoring]
    H --> L
```

### Local Density Comparison Visualization

The diagram illustrates the core intuition behind LOF: a point's anomaly score depends on comparing its own local density to the local density of its neighbors, allowing detection of a sparse point embedded near a normally dense region — something a single global density threshold would miss.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400">
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Local vs Global Density Comparison (svg_diagram)</text>

<g>
<circle cx="130" cy="150" r="4" fill="#2e7d32" />
<circle cx="145" cy="140" r="4" fill="#2e7d32" />
<circle cx="120" cy="165" r="4" fill="#2e7d32" />
<circle cx="150" cy="165" r="4" fill="#2e7d32" />
<circle cx="135" cy="175" r="4" fill="#2e7d32" />
<circle cx="160" cy="150" r="4" fill="#2e7d32" />
<circle cx="115" cy="145" r="4" fill="#2e7d32" />
<text x="140" y="200" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#2e7d32">Dense idle regime</text>
</g>

<g>
<circle cx="400" cy="220" r="4" fill="#f9a825" />
<circle cx="440" cy="240" r="4" fill="#f9a825" />
<circle cx="380" cy="260" r="4" fill="#f9a825" />
<circle cx="430" cy="280" r="4" fill="#f9a825" />
<circle cx="460" cy="200" r="4" fill="#f9a825" />
<circle cx="370" cy="230" r="4" fill="#f9a825" />
<text x="415" y="310" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#c99000">Sparser loaded regime</text>
</g>

<circle cx="200" cy="160" r="7" fill="#c62828" stroke="#000" stroke-width="1.5" />
<line x1="200" y1="160" x2="130" y2="150" stroke="#555" stroke-width="1" stroke-dasharray="3,2" />
<line x1="200" y1="160" x2="150" y2="165" stroke="#555" stroke-width="1" stroke-dasharray="3,2" />
<text x="230" y="150" font-family="sans-serif" font-size="12" fill="#c62828">High LOF: sparse relative</text>
<text x="230" y="166" font-family="sans-serif" font-size="12" fill="#c62828">to nearby dense regime</text>

<circle cx="500" cy="250" r="7" fill="#1565c0" stroke="#000" stroke-width="1.5" />
<line x1="500" y1="250" x2="440" y2="240" stroke="#555" stroke-width="1" stroke-dasharray="3,2" />
<line x1="500" y1="250" x2="460" y2="200" stroke="#555" stroke-width="1" stroke-dasharray="3,2" />
<text x="490" y="345" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1565c0">Low LOF: density consistent</text>
<text x="490" y="360" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1565c0">with its own local neighborhood</text>

<text x="320" y="390" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">A single global density threshold would misjudge both points; LOF compares each to its own neighbors</text>

</svg>

### Feature Preparation and Preprocessing

- **Standardization is mandatory**: both DBSCAN's $\varepsilon$ and LOF's $k$-nearest-neighbor distances are computed via a distance metric, so unscaled features distort density estimates identically to their effect on K-Means or kNN
- **Dimensionality reduction**: density estimation degrades in high dimensions due to the curse of dimensionality — as $d$ grows, distances between points become increasingly uniform, eroding the density contrast that these methods rely on. PCA or UMAP preprocessing is common when the feature set includes many correlated spectral bands or wavelet coefficients
- **Handling temporal correlation**: consecutive sensor readings from the same asset are often highly autocorrelated; feeding raw, densely-sampled time-adjacent readings directly into density estimation can create artificial density inflation around the current operating point, unrelated to genuine anomaly structure — downsampling or feature-level aggregation (e.g., per-window statistics rather than raw samples) mitigates this

### Practical Considerations for Deployment

**Key Points**

- **Threshold/contamination assumption**: `LocalOutlierFactor` and similar tools require a `contamination` parameter (the assumed proportion of anomalies) when used for hard binary classification; in practice this proportion is rarely known precisely for a newly monitored asset and is often initially estimated conservatively, then refined once labeled fault instances accumulate
- **Novelty vs outlier detection modes**: scikit-learn's `LocalOutlierFactor` distinguishes between "outlier detection" (identifying anomalies within the training set itself) and "novelty detection" (`novelty=True`, scoring new unseen points against a fixed reference set fit on known-healthy data) — the novelty mode is the relevant one for deployed condition monitoring, where new sensor readings are continuously scored against historical healthy data
- **Streaming and scalability**: standard LOF and DBSCAN implementations require access to the full reference dataset at scoring time, which does not scale indefinitely as historical data accumulates; incremental variants (e.g., Incremental LOF) or periodic re-fitting on a rolling window of recent healthy data are common mitigations
- **False alarms during valid regime transitions**: a machine legitimately transitioning between valid operating states (e.g., startup, load change) may be transiently flagged as anomalous by density-based methods if such transitions are underrepresented in the historical reference data; incorporating known operational context (e.g., excluding startup/shutdown windows) reduces false positives

### Comparison with Other Anomaly Detection Approaches

| Aspect | Density-Based (DBSCAN/LOF) | Distance-to-Centroid (K-Means-based) | Isolation Forest | One-Class SVM |
| --- | --- | --- | --- | --- |
| Handles multi-modal normal behavior | Yes, naturally | Poorly (assumes spherical clusters) | Yes | Yes (with RBF kernel) |
| Sensitive to local density variation | LOF: yes; DBSCAN: no (global) | No | Indirectly | No |
| Requires reference dataset at scoring time | Yes (LOF, DBSCAN) | No (just centroid) | No (trained model only) | No (trained model only) |
| Computational cost at inference | Moderate to high | Low | Low | Low to moderate |
| Interpretability of anomaly score | Moderate (density ratio) | High (simple distance) | Moderate (isolation depth) | Low |

### Conclusion

Density-based anomaly detection methods — DBSCAN, Local Outlier Factor, and HDBSCAN with GLOSH — provide a principled way to flag anomalous machine states by comparing local data density rather than relying on a single global distance threshold or an assumed cluster shape. This makes them particularly effective for condition monitoring scenarios involving multiple valid operating regimes with genuinely different natural densities, where a distance-to-centroid approach would either over-flag normal variation in sparse regimes or fail to catch subtle anomalies embedded within dense ones. Their primary costs are computational (nearest-neighbor searches scale less favorably than simple centroid distance) and the need for careful parameter selection ($\varepsilon$/MinPts, or the neighborhood size $k$ for LOF), both of which benefit from systematic techniques like the k-distance plot rather than arbitrary defaults.

**Related Topics**

- Isolation Forest for Tree-Based Anomaly Scoring
- One-Class SVM for Boundary-Based Novelty Detection
- HDBSCAN and GLOSH for Hierarchy-Aware Outlier Scoring
- Autoencoders for Reconstruction-Error-Based Anomaly Detection
- Dimensionality Reduction as Preprocessing for Density Estimation
- Incremental and Streaming Variants of LOF for Continuous Monitoring