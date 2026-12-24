## PID Control for Mobile Robots


### Overview

**PID (Proportional-Integral-Derivative) control** is a feedback control law that computes a command from the error $e(t) = r(t) - y(t)$ between a reference $r(t)$ and a measured output $y(t)$. In Autonomous Mobile Robots (AMRs), PID is the workhorse of the low-level motion stack. It closes the loops on wheel speed, heading, cross-track error, and, in some designs, the along-track speed and position of the vehicle.

**Key Points**

- PID is model-free in the sense that it does not require an accurate plant model, but it works best when the plant is well approximated by a low-order system (first- or second-order plus delay).
- In an AMR it appears at several levels of the control hierarchy: motor current/torque loop, wheel velocity loop, heading/yaw-rate loop, and path-tracking (lateral) loop.
- The controller is cheap, deterministic, and easy to debug, which explains its ubiquity, even when higher-level layers use MPC or nonlinear laws.

### Where PID Sits in an AMR Control Stack

```mermaid
flowchart LR
    A[Planner / Trajectory Tracker] -->|"v_cmd, w_cmd"| B[Inverse Kinematics]
    B -->|"wheel speed refs"| C[Wheel Velocity PID x2]
    C -->|"voltage / PWM / current ref"| D[Motor Driver + Current Loop PI]
    D --> E[Motor + Gearbox + Wheel]
    E -->|"encoder ticks"| F[Speed Estimator]
    F --> C
    E --> G[Robot Body]
    G -->|"IMU yaw rate"| H[Heading / Yaw-rate PID]
    H --> B
    G -->|"pose estimate"| A
```

| Loop | Typical rate | Measured variable | Actuator command |
| --- | --- | --- | --- |
| Motor current (torque) | 10–40 kHz | Phase/armature current | Duty cycle / voltage |
| Wheel velocity | 200 Hz–1 kHz | Encoder-derived speed | Current or voltage reference |
| Yaw rate / heading | 50–200 Hz | Gyro yaw rate / IMU or fused heading | Differential wheel speed |
| Cross-track / path tracking | 10–50 Hz | Lateral offset, heading error | $\omega$ command |
| Longitudinal speed / position | 20–100 Hz | Along-track error / speed | $v$ command |

[Inference: the rates above are typical ranges; actual values depend on hardware, communication bus, and sensor latency.]

The bandwidth of each loop should be separated by roughly a factor of 3–10 from the loop it feeds, so the outer loop sees the inner loop as nearly instantaneous.

### The PID Law

#### Continuous-time form

$$u(t) = K_p\, e(t) + K_i \int_0^t e(\tau)\,d\tau + K_d\,\frac{de(t)}{dt}$$

Equivalent **standard (ISA) form**, using integral time $T_i$ and derivative time $T_d$:

$$u(t) = K_p\left(e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d\,\frac{de(t)}{dt}\right), \qquad K_i = \frac{K_p}{T_i},\; K_d = K_p T_d$$

Transfer function:

$$C(s) = K_p + \frac{K_i}{s} + K_d s$$

#### Role of each term

| Term | Action | Benefit | Drawback |
| --- | --- | --- | --- |
| **P** | Output proportional to present error | Fast response, simple | Steady-state error for type-0 plants; high gain causes oscillation |
| **I** | Accumulates past error | Eliminates steady-state error, rejects constant disturbances (slopes, friction, payload) | Overshoot, windup, phase lag |
| **D** | Reacts to the error's rate of change | Damping, reduces overshoot | Amplifies noise; sensitive to quantization (encoder ticks) |

### Practical Discrete-Time Implementation

A digital controller with sampling time $T_s$ must address several real-world issues: derivative noise, integrator windup, setpoint kick, and output saturation.

#### Improved discrete form

Integral (trapezoidal or forward Euler):

$$I_k = I_{k-1} + K_i\,T_s\,\frac{e_k + e_{k-1}}{2}$$

