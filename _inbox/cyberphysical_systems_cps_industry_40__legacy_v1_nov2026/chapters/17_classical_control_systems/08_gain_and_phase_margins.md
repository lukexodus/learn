## Gain and Phase Margins


### Overview

Gain margin (GM) and phase margin (PM) are classical measures of how close a stable feedback loop is to instability. They are computed from the open-loop frequency response $L(j\omega) = C(j\omega)G(j\omega)$, where $C$ is the controller and $G$ is the plant. Both quantify a tolerance: GM is the multiplicative gain increase the loop can absorb, and PM is the additional phase lag it can absorb, before the closed loop reaches the stability boundary.

Refresher on the underlying criterion: the Nyquist stability criterion states that a closed loop is stable if the Nyquist curve of $L(s)$ encircles the critical point $-1+j0$ counterclockwise a number of times equal to the number of open-loop right-half-plane (RHP) poles. Margins measure the distance of the curve from that point along two specific directions.

In Cyber-Physical Systems (CPS) and Industry 4.0, margins are used to:

- Specify and acceptance-test servo drives, motion axes, and process-control loops.
- Budget for actuator aging, plant gain variation, sensor drift, and unmodeled dynamics.
- Compute tolerable network and computation latency in networked controllers (via the delay margin).
- Verify that a digital implementation (sampling, zero-order hold, filtering) has not eroded robustness.

**Key Points**

- GM is read at the phase crossover frequency $\omega_{pc}$; PM is read at the gain crossover frequency $\omega_{gc}$.
- Both are single-loop, one-parameter-at-a-time measures; neither alone guarantees robustness.
- Typical design targets are $PM \in [30^\circ, 60^\circ]$ and $GM \ge 6$ dB (often $>10$ dB in industrial practice).
- Margins are only meaningful for loops that are closed-loop stable at nominal conditions.

---

### Definitions

#### Gain Crossover and Phase Crossover

| Quantity | Condition | Symbol |
| --- | --- | --- |
| Gain crossover frequency | $\lvert L(j\omega_{gc})\rvert = 1$ (0 dB) | $\omega_{gc}$ |
| Phase crossover frequency | $\angle L(j\omega_{pc}) = -180^\circ$ | $\omega_{pc}$ |

A loop may have several of either; the margin definitions below must then be applied to each, and the smallest margin governs.

#### Gain Margin

$$GM = \frac{1}{\lvert L(j\omega_{pc})\rvert}, \qquad GM_{dB} = -20\log_{10}\lvert L(j\omega_{pc})\rvert$$

Interpretation: if the loop gain is scaled by a factor $k$, the Nyquist curve is scaled radially. The closed loop reaches marginal stability when $k = GM$. A gain margin of 2 (6.02 dB) means the gain can double.

#### Phase Margin

$$PM = 180^\circ + \angle L(j\omega_{gc})$$

Interpretation: inserting an extra lag $\theta$ rotates the Nyquist curve clockwise about the origin by $\theta$. Instability is reached when $\theta = PM$ at the unit-circle crossing.

#### Delay Margin

A pure delay $e^{-sT_d}$ has unit magnitude and phase $-\omega T_d$, so it reduces phase at $\omega_{gc}$ without changing gain there:

$$T_{d,max} = \frac{PM\,[\text{rad}]}{\omega_{gc}} = \frac{PM\,[\deg]\cdot \pi/180}{\omega_{gc}}$$

For loops with multiple gain crossovers, the delay margin is the minimum of $PM_i/\omega_{gc,i}$ over all crossovers.

#### Negative (Lower) Gain Margin

Some conditionally stable loops (for example, open-loop unstable plants stabilized by feedback) become unstable when gain is *reduced*. In that case there is a lower gain margin $GM_{low} = 1/\lvert L(j\omega_{pc,low})\rvert < 1$ at a phase crossover where $\lvert L\rvert>1$, and the loop must maintain gain above this bound.

---

### Reading Margins from Plots

#### Bode Plot

