## World Models as Policy Evaluators


### Scope and Definitions

A **world model** is a learned (or hybrid) predictive model of environment dynamics, conditioned on actions, that can generate future observations, states, rewards, or task outcomes without running the real system. Formally, an action-conditioned model $p_\psi(o_{t+1:t+H}, r_{t+1:t+H} \mid o_{\le t}, a_{t:t+H-1})$ approximates the true transition kernel of the environment.

A **policy evaluator** estimates the performance or safety of a policy $\pi$ without (or with far fewer) real-world rollouts. **World-model-based policy evaluation** replaces real rollouts with **imagined rollouts**: the policy acts on model-generated observations, the model predicts consequences, and a success or safety judge scores the resulting trajectory.

This is a Verification & Validation (V&V) topic because evaluation of generalist robot policies is expensive, slow, unsafe for rare hazards, and hard to reproduce on hardware. A faithful world model would make large-scale, repeatable, and hazard-seeking evaluation possible. An unfaithful one produces confident but wrong evidence.

| Use | Question answered | Claim strength |
| --- | --- | --- |
| **Policy ranking** | Which of policies $\pi_1..\pi_K$ is better? | Statistical, conditional on model fidelity |
| **Performance estimation** | What is $J(\pi)$ (success rate, return)? | Estimate with interval; bias from model error |
| **Failure discovery** | Where does $\pi$ fail? | Hypotheses to confirm in real or high-fidelity simulation |
| **Action steering** | Which candidate action is best now? | Performance aid, not a safety guarantee |
| **Safety screening** | Is this plan likely to violate a constraint? | Probabilistic pre-filter; needs a deterministic guard |

**Key Points**

- A world model is an **untrusted, learned simulator**. Its outputs are evidence whose value depends on measured fidelity in the region of use.
- Model error compounds over the rollout horizon, and policy-induced distribution shift pushes evaluation into regions where the model has little training data.
- Ranking policies is easier than estimating absolute performance. Systematic bias often cancels across policies, but not when the policies differ in exactly the behavior the model handles poorly.
- Findings must be **anchored** to real-world results through calibration data, and critical claims must be confirmed on hardware or a validated physics simulator.

### Model Families

| Family | Mechanism | Strengths | V&V-relevant weaknesses |
| --- | --- | --- | --- |
| **Latent dynamics (RSSM-style, Dreamer lineage)** | Encode observations to a latent state, predict latent transitions and rewards | Fast rollouts, compact state, uncertainty via ensembles or stochastic latents | Latent not directly interpretable; reconstruction may hide task-relevant details |
| **Pixel-space video prediction** | Autoregressive or diffusion video model conditioned on actions | Direct observation-space rollouts that a vision policy can consume | Hallucinated physics, object permanence and contact errors, slow sampling |
| **Foundation video world models** (large pretrained action-conditioned video models, e.g., the Genie, Cosmos, and GAIA lines) | Pretrained on large video corpora, then fine-tuned with action conditioning | Broad visual and scene diversity | Fidelity of contact-rich manipulation is uncertain; details vary by model and release [Unverified: specific capabilities] |
| **Structured / object-centric models** | Predict object states, poses, and relations | Interpretable predicates for spec checking | Requires reliable perception and object representation |
| **Hybrid (learned residual on physics)** | Physics engine plus learned correction of the sim-to-real gap | Retains physical constraints and conservation properties | Residual model can extrapolate poorly |
| **Real-to-sim reconstruction** (e.g., Gaussian-splat or mesh scene reconstruction loaded into a physics simulator) | Rebuild a real scene and simulate policies in it | Physics-grounded contacts, visual match | Reconstruction effort and material parameter error |

The choice sets which properties can be verified. Structured and hybrid models expose state that STL or LTL predicates can read directly. Pixel-space models require a separate perception or judge component to extract predicates, which adds another error source.

### Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 460" width="920" height="460" font-family="monospace" font-size="12">
<title>World-Model Policy Evaluation Pipeline (svg_diagram)</title>
<text x="460" y="24" text-anchor="middle" font-size="14" font-weight="bold">World-Model Policy Evaluation Pipeline (svg_diagram)</text>
<rect x="20" y="60" width="190" height="60" fill="#eef" stroke="#333" />
<text x="115" y="86" text-anchor="middle">Initial conditions</text>
<text x="115" y="104" text-anchor="middle">real frames, scenarios</text>
<rect x="20" y="170" width="190" height="60" fill="#eef" stroke="#333" />
<text x="115" y="196" text-anchor="middle">Policy under test</text>
<text x="115" y="214" text-anchor="middle">pi(a | o, instruction)</text>
<rect x="20" y="280" width="190" height="60" fill="#eef" stroke="#333" />
<text x="115" y="306" text-anchor="middle">Task / safety spec</text>
<text x="115" y="324" text-anchor="middle">success + STL predicates</text>
<rect x="290" y="90" width="230" height="170" fill="#ffe9c7" stroke="#333" stroke-width="2" />
<text x="405" y="116" text-anchor="middle" font-weight="bold">Imagined rollout loop</text>
<text x="405" y="146" text-anchor="middle">o_t -&gt; policy -&gt; a_t</text>
<text x="405" y="168" text-anchor="middle">(o_t, a_t) -&gt; world model</text>
<text x="405" y="190" text-anchor="middle">-&gt; o_{t+1}, uncertainty u_t</text>
<text x="405" y="220" text-anchor="middle">repeat for horizon H</text>
<text x="405" y="242" text-anchor="middle">N rollouts per condition</text>
<rect x="590" y="60" width="200" height="70" fill="#f8d0d0" stroke="#a00" stroke-dasharray="6,3" />
<text x="690" y="86" text-anchor="middle">Outcome judge (untrusted)</text>
<text x="690" y="106" text-anchor="middle">predicates / VLM / classifier</text>
<rect x="590" y="160" width="200" height="70" fill="#d8f0d8" stroke="#333" />
<text x="690" y="186" text-anchor="middle">Fidelity gate</text>
<text x="690" y="206" text-anchor="middle">uncertainty, OOD, horizon cap</text>
<rect x="590" y="260" width="200" height="70" fill="#d8f0d8" stroke="#333" />
<text x="690" y="286" text-anchor="middle">Calibration to reality</text>
<text x="690" y="306" text-anchor="middle">real rollouts, correction</text>
<rect x="290" y="380" width="500" height="50" fill="#e6e6fa" stroke="#333" />
<text x="540" y="402" text-anchor="middle">Report: estimate + interval + validity region + assumptions</text>
<text x="540" y="420" text-anchor="middle">Confirm ranked / failing cases on hardware or physics sim</text>
<line x1="210" y1="90" x2="290" y2="130" stroke="#333" marker-end="url(#wm)" />
<line x1="210" y1="200" x2="290" y2="180" stroke="#333" marker-end="url(#wm)" />
<line x1="210" y1="310" x2="590" y2="100" stroke="#333" marker-end="url(#wm)" />
<line x1="520" y1="150" x2="590" y2="95" stroke="#333" marker-end="url(#wm)" />
<line x1="520" y1="190" x2="590" y2="195" stroke="#333" marker-end="url(#wm)" />
<line x1="690" y1="230" x2="690" y2="260" stroke="#333" marker-end="url(#wm)" />
<line x1="690" y1="330" x2="690" y2="380" stroke="#333" marker-end="url(#wm)" />
</svg>

```mermaid
flowchart TD
    A[Real initial frames + language instructions] --> B[Imagined rollout: policy + world model, horizon H]
    P[Policy under test] --> B
    B --> C[Trajectory + per-step uncertainty]
    C --> D{Fidelity gate: in validity region?}
    D -->|No| E[Mark UNRELIABLE, route to real or physics-sim test]
    D -->|Yes| F[Outcome judge: predicates, success classifier]
    F --> G[Aggregate over N rollouts: estimate + CI]
    G --> H[Calibrate against real rollouts]
    H --> I[Ranking / failure hypotheses / safety screen]
    I --> J[Confirm top findings on hardware or validated sim]
    J --> K[Assurance evidence + regression suite]
```

### Formal Framing

