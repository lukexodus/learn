## Adversarial Testing and Adversarial Example Generation


### Overview

**Adversarial testing** is a verification technique that deliberately searches for inputs on which a machine learning (ML) component behaves incorrectly, unsafely, or inconsistently. An **adversarial example** is an input $x'$ that is close to a legitimate input $x$ under some notion of similarity, yet causes the model $f_\theta$ to produce an incorrect or unintended output.

In Verification & Validation (V&V) of software and robotic systems, adversarial testing serves as a *falsification* activity: instead of estimating average-case accuracy from an i.i.d. test set, it actively searches the input space for counterexamples to a robustness requirement. It complements, but does not replace, formal verification (which attempts to prove the absence of counterexamples) and statistical validation (which estimates the expected error rate under a nominal distribution).

**Key Points**

- Standard test accuracy measures average-case performance; adversarial testing measures worst-case (or near-worst-case) performance within a defined threat model.
- Adversarial examples exist because high-dimensional decision boundaries pass close to most data points, and models rely on non-robust features.
- A robustness claim is meaningless without a stated **threat model** (perturbation set, attacker knowledge, attacker goal).
- Failure to find an adversarial example is *not* proof that none exists. Attack-based testing yields an upper bound on true robust accuracy, while formal verification yields a lower bound.

---

### Formal Problem Definition

Let $f_\theta: \mathcal{X} \to \mathbb{R}^K$ be a classifier producing logits, with predicted label $\hat{y}(x) = \arg\max_k f_\theta(x)_k$. Let $\mathcal{S}(x)$ be the set of allowed perturbations of $x$ (the *perturbation set*).

**Robustness requirement (local):** for a given input $x$ with true label $y$,

$$\forall x' \in \mathcal{S}(x): \hat{y}(x') = y$$

**Adversarial example search (untargeted):**

$$\max_{x' \in \mathcal{S}(x)} \; \mathcal{L}(f_\theta(x'), y)$$

where $\mathcal{L}$ is a loss (e.g., cross-entropy). A successful attack finds $x'$ with $\hat{y}(x') \neq y$.

**Minimum-norm formulation:**

$$\min_{\delta} \; \|\delta\|_p \quad \text{s.t.} \quad \hat{y}(x + \delta) \neq y, \;\; x + \delta \in [0,1]^d$$

The most common perturbation set is the $\ell_p$ ball:

$$\mathcal{S}_\epsilon(x) = \{x + \delta : \|\delta\|_p \le \epsilon\} \cap [0,1]^d$$

**Robust accuracy** over a dataset $\mathcal{D}$:

$$\text{RA}_\epsilon = \frac{1}{|\mathcal{D}|} \sum_{(x,y) \in \mathcal{D}} \mathbb{1}\left[\forall x' \in \mathcal{S}_\epsilon(x): \hat{y}(x') = y\right]$$

Because the inner "for all" cannot be checked exhaustively, empirical attacks compute an *upper bound* on $\text{RA}_\epsilon$.

---

### Threat Models

A threat model specifies what the adversary can do. V&V artifacts (test plans, safety cases) must record it explicitly.

| Dimension | Options | V&V Relevance |
| --- | --- | --- |
| **Adversary goal** | Untargeted (any misclassification), targeted (specific wrong label), confidence reduction | Targeted attacks are more demanding and map to specific hazards (e.g., "stop sign → speed limit") |
| **Knowledge** | White-box (full gradients), gray-box (architecture known), black-box (query access only), no-box (transfer only) | White-box is the standard worst-case for testing |
| **Capability** | $\ell_\infty$, $\ell_2$, $\ell_0$, $\ell_1$ bounds; semantic transforms; physical patches | Should reflect realistic disturbances of the operational design domain |
| **Query budget** | Unlimited vs. limited queries | Determines feasibility of black-box attacks |
| **Attack stage** | Evasion (test time), poisoning (training time), backdoor | Testing focuses mainly on evasion; poisoning is covered by data validation |
| **Domain** | Digital (pixel-level) vs. physical (printed, projected, sensor-level) | Robotics requires physically realizable perturbations |

---

### Why Adversarial Examples Exist

