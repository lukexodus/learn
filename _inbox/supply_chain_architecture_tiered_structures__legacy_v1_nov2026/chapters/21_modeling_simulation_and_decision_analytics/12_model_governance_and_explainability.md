## Model Governance and Explainability


### Overview and Scope

**Model governance** is the set of policies, roles, processes, and controls that ensure analytical and machine learning models are developed, validated, deployed, monitored, and retired in a controlled, accountable way. **Explainability** (often paired with **interpretability**) is the ability to describe, in terms a stakeholder can understand, why a model produced a given output and how it behaves in general. Together they answer two questions that determine whether a model can be trusted in operations: *who is accountable for this model, and can its decisions be justified?*

In a **tiered supply chain**, where Tier-3 raw material suppliers feed Tier-2 component makers, who feed Tier-1 module suppliers, who feed OEMs, distribution networks, and customers, models influence high-value and often irreversible decisions:

- Demand and lead-time forecasts that drive purchase orders and safety stock
- Supplier risk scores that affect sourcing, contract terms, and onboarding
- Optimization models that allocate volume across suppliers and tiers
- Simulation and digital twin models used for disruption planning
- Anomaly detection and fraud models in procurement and logistics
- Language-model assistants and knowledge-graph retrieval systems that answer planner questions

Governance matters more in multi-tier settings because model outputs cross organizational boundaries. A supplier score can influence a supplier's livelihood, a forecast shared upstream can amplify variability, and data from several tiers may be combined under different confidentiality rules.

| Concept | Purpose | Supply chain example |
| --- | --- | --- |
| Model inventory and ownership | Know what models exist and who is accountable | Register of forecast, risk, and optimization models |
| Lifecycle controls | Gate development, validation, deployment, retirement | Approval before a risk score affects supplier terms |
| Independent validation | Challenge assumptions and performance | Second-line review of a safety stock optimizer |
| Monitoring | Detect drift and degradation | Forecast bias and input drift alerts |
| Explainability | Justify outputs to users and auditors | Why a Tier-2 supplier received a high risk score |
| Documentation and audit | Reproducibility and accountability | Model cards, decision logs, lineage records |
| Risk and compliance alignment | Meet regulatory and contractual obligations | Fair treatment of suppliers, data protection |

### Governance Framework

#### Principles

- **Accountability:** every model has a named owner, a business sponsor, and a defined decision it supports.
- **Proportionality:** controls scale with model risk (impact, autonomy, opacity, data sensitivity).
- **Transparency:** assumptions, data, limitations, and performance are documented and accessible to reviewers.
- **Independence:** validation is performed by people who did not build the model.
- **Continuity:** governance covers the whole lifecycle, not only the launch.
- **Human oversight:** people retain the ability to review, override, and stop automated decisions.

#### Three Lines of Defense

| Line | Role | Typical responsibilities |
| --- | --- | --- |
| First line | Model developers and business users | Build, test, document, use within limits, monitor day-to-day |
| Second line | Independent model risk management and compliance | Set policy, validate, challenge, maintain inventory and risk tiering |
| Third line | Internal audit | Assess whether the framework itself works and is followed |

#### Roles and Responsibilities

| Role | Responsibility |
| --- | --- |
| Model owner | Accountable for performance, documentation, and ongoing fitness for purpose |
| Model developer | Designs, builds, and tests the model |
| Model validator | Independently reviews conceptual soundness, data, performance, and implementation |
| Model user | Applies outputs within approved scope and reports issues |
| Data steward | Owns data quality, lineage, and access rules for model inputs |
| Governance committee | Approves high-risk models, resolves disputes, sets policy |
| Information security and privacy | Reviews data handling and access controls |

#### Model Risk Tiering

Risk tiering decides how much validation and monitoring a model needs. A common scoring approach rates each dimension (for example, 1 to 3) and combines them:

$$\text{Risk score}=\sum_k w_k\,s_k$$

where $s_k$ is the rating for dimension $k$ and $w_k$ is its weight.

