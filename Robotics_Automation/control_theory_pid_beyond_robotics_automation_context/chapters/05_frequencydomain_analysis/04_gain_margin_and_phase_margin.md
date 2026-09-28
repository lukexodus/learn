## Gain Margin and Phase Margin

### Purpose and Context

Gain margin and phase margin are the two standard scalar metrics that quantify **stability robustness** — how close a closed-loop system is to instability — extracted directly from open-loop frequency response data (Bode or Nyquist plots, both previously established). Where the Routh-Hurwitz criterion and Nyquist criterion answer a binary stable/unstable question, gain and phase margins answer the more practically important question of **how much** modeling error, component variation, or gain/delay uncertainty the system can tolerate before it actually goes unstable — making them the standard specification metrics used throughout practical control system design and industry practice.

### Definitions

**Gain margin (GM)**: the factor by which the open-loop gain can be increased before the closed-loop system becomes unstable, measured at the frequency where the open-loop phase is exactly $-180°$ (the **phase crossover frequency**, $\omega_{pc}$).

$$GM = \frac{1}{|G(j\omega_{pc})H(j\omega_{pc})|}, \qquad GM_{dB} = -20\log_{10}|G(j\omega_{pc})H(j\omega_{pc})|$$

**Phase margin (PM)**: the additional phase lag that can be introduced before the closed-loop system becomes unstable, measured at the frequency where the open-loop magnitude is exactly $1$ (0 dB) — the **gain crossover frequency**, $\omega_{gc}$.

$$PM = 180° + \angle G(j\omega_{gc})H(j\omega_{gc})$$

(Since $\angle G(j\omega_{gc})H(j\omega_{gc})$ is typically negative for a stable, well-behaved system, adding $180°$ yields a positive phase margin value when the system has adequate robustness.)

### Physical Interpretation: Distance from the Critical Point

Recall from the Nyquist criterion topic that the point $-1+j0$ represents the exact boundary of closed-loop instability (open-loop gain $=1$, phase $=-180°$, simultaneously). Gain and phase margins measure the system's "distance" from this critical point along two different, standard directions:

- **Gain margin** measures how far the open-loop magnitude is from $1$ (i.e., 0 dB) **at the frequency where phase is already at the critical $-180°$ value**.
- **Phase margin** measures how far the open-loop phase is from the critical $-180°$ **at the frequency where magnitude is already at the critical $1$ (0 dB) value**.

Both margins describe the same underlying proximity to instability, but from two different, standard, and complementary directions of approach — this is why both are typically reported together rather than either being used exclusively.

### Diagram: Margins on a Bode Plot (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 340">
<text x="90" y="20" font-size="14" font-family="sans-serif" font-weight="bold">Gain and Phase Margin on Bode Plot (svg_diagram)</text>
<line x1="50" y1="120" x2="470" y2="120" stroke="black" stroke-width="2" />
<line x1="50" y1="60" x2="50" y2="150" stroke="black" stroke-width="1" />
<text x="20" y="65" font-size="11">dB</text>
<path d="M50,80 Q150,90 250,120 T400,180" stroke="blue" stroke-width="2" fill="none" />
<line x1="50" y1="120" x2="470" y2="120" stroke="gray" stroke-width="1" stroke-dasharray="3" />
<text x="475" y="123" font-size="10">0 dB</text>
<line x1="260" y1="120" x2="260" y2="150" stroke="red" stroke-width="1" stroke-dasharray="2" />
<text x="245" y="165" font-size="10" fill="red">ω_gc</text>
<line x1="350" y1="120" x2="350" y2="180" stroke="green" stroke-width="1" stroke-dasharray="2" />
<text x="335" y="195" font-size="10" fill="green">ω_pc</text>
<line x1="350" y1="150" x2="350" y2="180" stroke="green" stroke-width="3" />
<text x="358" y="168" font-size="10" fill="green">GM</text>
<line x1="50" y1="220" x2="470" y2="220" stroke="black" stroke-width="2" />
<text x="20" y="225" font-size="11">phase</text>
<path d="M50,225 Q150,245 260,270 T400,300" stroke="blue" stroke-width="2" fill="none" />
<line x1="50" y1="270" x2="470" y2="270" stroke="gray" stroke-width="1" stroke-dasharray="3" />
<text x="475" y="273" font-size="10">-180°</text>
<line x1="260" y1="220" x2="260" y2="270" stroke="red" stroke-width="1" stroke-dasharray="2" />
<line x1="260" y1="270" x2="260" y2="255" stroke="red" stroke-width="3" />
<text x="265" y="262" font-size="10" fill="red">PM</text>
</svg>

