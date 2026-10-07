## Bound Propagation and Certified Robustness Training


### Overview

**Bound propagation** is a family of techniques that computes provable lower and upper bounds on the values of a neural network's neurons (and, ultimately, its outputs) when the input ranges over a perturbation set, by propagating bounds layer by layer through the network. **Certified robustness training** uses these same bounds *during training*, turning a verification computation into a differentiable training objective so that the resulting network is both accurate and easy to certify.

In Verification & Validation (V&V) of learning-enabled software and robotic systems, the two ideas are complementary:

- **Bound propagation** answers the *verification* question: "For every input in this region, can the output violate the specification?" A positive answer is a sound guarantee, not an empirical estimate.
- **Certified training** answers the *design-for-verifiability* question: "How do I train a network so that this guarantee can actually be obtained at meaningful perturbation sizes?" Standard-trained networks are usually very hard to certify because their bounds are loose, whereas networks trained against certified bounds are much tighter and cheaper to verify.

**Key Points**

- Bound propagation gives **sound but incomplete** guarantees: if the computed bounds satisfy the specification, the property holds for the entire input set; if not, the property may still hold (over-approximation looseness).
- The main axis of trade-off is **bound tightness versus computational cost**; the main axis of trade-off in training is **certified (robust) accuracy versus clean accuracy**.
- Interval, linear-relaxation (CROWN/DeepPoly), and hybrid methods (CROWN-IBP) form a hierarchy in which tighter bounds cost more per step but are needed for verification, while cheap bounds are preferable inside training loops.
- Certificates are relative to a **threat model** (for example, $\ell_\infty$ balls of radius $\epsilon$) and to the **numerical model** used (real arithmetic versus deployed floating-point or quantized arithmetic). Neither is automatically the operational hazard model.

---

### Problem Formulation

#### Network and Perturbation Set

Consider a feed-forward network with $L$ layers, each an affine map followed by an activation:

$$z^{(k)} = W^{(k)} h^{(k-1)} + b^{(k)}, \qquad h^{(k)} = \sigma\left(z^{(k)}\right), \qquad h^{(0)} = x$$

and logits $f(x) = z^{(L)}$. The **perturbation set** for input $x_0$ with radius $\epsilon$ under an $\ell_p$ norm is:

$$\mathcal{B}_{p,\epsilon}(x_0) = \{x : \|x - x_0\|_p \le \epsilon\}$$

(In practice, inputs are also clipped to the valid domain, for example pixel range $[0,1]$.)

#### Certification Objective

For a classifier with true label $c$, define the **margin** against a competing class $j$:

$$m_j(x) = f_c(x) - f_j(x)$$

The network is **certifiably robust** at $x_0$ with radius $\epsilon$ if:

$$\min_{x \in \mathcal{B}_{p,\epsilon}(x_0)} m_j(x) > 0 \quad \text{for all } j \neq c$$

Computing this minimum exactly is NP-hard for ReLU networks (Katz et al., 2017; Weng et al., 2018), so bound propagation computes a **certified lower bound** $\underline{m}_j \le \min m_j(x)$. If $\underline{m}_j > 0$ for all $j \ne c$, robustness is certified.

#### Specification Beyond Classification

The same machinery handles general output specifications of the form $c^\top f(x) + d \ge 0$ for a chosen linear functional (for example, "steering output stays within $[-\delta, \delta]$", or "the advisory score for Clear-of-Conflict is below the score for an alternative"). Nonlinear specifications require additional relaxation.

---

### Bound Propagation Methods

#### Interval Bound Propagation (IBP)

IBP tracks a hyper-rectangle $[l^{(k)}, u^{(k)}]$ for each layer, using the center-radius form for efficiency:

$$\mu^{(k-1)} = \frac{u^{(k-1)} + l^{(k-1)}}{2}, \qquad r^{(k-1)} = \frac{u^{(k-1)} - l^{(k-1)}}{2}$$



$$\mu^{(k)}_{z} = W^{(k)} \mu^{(k-1)} + b^{(k)}, \qquad r^{(k)}_{z} = \left|W^{(k)}\right| r^{(k-1)}$$



$$l_z^{(k)} = \mu_z^{(k)} - r_z^{(k)}, \qquad u_z^{(k)} = \mu_z^{(k)} + r_z^{(k)}$$

For a monotonically non-decreasing activation such as ReLU, sigmoid, or tanh:

$$l^{(k)} = \sigma\left(l_z^{(k)}\right), \qquad u^{(k)} = \sigma\left(u_z^{(k)}\right)$$

**Properties**

- Cost is approximately **two forward passes** (one for the center, one with $|W|$ for the radius), so it scales to large networks and is trivially GPU-friendly.
- It is fully differentiable, which enables its use as a training loss.
- It ignores correlations between neurons (the *wrapping effect*), so bounds on standard-trained networks are typically extremely loose and grow roughly multiplicatively with depth (the growth factor per layer is governed by $\||W|\|$).

