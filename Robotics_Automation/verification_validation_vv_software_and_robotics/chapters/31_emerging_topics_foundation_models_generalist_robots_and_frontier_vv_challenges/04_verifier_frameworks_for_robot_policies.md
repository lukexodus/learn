## Verifier Frameworks for Robot Policies


### Scope and Definitions

A **robot policy** is a function $\pi: \mathcal{O}^{\le t} \to \mathcal{A}$ (or a distribution over $\mathcal{A}$) that maps observations, and optionally history and a language instruction, to actions. Policy classes include small MLP controllers, CNN or transformer visuomotor policies, diffusion policies, RL policies, and vision-language-action (VLA) models.

A **verifier** is any component or procedure that judges a policy, or a policy's individual outputs, against a specification. It returns a verdict, a score, a certificate, or a counterexample. A **verifier framework** is the software and process structure that (1) represents policy, specification, and environment assumptions in a common form, (2) dispatches them to one or more verification engines, (3) records evidence with explicit assumptions, and (4) feeds results back to training, deployment gating, and runtime enforcement.

The term covers two different meanings, and the distinction matters for assurance:

| Meaning | Purpose | Output | Strength of claim |
| --- | --- | --- | --- |
| **Assurance verifier** (formal, falsification, statistical, runtime monitor) | Establish or refute a safety property | Verdict, certificate, counterexample, confidence interval | Can support a safety argument, conditional on stated assumptions |
| **Performance verifier** (learned value function, reward model, VLM judge) | Rank or filter candidate actions to improve task success at inference time ("generate-then-verify", test-time policy steering) | Scalar score or ranking | Probabilistic only; cannot carry a safety integrity claim by itself |

**Key Points**

- No single engine covers all policy classes. Frameworks combine engines whose guarantees differ in strength, and the report must state which guarantee applies to which property.
- Every verdict is conditional on a model of the plant, a model of perception, and an input set (ODD). Those assumptions are part of the deliverable.
- Verdict semantics are three-valued: **VERIFIED**, **FALSIFIED** (with counterexample), and **UNKNOWN**. Reporting UNKNOWN honestly is essential because sound incomplete verifiers return it often.
- Learned verifiers improve performance but are themselves neural networks with distribution-shift and adversarial fragility. Deterministic enforcement must sit behind them.

### Formal Problem Statement

Closed-loop system with state $x_t$, disturbance $w_t$, observation $y_t$ and measurement noise $v_t$:

$$x_{t+1} = f(x_t, a_t, w_t), \qquad y_t = h(x_t, v_t), \qquad a_t = \pi(y_t)$$

Given an initial set $\mathcal{X}_0$, a disturbance set $\mathcal{W}$, a noise set $\mathcal{V}$, and a specification $\varphi$, the **verification problem** is:

$$\forall x_0 \in \mathcal{X}_0,\ \forall w_{0:T} \in \mathcal{W}^T,\ \forall v_{0:T} \in \mathcal{V}^T:\quad \boldsymbol{x}_{0:T} \models \varphi$$

Properties of a verifier:

- **Soundness:** VERIFIED implies the property holds (relative to the model).
- **Completeness:** if the property holds, the verifier returns VERIFIED. Most scalable neural network verifiers are sound but incomplete.
- **Falsification-completeness in the limit:** search-based methods can only produce FALSIFIED or "no violation found", never VERIFIED.

