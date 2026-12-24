## Anti-Windup and Practical PID Implementation


### Overview

A PID controller computes an ideal command $v$, but a real actuator can only deliver a limited command $u$. Valves saturate at 0% and 100%, drives hit current and torque limits, heaters have a maximum power, and DAC outputs have a finite range. When the actuator saturates, the feedback loop is effectively broken, because changing $v$ no longer changes the plant input. If the integral state keeps accumulating error during this period, it becomes far larger than needed, a failure called **integrator windup**. When the error finally changes sign, the integrator must unwind before the controller leaves saturation, which causes large overshoot, long settling tails, and sometimes sustained oscillation.

**Anti-windup** is the set of techniques that keep the controller state consistent with what the actuator actually delivers. **Practical PID implementation** covers the other details that decide whether a textbook PID works on real hardware: derivative filtering, setpoint weighting, discretization, bumpless transfer, rate limits, sampling, and numerical precision.

| Topic | Problem addressed | Core remedy |
| --- | --- | --- |
| Integrator windup | Integral state grows while the actuator is saturated | Clamping, conditional integration, back-calculation, tracking |
| Derivative kick | Setpoint step produces a spike through the derivative term | Derivative on measurement |
| Derivative noise gain | Differentiation amplifies measurement noise | First-order derivative filter with ratio $N$ |
| Proportional kick | Setpoint step produces large initial action | Setpoint weighting $b<1$ |
| Mode-change bumps | Output jumps at manual/auto switching or parameter change | Bumpless transfer, state tracking |
| Discretization error | Digital approximation of integral and derivative | Backward Euler or Tustin forms |
| Numerical limits | Quantization, integrator stall, overflow | Wider accumulators, scaling |

**Relevance to Cyber-Physical Systems and Industry 4.0:** Nearly every physical actuator in a CPS has hard limits, and plant start-ups, recipe changes, large setpoint steps, and fault conditions all push loops into saturation. Industrial controllers (PLCs, DCS, motor drives, embedded boards) therefore ship PID blocks with anti-windup, tracking inputs, and output limits. Exact parameter names and algorithms differ by vendor [Unverified], so the principles below should be mapped to the specific block's documentation.

### Actuator Saturation and Integrator Windup

#### Mechanism

Consider the ISA-form PID with a filtered derivative and a saturating actuator:

$$v(t)=u_{ff}(t)+K_p\big(b\,r-y\big)+I(t)+D(t),\qquad u(t)=\operatorname{sat}\big(v(t)\big)$$



$$\dot I=K_i\,e,\qquad e=r-y,\qquad K_i=\frac{K_p}{T_i}$$



$$\operatorname{sat}(v)=\min\big(\max(v,u_{\min}),u_{\max}\big)$$

Here $r$ is the setpoint, $y$ the measurement, $b$ the setpoint weight, $u_{ff}$ an optional feedforward term, and $D(t)$ the derivative term.

While $v>u_{\max}$ the plant sees a constant input $u_{\max}$, so $y$ cannot respond to further growth in $v$. If the error remains positive (for example, the setpoint is out of reach), the integral grows without bound:

$$I(t)=I(t_0)+K_i\int_{t_0}^{t}e(\tau)\,d\tau$$

When the error eventually reverses, the controller output stays saturated until the integral has been discharged. A hand estimate of the unwind time, for an approximately constant negative error $e_-$ and excess integral $I_{ex}$ above the level that would unsaturate the output, is

$$t_{\text{unwind}}\approx\frac{I_{ex}}{K_i\,|e_-|}$$

This is an idealization, because the error is not constant in a real loop [Inference].

#### Symptoms

- Large overshoot after a large setpoint step, even when the linear design predicts a modest overshoot.
- Output stuck at a limit after the process variable has already crossed the setpoint.
- Long, slow recovery after a disturbance or start-up transient.
- Limit-cycle behavior when saturation, integral action, and plant delay interact.
- Poor behavior at start-up of batch processes, furnaces, and tank filling, where the PV is far from the setpoint for a long time.

#### Where Windup Arises Beyond Simple Saturation