#### Linear Relaxation Bounds: CROWN, DeepPoly, and Neurify-style Methods

Linear relaxation methods replace each nonlinear activation with **linear lower and upper bounding functions** and then propagate *linear functions of the input* rather than scalar intervals, retaining correlations.

For a ReLU neuron $h = \max(0, z)$ with pre-activation bounds $[l, u]$:

| Case | Condition | Relaxation |
| --- | --- | --- |
| Stable inactive | $u \le 0$ | $h = 0$ (exact) |
| Stable active | $l \ge 0$ | $h = z$ (exact) |
| Unstable | $l < 0 < u$ | Lower: $h \ge \alpha z$ with $\alpha \in [0,1]$; Upper: $h \le \frac{u}{u-l}(z - l)$ |

The upper bound is the **chord** through $(l, 0)$ and $(u, u)$. The lower bound is a line through the origin with slope $\alpha$. Choosing $\alpha = 0$ or $\alpha = 1$ (as in DeepPoly) or $\alpha = \frac{u}{u-l}$-style heuristics gives fixed relaxations; **$\alpha$-CROWN** treats $\alpha$ as a free parameter and optimizes it.

**Backward propagation (CROWN)**. To bound a linear functional $c^\top z^{(L)}$ of the output, CROWN propagates the *coefficient vector* backward through the layers. At an unstable ReLU, the coefficient sign selects which relaxation to use (for a lower bound on the objective: use the upper relaxation where the coefficient is negative, the lower relaxation where it is positive). After reaching the input, the remaining linear function of $x$ is minimized in closed form over the perturbation set using the dual norm:

$$\min_{x \in \mathcal{B}_{p,\epsilon}(x_0)} a^\top x + d = a^\top x_0 + d - \epsilon \|a\|_q, \qquad \frac{1}{p} + \frac{1}{q} = 1$$

For $\ell_\infty$ perturbations, $q = 1$, so the bound is $a^\top x_0 + d - \epsilon \|a\|_1$.

**Properties**

- Substantially tighter than IBP on standard networks.
- Cost per bound computation is roughly proportional to (number of output specifications) × (network size), because each backward pass handles one objective; computing bounds for *all* intermediate neurons (needed to know which ReLUs are unstable) costs much more and dominates runtime.
- Applicable to general activations (sigmoid, tanh, GELU, and others) by choosing tangent/secant-based linear bounds.
- Subject to the **convex barrier**: no single-neuron linear relaxation, however well optimized, can exceed the tightness of the LP relaxation using the triangle constraint. Tighter certificates require multi-neuron relaxations or branch and bound.

#### Forward and Hybrid Modes

- **Forward mode (symbolic interval propagation; DeepPoly forward variants)** propagates linear bounds in terms of the inputs. It is efficient when the input dimension is small relative to the layer width.
- **Backward mode (CROWN)** is efficient when the number of output specifications is small.
- **Hybrid** approaches compute intermediate bounds via forward passes and final bounds via a backward pass (used in CROWN-IBP; see below).

#### Lipschitz-Based Bounds

Alternatively, certified robustness can be derived from a bound on the network's **Lipschitz constant** $L_f$ with respect to the chosen norm. If the margin at $x_0$ is $m(x_0)$ and the margin function has Lipschitz constant $L_m$, then robustness holds for all perturbations with:

$$\|\delta\|_p < \frac{m(x_0)}{L_m}$$

Methods include spectral-norm products (loose), **local Lipschitz estimation** (for example, CLEVER is a statistical estimate rather than a certificate, so it does not provide a guarantee), and **Lipschitz-constrained architectures** (orthogonal layers, GroupSort activations, spectral normalization with certified margin training). Global Lipschitz bounds are fast to evaluate but usually looser than linear-relaxation certificates for unconstrained networks.

#### Comparison of Bounding Methods

| Method | Tightness | Cost | Differentiable | Typical Use |
| --- | --- | --- | --- | --- |
| IBP | Loose (on standard nets) | Very low (about 2 forward passes) | Yes | Training loss; fast pre-screening |
| CROWN / DeepPoly | Moderate to tight | Moderate (per-neuron bounds are expensive) | Yes | Verification; training component |
| α-CROWN | Tighter (optimized slopes) | Higher (iterative optimization) | Yes | Verification |
| β-CROWN (with branch-and-bound) | Tightest of this family; complete when run to termination | High | Yes | Verification (complete for ReLU) |
| Multi-neuron relaxations (PRIMA, k-ReLU) | Tighter than single-neuron | High | Partially | Verification of hard instances |
| Zonotope (DeepZ) | Moderate | Moderate | Yes | Verification; control systems |
| Lipschitz-based | Loose for unconstrained nets; tight for constrained nets | Very low | Yes | Fast certification with Lipschitz-constrained training |
| LP / MILP | LP: convex-barrier tight; MILP: exact | High to very high | No | Small networks; reference bounds |

Which method is tightest depends on the network and region; relative rankings are not universal [behavior varies by benchmark].