Let $J(\pi) = \mathbb{E}_{\tau \sim P_{real}(\cdot \mid \pi)}[R(\tau)]$ be the true performance and $\hat{J}_\psi(\pi) = \mathbb{E}_{\tau \sim P_\psi(\cdot \mid \pi)}[R(\tau)]$ its world-model estimate. The evaluation error is

$$\varepsilon(\pi) = \hat{J}_\psi(\pi) - J(\pi)$$

**Compounding-error bound.** For a bounded reward $R_{max}$, a horizon $H$, and a one-step model error measured as total variation $\epsilon_m$ on the state-action distribution induced by $\pi$, a standard simulation-lemma style bound is

$$|\hat{J}_\psi(\pi) - J(\pi)| \le O\big(H^2\, R_{max}\, \epsilon_m\big)$$

for undiscounted finite horizon, so the error grows at least linearly and often quadratically with $H$ [the exact exponent depends on the setting and assumptions]. Consequence: long-horizon estimates are much less reliable than short-horizon ones, and $\epsilon_m$ must be measured **on the policy's own state distribution**, not on the training data distribution.

**Distribution shift.** The policy under test visits states unlike those in the model's training set (especially failing or novel policies). Model error on $d^{\pi}$ can be far larger than on the dataset distribution $d^{\mathcal{D}}$:

$$\epsilon_m(\pi) = \mathbb{E}_{(s,a) \sim d^{\pi}}\big[\text{TV}(P_{real}(\cdot|s,a),\, P_\psi(\cdot|s,a))\big]$$

**Ranking objective.** For policy selection, the relevant quantity is ranking agreement, often measured with Spearman's $\rho_s$ or Kendall's $\tau$ between model-estimated and real success rates across $K$ policies:

$$\rho_s = 1 - \frac{6\sum_{i=1}^{K} d_i^2}{K(K^2-1)}$$

where $d_i$ is the rank difference for policy $i$. Also report **regret** of choosing the model's top pick: $\text{Regret} = \max_k J(\pi_k) - J(\pi_{\hat{k}})$.

**Off-policy evaluation connection.** World-model evaluation is the **model-based** branch of off-policy evaluation (OPE). The other branches are importance sampling (unbiased in principle, high variance over long horizons) and fitted-Q or **doubly robust** estimators. Doubly robust forms combine a model with importance weights to reduce bias when either component is accurate. Frameworks may report several estimators and flag disagreement as a warning.

### Fidelity Requirements for Evaluation

Visual realism is not the requirement. The requirement is **task-relevant fidelity**: does the model reproduce the outcome-determining events for the property under test?

| Fidelity dimension | Why it matters | How to test |
| --- | --- | --- |
| **Action-conditioning (controllability)** | The model must respond to the policy's action and not to spurious correlations | Counterfactual test: same context, different actions, compare predicted vs. real outcomes |
| **Contact and object dynamics** | Grasp, slip, push, and collision outcomes decide task success | Compare predicted vs. real contact events on held-out interactions |
| **Object permanence and identity** | Objects vanishing or morphing produce false successes or failures | Track-consistency metrics, human review of samples |
| **Physical plausibility** | Violations such as interpenetration or floating objects corrupt outcomes | Rule-based checks, physics-consistency scores |
| **Long-horizon stability** | Drift and blur accumulate | Error vs. horizon curves on real ground truth |
| **Failure-mode coverage** | Real failures (slips, misses, collisions) must be representable | Include failure data in training and test; measure failure-event recall |
| **Safety-relevant state visibility** | Humans, hazards, and constraint predicates must be preserved | Predicate extraction accuracy vs. real logs |
| **Calibrated uncertainty** | Gate needs to know when it is wrong | Calibration curves (ECE), rank correlation of uncertainty with error |

**Pitfall: mode collapse toward success.** Generative models trained mostly on successful demonstrations tend to render task-completing continuations even for a bad policy. This produces optimistic estimates and false passes. Mitigation: include failure and off-policy data and directly measure the false-success rate.

### Methods

#### 1. Rollout-Based Estimation with Interval Reporting

Sample $N$ imagined rollouts per initial condition, judge each outcome, and aggregate. For success probability $p$ with $k$ successes in $n$ rollouts, report a Wilson interval

