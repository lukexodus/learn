## Machine Learning Lifecycle and MLOps


### Overview

The **machine learning (ML) lifecycle** is the end-to-end sequence of activities that turns a business problem into a working, monitored, and continuously improved ML-enabled system. **MLOps (Machine Learning Operations)** is the set of practices, tooling, and organizational patterns that automate and govern that lifecycle. It combines ideas from DevOps (continuous integration and delivery), DataOps (data quality and pipelines), and ModelOps (model governance and risk management).

In the context of **Digital Maturity and Sustainability**, MLOps is the operational backbone of AI maturity. Organizations at low maturity treat ML as isolated notebooks and one-off deployments. Organizations at high maturity treat models as governed, versioned, observable products with measurable business value, fairness, and environmental cost.

**Key Points**

- ML systems differ from traditional software because behavior depends on **code, data, and model artifacts**. Any of the three can change and silently alter results.
- Models degrade over time as real-world data shifts. Deployment is the start of operations, not the end of the project.
- MLOps makes ML **reproducible, auditable, scalable, and cost- and carbon-aware**.
- Responsible AI requirements (fairness, transparency, accountability, privacy, safety) are enforced most reliably as **automated controls inside the lifecycle**, not as after-the-fact reviews.

---

### Why the ML Lifecycle Differs from the Software Lifecycle

| Dimension | Traditional Software | ML Systems |
| --- | --- | --- |
| Behavior defined by | Code | Code + data + trained parameters |
| Testing | Deterministic unit/integration tests | Statistical tests, data validation, slice-based evaluation |
| Failure mode | Crashes, exceptions | Silent performance decay, bias, drift |
| Versioning | Source code | Code, datasets, features, models, hyperparameters, environment |
| Release trigger | Code change | Code change, new data, drift alert, schedule, policy change |
| Cost profile | Mostly serving | Training (energy-intensive), serving, storage, labeling |
| Technical debt | Code complexity | Data dependencies, feedback loops, glue code, pipeline jungles |

---

### Lifecycle Stages

#### 1. Problem Framing and Business Case

- Define the decision the model supports, the success metric (business KPI plus model metric), and the cost of errors.
- Decide whether ML is appropriate. A rules-based or analytical approach may be cheaper, more transparent, and lower-carbon.
- Conduct an initial **risk and impact assessment**: who is affected, what harms are possible, which regulations apply, and what level of human oversight is needed.
- Record the intended use and out-of-scope uses.

**Typical artifacts:** problem statement, KPI definition, risk tier, stakeholder map, data feasibility note.

#### 2. Data Collection and Ingestion

- Identify sources, ownership, legal basis, consent, and retention rules.
- Build repeatable ingestion pipelines (batch or streaming) instead of manual exports.
- Capture **data lineage**: where each dataset came from and how it was transformed.

#### 3. Data Validation and Preparation

- Validate schema, ranges, null rates, duplicates, label quality, and distribution against expectations.
- Handle missing values, outliers, and class imbalance.
- Run **representativeness checks**, comparing subgroup coverage against the population the model will serve.
- Apply privacy controls such as minimization, pseudonymization, and differential privacy where appropriate.

#### 4. Feature Engineering and Feature Management

- Create features with identical logic for training and serving to prevent **training-serving skew**.
- A **feature store** centralizes definitions, offers offline (training) and online (low-latency serving) access, and supports point-in-time correctness to prevent label leakage.

#### 5. Model Development and Experimentation

- Select algorithms, tune hyperparameters, and compare against a simple baseline.
- Track every experiment (code version, data version, parameters, metrics, artifacts) so any result is reproducible.
- Consider **efficiency** during selection. A smaller model that is nearly as accurate often has a much lower training and inference footprint.

#### 6. Evaluation and Validation

- Evaluate on held-out data using metrics matched to the business problem (e.g., precision/recall, AUC, RMSE, calibration).
- Perform **slice-based evaluation** across subgroups and edge cases.
- Test robustness, explainability, security (adversarial inputs, data poisoning), and fairness.
- Apply a **release gate**: the candidate must beat the baseline or incumbent and satisfy responsible-AI thresholds.

#### 7. Packaging and Registration

