## Contact Detection and Force Thresholds

### Overview

**Contact detection** is the process of deciding, from sensor signals, that a robot's tool has touched an object, a fixture, or a person. A **force threshold** is a limit on a measured or estimated force signal, and crossing it triggers the "contact" decision. Together they underpin guarded moves (motions that proceed until contact), surface probing, part seating, insertion search routines, collision detection, and the engage/disengage logic of force-controlled processes.

The core difficulty is that the measured wrench (the combined 6-component vector of three forces and three torques) contains much more than contact. It also holds sensor bias, the tool's own weight, inertial forces, cable strain, thermal drift, and noise. A threshold set too low produces false triggers, and one set too high produces late detection and high impact forces.

**Key Points**

- Contact detection is a signal-processing and decision problem: compensate, filter, project, compare to a threshold, then debounce.
- The threshold must exceed the combined noise and residual compensation error, and stay low enough that the peak contact force remains acceptable.
- Hysteresis (separate on/off thresholds) and debouncing (requiring persistence) suppress chatter and false triggers at the cost of added latency.
- Detection latency, robot stopping distance, and environment stiffness together determine the peak force at the moment the robot actually stops.
- Static thresholds are simple and robust. Adaptive, speed-dependent, statistical, and model-based (residual) methods extend them where fixed values fail.
- Force thresholds implemented in ordinary software are not a substitute for safety-rated functions when human safety is involved.

### Contact Categories

| Category | Description | Typical detection goal |
| --- | --- | --- |
| Intentional contact | Planned touch, such as probing a surface or seating a part | Stop or switch control mode precisely and gently |
| Process contact | Sustained contact that is part of the task, such as sanding or polishing | Confirm engagement, and detect loss of contact |
| Unintended collision | Unexpected impact with the environment | Stop or retract quickly to limit damage |
| Human contact | Transient impact or quasi-static clamping of a person | Limit force and pressure, and stop or retract |
| Contact loss | Tool leaves the surface | Detect a force drop below a threshold, with hysteresis |

### Signal Sources

| Source | What it measures | Strengths | Limitations |
| --- | --- | --- | --- |
| Wrist 6-axis F/T sensor | Wrench between flange and tool | Direct, sensitive, and Cartesian | Cannot see contact on links upstream of the sensor; needs compensation; overload risk |
| Joint torque sensors | Torque at each joint | Whole-arm contact sensing | Cartesian force and contact location are inferred through the Jacobian and depend on model accuracy |
| Motor current or momentum observer | Estimated external torque from a dynamic model | No added hardware | Friction and model errors limit low-force sensitivity |
| Tactile skin or capacitive proximity | Local pressure, or proximity before touch | Localized, and can detect before contact | Coverage, cost, and integration effort |
| Accelerometer or vibration sensing | High-frequency impact transients | Very fast impact detection | Sensitive to machine vibration; poor for static contact |
| Position following error | Deviation between commanded and actual position | No added sensor | Coarse; confounded by tracking dynamics and friction |

### Signal Conditioning

#### Compensation

The raw measurement is modeled as the sum of the contact wrench, gravity load, inertial terms, and sensor bias. **Gravity compensation** subtracts the tool's weight, which depends on tool orientation. With tool mass $m$, rotation $R_{sw}$ from world to sensor frame, and gravity vector $\mathbf{g}_w$:

$$\mathbf{f}_g = m\,R_{sw}\,\mathbf{g}_w$$

The compensated wrench is:

$$\mathbf{w}_c = \mathbf{w}_{meas} - \mathbf{w}_0 - \mathbf{w}_g$$

where $\mathbf{w}_0$ is the sensor bias (zero offset) and $\mathbf{w}_g$ is the gravity wrench including the torque from the tool's center of mass. Residual error in mass, center of mass, or bias appears as a pose-dependent false force, which is the largest contributor to threshold margin in many systems.

#### Filtering