| Dimension | Low | High |
| --- | --- | --- |
| Decision impact | Advisory, easily reversed | Commits spend or affects supplier standing |
| Autonomy | Human reviews every output | Fully automated action |
| Complexity and opacity | Linear or rules-based | Deep or ensemble models |
| Data sensitivity | Public or internal | Confidential, personal, or partner-restricted |
| Scale and reach | Single site or part | Network-wide or multi-tier |
| Regulatory exposure | None | Contractual or legal obligations |

**Example: Tiering three models**

Using equal weights across six dimensions rated 1 to 3 (maximum 18):

| Model | Impact | Autonomy | Opacity | Data | Scale | Regulatory | Total | Tier |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Weekly demand dashboard forecast | 1 | 1 | 1 | 1 | 2 | 1 | 7 | Low |
| Supplier risk classifier (gradient boosting) | 3 | 2 | 3 | 2 | 3 | 2 | 15 | High |
| Automated reorder optimizer | 3 | 3 | 2 | 1 | 3 | 1 | 13 | Medium-High |

Cut-offs (for example, below 9 is low, 9 to 12 is medium, above 12 is high) are organizational choices and should be calibrated and documented.

### Model Lifecycle Governance

```mermaid
flowchart TD
    A[Business need and use case definition] --> B[Risk tiering and approval to proceed]
    B --> C[Data sourcing and quality checks]
    C --> D[Development and testing]
    D --> E[Documentation: model card and assumptions]
    E --> F[Independent validation]
    F --> G{Validation passed?}
    G -->|No| D
    G -->|Yes| H[Approval and controlled deployment]
    H --> I[Production monitoring and reporting]
    I --> J{Triggers: drift, breach, change?}
    J -->|Yes| K[Review, revalidate, retrain or restrict]
    K --> F
    J -->|No| I
    I --> L[Retirement and archival]
```

#### Stage Controls

| Stage | Key controls | Evidence produced |
| --- | --- | --- |
| Use case definition | Purpose, decision owner, intended and prohibited uses | Charter, intended-use statement |
| Data sourcing | Lineage, quality thresholds, consent and contractual rights | Data dictionary, quality report |
| Development | Reproducible code, version control, baseline comparison | Experiment log, code repository |
| Validation | Conceptual review, backtesting, stress tests, challenger models | Validation report, findings log |
| Approval | Sign-off by tier-appropriate authority | Approval record, conditions of use |
| Deployment | Change control, rollback plan, access control | Release record |
| Monitoring | Performance, drift, bias, usage metrics with thresholds | Dashboards, alerts, periodic reports |
| Change management | Re-validation triggers for material changes | Change log |
| Retirement | Decommission plan, archive of artifacts and decisions | Retirement record |

#### Validation Components

1. **Conceptual soundness:** are the method and assumptions appropriate for the problem?
2. **Data review:** representativeness, leakage, missing data treatment, label quality.
3. **Performance testing:** out-of-sample and out-of-time evaluation, benchmark against simple baselines.
4. **Stress and scenario testing:** behavior under disruption, extreme demand, or missing inputs.
5. **Sensitivity analysis:** how outputs change with inputs and parameters.
6. **Implementation verification:** the production code reproduces the validated model.
7. **Outcome analysis:** realized results versus predictions after deployment.

For time-dependent data, use **rolling-origin (walk-forward) validation** rather than random splits, so that future information does not leak into training.

#### Documentation: Model Cards and Registries

A **model card** is a structured summary of a model. A typical template:

| Section | Contents |
| --- | --- |
| Model details | Name, version, owner, date, type, training framework |
| Intended use | Decisions supported, users, tier, out-of-scope uses |
| Data | Sources, time range, tiers covered, preprocessing, known gaps |
| Performance | Metrics overall and by segment (tier, region, part family) |
| Limitations | Known failure modes, coverage gaps, assumptions |
| Fairness and impact | Groups or suppliers potentially affected, checks performed |
| Explainability | Methods used, key drivers, example explanations |
| Monitoring plan | Metrics, thresholds, review frequency, escalation path |
| Approvals | Validator, approver, conditions, expiry or review date |

