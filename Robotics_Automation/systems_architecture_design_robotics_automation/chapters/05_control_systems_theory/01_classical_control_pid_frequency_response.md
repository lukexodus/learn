## Classical Control (PID, Frequency Response)


### Definition and Scope

Classical control theory encompasses the analysis and design of feedback control systems using transfer functions, frequency-domain methods, and fixed-structure controllers — most prominently the Proportional-Integral-Derivative (PID) controller. It predates and remains foundational to modern state-space control, and continues to dominate industrial and robotic actuator-level control due to its interpretability, minimal model requirements, and proven reliability.

**Key Points**

- Classical control operates primarily in the frequency domain (Laplace/Fourier transforms), analyzing systems via transfer functions rather than explicit internal state
- PID control requires no explicit plant model to implement, only tuning, making it the most widely deployed feedback control architecture in practice
- Frequency response methods (Bode, Nyquist) provide both analysis tools (stability margins) and design tools (loop shaping) for a wide class of linear time-invariant (LTI) systems

---

### 1. The Feedback Control Loop

A standard single-input-single-output (SISO) feedback loop compares a reference (setpoint) $r(t)$ against the measured output $y(t)$, forming an error signal $e(t) = r(t) - y(t)$ that drives a controller $C(s)$, whose output drives a plant $G(s)$:

$$Y(s) = \frac{C(s)G(s)}{1 + C(s)G(s)}R(s)$$

This closed-loop transfer function's denominator, $1 + C(s)G(s) = 0$, defines the system's closed-loop poles and therefore its stability — the central object of analysis in classical control design.

---

### 2. PID Control

#### 2.1 Standard Form

$$u(t) = K_p e(t) + K_i \int_0^t e(\tau)\,d\tau + K_d \frac{de(t)}{dt}$$

with corresponding transfer function:

$$C(s) = K_p + \frac{K_i}{s} + K_d s$$

#### 2.2 Term-by-Term Behavior

- **Proportional ($K_p$):** Produces control action directly proportional to current error. Increasing $K_p$ reduces steady-state error and increases response speed, but excessive $K_p$ reduces stability margin and can induce oscillation or instability.
- **Integral ($K_i$):** Accumulates past error over time, driving steady-state error to zero for a constant (step) reference or disturbance — a pure proportional controller cannot eliminate steady-state error against a constant disturbance, which is the primary motivation for the integral term. Excessive $K_i$ slows settling and can significantly degrade stability margin due to the added phase lag it introduces (a pure integrator contributes a constant −90° phase shift at all frequencies).
- **Derivative ($K_d$):** Responds to the rate of change of error, providing anticipatory ("damping") action that can improve transient response (reduced overshoot, faster settling) and increase stability margin by adding phase lead. Highly sensitive to measurement noise, since differentiation amplifies high-frequency noise — in practice the derivative term is almost always implemented as a filtered derivative (a low-pass-filtered approximation) rather than a pure differentiator.

#### 2.3 Integral Windup

When actuator saturation limits the achievable control output (e.g., a motor at maximum voltage) while error persists, the integral term continues accumulating ("winding up") beyond what the saturated actuator can address, causing significant overshoot once the error finally reverses sign and the accumulated integral term must "unwind." Standard mitigations:

- **Clamping / Conditional Integration:** Stop integral accumulation whenever the controller output is saturated.
- **Back-Calculation:** Actively decay the integral term based on the difference between the commanded (pre-saturation) and actual (saturated) control output.

#### 2.4 Common PID Variants and Practical Implementation

- **PI Control:** Omits the derivative term entirely, common where measurement noise makes derivative action impractical or where the plant's dynamics don't benefit significantly from anticipatory damping.
- **Derivative-on-Measurement:** Applies the derivative term to the measured output $y(t)$ rather than the error $e(t)$, avoiding a large derivative "kick" from step changes in the reference setpoint (since $dr/dt$ is not present in this formulation).
- **Setpoint Weighting:** Applies different weights to the reference signal in the proportional (and sometimes derivative) terms versus the feedback path, decoupling disturbance-rejection tuning from setpoint-tracking response characteristics.

**Example**

A robotic joint position controller uses PID with derivative-on-measurement to avoid a large torque spike when the commanded setpoint changes abruptly (e.g., a new waypoint), since a naive derivative-of-error term would see a near-instantaneous jump in $e(t)$ at that moment and produce an undesirable output spike; differentiating the (continuous) measured joint angle instead avoids this artifact while still providing the same rate-based damping against the joint's own motion.

---

### 3. PID Tuning Methods

