## Specification of Properties for Neural Network Verification


### Overview

A **specification** in neural network (NN) verification is a precise, machine-checkable statement of what the network must (or must not) do. A verifier can only prove or refute a property that has been written down in a formal language it understands. Consequently, the specification is usually the *hardest and most consequential* artifact in the verification workflow: a perfect proof of the wrong property provides no safety value.

Formally, most NN verification queries take the form of an **input–output implication**:

$$\forall x \in \mathcal{X}_{\text{pre}}: \quad f_\theta(x) \in \mathcal{Y}_{\text{post}}$$

where $f_\theta : \mathbb{R}^n \to \mathbb{R}^m$ is the network, $\mathcal{X}_{\text{pre}} \subseteq \mathbb{R}^n$ is the **precondition** (input region), and $\mathcal{Y}_{\text{post}} \subseteq \mathbb{R}^m$ is the **postcondition** (allowed output region). Verification asks whether this statement holds; the equivalent **falsification** query asks for a counterexample:

$$\exists x \in \mathcal{X}_{\text{pre}}: \quad f_\theta(x) \notin \mathcal{Y}_{\text{post}}$$

Verifiers usually solve the second form: they search for a counterexample and, if none can exist, conclude the property holds.

In Verification & Validation (V&V) of software and robotic systems, specification work spans three layers:

1. **Requirement derivation:** turning hazards and system requirements into component-level, testable statements.
2. **Formalization:** encoding those statements as preconditions and postconditions over the network's input and output spaces.
3. **Adequacy assessment:** arguing that the formal properties, if proven, actually imply the intended requirement (the *specification gap*).

**Key Points**

- The specification, not the solver, is often the limiting factor: many meaningful perception requirements ("this is a pedestrian") cannot be expressed as a simple mathematical predicate over pixels.
- A verified property is a statement about the network *as a mathematical function*, under stated assumptions on the input region and arithmetic. It is not a statement about the real world.
- Properties must be **checkable** (expressible in a supported fragment: typically linear or polyhedral constraints), **meaningful** (traceable to a requirement), and **non-vacuous** (the precondition must be satisfiable and the postcondition must not be trivially true).

---

### Anatomy of a Verification Specification

A complete specification for a verifier has the following components.

| Component | Description | Example |
| --- | --- | --- |
| **Model** | The exact network being verified: architecture, weights, activation functions, numeric precision | ACAS Xu network 1_1 in ONNX format |
| **Input variables and domain** | Names, dimensions, units, and hard bounds of each input | 5 normalized sensor inputs, each in $[-1, 1]$ |
| **Precondition $\phi_{\text{in}}$** | Set of inputs over which the property must hold | $\|x - x_0\|_\infty \le 0.01$ |
| **Postcondition $\phi_{\text{out}}$** | Required relationship on outputs | Output 0 is not the argmax |
| **Assumptions** | Facts about the environment or preprocessing that are not proven | Input already normalized; camera calibrated |
| **Property type** | Safety (something bad never happens), reachability, equivalence, etc. | Local robustness |
| **Numeric semantics** | Real arithmetic vs. floating-point, precision, rounding | IEEE 754 float32 |
| **Tolerance** | Any slack in comparisons | Margin $\ge 10^{-6}$ |
| **Expected outcome** | The verdict the property is expected to yield, for regression testing | `unsat` (verified) |

```mermaid
flowchart TD
    A[System requirement<br/>and hazard analysis] --> B[Component-level requirement<br/>on the NN]
    B --> C[Choose property class<br/>robustness, safety, monotonicity, ...]
    C --> D[Define input region<br/>precondition]
    C --> E[Define output constraint<br/>postcondition]
    D --> F[Formalize in verifier format<br/>VNN-LIB, ONNX, tool API]
    E --> F
    F --> G[Sanity checks<br/>non-vacuity, satisfiability,<br/>sampling, falsification]
    G --> H{Specification<br/>adequate?}
    H -- No --> I[Refine requirement<br/>or property]
    I --> C
    H -- Yes --> J[Run verifier]
    J --> K[Verified / Falsified / Unknown]
    K --> L[Record result, assumptions,<br/>and residual specification gap]
```

---

### Input Specifications (Preconditions)

The precondition defines *where* the property must hold. Its shape determines which verification algorithms apply and how much the result is worth.

#### Common Input Set Shapes