A **model registry** stores versioned artifacts (code, data snapshot references, parameters, metrics, approvals) and links each production model to its documentation. Without a registry, reproducing a historical decision is often impractical.

### Data Governance for Models

- **Lineage:** record the origin and transformations of every feature, from source systems through pipelines to model input.
- **Quality controls:** completeness, timeliness, accuracy, and consistency checks with thresholds and alerts.
- **Access control:** restrict by role and by tier or partner. Sub-tier supplier data is often commercially sensitive.
- **Contractual and legal basis:** confirm the right to use partner-supplied data for modeling, and respect data protection rules where personal data appears (for example, ownership or contact records).
- **Retention and deletion:** define how long training data and decision logs are kept.
- **Data versioning:** snapshot or hash datasets so that any training run can be reproduced.
- **Proxy and sensitive attributes:** review features that may act as proxies for protected or commercially sensitive characteristics (for example, country or firm size in a supplier scoring model).

### Explainability

#### Why Explainability Matters

- **Trust and adoption:** planners override recommendations they cannot interrogate.
- **Debugging:** explanations reveal leakage, spurious correlations, and data errors.
- **Accountability and contestability:** suppliers and internal stakeholders can challenge decisions that have explanations.
- **Compliance:** contractual, audit, and regulatory expectations often require traceable reasons for consequential decisions.
- **Learning:** explanations surface drivers (for example, port congestion) that operations can act on.

#### Taxonomy of Approaches

| Dimension | Options | Notes |
| --- | --- | --- |
| Timing | **Intrinsic** (interpretable by design) vs **post-hoc** (explain a trained model) | Intrinsic is usually more faithful and easier to audit |
| Scope | **Global** (overall behavior) vs **local** (single prediction) | Both are typically needed |
| Model dependence | **Model-specific** vs **model-agnostic** | Agnostic methods work on any predictor |
| Output | Feature attributions, rules, examples, counterfactuals, surrogate models | Choose to match the audience |

**Interpretability versus accuracy.** More complex models can achieve higher accuracy on some datasets, but this is not guaranteed. On structured tabular supply chain data, simple models often perform comparably, so a transparent baseline should always be tested before adopting an opaque model [Inference: the gap depends on the dataset].

#### Intrinsically Interpretable Models

- **Linear and logistic regression:** coefficients show direction and magnitude of effect, holding other variables fixed.
- **Decision trees and rule lists:** human-readable decision paths.
- **Generalized additive models (GAMs):** each feature has its own visualizable shape function.
- **Scorecards:** points-based risk scores common in supplier and credit assessment.
- **Optimization models:** shadow prices and binding-constraint reports serve as built-in explanations.

For a logistic model, the log-odds are:

$$\ln\frac{p}{1-p}=\beta_0+\sum_j\beta_jx_j$$

and $e^{\beta_j}$ is the multiplicative change in odds for a one-unit increase in $x_j$.

**Example: Interpreting a supplier late-delivery logistic model**

Suppose $\beta_{\text{port congestion index}}=0.40$ per index point and $\beta_{\text{on-time history (per 10 pp)}}=-0.25$. Then:

- Each additional congestion point multiplies the odds of late delivery by $e^{0.40}\approx1.49$.
- Each 10 percentage-point improvement in historical on-time rate multiplies the odds by $e^{-0.25}\approx0.78$.

These statements describe associations in the training data, not guaranteed causal effects.

#### Shapley-Based Attribution (SHAP)

The Shapley value from cooperative game theory assigns feature $i$ its average marginal contribution across all feature orderings:

$$\phi_i=\sum_{S\subseteq F\setminus\{i\}}\frac{|S|!\,(|F|-|S|-1)!}{|F|!}\Bigl[f(S\cup\{i\})-f(S)\Bigr]$$

The attributions satisfy **local accuracy** (additivity):