A first-order low-pass filter with cutoff $f_c$ reduces noise:

$$\mathbf{f}_{f,k} = \mathbf{f}_{f,k-1} + \alpha\,(\mathbf{f}_k - \mathbf{f}_{f,k-1}), \qquad \alpha = \frac{\Delta t}{\tau_f + \Delta t}, \qquad \tau_f = \frac{1}{2\pi f_c}$$

A lower cutoff gives cleaner signals but adds lag of roughly $\tau_f$, which delays detection. Tool-sensor structures also have resonances that ring after an impact, so the cutoff is usually placed below the first structural resonance. [Inference] A cutoff between a few tens of hertz and about 100 Hz is a common starting range for probing tasks, but the best value depends on the sensor, tool, and control rate.

#### Projection onto the approach direction

For a guarded move along unit direction $\hat{\mathbf{v}}$, the relevant quantity is the force resisting motion. If $\mathbf{f}$ is the force exerted by the environment on the tool (verify the sensor's sign convention), the detection signal is:

$$s_k = -\hat{\mathbf{v}}^T(\mathbf{f}_{f,k} - \boldsymbol{\mu})$$

where $\boldsymbol{\mu}$ is the mean free-space force vector measured just before the move. Subtracting $\boldsymbol{\mu}$ removes the residual bias at the starting pose. For detecting contact from any direction, use the force magnitude $\lVert \mathbf{f}_f - \boldsymbol{\mu} \rVert$ instead.

### Threshold Design

#### Static threshold with margin

The basic detection rule declares contact when $s_k > F_{on}$. A practical design is:

$$F_{on} = \max\left(k\,\sigma,\; F_{min}\right)$$

- $\sigma$ is the standard deviation of the filtered detection signal, measured in free space at representative poses and speeds.
- $k$ is a margin factor.
- $F_{min}$ is a floor that must exceed the worst-case residual compensation error across the workspace.

#### False-alarm rate

For zero-mean Gaussian noise, the one-sided per-sample false-alarm probability is $P_{fa} = Q(k)$, where $Q$ is the Gaussian tail function. At sampling rate $f_s$, the expected false-trigger rate is $f_s\,Q(k)$, assuming independent samples.

| $k$ | $Q(k)$ | False triggers at 1 kHz | Approximate interval |
| --- | --- | --- | --- |
| 3 | $1.35\times10^{-3}$ | 1.35 per second | under 1 second |
| 4 | $3.17\times10^{-5}$ | 0.032 per second | about 32 seconds |
| 5 | $2.87\times10^{-7}$ | $2.9\times10^{-4}$ per second | about 58 minutes |
| 6 | $9.9\times10^{-10}$ | $9.9\times10^{-7}$ per second | about 11.7 days |

[Inference] These figures are approximations. Low-pass filtering correlates neighboring samples, so they are not independent, and real sensor noise is often heavier-tailed than Gaussian. Validate false-trigger rates empirically over long free-space runs.

#### Hysteresis

Use two thresholds, $F_{on}$ to declare contact and $F_{off} < F_{on}$ to declare release. Without hysteresis, a force hovering near a single threshold makes the state chatter between contact and free.

#### Debouncing

Require the condition to hold for $n$ consecutive samples before changing state. If samples were independent, the false-alarm probability would fall to about $Q(k)^n$, so debouncing suppresses spikes strongly. It adds a delay of $(n-1)\Delta t$. For example, $k=3$ with $n=3$ gives a per-sample probability near $2.5\times10^{-9}$ under the independence assumption.

#### Speed-dependent and pose-dependent thresholds

Friction, inertial forces, and compensation error vary with operating conditions, so one fixed value can be either too loose or too tight across the workspace. Common extensions are:

$$F_{on}(v) = F_0 + c\,\lvert v \rvert$$

which raises the threshold with speed to cover dynamic forces, and a pose-dependent table $F_{on}(\theta)$ built from free-space sweeps across the workspace.

#### Adaptive noise estimation

Track the running mean and variance of the detection signal with exponential weighting, and set the threshold to $\mu_t + k\sigma_t$. Freeze the estimator while in contact or while contact is suspected. Otherwise the estimator absorbs the contact force into its baseline and the detector becomes blind.

#### Rate-of-change detection

Impacts produce a fast force rise, so a threshold on the filtered derivative $\dot{s}$ can detect contact earlier than a magnitude threshold. Differentiation amplifies noise, so it requires stronger filtering, and it is often combined with a magnitude test rather than used alone.

#### CUSUM change detection

The **cumulative sum (CUSUM)** detector accumulates small persistent deviations from the free-space mean $\mu_0$:

$$S_k = \max\left(0,\; S_{k-1} + (x_k - \mu_0) - \nu\right)$$

Contact is declared when $S_k > h$. The drift parameter $\nu$ sets the smallest shift to detect and $h$ sets the decision level. CUSUM suits slow, gentle contact where the force rises too gradually to cross a magnitude threshold quickly.

#### Multivariate statistical detection

For the full 6-component wrench, the Mahalanobis distance treats each axis by its own noise level and correlations:

$$d^2 = (\mathbf{w} - \boldsymbol{\mu})^T\,\Sigma^{-1}\,(\mathbf{w} - \boldsymbol{\mu})$$

Under a Gaussian free-space model, $d^2$ follows a chi-square distribution with 6 degrees of freedom. A threshold near 22.5 corresponds to roughly a 0.1% per-sample false-alarm probability. The covariance $\Sigma$ handles the mixed units of forces (N) and torques (N·m) automatically.

(svg_diagram) Threshold detection with hysteresis and debounce

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="100%" role="img" aria-label="Threshold detection with hysteresis and debounce">
<title>Threshold Detection with Hysteresis and Debounce (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111">Threshold Detection with Hysteresis and Debounce (svg_diagram)</text>
<line x1="60" y1="270" x2="730" y2="270" stroke="#333" stroke-width="1.5" />
<line x1="60" y1="270" x2="60" y2="45" stroke="#333" stroke-width="1.5" />
<text x="395" y="305" text-anchor="middle" font-family="sans-serif" font-size="12">Time</text>
<text x="20" y="160" text-anchor="middle" font-family="sans-serif" font-size="12" transform="rotate(-90 20 160)">Compensated normal force</text>
<line x1="60" y1="170" x2="730" y2="170" stroke="#c33" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="732" y="167" text-anchor="end" font-family="sans-serif" font-size="11" fill="#c33" dx="-4" dy="-4">F_on (contact threshold)</text>
<line x1="60" y1="195" x2="730" y2="195" stroke="#36c" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="732" y="212" text-anchor="end" font-family="sans-serif" font-size="11" fill="#36c" dx="-4">F_off (release threshold)</text>
<polyline fill="none" stroke="#111" stroke-width="1.8" points="60,230 80,226 100,233 120,228 140,231 160,225 180,232 200,229 220,234 240,227 260,231 280,228 300,233 320,229 340,231 360,227 380,230 400,229 420,205 440,160 460,120 480,100 500,95 520,98 540,92 560,96 580,94 600,97 620,140 640,200 660,228 680,231 700,229 720,230" />
<line x1="433" y1="170" x2="433" y2="270" stroke="#999" stroke-width="1" stroke-dasharray="3,3" />
<text x="433" y="284" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">crossing</text>
<line x1="460" y1="60" x2="460" y2="270" stroke="#c33" stroke-width="1.5" />
<text x="466" y="66" text-anchor="start" font-family="sans-serif" font-size="11" fill="#c33">contact declared</text>
<line x1="638" y1="195" x2="638" y2="270" stroke="#999" stroke-width="1" stroke-dasharray="3,3" />
<line x1="662" y1="60" x2="662" y2="270" stroke="#36c" stroke-width="1.5" />
<text x="668" y="66" text-anchor="start" font-family="sans-serif" font-size="11" fill="#36c">release declared</text>
<text x="200" y="250" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555">free-space noise</text>
<text x="446" y="300" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#555" dx="10">debounce delay</text>
</svg>

### Detection Logic

```mermaid
flowchart TD
    A[Free space: monitor signal] --> B{Signal above F_on?}
    B -->|No| A
    B -->|Yes| C[Contact suspected: count samples]
    C --> D{n consecutive samples above F_on?}
    D -->|No, signal dropped| A
    D -->|Yes| E[Contact confirmed]
    E --> F[Response: stop, retract, hold, or switch control mode]
    F --> G{Signal below F_off for m samples?}
    G -->|No| F
    G -->|Yes| H[Contact released]
    H --> A
```

### Model-Based Residual Detection

Joint-level detection avoids an external sensor by comparing the measured joint torques against a dynamic model. The **generalized momentum observer** produces a residual vector $\mathbf{r}$ that approximates the external joint torques. With joint momentum $\mathbf{p} = M(\mathbf{q})\dot{\mathbf{q}}$, motor torque $\boldsymbol{\tau}_m$, Coriolis matrix $C$, gravity vector $\mathbf{g}(\mathbf{q})$, and observer gain $K_I$:

$$\mathbf{r}(t) = K_I\left[\mathbf{p}(t) - \mathbf{p}(0) - \int_0^t\left(\boldsymbol{\tau}_m + C^T\dot{\mathbf{q}} - \mathbf{g} + \mathbf{r}\right)ds\right]$$

The residual obeys a first-order relation $\dot{\mathbf{r}} = K_I(\boldsymbol{\tau}_{ext} - \mathbf{r})$, so it tracks the external torque with a time constant of $1/K_I$. Contact is declared when $\lvert r_i \rvert$ exceeds a per-joint threshold. Key considerations are:

- Friction and model error appear in the residual, so thresholds must cover them, often with speed dependence.
- Higher $K_I$ gives faster response but more noise.
- An approximate Cartesian force is $\mathbf{F}_{ext} \approx J^{-T}\mathbf{r}$ (or a pseudo-inverse), which is poorly conditioned near singularities.
- [Inference] Model-based detection is typically less sensitive at low forces than a wrist F/T sensor, but covers the entire arm.

### Guarded Moves and Touch Probing

A **guarded move** commands motion along a direction until a force threshold is crossed or a maximum travel distance is reached. It is the standard way to find a surface, seat a part, or start a force-controlled process.

#### Force rise and peak force

If the environment behaves as a linear spring with stiffness $k_{env}$ and the tool approaches at speed $v$, the force rises at:

$$\dot{F} = k_{env}\,v$$

After the threshold is crossed, the robot keeps moving during the total detection and command latency $t_d$ and then decelerates at $a$. The extra penetration and peak force are:

$$\Delta d = v\,t_d + \frac{v^2}{2a}, \qquad F_{peak} \approx F_{th} + k_{env}\,\Delta d$$

**Example**

Given $k_{env} = 20\ \mathrm{N/mm}$, $v = 10\ \mathrm{mm/s}$, $F_{th} = 5\ \mathrm{N}$, $t_d = 20\ \mathrm{ms}$, and $a = 0.5\ \mathrm{m/s^2}$:

- Force rise rate is $\dot{F} = 20{,}000 \times 0.01 = 200\ \mathrm{N/s}$, so the threshold is reached about $5/200 = 25\ \mathrm{ms}$ after first touch.
- Travel during latency is $0.01 \times 0.02 = 0.2\ \mathrm{mm}$, and deceleration distance is $0.01^2/(2 \times 0.5) = 0.1\ \mathrm{mm}$.
- Extra force is $20{,}000 \times 0.0003 = 6\ \mathrm{N}$, so $F_{peak} \approx 11\ \mathrm{N}$.

**Output**

Peak contact force is about 11 N, more than double the 5 N threshold. Halving the speed to 5 mm/s reduces the extra force to $20{,}000 \times (0.005 \times 0.02 + 0.005^2/1.0) = 20{,}000 \times 0.000125 = 2.5\ \mathrm{N}$, giving $F_{peak} \approx 7.5\ \mathrm{N}$ at the cost of a slower approach. This model treats the environment as a linear spring and ignores tool and sensor compliance, so real values vary.

#### Surface localization

When probing to locate a surface, the recorded position at the trigger is beyond the true surface because of compression and latency. With effective series stiffness $k_{eff}$ (where $1/k_{eff} = \sum_i 1/k_i$ over robot, sensor, tool, and environment), a first-order correction is:

$$\mathbf{p}_{surface} \approx \mathbf{p}_{trigger} - \hat{\mathbf{v}}\left(\frac{F_{th}}{k_{eff}} + v\,t_d\right)$$

For $F_{th} = 5\ \mathrm{N}$, $k_{eff} = 20\ \mathrm{N/mm}$, $v = 10\ \mathrm{mm/s}$, and $t_d = 20\ \mathrm{ms}$, the correction is $0.25 + 0.2 = 0.45\ \mathrm{mm}$. The stiffness $k_{eff}$ must be calibrated for the specific setup. For repeatable results, always probe from the same direction and at the same speed.

### Distinguishing Contact Types

**Impact versus static contact.** An impact produces a fast transient that includes inertial spikes of magnitude $m\,a$ and structural ringing in the sensor and tool. Static contact shows a steady force. Low-pass filtering helps with ringing, and using a rate-of-change test together with a magnitude test improves impact detection.

**Sliding contact.** During sliding, tangential force is related to normal force by friction: $F_t \approx \mu_f F_n$. Monitoring the ratio $F_t/F_n$ helps distinguish sliding from sticking, and abrupt changes can indicate slip or a snag.

**Intentional versus accidental contact.** Reduce false interpretation by gating detection on task phase. Common cues are:

- Expected contact windows from the program (a collision is only "expected" during a probing phase).
- Force direction consistent with the motion direction.
- Duration, since a brief transient differs from a sustained load.
- Frequency content, since impacts have broadband high-frequency energy.

**Human contact.** Collaborative operation standards (ISO 10218 and ISO/TS 15066) address force and pressure limits for human body regions, distinguishing transient from quasi-static contact. Threshold values must come from the current edition of the applicable standard and the application's risk assessment. Software thresholds on a non-safety-rated signal should not be the sole protection. Safety-rated force limiting normally requires certified sensing and monitoring hardware. Editions and requirements change, so verify current documents and local regulations.

### Threshold Selection by Application

The ranges below are illustrative orders of magnitude, not standard values. [Inference] Actual thresholds depend on the sensor, tool, part fragility, and process.

| Application | Detection signal | Threshold considerations | Illustrative range |
| --- | --- | --- | --- |
| Surface probing on rigid parts | Projected normal force | Low threshold with slow approach for accuracy | 1 to 5 N |
| Peg-in-hole search | Axial force plus lateral force and torque | Must separate seating from jamming | Several N to tens of N |
| Snap-fit or press assembly | Force profile with rate-of-change | Detect the force peak and drop rather than a single level | Depends on the part |
| Sanding or polishing engagement | Normal force with hysteresis | Low threshold for engagement, distinct release threshold | Several N to tens of N |
| Collision detection for damage prevention | Residual torque or wrench norm | Above friction and model error, with speed dependence | Set by payload and fragility |
| Human-robot collaboration | Safety-rated force and pressure monitoring | Body-region limits from the standard and risk assessment | Set by risk assessment |

### Implementation Example

The following Python sketch shows the filtering, projection, hysteresis, and debounce stages, plus a guarded move that uses them. It is illustrative and must be adapted to a specific robot interface. In production the loop runs inside the controller's real-time cycle, not with `time.sleep`.

```python
import time
import numpy as np


class ContactDetector:
    """Threshold contact detector with hysteresis and debounce.
    Input: gravity- and bias-compensated force (3,) in a fixed frame,
    as the force the environment exerts on the tool."""

    def __init__(self, dt, fc=30.0, k_on=5.0, h_ratio=0.6,
                 n_on=3, n_off=5, min_thresh=0.5):
        self.dt = dt
        self.tau_f = 1.0 / (2.0 * np.pi * fc)
        self.alpha = dt / (self.tau_f + dt)
        self.k_on = k_on
        self.h_ratio = h_ratio        # F_off = h_ratio * F_on
        self.n_on, self.n_off = n_on, n_off
        self.min_thresh = min_thresh  # floor covering compensation error (N)
        self.f_filt = np.zeros(3)
        self.mu = np.zeros(3)
        self.sigma = 0.0
        self.in_contact = False
        self._cnt_on = 0
        self._cnt_off = 0

    def calibrate(self, f_free):
        """f_free: (N,3) filtered free-space forces recorded before the move."""
        f_free = np.asarray(f_free, dtype=float)
        self.mu = f_free.mean(axis=0)
        cov = np.cov(f_free.T)
        # Largest eigenvalue bounds the variance along any projection direction
        self.sigma = float(np.sqrt(np.linalg.eigvalsh(cov).max()))
        self.f_filt = self.mu.copy()
        self.in_contact = False
        self._cnt_on = self._cnt_off = 0

    @property
    def f_on(self):
        return max(self.k_on * self.sigma, self.min_thresh)

    @property
    def f_off(self):
        return self.h_ratio * self.f_on

    def delay_estimate(self):
        """Approximate detection delay from filter lag and debounce."""
        return self.tau_f + (self.n_on - 1) * self.dt

    def update(self, f_comp, v_hat):
        self.f_filt += self.alpha * (np.asarray(f_comp, dtype=float) - self.f_filt)
        s = -float(np.dot(v_hat, self.f_filt - self.mu))  # force resisting motion

        if not self.in_contact:
            self._cnt_on = self._cnt_on + 1 if s > self.f_on else 0
            if self._cnt_on >= self.n_on:
                self.in_contact = True
                self._cnt_on = 0
        else:
            self._cnt_off = self._cnt_off + 1 if s < self.f_off else 0
            if self._cnt_off >= self.n_off:
                self.in_contact = False
                self._cnt_off = 0
        return self.in_contact


def guarded_move(robot, detector, direction, speed, max_dist, dt):
    """robot must provide: get_tcp_position(), get_compensated_force(),
    command_velocity(twist6), stop().
    Returns the latency-corrected trigger position, or None if no contact."""
    v_hat = np.asarray(direction, dtype=float)
    v_hat /= np.linalg.norm(v_hat)
    p0 = np.asarray(robot.get_tcp_position(), dtype=float)

    while True:
        p = np.asarray(robot.get_tcp_position(), dtype=float)
        if np.linalg.norm(p - p0) >= max_dist:
            robot.stop()
            return None                       # travel limit reached, no contact
        if detector.update(robot.get_compensated_force(), v_hat):
            robot.stop()
            # Correct for detection delay only. Compression (F_th / k_eff)
            # must be applied separately using a calibrated stiffness.
            return p - v_hat * speed * detector.delay_estimate()
        robot.command_velocity(np.concatenate([v_hat * speed, np.zeros(3)]))
        time.sleep(dt)
```

**Output**

`guarded_move` returns a 3D position estimate at the moment of first touch, corrected for filter and debounce delay, or `None` if the maximum travel distance was reached without contact. The delay estimate is a first-order approximation, since the actual filter delay depends on the size of the force step. [Inference] Validate the correction against a reference surface before relying on it for accuracy.

### Testing and Validation

1. **Free-space noise test.** Move through representative poses and speeds without contact and log the detection signal. Compute $\sigma$, worst-case offsets, and the false-trigger count over a long run.
2. **Reference contact test.** Contact a rigid surface (ideally with an independent force gauge) at several speeds and angles. Record detection latency, peak force, and trigger position.
3. **Repeatability test.** Repeat the probing move many times and compute the standard deviation of the recorded surface position.
4. **Environment variation.** Test against both stiff and compliant surfaces, since force rise rate and peak force depend on stiffness.
5. **Tool-change test.** Repeat after changing tools or payloads, since compensation parameters change.

| Metric | Definition |
| --- | --- |
| Detection latency | Time from first true contact to the detection flag |
| Peak contact force | Maximum force reached before the robot stops |
| False-positive rate | Spurious detections per unit time in free space |
| False-negative rate | Contacts missed at the specified force level |
| Localization repeatability | Standard deviation of the recorded contact position |

Behavior varies by robot controller, sensor, and tool, so treat thresholds as starting points that require empirical tuning on the target system.

### Failure Modes and Troubleshooting

| Symptom | Likely cause | Mitigation |
| --- | --- | --- |
| False triggers in free space | Threshold below noise plus compensation error; poor gravity compensation | Re-identify payload, re-zero sensor, raise $F_{min}$, increase debounce |
| Triggers only at certain orientations | Pose-dependent compensation error | Improve payload identification; use pose-dependent thresholds |
| Late detection and high peak force | Threshold too high; filter lag too large; slow stop | Lower threshold, raise the cutoff, reduce speed, improve stop deceleration |
| Detector chatters near threshold | No hysteresis | Add separate $F_{off}$ |
| Missed contact on gentle touch | Force rises too slowly for magnitude test | Add CUSUM or a lower threshold with slower approach |
| Detector blind during long contact | Adaptive baseline absorbed the contact force | Freeze the adaptive estimator while in contact |
| Spurious spikes after impact | Structural ringing in tool and sensor | Lower the cutoff, add a notch filter, stiffen the tool |
| Trigger position drifts between runs | Thermal drift or cable strain | Re-zero each session, secure the cable, warm up the sensor |
| Contact on upper arm not detected | Wrist sensor only measures forces at the tool | Add joint-torque or model-based residual detection |

### Design Guidelines

1. Re-zero the sensor and re-verify payload parameters at the start of each session and after every tool change.
2. Set thresholds from measured free-space noise and residual compensation error, never from the sensor's datasheet resolution alone.
3. Always use hysteresis, and add debouncing where false triggers are costly.
4. Pick the approach speed by combining detection latency, stopping distance, and environment stiffness so that the predicted peak force is acceptable.
5. Gate detection on task phase so that expected process contact is not treated as a collision.
6. Freeze any adaptive baseline whenever contact is suspected or confirmed.
7. Log the detection signal, threshold, and state for every contact event to support tuning and diagnosis.
8. For applications involving people, derive limits from the applicable standards and risk assessment, and use safety-rated functions for protection.

**Conclusion**

Reliable contact detection combines a clean force signal with a threshold designed around measured noise and compensation error. Hysteresis and debouncing stabilize the decision, while the robot's latency and the environment's stiffness determine the peak force at the moment of stopping. Simple static thresholds cover most guarded-move tasks, and adaptive, statistical, or model-based methods extend detection to demanding conditions. Human safety requires safety-rated force limiting in addition to any software detection.

**Related Topics**

- Payload identification and gravity compensation for F/T sensors
- Force control strategies: admittance, impedance, and hybrid force/position control
- Generalized momentum observers and external wrench estimation
- Collision detection and reaction strategies
- Peg-in-hole insertion and search strategies
- Slip detection and tactile sensing
- Collaborative robot safety standards (ISO 10218, ISO/TS 15066)
- Signal filtering, notch filters, and structural resonance handling