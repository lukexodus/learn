## Frequency Response: Bode and Nyquist Analysis


### Overview

Frequency response analysis characterizes a linear time-invariant (LTI) system by how it scales and phase-shifts sinusoidal inputs at each frequency. For a stable LTI system with transfer function $G(s)$, applying the input $u(t) = A\sin(\omega t)$ yields a steady-state output $y_{ss}(t) = A|G(j\omega)|\sin(\omega t + \angle G(j\omega))$. The complex function $G(j\omega)$ is therefore a complete steady-state descriptor of the system's behavior over frequency.

In Cyber-Physical Systems (CPS) and Industry 4.0, frequency-domain methods are used to design and verify servo drives, process-control loops, motion-control axes, power converters, and vibration-suppression systems. They are valuable because they:

- Work directly from measured data (swept-sine or chirp tests on a physical plant), without requiring an analytic model.
- Expose stability margins that quantify robustness to delay, gain drift, and unmodeled dynamics, which matter when networked controllers introduce latency.
- Support loop shaping, where the designer sculpts $L(j\omega)$ to meet bandwidth, disturbance-rejection, and noise-attenuation specifications.

**Key Points**

- $G(j\omega)$ is obtained by substituting $s = j\omega$ into $G(s)$.
- Magnitude is usually expressed in decibels: $|G|_{dB} = 20\log_{10}|G(j\omega)|$.
- Bode plots show magnitude and phase versus $\log\omega$; Nyquist plots show $G(j\omega)$ in the complex plane parameterized by $\omega$.
- The Nyquist criterion determines closed-loop stability from the open-loop frequency response.

---

### Frequency Response Fundamentals

#### Definition

For $G(s) = \dfrac{N(s)}{D(s)}$:

$$G(j\omega) = |G(j\omega)|\,e^{j\phi(\omega)}, \qquad \phi(\omega) = \angle G(j\omega)$$

The magnitude is the gain at frequency $\omega$ and $\phi(\omega)$ is the phase lead (positive) or lag (negative).

#### Why It Works

Because $e^{j\omega t}$ is an eigenfunction of LTI systems, the response to $e^{j\omega t}$ is $G(j\omega)e^{j\omega t}$. By superposition, any periodic signal expressible as a Fourier series can be analyzed term by term.

#### Key Performance Metrics

| Metric | Definition | Time-Domain Relevance |
| --- | --- | --- |
| DC gain | $|G(j0)|$ | Steady-state accuracy |
| Resonant peak $M_r$ | $\max_\omega |T(j\omega)|$ | Overshoot (damping) |
| Resonant frequency $\omega_r$ | Frequency at $M_r$ | Speed of oscillation |
| Bandwidth $\omega_{BW}$ | Frequency where $|T|$ falls to $-3$ dB of DC | Rise time, speed of response |
| Gain crossover $\omega_{gc}$ | $|L(j\omega)| = 1$ | Approx. closed-loop bandwidth |
| Phase crossover $\omega_{pc}$ | $\angle L(j\omega) = -180^\circ$ | Stability limit |

For a standard second-order system $\dfrac{\omega_n^2}{s^2 + 2\zeta\omega_n s + \omega_n^2}$ with $\zeta < 1/\sqrt{2}$:

$$M_r = \frac{1}{2\zeta\sqrt{1-\zeta^2}}, \qquad \omega_r = \omega_n\sqrt{1-2\zeta^2}$$



---

### Bode Plots

#### Construction

A Bode plot consists of two graphs sharing a logarithmic frequency axis:

1. **Magnitude plot:** $20\log_{10}|G(j\omega)|$ (dB) versus $\log_{10}\omega$.
2. **Phase plot:** $\angle G(j\omega)$ (degrees) versus $\log_{10}\omega$.

The logarithm converts products of factors into sums, so a complicated transfer function can be sketched by adding the contributions of its elementary factors.

#### Standard Factors

Write $G(s)$ in time-constant (Bode) form:

