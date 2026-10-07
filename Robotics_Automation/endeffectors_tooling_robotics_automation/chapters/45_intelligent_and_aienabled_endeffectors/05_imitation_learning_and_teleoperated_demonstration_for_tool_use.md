## Imitation Learning and Teleoperated Demonstration for Tool Use


### Overview

Imitation learning (IL) trains a robot policy from demonstrations instead of from a hand-written controller or a reward function. For tool use, demonstrations are usually collected by teleoperation: a human drives the robot (arm plus end-effector holding or operating a tool) through the task while the system records synchronized sensor and action streams. The policy is then trained to reproduce the demonstrated mapping from observations to actions.

Tool use is a hard but well-suited domain for IL. A tool turns the end-effector into a longer, task-specific kinematic chain whose contact happens at the tool tip, often with force, friction, and compliance effects that are hard to model. Demonstrations capture human skill (grip, approach angle, force modulation, timing) that is difficult to specify analytically.

**Key Points**

- The policy $\pi_\theta(a \mid o)$ is trained by supervised learning on $(o, a)$ pairs from expert demonstrations.
- Teleoperation interface quality (latency, kinematic correspondence, haptic feedback) bounds demonstration quality, and demonstration quality bounds policy quality.
- Modern manipulation IL relies on action chunking (predicting short sequences of actions) and expressive generative policy heads (conditional VAEs, diffusion, flow matching) to handle multimodal human behavior and reduce compounding error.
- Tool use adds requirements: tool-tip frame calibration, handling of in-hand tool slip, force or tactile sensing for contact-rich tools, and compliant low-level control.
- IL is typically combined with interactive correction (DAgger-style data aggregation) or reinforcement learning fine-tuning for robustness.

---

### Problem Formulation

A demonstration dataset is $\mathcal{D} = \{\tau_i\}_{i=1}^{N}$, where each trajectory $\tau_i = (o_0, a_0, o_1, a_1, \dots, o_{T_i})$ contains observations $o_t$ (images, proprioception, wrench, tactile) and expert actions $a_t$.

**Behavior cloning (BC)** minimizes a supervised loss:

$$\mathcal{L}_{BC}(\theta) = \mathbb{E}_{(o,a)\sim\mathcal{D}}\left[\ell\big(\pi_\theta(o),\, a\big)\right]$$

where $\ell$ is typically an L1 or L2 regression loss for deterministic policies, or a negative log-likelihood for stochastic policies:

$$\mathcal{L}_{NLL}(\theta) = -\mathbb{E}_{(o,a)\sim\mathcal{D}}\left[\log \pi_\theta(a \mid o)\right]$$

#### Distribution shift and compounding error

BC trains on states visited by the expert but is deployed on states visited by the learner. If the learned policy has per-step error probability $\epsilon$ under the expert's state distribution, the classical analysis (Ross and Bagnell, 2010; Ross et al., 2011) bounds the cumulative cost over horizon $T$ by

$$J(\pi_\theta) \le J(\pi^*) + T^2 \epsilon$$

for standard BC. Interactive methods such as DAgger, which query the expert on states induced by the learner, reduce the dependence on horizon to roughly $T\epsilon$ under suitable assumptions. The quadratic dependence explains why small errors in a tool-tip trajectory (for example, a slightly misaligned screwdriver tip) can grow into task failure.

#### Multimodality

Human demonstrators may solve the same situation in several valid ways (approach the tool from the left or right, pour left or right). A unimodal regression policy trained with L2 loss averages these modes, producing an action that matches none of them. Generative policy heads exist to represent multimodal action distributions.

---

### Why Tool Use Is Different

A tool changes the manipulation problem in several ways:

1. **Extended kinematic chain.** The effective control point is the tool tip, not the gripper pads. The tip pose in the base frame is

$${}^{B}T_{tip} = {}^{B}T_{ee}\; {}^{ee}T_{tool}\; {}^{tool}T_{tip}$$

where ${}^{B}T_{ee}$ comes from forward kinematics, ${}^{ee}T_{tool}$ is the grasp transform (which can change if the tool slips), and ${}^{tool}T_{tip}$ is the fixed tool geometry. Errors in ${}^{ee}T_{tool}$ are amplified by the tool's lever arm.

2. **Contact at a remote point.** Forces and torques at the tip transmit through the tool to the wrist. A wrist force/torque sensor measures a mixture of the tool's weight and contact wrench, so gravity compensation is needed.
3. **Grasp stability under load.** Hammering, prying, and screwing impose impulsive or sustained wrenches on the grasp, so the end-effector must hold the tool while the policy commands motion.
4. **Task-specific constraints.** Many tool tasks require constrained motion (sliding along a surface while wiping, rotating about the screw axis), which suits impedance control better than pure position control.
5. **Tool variation.** Changing tool length, mass, or shape changes dynamics. Policies trained on one tool may not transfer to another without additional data or conditioning.

