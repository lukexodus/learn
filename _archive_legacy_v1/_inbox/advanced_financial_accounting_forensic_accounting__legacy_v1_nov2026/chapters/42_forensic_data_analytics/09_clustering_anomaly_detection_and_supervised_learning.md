## Clustering, Anomaly Detection, and Supervised Learning


### Purpose and Scope

Forensic data analytics uses machine learning to rank large populations of transactions, entities, or accounts so that investigators spend limited time on the most suspicious items. Three method families do most of this work:

- **Clustering** groups records with similar behavior, without labels. It builds peer groups ("what is normal for this kind of vendor or account?") and exposes unusual segments.
- **Anomaly (outlier) detection** scores how unusual each record is relative to the population or its peer group. It needs no confirmed-fraud labels.
- **Supervised learning** learns from labeled history (confirmed fraud, audit adjustments, known error patterns) to estimate how likely a new record resembles those cases.

**Key Points**

- Output is a **ranked lead list**, not a conclusion. An anomaly is unusual, not necessarily improper, and a high model score is not evidence of intent.
- Fraud is rare, so accuracy is a misleading metric. Use precision at a fixed review capacity, lift, and precision-recall area (PR-AUC).
- Labeled fraud data is biased toward fraud that was already detected. Supervised models learn yesterday's detected schemes and can miss novel ones, so they should be paired with unsupervised methods.
- Reproducibility (fixed seeds, versioned data extracts, logged parameters) and documented rationale make results defensible in audit and legal settings.

---

### Choosing the Method Family

| Situation | Labels available? | Best-fit approach | Question answered |
| --- | --- | --- | --- |
| New data source, no confirmed cases | No | Anomaly detection, clustering | "What looks unusual?" |
| Understanding population structure | No | Clustering | "What are the natural peer groups?" |
| Prior investigations or restatements provide cases | Yes (limited) | Supervised, with class weighting | "What looks like cases we have seen?" |
| Some labels, many unlabeled records | Partial | Semi-supervised or hybrid (unsupervised scores as features) | "What resembles known cases, and what is novel?" |
| Need to explain flags to a client or court | Any | Interpretable models plus rule-based red flags | "Why was this flagged?" |

---

### Forensic Use Cases

| Domain | Typical features | Method examples |
| --- | --- | --- |
| Journal entry testing | Amount (log), posting hour, weekend flag, manual flag, round-amount flag, user, account pair, days to period end, self-approval | Isolation Forest on peer groups; rules plus supervised scoring |
| Accounts payable and vendors | Invoice amount relative to vendor history, near-threshold amounts, invoice frequency, vendor age, shared attributes | Clustering vendors into spend profiles; outliers within each cluster |
| Expense reports | Amount per category, merchant category, weekend, split transactions, duplicate receipts | Peer-group outliers by role or department |
| Payroll | Pay amount, overtime, bank account changes, ghost-employee indicators | Outlier detection per pay grade |
| Revenue and financial statements | Ratio changes (receivables, margins, accruals) | Supervised models such as the Beneish M-Score; peer-ratio outliers |
| Procurement | Bid patterns, award concentration, price versus market | Clustering of bidders; anomaly scores on bid spreads |

---

### Analytics Workflow

