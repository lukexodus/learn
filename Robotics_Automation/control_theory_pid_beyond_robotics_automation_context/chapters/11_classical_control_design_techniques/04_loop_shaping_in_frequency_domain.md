## Loop Shaping in Frequency Domain


### Definition and Core Concept

Loop shaping is a classical frequency-domain design philosophy in which the open-loop transfer function $L(j\omega) = C(j\omega)G(j\omega)$ (controller cascaded with plant) is directly and deliberately "shaped" — via gain adjustments and compensator dynamics — across different frequency bands to simultaneously satisfy multiple closed-loop performance objectives: tracking accuracy, disturbance rejection, noise attenuation, and robustness to model uncertainty. Rather than deriving a compensator from a single formula, loop shaping treats the magnitude and phase of the Bode plot of $L(j\omega)$ as the direct design variable, using the well-established relationships between loop shape and closed-loop behavior at low, mid, and high frequencies as the guiding principles.

Lead, lag, and lead-lag compensator design (covered elsewhere in this chapter) are specific, formula-driven instances of loop shaping; loop shaping as a general technique is the broader conceptual framework from which those specific compensator forms are derived, and also encompasses more general, higher-order shaping using multiple lead/lag stages, notch filters, and other frequency-selective elements.

### Key Points

- Loop shaping exploits a fundamental separation of frequency ranges: **low-frequency loop shape** governs steady-state tracking and disturbance rejection, **mid-frequency loop shape** (around gain crossover) governs stability margins and transient response, and **high-frequency loop shape** governs noise sensitivity and unmodeled-dynamics robustness.
- The central design heuristic is: **make $|L(j\omega)|$ large at low frequency** (for good tracking/disturbance rejection), **make $|L(j\omega)|$ roll off at high frequency** (for noise attenuation and robustness margin against unmodeled high-frequency dynamics), and **shape the transition (crossover) region carefully** so that adequate phase margin exists where $|L(j\omega)| = 1$ (0 dB).
- This translates directly into the closed-loop sensitivity relationships: since $S(j\omega) = \dfrac{1}{1+L(j\omega)}$ (sensitivity, governing disturbance rejection and tracking error) and $T(j\omega) = \dfrac{L(j\omega)}{1+L(j\omega)}$ (complementary sensitivity, governing noise transmission and robustness to multiplicative plant uncertainty), and since $S(j\omega) + T(j\omega) = 1$ at every frequency, a large $|L(j\omega)|$ forces $S \to 0$ (good tracking) while a small $|L(j\omega)|$ forces $T \to 0$ (good noise rejection) — these are fundamentally competing requirements that cannot both be satisfied at the same frequency, which is precisely why loop shaping requires frequency-selective design rather than a single flat gain.
- The rate of gain rolloff through the crossover region is a critical shaping parameter: a rolloff of approximately $-20\ \text{dB/decade}$ through crossover generally corresponds to good phase margin (since a single-pole rolloff contributes only $-90°$ of phase lag asymptotically), whereas a rolloff of $-40\ \text{dB/decade}$ or steeper through crossover tends to produce poor or negative phase margin and is a classic sign of an under-damped or unstable design — this is often summarized as the qualitative guideline to "cross over at $-20\ \text{dB/decade}$."

### Standard Loop-Shaping Regions

**Low-frequency region (below crossover):** dominated by the requirement for high loop gain to minimize steady-state error and reject low-frequency disturbances (e.g., load changes, drift). An integrator ($1/s$) or high proportional gain is typically used here; the number of integrators present determines the system type and which error constants ($K_p$, $K_v$, $K_a$) are finite versus infinite.

**Mid-frequency (crossover) region:** the frequency band around $|L(j\omega)| = 1$ where the closed-loop bandwidth, transient response speed, and stability margins are determined. This is where lead compensation, PD action, or careful gain selection is applied to ensure adequate phase margin (commonly targeting $30°$–$60°$) and gain margin (commonly targeting at least $6$–$10\ \text{dB}$).

**High-frequency region (above crossover):** dominated by the requirement to attenuate sensor noise and roll off gain fast enough to maintain robustness against high-frequency unmodeled dynamics (structural resonances, actuator dynamics, computational delay) that are rarely captured accurately in a simplified plant model. Additional lag poles, low-pass filtering, or notch filters targeting specific resonant frequencies are placed here.

### Bode Diagram: Loop-Shaping Regions (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 460" font-family="sans-serif" font-size="13">
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold">Loop-Shaping Frequency Regions (svg_diagram)</text>
<line x1="80" y1="220" x2="820" y2="220" stroke="black" stroke-width="1" />
<line x1="80" y1="60" x2="80" y2="220" stroke="black" stroke-width="1" />
<text x="30" y="140" text-anchor="middle" transform="rotate(-90 30,140)">|L(jw)| dB</text>

<rect x="80" y="60" width="220" height="160" fill="#e6f7e6" opacity="0.5" />
<rect x="300" y="60" width="220" height="160" fill="#fff2cc" opacity="0.5" />
<rect x="520" y="60" width="300" height="160" fill="#ffe6e6" opacity="0.5" />

<text x="190" y="80" text-anchor="middle" font-size="12">Low Freq:</text>

<text x="190" y="95" text-anchor="middle" font-size="12">High gain</text>

<text x="190" y="110" text-anchor="middle" font-size="12">(tracking, dist. rejection)</text>

<text x="410" y="80" text-anchor="middle" font-size="12">Crossover:</text>

<text x="410" y="95" text-anchor="middle" font-size="12">-20 dB/decade,</text>

<text x="410" y="110" text-anchor="middle" font-size="12">phase margin</text>

