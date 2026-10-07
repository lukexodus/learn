## Staged Rollouts and A/B Testing of Policies


### Overview

A **policy**, in robot learning, is the learned (or partly learned) decision function that maps observations to actions: a manipulation policy, a navigation policy, a grasp-selection network, or a full vision-language-action model. **Staged rollout** (also called progressive or phased delivery) is the practice of exposing a new policy version to a growing fraction of the fleet in controlled steps, with predefined guardrails that halt or reverse the rollout when behavior degrades. **A/B testing** is a randomized, controlled comparison of two or more policies on live work, used to estimate the *causal* effect of a policy change on outcomes such as task success, cycle time, interventions, and safety events.

The two practices are complementary:

| Practice | Primary question | Primary risk controlled | Typical output |
| --- | --- | --- | --- |
| Staged rollout | Is it safe to expose this policy to more robots? | Blast radius of a bad release | Promote, hold, or roll back decision |
| A/B testing | Is policy B actually better than policy A? | Being fooled by noise, confounding, or selection effects | Effect estimate with uncertainty |
| Shadow mode | How would the candidate behave on real inputs? | Actuation risk (none, because it never acts) | Disagreement and offline-comparison data |

Offline evaluation and simulation cannot fully predict field behavior because of the sim-to-real gap, unmodeled environments, hardware wear, and human interaction. Live experimentation is therefore necessary, but on physical systems every experiment carries potential safety, hardware, and business cost. The engineering goal is to **extract statistically valid evidence at minimum exposure to harm**.

Robotics complicates experimentation relative to web A/B testing:

- **Physical consequence**: a poor policy can collide, drop, damage, or injure, so exposure must be limited and safety-gated.
- **Low sample rates**: a robot completes tens to thousands of tasks per day, not millions of page views, so experiments need careful power planning and often longer durations.
- **Heterogeneity**: sites, hardware revisions, tasks, lighting, and operators vary widely, creating confounding unless assignment is stratified or blocked.
- **Non-independence**: episodes from the same robot, site, or shift are correlated, invalidating naive statistics.
- **Interference and shared state**: robots share floors, humans, workflows, and sometimes centralized planners, so one robot's policy can affect another's outcomes (violating the assumption that units do not influence each other).
- **Non-stationarity**: environments drift over time, so temporal comparisons are confounded.
- **Delayed and noisy outcomes**: success labels may arrive late, be sparse, or require human review.
- **Regulatory and contractual constraints**: safety cases, customer agreements, and applicable regulation may restrict what can be tested on whom.

**Key Points**

- Treat every live policy change as a *controlled experiment on a physical system*: define hypotheses, guardrails, sample sizes, and stopping rules before exposure.
- Sequence exposure by risk: simulation, hardware-in-the-loop, shadow mode, canary, rings, full fleet. Each stage answers a different question and has its own exit criteria.
- Randomize at the correct **unit** (robot, site, shift, or task), block on known confounders, and analyze with methods that respect correlation and repeated looks.
- Separate **safety guardrails** (hard stop, no statistics needed for severe events) from **efficacy tests** (statistical evidence of improvement).
- Independent safety functions remain in force throughout; an experiment must never weaken them.

---

### Rollout and Experimentation Lifecycle

```mermaid
flowchart TD
    A[Candidate policy approved by offline gates] --> B[Define hypothesis, metrics, guardrails, unit of randomization, sample size]
    B --> C[Stage 0: Simulation and HIL confirmation]
    C --> D[Stage 1: Internal test robots and test cells]
    D --> E[Stage 2: Shadow mode on live inputs]
    E --> F{Shadow disagreement and health acceptable?}
    F -- No --> X[Halt: analyze, fix, or reject]
    F -- Yes --> G[Stage 3: Canary with randomized assignment]
    G --> H{Safety guardrails intact and no efficacy regression?}
    H -- No --> R[Automatic rollback and incident review]
    H -- Yes --> I[Stage 4: Expanding rings by site and region]
    I --> J[Stage 5: Full fleet with holdback group]
    J --> K[Soak period and long-term monitoring]
    K -->|Regression| R
    K -->|Stable| L[Retire old version, update baseline]
    R --> M[Add failure scenarios to regression suite]
    X --> M
```

A **holdback group** (a small fraction of robots kept on the previous policy even after full rollout) preserves a concurrent control for detecting slow regressions and seasonal effects, at a modest efficiency cost.

---

### Stage Definitions

| Stage | Exposure | Question answered | Typical exit criteria |
| --- | --- | --- | --- |
| Simulation and HIL | None (offline) | Does it meet contract, latency, and regression gates? | All CI gates passed |
| Internal robots / test cells | Few robots, trained staff | Does it run correctly on real hardware under supervision? | No safety events; functional checks pass |
| Shadow mode | Live robots, no actuation from candidate | Does it behave sensibly on real inputs and agree with production? | Disagreement within expected bounds; latency within budget |
| Canary | Small randomized subset controls | Are there field regressions in safety, task, or system metrics? | Guardrails satisfied over minimum sample |
| Rings | Expanding site/region groups | Does it generalize across conditions and hardware? | Guardrails per ring; no slice-level regressions |
| Full fleet with holdback | All but a control fraction | Is it stable at scale and over time? | Soak period passed; holdback comparison stable |

#### Shadow Mode

In shadow mode the candidate policy consumes the same live observations as the production policy and produces actions that are **logged, not executed**. It yields:

- **Action disagreement** between candidate and production (for example, norm of the difference between action chunks).
- **Latency and resource cost** of the candidate on target hardware under real load.
- **Predicted-vs-realized comparisons** when production actions are executed: how close did the candidate come to what worked?
- **Targeted data** at high-disagreement moments, useful for review and retraining.

Limitations: shadow mode cannot reveal *closed-loop* consequences, because the candidate's actions never influence future observations. A candidate that agrees with production step by step can still diverge once it controls the robot. Shadow results therefore support go/no-go for canary but do not replace it.

**Example: Shadow-Mode Disagreement Logger**

