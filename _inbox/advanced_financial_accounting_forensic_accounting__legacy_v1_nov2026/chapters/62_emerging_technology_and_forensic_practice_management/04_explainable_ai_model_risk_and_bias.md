## Explainable AI, Model Risk, and Bias


### Overview

Explainable AI (XAI), model risk management, and bias control are the three disciplines that make machine-learning outputs usable in high-stakes forensic and fraud-investigation work. A fraud model's output can trigger an internal investigation, an employment action, a regulatory filing, or testimony. A score that cannot be explained, validated, or checked for unfair treatment is a liability even if its headline accuracy is high.

- **Explainability** is the ability to describe why a model produced an output in terms a human audience can evaluate. Interpretability is the narrower property of a model whose internal mechanics are directly understandable (for example, a scorecard or small decision list).
- **Model risk** is the potential for adverse consequences from decisions based on incorrect or misused model outputs. It arises from errors in data, design, implementation, or use.
- **Bias** is systematic, unjustified error or differential treatment across groups, data segments, or contexts. It can arise from data, labels, features, objectives, deployment practices, or human reliance on the model.

**Key Points**

- Explanations are evidence about model behavior, not evidence about fraud. A feature that pushed a score up is not proof of wrongdoing.
- Post-hoc explanation methods (SHAP, LIME, and others) approximate model behavior and can be unstable, misleading with correlated features, or deliberately manipulated. Test them rather than trusting them.
- Model risk is managed through inventory, risk-based tiering, independent validation, ongoing monitoring, change control, and clear accountability.
- Fairness has several mathematically incompatible definitions. When base rates differ across groups, they cannot all be satisfied at once, so the choice of metric is a documented policy and legal decision.
- In forensic accounting, a false positive can mean a wrongful accusation, and a false negative can mean undetected loss. Both costs belong in model design, thresholds, and reporting.
- Regulatory expectations are changing quickly. Statements about rule status here are time-sensitive, and applicability depends on sector and jurisdiction.

---

### Why This Matters in Forensic and Fraud Work

| Stakeholder | What they need | What fails without it |
| --- | --- | --- |
| Investigator | Reasons to prioritize or deprioritize a lead | Wasted effort, confirmation bias, missed schemes |
| Audit or forensic engagement lead | Defensible basis for scoping and conclusions | Unsupported conclusions and weak work papers |
| Counsel and courts | Reliable, testable method with known error rates | Exclusion of expert evidence, privilege and discovery disputes |
| Regulators and supervisors | Governance, validation, and fairness evidence | Findings, penalties, restrictions on model use |
| Employees or customers affected | Fair treatment and, in some regimes, meaningful information about the logic | Discrimination claims, privacy complaints, reputational harm |
| Management and board | Clear accountability and residual risk | Surprise losses, uncontrolled automation |

Fraud analytics has features that raise the stakes beyond typical commercial ML:

- **Severe class imbalance.** Fraud may be well under 1% of the population, so small false-positive rates generate large absolute numbers of wrongly flagged people.
- **Adversarial settings.** Fraudsters adapt, and full transparency about detection logic can help evasion.
- **Delayed and biased labels.** Confirmed fraud labels reflect past detection methods, so models can learn to find what was already looked for.
- **Consequential action on individuals.** Scores can influence investigations of named employees, vendors, or customers.

---

### Explainability Foundations

#### Key Distinctions

| Dimension | Options | Notes |
| --- | --- | --- |
| Scope | Global (overall behavior) vs. local (one prediction) | Investigators mostly need local explanations. Validators and regulators need global ones |
| Mechanism | Intrinsic (interpretable by design) vs. post-hoc (applied after training) | Post-hoc methods approximate, intrinsic models are the model |
| Model dependence | Model-specific (for example, TreeSHAP) vs. model-agnostic (for example, LIME, permutation importance) | Agnostic tools are flexible but often slower and less exact |
| Output | Feature attributions, rules, examples, counterfactuals, natural-language rationales | Different audiences prefer different forms |

#### Properties of a Good Explanation

- **Faithfulness (fidelity):** reflects what the model actually does.
- **Stability:** similar inputs yield similar explanations.
- **Comprehensibility:** the audience can understand it without hidden jargon.
- **Sparsity:** highlights the few factors that matter, not dozens.
- **Actionability:** points to what an investigator can verify or test.
- **Non-misleading:** does not imply causation, intent, or guilt.

#### The Accuracy-Interpretability Question

It is commonly assumed that complex models are always more accurate than simple ones. On structured, tabular data with meaningful features, interpretable models such as generalized additive models, scorecards, and shallow trees often perform comparably to complex ensembles [Inference: the gap depends on data and feature quality]. A well-known argument (Rudin, 2019) holds that for high-stakes decisions one should prefer inherently interpretable models over explaining black boxes after the fact. A practical policy is to start with an interpretable baseline and adopt a more complex model only when it delivers a material, validated improvement that justifies the added explanation burden.

---

### Explainability Techniques

#### Technique Catalog

