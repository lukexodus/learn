## Information Theory Basics


### Overview

Information theory provides a mathematical framework for quantifying uncertainty, information content, and the divergence between probability distributions. In machine learning, these concepts underlie loss function design, feature selection, and model evaluation; in predictive maintenance specifically, information-theoretic measures help quantify how much a sensor reading reduces uncertainty about equipment health, and cross-entropy-based losses are the standard objective for training fault-classification models.

### Self-Information and Surprise

**Key Points**

The **self-information** (or "surprisal") of an event $x$ with probability $P(x)$ is:

$$I(x) = -\log_2 P(x)$$

measured in bits (using $\log_2$) or nats (using $\log_e$). Rare events carry high information content; certain events ($P(x)=1$) carry zero information. This formalizes an intuitive notion: an alert that a critical bearing has failed catastrophically (a rare event, low $P(x)$) is highly informative, whereas confirmation that a healthy machine remains healthy (a common event, high $P(x)$) carries little information.

**Example**

If a fault occurs with probability $P(\text{fault}) = 0.02$:

$$I(\text{fault}) = -\log_2(0.02) \approx 5.644 \text{ bits}$$

If a healthy reading occurs with $P(\text{healthy}) = 0.98$:

$$I(\text{healthy}) = -\log_2(0.98) \approx 0.029 \text{ bits}$$

The fault observation carries roughly 195 times more information content than the healthy observation, quantifying the intuition that rare diagnostic events are far more informative than routine ones.

### Entropy

**Shannon entropy** measures the average uncertainty (expected information content) of a random variable $X$ with distribution $P$:

$$H(X) = -\sum_x P(x)\log_2 P(x) = E[-\log_2 P(X)]$$

Entropy is maximized when $X$ is uniformly distributed (maximum uncertainty) and is zero when $X$ is deterministic (no uncertainty).

**Example**

For a binary fault indicator with $P(\text{fault})=0.02$, $P(\text{healthy})=0.98$:

$$H(X) = -(0.02\log_2 0.02 + 0.98\log_2 0.98) \approx -(0.02(-5.644) + 0.98(-0.029)) \approx 0.1414 \text{ bits}$$

This low entropy reflects that the outcome is highly predictable (usually healthy); a machine with $P(\text{fault})=0.5$ would have maximum entropy of exactly 1 bit, reflecting maximum unpredictability — directly relevant to understanding why rare-event classification (fault detection) is inherently a low-entropy, imbalanced-class problem requiring specialized evaluation metrics beyond raw accuracy.

**Joint and Conditional Entropy**

$$H(X,Y) = -\sum_{x,y}P(x,y)\log_2P(x,y)$$



$$H(Y|X) = H(X,Y) - H(X)$$

Conditional entropy $H(Y|X)$ quantifies remaining uncertainty about $Y$ after observing $X$ — e.g., remaining uncertainty about fault type after observing a specific vibration frequency signature.

### Mutual Information

**Mutual information** measures how much knowing one variable reduces uncertainty about another:

$$I(X;Y) = H(X) - H(X|Y) = H(Y) - H(Y|X) = \sum_{x,y}P(x,y)\log_2\frac{P(x,y)}{P(x)P(y)}$$

$I(X;Y) = 0$ if and only if $X$ and $Y$ are independent. Mutual information is widely used as a **feature selection criterion**: for a predictive maintenance model with dozens of candidate sensor features, computing $I(\text{sensor}_i ; \text{fault label})$ for each sensor ranks features by how much predictive information they carry about the target, independent of any particular model's assumptions (unlike correlation, which only captures linear relationships).

