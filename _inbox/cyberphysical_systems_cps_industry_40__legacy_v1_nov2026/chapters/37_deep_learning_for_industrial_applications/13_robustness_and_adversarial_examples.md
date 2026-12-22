## Robustness and Adversarial Examples


### Overview and Motivation

A deep neural network is **robust** if its predictions remain correct and stable when inputs are perturbed in ways that should not change the right answer. In Cyber-Physical Systems (CPS) and Industry 4.0, perturbations arise from sensor noise, drift, lighting changes, packet loss, wear, environmental conditions, and deliberate manipulation.

An **adversarial example** is an input $x'=x+\delta$ crafted so that a model's output changes, usually to a wrong class or a badly wrong regression value, while $\delta$ stays small or semantically irrelevant. Adversarial examples are the worst-case end of the robustness spectrum: instead of asking how the model behaves on average under noise, they ask how it behaves under the most harmful perturbation an optimizer can find within a stated budget.

Robustness matters in industrial settings for these reasons:

- Predictions trigger **physical actions** (stopping a conveyor, accepting a part, adjusting a setpoint, scheduling maintenance).
- Industrial networks and sensors are increasingly connected, which widens the attack surface (field buses, wireless sensors, cloud telemetry, shared datasets, third-party models).
- Machine vision, audio, vibration, and time-series models are used in quality control, predictive maintenance, and safety monitoring, and all are susceptible.
- Regulation and standards increasingly expect demonstrable robustness and cybersecurity for high-risk AI systems (see the standards section).

**Key Points**

- Robustness has three distinct facets: **adversarial robustness** (worst-case, bounded perturbations), **natural robustness** (corruptions, noise, drift), and **distributional robustness** (shifted operating conditions). Improving one does not automatically improve the others.
- Adversarial vulnerability is a property of standard training, not an exotic edge case. Undefended networks are typically fooled by perturbations that are small in the chosen norm.
- In CPS the perturbation must be **physically realizable and domain-consistent** (sensor ranges, dynamics, protocol constraints). Pixel-norm threat models alone are insufficient.
- Defenses must be evaluated against **adaptive attacks**. Many published defenses that looked strong were later broken because the evaluation attacked the wrong thing.
- Robustness is a system property. Model-level defenses should be combined with sensor redundancy, physics-based consistency checks, monitoring, and safe fallbacks.

### Formal Definitions

**Standard risk versus adversarial risk.** For a classifier $f_\theta$, loss $\mathcal{L}$, and data distribution $\mathcal{D}$:

$$R_{\text{std}}(\theta)=\mathbb{E}_{(x,y)\sim\mathcal{D}}\left[\mathcal{L}(f_\theta(x),y)\right]$$



$$R_{\text{adv}}(\theta)=\mathbb{E}_{(x,y)\sim\mathcal{D}}\left[\max_{\delta\in\Delta}\mathcal{L}(f_\theta(x+\delta),y)\right]$$

The perturbation set $\Delta$ is typically an $\ell_p$ ball $\Delta=\{\delta:\|\delta\|_p\le\epsilon\}$, optionally intersected with domain constraints.

**Local robustness (pointwise).** A classifier is $\epsilon$-robust at $x$ with label $y$ if:

$$\arg\max_c f_\theta(x+\delta)_c=y\quad\forall\,\delta\text{ with }\|\delta\|_p\le\epsilon$$

**Robust accuracy** is the fraction of test points that are correctly classified and $\epsilon$-robust. An empirical attack gives an **upper bound** on robust accuracy (a stronger attack lowers it). A formal verifier or certified method gives a **lower bound**.

**Common norms**

| Norm | Meaning of "small" | Typical use |
| --- | --- | --- |
| $\ell_\infty$ | Every feature or sample moves by at most $\epsilon$ | Sensor offsets, bounded bias injection, imperceptible image noise |
| $\ell_2$ | Small total Euclidean energy | Smooth perturbations, randomized smoothing certificates |
| $\ell_1$ | Few features change substantially | Sparse sensor tampering, feature-space attacks on tabular data |
| $\ell_0$ | Few features or pixels change, arbitrarily | Patches, stuck-at faults, a few compromised channels |
| Domain-constrained | Respects physics, ranges, rate limits, protocol rules | CPS and ICS signals |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 360" role="img" font-family="sans-serif" font-size="12">
<text x="320" y="20" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Adversarial Perturbation Crossing a Decision Boundary (svg_diagram)</text>
<polygon points="40,40 300,40 380,310 40,310" fill="#3b82f6" fill-opacity="0.18" stroke="none" />
<polygon points="300,40 600,40 600,310 380,310" fill="#ef4444" fill-opacity="0.18" stroke="none" />
<line x1="300" y1="40" x2="380" y2="310" stroke="currentColor" stroke-width="2" />
<text x="150" y="70" text-anchor="middle" fill="currentColor">Region: class A (for example, healthy)</text>
<text x="490" y="70" text-anchor="middle" fill="currentColor">Region: class B (for example, faulty)</text>
<text x="388" y="300" fill="currentColor">decision boundary</text>
<circle cx="290" cy="180" r="70" fill="none" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="215" y="262" text-anchor="middle" fill="currentColor">epsilon-ball: allowed perturbations</text>
<circle cx="290" cy="180" r="5" fill="#1d4ed8" />
<text x="272" y="203" text-anchor="end" fill="currentColor">clean input x (class A)</text>
<line x1="295" y1="178.5" x2="347" y2="162.5" stroke="#b91c1c" stroke-width="2" />
<polygon points="353,160.6 343,158 345,167" fill="#b91c1c" />
<circle cx="353" cy="160.6" r="5" fill="#b91c1c" />
<text x="362" y="150" fill="currentColor">adversarial input x + delta</text>
<text x="362" y="165" fill="currentColor">(predicted class B)</text>
<text x="320" y="338" text-anchor="middle" fill="currentColor">The perturbation is small, yet it moves the input across the learned boundary.</text>
</svg>

