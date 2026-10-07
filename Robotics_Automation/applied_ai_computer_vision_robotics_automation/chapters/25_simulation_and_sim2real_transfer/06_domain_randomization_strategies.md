## Domain Randomization Strategies


### Conceptual Overview

Domain randomization (DR) is a sim-to-real transfer technique that trains robot policies on simulations where visual and physical parameters are randomly varied at each episode or even each timestep. By exposing the policy to a wide range of textures, lighting conditions, object sizes, friction coefficients, and camera positions during training, the real world becomes just another variation within the training distribution rather than an out-of-distribution domain. Formally, domain randomization is the sim-to-real approach that varies simulator parameters according to a given distribution at training time, effectively inducing an additional source of stochasticity over the environment dynamics.

The motivating problem DR addresses is the reality gap: the discrepancy between the simulated environment and the real setup, which ultimately hinders policy transfer. Rather than attempting to make the simulator match reality exactly (an often intractable goal), DR instead makes the simulator span a wide enough distribution that the real world falls somewhere within it.

### Historical Origin

Domain randomization was introduced by Tobin et al. at OpenAI in 2017 for sim-to-real transfer of object detection networks. Their key experiment showed that a detector trained entirely on simulated images with randomized textures, lighting, and distractors achieved comparable performance to one trained on real images — without seeing a single real image during training, a result notable enough to be described as surprising and influential at the time.

The technique was subsequently extended beyond pure perception: Peng et al. (2018) extended domain randomization to physics parameters for locomotion, randomizing mass, friction, and motor strength during policy training, with the resulting policies transferring from MuJoCo simulation to a real quadruped robot — establishing DR as a general-purpose sim-to-real technique applicable beyond perception alone.

The most ambitious early application was OpenAI's Dactyl project (2018-2019), which trained a policy in simulation to manipulate a Rubik's cube with a dexterous Shadow Hand, randomizing over 200 parameters spanning both visual and physical domains simultaneously.

### The Two Major Categories: Visual and Dynamics Randomization

According to the components of the simulator randomized, domain randomization methods are commonly divided into two kinds: visual randomization and dynamics randomization.

- **Visual randomization**: In robotic vision tasks including object localization, object detection, pose estimation, and semantic segmentation, training data from a simulator always differs in texture, lighting, and camera position from realistic environments. Visual domain randomization aims to provide enough simulated variability of the visual parameters at training time such that at test time the model is able to generalize to real-world data.
- **Dynamics randomization**: In addition to randomizing visual input, dynamics randomization — randomizing physical parameters such as robot mass and floor friction coefficient — can also help acquire a robust policy, particularly where the controlling policy itself (not just perception) is the object of transfer.

### Formal Structure of Dynamics Randomization

Dynamics randomization requires a prescribed set of N-dimensional simulation parameters $\xi \in \Xi \subset \mathbb{R}^N$ to randomize, along with a corresponding sampling interval. The i-th element of $\xi$ is typically sampled from a uniform distribution $\text{Uni}(L, U)$ on the closed interval $[L, U]$. Using a set of such sampled parameters, robot learning can be realized across a diversity of simulation environment instances, with the intent that this randomization bridges the reality gap between simulation and the real world.

A key practical difficulty is immediately acknowledged in the literature: to implement dynamics randomization, the interval $[L, U]$ must be carefully determined, as an inappropriate interval is likely to result in failure to learn, a policy with considerable variance, or an overly conservative policy that sacrifices performance for excessive robustness.

### Common Randomized Parameters by Category

| Category | Typical Randomized Parameters |
| --- | --- |
| Visual | Textures, lighting conditions/intensity, camera position/viewpoint, distractor objects, background clutter, object colors |
| Dynamics | Mass, friction coefficients (floor and object), motor strength/torque limits, joint damping, actuator delay/latency, sensor noise |
| Contact-specific | Restitution coefficients, contact stiffness/compliance parameters |
| Scene composition | Object positions, number of distractors, occlusion patterns |

### The Central Tension: Randomization Magnitude vs. Learnability

A recurring and heavily documented finding across the literature is that naively applying wide randomization ranges from the start of training tends to harm rather than help learning.

Domain randomization can harm convergence during RL training. This finding is echoed across multiple independent lines of work: a large randomized magnitude will trigger divergence in the RL process, and it is generally difficult to determine the appropriate level of randomization without risking either failure to learn or excessive policy conservatism.

This tension is precisely what motivates curriculum-based approaches to domain randomization, which are now the dominant strategy in the literature rather than fixed-range randomization applied uniformly from the first training episode.

### Curriculum-Based Domain Randomization

The core idea of curriculum-based DR is to start training with narrow (or zero) randomization ranges and progressively widen them as the policy demonstrates competence, rather than exposing the policy to the full randomization range from episode one.

One documented implementation expands randomization ranges exponentially with increasing episodes according to:

$$R_c = R_d \cdot \lambda^{T_e} + R_r \cdot \left(1 - \lambda^{T_e}\right)$$

where $R_c$ and $R_d$ denote the current (randomized) and default domain parameters respectively, $R_r$ represents the predefined final random range, $\lambda$ is a decay coefficient, and $T_e$ is the number of running episodes — this interpolates smoothly from the default (non-randomized) parameter value toward the full target randomization range as training progresses.

A related but distinct implementation ties curriculum progression to measured policy performance rather than a fixed episode-count schedule: domain randomization ranges are increased from zero (or their mean if not zero-centered) to final target values over the course of training, using a curriculum coefficient from 0 to 1 multiplied against both the domain randomization ranges and reward penalty coefficients. Critically, this coefficient is increased by a small fixed step if the policy completed the episode without falling and tracking error stayed below a defined threshold, and reduced by that same step otherwise — meaning curriculum progression is directly gated on demonstrated competence rather than proceeding on a fixed timetable regardless of how training is actually going.