$$f(x)=\phi_0+\sum_{i=1}^{M}\phi_i$$

where $\phi_0$ is the baseline (expected) prediction and $M$ is the number of features. Exact computation is exponential in the number of features, so practical tools use model-specific algorithms (for example, TreeSHAP for tree ensembles) or sampling approximations.

**Example: Local explanation for one supplier**

A supplier risk model has baseline predicted risk $\phi_0=0.20$. For one Tier-2 supplier, the prediction is $0.62$, with attributions:

| Feature | Value | $\phi_i$ |
| --- | --- | --- |
| Single-region production share | 90% | +0.18 |
| Port congestion exposure | High | +0.12 |
| Financial health score | Weak | +0.09 |
| Number of qualified alternates | 3 | -0.04 |
| On-time history | 94% | -0.03 |
| Other features combined |  | +0.10 |

Check: $0.20+0.18+0.12+0.09-0.04-0.03+0.10=0.62$. The explanation tells the planner that geographic concentration and congestion exposure are the main reasons for the elevated score, which suggests where mitigation should focus.

**Cautions:** Shapley values depend on how "missing" features are handled (the background or reference distribution), they can be unstable with correlated features, and they describe the model's behavior, not real-world causation.

#### LIME and Local Surrogates

**LIME** perturbs the input around one instance, queries the model, and fits a weighted interpretable model (often sparse linear) in that neighborhood:

$$\xi(x)=\arg\min_{g\in G}\ \mathcal{L}(f,g,\pi_x)+\Omega(g)$$

where $\pi_x$ weights perturbed samples by proximity to $x$ and $\Omega(g)$ penalizes complexity. Explanations can vary between runs and depend on the neighborhood definition, so check stability by repeating with different seeds.

#### Global Methods

- **Permutation importance:** the drop in performance when one feature is shuffled. It can mislead when features are correlated.
- **Partial dependence plots (PDP):** average predicted response as a feature varies, marginalizing over others. They can hide heterogeneous effects and mislead when features are strongly correlated.
- **Individual conditional expectation (ICE) and accumulated local effects (ALE):** per-instance curves, and a correlation-robust alternative to PDP.
- **Global surrogate:** fit a simple model (such as a shallow tree) to the black-box predictions and report its **fidelity** (agreement with the black box):

$$\text{Fidelity}=1-\frac{\sum_i\bigl(f(x_i)-g(x_i)\bigr)^2}{\sum_i\bigl(f(x_i)-\bar f\bigr)^2}$$

A surrogate with low fidelity does not explain the original model.

#### Counterfactual Explanations

A counterfactual states the smallest change that would alter the outcome: "the supplier would be rated medium risk if its single-region share fell from 90% to 60% and it had qualified two additional alternates."

$$x'=\arg\min_{x'}\ d(x,x')\quad\text{s.t.}\quad f(x')=y',\ x'\in\mathcal{F}$$

where $\mathcal{F}$ restricts changes to feasible and actionable features (location history cannot be changed, while sourcing mix can). Counterfactuals are useful for supplier development plans and contestation.

#### Explaining Other Model Types

| Model type | Explanation approach |
| --- | --- |
| Time-series forecasts | Decomposition (trend, seasonality, holiday effects), feature attribution for lagged and external drivers, forecast intervals |
| Optimization / MILP | Shadow prices, reduced costs, binding constraints, infeasibility diagnosis, comparison of the optimum against the current plan |
| Simulation / digital twin | Assumption registers, input-output sensitivity (tornado plots), scenario comparison, replay of event traces |
| Graph and network models | Show the supporting paths, central edges, and subgraph that produced a criticality or exposure score |
| Graph neural networks | Subgraph-masking explainers that identify influential edges and nodes [Inference: faithfulness varies and should be verified] |
| Multicriteria models | Weights, normalized scores, per-criterion contributions, switching points from sensitivity analysis |
| Reinforcement learning policies | State-action visualization, comparison to a base-stock baseline, policy distillation into rules |
| Language-model assistants | Cited source documents or graph facts, retrieval traces, confidence and abstention behavior |