The diagram is a 2D cartoon. In real high-dimensional input spaces, a point can be close to the boundary in many directions at once, which is one reason small perturbations suffice.

### Why Adversarial Examples Exist

Several complementary explanations are discussed in the literature. None is universally accepted as complete:

- **Local linearity.** In high dimensions, many small coordinated changes accumulate linearly in the logits. A perturbation of per-feature size $\epsilon$ along the gradient sign can change the output by roughly $\epsilon\|\nabla_x\mathcal{L}\|_1$ under a first-order approximation.
- **Non-robust features.** Models exploit predictive but brittle statistical features that are useful on the training distribution yet easy to manipulate.
- **Insufficient margin and sample complexity.** Learning robust decision boundaries can require more data than learning accurate ones.
- **Boundary geometry.** Natural data lies near a low-dimensional manifold, while the learned boundary may pass close to it in off-manifold directions.

### Threat Modeling for CPS

Before choosing attacks or defenses, specify the threat model explicitly.

| Dimension | Options | CPS illustration |
| --- | --- | --- |
| **Goal** | Untargeted misclassification, targeted misclassification, evasion of detection, denial of service, confidentiality (extraction) | Make a "faulty" bearing look "healthy"; keep an anomaly score below its alarm threshold |
| **Knowledge** | White-box (full model), gray-box (architecture or training data known), black-box (query-only or transfer-only) | An insider with the model file versus an external actor probing a REST endpoint |
| **Capability** | What can be changed: inputs, sensors, network messages, training data, model weights | Spoofing one sensor channel versus tampering with a historian database |
| **Timing** | Training time (poisoning, backdoors) or inference time (evasion) | Poisoned retraining data from a shared fleet pool versus live spoofing |
| **Constraints** | Norm bound, physical limits, stealth requirements, rate and latency limits | Signal must obey sensor ranges and dynamics, or it will trip simple plausibility checks |
| **Persistence** | One-shot, repeated, adaptive to defender responses | Slow drift injection to evade detection |

**Example: threat model specification (as structured documentation)**

```yaml
asset: vibration-based bearing fault classifier (edge gateway)
attacker_goal: induce "healthy" prediction on faulty machine (targeted evasion)
attacker_knowledge: gray-box (knows sensor type, sampling rate, architecture family)
attacker_capability:
  channels_controllable: [accelerometer_x]       # one compromised channel
  max_amplitude_offset: 0.05                     # normalized units
  max_slew_rate: 0.01                            # per sample
  can_modify_training_data: false
defender_assumptions:
  redundant_sensors: true
  physics_residual_monitor: true
evaluation_attacks: [PGD-Linf (constrained), transfer attack, query-based black-box]
```

[Inference] Proprietary or unusual industrial models may receive fewer opportunistic attacks than public image classifiers, but obscurity does not remove the risk because transfer attacks and insider threats do not require model access.

### Attack Taxonomy

| Category | Stage | Description | Representative methods |
| --- | --- | --- | --- |
| **Evasion** | Inference | Perturb inputs to cause errors | FGSM, BIM, PGD, C&W, DeepFool, AutoAttack |
| **Black-box evasion** | Inference | No gradients; use queries or surrogate models | Transfer attacks, Square Attack, boundary and decision-based attacks, NES |
| **Physical-world** | Inference | Perturbations realized through physical channels | Adversarial patches, stickers, projected light, acoustic or electromagnetic injection |
| **Poisoning** | Training | Corrupt training data to degrade accuracy | Label flipping, gradient-matching and clean-label poisoning |
| **Backdoor (trojan)** | Training or supply chain | Implant a trigger that forces a chosen output | BadNets-style triggers, weight-level trojans |
| **Model extraction / inversion** | Inference | Steal model behavior or recover training data | Query-based extraction, membership inference |
| **Sponge / resource attacks** | Inference | Inputs that maximize energy or latency | Relevant to edge deployments with latency budgets |

### Evasion Attacks in Detail

#### Fast Gradient Sign Method (FGSM)

A single gradient-sign step of size $\epsilon$:

$$x_{\text{adv}}=\mathrm{clip}\left(x+\epsilon\cdot\mathrm{sign}\left(\nabla_x\mathcal{L}(f_\theta(x),y)\right)\right)$$