Filtered derivative on measurement (avoids derivative kick on setpoint steps):

$$D_k = \frac{T_f}{T_f + T_s}\,D_{k-1} - \frac{K_d}{T_f + T_s}\,(y_k - y_{k-1})$$

where $T_f$ is the derivative filter time constant, commonly $T_f = T_d/N$ with $N \approx 5$–$20$.

Output:

$$u_k = \text{sat}\!\left(K_p\,e_k + I_k + D_k\right)$$

#### Windup protection

When the actuator saturates (voltage/current limit or velocity limit), the integrator keeps accumulating, producing large overshoot on recovery. Standard remedies:

1. **Conditional integration (clamping):** stop integrating when the output is saturated and the error would drive it further into saturation.
2. **Back-calculation:** feed the difference between the saturated and unsaturated output back into the integrator:

$$I_k = I_{k-1} + T_s\left(K_i\,e_k + \frac{1}{T_t}\left(u^{sat}_k - u_k\right)\right)$$

with tracking time constant $T_t \approx \sqrt{T_i T_d}$ (or $T_i$ if $T_d=0$).

#### Reference implementation

**Example** (Python):

```python
class PID:
    def __init__(self, kp, ki, kd, dt, u_min, u_max,
                 tau_f=0.02, kt=None):
        self.kp, self.ki, self.kd = kp, ki, kd
        self.dt = dt
        self.u_min, self.u_max = u_min, u_max
        self.tau_f = tau_f                      # derivative filter time constant
        self.kt = kt if kt is not None else ki  # back-calculation gain
        self.i = 0.0
        self.d = 0.0
        self.y_prev = None

    def reset(self):
        self.i, self.d, self.y_prev = 0.0, 0.0, None

    def update(self, r, y):
        e = r - y

        # Derivative on measurement, low-pass filtered
        if self.y_prev is None:
            self.y_prev = y
        alpha = self.tau_f / (self.tau_f + self.dt)
        self.d = alpha * self.d - (self.kd / (self.tau_f + self.dt)) * (y - self.y_prev)
        self.y_prev = y

        # Unsaturated output
        u_unsat = self.kp * e + self.i + self.d
        u = min(max(u_unsat, self.u_min), self.u_max)

        # Integrator update with back-calculation anti-windup
        self.i += self.dt * (self.ki * e + self.kt * (u - u_unsat))
        return u
```

**Key Points**

- Use derivative-on-measurement so step changes in the setpoint do not produce a spike in $u$.
- Filter the derivative; raw differentiation of quantized encoder counts is extremely noisy.
- Use a fixed, deterministic sampling period (real-time thread or timer interrupt). Jitter effectively changes $K_i$ and $K_d$.
- Reset (or bumplessly transfer) the integrator when switching modes, for instance from manual to autonomous operation.

### PID for Wheel Velocity Control

The most common use of PID in an AMR is regulating the angular velocity of each drive wheel.

#### Plant model

A DC motor with a gearbox and wheel load approximates a first-order system for velocity:

$$G(s) = \frac{\omega(s)}{V(s)} = \frac{K}{\tau s + 1}$$

where $K$ is the DC gain (rad/s per volt) and $\tau$ is the mechanical time constant. If the electrical time constant is not negligible, the model becomes second-order:

$$G(s) = \frac{K_t}{(Js + b)(Ls + R) + K_t K_e}$$

with torque constant $K_t$, back-EMF constant $K_e$, inertia $J$, viscous friction $b$, armature resistance $R$, and inductance $L$.

For a first-order plant, a **PI controller** is usually sufficient (the D term adds little and amplifies encoder noise). The closed-loop transfer function with $C(s) = K_p + K_i/s$ is:

$$T(s) = \frac{K(K_p s + K_i)}{\tau s^2 + (1 + K K_p)s + K K_i}$$

Matching to a desired second-order response $s^2 + 2\zeta\omega_n s + \omega_n^2$ gives:

$$K_p = \frac{2\zeta\omega_n\tau - 1}{K}, \qquad K_i = \frac{\omega_n^2\tau}{K}$$

**Example.** For $K = 10$ rad/s/V, $\tau = 0.15$ s, target $\omega_n = 20$ rad/s and $\zeta = 0.8$:

$$K_p = \frac{2(0.8)(20)(0.15) - 1}{10} = \frac{4.8 - 1}{10} = 0.38$$



$$K_i = \frac{20^2 \cdot 0.15}{10} = 6.0$$

#### Feedforward augmentation

Adding a feedforward term improves tracking and reduces reliance on the integrator:

$$u = \underbrace{\frac{1}{K}\,\omega_{ref}}_{\text{steady-state feedforward}} + \text{PI}(e)$$

Optionally add static-friction (Coulomb) compensation $u_{ff} \mathrel{+}= F_c\,\text{sign}(\omega_{ref})$ to overcome stiction near zero speed.

#### Speed estimation from encoders

- **M-method** (count pulses per fixed period): good at high speed; resolution $\propto 1/T_s$.
- **T-method** (time between pulses): good at low speed.
- **Combined/adaptive (M/T)** or Kalman-filter-based estimation is used when the speed range is wide.

Poor speed estimates at low speed cause limit-cycle chatter in the velocity loop; a low-pass filter or estimator is generally required.

### PID for Heading and Yaw-Rate Control

For a differential-drive AMR, heading $\theta$ is controlled by producing a differential wheel speed. The heading dynamics (with the velocity loop as an inner loop) approximate an integrator:

$$\dot{\theta} = \omega$$

so $\theta(s)/\omega_{cmd}(s) \approx \frac{1}{s}\cdot\frac{1}{\tau_w s + 1}$ (an integrator plus the wheel-loop lag $\tau_w$).

**Design notes**

- A **P controller** alone gives zero steady-state error for a constant heading step, since the plant already contains an integrator.
- A **PD controller** adds damping to counter the wheel-loop lag: the D term acts on the yaw rate, which a gyro measures directly (no differentiation noise).
- An **I term** is added only if there is a constant bias, for instance an offset caused by mismatched wheel diameters, causing a straight-line drift.
- Use **angle wrapping**: compute $e_\theta = \text{atan2}(\sin(\theta_r - \theta), \cos(\theta_r - \theta))$ to keep the error within $(-\pi, \pi]$ and avoid a 360° spin.

**Example** (heading hold with wrapping):

```python
import math

def wrap(a):
    return math.atan2(math.sin(a), math.cos(a))

def heading_control(theta_ref, theta, yaw_rate, kp=2.5, kd=0.4, w_max=1.5):
    e = wrap(theta_ref - theta)
    w_cmd = kp * e - kd * yaw_rate      # D on measured yaw rate from gyro
    return max(-w_max, min(w_max, w_cmd))
```

### PID for Line/Path Following (Cross-Track Control)

For line following or corridor following, the cross-track error $e_y$ (lateral offset) is fed to a PID that outputs the angular velocity command $\omega$, with the forward speed $v$ set independently:

$$\omega = K_p e_y + K_i\int e_y\,dt + K_d\,\dot{e}_y$$

The relationship between $\omega$ and $e_y$ is a **double integrator** in the small-angle regime:

$$\dot{e}_y \approx v\,e_\theta, \qquad \dot{e}_\theta = -\omega \quad\Rightarrow\quad \ddot{e}_y \approx -v\,\omega$$

**Key Points**

- The **effective loop gain scales with $v$**, so a fixed-gain PID that is well-damped at low speed becomes oscillatory at high speed. Practical remedies include gain scheduling ($K \propto 1/v$) or normalizing the error by speed.
- A pure P controller on a double integrator produces sustained oscillation (undamped), so a **D term (or heading-error feedback) is required** for stability. Using both $e_y$ and $e_\theta$ (a PD-like state feedback) is equivalent and more noise-robust.
- The I term removes the steady offset caused by a persistent bias (e.g., wheel-diameter mismatch, a sloped floor).
- Reduce speed in tight curves (curvature-based speed regulation) to keep the loop within its stable operating range.

