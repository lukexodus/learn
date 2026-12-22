## Force Control Applications


### Overview

A position-controlled industrial robot is very stiff. It tries to reach the commanded pose regardless of what is in the way. That is ideal in free space but a problem in contact: a tiny position error against a rigid part produces a large force. **Force control** closes a loop around measured (or estimated) contact force, torque or interaction behavior, so the robot regulates *how it touches* instead of only *where it goes*.

Typical uses are surface finishing (grinding, polishing, sanding, deburring), assembly (peg-in-hole, press-fit, connector mating), contact probing and part localization, hand guiding, drilling and screwing with axial pressure, and contact inspection with sensors or probes.

**Key Points**

- Force control is mainly needed when the **geometry is uncertain relative to the stiffness**: part tolerances, fixture error, tool wear and robot absolute-accuracy error that a position-only program cannot absorb.
- The achievable force-loop gain is bounded by contact stiffness, sampling time and total loop delay. Gains that work against a soft surface can go unstable against a stiff one.
- The sensing chain (zeroing, gravity compensation, frame transforms, filtering) usually decides success more than the control law does.
- Every force-controlled task needs explicit **stop conditions**: maximum force, maximum travel, timeout and lost-contact detection.
- Force control used for process quality is not a protective function. Human-protection force limits must be implemented and validated on certified safety channels.

### Contact Mechanics Fundamentals

**Environment model.** For many contacts a linear spring is a first approximation. With the surface at position $x_s$ along the contact normal and tool position $x$ (positive into the surface), the contact force is:

$$F = k_e\,\max(0,\; x - x_s)$$

where $k_e$ is the environment stiffness (including part, fixture, tool and sensor compliance).

**Position error becomes force error.** A robot with closed-loop position stiffness $k_r$ at the tool, pressing a surface of stiffness $k_e$, behaves like two springs in series. For a commanded penetration $\Delta x$ into the surface:

$$F = \frac{k_r k_e}{k_r + k_e}\,\Delta x \;\approx\; k_e\,\Delta x \quad (k_r \gg k_e)$$

Example: with $k_e = 100\ \text{N/mm}$, a $0.2\ \text{mm}$ positioning error gives roughly $20\ \text{N}$ of force. A robot with absolute accuracy of a few tenths of a millimeter cannot hold a $5\ \text{N}$ contact force by position control alone [Inference: absolute accuracy depends on robot model, calibration and work area].

**Impact at contact.** If a moving mass with effective mass $m_{eff}$ hits a spring of stiffness $k_e$ at speed $v$ without any active force regulation, energy balance ($\tfrac{1}{2}m_{eff}v^2 = \tfrac{1}{2}F^2/k_e$) gives an upper-bound estimate:

$$F_{imp} \approx v\sqrt{k_e\, m_{eff}}$$

For $v = 20\ \text{mm/s}$, $m_{eff} = 5\ \text{kg}$ and $k_e = 10^5\ \text{N/m}$: $F_{imp} \approx 0.02\times\sqrt{5\times10^5} \approx 14\ \text{N}$. Approach speed into contact is therefore a direct design parameter. Real robots have their own compliance and control behavior, so measure the actual peak.

**Friction and tangential effects.** Normal force sets the tangential friction limit ($F_t \le \mu F_n$). Sliding contacts show stick-slip, chatter and force ripple that the controller must tolerate or filter.

### Control Loop Reference

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 370" width="820" height="370" role="img">
<title>Admittance-Type Force Control Loop (svg_diagram)</title>
<rect x="0" y="0" width="820" height="370" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Admittance-Type Force Control Loop (svg_diagram)</text>
<rect x="20" y="110" width="130" height="60" rx="8" fill="#e8f0fe" stroke="#1a56db" stroke-width="2" />
<text x="85" y="136" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Task planner</text>
<text x="85" y="154" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Path, force setpoint</text>
<line x1="150" y1="140" x2="176" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#fc)" />
<text x="163" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">x_ref</text>
<circle cx="190" cy="140" r="14" fill="#ffffff" stroke="#333333" stroke-width="2" />
<text x="190" y="145" text-anchor="middle" font-family="sans-serif" font-size="14" fill="#111111">+</text>
<line x1="204" y1="140" x2="240" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#fc)" />
<text x="222" y="130" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">x_cmd</text>
<rect x="240" y="110" width="150" height="60" rx="8" fill="#e6f6ec" stroke="#1e8e3e" stroke-width="2" />
<text x="315" y="136" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Robot controller</text>
<text x="315" y="154" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Position loop, stiff</text>
<line x1="390" y1="140" x2="430" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#fc)" />
<rect x="430" y="110" width="170" height="60" rx="8" fill="#fff4e0" stroke="#e8710a" stroke-width="2" />
<text x="515" y="136" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Tool and environment</text>
<text x="515" y="154" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Contact stiffness k_e</text>
<line x1="515" y1="170" x2="515" y2="240" stroke="#333333" stroke-width="2" marker-end="url(#fc)" />
<text x="525" y="208" font-family="sans-serif" font-size="11" fill="#111111">contact force</text>
<rect x="430" y="240" width="170" height="60" rx="8" fill="#f3f3f3" stroke="#888888" stroke-width="2" />
<text x="515" y="266" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">F/T sensor</text>
<text x="515" y="284" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Raw wrench</text>
<line x1="430" y1="270" x2="390" y2="270" stroke="#333333" stroke-width="2" marker-end="url(#fc)" />
<rect x="240" y="240" width="150" height="60" rx="8" fill="#e8f0fe" stroke="#1a56db" stroke-width="2" />
<text x="315" y="266" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Condition</text>
<text x="315" y="284" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Zero, gravity, frame, filter</text>
<line x1="240" y1="270" x2="190" y2="270" stroke="#333333" stroke-width="2" marker-end="url(#fc)" />
<text x="215" y="260" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">F</text>
<rect x="20" y="240" width="170" height="60" rx="8" fill="#e6f6ec" stroke="#1e8e3e" stroke-width="2" />
<text x="105" y="266" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Admittance law</text>
<text x="105" y="284" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">D_d x_c' = F_d - F</text>
<line x1="105" y1="350" x2="105" y2="300" stroke="#333333" stroke-width="2" marker-end="url(#fc)" />
<text x="115" y="342" font-family="sans-serif" font-size="11" fill="#111111">F_d (setpoint)</text>
<polyline points="105,240 105,200 190,200 190,154" fill="none" stroke="#333333" stroke-width="2" marker-end="url(#fc)" />
<text x="112" y="195" font-family="sans-serif" font-size="11" fill="#111111">x_c (correction)</text>

