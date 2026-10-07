## Imitation Learning Approaches


Imitation learning (IL), also called learning from demonstration (LfD) or apprenticeship learning, trains a policy from examples of desired behavior instead of from a hand-designed reward or an explicit model. For Autonomous Mobile Robots (AMRs), demonstrations may come from a human teleoperating the robot, a human driving a manual vehicle, a classical planner (DWA, TEB, MPPI), or an expert algorithm with privileged information in simulation. IL is used to learn local navigation policies, visual navigation, social navigation behaviors, docking and manipulation-assisted maneuvers, and to warm-start reinforcement learning (RL).

### Problem Formulation

An expert produces a dataset of demonstrations:

$$\mathcal{D} = \{(o_t, a_t^*)\}_{t=1}^{N}$$

where $o_t$ is the observation (LiDAR scan, image, goal, velocity) and $a_t^*$ is the expert action (for example, a velocity command $(v, \omega)$). The learner finds a policy $\pi_\theta(a \mid o)$ that reproduces expert behavior. The general objective minimizes a divergence between learner and expert behavior:

$$\theta^* = \arg\min_\theta \; \mathbb{E}_{o \sim d}\left[\ell\big(\pi_\theta(o),\, a^*\big)\right]$$

The critical question is which state distribution $d$ the loss is measured on: the expert's distribution (behavior cloning) or the learner's own distribution (interactive and adversarial methods).

**Key Points**

- **Advantages**: no reward engineering, efficient use of existing driving logs, safer initial behavior than random RL exploration, natural encoding of human preferences (social norms, comfort).
- **Limitations**: performance is bounded by demonstration quality and coverage, covariate shift causes compounding errors, and rare or unsafe situations are seldom demonstrated.
- IL and RL are complementary. IL provides a strong initialization; RL improves beyond the demonstrator.

### Taxonomy of Approaches

```mermaid
flowchart TD
    IL[Imitation Learning] --> BC[Behavior Cloning<br/>supervised, offline]
    IL --> INT[Interactive IL<br/>DAgger, HG-DAgger, DART]
    IL --> IRL[Inverse RL<br/>recover reward]
    IL --> ADV[Adversarial IL<br/>GAIL, AIRL]
    IL --> OBS[Imitation from Observation<br/>state-only, no actions]
    IL --> GEN[Generative Policies<br/>diffusion, transformers, VAEs]
    IL --> OFF[Offline RL + IL Hybrids<br/>BCQ, CQL, IQL]
    BC --> BC1[Deterministic regression]
    BC --> BC2[Stochastic / mixture density]
    IRL --> IRL1[Max-Entropy IRL]
    IRL --> IRL2[Deep IRL]
    ADV --> ADV1[GAIL]
    ADV --> ADV2[AIRL]
```

| Approach | Needs Expert Actions | Needs Environment Interaction | Needs Expert Queries | Recovers Reward |
| --- | --- | --- | --- | --- |
| Behavior cloning | Yes | No | No | No |
| DAgger and variants | Yes | Yes | Yes (online) | No |
| Inverse RL | Trajectories | Yes (inner RL loop) | No | Yes |
| GAIL | Yes | Yes | No | Implicit |
| AIRL | Yes | Yes | No | Yes (transferable) |
| Imitation from observation | No (states only) | Usually yes | No | Sometimes |
| Offline RL with demos | Yes | No | No | Uses given reward |

### Behavior Cloning (BC)

Behavior cloning treats IL as supervised learning. For continuous velocity commands, the standard loss is mean squared error (or Huber loss):

$$\mathcal{L}_{BC}(\theta) = \frac{1}{N}\sum_{i=1}^{N}\left\lVert \pi_\theta(o_i) - a_i^* \right\rVert^2$$

For discrete actions, use cross-entropy. For multimodal expert behavior (passing an obstacle on the left or the right), use a stochastic head:

- **Mixture Density Network (MDN)**: outputs a Gaussian mixture over actions.
- **Discretization plus classification**: bin actions and predict a categorical distribution.
- **Conditional VAE** or **diffusion policy**: sample actions from a learned generative model.

Plain MSE regression averages the modes of a multimodal expert and can produce an action that goes straight into the obstacle between two valid avoidance choices.