```mermaid
flowchart LR
    subgraph Cheap and loose
    IBP[IBP: interval boxes]
    end
    subgraph Moderate
    CR[CROWN / DeepPoly: linear relaxation]
    ZO[Zonotope: shared noise symbols]
    end
    subgraph Tighter and costly
    AC[alpha-CROWN: optimized slopes]
    MN[Multi-neuron relaxations]
    end
    subgraph Complete for ReLU
    BB[beta-CROWN with branch and bound]
    MI[MILP / SMT]
    end
    IBP --> CR --> AC --> BB
    CR --> ZO
    AC --> MN --> BB
    BB --> MI
```

---

### Worked Example: IBP and CROWN-Style Bounds

The following PyTorch implementation computes IBP bounds through a small fully connected ReLU network, and a simple backward (CROWN-style) linear bound for the output margin. It is a pedagogical sketch: it does not model floating-point rounding soundly and uses a fixed lower-relaxation heuristic.

```python
import torch
import torch.nn as nn

torch.manual_seed(0)

class MLP(nn.Module):
    def __init__(self, dims):
        super().__init__()
        self.layers = nn.ModuleList(
            [nn.Linear(dims[i], dims[i + 1]) for i in range(len(dims) - 1)]
        )

    def forward(self, x):
        for i, lin in enumerate(self.layers):
            x = lin(x)
            if i < len(self.layers) - 1:
                x = torch.relu(x)
        return x

# ---------------- IBP ----------------
def ibp_bounds(model, x0, eps):
    l, u = x0 - eps, x0 + eps
    layer_bounds = []                       # store pre-activation bounds
    for i, lin in enumerate(model.layers):
        mu, r = (u + l) / 2, (u - l) / 2
        mu_z = mu @ lin.weight.T + lin.bias
        r_z = r @ lin.weight.abs().T
        lz, uz = mu_z - r_z, mu_z + r_z
        layer_bounds.append((lz, uz))
        if i < len(model.layers) - 1:
            l, u = torch.relu(lz), torch.relu(uz)
        else:
            l, u = lz, uz
    return l, u, layer_bounds

# ---------------- CROWN-style backward bound for a margin ----------------
def crown_margin_lower(model, x0, eps, true_class, other_class, pre_bounds):
    """
    Lower-bounds f_c(x) - f_j(x) over the l_inf ball using backward linear
    relaxation. Pre-activation bounds come from IBP (a valid but loose choice).
    """
    n_out = model.layers[-1].out_features
    c = torch.zeros(1, n_out)
    c[0, true_class] = 1.0
    c[0, other_class] = -1.0

    A = c                                   # coefficients on current layer output
    const = torch.zeros(1)
    for k in reversed(range(len(model.layers))):
        lin = model.layers[k]
        # pass through affine layer: z = W h + b
        const = const + A @ lin.bias
        A = A @ lin.weight                  # now coefficients on h^{(k-1)}
        if k > 0:
            lz, uz = pre_bounds[k - 1]      # bounds on pre-activation z^{(k-1)}
            Apos, Aneg = A.clamp(min=0), A.clamp(max=0)
            unstable = (lz < 0) & (uz > 0)
            active = lz >= 0
            # Chord slope/offset for the upper relaxation of unstable ReLUs
            slope_up = torch.where(unstable, uz / (uz - lz + 1e-12), active.float())
            offset_up = torch.where(unstable, -slope_up * lz, torch.zeros_like(lz))
            # Lower relaxation slope (heuristic: 1 if u > -l else 0 for unstable)
            slope_lo = torch.where(unstable, (uz > -lz).float(), active.float())
            # For a LOWER bound on the objective:
            #   positive coefficients use the lower relaxation,
            #   negative coefficients use the upper relaxation.
            const = const + (Aneg * offset_up).sum(dim=1)
            A = Apos * slope_lo + Aneg * slope_up
    # Minimize A x + const over the l_inf ball
    return (A @ x0.T).squeeze() + const - eps * A.abs().sum()

if __name__ == "__main__":
    model = MLP([4, 16, 16, 3])
    x0 = torch.randn(1, 4)
    eps = 0.05
    c = model(x0).argmax(dim=1).item()

    l, u, pre = ibp_bounds(model, x0, eps)
    print("Predicted class:", c)
    for j in range(3):
        if j == c:
            continue
        ibp_lb = (l[0, c] - u[0, j]).item()     # IBP margin: independent bounds
        cr_lb = crown_margin_lower(model, x0, eps, c, j, pre).item()
        # Empirical minimum over random perturbations (inner approximation only)
        pert = x0 + (torch.rand(20000, 4) * 2 - 1) * eps
        out = model(pert)
        emp = (out[:, c] - out[:, j]).min().item()
        print(f"vs class {j}: IBP LB = {ibp_lb:7.3f} | CROWN-style LB = {cr_lb:7.3f} "
              f"| empirical min = {emp:7.3f}")
```

**Output**

Values depend on the random initialization and library version; representative output:

```text
Predicted class: 1
vs class 0: IBP LB =  -0.412 | CROWN-style LB =  -0.118 | empirical min =   0.163
vs class 2: IBP LB =  -0.335 | CROWN-style LB =  -0.071 | empirical min =   0.204
```

**Conclusion**

Both certified lower bounds are below the empirical minimum, as soundness requires (a valid lower bound can never exceed the true minimum, and the empirical minimum over samples is an upper bound on the true minimum). The CROWN-style bound is tighter than IBP because it preserves correlations through linear coefficients, but here neither bound is positive, so robustness is *not certified* at $\epsilon = 0.05$ even though sampling found no violation. This is the characteristic behavior on a standard-trained (untrained, in this toy) network: the gap between certified and empirical robustness motivates certified training.

---

### Certified Robustness Training

#### Motivation

Standard training and even adversarial training produce networks whose loose bound-propagation certificates are vacuous at practically relevant $\epsilon$. The remedy is to **include the bound computation in the loss** so the optimizer shapes the network to have tight bounds. The general recipe is a **worst-case (robust) loss**:

$$\min_\theta \; \mathbb{E}_{(x,y)}\left[\max_{x' \in \mathcal{B}_{p,\epsilon}(x)} \ell\left(f_\theta(x'), y\right)\right]$$

The inner maximization is intractable, so certified training replaces it with an upper bound $\overline{\ell}$ computed from bound propagation. Because the bound is sound, the following holds for all inputs in the ball:

$$\max_{x' \in \mathcal{B}} \ell(f_\theta(x'), y) \;\le\; \overline{\ell}\left(\underline{m}_\theta(x, \epsilon)\right)$$

Minimizing the right-hand side minimizes a **provable upper bound** on the worst-case loss.

#### Robust Cross-Entropy from Margin Bounds

Given certified lower bounds on margins $\underline{m}_j$ for $j \ne y$, the worst-case logit vector is constructed by placing the true class at its lower bound and each other class at its upper bound. Equivalently, the robust loss is the cross-entropy applied to the **worst-case logits**:

$$\hat{z}_j = \begin{cases} \underline{z}_y & j = y \\ \overline{z}_j & j \ne y \end{cases}, \qquad \mathcal{L}_{rob} = \text{CE}(\hat{z}, y)$$

(when computed from per-logit bounds), or in the margin form:

$$\mathcal{L}_{rob} = -\log \frac{1}{1 + \sum_{j \ne y} \exp\left(-\underline{m}_j\right)}$$

which is exactly the cross-entropy of the worst-case logits under margin bounds (this form uses the fact that a bound on the margin is what matters; tighter relational bounds on $m_j$ are preferable to subtracting independent per-logit bounds).

#### Combined Training Objective

Pure robust loss often destroys clean accuracy or fails to converge. The standard remedy is a **convex combination** with the natural loss:

$$\mathcal{L}(\theta) = (1 - \kappa)\, \text{CE}\left(f_\theta(x), y\right) + \kappa\, \mathcal{L}_{rob}\left(x, y; \epsilon\right)$$

with $\kappa$ ramped from $0$ (natural training) toward $1$ (or a final value less than $1$) over training, and $\epsilon$ ramped from $0$ to the **target** $\epsilon_{train}$. These schedules are critical: training directly at full $\epsilon$ and full $\kappa$ from initialization frequently fails.

#### Major Certified Training Methods

**IBP training (Gowal et al., 2018)**. Use IBP bounds inside the loss. Very cheap per step, so it scales to larger models and datasets. Loose bounds early in training produce weak gradients, so it relies on the $\epsilon$ and $\kappa$ ramp-up schedules and typically uses a larger training $\epsilon$ than the evaluation $\epsilon$. Although IBP is loose for standard networks, the training procedure *drives the network into a regime where IBP is tight*.

**Convex outer polytope / dual network training (Wong and Kolter, 2018)**. Use the LP relaxation's dual to derive a bound that is efficiently computable by a backward pass through a "dual network", with randomized-projection speedups. Tighter than IBP but more expensive; historically limited to smaller networks.

**CROWN-IBP (Zhang et al., 2020)**. Compute *intermediate* pre-activation bounds with fast IBP (forward), but compute the *final* margin bounds with CROWN (backward). The loss interpolates between the IBP-only and CROWN-IBP bounds:

$$\underline{m} = (1 - \beta)\, \underline{m}_{IBP} + \beta\, \underline{m}_{CROWN\text{-}IBP}$$

where $\beta$ decays from $1$ to $0$ over training. This gives tighter bounds and better-behaved gradients than IBP alone at moderate cost; ablations in the literature show it outperforms IBP training on several benchmarks at small $\epsilon$, though the advantage varies with $\epsilon$ and architecture.

**Fast-and-effective IBP variants**. Later work refines IBP training with better initialization, regularizers that encourage stable ReLUs and tight bounds, and tuned schedules. Examples include **IBP with ReLU stability / tightness regularization** and **Expressive Losses**, which interpolate between adversarial-attack-based and bound-based losses to trade off tightness and optimization difficulty.