**Line-following sensor example.** For an array of reflectance sensors with positions $x_i$ and readings $s_i$, the weighted position error is:

$$e = \frac{\sum_i x_i s_i}{\sum_i s_i}$$

which feeds a PD controller producing the differential speed $\Delta\omega_{wheel} = K_p e + K_d \dot{e}$, applied as $\omega_L = v_0 - \Delta$, $\omega_R = v_0 + \Delta$.

### Cascaded Control Structure

Real AMRs combine loops in **cascade**: each outer loop generates the reference for the inner loop.

```mermaid
flowchart LR
    R[Path/Position ref] --> P1[Position / Cross-track PID]
    P1 -->|"heading ref or w_cmd"| P2[Heading / Yaw-rate PID]
    P2 -->|"differential wheel speed"| MIX[Wheel Speed Mixer]
    V[Speed ref v] --> MIX
    MIX --> P3[Wheel Velocity PI]
    P3 --> P4[Current PI]
    P4 --> PLANT[Motor + Wheel + Robot]
    PLANT -->|"encoder"| P3
    PLANT -->|"phase current"| P4
    PLANT -->|"gyro / IMU"| P2
    PLANT -->|"pose estimate"| P1
```

**Design rules for cascades**

1. Tune **inner loops first**, then outer loops, with the inner loops closed.
2. Keep bandwidth separation: $\omega_{outer} \lesssim \omega_{inner}/5$.
3. Apply saturation and anti-windup at every loop; propagate saturation status outward so the outer integrators stop winding up.
4. Rate-limit references (acceleration limits) rather than letting step references hit the loops.

### Tuning Methods

#### 1. Manual (heuristic) tuning

1. Set $K_i = K_d = 0$.
2. Increase $K_p$ until the response is fast with slight overshoot (or until sustained oscillation appears, then back off to about 50–60%).
3. Add $K_d$ to reduce overshoot (skip for noisy velocity loops).
4. Add $K_i$ to remove steady-state error, in the smallest amount necessary.

| Parameter increase | Rise time | Overshoot | Settling time | Steady-state error | Stability |
| --- | --- | --- | --- | --- | --- |
| $K_p$ | Decreases | Increases | Small change | Decreases | Degrades |
| $K_i$ | Decreases | Increases | Increases | Eliminates | Degrades |
| $K_d$ | Small change | Decreases | Decreases | Small change | Improves (if noise is controlled) |

#### 2. Ziegler–Nichols (closed-loop / ultimate-gain method)

Raise $K_p$ (with $K_i=K_d=0$) until sustained oscillation occurs at the **ultimate gain** $K_u$ and **ultimate period** $P_u$. Then:

| Controller | $K_p$ | $T_i$ | $T_d$ |
| --- | --- | --- | --- |
| P | $0.5K_u$ | – | – |
| PI | $0.45K_u$ | $P_u/1.2$ | – |
| PID | $0.6K_u$ | $P_u/2$ | $P_u/8$ |

The classical Ziegler–Nichols settings are aggressive, often producing 25% overshoot. On a physical robot, sustained oscillation can be hazardous; perform it with the wheels lifted or at reduced speed limits. Softer variants (Tyreus–Luyben, "no-overshoot" rules) are often preferred.

#### 3. Step-response (Cohen–Coon / reaction-curve) method

Fit a first-order-plus-dead-time model $G(s) = \frac{K e^{-Ls}}{\tau s + 1}$ from an open-loop step test, then use published tuning rules, or the **lambda (IMC) tuning** for a first-order plant:

$$K_p = \frac{\tau}{K(\lambda + L)}, \qquad T_i = \tau$$

