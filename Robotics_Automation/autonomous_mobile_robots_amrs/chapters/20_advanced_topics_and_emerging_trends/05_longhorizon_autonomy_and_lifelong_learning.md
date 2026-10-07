## Long-Horizon Autonomy and Lifelong Learning


### Overview

**Long-horizon autonomy** is the ability of an Autonomous Mobile Robot (AMR) to operate for weeks, months, or years with minimal human intervention while the environment, the robot, and the task demands all change. **Lifelong learning** (also called continual or incremental learning) is the ability to keep acquiring and refining knowledge from a continuous stream of experience without forgetting what was previously learned. Together they address the gap between a robot that works in a demo and one that remains reliable in a real facility, where layouts drift, lighting shifts across seasons, sensors degrade, batteries age, and new products, people, and workflows appear.

**Key Points**

- The defining challenge is **non-stationarity**: the data distribution the robot experiences tomorrow is not the one it was trained or mapped on.
- Failure modes that are rare in short trials (map drift, localization loss, sensor contamination, software leaks) dominate over long deployments because rare events become frequent at scale.
- A long-horizon system needs three coupled capabilities: **persistent representations** (maps, models), **adaptation** (updating them safely), and **self-monitoring** (knowing when it is failing and recovering or asking for help).
- Adaptation must be balanced against stability, known as the **stability-plasticity dilemma**.
- Published results on long-term autonomy are often deployment-specific, and behavior may vary across environments, hardware, and operating conditions.

### Conceptual Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 340" width="800" height="340" font-family="sans-serif" font-size="13">
<text x="400" y="22" text-anchor="middle" font-size="15" font-weight="bold">Lifelong Autonomy Loop (svg_diagram)</text>
<rect x="20" y="60" width="150" height="70" rx="8" fill="#e8f1ff" stroke="#333" />
<text x="95" y="90" text-anchor="middle">Operate</text>
<text x="95" y="110" text-anchor="middle">(Nav, Tasks)</text>
<rect x="220" y="60" width="150" height="70" rx="8" fill="#fff4dc" stroke="#333" />
<text x="295" y="90" text-anchor="middle">Monitor</text>
<text x="295" y="110" text-anchor="middle">(Health, Drift, OOD)</text>
<rect x="420" y="60" width="150" height="70" rx="8" fill="#e6f7e6" stroke="#333" />
<text x="495" y="90" text-anchor="middle">Collect + Curate</text>
<text x="495" y="110" text-anchor="middle">Experience</text>
<rect x="620" y="60" width="150" height="70" rx="8" fill="#fde8e8" stroke="#333" />
<text x="695" y="90" text-anchor="middle">Update Models</text>
<text x="695" y="110" text-anchor="middle">(Continual Learning)</text>
<rect x="420" y="200" width="150" height="70" rx="8" fill="#f0e8ff" stroke="#333" />
<text x="495" y="230" text-anchor="middle">Validate + Gate</text>
<text x="495" y="250" text-anchor="middle">(Shadow, Canary)</text>
<rect x="220" y="200" width="150" height="70" rx="8" fill="#eeeeee" stroke="#333" />
<text x="295" y="230" text-anchor="middle">Deploy / Rollback</text>
<text x="295" y="250" text-anchor="middle">(Fleet Sync)</text>
<line x1="170" y1="95" x2="220" y2="95" stroke="#333" marker-end="url(#a3)" />
<line x1="370" y1="95" x2="420" y2="95" stroke="#333" marker-end="url(#a3)" />
<line x1="570" y1="95" x2="620" y2="95" stroke="#333" marker-end="url(#a3)" />
<line x1="695" y1="130" x2="570" y2="220" stroke="#333" marker-end="url(#a3)" />
<line x1="420" y1="235" x2="370" y2="235" stroke="#333" marker-end="url(#a3)" />
<line x1="295" y1="200" x2="95" y2="130" stroke="#333" marker-end="url(#a3)" />
</svg>

### Sources of Non-Stationarity

| Source | Example | Affected subsystem |
| --- | --- | --- |
| Environment layout change | Moved racks, pallets, temporary barriers | Maps, localization, global planning |
| Appearance change | Lighting, seasons, weather, cleaning | Visual place recognition, visual odometry |
| Dynamic agents | New workflows, crowd patterns, forklift traffic | Local planning, social navigation |
| Sensor degradation | Lens contamination, LiDAR window dirt, IMU bias drift | Perception, state estimation |
| Actuation and mechanical wear | Wheel diameter change, slippage, motor aging | Odometry, control tuning |
| Battery aging | Reduced capacity, voltage sag | Energy planning, charging policy |
| Software and configuration drift | OS updates, memory leaks, clock drift | System reliability |
| Task distribution shift | New SKUs, new destinations, new rules | Task planner, learned models |