```mermaid
flowchart TD
    A["Define fraud scenarios and hypotheses"] --> B["Extract data and reconcile to control totals"]
    B --> C["Profile quality: nulls, duplicates, placeholders"]
    C --> D["Engineer features: ratios, flags, log transforms, peer-relative measures"]
    D --> E["Unsupervised layer: clustering and anomaly scores"]
    D --> F["Supervised layer: train on labeled history, time-ordered split"]
    E --> G["Combine scores with rule-based red flags"]
    F --> G
    G --> H["Rank by risk and exposure, set review capacity"]
    H --> I["Investigate and document disposition"]
    I --> J["Feed labels back; tune thresholds; monitor drift"]
    J --> D
```

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img" aria-labelledby="t d">
<title id="t">Layered Analytics Architecture (svg_diagram)</title>
<desc id="d">Unlabeled data flows through clustering and anomaly detection. Labeled history feeds a supervised model. Both produce a ranked review queue, and analyst dispositions feed back as new labels.</desc>
<rect x="0" y="0" width="760" height="360" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Layered Analytics Architecture (svg_diagram)</text>
<rect x="20" y="60" width="170" height="70" rx="8" fill="#d6eaf8" stroke="#1b4f72" stroke-width="2" />
<text x="105" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Unlabeled population</text>
<text x="105" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">all entries / vendors</text>
<rect x="250" y="60" width="170" height="70" rx="8" fill="#d5f5e3" stroke="#1e8449" stroke-width="2" />
<text x="335" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Clustering</text>
<text x="335" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">peer groups</text>
<rect x="480" y="60" width="170" height="70" rx="8" fill="#d5f5e3" stroke="#1e8449" stroke-width="2" />
<text x="565" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Anomaly detection</text>
<text x="565" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">outliers within peer group</text>
<rect x="20" y="190" width="170" height="70" rx="8" fill="#d6eaf8" stroke="#1b4f72" stroke-width="2" />
<text x="105" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Labeled history</text>
<text x="105" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">confirmed cases</text>
<rect x="250" y="190" width="170" height="70" rx="8" fill="#fdebd0" stroke="#935116" stroke-width="2" />
<text x="335" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Supervised model</text>
<text x="335" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">risk probability</text>
<rect x="480" y="190" width="170" height="70" rx="8" fill="#fadbd8" stroke="#922b21" stroke-width="2" />
<text x="565" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Ranked review queue</text>
<text x="565" y="240" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">score plus exposure</text>
<rect x="480" y="290" width="170" height="50" rx="8" fill="#f2f3f4" stroke="#7f8c8d" stroke-width="2" />
<text x="565" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Analyst dispositions</text>
<line x1="190" y1="95" x2="250" y2="95" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="420" y1="95" x2="480" y2="95" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="190" y1="225" x2="250" y2="225" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="420" y1="225" x2="480" y2="225" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="565" y1="130" x2="565" y2="190" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="565" y1="260" x2="565" y2="290" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="335" y1="130" x2="335" y2="190" stroke="#7f8c8d" stroke-width="2" stroke-dasharray="6 5" marker-end="url(#arr)" />
<text x="345" y="165" font-family="Arial, sans-serif" font-size="11" fill="#555555">peer-group features</text>
<path d="M480,315 L105,315 L105,260" fill="none" stroke="#7f8c8d" stroke-width="2" stroke-dasharray="6 5" marker-end="url(#arr)" />
<text x="290" y="308" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">confirmed outcomes become new labels</text>
</svg>

---

### Data Preparation and Feature Engineering

Feature design usually matters more than algorithm choice. Features should encode **fraud scenarios**, not just raw columns.

| Feature type | Examples | Rationale |
| --- | --- | --- |
| Magnitude | $\ln(\text{amount})$, amount divided by the user's or vendor's historical median | Amounts are right-skewed, so log scale stabilizes distances |
| Timing | Hour posted, weekend flag, days to period end, posting lag (entry date minus effective date) | Off-hours and period-end entries are classic management-override indicators |
| Digit patterns | Round-amount flag (divisible by 1,000), last-digit and first-digit distributions | Fabricated amounts often differ from natural digit patterns |
| Threshold proximity | Amount within 10% below an approval limit | Splitting or structuring to avoid review |
| Behavioral | Entries per user per day, new account pairings, first-time vendor flag | Deviations from established behavior |
| Control | Self-approval flag, manual-entry flag, user role | Segregation-of-duties breaches |
| Relational | Number of vendors sharing a bank account, shared-address counts | Network signals from entity resolution |
| Peer-relative | z-score of a measure within its peer group (account type, department, vendor category) | Converts global anomalies into contextual ones |

**Preparation rules**

1. **Reconcile first.** Confirm record counts and control totals to the ledger before modeling, or results cannot be defended.
2. **Scale for distance-based methods.** K-means, LOF, and k-nearest-neighbor methods are sensitive to feature scale. Tree ensembles are not.
3. **Handle mixed types deliberately.** Standardized binary flags inflate rare-flag distances. Consider Gower distance, k-prototypes, or clustering on continuous features and profiling by flags afterward.
4. **Prevent leakage.** Exclude fields created after detection (for example, "reviewed by fraud team", "reversal reason") from supervised features.
5. **Fit transformers on training data only** and apply them unchanged to later periods.

---

### Clustering

Clustering partitions records so that members of a group are more similar to each other than to other groups.

