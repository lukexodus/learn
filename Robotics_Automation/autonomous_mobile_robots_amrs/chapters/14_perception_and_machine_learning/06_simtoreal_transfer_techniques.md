## Sim-to-Real Transfer Techniques


Sim-to-real transfer is the set of methods used to make perception models and control policies trained (or validated) in simulation perform reliably on physical Autonomous Mobile Robots (AMRs). Simulation offers unlimited, automatically labeled, safe, and parallelizable data, but every simulator differs from reality in physics, sensing, appearance, and environment structure. That difference is called the **reality gap**. Sim-to-real techniques either shrink the gap (higher-fidelity simulation, system identification), make the learned model tolerant of it (domain randomization, robust training), or adapt the model using limited real data (domain adaptation, fine-tuning).

### Sources of the Reality Gap

| Gap Category | Examples in AMR Systems |
| --- | --- |
| Visual appearance | Textures, lighting, shadows, reflections, motion blur, lens distortion, rolling shutter, exposure changes |
| Sensor noise and artifacts | LiDAR dropouts on dark or glossy surfaces, multipath returns, depth-camera holes, IMU bias and drift, encoder slip |
| Dynamics | Wheel slip, floor friction, payload-dependent mass and inertia, motor delay, acceleration limits, caster behavior |
| Latency and timing | Sensor-to-command delay, variable inference time, message jitter, control-loop rate mismatch |
| Environment structure | Clutter distribution, layout variety, dynamic agents' behavior, doors, glass, ramps |
| Human behavior | Real pedestrians are less predictable than scripted or ORCA-driven agents |
| Calibration | Camera intrinsics, sensor extrinsics, and odometry scale differ between simulated and real robots |

**Key Points**

- The gap is multi-dimensional: a policy may transfer well in dynamics but fail because of a LiDAR noise mismatch.
- Perception models usually suffer from **appearance and noise gaps**, while control policies usually suffer from **dynamics, latency, and observation-distribution gaps**.
- Abstracting inputs (for example, using range scans, occupancy grids, or semantic maps rather than raw RGB) is one of the most effective and cheapest ways to reduce the gap.

### Sim-to-Real Workflow

```mermaid
flowchart TD
    A[Characterize Real Robot<br/>sensors, dynamics, latency] --> B[Build / Calibrate Simulator<br/>system identification]
    B --> C[Define Randomization Ranges<br/>visual, physical, sensor, layout]
    C --> D[Train in Simulation<br/>parallel environments, curriculum]
    D --> E[Sim Evaluation<br/>held-out worlds and seeds]
    E --> F[Hardware-in-the-Loop / Replay Tests]
    F --> G[Shadow Mode on Robot<br/>no control authority]
    G --> H[Supervised Real Trials<br/>safety filter active]
    H --> I{Metrics acceptable?}
    I -->|yes| J[Staged Fleet Rollout]
    I -->|no| K[Diagnose Gap<br/>per-module error analysis]
    K --> B
    K --> C
```

### Strategy Overview

```mermaid
flowchart LR
    S2R[Sim-to-Real Strategies] --> R[Reduce the Gap]
    S2R --> T[Tolerate the Gap]
    S2R --> A[Adapt Across the Gap]
    R --> R1[System identification]
    R --> R2[High-fidelity sensor models]
    R --> R3[Real-to-sim scene reconstruction]
    R --> R4[Residual / learned simulators]
    T --> T1[Domain randomization]
    T --> T2[Robust and adversarial training]
    T --> T3[Observation abstraction]
    T --> T4[Privileged teacher-student]
    A --> A1[Domain adaptation and image translation]
    A --> A2[Real-world fine-tuning]
    A --> A3[Test-time adaptation]
    A --> A4[Meta-learning / adaptive policies]
```

### System Identification and Simulator Calibration

System identification estimates simulator parameters from real robot measurements so that simulated behavior matches reality.

**Parameters commonly identified for AMRs**

- Wheel radius and effective track width (odometry scale)
- Maximum velocity and acceleration, including asymmetry between speeding up and braking
- First-order motor and controller lag
- Friction coefficients and slip behavior for each floor type
- Mass, center of mass, and inertia with different payloads
- Sensor mounting poses, noise standard deviations, and update rates
- End-to-end latency from sensor timestamp to actuation