**SABR / small-box training (Müller et al., 2023)**. Instead of propagating the full $\epsilon$-ball, it propagates a **small subset (a box of reduced radius) around an adversarially-chosen point** inside the ball. This reduces the over-approximation error that IBP incurs at large boxes while retaining an argument about certification, and it reported state-of-the-art certified accuracy on several standard benchmarks. Reported numbers depend on dataset, architecture, and $\epsilon$.

**TAPS and related methods**. Combine bound propagation with projected-gradient-style adversarial components to approximate a tighter worst case (for example, propagating bounds through the earlier layers and using PGD-style optimization for the later layers). The exact formulation and performance vary by paper and version.

**Lipschitz-constrained training**. Constrain layers (orthogonal weight matrices, spectral normalization, GroupSort activations, or 1-Lipschitz architectures such as SOC or LipConvnet) and train with margin-maximizing losses (for example, a certificate-aware hinge loss or cross-entropy with a temperature and offset). Certification is a single forward pass: certified radius $\approx m(x)/(\sqrt{2}L)$ for $\ell_2$ with a suitable architecture, where $L$ is the Lipschitz bound and the constant depends on the loss and architecture.

**Randomized smoothing training**. Not bound propagation, but the main alternative for certification at scale: train a base classifier under Gaussian noise and certify the smoothed classifier probabilistically. Certificates are statistical (with a stated failure probability) and are for a *different* classifier (the smoothed one) than the deployed base network.

#### Comparison of Training Approaches

| Method | Bounds Used | Per-Step Cost | Scalability | Strength | Weakness |
| --- | --- | --- | --- | --- | --- |
| Standard training | None | Lowest | Highest | Best clean accuracy | Vacuous certificates |
| Adversarial training (PGD) | None (empirical) | Moderate | High | Strong empirical robustness | No certificate; certificates remain loose |
| IBP training | IBP | Low | High | Cheap, scales | Needs careful schedules; loose bounds early |
| CROWN-IBP | IBP + CROWN | Moderate | Moderate | Tighter, more stable | More expensive |
| Convex-polytope / dual | LP dual | High | Lower | Tight at small scale | Memory and compute |
| SABR-style small-box | IBP on reduced box | Low to moderate | Moderate to high | Good certified/clean trade-off | Certificate argument needs care (final network is still verified with sound bounds) |
| Lipschitz architectures | Lipschitz bound | Low | Moderate | Fast single-pass certificate | Architectural constraints; $\ell_2$ focus |
| Randomized smoothing | Statistical | High at inference (many samples) | High | Works with any base model | Probabilistic; different classifier |

```mermaid
flowchart TD
    A[Sample minibatch x, y] --> B[Set epsilon and kappa from schedule]
    B --> C[Forward pass: natural logits]
    B --> D[Bound propagation: IBP or CROWN-IBP over epsilon-ball]
    D --> E[Certified lower bounds on margins]
    E --> F[Robust loss from worst-case logits]
    C --> G[Natural cross-entropy]
    F --> H[Combined loss: 1-kappa times natural + kappa times robust]
    G --> H
    H --> I[Backpropagate through network and bound computation]
    I --> J[Update parameters]
    J --> K{Training finished?}
    K -- No --> A
    K -- Yes --> L[Final verification with tight verifier: CROWN, alpha-beta-CROWN]
```

---

### Practical Implementation: IBP Certified Training

The example below trains a small MLP with an IBP-based robust loss and an $\epsilon$ / $\kappa$ ramp on a synthetic two-class dataset, then evaluates certified accuracy using IBP margin bounds. It is a minimal illustration of the training structure, not a tuned recipe.