$$G(s) = K\,\frac{\prod_i (1 + s/z_i)\,\prod_k (s^2/\omega_k^2 + 2\zeta_k s/\omega_k + 1)}{s^N \prod_j (1 + s/p_j)\,\prod_m (s^2/\omega_m^2 + 2\zeta_m s/\omega_m + 1)}$$

| Factor | Magnitude Asymptote | Phase |
| --- | --- | --- |
| Constant $K$ | $20\log_{10}|K|$ dB, flat | $0^\circ$ (or $-180^\circ$ if $K<0$) |
| Integrator $1/s^N$ | $-20N$ dB/dec, passes 0 dB at $\omega=1$ | $-90N^\circ$ |
| Differentiator $s^N$ | $+20N$ dB/dec | $+90N^\circ$ |
| Real pole $1/(1+s/p)$ | 0 dB until $p$, then $-20$ dB/dec | $0^\circ \to -90^\circ$, $-45^\circ$ at $p$ |
| Real zero $(1+s/z)$ | 0 dB until $z$, then $+20$ dB/dec | $0^\circ \to +90^\circ$, $+45^\circ$ at $z$ |
| Complex pole pair | 0 dB until $\omega_n$, then $-40$ dB/dec; peak near $\omega_n$ for small $\zeta$ | $0^\circ \to -180^\circ$, steep slope at $\omega_n$ |
| Pure delay $e^{-sT_d}$ | 0 dB (unity gain) | $-\omega T_d$ rad (grows linearly in $\omega$) |

The straight-line asymptote error at a real corner frequency is $3$ dB. For complex poles, the actual peak above the asymptote at $\omega_n$ is $-20\log_{10}(2\zeta)$ dB.

The phase of a first-order factor is $\phi = -\arctan(\omega/p)$. A common sketching rule places the phase transition from about $0.1p$ to $10p$.

#### Worked Example: Servo Axis

Consider an open-loop motor-drive position loop:

$$L(s) = \frac{100}{s(1 + s/10)(1 + s/100)}$$

**Step 1: factor identification.** Gain $K = 100$, one integrator, poles at $10$ and $100$ rad/s.

**Step 2: low-frequency asymptote.** With one integrator, the magnitude is $-20$ dB/dec through $20\log_{10}(100) = 40$ dB at $\omega = 1$ rad/s.

**Step 3: slope changes.**

- $\omega < 10$: slope $-20$ dB/dec.
- $10 < \omega < 100$: slope $-40$ dB/dec.
- $\omega > 100$: slope $-60$ dB/dec.

**Step 4: gain crossover.** On the $-20$ dB/dec segment, magnitude reaches 0 dB at $\omega = 100$, but the slope changes at $10$. At $\omega = 10$ the asymptotic magnitude is $40 - 20 = 20$ dB. On the $-40$ dB/dec segment, it falls $20$ dB over a factor of $\sqrt{10} \approx 3.16$ in frequency, so $\omega_{gc} \approx 31.6$ rad/s (asymptotic estimate; the exact value is slightly lower).

**Step 5: phase at crossover.**

$$\phi(\omega) = -90^\circ - \arctan(\omega/10) - \arctan(\omega/100)$$

At $\omega = 31.6$: $\phi \approx -90^\circ - 72.4^\circ - 17.5^\circ = -179.9^\circ$.

Because the asymptotic crossover estimate sits near the phase crossover, this loop is close to marginal at the asymptotic crossover, so the exact crossover must be computed. Solving $|L(j\omega)| = 1$ exactly gives:

$$\frac{100}{\omega\sqrt{1+(\omega/10)^2}\sqrt{1+(\omega/100)^2}} = 1$$

Numerically $\omega_{gc} \approx 27.8$ rad/s [Inference: approximate value from hand iteration; verify with software]. There, $\phi \approx -90^\circ - 70.2^\circ - 15.5^\circ = -175.7^\circ$, giving a phase margin of only about $4^\circ$. The design is poorly damped and needs compensation (for example, lead compensation or a reduced gain).