### Framework Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 440" width="920" height="440" font-family="monospace" font-size="12">
<title>Verifier Framework for Robot Policies (svg_diagram)</title>
<text x="460" y="24" text-anchor="middle" font-size="14" font-weight="bold">Verifier Framework for Robot Policies (svg_diagram)</text>
<rect x="20" y="60" width="200" height="70" fill="#eef" stroke="#333" />
<text x="120" y="86" text-anchor="middle">Policy (ONNX / sampler API)</text>
<text x="120" y="106" text-anchor="middle">MLP, CNN, diffusion, VLA</text>
<rect x="20" y="160" width="200" height="70" fill="#eef" stroke="#333" />
<text x="120" y="186" text-anchor="middle">Specification</text>
<text x="120" y="206" text-anchor="middle">STL / LTL / contracts</text>
<rect x="20" y="260" width="200" height="70" fill="#eef" stroke="#333" />
<text x="120" y="286" text-anchor="middle">Models + ODD</text>
<text x="120" y="306" text-anchor="middle">dynamics, perception error</text>
<rect x="280" y="50" width="360" height="300" fill="#f4f4f4" stroke="#333" stroke-width="2" />
<text x="460" y="72" text-anchor="middle" font-weight="bold">Verifier Core / Orchestrator</text>
<rect x="300" y="88" width="320" height="55" fill="#d8f0d8" stroke="#333" />
<text x="460" y="110" text-anchor="middle">E1 Formal: NN verification,</text>
<text x="460" y="128" text-anchor="middle">closed-loop reachability, certificates</text>
<rect x="300" y="153" width="320" height="55" fill="#ffe9c7" stroke="#333" />
<text x="460" y="175" text-anchor="middle">E2 Falsification: search on</text>
<text x="460" y="193" text-anchor="middle">robustness, scenario generation</text>
<rect x="300" y="218" width="320" height="55" fill="#ffe9c7" stroke="#333" />
<text x="460" y="240" text-anchor="middle">E3 Statistical: SMC, intervals,</text>
<text x="460" y="258" text-anchor="middle">calibration, coverage</text>
<rect x="300" y="283" width="320" height="55" fill="#f8d0d0" stroke="#a00" stroke-dasharray="6,3" />
<text x="460" y="305" text-anchor="middle">E4 Learned verifier (untrusted):</text>
<text x="460" y="323" text-anchor="middle">value / reward / VLM scoring</text>
<rect x="700" y="60" width="200" height="70" fill="#e6e6fa" stroke="#333" />
<text x="800" y="86" text-anchor="middle">Verdict</text>
<text x="800" y="106" text-anchor="middle">VERIFIED / FALSIFIED / UNKNOWN</text>
<rect x="700" y="160" width="200" height="70" fill="#e6e6fa" stroke="#333" />
<text x="800" y="186" text-anchor="middle">Evidence</text>
<text x="800" y="206" text-anchor="middle">certificate, counterexample, CI</text>
<rect x="700" y="260" width="200" height="70" fill="#e6e6fa" stroke="#333" />
<text x="800" y="286" text-anchor="middle">Runtime artifacts</text>
<text x="800" y="306" text-anchor="middle">monitors, guards, thresholds</text>
<rect x="280" y="380" width="360" height="40" fill="#fff" stroke="#333" />
<text x="460" y="405" text-anchor="middle">Feedback: retraining, spec fixes, regression suite</text>
<line x1="220" y1="95" x2="280" y2="120" stroke="#333" marker-end="url(#vf)" />
<line x1="220" y1="195" x2="280" y2="195" stroke="#333" marker-end="url(#vf)" />
<line x1="220" y1="295" x2="280" y2="270" stroke="#333" marker-end="url(#vf)" />
<line x1="640" y1="120" x2="700" y2="95" stroke="#333" marker-end="url(#vf)" />
<line x1="640" y1="195" x2="700" y2="195" stroke="#333" marker-end="url(#vf)" />
<line x1="640" y1="270" x2="700" y2="295" stroke="#333" marker-end="url(#vf)" />
<line x1="460" y1="350" x2="460" y2="380" stroke="#333" marker-end="url(#vf)" />
</svg>

```mermaid
flowchart TD
    P[Policy artifact: weights, sampler, version] --> N[Normalize: ONNX export, VNN-LIB, simulator adapter]
    S[Specification: STL, LTL, contracts, IO properties] --> N
    M[Assumption models: dynamics, perception error, ODD] --> N
    N --> F[E2 Falsification: cheap, finds bugs fast]
    F -->|counterexample| CE[FALSIFIED: store counterexample]
    F -->|none found| V[E1 Formal verification: sound but incomplete]
    V -->|proved| OK[VERIFIED: certificate + assumptions]
    V -->|not proved| ST[E3 Statistical verification: SMC, intervals]
    ST --> UK[UNKNOWN or statistical claim with CI]
    CE --> R[Retrain, repair spec, add regression case]
    OK --> A[Assurance case evidence store]
    UK --> A
    R --> N
    A --> RT[Derive runtime monitors, guards, thresholds]
    RT --> D[Deployment gate]
```