$$\hat{p} = \frac{k}{n}, \qquad \text{CI} = \frac{\hat{p} + \frac{z^2}{2n} \pm z\sqrt{\frac{\hat{p}(1-\hat{p})}{n} + \frac{z^2}{4n^2}}}{1 + \frac{z^2}{n}}$$

This interval captures **sampling error only**, not model bias. Report model bias separately from the calibration step below.

#### 2. Calibration Against Real Rollouts (Prediction-Powered Inference)

A small set of $m$ real rollouts anchors a large set of $n$ model rollouts. **Prediction-powered inference (PPI)** yields a valid confidence interval that uses cheap model predictions while correcting with real labels:

$$\hat{\theta}_{PP} = \underbrace{\frac{1}{n}\sum_{i=1}^{n} \hat{f}(X_i)}_{\text{model-based estimate}} \;-\; \underbrace{\frac{1}{m}\sum_{j=1}^{m}\big(\hat{f}(X_j) - Y_j\big)}_{\text{rectifier (measured bias)}}$$

Here $\hat{f}$ is the world-model outcome for a scenario and $Y_j$ is the real outcome on the $m$ labeled scenarios. The variance is $\frac{\sigma^2_{\hat f}}{n} + \frac{\sigma^2_{\text{rect}}}{m}$. If the model is accurate, the rectifier variance is small and the interval is tight; if it is inaccurate, the interval widens honestly instead of silently biasing. The real rollouts must be sampled from the same scenario distribution as the model-evaluated ones.

#### 3. Uncertainty-Aware Gating

Estimate epistemic uncertainty $u_t$ per step by ensemble disagreement, latent variance, or a learned error predictor. Cap the horizon or discard the rollout when uncertainty exceeds a threshold calibrated on real data:

$$\text{valid}(\tau) = \mathbb{1}\Big[\max_t u_t \le \eta\Big], \qquad \eta \text{ chosen so that } P(\text{error} > \epsilon \mid u \le \eta) \le \delta_{gate}$$

Report the **coverage** (fraction of rollouts passing the gate). A gate that rejects most rollouts is informative about model limits and not a failure of the method.

#### 4. Ranking Validation

Collect real success rates for $K$ policies (or checkpoints) on a benchmark. Compute the model-predicted success and report $\rho_s$, Kendall's $\tau$, the pairwise ranking accuracy, and the regret. Validate on held-out policies, since a model tuned to reproduce known policies can fail on new ones.

#### 5. Failure Discovery with the World Model as Search Environment

Use the model as the environment for falsification: optimize initial conditions, instructions, and perturbations to minimize STL robustness $\rho$ (as in simulation-based falsification), then **replay candidate failures in an independent environment**. The world model only *proposes* hypotheses. A finding counts as a failure only after confirmation on hardware or validated physics simulation. Also test whether the search exploits model artifacts: a "failure" caused by a model glitch (an object vanishing) is a false positive that should be labeled and fed back as model-training data.

#### 6. Safety Screening and Action Steering

At runtime or in planning, imagine the consequences of candidate actions or plans and reject those predicted to violate constraints:

$$a^* = \arg\max_{a \in \mathcal{C}} \; V(o, a) \quad \text{s.t.} \quad \hat{P}_\psi\big(\text{violation} \mid o, a\big) \le \delta$$

This resembles the "predict outcomes, then judge" pattern used in foresight-style steering methods (for example FOREWARN, which pairs a latent world model with a vision-language judge [Unverified: implementation details]). Treat it as a **probabilistic pre-filter** with latency cost. The authority to actuate must remain with a deterministic guard, such as a CBF filter, shield, or constraint checker, because the world model's false-negative rate on hazards is not zero and is uncontrolled under shift.

#### 7. Real-to-Sim Evaluation

Reconstruct a real scene (geometry and appearance) into a physics simulator, then run the policy with rendered observations and simulated physics. Compared with a pure learned model, contact behavior comes from physics, although visual and material parameter gaps remain. Report correlation of simulated vs. real success across policies, as in the world-model case.

### Outcome Judging

The world model produces observations. Something must convert them into a verdict.