A first-order velocity response model is a practical starting point:

$$\dot{v}(t) = \frac{1}{\tau}\left(v_{cmd}(t - t_d) - v(t)\right)$$

where $\tau$ is the actuator time constant and $t_d$ is the pure transport delay.

The identification objective minimizes the discrepancy between real and simulated trajectories under the same commands:

$$\phi^* = \arg\min_{\phi} \sum_{i=1}^{M} \left\lVert x^{real}_i - x^{sim}_i(\phi) \right\rVert^2$$

where $\phi$ are simulator parameters and $x_i$ are logged states.

**Example**

Fitting a first-order lag and delay to logged velocity-command step responses using SciPy:

```python
import numpy as np
from scipy.optimize import least_squares

def simulate_velocity(v_cmd, dt, tau, delay_s):
    """Discrete first-order lag with pure delay. v_cmd: (T,) array."""
    n_delay = int(round(delay_s / dt))
    v = np.zeros_like(v_cmd)
    for k in range(1, len(v_cmd)):
        u = v_cmd[k - 1 - n_delay] if k - 1 - n_delay >= 0 else 0.0
        alpha = dt / (tau + dt)
        v[k] = v[k - 1] + alpha * (u - v[k - 1])
    return v

def fit_actuator(v_cmd, v_meas, dt):
    def residual(p):
        tau, delay = p
        return simulate_velocity(v_cmd, dt, tau, delay) - v_meas
    res = least_squares(residual, x0=[0.2, 0.1], bounds=([0.01, 0.0], [2.0, 0.6]))
    return res.x    # tau, delay

# Synthetic demonstration standing in for real logs
dt = 0.02
t = np.arange(0, 10, dt)
v_cmd = np.where((t % 4) < 2, 0.8, 0.0)
v_meas = simulate_velocity(v_cmd, dt, tau=0.35, delay_s=0.12) + np.random.normal(0, 0.005, len(t))
tau_hat, delay_hat = fit_actuator(v_cmd, v_meas, dt)
print(f"tau = {tau_hat:.3f} s, delay = {delay_hat:.3f} s")
```

**Output**

Representative output (values vary with noise and random seed):

```text
tau = 0.351 s, delay = 0.120 s
```

Simulation frameworks differ in how they represent actuator dynamics, so the identified parameters should be mapped into the specific simulator's motor or controller model.

### Domain Randomization (DR)

Domain randomization trains across a wide distribution of simulator parameters so that the real world looks like just another sample from that distribution. Formally, the policy maximizes expected return over a parameter distribution $p(\xi)$:

$$J(\theta) = \mathbb{E}_{\xi \sim p(\xi)}\,\mathbb{E}_{\tau \sim \pi_\theta, \xi}\left[\sum_{t} \gamma^t r_t\right]$$

where $\xi$ collects randomized parameters (dynamics, sensors, visuals, layouts).

#### Randomization Categories

| Category | Randomized Quantities | Typical Range Guidance |
| --- | --- | --- |
| Visual | Textures, lighting direction and intensity, color, camera exposure, background clutter, lens flare, distractor objects | Wide; realism is not required |
| Sensor noise | LiDAR range noise, beam dropout probability, depth holes, IMU bias, odometry scale error | Centered on measured real values, extended by a margin |
| Dynamics | Friction, mass, payload, motor gains, max acceleration, wheel radius | Around identified values, plus or minus a margin |
| Latency | Observation and action delay, jitter | Include measured worst case |
| Geometry | Corridor width, obstacle size, shape, and density, door locations | Cover deployment sites and beyond |
| Dynamic agents | Pedestrian speed, avoidance style, reaction delay, group size | Mix cooperative and non-cooperative agents |
| Calibration | Sensor extrinsic offsets (small rotations and translations) | Match calibration tolerance |

#### Automatic Domain Randomization (ADR) and Adaptive Ranges

Fixed ranges are guessed by hand. ADR expands ranges automatically when the policy achieves a performance threshold, forming a curriculum of increasing difficulty. Other approaches include **SimOpt / BayesSim**-style methods that adjust randomization distributions using real-world data so that simulated trajectories match observed ones [Inference: effectiveness depends on data volume and simulator flexibility].

