## PID Implementation Concerns (Anti Windup, Derivative Filtering, Discretization)


### Overview

A **PID controller** (Proportional–Integral–Derivative) computes an actuator command from the error $e(t) = r(t) - y(t)$ between a reference $r$ and a measurement $y$. The textbook form assumes continuous time, an unlimited actuator, and noise-free signals. Robot controllers violate all three assumptions:

- They run as sampled-data software on microcontrollers or real-time threads.
- Their actuators saturate: motor current limits, voltage rails, joint torque limits, hard stops.
- Their sensors are noisy and quantized: encoders, IMUs, force/torque sensors.

This topic covers the three implementation concerns that most often decide whether a PID loop works on real hardware:

1. **Discretization:** turning the continuous-time law into difference equations that are stable and accurate at the chosen sample time $T_s$.
2. **Derivative filtering:** limiting high-frequency noise amplification and avoiding derivative kick.
3. **Anti-windup:** preventing the integrator from accumulating error while the actuator is saturated.

**Key Points**

- A textbook PID transcribed directly into code is rarely adequate for robotics hardware.
- The integrator needs a saturation-aware update, the derivative needs a low-pass filter and should act on the measurement, and the discretization method must be chosen with the filter pole in mind.
- Forward Euler can make a stable fast filter pole unstable, backward Euler is unconditionally stable for stable poles, and Tustin preserves stability but can produce ringing for very fast poles.
- Integrate $K_i e$ (not $K_i \sum e$), initialize states for bumpless starts, and guard against bad `dt` values.
- Always validate with a saturation step test and a noise-injection test on the target hardware. Behavior depends on the plant, sample rate, actuator and firmware.

---

### Controller Forms and Notation

Two parameterizations are in common use. Libraries differ on which they expose, so confirm before copying gains between systems.

**Parallel (independent gains) form**

$$u(t) = K_p\,e(t) + K_i\int_0^t e(\tau)\,d\tau + K_d\,\frac{de(t)}{dt}$$



$$C(s) = K_p + \frac{K_i}{s} + K_d\,s$$

**Standard (ISA, "ideal") form**

$$u(t) = K_p\left(e(t) + \frac{1}{T_i}\int_0^t e(\tau)\,d\tau + T_d\,\frac{de(t)}{dt}\right)$$

The conversion between the two is $K_i = K_p/T_i$ and $K_d = K_p T_d$.

| Symbol | Meaning | Units (typical) |
| --- | --- | --- |
| $K_p, K_i, K_d$ | Parallel-form gains | u/y, u/(y·s), u·s/y |
| $T_i, T_d$ | Integral and derivative times (standard form) | s |
| $T_f$ | Derivative filter time constant | s |
| $N$ | Derivative filter ratio, $T_f = T_d/N$ | dimensionless |
| $T_t$, $K_t = 1/T_t$ | Anti-windup tracking time constant and gain | s, 1/s |
| $T_s$ | Sample period | s |
| $v$, $u$ | Unsaturated and saturated (applied) command | actuator units |

---

### Execution Structure of a Robust PID Step

Each control cycle should follow a fixed order. The integrator state used in the output is the previous one, and the anti-windup correction is computed after the output is saturated.

```mermaid
flowchart TD
    A["Read timestamp and measurement y"] --> B["Compute dt and validate it"]
    B --> C["Error e = r - y (wrap angles if needed)"]
    C --> P["P term: Kp*(b*r - y)"]
    C --> D["D term: filtered derivative of -y"]
    IS["Integrator state I from previous cycle"] --> V
    P --> V["Unsaturated command v = P + I + D"]
    D --> V
    V --> U["Applied command u = sat(v, u_min, u_max)"]
    U --> W["Write u to actuator"]
    U --> AW["Update integrator: I += dt*(Ki*e + Kt*(u - v))"]
    AW --> ST["Store I, D filter state, y for next cycle"]
```

---

### Discretization

#### Sampling and Timing Fundamentals

A digital controller samples $y$ at instants $t_k = kT_s$ and holds the output constant between samples (zero-order hold, ZOH). This has three consequences:

- **Effective delay.** The ZOH adds roughly $T_s/2$ of delay, which costs about $\omega T_s/2$ radians of phase at frequency $\omega$. Computation latency (output applied at the next tick) can add up to one more sample.
- **Aliasing.** Content above the Nyquist frequency $f_s/2$ folds into the measurement band. Anti-alias filtering belongs in the sensor path, since digital filters cannot undo aliasing.
- **Sample-time selection.** A common guideline is to sample at least 10 times faster than the desired closed-loop bandwidth, and many robotics loops use 20–50 times. This is a heuristic. Verify with simulation or frequency-response tests.