- Package the model with its dependencies (container image or standardized format such as ONNX, MLflow model flavor, or SavedModel).
- Register it in a **model registry** with version, lineage, metrics, owner, approval status, and a **model card**.

#### 8. Deployment

- Choose a serving pattern: batch scoring, online API, streaming, or edge/on-device.
- Use progressive delivery (shadow, canary, blue/green, A/B) to limit blast radius.
- Keep rollback simple and fast.

#### 9. Monitoring and Observability

- Track **system health** (latency, throughput, errors, resource use), **data quality**, **drift**, **model performance** (when ground truth arrives), **fairness metrics**, **cost**, and **energy/carbon**.
- Alert on thresholds and route incidents to named owners.

#### 10. Retraining, Improvement, and Retirement

- Trigger retraining on schedule, drift, performance drop, or new data availability.
- Retire models that no longer meet business, ethical, or regulatory needs, and archive their evidence for audit.

---

### Lifecycle Diagrams

```mermaid
flowchart LR
    A[Problem Framing and Risk Assessment] --> B[Data Ingestion]
    B --> C[Data Validation and Preparation]
    C --> D[Feature Engineering]
    D --> E[Experimentation and Training]
    E --> F{Evaluation Gate: accuracy, fairness, robustness}
    F -- Fail --> E
    F -- Pass --> G[Package and Register Model]
    G --> H[Progressive Deployment]
    H --> I[Monitoring: drift, performance, fairness, carbon]
    I -- Degradation or drift --> J[Retraining Trigger]
    J --> C
    I -- End of value or risk --> K[Retire and Archive]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="800" height="400" fill="#ffffff" />
<text x="400" y="32" text-anchor="middle" font-size="18" font-weight="bold" fill="#222222">ML Lifecycle Loop (svg_diagram)</text>
<rect x="30" y="70" width="120" height="50" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="90" y="100" text-anchor="middle" font-size="13" fill="#111111">Frame Problem</text>
<rect x="180" y="70" width="120" height="50" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="240" y="100" text-anchor="middle" font-size="13" fill="#111111">Data</text>
<rect x="330" y="70" width="120" height="50" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="390" y="100" text-anchor="middle" font-size="13" fill="#111111">Features</text>
<rect x="480" y="70" width="120" height="50" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="540" y="100" text-anchor="middle" font-size="13" fill="#111111">Train</text>
<rect x="630" y="70" width="120" height="50" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="690" y="100" text-anchor="middle" font-size="13" fill="#111111">Evaluate</text>
<rect x="630" y="230" width="120" height="50" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="690" y="260" text-anchor="middle" font-size="13" fill="#111111">Register</text>
<rect x="480" y="230" width="120" height="50" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="540" y="260" text-anchor="middle" font-size="13" fill="#111111">Deploy</text>
<rect x="330" y="230" width="120" height="50" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="390" y="260" text-anchor="middle" font-size="13" fill="#111111">Monitor</text>
<rect x="180" y="230" width="120" height="50" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="240" y="260" text-anchor="middle" font-size="13" fill="#111111">Retrain / Retire</text>
<line x1="150" y1="95" x2="178" y2="95" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="300" y1="95" x2="328" y2="95" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="450" y1="95" x2="478" y2="95" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="600" y1="95" x2="628" y2="95" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="690" y1="120" x2="690" y2="228" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="630" y1="255" x2="602" y2="255" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="480" y1="255" x2="452" y2="255" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="330" y1="255" x2="302" y2="255" stroke="#444444" stroke-width="2" marker-end="url(#arrow)" />
<line x1="240" y1="230" x2="240" y2="122" stroke="#b45309" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrow)" />
<text x="250" y="180" font-size="12" fill="#b45309">feedback loop</text>
<rect x="30" y="320" width="720" height="46" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="390" y="340" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Cross-cutting controls</text>
<text x="390" y="357" text-anchor="middle" font-size="12" fill="#111111">Versioning · Lineage · Security · Fairness · Explainability · Cost and Carbon Tracking</text>
</svg>

---

### MLOps Principles

| Principle | Description | Typical Mechanism |
| --- | --- | --- |
| **Automation** | Replace manual hand-offs with pipelines | Orchestrators, CI/CD |
| **Reproducibility** | Any model can be rebuilt from versioned inputs | Data/code/environment versioning, seeds, containers |
| **Continuous Integration (CI)** | Test code, data, and models on every change | Unit tests, data validation, model tests |
| **Continuous Delivery (CD)** | Deploy validated models safely and repeatedly | Registry promotion, canary releases |
| **Continuous Training (CT)** | Retrain automatically on triggers | Scheduled or drift-triggered pipelines |
| **Continuous Monitoring (CM)** | Observe quality, fairness, cost, and carbon in production | Dashboards, alerts, logging |
| **Governance** | Accountability, approvals, audit trails | Model cards, sign-off workflows, access control |
| **Collaboration** | Shared practices across data science, engineering, risk, and business | Shared repos, standards, platform teams |

---

### MLOps Maturity Levels

The commonly cited cloud-vendor frameworks describe maturity as progressive automation. The table below synthesizes the widely used 0–2 automation levels with an additional governance-oriented level. [Inference: the exact level names and boundaries vary by vendor and organization.]

| Level | Name | Characteristics | Typical Risks |
| --- | --- | --- | --- |
| **0** | Manual | Notebook-driven, manual training and handoff to engineers, no registry, rare retraining, ad hoc monitoring | Irreproducible results, training-serving skew, undetected decay |
| **1** | ML Pipeline Automation | Automated training pipeline, experiment tracking, feature/data validation, continuous training, model registry | Pipelines automated but code deployment still partly manual |
| **2** | CI/CD Pipeline Automation | Automated build, test, and deployment of pipelines and models, progressive delivery, systematic monitoring | Governance may lag technical automation |
| **3** | Governed and Sustainable MLOps | Policy-as-code, automated fairness/privacy/security gates, audit-ready lineage, carbon and cost budgets, portfolio-level risk management | Organizational change management and skill gaps |

**Maturity Assessment Dimensions**

- **Data:** versioning, quality checks, lineage, access control
- **Development:** experiment tracking, code quality, reproducibility
- **Deployment:** automation, release strategies, rollback
- **Operations:** monitoring, incident response, retraining
- **Governance:** documentation, approvals, risk tiering, audit evidence
- **Sustainability:** energy measurement, efficiency targets, hardware and region choices
- **People and process:** roles, skills, shared standards

---

### Reference Architecture

```mermaid
flowchart TB
    subgraph Data Layer
        S1[Source Systems] --> I1[Ingestion Pipelines]
        I1 --> V1[Data Validation]
        V1 --> DL[Versioned Data Lake or Warehouse]
        DL --> FS[Feature Store: offline and online]
    end
    subgraph Development Layer
        FS --> EX[Experiment Tracking]
        EX --> TR[Training Pipeline]
        TR --> EV[Evaluation and Fairness Gates]
    end
    subgraph Release Layer
        EV --> MR[Model Registry]
        MR --> CI[CI/CD Pipeline]
        CI --> SV[Serving: API, batch, edge]
    end
    subgraph Operations Layer
        SV --> MON[Monitoring and Logging]
        MON --> DR[Drift and Performance Detection]
        DR --> TRG[Retraining Trigger]
        TRG --> TR
    end
    subgraph Governance Layer
        GOV[Model Cards, Approvals, Audit Trail, Policy as Code]
        GOV -.-> EV
        GOV -.-> MR
        GOV -.-> MON
    end