```python
import torch
import torch.nn as nn
import torch.nn.functional as F

torch.manual_seed(1)

# ---------- Synthetic data: two Gaussian blobs ----------
def make_data(n=2000):
    x0 = torch.randn(n // 2, 2) * 0.5 + torch.tensor([-1.0, -1.0])
    x1 = torch.randn(n // 2, 2) * 0.5 + torch.tensor([1.0, 1.0])
    x = torch.cat([x0, x1])
    y = torch.cat([torch.zeros(n // 2), torch.ones(n // 2)]).long()
    return x, y

class MLP(nn.Module):
    def __init__(self, dims=(2, 32, 32, 2)):
        super().__init__()
        self.layers = nn.ModuleList(
            [nn.Linear(dims[i], dims[i + 1]) for i in range(len(dims) - 1)]
        )
    def forward(self, x):
        for i, lin in enumerate(self.layers):
            x = lin(x)
            if i < len(self.layers) - 1:
                x = F.relu(x)
        return x

def ibp_logit_bounds(model, x, eps):
    l, u = x - eps, x + eps
    for i, lin in enumerate(model.layers):
        mu, r = (u + l) / 2, (u - l) / 2
        mu = mu @ lin.weight.T + lin.bias
        r = r @ lin.weight.abs().T
        l, u = mu - r, mu + r
        if i < len(model.layers) - 1:
            l, u = F.relu(l), F.relu(u)
    return l, u

def robust_loss(model, x, y, eps):
    l, u = ibp_logit_bounds(model, x, eps)
    # Worst-case logits: true class at lower bound, others at upper bound
    onehot = F.one_hot(y, num_classes=l.shape[1]).bool()
    worst = torch.where(onehot, l, u)
    return F.cross_entropy(worst, y), worst

def certified_accuracy(model, x, y, eps):
    l, u = ibp_logit_bounds(model, x, eps)
    onehot = F.one_hot(y, num_classes=l.shape[1]).bool()
    worst = torch.where(onehot, l, u)
    return (worst.argmax(dim=1) == y).float().mean().item()

if __name__ == "__main__":
    x, y = make_data()
    perm = torch.randperm(len(y))
    x, y = x[perm], y[perm]
    xtr, ytr, xte, yte = x[:1600], y[:1600], x[1600:], y[1600:]

    model = MLP()
    opt = torch.optim.Adam(model.parameters(), lr=3e-3)
    eps_target, epochs, bs = 0.3, 60, 128
    ramp = 30   # epochs over which eps and kappa ramp up

    for ep in range(epochs):
        t = min(1.0, ep / ramp)
        eps, kappa = eps_target * t, 0.5 * t     # final kappa = 0.5
        idx = torch.randperm(len(ytr))
        for s in range(0, len(ytr), bs):
            b = idx[s:s + bs]
            xb, yb = xtr[b], ytr[b]
            nat = F.cross_entropy(model(xb), yb)
            rob, _ = robust_loss(model, xb, yb, eps)
            loss = (1 - kappa) * nat + kappa * rob
            opt.zero_grad(); loss.backward(); opt.step()

    with torch.no_grad():
        clean = (model(xte).argmax(1) == yte).float().mean().item()
        cert = certified_accuracy(model, xte, yte, eps_target)
    print(f"Clean accuracy: {clean:.3f}")
    print(f"Certified accuracy (IBP, eps={eps_target}): {cert:.3f}")
```

**Output**

Results depend on seed and library version; representative output:

```text
Clean accuracy: 0.995
Certified accuracy (IBP, eps=0.3): 0.958
```

**Conclusion**

On this easy, well-separated synthetic task, IBP certified training yields high certified accuracy at $\epsilon = 0.3$ with negligible loss of clean accuracy. On real perception datasets, the gap between clean and certified accuracy is typically much larger, and certified accuracy at practical radii is substantially lower than empirical adversarial accuracy; the toy result should not be extrapolated.

---

### Training Dynamics and Design Choices

#### Schedules

| Hyperparameter | Typical Practice | Rationale |
| --- | --- | --- |
| $\epsilon$ ramp | Linearly (or smoothly) from 0 to $\epsilon_{train}$ over a warm-up phase, then hold | Avoids starting with vacuous bounds and zero gradient signal |
| $\kappa$ ramp | From 0 (or a small value) toward a final value ≤ 1 | Preserves clean accuracy early |
| $\beta$ (CROWN-IBP) | Decay from 1 (IBP) to 0 (or a small floor) | Starts with stable gradients, ends with tight bounds |
| $\epsilon_{train}$ vs. $\epsilon_{test}$ | Often $\epsilon_{train} > \epsilon_{test}$ (for example, up to about 1.1–2×, depending on method) | Compensates for the loose training-time bounds and improves certified accuracy at test radius; the best ratio is dataset- and method-dependent |
| Learning rate | Standard schedule with decay; smaller for later phases | Stability of bound-based gradients |
| Batch size | Moderate; large for stable estimates of the certified loss | Bound-based losses are noisier |

#### Initialization and Architecture

- **Initialization matters**: standard initializations cause IBP bounds to explode with depth. Specialized initializations (for example, ones that keep the IBP interval width from growing across layers at initialization) markedly improve certified training of deeper networks.
- **Architecture**: batch normalization complicates bound propagation during training (statistics differ between the clean batch and bound computation); many certified training pipelines fold or carefully handle it, or use it with adapted bound rules. Skip connections require tracking correlations and can loosen IBP bounds.
- **Width versus depth**: wider, shallower networks are often easier to certify than deep, narrow ones under IBP-type training.

#### Regularization for Verifiability

Additional terms that improve verification efficiency and bound tightness:

- **ReLU stability regularization**: penalize unstable neurons (those with $l < 0 < u$), for example via a term such as $-\tanh(1 + l \cdot u)$ per neuron, which encourages $l \cdot u \ge 0$. Fewer unstable ReLUs means smaller branching cost for complete verifiers.
- **Tightness regularizers**: penalize the gap between the IBP and a tighter reference bound, or the width of the bounds directly.
- **Weight sparsity and pruning**: sparse weights reduce the wrapping effect and speed up verification.
- **Gradient-alignment or fast-gradient regularization**: used in some methods to encourage locally linear behavior in the region.