- **GM:** find $\omega_{pc}$ on the phase plot where the phase equals $-180^\circ$; the distance from the magnitude curve down to 0 dB at that frequency is the GM in dB.
- **PM:** find $\omega_{gc}$ on the magnitude plot where the curve crosses 0 dB; the distance of the phase curve above $-180^\circ$ at that frequency is the PM.

#### Nyquist Plot

- **GM:** the curve crosses the negative real axis at $-a$ with $0<a<1$; then $GM = 1/a$.
- **PM:** the angle between the negative real axis and the point where the curve crosses the unit circle.

#### Nichols Chart

The magnitude (dB) versus phase (deg) trajectory is plotted. PM is the horizontal distance from the $-180^\circ$ line at the 0 dB crossing; GM is the vertical distance from 0 dB at the $-180^\circ$ crossing.

(svg_diagram) The figure below shows the geometric meaning of both margins on a Nyquist plot.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 420" width="520" height="420" font-family="sans-serif" font-size="12">
<title>Geometric Meaning of Gain and Phase Margins (svg_diagram)</title>
<text x="260" y="22" text-anchor="middle" font-size="14" font-weight="bold">Gain and Phase Margins on a Nyquist Plot (svg_diagram)</text>
<line x1="40" y1="220" x2="500" y2="220" stroke="#444" stroke-width="1" />
<line x1="300" y1="40" x2="300" y2="400" stroke="#444" stroke-width="1" />
<text x="490" y="236" text-anchor="end">Re</text>
<text x="310" y="52">Im</text>
<circle cx="300" cy="220" r="90" fill="none" stroke="#888" stroke-dasharray="5,4" />
<text x="390" y="206" fill="#666">unit circle</text>
<circle cx="210" cy="220" r="4" fill="red" />
<text x="196" y="242" fill="red" text-anchor="middle">-1</text>
<path d="M 470 220 C 470 330, 340 380, 270 330 C 220 290, 190 250, 250 222" fill="none" stroke="#1f6feb" stroke-width="2.5" />
<circle cx="250" cy="222" r="4" fill="#1f6feb" />
<text x="256" y="208" fill="#1f6feb" font-size="11">crosses at -a, GM = 1/a</text>
<circle cx="274" cy="306" r="4" fill="#d97706" />
<text x="284" y="326" fill="#d97706" font-size="11">unit-circle crossing (PM)</text>
<line x1="300" y1="220" x2="274" y2="306" stroke="#d97706" stroke-dasharray="3,3" />
<path d="M 222 220 A 78 78 0 0 0 258 290" fill="none" stroke="#d97706" stroke-width="1.5" />
<text x="196" y="280" fill="#d97706" font-size="11">PM</text>
<text x="380" y="372" fill="#1f6feb">L(jω), ω: 0 → ∞</text>
<text x="40" y="410" fill="#555" font-size="11">Schematic, not to scale; mirror branch for ω &lt; 0 omitted.</text>
</svg>

---

### Analytical Computation

#### Procedure

1. Compute $\lvert L(j\omega)\rvert$ and $\angle L(j\omega)$ in closed form.
2. Solve $\lvert L(j\omega_{gc})\rvert = 1$ for $\omega_{gc}$ and evaluate $PM = 180^\circ + \angle L(j\omega_{gc})$.
3. Solve $\angle L(j\omega_{pc}) = -180^\circ$ for $\omega_{pc}$ and evaluate $GM = 1/\lvert L(j\omega_{pc})\rvert$.
4. Confirm closed-loop stability independently (Routh-Hurwitz or Nyquist) before interpreting the margins.

#### Worked Example: Third-Order Loop

$$L(s) = \frac{K}{(s+1)(s+2)(s+3)}$$

**Phase crossover.** Require $\arctan\omega + \arctan(\omega/2) + \arctan(\omega/3) = 180^\circ$. This is satisfied at $\omega_{pc} = \sqrt{11} \approx 3.317$ rad/s.

**Magnitude at phase crossover.**

$$\lvert L(j\omega_{pc})\rvert = \frac{K}{\sqrt{1+11}\,\sqrt{4+11}\,\sqrt{9+11}} = \frac{K}{\sqrt{12\cdot15\cdot20}} = \frac{K}{60}$$

**Gain margin.**

$$GM = \frac{60}{K}$$

