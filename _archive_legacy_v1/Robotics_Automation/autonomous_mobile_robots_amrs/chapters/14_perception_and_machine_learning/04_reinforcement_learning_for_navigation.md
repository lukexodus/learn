## Reinforcement Learning for Navigation


Reinforcement learning (RL) trains a navigation policy through trial and error: an agent interacts with an environment, receives scalar rewards, and adjusts its behavior to maximize cumulative reward. For Autonomous Mobile Robots (AMRs), RL is used to learn local planners, collision-avoidance controllers, crowd-aware navigation behaviors, exploration strategies, and multi-robot coordination policies. Instead of hand-tuning cost functions and controller parameters, the designer specifies a reward and lets optimization discover the behavior. The approach is powerful in dynamic, interactive scenes, but it introduces challenges in sample efficiency, sim-to-real transfer, safety, and verification.

### Problem Formulation

Navigation is modeled as a Markov Decision Process (MDP) $(\mathcal{S}, \mathcal{A}, P, R, \gamma)$:

- $\mathcal{S}$: state space
- $\mathcal{A}$: action space
- $P(s' \mid s, a)$: transition dynamics
- $R(s, a, s')$: reward function
- $\gamma \in [0,1)$: discount factor

The objective is to find a policy $\pi_\theta(a \mid s)$ that maximizes expected discounted return:

$$J(\theta) = \mathbb{E}_{\tau \sim \pi_\theta}\left[\sum_{t=0}^{T} \gamma^t r_t\right]$$

Real robots rarely observe the full state (occluded people, sensor noise, limited field of view), so navigation is more accurately a Partially Observable MDP (POMDP). Practical solutions provide the policy with observation history, frame stacking, or a recurrent memory (LSTM, GRU, or transformer).

**Key Points**

- **Policy** $\pi$: maps observations to actions.
- **Value function** $V^\pi(s) = \mathbb{E}_\pi\left[\sum_t \gamma^t r_t \mid s_0 = s\right]$ estimates expected return.
- **Action-value function** $Q^\pi(s,a)$ estimates return after taking action $a$ in state $s$.
- **Advantage** $A^\pi(s,a) = Q^\pi(s,a) - V^\pi(s)$ measures how much better an action is than average.
- RL policies commonly serve as the **local planner/controller**, while a classical global planner supplies waypoints.

### Where RL Fits in the Navigation Stack

```mermaid
flowchart LR
    MAP[Map / Localization] --> GP[Global Planner<br/>A* / Dijkstra / Smac]
    GP --> WP[Waypoint / Local Goal]
    LID[LiDAR / Depth] --> OBS[Observation Builder]
    ODOM[Odometry / Velocity] --> OBS
    WP --> OBS
    OBS --> POL[RL Policy Network]
    POL --> ACT[Action<br/>v, omega]
    ACT --> SAFE[Safety Filter<br/>velocity limits, collision check]
    SAFE --> BASE[Base Controller]
    LID --> SCAN[Certified Safety Scanner]
    SCAN --> STOP[Protective Stop]
```

Three common integration patterns:

| Pattern | Description | Trade-off |
| --- | --- | --- |
| End-to-end | Sensors directly to velocity commands | Simple pipeline; least interpretable |
| Learned local planner | Global path from classical planner, RL handles local avoidance | Most common; retains classical guarantees for routing |
| Learned parameter tuning | RL adjusts parameters of a classical planner (e.g., DWA, TEB weights) | Easier to verify; limited behavior novelty |

A further pattern, **residual RL**, adds a learned correction on top of a classical controller output, which typically improves sample efficiency and keeps baseline behavior as a fallback.

### State and Observation Design

| Component | Typical Content | Notes |
| --- | --- | --- |
| Range data | Downsampled LiDAR (e.g., 36 to 360 beams), often stacked over 3 to 4 frames | Clip and normalize ranges |
| Goal | Relative goal in robot frame $(d, \theta)$ | Polar form aids generalization |
| Robot state | Current linear and angular velocity | Enables smooth control |
| Dynamic agents | Relative position and velocity of nearby people or robots | Needed for crowd navigation |
| Visual input | RGB, depth, or semantic maps | Higher-dimensional; needs encoder |
| Local map | Egocentric occupancy grid crop | Translation-invariant CNN input |
| Previous action | Last command | Helps smoothness |

Design principles:

- Express observations in the **robot-centric frame** to promote generalization across maps.
- **Normalize** inputs (range divided by max range, angles to $[-\pi, \pi]$ or as sine/cosine pairs).
- Keep the observation compatible between simulation and the real sensor (same field of view, range clipping, noise model, update rate).

### Action Space

| Type | Example | Notes |
| --- | --- | --- |
| Continuous velocity | $(v, \omega)$ bounded to robot limits | Common with PPO, SAC, TD3 |
| Discrete primitives | forward, left, right, stop | Simple; can produce jerky motion |
| Discretized velocity grid | Set of $(v, \omega)$ pairs | Suits DQN-style methods |
| Wheel commands | Left and right wheel velocities | Differential drive |
| Waypoint or subgoal | Next position for a low-level controller | Higher-level, smoother |
| Holonomic velocity | $(v_x, v_y, \omega)$ | Omnidirectional and mecanum bases |

Apply action limits, rate limiting, and acceleration bounds outside the policy so that learned commands cannot exceed the mechanical or safety envelope.

### Reward Design

Reward shaping determines behavior. A typical composite navigation reward:

$$r_t = r_{goal} + r_{progress} + r_{collision} + r_{proximity} + r_{smooth} + r_{time}$$

| Term | Purpose | Example |
| --- | --- | --- |
| Goal reward | Success signal | $+R_g$ when within tolerance of goal |
| Progress | Dense guidance | $k_p\,(d_{t-1} - d_t)$ |
| Collision penalty | Discourage collisions | $-R_c$ and episode termination |
| Proximity penalty | Keep clearance | $-k_s \max(0, d_{safe} - d_{obs})$ |
| Smoothness | Penalize jerky commands | $-k_a \lVert a_t - a_{t-1} \rVert^2$ |
| Time penalty | Discourage dithering | small constant negative per step |
| Social term | Respect personal space | penalty inside a radius around people |

**Example**

```python
import numpy as np

def compute_reward(prev_dist, dist, min_obs_dist, collided, reached,
                   action, prev_action,
                   goal_bonus=20.0, collision_penalty=-25.0,
                   k_progress=2.5, d_safe=0.5, k_safe=1.0,
                   k_smooth=0.05, step_cost=-0.01):
    if reached:
        return goal_bonus, True
    if collided:
        return collision_penalty, True

    r = k_progress * (prev_dist - dist)                    # progress toward goal
    r += -k_safe * max(0.0, d_safe - min_obs_dist)         # clearance shaping
    r += -k_smooth * float(np.sum((action - prev_action) ** 2))
    r += step_cost
    return r, False
```

Reward pitfalls:

- **Reward hacking**: the policy exploits unintended shortcuts (spinning in place to collect small positive terms, hugging obstacles just outside the penalty radius).
- **Sparse rewards**: goal-only rewards make learning slow; progress shaping or curricula help.
- **Conflicting terms**: excessive safety penalties can produce timid or frozen robots; insufficient penalties produce aggressive ones.
- Prefer **potential-based shaping** when possible, since it preserves the optimal policy:

$$F(s, s') = \gamma\,\Phi(s') - \Phi(s)$$

### Algorithm Families

```mermaid
flowchart TD
    RL[Reinforcement Learning] --> MF[Model-Free]
    RL --> MB[Model-Based]
    RL --> IL[Imitation-Augmented]
    MF --> VB[Value-Based<br/>DQN, Double DQN, Rainbow]
    MF --> PG[Policy Gradient<br/>REINFORCE, TRPO, PPO]
    MF --> AC[Actor-Critic Off-Policy<br/>DDPG, TD3, SAC]
    MB --> WM[Learned World Model<br/>Dreamer, MBPO]
    MB --> MPC[Learned Dynamics + MPC]
    IL --> BC[Behavior Cloning Init]
    IL --> IRL[Inverse RL / GAIL]
    IL --> OFF[Offline RL<br/>CQL, IQL]
```

| Algorithm | Type | Action Space | Notes for Navigation |
| --- | --- | --- | --- |
| DQN / Double DQN | Value-based, off-policy | Discrete | Simple baseline; discrete primitives |
| PPO | Policy gradient, on-policy | Both | Stable, widely used with massively parallel simulation |
| A2C / A3C | Actor-critic, on-policy | Both | Earlier baselines |
| DDPG | Actor-critic, off-policy | Continuous | Sensitive to hyperparameters |
| TD3 | Actor-critic, off-policy | Continuous | Reduces value overestimation |
| SAC | Actor-critic, off-policy | Continuous | Sample efficient; entropy-regularized exploration |
| Dreamer / model-based | Learned world model | Both | High sample efficiency; model error risk |
| CQL / IQL | Offline RL | Both | Learns from logged robot data without new interaction |

#### PPO in Brief

PPO optimizes a clipped surrogate objective that restricts how far the policy moves per update:

$$L^{CLIP}(\theta) = \mathbb{E}_t\left[\min\left(\rho_t(\theta) \hat{A}_t,\; \text{clip}(\rho_t(\theta), 1-\epsilon, 1+\epsilon)\hat{A}_t\right)\right], \quad \rho_t(\theta) = \frac{\pi_\theta(a_t \mid s_t)}{\pi_{\theta_{old}}(a_t \mid s_t)}$$

Advantages are commonly estimated with Generalized Advantage Estimation (GAE):

$$\hat{A}_t = \sum_{l=0}^{\infty} (\gamma\lambda)^l \delta_{t+l}, \quad \delta_t = r_t + \gamma V(s_{t+1}) - V(s_t)$$

#### SAC in Brief

SAC maximizes return plus policy entropy, which encourages exploration and robustness:

$$J(\pi) = \sum_t \mathbb{E}\left[r_t + \alpha\,\mathcal{H}(\pi(\cdot \mid s_t))\right]$$

where $\alpha$ is the temperature (often tuned automatically).

### Network Architectures

- **MLP** for low-dimensional observations (downsampled scan, goal, velocity).
- **1D CNN** over LiDAR ranges to exploit angular structure.
- **2D CNN** over occupancy grids, depth, or semantic images.
- **Recurrent layers (LSTM/GRU)** for partial observability and memory of occluded obstacles.
- **Attention / graph networks** (e.g., attention over nearby agents) for crowd navigation, handling a variable number of agents.
- **Transformers** for sequence modeling of trajectories and multimodal inputs.

**Example**

A PyTorch actor-critic that fuses a LiDAR scan encoder with goal and velocity features:

```python
import torch
import torch.nn as nn

class NavActorCritic(nn.Module):
    def __init__(self, n_beams=90, act_dim=2):
        super().__init__()
        self.scan_enc = nn.Sequential(
            nn.Conv1d(1, 16, kernel_size=5, stride=2, padding=2), nn.ReLU(),
            nn.Conv1d(16, 32, kernel_size=3, stride=2, padding=1), nn.ReLU(),
            nn.AdaptiveAvgPool1d(8), nn.Flatten(),          # -> 32 * 8 = 256
        )
        self.vec_enc = nn.Sequential(nn.Linear(4, 64), nn.ReLU())   # goal(2) + vel(2)
        self.trunk = nn.Sequential(nn.Linear(256 + 64, 256), nn.ReLU(),
                                   nn.Linear(256, 128), nn.ReLU())
        self.mu = nn.Linear(128, act_dim)
        self.log_std = nn.Parameter(torch.full((act_dim,), -0.5))
        self.value = nn.Linear(128, 1)

    def forward(self, scan, vec):
        z = torch.cat([self.scan_enc(scan.unsqueeze(1)), self.vec_enc(vec)], dim=-1)
        h = self.trunk(z)
        return self.mu(h), self.log_std.exp().expand_as(self.mu(h)), self.value(h)

    def act(self, scan, vec):
        mu, std, v = self(scan, vec)
        dist = torch.distributions.Normal(mu, std)
        a = dist.sample()
        return torch.tanh(a), dist.log_prob(a).sum(-1), v.squeeze(-1)
```

Note: when applying `tanh` squashing, an exact log-probability requires the change-of-variables correction; the snippet above omits it for brevity.

### Simulation Environments and Training Infrastructure

| Tool | Strength |
| --- | --- |
| Gymnasium (successor of OpenAI Gym) | Standard environment API |
| Stable-Baselines3 | Reliable PPO, SAC, TD3, DQN implementations |
| RLlib (Ray) | Distributed training |
| CleanRL | Single-file, readable implementations |
| NVIDIA Isaac Sim / Isaac Lab | GPU-parallel physics and sensors, many parallel environments |
| Gazebo (Ignition/Harmonic) | ROS-native simulation |
| Webots, Unity ML-Agents | Alternative simulators |
| PyBullet, MuJoCo, Habitat | Lightweight physics and photo-realistic indoor navigation |
| CrowdNav-style simulators | Pedestrian interaction using ORCA or social force models |

Massively parallel GPU simulation can train navigation policies in minutes to hours, whereas CPU-bound simulation may take days [Inference: actual speedups depend on scene complexity and hardware].

**Example**

A minimal Gymnasium environment skeleton for 2D goal navigation, followed by PPO training with Stable-Baselines3:

```python
import numpy as np
import gymnasium as gym
from gymnasium import spaces

class SimpleNavEnv(gym.Env):
    def __init__(self, n_beams=36, max_range=5.0, dt=0.1):
        super().__init__()
        self.n_beams, self.max_range, self.dt = n_beams, max_range, dt
        self.observation_space = spaces.Box(-1.0, 1.0, shape=(n_beams + 4,), dtype=np.float32)
        self.action_space = spaces.Box(np.array([0.0, -1.0], np.float32),
                                       np.array([1.0, 1.0], np.float32))
        self.obstacles = None

    def reset(self, seed=None, options=None):
        super().reset(seed=seed)
        self.pose = np.array([0.0, 0.0, 0.0])                       # x, y, yaw
        self.goal = self.np_random.uniform(-4, 4, size=2)
        self.obstacles = self.np_random.uniform(-4, 4, size=(6, 2))  # circular, r=0.3
        self.prev_dist = np.linalg.norm(self.goal - self.pose[:2])
        self.prev_act = np.zeros(2)
        self.steps = 0
        return self._obs(), {}

    def _scan(self):
        # Simplified ray casting against circular obstacles
        angles = self.pose[2] + np.linspace(-np.pi, np.pi, self.n_beams, endpoint=False)
        ranges = np.full(self.n_beams, self.max_range)
        for i, a in enumerate(angles):
            d = np.array([np.cos(a), np.sin(a)])
            for c in self.obstacles:
                oc = c - self.pose[:2]
                proj = oc @ d
                if proj <= 0:
                    continue
                perp2 = oc @ oc - proj ** 2
                if perp2 < 0.09:
                    hit = proj - np.sqrt(0.09 - perp2)
                    ranges[i] = min(ranges[i], max(hit, 0.0))
        return ranges

    def _obs(self):
        rel = self.goal - self.pose[:2]
        dist = np.linalg.norm(rel)
        bearing = np.arctan2(rel[1], rel[0]) - self.pose[2]
        bearing = (bearing + np.pi) % (2 * np.pi) - np.pi
        scan = self._scan() / self.max_range
        vec = np.array([min(dist / 8.0, 1.0), bearing / np.pi,
                        self.prev_act[0], self.prev_act[1]], np.float32)
        return np.concatenate([scan, vec]).astype(np.float32)

    def step(self, action):
        v, w = float(action[0]), float(action[1]) * 1.5
        self.pose[2] += w * self.dt
        self.pose[0] += v * np.cos(self.pose[2]) * self.dt
        self.pose[1] += v * np.sin(self.pose[2]) * self.dt
        dist = np.linalg.norm(self.goal - self.pose[:2])
        min_obs = np.min(np.linalg.norm(self.obstacles - self.pose[:2], axis=1)) - 0.3
        collided, reached = min_obs < 0.0, dist < 0.3
        reward = 2.5 * (self.prev_dist - dist) - 0.01
        reward -= 1.0 * max(0.0, 0.5 - min_obs)
        reward -= 0.05 * np.sum((action - self.prev_act) ** 2)
        if reached: reward += 20.0
        if collided: reward -= 25.0
        self.prev_dist, self.prev_act = dist, np.array(action)
        self.steps += 1
        truncated = self.steps >= 400
        return self._obs(), float(reward), reached or collided, truncated, {}

if __name__ == "__main__":
    from stable_baselines3 import PPO
    from stable_baselines3.common.env_util import make_vec_env
    env = make_vec_env(SimpleNavEnv, n_envs=8)
    model = PPO("MlpPolicy", env, n_steps=512, batch_size=256, learning_rate=3e-4,
                gamma=0.99, gae_lambda=0.95, clip_range=0.2, ent_coef=0.005, verbose=1)
    model.learn(total_timesteps=1_000_000)
    model.save("nav_ppo")
```

**Output**

Representative Stable-Baselines3 log lines (values illustrative; results vary with seeds and settings):

```text
| rollout/ep_len_mean     | 142      |
| rollout/ep_rew_mean     | 14.8     |
| time/total_timesteps    | 1000448  |
```

### Training Techniques

#### Curriculum Learning

Start with easy tasks and increase difficulty as success rate improves: short distances, empty space, few static obstacles, dynamic obstacles, narrow corridors, crowds.

```mermaid
flowchart LR
    S1[Stage 1<br/>Empty room, near goals] --> S2[Stage 2<br/>Static obstacles]
    S2 --> S3[Stage 3<br/>Narrow corridors, doors]
    S3 --> S4[Stage 4<br/>Dynamic obstacles]
    S4 --> S5[Stage 5<br/>Crowds, multi-robot]
    S1 -.advance when success > threshold.-> S2
```

#### Imitation Learning Warm-Start

Pretrain the policy via behavior cloning from a classical planner (DWA, TEB, MPC) or teleoperation demonstrations, then fine-tune with RL. This reduces early collisions and speeds convergence. Related methods: DAgger, GAIL, and inverse RL.

#### Privileged Learning (Teacher-Student)

A teacher policy trains with privileged information available only in simulation (exact obstacle positions, ground-truth velocities). A student policy, restricted to realistic onboard observations, is then trained to imitate the teacher. This is effective for camera-based navigation.

#### Exploration

Entropy bonuses (SAC, PPO), curiosity-driven intrinsic rewards (ICM, RND), and randomized start/goal sampling improve coverage.

#### Hyperparameters That Commonly Matter

| Parameter | Effect |
| --- | --- |
| Discount $\gamma$ | Horizon; too low produces short-sighted behavior |
| Learning rate | Stability |
| Rollout length / batch size | Variance and throughput |
| Entropy coefficient | Exploration vs. determinism |
| Reward scale | Interacts with value normalization |
| Number of parallel environments | Data diversity and throughput |
| Observation normalization | Often critical |

### Social and Crowd Navigation

In human environments, the policy must be socially compliant, not merely collision-free.

- **CADRL, SA-CADRL, LSTM-RL, SARL, RGL** are representative methods that model interactions among agents, often using attention or graph structures.
- **Behavior models** for simulated pedestrians: social force, ORCA (Optimal Reciprocal Collision Avoidance), and learned trajectory predictors.
- **Rewards** may include penalties for entering personal space, cutting across a person's path, or sudden motion near people.
- **Prediction integration**: the policy may consume predicted trajectories of nearby agents.

The freezing robot problem appears when uncertainty inflates the perceived unsafe region until no action seems safe; counter it with interaction-aware modeling and reward design that values cooperative progress.

### Multi-Robot Reinforcement Learning

| Approach | Description |
| --- | --- |
| Decentralized execution | Each AMR runs the same policy on local observations |
| Centralized Training, Decentralized Execution (CTDE) | Shared critic during training, local actors at deployment (MADDPG, MAPPO, QMIX) |
| Parameter sharing | One policy shared among homogeneous robots |
| Communication learning | Agents learn messages (CommNet, TarMAC) |

Multi-robot settings introduce non-stationarity (other agents' policies change during training), credit assignment, and deadlock in narrow passages. Learned policies for warehouse traffic are often combined with a classical multi-agent path finding (MAPF) layer [Inference: hybrid architectures are common because they preserve completeness guarantees].

### Sim-to-Real Transfer

The performance gap between simulation and hardware ("reality gap") is a central obstacle.

| Technique | Purpose |
| --- | --- |
| Domain randomization | Randomize friction, mass, latency, sensor noise, obstacle shapes, lighting |
| Realistic sensor models | Beam dropouts, glass/reflective behavior, motion distortion |
| Actuation modeling | Motor delay, acceleration limits, wheel slip |
| Latency injection | Match control loop and communication delays |
| System identification | Fit simulator parameters to measured robot behavior |
| Observation abstraction | Use LiDAR or semantic/occupancy inputs, which transfer better than raw RGB |
| Domain adaptation | Image translation or feature alignment for visual policies |
| Real-world fine-tuning | Limited on-robot training with safety supervision |

```mermaid
flowchart TD
    A[Build Simulator<br/>robot, sensors, worlds] --> B[Randomize<br/>dynamics, noise, layouts, latency]
    B --> C[Train Policy<br/>parallel environments]
    C --> D[Sim Evaluation<br/>held-out worlds]
    D --> E[Hardware-in-the-Loop / Shadow Testing]
    E --> F[Supervised Real-World Trials<br/>safety filter active]
    F --> G{Meets metrics?}
    G -->|yes| H[Staged Fleet Rollout]
    G -->|no| I[Identify Gap<br/>adjust randomization / data]
    I --> B
```

### Safety and Verification

Learned policies have no inherent guarantees, so practical deployments wrap them in protective layers.

- **Independent safety layer**: certified safety laser scanners and safety-rated controllers retain authority to stop (relevant standards include ISO 3691-4 and ISO 13849 for industrial vehicles; applicability depends on jurisdiction and application).
- **Safety filters / shielding**: project policy actions onto a safe set, for example using Control Barrier Functions (CBFs), velocity obstacles, or a short-horizon collision check. For a barrier function $h(x) \ge 0$ defining the safe set, a filter finds the action closest to the policy output that satisfies:

$$\dot{h}(x,u) + \alpha\,h(x) \ge 0$$

- **Constrained RL**: formulate as a Constrained MDP that maximizes return subject to a cost budget:

$$\max_\pi J_R(\pi) \quad \text{s.t.} \quad J_C(\pi) \le d$$

Methods include Lagrangian approaches (PPO-Lagrangian), CPO, and safety-critic architectures.

- **Action limiting**: bound velocity, acceleration, and jerk downstream of the policy.
- **Runtime monitors**: watchdogs for latency, observation range checks, and out-of-distribution detection on inputs.
- **Fallback controller**: on anomaly, hand control to a classical planner or stop.

**Example**

A simple velocity-limiting safety filter based on the nearest obstacle distance and stopping distance:

```python
import numpy as np

def safety_filter(v_cmd, w_cmd, min_front_dist, a_max=0.8, latency=0.15,
                  d_margin=0.3, v_max=1.0):
    """Cap forward speed so the robot can stop before the nearest frontal obstacle."""
    free = max(min_front_dist - d_margin, 0.0)
    # Solve v*latency + v^2/(2*a_max) <= free for v
    disc = (latency * a_max) ** 2 + 2.0 * a_max * free
    v_safe = -latency * a_max + np.sqrt(disc)
    v_out = float(np.clip(v_cmd, 0.0, min(v_safe, v_max)))
    return v_out, w_cmd
```

### Evaluation Metrics

| Metric | Definition |
| --- | --- |
| Success rate | Fraction of episodes reaching the goal without collision |
| Collision rate | Fraction of episodes ending in collision |
| Timeout rate | Fraction failing to reach goal in time |
| Navigation time | Mean time to goal (successful episodes) |
| Path efficiency (SPL) | Success weighted by Path Length |
| Minimum clearance | Closest distance to obstacles or people |
| Smoothness | Mean jerk or angular velocity variation |
| Personal-space violations | Time spent inside a human-comfort radius |

Success weighted by Path Length:

$$\text{SPL} = \frac{1}{N}\sum_{i=1}^{N} S_i \frac{\ell_i}{\max(p_i, \ell_i)}$$

where $S_i$ is success, $\ell_i$ is shortest path length, and $p_i$ is the length actually traveled.

Evaluation guidance:

- Use **held-out maps and scenarios**, not the training set.
- Report results over multiple **random seeds**, as RL results vary substantially between runs.
- Test **robustness** to sensor noise, latency, and unseen layouts.
- Compare against **classical baselines** (DWA, TEB, MPPI, Nav2 controllers) under identical conditions.

### ROS 2 and Nav2 Integration

Common approach: train in simulation, export to ONNX or TorchScript, and run inference in a ROS 2 node that replaces or supplements the local controller.

**Example**

```python
import rclpy
import numpy as np
import onnxruntime as ort
from rclpy.node import Node
from sensor_msgs.msg import LaserScan
from nav_msgs.msg import Odometry
from geometry_msgs.msg import Twist, PoseStamped

class RLController(Node):
    def __init__(self):
        super().__init__("rl_local_controller")
        self.sess = ort.InferenceSession("nav_policy.onnx",
                                         providers=["CPUExecutionProvider"])
        self.scan, self.odom, self.goal = None, None, None
        self.create_subscription(LaserScan, "/scan", lambda m: setattr(self, "scan", m), 1)
        self.create_subscription(Odometry, "/odom", lambda m: setattr(self, "odom", m), 1)
        self.create_subscription(PoseStamped, "/local_goal",
                                 lambda m: setattr(self, "goal", m), 1)
        self.pub = self.create_publisher(Twist, "/cmd_vel_raw", 1)
        self.create_timer(0.1, self.step)      # 10 Hz control loop

    def build_obs(self):
        ranges = np.nan_to_num(np.array(self.scan.ranges, np.float32),
                               posinf=5.0, neginf=0.0)
        ranges = np.clip(ranges, 0.0, 5.0) / 5.0
        ranges = ranges[:: max(1, len(ranges) // 36)][:36]      # downsample to 36 beams
        gx, gy = self.goal.pose.position.x, self.goal.pose.position.y   # robot frame
        dist = np.hypot(gx, gy)
        bearing = np.arctan2(gy, gx)
        v = self.odom.twist.twist.linear.x
        w = self.odom.twist.twist.angular.z
        vec = np.array([min(dist / 8.0, 1.0), bearing / np.pi, v, w], np.float32)
        return np.concatenate([ranges, vec])[None].astype(np.float32)

    def step(self):
        if self.scan is None or self.odom is None or self.goal is None:
            return
        obs = self.build_obs()
        action = self.sess.run(None, {"obs": obs})[0][0]
        cmd = Twist()
        cmd.linear.x = float(np.clip(action[0], 0.0, 1.0))
        cmd.angular.z = float(np.clip(action[1], -1.0, 1.0)) * 1.5
        self.pub.publish(cmd)          # routed through a velocity smoother / safety filter

def main():
    rclpy.init()
    rclpy.spin(RLController())

if __name__ == "__main__":
    main()
```

Integration notes:

- Publish to an intermediate topic (`/cmd_vel_raw`) and pass commands through Nav2's `velocity_smoother` and a collision monitor (Nav2 `collision_monitor`) before the base.
- Nav2 supports custom controller plugins (`nav2_core::Controller`, C++); a production version of the above would typically be implemented as a plugin so it participates in the behavior tree, recovery behaviors, and progress checkers.
- Ensure observation preprocessing (beam count, ordering, range clipping, frame conventions) matches training exactly; mismatches are a leading cause of real-world failure.
- Verify the ONNX input name (`obs` here) matches the exported model.

### Deployment Considerations

- **Inference latency** must fit the control loop period (commonly 10 to 30 Hz); small MLP and 1D CNN policies run comfortably on embedded CPUs, while visual policies may need GPU or NPU acceleration.
- **Determinism**: use the deterministic (mean) action at deployment rather than sampling.
- **Quantization and pruning** for constrained hardware; validate behavior after conversion.
- **Version control** of policy, reward, simulator, and dataset for traceability.
- **Staged rollout**: simulation, hardware-in-the-loop, shadow mode, restricted-area trial, full deployment.
- **Monitoring**: track success rate, near-miss frequency, intervention rate, and policy-output statistics; log anomalies for retraining.

### Comparison With Classical Navigation

| Aspect | Classical (DWA, TEB, MPPI, Nav2 controllers) | RL-Based |
| --- | --- | --- |
| Interpretability | High | Low to moderate |
| Verifiability | Easier to analyze | Harder; relies on testing and shields |
| Tuning effort | Manual parameter tuning | Reward design and training |
| Dynamic/crowded scenes | Often reactive and conservative | Can learn anticipatory, cooperative behavior |
| Generalization | Predictable within model assumptions | Depends on training distribution |
| Compute at runtime | Optimization or sampling each step | Single forward pass (often cheap) |
| Data/simulation need | Low | High |
| Guarantees | Some (e.g., completeness of planners, stability of controllers) | Generally none without additional structure |

Practical systems frequently combine both: classical global planning and safety envelopes with a learned local policy.

### Common Failure Modes and Mitigations

| Failure Mode | Cause | Mitigation |
| --- | --- | --- |
| Oscillation / dithering | Weak smoothness terms, noisy observations | Action-rate penalty, frame stacking, output filtering |
| Getting stuck in local minima (dead ends, U-shaped obstacles) | Purely reactive policy | Global waypoints, memory (recurrent), exploration |
| Collisions with unseen obstacle types | Narrow training distribution | Diverse obstacle randomization, safety filter |
| Freezing in crowds | Overly conservative safety terms | Interaction-aware modeling, reward balance |
| Reward hacking | Exploitable reward shaping | Audit behaviors, potential-based shaping, adversarial testing |
| Sim-to-real collapse | Sensor, latency, or dynamics mismatch | Domain randomization, system identification, latency modeling |
| Training instability | Poor hyperparameters or reward scale | Normalize observations and returns, tune learning rate, multiple seeds |
| Catastrophic forgetting during fine-tuning | Distribution shift | Replay of earlier scenarios, curriculum mixing |
| Unbounded or unsafe actions | Lack of limits | Action clipping and downstream safety filter |

Behavior may vary with the robot platform, simulator fidelity, and training configuration.

### Design Checklist

1. Define the navigation task, robot kinematics, and sensor suite precisely.
2. Decide the integration pattern (learned local planner with classical global planner is the usual starting point).
3. Design observations in the robot frame, matching real sensor characteristics.
4. Choose a bounded action space aligned with actuator limits.
5. Build a composite reward with progress, safety, and smoothness terms; audit for hacking.
6. Select an algorithm (PPO or SAC as robust defaults) and train in parallel simulation.
7. Apply a curriculum and, if available, imitation warm-start.
8. Randomize domain parameters and inject sensor noise and latency.
9. Evaluate on held-out scenarios against classical baselines, over multiple seeds.
10. Wrap the policy with a safety filter, fallback controller, and independent safety scanner.
11. Deploy in stages with monitoring and a data loop for retraining.

### Conclusion

**Conclusion**

Reinforcement learning enables AMRs to acquire navigation behaviors that are difficult to hand-engineer, especially anticipatory and socially aware avoidance in dynamic scenes. Its success depends on disciplined problem formulation (observation, action, reward), scalable simulation, a curriculum, and thorough sim-to-real engineering. Because learned policies lack formal guarantees, they are best deployed as one component within a layered architecture that includes classical planning, safety filters, and certified protective sensing, together with rigorous evaluation and continuous monitoring.

**Related Topics**

- Imitation learning and behavior cloning for navigation
- Offline reinforcement learning from fleet logs
- Model-based RL and learned world models
- Constrained and safe reinforcement learning (CMDP, CBFs)
- Social navigation and pedestrian trajectory prediction
- Multi-agent reinforcement learning and MAPF hybrids
- Sim-to-real transfer and domain randomization
- Visual navigation and end-to-end perception-to-control policies
- Nav2 controller plugins and the Collision Monitor
- Model predictive path integral (MPPI) control as a classical comparison
- Deep learning for obstacle classification
- Semantic segmentation for traversability