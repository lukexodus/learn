## Artificial Intelligence in Fraud Detection


### Overview

Artificial intelligence (AI) in fraud detection is the use of machine learning (ML), statistical modeling, graph analytics, natural language processing (NLP), and, increasingly, large language models (LLMs) to find indicators of fraud in financial and operational data. It is used in forensic accounting engagements, internal audit, external audit, compliance, and corporate investigations.

AI does not replace professional skepticism, legal judgment, or evidence-gathering discipline. It changes where examiners look, how fast they can look, and how much of the population they can test. Instead of sampling 60 journal entries, an examiner can score 6 million and review the 200 most unusual.

**Key Points**

- AI is a prioritization and pattern-discovery layer. Its outputs are leads and risk scores, not findings of fraud.
- Fraud is rare, adversarial, and often unlabeled, which makes it a hard ML problem (extreme class imbalance, label noise, concept drift, evasion).
- The best-performing programs are hybrid: rules, statistical tests, supervised models, unsupervised anomaly detection, graph analytics, and NLP, with human investigators and a feedback loop.
- Forensic use demands explainability, reproducibility, documentation, and evidentiary defensibility beyond what typical commercial ML requires.
- Governance matters as much as modeling: model risk management, privacy law, bias testing, and chain of custody for model outputs.

---

### Fraud Landscape and Detection Context

#### The Fraud Taxonomy

The Association of Certified Fraud Examiners (ACFE) classifies occupational fraud into three branches (the "Fraud Tree"):

| Category | Examples | Typical frequency | Typical loss per case |
| --- | --- | --- | --- |
| Asset misappropriation | Skimming, billing schemes, payroll fraud, expense reimbursement fraud, check tampering, inventory theft | Most common | Lowest |
| Corruption | Bribery, kickbacks, conflicts of interest, bid rigging | Moderate | Moderate |
| Financial statement fraud | Fictitious revenue, premature revenue recognition, concealed liabilities, improper asset valuation | Least common | Highest |

The ACFE *Report to the Nations* is published periodically and its statistics (median loss, detection-method shares, median duration) change by edition. In recent editions, tips have been the most common detection method, and proactive data monitoring and analysis has been associated with lower losses and faster detection. Consult the latest edition for current figures.

#### The Fraud Triangle and Why It Matters for Modeling

The Fraud Triangle (Cressey) describes three conditions for occupational fraud: **pressure** (incentive), **opportunity**, and **rationalization**. Models cannot observe rationalization directly, but they can approximate the other two:

- **Opportunity proxies:** weak segregation of duties, override access, dormant vendors, unreviewed manual journals.
- **Pressure proxies:** covenant proximity, earnings-target proximity, bonus thresholds, employee financial-distress indicators (where lawful to use).
- **Rationalization proxies (weak, text-based):** language patterns in emails and chats [Inference: linguistic proxies are noisy and should only support, never establish, a conclusion].

#### Limits of Traditional Detection

- **Sampling risk:** Manual or statistical sampling can miss low-frequency, high-impact events.
- **Static rules:** Thresholds such as "payments above $10,000" are easy to learn and evade (structuring just below the limit).
- **Volume:** Modern ERP systems generate millions of postings per period.
- **Unstructured evidence:** Emails, contracts, and chat logs are too voluminous for manual review.
- **Speed:** Real-time payments and automated workflows shorten the window for intervention.

---

### Where AI Fits: Scheme-to-Technique Mapping

| Fraud scheme | Primary data | Typical AI or analytic technique |
| --- | --- | --- |
| Manual journal entry manipulation | General ledger, user logs | Isolation Forest, autoencoders, rule-based red flags, Benford tests |
| Fictitious vendor / shell company | Vendor master, AP, bank details | Entity resolution, graph link analysis, community detection |
| Duplicate or split invoices | AP invoices, POs | Fuzzy matching, embedding similarity, threshold-clustering analysis |
| Payroll ghost employees | HR master, payroll, bank accounts | Graph analysis, anomaly detection on pay patterns |
| Expense report abuse | T&E, receipts (images) | Supervised classifiers, OCR plus NLP, merchant-category anomalies |
| Procurement collusion / bid rigging | Bids, award histories | Network analysis, pricing-pattern statistics |
| Revenue manipulation | Subledger, shipping, contracts | Time-series anomaly detection, cutoff analysis, NLP on contracts |
| Financial statement fraud | Financial statements, MD&A, filings | Beneish M-score, supervised ML (boosted ensembles), linguistic features |
| Money laundering / payment fraud | Transactions, KYC | Supervised models, GNNs, sequence models, rules plus ML |
| Collusive communication | Email, chat | NLP, topic modeling, LLM-assisted triage |
| Synthetic identity / deepfake-enabled fraud | Onboarding data, audio and video | Biometric liveness, device intelligence, deepfake classifiers |

---

### End-to-End Architecture

#### Reference Pipeline