For $K = 10$: $GM = 6$, i.e. $15.56$ dB. The closed loop is stable for $0<K<60$, which agrees with Routh-Hurwitz applied to $s^3+6s^2+11s+6+K$ (boundary: $6\cdot11 = 6+K$).

**Gain crossover for $K=10$.** Solve $\dfrac{10}{\sqrt{(1+\omega^2)(4+\omega^2)(9+\omega^2)}}=1$, i.e. $(1+\omega^2)(4+\omega^2)(9+\omega^2) = 100$. Letting $x=\omega^2$: $x^3+14x^2+49x+36=100$, so $x^3+14x^2+49x-64=0$, with root $x\approx 0.97$, giving $\omega_{gc}\approx 0.99$ rad/s [Inference: approximate value from hand iteration].

**Phase at crossover.**

$$\angle L = -\arctan(0.99)-\arctan(0.495)-\arctan(0.33)\approx -44.7^\circ-26.3^\circ-18.3^\circ = -89.3^\circ$$



$$PM \approx 180^\circ - 89.3^\circ = 90.7^\circ$$

**Delay margin.** $T_{d,max} \approx \dfrac{90.7\cdot\pi/180}{0.99}\approx 1.6$ s [Inference: approximate].

#### Worked Example: Integrator Plus Lag

$$L(s) = \frac{K}{s(\tau s+1)}$$

Phase is $-90^\circ-\arctan(\omega\tau)$, which approaches but never reaches $-180^\circ$, so there is no finite phase crossover and the gain margin is infinite. The phase margin is

$$PM = 90^\circ - \arctan(\omega_{gc}\tau) = \arctan\!\left(\frac{1}{\omega_{gc}\tau}\right)$$

with $\omega_{gc}$ solving $K=\omega\sqrt{1+\omega^2\tau^2}$. For $K=200$, $\tau=0.1$ (equivalently $200/(s(s+10))$ scaled): $\omega_{gc}\approx 12.6$ rad/s and $PM\approx 38^\circ$ [Inference: approximate].

---

### Relationship to Time-Domain Behavior

#### Second-Order Prototype

For the unity-feedback loop $L(s)=\dfrac{\omega_n^2}{s(s+2\zeta\omega_n)}$, the exact phase margin is

$$PM = \arctan\!\left(\frac{2\zeta}{\sqrt{\sqrt{1+4\zeta^4}-2\zeta^2}}\right)$$

and the gain crossover is

$$\omega_{gc} = \omega_n\sqrt{\sqrt{1+4\zeta^4}-2\zeta^2}$$

A widely used linear approximation, valid for roughly $PM \lesssim 60^\circ$, is

$$\zeta \approx \frac{PM\,[\deg]}{100}$$

Percent overshoot then follows from $\%OS = 100\,e^{-\pi\zeta/\sqrt{1-\zeta^2}}$.

| PM (deg) | Approx. $\zeta$ | Approx. overshoot |
| --- | --- | --- |
| 30 | 0.30 | ~37% |
| 45 | 0.45 | ~20% |
| 60 | 0.60 | ~9.5% |

#### Limits of the Approximation

- The $\zeta\approx PM/100$ rule is derived for a second-order prototype; it degrades for higher-order loops, loops with dominant delay, and loops with lightly damped modes.
- Closed-loop zeros (for example from a PI or PID controller) raise overshoot above the value predicted from $\zeta$ alone.
- Behavior may vary with plant order and the shape of $L(j\omega)$ near crossover.

---

### Margins and Sensitivity

GM and PM are point measurements. The sensitivity function $S = \dfrac{1}{1+L}$ captures the full distance of the Nyquist curve from $-1$.

$$M_s = \max_\omega \lvert S(j\omega)\rvert, \qquad \min_\omega \lvert 1+L(j\omega)\rvert = \frac{1}{M_s}$$

The quantity $1/M_s$ is the **vector margin** (or stability margin). It bounds both classical margins from below:

$$GM \ge \frac{M_s}{M_s-1}, \qquad PM \ge 2\arcsin\!\left(\frac{1}{2M_s}\right)$$