#### 3.1 Ziegler-Nichols Method

A classical empirical tuning heuristic: increase $K_p$ (with $K_i = K_d = 0$) until the closed loop exhibits sustained oscillation at the "ultimate gain" $K_u$ with oscillation period $T_u$, then set $K_p, K_i, K_d$ according to standard Ziegler-Nichols lookup ratios derived from $K_u$ and $T_u$. Widely taught as an introductory method but generally produces aggressive, oscillatory tuning by modern standards, and is rarely used as the final tuning in precision robotic applications without subsequent refinement.

#### 3.2 Model-Based Tuning

Given an identified (or first-principles-derived) plant transfer function, PID gains can be directly computed via pole-placement, internal model control (IMC) tuning rules, or loop-shaping to meet specified bandwidth and phase margin targets — generally producing more predictable, less conservative tuning than empirical methods when an adequate plant model is available.

#### 3.3 Auto-Tuning and Relay Feedback

Automated tuning procedures (e.g., relay feedback tests, which induce a controlled limit cycle via a relay nonlinearity to estimate the plant's ultimate gain/period without manual gain sweeping) are standard in commercial industrial controllers, reducing the manual tuning burden while retaining the classical PID structure.

---

### 4. Frequency Response Analysis

#### 4.1 The Frequency Response Concept

For a stable LTI system, the steady-state response to a sinusoidal input at frequency $\omega$ is itself sinusoidal at the same frequency, with a magnitude scaling and phase shift given by the system's transfer function evaluated at $s = j\omega$: $G(j\omega)$. This frequency response fully characterizes the system's behavior for the entire class of LTI analysis and is the basis for Bode and Nyquist methods.

#### 4.2 Bode Plot

Represents $|G(j\omega)|$ (magnitude, typically in dB) and $\angle G(j\omega)$ (phase) as separate plots versus $\log \omega$.

- **Gain Margin (GM):** The factor by which loop gain can increase before the closed-loop system becomes unstable, read from the Bode magnitude plot at the frequency where phase crosses −180°.
- **Phase Margin (PM):** The additional phase lag that can be tolerated before instability, read from the Bode phase plot at the frequency where magnitude crosses 0 dB (unity gain, the "gain crossover frequency").
- **Bandwidth:** The frequency range over which the closed-loop system responds effectively to reference/disturbance signals, typically defined as the frequency at which closed-loop magnitude drops 3 dB below its low-frequency value.

Typical target design values for well-damped, robust closed-loop behavior are a phase margin of roughly 45-60° and a gain margin of at least 6 dB (a factor of ~2), though the precise required margins depend on the application's robustness requirements against model uncertainty. [Inference: exact target margins are convention/application-dependent rather than a universal fixed standard]

#### 4.3 Nyquist Stability Criterion

Plots $G(j\omega)$ directly in the complex plane as $\omega$ sweeps from $-\infty$ to $+\infty$, and determines closed-loop stability by counting encirclements of the critical point $(-1, 0)$: the Nyquist stability criterion states that the number of closed-loop unstable poles equals the number of open-loop unstable poles plus the number of clockwise encirclements of $-1$ by the Nyquist plot (accounting for sign convention). Unlike Bode-based margin analysis, which is most straightforward for simple, minimum-phase, single-loop systems, the Nyquist criterion rigorously handles systems with open-loop unstable poles and provides a complete stability determination rather than only margin estimates.

#### 4.4 Loop Shaping

The design philosophy of directly shaping the open-loop frequency response $C(j\omega)G(j\omega)$ to achieve desired closed-loop properties: high loop gain at low frequency (good disturbance rejection, low steady-state error), a controlled gain crossover frequency and slope (adequate phase margin, controlled bandwidth), and low loop gain at high frequency (noise attenuation, robustness to unmodeled high-frequency dynamics). PID's three terms map naturally onto this framework: integral action boosts low-frequency gain, proportional action sets crossover behavior, and (filtered) derivative action provides phase lead near crossover.

**Key Points**

- Phase margin and gain margin together quantify a system's robustness to model uncertainty and unmodeled dynamics, not just its nominal stability
- Loop shaping provides an intuitive, frequency-domain-native design methodology that directly explains why PID's three terms serve distinct roles across the frequency spectrum
- The Nyquist criterion is strictly more general than Bode-based margin reading and is required for systems with open-loop unstable poles

---

### 5. PID Control Loop Diagram

```mermaid
flowchart LR
    A[Reference r] --> B((Sum))
    B -->|error e| C[Proportional: Kp·e]
    B -->|error e| D[Integral: Ki·∫e dt]
    B -->|error e| E[Derivative: Kd·de/dt]
    C --> F((Sum))
    D --> F
    E --> F
    F -->|control u| G[Plant G(s)]
    G -->|output y| H[Sensor / Measurement]
    H -->|feedback| B
    G --> I[Output y]
```

---

### 6. Bode Plot Stability Margins (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340">
<title>Bode Plot: Gain Margin and Phase Margin (svg_diagram)</title>
<rect x="10" y="10" width="680" height="320" fill="#ffffff" stroke="#333333" stroke-width="1" />
<text x="350" y="30" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Bode Plot: Gain and Phase Margins (svg_diagram)</text>

<text x="40" y="55" font-size="12" font-family="sans-serif">Magnitude (dB)</text>

<line x1="60" y1="70" x2="640" y2="70" stroke="`#cccccc`" stroke-width="1" />

<line x1="60" y1="110" x2="640" y2="110" stroke="`#333333`" stroke-width="1.5" />

<text x="650" y="114" font-size="10" font-family="sans-serif">0 dB</text>

<path d="M60,75 Q300,90 420,110 Q520,130 640,180" fill="none" stroke="`#1f6f9f`" stroke-width="2" />

<line x1="420" y1="70" x2="420" y2="180" stroke="`#5cb85c`" stroke-width="1" stroke-dasharray="4,3" />

<text x="420" y="65" font-size="10" text-anchor="middle" font-family="sans-serif">ωgc (gain crossover)</text>

<text x="40" y="220" font-size="12" font-family="sans-serif">Phase (deg)</text>

<line x1="60" y1="280" x2="640" y2="280" stroke="`#333333`" stroke-width="1.5" />

<text x="650" y="284" font-size="10" font-family="sans-serif">-180°</text>

<path d="M60,235 Q250,250 420,265 Q550,275 640,280" fill="none" stroke="`#d9534f`" stroke-width="2" />

<line x1="420" y1="235" x2="420" y2="280" stroke="`#5cb85c`" stroke-width="1" stroke-dasharray="4,3" />

<line x1="420" y1="265" x2="420" y2="280" stroke="#f0ad4e" stroke-width="3" />
<text x="470" y="272" font-size="11" font-family="sans-serif" fill="#f0ad4e">Phase Margin</text>
<line x1="580" y1="70" x2="580" y2="280" stroke="#999999" stroke-width="1" stroke-dasharray="2,2" />
<text x="580" y="65" font-size="10" text-anchor="middle" font-family="sans-serif">ω at -180°</text>
<line x1="580" y1="155" x2="580" y2="110" stroke="#f0ad4e" stroke-width="3" />
<text x="595" y="135" font-size="11" font-family="sans-serif" fill="#f0ad4e">Gain Margin</text>
</svg>

---

### 7. Comparative Summary: PID Term Frequency Roles

| Term | Frequency Behavior | Primary Benefit | Primary Risk |
| --- | --- | --- | --- |
| Proportional ($K_p$) | Flat gain across frequency | Fast response, reduces error | Reduced stability margin if too high |
| Integral ($K_i$) | High gain at low frequency, −90° phase lag | Eliminates steady-state error | Slower settling, phase lag reduces margin |
| Derivative ($K_d$) | Increasing gain with frequency, +90° phase lead (before filter rolloff) | Adds phase lead, damping, improved margin | Amplifies high-frequency sensor noise |

**Conclusion**

Classical control, anchored by PID control and frequency-domain analysis via Bode and Nyquist methods, remains the dominant practical framework for feedback control in robotics and industrial systems due to its minimal model requirements, interpretable tuning parameters, and well-established stability analysis tools. PID's three terms map directly onto distinct frequency-domain roles — integral action for low-frequency disturbance rejection, proportional action for crossover behavior, and filtered derivative action for phase-margin improvement — and frequency response methods (gain margin, phase margin, loop shaping) provide the rigorous analytical foundation for both understanding and systematically improving PID-controlled system robustness.

**Related Topics**

- Anti-windup strategies: clamping vs. back-calculation implementations
- Ziegler-Nichols and relay-feedback auto-tuning methods
- Root locus analysis as a complementary classical design technique
- Cascade control architectures for multi-loop robotic actuator control
- Internal Model Control (IMC) tuning rules for model-based PID design
- Gain scheduling for PID control across varying operating points
- Transition from classical (SISO, frequency-domain) to modern (state-space, MIMO) control
- Sensor noise filtering trade-offs in derivative term implementation