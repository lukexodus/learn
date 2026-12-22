## Frequency Response and Bode Analysis


### Overview

The **frequency response** of a linear time-invariant (LTI) system describes how the system scales and delays sinusoidal inputs of each frequency in steady state. An LTI system is one that obeys superposition and whose behavior does not change with time. Its **transfer function** $G(s)$ is the ratio of output to input in the Laplace domain with zero initial conditions, and its frequency response is $G(j\omega)$, the transfer function evaluated on the imaginary axis. A **Bode plot** displays this complex function as two graphs against a logarithmic frequency axis: magnitude in decibels and phase in degrees.

In robotics and automation, Bode analysis is the main tool for judging and shaping feedback loops. Motor current loops, joint velocity and position loops, vibration suppression for flexible structures, and sensor filters are all routinely specified by bandwidth, resonance, and stability margins read from Bode plots. Bode plots are also the natural way to present **measured** frequency responses from hardware, because they need no model.

**Key Points**

- For a stable LTI system driven by $u(t)=A\sin(\omega t)$, the steady-state output is $y(t)=A\lvert G(j\omega)\rvert\sin(\omega t+\angle G(j\omega))$. The frequency is unchanged, and only amplitude and phase change.
- Logarithmic axes turn products of factors into sums. A Bode plot of a rational transfer function is therefore the sum of simple building blocks: gains, integrators, real poles and zeros, complex pairs, and delays.
- Straight-line asymptotes give a fast, accurate sketch. Each real pole bends the magnitude slope by $-20$ dB/decade, and each real left-half-plane zero bends it by $+20$ dB/decade.
- Phase matters as much as magnitude for feedback stability. **Gain margin** and **phase margin** measure the distance of the open-loop response from the critical point $-1$.
- Pure time delay has unit magnitude and linearly growing phase lag. Sampling, computation, communication, and zero-order-hold effects all appear as added delay in a digital loop.
- For minimum-phase systems (no right-half-plane zeros or delay), magnitude and phase are tied together. For non-minimum-phase systems, the extra phase lag sets fundamental limits on achievable bandwidth.
- Margins are local, single-loop robustness indicators. They do not guarantee robustness to simultaneous gain and phase variation, and they are meaningful only for the linearized model.
- Frequency response can be measured directly by sine sweeps or broadband excitation. Closed-loop operation, noise location, and nonlinearity affect how the data must be interpreted.

### Foundations

#### Transfer Function and Sinusoidal Steady State

For an LTI system with impulse response $h(t)$, the transfer function is the Laplace transform $G(s)=\int_0^\infty h(t)e^{-st}dt$. Complex exponentials are **eigenfunctions** of LTI systems: if $u(t)=e^{j\omega t}$, then the steady-state output is $y(t)=G(j\omega)e^{j\omega t}$. For a real input $u(t)=A\sin(\omega t+\theta)$ and a stable system (all poles in the open left half-plane), the output after transients decay is

$$y_{ss}(t)=A\,\lvert G(j\omega)\rvert\,\sin\!\big(\omega t+\theta+\phi(\omega)\big),\qquad \phi(\omega)=\angle G(j\omega)$$

For an unstable system the transfer function can still be evaluated on the imaginary axis, but the output does not settle to a sinusoid, so the frequency-response interpretation applies only to the algebraic function. Frequency-response methods then rely on Nyquist-type arguments rather than direct measurement.

#### Units and Logarithmic Scales

| Quantity | Definition | Note |
| --- | --- | --- |
| Magnitude in decibels | $20\log_{10}\lvert G(j\omega)\rvert$ | Uses 20 because magnitude is an amplitude ratio. Power ratios use 10 |
| Decade | Factor of 10 in frequency | A $-20$ dB/decade slope means $\lvert G\rvert\propto\omega^{-1}$ |
| Octave | Factor of 2 in frequency | $-20$ dB/decade equals about $-6.02$ dB/octave |
| Frequency axis | $\omega$ in rad/s or $f=\omega/2\pi$ in Hz | Label the unit explicitly, since mixing them is a common error |
| Phase | $\angle G(j\omega)$ in degrees, unwrapped | Wrapping to $(-180^\circ,180^\circ]$ hides real trends and must be unwrapped |

Useful dB values: a gain of 2 is about $6.02$ dB, $\sqrt2$ is about $3.01$ dB, 10 is $20$ dB, and $0.1$ is $-20$ dB.

#### Why the Plot Is Additive

If $G(s)=K\prod_i G_i(s)$, then

$$20\log_{10}\lvert G\rvert=20\log_{10}\lvert K\rvert+\sum_i20\log_{10}\lvert G_i\rvert,\qquad \angle G=\angle K+\sum_i\angle G_i$$

Bode construction is therefore the sum of the curves of each factor. The sum must include the sign of $K$: a negative gain adds $-180^\circ$ (or $180^\circ$) of phase with no magnitude change.

### Standard Factors and Their Bode Signatures

Write the transfer function in **time-constant form**, with each factor normalized so that its low-frequency gain is one:

$$G(s)=\frac{K\,\prod_k\left(1+\dfrac{s}{z_k}\right)\prod_l\left(1+\dfrac{2\zeta_l s}{\omega_{n,l}}+\dfrac{s^2}{\omega_{n,l}^2}\right)}{s^{N}\prod_i\left(1+\dfrac{s}{p_i}\right)\prod_m\left(1+\dfrac{2\zeta_m s}{\omega_{n,m}}+\dfrac{s^2}{\omega_{n,m}^2}\right)}\,e^{-s\tau}$$