| Algorithm | How it works | Forensic strengths | Limitations |
| --- | --- | --- | --- |
| K-means | Minimizes squared distance to centroids | Fast; good for spend or behavior profiles | Needs $k$; assumes roughly spherical clusters; sensitive to outliers and scale |
| K-medoids | Uses actual records as centers | More robust to outliers | Slower on large data |
| Hierarchical (agglomerative) | Merges nearest groups into a dendrogram | Shows structure at several granularities; good for vendors or accounts | Memory heavy on large populations |
| DBSCAN / HDBSCAN | Density-based; labels sparse points as noise | Finds irregular shapes; noise points are outlier candidates | Sensitive to distance and density parameters |
| Gaussian mixture | Soft assignments from fitted Gaussians | Gives membership probabilities | Assumes Gaussian components |

**K-means objective**, where $\mu_j$ is the centroid of cluster $C_j$:

$$J = \sum_{j=1}^{k}\sum_{x_i \in C_j}\lVert x_i - \mu_j \rVert^2$$

**Silhouette coefficient** for record $i$, where $a(i)$ is the mean distance to its own cluster and $b(i)$ is the mean distance to the nearest other cluster. Values near 1 indicate well-separated clusters and values near 0 indicate overlap:

$$s(i) = \frac{b(i) - a(i)}{\max\{a(i),\, b(i)\}}$$

**Selecting and validating clusters**

- Compare several $k$ using silhouette, the elbow of $J$, and the Davies-Bouldin index. Prefer clusters that are **interpretable to an investigator**.
- Check stability by re-clustering on bootstrap samples or different seeds.
- Profile every cluster: size, median amount, share of manual entries, share of self-approved entries, and any known fraud rate.

**Forensic uses**

1. **Peer grouping.** Cluster accounts, users, or vendors so that anomaly detection runs inside each peer group instead of across incomparable populations.
2. **Small-cluster review.** Tiny clusters with unusual profiles (for example, all self-approved weekend entries) deserve direct inspection.
3. **Distance-to-centroid score.** Records far from their own centroid are outlier candidates.
4. **Entity grouping.** Cluster vendors by spend rhythm to detect shell-like behavior (many small identical invoices, sudden volume).

---

### Anomaly Detection

| Family | Methods | Idea | Notes |
| --- | --- | --- | --- |
| Statistical | z-score, robust z-score (MAD), IQR fences, Mahalanobis distance | Distance from the center of a distribution | Simple and explainable; weak on multimodal data |
| Proximity | k-nearest-neighbor distance, Local Outlier Factor (LOF) | Sparse neighborhoods imply outliers | Scale-sensitive; costly at large scale |
| Isolation | Isolation Forest | Anomalies are isolated with fewer random splits | Scales well; handles mixed-scale features |
| Reconstruction | PCA residual, autoencoders | Normal data reconstructs well; anomalies do not | Needs tuning; harder to explain |
| Boundary | One-class SVM | Learns a boundary around normal data | Sensitive to kernel and scale parameters |

**Robust z-score** (median $\tilde{x}$, MAD = median of absolute deviations), conventionally flagged when the absolute value exceeds 3.5:

$$M_i = \frac{0.6745\,(x_i - \tilde{x})}{\mathrm{MAD}}$$

**Mahalanobis distance**, which accounts for correlation between features:

$$D_M(x) = \sqrt{(x-\mu)^{\top}\Sigma^{-1}(x-\mu)}$$

**Isolation Forest anomaly score.** Let $h(x)$ be the path length needed to isolate $x$, averaged over trees, and let $c(n)$ be the expected path length for a sample of size $n$, with $H(i) \approx \ln(i) + 0.5772$:

$$s(x,n) = 2^{-\frac{E[h(x)]}{c(n)}}, \qquad c(n) = 2H(n-1) - \frac{2(n-1)}{n}$$

Scores near 1 indicate likely anomalies. Scikit-learn's `score_samples` returns the *negative* of this style of score (lower means more abnormal), so negate it to rank anomalies in descending order.

**Local Outlier Factor.** For $k$ neighbors $N_k(p)$, local reachability density $\mathrm{lrd}_k$ is the inverse of the mean reachability distance, and:

$$\mathrm{LOF}_k(p) = \frac{1}{|N_k(p)|}\sum_{o \in N_k(p)} \frac{\mathrm{lrd}_k(o)}{\mathrm{lrd}_k(p)}$$

Values well above 1 mean the point is in a sparser region than its neighbors.

**Practical guidance**

- Prefer **contextual anomalies**: unusual *for its peer group* (for example, a large entry for a small-expense account) rather than globally large.
- Use rankings, not hard cutoffs. Choose the review volume the team can handle (the top 0.5% or 1% by score) instead of relying on a model's default contamination setting.
- Combine statistical flags with **rule-based red flags** (round amounts, weekend postings, self-approval, entries just under limits). Rules are transparent and cover known patterns, while models catch combinations that no single rule describes.
- Univariate tests on amount alone miss pattern-based anomalies in which every individual value looks ordinary.

