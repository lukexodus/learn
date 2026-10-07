## Evaluating Generalist Robot Policies


### The Core Problem

Evaluating a generalist robot policy — one intended to work across many tasks, scenes, and embodiments — is fundamentally harder than evaluating a narrow, single-task controller. The field's central tension is between reproducibility/scalability and fidelity to real-world performance.

The field of robotics has made significant advances towards generalist robot manipulation policies. However, real-world evaluation of such policies is not scalable and faces reproducibility challenges, issues that are likely to worsen as policies broaden the spectrum of tasks they can perform.

This creates a three-way trade-off among the available evaluation strategies: real-world rollouts (high fidelity, low scalability/reproducibility), classical simulation (high reproducibility, uncertain fidelity), and emerging real-to-sim or world-model-based methods (attempting to capture both).

### Why Real-World Evaluation Is Difficult to Scale

Real-robot evaluation is the gold standard, but it is costly, slow to yield feedback, and hard to reproduce. Specific sources of irreproducibility include variation in lighting conditions, the need to maintain large centralized fleets of evaluation robots, and manufacturing differences between nominally identical robots. Comprehensive, unbiased, and comparable evaluation of modern generalist policies is uniquely challenging: existing approaches for robot benchmarking typically rely on heavy standardization — either specifying fixed evaluation tasks and environments, or hosting centralized "robot challenges" — and do not readily scale to evaluating generalist policies across a broad range of tasks and environments.

### Evaluation Paradigm 1 — Simulation-Based Proxies (SIMPLER)

The SIMPLER benchmark was an early and influential attempt to formalize simulation as a scalable stand-in for real-world evaluation.

We demonstrate that simulation-based evaluation can be a scalable, reproducible, and reliable proxy for real-world evaluation. We identify control and visual disparities between real and simulated environments as key challenges for reliable simulated evaluation and propose approaches for mitigating these gaps without needing to painstakingly craft full-fidelity digital twins. These techniques were used to create SIMPLER, a collection of simulated environments for policy evaluation on common real robot manipulation setups, validated through over 1,500 paired sim-and-real evaluations of manipulation policies across two embodiments and eight task families.

**Known limitation — coverage bias**: Later work found that SIMPLER's narrow environment set can overstate policy quality relative to broader benchmarks built from the same underlying data. A comparison found that all VLAs achieved substantially higher scores on SIMPLER than on BridgeSim, a 70-environment benchmark derived from the same Bridge V2 dataset. This discrepancy suggests that evaluation on SIMPLER may overestimate policy performance due to the very limited number of test environments and biased selection of scenarios, whereas BridgeSim's broader coverage and increased diversity make it a more rigorous and reliable benchmark for evaluating current and future generalist robot policies.

### Evaluation Paradigm 2 — Distributed / Crowd-Sourced Real-World Evaluation (RoboArena)

RoboArena addresses the scalability problem not by simulating, but by distributing real-world evaluation across many independent sites and using pairwise comparison rather than absolute scoring.

Instead of standardizing evaluations around fixed tasks, environments, or locations, RoboArena proposes to crowd-source evaluations across a distributed network of evaluators. Evaluators can freely choose the tasks and environments they evaluate on, enabling easy scaling of diversity, but they are required to perform double-blind evaluations over pairs of policies. By aggregating preference feedback from pairwise comparisons across diverse tasks and environments, a ranking of policies can be derived.

The approach was instantiated across a network of evaluators at seven academic institutions using the DROID robot platform. Through more than 600 pairwise real-robot evaluation episodes across seven generalist policies, the crowd-sourced approach was shown to more accurately rank the performance of existing generalist policies than conventional, centralized evaluation approaches, while being more scalable, resilient, and trustworthy. A larger deployment provided the most comprehensive evaluation of generalist robot policies to date at 4,284 evaluation episodes across numerous tasks and scenes, and highlighted the limitations of current policies.

**[Inference]** The choice of pairwise, double-blind comparison over absolute per-task success-rate scoring appears designed specifically to neutralize the site-to-site reproducibility noise (lighting, hardware manufacturing variance) that undermines absolute-score comparability across different labs' fixed benchmarks.

### Evaluation Paradigm 3 — Real-to-Sim Translation

A newer generation of benchmarks tries to close the sim-to-real fidelity gap directly by reconstructing real scenes into simulation, rather than hand-authoring simulated environments.

RobotArena∞ frames itself as addressing the same coverage-bias problem identified in SIMPLER, via real-to-sim translation for scalable benchmarking. Similarly, PolaRiS is described as offering scalable real-to-sim evaluations for generalist robot policies, motivated explicitly by the fact that the visual and physical domain gap between existing simulation benchmarks and the real world has made them an unreliable signal for policy improvement. PolaRiS further notes that SIMPLER first showed simulation can be used for evaluation of real-robot manipulation policies, but fails to deliver strong real-world performance correlation for recent generalist policies, and that the "green-screening" compositing approach used by SIMPLER and follow-up works introduces its own artifacts.

The key metric this line of work optimizes for is **sim-to-real score correlation**: a simulation score is only useful if it predicts real-robot performance, so the object of interest is the linear correlation between the scores of the same model evaluated in simulation and on a real robot — ideally approaching a strong positive correlation.