- **Rate limits:** Actuators with limited slew rate (valves, drives with acceleration limits) act like saturation on $\dot u$.
- **Cascade control:** An outer controller winds up when the inner loop is saturated or in manual.
- **Split-range and override control:** Only one of several controllers is active, and the inactive ones must track.
- **Open loop conditions:** Manual mode, failed sensors, or interlocks that disable the output.
- **Actuator faults:** Stuck valves, tripped drives, or communication loss.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 290" width="700" height="290" role="img" fill="none" stroke="currentColor" stroke-width="1.5">
<title>(svg_diagram) Back-Calculation Anti-Windup Structure</title>
<text x="350" y="22" text-anchor="middle" font-size="15" fill="currentColor" stroke="none">(svg_diagram) Back-Calculation Anti-Windup Structure</text>
<text x="14" y="164" font-size="12" fill="currentColor" stroke="none">e</text>
<line x1="30" y1="170" x2="80" y2="170" />
<line x1="50" y1="170" x2="50" y2="58" />
<line x1="50" y1="58" x2="80" y2="58" />
<rect x="80" y="40" width="70" height="36" />
<text x="115" y="63" text-anchor="middle" font-size="13" fill="currentColor" stroke="none">Kp (+D)</text>
<line x1="150" y1="58" x2="440" y2="58" />
<line x1="440" y1="58" x2="440" y2="158" />
<rect x="80" y="152" width="60" height="36" />
<text x="110" y="175" text-anchor="middle" font-size="13" fill="currentColor" stroke="none">Ki</text>
<line x1="140" y1="170" x2="178" y2="170" />
<circle cx="190" cy="170" r="12" />
<text x="183" y="159" font-size="10" fill="currentColor" stroke="none">+</text>
<text x="196" y="196" font-size="10" fill="currentColor" stroke="none">+</text>
<line x1="202" y1="170" x2="225" y2="170" />
<rect x="225" y="152" width="60" height="36" />
<text x="255" y="175" text-anchor="middle" font-size="13" fill="currentColor" stroke="none">1/s</text>
<line x1="285" y1="170" x2="428" y2="170" />
<text x="340" y="160" font-size="12" fill="currentColor" stroke="none">I</text>
<circle cx="440" cy="170" r="12" />
<text x="433" y="150" font-size="10" fill="currentColor" stroke="none">+</text>
<text x="424" y="162" font-size="10" fill="currentColor" stroke="none">+</text>
<line x1="452" y1="170" x2="500" y2="170" />
<circle cx="480" cy="170" r="3" fill="currentColor" />
<text x="462" y="160" font-size="12" fill="currentColor" stroke="none">v</text>
<rect x="500" y="152" width="70" height="36" />
<text x="535" y="175" text-anchor="middle" font-size="13" fill="currentColor" stroke="none">sat</text>
<line x1="570" y1="170" x2="660" y2="170" />
<circle cx="600" cy="170" r="3" fill="currentColor" />
<text x="650" y="160" font-size="12" fill="currentColor" stroke="none">u</text>
<line x1="480" y1="170" x2="480" y2="228" />
<line x1="600" y1="170" x2="600" y2="240" />
<line x1="600" y1="240" x2="492" y2="240" />
<circle cx="480" cy="240" r="12" />
<text x="467" y="222" font-size="10" fill="currentColor" stroke="none">−</text>
<text x="500" y="256" font-size="10" fill="currentColor" stroke="none">+</text>
<line x1="468" y1="240" x2="400" y2="240" />
<rect x="330" y="222" width="70" height="36" />
<text x="365" y="245" text-anchor="middle" font-size="13" fill="currentColor" stroke="none">1/Tt</text>
<line x1="330" y1="240" x2="190" y2="240" />
<line x1="190" y1="240" x2="190" y2="182" />
<text x="250" y="232" font-size="11" fill="currentColor" stroke="none">es = u − v</text>
</svg>

### Anti-Windup Strategies

#### Integrator Clamping (Static Limits)

The integral state is limited to a fixed interval:

$$I\leftarrow\min\big(\max(I,I_{\min}),I_{\max}\big)$$

A common choice is $I_{\max}=u_{\max}-u_{\min}$ or limits derived from the allowable output range. This approach is simple and cheap, and it prevents unbounded growth. Its weakness is that fixed limits do not account for the instantaneous proportional and derivative contributions, so the output can still be held in saturation longer than necessary, and a too-small limit removes the integrator's ability to cancel a large steady-state load.

#### Conditional Integration (Integrator Clamping with Direction Test)

Integration is paused whenever the controller is saturated and the error would drive it further into saturation:

$$\text{integrate}=\neg\Big[(v>u_{\max}\wedge e>0)\ \vee\ (v<u_{\min}\wedge e<0)\Big]$$

This is the form usually called *clamping* in PID block documentation, though terminology varies [Unverified]. It lets the integrator move in the direction that brings the controller out of saturation, and it never accumulates excess. A drawback is that the integral may stay frozen at a value far from the steady-state level when the process is slow to respond, and the method gives no explicit control over recovery speed.

A variant stops integration when $|e|$ exceeds a threshold (a proportional-band test), which avoids calculating $v$ but requires tuning the threshold [Inference].

#### Back-Calculation

The integrator receives an extra feedback signal proportional to the difference between the saturated and unsaturated commands:

$$\dot I=K_i\,e+\frac{1}{T_t}\big(u-v\big)$$

where $T_t$ is the **tracking time constant**. This can be read as a dead-zone feedback: $u-v=-\operatorname{dz}(v)$, which is zero when the actuator is unsaturated (so the normal PID is untouched) and pushes $I$ back toward the unsaturated region otherwise.