where $\lambda$ is the desired closed-loop time constant (larger $\lambda$ gives a slower, more robust loop). This is robust and predictable for wheel velocity loops.

#### 4. Relay auto-tuning (Åström–Hägglund)

A relay of amplitude $d$ in the loop induces a limit cycle with amplitude $a$ and period $P_u$. The ultimate gain is estimated as:

$$K_u \approx \frac{4d}{\pi a}$$

The limit cycle amplitude is bounded by $d$, making this safer than driving the loop to instability, and it is often implemented as an on-board auto-tune routine.

#### 5. Optimization / model-based tuning

- Identify the plant (system identification from logged step or chirp data), then minimize a cost such as ITAE:

$$J_{ITAE} = \int_0^\infty t\,|e(t)|\,dt$$

- Use frequency-domain specifications: target a **phase margin of 45–60°** and gain margin above 6 dB.
- Tools include MATLAB `pidtune`, Python `python-control` with `scipy.optimize`, and PID Tuner apps.

### Stability and Performance Analysis

For the wheel-velocity plant $G(s) = \frac{K}{\tau s + 1}$ with a PI controller, the loop transfer function is:

$$L(s) = \frac{K(K_p s + K_i)}{s(\tau s + 1)}$$

- The integrator gives infinite DC loop gain (zero steady-state error for step references).
- Stability margins can be read from the Bode plot of $L(j\omega)$.
- **Time delays** (communication bus, filtering, sensor latency) add phase lag of $-\omega T_d$ and are the dominant cause of instability when gains are pushed high. Approximating with the Padé formula:

$$e^{-sT_d} \approx \frac{1 - sT_d/2}{1 + sT_d/2}$$

- **Nonlinearities** to account for: static friction (stiction) leading to hunting/limit cycles with an integrator, backlash in gearboxes, voltage saturation, dead-zone in motor drivers, and battery voltage sag changing the plant gain.

**Example simulation** (closed-loop step response of the wheel loop, using `python-control`):

```python
import control as ct
import numpy as np

K, tau = 10.0, 0.15
G = ct.tf([K], [tau, 1])
Kp, Ki = 0.38, 6.0
C = ct.tf([Kp, Ki], [1, 0])
T = ct.feedback(C * G, 1)

t = np.linspace(0, 1.0, 1000)
t, y = ct.step_response(T, t)
info = ct.step_info(T)
print(f"Rise time: {info['RiseTime']:.3f} s, "
      f"Overshoot: {info['Overshoot']:.1f} %, "
      f"Settling time: {info['SettlingTime']:.3f} s")
```

**Output** (representative; exact values depend on the numerical solver and the model parameters):

```plaintext
Rise time: ~0.06 s, Overshoot: ~4-6 %, Settling time: ~0.2 s
```

### Gain Scheduling and Adaptive PID

A single fixed-gain PID often cannot cover the entire operating envelope of an AMR. Plant properties change with:

- **Payload mass** (inertia $J$ varies, sometimes by a factor of several)
- **Speed** (cross-track loop gain $\propto v$)
- **Battery voltage** (motor gain $K$ varies with supply voltage)
- **Floor surface/friction**, and temperature (winding resistance)

Approaches:

| Technique | Idea |
| --- | --- |
| **Gain scheduling** | Pre-compute gain sets indexed by measured variable (speed, load), interpolate between them |
| **Voltage compensation** | Scale controller output by $V_{nom}/V_{batt}$ to normalize plant gain |
| **Adaptive/self-tuning PID** | Online parameter estimation (recursive least squares) with re-tuned gains |
| **Fuzzy or neural gain adaptation** | Learned mapping from operating conditions to gains [Inference: benefits over classical scheduling depend on the application and are less standardized] |

### PID Variants and Extensions

