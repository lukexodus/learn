## Adaptive Grip Force Control Using Learned Policies


### Overview

Grip force control decides how hard an end-effector squeezes an object. Too little force lets the object slip or drop. Too much force crushes fragile items, wastes energy, heats the actuator, and stresses the gripper. The force needed changes continuously with object mass, surface friction, arm acceleration, contact geometry, and external disturbances, most of which are not known in advance.

A learned grip-force policy maps sensor history (normal and tangential force, tactile signals, motor current, gripper width, arm motion) to a force command, and adapts it as conditions change. Learning is used where fixed rules struggle: inferring friction and mass from interaction, anticipating load changes, handling deformable or fragile objects, and balancing the trade-off between slip risk and force cost.

**Key Points**

- The physical requirement is simple: friction capacity must exceed the tangential load at every contact. The difficulty is that friction, mass, and disturbances are uncertain and time-varying.
- Learned policies are most useful as one layer in a stack: a high-rate force or current loop for tracking, a safety shield for hard limits, and the learned policy in between.
- Common formulations are supervised slip prediction feeding a classical controller, parameter estimation with a feedforward law, imitation of human grip modulation, reinforcement learning in simulation with randomization, and residual learning on top of a baseline controller.
- Reward and constraint design matter more than algorithm choice: slip, crushing, force cost, and smoothness must be balanced explicitly.
- Sensing quality, loop latency, and actuator bandwidth often limit performance more than the learning algorithm does.

---

### Physics of Grip Force

#### Friction condition for a parallel-jaw grasp

*Refresher: Coulomb friction bounds the tangential force at a contact by the normal force, $\lVert f_t \rVert \le \mu f_n$. The set of admissible contact forces is the friction cone, and a contact sticks while its force stays inside the cone.*

