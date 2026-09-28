## Lag Compensator Design


### Definition and Core Concept

A lag compensator is a classical frequency-domain control element that introduces negative phase shift (phase lag) while primarily providing a gain increase at low frequencies, used to improve steady-state accuracy of a closed-loop system without significantly disturbing the transient response or stability margins already achieved near the gain-crossover frequency. Unlike a lead compensator, which boosts high-frequency gain and phase, a lag compensator boosts low-frequency gain (improving steady-state error constants) while attenuating gain at high frequency and being carefully positioned so its phase lag does not erode the existing phase margin at crossover.

The standard transfer function of a lag compensator is:

$$C(s) = K_c \dfrac{1 + \beta T s}{1 + T s}, \quad \beta > 1$$

or equivalently, in pole-zero form:

$$C(s) = K_c \dfrac{s + \frac{1}{\beta T}}{s + \frac{1}{T}}, \quad \beta > 1$$

Here, the pole is located at $-\frac{1}{T}$ and the zero at $-\frac{1}{\beta T}$ — note this is the mirror image of the lead compensator's pole-zero arrangement: for a lag network, the **pole is closer to the origin than the zero**, which produces net negative (lagging) phase in the frequency response.

### Key Points

- Lag compensation is fundamentally a **low-frequency gain boost**: it behaves similarly to integral action in that it improves steady-state tracking, but unlike an ideal integrator, it has finite gain and does not add a pole at the origin, so it does not change the system's type (it improves the *value* of an existing error constant rather than eliminating error entirely for a given input class).
- The DC (low-frequency) gain of the compensator is increased by a factor of $\beta$ relative to its high-frequency gain, which directly translates into a $\beta$-fold improvement in the relevant steady-state error constant ($K_p$, $K_v$, or $K_a$ depending on system type and input).
- The compensator's pole and zero are placed at frequencies **well below** the desired gain-crossover frequency (typically one decade or more below $\omega_c$), specifically so that the phase lag they introduce has mostly decayed away by the time the frequency response reaches crossover — this is the central design principle distinguishing lag design from lead design.
- Because the compensator reduces gain at high frequency relative to its low-frequency plateau, it generally *decreases* closed-loop bandwidth slightly compared to an uncompensated high-gain design, resulting in a somewhat slower transient response — this is an accepted trade-off for the steady-state accuracy gained.

### Design Procedure (Frequency-Domain / Bode Method)

