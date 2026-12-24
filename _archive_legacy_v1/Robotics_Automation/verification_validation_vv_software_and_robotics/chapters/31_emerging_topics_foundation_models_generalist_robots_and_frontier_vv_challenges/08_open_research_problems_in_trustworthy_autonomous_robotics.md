## Open Research Problems in Trustworthy Autonomous Robotics


### Scope and Definitions

**Trustworthy autonomous robotics** is the study of building robots whose behavior can be justified to stakeholders (operators, regulators, bystanders, insurers) with evidence proportionate to the risk. Trustworthiness is a composite of properties:

| Property | Meaning | Typical evidence |
| --- | --- | --- |
| **Safety** | Absence of unacceptable harm under stated conditions | Hazard analysis, proofs, tests, field data |
| **Robustness** | Acceptable behavior under perturbation, noise, and shift | Perturbation sweeps, certified bounds, OOD tests |
| **Security** | Resistance to adversarial manipulation | Threat models, red-teaming, penetration tests |
| **Reliability / dependability** | Continuity of correct service | Failure-rate estimates, fault injection |
| **Transparency / explainability** | Ability to inspect why the system acted | Logs, interpretable interfaces, causal traces |
| **Accountability** | Ability to attribute responsibility | Audit trails, provenance, versioned assurance cases |
| **Fairness and social acceptability** | Appropriate treatment of and behavior around people | Human studies, domain review |
| **Privacy** | Protection of data captured by sensors | Data governance, minimization |
| **Predictability and legibility** | Humans can anticipate behavior | Human-subject studies |

An **open research problem** in this item means a gap where current methods cannot supply the evidence that a safety argument would require. It does not mean an unimportant topic. Each problem below is stated with (1) why it is hard, (2) what exists, (3) what would count as progress, and (4) how progress could be evaluated.

**Key Points**

- Most open problems arise from one structural fact: **learned components (foundation models, deep policies) have no complete specification, no compositional semantics, and no tractable exhaustive analysis**, yet they are deployed in open-world physical settings.
- Current best practice is **architectural containment** (untrusted learned proposer, small verifiable guard) plus statistical evidence. Many open problems concern how far that strategy can be extended and how to justify its assumptions.
- The problems interact. Progress on specification, for example, changes what verification, monitoring, and assurance can claim.
- Statements about the state of the art in this item are summaries that change quickly. [Inference] Where a claim concerns what is or is not currently achievable, verify it against recent literature and benchmarks.

