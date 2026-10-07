## Domain Randomization Strategies for Physics and Appearance


### Core Principle

Domain randomization (DR) trains a policy across a distribution of simulated conditions wide enough that the true real-world configuration falls approximately within that distribution, rather than optimizing against a single nominal simulation model. The underlying premise is that a policy robust to a sufficiently diverse *range* of simulated physics and appearance will, as a consequence, also be robust to the specific (unknown) real-world instance — treating the reality gap as one more source of variation to be covered by randomization rather than precisely modeled and matched.

$$\phi \sim p(\phi), \quad \theta^* = \arg\max_\theta \, \mathbb{E}_{\phi \sim p(\phi)}\left[\mathbb{E}_{\tau \sim \pi_\theta, \phi}\left[\sum_t \gamma^t r_t\right]\right]$$

where $\phi$ denotes a vector of randomized simulation parameters (physical, visual, or sensor) and $p(\phi)$ is the sampling distribution over those parameters, typically uniform over a specified range per parameter.

**Key Points**

- DR is best understood as a robustness-inducing training strategy, not a gap-elimination strategy: it does not make the simulator more accurate, but instead makes the policy less sensitive to the specific inaccuracies present, by exposing it to variation that (ideally) brackets the true real-world parameters.
- This framing directly follows from the reality gap taxonomy of dynamics, visual, and sensor mismatch: physics randomization targets dynamics mismatch, appearance randomization targets visual mismatch, and each requires distinct parameter sets and design considerations, covered separately below.

---

### Physics (Dynamics) Randomization

Physics randomization varies simulated physical parameters governing the robot's dynamics and its interaction with the environment, directly targeting the dynamics-mismatch sources described in the reality-gap taxonomy.

**Commonly randomized physics parameters:**

| Category | Parameters | Typical Randomization |
| --- | --- | --- |
| Mass properties | Link mass, center of mass offset, inertia tensor | Uniform scaling factor around CAD/measured nominal (e.g., ±10–20%) |
| Friction | Ground/contact friction coefficient, joint friction | Uniform range spanning plausible surface/joint conditions |
| Actuation | Motor strength scale, PD gain (Kp, Kd) jitter, torque/velocity limits | Per-episode or per-joint multiplicative scaling |
| Damping | Joint damping coefficients | Uniform range around nominal |
| Restitution | Contact bounciness/elasticity | Uniform range, often narrow (most robotic contacts are low-restitution) |
| Latency | Action-observation delay, control loop timing jitter | Discrete or continuous delay distribution matching expected real control loop variance |
| External disturbance | Random pushes/forces applied mid-episode | Impulse magnitude and timing distribution |
| Payload | Unknown attached mass (e.g., carried object) | Uniform range over expected payload mass |

$$\phi_{mass} = \phi_{mass}^{nominal} \cdot \mathcal{U}(1-\delta, 1+\delta)$$

**Key Points**

- Actuator-related randomization (motor strength, PD gain jitter, latency) is frequently reported as having outsized importance relative to other physics parameters, since actuator mismatch directly corrupts the action-to-outcome mapping the policy relies on — this is consistent with actuator dynamics being highlighted as a particularly consequential dynamics-gap source. [Inference — reflects commonly reported ablation findings in legged locomotion and manipulation sim-to-real literature, though relative parameter importance is task-dependent.]
- Randomization ranges that are too narrow fail to bracket true real-world parameter values (leaving residual dynamics gap), while ranges that are too wide can make the training task excessively difficult or even infeasible for the policy to solve robustly across the full range — this is why randomization range selection is itself treated as a tunable design choice rather than "wider is always better."

---

### Appearance (Visual) Randomization

Appearance randomization varies simulated rendering parameters, targeting the visual-mismatch sources in the reality-gap taxonomy, and is essential for any policy consuming RGB/RGB-D visual observations.

**Commonly randomized appearance parameters:**

