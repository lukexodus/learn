## Continuous-Time vs Discrete-Time Systems


### Definitions

A **continuous-time system** processes signals defined at every instant $t \in \mathbb{R}$, governed by differential equations:

$$\dot{x}(t) = f(x(t), u(t))$$

A **discrete-time system** processes signals defined only at discrete sampling instants $k \in \mathbb{Z}$ (typically evenly spaced by a sampling period $T_s$), governed by difference equations:

$$x[k+1] = f(x[k], u[k])$$

This refines the time-domain axis of the general dynamical-systems and signal-classification framework already established: continuous-time and discrete-time are two possible values along the "time domain" criterion, orthogonal to linearity and time-invariance.

### Why Discrete-Time Matters in Practice

**Key Points**

Nearly all modern control systems are implemented on digital hardware — microcontrollers, DSPs, or embedded computers — which cannot process a truly continuous signal. Every real digital controller operates as a discrete-time system internally, even when controlling a physical (continuous-time) plant. This makes the continuous/discrete distinction not merely theoretical but a direct description of the **sampled-data control** architecture used in essentially all robotics and automation hardware.

```mermaid
flowchart LR
    R[Continuous Reference r(t)] --> ADC[Sample & Hold / ADC]
    ADC --> DC[Discrete Controller C(z)]
    DC --> DAC[Zero-Order Hold / DAC]
    DAC --> P[Continuous Plant G(s)]
    P --> Y[Continuous Output y(t)]
    Y --> ADC
```

### Sampling

**Key Points**

Sampling converts a continuous-time signal $x(t)$ into a discrete-time sequence $x[k] = x(kT_s)$, where $T_s$ is the **sampling period** and $f_s = 1/T_s$ is the **sampling frequency**.

**Shannon-Nyquist Sampling Theorem**: A continuous-time signal band-limited to a maximum frequency $f_{max}$ can be perfectly reconstructed from its samples if and only if:

$$f_s > 2 f_{max}$$

The frequency $2f_{max}$ is the **Nyquist rate**. Sampling below this rate causes **aliasing**, where high-frequency content in the original signal is misrepresented as a lower, false frequency in the sampled data — a phenomenon that corrupts sensor readings and can destabilize a digital control loop if not addressed with an **anti-aliasing filter** (an analog low-pass filter applied before sampling).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" font-family="sans-serif">
<text x="360" y="20" font-size="14" font-weight="bold" text-anchor="middle">Sampling a Continuous Signal (svg_diagram)</text>
<line x1="40" y1="150" x2="680" y2="150" stroke="black" />
<text x="690" y="154" font-size="10">t</text>
<path d="M 40 150 C 100 80, 160 80, 220 150 S 340 220, 400 150 S 520 80, 580 150 S 660 220, 680 150" stroke="#888" fill="none" stroke-width="1.5" stroke-dasharray="3,2" />
<text x="60" y="90" font-size="10" fill="#888">x(t) continuous</text>
<g fill="black">
<circle cx="60" cy="145" r="4" />
<line x1="60" y1="145" x2="60" y2="150" stroke="black" stroke-width="2" />
<circle cx="110" cy="95" r="4" />
<line x1="110" y1="95" x2="110" y2="150" stroke="black" stroke-width="2" />
<circle cx="160" cy="90" r="4" />
<line x1="160" y1="90" x2="160" y2="150" stroke="black" stroke-width="2" />
<circle cx="210" cy="130" r="4" />
<line x1="210" y1="130" x2="210" y2="150" stroke="black" stroke-width="2" />
<circle cx="260" cy="180" r="4" />
<line x1="260" y1="180" x2="260" y2="150" stroke="black" stroke-width="2" />
<circle cx="310" cy="210" r="4" />
<line x1="310" y1="210" x2="310" y2="150" stroke="black" stroke-width="2" />
<circle cx="360" cy="195" r="4" />
<line x1="360" y1="195" x2="360" y2="150" stroke="black" stroke-width="2" />
<circle cx="410" cy="140" r="4" />
<line x1="410" y1="140" x2="410" y2="150" stroke="black" stroke-width="2" />
</g>
<text x="240" y="235" font-size="10" text-anchor="middle">x[k] = x(kTs) — sampled impulses at each Ts</text>
</svg>

### The Discretization Problem

**Key Points**

Because physical plants are inherently continuous-time (a motor, an arm, a drone all obey continuous differential equations), while the controller executes in discrete-time, a **discretization** step is required to convert either the plant model or the controller design between domains.

**Common discretization methods**, given a continuous transfer function $G(s)$ or state-space model $(A, B)$:

- **Zero-Order Hold (ZOH)**: Assumes the input is held constant between samples (matches how a digital-to-analog converter actually behaves). For state-space: $A_d = e^{AT_s}$, $B_d = \left(\int_0^{T_s} e^{A\tau}d\tau\right)B$. This is the most physically accurate method for sampled-data systems and is the standard default in tools like MATLAB's `c2d`.
- **Forward Euler (Forward difference)**: Approximates $\dot{x} \approx \frac{x[k+1]-x[k]}{T_s}$, giving $A_d = I + A T_s$. Simple but can introduce instability or inaccuracy for larger $T_s$ relative to system dynamics.
- **Backward Euler (Backward difference)**: Approximates using $x[k]$ evaluated one step later; generally more numerically stable than forward Euler but distorts frequency response.
- **Tustin's method (Bilinear transform)**: $s \approx \frac{2}{T_s}\frac{z-1}{z+1}$. Preserves stability regions between the s-plane and z-plane exactly (maps the entire left-half s-plane to the interior of the unit circle) and is widely used for discretizing continuous controllers such as PID.

