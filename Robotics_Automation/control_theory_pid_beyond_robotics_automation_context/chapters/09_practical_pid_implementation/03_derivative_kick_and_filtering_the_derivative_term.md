## Derivative Kick and Filtering the Derivative Term

### Overview

The ideal derivative control law, $u_D(t)=K_d\,de(t)/dt$, produces two well-known practical problems when implemented naively: **derivative kick**, a large transient spike triggered by step changes in the setpoint, and **noise amplification**, where sensor noise is amplified unboundedly at high frequency. Both issues, introduced briefly in Derivative Control and Damping Improvement, are addressed here with their standard remedies — differentiating the measurement rather than the error, and applying a low-pass filter to the derivative term.

### Derivative Kick: Mechanism

Recall the error signal $e(t)=r(t)-y(t)$. If the derivative term acts directly on this error:

$$u_D(t)=K_d\frac{de(t)}{dt}=K_d\left(\frac{dr(t)}{dt}-\frac{dy(t)}{dt}\right)$$

**Key Points**

- When the reference $r(t)$ changes as a **step** (a common event: a new setpoint command, a trajectory waypoint change), its derivative $dr/dt$ is theoretically a Dirac delta function — infinite in magnitude, zero in duration.
- In a real sampled digital implementation, this manifests not as a literal infinity but as a very large finite spike over one sample interval, computed as $\Delta r/T_s$ — proportionally larger for larger setpoint steps and smaller sample periods.
- This spike is entirely an artifact of the setpoint change, not a response to actual plant error dynamics — it directly commands a large, often undesirable, transient actuator effort (e.g., a sudden large torque command to a robotic joint immediately following a new position target).

### Worked Example: Quantifying the Kick

Consider a position controller with $K_d=5$, sample period $T_s=0.001\,\text{s}$, and a setpoint step of $\Delta r=0.1\,\text{m}$ applied at one sample instant.

**Example**

Using error-based derivative: $\Delta e/T_s=0.1/0.001=100\,\text{units/s}$, giving a one-sample derivative contribution of:

$$u_D=K_d\times100=5\times100=500$$

**Output**: A single-sample control command of 500 (in whatever units the actuator command uses) — likely far exceeding the actuator's normal operating range and probably its saturation limit, producing an abrupt, undesirable transient with no relation to the plant's actual tracking error dynamics.

### The Standard Fix: Derivative on Measurement

**Procedure**