**Design principle:** run cheap engines (falsification) first to find bugs quickly, then expensive sound engines on what survives. Every engine consumes the same normalized policy, specification, and assumptions, so results are comparable and traceable.

### Specification Layer

Verification is only as meaningful as its specification. Property templates for robot policies:

| Template | Form | Example |
| --- | --- | --- |
| **Invariance (safety)** | $\square\, (x \in \mathcal{S})$ | Tool never enters a keep-out zone |
| **Bounded action** | $\forall y \in \mathcal{Y}: \pi(y) \in \mathcal{A}_{safe}$ | Commanded torque never exceeds the limit |
| **Reach-avoid** | $\Diamond\, (x \in \mathcal{G}) \wedge \square\, (x \notin \mathcal{U})$ | Reach the shelf, avoid people |
| **Local robustness** | $\forall \delta,\ \|\delta\| \le \epsilon: \|\pi(y+\delta) - \pi(y)\| \le \kappa$ | Small sensor noise does not cause large action changes |
| **Monotonicity / consistency** | Speed command non-increasing as human distance decreases | Behavioral sanity constraint |
| **Stability** | Existence of a Lyapunov function with decrease condition | Regulation tasks |
| **Semantic invariance** | Equivalent instructions produce equivalent safety decisions | Paraphrase invariance for language-conditioned policies (statistical only) |

**Signal Temporal Logic (STL)** refresher: a temporal logic over real-valued signals whose quantitative semantics return a **robustness** value $\rho$ (positive means satisfied, with margin; negative means violated). For predicate $\mu(x) \ge 0$ and signal $\boldsymbol{x}$:

$$\rho(\mu, \boldsymbol{x}, t) = \mu(x_t), \quad \rho(\neg\phi) = -\rho(\phi), \quad \rho(\phi \wedge \psi) = \min(\rho(\phi), \rho(\psi))$$



$$\rho(\square_{[a,b]}\phi, \boldsymbol{x}, t) = \min_{t' \in [t+a,\, t+b]} \rho(\phi, \boldsymbol{x}, t'), \qquad \rho(\Diamond_{[a,b]}\phi, \boldsymbol{x}, t) = \max_{t' \in [t+a,\, t+b]} \rho(\phi, \boldsymbol{x}, t')$$

Robustness is the objective that falsifiers minimize and the quantity that runtime monitors compute.

### Engine E1: Formal Verification

#### Neural Network Verification

Input-output property: for input set $\mathcal{X}$ and output set $\mathcal{Y}$, prove $\forall x \in \mathcal{X}: f_\theta(x) \in \mathcal{Y}$.