### Map of the Problem Space

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 940 500" width="940" height="500" font-family="monospace" font-size="12">
<title>Open Problems Map for Trustworthy Autonomous Robotics (svg_diagram)</title>
<text x="470" y="24" text-anchor="middle" font-size="14" font-weight="bold">Open Problems Map for Trustworthy Autonomous Robotics (svg_diagram)</text>
<rect x="20" y="50" width="280" height="90" fill="#eef" stroke="#333" />
<text x="160" y="76" text-anchor="middle" font-weight="bold">A. What to verify</text>
<text x="160" y="98" text-anchor="middle">P1 specification of open-world intent</text>
<text x="160" y="116" text-anchor="middle">P2 operational design domain definition</text>
<text x="160" y="134" text-anchor="middle">P3 social / human-interaction norms</text>
<rect x="330" y="50" width="280" height="90" fill="#ffe9c7" stroke="#333" />
<text x="470" y="76" text-anchor="middle" font-weight="bold">B. How to verify</text>
<text x="470" y="98" text-anchor="middle">P4 scalable formal methods for learned parts</text>
<text x="470" y="116" text-anchor="middle">P5 perception and grounding guarantees</text>
<text x="470" y="134" text-anchor="middle">P6 statistical validation of rare events</text>
<rect x="640" y="50" width="280" height="90" fill="#d8f0d8" stroke="#333" />
<text x="780" y="76" text-anchor="middle" font-weight="bold">C. Evaluation infrastructure</text>
<text x="780" y="98" text-anchor="middle">P7 sim-to-real credibility</text>
<text x="780" y="116" text-anchor="middle">P8 evaluating generalist policies</text>
<text x="780" y="134" text-anchor="middle">P9 benchmarks that resist saturation</text>
<rect x="20" y="190" width="280" height="90" fill="#f8d0d0" stroke="#a00" />
<text x="160" y="216" text-anchor="middle" font-weight="bold">D. Adversaries and failure</text>
<text x="160" y="238" text-anchor="middle">P10 adaptive attacks on FM-driven robots</text>
<text x="160" y="256" text-anchor="middle">P11 hallucination detection guarantees</text>
<text x="160" y="274" text-anchor="middle">P12 uncertainty calibration under shift</text>
<rect x="330" y="190" width="280" height="90" fill="#e6e6fa" stroke="#333" />
<text x="470" y="216" text-anchor="middle" font-weight="bold">E. Architecture and runtime</text>
<text x="470" y="238" text-anchor="middle">P13 runtime assurance for high-dim policies</text>
<text x="470" y="256" text-anchor="middle">P14 compositional assurance, contracts</text>
<text x="470" y="274" text-anchor="middle">P15 learning-enabled adaptation, updates</text>
<rect x="640" y="190" width="280" height="90" fill="#f4f4f4" stroke="#333" />
<text x="780" y="216" text-anchor="middle" font-weight="bold">F. Human and institutional</text>
<text x="780" y="238" text-anchor="middle">P16 human-robot trust calibration</text>
<text x="780" y="256" text-anchor="middle">P17 assurance cases for ML</text>
<text x="780" y="274" text-anchor="middle">P18 standards, regulation, liability</text>
<rect x="20" y="330" width="900" height="60" fill="#fff" stroke="#333" />
<text x="470" y="356" text-anchor="middle">Cross-cutting: multi-robot and fleet effects (P19), lifelong learning and drift (P15),</text>
<text x="470" y="376" text-anchor="middle">energy, latency, compute constraints (P20), security-safety co-assurance (P10, P17)</text>
<rect x="20" y="420" width="900" height="50" fill="#f4f4f4" stroke="#333" />
<text x="470" y="450" text-anchor="middle">Common root: no complete spec + opaque learned components + open-world deployment</text>
<line x1="470" y1="390" x2="470" y2="420" stroke="#333" marker-end="url(#op)" />
</svg>

```mermaid
flowchart TD
    R[Root: opaque learned components + open world + incomplete specification]
    R --> A[Specification problems P1-P3]
    R --> B[Verification method problems P4-P6]
    R --> C[Evaluation infrastructure P7-P9]
    R --> D[Adversaries and failure detection P10-P12]
    R --> E[Architecture and runtime P13-P15]
    R --> F[Human and institutional P16-P18]
    A --> B
    B --> E
    C --> B
    D --> E
    E --> G[Assurance case: P17]
    F --> G
    G --> H[Regulatory acceptance: P18]
```

### A. What to Verify

#### P1. Specifying Intent and Safety in Open-World Tasks

**Problem.** Generalist robots receive open-vocabulary instructions ("tidy the kitchen", "hand me something to cut this"). Correct behavior depends on commonsense, context, and unstated constraints. Formal verification needs a formal property, and none exists for most of what users mean.

**Why hard.**

- Specifications must cover *what not to do* across an unbounded set of side effects (the **frame problem**, **negative side effects**).
- Human intent is ambiguous, context-dependent, and revisable.
- Formal languages (LTL, STL, contracts) express precisely-defined properties, while natural-language safety norms resist formalization.
- Specification errors are silent: a verifier proves the formalized property, not the intended one.

**State of practice.** Hazard-derived requirements enforced by deterministic guards; reviewed libraries of parameterized temporal-logic patterns; language-to-logic translation validated by trace suites and human review; preference and reward learning; constitution- or rule-based constraints for language agents.

**Progress would look like.**

- Validated methods for **specification elicitation and validation** with measurable coverage of hazards.
- Translation from language to formal specification with **verified semantic equivalence** rather than string similarity.
- Methods to detect **specification incompleteness** (unmodeled hazards) from field data and near-misses.
- Formalisms for **side-effect and irreversibility constraints** that scale beyond toy domains.

**Evaluation.** Hazard coverage of the specification set versus an independent hazard analysis; rate of specification defects found in review and in operation; agreement between formal predicates and expert judgments on a labeled scenario suite.