---

### Supervised Learning

Supervised models estimate $P(\text{suspicious} \mid x)$ from labeled history.

**Where labels come from**

| Label source | Strength | Bias to consider |
| --- | --- | --- |
| Confirmed investigation outcomes | High quality | Only detected cases exist; undetected fraud is labeled "clean" |
| Audit adjustments and restatements | Objective | Skewed to material, public-company errors |
| Regulatory enforcement releases | Well-documented | Small, non-random sample |
| Analyst dispositions of prior alerts | Plentiful, continuously refreshed | Reflects the old model's alert selection (feedback loop) |
| Synthetic or seeded cases | Controlled | May not resemble real behavior |

Because unlabeled records are not truly "negative", positive-unlabeled (PU) learning or careful sampling designs can be more appropriate than treating every unlabeled record as clean.

**Common algorithms**

| Model | Strengths | Cautions |
| --- | --- | --- |
| Logistic regression | Interpretable coefficients; stable with few positives; calibrated probabilities | Needs engineered interactions |
| Random forest | Handles nonlinearity; robust defaults | Probabilities need calibration; can overfit with very few positives |
| Gradient-boosted trees | Often highest accuracy on tabular data | Tuning, explainability, and overfitting risk |
| Rule lists, shallow trees | Highly explainable to clients and courts | Lower accuracy |
| Neural networks | Flexible for sequences or text | Data hungry; hardest to explain |

**Logistic model**:

$$P(y=1 \mid x) = \frac{1}{1 + e^{-(\beta_0 + \beta^{\top}x)}}$$

**Class imbalance.** Fraud is typically a small share of records.

- Use **class weights** (for example, `class_weight="balanced"`) or cost-sensitive learning as a first choice.
- If resampling (undersampling, SMOTE) is used, apply it only to training folds *after* splitting. Synthetic interpolation between suspicious records can create transactions that are not realistic.
- Do not rebalance the validation or test sets, so that metrics reflect true prevalence.

**Data splitting**

- Use **time-ordered splits** (train on earlier periods, validate and test on later ones). Random splits leak future patterns and overstate performance.
- Use **group-aware splits** when the same user, vendor, or case appears many times, so that no entity spans train and test.

**Evaluation metrics.** With prevalence this low, ROC-AUC can look comfortable while precision is poor. Prefer:

$$\text{Precision} = \frac{TP}{TP+FP} \qquad \text{Recall} = \frac{TP}{TP+FN} \qquad \text{Lift@}k = \frac{\text{Precision@}k}{\text{Prevalence}}$$

| Metric | Use |
| --- | --- |
| PR-AUC (average precision) | Overall ranking quality under imbalance; compare to the prevalence baseline |
| Precision@k and Lift@k | Quality of the top of the queue at the team's review capacity |
| Recall at capacity | Share of known cases captured within the reviewable queue |
| Confusion matrix at a chosen threshold | Concrete workload and miss counts |
| $F_2$ score | Weights recall above precision, when misses are costlier than reviews |

**Cost-based threshold.** If reviewing one alert costs $c$ and the expected loss avoided when a true case is caught is $L$, flagging a record with probability $p$ is worthwhile when:

$$p \cdot L \ge c \quad \Longleftrightarrow \quad p \ge \frac{c}{L}$$

For example, with a review cost of $150 and an expected recoverable loss of $12,000, the break-even probability is $150/12000 = 1.25\%$. This requires well-calibrated probabilities, so check calibration (reliability curves, isotonic or Platt scaling) before using it.

**Explainability.** Provide reason codes for every flag, using coefficients for linear models, permutation importance for global drivers, and SHAP values for local explanations. Explanations support analyst triage, challenge by the auditee, and testimony.

**A classical supervised example: Beneish M-Score.** The model estimates the probability of earnings manipulation from eight financial-statement indices (days sales in receivables, gross margin, asset quality, sales growth, depreciation, SG&A, accruals to assets, and leverage). Its commonly cited form is:

$$M = -4.84 + 0.920\,\mathrm{DSRI} + 0.528\,\mathrm{GMI} + 0.404\,\mathrm{AQI} + 0.892\,\mathrm{SGI} + 0.115\,\mathrm{DEPI} - 0.172\,\mathrm{SGAI} + 4.679\,\mathrm{TATA} - 0.327\,\mathrm{LVGI}$$

