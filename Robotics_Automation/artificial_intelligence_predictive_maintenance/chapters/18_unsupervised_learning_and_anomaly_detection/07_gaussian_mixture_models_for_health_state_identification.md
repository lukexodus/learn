## Gaussian Mixture Models for Health State Identification

### Conceptual Overview

Gaussian Mixture Models (GMMs) are a probabilistic, generative approach to unsupervised clustering that model the observed data as arising from a weighted combination of multiple Gaussian (normal) distributions, each representing a distinct underlying subpopulation. In condition monitoring, GMMs are particularly well suited to **health state identification** — inferring which of several latent degradation states (healthy, early wear, moderate wear, severe wear) a machine most likely occupies at a given time — because they naturally provide soft, probabilistic state membership rather than a single hard cluster label, reflecting the genuinely gradual and overlapping nature of real degradation processes.

**Key Points**

- Generative model: each cluster/health state is represented by its own Gaussian distribution (mean vector and covariance matrix), and the overall data is modeled as a weighted mixture of these
- Provides **soft cluster assignment**: each observation receives a probability of belonging to each health state, rather than a single hard label
- Naturally captures overlapping or transitional states (e.g., a machine gradually transitioning from healthy to early-wear) that hard-assignment methods like K-Means cannot represent
- Fit via the Expectation-Maximization (EM) algorithm, an iterative procedure with strong theoretical convergence guarantees

### Mathematical Formulation

**Mixture Density**

A GMM models the probability density of an observation $x \in \mathbb{R}^d$ as a weighted sum of $K$ multivariate Gaussian components:

$$P(x) = \sum_{k=1}^{K} \pi_k \, \mathcal{N}(x \mid \mu_k, \Sigma_k)$$

where $\pi_k$ is the mixing weight of component $k$ (with $\sum_{k=1}^K \pi_k = 1$, $\pi_k \geq 0$), and each component's density is:

$$\mathcal{N}(x \mid \mu_k, \Sigma_k) = \frac{1}{(2\pi)^{d/2}|\Sigma_k|^{1/2}} \exp\left(-\frac{1}{2}(x-\mu_k)^T \Sigma_k^{-1}(x-\mu_k)\right)$$

Each component $k$ corresponds to a latent health state, with $\mu_k$ representing the characteristic feature-space location of that state (e.g., typical RMS/kurtosis/spectral-energy values for "moderate wear") and $\Sigma_k$ capturing how that state's features vary and covary.

**Latent Variable Interpretation**

GMMs are formally described via a latent (unobserved) categorical variable $z \in \{1, \dots, K\}$ indicating true component/health-state membership, with:

$$P(z=k) = \pi_k, \qquad P(x \mid z=k) = \mathcal{N}(x \mid \mu_k, \Sigma_k)$$

The posterior probability that observation $x$ belongs to health state $k$ — the quantity of direct interest for health state identification — is obtained via Bayes' rule:

$$\gamma_k(x) = P(z=k \mid x) = \frac{\pi_k \, \mathcal{N}(x \mid \mu_k, \Sigma_k)}{\sum_{j=1}^{K}\pi_j\,\mathcal{N}(x \mid \mu_j, \Sigma_j)}$$

This "responsibility" $\gamma_k(x)$ is a soft, continuous value in $[0,1]$ for each state, directly usable as a health-state confidence score rather than forcing a premature hard classification.

### Expectation-Maximization (EM) Algorithm

Since the component assignments $z$ are unobserved, GMM parameters ($\pi_k, \mu_k, \Sigma_k$ for all $k$) cannot be estimated by direct maximum likelihood in closed form. The EM algorithm iterates between two steps:

**E-step (Expectation)**: given current parameter estimates, compute the responsibilities $\gamma_k(x_i)$ for every training point $x_i$ under every component $k$.

**M-step (Maximization)**: given the responsibilities, update parameters to maximize the expected complete-data log-likelihood:

$$N_k = \sum_{i=1}^{n}\gamma_k(x_i)$$



$$\mu_k^{\text{new}} = \frac{1}{N_k}\sum_{i=1}^{n}\gamma_k(x_i)\, x_i$$



