## Learned Locomotion via Reinforcement Learning


### Overview

Learned locomotion via reinforcement learning (RL) is an approach to bipedal and legged robot control in which a control policy — typically a neural network mapping observed state to joint actuator commands — is trained through repeated trial-and-error interaction with an environment (almost always a physics simulator, at least initially) rather than derived from explicit dynamic models such as the Linear Inverted Pendulum Model or hand-designed Zero Moment Point trajectory generators. This paradigm has become a major complement to, and in some deployed systems a replacement for, classical model-based locomotion control, particularly for achieving robustness to disturbances and terrain variation that hand-designed controllers struggle to generalize across.

### Motivation Relative to Model-Based Control

**Key Points**

- Classical ZMP/capture-point-based controllers rely on simplified dynamic models (e.g., the LIPM) whose accuracy degrades under highly dynamic motion, compliant terrain, or significant unmodeled effects (joint friction, cable/tendon elasticity, foot slip).
- RL-based policies do not require an explicit closed-form dynamic model of the robot at deployment time — the policy implicitly encodes a mapping from state to action learned from accumulated experience, which can capture complex, hard-to-model dynamics (contact transitions, actuator nonlinearities) that a simplified analytical model omits.
- [Inference] This makes RL-based approaches particularly attractive for terrain and disturbance conditions that violate the assumptions underlying classical models — rough or deformable terrain, unexpected pushes, or actuator behavior not well captured by a rigid-body dynamics model — though this generalization capability is bounded by how well the training distribution (whether simulated or real) covers such conditions.

### The Reinforcement Learning Formulation

**Key Points**

- Locomotion is formulated as a Markov Decision Process (MDP): at each timestep, the policy observes a state $s_t$ (proprioceptive sensor readings, and sometimes exteroceptive terrain information), selects an action $a_t$ (typically target joint positions or torques), and receives a scalar reward $r_t$ reflecting task performance.
- The training objective is to find policy parameters $\theta$ maximizing expected cumulative discounted reward:

$$J(\theta) = \mathbb{E}_{\pi_\theta}\left[\sum_{t=0}^{T} \gamma^t r_t\right]$$

where $\gamma \in [0,1)$ is a discount factor weighting near-term reward more heavily than distant future reward.

**Observation Space**

Typical observations for a legged locomotion policy include:

- **Proprioceptive state:** Joint angles, joint velocities, base orientation (from IMU), base angular velocity, and often estimated base linear velocity.
- **Command input:** Desired forward/lateral velocity and turning rate, allowing a single trained policy to execute a range of commanded motions rather than only a single fixed gait.
- **Exteroceptive terrain information (when available):** Height-map or point-cloud representations of upcoming terrain, used in more advanced policies designed for rough-terrain traversal rather than flat-ground walking alone.
- **Privileged information (simulation-only):** During training, some approaches provide the policy (or an auxiliary "teacher" network) with information unavailable to a real robot at deployment (exact terrain friction, exact contact state), later distilled into a deployable policy that relies only on realistically available sensing — a technique often called teacher-student or privileged learning.

### Reward Function Design

**Key Points**

- Reward shaping is one of the most consequential design decisions in learned locomotion, since the reward function is the only signal steering the policy toward desired behavior, and poorly designed rewards commonly produce unintended, exploitative behaviors (a well-known RL failure mode sometimes called reward hacking).

Typical locomotion reward terms combine multiple objectives:

| Reward Term | Purpose |
| --- | --- |
| Velocity tracking | Rewards matching the commanded forward/lateral velocity |
| Energy/torque penalty | Penalizes excessive joint torque or power consumption, encouraging efficient gaits |
| Orientation/stability penalty | Penalizes excessive base tilt or angular velocity, discouraging unstable motion |
| Foot slip penalty | Penalizes horizontal foot velocity during ground contact, discouraging sliding contact |
| Symmetry/regularization term | Encourages left-right gait symmetry or smooth joint trajectories, often improving perceived naturalness and reducing mechanical wear |
| Survival/fall penalty | Large penalty (or episode termination) upon falling, providing a strong signal against catastrophic failure |