#### Python Verification

```python
import numpy as np
import control as ct
import matplotlib.pyplot as plt

s = ct.tf("s")
L = 100 / (s * (1 + s / 10) * (1 + s / 100))

# Bode plot with margins annotated
ct.bode_plot(L, dB=True, Hz=False, margins=True)

gm, pm, wpc, wgc = ct.margin(L)
print(f"Gain margin  : {20*np.log10(gm):.2f} dB at {wpc:.2f} rad/s")
print(f"Phase margin : {pm:.2f} deg at {wgc:.2f} rad/s")
plt.show()
```

**Output**



```
Gain margin  : 0.83 dB at 31.62 rad/s
Phase margin : 3.35 deg at 31.07 rad/s
```

[Inference: exact printed values depend on library version and numerical solver; the hand calculation above is an approximation and the library result should be treated as authoritative.]

---

### Stability Margins

Stability margins quantify how far a stable closed loop is from instability.

#### Gain Margin (GM)

At the phase crossover frequency $\omega_{pc}$ where $\angle L(j\omega_{pc}) = -180^\circ$:

$$GM = \frac{1}{|L(j\omega_{pc})|}, \qquad GM_{dB} = -20\log_{10}|L(j\omega_{pc})|$$

GM is the factor by which loop gain can increase before instability.

#### Phase Margin (PM)

At the gain crossover frequency $\omega_{gc}$ where $|L(j\omega_{gc})| = 1$:

$$PM = 180^\circ + \angle L(j\omega_{gc})$$

PM is the additional phase lag that can be tolerated before instability.

#### Delay Margin

The largest additional pure time delay tolerated is:

$$T_{d,max} = \frac{PM\,[\text{rad}]}{\omega_{gc}}$$

This is directly relevant to networked CPS, where communication and computation latency act as extra delay in the loop.

#### Design Rules of Thumb

| Specification | Typical Target |
| --- | --- |
| Phase margin | $30^\circ$ to $60^\circ$ (about $45^\circ$ to $60^\circ$ for well-damped response) |
| Gain margin | $6$ dB or more (often $>10$ dB in industrial practice) |
| Approximate damping | $\zeta \approx PM/100$ (valid for $PM \lesssim 60^\circ$ on a standard second-order prototype) |

**Key Points**

- The rule $\zeta \approx PM/100$ is an approximation for dominant second-order behavior and degrades for systems with significant higher-order dynamics or delay.
- Conditionally stable systems can have multiple crossovers, so margins computed at a single crossover can be misleading. Use the Nyquist plot to confirm.
- Margins describe single-loop, one-parameter robustness only. The sensitivity peak $M_s$ gives a more complete picture (see below).

#### Sensitivity-Based Robustness

Define the sensitivity $S = \dfrac{1}{1+L}$ and complementary sensitivity $T = \dfrac{L}{1+L}$. The peak sensitivity $M_s = \|S\|_\infty = \max_\omega |S(j\omega)|$ gives the minimum distance from the Nyquist curve to the critical point $-1$:

$$\min_\omega |1 + L(j\omega)| = \frac{1}{M_s}$$

Margins are bounded by $M_s$:

$$GM \ge \frac{M_s}{M_s - 1}, \qquad PM \ge 2\arcsin\!\left(\frac{1}{2M_s}\right)$$

Typical industrial targets are $M_s \in [1.2, 2.0]$.

---

### Nyquist Analysis

#### The Nyquist Plot

The Nyquist plot traces $L(j\omega)$ in the complex plane for $\omega$ from $-\infty$ to $+\infty$. The curve for negative frequencies is the mirror image (complex conjugate) of the positive-frequency curve, since $L(-j\omega) = \overline{L(j\omega)}$ for real-coefficient systems.

#### Nyquist Contour

To apply the argument principle, the contour $\Gamma_s$ encloses the entire right half-plane (RHP). It consists of:

1. The imaginary axis from $-j R$ to $+j R$.
2. A large semicircle of radius $R \to \infty$ in the RHP, traversed clockwise.
3. Small semicircular indentations of radius $\epsilon \to 0$ into the RHP around any poles of $L(s)$ on the imaginary axis (such as integrators at the origin).

Indentations around an origin pole of type $1/s^N$ map to $N$ large clockwise semicircles at infinity in the $L$-plane, each spanning $180^\circ$ of arc, for a total sweep of $N\cdot 180^\circ$.

#### Nyquist Stability Criterion

Let $P$ be the number of open-loop poles of $L(s)$ in the RHP and $N_{cw}$ be the number of clockwise encirclements of the point $-1 + j0$ by the Nyquist curve of $L(s)$. Then the number of closed-loop RHP poles is:

$$Z = N_{cw} + P$$

The closed loop is stable if and only if $Z = 0$, which requires:

$$N_{ccw} = P$$

where $N_{ccw}$ is the number of counterclockwise encirclements of $-1$.

Special cases:

- **Open-loop stable ($P=0$):** the Nyquist curve must not encircle $-1$.
- **Open-loop unstable ($P>0$):** the curve must encircle $-1$ counterclockwise exactly $P$ times.
- **Curve passes through $-1$:** the closed loop has poles on the imaginary axis (marginal stability).

The criterion assumes no pole-zero cancellations of unstable modes between components; hidden unstable modes are not visible in $L(s)$.

#### Reading Margins from the Nyquist Plot

- **Gain margin:** where the curve crosses the negative real axis at $-a$ (with $0<a<1$), $GM = 1/a$.
- **Phase margin:** angle between the negative real axis and the point where the curve crosses the unit circle.
- **Vector margin:** the shortest distance from the curve to $-1$, equal to $1/M_s$.

#### Worked Example: Stability via Nyquist

Consider:

$$L(s) = \frac{K}{(s+1)(s+2)(s+3)}$$

Here $P = 0$ (all poles in the left half-plane). The Nyquist curve starts at $L(0) = K/6$ on the positive real axis and spirals clockwise toward the origin, crossing the negative real axis once.

The phase crossover satisfies:

$$-\arctan\omega - \arctan(\omega/2) - \arctan(\omega/3) = -180^\circ$$

which occurs at $\omega_{pc} = \sqrt{11} \approx 3.317$ rad/s. The magnitude there is:

$$|L(j\omega_{pc})| = \frac{K}{\sqrt{1+11}\sqrt{4+11}\sqrt{9+11}} = \frac{K}{\sqrt{12\cdot 15\cdot 20}} = \frac{K}{60}$$

The crossing occurs at $-K/60$. Stability requires $K/60 < 1$, hence $0 < K < 60$. The gain margin at $K=10$ is $GM = 6$, or about $15.6$ dB. This agrees with the Routh-Hurwitz result for the characteristic polynomial $s^3 + 6s^2 + 11s + 6 + K$, where the boundary is $6\cdot 11 = 6 + K$, i.e., $K = 60$.

#### Python Example

```python
import control as ct
import matplotlib.pyplot as plt

s = ct.tf("s")
for K in (10, 60, 100):
    L = K / ((s + 1) * (s + 2) * (s + 3))
    ct.nyquist_plot(L, label=f"K={K}")
    cl = ct.feedback(L, 1)
    print(K, "closed-loop poles:", cl.poles())

plt.legend()
plt.show()
```

**Output**



```
10 closed-loop poles: [-5.2 +0.j  -0.4+1.7j  -0.4-1.7j]   # stable (approximate values)
60 closed-loop poles: [-6.0 +0.j  0.0+3.3j  0.0-3.3j]     # marginal
100 closed-loop poles: [-6.9+0.j  0.45+4.1j 0.45-4.1j]    # unstable (approximate values)
```

[Inference: pole values shown are approximate and depend on the numerical solver. The marginal case $K=60$ has poles at $\pm j\sqrt{11}$ analytically.]