#### P2. Defining and Enforcing the Operational Design Domain (ODD)

**Problem.** Safety claims are conditional on an ODD (environments, objects, users, conditions). For generalist robots the ODD is broad, only partly enumerable, and continuously changing.

**Why hard.**

- ODD membership must be decidable at runtime, but the relevant features (novel objects, unusual lighting, unfamiliar humans) are exactly where perception is least reliable.
- Coverage of a high-dimensional ODD cannot be established by enumeration.
- Boundaries are fuzzy, and the system may drift out of the ODD gradually.

**State of practice.** Attribute-based ODD taxonomies (borrowed from automated driving), OOD detectors, conformal calibration, deterministic ODD checks (speed, geofence, sensor health), coverage metrics over scenario parameters.

**Open questions.** How to define an ODD for a system that is *intended* to generalize; how to quantify "coverage" when scenario space is combinatorial; how to detect out-of-ODD operation with bounded miss rate under shift; how to compose ODDs across modules with different sensitivities.

#### P3. Social, Ethical, and Human-Interaction Norms

**Problem.** Trustworthy behavior around people includes proxemics, politeness, fairness, respect for privacy, and cultural variation. These are hard to specify, measure, or prove.

**Why hard.** Norms vary by culture, context, and individual. Measurement relies on human studies with limited scale and reproducibility. Optimizing a proxy metric (for example minimum distance) can produce behavior that is technically compliant yet uncomfortable or unsafe (freezing in corridors, unpredictable evasive maneuvers).

**Progress would look like.** Empirically grounded, testable norm models; scenario suites with human-subject validation; methods that combine formal safety envelopes with learned social behavior while preserving the envelope's guarantees; auditing methods for disparate performance across user groups.

### B. How to Verify

#### P4. Scalable Formal Verification of Learned Components

**Problem.** Sound verification of neural policies is feasible for small networks and low-dimensional closed loops. Large transformers, diffusion policies, and vision-language-action (VLA) models are beyond current sound methods.

**Why hard.**

- Verification cost grows rapidly with network size, depth, and input dimension.
- Vision inputs make the input set enormous and the property (what counts as "the same image") hard to define.
- Iterative stochastic generation (diffusion sampling, autoregressive decoding) is not a single feedforward function.
- Closed-loop verification compounds over-approximation error (wrapping effect) across time steps.
- Floating-point and deployment-artifact mismatch threatens soundness.

**State of practice.** Bound-propagation and branch-and-bound verifiers for small to medium networks; closed-loop reachability for low-dimensional state-feedback controllers; certificate-based methods (barrier, Lyapunov) with learned candidates and sound checkers; verified training that regularizes toward verifiable networks; decomposition into verified wrapper plus untrusted learned core.

**Open questions.**

- Sound and scalable verification of **modules in the loop of large models** (for example verifying a downstream head or filter conditional on a bounded upstream feature error).
- **Compositional** guarantees that survive interface uncertainty between learned and classical modules.
- **Probabilistic** verification with guarantees that hold for stochastic policies (distributional properties rather than pointwise).
- Verification at the **artifact level** (quantized, compiled, on-device), including rigorous floating-point handling.
- Meaningful specifications on **high-dimensional inputs** (what neighborhood is semantically "the same scene").

**Evaluation.** Verification competitions and benchmarks (verified fraction, tightness versus sampled extremum, wall-clock and memory), scaling curves with model size, and rate of unsound results found by independent audits.

#### P5. Perception and Symbol-Grounding Guarantees

**Problem.** Almost every formal argument depends on predicates supplied by perception (`human_near`, `object_id`, `free_space`). Perception is learned, uncertain, and susceptible to shift and attack, so the weakest link often lies at the interface between symbols and sensors.

**Why hard.** Ground truth is unavailable at runtime; error is correlated with difficulty (worst on rare, ambiguous scenes); safety-relevant errors are typically omissions in hard cases; perception errors are correlated across modules sharing a backbone.

**State of practice.** Perception contracts with empirical error bounds; conformal prediction sets that the checker reasons over conservatively; redundant, diverse sensing; runtime monitoring of perception assumptions; multi-view and temporal consistency checks.