**Step 1 — Determine required steady-state gain.** Set $K_c$ to satisfy the *final* desired steady-state error specification directly (unlike lead design, where $K_c$ is set once and left fixed — in lag design, $K_c$ is chosen to hit the ultimate error-constant target from the start, since the compensator's own gain contribution at low frequency will be $K_c$ regardless of $\beta$).

**Step 2 — Evaluate the phase margin at the frequency where phase alone (ignoring the lag compensator) would give the desired margin.** Plot $K_c G(s)$ (gain-adjusted plant, no lag dynamics yet) and find the frequency $\omega_c'$ at which the phase equals:

$$\angle K_cG(j\omega_c') = -180° + \phi_{PM,desired} + \phi_{margin\ of\ safety}$$

A safety margin (typically $5°$–$12°$) is included here to account for the small residual phase lag the compensator will still contribute at this new crossover frequency, even though the pole/zero pair is placed well below it.

**Step 3 — Determine the required gain attenuation at $\omega_c'$.** Measure the magnitude $|K_cG(j\omega_c')|$ in dB. This value must be brought down to 0 dB by the compensator's high-frequency attenuation, so:

$$20\log_{10}(\beta) = |K_cG(j\omega_c')|_{dB}$$



$$\beta = 10^{\left(\frac{|K_cG(j\omega_c')|_{dB}}{20}\right)}$$

This sets $\omega_c'$ as the new, reduced gain-crossover frequency of the compensated system.

**Step 4 — Place the compensator's zero.** The zero, at $\dfrac{1}{\beta T}$, is placed roughly one decade (or more, for extra safety margin) below $\omega_c'$:

$$\dfrac{1}{\beta T} \approx \dfrac{\omega_c'}{10}$$

**Step 5 — Compute $T$.** From the zero-placement decision and the known $\beta$, solve for $T$ directly.

**Step 6 — Verify.** Re-plot the full compensated Bode diagram and confirm the actual phase margin, gain margin, and steady-state error constant meet specification. As with lead design, iterate on the safety margin in Step 2 if verification falls short.

### Bode Diagram Structure (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 480" font-family="sans-serif" font-size="13">
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold">Lag Compensator Bode Response (svg_diagram)</text>

<line x1="80" y1="200" x2="820" y2="200" stroke="black" stroke-width="1" />
<line x1="80" y1="60" x2="80" y2="200" stroke="black" stroke-width="1" />
<text x="30" y="130" text-anchor="middle" transform="rotate(-90 30,130)">Mag (dB)</text>
<text x="450" y="220" text-anchor="middle">Frequency (log scale)</text>

<path d="M 100 90 L 250 90 L 450 170 L 750 170" fill="none" stroke="#1a53ff" stroke-width="2" />
<text x="150" y="80" font-size="12">20 log(Kc . beta)</text>
<text x="680" y="185" font-size="12">20 log Kc</text>
<line x1="250" y1="60" x2="250" y2="200" stroke="#999" stroke-dasharray="3,3" />
<text x="230" y="55" font-size="12">zero: 1/(beta T)</text>
<line x1="450" y1="60" x2="450" y2="200" stroke="#999" stroke-dasharray="3,3" />
<text x="440" y="55" font-size="12">pole: 1/T</text>

<line x1="80" y1="420" x2="820" y2="420" stroke="black" stroke-width="1" />
<line x1="80" y1="280" x2="80" y2="420" stroke="black" stroke-width="1" />
<text x="30" y="350" text-anchor="middle" transform="rotate(-90 30,350)">Phase (deg)</text>

<path d="M 100 300 L 250 300 Q 350 400 450 300 L 750 300" fill="none" stroke="#cc3300" stroke-width="2" />
<line x1="640" y1="280" x2="640" y2="420" stroke="#009933" stroke-dasharray="2,2" />
<text x="560" y="275" font-size="12">omega_c' (new crossover, phase lag mostly decayed)</text>
</svg>

### Worked Example

Design a lag compensator for the plant:

$$G(s) = \dfrac{4}{s(s+2)}$$

**Specifications:** steady-state error to a ramp input $\le 0.05$ (i.e., $K_v \ge 20$), phase margin $\ge 40°$.

**Step 1 — Gain.** As before, $K_v = 2K_c$, so $2K_c = 20 \Rightarrow K_c = 10$ (identical starting point to the lead-design example, since the same error-constant specification applies).

**Step 2 — Find $\omega_c'$.** We need $\angle K_cG(j\omega_c') = -180° + 40° + 10°\ (\text{safety margin}) = -130°$.

$$\angle K_cG(j\omega) = -90° - \tan^{-1}\left(\dfrac{\omega}{2}\right) = -130° \implies \tan^{-1}\left(\dfrac{\omega}{2}\right) = 40°$$



$$\omega_c' = 2\tan(40°) \approx 1.68\ \text{rad/s}$$

**Step 3 — Compute $\beta$.** Evaluate $|K_cG(j\omega_c')|$:

$$|K_cG(j1.68)| = \dfrac{40}{1.68\sqrt{1.68^2+4}} = \dfrac{40}{1.68 \times 4.44} \approx 5.35 \implies 20\log_{10}(5.35) \approx 14.6\ \text{dB}$$



$$\beta = 10^{(14.6/20)} \approx 5.37$$

**Step 4 — Place the zero.** One decade below $\omega_c' = 1.68$:

$$\dfrac{1}{\beta T} \approx \dfrac{1.68}{10} = 0.168\ \text{rad/s}$$

**Step 5 — Compute $T$.**

$$T = \dfrac{1}{\beta \times 0.168} = \dfrac{1}{5.37 \times 0.168} \approx 1.108\ \text{s}$$

**Resulting compensator:**

$$C(s) = 10 \cdot \dfrac{1 + 5.37(1.108)s}{1 + 1.108s} = 10 \cdot \dfrac{1 + 5.95s}{1 + 1.108s}$$

**Step 6 — Verification** requires re-plotting the full compensated open-loop response to confirm the actual phase margin at the true (slightly shifted) crossover frequency; as with lead design, small discrepancies from the target are expected and normally resolved with one additional iteration. [Inference: exact final phase margin depends on numerical recomputation, typically performed with control-design software rather than by hand.]

### Physical (Analog) and Digital Realizations

**Analog (op-amp) realization**: analogous to the lead network, a lag compensator maps onto a standard op-amp lag network using two resistors and a capacitor, with the resistor ratio setting $\beta$ and the RC product setting $T$. [Inference: exact component-to-parameter mapping again depends on the specific circuit topology chosen (inverting vs. non-inverting lag network).]

**Digital realization**: discretized identically in structure to a digital lead compensator (via Tustin/bilinear or zero-order-hold methods) into a difference equation:

$$u[k] = a_1 u[k-1] + b_0 e[k] + b_1 e[k-1]$$

Because a lag compensator's dynamics live at low frequency (its pole and zero are placed well below crossover, often at frequencies corresponding to time constants of seconds), sample-rate sensitivity is markedly less severe than for lead compensators — moderate sample rates that would distort a lead network's high-frequency phase lead typically preserve a lag network's low-frequency characteristic with little distortion.

### Lag-Lead Combined Compensation

When a system requires both improved steady-state accuracy *and* improved transient response/stability margin, a lag-lead compensator combines both stages in series:

$$C(s) = K_c \left(\dfrac{1+\alpha T_1 s}{1+T_1 s}\right)\left(\dfrac{1+\beta T_2 s}{1+T_2 s}\right), \quad \alpha > 1,\ \beta > 1$$

The lead stage is designed first (targeting phase margin at the higher crossover frequency), and the lag stage is designed second (targeting the low-frequency gain boost), with care taken that the lag stage's pole/zero pair sits far enough below the lead-compensated crossover frequency that the two stages' effects do not significantly interact. [Inference: the degree of frequency separation needed between the two stages to avoid interaction is a design judgment call, commonly one to two decades, rather than a fixed rule.]

### Lag vs. Lead vs. PID Integral Action

| Aspect | Lag Compensator | Lead Compensator | PID Integral Term |
| --- | --- | --- | --- |
| Primary effect | Boosts low-frequency gain; improves steady-state error constant | Boosts phase near crossover; improves transient response and stability margin | Drives steady-state error to exactly zero for step inputs (adds a pole at origin) |
| Effect on system type | No change (gain boost only) | No change | Increases system type by one |
| Effect on bandwidth | Slightly decreases | Slightly increases | Can decrease if not carefully tuned (adds lag near crossover) |
| Typical use | Improve steady-state accuracy without redesigning transient behavior | Improve transient response / stability margin | General-purpose zero steady-state error for step inputs |

### Related Topics

- Lead compensator design and lag-lead combined compensation
- Root locus based lag compensator design (as an alternative to the Bode/frequency-domain method)
- PID integral windup and its relationship to lag-style low-frequency gain boosting
- System type and steady-state error constants ($K_p$, $K_v$, $K_a$)
- Discretization methods for continuous compensators (Tustin, zero-order-hold, matched pole-zero)
- Gain and phase margin as robustness metrics