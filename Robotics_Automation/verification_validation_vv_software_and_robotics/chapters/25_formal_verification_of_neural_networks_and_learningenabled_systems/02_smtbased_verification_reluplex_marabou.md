## SMT-Based Verification (Reluplex, Marabou)


### Overview

**SMT-based neural network verification** encodes a trained network and a safety property as a set of constraints, and asks a **Satisfiability Modulo Theories (SMT)** style solver whether the constraints can be satisfied together. If a satisfying assignment exists, it is a **counterexample** to the property. If the solver proves no assignment exists, the property is **verified**.

The approach became prominent with **Reluplex** (Katz et al., CAV 2017), an SMT solver specialized for networks with Rectified Linear Unit (ReLU) activations, which extended the **simplex** algorithm for linear real arithmetic with lazy handling of ReLU constraints. Its successor, **Marabou** (Katz et al., CAV 2019), is an open-source framework whose current version, **Marabou 2.0** (Wu et al., CAV 2024), is a versatile formal analyzer for neural networks. Its scope now covers verification, reachability-style queries, explanation generation, proof production, and more.

In Verification & Validation (V&V) of software and robotic systems, SMT-based verification is a **complete** method for piecewise-linear networks: given enough time and memory, it returns either a proof or a concrete counterexample. Its strength is exactness and counterexample generation. Its weakness is scalability, since the underlying problem is NP-complete.

**Key Points**

- The verification query is a conjunction of (a) linear constraints from affine layers, (b) piecewise-linear constraints from activations such as ReLU, (c) the input precondition, and (d) the **negated** postcondition. Satisfiable means the property is violated; unsatisfiable means it holds.
- SMT-based methods are **sound and complete** for piecewise-linear networks under the assumptions of the encoding (real arithmetic, exact model). Incomplete methods such as bound propagation trade completeness for speed.
- Practical verification of even modest networks can be expensive. Reluplex-style solvers are typically applied to small and medium networks (such as compact controllers) and to targeted properties.
- Solver verdicts hold for the *encoded* network under the solver's numeric semantics. Floating-point behavior of the deployed model is a separate concern and must be addressed explicitly.

---

### Background: SAT, SMT, and Linear Real Arithmetic

| Concept | Description |
| --- | --- |
| **SAT** | Decide whether a Boolean formula has a satisfying assignment |
| **SMT** | SAT extended with background theories (arithmetic, arrays, bit-vectors) |
| **Linear Real Arithmetic (LRA)** | Theory of linear (in)equalities over the reals; decidable in polynomial time by linear programming |
| **DPLL(T)** | Architecture pairing a SAT-style search engine with a theory solver (here, a simplex-based LRA solver) |
| **Lazy encoding** | Handle hard constraints only when the current assignment violates them, instead of expanding them upfront |
| **Conflict / lemma** | Reason a partial assignment is infeasible, used to prune the search |

A network is a composition of affine maps and non-linear activations. Affine parts are LRA. The non-linearity is what makes the problem hard.

**ReLU constraint.** For a hidden neuron with pre-activation $b$ and post-activation $f$:

$$f = \text{ReLU}(b) = \max(0, b)$$

This is a disjunction: either ($b \le 0 \wedge f = 0$) or ($b \ge 0 \wedge f = b$). A network with $N$ ReLUs has up to $2^N$ combinations of active and inactive **phases**. Exhaustive enumeration is infeasible in general, so solvers avoid it through lazy case splitting and aggressive bound tightening.

**Complexity.** Verification of ReLU networks against even simple properties is NP-complete (shown in the Reluplex paper). No algorithm can be expected to scale polynomially in the worst case, which motivates heuristics and abstraction.

---

### Encoding a Network as Constraints

Consider a fully connected network. For layer $\ell$ with weights $W^{(\ell)}$ and biases $c^{(\ell)}$:

$$b^{(\ell)} = W^{(\ell)} f^{(\ell-1)} + c^{(\ell)}, \qquad f^{(\ell)} = \text{ReLU}(b^{(\ell)})$$