Instead of differentiating the error, differentiate the **measured process variable** $y(t)$ directly, and apply it with a negative sign (since $d(-y)/dt=-dy/dt$, and increasing output should reduce a positive-error-driven control effort in the same way increasing error's derivative would):

$$u_D(t)=-K_d\frac{dy(t)}{dt}$$

**Key Points**

- Because $y(t)$ (the physical process measurement) evolves continuously — it cannot jump instantaneously even when the setpoint does, due to physical plant dynamics and inertia — this eliminates the kick entirely: there is no discontinuity in $y(t)$ for the derivative term to amplify.
- The proportional and integral terms still act on the full error $e(t)=r(t)-y(t)$ as usual; only the derivative term's input signal changes from $e(t)$ to $-y(t)$.
- This modification is standard practice in nearly all commercial and industrial PID implementations (sometimes labeled "derivative on PV" — process variable — in industrial controller documentation) and should be considered a default choice rather than an optional refinement, given that virtually every real application involves setpoint changes at some point.

```mermaid
flowchart TD
    A["Setpoint r(t) changes as a step"] --> B{"Derivative acts on error e(t) or measurement y(t)?"}
    B -->|"Error e(t) = r - y"| C["dr/dt spikes at setpoint change"]
    C --> D["Large, undesirable derivative kick transient"]
    B -->|"Measurement y(t) only"| E["y(t) evolves continuously, no discontinuity"]
    E --> F["No kick; derivative responds only to actual plant dynamics"]
```

### Noise Amplification: Mechanism

Independent of the setpoint-kick issue, an ideal differentiator has frequency response magnitude $|C_D(j\omega)|=K_d\omega$, which grows **unboundedly** with frequency.

**Key Points**

- Real sensor signals always contain some measurement noise, typically spread across a broad frequency range including high frequencies well above the loop's useful control bandwidth.
- The unbounded high-frequency gain of an ideal differentiator means this noise is amplified disproportionately — often producing a derivative term dominated by amplified noise rather than meaningful information about the true (typically much lower-bandwidth) signal trend.
- In practice, this manifests as a "chattering" or "buzzing" control signal, actuator wear, audible noise, and unnecessary power dissipation, even when the underlying physical process is behaving smoothly.

### The Standard Fix: Filtered Derivative

**Procedure**

Replace the ideal differentiator with a **filtered derivative**, adding a first-order low-pass element:

$$C_D(s)=\frac{K_ds}{1+\frac{T_d}{N}s}$$

where $N$ is the **filter divisor** (also called the derivative filter coefficient), typically in the range 8 to 20 [Inference — this range is a widely used industrial convention reported across multiple standard control references, not a strict universal requirement; optimal values are plant- and noise-profile-dependent].

**Key Points**

- At low frequency ($\omega\ll N/T_d$), $C_D(s)\approx K_ds$, behaving like the ideal differentiator and providing the intended phase lead.
- At high frequency ($\omega\gg N/T_d$), the filter's own pole dominates, and the gain saturates at approximately $K_dN/T_d$ rather than growing unboundedly — this caps the noise amplification at a finite, tunable level.
- Choosing $N$ involves a direct tradeoff: **larger $N$** preserves more of the ideal derivative's phase lead benefit up to a higher frequency (better damping performance) but allows more noise amplification before the filter's roll-off takes effect; **smaller $N$** more aggressively suppresses noise but sacrifices some of the derivative term's phase-lead benefit near the loop's crossover frequency.

### Worked Example: Filter Design Tradeoff

Continuing the earlier example with $K_d=5$: without filtering, high-frequency noise at, say, $\omega=1000\,\text{rad/s}$ would be amplified by a factor of $K_d\omega=5000$ — extremely severe.

**Example**

With a filter using $N=10$ and, say, $T_d=0.1\,\text{s}$ (filter pole at $\omega=N/T_d=100\,\text{rad/s}$):

- At $\omega=10\,\text{rad/s}$ (well below the filter pole, likely within the useful control bandwidth): gain $\approx K_d\times10=50$, close to the unfiltered ideal behavior.
- At $\omega=1000\,\text{rad/s}$ (well above the filter pole, likely dominated by sensor noise): gain saturates near $K_dN/T_d=5\times10/0.1=500$ instead of growing to 5000 — a 10x reduction in noise amplification at this frequency compared to the unfiltered case.

**Output**: The filtered derivative preserves most of the intended phase-lead benefit at frequencies relevant to control performance while substantially curbing amplification of high-frequency sensor noise — the core value proposition of derivative filtering.

### Discrete-Time Filtered Derivative Implementation

In digital implementations (see Discrete-Time PID Implementation), the continuous filtered derivative is discretized (commonly via the Tustin/bilinear transform or a matched approximation) into a recursive first-order IIR form:

$$D_k=\alpha D_{k-1}+\beta\left(y_k-y_{k-1}\right)$$

where $\alpha$ and $\beta$ are coefficients derived from $K_d$, the filter time constant $T_d/N$, and the sample period $T_s$ [Inference — exact coefficient formulas differ depending on the specific discretization method used and are not standardized identically across all control libraries; consulting the specific implementation's documentation is advisable].

**Key Points**

- This recursive filter structure requires storing only the previous filtered derivative value $D_{k-1}$ and the previous measurement $y_{k-1}$, keeping memory requirements minimal for embedded implementation.
- Some implementations instead apply a separate, explicit low-pass filter to the raw measurement $y(t)$ **before** computing the finite-difference derivative, rather than filtering the derivative term after differencing — both approaches achieve a similar noise-suppression goal, though the exact frequency-response characteristics differ slightly depending on filter placement and order [Unverified — the comparative performance of pre-filtering the measurement versus filtering the computed derivative is implementation- and noise-profile-dependent, and neither approach is universally superior across all applications].

### Alternative: Velocity/State Estimation Instead of Finite Differencing

**Key Points**

- For applications with particularly challenging noise or low sensor resolution (e.g., low-resolution encoders at low robotic joint velocity), some implementations replace simple finite-differencing entirely with a **state observer** (e.g., a Kalman filter or a simpler alpha-beta tracker) that estimates velocity from noisy position measurements using an underlying dynamic model, rather than a purely algebraic finite difference.
- This can provide smoother, more accurate derivative estimates than filtered finite-differencing alone in particularly noisy or low-resolution sensing scenarios, at the cost of additional implementation complexity and the need for a reasonably accurate underlying motion model [Inference — the relative benefit of observer-based estimation over filtered finite-differencing depends on the specific noise characteristics and sensor resolution, and is not universally necessary for all applications].

### Practical Considerations for Robotics

**Key Points**

- Derivative-on-measurement is essentially universal in commercial robotic servo drives and motion controllers, precisely because robotic position/velocity control loops routinely receive discrete setpoint or trajectory waypoint commands where kick would otherwise be a serious practical problem.
- Derivative filter cutoff selection interacts directly with encoder resolution and sampling rate: a low-resolution encoder combined with an aggressive (high-$N$, minimal filtering) derivative term can produce a highly quantized, noisy velocity estimate that dominates the derivative term's output — in such cases, either more conservative filtering or a dedicated velocity estimator is typically necessary.
- For fast inner-loop torque/current control (where noise from PWM switching and current sensing can be significant), derivative action is often minimized or omitted entirely rather than aggressively filtered, since the achievable benefit rarely outweighs the practical noise-handling burden in that specific loop.

**Conclusion**: Derivative kick and noise amplification are structural consequences of the ideal derivative term's mathematical properties (infinite response to setpoint discontinuities, unbounded high-frequency gain) rather than tuning errors — they must be addressed through specific implementation choices: differentiating the measurement rather than the error, and applying a low-pass filter to bound high-frequency gain. Both modifications are standard, near-universal practice in real-world PID implementations and should be treated as default requirements rather than optional refinements whenever derivative action is used.

**Related Topics**

- Derivative Control and Damping Improvement (Theoretical Foundation)
- Discrete-Time PID Implementation and Recursive Filter Structures
- Sensor Noise and Velocity Estimation Techniques (Kalman Filtering, Observers)
- Encoder Resolution and Its Effect on Derivative Term Quality
- Cascade Control: Separating Fast, Noise-Sensitive Inner Loops from Slower Outer Loops