### Worked Example: Reading Margins from a Bode Plot

Given $G(s)H(s) = \dfrac{K}{s(s+2)(s+10)}$ with $K=100$.

**Step 1 — Find $\omega_{gc}$**: solve $|G(j\omega)H(j\omega)| = 1$.

$$|G(j\omega)H(j\omega)| = \frac{100}{\omega\sqrt{\omega^2+4}\sqrt{\omega^2+100}} = 1$$

By trial/numerical solution (a standard root-finding step, typically performed via software or graphical Bode-plot reading rather than closed-form algebra for third-order-and-higher denominators): $\omega_{gc}\approx 2.7\ \text{rad/s}$ (numerically solved).

**Step 2 — Compute phase at $\omega_{gc}$:**

$$\angle G(j\omega_{gc})H(j\omega_{gc}) = -90° - \tan^{-1}\left(\frac{2.7}{2}\right) - \tan^{-1}\left(\frac{2.7}{10}\right) \approx -90°-53.5°-15.1° = -158.6°$$



$$PM = 180°+(-158.6°) = 21.4°$$

**Step 3 — Find $\omega_{pc}$**: solve $\angle G(j\omega)H(j\omega) = -180°$.

$$-90°-\tan^{-1}\left(\frac{\omega}{2}\right)-\tan^{-1}\left(\frac{\omega}{10}\right) = -180° \implies \tan^{-1}\left(\frac{\omega}{2}\right)+\tan^{-1}\left(\frac{\omega}{10}\right)=90°$$

Numerically solving: $\omega_{pc} = \sqrt{2\times10} = \sqrt{20} \approx 4.47\ \text{rad/s}$ (this specific closed-form result, $\omega_{pc}=\sqrt{p_1p_2}$, arises from the specific structure of this two-real-pole-plus-integrator system and is not a general formula for all transfer function structures).

**Step 4 — Compute gain margin:**

$$|G(j\omega_{pc})H(j\omega_{pc})| = \frac{100}{4.47\sqrt{4.47^2+4}\sqrt{4.47^2+100}} = \frac{100}{4.47\times4.92\times11.0} \approx 0.415$$



$$GM = \frac{1}{0.415} \approx 2.41, \qquad GM_{dB} = 20\log_{10}(2.41) \approx 7.6\ \text{dB}$$

**Interpretation**: this system's open-loop gain could be increased by a factor of approximately $2.41\times$ ($7.6\ \text{dB}$) before instability, and the open-loop phase could tolerate approximately $21.4°$ of additional lag (e.g., from unmodeled time delay) before instability.

### Standard "Good Design" Guidelines

| Metric | Commonly cited target range | Interpretation |
| --- | --- | --- |
| Phase margin | $30°$ to $60°$ | Below $\sim30°$: poor damping, excessive overshoot/ringing; adequate margin above this range |
| Gain margin | $\geq 6\ \text{dB}$ (often $10$–$12\ \text{dB}$ preferred) | Larger margin: more tolerance to gain variation/uncertainty |

**[Inference]** These specific numeric ranges are widely cited conventions in control engineering practice rather than universally mandated values — the actually required margin for any specific application depends on the degree of model uncertainty, expected parameter variation, and consequences of instability in that particular system; safety-critical applications often target the higher end or beyond these typical ranges, while less critical applications may tolerate less margin.