Reluplex and Marabou split each ReLU neuron into two variables, a **backward-facing** variable $b$ (the weighted sum) and a **forward-facing** variable $f$ (the output after activation). This split lets affine equations be handled by the simplex core and non-linear relations be handled separately.

| Symbol | Meaning |
| --- | --- |
| $x_i$ | Input variables (bounded by the precondition) |
| $b_j, f_j$ | Pre- and post-activation variables of hidden neuron $j$ |
| $y_k$ | Output variables |
| **Equations** | $b_j = \sum_i w_{ji} f_i + c_j$ (linear, in the simplex tableau) |
| **ReLU pairs** | $(b_j, f_j)$ with constraint $f_j = \max(0, b_j)$ (non-linear, handled lazily) |
| **Bounds** | $\ell_v \le v \le u_v$ for every variable $v$ |

**Verification query construction.**

1. Add the input precondition as bounds or linear constraints over $x$.
2. Add the network equations and ReLU constraints.
3. Add the **negation** of the desired postcondition over $y$.
4. Ask the solver for satisfiability.

For the postcondition "$y_0 > y_1$" the negation is "$y_0 \le y_1$". A `SAT` answer yields an input $x^*$ with $y_0 \le y_1$, a counterexample. An `UNSAT` answer proves the postcondition for the whole input region.

---

### Reluplex

#### Core Idea

Reluplex extends the **simplex** method for linear programming so that it can handle ReLU constraints **lazily**. It first solves the *linear relaxation* (ignoring the ReLU relations), then repairs violations one at a time.

Its key insight is that many ReLU constraints in a given query never need to be case-split, because the linear constraints and bounds already force the neuron into one phase. Reluplex therefore postpones case splits until unavoidable.

#### Simplex Background

Simplex maintains a **tableau** expressing *basic* variables in terms of *non-basic* variables, and an **assignment** $\alpha$ mapping each variable to a value. Non-basic variables sit at one of their bounds. The invariants are:

- Every equation of the tableau holds under $\alpha$.
- Non-basic variables satisfy their bounds.

If some basic variable violates a bound, simplex **pivots**: it swaps a violating basic variable with a non-basic one to move toward feasibility. If no pivot can repair the violation, the problem is infeasible (`UNSAT`).

#### Reluplex Calculus (Conceptual)

Reluplex adds rules to handle ReLU pairs $(b, f)$ whose current assignment violates $f = \max(0, b)$.

| Rule | Purpose |
| --- | --- |
| **Pivot** | Standard simplex pivot to change which variables are basic |
| **Update** | Change the value of a non-basic variable (and update dependent basic variables) |
| **Failure** | Declare `UNSAT` when the assignment cannot be repaired within bounds |
| **Success** | Declare `SAT` when all equations, bounds, and ReLU constraints hold |
| **ReLU repair (update-b / update-f)** | Fix a violated pair $(b,f)$ by adjusting one of the two variables to restore $f = \max(0,b)$ |
| **Case split (PL split)** | Split on a ReLU pair into active branch ($b \ge 0, f = b$) and inactive branch ($b \le 0, f = 0$) |
| **Derived bounds / deduction** | Tighten variable bounds from the tableau rows to detect fixed phases early |

The procedure repeatedly:

1. Runs simplex to satisfy the linear part.
2. If a ReLU pair is violated, tries to repair it by updating one of its variables (cheap; no branching).
3. If repair attempts start looping or a violation is persistent, performs a **case split**.
4. Applies bound derivation to prune infeasible branches.

```mermaid
flowchart TD
    A[Start: linear constraints, bounds,<br/>ReLU pairs] --> B[Run simplex on linear part]
    B --> C{Linear part<br/>feasible?}
    C -- No --> U[UNSAT for this branch]
    C -- Yes --> D{All ReLU pairs<br/>satisfied?}
    D -- Yes --> S[SAT: return assignment<br/>as counterexample]
    D -- No --> E[Pick violated ReLU pair]
    E --> F{Repair budget<br/>exceeded?}
    F -- No --> G[Update b or f to fix pair]
    G --> B
    F -- Yes --> H[Case split on the pair]
    H --> I[Branch: inactive<br/>b <= 0, f = 0]
    H --> J[Branch: active<br/>b >= 0, f = b]
    I --> B
    J --> B
    U --> K{More open branches?}
    K -- Yes --> B
    K -- No --> R[UNSAT: property verified]
```

