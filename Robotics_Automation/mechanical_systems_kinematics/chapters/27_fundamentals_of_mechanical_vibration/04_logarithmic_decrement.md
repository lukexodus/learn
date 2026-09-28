## Logarithmic Decrement

### Overview

The logarithmic decrement is a dimensionless quantity used to characterize the rate at which the amplitude of a freely vibrating, underdamped mechanical system decays over successive cycles of oscillation. It provides a direct, experimentally measurable link between the observed time-domain decay of vibration amplitude and the underlying damping ratio of the system, making it one of the most widely used tools for extracting damping properties from free-vibration test data.

### Key Points

- The logarithmic decrement $\delta$ is defined as the natural logarithm of the ratio of two successive peak amplitudes in a decaying oscillation.
- It applies only to **underdamped** systems ($\zeta < 1$), since only these exhibit the oscillatory peaks required for the measurement.
- The logarithmic decrement relates directly and uniquely to the damping ratio $\zeta$, independent of the specific values of mass, stiffness, or damping coefficient.
- It is a standard experimental method for determining damping ratio from a measured free-decay response, without requiring direct knowledge of $m$, $k$, or $c$.

### Background: The Underdamped Free-Vibration Response

For a viscously damped single degree of freedom (SDOF) system with mass $m$, stiffness $k$, and damping coefficient $c$, the underdamped free-vibration response (for $\zeta < 1$) takes the form:

$$x(t) = Xe^{-\zeta\omega_n t}\cos(\omega_d t - \phi)$$

where:

- $\omega_n = \sqrt{k/m}$ is the undamped natural frequency,
- $\zeta = c/(2\sqrt{km})$ is the damping ratio,
- $\omega_d = \omega_n\sqrt{1-\zeta^2}$ is the damped natural frequency,
- $X$ and $\phi$ are constants determined by initial conditions.

This response oscillates at frequency $\omega_d$ while its amplitude envelope decays exponentially according to $Xe^{-\zeta\omega_n t}$. The logarithmic decrement quantifies precisely how fast this exponential envelope decays, expressed on a per-cycle basis.

### Diagram: Decaying Oscillation with Successive Peaks (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 600 320">
<text x="300" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="black">Amplitude Decay in Underdamped Free Vibration (svg_diagram)</text>

<line x1="60" y1="260" x2="560" y2="260" stroke="black" stroke-width="1.5" />
<line x1="60" y1="40" x2="60" y2="260" stroke="black" stroke-width="1.5" />
<text x="560" y="278" font-size="12" text-anchor="end">t</text>
<text x="45" y="45" font-size="12" text-anchor="end">x</text>


<path d="M 60 160 C 80 90, 100 90, 120 150 C 140 190, 155 210, 170 190 C 185 175, 195 170, 210 178 C 230 190, 245 200, 260 195 C 275 192, 285 190, 300 193 C 320 196, 340 198, 360 197 C 400 196.5, 450 196, 500 196 L 560 196" fill="none" stroke="`#1a5fb4`" stroke-width="2.5" />



<path d="M 60 100 C 150 130, 250 165, 350 182 C 450 192, 500 195, 560 196" fill="none" stroke="red" stroke-width="1.5" stroke-dasharray="5,4" />



<path d="M 60 220 C 150 205, 250 205, 350 200 C 450 198, 500 197, 560 196" fill="none" stroke="red" stroke-width="1.5" stroke-dasharray="5,4" />


<circle cx="83" cy="93" r="4" fill="green" />
<text x="83" y="80" font-size="12" text-anchor="middle" fill="green">x1</text>
<circle cx="176" cy="152" r="4" fill="green" />
<text x="176" y="140" font-size="12" text-anchor="middle" fill="green">x2</text>
<circle cx="266" cy="177" r="4" fill="green" />
<text x="266" y="165" font-size="12" text-anchor="middle" fill="green">x3</text>

<line x1="83" y1="270" x2="176" y2="270" stroke="purple" stroke-width="1.5" />
<text x="130" y="288" font-size="12" fill="purple" text-anchor="middle">T_d</text>

<text x="300" y="305" text-anchor="middle" font-size="11" fill="#555">Peaks x1, x2, x3 occur one damped period T_d apart; ratio x1/x2 = x2/x3 = e^delta</text>

</svg>

### Definition

The logarithmic decrement is defined as the natural logarithm of the ratio of any two successive amplitude peaks, separated by one full damped period $T_d = 2\pi/\omega_d$:

$$\delta = \ln\left(\dfrac{x_1}{x_2}\right)$$