Below is an SVG diagram illustrating entropy, conditional entropy, and mutual information as a Venn-style relationship:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 460 260">
<text x="10" y="20" font-family="sans-serif" font-size="14" font-weight="bold">Entropy Relationships (svg_diagram)</text>
<circle cx="180" cy="140" r="100" fill="#4a90d9" fill-opacity="0.3" stroke="#4a90d9" stroke-width="2" />
<circle cx="280" cy="140" r="100" fill="#e08a2f" fill-opacity="0.3" stroke="#e08a2f" stroke-width="2" />
<text x="120" y="110" font-family="sans-serif" font-size="12" fill="#1e4d8c">H(X)</text>
<text x="330" y="110" font-family="sans-serif" font-size="12" fill="#c0691a">H(Y)</text>
<text x="215" y="145" font-family="sans-serif" font-size="11" fill="#333">I(X;Y)</text>
<text x="130" y="180" font-family="sans-serif" font-size="10" fill="#1e4d8c">H(X|Y)</text>
<text x="300" y="180" font-family="sans-serif" font-size="10" fill="#c0691a">H(Y|X)</text>
<text x="140" y="240" font-family="sans-serif" font-size="10">H(X,Y) = H(X) + H(Y) - I(X;Y)</text>
</svg>

### Cross-Entropy

**Cross-entropy** measures the average number of bits needed to encode samples from true distribution $P$ using a coding scheme optimized for distribution $Q$:

$$H(P,Q) = -\sum_x P(x)\log_2 Q(x)$$