| Judge type | Mechanism | Trust considerations |
| --- | --- | --- |
| **Structured predicate extraction** | State or object detectors feed STL/LTL predicates | Deterministic given the extractor; accuracy must be validated; safest for constraints |
| **Task-success classifier** | Learned classifier on final frames or clips | Calibrated on real labeled outcomes; test on model-generated frames, since these differ from real frames |
| **VLM-as-judge** | Prompted vision-language model scores success or safety | Non-deterministic, prompt-sensitive, susceptible to generated-frame artifacts; measure agreement with human labels and inter-run consistency |
| **Human review** | Sampled audit of imagined rollouts | Ground truth for judge validation; expensive |

**Judge validation:** compute precision, recall, and Cohen's $\kappa$ against human labels on model-generated rollouts specifically, since judge accuracy on real video does not transfer automatically. Include adversarially difficult cases (near-misses, partial grasps, occlusion).

### Implementation Skeleton

**Example** (evaluator with uncertainty gate, Wilson interval, and PPI correction)

```python
from __future__ import annotations
import math
from dataclasses import dataclass
from typing import Callable, Protocol
import numpy as np

class WorldModel(Protocol):
    def reset(self, init: dict, rng: np.random.Generator) -> object: ...
    def step(self, state: object, action: np.ndarray) -> tuple[object, np.ndarray, float]:
        """returns (next_state, observation, epistemic_uncertainty)"""

Policy = Callable[[np.ndarray], np.ndarray]
Judge = Callable[[list[np.ndarray]], bool]            # True = task success / property satisfied

@dataclass
class Rollout:
    success: bool
    max_unc: float
    valid: bool
    horizon: int

def rollout(model: WorldModel, policy: Policy, judge: Judge, init: dict,
            H: int, eta: float, rng: np.random.Generator) -> Rollout:
    s = model.reset(init, rng)
    obs_seq: list[np.ndarray] = []
    o = init["obs0"]
    max_u = 0.0
    for t in range(H):
        a = policy(o)
        s, o, u = model.step(s, a)
        obs_seq.append(o)
        max_u = max(max_u, u)
        if max_u > eta:                                # fidelity gate: stop trusting the rollout
            return Rollout(False, max_u, False, t + 1)
    return Rollout(judge(obs_seq), max_u, True, H)

def wilson(k: int, n: int, z: float = 1.96) -> tuple[float, float]:
    if n == 0:
        return (0.0, 1.0)
    p = k / n
    d = 1 + z * z / n
    c = (p + z * z / (2 * n)) / d
    h = z * math.sqrt(p * (1 - p) / n + z * z / (4 * n * n)) / d
    return max(0.0, c - h), min(1.0, c + h)

def evaluate(model, policy, judge, inits, H, eta, n_per_init, seed=0):
    rng = np.random.default_rng(seed)
    rs = [rollout(model, policy, judge, i, H, eta, rng)
          for i in inits for _ in range(n_per_init)]
    valid = [r for r in rs if r.valid]
    k = sum(r.success for r in valid)
    return {
        "coverage": len(valid) / len(rs),              # fraction passing the fidelity gate
        "p_hat": k / len(valid) if valid else float("nan"),
        "wilson_ci_sampling_only": wilson(k, len(valid)),
        "n_valid": len(valid), "n_total": len(rs),
    }

def ppi_mean(model_outcomes_big: np.ndarray,
             model_outcomes_labeled: np.ndarray,
             real_outcomes_labeled: np.ndarray, z: float = 1.96):
    """Prediction-powered estimate of success rate with a normal-approximation interval.
    Inputs are 0/1 arrays; labeled arrays are paired per scenario."""
    n, m = len(model_outcomes_big), len(real_outcomes_labeled)
    rect = model_outcomes_labeled.astype(float) - real_outcomes_labeled.astype(float)
    theta = model_outcomes_big.mean() - rect.mean()
    se = math.sqrt(model_outcomes_big.var(ddof=1) / n + rect.var(ddof=1) / m)
    return theta, (theta - z * se, theta + z * se)

def ranking_agreement(model_scores: list[float], real_scores: list[float]) -> dict:
    """Spearman (via rank differences, no-ties formula) and regret of the model's top pick."""
    K = len(model_scores)
    rk = lambda v: np.argsort(np.argsort(v))
    d = rk(model_scores) - rk(real_scores)
    rho = 1 - 6 * float(np.sum(d ** 2)) / (K * (K * K - 1))
    pick = int(np.argmax(model_scores))
    return {"spearman": rho, "regret": max(real_scores) - real_scores[pick]}
```