Scores above a cutoff (often cited as about $-1.78$) are treated as higher risk. The coefficients and cutoff come from the original estimation sample, so verify them against the source paper and re-validate on current data and industries before relying on them.

---

### Combining the Methods

| Pattern | How it works | Benefit |
| --- | --- | --- |
| Cluster, then detect | Segment into peer groups; run anomaly detection per cluster | Avoids flagging legitimately large entries in high-volume segments |
| Unsupervised scores as features | Add an Isolation Forest score to the supervised feature set | Injects novelty information; fit the unsupervised model on training data only |
| Ensemble of ranks | Average or max of normalized ranks from several detectors | Reduces dependence on one method's blind spots |
| Rules plus models | Known red flags score deterministically; models rank the rest | Transparency plus coverage |
| Active learning | Analysts label the most informative uncertain records | Grows labeled data efficiently |

---

### Practical Implementation (Python)

The script below builds synthetic journal entries with injected patterns (round amounts, near-threshold amounts, self-approval, off-hours, weekends), then applies clustering, three anomaly detectors, and supervised models with a time-ordered split. It requires `pip install numpy pandas scikit-learn`. Library behavior may vary by version, and the data is synthetic and illustrative.

```python
import numpy as np
import pandas as pd
import sklearn
from sklearn.preprocessing import StandardScaler
from sklearn.pipeline import make_pipeline
from sklearn.cluster import KMeans
from sklearn.ensemble import IsolationForest, RandomForestClassifier
from sklearn.neighbors import LocalOutlierFactor
from sklearn.linear_model import LogisticRegression
from sklearn.inspection import permutation_importance
from sklearn.metrics import (silhouette_score, average_precision_score,
                             roc_auc_score, precision_recall_curve,
                             confusion_matrix)

print("sklearn", sklearn.__version__)

# ---------- 0. Synthetic journal-entry data ----------
rng = np.random.default_rng(42)
n = 30_000
amount = rng.lognormal(7.5, 1.2, n)
r = rng.random(n) < 0.05
amount[r] = np.maximum(1000.0, np.round(amount[r], -3))
t = rng.random(n) < 0.03
amount[t] = rng.uniform(9000, 9990, t.sum())

df = pd.DataFrame({
    "amount": amount,
    "hour": np.clip(rng.normal(13, 3.5, n), 0, 23).astype(int),
    "weekend": (rng.random(n) < 0.08).astype(int),
    "manual": (rng.random(n) < 0.25).astype(int),
    "self_approved": (rng.random(n) < 0.03).astype(int),
    "days_to_period_end": rng.integers(0, 31, n),
})
df["log_amount"] = np.log(df["amount"])
df["round_amount"] = ((df["amount"] % 1000) == 0).astype(int)
df["near_threshold"] = df["amount"].between(9000, 9999.99).astype(int)
df["off_hours"] = ((df["hour"] < 6) | (df["hour"] > 21)).astype(int)
df["period_end"] = (df["days_to_period_end"] <= 2).astype(int)

logit = (-4.8 + 1.1 * df["weekend"] + 1.0 * df["off_hours"]
         + 1.6 * df["self_approved"] + 1.2 * df["near_threshold"]
         + 0.9 * df["round_amount"] + 0.6 * df["manual"]
         + 0.6 * df["period_end"] + 0.35 * (df["log_amount"] - 7.5))
df["fraud"] = (rng.random(n) < 1 / (1 + np.exp(-logit))).astype(int)
print("rows", n, "fraud rate", round(df["fraud"].mean(), 4),
      "positives", int(df["fraud"].sum()))

FEATURES = ["log_amount", "hour", "days_to_period_end", "weekend", "manual",
            "self_approved", "round_amount", "near_threshold", "off_hours",
            "period_end"]
y = df["fraud"].to_numpy()


def precision_at_frac(score, y, frac=0.01):
    k = int(len(y) * frac)
    idx = np.argsort(-score)[:k]
    p = y[idx].mean()
    return round(p, 3), round(p / y.mean(), 1)


# ---------- 1. Clustering ----------
CL = ["log_amount", "hour", "days_to_period_end", "weekend", "manual",
      "self_approved"]
Xc = StandardScaler().fit_transform(df[CL])
print("\n== K-means silhouette by k ==")
best_k, best_s = None, -1
for k in range(2, 8):
    km = KMeans(n_clusters=k, n_init=10, random_state=0).fit(Xc)
    s = silhouette_score(Xc, km.labels_, sample_size=5000, random_state=0)
    print(k, round(s, 3))
    if s > best_s:
        best_k, best_s = k, s
print("best k", best_k)
km = KMeans(n_clusters=best_k, n_init=10, random_state=0).fit(Xc)
df["cluster"] = km.labels_
dist = np.linalg.norm(Xc - km.cluster_centers_[km.labels_], axis=1)
summary = (df.groupby("cluster")
             .agg(size=("fraud", "size"), fraud_rate=("fraud", "mean"),
                  median_amount=("amount", "median"),
                  weekend_share=("weekend", "mean"),
                  self_appr_share=("self_approved", "mean"))
             .round(3))
print(summary)
print("dist-to-centroid top 1% precision/lift", precision_at_frac(dist, y))

# ---------- 2. Anomaly detection ----------
print("\n== Anomaly detection (top 1% flagged) ==")
Xa = StandardScaler().fit_transform(df[FEATURES])

iso = IsolationForest(n_estimators=200, random_state=0, n_jobs=-1).fit(Xa)
iso_score = -iso.score_samples(Xa)
print("IsolationForest", precision_at_frac(iso_score, y))

lof = LocalOutlierFactor(n_neighbors=35, n_jobs=-1)
lof.fit_predict(Xa)
lof_score = -lof.negative_outlier_factor_
print("LOF            ", precision_at_frac(lof_score, y))

x = df["log_amount"].to_numpy()
med = np.median(x)
mad = np.median(np.abs(x - med))
rz = 0.6745 * (x - med) / mad
print("Robust-z |z|>3.5 flagged", int((np.abs(rz) > 3.5).sum()),
      "fraud rate among flagged",
      round(y[np.abs(rz) > 3.5].mean(), 3) if (np.abs(rz) > 3.5).any() else None)
print("Robust-z score precision", precision_at_frac(np.abs(rz), y))

# ---------- 3. Supervised learning (chronological split) ----------
print("\n== Supervised (time-ordered 60/20/20) ==")
i1, i2 = int(0.6 * n), int(0.8 * n)
Xtr, ytr = df.loc[:i1 - 1, FEATURES], y[:i1]
Xva, yva = df.loc[i1:i2 - 1, FEATURES], y[i1:i2]
Xte, yte = df.loc[i2:, FEATURES], y[i2:]
print("positives train/val/test", ytr.sum(), yva.sum(), yte.sum())

rf = RandomForestClassifier(n_estimators=300, min_samples_leaf=5,
                            class_weight="balanced_subsample",
                            n_jobs=-1, random_state=0).fit(Xtr, ytr)
lr = make_pipeline(StandardScaler(),
                   LogisticRegression(class_weight="balanced",
                                      max_iter=1000)).fit(Xtr, ytr)

for name, m in [("LogReg", lr), ("RandForest", rf)]:
    p = m.predict_proba(Xte)[:, 1]
    print(name, "PR-AUC", round(average_precision_score(yte, p), 3),
          "ROC-AUC", round(roc_auc_score(yte, p), 3),
          "P@1% / lift", precision_at_frac(p, yte))
print("test prevalence (PR-AUC baseline)", round(yte.mean(), 4))

# threshold chosen on validation by maximizing F2
pv = rf.predict_proba(Xva)[:, 1]
P, R, T = precision_recall_curve(yva, pv)
P, R = P[:-1], R[:-1]
f2 = np.where((4 * P + R) > 0, 5 * P * R / (4 * P + R + 1e-12), 0)
thr = T[np.argmax(f2)]
pt = rf.predict_proba(Xte)[:, 1]
pred = (pt >= thr).astype(int)
tn, fp, fn, tp = confusion_matrix(yte, pred).ravel()
print("threshold", round(float(thr), 3), "TP", tp, "FP", fp, "FN", fn, "TN", tn,
      "precision", round(tp / max(tp + fp, 1), 3),
      "recall", round(tp / max(tp + fn, 1), 3))

# hybrid: add unsupervised score computed from training data only
sc = StandardScaler().fit(Xtr)
iso2 = IsolationForest(n_estimators=200, random_state=0, n_jobs=-1).fit(sc.transform(Xtr))
def add_if(X):
    o = X.copy()
    o["if_score"] = -iso2.score_samples(sc.transform(X))
    return o
rf2 = RandomForestClassifier(n_estimators=300, min_samples_leaf=5,
                             class_weight="balanced_subsample",
                             n_jobs=-1, random_state=0).fit(add_if(Xtr), ytr)
p2 = rf2.predict_proba(add_if(Xte))[:, 1]
print("RF + IF score PR-AUC", round(average_precision_score(yte, p2), 3))

pi = permutation_importance(rf, Xte, yte, scoring="average_precision",
                            n_repeats=5, random_state=0, n_jobs=-1)
imp = pd.Series(pi.importances_mean, index=FEATURES).sort_values(ascending=False)
print("\nPermutation importance (drop in PR-AUC)")
print(imp.round(3).head(6))
```

