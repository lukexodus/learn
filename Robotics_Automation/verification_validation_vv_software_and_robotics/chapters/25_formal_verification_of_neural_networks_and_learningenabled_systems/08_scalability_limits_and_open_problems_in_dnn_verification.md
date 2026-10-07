## Scalability Limits and Open Problems in DNN Verification


### Overview

**Deep neural network (DNN) verification** is the problem of proving, with mathematical rigor, that a trained network $f_\theta : \mathbb{R}^n \to \mathbb{R}^m$ satisfies a specified property over an entire input region rather than only on sampled inputs. The canonical formulation is a **pre/post-condition query**:

$$\forall x \in \mathcal{X}_{\text{in}} : \; f_\theta(x) \in \mathcal{Y}_{\text{safe}}$$

where $\mathcal{X}_{\text{in}}$ is a bounded input set (for example an $\ell_p$-ball around a nominal input) and $\mathcal{Y}_{\text{safe}}$ is an acceptable output set (for example "the correct class logit exceeds all others").

Despite rapid progress over the past decade, verification does not scale to the model sizes, input dimensions, and specification types used in modern deployed systems. This item surveys **why** the problem is hard, **where** current methods break down, **what** is known theoretically, and **which** problems remain open. It is framed within Verification & Validation (V&V) for software and robotics, where a verification result is only one component of an assurance argument.

**Key Points**

- Exact verification of even simple ReLU-network properties is **NP-complete**; scalable tools therefore trade completeness for tractability.
- Practical verifiers handle networks with thousands to low millions of neurons on GPU hardware for *local robustness*-style properties, but not frontier-scale models (billions of parameters) and not open-ended semantic specifications.
- The dominant bottleneck is the accumulation of **over-approximation error** (the relaxation gap) with depth and input dimension.
- Many of the hardest open problems concern **specification** (what to prove) rather than **algorithms** (how to prove it).
- [Inference] Reported size limits shift quickly with hardware and algorithm releases; figures cited in the literature should be treated as snapshots and checked against current benchmark results (e.g., VNN-COMP reports).

---

### Formal Problem Statement and Terminology

#### Verification Query Types