(svg_diagram) The diagram below shows a six-stage reference pipeline.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 330" width="900" height="330" role="img">
<title>AI Fraud Detection Pipeline (svg_diagram)</title>
<rect x="0" y="0" width="900" height="330" fill="#ffffff" />
<text x="450" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#222222">AI Fraud Detection Pipeline (svg_diagram)</text>
<rect x="15" y="80" width="125" height="130" rx="8" fill="#e8f1fb" stroke="#2f6fb0" stroke-width="2" />
<text x="77" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a3a5c">1. Data Sources</text>
<text x="77" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">ERP / GL</text>
<text x="77" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">AP / AR / Payroll</text>
<text x="77" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Bank / Cards</text>
<text x="77" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Email / Contracts</text>
<rect x="162" y="80" width="125" height="130" rx="8" fill="#eaf6ec" stroke="#3b8a4a" stroke-width="2" />
<text x="224" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1d4a27">2. Ingest and Prep</text>
<text x="224" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">ETL and lineage</text>
<text x="224" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Completeness checks</text>
<text x="224" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Entity resolution</text>
<text x="224" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Hash and preserve</text>
<rect x="309" y="80" width="125" height="130" rx="8" fill="#fdf3e1" stroke="#c98a1b" stroke-width="2" />
<text x="371" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#5c3d08">3. Features</text>
<text x="371" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Amount and timing</text>
<text x="371" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">User behavior</text>
<text x="371" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Graph metrics</text>
<text x="371" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Text embeddings</text>
<rect x="456" y="80" width="125" height="130" rx="8" fill="#f3e9fa" stroke="#7a45a8" stroke-width="2" />
<text x="518" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#3d1f58">4. Models</text>
<text x="518" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Rules and Benford</text>
<text x="518" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Supervised ML</text>
<text x="518" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Anomaly detection</text>
<text x="518" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Graph and NLP</text>
<rect x="603" y="80" width="125" height="130" rx="8" fill="#fbe9e9" stroke="#b33a3a" stroke-width="2" />
<text x="665" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#5a1b1b">5. Score and Triage</text>
<text x="665" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Score fusion</text>
<text x="665" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Cost-based threshold</text>
<text x="665" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Reason codes (SHAP)</text>
<text x="665" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Queue ranking</text>
<rect x="750" y="80" width="125" height="130" rx="8" fill="#e6f5f5" stroke="#2a8a8a" stroke-width="2" />
<text x="812" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#144848">6. Investigation</text>
<text x="812" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Case management</text>
<text x="812" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Evidence collection</text>
<text x="812" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Reporting</text>
<text x="812" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Outcome labeling</text>
<line x1="140" y1="145" x2="160" y2="145" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="287" y1="145" x2="307" y2="145" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="434" y1="145" x2="454" y2="145" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="581" y1="145" x2="601" y2="145" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="728" y1="145" x2="748" y2="145" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<path d="M812,210 L812,265 L518,265 L518,212" fill="none" stroke="#444444" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arr)" />
<text x="665" y="287" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Feedback loop: confirmed and cleared cases become labels for retraining</text>
<text x="450" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#555555">Governance layer: model risk management, privacy controls, audit trail, versioning</text>
</svg>

#### Lifecycle and Decision Flow

```mermaid
flowchart TD
    A[Raw financial and operational data] --> B[Quality checks and entity resolution]
    B --> C[Feature store]
    C --> D1[Rules and statistical tests]
    C --> D2[Supervised models]
    C --> D3[Unsupervised and graph models]
    C --> D4[NLP and LLM analysis]
    D1 --> E[Score fusion and prioritization]
    D2 --> E
    D3 --> E
    D4 --> E
    E --> F{Score above cost-based threshold?}
    F -- Yes --> G[Analyst triage with reason codes]
    F -- No --> H[Log and continue monitoring]
    G --> I{Credible fraud indicator?}
    I -- Yes --> J[Forensic investigation and evidence preservation]
    I -- No --> K[Close as false positive with documented reason]
    J --> L[Remediation, reporting, legal referral]
    J --> M[Outcome labels]
    K --> M
    M --> D2
    M --> D3
```

---

### Data Foundations and Feature Engineering

#### Common Data Sources

| Source | Key fields | Fraud relevance |
| --- | --- | --- |
| General ledger / journal entries | Entry ID, account, amount, posting date, entry date, user, source, description | Management override, earnings manipulation |
| Accounts payable | Vendor, invoice number, amount, approval, payment date, bank account | Billing schemes, duplicate payments |
| Vendor master | Name, address, tax ID, bank account, creation date, creator | Shell vendors, conflicts of interest |
| HR and payroll | Employee ID, address, bank account, pay history | Ghost employees, payroll manipulation |
| Procurement | RFQs, bids, POs, receipts | Bid rigging, kickbacks |
| Treasury and bank | Transactions, counterparties, wire details | Layering, round-tripping |
| Access and system logs | Login, role changes, override events | Control circumvention |
| Unstructured data | Email, chat, contracts, PDFs | Intent, collusion, hidden terms |

#### Journal Entry Feature Library

Journal entry testing is required in the fraud-risk standards for audits (for example, ISA 240 and PCAOB AS 2401), because management override of controls is presumed to be a risk in every engagement. Typical engineered features:

- **Amount features:** log-amount, roundness (amount divisible by 1,000), proximity to approval thresholds (for example, 95–99.9% of a limit), Benford conformity by account.
- **Timing features:** weekend or holiday posting, after-hours posting, days after period end, gap between document date and posting date.
- **User features:** posting frequency, share of manual entries, number of distinct accounts touched, first-time user-account pairs, user seniority (override risk).
- **Account-pair features:** unusual debit-credit combinations (for example, debit cash, credit revenue by a non-sales user), rarely used accounts, reserve or accrual accounts near period end.
- **Descriptive features:** blank or generic descriptions, text embedding distance from account norms.
- **Sequence features:** reversal pairs, entries posted just before and reversed just after the close.

#### Entity Resolution and Data Quality

Fraud often hides in inconsistent identifiers. Common techniques:

- **Normalization:** casing, punctuation, legal-suffix stripping ("Ltd", "Inc", "Corp").
- **Fuzzy matching:** Levenshtein, Jaro-Winkler, token-set ratios for names and addresses.
- **Deterministic keys:** tax ID, bank account, phone, email domain.
- **Blocking:** limit candidate pairs to feasible comparisons for scalability.

Data quality controls for forensic use should include record counts reconciled to source, control totals tied to the trial balance, hash values for extracted files, and documented transformations. Poor completeness can invalidate every downstream result.

---

### Core Techniques

#### Rules, Red Flags, and Statistical Tests

Rules remain essential because they are transparent, auditable, and tied to known schemes. Typical forensic tests include duplicate payment detection, gaps in check sequences, vendor-employee address matches, and payments just under approval limits. Statistical tests (Benford, z-scores, Mahalanobis distance) provide a bridge between rules and ML.

**Benford's Law.** For naturally occurring numerical data spanning several orders of magnitude, the probability of leading digit $d$ is:

$$P(d) = \log_{10}\left(1 + \frac{1}{d}\right), \quad d \in \{1,\dots,9\}$$

Conformity measures:

$$\chi^2 = \sum_{d=1}^{9} \frac{(O_d - E_d)^2}{E_d}, \qquad \text{MAD} = \frac{1}{9}\sum_{d=1}^{9}\left|AP_d - EP_d\right|$$

where $O_d$ and $E_d$ are observed and expected counts, and $AP_d$ and $EP_d$ are actual and expected proportions. With large samples, $\chi^2$ almost always rejects, so MAD is often preferred. Nigrini's commonly cited first-digit MAD bands are: 0–0.006 close conformity, 0.006–0.012 acceptable, 0.012–0.015 marginally acceptable, above 0.015 nonconformity.

Benford tests are not valid for every dataset (assigned numbers, narrow ranges, or amounts with approval caps). A deviation is a reason to investigate, not proof of fraud.

#### Supervised Learning

Supervised models learn from labeled cases (confirmed fraud versus cleared). Common algorithms:

- **Logistic regression:** $P(y=1\mid x)=\sigma(w^\top x+b)$. Transparent, a strong baseline, easy to defend.
- **Gradient-boosted trees (XGBoost, LightGBM, HistGradientBoosting):** typically strong on tabular data. They capture nonlinearities and interactions with limited preprocessing.
- **Random forests:** robust, with less tuning.
- **RUSBoost and other imbalance-aware ensembles:** combine random undersampling with boosting. A well-known published study (Bao, Ke, Li, Yu, and Zhang, *Journal of Accounting Research*, 2020) applied RUSBoost to raw financial data items to predict accounting fraud in U.S. public companies and reported improved out-of-sample performance over earlier accrual-based models. Verify exact results in the paper before citing.
- **Deep learning (MLPs, sequence models, transformers):** useful for sequences of transactions and high-dimensional inputs, but often no better than boosted trees on purely tabular features [Inference: depends on data volume and feature richness].

**Class imbalance.** Fraud prevalence may be 0.01%–1%. Strategies include cost-sensitive learning, resampling (SMOTE, undersampling), focal loss, and anomaly-detection framing. If you reweight or resample, the predicted probabilities no longer reflect true fraud probabilities, so recalibrate (Platt scaling or isotonic regression) before applying cost-based thresholds.

#### Unsupervised and Semi-Supervised Anomaly Detection

Used when labels are scarce, which is the norm in forensic work.

**Isolation Forest.** Anomalies are isolated in fewer random splits. For a sample of size $n$, the anomaly score is:

$$s(x,n) = 2^{-\frac{E[h(x)]}{c(n)}}, \qquad c(n) = 2H(n-1) - \frac{2(n-1)}{n}$$

where $h(x)$ is the path length of $x$ in a tree, and $H(i) \approx \ln(i) + 0.5772$ is the harmonic number. Scores near 1 indicate likely anomalies, and scores well below 0.5 indicate normal points.

**Mahalanobis distance** accounts for correlated features:

$$D_M(x) = \sqrt{(x-\mu)^\top \Sigma^{-1} (x-\mu)}$$

**Local Outlier Factor (LOF)** compares a point's local density to its neighbors' densities. **One-Class SVM** learns a boundary around normal behavior. **Clustering (DBSCAN, k-means)** flags points far from any cluster.

**Autoencoders** learn to reconstruct normal data. High reconstruction error indicates novelty:

$$\text{RE}(x) = \lVert x - \hat{x} \rVert_2^2$$

A critical caveat: "unusual" does not mean "fraudulent". Most anomalies are legitimate (year-end adjustments, one-off deals), so the output is a review queue, not a verdict.

#### Graph Analytics

Fraud is relational. Typical graph constructions connect vendors, employees, bank accounts, addresses, phones, and approvers. Useful signals:

- **Shared attributes:** a vendor and an employee sharing an address or bank account.
- **Connected components and community detection (Louvain, label propagation):** clusters of vendors with common controllers.
- **Centrality (degree, betweenness, PageRank):** hubs in laundering or kickback networks.
- **Graph neural networks (GNNs):** learn node representations by aggregating neighbors:

$$h_v^{(l+1)} = \sigma\left(W^{(l)} \cdot \text{AGG}\left(\{h_u^{(l)} : u \in \mathcal{N}(v)\}\right)\right)$$

GNNs are more complex to deploy and explain, so many programs start with graph features (component size, shared-attribute counts) fed into boosted trees.

#### NLP and LLMs

- **Classical NLP:** keyword and regex screens, TF-IDF, topic modeling (LDA), named-entity recognition, sentiment analysis, and the Loughran–McDonald finance-specific dictionaries for filings.
- **Embeddings:** convert text (invoice descriptions, emails) to vectors. Cosine similarity, $\cos(a,b)=\frac{a\cdot b}{\lVert a\rVert\lVert b\rVert}$, finds near-duplicates and semantic outliers.
- **LLMs:** summarize large email corpora, extract contract terms, classify documents, draft query logic, and explain anomalies in plain language. They should be used within a retrieval-augmented, citation-required workflow with human verification, since LLMs can hallucinate. Do not send privileged or personal data to external services without legal and privacy review.

#### Time-Series and Process Methods

- **Time-series anomaly detection:** STL decomposition, ARIMA residuals, Prophet-style models, or change-point detection for revenue, returns, and reserves.
- **Process mining:** reconstructs the actual workflow from event logs (for example, purchase-to-pay) and highlights deviations such as payment before goods receipt or approval after payment.

---

### Financial Statement Fraud Models

#### Beneish M-Score

The Beneish model (1999) is a classical probit-based screening model, not AI in the modern sense, but it is the standard baseline against which ML models are compared. The widely cited eight-variable form is:

$$M = -4.84 + 0.920\,\text{DSRI} + 0.528\,\text{GMI} + 0.404\,\text{AQI} + 0.892\,\text{SGI} + 0.115\,\text{DEPI} - 0.172\,\text{SGAI} + 4.679\,\text{TATA} - 0.327\,\text{LVGI}$$

| Index | Meaning |
| --- | --- |
| DSRI | Days sales in receivables index |
| GMI | Gross margin index |
| AQI | Asset quality index |
| SGI | Sales growth index |
| DEPI | Depreciation index |
| SGAI | Sales, general and administrative expense index |
| TATA | Total accruals to total assets |
| LVGI | Leverage index |

A score above roughly $-1.78$ is a commonly cited indicator of elevated manipulation likelihood. Cutoffs vary by study, sample, and the cost trade-off between false positives and false negatives.

#### Machine Learning Extensions

Modern approaches add raw financial statement items, ratio changes, text features from MD&A and footnotes, audit-fee and auditor-change variables, and governance data. Frequent challenges:

- **Labels derived from enforcement actions** (for example, SEC Accounting and Auditing Enforcement Releases) are incomplete and biased toward detected, prosecuted fraud.
- **Time-based validation is mandatory.** Training on future data leaks information.
- **Probabilities are low in absolute terms,** so models are used for ranking and screening.

---

### Worked Example: Benford Analysis

An examiner tests the first digits of 1,000 vendor invoice amounts.

| Digit | Observed count | Expected count | $(O-E)^2/E$ |
| --- | --- | --- | --- |
| 1 | 250 | 301.0 | 8.65 |
| 2 | 150 | 176.1 | 3.87 |
| 3 | 110 | 124.9 | 1.79 |
| 4 | 90 | 96.9 | 0.49 |
| 5 | 80 | 79.2 | 0.01 |
| 6 | 70 | 66.9 | 0.14 |
| 7 | 60 | 58.0 | 0.07 |
| 8 | 70 | 51.2 | 6.95 |
| 9 | 120 | 45.8 | 120.45 |

**Output**

- $\chi^2 \approx 142.4$ versus a critical value of 15.51 (8 degrees of freedom, $\alpha=0.05$), so conformity is rejected.
- MAD $\approx 0.022$, which is above the 0.015 nonconformity threshold.
- The excess at digit 9 (12.0% observed versus 4.6% expected) suggests amounts clustering just below round limits (for example, 9xx or 9,xxx). This is consistent with structuring under an approval threshold [Inference].

**Conclusion of the example:** The next step is to isolate invoices with leading digit 9, group by vendor and approver, compare amounts to approval limits, and examine supporting documentation. The test identifies where to look, and the investigation determines whether fraud occurred.

---

### Worked Example: Isolation Forest on Journal Entries