Typical loop rates differ by layer (orders of magnitude, application dependent): current loops in the kHz to tens of kHz, velocity loops in the kHz range, position loops from hundreds of Hz to a few kHz.

**Timing jitter.** The difference equations assume a nominal $T_s$. Two common strategies are used:

- **Fixed period.** Drive the loop from a hardware timer or ISR (or a real-time thread with a fixed period) and use a constant $T_s$. This allows precomputed coefficients.
- **Measured period.** Use `dt` from a monotonic clock, but guard it. Reject `dt <= 0`. If `dt` is much larger than $T_s$ (a stall or pause), reinitialize the derivative filter state and skip that cycle's integral update rather than integrating a huge step.

#### Mapping Methods

Each method replaces $s$ with a function of $z$ (the unit-delay operator is $z^{-1}$).

| Method | Substitution | Integrator update ($I = K_i\int e$) | Properties |
| --- | --- | --- | --- |
| Forward Euler | $s \to \dfrac{z-1}{T_s}$ | $I_k = I_{k-1} + K_iT_s\,e_{k-1}$ | Simple, explicit. A stable continuous pole can map outside the unit circle if $T_s$ is large relative to the pole's time constant. |
| Backward Euler | $s \to \dfrac{z-1}{T_s\,z}$ | $I_k = I_{k-1} + K_iT_s\,e_k$ | A stable continuous pole always maps inside the unit circle. Adds artificial damping. |
| Tustin (trapezoidal, bilinear) | $s \to \dfrac{2}{T_s}\dfrac{z-1}{z+1}$ | $I_k = I_{k-1} + K_iT_s\dfrac{e_k + e_{k-1}}{2}$ | Maps the left-half plane exactly onto the unit disk. Frequency axis is warped. |
| ZOH (step-invariant) | Exact for plant dynamics driven by a held input | Not typically used for PID terms | Used to discretize the plant model for simulation or model-based design. |

**Frequency warping.** Tustin maps analog frequency $\omega_a$ and digital frequency $\omega_d$ by

$$\omega_a = \frac{2}{T_s}\tan\left(\frac{\omega_d T_s}{2}\right)$$

To preserve behavior at a critical frequency $\omega_0$ (for example a filter corner), use prewarped Tustin:

$$s \to \frac{\omega_0}{\tan\left(\omega_0 T_s/2\right)}\cdot\frac{z-1}{z+1}$$

#### Stability of Discretized First-Order Poles

A first-order low-pass $1/(T_f s + 1)$ appears in the derivative filter. Its discrete pole location depends on the method:

| Method | Discrete pole $z_p$ | Condition for $\lvert z_p\rvert < 1$ |
| --- | --- | --- |
| Forward Euler | $1 - T_s/T_f$ | $T_s < 2T_f$ |
| Backward Euler | $\dfrac{T_f}{T_f + T_s}$ | Always, for $T_f > 0$ |
| Tustin | $\dfrac{2T_f - T_s}{2T_f + T_s}$ | Always, for $T_f > 0$; pole is negative (oscillatory) if $T_f < T_s/2$ |

For $T_f = T_s/4$, the poles are $-3$ (forward Euler, unstable), $0.2$ (backward Euler) and $-1/3$ (Tustin, stable but alternating in sign).

**Practical consequences**

- Never discretize a *pure* derivative with Tustin. The term $\frac{2K_d}{T_s}\frac{z-1}{z+1}$ has a pole at $z = -1$, which sustains Nyquist-frequency oscillation, and the same pole approaches $-1$ as $T_f \to 0$.
- Backward Euler is a robust default for the derivative filter. Tustin or prewarped Tustin is attractive when $T_f \gg T_s$ and accuracy near the corner matters.
- Forward Euler is acceptable for the integrator, where the pole sits at $z = 1$. It is risky for fast filter dynamics.

#### Positional vs. Velocity (Incremental) Form

The **positional form** stores the integrator state explicitly and outputs the absolute command $u_k$. The **velocity form** computes the change in command:

$$\Delta u_k = K_p\,(e_k - e_{k-1}) + K_iT_s\,e_k + \frac{K_d}{T_s}\,(e_k - 2e_{k-1} + e_{k-2})$$