- **PI-D / I-PD:** move the proportional and/or derivative action to the measurement to avoid setpoint kick and reduce overshoot.
- **Two-degree-of-freedom (2-DOF) PID:** independent setpoint weights $b$ and $c$ so reference tracking and disturbance rejection can be tuned separately:

$$u = K_p(b\,r - y) + K_i\int(r - y)\,dt + K_d\left(c\,\dot{r} - \dot{y}\right)$$

- **Smith predictor / dead-time compensation** for loops with significant delay (e.g., remote or wireless-actuated loops).
- **Feedforward + PID:** velocity/acceleration feedforward from the trajectory to reduce the burden on feedback.
- **Cascade with disturbance observer (DOB):** estimates lumped disturbances (friction, slope) and cancels them, keeping the PID tuned for the nominal plant.
- **Fractional-order PID ($PI^\lambda D^\mu$):** non-integer integral/derivative orders for extra tuning freedom [Inference: practical gains over integer-order PID are context dependent].

### Worked Example: Differential-Drive Velocity Control Loop

A complete outer-to-inner structure: the robot receives $(v_{cmd}, \omega_{cmd})$, converts to wheel targets, and runs two PI controllers.

```python
import numpy as np

class DiffDriveVelocityController:
    def __init__(self, wheel_radius, track_width, dt):
        self.r, self.L, self.dt = wheel_radius, track_width, dt
        self.pid_l = PID(kp=0.38, ki=6.0, kd=0.0, dt=dt, u_min=-12.0, u_max=12.0)
        self.pid_r = PID(kp=0.38, ki=6.0, kd=0.0, dt=dt, u_min=-12.0, u_max=12.0)
        self.k_ff = 1.0 / 10.0    # 1/K feedforward (V per rad/s)

    def step(self, v_cmd, w_cmd, wl_meas, wr_meas):
        # Inverse kinematics -> wheel angular velocity targets (rad/s)
        wl_ref = (v_cmd - w_cmd * self.L / 2.0) / self.r
        wr_ref = (v_cmd + w_cmd * self.L / 2.0) / self.r

        # Feedforward + PI feedback, output in volts
        ul = self.k_ff * wl_ref + self.pid_l.update(wl_ref, wl_meas)
        ur = self.k_ff * wr_ref + self.pid_r.update(wr_ref, wr_meas)

        return np.clip(ul, -12.0, 12.0), np.clip(ur, -12.0, 12.0)
```

**Key Points**

- The feedforward term supplies most of the steady-state voltage, so the PI term only corrects the residual.
- Each wheel has its own loop; the coupling between wheels is through the robot body and is weak enough to ignore for typical AMR tuning.
- Apply the same output limits and slew limits to both wheels so the commanded $\omega$ is not distorted when one wheel saturates. A common strategy is **desaturation by scaling**: if either wheel exceeds its limit, scale both wheel targets by the same factor to preserve the turning radius.

### Common Problems and Diagnostics

| Symptom | Probable cause | Remedy |
| --- | --- | --- |
| Sustained oscillation | Gain too high; delay; backlash | Lower $K_p$; reduce latency; add derivative damping |
| Slow creep to setpoint | $K_i$ too low or missing | Increase $K_i$; add feedforward |
| Large overshoot after a long saturation | Integrator windup | Add anti-windup (clamp or back-calculation) |
| Noisy, buzzing motor output | D term amplifying encoder quantization | Filter derivative; use derivative on measurement; lower $K_d$; increase encoder resolution or estimator quality |
| Limit-cycle "hunting" near zero speed | Stiction + integral action | Add deadband/friction compensation; use a low-speed estimator; leak the integrator |
| Robot drifts on a "straight" path | Wheel diameter mismatch; unequal motor gains | Calibrate odometry; add heading-hold PID with I term |
| Heading spins the long way | Unwrapped angle error | Wrap the error to $(-\pi, \pi]$ |
| Tuning good at low speed, unstable at high speed | Cross-track loop gain $\propto v$ | Gain scheduling on speed |
| Performance changes with battery charge | Supply voltage changes plant gain | Voltage normalization feedforward |
| Random spikes in output | Timing jitter or missed encoder samples | Use a deterministic timer; timestamp samples |

