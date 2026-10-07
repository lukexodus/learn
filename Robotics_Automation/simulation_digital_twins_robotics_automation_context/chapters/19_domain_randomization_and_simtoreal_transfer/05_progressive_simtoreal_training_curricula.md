## Progressive Sim-to-Real Training Curricula


### Core Concept

Progressive sim-to-real training curricula structure policy training as a sequence of stages of increasing difficulty, dynamics fidelity, or randomization breadth, rather than training under a single fixed configuration from the outset. This curriculum-based approach directly addresses a practical optimization challenge shared across domain randomization, terrain complexity, and task difficulty: training under the full target difficulty/randomization range from initialization can produce a learning signal too sparse or unstable for the policy to make meaningful early progress, whereas a staged progression allows the policy to first establish basic competence under easier conditions before that competence is extended to harder ones.

$$\pi_0 \xrightarrow{\text{Stage 1 (easy)}} \pi_1 \xrightarrow{\text{Stage 2 (moderate)}} \pi_2 \xrightarrow{\text{Stage 3 (hard/target)}} \pi_{final}$$

**Key Points**

- This is a unifying training-methodology concept that appears across the previously covered topics under different names — terrain curricula in locomotion RL, Automatic Domain Randomization (ADR) in manipulation and dexterous RL, and narrow-to-wide randomization scheduling — and this entry consolidates the general principles and design patterns common across these instantiations.
- Progressive curricula are an optimization-facilitation technique, not a robustness-guarantee technique in themselves: the *final* stage's difficulty/randomization breadth determines the ultimate deployment robustness, while the curriculum's role is to make reliably reaching that final stage's competence more tractable via gradual exposure.

---

### Axes Along Which Curricula Progress

| Axis | Progression Pattern | Example Domain |

<br>

| Domain randomization breadth | Narrow parameter ranges → progressively widened ranges | General DR-based sim-to-real (locomotion, manipulation, dexterous hands) |

| Terrain/environment complexity | Flat ground → slopes → stairs → discrete/irregular obstacles | Legged locomotion |

| Task complexity | Single-step task → multi-step composed task | Manipulation, long-horizon planning |

| Disturbance magnitude | No perturbation → small pushes → large pushes/adversarial disturbance | Locomotion push-recovery, manipulation robustness |

| Object diversity | Small curated object set → large diverse object set | Manipulation, grasping |

| Simulation fidelity | Simplified/fast approximate physics → higher-fidelity, more expensive simulation | Simulation-scaling pipelines balancing training speed vs. fidelity |

| Perception difficulty | Ground-truth/privileged state → noisy sensor input → full realistic perception pipeline | Vision-based manipulation, teacher-student architectures |

**Key Points**

- Multiple curriculum axes are frequently combined within a single training pipeline (e.g., simultaneously progressing terrain complexity and domain randomization breadth in a locomotion policy), and the interaction between simultaneously-progressing axes is itself a design consideration, since progressing multiple axes too aggressively at once can reintroduce the same optimization difficulty a curriculum is meant to avoid.
- The perception-difficulty axis (privileged state → realistic perception) is the specific mechanism underlying teacher-student architectures: the "teacher" phase corresponds to training at the easiest point on this axis (full privileged access), with the "student" distillation phase representing progression toward the harder, deployment-realistic end of the axis.

---

### Curriculum Progression Mechanisms

**1. Fixed schedule (time/iteration-based)**

Difficulty or randomization breadth is increased according to a predetermined schedule (e.g., linearly over the first N training iterations, or at fixed iteration checkpoints), independent of the policy's actual performance.

$$\text{difficulty}(t) = \text{difficulty}_{min} + (\text{difficulty}_{max} - \text{difficulty}_{min}) \cdot \min(t / T_{ramp}, 1)$$

**2. Performance-adaptive progression**

Difficulty advances only when the policy demonstrates sufficient competence at the current level, and may regress if performance degrades — this is the mechanism underlying both terrain curricula (promotion/demotion based on traversal success) and Automatic Domain Randomization (range expansion/contraction based on success-rate thresholds).

$$\text{If success\_rate}(\text{level}_i) > \tau_{promote}: \text{advance to level}_{i+1}$$



$$\text{If success\_rate}(\text{level}_i) < \tau_{demote}: \text{regress to level}_{i-1}$$

**3. Per-instance/per-environment adaptive progression**

In massively parallel simulation settings, individual parallel environment instances can be independently assigned different curriculum levels based on that specific instance's (or that specific simulated agent's) recent performance, rather than applying a single global curriculum level uniformly across all parallel instances — this is the standard implementation pattern for terrain curricula in GPU-parallel locomotion training, where thousands of parallel robots may simultaneously occupy different terrain difficulty tiers.

```mermaid
flowchart TD
    A[Parallel Simulation Instances] --> B{Per-Instance<br/>Performance Tracking}
    B --> C[Instance at Level i<br/>Succeeds Consistently]
    B --> D[Instance at Level i<br/>Fails Consistently]
    C --> E[Promote to Level i+1]
    D --> F[Demote to Level i-1]
    E --> G[Continue Training<br/>at New Level]
    F --> G
    G --> B
```

**Key Points**