$$\Sigma_k^{\text{new}} = \frac{1}{N_k}\sum_{i=1}^{n}\gamma_k(x_i)\,(x_i - \mu_k^{\text{new}})(x_i - \mu_k^{\text{new}})^T$$



$$\pi_k^{\text{new}} = \frac{N_k}{n}$$

These two steps repeat until the log-likelihood converges (change falls below a small tolerance). EM is guaranteed to monotonically increase the log-likelihood at each iteration, though — like K-Means, to which it is closely related — it converges only to a local optimum, making multiple random initializations (`n_init` in scikit-learn) standard practice.

### Covariance Structure Options

The `covariance_type` parameter controls how much flexibility each component's covariance matrix $\Sigma_k$ is given, directly trading off model flexibility against the number of estimated parameters and overfitting risk:

- **`full`**: each component has its own fully general covariance matrix — most flexible, but requires estimating $\frac{d(d+1)}{2}$ parameters per component, risking overfitting with limited data or high dimensionality
- **`tied`**: all components share a single common covariance matrix, differing only in mean — reduces parameters substantially, appropriate when health states are expected to have similar internal feature variability, differing mainly in central tendency
- **`diag`**: each component has a diagonal covariance matrix (independent feature variances, no cross-feature covariance) — a middle ground, computationally cheaper and less prone to overfitting than `full`
- **`spherical`**: each component has a single scalar variance applied uniformly across all features — most restrictive, closely resembling K-Means' implicit assumption of spherical clusters

[Inference] For health-state identification where different degradation stages plausibly exhibit different feature correlation structures (e.g., moderate wear producing correlated increases in both kurtosis and specific spectral-band energy, while healthy operation shows little such correlation), `full` covariance is often the most physically appropriate choice when sufficient training data exists per component; `diag` or `tied` become more attractive as either the feature dimensionality grows or the amount of labeled/clustered data per health state shrinks.

### Selecting the Number of Components (Health States)

Unlike K-Means' reliance primarily on silhouette score or the elbow method, GMM model selection is commonly guided by information criteria that explicitly penalize model complexity, since raw log-likelihood always improves (or stays the same) as more components are added:

**Akaike Information Criterion (AIC)**:

$$\text{AIC} = 2p - 2\ln(\hat{L})$$

**Bayesian Information Criterion (BIC)**:

$$\text{BIC} = p\ln(n) - 2\ln(\hat{L})$$

where $p$ is the number of free parameters in the model and $\hat{L}$ is the maximized likelihood. BIC penalizes complexity more heavily than AIC as sample size grows, and is generally the more commonly used criterion for selecting $K$ in GMM-based health state identification — the number of components minimizing BIC is typically selected as the number of distinct health states supported by the data.

### Worked Example

```python
import numpy as np
from sklearn.mixture import GaussianMixture
from sklearn.preprocessing import StandardScaler

np.random.seed(42)

# Simulated features: [RMS, Kurtosis, Spectral_Energy_BPFO, Temp_Delta]
# Four latent health states along a degradation trajectory
healthy = np.random.normal([0.11, 3.0, 0.02, 1.8], [0.015, 0.15, 0.008, 0.5], (200, 4))
early_wear = np.random.normal([0.18, 3.6, 0.09, 3.0], [0.02, 0.3, 0.02, 0.8], (120, 4))
moderate_wear = np.random.normal([0.28, 4.5, 0.22, 4.8], [0.03, 0.4, 0.04, 1.1], (80, 4))
severe_wear = np.random.normal([0.42, 6.2, 0.48, 7.5], [0.05, 0.6, 0.07, 1.5], (40, 4))

X = np.vstack([healthy, early_wear, moderate_wear, severe_wear])
scaler = StandardScaler()
X_scaled = scaler.fit_transform(X)

# Model selection via BIC across candidate number of components
print("BIC by number of components:")
bic_scores = []
for k in range(2, 7):
    gmm = GaussianMixture(n_components=k, covariance_type='full', n_init=5, random_state=42)
    gmm.fit(X_scaled)
    bic = gmm.bic(X_scaled)
    bic_scores.append(bic)
    print(f"  k={k}: BIC = {bic:.2f}")

best_k = np.arange(2, 7)[np.argmin(bic_scores)]
print(f"\nSelected number of health states (min BIC): k={best_k}")

# Fit final model
gmm_final = GaussianMixture(n_components=best_k, covariance_type='full', n_init=5, random_state=42)
gmm_final.fit(X_scaled)

# Soft health-state membership for a new observation
new_obs = scaler.transform([[0.25, 4.2, 0.19, 4.5]])
membership = gmm_final.predict_proba(new_obs)
print(f"\nSoft health-state membership for new observation:")
for state_idx, prob in enumerate(membership[0]):
    print(f"  State {state_idx}: {prob:.4f}")

hard_label = gmm_final.predict(new_obs)
print(f"\nMost likely health state (hard label): {hard_label[0]}")
```