<text x="670" y="80" text-anchor="middle" font-size="12">High Freq:</text>

<text x="670" y="95" text-anchor="middle" font-size="12">Rolloff</text>

<text x="670" y="110" text-anchor="middle" font-size="12">(noise, robustness)</text>


<path d="M 100 90 L 300 90 L 410 150 L 520 150 L 800 210" fill="none" stroke="#1a53ff" stroke-width="2.5" />
<line x1="410" y1="60" x2="410" y2="220" stroke="black" stroke-dasharray="4,3" />
<text x="425" y="160" font-size="11">0 dB crossover</text>

<text x="450" y="240" text-anchor="middle">Frequency (log scale)</text>

</svg>

### The Fundamental Sensitivity Trade-off

Because $S(j\omega) + T(j\omega) = 1$ at every frequency, loop shaping is inherently an exercise in allocating where the system is "good" (low sensitivity, good tracking/disturbance rejection) versus where it is "bad" (allowing noise/uncertainty through), rather than eliminating trade-offs entirely. The **Bode sensitivity integral** (waterbed effect) formalizes this: for an open-loop-stable plant,

$$\int_0^\infty \ln|S(j\omega)|\, d\omega = 0$$

This states that if sensitivity is reduced (made better than 0 dB, i.e., $|S(j\omega)|<1$) over some frequency range, it must be increased (made worse than 0 dB) somewhere else — pushing the "water" down in one place pushes it up elsewhere, hence "waterbed effect." [Inference: this integral relationship applies strictly to open-loop-stable, minimum-phase-like conditions as classically stated by Bode; systems with right-half-plane poles or zeros modify the constraint, and the exact form for such cases is a more advanced topic than covered by the basic integral above.] This is a central reason loop shaping cannot simply "make the loop gain large everywhere" — good performance in one frequency band is necessarily paid for with worse performance in another.

### Worked Example: Loop Shaping a DC Motor Position Servo

Consider a DC motor position control plant:

$$G(s) = \dfrac{50}{s(s+5)}$$

**Objective**: track position commands with $K_v \ge 10$, phase margin $\ge 50°$, and attenuate loop gain by at least $20\ \text{dB}$ by $\omega = 100\ \text{rad/s}$ to reject high-frequency encoder-quantization noise.

**Low-frequency shaping**: the plant already contains a free integrator ($1/s$), giving Type 1 behavior (zero steady-state error to a step). $K_v = \lim_{s\to0} sK_cG(s) = K_c \times 10$; setting $K_c = 1$ already gives $K_v = 10$, satisfying the requirement at unity gain — no additional low-frequency boost is needed here, illustrating that when the plant's own structure provides sufficient low-frequency gain, the loop-shaping task simplifies.

**Crossover shaping**: with $K_c=1$, $L(s) = \dfrac{50}{s(s+5)}$; the uncompensated gain crossover and phase margin must be evaluated (following the same method as the lead-design worked examples) to determine whether a lead stage is needed to reach $50°$ phase margin. [Inference: whether additional lead compensation is required at this step depends on the exact numerically-computed uncompensated phase margin, which is not given in the plant description above and would be computed from the same crossover-frequency procedure detailed in the lead compensator design content.]

**High-frequency shaping**: a lag-style rolloff element or a simple additional real pole (equivalent to a low-pass filter) is added at a frequency well above the crossover but comfortably below $\omega=100\ \text{rad/s}$, sized so that its cumulative attenuation reaches the required $20\ \text{dB}$ by that frequency without introducing enough phase lag at the (lower) crossover frequency to violate the phase margin target — this is the practical embodiment of separating the "shape the crossover" and "roll off at high frequency" objectives into non-interacting frequency bands, exactly as in lead-lag design.

### Loop Shaping vs. Formula-Driven Compensator Design

| Aspect | General Loop Shaping | Lead/Lag/Lead-Lag Formulas |
| --- | --- | --- |
| Design variable | Direct manipulation of $\|L(j\omega)\|$ and $\angle L(j\omega)$ across frequency | Specific pole-zero pair(s) computed from closed-form equations |
| Flexibility | High — any combination of gain, integrators, lead/lag stages, notches, higher-order filters | Constrained to the specific first-order lead/lag structure |
| Typical use case | Complex plants with resonances, multiple competing specs, or where standard lead/lag forms are insufficient | Straightforward single-objective-per-stage improvements (phase margin OR steady-state error) |
| Relationship | Superset — encompasses lead/lag design as special cases | Special cases of the general loop-shaping philosophy |

### Practical Design Guidelines Summary

- Aim for approximately $-20\ \text{dB/decade}$ slope through the gain-crossover frequency for reliable phase margin.
- Push loop gain as high as practical at low frequency, limited by actuator saturation and the acceptable trade-off in mid/high-frequency behavior implied by the waterbed effect.
- Roll off loop gain as early and steeply as practical above crossover, limited by the phase lag that steep rolloff introduces if placed too close to crossover.
- Identify and specifically notch out or avoid exciting known structural resonances or sampling-related dynamics within the achievable bandwidth, since these represent frequencies where the simplified nominal plant model is least trustworthy. [Inference: the specific resonance frequencies and their required notch depth are plant-specific and determined from system identification or physical modeling, not from the loop-shaping method itself.]

### Related Topics

- Lead compensator design and lag compensator design (formula-driven loop-shaping special cases)
- Sensitivity and complementary sensitivity functions ($S$ and $T$)
- Bode sensitivity integral (waterbed effect) and fundamental performance limitations
- Gain margin and phase margin as robustness metrics
- $H_\infty$ and robust control loop-shaping methods (modern extensions of classical loop shaping)
- Notch filter design for structural resonance rejection