**Example: Explaining an optimization recommendation**

A sourcing optimizer assigns 600 units to Supplier A and 400 to Supplier B for demand of 1,000, at a cost of $10,320. The explanation report states: (1) the unconstrained cost-minimal plan would be 800 and 200 at $10,160; (2) the 60% maximum-share rule is the binding constraint; (3) the shadow price of that constraint is $0.80 per unit of additional A volume permitted, so relaxing the cap by 100 units would save $80. With this report the planner sees the exact cost of the diversification rule, and can decide whether it is justified.

#### Evaluating Explanations

Explanations themselves need quality checks:

| Property | Question | Check |
| --- | --- | --- |
| Fidelity | Does the explanation reflect the model's actual behavior? | Surrogate fidelity, deletion and insertion tests |
| Stability | Do similar inputs get similar explanations? | Repeat with perturbations and different seeds |
| Consistency | Do different explanation methods broadly agree? | Rank correlation of attributions |
| Comprehensibility | Can the intended audience use it? | User testing with planners and auditors |
| Actionability | Does it point to changeable factors? | Review against feasible interventions |
| Sparsity | Is it short enough to read? | Limit to the top few drivers |

Explanations should be tailored to the audience: executives need concise drivers and trade-offs, planners need local and actionable detail, validators need technical diagnostics, and affected suppliers need clear, contestable reasons.

### Fairness, Bias, and Responsible Use

Supplier scoring and screening models can disadvantage groups of suppliers systematically, for example small or minority-owned firms, or suppliers in particular regions, through proxy variables or biased historical data.

- **Bias sources:** historical selection effects (only past winners have performance data), proxy features, label bias, and missing data that correlates with firm size.
- **Group metrics:** compare error rates and score distributions across segments (size class, region, tier).
- **Selection bias warning:** models trained only on suppliers that were chosen cannot reliably predict the performance of suppliers never onboarded.

A simple group-disparity check is the ratio of selection or approval rates:

$$\text{Disparity ratio}=\frac{\text{rate}_{\text{group A}}}{\text{rate}_{\text{group B}}}$$

Ratios far from 1 warrant investigation. The appropriate fairness criterion (equal rates, equal error rates, calibration within groups) depends on context, and these criteria cannot generally all be satisfied simultaneously when base rates differ. Choices should be made explicitly and documented.

**Example:** If 45% of large suppliers but 27% of small suppliers pass an automated screen, the ratio is $27/45=0.60$. This does not prove unfair treatment, since legitimate factors may differ, but it requires reviewing whether the features and thresholds drive the gap, and whether a human-review path exists.

### Monitoring and Ongoing Control

#### What to Monitor

| Category | Metrics | Example trigger |
| --- | --- | --- |
| Performance | Forecast bias, WAPE, calibration, precision and recall, realized cost versus plan | Bias beyond tolerance for several periods |
| Data drift | Distribution shift in inputs | Population Stability Index above threshold |
| Concept drift | Change in the input-output relationship | Rising error with stable inputs |
| Data quality | Missingness, late feeds, schema changes | Missing share above limit |
| Fairness | Segment disparity and error gaps | Ratio outside agreed band |
| Usage | Override rate, adoption, out-of-scope use | Frequent overrides signal distrust or error |
| Explanation health | Stability of top drivers | Sudden reordering of key features |
| Operational | Latency, failures, version in production | Failed scoring jobs |

The **Population Stability Index** compares a feature's baseline distribution with the current one across bins $b$:

$$\text{PSI}=\sum_{b}\bigl(p^{\text{cur}}_b-p^{\text{base}}_b\bigr)\ln\frac{p^{\text{cur}}_b}{p^{\text{base}}_b}$$

Common rules of thumb treat PSI below 0.10 as stable, 0.10 to 0.25 as moderate shift, and above 0.25 as significant shift, but these are conventions to be calibrated per use case [Unverified: thresholds are not universal].

**Example: Computing PSI**