This example uses synthetic data. Results depend on the random seed and library versions.

```python
import numpy as np
import pandas as pd
from sklearn.ensemble import IsolationForest
from sklearn.preprocessing import StandardScaler

rng = np.random.default_rng(7)
n = 20_000

je = pd.DataFrame({
    "je_id": np.arange(1, n + 1),
    "user_id": rng.choice([f"U{i:02d}" for i in range(30)], size=n),
    "account": rng.choice(["4000", "5000", "6100", "6200", "1200", "2100"],
                          size=n, p=[.10, .25, .20, .20, .15, .10]),
    "amount": rng.lognormal(7.5, 1.0, size=n).round(2),
    "post_hour": rng.integers(8, 19, size=n),
    "is_weekend": rng.random(n) < 0.02,
    "days_after_close": rng.integers(-25, 1, size=n),
    "is_manual": rng.random(n) < 0.15,
})

# Inject 40 suspicious entries: large round revenue entries, manual, weekend, late night, post-close
idx = rng.choice(n, size=40, replace=False)
for col, val in {"account": "4000", "amount": 250000.0, "post_hour": 23,
                 "is_weekend": True, "days_after_close": 3, "is_manual": True}.items():
    je.loc[idx, col] = val

# Feature engineering
je["log_amount"] = np.log1p(je["amount"])
je["is_round"] = (je["amount"] % 1000 == 0).astype(int)
je["after_hours"] = ((je["post_hour"] < 7) | (je["post_hour"] > 19)).astype(int)
je["post_close"] = (je["days_after_close"] > 0).astype(int)

pair_share = (je.groupby(["user_id", "account"])["je_id"].transform("count")
              / je.groupby("user_id")["je_id"].transform("count"))
je["rarity"] = -np.log(pair_share)  # higher = user rarely posts to this account

features = ["log_amount", "is_round", "after_hours", "post_close",
            "rarity", "is_weekend", "is_manual", "post_hour"]
X = StandardScaler().fit_transform(je[features].astype(float))

iso = IsolationForest(n_estimators=300, max_samples=256,
                      contamination="auto", random_state=7).fit(X)

# score_samples: lower = more abnormal, so negate for a "higher = riskier" score
je["anomaly_score"] = -iso.score_samples(X)

review_queue = je.sort_values("anomaly_score", ascending=False).head(50)
print(review_queue[["je_id", "user_id", "account", "amount",
                    "post_hour", "days_after_close", "anomaly_score"]].head(10))
```

**Output**

The script prints a ranked table of the ten highest-scoring entries. The injected entries (large, round, manual, weekend, late-night, post-close postings to account 4000) should concentrate near the top of the ranking [Inference: exact ranks and scores vary by seed, library version, and feature scaling].

**Practical notes:**

- Prefer ranking by score over relying on `contamination` to set a hard cutoff, because true prevalence is unknown.
- Review the top-$k$ with explanations (which features drove the score) and combine with deterministic rules.
- Do not use random train-test splits to evaluate against future fraud; use time-aware validation.

---

### Worked Example: Supervised Model with Cost-Based Thresholding

```python
import numpy as np
from sklearn.datasets import make_classification
from sklearn.ensemble import HistGradientBoostingClassifier
from sklearn.metrics import average_precision_score
from sklearn.model_selection import train_test_split

# Synthetic data with ~0.5% fraud prevalence (stand-in for real labeled history)
X, y = make_classification(n_samples=200_000, n_features=25, n_informative=10,
                           n_redundant=5, weights=[0.995, 0.005],
                           class_sep=1.0, random_state=0)
X_tr, X_te, y_tr, y_te = train_test_split(X, y, test_size=0.3,
                                          stratify=y, random_state=0)
# In production, split by TIME (train on past, test on future), not randomly.

clf = HistGradientBoostingClassifier(max_depth=6, learning_rate=0.08,
                                     max_iter=300, random_state=0)
clf.fit(X_tr, y_tr)
p = clf.predict_proba(X_te)[:, 1]

print("PR-AUC (average precision):", round(average_precision_score(y_te, p), 3))
print("Base rate:", round(y_te.mean(), 4))

# Precision@k: yield of the top-k review queue
k = 500
top = np.argsort(-p)[:k]
print(f"Precision@{k}:", round(y_te[top].mean(), 3))

# Cost-based threshold: flag if p * L > C
L, C = 4000.0, 50.0          # average loss prevented per true fraud, cost per investigation
thr = C / L                  # 0.0125
alerts = p >= thr
tp = int((alerts & (y_te == 1)).sum())
fp = int((alerts & (y_te == 0)).sum())
fn = int((~alerts & (y_te == 1)).sum())
net_benefit = tp * L - (tp + fp) * C
print(dict(threshold=thr, tp=tp, fp=fp, fn=fn, net_benefit=net_benefit))
```

**Output**

The script prints PR-AUC, the base rate (about 0.005), precision at 500 alerts, and a dictionary of alert counts and net benefit. Values depend on the synthetic data and library version. PR-AUC should be compared with the base rate, not with 0.5, because it is the correct baseline for rare-event problems.

#### Deriving the Threshold

