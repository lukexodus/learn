## Digital Control and Discretization


### Definition and Scope

Digital control implements feedback controllers on digital computing hardware — microcontrollers, DSPs, embedded processors — which sample continuous physical signals, compute control outputs at discrete time instants, and hold those outputs constant (typically) between samples. Discretization is the mathematical process of converting a continuous-time system or controller model into an equivalent discrete-time representation suitable for this sampled implementation. Because virtually all modern robotic controllers are digitally implemented, discretization is not an optional refinement but a foundational requirement connecting continuous-time control theory to deployable systems.

**Key Points**

- Digital control introduces effects with no continuous-time analog: sampling, quantization, and computational delay, each of which can degrade or destabilize an otherwise well-designed continuous controller if inadequately accounted for
- Discretization methods vary in how faithfully they preserve the continuous system's frequency response and stability properties, with exact (ZOH-based) discretization generally preferred for known LTI plants over approximate methods
- Sample rate selection directly trades off computational load against control performance and stability margin, governed by (but generally well beyond) the Nyquist-Shannon sampling theorem's minimum bound

---

### 1. The Sampled-Data Control Loop

A digital control system samples continuous plant output $y(t)$ at discrete instants $t = kT_s$ (via an analog-to-digital converter, ADC), computes a control action in discrete time, and outputs it through a digital-to-analog converter (DAC) that typically holds the value constant until the next sample — a Zero-Order Hold (ZOH). This sample-compute-hold cycle is structurally distinct from continuous-time control and introduces effects that must be explicitly modeled rather than assumed negligible.

---

### 2. Discretization Methods

#### 2.1 Zero-Order Hold (ZOH) / Exact Discretization

Given a continuous state-space model $\dot{x} = Ax + Bu$ and the standard ZOH assumption that $u(t)$ is held constant over each sample interval, the exact discrete-time equivalent is:

$$A_d = e^{AT_s}, \qquad B_d = \left(\int_0^{T_s} e^{A\tau}\,d\tau\right)B = A^{-1}(A_d - I)B \; \text{(if } A \text{ invertible)}$$

This is the exact discretization consistent with how a digital controller with a standard DAC actually drives a continuous plant, and is the preferred method whenever a state-space model and numerical linear algebra (matrix exponential computation) are available.

#### 2.2 Approximate (Finite-Difference) Discretization Methods

Used more commonly to discretize a continuous *controller* transfer function (e.g., converting a continuous PID design to a discrete difference equation) rather than a plant model, via substitution rules approximating the Laplace variable $s$ in terms of the Z-transform variable $z$:

- **Forward Euler (Forward Difference):** $s \approx \dfrac{z - 1}{T_s}$. Simplest to implement (each output depends only on past values), but can map stable continuous poles to unstable discrete poles for insufficiently small $T_s$, making it the least robust of the standard approximations.
- **Backward Euler (Backward Difference):** $s \approx \dfrac{z-1}{zT_s}$. Always maps a stable continuous system to a stable discrete system (unconditionally stable mapping) regardless of $T_s$, at the cost of somewhat more frequency-response distortion than the Tustin method below.
- **Tustin's Method (Bilinear Transform):** $s \approx \dfrac{2}{T_s}\cdot\dfrac{z-1}{z+1}$. Preserves stability (maps the entire stable continuous left-half-plane exactly onto the stable discrete unit disk) and generally provides the best frequency-response fidelity of the simple approximation methods, at the cost of a nonlinear "frequency warping" distortion that becomes significant as frequency approaches the Nyquist frequency ($\omega_s/2$). Pre-warping (adjusting the design frequency before applying Tustin's substitution) is a standard technique to compensate for this distortion at a specific frequency of particular importance (e.g., the desired crossover frequency).

#### 2.3 Discretizing PID Controllers

The discrete-time PID implementation most commonly used in embedded robotic controllers is the incremental (velocity) form, computing the *change* in control output rather than its absolute value at each sample:

$$\Delta u_k = K_p(e_k - e_{k-1}) + K_i T_s e_k + \frac{K_d}{T_s}(e_k - 2e_{k-1} + e_{k-2})$$



$$u_k = u_{k-1} + \Delta u_k$$

The incremental form has practical advantages for embedded implementation: it inherently avoids integral windup issues tied to absolute output magnitude in certain formulations, and a controller mode switch (e.g., manual-to-automatic transfer) does not produce an output discontinuity since only the *increment* is computed fresh at switchover.

**Example**