where $N$ is the number of integrators (system type), and the constant $K$ is the low-frequency gain of the non-integrating part.

| Factor | Magnitude behavior | Phase behavior |
| --- | --- | --- |
| Constant $K>0$ | Flat at $20\log_{10}K$ | $0^\circ$ |
| Integrator $1/s^N$ | Slope $-20N$ dB/dec, passes $0$ dB at $\omega=1$ | $-90^\circ N$ |
| Differentiator $s^N$ | Slope $+20N$ dB/dec, passes $0$ dB at $\omega=1$ | $+90^\circ N$ |
| Real pole $1/(1+s/p)$, $p>0$ | Flat, then $-20$ dB/dec above $\omega=p$ | $0^\circ\to-90^\circ$, $-45^\circ$ at $\omega=p$ |
| Real LHP zero $(1+s/z)$, $z>0$ | Flat, then $+20$ dB/dec above $\omega=z$ | $0^\circ\to+90^\circ$ |
| Real RHP zero $(1-s/z)$, $z>0$ | Same magnitude as the LHP zero | $0^\circ\to-90^\circ$ (phase **lag**) |
| Complex pole pair (damping $\zeta$, natural frequency $\omega_n$) | Flat, then $-40$ dB/dec above $\omega_n$, resonant peak for small $\zeta$ | $0^\circ\to-180^\circ$, exactly $-90^\circ$ at $\omega_n$ |
| Complex zero pair | Mirror of the pole pair: notch (dip) near $\omega_n$ for small $\zeta$, then $+40$ dB/dec | $0^\circ\to+180^\circ$ |
| Delay $e^{-s\tau}$ | Exactly $0$ dB | $-\omega\tau$ rad, growing without bound |

#### First-Order Factor Detail

For $G(s)=\dfrac{1}{1+s/\omega_c}$, define $r=\omega/\omega_c$. Then

$$\lvert G\rvert_{\text{dB}}=-10\log_{10}(1+r^2),\qquad \phi=-\arctan(r)$$

| $r=\omega/\omega_c$ | Magnitude (dB) | Phase (deg) | Asymptote error (dB) |
| --- | --- | --- | --- |
| 0.1 | $-0.04$ | $-5.71$ | 0.04 |
| 0.5 | $-0.97$ | $-26.57$ | 0.97 |
| 1 | $-3.01$ | $-45.00$ | 3.01 |
| 2 | $-6.99$ | $-63.43$ | 0.97 |
| 10 | $-20.04$ | $-84.29$ | 0.04 |

The asymptote is $0$ dB below the corner and $-20\log_{10}r$ above. The maximum error is $3.01$ dB at the corner. The straight-line phase approximation runs from $0^\circ$ at $0.1\omega_c$ to $-90^\circ$ at $10\omega_c$ and passes through $-45^\circ$ at $\omega_c$. Its error is at most about $5.7^\circ$, occurring at the two ends and at the decade points.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 420" width="720" height="420" font-family="sans-serif" font-size="12">
<title>First-Order Bode Plot with Asymptotes (svg_diagram)</title>
<rect x="0" y="0" width="720" height="420" fill="#ffffff" />
<text x="360" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#000000">First-Order Bode Plot with Asymptotes (svg_diagram)</text>
<text x="360" y="40" text-anchor="middle" fill="#000000">G(s) = 1 / (1 + s/wc), frequency axis from 0.1 wc to 10 wc</text>
<text x="80" y="78" fill="#000000">Magnitude (dB)</text>
<line x1="80" y1="100" x2="640" y2="100" stroke="#9ca3af" stroke-dasharray="4 3" />
<line x1="80" y1="160" x2="640" y2="160" stroke="#9ca3af" stroke-dasharray="4 3" />
<line x1="80" y1="220" x2="640" y2="220" stroke="#9ca3af" stroke-dasharray="4 3" />
<line x1="80" y1="85" x2="80" y2="230" stroke="#000000" stroke-width="1.5" />
<line x1="80" y1="230" x2="640" y2="230" stroke="#000000" stroke-width="1.5" />
<text x="72" y="104" text-anchor="end" fill="#000000">0</text>
<text x="72" y="164" text-anchor="end" fill="#000000">-20</text>
<text x="72" y="224" text-anchor="end" fill="#000000">-40</text>
<polyline points="80,100 360,100 640,160" fill="none" stroke="#dc2626" stroke-width="1.5" stroke-dasharray="6 4" />
<polyline points="80,100.1 164.3,100.5 213.6,101.1 275.7,102.9 360,109 444.3,121 493.6,130 555.7,142.5 640,160.1" fill="none" stroke="#1d4ed8" stroke-width="2.5" />
<circle cx="360" cy="109" r="4" fill="#1d4ed8" />
<text x="368" y="126" fill="#000000">-3 dB at wc</text>
<text x="100" y="92" fill="#dc2626">asymptote: 0 dB, then -20 dB/decade</text>
<text x="80" y="266" fill="#000000">Phase (deg)</text>
<line x1="80" y1="270" x2="640" y2="270" stroke="#9ca3af" stroke-dasharray="4 3" />
<line x1="80" y1="315" x2="640" y2="315" stroke="#9ca3af" stroke-dasharray="4 3" />
<line x1="80" y1="360" x2="640" y2="360" stroke="#9ca3af" stroke-dasharray="4 3" />
<line x1="80" y1="262" x2="80" y2="368" stroke="#000000" stroke-width="1.5" />
<line x1="80" y1="368" x2="640" y2="368" stroke="#000000" stroke-width="1.5" />
<text x="72" y="274" text-anchor="end" fill="#000000">0</text>
<text x="72" y="319" text-anchor="end" fill="#000000">-45</text>
<text x="72" y="364" text-anchor="end" fill="#000000">-90</text>
<polyline points="80,270 640,360" fill="none" stroke="#dc2626" stroke-width="1.5" stroke-dasharray="6 4" />
<polyline points="80,275.7 164.3,281.3 213.6,286.7 275.7,296.6 360,315 444.3,333.4 493.6,341.6 555.7,348.7 640,354.3" fill="none" stroke="#1d4ed8" stroke-width="2.5" />
<circle cx="360" cy="315" r="4" fill="#1d4ed8" />
<text x="368" y="312" fill="#000000">-45 deg at wc</text>
<line x1="80" y1="368" x2="80" y2="374" stroke="#000000" />
<line x1="360" y1="368" x2="360" y2="374" stroke="#000000" />
<line x1="640" y1="368" x2="640" y2="374" stroke="#000000" />
<text x="80" y="388" text-anchor="middle" fill="#000000">0.1 wc</text>
<text x="360" y="388" text-anchor="middle" fill="#000000">wc</text>
<text x="640" y="388" text-anchor="middle" fill="#000000">10 wc</text>
<text x="360" y="408" text-anchor="middle" fill="#000000">log frequency (blue = exact, red dashed = straight-line asymptote)</text>
</svg>