#### The Covariate Shift Problem

Small policy errors take the robot into states the expert never visited, where the policy is less accurate, so errors compound. For a policy with per-step error $\epsilon$ on the expert distribution over horizon $T$, the classical analysis shows the expected cost gap can grow quadratically:

$$J(\pi_\theta) - J(\pi^*) \le \mathcal{O}(T^2 \epsilon)$$

whereas interactive methods such as DAgger reduce this to linear in $T$: $\mathcal{O}(T\epsilon)$ under standard assumptions.

```mermaid
flowchart LR
    A[Expert trajectory<br/>stays on nominal path] --> B[Train BC policy]
    B --> C[Deploy: small error<br/>drifts off nominal path]
    C --> D[Unseen states<br/>no training data]
    D --> E[Larger errors<br/>compounding drift]
    E --> F[Collision / failure]
```

#### Practical Mitigations for BC

| Technique | Purpose |
| --- | --- |
| Data augmentation with recovery data | Add off-nominal states with corrective actions (for example, side-camera views with steering offsets) |
| Noise injection during demonstration (DART) | Perturb the expert's actions while recording clean labels so corrective behavior appears in data |
| Action chunking | Predict short sequences of future actions to reduce compounding error and jitter |
| Frame stacking or recurrent memory | Handle partial observability |
| Large, diverse datasets | Broaden state coverage |
| Ensemble or uncertainty estimation | Detect when the policy leaves the training distribution |

**Example**

A behavior cloning pipeline in PyTorch that learns a local planner from logged LiDAR, goal, and velocity-command data. The dataset format (NumPy arrays) and hyperparameters are illustrative.

```python
import numpy as np
import torch
import torch.nn as nn
from torch.utils.data import Dataset, DataLoader, random_split

class DemoDataset(Dataset):
    """Each sample: scan (N_beams,), vec = [goal_dist, goal_bearing, v, w], action = [v_cmd, w_cmd]."""
    def __init__(self, path):
        d = np.load(path)
        self.scan = torch.tensor(d["scan"], dtype=torch.float32)      # normalized 0..1
        self.vec = torch.tensor(d["vec"], dtype=torch.float32)
        self.act = torch.tensor(d["act"], dtype=torch.float32)

    def __len__(self):
        return len(self.act)

    def __getitem__(self, i):
        return self.scan[i], self.vec[i], self.act[i]

class BCPolicy(nn.Module):
    def __init__(self, n_beams=36, act_dim=2):
        super().__init__()
        self.net = nn.Sequential(
            nn.Linear(n_beams + 4, 256), nn.ReLU(),
            nn.Linear(256, 256), nn.ReLU(),
            nn.Linear(256, act_dim),
        )

    def forward(self, scan, vec):
        return self.net(torch.cat([scan, vec], dim=-1))

def train_bc(path, epochs=50, bs=256, lr=1e-3):
    device = "cuda" if torch.cuda.is_available() else "cpu"
    ds = DemoDataset(path)
    n_val = int(0.15 * len(ds))
    # NOTE: for real data, split by episode/session, not randomly by sample
    train_ds, val_ds = random_split(ds, [len(ds) - n_val, n_val])
    tl = DataLoader(train_ds, bs, shuffle=True, drop_last=True)
    vl = DataLoader(val_ds, bs)

    model = BCPolicy().to(device)
    opt = torch.optim.AdamW(model.parameters(), lr=lr, weight_decay=1e-4)
    sched = torch.optim.lr_scheduler.CosineAnnealingLR(opt, T_max=epochs)
    loss_fn = nn.SmoothL1Loss()

    for ep in range(epochs):
        model.train()
        for s, v, a in tl:
            s, v, a = s.to(device), v.to(device), a.to(device)
            # Noise augmentation on observations improves robustness
            s = (s + 0.01 * torch.randn_like(s)).clamp(0, 1)
            loss = loss_fn(model(s, v), a)
            opt.zero_grad(set_to_none=True)
            loss.backward()
            opt.step()
        sched.step()

        model.eval()
        with torch.no_grad():
            vloss = np.mean([loss_fn(model(s.to(device), v.to(device)), a.to(device)).item()
                             for s, v, a in vl])
        print(f"epoch {ep+1:02d}  train {loss.item():.4f}  val {vloss:.4f}")

    torch.save(model.state_dict(), "bc_policy.pt")

if __name__ == "__main__":
    train_bc("demos.npz")
```

