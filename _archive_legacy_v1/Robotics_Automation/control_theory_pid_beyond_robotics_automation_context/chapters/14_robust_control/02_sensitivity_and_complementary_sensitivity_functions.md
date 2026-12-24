## Sensitivity and Complementary Sensitivity Functions

### Overview

The sensitivity function $S(s)$ and complementary sensitivity function $T(s)$ are the two central transfer functions in classical and robust feedback control analysis. They quantify, respectively, how much a closed-loop system attenuates disturbances/tracking error and how closely the output tracks the reference/follows the plant. Their algebraic relationship, $S + T = 1$, encodes a fundamental design trade-off that governs nearly every feedback control specification — bandwidth, noise rejection, disturbance rejection, and robustness to unmodeled dynamics are all expressible as constraints on the magnitude of $S(j\omega)$ and $T(j\omega)$ across frequency.

### Standard Feedback Loop Definitions

Consider a standard unity-feedback loop: plant $G(s)$, controller $K(s)$, reference $r$, output $y$, disturbance $d$ (added at the plant output), sensor noise $n$, and error $e = r - y$. The **loop transfer function** is $L(s) = G(s)K(s)$.

```mermaid
flowchart LR
    R((r)) --> Sum1((+/-))
    Sum1 -->|e| K[Controller K s]
    K -->|u| Sum2((+))
    Sum2 -->|plant input| G[Plant G s]
    G -->|output before noise| Sum3((+))
    D((d disturbance)) --> Sum2
    N((n noise)) --> Sum3
    Sum3 -->|y| Y((y))
    Y -->|feedback| Sum1
```

From this loop, the **sensitivity function** is defined as:

$$S(s) = \frac{1}{1 + L(s)} = \frac{1}{1 + G(s)K(s)}$$

and the **complementary sensitivity function** as:

$$T(s) = \frac{L(s)}{1 + L(s)} = \frac{G(s)K(s)}{1 + G(s)K(s)}$$

### The Fundamental Algebraic Identity

By direct construction:

$$S(s) + T(s) = \frac{1}{1+L(s)} + \frac{L(s)}{1+L(s)} = \frac{1 + L(s)}{1 + L(s)} = 1$$

This identity holds at **every frequency** $\omega$ and is not an approximation — it is the algebraic backbone of the sensitivity/complementary-sensitivity trade-off: $S(j\omega)$ and $T(j\omega)$ cannot be made simultaneously small at any given frequency, since they must sum exactly to 1.

### Physical Interpretation via Closed-Loop Transfer Functions

Each of the four signals of interest (tracking error $e$, output $y$, control effort $u$) can be written directly in terms of $S$ and $T$:

**Output response to reference and disturbance:**

$$y(s) = T(s) \, r(s) + S(s) \, G(s) \, d(s) - T(s) \, n(s)$$

**Tracking error:**

$$e(s) = r(s) - y(s) = S(s) \, r(s) - S(s) G(s) d(s) + T(s) n(s)$$

This reveals the direct role of each function:

- $S(s)$ is the transfer function from **reference to tracking error** (and from output disturbance to output) — small $|S(j\omega)|$ means good reference tracking and good disturbance rejection at frequency $\omega$.
- $T(s)$ is the transfer function from **reference to output** (and from sensor noise to output) — $T(j\omega) \approx 1$ means the output faithfully tracks the reference at that frequency; small $|T(j\omega)|$ means sensor noise at that frequency is attenuated at the output.

### The Core Design Trade-off

Because $S + T = 1$ exactly, at any frequency where $|S(j\omega)|$ is small (good tracking/disturbance rejection), $|T(j\omega)|$ must be close to 1 (poor noise rejection, but that is precisely where good tracking is desired). Conversely, where $|T(j\omega)|$ is small (good noise/high-frequency rejection), $|S(j\omega)|$ must be close to 1 (poor tracking there).

This maps directly onto standard loop-shaping practice:

| Frequency Region | Desired Behavior | Requirement |
| --- | --- | --- |
| Low frequency (below crossover) | Good tracking, disturbance rejection | $\|S(j\omega)\|$ small $\Rightarrow$ $\|T(j\omega)\| \approx 1$ |
| High frequency (above crossover) | Noise rejection, robustness to unmodeled dynamics | $\|T(j\omega)\|$ small $\Rightarrow$ $\|S(j\omega)\| \approx 1$ |
| Near crossover ($\|L(j\omega_c)\| = 1$) | Transition region | $\|S\| \approx \|T\| \approx 1$ (both near 0.707 at a "balanced" crossover) |

This is why disturbance rejection and reference tracking are fundamentally **low-frequency** objectives (since real disturbances and references are typically low-bandwidth), while noise rejection and robustness to high-frequency unmodeled dynamics are **high-frequency** objectives — the crossover frequency $\omega_c$ (where $|L(j\omega_c)| = 1$) is the design parameter that allocates the frequency axis between these two competing goals.