For a constant error during saturation, setting $\dot I=0$ gives the **steady-state excess**

$$v-u=T_t\,K_i\,e=\frac{T_t}{T_i}\,K_p\,e$$

so the unsaturated command stays only a bounded amount beyond the limit, and $I$ converges with time constant $T_t$. In particular, with $T_t=T_i$ the integral settles to the saturated output (in the absence of feedforward and derivative terms), because $v-u=K_pe$ implies $I=u$.

#### Tracking Mode and External Reset

A generalization uses a measured or externally supplied signal $u_{track}$ instead of the model-based $\operatorname{sat}(v)$:

$$\dot I=K_i\,e+\frac{1}{T_t}\big(u_{track}-v\big)$$

Uses include:

- **Measured actuator position:** Feeding back the actual valve or drive position captures rate limits, deadband, and hardware limits that the controller's internal saturation model does not know about.
- **Manual mode and bumpless transfer:** $u_{track}$ is the operator's manual output.
- **Cascade and override control:** Each controller tracks the signal that was actually applied.
- **Interlocks:** The controller tracks a safe output while the loop is blocked.

Some vendors call this *external reset feedback* or *track input* [Unverified].

#### Velocity (Incremental) Form

The controller computes an increment $\Delta u[k]$ and adds it to the previous applied output:

$$\Delta u[k]=K_p\big(e_P[k]-e_P[k-1]\big)+K_iT_s\,e[k]+\Delta u_D[k],\qquad u[k]=\operatorname{sat}\big(u[k-1]+\Delta u[k]\big)$$

where $e_P=b\,r-y$. Because $u[k-1]$ is the saturated (or measured) previous output, the integral state is implicitly clamped. The form also gives bumpless manual/auto transfer when the previous output is taken from the manual value. Drawbacks: it cannot implement a pure P or PD controller without an integral term, small increments can be lost to quantization, and it requires care with setpoint weighting [Inference].

#### Conditioning Technique and Generalized Anti-Windup

For general controllers (not only PID), the controller states are corrected by a feedback of the saturation error, designed so the controller output tracks the actual input in saturation. The **conditioning technique** (Hanus) and the **generalized anti-windup** framework (Kothare et al.) fit this view, and back-calculation is a special case [Unverified: exact equivalence conditions depend on the controller structure]. Optimization-based designs with guaranteed regional stability exist but are beyond classical PID practice.

For an open-loop unstable plant with a bounded actuator, anti-windup cannot enlarge the set of initial conditions from which the loop can be stabilized, since this is limited by the actuator [Inference].

#### Setpoint Management

Windup is often avoided at its source by not asking for the impossible:

- **Setpoint ramp or rate limiter:** Limits how fast $r$ can change.
- **Setpoint filter:** First-order or second-order reference filter, equivalent to setpoint weighting in effect.
- **Reference governor:** Modifies $r$ online to keep $u$ and $y$ within constraints [Unverified: design details vary].

#### Comparison

| Method | Extra tuning parameter | Handles rate limits / measured actuator | Recovery behavior | Complexity |
| --- | --- | --- | --- | --- |
| Static integrator clamp | $I_{\min}$, $I_{\max}$ | No | Can be slow or restrict load rejection | Very low |
| Conditional integration | None (or threshold) | Partially | Fast exit from saturation | Low |
| Back-calculation | $T_t$ | Yes (with measured $u$) | Smooth, tunable | Low to moderate |
| Tracking / external reset | $T_t$, track signal | Yes | Smooth, supports cascade and manual | Moderate |
| Velocity form | None | Yes (implicitly) | Simple, bumpless | Low |
| Setpoint governor | Rate or constraint settings | Not applicable | Avoids saturation | Moderate |

#### Choosing the Tracking Time Constant $T_t$

- A small $T_t$ makes the integrator unwind quickly, but brief saturation caused by noise or a short transient can disturb the integral action.
- A large $T_t$ makes the anti-windup slow and leaves excess integral state.
- A commonly cited compromise for PID is $T_d<T_t<T_i$, with $T_t=\sqrt{T_iT_d}$ as a typical pick [Unverified: rule of thumb, sources differ].
- For PI controllers (no derivative term), values in the range $T_t\approx T_i/2$ to $T_i$ are often used [Unverified: rule of thumb]. The choice $T_t=T_i$ makes the integral settle to the saturated output in the idealized case above.
- If the actuator position is measured and has noticeable lag, $T_t$ should be longer than the actuator lag to avoid interaction between the tracking loop and the actuator dynamics [Inference].

#### Worked Example: Windup with an Unreachable Setpoint

**Example**