**Output**

Representative console output (values illustrative; actual values depend on data):

```text
epoch 01  train 0.0412  val 0.0388
epoch 25  train 0.0107  val 0.0131
epoch 50  train 0.0079  val 0.0122
```

Low validation loss on offline data does not guarantee good closed-loop performance because of covariate shift. Always evaluate in closed loop (simulation or on-robot).

### Interactive Imitation Learning

#### DAgger (Dataset Aggregation)

DAgger trains on the learner's own state distribution while using the expert to label states.

1. Initialize dataset $\mathcal{D}$ with expert demonstrations and train $\pi_1$.
2. At iteration $i$, roll out a mixture policy $\pi_i^{mix} = \beta_i \pi^* + (1-\beta_i)\pi_i$.
3. Query the expert for the correct action at every visited state.
4. Aggregate: $\mathcal{D} \leftarrow \mathcal{D} \cup \{(o, \pi^*(o))\}$.
5. Retrain the policy on the aggregated dataset.

```mermaid
flowchart TD
    A[Initial expert demos] --> B[Train policy pi_i]
    B --> C[Roll out pi_i in environment]
    C --> D[Expert labels visited states]
    D --> E[Aggregate into dataset D]
    E --> B
    B --> F{Converged / budget reached?}
    F -->|yes| G[Deploy final policy]
```

**Example**

```python
import numpy as np

def dagger(env, expert, policy, train_fn, iterations=10, episodes_per_iter=20,
           beta0=1.0, beta_decay=0.5, max_steps=400):
    """
    env:      Gymnasium-style environment
    expert:   callable(obs, env) -> action (may use privileged information)
    policy:   object with .predict(obs) -> action
    train_fn: callable(policy, obs_array, act_array) -> None (supervised fit)
    """
    obs_buf, act_buf = [], []

    # Iteration 0: pure expert demonstrations
    for _ in range(episodes_per_iter):
        obs, _ = env.reset()
        for _ in range(max_steps):
            a = expert(obs, env)
            obs_buf.append(obs); act_buf.append(a)
            obs, _, term, trunc, _ = env.step(a)
            if term or trunc:
                break
    train_fn(policy, np.array(obs_buf), np.array(act_buf))

    beta = beta0
    for it in range(1, iterations + 1):
        beta *= beta_decay
        for _ in range(episodes_per_iter):
            obs, _ = env.reset()
            for _ in range(max_steps):
                a_exp = expert(obs, env)
                # Store the EXPERT label for the state the learner visited
                obs_buf.append(obs); act_buf.append(a_exp)
                # Execute a mixture: expert with prob beta, otherwise the learner
                a_exec = a_exp if np.random.rand() < beta else policy.predict(obs)
                obs, _, term, trunc, _ = env.step(a_exec)
                if term or trunc:
                    break
        train_fn(policy, np.array(obs_buf), np.array(act_buf))
    return policy
```

DAgger requires an expert that can be queried at arbitrary states. In simulation this is usually a privileged planner. On real hardware, querying a human at states the learner chose can be impractical or unsafe.

#### Human-in-the-Loop Variants

| Method | Idea |
| --- | --- |
| HG-DAgger | Human supervisor takes over when the robot is about to fail; only takeover segments are labeled |
| EnsembleDAgger | Uses ensemble uncertainty to decide when to request expert help |
| SafeDAgger | A learned safety classifier predicts when the policy deviates from the expert and triggers takeover |
| ThriftyDAgger | Queries humans only in novel or risky states to reduce burden |
| Intervention-based learning (for example, HIL-SERL-style pipelines) | Human interventions become both labels and penalty signals |

For AMRs in production, intervention-based collection is attractive: fleet operators already take over when a robot struggles, and those takeover logs are valuable labeled data.

### Inverse Reinforcement Learning (IRL)

