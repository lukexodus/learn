## Explainable AI for Industrial Decisions


### Overview

Explainable AI (XAI) is the set of methods, processes, and design practices that make the behavior of machine learning (ML) models understandable to the people who build, operate, audit, and are affected by them. In Cyber-Physical Systems (CPS) and Industry 4.0 settings, model outputs often trigger physical actions: stopping a line, scheduling a repair, rejecting a batch, or changing a setpoint. An unexplained prediction in such an environment is a liability, since an operator cannot verify it, an engineer cannot debug it, and an auditor cannot defend it.

**Key Points**

- Explanations are a requirement of the decision workflow, not a decoration on top of a model.
- Different stakeholders (operators, reliability engineers, quality managers, auditors, data scientists) need different explanation forms.
- No single method is universally correct. Method choice depends on model class, data modality (tabular, time series, image), latency budget, and the decision being supported.
- Explanations describe model behavior, not necessarily physical causation. Treating them as causal is the most common industrial misuse.

### Why Explainability Matters in Industry

| Driver | Industrial Meaning | Example |
| --- | --- | --- |
| Safety and functional safety | Decisions affecting people or equipment must be verifiable | Operator checks why an emergency-stop recommendation was issued |
| Trust and adoption | Operators override or ignore opaque alerts | Maintenance team ignores a "failure imminent" alarm with no reason attached |
| Root-cause analysis | Predictions must point toward actionable physical causes | Alarm attributed to rising bearing temperature rather than a sensor drift |
| Regulation and audit | High-risk AI systems face transparency and documentation obligations | EU AI Act transparency and logging provisions for high-risk systems [Inference: applicability depends on the system's classification and use as a safety component] |
| Model debugging | Detect spurious correlations and data leakage | Model uses a "work order ID" feature that leaks the label |
| Knowledge capture | Learned patterns can validate or challenge engineering assumptions | Model reveals an interaction between humidity and coating defects |

### Stakeholders and Explanation Needs

| Stakeholder | Question | Suitable Explanation Form |
| --- | --- | --- |
| Machine operator | "Why is this alarm firing now?" | Top 3 contributing signals, in plain language, with thresholds |
| Reliability engineer | "Which failure mode is developing?" | Local feature attributions plus trend context |
| Quality manager | "Why was this part rejected?" | Saliency overlay on image, similar historical cases |
| Process engineer | "What can I change to avoid this?" | Counterfactual or what-if analysis on actionable variables |
| Data scientist | "Is the model learning the right thing?" | Global importance, dependence plots, ablation tests |
| Auditor or regulator | "Can the decision be reproduced and justified?" | Versioned explanation logs, model cards, documented validation |

### Taxonomy of Explainability Methods

Explainability methods are classified along several independent axes:

- **Intrinsic vs. post-hoc.** Intrinsic methods use models that are interpretable by construction (linear models, shallow trees, generalized additive models). Post-hoc methods explain an already trained model.
- **Global vs. local.** Global explanations describe overall model behavior across the dataset. Local explanations describe a single prediction.
- **Model-agnostic vs. model-specific.** Model-agnostic methods treat the model as a black box. Model-specific methods exploit its internal structure (tree paths, gradients).
- **Attribution vs. example vs. rule vs. counterfactual.** The explanation can assign credit to features, point to similar cases, state a rule, or describe a minimal change that flips the outcome.

```mermaid
flowchart TD
    A["XAI Methods"] --> B["Intrinsic"]
    A --> C["Post-hoc"]
    B --> B1["Linear / Logistic Models"]
    B --> B2["Decision Trees and Rule Lists"]
    B --> B3["GAMs and Explainable Boosting Machines"]
    B --> B4["Physics-Informed and Grey-Box Models"]
    C --> D["Model-Agnostic"]
    C --> E["Model-Specific"]
    D --> D1["Permutation Importance"]
    D --> D2["PDP / ICE / ALE"]
    D --> D3["LIME"]
    D --> D4["Kernel SHAP"]
    D --> D5["Counterfactuals and Anchors"]
    D --> D6["Global Surrogates"]
    E --> E1["Tree SHAP"]
    E --> E2["Integrated Gradients"]
    E --> E3["Grad-CAM"]
    E --> E4["Attention Inspection"]
```

### Intrinsically Interpretable Models

When accuracy requirements allow, interpretable models are preferred for high-stakes industrial decisions because the explanation is the model itself.

- **Linear and logistic regression.** Coefficients give direct, signed sensitivity. Require standardized features for comparison.
- **Shallow decision trees and rule lists.** Yield "IF vibration > 4.5 mm/s AND temperature > 80 °C THEN inspect" rules that map well to maintenance procedures.
- **Generalized Additive Models (GAMs).** Model $g(E[y]) = \beta_0 + \sum_j f_j(x_j)$, where each shape function $f_j$ can be plotted. Explainable Boosting Machines (EBMs) are a boosted-tree variant of GAMs, optionally with pairwise interaction terms.
- **Grey-box and physics-informed models.** Combine first-principles equations (thermal models, degradation laws) with learned residuals. The physical part is inherently interpretable, and the residual can be explained post-hoc.

[Inference] On many tabular industrial datasets, well-tuned GAM/EBM models reach accuracy comparable to gradient-boosted trees, but this varies by dataset and should be benchmarked per use case.

### Core Post-hoc Techniques

#### Permutation Feature Importance (Global)

Importance of feature $j$ is the average performance drop when its values are shuffled over $K$ repetitions:

$$PI_j = s - \frac{1}{K}\sum_{k=1}^{K} s_{k,j}$$

where $s$ is the baseline score and $s_{k,j}$ is the score after the $k$-th permutation of feature $j$. It is simple and model-agnostic, but it is misleading for strongly correlated features, because shuffling creates physically impossible combinations (for example, high rpm with zero motor current).

#### Partial Dependence, ICE, and ALE (Global and Local)

Partial dependence for a feature subset $S$ with complement $C$:

$$\hat{f}_S(x_S) = \frac{1}{n}\sum_{i=1}^{n} f\left(x_S, x_C^{(i)}\right)$$

Individual Conditional Expectation (ICE) curves plot the same quantity per instance, revealing heterogeneity that the average hides. Accumulated Local Effects (ALE) plots are more robust than partial dependence when features are correlated, since they average local differences within the observed data distribution.

#### LIME (Local Surrogate)

Local Interpretable Model-agnostic Explanations fit a simple model $g$ in the neighborhood of an instance $x$:

$$\xi(x) = \arg\min_{g \in G}\; \mathcal{L}(f, g, \pi_x) + \Omega(g)$$

where $\pi_x$ is a proximity kernel around $x$ and $\Omega(g)$ penalizes complexity. LIME is fast and flexible, but explanations can vary between runs because of random sampling, and neighborhood definition is a sensitive design choice.

#### SHAP (Shapley-Value Attribution)

SHapley Additive exPlanations assign each feature a contribution based on cooperative game theory. For feature $i$ in feature set $N$ and value function $v$:

$$\phi_i = \sum_{S \subseteq N \setminus \{i\}} \frac{|S|!\,(|N|-|S|-1)!}{|N|!}\left[v(S \cup \{i\}) - v(S)\right]$$

The attributions satisfy local accuracy (efficiency):

$$f(x) = \phi_0 + \sum_{i=1}^{M}\phi_i, \qquad \phi_0 = E[f(X)]$$

Tree SHAP computes exact values for tree ensembles in polynomial time, which makes it the practical default for gradient-boosted models on tabular sensor and process data. Kernel SHAP approximates values for arbitrary models but is considerably more expensive.

**Key Points**

- The choice of background (reference) dataset defines the baseline $\phi_0$. Use data representing normal operation of the relevant machine or product variant.
- Interventional and conditional value functions give different results under feature correlation. The interventional form can evaluate the model on unrealistic feature combinations.
- SHAP values explain the model's output, not the physical system.

#### Integrated Gradients (Deep Networks)

For a differentiable model, attribution of input dimension $i$ relative to baseline $x'$:

$$IG_i(x) = (x_i - x'_i)\int_{0}^{1}\frac{\partial f\left(x' + \alpha(x - x')\right)}{\partial x_i}\,d\alpha$$

Integrated Gradients satisfies completeness: attributions sum to $f(x) - f(x')$. It is suited to 1D-CNN, LSTM, and Transformer models on sensor windows. The baseline matters: an all-zeros baseline may not represent a physically meaningful "normal" signal, so a normal-operation mean window is often a better choice.

#### Grad-CAM and Saliency (Vision Inspection)

Gradient-weighted Class Activation Mapping produces a heatmap over an image highlighting regions that drove a class score. In visual quality inspection (surface defects, weld seams, PCB solder joints), overlays let inspectors confirm whether the model focused on the defect or on an artifact such as a fixture edge or lighting gradient.

#### Counterfactual Explanations

A counterfactual answers "what minimal change would alter the decision?":

$$x' = \arg\min_{x'}\; \lambda\,\big(f(x') - y'\big)^2 + d(x, x') \quad \text{subject to } x' \in \mathcal{A}$$

where $y'$ is the desired outcome, $d$ is a distance (often scaled $L_1$ for sparsity), and $\mathcal{A}$ is the set of feasible and actionable states. In industry the constraint set is essential, because a counterfactual that asks to "reduce vibration" is useless if vibration is a symptom rather than a controllable variable. Actionable variables are typically setpoints, maintenance timing, and schedules.

#### Global Surrogates and Rules

Train an interpretable model (a shallow tree) to mimic a black-box model's predictions on a representative sample. Report fidelity, the agreement between surrogate and black box (for example $R^2$ or accuracy relative to the black box's outputs), and never present the surrogate's rules as the model's true logic when fidelity is low.

### Method Selection Guide

| Method | Scope | Model Access | Typical Industrial Use | Main Caveat |
| --- | --- | --- | --- | --- |
| Permutation importance | Global | Black box | Sensor/feature pruning | Correlated features |
| PDP / ICE / ALE | Global/Local | Black box | Process window analysis | PDP assumes independence |
| LIME | Local | Black box | Quick operator-facing reasons | Instability, neighborhood choice |
| Tree SHAP | Local + Global | Tree models | Predictive maintenance, quality prediction | Correlation handling |
| Kernel SHAP | Local + Global | Black box | Non-tree models | Computational cost |
| Integrated Gradients | Local | Differentiable | Sensor-window deep models | Baseline selection |
| Grad-CAM | Local | CNN | Visual inspection | Coarse resolution |
| Counterfactuals | Local | Black box | "What should I change?" | Feasibility constraints |
| Rule lists / trees | Global | Intrinsic | Safety-relevant logic | Accuracy ceiling |

### Explainable Decision Pipeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 300" width="100%" role="img" aria-label="Explainable industrial decision pipeline">
<rect x="0" y="0" width="960" height="300" fill="#ffffff" />
<text x="480" y="30" text-anchor="middle" font-family="sans-serif" font-size="18" font-weight="bold" fill="#222222">Explainable Industrial Decision Pipeline (svg_diagram)</text>
<rect x="20" y="80" width="120" height="70" rx="8" fill="#dbeafe" stroke="#1d4ed8" />
<text x="80" y="110" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Sensors / PLC</text>
<text x="80" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">OPC UA / MQTT</text>
<rect x="175" y="80" width="120" height="70" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="235" y="110" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Feature</text>
<text x="235" y="128" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Pipeline</text>
<rect x="330" y="80" width="120" height="70" rx="8" fill="#fef9c3" stroke="#a16207" />
<text x="390" y="110" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">ML Model</text>
<text x="390" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">prediction + score</text>
<rect x="485" y="80" width="120" height="70" rx="8" fill="#fce7f3" stroke="#be185d" />
<text x="545" y="110" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Explainer</text>
<text x="545" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">SHAP / IG / CF</text>
<rect x="640" y="80" width="120" height="70" rx="8" fill="#ede9fe" stroke="#6d28d9" />
<text x="700" y="110" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Operator UI</text>
<text x="700" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">reasons + context</text>
<rect x="795" y="80" width="140" height="70" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="865" y="110" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Action + Feedback</text>
<text x="865" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">accept / override</text>
<line x1="140" y1="115" x2="173" y2="115" stroke="#555555" stroke-width="2" marker-end="url(#arrow)" />
<line x1="295" y1="115" x2="328" y2="115" stroke="#555555" stroke-width="2" marker-end="url(#arrow)" />
<line x1="450" y1="115" x2="483" y2="115" stroke="#555555" stroke-width="2" marker-end="url(#arrow)" />
<line x1="605" y1="115" x2="638" y2="115" stroke="#555555" stroke-width="2" marker-end="url(#arrow)" />
<line x1="760" y1="115" x2="793" y2="115" stroke="#555555" stroke-width="2" marker-end="url(#arrow)" />
<rect x="330" y="210" width="430" height="50" rx="8" fill="#f3f4f6" stroke="#6b7280" />
<text x="545" y="233" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111111">Audit Log: model version, inputs, explanation, operator action</text>
<text x="545" y="250" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">reproducibility, compliance, retraining signal</text>
<line x1="390" y1="150" x2="390" y2="208" stroke="#555555" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arrow)" />
<line x1="545" y1="150" x2="545" y2="208" stroke="#555555" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arrow)" />
<line x1="865" y1="150" x2="865" y2="235" stroke="#555555" stroke-width="1.5" stroke-dasharray="5,4" />
<line x1="865" y1="235" x2="762" y2="235" stroke="#555555" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arrow)" />
</svg>

### Industrial Use Cases

#### Predictive Maintenance and Remaining Useful Life

A model predicts failure probability or Remaining Useful Life (RUL), the estimated operating time before failure. Explanations map attributions to failure modes. For example, high attribution on the vibration spectrum band near a bearing defect frequency points to a bearing fault, while attribution on current harmonics might point to a rotor or electrical fault. Presenting attribution as a time-aligned trend (when each signal began contributing) is typically more useful than a single bar chart.

#### Anomaly Detection

Unsupervised detectors (autoencoders, isolation forests) flag deviations without labels. Explanations often use per-feature reconstruction error or SHAP applied to the anomaly score, answering "which signals deviate from normal and by how much."

#### Visual Quality Inspection

CNN classifiers decide pass/fail on parts. Heatmaps verify that the model attends to the defect region. Systematic attention to a background feature is an indicator of a shortcut and should block deployment.

#### Process Optimization and Control Recommendations

Models recommending setpoint changes should expose the expected effect, uncertainty, and constraints. Counterfactual-style output ("lowering zone-2 temperature by 4 °C is predicted to reduce defect probability from 0.31 to 0.12") is directly actionable, provided it stays within validated operating limits.

#### Production Scheduling and Resource Allocation

Optimization and reinforcement-learning-based schedulers benefit from explanations of why a job was prioritized, reported as the binding constraints or reward terms that drove the decision.

### Practical Implementation: Predictive Maintenance with SHAP

**Example**

The following example trains a gradient-boosted classifier on synthetic spindle sensor data and explains predictions globally and locally. Behavior and plot APIs may vary across library versions.

```python
import numpy as np
import pandas as pd
import shap
import xgboost as xgb
from sklearn.model_selection import train_test_split
from sklearn.metrics import roc_auc_score

rng = np.random.default_rng(42)
n = 6000

df = pd.DataFrame({
    "vibration_rms_mm_s":  rng.gamma(4.0, 0.8, n),
    "bearing_temp_c":      rng.normal(65, 8, n),
    "motor_current_a":     rng.normal(12, 2, n),
    "spindle_rpm":         rng.normal(3000, 250, n),
    "hours_since_service": rng.uniform(0, 2000, n),
})

# Synthetic ground truth: failure risk driven by vibration, temperature, service age
logit = (0.9 * (df["vibration_rms_mm_s"] - 3.2)
         + 0.08 * (df["bearing_temp_c"] - 65)
         + 0.0012 * (df["hours_since_service"] - 1000)
         - 2.0)
p_fail = 1.0 / (1.0 + np.exp(-logit))
df["failure_48h"] = rng.binomial(1, p_fail)

X = df.drop(columns="failure_48h")
y = df["failure_48h"]
X_train, X_test, y_train, y_test = train_test_split(
    X, y, test_size=0.25, random_state=0, stratify=y
)

model = xgb.XGBClassifier(
    n_estimators=300, max_depth=4, learning_rate=0.05,
    subsample=0.9, colsample_bytree=0.9, eval_metric="logloss",
)
model.fit(X_train, y_train)
print("AUC:", round(roc_auc_score(y_test, model.predict_proba(X_test)[:, 1]), 3))

# --- SHAP explanations (Tree SHAP, values are in log-odds space) ---
explainer = shap.TreeExplainer(model)
sv = explainer(X_test)                  # shap.Explanation object

# Global view: mean absolute attribution per feature
shap.plots.bar(sv)

# Local view: why was sample 0 scored the way it was?
shap.plots.waterfall(sv[0])

# Efficiency check: base value + sum of attributions == raw model output
raw = model.predict(X_test.iloc[:1], output_margin=True)[0]
recon = sv.base_values[0] + sv.values[0].sum()
print("additivity gap:", abs(raw - recon))
```

**Output**

Illustrative console output (exact values will differ):

```plaintext
AUC: 0.84
additivity gap: 1.9e-06
```

Illustrative interpretation of one local explanation:

```plaintext
Base value (average log-odds)        : -1.35
vibration_rms_mm_s   = 5.8  -> +1.42
bearing_temp_c       = 79.0 -> +0.61
hours_since_service  = 1650 -> +0.38
motor_current_a      = 12.1 -> +0.02
spindle_rpm          = 3010 -> -0.01
Raw output (log-odds)                :  1.07  -> probability about 0.74
```

Operator-facing text generated from this attribution: "Failure risk 74%. Main drivers: vibration (5.8 mm/s, well above typical), bearing temperature (79 °C), 1,650 h since last service."

#### Converting Attributions to Operator Language

```python
def explain_for_operator(sv_row, feature_units, top_k=3):
    order = np.argsort(-np.abs(sv_row.values))[:top_k]
    parts = []
    for i in order:
        name = sv_row.feature_names[i]
        val = sv_row.data[i]
        direction = "raises" if sv_row.values[i] > 0 else "lowers"
        parts.append(f"{name} = {val:.1f} {feature_units.get(name, '')} {direction} risk")
    return "; ".join(parts)

units = {
    "vibration_rms_mm_s": "mm/s", "bearing_temp_c": "°C",
    "motor_current_a": "A", "spindle_rpm": "rpm", "hours_since_service": "h",
}
print(explain_for_operator(sv[0], units))
```

#### Constrained Counterfactual Search

```python
from itertools import product

def find_counterfactual(model, x, grid, scale, threshold=0.2):
    """Smallest scaled-L1 change over ACTIONABLE features only that
    brings predicted failure probability below `threshold`."""
    cols = list(grid)
    best, best_cost = None, np.inf
    for combo in product(*[grid[c] for c in cols]):
        cand = x.copy()
        for c, v in zip(cols, combo):
            cand[c] = v
        prob = model.predict_proba(pd.DataFrame([cand.values], columns=x.index))[0, 1]
        if prob < threshold:
            cost = sum(abs(cand[c] - x[c]) / scale[c] for c in cols)
            if cost < best_cost:
                best, best_cost = cand, cost
    return best, best_cost

x0 = X_test.iloc[0]
actionable_grid = {
    "hours_since_service": [0.0, 250.0, 500.0, 1000.0, float(x0["hours_since_service"])],
    "bearing_temp_c":      [float(v) for v in np.linspace(55, x0["bearing_temp_c"], 6)],
}
scale = {"hours_since_service": 2000.0, "bearing_temp_c": 30.0}

cf, cost = find_counterfactual(model, x0, actionable_grid, scale, threshold=0.3)
print("Counterfactual found:", cf is not None)
```

Vibration is intentionally excluded from the grid because it is a symptom of the fault, not a variable an operator can set. If no actionable change reaches the threshold, the function returns `None`, and the correct operational message is that the fault requires inspection rather than a parameter tweak.

#### Integrated Gradients for Sensor Windows

```python
import torch
import torch.nn as nn
from captum.attr import IntegratedGradients

class SensorCNN(nn.Module):
    def __init__(self, channels=4):
        super().__init__()
        self.net = nn.Sequential(
            nn.Conv1d(channels, 16, kernel_size=5, padding=2), nn.ReLU(),
            nn.Conv1d(16, 32, kernel_size=5, padding=2), nn.ReLU(),
            nn.AdaptiveAvgPool1d(1), nn.Flatten(), nn.Linear(32, 2),
        )
    def forward(self, x):
        return self.net(x)

model_dl = SensorCNN().eval()
window = torch.randn(1, 4, 256, requires_grad=True)      # batch, channels, time
baseline = torch.zeros_like(window)                       # prefer a normal-operation mean window

ig = IntegratedGradients(model_dl)
attr = ig.attribute(window, baselines=baseline, target=1, n_steps=64)
# attr has shape (1, 4, 256): per-channel, per-timestep contribution to the "fault" logit
channel_importance = attr.abs().sum(dim=2)
print(channel_importance)
```

### Evaluating Explanation Quality

Explanations need validation just as models do.

| Property | Question | Measurement |
| --- | --- | --- |
| Fidelity / faithfulness | Does the explanation reflect what the model actually uses? | Deletion and insertion curves: remove or add top-ranked features and measure the output change |
| Stability | Do similar inputs get similar explanations? | $\max_{x' \in N(x)} \frac{\lVert e(x) - e(x')\rVert}{\lVert x - x'\rVert}$ over a neighborhood $N(x)$ |
| Sparsity / comprehensibility | Can a human digest it? | Number of features shown, operator comprehension tests |
| Plausibility | Does it agree with domain knowledge? | Expert review against known failure mechanisms |
| Actionability | Can the user do something with it? | Fraction of explanations containing controllable variables |
| Consistency across models | Do equally accurate models agree? | Rank correlation of attributions across retrained models |

**Key Points**

- Plausibility is not faithfulness. An explanation can look convincing to an engineer while misrepresenting the model, and a faithful explanation can look surprising because the model learned something unintended.
- Human-grounded evaluation (operator studies measuring decision accuracy and time) is the most relevant test for real deployments.
- Re-evaluate explanations after every retraining, because attribution patterns can shift even when accuracy does not.

### Common Pitfalls and Failure Modes

- **Correlation vs. causation.** High attribution to temperature does not prove temperature causes the failure. A shared upstream cause may drive both. Use causal analysis or designed experiments before recommending interventions.
- **Correlated sensors.** Attribution splits or shifts arbitrarily among redundant sensors. Group correlated features and report group-level attributions.
- **Data leakage and shortcuts.** Explanations frequently expose features like maintenance flags, shift IDs, or timestamps that leak the label.
- **Distribution shift.** Explanations computed on training-like data may not hold for new product variants, aging equipment, or recalibrated sensors. Monitor drift in both inputs and attribution distributions.
- **Manipulability.** Research has shown that LIME and SHAP can be fooled by models that detect the explainer's perturbation samples and behave differently on them. [Inference] This is a practical concern mainly in adversarial or audit contexts, and it argues for combining multiple methods and testing on real held-out data.
- **Explanation overload.** Alarm fatigue worsens when explanations are long. Show the top few contributors with progressive disclosure.
- **False reassurance.** A fluent explanation can raise operator confidence in a wrong prediction. Show uncertainty and out-of-distribution warnings alongside attributions.

### Deployment Architecture in Industry 4.0

```mermaid
flowchart LR
    S["Sensors and PLCs"] --> G["Edge Gateway"]
    G --> I["Edge Inference + Light Explainer"]
    G --> D["Data Platform / Historian"]
    D --> T["Training + Validation"]
    T --> R["Model Registry + Model Card"]
    R --> I
    I --> U["Operator HMI / Dashboard"]
    D --> X["Batch Explainer: global SHAP, drift of attributions"]
    X --> V["Engineering Review Portal"]
    U --> F["Operator Feedback: accept / override / label"]
    F --> D
    I --> L["Audit Log"]
    L --> V
```

Design considerations:

- **Latency budget.** Tree SHAP is typically fast enough for per-prediction edge computation, whereas Kernel SHAP and counterfactual search are usually run centrally or on demand. [Unverified] Exact latency depends on model size, hardware, and library versions, so benchmark on the target device.
- **Precompute vs. on-demand.** Cache global explanations (importance, dependence) and compute local explanations only for alerts above a threshold.
- **Versioning.** Store the model version, explainer version, background dataset identifier, and input snapshot with each explanation to enable reproduction.
- **Digital twin integration.** Link attributions to components in the asset model so that "high vibration contribution" resolves to a specific bearing, line, or station.
- **Human-in-the-loop feedback.** Capture operator accept/override actions with reasons. Overrides are valuable labeled data and evidence of explanation usefulness.
- **Safety separation.** Keep explanation components outside the safety-critical control path. Where ML contributes to safety functions, follow the applicable functional safety process (for example IEC 61508 or ISO 13849) and treat the explanation layer as a diagnostic and support tool unless it is formally validated.

### Governance, Standards, and Documentation

- **Model cards and datasheets.** Document intended use, training data, operating envelope, known limitations, and performance by subgroup (machine, product variant, shift).
- **Regulatory context.** The EU AI Act places transparency, logging, and human-oversight obligations on high-risk AI systems, and the NIST AI Risk Management Framework and ISO/IEC 42001 provide management-system guidance. [Inference] Which obligations apply to a given industrial system depends on its classification, role as a safety component, and jurisdiction, so legal review is advisable.
- **Traceability.** Maintain the chain from data source to model version to explanation to decision to outcome.
- **Operator training.** Train staff on what attributions mean and do not mean, including the correlation-versus-causation limit.

### Design Checklist

1. Identify the decision, the decision maker, and the cost of a wrong or unexplained decision.
2. Prefer an interpretable model if its accuracy meets requirements. Otherwise justify the black box.
3. Select explanation methods that match model class, data modality, and latency budget.
4. Define a physically meaningful background or baseline for attribution methods.
5. Group correlated features and mark actionable versus non-actionable variables.
6. Validate faithfulness and stability quantitatively, and plausibility with domain experts.
7. Present top contributors in operator language, with units, thresholds, and uncertainty.
8. Log explanations with model and data versions for audit.
9. Monitor drift in inputs, predictions, and attributions after deployment.
10. Collect operator feedback and review explanation usefulness periodically.

### Conclusion

**Conclusion**

Explainable AI turns industrial ML from a prediction engine into a decision-support system that operators can verify, engineers can debug, and auditors can defend. Effective practice combines interpretable-by-design models where feasible, carefully chosen post-hoc methods (Tree SHAP, Integrated Gradients, Grad-CAM, constrained counterfactuals), quantitative validation of explanation quality, and an architecture that logs and versions every explanation. The central discipline is to treat explanations as statements about the model, validated against domain knowledge, and never as proof of physical causation.

**Related Topics**

- Predictive maintenance and Remaining Useful Life estimation
- Anomaly detection for multivariate sensor streams
- Causal inference and causal discovery for process data
- Uncertainty quantification and conformal prediction
- Concept drift detection and model monitoring (MLOps)
- Physics-informed neural networks and hybrid modeling
- Human-machine interfaces and alarm management
- Functional safety for ML components (IEC 61508, ISO 13849, ISO/IEC TR 5469)
- AI governance, model cards, and EU AI Act compliance
- Federated and edge learning in industrial settings