$$u_k = \text{sat}\left(u_{k-1} + \Delta u_k\right)$$

| Aspect | Positional | Velocity |
| --- | --- | --- |
| Integrator state | Explicit, separate | Implicit in $u_{k-1}$ |
| Windup handling | Needs explicit anti-windup | Saturating $u_k$ gives basic protection, provided $u_{k-1}$ is the actually applied value |
| Bumpless transfer | Requires initialization of $I$ | Natural: start from the current output |
| Noise sensitivity | Filter easily added | Second difference amplifies noise strongly; filtering still needed |
| Setpoint weighting, gain scheduling | Straightforward | Needs care |

---

### Derivative Filtering

#### Why an Unfiltered Derivative Fails

The ideal derivative has gain $K_d\omega$ at frequency $\omega$, which grows without bound. In discrete time, a backward-difference derivative of a noisy measurement with standard deviation $\sigma$ yields noise of roughly

$$\sigma_D \approx \frac{K_d}{T_s}\sqrt{2}\,\sigma$$

Faster sampling makes this worse. Quantized sensors (encoder counts) turn small steps into large spikes. The result is actuator chatter, heating, audible noise, and wear.

#### Filtered Derivative Structure

Replace the pure derivative with a first-order roll-off:

$$D(s) = \frac{K_d\,s}{T_f\,s + 1}$$

The high-frequency gain is limited to $K_d/T_f$. In standard form with $T_f = T_d/N$, this limit equals $K_pN$. A commonly used range is $N \approx 5$–$20$, a heuristic whose best value depends on the noise level and plant.

In state form, the filtered derivative $D$ (in actuator units) obeys

$$T_f\,\dot D + D = K_d\,\dot e$$

#### Discrete Implementations

**Backward Euler** (recommended default):

$$D_k = \frac{T_f}{T_f + T_s}\,D_{k-1} + \frac{K_d}{T_f + T_s}\,(e_k - e_{k-1})$$

**Tustin:**

$$D_k = \frac{2T_f - T_s}{2T_f + T_s}\,D_{k-1} + \frac{2K_d}{2T_f + T_s}\,(e_k - e_{k-1})$$

The worst-case instantaneous derivative gain for a unit error step is $K_d/(T_f + T_s)$ for backward Euler. This shows that $T_f$ and $T_s$ together set the noise ceiling, so lowering $T_f$ below $T_s$ gives little additional bandwidth.

#### Derivative on Measurement and Setpoint Weighting

With $e = r - y$, a step in $r$ produces a derivative impulse (**derivative kick**), which in discrete time becomes a single large spike. The fix is to differentiate only the measurement:

$$D \text{ acts on } -\dot y \quad\Rightarrow\quad D_k = \frac{T_f}{T_f + T_s}\,D_{k-1} - \frac{K_d}{T_f + T_s}\,(y_k - y_{k-1})$$

A more general **two-degree-of-freedom** form uses setpoint weights $b$ (proportional) and $c$ (derivative):

$$u = K_p\,(b\,r - y) + K_i\int (r - y)\,dt + K_d\,\frac{d}{dt}\,(c\,r - y)$$

Common choices are $c = 0$ and $b \in [0, 1]$, where lower $b$ reduces overshoot and proportional kick at the cost of a slower setpoint response. The integral term must still use the full error $r - y$ so that steady-state error is removed.

#### Choosing the Filter Time Constant