### Bode Sensitivity Integral (Waterbed Effect)

For an open-loop transfer function $L(s)$ with relative degree $\ge 2$ and no right-half-plane (RHP) poles, Bode's integral theorem states:

$$\int_0^\infty \ln|S(j\omega)| \, d\omega = 0$$

This is the celebrated **waterbed effect**: the area of $\ln|S(j\omega)|$ below zero (where $|S| < 1$, i.e., disturbance attenuation) must be exactly balanced by an equal area above zero (where $|S| > 1$, i.e., disturbance *amplification*) elsewhere in frequency. Pushing $|S(j\omega)|$ down further in one frequency band unavoidably pushes it up (worse than open-loop) in another — attenuating disturbances in one band always makes the system more sensitive somewhere else. If $L(s)$ has unstable (RHP) poles $p_i$, the integral becomes strictly positive, $\int_0^\infty \ln|S(j\omega)|\,d\omega = \pi \sum_i \text{Re}(p_i) > 0$ — meaning open-loop unstable plants suffer an even more severe waterbed penalty, worsening the fundamental sensitivity trade-off.

### Design Specifications via Weighted Norms

Robust control synthesis ($H_\infty$ loop shaping) encodes performance and robustness requirements as frequency-dependent bounds on $S$ and $T$, using **weighting functions** $W_S(s)$ and $W_T(s)$:

$$\|W_S(s) S(s)\|_\infty < 1 \quad \text{(performance)}$$



$$\|W_T(s) T(s)\|_\infty < 1 \quad \text{(robustness to multiplicative uncertainty)}$$

$W_S(s)$ is typically chosen as a low-pass-inverse shape — small at low frequency (demanding small $|S|$, hence tight tracking) and rising toward high frequency (relaxing the constraint where $|S|\to 1$ is unavoidable). $W_T(s)$ is typically high-pass-inverse shaped, matching the expected magnitude profile of multiplicative unmodeled dynamics (see Sources of Model Uncertainty), which is usually small at low frequency and grows at high frequency.

The **mixed-sensitivity $H_\infty$ problem** combines both (often with a third weight $W_{KS}$ penalizing control effort) into a single stacked-norm optimization:

$$\left\| \begin{bmatrix} W_S S \\ W_{KS} K S \\ W_T T \end{bmatrix} \right\|_\infty < 1$$

solved numerically (e.g., via the two-Riccati-equation solution or LMI methods) to synthesize $K(s)$ directly.

### Robustness Interpretation: T and Multiplicative Uncertainty

If the true plant is represented via multiplicative uncertainty $G_p(s) = G(s)(1 + \Delta(s) W_T(s))$ with $\|\Delta\|_\infty \le 1$ (see Sources of Model Uncertainty), the small-gain theorem gives a direct robust stability condition:

$$\|W_T(s) T(s)\|_\infty < 1 \implies \text{closed-loop stability for all } \|\Delta\|_\infty \le 1$$

This is the formal justification for why $T(j\omega)$ must roll off at high frequency: unmodeled dynamics (unstructured, growing with frequency) are only guaranteed not to destabilize the loop if $T$ is small precisely where that uncertainty is large — i.e., beyond the frequency range where the nominal model is trusted.

### Additional Closed-Loop Transfer Functions

Two further transfer functions complete the standard "Gang of Four" used in robust loop analysis:

$$KS(s) = \frac{K(s)}{1 + G(s)K(s)} \quad \text{(control effort due to reference/disturbance)}$$



$$GS(s) = \frac{G(s)}{1 + G(s)K(s)} \quad \text{(output due to input disturbance)}$$

All four ($S$, $T$, $KS$, $GS$) must be simultaneously bounded for a controller to be considered robust and practically implementable — a controller that achieves excellent $S$ and $T$ shaping but produces unbounded or excessive $KS$ (control effort/actuator saturation) is not a viable design, which is why $W_{KS}$ is typically included in mixed-sensitivity synthesis.

### Worked Example: First-Order Loop

Let $G(s) = \frac{1}{s+1}$ and a proportional controller $K(s) = k$. Then $L(s) = \frac{k}{s+1}$, and:

$$S(s) = \frac{1}{1 + \frac{k}{s+1}} = \frac{s+1}{s+1+k}, \qquad T(s) = \frac{k}{s+1+k}$$