| Technique | Scope | What it tells you | Main cautions |
| --- | --- | --- | --- |
| Logistic regression / scorecards | Global and local | Direct additive effect of each feature | Requires careful feature engineering and monotonic logic |
| Explainable Boosting Machine (a generalized additive model with pairwise interactions) | Global and local | Shape functions per feature | Fewer interactions than a deep ensemble |
| Monotonic constraints (in boosted trees) | Design-time | Enforces business logic (for example, higher amounts never reduce risk) | May cost some accuracy |
| Impurity-based importance (trees) | Global | Which features split most often | Biased toward high-cardinality or continuous features |
| Permutation importance | Global | Score drop when a feature is shuffled | Misleading with correlated features. Needs held-out data |
| Partial dependence / ICE / ALE plots | Global (ICE shows individual curves) | Average (or individual) effect of a feature | PDP assumes feature independence. ALE handles correlation better |
| LIME | Local | A local linear surrogate model | Sensitive to sampling and kernel choices, unstable |
| SHAP (Shapley values) | Local, aggregated to global | Additive contribution of each feature | Baseline and correlation choices matter. Not causal |
| Counterfactual explanations | Local | Smallest change that would alter the output | May be infeasible or reveal evasion paths |
| Anchors / rule extraction | Local or global | If-then conditions that hold for predictions | Coverage and precision trade-offs |
| Prototypes and nearest examples | Local | Similar historic cases | Depends on the similarity metric and data access |
| Saliency maps (images) | Local | Regions influencing a vision model | Often unreliable without sanity checks |
| LLM-generated rationales | Local | Natural-language narrative | May not reflect the true computation, so require source grounding |

#### Shapley Values and SHAP

Shapley values come from cooperative game theory. They assign each feature its average marginal contribution across all orderings in which features can be added. For feature $i$, a set of features $N$, and a value function $v$ giving the model's expected output when only a subset $S$ is known:

$$\phi_i = \sum_{S \subseteq N \setminus \{i\}} \frac{|S|!\,(|N|-|S|-1)!}{|N|!}\left[v(S \cup \{i\}) - v(S)\right]$$

The attributions satisfy efficiency (they sum to the difference between the prediction and the baseline):

$$\sum_{i=1}^{|N|} \phi_i = v(N) - v(\emptyset)$$

SHAP applies this idea to model predictions. TreeSHAP computes exact values efficiently for tree ensembles. For boosted-tree classifiers, values are commonly expressed on the log-odds scale rather than the probability scale [Inference: depends on the library and model type, so confirm in your version].

**Example: exact Shapley computation by hand**

Three features explain a flagged journal entry: A (amount just below approval limit), B (posted after hours), C (rare debit-credit account pair). The baseline fraud-risk output is $v(\emptyset)=0.02$. The expected model output given only the listed features is:

| Coalition $S$ | $v(S)$ |
| --- | --- |
| none | 0.02 |
| {A} | 0.08 |
| {B} | 0.04 |
| {C} | 0.05 |
| {A, B} | 0.20 |
| {A, C} | 0.14 |
| {B, C} | 0.09 |
| {A, B, C} | 0.40 |

For three features, the weights are $\frac{1}{3}$ for coalitions of size 0, $\frac{1}{6}$ for size 1, and $\frac{1}{3}$ for size 2.

$$\phi_A = \tfrac13(0.08-0.02) + \tfrac16(0.20-0.04) + \tfrac16(0.14-0.05) + \tfrac13(0.40-0.09) = 0.165$$



$$\phi_B = \tfrac13(0.04-0.02) + \tfrac16(0.20-0.08) + \tfrac16(0.09-0.05) + \tfrac13(0.40-0.14) = 0.120$$



$$\phi_C = \tfrac13(0.05-0.02) + \tfrac16(0.14-0.08) + \tfrac16(0.09-0.04) + \tfrac13(0.40-0.20) = 0.095$$

**Output**

| Feature | Shapley contribution | Share of total uplift |
| --- | --- | --- |
| A: amount near approval limit | +0.165 | 43.4% |
| B: after-hours posting | +0.120 | 31.6% |
| C: rare account pair | +0.095 | 25.0% |
| Total | +0.380 | 100% |

Check: $0.165+0.120+0.095=0.380 = 0.40-0.02$, so efficiency holds. Notice that A's solo effect (0.06) understates its contribution, because it interacts strongly with B and C. The explanation is "this entry scores 0.38 above baseline, mostly because of the near-limit amount, then timing, then the account pair." It is not "this entry is fraudulent."

#### LIME

LIME fits a simple interpretable model $g$ (typically sparse linear) to the black-box model $f$ in a neighborhood around the instance $x$, with proximity weighting $\pi_x$ and a complexity penalty $\Omega$:

$$\xi(x) = \underset{g \in G}{\arg\min}\; \mathcal{L}(f, g, \pi_x) + \Omega(g), \qquad \mathcal{L}(f,g,\pi_x)=\sum_{z,z'} \pi_x(z)\,\big(f(z)-g(z')\big)^2$$

Repeated runs can give different explanations because the neighborhood is sampled randomly, so fix the seed, average over runs, and compare stability.

#### Counterfactual Explanations

A counterfactual is the smallest change to an input that flips the model's output:

$$x' = \underset{x'}{\arg\min}\; d(x, x') \quad \text{subject to} \quad f(x') = y'$$

For customer-facing credit decisions, counterfactuals can give people a path to a different outcome. In fraud detection they can leak detection logic, so restrict them to internal validation and testing.

#### Permutation Importance

For metric $s$ (for example, average precision), model $f$, data $(X,y)$, and $K$ shuffles of feature $j$ producing $\tilde{X}_j^{(k)}$:

$$PI_j = s(f, X, y) - \frac{1}{K}\sum_{k=1}^{K} s\big(f, \tilde{X}_j^{(k)}, y\big)$$

Evaluate on held-out data. With correlated features, shuffling one creates unrealistic rows, so importance can be spread or distorted.

---

### Worked Example: Global Importance and Reason Codes

This example uses synthetic data. Results depend on the seed, library versions, and data. It requires `scikit-learn` and `shap`.

```python
import numpy as np
import pandas as pd
import shap
from sklearn.ensemble import GradientBoostingClassifier
from sklearn.inspection import permutation_importance
from sklearn.model_selection import train_test_split

rng = np.random.default_rng(11)
n = 30_000
X = pd.DataFrame({
    "near_limit":        (rng.random(n) < 0.03).astype(int),   # amount within 5% of approval limit
    "after_hours":       (rng.random(n) < 0.05).astype(int),
    "rare_account_pair": (rng.random(n) < 0.04).astype(int),
    "manual_entry":      (rng.random(n) < 0.15).astype(int),
    "post_close":        (rng.random(n) < 0.06).astype(int),
})
logit = (-5.5 + 3.5*X.near_limit + 1.5*X.after_hours
         + 1.8*X.rare_account_pair + 0.8*X.manual_entry + 0.4*X.post_close)
y = (rng.random(n) < 1 / (1 + np.exp(-logit))).astype(int)

X_tr, X_te, y_tr, y_te = train_test_split(X, y, test_size=0.3,
                                          stratify=y, random_state=0)
model = GradientBoostingClassifier(n_estimators=150, max_depth=3,
                                   random_state=0).fit(X_tr, y_tr)

# Global view 1: permutation importance on held-out data
pi = permutation_importance(model, X_te, y_te, scoring="average_precision",
                            n_repeats=10, random_state=0)
print(pd.Series(pi.importances_mean, index=X.columns)
        .sort_values(ascending=False).round(4))

# Global view 2 and local view: TreeSHAP (log-odds scale for this model type)
explainer = shap.TreeExplainer(model)
sv = explainer.shap_values(X_te)
print("mean |SHAP|:\n", pd.Series(np.abs(sv).mean(axis=0), index=X.columns)
                          .sort_values(ascending=False).round(3))

# Local reason codes for the highest-scoring entry
REASONS = {
    "near_limit": "Amount is just below an approval limit",
    "after_hours": "Posted outside normal working hours",
    "rare_account_pair": "Unusual debit-credit account combination",
    "manual_entry": "Manually keyed rather than system-generated",
    "post_close": "Posted after the period close",
}
scores = model.predict_proba(X_te)[:, 1]
i = int(np.argmax(scores))
contrib = pd.Series(sv[i], index=X.columns)
top = contrib[contrib > 0].sort_values(ascending=False).head(3)
print(f"\nEntry index {i}: risk score {scores[i]:.3f}")
for f, v in top.items():
    print(f"  - {REASONS[f]} (log-odds contribution {v:+.2f})")
```

**Output**

The output below is illustrative only. Exact numbers vary by environment.

```plaintext
near_limit           0.0412
rare_account_pair    0.0207
after_hours          0.0165
manual_entry         0.0049
post_close           0.0012

mean |SHAP|:
 near_limit           0.162
 rare_account_pair    0.095
 after_hours          0.081
 manual_entry         0.036
 post_close           0.011

Entry index 8412: risk score 0.412
  - Amount is just below an approval limit (log-odds contribution +2.71)
  - Unusual debit-credit account combination (log-odds contribution +1.54)
  - Posted outside normal working hours (log-odds contribution +1.22)
```

Because this synthetic data was generated from a known mechanism, an analyst can check that the importance ranking matches the true data-generating process. This kind of ground-truth sanity check is a recommended validation step for explanation methods. On real data no such ground truth exists, so explanation methods should be evaluated with stability and faithfulness tests (see below).

---

### Evaluating Explanations

Explanations should be tested, not assumed to be correct.

| Test | Method | What a failure indicates |
| --- | --- | --- |
| Deletion / insertion faithfulness | Replace the top-$k$ attributed features with baseline values and measure the drop in model output. A steeper drop means the attributions better reflect model behavior | Attributions do not track model reliance |
| Stability | Add small noise or compare near-duplicate inputs. Measure rank correlation of attributions | Explanations that change under trivial perturbation are unreliable for individual cases |
| Seed and sampling variance | Re-run LIME or sampling-based SHAP with different seeds | Unstable reasons given to investigators |
| Correlated-feature check | Group correlated features and compare grouped vs. individual attributions | Credit is split arbitrarily among redundant features |
| Sanity checks (randomization tests) | Randomize model weights or labels and confirm explanations change | The explanation method is insensitive to the model (more relevant for image saliency) |
| Human-grounded evaluation | Have investigators use explanations on tasks and measure accuracy and time | Explanations that look plausible but do not improve decisions |

Known pitfalls:

- Explanation methods can be manipulated. Research (for example, Slack et al., 2020, "Fooling LIME and SHAP") showed a model can be built to behave innocuously on the perturbed samples used by the explainer while behaving differently on real data. Do not rely on a single method, particularly with vendor models.
- Attributions describe the model, not the world. A high attribution on "after-hours posting" says the model uses that feature. It does not say after-hours posting causes fraud.
- Natural-language rationales from large language models can sound coherent without reflecting how the output was produced [Inference: research shows self-explanations can be unfaithful, though behavior varies by model]. Require citations to source text and verify them.
- Persuasive explanations can increase automation bias, where reviewers accept a score because the explanation looks sensible.