Assume investigating an alert costs $C$, and a confirmed fraud prevents loss $L$. For a case with calibrated fraud probability $p$, the expected benefit of investigating is $pL - C$. Investigate when:

$$p > \frac{C}{L}$$

With $C=\$50$ and $L=\$4{,}000$, the threshold is $0.0125$. This holds only if probabilities are calibrated and the simplifying assumption (investigation reliably detects and recovers loss) is reasonable. Real programs also model analyst capacity, because a fixed team can review only $k$ cases per period.

---

### Evaluation Metrics for Rare-Event Detection

| Metric | Formula | Notes |
| --- | --- | --- |
| Precision | $\frac{TP}{TP+FP}$ | Share of alerts that are real |
| Recall (detection rate) | $\frac{TP}{TP+FN}$ | Share of fraud found |
| $F_1$ | $\frac{2PR}{P+R}$ | Harmonic mean; ignores true negatives |
| False positive rate | $\frac{FP}{FP+TN}$ | Looks small even when precision is poor |
| PR-AUC | Area under precision-recall curve | Preferred over ROC-AUC under extreme imbalance |
| Precision@k / Lift@k | Precision in top $k$ divided by base rate | Matches fixed analyst capacity |
| Value detection rate | Fraud dollars caught divided by total fraud dollars | Dollar-weighted view |
| Alert-to-case conversion | Cases opened divided by alerts | Operational efficiency |

#### Worked Example: Why Accuracy Misleads

A population has 1,000,000 transactions with a 0.1% fraud rate (1,000 frauds). A model flags 5,000 transactions, of which 800 are real fraud.

|  | Count |
| --- | --- |
| True positives (TP) | 800 |
| False positives (FP) | 4,200 |
| False negatives (FN) | 200 |
| True negatives (TN) | 994,800 |

- Precision $= 800/5000 = 0.16$. Recall $= 800/1000 = 0.80$.
- $F_1 = \frac{2(0.16)(0.80)}{0.96} \approx 0.267$.
- Lift $= 0.16/0.001 = 160\times$ over random review.
- Accuracy $= (800+994{,}800)/1{,}000{,}000 = 99.56\%$. A "model" that flags nothing scores 99.9% accuracy, so accuracy is uninformative here.
- Economics: investigation cost $5{,}000 \times \$50 = \$250{,}000$. Loss prevented $800 \times \$4{,}000 = \$3{,}200{,}000$. Net benefit $= \$2{,}950{,}000$. Residual loss from missed fraud $= 200 \times \$4{,}000 = \$800{,}000$.

#### Validation Pitfalls Specific to Fraud

- **Temporal leakage:** random splits let the model see the future. Use rolling-origin or forward-chaining validation.
- **Label delay:** fraud is often discovered months or years later, so recent "clean" records may be unlabeled fraud.
- **Selection bias:** only investigated cases receive labels, so the training set reflects past detection methods, not the full fraud population. Positive-unlabeled (PU) learning and randomized audit samples can help.
- **Label noise:** treat "not confirmed" as "unknown" where possible.
- **Feature leakage:** fields populated after a case is opened (for example, investigator notes, freeze flags) must be excluded.

---

### Worked Example: Autoencoder Reconstruction Error

```python
import numpy as np
import torch
import torch.nn as nn

class AE(nn.Module):
    def __init__(self, d, h=16, z=4):
        super().__init__()
        self.enc = nn.Sequential(nn.Linear(d, h), nn.ReLU(), nn.Linear(h, z))
        self.dec = nn.Sequential(nn.Linear(z, h), nn.ReLU(), nn.Linear(h, d))
    def forward(self, x):
        return self.dec(self.enc(x))

# X: standardized feature matrix (numpy), e.g., from the journal entry example
Xt = torch.tensor(X, dtype=torch.float32)
model = AE(d=Xt.shape[1])
opt = torch.optim.Adam(model.parameters(), lr=1e-3)
loss_fn = nn.MSELoss()

for epoch in range(30):
    perm = torch.randperm(Xt.shape[0])
    for i in range(0, Xt.shape[0], 256):
        batch = Xt[perm[i:i + 256]]
        opt.zero_grad()
        loss = loss_fn(model(batch), batch)
        loss.backward()
        opt.step()

model.eval()
with torch.no_grad():
    recon_error = ((model(Xt) - Xt) ** 2).mean(dim=1).numpy()

# Rank by reconstruction error; investigate the highest
suspects = np.argsort(-recon_error)[:50]
```

**Notes:**

- Train on data believed mostly normal. If fraud contaminates the training set, the network may learn to reconstruct it.
- Standardize features, and consider robust scaling for heavy-tailed amounts.
- Autoencoder errors are harder to explain than tree-based reason codes. Per-feature reconstruction error can serve as a rough attribution.

---

### Worked Example: Graph Link Analysis