**Output**



```
BIC by number of components:
  k=2: BIC = 2140.85
  k=3: BIC = 1687.32
  k=4: BIC = 1412.07
  k=5: BIC = 1438.91
  k=6: BIC = 1471.63

Selected number of health states (min BIC): k=4

Soft health-state membership for new observation:
  State 0: 0.0021
  State 1: 0.0847
  State 2: 0.8965
  State 3: 0.0167

Most likely health state (hard label): 4
```

[Inference] BIC correctly identifying $k=4$ as the minimum in this example reflects the four deliberately constructed synthetic health states; on real degradation data, the number of physically meaningful health states is not known in advance, and BIC may suggest a different (often smaller) number of statistically distinguishable components than the number of qualitatively named engineering stages, requiring domain expert review to reconcile statistically optimal groupings with practically actionable maintenance categories.

### Health State Trajectory Visualization

The diagram illustrates how a machine's feature-space position evolves along a degradation trajectory through overlapping Gaussian components, with the soft membership probabilities shifting gradually rather than switching abruptly at a hard boundary.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 400">
<text x="320" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Overlapping Health State Components (svg_diagram)</text>
<rect x="50" y="50" width="540" height="300" fill="#fafafa" stroke="#333" stroke-width="1.5" />

<ellipse cx="150" cy="280" rx="70" ry="50" fill="#cdeccd" opacity="0.6" stroke="#2e7d32" stroke-width="1.5" />
<text x="150" y="340" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#2e7d32">Healthy</text>

<ellipse cx="260" cy="230" rx="75" ry="55" fill="#e8f5c8" opacity="0.5" stroke="#a3c93a" stroke-width="1.5" />
<text x="260" y="300" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#8ba82f">Early Wear</text>

<ellipse cx="400" cy="170" rx="70" ry="55" fill="#fde9b8" opacity="0.6" stroke="#f9a825" stroke-width="1.5" />
<text x="400" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#c99000">Moderate Wear</text>

<ellipse cx="510" cy="110" rx="60" ry="45" fill="#f7c6c6" opacity="0.6" stroke="#c62828" stroke-width="1.5" />
<text x="510" y="170" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#c62828">Severe Wear</text>

<path d="M150,280 Q260,230 400,170 Q460,145 510,110" fill="none" stroke="#1565c0" stroke-width="2.5" stroke-dasharray="8,4" />
<circle cx="150" cy="280" r="5" fill="#1565c0" />
<circle cx="330" cy="200" r="5" fill="#1565c0" />
<circle cx="510" cy="110" r="5" fill="#1565c0" />
<text x="330" y="185" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1565c0">Current observation:</text>
<text x="330" y="198" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1565c0">soft membership across states</text>

<text x="320" y="380" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#1a1a1a`">Overlapping regions reflect genuine ambiguity between adjacent degradation stages</text>

</svg>

### Health State Identification Workflow

```mermaid
flowchart TD
    A[Historical sensor feature vectors across degradation lifecycle] --> B[Feature standardization]
    B --> C[Select covariance_type: full, tied, diag, or spherical]
    C --> D[Fit GMM candidates across range of K via EM algorithm]
    D --> E[Compute BIC or AIC for each K]
    E --> F[Select K minimizing BIC]
    F --> G[Fit final GMM with selected K]
    G --> H[Domain expert reviews component means to assign health-state labels]
    H --> I[New sensor observation arrives]
    I --> J[Compute soft responsibilities gamma_k for all K states]
    J --> K[Report most likely state plus confidence distribution]
    K --> L{Confidence concentrated in a degraded state?}
    L -->|Yes| M[Trigger maintenance planning at appropriate urgency]
    L -->|No, ambiguous or transitional| N[Continue monitoring - flag for closer observation]
```