| Tool task | Dominant difficulty | Useful sensing |
| --- | --- | --- |
| Wiping / scrubbing | Maintaining contact force along a surface | Wrist force/torque, compliance control |
| Screwdriving | Axis alignment, torque limit, tip engagement | Wrist torque, wrist camera |
| Hammering | Impact timing, grasp retention | Proprioception, accelerometer or force sensing |
| Scooping / spatula use | Fine tip-to-surface angle, flipping dynamics | Wrist camera, proprioception |
| Pouring | Fluid dynamics, tilt rate | Weight or force estimate, vision |
| Cutting | Force regulation, material variation | Force/torque, tactile |
| Drawing / writing | Pen-tip pressure, trajectory accuracy | Force/torque, overhead camera |

---

### Teleoperation Interfaces

The interface determines how naturally a human can produce a high-quality demonstration.

| Interface | How it works | Strengths | Limitations |
| --- | --- | --- | --- |
| Leader-follower (joint-space) | Human moves a kinematically similar leader arm, and the follower mirrors joint angles | Low latency, intuitive, direct joint correspondence, supports bimanual setups | Requires matched or similar hardware, limited force feedback unless the leader is actuated |
| VR controller / hand tracking | Tracked controller or hand poses are mapped to end-effector Cartesian targets via inverse kinematics | No custom hardware, scalable, remote operation possible | Latency, tracking noise, reachability and singularity issues, little haptic feedback |
| 6-DoF space mouse | Velocity commands in Cartesian space | Cheap, stable, safe | Not natural for dexterous or high-speed tasks, no direct pose correspondence |
| Kinesthetic teaching | Human physically guides the arm (gravity-compensated or zero-force mode) | Direct, precise path correspondence, no mapping needed | Only suited for compliant arms, the human occupies the workspace and may occlude cameras |
| Exoskeleton / data glove | Hand joint angles retargeted to a robot hand | Needed for multi-finger dexterous hands | Retargeting error, calibration, kinematic mismatch between human and robot hands |
| Handheld demonstration gripper | Human holds a gripper-shaped device with a camera and sensors, with no robot present | Robot-free collection, portable, fast, in-the-wild data | Needs an embodiment-matched gripper and accurate pose tracking (visual-inertial SLAM) |
| Bilateral / haptic teleoperation | Leader provides force feedback reflecting the follower's contact forces | Operator can feel contact, which improves force-sensitive tool tasks | Stability and latency constraints, more expensive hardware |

**Key Points**

- **Latency** between operator command and robot response degrades demonstration quality, particularly for contact tasks. Keep the control loop deterministic and measure end-to-end latency.
- **Visual feedback** to the operator matters. If the operator sees through the same cameras the policy will use, the demonstrations are better matched to the policy's information.
- **Force feedback** helps tasks like wiping or insertion, where a human uses felt resistance. Without it, demonstrators may apply inconsistent force, and the policy then inherits that inconsistency.
- **Kinematic correspondence** (same joint structure) removes retargeting error, which is why leader-follower systems are widely used for bimanual tool tasks.