Baseline lead-time bins (short, medium, long): 50%, 35%, 15%. Current: 35%, 40%, 25%.

$$\text{PSI}=(0.35-0.50)\ln\frac{0.35}{0.50}+(0.40-0.35)\ln\frac{0.40}{0.35}+(0.25-0.15)\ln\frac{0.25}{0.15}$$



$$=(-0.15)(-0.3567)+(0.05)(0.1335)+(0.10)(0.5108)=0.0535+0.0067+0.0511=0.1113$$

A PSI of about 0.11 indicates a moderate shift, which would typically prompt investigation and not automatic retraining.

#### Retraining and Change Management

- **Triggers:** threshold breaches, scheduled review, material data or process change (new supplier base, new ports, acquisition).
- **Champion-challenger:** run a candidate model in shadow mode against the production model before promotion.
- **Material change definition:** specify which changes need full re-validation (new features, new algorithm, new scope) versus light review (routine refit with the same specification).
- **Rollback:** keep the prior approved version deployable.
- **Feedback delay:** supply chain outcomes (such as supplier default) can take months to observe, so use leading indicators and plan for lagged performance review.

### Decision Logging and Auditability

For consequential automated or model-assisted decisions, log enough to reconstruct them:

| Log field | Purpose |
| --- | --- |
| Timestamp and model version | Identify which model produced the output |
| Input snapshot or reference | Reproduce the exact inputs |
| Output and confidence or interval | Record what was recommended |
| Explanation artifacts | Record the drivers at decision time |
| Human action (accepted, modified, overridden) and reason | Evidence of oversight |
| Downstream outcome (when available) | Enable outcome analysis |

Logs that contain partner or personal data must follow retention, access, and confidentiality rules.

### Regulatory and Standards Landscape

Governance programs commonly align with external frameworks. Applicability depends on jurisdiction, industry, and use case, so legal and compliance teams should confirm requirements.

| Framework | Relevance |
| --- | --- |
| SR 11-7 (US banking model risk guidance) | Widely used as a template for model inventory, validation, and governance, including outside banking |
| NIST AI Risk Management Framework | Voluntary framework organized around govern, map, measure, and manage functions |
| EU AI Act | Risk-based regulation of AI systems; obligations depend on risk category and role. Supply chain models are mostly lower-risk unless used in regulated contexts such as employment or critical infrastructure |
| ISO/IEC 42001 | Management system standard for AI |
| ISO/IEC 23894 | Guidance on AI risk management |
| GDPR and other data protection laws | Constraints on personal data processing, including rights related to automated decision-making in some circumstances |
| Supply chain due diligence laws and customer codes | Traceability, human rights, and environmental requirements that models may need to support |

Details, effective dates, and scope of these frameworks change over time, so verify against current official texts before relying on them [Unverified: current status of each should be checked].

### Implementation Examples

#### Python: Model Registry Record and Risk Tiering

```python
from dataclasses import dataclass, field, asdict
from datetime import date
import json

@dataclass
class ModelRecord:
    name: str
    version: str
    owner: str
    purpose: str
    out_of_scope: list
    ratings: dict            # dimension -> 1..3
    weights: dict = field(default_factory=dict)
    approvals: list = field(default_factory=list)
    next_review: str = ""

    def risk_score(self):
        w = self.weights or {k: 1.0 for k in self.ratings}
        return sum(w[k] * v for k, v in self.ratings.items())

    def tier(self, cutoffs=(9, 13)):
        s = self.risk_score()
        return "Low" if s < cutoffs[0] else "Medium" if s < cutoffs[1] else "High"

rec = ModelRecord(
    name="supplier_risk_classifier",
    version="2.3.0",
    owner="procurement-analytics",
    purpose="Rank Tier-1/Tier-2 suppliers by 90-day disruption risk",
    out_of_scope=["automatic contract termination", "Tier-3 scoring without review"],
    ratings={"impact": 3, "autonomy": 2, "opacity": 3,
             "data": 2, "scale": 3, "regulatory": 2},
    next_review=str(date(2027, 5, 1)),
)
print(f"Score={rec.risk_score()}  Tier={rec.tier()}")
print(json.dumps(asdict(rec), indent=2))
```