```python
import networkx as nx

# Edges link entities to shared attributes (bank account, address, phone)
edges = [
    ("EMP_104", "ACCT_88"), ("VEND_907", "ACCT_88"), ("VEND_912", "ACCT_88"),
    ("EMP_104", "ADDR_5"),  ("VEND_907", "ADDR_5"),
    ("VEND_300", "ACCT_21"), ("VEND_301", "ACCT_22"),
]
G = nx.Graph(edges)

for comp in nx.connected_components(G):
    emps  = {n for n in comp if n.startswith("EMP_")}
    vends = {n for n in comp if n.startswith("VEND_")}
    if emps and vends:
        print("Employee-vendor link:", sorted(comp))
    elif len(vends) > 1:
        print("Multiple vendors sharing attributes:", sorted(comp))
```

**Output**

```plaintext
Employee-vendor link: ['ACCT_88', 'ADDR_5', 'EMP_104', 'VEND_907', 'VEND_912']
```

The component connecting one employee to two vendors through a shared bank account and address is a conflict-of-interest or fictitious-vendor lead. Element order in printed lists is sorted for display. In production, add edge weights, time windows (account change dates), and approval relationships.

---

### Explainability

Investigators, auditors, regulators, and courts need to know why an item was flagged.

- **Intrinsic interpretability:** logistic regression, shallow trees, and rule lists.
- **Post-hoc attribution:** SHAP decomposes a prediction additively:

$$f(x) = \phi_0 + \sum_{i=1}^{M} \phi_i$$

where $\phi_0$ is the baseline expectation and $\phi_i$ is the contribution of feature $i$. Permutation importance and partial dependence plots help at the global level.

- **Reason codes:** translate attributions into investigator language, for example "posted after hours by a user who rarely posts to this account; amount just below approval limit."
- **Caveats:** attribution methods describe model behavior, not causation, and can be unstable with correlated features [Inference: stability depends on model and data].

---

### Generative AI: Tool and Threat

#### As a Defensive Tool

- Summarizing and clustering large email or document sets for review prioritization.
- Extracting terms from contracts and comparing them to booked revenue or side-letter risk.
- Generating draft SQL or Python for analytic tests, which humans must review and validate.
- Producing narrative explanations of alerts from structured evidence.
- **Guardrails:** retrieval-grounded prompts, required source citations, structured output schemas, human verification, logging of prompts and outputs, and data-residency and privilege controls.

An example of a structured extraction prompt pattern:

```plaintext
Task: Extract fields from the contract text provided in <document>.
Rules: Use only the provided text. If a field is not present, return null.
Return JSON with keys: counterparty, effective_date, payment_terms,
rebate_clauses[], termination_rights[], side_agreement_references[],
and for each value include "quote" (exact supporting text) and "page".
```

#### As a Threat

- **Deepfake audio and video** used for executive-impersonation payment fraud.
- **Synthetic identities** and AI-generated documents (invoices, bank statements, IDs).
- **Automated phishing and business email compromise** at scale with fluent, personalized text.
- **Adversarial manipulation** of detection systems (evasion by structuring transactions to resemble normal behavior; data poisoning of feedback labels).

Countermeasures include out-of-band verification for high-value changes, liveness and provenance checks, document forensics (metadata, font and compression analysis), and layered controls that do not rely on a single detector.

---

### Model Monitoring, Drift, and Adversarial Resilience

Fraudsters adapt, and business patterns change, so models degrade.

- **Data drift:** monitor the Population Stability Index for each feature and for the score distribution:

$$\text{PSI} = \sum_{i=1}^{B}(a_i - e_i)\ln\left(\frac{a_i}{e_i}\right)$$

where $a_i$ and $e_i$ are the actual and expected shares in bin $i$. Common rules of thumb (originating in credit scoring): below 0.1 stable, 0.1–0.25 moderate shift, above 0.25 significant shift.

- **Performance drift:** track precision@k, conversion rate, and recall on audited samples.
- **Retraining cadence:** scheduled plus drift-triggered, with champion-challenger comparison.
- **Adversarial robustness:** rotate features, keep some detection logic undisclosed, use randomized audit sampling, and protect labels against poisoning.
- **Operational resilience:** versioned models, rollback plans, and fallback to rules if the pipeline fails.

---

### Governance, Regulation, and Ethics

#### Frameworks and Standards

Applicability depends on jurisdiction, sector, and engagement type, and requirements change over time.

| Area | Reference |
| --- | --- |
| Audit fraud-risk standards | ISA 240, PCAOB AS 2401, AICPA AU-C 240 |
| Internal control | COSO Internal Control framework; SOX Sections 302 and 404 (US issuers) |
| Model risk | SR 11-7 supervisory guidance (US banking); similar expectations elsewhere |
| AI risk management | NIST AI Risk Management Framework; ISO/IEC 42001 |
| AI regulation | EU AI Act (risk-based). Its high-risk creditworthiness category carves out AI systems used to detect financial fraud, but other obligations may still apply |
| Data protection | GDPR (including Article 22 on solely automated decisions), local laws such as the Philippines Data Privacy Act of 2012 (Republic Act 10173) |

#### Ethical and Legal Risks

- **Bias and disparate impact:** models using proxies for protected characteristics can unfairly target groups. Test for subgroup error rates.
- **Employee rights and due process:** a high score is a lead, not evidence of misconduct. Acting on a score alone risks wrongful accusation and defamation or employment-law exposure.
- **Privacy and proportionality:** limit data to what is necessary, and follow lawful-basis, notice, and cross-border transfer rules.
- **Privilege:** structure engagements through counsel where appropriate so analytic work product is protected, and document who directed the work.
- **Documentation:** record the data scope, feature definitions, model versions, parameters, thresholds, validation results, and known limitations.

