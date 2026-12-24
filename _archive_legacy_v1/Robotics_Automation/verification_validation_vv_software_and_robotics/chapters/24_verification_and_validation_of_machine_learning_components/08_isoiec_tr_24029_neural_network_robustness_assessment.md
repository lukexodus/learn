## ISO/IEC TR 24029 Neural Network Robustness Assessment


### Overview

**ISO/IEC TR 24029** is a multi-part family of documents from ISO/IEC JTC 1/SC 42 (Artificial Intelligence) titled *Artificial intelligence (AI) — Assessment of the robustness of neural networks*. It gives a structured way to define, assess, document, and manage the robustness of neural networks, and it is one of the few standards that treats robustness as an assessable engineering property rather than an informal aspiration.

Part 1 is a Technical Report (Edition 1, published 2021-03, 31 pages) that provides background about existing methods to assess the robustness of neural networks. Part 2 (published 2023-08, 23 pages) provides a methodology for the use of formal methods to assess robustness properties, focusing on how to select, apply and manage formal methods to prove robustness properties. Part 3 addresses the methodology for the use of statistical methods to assess robustness properties, focusing on how to select, apply and manage such methods. At the time of the sources consulted, Part 3 was a Draft International Standard in the enquiry phase. [Unverified] The publication status of Part 3 may have changed since; check the ISO catalogue before citing it as published. [ISO/IEC TR 24029-1:2021 - Robustness of neural networks — Part 1: Overview +3](https://www.iso.org/standard/77609.html)

In Verification & Validation (V&V) of software and robotic systems, the family supplies a common vocabulary and a decision framework for choosing between **statistical**, **formal**, and **empirical** evidence of robustness, and for recording that evidence so an assurance argument can rely on it.

**Key Points**

- Part 1 is a **technical report** (informative overview), not a requirements standard. Parts 2 and 3 are methodology documents for applying specific method families. [Inference] Because Part 1 is a technical report, "compliance" with it is generally understood as following its guidance and documenting the rationale, and not as passing a certification test; confirm the normative status of each part in the published text.
- The family does not prescribe a universal pass/fail threshold. Robustness goals, perturbation sets, and acceptance criteria are defined by the assessor for the intended application.
- The documents are focused on neural networks, but the process guidance (define goals, choose methods, record limits) transfers to other ML components.
- Standard texts are copyrighted; this material summarizes concepts and does not reproduce clause wording. Consult the published documents for authoritative wording and clause numbering.

---

### Structure of the Document Family

| Part | Title Focus | Status (as found in sources) | Role |
| --- | --- | --- | --- |
| **ISO/IEC TR 24029-1:2021** | Overview | Published, Technical Report | Background on robustness concepts, assessment workflow, and the three method classes |
| **ISO/IEC 24029-2:2023** | Methodology for the use of formal methods | Published, International Standard | How to select, apply, and manage formal methods to prove robustness properties |
| **ISO/IEC 24029-3** | Methodology for the use of statistical methods | Under development (DIS stage in sources) | How to select, apply, and manage statistical methods to assess robustness properties |

Part 1 (2021) provides background on existing robustness assessment methods, Part 2 (2023) specifies methodology for formal methods to prove robustness properties, and Part 3 covers statistical approaches and was still in progress. [Aisecurityandsafety](https://aisecurityandsafety.org/en/frameworks/iso-iec-24029/)

```mermaid
flowchart TD
    A[ISO/IEC TR 24029 family] --> B[Part 1: Overview<br/>concepts, workflow, method classes]
    A --> C[Part 2: Formal methods<br/>proving robustness properties]
    A --> D[Part 3: Statistical methods<br/>assessing robustness statistically]

    B --> B1[Statistical methods]
    B --> B2[Formal methods]
    B --> B3[Empirical methods]

    B1 -.detailed in.-> D
    B2 -.detailed in.-> C
    B3 --> E[Testing, simulation, field data,<br/>adversarial and stress tests]
```

---

### Definition of Robustness

Robustness, as characterized in Part 1, is the ability of a system to maintain its intended level of performance even when exposed to challenges such as unexpected inputs, adversarial attacks, or environmental changes. Three ideas make this definition operational for V&V: [Nemko Group AS](https://digital.nemko.com/standards/iso-iec-tr-24029)

1. **Intended level of performance** is a *requirement*: there must be a stated metric (accuracy, recall, localization error, control cost) and a stated acceptable level.
2. **Challenges** are a *specified set of conditions*: perturbations, shifts, and stressors, each with a defined magnitude and scope.
3. **Maintain** is a *comparison*: performance under challenge versus performance under nominal conditions.

A useful formal reading for a classifier $f$, nominal input $x$, perturbation set $\mathcal{S}(x)$, and performance requirement expressed through a predicate $\Pi$ is:

$$\text{Robust}(f, x, \mathcal{S}) \iff \forall x' \in \mathcal{S}(x): \Pi\big(f(x'), f(x)\big)$$

For a classifier with true label $y$, a common instantiation of $\Pi$ is $f(x') = y$. For regression or control, $\Pi$ can bound output deviation, e.g. $\|f(x') - f(x)\| \le \eta$.

**Relationship to neighboring properties**

| Property | Focus | Relation to Robustness |
| --- | --- | --- |
| **Accuracy / performance** | Correctness on nominal data | Robustness is performance *under challenge* |
| **Reliability** | Consistent behavior over time and conditions | Overlaps; robustness emphasizes perturbation and shift |
| **Resilience** | Recovery after disturbance | Robustness concerns maintaining performance, resilience concerns restoring it |
| **Generalization** | Performance on unseen data from the same distribution | Robustness extends this to perturbed or shifted data |
| **Adversarial robustness** | Worst-case, intentionally crafted perturbations | A subset of robustness under a specific threat model |
| **Safety** | Absence of unacceptable risk | Robustness contributes evidence to a safety argument |
| **Explainability** | Human-understandable reasons for outputs | Supports interpretation of failures; not a substitute for robustness evidence |

A commentary on the report describes it as the robustness-specific layer of the trustworthiness discussion in ISO/IEC TR 24028, covering resilience, reliability and stability under perturbations. [SG Systems Global](https://sgsystemsglobal.com/glossary/iso-iec-tr-24029-1-robustness-of-neural-networks/)

---

### The Robustness Assessment Workflow

The report outlines a structured workflow that begins with stating robustness goals, that is, clearly defining the robustness objectives for the neural network. The workflow can be understood as the following V&V process. [Nemko Group AS](https://digital.nemko.com/standards/iso-iec-tr-24029)

```mermaid
flowchart TD
    A[1. State robustness goals<br/>requirements, metrics, intended use] --> B[2. Characterize the challenges<br/>perturbations, shifts, threat models,<br/>operating conditions]
    B --> C[3. Select assessment methods<br/>statistical, formal, empirical]
    C --> D[4. Apply methods<br/>with defined data, tools, budgets]
    D --> E[5. Interpret results<br/>bounds, coverage, residual risk]
    E --> F{Goals met?}
    F -- No --> G[Mitigate<br/>data, training, architecture,<br/>runtime safeguards]
    G --> D
    F -- Yes --> H[6. Document<br/>assumptions, limits, evidence]
    H --> I[7. Monitor in operation<br/>and reassess on change]
    I --> B
```

**Step details**

| Step | Activity | Typical V&V Artifact |
| --- | --- | --- |
| **State goals** | Translate application risk into measurable robustness requirements | Requirement specification, acceptance criteria |
| **Characterize challenges** | Enumerate perturbations and shifts relevant to the operational domain | Perturbation catalogue, threat model, hazard analysis link |
| **Select methods** | Choose among statistical, formal, and empirical methods based on network size, property, and cost | Method-selection rationale |
| **Apply methods** | Execute tests, proofs, or simulations under controlled configuration | Test protocol, tool versions, seeds |
| **Interpret** | Convert raw outputs into claims with stated confidence or bounds | Robustness report, limitation statement |
| **Document** | Record evidence, limitations, and residual risks | Assurance case fragment |
| **Monitor and reassess** | Repeat after retraining, deployment changes, or drift | Reassessment triggers, drift reports |

**Key Points**

- The guidance stresses that robustness must be evaluated at multiple stages rather than only during development, and that it must be a documented property rather than an assumption. [SG Systems Global](https://sgsystemsglobal.com/glossary/iso-iec-tr-24029-1-robustness-of-neural-networks/)
- Organizations are expected to keep records of perturbation types, test datasets, adversarial methods used, stress-testing strategies, evaluation metrics, limitations and residual risks. This record-keeping requirement is what makes the assessment auditable. [SG Systems Global](https://sgsystemsglobal.com/glossary/iso-iec-tr-24029-1-robustness-of-neural-networks/)
- The workflow is iterative: failed goals feed mitigation, then reassessment.

---

### The Three Classes of Assessment Methods

The report proposes three classes of evaluation methods: statistical methods, which measure system properties against a target threshold ratio; formal methods, which measure performance against sets of fixed metrics; and empirical methods, which assess the system in actual or simulated situations. [arxiv](https://arxiv.org/pdf/2410.17281)

| Aspect | Statistical | Formal | Empirical |
| --- | --- | --- | --- |
| **Core idea** | Estimate the probability that a property holds over a data distribution | Prove that a property holds for *all* inputs in a defined set | Observe behavior in real or simulated operation |
| **Guarantee** | Probabilistic, with confidence bounds | Mathematical (sound) within stated assumptions | None beyond what was observed |
| **Scalability** | High | Limited by network size and property complexity | High, but cost grows with realism |
| **Typical output** | Failure-rate estimate with confidence interval | Verified / falsified with counterexample / unknown | Failure cases, field or simulation metrics |
| **Dependence on data distribution** | Strong | Weak (depends on the specified input set) | Strong (depends on scenarios covered) |
| **Main weakness** | Says little about rare or worst-case inputs | May not scale; specification of the input set is hard | Coverage is unknowable; irreproducible field conditions |
| **Detail in the family** | Part 3 | Part 2 | Discussed in Part 1 |

A commentary observes that statistical robustness assessment is more tractable than formal methods for most organisations. [Inference] This reflects the practical scaling limits of formal verification for large networks; the appropriate mix depends on the criticality of the application and the size of the model. [Euatc](https://euatc.org/wp-content/uploads/2026/04/ATC-ISO-Blog-ISOIEC-TR-24029-What-Neural-Network-Robustness-Standards-Mean-for-the-Language-and-Localisation-Industry.pdf)

#### Complementarity

A defensible assurance argument typically combines all three classes:

- **Formal methods** give strong guarantees on small or safety-critical components, or on selected local properties.
- **Statistical methods** give quantified confidence across the operational distribution.
- **Empirical methods** exercise the full integrated system, including effects that neither of the other two model (sensor pipelines, timing, hardware).

---

### Statistical Methods

Statistical robustness assessment estimates a property such as *"the probability that the network's output remains acceptable under perturbation drawn from distribution $\mathcal{P}$"*.

**Core formulation.** Let $\mathcal{P}$ be a distribution over perturbed inputs (a perturbation model applied to nominal data) and $\Pi$ the acceptance predicate. The target is:

$$p_{\text{rob}} = \Pr_{(x,y)\sim\mathcal{D},\; x' \sim \mathcal{P}(\cdot \mid x)}\left[\Pi\big(f(x'), y\big)\right]$$

and its complement $p_{\text{fail}} = 1 - p_{\text{rob}}$. Given $n$ independent trials with $k$ failures, the point estimate is $\hat p_{\text{fail}} = k/n$, and an exact **Clopper–Pearson** upper confidence bound at level $1-\delta$ is:

$$p_{\text{fail}}^{\text{upper}} = \text{Beta}^{-1}\left(1-\delta;\; k+1,\; n-k\right)$$

```python
import numpy as np
from scipy.stats import beta


def clopper_pearson(k: int, n: int, confidence: float = 0.95):
    """Two-sided exact binomial interval for a failure probability."""
    alpha = 1 - confidence
    lower = 0.0 if k == 0 else beta.ppf(alpha / 2, k, n - k + 1)
    upper = 1.0 if k == n else beta.ppf(1 - alpha / 2, k + 1, n - k)
    return float(lower), float(upper)


def required_samples_zero_failures(target_upper: float, confidence: float = 0.95) -> int:
    """Trials needed with zero observed failures to bound p_fail <= target_upper."""
    return int(np.ceil(np.log(1 - confidence) / np.log(1 - target_upper)))


print(clopper_pearson(k=3, n=2000))
print(required_samples_zero_failures(target_upper=1e-3, confidence=0.95))
```

**Output**

```text
(0.0003093..., 0.0043826...)
2995
```

The interval values are indicative of the binomial computation; the sample-size figure agrees with the "rule of three" ($\approx 3/p$).

**Statistical assessment activities**

- **Perturbation sampling:** draw noise, blur, brightness, occlusion, weather, or sensor-fault perturbations from a specified distribution and severity range.
- **Hypothesis testing:** test whether robust accuracy exceeds a threshold, or whether two model versions differ in robustness, with controlled error rates.
- **Confidence intervals:** report bounds, not only point estimates.
- **Stratified analysis:** report results per class, condition, and severity, not only aggregate averages.
- **Sensitivity analysis:** quantify how outputs vary with input factors (for example, Sobol indices).
- **Extreme-value and rare-event methods:** importance sampling or subset simulation when target failure probabilities are very small.
- **Threshold-ratio evaluation:** compare a measured property with a target ratio, as the report describes for statistical methods.

**Key Points**

- A statistical claim is conditional on the perturbation distribution. If deployment conditions differ from the modeled distribution, the claim no longer applies.
- Independence and representativeness of samples are assumptions that must be justified and recorded.
- Statistical evidence cannot rule out rare, structured failures such as adversarial examples; it should be combined with worst-case testing or formal methods where such failures matter.

---

### Formal Methods

Formal methods aim to **prove** or **refute** a robustness property over an entire input region.

**Typical property (local robustness):** for a network $f$ and input $x_0$ with label $y_0$,

$$\forall x \in \{x : \|x - x_0\|_p \le \epsilon\}: \; \arg\max_k f(x)_k = y_0$$

Outcomes of a formal verifier are typically: **verified** (property holds), **falsified** (a counterexample is returned), or **unknown / timeout** (verifier could not decide). Verification tools are *sound* if "verified" is never wrong under their assumptions; *complete* if they always return verified or falsified given enough resources.

Part 2 focuses on how to select, apply, and manage formal methods to prove robustness properties. The methodology treats the choice of formal technique as a decision that depends on the property, network structure, and available computational budget. [Nemko Group AS](https://digital.nemko.com/standards/iso-iec-tr-24029)[ISO](https://www.iso.org/standard/86901.html)

A survey describes Part 2 as including a further classification of robustness-related properties into stability, sensitivity, relevance, and reachability, with detailed evaluation approaches for each. The following table gives an interpretation of these categories for V&V practice. [arxiv](https://arxiv.org/pdf/2410.17281)

| Property Category | Intuition | Example Question | Example Approach |
| --- | --- | --- | --- |
| **Stability** | Small input change does not change the output decision | Does the predicted class stay constant within an $\ell_\infty$ ball? | Local robustness verification, interval bound propagation |
| **Sensitivity** | How strongly the output responds to input changes | What is the maximum output change per unit input change (Lipschitz-type bound)? | Lipschitz constant estimation, gradient bounds |
| **Relevance** | Which inputs or features contribute to the output | Which input features must change to alter the output? | Attribution, feature-subset verification |
| **Reachability** | Which outputs can be produced from an input set | Can the output ever enter an unsafe region? | Output-set over-approximation, abstract interpretation |

[Inference] This mapping is an interpretation from the survey's summary; confirm exact definitions against the published text of Part 2.

**Formal technique families**

| Family | Idea | Trade-off |
| --- | --- | --- |
| **Abstract interpretation / bound propagation** (interval, zonotope, DeepPoly, CROWN) | Over-approximate the set of reachable activations layer by layer | Fast and sound but incomplete; bounds can be loose |
| **SMT-based verification** (e.g., Reluplex, Marabou) | Encode network and property as constraints and solve | Complete for piecewise-linear networks; limited scalability |
| **MILP-based verification** | Encode ReLU networks as mixed-integer programs | Complete, expensive |
| **Branch-and-bound with bound propagation** (e.g., alpha-beta-CROWN family) | Split input or activation domain and bound each part | Scales further than pure SMT or MILP; still bounded by network size |
| **Lipschitz-based certification** | Bound output change from a network-wide Lipschitz constant | Cheap but typically conservative |
| **Randomized smoothing** | Certify a smoothed classifier probabilistically | Scales to large models; certificate is probabilistic, and it applies to the smoothed classifier |

The competitive community around formal verification is illustrated by the 6th International Verification of Neural Networks Competition (VNN-COMP'25). [Nemko Group AS](https://digital.nemko.com/standards/iso-iec-tr-24029)

**Example: interval bound propagation for a local robustness proof**

```python
import numpy as np


def ibp_linear(lower, upper, W, b):
    mu, r = (upper + lower) / 2, (upper - lower) / 2
    mu_out = mu @ W.T + b
    r_out = r @ np.abs(W).T
    return mu_out - r_out, mu_out + r_out


def ibp_relu(lower, upper):
    return np.maximum(lower, 0.0), np.maximum(upper, 0.0)


def verify_local_robustness(layers, x0, y0, eps):
    """layers: list of ('linear', W, b) or ('relu',). Returns True only if provably robust."""
    lo, hi = x0 - eps, x0 + eps
    for layer in layers:
        if layer[0] == "linear":
            lo, hi = ibp_linear(lo, hi, layer[1], layer[2])
        else:
            lo, hi = ibp_relu(lo, hi)
    other_hi = np.delete(hi, y0)
    return bool(lo[y0] > other_hi.max())   # True => verified; False => unknown (not necessarily unsafe)
```

A `False` result means *not verified*, which is different from *falsified*. Recording this distinction is part of interpreting formal results correctly.

**Managing formal methods (methodology concerns)**

- **Specification:** the property and input region must be stated precisely, including numeric precision assumptions.
- **Numerical soundness:** floating-point behavior can invalidate a proof if the verifier assumes exact real arithmetic. The published Part 2 references IEEE 754 floating-point arithmetic among its normative-related documents, reflecting this concern. [GlobalSpec](https://standards.globalspec.com/std/14619346/iso-iec-24029-2)
- **Model fidelity:** the verified model must be the deployed model (same weights, same quantization, same preprocessing).
- **Tool qualification:** the verifier itself is software; its assumptions, version, and soundness evidence should be recorded.
- **Resource management:** timeouts and unknown results must be handled in the assurance argument, not silently discarded.

---

### Empirical Methods

Empirical methods assess behavior in real or simulated conditions. They cover the parts of robustness that are hard to specify mathematically.

| Activity | Description |
| --- | --- |
| **Adversarial testing** | Search for worst-case perturbations using PGD, C&W, AutoAttack, black-box attacks |
| **Corruption and shift benchmarking** | Apply standardized corruptions (noise, blur, weather, compression) at multiple severities |
| **Stress testing** | Drive inputs to boundary or extreme conditions |
| **Simulation-based scenario testing** | Vary scenario parameters in a simulator and record safety metrics |
| **Hardware-in-the-loop and field trials** | Exercise the integrated system with real sensors and timing |
| **Metamorphic testing** | Apply input transformations with known expected output relations and check the relation |
| **Back-to-back / differential testing** | Compare behavior across model versions or implementations |
| **Operational monitoring** | Track performance, calibration, and drift after deployment |

**Example: severity sweep report**

```python
import numpy as np


def robustness_profile(model_fn, x, y, corrupt_fn, severities, metric_fn):
    """
    model_fn(x) -> predictions; corrupt_fn(x, s) -> corrupted inputs;
    metric_fn(pred, y) -> scalar performance (e.g., accuracy).
    Returns performance at each severity, including s = 0 for the nominal baseline.
    """
    return {s: float(metric_fn(model_fn(corrupt_fn(x, s)), y)) for s in [0, *severities]}


def accuracy(pred, y):
    return float(np.mean(pred == y))
```

**Key Points**

- Empirical results are **evidence, not proof**. Absence of found failures does not establish robustness.
- Coverage of the scenario space should be reported (which conditions, how many, how chosen) so that gaps are visible.
- Record random seeds, simulator versions, and scenario definitions for reproducibility.

---

### Perturbation and Challenge Taxonomy

A robustness assessment requires an explicit catalogue of challenges. The table below is a practical V&V checklist consistent with the report's emphasis on unexpected inputs, adversarial attacks, and environmental changes.

| Challenge Class | Examples | Applicable Method Classes |
| --- | --- | --- |
| **Natural noise and corruption** | Sensor noise, blur, compression artifacts, quantization | Statistical, empirical |
| **Environmental change** | Lighting, weather, background, seasonal change | Statistical, empirical (simulation) |
| **Geometric and semantic transforms** | Rotation, scaling, viewpoint, occlusion | Statistical, empirical, formal (limited) |
| **Bounded adversarial perturbations** | $\ell_p$-bounded worst-case changes | Formal, empirical (attacks) |
| **Physical adversarial attacks** | Patches, stickers, projected patterns | Empirical |
| **Input faults** | Missing values, out-of-range readings, dropped frames | Statistical, empirical, formal (range specs) |
| **Distribution shift** | New geography, new sensor, new population | Statistical, empirical, monitoring |
| **Novel or unknown inputs** | Unseen object classes, unseen scenarios | Empirical, runtime detection |
| **Implementation and platform effects** | Quantization, pruning, compiler differences, numerical precision | Empirical (back-to-back), formal (precision-aware) |
| **Temporal and system effects** | Latency, jitter, sensor synchronization | Empirical (closed loop) |

---

### Selecting Methods: A Decision Framework

```mermaid
flowchart TD
    A[Robustness goal defined] --> B{Safety-critical property<br/>needs a guarantee?}
    B -- Yes --> C{Network small enough<br/>or property local?}
    C -- Yes --> D[Formal verification<br/>Part 2 methodology]
    C -- No --> E[Incomplete verification or<br/>randomized smoothing<br/>plus statistical and empirical]
    B -- No --> F{Perturbation distribution<br/>well characterized?}
    F -- Yes --> G[Statistical assessment<br/>Part 3 methodology]
    F -- No --> H[Empirical stress and<br/>scenario testing]
    D --> I[Complement with statistical<br/>and empirical evidence]
    E --> I
    G --> J[Add worst-case adversarial<br/>testing where relevant]
    H --> J
    I --> K[Document evidence and limits]
    J --> K
```

| Situation | Suggested Emphasis | Rationale |
| --- | --- | --- |
| Small network in a safety-critical function (e.g., a compact controller) | Formal verification plus empirical validation | A guarantee is feasible and valuable |
| Large perception network (CNN, transformer) | Statistical plus empirical, selective formal or smoothing-based certificates | Complete verification is typically infeasible at scale |
| Threat model includes adaptive adversaries | Empirical adaptive attacks plus certified defenses where possible | Statistical averages do not capture worst cases |
| Well-defined operational noise model | Statistical assessment with confidence bounds | Efficient and directly quantifiable |
| Frequent model updates | Automated statistical and empirical regression suite | Repeatable, low cost |
| Regulated domain requiring traceable evidence | All three with documented rationale | Supports audit and assurance case |

---

### Documentation and Traceability

The guidance expects records of perturbation types, test datasets, adversarial methods used, stress-testing strategies, evaluation metrics, limitations and residual risks. A practical **robustness assessment report** template: [SG Systems Global](https://sgsystemsglobal.com/glossary/iso-iec-tr-24029-1-robustness-of-neural-networks/)

| Section | Contents |
| --- | --- |
| **Scope and intended use** | Component, version, operational design domain, hazards addressed |
| **Robustness goals** | Metrics, thresholds, conditions, rationale from risk analysis |
| **Challenge catalogue** | Perturbation types, ranges, distributions, threat models |
| **Method selection rationale** | Why statistical, formal, empirical (or a mix) were chosen |
| **Data and configuration** | Datasets (with provenance and splits), tools, versions, seeds, hyperparameters |
| **Results** | Metrics with confidence intervals, verified/falsified/unknown counts, failure examples |
| **Limitations and residual risk** | Untested conditions, assumptions, unknown results, coverage gaps |
| **Mitigations** | Data, training, architecture, and runtime measures taken |
| **Reassessment triggers** | Retraining, sensor change, drift thresholds, ODD changes |
| **Traceability** | Links to requirements, hazard log, test cases, and assurance case claims |

**Example: machine-readable assessment record**

```python
from dataclasses import dataclass, field, asdict
import json


@dataclass
class RobustnessEvidence:
    method_class: str          # "statistical" | "formal" | "empirical"
    method: str                # e.g., "PGD-100 x 10 restarts", "alpha-beta-CROWN", "severity sweep"
    property_or_metric: str
    perturbation_set: str
    result: dict
    tool_versions: dict
    seeds: list = field(default_factory=list)
    limitations: list = field(default_factory=list)


record = RobustnessEvidence(
    method_class="statistical",
    method="Monte Carlo corruption sweep, n=3000 per severity",
    property_or_metric="top-1 accuracy >= 0.90",
    perturbation_set="Gaussian noise sigma in [0, 0.1]; brightness scale in [0.5, 1.5]",
    result={"failures": 0, "n": 3000, "p_fail_upper_95": 0.001},
    tool_versions={"python": "3.11", "numpy": "1.26"},
    seeds=[0, 1, 2],
    limitations=["i.i.d. sampling assumed", "no adversarial perturbations covered"],
)
print(json.dumps(asdict(record), indent=2))
```

---

### Relationship to Other Standards and Frameworks

A commentary describes the report as complementing the lifecycle controls in ISO/IEC 23053, the risk methodology in ISO/IEC 23894, the trustworthiness properties in ISO/IEC TR 24028, and the governance expectations in ISO/IEC 42001. The GlobalSpec listing shows that the report references ISO 26262-1 (road vehicles functional safety vocabulary) and is referenced by ISO/IEC TR 29119-11 (guidelines on the testing of AI-based systems), ISO/IEC 22989 (AI concepts and terminology), and ISO/IEC 23894 (AI risk management guidance). [SG Systems Global](https://sgsystemsglobal.com/glossary/iso-iec-tr-24029-1-robustness-of-neural-networks/)[GlobalSpec](https://standards.globalspec.com/standards/detail?docId=14370353)

| Standard | Relationship |
| --- | --- |
| **ISO/IEC 22989** | Provides AI terminology used by the robustness documents |
| **ISO/IEC 23053** | Framework for ML-based AI systems; lifecycle context for when robustness is assessed |
| **ISO/IEC 23894** | AI risk management; robustness goals derive from risk assessment |
| **ISO/IEC TR 24028** | AI trustworthiness overview; robustness is one trustworthiness property |
| **ISO/IEC 42001** | AI management system; organizational governance of robustness activities |
| **ISO/IEC 25059** | Quality model for AI systems; includes robustness among quality characteristics |
| **ISO/IEC TR 29119-11** | Testing of AI-based systems; testing practices that support empirical robustness evidence |
| **ISO 26262 / ISO 21448 / ISO/PAS 8800** | Automotive functional safety, SOTIF, and AI safety; robustness evidence feeds safety cases for perception and decision components |
| **ISO/IEC TR 5469** | Functional safety and AI systems; positions ML components within safety lifecycles |
| **IEC 61508** | Generic functional safety; ML components require additional argumentation |

[Unverified] Exact clause-level mappings between the 24029 family and the safety standards above should be confirmed against the current published editions.

**Key Points**

- The 24029 family supplies *robustness-specific evidence*; it does not replace a safety lifecycle standard. The evidence is one input to a safety case built under ISO 26262, ISO 21448, IEC 61508, or a domain equivalent.
- Trustworthiness, risk, and management-system standards define *why* and *who is accountable*; the 24029 family defines *how robustness is assessed*.

---

### Application to Software and Robotic Systems

| Component | Robustness Goal Example | Suggested Evidence Mix |
| --- | --- | --- |
| **Camera-based object detector** | Recall for pedestrians remains at or above target under rain, glare, and blur | Statistical corruption sweeps, adversarial patch testing, simulation scenarios, drift monitoring |
| **LiDAR perception** | Detection stable under point dropout and noise | Statistical perturbation sampling, sensor-fault injection, hardware-in-the-loop |
| **Learned controller (small network)** | Bounded control-output change for bounded state-estimate error | Formal Lipschitz or reachability analysis, closed-loop simulation |
| **State estimator / sensor fusion** | Consistent output under sensor dropout | Fault-injection testing, filter consistency tests, statistical analysis |
| **Anomaly detector / runtime monitor** | Detection rate maintained under shift and adaptive attack | Adaptive adversarial testing, statistical detection curves |
| **Time-series prognostic model in CPS** | Forecast error bounded under disturbances | Disturbance scenario benchmarking, statistical evaluation |
| **Vision-language or language component** | Stable behavior under paraphrase and typo perturbations | Statistical perturbation sweeps, metamorphic tests |

Related work on benchmarking deep learning forecasting in cyber-physical systems introduced a definition of robustness for prognostic models and a benchmarking framework to evaluate robustness under disturbance scenarios. Such benchmarks illustrate how the report's general workflow is specialized to a domain. [arxiv](https://arxiv.org/pdf/2504.03494)

**Example: end-to-end robustness gate in a CI pipeline**

```python
import numpy as np
from scipy.stats import beta


def robustness_gate(failures: int, n: int, max_fail_rate: float, confidence: float = 0.95) -> dict:
    """Pass only if the upper confidence bound on failure probability meets the requirement."""
    upper = 1.0 if failures >= n else float(beta.ppf(confidence, failures + 1, n - failures))
    return {
        "observed_rate": failures / n,
        "upper_bound": upper,
        "requirement": max_fail_rate,
        "passed": upper <= max_fail_rate,
    }


results = robustness_gate(failures=1, n=5000, max_fail_rate=0.002)
print(results)
assert results["passed"], "Robustness requirement not demonstrated at the stated confidence"
```

**Output**

```text
{'observed_rate': 0.0002, 'upper_bound': 0.00095..., 'requirement': 0.002, 'passed': True}
```

The gate demonstrates a bound only under the assumption that test perturbations are independent draws from the specified operational distribution.

---

### Limitations of the Guidance and Practical Considerations

- **Guidance, not prescription.** Commentary on the report raises the question of whether it mandates specific robustness tests; as a technical report it provides principles and background rather than fixed test procedures. [Inference] Users must define acceptance criteria themselves and justify them in the assurance case. [SG Systems Global](https://sgsystemsglobal.com/glossary/iso-iec-tr-24029-1-robustness-of-neural-networks/)
- **Formal methods scale poorly.** Guarantees exist mainly for small or medium models or for local properties. Verified robustness at radius $\epsilon$ says nothing beyond that radius.
- **Statistical methods depend on the perturbation model.** They are only as valid as the assumed distribution and independence.
- **Empirical coverage is unknowable.** No amount of testing proves absence of failures.
- **Robustness trade-offs.** Improving robustness (for example, through adversarial training) can reduce nominal accuracy or increase compute cost; both effects should be measured.
- **Specification gap.** For perception tasks, "acceptable output" is often ambiguous (what counts as a correct bounding box?), which complicates formal properties.
- **Standards evolve.** The status and content of Part 3 were still under development in the sources consulted; behavior of the published edition may differ from draft descriptions.
- **Newer AI paradigms.** Large language and multimodal models raise robustness questions (prompt sensitivity, jailbreaks) that the neural-network-focused methods do not fully address. [Speculation] Future revisions or companion documents may extend the framework toward generative models.

---

### Common Pitfalls

- Declaring a model "robust" without stating the perturbation set, metric, and threshold.
- Reporting a single aggregate robustness number that hides failures in critical conditions.
- Using only weak attacks or only synthetic noise and generalizing to all challenges.
- Treating "unknown" or "timeout" verifier outputs as if they were "verified".
- Verifying a model that differs from the deployed one (different quantization, preprocessing, or weights).
- Ignoring floating-point and implementation effects in formal proofs.
- Omitting confidence intervals or sample sizes from statistical claims.
- Assessing robustness once at release and never after retraining, data change, or drift.
- Failing to record seeds, tool versions, and datasets, which makes evidence irreproducible.
- Confusing following an informative technical report with certification or regulatory conformity.
- Treating robustness evidence as sufficient for safety without linking it to hazards and system-level mitigation.

---

### Conclusion

The ISO/IEC TR 24029 family frames neural network robustness as a documented, goal-driven, multi-method assessment: define robustness goals from the intended use, characterize the challenges the system may face, select statistical, formal, and empirical methods according to the property, model size, and criticality, interpret the results with explicit bounds and limitations, record the evidence, and reassess as the system and its environment change. Part 1 provides the conceptual workflow and method classification, Part 2 the methodology for proving robustness properties with formal methods, and Part 3 (under development in the sources consulted) the methodology for statistical assessment. In software and robotic V&V, this family is best used as the structuring backbone for robustness evidence within a broader safety case, complemented by adversarial testing, uncertainty quantification, out-of-distribution monitoring, and runtime safeguards.

**Related Topics**

- Adversarial testing and adversarial example generation
- Formal verification of neural networks (SMT, MILP, bound propagation, branch-and-bound)
- Randomized smoothing and certified robustness
- Statistical model checking and rare-event estimation
- Out-of-distribution and novelty detection
- Uncertainty quantification for perception and control
- Corruption and distribution-shift benchmarks
- Metamorphic testing of ML components
- ISO/IEC TR 24028 AI trustworthiness
- ISO/IEC 23894 AI risk management
- ISO/IEC 42001 AI management systems
- ISO/IEC TR 29119-11 testing of AI-based systems
- ISO/IEC TR 5469, ISO 26262, and ISO 21448 for safety of AI-enabled systems
- Safety cases and assurance arguments for ML components