#### Explanations for Different Audiences

| Audience | Preferred form | Caution |
| --- | --- | --- |
| Investigator | Top 3–5 reason codes, similar historic cases, links to source records | Do not present reason codes as findings |
| Validator | Global importance, partial dependence, interaction analysis, stability tests | Verify against holdout and ablation |
| Regulator or auditor | Documentation of data, design, thresholds, validation, limitations | Must be reproducible |
| Court | Method description, error rates, alternatives considered, source evidence | Opinion rests on the underlying documents, not the score |
| Affected individual | Plain-language, accurate statement of the principal factors where law or policy requires | Avoid disclosing detection logic that enables evasion. Respect confidentiality duties around suspicious-activity reporting |

---

### Model Risk

#### Definition and Sources

Model risk is the possibility of adverse consequences from decisions based on incorrect or misused model outputs. A model, for governance purposes, is generally a quantitative method that transforms inputs into estimates used for decisions. Many organizations now apply the same discipline to machine-learning classifiers, scoring engines, and, with adaptation, generative-AI systems.

| Source | Examples in fraud analytics |
| --- | --- |
| Data | Incomplete extracts, mislabeled outcomes, selection bias in investigated cases, data leakage, population shift |
| Design and implementation | Wrong objective (accuracy instead of cost-weighted performance), feature leakage, coding errors, weak validation split (random instead of time-based) |
| Use | Applying a model beyond its intended population, ignoring documented limitations, treating scores as proof, overriding without records |
| Third-party and foundation-model dependence | Vendor updates changing behavior, opaque training data, undisclosed retraining |
| Drift and adversarial adaptation | Fraud patterns change, and fraudsters probe and evade |
| Operational | Pipeline failures, stale features, unlogged overrides |

A simple cost framing makes model risk explicit. With false-positive and false-negative costs $c_{FP}$ and $c_{FN}$:

$$E[L] = c_{FP}\cdot FP + c_{FN}\cdot FN$$

In forensic settings $c_{FP}$ includes investigator time, business disruption, and the harm and legal exposure of wrongly scrutinizing a person. Setting it to zero understates risk.

#### Regulatory and Standards Landscape

Applicability depends on sector and jurisdiction. Banks follow supervisory model risk guidance. Forensic firms, internal audit functions, and corporate compliance teams generally use these frameworks as benchmarks of good practice.