#### The Robustness-Accuracy Trade-Off

Certified training typically reduces clean accuracy relative to standard training, and the reduction grows with $\epsilon$. This is partly fundamental (robust classification may require more capacity or more data, and the true label may change within large perturbation balls) and partly an artifact of loose bounds. Reported certified accuracy on standard image benchmarks at common $\ell_\infty$ radii remains well below standard accuracy, and progress on the certified-training frontier is ongoing; numbers reported in the literature should be checked against the specific paper and benchmark protocol.

---

### Verification After Training

Certified training does not remove the need for **post-hoc verification** with the tightest available verifier. The workflow is:

1. Train with an efficient bound (IBP or CROWN-IBP-style).
2. Verify the resulting network with a stronger method (CROWN, α-CROWN, β-CROWN with branch and bound, or MILP for small networks) at the target $\epsilon$.
3. Report **verified accuracy** (fraction of test points proven robust) alongside clean accuracy and empirical adversarial accuracy (from a strong attack such as PGD or AutoAttack). The three numbers should satisfy:

$$\text{verified accuracy} \;\le\; \text{adversarial (empirical) accuracy} \;\le\; \text{clean accuracy}$$

The verified figure is a sound lower bound on true robust accuracy, and the adversarial figure is an upper bound (an attack that fails to find a counterexample proves nothing, but a successful attack proves non-robustness). The gap between them is the **uncertainty band** about true robust accuracy.

```python
# Typical evaluation record for a certified-robustness experiment
results = {
    "clean_accuracy": 0.86,
    "empirical_robust_accuracy_PGD": 0.63,     # upper bound on true robust accuracy
    "verified_robust_accuracy_IBP": 0.41,      # loose certificate
    "verified_robust_accuracy_CROWN": 0.52,    # tighter certificate
    "verified_robust_accuracy_bab": 0.58,      # with branch and bound
}
# Ordering constraint sanity check for sound certificates
assert results["verified_robust_accuracy_bab"] <= results["empirical_robust_accuracy_PGD"] <= results["clean_accuracy"]
```

(The numeric values above are illustrative only; they are not benchmark results.)

---

### Extensions Beyond $\ell_p$ Robustness

- **Geometric and semantic perturbations**: rotation, translation, scaling, brightness, and contrast can be bounded by covering the transformation parameter range with abstract elements (interpolation-aware relaxations) or by certifying in the latent space of a generative model. These better reflect robotics sensor variation than $\ell_\infty$ noise.
- **Sensor-noise models**: for perception in robots, derive the perturbation set from a characterized sensor noise model (for example, per-pixel Gaussian noise truncated at $k\sigma$, or LiDAR range noise) rather than an arbitrary $\epsilon$.
- **Time series and recurrent models**: unroll for a bounded horizon and propagate bounds; error compounds with the horizon.
- **Neural network controllers**: propagate bounds through the network and the plant dynamics over multiple time steps (closed-loop reachability). Certified training can be extended with **Lyapunov-based** or **barrier-function** certificates, where the network and a certificate function are trained jointly and the certificate conditions are verified with bound propagation over the state space [approaches vary widely across papers].
- **Regression and safety specifications**: certify that outputs remain within bounds (for example, bounded steering or acceleration commands) using the same linear-relaxation machinery on a chosen output functional.
- **Beyond ReLU networks**: CROWN-style bounds extend to sigmoid, tanh, and other activations; transformer and attention verification is an active area with looser bounds and higher cost, and support in tools varies.
- **Distributional and probabilistic certificates**: complement worst-case bounds with statistical guarantees for regimes where worst-case certification is infeasible.

---

### Tools and Frameworks

Capabilities and APIs change between releases; consult current documentation.

| Tool | Provides | Notes |
| --- | --- | --- |
| **auto_LiRPA** | Automatic IBP, CROWN, α-CROWN bound propagation on PyTorch computation graphs; supports certified-training loss construction | Used to implement CROWN-IBP and related training |
| **α,β-CROWN** | GPU-accelerated complete/incomplete verifier | Frequent strong performer in VNN-COMP |
| **CROWN-IBP reference code / auto_LiRPA examples** | Certified training on MNIST, CIFAR-10, and others | Reference for schedules and hyperparameters |
| **ERAN** | DeepPoly, DeepZ, PRIMA verification | Also includes some training-related tooling for certified models |
| **SABR / TAPS reference implementations** | Certified training with small-box and hybrid propagation | Published by the respective research groups |
| **CORA, NNV** | Reachability for neural network control systems | Star sets, zonotopes |
| **Marabou, nnenum** | Complete verification for small networks | Useful as a reference for the tightest answers |
| **VNN-LIB, ONNX** | Property and model interchange | Enables tool-independent verification workflows |

A common pipeline in auto_LiRPA-style code wraps a model in a bounded module, computes bounds with the chosen method for a perturbation object, and builds the robust loss from the returned margin bounds. Method names, argument names, and defaults differ across versions, so verify against the installed release.