Plant: $G(s)=\dfrac{1}{10s+1}$ with actuator limits $u\in[-1,1]$. Controller: PI with $K_p=2$, $T_i=5\ \text{s}$, so $K_i=0.4\ \text{s}^{-1}$. The setpoint is $r=2$ for $0\le t<60\ \text{s}$ (unreachable, since the maximum steady-state output is $1$), then steps to $r=0.5$.

*Phase 1 (setpoint unreachable).* Since $v=K_p e+I\ge 2\cdot 1=2>u_{\max}$ throughout, the output stays at $u=1$ and the plant output follows $y(t)=1-e^{-t/10}$. Then

$$\int_0^{60}y\,dt=60-10\left(1-e^{-6}\right)\approx 50.02,\qquad \int_0^{60}e\,dt=120-50.02\approx 69.98$$

*No anti-windup:* $I(60)=0.4\times 69.98\approx 28.0$.

*After the step to $r=0.5$:* $y\approx 0.9975$, so $e\approx-0.4975$ and $v=K_pe+I\approx-0.995+28.0\approx 27$, far above the limit. The integral decreases at $K_i|e|\approx 0.199\ \text{s}^{-1}$, and the output leaves saturation when $v<1$, i.e. $I<1.995$. This needs a decrease of about $26.0$, so

$$t_{\text{unwind}}\approx\frac{26.0}{0.199}\approx 130\ \text{s}$$

*Back-calculation with $T_t=T_i=5\ \text{s}$:* At the end of Phase 1 the integral has settled near $I\approx u_{\max}=1$ (excess $v-u=T_tK_ie\approx 2.0$). After the step, $v\approx-0.995+1.0\approx 0$, which is below the limit, so the controller leaves saturation within about one sample.

*Conditional integration:* The integral never accumulates because $v>u_{\max}$ and $e>0$ throughout Phase 1, so $I(60)\approx 0$, and the controller also leaves saturation immediately after the step.

| Strategy | $I(60)$ | Time to leave saturation after the step |
| --- | --- | --- |
| None | $\approx 28.0$ | $\approx 130\ \text{s}$ |
| Conditional integration | $\approx 0$ | about one sample |
| Back-calculation, $T_t=T_i$ | $\approx 1.0$ | about one sample |

All values are hand-computed under the stated idealizations (constant output while saturated, small-step discretization effects ignored) and rounded. Run the reference simulation below to confirm.

### Practical PID Implementation

#### Controller Structure

The practical two-degree-of-freedom ISA form combines setpoint weighting, derivative on measurement, and a filtered derivative:

$$u=K_p\big(b\,r-y\big)+\frac{K_p}{T_i}\int_0^t(r-y)\,d\tau-\frac{K_pT_d\,s}{1+T_ds/N}\,y$$

The three tuning-independent features:

- **Derivative on measurement:** Using $-y$ rather than $e$ in the derivative term removes the derivative spike when $r$ changes in steps. Load-disturbance response is unchanged.
- **Setpoint weighting $b$** ($0\le b\le 1$): Reduces proportional kick and overshoot on setpoint changes, with no effect on disturbance rejection. Some implementations also weight the derivative path with a coefficient $c$, typically $c=0$.
- **Derivative filter ratio $N$:** The high-frequency gain of the controller approaches $K_p(1+N)$, so $N$ sets the noise gain. Typical values are $5\le N\le 20$ [Unverified: vendor defaults vary].

Always check whether a controller block implements the ideal (ISA), parallel, or series (interacting) form before entering tuning values. Behavior and conversion formulas differ.

#### Discretization

For sampling period $T_s$:

| Term | Forward Euler | Backward Euler | Tustin (trapezoidal) |
| --- | --- | --- | --- |
| Integral $I$ | $I[k+1]=I[k]+K_iT_s\,e[k]$ | $I[k]=I[k-1]+K_iT_s\,e[k]$ | $I[k]=I[k-1]+K_iT_s\,\dfrac{e[k]+e[k-1]}{2}$ |
| Filtered derivative | Stable only if $NT_s/T_d<2$ | Stable for any $T_d>0$ | Stable, but the filter pole maps close to $z=-1$ for large $NT_s/T_d$, which can cause ringing [Inference] |

For the filtered derivative on measurement, the backward-Euler form is

$$D[k]=\frac{T_d}{T_d+NT_s}\,D[k-1]-\frac{K_pT_dN}{T_d+NT_s}\big(y[k]-y[k-1]\big)$$

This follows from $\dfrac{T_d}{N}\dot D+D=-K_pT_d\dot y$ with backward differences. It stays well behaved even when $T_d/N$ is comparable to $T_s$, which is why it is a common default.

The integral update is placed after the output limiting step, so the anti-windup term uses the final $u$ and $v$ of the same sample:

$$I[k+1]=I[k]+K_iT_s\,e[k]+\frac{T_s}{T_t}\big(u[k]-v[k]\big)$$