IRL infers the reward function that makes the expert appear (near-)optimal, and then derives a policy through RL or planning. The recovered reward is compact, interpretable, and transfers to new maps or conditions better than a cloned policy [Inference: transfer quality depends on feature design and demonstration diversity].

#### Feature-Matching View

Assume the reward is linear in features, $R(s) = w^\top \phi(s)$. The expected discounted feature counts of a policy are:

$$\mu(\pi) = \mathbb{E}_\pi\left[\sum_t \gamma^t \phi(s_t)\right]$$

The learner seeks a policy whose feature expectations match the expert's: $\mu(\pi) \approx \mu(\pi^*)$.

#### Maximum Entropy IRL

Among all reward functions consistent with the demonstrations, choose the trajectory distribution with maximum entropy. The probability of a trajectory $\tau$ is:

$$P(\tau \mid w) = \frac{1}{Z(w)}\exp\big(w^\top \phi(\tau)\big)$$

The gradient of the log-likelihood with respect to $w$ is the difference between expert and learner feature expectations:

$$\nabla_w \mathcal{L} = \mu(\pi^*) - \mathbb{E}_{\tau \sim P(\cdot \mid w)}\left[\phi(\tau)\right]$$

Extensions: Deep Maximum Entropy IRL (neural network reward), Guided Cost Learning (sample-based partition function estimate), and Bayesian IRL.

#### IRL for AMR Costmaps

A prominent AMR use is **learning navigation cost functions from demonstrations**. Instead of hand-tuning costmap weights, the system learns how much a human driver penalizes proximity to walls, floor type, marking lines, and people. Features can come from LiDAR, semantic segmentation, or geometry, and the learned cost map plugs directly into a classical planner (A*, Smac, MPPI), preserving planner interpretability.

```mermaid
flowchart LR
    D[Human driving demos] --> F[Feature extraction<br/>semantics, clearance, terrain]
    F --> IRL[MaxEnt IRL<br/>learn reward weights w]
    IRL --> C[Learned cost map]
    C --> P[Classical planner<br/>A*, Smac, MPPI]
    P --> R[Robot behavior]
    R -.compare feature counts.-> IRL
```

**Example**

A simplified MaxEnt-IRL weight update over a discretized grid, using soft value iteration:

```python
import numpy as np

def soft_value_iteration(reward, goal, gamma=0.99, iters=100):
    """reward: (H, W). Returns stochastic policy over 4 moves via soft (log-sum-exp) Bellman backups."""
    H, W = reward.shape
    moves = [(-1, 0), (1, 0), (0, -1), (0, 1)]
    V = np.full((H, W), -1e3)
    V[goal] = 0.0
    for _ in range(iters):
        Q = np.full((H, W, 4), -1e3)
        for k, (dy, dx) in enumerate(moves):
            shifted = np.full((H, W), -1e3)
            ys = slice(max(0, -dy), H - max(0, dy))
            yd = slice(max(0, dy), H - max(0, -dy))
            xs = slice(max(0, -dx), W - max(0, dx))
            xd = slice(max(0, dx), W - max(0, -dx))
            shifted[ys, xs] = V[yd, xd]
            Q[:, :, k] = reward + gamma * shifted
        m = Q.max(axis=2)
        V_new = m + np.log(np.exp(Q - m[..., None]).sum(axis=2))
        V_new[goal] = 0.0
        V = V_new
    policy = np.exp(Q - V[..., None])
    return policy / policy.sum(axis=2, keepdims=True)

def expected_state_visitation(policy, start, goal, horizon=60):
    H, W, _ = policy.shape
    moves = [(-1, 0), (1, 0), (0, -1), (0, 1)]
    d = np.zeros((H, W)); d[start] = 1.0
    total = d.copy()
    for _ in range(horizon):
        nd = np.zeros_like(d)
        for k, (dy, dx) in enumerate(moves):
            flow = d * policy[:, :, k]
            for y in range(H):
                for x in range(W):
                    ny, nx = y + dy, x + dx
                    if 0 <= ny < H and 0 <= nx < W:
                        nd[ny, nx] += flow[y, x]
        nd[goal] = 0.0                     # absorbing goal
        d = nd
        total += d
    return total

def maxent_irl_step(features, w, expert_visits, start, goal, lr=0.05):
    """features: (H, W, F). expert_visits: (H, W) state-visitation counts from demos."""
    reward = features @ w
    policy = soft_value_iteration(reward, goal)
    learner_visits = expected_state_visitation(policy, start, goal)
    grad = (features * (expert_visits - learner_visits)[..., None]).sum(axis=(0, 1))
    return w + lr * grad
```