- The filter corner frequency is $f_c = 1/(2\pi T_f)$.
- Place $f_c$ above the loop crossover (so the filter's phase lag does not erode the phase margin the derivative is supposed to add) and below the frequency range where noise dominates.
- The filter's phase lag at crossover reduces the benefit of derivative action, so noisy systems with a small useful derivative gain may be better served by PI control or a state-estimator-based damping term.

#### Alternatives to Differentiating a Noisy Signal

| Approach | Description | Trade-off |
| --- | --- | --- |
| Direct velocity sensing | Use tachometer, motor-driver velocity estimate, or IMU gyro as the damping term | Best noise behavior if the sensor is good; adds a separate signal path |
| Observer or Kalman filter | Estimate velocity from position (and possibly acceleration) with a model | Model dependence, more tuning |
| Higher-order low-pass (e.g., Butterworth) | Sharper roll-off than first order | More phase lag near crossover |
| Multi-sample difference | $(y_k - y_{k-m})/(mT_s)$ | Simple, but adds delay and a comb-like response |
| Time-based encoder velocity | Measure interval between counts at low speeds | Reduces quantization at low speed; needs timer capture hardware |

---

### Anti-Windup

#### Mechanism

When the commanded value $v$ exceeds actuator limits, the applied command is $u = \text{sat}(v)$. The loop is effectively open, but the integrator keeps accumulating $K_ie$. When the error finally reverses, the stored integral must be "unwound", which causes overshoot, long recovery, and sometimes limit cycles.

Typical robotics triggers:

- Joint torque or motor current limits during large moves or collisions.
- A gripper or joint pressing against a hard stop or an obstacle.
- Wheel speed limits on mobile robots during large heading errors.
- Multirotor throttle limits during aggressive attitude commands.
- Large setpoint steps that exceed what the actuator can follow.

#### Technique 1: Fixed Integrator Clamp

Limit the integrator state: $I \leftarrow \text{clamp}(I, I_{min}, I_{max})$.

- Simple and cheap.
- A fixed limit does not account for the $P$ and $D$ contributions, so $v$ can still be far outside the actuator range even when $I$ is within its limits.
- Choose the limits as the portion of actuator authority you want to allow integral action to hold, such as the steady-state load (gravity torque, friction).

#### Technique 2: Dynamic Integrator Clamp

Compute limits that keep $v$ within $[u_{min}, u_{max}]$:

$$I \leftarrow \text{clamp}\left(I,\; u_{min} - (P + D),\; u_{max} - (P + D)\right)$$

This behaves like back-calculation with an extremely fast tracking time. It is effective but can be abrupt if $P + D$ alone exceeds the range, which pushes $I$ to large opposite values.

#### Technique 3: Conditional Integration (Integrator Clamping by Condition)

Freeze the integrator whenever the output is saturated *and* the integrator update would push further into saturation:

$$\text{skip integration if } \left(v > u_{max} \text{ and } K_ie > 0\right) \text{ or } \left(v < u_{min} \text{ and } K_ie < 0\right)$$

- Needs no extra tuning parameter.
- Frozen integrators do not actively unwind a state that was already large when saturation began.
- Sign conventions matter: the check must reflect the actual plant gain direction.

#### Technique 4: Back-Calculation (Tracking Anti-Windup)

Feed the saturation error back into the integrator input:

$$\dot I = K_i\,e + \frac{1}{T_t}\,(u - v)$$

When unsaturated, $u = v$ and the extra term vanishes. When saturated, the term drives $I$ so that $v$ is pulled back toward the limit.

Discrete form (as used in the reference implementation):

$$I_{k+1} = I_k + T_s\left(K_i\,e_k + K_t\,(u_k - v_k)\right)$$

**Tuning $T_t$.**

- Smaller $T_t$ resets faster but makes the integrator more responsive to brief saturation spikes (for example from noise through $D$).
- Larger $T_t$ unwinds slowly.
- Keep $T_t$ well above $T_s$ (so that $K_tT_s < 1$) to avoid oscillatory tracking in the discrete update.
- Common starting points are a fraction of $T_i$ for PI control, or a value between $T_d$ and $T_i$ (for example $\sqrt{T_iT_d}$) for PID control. Validate experimentally.

#### Technique 5: Velocity-Form Saturation

In the velocity form, saturating $u_k = \text{sat}(u_{k-1} + \Delta u_k)$ prevents state accumulation beyond the limit as long as $u_{k-1}$ is the *applied* value.

#### Method Comparison

| Method | Extra parameter | Complexity | Strengths | Weaknesses |
| --- | --- | --- | --- | --- |
| Fixed clamp | $I_{min}, I_{max}$ | Very low | Trivial; guarantees bounded $I$ | Does not guarantee $v$ in range; needs load knowledge |
| Dynamic clamp | None | Low | Keeps $v$ within limits | Can be abrupt; sensitive to noisy $D$ |
| Conditional integration | None | Low | Robust and simple | Does not actively unwind |
| Back-calculation | $T_t$ | Low–medium | Smooth, handles rate limits and actuator models | Needs tuning; noise sensitivity if $T_t$ small |
| Velocity form | None | Low | Implicit | Noise amplification; harder to extend |

#### Rate Limits and Actuator Models

If the actuator also has a slew-rate limit or its output is measured, use the actual applied value $u_{act}$ in the tracking term:

$$\dot I = K_i\,e + K_t\,(u_{act} - v)$$

Use measured actuator values only when they truly reflect saturation. A lagging but unsaturated actuator would otherwise create a spurious tracking signal.

#### Cascaded Loops

In a cascade such as position → velocity → current, the outer controller's output is the inner controller's setpoint. If the inner loop saturates while the outer output is within its own limits, the outer integrator keeps winding.

Remedies:

- Pass the inner loop's achievable setpoint (or a saturation flag) to the outer loop and use it as the tracking signal $u$ in the outer back-calculation.
- Set the outer output limits to the inner loop's feasible range (for example the velocity limit).
- Rate-limit or shape the reference (trajectory generator or reference governor) so saturation is rare.

#### Selection Guide

```mermaid
flowchart TD
    S["Actuator can saturate"] --> Q1{"Is the true applied output known? (model or measurement)"}
    Q1 -->|Yes| BC["Back-calculation using applied output u_act"]
    Q1 -->|No| Q2{"Does the controller impose the only limits?"}
    Q2 -->|Yes| DC["Dynamic integrator clamp or conditional integration"]
    Q2 -->|No| CI["Conditional integration plus conservative integral limits"]
    BC --> CAS{"Cascaded loops?"}
    DC --> CAS
    CI --> CAS
    CAS -->|Yes| EX["Feed inner-loop saturation back to the outer loop"]
    CAS -->|No| DONE["Validate with saturation step tests"]
    EX --> DONE
```

#### Block Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 390" width="780" height="390" font-family="sans-serif" font-size="12">
<title>PID with Back-Calculation Anti-Windup (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">PID with Back-Calculation Anti-Windup (svg_diagram)</text>

<text x="10" y="148" fill="currentColor">e</text>

<line x1="26" y1="155" x2="60" y2="155" stroke="currentColor" stroke-width="1.5" />

<line x1="60" y1="75" x2="60" y2="235" stroke="currentColor" stroke-width="1.5" />

<line x1="60" y1="75" x2="118" y2="75" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />

<line x1="60" y1="155" x2="118" y2="155" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />

<line x1="60" y1="235" x2="118" y2="235" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />

<rect x="120" y="50" width="190" height="50" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="215" y="80" text-anchor="middle" fill="currentColor">P: Kp · e</text>
<rect x="120" y="130" width="190" height="50" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="215" y="151" text-anchor="middle" fill="currentColor">D (filtered)</text>
<text x="215" y="167" text-anchor="middle" fill="currentColor">Kd·s / (Tf·s + 1)</text>
<rect x="120" y="210" width="190" height="50" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="215" y="231" text-anchor="middle" fill="currentColor">I (with tracking)</text>
<text x="215" y="247" text-anchor="middle" fill="currentColor">∫ Ki·e + Kt·(u − v) dt</text>
<line x1="310" y1="75" x2="340" y2="75" stroke="currentColor" stroke-width="1.5" />
<line x1="310" y1="235" x2="340" y2="235" stroke="currentColor" stroke-width="1.5" />
<line x1="340" y1="75" x2="340" y2="235" stroke="currentColor" stroke-width="1.5" />
<line x1="310" y1="155" x2="367" y2="155" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<circle cx="385" cy="155" r="16" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="385" y="159" text-anchor="middle" fill="currentColor">Σ</text>
<line x1="401" y1="155" x2="448" y2="155" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<circle cx="425" cy="155" r="3" fill="currentColor" />
<text x="418" y="145" fill="currentColor">v</text>
<rect x="450" y="130" width="110" height="50" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="505" y="151" text-anchor="middle" fill="currentColor">sat(v)</text>
<text x="505" y="167" text-anchor="middle" fill="currentColor">[u_min, u_max]</text>
<line x1="560" y1="155" x2="745" y2="155" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<circle cx="600" cy="155" r="3" fill="currentColor" />
<text x="640" y="145" fill="currentColor">u (to actuator)</text>
<line x1="425" y1="155" x2="425" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="425" y1="300" x2="482" y2="300" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="600" y1="155" x2="600" y2="300" stroke="currentColor" stroke-width="1.5" />
<line x1="600" y1="300" x2="518" y2="300" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<circle cx="500" cy="300" r="16" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="500" y="304" text-anchor="middle" fill="currentColor">Σ</text>
<text x="458" y="292" fill="currentColor">−</text>
<text x="530" y="292" fill="currentColor">+</text>
<line x1="500" y1="316" x2="500" y2="333" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="440" y="335" width="120" height="36" rx="4" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="500" y="358" text-anchor="middle" fill="currentColor">Kt = 1 / Tt</text>
<line x1="440" y1="353" x2="200" y2="353" stroke="currentColor" stroke-width="1.5" />
<line x1="200" y1="353" x2="200" y2="262" stroke="currentColor" stroke-width="1.5" marker-end="url(#arr)" />
<text x="320" y="345" text-anchor="middle" fill="currentColor">Kt·(u − v)</text>
</svg>

---

### Additional Implementation Concerns

| Concern | Problem | Mitigation |
| --- | --- | --- |
| **Gain changes at runtime** | If the code computes $K_i\sum e$, changing $K_i$ makes the output jump | Accumulate $K_i e\,T_s$ into the integrator state so gain changes act only on future increments |
| **Bumpless start or mode switch** | Enabling the controller with $I = 0$ causes an output step | On (re)enable, set $I = u_{applied} - P - D$ so the first output equals the current command |
| **Angle wrap** | Error across $\pm\pi$ jumps by $2\pi$ for rotary joints | Wrap: $e = \text{atan2}(\sin e, \cos e)$ |
| **Floating-point absorption** | A large $I$ in `float32` can swallow tiny increments $K_iT_se$ (about 7 significant digits), so the integrator stops moving | Use `double` for the integrator, or scale it; in fixed-point, size accumulators to avoid overflow and truncation bias |
| **First-sample derivative** | Initializing $y_{k-1} = 0$ produces a large first difference | Initialize the previous measurement with the first sample |
| **Stiction and quantization** | Integral action around a sticking joint causes hunting limit cycles | Error deadband, integrator freeze at low speed, leaky integrator, or friction feedforward |
| **Feedforward** | Using PID alone to supply gravity or velocity feedforward forces the integrator to carry the load | Add model-based feedforward so the integrator handles only residuals |
| **Units and scaling** | Mixing rad vs. deg or counts vs. SI units silently distorts gains | Normalize units at the sensor boundary and document gain units |
| **Disabling integral action** | Setting $K_i = 0$ leaves a stale $I$ | Reset the integrator when integral action is disabled |

---

### Reference Implementations

#### Python (Readable Reference)

```python
import math


class PID:
    """Parallel-form PID with derivative on measurement, a first-order
    derivative filter (backward Euler), output limits and anti-windup.

    aw: "none" | "conditional" | "backcalc"
    kt: back-calculation gain Kt = 1/Tt [1/s]
    b : proportional setpoint weight
    """

    def __init__(self, kp, ki=0.0, kd=0.0, tf=0.01, kt=0.0,
                 u_min=-math.inf, u_max=math.inf, b=1.0, aw="backcalc"):
        self.kp, self.ki, self.kd = kp, ki, kd
        self.tf, self.kt, self.b = tf, kt, b
        self.u_min, self.u_max = u_min, u_max
        self.aw = aw
        self.i = 0.0          # integrator state (actuator units)
        self.d = 0.0          # filtered derivative state (actuator units)
        self.y_prev = None

    def reset(self, r, y, u_applied=0.0):
        """Bumpless (re)start: the next output equals u_applied."""
        self.y_prev = y
        self.d = 0.0
        self.i = u_applied - self.kp * (self.b * r - y)

    def step(self, r, y, dt):
        if dt <= 0.0:
            raise ValueError("dt must be positive")
        if self.y_prev is None:
            self.y_prev = y   # avoid a spurious first-sample derivative

        e = r - y
        p = self.kp * (self.b * r - y)

        # Filtered derivative of -y (backward Euler); no kick on setpoint steps.
        self.d = (self.tf * self.d - self.kd * (y - self.y_prev)) / (self.tf + dt)
        self.y_prev = y

        v = p + self.i + self.d                       # unsaturated command
        u = min(max(v, self.u_min), self.u_max)       # applied command

        # Integrator update after output (forward-Euler timing, one-sample lag).
        if self.aw == "backcalc":
            self.i += dt * (self.ki * e + self.kt * (u - v))
        elif self.aw == "conditional":
            winding = (v > self.u_max and self.ki * e > 0.0) or \
                      (v < self.u_min and self.ki * e < 0.0)
            if not winding:
                self.i += dt * self.ki * e
        else:
            self.i += dt * self.ki * e
        return u
```

#### C++17 (Real-Time Friendly)

```cpp
#include <algorithm>

struct PidConfig {
  float kp{1.0f}, ki{0.0f}, kd{0.0f};
  float tf{0.01f};              // derivative filter time constant [s]
  float kt{0.0f};               // back-calculation gain [1/s]
  float b{1.0f};                // proportional setpoint weight
  float u_min{-1.0f}, u_max{1.0f};
};

class Pid {
 public:
  explicit Pid(const PidConfig& cfg) : c_(cfg) {}

  // Bumpless (re)start: the next output equals u_applied.
  void reset(float r, float y, float u_applied) {
    y_prev_ = y;
    d_ = 0.0f;
    i_ = u_applied - c_.kp * (c_.b * r - y);
    initialized_ = true;
  }

  float update(float r, float y, float dt) {
    if (!(dt > 0.0f)) return u_last_;           // guard zero/negative/NaN dt
    if (!initialized_) { y_prev_ = y; initialized_ = true; }

    const float e = r - y;
    const float p = c_.kp * (c_.b * r - y);
    d_ = (c_.tf * d_ - c_.kd * (y - y_prev_)) / (c_.tf + dt);
    y_prev_ = y;

    const float v = p + i_ + d_;
    const float u = std::clamp(v, c_.u_min, c_.u_max);
    i_ += dt * (c_.ki * e + c_.kt * (u - v));   // back-calculation
    u_last_ = u;
    return u;
  }

 private:
  PidConfig c_;
  float i_{0.0f}, d_{0.0f}, y_prev_{0.0f}, u_last_{0.0f};
  bool initialized_{false};
};
```

Notes for the C++ version:

- No dynamic allocation, which makes it suitable for real-time threads.
- Consider `double` for `i_` if increments can be tiny relative to the integrator magnitude.
- Add a mutex-free mechanism (for example a double-buffered config) for runtime gain updates.

---

### Example: Windup Under Saturation

**Example**

Plant: a normalized speed-controlled drive modeled as $G(s) = \dfrac{2}{0.5s + 1}$, discretized exactly with ZOH at $T_s = 1\ \text{ms}$. Controller: PI with $K_p = 2$, $K_i = 6$ ($T_i = K_p/K_i \approx 0.33\ \text{s}$), actuator limit $\pm 1$, step reference $r = 1.8$ (steady state needs $u = 0.9$, which is feasible, but the initial transient demands much more than the limit).

```python
def simulate(aw, kt, r=1.8, t_end=8.0, ts=0.001):
    k_plant, tau = 2.0, 0.5
    a = math.exp(-ts / tau)                  # exact ZOH discretization
    pid = PID(kp=2.0, ki=6.0, kd=0.0, tf=0.01, kt=kt,
              u_min=-1.0, u_max=1.0, aw=aw)
    y, ys, i_max = 0.0, [], 0.0
    for _ in range(int(t_end / ts)):
        u = pid.step(r, y, ts)
        y = a * y + k_plant * (1.0 - a) * u
        ys.append(y)
        i_max = max(i_max, pid.i)
    peak = max(ys)
    overshoot = (peak - r) / r * 100.0
    settle = next((k * ts for k in range(len(ys))
                   if all(abs(v - r) <= 0.02 * r for v in ys[k:])), None)
    return overshoot, peak, settle, i_max

for name, aw, kt in [("none", "none", 0.0),
                     ("conditional", "conditional", 0.0),
                     ("backcalc Kt=1/Ti", "backcalc", 3.0),
                     ("backcalc Kt=10", "backcalc", 10.0)]:
    print(name, simulate(aw, kt))
```

**Output**

Values from a simulation run of the code above (settling is the first time after which the output stays within 2% of $r$):

| Anti-windup | Overshoot | Peak $y$ | 2% settling time | Max integrator $I$ |
| --- | --- | --- | --- | --- |
| None | 11.06% | 1.999 | 4.489 s | 4.024 |
| Conditional integration | about 0% | 1.800 | 1.282 s | 0.900 |
| Back-calculation, $K_t = 3$ | 1.10% | 1.820 | 1.068 s | 0.967 |
| Back-calculation, $K_t = 10$ | about 0% | 1.800 | 1.267 s | 0.900 |

Without anti-windup, the integrator grows to more than four times its steady-state value (0.9) during the saturated phase, and the loop overshoots and recovers slowly. Back-calculation with a moderate $K_t$ gave the fastest settling in this scenario. Results depend on the plant, gains, and limits and should not be treated as universal.

#### Derivative Noise Experiment

Same plant and discretization, with PID gains $K_p = 1$, $K_i = 2$, $K_d = 0.05$, $T_s = 1\ \text{ms}$, Gaussian measurement noise $\sigma = 0.01$, constant reference $r = 0.5$, no output limits. The standard deviation of $u$ was measured over the last 3000 of 5000 samples (seed 1):

| $T_f$ | $\text{std}(u)$ |
| --- | --- |
| $10^{-6}$ s (effectively unfiltered) | 0.7845 |
| 1 ms | 0.3053 |
| 5 ms | 0.0965 |
| 10 ms | 0.0559 |
| 50 ms | 0.0195 |

The unfiltered value is the same order as the estimate $\frac{K_d}{T_s}\sqrt{2}\,\sigma \approx 0.71$. [Inference] The remaining gap likely comes from noise passing through the closed loop and the other terms, which the first-order estimate ignores. Increasing $T_f$ reduces actuator noise sharply, at the price of phase lag in the derivative path.

---

### Library Support in ROS 2

The `control_toolbox` PID in ros2_control exposes an anti-windup strategy setting that includes back-calculation and conditional integration, along with a tracking time constant and integrator limits. Some distributions also list a legacy option, while others list only none, back-calculation and conditional integration, so check the documentation for the distribution you deploy. [Unverified] Specific parameter names and defaults for controller plugins that wrap this class vary by version; confirm them against the installed release. [ros2_control - jazzy +2](https://control.ros.org/jazzy/doc/api/structcontrol__toolbox_1_1AntiWindupStrategy.html)

---

### Validation Checklist

1. **Saturation step test.** Command a reference that forces saturation for a known duration. Record overshoot and recovery time with and without anti-windup.
2. **Noise injection.** Add synthetic noise (or record real sensor noise) and measure actuator command variance versus $T_f$.
3. **Setpoint step.** Verify that the derivative does not spike (derivative on measurement).
4. **Gain-change test.** Change $K_i$ at runtime and confirm the output does not jump.
5. **Enable/disable test.** Toggle the controller and check for bumpless transfer.
6. **Timing test.** Inject jitter and dropped cycles. Verify `dt` guards and filter reinitialization.
7. **Limit-direction test.** Test saturation at both the positive and negative limits.
8. **Numeric test.** Run long-duration tests to check integrator precision (float32 absorption) and overflow in fixed-point builds.

---

### Common Pitfalls

| Pitfall | Symptom | Fix |
| --- | --- | --- |
| Derivative on error with setpoint steps | Command spike at each reference change | Differentiate the measurement |
| Forward Euler on a fast filter | Divergent or oscillating derivative state | Use backward Euler or Tustin; ensure $T_s < 2T_f$ at minimum |
| Tustin on a pure derivative | Nyquist-rate ringing | Add a filter with $T_f > T_s/2$, or use backward Euler |
| Clamping $I$ only to fixed limits | Large overshoot after saturation | Use dynamic clamping or back-calculation |
| Back-calculation with $T_t \approx T_s$ | Oscillatory integrator tracking | Increase $T_t$ so that $K_tT_s \ll 1$ |
| Inner-loop saturation ignored in a cascade | Outer-loop overshoot after inner saturation | Propagate achievable setpoint or saturation flag |
| Using raw `dt` without guards | Divide-by-zero or giant steps after a stall | Validate and clamp `dt`; reset filters after stalls |
| Multiplying the accumulated error by $K_i$ | Output jumps when gains change | Accumulate $K_ie\,T_s$ |

---

**Conclusion**

A dependable PID implementation is defined less by the three terms than by how they are executed. Discretize each term with a method suited to its dynamics. Filter and re-route the derivative so noise and setpoint changes do not reach the actuator. Make the integrator aware of the actuator's limits through clamping or back-calculation. Initialize states for bumpless starts and handle gain changes, timing faults, and numeric precision. Verify each of these behaviors with targeted tests on the actual hardware and sample rate.

**Related Topics**

- Cascaded control architectures (position/velocity/current loops) and bandwidth separation
- Two-degree-of-freedom control and reference prefiltering
- Feedforward compensation (gravity, friction, inertia) in joint control
- PID tuning methods (Ziegler–Nichols variants, relay auto-tuning, loop shaping)
- Frequency-domain analysis of discrete controllers (phase margin with delay)
- Velocity estimation from encoders and state observers
- Real-time scheduling and jitter management (PREEMPT_RT, hardware timers)
- Fixed-point control arithmetic on microcontrollers
- Gain scheduling and bumpless parameter transitions
- Reference governors and trajectory generation under actuator constraints
- ros2_control controller lifecycle and the `control_toolbox` PID interface