<text x="620" y="205" font-family="sans-serif" font-size="11" fill="`#c5221f`">Independent limits and</text>

<text x="620" y="221" font-family="sans-serif" font-size="11" fill="`#c5221f`">stop conditions run outside</text>

<text x="620" y="237" font-family="sans-serif" font-size="11" fill="`#c5221f`">this loop (max force, travel,</text>

<text x="620" y="253" font-family="sans-serif" font-size="11" fill="`#c5221f`">timeout, lost contact)</text>

</svg>

### Force and Torque Sensing

#### Sensing Options

| Option | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| **6-axis wrist F/T sensor** | Strain gauge or capacitive elements between flange and tool | Full wrench, high bandwidth, good resolution | Cost, cabling, added mass and length, overload fragility, temperature drift, needs load compensation |
| **Joint torque sensing** (torque-sensing cobot arms) | Torque sensors in each joint | No external sensor, whole-arm contact awareness | Contact wrench is estimated through kinematics and dynamics, so it is less precise at the tool, and friction and model errors affect it |
| **Motor-current estimation** | Force inferred from drive current | No added hardware | Dominated by friction and gearbox effects, low accuracy [Inference: suitable for coarse contact detection, rarely for precise force regulation] |
| **Single-axis load cell** | Uniaxial strain | Simple, inexpensive | Only one axis, alignment-sensitive |
| **Pressure feedback** (pneumatic actuators) | Chamber pressure gives force | Robust, low cost | Hysteresis and friction in the actuator |
| **Passive compliance** (remote-center compliance, floating heads, spring flanges) | Mechanical compliance, no control loop | Very high effective bandwidth, no latency | Fixed stiffness, limited stroke, no force knowledge unless instrumented |
| **Constant-force actuators** (pneumatic or electric, mounted at the tool) | A local actuator regulates force | Mechanical-level bandwidth, decouples force from robot accuracy | Added hardware, single axis, extra payload |

**Choosing.** If the task needs only one regulated direction with fast response (for example sanding or polishing a surface), a constant-force actuator or compliant tool often outperforms a robot-level loop. If multiple axes must be regulated or the interaction must be monitored for traceability (assembly, press-fit), a wrist F/T sensor is the usual choice.

#### Wrench Frames and Transforms

A wrist sensor reports force $\mathbf{f}_S$ and torque $\boldsymbol{\tau}_S$ at the sensor origin in the sensor frame. The process needs the wrench **at the contact point** in a **task frame** (for example the surface normal).

Rotate into another frame with rotation matrix $R$ (sensor to target frame):

$$\mathbf{f}' = R\,\mathbf{f}_S, \qquad \boldsymbol{\tau}' = R\,\boldsymbol{\tau}_S$$

Move the reference point from the sensor origin $O$ to a contact point $P$ with $\mathbf{r}_{OP}$ the vector from $O$ to $P$ (same frame as the wrench):

$$\mathbf{f}_P = \mathbf{f}_O, \qquad \boldsymbol{\tau}_P = \boldsymbol{\tau}_O - \mathbf{r}_{OP}\times\mathbf{f}_O$$

A lateral force of $10\ \text{N}$ acting $150\ \text{mm}$ from the sensor origin produces about $1.5\ \text{N·m}$. Wrong tool-tip offsets therefore corrupt torque-based quantities (such as in-plane moment for peg-in-hole alignment) even when forces are correct.

#### Bias, Gravity and Load Compensation

The sensor measures the contact wrench **plus** the weight and inertia of everything mounted beyond it (tool, gripper, part), plus an electrical zero offset. Contact force estimate:

$$\mathbf{f}_c = \mathbf{f}_{meas} - \mathbf{f}_0 - m\,R^T\mathbf{g}$$



$$\boldsymbol{\tau}_c = \boldsymbol{\tau}_{meas} - \boldsymbol{\tau}_0 - \mathbf{c}\times\left(m\,R^T\mathbf{g}\right)$$

where $\mathbf{f}_0,\boldsymbol{\tau}_0$ are the sensor offsets, $m$ the payload mass, $\mathbf{c}$ the payload center of gravity in the sensor frame, $R$ the sensor-to-base rotation and $\mathbf{g}$ gravity in the base frame. During acceleration, an inertial term $m\,\mathbf{a}$ (and rotational terms) also appears. Slow contact motions make it small, but fast moves with heavy tools need dynamic compensation or a settled measurement.

Re-identify the payload whenever the tool or carried part changes. A part picked up mid-cycle changes both mass and center of gravity.

**Example: identify bias, mass and center of gravity by least squares**

Hold the robot in several well-spread orientations (at least three, with rotation about two non-parallel axes) with the tool in free air, and record the wrench each time. With $\mathbf{g}_i = R_i^T\mathbf{g}$ (gravity expressed in the sensor frame), the model is linear in the unknowns:

$$\mathbf{f}_i = \mathbf{f}_0 + m\,\mathbf{g}_i, \qquad \boldsymbol{\tau}_i = \boldsymbol{\tau}_0 - [\mathbf{g}_i]_\times\,(m\mathbf{c})$$

```python
import numpy as np


def skew(v):
    x, y, z = v
    return np.array([[0, -z, y],
                     [z, 0, -x],
                     [-y, x, 0]], float)


def identify_load(R_sensor_to_base_list, f_list, tau_list, g_base=(0.0, 0.0, -9.81)):
    """Least-squares identification of payload mass, CoG and sensor offsets.
    Unknown vector x = [m, f0(3), tau0(3), m*c(3)]  (10 unknowns).
    Inputs: forces in N, torques in N*m, all in the sensor frame, one sample per pose.
    Returns dict with mass_kg, cog_m, f0, tau0 and the rank of the system."""
    g_base = np.asarray(g_base, float)
    A, b = [], []
    for R, f, tau in zip(R_sensor_to_base_list, f_list, tau_list):
        gs = R.T @ g_base                                    # gravity in sensor frame
        A.append(np.hstack([gs.reshape(3, 1), np.eye(3), np.zeros((3, 3)), np.zeros((3, 3))]))
        b.append(np.asarray(f, float))
        A.append(np.hstack([np.zeros((3, 1)), np.zeros((3, 3)), np.eye(3), -skew(gs)]))
        b.append(np.asarray(tau, float))
    A = np.vstack(A)
    b = np.hstack(b)
    x, *_ = np.linalg.lstsq(A, b, rcond=None)
    m = x[0]
    return {
        "mass_kg": m,
        "f0": x[1:4],
        "tau0": x[4:7],
        "cog_m": x[7:10] / m if abs(m) > 1e-6 else None,
        "rank": int(np.linalg.matrix_rank(A)),               # expect 10 for good pose diversity
    }
```