**Key Points**

- Reluplex is **sound and complete** for ReLU networks: it terminates with `SAT` or `UNSAT`. Termination is guaranteed by the bounded number of case splits, although the runtime can be exponential.
- The lazy strategy is what made it competitive on networks that eager encodings could not handle.
- The **original Reluplex implementation** is largely historical. Its ideas were absorbed into and extended by Marabou.

#### Landmark Application: ACAS Xu

Reluplex was demonstrated on the ACAS Xu family of collision-avoidance networks (a set of 45 networks, each with 6 hidden layers of 50 ReLUs). The properties, expressed over five normalized sensor inputs and five advisory outputs, included statements such as "if the intruder is far away and moving slowly, the advisory is not a strong turn". Verification found genuine violations in some networks and proved others, which showed that SMT-based methods could give results on realistic safety-critical controllers. [Unverified] The exact numbers of proved, falsified, and timed-out properties per network should be taken from the original publication.

---

### Marabou

#### Origins and Purpose

Marabou is the successor to Reluplex. Its current version is described in the paper *Marabou 2.0: A Versatile Formal Analyzer of Neural Networks* (CAV 2024). The paper is a comprehensive system description of version 2.0, discussing the architecture and the major features and components introduced since its initial release. Marabou is described there as a maturing formal analyzer for neural-network-enabled systems that is under active development.

#### System Architecture

Marabou performs satisfiability checking of linear and non-linear constraints that represent both the network and its property. The architecture is divided into a versatile **front end** and a high-performance **back end**. The back end's core engine integrates an SMT solver, a network-level reasoner, and a proof module.

| Component | Role |
| --- | --- |
| **Front end** | Reads networks (NNet, ONNX, TensorFlow), reads property files or Python API calls, builds an `InputQuery` |
| **`InputQuery`** | Object storing the constraints of a verification query |
| **Preprocessor** | Rewrites and simplifies the query before solving |
| **Network-level Reasoner** | Maintains the network architecture and performs analyses that need it, such as propagating input bounds layer by layer, used as an incomplete procedure or as in-processing bound tightening |
| **Engine / SMT core** | Simplex-based decision procedure with case splitting over piecewise-linear constraints |
| **Proof module** | Produces certificates of unsatisfiability |
| **Python API (Maraboupy)** | Load networks, add constraints, solve, query results |

```mermaid
flowchart LR
    subgraph FE[Front End]
        A[Network file<br/>NNet, ONNX, TF] --> C[InputQuery]
        B[Property<br/>file or Python API] --> C
    end
    subgraph BE[Back End]
        C --> P[Preprocessor<br/>rewrites and simplifications]
        P --> E[Engine]
        E --> S[SMT core<br/>simplex plus case splits]
        E --> N[Network-level Reasoner<br/>bound propagation, symbolic bounds]
        E --> PR[Proof module<br/>UNSAT certificates]
        N --> S
    end
    S --> R[Result<br/>SAT with assignment,<br/>UNSAT, timeout or unknown]
```

#### Marabou 2.0 Highlights

According to the system description, compared with its predecessor, Marabou 2.0:

- employs a new build and test system;
- has an optimized core system architecture;
- runs an improved decision procedure and abstract interpretation techniques;
- handles a wider range of activation functions;
- supports proof production;
- supports additional input formats;
- contains a more powerful Python API.

Initially, Marabou supported only the ReLU and Max constraints. In Marabou 2.0, over ten types of non-linear constraints are supported (the complete list is in the extended version of the paper). One preprocessing pass that had become a runtime bottleneck in Marabou 1.0 was accelerated by roughly 60 times through a data-structure optimization.

At VNN-COMP 2023, one source reports that Marabou 2.0 placed second overall and was the top-performing CPU-based verifier. [Unverified] Verify competition rankings against the official VNN-COMP report before citing them.

#### Supported Inputs and Interfaces