#### Second-Order Factor Detail

For the standard prototype

$$G(s)=\frac{\omega_n^2}{s^2+2\zeta\omega_ns+\omega_n^2}$$

with natural frequency $\omega_n$ and damping ratio $\zeta$, the magnitude at $\omega=\omega_n$ is exactly $1/(2\zeta)$, and the phase there is exactly $-90^\circ$ for every $\zeta$. The phase transition from $0^\circ$ to $-180^\circ$ becomes steeper as $\zeta$ decreases. For $0<\zeta<1/\sqrt2$, the magnitude has a resonant peak:

$$\omega_r=\omega_n\sqrt{1-2\zeta^2},\qquad M_r=\frac{1}{2\zeta\sqrt{1-\zeta^2}}$$

For $\zeta\ge1/\sqrt2$ there is no peak, and the magnitude decreases monotonically. The asymptotic approximation is poor near $\omega_n$ for small $\zeta$, so the peak must be added explicitly when sketching.

| $\zeta$ | $M_r$ (linear) | $M_r$ (dB) | $\lvert G(j\omega_n)\rvert$ (dB) |
| --- | --- | --- | --- |
| 0.1 | 5.03 | 14.0 | 14.0 |
| 0.2 | 2.55 | 8.1 | 8.0 |
| 0.5 | 1.15 | 1.25 | 0 |
| 0.707 | 1.00 | 0 | $-3.0$ |

#### Delay, Padé Approximation, and Non-Minimum-Phase Behavior

A pure delay $e^{-s\tau}$ has $\lvert e^{-j\omega\tau}\rvert=1$ and phase $-\omega\tau$ radians. On a log-frequency axis, this phase falls off ever more steeply at high frequency, and no finite-order rational transfer function reproduces it exactly. A first-order **Padé approximation**

$$e^{-s\tau}\approx\frac{1-s\tau/2}{1+s\tau/2}$$

has unit magnitude at all frequencies and phase $-2\arctan(\omega\tau/2)$, which matches $-\omega\tau$ well only for $\omega\tau\ll1$.

