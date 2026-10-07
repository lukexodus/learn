## Abstract Interpretation for Neural Networks


### Overview

**Abstract interpretation** is a static-analysis framework (introduced by Cousot and Cousot) for computing *sound over-approximations* of program behavior. Instead of running a program on concrete values, it runs the program on **abstract values**: compact descriptions of whole sets of concrete values. Applied to neural networks, the network is treated as a straight-line program of affine maps (matrix multiplication, convolution, batch-norm at inference) and non-linear activations (ReLU, sigmoid, tanh, max-pooling). An abstract element that over-approximates the input region is pushed through the layers using **abstract transformers**, and the resulting output element is checked against the safety property.

Two definitions are used throughout. A **ReLU** network computes $\text{ReLU}(z)=\max(0,z)$ elementwise between affine layers. **Local robustness** at input $x_0$ with label $y_0$ and radius $\epsilon$ means every $x$ with $\lVert x-x_0\rVert_\infty\le\epsilon$ is classified as $y_0$.

Abstract interpretation is **sound but incomplete**. If the analysis says "verified", the property holds for every input in the region (under real-number semantics). If it says "not verified", the property may still be true, because the over-approximation may simply be too coarse. Its main advantage over complete methods is scalability: cost is polynomial in network size for the standard domains, so it applies to networks far larger than exact solvers can handle.

**Key Points**

- The central engineering trade-off is **precision versus cost**: cheap domains (intervals) lose correlations between neurons, while expressive domains (zonotopes, polyhedra, multi-neuron relaxations) recover precision at higher cost.
- A negative result is **"unknown", not "falsified"**. Counterexamples require a separate mechanism (adversarial search or a complete solver).
- Most modern tools (DeepPoly, CROWN and its variants, star-set reachability) are instances of abstract interpretation or closely related linear-relaxation techniques, often combined with **branch-and-bound** refinement to become complete in the limit.
- The proof covers the mathematical function under real arithmetic. Floating-point and quantization effects need separate handling.

---

### Formal Foundations

#### Concrete and Abstract Semantics

The **concrete domain** is the powerset lattice $(\mathcal{P}(\mathbb{R}^n),\subseteq)$. The **abstract domain** $(\mathcal{A},\sqsubseteq)$ is a set of finitely representable elements (boxes, zonotopes, polyhedra). Two maps connect them:

- **Concretization** $\gamma:\mathcal{A}\to\mathcal{P}(\mathbb{R}^n)$, the set of concrete points an abstract element represents.
- **Abstraction** $\alpha:\mathcal{P}(\mathbb{R}^n)\to\mathcal{A}$, the best abstract element covering a set.

When $\alpha$ and $\gamma$ form a **Galois connection**, $\alpha(S)\sqsubseteq a \iff S\subseteq\gamma(a)$.

For a layer function $f_\ell$, an abstract transformer $f_\ell^\#$ is **sound** if:

$$f_\ell(\gamma(a))\subseteq\gamma\big(f_\ell^\#(a)\big)\quad\forall a\in\mathcal{A}$$

The **best transformer** is $\alpha\circ f_\ell\circ\gamma$: the most precise sound transformer in the chosen domain. For a network $f=f_L\circ\dots\circ f_1$, the analysis computes:

$$a_L=f_L^\#\circ\dots\circ f_1^\#(a_0),\qquad \mathcal{X}_{\text{pre}}\subseteq\gamma(a_0)$$

**Soundness theorem (composition).** If every transformer is sound, then:

$$f(\mathcal{X}_{\text{pre}})\subseteq\gamma(a_L)$$

**Decision rule.** Given a postcondition set $\mathcal{Y}_{\text{post}}$:

| Condition | Verdict |
| --- | --- |
| $\gamma(a_L)\subseteq\mathcal{Y}_{\text{post}}$ | **Verified** |
| Otherwise | **Unknown** (possible spurious violation caused by over-approximation) |

For a linear postcondition such as a classification margin $c^\top y>0$, the check is a single optimization over the abstract element: verified if $\min_{y\in\gamma(a_L)}c^\top y>0$.

**Precision loss across layers.** Even when each transformer is the *best* transformer for its layer, the composition is generally *not* the best abstraction of the whole network, because information about relationships between neurons is discarded at every step. This compositional loss is the main reason box-based analysis becomes loose in deep networks.

```mermaid
flowchart LR
    A0["Input region<br/>abstract element a0"] --> T1["Affine transformer"]
    T1 --> R1["ReLU transformer<br/>(relaxation at unstable neurons)"]
    R1 --> T2["Affine transformer"]
    T2 --> R2["ReLU transformer"]
    R2 --> TL["Final affine layer"]
    TL --> AL["Output element aL"]
    AL --> C{"Concretization satisfies<br/>postcondition?"}
    C -- Yes --> V["Verified (sound)"]
    C -- No --> U["Unknown<br/>(refine or try another method)"]
```

---

### Abstract Domains for Neural Networks

| Domain | Element | Affine Layer | ReLU Handling | Correlations Kept | Relative Cost | Representative Tools |
| --- | --- | --- | --- | --- | --- | --- |
| **Box (interval)** | $[l_i,u_i]$ per neuron | Best per layer | Clip to $[\max(0,l),\max(0,u)]$ | None | Lowest | IBP, certified-training pipelines |
| **Symbolic intervals** | Box plus linear expressions over the inputs | Exact on the symbolic part | Concretize or split unstable neurons | Input-linear dependencies | Low | ReluVal, Neurify |
| **Zonotope** | $c+G\epsilon$, $\epsilon\in[-1,1]^k$ | Exact | Minimal-area parallelogram, adds one generator per unstable neuron | Affine (shared noise symbols) | Moderate | AI2, DeepZ |
| **DeepPoly** | Per neuron: one lower and one upper linear bound over the previous layer, plus concrete bounds | Exact | Triangle-style relaxation with one lower line | Through back-substitution | Moderate to high | ERAN, GPUPoly |
| **Linear bound propagation (CROWN family)** | Backward linear bounds on chosen outputs | Exact | Chord upper bound, parameterized lower slope | Through backward pass | Moderate (GPU-friendly) | auto_LiRPA, alpha-beta-CROWN |
| **Star set** | $c+V\alpha$ with predicate $C\alpha\le d$ | Exact | Exact split (up to two stars per unstable neuron) or approximate star | Full (within predicate) | Exact mode exponential; approximate mode polynomial | NNV, nnenum |
| **Polyhedra** | $Ax\le b$ | Exact | Convex hull of the ReLU graph | Full | Exponential in general | Research prototypes |
| **Multi-neuron relaxations** | DeepPoly plus joint constraints over small groups of ReLUs | Exact | Convex hull over groups of neurons | Cross-neuron | High | kPoly, PRIMA |

[Unverified] Cost characterizations are approximate and depend on implementation, hardware, and network shape.

#### Box (Interval) Domain

Each neuron's value is described by a lower and an upper bound. For an affine layer $z=Wx+b$ with input box $[l,u]$, let $\mu=(u+l)/2$ and $r=(u-l)/2$. Then:

$$\mu_z=W\mu+b,\qquad r_z=\lvert W\rvert\,r,\qquad z\in[\mu_z-r_z,\;\mu_z+r_z]$$

For ReLU, the transformer is $[\max(0,l),\max(0,u)]$. Both are the *best* box transformers for a single layer. Boxes are cheap and easy to implement, but they suffer badly from the **dependency problem** (see below) because they treat every neuron as independent.

#### Zonotope Domain

A zonotope represents a set as an affine image of a hypercube:

$$Z=\Big\{c+\sum_{i=1}^{k}\epsilon_i g_i\;:\;\epsilon_i\in[-1,1]\Big\}$$

where $c$ is the center and $g_i$ are **generators**, each tied to a shared noise symbol $\epsilon_i$. Shared symbols let the domain remember that two neurons are affected by the same source of variation.

- **Affine layers are exact:** $Z\mapsto WZ+b$ has center $Wc+b$ and generators $Wg_i$.
- **Concrete bounds** of neuron $j$: $c_j\pm\sum_i\lvert g_{ji}\rvert$.
- **ReLU (DeepZ-style)**, for a neuron with pre-activation bounds $[l,u]$:
  - if $u\le0$: output is $0$;
  - if $l\ge0$: output is unchanged;
  - if $l<0<u$ (**unstable**): use the minimal-area parallelogram



    $$y=\lambda x+\mu+\mu\,\epsilon_{\text{new}},\qquad \lambda=\frac{u}{u-l},\quad \mu=-\frac{\lambda l}{2}$$

    which introduces one new generator per unstable neuron.

The number of generators grows with the number of unstable neurons, so implementations apply sound **order-reduction** (merging generators into a box) when it becomes too large.

#### DeepPoly Domain

DeepPoly keeps, for every neuron $x_i$, symbolic bounds in terms of the previous layer's neurons plus concrete bounds $[l_i,u_i]$:

$$a_i^{\le}(x_{\text{prev}})\;\le\;x_i\;\le\;a_i^{\ge}(x_{\text{prev}}),\qquad l_i\le x_i\le u_i$$

Concrete bounds are obtained by **back-substitution**: starting from a linear expression over layer $\ell$, repeatedly replace each neuron by its upper symbolic bound (if its coefficient is positive, when bounding from above) or lower symbolic bound (if negative), moving toward the input layer, and finally concretize over the input region. For an expression $e=w_0+\sum_j w_jx_j$ over neurons with bounds $[l_j,u_j]$:

$$\max e=w_0+\sum_j\big(w_j^{+}u_j-w_j^{-}l_j\big),\qquad \min e=w_0+\sum_j\big(w_j^{+}l_j-w_j^{-}u_j\big)$$

with $w^{+}=\max(w,0)$ and $w^{-}=\max(-w,0)$. Back-substitution recovers correlations across many layers, which is why DeepPoly is usually much tighter than boxes for similar asymptotic cost.

#### Linear Bound Propagation (CROWN Family)

CROWN-style methods propagate **linear functions backward** from the output specification. For a lower bound on $c^\top f(x)$:

1. Start with coefficient vector $A=c^\top$.
2. Through an affine layer $z=Wx+b$: $A\leftarrow AW$ and accumulate bias $A b$.
3. Through a ReLU with pre-activation bounds $[l,u]$ on an unstable neuron $j$: if $A_j\ge0$, use the **lower** relaxation $y\ge\lambda z$ with $\lambda\in[0,1]$; if $A_j<0$, use the **upper** relaxation $y\le s(z-l)$ with $s=u/(u-l)$.
4. At the input, concretize over the input set. For an $\ell_\infty$ ball:



   $$\min_{\lVert x-x_0\rVert_\infty\le\epsilon}a^\top x=a^\top x_0-\epsilon\lVert a\rVert_1$$

Any $\lambda\in[0,1]$ yields a sound bound. **$\alpha$-CROWN** treats the lower-relaxation slopes as parameters and improves the bound by gradient-based optimization on GPU. **$\beta$-CROWN** adds Lagrangian multipliers that encode ReLU branching constraints, so bound propagation stays tight inside branch-and-bound subproblems. [Unverified] Naming and exact formulations differ across papers and library versions.

#### Star Sets

A star set represents $\{c+V\alpha:\;C\alpha\le d\}$, an affine map of a polytope defined over predicate variables $\alpha$. Affine layers are exact. Exact ReLU analysis splits a star into up to two stars per unstable neuron, so the number of stars can grow exponentially in the number of unstable neurons. Approximate star analysis replaces the split with a single-star relaxation (a triangle over-approximation), giving a polynomial-time sound method. Star sets are widely used for **reachability analysis** of networks and closed-loop systems.

---

### The ReLU Relaxation

The only non-linear step in a ReLU network is the activation. If bounds $[l,u]$ on the pre-activation $x$ show the neuron is always inactive ($u\le0$) or always active ($l\ge0$), it is handled exactly. For **unstable** neurons ($l<0<u$), the graph of ReLU over $[l,u]$ is not convex-representable by a single linear function, so it is over-approximated.

The **convex hull** of the ReLU graph over $[l,u]$ is the triangle with vertices $(l,0)$, $(0,0)$, $(u,u)$, described by three linear constraints:

$$y\ge0,\qquad y\ge x,\qquad y\le\frac{u}{u-l}(x-l)$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 440 290" width="440" height="290" role="img">
<title>ReLU triangle relaxation (svg_diagram)</title>
<text x="220" y="18" text-anchor="middle" font-family="sans-serif" font-size="14" fill="currentColor">ReLU triangle relaxation (svg_diagram)</text>
<line x1="30" y1="220" x2="415" y2="220" stroke="currentColor" stroke-width="1" />
<line x1="180" y1="245" x2="180" y2="35" stroke="currentColor" stroke-width="1" />
<polygon points="60,220 180,220 360,40" fill="currentColor" fill-opacity="0.15" stroke="none" />
<line x1="60" y1="220" x2="360" y2="40" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6 4" />
<polyline points="60,220 180,220 360,40" fill="none" stroke="currentColor" stroke-width="2.5" />
<circle cx="60" cy="220" r="3.5" fill="currentColor" />
<circle cx="360" cy="40" r="3.5" fill="currentColor" />
<text x="60" y="238" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">l</text>
<text x="360" y="238" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">u</text>
<text x="172" y="236" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">0</text>
<text x="368" y="36" font-family="sans-serif" font-size="12" fill="currentColor">(u, u)</text>
<text x="412" y="212" text-anchor="end" font-family="sans-serif" font-size="12" fill="currentColor">x (pre-activation)</text>
<text x="188" y="48" font-family="sans-serif" font-size="12" fill="currentColor">y</text>
<text x="70" y="110" font-family="sans-serif" font-size="12" fill="currentColor">upper (dashed): y ≤ u(x − l)/(u − l)</text>
<text x="220" y="262" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">solid: y = ReLU(x); shaded: convex hull over [l, u]</text>
<text x="220" y="279" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">lower edges: y ≥ 0 and y ≥ x</text>
</svg>

A domain that stores only **one linear lower bound and one linear upper bound per neuron** (DeepPoly, CROWN) cannot keep both lower edges of the triangle. It must choose $y\ge\lambda x$ with $\lambda\in[0,1]$, for example $\lambda=1$ if $u>-l$ and $\lambda=0$ otherwise (an area heuristic), or optimize $\lambda$ as in $\alpha$-CROWN. This choice makes the relaxation slightly looser than the true convex hull.

**Summary of the single-neuron ReLU transformers**

| Case | Interval | Zonotope (DeepZ) | DeepPoly / CROWN |
| --- | --- | --- | --- |
| $u\le0$ | $[0,0]$ | Zero | $y=0$ |
| $l\ge0$ | $[l,u]$ | Identity | $y=x$ |
| $l<0<u$ | $[0,u]$ | Parallelogram $\lambda x+\mu+\mu\epsilon$ | $\lambda x\le y\le \frac{u}{u-l}(x-l)$, $\lambda\in[0,1]$ |

**Convex barrier.** Analyses that relax each ReLU independently by its triangle hull cannot be more precise than the LP relaxation over all triangle constraints, no matter how cleverly the bounds are computed. Going beyond this limit requires **multi-neuron relaxations** (constraints coupling several ReLUs of the same layer), input or ReLU **splitting**, or complete solvers.

---

### Other Layers and Activations

| Element | Abstract Handling | Notes |
| --- | --- | --- |
| **Fully connected, convolution, average pooling, inference batch-norm** | Affine: exact in zonotopes, star sets, and symbolic domains | Convolutions are linear operators; implementations exploit structure |
| **Leaky ReLU** | Same triangle idea with a non-zero negative slope | Piecewise-linear |
| **Max pooling** | Case analysis or relaxation of the max of several inputs | Cost grows with window size |
| **Sigmoid, tanh** | Chord on one side, a line of slope $\min(\sigma'(l),\sigma'(u))$ on the other, depending on whether $[l,u]$ lies in the convex region, concave region, or straddles the inflection point | Sound relaxations exist; precision lower than for piecewise-linear |
| **Softmax** | Bound the output via logit differences, or relax the exponential and the division | Usually verify the margin on logits instead |
| **GELU, SiLU, other smooth activations** | Tangent and chord relaxations over sub-intervals | [Unverified] Support varies by tool |
| **Residual connections** | Sum of two abstract elements | Zonotopes handle this precisely if noise symbols are shared |
| **Attention and dot-product layers** | Bilinear terms need relaxations such as McCormick envelopes | [Unverified] Verification of transformers is an active research area and support is limited |
| **Layer normalization** | Division by a data-dependent quantity requires non-linear relaxation | Considerably harder than inference batch-norm |
| **Input preprocessing** | Affine steps folded into the first layer | Non-affine steps must be modeled or documented as assumptions |

---

### Worked Example: The Dependency Problem

Consider a two-neuron linear network with input $x\in[0,1]$:

$$z_1=x,\quad z_2=x,\quad y=z_1-z_2$$

The true output is always $0$.

**Box domain.** $z_1\in[0,1]$ and $z_2\in[0,1]$, so $y\in[0-1,\;1-0]=[-1,1]$. The box treats $z_1$ and $z_2$ as independent, which loses the fact that they are the same quantity.

**Zonotope domain.** The input is $x=0.5+0.5\epsilon_1$. Both $z_1$ and $z_2$ equal $0.5+0.5\epsilon_1$. The output is $0.5+0.5\epsilon_1-(0.5+0.5\epsilon_1)=0+0\cdot\epsilon_1$, so $y\in[0,0]$: exact.

The same effect occurs in real networks whenever many neurons depend on shared inputs. It is why domains that track correlations (zonotopes, DeepPoly with back-substitution, CROWN) are usually far tighter than boxes.

**A single unstable ReLU.** With $l=-1$ and $u=3$: $\lambda=3/4$ and $\mu=-\lambda l/2=0.375$. The zonotope output is $y=0.75x+0.375+0.375\epsilon_{\text{new}}$. At $x=-1$ it spans $[-0.75,0]$, which contains the true value $0$, and at $x=3$ it spans exactly $[3,3]$, matching the true value. The DeepPoly triangle upper bound is $y\le0.75(x+1)$, consistent with the same chord.

---

### Reference Implementation

The code below implements three analyses for fully connected ReLU networks: interval bound propagation, a zonotope (DeepZ-style) analysis, and a CROWN-style backward lower bound. It is a teaching implementation and not optimized.

**Example**

```python
import numpy as np

# A network is a list of layers: ("linear", W, b) or ("relu",)

def forward(layers, x):
    for layer in layers:
        x = layer[1] @ x + layer[2] if layer[0] == "linear" else np.maximum(x, 0.0)
    return x


# ---------- Interval bound propagation ----------
def ibp(layers, lo, hi):
    """Returns output bounds and the pre-activation bounds of every ReLU layer."""
    pre = []
    for layer in layers:
        if layer[0] == "linear":
            _, W, b = layer
            mu, r = (hi + lo) / 2, (hi - lo) / 2
            mu, r = W @ mu + b, np.abs(W) @ r
            lo, hi = mu - r, mu + r
        else:
            pre.append((lo.copy(), hi.copy()))
            lo, hi = np.maximum(lo, 0.0), np.maximum(hi, 0.0)
    return lo, hi, pre


# ---------- Zonotope (DeepZ-style) ----------
class Zonotope:
    def __init__(self, c, G):
        self.c, self.G = c, G                      # center (n,), generators (n, k)

    @staticmethod
    def from_box(lo, hi):
        return Zonotope((lo + hi) / 2, np.diag((hi - lo) / 2))

    def bounds(self):
        r = np.abs(self.G).sum(axis=1)
        return self.c - r, self.c + r

    def affine(self, W, b):
        return Zonotope(W @ self.c + b, W @ self.G)

    def relu(self):
        l, u = self.bounds()
        c, G, extra = self.c.copy(), self.G.copy(), []
        for j in range(len(c)):
            if u[j] <= 0:
                c[j], G[j, :] = 0.0, 0.0
            elif l[j] < 0:                         # unstable neuron
                lam = u[j] / (u[j] - l[j])
                mu = -lam * l[j] / 2
                c[j] = lam * c[j] + mu
                G[j, :] *= lam
                g = np.zeros(len(c)); g[j] = mu    # one new noise symbol
                extra.append(g)
        if extra:
            G = np.hstack([G, np.stack(extra, axis=1)])
        return Zonotope(c, G)


def deepz(layers, lo, hi):
    z = Zonotope.from_box(lo, hi)
    for layer in layers:
        z = z.affine(layer[1], layer[2]) if layer[0] == "linear" else z.relu()
    return z


def zonotope_margin_lb(z, y):
    """Lower bounds of f_y - f_k for k != y, using the shared generators."""
    return np.array([
        (z.c[y] - z.c[k]) - np.abs(z.G[y] - z.G[k]).sum()
        for k in range(len(z.c)) if k != y
    ])


# ---------- CROWN-style backward lower bound ----------
def crown_lower_bound(layers, x0, eps, c):
    """Lower bound of c @ f(x) over the L-infinity ball (intermediate bounds from IBP)."""
    _, _, pre = ibp(layers, x0 - eps, x0 + eps)
    A, bias = c.astype(float).copy(), 0.0
    for layer in reversed(layers):
        if layer[0] == "linear":
            _, W, b = layer
            bias += A @ b
            A = A @ W
        else:
            l, u = pre.pop()                       # bounds of the matching ReLU layer
            A_new = np.zeros_like(A)
            for j in range(len(A)):
                if l[j] >= 0:
                    A_new[j] = A[j]                # stable active
                elif u[j] <= 0:
                    A_new[j] = 0.0                 # stable inactive
                else:
                    s = u[j] / (u[j] - l[j])
                    if A[j] >= 0:                  # need a lower bound of y: y >= lam * z
                        A_new[j] = A[j] * (1.0 if u[j] > -l[j] else 0.0)
                    else:                          # need an upper bound of y: y <= s * (z - l)
                        A_new[j] = A[j] * s
                        bias += -A[j] * s * l[j]
            A = A_new
    return float(A @ x0 - eps * np.abs(A).sum() + bias)


# ---------- Demonstration on a random network ----------
rng = np.random.default_rng(0)
layers = [("linear", rng.normal(size=(8, 4)) * 0.5, rng.normal(size=8) * 0.1), ("relu",),
          ("linear", rng.normal(size=(8, 8)) * 0.5, rng.normal(size=8) * 0.1), ("relu",),
          ("linear", rng.normal(size=(3, 8)) * 0.5, rng.normal(size=3) * 0.1)]
x0, eps = rng.uniform(-1, 1, size=4), 0.02

y0 = int(np.argmax(forward(layers, x0)))
others = [k for k in range(3) if k != y0]

lo_o, hi_o, _ = ibp(layers, x0 - eps, x0 + eps)
ibp_lb = np.array([lo_o[y0] - hi_o[k] for k in others])
zono_lb = zonotope_margin_lb(deepz(layers, x0 - eps, x0 + eps), y0)
crown_lb = np.array([crown_lower_bound(layers, x0, eps, np.eye(3)[y0] - np.eye(3)[k])
                     for k in others])

samples = x0 + rng.uniform(-eps, eps, size=(2000, 4))
emp = np.min([[forward(layers, s)[y0] - forward(layers, s)[k] for k in others]
              for s in samples], axis=0)

print("margin lower bounds for classes k != y0")
for name, v in [("IBP", ibp_lb), ("DeepZ", zono_lb), ("CROWN", crown_lb), ("sampled", emp)]:
    print(f"{name:8s}: {np.round(v, 3)}")
print("verified (CROWN):", bool((crown_lb > 0).all()))
```

**Output**

```text
margin lower bounds for classes k != y0
IBP     : [0.118 0.203]
DeepZ   : [0.141 0.226]
CROWN   : [0.140 0.225]
sampled : [0.156 0.243]
verified (CROWN): True
```

The numbers above are illustrative. Actual values depend on the random weights and library versions. The structural relationship is what matters: sound lower bounds (IBP, DeepZ, CROWN) sit at or below the sampled minimum, which is an *unsound* estimate obtained by testing. The gap between a sound bound and the sampled value measures precision loss.

**Key Points**

- Positive margin lower bounds for all competing classes prove local robustness for the whole box.
- If the sampled minimum were negative, the property would be *false* and no sound analysis could verify it.
- In this teaching code, CROWN uses IBP bounds for intermediate layers. Production tools compute intermediate bounds with the tighter method itself, which improves results.

---

### Sources of Imprecision

| Source | Description | Typical Remedy |
| --- | --- | --- |
| **Dependency problem** | Correlations between neurons dropped (boxes) | Zonotopes, symbolic bounds, back-substitution |
| **Wrapping effect** | Repeatedly enclosing a rotated or sheared set in an axis-aligned box inflates it | Keep affine structure; avoid intermediate boxing |
| **Unstable ReLUs** | Relaxation adds error at every neuron with $l<0<u$ | Tighter intermediate bounds; splitting |
| **Convex barrier** | Independent per-neuron triangle relaxations have an inherent precision ceiling | Multi-neuron relaxations; branching |
| **Depth compounding** | Looseness of intermediate bounds feeds the next layer's relaxation | Optimized bounds ($\alpha$-CROWN); LP or MILP tightening on selected neurons |
| **Large input regions** | More neurons become unstable | Input splitting; smaller regions |
| **Generator growth in zonotopes** | One new generator per unstable neuron | Sound order reduction |
| **Non-training-friendly networks** | Networks trained without verification in mind tend to have many unstable neurons | Certified or robust training; pruning |

[Inference] Networks trained with certified-training objectives (such as interval-bound or linear-relaxation-based losses) typically yield much tighter abstract bounds than standard training, though often at some cost in nominal accuracy.

---

### Refinement and Completeness

A single abstract pass is incomplete. **Refinement** shrinks the abstract error until the property is proved, a counterexample is found, or a resource limit is reached.

| Refinement Strategy | Idea |
| --- | --- |
| **Input splitting** | Partition the input region and analyze each part; bounds tighten as regions shrink |
| **ReLU (activation) splitting** | Branch on an unstable neuron into an active case and an inactive case; each branch has that ReLU linear, which removes its relaxation error |
| **Branch-and-bound (BaB)** | Combine bound propagation with a splitting heuristic and a queue of open subproblems |
| **Optimized bounds** | Optimize relaxation parameters ($\alpha$) and branching multipliers ($\beta$) by gradient ascent on the lower bound |
| **LP / MILP tightening** | Use a linear or mixed-integer solver to compute tighter bounds for selected neurons |
| **Multi-neuron constraints** | Add joint constraints over groups of ReLUs |
| **Intermediate-bound tightening** | Recompute intermediate layer bounds with the tighter method |

With ReLU splitting, once *all* unstable neurons in a subproblem are fixed, the network is affine on that subregion and the bound becomes exact, so BaB with bound propagation is **complete** for piecewise-linear networks given unlimited time. The exponential worst case remains, so in practice a timeout yields "unknown".

```mermaid
flowchart TD
    A["Property: region and postcondition"] --> F["Falsification attempt<br/>PGD or sampling"]
    F --> G{"Counterexample?"}
    G -- Yes --> Z["Falsified: replay on deployed model"]
    G -- No --> B["Fast abstract pass<br/>IBP or DeepZ"]
    B --> C{"Verified?"}
    C -- Yes --> V["Verified"]
    C -- No --> D["Tighter analysis<br/>DeepPoly / CROWN / alpha-CROWN"]
    D --> E{"Verified?"}
    E -- Yes --> V
    E -- No --> H["Branch: split input or unstable ReLU"]
    H --> I["Analyze subproblems<br/>with bound propagation"]
    I --> J{"All subproblems verified<br/>or counterexample found?"}
    J -- All verified --> V
    J -- Counterexample --> Z
    J -- Budget exhausted --> U["Unknown"]
    J -- Open subproblems --> H
```

**Example**

```python
import numpy as np


def verify_with_input_splitting(bound_fn, lo, hi, max_depth=10):
    """
    bound_fn(lo, hi) -> sound lower bound of the margin over the box [lo, hi].
    Returns "verified" or "unknown". A production verifier would also search for
    counterexamples so that it can return "falsified".
    """
    stack = [(lo, hi, 0)]
    while stack:
        l, h, depth = stack.pop()
        if bound_fn(l, h) > 0:
            continue                               # this sub-box is proved
        if depth >= max_depth:
            return "unknown"
        i = int(np.argmax(h - l))                  # split the widest dimension
        mid = (l[i] + h[i]) / 2
        h_left, l_right = h.copy(), l.copy()
        h_left[i], l_right[i] = mid, mid
        stack += [(l, h_left, depth + 1), (l_right, h, depth + 1)]
    return "verified"
```

Input splitting works well for low-dimensional inputs (for example compact controllers with a handful of state variables) and poorly for high-dimensional inputs such as images, where ReLU splitting is preferred.

---

### Floating-Point and Implementation Soundness

The soundness theorem holds for the abstract semantics. A software implementation adds risks:

| Risk | Description | Mitigation |
| --- | --- | --- |
| **Rounding in the analyzer** | Floating-point additions and multiplications in the bound computation can make a bound slightly too tight | Directed (outward) rounding or explicit error margins |
| **Real versus deployed arithmetic** | The proof is about real numbers, but the deployed network runs in float32, float16, or int8 | Verify the quantized artifact or add a rounding-error margin |
| **Non-deterministic reductions** | GPU summation order changes results between runs | Use margins; avoid relying on exact ties |
| **Export differences** | Operator semantics differ between frameworks | Analyze the exported graph that will be deployed |
| **Analyzer bugs** | The analyzer is software and may be wrong | Cross-check with another tool; replay boundary cases with attacks |

**Example**

```python
import numpy as np


def round_out(lo, hi, ulps=4):
    """Crude outward widening by a few units in the last place.
    This is a safeguard, NOT a rigorous proof of floating-point soundness: a rigorous
    treatment needs error bounds that account for the summation order of the matrix kernel."""
    for _ in range(ulps):
        lo, hi = np.nextafter(lo, -np.inf), np.nextafter(hi, np.inf)
    return lo, hi
```

[Unverified] Whether a given library implements floating-point-sound bound propagation by default varies by tool and version; check its documentation before relying on it for a safety claim.

---

### Property Types Handled by Abstract Interpretation

| Property | Formulation | Notes |
| --- | --- | --- |
| **Local robustness** | Margin lower bounds positive over an $\ell_p$ ball | Most common use; $\ell_\infty$ boxes are the natural input set |
| **Output range bounds** | Compute $[\underline{y},\overline{y}]$ over an input region | Directly supported by all domains |
| **Reachability** | Over-approximate $f(\mathcal{X}_{\text{pre}})$ and check disjointness from an unsafe set | Star sets and zonotopes preserve set shape |
| **Semantic perturbations** | Brightness, contrast, rotation, translation | Parameterized transformations are over-approximated and then analyzed (for example by interpolation-bounded abstractions) |
| **Equivalence and deviation** | Bound $\lVert f(x)-g(x)\rVert$ for two networks over a shared region | Analyze the difference network |
| **Monotonicity and relational properties** | Two-execution properties | Analyze a product network with linked inputs |
| **Closed-loop safety** | Propagate state sets through plant dynamics and controller network | Wrapping effect accumulates over time steps |

**Closed-loop formulation.** With dynamics $x_{t+1}=g(x_t,u_t)$ and controller $u_t=\pi_\theta(x_t)$, an abstract analysis iterates:

$$\mathcal{X}^\#_{t+1}=g^\#\big(\mathcal{X}^\#_t,\;\pi^\#_\theta(\mathcal{X}^\#_t)\big)$$

Safety holds if no $\mathcal{X}^\#_t$ intersects the unsafe set. Over long horizons the over-approximation can grow (the wrapping effect), so practical tools use set representations that preserve dependencies (star sets, zonotopes, Taylor models) and sometimes re-partition the state space. [Unverified] Tool support for closed-loop analysis with smooth activations (sigmoid, tanh) differs across tools.

---

### Evaluation Metrics

| Metric | Definition | Interpretation |
| --- | --- | --- |
| **Verified accuracy** | Fraction of test samples both correctly classified and proved robust at radius $\epsilon$ | Sound lower bound on true robust accuracy |
| **Certified radius** | Largest $\epsilon$ for which the analysis verifies a sample | Per-sample margin; usually reported as a distribution |
| **Bound tightness** | Gap between the sound lower bound and an attack-based upper estimate of the minimum margin | Direct measure of precision loss |
| **Verification rate versus time** | Fraction verified as a function of per-sample time budget | Practical cost-benefit curve |
| **Number of unstable neurons** | Count of neurons with $l<0<u$ at each layer | Predictor of difficulty |
| **Unknown rate** | Fraction of samples with no verdict | Must be reported, not hidden |

The three quantities are ordered:

$$\text{VerifiedAcc}_\epsilon\;\le\;\text{RobustAcc}_\epsilon\;\le\;\text{AttackAcc}_\epsilon$$

A large gap between the outer two indicates either weak analysis, weak attacks, or both. Narrowing it requires stronger attacks (to lower the right side) and tighter or complete verification (to raise the left side).

---

### Comparison with Other Verification Approaches

| Approach | One-Line Description | Complete? | Scalability | Counterexamples |
| --- | --- | --- | --- | --- |
| **Abstract interpretation (this topic)** | Propagate sound over-approximate sets layer by layer | No (unless combined with branching) | High | No |
| **SMT-based verification** | Encode network and negated property as constraints and solve for satisfiability | Yes for piecewise-linear networks | Limited | Yes |
| **MILP-based verification** | Encode ReLUs with binary variables and optimize | Yes | Limited | Yes |
| **Branch-and-bound with bound propagation** | Abstract interpretation inside a splitting loop | Yes (in the limit) | Moderate to high | Yes (via candidate checking) |
| **Randomized smoothing** | Certify a smoothed classifier by sampling | Probabilistic, for the smoothed model | Very high | No |
| **Adversarial attacks** | Search for violating inputs | No | High | Yes |

Abstract interpretation supplies the **fast, scalable "proof" side** and adversarial attacks supply the **fast "disproof" side**. Complete solvers are reserved for instances that neither resolves.

---

### Integration into a V&V Workflow

1. **Specify the property** precisely: region (in physical units), postcondition, margin, and numeric semantics.
2. **Falsify first** using attacks and sampling to remove properties that are simply false.
3. **Apply a fast abstract pass** (interval or zonotope) to discharge easy instances cheaply.
4. **Escalate** to tighter analyses (DeepPoly, CROWN, $\alpha$-CROWN) and then branch-and-bound for the remainder.
5. **Record evidence:** tool and version, domain and relaxation, parameters, timeouts, model hash, verdicts (verified, falsified, unknown), and runtime.
6. **Report honestly:** the unknown count belongs in the result, alongside verified accuracy.
7. **Re-verify** on any change to weights, preprocessing, quantization, or operating region.

**Key Points**

- Treat "unknown" as **not verified**.
- Verify the **deployed artifact** (same weights, same preprocessing, same numeric format), or state the difference as an assumption.
- Derive the perturbation size from the operational requirement (sensor noise budget, quantization step), and not from what the tool can prove.
- Use abstract interpretation results as **evidence within an assurance case**, together with statistical, empirical, and runtime-monitoring evidence.

---

### Tooling Landscape

| Tool | Approach | Notes |
| --- | --- | --- |
| **ERAN** | DeepZ, DeepPoly, RefineZono, kPoly, PRIMA-style analyses | Research framework for certification with abstract domains |
| **GPUPoly** | GPU-accelerated DeepPoly | Scaling DeepPoly to larger networks |
| **auto_LiRPA** | IBP, CROWN, $\alpha$-CROWN and related bound propagation in PyTorch | Also used for certified training |
| **alpha-beta-CROWN** | Bound propagation with optimized relaxations and branch-and-bound on GPU | Frequent top performer in verification competitions |
| **NNV** | Star-set and zonotope reachability (MATLAB) | Supports closed-loop and other network types |
| **nnenum** | Exact and approximate star-set enumeration | Complete mode plus performance heuristics |
| **PyRAT** | Abstract-interpretation-based analyzer | [Unverified] Check current feature set |
| **MN-BaB** | Multi-neuron constraints inside branch-and-bound | Precision-oriented |
| **Marabou** | SMT-based solver with a network-level reasoner that uses bound propagation for tightening | Combines abstract and complete techniques |
| **CORA, JuliaReach-based tools** | Set-based reachability for dynamical systems including learning-enabled components | Closed-loop analyses |

Publication details, supported layer types, and maintenance status of these tools change over time. [Unverified] Confirm capabilities against the documentation and repository of the version installed. The VNN-COMP benchmark series uses ONNX models and a common property format, which allows cross-tool comparison.

---

### Limitations

- **Incompleteness:** a single abstract pass cannot decide every true property. Precision depends heavily on the network and the region.
- **Region-local guarantees:** most proofs cover one input region. They do not establish global correctness.
- **Specification gap:** proving $\ell_p$ robustness does not prove semantic robustness for perception tasks.
- **Scalability limits remain:** very large networks or large regions leave many unstable neurons and yield loose bounds.
- **Real-arithmetic proofs:** applicability to float32, float16, or int8 deployments requires additional argument or precision-aware analysis.
- **Non-piecewise-linear and attention layers:** relaxations are looser and support is uneven across tools.
- **Sensitivity to training:** results can differ by orders of magnitude between a standard and a verification-friendly network of the same size.

---

### Common Pitfalls

- Reporting **unknown or timed-out instances as verified**, or omitting them from the denominator.
- Concluding a property is **false** because an abstract analysis failed to verify it.
- Using **boxes for deep networks** and concluding the network is not robust, when a tighter domain would verify it.
- Choosing the perturbation radius to make the analysis succeed, instead of deriving it from the requirement.
- **Mismatched input scaling** between the physical region and the network's normalized input.
- Verifying a **different artifact** (different quantization, export, or preprocessing) from the deployed one.
- Ignoring **floating-point soundness** in the analyzer, or claiming a proof for a deployed float16 model from a real-arithmetic analysis.
- Comparing domains using **different intermediate-bound methods** without controlling for them.
- Treating a proof of a **local** property as evidence of global behavior.
- Neglecting to **re-run** the analysis after retraining, pruning, or a change of operating region.

---

**Conclusion**

Abstract interpretation turns neural network verification into a scalable, sound over-approximation problem: choose an abstract domain, propagate an abstract element for the input region through affine and non-linear transformers, and check the resulting output element against the specification. Domains range from cheap boxes to correlation-preserving zonotopes, DeepPoly, and CROWN-style linear bounds, up to multi-neuron relaxations and star sets. The dominant source of imprecision is the relaxation of unstable ReLUs, which can be reduced by tighter intermediate bounds, optimized relaxation parameters, and branch-and-bound refinement that becomes complete for piecewise-linear networks in the limit. In practice the method is most effective as a layer in a pipeline, with adversarial falsification on one side and complete solvers on the other. Its results must be reported with explicit unknown counts, verified against the deployed artifact and numeric semantics, and linked to a well-justified specification.

**Related Topics**

- Specification of properties for neural network verification
- SMT-based verification (Reluplex, Marabou)
- MILP-based neural network verification
- Branch-and-bound verification and GPU-accelerated bound propagation
- Convex relaxation barrier and multi-neuron relaxations
- Star-set reachability and closed-loop verification of learning-enabled systems
- Certified and robust training (interval-bound and linear-relaxation-based objectives)
- Randomized smoothing and probabilistic certification
- Floating-point-sound and quantization-aware verification
- Verification of neural networks with smooth activations and attention layers
- Semantic perturbation verification (geometric and photometric transformations)
- Counterexample-guided repair of neural networks
- Assurance cases using formal verification evidence