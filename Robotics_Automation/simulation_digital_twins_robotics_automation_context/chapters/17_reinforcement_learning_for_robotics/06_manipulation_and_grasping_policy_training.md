## Manipulation and Grasping Policy Training


### Problem Formulation

Manipulation and grasping RL targets policies that map perceptual and proprioceptive input to end-effector or joint-level actions for tasks such as pick-and-place, in-hand reorientation, tool use, and dexterous multi-finger manipulation. Formally, the task is an MDP $(S, A, P, R, \gamma)$, but relative to locomotion the domain is characterized by:

- **High-dimensional, often visual observation spaces** (RGB/RGB-D images, point clouds) in addition to or instead of pure proprioception.
- **Sparse, hard-to-shape rewards** (task success is often binary — object grasped, placed, inserted — making naive reward shaping brittle or exploitable).
- **Contact-rich, discontinuous dynamics** at the fingertip/object interface, comparable in difficulty to legged contact dynamics but with much smaller-scale, higher-friction-sensitivity contacts.
- **Combinatorial task/object diversity** — unlike locomotion's relatively fixed morphology-terrain interaction, manipulation must generalize across object shapes, masses, and poses.

$$J(\theta) = \mathbb{E}_{\tau \sim \pi_\theta}\left[\sum_{t=0}^{T} \gamma^t r_t\right], \quad a_t \sim \pi_\theta(\cdot \mid o_t)$$

**Key Points**

- Manipulation RL sits at the intersection of perception (object pose/shape estimation), planning (grasp/approach strategy), and control (fine motor execution), making it more heterogeneous in architecture than locomotion RL.
- Because of sparse rewards and sample inefficiency in real-world contact-rich settings, manipulation RL relies heavily on simulation, demonstration data, and structured priors (grasp sampling, motion primitives) rather than learning from scratch via pure exploration.

---

### Action Space Choices

| Action Space | Description | Typical Use Case |
| --- | --- | --- |
| Joint position/velocity | Direct arm joint targets | Full articulated control, RL-native |
| Task-space (Cartesian pose/velocity of end-effector) | 6-DoF pose deltas, solved via inverse kinematics | Pick-and-place, insertion; reduces dimensionality |
| Joint torque | Direct torque commands | Compliant/force-sensitive tasks (e.g., contact-rich assembly) |
| Discrete/parameterized primitives | e.g., "grasp at pose $(x,y,z,\theta)$" | Grasp-selection RL, combines classical grasp planning with RL |
| Hand/finger joint targets | High-DoF (16–20+ for dexterous hands) | In-hand manipulation, dexterous reorientation |

Task-space control is common for parallel-jaw grippers and pick-and-place because it decouples the learning problem from arm redundancy resolution (handled by an IK solver), while joint-space or torque control is preferred for compliant or contact-force-sensitive tasks and for dexterous multi-fingered hands where task-space abstraction is less meaningful per-finger.

---

### Observation Space Design

**Proprioceptive:**

- Joint positions/velocities of arm and/or hand
- End-effector pose, gripper state (open/closed, contact/force sensor readings if available)

**Exteroceptive:**

- RGB or RGB-D images (wrist-mounted or third-person camera)
- Object pose (from perception pipeline or, in simulation, ground truth)
- Point clouds (for shape-aware grasping)
- Tactile sensor readings (increasingly used for contact-rich and in-hand tasks)

**Privileged (simulation-only):** true object pose/geometry/mass/friction, contact forces, full scene state — used for teacher policies or asymmetric actor-critic training, mirroring the teacher-student pattern also used in locomotion.

**Key Points**

- Vision-based manipulation policies typically use a CNN or ViT encoder to compress image observations before feeding a compact latent vector to the policy MLP/RNN, since raw pixel-level RL is highly sample-inefficient.
- Domain gap in vision (lighting, texture, camera calibration) is often a harder sim-to-real barrier than the dynamics gap that dominates locomotion transfer.

---

### Reward Design for Grasping and Manipulation

Because task success is naturally sparse (object grasped or not, placed correctly or not), reward design typically blends:

1. **Sparse task reward**: $r_{success} = \mathbb{1}[\text{task completed}]$ — usually large and given at episode end or on success detection.
2. **Dense shaping terms** to guide exploration toward success:
   - Reaching reward: $r_{reach} = -\|p_{ee} - p_{obj}\|$ (distance from gripper to object)
   - Grasp-stability reward: penalize slip, reward maintained contact/force closure
   - Lift/height reward: reward for raising the object above a threshold
   - Orientation/placement reward: distance to target pose for place/insertion tasks