#### Practical Cautions

- Excessive randomization produces overly conservative policies or prevents learning; randomize progressively.
- Randomize parameters **per episode** for dynamics, and **per step** for sensor noise.
- Keep the real robot's parameters inside the randomization support; verify by measurement.

**Example**

A Gymnasium wrapper that applies dynamics, latency, and sensor randomization for a velocity-controlled AMR:

```python
import numpy as np
import gymnasium as gym
from collections import deque

class DomainRandomizationWrapper(gym.Wrapper):
    """
    Assumes the base env exposes settable attributes:
      env.unwrapped.actuator_tau, env.unwrapped.friction, env.unwrapped.max_accel
    and an observation whose first n_beams entries are normalized LiDAR ranges.
    """
    def __init__(self, env, n_beams=36, max_delay_steps=3):
        super().__init__(env)
        self.n_beams = n_beams
        self.max_delay_steps = max_delay_steps
        self.act_queue = deque()

    def reset(self, **kwargs):
        u = self.env.unwrapped
        rng = self.unwrapped.np_random
        # Per-episode dynamics randomization
        u.actuator_tau = rng.uniform(0.15, 0.6)
        u.friction = rng.uniform(0.6, 1.2)
        u.max_accel = rng.uniform(0.6, 1.4)
        # Per-episode sensor characteristics
        self.range_noise_std = rng.uniform(0.002, 0.03)
        self.dropout_prob = rng.uniform(0.0, 0.05)
        self.range_scale_err = rng.uniform(0.98, 1.02)
        # Per-episode action delay
        self.delay = int(rng.integers(0, self.max_delay_steps + 1))
        self.act_queue = deque([np.zeros(self.action_space.shape, np.float32)] * self.delay)
        obs, info = self.env.reset(**kwargs)
        return self._perturb(obs), info

    def step(self, action):
        self.act_queue.append(np.asarray(action, np.float32))
        delayed = self.act_queue.popleft()
        obs, r, term, trunc, info = self.env.step(delayed)
        return self._perturb(obs), r, term, trunc, info

    def _perturb(self, obs):
        obs = obs.copy()
        rng = self.unwrapped.np_random
        scan = obs[: self.n_beams] * self.range_scale_err
        scan += rng.normal(0.0, self.range_noise_std, self.n_beams)
        drop = rng.random(self.n_beams) < self.dropout_prob
        scan[drop] = 1.0                       # dropped return read as max range
        obs[: self.n_beams] = np.clip(scan, 0.0, 1.0)
        return obs
```

The attribute names above (`actuator_tau`, `friction`, `max_accel`) are placeholders; a real environment must apply them to the underlying physics engine.

### Visual Domain Randomization and Photorealism for Perception

For camera-based models (segmentation, obstacle classification, detection), two complementary directions exist:

| Direction | Idea | Tooling Examples |
| --- | --- | --- |
| Structured domain randomization | Randomize object placements, textures, lighting, and camera pose in physically plausible scenes | NVIDIA Isaac Sim with Replicator, Unity Perception, BlenderProc |
| Photorealistic rendering | Ray-traced, physically based materials and lighting to lower the appearance gap | Isaac Sim (RTX), Unreal Engine, Blender Cycles |
| Hybrid | Realistic base scenes plus randomized nuisance factors | Commonly used in practice |

Recommended practice: train on a **mix** of synthetic and a small amount of real labeled data, because even a modest real fraction often gives larger gains than more synthetic data [Inference: the ratio that works best depends on task and domain gap].

Camera-specific effects to model: lens distortion and vignetting, sensor noise (shot and read noise), auto-exposure, white balance shifts, motion blur, rolling shutter, compression artifacts, and lens contamination.

### Observation Abstraction and Modality Choice

| Input Modality | Transfer Behavior |
| --- | --- |
| 2D LiDAR range vector | Transfers well; the main issues are noise, dropout, and beam layout |
| 3D LiDAR / point cloud | Transfers reasonably; differences in intensity and multipath |
| Occupancy grid / BEV map | Very robust; abstracts away sensor appearance |
| Depth images | Moderate; sim depth is too clean unless noise and holes are modeled |
| Semantic segmentation maps | Good if the segmentation module is separately validated on real data |
| Raw RGB | Hardest; requires strong randomization, adaptation, or real data |