where $x_1$ is the amplitude at a given peak and $x_2$ is the amplitude at the next successive peak, one period later.

### Derivation

Since successive peaks occur at times $t_1$ and $t_1 + T_d$, and the amplitude envelope decays as $e^{-\zeta\omega_n t}$, the ratio of successive peak amplitudes is:

$$\dfrac{x_1}{x_2} = \dfrac{Xe^{-\zeta\omega_n t_1}}{Xe^{-\zeta\omega_n(t_1 + T_d)}} = e^{\zeta\omega_n T_d}$$

Taking the natural logarithm:

$$\delta = \ln\left(\dfrac{x_1}{x_2}\right) = \zeta\omega_n T_d$$

Substituting $T_d = 2\pi/\omega_d = 2\pi/(\omega_n\sqrt{1-\zeta^2})$:

$$\delta = \zeta\omega_n \cdot \dfrac{2\pi}{\omega_n\sqrt{1-\zeta^2}} = \dfrac{2\pi\zeta}{\sqrt{1-\zeta^2}}$$

This result is significant because $\delta$ depends **only on the damping ratio $\zeta$** — it is entirely independent of the natural frequency, the specific initial conditions, and which pair of successive peaks is chosen (since the decay is a pure exponential envelope, the ratio between any two consecutive peaks is identical throughout the motion).

### Relating Logarithmic Decrement Back to Damping Ratio

Squaring and rearranging the expression for $\delta$ allows solving explicitly for $\zeta$ in terms of a measured $\delta$:

$$\delta^2 = \dfrac{4\pi^2\zeta^2}{1-\zeta^2}$$



$$\delta^2(1-\zeta^2) = 4\pi^2\zeta^2$$



$$\delta^2 = \zeta^2(4\pi^2 + \delta^2)$$



$$\zeta = \dfrac{\delta}{\sqrt{4\pi^2 + \delta^2}}$$

This is the exact relationship used to compute damping ratio directly from an experimentally measured logarithmic decrement.

### Approximation for Lightly Damped Systems

For systems with small damping ($\zeta \ll 1$, typically $\zeta < 0.1$ to $0.2$ in practical use), $\sqrt{1-\zeta^2} \approx 1$, and the exact relationships simplify to:

$$\delta \approx 2\pi\zeta$$



$$\zeta \approx \dfrac{\delta}{2\pi}$$

**[Inference]** The acceptable error introduced by this approximation depends on the actual damping ratio; at $\zeta = 0.1$, the approximation error is small (a few percent), but it grows increasingly significant as $\zeta$ approaches 1, where the exact formula should be used instead.

### Measurement Over Multiple Cycles

When successive peaks are difficult to distinguish precisely (e.g., due to measurement noise, closely spaced peaks, or very light damping producing a slow decay), it is more accurate to measure the amplitude ratio over $n$ complete cycles rather than a single cycle, then average the decrement:

$$\delta = \dfrac{1}{n}\ln\left(\dfrac{x_1}{x_{n+1}}\right)$$

where $x_1$ is the first measured peak and $x_{n+1}$ is the peak $n$ cycles later. This approach reduces the relative influence of measurement error in identifying any single peak, since the total decay is averaged over a longer, more clearly measurable time span.

### Worked Example 1: Direct Calculation from Two Peaks

A free-decay test on a mechanical system records two successive vibration amplitude peaks: $x_1 = 8.0\ \text{mm}$ and $x_2 = 5.6\ \text{mm}$.

$$\delta = \ln\left(\dfrac{8.0}{5.6}\right) = \ln(1.4286) = 0.3567$$

Using the exact relationship:

$$\zeta = \dfrac{0.3567}{\sqrt{4\pi^2 + 0.3567^2}} = \dfrac{0.3567}{\sqrt{39.478 + 0.1272}} = \dfrac{0.3567}{\sqrt{39.605}} = \dfrac{0.3567}{6.293} = 0.0567$$

Using the light-damping approximation for comparison:

$$\zeta \approx \dfrac{0.3567}{2\pi} = \dfrac{0.3567}{6.2832} = 0.0568$$

The close agreement between the exact and approximate results (0.0567 vs. 0.0568) confirms that the approximation is highly accurate at this level of damping.

### Worked Example 2: Multi-Cycle Measurement

A free-decay test measures the first peak amplitude as $x_1 = 10.0\ \text{mm}$, and after $n = 5$ complete cycles, the amplitude has decreased to $x_6 = 3.2\ \text{mm}$.