| Interface | Description |
| --- | --- |
| **Command-line binary** | `build/Marabou` executable with network and property files |
| **Maraboupy (Python)** | Networks can be supplied in TensorFlow, ONNX, or NNet formats, and piecewise-linear constraints can be added to the network variables to encode a property |
| **Property files** | Text or VNN-LIB style property description for command-line use |
| **ONNX** | The Python script also supports networks in ONNX format |

Marabou is built from source using CMake, with dependencies such as Boost and pybind11 handled during the build. A shared library for the Python API is produced during the build, and the API is then imported from Python or Jupyter. Wheel packaging infrastructure for `maraboupy` has also been proposed in the repository. [Unverified] Installation options (source build versus pip wheel) and supported Python versions change between releases; consult the current README.

---

### Marabou Solving Techniques

Marabou combines several techniques beyond the basic Reluplex loop. The following describes the main families and their purposes. Exact defaults and option names vary by version.

#### 1. Bound Tightening

Tight variable bounds make ReLU phases *fixed* (a neuron with $b \le 0$ is always inactive; with $b \ge 0$ always active), which removes case splits.

| Technique | Idea |
| --- | --- |
| **Interval bound propagation** | Propagate input intervals forward through layers |
| **Symbolic bound propagation** | Keep linear expressions of inputs for each neuron to reduce the dependency loss of plain intervals |
| **DeepPoly-style relaxations** | Linear lower and upper relaxations of each ReLU for tighter bounds |
| **Simplex-based bound tightening** | Derive bounds from tableau rows during search |
| **LP-based tightening** | Solve small LPs per neuron for the tightest linear bounds (costly but strong) |
| **Backward analysis** | Propagate output-side requirements back toward inputs |

Phase-fixing follows directly. For a ReLU with pre-activation bounds $[\ell, u]$:

| Bounds | Phase | Effect |
| --- | --- | --- |
| $u \le 0$ | Inactive | $f = 0$; ReLU removed |
| $\ell \ge 0$ | Active | $f = b$; ReLU becomes identity |
| $\ell < 0 < u$ | **Unstable** | Requires relaxation or case split |

Verification difficulty correlates strongly with the number of **unstable** neurons, so tighter bounds usually pay off.

#### 2. Case-Splitting Heuristics

When splitting is required, the choice of *which* ReLU to split on and *which branch first* strongly affects performance. Marabou offers several branching strategies, for example choosing by estimated impact on the bounds, or by ordering related to network depth or the amount of violation. [Unverified] Option names and default strategies vary across releases; check the documentation of the installed version.

#### 3. Divide-and-Conquer and Parallelism

The input region can be partitioned into sub-regions solved independently (in parallel, on multiple cores). A sub-region that is shown infeasible needs no further work; a sub-region returning `SAT` ends the query with a counterexample. This is effective for local-robustness queries where the region is a box.

#### 4. Sum-of-Infeasibilities (SoI) Search

Rather than pure case-splitting, SoI treats satisfiability as an **optimization** problem: minimize the total violation of the piecewise-linear constraints, and use local search over phase patterns guided by the current LP solution. It can find counterexamples quickly on satisfiable queries and is included in Marabou's decision procedure. [Unverified] Details of how SoI is scheduled relative to simplex-based search depend on the release; confirm in the documentation.

#### 5. Proof Production

Marabou 2.0 can generate formal certificates of unsatisfiability. The system description states that Marabou produced certificates for 113 of the 180 benchmarks tested, with only mild overhead from proof generation and certification. Proof production matters for V&V because it reduces the need to fully trust the solver implementation: a separate, simpler **proof checker** can validate the certificate. The related research direction is a certified proof checker for neural network verification.

**Key Points**

- Not all queries can currently be certified; certificate coverage is a limitation to record in an assurance argument.
- A certified `UNSAT` still depends on the correctness of the encoding of the property and network, which the certificate does not validate.

#### 6. Other Analyses Supported Beyond Plain Verification

The Marabou 2.0 paper and related work describe uses that go beyond a single yes/no verification query. Examples include:

- **Formal explainability (XAI):** finding minimal sets of input features that provably determine an output.
- **Specifications on neural activation patterns:** properties of hidden neurons, which shed light on the internal decision process.
- **Network-level analyses** such as computing tight output bounds, and reasoning about certain neural network controllers and closed-loop systems.
- **Repair and analysis workflows:** using counterexamples to guide retraining or analysis.