### Persistent and Lifelong Mapping

A static map assumes the world does not change. A **lifelong map** treats every observation as evidence about a world that evolves.

#### Approaches

1. **Multi-session SLAM:** merge sessions through inter-session loop closure into a common pose graph, with periodic pruning of redundant nodes.
2. **Experience-based maps:** store multiple appearance "experiences" of the same place (for example by lighting or season) and localize against the best match.
3. **Dynamic-world models:** maintain per-cell or per-landmark **persistence** estimates that separate static structure from semi-static and dynamic objects.
4. **Map maintenance:** detect changes, update or retire stale landmarks, and bound memory growth.
5. **Semantic and object-level maps:** track objects and their state over time, which degrades more gracefully than raw geometry under layout changes.

#### Landmark Persistence Model

A common simplification models a landmark's survival with an exponential decay and refreshes it on observation. With observation indicator $o_t \in \{0,1\}$ and a survival decay rate $\lambda$:

$$p_{t+1} = \begin{cases} p_t + (1-p_t)\,\alpha, & o_t = 1 \\ p_t\, e^{-\lambda \Delta t}, & o_t = 0 \end{cases}$$

where $\alpha$ is a reinforcement gain. Landmarks whose $p$ falls below a threshold are pruned. This is an illustrative heuristic, and real systems use richer probabilistic models, including Markov-chain or Poisson processes for state changes.

**Example**

```python
import numpy as np

class PersistentLandmark:
    def __init__(self, p0=0.6, alpha=0.3, decay=0.05):
        self.p = p0
        self.alpha = alpha
        self.decay = decay

    def update(self, observed, dt):
        if observed:
            self.p = self.p + (1.0 - self.p) * self.alpha
        else:
            self.p = self.p * np.exp(-self.decay * dt)
        return self.p

lm = PersistentLandmark()
history = []
# 5 observations, then 30 time units unobserved, then re-observed
for _ in range(5):
    history.append(lm.update(True, dt=1.0))
history.append(lm.update(False, dt=30.0))
history.append(lm.update(True, dt=1.0))

print([round(h, 3) for h in history])
print("Prune:", history[-2] < 0.3)
```

**Output**

```text
[0.72, 0.804, 0.863, 0.904, 0.933, 0.208, 0.446]
Prune: True
```

### Continual Learning for Perception and Control

#### The Core Problem: Catastrophic Forgetting

When a neural network is fine-tuned on new data, gradient updates can overwrite weights important for earlier tasks. The goal of continual learning is to minimize forgetting while still learning new tasks. Scenarios are commonly classified as:

| Scenario | Description |
| --- | --- |
| Task-incremental | Task identity is known at inference |
| Domain-incremental | Same task, shifting input distribution (typical for appearance change) |
| Class-incremental | New classes appear, no task identity at inference (hardest) |
| Online / task-free | Continuous stream with no explicit task boundaries (closest to robot reality) |

#### Method Families

| Family | Idea | Trade-offs |
| --- | --- | --- |
| **Replay / rehearsal** | Store a small buffer of past samples (or generate them) and interleave with new data | Strong baseline; needs memory and privacy consideration |
| **Regularization** | Penalize changes to important weights (for example EWC, SI, LwF) | No stored data; often weaker over long sequences |
| **Parameter isolation / expansion** | Allocate separate parameters per task (adapters, LoRA, progressive networks, masks) | Low forgetting; model grows, needs task routing |
| **Meta-learning** | Learn initializations that adapt quickly | Training complexity |
| **Test-time adaptation** | Adapt normalization statistics or parameters on unlabeled deployment data | Lightweight; can drift or collapse without safeguards |
| **Generative replay** | Synthesize pseudo-samples of earlier data | Generator quality limits fidelity |

**Elastic Weight Consolidation (EWC)** adds a quadratic penalty around the previous optimum $\theta^*$, weighted by the diagonal Fisher information $F_i$:

$$\mathcal{L}(\theta) = \mathcal{L}_{\text{new}}(\theta) + \frac{\lambda}{2}\sum_i F_i\,(\theta_i - \theta_i^*)^2$$

#### Replay Buffer with Reservoir Sampling

Reservoir sampling keeps a uniform random sample of a stream of unknown length in fixed memory.

**Example**

```python
import random

class ReservoirBuffer:
    def __init__(self, capacity, seed=0):
        self.capacity = capacity
        self.data = []
        self.n_seen = 0
        self.rng = random.Random(seed)

    def add(self, item):
        self.n_seen += 1
        if len(self.data) < self.capacity:
            self.data.append(item)
        else:
            j = self.rng.randint(0, self.n_seen - 1)
            if j < self.capacity:
                self.data[j] = item

    def sample(self, k):
        return self.rng.sample(self.data, min(k, len(self.data)))

buf = ReservoirBuffer(capacity=100)
for i in range(10_000):
    buf.add(i)

print("Stored:", len(buf.data))
print("Seen:", buf.n_seen)
# Each seen item has equal probability capacity/n_seen of being retained
print("Mean stored index (expect roughly 5000):", sum(buf.data) / len(buf.data))
```

**Output**

```text
Stored: 100
Seen: 10000
Mean stored index (expect roughly 5000): <float near 5000; varies with seed>
```

#### Continual Learning Training Loop (PyTorch-Style)

**Example**

```python
import torch
import torch.nn as nn

def continual_step(model, optimizer, new_batch, replay_batch,
                   fisher=None, old_params=None, ewc_lambda=100.0):
    """One update mixing new data, replayed data, and an optional EWC penalty."""
    x_new, y_new = new_batch
    x_old, y_old = replay_batch
    x = torch.cat([x_new, x_old])
    y = torch.cat([y_new, y_old])

    optimizer.zero_grad()
    loss = nn.functional.cross_entropy(model(x), y)

    if fisher is not None and old_params is not None:
        penalty = 0.0
        for name, p in model.named_parameters():
            penalty = penalty + (fisher[name] * (p - old_params[name]) ** 2).sum()
        loss = loss + 0.5 * ewc_lambda * penalty

    loss.backward()
    optimizer.step()
    return float(loss.detach())

model = nn.Linear(8, 3)
opt = torch.optim.SGD(model.parameters(), lr=0.05)
new_b = (torch.randn(16, 8), torch.randint(0, 3, (16,)))
old_b = (torch.randn(16, 8), torch.randint(0, 3, (16,)))
fisher = {n: torch.ones_like(p) * 0.1 for n, p in model.named_parameters()}
old_p = {n: p.detach().clone() for n, p in model.named_parameters()}

print("Loss:", round(continual_step(model, opt, new_b, old_b, fisher, old_p), 4))
```

**Output**

```text
Loss: <float; depends on random initialization and data>
```

#### Lifelong Control and Reinforcement Learning

- **Continual reinforcement learning:** policies adapt to changing dynamics (payload, wear) while retaining earlier skills, using replay of past transitions, policy distillation, or modular skill libraries.
- **Online system identification:** estimate friction, inertia, and wheel parameters continuously and feed them to model-based controllers (adaptive or self-tuning control).
- **Skill libraries and hierarchical composition:** accumulate reusable primitives (dock, door-pass, elevator ride) that a planner composes.
- **Safe adaptation:** constrain updates with safety filters such as control barrier functions, trust regions, and conservative action limits.

### Self-Monitoring, Anomaly Detection, and Recovery

A robot that runs for months must detect its own degradation before it causes failures.

| Monitoring layer | Signals | Typical action |
| --- | --- | --- |
| **Sensor health** | Return rate, range histogram drift, image sharpness, IMU bias | Clean request, sensor re-weighting, degraded mode |
| **Localization health** | Covariance growth, scan-match score, innovation statistics | Relocalize, slow down, seek a known landmark |
| **Perception confidence** | Predictive entropy, out-of-distribution (OOD) score | Fall back to conservative behavior, log sample for labeling |
| **Behavior health** | Stuck detection, oscillation, repeated replans | Recovery behaviors, teleoperation request |
| **System health** | CPU/RAM trends, latency, disk, thermal, battery state of health | Restart node, reschedule tasks, maintenance ticket |

**Distribution shift detection** often compares a running feature statistic against a reference. A simple z-score on a scalar health metric $m_t$ with reference mean $\mu$ and standard deviation $\sigma$:

$$z_t = \frac{m_t - \mu}{\sigma}$$

A sustained $|z_t|$ above a threshold triggers an alert. Methods such as CUSUM and Page-Hinkley accumulate evidence to detect gradual drift.

**Example**

```python
import numpy as np

def cusum(values, mu, sigma, k=0.5, h=5.0):
    """One-sided CUSUM detecting upward drift. Returns index of first alarm or None."""
    s = 0.0
    for i, v in enumerate(values):
        z = (v - mu) / sigma
        s = max(0.0, s + z - k)
        if s > h:
            return i
    return None

rng = np.random.default_rng(1)
healthy = rng.normal(0.0, 1.0, 200)
drifting = rng.normal(0.0, 1.0, 200) + np.linspace(0, 3, 200)  # gradual sensor drift
stream = np.concatenate([healthy, drifting])

alarm = cusum(stream, mu=0.0, sigma=1.0)
print("Alarm index:", alarm, "(drift begins at 200)")
```

**Output**

```text
Alarm index: <integer after 200; exact index varies with seed>
```

### Task and Fleet-Level Long-Horizon Autonomy

- **Persistent task scheduling:** plan across shifts with charging, maintenance windows, and deadlines, using rolling-horizon optimization.
- **Energy-aware autonomy:** model battery state of health and charge efficiency, and schedule opportunistic charging.
- **Fleet learning:** robots share experience (map updates, failure cases, model improvements) through a central service, enabling collective adaptation while controlling communication cost.
- **Federated and privacy-preserving learning:** train on-device and share only model updates when raw data cannot leave the site.
- **Human-in-the-loop learning:** request help on uncertain cases and turn interventions into training data (active learning, interactive imitation learning).
- **Semantic and language-conditioned tasking:** accept new instructions or destinations without reprogramming. [Speculation] The reliability of language-driven tasking over long deployments is not yet well established.

```mermaid
flowchart TD
    A[Fleet of AMRs] --> B[Local Logging + Anomaly Detection]
    B --> C[Interesting Episode Selector]
    C --> D[Cloud Data Lake]
    D --> E[Labeling / Auto-Labeling / Human Review]
    E --> F[Continual Training Pipeline]
    F --> G[Offline Evaluation + Regression Suite]
    G --> H{Passes Gates?}
    H -->|No| F
    H -->|Yes| I[Shadow Mode on Fleet]
    I --> J[Canary Rollout]
    J --> K[Full Fleet Deployment]
    K --> A
    J -->|Regression detected| L[Automatic Rollback]
    L --> F
```

### Safe Model Updates in Production

Continual learning in a safety-relevant system should not update models uncontrolled. A typical gated pipeline is:

1. **Curate:** select informative and diverse episodes (uncertainty, novelty, failures) and remove duplicates.
2. **Train off-robot** with replay and regularization, preserving a frozen baseline.
3. **Regression test** on a fixed benchmark of historical scenarios to measure forgetting (backward transfer).
4. **Shadow mode:** the candidate model runs alongside the incumbent without controlling the robot, and outputs are compared.
5. **Canary rollout** to a small subset of robots with automatic metrics and rollback triggers.
6. **Versioning and traceability:** record model, data, and configuration versions for audit.
7. **Monitor post-deployment** for regression.

Continual-learning metrics over $T$ tasks, with $R_{i,j}$ the performance on task $j$ after training on task $i$:

$$\text{Average Accuracy} = \frac{1}{T}\sum_{j=1}^{T} R_{T,j}, \qquad \text{BWT} = \frac{1}{T-1}\sum_{j=1}^{T-1}\left(R_{T,j} - R_{j,j}\right)$$

A negative backward transfer (BWT) indicates forgetting.

**Example**

```python
import numpy as np

# R[i][j]: accuracy on task j after training through task i (rows = training stage)
R = np.array([
    [0.92, 0.00, 0.00],
    [0.85, 0.90, 0.00],
    [0.80, 0.84, 0.91],
])
T = R.shape[0]
avg_acc = R[T - 1].mean()
bwt = np.mean([R[T - 1, j] - R[j, j] for j in range(T - 1)])
print(f"Average accuracy: {avg_acc:.3f}")
print(f"Backward transfer: {bwt:.3f}")
```

**Output**

```text
Average accuracy: 0.850
Backward transfer: -0.090
```