**Output**

Console output from one run (scikit-learn 1.9.1). Exact values can differ with library versions, platforms, and thread scheduling. Under NumPy 2.x, tuples print NumPy scalar wrappers such as `np.float64(0.067)`, which are shown here as plain numbers.

```text
sklearn 1.9.1
rows 30000 fraud rate 0.019 positives 570

== K-means silhouette by k ==
2 0.265
3 0.438
4 0.226
5 0.277
6 0.256
7 0.255
best k 3
          size  fraud_rate  median_amount  weekend_share  self_appr_share
cluster
0         2311       0.039       1866.831          1.000              0.0
1        26871       0.015       1922.944          0.000              0.0
2          818       0.090       2197.486          0.073              1.0
dist-to-centroid top 1% precision/lift (0.067, 3.5)

== Anomaly detection (top 1% flagged) ==
IsolationForest (0.15, 7.9)
LOF             (0.05, 2.6)
Robust-z |z|>3.5 flagged 10 fraud rate among flagged 0.0
Robust-z score precision (0.02, 1.1)

== Supervised (time-ordered 60/20/20) ==
positives train/val/test 352 105 113
LogReg PR-AUC 0.109 ROC-AUC 0.726 P@1% / lift (0.2, 10.6)
RandForest PR-AUC 0.081 ROC-AUC 0.69 P@1% / lift (0.183, 9.7)
test prevalence (PR-AUC baseline) 0.0188
threshold 0.278 TP 38 FP 647 FN 75 TN 5240 precision 0.055 recall 0.336
RF + IF score PR-AUC 0.091

Permutation importance (drop in PR-AUC)
self_approved         0.041
log_amount            0.031
near_threshold        0.024
weekend               0.010
days_to_period_end    0.004
hour                  0.003
```

