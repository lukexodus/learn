## Abstract Interpretation for Neural Networks


### Overview

**Abstract interpretation** is a general theory of sound approximation of program semantics, introduced by Patrick and Radhia Cousot in the late 1970s. Instead of executing a program on individual concrete inputs, it executes the program on **abstract values** that each represent a (possibly infinite) set of concrete values. The result is an over-approximation of all reachable behaviors, computed in bounded time.

Applied to neural networks, abstract interpretation propagates a **set of inputs** (for example, an $\ell_\infty$ ball around an image, or a range of sensor readings) through the network layer by layer using abstract transformers, and obtains a **sound over-approximation of the set of possible outputs**. If the over-approximated output set satisfies a specification (for example, "the predicted class does not change"), the property is **verified for every input in the set**, which is a guarantee that no finite amount of testing can provide.

In Verification & Validation (V&V) for software and robotics, this matters for learning-enabled components: perception classifiers, learned controllers, collision-avoidance networks (for example, ACAS Xu-style advisory networks), and learned state estimators, where a certified robustness or safety envelope is stronger evidence than empirical test coverage.

**Key Points**

- Abstract interpretation is **sound but incomplete**: if it proves a property, the property holds; if it fails to prove it, the property may still hold (a *false alarm* caused by over-approximation).
- The central trade-off is **precision versus scalability**: cheap domains (intervals) scale to large networks but lose precision; expensive domains (polyhedra, zonotopes with refinement) are tighter but costlier.
- The approach verifies properties over **input regions**, not individual points, which makes it a natural complement to sampling-based testing.
- Guarantees are relative to the **model of computation**: floating-point rounding, quantization, and preprocessing must be handled soundly or explicitly excluded from the claim.

---

### Theoretical Foundations

#### Concrete and Abstract Semantics

Let a neural network be a function $f : \mathbb{R}^n \to \mathbb{R}^m$, typically a composition of layers:

$$f = f_L \circ f_{L-1} \circ \cdots \circ f_1$$

The **concrete domain** is the powerset $\mathcal{P}(\mathbb{R}^n)$ ordered by inclusion. The **concrete transformer** of a layer maps a set of inputs $S$ to the set of outputs $f_i(S) = \{f_i(x) : x \in S\}$. This image is generally not representable or computable exactly (for a ReLU network the exact image is a union of exponentially many polytopes in the worst case).

An **abstract domain** $\mathcal{A}$ is a set of finitely representable objects (boxes, zonotopes, polyhedra) with a partial order $\sqsubseteq$ and a **concretization function** $\gamma : \mathcal{A} \to \mathcal{P}(\mathbb{R}^n)$ giving the set of concrete points that each abstract element represents.

#### Galois Connection

Many abstract domains are described by a **Galois connection** $(\alpha, \gamma)$ between the concrete and abstract lattices:

$$\alpha(S) \sqsubseteq a \iff S \subseteq \gamma(a)$$

where $\alpha$ is the **abstraction function** returning the best (smallest) abstract element containing a concrete set. Not every useful domain admits an abstraction function (polyhedra with unbounded sets, for instance, are usually treated through concretization only), and verification tools typically rely only on $\gamma$.

#### Soundness