| $M_s$ | Guaranteed GM | Guaranteed PM |
| --- | --- | --- |
| 1.2 | 6.0 (15.6 dB) | 49.2° |
| 1.5 | 3.0 (9.5 dB) | 38.9° |
| 2.0 | 2.0 (6.0 dB) | 29.0° |

**Key Points**

- A loop can have healthy GM and PM yet a small vector margin if the Nyquist curve passes close to $-1$ between the two crossings. The reverse bounds above prevent this only in one direction: large $M_s$ does not violate the inequality, but small $M_s$ guarantees good margins.
- Typical industrial design targets are $M_s \in [1.2, 2.0]$.
- The complementary sensitivity peak $M_t = \max_\omega\lvert T(j\omega)\rvert$ gives a related bound for multiplicative-uncertainty robustness.

---

### Effects of Delay, Sampling, and Dynamics

#### Pure Time Delay

A delay $T_d$ subtracts $\omega T_d$ radians of phase and leaves gain unchanged. The new phase margin is

$$PM_{new} = PM - \omega_{gc}T_d\cdot\frac{180^\circ}{\pi}$$

The loop becomes unstable when $T_d \ge T_{d,max}$.

#### Digital Implementation

A sampled-data controller with sampling period $T_s$ contributes approximately $1.5\,T_s$ of effective delay (one sample for computation and half a sample for the zero-order hold), a common modeling approximation:

$$\Delta PM \approx -\omega_{gc}\cdot1.5\,T_s\cdot\frac{180^\circ}{\pi}$$

A rule of thumb is to sample at 20 to 30 times the desired closed-loop bandwidth to keep this loss small.

**Example.** With $\omega_{gc}=100$ rad/s and $T_s=1$ ms: $\Delta PM \approx 100\cdot0.0015\cdot57.3^\circ\approx 8.6^\circ$.

#### Right-Half-Plane Zeros

An RHP zero at $z$ adds phase lag without reducing gain, which caps achievable crossover. A common rule of thumb is $\omega_{gc}\lesssim z/2$ to retain adequate phase margin.

#### Actuator Saturation and Rate Limits

Margins are defined for the linearized loop. Saturation and rate limits effectively reduce the loop gain and add phase lag during large signals, so a loop with acceptable small-signal margins may still exhibit limit cycles or windup-induced instability. Describing-function analysis or simulation is needed to assess this.

---

### Computation with Software

#### Python (python-control)

```python
import numpy as np
import control as ct
import matplotlib.pyplot as plt

s = ct.tf("s")
L = 10 / ((s + 1) * (s + 2) * (s + 3))

gm, pm, wpc, wgc = ct.margin(L)
print(f"GM = {gm:.3f} ({20*np.log10(gm):.2f} dB) at {wpc:.3f} rad/s")
print(f"PM = {pm:.2f} deg at {wgc:.3f} rad/s")

# Delay margin
Td_max = np.deg2rad(pm) / wgc
print(f"Delay margin = {Td_max:.3f} s")

# Bode with margin annotations
ct.bode_plot(L, margins=True)
plt.show()
```

**Output**



```
GM = 6.000 (15.56 dB) at 3.317 rad/s
PM = 90.67 deg at 0.987 rad/s
Delay margin = 1.604 s
```

[Inference: exact printed values depend on library version and numerical solver; the analytical results above are authoritative for this example.]

#### Computing All Crossovers

For loops with multiple crossovers, `ct.margin` returns a single (typically the minimum) margin. To enumerate all crossovers, evaluate the frequency response on a dense grid:

```python
import numpy as np
import control as ct

s = ct.tf("s")
L = 5 * (s + 2) / (s * (s - 1) * (s + 10))  # example with an unstable open-loop pole

w = np.logspace(-3, 3, 200000)
mag, phase, _ = ct.frequency_response(L, w)
phase_deg = np.rad2deg(np.unwrap(phase))

# Gain crossovers: sign changes of (mag - 1)
gc_idx = np.where(np.diff(np.sign(mag - 1)))[0]
# Phase crossovers: sign changes of (phase + 180 mod 360)
pc_idx = np.where(np.diff(np.sign(((phase_deg + 180 + 180) % 360) - 180)))[0]

for i in gc_idx:
    pm = 180 + phase_deg[i]
    print(f"gain crossover {w[i]:.3f} rad/s, PM {pm:.1f} deg")
for i in pc_idx:
    gm_db = -20*np.log10(mag[i])
    print(f"phase crossover {w[i]:.3f} rad/s, GM {gm_db:.1f} dB")
```