### Logging and Validation Workflow

1. **Bench-test the wheel loop** with wheels off the ground: apply step references, log reference, measurement, output, and saturation flags at the control rate.
2. **Identify the plant** ($K$, $\tau$, delay) from the step data, then compute initial gains via lambda tuning.
3. **Verify with a chirp or PRBS input** if a frequency-domain check is needed.
4. **Test on the ground** with payload variations (empty, half, full) and different floor surfaces.
5. **Evaluate metrics**: rise time, overshoot, settling time, steady-state error, IAE/ITAE, control effort, and number of saturation events.
6. **Cross-track validation**: run straight lines and constant-radius circles at multiple speeds; record RMS lateral error versus speed to confirm the loop does not degrade at high $v$.
7. **Fault checks**: stall/blocked wheel behavior (integrator clamping and current limits), encoder loss (fallback to open-loop with a fault flag).

### PID in ROS 2

- The **`ros2_control`** framework provides a `pid_ros` helper and controllers such as `diff_drive_controller`, which computes wheel commands from `cmd_vel` using odometry-based kinematics; the underlying hardware interface typically hosts the velocity PID (in the motor driver or the hardware plugin) [Inference: the exact division of labor depends on the hardware interface implementation].
- The `control_toolbox::PidROS` class supports dynamic reconfiguration of gains through ROS 2 parameters (`p`, `i`, `d`, `i_clamp_max`, `i_clamp_min`, `antiwindup`), enabling live tuning with `rqt_reconfigure` or `ros2 param set`.
- Log signals to a `rosbag2` and inspect with PlotJuggler for response analysis.

Example parameter fragment (illustrative):

```yaml
wheel_velocity_controller:
  ros__parameters:
    pid:
      p: 0.38
      i: 6.0
      d: 0.0
      i_clamp_max: 6.0
      i_clamp_min: -6.0
      antiwindup: true
    publish_rate: 200.0
```

### Limitations of PID for Mobile Robots

- PID does not natively handle **multi-variable coupling** or **explicit constraints** (limits are handled by saturation and anti-windup only).
- It relies on the **nonholonomic kinematics** being handled by an outer layer; a PID on cross-track error is a local, linearized solution that degrades for large errors or sharp curvature.
- Fixed gains give limited performance across wide variations in payload and speed unless scheduling or adaptation is added.
- It has no preview of the upcoming reference, so tracking of aggressive trajectories lags unless feedforward is added.

For these reasons, AMRs commonly use PID for the low-level wheel and current loops while nonlinear or optimization-based controllers (Lyapunov-based trackers, MPC) handle the high-level trajectory tracking.

**Conclusion**

PID control is the foundation of AMR motion control: it regulates motor current and wheel velocity, holds heading, and closes cross-track loops. Its effectiveness depends less on the basic three-term law than on the surrounding engineering: derivative filtering, anti-windup, feedforward, correct cascade bandwidth separation, angle wrapping, deterministic sampling, and gain scheduling for changes in speed, payload, and battery voltage. A disciplined tuning workflow (identify, model-based tune, validate under varied conditions) produces predictable, robust loops that higher-level controllers can rely on.

**Related Topics**

- Wheel odometry and encoder speed estimation
- DC motor modeling and system identification
- Field-Oriented Control (FOC) for BLDC/PMSM drives and current-loop tuning
- Cascade and feedforward control design
- Frequency-domain analysis (Bode, Nyquist, stability margins)
- Anti-windup and saturation handling strategies
- Gain scheduling and adaptive control
- Lyapunov-based trajectory tracking controllers
- Model Predictive Control for AMRs
- `ros2_control` and hardware interface development
- Velocity smoothing and acceleration profile generation
- Disturbance observers and robust control