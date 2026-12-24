## Evaluating generalist robot policies across platforms


### Overview

Generalist robot policies — VLA models and other foundation-model-based controllers trained on cross-embodiment data — are intended to work across multiple robot bodies, sensor configurations, and task distributions. Evaluating them is substantially harder than evaluating single-task, single-robot policies because performance must be measured along at least three orthogonal axes: task success, generalization breadth (novel objects, instructions, scenes), and embodiment transfer (does a skill learned on one robot carry over to another). No single benchmark captures all three, so cross-platform evaluation typically combines simulation benchmarks, real-to-sim proxies, and distributed real-world testbeds.

### Why Cross-Platform Evaluation Is Difficult

- **No shared ground truth across robots**: Different robots have different kinematics, grippers, and camera placements, so a "successful pick" on a Franka Panda arm is not trivially comparable to one on a WidowX arm or a mobile manipulator.
- **Real-world evaluation is expensive and slow**: Physical trials require robot time, human resets between episodes, and safety supervision, limiting sample sizes and reproducibility.
- **Simulation-only evaluation risks poor real-world correlation**: A policy that performs well in a simulator trained on synthetic assets may fail on real sensor noise, lighting, and contact dynamics.
- **Cross-dataset generalization is often weak**: Policies evaluated on environments generated from data distributions they were not pretrained on show substantially degraded performance, indicating that many reported benchmark numbers reflect in-distribution memorization rather than true generalization.
- **Human judgment of success is subjective**: For open-ended, language-conditioned tasks, defining a binary success/failure label can require nuanced human review rather than a simple programmatic check.

### Evaluation Paradigms

```mermaid
flowchart TD
    A[Generalist Policy] --> B[Simulation Benchmarks]
    A --> C[Real-to-Sim Benchmarks]
    A --> D[Real-World Distributed Evaluation]
    B --> B1["LIBERO (task suites,<br/>lifelong learning)"]
    B --> B2["RoboLab (visual, relational,<br/>procedural competencies)"]
    C --> C1["SIMPLER (Google Robot,<br/>WidowX digital twins)"]
    C --> C2["REALM / PolaRiS<br/>(real-to-sim validated)"]
    D --> D1["RoboArena (distributed<br/>pairwise A/B comparisons)"]
    D --> D2["RoboChallenge (large-scale<br/>real-robot evaluation)"]
```

#### 1. Simulation-Only Benchmarks

Standardized simulated task suites provide reproducible, low-cost evaluation. **LIBERO** is a benchmark for lifelong learning in decision-making consisting of multiple task suites, commonly used to examine whether a fine-tuning or adaptation method can maintain performance on harder, more challenging multi-stage manipulation suites as easier suites become saturated. Because these environments are self-contained (trained and tested within the same synthetic domain), a persistent limitation is that they cannot directly assess policies trained on real-world demonstrations or evaluate transfer to alternative simulation environments.

#### 2. Real-to-Sim Benchmarks

Real-to-sim benchmarks aim to bridge this gap by constructing simulated environments that closely mirror real robot cells, enabling evaluation of policies trained on real-world data without physical robot time.

- **SIMPLER**: Built on the SAPIEN simulator and the ManiSkill2 benchmark, SIMPLER provides simulated environments for the Google Robot and WidowX platforms and enables evaluation of policies trained on real-world data within simulation by minimizing visual and control domain gaps, achieving high correlation with real-world performance. It offers two evaluation settings: **Visual Matching (VM)**, which closely replicates real-world task appearance to prioritize fidelity, and **Variant Aggregation (VA)**, which introduces controlled variation in background, lighting, distractors, and table texture to test robustness.
- **REALM**: Provides a reproducible, high-fidelity simulation environment with real-to-sim aligned control, implementing multiple skills and controlled perturbations across thousands of objects. Real-to-sim validation is performed using metrics including the Pearson correlation coefficient between real and simulated task progression, a two-sided t-test p-value, and the **Mean Maximum Rank Violation (MMRV)** metric (originally proposed in SIMPLER), where a rank violation occurs when one policy outperforms another in simulation but not in the corresponding real-world trial.
- **PolaRiS**: A scalable real-to-sim evaluation framework targeting generalist robot policies, extending real-to-sim methodology toward broader benchmark coverage.

**Key caveat**: [Inference] Real-to-sim correlation validated on one family of policies does not necessarily transfer to newly released policy families or architectures, since a simulator's visual and dynamics fidelity may be tuned around the assumptions of the policies used during validation; practitioners should treat sim-based rankings as provisional until spot-checked against real hardware for genuinely novel model classes.

#### 3. Distributed Real-World Evaluation

- **RoboArena**: A distributed framework for large-scale, fair, and reliable real-world evaluation of VLA models, conducting pairwise comparisons across a network of robots deployed at multiple institutions, with results aggregated by a central server to produce global rankings; it is built on the DROID platform.
- **RoboChallenge**: A large-scale real-robot evaluation effort for embodied policies, providing standardized real-hardware trials across a broader pool of participating systems.

Distributed real-world evaluation addresses the reproducibility and scale limitations of single-lab real-robot testing, but [Inference] setups that change frequently across sites can themselves introduce evaluation variance, and such frameworks generally do not systematically isolate individual generalization factors (e.g., lighting vs. object novelty) the way controlled simulation perturbation studies can.

### Evaluation Taxonomy and Axes of Generalization

A useful way to structure cross-platform evaluation is along explicit generalization axes rather than a single aggregate success rate:

| Axis | What It Tests | Example Perturbation |
| --- | --- | --- |
| Visual generalization | Robustness to appearance changes | Novel backgrounds, lighting, distractor objects, table texture |
| Semantic generalization | Robustness to task/object novelty | Unseen object instances, novel language instructions |
| Behavioral/procedural generalization | Robustness to task structure changes | Multi-step task ordering, novel skill compositions |
| Embodiment generalization | Transfer across robot bodies | Interpolation (within a robot category), extrapolation (different link structure), composition (combined morphologies) |

This taxonomy mirrors work formalizing cross-embodiment generalization testing along **interpolation** (testing within a robot category sharing the same link structure), **extrapolation** (testing on a robot with a different link structure), and **composition** (testing on combinations of link structures) — providing a systematic way to distinguish "the policy works on a robot similar to training data" from "the policy generalizes to genuinely novel morphology."

### Standard Metrics

- **Task success rate**: Fraction of trials completing the task according to a predefined success criterion, typically averaged over multiple initial conditions.
- **Mean Maximum Rank Violation (MMRV)**: Measures whether relative policy rankings are preserved between simulation and real-world evaluation; lower is better.
- **Pearson correlation coefficient**: Quantifies linear agreement between simulated and real task-progression scores across matched trials.
- **VLM-guided automated scoring**: Vision-language models are prompted to estimate task-progress scores per frame or per episode, reducing dependence on manual human labeling for large-scale evaluation.
- **Pairwise human/crowd preference judgments**: Used in distributed and large-scale settings where absolute success labeling is ambiguous; raters compare two policy rollouts on the same task and indicate a preference.
- **Latency / control-frequency metrics**: Especially relevant for cross-platform comparison, since a policy's effective success rate depends on whether its inference speed matches the target robot's required control loop rate.

### Example: Computing Mean Maximum Rank Violation

$$\text{MMRV} = \frac{1}{|P|} \sum_{(i,j) \in P} \max\left(0, \; s^{\text{real}}_i - s^{\text{real}}_j\right) \cdot \mathbb{1}\left[s^{\text{sim}}_i < s^{\text{sim}}_j\right]$$

where $P$ is the set of policy pairs being compared, $s^{\text{real}}_i$ and $s^{\text{sim}}_i$ denote policy $i$'s real-world and simulated success scores, and the indicator term activates only when the simulated ranking contradicts the real-world ranking. [Unverified] The exact formulation may differ slightly across publications; consult the originating SIMPLER paper for the canonical definition before citing this metric in published work.

### Practical Cross-Platform Evaluation Workflow

```python
# Conceptual evaluation harness for a generalist policy across platforms
import numpy as np

def evaluate_policy(policy, platform_envs, n_trials=50):
    """
    platform_envs: dict mapping platform name -> environment/benchmark handle
                    (e.g., {"widowx_sim": simpler_env, "franka_libero": libero_env})
    """
    results = {}
    for platform_name, env in platform_envs.items():
        successes = []
        latencies = []
        for trial in range(n_trials):
            obs = env.reset(seed=trial)
            done = False
            while not done:
                start = time.time()
                action = policy.predict(obs)
                latencies.append(time.time() - start)
                obs, reward, done, info = env.step(action)
            successes.append(info["success"])
        results[platform_name] = {
            "success_rate": float(np.mean(successes)),
            "mean_latency_ms": float(np.mean(latencies) * 1000),
            "n_trials": n_trials,
        }
    return results

# Aggregate across platforms into a single generalization report
def summarize_cross_platform(results):
    overall = np.mean([r["success_rate"] for r in results.values()])
    variance = np.var([r["success_rate"] for r in results.values()])
    return {"mean_success_rate": overall, "cross_platform_variance": variance}
```

**Key Points**:

- Reporting per-platform success rate alone hides embodiment-transfer weaknesses; reporting cross-platform variance surfaces whether a policy generalizes evenly or has a narrow "home" platform.
- Latency measurement should be embedded directly in the evaluation loop, not benchmarked separately, since real deployment constraints (control frequency) interact with achievable success rate.
- Fixed random seeds per trial across compared policies are necessary for valid pairwise ranking comparisons (as used in MMRV-style analysis).

### Common Pitfalls in Cross-Platform Evaluation

- **Comparing policies evaluated on different task/seed sets**: Invalidates ranking comparisons; matched conditions are required.
- **Over-relying on simulation without real-to-sim validation for the specific policy family being tested**: A simulator validated against one architecture's attention/visual processing may not transfer its correlation guarantees to a structurally different newly released policy.
- **Small real-world sample sizes**: Physical trial counts in the tens (rather than hundreds) per task can produce noisy success-rate estimates with wide confidence intervals, especially for tasks with high variance in initial conditions.
- **Aggregating across dissimilar embodiments into one headline number**: Obscures whether gains come from genuine cross-embodiment learning or from a policy simply performing well on the platform most represented in the pretraining mixture.
- **Ignoring reset and evaluation infrastructure differences**: In real-world distributed evaluation, differences in how each site resets scenes or defines success criteria introduce confounds unless standardized rigorously.

### Related Topics

- Vision-Language-Action model fine-tuning for specific robot embodiments
- Open X-Embodiment and other cross-embodiment training datasets
- Sim-to-real and real-to-sim transfer techniques
- Domain randomization for simulation-based policy training
- Digital twin construction for robot evaluation environments
- Distributed and crowdsourced robot policy benchmarking infrastructure
- Taxonomies for generalist robot manipulation policy evaluation
- Latency and control-frequency profiling for on-robot deployment
- VLM-based automated success detection and scoring