It is cheap and useful as a sanity check or inside fast adversarial training, but it is a weak attack and underestimates vulnerability.

#### Projected Gradient Descent (PGD) and BIM

Iterated gradient steps with projection back onto the allowed set, usually with random initialization inside the ball:

$$x^{(t+1)}=\Pi_{B_\epsilon(x)}\left(x^{(t)}+\alpha\cdot\mathrm{sign}\left(\nabla_x\mathcal{L}(f_\theta(x^{(t)}),y)\right)\right)$$

PGD is the standard first-order attack for $\ell_\infty$ and is the workhorse for both evaluation and adversarial training. Multiple random restarts improve attack strength.

**Example**

```python
import torch
import torch.nn.functional as F

def fgsm(model, x, y, eps, clip=(0.0, 1.0)):
    model.eval()
    x_adv = x.clone().detach().requires_grad_(True)
    loss = F.cross_entropy(model(x_adv), y)
    grad, = torch.autograd.grad(loss, x_adv)
    return (x_adv + eps * grad.sign()).clamp(*clip).detach()

def pgd_linf(model, x, y, eps, alpha, steps, random_start=True, clip=(0.0, 1.0)):
    model.eval()
    x_adv = x.clone().detach()
    if random_start:
        x_adv = (x_adv + torch.empty_like(x).uniform_(-eps, eps)).clamp(*clip)
    for _ in range(steps):
        x_adv.requires_grad_(True)
        loss = F.cross_entropy(model(x_adv), y)
        grad, = torch.autograd.grad(loss, x_adv)
        x_adv = x_adv.detach() + alpha * grad.sign()
        x_adv = torch.min(torch.max(x_adv, x - eps), x + eps).clamp(*clip)
    return x_adv.detach()
```

Typical settings used in the literature for image benchmarks are $\alpha\approx 2.5\,\epsilon/\text{steps}$ and 10 to 100 steps. The right values for sensor data depend on normalization and units.

#### Carlini and Wagner (C&W) Attack

An optimization-based attack that minimizes perturbation size subject to misclassification, commonly in $\ell_2$:

$$\min_{\delta}\ \|\delta\|_2^2+c\cdot h(x+\delta),\qquad h(x')=\max\left(\max_{i\neq t}Z_i(x')-Z_t(x'),\,-\kappa\right)$$

where $Z$ are the logits, $t$ the target class, and $\kappa$ a confidence margin. It finds minimum-norm adversarial examples and was designed to break defenses that resisted earlier attacks.

#### DeepFool and Minimum-Norm Attacks

DeepFool iteratively linearizes the classifier and steps to the nearest linearized boundary. Minimum-norm attacks report the smallest perturbation found, which gives a per-sample robustness margin that is useful for diagnosing which machines, operating modes, or classes are fragile.

#### AutoAttack

AutoAttack is a parameter-free ensemble that combines APGD-CE, APGD-T (targeted), FAB-T, and Square Attack. It is a common standard for reliable $\ell_\infty$ and $\ell_2$ robustness evaluation because it reduces dependence on hand-tuned attack hyperparameters.

#### Universal Perturbations and Patches

- **Universal adversarial perturbations** are one perturbation vector that fools the model on many inputs. They matter in CPS because a fixed injected offset or a fixed interference pattern can be applied repeatedly.
- **Adversarial patches** are localized, unconstrained-magnitude modifications (an $\ell_0$-style threat) that can be printed and placed in a scene, which is relevant to vision-based inspection and robotics.

### Black-Box Attacks

When gradients are unavailable, attackers can use:

- **Transfer attacks.** Craft examples on a local surrogate model and submit them to the target. Transferability is well documented but varies with architecture and data.
- **Score-based attacks.** Estimate gradients from output probabilities (finite differences, NES, or random-search methods such as Square Attack).
- **Decision-based attacks.** Use only the predicted label (Boundary Attack, HopSkipJump, and similar).

Rate limiting, query auditing, and output truncation (returning only labels, not probabilities) raise the attacker's cost but do not eliminate the threat, because transfer and decision-based attacks need little or no score information.

### Poisoning and Backdoor Attacks

| Attack | Mechanism | Industrial exposure |
| --- | --- | --- |
| **Label flipping** | Mislabel a fraction of training samples | Crowd-sourced or operator-labeled defect data |
| **Clean-label poisoning** | Add correctly labeled but crafted samples that shift the boundary | Shared datasets across plants |
| **Backdoor trigger** | Model behaves normally unless a trigger pattern appears | Pre-trained models from third parties; federated learning participants |
| **Data drift injection** | Slowly shift telemetry so retraining absorbs the shift | Continual learning pipelines on edge devices |

Mitigations include data provenance and signing, anomaly screening of training data, robust aggregation in federated learning, training on trusted subsets, and model supply chain verification (hashing, signing, reproducible training).

### Physical-World and CPS-Specific Threats

CPS adversaries operate on physical or protocol channels, not on idealized input vectors. This changes what a "valid" adversarial example looks like.

| Domain | Attack surface | Typical realization | Practical constraints |
| --- | --- | --- | --- |
| Machine vision inspection | Part surface, lighting, camera optics | Stickers, patterns, projected light, printed patches | Must survive viewpoint, scale, lighting, and printing variation |
| Autonomous vehicles, AGVs, robots | Camera, LiDAR, radar | Patches on signs, LiDAR point injection, spoofed returns | Geometry and timing constraints |
| Vibration and acoustic monitoring | Accelerometers, microphones | Injected resonance, acoustic or electromagnetic interference on analog front ends | Signal must remain physically plausible |
| Industrial control (SCADA / ICS) | Sensor readings, field bus messages | False data injection, replayed or biased measurements | Must satisfy protocol syntax and process dynamics to avoid trivial detection |
| Network intrusion detection | Packet and flow features | Feature-space manipulation (timing, padding) | Must keep the underlying malicious function working |
| Predictive maintenance | Telemetry streams | Bias or ramp injection to hide degradation | Rate-of-change and cross-sensor consistency |

Consequences for threat modeling:

- **Feature-space versus problem-space.** A perturbation computed in feature space is only a real attack if it can be mapped back to a valid physical signal or packet. Conversely, defenders should test with problem-space perturbations.
- **Stealth.** An attacker who also knows about residual-based monitors can craft perturbations that stay within alarm thresholds. This is well known in the CPS security literature as the stealthy attack problem.
- **Cross-channel consistency.** Compromising one channel is often easy. Compromising several physically coupled channels consistently is harder, which makes redundancy and physics-based cross-checks effective.

#### Constrained Attack for Time-Series Robustness Testing

A robustness test for sensor models should respect per-channel amplitude bounds and a maximum slew rate (how fast the injected offset may change). The following projected-gradient routine is intended for red-team evaluation of your own models.

**Example**

```python
import torch

def project_constraints(delta, eps_c, slew_c):
    """Project a perturbation onto an amplitude box and a slew-rate limit.
    delta: (B, C, T); eps_c, slew_c: (1, C) tensors of per-channel limits."""
    out = delta.clone()
    out[:, :, 0] = torch.max(torch.min(out[:, :, 0], eps_c), -eps_c)
    for t in range(1, out.shape[-1]):
        prev = out[:, :, t - 1]
        step = torch.max(torch.min(out[:, :, t] - prev, slew_c), -slew_c)
        cur = prev + step
        out[:, :, t] = torch.max(torch.min(cur, eps_c), -eps_c)
    return out

def constrained_pgd(model, x, y, loss_fn, eps_c, slew_c, mask_c, steps=40, lr=0.01):
    """mask_c: (1, C, 1) with 1 for channels the attacker controls, 0 otherwise."""
    model.eval()
    delta = torch.zeros_like(x)
    for _ in range(steps):
        delta.requires_grad_(True)
        loss = loss_fn(model(x + delta * mask_c), y)   # maximize this
        grad, = torch.autograd.grad(loss, delta)
        with torch.no_grad():
            delta = delta + lr * grad.sign()
            delta = project_constraints(delta, eps_c, slew_c)
    return (x + delta * mask_c).detach()

# Classification:   loss_fn = torch.nn.functional.cross_entropy
# RUL regression:   loss_fn = torch.nn.functional.mse_loss  (maximize error)
```

Sequential clamping to the amplitude box after the slew step keeps the slew constraint satisfied because clamping onto a convex set that contains the previous sample never increases the step size. It is a feasible projection, not necessarily the exact Euclidean projection. Behavior depends on model, normalization, and constraint values.

### Natural Robustness and Distribution Shift

Industrial inputs vary non-adversarially: lighting, temperature, sensor aging, calibration offsets, fouling, vibration of the mounting, and operating-mode changes.

- **Corruption benchmarks** such as ImageNet-C and its variants measure accuracy under common corruptions (noise, blur, weather, digital artifacts). For industrial data, build your own corruption suite: additive noise, drift, missing samples, clipping or saturation, quantization, timestamp jitter, stuck-at faults, and channel dropout.
- **Augmentation** (random noise, time warping, scaling, channel masking, domain randomization in simulation) is the most practical baseline for natural robustness.
- **Domain generalization and adaptation** methods address shifts between machines, plants, or sensor batches.
- **Evaluation protocol.** Split by machine, batch, or time period so the test set contains genuine shift. Random i.i.d. splits overstate robustness.

**Example: corruption suite for sensor windows**

```python
import torch

def add_gaussian_noise(x, sigma):         # x: (B, C, T)
    return x + sigma * torch.randn_like(x)

def add_offset_drift(x, max_drift):
    drift = torch.linspace(0, 1, x.shape[-1], device=x.device) * max_drift
    return x + drift.view(1, 1, -1)

def stuck_at(x, channel, start):
    x = x.clone()
    x[:, channel, start:] = x[:, channel, start:start + 1]
    return x

def channel_dropout(x, channel):
    x = x.clone()
    x[:, channel, :] = 0.0
    return x

CORRUPTIONS = {
    "noise_0.05": lambda x: add_gaussian_noise(x, 0.05),
    "drift_0.2": lambda x: add_offset_drift(x, 0.2),
    "stuck_ch0": lambda x: stuck_at(x, 0, x.shape[-1] // 2),
    "drop_ch1": lambda x: channel_dropout(x, 1),
}

@torch.no_grad()
def corruption_report(model, x, y):
    model.eval()
    report = {"clean": (model(x).argmax(1) == y).float().mean().item()}
    for name, fn in CORRUPTIONS.items():
        report[name] = (model(fn(x)).argmax(1) == y).float().mean().item()
    return report
```

### Defenses

Defenses fall into four families: **training-time hardening**, **certified methods**, **input-side and detection methods**, and **system-level protections**.

#### Adversarial Training

Adversarial training solves the min-max problem by training on worst-case perturbed inputs:

$$\min_{\theta}\ \mathbb{E}_{(x,y)}\left[\max_{\|\delta\|_p\le\epsilon}\mathcal{L}(f_\theta(x+\delta),y)\right]$$

The inner maximization is approximated by PGD. Adversarial training with PGD (Madry et al.) is widely regarded as the most reliable empirical defense against bounded white-box attacks, with these costs:

- Training is several times more expensive (each step requires $K$ attack iterations).
- Clean accuracy typically drops (the accuracy-robustness trade-off).
- Robustness is largely specific to the threat model used in training. Training on $\ell_\infty$ does not guarantee robustness to $\ell_2$ or to patches.
- **Robust overfitting** can occur, so use early stopping on robust validation accuracy.

**Example**

```python
import torch
import torch.nn.functional as F

def adversarial_train_epoch(model, loader, opt, eps, alpha, steps, device="cpu"):
    for x, y in loader:
        x, y = x.to(device), y.to(device)
        x_adv = pgd_linf(model, x, y, eps, alpha, steps)   # attack in eval mode
        model.train()
        opt.zero_grad()
        loss = F.cross_entropy(model(x_adv), y)
        loss.backward()
        opt.step()

def evaluate_robust(model, loader, eps, alpha, steps, device="cpu"):
    clean = adv = n = 0
    for x, y in loader:
        x, y = x.to(device), y.to(device)
        x_adv = pgd_linf(model, x, y, eps, alpha, steps)
        with torch.no_grad():
            clean += (model(x).argmax(1) == y).sum().item()
            adv += (model(x_adv).argmax(1) == y).sum().item()
        n += len(y)
    return clean / n, adv / n
```

Variants and accelerations:

- **TRADES** balances accuracy and robustness with an explicit regularizer:

$$\mathcal{L}_{\text{TRADES}}=\mathcal{L}_{\text{CE}}(f_\theta(x),y)+\beta\cdot\max_{\|\delta\|\le\epsilon}\mathrm{KL}\left(f_\theta(x)\,\|\,f_\theta(x+\delta)\right)$$

- **Fast adversarial training** uses single-step FGSM with random initialization to cut cost. It can suffer **catastrophic overfitting** (sudden loss of robustness to multi-step attacks), so monitor with PGD validation.
- **Additional data** (real or synthetic) is widely reported to improve robust accuracy.
- **Multi-threat training** mixes perturbation types (for example, noise, bounded offsets, and dropout faults) when several threats are realistic.

#### Certified Robustness

Certified defenses give a mathematical guarantee that no perturbation inside a stated set can change the prediction.

**Randomized smoothing.** Define a smoothed classifier by majority vote under Gaussian noise:

$$g(x)=\arg\max_{c}\ \mathbb{P}_{\epsilon\sim\mathcal{N}(0,\sigma^2 I)}\left[f(x+\epsilon)=c\right]$$

If the top class has probability lower bound $\underline{p_A}$ and the runner-up has upper bound $\overline{p_B}$, then $g$ is constant within an $\ell_2$ radius:

$$R=\frac{\sigma}{2}\left(\Phi^{-1}(\underline{p_A})-\Phi^{-1}(\overline{p_B})\right)$$

and with $\overline{p_B}=1-\underline{p_A}$ this becomes $R=\sigma\,\Phi^{-1}(\underline{p_A})$, where $\Phi^{-1}$ is the inverse standard normal CDF. The base classifier should be trained with Gaussian noise augmentation.

**Example**

```python
import torch
from scipy.stats import norm, beta

def lower_conf_bound(k, n, alpha):
    """One-sided Clopper-Pearson lower bound on a binomial proportion."""
    return 0.0 if k == 0 else float(beta.ppf(alpha, k, n - k + 1))

@torch.no_grad()
def certify(model, x, sigma, num_classes, n0=100, n=1000, alpha=0.001, batch=500):
    """x: single input of shape (C, H, W) or (C, T). Returns (class, l2_radius) or (None, 0.0)."""
    model.eval()
    def counts(N):
        c = torch.zeros(num_classes, dtype=torch.long)
        remaining = N
        while remaining > 0:
            b = min(batch, remaining)
            noise = torch.randn((b,) + tuple(x.shape)) * sigma
            preds = model(x.unsqueeze(0) + noise).argmax(1).cpu()
            c += torch.bincount(preds, minlength=num_classes)
            remaining -= b
        return c
    top = counts(n0).argmax().item()          # class selection on first sample set
    k = counts(n)[top].item()                 # estimation on an independent sample set
    p_a = lower_conf_bound(k, n, alpha)
    if p_a < 0.5:
        return None, 0.0                      # abstain
    return top, sigma * float(norm.ppf(p_a))
```

The certificate holds with probability at least $1-\alpha$ and only for the $\ell_2$ threat model. Larger $\sigma$ increases certifiable radius but reduces clean accuracy, and inference requires many noisy forward passes, which affects latency on edge hardware.

**Deterministic verification** methods (interval bound propagation, CROWN and LiRPA-style linear relaxations, convex relaxations, mixed-integer or SMT-based verifiers) bound the output of a network over an input region. They scale best to small and medium networks, which matches many embedded industrial models. Libraries such as auto_LiRPA implement bound propagation, though API details vary by version.

**Lipschitz-constrained networks** control sensitivity by construction (spectral normalization, orthogonal layers). For a network with Lipschitz constant $L$ in $\ell_2$, a logit margin $m$ certifies robustness to perturbations with $\|\delta\|_2<m/(\sqrt{2}L)$.

#### Input-Side Defenses and Detection

| Technique | Idea | Caveat |
| --- | --- | --- |
| Input denoising, smoothing, quantization | Remove high-frequency adversarial signal | Frequently bypassed by adaptive attacks that differentiate through or approximate the transform |
| Feature squeezing | Compare predictions before and after squeezing | Adaptive attacks can defeat it |
| Detector networks, density or Mahalanobis scores | Flag inputs that look off-manifold | Detectors are themselves attackable |
| Ensembles and diversity | Combine models with different architectures or features | Gains can be limited by transferability |
| Uncertainty-based rejection | Abstain when epistemic uncertainty is high | Adversarial inputs can be confidently wrong |

Treat these as **layers that add attacker cost**, not as guarantees.

#### System-Level and Physics-Aware Defenses

These are often the most effective defenses in CPS because attackers must also satisfy physical consistency.

- **Sensor redundancy and diversity.** Use multiple sensors or modalities for the same physical quantity, and require agreement.
- **Physics-based consistency checks.** Compare measurements with predictions from a first-principles model, state estimator, or digital twin. Alarm on statistically significant residuals.
- **Rate, range, and cross-correlation plausibility checks.**
- **Authentication and integrity** of sensor-to-controller communication (secure field bus options, signed telemetry, time synchronization).
- **Safe fallbacks.** Define behavior when the model is untrusted: switch to a conservative controller, request manual inspection, or enter a safe state.
- **Moving target and randomization** (randomized sensor sampling, secret inputs) as an additional layer.

**Example: residual-based consistency monitor**

```python
import numpy as np
from scipy.stats import chi2

class ResidualMonitor:
    """Flags measurements inconsistent with a physics or state-estimator prediction."""
    def __init__(self, residual_cov, false_alarm=1e-3):
        self.S_inv = np.linalg.inv(residual_cov)
        self.thresh = chi2.ppf(1 - false_alarm, df=residual_cov.shape[0])
        self.cusum = 0.0

    def step(self, y_meas, y_pred, drift=0.5, cusum_limit=10.0):
        r = y_meas - y_pred
        d2 = float(r @ self.S_inv @ r)                 # Mahalanobis distance squared
        instant_alarm = d2 > self.thresh
        self.cusum = max(0.0, self.cusum + d2 - (self.thresh * drift))
        sustained_alarm = self.cusum > cusum_limit * self.thresh
        return instant_alarm, sustained_alarm, d2
```

The CUSUM accumulator targets slow bias or ramp injection that stays under the instantaneous threshold. A sophisticated attacker with knowledge of the monitor can still try to remain stealthy within its tolerance, so the monitor bounds the attack's effect and does not eliminate it. Thresholds and drift parameters must be tuned on your process data.

### Evaluating Robustness Correctly

Robustness evaluation is easy to do wrongly. Follow these principles:

1. **State the threat model** (norm, $\epsilon$, constraints, knowledge) with every number reported.
2. **Use strong, adaptive attacks.** Combine PGD with multiple restarts, AutoAttack, and attacks designed against the specific defense (adaptive attacks).
3. **Detect gradient masking.** Defenses that obfuscate or shatter gradients (non-differentiable preprocessing, stochastic outputs, saturating activations) can make gradient-based attacks fail without making the model robust. Counter with Backward Pass Differentiable Approximation (BPDA), Expectation over Transformation (EOT), and gradient-free attacks.
4. **Report robust accuracy against $\epsilon$** as a curve, not a single point.
5. **Use held-out, shifted data** and validate on problem-space (physically realized) perturbations when possible.
6. **Separate clean metrics from robust metrics** and report the clean-accuracy cost of every defense.

**Sanity checks that indicate a faulty evaluation**

| Observation | Likely problem |
| --- | --- |
| FGSM beats iterative PGD | Gradient masking or poorly tuned attack |
| Black-box or transfer attacks beat white-box attacks | White-box attack is failing (masking or bug) |
| Robust accuracy does not fall to chance as $\epsilon$ grows large | Attack is not working or the model does not use the input |
| Unbounded attack does not reach about 100% success | Attack bug or non-differentiable component |
| More attack steps or restarts do not reduce accuracy further | Possibly fine, but verify with other attack families |
| Randomized defense appears robust with a single run | Missing EOT; results vary run to run |

**Tooling** (verify APIs against the installed versions): Foolbox, Adversarial Robustness Toolbox (ART), torchattacks, CleverHans, the AutoAttack reference implementation, RobustBench (standardized benchmarks and leaderboards), and auto_LiRPA for verification.

**Example: robust accuracy versus $\epsilon$ curve**

```python
import numpy as np

def robustness_curve(model, loader, eps_values, steps=20, device="cpu"):
    results = []
    for eps in eps_values:
        alpha = 2.5 * eps / steps
        _, robust_acc = evaluate_robust(model, loader, eps, alpha, steps, device)
        results.append((eps, robust_acc))
    return results

# Example usage: eps_values = np.linspace(0, 0.1, 11)
```

### Trade-Offs

| Dimension | Tension | Practical guidance |
| --- | --- | --- |
| Clean accuracy versus robust accuracy | Adversarial training lowers clean accuracy | Choose $\epsilon$ from the realistic threat model, not as large as possible |
| Robustness versus compute | Adversarial training and smoothing are expensive | Use fast variants, train offline, and verify on the target hardware |
| Robustness versus latency | Smoothing and ensembles need many forward passes | Use single-pass robust models on hard real-time loops |
| Robustness versus calibration | Adversarially trained models can be differently calibrated | Re-measure calibration after hardening |
| One threat model versus another | Robustness rarely transfers across norms | Cover the realistic set of threats and test each |
| Model hardening versus system defenses | Neither is sufficient alone | Combine layers (defense in depth) |

### Architecture for Robust CPS

```mermaid
flowchart TD
    S["Redundant and Authenticated Sensors"] --> V["Plausibility Checks: range, rate, cross-sensor consistency"]
    V --> PH["Physics Residual Monitor: digital twin or state estimator"]
    PH --> PRE["Preprocessing and Normalization"]
    PRE --> M["Hardened Model: adversarial or noise-augmented training, certified where feasible"]
    M --> UQ["Uncertainty and OOD Scoring"]
    UQ --> G{"Decision Gate"}
    PH -->|"Residual alarm"| G
    G -->|"Consistent and confident"| A["Automated Action"]
    G -->|"Suspicious or uncertain"| F["Safe Fallback or Conservative Controller"]
    G -->|"Strong anomaly or attack indicators"| H["Human Review and Incident Response"]
    A --> L["Secure Logging and Monitoring"]
    F --> L
    H --> L
    L --> R["Red-Team Evaluation and Retraining Pipeline"]
    R --> M
```

Design principles:

- **Defense in depth.** Assume any single layer can be bypassed.
- **Fail safe.** Define the safe state for every decision the model influences.
- **Minimize attack surface.** Limit exposure of model outputs, confidences, and APIs.
- **Continuous red-teaming.** Re-run attack suites after every model update, data refresh, or process change.
- **Secure the ML supply chain.** Sign datasets and models, pin dependencies, and audit third-party components.

### Standards, Regulation, and Frameworks

- **NIST AI 100-2** (Adversarial Machine Learning: A Taxonomy and Terminology of Attacks and Mitigations) provides a shared vocabulary for attack classes.
- **NIST AI Risk Management Framework** covers risk governance for AI systems, including security and resilience.
- **MITRE ATLAS** catalogs adversarial tactics and techniques against ML systems, analogous to ATT&CK.
- **IEC 62443** addresses security for industrial automation and control systems, which provides the surrounding security zones and conduits in which ML components operate.
- **EU AI Act** requirements for high-risk systems include accuracy, robustness, and cybersecurity obligations (Article 15). Confirm applicability, scope, and timelines for your product and jurisdiction.
- **Functional safety** standards (for example, IEC 61508 and ISO 21448) require systematic hazard analysis. A model's robustness evidence supports but does not replace a safety case.

Standards evolve, so confirm the current edition and applicability before citing them in compliance documentation.

### Worked Workflow: Robustness Assessment and Hardening of a Fault Classifier

**Example**

```python
import torch
import torch.nn as nn
import numpy as np

# Assume: X windows normalized to roughly [0, 1]; y integer fault labels;
# train_loader / val_loader / test_loader split BY MACHINE to avoid leakage.

class FaultNet(nn.Module):
    def __init__(self, in_ch, num_classes):
        super().__init__()
        self.net = nn.Sequential(
            nn.Conv1d(in_ch, 32, 5, padding=2), nn.ReLU(),
            nn.Conv1d(32, 64, 5, padding=2), nn.ReLU(),
            nn.AdaptiveAvgPool1d(1), nn.Flatten(),
            nn.Linear(64, num_classes),
        )
    def forward(self, x):
        return self.net(x)

def standard_train(model, loader, epochs=20, lr=1e-3):
    opt = torch.optim.Adam(model.parameters(), lr=lr)
    ce = nn.CrossEntropyLoss()
    for _ in range(epochs):
        model.train()
        for x, y in loader:
            opt.zero_grad()
            ce(model(x), y).backward()
            opt.step()

eps_grid = [0.0, 0.01, 0.02, 0.05]

# 1. Baseline model
torch.manual_seed(0)
baseline = FaultNet(in_ch=3, num_classes=4)
standard_train(baseline, train_loader)

# 2. Measure natural and adversarial robustness
print("corruptions:", corruption_report(baseline, X_test, y_test))
for eps in eps_grid:
    _, acc = evaluate_robust(baseline, test_loader, eps, 2.5 * eps / 20 or 1e-8, 20)
    print(f"baseline eps={eps}: robust acc={acc:.3f}")

# 3. Harden with PGD adversarial training (eps chosen from the threat model)
torch.manual_seed(0)
hardened = FaultNet(in_ch=3, num_classes=4)
opt = torch.optim.Adam(hardened.parameters(), lr=1e-3)
for epoch in range(20):
    adversarial_train_epoch(hardened, train_loader, opt, eps=0.02, alpha=0.005, steps=7)

# 4. Re-evaluate with a stronger attack than used in training
for eps in eps_grid:
    _, acc = evaluate_robust(hardened, test_loader, eps, 2.5 * eps / 50 or 1e-8, 50)
    print(f"hardened eps={eps}: robust acc={acc:.3f}")
```

**Output** (illustrative synthetic values only, not a benchmark result)

```text
Robust accuracy under PGD-Linf (test machines held out)
eps     baseline    hardened
0.00      0.97        0.93
0.01      0.64        0.89
0.02      0.21        0.84
0.05      0.01        0.58
```

The typical qualitative pattern (clean accuracy cost for the hardened model, large robustness gain within the training budget, degradation beyond it) is widely reported, but the magnitudes depend heavily on data, architecture, and threat model.

### Common Pitfalls and Best Practices

**Pitfalls**

- Evaluating only with FGSM or a weak PGD and concluding the model is robust.
- Using a perturbation model that ignores physical constraints, or conversely, ignoring that real attackers may exceed norm bounds with patches or multi-channel manipulation.
- Relying on gradient-masking defenses (preprocessing, stochastic transforms) without adaptive attacks.
- Assuming robustness to one norm or threat transfers to others.
- Leaking test machines or time periods into training, which inflates robustness and accuracy figures.
- Treating adversarial training as a one-time activity. Data, models, and attackers change.
- Ignoring BatchNorm behavior: generate attacks with the model in evaluation mode and train on the perturbed batch in training mode, and test both conventions if results look inconsistent.
- Reporting certified radii without stating the norm, confidence level, abstain rate, and noise level.

**Best practices**

- Write down the threat model first and design evaluation around it.
- Build a standing robustness test suite: corruptions, constrained attacks, transfer attacks, and an AutoAttack-style ensemble.
- Combine model hardening (adversarial or noise-augmented training) with system defenses (redundancy, physics residuals, safe fallbacks).
- Prefer certified or verifiable components where the model is small enough and the decision is safety-critical.
- Track robustness metrics over time and re-run them on every retraining.
- Pair robustness with uncertainty quantification and OOD detection so that the system has multiple independent signals that something is wrong.
- Document assumptions and the operating domain in which robustness claims were verified.

Behavior of attacks and defenses varies with architecture, data, hyperparameters, library version, and hardware, so validate claims empirically on your own system.

**Conclusion**

Robustness and adversarial examples address a core weakness of deep learning in industrial CPS: models that perform well on average can fail sharply under small, structured, or physically realizable perturbations. A sound approach defines a realistic, domain-constrained threat model; evaluates with strong adaptive attacks and shifted data; hardens models through adversarial or noise-augmented training and, where feasible, certified methods; and wraps the model in system-level protections such as sensor redundancy, physics-based residual monitoring, uncertainty-aware gating, and safe fallbacks. Robustness is never absolute, so continuous red-teaming, monitoring, and retraining are part of the lifecycle.

**Related Topics**

- Uncertainty Quantification and Out-of-Distribution Detection
- Certified Robustness and Neural Network Verification (IBP, CROWN, SMT-based verification)
- Randomized Smoothing for time-series and sensor data
- Adversarial Machine Learning for Time Series and Anomaly Detectors
- False Data Injection Attacks and Stealthy Attack Detection in ICS
- Data Poisoning, Backdoors, and ML Supply Chain Security
- Federated Learning Security and Robust Aggregation
- Domain Generalization and Domain Adaptation for Industrial Data
- Model Extraction, Membership Inference, and Privacy-Preserving ML
- Digital Twin-Based Anomaly Detection and Physics-Informed Consistency Checking
- Safe Reinforcement Learning and Robust Control
- AI Security Standards and Assurance (NIST AI RMF, MITRE ATLAS, IEC 62443, EU AI Act)