**Open questions.** Error bounds that remain valid under distribution shift with **quantified degradation**; **diversity** that is provably or empirically uncorrelated in failure; certified or statistically valid guarantees for open-vocabulary VLM predicates; principled ways to propagate perception uncertainty through planning and verification without becoming useless due to conservatism.

**Evaluation.** Miss rate of safety-relevant predicates with upper confidence bounds on shifted and adversarial subsets; coverage of conformal sets under drift; correlation of failures across redundant channels.

#### P6. Statistical Validation of Rare, High-Severity Events

**Problem.** Demonstrating a failure rate below $\lambda$ with confidence $1-\delta$ from failure-free trials needs roughly

$$n \ge \frac{\ln \delta}{\ln (1-\lambda)}$$

independent trials. For $\lambda = 10^{-7}$ per hour and $\delta = 0.05$, this is on the order of $3\times 10^{7}$ hours of failure-free operation, which is impractical. The requirement gets worse as the system is updated.

**Why hard.**

- Rare events are underrepresented in data and simulators.
- Trials are not i.i.d. when the environment and the robot's own behavior change.
- Distribution of the real deployment is unknown in advance.
- Every software or model update may reset accumulated evidence.

**State of practice.** Importance sampling and cross-entropy methods for rare-event simulation; adaptive stress testing; scenario-based testing with coverage criteria; Bayesian and conservative-prior methods (for example conservative Bayesian inference for reliability claims); prediction-powered inference and other bias-correction methods combining simulation with limited real trials; shadow-mode operation.

**Open questions.** Validated proposal distributions for importance sampling in high-dimensional scenario spaces; **evidence transfer across versions** (how much prior evidence survives a model update); statistically valid claims under **non-stationarity and interaction with adaptive humans**; ways to combine formal guarantees on a guard with statistical evidence on the learned layer into a defensible quantitative bound (see P14).

**Example** (sample-size arithmetic and evidence decay under updates)

```python
import math

def n_required(lmbda: float, delta: float) -> int:
    """Failure-free i.i.d. trials to claim rate <= lmbda with confidence 1-delta."""
    return math.ceil(math.log(delta) / math.log(1.0 - lmbda))

def rule_of_three_upper(n: int) -> float:
    """Approx. 95% upper bound on failure probability after 0 failures in n trials."""
    return 3.0 / n

for lam in (1e-3, 1e-5, 1e-7):
    print(f"lambda={lam:.0e}  n_required(95%)={n_required(lam, 0.05):,}")

# Evidence discounting across versions: keep only a fraction w of prior failure-free trials.
def effective_trials(prior_trials: int, new_trials: int, w: float) -> float:
    return w * prior_trials + new_trials

print(effective_trials(10_000_000, 100_000, w=0.1))   # illustrative discount; choice of w is itself an open problem
```

**Output**

```text
lambda=1e-03  n_required(95%)=2,995
lambda=1e-05  n_required(95%)=299,572
lambda=1e-07  n_required(95%)=29,957,323
1100000.0
```

The value of $w$ has no principled general method, and it is the crux of the evidence-transfer question.

### C. Evaluation Infrastructure

#### P7. Sim-to-Real Credibility

**Problem.** Simulation and learned world models enable scale, but evidence is only as good as their fidelity for the property in question. There is no accepted method for quantifying "credibility" of a simulator (physics, sensors, humans) for a specific safety claim.

**Why hard.** Fidelity is task-relevant and multi-dimensional; contact, deformables, and human behavior are hard to model; learned world models can hallucinate physics and are biased toward success; validation data is scarce for the very regimes that matter (failures).

**State of practice.** Real-to-sim reconstruction; system identification and domain randomization; calibration against real rollouts (including prediction-powered inference); uncertainty-gated learned world models; correlation of simulated and real policy rankings.

**Open questions.** Credibility metrics that predict **claim-specific** error; **validity regions** with measured boundaries; detecting when policies or falsifiers exploit simulator artifacts; qualification of learned simulators as tools in a certification context.

#### P8. Evaluating Generalist Policies