A modular design frequently transfers better than an end-to-end pixel-to-command network: a perception module trained and validated on real data outputs an abstract representation (occupancy, semantics, tracked objects), and a control policy trained in simulation consumes that representation. Simulated training then uses the **perception module's noise model** instead of raw pixels.

### Privileged Teacher-Student Learning

```mermaid
flowchart LR
    subgraph Sim[Simulation Only]
        PI[Privileged State<br/>exact obstacle poses, friction, ground-truth velocities] --> TE[Teacher Policy<br/>trained with RL]
    end
    TE --> ACT[Teacher Actions]
    OBS[Realistic Onboard Observations<br/>noisy LiDAR, images, history] --> ST[Student Policy]
    ACT --> LOSS[Imitation Loss<br/>DAgger-style]
    ST --> LOSS
    ST --> DEP[Deploy on Robot]
```

The teacher receives information unavailable on the real robot, so it learns efficiently. The student is trained (typically with DAgger-style interactive imitation) using only onboard-realistic observations, often with a history encoder that implicitly infers hidden factors such as friction or payload. This pattern underlies many successful legged and wheeled sim-to-real systems, and it is adaptable to AMR navigation.

### Adaptive Policies and Latent System Identification

Instead of one static robust policy, an adaptive policy infers environment properties online from recent history:

1. An **environment encoder** $\mu(e)$ maps ground-truth physical parameters $e$ (friction, mass, delay) to a latent vector $z$ during training in simulation.
2. An **adaptation module** $\phi$ learns to predict $z$ from the recent history of observations and actions: $\hat{z}_t = \phi(o_{t-k:t}, a_{t-k:t})$.
3. The base policy acts on $(o_t, \hat{z}_t)$.

This approach (known as Rapid Motor Adaptation, RMA) lets the robot adapt to a new floor or payload within seconds without gradient updates on hardware [Inference: adaptation quality depends on how well training randomization covers real conditions]. Related approaches include meta-learning (MAML-style) and recurrent policies trained across randomized dynamics.

### Domain Adaptation and Image Translation

When randomization alone leaves a visible gap, adaptation aligns simulated and real distributions.

| Technique | Description | Data Needed |
| --- | --- | --- |
| Pixel-level translation (CycleGAN, CUT, diffusion-based translation) | Translate sim images to look real, or real images to look simulated | Unpaired sim and real images |
| Feature-level alignment (DANN, CORAL, MMD) | Learn domain-invariant features with a domain classifier or distribution-matching loss | Unlabeled real images |
| Self-training with pseudo-labels | Predict labels on real images, retrain on confident ones | Unlabeled real images |
| Test-time adaptation (for example, batch-norm statistics updates, entropy minimization) | Update normalization or a subset of parameters online | Streaming real inputs |
| Fine-tuning | Continue training on a small labeled real set | Labeled real data |

Domain-adversarial training (DANN) adds a domain classifier connected through a gradient reversal layer. The combined objective is:

$$\mathcal{L} = \mathcal{L}_{task}(\text{sim labels}) - \lambda\,\mathcal{L}_{domain}$$

**Example**

A gradient-reversal layer and a domain-adversarial segmentation-feature head in PyTorch:

```python
import torch
import torch.nn as nn
from torch.autograd import Function

class GradReverse(Function):
    @staticmethod
    def forward(ctx, x, lam):
        ctx.lam = lam
        return x.view_as(x)

    @staticmethod
    def backward(ctx, grad_output):
        return -ctx.lam * grad_output, None

def grad_reverse(x, lam=1.0):
    return GradReverse.apply(x, lam)

class DomainClassifier(nn.Module):
    def __init__(self, in_ch=256):
        super().__init__()
        self.net = nn.Sequential(
            nn.AdaptiveAvgPool2d(1), nn.Flatten(),
            nn.Linear(in_ch, 128), nn.ReLU(),
            nn.Linear(128, 1),                # logit: 0 = sim, 1 = real
        )

    def forward(self, feats, lam):
        return self.net(grad_reverse(feats, lam))

def train_step(encoder, task_head, dom_clf, sim_batch, real_batch, opt, lam):
    """sim_batch: (img, label); real_batch: (img,) unlabeled."""
    bce = nn.BCEWithLogitsLoss()
    ce = nn.CrossEntropyLoss(ignore_index=255)

    f_sim = encoder(sim_batch[0])
    f_real = encoder(real_batch[0])
    task_loss = ce(task_head(f_sim), sim_batch[1])

    d_sim = dom_clf(f_sim, lam)
    d_real = dom_clf(f_real, lam)
    dom_loss = bce(d_sim, torch.zeros_like(d_sim)) + bce(d_real, torch.ones_like(d_real))

    loss = task_loss + dom_loss             # gradient reversal handles the adversarial sign
    opt.zero_grad(set_to_none=True)
    loss.backward()
    opt.step()
    return task_loss.item(), dom_loss.item()
```