[Inference: phase wrapping and unwrapping conventions vary across tools; verify crossovers visually on a Bode or Nyquist plot.]

#### MATLAB Equivalent

```matlab
L = tf(10, conv(conv([1 1],[1 2]),[1 3]));
[Gm, Pm, Wcg, Wcp] = margin(L);   % note: MATLAB returns Wcg = phase crossover freq,
                                  % Wcp = gain crossover freq
allmargin(L)                      % lists all crossovers and the delay margin
```

#### Empirical Measurement

When no model is available, margins are obtained from a measured open-loop frequency response:

1. Break the loop at a point where injection is safe (for example, between controller output and actuator) while keeping the plant regulated, or use closed-loop measurement of $S$ and $T$.
2. Inject a swept sine or chirp and estimate $L(j\omega)$ from the input-output spectra.
3. Check coherence $\gamma^2(\omega)$ to flag frequencies with poor data quality.
4. Locate $\omega_{gc}$ and $\omega_{pc}$ from the measured curve and read GM and PM.

---

### Design for Specified Margins

#### Margin-Driven Design Flow

```mermaid
flowchart TD
    A[Specify GM, PM, Ms, bandwidth, delay budget] --> B[Obtain plant G: model or measured FRF]
    B --> C[Plot open-loop Bode of C0*G]
    C --> D[Locate wgc and wpc, read GM and PM]
    D --> E{Specs met?}
    E -- Yes --> H[Check Ms and Nyquist plot]
    E -- No --> F{Which margin is short?}
    F -- PM short --> G1[Add lead or reduce crossover]
    F -- GM short --> G2[Add roll-off, notch, or reduce gain]
    F -- Both short --> G3[Lower crossover and add compensation]
    G1 --> D
    G2 --> D
    G3 --> D
    H --> I[Add sampling and network delay]
    I --> J[Re-verify margins with delay]
    J --> K[Deploy and validate on hardware]
```

#### Design Levers

| Goal | Action | Side Effect |
| --- | --- | --- |
| Increase PM | Lead compensator, derivative action, or reduce gain | Higher high-frequency gain and noise sensitivity |
| Increase GM | Lower loop gain, add roll-off or notch near $\omega_{pc}$ | Lower bandwidth |
| Reduce steady-state error | Lag compensator or integral action | Phase lag near crossover if placed too high |
| Tolerate more delay | Reduce $\omega_{gc}$ or raise PM | Slower response |

#### Lead Compensator for a Phase Margin Target

For a lead $C(s)=\dfrac{1+\alpha Ts}{1+Ts}$, $\alpha>1$, the maximum phase lead occurs at $\omega_m = \dfrac{1}{T\sqrt{\alpha}}$ and equals

$$\phi_{max}=\arcsin\!\left(\frac{\alpha-1}{\alpha+1}\right)\quad\Longleftrightarrow\quad\alpha=\frac{1+\sin\phi_{max}}{1-\sin\phi_{max}}$$

**Example.** Plant $G(s)=\dfrac{200}{s(s+10)}$ has $PM\approx38^\circ$ at $\omega_{gc}\approx12.6$ rad/s [Inference: approximate]. To reach $PM\ge50^\circ$:

1. Required lead: $50^\circ-38^\circ=12^\circ$, plus about $8^\circ$ to cover crossover shift, so $\phi_{max}\approx20^\circ$.
2. $\alpha=\dfrac{1+\sin20^\circ}{1-\sin20^\circ}\approx2.04$.
3. The lead raises gain by $\sqrt{\alpha}$ at $\omega_m$, so scale the controller by $1/\sqrt{\alpha}$ and set $\omega_m$ near the shifted crossover (about 14 rad/s), then iterate.

