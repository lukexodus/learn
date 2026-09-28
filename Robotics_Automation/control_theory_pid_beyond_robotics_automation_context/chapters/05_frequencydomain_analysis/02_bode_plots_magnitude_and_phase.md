## Bode Plots: Magnitude and Phase

### Purpose and Context

The Bode plot is the standard graphical representation of frequency response — the pair of magnitude-versus-frequency and phase-versus-frequency plots on logarithmic frequency axes introduced conceptually in the previous topic. What makes Bode plots the dominant practical tool for frequency-domain analysis (rather than just tabulating $G(j\omega)$ numerically) is that the logarithmic magnitude (dB) and logarithmic frequency scale allow complex transfer functions to be sketched quickly and accurately using **straight-line asymptotic approximations**, built up factor-by-factor from a small set of standard building blocks.

### Why Logarithms Work: The Additive Property

Since $|G(j\omega)|_{dB} = 20\log_{10}|G(j\omega)|$, and a transfer function is typically a product of factors (poles, zeros, gain constant), the logarithm of a product becomes a **sum**:

$$G(s) = K\frac{(s+z_1)(s+z_2)\cdots}{(s+p_1)(s+p_2)\cdots} \implies |G(j\omega)|_{dB} = 20\log_{10}K + \sum_i 20\log_{10}|j\omega+z_i| - \sum_j 20\log_{10}|j\omega+p_j|$$

Similarly, since phase of a product is the **sum** of individual phases:

$$\angle G(j\omega) = \sum_i \angle(j\omega+z_i) - \sum_j\angle(j\omega+p_j)$$

**This additive property is the entire reason Bode plots are practical**: the total magnitude (dB) and phase plot can be constructed by drawing each individual pole/zero factor's contribution separately and simply **adding the curves together** — a graphical superposition technique that would not work on a linear (non-logarithmic) magnitude scale.

### The Four Standard Building Blocks

**1. Constant gain $K$:**

$$|K|_{dB} = 20\log_{10}|K| \quad (\text{flat horizontal line, all frequencies}), \qquad \angle K = 0° \ (K>0) \text{ or } 180°\ (K<0)$$

**2. Pole/zero at the origin ($1/s$ or $s$):**

For a pole at the origin ($1/s$): magnitude slope $= -20\ \text{dB/decade}$ through all frequencies, phase $=-90°$ (constant, all frequencies).

For a zero at the origin ($s$): magnitude slope $=+20\ \text{dB/decade}$, phase $=+90°$ (constant).

**3. Simple real pole $\dfrac{1}{\tau s+1}$ (corner frequency $\omega_c=1/\tau$):**

| Frequency region | Magnitude asymptote | Phase |
| --- | --- | --- |
| $\omega \ll \omega_c$ | $0\ \text{dB}$ (flat) | $\approx 0°$ |
| $\omega = \omega_c$ | $-3\ \text{dB}$ (exact value; asymptotes meet at 0 dB) | $-45°$ (exact) |
| $\omega \gg \omega_c$ | $-20\ \text{dB/decade}$ slope | $\to -90°$ |

For a simple real **zero** $(\tau s+1)$: identical magnitude/phase magnitude but with **opposite sign** — $+20\ \text{dB/decade}$ slope above the corner, phase from $0°$ to $+90°$.

**4. Underdamped complex conjugate pole pair $\dfrac{\omega_n^2}{s^2+2\zeta\omega_n s+\omega_n^2}$ (corner frequency $\omega_n$):**