If the rank is below 10, the poses do not vary the gravity direction enough in the sensor frame. Check the residual per pose and repeat if the mass differs noticeably from the weighed tool mass.

#### Filtering

Force signals contain sensor noise, robot vibration and process noise. A first-order low-pass filter is the common baseline:

$$F_f[k] = F_f[k-1] + \alpha\left(F[k] - F_f[k-1]\right), \qquad \alpha = \frac{T_s}{T_s+\tau_f}, \quad \tau_f = \frac{1}{2\pi f_c}$$

A filter adds phase lag and effectively adds delay to the force loop, which lowers the stable gain (see the stability section). Use the lowest filter lag that gives usable noise levels. Notch filters can remove known vibration frequencies such as spindle speed or structural resonances. Sensor sampling rates are commonly in the hundreds of hertz to kilohertz range, and robot external-command update rates are commonly in the range of a few milliseconds [Inference: highly vendor- and model-dependent, so check the interface specification].

### Control Strategies

| Strategy | Idea | Typical use | Notes |
| --- | --- | --- | --- |
| **Passive compliance** | Mechanical compliance absorbs error | Insertion with chamfers, polishing heads | No loop, no stability issues, limited adjustability |
| **Impedance control** | Robot behaves as a virtual mass-spring-damper about a reference | Cobots with torque control, contact tasks with unknown geometry | Inner loop in torque or high-rate position, force emerges from position error times stiffness |
| **Admittance control** | Measured force is converted into a motion correction on top of a position-controlled robot | Industrial position-controlled robots with an external sensor | Most common for industrial arms, depends on the robot's external-motion interface |
| **Direct (explicit) force control** | Controller output regulates force error on a constrained axis | Constant-force pressing and polishing | Sensitive to contact stiffness and delay, needs gain management |
| **Hybrid position/force control** | Some axes are position-controlled, others force-controlled, selected by a matrix | Surface following, sliding on a plane | Task frame must match the constraint geometry |
| **Parallel force/position control** | Force loop output is added to a position trajectory | Finishing along a path with force override | Force loop dominates in the constrained direction at steady state |

**Impedance model.** For deviation from a desired trajectory $\mathbf{x}_d$:

$$M\left(\ddot{\mathbf{x}}-\ddot{\mathbf{x}}_d\right) + D\left(\dot{\mathbf{x}}-\dot{\mathbf{x}}_d\right) + K\left(\mathbf{x}-\mathbf{x}_d\right) = \mathbf{f}_{ext}$$

In steady-state contact, force is approximately $K$ times the position deviation, so a low $K$ on the contact axis gives a small force per millimeter of error, which is the property that makes impedance control tolerant of geometry errors.

**Admittance model.** The robot stays position-controlled. A virtual dynamics block turns force error into a position correction $\mathbf{x}_c$ that is added to the reference:

$$M_d\,\ddot{\mathbf{x}}_c + D_d\,\dot{\mathbf{x}}_c + K_d\,\mathbf{x}_c = \mathbf{f}_{ext} - \mathbf{f}_d$$

(sign conventions vary; the examples below use a convention where positive motion goes into the surface and force is the pressing force). With $K_d = 0$ and negligible $M_d$, this reduces to a velocity law $\dot{x}_c = (F_d - F)/D_d$. Integrating that velocity gives **integral action on force error**, which removes steady-state force error without a separate integrator.

**Hybrid control.** With a diagonal selection matrix $S$ (1 on force-controlled axes, 0 on position-controlled axes) in a task frame aligned with the constraint:

$$\dot{\mathbf{x}}_{cmd} = (I-S)\,\dot{\mathbf{x}}_{traj} + S\,K_f\left(\mathbf{f}_d-\mathbf{f}\right)$$

For a flat surface, the normal axis is force-controlled and the two tangential axes follow the path. If the surface orientation changes along the path, the task frame and $S$ must change with it.

**Hand guiding as a limit case.** Setting the stiffness to zero and a small virtual damping makes the robot move in the direction the operator pushes, with a velocity proportional to the applied force.

### Stability and Gain Selection

**Force loop on a spring.** Take a velocity-type admittance law $v = (F_d - F)/D_d$ against a spring $F = k_e x$ (surface at $x=0$, robot lag ignored). In continuous time, $\dot{F} = k_e v$, giving a first-order response with time constant:

$$\tau = \frac{D_d}{k_e}$$

Higher stiffness gives a faster loop. Discretized with sample time $T_s$:

$$F_{k+1} = F_k + a\left(F_d - F_{k-d}\right), \qquad a = \frac{k_e T_s}{D_d}$$

where $d$ is the number of samples of loop delay (sensor, communication, filter, robot interpolation).

| Loop delay $d$ | Stability condition (simplified model) |
| --- | --- |
| 0 samples | $0 < a < 2$ |
| 1 sample | $0 < a < 1$ |
| larger | progressively tighter |

For $d = 1$ the characteristic equation $z^2 - z + a = 0$ has root magnitude $\sqrt{a}$ when the roots are complex, which gives the bound $a<1$. In practice choose $a$ well below the limit, such as $0.3$ to $0.5$, to leave margin for robot lag, filter lag and stiffness uncertainty [Inference: margin choice is an engineering practice, not a standard requirement]. Under these assumptions, the closed-loop time constant is approximately $T_s/a$.

**Worked example.** $k_e = 100\ \text{N/mm} = 10^5\ \text{N/m}$, $T_s = 4\ \text{ms}$, target $a = 0.3$:

$$D_d = \frac{k_e T_s}{a} = \frac{10^5\times0.004}{0.3} \approx 1333\ \text{N·s/m}$$