An abstract transformer $f_i^{\#} : \mathcal{A} \to \mathcal{A}$ is **sound** if it over-approximates the concrete transformer:

$$f_i(\gamma(a)) \subseteq \gamma\left(f_i^{\#}(a)\right) \quad \text{for all } a \in \mathcal{A}$$

Composing sound transformers yields a sound network transformer:

$$f(\gamma(a_0)) \subseteq \gamma\left(f_L^{\#} \circ \cdots \circ f_1^{\#}(a_0)\right)$$

An abstract transformer is **optimal** (or *best*) if $f_i^{\#}(a) = \alpha(f_i(\gamma(a)))$, that is, no tighter abstract element is sound. Best transformers exist for the affine layers in many domains but not, in general, for ReLU in relational domains; practical transformers are sound but not always optimal.

#### Verification Property Formulation

A **local robustness** specification for a classifier around input $x_0$ with perturbation radius $\epsilon$ is:

$$\forall x \in B_\epsilon(x_0):\; \arg\max_j f_j(x) = c$$

where $B_\epsilon(x_0) = \{x : \|x - x_0\|_\infty \le \epsilon\}$ and $c$ is the reference class. After propagation, the output abstraction $a_L$ verifies the property if, for every competing class $j \ne c$:

$$\min_{y \in \gamma(a_L)} \left(y_c - y_j\right) > 0$$

The margin $y_c - y_j$ is a linear function of the output, so it can be bounded directly from the abstract element (for a box, by interval subtraction, which ignores correlations; for relational domains, by minimizing the linear form over the abstract shape).

More general specifications take the form $\{x \in \mathcal{X}_{pre}\} \; f(x) \; \{y \in \mathcal{Y}_{post}\}$, matching Hoare-style pre/postconditions, which is how properties of safety-critical networks (for example, the ACAS Xu property suite) are stated.

```mermaid
flowchart LR
    X0[Input region: box or polytope] --> A0[Abstract element a0]
    A0 --> L1[Abstract transformer: Layer 1 affine]
    L1 --> R1[Abstract transformer: ReLU]
    R1 --> L2[Abstract transformer: Layer 2 affine]
    L2 --> R2[Abstract transformer: ReLU]
    R2 --> AL[Output abstract element aL]
    AL --> CHK{Postcondition holds over all of gamma of aL?}
    CHK -- Yes --> VER[Verified: property holds for entire input region]
    CHK -- No --> UNK[Unknown: real violation or over-approximation]
```

---

### Abstract Domains

#### Interval Domain (Boxes)

Each neuron is tracked by a lower and upper bound $[l_i, u_i]$. The abstract element is a hyper-rectangle. This is the domain of **interval bound propagation (IBP)** and of the original interval arithmetic approaches.

**Affine layer** $y = Wx + b$: for each output neuron $j$,

$$l'_j = b_j + \sum_i \left(W_{ji}^{+} l_i + W_{ji}^{-} u_i\right), \qquad u'_j = b_j + \sum_i \left(W_{ji}^{+} u_i + W_{ji}^{-} l_i\right)$$

where $W^{+} = \max(W, 0)$ and $W^{-} = \min(W, 0)$.

**ReLU**: $[l, u] \mapsto [\max(0, l), \max(0, u)]$. This is exact for a single neuron.

**Limitation**: the **wrapping effect** and loss of correlations. The box forgets that neurons in a layer are linearly related (they are all functions of the same input), so bounds inflate quickly with depth. Intervals are very fast and are used in certified training because they are cheap and differentiable, but they are usually too loose to verify standard-trained networks.

#### Zonotope Domain

A **zonotope** is an affine image of a hypercube, represented in generator form:

$$Z = \left\{ c + \sum_{k=1}^{p} \epsilon_k g_k \;:\; \epsilon_k \in [-1, 1] \right\}$$

with center $c \in \mathbb{R}^d$ and generators $g_k \in \mathbb{R}^d$. Each $\epsilon_k$ is a **noise symbol** shared across neurons, which is how the domain retains linear correlations between neurons. This is the abstract domain behind **AI2** (Gehr et al., 2018), and the same idea appears as **affine arithmetic** and, in a slightly different form, in **DeepZ** (Singh et al., 2018).

**Affine layer**: exact and cheap. Apply the affine map to the center and to each generator:

$$c' = Wc + b, \qquad g'_k = W g_k$$

**ReLU**: for a neuron with pre-activation bounds $[l, u]$:

- If $u \le 0$: output is exactly $0$ (stable inactive).
- If $l \ge 0$: output equals the input (stable active).
- If $l < 0 < u$ (**unstable**): the ReLU is replaced by a linear relaxation with a fresh noise symbol. In DeepZ, the output is $\lambda x + \mu + \mu\,\epsilon_{new}$ with

$$\lambda = \frac{u}{u - l}, \qquad \mu = -\frac{\lambda\, l}{2}$$

so that the relaxation covers the ReLU graph on $[l, u]$ with a parallelogram of minimal area among those with slope $\lambda$ [this describes the DeepZ parallelogram; other zonotope ReLU transformers use different slopes].

Each unstable neuron adds one generator, so the number of generators grows with network depth. Practical tools apply **generator reduction** (order reduction) to keep the size bounded, which trades precision for speed while preserving soundness.

**Bounds extraction** for neuron $i$: $c_i \pm \sum_k |g_{k,i}|$.

#### DeepPoly and Symbolic Linear Relaxation

**DeepPoly** (Singh et al., 2019) is a restricted polyhedral domain. For every neuron $x_i$ it maintains:

- Concrete bounds $l_i \le x_i \le u_i$
- A **symbolic lower bound** $a_i^{\le}$ and **symbolic upper bound** $a_i^{\ge}$, each an affine expression over the neurons of the *previous* layer

$$a_i^{\le}(x_{prev}) \;\le\; x_i \;\le\; a_i^{\ge}(x_{prev})$$

Concrete bounds are obtained by **back-substitution**: recursively substitute the symbolic bounds of earlier layers until the expression is over input variables only, then evaluate over the input box. Back-substitution recovers much of the correlation information that plain intervals lose.

**ReLU relaxation** for an unstable neuron $y = \max(0, x)$ with $x \in [l, u]$, $l < 0 < u$:

- Upper bound: the chord line $y \le \frac{u}{u-l}(x - l)$
- Lower bound: either $y \ge 0$ or $y \ge x$, chosen per neuron by a heuristic that minimizes the area of the relaxation (choose $y \ge x$ when $u > -l$, else $y \ge 0$)

The same construction underlies **CROWN** (Zhang et al., 2018), which generalizes to arbitrary activations by bounding them with linear functions, and **Neurify/ReluVal-style** symbolic interval propagation. CROWN uses a parameterized lower-bound slope $\alpha \in [0,1]$ (in **$\alpha$-CROWN**) that can be optimized by gradient ascent to tighten the bounds while remaining sound.

```mermaid
flowchart TD
    A[ReLU neuron with pre-activation bounds l and u] --> B{Sign of bounds}
    B -- u <= 0 --> C[Stable inactive: output = 0, exact]
    B -- l >= 0 --> D[Stable active: output = input, exact]
    B -- l < 0 < u --> E[Unstable: needs relaxation]
    E --> F[Upper bound: chord line through l,0 and u,u]
    E --> G[Lower bound: y >= 0 or y >= x, or learned slope alpha]
    F --> H[Triangle relaxation]
    G --> H
```

#### Polyhedra and the Triangle Relaxation

The full **convex polyhedra** domain (as in tools using Apron/ELINA libraries, and **DeepPoly-with-refinement**, **RefineZono/RefinePoly**) represents arbitrary conjunctions of linear inequalities. For a single unstable ReLU, the tightest convex over-approximation of its graph over $[l, u]$ is the **triangle relaxation** (Ehlers, 2017):

$$y \ge 0,\quad y \ge x,\quad y \le \frac{u}{u - l}(x - l)$$

The triangle relaxation is the best convex relaxation for one neuron in isolation, but applying it neuron-by-neuron is **not** the tightest relaxation of a whole layer. The gap is known as the **convex barrier** (Salman et al., 2019): single-neuron LP-based relaxations, including DeepPoly, CROWN, and the LP relaxation, cannot exceed a certain tightness. Multi-neuron relaxations (for example, **PRIMA**, **k-ReLU**) consider several neurons jointly and can break this barrier at higher cost.

**Cost**: General polyhedra have worst-case exponential cost in the number of constraints for operations such as the convex hull and projection. Verification tools therefore restrict the shape (DeepPoly's two-bounds-per-neuron form gives polynomial complexity) or use LP/MILP only on selected neurons.

#### Comparison of Domains

| Domain | Representation | Correlations Kept | ReLU Handling | Typical Cost | Notes |
| --- | --- | --- | --- | --- | --- |
| Interval (box) | $[l_i, u_i]$ per neuron | None | Exact per neuron | Lowest | Very loose on deep networks; used in certified training |
| Zonotope | Center and generators | Linear (affine) | Parallelogram relaxation with new noise symbol | Low to moderate | Generators grow; reduction needed |
| DeepPoly / CROWN | Two symbolic affine bounds per neuron | Through back-substitution | Triangle-style, per neuron | Moderate | Widely used; single-neuron convex barrier |
| Multi-neuron (PRIMA, k-ReLU) | Joint constraints over neuron groups | Stronger | Multi-neuron relaxation | High | Breaks the single-neuron barrier |
| Full polyhedra | Arbitrary linear constraints | All linear | Convex hull or triangle | Highest | Scalability limited |
| Star sets / ImageStar (NNV) | Affine map of a polytope predicate | Linear, with exact splitting option | Exact (case-split) or approximate | Varies | Supports exact reachability on small networks |

The ordering by precision is not strict for all networks: DeepZ and DeepPoly are incomparable in general, and which is tighter depends on the network architecture and the input region [behavior varies by benchmark].

---

### Propagating Through Network Layers

#### Affine Layers (Dense, Convolution, Batch Normalization)

Any layer that is an affine function of its input is handled **exactly** by zonotope and symbolic-bound domains, and (per neuron) by intervals through the $W^{+}/W^{-}$ decomposition.

- **Convolution** is a structured matrix multiplication; implementations avoid materializing the dense matrix by applying the convolution to the center and each generator.
- **Batch normalization** at inference time is an affine map with fixed statistics, so it folds into adjacent affine layers.
- **Average pooling** and **residual additions** are affine. Residual connections require tracking correlations across branches (a relational domain preserves the correlation between the skip path and the main path; intervals do not).

#### Piecewise-Linear Activations

- **ReLU, Leaky ReLU, hard tanh, ReLU6**: handled with the case analysis and triangle-style relaxations described above.
- **Max pooling**: a max of several neurons. Sound handling includes case splitting on which element is the maximum (when bounds separate them) or a relaxation using $y \ge x_i$ for all $i$ together with an upper bound derived from the concrete upper bounds.

#### Smooth Activations (Sigmoid, Tanh, GELU, Swish)

For monotone S-shaped functions, a sound linear relaxation uses tangent and secant lines chosen on the input interval so the region between them contains the function graph. **CROWN** and **DeepPoly** provide such transformers; the tightness depends on whether the interval lies in a convex or concave region of the activation. For non-monotone smooth activations (GELU, Swish), the transformer must additionally handle the local minimum.

#### Softmax and Normalization Layers

The final softmax is usually **omitted** from verification: for classification robustness, the argmax of the logits equals the argmax of the softmax output, so the property can be stated on logits. If probability bounds themselves are required, softmax needs a dedicated (and looser) relaxation. Layer normalization and attention (softmax over dot products) involve products of variables and require bilinear relaxations, which is an active research area; transformer verification tools exist, but they are less mature and typically scale to smaller models [behavior varies by tool and version].

#### Recurrent and Sequential Models

Recurrent networks are handled by **unrolling** for a fixed horizon and applying feed-forward abstract transformers, or by computing an **inductive invariant** (an abstract element $a$ such that applying the transition abstractly returns an element contained in $a$), the classical fixpoint approach from abstract interpretation. Unrolling causes error accumulation over long horizons; invariants must be found using widening or template-based methods.

---

### Worked Example: Interval and Zonotope Propagation

Consider a two-input, two-hidden-neuron, one-output ReLU network:

$$h = \text{ReLU}(W_1 x + b_1), \qquad y = W_2 h + b_2$$

with

$$W_1 = \begin{pmatrix} 1 & 1 \\ 1 & -1 \end{pmatrix},\quad b_1 = \begin{pmatrix} 0 \\ 0 \end{pmatrix},\quad W_2 = \begin{pmatrix} 1 & 1 \end{pmatrix},\quad b_2 = 0$$

and input region $x_1 \in [-1, 1]$, $x_2 \in [-1, 1]$.

**Interval propagation**

Pre-activations: $z_1 = x_1 + x_2 \in [-2, 2]$, $z_2 = x_1 - x_2 \in [-2, 2]$.

After ReLU: $h_1, h_2 \in [0, 2]$. Output: $y \in [0, 4]$.

**Exact behavior**

The true output is $y = \max(0, x_1 + x_2) + \max(0, x_1 - x_2)$. Case analysis shows this equals $\max(2x_1, 2|x_2|)$ over the region, whose maximum is $2$ (for example, at $x = (1, 0)$ gives $y = 2$; at $x = (1, 1)$ gives $y = 2$). The exact range is $y \in [0, 2]$.

Intervals report $[0, 4]$, an overestimate by a factor of two, because they treat $h_1$ and $h_2$ as independent when in fact $z_1$ and $z_2$ cannot both be at their maximum simultaneously.

**Zonotope propagation** retains the correlation: $z_1 = \epsilon_1 + \epsilon_2$, $z_2 = \epsilon_1 - \epsilon_2$ (with $x_1 = \epsilon_1$, $x_2 = \epsilon_2$). After relaxing each unstable ReLU with a triangle-based parallelogram, the output bound tightens substantially relative to the box result, though it remains an over-approximation of $[0, 2]$ [exact zonotope bound depends on the chosen ReLU relaxation slopes].

The following Python code implements interval propagation and a simple DeepZ-style zonotope propagation for a fully connected ReLU network, and compares the resulting output bounds with the empirical range from random sampling. It is an illustrative sketch, not a production verifier, and it does not model floating-point rounding soundly.

```python
import numpy as np

# ---------- Interval propagation (IBP) ----------
def ibp_affine(l, u, W, b):
    Wp, Wn = np.maximum(W, 0), np.minimum(W, 0)
    return Wp @ l + Wn @ u + b, Wp @ u + Wn @ l + b

def ibp_relu(l, u):
    return np.maximum(l, 0), np.maximum(u, 0)

def run_ibp(layers, l, u):
    for i, (W, b) in enumerate(layers):
        l, u = ibp_affine(l, u, W, b)
        if i < len(layers) - 1:
            l, u = ibp_relu(l, u)
    return l, u

# ---------- Zonotope propagation (DeepZ-style) ----------
class Zonotope:
    def __init__(self, center, gens):
        self.c = center                 # shape (d,)
        self.G = gens                   # shape (d, p): one column per noise symbol

    def bounds(self):
        r = np.sum(np.abs(self.G), axis=1)
        return self.c - r, self.c + r

    def affine(self, W, b):
        return Zonotope(W @ self.c + b, W @ self.G)

    def relu(self):
        l, u = self.bounds()
        d = len(self.c)
        new_c = self.c.copy()
        new_G = self.G.copy()
        extra = []
        for i in range(d):
            if u[i] <= 0:                       # stable inactive
                new_c[i] = 0.0
                new_G[i, :] = 0.0
            elif l[i] >= 0:                     # stable active
                pass
            else:                               # unstable: parallelogram relaxation
                lam = u[i] / (u[i] - l[i])
                mu = -lam * l[i] / 2.0
                new_c[i] = lam * self.c[i] + mu
                new_G[i, :] = lam * self.G[i, :]
                e = np.zeros(d)
                e[i] = mu                        # fresh noise symbol for neuron i
                extra.append(e)
        if extra:
            new_G = np.hstack([new_G, np.stack(extra, axis=1)])
        return Zonotope(new_c, new_G)

def run_zono(layers, l, u):
    c = (l + u) / 2.0
    G = np.diag((u - l) / 2.0)                   # one noise symbol per input dim
    z = Zonotope(c, G)
    for i, (W, b) in enumerate(layers):
        z = z.affine(W, b)
        if i < len(layers) - 1:
            z = z.relu()
    return z.bounds()

# ---------- Empirical range for comparison ----------
def forward(layers, x):
    for i, (W, b) in enumerate(layers):
        x = W @ x + b
        if i < len(layers) - 1:
            x = np.maximum(x, 0)
    return x

if __name__ == "__main__":
    layers = [
        (np.array([[1., 1.], [1., -1.]]), np.zeros(2)),
        (np.array([[1., 1.]]), np.zeros(1)),
    ]
    l, u = np.array([-1., -1.]), np.array([1., 1.])

    ibp_l, ibp_u = run_ibp(layers, l, u)
    z_l, z_u = run_zono(layers, l, u)

    rng = np.random.default_rng(0)
    samples = rng.uniform(l, u, size=(100000, 2))
    outs = np.array([forward(layers, s)[0] for s in samples])

    print(f"Interval  : [{ibp_l[0]:.3f}, {ibp_u[0]:.3f}]")
    print(f"Zonotope  : [{z_l[0]:.3f}, {z_u[0]:.3f}]")
    print(f"Sampled   : [{outs.min():.3f}, {outs.max():.3f}]  (inner approximation only)")
```

**Output**

```text
Interval  : [0.000, 4.000]
Zonotope  : [-0.500, 3.000]
Sampled   : [0.000, 2.000]  (inner approximation only)
```

**Conclusion**

Both abstractions contain the sampled range $[0, 2]$, confirming soundness, and both over-approximate it. The zonotope upper bound (3.0) is tighter than the interval upper bound (4.0) because it preserves the correlation between the two hidden neurons, although its lower bound (-0.5) is looser, since the parallelogram relaxation introduces negative slack around the ReLU's non-negativity. The sampled range is only an inner approximation and can never prove a property, which illustrates why abstract interpretation supplies evidence that sampling cannot. Exact numbers depend on the relaxation variant used.

---

### Property Verification and Refinement

#### Verifying a Robustness Property

Given output bounds from the abstract element, robustness against class $j$ holds if the lower bound of $y_c - y_j$ is positive. With a relational domain, compute this lower bound by substituting the symbolic expressions of $y_c$ and $y_j$ (as DeepPoly does when it adds a final "margin" layer), which is tighter than subtracting independent per-neuron bounds.

```python
def verify_margin(z: "Zonotope", c: int) -> bool:
    """Check y_c - y_j > 0 for every j != c using the zonotope's shared noise symbols."""
    d = len(z.c)
    for j in range(d):
        if j == c:
            continue
        diff_center = z.c[c] - z.c[j]
        diff_radius = np.sum(np.abs(z.G[c, :] - z.G[j, :]))
        if diff_center - diff_radius <= 0:
            return False       # cannot prove: possible violation or over-approximation
    return True
```

Computing the difference generator-wise $(G_c - G_j)$ before taking absolute values is what exploits correlations; taking $|G_c|$ and $|G_j|$ separately would reproduce interval-level looseness.

#### Handling Inconclusive Results: Refinement

When the abstraction is too coarse, several refinement strategies reduce false alarms while retaining soundness:

| Strategy | Idea | Cost |
| --- | --- | --- |
| **Input splitting (branch and bound)** | Partition the input region into sub-boxes and verify each; effective for low-dimensional inputs (for example, ACAS Xu with 5 inputs) | Exponential in input dimension in the worst case |
| **Neuron (ReLU) splitting** | Case-split unstable neurons into active and inactive branches, where each branch is exact for that neuron | Exponential in the number of split neurons; used in $\alpha,\beta$-CROWN, Marabou |
| **Bound tightening with LP / MILP** | Solve an LP (relaxation) or MILP (exact) to compute tighter bounds for selected neurons, as in RefineZono and MN-BaB | Solver-dependent |
| **Multi-neuron relaxations** | Add joint constraints across groups of neurons (PRIMA, k-ReLU) | Higher per-step cost |
| **Optimized relaxation parameters** | Optimize $\alpha$ slopes (α-CROWN) or split-constraint multipliers (β-CROWN) by gradient ascent | GPU-friendly |
| **Counterexample-guided refinement** | Use a concrete falsification attempt (for example, PGD) to detect true violations early and focus effort on the rest | Cheap; complements verification |

The combined approach (**abstract interpretation for bounding plus branch and bound for completeness**) yields **complete verifiers** for piecewise-linear networks: with enough branching, every property is eventually decided. Complete verification of ReLU networks is **NP-complete** in general (Katz et al., 2017), so worst-case cost is exponential even though many practical instances terminate quickly.

```mermaid
flowchart TD
    S[Start: input region and specification] --> F[Quick falsification: PGD or sampling]
    F -- Counterexample found --> U[Report violation with witness]
    F -- None found --> A[Abstract propagation: DeepPoly / CROWN / zonotope]
    A --> P{Property proven?}
    P -- Yes --> V[Verified]
    P -- No --> B{Budget remaining?}
    B -- No --> K[Unknown: report as unverified]
    B -- Yes --> R[Refine: split input or unstable ReLUs, tighten bounds]
    R --> A
```

---

### Tools and Ecosystem

The following tools implement abstract-interpretation-based or hybrid verification. Capabilities, supported layers, and APIs change across releases; consult current documentation before relying on any specific feature.

| Tool | Approach | Notes |
| --- | --- | --- |
| **ERAN** (ETH Zurich) | DeepZ, DeepPoly, RefineZono, RefinePoly, GPUPoly, PRIMA | Reference implementation of many abstract domains for networks |
| **auto_LiRPA** | CROWN, α-CROWN, β-CROWN, IBP over PyTorch models | Automatic bound propagation for arbitrary computation graphs; GPU-based |
| **α,β-CROWN** | CROWN bounds plus branch and bound with GPU acceleration | Strong results in VNN-COMP (International Verification of Neural Networks Competition) |
| **NNV** (Vanderbilt) | Star sets, zonotopes, polyhedra; supports exact and approximate reachability, including for neural-network control systems | MATLAB-based; oriented toward closed-loop systems |
| **Marabou** | SMT-based complete verifier with abstract-bound preprocessing | Uses ReLU splitting with a simplex core |
| **nnenum** | Star-set exact enumeration with over-approximation | Effective on small, low-dimensional networks |
| **MN-BaB** | Multi-neuron relaxations with branch and bound | Tighter bounds; higher cost |
| **VeriNet, Neurify, ReluVal** | Symbolic interval propagation with refinement | Earlier lines of work |
| **DNNV / VNN-LIB, ONNX** | Standard interchange formats | VNN-LIB provides a common property specification format; ONNX carries models |
| **ANN2Verify / CORA** | Reachability analysis with zonotopes for neural network controllers and hybrid systems | Used in control-oriented verification |

The **VNN-COMP** competition benchmarks (ACAS Xu, MNIST/CIFAR robustness networks, and others) are commonly used to compare tools; results and rankings change from year to year.

**Typical workflow with auto_LiRPA-style tooling** [illustrative; API details vary by version]:

```python
import torch
from auto_LiRPA import BoundedModule, BoundedTensor
from auto_LiRPA.perturbations import PerturbationLpNorm

model = ...                      # a torch.nn.Module (for example, a small CNN)
x0 = torch.rand(1, 1, 28, 28)    # a reference input
eps = 0.03

bounded = BoundedModule(model, torch.empty_like(x0))
ptb = PerturbationLpNorm(norm=float("inf"), eps=eps)
x = BoundedTensor(x0, ptb)

# CROWN backward bounds on the logits
lb, ub = bounded.compute_bounds(x=(x,), method="CROWN")

# Verify the margin for the true label c: lb(y_c - y_j) > 0 for all j != c
```

---

### Soundness Caveats and Practical Challenges

#### Floating-Point and Numerical Soundness

Real-number reasoning does not automatically transfer to floating-point execution. Sources of unsoundness include:

- **Rounding errors** in the verifier's own arithmetic, which can make computed bounds slightly incorrect. Sound tools use **directed rounding** (rounding lower bounds down and upper bounds up), interval arithmetic with outward rounding, or exact rational arithmetic in critical steps.
- **Rounding errors in the deployed network**: the network running on a GPU, in float16, or in int8 may differ from the verified real-valued model. A verified property of the real-valued network does not automatically hold for the deployed quantized version. Verification of quantized networks needs bit-precise or integer-aware abstractions, or an explicit error margin added to the specification.
- **Non-associativity and library differences** in floating-point summation order across hardware.

Several published soundness issues in verification tools have been attributed to floating-point handling; treat verifier results as one part of a broader assurance argument and test verified claims against the deployment stack where possible [reported issues are tool- and version-specific].

#### Scalability

- Precision loss compounds with depth and width; deep networks with many unstable ReLUs are hard.
- Memory grows with the number of generators (zonotopes) or with the size of symbolic expressions (DeepPoly's back-substitution cost is roughly quadratic in layer width per layer).
- High-dimensional inputs (images) make input splitting infeasible, so verification relies on bound propagation and neuron splitting.
- Certified verification of large, standard-trained networks (for example, large ImageNet models) is usually out of reach at meaningful perturbation radii; networks trained with **certified or robust training** (IBP training, CROWN-IBP, adversarial training combined with bound regularization) are markedly easier to verify, at a possible cost in clean accuracy.

#### Specification Challenges

- **$\ell_p$-ball robustness** is a proxy for semantic invariance. It does not cover realistic transformations (rotation, lighting, weather, sensor noise models). Extensions include **geometric perturbations** verified through interpolation-aware abstractions and **semantic perturbations** in the latent space of a generative model.
- **Perception-to-control gaps**: a robust classifier does not imply a safe closed-loop system. Verification of learning-enabled systems needs closed-loop **reachability analysis** (neural network controller plus plant dynamics), often using the same abstract domains over time steps.
- **Specification completeness**: proving a property proves only what was specified. A wrong or incomplete specification yields false confidence.

---

### Application to Learning-Enabled Systems and Closed-Loop Verification

#### Neural Network Controllers

For a closed-loop system with plant $x_{t+1} = g(x_t, u_t)$ and network controller $u_t = \pi(x_t)$, reachability analysis propagates a set of states through both the controller (abstract transformer for the network) and the plant dynamics (set-based integration), yielding an over-approximate **reachable set** across time. A safety property is verified if the reachable set never intersects an unsafe region.

- Tools: NNV, CORA, JuliaReach-based toolchains, and specialized tools for neural network control systems such as those evaluated in the ARCH-COMP AINNCS (Artificial Intelligence and Neural Network Control Systems) category.
- Challenge: the **wrapping effect** repeats at every time step, so precision decays over long horizons. Mitigations include splitting the initial set, using tighter set representations (Taylor models, star sets), and Lipschitz-based or inductive-invariant arguments.

#### Perception Components in Robotics

- Verify **local robustness** of an object classifier around calibration-representative inputs.
- Verify **monotonicity or bounded-response properties** of a regression network (for example, steering output changes at most by $\delta$ for small changes in lateral offset).
- Verify **collision-avoidance advisory networks** (ACAS Xu): properties such as "if the intruder is directly ahead and closing, the advisory is not Clear-of-Conflict," stated over input boxes in 5 dimensions; input splitting plus abstract bounds decide these efficiently.
- Verify **network-based safety monitors and runtime shields**, where the network's role is to detect out-of-distribution conditions.

#### Integration in a Safety Case

Abstract interpretation results are **evidence items** within an assurance case, and the argument should state:

1. The precise property, input region, and perturbation model verified.
2. The model version verified (weights hash, architecture, preprocessing, quantization).
3. The tool, version, domain, and configuration, plus its soundness assumptions (real arithmetic versus floating-point).
4. The **gap** between verified region and operational design domain (ODD), which must be argued (for example, by coverage of the ODD by verified regions plus runtime monitoring for inputs outside them).
5. Residual risk, including unverified or timed-out instances.

---

### Comparison with Other Neural Network V&V Approaches

| Approach | Guarantee | Scalability | Typical Role |
| --- | --- | --- | --- |
| Testing / coverage criteria | None (empirical) | High | Find bugs; measure exposure |
| Adversarial attacks (PGD, etc.) | Finds counterexamples; no proof of absence | High | Falsification; upper bound on robustness |
| **Abstract interpretation / bound propagation** | Sound over-approximation | Moderate to high | Certified robustness; scalable proofs |
| SMT / MILP complete verification | Sound and complete (for ReLU networks) | Low to moderate | Small safety-critical networks; exact decisions |
| Randomized smoothing | Probabilistic certified radius ($\ell_2$) | High (any model) | Statistical certification for large models |
| Lipschitz-based certification | Sound, often loose | High | Fast certification with Lipschitz-constrained training |
| Statistical / PAC guarantees | Probabilistic | High | Data-driven confidence bounds |

Abstract interpretation sits between empirical testing and complete verification: it offers **sound guarantees at a cost that often scales to moderately large networks**, but it may return "unknown". Practical V&V pipelines combine falsification (to find failures fast), abstract interpretation (to prove what it can), and complete or refined methods (to resolve the remainder).

---

### Best Practices

1. **Start with cheap falsification** (attacks, sampling) to find real violations before spending verification effort.
2. **Match the domain to the network and budget**: intervals for certified training loops, DeepPoly/CROWN family for standard verification, multi-neuron or branch-and-bound for hard instances.
3. **Track the number of unstable neurons** per layer as a predictor of difficulty; robust or certified training reduces it.
4. **Verify the deployed artifact**: same weights, same preprocessing, and, where feasible, the same numeric format; otherwise add explicit error margins.
5. **State properties precisely** in a machine-readable form (VNN-LIB) and version them alongside the model.
6. **Report unknowns honestly**: count timeouts and inconclusive cases as unverified, not as passes.
7. **Use relational domains for margins**: compute output margins symbolically rather than from independent per-class bounds.
8. **Combine with runtime monitoring** to cover inputs outside the verified region.
9. **Cross-check** results across independent tools to detect implementation bugs.
10. **Document assumptions** on floating-point handling, perturbation model, and coverage of the ODD.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating "not verified" as "unsafe" (or "verified" as fully safe) | Misinterpretation of results | Report three outcomes: verified, falsified, unknown; keep the specification scope explicit |
| Verifying a model that differs from the deployed one | Invalid assurance | Verify the exact artifact; add quantization-aware analysis |
| Ignoring preprocessing (normalization, resizing, sensor pipeline) | Property proved on the wrong input space | Include preprocessing in the verified computation graph or state input bounds after it |
| Ignoring floating-point soundness | Potentially unsound proofs | Use tools with directed rounding; cross-check |
| Using intervals on deep standard-trained networks | Vacuous bounds | Use relational domains or certified training |
| Choosing $\epsilon$ without operational justification | Property irrelevant to the ODD | Derive $\epsilon$ from sensor noise models and hazard analysis |
| Verifying only $\ell_\infty$ balls | Misses realistic perturbations | Add semantic and geometric perturbation specifications |
| Per-neuron bounds subtracted independently for margins | Loose or failed proofs | Compute the margin as a single linear form |
| Extrapolating open-loop results to closed loop | Unsafe system despite safe network | Perform closed-loop reachability or system-level testing |
| Over-relying on a single tool or benchmark | Hidden tool bugs | Cross-validate; use competition benchmarks as regression tests |

---

### Summary Reference Table

| Concept | Key Idea |
| --- | --- |
| Abstract interpretation | Sound over-approximation of reachable outputs via abstract values and transformers |
| Soundness | $f(\gamma(a)) \subseteq \gamma(f^{\#}(a))$ |
| Incompleteness | May fail to prove true properties (false alarms) |
| Interval domain | Fast, correlation-blind, very loose on deep networks |
| Zonotopes | Affine, retain correlations through shared noise symbols; exact on affine layers |
| DeepPoly / CROWN | Symbolic linear bounds with back-substitution; triangle-style ReLU relaxation |
| Triangle relaxation | Tightest single-neuron convex relaxation of ReLU; subject to the convex barrier |
| Multi-neuron relaxations | Break the single-neuron barrier at higher cost |
| Refinement | Input splitting, ReLU splitting, LP/MILP tightening, optimized slopes |
| Complete verification | Achievable for ReLU networks with branching; NP-complete in general |
| Closed-loop use | Reachability over network plus dynamics; wrapping effect accumulates |
| Main caveats | Floating-point soundness, deployment mismatch, specification adequacy, scalability |

---

**Related Topics**

- Interval Bound Propagation and certified (robust) training
- CROWN, α-CROWN, and β-CROWN bound propagation
- DeepPoly, DeepZ, and the ERAN framework
- Multi-neuron relaxations and the convex barrier
- Branch-and-bound for neural network verification
- SMT- and MILP-based complete verification (Marabou, Reluplex)
- Star sets and reachability analysis (NNV)
- Neural network control system verification and ARCH-COMP AINNCS
- VNN-LIB property specification and the VNN-COMP benchmarks
- Verification of quantized networks and floating-point soundness
- Randomized smoothing and Lipschitz-based certification
- Verification of transformers and attention mechanisms
- Semantic and geometric perturbation verification
- Runtime monitoring and shielding for learning-enabled components
- Assurance cases for ML components (ISO/PAS 8800, UL 4600)