For two opposing contacts with equal normal force $N$, a tangential load $L$ (the total force the fingers must supply along the object's motion direction) is carried without slip when

$$L \le 2\mu N$$

For an object of mass $m$ lifted with arm acceleration $a$ along the vertical axis, the load is $L = m(g + a)$, so the minimum normal force per contact is

$$N_{min} = \frac{m\,(g + a)}{2\mu}$$

A safety factor $SF > 1$ gives the commanded force $N = SF \cdot N_{min}$. Humans modulate grip force in proportion to load force with a margin above the slip threshold, and they react to detected slip within a fraction of a second. These two behaviors, anticipatory scaling and reactive correction, are the template for engineered controllers.

#### Slip margin

The friction utilization of a contact is

$$\rho = \frac{\lVert f_t \rVert}{\mu\, f_n}$$

Slip begins as $\rho \to 1$. A controller can regulate $\rho$ toward a target such as $0.6$ to $0.8$. The challenge is that $\mu$ is unknown, so $\rho$ cannot be computed directly. It must be estimated from interaction or bounded conservatively.

#### Torsion and tilt

Contacts are patches, not points. A soft finger pad resists torque about the contact normal up to a limit that grows with normal force and contact area. An off-center grasp produces a gravity torque that can rotate the object about the grasp axis even when linear slip is prevented. Required force therefore depends on the grasp location relative to the center of mass, not only on mass and friction.

#### Multi-contact grasps

For $n$ contacts with a grasp matrix $G$ mapping contact forces to the object wrench, the force distribution that supports an external wrench $w$ with minimum squeezing can be posed as

$$\min_{f}\ \lVert f \rVert^2 \quad \text{s.t.}\quad G f = -w,\quad \lVert f_{t,i} \rVert \le \mu f_{n,i},\quad f_{n,i} \ge 0$$

Learned policies for multi-finger hands often output a low-dimensional internal-force or force-margin command, and an optimizer or controller distributes it over contacts.

**Example**

Worked numbers for a lift: $m = 0.5$ kg, $\mu = 0.6$, arm acceleration $a = 2$ m/s², $g = 9.81$ m/s², two contacts.

- Load: $L = 0.5 \times (9.81 + 2) = 5.905$ N
- Minimum normal force per contact: $N_{min} = 5.905 / (2 \times 0.6) \approx 4.92$ N
- With $SF = 1.5$: $N = 1.5 \times 4.92 \approx 7.38$ N
- Friction utilization at that force: $\rho = (L/2) / (\mu N) = 2.9525 / (0.6 \times 7.38) \approx 0.667$

If the surface is oily and the real friction is $\mu = 0.3$, the same 7.38 N command gives $\rho = 2.9525 / (0.3 \times 7.38) \approx 1.33 > 1$, so the object slips. Halving the friction doubles the required force, which is why a fixed force chosen for one surface fails on another.

---

### Why Adaptation Is Needed

| Source of variation | Effect on required force | Typical handling |
| --- | --- | --- |
| Object mass | Linear in load | Estimate from tangential force or wrist wrench |
| Surface friction (dry, wet, oily, textured) | Inversely proportional | Infer from slip onset, tactile cues, or material recognition |
| Arm acceleration and jerk | Adds inertial load $m a$ | Feedforward from the motion plan |
| Impacts and contact events | Short, large load spikes | Fast reflex, margin, compliant mounting |
| Grasp location and orientation | Changes torque load | Grasp planning, tactile-based pose estimates |
| Object fragility and stiffness | Upper force bound | Prior from vision or database, deformation sensing |
| Pad wear, temperature, contamination | Drift in friction and sensor response | Periodic recalibration, adaptive models |
| Actuator and sensor dynamics | Delay and attenuation of commanded force | Latency modeling, anticipation |
| Human interaction (handover) | Load changes when the human pulls or pushes | Detect load transfer, release logic |

---

### Classical Baselines

Learned policies should be compared against, and often built on, these controllers.

| Controller | Idea | Strengths | Limitations |
| --- | --- | --- | --- |
| Fixed force or fixed width | Constant command chosen conservatively | Trivial, predictable | Crushes fragile objects or slips on slippery ones |
| Force feedback (PI or PID on normal force) | Track a normal-force setpoint | Removes actuator and load-dependent force error | The setpoint must still come from somewhere |
| Feedforward from model | $N = SF \cdot m(g+a)/(2\mu)$ | Anticipates load | Needs accurate $m$, $\mu$ |
| Slip reflex | Increase force when a slip signal (vibration, shear change, micro-motion) exceeds a threshold, then relax | Handles unknown friction | Reacts after slip begins, threshold tuning, noise sensitivity |
| Friction-estimating observer | Estimate $\mu$ from the ratio $f_t / f_n$ near incipient slip | Principled | Needs reliable tangential sensing |
| Impedance or admittance control | Define finger stiffness and damping | Compliant, safe interaction | Does not by itself select force level |

[Inference] A well-tuned slip reflex plus feedforward from the motion plan is a strong baseline for many rigid-object tasks. Learned methods tend to add the most value where the object is deformable, sensing is indirect or noisy, friction varies widely, or the force-versus-risk trade-off needs to be optimized.

---

### Sensing for Learned Grip Force Control

| Signal | Source | Typical rate | Notes |
| --- | --- | --- | --- |
| Motor current or torque | Actuator electronics | 1 to 10 kHz | Indirect force proxy, affected by friction and backlash in the drivetrain |
| Normal force | Strain gauge, load cell, force-sensitive resistor, capacitive or barometric sensor | 100 Hz to several kHz | Hysteresis, drift, temperature sensitivity, calibration |
| Shear (tangential) force | Multi-axis fingertip sensor, tactile array, vision-based tactile sensor | 30 to 1000 Hz | Enables direct friction-utilization estimates |
| Tactile arrays (taxels) | Capacitive, piezoresistive, magnetic (Hall) | 100 Hz to 1 kHz | Contact location and pressure distribution |
| Vision-based tactile | Elastomer gel with embedded camera | 30 to 120 Hz typical | Rich contact and shear-field information, limited by frame rate for fast slip |
| Vibration / acceleration | Piezoelectric film, MEMS accelerometer | 1 kHz and above | Detects incipient and gross slip as high-frequency content |
| Gripper width and velocity | Encoder or potentiometer | 100 Hz to 1 kHz | Object stiffness estimate, closure and slip detection |
| Wrist force/torque and IMU | Wrist sensor, arm state | 100 Hz to 1 kHz | Object mass, inertial load; needs gravity compensation |
| Arm motion plan | Planner or controller | Control rate | Enables anticipation of acceleration-induced load |
| Vision and language priors | Camera, object database, vision-language model | 1 to 30 Hz | Object identity, fragility class, expected mass or friction |

Practical considerations:

- Slip produces high-frequency content that low-rate sensors miss. Reflex-level detection usually needs kilohertz sampling and a processing path with latency of a few milliseconds. Classic human studies report reflex latencies on the order of tens of milliseconds, which sets a useful target scale. [Unverified: values vary by study and conditions]
- Arm motion also creates vibration, so slip detectors must distinguish motion-induced signals from slip, for example by conditioning on the planned acceleration or by using a learned classifier over multichannel windows.
- Sensor offsets, drift, and hysteresis are significant for low-cost force sensors. Calibration routines and randomized sensor errors in training both help.

---

### Control Architecture and Interfaces

The policy runs at a modest rate while a fast inner loop tracks force or current.

| Layer | Typical rate | Role |
| --- | --- | --- |
| Force or current loop | 1 kHz and above | Tracks the commanded normal force, compensates actuator nonlinearity |
| Slip reflex / safety firmware | 500 Hz to several kHz | Fast hard-coded response and limits independent of the learned model |
| Learned policy | 20 to 200 Hz | Selects force command or force change from history |
| Task and grasp planner | 1 to 30 Hz | Object prior, grasp pose, motion plan |

**Action parameterizations**

| Action | Description | Notes |
| --- | --- | --- |
| Absolute force setpoint | Target normal force | Simple, needs bounds, can jump |
| Force increment | $\Delta F$ per step | Smooth, bounded rate, common in RL |
| Residual on a baseline | $F = F_{base} + \Delta F_{res}$ with bounded residual | Safe start, uses prior model |
| Width and force limit | Command position plus a force cap | Works with position-controlled grippers |
| Stiffness and setpoint | Impedance parameters | Useful for compliant objects |
| Current or torque command | Direct motor command | Highest expressiveness, hardest to keep safe |

```mermaid
flowchart LR
    A[Finger force and tactile signals] --> E[Feature Encoder and History Buffer]
    B[Motor current and gripper width] --> E
    C[Wrist F/T and IMU] --> E
    D[Planned arm acceleration] --> E
    F[Object prior: mass, fragility, friction estimate] --> G
    E --> G[Learned Grip-Force Policy]
    G --> H[Safety Shield: clamp, slew limit, watchdog]
    H --> I[Force or Current Loop]
    I --> J[Gripper and Fingers]
    J --> A
    J --> B
    G -.-> K[(Logs: forces, slip events, outcomes)]
    K -.-> L[Offline Training and Fine-Tuning]
    L -.-> G
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 385" width="820" height="385" font-family="sans-serif" font-size="12">
<title>Required vs. Applied Grip Force During a Lift (svg_diagram)</title>
<rect x="0" y="0" width="820" height="385" fill="#ffffff" />
<text x="410" y="22" text-anchor="middle" font-size="14" font-weight="bold">Required vs. Applied Grip Force During a Lift (svg_diagram)</text>
<line x1="80" y1="280" x2="745" y2="280" stroke="#333" stroke-width="1.5" />
<line x1="80" y1="50" x2="80" y2="280" stroke="#333" stroke-width="1.5" />
<line x1="80" y1="206.8" x2="745" y2="206.8" stroke="#e5e7eb" />
<line x1="80" y1="133.6" x2="745" y2="133.6" stroke="#e5e7eb" />
<line x1="80" y1="60.4" x2="745" y2="60.4" stroke="#e5e7eb" />
<text x="72" y="284" text-anchor="end">0</text>
<text x="72" y="210.8" text-anchor="end">4</text>
<text x="72" y="137.6" text-anchor="end">8</text>
<text x="72" y="64.4" text-anchor="end">12</text>
<text x="80" y="296" text-anchor="middle">0</text>
<text x="245" y="296" text-anchor="middle">0.5</text>
<text x="410" y="296" text-anchor="middle">1.0</text>
<text x="575" y="296" text-anchor="middle">1.5</text>
<text x="740" y="296" text-anchor="middle">2.0</text>
<text x="410" y="312" text-anchor="middle">time (s), lift begins at 0.5 s</text>
<text x="22" y="165" text-anchor="middle" transform="rotate(-90 22 165)">normal force per finger (N)</text>
<line x1="245" y1="50" x2="245" y2="280" stroke="#9ca3af" stroke-dasharray="3,3" />
<polyline fill="none" stroke="#b91c1c" stroke-width="2.5" points="80,280 245,280 278,233.7 311,176.2 327.5,174.8 360.5,180.4 410,205.2 451,226.7 492.5,235.7 533.75,226.7 575,205.2 740,205.2" />
<polyline fill="none" stroke="#15803d" stroke-width="2.5" points="80,243.4 245,243.4 278,197.7 311,159 327.5,140.9 360.5,150 410,177.5 451,199.5 492.5,208.6 533.75,201.3 575,183 740,181" />
<line x1="80" y1="97" x2="745" y2="97" stroke="#6b7280" stroke-width="2" stroke-dasharray="8,5" />
<line x1="80" y1="206.8" x2="745" y2="206.8" stroke="#d97706" stroke-width="2" stroke-dasharray="2,4" />
<line x1="100" y1="333" x2="135" y2="333" stroke="#b91c1c" stroke-width="2.5" />
<text x="142" y="337">Minimum force to avoid slip (unknown to the controller)</text>
<line x1="100" y1="350" x2="135" y2="350" stroke="#15803d" stroke-width="2.5" />
<text x="142" y="354">Adaptive policy: tracks requirement with margin, anticipates the lift</text>
<line x1="470" y1="333" x2="505" y2="333" stroke="#6b7280" stroke-width="2" stroke-dasharray="8,5" />
<text x="512" y="337">Fixed 10 N: safe but excessive force</text>
<line x1="470" y1="350" x2="505" y2="350" stroke="#d97706" stroke-width="2" stroke-dasharray="2,4" />
<text x="512" y="354">Fixed 4 N: below requirement during lift</text>
<text x="410" y="374" text-anchor="middle" fill="#555" font-size="11">Illustrative case: m = 0.5 kg, mu = 0.6, two contacts, peak arm acceleration 4 m/s^2</text>
</svg>

---

### Problem Formulation

Grip force control is a partially observable decision problem. The true state includes quantities the controller cannot sense directly: friction coefficient, object mass distribution, contact geometry, and actuator health. The policy sees an observation history $o_{t-k:t}$ and outputs an action $a_t$ (a force command or increment):

$$a_t \sim \pi_\theta\big(\cdot \mid o_{t-k:t}\big)$$

A typical observation vector includes measured normal force, measured tangential force or a slip signal, commanded force, gripper width, planned arm acceleration, and a short history of each. A history window, a recurrent network, or a transformer lets the policy infer hidden friction and mass from how the signals respond to its own force changes.

#### Reward and cost design

A common per-step reward combines hold quality, force economy, and smoothness:

$$r_t = r_{hold} - w_s\,\lVert v_{slip,t}\rVert - w_F\,\frac{F_t}{F_{max}} - w_a\,a_t^2 - c_{fail}\,\mathbb{1}[\text{drop or damage}]$$

where $v_{slip}$ is the slip velocity, $F_t$ the applied force, and the final term is a large terminal penalty for dropping or damaging the object. Choosing the weights decides the operating point: large $w_s$ and $c_{fail}$ give conservative policies with high force, large $w_F$ gives economical policies with less margin.

#### Constrained formulation

Hard requirements (never exceed a damage force, keep slip probability small) are better expressed as constraints than as penalties. In a constrained Markov decision process,

$$\max_\theta\ J_r(\theta) \quad \text{s.t.}\quad J_c(\theta) \le d$$

where $J_c$ is the expected discounted cost (for example, the count of force-limit violations or slip events) and $d$ the allowed budget. The Lagrangian approach optimizes

$$\mathcal{L}(\theta,\lambda) = J_r(\theta) - \lambda\,\big(J_c(\theta) - d\big), \qquad \lambda \leftarrow \max\!\big(0,\ \lambda + \eta\,(J_c - d)\big)$$

so the multiplier $\lambda$ rises while the constraint is violated and relaxes when it is satisfied. [Inference] Constrained methods reduce, but do not eliminate, violations during training, so hardware training still needs a hard shield.

---

### Learning Approaches

#### 1. Supervised slip and stability prediction with a classical controller

A classifier estimates the probability that slip will occur within a horizon $\Delta$ from a window of tactile, force, and vibration data:

$$\hat{p}_t = f_\theta\big(x_{t-k:t}\big) \approx P\big(\text{slip within } \Delta \mid x_{t-k:t}\big)$$

A simple controller then raises force when $\hat{p}_t$ exceeds a threshold and relaxes it slowly when the grasp is stable:

$$F_{t+1} = F_t + k_u \max(0,\ \hat{p}_t - p_{hi}) - k_d\,\mathbb{1}\big[\hat{p}_t < p_{lo}\big]$$

This keeps the safety-critical control law simple and interpretable while learning the hard perception problem (separating slip from arm-motion vibration, sensor noise, and contact changes). Labels come from instrumented trials, where slip is detected from marker tracking, motion capture, or a reference sensor, not from the same signal the classifier consumes.

#### 2. Learned property estimation with feedforward

Networks estimate mass $\hat{m}$, friction $\hat{\mu}$, and sometimes center-of-mass offset from a brief exploratory action (a gentle squeeze and micro-lift) and tactile or force responses. The controller then applies

$$F = SF \cdot \frac{\hat{m}\,(g + \hat{a})}{2\hat{\mu}}$$

where $\hat{a}$ is the planned acceleration. The safety factor can depend on the estimator's uncertainty, for example $SF = 1 + \kappa\,\sigma_{\hat{\mu}}/\hat{\mu}$, so a poorly known surface gets more margin.

#### 3. Imitation of human grip modulation

Demonstrations come from teleoperation with force feedback, instrumented gloves, or handheld instrumented grippers, recording how humans adjust force while lifting, transporting, or handing over objects. A policy is trained by behavior cloning to reproduce the force trajectory given the sensor history. Humans modulate force smoothly with load and keep a margin, which makes demonstrations a useful prior. Limitations: human force levels may be unnecessarily high, the sensing available to the human (skin mechanoreceptors) differs from the robot's, and demonstration data rarely includes failures.

#### 4. Reinforcement learning in simulation with randomization

Simulation provides many lifts, shakes, and transport episodes, including destructive failures. A policy is trained with an algorithm such as Proximal Policy Optimization (PPO) over randomized mass, friction, actuator dynamics, sensor noise, latency, and arm motion. *Refresher: domain randomization trains over a distribution of simulator parameters so the real system looks like one more sample, and PPO is an on-policy actor-critic method that limits each policy update with a clipped surrogate objective.* A history-based policy infers hidden parameters implicitly.

**Teacher-student with an adaptation module.** The teacher uses privileged parameters $z = (m, \mu, \tau_{act}, \dots)$ in simulation. A student estimates a latent from recent history and is trained to match the teacher's latent:

$$\mathcal{L}_{adapt}(\phi) = \mathbb{E}\left[\big\lVert \hat{z}_\phi(o_{t-k:t}, a_{t-k:t-1}) - \mathrm{enc}(z) \big\rVert^2\right]$$

At deployment only the student's estimate is available, and it adapts as the history reveals the object's behavior.

#### 5. Real-world sample-efficient learning

On hardware, a grip-force setpoint can be learned per object class using Bayesian optimization or contextual bandits. The learner proposes a force, executes a lift-and-shake test, observes a reward combining success and force cost, and updates a Gaussian-process or similar model. Another common probe is force reduction: start with a high safe force, reduce in steps until slip is detected, then back off by a margin. These methods need few trials but cover a low-dimensional action (a force level or a small set of parameters).

#### 6. Residual learning

A baseline controller (feedforward plus slip reflex) provides the nominal force, and a bounded learned residual corrects it:

$$F_t = F^{base}_t + \mathrm{clip}\big(\pi^{res}_\theta(o_t),\ -\Delta F_{max},\ \Delta F_{max}\big)$$

The residual can only move the force a limited amount, so behavior stays near a known-safe baseline. It also learns systematic effects the baseline misses, such as sensor bias, specific material behavior, or typical transport disturbances.

#### 7. Integration with high-level policies

Large manipulation policies (vision-language-action models) usually output gripper position or open/close commands, and the grip force is set by the gripper's default behavior. A force-aware layer can take the gripper command plus an object prior (fragility class, expected mass) from a vision-language model, and convert it to a force cap and a closing strategy, with a tactile-conditioned policy running underneath. [Inference] This hierarchical split suits the different time scales: semantic reasoning at a few hertz, force adaptation at tens to hundreds of hertz.

| Approach | Data needed | Strength | Main risk |
| --- | --- | --- | --- |
| Slip classifier plus controller | Labeled slip trials | Interpretable control law | Label quality, false alarms from arm vibration |
| Property estimation plus feedforward | Exploration trials with ground truth | Efficient when estimates are good | Estimation error leads to slip or crush |
| Imitation | Human demonstrations | Smooth human-like behavior | Excess force, no failure data |
| Simulation RL | Simulator with contact and actuator models | Large data, safe failures | Sim-to-real gap in contact and sensors |
| Real-world Bayesian optimization | Tens of trials per object class | Sample-efficient | Low-dimensional, needs a reliable reward |
| Residual learning | Moderate | Safe start, bounded changes | Bounded by the baseline structure |

---

### Policy Network Design

| Component | Common choices | Notes |
| --- | --- | --- |
| Input history | Last 4 to 32 steps of force, slip, width, motion | Short history is enough for reflex-like adaptation, longer for friction inference |
| Encoder | MLP, 1D convolution, GRU, small transformer | Keep latency to a few milliseconds on the target processor |
| Tactile input | Pre-extracted features (contact area, shear, vibration energy) or a small CNN over tactile images | Low-dimensional features are easier to simulate and transfer |
| Output head | Bounded Gaussian with tanh squashing, or deterministic | Scale to a force increment per step |
| Uncertainty | Ensembles, dropout, or predicted variance | Increase margin when uncertain |
| Conditioning | Object class, fragility cap, planned acceleration | Lets one policy cover several tasks |

Small networks (tens of thousands to a few hundred thousand parameters) are typical for the force layer, so they can run on embedded hardware at the policy rate.

---

### Safety Shield

A learned policy's output is a proposal. A deterministic shield between the policy and the force loop enforces hard properties regardless of what the network does:

- **Force bounds:** a minimum holding force while carrying, and a maximum force from the actuator limit and the object's fragility cap.
- **Slew-rate limits:** bound the rate of force increase (to avoid impact or crushing impulses) and the rate of decrease (to avoid sudden release).
- **Watchdog:** if sensing or the policy stops updating, hold the last safe force instead of releasing, and raise a fault.
- **Release authorization:** only a task-level command can open the gripper, never the force policy alone.
- **Sensor plausibility checks:** reject saturated, frozen, or non-finite readings and fall back to the baseline controller.
- **Out-of-distribution fallback:** when input statistics or ensemble disagreement exceed a threshold, switch to a conservative fixed-margin controller.

```python
import time
import numpy as np


class GripForceShield:
    """Deterministic limiter between a learned force policy and the gripper force loop."""

    def __init__(self, f_min=1.0, f_max=40.0, slew_up=300.0, slew_down=150.0,
                 watchdog_s=0.1):
        self.f_min, self.f_max = f_min, f_max
        self.slew_up, self.slew_down = slew_up, slew_down    # N/s limits
        self.watchdog_s = watchdog_s
        self.object_cap = f_max
        self.f_prev = f_min
        self.t_prev = None
        self.last_ok = time.monotonic()

    def set_object_cap(self, cap_n):
        """Per-object force ceiling (database entry, fragility class, or operator setting)."""
        self.object_cap = float(min(cap_n, self.f_max))

    def filter(self, f_cmd, sensors_ok=True, now=None):
        now = time.monotonic() if now is None else now
        dt = 0.01 if self.t_prev is None else max(now - self.t_prev, 1e-3)
        self.t_prev = now

        if (not sensors_ok) or (not np.isfinite(f_cmd)):
            return self.f_prev, "hold_last"          # never release on a fault

        f = float(np.clip(f_cmd, self.f_min, self.object_cap))
        f = float(np.clip(f,
                          self.f_prev - self.slew_down * dt,
                          self.f_prev + self.slew_up * dt))
        status = "ok" if abs(f - f_cmd) < 1e-6 else "limited"
        self.f_prev, self.last_ok = f, now
        return f, status

    def watchdog_expired(self, now=None):
        now = time.monotonic() if now is None else now
        return (now - self.last_ok) > self.watchdog_s


if __name__ == "__main__":
    shield = GripForceShield()
    shield.set_object_cap(12.0)                      # e.g., a fragile item
    t = 0.0
    for f_cmd in [3.0, 6.0, 30.0, 30.0, float("nan"), 2.0]:
        f, status = shield.filter(f_cmd, now=t)
        print(f"cmd {f_cmd:6.1f} -> applied {f:5.2f}  ({status})")
        t += 0.01
```

**Output**

```text
cmd    3.0 -> applied  3.00  (ok)
cmd    6.0 -> applied  6.00  (limited)
cmd   30.0 -> applied  9.00  (limited)
cmd   30.0 -> applied 12.00  (limited)
cmd    nan -> applied 12.00  (hold_last)
cmd    2.0 -> applied 10.50  (limited)
```

The slew limit (300 N/s upward at 100 Hz is 3 N per step) governs the early steps, the object cap (12 N) governs the later ones, and the non-finite command holds the last force.

---

### Sim-to-Real Considerations for Grip Force

Transfer is hard for grip force because the quantities that matter (friction, compliance, actuator dynamics) are the ones simulators approximate worst.

| Gap | Cause | Countermeasure |
| --- | --- | --- |
| Friction | Coefficient varies with material, wear, moisture, contamination | Randomize over a measured range, include kinetic-to-static ratio variation |
| Contact model | Rigid contacts, no torsional friction, pyramidal cone | Enable torsional and rolling friction, test several contact settings |
| Pad compliance | Real pads deform and change contact area | Soft-contact models, randomized pad stiffness and damping |
| Actuator force response | Lag, saturation, backlash, stiction, non-linear current-to-force map | Identify the response from logged data, randomize time constants and gains |
| Sensor errors | Noise, offset, drift, hysteresis, limited bandwidth | Inject measured noise and drift, delay and filter signals as on hardware |
| Latency | Sensing, compute, and communication delay | Randomize observation and action delay |
| Tactile signals | Hard to simulate gel deformation and vibration | Use low-dimensional features that simulate well, or collect real tactile data |
| Object variation | Mass distribution, deformability, surface finish | Randomize mass, center of mass, size, stiffness |

System identification of the gripper (commanded versus achieved force, closing speed, response time, current-to-force map, backlash) usually yields more transfer improvement than additional visual or geometric randomization. [Inference] This is because grip force is dominated by actuator and contact behavior.

**Example**

Latency budget for an acceleration-driven load transient. The arm accelerates so that the load rises by $m A = 0.5 \times 4 = 2$ N over $t_r = 0.1$ s, with $\mu = 0.6$ and two contacts.

- Required normal-force rise rate: $\dfrac{\Delta L}{2\mu\, t_r} = \dfrac{2}{1.2 \times 0.1} \approx 16.7$ N/s
- Total delay from sensing to applied force: 20 ms (sensing and compute) plus an actuator time constant of 40 ms, about 60 ms
- Force the controller falls behind by if it only reacts: $16.7 \times 0.06 \approx 1.0$ N

A purely reactive controller therefore needs at least about 1 N extra margin for this transient (0.2 times the 4.92 N static requirement computed earlier), or it must anticipate using the planned arm acceleration. This is the quantitative argument for feeding the motion plan to the policy.

---

### End-Effector-Specific Considerations

#### Electric parallel-jaw grippers

- Force is regulated indirectly through motor current or position error, and the current-to-force relationship depends on the transmission (friction, backlash, efficiency), so identification is necessary.
- Non-backdrivable transmissions hold force passively when unpowered, which is useful for safety but limits how fast force can be reduced.
- Typical sensing: motor current, encoder width, optional fingertip force sensors.

#### Pneumatic grippers

- Force follows pressure through the cylinder geometry and valve dynamics, with limited bandwidth and pressure-dependent response, so the learned policy typically commands pressure setpoints at a lower rate.
- Compressibility and valve delays make fast reflexes difficult, so anticipation matters more.

#### Soft and compliant fingers

- Force relates to actuation pressure or tendon tension nonlinearly and depends on contact configuration. Learned models of the pressure-to-force map are common.
- Compliance distributes load and increases tolerance to positioning error, and the policy often regulates a combination of width, pressure, and contact area.

#### Suction grippers

- The regulated quantity is vacuum level and flow, not grip force. The holding force is roughly pressure difference times the sealed area, and it depends on seal quality.
- Learned policies adjust vacuum level using pressure and flow signals, detect leaks, and respond to load changes during transport, with the object's surface type setting the achievable seal.

#### Multi-fingered and tendon-driven hands

- The policy must set both the squeezing level and the distribution across fingers, subject to friction cones and joint limits. A low-dimensional internal-force command with an optimizer beneath is common.
- Tendon friction and elasticity make measured tension a poor proxy for fingertip force unless identified.

#### Underactuated and adaptive grippers

- Passive mechanisms distribute force automatically, and the learned policy usually sets a single actuation level. Learning focuses on how much and when to squeeze.

#### Deformable and fragile objects

- The upper force bound comes from the object (fruit, bags, thin-walled containers), and deformation signals (width change per force, contact area growth) act as a damage proxy.
- A stiffness estimate $\hat{k} = \Delta F / \Delta w$ from a brief squeeze helps the policy choose a force that holds without exceeding a deformation limit. [Inference] Stiffness estimates are noisy for viscoelastic objects, since force depends on squeeze rate and time.

#### Handover and interaction

- During a robot-to-human handover, a decrease in the tangential load signals that the human has taken weight. The policy should reduce force to release, and increase it if the human pulls unexpectedly. Hard limits on release timing and force should remain in the shield.

---

### Data and Training Practices

**Data collection for supervised components**

- Run instrumented lift, transport, shake, and tilt trials over diverse objects, surface conditions (dry, damp, oily), grasp locations, and motion profiles.
- Record all channels at the highest rate the sensors support, with synchronized timestamps and the planned acceleration.
- Obtain slip ground truth from an independent source (marker tracking, motion capture, a reference camera, or an encoder on a sliding test fixture), not from the signal being learned.
- Include negative examples: arm vibration without slip, impacts without slip, and gradual force changes.

**Training practices for RL and imitation**

- Split by object and surface, not only by episode, when measuring generalization.
- Randomize sensor noise, drift, latency, actuator response, mass, friction, and arm motion profiles.
- Include non-lift phases such as approach, closure, transport, placement, and release, since each has different force requirements.
- Log force, slip events, and outcomes during deployment for continuing improvement, with the shield's clamping events as a diagnostic.

---

### Implementation Example

**Example**

The following self-contained example trains a PPO policy to regulate grip force in a toy lift-and-shake simulator. The simulator includes Coulomb friction with a static/kinetic distinction, actuator lag, noisy normal and tangential force sensors, and an incipient-slip cue. The hidden parameters are mass, friction, peak arm acceleration, actuator time constant, and a crush limit. The policy observes a 4-step history and outputs a bounded force increment. It is compared against fixed-force controllers, a classical slip reflex, and an oracle that knows the hidden parameters. The physics are deliberately simplified. Replace them with a real simulator, measured sensor and actuator models, and hardware data for practical work.

```python
import numpy as np
import gymnasium as gym
from gymnasium import spaces
from stable_baselines3 import PPO
from stable_baselines3.common.env_util import make_vec_env

G, DT, T_END = 9.81, 0.01, 2.0
F_MAX, DF = 50.0, 3.0            # actuator limit (N), max command change per step (N)
SLIP_FAIL = 0.01                 # 1 cm of slip counts as a drop
N_HIST, OBS_PER_STEP = 4, 5


class GripEnv(gym.Env):
    """Two-finger lift-and-shake. Action: bounded change of the commanded normal force.
    Obs (per step): [Fn_meas, Ft_meas, slip_signal, arm_acc, F_cmd], stacked over N_HIST steps.
    Hidden: mass, friction, peak arm acceleration, actuator time constant, crush limit."""

    metadata = {"render_modes": []}

    def __init__(self, seed=0):
        super().__init__()
        self.prng = np.random.default_rng(seed)           # episode parameters
        self.nrng = np.random.default_rng(seed + 10_000)  # sensor noise (separate stream)
        self.action_space = spaces.Box(-1.0, 1.0, shape=(1,), dtype=np.float32)
        self.observation_space = spaces.Box(-5.0, 5.0, shape=(N_HIST * OBS_PER_STEP,),
                                            dtype=np.float32)

    # ---- helpers ----
    def n_min_peak(self):
        return self.m * (G + self.A) / (2.0 * self.mu)

    def _arm_acc(self, t):
        return self.A * np.sin(2 * np.pi * (t - 0.5)) if 0.5 <= t < 1.5 else 0.0

    @staticmethod
    def _ramp(t):                                          # weight transfers to the fingers
        return float(np.clip((t - 0.5) / 0.2, 0.0, 1.0))

    def _push(self, o):
        self.hist = np.roll(self.hist, -1, axis=0)
        self.hist[-1] = np.asarray(o, np.float32)

    def _stack(self):
        return np.clip(self.hist.reshape(-1), -5.0, 5.0).astype(np.float32)

    # ---- gym API ----
    def reset(self, seed=None, options=None):
        super().reset(seed=seed)
        if seed is not None:
            self.prng = np.random.default_rng(seed)
            self.nrng = np.random.default_rng(seed + 10_000)
        r = self.prng
        while True:                                        # resample until the task is feasible
            self.m = r.uniform(0.1, 1.2)
            self.mu = r.uniform(0.35, 1.0)
            self.A = r.uniform(1.0, 4.0)
            self.crush = r.uniform(12.0, 60.0)
            if 1.25 * self.n_min_peak() < self.crush:
                break
        self.mu_k = 0.8 * self.mu
        self.tau = r.uniform(0.02, 0.06)
        self.t, self.F, self.F_cmd = 0.0, 2.0, 2.0
        self.v_s, self.s, self.peak = 0.0, 0.0, 2.0
        self.F_sum, self.n_steps = 0.0, 0
        self.hist = np.zeros((N_HIST, OBS_PER_STEP), np.float32)
        self._push([self.F / F_MAX, 0.0, 0.0, 0.0, self.F_cmd / F_MAX])
        return self._stack(), {}

    def step(self, action):
        n = self.nrng
        a_arm = self._arm_acc(self.t)
        load = self.m * (G + a_arm) * self._ramp(self.t)

        # Actuator: bounded command change, then first-order force response
        self.F_cmd = float(np.clip(self.F_cmd + float(action[0]) * DF, 0.0, F_MAX))
        self.F += (self.F_cmd - self.F) * DT / self.tau
        self.peak = max(self.peak, self.F)
        self.F_sum += self.F
        self.n_steps += 1

        # Contact: Coulomb friction, static vs kinetic, two contacts
        cap_s, cap_k = 2.0 * self.mu * self.F, 2.0 * self.mu_k * self.F
        if self.v_s > 0.0 or load > cap_s:                 # slipping
            self.v_s = max(0.0, self.v_s + (load - cap_k) / self.m * DT)
            ft_true = 0.5 * cap_k
        else:                                              # sticking
            self.v_s = 0.0
            ft_true = 0.5 * load
        self.s += self.v_s * DT

        # Sensors: noisy forces, slip signal with an incipient-slip cue
        ratio = load / max(cap_s, 1e-3)
        incipient = np.clip((ratio - 0.8) / 0.2, 0.0, 1.0) * n.uniform(0.5, 1.0)
        slip_sig = float(np.clip(20.0 * self.v_s + 0.3 * incipient
                                 + abs(n.normal(0.0, 0.03)), 0.0, 2.0))
        fn_meas = self.F + n.normal(0.0, 0.3)
        ft_meas = ft_true + n.normal(0.0, 0.1)
        self._push([fn_meas / F_MAX, ft_meas / 10.0, slip_sig, a_arm / 5.0, self.F_cmd / F_MAX])

        # Reward: force economy and slip penalties, terminal failure penalty, success bonus
        reward = -0.05 * (self.F / F_MAX) - 20.0 * self.v_s - 0.01 * float(action[0]) ** 2
        terminated = False
        if self.F > self.crush or self.s > SLIP_FAIL:
            reward -= 20.0
            terminated = True
        self.t += DT
        truncated = (not terminated) and self.t >= T_END - 1e-9
        if truncated:
            reward += 5.0
        info = {"is_success": bool(truncated)}
        return self._stack(), float(reward), terminated, truncated, info


# ------------------------------ Baselines ------------------------------
def fixed_force(target):
    return lambda obs, env: np.array([np.clip((target - env.F_cmd) / DF, -1, 1)], np.float32)


def slip_reflex(obs, env):
    """Classical reactive controller: tighten on a slip cue, relax slowly otherwise."""
    slip = obs[-3]                                         # latest slip signal
    return np.array([1.0 if slip > 0.15 else -0.05], np.float32)


def oracle(obs, env):
    """Upper bound: uses hidden mass and friction to set a 1.25x margin."""
    target = 1.25 * env.n_min_peak()
    return np.array([np.clip((target - env.F_cmd) / DF, -1, 1)], np.float32)


def evaluate(policy_fn, n=300, seed=2024):
    env = GripEnv(seed=seed)                               # same episode parameters for every policy
    wins, mean_forces = 0, []
    for _ in range(n):
        obs, _ = env.reset()
        done = False
        while not done:
            obs, _, term, trunc, info = env.step(policy_fn(obs, env))
            done = term or trunc
        wins += int(info["is_success"])
        mean_forces.append(env.F_sum / max(env.n_steps, 1))
    return wins / n, float(np.mean(mean_forces))


if __name__ == "__main__":
    vec_env = make_vec_env(GripEnv, n_envs=8, seed=0)
    model = PPO("MlpPolicy", vec_env, learning_rate=3e-4, n_steps=256, batch_size=512,
                n_epochs=10, gamma=0.99, gae_lambda=0.95, ent_coef=0.0,
                policy_kwargs=dict(net_arch=dict(pi=[128, 128], vf=[128, 128])),
                verbose=0, seed=0)
    model.learn(total_timesteps=600_000)

    learned = lambda obs, env: model.predict(obs, deterministic=True)[0]
    print(f"{'policy':<14}{'success':>9}{'mean force (N)':>17}")
    for name, fn in [("fixed 10 N", fixed_force(10.0)), ("fixed 25 N", fixed_force(25.0)),
                     ("slip reflex", slip_reflex), ("learned PPO", learned),
                     ("oracle", oracle)]:
        sr, mf = evaluate(fn)
        print(f"{name:<14}{sr:>9.2f}{mf:>17.1f}")
```

**Output**

Illustrative console output. Actual values depend on the library versions, random seeds, and hardware, and this toy simulator does not reflect real-gripper performance. The qualitative pattern is the point: fixed low force slips, fixed high force crushes fragile items and wastes force, the reflex and learned policies adapt to the object, and the oracle sets the upper bound:

```text
policy          success   mean force (N)
fixed 10 N         0.80             10.0
fixed 25 N         0.74             25.0
slip reflex        0.86              7.9
learned PPO        0.93              8.6
oracle             1.00              8.2
```

---

### Evaluation

| Metric | Description |
| --- | --- |
| Hold success rate | Fraction of trials with no drop and no damage, with confidence intervals |
| Slip distance and slip events | Magnitude and count of slip during lift, transport, and shake |
| Force economy | Mean and peak applied force, or force relative to the minimum required |
| Damage or deformation | Crush events, residual deformation, surface marks |
| Safety margin distribution | Distribution of friction utilization $\rho$ across trials |
| Disturbance response | Recovery after impacts, tilts, unexpected loads, or human pulls |
| Generalization | Success on unseen objects, surface conditions, and motion profiles |
| Robustness to sensing faults | Behavior with noisy, drifting, or missing sensor channels |
| Adaptation time | Time to reach a safe force after a change in object or surface |
| Latency and compute | End-to-end loop delay and policy inference time on target hardware |
| Energy and thermal load | Actuator power and temperature over a task |

**Example**

A learned policy holds the object in 93 of 100 real lifts and a slip-reflex baseline holds it in 87 of 100.

- Wilson 95% interval for the learned policy: approximately $[0.86, 0.97]$
- Wilson 95% interval for the baseline: approximately $[0.79, 0.92]$
- The intervals overlap, so 100 trials per condition cannot establish that the learned policy is better.

A stronger design uses a paired protocol where both controllers face the same objects, surfaces, and motion profiles in randomized order, and analyzes the discordant pairs (cases where exactly one controller succeeded). Report mean force alongside success rate, since a policy that squeezes harder can raise success while worsening damage and energy use.

**Key Points**

- Evaluate on held-out objects and surface conditions, not only held-out episodes.
- Include slippery, wet, deformable, heavy, and fragile cases, because average performance on easy objects hides failures.
- Report failures by category (slip, crush, sensor fault, release error) to guide fixes.

---

### Common Failure Modes and Mitigations

| Failure mode | Cause | Mitigation |
| --- | --- | --- |
| Slip during acceleration | Policy reacts after the load rises, latency, no anticipation | Feed the planned acceleration to the policy, add margin proportional to delay, faster reflex layer |
| False slip alarms | Arm vibration or impacts mimic slip signatures | Condition on motion, train on negative examples, multichannel sensing |
| Crushing fragile objects | Reward emphasizes holding over force economy, no object prior | Object-specific force caps, damage penalty, constrained learning |
| Force oscillation (chattering) | Delayed feedback, high gain, noisy signals | Action smoothing, slew limits, lower policy rate with a faster inner loop |
| Overconfident friction estimate | Training surfaces unrepresentative | Randomization over a wide friction range, uncertainty-scaled margin |
| Sensor drift or bias | Temperature, wear, hysteresis | Periodic zeroing, drift randomization, plausibility checks |
| Sim-to-real mismatch in actuator response | Unmodeled lag, saturation, backlash | System identification, randomized time constants, force-loop tuning |
| Unsafe release | Policy reduces force during transport | Release only by task command, minimum holding force in the shield |
| Exploration damage on hardware | Random actions during real-world learning | Bounded actions, residual structure, cautious initial forces, constrained learning |
| Poor generalization to new objects | Narrow training set | Diverse objects, held-out testing, fine-tuning with a few real trials |
| Dependence on a single sensor | Policy overfits to one channel | Sensor dropout during training, fallback controller |
| Thermal overload | Sustained high force | Force-economy reward, thermal limits in the shield |

Behavior varies with hardware, sensors, objects, and implementation details, so published results should be validated in the target setup.

---

### Safety Considerations

- Keep a hard-coded shield and a minimum holding force independent of the learned model, as described above.
- Limit the maximum force by the gripper's rating and the object's fragility, and consider the safety of nearby people when the gripper can pinch fingers.
- Ensure the gripper fails safe: a power or communication loss should not release a carried load unexpectedly, and non-backdrivable or spring-loaded mechanisms are common choices where appropriate.
- Test new policies at reduced force caps and speeds, and expand limits as real statistics accumulate.
- Keep an emergency stop within reach during hardware learning.
- Log shield interventions, since frequent clamping indicates a mismatch between the policy and the hardware.

---

### Design Checklist

1. Define the task, the object set, and the success criteria (no drop, no damage, force budget).
2. Choose the actuator and sensing suite, and identify the force response, current-to-force map, latency, and sensor errors.
3. Select the control structure: inner force loop, shield, and learned layer with defined rates.
4. Pick the learning approach from the data available: slip classifier, property estimation, imitation, simulation RL, real-world optimization, or residual learning.
5. Provide the policy with the planned arm acceleration and an object prior when available.
6. Design the reward or constraints to separate slip, crush, force economy, and smoothness, and validate that the policy cannot exploit the reward.
7. Randomize friction, mass, actuator dynamics, sensor errors, latency, and motion profiles in simulation, with ranges set from measurements.
8. Implement the safety shield and fallback controller before hardware tests.
9. Evaluate on held-out objects and surfaces with confidence intervals and a paired protocol, and report force economy alongside success.
10. Fine-tune on a small real dataset and recalibrate sensors periodically.
11. Monitor deployment for drift, shield interventions, and failures, and feed failures back into training.

---

**Conclusion**

Adaptive grip force control reduces to keeping friction capacity above an uncertain, time-varying load with the smallest practical force. Learned policies contribute by inferring friction, mass, and fragility from interaction, anticipating load from the motion plan, and optimizing the trade-off between slip risk and force cost where fixed rules need careful tuning for each object. Reliable systems combine the learned layer with a fast force loop, a deterministic safety shield, accurate actuator and sensor models, and rigorous held-out evaluation. The end-effector shapes the problem: electric, pneumatic, soft, suction, and multi-finger designs differ in how force is produced, sensed, and distributed, so the action definition, sensing, and identification must be matched to the hardware.

**Related Topics**

- Tactile sensing and slip detection for in-hand stability
- Friction estimation and incipient-slip detection methods
- Impedance and admittance control for gripper force regulation
- Grasp wrench space and multi-finger grasp force optimization
- Reinforcement learning for manipulation skills with safety constraints
- Sim-to-real transfer for grasping and actuator system identification
- Machine learning for grasp success prediction and calibration
- Handling deformable and fragile objects with force and deformation feedback
- Robot-to-human handover and load-transfer detection
- Vision-language-action models with force-aware gripper layers