The equivalent proportional gain is $K_f = 1/D_d \approx 0.75\ \text{mm/s per N}$, and the time constant is about $13\ \text{ms}$.

Applying the **same** $D_d$ to a soft surface of $k_e = 5\ \text{N/mm} = 5000\ \text{N/m}$ gives $a = 0.015$ and a time constant of $D_d/k_e \approx 0.27\ \text{s}$, which is stable but sluggish. This is why a gain tuned on a stiff surface behaves differently on a soft one, and why gains should be scheduled on stiffness.

**Estimate stiffness during the touch phase.** After contact is detected, continue a short, slow move and fit a line to force versus position:

$$\hat{k}_e = \frac{\sum_i (x_i-\bar{x})(F_i-\bar{F})}{\sum_i (x_i-\bar{x})^2}$$

Then set $D_d = \hat{k}_e T_s / a$ and clamp it to a validated range. Where the surface stiffness varies strongly along a path (for example thin-walled or sprung parts), schedule gains by region or re-estimate periodically.

**Other stability factors**

- **Contact transitions.** The loop is open in free space and closes at contact. Use a slow approach, a guarded move, then ramp the force setpoint instead of stepping it.
- **Tool and robot dynamics.** Flexible tools, long extensions and robot joint compliance add resonances. Lower the gain or add a notch.
- **Friction.** Stick-slip in sliding contacts can look like force oscillation. Do not tune it out with higher gain.
- **Saturations.** Limit velocity and total correction $x_c$ so a lost contact does not drive the tool unboundedly.

### Implementation Example: Force-Controlled Axis

The controller below regulates pressing force along one task-frame axis (positive $x_c$ moves into the surface, force is the positive pressing force). The `step` function runs once per control cycle, and the returned correction is added to the nominal position target through the robot's external-motion or offset interface (name and rate depend on the controller).

```python
from dataclasses import dataclass
import numpy as np


class LowPass:
    def __init__(self, fc_hz: float, ts: float):
        tau = 1.0 / (2.0 * np.pi * fc_hz)
        self.alpha = ts / (ts + tau)
        self.y = None

    def __call__(self, x: float) -> float:
        self.y = x if self.y is None else self.y + self.alpha * (x - self.y)
        return self.y


@dataclass
class ForceStatus:
    in_band: bool = False
    over_force: bool = False
    lost_contact: bool = False
    at_travel_limit: bool = False


class ForceAxis:
    """Velocity-type admittance on one axis (integral action on force error).
    Convention: positive x_c and positive force are INTO the surface."""

    def __init__(self, ts, damping_ns_per_m, v_max_m_s, x_min_m, x_max_m,
                 f_abort_n, band_n=1.0, lost_contact_frac=0.2):
        self.ts = ts
        self.d = damping_ns_per_m
        self.v_max = v_max_m_s
        self.x_min, self.x_max = x_min_m, x_max_m
        self.f_abort = f_abort_n
        self.band = band_n
        self.lost_frac = lost_contact_frac
        self.x_c = 0.0
        self.status = ForceStatus()

    def set_damping_from_stiffness(self, k_est_n_per_m, a=0.3,
                                   d_min=50.0, d_max=1.0e5):
        """Gain scheduling on estimated contact stiffness (clamped)."""
        self.d = float(np.clip(k_est_n_per_m * self.ts / a, d_min, d_max))

    def step(self, f_filtered_n: float, f_desired_n: float) -> float:
        s = ForceStatus()
        if f_filtered_n > self.f_abort:                       # independent abort check
            s.over_force = True
            self.status = s
            return self.x_c                                    # caller must retract or stop

        err = f_desired_n - f_filtered_n
        v = float(np.clip(err / self.d, -self.v_max, self.v_max))
        x_new = self.x_c + v * self.ts

        if x_new >= self.x_max or x_new <= self.x_min:        # excursion limit reached
            x_new = float(np.clip(x_new, self.x_min, self.x_max))
            s.at_travel_limit = True
            if f_filtered_n < self.lost_frac * f_desired_n:   # at limit and no force
                s.lost_contact = True

        self.x_c = x_new
        s.in_band = abs(err) <= self.band
        self.status = s
        return self.x_c
```

**Testing the controller offline** with a simple contact model before touching hardware:

```python
import numpy as np


def simulate(k_env=1.0e5, ts=0.004, a=0.3, f_des=20.0, t_end=1.0,
             approach_speed=0.005, noise_n=0.05, delay_samples=1,
             contact_thr_n=2.0, seed=0):
    """Surface at x = 0, tool starts 2 mm above it. Position is perfectly tracked
    (robot lag ignored), so this checks the loop logic and gain margins only."""
    rng = np.random.default_rng(seed)
    d = k_env * ts / a
    x = -0.002
    buf = [0.0] * delay_samples
    engaged = False
    log = []
    for k in range(int(t_end / ts)):
        f_true = k_env * max(0.0, x)
        buf.append(f_true + rng.normal(0.0, noise_n))
        f_used = buf.pop(0)                         # measurement delayed by delay_samples
        if not engaged and f_used < contact_thr_n:
            v = approach_speed                      # guarded approach in free space
        else:
            engaged = True
            v = float(np.clip((f_des - f_used) / d, -0.02, 0.02))
        x += v * ts
        log.append((k * ts, x, f_true))
    return np.array(log)
```

Run it with `a` values from 0.2 to 1.2 and `delay_samples` of 0, 1 and 2. In this simplified model, behavior should change from smooth convergence at small `a`, to oscillation as `a` approaches the delay-dependent limit, to divergence beyond it [Inference: exact behavior depends on the model; the point of the exercise is to see the margin before tuning on hardware].

### Contact Task Lifecycle

Every force-controlled operation follows the same stages. Make each stage explicit in the state machine, with its own entry action, exit condition, timeout and fault code.

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Approach: Start
    Approach --> Guarded: At standoff pose
    Guarded --> Engage: Contact detected
    Guarded --> Fault: Travel exhausted, no contact
    Engage --> Process: Force in band
    Engage --> Fault: Timeout or over force
    Process --> Retract: Task complete
    Process --> Recover: Contact lost or no progress
    Recover --> Process: Recovered
    Recover --> Fault: Retries exhausted
    Retract --> Idle: At clear position
    Fault --> Retract: Safe retract and reset