```

| Component | Purpose | Example Tools (non-exhaustive) |
| --- | --- | --- |
| Data versioning | Reproducible datasets | DVC, lakeFS, Delta Lake, Iceberg |
| Data validation | Detect schema and distribution issues | Great Expectations, TensorFlow Data Validation, Pandera |
| Feature store | Consistent features online and offline | Feast, Tecton, cloud-native feature stores |
| Experiment tracking | Record runs, parameters, metrics | MLflow, Weights & Biases, Neptune |
| Orchestration | Run pipelines on schedule or trigger | Kubeflow Pipelines, Apache Airflow, Argo Workflows, Prefect, Dagster |
| CI/CD | Test and release automatically | GitHub Actions, GitLab CI, Jenkins, Azure DevOps |
| Model registry | Versioned model store with stages | MLflow Model Registry, cloud registries |
| Serving | Expose models | KServe, Seldon, BentoML, TorchServe, cloud endpoints |
| Monitoring | Drift, quality, performance | Evidently, WhyLabs, Prometheus + Grafana, cloud monitors |
| Fairness and explainability | Bias metrics and explanations | Fairlearn, AIF360, SHAP, LIME |
| Carbon and energy | Estimate emissions | CodeCarbon, cloud provider carbon dashboards |

---

### Practical Examples

#### Example 1: Experiment Tracking and Model Registration with MLflow

```python
import mlflow
import mlflow.sklearn
from sklearn.ensemble import RandomForestClassifier
from sklearn.metrics import roc_auc_score, f1_score
from sklearn.model_selection import train_test_split
import pandas as pd