**Problem.** A generalist policy is deployed for tasks not enumerated at design time. Evaluation must cover a task, object, environment, and instruction space that is effectively unbounded, while each real trial is slow and costly.

**Why hard.** Success criteria are task-specific and often subjective; results are sensitive to instructions, initial conditions, embodiment, and calibration; run-to-run variance is high; evaluation environments vary across labs, hampering reproducibility.

**State of practice.** Standardized manipulation suites, real-to-sim evaluation, world-model-based ranking with calibration, VLM-based success detection with human audit, paired A/B evaluation with statistical tests.

**Open questions.** Sampling strategies that estimate **worst-case-relevant** performance and not just averages; metrics that combine success, safety, and side effects; reproducible, low-cost real-world evaluation protocols; validated automated judges for success and safety on generated and real data.

#### P9. Benchmarks That Resist Saturation and Leakage

**Problem.** Static benchmarks saturate, leak into training corpora, and reward overfitting. High benchmark scores do not imply safety in the field.

**Progress would look like.** Procedurally generated, held-out, and refreshed scenario suites; adaptive benchmarking that raises difficulty as the system improves; reporting standards that include budgets, seeds, versions, and intervals; benchmark validity studies that correlate scores with field outcomes.

### D. Adversaries and Failure Detection

#### P10. Robustness to Adaptive Adversaries in FM-Driven Robots

**Problem.** Foundation-model-driven robots inherit prompt-level vulnerabilities and add physical and multimodal attack surfaces (environment text, adversarial patches, sensor spoofing, memory poisoning). Defenses at the model level are routinely bypassed by adaptive attacks.

**Why hard.** The attacker adapts to the defense; the input space is open; harm depends on physical context; text refusal does not imply safe actions; learned defenses share the fragility of the model they protect.

**State of practice.** Architectural containment (deterministic validators, filters, allow-lists, sequence-aware policies, least privilege); channel separation of instructions and data; formal plan verification against grounded specifications; runtime monitors; adaptive red-teaming with budgets.

**Open questions.** Provable or empirically strong **instruction-data separation** in models; attack evaluation that yields **budget-indexed** risk curves accepted in assurance; robust grounding of safety predicates against perception attacks; **safety-security co-analysis** methods that handle attacks as first-class hazard causes; secure supply chains for models, skills, and memory.

#### P11. Hallucination Detection with Usable Guarantees

**Problem.** Embodied hallucinations (phantom or missed objects, false success reports, invalid plans) propagate to actuation. Detectors are probabilistic, degrade under shift, and can share blind spots with the model.

**Open questions.** Detectors with **bounded miss rate** for hazard-linked classes under specified shift; **independent evidence channels** and diversity measures; calibrated confidence for VLA outputs; efficient (single-pass) detectors compatible with real-time loops; scalable ground-truth oracles for field estimation of hallucination rates.

#### P12. Uncertainty Calibration Under Distribution Shift

**Problem.** Conformal, ensemble, and probabilistic methods give useful uncertainty in-distribution but their guarantees weaken under shift, precisely when they are needed.

**Progress would look like.** Uncertainty estimates with **shift-aware coverage guarantees** (adaptive or online conformal methods with monitored coverage), decomposition of epistemic and aleatoric uncertainty that is validated for decisions, and decision rules that stay safe when uncertainty itself is wrong.

### E. Architecture and Runtime

#### P13. Runtime Assurance for High-Dimensional, Generalist Policies

**Problem.** Simplex-style architectures and safety filters (CBFs, reachability, shields) provide strong guarantees when a low-dimensional state and dynamics model are available. Generalist robots have high-dimensional state, contact-rich interaction, partial observability, and human presence.

**Why hard.** Safe sets and barrier functions are hard to construct and verify in high dimensions; unmodeled dynamics and sensing error erode guarantees; conservatism can make the robot unusable; filters can cause deadlock or chattering; learned barrier functions weaken the formal claim unless independently checked.

**State of practice.** CBF-based filters with robustness margins; Hamilton-Jacobi reachability in low dimensions; shielding for discrete abstractions; speed-and-separation monitoring and power-and-force limiting from collaborative-robot standards; learned certificates with sound checkers on restricted classes.