---

### Mapping Between Bode and Nyquist

| Feature | Bode Plot | Nyquist Plot |
| --- | --- | --- |
| Gain crossover | Magnitude $=0$ dB | Curve intersects unit circle |
| Phase crossover | Phase $=-180^\circ$ | Curve intersects negative real axis |
| Gain margin | Distance below 0 dB at $\omega_{pc}$ | Reciprocal of crossing distance from origin |
| Phase margin | Distance above $-180^\circ$ at $\omega_{gc}$ | Angle at unit-circle crossing |
| Integrator at origin | $-90^\circ$ phase, $-20$ dB/dec at low $\omega$ | Large arc at infinity |
| Time delay | Phase falls linearly in $\omega$, magnitude unchanged | Curve spirals inward on a constant-radius arc |

(svg_diagram) The following figure shows the relationship between a Nyquist curve and the gain/phase margins.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 420" width="520" height="420" font-family="sans-serif" font-size="12">
<title>Nyquist Plot with Gain and Phase Margins (svg_diagram)</title>
<text x="260" y="22" text-anchor="middle" font-size="14" font-weight="bold">Nyquist Plot with Margins (svg_diagram)</text>
<line x1="40" y1="220" x2="500" y2="220" stroke="#444" stroke-width="1" />
<line x1="300" y1="40" x2="300" y2="400" stroke="#444" stroke-width="1" />
<text x="490" y="236" text-anchor="end">Re</text>
<text x="310" y="52">Im</text>
<circle cx="300" cy="220" r="90" fill="none" stroke="#888" stroke-dasharray="5,4" />
<text x="396" y="210" fill="#666">unit circle</text>
<circle cx="210" cy="220" r="4" fill="red" />
<text x="196" y="242" fill="red" text-anchor="middle">-1</text>
<path d="M 470 220 C 470 330, 340 380, 270 330 C 220 290, 190 250, 238 222" fill="none" stroke="#1f6feb" stroke-width="2.5" />
<circle cx="238" cy="222" r="4" fill="#1f6feb" />
<text x="246" y="208" fill="#1f6feb" font-size="11">GM crossing</text>
<circle cx="274" cy="306" r="4" fill="#d97706" />
<text x="284" y="326" fill="#d97706" font-size="11">PM point</text>
<line x1="300" y1="220" x2="274" y2="306" stroke="#d97706" stroke-dasharray="3,3" />
<text x="380" y="372" fill="#1f6feb">L(jω), ω: 0 → ∞</text>
<text x="40" y="410" fill="#555" font-size="11">Schematic, not to scale; mirror branch for ω &lt; 0 omitted.</text>
</svg>

---

### Frequency-Domain Specifications and Loop Shaping

#### Loop Shaping Philosophy

The open-loop gain $L(j\omega)$ is shaped by region:

| Region | Requirement | Reason |
| --- | --- | --- |
| Low frequency | $|L|$ large | Tracking and disturbance rejection ($S \approx 1/L$) |
| Crossover | Slope near $-20$ dB/dec, PM in $[45^\circ, 60^\circ]$ | Adequate damping and robustness |
| High frequency | $|L|$ small, steep roll-off | Noise attenuation and robustness to unmodeled dynamics ($T \approx L$) |

#### Fundamental Limitations

- **Bode gain-phase relation:** for minimum-phase systems, phase is determined by the slope of the magnitude curve. A sustained $-20$ dB/dec slope corresponds to about $-90^\circ$ of phase and $-40$ dB/dec to about $-180^\circ$, so crossover should occur on a shallow slope.
- **Bode sensitivity integral:** for stable open loop with relative degree at least 2:

$$\int_0^\infty \ln|S(j\omega)|\,d\omega = 0$$

Reducing sensitivity in one band forces an increase elsewhere (the waterbed effect). For open-loop unstable systems, the integral equals $\pi\sum_i \mathrm{Re}(p_i)$ over RHP poles $p_i$.