mlflow.set_tracking_uri("http://mlflow.internal:5000")
mlflow.set_experiment("churn-prediction")

df = pd.read_parquet("data/churn_v3.parquet")  # versioned dataset
X = df.drop(columns=["churned"])
y = df["churned"]
X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.2, random_state=42, stratify=y
)

params = {"n_estimators": 200, "max_depth": 8, "random_state": 42}

with mlflow.start_run(run_name="rf-baseline") as run:
    mlflow.log_params(params)
    mlflow.set_tag("dataset_version", "churn_v3")
    mlflow.set_tag("git_commit", "a1b2c3d")  # normally injected by CI

    model = RandomForestClassifier(**params).fit(X_train, y_train)
    proba = model.predict_proba(X_test)[:, 1]
    preds = (proba >= 0.5).astype(int)

    mlflow.log_metric("auc", roc_auc_score(y_test, proba))
    mlflow.log_metric("f1", f1_score(y_test, preds))

    mlflow.sklearn.log_model(
        model,
        artifact_path="model",
        registered_model_name="churn-classifier",
    )
```

**Output** (illustrative; actual values and console text vary by version and data)

```text
Registered model 'churn-classifier' already exists. Creating a new version of this model...
Created version '4' of model 'churn-classifier'.
```

#### Example 2: Reproducible Pipeline Definition with DVC

```yaml
# dvc.yaml
stages:
  validate:
    cmd: python src/validate.py data/raw.csv
    deps:
      - src/validate.py
      - data/raw.csv
  prepare:
    cmd: python src/prepare.py data/raw.csv data/prepared
    deps:
      - src/prepare.py
      - data/raw.csv
    outs:
      - data/prepared
  train:
    cmd: python src/train.py data/prepared models/model.pkl
    deps:
      - src/train.py
      - data/prepared
    params:
      - train.n_estimators
      - train.max_depth
    outs:
      - models/model.pkl
    metrics:
      - metrics.json:
          cache: false
```

Running `dvc repro` re-executes only stages whose dependencies, parameters, or code changed, which saves compute time and energy and keeps results traceable.

#### Example 3: CI/CD Workflow with Quality and Fairness Gates

```yaml
# .github/workflows/ml-ci.yml
name: ml-ci
on:
  pull_request:
    paths: ["src/**", "data/**.dvc", "params.yaml"]

jobs:
  test-and-validate:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with:
          python-version: "3.11"
      - run: pip install -r requirements.txt
      - name: Unit tests
        run: pytest tests/unit -q
      - name: Data validation
        run: python src/validate.py data/raw.csv
      - name: Train candidate
        run: dvc repro
      - name: Evaluation gate
        run: python src/gate.py --metrics metrics.json --min-auc 0.80 --max-dpd 0.10
```

A gate script such as `gate.py` should exit with a non-zero status when thresholds fail, which blocks the merge or promotion.

```python
# src/gate.py (simplified)
import argparse, json, sys

p = argparse.ArgumentParser()
p.add_argument("--metrics", required=True)
p.add_argument("--min-auc", type=float, required=True)
p.add_argument("--max-dpd", type=float, required=True)
a = p.parse_args()

m = json.load(open(a.metrics))
failures = []
if m["auc"] < a.min_auc:
    failures.append(f"AUC {m['auc']:.3f} < {a.min_auc}")