Cross-entropy is minimized (equal to $H(P)$) exactly when $Q = P$. This is precisely why **cross-entropy loss** is the standard training objective for classification neural networks: given true labels (one-hot encoded, so $P$ places all probability mass on the correct class) and predicted probabilities $Q$ (the model's softmax output), minimizing cross-entropy pushes the model's predicted distribution toward the true label distribution.

**Binary Cross-Entropy** (for fault/no-fault classification):

$$L = -\frac{1}{m}\sum_{i=1}^m \left[y_i\log(\hat{y}_i) + (1-y_i)\log(1-\hat{y}_i)\right]$$

**Categorical Cross-Entropy** (for multi-class fault-type classification over $K$ classes):

$$L = -\frac{1}{m}\sum_{i=1}^m\sum_{k=1}^K y_{ik}\log(\hat{y}_{ik})$$

### Kullback-Leibler (KL) Divergence

KL divergence measures how one probability distribution diverges from a reference distribution:

$$D_{KL}(P \| Q) = \sum_x P(x)\log\frac{P(x)}{Q(x)} = H(P,Q) - H(P)$$

**Key Properties**

- $D_{KL}(P\|Q) \geq 0$, with equality if and only if $P=Q$ (Gibbs' inequality)
- **Not symmetric**: $D_{KL}(P\|Q) \neq D_{KL}(Q\|P)$ in general, so it is a divergence measure rather than a true distance metric
- Cross-entropy and KL divergence are related by $H(P,Q) = H(P) + D_{KL}(P\|Q)$; since $H(P)$ is fixed when $P$ is the true (label) distribution, minimizing cross-entropy loss is equivalent to minimizing $D_{KL}(P\|Q)$

**Predictive Maintenance Application**

KL divergence is commonly used in **drift detection**: comparing the distribution of live sensor readings $Q$ against a reference "healthy" distribution $P$ established during normal operation. A rising $D_{KL}(P\|Q)$ over time can signal that the sensor's operating distribution is drifting away from its established healthy baseline, potentially indicating gradual degradation before any single reading crosses a hard alarm threshold.

[Unverified] The specific KL-divergence threshold at which drift should trigger a maintenance alert versus normal operating variation is typically tuned empirically per sensor and equipment type rather than derived from a universal theoretical value.

### Jensen-Shannon Divergence

A symmetrized, bounded variant of KL divergence:

$$D_{JS}(P\|Q) = \frac{1}{2}D_{KL}(P\|M) + \frac{1}{2}D_{KL}(Q\|M), \quad M = \frac{1}{2}(P+Q)$$

Unlike KL divergence, $D_{JS}$ is symmetric and bounded between 0 and 1 (using $\log_2$), making it more convenient for some drift-monitoring dashboards where a bounded, symmetric distance metric between healthy and current sensor distributions is preferred for interpretability.

### Entropy in Decision Trees

Information gain, used to select splits in decision tree algorithms (relevant to tree-based predictive maintenance models like Random Forests and Gradient Boosted Trees), is defined directly via entropy reduction:

$$\text{Information Gain}(S, A) = H(S) - \sum_{v \in \text{Values}(A)} \frac{|S_v|}{|S|}H(S_v)$$

where $S$ is the dataset, $A$ is a candidate splitting feature (e.g., a threshold on vibration amplitude), and $S_v$ are the subsets resulting from the split. The algorithm greedily selects the feature/threshold combination maximizing information gain at each node, effectively choosing the split that most reduces uncertainty about the fault/no-fault label.

Below is a Mermaid diagram (fenced per specification) illustrating information-theoretic concepts applied across a predictive maintenance pipeline:

```mermaid
flowchart TD
    A[Candidate Sensor Features] --> B[Compute Mutual Information with Fault Label]
    B --> C[Rank and Select Top Features]
    C --> D[Train Classifier: minimize Cross-Entropy Loss]
    D --> E[Model Outputs Predicted Fault Probability Distribution Q]
    F[Historical Healthy Sensor Distribution P] --> G[Compute KL or JS Divergence: P vs Live Distribution]
    G --> H{Divergence Exceeds Threshold?}
    H -->|Yes| I[Flag Distributional Drift / Early Degradation]
    H -->|No| J[Continue Normal Monitoring]
    E --> K[Decision Tree Split via Information Gain]
```

### Worked Example: Feature Selection via Mutual Information

Suppose a predictive maintenance dataset has a binary fault label and two candidate features: vibration RMS amplitude (continuous, discretized into "high"/"low") and ambient room temperature (also discretized). Given joint frequency counts across $N$ samples:

| Vibration | Fault | Count |
| --- | --- | --- |
| High | Yes | 40 |
| High | No | 10 |
| Low | Yes | 5 |
| Low | No | 145 |

With $N=200$: $P(\text{High})=0.25$, $P(\text{Fault})=0.225$, $P(\text{High,Fault})=0.20$.

$$I(\text{High};\text{Fault term}) = P(\text{High,Fault})\log_2\frac{P(\text{High,Fault})}{P(\text{High})P(\text{Fault})} = 0.20\log_2\frac{0.20}{0.25 \times 0.225} \approx 0.20 \times 1.83 \approx 0.366$$

Summing this term across all four joint outcome combinations yields the total mutual information $I(\text{Vibration};\text{Fault})$, which can then be directly compared against the analogously computed $I(\text{Temperature};\text{Fault})$ to determine which sensor feature carries more predictive signal about the fault label — a concrete, model-agnostic feature ranking procedure.

### Common Pitfalls

- **Confusing entropy units**: entropy computed with $\log_2$ yields bits, while $\log_e$ (natural log) yields nats; mixing these inconsistently across a codebase produces results off by a constant factor ($\ln 2 \approx 0.693$).
- **Treating KL divergence as a true distance metric**: because $D_{KL}(P\|Q) \neq D_{KL}(Q\|P)$, algorithms and interpretations relying on symmetry or the triangle inequality (true metric properties) are invalid for raw KL divergence; Jensen-Shannon divergence should be used where symmetry is required.
- **Zero-probability issues**: KL divergence and cross-entropy are undefined (or infinite) when $Q(x)=0$ while $P(x)>0$; practical implementations require additive smoothing or clipping predicted probabilities away from exactly 0 or 1.
- **Ignoring class imbalance when interpreting entropy**: low overall entropy in a heavily imbalanced fault dataset does not imply the classification problem is easy; it reflects the label distribution's skew, and evaluation should rely on imbalance-aware metrics (precision/recall, not just accuracy or raw entropy reduction).

**Related Topics**

- Probability Theory Fundamentals
- Statistical Inference and Estimation Theory
- Loss Function Design for Predictive Maintenance
- Decision Trees and Ensemble Methods (Random Forests, Gradient Boosting)
- Anomaly and Drift Detection in Sensor Data
- Feature Selection and Dimensionality Reduction Techniques