In practice, the reversal coefficient `lam` is usually ramped from 0 to 1 during training, and the domain classifier should be monitored to avoid instability.

### Real-to-Sim: Scene Reconstruction and Digital Twins

Bringing reality into simulation reduces the layout gap.

- **LiDAR/SLAM maps to simulation worlds**: convert occupancy maps to meshes and place them in the simulator.
- **Photogrammetry, NeRF, and 3D Gaussian Splatting**: reconstruct photorealistic site models from images for camera simulation [Inference: fidelity of novel-view rendering degrades away from captured viewpoints].
- **CAD and BIM import**: build simulated worlds from facility drawings (USD, URDF, SDF formats).
- **Replay of logged data**: feed recorded sensor streams (`rosbag2`) through the stack to test perception and planning regressions without physics simulation.
- **Digital twin**: a maintained simulation of a specific facility, updated from fleet data, used for testing changes before deployment.

### Learned and Residual Simulators

When physics-based models are inadequate (for example, wheel-floor interaction on varied surfaces), learn the difference:

$$x_{t+1} = f_{sim}(x_t, u_t) + g_\psi(x_t, u_t)$$

where $g_\psi$ is a neural network trained on real transition data to correct the residual error. This is often called a **residual dynamics model** or "sim-to-real gap model." It can be used inside the simulator to train policies on corrected dynamics, or inside model predictive control [Inference: the residual is only reliable inside the range of states covered by the real data].

**Example**

```python
import torch
import torch.nn as nn

class ResidualDynamics(nn.Module):
    """Predicts correction to simulator next-state given state and action."""
    def __init__(self, state_dim=5, act_dim=2, hidden=128):
        super().__init__()
        self.net = nn.Sequential(
            nn.Linear(state_dim + act_dim, hidden), nn.ReLU(),
            nn.Linear(hidden, hidden), nn.ReLU(),
            nn.Linear(hidden, state_dim),
        )

    def forward(self, x, u):
        return self.net(torch.cat([x, u], dim=-1))

def fit_residual(model, sim_step_fn, real_x, real_u, real_x_next, epochs=200, lr=1e-3):
    """sim_step_fn(x, u) -> x_next_sim (batched torch function). Learn real - sim."""
    opt = torch.optim.Adam(model.parameters(), lr=lr)
    with torch.no_grad():
        x_sim = sim_step_fn(real_x, real_u)
    target = real_x_next - x_sim
    for _ in range(epochs):
        loss = nn.functional.mse_loss(model(real_x, real_u), target)
        opt.zero_grad(set_to_none=True)
        loss.backward()
        opt.step()
    return model
```

### Robust and Adversarial Training

| Technique | Purpose |
| --- | --- |
| Adversarial perturbation of dynamics (for example, RARL: robust adversarial RL) | An adversary applies disturbances so the protagonist learns robust behavior |
| Worst-case or CVaR objectives | Optimize the lower tail of performance across randomized environments |
| Observation noise and dropout | Robustness to sensor faults |
| Action noise | Robustness to actuator imperfection |
| Ensembles of dynamics or policies | Capture model uncertainty |

A CVaR objective at level $\alpha$ focuses on the worst $\alpha$ fraction of outcomes:

$$\text{CVaR}_\alpha(R) = \mathbb{E}\left[R \mid R \le \text{VaR}_\alpha(R)\right]$$

Robustness training typically trades some nominal performance for a better worst case.