A system is **minimum phase** if all its poles and zeros lie in the open left half-plane and it has no delay. For such a system the phase is determined by the magnitude curve (Bode's gain-phase relation). A useful approximation is that the local phase is roughly $-90^\circ$ times the local magnitude slope measured in units of $-20$ dB/decade. The relation is exact only as an integral over the entire magnitude curve, so this is a heuristic, not an identity. **Non-minimum-phase** systems (right-half-plane zeros, delay) have more phase lag than their magnitude curve implies. A right-half-plane zero at $z$ and a left-half-plane zero at $-z$ have identical magnitude plots but phase of opposite sign.

| System | Magnitude | Phase |
| --- | --- | --- |
| $\dfrac{1+s/z}{1+s/p}$ (minimum phase) | Gain rise between $z$ and $p$ | Phase lead |
| $\dfrac{1-s/z}{1+s/p}$ (RHP zero) | Same rise | Phase lag, which erodes stability margins |
| All-pass $\dfrac{1-s/a}{1+s/a}$ | $0$ dB at all frequencies | $-2\arctan(\omega/a)$ |

### Constructing a Bode Plot by Hand

1. Factor the transfer function into time-constant form as shown above.
2. Compute the low-frequency asymptote: the gain $K$ and the integrator count $N$. The low-frequency line has slope $-20N$ dB/dec and, for $N\ge1$, passes through $20\log_{10}K$ dB at $\omega=1$ rad/s.
3. Sort all corner frequencies (poles, zeros, natural frequencies).
4. Starting from the low-frequency line, change the slope by $-20$ dB/dec at each real pole, $+20$ at each real zero, $-40$ at each complex pole pair, and $+40$ at each complex zero pair.
5. Add corrections near corners: $\mp3$ dB at real corners, and a resonant peak or notch at complex pairs.
6. Sum the phase contributions of all factors, then add delay and sign contributions.
7. Check the high-frequency limit: the slope tends to $-20(n-m)$ dB/dec and the phase tends to $-90^\circ(n-m)$ for a minimum-phase system with $n$ poles and $m$ zeros.

**Example: Hand Analysis**

Consider

$$G(s)=\frac{100(s+1)}{s(s+10)(s+100)}=\frac{0.1\,(1+s)}{s\,(1+s/10)(1+s/100)}$$

The low-frequency gain is $0.1/s$ (an integrator with $K=0.1$). Corners are at $1$ rad/s (zero), $10$ rad/s (pole), and $100$ rad/s (pole).

| Frequency range (rad/s) | Asymptotic slope (dB/dec) | Reason |
| --- | --- | --- |
| below 1 | $-20$ | Integrator |
| 1 to 10 | $0$ | Zero cancels the integrator slope |
| 10 to 100 | $-20$ | First pole |
| above 100 | $-40$ | Second pole |

The asymptotic magnitude is $-20$ dB at $\omega=1$ (from $0.1/\omega$) and stays flat at $-20$ dB until $\omega=10$. Because $\lvert G\rvert=1$ in the $-20$ dB/dec region below 1 rad/s at $\omega=0.1$, the gain crossover is near $\omega=0.1$ rad/s, where the phase is about $-84.9^\circ$, giving a phase margin of about $95^\circ$ if this were an open-loop transfer function. The phase at high frequency tends to $-90^\circ(3-1)=-180^\circ$.

**Output** (computed values, see the code example later in this section)

| $\omega$ (rad/s) | Exact magnitude (dB) | Exact phase (deg) |
| --- | --- | --- |
| 0.1 | $+0.04$ | $-84.9$ |
| 1 | $-17.03$ | $-51.3$ |
| 10 | $-23.01$ | $-56.4$ |
| 100 | $-43.05$ | $-129.9$ |

The asymptote predicts $-20$, $-20$, and $-40$ dB at $1$, $10$, and $100$ rad/s. The exact curve deviates by about $+3$ dB at the zero corner, $-3$ dB at the first pole corner, and a further $-3$ dB at the second pole, as the corner rules predict.

### Closed-Loop Interpretation

#### Loop Transfer Function, Sensitivity, and Complementary Sensitivity

For a unity-feedback loop with open-loop transfer function $L(s)=C(s)P(s)$ (controller times plant), define

$$S=\frac{1}{1+L},\qquad T=\frac{L}{1+L},\qquad S+T=1$$

$S$ maps disturbances at the plant output to the output and also shapes the tracking error. $T$ maps the reference to the output and also maps measurement noise to the output. Bode reasoning uses approximations based on $\lvert L\rvert$:

| Frequency region | $\lvert L\rvert$ | Consequence |
| --- | --- | --- |
| Low | $\gg1$ | $S\approx1/L$ is small (good disturbance rejection), $T\approx1$ (good tracking) |
| High | $\ll1$ | $S\approx1$, $T\approx L$ is small (measurement noise attenuated) |
| Near crossover | $\approx1$ | Exact value depends on phase. Here $\lvert1+L\rvert$ can be small, so $S$ can peak |

#### Crossover, Gain Margin, and Phase Margin

Let $\omega_{gc}$ be a **gain crossover frequency**, where $\lvert L(j\omega_{gc})\rvert=1$ (0 dB), and $\omega_{pc}$ a **phase crossover frequency**, where $\angle L(j\omega_{pc})=-180^\circ$.

$$\text{PM}=180^\circ+\angle L(j\omega_{gc}),\qquad \text{GM}=\frac{1}{\lvert L(j\omega_{pc})\rvert}\ \ \text{(linear)},\quad \text{GM}_{\text{dB}}=-20\log_{10}\lvert L(j\omega_{pc})\rvert$$

The phase margin is the additional phase lag at crossover that would bring the loop to the stability boundary. The gain margin is the factor by which the loop gain could increase before instability. Both are defined relative to the Nyquist critical point $-1$. The following formulas assume the **typical case**: $L$ has no right-half-plane poles and its Nyquist curve crosses the critical regions once. In other cases (open-loop unstable plants, conditionally stable loops, multiple crossovers) the simple reading of margins from the Bode plot can mislead, and the full Nyquist criterion must be used.

**Delay margin.** The additional pure delay that the loop tolerates at crossover is

$$\tau_{\max}=\frac{\text{PM (in rad)}}{\omega_{gc}}$$

This is especially relevant in networked and digital systems, where delay is often the dominant uncertainty.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 440" width="720" height="440" font-family="sans-serif" font-size="12">
<title>Gain and Phase Margins on a Bode Plot (svg_diagram)</title>
<rect x="0" y="0" width="720" height="440" fill="#ffffff" />
<text x="360" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="#000000">Gain and Phase Margins on a Bode Plot (svg_diagram)</text>
<text x="360" y="40" text-anchor="middle" fill="#000000">Schematic of open-loop L(jw), not to scale</text>
<text x="70" y="66" fill="#000000">Magnitude</text>
<line x1="70" y1="70" x2="70" y2="232" stroke="#000000" stroke-width="1.5" />
<line x1="70" y1="232" x2="680" y2="232" stroke="#000000" stroke-width="1.5" />
<line x1="70" y1="120" x2="680" y2="120" stroke="#000000" stroke-width="1" stroke-dasharray="5 3" />
<text x="62" y="124" text-anchor="end" fill="#000000">0 dB</text>
<polyline points="70,92 250,120 470,160 680,225" fill="none" stroke="#1d4ed8" stroke-width="2.5" />
<text x="70" y="262" fill="#000000">Phase</text>
<line x1="70" y1="266" x2="70" y2="410" stroke="#000000" stroke-width="1.5" />
<line x1="70" y1="410" x2="680" y2="410" stroke="#000000" stroke-width="1.5" />
<line x1="70" y1="340" x2="680" y2="340" stroke="#000000" stroke-width="1" stroke-dasharray="5 3" />
<text x="62" y="344" text-anchor="end" fill="#000000">-180</text>
<polyline points="70,268 250,312 470,340 680,376" fill="none" stroke="#dc2626" stroke-width="2.5" />
<line x1="250" y1="70" x2="250" y2="410" stroke="#6b7280" stroke-width="1" stroke-dasharray="3 3" />
<line x1="470" y1="70" x2="470" y2="410" stroke="#6b7280" stroke-width="1" stroke-dasharray="3 3" />
<text x="250" y="428" text-anchor="middle" fill="#000000">wgc (gain crossover)</text>
<text x="470" y="428" text-anchor="middle" fill="#000000">wpc (phase crossover)</text>
<line x1="470" y1="124" x2="470" y2="158" stroke="#b45309" stroke-width="2" marker-start="url(#mg)" marker-end="url(#mg)" />
<text x="480" y="146" fill="#b45309" font-weight="bold">GM</text>
<line x1="250" y1="314" x2="250" y2="338" stroke="#b45309" stroke-width="2" marker-start="url(#mg)" marker-end="url(#mg)" />
<text x="260" y="332" fill="#b45309" font-weight="bold">PM</text>
<text x="400" y="100" fill="#1d4ed8">|L(jw)| falls through 0 dB at wgc</text>
<text x="400" y="360" fill="#dc2626">angle of L(jw) reaches -180 deg at wpc</text>
</svg>

#### Relationships to Transient Behavior

For a second-order closed loop obtained from the loop $L(s)=\dfrac{\omega_n^2}{s(s+2\zeta\omega_n)}$, exact relations link margins to the damping ratio $\zeta$:

$$\text{PM}=\arctan\!\left(\frac{2\zeta}{\sqrt{\sqrt{1+4\zeta^4}-2\zeta^2}}\right)$$

For example, $\zeta=0.5$ gives $\text{PM}\approx51.8^\circ$. For $\text{PM}\lesssim60^\circ$ this is approximated by $\zeta\approx\text{PM}/100$ (with PM in degrees). This is a rule of thumb derived for the second-order prototype. Higher-order loops, extra zeros, and delay change the relationship, so these are starting estimates that must be verified by simulation.

Commonly used design targets (application-dependent conventions, not universal requirements):

| Metric | Commonly cited target range |
| --- | --- |
| Phase margin | roughly $30^\circ$ to $60^\circ$ (higher for more conservative designs) |
| Gain margin | roughly $6$ dB to $12$ dB or more |
| Peak of $\lvert S\rvert$ ($M_s$) | roughly $1.2$ to $2$ (about $1.6$ to $6$ dB) |

For the same second-order closed loop from $\omega_n$ and $\zeta$, the closed-loop $-3$ dB bandwidth of $T$ is

$$\omega_{BW}=\omega_n\sqrt{1-2\zeta^2+\sqrt{4\zeta^4-4\zeta^2+2}}$$

In general, closed-loop bandwidth is comparable to the gain crossover frequency and often lies between $\omega_{gc}$ and a small multiple of it, depending on the margins [Inference: heuristic, varies with loop shape].

#### Loop-Shaping Guidelines

| Goal | Loop shape requirement |
| --- | --- |
| Tracking and disturbance rejection | High $\lvert L\rvert$ at low frequency. Each integrator ($N$) makes steady-state error to polynomial inputs of degree below $N$ vanish |
| Good margins | Slope near crossover close to $-20$ dB/dec, since steeper slopes imply phase lag approaching $-180^\circ$ |
| Noise attenuation | Sufficient roll-off of $\lvert L\rvert$ at high frequency |
| Robustness to unmodeled dynamics | Crossover well below the frequency of unmodeled resonances, delay, and sampling effects |
| Right-half-plane zeros or delay | Limit crossover to a fraction of the zero frequency or of $1/\tau$ |

**Sensitivity integral.** For a stable open loop with relative degree at least 2, the Bode sensitivity integral states $\int_0^\infty\ln\lvert S(j\omega)\rvert\,d\omega=0$. Open-loop unstable poles make the integral positive. Reducing $\lvert S\rvert$ over one frequency band therefore forces it to rise elsewhere (the waterbed effect), which is why an $M_s$ peak near crossover cannot be avoided by shaping alone.

### Digital Systems and Sampled-Data Effects

For a discrete-time transfer function $G(z)$, the frequency response is $G(e^{j\omega T_s})$, with $T_s$ the sampling period. It is periodic in $\omega$ with period $2\pi/T_s$, and meaningful frequencies lie below the Nyquist frequency $\pi/T_s$. Three effects change a loop that was designed in continuous time.

| Effect | Consequence for the Bode plot |
| --- | --- |
| Zero-order hold | Adds an effective delay of about $T_s/2$, so phase loss of roughly $\omega T_s/2$ rad, and a sinc-shaped magnitude droop |
| Computation and communication delay | Adds $-\omega\tau_c$ of phase. One full-sample delay costs $\omega T_s$ rad |
| Discretization of the controller | Forward Euler, backward Euler, and Tustin each distort the response differently. Tustin warps frequency via $\omega_a=\dfrac{2}{T_s}\tan\dfrac{\omega T_s}{2}$, which can be corrected by prewarping at a critical frequency |

**Worked delay budget.** For a loop with crossover $\omega_{gc}=200$ rad/s and $T_s=2$ ms, the ZOH phase loss is about $200\cdot0.002/2=0.2$ rad, or $11.5^\circ$. With a further one-sample computation delay, the total delay is about $1.5T_s=3$ ms, and the phase loss is $200\cdot0.003=0.6$ rad, or about $34.4^\circ$, which can consume most of a $45^\circ$ margin. This is why a common guideline is to sample substantially faster than the intended crossover, with a ratio that depends on the allowed phase loss.

### Measuring Frequency Response

#### Methods

| Method | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Stepped sine sweep | Apply one sinusoid at a time, wait for steady state, then measure gain and phase (for example by correlation with sine and cosine) | High accuracy, good signal-to-noise ratio at each frequency, amplitude control | Slow, each point needs settling time |
| Swept sine (chirp) | Continuously varying frequency | Faster than stepped sine | Sweep rate must be slow relative to system dynamics, otherwise results distort |
| Random or PRBS input | Broadband excitation, estimate spectra | Fast, gives all frequencies at once, averaging reduces noise | Leakage and variance need attention. Lower signal power per frequency |
| Impulse or step response followed by FFT | Transform a transient response | Simple | Poor signal-to-noise ratio at high frequency |

For spectral estimation, with input spectrum $P_{uu}$ and cross-spectrum $P_{uy}$, the commonly used estimator is

$$\hat H_1(\omega)=\frac{P_{uy}(\omega)}{P_{uu}(\omega)}$$

and the quality indicator is the **coherence** $\gamma^2(\omega)=\dfrac{\lvert P_{uy}\rvert^2}{P_{uu}P_{yy}}$, with values between 0 and 1. Low coherence indicates noise, nonlinearity, or unmeasured inputs at that frequency, and the estimate there should not be trusted. The $H_1$ estimator is unbiased for noise that enters at the output, but it is biased when there is noise on the measured input, and it is biased under feedback because the input is correlated with output noise.

#### Practical Rules for Robotic Hardware

- Excite with small amplitudes around the operating point, because friction, backlash, and saturation make gain depend on amplitude. Repeat at two or three amplitudes and compare.
- To identify a plant while the feedback loop is closed, inject the excitation at a point inside the loop (added to the controller output) and estimate the plant from the **injected signal** to the measured signals. Dividing the measured output by the measured plant input alone is biased by feedback.
- Keep the sweep range within the sensor Nyquist limit, and include anti-aliasing filtering.
- Measure the low-frequency end carefully. Integrators and friction dominate there.
- Record at the actual deployment sampling rate and with the actual delays, because those are part of the plant seen by the controller.

### Robotics Applications

| Application | Typical Bode question |
| --- | --- |
| Motor current loop | Bandwidth versus PWM and sampling delay. The electrical pole $R/L$ sets the natural limit |
| Joint velocity loop | Crossover selection relative to mechanical resonance and to the inner current-loop bandwidth |
| Cascaded position loop | The outer loop crossover is set well below the inner loop bandwidth so that the inner loop looks like a near-unity gain (a separation factor of several is common practice, application-dependent) |
| Flexible joint or belt drive | Resonance and antiresonance pair in the plant. Notch filter or bandwidth limit below the first mode |
| Force or impedance control | Sensor and actuator dynamics and contact stiffness. High-stiffness contact can bring resonances into the loop |
| Mobile robot wheel control | Low-pass behavior of the wheel and ground interaction, delay from communication |
| Sensor filtering | The filter's phase lag at the control crossover reduces margin. Match filter bandwidth to the loop |
| Vibration isolation on manipulators | Magnitude of the frequency response from base disturbance to end effector, read at each structural mode |

**Flexible structures and collocation.** With a sensor and actuator at the same location (collocated), the plant's poles and zeros alternate along the imaginary axis, and the phase stays between about $0^\circ$ and $-180^\circ$, which is forgiving for feedback. With non-collocated sensing (for example load-side encoder and motor-side actuator), each flexible mode can add up to a further $-180^\circ$ of phase, making the loop much harder to stabilize at high gain. Both statements describe idealized lightly damped linear models. Real systems add delay and actuator dynamics.

#### Notch Filter Example

A notch compensator $N(s)=\dfrac{s^2+2\zeta_z\omega_0s+\omega_0^2}{s^2+2\zeta_p\omega_0s+\omega_0^2}$ cancels a resonance near $\omega_0$. Its depth at center is $\zeta_z/\zeta_p$, and its width is governed by $\zeta_p$. Being a minimum-phase filter, it adds phase lag below $\omega_0$ and phase lead above it, so a notch placed below crossover costs margin.

### Workflow

```mermaid
flowchart TD
    A["Plant model or measured frequency response"] --> B["Plot plant Bode: gain, phase, resonances, delay"]
    B --> C["Choose crossover below resonances and delay limits"]
    C --> D["Shape L = C P: integrators, lead/lag, notch, roll-off"]
    D --> E["Read gain margin, phase margin, delay margin"]
    E --> F{"Margins and peak of S acceptable?"}
    F -->|"No"| D
    F -->|"Yes"| G["Check S and T: disturbance rejection, noise, peaks"]
    G --> H["Discretize controller: Tustin with prewarping or ZOH"]
    H --> I["Add sample, hold, and compute delay to the loop model"]
    I --> J["Re-check margins on the digital loop"]
    J --> K["Measure loop on hardware: sweep or broadband test"]
    K --> L{"Matches model?"}
    L -->|"No"| A
    L -->|"Yes"| M["Deploy and monitor"]
```

### Practical Examples

**Example: Exact Bode Values Versus Asymptotes**

```python
import numpy as np
from scipy import signal

# G(s) = 100 (s + 1) / ( s (s + 10) (s + 100) )
G = signal.TransferFunction([100, 100], [1, 110, 1000, 0])

w = np.array([0.1, 1.0, 10.0, 100.0])
w, mag_db, phase_deg = signal.bode(G, w=w)

for wi, m, p in zip(w, mag_db, phase_deg):
    print(f"w = {wi:6.1f} rad/s   |G| = {m:7.2f} dB   phase = {p:8.1f} deg")
```

**Output**

```text
w =    0.1 rad/s   |G| =    0.04 dB   phase =    -84.9 deg
w =    1.0 rad/s   |G| =  -17.03 dB   phase =    -51.3 deg
w =   10.0 rad/s   |G| =  -23.01 dB   phase =    -56.4 deg
w =  100.0 rad/s   |G| =  -43.05 dB   phase =   -129.9 deg
```

These match the hand-derived corner behavior: the zero at 1 rad/s raises the magnitude by about $3$ dB relative to the asymptote there, and the poles at 10 and 100 rad/s each lower it by about $3$ dB at their corners.

**Example: Resonance of a Second-Order System**

```python
import numpy as np
from scipy import signal

wn, zeta = 10.0, 0.2
G = signal.TransferFunction([wn**2], [1, 2*zeta*wn, wn**2])

w = np.logspace(-1, 2, 100001)
_, mag_db, phase_deg = signal.bode(G, w=w)

k = np.argmax(mag_db)
print("numerical peak :", round(float(mag_db[k]), 2), "dB at", round(float(w[k]), 2), "rad/s")

wr = wn*np.sqrt(1 - 2*zeta**2)
Mr = 1/(2*zeta*np.sqrt(1 - zeta**2))
print("formula        :", round(20*np.log10(Mr), 2), "dB at", round(wr, 2), "rad/s")

i = np.argmin(np.abs(w - wn))
print("at wn          :", round(float(mag_db[i]), 2), "dB,", round(float(phase_deg[i]), 1), "deg")
```

**Output**

```text
numerical peak : 8.14 dB at 9.59 rad/s
formula        : 8.14 dB at 9.59 rad/s
at wn          : 7.96 dB, -90.0 deg
```

The magnitude at exactly $\omega_n$ is $1/(2\zeta)=2.5$, or $7.96$ dB, slightly below the peak. The phase at $\omega_n$ is $-90^\circ$ independent of $\zeta$.

**Example: Gain Margin, Phase Margin, Delay Margin, and Sensitivity Peak**

```python
import numpy as np

K = 20.0
w = np.logspace(-2, 2, 400001)
s = 1j*w
L = K / (s * (s + 2) * (s + 5))

mag = np.abs(L)
ph  = np.unwrap(np.angle(L))                       # radians, continuous

i = np.where(np.diff(np.sign(mag - 1.0)))[0][0]    # gain crossover
wgc = w[i]
pm  = 180.0 + np.degrees(ph[i])

j = np.where(np.diff(np.sign(ph + np.pi)))[0][0]   # phase crossover
wpc = w[j]
gm  = 1.0 / mag[j]

Ms = np.max(np.abs(1.0 / (1.0 + L)))
delay_margin = np.radians(pm) / wgc

print(f"gain crossover  : {wgc:.3f} rad/s, phase margin = {pm:.1f} deg")
print(f"phase crossover : {wpc:.3f} rad/s, gain margin  = {gm:.2f} ({20*np.log10(gm):.1f} dB)")
print(f"peak of |S|     : {Ms:.2f}")
print(f"delay margin    : {delay_margin:.2f} s")
```

**Output** (values approximate, consistent with analytical derivation)

```text
gain crossover  : 1.522 rad/s, phase margin = 35.8 deg
phase crossover : 3.162 rad/s, gain margin  = 3.50 (10.9 dB)
peak of |S|     : 2.12
delay margin    : 0.41 s
```

The phase crossover satisfies $\omega(10-\omega^2)=0$, giving $\omega_{pc}=\sqrt{10}$, and the gain margin is exactly $70/K=3.5$. A phase margin near $36^\circ$ corresponds to a modest sensitivity peak of about $2.1$ ($6.5$ dB), which is a lightly damped design. Reducing $K$ would raise both margins.

**Example: Notch Filter Magnitude and Phase**

```python
import numpy as np
from scipy import signal

w0 = 2*np.pi*80           # 80 Hz resonance to suppress
zz, zp = 0.05, 0.5        # depth = zz/zp
N = signal.TransferFunction([1, 2*zz*w0, w0**2], [1, 2*zp*w0, w0**2])

freqs = np.array([0.5*w0, w0, 2.0*w0])
_, H = signal.freqresp(N, freqs)

for f, h in zip(["0.5 w0", "w0", "2 w0"], H):
    print(f"{f:7s} |N| = {20*np.log10(abs(h)):6.2f} dB   phase = {np.degrees(np.angle(h)):6.1f} deg")
```

**Output**

```text
0.5 w0  |N| =  -1.58 dB   phase =  -29.9 deg
w0      |N| = -20.00 dB   phase =    0.0 deg
2 w0    |N| =  -1.58 dB   phase =   29.9 deg
```

The notch reaches exactly $\zeta_z/\zeta_p=0.1$ ($-20$ dB) at its center, adds about $30^\circ$ of lag at half the center frequency, and about $30^\circ$ of lead at twice it.

**Example: Estimating Frequency Response from Broadband Data**

```python
import numpy as np
from scipy import signal

fs = 1000.0
rng = np.random.default_rng(1)
N = 2**17

wn, z = 2*np.pi*20, 0.1                               # lightly damped 20 Hz mode
num, den, _ = signal.cont2discrete(([wn**2], [1, 2*z*wn, wn**2]), 1/fs, method="zoh")
b, a = np.squeeze(num), np.squeeze(den)

u = rng.standard_normal(N)                            # white excitation
y = signal.lfilter(b, a, u) + 0.01*rng.standard_normal(N)   # small output noise

f, Puu = signal.welch(u, fs, nperseg=4096)
_, Puy = signal.csd(u, y, fs, nperseg=4096)
_, coh = signal.coherence(u, y, fs, nperseg=4096)
H1 = Puy / Puu
_, Htrue = signal.freqz(b, a, worN=f, fs=fs)

k = np.argmin(np.abs(f - 20.0))
print("estimated |H| at 20 Hz:", round(20*np.log10(abs(H1[k])), 1), "dB")
print("true      |H| at 20 Hz:", round(20*np.log10(abs(Htrue[k])), 1), "dB")
print("coherence at 20 Hz    :", round(float(coh[k]), 3))
```

**Output** (illustrative, exact values depend on the random seed and averaging)

```text
estimated |H| at 20 Hz: about 14 dB
true      |H| at 20 Hz: about 14 dB
coherence at 20 Hz    : close to 1
```

Noise enters only at the output, so the $H_1$ estimator is unbiased in expectation. If the same data were collected with the plant in a feedback loop and no separate excitation injection, the estimate would be biased by the controller.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Mixing rad/s and Hz | Corner frequencies off by $2\pi$ | Label axes and convert explicitly |
| Reading margins from a Bode plot of an open-loop unstable or conditionally stable loop | Wrong stability conclusion | Apply the Nyquist criterion and count encirclements |
| Relying on a single large margin | A loop can have good gain margin but poor phase margin, or the reverse, and still have a large $S$ peak | Also inspect the peaks of $\lvert S\rvert$ and $\lvert T\rvert$ |
| Ignoring delay and ZOH | Overestimated phase margin | Add $T_s/2$ plus all computation and communication delay |
| Using asymptotes near complex poles with small $\zeta$ | Missed resonant peak | Add the $1/(2\zeta)$ peak explicitly |
| Wrapped phase | Crossover and margin misread | Unwrap phase before evaluating |
| Linear model used far from the operating point | Margins differ at other configurations or payloads | Check margins across the envelope (payload, pose, temperature) |
| Notch placed below crossover | Phase loss erodes margin | Place notches above crossover or use gain stabilization |
| Sweeping too fast | Distorted magnitude and phase | Keep sweep rate slow relative to the slowest mode |
| Treating measured FRF at low coherence as valid | Noisy or nonlinear artifacts interpreted as dynamics | Check coherence and repeat at different amplitudes |
| Identifying the plant in closed loop by dividing output by input | Bias from feedback | Use the injected excitation as instrument |
| Forcing a steep slope at crossover | Phase approaches $-180^\circ$, small margin | Keep the slope near $-20$ dB/dec at crossover |

### Design Checklist

1. Define the operating envelope and obtain plant models or measurements across it.
2. Plot the plant Bode response and mark resonances, antiresonances, delays, and right-half-plane zeros.
3. Choose a crossover frequency below the frequency limits set by delay, right-half-plane zeros, and unmodeled resonances.
4. Shape $L(s)$ for low-frequency gain (tracking, disturbance rejection), a slope near $-20$ dB/dec at crossover, and high-frequency roll-off.
5. Evaluate gain margin, phase margin, delay margin, and the peaks of $\lvert S\rvert$ and $\lvert T\rvert$.
6. Discretize the controller with a method suited to the critical frequencies, and add sampling, hold, and computation delay to the model.
7. Re-check margins and peaks for the digital loop.
8. Measure the loop or plant response on hardware with coherence checks, and compare against the model across amplitudes and operating points.
9. Verify large-signal behavior in time-domain simulation, including saturation and friction, since Bode analysis covers only the linearized dynamics.

Numerical results depend on library versions, numerical grids, and random seeds, and they can vary between environments, so validate the examples against your installed tools.

**Conclusion**

Frequency response turns the dynamics of a linear system into a pair of curves that can be sketched from a few corner frequencies, measured directly on hardware, and read in terms of bandwidth, resonance, noise sensitivity, and stability margins. Bode plots make the trade-offs of feedback design visible: high loop gain at low frequency for accuracy, controlled slope and adequate phase near crossover for stability, and roll-off at high frequency for robustness to noise, delay, and unmodeled dynamics. Delays, sampling, right-half-plane zeros, and structural resonances determine how far the crossover can be pushed. Margins and peaks are valuable but local summaries, so a sound architecture pairs Bode-based design with Nyquist checks where stability is subtle, with measured frequency responses from the real system, and with nonlinear simulation and hardware validation.

**Related Topics**

- Nyquist stability criterion and encirclement counting
- Nichols charts and M-circles
- Root locus and pole placement
- Sensitivity and complementary sensitivity shaping (loop shaping, $H_\infty$ synthesis)
- Lead, lag, lead-lag, and PID compensator design in the frequency domain
- Notch and low-pass filter design for resonance suppression
- Discretization methods and prewarping for digital controllers
- Time-delay systems, Padé approximation, and Smith predictors
- System identification from frequency-response data (FRF fitting, vector fitting)
- Singular value plots for MIMO frequency response
- Structural dynamics, flexible-joint models, and collocated versus non-collocated control
- Fundamental performance limitations (RHP zeros, unstable poles, Bode integrals)