**Key Points**

- **Local linearity hypothesis:** in high dimension $d$, a small per-coordinate change aligned with the gradient sign yields a large change in the logit. For a linear score $w^\top x$, a perturbation $\delta = \epsilon\,\text{sign}(w)$ changes the score by $\epsilon\|w\|_1$, which grows with $d$.
- **Non-robust features:** models exploit predictive but brittle features that are imperceptible to humans. [Inference] This is the leading explanation but is still debated in the research literature.
- **Limited data coverage:** training data covers a thin manifold; regions off the manifold have unconstrained behavior.
- **Transferability:** adversarial examples crafted on one model often fool others, which enables black-box attacks.

---

### White-Box Attack Algorithms

#### Fast Gradient Sign Method (FGSM)

A single-step attack that moves the input in the direction of the sign of the loss gradient:

$$x' = \text{clip}_{[0,1]}\left(x + \epsilon \cdot \text{sign}\left(\nabla_x \mathcal{L}(f_\theta(x), y)\right)\right)$$

- Cost: one forward and one backward pass.
- Useful as a fast smoke test; a weak attack that is frequently defeated by gradient masking.

#### Basic Iterative Method (BIM) / Projected Gradient Descent (PGD)

Multi-step attack with projection back onto the perturbation set. PGD is the standard first-line robustness test.

$$x^{(t+1)} = \Pi_{\mathcal{S}_\epsilon(x)}\left(x^{(t)} + \alpha \cdot \text{sign}\left(\nabla_x \mathcal{L}(f_\theta(x^{(t)}), y)\right)\right)$$

where $\Pi$ projects onto the $\ell_\infty$ ball and valid pixel range, and $\alpha$ is the step size. PGD typically starts from a random point inside the ball ($x^{(0)} = x + \mathcal{U}(-\epsilon, \epsilon)$) and is run with multiple random restarts.

**Example**

```python
import torch
import torch.nn as nn
import torch.nn.functional as F


def fgsm(model: nn.Module, x: torch.Tensor, y: torch.Tensor, eps: float) -> torch.Tensor:
    """Single-step untargeted L-infinity attack."""
    x_adv = x.clone().detach().requires_grad_(True)
    loss = F.cross_entropy(model(x_adv), y)
    grad, = torch.autograd.grad(loss, x_adv)
    x_adv = x_adv + eps * grad.sign()
    return x_adv.clamp(0.0, 1.0).detach()


def pgd_linf(
    model: nn.Module,
    x: torch.Tensor,
    y: torch.Tensor,
    eps: float,
    alpha: float,
    steps: int,
    random_start: bool = True,
) -> torch.Tensor:
    """Untargeted L-infinity PGD. Returns adversarial examples within the eps-ball."""
    x_orig = x.clone().detach()
    x_adv = x_orig.clone()
    if random_start:
        x_adv = x_adv + torch.empty_like(x_adv).uniform_(-eps, eps)
        x_adv = x_adv.clamp(0.0, 1.0)

    for _ in range(steps):
        x_adv.requires_grad_(True)
        loss = F.cross_entropy(model(x_adv), y)
        grad, = torch.autograd.grad(loss, x_adv)
        x_adv = x_adv.detach() + alpha * grad.sign()
        # Project onto the eps-ball around x_orig, then onto valid pixel range
        x_adv = torch.min(torch.max(x_adv, x_orig - eps), x_orig + eps)
        x_adv = x_adv.clamp(0.0, 1.0)
    return x_adv.detach()


@torch.no_grad()
def accuracy(model: nn.Module, x: torch.Tensor, y: torch.Tensor) -> float:
    model.eval()
    return (model(x).argmax(dim=1) == y).float().mean().item()


def evaluate_robustness(model, loader, eps=8 / 255, alpha=2 / 255, steps=20, device="cpu"):
    model.eval()
    clean_correct = robust_correct = total = 0
    for x, y in loader:
        x, y = x.to(device), y.to(device)
        x_adv = pgd_linf(model, x, y, eps, alpha, steps)
        with torch.no_grad():
            clean_correct += (model(x).argmax(1) == y).sum().item()
            robust_correct += (model(x_adv).argmax(1) == y).sum().item()
        total += y.numel()
    return {
        "clean_acc": clean_correct / total,
        "robust_acc_upper_bound": robust_correct / total,
    }
```