| Query | Statement | Typical use |
| --- | --- | --- |
| **Local robustness** | $\arg\max f_\theta(x') = y$ for all $\|x' - x_0\|_p \le \epsilon$ | Adversarial robustness certification |
| **Output range / reachability** | Compute $\{f_\theta(x) : x \in \mathcal{X}_{\text{in}}\}$ or a sound bound | Controllers, regression networks |
| **Safety (input–output)** | $x \in \mathcal{X}_{\text{in}} \Rightarrow f_\theta(x) \in \mathcal{Y}_{\text{safe}}$ | ACAS Xu-style collision-avoidance tables |
| **Lipschitz bound** | $\|f_\theta(x) - f_\theta(x')\| \le L\|x - x'\|$ | Stability and sensitivity guarantees |
| **Global / relational** | Properties over pairs of inputs or over the whole domain (fairness, monotonicity) | Fairness, physical consistency |
| **Probabilistic** | $\Pr_{x \sim \mathcal{D}}[f_\theta(x) \in \mathcal{Y}_{\text{safe}}] \ge 1 - \delta$ | Statistical/certified randomized guarantees |

#### Soundness, Completeness, Precision

- **Sound:** a verifier never reports "verified" for a property that is false.
- **Complete:** a verifier returns a definite answer (verified or counterexample) for every query, given enough resources.
- **Precision (tightness):** how close the computed bounds are to the true bounds; low precision yields "unknown" results on true properties.

Most scalable verifiers are **sound but incomplete**. Complete verifiers (SMT, MILP, branch-and-bound to convergence) exist but have worst-case exponential cost.

---

### Theoretical Sources of Hardness

#### Computational Complexity

Verifying a property of a ReLU network with piecewise-linear input and output specifications is **NP-complete** (Katz et al., Reluplex, 2017, via reduction from 3-SAT). The intuition is that each ReLU $y = \max(0, z)$ introduces a disjunction, so $k$ unstable neurons induce up to $2^k$ activation patterns.

The number of linear regions of a ReLU network can grow rapidly with depth. For a network with $L$ layers and width $w$, upper bounds on the region count scale roughly as $O\big((w/n)^{n L}\big)$-type expressions in the literature [Inference: the exact form depends on the bounding argument], and typical trained networks have far fewer regions than the worst case.

Beyond NP-completeness:

- For non-piecewise-linear activations (sigmoid, tanh, GELU, softmax), verification involves nonlinear real arithmetic, whose decidability and complexity depend on the function class; exact reasoning typically requires $\delta$-complete procedures.
- Computing the *tightest* per-neuron bounds in a multi-layer setting is itself NP-hard.
- **Barrier results** show that single-neuron convex relaxations cannot be tight for multi-neuron dependencies (the "convex barrier"; Salman et al., 2019), meaning that a class of popular LP-based relaxations has an inherent precision ceiling.

**Example**

Consider a single hidden layer with $k$ unstable ReLUs. The exact encoding via big-M constraints introduces $k$ binary variables:

$$y_i \ge z_i,\quad y_i \ge 0,\quad y_i \le z_i - l_i(1 - b_i),\quad y_i \le u_i b_i,\quad b_i \in \{0,1\}$$

A MILP solver may need to branch over up to $2^k$ combinations; even with strong pruning, cost grows sharply as $k$ increases, which explains why exact methods stall on wide, deep networks.

#### The Relaxation Gap

For sound scalable methods, the verified bound $\overline{u}$ on an output exceeds the true maximum $u^*$. The **gap** $\overline{u} - u^*$ typically grows with:

1. **Depth:** errors compound multiplicatively across layers.
2. **Input perturbation size $\epsilon$:** more neurons become unstable as the input region widens.
3. **Dimensionality:** axis-aligned or per-neuron abstractions lose cross-neuron correlations.
4. **Non-robustly trained weights:** networks trained without verifiability in mind tend to have many unstable neurons and large Lipschitz constants.

---

### Scalability Limits by Dimension

#### 1. Network Size (Neurons / Parameters)

- **Complete methods** (MILP, SMT, exhaustive branch-and-bound) are practical on networks up to roughly hundreds to a few thousand neurons for nontrivial properties. [Inference] The boundary is property- and architecture-dependent.
- **Incomplete methods** (bound propagation such as CROWN-style linear relaxations, interval/zonotope propagation) reach networks with up to millions of parameters when run on GPUs, but yield loose bounds unless the network was trained for certifiability.
- **Frontier models** (large language models, large vision transformers, diffusion models) are far outside the scope of sound verification at the network level; existing approaches for them are limited to small sub-components, simplified architectures, or statistical/probabilistic guarantees.

#### 2. Input Dimensionality

- Low-dimensional inputs (e.g., 5-dimensional ACAS Xu, controller states of dimension ≲ 20) allow **input-space partitioning**, where splitting the input domain into cells is effective.
- High-dimensional inputs (images, point clouds, audio, text embeddings) make input splitting exponentially costly ($O(k^n)$ for $k$ splits per dimension), so verifiers must rely on **neuron-space** branching, which is less effective.
- Perception inputs also lack a natural, semantically meaningful perturbation set: an $\ell_\infty$ ball of small radius rarely corresponds to real-world variation (lighting, viewpoint, occlusion).

#### 3. Depth

Bound looseness compounds through layers. Certified accuracy on standard image benchmarks typically drops sharply as $\epsilon$ increases, and networks that are provably robust at meaningful radii tend to be shallower or specially trained, with an accuracy cost. [Unverified] The size of this accuracy–certifiability trade-off varies across datasets and methods.

#### 4. Architecture and Operator Coverage

| Component | Verification difficulty |
| --- | --- |
| Fully connected, ReLU | Best supported |
| Convolutions, pooling (max/avg) | Supported; max-pool adds disjunctions |
| Batch/layer normalization | Affine at inference for batch norm; layer norm involves division by input-dependent statistics (nonlinear) |
| Residual connections | Supported; can increase dependency loss |
| Sigmoid, tanh, GELU, SiLU | Requires nonlinear relaxation; tighter than ReLU is harder to achieve |
| **Softmax, attention** | Bilinear/products of inputs; relaxations are loose, and scalability degrades with sequence length |
| **Recurrent networks (RNN/LSTM/GRU)** | Unrolling over time steps; error compounds with sequence length |
| **Transformers** | Very limited; small models and short sequences only, with loose bounds |
| **Quantized / integer networks** | Bit-precise reasoning (SAT/SMT over bit-vectors) is NP-hard and scales poorly, but avoids floating-point unsoundness |
| Stochastic layers (dropout at inference, sampling) | Requires probabilistic reasoning |
| Neural ODEs / implicit layers | Require verified ODE solving or fixed-point reasoning |

#### 5. Specification Complexity

Current tooling is strongest for **local, pointwise, box-shaped properties** and weakest for properties like "the perception module never misses a pedestrian in any realistic scene." Section "Open Problems" below expands this.

---

### Algorithmic Landscape and Its Limits

```mermaid
flowchart TD
    A[DNN verification methods] --> B[Complete]
    A --> C[Incomplete / relaxation]
    A --> D[Probabilistic / statistical]
    B --> B1[SMT: Reluplex, Marabou]
    B --> B2[MILP encoding]
    B --> B3[Branch-and-bound to convergence]
    C --> C1[Interval bound propagation]
    C --> C2[Linear relaxation: CROWN, DeepPoly]
    C --> C3[Zonotope / star-set propagation]
    C --> C4[SDP / Lipschitz-based]
    D --> D1[Randomized smoothing]
    D --> D2[Conformal / sampling-based guarantees]
    B1 --> E[Limit: exponential worst case]
    C2 --> F[Limit: relaxation gap, convex barrier]
    D1 --> G[Limit: probabilistic, l2-focused, high noise cost]
```

#### Complete Methods

- **SMT-based** (Reluplex/Marabou family): extend the simplex algorithm with lazy handling of ReLU constraints. Effective on small networks; scale poorly with unstable neuron count.
- **MILP-based:** encode the network exactly with binary indicators. Benefit from mature solvers; bottleneck is the number of binaries and weak LP relaxations at the root.
- **Branch-and-bound (BaB) with bound propagation:** the current state of the art for complete verification on medium-scale networks (e.g., the $\alpha,\beta$-CROWN line of tools). BaB splits on unstable ReLUs (or input dimensions), tightens bounds after each split, and prunes subproblems proven safe. Performance depends heavily on the **branching heuristic** and on GPU-parallel bound computation.

#### Incomplete Methods

- **Interval Bound Propagation (IBP):** cheapest; loose without specialized training.
- **Linear relaxation (CROWN/DeepPoly/Fast-Lin):** back-substitute linear lower and upper bounds; polynomial cost; tightness limited by single-neuron relaxations.
- **Multi-neuron relaxations and SDP relaxations:** tighter, but cost grows steeply (SDP scales roughly cubically or worse in layer size), limiting use to small networks.
- **Lipschitz-based certificates:** fast and compositional but typically conservative; tight Lipschitz constants are NP-hard to compute exactly, so upper bounds are used.

#### Probabilistic Methods

- **Randomized smoothing** constructs a smoothed classifier and certifies an $\ell_2$ radius with high probability. It scales to ImageNet-size models, but the certificate applies to the *smoothed* classifier (not the original network), is probabilistic, and shows poor behavior for $\ell_\infty$ threats in high dimension.
- **Conformal and sampling-based approaches** offer distribution-level guarantees with finite-sample confidence, without soundness over every input.

**Example**

A simplified branch-and-bound skeleton illustrates the structure and why it is exponential in the worst case:

```python
import heapq

def verify_bab(network, input_box, spec, bound_fn, split_fn, max_nodes=100000):
    """
    bound_fn(network, domain) -> (lower_bound, upper_bound) on spec margin
        (spec margin must be > 0 for the property to hold)
    split_fn(network, domain) -> (domain_a, domain_b), a sound partition
    Returns: ("verified" | "falsified" | "unknown", info)
    """
    lb, _ = bound_fn(network, input_box)
    if lb > 0:
        return "verified", None

    # priority queue: explore domains with the smallest (worst) lower bound first
    queue = [(lb, 0, input_box)]
    counter = 1
    nodes = 0

    while queue and nodes < max_nodes:
        lb, _, dom = heapq.heappop(queue)
        nodes += 1

        # Attempt a concrete counterexample from the domain (e.g., center or PGD)
        cex = try_counterexample(network, dom, spec)
        if cex is not None:
            return "falsified", cex

        for child in split_fn(network, dom):
            child_lb, _ = bound_fn(network, child)
            if child_lb > 0:
                continue                      # this subdomain is proven safe
            heapq.heappush(queue, (child_lb, counter, child))
            counter += 1

    return ("verified", None) if not queue else ("unknown", {"nodes": nodes})
```

**Output**

- `verified`: every subdomain was proven safe by bound propagation (a proof, subject to correctness and floating-point soundness).
- `falsified`: a concrete counterexample was found.
- `unknown`: the node budget was exhausted; the number of nodes needed can grow exponentially with the number of unstable neurons.

---

### Empirical Scaling Behavior

The following qualitative patterns are widely reported in the verification literature and VNN-COMP-style benchmark studies. [Inference] Precise numbers vary by benchmark year and hardware and should be confirmed against the latest competition reports.

1. **Runtime versus $\epsilon$:** verification time is roughly flat until a threshold radius, then grows sharply as the number of unstable neurons increases (a "phase transition").
2. **Certified-training dependency:** networks trained with certified-robustness objectives (IBP training, CROWN-IBP, adversarial-plus-certified hybrids) verify far more easily than standard-trained networks of the same size, at an accuracy cost.
3. **GPU bound propagation** delivers orders-of-magnitude speedups over CPU LP/MILP approaches for medium-size networks, shifting the practical frontier.
4. **Memory:** storing linear-relaxation coefficient matrices scales as $O(\text{neurons} \times \text{input dim})$ per layer in back-substitution methods, which becomes a memory bottleneck for high-dimensional inputs (images).
5. **Benchmark diversity:** tools that excel on fully connected ReLU networks may fail or time out on architectures with unusual operators, which is why competitions report per-benchmark results rather than a single ranking.

---

### Soundness Gaps Between Theory and Deployment

Even a "verified" result may not transfer to the deployed system.

- **Floating-point soundness:** most verifiers reason over real numbers but execute in floating point; without sound rounding, a verifier can certify a property that fails for the floating-point implementation. Documented soundness bugs and adversarial examples against verifiers have been reported in the literature. [Unverified] The prevalence varies by tool and version.
- **Implementation mismatch:** the verified network may differ from the deployed one (compiler optimizations, quantization, fused operators, GPU kernels with nondeterministic reduction order).
- **Preprocessing pipeline:** normalization, resizing, image codecs, and sensor noise often lie outside the verified region or the verified model.
- **Distribution shift:** verification covers the specified input set; real inputs may lie outside it.
- **Specification–requirement gap:** a proven property (e.g., $\ell_\infty$ robustness at radius 0.01) may not imply the system-level safety requirement.
- **Bit-precise verification** of quantized networks avoids some floating-point issues, but scalability is poorer.

---

### Open Problems

#### A. Scaling to Modern Architectures

1. **Transformers and attention:** tight, scalable relaxations for softmax and the bilinear query-key product remain unsolved; existing certificates are loose and limited to small models or short sequences.
2. **Large language and multimodal models:** no sound, scalable framework for verifying semantic properties of billion-parameter generative models exists. Open questions include which properties are even formalizable (e.g., "does not produce harmful output") and how to define $\mathcal{X}_{\text{in}}$ over discrete token sequences.
3. **Generative and diffusion models:** properties over distributions or iterative sampling processes lack a standard verification formulation.
4. **Implicit / equilibrium / neural-ODE layers:** need verified fixed-point and ODE reasoning inside the network.

#### B. Tightness and Complexity

5. **Overcoming the convex barrier at scale:** tighter multi-neuron relaxations that remain GPU-parallelizable.
6. **Better branching heuristics:** learned or adaptive branching (e.g., via graph neural networks) that reduces the number of BaB nodes; generalization across architectures is unresolved.
7. **Compositional and modular verification:** decomposing verification across layers or components with verified interface contracts, to avoid analyzing the whole network monolithically.
8. **Tight Lipschitz estimation** for deep networks without prohibitive cost.
9. **Parametrized complexity:** characterizing which structural properties of trained networks (sparsity, low unstable-neuron count, low effective rank) make verification tractable in practice.

#### C. Specification

10. **Semantic specifications for perception:** formalizing "a pedestrian is present" or "the lane is drivable" in a way that is checkable against a network is unsolved; $\ell_p$-ball robustness is a weak proxy.
11. **Perturbation sets aligned with the real world:** parametric perturbations (rotation, brightness, weather), generative-model latent-space perturbations, and physically realizable perturbations, all with sound handling.
12. **Global properties:** fairness, monotonicity, and invariances over the whole input domain.
13. **Temporal and sequential properties** for recurrent policies and closed-loop settings (e.g., over many time steps, with the plant in the loop), where errors accumulate.
14. **Specification mining and validation:** deriving specifications from requirements and checking that they are neither vacuous nor overly weak.

#### D. Soundness and Trust

15. **Floating-point-sound verifiers at scale** with acceptable performance.
16. **Verified verifiers:** machine-checked proofs (Coq, Isabelle, Lean) of verifier algorithms or proof-certificate checking for verifier output, so that "verified" is independently checkable.
17. **Proof-producing verification:** emitting certificates that a small trusted checker can validate, akin to SAT/SMT proof formats.
18. **End-to-end pipeline verification:** from the sensor through preprocessing to actuator, including quantized deployment and hardware.

#### E. Learning-Enabled Systems

19. **Closed-loop verification with neural controllers and perception** in high-dimensional state spaces, where the wrapping effect and dependency loss dominate.
20. **Verification of reinforcement-learning policies** under stochastic environments and long horizons.
21. **Training for verifiability without excessive accuracy loss:** the robustness–accuracy–verifiability trade-off is not well understood theoretically. [Inference] Whether the trade-off is fundamental or an artifact of current training methods is debated.
22. **Online and adaptive systems:** verification when the network is updated continually (online learning, fine-tuning), requiring incremental or amortized re-verification.
23. **Uncertainty and out-of-distribution handling:** combining formal guarantees with runtime monitors that detect when inputs leave the verified region.

#### F. Empirical and Methodological

24. **Benchmark realism:** community benchmarks (ACAS Xu, MNIST/CIFAR robustness, VNN-COMP suites) may not reflect industrial models, tasks, and specifications.
25. **Reproducibility and comparability:** tool results depend on hardware, timeouts, and property selection.
26. **Assurance-case integration:** methods for quantifying how much confidence a partial or probabilistic verification result contributes to a safety argument (e.g., in safety standards such as ISO 26262/SOTIF or DO-178C-aligned processes).

---

### Mitigation Strategies in Practice

Because complete verification of full-scale systems is infeasible, practitioners combine techniques:

```mermaid
flowchart LR
    A[Requirements and hazard analysis] --> B[Restrict scope: verify safety-critical component only]
    B --> C[Design for verifiability: small architecture, certified training]
    C --> D[Falsification: adversarial search, STL robustness]
    D -- counterexample --> C
    D -- none found --> E[Formal verification: bound propagation + BaB]
    E -- unknown --> F[Refine: split, tighter relaxation, more compute]
    F --> E
    E -- verified --> G[Runtime monitor / shield for out-of-scope inputs]
    G --> H[Assurance case combining formal, statistical, and testing evidence]
```

- **Architectural containment:** keep the learned component small and wrap it with a verified runtime monitor, safety filter, or Simplex-style fallback so that safety rests on the small verified part rather than on the network.
- **Verifiability-aware training:** regularize for ReLU stability, sparsity, and low Lipschitz constants; use certified-training objectives where accuracy permits.
- **Model simplification:** distillation to a smaller verified surrogate, knowing that the surrogate may differ from the original model and must be validated against it.
- **Tiered assurance:** combine falsification (fast, finds bugs), incomplete verification (fast proofs on easy cases), complete verification (hard cases), and statistical evidence (when formal proof is out of reach).
- **Domain restriction:** verify only over an operational design domain (ODD) with a runtime check that inputs remain inside it.
- **Proof/certificate checking:** where supported, validate verifier output with an independent checker.

---

### Summary Table: Limits at a Glance

| Dimension | Currently tractable (typical) | Main obstacle |
| --- | --- | --- |
| Neuron count (complete) | Hundreds to low thousands | Exponential branching |
| Neuron count (incomplete, GPU) | Up to large CNNs / millions of params | Relaxation gap |
| Input dimension (with input splitting) | Low (≈ ≤ 10–20) | Exponential splits |
| Activation types | ReLU, piecewise-linear; some smooth | Nonlinear relaxations |
| Architectures | MLP, CNN, ResNet, small RNN/Transformer | Softmax, attention, normalization |
| Property types | Local robustness, box I/O properties | Semantic and global specs |
| Soundness | Real-arithmetic proofs | Floating-point and implementation gap |
| System scope | Single network | End-to-end pipelines, closed loop |

---

### Key Takeaways

- The central tension is **precision versus scalability**: tightness requires reasoning about neuron interactions that scales exponentially, while scalable methods lose precision with depth.
- Scalability limits are **multi-dimensional** (size, dimension, depth, operators, specification complexity) and progress on one axis does not imply progress on others.
- The largest open problems are increasingly about **what to specify** and **how to trust the result** (soundness, implementation gap, assurance integration), not only how to speed up solvers.
- In V&V practice, DNN verification is best used as **one layer in a defense-in-depth strategy**, combined with falsification, architectural containment, runtime monitoring, and statistical evidence.

---

**Related Topics**

- Branch-and-bound and $\alpha,\beta$-CROWN bound propagation
- Convex barrier and multi-neuron / SDP relaxations
- Certified training (IBP, CROWN-IBP) and verifiability-aware regularization
- Randomized smoothing and probabilistic certification
- Floating-point soundness and verified/proof-producing verifiers
- Transformer and attention verification
- Closed-loop verification of neural network controllers
- Specification languages for perception and learning-enabled systems
- Runtime monitoring, shielding, and Simplex architectures
- VNN-COMP benchmarks and evaluation methodology
- Assurance cases and safety standards for machine-learning components (SOTIF, ISO 26262, DO-178C)