**Output**



```
Score=15.0  Tier=High
```

The script also prints the full JSON record. The cut-offs are organizational choices.

#### Python: Global and Local Explanations with SHAP and Permutation Importance

```python
import numpy as np
import pandas as pd
from sklearn.ensemble import GradientBoostingClassifier
from sklearn.model_selection import train_test_split
from sklearn.inspection import permutation_importance
import shap

rng = np.random.default_rng(0)
n = 2000
df = pd.DataFrame({
    "single_region_share": rng.uniform(0, 1, n),
    "port_congestion": rng.uniform(0, 10, n),
    "financial_score": rng.uniform(0, 100, n),
    "alternates": rng.integers(0, 6, n),
    "otif_history": rng.uniform(0.7, 1.0, n),
})
logit = (2.0 * df.single_region_share + 0.25 * df.port_congestion
         - 0.02 * df.financial_score - 0.3 * df.alternates
         - 3.0 * df.otif_history + 1.0)
y = (rng.uniform(size=n) < 1 / (1 + np.exp(-logit))).astype(int)

X_tr, X_te, y_tr, y_te = train_test_split(df, y, test_size=0.25, random_state=0)
model = GradientBoostingClassifier(random_state=0).fit(X_tr, y_tr)
print("Holdout accuracy:", round(model.score(X_te, y_te), 3))

# Global: permutation importance on held-out data
pi = permutation_importance(model, X_te, y_te, n_repeats=10, random_state=0)
print(pd.Series(pi.importances_mean, index=df.columns).sort_values(ascending=False).round(4))

# Local: TreeSHAP explanation for one supplier
explainer = shap.TreeExplainer(model)
sv = explainer.shap_values(X_te.iloc[[0]])
print(pd.Series(sv[0], index=df.columns).round(3))
```

**Output**

Results depend on the random seed, library versions, and the synthetic data. For this setup, expect `single_region_share`, `port_congestion`, and `otif_history` to rank among the most important features, since they carry the largest coefficients in the generating process. SHAP values for the local explanation are on the model's log-odds scale for this classifier and sum, together with the baseline, to the model's raw output for that instance. The shape of `shap_values` output can differ across `shap` versions.

#### Python: Population Stability Index

```python
import numpy as np

def psi(base, cur, bins=10, eps=1e-6):
    edges = np.quantile(base, np.linspace(0, 1, bins + 1))
    edges[0], edges[-1] = -np.inf, np.inf
    pb = np.histogram(base, edges)[0] / len(base)
    pc = np.histogram(cur, edges)[0] / len(cur)
    pb, pc = np.clip(pb, eps, None), np.clip(pc, eps, None)
    return float(np.sum((pc - pb) * np.log(pc / pb)))

rng = np.random.default_rng(1)
baseline = rng.normal(9, 2, 5000)    # supplier lead time (days)
current = rng.normal(10.5, 2.5, 5000)
print("PSI =", round(psi(baseline, current), 3))
```

**Output**

The printed PSI reflects the shift in mean and spread and varies with the seed and bin definitions. A shift of this size would normally land in the moderate-to-significant range under the common rules of thumb.

### Governance for Specific Model Families in Supply Chains

| Model family | Key governance emphasis |
| --- | --- |
| Statistical forecasting | Bias monitoring, hierarchy coherence, override tracking (forecast value added), documented adjustments |
| Machine learning risk and anomaly models | Leakage review, selection bias, fairness across supplier segments, calibration, human review of adverse outcomes |
| Optimization and planning | Constraint and parameter provenance, infeasibility handling, reproducibility of solver settings, explanation of binding constraints |
| Simulation and digital twins | Validation against historical behavior, assumption registers, calibration records, scenario library control |
| Graph and knowledge graph analytics | Entity resolution accuracy, completeness of tier mapping, provenance of edges, confidence labels on inferred links |
| Reinforcement learning controllers | Simulation-based training with guardrails, safe action bounds, baseline comparison, kill switch |
| Language-model and retrieval applications | Grounding and citation, access control by partner and tier, prompt and output logging, hallucination testing, human review for consequential actions |