if m["demographic_parity_difference"] > a.max_dpd:
    failures.append(f"DPD {m['demographic_parity_difference']:.3f} > {a.max_dpd}")

if failures:
    print("GATE FAILED:", "; ".join(failures))
    sys.exit(1)
print("GATE PASSED")
```

#### Example 4: Drift Detection with the Population Stability Index

The **Population Stability Index (PSI)** compares the distribution of a feature or score between a reference (training) sample and a current (production) sample, using $n$ bins:

$$PSI = \sum_{i=1}^{n} (A_i - E_i)\ln\left(\frac{A_i}{E_i}\right)$$

Here $A_i$ is the actual (current) proportion in bin $i$ and $E_i$ is the expected (reference) proportion. A commonly used heuristic reads values below 0.1 as stable, 0.1–0.25 as moderate shift, and above 0.25 as significant shift. These are rules of thumb, not universal standards, and should be calibrated per use case.

```python
import numpy as np

def psi(expected, actual, bins=10, eps=1e-6):
    quantiles = np.quantile(expected, np.linspace(0, 1, bins + 1))
    quantiles[0], quantiles[-1] = -np.inf, np.inf
    e_pct = np.histogram(expected, bins=quantiles)[0] / len(expected)
    a_pct = np.histogram(actual, bins=quantiles)[0] / len(actual)
    e_pct = np.clip(e_pct, eps, None)
    a_pct = np.clip(a_pct, eps, None)
    return float(np.sum((a_pct - e_pct) * np.log(a_pct / e_pct)))

rng = np.random.default_rng(0)
reference = rng.normal(0, 1, 10_000)
production = rng.normal(0.4, 1.2, 10_000)   # shifted distribution
print(round(psi(reference, production), 3))
```

**Output** (illustrative; exact value depends on the random generator and NumPy version)

```text
0.19
```

A complementary check is the two-sample **Kolmogorov–Smirnov statistic**, the maximum distance between two empirical cumulative distribution functions:

$$D_{n,m} = \sup_x \left| F_{1,n}(x) - F_{2,m}(x) \right|$$

```python
from scipy.stats import ks_2samp
stat, p_value = ks_2samp(reference, production)
print(stat, p_value)
```

#### Example 5: Model Card Template

```yaml
# model_card.yaml
model:
  name: churn-classifier
  version: 4
  owner: customer-analytics@example.org
  risk_tier: medium
intended_use:
  primary: Prioritize retention outreach for subscription customers
  out_of_scope:
    - Automated contract termination
    - Pricing decisions affecting individuals without human review
data:
  training_dataset: churn_v3
  time_range: 2024-01 to 2025-12
  known_gaps: Limited records for customers under 6 months tenure
evaluation:
  overall: {auc: 0.84, f1: 0.71}
  slices:
    - {name: age_under_25, auc: 0.80}
    - {name: age_over_65, auc: 0.78}
  fairness:
    demographic_parity_difference: 0.06
    equalized_odds_difference: 0.08
limitations:
  - Performance degrades for newly launched products
oversight:
  human_in_loop: true
  review_cadence: quarterly
sustainability:
  training_energy_kwh: 3.2
  estimated_emissions_kgco2e: 1.1
  region: low-carbon-grid-region
retirement_criteria:
  - AUC below 0.75 for two consecutive monitoring windows
