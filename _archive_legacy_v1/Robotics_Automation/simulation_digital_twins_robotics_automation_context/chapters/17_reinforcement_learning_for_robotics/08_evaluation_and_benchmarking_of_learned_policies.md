## Evaluation and Benchmarking of Learned Policies


### Purpose and Scope of Evaluation

Evaluation of learned robotic policies serves a fundamentally different purpose than the training-time reward signal: reward is an optimization proxy, while evaluation seeks to characterize actual deployment-relevant behavior — task success, robustness, safety, and generalization — using metrics that are often independent of, or only loosely correlated with, the reward function used during training. A policy that maximizes training reward is not guaranteed to be safe, robust, or generalizable, which is why rigorous evaluation is treated as a distinct methodological discipline from training itself.

**Key Points**

- Reward hacking (a policy exploiting reward function loopholes to achieve high return without accomplishing the intended task) is a well-documented failure mode across RL domains, making independent, often reward-agnostic evaluation metrics essential.
- Evaluation must be stratified across at least three axes: **in-distribution performance**, **out-of-distribution generalization**, and **sim-to-real transfer fidelity** (for simulation-trained policies), since a policy can score well on one axis while failing badly on another.

---

### Simulation-Based Evaluation

#### Standard Metrics

| Metric | Definition | Typical Domain |
| --- | --- | --- |
| Success rate | Fraction of episodes meeting task completion criteria | All manipulation/locomotion/navigation tasks |
| Episode return | Cumulative discounted reward per episode | General RL diagnostic |
| Sample efficiency | Environment steps/episodes to reach a performance threshold | Algorithm comparison |
| Tracking error | Deviation between commanded and achieved trajectory/velocity | Locomotion |
| Cost of Transport (CoT) | $P_{mech} / (mgv)$ — energy efficiency normalized by weight and speed | Locomotion |
| Time-to-completion | Wall-clock or step count to task success | Manipulation, navigation |
| Collision rate | Fraction of episodes with undesired contact/collision | Navigation, locomotion |

#### Statistical Rigor in RL Evaluation