### Simulators for AMR Sim-to-Real

| Simulator | Strengths | Considerations |
| --- | --- | --- |
| NVIDIA Isaac Sim / Isaac Lab | GPU-parallel physics, RTX sensors, Replicator for synthetic data, ROS 2 bridge | Requires a capable NVIDIA GPU |
| Gazebo (Ignition/Harmonic) | ROS-native, broad community, many robot models | Less suited to massively parallel RL |
| Webots | Easy setup, cross-platform | Smaller ecosystem for RL at scale |
| Unity (ML-Agents, Perception) | Flexible rendering, synthetic data tooling | ROS integration via packages |
| Habitat / AI2-THOR | Photorealistic indoor scenes for visual navigation | Limited robot dynamics fidelity |
| MuJoCo / MJX, PyBullet, Genesis | Fast physics for policy training | Sensor realism requires additional work |
| CARLA | Outdoor and urban driving | Focused on road vehicles |

No simulator is uniformly best; feature sets and performance change with versions, so evaluate the current release against the project's sensors and throughput needs.

### Sensor Modeling Detail

#### LiDAR

- Add Gaussian range noise: $r' = r + \mathcal{N}(0, \sigma_r^2)$ with $\sigma_r$ possibly increasing with range.
- Model **beam dropout** on low-reflectivity, glossy, or steeply angled surfaces.
- Model **mixed pixels** at object edges and **max-range readings** for no-return.
- Include angular resolution, scan rate, and motion distortion for a moving robot.
- Model glass: many LiDARs pass through or reflect from transparent surfaces in ways simulators do not capture by default.

#### Depth Cameras

- Add range-dependent noise (stereo error typically grows roughly quadratically with distance).
- Add holes at occlusion boundaries, on reflective and dark surfaces, and in sunlight for active-IR sensors.
- Apply the real sensor's minimum and maximum range and filtering.

#### RGB Cameras

- Apply exposure, gain, and gamma variations, sensor noise, blur, and JPEG compression.
- Apply the real lens distortion model and intrinsics.

#### Odometry and IMU

- Add scale error, slip-induced drift, and random-walk bias to integrated odometry.
- Apply bias and noise densities consistent with the IMU datasheet or an Allan variance analysis.

**Example**

A LiDAR corruption function for training-time augmentation and simulator post-processing:

```python
import numpy as np

def corrupt_scan(ranges, max_range, rng,
                 sigma0=0.005, sigma_slope=0.002,
                 dropout_p=0.02, edge_dropout_p=0.25, glass_mask=None):
    """
    ranges: (N,) simulated ranges in meters
    Returns a corrupted copy resembling a real 2D LiDAR.
    """
    r = ranges.copy()
    sigma = sigma0 + sigma_slope * r                      # noise grows with range
    r = r + rng.normal(0.0, sigma)

    # Random dropouts (no return -> max range)
    drop = rng.random(r.shape) < dropout_p
    r[drop] = max_range

    # Extra dropout at range discontinuities (edges)
    grad = np.abs(np.diff(ranges, prepend=ranges[0]))
    edges = grad > 0.5
    edge_drop = edges & (rng.random(r.shape) < edge_dropout_p)
    r[edge_drop] = max_range

    # Glass / transparent surfaces produce see-through readings
    if glass_mask is not None:
        r[glass_mask] = max_range

    return np.clip(r, 0.0, max_range)
```

### Latency and Timing Alignment

Timing mismatch is a frequent cause of failed transfer. Practical steps:

1. Measure end-to-end latency on the robot from sensor timestamp to actuator response (step-response test).
2. Add the measured latency distribution to the simulator's observation and action pipelines.
3. Run the simulator at the same control frequency as the real controller; avoid training at a different step size than deployment.
4. Include previous actions in the observation or use action-history input to compensate for delay.
5. Use hardware timestamps and `message_filters`/time synchronization consistently in ROS 2.
6. Monitor inference time on target hardware; jitter under thermal throttling should also appear in simulation stress tests.

### Evaluation of Transfer Quality

#### Measuring the Gap