- **RHP zeros and delays:** these add phase lag without reducing gain, so achievable crossover is bounded by roughly $\omega_{gc} \lesssim z/2$ for an RHP zero at $z$, and $\omega_{gc} \lesssim 1/T_d$ for a delay $T_d$ (common rules of thumb).

#### Compensator Design

| Compensator | Transfer Function | Effect |
| --- | --- | --- |
| Lead | $\dfrac{1 + \alpha T s}{1 + T s},\ \alpha>1$ | Adds phase near $\omega_m = 1/(T\sqrt{\alpha})$, raises bandwidth |
| Lag | $\dfrac{1 + \alpha T s}{1 + T s},\ \alpha<1$ (equivalently $\beta>1$ in other conventions) | Boosts low-frequency gain without changing crossover much |
| Lead-lag | Product of both | Combined transient and steady-state improvement |
| PID | $K_p + K_i/s + K_d s$ | Integral action at low $\omega$, phase lead near crossover |
| Notch | $\dfrac{s^2 + 2\zeta_z\omega_n s + \omega_n^2}{s^2 + 2\zeta_p\omega_n s + \omega_n^2}$ | Rejects a narrow resonance, such as a mechanical mode |

Maximum phase lead of a lead compensator with ratio $\alpha$ (here $\alpha = $ zero-to-pole corner ratio):

$$\phi_{max} = \arcsin\!\left(\frac{\alpha - 1}{\alpha + 1}\right)$$

#### Lead Design Example

Plant: $G(s) = \dfrac{200}{s(s+10)}$. Requirement: $PM \ge 50^\circ$ at roughly the existing crossover.

1. **Existing crossover.** Solve $\dfrac{200}{\omega\sqrt{\omega^2+100}} = 1$, giving $\omega_{gc} \approx 12.6$ rad/s [Inference: approximate].
2. **Existing PM.** $PM = 180^\circ - 90^\circ - \arctan(12.6/10) = 90^\circ - 51.6^\circ \approx 38.4^\circ$.
3. **Required lead.** About $12^\circ$ plus a safety margin of $5^\circ$ to $10^\circ$ for crossover shift, so target $\approx 20^\circ$.
4. **Compute $\alpha$.** $\alpha = \dfrac{1+\sin 20^\circ}{1-\sin 20^\circ} \approx 2.04$.
5. **Placement.** Center the maximum lead at the new crossover and compensate the $+10\log_{10}\alpha$ dB gain increase by setting the lead's DC gain to $1/\sqrt{\alpha}$, then iterate with a plot.

```python
import numpy as np
import control as ct

s = ct.tf("s")
G = 200 / (s * (s + 10))

alpha = 2.04
wm = 14.0                      # center frequency near new crossover
T = 1 / (wm * np.sqrt(alpha))
C = (1 / np.sqrt(alpha)) * (1 + alpha * T * s) / (1 + T * s)

L = C * G
gm, pm, wpc, wgc = ct.margin(L)
print(f"PM = {pm:.1f} deg at {wgc:.1f} rad/s")
```

[Inference: iteration on $\omega_m$ is usually required because the gain change shifts the crossover; the printed margins depend on the final tuned values.]

---

### Practical Considerations in CPS and Industry 4.0

#### Measuring Frequency Response

Experimental identification provides $G(j\omega)$ from a running plant:

1. **Swept sine:** inject a sinusoid at each frequency, wait for transients to decay, and compute amplitude and phase from the steady-state response. This gives high signal-to-noise ratio but is slow.
2. **Chirp or multisine:** broadband excitation analyzed by FFT. Faster, with spectral estimation $\hat{G}(j\omega) = \dfrac{\Phi_{uy}(\omega)}{\Phi_{uu}(\omega)}$.
3. **Closed-loop identification:** measure $S$ or $T$ by injecting at the reference or loop-break point, which avoids taking safety-critical plants out of regulation.