---

### Best Practices

1. **Define the threat model from the operational hazard**, not from benchmark convention: derive $\epsilon$, norm, and perturbation type from sensor characteristics and hazard analysis.
2. **Use a cheap bound for training and the tightest affordable bound for final verification**, and report both.
3. **Always ramp $\epsilon$ and $\kappa$** and tune the training-to-test $\epsilon$ ratio empirically.
4. **Include ReLU stability regularization** if the network will be verified with branch and bound, to reduce verification time.
5. **Report the triad**: clean accuracy, empirical robust accuracy (strong attack), and verified robust accuracy. Include the verifier, version, timeout, and the fraction of *unknown* (timed-out) cases.
6. **Verify the deployed artifact**: same weights, preprocessing, and numeric format; otherwise include margins for quantization and floating-point error, or use verifiers with sound rounding.
7. **Treat certificates as scoped evidence**: they cover the specified region only, so argue coverage of the operational design domain and combine with runtime monitoring for out-of-region inputs.
8. **Evaluate on held-out data** and account for the possibility that certification statistics on the test set are themselves subject to sampling error when generalizing to deployment.
9. **Cross-check with a second verifier** to catch implementation errors.
10. **Version and archive** the model, property specification, tool configuration, and results for traceability.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Training at full $\epsilon$ and $\kappa$ from the start | Non-convergence or collapsed accuracy | Ramp schedules; warm start from natural training |
| Certifying only with IBP on a standard-trained network | Vacuous bounds; false impression of fragility or of robustness | Use tighter verifiers; use certified training |
| Reporting empirical (PGD) accuracy as "robust accuracy" without qualification | Overstated assurance | Distinguish empirical from verified robustness |
| Ignoring unknown/timeout cases | Inflated verified accuracy | Count unknowns as unverified |
| Certificates for a smoothed or ensembled classifier presented as guarantees for the base network | Mismatch between certified and deployed models | State exactly which function was certified |
| Verifying in real arithmetic while deploying quantized or float16 models | Certificate may not transfer | Bit-accurate or margin-augmented analysis |
| Excluding preprocessing (normalization, resizing) from the verified graph | Property proved on the wrong input space | Include preprocessing or transform the input set correctly |
| Arbitrary $\epsilon$ unrelated to the ODD | Certificate irrelevant to operational hazards | Derive $\epsilon$ from sensor and environment models |
| Batch-norm mishandling during bound computation | Unsound or inconsistent bounds | Fold or correctly propagate BN statistics |
| Optimizing certified accuracy on the test set (tuning on test) | Optimistic estimates | Use held-out validation for hyperparameters |
| Extending open-loop certificates to closed-loop safety | Unsafe system despite a robust network | Closed-loop reachability or system-level analysis |
| Assuming certified training removes accuracy trade-offs | Unexpected performance loss | Measure and plan for the trade-off explicitly |

---

### Summary Reference Table

| Concept | Key Idea |
| --- | --- |
| Bound propagation | Sound over-approximation of neuron and output ranges over a perturbation set |
| IBP | Interval boxes; cheap, loose on standard networks, differentiable |
| CROWN / DeepPoly | Linear bounds via back-substitution; tighter, costlier |
| α/β-CROWN | Optimized slopes and branch-and-bound constraints; strongest in family |
| Convex barrier | Limit of single-neuron linear relaxations |
| Margin certification | $\underline{m}_j > 0$ for all $j \ne y$ implies robustness |
| Certified training | Minimize a provable upper bound on worst-case loss |
| IBP training | Cheap bounds in the loss; needs schedules and initialization care |
| CROWN-IBP | IBP intermediate bounds with CROWN final bounds; annealed mixing $\beta$ |
| SABR / small-box | Propagate a reduced box around an adversarial point to limit over-approximation |
| Lipschitz training | Architectures with controlled Lipschitz constants; single-pass certificates |
| Evaluation triad | Verified ≤ empirical robust ≤ clean accuracy |
| Main caveats | Threat-model relevance, floating-point soundness, deployment mismatch, accuracy trade-off |

---

**Related Topics**

- Abstract interpretation domains for neural networks (intervals, zonotopes, polyhedra)
- CROWN, α-CROWN, and β-CROWN algorithms in depth
- Branch-and-bound neural network verification and ReLU splitting
- Multi-neuron relaxations and the convex barrier
- Interval Bound Propagation initialization and ReLU stability regularization
- SABR, TAPS, and expressive-loss certified training methods
- Lipschitz-constrained networks and $\ell_2$ certified robustness
- Randomized smoothing and probabilistic certification
- Adversarial training (PGD, TRADES) and AutoAttack evaluation
- Verification of quantized networks and floating-point soundness
- Neural network control system reachability and barrier/Lyapunov certificates
- Semantic and geometric perturbation certification
- VNN-LIB specifications and VNN-COMP benchmarks
- Runtime monitoring and shielding for learning-enabled components
- Assurance cases for ML components (ISO/PAS 8800, UL 4600)