| Method family | Idea | Trade-off |
| --- | --- | --- |
| **SMT / MILP** | Encode ReLU networks exactly as constraints (Reluplex lineage, big-M MILP) | Complete but exponential worst case; small networks |
| **Interval bound propagation (IBP)** | Propagate axis-aligned boxes layer by layer | Fast, very loose (dependency problem) |
| **Linear relaxation (CROWN family, DeepPoly)** | Bound each activation by linear functions, propagate symbolically | Tighter than IBP; sound, incomplete |
| **Branch-and-bound with relaxation (α-CROWN, β-CROWN)** | Optimize relaxation parameters, split unstable neurons | Complete in the limit; strong practical performance |
| **Star-set / abstract-domain reachability** | Propagate set representations exactly or approximately | Supports closed-loop use; memory grows with splits |
| **Lipschitz bounds** | Bound sensitivity with $\|f(x)-f(x')\| \le L\|x-x'\|$ | Very fast; loose for deep networks |
| **Randomized smoothing** | Probabilistic robustness certificate for a smoothed classifier | Statistical certificate; mostly classification, not direct for regression actions |

**Bound propagation refresher.** For an affine layer $z = Wx + b$ with $x \in [l, u]$, split $W = W^+ + W^-$ with $W^+ = \max(W, 0)$ and $W^- = \min(W, 0)$:

$$l_z = W^+ l + W^- u + b, \qquad u_z = W^+ u + W^- l + b$$

For an *unstable* ReLU $y = \max(0, x)$ with pre-activation bounds $l < 0 < u$, the linear relaxation is

$$\alpha x \le y \le \frac{u}{u - l}(x - l), \qquad \alpha \in [0,1]$$

where $\alpha$ is optimized in α-CROWN. Splitting the neuron into its active and inactive cases (branch-and-bound) removes the relaxation gap.

**Tools and interchange formats** (capabilities vary by version; verify against current releases): α,β-CROWN and auto_LiRPA (GPU bound propagation, a frequent top performer in the VNN-COMP verification competition), Marabou (SMT-based, Reluplex successor), NNV (star-set reachability, MATLAB), ERAN/DeepPoly, nnenum. Networks are exchanged as **ONNX** models and properties as **VNN-LIB** files, which lets a framework swap engines.

#### Closed-Loop Reachability

Open-loop network verification checks one query. Safety over time needs the network *inside* the dynamics:

$$\mathcal{R}_{k+1} \supseteq \{f(x, \pi(x), w) : x \in \mathcal{R}_k,\ w \in \mathcal{W}\}$$

Tools in this space include NNV, JuliaReach-based analyzers, CORA, POLAR (Taylor-model based), and Verisig (targets smooth activations such as tanh and sigmoid); the ARCH-COMP workshop includes a benchmark category for neural network controlled systems. Practical limits: state dimension is typically low to moderate, the policy must be a small network taking a state (not an image), and set-representation error accumulates (the **wrapping effect**), forcing short horizons or subdivision.

#### Certificate-Based Verification

Instead of enumerating reachable sets, prove a **certificate** exists. Refresher: a **control barrier function (CBF)** $h$ defines a safe set $\{x : h(x) \ge 0\}$; a **Lyapunov function** $V$ certifies stability. For a closed loop $\dot{x} = f(x) + g(x)\pi(x)$, the barrier condition to verify is

$$\nabla h(x)^\top\big(f(x) + g(x)\pi(x)\big) + \alpha\, h(x) \ge 0 \quad \forall x \in \mathcal{X}_{check}$$

with $h(x) \ge 0$ on $\mathcal{X}_0$ and $h(x) < 0$ on the unsafe set. In discrete time: $h(x_{t+1}) \ge (1-\gamma)\,h(x_t)$, $\gamma \in (0,1]$. When $h$ and $\pi$ are neural networks and $f, g$ are simple, this condition can be posed as a network verification query over $\mathcal{X}_{check}$ (SMT solvers and bound-propagation verifiers have both been used for learned Lyapunov and barrier certificates [Unverified: specific tool-to-paper pairings]). A single certificate check replaces explicit multi-step reachability, which improves scalability.

#### Perception Handling

Verifying a vision-based policy directly is currently out of reach for most frameworks. Common decompositions:

- **Perception contract:** assume the perception module's estimate satisfies $\|\hat{x} - x\| \le \epsilon_p$ over the ODD (established empirically or statistically), then verify the state-feedback controller under that bounded error. The contract becomes a monitored assumption.
- **Generative abstraction:** use a generative model to map low-dimensional states to images so image-space networks can be verified over a state-space region. [Inference] Fidelity of the generative model bounds the value of the guarantee.

### Engine E2: Falsification and Scenario Search

Falsification treats the policy and simulator as a black box and searches for inputs that minimize the specification robustness:

$$\theta^* = \arg\min_{\theta \in \Theta}\ \rho\big(\varphi,\ \text{Sim}(\pi, \theta)\big)$$

where $\theta$ parameterizes initial conditions, disturbance sequences, object placements, lighting, and scenario parameters. A negative $\rho$ is a counterexample.

| Technique | Notes |
| --- | --- |
| Random and quasi-random sampling | Baseline; strong for coverage |
| Bayesian optimization, CMA-ES, simulated annealing | Sample-efficient for low-dimensional $\theta$ |
| Adaptive stress testing (RL-based search) | Searches for the most likely failure trajectory |
| Importance sampling and cross-entropy method | Estimates rare-event probabilities |
| Scenario description languages (Scenic) with sampler-guided search | Structured scene generation; VerifAI couples this with falsification and monitoring |
| Adversarial perturbation search | Gradient-based on the policy input; useful for robustness properties |

Established tools: S-TaLiRo, Breach, VerifAI/Scenic, RTAMT (STL monitoring library, also used offline for robustness computation). Simulators commonly used include MuJoCo, Isaac Sim, Gazebo, CARLA, and ManiSkill.

**Limitations:** falsification cannot prove absence of violations; simulator fidelity limits transfer to hardware (sim-to-real gap); search effort must be reported (evaluations to first violation, total budget).

### Engine E3: Statistical Verification

When exhaustive proof is infeasible, estimate the violation probability $p$ of a scenario distribution $\mathcal{D}$ with confidence bounds. This is **statistical model checking (SMC)**.

- **Hoeffding-based sample size** for additive error $\epsilon$ at confidence $1-\delta$:

$$n \ge \frac{\ln(2/\delta)}{2\epsilon^2}$$

- **Clopper-Pearson (exact) interval** for $k$ violations in $n$ trials is preferred near 0 or 1. The Wilson interval is a common approximation.
- **Zero-failure bound (rule of three):** with $0$ violations in $n$ i.i.d. trials, the 95% upper bound on $p$ is approximately $3/n$. Demonstrating $p \le \lambda$ at confidence $1-\delta$ needs $n \ge \ln\delta / \ln(1-\lambda)$.

**Caveat:** every statistical claim is relative to $\mathcal{D}$. A distribution that omits hazardous conditions yields a meaningless bound. Coverage of the ODD and hazard registry must be measured separately, and rare-event methods (importance sampling) require validated proposal distributions.

### Engine E4: Learned Verifiers and Test-Time Policy Steering

Generalist policies (diffusion policies, VLAs) emit a distribution over actions. A learned verifier scores candidates so a **generate-then-verify** loop selects better ones:

$$a_i \sim \pi(\cdot \mid o), \quad i = 1..N; \qquad a^* = \arg\max_{i}\ V_\phi(o, a_i)$$

Representative families (details, results, and versions vary; verify against primary sources):

| Approach | Verifier signal | Notes |
| --- | --- | --- |
| **Value-guided steering** (for example V-GPS) | Action-value function trained offline with RL over a robot dataset | Re-ranks actions from a frozen generalist policy without retraining the policy [Unverified: specifics] |
| **Learned action verifier with sampling** (for example RoboMonkey) | Verifier trained on preference data over actions, combined with sampled and perturbed action proposals | Studies how success scales with inference-time samples [Unverified: specifics] |
| **World-model plus VLM foresight** (for example FOREWARN) | Predict outcomes of candidate actions with a learned world model, judge outcomes with a VLM | Adds a prediction step before execution [Unverified: specifics] |
| **VLM/LLM-as-judge success detectors** | Language-model judgment of task progress or failure | Semantic, but latency-heavy and non-deterministic |

**Verifier training via preferences** (Bradley-Terry): given preferred action $a_w$ and dispreferred $a_l$ in the same context,

$$\mathcal{L}(\phi) = -\mathbb{E}\big[\log \sigma\big(V_\phi(o, a_w) - V_\phi(o, a_l)\big)\big]$$

**Scaling analysis.** If each sampled candidate is independently good with probability $p$, an *oracle* verifier achieves

$$P(\text{success}) \le 1 - (1-p)^N$$

Real gains are bounded by the verifier's discrimination (for example AUROC between good and bad candidates), and candidates from one policy are correlated, so independence overstates the benefit. **Verifier over-optimization** (Goodhart effect) can make the selected action score highly while being worse in reality as $N$ grows; report performance versus $N$ and check for a peak followed by decline.

**Safety status of E4:** a learned verifier is an untrusted, statistically characterized component. Its false-accept rate on unsafe candidates ($\text{FAR} = P(\text{accept} \mid \text{unsafe})$) should be measured with an upper confidence bound at the deployed threshold, on shifted and adversarial data. Safety-critical properties must still be enforced by a deterministic guard (constraint checker, filter, or shield) after selection.

### Implementation Skeleton

The framework's central abstractions are a `Verdict`, a `Verifier` interface, and an orchestrator that runs engines in cost order and preserves assumptions with every result.

**Example**

```python
from __future__ import annotations
from dataclasses import dataclass, field
from enum import Enum
from typing import Any, Callable, Protocol
import numpy as np

class Status(Enum):
    VERIFIED = "verified"
    FALSIFIED = "falsified"
    UNKNOWN = "unknown"

@dataclass
class Verdict:
    engine: str
    status: Status
    detail: dict[str, Any] = field(default_factory=dict)
    assumptions: tuple[str, ...] = ()          # carried with every result

class Verifier(Protocol):
    def check(self) -> Verdict: ...

# ---------- E1: sound-but-incomplete interval bound propagation ----------
def ibp_affine(W, b, lo, hi):
    Wp, Wn = np.maximum(W, 0.0), np.minimum(W, 0.0)
    return Wp @ lo + Wn @ hi + b, Wp @ hi + Wn @ lo + b

def ibp_mlp(layers, lo, hi):
    for i, (W, b) in enumerate(layers):
        lo, hi = ibp_affine(W, b, lo, hi)
        if i < len(layers) - 1:                # ReLU on hidden layers only
            lo, hi = np.maximum(lo, 0.0), np.maximum(hi, 0.0)
    return lo, hi

def mlp(layers, x):
    for i, (W, b) in enumerate(layers):
        x = W @ x + b
        if i < len(layers) - 1:
            x = np.maximum(x, 0.0)
    return x

@dataclass
class IBPBoundedAction:
    layers: list
    lo: np.ndarray
    hi: np.ndarray
    u_max: float
    def check(self) -> Verdict:
        out_lo, out_hi = ibp_mlp(self.layers, self.lo, self.hi)
        ok = bool(np.all(out_lo >= -self.u_max) and np.all(out_hi <= self.u_max))
        return Verdict("ibp", Status.VERIFIED if ok else Status.UNKNOWN,   # IBP cannot falsify
                       {"out_lo": out_lo.tolist(), "out_hi": out_hi.tolist()},
                       ("input in box", "exact real arithmetic (no float outward rounding)"))

# ---------- E2: sampling falsifier on the same property ----------
@dataclass
class SamplingFalsifier:
    layers: list
    lo: np.ndarray
    hi: np.ndarray
    u_max: float
    n: int = 20000
    seed: int = 0
    def check(self) -> Verdict:
        rng = np.random.default_rng(self.seed)
        for _ in range(self.n):
            x = rng.uniform(self.lo, self.hi)
            u = mlp(self.layers, x)
            if np.any(np.abs(u) > self.u_max):
                return Verdict("sampling", Status.FALSIFIED,
                               {"x": x.tolist(), "u": u.tolist()})
        return Verdict("sampling", Status.UNKNOWN, {"samples": self.n})

# ---------- Orchestrator: cheap engines first, keep every verdict ----------
def run(engines: list[Verifier]) -> tuple[Status, list[Verdict]]:
    log: list[Verdict] = []
    for e in engines:
        v = e.check()
        log.append(v)
        if v.status in (Status.VERIFIED, Status.FALSIFIED):
            return v.status, log
    return Status.UNKNOWN, log

# ---------- E4 + deterministic guard: generate-then-verify with fail-closed fallback ----------
def steer(sample_action: Callable, score: Callable, guard: Callable,
          fallback: Callable, obs, n: int = 16):
    cands = [sample_action(obs) for _ in range(n)]
    for a in sorted(cands, key=lambda a: score(obs, a), reverse=True):
        try:
            if guard(obs, a):                  # deterministic authority
                return a, "selected"
        except Exception:
            break                              # guard fault -> fail closed
    return fallback(obs), "fallback"

if __name__ == "__main__":
    layers = [(np.array([[1.0, -1.0], [0.5, 0.5]]), np.zeros(2)),
              (np.array([[1.0, 1.0]]), np.zeros(1))]
    lo, hi = np.array([-1.0, -1.0]), np.array([1.0, 1.0])
    for u_max in (3.5, 2.5, 1.5):
        status, log = run([SamplingFalsifier(layers, lo, hi, u_max),
                           IBPBoundedAction(layers, lo, hi, u_max)])
        print(u_max, status.value, [v.engine for v in log])
```

**Output** (illustrative; the falsifier result depends on the seed)

```text
3.5 verified ['sampling', 'ibp']
2.5 unknown ['sampling', 'ibp']
1.5 falsified ['sampling']
```

**Interpretation of the example.** For this network the IBP output interval is $[0, 3]$, while the true maximum over the input box is $2$. The bound $u_{max} = 2.5$ is *true* but IBP cannot prove it, so the framework correctly reports UNKNOWN. This is the **dependency problem** (IBP ignores correlation between hidden units). A tighter engine such as linear relaxation with branch-and-bound would be the next stage in the orchestrator. The bound $1.5$ is false and is falsified by sampling near the corner $x = (1, -1)$. Note that the IBP code above uses ordinary floating point; a rigorous verifier uses outward rounding or verified arithmetic.

**Example** (robustness-guided falsification of a closed loop)

```python
import numpy as np

def robustness_always_le(traj_pos: np.ndarray, p_max: float) -> float:
    """rho of  G (pos <= p_max)  =  min_t (p_max - pos_t)."""
    return float(np.min(p_max - traj_pos))

def simulate(policy, x0, disturbances, dt=0.05):
    """Double integrator: state (pos, vel), additive force disturbance."""
    x = np.array(x0, dtype=float)
    pos = []
    for d in disturbances:
        u = policy(x)
        x = x + dt * np.array([x[1], u + d])
        pos.append(x[0])
    return np.array(pos)

def falsify(policy, p_max, horizon=200, budget=5000, d_bound=0.5, seed=0):
    rng = np.random.default_rng(seed)
    best = (np.inf, None)
    for _ in range(budget):
        x0 = rng.uniform([-1.0, -0.5], [0.5, 0.5])
        dist = rng.uniform(-d_bound, d_bound, size=horizon)
        rho = robustness_always_le(simulate(policy, x0, dist), p_max)
        if rho < best[0]:
            best = (rho, (x0, dist))
        if rho < 0:
            return "FALSIFIED", best            # counterexample found
    return "NO_VIOLATION_FOUND", best           # not a proof
```

### Verifiability by Policy Class

| Policy class | Formal verification (E1) | Falsification and statistical (E2, E3) | Runtime layer |
| --- | --- | --- | --- |
| Small MLP, state input | Feasible: network verification, closed-loop reachability, certificates | Cheap and effective | Optional |
| CNN visuomotor policy | Limited to local robustness or perception-contract decomposition [Inference] | Primary evidence source | Monitors, OOD detection, filters |
| RL policy (large network) | Limited by size and dimension | Primary; rare-event methods | Shield or CBF filter |
| Diffusion policy | Iterative stochastic denoising is not amenable to standard verifiers [Inference]; verify downstream filter instead | Sampling-based; per-sample evaluation | Filter and validator on every sampled action |
| Transformer VLA / FM-based planner | Not practical at full scale [Inference] | Scenario-based and adversarial testing | Decomposed safety modules; deterministic guard is the primary claim |
| Hybrid (LLM planner + verified skills) | Verify skills and plan checker separately | Test planner statistically | Plan-level LTL/STL checking |

### Metrics

| Category | Metric |
| --- | --- |
| **Formal** | Fraction VERIFIED / FALSIFIED / UNKNOWN per property; wall-clock and memory per query; bound tightness (gap to sampled extremum); certificate check time |
| **Falsification** | Evaluations to first violation; minimum robustness found vs. budget; counterexample diversity; scenario and ODD coverage |
| **Statistical** | Violation rate with Clopper-Pearson or Wilson interval; sample size; effective sample size under importance sampling |
| **Learned verifier** | AUROC and calibration (ECE) between good and bad actions; FAR at deployed threshold with upper confidence bound; best-of-$N$ success curve; over-optimization point; latency |
| **System** | Guard intervention rate; fallback rate; benign-task success with guards enabled (guards against trivially conservative results) |
| **Process** | Assumption violation rate observed in operation; regression pass rate per policy version |

### Lifecycle Integration

| Phase | Verifier framework role |
| --- | --- |
| **Specification** | Derive properties from hazard analysis (STPA, HARA); formalize as STL/LTL or contracts; assign each to an engine |
| **Training** | Counterexample-guided retraining; verified-training objectives (bound-based regularization); add falsification counterexamples to the dataset |
| **Pre-deployment gate** | Run engine cascade; require VERIFIED for formally coverable properties, statistical bounds for the rest; block release on FALSIFIED |
| **Deployment** | Derive monitors from specifications; check assumptions online; enable guards and fallback |
| **Operation** | Log robustness margins and interventions; detect drift; replay incidents through the framework |
| **Change management** | Re-run on any weight, prompt, sensor, dynamics, or ODD change; assumptions and certificates are versioned with the policy |

**Assurance-case mapping:** VERIFIED results become evidence for claims of the form "property $P$ holds under assumptions $A$". Statistical results support claims of the form "violation probability under distribution $\mathcal{D}$ is at most $\lambda$ with confidence $1-\delta$". Assumption-monitoring evidence supports the claim that $A$ holds in operation. Learned-verifier metrics support performance claims only. Applicable standards (for example IEC 61508, ISO 10218, ISO 13482, ISO 26262/SOTIF, UL 4600) treat machine learning components differently by edition and domain, so verify clause applicability against current versions.

### Common Pitfalls

1. **Treating UNKNOWN as pass.** Sound incomplete verifiers return UNKNOWN frequently; gates must treat it as not-verified.
2. **Verifying the wrong model.** Guarantees hold for the exported network and the assumed dynamics. Quantization, preprocessing, and framework differences between the verified ONNX file and the deployed runtime can invalidate results; verify the deployed artifact or test equivalence.
3. **Floating-point unsoundness.** Most bound propagation implementations ignore rounding, so a "proof" may be unsound at the last bits; use outward rounding or margins for safety-critical claims.
4. **Unmonitored assumptions.** Perception-error bounds, actuator limits, and ODD membership are conditions of every certificate and need runtime checks.
5. **Specification gaps.** A verifier proves the formalized property, not the intended one; keep a living hazard log and use shadow-mode operation to discover missing requirements.
6. **Simulator overfitting.** A policy tuned against the falsifier's simulator can pass while failing on hardware; validate critical counterexamples and passes on physical systems.
7. **Learned verifier as safety gate.** High AUROC on in-distribution data says little about false accepts under shift or attack; keep a deterministic guard after selection.
8. **Verifier over-optimization.** Large $N$ in best-of-$N$ can select actions that exploit verifier errors; monitor the success-versus-$N$ curve.
9. **Correlated candidates.** Samples from one policy are not independent; formulas assuming independence overstate benefit.
10. **Static benchmark complacency.** Fixed scenario suites saturate; falsification budgets and scenario generators must evolve with the policy.
11. **Reporting a single number.** Always report the property, the assumptions, the input set, the engine, the budget, and the verdict together.
12. **Timing blindness.** Sampling $N$ candidates and running verifiers consume latency; verify that the control deadline is met at worst case, and define the fallback for deadline misses.

### Limits of Current Knowledge

- Formal verification of large transformer-based and diffusion-based policies is an open research problem; current frameworks cover small to medium networks and low-dimensional closed loops [Inference: scaling limits shift as tools improve].
- Learned certificates and learned verifiers extend reach at the cost of formal strength unless the certificate itself is independently checked.
- Specifications for semantic and social properties (appropriate behavior around people, ambiguous instructions) are difficult to formalize and currently rely on statistical evaluation, policy layers, and human oversight.
- Results reported for learned verifiers and test-time scaling depend on the base policy, dataset, embodiment, and evaluation protocol. Numbers from one setup may not transfer.

**Conclusion**

A verifier framework for robot policies is an orchestration layer that unifies formal verification, falsification, statistical verification, runtime monitoring, and learned scoring under common representations of policy, specification, and assumptions. Its value lies in matching each policy class to the strongest engine that scales, reporting three-valued verdicts with explicit assumptions, and keeping deterministic enforcement as the authority when only probabilistic verifiers are available. Learned verifiers raise task success but supply no safety guarantee; sound, assumption-monitored components supply the guarantee.

**Related Topics**

- Neural network verification competitions, VNN-LIB, and ONNX-based interchange
- Closed-loop reachability for neural network controlled systems
- Neural Lyapunov and barrier certificates and their verification
- Perception contracts and generative-model-based verification of vision policies
- Signal Temporal Logic falsification, robustness semantics, and monitor synthesis
- Scenario description languages and coverage metrics for robot testing
- Rare-event simulation, importance sampling, and adaptive stress testing
- Conformal prediction and conformal risk control for policy failure detection
- Test-time scaling, best-of-$N$ selection, and reward-model over-optimization for VLA policies
- World-model-based policy evaluation and steering
- Runtime assurance, Simplex architecture, and safety filters for generalist policies
- Assurance cases for learning-enabled robotic systems