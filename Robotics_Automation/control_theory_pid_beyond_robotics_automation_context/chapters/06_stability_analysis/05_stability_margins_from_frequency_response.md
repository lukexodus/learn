## Stability Margins from Frequency Response

### Overview

Stability margins quantify how close a feedback control system is to instability, using frequency-domain data derived from the open-loop transfer function $L(s)=G(s)H(s)$. The two principal margins are **gain margin (GM)** and **phase margin (PM)**, both grounded in the Nyquist stability criterion. These metrics are ubiquitous in PID tuning, robotics actuator control, and automation loop design because they provide a single-number proxy for robustness against model uncertainty, actuator delay, and unmodeled dynamics.

### Theoretical Foundation

**Nyquist Criterion Refresher**: For a feedback system to be stable, the number of clockwise encirclements of the point $-1+j0$ by the Nyquist plot of $L(j\omega)$ must satisfy $N=-P$, where $P$ is the number of open-loop unstable poles. Gain and phase margins measure the "distance" of $L(j\omega)$ from this critical point.

**Gain Crossover Frequency** $\omega_{gc}$: the frequency at which $|L(j\omega)|=1$ (0 dB).

**Phase Crossover Frequency** $\omega_{pc}$: the frequency at which $\angle L(j\omega)=-180°$.

### Gain Margin

Gain margin is the factor by which the open-loop gain can increase before the closed-loop system becomes unstable, measured at the phase crossover frequency:

$$GM_{dB}=-20\log_{10}|L(j\omega_{pc})|$$

**Key Points**

- A positive GM (in dB) indicates the gain can increase by that many dB before instability.
- If $|L(j\omega_{pc})|$ was already less than 1 before conversion, GM is positive; if greater than 1, GM is negative (already unstable at nominal gain).
- Systems with monotonically decreasing phase and a single $-180°$ crossing have one well-defined GM; conditionally stable systems can have multiple gain crossings, requiring multiple GM values.

### Phase Margin

Phase margin is the additional phase lag required at the gain crossover frequency to drive the system to the stability boundary:

$$PM=180°+\angle L(j\omega_{gc})$$

**Key Points**

- PM is evaluated at $\omega_{gc}$, where $|L(j\omega)|=1$.
- PM directly relates to closed-loop damping: for a second-order-dominant approximation, $\zeta\approx PM/100$ (valid roughly for $PM<60°$) [Inference — this is a widely used engineering rule of thumb, not an exact closed-form relation].
- Negative PM signals instability at nominal loop gain.

### Delay Margin

Because phase margin is frequency-specific, it is often converted to a **time-delay margin**, especially relevant in robotics where sensor/actuator latency is a real physical quantity:

$$T_{delay}=\frac{PM\,(\text{rad})}{\omega_{gc}}$$

This tells you how much additional pure time delay the loop can tolerate before the phase margin is consumed entirely — a critical spec when adding filters, communication buses (e.g., CAN, EtherCAT), or discretization delay to a control loop.

### Typical Design Targets

| Metric | Common Target Range | Rationale |
| --- | --- | --- |
| Phase Margin | $30°$–$60°$ | Balances responsiveness vs. overshoot/ringing |
| Gain Margin | $6$–$12\,\text{dB}$ | Tolerates gain variation from actuator saturation, wear, temperature drift |

[Inference] These ranges are heuristic industry conventions rather than universal requirements; some high-performance robotic servo loops intentionally target lower PM for faster response at the cost of overshoot.

### Bode Plot Interpretation

On a Bode plot:

- **Gain margin** is read as the vertical (dB) gap between the magnitude curve and 0 dB **at the frequency where phase crosses $-180°$**.
- **Phase margin** is read as the vertical (degrees) gap between the phase curve and $-180°$ **at the frequency where magnitude crosses 0 dB**.

```mermaid
flowchart TD
    A["Open-loop transfer function L(jw)"] --> B["Compute magnitude and phase vs frequency"]
    B --> C["Find gain crossover: |L(jw)| = 1"]
    B --> D["Find phase crossover: angle L(jw) = -180 deg"]
    C --> E["Phase Margin = 180 + angle L(jw_gc)"]
    D --> F["Gain Margin = -20*log10(|L(jw_pc)|)"]
    E --> G["Assess robustness / redesign compensator"]
    F --> G
```

### Worked Example

Consider a robotic joint velocity loop with open-loop transfer function:

$$L(s)=\frac{K}{s(s+5)(s+20)}$$

**Example**

1. Compute $L(j\omega)$ magnitude and phase:



   $$|L(j\omega)|=\frac{K}{\omega\sqrt{\omega^2+25}\sqrt{\omega^2+400}}$$



   $$\angle L(j\omega)=-90°-\tan^{-1}(\omega/5)-\tan^{-1}(\omega/20)$$
2. Set $\angle L(j\omega)=-180°$: solve $\tan^{-1}(\omega/5)+\tan^{-1}(\omega/20)=90°$, giving $\omega_{pc}=\sqrt{5\cdot20}=10\,\text{rad/s}$.
3. Evaluate $|L(j10)|=\frac{K}{10\sqrt{125}\sqrt{500}}=\frac{K}{2500}$ (approx).
4. For $GM=10\,\text{dB}$, require $-20\log_{10}(K/2500)=10 \Rightarrow K\approx 790$.
5. With $K$ set, numerically solve for $\omega_{gc}$ where $|L(j\omega)|=1$, then compute PM from the phase at that frequency.

**Output**: This procedure yields a specific $(K, \omega_{gc}, \omega_{pc})$ triple that satisfies the target gain margin, after which PM is checked as a secondary constraint — illustrating the coupled nature of tuning both margins simultaneously.

### Practical Considerations for PID Loops

- **Integral action** (the $1/s$ term in PI/PID controllers) adds $-90°$ phase at low frequency, which erodes phase margin near crossover if the crossover frequency is not sufficiently separated from the integrator's influence.
- **Derivative action** adds phase lead near crossover, directly boosting PM — this is the classical justification for the D-term in PID beyond noise amplification tradeoffs.
- **Sensor/filter delay** in real robotic systems (encoder quantization, anti-aliasing filters, communication latency) subtracts phase at all frequencies, disproportionately affecting PM since it acts at $\omega_{gc}$.
- Behavior of margins under **actuator saturation** deviates from the linear frequency-response prediction; margins computed from small-signal linear models may not hold once nonlinearities dominate (behavior may vary depending on operating point and saturation depth).

### Limitations of Classical Margins

**Conclusion**: GM and PM, while standard and widely taught, are insufficient for systems with:

- Multiple gain/phase crossovers (conditionally stable loops)
- Significant model uncertainty structured non-uniformly across frequency

In these cases, the **disk margin** (a single metric combining simultaneous gain and phase perturbation robustness) or **structured singular value ($\mu$) analysis** provide more rigorous robustness guarantees, particularly relevant in modern robust/optimal control design for multi-axis robotic manipulators.

**Related Topics**

- Nyquist Stability Criterion and Encirclement Counting
- Bode Plot Construction and Asymptotic Approximations
- Disk Margin and Multivariable Robustness Metrics
- Lead-Lag Compensator Design via Frequency Response Shaping
- Time-Delay Systems and Padé Approximation in Loop Shaping
- Root Locus vs. Frequency-Domain Design Tradeoffs