[Unverified] Consult the extended paper and documentation for the exact feature list in your version.

---

### Working Example: Encoding and Solving a Query with Maraboupy

The example below shows the typical structure of a verification script. Class and method names follow the Maraboupy documentation at the time of writing, but they may differ in your installed version. Check the API reference.

```python
import numpy as np
from maraboupy import Marabou, MarabouCore

# Load a network. Formats supported include NNet, ONNX, and TensorFlow.
network = Marabou.read_onnx("controller.onnx")     # or Marabou.read_nnet("net.nnet")

input_vars = network.inputVars[0].flatten()
output_vars = network.outputVars[0].flatten()

# --- Precondition: an L-infinity box around a nominal point x0 ---
x0 = np.array([0.5, -0.1, 0.25])
eps = 0.02
for i, v in enumerate(input_vars):
    network.setLowerBound(v, x0[i] - eps)
    network.setUpperBound(v, x0[i] + eps)

# --- Negated postcondition ---
# Desired property: output 0 is the strict argmax, i.e. y0 > y1 and y0 > y2.
# Negation is a disjunction: (y1 >= y0) OR (y2 >= y0).
# Each disjunct is checked as a separate query, so that each is a plain conjunction.
def check_disjunct(j: int):
    net = Marabou.read_onnx("controller.onnx")
    ins = net.inputVars[0].flatten()
    outs = net.outputVars[0].flatten()
    for i, v in enumerate(ins):
        net.setLowerBound(v, x0[i] - eps)
        net.setUpperBound(v, x0[i] + eps)
    # y_j - y_0 >= 0
    net.addInequality([outs[j], outs[0]], [-1.0, 1.0], 0.0)   # -y_j + y_0 <= 0
    options = Marabou.createOptions(verbosity=0, timeoutInSeconds=300)
    exit_code, vals, stats = net.solve(options=options)
    return exit_code, vals

results = {}
for j in (1, 2):
    results[j] = check_disjunct(j)

if all(code == "unsat" for code, _ in results.values()):
    print("VERIFIED: class 0 is the argmax over the whole input box")
elif any(code == "sat" for code, _ in results.values()):
    j, (code, vals) = next((j, r) for j, r in results.items() if r[0] == "sat")
    print(f"FALSIFIED (competing class {j}); counterexample found")
else:
    print("UNKNOWN: timeout or solver limit reached")
```

**Output**

```text
VERIFIED: class 0 is the argmax over the whole input box
```

This output is illustrative. Real results depend on the network, the region, and the solver version. The Maraboupy `solve` return values (result string, satisfying assignment dictionary, statistics object) match the documented convention that the assignment is empty when the result is unsatisfiable and otherwise gives satisfying values for variables.

**Notes on the example**

- The inequality helper uses the form $\sum_i c_i v_i \le d$. Verify sign conventions against the API reference when encoding "at least" relations.
- Splitting the disjunctive negation into separate queries is the standard workaround when the API is used with conjunctive constraints.
- Always **replay counterexamples** on the original model outside the solver to confirm them under the deployed numeric semantics.

#### Replaying and Validating a Counterexample

```python
import numpy as np
import onnxruntime as ort


def replay_counterexample(onnx_path: str, x_star: np.ndarray, label: int):
    """Confirm a solver counterexample on the deployed model (float32 runtime)."""
    sess = ort.InferenceSession(onnx_path)
    name = sess.get_inputs()[0].name
    logits = sess.run(None, {name: x_star.astype(np.float32)[None, :]})[0][0]
    pred = int(np.argmax(logits))
    return {
        "predicted_class": pred,
        "logits": logits.tolist(),
        "is_true_violation": pred != label,
        "margin": float(logits[label] - np.max(np.delete(logits, label))),
    }
```

A counterexample that does not reproduce at float32 precision may be a **numerical artifact** (tolerance-level tie), which should be recorded and analyzed, not silently discarded.

---

### Encoding Properties: Patterns