| Category | Parameters | Typical Randomization |
| --- | --- | --- |
| Texture | Object and background surface textures | Random texture swap from a large texture library, including non-realistic/adversarial textures |
| Lighting | Light position, intensity, color temperature, number of light sources | Uniform range over plausible (and often implausible, for robustness) lighting configurations |
| Camera | Camera position/orientation jitter, field of view, exposure | Small random perturbation around nominal mounting pose |
| Color | Object and background color/hue randomization | Uniform range or random selection from a discrete palette |
| Distractors | Random additional objects placed in the scene | Randomized count, position, and identity of non-task-relevant clutter objects |
| Background | Scene background swap or random background image compositing | Random selection from a diverse background image set |

**Key Points**

- A counterintuitive but well-established finding in visual DR is that **non-photorealistic, even deliberately unrealistic** texture/lighting randomization (as originally demonstrated in early DR work such as OpenAI's Dactyl and Tobin et al.'s original domain randomization paper) can be highly effective, because the goal is not to make simulation look realistic but to make the *real* appearance fall somewhere within an intentionally very wide randomized distribution — this is a specific and important design insight distinguishing DR from photorealism-focused approaches. [Fact — this finding is well-documented in foundational domain randomization literature.]
- Distractor object randomization specifically targets the "unbounded real-world clutter" visual-mismatch source, training the policy to remain robust to scene elements irrelevant to the task rather than assuming a clean, uncluttered simulated scene reflects real deployment conditions.

---

### Sensor Randomization

Distinct from both physics and appearance randomization, sensor randomization directly perturbs the simulated sensor *signal* to account for real sensor noise characteristics not otherwise captured by rendering or dynamics randomization.

**Commonly randomized sensor parameters:**

- **IMU noise**: additive Gaussian noise and slowly varying bias drift on angular velocity/linear acceleration readings.
- **Joint encoder noise**: quantization and small additive noise on joint position/velocity readings.
- **Depth sensor noise**: range-dependent noise models, missing-data dropout at reflective/transparent surfaces, matching known real depth-sensor failure characteristics.
- **Observation delay/dropout**: randomized latency or occasional dropped observation frames, matching real sensing/communication pipeline variability.

**Key Points**

- Sensor randomization is frequently underemphasized relative to physics and appearance randomization in practitioner discussion, despite sensor mismatch being a distinct and independently important reality-gap source — this gap in emphasis is worth explicitly correcting for when designing a comprehensive randomization strategy, rather than assuming physics and visual randomization alone are sufficient.

---

### Randomization Scheduling Strategies

Rather than fixing randomization ranges for the entire training run, several scheduling strategies adapt the randomization distribution over the course of training:

**1. Fixed-range randomization**: ranges are manually specified upfront based on domain knowledge or system identification, and held constant throughout training — simplest to implement but requires accurate upfront range specification.

**2. Curriculum-based randomization (narrow-to-wide)**: training begins with narrow randomization ranges (easier learning problem) and progressively widens them as the policy demonstrates competence, easing the optimization difficulty of learning under wide randomization from the start.

**3. Automatic Domain Randomization (ADR)**: introduced in OpenAI's Dactyl/Rubik's Cube work, ADR maintains a per-parameter randomization range that automatically expands when the policy exceeds a performance threshold under the current range, and contracts (or pauses expansion) when performance drops — directly analogous to terrain curricula in locomotion RL, but applied per-randomization-parameter rather than per-terrain-difficulty-tier.

$$\text{If success\_rate}(\phi_{range}) > \tau_{high}: \ \text{expand } \phi_{range}$$



$$\text{If success\_rate}(\phi_{range}) < \tau_{low}: \ \text{contract } \phi_{range}$$

```mermaid
flowchart TD
    A[Initial Narrow Randomization Range] --> B[Train Policy at Current Range]
    B --> C{Evaluate Success Rate<br/>at Current Range Boundary}
    C -->|Above Threshold| D[Expand Randomization Range]
    C -->|Below Threshold| E[Contract or Hold Range]
    D --> B
    E --> B
    B --> F{Range Sufficiently Wide<br/>for Deployment Target?}
    F -->|No| B
    F -->|Yes| G[Deploy / Evaluate on Hardware]
```