**Reading the results**

| Result | Interpretation |
| --- | --- |
| Silhouette peaks at $k=3$ (0.438) | The three clusters are weekend entries (100% weekend), self-approved entries (100% self-approved), and everything else. The structure is driven by the binary flags, which illustrates how rare binary features dominate distance after standardization. |
| Cluster fraud rates: 9.0%, 3.9%, 1.5% | The self-approved cluster (818 entries) carries about 4.8 times the base-population rate (about 1.9%). Cluster profiling surfaces which segments deserve review even before any scoring. |
| Distance-to-centroid, top 1%: precision 6.7%, lift 3.5 | Distance from the cluster center beats random review but is a blunt score. |
| Isolation Forest, top 1%: precision 15.0%, lift 7.9 | The strongest unsupervised result here, because it uses all ten features, including the injected pattern flags. |
| LOF, top 1%: precision 5.0%, lift 2.6 | Weaker on this data. Density-based scores can be dominated by binary and discrete features. |
| Robust z on log amount: 10 flags, none fraudulent | Univariate amount outliers miss pattern-based anomalies such as round numbers, near-threshold amounts, and self-approval. |
| Logistic regression: PR-AUC 0.109 against a 0.0188 baseline | About 5.8 times the baseline, with 20% precision and a lift of 10.6 in the top 1%. |
| Random forest: PR-AUC 0.081, ROC-AUC 0.69 | Lower than logistic regression here. [Inference] The synthetic labels come from a noisy logistic process with weak signal and only a few hundred positives, which favors the simpler model. This ordering should not be generalized to real data. |
| F2-optimized threshold (0.278): 38 true positives, 647 false positives, 75 misses | Reviewing 685 of 6,000 test entries (about 11.4%) catches 33.6% of positives at 5.5% precision. This shows the workload and miss tradeoff that must be set against review cost and loss. |
| Adding the Isolation Forest score: PR-AUC 0.081 to 0.091 | A modest gain from the hybrid approach on this run. With so few positives, treat differences this size as possibly within noise and confirm with repeated splits. |
| Permutation importance: `self_approved` first | The drivers match the injected patterns (self-approval, amount, near-threshold), which supports the explainability check. |