```mermaid
flowchart LR
    H[Human Operator] --> I[Teleoperation Interface]
    I --> M[Mapping / Retargeting / IK]
    M --> C[Low-Level Controller<br/>impedance or position]
    C --> R[Robot Arm + End-Effector + Tool]
    R --> S[Sensors<br/>cameras, F/T, proprioception, tactile]
    S --> V[Operator Display / Haptic Feedback]
    V --> H
    S --> D[(Synchronized Demonstration Log)]
    M --> D
    D --> P[Preprocessing and Filtering]
    P --> T[Policy Training]
    T --> POL[Learned Policy]
    POL --> C
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 280" width="800" height="280" font-family="sans-serif" font-size="12">
<title>Leader-Follower Teleoperation Data Path (svg_diagram)</title>
<rect x="0" y="0" width="800" height="280" fill="#ffffff" />
<text x="400" y="22" text-anchor="middle" font-size="14" font-weight="bold">Leader-Follower Teleoperation Data Path (svg_diagram)</text>
<rect x="30" y="70" width="150" height="80" rx="8" fill="#e8f0fe" stroke="#1a56db" />
<text x="105" y="100" text-anchor="middle" font-weight="bold">Leader Device</text>
<text x="105" y="120" text-anchor="middle">Operator-moved</text>
<text x="105" y="136" text-anchor="middle">joint encoders</text>
<rect x="250" y="70" width="150" height="80" rx="8" fill="#fef3c7" stroke="#b45309" />
<text x="325" y="100" text-anchor="middle" font-weight="bold">Controller</text>
<text x="325" y="120" text-anchor="middle">Joint targets,</text>
<text x="325" y="136" text-anchor="middle">impedance loop</text>
<rect x="470" y="70" width="150" height="80" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="545" y="100" text-anchor="middle" font-weight="bold">Follower + Tool</text>
<text x="545" y="120" text-anchor="middle">Arm, gripper,</text>
<text x="545" y="136" text-anchor="middle">held tool</text>
<rect x="670" y="70" width="110" height="80" rx="8" fill="#fce7f3" stroke="#be185d" />
<text x="725" y="100" text-anchor="middle" font-weight="bold">Sensors</text>
<text x="725" y="120" text-anchor="middle">Cameras, F/T,</text>
<text x="725" y="136" text-anchor="middle">proprioception</text>
<line x1="180" y1="110" x2="250" y2="110" stroke="#333" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="400" y1="110" x2="470" y2="110" stroke="#333" stroke-width="1.5" marker-end="url(#arrow2)" />
<line x1="620" y1="110" x2="670" y2="110" stroke="#333" stroke-width="1.5" marker-end="url(#arrow2)" />
<rect x="250" y="200" width="300" height="50" rx="8" fill="#f3f4f6" stroke="#374151" />
<text x="400" y="222" text-anchor="middle" font-weight="bold">Synchronized Log</text>
<text x="400" y="240" text-anchor="middle">timestamps, observations, actions</text>
<path d="M325,150 L325,200" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#arrow2)" />
<path d="M725,150 L725,225 L550,225" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#arrow2)" />
<text x="270" y="182" font-size="11">actions</text>
<text x="640" y="217" font-size="11">observations</text>
</svg>

---

### Data Collection Design

#### What to record

| Stream | Typical content | Notes |
| --- | --- | --- |
| Images | Wrist camera plus one or more fixed cameras, RGB and optionally depth | Wrist cameras give a tool-tip-near view and are widely used for tool tasks |
| Proprioception | Joint positions, velocities, end-effector pose, gripper width | Record at the control rate |
| Wrench | Six-axis force/torque at the wrist | Record gravity-compensated or raw with the tool mass and center of mass logged |
| Tactile | Taxel arrays or gel-sensor images | Valuable for grasp stability and fine contact |
| Actions | Commanded joint targets or Cartesian poses, gripper command | Log exactly what was sent to the follower |
| Metadata | Operator ID, tool ID, calibration versions, success flag, timestamps | Needed for auditing and filtering |

#### Action representation

| Representation | Description | Trade-offs |
| --- | --- | --- |
| Absolute joint position | Target joint angles | Simple, matches leader-follower recording, sensitive to calibration |
| Absolute end-effector pose | Target Cartesian pose | Embodiment-agnostic, needs IK |
| Delta end-effector pose | Increment from current pose | Smooth, but drift can accumulate |
| Velocity | Cartesian or joint velocity | Natural for space-mouse teleoperation |
| Action plus stiffness | Target pose plus impedance parameters | Supports contact-rich tool tasks |

[Inference] Absolute action targets often work better than deltas when paired with action chunking, because chunked absolute targets define a smooth trajectory that is less prone to drift. The preference depends on the task and the controller.

#### Synchronization

Align all streams to a common clock. Camera frames typically arrive at 30 Hz, while control and force/torque run at 50 Hz to 1 kHz. Resample or hold the latest value consistently, and use the same procedure at training and inference time.

**Example**

Storage estimate for a single tool-use task: 100 demonstrations of 20 seconds each, with three RGB cameras at 640x480 and 30 frames per second.

- Frames per camera: $100 \times 20 \times 30 = 60{,}000$
- Total frames: $3 \times 60{,}000 = 180{,}000$
- Bytes per raw frame: $640 \times 480 \times 3 = 921{,}600$
- Raw storage: $180{,}000 \times 921{,}600 \approx 1.66 \times 10^{11}$ bytes, about 166 GB uncompressed

Video compression reduces this substantially [Inference: typically by an order of magnitude or more, depending on codec and scene], and many pipelines store compressed video or downsampled images (for example, 224x224 or smaller) alongside the full-resolution originals.

#### Demonstration quality

- Use consistent operators or document operator differences, since mixed strategies increase multimodality.
- Discard failed demonstrations unless training explicitly uses failures.
- Trim idle segments at the start and end, and flag pauses where the operator hesitated.
- Standardize the grasp of the tool, because variation in grasp pose changes the effective tip location.
- Include recoveries (the operator correcting a mistake) when the policy should be able to recover. Pure expert-only data contains no examples of correcting errors.
- Vary initial conditions (object pose, tool pose, lighting) across demonstrations for generalization.

[Unverified] Published single-task results often use on the order of 50 to 200 demonstrations, but required quantity depends on task difficulty, policy class, observation modality, and variation, and should be determined empirically.

---

### Policy Architectures and Algorithms

#### Basic behavior cloning

An MLP or CNN maps observations to a single action by regression. It is simple and fast, but it averages multimodal demonstrations and accumulates errors over long horizons.

#### Recurrent and transformer policies

Adding temporal context (recurrent networks, transformers over observation history) helps when the current frame does not reveal the task phase (for example, whether the screw is already engaged).

#### Action chunking

Instead of predicting one action, the policy predicts a chunk of $k$ future actions $a_{t:t+k}$ from the current observation. Benefits:

- It reduces the effective horizon by a factor of $k$, which reduces compounding error.
- It models temporally correlated structure in human motion, such as pauses that come from the operator's hesitation, and makes the executed trajectory smoother.

**Temporal ensembling** blends overlapping chunk predictions at each timestep. If $a_t^{(i)}$ is the action for time $t$ predicted by the $i$-th earlier chunk (ordered from oldest), then

$$a_t = \frac{\sum_{i} w_i\, a_t^{(i)}}{\sum_i w_i}, \qquad w_i = \exp(-m\, i)$$

with a decay parameter $m$ controlling how quickly weights fall for newer predictions. This requires a prediction at every control step, which costs more compute than open-loop chunk execution.

#### Conditional VAE policies (ACT-style)

The Action Chunking with Transformers (ACT) approach trains a conditional variational autoencoder. An encoder $q_\phi(z \mid a_{t:t+k}, o_t)$ compresses the action chunk and observation into a latent style variable $z$, and a decoder $\pi_\theta(a_{t:t+k} \mid o_t, z)$ reconstructs the chunk. The training objective is

$$\mathcal{L} = \mathbb{E}\left[\lVert a_{t:t+k} - \hat{a}_{t:t+k}\rVert_1\right] + \beta\, D_{KL}\!\left(q_\phi(z \mid a_{t:t+k}, o_t)\ \Vert\ \mathcal{N}(0, I)\right)$$

At inference, $z$ is set to the prior mean (zero), which yields deterministic output. The latent absorbs variation between demonstrations during training, which keeps the decoder from averaging modes.

#### Diffusion policies

Diffusion Policy models the conditional action distribution with a denoising diffusion process. Forward noising of a clean action sequence $A^0$ over step $k$ gives

$$A^k = \sqrt{\bar{\alpha}_k}\, A^0 + \sqrt{1 - \bar{\alpha}_k}\, \epsilon, \qquad \epsilon \sim \mathcal{N}(0, I)$$

The network $\epsilon_\theta$ is trained to predict the noise, conditioned on the observation:

$$\mathcal{L}_{diff}(\theta) = \mathbb{E}_{k,\, \epsilon,\, (o, A^0)}\left[\lVert \epsilon - \epsilon_\theta(o, A^k, k)\rVert^2\right]$$

At inference the policy starts from Gaussian noise and iteratively denoises to produce an action chunk, usually executing only the first part before replanning (receding horizon). Strengths include expressing multimodal distributions and stable training. The cost is multiple network evaluations per prediction, so inference latency needs attention (faster samplers, fewer denoising steps, or consistency/distillation variants). Flow-matching policies follow a similar structure with a deterministic ODE path and often need fewer steps.

#### Energy-based and tokenized policies

- **Implicit BC** learns an energy function $E_\theta(o, a)$ and selects actions by minimizing it, which captures multimodality and discontinuities.
- **Behavior Transformers and VQ-style tokenized policies** discretize actions into clusters or codebook entries with continuous offsets, then predict a categorical distribution over tokens with a transformer.

#### Vision-language-action (VLA) policies

Large pre-trained vision-language backbones are fine-tuned on large robot demonstration datasets to output actions conditioned on images and language instructions. They offer task conditioning and some generalization across objects and instructions. [Inference] Their precision on contact-rich tool tasks generally depends on fine-tuning with task-specific demonstrations, and performance varies widely across model, dataset, and embodiment.

| Policy class | Handles multimodality | Inference cost | Typical role |
| --- | --- | --- | --- |
| MLP / CNN BC | No (averages modes) | Very low | Baseline, simple tasks |
| BC with recurrent / transformer history | Limited | Low | Tasks with hidden phase |
| CVAE with action chunking | Yes (via latent) | Low to medium | Bimanual and precise manipulation |
| Diffusion / flow policy | Yes | Medium to high | Contact-rich, multimodal demonstrations |
| Energy-based / tokenized | Yes | Medium | Discontinuous or multimodal tasks |
| VLA models | Yes (data-dependent) | High | Language-conditioned, multi-task |

---

### Interactive and Corrective Learning

Pure BC trains only on expert-visited states. Interactive methods add data from the learner's own distribution.

- **DAgger:** run the learner, query the expert for the correct action at visited states, aggregate the data, retrain. Querying a human at every step is hard in real-time manipulation because the expert must label states they are not driving.
- **HG-DAgger / human-gated interventions:** the human monitors the learner and takes over when it errs, and only intervention segments (the takeover and correction) are added to the dataset. This suits tool tasks because the human demonstrates the recovery in context.
- **Shared autonomy and residual correction:** the human provides small corrections on top of the policy's output, and the corrections become training data.
- **Failure-driven data collection:** analyze policy failures, identify missing states (a tool grasped at an unusual angle), and collect targeted demonstrations.

**Key Points**

- Each iteration of intervention data usually yields larger robustness gains per demonstration than adding more expert-only demonstrations. [Inference] The gain depends on how much of the failure distribution the interventions cover.
- Record the intervention flag in the dataset so training can weight or analyze takeover segments.
- Keep the takeover smooth, because an abrupt handover introduces jerky actions into the data.

---

### Combining Imitation with Reinforcement Learning

- **BC initialization followed by RL fine-tuning:** start the policy from demonstrations and improve it using task reward, which improves success rate and speed beyond human performance in some settings.
- **Demonstration-seeded replay buffers:** mix demonstration transitions into off-policy RL updates.
- **Residual RL on a cloned policy:** a bounded learned correction adjusts a frozen BC policy.
- **Adversarial imitation (GAIL and related):** a discriminator distinguishes expert from learner behavior and supplies the reward. It reduces dependence on hand-designed rewards, but adversarial training can be unstable.
- **Reward classifiers from demonstrations:** train a success classifier from labeled success and failure images to provide a terminal reward in real-world RL.

---

### Learning from Human Video and Robot-Free Demonstrations

Collecting data without a robot scales more easily, but it introduces an embodiment gap between the human or demonstration device and the robot.

- **Handheld grippers with onboard cameras and tracking:** the demonstration gripper has the same finger geometry and camera placement as the robot gripper, so the observation distribution and action space match closely. Actions are recovered from visual-inertial pose tracking.
- **Human hand-motion capture with retargeting:** hand poses are mapped to robot hand configurations. Retargeting error and kinematic differences remain issues for tool grasps.
- **Video-derived representations:** pre-trained visual encoders, affordance prediction, or object-centric tool-trajectory extraction from human videos can seed or condition a policy, though precise force behavior is usually not recoverable from video alone.

[Inference] Force-dependent tool skills (wiping pressure, screwdriving torque) benefit from sensing that video does not capture, so robot-free approaches are often paired with force or tactile instrumentation or with later robot-side fine-tuning.

---

### Control and Hardware Integration for Tool Use

#### Compliance and low-level control

Run the learned policy at a modest rate (commonly 5 to 50 Hz) and let a high-rate low-level controller track its targets. For tool contact, an impedance or admittance controller gives the end-effector a defined compliance:

$$F_{ext} = K\,(x_d - x) + D\,(\dot{x}_d - \dot{x})$$

where $x_d$ is the target pose from the policy, $K$ is stiffness, and $D$ is damping. Lower stiffness along the contact normal tolerates alignment error during wiping or insertion. Stiffness can be fixed, scheduled by task phase, or output by the policy.

#### Tool holding and grasp robustness

- Use gripper pad materials and geometry that increase friction and resist rotation about the grasp axis (for example, textured or V-groove fingers for cylindrical handles).
- Use a mechanical aid (a tool-specific handle adapter or a form-fitting fixture) when impulsive loads (hammering, prying) exceed the friction grasp.
- Monitor gripper width and motor current, since a change can indicate a slipping tool.

#### Calibration

- Calibrate ${}^{tool}T_{tip}$ (tool geometry) and the tool's mass and center of mass for force compensation.
- Calibrate camera extrinsics, particularly for the wrist camera relative to the tool tip.
- Re-calibrate after tool changes, collisions, or grasp changes, and store calibration versions with each demonstration.

#### Force/torque processing

The wrist sensor reading is

$$w_{meas} = w_{contact} + w_{gravity}(R, m, c) + w_{bias}$$

where $w_{gravity}$ depends on the tool's mass $m$, center of mass $c$, and orientation $R$. Subtract the gravity and bias terms before feeding the signal to the policy, otherwise the policy learns spurious correlations with arm orientation.

---

### Implementation Example

**Example**

The following PyTorch example implements a chunked behavior cloning policy trained on teleoperated-style demonstrations, with temporal ensembling at deployment. The environment is a toy 2D tool-tip positioning task that runs without a simulator. The expert is a noisy proportional controller that stands in for a human operator. Replace the toy environment and data loader with real recorded demonstrations (images, proprioception, wrench) for practical use.

```python
import numpy as np
import torch
import torch.nn as nn
from torch.utils.data import Dataset, DataLoader