A joint velocity PID controller running at a 1 kHz sample rate ($T_s = 1$ ms) is implemented in incremental form on an embedded motor controller. Each control cycle computes only $\Delta u_k$ from the three most recent error samples and adds it to the previous output — requiring no stored integral accumulator variable (the integral action is implicit in the running sum of increments), which simplifies both the anti-windup implementation and safe handling of controller enable/disable transitions compared to a directly-implemented absolute-form discrete PID.

---

### 3. Sample Rate Selection

#### 3.1 Nyquist-Shannon Sampling Theorem

Establishes the strict theoretical minimum: to avoid aliasing (higher frequencies being misrepresented as lower frequencies in the sampled signal), the sample rate must exceed twice the highest frequency component present in the sampled signal. This is a necessary but far from sufficient condition for good digital control performance — control-loop sample rate selection is governed by substantially more conservative practical guidelines.

#### 3.2 Practical Sample Rate Guidelines

- **10-30× Closed-Loop Bandwidth Rule:** A common robotics/controls engineering guideline samples at 10 to 30 times the desired closed-loop bandwidth, ensuring the discrete approximation adequately tracks continuous dynamics and preserving adequate phase margin, since sampling itself introduces additional phase lag (discussed below) that erodes the margins computed from a purely continuous-time analysis.
- **Anti-Aliasing Filtering:** Any signal content above the Nyquist frequency ($f_s/2$) present in the *continuous* sensor signal before sampling must be attenuated by an analog anti-aliasing low-pass filter prior to the ADC — sampling alone provides no protection against aliasing of pre-existing high-frequency content, since aliasing is a phenomenon of the sampling operation itself, not something correctable after the fact in the digital domain.

#### 3.3 Sample-and-Hold Phase Lag

Even under otherwise ideal sampling, the ZOH's hold operation itself introduces an effective time delay of approximately $T_s/2$ (half the sample period) into the loop, which translates to phase lag increasing with frequency: $\phi_{ZOH}(\omega) \approx -\omega T_s / 2$ (radians), a purely sampling-induced effect with no counterpart in continuous-time control that must be accounted for when assessing digital-loop stability margins, particularly as the sample rate approaches the lower end of the practical guideline range above.

---

### 4. Effects Unique to Digital Implementation

#### 4.1 Quantization

Both the ADC (converting continuous sensor signals to discrete digital values) and the DAC (converting discrete controller output to a continuous actuator command) introduce quantization — representing a continuous-valued signal with a finite number of discrete levels, determined by the converter's bit resolution. Quantization introduces an effective noise-like error (quantization noise), and in control loops with very fine required precision or very high loop gain, insufficient ADC/DAC resolution can produce persistent limit-cycle oscillation around the setpoint even when the underlying continuous control law would settle to zero error.

#### 4.2 Computational Delay

The time required to execute the control algorithm itself — read sensor value, compute control law, write actuator command — introduces an additional delay beyond the sample-and-hold effect, particularly significant for computationally expensive control laws (e.g., real-time MPC optimization) relative to the sample period. This delay is often modeled as an additional effective time delay in the loop, further eroding phase margin beyond the ZOH effect alone, and can in severe cases (computation time approaching or exceeding the sample period) require explicit delay-compensation techniques or a reduced control complexity/rate.

#### 4.3 Word Length and Numerical Precision

Fixed-point (rather than floating-point) implementations, common on resource-constrained embedded controllers, introduce additional numerical considerations: limited dynamic range, potential for arithmetic overflow, and accumulated rounding error in recursive computations (e.g., the running integral term in an absolute-form PID) that floating-point implementations on more capable processors avoid or substantially mitigate.

**Key Points**

- Sampling, quantization, and computational delay are digital-implementation-specific effects with no continuous-time counterpart, and must be explicitly analyzed rather than assumed negligible, particularly as sample rate decreases or control-law complexity increases
- The 10-30× closed-loop bandwidth sample-rate guideline exists specifically to keep these digital-specific effects' impact on stability margin acceptably small
- Incremental (velocity-form) PID discretization is standard in embedded robotic control specifically because of its favorable practical properties around windup and mode-switching, independent of the underlying discretization method's frequency-response accuracy

---

### 5. Discretization Pipeline Diagram