**Output** (illustrative values for a 4-policy benchmark)

```text
coverage: 0.86  p_hat: 0.62  wilson_ci_sampling_only: (0.55, 0.69)
ppi estimate: 0.55  CI: (0.46, 0.64)     # wider and lower than the raw model estimate: the rectifier corrected optimistic bias
ranking: spearman 0.80  regret 0.04
```

The raw model estimate (0.62) has a narrow sampling-only interval that excludes the PPI-corrected value (0.55). This is the expected signature of model bias, and it is why the sampling interval alone must not be reported as the evaluation uncertainty.

**Example** (validating the model's action sensitivity with a counterfactual probe)

```python
def action_sensitivity_probe(model, policy_real_logs, alt_actions, outcome_fn):
    """
    For logged (state, action) contexts with real outcomes, replay the same context with
    alternative actions. A model that ignores action conditioning yields near-identical
    predictions across actions, which shows up as low predicted-outcome variance vs. real variance.
    """
    pred_var, real_var = [], []
    for ctx in policy_real_logs:
        preds = [outcome_fn(model, ctx, a) for a in alt_actions]
        pred_var.append(float(np.var(preds)))
        real_var.append(float(np.var(ctx["real_outcomes_for_alt_actions"])))
    return float(np.mean(pred_var)), float(np.mean(real_var))
```

### Metrics

| Category | Metric | Notes |
| --- | --- | --- |
| **Estimation** | Absolute error $\lvert\hat{J} - J\rvert$, bias, calibration of intervals (coverage of true value) | Needs real ground truth on a held-out set |
| **Ranking** | Spearman $\rho_s$, Kendall $\tau$, pairwise accuracy, top-$k$ regret | Validate on held-out policies |
| **Fidelity** | Error vs. horizon, contact-event F1, action-sensitivity ratio, physical-plausibility violation rate | Task-relevant, not just pixel metrics |
| **Perceptual/video** | FVD, LPIPS, PSNR, SSIM | Weak proxies; high scores do not imply outcome fidelity |
| **Judge** | Precision, recall, Cohen's $\kappa$ vs. humans on generated rollouts; run-to-run agreement | Especially for VLM judges |
| **Uncertainty** | ECE, error-uncertainty rank correlation, gate coverage, false-accept rate of the gate | Determines whether gating is trustworthy |
| **Failure discovery** | Confirmed-failure rate (fraction of model-proposed failures reproduced in real/physics sim), false-positive artifact rate | Measures search utility |
| **Safety screening** | Recall on real hazards (false-negative rate with an upper confidence bound), added latency | Must be measured on shifted and adversarial inputs |
| **Cost** | Real-rollout equivalents saved, wall-clock per imagined rollout | Justifies the method |

### Lifecycle Integration

| Phase | Role of the world-model evaluator |
| --- | --- |
| **Specification** | Express task success and safety predicates in forms the judge can compute; record which properties are evaluable in the model |
| **Model qualification** | Build a real-rollout calibration set; establish the validity region (ODD, horizon, embodiment, object classes) and gate thresholds |
| **Development** | Cheap policy iteration and checkpoint ranking; failure hypotheses for targeted data collection |
| **Pre-deployment** | Broad scenario sweeps with PPI-corrected estimates; confirm top failures and borderline cases on hardware |
| **Deployment** | Optional runtime screening; deterministic guard retained |
| **Operation** | Compare predicted vs. observed performance on fielded data, detect model drift, refresh calibration |
| **Change management** | Re-qualify the world model when the embodiment, sensors, environment class, or policy family changes, because validity regions do not transfer automatically |

**Assurance-case mapping:** a world-model result supports a claim of the form "under model $\psi$ qualified over region $\mathcal{V}$, the performance (or violation probability) of $\pi$ is within $[a,b]$ at confidence $1-\delta$, corrected by $m$ real trials." It does not support claims outside $\mathcal{V}$, nor claims of formal safety. Applicable standards (for example ISO 26262/SOTIF, UL 4600, ISO 10218, IEC 61508) address simulation credibility and tool qualification differently by domain and edition, so verify clause applicability against current versions.

### Common Pitfalls

1. **Reporting only sampling error.** A narrow interval from many imagined rollouts hides model bias; always add calibration to real data (PPI or an equivalent).
2. **Evaluating inside the training distribution.** Model error measured on demonstrations underestimates error on the policy's induced distribution, especially for poor policies.
3. **Success bias.** Models trained on successful data render successes for failing policies. Include failure data and measure false-success rate.
4. **Ignoring horizon.** Compounding error makes long-horizon estimates unreliable; cap horizon by measured error growth.
5. **Trusting visual quality.** Photorealism and good FVD scores do not imply correct contact or action-conditioning.
6. **Ignoring action conditioning.** A model that predicts plausible video regardless of action evaluates nothing; run counterfactual action probes.
7. **Unvalidated judges.** VLM judges tuned on real footage can misjudge generated frames; validate on generated rollouts.
8. **Model exploitation.** Policies or falsifiers optimized against the model learn its artifacts; hold out an independent evaluator and rotate models.
9. **Circular evaluation.** Using the same world model for training the policy and evaluating it inflates results; keep evaluation models and data separate.
10. **Skipping physical confirmation.** Ranking and failure claims that drive release decisions need hardware or validated-physics confirmation on the critical cases.
11. **Using the model as the safety authority.** Predicted hazard absence is not a guarantee; retain deterministic guards.
12. **Stale qualification.** New embodiments, lighting, objects, or policy behaviors move outside the validity region; re-qualify on change.
13. **Rank-only success claims.** Good rank correlation on easy policies can conceal errors on the subtle differences that matter; report regret and pairwise accuracy on close pairs.
14. **Latency blindness.** Runtime screening with heavy generative models can miss control deadlines; verify worst-case timing and define fallback behavior.

### Limits of Current Knowledge

- Faithful action-conditioned modeling of contact-rich manipulation, deformable objects, and multi-agent human interaction remains an open research problem. [Inference] Fidelity in these regimes is currently the limiting factor for using world models as sole evidence.
- Published correlations between world-model-predicted and real policy performance depend on the embodiment, task set, policy family, and model version. Results may not transfer to a new setting, and specific numbers should be verified against primary sources.
- Rare hazardous events are underrepresented in training data, so models are least reliable exactly where safety evidence is most needed [Inference]. Rare-event estimates from world models should be treated as hypothesis generation.
- Formal guarantees about learned generative world models (for example bounded prediction error over a region) are largely unavailable for large video models. Conformal and PPI-style methods provide statistical, distribution-dependent coverage only.
- Standards guidance on credibility of learned simulators is still developing, so acceptance criteria are project-specific.

**Conclusion**

World models make large-scale, repeatable, and hazard-seeking policy evaluation affordable, and can rank checkpoints, propose failure hypotheses, and pre-screen actions. Their evidence is only as good as their measured fidelity on the policy's own state distribution. A sound framework gates rollouts by calibrated uncertainty, validates the outcome judge on generated data, corrects model bias with real rollouts (for example via prediction-powered inference), reports validity regions and assumptions, and confirms decision-critical findings in independent environments. Deterministic guards retain actuation authority, because a learned simulator supplies probabilistic evidence and not guarantees.

**Related Topics**

- Model-based reinforcement learning and latent dynamics models (Dreamer-style architectures)
- Action-conditioned video generation and foundation world models for robotics
- Off-policy evaluation: importance sampling, fitted-Q, doubly robust estimators
- Prediction-powered inference and conformal prediction for simulator-to-real correction
- Real-to-sim scene reconstruction (Gaussian splatting, digital twins) for policy evaluation
- Sim-to-real gap quantification and simulator credibility assessment
- Uncertainty estimation for learned dynamics: ensembles, latent variance, epistemic vs. aleatoric
- VLM-as-judge validation and success detection for robot tasks
- Falsification and rare-event simulation using learned simulators
- Test-time policy steering with world-model foresight
- Compounding-error analysis and multi-step prediction theory
- Assurance cases and tool qualification for learned simulation components