| Method | What It Reveals |
| --- | --- |
| Open-loop replay comparison | Feed identical command logs to the real robot and simulator; compare trajectories |
| Sensor statistics comparison | Compare distributions of ranges, noise, dropouts, image histograms between real and sim |
| Perception module test on real data | Per-class IoU or detection metrics on real labeled samples versus simulated |
| Closed-loop paired scenarios | Run matched scenarios in sim and reality; compare success, time, clearance |
| Feature-space distance | Distribution distance (for example, Fréchet distance, MMD) between sim and real embeddings |

A common distribution distance for embeddings with means $\mu_s, \mu_r$ and covariances $\Sigma_s, \Sigma_r$ is the Fréchet distance:

$$d^2 = \lVert \mu_s - \mu_r \rVert^2 + \text{Tr}\left(\Sigma_s + \Sigma_r - 2(\Sigma_s \Sigma_r)^{1/2}\right)$$

#### Transfer Metrics

- **Sim-to-real performance ratio**: real success rate divided by simulated success rate.
- **Collision, near-miss, and intervention rates** on hardware.
- **Minimum clearance and speed profiles** compared to simulation.
- **Robustness sweeps**: performance versus injected noise, latency, and friction changes.

Report multiple random seeds and enough real trials to establish confidence intervals; a small number of real runs gives wide uncertainty.

### Deployment Ladder and Safety

Progress through stages of increasing risk:

1. Pure simulation on held-out worlds and randomized parameters.
2. Log replay and hardware-in-the-loop (real compute and sensors, simulated or restricted actuation).
3. Shadow mode: the learned component runs on the robot, its outputs are logged and compared but not executed.
4. Restricted-area trials with a human supervisor and an emergency stop.
5. Limited production with monitoring.
6. Fleet-wide rollout with staged percentages and rollback capability.