| Shape | Definition | Verifier Support | Typical Use |
| --- | --- | --- | --- |
| **Box / hyper-rectangle** | $\underline{x}_i \le x_i \le \overline{x}_i$ | Universal | $\ell_\infty$ balls, sensor ranges |
| **$\ell_\infty$ ball** | $\|x - x_0\|_\infty \le \epsilon$ | Universal (it is a box) | Standard local robustness |
| **$\ell_2$ ball** | $\|x - x_0\|_2 \le \epsilon$ | Some tools; not a polytope | Norm-bounded perturbation |
| **$\ell_1$ ball** | $\|x - x_0\|_1 \le \epsilon$ | Polytope; supported by LP/MILP-based tools | Sparse perturbations |
| **Polytope** | $Ax \le b$ | Most complete and bound-propagation tools | Linear relationships among inputs |
| **Zonotope / star set** | $x = c + \sum_i \alpha_i g_i$, $\alpha_i \in [-1,1]$ | Reachability tools (e.g., NNV) | Structured perturbation sets |
| **Union of sets** | $\bigcup_j \mathcal{X}_j$ | Case-split, one query per set | Disjoint operating modes |
| **Semantic / parameterized set** | $x = T(x_0, \phi)$, $\phi \in \Phi$ | Requires the transform $T$ to be encoded in the network or approximated | Rotation, brightness, occlusion |
| **Data-manifold constrained set** | Perturbations restricted to a learned manifold | Research-level; typically approximate | Realistic variations |

#### Local versus Global Input Regions

- **Local property:** holds in a neighborhood of a specific input $x_0$. Cheap to verify, but each proof covers a single point's neighborhood. Aggregating many local proofs yields **verified robust accuracy** over a test set.
- **Global property:** holds over a large region or the entire domain (for example, all valid sensor readings). Far more informative, but far harder, and often not true of trained networks without design for it.

**Key Points**

- The **radius or size** of the region is a design decision. Too small yields a trivial proof; too large yields an unprovable (and possibly false) property. The choice must be justified from the operational domain, for example from sensor noise specifications or physical perturbation limits.
- A region defined in **normalized** input space must be converted from physical units carefully. Errors in scaling (dividing by the wrong standard deviation, for instance) are a common source of misleading verification results.
- **Domain constraints** (physical limits, valid combinations of features) should be part of the precondition. Ignoring them wastes verification effort on impossible inputs and may produce spurious counterexamples.

#### Encoding Preprocessing

The property should hold on the *raw system input*, not on the network's internal input, whenever possible. If preprocessing (normalization, resizing, color conversion) is affine, it can be folded into the first network layer, so that the verified region is expressed in physical units.

```python
import numpy as np


def fold_normalization(W1: np.ndarray, b1: np.ndarray, mean: np.ndarray, std: np.ndarray):
    """
    Network first layer computes W1 @ ((x_raw - mean) / std) + b1.
    Return (W1', b1') such that W1' @ x_raw + b1' gives the same result,
    so the verified input region can be specified in raw physical units.
    """
    W1p = W1 / std[None, :]
    b1p = b1 - W1p @ mean
    return W1p, b1p


def linf_box(x0_raw: np.ndarray, eps_raw: np.ndarray, lo: np.ndarray, hi: np.ndarray):
    """Input box in raw units, clipped to the physical domain [lo, hi]."""
    return np.maximum(x0_raw - eps_raw, lo), np.minimum(x0_raw + eps_raw, hi)
```

---

### Output Specifications (Postconditions)

The postcondition defines the *acceptable behavior*. Because verifiers reason about linear arithmetic over outputs, postconditions are usually expressed as linear inequalities.

#### Common Output Constraint Types

| Type | Formal Statement | Interpretation |
| --- | --- | --- |
| **Classification invariance (top-1)** | $f_{y}(x) > f_{k}(x)\;\;\forall k \ne y$ | Predicted class stays $y$ |
| **Margin** | $f_y(x) - \max_{k\ne y} f_k(x) \ge \gamma$ | Predicted class stays $y$ with confidence margin $\gamma > 0$ |
| **Class exclusion** | $f_j(x) \le f_k(x)$ for some specified $k$ | A given class is never selected over another |
| **Bounded output** | $\underline{y}_i \le f_i(x) \le \overline{y}_i$ | Output stays in a range (e.g., steering angle) |
| **Halfspace / linear constraint** | $c^\top f(x) + d \le 0$ | General linear relation among outputs |
| **Output deviation bound** | $\|f(x) - f(x_0)\|_p \le \eta$ | Regression stability |
| **Argmin / advisory constraint** | Selected action is (or is not) in a set | Control advisory properties |
| **Disjunction of constraints** | $\bigvee_j c_j^\top f(x) \le d_j$ | Non-convex acceptable set |
| **Probabilistic postcondition** | $\Pr[\text{property}] \ge 1-\delta$ | Certified under smoothing |

#### Property Negation and Counterexample Form

Verifiers typically negate the postcondition and search for an input satisfying the negation. For top-1 invariance with label $y$, the negation is a **disjunction** over competing classes:

$$\bigvee_{k \ne y} \; \big(f_k(x) - f_y(x) \ge 0\big)$$

A verifier proves the property by showing that each disjunct is infeasible over $\mathcal{X}_{\text{pre}}$ (often one query per competing class, or a combined reformulation). If any disjunct is feasible, the returned point is a **counterexample**.