This curriculum approach allows the policy to learn basic behavior first in the simplest possible environment before adapting to wider variations, rather than requiring the policy to simultaneously learn the core task and cope with maximal environmental variability from the outset.

### Curriculum Progression Diagram

```mermaid
flowchart TB
    A[Start: randomization range at 0 or narrow default] --> B[Train policy for episode/batch]
    B --> C{Evaluate performance: task success, tracking error, stability}
    C -->|Meets threshold| D[Increase curriculum coefficient - widen randomization range]
    C -->|Below threshold| E[Decrease curriculum coefficient - narrow randomization range]
    D --> F{Coefficient reached target max?}
    E --> F
    F -->|No| B
    F -->|Yes| G[Full target randomization range reached]
    G --> H[Continue training at full randomization for robustness]
    H --> I[Sim-to-real deployment]
```

### Comparative Training Strategies

Beyond curriculum-based approaches, the literature identifies several distinct strategies for structuring how randomization is introduced during training, each with different assumptions about starting point and progression:

| Strategy | Description |
| --- | --- |
| **Ideal simulation** | The simulation environment includes no randomization parameter relevant for Sim2Real transfer — a baseline representing no DR at all. |
| **Fine-tuning** | Uses a model pre-trained on an ideal simulation as the starting point; the model is further trained sequentially for each randomization parameter of interest, one at a time. |
| **Curriculum learning** | Uses a model pre-trained on an ideal simulation as the starting point; the model is further trained sequentially with an increasing number of randomized parameters (rather than one at a time on a single parameter, as in fine-tuning). |
| **ideal2randomized** | Uses a model pre-trained on an ideal simulation as the starting point, but then trains with all randomized parameters at once rather than sequentially. |
| **Randomized simulation (from scratch)** | A model is trained from scratch, with all randomization parameters applied at once from the beginning — no ideal-simulation pretraining phase. |

### Adaptive and Automatic Curriculum Methods

Beyond hand-designed curricula, more recent research directions attempt to learn the randomization schedule itself rather than hand-specifying it:

Adaptive variants update the randomization distribution from real rollouts or informative samples, addressing the practical challenge that hand-tuned randomization ranges may not actually correspond to the parameters that matter most for real-world transfer. However, it is not universally true that wider is better: wider dynamics randomization is not always beneficial for quadruped locomotion, indicating that automatic or adaptive methods for determining appropriate randomization breadth are an active area of continued research rather than a solved problem.

One documented self-play-based approach jointly learns a goal and environment curriculum, generating a coupled goal-task curriculum where agents learn through progressively more difficult tasks and environment variations simultaneously — by encouraging the agent to attempt tasks just outside its current capability, this approach builds a domain randomization curriculum enabling improved results on sim2real transfer tasks, with a coupled evolution of environment difficulty together with goal difficulty in each environment showing practical benefit over independently scheduling the two.

**[Inference]** The recurring finding that wider randomization is not universally beneficial, combined with active research into adaptive/learned curricula, suggests the field has moved past treating "how much to randomize" as a simple hyperparameter to sweep, toward treating it as a dynamic quantity that should itself be responsive to training signal — this is a meaningfully different framing than the original Tobin et al. fixed-range formulation.

### Multimodal and Sensor-Specific Considerations

Domain randomization considerations can differ meaningfully depending on the sensing modality and camera configuration a policy relies on. For a visuomotor controller operating in a first-person, camera-in-hand configuration, there is significantly less background clutter than in a fixed external-camera setup, which can justify using a generally smaller degree of domain randomization than would be needed for a policy relying on a more cluttered, variable external view — indicating that randomization breadth should be tailored to the specific sensing configuration rather than applied uniformly regardless of camera placement.

### Practical Design Guidance

1. Default to a curriculum-based schedule (narrow-to-wide randomization) rather than applying full target randomization ranges from the start of training, given the well-documented risk of training divergence or failure to learn under large randomization from the outset.
2. Tie curriculum progression to measured policy performance (task success rate, tracking error) rather than a purely fixed episode-count schedule where feasible, since performance-gated curricula can adapt to whichever pace of learning actually occurs.
3. Separate visual and dynamics randomization conceptually when designing a strategy, since they address different aspects of the reality gap (perception generalization vs. physical/control robustness) and may need different schedules or magnitudes.
4. Calibrate randomization breadth to the specific sensing/task configuration (e.g., less background randomization needed for camera-in-hand setups with limited background clutter) rather than applying a one-size-fits-all randomization range across different robot/task configurations.
5. Be aware that wider randomization ranges are not guaranteed to improve real-world transfer and can in some cases degrade it (as documented for quadruped locomotion); validate empirically on the target task rather than assuming "more randomization is strictly safer."
6. Consider adaptive/automatic curriculum methods (updating the randomization distribution from collected data or self-play-style co-evolution of task and environment difficulty) for tasks where hand-designed schedules prove brittle or where the relevant randomization parameters are not well understood in advance.

**Related Topics / Next Steps:**

- Evaluating generalist robot policies (validating whether DR-trained policies actually transfer)
- Physics engine fundamentals and contact solvers (what dynamics parameters are available to randomize)
- Genesis and GPU parallel simulation / MuJoCo and MJX (platforms enabling large-scale randomized rollout collection)
- System identification approaches as a complementary/alternative sim-to-real strategy
- Adaptive domain randomization and learned randomization distributions
- Curriculum learning theory beyond domain randomization specifically
- Real-world fine-tuning after simulation-only pretraining