| Property | Encoding Pattern |
| --- | --- |
| **Local $\ell_\infty$ robustness** | Bound each input to $[x_0 - \epsilon, x_0 + \epsilon]$; for each competing class $k$, assert $y_k \ge y_{y_0}$ and check for `SAT` |
| **Output range bound** | Add the negation $y_i > u$ (and separately $y_i < \ell$) and check for `SAT` |
| **Input–output implication** | Constrain inputs to the precondition polytope; assert the negated postcondition |
| **Targeted misclassification** | Assert $y_t \ge y_{y_0}$ for a chosen target class $t$ |
| **Minimum adversarial radius** | Binary search on $\epsilon$; largest $\epsilon$ with `UNSAT` is a certified radius (up to search resolution) |
| **Monotonicity (hyperproperty)** | Duplicate the network into two copies with linked inputs, constrain $x_i \le x_i'$ with other inputs equal, assert the negation $y_o > y_o'$ |
| **Equivalence of two networks** | Compose both networks on shared inputs; assert $\|y - y'\| > \eta$ and check for `SAT` |
| **Neuron activation pattern property** | Add phase constraints on hidden neurons via bounds on $b_j$ |

```python
def certified_radius(check_robust, x0, y0, lo_eps=0.0, hi_eps=0.1, tol=1e-4):
    """
    Binary search on epsilon. check_robust(x0, y0, eps) -> True iff solver returns UNSAT
    for all competing-class queries (property verified). Returns a certified lower bound.
    UNKNOWN or timeout results must be treated as 'not verified' by the caller.
    """
    best = lo_eps
    while hi_eps - lo_eps > tol:
        mid = 0.5 * (lo_eps + hi_eps)
        if check_robust(x0, y0, mid):
            best, lo_eps = mid, mid
        else:
            hi_eps = mid
    return best
```

---

### Handling Other Activation Functions and Layers

| Element | Handling |
| --- | --- |
| **ReLU** | Native piecewise-linear constraint with case splits |
| **Leaky ReLU, Max, Absolute value, Sign** | Piecewise-linear constraints supported natively (Marabou 2.0 supports a wider set than ReLU and Max alone) |
| **Max pooling** | Encoded with a Max constraint |
| **Convolution, average pooling, batch norm (inference), fully connected** | Affine; folded into linear equations |
| **Sigmoid, tanh, softmax, other smooth activations** | Not piecewise linear. Handled by dedicated relaxations or approximations where supported, or by piecewise-linear approximation with a documented error bound |
| **Residual connections** | Affine sums; supported in the encoding |
| **Attention / transformer layers** | Include non-linear products; generally not covered by exact piecewise-linear encoding. [Unverified] Support varies by tool and version |

Smooth activations require care: approximating a sigmoid by a piecewise-linear function changes the verified model. The approximation error must be accounted for in the specification, or the verification claim applies to the approximation only.

---

### Complexity and Scalability

The difficulty of an instance depends on more than raw network size.

| Factor | Effect on Difficulty |
| --- | --- |
| **Number of unstable ReLUs** | Primary driver: potential number of phase combinations is exponential in this count |
| **Input region size ($\epsilon$)** | Larger regions leave more neurons unstable |
| **Depth** | Bound relaxations compound; looseness grows with depth |
| **Property tightness** | Properties that are nearly violated (small margin) need more search |
| **Training method** | Robustly trained or sparsified networks (fewer unstable neurons) are typically easier to verify |
| **Input dimension** | High-dimensional inputs (images) make input-splitting less effective |

Guidance in practice:

- Small networks (a few hundred to a few thousand ReLUs) with modest regions are the typical sweet spot for complete SMT-style solving.
- Large image classifiers usually exceed complete SMT capability at meaningful radii; use bound-propagation-based branch-and-bound tools, incomplete verification, or randomized smoothing, and use SMT-based tools on a critical subnetwork or component.
- [Inference] Because difficulty is dominated by unstable neurons, retraining with regularization that encourages stable neuron phases (or pruning) often makes a network dramatically easier to verify than a same-size baseline.

---

### Comparison of Verification Approaches