This is a didactic sketch. Production implementations use continuous-space sampling (for example, Guided Cost Learning) or neural reward networks with GPU-accelerated dynamic programming.

### Adversarial Imitation Learning

#### GAIL (Generative Adversarial Imitation Learning)

GAIL trains a discriminator $D_\phi(s,a)$ to distinguish expert from learner state-action pairs, and uses the discriminator output as a reward for an RL algorithm (typically PPO, TRPO, or SAC). The minimax objective is:

$$\min_\pi \max_D \; \mathbb{E}_{\pi}\left[\log D(s,a)\right] + \mathbb{E}_{\pi^*}\left[\log(1 - D(s,a))\right] - \lambda H(\pi)$$

A commonly used surrogate reward is:

$$r(s,a) = -\log D(s,a)$$

(sign conventions differ between implementations; the learner is rewarded for being classified as expert).

```mermaid
flowchart LR
    E[Expert dataset] --> D[Discriminator D]
    P[Policy rollouts] --> D
    D --> R[Surrogate reward<br/>-log D]
    R --> RL[RL update<br/>PPO / SAC]
    RL --> P
```

Advantages: no explicit reward form, handles high-dimensional observations, no expert queries. Disadvantages: unstable adversarial training, sensitivity to hyperparameters, and high environment-interaction cost.

#### AIRL and Related

**AIRL (Adversarial Inverse RL)** structures the discriminator so that the learned reward is disentangled from environment dynamics, which improves transfer to changed dynamics. Others include VAIL (variational information bottleneck for the discriminator), DAC (off-policy, discriminator-actor-critic), and IQ-Learn (learns Q-functions directly, avoiding adversarial optimization).

### Imitation from Observation (IfO)

IfO learns from demonstrations that contain states or videos but no action labels, for example dashcam video, CCTV footage of forklift traffic, or human walking trajectories. Typical strategies:

- **Inverse dynamics model**: train $g(s_t, s_{t+1}) \rightarrow a_t$ on the robot's own data, then label observation-only demos with inferred actions and apply BC.
- **Adversarial state-only matching** (GAIfO, BCO): discriminator operates on state transitions $(s_t, s_{t+1})$.
- **Embodiment mapping**: when the demonstrator (a human) differs from the robot, learn a correspondence between embodiments [Inference: quality depends strongly on how similar viewpoint and kinematics are].

### Modern Generative and Sequence-Based Policies

| Method | Core Idea | Strength |
| --- | --- | --- |
| Diffusion Policy | Model the action distribution with a denoising diffusion process | Handles multimodality; produces smooth action sequences |
| ACT (Action Chunking with Transformers) | Transformer with CVAE predicts action chunks | Reduces compounding error |
| Decision Transformer | Condition on desired return, predict actions autoregressively | Uses reward-labeled logs |
| Behavior Transformer (BeT) | Discretize actions, transformer with residual offset | Multimodal, long-context |
| Vision-Language-Action (VLA) models | Large multimodal models mapping images and instructions to actions | Language-conditioned generalization; heavy compute |
| Navigation foundation models (for example, ViNT, NoMaD, GNM-style) | Large cross-embodiment datasets for visual navigation | Zero-shot goal-image navigation and fine-tuning [Inference: robustness in industrial settings requires site-specific validation] |

Diffusion-style policies are typically compute-heavy; deployment on embedded AMR hardware requires few-step samplers, distillation, or running at a reduced rate with a fast low-level controller.

### Hybrid Methods: Combining IL and RL

```mermaid
flowchart TD
    D[Demonstrations] --> BC[BC pretraining]
    BC --> INIT[Initialized policy]
    INIT --> RL[RL fine-tuning<br/>PPO / SAC]
    D --> RB[Demo replay buffer]
    RB --> RL
    D --> AUX[Auxiliary BC loss<br/>keeps policy near expert]
    AUX --> RL
    RL --> OUT[Improved policy]
```