```

**Guarded move (touch detection).** Move along the approach direction at a low speed until the filtered force exceeds a threshold or a maximum travel is reached. Pick the threshold above noise and drift:

$$F_{th} = F_{drift} + n\,\sigma_F, \qquad n \approx 4\text{ to }6$$

where $\sigma_F$ is the force noise standard deviation measured in free air with the tool moving, and $F_{drift}$ the expected zero drift between zeroing events. Require the condition over a few consecutive samples to reject spikes, and record the position at which contact was detected, since this is often valuable process data (surface height).

```plaintext
// Illustrative pseudocode; map to your controller's language and external-motion interface.
FUNCTION guarded_move(direction, speed, f_threshold, max_travel, timeout)
    zero_force_sensor_with_load_compensation()          // bias removal in free air, tool not touching
    start_pos = current_position()
    t0 = now()
    consecutive = 0
    command_velocity(direction * speed)
    LOOP
        f = filtered_contact_force_along(direction)
        IF f > f_threshold THEN consecutive += 1 ELSE consecutive = 0
        IF consecutive >= N_CONFIRM THEN
            stop_motion()
            RETURN CONTACT, current_position()
        IF distance(start_pos, current_position()) > max_travel THEN
            stop_motion(); RETURN NO_CONTACT
        IF now() - t0 > timeout THEN
            stop_motion(); RETURN TIMEOUT
        IF f > F_ABORT THEN
            stop_motion(); RETURN OVERFORCE
    END LOOP
```

**Engage.** Ramp the force setpoint from the touch threshold to the process value over a defined time rather than stepping it, which limits overshoot. Declare "in band" only after the force has remained inside a tolerance band for a minimum time.

### Application: Surface Finishing

Grinding, sanding, polishing and deburring depend on **contact pressure** and **relative speed**. Removal depth is often described by Preston's empirical relation:

$$\frac{dh}{dt} = k_P\,p\,v_{rel}, \qquad p = \frac{F_n}{A_c}$$

where $h$ is removed thickness, $p$ contact pressure, $F_n$ normal force, $A_c$ contact area, $v_{rel}$ relative speed and $k_P$ an empirical coefficient specific to the material pair, abrasive, and conditions. The dwell time needed for a target depth is then $t = h/(k_P\,p\,v_{rel})$. Since removal scales with pressure, holding $F_n$ constant while the tool wears or the surface varies is what makes the result uniform.

**Typical design elements**

| Element | Practice |
| --- | --- |
| **Force direction** | Normal to the local surface. Take the normal from the CAD/CAM path, or estimate it from a few probing touches. |
| **Path** | Generated with the tool at or slightly beyond the surface, so the force loop always has contact to regulate. |
| **Control** | Force-controlled on the normal axis, position-controlled along the path, orientation compliant or tracking the normal. |
| **Tool wear** | The force loop absorbs shrinking abrasive thickness. Monitor the accumulated correction as a wear indicator and trigger tool replacement. |
| **Contact area** | Pressure depends on contact area. Tilted or edge contact changes $A_c$ and therefore the removal rate, so keep tool orientation stable. |
| **Speed** | Limit path speed so the force loop (bandwidth limited by stiffness, sample time and delay) can follow surface curvature. Curvature and speed together set the required normal acceleration. |
| **Edges** | Reduce speed and force setpoint near edges and corners, where contact area and geometry change abruptly. |
| **Hybrid tools** | For high-bandwidth requirements, put a constant-force actuator at the tool and use the robot for coarse positioning. |

Process parameters (force, speed, spindle or belt speed, abrasive grade, dwell) are empirical and must be validated on the actual parts with surface-quality measurements.

### Application: Assembly and Insertion

Insertion tasks (peg-in-hole, shaft into bearing, connector mating, snap-fit) combine a position uncertainty larger than the clearance with a need to limit contact force.

**Geometry of insertion.** For a cylindrical peg of diameter $d$ and engaged length $L$ entering a hole of diameter $D$, the maximum tilt before the peg jams on opposite hole edges satisfies the two-point contact geometry:

$$L\sin\theta + d\cos\theta = D \quad\Rightarrow\quad \theta_{max}\approx\frac{D-d}{L}\ \text{for small }\theta$$

Tighter clearance or deeper engagement therefore requires better angular alignment. Friction, lateral misalignment and compliance center location determine whether the peg self-aligns or wedges. Jamming risk rises with the friction coefficient, the engaged length-to-diameter ratio, tilt and lateral offset relative to the clearance. Chamfers on the peg or hole increase the capture range, and a compliance center near the peg tip helps self-alignment.

**Strategies**

| Strategy | Description | Notes |
| --- | --- | --- |
| **Passive compliance** | Compliant wrist or remote-center-compliance device | No force loop needed for small errors, adds a fixed compliance |
| **Force-guided insertion** | Press along the axis with force limits, use lateral forces and moments to drive alignment corrections | Needs an F/T sensor and a task frame at the peg tip |
| **Search patterns** | Move laterally in a spiral, raster or randomized pattern while pressing lightly until the peg drops into the hole | Robust when the position error is larger than the capture range |
| **Tilt and wiggle** | Small oscillation about the tip to ease entry | Parameters (amplitude, frequency) are part-specific |
| **Learned or optimized parameters** | Tune force and search parameters from data | Validate on the full tolerance range |

**Spiral search path generation**

```python
import numpy as np


def spiral_offsets(pitch_mm: float, r_max_mm: float, step_mm: float):
    """Archimedean spiral r = b*theta with b = pitch/(2*pi).
    Points are spaced roughly step_mm along the path. Choose pitch smaller than the
    capture radius (hole clearance plus chamfer) so the hole cannot be stepped over."""
    b = pitch_mm / (2.0 * np.pi)
    pts = [(0.0, 0.0)]
    theta = 0.0
    while True:
        r = b * theta
        if r > r_max_mm:
            break
        pts.append((r * np.cos(theta), r * np.sin(theta)))
        # arc length element ds = sqrt(r^2 + b^2) dtheta
        theta += step_mm / np.hypot(r, b)
    return np.array(pts)