#### Sampling Rate and Measurement Conditioning

- Sample fast enough that the closed-loop crossover $\omega_c$ satisfies roughly $\omega_cT_s\approx 0.15$ to $0.5$ rad [Unverified: rule of thumb from digital control texts].
- Keep $T_d/N$ at least a few sampling periods [Unverified: heuristic].
- Sampling and computation delay behave like additional dead time, reducing the phase margin by roughly $\omega_c(T_s/2+\tau_{comp})$ in radians for a zero-order hold [Inference: first-order approximation].
- Use an analog anti-aliasing filter before the ADC, and a digital low-pass filter on the measurement if noise is significant. A measurement filter adds lag, so include it in the loop model when tuning.
- Run the PID in a **fixed-period task** and use the actual period. Timing jitter makes the integral and derivative terms inaccurate. When the period varies, compute coefficients from the measured $\Delta t$ or use a hardware timer interrupt.

#### Bumpless Transfer

**Manual to automatic.** While in manual, the controller tracks the manual output so that the first automatic output equals the last manual one:

$$I\leftarrow u_{man}-u_{ff}-K_p(b\,r-y)-D$$

This is equivalent to anti-windup with $T_t\to 0$ (a hard reset) for that sample.

**Parameter changes.** If the integral state is stored as $I=\int K_i\,e\,dt$ (accumulating the gain-scaled error), changing $K_p$ or $T_i$ does not change $I$ and causes no output step. If the state is stored as $\int e\,dt$ and multiplied by $K_i$ at output time, a gain change produces an immediate jump in $u$.

**Setpoint and mode changes in cascade.** The outer controller should track the inner loop's actual setpoint when the inner loop is in manual or limited.

#### Output Rate Limiting and Actuator Feedback

An output rate limiter

$$u[k]=\operatorname{clamp}\big(u_{sat}[k],\ u[k-1]-\Delta u_{\max},\ u[k-1]+\Delta u_{\max}\big)$$

protects mechanical equipment, but it is also a source of windup. The back-calculation term must use the final limited output (or the measured actuator position), not just the amplitude-limited value.

#### Feedforward

When a feedforward term $u_{ff}$ is added to the PID output, saturation applies to the total $v$, and the anti-windup term acts on the sum. Windup protection that looks only at the PID output (without $u_{ff}$) will mis-detect saturation.

#### Cascade and Override Structures

- **Cascade:** The inner controller's actual setpoint (after limits) should be fed back to the outer controller as its tracking signal. The outer controller's output limits should equal the inner setpoint limits.
- **Selector (override) control:** Several controllers compete for one actuator, and each non-selected controller must track the selected output so it does not wind up.

#### Quantization, Scaling, and Numerical Issues

- **Integrator stall:** With a small $K_iT_s$ or a small error, the increment $K_iT_s\,e$ can be smaller than the resolution of the accumulator, so the integral stops changing. In floating point, an increment smaller than about $|I|\cdot 2^{-24}$ is lost in single precision [Inference]. Use a wider accumulator (64-bit float or 32-bit integer with scaling) for long integration times.
- **Fixed-point:** Scale the integral state to a wider type than the output, saturate on overflow, and use rounding rather than truncation to avoid bias.
- **ADC/DAC resolution:** Limited resolution makes the derivative term noisy. Increase the filter ratio $N$ or filter the measurement.
- **Deadband and stiction:** Valve stiction with integral action produces limit-cycle "hunting". An error deadband or integral deadband can reduce it at the cost of steady-state offset [Inference].

#### Per-Sample Execution Order

```mermaid
flowchart TD
    A["Read PV and setpoint, apply measurement filter"] --> B["Compute e = r - y and P = Kp(b r - y)"]
    B --> C["Update filtered derivative D from y[k] - y[k-1]"]
    C --> D["v = u_ff + P + I + D"]
    D --> E{"Manual or tracking mode?"}
    E -- "Yes" --> F["u = u_track, set I = u - u_ff - P - D"]
    E -- "No" --> G["u_sat = clamp(v, umin, umax), then rate limit"]
    G --> H["Choose u_eff: measured actuator position if available, else u"]
    H --> I["I = I + Ki Ts e + (Ts/Tt)(u_eff - v)"]
    F --> J["Write output, store y[k] and states"]
    I --> J
```

#### Method Selection

```mermaid
flowchart TD
    S{"Is the actuator position measured, or are there rate limits?"}
    S -- "Yes" --> T["Back-calculation / tracking with measured actuator signal"]
    S -- "No" --> U{"Need explicit control over recovery speed?"}
    U -- "Yes" --> V["Back-calculation with tuned Tt"]
    U -- "No" --> W["Conditional integration (clamping with direction test)"]
    T --> X{"Cascade, override or manual/auto switching?"}
    V --> X
    W --> X
    X -- "Yes" --> Y["Add tracking input and outer-loop limit tracking"]
    X -- "No" --> Z["Add setpoint ramp or governor if saturation is frequent"]
```