| Strategy | Description |
| --- | --- |
| BC warm-start then RL | Reduces early collisions and speeds convergence |
| Demo-augmented replay (DDPGfD, RLPD) | Mix demonstrations with online experience in the replay buffer |
| BC regularization (TD3+BC, DAPG) | Add a BC term to the actor loss to prevent drift away from safe behavior |
| Offline RL with demonstrations (IQL, CQL, BCQ) | Learn from logged data with a reward, constrained to data support |
| Residual learning | Learn a correction on top of a classical controller or a cloned policy |

TD3+BC actor objective, where $\lambda$ normalizes the scale of the Q-term:

$$\pi = \arg\max_\pi \; \mathbb{E}_{(s,a)\sim\mathcal{D}}\left[\lambda Q(s,\pi(s)) - (\pi(s) - a)^2\right], \quad \lambda = \frac{\alpha}{\frac{1}{N}\sum |Q(s_i,a_i)|}$$

### Data Collection for AMR Imitation Learning

#### Demonstration Sources

| Source | Pros | Cons |
| --- | --- | --- |
| Human teleoperation (joystick, gamepad) | Captures human preferences; natural social behavior | Labor-intensive; operator skill varies |
| Manually driven vehicles with sensor rigs | Large volume | Embodiment and viewpoint gap |
| Classical planner as expert (DWA, TEB, MPPI) | Cheap, unlimited, consistent | Policy inherits planner limitations |
| Privileged simulation expert | Optimal labels using ground truth | Sim-to-real gap; needs student distillation |
| Fleet logs of autonomous operation with interventions | Real deployment distribution | Bias toward existing system behavior |
| Human video (walking trajectories, dashcam) | Very abundant | No action labels; IfO required |

#### Recording Requirements

- Synchronized timestamps across sensors, odometry, and commands.
- The exact command that was executed (after any smoothing or safety filter), plus the intent before filtering.
- Goal or route specification for every timestep (goal-conditioned policies).
- Metadata: operator ID, map, time of day, robot configuration, and success or failure labels.
- Rare-event coverage: near-collisions, narrow doors, crowds, recoveries from stuck situations.

#### Quality Control

- Filter failed or low-quality demonstrations (collisions, excessive dithering).
- Remove idle segments where the operator is stationary and the robot state is unchanged.
- Rebalance the dataset: straight-line driving is typically overrepresented compared with turns and avoidance maneuvers.
- Split by episode, site, or date rather than randomly by frame, since adjacent frames are nearly identical and random splits leak information.

### Observation and Action Design

| Aspect | Guidance |
| --- | --- |
| Observation frame | Robot-centric; goal expressed in polar form or as a local waypoint |
| Modality | LiDAR and occupancy transfer better between environments than raw RGB |
| History | Stack the last few frames or use recurrent/transformer memory to resolve ambiguity |
| Goal conditioning | Provide a local goal from a global planner so the policy handles route-following, not just reactive driving |
| Action space | Velocity commands $(v,\omega)$ or short waypoints for a low-level controller |
| Normalization | Scale ranges and velocities, clip outliers |
| Latency | Include the delay between observation and actuation in the training data alignment |

Waypoint-based action spaces are more embodiment-agnostic than raw velocities and are easier to transfer between robots with different dynamics.

### Evaluation

#### Offline Metrics

- Action prediction error (MSE, MAE) on held-out episodes.
- Negative log-likelihood for stochastic policies.
- Trajectory deviation from the expert (Average and Final Displacement Error).

#### Closed-Loop Metrics

| Metric | Meaning |
| --- | --- |
| Success rate | Reaches goal without collision or intervention |
| Collision and near-miss rate | Safety indicator |
| Intervention rate | Takeovers per kilometer or per hour |
| Mean distance between interventions | Fleet-level robustness signal |
| Path efficiency (SPL) | Success weighted by path length |
| Smoothness | Jerk and angular velocity variation |
| Social compliance | Personal-space violations, passing side conventions |
| Expert similarity | Distance in state-visitation or trajectory distribution |