```python
import numpy as np
from dataclasses import dataclass, field
from typing import List

@dataclass
class ShadowStats:
    disagreements: List[float] = field(default_factory=list)
    latencies_ms: List[float] = field(default_factory=list)
    flagged: List[int] = field(default_factory=list)

def shadow_step(step_idx, obs, prod_policy, cand_policy, stats: ShadowStats,
                flag_threshold: float = 0.5):
    """Run both policies on the same observation; execute production only."""
    import time
    a_prod = prod_policy(obs)
    t0 = time.perf_counter()
    a_cand = cand_policy(obs)                       # computed but NEVER sent to actuators
    stats.latencies_ms.append((time.perf_counter() - t0) * 1e3)
    d = float(np.linalg.norm(np.asarray(a_cand) - np.asarray(a_prod)))
    stats.disagreements.append(d)
    if d > flag_threshold:
        stats.flagged.append(step_idx)              # candidate frames for upload/review
    return a_prod                                   # only production action is executed

def shadow_report(stats: ShadowStats) -> dict:
    d, l = np.array(stats.disagreements), np.array(stats.latencies_ms)
    return {"steps": len(d), "mean_disagreement": float(d.mean()),
            "p95_disagreement": float(np.percentile(d, 95)),
            "flagged_fraction": len(stats.flagged) / len(d),
            "p95_latency_ms": float(np.percentile(l, 95))}

rng = np.random.default_rng(0)
prod = lambda o: np.tanh(o[:7])
cand = lambda o: np.tanh(o[:7]) + rng.normal(0, 0.1, 7)      # similar but not identical
st = ShadowStats()
for i in range(500):
    shadow_step(i, rng.normal(size=8), prod, cand, st)
print({k: round(v, 3) for k, v in shadow_report(st).items()})
```

**Output** *(values vary with the random draws)*

```plaintext
{'steps': 500, 'mean_disagreement': 0.2.., 'p95_disagreement': 0.3.., 'flagged_fraction': 0.0.., 'p95_latency_ms': 0.0..}
```

---

### Experimental Design for Robot Policies

#### Define the Hypothesis and Estimand

State precisely what is being estimated. For example: "Policy B changes the first-attempt pick success rate by at least +3 percentage points relative to Policy A on tote-picking tasks across sites 1 to 6." The **estimand** specifies population, outcome, contrast, and time window. Vague goals ("see if it's better") lead to post hoc metric shopping.

#### Choose the Unit of Randomization

The randomization unit determines validity.

| Unit | Advantages | Drawbacks |
| --- | --- | --- |
| Task/episode | Many units; high power; within-robot comparison | Interference if policies share state or affect subsequent tasks; contamination from carry-over between episodes; unsafe or impractical to switch policy each task on some systems |
| Robot | Clean separation of policy exposure; simple to operate | Fewer units; robot-level heterogeneity (wear, calibration) adds variance; need blocking |
| Shift/day per robot (switchback) | Controls robot heterogeneity; moderate unit count | Time effects and carry-over; needs balanced scheduling |
| Site/cluster | Handles interference from shared workflows and human coordination | Very few units; low power; strong site confounding |
| Workcell / station | Natural for fixed-workcell deployments | Similar limits to robot-level |

Guidance:

- Randomize at the **smallest unit that avoids interference and contamination**. If robots at a site share a floor, traffic planner, or human workflow, robot-level randomization may violate the no-interference assumption, so cluster randomization at the site level (with fewer units and lower power) may be necessary.
- **Episode-level randomization within a robot** (interleaving A and B tasks) controls robot-level confounders and is efficient, but only valid if episodes are independent (no carry-over, such as object placement left by the previous policy).
- When independence fails, use **switchback designs** (alternate policies in time blocks per unit) with washout periods, and analyze block-level results.

#### Blocking, Stratification, and Randomization Mechanics

Fleets are heterogeneous, so pure simple randomization can by chance place all easy sites in one arm.

- **Stratified randomization**: randomize within strata (site, hardware revision, task type), ensuring balance.
- **Blocked assignment** keeps arm sizes balanced over time.
- **Pair matching** for robots: pair similar robots (same hardware, site, task load) and randomize within pairs.
- **Deterministic hashing** of unit ID plus experiment name gives stable, reproducible, auditable assignment that survives restarts.
- **Pre-specify exclusions** (robots in maintenance, sites with safety restrictions) before assignment, not after seeing outcomes.

**Example: Stratified, Hash-Based Assignment**

```python
import hashlib
from collections import defaultdict

def _u(unit_id: str, experiment: str, salt: str = "v1") -> float:
    """Deterministic pseudo-random number in [0,1) from unit and experiment identifiers."""
    h = hashlib.sha256(f"{experiment}:{salt}:{unit_id}".encode()).hexdigest()
    return int(h[:12], 16) / float(16**12)

def assign_stratified(units, experiment, arms=("control", "treatment"), weights=(0.5, 0.5)):
    """units: list of dicts with 'id' and 'stratum'. Returns {id: arm}, balanced within each stratum."""
    by_stratum = defaultdict(list)
    for u in units:
        by_stratum[u["stratum"]].append(u)
    assignment = {}
    for stratum, members in by_stratum.items():
        ordered = sorted(members, key=lambda u: _u(u["id"], experiment))
        n = len(ordered)
        cum, cut = 0.0, []
        for w in weights:
            cum += w
            cut.append(round(cum * n))
        idx = 0
        for arm, c in zip(arms, cut):
            while idx < c:
                assignment[ordered[idx]["id"]] = arm
                idx += 1
    return assignment

fleet = [{"id": f"R-{i:03d}", "stratum": f"site{i % 3}-hw{i % 2}"} for i in range(24)]
a = assign_stratified(fleet, "pickpolicy-2.4.0-vs-2.3.0")
counts = defaultdict(lambda: defaultdict(int))
for u in fleet:
    counts[u["stratum"]][a[u["id"]]] += 1
print({k: dict(v) for k, v in counts.items()})
```

**Output** *(exact strata counts depend on the fleet composition)*

```plaintext
{'site0-hw0': {'control': 2, 'treatment': 2}, 'site1-hw1': {'control': 2, 'treatment': 2}, ...}
```

#### Metrics: Primary, Secondary, and Guardrail

Pre-register metrics to avoid cherry-picking.

| Category | Purpose | Examples |
| --- | --- | --- |
| Primary (one, or a small ordered set) | Decision metric for the hypothesis | First-attempt success rate; interventions per 100 tasks; throughput |
| Secondary | Explain and contextualize | Cycle time percentiles, retry rate, path length, smoothness (jerk), energy |
| Guardrail | Detect unacceptable side effects | Safety events, protective stops, collisions, force-limit hits, latency p99, crash rate, damage/defect rate |
| Diagnostic | Debugging | Confidence distributions, drift scores, failure-mode shares |

Guardrail metrics have **non-inferiority** or **hard-limit** semantics: the experiment must not degrade them beyond a margin, or must not produce any event of a severe class, regardless of primary-metric gains.

---

### Statistical Foundations

#### Comparing Success Rates

For binary outcomes with $n_A$ and $n_B$ attempts and $k_A$, $k_B$ successes, the estimated difference is $\hat{\delta} = \hat{p}_B - \hat{p}_A$. A normal-approximation confidence interval for an unpaired comparison is:

$$\hat{\delta} \pm z_{1-\alpha/2}\sqrt{\frac{\hat{p}_A(1-\hat{p}_A)}{n_A} + \frac{\hat{p}_B(1-\hat{p}_B)}{n_B}}$$

This assumes independent episodes. With clustering (episodes grouped by robot or site), the effective sample size shrinks; use cluster-robust methods.

#### Design Effect for Clustered Data