### Evaluation Paradigm 4 — World-Model / Video-Generation-Based Evaluation

The newest evaluation strategy replaces explicit physics simulation with learned, action-conditioned video generation models that predict what would happen if a policy took a given action.

Advances in world models have enabled the use of action-conditioned video models as an alternative tool for robot policy evaluation. Like classical simulation, video-model evaluations can be run at scale. However, current experiments demonstrate that today's open video models struggle to reliably model physical interactions, and thus struggle to accurately estimate policy performance — indicating this remains an unresolved approach rather than a drop-in replacement for simulation or real evaluation.

**[Unverified]** Whether video-generation-based evaluation will close this physical-fidelity gap in the near term, or whether it faces a more fundamental limitation from the underlying generative model's inability to represent contact dynamics, is not yet settled in the literature surveyed here.

### Comparative Summary of Evaluation Approaches

| Approach | Reproducibility | Scalability | Real-World Fidelity | Representative System |
| --- | --- | --- | --- | --- |
| Centralized real-robot rollout | Low (site/hardware variance) | Low (fleet cost, human time) | Highest (ground truth) | Traditional lab benchmarks |
| Classical simulation | High | High | Uncertain — coverage/visual bias | SIMPLER |
| Distributed crowd-sourced real-world | Moderate–High (pairwise design) | High | High (real robots, real world) | RoboArena |
| Real-to-sim scene translation | High | High | Improving — explicitly measured via sim/real correlation | RobotArena∞, PolaRiS |
| World-model / video-generation evaluation | High | Highest (no physical robot needed) | Currently limited by physical-interaction modeling | Video-conditioned evaluation methods |

### Reference Evaluation Pipeline

```mermaid
flowchart TD
    A[Trained Generalist Policy] --> B{Evaluation Strategy}

    B -->|Fixed centralized benchmark| C[Single-site real robot rollout]
    B -->|Crowd-sourced| D[RoboArena: distributed sites + double-blind pairwise comparison]
    B -->|Classical sim| E[SIMPLER: hand-crafted simulated envs + visual/control gap mitigation]
    B -->|Real-to-sim| F[RobotArena-infinity / PolaRiS: reconstructed real scenes in sim]
    B -->|World model| G[Action-conditioned video generation as evaluation proxy]

    C --> H[Task Success Rate per Episode]
    D --> I[Aggregated Pairwise Preference Ranking]
    E --> J[Simulated Success Rate]
    F --> K[Simulated Success Rate + measured sim-real correlation]
    G --> L[Predicted Rollout Outcome]

    J --> M{Validate against real rollouts}
    K --> M
    L --> M
    M -->|High correlation| N[Trusted as scalable proxy]
    M -->|Low correlation| O[Flag benchmark as unreliable signal]
```

### Correlation Metric (Sim-to-Real Fidelity)

The quantity most evaluation-methodology papers in this space attempt to maximize is the Pearson correlation coefficient between paired simulated and real success rates across the same policy set:

$$\rho_{\text{sim,real}} = \frac{\sum_{i=1}^{n} (s_i - \bar{s})(r_i - \bar{r})}{\sqrt{\sum_{i=1}^{n} (s_i - \bar{s})^2} \sqrt{\sum_{i=1}^{n} (r_i - \bar{r})^2}}$$

where $s_i$ is the simulated success rate and $r_i$ the real-world success rate for policy $i$ across $n$ evaluated policies. A benchmark is considered a faithful proxy only insofar as $\rho_{\text{sim,real}}$ approaches 1.

### Best-Practice Recommendations Emerging from the Literature

Practitioners converge on several evaluation guidelines drawn from the works surveyed:

1. Treat robot learning evaluation as an empirical science: report variance across seeds/trials, not single-run success rates, since stochasticity in both policy execution and environment setup is substantial.
2. Prefer relative (pairwise) comparison over absolute success-rate comparison when evaluating across sites with heterogeneous hardware, since absolute scores are highly sensitive to uncontrolled site-level variance.
3. When using simulation as a proxy, explicitly report the sim-to-real correlation on a held-out validation set of policies rather than assuming fidelity from visual realism alone.
4. Favor benchmarks with broad environment/scene coverage over narrow curated environment sets, since narrow benchmarks have been empirically shown to inflate perceived policy performance relative to broader real-world-derived test suites.
5. For video-model-based evaluation, treat current results as exploratory; physical-interaction modeling is an acknowledged current weakness rather than a solved component.

**Related Topics / Next Steps:**

- SIMPLER benchmark design: visual/control gap mitigation without full digital twins
- RoboArena's double-blind pairwise evaluation protocol and ranking aggregation
- Real-to-sim scene reconstruction techniques (Gaussian splatting, neural rendering) for benchmarking
- Action-conditioned world models as policy evaluation environments
- Sim-to-real correlation as a benchmark validity metric
- Cross-embodiment evaluation standardization (DROID as shared evaluation hardware)
- Reproducibility best practices in empirical robot learning research
- Task and scene diversity as a confound in benchmark design