Success weighted by Path Length:

$$\text{SPL} = \frac{1}{N}\sum_{i=1}^{N} S_i \frac{\ell_i}{\max(p_i, \ell_i)}$$

**Evaluation guidance**

- Offline loss correlates only loosely with closed-loop performance, so always include closed-loop testing.
- Evaluate on held-out maps, lighting conditions, and crowd densities.
- Report results across multiple random seeds.
- Compare against classical baselines (Nav2 DWB, MPPI, TEB) under identical scenarios.

### ROS 2 Data Pipeline and Deployment

Demonstrations are typically logged as ROS 2 bags (`rosbag2`) and converted to training datasets.

**Example**

```python
import numpy as np
from rosbags.highlevel import AnyReader
from pathlib import Path

def bag_to_dataset(bag_dir, out_path, n_beams=36, max_range=5.0, dt=0.1):
    """Extract (scan, goal/vel vector, cmd_vel) tuples at a fixed rate from a ROS 2 bag."""
    scans, vecs, acts = [], [], []
    last = {"scan": None, "odom": None, "goal": None, "cmd": None}
    next_t = None

    with AnyReader([Path(bag_dir)]) as reader:
        conns = [c for c in reader.connections
                 if c.topic in ("/scan", "/odom", "/local_goal", "/cmd_vel")]
        for conn, t, raw in reader.messages(connections=conns):
            msg = reader.deserialize(raw, conn.msgtype)
            key = {"/scan": "scan", "/odom": "odom",
                   "/local_goal": "goal", "/cmd_vel": "cmd"}[conn.topic]
            last[key] = msg
            t_s = t * 1e-9
            if next_t is None:
                next_t = t_s
            if t_s >= next_t and all(v is not None for v in last.values()):
                next_t += dt
                r = np.nan_to_num(np.array(last["scan"].ranges, np.float32),
                                  posinf=max_range, neginf=0.0)
                r = np.clip(r, 0, max_range) / max_range
                r = r[:: max(1, len(r) // n_beams)][:n_beams]
                gx = last["goal"].pose.position.x
                gy = last["goal"].pose.position.y
                vec = [min(np.hypot(gx, gy) / 8.0, 1.0), np.arctan2(gy, gx) / np.pi,
                       last["odom"].twist.twist.linear.x,
                       last["odom"].twist.twist.angular.z]
                scans.append(r); vecs.append(vec)
                acts.append([last["cmd"].linear.x, last["cmd"].angular.z])

    np.savez(out_path, scan=np.array(scans), vec=np.array(vecs, np.float32),
             act=np.array(acts, np.float32))
```

Points to verify in a real implementation: the `/local_goal` topic must be expressed in the robot frame, the scan length must be at least `n_beams`, and topic names and message types vary between robot platforms. The `rosbags` library API may change across versions.

At deployment, the trained model is exported (ONNX or TorchScript) and run in a ROS 2 node or Nav2 controller plugin, using the same preprocessing as training. Publish to an intermediate command topic and pass through Nav2's velocity smoother and Collision Monitor before the base controller.

### Safety and Reliability

Cloned policies inherit demonstrator flaws and offer no formal guarantees. Common protective measures:

- **Independent safety layer**: certified safety laser scanners and safety-rated controllers retain authority to stop (relevant standards include ISO 3691-4 and ISO 13849; applicability depends on jurisdiction and application).
- **Safety filters**: velocity limiting based on stopping distance, Control Barrier Functions, or short-horizon collision checks applied to policy output.
- **Uncertainty-triggered fallback**: use ensemble disagreement or predicted variance to hand control to a classical planner when confidence is low.
- **Out-of-distribution detection** on observation embeddings.
- **Action limiting**: clip velocity, acceleration, and jerk downstream of the policy.
- **Shadow mode**: run the learned policy in parallel to production control and compare commands before enabling authority.
- **Traceability**: version demonstration datasets, filtering rules, model checkpoints, and evaluation reports together.

### Failure Modes and Mitigations