```mermaid
flowchart TD
    A[Continuous Plant / Controller Model] --> B{Discretization Purpose}
    B -->|Discretize Plant Model| C[ZOH Exact Discretization: Ad=e^ATs, Bd]
    B -->|Discretize Controller| D{Approximation Method}
    D -->|Simple, Conditionally Stable| E[Forward Euler]
    D -->|Unconditionally Stable| F[Backward Euler]
    D -->|Best Frequency Fidelity| G[Tustin / Bilinear Transform]
    C --> H[Discrete State-Space Model]
    E --> I[Discrete Controller Difference Equation]
    F --> I
    G --> I
    H --> J[Digital Control Loop]
    I --> J
    J --> K[Sample-and-Hold Delay + Quantization + Computation Delay]
    K --> L[Actual Closed-Loop Performance]
```

---

### 6. Sample-and-Hold Effect on Continuous Signal (SVG)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 300">
<title>Continuous Signal, Sampling, and Zero-Order Hold Reconstruction (svg_diagram)</title>
<rect x="10" y="10" width="680" height="280" fill="#ffffff" stroke="#333333" stroke-width="1" />
<text x="350" y="35" font-size="16" text-anchor="middle" font-family="sans-serif" font-weight="bold">Sampling and Zero-Order Hold (svg_diagram)</text>
<line x1="60" y1="220" x2="640" y2="220" stroke="#333333" stroke-width="1" />
<text x="640" y="240" font-size="11" font-family="sans-serif">time</text>
<path d="M60,180 Q150,100 240,140 Q330,180 420,110 Q500,60 580,130 Q610,155 640,140" fill="none" stroke="#1f6f9f" stroke-width="1.5" stroke-dasharray="3,2" />
<text x="90" y="90" font-size="11" font-family="sans-serif" fill="#1f6f9f">continuous signal u(t)</text>
<circle cx="100" cy="150" r="3" fill="#d9534f" />
<circle cx="160" cy="115" r="3" fill="#d9534f" />
<circle cx="220" cy="145" r="3" fill="#d9534f" />
<circle cx="280" cy="165" r="3" fill="#d9534f" />
<circle cx="340" cy="135" r="3" fill="#d9534f" />
<circle cx="400" cy="105" r="3" fill="#d9534f" />
<circle cx="460" cy="80" r="3" fill="#d9534f" />
<circle cx="520" cy="100" r="3" fill="#d9534f" />
<circle cx="580" cy="130" r="3" fill="#d9534f" />
<path d="M100,150 L160,150 L160,115 L220,115 L220,145 L280,145 L280,165 L340,165 L340,135 L400,135 L400,105 L460,105 L460,80 L520,80 L520,100 L580,100" fill="none" stroke="#d9534f" stroke-width="2" />
<text x="480" y="250" font-size="11" font-family="sans-serif" fill="#d9534f">ZOH-reconstructed signal (staircase)</text>
</svg>

---

### 7. Comparative Summary: Discretization Methods

| Method | Stability Preservation | Frequency Response Fidelity | Typical Use |
| --- | --- | --- | --- |
| ZOH (exact) | Exact (matches true sampled system) | Exact (by construction) | Discretizing known plant state-space models |
| Forward Euler | Not guaranteed; can destabilize stable systems | Poor at higher frequencies | Rarely preferred; simplest fixed-point implementation |
| Backward Euler | Always stable (unconditional) | Moderate; more distortion than Tustin | Simple, robust controller discretization |
| Tustin (bilinear) | Always stable (unconditional) | Best of the approximate methods (with pre-warping) | Standard for discretizing continuous-domain controller designs |

**Conclusion**

Digital control connects continuous-time control theory to the sampled, quantized, computationally-delayed reality of embedded implementation through discretization — exact ZOH-based discretization for state-space plant models, and approximate substitution methods (Tustin's method being the standard choice for its stability preservation and frequency-response fidelity) for converting continuous controller designs to discrete difference equations. Because sampling, hold, quantization, and computation each introduce phase lag or noise-like effects with no continuous-time counterpart, sample rate selection — guided by, but well beyond, the Nyquist-Shannon minimum — and awareness of these digital-specific degradations are essential to ensuring a digitally-implemented controller retains the stability margins and performance predicted by continuous-time analysis.

**Related Topics**

- Z-transform analysis and discrete-time transfer function pole/zero mapping
- Anti-aliasing filter design for sensor signal conditioning
- Incremental vs. positional (absolute) discrete PID implementation trade-offs
- Fixed-point vs. floating-point embedded control implementation considerations
- Delay compensation techniques (Smith predictor) for significant computational latency
- Multi-rate control architectures for systems with heterogeneous sensor sample rates
- Discrete-time state observers and Kalman filter implementation
- Real-time operating system (RTOS) scheduling for deterministic control loop timing