# ----------------------------- Toy environment -----------------------------
class ToolTipEnv:
    """Move a tool tip to a target. obs = [tip_xy, target_xy, contact_force]."""

    def __init__(self, max_step=0.05, horizon=80, tol=0.03, seed=0):
        self.max_step, self.horizon, self.tol = max_step, horizon, tol
        self.rng = np.random.default_rng(seed)

    def reset(self):
        self.tip = self.rng.uniform(-1, 1, 2)
        self.target = self.rng.uniform(-1, 1, 2)
        self.t = 0
        return self._obs()

    def _obs(self):
        force = np.array([np.linalg.norm(self.target - self.tip) < 0.1], dtype=np.float64)
        return np.concatenate([self.tip, self.target, force]).astype(np.float32)

    def step(self, action):
        self.tip = np.clip(self.tip + np.clip(action, -self.max_step, self.max_step), -1, 1)
        self.t += 1
        done = np.linalg.norm(self.target - self.tip) < self.tol
        return self._obs(), done or self.t >= self.horizon, done


def expert_action(obs, rng, noise=0.005):
    """Stand-in for a human operator: proportional controller with jitter."""
    err = obs[2:4] - obs[0:2]
    return np.clip(0.25 * err, -0.05, 0.05) + rng.normal(0, noise, 2)