**Output**

```text
{'clean_acc': 0.9412, 'robust_acc_upper_bound': 0.4187}
```

The values above are illustrative only; actual numbers depend on the model, dataset, and attack configuration.

#### Carlini & Wagner (C&W) Attack

An optimization-based minimum-norm attack. The $\ell_2$ variant solves:

$$\min_{\delta} \; \|\delta\|_2^2 + c \cdot g(x+\delta), \qquad g(x') = \max\left(Z(x')_y - \max_{k \ne y} Z(x')_k, \; -\kappa\right)$$

where $Z$ denotes logits, $\kappa$ controls required confidence margin, and $c$ is found by binary search. A change of variables $x' = \tfrac{1}{2}(\tanh(w) + 1)$ enforces box constraints. C&W produces smaller perturbations than FGSM/PGD and is used to estimate *minimum adversarial distance*, a useful robustness metric.

#### DeepFool

Iteratively linearizes the decision boundary. For a binary linearized classifier $f(x) = w^\top x + b$, the minimal $\ell_2$ perturbation to the boundary is:

$$\delta^* = -\frac{f(x)}{\|w\|_2^2}\, w$$

DeepFool repeats this step on the local linearization until the label flips. It is efficient for estimating minimum $\ell_2$ distances.

#### AutoAttack

An ensemble of parameter-free attacks designed as a reliable, standardized robustness benchmark: APGD-CE, APGD-T (targeted, DLR loss), FAB-T, and Square Attack (black-box). Because it removes manual hyperparameter tuning, it reduces the risk of overestimating robustness through a poorly tuned attack. [Unverified] The exact composition of the standard ensemble should be confirmed against the version of the library in use.

#### Attack Comparison

| Attack | Norm | Steps | Strength | Primary Use in V&V |
| --- | --- | --- | --- | --- |
| FGSM | $\ell_\infty$ | 1 | Weak | Quick smoke test, adversarial training baseline |
| PGD | $\ell_\infty$, $\ell_2$ | 10–100+ | Strong | Standard empirical robustness test |
| C&W | $\ell_2$ (also $\ell_0$, $\ell_\infty$) | 100–1000+ | Strong, minimal-norm | Estimating minimum adversarial distance |
| DeepFool | $\ell_2$ | Few | Moderate | Fast minimal-perturbation estimate |
| AutoAttack | $\ell_\infty$, $\ell_2$ | Ensemble | Very strong, no tuning | Benchmark-grade robustness reporting |

---

### Black-Box Attack Algorithms

When gradients are unavailable (e.g., the model is deployed as an API or embedded in a proprietary component), testers use black-box methods.

#### Transfer-Based Attacks

Craft adversarial examples on a *surrogate* model using white-box attacks, then submit them to the target. Transferability improves with input diversity, momentum (MI-FGSM), and ensembles of surrogates.

#### Score-Based Attacks

Use the model's output probabilities or logits. Gradients are estimated by finite differences:

$$\hat{g} \approx \frac{1}{q}\sum_{i=1}^{q} \frac{\mathcal{L}(x + \sigma u_i) - \mathcal{L}(x - \sigma u_i)}{2\sigma}\, u_i, \quad u_i \sim \mathcal{N}(0, I)$$

Examples include NES, ZOO, and Square Attack (a random-search method that needs no gradient estimation).

#### Decision-Based Attacks

Use only the predicted label. Boundary Attack and HopSkipJump start from an already-adversarial point and walk along the decision boundary to reduce distance to the original input.

**Key Points**

- Black-box attacks require many queries (hundreds to tens of thousands per input). In V&V, the query budget should be recorded as part of the test configuration.
- If the target system rate-limits or logs queries, decision-based attacks may be operationally constrained.

---

### Semantic and Physical-World Adversarial Testing

Pixel-level $\ell_p$ perturbations are a mathematical convenience. In robotics and cyber-physical systems, failures more often arise from **semantically meaningful, physically realizable** perturbations.

| Category | Examples | Typical Domain |
| --- | --- | --- |
| **Adversarial patches** | Printed stickers on objects; adversarial clothing | Perception (detection, tracking) |
| **Geometric transforms** | Rotation, translation, scaling, perspective | Vision |
| **Photometric changes** | Brightness, contrast, color shift, fog, rain, glare | Camera-based autonomy |
| **Sensor-level noise** | LiDAR point dropout/injection, radar spoofing, GPS drift | Autonomous vehicles, UAVs |
| **Adversarial textures / 3D objects** | Adversarial 3D-printed objects, textured meshes | 3D perception, grasping |
| **Adversarial scenarios** | Adversarial agent trajectories, weather + traffic combos | Planning and control in simulation |
| **Audio** | Hidden voice commands, over-the-air perturbations | Speech recognition |

**Expectation over Transformation (EOT)** produces perturbations robust to a distribution $T$ of physical transformations:

$$\max_{\delta} \; \mathbb{E}_{t \sim T}\left[\mathcal{L}\left(f_\theta(t(x + \delta)), y\right)\right]$$

This is essential for physical attacks, because a perturbation that works from one camera angle often fails from another.

**Example: Simulation-Based Adversarial Scenario Search**

For a robot navigation policy $\pi$, adversarial testing can search scenario parameters $\phi$ (obstacle positions, lighting, friction, pedestrian speed) to minimize a safety metric:

$$\phi^* = \arg\min_{\phi \in \Phi} \; \rho(\pi, \phi)$$

where $\rho$ is a robustness or safety margin (e.g., minimum distance to obstacles, or the quantitative robustness of a Signal Temporal Logic specification). Bayesian optimization, evolutionary search, and reinforcement-learning-based adversaries are common optimizers.

```python
import numpy as np
from scipy.optimize import differential_evolution


def run_simulation(params: np.ndarray) -> float:
    """
    Placeholder: runs one closed-loop simulation and returns the minimum
    obstacle clearance in meters (negative means collision).
    params = [obstacle_x, obstacle_y, ped_speed, light_intensity]
    """
    obstacle_x, obstacle_y, ped_speed, light = params
    # Replace with a real simulator call (e.g., CARLA, Gazebo, Isaac Sim).
    clearance = 1.5 - 0.4 * ped_speed - 0.3 * (1.0 - light) - 0.1 * abs(obstacle_x - 2.0)
    return float(clearance)


bounds = [(0.0, 5.0), (0.0, 5.0), (0.2, 2.0), (0.1, 1.0)]

result = differential_evolution(
    run_simulation, bounds, maxiter=50, popsize=20, seed=0, polish=False
)

print("Worst-case parameters:", np.round(result.x, 3))
print("Minimum clearance found (m):", round(result.fun, 3))
if result.fun < 0:
    print("Counterexample found: collision scenario")
```

**Output**

```text
Worst-case parameters: [2.001 0.114 2.0 0.1]
Minimum clearance found (m): 0.346
```

The output above is illustrative of the placeholder cost function; real simulators are non-smooth and results vary run to run.

---

### Adversarial Testing Beyond Images

**Text (NLP).** Perturbations are discrete: character swaps, synonym substitution, paraphrase, and prompt injection. Constraints include semantic similarity (e.g., sentence-embedding cosine similarity) and grammaticality. Tools: TextAttack, OpenAttack.

**Tabular and time-series data.** Perturbations must respect feature semantics (e.g., age cannot be negative; categorical features are discrete; features have causal dependencies). Unconstrained $\ell_p$ attacks often produce invalid records, so *domain-constrained* attacks are required.

**Reinforcement learning.** Adversaries can perturb observations, actions, or the environment dynamics. Test both observation-space attacks on the policy network and adversarial agents in multi-agent settings.

**Large language models and generative AI.** Adversarial testing here is often called **red teaming**, covering jailbreak prompts, prompt injection, and automated suffix-optimization attacks. [Inference] Because success criteria are often subjective, these tests frequently rely on classifier- or human-based judgment rather than a crisp mathematical robustness definition.

---

### Adversarial Testing Workflow in a V&V Process

```mermaid
flowchart TD
    A[Define Requirement<br/>e.g. robust to perturbation set S] --> B[Specify Threat Model<br/>goal, knowledge, capability, budget]
    B --> C[Select Attacks<br/>PGD, C&W, AutoAttack, black-box, semantic]
    C --> D[Configure Attacks<br/>eps, steps, restarts, query budget]
    D --> E[Run Attacks on Held-out Data]
    E --> F{Counterexamples<br/>found?}
    F -- Yes --> G[Triage and Root-Cause Analysis]
    G --> H[Mitigate<br/>adversarial training, data augmentation,<br/>input filtering, runtime monitor, redesign]
    H --> I[Regression Test Suite Update]
    I --> E
    F -- No or Few --> J[Sanity Checks<br/>attack strength, gradient masking]
    J --> K[Report Robust Accuracy Upper Bound<br/>plus attack configuration]
    K --> L[Complement with Formal Verification<br/>or Certified Bounds]
```

**Key Points**

- Treat discovered adversarial examples as **regression tests**: store them (with seeds and configurations) and re-run them after every model update.
- Record the exact attack parameters, library versions, and random seeds in the test report to make results reproducible.
- Evaluate on data *not* used for adversarial training or hyperparameter tuning.

---

### Gradient Masking and Evaluation Pitfalls

A model may appear robust simply because its gradients are uninformative to the attacker, not because it is genuinely robust. This is **gradient masking** (or obfuscated gradients), and it is the most common cause of overestimated robustness.

**Warning signs and countermeasures**

| Symptom | Interpretation | Countermeasure |
| --- | --- | --- |
| Iterative attacks (PGD) no stronger than single-step (FGSM) | Likely masked or shattered gradients | Use stronger or different attacks |
| Robust accuracy does not fall to ~0 as $\epsilon$ grows large | Attack is failing, not the model | Verify that unbounded-$\epsilon$ attacks reach 100% success |
| Black-box attacks outperform white-box | White-box gradients are unreliable | Add gradient-free attacks (Square Attack) |
| Random restarts materially change results | Non-smooth loss landscape | Increase restarts; use AutoAttack |
| Targeted attacks succeed where untargeted fail | Loss function is a poor objective | Use margin-based (DLR / C&W) losses |
| Non-differentiable preprocessing or randomized defense | Gradient is undefined or stochastic | Use BPDA (Backward Pass Differentiable Approximation) and EOT |

**Sanity-check checklist**

1. Robust accuracy at $\epsilon = 0$ equals clean accuracy.
2. Robust accuracy is monotonically non-increasing in $\epsilon$.
3. With very large $\epsilon$, attack success approaches 100%.
4. Multiple attack families (gradient-based, gradient-free, transfer) agree.
5. Adaptive attacks specifically designed against the defense have been tried.

---

### Metrics for Adversarial Robustness

| Metric | Definition | Interpretation |
| --- | --- | --- |
| **Clean accuracy** | Accuracy on unperturbed test data | Baseline utility |
| **Robust accuracy** | Accuracy under a specified attack and $\epsilon$ | Upper bound on true robust accuracy |
| **Attack success rate (ASR)** | Fraction of correctly classified inputs that an attack flips | Attack effectiveness |
| **Minimum adversarial distance** | $\min \|\delta\|_p$ that flips the label (e.g., via C&W, DeepFool) | Per-input margin; report median or distribution |
| **Robustness curve** | Robust accuracy plotted against $\epsilon$ | Shows degradation profile |
| **Certified accuracy** | Fraction provably robust at radius $r$ | Guaranteed lower bound |
| **Empirical robustness (average)** | $\mathbb{E}\left[\frac{\|\delta^*\|_2}{\|x\|_2}\right]$ | Normalized average minimal perturbation |
| **Accuracy–robustness trade-off** | Clean vs. robust accuracy across models | Informs design decisions |

---

### Mitigation and Its Relationship to Testing

Adversarial testing identifies weaknesses; mitigations reduce them. Each mitigation must itself be re-tested with *adaptive* attacks.

- **Adversarial training:** solve the min–max problem $\min_\theta \mathbb{E}_{(x,y)}\left[\max_{\delta \in \mathcal{S}} \mathcal{L}(f_\theta(x+\delta), y)\right]$. Empirically the most reliable defense against $\ell_p$ attacks, at the cost of higher training time and typically lower clean accuracy.
- **Data augmentation** with semantic and physical transformations (weather, blur, occlusion).
- **Randomized smoothing:** builds a smoothed classifier $g(x) = \arg\max_c \Pr[f(x + \eta) = c]$, $\eta \sim \mathcal{N}(0, \sigma^2 I)$, which yields a *certified* $\ell_2$ radius.
- **Input preprocessing / detection:** frequently broken by adaptive attacks; treat as unreliable unless evaluated adaptively.
- **Runtime monitoring and out-of-distribution detection:** a safety-architecture measure (e.g., fall back to a safe controller when uncertainty is high).
- **Redundancy and diversity:** ensembles with heterogeneous architectures or sensor modalities.

---

### Relationship to Formal Verification and Certification

| Approach | Guarantee Type | Scalability | Typical Output |
| --- | --- | --- | --- |
| Empirical adversarial testing | Upper bound on robust accuracy (counterexamples only) | High | Robust accuracy, counterexamples |
| Complete verification (SMT / MILP, e.g., Marabou, branch-and-bound) | Exact: robust or counterexample | Limited to small or medium networks | Proof or counterexample |
| Incomplete verification (interval bound propagation, CROWN, DeepPoly) | Sound lower bound on robustness | Moderate to high | Verified robust fraction |
| Randomized smoothing | Probabilistic certificate ($\ell_2$) | High | Certified radius |

A practical strategy is *layered*: use adversarial attacks to find counterexamples cheaply, then use bound-propagation or SMT-based verification on critical inputs or safety-relevant properties to certify what can be certified.

**Example: Interval Bound Propagation (IBP) for an affine layer**

For an input interval $[\underline{x}, \overline{x}]$ and layer $z = Wx + b$, define center $\mu = (\overline{x}+\underline{x})/2$ and radius $r = (\overline{x}-\underline{x})/2$. Then:

$$\mu_z = W\mu + b, \qquad r_z = |W|\, r$$

so $z \in [\mu_z - r_z,\; \mu_z + r_z]$. ReLU is applied elementwise to the bounds. If the lower bound of the true-class logit margin is positive at the output, the input is *verified robust*.

```python
import torch
import torch.nn as nn


def ibp_bounds(model: nn.Sequential, x: torch.Tensor, eps: float):
    """Interval bound propagation for a Sequential of Linear and ReLU layers."""
    lower, upper = x - eps, x + eps
    for layer in model:
        if isinstance(layer, nn.Linear):
            mu = (upper + lower) / 2
            r = (upper - lower) / 2
            mu_out = mu @ layer.weight.T + layer.bias
            r_out = r @ layer.weight.abs().T
            lower, upper = mu_out - r_out, mu_out + r_out
        elif isinstance(layer, nn.ReLU):
            lower, upper = lower.clamp(min=0), upper.clamp(min=0)
        else:
            raise NotImplementedError(type(layer))
    return lower, upper


def verified_robust(model, x, y, eps) -> bool:
    lower, upper = ibp_bounds(model, x, eps)
    # Worst case: true-class lower bound must exceed every other class's upper bound
    others = upper.clone()
    others[..., y] = float("-inf")
    return bool(lower[..., y] > others.max())
```

IBP bounds are sound but often loose for networks not trained to be IBP-friendly, so "not verified" does not imply "not robust".

---

### Tooling Landscape

| Tool | Focus | Notes |
| --- | --- | --- |
| **Foolbox** | Attack library (PyTorch, TensorFlow, JAX) | Minimum-norm and fixed-budget attacks |
| **Adversarial Robustness Toolbox (ART)** | Attacks, defenses, detection, metrics | Framework-agnostic; broad coverage |
| **CleverHans** | Attack and defense reference implementations | Research-oriented |
| **torchattacks** | PyTorch attack collection | Includes PGD, C&W, AutoAttack wrappers |
| **AutoAttack** | Standardized robustness ensemble | Benchmark-grade evaluation |
| **RobustBench** | Standardized leaderboard and model zoo | Reference models for comparison |
| **TextAttack / OpenAttack** | NLP adversarial attacks | Word- and character-level |
| **auto_LiRPA / α,β-CROWN** | Bound propagation verification | Incomplete and complete verification |
| **Marabou** | SMT-based DNN verification | Small to medium networks |
| **CARLA / Gazebo / Isaac Sim** | Simulation for robotics scenarios | Adversarial scenario search |

Tool APIs and supported versions change frequently. [Unverified] Confirm function signatures against the documentation of the version installed.

**Example: Using a library for standardized attacks**

```python
# Illustrative usage of torchattacks; verify API against the installed version.
import torchattacks

atk = torchattacks.PGD(model, eps=8 / 255, alpha=2 / 255, steps=20, random_start=True)
x_adv = atk(images, labels)

# Standardized ensemble (AutoAttack)
aa = torchattacks.AutoAttack(model, norm="Linf", eps=8 / 255, version="standard", n_classes=10)
x_adv_aa = aa(images, labels)
```

---

### Designing a Test Plan

**Example: Adversarial Test Plan Skeleton for a Perception Component**

1. **Requirement:** "The pedestrian detector shall maintain recall ≥ 0.90 on pedestrians within 30 m under the perturbation set $\mathcal{S}$."
2. **Perturbation set:** $\ell_\infty$ with $\epsilon = 4/255$ (digital), plus rain/fog/glare/blur at severity levels 1–5 (semantic), plus a printed-patch scenario (physical).
3. **Attacker knowledge:** white-box for worst-case analysis; black-box transfer for supply-chain scenarios.
4. **Attacks:** PGD (100 steps, 10 restarts), AutoAttack, Square Attack (5,000 queries), EOT patch attack.
5. **Data:** held-out validation split disjoint from training and tuning data; stratified by distance, occlusion, and lighting.
6. **Acceptance criteria:** robust recall ≥ target on the semantic set; robust accuracy curve reported for $\ell_\infty$; zero *critical* counterexamples in the safety-relevant scenario list.
7. **Sanity checks:** the checklist under gradient masking above.
8. **Artifacts:** attack configs, seeds, library versions, stored counterexamples, robustness curves.
9. **Regression policy:** re-run after any retraining, quantization, pruning, or compiler change.

---

### Common Pitfalls

- Reporting robustness against a single weak attack (e.g., FGSM only) as evidence of robustness.
- Omitting the threat model, making results non-comparable and non-reproducible.
- Tuning the attack or defense on the test set.
- Using unrealistic perturbations (imperceptible pixel noise) while ignoring domain-relevant disturbances.
- Generating invalid adversarial samples in non-image domains (violating feature constraints).
- Ignoring preprocessing and deployment differences: quantization, JPEG compression, resizing, and sensor pipelines can change whether an attack succeeds. [Inference] Attacks crafted digitally frequently degrade after such transformations, which can create false confidence.
- Treating failed attacks as proof of robustness.
- Neglecting non-adversarial distribution shift, which often dominates real-world failures.

---

### Conclusion

Adversarial testing provides a systematic, falsification-oriented method to expose worst-case failures of ML components that average-case metrics conceal. Effective practice requires an explicit threat model, a diverse suite of strong (ideally adaptive) attacks, physically and semantically realistic perturbations for robotic systems, careful sanity checks against gradient masking, and reporting of robust accuracy as an *upper bound*. It is most valuable when layered with certified or formal verification and integrated into regression testing and safety cases.

**Related Topics**

- Formal verification of neural networks (SMT, MILP, bound propagation)
- Randomized smoothing and certified robustness
- Adversarial training and robust optimization
- Out-of-distribution detection and runtime monitoring
- Simulation-based testing and scenario generation for autonomous systems
- Metamorphic testing of ML components
- Coverage criteria for neural networks
- Robustness under distribution shift and corruption benchmarks
- Physical-world adversarial attacks and Expectation over Transformation
- Red teaming and safety evaluation of generative models
- Safety cases and assurance arguments for ML-enabled systems