```

---

### Deployment Strategies

| Strategy | How It Works | Best For | Trade-off |
| --- | --- | --- | --- |
| **Shadow** | New model receives live traffic but its outputs are logged, not used | Safe validation of behavior | Doubles inference compute |
| **Canary** | Small percentage of traffic routed to new model, gradually increased | Detecting regressions early | Needs good monitoring and routing |
| **Blue/Green** | Two full environments, traffic switched at once | Instant rollback | Duplicate infrastructure |
| **A/B Test** | Traffic split to compare business outcomes | Measuring causal impact | Requires statistical rigor and time |
| **Multi-armed Bandit** | Traffic allocation adapts based on observed rewards | Fast optimization | More complex to audit |
| **Batch Scoring** | Scheduled bulk predictions | Non-real-time decisions | Staleness between runs |
| **Edge/On-device** | Model runs near the user or sensor | Latency, privacy, bandwidth | Hardware limits, update logistics |

---

### Monitoring in Depth

#### Drift Taxonomy

- **Data drift (covariate shift):** the distribution of inputs $P(X)$ changes.
- **Label drift (prior shift):** the distribution of outcomes $P(Y)$ changes.
- **Concept drift:** the relationship $P(Y \mid X)$ changes, so the same inputs now imply different outcomes.
- **Upstream data change:** a schema, unit, or pipeline change in a source system.
- **Feedback loops:** model outputs influence the future data used to retrain it.

#### Monitoring Signals

| Category | Examples | Notes |
| --- | --- | --- |
| **System** | Latency percentiles, error rate, CPU/GPU/memory | Standard SRE practice |
| **Data quality** | Null rate, out-of-range values, schema violations | Often the earliest warning |
| **Drift** | PSI, KS test, Jensen–Shannon divergence | Per feature and per prediction score |
| **Performance** | Accuracy, precision/recall, calibration | Needs ground truth, which may arrive with delay |
| **Proxy metrics** | Prediction distribution, confidence, override rate | Useful when labels are delayed |
| **Fairness** | Subgroup error rates, selection rates | Requires access to appropriate attributes under privacy rules |
| **Business** | Conversion, cost saved, complaints | Connects model health to value |
| **Cost and carbon** | Compute hours, kWh, estimated emissions | Supports sustainability targets |

When ground-truth labels are delayed, use proxy signals and drift metrics as leading indicators, then confirm with true performance when labels arrive.

---

### Responsible AI Controls Across the Lifecycle

Responsible AI principles are most effective when each lifecycle stage has a defined control, owner, and evidence artifact.

| Stage | Responsible AI Control | Evidence Artifact |
| --- | --- | --- |
| Problem framing | Impact and risk assessment, legal and ethical review, use-case approval | Risk register, approval record |
| Data | Consent and provenance checks, representativeness analysis, privacy-enhancing techniques | Datasheet for datasets, lineage records |
| Features | Review for proxies of protected attributes, leakage checks | Feature documentation |
| Training | Reproducible runs, bias-aware training or mitigation where needed | Experiment logs |
| Evaluation | Slice-based accuracy, fairness metrics, explainability, robustness and security testing | Evaluation report, model card |
| Release | Human approval for higher risk tiers, policy-as-code gates | Signed approval, registry stage history |
| Deployment | Human oversight design, user disclosure, appeal/override mechanism | Operational runbook |
| Monitoring | Drift, fairness, and incident tracking | Dashboards, incident log |
| Retirement | Decommissioning criteria, data deletion and archival | Retirement record |

#### Common Fairness Metrics

For a binary prediction $\hat{Y}$, outcome $Y$, and a group attribute $A$ with groups $a$ and $b$:

**Demographic parity difference**

$$DPD = \left| P(\hat{Y}=1 \mid A=a) - P(\hat{Y}=1 \mid A=b) \right|$$

**Equal opportunity difference** (difference in true positive rates)

$$EOD = \left| P(\hat{Y}=1 \mid Y=1, A=a) - P(\hat{Y}=1 \mid Y=1, A=b) \right|$$

Different fairness definitions can be mutually incompatible in the same system when base rates differ between groups, so the chosen metric should reflect the context and be documented with justification.

```python
from fairlearn.metrics import demographic_parity_difference, equalized_odds_difference

dpd = demographic_parity_difference(y_test, preds, sensitive_features=A_test)
eod = equalized_odds_difference(y_test, preds, sensitive_features=A_test)
print({"dpd": round(dpd, 3), "eod": round(eod, 3)})
```

**Output** (illustrative)

```text
{'dpd': 0.062, 'eod': 0.081}
```

#### Policy-as-Code

Express governance rules as automated checks so they are enforced consistently:

```python
RISK_POLICY = {
    "low":    {"human_approval": False, "max_dpd": 0.15, "model_card": True},
    "medium": {"human_approval": True,  "max_dpd": 0.10, "model_card": True},
    "high":   {"human_approval": True,  "max_dpd": 0.05, "model_card": True,
               "external_audit": True},
}