3. **Regularization**: action smoothness, joint limit avoidance, collision penalties (with table, other objects).

$$r_t = w_1 r_{reach} + w_2 r_{grasp} + w_3 r_{task} + w_4 r_{reg}$$

**Key Points**

- Dense shaping for reaching/grasping is more tractable than for locomotion gait shaping because the "success manifold" (object within gripper, force closure achieved) is geometrically well-defined.
- Overly dense shaping can bias the policy toward local optima (e.g., always approaching from a fixed angle) that fail to generalize to novel object poses — curriculum or reward annealing (dense early, sparse-dominant later) is a common mitigation. [Inference — a widely reported practitioner pattern, not a formally proven guarantee.]

---

### Algorithmic Approaches

#### 1. Model-Free RL (PPO / SAC)

- **PPO**: preferred when training at scale in parallel GPU simulation (e.g., Isaac Lab manipulation environments), for its stability under non-stationary curricula and large batch parallelism.
- **SAC**: preferred for real-world or lower-parallelism settings due to superior sample efficiency (off-policy, maximum-entropy objective encourages exploration):

$$J(\theta) = \mathbb{E}\left[\sum_t r_t + \alpha \mathcal{H}(\pi_\theta(\cdot \mid s_t))\right]$$

SAC's entropy bonus is particularly useful in manipulation because it maintains exploratory grasp/approach diversity rather than collapsing early to a narrow strategy.

#### 2. Learning from Demonstration (LfD)

Given the sparse-reward challenge, manipulation RL frequently incorporates demonstrations:

- **Behavior Cloning (BC)** pretraining: supervised regression on expert state-action pairs, providing a good policy initialization.
- **RL from Demonstrations (RLfD)** — e.g., DDPGfD, or adding a demonstration replay buffer alongside on-policy/off-policy RL data, biasing early exploration toward known-good trajectories.
- **Inverse RL / reward learning**: infer a reward function from demonstrations when explicit reward design is intractable (e.g., deformable object manipulation).

#### 3. Imitation Learning / Diffusion Policies (adjacent, increasingly dominant for manipulation specifically)

While formally a separate paradigm from RL, most production manipulation policies since 2023 blend imitation and RL:

- **Behavior cloning with diffusion or transformer policy heads** (e.g., Diffusion Policy, ACT/Action Chunking Transformer, RT-2/RT-X style vision-language-action models) trained on teleoperated demonstrations, sometimes fine-tuned with RL for robustness.
- **Residual RL over a BC base policy**: RL learns a small corrective action on top of a demonstration-cloned policy, combining demonstration-derived competence with RL-derived robustness to distribution shift.

**Key Points**

- Pure model-free RL from scratch is comparatively rare in current dexterous manipulation research relative to demonstration-seeded or hybrid approaches, because sample efficiency and safety favor leveraging demonstrations. [Inference/field trend — reflects publication and deployment patterns as of the training data window, not a categorical claim about all manipulation RL.]
- Choice between pure RL, pure imitation, and hybrid approaches is highly task-dependent: dexterous in-hand reorientation (e.g., cube manipulation) has been solved with large-scale pure RL + domain randomization (OpenAI's Rubik's Cube/Dactyl work), while diverse everyday manipulation increasingly favors imitation-based foundation policies.

---

### Grasp-Specific Techniques

**Grasp sampling + RL refinement**: classical grasp planners (analytic force-closure methods, or learned grasp-quality networks like Dex-Net/GraspNet) propose candidate grasp poses; RL is then used to refine approach trajectories and execute robustly under uncertainty, combining structured priors with learned adaptability.

**Grasp quality metrics** commonly used as auxiliary rewards or filtering criteria:

- **Force closure**: whether contact forces can resist arbitrary external wrenches.
- **Epsilon quality metric** (Ferrari-Canny): minimum wrench magnitude the grasp can resist across all directions — a common analytic grasp-quality score.

**Key Points**

- Combining classical grasp planning (fast, geometrically grounded) with RL-based execution (robust to noise/dynamics) is a common pattern that reduces the search space RL must explore from scratch.

---

### Domain Randomization for Manipulation Sim-to-Real

Analogous to locomotion, manipulation policies trained in simulation require randomization across:

| Category | Examples |
| --- | --- |
| Visual | Lighting, textures, camera pose/intrinsics, background clutter |
| Physical | Object mass, friction, size/shape variation, restitution |
| Dynamics | Actuator gains, joint friction/damping, gripper force limits |
| Sensing | Depth noise, RGB noise, pose-estimation error injection |
| Task | Object initial pose distribution, goal pose distribution |

**Automatic Domain Randomization (ADR)**, introduced in OpenAI's Dactyl/Rubik's Cube work, incrementally widens randomization ranges as the policy demonstrates competence at the current difficulty, rather than fixing ranges manually — directly analogous to terrain curricula in locomotion RL.

```mermaid
flowchart LR
    A[Simulated Manipulation Envs<br/>Parallel Instances] --> B[Domain Randomization<br/>Visual + Physical]
    B --> C[Policy Rollout<br/>PPO/SAC]
    C --> D[Reward: Sparse Task + Dense Shaping]
    D --> E[Policy Update]
    E --> F{Success Rate<br/>Threshold Met?}
    F -->|Yes| G[Widen Randomization Range - ADR]
    F -->|No| A
    G --> A
```

---

### Sim-to-Real Considerations Specific to Manipulation

- **Perception gap dominates**: rendering fidelity (photorealism, texture domain gap) is often the primary sim-to-real bottleneck for vision-based grasping, addressed via randomized rendering, synthetic-to-real image translation (CycleGAN-style), or training directly on real images collected via teleoperation.
- **Contact/friction gap**: simulated friction and contact compliance rarely match real gripper-object interaction exactly, motivating either wide friction randomization or tactile-sensor-based closed-loop correction rather than relying on precomputed grasp stability alone.
- **Calibration sensitivity**: task-space control policies are sensitive to camera-robot extrinsic calibration errors, which are a common source of otherwise-inexplicable real-world failure. [Inference — commonly reported failure mode in deployed pick-and-place systems, not a formally quantified statistic.]

---

### Dexterous In-Hand Manipulation

Multi-fingered dexterous manipulation (e.g., Shadow Hand, Allegro Hand cube reorientation) represents the high-DoF extreme of manipulation RL:

- Action space: 16–24 joint targets for the hand alone.
- Observation: fingertip positions, joint angles, object pose (from vision or simulation ground truth), and increasingly tactile sensor arrays.
- Reward: typically a combination of orientation-error minimization toward a target object pose plus a success bonus, with penalties for object drops.

$$r_t = -\alpha \cdot d_{rot}(q_{obj}, q_{target}) + r_{success} - \beta \cdot \mathbb{1}[\text{drop}]$$

where $d_{rot}$ is a quaternion distance metric between current and target object orientation.

This class of task was the original demonstration domain for large-scale domain randomization transferring purely simulation-trained policies to physical hardware without any real-world fine-tuning (OpenAI Dactyl, 2018), and remains a canonical benchmark for dexterous RL research.

---

### Evaluation Metrics

- **Grasp success rate** across held-out object sets (seen vs. unseen objects/shapes).
- **Task completion rate** for multi-stage tasks (approach → grasp → lift → place).
- **Generalization gap**: success rate drop from training object distribution to novel objects.
- **Time-to-completion / trajectory efficiency**.
- **Robustness to perturbation**: success rate under external disturbance or object pose noise during execution.

---

### Simulation Tooling

- **NVIDIA Isaac Lab / Isaac Gym**: GPU-parallel manipulation environments, standard for large-scale PPO/SAC training with thousands of parallel scenes.
- **MuJoCo**: widely used for dexterous hand simulation (fine contact resolution) and research benchmarks (e.g., Shadow Hand tasks in `dm_control`, `robosuite`).
- **robosuite / RLBench / ManiSkill**: manipulation-specific benchmark suites providing standardized tasks, object assets, and reward definitions for reproducible comparison.

---

**Next Steps**

- Diffusion Policy and Action-Chunking Transformer (ACT) architectures for imitation-based manipulation
- Vision-Language-Action (VLA) foundation models (RT-2, RT-X, OpenVLA) and their relationship to classical manipulation RL
- Tactile sensing integration for closed-loop grasp control
- Automatic Domain Randomization (ADR) implementation details and curriculum scheduling
- Grasp quality metrics and classical grasp planning (Dex-Net, GraspNet, Ferrari-Canny analysis)
- Sim-to-real transfer for vision-based policies: photorealistic rendering and synthetic-to-real domain adaptation
- Residual RL architectures combining behavior cloning with reinforcement fine-tuning