### Relationship Between Phase Margin and Damping Ratio

A widely used **approximate** empirical relationship connects phase margin directly to the closed-loop damping ratio $\zeta$ for systems that are reasonably well-approximated by a dominant second-order pair (connecting frequency-domain margin analysis back to the time-domain $\zeta$/$\omega_n$ framework established earlier):

$$\zeta \approx \frac{PM}{100} \quad (\text{for } PM \text{ in degrees}, \text{ valid approximately for } PM \text{ up to about } 60°)$$

**[Unverified]** This linear approximation ($\zeta\approx PM/100$) is a commonly cited rule-of-thumb rather than an exact relationship; a more precise (but more complex) formula exists, and the simple linear approximation's accuracy specifically degrades for phase margins outside the roughly $0°$–$60°$ range where it is typically cited as valid. Its practical value lies in providing a quick bridge between frequency-domain design specifications (phase margin) and the time-domain overshoot intuition established earlier via $\zeta$.

### Diagram: Margin Interpretation Workflow

```mermaid
flowchart TD
    A[Open-loop frequency response G of jw, H of jw] --> B[Find omega_gc: magnitude = 1, i.e. 0 dB]
    B --> C[Evaluate phase at omega_gc]
    C --> D[Phase margin = 180 + phase at omega_gc]
    A --> E[Find omega_pc: phase = -180 degrees]
    E --> F[Evaluate magnitude at omega_pc]
    F --> G[Gain margin = 1 / magnitude at omega_pc]
    D --> H{PM and GM both adequate?}
    G --> H
    H -- Yes --> I[System has acceptable stability robustness]
    H -- No --> J[Redesign: adjust gain or add compensation]
```

### Systems Where Margins Can Be Misleading

**[Inference]** For frequency responses with **multiple** gain crossover or phase crossover frequencies (which can occur in higher-order or unusually shaped systems, particularly those with resonant peaks or non-monotonic magnitude/phase curves), the simple single-crossing gain-margin/phase-margin definitions given here can become ambiguous or fail to fully characterize stability robustness — in such cases, the more rigorous and general Nyquist criterion (previously established) should be relied upon directly rather than the simplified margin readings, since Nyquist analysis handles these multi-crossing cases without ambiguity via its complete encirclement count.

### Common Pitfalls

- **Confusing gain crossover frequency and phase crossover frequency**: $\omega_{gc}$ is where magnitude $=1$ (used for phase margin); $\omega_{pc}$ is where phase $=-180°$ (used for gain margin) — these are generally two different frequencies, and using the wrong one produces an incorrect margin value.
- **Reporting margins without checking for multiple crossings**: for well-behaved, simple (monotonically decreasing magnitude and phase) systems, single-crossing margins are unambiguous; more complex frequency responses require care or full Nyquist analysis.
- **Treating "adequate margin" thresholds as rigid pass/fail bounds**: the commonly cited $30$–$60°$ PM and $\geq6\ \text{dB}$ GM ranges are general guidelines; the actually required margin is application-specific and should be determined by the consequences of instability and the expected degree of model uncertainty in the specific system.
- **Applying the $\zeta\approx PM/100$ approximation outside its valid range**: this linear relationship is a rough rule of thumb specifically calibrated for moderate phase margins; using it for very low or very high PM values can produce a misleading $\zeta$ estimate.

**Related Topics**

- Nyquist plots and criterion (rigorous stability determination underlying margin definitions)
- Bode plots: magnitude and phase (primary graphical tool for reading margins)
- Damping ratio, natural frequency, and pole location (time-domain counterpart connected via the PM-zeta approximation)
- Second-order system response (source of the $\zeta$ relationship referenced here)
- Compensator design (lead/lag compensation) to improve phase or gain margin
- Root locus design (alternative time-domain-oriented robustness/design approach)