The negative backward transfer quantifies how much earlier-task performance dropped after later training.

### Software Engineering for Long-Horizon Operation

- **Resource hygiene:** detect and bound memory growth in maps, buffers, and logs (for example cap pose-graph size, rotate logs).
- **Watchdogs and lifecycle management:** ROS 2 managed (lifecycle) nodes, process supervision, and automatic restarts.
- **Time synchronization and clock drift handling** across compute units and sensors.
- **Configuration and map version control** with rollback and staged rollout.
- **Observability:** metrics, structured logs, distributed tracing, and remote diagnostics.
- **Over-the-air updates** with signed artifacts, health checks, and atomic rollback.
- **Graceful degradation:** define operating modes (full, reduced speed, teleoperated, safe stop) and transitions between them.
- **Data governance:** retention limits, anonymization of camera data, and compliance constraints.

### End-to-End Workflow

1. **Define the horizon and service levels:** target mean time between interventions and acceptable degradation.
2. **Instrument everything:** health metrics, confidence scores, and episode logging from day one.
3. **Design persistent representations:** multi-session maps with change detection and pruning.
4. **Choose an adaptation strategy per subsystem:** online parameter estimation for control, replay plus regularization for perception, and static maps plus change layers for navigation.
5. **Build the data flywheel:** automated selection of hard cases, labeling, and retraining.
6. **Gate all updates:** regression suite, shadow mode, canary, and rollback.
7. **Run long pilots** and track failure taxonomy, separating environmental, hardware, software, and learned-model causes.
8. **Close the loop with operations:** maintenance scheduling, operator feedback, and continuous improvement.

### Evaluation Metrics

| Metric | Meaning |
| --- | --- |
| Mean time between interventions (MTBI) / mean distance between failures | Core reliability indicator |
| Autonomy rate | Fraction of time or tasks completed without human help |
| Localization availability and recovery time | Robustness of state estimation |
| Forgetting (BWT) and average accuracy | Continual learning quality |
| Forward transfer | Benefit of prior knowledge on new tasks |
| Adaptation latency | Time from shift onset to restored performance |
| Map growth and compute growth over time | Scalability |
| Rollback frequency | Stability of the update pipeline |
| Energy and maintenance cost per task | Operational economics |

### Challenges and Open Problems

- **Stability versus plasticity:** adapting fast enough to track change without forgetting or drifting into unsafe behavior.
- **Task-free continual learning:** detecting shift and learning from unlabeled, unsegmented streams.
- **Label scarcity:** reliable self-supervision and autonomous labeling without compounding errors (confirmation bias).
- **Verification of adaptive systems:** guarantees for controllers and models that change after deployment. [Inference] Existing certification frameworks largely assume fixed software, so adaptive components are typically kept behind a gated update process.
- **Benchmarks:** few standardized, long-duration, closed-loop benchmarks for lifelong robotics, which makes comparison difficult.
- **Scalable memory:** deciding what to keep, compress, or forget in maps and replay buffers.
- **Robust OOD detection:** calibrated uncertainty under real shift is still imperfect.
- **Fleet heterogeneity:** sharing knowledge across robots with different sensors, wear states, and sites.
- **Foundation models in the loop:** using large pretrained models for perception and planning may improve generalization, but latency, cost, and failure predictability over long horizons are open questions. [Speculation]
- **Human factors:** operator trust, workload from intervention requests, and organizational processes.

**Conclusion**

Long-horizon autonomy depends less on any single algorithm than on an integrated system: persistent and maintainable world models, continual learning that resists forgetting, pervasive self-monitoring, and a disciplined, gated pipeline for deploying updates. The most dependable deployments pair adaptation with strong guardrails, conservative fallback modes, and fleet-level data flywheels, and they measure success through sustained reliability metrics such as mean time between interventions instead of short-term benchmark accuracy.

**Related Topics**

- Multi-session SLAM and lifelong map maintenance
- Continual and online learning methods (replay, EWC, adapters)
- Out-of-distribution detection and uncertainty estimation
- Test-time adaptation for perception
- Online system identification and adaptive control
- Fleet learning and federated learning for robot fleets
- Active learning and interactive imitation learning
- Data flywheels and MLOps for robotics
- Shadow-mode validation, canary rollout, and safe OTA updates
- Predictive maintenance and battery state-of-health modeling
- Safety assurance for adaptive and learning-enabled systems
- Semantic and long-term object-level mapping