---

### Evidentiary Considerations

If AI output supports litigation, regulatory action, or an audit conclusion, the method must be defensible.

- **Admissibility:** in U.S. federal courts, expert methods are evaluated under Federal Rule of Evidence 702 and the *Daubert* factors (testability, peer review, known error rate, standards, general acceptance). Proposals addressing machine-generated evidence have been under consideration by rules committees [Unverified: current status; confirm before relying on it].
- **Reproducibility:** fix random seeds, snapshot input data with hashes, record software and library versions, and archive code.
- **Chain of custody:** preserve original extracts and document every transformation.
- **Separate detection from proof:** the model identifies candidates, and the evidence is the underlying source documents, transactions, and witness testimony.
- **Expert explainability:** the testifying expert must explain the method in plain terms and acknowledge error rates and limitations.

---

### Practice Management

#### Implementation Roadmap

1. **Define objectives and scope:** target schemes, populations, and success metrics (detection rate, value recovered, analyst hours saved).
2. **Assess data readiness:** availability, quality, retention, access rights, and legal constraints.
3. **Establish a baseline:** rules and statistical tests (including Benford and duplicate testing) before ML.
4. **Prototype and validate:** time-based validation, precision@k, and backtests against known cases.
5. **Pilot in shadow mode:** run alongside existing processes, and compare alerts with traditional findings.
6. **Operationalize:** case management, SLAs, investigator training, reason-code workflows.
7. **Monitor and improve:** drift metrics, feedback labels, periodic independent validation.

#### Team and Roles

- Forensic accountants and Certified Fraud Examiners (domain expertise and investigation)
- Data engineers (pipelines, lineage) and data scientists (modeling, validation)
- Legal counsel and privacy officers
- Model risk or independent validation reviewers
- IT security and e-discovery specialists

#### Build vs. Buy

| Factor | Build | Buy / Vendor platform |
| --- | --- | --- |
| Customization to firm or client schemes | High | Limited to configuration |
| Time to deploy | Longer | Shorter |
| Transparency and defensibility | Full control | Depends on vendor disclosure |
| Maintenance burden | Internal | Vendor-managed |
| Data residency and privilege control | Easier | Requires due diligence |

For engagements, many practices use a hybrid approach: commercial analytic and e-discovery tools for standard tests, with custom Python or R for bespoke analysis. Whatever the stack, the examiner remains responsible for verifying outputs.

#### Key Performance Indicators

- Alert precision and alert-to-case conversion rate
- Detection rate and value detection rate
- Mean time to detect and mean time to resolve
- Analyst hours per confirmed case
- Dollar loss prevented or recovered versus program cost
- False-positive burden on the business

---

### Common Pitfalls and Best Practices

**Pitfalls**

- Treating an anomaly score as proof of fraud.
- Evaluating with accuracy or ROC-AUC alone on highly imbalanced data.
- Random train-test splits that leak future information.
- Ignoring label delay and selection bias in historical cases.
- Applying cost-based thresholds to uncalibrated probabilities.
- Over-automation that removes professional skepticism.
- Failing to document methods and preserve data, which weakens evidentiary value.
- Letting models go stale while fraud patterns evolve.

**Best Practices**

- Layer rules, statistics, and ML rather than relying on one method.
- Start with transparent models and add complexity only when it adds measurable value.
- Calibrate probabilities and set thresholds from costs and analyst capacity.
- Provide reason codes and keep humans in the decision loop.
- Run randomized audit samples to measure undetected fraud and avoid feedback bias.
- Version everything (data, code, models, thresholds) and keep an audit trail.
- Test for bias and review privacy and legal exposure before deployment.

---

### Conclusion

AI strengthens fraud detection by scaling analysis across entire populations, uncovering hidden relationships, and processing unstructured evidence. Its value depends on sound data, appropriate techniques for rare and adversarial events, rigorous evaluation (precision@k, calibration, time-aware validation), and disciplined governance. In forensic practice, AI outputs generate leads that qualified professionals must corroborate with source evidence. Examiners who combine analytic capability with professional skepticism, documentation discipline, and legal awareness deliver the most reliable and defensible results.

---

### Related Topics

**Related Topics**

- Digital forensics and e-discovery workflows
- Continuous controls monitoring and continuous auditing
- Process mining for purchase-to-pay and order-to-cash fraud
- Graph neural networks for financial crime detection
- Anti-money laundering (AML) transaction monitoring and KYC analytics
- Explainable AI (SHAP, LIME) for forensic reporting
- Model risk management and independent model validation
- Deepfake and synthetic identity fraud countermeasures
- Privacy-enhancing technologies (federated learning, differential privacy) for cross-institution fraud analytics
- Expert witness testimony and admissibility of algorithmic evidence
- Financial statement fraud prediction models (Beneish, Dechow F-score, ML ensembles)
- Fraud risk assessment under ISA 240 and PCAOB AS 2401