**Recent change in U.S. bank model risk guidance.** On April 17, 2026, the Federal Reserve, OCC, and FDIC issued revised model risk management guidance that supersedes the long-standing 2011 supervisory guidance known as SR 11-7. The revised guidance replaces the earlier framework and shifts toward a principles-based approach that lets institutions tailor governance to their size, complexity, and model risk. It is published as Federal Reserve SR 26-2, OCC Bulletin 2026-13, and FDIC FIL-15-2026. It also rescinds the 2021 interagency statement on model risk for BSA/AML systems, an older OCC credit-scoring examination bulletin, and the Comptroller's Handbook model risk booklet. The guidance frames model risk as a function of a model's inherent risk (complexity and assumptions) and its materiality (exposure and purpose). Commentators differ on how far the new guidance reaches artificial intelligence; some note that it leaves many questions about AI, especially agentic AI, for banks to work out themselves. [Unverified: confirm the guidance's exact scope for machine-learning and generative-AI systems, transition timing, and agency-specific implementation before relying on this summary.] Materials, policies, and validation templates written against SR 11-7 should be reviewed against the current text. [Banking Regulators Replace Comprehensive Model Risk Management Guidance with Risk-Based Approach +5](https://www.jdsupra.com/legalnews/banking-regulators-replace-5649360/)

| Framework | Relevance |
| --- | --- |
| SR 26-2 / OCC 2026-13 / FDIC FIL-15-2026 (U.S. banking) | Current interagency model risk management guidance (see above) |
| PRA SS1/23 (UK banking) | Model risk management principles for banks [Unverified: confirm scope and applicability dates] |
| NIST AI Risk Management Framework and the Generative AI Profile (NIST AI 600-1) | Voluntary framework: Govern, Map, Measure, Manage functions |
| ISO/IEC 42001 (AI management systems), ISO/IEC 23894 (AI risk management) | Certifiable management system and risk guidance |
| EU AI Act | Risk-tiered regulation. Credit-scoring systems are listed as high-risk, but systems used to detect financial fraud are carved out of that specific category. Other obligations (transparency, general-purpose AI) can still apply |
| COSO ERM and internal-control frameworks | Link model controls to enterprise risk and SOX-type control environments |

**EU AI Act timing.** The Digital Omnibus on AI changed the compliance calendar. On June 29, 2026, the Council of the EU gave final approval to the Omnibus, deferring standalone high-risk AI obligations by 16 months and obligations for AI embedded in regulated products by 12 months. The new dates are December 2, 2027 for standalone Annex III systems and August 2, 2028 for product-embedded systems. Article 50 transparency obligations were reported to stay on the original August 2, 2026 timeline. Prohibited practices and general-purpose AI model obligations were left unchanged. [Unverified: confirm publication in the Official Journal and any specific provisions, including a reported delay for one provider-level transparency requirement, against the final legal text.] [eu ai act digital omnibus the new high risk ai deadlines after council approval +2](https://secureprivacy.ai/blog/eu-ai-act-digital-omnibus-the-new-high-risk-ai-deadlines-after-council-approval)

#### Model Governance Lifecycle

```mermaid
flowchart TD
    A[Use case proposal and risk tiering] --> B[Data assessment and lineage review]
    B --> C[Development with documented design choices]
    C --> D[Explainability and fairness testing]
    D --> E[Independent validation and effective challenge]
    E --> F{Approved for use?}
    F -- No --> C
    F -- Yes with conditions --> G[Controlled deployment with human review]
    G --> H[Ongoing monitoring of drift, performance, fairness, overrides]
    H --> I{Trigger threshold breached?}
    I -- Yes --> J[Investigate, remediate, revalidate]
    J --> E
    I -- No --> H
    H --> K[Periodic review and retirement decision]
```

#### Risk Tiering

Tier models so scrutiny matches consequence. A simple scoring approach multiplies inherent risk and materiality, each rated 1 to 5:

$$\text{Risk score} = \text{Inherent risk} \times \text{Materiality}$$

| Factor | Higher score when |
| --- | --- |
| Inherent risk | Model is complex, opaque, uses unstructured data or third-party components, has limited validation data, or operates in an adversarial setting |
| Materiality | Output drives individual-level consequences, large dollar exposure, regulatory reporting, or expert opinion |

| Tier | Example score range | Validation and monitoring depth |
| --- | --- | --- |
| High | 15–25 | Full independent validation, formal approval, frequent monitoring, annual review |
| Medium | 8–14 | Focused validation, periodic monitoring, review every 1–2 years |
| Low | 1–7 | Light-touch review, owner attestations, trigger-based review |

[Inference: the score bands are illustrative. Calibrate them to your organization's risk appetite.]

#### Validation Components

| Component | Activities |
| --- | --- |
| Conceptual soundness | Review objective, assumptions, feature rationale, model choice, and limitations. Compare with a simple benchmark or challenger model |
| Data validation | Test completeness, lineage, leakage, label quality, representativeness, and time-based splits |
| Implementation verification | Independent code review or reperformance of key calculations. Confirm production matches the validated version |
| Outcomes analysis and backtesting | Time-aware testing, precision at fixed alert volume, lift, calibration, cost-weighted performance |
| Sensitivity and stress testing | Perturb inputs, simulate missing data, test extreme values, simulate adversarial evasion |
| Explainability review | Test faithfulness, stability, and whether reason codes are accurate |
| Fairness review | Slice analysis and fairness metrics (next section) |
| Documentation review | Verify completeness, reproducibility, and known limitations |

**Calibration.** If a model reports probabilities, check that they mean what they say. The Brier score and expected calibration error (ECE) are common measures:

$$\text{Brier} = \frac{1}{N}\sum_{i=1}^{N}(p_i - y_i)^2, \qquad \text{ECE} = \sum_{m=1}^{M}\frac{|B_m|}{N}\,\big|\text{acc}(B_m) - \text{conf}(B_m)\big|$$

where $B_m$ is the set of predictions in probability bin $m$, $\text{acc}$ is the observed positive rate in the bin, and $\text{conf}$ is the mean predicted probability. Cost-based thresholds assume calibrated probabilities, so models trained with resampling or class weights need recalibration (for example, Platt scaling or isotonic regression).

**Drift monitoring.** The Population Stability Index (PSI) compares the distribution of a feature or score between a reference sample and recent data across $B$ bins:

$$\text{PSI} = \sum_{b=1}^{B}(a_b - e_b)\ln\!\left(\frac{a_b}{e_b}\right)$$

where $a_b$ and $e_b$ are the actual and expected proportions in bin $b$. Common rules of thumb from credit scoring are below 0.10 stable, 0.10 to 0.25 moderate shift, and above 0.25 significant shift. These are heuristics, not statistical tests.

#### Effective Challenge and the Three Lines

| Line | Role |
| --- | --- |
| First line (model owners, developers, users) | Build, document, test, operate, and use models responsibly |
| Second line (independent model risk or validation) | Challenge assumptions and validate independently. Maintain inventory and standards |
| Third line (internal audit) | Assess the effectiveness of the framework and compliance with it |

Smaller forensic practices cannot always staff all three lines, so common alternatives are peer review by a second examiner, external validation for high-tier tools, and a standing governance committee.

#### Model Inventory Fields

Maintain a register containing at least: model name and ID, owner and developer, purpose and intended population, tier, data sources, model type and version, third-party components, validation date and findings, approved use conditions, known limitations, monitoring metrics and thresholds, change history, and retirement criteria.

#### Generative AI and Third-Party Model Risk

Generative-AI systems extend model risk in ways traditional validation was not built for:

- **Non-determinism and drift.** The same prompt can produce different output, and providers can change model behavior without notice. Pin versions, log parameters, and revalidate after changes.
- **Hallucination.** Outputs can contain unsupported facts. Require grounding and verification against source documents.
- **Prompt sensitivity and injection.** Wording changes outcomes, and untrusted documents can contain adversarial instructions.
- **Opacity.** Training data and internals are often undisclosed, so due diligence relies on contractual terms, vendor documentation, and your own testing.
- **Concentration risk.** Multiple tools may depend on the same foundation model or provider.

---

### Bias

#### Sources of Bias

| Source | Mechanism | Fraud-analytics example |
| --- | --- | --- |
| Historical bias | Past decisions encoded in data | Prior investigations concentrated in certain branches or nationalities, so the model learns to flag them |
| Representation bias | Some groups are underrepresented | Few training examples from a small subsidiary or a foreign-language population |
| Measurement bias | Features measured differently across groups | Expense records captured less completely in some regions |
| Label bias | Outcomes reflect detection effort, not true fraud | "Confirmed fraud" labels exist only where audits were performed |
| Proxy bias | Neutral features correlate with protected traits | Postal code, surname patterns, language, tenure, or working hours as proxies |
| Aggregation bias | One model fits subgroups poorly | A single threshold across business units with different transaction patterns |
| Feedback-loop bias | Model-driven attention creates new labels | Flagged groups get more scrutiny, producing more detections, which reinforces the flag |
| Deployment and human bias | Reviewers treat flags unequally or defer to scores | Automation bias or uneven escalation |
| Evaluation bias | Test data unrepresentative of deployment | Performance reported only in aggregate |

#### Fairness Metrics

Let $\hat{Y}$ be the model's flag, $Y$ the true outcome, $A$ a group attribute, and $S$ a score.

| Criterion | Definition |
| --- | --- |
| Demographic (statistical) parity | $P(\hat{Y}=1 \mid A=a) = P(\hat{Y}=1 \mid A=b)$ |
| Equal opportunity | $P(\hat{Y}=1 \mid Y=1, A=a) = P(\hat{Y}=1 \mid Y=1, A=b)$ (equal true positive rates) |
| Equalized odds | Equal true positive rates and equal false positive rates across groups |
| Predictive parity | Equal positive predictive value (PPV) across groups |
| Calibration within groups | $P(Y=1 \mid S=s, A=a) = s$ for all groups |
| Disparate impact ratio | $\text{DIR} = \dfrac{P(\hat{Y}=1 \mid A=\text{unprivileged})}{P(\hat{Y}=1 \mid A=\text{privileged})}$ for a favorable outcome |

The four-fifths guideline, drawn from U.S. employment selection guidance, treats a ratio below 0.80 as a potential indicator of adverse impact. It is a screening heuristic, not a legal safe harbor.

#### The Impossibility Tension

When base rates (prevalence) differ across groups, a non-perfect classifier generally cannot satisfy equalized odds and predictive parity at the same time (Chouldechova, 2017; Kleinberg, Mullainathan, and Raghavan, 2016). A useful identity links them. With prevalence $p$:

$$\text{FPR} = \frac{p}{1-p}\cdot\frac{1-\text{PPV}}{\text{PPV}}\cdot \text{TPR}$$

If $p$ differs between groups, then fixing PPV and TPR the same forces unequal FPR, and vice versa. The choice among fairness criteria is therefore a policy and legal judgment that should be documented, not an automatic technical output. Which criterion is appropriate depends on the harm profile: when false flags are costly to individuals, equal false-positive rates often take priority.

#### Worked Example: Subgroup Error Audit

An employee-expense fraud model is reviewed on a labeled audit sample. Group A is the larger population and Group B is a smaller population (for example, a different region or job family).

| Group | Employees | True fraud | Flagged | TP | FP | FN | TN |
| --- | --- | --- | --- | --- | --- | --- | --- |
| A | 10,000 | 100 (1.0%) | 500 | 80 | 420 | 20 | 9,480 |
| B | 5,000 | 25 (0.5%) | 400 | 15 | 385 | 10 | 4,590 |

```python
import pandas as pd

rows = {
    "A": dict(tp=80, fp=420, fn=20, tn=9480),
    "B": dict(tp=15, fp=385, fn=10, tn=4590),
}
out = []
for g, c in rows.items():
    n = sum(c.values())
    out.append({
        "group": g,
        "n": n,
        "selection_rate": (c["tp"] + c["fp"]) / n,
        "tpr": c["tp"] / (c["tp"] + c["fn"]),
        "fpr": c["fp"] / (c["fp"] + c["tn"]),
        "ppv": c["tp"] / (c["tp"] + c["fp"]),
    })
df = pd.DataFrame(out).set_index("group")
pd.options.display.float_format = "{:.4f}".format
print(df)
print("FPR ratio (B/A):", round(df.loc["B", "fpr"] / df.loc["A", "fpr"], 2))
print("TPR gap (A-B):  ", round(df.loc["A", "tpr"] - df.loc["B", "tpr"], 2))
```

**Output**

```plaintext
           n  selection_rate    tpr    fpr    ppv
group
A      10000          0.0500 0.8000 0.0424 0.1600
B       5000          0.0800 0.6000 0.0774 0.0375
FPR ratio (B/A): 1.82
TPR gap (A-B):   0.2
```

**Interpretation**

- Group B is flagged at 8.0% versus 5.0% for Group A, even though its fraud prevalence is lower (0.5% versus 1.0%).
- Group B's false-positive rate is about 1.82 times Group A's, so innocent members of B bear a heavier investigation burden.
- Group B's recall is 20 percentage points lower, so real fraud in B is also missed more often.
- Group B's low PPV (3.75%) follows partly from its lower prevalence and partly from the higher FPR, which illustrates the impossibility tension above.
- Simply comparing the share not flagged (95.0% versus 92.0%, a ratio of about 0.97) would hide this disparity. The choice of metric matters.

**Possible responses** (each needs validation and, where relevant, legal review):

1. Investigate proxy features and data quality for Group B (for example, missing receipts, different expense categories, translation or formatting differences).
2. Review whether B's labels come from less thorough audits.
3. Retrain with subgroup-aware features, reweighting, or fairness constraints, and compare cost-weighted performance.
4. Calibrate scores and consider group-specific analysis. Group-specific thresholds can create disparate-treatment risk in some legal regimes, so consult counsel before applying them.
5. Add human review steps for flags that fall in the disparity-prone region.
6. Monitor subgroup metrics continuously, since distribution shifts can reopen the gap.

#### Bias Testing for Language Models

When LLMs summarize or classify documents about people, test for differential treatment:

- **Counterfactual pair tests.** Submit identical content with names, pronouns, nationalities, or dialect markers swapped, and compare outputs, scores, or tone.
- **Language and script coverage.** Measure accuracy on non-English or mixed-language documents separately.
- **Omission analysis.** Check whether summaries systematically drop facts about certain custodians or topics.
- **Stratified QC sampling.** Sample human review across custodians, languages, and document types, not just overall.

#### Legal and Regulatory Touchpoints

Applicability varies. Confirm with counsel.

| Area | Orientation |
| --- | --- |
| U.S. employment | Anti-discrimination law (for example, Title VII, ADA, ADEA) can reach disparate impact from selection or monitoring tools used on employees and applicants. NYC Local Law 144 addresses bias audits of automated employment decision tools in hiring and promotion |
| U.S. credit and consumer reporting | ECOA/Regulation B adverse-action notices require specific reasons, and the FCRA governs consumer reports. Federal agency guidance about complex algorithms has changed over time [Unverified: confirm current status] |
| EU/GDPR | Article 22 restricts decisions based solely on automated processing with significant effects. Articles 13–15 require meaningful information about the logic involved. Court of Justice decisions on credit scoring have broadened what counts as an automated decision [Unverified: confirm current case law] |
| EU AI Act | Risk-tiered obligations including data governance, bias examination, transparency, and human oversight for high-risk systems. See the timing note above |
| Philippines | Data Privacy Act of 2012 (RA 10173) principles of transparency, legitimate purpose, and proportionality apply to personal-data processing. The National Privacy Commission has issued guidance on AI systems processing personal data [Unverified: confirm current advisory and applicability] |
| Labor and works-council rules | Monitoring employees may require notice, consultation, or consent depending on jurisdiction |

---

### Integrated Governance Model

(svg_diagram) The three disciplines rest on a shared governance foundation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 360" width="900" height="360" role="img">
<title>Explainability, Model Risk, and Bias Governance (svg_diagram)</title>
<rect x="0" y="0" width="900" height="360" fill="#ffffff" />
<text x="450" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#222222">Explainability, Model Risk, and Bias Governance (svg_diagram)</text>
<rect x="20" y="55" width="270" height="195" rx="8" fill="#e8f1fb" stroke="#2f6fb0" stroke-width="2" />
<text x="155" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a3a5c">Explainability</text>
<text x="155" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Interpretable baselines first</text>
<text x="155" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Global and local explanations</text>
<text x="155" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Reason codes for investigators</text>
<text x="155" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Faithfulness and stability tests</text>
<text x="155" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Audience-specific disclosure</text>
<rect x="315" y="55" width="270" height="195" rx="8" fill="#fdf3e1" stroke="#c98a1b" stroke-width="2" />
<text x="450" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#5c3d08">Model Risk</text>
<text x="450" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Inventory and risk tiering</text>
<text x="450" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Independent validation</text>
<text x="450" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Calibration and drift monitoring</text>
<text x="450" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Change control and revalidation</text>
<text x="450" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Fallback and incident response</text>
<rect x="610" y="55" width="270" height="195" rx="8" fill="#eaf6ec" stroke="#3b8a4a" stroke-width="2" />
<text x="745" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1d4a27">Bias</text>
<text x="745" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Data and label audits</text>
<text x="745" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Slice and fairness metrics</text>
<text x="745" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Proxy and counterfactual tests</text>
<text x="745" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Mitigation and re-testing</text>
<text x="745" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Subgroup monitoring in production</text>
<rect x="20" y="270" width="860" height="70" rx="8" fill="#f3e9fa" stroke="#7a45a8" stroke-width="2" />
<text x="450" y="297" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#3d1f58">Governance Foundation</text>
<text x="450" y="321" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Accountability, documentation, legal and privacy review, human oversight, audit trail</text>
</svg>

#### Documentation Artifacts

| Artifact | Contents |
| --- | --- |
| Model card | Intended use, out-of-scope uses, training data summary, metrics (overall and by subgroup), limitations, ethical considerations, version, contact |
| Datasheet for datasets | Collection process, composition, labeling method, known gaps, recommended and prohibited uses |
| Validation report | Scope, tests run, findings, severity ratings, remediation, approval conditions |
| Fairness assessment | Groups examined, metric choices and rationale, results, mitigation decisions, residual risk |
| AI impact assessment | Affected parties, harms and benefits, legal analysis, controls |
| Monitoring log | Metrics, thresholds, breaches, investigations, actions |
| Override and decision log | Who acted on a flag, what they decided, and why |

#### Human Oversight Design

- Require a documented human decision for any action affecting an individual. A score alone is never sufficient.
- Give reviewers context beyond the score: source records, reason codes, and the model's known weaknesses.
- Track override rates. Very low overrides can signal automation bias, and very high overrides can signal a failing model.
- Train reviewers on what attributions can and cannot mean, and rotate or blind second reviews to reduce anchoring.
- Preserve the right to dispute: give affected people or business owners a route to challenge a flag where law or policy provides one.

---

### Practice Management

#### Implementation Roadmap

1. **Inventory and classify.** List every model and AI tool in use, including vendor tools and embedded features, and assign tiers.
2. **Set policy.** Define acceptable use, validation standards by tier, fairness metrics, documentation requirements, and escalation paths.
3. **Establish governance.** Create an AI or model risk committee including forensic, legal, privacy, security, and technical members.
4. **Baseline and validate.** Validate high-tier tools first, using time-aware testing, subgroup analysis, and explanation checks.
5. **Operationalize monitoring.** Automate drift, performance, and fairness dashboards, with defined thresholds and owners.
6. **Train staff.** Cover reading explanations, automation bias, privilege, and reporting limits.
7. **Review vendors.** Assess documentation, version control, audit rights, data handling, and willingness to support validation.
8. **Plan for incidents.** Define how to suspend a model, fall back to rules or manual review, notify affected parties, and document remediation.
9. **Re-validate on triggers.** New data source, retraining, vendor update, population change, regulatory change, or breach of monitoring thresholds.

#### Vendor Due Diligence Questions

- What data trained the model, and does it include customer data? Is any of our data used to train or improve it?
- Can model versions be pinned, and what notice is given before changes or deprecation?
- What explanation methods are supported, and can we obtain feature-level attributions and validation evidence?
- What subgroup performance and bias testing has been done, and on which populations?
- What audit logs, security attestations, and contractual remedies are available?
- How are errors, incidents, and drift communicated?

#### Key Performance and Risk Indicators

- Share of models inventoried and tiered
- Share of high-tier models with current independent validation
- Precision at fixed alert volume, estimated recall, and calibration error
- PSI and performance drift by feature and score
- Subgroup false-positive rate ratios and true-positive rate gaps
- Override rate and reasons
- Number and severity of open validation findings, and time to close
- Time to detect and respond to model incidents

---

### Common Pitfalls and Best Practices

**Pitfalls**

- Presenting SHAP or LIME output as proof of why a person acted fraudulently.
- Using a single explanation method without stability or faithfulness checks.
- Evaluating fairness only in aggregate, or choosing a fairness metric after seeing which one looks best.
- Removing protected attributes and assuming the model is fair, while proxies remain.
- Treating confirmed-fraud labels as ground truth when they reflect past detection effort.
- Validating once and never again, despite drift, retraining, or vendor changes.
- Reusing validation templates written against superseded guidance without reviewing the current expectations.
- Disclosing detailed detection logic and counterfactuals in ways that enable evasion, or, conversely, hiding all reasoning from people entitled to meaningful information.
- Letting reviewers defer to scores without documented independent judgment.
- Ignoring third-party and generative-AI components in the model inventory.

**Best Practices**

- Start with an interpretable baseline, and justify added complexity with validated gains.
- Combine multiple explanation methods, test them, and present them as model behavior, not findings of fact.
- Tier by materiality and inherent risk, and concentrate validation effort on high-impact tools.
- Use time-based validation, calibrated probabilities, and cost-weighted thresholds.
- Define fairness metrics and thresholds before deployment, document the rationale, and review them with counsel.
- Audit labels and features for proxy and measurement bias, and test subgroup performance continuously.
- Keep humans accountable for decisions, log overrides, and train reviewers against automation bias.
- Maintain a complete, version-controlled documentation set (model card, validation report, monitoring log).
- Track regulatory changes, and update frameworks accordingly.

---

### Conclusion

Explainability, model risk management, and bias control are one connected system of assurance. Explanations show what a model relies on, validation shows whether that reliance is sound, and fairness testing shows who bears the errors. In forensic accounting, where outputs can steer investigations of real people and support expert opinions, these controls are what separate a defensible analytic program from an opaque scoring tool. The strongest programs prefer interpretable designs, treat post-hoc explanations as testable approximations, tier and validate models by consequence, measure subgroup error burdens with pre-agreed metrics, and keep accountable humans between a score and any action. Because supervisory guidance, AI regulation, and technology are all changing, the governance framework itself needs periodic review, not just the models.

---

### Related Topics

**Next Steps**

- Artificial intelligence in fraud detection: supervised, unsupervised, and graph methods
- Generative AI for document review and investigation support
- Deepfake and synthetic media evidence authentication
- Model validation techniques for imbalanced, adversarial data
- Fairness-aware machine learning: reweighting, constrained optimization, and post-processing
- Causal inference versus attribution in forensic analytics
- Expert witness practice and admissibility of algorithmic evidence
- NIST AI Risk Management Framework and ISO/IEC 42001 implementation
- Data privacy, biometric data, and cross-border transfer rules in investigations
- Continuous monitoring, drift detection, and model retirement
- Third-party AI vendor risk management and audit rights