```python
import numpy as np
import control as ct

s = ct.tf("s")
G = 200 / (s * (s + 10))

alpha = 2.04
wm = 14.0
T = 1 / (wm * np.sqrt(alpha))
C = (1 / np.sqrt(alpha)) * (1 + alpha * T * s) / (1 + T * s)

gm, pm, wpc, wgc = ct.margin(C * G)
print(f"PM = {pm:.1f} deg at {wgc:.1f} rad/s")
```

[Inference: the final margins depend on iteration of $\omega_m$ and may differ from the target; confirm with a plot.]

---

### Limitations and Common Pitfalls

- **Conditionally stable loops:** multiple crossovers mean a single GM or PM can mislead; check the Nyquist plot and report the minimum over all crossovers, including lower gain margins.
- **Open-loop unstable plants:** margins are valid only if the Nyquist encirclement condition is satisfied; the sign convention for "gain margin" differs (the loop may need *more* gain, not less).
- **Margins do not guarantee robustness to simultaneous gain and phase errors.** The Nyquist curve can pass close to $-1$ while each classical margin looks acceptable; use $M_s$ or the vector margin.
- **Infinite margins are not unconditional safety.** A loop with $GM=\infty$ (for example, $L=K/(s(\tau s+1))$) still fails under sufficient added delay.
- **Linear-model validity:** margins describe the linearized loop at one operating point. Nonlinearity, saturation, and plant variation can invalidate them.
- **Neglected dynamics:** unmodeled high-frequency modes (structural resonances, actuator bandwidth) can create additional crossovers.
- **Inconsistent tool conventions:** MATLAB's `margin` returns the phase-crossover frequency in the gain-margin slot (`Wcg`) and the gain-crossover frequency in the phase-margin slot (`Wcp`), while python-control's `margin` returns `(gm, pm, wpc, wgc)`; check the documentation for the library version in use.
- **Loop-breaking location matters:** margins depend on where the loop is broken. In multi-loop CPS systems, evaluate margins at each plant input and output, and consider simultaneous (loop-at-a-time versus multi-loop) analysis.

---

### Practical Guidance for CPS and Industry 4.0

| Application | Typical Target | Notes |
| --- | --- | --- |
| Servo/motion axes | PM 45°–60°, GM $\ge$ 6–10 dB | Include structural resonances and encoder delay |
| Process control (temperature, flow) | PM 45°–60°, GM $\ge$ 6 dB | Dominated by dead time; delay margin is the key figure |
| Power converters | PM $\ge$ 45°, GM $\ge$ 10 dB | Account for switching and PWM delay |
| Networked/remote control | Delay margin $>$ worst-case latency plus jitter | Budget conservatively for time-varying delay |
| Safety-critical loops | Larger margins (for example PM $\ge$ 60°, GM $\ge$ 10 dB) | Often mandated by internal or industry standards |

**Checklist**

1. Verify nominal closed-loop stability before computing margins.
2. Report GM, PM, $\omega_{gc}$, $\omega_{pc}$, delay margin, and $M_s$ together.
3. Re-verify after discretization, adding filter dynamics, and inserting measured network latency.
4. Evaluate margins at several operating points (load, temperature, payload) for plants with gain or dynamics that vary.
5. Confirm with a measured frequency response on the commissioned hardware.

---

### Conclusion

Gain and phase margins distill the Nyquist stability criterion into two intuitive numbers: how much extra gain, and how much extra phase lag, a stable loop can tolerate. Together with the delay margin and the sensitivity peak $M_s$, they provide a practical robustness specification for controllers in CPS and Industry 4.0, where sampling, network latency, actuator limits, and plant variation continually erode stability. Margins are necessary design metrics but not sufficient guarantees; they should be complemented by Nyquist or sensitivity analysis and validated on the physical system.

**Related Topics**

- Nichols charts and M-circles/N-circles
- Vector margin and sensitivity-peak design (mixed-sensitivity $H_\infty$)
- Structured singular value ($\mu$) analysis for multivariable margins
- Smith predictor and delay-compensation strategies
- Time-delay systems and Padé approximations
- Describing-function analysis for saturation-induced limit cycles
- Disk margins and multi-loop robustness
- Frequency-response identification and coherence analysis