```

**Insertion supervisor (pseudocode)**

```plaintext
// Press with a light axial force while following the spiral; detect the drop-in by position progress.
FUNCTION insert(recipe)
    guarded_move(DOWN, recipe.approach_speed, recipe.f_touch, recipe.max_travel, recipe.timeout)
    z_touch = current_z()
    enable_force_control(axis = Z, setpoint = recipe.f_search)          // light press
    FOR EACH offset IN spiral_offsets(recipe.pitch, recipe.radius, recipe.step)
        move_lateral_to(x_touch + offset.x, y_touch + offset.y)         // while force loop holds Z force
        IF z_touch - current_z() > recipe.entry_depth THEN              // peg dropped into the hole
            BREAK
        IF force_magnitude_lateral() > recipe.f_lateral_max THEN
            RETURN JAMMED
    END FOR
    IF NOT entered THEN RETURN SEARCH_FAILED
    set_force_setpoint(axis = Z, recipe.f_insert)                        // push to full depth
    WAIT UNTIL depth >= recipe.final_depth OR force > recipe.f_max OR timeout
    IF depth >= recipe.final_depth AND force_in_final_window() THEN RETURN OK
    RETURN INSERT_FAILED
```

### Application: Press-Fit and Process Monitoring

Press-fit, clip installation and snap-fit operations are quality-controlled by their **force versus displacement signature**. A conforming insertion follows a characteristic curve (initial engagement, rising force through the fit length, a final seating or snap event). Deviations point to wrong parts, burrs, misalignment or missing components.

```python
from dataclasses import dataclass
import numpy as np


@dataclass(frozen=True)
class Checkpoint:
    x_mm: float
    f_min_n: float
    f_max_n: float


def check_press_curve(x_mm, f_n, checkpoints, f_final_window, x_final_window):
    """x_mm must be monotonically increasing (insertion depth); f_n is the force sample at each x.
    Returns (ok, reasons)."""
    x = np.asarray(x_mm, float)
    f = np.asarray(f_n, float)
    reasons = []
    if x.size < 5 or np.any(np.diff(x) <= 0):
        return False, ["CURVE_INVALID"]

    for cp in checkpoints:
        if cp.x_mm < x[0] or cp.x_mm > x[-1]:
            reasons.append(f"CHECKPOINT_NOT_REACHED@{cp.x_mm}")
            continue
        fi = float(np.interp(cp.x_mm, x, f))
        if not (cp.f_min_n <= fi <= cp.f_max_n):
            reasons.append(f"OUT_OF_ENVELOPE@{cp.x_mm}:{fi:.1f}N")

    f_end = float(f[-1])
    x_end = float(x[-1])
    if not (f_final_window[0] <= f_end <= f_final_window[1]):
        reasons.append(f"FINAL_FORCE_{f_end:.1f}N")
    if not (x_final_window[0] <= x_end <= x_final_window[1]):
        reasons.append(f"FINAL_DEPTH_{x_end:.2f}mm")

    return (len(reasons) == 0), reasons
```

Record the full curve with part serial, recipe version and timestamp for traceability. Envelope limits should be derived from a statistically meaningful sample of known-good parts and reviewed when the supplier or process changes.

### Application: Contact Probing, Localization and Calibration

Touching a surface with a guarded move yields a position measurement without a camera.

- **Surface height or datum finding.** One touch gives a coordinate along the approach axis. Repeated touches at multiple positions give a fitted plane.
- **Part localization.** Touch several faces to compute the part pose, then update a work-object (user frame) for the program.
- **Tool center point verification.** Touch a reference feature from different orientations and check for consistency.
- **Probing accuracy** depends on approach speed (latency creates overshoot beyond the true contact point), repeatability of the contact detection threshold and sensor drift. Probe slowly in the final approach and use the same speed and direction for calibration and measurement so that systematic detection lag cancels.

### Application: Hand Guiding

An admittance law with near-zero stiffness lets an operator push the robot by hand:

$$\dot{\mathbf{x}}_c = \frac{1}{D_d}\left(\mathbf{f}_{ext}-\mathbf{f}_{deadband}\right)$$

Design elements: a force deadband to prevent drift from sensor offset, direction locking (lock rotations or select translations only), velocity limits, virtual walls or workspace limits, and gain differences between translation and rotation. Hand-guided operation is a collaborative mode governed by safety requirements (for example a safety-rated enabling device and monitored speed, per the applicable edition of ISO 10218 [verify applicable edition and requirements]), so the software function sits on top of a validated safety configuration.

### Other Contact Applications

| Application | Control approach | Key considerations |
| --- | --- | --- |
| **Drilling and countersinking** | Axial force or feed regulation, thrust-force monitoring | Tool breakthrough causes a sudden force drop, so detect it and limit the feed to avoid plunge. Clamp force on the workpiece is often a separate function. |
| **Screwdriving** | Axial push force plus torque/angle monitoring on the driver | Maintain axial pressure to prevent cam-out. Process result (torque, angle, OK/NOK) is stored per fastener. |
| **Contact inspection** (ultrasonic or eddy-current probes, profilometers) | Constant normal force along a path | Probe coupling quality depends on force and tilt. Include orientation compliance. |
| **Deburring** | Force-compliant spindle plus path following | Burr size variation changes the load, so use force regulation with feed override from spindle load. |
| **Composite layup / roller pressing** | Constant pressure along a path | Pressure uniformity and roller orientation. Often uses a compliant or force-regulated end effector. |
| **Handling flexible parts** (cables, wires, gaskets) | Compliance plus force thresholds | Detect snagging, tension and insertion resistance. |
| **Door and fixture opening, machine tending** | Compliance with force limits | Unknown latch positions and clamp states. Stop on unexpected force. |

### Vendor and Framework Implementations

Industrial robot manufacturers and sensor vendors offer force-control options, and collaborative arms often ship with built-in compliance modes. Exact names, capabilities, update rates and licensing change between products and versions, so use the vendor's current documentation.

| Platform | Typical mechanism | Notes |
| --- | --- | --- |
| **ABB** | Force-control software options for assembly and machining applications | Combined with a supported F/T sensor [verify options for your controller generation] |
| **FANUC** | Force-control software with a force sensor | Parameter-based force-control instructions in the teach pendant environment [verify] |
| **KUKA** | ForceTorqueControl technology package; impedance modes on the LBR iiwa | Sunrise-based iiwa provides Cartesian impedance control modes [verify] |
| **Universal Robots** | `force_mode` script command, built-in force and torque estimation at the tool, optional external F/T sensors | See the example below |
| **Franka (libfranka)** | Torque-level interface for custom Cartesian impedance controllers | Control loop runs at the robot's real-time rate, with strict timing requirements [verify specifics] |
| **ROS 2** | `ros2_control` with an admittance controller, a force/torque sensor broadcaster, and Cartesian compliance controllers from community packages | Availability, real-time behavior and hardware-driver support depend on the distribution and driver [verify] |

**Example: force mode on a collaborative arm (URScript style).** In this interface a selection vector marks which axes of a task frame are compliant, the wrench gives the target force on those axes, and the limits give a speed cap on compliant axes (and a deviation cap on the others). Behavior and argument semantics can differ across software versions, so check the script manual.



```
# Press downward with about 20 N along the task-frame z axis while holding other axes in position.
task_frame      = p[0, 0, 0, 0, 0, 0]       # task frame relative to the base (here: aligned with base)
selection_vec   = [0, 0, 1, 0, 0, 0]        # z axis is force-controlled
wrench          = [0, 0, -20, 0, 0, 0]      # sign depends on the task-frame z direction
force_type      = 2                         # frame is not transformed
limits          = [0.1, 0.1, 0.05, 0.35, 0.35, 0.35]   # speed caps (m/s, rad/s) or deviation limits