| Failure Mode | Cause | Mitigation |
| --- | --- | --- |
| Compounding drift | Covariate shift | DAgger variants, DART noise injection, recovery data |
| Averaged multimodal actions | MSE regression on multimodal expert | Mixture density heads, diffusion policies, discretized actions |
| Causal confusion | Policy latches onto spurious cues (for example, previous action correlates with next action) | Remove or noise previous-action input; interventional or causal regularization |
| Copycat/inertia problem | History input lets the policy just repeat last command | Limit history, dropout on history features |
| Poor rare-event handling | Few demonstrations of hard cases | Targeted collection, oversampling, synthetic scenarios |
| Demonstrator inconsistency | Multiple operators with different styles | Operator conditioning, filtering, style tokens |
| Embodiment gap | Human or different-robot demonstrations | Waypoint action space, inverse dynamics, kinematic retargeting |
| Reward misspecification in IRL | Insufficient features | Richer features, deep reward networks, diverse demos |
| Adversarial training instability (GAIL) | Discriminator overpowering policy | Gradient penalty, spectral normalization, off-policy variants |
| Latency mismatch | Delay between observation and command not modeled | Align timestamps; inject delay during training |
| Unsafe actions | No constraint awareness | Safety filter, constrained execution, fallback controller |

Behavior may vary with robot platform, demonstrator, sensor suite, and data volume.

### Method Selection Guide

| Situation | Recommended Starting Point |
| --- | --- |
| Large logged dataset, no environment access | Behavior cloning with augmentation, ensembles, action chunking |
| Simulator with a privileged expert available | DAgger with teacher-student distillation |
| Want interpretable, planner-compatible behavior | Maximum entropy IRL for cost learning |
| Multimodal expert behavior (left/right passing) | Diffusion policy, MDN, or discretized-action transformer |
| Fleet with human interventions | HG-DAgger or intervention-based fine-tuning |
| Demonstrations without action labels | Inverse dynamics model plus BC, or GAIfO |
| Need to exceed demonstrator performance | BC warm-start plus RL fine-tuning, or offline RL |
| Cross-robot or cross-site transfer | Waypoint action space, navigation foundation model fine-tuning |

### Design Checklist

1. Define the task, robot kinematics, sensor suite, and the class of environments.
2. Choose the demonstration source and plan coverage of rare, hard, and recovery situations.
3. Record synchronized, timestamped data including executed and intended commands.
4. Clean, rebalance, and split by episode or site.
5. Select the policy class (deterministic MLP, stochastic MDN, diffusion, transformer) based on multimodality and latency.
6. Train with augmentation and observation noise; monitor offline metrics.
7. Evaluate in closed loop in simulation, then in shadow mode on hardware.
8. Apply interactive correction (DAgger or intervention learning) to close the distribution gap.
9. Optionally fine-tune with RL or offline RL to exceed the demonstrator.
10. Wrap with safety filters, fallback control, and independent protective sensing.
11. Roll out in stages and continually harvest interventions as new training data.

### Conclusion

**Conclusion**

Imitation learning offers AMRs a practical route to learned navigation and interaction behaviors without hand-crafted rewards. Behavior cloning is the simplest and most data-efficient starting point but suffers from covariate shift; interactive methods such as DAgger and human-gated variants address this by training on the learner's own state distribution. Inverse RL recovers interpretable rewards or costmaps that combine well with classical planners, while adversarial and generative approaches (GAIL, diffusion policies, transformer-based policies) handle richer behaviors at higher training and compute cost. The most reliable deployments combine imitation with reinforcement learning fine-tuning, diverse and well-curated demonstration data, rigorous closed-loop evaluation, and a layered safety architecture that keeps certified protective sensing independent of the learned policy.

**Related Topics**

- Reinforcement learning for navigation
- Offline reinforcement learning from fleet logs
- Diffusion policies and action chunking
- Inverse reinforcement learning for costmap learning
- Learning from human interventions (HG-DAgger, ThriftyDAgger)
- Visual navigation foundation models (ViNT, NoMaD, GNM-style)
- Teacher-student (privileged) distillation
- Social navigation and pedestrian behavior modeling
- Uncertainty estimation and out-of-distribution detection for policies
- Safe learning: control barrier functions and safety filters
- Sim-to-real transfer and domain randomization
- Nav2 controller plugins and the Collision Monitor