- Performance-adaptive progression is generally preferred over fixed-schedule progression in current practice because it automatically calibrates the pace of difficulty increase to the specific policy's actual learning progress, rather than requiring the schedule's timing to be manually tuned in advance and risking either premature advancement (before adequate competence) or wasted training time (advancing later than necessary). [Inference — reflects an observed preference in published curriculum-design work, particularly given ADR's demonstrated advantages over fixed-range randomization, generalized to curricula more broadly.]
- Per-instance adaptive progression, enabled specifically by massively parallel GPU simulation, allows a single training run to simultaneously provide appropriately-calibrated difficulty across a heterogeneous population of instances at different competence levels, rather than forcing the entire training run to progress in lockstep at a single global difficulty level.

---

### Regression and Catastrophic Forgetting Considerations

A curriculum that only ever advances difficulty risks a specific failure mode: if a policy encounters a difficulty spike or an unusually hard instance at an advanced level and its performance temporarily degrades, purely one-directional progression provides no mechanism to consolidate more basic competence before continuing forward.

**Mitigations:**

- **Bidirectional progression (promotion and demotion)**: as shown above, allowing curriculum level to regress when performance drops, not just advance when performance improves, provides a corrective mechanism against transient performance degradation.
- **Replay of earlier curriculum levels**: periodically including training experience from earlier, easier curriculum stages alongside current-stage training, mitigating a specific form of the general negative-transfer/catastrophic-forgetting concern that also arises in multi-task RL and sequential sim-to-real fine-tuning pipelines.
- **Curriculum level distribution maintenance**: rather than deterministically advancing based on a single success/failure threshold crossing, maintaining a *distribution* over curriculum levels currently being trained on (weighted toward the current frontier but retaining some mass on easier levels) smooths the progression and provides continuous exposure to a range of difficulties.

**Key Points**

- Bidirectional (promote/demote) progression is standard practice in mature curriculum implementations (e.g., ADR's explicit range contraction mechanism, terrain curricula's demotion logic) precisely because purely monotonic difficulty progression is vulnerable to getting "stuck" at a difficulty level the policy cannot yet handle, without a mechanism to fall back and consolidate.

---

### Curriculum Design for Multi-Stage Sim-to-Real Pipelines

Beyond within-simulation curricula (progressing terrain, randomization, or task difficulty), progressive curricula can also structure the broader sim-to-real pipeline itself as a sequence of distinct training environments of increasing realism:

```mermaid
flowchart LR
    A[Stage 1: Simplified Simulation<br/>Fast, Low-Fidelity Physics] --> B[Stage 2: High-Fidelity Simulation<br/>Detailed Contact/Actuator Models]
    B --> C[Stage 3: Domain-Randomized Simulation<br/>Wide Parameter Coverage]
    C --> D[Stage 4: Hardware-in-the-Loop<br/>Real Sensors, Simulated Dynamics]
    D --> E[Stage 5: Real-World Fine-Tuning<br/>Limited Real Demonstrations/Rollouts]
```

**Key Points**

- This pipeline-level curriculum framing generalizes the sequential sim-pretrain/real-fine-tune pattern (covered in combining simulation and human demonstration data) into a more granular multi-stage progression, potentially including intermediate stages such as hardware-in-the-loop testing (real sensors feeding a simulated dynamics model, or vice versa) that isolate specific reality-gap sources before full real-world deployment.
- Each transition between pipeline stages carries its own risk of a performance drop analogous to the sim-to-real transfer gap itself, meaning validation at each stage boundary (rather than only at final real-world deployment) is a valuable diagnostic practice, allowing failures to be attributed to the specific stage transition responsible rather than only discovered after full deployment.

---

### Evaluation of Curriculum Effectiveness

Assessing whether a given curriculum design genuinely improves outcomes (versus a non-curriculum baseline trained directly at target difficulty) requires the same rigorous ablation methodology applicable to other design-choice evaluations:

- **Final-performance comparison**: comparing the final trained policy's performance (at target difficulty/randomization breadth) between curriculum-trained and directly-trained-at-target-difficulty baselines, holding total training compute/samples comparable.
- **Sample efficiency comparison**: measuring whether the curriculum reaches a given performance threshold in fewer total environment interactions than direct training, which is often the primary claimed benefit of curriculum approaches.
- **Training stability/success-rate-of-convergence**: for genuinely difficult target configurations, direct training may fail to converge to a competent policy at all in some or many random seeds, while curriculum training may reliably converge — this qualitative reliability difference is itself an important comparison dimension distinct from final performance magnitude alone.

**Key Points**

- The strongest evidence for curriculum effectiveness is typically a demonstrated case where direct training at target difficulty fails to converge reliably (or fails entirely) across multiple seeds, while curriculum-based training converges consistently — this establishes the curriculum as enabling training that would otherwise not succeed, rather than merely providing a modest efficiency improvement over an already-successful direct-training baseline. [Inference — this represents the most compelling form of curriculum-effectiveness evidence, though weaker efficiency-only benefits are also commonly reported and are still meaningful.]
- As with other design-choice comparisons, curriculum-effectiveness evaluation is subject to seed-variance concerns and should be conducted with multiple random seeds and statistically rigorous reporting rather than single-run comparisons, consistent with general RL reproducibility standards.

---

**Next Steps**

- Automatic Domain Randomization (ADR) as a specific performance-adaptive curriculum instantiation for manipulation/dexterous RL
- Terrain curriculum design and per-instance adaptive progression for massively parallel legged locomotion training
- Teacher-student privileged learning as a perception-difficulty-axis curriculum
- System identification and its role in informing appropriate target-difficulty randomization ranges for curriculum endpoints
- Combining simulation and human demonstration data: pipeline-level curricula extending into real-world fine-tuning stages
- Reproducibility and multi-seed evaluation methodology applied to curriculum-effectiveness ablation studies
- Hardware-in-the-loop testing as an intermediate curriculum stage between simulation and full real-world deployment