force_mode(task_frame, selection_vec, wrench, force_type, limits)
# ... motion commands, e.g. sideways moves for a sliding task, run under force mode ...
end_force_mode()
```

Do not run unverified force-mode parameters on real hardware without checking the force direction in a slow, guarded test.

### PLC and Cell Integration

A force-controlled task is usually triggered by a cell PLC and executed by the robot controller. Keep the interface small and explicit.

**Command parameters (PLC to robot)**

| Field | Meaning |
| --- | --- |
| `RecipeId` | Selects a validated force-process recipe (setpoints, limits, geometry) |
| `ForceSetpoint_N` | Target contact force (range-checked on the robot side) |
| `ForceAbort_N` | Hard abort limit |
| `ApproachSpeed_mm_s` | Speed during the guarded move |
| `MaxTravel_mm` | Maximum guarded or search travel |
| `Timeout_ms` | Per-stage timeout |
| `CmdSeq` | Sequence number, incremented after the data is stable |

**Status and results (robot to PLC)**

| Field | Meaning |
| --- | --- |
| `State` | Idle, approach, guarded, engage, process, retract, fault |
| `InContact`, `ForceInBand` | Process state flags |
| `ForceFiltered_N` | Filtered contact force for HMI and trending |
| `Depth_mm` | Axial position or insertion depth relative to the touch point |
| `ResultCode` | Structured outcome (see table below) |
| `AckSeq`, `DoneSeq` | Echoes of the command sequence |
| `Heartbeat` | Link supervision |

The **sequence-counter echo handshake** works as follows: the sender writes the command data and then increments a sequence number. The receiver echoes it in an acknowledgment field when it accepts the command and in a done field when it finishes, so the sender knows exactly which command completed and stale bits cannot be misread.

```mermaid
sequenceDiagram
    participant PLC as Cell PLC
    participant ROB as Robot Controller
    participant FT as Force Loop and F/T Sensor
    PLC->>ROB: CmdSeq = n with RecipeId and limits
    ROB-->>PLC: AckSeq = n
    ROB->>ROB: Move to standoff pose
    ROB->>FT: Zero sensor with load compensation
    ROB->>FT: Guarded move at approach speed
    FT-->>ROB: Contact detected at position z0
    ROB->>FT: Engage, ramp force to setpoint
    FT-->>ROB: Force in band
    ROB->>FT: Process: path under force control
    FT-->>ROB: Force trace and depth
    ROB->>ROB: Evaluate result against limits
    ROB-->>PLC: Result code and process data
    ROB-->>PLC: DoneSeq = n
    ROB->>ROB: Retract to clear position