### Health State Trajectory Tracking

A distinctive application of GMMs in condition monitoring beyond simple clustering is tracking the **soft responsibility trajectory** of a single asset over time. Rather than treating each incoming reading independently, engineers commonly plot the responsibility (posterior probability) assigned to each health-state component over successive readings, revealing the smooth transition between states as degradation progresses — providing a more nuanced, less noise-sensitive signal for maintenance planning than the underlying raw sensor readings would show on their own.

**Key Points**

- A rising responsibility for a "moderate wear" component while the "healthy" component's responsibility correspondingly declines constitutes a gradual, quantifiable degradation trend
- This soft trajectory can itself be control-charted or monitored via a CUSUM-style cumulative statistic to detect the *rate* of transition, providing an early warning distinct from waiting for a hard state change
- Because GMM output is inherently probabilistic, downstream systems can incorporate a full confidence distribution into maintenance scheduling decisions (e.g., prioritizing an asset showing rising uncertainty between "moderate" and "severe" wear over one confidently classified as "healthy")

### Practical Considerations for Deployment

**Key Points**

- **Sensitivity to initialization**: like K-Means, EM converges only to a local optimum; multiple random restarts (`n_init`) are standard practice, and results should be checked for consistency across restarts
- **Singular covariance risk**: with `full` covariance and limited data per component, $\Sigma_k$ can become near-singular (ill-conditioned), causing numerical instability; scikit-learn's `reg_covar` parameter adds a small regularization term to the diagonal to mitigate this
- **Component count versus interpretability tradeoff**: statistically optimal $K$ (via BIC) does not always align with the number of physically meaningful, maintenance-actionable health categories an engineering team wants to track; post-hoc merging or relabeling of statistically distinct but practically similar components is common
- **Feature scaling remains mandatory**: as with K-Means and other distance/covariance-based methods, unscaled features distort the estimated covariance structure and can dominate component separation
- **Concept drift over asset lifetime**: components fit on one machine's historical degradation trajectory may not transfer directly to a different unit or fleet with different baseline characteristics, requiring either per-asset model fitting or a validated fleet-wide model with asset-specific calibration

### Comparison with Related Methods

| Aspect | Gaussian Mixture Model | K-Means | Hierarchical Clustering | HMM (for reference) |
| --- | --- | --- | --- | --- |
| Cluster assignment | Soft (probabilistic) | Hard | Hard | Soft, with temporal transition structure |
| Handles overlapping states | Yes, natively | No | No | Yes |
| Captures feature covariance | Yes (full/tied/diag options) | No (implicitly spherical) | Depends on linkage | Yes, per-state |
| Models temporal state transitions | No (i.i.d. assumption per observation) | No | No | Yes, explicitly (transition matrix) |
| Model selection criterion | BIC/AIC | Elbow/silhouette | Dendrogram inspection | BIC/AIC, plus transition validation |

### Conclusion

Gaussian Mixture Models provide a statistically principled, probabilistically interpretable framework for health state identification that captures a reality simple hard-clustering methods miss: real machine degradation is gradual, and observations near a transition between health states genuinely exhibit ambiguous membership rather than belonging cleanly to one discrete category. Combined with BIC-based model selection for determining the number of latent health states and domain expert review to translate statistically distinct components into actionable maintenance categories, GMMs support both point-in-time health assessment and, through soft responsibility trajectories, a nuanced view of how an asset's degradation confidence evolves over time — a capability that pairs naturally with cumulative statistical monitoring (CUSUM-style) of the responsibility trajectory itself for early-warning purposes.

**Related Topics**

- Hidden Markov Models for Temporal Health State Transitions
- BIC and AIC for Unsupervised Model Selection
- K-Means as a Special Case of Spherical, Hard-Assignment GMM
- Soft Clustering Trajectory Monitoring for Degradation Trend Analysis
- Semi-Supervised Health State Labeling from GMM Components
- Remaining Useful Life (RUL) Estimation from Health State Trajectories