Safety layers stay independent of the learned component: certified safety laser scanners and safety-rated controllers retain authority to stop (relevant standards include ISO 3691-4 and ISO 13849; applicability depends on jurisdiction and application). Add a velocity-limiting safety filter, a collision monitor (for example, Nav2's Collision Monitor), runtime watchdogs, and a fallback classical controller.

**Example**

A ROS 2 runtime monitor that compares live observation statistics against training-time statistics and flags out-of-distribution input:

```python
import rclpy
import numpy as np
from rclpy.node import Node
from sensor_msgs.msg import LaserScan
from std_msgs.msg import Bool

class ObservationDriftMonitor(Node):
    def __init__(self):
        super().__init__("obs_drift_monitor")
        stats = np.load("train_scan_stats.npz")   # mean, std per beam from training/sim data
        self.mean, self.std = stats["mean"], stats["std"] + 1e-6
        self.window = []
        self.create_subscription(LaserScan, "/scan", self.cb, 5)
        self.pub = self.create_publisher(Bool, "/policy_ood_flag", 1)

    def cb(self, msg):
        r = np.nan_to_num(np.array(msg.ranges, np.float32), posinf=5.0, neginf=0.0)
        r = np.clip(r, 0, 5.0)[: len(self.mean)]
        z = np.abs((r - self.mean) / self.std)
        self.window.append(float(z.mean()))
        self.window = self.window[-50:]                      # ~ last 50 scans
        drift = np.mean(self.window)
        self.pub.publish(Bool(data=bool(drift > 3.0)))       # threshold is illustrative
```

The threshold and statistics must be calibrated on real validation data. A raised flag would typically trigger a fallback to a conservative controller or a speed reduction.

### Sim-to-Real for Perception Models

Specific practices for models such as semantic segmentation and obstacle classification:

| Practice | Benefit |
| --- | --- |
| Pretrain on synthetic data, fine-tune on a small real set | Large gains for little labeling |
| Mix real and synthetic in each batch | Prevents forgetting real statistics |
| Use synthetic data mainly for rare classes and edge cases | Fills gaps that are hard to capture physically |
| Validate on **real** held-out data only | Simulated validation is misleading |
| Apply strong photometric and noise augmentation | Reduces appearance sensitivity |
| Auto-label with simulator ground truth | Cheap segmentation, depth, and bounding boxes |
| Use foundation-model-assisted labeling for real data | Reduces annotation cost |
| Track per-class metrics for safety-critical classes | Detects hidden transfer failures |

### Sim-to-Real for Navigation and Control Policies

| Practice | Benefit |
| --- | --- |
| Use robot-centric, normalized observations | Consistent semantics between domains |
| Bound and rate-limit actions outside the policy | Protects hardware from unrealistic commands |
| Train with randomized latency and actuator lag | Robustness to timing differences |
| Add residual policy over a classical controller | Fallback behavior and sample efficiency |
| Use deterministic actions at deployment | Repeatability |
| Include noisy odometry and localization error | Realistic pose uncertainty |
| Curriculum from easy to hard scenes | Stable learning |
| Test with adversarial scenarios (sudden obstacles, sensor dropouts) | Finds brittle behavior |

### Failure Modes and Mitigations

| Failure Mode | Likely Cause | Mitigation |
| --- | --- | --- |
| Policy oscillates on hardware | Unmodeled latency or actuator lag | Identify delay and lag; randomize them; add smoothness reward |
| Robot collides with objects unseen in simulation | Narrow obstacle distribution | Diversify shapes, materials, heights; add safety filter |
| LiDAR-based policy fails near glass or dark surfaces | No return modeling | Model dropouts; add dedicated perception for transparent objects |
| Vision model degrades under real lighting | Appearance gap | Photometric randomization, translation, real fine-tuning |
| Over-conservative behavior | Excessive randomization or penalties | Narrow ranges toward identified values; progressive DR |
| Works on one floor type only | Friction range too narrow | Identify multiple surfaces; randomize friction; adaptive policy |
| Performance drop after firmware or hardware change | Simulator no longer matches robot | Re-run system identification; version simulator parameters |
| Misleading simulated validation scores | Overfitting to simulator artifacts | Held-out simulator configs plus real-data validation |
| Odometry drift inconsistent with training | Ideal odometry in simulation | Inject scale error, slip, and noise |
| Real crowds behave differently from simulated agents | Simplistic pedestrian models | Diverse pedestrian behaviors; real trajectory data |
| Compute mismatch | Different inference latency on target hardware | Benchmark on target device; include latency in the loop |

Behavior of these mitigations may vary with simulator version, robot platform, and task.

### Design Checklist

1. Decide the modality and abstraction level; prefer abstract, robust inputs when possible.
2. Measure the real robot: dynamics, latency, sensor noise, calibration.
3. Calibrate the simulator with system identification and version the parameters.
4. Define randomization ranges anchored on measurements, and widen progressively.
5. Model sensor artifacts specifically (dropouts, holes, edge effects, glass).
6. Use privileged teacher-student or adaptive policies where hidden physical factors matter.
7. Mix in real data (fine-tuning, domain adaptation) for perception models.
8. Validate the perception modules on real held-out data; validate control policies through matched sim and real scenarios.
9. Add runtime monitoring for drift and out-of-distribution input.
10. Deploy through the ladder: replay, hardware-in-the-loop, shadow mode, supervised trials, staged rollout.
11. Keep independent, certified safety layers and a classical fallback controller.
12. Feed real-world failures back into simulation as new test scenarios and randomization dimensions.

### Conclusion

**Conclusion**

Sim-to-real transfer for AMRs combines three complementary strategies: reduce the gap through system identification, realistic sensor models, and real-to-sim scene reconstruction; tolerate the gap through domain randomization, observation abstraction, adaptive and privileged-teacher policies, and robust training; and adapt across the gap using domain adaptation, fine-tuning, and runtime monitoring. Reliable transfer depends on measuring the real robot carefully, anchoring randomization on those measurements, validating perception on real data, matching timing and latency, and deploying progressively behind independent safety layers. Each real-world failure becomes a new simulation test case, closing a continuous loop between simulation and the field.

**Related Topics**

- Domain randomization and automatic domain randomization
- System identification for mobile robots
- Reinforcement learning for navigation
- Imitation learning approaches
- Rapid motor adaptation and meta-learning
- Synthetic data generation for perception (Isaac Sim Replicator, BlenderProc)
- Digital twins and real-to-sim reconstruction (NeRF, Gaussian Splatting)
- Unsupervised domain adaptation for semantic segmentation
- Out-of-distribution detection and runtime monitoring
- Hardware-in-the-loop and shadow-mode testing
- Safe learning with control barrier functions and safety filters
- Nav2 Collision Monitor and velocity smoothing