```

**Result codes** (cell-defined example)

| Code | Meaning | Typical response |
| --- | --- | --- |
| 0 | OK | Continue |
| 10 | No contact within travel | Check part presence and fixture, retry once |
| 11 | Contact lost during process | Recover or abort the operation |
| 12 | Over-force abort | Retract, alarm, require acknowledgment |
| 13 | Timeout | Retract, alarm |
| 14 | Jam or no progress | Retry a defined number of times, then alarm |
| 15 | Sensor fault or implausible reading | Stop force operations, alarm |
| 16 | Out of process window (for example press curve) | Reject the part, store the data |
| 17 | Parameter out of range | Reject the command, no motion |

**Interface rules**

- Validate every setpoint and limit against absolute ranges on the robot side before use. A recipe or message from outside the robot is untrusted input.
- Keep the abort threshold independent of the control loop so a controller bug or tuning error cannot disable it.
- Use event-based confirmation with timeouts. Do not use fixed waits to assume a force has been reached.
- Mirror the force status, result code and process data to the PLC so cell-wide diagnostics and traceability are possible.
- Version recipes and tie them to the robot program version.

### Safety

**Force control is a process function, not a safeguard.** A soft or compliant controller does not by itself make a robot safe near people. Contact forces and pressures must be assessed for the real tool geometry, speed and body regions involved, and protective functions must run on certified channels.

- **Collaborative contact limits.** ISO/TS 15066 provides guidance on permissible contact forces and pressures by body region for collaborative operation, and its content is being integrated into the revised ISO 10218 series [verify the editions and requirements applicable to your project]. Tool geometry (sharp edges, small contact areas) can make force limits meaningless without a pressure assessment.
- **Independent monitoring.** Maximum force, speed and workspace limits should be enforced independently of the force controller. Where a force or torque limit protects people, use a safety-rated function with the required performance level, per ISO 10218 and ISO 13849 / IEC 62061.
- **Sensor integrity.** A standard F/T sensor is not necessarily safety-rated. Cross-check against a second measurement (joint torques, motor current, a second sensor) for any function that matters, and treat a stuck or drifting signal as a fault.
- **Loss of contact and runaway.** Bound the total position correction and velocity of the force loop. An unbounded integrator driving into a cleared space can cause a large motion.
- **Stored energy and tool hazards.** Spindles, abrasive belts and clamps remain hazardous when force regulation fails. Define the tool state (stop, retract, de-energize) for each failure.
- **Hand guiding** requires the appropriate safeguards and enabling devices determined by the risk assessment.

This reference is not a substitute for a documented risk assessment and competent validation.

### Fault Handling and Recovery

| Fault | Detection | Recommended reaction |
| --- | --- | --- |
| No contact | Travel limit reached without threshold crossing | Stop, report, check part presence, retry once |
| Over-force | Filtered or raw force above the abort limit | Immediate stop and retract along the approach axis, require acknowledgment |
| Contact lost mid-process | Force below a fraction of the setpoint with the correction at its limit | Stop path advance, retract or re-engage within a retry budget |
| Force oscillation | Force variance above a limit, spectral peak | Reduce gain or speed, report instability, stop if persistent |
| Sensor drift or offset | Free-air reading beyond tolerance at a reference pose | Re-zero if allowed, otherwise block production |
| Sensor overload | Reading near sensor capacity | Stop, inspect the sensor and mounting |
| Wrong payload data | Systematic force offset that changes with orientation | Re-identify the load, block until corrected |
| Communication loss (external sensor or PLC) | Heartbeat or timeout | Safe state with a defined retract, alarm |
| Part or tool damage | Process-curve deviation, wear indicator | Reject part, flag the tool |

**Recovery design.** After a stop the software may not know whether the tool is in contact. A recovery routine should read the current force, back off along a known safe direction using a guarded motion, and verify free air before resuming. State machines should be restartable from any state.

### Diagnostics and Process Data

- Log force, position, velocity, correction $x_c$, state and timestamp at a fixed rate for every operation (or at least for failures and a sample of successes).
- Trend **contact stiffness estimates**, **accumulated correction** (tool wear), **peak force at contact** and **time to engage**. Drift in these values warns of tool wear, fixture shift or part variation.
- Store press-fit or insertion curves with serial numbers and recipe versions for traceability.
- Report a structured result code with the controller's native error number, and map both to operator messages.

### Commissioning and Tuning Procedure

1. **Mechanical checks.** Rigid sensor mounting, strain-relieved cable, tool and sensor not touching anything unintentionally, correct tool flange torque.
2. **Frames and tool data.** Verify the tool center point and the sensor frame orientation. Push the tool gently in each direction and confirm the sign and axis of the measured force.
3. **Load identification.** Run the load identification routine (mass, center of gravity, offsets), compare with the weighed tool, and store results with the tool definition.
4. **Noise and drift.** Measure force noise in free air with the robot moving and at rest. Set filter cutoff and contact thresholds from these numbers.
5. **Loop timing.** Measure real end-to-end latency (sensor sample to robot motion response) with a step test. Use this value, not the nominal interface rate, in the stability calculation.
6. **Stiffness measurement.** Probe the real part and fixture, estimate $k_e$, and set initial damping from $D_d = k_eT_s/a$ with a conservative $a$.
7. **Low-force tuning.** Tune on the actual surface at a low setpoint with low travel limits, increase the setpoint stepwise, and check overshoot at the touch transition and in-band settling time.
8. **Stop-condition tests.** Deliberately trigger over-force, no-contact, lost-contact and timeout conditions and verify the documented reactions.
9. **Process validation.** Measure the actual quality outcome (surface finish, insertion success rate, press-fit curve) across the full tolerance range of parts, tool wear states and fixture positions.
10. **Soak test.** Run many cycles and watch for sensor drift, filter or gain issues and tool wear effects.
11. **Simulation.** Use the vendor's offline tools or a custom contact simulation for logic and gain-margin tests [fidelity of contact simulation is limited, so real-hardware validation remains necessary].

### Design Guidelines and Anti-Patterns

**Guidelines**

- Pick the simplest mechanism that meets the requirement: passive compliance or a constant-force actuator before a full robot-level force loop where one axis and high bandwidth suffice.
- Zero the sensor (with load compensation) in free air immediately before each contact sequence, and re-identify the payload whenever the carried load changes.
- Approach contact slowly with a guarded move, then ramp the force setpoint.
- Schedule gains on measured or estimated contact stiffness, and size them using the measured end-to-end loop delay.
- Bound correction travel, velocity and force with limits that are independent of the control loop.
- Express forces at the contact point in a task frame that matches the constraint geometry.
- Keep process parameters in versioned, validated recipes with range checks.
- Return distinct result codes for no contact, lost contact, over-force, jam and sensor faults.

**Anti-patterns**

- Using one set of gains for every surface stiffness.
- Ignoring filter and communication delay in the stability analysis.
- Skipping gravity and payload compensation, or leaving stale payload data after the tool or part changes.
- Stepping the force setpoint at first contact.
- Treating a force-control abort as a safety function.
- Allowing the force loop to integrate without a travel limit.
- Programming the robot to "just push harder" when a position error exists, instead of regulating force.
- Using motor-current estimates for precise force regulation.
- Tuning against a soft or dummy surface and deploying on the real stiff part.
- Setting contact thresholds without measuring the noise and drift of the real sensor.

**Conclusion**

Force control converts position uncertainty into regulated contact behavior. Reliable applications start with a clean sensing chain (rigid mounting, bias and load compensation, correct frames, minimal filter lag), choose a control strategy that matches the interaction (passive compliance, impedance, admittance, hybrid or parallel force/position), and size gains from the measured contact stiffness, sample time and loop delay with a margin below the stability limit. Every contact operation should follow a defined lifecycle of approach, guarded touch, engagement, process and retract, with independent limits, structured result codes and recovery behavior. Safety-relevant force limits belong on certified channels, and process quality should be verified with measurements across the real tolerance range of parts and tools.

**Related Topics**

- Impedance and admittance control design for torque-controlled and position-controlled robots
- Force/torque sensor calibration, temperature drift and overload protection
- Payload identification and robot dynamic model calibration
- Contact stiffness estimation and adaptive gain scheduling
- Peg-in-hole strategies: compliance center design, search patterns and learning-based insertion
- Robotic grinding, polishing and deburring process modeling
- Press-fit and screwdriving process monitoring and traceability
- Collaborative operation contact limits (ISO 10218, ISO/TS 15066) and functional safety
- Constant-force actuators and active compliance end effectors
- Real-time interfaces for external motion control and ROS 2 `ros2_control`