### Reference Implementations

#### Python: PID with Selectable Anti-Windup and Windup Demonstration

```python
import math

class PID:
    """ISA-form PID, derivative on measurement (filtered), selectable anti-windup.
    aw: "none" | "clamp" (conditional integration) | "backcalc"
    """
    def __init__(self, Kp, Ti, Td, Ts, N=10.0, b=1.0,
                 umin=-1.0, umax=1.0, Tt=None, aw="backcalc"):
        self.Kp, self.Ti, self.Td, self.Ts, self.N, self.b = Kp, Ti, Td, Ts, N, b
        self.umin, self.umax, self.aw = umin, umax, aw
        self.Ki = Kp / Ti if (Ti and math.isfinite(Ti)) else 0.0
        if Tt is None:
            Tt = math.sqrt(Ti * Td) if (Td > 0 and math.isfinite(Ti)) else Ti
        self.Tt = Tt
        self.I = 0.0
        self.D = 0.0
        self.y_prev = None

    def update(self, r, y, u_track=None, u_ff=0.0, u_act=None):
        if self.y_prev is None:
            self.y_prev = y
        e = r - y
        P = self.Kp * (self.b * r - y)
        if self.Td > 0.0:
            den = self.Td + self.N * self.Ts
            self.D = (self.Td / den) * self.D \
                     - (self.Kp * self.Td * self.N / den) * (y - self.y_prev)
        v = u_ff + P + self.I + self.D

        if u_track is not None:                       # manual / tracking mode
            u = min(max(u_track, self.umin), self.umax)
            self.I = u - u_ff - P - self.D            # bumpless transfer
        else:
            u = min(max(v, self.umin), self.umax)
            u_eff = u if u_act is None else u_act     # measured actuator if available
            if self.Ki != 0.0:
                if self.aw == "none":
                    self.I += self.Ki * self.Ts * e
                elif self.aw == "clamp":
                    pushing = (v > self.umax and e > 0) or (v < self.umin and e < 0)
                    if not pushing:
                        self.I += self.Ki * self.Ts * e
                elif self.aw == "backcalc":
                    self.I += self.Ki * self.Ts * e + (self.Ts / self.Tt) * (u_eff - v)
                else:
                    raise ValueError(self.aw)
        self.y_prev = y
        return u


def simulate(aw, Kp=2.0, Ti=5.0, Ts=0.1, t_end=300.0):
    """First-order plant 1/(10s+1), |u| <= 1, unreachable setpoint then step down."""
    ctrl = PID(Kp, Ti, 0.0, Ts, umin=-1.0, umax=1.0, aw=aw)
    y, Tp, Kpl = 0.0, 10.0, 1.0
    t_leave = None
    for k in range(int(t_end / Ts)):
        t = k * Ts
        r = 2.0 if t < 60.0 else 0.5
        u = ctrl.update(r, y)
        y += Ts * (-y + Kpl * u) / Tp                 # forward Euler plant
        if t >= 60.0 and t_leave is None and u < ctrl.umax - 1e-9:
            t_leave = t - 60.0
    return t_leave

if __name__ == "__main__":
    for mode in ("none", "clamp", "backcalc"):
        print(mode, "time to leave saturation after step:", simulate(mode), "s")
```

**Output**