### The Z-Transform

The **Z-transform** is the discrete-time analogue of the Laplace transform, converting a discrete-time signal $x[k]$ into a complex-frequency-domain function $X(z)$:

$$X(z) = \sum_{k=0}^{\infty} x[k]\,z^{-k}$$

Just as $G(s)$ characterizes a continuous LTI system, a discrete transfer function $G(z) = \dfrac{Y(z)}{U(z)}$ characterizes a discrete LTI system. The mapping between the s-plane and z-plane is $z = e^{sT_s}$, which is the theoretical basis for the discretization methods above.

### Stability: s-plane vs z-plane

| Domain | Stability region | Characteristic equation location |
| --- | --- | --- |
| Continuous-time (s-plane) | Poles in the **left-half plane** ($\text{Re}(s) < 0$) | Roots of $1 + G(s)H(s) = 0$ |
| Discrete-time (z-plane) | Poles **inside the unit circle** ($\|z\| < 1$) | Roots of $1 + G(z)H(z) = 0$ |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" font-family="sans-serif">
<text x="360" y="20" font-size="14" font-weight="bold" text-anchor="middle">Stability Regions: s-plane vs z-plane (svg_diagram)</text>


<text x="170" y="45" font-size="12" font-weight="bold" text-anchor="middle">s-plane</text>

<line x1="60" y1="140" x2="280" y2="140" stroke="black" />

<line x1="170" y1="60" x2="170" y2="220" stroke="black" />

<rect x="60" y="60" width="110" height="160" fill="#ddd" opacity="0.5" />

<text x="115" y="135" font-size="9" text-anchor="middle">stable</text>

<text x="285" y="145" font-size="10">Re</text>

<text x="175" y="65" font-size="10">Im</text>



<text x="540" y="45" font-size="12" font-weight="bold" text-anchor="middle">z-plane</text>

<line x1="420" y1="140" x2="660" y2="140" stroke="black" />

<line x1="540" y1="60" x2="540" y2="220" stroke="black" />

<circle cx="540" cy="140" r="70" fill="#ddd" opacity="0.5" stroke="black" />

<text x="540" y="145" font-size="9" text-anchor="middle">stable</text>

<text x="665" y="145" font-size="10">Re</text>

<text x="545" y="65" font-size="10">Im</text>

</svg>

### Discretizing a PID Controller: Worked Example

**Example**

The continuous PID law is:

$$u(t) = K_p e(t) + K_i \int_0^t e(\tau)\,d\tau + K_d \frac{de(t)}{dt}$$

Using **backward difference** approximations (a common embedded-systems choice for its simplicity and inherent stability properties) with sampling period $T_s$:

- Integral term: $\int e\,d\tau \approx \sum_{i=0}^{k} e[i]\,T_s$ (rectangular/Riemann sum), giving the incremental update $I[k] = I[k-1] + e[k]\,T_s$
- Derivative term: $\dfrac{de}{dt} \approx \dfrac{e[k] - e[k-1]}{T_s}$

The resulting discrete-time (velocity form) PID update is:

$$u[k] = K_p e[k] + K_i T_s \sum_{i=0}^{k} e[i] + K_d \frac{e[k]-e[k-1]}{T_s}$$

This is the exact form implemented as a loop in embedded C/C++ or microcontroller firmware, executed once per sampling period $T_s$ — the discrete-time realization of the continuous PID law.

### Key Trade-offs and Considerations

| Aspect | Continuous-Time | Discrete-Time |
| --- | --- | --- |
| Physical realizability | Idealized model of physical plants | Actual implementation on digital hardware |
| Governing equations | Differential equations | Difference equations |
| Transform domain | Laplace ($s$) | Z-transform ($z$) |
| Analysis tools | Bode, root locus, Routh-Hurwitz | Discrete Bode, discrete root locus, Jury stability test |
| Key design parameter | — | Sampling period $T_s$ (choice trades computational load against fidelity/stability margin) |
| Failure mode unique to domain | — | Aliasing, quantization error, sample-and-hold delay effects |

**Key Points on selecting $T_s$**: A common engineering rule of thumb is to sample at least 10–30 times faster than the closed-loop system's dominant bandwidth or natural frequency [Inference — the specific multiplier is a design heuristic rather than a fixed law, and required margin depends on plant dynamics, noise, and actuator characteristics]. Sampling too slowly degrades performance and can destabilize an otherwise well-tuned continuous design when discretized; sampling too fast increases computational burden and can amplify sensor noise sensitivity in the derivative term.

### Relevance to PID and Beyond

Every PID controller running on real hardware is, by necessity, a discrete-time implementation of the continuous PID law — this topic supplies the theoretical bridge (sampling, discretization methods, Z-transform, stability mapping) required to understand how the continuous-time PID equations introduced conceptually are actually converted into deployable firmware. Later topics on discrete PID tuning, digital filter design for the derivative term, and sampling-rate selection all build directly on the ZOH/Tustin discretization and Nyquist sampling concepts established here.

**Related Topics**

- Z-transform and discrete transfer functions
- Zero-order hold and discretization methods (Tustin, Euler)
- Nyquist sampling theorem and aliasing
- Discrete-time PID implementation (position vs. velocity form)
- Jury stability test (discrete analogue of Routh-Hurwitz)
- Sampling rate selection and anti-aliasing filtering