| Frequency region | Magnitude asymptote | Phase |
| --- | --- | --- |
| $\omega \ll \omega_n$ | $0\ \text{dB}$ (flat) | $\approx 0°$ |
| $\omega = \omega_n$ | Exact value depends on $\zeta$ (resonant peak if $\zeta<0.707$) | $-90°$ (exact, regardless of $\zeta$) |
| $\omega \gg \omega_n$ | $-40\ \text{dB/decade}$ slope (twice the single-pole rate, since it's a double pole) | $\to -180°$ |

### Asymptotic Construction Rules Summary

| Factor type | Slope contribution | Phase range |
| --- | --- | --- |
| Gain $K$ | $0\ \text{dB/decade}$ | $0°$ or $180°$ |
| Pole at origin ($1/s$) | $-20\ \text{dB/decade}$ (always) | $-90°$ (constant) |
| Zero at origin ($s$) | $+20\ \text{dB/decade}$ (always) | $+90°$ (constant) |
| Simple real pole | $-20\ \text{dB/decade}$ (above corner) | $0°\to-90°$ |
| Simple real zero | $+20\ \text{dB/decade}$ (above corner) | $0°\to+90°$ |
| Complex pole pair | $-40\ \text{dB/decade}$ (above corner) | $0°\to-180°$ |
| Complex zero pair | $+40\ \text{dB/decade}$ (above corner) | $0°\to+180°$ |

### Diagram: Bode Construction Workflow

```mermaid
flowchart TD
    A[Factor G of s into gain, poles, zeros] --> B[Identify corner frequency for each factor]
    B --> C[Draw asymptotic magnitude line for each factor separately]
    B --> D[Draw asymptotic phase line for each factor separately]
    C --> E[Sum all magnitude asymptotes: total magnitude Bode plot]
    D --> F[Sum all phase asymptotes: total phase Bode plot]
    E --> G[Apply corrections at corner frequencies: -3dB pole, resonant peak if applicable]
    F --> G
    G --> H[Final Bode plot: magnitude and phase vs log frequency]
```

### Worked Example: Constructing a Bode Plot from Scratch

Given $G(s) = \dfrac{100(s+10)}{s(s+2)(s+50)}$

**Step 1 — Rewrite in standard (time-constant) Bode form**, factoring each term to have a leading $1$:

$$G(s) = \frac{100\times10\left(\frac{s}{10}+1\right)}{s\times2\left(\frac{s}{2}+1\right)\times50\left(\frac{s}{50}+1\right)} = \frac{10\left(\frac{s}{10}+1\right)}{s\left(\frac{s}{2}+1\right)\left(\frac{s}{50}+1\right)}$$

(The gain constant simplifies to $K=1000/(2\times50)=10$; this rescaling step — pulling out each pole/zero's own steady-state coefficient — is essential and a frequent source of errors if skipped.)

**Step 2 — Identify factors and corner frequencies:**

| Factor | Type | Corner frequency $\omega_c$ | Slope contribution above corner |
| --- | --- | --- | --- |
| $K=10$ | Gain | — | $0\ \text{dB/decade}$ ($20\log_{10}10=20\ \text{dB}$ flat) |
| $1/s$ | Pole at origin | — | $-20\ \text{dB/decade}$ (always active) |
| $s/2+1$ | Simple pole | $\omega_c=2$ | $-20\ \text{dB/decade}$ |
| $s/50+1$ | Simple pole | $\omega_c=50$ | $-20\ \text{dB/decade}$ |
| $s/10+1$ | Simple zero | $\omega_c=10$ | $+20\ \text{dB/decade}$ |

**Step 3 — Construct composite slope by frequency region** (summing active slopes cumulatively as each corner frequency is passed, in increasing order: $2, 10, 50$):

| Region | Active factors | Cumulative slope |
| --- | --- | --- |
| $\omega<2$ | Origin pole only (plus flat gain) | $-20\ \text{dB/decade}$ |
| $2<\omega<10$ | Origin pole + pole at 2 | $-20-20=-40\ \text{dB/decade}$ |
| $10<\omega<50$ | Origin pole + pole at 2 + zero at 10 | $-40+20=-20\ \text{dB/decade}$ |
| $\omega>50$ | All factors active | $-20-20=-40\ \text{dB/decade}$ |

This step-by-step slope accumulation — adding $-20\ \text{dB/decade}$ at each pole's corner frequency and $+20\ \text{dB/decade}$ at each zero's corner frequency, in ascending frequency order — is the standard systematic Bode magnitude sketching procedure.

**Step 4 — Composite phase** (summing individual phase contributions, each transitioning smoothly over roughly one decade before and after its corner frequency, a standard graphical approximation for hand-sketching): total phase starts near $-90°$ (from the origin pole, dominant at low frequency) and generally trends further negative as more pole phase contributions activate, partially offset by the zero's positive phase contribution around $\omega=10$.

### Diagram: Composite Bode Magnitude Sketch (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 480 260">
<text x="70" y="20" font-size="14" font-family="sans-serif" font-weight="bold">Composite Bode Magnitude Sketch (svg_diagram)</text>
<line x1="50" y1="230" x2="450" y2="230" stroke="black" stroke-width="2" />
<line x1="50" y1="230" x2="50" y2="30" stroke="black" stroke-width="2" />
<text x="440" y="245" font-size="11">log(ω)</text>
<text x="20" y="35" font-size="11">dB</text>
<path d="M50,120 L150,170 L250,190 L350,240" stroke="blue" stroke-width="2" fill="none" />
<line x1="150" y1="230" x2="150" y2="170" stroke="gray" stroke-width="1" stroke-dasharray="3" />
<text x="140" y="245" font-size="10">ω=2</text>
<line x1="250" y1="230" x2="250" y2="190" stroke="gray" stroke-width="1" stroke-dasharray="3" />
<text x="235" y="245" font-size="10">ω=10</text>
<line x1="350" y1="230" x2="350" y2="240" stroke="gray" stroke-width="1" stroke-dasharray="3" />
<text x="335" y="255" font-size="10">ω=50</text>
<text x="70" y="150" font-size="10" fill="blue">-20 dB/dec</text>
<text x="170" y="185" font-size="10" fill="blue">-40 dB/dec</text>
<text x="255" y="200" font-size="10" fill="blue">-20 dB/dec</text>
</svg>

### Exact Corrections to Asymptotic Approximations

The asymptotic (straight-line) sketch is an approximation; standard exact correction values at corner frequencies:

- **Simple pole/zero**: exact magnitude deviates from the asymptote by $-3\ \text{dB}$ (pole) or $+3\ \text{dB}$ (zero) at $\omega=\omega_c$ itself, with smaller deviations (~1 dB) at one octave above/below.
- **Complex pole pair**: exact magnitude at $\omega=\omega_n$ depends on $\zeta$ specifically — for $\zeta<0.707$ a resonant peak appears above the asymptotic corner (previously quantified via $M_r$ in the frequency response fundamentals topic); for $\zeta\geq0.707$, no peak occurs and the asymptotic approximation is closer to exact.

**[Inference]** These correction values are standard, well-documented results derived directly from the exact magnitude/phase formulas (rather than the asymptotic approximation), and are commonly provided as a reference correction table in control textbooks for refining hand-sketched Bode plots into more accurate curves.

### Reading Stability Information from Bode Plots (Preview)

The composite Bode magnitude and phase plots directly enable reading **gain margin** and **phase margin** — the standard frequency-domain stability robustness measures — by identifying the frequency where phase crosses $-180°$ (for gain margin) and where magnitude crosses $0\ \text{dB}$ (for phase margin). **[Inference]** This connection is the primary practical motivation for constructing Bode plots in the first place within a control design context, though the full margin definitions and stability interpretation are more naturally treated as their own dedicated topic building on this graphical foundation.

### Common Pitfalls

- **Forgetting to rescale the transfer function into standard time-constant (Bode) form** before identifying corner frequencies — corner frequencies are read directly from the $(s/\omega_c+1)$ form, not from the raw unfactored polynomial coefficients.
- **Forgetting the origin pole/zero's constant (frequency-independent) phase and always-active slope**: unlike simple poles/zeros, a pole or zero at the origin contributes its full slope and phase at every frequency, not just above/below a corner.
- **Incorrectly doubling slope/phase contributions for complex pairs**: a complex conjugate pole pair is a single second-order factor contributing $-40\ \text{dB/decade}$ and $-180°$ total (not two separate $-20\ \text{dB/decade}$, $-90°$ contributions, since the pair should not be decomposed into two independent real-pole-style factors).
- **Neglecting the exact correction values near corner frequencies** when precision matters — the straight-line asymptotic sketch is intentionally an approximation, most inaccurate exactly at and near each corner frequency.

**Related Topics**

- Frequency response fundamentals (conceptual foundation for this topic)
- Gain margin and phase margin (direct application of Bode plot reading)
- Second-order system response (source of the complex-pole-pair building block)
- First-order system response and time constants (source of the simple-pole building block)
- Nyquist stability criterion (alternative frequency-domain stability graphical method)
- Nichols charts (combined magnitude-phase frequency-domain design tool)