If episodes within a cluster (robot or site) are correlated with intraclass correlation $\rho$ and average cluster size $m$, the **design effect** inflates variance:

$$\text{DEFF} = 1 + (m - 1)\rho, \qquad n_{\text{eff}} = \frac{n}{\text{DEFF}}$$

Even a modest $\rho$ (for example, 0.05) with many episodes per robot can reduce the effective sample size dramatically, which is why "we ran 10,000 episodes" may provide far less evidence than it sounds when they come from six robots.

#### Sample Size and Power

For a two-sided test comparing two proportions at significance level $\alpha$ and power $1-\beta$, the approximate per-arm sample size for independent episodes is:

$$n \approx \frac{\left(z_{1-\alpha/2}\sqrt{2\bar{p}(1-\bar{p})} + z_{1-\beta}\sqrt{p_A(1-p_A)+p_B(1-p_B)}\right)^2}{(p_A-p_B)^2}, \quad \bar{p}=\frac{p_A+p_B}{2}$$

Multiply by DEFF for clustered designs. Small effects on high-baseline metrics require large samples: detecting a 2-point improvement from 90% to 92% needs on the order of thousands of episodes per arm even before clustering.

**Example: Power Calculation With Design Effect**

```python
import math
from scipy.stats import norm

def n_per_arm(p_a, p_b, alpha=0.05, power=0.8):
    z_a, z_b = norm.ppf(1 - alpha / 2), norm.ppf(power)
    p_bar = (p_a + p_b) / 2
    num = (z_a * math.sqrt(2 * p_bar * (1 - p_bar)) +
           z_b * math.sqrt(p_a * (1 - p_a) + p_b * (1 - p_b))) ** 2
    return num / (p_a - p_b) ** 2

def with_clustering(n_indep, episodes_per_cluster, icc):
    deff = 1 + (episodes_per_cluster - 1) * icc
    return n_indep * deff, deff

n0 = n_per_arm(0.90, 0.92)
n_cl, deff = with_clustering(n0, episodes_per_cluster=200, icc=0.03)
print(round(n0), round(deff, 2), round(n_cl))
print("robots per arm needed:", math.ceil(n_cl / 200))
```

**Output**

```plaintext
3213 6.97 22401
robots per arm needed: 113
```

The example shows how an apparently modest sample of about 3,200 independent episodes per arm balloons to over 22,000 episodes (or about 113 robots per arm at 200 episodes each) once within-robot correlation is accounted for. Small fleets often cannot detect small effects at the robot level, which motivates paired, within-robot, or variance-reduced designs.

#### Variance Reduction

Because robot experiments are expensive, variance reduction is high-value:

- **Paired or interleaved episodes** within the same robot and time window.
- **Stratification and blocking** on site, hardware, and task.
- **CUPED / covariate adjustment**: regress the outcome on pre-experiment covariates (for example, each robot's pre-period success rate) and analyze residuals; can substantially reduce variance when covariates predict outcomes.
- **Regression adjustment** for known covariates (task difficulty, object category, lighting).
- **Longer or repeated measurement** per unit.

The CUPED-adjusted outcome is $Y_i^{adj} = Y_i - \theta\,(X_i - \bar{X})$, with $\theta = \operatorname{Cov}(Y, X)/\operatorname{Var}(X)$ estimated from pooled data; the adjusted estimator has variance reduced by a factor of about $(1-\rho_{XY}^2)$ [Inference: realized gain depends on covariate quality].

#### Cluster-Aware Analysis

- **Cluster bootstrap**: resample robots (or sites) with all their episodes, not individual episodes.
- **Cluster-robust standard errors** in regression (sandwich estimators).
- **Mixed-effects models** with random intercepts for robot and site.
- **Randomization inference / permutation tests** at the assignment unit, which make few distributional assumptions and match the actual randomization.

**Example: Cluster Bootstrap for Treatment Effect**

```python
import numpy as np

def cluster_bootstrap_diff(data, n_boot=4000, seed=0):
    """
    data: dict robot_id -> (arm, successes, attempts), arm in {'A','B'}.
    Resamples robots within each arm and recomputes pooled success-rate difference B - A.
    """
    rng = np.random.default_rng(seed)
    A = [(s, n) for arm, s, n in data.values() if arm == "A"]
    B = [(s, n) for arm, s, n in data.values() if arm == "B"]
    diffs = np.empty(n_boot)
    for i in range(n_boot):
        a = [A[j] for j in rng.integers(0, len(A), len(A))]
        b = [B[j] for j in rng.integers(0, len(B), len(B))]
        pa = sum(s for s, _ in a) / sum(n for _, n in a)
        pb = sum(s for s, _ in b) / sum(n for _, n in b)
        diffs[i] = pb - pa
    return np.percentile(diffs, [2.5, 50, 97.5])

rng = np.random.default_rng(5)
data = {}
for r in range(20):                                  # 20 robots per arm, 150 attempts each
    base = rng.normal(0.88, 0.03)                    # robot-level heterogeneity
    data[f"A{r}"] = ("A", int(rng.binomial(150, np.clip(base, 0, 1))), 150)
    data[f"B{r}"] = ("B", int(rng.binomial(150, np.clip(base + 0.03, 0, 1))), 150)
lo, med, hi = cluster_bootstrap_diff(data)
print(f"diff 95% CI: [{lo:.3f}, {hi:.3f}], median {med:.3f}")
```

**Output** *(values vary with the random draws)*

```plaintext
diff 95% CI: [0.0.., 0.0..], median 0.0..
```

---

### Handling Repeated Looks and Early Stopping

Robotics experiments are monitored continuously (safety demands it), and stakeholders want early answers. Checking a fixed-horizon test repeatedly and stopping at the first "significant" result inflates false-positive rates. Options:

| Approach | Description | Use |
| --- | --- | --- |
| Fixed-horizon test | Decide sample size in advance; analyze once | Simple; requires discipline not to peek |
| Group-sequential designs | Pre-planned interim analyses with alpha-spending (for example, O'Brien–Fleming or Pocock boundaries) | Planned interim looks for efficacy or futility |
| Sequential probability ratio test (SPRT) | Log-likelihood ratio accumulated until crossing bounds | Continuous monitoring of a specific alternative |
| Always-valid inference (confidence sequences, mixture SPRT) | Confidence intervals valid at any stopping time | Continuous dashboards with rigorous coverage |
| Bayesian monitoring with pre-specified decision rules | Posterior probabilities and expected loss thresholds | Flexible; calibrate the false-decision rate by simulation |

**Safety monitoring is separate from efficacy testing.** Severe safety events trigger immediate halt regardless of statistical significance; guardrails on rare severe events use exact or conservative bounds and may accept a higher false-halt rate deliberately, since halting is cheap relative to harm.

The SPRT accumulates the log-likelihood ratio for hypotheses $H_0: p = p_0$ versus $H_1: p = p_1$; after observing outcomes $x_1,\dots,x_t$:

$$\Lambda_t = \sum_{i=1}^{t} \log\frac{f(x_i\mid p_1)}{f(x_i\mid p_0)}$$

with stopping when $\Lambda_t \ge \log\frac{1-\beta}{\alpha}$ (accept $H_1$) or $\Lambda_t \le \log\frac{\beta}{1-\alpha}$ (accept $H_0$).

**Example: SPRT for a Failure-Rate Guardrail**

```python
import math

def sprt_guardrail(outcomes, p0, p1, alpha=0.05, beta=0.2):
    """
    Sequentially test H0: failure prob = p0 (acceptable) vs H1: failure prob = p1 (unacceptable, p1 > p0).
    outcomes: iterable of 0/1 (1 = failure event). Returns (decision, n_used).
    """
    upper = math.log((1 - beta) / alpha)       # accept H1 (bad): halt
    lower = math.log(beta / (1 - alpha))       # accept H0 (fine): continue confidently
    llr = 0.0
    for i, x in enumerate(outcomes, 1):
        llr += math.log(p1 / p0) if x else math.log((1 - p1) / (1 - p0))
        if llr >= upper:
            return "HALT_UNACCEPTABLE", i
        if llr <= lower:
            return "ACCEPT_ACCEPTABLE", i
    return "CONTINUE", len(outcomes)

import random
random.seed(1)
good = [1 if random.random() < 0.03 else 0 for _ in range(2000)]
bad = [1 if random.random() < 0.09 else 0 for _ in range(2000)]
print(sprt_guardrail(good, p0=0.03, p1=0.08))
print(sprt_guardrail(bad, p0=0.03, p1=0.08))
```

**Output** *(decision sample sizes vary with the random draws)*

```plaintext
('ACCEPT_ACCEPTABLE', 5xx)
('HALT_UNACCEPTABLE', 1xx)
```

#### Multiple Comparisons

Testing many metrics, slices, and variants inflates false discoveries. Mitigate by pre-registering one primary metric, treating others as exploratory, applying corrections (Bonferroni, Holm, Benjamini–Hochberg false discovery rate) across families of secondary tests, and confirming surprising slice-level findings in follow-up experiments rather than acting on them directly.

---

### A/B Testing Designs Beyond Simple Two-Arm Comparisons

| Design | Description | Robotics use |
| --- | --- | --- |
| Two-arm parallel | Randomize units to A or B | Default comparison |
| Interleaved / paired | Alternate policies across consecutive tasks on the same robot | Controls robot and site effects; needs independence between episodes |
| Switchback | Alternate policy in time blocks per unit, with washout | Handles interference or carry-over; time effects need balancing |
| Cluster-randomized | Randomize whole sites or workcells | Interference across robots; few units, low power |
| Factorial | Vary multiple factors (policy × parameter setting) | Efficient exploration of interactions |
| Multi-armed | Several candidate policies simultaneously | Tournament selection; needs multiplicity control and more samples |
| Multi-armed bandit / adaptive allocation | Shift traffic toward better-performing arms | Reduces exposure to poor policies; complicates inference and can mislead under non-stationarity |
| Staggered rollout (stepped-wedge) | Sites cross from control to treatment at randomized times | Every site eventually receives the policy; allows time-adjusted estimates |
| Holdback / long-term control | Small permanent control group after rollout | Detect slow regressions and seasonality |
| Sequential Bayesian design | Update posteriors and decide with expected-loss thresholds | Flexible decisions with small samples |

#### Bandits and Safety

Adaptive allocation (for example, Thompson sampling) can reduce regret but poses risks in robotics: it can concentrate exposure on an arm based on early noise, and outcome delays make adaptation unreliable. Safe deployment typically uses **constrained** exploration: restrict candidates to those that already passed offline and safety gates, cap exposure per arm, and enforce hard guardrails independent of the bandit logic [Inference: appropriate use of bandits depends on outcome delay, non-stationarity, and safety constraints].

#### Interference and Spillover

If policies interact (fleet-level path planning, shared aisles, handovers between robots, or a human co-worker adapting to the robot mix), outcomes for one robot depend on others' policies. Signs: treatment effects differ dramatically at different treatment fractions; site-level throughput changes not explained by robot-level metrics. Remedies: cluster randomization by site, buffer zones, **exposure-mapping** analyses, and measurement of system-level (site throughput) metrics as primary outcomes.

---

### Off-Policy Evaluation as a Complement

**Off-policy evaluation (OPE)** estimates a candidate policy's performance using logged data collected under a different (behavior) policy, before or alongside live tests. It cannot replace live experiments but can screen candidates and improve experimental efficiency.

| Estimator | Idea | Caveat |
| --- | --- | --- |
| Importance sampling (IS) | Reweight logged returns by likelihood ratio of candidate vs. behavior actions | High variance for long horizons; requires known/estimated behavior probabilities and overlap |
| Weighted / self-normalized IS | Normalize weights for lower variance | Introduces bias |
| Doubly robust (DR) | Combine a learned value/reward model with importance weights | Better variance/bias trade-off; sensitive to model quality |
| Direct method | Evaluate with a learned dynamics/reward model | Bias from model error; compounding error |
| Fitted Q-evaluation | Regress value functions from logged data | Requires coverage of candidate's state-action distribution |
| Simulation-based evaluation | Roll out in a calibrated simulator | Sim-to-real gap |

For a candidate policy $\pi$ and behavior policy $\mu$, the per-trajectory importance-sampling estimate of expected return is:

$$\hat{V}_{IS}(\pi) = \frac{1}{N}\sum_{i=1}^{N} \left(\prod_{t=0}^{T_i-1}\frac{\pi(a_t^{(i)}\mid s_t^{(i)})}{\mu(a_t^{(i)}\mid s_t^{(i)})}\right) G^{(i)}$$

where $G^{(i)}$ is the return of trajectory $i$. The product of ratios can explode for long horizons and for continuous-action policies where $\pi$ is deterministic or has little overlap with $\mu$, so OPE for high-dimensional robot policies is often unreliable in absolute terms and is best used for **ranking and screening** with validation against live results [Inference: reliability depends on overlap and horizon].

**Example: Weighted Importance Sampling With an Effective-Sample-Size Check**

```python
import numpy as np

def wis_estimate(logp_pi, logp_mu, returns):
    """
    logp_pi, logp_mu: arrays of per-trajectory summed log-probabilities under candidate and behavior policies.
    returns: per-trajectory returns. Returns (estimate, effective_sample_size).
    """
    log_w = np.asarray(logp_pi) - np.asarray(logp_mu)
    log_w -= log_w.max()                            # stabilize
    w = np.exp(log_w)
    est = float(np.sum(w * returns) / np.sum(w))
    ess = float(np.sum(w) ** 2 / np.sum(w ** 2))    # effective sample size
    return est, ess

rng = np.random.default_rng(0)
N = 500
returns = rng.normal(1.0, 0.5, N)
logp_mu = rng.normal(-8.0, 1.0, N)
logp_pi = logp_mu + rng.normal(0.0, 0.7, N)         # moderately different policy
est, ess = wis_estimate(logp_pi, logp_mu, returns)
print(round(est, 3), round(ess, 1), "of", N)
```

**Output** *(values vary with the random draws)*

```plaintext
1.0.. 1xx.x of 500
```

A low effective sample size relative to $N$ signals that a few trajectories dominate the estimate and the OPE result should not be trusted.

---

### Guardrails, Automated Decisions, and Rollback

#### Guardrail Types

| Guardrail class | Semantics | Example |
| --- | --- | --- |
| Hard safety stop | Any occurrence of a severe event halts the experiment immediately | Collision with a person, force above hard limit, e-stop attributable to the policy |
| Rate-based safety | Upper confidence bound on event rate must stay below a ceiling | Protective-stop rate |
| Non-inferiority | Lower bound on (treatment − control) above −margin | Success rate, throughput |
| Resource/latency | Percentile or maximum thresholds | p99 latency; deadline misses |
| Update health | Activation and rollback rates | Failed activations |
| Data integrity | Telemetry completeness | Missing logs invalidate the test |
| Sample-ratio mismatch (SRM) | Observed allocation matches planned allocation | Detects assignment or logging bugs |

**Sample-ratio mismatch** is an important experiment-health check: if a 50/50 assignment yields 55/45 observed exposure beyond chance (tested by chi-square), something is wrong (for example, one arm's robots drop out or fail to report) and results are unreliable.

#### Automated Rollout Controller

A rollout controller evaluates guardrails per stage and decides among *promote*, *hold* (collect more data), or *rollback*. It should be deterministic, logged, and overridable by humans, and it should treat missing data conservatively (no data means no promotion).

```mermaid
stateDiagram-v2
    [*] --> Shadow
    Shadow --> Canary: shadow gates pass
    Shadow --> Halted: shadow gates fail
    Canary --> RingN: guardrails pass with min sample
    Canary --> Hold: insufficient data
    Hold --> Canary: more data collected
    Canary --> RolledBack: hard-stop or guardrail breach
    RingN --> RingN1: guardrails pass
    RingN --> RolledBack: breach
    RingN1 --> FullFleet: final ring passes
    FullFleet --> Soak: holdback group retained
    Soak --> Complete: soak period passed
    Soak --> RolledBack: regression vs holdback
    RolledBack --> [*]
    Halted --> [*]
    Complete --> [*]
```

**Example: Rollout Controller With SRM Check and Decision Logic**

```python
import math
from dataclasses import dataclass
from scipy.stats import chi2

@dataclass
class ArmStats:
    exposure_tasks: int
    successes: int
    interventions: int
    severe_safety_events: int
    p99_latency_ms: float

def srm_pvalue(n_control, n_treat, planned_treat_frac=0.5):
    total = n_control + n_treat
    exp_t, exp_c = total * planned_treat_frac, total * (1 - planned_treat_frac)
    stat = (n_treat - exp_t) ** 2 / exp_t + (n_control - exp_c) ** 2 / exp_c
    return float(chi2.sf(stat, df=1))

def upper_bound_diff(x_t, n_t, x_c, n_c, z=1.645):
    p_t, p_c = x_t / n_t, x_c / n_c
    se = math.sqrt(p_t * (1 - p_t) / n_t + p_c * (1 - p_c) / n_c)
    return (p_t - p_c) + z * se

def lower_bound_diff(x_t, n_t, x_c, n_c, z=1.645):
    p_t, p_c = x_t / n_t, x_c / n_c
    se = math.sqrt(p_t * (1 - p_t) / n_t + p_c * (1 - p_c) / n_c)
    return (p_t - p_c) - z * se

def decide(control: ArmStats, treat: ArmStats, *, planned_treat_frac=0.5,
           min_tasks=400, success_margin=0.02, max_extra_intervention_rate=0.015,
           max_p99_ms=80.0):
    if treat.severe_safety_events > 0:
        return "ROLLBACK", "severe safety event in treatment"
    if srm_pvalue(control.exposure_tasks, treat.exposure_tasks, planned_treat_frac) < 0.001:
        return "HOLD", "sample-ratio mismatch: investigate assignment/logging"
    if min(control.exposure_tasks, treat.exposure_tasks) < min_tasks:
        return "HOLD", "insufficient evidence"
    if treat.p99_latency_ms > max_p99_ms:
        return "ROLLBACK", "latency guardrail"
    if upper_bound_diff(treat.interventions, treat.exposure_tasks,
                        control.interventions, control.exposure_tasks) > max_extra_intervention_rate:
        return "ROLLBACK", "intervention-rate guardrail"
    if lower_bound_diff(treat.successes, treat.exposure_tasks,
                        control.successes, control.exposure_tasks) < -success_margin:
        return "ROLLBACK", "success non-inferiority failed"
    return "PROMOTE", "guardrails satisfied"

control = ArmStats(exposure_tasks=1200, successes=1080, interventions=36, severe_safety_events=0, p99_latency_ms=61.0)
treat_ok = ArmStats(exposure_tasks=1180, successes=1075, interventions=33, severe_safety_events=0, p99_latency_ms=63.0)
treat_bad = ArmStats(exposure_tasks=1180, successes=1010, interventions=70, severe_safety_events=0, p99_latency_ms=63.0)
print(decide(control, treat_ok))
print(decide(control, treat_bad))
```

**Output**

```plaintext
('PROMOTE', 'guardrails satisfied')
('ROLLBACK', 'intervention-rate guardrail')
```

---

### Operational Mechanics

#### Assignment and Configuration Delivery

- **Experiment configuration** (arms, allocation, strata, metrics, guardrails, stop rules) is stored as versioned, reviewed configuration, ideally in the same repository or registry as the policy release.
- The **fleet manager** pushes desired-state assignments; each robot's agent records the policy version and arm in every episode's telemetry.
- Assignment must be **stable** (a robot stays in its arm for the experiment's duration unless a switchback is planned) and **auditable** (assignment log preserved).
- **Kill switch**: a remote flag and local watchdog can revert any robot to the control policy within seconds, independent of the experiment platform.

#### Policy Switching Safely

- Switch policies only in **safe states** (idle, docked, between tasks), not mid-motion.
- Ensure **state handoff** correctness: recurrent hidden states, action-chunk buffers, and planners must be reset or migrated consistently between policy versions.
- Validate **observation and action interface compatibility** (schema, normalization statistics, control frequency) at switch time; refuse the switch on mismatch.
- Keep both policies resident where memory permits to enable fast fallback, and where not, keep the previous bundle on-device for rollback.

**Example: Experiment Configuration Specification**

```yaml
experiment:
  id: pickpolicy-2.4.0-vs-2.3.0
  hypothesis: "2.4.0 improves first-attempt pick success on glossy packaging by >= 3 pts without safety regression"
  owner: manipulation-team
  status: canary
  unit: robot
  arms:
    control:   {policy: pickpolicy@2.3.0, allocation: 0.5}
    treatment: {policy: pickpolicy@2.4.0, allocation: 0.5}
  stratify_by: [site, hw_revision]
  eligibility:
    include: {hw_revision: [hw2, hw3], software: ">=4.2.0,<5.0.0", calib_schema: v3}
    exclude: {sites: [site_safety_restricted], robots_in_maintenance: true}
  metrics:
    primary: {name: first_attempt_success, type: proportion, direction: increase, mde: 0.03}
    secondary: [cycle_time_p50, cycle_time_p95, retry_rate, jerk_rms]
    guardrails:
      - {name: severe_safety_events, rule: "hard_stop_if_any"}
      - {name: protective_stop_rate, rule: "ucb_le", threshold: 0.010}
      - {name: intervention_rate_diff, rule: "ucb_le", threshold: 0.015}
      - {name: p99_latency_ms, rule: "max_le", threshold: 80}
      - {name: sample_ratio_mismatch, rule: "p_gt", threshold: 0.001}
  analysis:
    method: cluster_bootstrap
    cluster: robot
    alpha: 0.05
    sequential: {method: alpha_spending, looks: [0.25, 0.5, 0.75, 1.0]}
    min_tasks_per_arm: 400
  rollout_after_success: {rings: [pilot_sites, region, fleet], holdback_fraction: 0.05, soak_days: 14}
  rollback_target: pickpolicy@2.3.0
  approvals: {safety_review: required, approvers: []}
```

---

### Interpreting Results and Making Decisions

A decision framework should account for *statistical evidence*, *practical significance*, *safety*, and *cost*.

| Outcome pattern | Interpretation | Typical action |
| --- | --- | --- |
| Primary improved with CI excluding zero; guardrails intact | Evidence of benefit | Promote to next ring; keep monitoring |
| Primary CI includes zero but excludes harm beyond margin | Non-inferior, benefit unproven | Promote if other benefits (cost, latency, maintainability) justify; otherwise hold |
| Primary CI wide and includes both meaningful benefit and harm | Underpowered | Extend the test, improve variance reduction, or accept uncertainty explicitly |
| Primary improved but a guardrail regressed | Trade-off | Do not promote by default; investigate the mechanism; consider targeted fix |
| Effect heterogeneous across slices | Some conditions benefit, others harm | Restrict rollout to benefiting slices, or fix and retest; treat slice findings as hypotheses |
| Novelty or learning effects | Early effects fade or grow as operators adapt | Extend duration; compare early vs. late windows |
| SRM or data-integrity failure | Experiment invalid | Fix instrumentation; discard or rerun |

Report **effect sizes with intervals**, sample counts (episodes, robots, sites), and the analysis method. Avoid reporting only p-values or point estimates. State whether results are exploratory or confirmatory, and record decisions in the release ledger.

#### Practical vs. Statistical Significance

Specify a **minimum detectable effect (MDE)** and a **minimum meaningful improvement** in advance, tied to business or operational value (for example, a 1-point success improvement at fleet scale may justify rollout, while 0.1 points may not justify added complexity). Conversely, a "non-significant" result does not demonstrate equivalence; use **equivalence or non-inferiority tests** (for example, two one-sided tests, TOST) when the goal is to show no meaningful degradation.

---

### Common Confounders and Threats to Validity

| Threat | Mechanism | Mitigation |
| --- | --- | --- |
| Selection bias | Arms differ by site, hardware, or task before treatment | Randomization with stratification; pre-specified eligibility |
| Non-random rollout order | Easy sites updated first appear to benefit | Randomize ring order or analyze with concurrent controls and adjustment |
| Time confounding | Seasonal effects, environmental changes, staff changes coincide with rollout | Concurrent control (holdback); difference-in-differences; switchback |
| Interference/spillover | One robot's policy affects another's outcomes | Cluster randomization; site-level outcomes; buffers |
| Carry-over | Prior episode leaves scene in a state favoring the next policy | Washout, randomized order, reset procedures |
| Novelty/learning effects | Humans adapt to the new behavior over time | Longer horizon; compare early vs. late windows |
| Measurement bias | Success detector differs by arm or version | Same detector, blinded review sampling, calibrate against ground truth |
| Survivorship / attrition | Robots that fail drop out of one arm | Intention-to-treat analysis; report dropout by arm |
| Simpson's paradox | Aggregate reverses within-stratum trends because of unequal mix | Stratified analysis; adjust for covariates |
| Peeking and p-hacking | Repeated looks and flexible metrics | Pre-registration; sequential methods; multiplicity control |
| Metric gaming | Policy improves the measured proxy but not the real goal | Multiple metrics, human audits, downstream outcome checks |
| Operator behavior changes | Humans intervene differently knowing which arm | Blind operators to arm where feasible; standardized intervention criteria |
| Version skew | Other software changes during experiment | Freeze non-experimental changes or record and adjust for them |
| Logging differences | One arm logs less | SRM and telemetry-completeness checks |

**Intention-to-treat (ITT)**: analyze robots by *assigned* arm even if some were later reverted or excluded, which preserves randomization. Per-protocol analyses (only robots that complied) can be reported as sensitivity checks but can be biased.

**Example: Simpson's Paradox Check by Stratified Comparison**

```python
import numpy as np

# (site, arm) -> (successes, attempts). Treatment is better within each site,
# but is allocated disproportionately to the harder site.
data = {
    ("easy", "A"): (900, 1000), ("easy", "B"): (190, 200),
    ("hard", "A"): (100, 200),  ("hard", "B"): (440, 800),
}

def rate(arm, sites=None):
    ks = [(s, n) for (site, a), (s, n) in data.items() if a == arm and (sites is None or site in sites)]
    return sum(s for s, _ in ks) / sum(n for _, n in ks)

print("pooled     A=%.3f B=%.3f" % (rate("A"), rate("B")))
for site in ("easy", "hard"):
    print("%-10s A=%.3f B=%.3f" % (site, rate("A", [site]), rate("B", [site])))
```

**Output**

```plaintext
pooled     A=0.833 B=0.630
easy       A=0.900 B=0.950
hard       A=0.500 B=0.550
```

The pooled comparison suggests B is far worse, yet B wins within every site; the difference in site mix drives the reversal. Randomization with stratification, or stratified analysis, prevents this trap.

---

### Simulation, Digital Twins, and Synthetic Controls

- **Pre-rollout simulation** can estimate variance and inform power calculations: run the candidate and baseline in simulation across scenario distributions to estimate outcome variability, then plan field sample sizes.
- **Calibrated simulation** of the deployed environment lets teams rehearse rollout logic and guardrail behavior (for example, how quickly would a 3-point regression be detected?).
- **Synthetic control / difference-in-differences** methods can estimate effects when true randomization is infeasible (for example, whole-site policy changes), by constructing a weighted combination of untreated sites that tracks the treated site's pre-period trend. These rely on strong assumptions (parallel trends, no anticipation) and are weaker than randomized designs [Inference: validity depends on how well pre-period trends match and on absence of concurrent shocks].
- **Regression discontinuity or natural experiments** occasionally arise from staggered deployment schedules; treat them as observational evidence.

**Example: Detection-Delay Simulation for a Guardrail**

```python
import numpy as np

def simulate_detection_delay(base_rate=0.030, regress_rate=0.060, tasks_per_day=150,
                             threshold_ucb=0.045, z=1.645, days=30, n_sims=2000, seed=0):
    """How many days until a guardrail flags a doubled event rate, and how often does it false-alarm?"""
    rng = np.random.default_rng(seed)
    delays, false_alarms = [], 0
    for _ in range(n_sims):
        x = n = 0
        detected = None
        for d in range(1, days + 1):
            n += tasks_per_day
            x += rng.binomial(tasks_per_day, regress_rate)
            p = x / n
            ucb_lb = p - z * np.sqrt(p * (1 - p) / n)      # lower bound of the rate
            if ucb_lb > threshold_ucb:
                detected = d
                break
        delays.append(detected if detected else days + 1)
    # False-alarm check under no regression
    fa = 0
    for _ in range(n_sims):
        x = n = 0
        for d in range(1, days + 1):
            n += tasks_per_day
            x += rng.binomial(tasks_per_day, base_rate)
            p = x / n
            if p - z * np.sqrt(p * (1 - p) / n) > threshold_ucb:
                fa += 1
                break
    return float(np.median(delays)), fa / n_sims

med_delay, fa_rate = simulate_detection_delay()
print("median detection day:", med_delay, "| false-alarm rate:", round(fa_rate, 3))
```

**Output** *(values vary with the random draws)*

```plaintext
median detection day: 3.0 | false-alarm rate: 0.00x
```

Such simulations tune thresholds and minimum sample sizes *before* the rollout, quantifying both detection delay and false-halt risk.

---

### Governance, Safety Case, and Ethics of Live Experimentation

- **Independent safety layer**: safety-rated functions (safety controllers, speed/force limits, protective stops) remain unaffected by policy experiments. CI verifies that safety parameters are unchanged; any experiment touching safety-relevant behavior requires formal review.
- **Risk assessment per experiment**: identify hazards introduced by the candidate policy, mitigations, and residual risk; determine whether the change alters the safety case and whether re-assessment or certification steps apply under the relevant standards and regulations (verify requirements for the product category and jurisdiction).
- **Human subjects considerations**: experiments affecting workers or the public (behavior around people, workplace monitoring) may require consultation, notification, or consent, and worker-safety and labor rules may apply. Consult legal and ethics advisors.
- **Customer agreements**: obtain contractual permission for experimentation at customer sites, define data handling, and provide opt-out mechanisms and exclusion lists.
- **Transparency and audit**: maintain an experiment registry (hypothesis, design, approvals, results, decisions) and an immutable release ledger.
- **Fairness across sites and users**: avoid systematically assigning riskier candidates to less powerful customers or sites; document assignment rules.
- **Blast-radius limits**: cap exposure (robots, sites, task types) by policy, especially for higher-risk behaviors (high force, high speed, proximity to people).
- **Incident response**: predefined halt criteria, communications, and forensic data retention, with rehearsed rollback.

---

### Worked Example: Staged Rollout and A/B Test of a New Grasp Policy

**Scenario**: A fleet of 240 bin-picking robots across 10 warehouses runs `graspnet-policy 3.1.0`. The team has trained `3.2.0`, which uses a new wrist-camera encoder intended to improve picks on glossy, transparent-film packaging. Baseline first-attempt success on the target packaging category is about 84%; the team wants to detect a +3-point improvement without increasing interventions or safety events.

**Step 1: Pre-registration.** The team records the hypothesis, primary metric (first-attempt success on the glossy category), secondary metrics (cycle time percentiles, retry rate), guardrails (zero severe safety events; upper bound on protective-stop rate below 1%; intervention-rate difference upper bound below 1.5 points; p99 latency under 80 ms; SRM p-value above 0.001), and the analysis plan (cluster bootstrap by robot, alpha spending with four looks).

**Step 2: Power planning.** Pilot data estimates an intraclass correlation of about 0.03 across robot episodes and roughly 120 glossy-category picks per robot per week. Using the power formula with DEFF, the team needs on the order of 60 to 70 robots per arm over two weeks to detect +3 points with 80% power. The fleet supports this, so robot-level randomization is feasible.

**Step 3: Offline and pre-field gates.** CI shows contract compatibility, export parity, simulation non-inferiority on nominal tasks with improvement on glare-randomized scenarios, latency within budget on target hardware, and a passing failure regression suite. The safety parameter diff is empty. A reviewer signs off.

**Step 4: Shadow mode.** `3.2.0` runs in shadow on 40 robots for three days. Disagreement with `3.1.0` is concentrated on glossy items as intended; p95 latency is 36 ms against a 45 ms budget. High-disagreement clips are reviewed: most show `3.2.0` selecting grasp points on the object surface rather than on specular highlights.

**Step 5: Canary.** Twelve robots, stratified across four sites and both hardware revisions, are randomly assigned (6 treatment, 6 control). A hard-stop rule for severe safety events and the SPRT-style guardrail for protective stops are active. After 10 days and roughly 700 picks per arm, no severe events occur, SRM checks pass, and interventions are not elevated.

**Step 6: Main A/B.** The experiment expands to 130 robots (65 per arm), stratified by site and hardware, using deterministic hash assignment. Interim looks at 25%, 50%, and 75% of planned exposure use alpha-spending boundaries. At the final analysis, a cluster bootstrap over robots gives an estimated +3.4-point improvement in first-attempt success with a 95% interval of roughly [+1.1, +5.8]; cycle time p50 is unchanged, p95 slightly better; guardrails are satisfied.

**Step 7: Slice review (exploratory).** Slice analysis suggests smaller gains on one older hardware revision (`hw2`). Because slices were not the primary hypothesis, the team records this as a hypothesis for follow-up rather than restricting the rollout on that basis alone, but adds `hw2` to an enhanced-monitoring list.

**Step 8: Progressive rollout.** Rings proceed: pilot sites, then region, then full fleet, with a 5% holdback on `3.1.0` and a 14-day soak. Telemetry tagged by policy version shows stable gains; the holdback comparison confirms the effect persists after seasonal packaging changes.

**Step 9: Closure.** `3.1.0` remains the rollback target through the soak period. Newly observed residual failures (transparent bags near tote edges) enter the failure-mining queue, and their scenarios are added to the regression suite. The experiment registry entry records design, results, decisions, and approvals.

```mermaid
sequenceDiagram
    participant T as Team and registry
    participant CI as CI and safety review
    participant FM as Fleet manager
    participant R as Robots
    participant A as Analysis and guardrail service
    T->>CI: Candidate 3.2.0 plus pre-registered experiment spec
    CI->>T: Gates passed, safety diff empty, approval recorded
    T->>FM: Shadow on 40 robots
    R-->>A: Disagreement, latency, flagged clips
    A->>T: Shadow acceptable
    T->>FM: Canary 12 robots, stratified randomization
    R-->>A: Version-tagged outcomes and safety events
    A->>FM: Guardrails pass, promote
    T->>FM: Main A/B on 130 robots with sequential looks
    R-->>A: Episodes tagged with arm and version
    A->>T: Interim looks, final cluster-bootstrap estimate
    T->>FM: Rings, 5 percent holdback, soak
    A-->>FM: Holdback comparison stable
    FM->>T: Rollout complete, ledger updated
```

---

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating episodes as independent | Overconfident conclusions | Cluster-aware analysis; account for DEFF in planning |
| Rolling out to easy sites first, then comparing to others | Confounded results | Randomize or use concurrent controls with adjustment |
| Peeking and stopping at first "significant" result | Inflated false positives | Sequential methods, alpha-spending, pre-registered stopping |
| Underpowered tests | Inconclusive results, wasted exposure | Power planning, variance reduction, longer duration |
| Ignoring interference between robots | Biased effect estimates | Cluster randomization; site-level outcomes |
| No holdback after full rollout | Cannot detect slow regressions or seasonality | Retain a small control fraction |
| Success detector differs by arm | Measurement bias | Same detector; blinded audits; calibration against ground truth |
| Multiple metrics and slices without correction | False discoveries | Primary metric pre-registration; multiplicity control; confirmatory follow-ups |
| Adaptive allocation without safety limits | Exposure concentrated on noisy early winners | Constrained bandits; hard guardrails; exposure caps |
| Switching policies mid-task or without state reset | Unsafe transitions, spurious failures | Switch in safe states; validate interface and reset state |
| Guardrails evaluated on tiny samples | False halts or missed regressions | Minimum sample sizes; exact/conservative bounds; hard-stop for severe events only |
| SRM ignored | Invalid results | Automated SRM checks; instrument reliability |
| OPE used as proof | Misleading estimates under poor overlap | Use for screening; report ESS; validate live |
| Experiment changes safety-relevant behavior without review | Hazard introduction | Safety diff in CI; formal review and approval |
| Unversioned experiment configuration | Irreproducible decisions | Versioned specs and immutable ledger |
| Novelty effects mistaken for durable gains | Post-rollout disappointment | Extended windows; holdback; early vs. late comparison |
| Over-personalized policy variants | Untestable release matrix | Justify variants by measured benefit; limit arms |

---

### Reference Checklist

```markdown
**Design**
- [ ] Hypothesis, estimand, primary metric, MDE, and secondary/guardrail metrics pre-registered
- [ ] Unit of randomization chosen to avoid interference and carry-over
- [ ] Stratified/blocked assignment with deterministic, auditable hashing
- [ ] Eligibility and exclusions defined before seeing outcomes
- [ ] Power analysis including design effect for clustered data
- [ ] Sequential monitoring plan (alpha-spending, SPRT, or always-valid) and stopping rules
- [ ] Multiplicity plan for secondary metrics and slices

**Staging**
- [ ] Offline, simulation, and HIL gates passed with safety-parameter diff clean
- [ ] Shadow mode on live inputs with disagreement and latency review
- [ ] Canary with diverse, randomized subset and hard-stop safety guardrails
- [ ] Expanding rings with per-ring guardrails and minimum sample sizes
- [ ] Holdback group and soak period after full rollout
- [ ] Rollback target defined and rollback drill rehearsed

**Execution**
- [ ] Policy switching only in safe states with interface and state-handoff checks
- [ ] Every episode tagged with policy version, arm, config, and calibration
- [ ] SRM, telemetry completeness, and detector-consistency checks automated
- [ ] Kill switch and local watchdog independent of the experiment platform

**Analysis**
- [ ] Cluster-aware inference (bootstrap, robust SEs, mixed models, or randomization tests)
- [ ] Intention-to-treat primary analysis; per-protocol as sensitivity
- [ ] Variance reduction (paired designs, covariate adjustment) where applicable
- [ ] Effect sizes with intervals and sample counts reported
- [ ] Non-inferiority/equivalence tests used when goal is "no meaningful harm"
- [ ] Slice findings treated as hypotheses; confirmed in follow-up

**Governance**
- [ ] Safety review, hazard analysis, and regulatory applicability checked
- [ ] Customer and worker consultation, consent, and data-handling terms addressed
- [ ] Experiment registry and release ledger updated with decisions and evidence
- [ ] Failures converted into regression scenarios and data-collection tasks
```

---

### Conclusion

Staged rollouts and A/B tests turn policy deployment into a disciplined experimental process that balances learning speed against physical risk. Rollouts progress from simulation and hardware-in-the-loop through shadow mode, randomized canaries, expanding rings, and full-fleet release with a retained holdback, with automated guardrails and rollback at each step. A/B experiments on robots require careful choices that web-scale experimentation can ignore: the correct unit of randomization to avoid interference and carry-over, stratification for fleet heterogeneity, cluster-aware statistics and design effects that reflect correlated episodes, variance reduction to compensate for small sample rates, sequential methods that permit continuous safety monitoring without inflating error rates, and explicit non-inferiority guardrails on safety and system metrics. Off-policy evaluation and simulation help screen candidates and plan experiments but do not replace live evidence. Underlying everything are independent safety functions, safe policy switching, versioned and auditable experiment configuration, and a feedback loop that converts every observed failure into a regression scenario, so that each release is both safer and better understood than the last.

---

**Related Topics**

- Off-policy evaluation and counterfactual estimation for robot policies (importance sampling, doubly robust estimators, fitted Q-evaluation)
- Sequential testing and always-valid inference (SPRT, alpha-spending, confidence sequences)
- Variance reduction for field experiments (CUPED, regression adjustment, paired and interleaved designs)
- Cluster-randomized trials, interference, and switchback experiments in physical systems
- Safe exploration, runtime assurance, and constrained bandits for real-world learning
- Shadow-mode evaluation and disagreement-based data selection
- Canary analysis, progressive delivery, and automated rollback for robot fleets
- Non-inferiority and equivalence testing for safety-relevant metrics
- Difference-in-differences and synthetic control methods for site-level policy changes
- Failure mining and regression-suite construction from experiment findings
- Safety cases and change management for updatable learned components
- Experiment registries, release ledgers, and audit trails for regulated robotics deployments