$$\delta = \dfrac{1}{5}\ln\left(\dfrac{10.0}{3.2}\right) = \dfrac{1}{5}\ln(3.125) = \dfrac{1}{5}(1.1394) = 0.2279$$



$$\zeta = \dfrac{0.2279}{\sqrt{4\pi^2 + 0.2279^2}} = \dfrac{0.2279}{\sqrt{39.478 + 0.0519}} = \dfrac{0.2279}{6.286} = 0.03625$$

This system has a relatively light damping ratio of approximately $3.6\%$ of critical damping.

### Relationship to Percentage Amplitude Reduction Per Cycle

The logarithmic decrement can also be interpreted in terms of the **fractional reduction in amplitude per cycle**:

$$\dfrac{x_2}{x_1} = e^{-\delta}$$

For example, a logarithmic decrement of $\delta = 0.1$ corresponds to:

$$\dfrac{x_2}{x_1} = e^{-0.1} = 0.905$$

meaning each successive peak retains approximately 90.5% of the amplitude of the previous peak, a $9.5\%$ reduction per cycle.

### Diagram: Experimental Determination Workflow

```mermaid
flowchart TD
    A[Excite system and record free-decay time response] --> B[Identify successive amplitude peaks x1, x2, ..., xn+1]
    B --> C{Peaks clearly distinguishable individually?}
    C -- Yes --> D[Compute delta using single-cycle formula: delta = ln(x1/x2)]
    C -- No, use multiple cycles --> E[Compute delta using multi-cycle formula: delta = (1/n) * ln(x1/x_n+1)]
    D --> F[Solve for damping ratio using exact formula: zeta = delta / sqrt(4*pi^2 + delta^2)]
    E --> F
    F --> G{Is zeta much less than 1?}
    G -- Yes --> H[Optionally cross-check with approximation: zeta ≈ delta / 2*pi]
    G -- No --> I[Use exact formula only; approximation not reliable]
```

### Relationship to Damped Natural Frequency Measurement

In practice, the logarithmic decrement is typically extracted alongside the **damped natural frequency** $\omega_d$ or $T_d$ from the same free-decay time trace, since both quantities come directly from the same recorded oscillation. Once $\delta$ and $\omega_d$ (or $T_d$) are known, the full set of system dynamic parameters can be reconstructed:

$$\omega_n = \dfrac{\omega_d}{\sqrt{1-\zeta^2}}$$



$$c = 2m\zeta\omega_n \quad \text{(if mass } m \text{ is independently known)}$$

This makes the logarithmic decrement method a practical, non-destructive way to characterize the effective damping of a real physical system (a structural component, a machine mount, a vehicle suspension element) purely from observed free-vibration behavior, without needing to disassemble the system or independently measure its internal damping mechanism.

### Limitations and Practical Considerations

- The method assumes **linear viscous damping**; systems with Coulomb (dry friction) damping or other nonlinear damping mechanisms produce amplitude decay that is not a pure exponential envelope, and application of the standard logarithmic decrement formula in such cases would yield a misleading or non-constant apparent $\zeta$ across different peak pairs.
- Measurement accuracy depends on precise identification of peak times and amplitudes; noise, sensor resolution, and sampling rate all affect the reliability of $\delta$, which is part of why multi-cycle averaging is preferred when damping is light and decay is slow.
- **[Unverified]** The applicability of the standard formula to systems with significant nonlinearity, amplitude-dependent stiffness, or non-viscous damping mechanisms is limited, and specialized decrement-based or curve-fitting techniques adapted to the specific damping model are generally required in those cases.

### Conclusion

The logarithmic decrement is a compact, dimensionless measure of the exponential decay rate of amplitude in an underdamped free-vibrating system, directly and uniquely related to the damping ratio $\zeta$ through $\delta = 2\pi\zeta/\sqrt{1-\zeta^2}$. Its practical value lies in enabling damping ratio to be determined experimentally from a simple free-decay test — requiring only the measurement of successive peak amplitudes — without needing independent knowledge of the system's mass, stiffness, or damping coefficient. As such, it remains one of the most fundamental and widely applied tools in experimental vibration analysis and mechanical system characterization.

**Related Topics**

- Damped free vibration and the underdamped, critically damped, and overdamped regimes
- Half-power bandwidth method for damping ratio estimation from forced-response data
- Coulomb (dry friction) damping and its distinct amplitude decay pattern
- Experimental modal analysis and free-decay testing techniques
- Structural (hysteretic) damping models and equivalent viscous damping