def can_promote(model_meta):
    policy = RISK_POLICY[model_meta["risk_tier"]]
    if policy["model_card"] and not model_meta.get("model_card_uri"):
        return False, "Missing model card"
    if model_meta["metrics"]["dpd"] > policy["max_dpd"]:
        return False, "Fairness threshold exceeded"
    if policy["human_approval"] and not model_meta.get("approved_by"):
        return False, "Missing human approval"
    return True, "OK"
```

---

### Sustainability and Green MLOps

ML consumes energy during **data processing, training, hyperparameter search, inference, and storage**. Over a model's life, inference at scale can exceed training in total energy. [Inference: the balance depends heavily on the model and traffic volume.]

#### Estimating Emissions

Energy use is approximately

$$E_{kWh} = \frac{P_{W} \times t_{h} \times PUE}{1000}$$

where $P_W$ is average hardware power draw in watts, $t_h$ is runtime in hours, and $PUE$ (Power Usage Effectiveness) is the data center overhead factor. Emissions are then

$$CO_2e = E_{kWh} \times CI$$

where $CI$ is the carbon intensity of the electricity grid, in kg CO₂e per kWh, for the time and region of the workload.

**Worked example:** a training job draws an average of 300 W for 10 hours in a data center with $PUE = 1.2$ on a grid with $CI = 0.4$ kg CO₂e/kWh.

$$E_{kWh} = \frac{300 \times 10 \times 1.2}{1000} = 3.6 \text{ kWh}$$



$$CO_2e = 3.6 \times 0.4 = 1.44 \text{ kg CO}_2\text{e}$$

#### Measuring with CodeCarbon

```python
from codecarbon import EmissionsTracker

tracker = EmissionsTracker(project_name="churn-training", output_dir="reports")
tracker.start()
try:
    train_model()          # your training function
finally:
    emissions_kg = tracker.stop()