### Common Pitfalls

- **Governance as paperwork:** documents that are never used in decisions give an illusion of control. Tie approval gates to actual deployment permissions.
- **Incomplete inventory:** spreadsheets, vendor tools, and embedded models often escape registration, yet influence decisions.
- **Same team builds and validates:** removes the independent challenge that validation is meant to provide.
- **Explaining the wrong thing:** post-hoc attributions describe model behavior, not causal truth. Presenting them as causes can drive wrong interventions.
- **Unstable or unfaithful explanations:** explanations that change between runs or do not match the model can mislead users, so test them.
- **Ignoring correlated features:** importance and attribution methods can split or misassign credit among correlated inputs.
- **Black-box by default:** adopting opaque models without testing a transparent baseline adds governance cost for little or no gain.
- **Monitoring only accuracy:** drift, fairness, override rates, and data quality can degrade before accuracy visibly does.
- **Ignoring feedback delays and selection bias:** outcomes observed only for chosen suppliers give a distorted picture of performance.
- **Over-automation:** removing human review for high-impact decisions without a contestation path raises both risk and accountability gaps.
- **Cross-tier data misuse:** using partner data outside agreed purposes or exposing sub-tier relationships through explanations can breach contracts.
- **One-size-fits-all controls:** uniform heavy controls slow low-risk models, while uniform light controls under-protect high-risk ones.
- **Behavior may vary:** attribution and drift results depend on library versions, background data, sampling, seeds, and parameter choices.

### Key Points

- Model governance assigns accountability, controls the lifecycle, and ensures independent validation and ongoing monitoring, with controls proportional to model risk.
- Risk tiering based on impact, autonomy, opacity, data sensitivity, scale, and regulatory exposure decides the depth of validation and monitoring.
- A model registry, model cards, and decision logs make models reproducible and auditable.
- Explainability can be intrinsic (linear models, trees, GAMs, scorecards, optimization duals) or post-hoc (SHAP, LIME, surrogates, counterfactuals), and local and global views are both needed.
- Explanations describe model behavior and associations, not causation, and must themselves be checked for fidelity, stability, and comprehensibility.
- Fairness and selection-bias checks matter in supplier scoring, and fairness criteria involve explicit, documented trade-offs.
- Monitoring should cover performance, data and concept drift, data quality, fairness, usage and override rates, with defined triggers for review and retraining.
- Multi-tier settings add confidentiality, cross-organization data rights, and sub-tier visibility limits that governance must address.
- Different model families (forecasts, ML risk models, optimizers, simulations, graphs, RL, language-model systems) need tailored controls and explanation methods.

### Conclusion

Model governance and explainability turn analytical models from isolated technical artifacts into accountable components of supply chain decision-making. Governance establishes who owns a model, how it is validated, when it may be used, and how it is watched after deployment, while explainability supplies the reasons that let planners, auditors, and affected partners understand and challenge its outputs. In tiered supply chains, where models influence multiple organizations and draw on sensitive, partially observed data, the two disciplines reinforce each other: documented lineage and monitoring make explanations trustworthy, and explanations make governance reviews meaningful. Proportional controls, independent validation, tested explanations, and continuous monitoring together let organizations adopt advanced analytics while keeping decisions defensible.

### Related Topics

- Model risk management and validation practice
- MLOps, model registries, and CI/CD for analytics
- Data lineage, data quality, and master data governance
- Shapley values, counterfactual methods, and interpretable machine learning
- Algorithmic fairness and bias auditing
- Drift detection and model monitoring
- AI risk management frameworks and regulatory compliance
- Responsible AI for language-model and retrieval applications
- Human-in-the-loop decision design and override analysis
- Provenance and traceability in knowledge graphs