| Approach | Complete? | Scales to Large Nets? | Counterexamples? | Typical Tools |
| --- | --- | --- | --- | --- |
| **SMT-based (simplex plus case splitting)** | Yes (piecewise-linear) | Limited | Yes, exact | Reluplex, Marabou |
| **MILP-based** | Yes | Limited | Yes | MIPVerify, Venus (variants) |
| **Branch-and-bound with bound propagation** | Yes (given enough time) | Moderate to high (GPU) | Yes | alpha-beta-CROWN, MN-BaB |
| **Abstract interpretation / bound propagation only** | No (sound, incomplete) | High | No (unknown when not verified) | DeepPoly, CROWN, IBP |
| **Reachability (star sets)** | Yes or approximate depending on the method | Moderate | Possible | NNV, nnenum |
| **Randomized smoothing** | No (probabilistic) | Very high | No | Cohen et al. style implementations |
| **Adversarial attacks (falsification)** | No | High | Yes (if found) | PGD, C&W, AutoAttack |

Marabou also incorporates incomplete bound-propagation techniques as in-processing components, so the boundary between "SMT-based" and "bound-propagation-based" tools is not sharp in modern implementations.

---

### Integration into a V&V Workflow

```mermaid
flowchart TD
    A[Formal property<br/>precondition and negated postcondition] --> B[Falsification first<br/>PGD, sampling, adversarial search]
    B --> C{Counterexample<br/>found?}
    C -- Yes --> D[Triage: replay on deployed model,<br/>check input validity]
    C -- No --> E[Cheap incomplete verification<br/>bound propagation]
    E --> F{Verified?}
    F -- Yes --> K[Record result and evidence]
    F -- No or unknown --> G[Complete verification<br/>Marabou: preprocessing, splits, SoI]
    G --> H{Verdict}
    H -- UNSAT --> I[Optionally request proof<br/>and check certificate]
    I --> K
    H -- SAT --> D
    H -- Timeout --> J[Split region, tighten bounds,<br/>increase budget, or report unknown]
    J --> G
    D --> L[Repair, retrain, or refine<br/>specification]
    L --> A
```

**Key Points**

- **Layer the tools:** run cheap falsification and incomplete verifiers first. Reserve SMT-based complete verification for the instances they cannot decide.
- **Verify the deployed artifact:** the network file passed to the solver must be the same one deployed (same weights, quantization, and export). If the deployed inference runs in float32 or int8, document how real-arithmetic verification relates to it.
- **Record everything:** solver version, options, timeout, hardware, random seeds, model hash, property definition, verdict, and runtime.
- **Treat `timeout`/`unknown` as not verified.** Never fold timeouts into a pass rate.
- **Aggregate carefully:** verified robust accuracy over a test set counts only instances verified `UNSAT`; instances that are misclassified, falsified, or unknown are counted separately.

---

### Numerical Soundness Considerations

SMT-based solvers commonly use floating-point arithmetic internally for speed, with tolerances. This creates several risks that V&V must address.

| Risk | Description | Mitigation |
| --- | --- | --- |
| **Solver numeric error** | Floating-point simplex may accept or reject a pivot incorrectly, and may return a spurious `SAT` or `UNSAT` | Validate counterexamples by replay; use proof production and certificate checking; cross-check with another tool |
| **Real vs. deployed arithmetic** | A property proved over the reals may not hold exactly in float32 or int8 | Add safety margins; apply floating-point-aware verification where available; test the deployed model near the boundary |
| **Tolerance settings** | Solver tolerances can hide small violations | Record tolerance parameters; use margin-based postconditions |
| **Model export discrepancies** | ONNX operator semantics differ from the training framework | Verify the exported graph; back-to-back test the exported model against the framework model |
| **Bug in the solver** | Any complex software may contain defects | Proof certificates, independent checkers, and cross-tool comparison |

The standard for neural network robustness assessment (ISO/IEC 24029-2) refers to IEEE 754 floating-point arithmetic among its related documents, reflecting the importance of this concern in formal-method-based assessment. [Unverified] Confirm the exact references in the published standard text.

---

### Applications in Software and Robotic Systems