print(f"Estimated emissions: {emissions_kg:.4f} kg CO2e")
```

Measured values depend on hardware counters, location data, and library version, so treat them as estimates rather than exact figures.

#### Green MLOps Practices

| Lifecycle Stage | Practice |
| --- | --- |
| Framing | Question whether ML is necessary. Prefer simpler methods where adequate. |
| Data | Deduplicate and sample intelligently, since larger datasets are not always better. Remove unused data to reduce storage. |
| Development | Start from baselines, use early stopping, prefer efficient hyperparameter search (e.g., Bayesian optimization) over exhaustive grid search. |
| Model choice | Use smaller or distilled models, transfer learning, quantization, and pruning where accuracy is acceptable. |
| Pipelines | Cache intermediate artifacts and rerun only changed stages. |
| Scheduling | Run flexible jobs in lower-carbon regions or times where possible. |
| Serving | Right-size infrastructure, autoscale, batch requests, cache repeated predictions. |
| Retraining | Retrain on evidence (drift or performance decay) rather than a fixed aggressive schedule. |
| Reporting | Record energy and emissions in the model card and registry metadata. |
| Hardware lifecycle | Extend hardware life, improve utilization, and consider embodied carbon. |

**Trade-off note:** efficiency measures can reduce accuracy or increase engineering effort. Decide using explicit thresholds, for example "accept up to 1 percentage point of AUC loss for a 50% energy reduction," and document the decision.

---

### Roles and Responsibilities

| Role | Primary Responsibilities |
| --- | --- |
| **Business owner / Product owner** | Defines value, accepts risk, owns outcomes |
| **Data engineer** | Pipelines, data quality, lineage |
| **Data scientist / ML engineer** | Experimentation, training, evaluation, model packaging |
| **MLOps / Platform engineer** | CI/CD, orchestration, infrastructure, tooling |
| **ML reliability / SRE** | Serving reliability, incident response |
| **Risk, compliance, legal** | Policy definition, reviews, audits |
| **Ethics / Responsible AI lead** | Fairness and transparency standards, review boards |
| **Security** | Threat modeling, secrets, supply-chain controls |
| **Sustainability lead** | Energy and carbon targets, reporting |

Many organizations use a platform team that provides paved-road templates so product teams get compliant defaults without building their own tooling.

---

### Measuring MLOps Performance

Adapt delivery and reliability metrics from DevOps research to ML:

| Metric | Meaning |
| --- | --- |
| Deployment frequency | How often models or pipelines reach production |
| Lead time for changes | Time from committed change (code, data, or parameters) to production |
| Change failure rate | Share of releases causing incidents or rollbacks |
| Mean time to detect / recover | Speed of noticing and fixing degradation |
| Retraining cycle time | Time from drift alert to deployed replacement |
| Reproducibility rate | Share of production models rebuildable from recorded inputs |
| Model coverage | Share of production models with cards, monitoring, and an owner |
| Cost per 1,000 predictions | Unit serving cost |
| Energy per 1,000 predictions | Unit environmental cost |
| Gate pass rate | Share of candidates passing performance and fairness gates |

---

### Common Pitfalls and Anti-Patterns

| Anti-Pattern | Consequence | Remedy |
| --- | --- | --- |
| Notebook-to-production copy/paste | Irreproducible, brittle deployments | Modular code, pipelines, CI |
| Training-serving skew | Production accuracy below offline results | Shared feature logic, feature store |
| No data versioning | Cannot reproduce or audit | Dataset versioning and lineage |
| Data leakage | Inflated offline metrics | Point-in-time joins, careful splits |
| Monitoring only infrastructure | Silent model decay | Add drift, quality, and performance monitoring |
| Retraining without validation | Automated regressions or bias | Evaluation and fairness gates on every candidate |
| Governance as a late-stage review | Delays and missed risks | Embed controls in the pipeline |
| Unbounded experimentation | High cost and emissions | Budgets, early stopping, efficient search |
| Orphaned models | Unowned risk and cost | Registry with owners and retirement criteria |
| Over-engineering early | Wasted effort for low-value models | Match MLOps rigor to the model's risk and value tier |

---

### Implementation Roadmap

1. **Assess** current maturity across data, development, deployment, operations, governance, and sustainability.
2. **Inventory** all models, owners, risk tiers, data sources, and costs.
3. **Standardize** on version control, experiment tracking, and a model registry.
4. **Automate** the training pipeline with data validation and evaluation gates.
5. **Introduce CI/CD** with progressive delivery and rollback.
6. **Instrument** monitoring for drift, performance, fairness, cost, and carbon.
7. **Codify governance** through model cards, approval workflows, and policy-as-code.
8. **Scale** through a shared platform, templates, and training for teams.
9. **Review** metrics regularly and iterate on gates and thresholds.

---

### Practitioner Checklist

- [ ] Business objective, KPI, and risk tier documented
- [ ] Data sources, consent basis, and lineage recorded
- [ ] Datasets, code, parameters, and environments versioned
- [ ] Automated data validation in the pipeline
- [ ] Training-serving feature consistency ensured
- [ ] Experiments tracked and reproducible
- [ ] Slice-based and fairness evaluation completed
- [ ] Release gates enforced automatically
- [ ] Model registered with card, owner, and approval status
- [ ] Progressive deployment and tested rollback
- [ ] Monitoring for drift, performance, fairness, cost, and carbon
- [ ] Retraining triggers and retirement criteria defined
- [ ] Incident response and escalation path documented
- [ ] Energy and emissions estimates recorded

---

**Conclusion**

The machine learning lifecycle describes what must happen to deliver trustworthy ML, and MLOps describes how to make it repeatable, observable, and governed. Digital maturity in AI is reflected in how consistently an organization versions its assets, automates its pipelines, monitors production behavior, and embeds fairness, accountability, and environmental awareness directly into delivery workflows. Specific thresholds, tool choices, and maturity definitions vary by organization, industry, and regulation, so adapt the patterns here to your own risk profile and context.

**Related Topics**

- Data versioning, lineage, and data contracts
- Feature stores and training-serving skew
- Model registries and release governance
- Drift detection methods and monitoring design
- Model cards, datasheets, and AI documentation standards
- AI risk management frameworks and regulatory compliance
- Fairness metrics, bias mitigation, and explainability techniques
- LLMOps and GenAI operations (prompt management, evaluation, guardrails)
- Green AI, carbon-aware computing, and energy-efficient model design
- AI incident response and post-incident review
- FinOps for ML workloads
- Platform engineering for ML