def collect_demos(n_episodes=100, seed=0):
    env, rng = ToolTipEnv(seed=seed), np.random.default_rng(seed + 1)
    episodes = []
    for _ in range(n_episodes):
        obs, O, A, done = env.reset(), [], [], False
        while not done:
            a = expert_action(obs, rng)
            O.append(obs); A.append(a.astype(np.float32))
            obs, done, _ = env.step(a)
        episodes.append({"obs": np.array(O), "act": np.array(A)})
    return episodes


# ----------------------------- Dataset with chunking -----------------------------
class ChunkDataset(Dataset):
    def __init__(self, episodes, chunk=8):
        self.eps, self.chunk = episodes, chunk
        self.index = [(e, t) for e, ep in enumerate(episodes) for t in range(len(ep["act"]))]

    def __len__(self):
        return len(self.index)

    def __getitem__(self, i):
        e, t = self.index[i]
        ep, k = self.eps[e], self.chunk
        a = ep["act"][t:t + k]
        valid = len(a)
        if valid < k:  # pad by repeating the last action, and mask padded steps
            a = np.concatenate([a, np.repeat(a[-1:], k - valid, axis=0)])
        mask = np.zeros(k, dtype=np.float32); mask[:valid] = 1.0
        return ep["obs"][t], a.astype(np.float32), mask