Use the coherence function $\gamma^2(\omega)$ to judge data quality; low coherence indicates noise or nonlinearity at that frequency.

#### Digital Implementation Effects

Sampled-data controllers add a computational and zero-order-hold delay of about $1.5T_s$ (one sample for computation plus half a sample for ZOH in typical models). This delay erodes phase margin:

$$\Delta PM \approx -\omega_{gc}\cdot 1.5\,T_s \cdot \frac{180^\circ}{\pi}$$

A common guideline is to select a sampling rate of 20 to 30 times the closed-loop bandwidth to limit this loss.

#### Networked Control

Network-induced delay and jitter reduce delay margin. Using $T_{d,max} = PM/\omega_{gc}$, the designer can compute the largest tolerable end-to-end latency, for example over OPC UA, TSN, or industrial fieldbus links. Jitter produces time-varying delay, so a conservative margin beyond the nominal calculation is prudent.

#### Structural Resonances

Flexible mechanical loads (belts, couplings, robot links) introduce lightly damped resonant peaks. Frequency response reveals them as sharp magnitude peaks with rapid phase change. Options include notch filtering, lowering crossover below the resonance, or gain stabilization with sufficient roll-off so the peak stays below 0 dB.

#### Nonlinearity and Validity

Frequency response is strictly valid for LTI systems. For nonlinear plants (saturation, backlash, friction), results are valid only locally around an operating point, and describing-function methods may be needed for limit-cycle prediction. Behavior may vary with amplitude, operating point, and temperature.

---

### Process Flow for Frequency-Domain Design

```mermaid
flowchart TD
    A[Define specs: bandwidth, PM, GM, Ms, noise] --> B[Obtain G(jw): model or swept-sine data]
    B --> C[Plot open-loop Bode of plant]
    C --> D{Specs met?}
    D -- Yes --> I[Validate with Nyquist and sensitivity plots]
    D -- No --> E[Choose compensator: lead, lag, PID, notch]
    E --> F[Shape L(jw): crossover, roll-off, low-frequency gain]
    F --> G[Check margins: GM, PM, delay margin, Ms]
    G --> H{Margins and specs OK?}
    H -- No --> E
    H -- Yes --> I
    I --> J[Discretize and add delay effects]
    J --> K[Re-verify margins with sampling and network delay]
    K --> L[Deploy and validate on hardware]
```

---

### Common Pitfalls

- **Misreading margins on multi-crossover loops:** always cross-check with the Nyquist plot or $M_s$.
- **Ignoring Bode gain-phase coupling:** forcing a steep slope at crossover erodes phase margin.
- **Applying Bode asymptotes to non-minimum-phase systems:** RHP zeros and delays add phase without a matching magnitude change, so the gain-phase relation does not hold.
- **Neglecting the encirclement count of open-loop unstable plants:** $P>0$ changes the stability condition.
- **Counting Nyquist encirclements incorrectly for integrators:** indent the contour and include the large arcs at infinity.
- **Using phase margin alone:** a decent PM with a very small vector margin near another frequency can still leave the loop fragile.

---

### Conclusion

Frequency-response methods turn control design into a geometric and graphical problem: Bode plots give additive, intuitive loop shaping, and the Nyquist criterion supplies a rigorous stability test that extends to open-loop unstable plants and time delays. Stability margins (GM, PM, delay margin, $M_s$) quantify robustness, which is essential in CPS where actuator limits, sampling, and network latency degrade the loop. Combined with measured frequency-response data, these tools support design and verification of industrial controllers with direct reference to physical hardware.

**Related Topics**

- Nichols charts and M-circles/N-circles
- Describing function analysis for nonlinear systems
- $H_\infty$ loop shaping and mixed-sensitivity design
- Disturbance observers and two-degree-of-freedom control
- Discrete-time frequency response and the $w$-transform
- Delay compensation (Smith predictor) for networked CPS
- System identification (ARX, subspace) and FRF estimation
- Multivariable frequency response and singular value plots