**Key Points**

- ADR's core advantage over fixed-range or manually-scheduled curricula is that it removes the need to manually guess an appropriate randomization schedule, instead letting policy performance itself drive range expansion — this is particularly valuable when the appropriate final randomization range is not known in advance, which is the common case for genuinely novel deployment scenarios.
- ADR requires per-parameter tracking and independent expansion/contraction logic, adding implementation complexity relative to fixed-range randomization, and the choice of performance thresholds ($\tau_{high}$, $\tau_{low}$) is itself a tunable hyperparameter affecting how aggressively ranges expand.

---

### Parameter Selection: Which Parameters to Randomize

Not all potentially-randomizable parameters contribute equally to closed-loop policy robustness, and indiscriminately randomizing every conceivable parameter can needlessly increase training difficulty without proportional transfer benefit.

**Practical selection approach:**

1. **Prioritize by gap-source diagnosis**: using the dynamics/visual/sensor gap diagnostic framework, prioritize randomization along the axis identified as the dominant reality-gap contributor for the specific task, rather than uniformly randomizing across all categories by default.
2. **Ablation-driven refinement**: systematically ablate individual randomization parameters (train with one parameter's randomization disabled, holding all others fixed) and measure the resulting change in real-world transfer performance, following the same rigorous ablation methodology as other design-choice studies.
3. **System-identification-informed range centering**: where real-world measurement is feasible, center and narrow randomization ranges around empirically estimated true parameter values rather than guessing plausible ranges from first principles.

**Key Points**

- Ablation studies isolating individual randomization parameters' contribution to real-world transfer are the most rigorous way to determine which parameters genuinely matter for a given task, since intuition about "important" parameters does not always match empirically observed contribution to transfer success. [Inference — general methodological principle extended from the broader ablation-study rigor established for other RL/IL design choices.]

---

### Trade-offs and Failure Modes

| Failure Mode | Cause | Mitigation |
| --- | --- | --- |
| Overly conservative policy | Randomization range too wide, policy learns an overly cautious "worst-case" strategy | Narrow ranges via system identification; curriculum/ADR scheduling |
| Failure to learn at all | Randomization range too wide from the start of training | Curriculum-based narrow-to-wide scheduling |
| Residual transfer gap despite randomization | Randomized range does not actually bracket true real-world parameter value | Expand or re-center range using real-world measurement/system identification |
| Increased training compute/sample requirements | Wider randomization generally requires more training samples to achieve robust performance across the full range | Massively parallel simulation (GPU-based) to offset increased sample requirements |

**Key Points**

- The relationship between randomization breadth and training difficulty is a genuine trade-off requiring empirical tuning per task, not a parameter that can be set once and assumed correct across different robots, tasks, or simulators — this is precisely why curriculum-based and ADR-style adaptive scheduling approaches have become preferred over static, manually-specified fixed ranges in much recent published work. [Inference — reflects an observed trend toward adaptive scheduling in published sim-to-real RL research, not a claim that fixed-range randomization is obsolete.]

---

**Next Steps**

- Automatic Domain Randomization (ADR) implementation details and per-parameter range tracking
- System identification techniques for narrowing and centering randomization ranges using real-world data
- Reality gap taxonomy (dynamics, visual, sensor mismatch) as the diagnostic foundation for randomization parameter selection
- Teacher-student privileged learning combined with domain randomization for locomotion and manipulation
- Massively parallel GPU simulation (Isaac Lab, MuJoCo MJX) for offsetting the sample-efficiency cost of wide randomization
- Ablation study methodology for isolating individual randomization parameter contributions
- GAN-based and diffusion-based visual domain adaptation as a complement to appearance randomization