# ----------------------------- Policy -----------------------------
class ChunkPolicy(nn.Module):
    def __init__(self, obs_dim=5, act_dim=2, chunk=8, hidden=256):
        super().__init__()
        self.chunk, self.act_dim = chunk, act_dim
        self.net = nn.Sequential(
            nn.Linear(obs_dim, hidden), nn.ReLU(),
            nn.Linear(hidden, hidden), nn.ReLU(),
            nn.Linear(hidden, chunk * act_dim),
        )

    def forward(self, obs):
        return self.net(obs).view(-1, self.chunk, self.act_dim)


def train(policy, loader, epochs=30, lr=1e-3):
    opt = torch.optim.AdamW(policy.parameters(), lr=lr, weight_decay=1e-4)
    for ep in range(epochs):
        total, n = 0.0, 0
        for obs, act, mask in loader:
            pred = policy(obs)
            loss = ((pred - act).abs().sum(-1) * mask).sum() / mask.sum()  # masked L1
            opt.zero_grad(); loss.backward(); opt.step()
            total += loss.item() * len(obs); n += len(obs)
        if (ep + 1) % 5 == 0:
            print(f"epoch {ep + 1:02d}  masked-L1 {total / n:.5f}")


# ----------------------------- Deployment with temporal ensembling -----------------------------
@torch.no_grad()
def rollout(policy, env, m=0.1, chunk=8):
    obs, done, success = env.reset(), False, False
    history = []  # list of (start_time, chunk_actions), oldest first
    t = 0
    while not done:
        pred = policy(torch.from_numpy(obs).unsqueeze(0))[0].numpy()
        history.append((t, pred))
        history = [(s, c) for s, c in history if 0 <= t - s < chunk]
        acts = np.array([c[t - s] for s, c in history])
        w = np.exp(-m * np.arange(len(acts)))  # oldest prediction gets the largest weight
        action = (w[:, None] * acts).sum(0) / w.sum()
        obs, done, success = env.step(action)
        t += 1
    return success