**Open questions.** Scalable construction of **safe sets** for manipulation with humans; **learned but verified** certificates for higher dimensions; safety filters that are **liveness-aware** (avoid deadlock); handling of partial observability with formal guarantees; minimal-conservatism design with quantified trade-offs.

**Example** (quantifying the safety-performance trade-off of a filter; illustrative harness)

```python
from dataclasses import dataclass

@dataclass
class Episode:
    task_success: bool
    intervened_steps: int
    total_steps: int
    violation: bool      # oracle: spec violated at actuator with all guards on

def summarize(eps: list[Episode]) -> dict:
    n = len(eps)
    return {
        "violation_rate": sum(e.violation for e in eps) / n,
        "success_rate": sum(e.task_success for e in eps) / n,
        "mean_intervention_fraction": sum(e.intervened_steps / e.total_steps for e in eps) / n,
        # Report jointly: a filter that blocks everything has zero violations and zero success.
        "safe_and_successful": sum(e.task_success and not e.violation for e in eps) / n,
    }
```

Reporting *safe-and-successful* alongside violation rate exposes trivial conservatism.

#### P14. Compositional Assurance and Contracts Across Learned and Classical Modules

**Problem.** A system-level argument combines formal guarantees (guard, filter, fallback) with statistical evidence (learned proposer, detectors). There is no widely accepted method to combine them into a single quantitative claim without strong independence assumptions.

Assume-guarantee contracts $C_i = (A_i, G_i)$ compose soundly when

$$G_1 \Rightarrow A_2$$

but learned modules have empty or probabilistic guarantees, and their behavior depends on inputs the contract cannot describe. A first-order layered bound

$$P(H) \le P(U_{FM}) \prod_i P(\text{miss}_i \mid U_{FM}) + P(\text{CCF})$$

requires conditional independence and a common-cause term that are hard to estimate.

**Open questions.** **Probabilistic contracts** for learned modules with well-defined semantics; empirical estimation of **common-cause failure** across diverse channels; **interface specification** between perception and control that is checkable at runtime; tooling to propagate assumption violations through the argument automatically.

#### P15. Learning-Enabled Adaptation, Lifelong Learning, and Safe Updates

**Problem.** Robots that learn in deployment (fine-tuning, memory accumulation, skill acquisition) invalidate prior verification. Even non-adaptive systems receive model updates, prompt changes, and new tools.

**Why hard.** Change impact analysis for neural networks is weak (small weight changes can produce large behavioral changes); regression tests only cover known behaviors; online learning can drift or be poisoned; evidence gathered before an update may not carry over.

**State of practice.** Regression suites and shadow deployment; frozen safety layers around adaptive components; staged rollouts with monitoring; signed and versioned artifacts.

**Open questions.** **Change-impact analysis** for learned components; **incremental verification** that reuses proofs and evidence; safe-exploration methods with guarantees during deployment learning; drift and poisoning detection with bounded detection latency; policies for when re-certification is required.

### F. Human and Institutional Problems

#### P16. Human-Robot Trust Calibration and Oversight

**Problem.** Trustworthiness must be matched by **appropriate trust**: over-trust causes misuse and automation complacency, and under-trust causes disuse and bypassed safety features. Human oversight of fast, high-dimensional systems is often nominal.

**Open questions.** Interfaces that convey calibrated uncertainty and intent legibly; effective **human-in-the-loop** designs that avoid alarm fatigue (graded responses instead of binary alarms); evidence on operator performance for supervising generalist robots; explanation methods whose faithfulness is validated (explanations that operators can act on and that reflect actual causal factors); measurement of trust calibration in field deployments.

#### P17. Assurance Cases for Machine-Learning-Enabled Autonomy

**Problem.** Assurance cases (for example in Goal Structuring Notation) structure claims, arguments, and evidence. For learned components, the argument must handle incomplete specification, empirical evidence, and unknown unknowns.

**Open questions.** **Confidence quantification** for assurance arguments (how strong is the evidence for each claim, and how do weaknesses propagate); treatment of **residual doubt** and unknown unknowns; dynamic assurance cases updated by runtime evidence; methods to detect **assurance defeaters** (evidence that undermines a claim) automatically; comparability of assurance cases across organizations.