| Domain | Use of SMT-Based Verification |
| --- | --- |
| **Collision avoidance advisories (ACAS Xu-style)** | Verify input–output safety properties over sensor regions; find and fix violating regions |
| **Learned controllers** | Verify bounds on control outputs over state regions; combine with closed-loop reachability |
| **Neural network compression** | Verify equivalence or bounded deviation between original and pruned or quantized networks |
| **Small perception heads and safety monitors** | Verify local robustness of compact classifiers used in monitoring |
| **Explainability** | Compute provably minimal sufficient feature sets |
| **Debugging and repair** | Use counterexamples to locate weaknesses and drive retraining |
| **Neuro-symbolic pipelines** | Verify network properties expressed in higher-level specification languages that compile to solver queries |

Related work has applied Marabou to verifying an aircraft collision avoidance neural network, to verifying image-based neural network controllers using generative models, and to a range of other tasks.

---

### Limitations

- **Scalability:** the problem is NP-complete. Complete verification does not scale to large image classifiers at practical radii.
- **Piecewise-linear focus:** smooth activations and attention mechanisms need approximations or specialized support.
- **Local properties dominate:** most queries certify a single region. Global properties are rarer and harder.
- **Specification dependence:** a proof is only as meaningful as the property. Semantic requirements for perception are hard to encode.
- **Numeric semantics:** real-arithmetic proofs do not automatically transfer to the deployed floating-point or quantized model.
- **Certificate coverage:** proof production covers only part of the benchmark space, so many `UNSAT` results still rely on trusting the solver.
- **Resource variability:** solve time can vary by orders of magnitude between visually similar instances, which complicates schedule and CI planning.
- **Version sensitivity:** behavior, defaults, and supported features change between releases. [Unverified] Re-run and re-record results after upgrading the solver.

---

### Common Pitfalls

- Reporting a **timeout** as a pass, or excluding hard instances from a reported robust-accuracy figure.
- Encoding the postcondition instead of its **negation**, which inverts the meaning of `SAT` and `UNSAT`.
- Mishandling the **disjunction** in the negated top-1 property (checking only one competing class).
- Wrong **input scaling** between physical units and the network's normalized inputs, so the verified region is not the intended one.
- Verifying a **different network** from the deployed one (different quantization, export, or preprocessing).
- Accepting a **spurious counterexample** as a real violation without replaying it, or dismissing a real one because of a tolerance argument.
- Choosing $\epsilon$ to match what the solver can prove rather than the operational requirement.
- Ignoring **strictness** of inequalities and floating-point ties.
- Using default solver options without recording them, which makes results irreproducible.
- Treating a proof of a local property as evidence of global correctness.
- Relying on smooth-activation **approximations** without accounting for the approximation error.

---

### Conclusion

SMT-based neural network verification turns the question "can this network violate this property?" into a satisfiability problem over linear arithmetic with piecewise-linear constraints. Reluplex established the approach by extending simplex with lazy ReLU handling and case splitting, and Marabou generalized it into an open-source framework with a front end for multiple model formats, a network-level reasoner for bound tightening, a simplex-based engine with case splitting and optimization-driven search, a Python API, and proof production. Its main value in V&V is exactness: it either proves a property over an entire input region or returns a concrete counterexample. Its main limitations are scalability, numeric-semantics concerns, and the difficulty of specifying meaningful properties. Best practice is to layer it with falsification and incomplete verification, verify the deployed artifact, replay counterexamples, treat unknown results honestly, use certificates where available, and record full configuration for reproducibility.

**Related Topics**

- Specification of properties for neural network verification
- Bound propagation and abstract interpretation (interval, DeepPoly, CROWN)
- MILP-based neural network verification
- Branch-and-bound verification (alpha-beta-CROWN) and GPU-accelerated verifiers
- Star-set reachability and closed-loop verification (NNV)
- VNN-LIB, ONNX, and the VNN-COMP benchmarks
- Proof production and certified proof checking for verification results
- Floating-point-sound and quantization-aware neural network verification
- Formal explainability and minimal sufficient explanations
- Counterexample-guided training and network repair
- Verification of neural network compression (pruning, quantization, distillation)
- Assume-guarantee contracts for learning-enabled components
- Assurance cases using formal verification evidence