if __name__ == "__main__":
    torch.manual_seed(0)
    chunk = 8
    demos = collect_demos(n_episodes=100, seed=0)
    loader = DataLoader(ChunkDataset(demos, chunk), batch_size=128, shuffle=True)
    policy = ChunkPolicy(chunk=chunk)
    train(policy, loader, epochs=30)

    policy.eval()
    eval_env = ToolTipEnv(seed=123)
    n = 100
    wins = sum(int(rollout(policy, eval_env, chunk=chunk)) for _ in range(n))
    print(f"success rate: {wins / n:.0%}")
```

**Output**

Illustrative console output (actual values vary with seed, library version, and hardware, and this toy task does not reflect real-robot performance):

```text
epoch 05  masked-L1 0.01620
epoch 10  masked-L1 0.01180
...
epoch 30  masked-L1 0.00970
success rate: 96%
```

#### Logging a teleoperated demonstration

The following sketch shows a minimal recording loop that stores synchronized streams to HDF5. Hardware calls are placeholders to be replaced with the robot and sensor APIs.

```python
import time
import h5py
import numpy as np


def record_episode(path, robot, leader, cameras, ft_sensor, hz=50, max_seconds=30):
    """Record one demonstration. Streams are sampled on a fixed-rate clock."""
    buf = {"qpos": [], "action": [], "wrench": [], "t": []}
    cam_buf = {name: [] for name in cameras}
    period, t0 = 1.0 / hz, time.monotonic()
    next_tick = t0

    while time.monotonic() - t0 < max_seconds:
        buf["qpos"].append(robot.get_joint_positions())     # observation
        buf["wrench"].append(ft_sensor.read_compensated())  # gravity-compensated wrench
        for name, cam in cameras.items():
            cam_buf[name].append(cam.latest_frame())        # latest available frame
        action = leader.get_joint_positions()               # commanded target
        robot.command_joint_positions(action)
        buf["action"].append(action)
        buf["t"].append(time.monotonic() - t0)

        next_tick += period
        time.sleep(max(0.0, next_tick - time.monotonic()))  # fixed-rate loop

    with h5py.File(path, "w") as f:
        for k, v in buf.items():
            f.create_dataset(k, data=np.asarray(v))
        for name, frames in cam_buf.items():
            f.create_dataset(f"images/{name}", data=np.asarray(frames),
                             compression="gzip")
        f.attrs["hz"] = hz
        f.attrs["tool_id"] = "screwdriver_ph2"   # metadata for auditing
        f.attrs["calibration_version"] = "2026-10-01"