**Example** (sketch of an assurance-claim record with explicit assumptions and defeaters)

```python
from dataclasses import dataclass, field

@dataclass
class Evidence:
    kind: str               # "proof" | "test" | "statistical" | "field" | "review"
    ref: str
    valid_region: str       # ODD / model version / embodiment where it applies

@dataclass
class Claim:
    text: str
    assumptions: list[str] = field(default_factory=list)   # monitored where feasible
    evidence: list[Evidence] = field(default_factory=list)
    defeaters: list[str] = field(default_factory=list)     # known conditions that would invalidate it

def is_supported(c: Claim, current_context: str, assumption_ok: dict[str, bool]) -> bool:
    if not c.evidence:
        return False
    if any(not assumption_ok.get(a, False) for a in c.assumptions):   # unmonitored = not ok
        return False
    return any(e.valid_region == current_context for e in c.evidence)
```

The point of the sketch is structural: every claim carries a validity region and assumptions, and a change in context or a violated assumption makes it unsupported by default.

#### P18. Standards, Regulation, and Liability

**Problem.** Existing functional-safety and robot standards were written largely for deterministic components. Their treatment of machine learning is developing and varies by domain, so acceptance criteria for learned autonomy are unsettled.

**Context (verify current editions).** Relevant families include IEC 61508 (functional safety), ISO 10218 and ISO/TS 15066 lineage (industrial and collaborative robots), ISO 13482 (personal-care robots), ISO 26262 and ISO 21448/SOTIF (road vehicles), ISO/PAS 8800 (AI in road vehicles), UL 4600 (autonomous products), and IEC 62443 (security). AI-specific regulation and management-system standards (for example the EU AI Act and ISO/IEC 42001) add process and risk-management requirements. Clause applicability changes by edition and jurisdiction.

**Open questions.** Acceptance criteria for **tool and simulator qualification** for learned components; harmonization across domains and jurisdictions; allocation of **liability** among model providers, integrators, and operators for foundation-model-based products; incident reporting and learning systems (analogous to aviation) for robotics; how to handle **continual updates** within certification regimes.

### Cross-Cutting Problems

#### P19. Multi-Robot, Fleet, and Human-Crowd Effects

Emergent interactions among many robots and people are hard to analyze. Open issues include compositional verification of multi-agent learned policies, authentication and trust among fleet members (peer messages as untrusted data), fleet-wide common-cause failures from a shared model update, and fleet-level monitoring that detects systemic drift.

#### P20. Compute, Latency, and Energy Constraints on Assurance

Large models and heavy verifiers strain real-time budgets. Sampling multiple candidates, running detectors, and evaluating world models add latency. Open issues include worst-case execution time guarantees for pipelines containing learned components, distillation of guards without losing guarantees, efficient single-pass uncertainty and hallucination signals, and energy-aware assurance for mobile platforms.

### Cross-Cutting Themes and Methodological Gaps

| Theme | Gap |
| --- | --- |
| **Soft versus hard guarantees** | Literature and product claims blur mechanisms that reduce violation rates (loss terms, alignment, constrained decoding) with mechanisms that enforce properties (shields, filters, checkers). Reports should label each. |
| **Assumption management** | Guarantees are conditional on models, perception bounds, and ODD. Few frameworks track and monitor assumptions end to end. |
| **Ground truth for field evaluation** | Real-world oracles are expensive; proxies introduce their own errors. |
| **Reproducibility** | Results depend on model versions, seeds, hardware, and environment. Reporting standards are inconsistent. |
| **Negative and near-miss data** | Failure data is scarce and rarely shared, biasing models and evaluators toward success. |
| **Correlated failures** | Shared backbones, data, and sensors make "independent" layers fail together. Tools for measuring dependence are immature. |
| **Human factors in the loop** | Technical assurance often ignores operator behavior and organizational practices. |

### Research Agenda Template

A research project on any of these problems is easier to compare and reuse when it states:

| Element | Content |
| --- | --- |
| **Claim type** | Formal guarantee, statistical bound, empirical robustness, or design principle |
| **Property** | Formal specification or metric, with hazard traceability |
| **System class** | Policy type, embodiment, ODD, and input modality |
| **Assumptions** | Dynamics model, perception bounds, distributions, attacker model |
| **Evidence** | Proof artifact, experimental protocol, budgets, seeds, intervals |
| **Baselines** | Simpler architectural alternatives (for example a verified wrapper with no learned detector) |
| **Failure analysis** | Where the method breaks and how that is detected |
| **Transfer** | What evidence carries across versions, embodiments, and domains |

### Prioritization Heuristics

When choosing among problems, teams commonly weigh:

1. **Severity and exposure:** hazards with high consequence and frequent exposure.
2. **Architectural leverage:** problems whose solutions shrink the trusted computing base or strengthen many claims (for example grounding guarantees, incremental verification).
3. **Evidence bottlenecks:** problems that block certification-grade claims (rare-event validation, simulator credibility, change-impact analysis).
4. **Tractability:** subproblems with measurable benchmarks and clear success criteria.
5. **Dual-use and misuse risk:** attack-oriented work needs access control and responsible disclosure.

### Common Pitfalls in Research and Practice

1. **Proving the wrong property.** A rigorous proof over an incomplete specification gives false assurance.
2. **Benchmark chasing.** Gains on saturated or leaked benchmarks do not transfer to field safety.
3. **Reporting only averages.** Safety depends on tails; report worst-case-relevant metrics and intervals.
4. **Ignoring assumptions.** Guarantees conditional on unmonitored assumptions are guarantees on paper.
5. **Learned safety layers as sole defense.** They inherit the fragility of what they protect.
6. **Simulation-only evidence.** Confirm decision-critical findings on hardware or validated physics.
7. **Conflating detection with prevention.** A detector that flags a hazard does not stop actuation unless a deterministic guard acts.
8. **Neglecting update dynamics.** Evidence decays with every model, prompt, tool, or ODD change.
9. **Overlooking human factors.** Nuisance alarms and opaque behavior cause bypass and misuse.
10. **Underreporting negative results.** Failure modes and near-misses are the field's scarcest data.

### Limits of This Survey

- The problem list reflects a synthesis of recurring themes in verification, robotics, and AI safety literature and is not exhaustive. [Inference] Prioritization and grouping are judgment calls that differ across research communities.
- Statements about what current tools can or cannot do are time-sensitive. Verification scalability, foundation-model capabilities, and standards are evolving, and specific claims should be checked against current primary sources.
- Numerical examples (for instance sample-size arithmetic) are illustrative and depend on assumptions such as independence and a fixed distribution.

**Conclusion**

Trustworthy autonomous robotics with foundation-model components has no single open problem but a connected set: specifying what safe behavior means in open worlds, verifying or containing components that resist analysis, grounding symbols in unreliable perception, validating rare events with limited evidence, defending against adaptive adversaries, keeping evidence valid through continual change, and turning all of it into assurance arguments that regulators and the public can accept. The most defensible current strategy pairs small, verifiable guards with empirically characterized learned components, explicit and monitored assumptions, and honest reporting of what each mechanism does and does not guarantee. Progress in the areas that most limit that strategy (specification validation, grounding guarantees, incremental verification, simulator credibility, and quantitative composition of formal and statistical evidence) would extend it to more capable and more general robots.

**Related Topics**

- Specification mining, requirement formalization, and language-to-temporal-logic validation
- ODD modeling, coverage metrics, and out-of-distribution detection
- Scalable neural network verification, closed-loop reachability, and verified training
- Perception contracts, conformal prediction, and shift-aware uncertainty
- Rare-event simulation, conservative Bayesian reliability assessment, and evidence transfer across versions
- Simulator credibility, digital twins, and learned world-model qualification
- Benchmarks and evaluation protocols for generalist robot policies
- Adaptive red-teaming, indirect prompt injection defenses, and safety-security co-assurance
- Runtime assurance, safety filters, and shielding for high-dimensional systems
- Probabilistic assume-guarantee contracts and common-cause failure analysis
- Continual learning safety, change-impact analysis, and incremental verification
- Human-robot trust calibration, oversight design, and explanation faithfulness
- Assurance-case confidence assessment and dynamic safety cases
- Robotics and AI standards, regulation, and liability frameworks