```python
import numpy as np


def margin_constraints(num_classes: int, y: int):
    """
    Build rows C such that C @ f(x) > 0 for all rows iff class y is the strict argmax.
    Row k encodes f_y - f_k > 0 for k != y.
    """
    rows = []
    for k in range(num_classes):
        if k == y:
            continue
        r = np.zeros(num_classes)
        r[y], r[k] = 1.0, -1.0
        rows.append(r)
    return np.stack(rows)      # shape (K-1, K)


C = margin_constraints(num_classes=5, y=2)
print(C)
```

**Key Points**

- **Strict versus non-strict inequalities** matter, especially with ties at floating-point precision. State explicitly whether ties count as violations.
- Prefer **margin-based** postconditions ($\ge \gamma$) over raw arg-max equality where possible, because they are numerically more robust and correspond to higher confidence.
- Represent the postcondition as the **complement of the unsafe set** and define the unsafe set precisely; ambiguity here changes what "verified" means.

---

### Property Classes

#### 1. Local Robustness (Adversarial Robustness)

The most widely studied property: small perturbations of a specific input do not change the output decision.

$$\forall x' : \|x' - x_0\|_p \le \epsilon \;\Rightarrow\; \arg\max_k f(x')_k = \arg\max_k f(x_0)_k$$

Variants: **targeted** (no perturbation can reach a specific wrong class), **untargeted**, and **top-$k$** or **certified radius** (find the largest verified $\epsilon$). The **certified radius** is:

$$r^*(x_0) = \sup\{\epsilon \ge 0 : \text{robust within } B_p(x_0, \epsilon)\}$$

Verified robust accuracy at radius $\epsilon$ over dataset $\mathcal{D}$ is the fraction of samples that are both correctly classified and provably robust.

#### 2. Safety (Input–Output) Properties

A general precondition–postcondition statement, typical in control and decision networks. Example, from collision-avoidance advisory systems: "if the intruder is distant and approaching from the left, the advisory shall not be a strong left turn". These are the property style used in the ACAS Xu verification benchmark, whose properties are commonly expressed as bounds on normalized sensor inputs and constraints on the advisory scores.

#### 3. Reachability

Compute (or over-approximate) the **output reachable set**:

$$\mathcal{R}(\mathcal{X}_{\text{pre}}) = \{f_\theta(x) : x \in \mathcal{X}_{\text{pre}}\}$$

and check that $\mathcal{R}(\mathcal{X}_{\text{pre}}) \cap \mathcal{Y}_{\text{unsafe}} = \emptyset$. Reachability is the natural formulation for **closed-loop** analysis, where the network is a controller and one propagates state sets through repeated network and dynamics evaluations.

#### 4. Lipschitz and Sensitivity Properties

Bound how fast the output can change with the input:

$$\|f(x) - f(x')\|_q \le L\,\|x - x'\|_p \quad \forall x, x' \in \mathcal{X}$$

A small $L$ implies stability everywhere in $\mathcal{X}$ (global property), at the cost of typically loose bounds. Local Lipschitz bounds over a region are tighter.

#### 5. Monotonicity and Shape Constraints

Domain knowledge often requires monotonic relationships: for example, "increasing the intruder's proximity must not decrease collision-avoidance urgency". Formally, for feature $i$:

$$x_i \le x_i' \;\text{and}\; x_j = x_j'\;(j\ne i) \;\Rightarrow\; f_o(x) \le f_o(x')$$

This is a **relational property over two executions** (a *hyperproperty*), verified by encoding two copies of the network with linked inputs (a product construction).

#### 6. Equivalence and Refinement Properties

Compare two networks $f$ and $g$ (for example, original versus compressed or quantized):

$$\forall x \in \mathcal{X}: \; \|f(x) - g(x)\|_\infty \le \eta \quad\text{(approximate equivalence)}$$

or $\arg\max f(x) = \arg\max g(x)$ (top-1 equivalence). Essential for verifying that pruning, quantization, or distillation preserve behavior.

#### 7. Fairness and Individual-Consistency Properties

Sensitive-attribute invariance: changing a protected attribute (while keeping others fixed) does not change the decision:

$$\forall x \in \mathcal{X}: \; f(x_{\text{s}=a}, x_{\text{rest}}) = f(x_{\text{s}=b}, x_{\text{rest}})$$

Again a two-execution hyperproperty, usually applied to tabular models.

#### 8. Temporal and Closed-Loop Properties

For a learning-enabled controller in a feedback loop, specifications are statements over *trajectories*, for example in **Signal Temporal Logic (STL)**:

$$\varphi = \mathbf{G}_{[0,T]}\big(\text{dist}(t) \ge d_{\min}\big) \;\wedge\; \mathbf{F}_{[0,T]}\big(\|x(t)-x_{\text{goal}}\| \le \delta\big)$$

Here $\mathbf{G}$ means "always" and $\mathbf{F}$ means "eventually". Verification typically iterates reachable-set computations across time steps.

#### Summary of Property Classes

| Property Class | Type | Input Region | Verifier Support |
| --- | --- | --- | --- |
| Local robustness | Safety, local | $\ell_p$ ball around a sample | Very broad |
| Input–output safety | Safety | Polytope or box | Broad (SMT, MILP, bound propagation) |
| Reachability | Set-based | Set | Reachability tools (NNV, JuliaReach-based tools) |
| Lipschitz / sensitivity | Global or local | Region | Specialized estimators |
| Monotonicity | Hyperproperty | Region with linked pair | Product construction |
| Equivalence | Two-network | Region | Product construction, specialized tools |
| Fairness | Hyperproperty | Domain | Product construction |
| Temporal / closed-loop | Trajectory | Initial set | Reachability plus dynamics models |
| Probabilistic / smoothed | Probabilistic | Norm ball | Randomized smoothing |

---

### Specification Languages and Formats

| Format / Language | Purpose | Notes |
| --- | --- | --- |
| **ONNX** | Network model interchange | The de facto model format for benchmark competitions such as VNN-COMP |
| **VNN-LIB** | Property specification, a subset of SMT-LIB | Declares input variables `X_i`, output variables `Y_j`, and asserts linear constraints |
| **SMT-LIB** | General constraint format | Underlies SMT-based verifiers |
| **Marabou query format / API** | Solver-native properties | Python API for input bounds and output constraints |
| **Tool-native APIs** | e.g., auto_LiRPA `PerturbationLpNorm`, NNV set classes | Programmatic specification within Python or MATLAB |
| **DNNV / DNNP-style property DSL** | Higher-level property description that translates to solver formats | Used to run one property across multiple verifiers |
| **Signal Temporal Logic (STL)** | Trajectory properties | For closed-loop and cyber-physical systems |
| **Requirements in structured natural language** | Traceability | EARS templates, then manual formalization |

[Unverified] Tool-specific syntax, supported constraint fragments, and default semantics change between versions; consult the documentation of the exact tool version used.

#### VNN-LIB Example

A local-robustness style property in the VNN-LIB style (SMT-LIB subset). Input variables are `X_0 ... X_{n-1}`; output variables are `Y_0 ... Y_{m-1}`. The property is expressed as the **negation** of the desired postcondition, so that `unsat` means the property is verified.

```plaintext
; Input region: box around a nominal point, 3 inputs
(declare-const X_0 Real)
(declare-const X_1 Real)
(declare-const X_2 Real)

; Output variables: 3 classes
(declare-const Y_0 Real)
(declare-const Y_1 Real)
(declare-const Y_2 Real)

; Precondition
(assert (>= X_0 0.45)) (assert (<= X_0 0.55))
(assert (>= X_1 -0.10)) (assert (<= X_1 0.10))
(assert (>= X_2 0.20)) (assert (<= X_2 0.30))

; Negated postcondition: some class other than class 0 scores at least as high
(assert (or (>= Y_1 Y_0) (>= Y_2 Y_0)))
```

Reading the verdict: `unsat` means no input in the box violates the desired output, so the property holds; `sat` returns a counterexample; `timeout` or `unknown` means the verifier could not decide.

#### Programmatic Specification Example

The example below follows the style of a bound-propagation library API (`auto_LiRPA`-like). Class and argument names are illustrative and must be checked against the installed version.

```python
import torch
from auto_LiRPA import BoundedModule, BoundedTensor
from auto_LiRPA.perturbations import PerturbationLpNorm


def certify_local_robustness(model, x0: torch.Tensor, y0: int, eps: float, num_classes: int):
    """Returns (verified: bool, margin_lower_bounds: Tensor). Illustrative API usage."""
    bounded = BoundedModule(model, torch.empty_like(x0))
    ptb = PerturbationLpNorm(norm=float("inf"), eps=eps)
    x = BoundedTensor(x0, ptb)

    # Specification matrix C: row k encodes f_y0 - f_k for k != y0
    C = torch.zeros(1, num_classes - 1, num_classes)
    idx = [k for k in range(num_classes) if k != y0]
    for r, k in enumerate(idx):
        C[0, r, y0] = 1.0
        C[0, r, k] = -1.0

    lb, _ = bounded.compute_bounds(x=(x,), C=C, method="CROWN")
    return bool((lb > 0).all()), lb        # all margins provably positive => verified
```

---

### From Requirements to Formal Properties

#### Derivation Process

1. **Hazard analysis** (for example, HARA, FMEA, STPA) identifies how the ML component's misbehavior leads to harm.
2. **Component safety requirement:** a statement in the problem domain (for example, "the detector shall not miss a pedestrian within 20 m in rain").
3. **Decomposition into verifiable claims:** separate what can be *proved* about the network (local stability, output range) from what must be *tested or validated statistically* (recall on real pedestrians).
4. **Formalization:** define $\mathcal{X}_{\text{pre}}$ and $\mathcal{Y}_{\text{post}}$.
5. **Traceability:** link each formal property to its requirement, its justification, and the assumptions it depends on.

#### Requirement-to-Property Examples

| Natural-Language Requirement | Formal Property | Caveat |
| --- | --- | --- |
| "The controller shall never command a steering angle beyond ±30°." | $\forall x \in \mathcal{X}_{\text{valid}}: |f_{\text{steer}}(x)| \le 30$ | Requires a defensible $\mathcal{X}_{\text{valid}}$ covering all possible sensor readings, including faulty ones |
| "Small sensor noise shall not change the advisory." | Local robustness over an $\ell_\infty$ box sized from the sensor's noise specification | Only covers additive bounded noise; not drift, bias, or dropout |
| "If the obstacle is very close and centered, the system shall brake." | Precondition: obstacle-distance $\le d$, lateral offset $\le \delta$. Postcondition: brake output $\ge b_{\min}$ | Sensitive to how "very close" is encoded and normalized |
| "Higher risk shall not lead to a lower alert level." | Monotonicity in the risk input | Verified only over the specified region and for the chosen feature |
| "The compressed model shall behave like the reference model." | Approximate equivalence over the operational region | Says nothing about correctness of either model |
| "The image classifier shall recognize a stop sign despite lighting changes." | Robustness over a parameterized brightness/contrast transform | Requires the transform to be expressible; real-world lighting is not fully captured |

#### The Specification Gap

For high-dimensional perception, the formal property (for example, $\ell_\infty$ robustness) is a **proxy** for the real requirement (semantic correctness under natural variation). Proving the proxy does not establish the requirement.

| Gap Type | Description | Mitigation |
| --- | --- | --- |
| **Semantic gap** | Pixel-space norm balls do not capture meaningful variation (viewpoint, occlusion) | Parameterized or semantic perturbation sets; statistical and empirical testing |
| **Coverage gap** | Local proofs cover only a neighborhood of tested samples | Global properties where feasible; combine with statistical evidence over the distribution |
| **Completeness gap** | Requirement has more behaviors than the chosen properties capture | Systematic derivation from hazards; review for missing properties |
| **Assumption gap** | Proof relies on unstated assumptions (preprocessing, sensor model) | Explicit assumption register; runtime monitors for assumption violation |
| **Model gap** | Verified model differs from deployed (quantization, compiler, hardware) | Verify the deployed artifact; precision-aware verification; back-to-back tests |
| **Oracle gap** | "Correct" output is undefined or subjective for the region | Restrict to properties that do not need a labeled oracle (stability, bounds, relational properties) |

---

### Choosing Meaningful Parameters

| Parameter | Guidance | Anti-pattern |
| --- | --- | --- |
| **Perturbation radius $\epsilon$** | Derive from sensor error budgets, quantization step, or operational tolerance; report a robustness curve across radii | Selecting $\epsilon$ solely because the verifier can prove it |
| **Margin $\gamma$** | Choose from the required decision confidence or downstream tolerance | Using $\gamma = 0$ with floating-point ties |
| **Input domain bounds** | Physical limits plus a documented safety factor | Unbounded inputs that permit unrealistic values |
| **Set of samples** | Stratified across classes, conditions, and difficulty; include boundary and safety-critical cases | Verifying only easy, well-classified samples |
| **Norm $p$** | Reflect the actual perturbation model | Defaulting to $\ell_\infty$ when errors are structured |
| **Timeout** | Fixed in advance and recorded; treat timeouts as *unknown* | Silently dropping timed-out instances from reported results |

---

### Validating the Specification Itself

Specifications are code and can be wrong. Before running an expensive verifier:

1. **Satisfiability of the precondition:** confirm at least one input exists in $\mathcal{X}_{\text{pre}}$ (an empty precondition makes every property vacuously true).
2. **Non-triviality of the postcondition:** confirm that random or sampled inputs sometimes *violate* it for a deliberately weakened model or a perturbed variant, showing the property can fail.
3. **Consistency with the nominal sample:** confirm $x_0 \in \mathcal{X}_{\text{pre}}$ and $f(x_0) \in \mathcal{Y}_{\text{post}}$.
4. **Sampling-based falsification:** run PGD or random sampling inside the region; any violation found means the property is false and no proof will succeed.
5. **Known-answer tests:** run the verifier on toy networks whose answer is known, including a network that is trivially robust and one that is trivially non-robust.
6. **Mutation testing of the specification:** slightly tighten or relax bounds and confirm the verdict changes as expected.
7. **Cross-tool comparison:** verify with two independent tools and investigate disagreements.
8. **Expert review:** domain engineers should check that the property matches the intended requirement.

```python
import numpy as np


def sanity_check_spec(model_fn, x0, y0, lo, hi, n_samples=20000, seed=0):
    """
    Cheap checks before invoking a verifier.
    model_fn: numpy function mapping (N, d) -> (N, K) logits.
    """
    rng = np.random.default_rng(seed)
    assert np.all(lo <= hi), "Empty input box"
    assert np.all((x0 >= lo) & (x0 <= hi)), "Nominal point outside the precondition"
    assert int(np.argmax(model_fn(x0[None])[0])) == y0, "Nominal point already violates postcondition"

    xs = rng.uniform(lo, hi, size=(n_samples, len(x0)))
    preds = np.argmax(model_fn(xs), axis=1)
    violations = np.flatnonzero(preds != y0)
    return {
        "sampled": n_samples,
        "violations_found": int(len(violations)),
        "counterexample": xs[violations[0]] if len(violations) else None,
    }
```

If `violations_found > 0`, the property is false; no verifier can prove it, and the counterexample should be analyzed.

---

### Interpreting Verification Results Against the Specification

| Verdict | Meaning | Correct Follow-Up |
| --- | --- | --- |
| **Verified (unsat)** | Property holds over the stated region under the stated numeric semantics, assuming the tool is sound | Record property, region, tool, version, precision assumptions |
| **Falsified (sat) with counterexample** | A concrete input violates the property | Replay the counterexample on the *deployed* model; classify as true violation, spurious (tolerance, precision), or invalid input |
| **Unknown / timeout** | The tool could not decide | Refine (split the region, use tighter bounds, adjust budget); never report as verified |
| **Verified but vacuous** | Property holds only because the precondition is empty or postcondition trivial | Fix the specification |

**Counterexample triage**

- **Replay** the counterexample through the deployed inference pipeline in the deployed numeric precision; floating-point differences can turn a real-arithmetic counterexample into a non-issue (or the reverse).
- **Check input validity:** does the counterexample correspond to a physically possible input?
- **Classify severity** using the hazard analysis.
- **Feed back** valid counterexamples into training data (counterexample-guided repair) or into requirement refinement.

---

### Specification for Learning-Enabled and Closed-Loop Systems

When the network is embedded in a control loop, the relevant specification is over the **closed-loop system**, not the network alone.

**Closed-loop reachability formulation.** With plant dynamics $x_{t+1} = g(x_t, u_t)$ and network controller $u_t = \pi_\theta(x_t)$, the reachable state set evolves as:

$$\mathcal{X}_{t+1} = \{ g(x, \pi_\theta(x)) : x \in \mathcal{X}_t \}, \qquad \mathcal{X}_0 = \text{initial set}$$

The safety specification is $\mathcal{X}_t \cap \mathcal{X}_{\text{unsafe}} = \emptyset$ for all $t \in [0, T]$.

| Element | Specification Content |
| --- | --- |
| **Initial set** | Range of initial states, including uncertainty in state estimation |
| **Dynamics model** | Plant equations with disturbance bounds; model-form uncertainty |
| **Sensing model** | Measurement noise and delay bounds applied to controller inputs |
| **Unsafe set** | States violating safety (collision region, constraint violation) |
| **Goal set** | Target states for liveness ("eventually reach") properties |
| **Horizon** | Finite $T$; unbounded horizon requires invariant or barrier arguments |
| **Sampling and timing** | Control period, latency, actuation delay |

**Example: a discrete-time safety specification**

```python
from dataclasses import dataclass
import numpy as np


@dataclass
class ClosedLoopSpec:
    init_lo: np.ndarray            # lower bound of the initial state box
    init_hi: np.ndarray            # upper bound of the initial state box
    unsafe_lo: np.ndarray          # unsafe region as a box (illustrative)
    unsafe_hi: np.ndarray
    horizon: int                   # number of control steps T
    meas_noise: np.ndarray         # bound on sensor noise added to the controller input
    dist_bound: np.ndarray         # bound on the plant disturbance per step
    ctrl_period_s: float           # control period in seconds

    def unsafe_intersects(self, set_lo: np.ndarray, set_hi: np.ndarray) -> bool:
        """Conservative box-vs-box check used against an over-approximated reachable set."""
        return bool(np.all(set_lo <= self.unsafe_hi) and np.all(set_hi >= self.unsafe_lo))
```

**Key Points**

- Over-approximated reachable sets can suffer the **wrapping effect**, in which the over-approximation grows with each step, so long-horizon proofs become difficult. Specifications should state the horizon needed for the safety argument, not a larger one.
- Include **timing and sensing effects** in the specification; a controller verified in isolation may fail when delays and noise are added.
- For unbounded-time safety, consider **inductive invariants**, **control barrier functions**, or **runtime assurance** (a verified fallback controller), each of which has its own specification obligations.

---

### Specification for Perception Components

Perception (classification, detection, segmentation) is the hardest case to specify because the ground-truth relation is semantic.

| Approach | Specification Style | Limitation |
| --- | --- | --- |
| **Pixel-norm robustness** | $\ell_p$ ball in input space | Not semantically meaningful for large radii |
| **Parameterized transformations** | Brightness, contrast, small rotation, translation as low-dimensional parameters | Interpolation and resampling must be encoded; verifiers handle few parameters |
| **Feature-space properties** | Properties on embeddings or intermediate representations | Requires a justified link between feature space and semantics |
| **Contract-based decomposition** | Assume-guarantee: perception error bounded by $\Delta$; downstream verified under that assumption | The error bound $\Delta$ must itself be validated statistically |
| **Relational properties** | Consistency across views, sensors, or time (temporal smoothness) | Needs synchronized multi-input encoding |
| **Statistical specification** | Failure probability under a distribution | Not a proof; belongs with statistical methods |

**Assume-guarantee decomposition** is a common pattern: the downstream planner or controller is verified under an *assumption* about perception error, and that assumption is separately validated by testing:

$$\underbrace{\text{Perception error} \le \Delta}_{\text{validated statistically or empirically}} \;\wedge\; \underbrace{\text{Controller safe for all errors} \le \Delta}_{\text{verified formally}} \;\Rightarrow\; \text{System safe}$$

This contract makes the boundary between formal and empirical evidence explicit and auditable.

---

### Numerical and Implementation Semantics

Specifications must state how numbers are interpreted.

| Issue | Description | Recommendation |
| --- | --- | --- |
| **Real vs. floating-point arithmetic** | Many verifiers reason over real numbers; deployed networks run in float32, float16, or int8 | Specify the semantics; where feasible use floating-point-sound verification or add a rounding-error margin |
| **Quantization** | Quantized networks are different functions from their float counterparts | Verify the quantized artifact; specify integer semantics |
| **Non-determinism** | GPU reductions can change results slightly across runs | State tolerance; prefer margins over exact ties |
| **Operator semantics** | Differences in padding, pooling, or activation definitions between frameworks | Verify the exported graph (for example ONNX) that is actually deployed |
| **Preprocessing** | Resizing, JPEG decode, normalization | Fold affine steps into the model; specify non-affine steps as part of the assumptions |
| **Unsupported layers** | Verifier may not support certain operations (attention, normalization variants, custom ops) | Document the supported fragment and any approximations |

---

### Traceability and Documentation

A specification record should let an independent reviewer reproduce and challenge the result.

| Field | Content |
| --- | --- |
| **Property ID and title** | Unique identifier and human-readable name |
| **Source requirement / hazard** | Link to the requirement and hazard-log entries |
| **Model artifact** | File name, hash, version, export settings |
| **Precondition** | Formal definition, units, derivation of parameters |
| **Postcondition** | Formal definition, strictness, margins |
| **Assumptions** | Preprocessing, sensor model, numeric semantics |
| **Property class and rationale** | Why this property supports the requirement |
| **Known limitations** | What the property does not cover (specification gap) |
| **Tool and configuration** | Verifier name, version, algorithm, timeout, hardware |
| **Result** | Verdict, runtime, counterexample (if any) |
| **Residual risk and mitigations** | Runtime monitors, statistical evidence, fallback |

```python
from dataclasses import dataclass, field, asdict
import json


@dataclass
class PropertySpec:
    property_id: str
    requirement_ref: str
    model_sha256: str
    property_class: str                   # "local_robustness" | "safety_io" | "reachability" | ...
    precondition: dict                    # e.g., {"type": "linf_ball", "center_ref": "sample_017", "eps": 0.01}
    postcondition: dict                   # e.g., {"type": "top1_invariance", "label": 3, "margin": 1e-4}
    assumptions: list = field(default_factory=list)
    numeric_semantics: str = "real"
    limitations: list = field(default_factory=list)
    tool: dict = field(default_factory=dict)
    result: dict = field(default_factory=dict)


spec = PropertySpec(
    property_id="ROB-017",
    requirement_ref="REQ-PERC-042",
    model_sha256="<hash>",
    property_class="local_robustness",
    precondition={"type": "linf_ball", "center_ref": "sample_017", "eps": 0.01},
    postcondition={"type": "top1_invariance", "label": 3, "margin": 1e-4},
    assumptions=["inputs normalized to [0,1]", "affine preprocessing folded into layer 1"],
    limitations=["additive bounded noise only", "no geometric transformations"],
)
print(json.dumps(asdict(spec), indent=2))
```

---

### Tooling Landscape

| Tool | Approach | Specification Interface |
| --- | --- | --- |
| **Marabou** | SMT-based, complete for piecewise-linear networks | Python API, query files, VNN-LIB support |
| **alpha-beta-CROWN / auto_LiRPA** | Bound propagation plus branch-and-bound | Python API with perturbation objects and specification matrices; VNN-LIB support |
| **NNV** | Star-set reachability (MATLAB) | Set objects, closed-loop reachability |
| **ERAN / DeepPoly / DeepZ** | Abstract interpretation | Python interface, epsilon-ball specs |
| **Reluplex** (historical) | Simplex-based SMT | Early ACAS Xu verification |
| **MN-BaB, NeuralSAT, PyRAT, nnenum, Venus** | Various complete and incomplete methods | Typically VNN-LIB and ONNX |
| **DNNV** | Framework running one property across multiple verifiers | Property DSL and translation |
| **JuliaReach / NeuralVerification.jl** | Reachability and verification in Julia | Julia set-based API |
| **CORA** | Reachability (MATLAB), includes neural network dynamics | Set-based specs, STL support |
| **Randomized smoothing libraries** | Probabilistic certificates | Radius and confidence parameters |

The VNN-COMP series (International Verification of Neural Networks Competition) uses ONNX models and VNN-LIB specifications as standard inputs, which makes cross-tool comparisons practical. [Unverified] Supported layer types, constraint fragments, and format details evolve between competition editions; check the current benchmark repository and tool documentation.

---

### Relationship to Standards and Assurance

- **ISO/IEC 24029-2** provides methodology for using formal methods to assess neural network robustness, including guidance on selecting, applying, and managing them. The property categories it discusses (for example stability, sensitivity, relevance, reachability) map onto the property classes described above. [Unverified] Confirm exact category definitions against the published standard text.
- **Safety standards** (ISO 26262, ISO 21448, IEC 61508, DO-178C and its ML-related guidance) require that requirements are traceable to verification evidence; a formal property must therefore link to a requirement and to a hazard.
- **Assurance cases** (for example GSN or CAE) use verified properties as *evidence* for claims, with the specification gap and assumptions documented as **undercutting defeaters**.

---

### Common Pitfalls

- **Proving the wrong property:** a rigorous proof of $\ell_\infty$ robustness at a tiny radius does not establish safe behavior under real-world variation.
- **Vacuous specifications:** empty preconditions, contradictory constraints, or postconditions that hold for every network.
- **Choosing $\epsilon$ to fit the verifier** rather than from the operational domain.
- **Wrong units or normalization,** so the verified region does not correspond to the physical perturbation intended.
- **Ignoring domain constraints,** producing spurious counterexamples or wasted effort on invalid inputs.
- **Treating "unknown" or timeout as a pass,** or omitting hard instances from the reported results.
- **Verifying a different artifact** than the one deployed (different quantization, preprocessing, or export).
- **Ignoring floating-point semantics** when claiming soundness for the deployed system.
- **Verifying only easy samples,** which inflates verified robust accuracy.
- **Single-execution thinking for relational requirements:** monotonicity, fairness, and equivalence need two-execution (hyperproperty) encodings.
- **Neglecting closed-loop effects:** verifying the controller network alone without dynamics, noise, and delay.
- **Undocumented assumptions,** which make a proof impossible to audit or reuse after a system change.
- **No re-verification policy:** any change to weights, preprocessing, or operating domain invalidates prior results.

---

### Conclusion

Specifying properties for neural network verification is the discipline of converting safety-relevant requirements into precise, checkable, and non-vacuous statements: a precondition defining the input region, a postcondition defining acceptable outputs, and explicit assumptions and numeric semantics. Property classes such as local robustness, input–output safety, reachability, Lipschitz bounds, monotonicity, equivalence, and closed-loop temporal properties each serve different requirements and demand different verifier capabilities. Because many real requirements, especially for perception, cannot be expressed exactly, the specification gap must be made explicit and covered by complementary statistical, empirical, and runtime evidence, typically through assume-guarantee decomposition. Good practice includes validating the specification before verification, triaging counterexamples on the deployed artifact, treating unknown results honestly, and maintaining full traceability from requirement to property to tool configuration to result.

**Related Topics**

- ISO/IEC TR 24029 neural network robustness assessment
- SMT- and MILP-based neural network verification (Reluplex, Marabou)
- Bound propagation and abstract interpretation (interval, zonotope, DeepPoly, CROWN)
- Branch-and-bound verification and the VNN-COMP benchmarks
- Star-set reachability and closed-loop verification of learning-enabled systems
- Signal Temporal Logic and cyber-physical system falsification
- Control barrier functions and runtime assurance (Simplex architecture)
- Randomized smoothing and probabilistic certification
- Verification of quantized and compressed networks
- Hyperproperties: fairness, monotonicity, and equivalence checking
- Assume-guarantee contracts for perception and planning
- Counterexample-guided training and repair
- Assurance cases and safety arguments for ML components