```

---

### Evaluation

| Metric | Description |
| --- | --- |
| Task success rate | Fraction of trials meeting the success criterion, with confidence intervals |
| Completion time | Duration compared with human demonstrations |
| Generalization | Success across unseen object poses, tool placements, and lighting |
| Tool variation robustness | Performance with different tool instances or small geometry changes |
| Contact quality | Peak and mean contact force, force tracking error, slip events |
| Recovery rate | Success after injected perturbations (nudged object, displaced tool) |
| Data efficiency | Success as a function of the number of demonstrations |
| Consistency | Variance across training seeds and across operators |

**Example**

A policy succeeds in 42 of 50 real trials, giving $\hat{p} = 0.84$. A Wilson 95% interval for a binomial proportion is approximately $[0.71, 0.92]$, so 50 trials leave a wide interval. Comparing two policies requires either many more trials or a paired design with matched initial conditions, since differences of a few percentage points are within noise at this sample size.

**Key Points**

- Evaluate on held-out initial conditions, and on unseen tool instances when generalization across tools matters.
- Offline validation loss correlates only loosely with closed-loop success, so closed-loop trials remain necessary. [Inference] Policies with similar validation loss can differ substantially in rollout performance.
- Report intervention counts when a human was allowed to reset or rescue during evaluation.

---

### Common Failure Modes and Mitigations

| Failure mode | Cause | Mitigation |
| --- | --- | --- |
| Compounding drift | Small action errors move the state outside the demonstration distribution | Action chunking, interactive data aggregation, recovery demonstrations |
| Mode averaging | Unimodal regression over multimodal demonstrations | CVAE, diffusion, or tokenized policy heads, or operator standardization |
| Idle or pausing behavior | Demonstrations contain pauses, and the policy learns to stall | Trim idle segments, filter pauses, chunking |
| Tool slip | Grasp instability under load | Better pad design, grip force control, tactile monitoring, handle adapters |
| Tip-offset error | Incorrect ${}^{tool}T_{tip}$ or changed grasp | Re-calibrate, include grasp variation in demonstrations, wrist camera feedback |
| Spurious force correlations | Uncompensated gravity in the wrench signal | Gravity and bias compensation |
| Latency mismatch | Different delays between data collection and deployment | Measure and match end-to-end latency, include latency in training |
| Visual overfitting | Policy depends on background or lighting cues | Augmentation (random crops, color jitter), varied collection conditions |
| Causal confusion | Policy copies proprioceptive history instead of reacting to the scene | Reduce reliance on past actions as input, include history cautiously, check ablations |
| Embodiment gap | Demonstration device differs from robot | Match geometry and cameras, use retargeting validation, fine-tune on robot data |
| Unsafe contact | Policy commands exceed safe force | Impedance control, force limits, workspace bounds, emergency stop |

Behavior varies with hardware, sensors, tools, and implementation details, so results from published work should be validated in the target setup.

---

### Safety Considerations

- Enforce joint, velocity, and force limits in the low-level controller, independent of the learned policy.
- Use force-threshold termination for tool contact, since a tool can concentrate force at a small tip and damage workpieces or the robot.
- Keep a physical emergency stop within reach, and begin hardware tests at reduced speed and stiffness.
- Define workspace and tool-orientation constraints, particularly for sharp or powered tools.
- Treat policies as untrusted outputs: clip actions, rate-limit changes, and fall back to a safe stop on out-of-distribution detection or sensor failure.

---

### Design Checklist

1. Define the task, the tool, and a measurable success criterion.
2. Choose the teleoperation interface by kinematic match, latency, and need for force feedback.
3. Calibrate the tool-tip frame, tool inertial parameters, cameras, and force/torque compensation.
4. Fix the recording format: synchronized streams, action definition, metadata, calibration versions.
5. Standardize the grasp and operator protocol, and vary initial conditions deliberately.
6. Collect a first batch of demonstrations, then filter failures and idle segments.
7. Select the policy class: chunked CVAE or diffusion/flow head for contact-rich or multimodal tasks, simpler BC for narrow tasks.
8. Train with augmentation, and hold out initial conditions for validation.
9. Deploy with impedance control, safety limits, and matched latency.
10. Evaluate closed-loop with confidence intervals, then collect intervention data targeting observed failures and retrain.
11. Consider RL fine-tuning or residual correction when success rate or speed must exceed demonstration quality.

---

**Conclusion**

Imitation learning from teleoperated demonstrations gives tool-use skills a practical route to deployment: a human provides the skill through an interface, and a policy learns to reproduce it. Results depend on the whole pipeline: a low-latency teleoperation interface with sensible kinematic correspondence, clean and well-calibrated multi-sensor data, a policy class that handles multimodal and temporally structured behavior (action chunking with CVAE, diffusion, or flow heads), and compliant low-level control that keeps tool contact safe. Interactive correction and RL fine-tuning then address the distribution shift and performance ceiling inherent in learning from a finite set of expert demonstrations.

**Related Topics**

- Action chunking and generative policy heads (CVAE, diffusion, flow matching)
- Interactive imitation learning (DAgger, human-gated interventions)
- Impedance and admittance control for contact-rich tool tasks
- Force/torque and tactile sensing for tool-held manipulation
- Tool-tip calibration and in-hand tool pose estimation
- Learning from human video and robot-free demonstration devices
- Reinforcement learning fine-tuning of cloned policies
- Vision-language-action models for manipulation
- Haptic and bilateral teleoperation systems
- Tool changers and tool-aware end-effector design