Hand-estimated values from the worked example (the script's printed formatting may differ): `none` about 130 s, `clamp` and `backcalc` about one sample period. [Unverified: exact printed values depend on the Euler discretization of the plant and on floating-point details. Run the script to confirm.]

#### C: Embedded PID with Back-Calculation and Manual Tracking

```c
#include <math.h>

typedef struct {
    float Kp, b;
    float ki_ts;        /* Kp/Ti*Ts            */
    float ad, bd;       /* derivative filter coefficients */
    float kt;           /* Ts/Tt               */
    float umin, umax;
    float I, D, y_prev;
    int   first;
} pid_ctrl_t;

static float clampf(float x, float lo, float hi) {
    return (x < lo) ? lo : ((x > hi) ? hi : x);
}

void pid_init(pid_ctrl_t *c, float Kp, float Ti, float Td, float Ts,
              float N, float b, float Tt, float umin, float umax)
{
    float den = Td + N * Ts;                 /* positive when N*Ts > 0 */
    c->Kp = Kp;  c->b = b;
    c->ki_ts = (Ti > 0.0f && isfinite(Ti)) ? (Kp / Ti) * Ts : 0.0f;
    c->ad = (Td > 0.0f) ? Td / den : 0.0f;
    c->bd = (Td > 0.0f) ? Kp * Td * N / den : 0.0f;
    c->kt = Ts / Tt;                         /* Tt must be > 0 */
    c->umin = umin;  c->umax = umax;
    c->I = 0.0f;  c->D = 0.0f;  c->y_prev = 0.0f;  c->first = 1;
}

float pid_step(pid_ctrl_t *c, float r, float y, float u_ff,
               int manual, float u_man)
{
    if (c->first) { c->y_prev = y; c->first = 0; }

    float e = r - y;
    float P = c->Kp * (c->b * r - y);
    c->D = c->ad * c->D - c->bd * (y - c->y_prev);
    float v = u_ff + P + c->I + c->D;
    float u;

    if (manual) {
        u = clampf(u_man, c->umin, c->umax);
        c->I = u - u_ff - P - c->D;                  /* bumpless tracking */
    } else {
        u = clampf(v, c->umin, c->umax);
        c->I += c->ki_ts * e + c->kt * (u - v);      /* back-calculation  */
    }
    c->y_prev = y;
    return u;
}
```

Call `pid_step` from a fixed-period timer task. For long integration times with small $K_iT_s$, consider a double-precision or scaled-integer integral state to avoid integrator stall.

#### IEC 61131-3 Structured Text: PID Function Block

The block uses IEC argument order for `LIMIT(MN, IN, MX)`. It is a teaching skeleton: a production block also needs input validation, fault handling, alarms, and a measured-actuator feedback input.

```plaintext
FUNCTION_BLOCK FB_PID_AW
VAR_INPUT
    SP, PV   : REAL;
    Kp       : REAL;
    Ti       : REAL;               // seconds, 0 = integral disabled
    Td       : REAL;               // seconds
    N        : REAL := 10.0;       // derivative filter ratio
    b        : REAL := 1.0;        // setpoint weight
    Tt       : REAL := 1.0;        // tracking time constant, > 0
    Ts       : REAL;               // fixed task period in seconds, > 0
    OutMin   : REAL;
    OutMax   : REAL;
    FF       : REAL;               // feedforward
    Manual   : BOOL;
    ManOut   : REAL;
END_VAR
VAR_OUTPUT
    Out      : REAL;
END_VAR
VAR
    I, D, PVprev, P, v, e, den, Ki : REAL;
    init     : BOOL := TRUE;
END_VAR

IF init THEN
    PVprev := PV;
    init   := FALSE;
END_IF;

e := SP - PV;
P := Kp * (b * SP - PV);

IF Td > 0.0 THEN
    den := Td + N * Ts;
    D   := (Td / den) * D - (Kp * Td * N / den) * (PV - PVprev);
ELSE
    D := 0.0;
END_IF;

v := FF + P + I + D;

IF Manual THEN
    Out := LIMIT(OutMin, ManOut, OutMax);
    I   := Out - FF - P - D;                       // bumpless transfer
ELSE
    Out := LIMIT(OutMin, v, OutMax);
    IF Ti > 0.0 THEN
        Ki := Kp / Ti;
        I  := I + Ki * Ts * e + (Ts / Tt) * (Out - v);   // back-calculation
    END_IF;
END_IF;

PVprev := PV;
END_FUNCTION_BLOCK
```

### Testing and Commissioning

1. **Saturation test:** Command a setpoint step large enough to saturate the actuator for several time constants, then step back. Verify that the output leaves saturation promptly and that the overshoot is acceptable.
2. **Unreachable setpoint test:** Apply a setpoint beyond the process capability for a long period, then restore it, as in the worked example.
3. **Manual/auto switching:** Toggle modes at several operating points and confirm there is no output step.
4. **Parameter change test:** Change $K_p$, $T_i$, and $T_d$ online and confirm there is no output bump.
5. **Noise test:** Inject measurement noise and check actuator activity (peak and rate), then adjust $N$ or the measurement filter.
6. **Actuator fault test:** Simulate a stuck or tripped actuator and confirm the controller state remains bounded and that recovery is safe.
7. **Timing test:** Verify the execution period under peak CPU or network load, since jitter affects integral and derivative accuracy.
8. **Performance metrics:** Compare candidate settings using IAE, overshoot, settling time, and control effort:

$$\text{IAE}=\int_0^{\infty}|e(t)|\,dt$$

Validate in simulation first, then hardware-in-the-loop, then on the live system with conservative limits.

### Practical Considerations in CPS and Industry 4.0

- **Networked actuators:** Communication delay and jitter between controller and actuator add dead time and make the saturation model inaccurate. Prefer measured actuator feedback for tracking when the fieldbus provides it.
- **Safety and interlocks:** Output limits belong in both the controller (for anti-windup) and an independent safety layer. Do not rely on controller limits as the only protection.
- **Cascade and supervisory layers:** Edge or cloud optimizers that change setpoints should respect rate limits and constraints, and should not send setpoints that keep inner loops saturated.
- **Monitoring:** Logging the fraction of time a loop spends saturated is a useful indicator of mis-sized actuators, wrong setpoints, or poor tuning. Control loop performance monitoring tools can flag this [Unverified: tool capabilities vary].
- **Remote parameter updates:** When parameters are changed over OPC UA or a similar protocol, apply them at a safe sample boundary, preserve the integral state, and range-check values. Platform-specific behavior varies [Unverified].
- **Configuration management:** Record controller form (ISA, parallel, series), units (seconds vs. minutes, gain vs. proportional band), and the $T_t$ setting with the loop's tuning data.

### Common Pitfalls

- Applying anti-windup based on the controller's internal limits when the real actuator has additional rate limits or position limits that are not modeled.
- Setting $T_t$ much smaller than the sample time or the actuator lag, which can make the tracking loop itself unstable or noisy [Inference].
- Setting $T_t$ so large that the anti-windup effectively does nothing.
- Computing the integral update before the output limiting step, so the anti-windup term uses stale values.
- Ignoring feedforward or derivative contributions when testing for saturation.
- Using derivative on error with step setpoints (derivative kick), or an unfiltered derivative on a noisy signal.
- Storing the integral as $\int e\,dt$ and rescaling it by $K_i$ at output time, which makes online gain changes bump the output.
- Forgetting that tracking or manual mode must also reset the derivative filter and the previous measurement.
- Not guarding against $T_i=0$, $T_t=0$, or $T_s=0$, which produce division by zero.
- Using integrator limits that are too tight, preventing the controller from rejecting large steady disturbances.
- Letting the integral stall in low-precision arithmetic.
- Using anti-windup alone to fix a process that is persistently saturated, when the actuator is under-sized or the setpoint is unreachable.

**Key Points**

- Integrator windup occurs when the actuator saturates while the integral state keeps accumulating, so the controller must unwind before the output leaves the limit.
- Conditional integration stops accumulation in the direction of saturation, and back-calculation feeds $\dfrac{1}{T_t}(u-v)$ into the integrator so the state converges to a bounded excess $v-u=T_tK_ie$.
- Tracking and external-reset forms generalize back-calculation to measured actuator positions, manual mode, cascades, and overrides.
- A practical PID uses derivative on measurement, a filtered derivative ($N$ typically 5 to 20), setpoint weighting, backward-Euler or Tustin discretization, and a fixed sampling period.
- Bumpless transfer relies on storing the integral as a gain-scaled accumulation and on state tracking in manual mode.
- Implementation details such as quantization, accumulator width, rate limits, and timing often matter as much as the tuning values.

**Conclusion**

Anti-windup turns an ideal PID into one that behaves sensibly when the physical actuator cannot follow its commands. Back-calculation with a measured actuator signal is the most general low-cost method, conditional integration is a simple alternative, and the two can be combined with setpoint ramping to avoid saturation in the first place. Together with derivative filtering, setpoint weighting, sound discretization, and bumpless transfer, these techniques make a PID loop robust enough for industrial controllers and embedded cyber-physical systems. Parameter values such as $T_t$ and $N$ are starting points that should be validated against the plant, actuator, and sampling constraints of the specific application.

**References**

- Åström, K.J. and Hägglund, T., *Advanced PID Control*, ISA, 2006.
- Åström, K.J. and Rundqwist, L., "Integrator Windup and How to Avoid It," Proc. American Control Conference, 1989.
- Hanus, R., Kinnaert, M. and Henrotte, J.L., "Conditioning Technique, a General Anti-Windup and Bumpless Transfer Method," Automatica, 1987.
- Kothare, M.V., Campo, P.J., Morari, M. and Nett, C.N., "A Unified Framework for the Study of Anti-Windup Designs," Automatica, 1994.
- Tarbouriech, S. and Turner, M., "Anti-Windup Design: An Overview of Some Recent Advances and Open Problems," IET Control Theory & Applications, 2009.
- Åström, K.J. and Wittenmark, B., *Computer-Controlled Systems*, Prentice Hall, 3rd ed., 1997.
- IEC 61131-3, *Programmable controllers: Programming languages*.

[Unverified] Bibliographic details are given from recall and were not re-checked against the sources. Confirm titles, years, and editions before citing, and check any specific tuning rule (for example the $T_t$ guidance) against the referenced text.

**Related Topics**

- Two-degree-of-freedom PID and setpoint filtering
- Cascade, ratio, split-range, and selector (override) control
- Generalized anti-windup and the conditioning technique
- Model predictive control as a constraint-aware alternative
- Reference governors and constrained control
- Bumpless transfer for gain-scheduled and switched controllers
- Stiction detection and valve diagnostics
- Digital control: Tustin, matched pole-zero, and sampling-rate selection
- Fixed-point arithmetic and numerical issues in embedded controllers
- Control loop performance monitoring and saturation analytics
- OPC UA parameter management and remote loop commissioning