RL training is highly sensitive to random seed, and single-run results are widely recognized as unreliable indicators of true algorithm or policy quality. Standard practice (following Henderson et al.'s "Deep Reinforcement Learning that Matters" and subsequent reproducibility literature) requires:

- **Multiple random seeds** (commonly 5–10+) per configuration, with results reported as mean ± confidence interval, not single best-run numbers.
- **Interquartile mean (IQM)** or median, rather than raw mean, when comparing across seeds/tasks, since RL return distributions are frequently heavy-tailed and outlier-sensitive — this practice is specifically recommended by the "rliable" evaluation framework (Agarwal et al., 2021) for benchmark-suite-level comparisons.
- **Stratified bootstrap confidence intervals** across both seeds and evaluation episodes to avoid conflating training variance with evaluation-episode variance.

$$\text{IQM} = \frac{1}{0.5N}\sum_{i: \, 0.25N \le i \le 0.75N} x_{(i)}$$

(mean of the middle 50% of sorted per-run scores, discarding the top and bottom quartiles)

**Key Points**

- A single training run's learning curve is not sufficient evidence of an algorithm's or reward function's quality; apparent improvements can be entirely attributable to seed variance rather than a genuine methodological gain. [Fact — this is a well-established finding in RL reproducibility literature, though the specific magnitude of seed variance is task-dependent.]
- Comparing algorithms on a small number of tasks with a small number of seeds is a common source of misleading conclusions in published RL research, motivating standardized multi-task, multi-seed benchmark suites over ad hoc single-task comparisons.

---

### Standardized Benchmark Suites

| Benchmark | Domain | Notes |
| --- | --- | --- |
| MuJoCo/Gymnasium continuous control | General locomotion (HalfCheetah, Ant, Humanoid) | Classic algorithm-comparison benchmark, not hardware-realistic |
| DeepMind Control Suite | General continuous control | Emphasizes consistent task/reward definitions across difficulty tiers |
| Isaac Lab benchmark tasks | GPU-parallel locomotion/manipulation | Standard for large-scale legged/manipulation RL comparison |
| robosuite / RLBench / ManiSkill | Manipulation | Standardized object sets, task definitions, success criteria |
| Meta-World | Multi-task manipulation | 50 distinct manipulation tasks for multi-task/meta-RL evaluation |
| CALVIN | Long-horizon language-conditioned manipulation | Evaluates instruction-following and long-horizon composition |
| Open X-Embodiment benchmark tasks | Cross-embodiment generalist policies | Evaluates transfer across robot morphologies |

**Key Points**

- Benchmark choice materially shapes which methodological weaknesses are exposed: classic MuJoCo continuous-control benchmarks primarily stress optimization/sample-efficiency, while manipulation suites like Meta-World and CALVIN specifically stress multi-task interference and language grounding.
- No single benchmark suite is considered fully sufficient for claims of general robotic competence; published generalist-policy papers typically report results across several benchmark families precisely because single-suite results are not considered strong evidence of broad capability. [Inference — reflects observed publication norms, not a formally codified requirement.]

---

### Sim-to-Real Transfer Evaluation

Simulation success rate is not a reliable predictor of real-world success rate; the **sim-to-real gap** must be evaluated explicitly.

#### Common Evaluation Protocol

1. Train and validate extensively in simulation across held-out domain-randomization ranges and terrain/object distributions (not used during training).
2. Deploy zero-shot to physical hardware.
3. Measure the **transfer gap**: $\Delta = \text{Success}_{sim} - \text{Success}_{real}$, tracked per task/terrain/object category rather than as a single aggregate number.
4. Characterize **failure mode categories** distinct from aggregate success rate (e.g., perception failure vs. control failure vs. unmodeled dynamics failure), since aggregate success rate alone does not indicate what to fix.

```mermaid
flowchart TD
    A[Train in Simulation<br/>Domain Randomization] --> B[Sim Validation<br/>Held-out Randomization Range]
    B --> C[Zero-shot Hardware Deployment]
    C --> D[Real-world Trials]
    D --> E[Aggregate Success Rate]
    D --> F[Failure Mode Categorization]
    E --> G[Transfer Gap Δ = Sim - Real]
    F --> H[Targeted Reward/DR Refinement]
    G --> H
    H --> A
```

**Key Points**

- A large transfer gap is diagnostic, not merely a negative result: perception-dominated gaps suggest visual domain randomization or rendering fidelity issues, while dynamics-dominated gaps suggest actuator or contact-model mismatch, and these point to different remediation strategies.
- Real-world evaluation trial counts are typically much smaller than simulation evaluation counts due to cost and time constraints, so real-world success rate estimates carry wider statistical uncertainty than their simulation counterparts — this should be explicitly reported (e.g., via confidence intervals over the trial count) rather than presented as a precise point estimate.

---

### Robustness and Stress Testing

Beyond nominal-condition success rate, robustness evaluation systematically perturbs conditions the policy may encounter at deployment:

- **Perturbation testing**: applying external forces/pushes (locomotion) or object pose noise (manipulation) at varying magnitudes and measuring the success-rate degradation curve, not just pass/fail at one perturbation level.
- **Out-of-distribution object/terrain testing**: evaluating on object shapes, textures, or terrain types explicitly excluded from the training distribution.
- **Adversarial evaluation**: using a learned adversary policy or search procedure to actively find failure-inducing initial conditions or disturbances, rather than relying on randomly sampled test conditions (which may undersample rare but critical failure modes).
- **Long-horizon stability**: evaluating over extended episode lengths or repeated task cycles to detect failure modes that only manifest after accumulated drift (e.g., slow state estimator divergence, gradual gait degradation).

$$\text{Robustness curve: success\_rate}(\phi) \text{ over perturbation magnitude } \phi$$

**Key Points**

- A robustness curve (success rate as a function of perturbation magnitude) conveys substantially more information than a single nominal-condition success rate, since two policies with identical nominal performance can have very different degradation profiles under stress.
- Adversarial or worst-case evaluation is particularly important for safety-critical deployment contexts, since random-sampling-based test sets can systematically undersample rare but high-consequence failure conditions.

---

### Ablation Studies

Rigorous evaluation of design choices (reward terms, observation components, domain randomization ranges, architecture choices) requires **ablation studies**: systematically removing or varying one component while holding all others fixed, then measuring the resulting change in the evaluation metrics above.

**Standard ablation targets in robotic RL:**

- Individual reward term contribution (remove one shaping term, measure success rate and qualitative behavior change).
- Domain randomization component contribution (train with one randomization axis disabled, measure sim-to-real transfer gap).
- Observation component contribution (remove privileged information, history length, or a sensor modality).
- Architecture component contribution (network depth/width, recurrent vs. feedforward, attention vs. MLP fusion).

**Key Points**

- Ablations should hold the *evaluation protocol* fixed across all variants (same seeds, same test distribution, same statistical reporting method) to isolate the causal effect of the ablated component — inconsistent evaluation protocol across ablation arms is a common source of misleading ablation conclusions.
- Given RL's seed sensitivity, ablation studies are subject to the same multi-seed statistical rigor requirements as headline results; a single-seed ablation comparison risks attributing seed variance to the ablated component. [Inference — a direct consequence of the general seed-variance finding, applied specifically to ablation methodology.]

---

### Human Evaluation and Qualitative Assessment

For tasks where success is not cleanly binary or automatically measurable (natural-looking gait, appropriate force application, socially acceptable navigation behavior), human evaluation supplements automated metrics:

- **Preference-based comparison**: human raters compare paired policy rollouts and indicate preference, used both as an evaluation signal and, increasingly, as a training signal (RLHF-style reward model fitting).
- **Likert-scale quality ratings**: naturalness, smoothness, perceived safety, rated by human observers on defined scales.
- **Expert failure analysis**: domain experts reviewing failure rollouts to categorize root causes beyond what automated metrics capture (e.g., distinguishing a grasp failure caused by perception error vs. control error vs. an inherently ambiguous grasp target).

**Key Points**

- Human evaluation is comparatively expensive and lower-throughput than automated metrics, so it is typically reserved for final validation, safety-critical assessment, or qualities (naturalness, social appropriateness) that lack a clean automated proxy.
- Human preference judgments themselves exhibit inter-rater variability and should be aggregated across multiple raters rather than treated as ground truth from a single evaluator. [Inference — standard methodological caution in human-evaluation literature, generalized to the robotics evaluation context.]

---

### Reporting Standards and Reproducibility

A methodologically sound evaluation report for a learned robotic policy typically includes:

1. **Task and success criteria definition** — precise, unambiguous specification of what constitutes success (not merely a qualitative description).
2. **Statistical methodology** — number of seeds, number of evaluation episodes/trials per seed, confidence interval method (bootstrap preferred over normal-approximation for small samples).
3. **Held-out evaluation conditions** — explicit description of what varies between training and evaluation distributions (objects, terrain, randomization ranges).
4. **Failure mode breakdown** — categorized failure analysis, not solely an aggregate success rate.
5. **Compute and data reporting** — training compute, wall-clock time, and dataset/environment-step counts, enabling fair sample-efficiency comparison across methods.

**Key Points**

- Aggregate success rate alone, without seed count, evaluation trial count, and held-out condition specification, is generally considered insufficient evidence for a strong capability claim in current RL research norms. [Inference — reflects increasingly emphasized reproducibility norms in the field rather than a single universally enforced standard.]

---

**Next Steps**

- Reproducibility methodology in deep RL: seed variance, statistical significance testing (Henderson et al., rliable framework)
- Adversarial and worst-case robustness evaluation techniques for safety-critical robot policies
- Sim-to-real gap quantification and system identification for targeted domain randomization refinement
- RLHF and preference-based reward modeling for qualitative behavior evaluation
- Benchmark suite design: Meta-World, CALVIN, Open X-Embodiment methodology comparison
- Failure mode taxonomy and root-cause analysis frameworks for deployed robot policies
- Long-horizon and continual evaluation protocols for lifelong-deployed robotic systems