At DC ($s=0$): $S(0) = \frac{1}{1+k}$, $T(0) = \frac{k}{1+k}$. As $k \to \infty$, $S(0) \to 0$ (perfect DC tracking/disturbance rejection) and $T(0) \to 1$, consistent with $S+T=1$. The closed-loop pole is at $s = -(1+k)$, so increasing $k$ pushes the pole further into the left half-plane, raising the bandwidth (the frequency at which $|S(j\omega)|$ crosses $\frac{1}{\sqrt 2}$) — but also raising the frequency at which $T$ remains near 1, which, per the robustness argument above, requires trusting the model $G(s)$ out to a correspondingly higher frequency.

### Diagram: S and T Magnitude Trade-off vs. Frequency (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" font-family="sans-serif">
<text x="350" y="24" font-size="16" font-weight="bold" text-anchor="middle">|S(jw)| and |T(jw)| vs Frequency (svg_diagram)</text>
<line x1="70" y1="320" x2="650" y2="320" stroke="#333" stroke-width="1.5" />
<line x1="70" y1="40" x2="70" y2="320" stroke="#333" stroke-width="1.5" />
<text x="360" y="355" font-size="12" text-anchor="middle">Frequency (log scale) →</text>
<text x="30" y="180" font-size="12" text-anchor="middle" transform="rotate(-90 30 180)">Magnitude (dB)</text>
<line x1="70" y1="180" x2="650" y2="180" stroke="#999" stroke-width="1" stroke-dasharray="4,4" />
<text x="655" y="184" font-size="10">0 dB</text>
<path d="M 70 300 Q 200 300 280 200 T 360 100 Q 420 60 650 55" fill="none" stroke="#3b5bdb" stroke-width="2.5" />
<text x="150" y="290" font-size="12" fill="#3b5bdb" font-weight="bold">|S(jw)| (low-freq: small)</text>
<path d="M 70 60 Q 200 65 280 130 T 360 230 Q 420 280 650 300" fill="none" stroke="#e8730c" stroke-width="2.5" />
<text x="480" y="290" font-size="12" fill="#e8730c" font-weight="bold">|T(jw)| (high-freq: small)</text>
<line x1="320" y1="40" x2="320" y2="320" stroke="#2f9e44" stroke-width="1.5" stroke-dasharray="6,3" />
<text x="325" y="55" font-size="11" fill="#2f9e44">crossover wc, |S| approx |T| approx 0.707</text>

<text x="140" y="330" font-size="10" fill="#555">Tracking / disturbance rejection region</text>

<text x="440" y="330" font-size="10" fill="#555">Noise rejection / robustness region</text>

</svg>

### Application to Robotics and Automation

- **Joint-level servo control**: bandwidth allocation between $S$ and $T$ directly determines the trade-off between fast disturbance rejection (e.g., rejecting torque disturbances at a robot joint) and immunity to encoder/resolver noise and unmodeled joint flexibility at high frequency.
- **Force control and compliant manipulation**: $S$-shaping is central to designing force controllers that reject unexpected contact disturbances at low frequency while remaining robust to unmodeled contact dynamics (stiction, contact stiffness variation) at high frequency.
- **Drone/UAV attitude control**: $T(s)$ roll-off directly bounds the frequencies at which unmodeled rotor and structural dynamics can be tolerated without destabilizing the attitude loop — a standard $H_\infty$ mixed-sensitivity design target in multirotor control literature.
- **Vibration-sensitive precision positioning** (e.g., wafer steppers, telescope pointing): the waterbed effect is a direct practical constraint — attenuating disturbance at the dominant structural resonance frequency necessarily amplifies sensitivity at some other frequency, which must be verified not to coincide with another disturbance source.

### Key Points

- $S(s) = 1/(1+L(s))$ and $T(s) = L(s)/(1+L(s))$ satisfy $S + T = 1$ exactly at every frequency — this is an algebraic identity, not an approximation.
- $S$ governs tracking error and disturbance rejection (wanted small at low frequency); $T$ governs noise transmission and robustness to unmodeled dynamics (wanted small at high frequency).
- Bode's sensitivity integral formalizes the "waterbed effect": disturbance attenuation in one frequency band is paid for by amplification elsewhere, worsened for open-loop unstable plants.
- $H_\infty$ mixed-sensitivity design directly synthesizes controllers by bounding weighted norms $\|W_S S\|_\infty$ and $\|W_T T\|_\infty$, with $W_T$'s shape justified by the multiplicative-uncertainty small-gain robust stability condition.
- Practical design must also bound $KS$ and $GS$ (the remaining two of the "Gang of Four") to avoid excessive control effort.

**Related Topics**

- Small-Gain Theorem
- $H_\infty$ Control and Loop Shaping
- Gang of Four Transfer Functions ($S$, $T$, $KS$, $GS$)
- Bode's Sensitivity Integral and the Waterbed Effect
- Sources of Model Uncertainty
- Structured Singular Value ($\mu$) Analysis
- Bandwidth and Crossover Frequency Selection