[Inference] Reward terms are typically combined as a weighted sum, and the relative weighting between terms (e.g., how strongly energy efficiency is penalized relative to velocity tracking accuracy) has a substantial, often non-obvious effect on the resulting learned gait's character, making reward weight tuning a significant practical effort in real locomotion RL projects rather than a one-time specification step.

### Training Algorithms

**Key Points**

- Legged locomotion RL predominantly uses **on-policy actor-critic algorithms**, most commonly **Proximal Policy Optimization (PPO)**, due to its comparative training stability and reasonable sample efficiency for continuous control tasks relative to alternatives.

**Proximal Policy Optimization (PPO) in Brief**

PPO optimizes a clipped surrogate objective that limits how much the policy can change in a single update step, improving training stability relative to naive policy gradient methods:

$$L^{CLIP}(\theta) = \mathbb{E}_t\left[\min\left(r_t(\theta) \hat{A}_t, \, \text{clip}(r_t(\theta), 1-\epsilon, 1+\epsilon)\hat{A}_t\right)\right]$$

where $r_t(\theta)$ is the probability ratio between the new and old policy for the action taken, $\hat{A}_t$ is an estimated advantage (how much better the taken action was than the policy's average action at that state), and $\epsilon$ is a small clipping hyperparameter (commonly around 0.2) bounding the policy update's aggressiveness.

**Massively Parallel Simulation Training**

A major practical enabler of modern learned locomotion is GPU-accelerated, massively parallel physics simulation, which runs thousands of simulated robot instances concurrently on a single GPU, collecting the large volume of environment interaction data that on-policy RL algorithms like PPO require to train effectively within practical wall-clock time.

```mermaid
flowchart TD
    A[Thousands of Parallel Simulated Robot Instances] --> B[Collect Trajectories: State, Action, Reward]
    B --> C[Compute Advantage Estimates]
    C --> D[PPO Policy Update]
    D --> E{Policy Performance Improved?}
    E -->|Continue Training| A
    E -->|Converged| F[Deploy Policy to Real Hardware]
    F --> G[Real-World Evaluation]
    G -->|Sim-to-Real Gap Observed| H[Adjust Domain Randomization / Reward / Retrain]
    H --> A
```

### Sim-to-Real Transfer

**Key Points**

- Because policies are trained overwhelmingly in simulation (real-world trial-and-error at the volume RL requires being impractical or unsafe on physical hardware), the **sim-to-real gap** — discrepancies between simulated and real-world dynamics — is a central practical challenge for learned locomotion.

**Domain Randomization**

The dominant mitigation strategy randomizes physical simulation parameters across training episodes — friction coefficients, mass and center-of-mass distribution, actuator strength and latency, sensor noise — so the trained policy is exposed to a distribution of dynamics broad enough to plausibly include the real robot's actual (imprecisely known) parameters, rather than overfitting to one exact (and inevitably somewhat inaccurate) simulated model.

**System Identification and Actuator Modeling**

- **Actuator network modeling:** Rather than relying purely on the physics simulator's idealized actuator model, some approaches train a separate neural network to predict actual measured torque/position response from a real actuator, then substitute this learned actuator model into the simulation loop — improving fidelity of the most commonly problematic component (motor/gearbox dynamics, including backlash and friction) without requiring a full analytical actuator model.
- **Online system identification / adaptation:** Some policies incorporate a short history of recent observations as additional input, implicitly allowing the policy to infer aspects of the current dynamics context (terrain compliance, added payload) at deployment time and adapt its behavior accordingly, rather than assuming a single fixed dynamics model.

[Unverified] The relative effectiveness of domain randomization versus actuator network modeling versus online adaptation techniques varies across specific published systems and hardware platforms; general trends favoring some combination of these techniques for successful sim-to-real transfer are well established in the literature, but the field continues to evolve and specific comparative performance claims should be treated as system-specific rather than settled fact.

### Terrain Generalization

**Key Points**

- A significant motivation for RL-based locomotion, beyond flat-ground walking robustness, is generalization to varied and challenging terrain (stairs, gaps, rubble, slopes) without requiring terrain-specific hand-designed footstep planners.
- **Curriculum learning over terrain difficulty:** Training typically progresses from easy terrain (flat ground) to progressively more difficult terrain (increasing slope, larger gaps, rougher rubble) as the policy's competence improves, rather than exposing the policy to maximally difficult terrain from the start of training, which [Inference] generally produces more stable and effective learning than fixed-difficulty training throughout.
- **Terrain-aware policies:** Policies that incorporate exteroceptive terrain sensing (height maps derived from onboard depth cameras or LIDAR) can proactively adjust footstep placement and gait in anticipation of upcoming terrain features, in contrast to blind (proprioception-only) policies that can only react to terrain after physical contact reveals it.
- **Blind locomotion policies:** Notably, policies trained without any terrain perception (proprioception-only) have demonstrated substantial rough-terrain traversal capability by learning to react rapidly to unexpected contact and foot-placement feedback, illustrating that reactive, feedback-driven strategies can substitute for proactive terrain-aware planning to a meaningful degree — though [Inference] terrain-aware policies generally still outperform blind policies on terrain requiring deliberate, planned foot placement (e.g., stepping stones with large gaps) where reactive correction alone is insufficient.

### Comparison with Classical Model-Based Control

| Dimension | Model-Based (ZMP/Capture Point) | Learned (RL) |
| --- | --- | --- |
| Underlying model | Explicit, simplified analytical dynamics (e.g., LIPM) | Implicit, learned from simulated/real experience |
| Interpretability | High — stability margins and criteria explicitly computable | Low — policy behavior emerges from training, not directly interpretable |
| Development effort profile | Model derivation and controller tuning | Reward design, simulation infrastructure, training compute |
| Terrain/disturbance robustness | Requires explicit extension for each new scenario (e.g., new terrain model) | Can generalize across training distribution without explicit re-derivation |
| Formal safety guarantees | Achievable in principle (e.g., proven stability margins under model assumptions) | Generally lacking rigorous formal guarantees; validated empirically |
| Real-world deployment maturity | Long track record across many production/research humanoid platforms | Increasingly deployed, but comparatively newer and evolving practice |

[Inference] Many contemporary humanoid and legged robot systems combine both paradigms — using a learned policy for the low-level, reactive locomotion behavior while retaining model-based components (e.g., capture-point-based high-level footstep or velocity command generation) for higher-level task planning and safety monitoring — rather than treating the two approaches as strictly exclusive alternatives.

### Practical Challenges

- **Reward hacking and unintended gaits:** Insufficiently constrained reward functions can produce policies that technically maximize reward through unnatural, mechanically inefficient, or hardware-damaging motions (e.g., excessive limb vibration to satisfy a velocity-tracking term), requiring iterative reward refinement informed by observed training outcomes.
- **Simulation fidelity limits:** As with contact-rich manipulation, accurately simulating certain physical phenomena (fine-grained foot-terrain friction and compliance, actuator backlash) remains imperfect, bounding how far domain randomization alone can close the sim-to-real gap.
- **Training compute and iteration cost:** Despite massively parallel simulation substantially reducing wall-clock training time compared to earlier RL approaches, iterating on reward design and hyperparameters still requires repeated full training runs, making the overall development cycle for a new locomotion behavior comparatively longer than tuning an existing model-based controller's parameters.
- **Safety validation for deployment:** Because learned policies lack the explicit, provable stability margins of model-based approaches, validating safety before real-world deployment typically relies on extensive empirical testing across a range of conditions rather than formal proof, a practical and, [Speculation] arguably unresolved, methodological gap relative to safety-critical engineering practice in other domains.

### Related Topics

- Bipedal locomotion fundamentals (gait cycle structure and the Linear Inverted Pendulum Model as the classical baseline)
- Zero moment point and capture point control (hybrid combination with learned low-level policies)
- Domain randomization and sim-to-real transfer techniques
- GPU-accelerated physics simulation for large-scale robot training
- Proximal Policy Optimization and actor-critic reinforcement learning algorithms
- Terrain perception and traversability estimation for legged platforms



メモリを更新中メモリを更新中58s