The split in the script uses row order as a stand-in for time. With real data, sort by posting date before splitting.

---

### Evaluating Performance Without Ground Truth

| Technique | How it works |
| --- | --- |
| **Seeded test records** | Insert known anomalies (round amounts, near-threshold entries, self-approvals) into a test copy and measure how many rank in the top $k$ |
| **Stratified clerical review** | Analysts label a random sample from each score band; estimate precision per band |
| **Precision@k tracking** | Measure confirmed-lead share over the team's real review capacity each cycle |
| **Hit rate by signal** | Track which features and rules produce confirmed findings; retire or reweight weak ones |
| **Stability testing** | Re-run with different seeds, periods, and parameters and compare the top-ranked sets (for example, overlap of the top 1%) |
| **Backtesting on historical cases** | Check where known past cases would have ranked had the model been running |

---

### Common Pitfalls

| Pitfall | Cause | Mitigation |
| --- | --- | --- |
| Accuracy shown as the headline metric | Extreme class imbalance | Report PR-AUC, precision@k, lift, and recall at capacity |
| Data leakage | Features created after detection; random splits on time-ordered data | Time-ordered and group-aware splits; audit features for post-event fields |
| Label bias | Only detected fraud is labeled; unlabeled records are not truly clean | Pair with unsupervised methods; use PU learning; treat results as leads |
| Feedback loops | Alerts are labeled from the previous model's own selection | Hold out a random review sample to measure true prevalence |
| Scale and type mismatch in distance methods | Unscaled amounts; binary flags dominating after standardization | Scale, use Gower or k-prototypes, or cluster on continuous features only |
| Global instead of contextual outliers | One distribution for heterogeneous accounts | Detect within peer groups |
| Fixed contamination assumptions | Guessing the share of anomalies | Rank by score and cut at review capacity |
| Over-trusting synthetic or tuned results | Tuning on one test period | Repeat across periods; keep a final untouched test set |
| Concept drift | Business changes, new systems, new schemes | Monitor score distributions and alert yield; retrain on a schedule |
| Unexplainable flags | Black-box scores | Reason codes, SHAP, permutation importance, rule-based companions |
| Treating a score as proof | Confusing anomaly with misconduct | Corroborate with documents, approvals, and interviews through counsel |

---

### Governance, Defensibility, and Standards

- **Documentation.** Record data sources and extract dates, record counts and hashes, feature definitions, random seeds, parameters, library versions, thresholds, and rationale for each threshold.
- **Reproducibility.** A second analyst should be able to rerun the analysis and obtain the same ranked list from the same extract.
- **Validation.** Independently review model design, test performance on held-out periods, and re-validate when the population or the process changes.
- **Professional standards context.** Auditing standards such as ISA 240, AICPA AU-C 240, and PCAOB AS 2401 require auditors to address fraud risk and to test journal entries and other adjustments. Analytics can support that testing, but professional judgment and documentation remain the auditor's responsibility. Check the current text of each standard for applicability.
- **Privacy and legal.** Payroll, bank, and employee data are personal data. Obtain legal review of the lawful basis, access controls, retention, and cross-border transfer rules before running models, and restrict who can see raw identifiers.
- **Use of results.** Outputs are investigative leads. Disciplinary or legal steps should rest on corroborated evidence and follow counsel's direction.

---

**Conclusion**

Clustering, anomaly detection, and supervised learning answer different questions, and they work best together. Clustering defines what "normal" looks like for each peer group, anomaly detection ranks records that depart from it without needing labels, and supervised models concentrate review effort on patterns that resemble confirmed cases. The run above shows the workflow. Pattern-aware multivariate detectors outperformed a univariate amount test. A simple, well-weighted supervised model produced the best top-of-queue precision. The score alone cannot decide a case, because a flagged item still needs investigation. Defensible results depend on sound features, time-ordered validation, metrics suited to rare events, documented parameters, and human corroboration.

**Related Topics**

- Benford's Law and digit analysis for journal entries and invoices
- Journal entry testing and management override of controls
- Employee-to-vendor matching and entity resolution
- Duplicate payment and split-invoice detection
- Network and link analysis for fraud rings
- Time-series anomaly detection and seasonality adjustment
- Text analytics and NLP on memo fields, emails, and narratives
- Model explainability (SHAP, reason codes) for forensic reporting
- Semi-supervised and positive-unlabeled learning for fraud
- Financial statement fraud prediction models (Beneish M-Score, accrual-based models)
- Continuous monitoring and model drift management