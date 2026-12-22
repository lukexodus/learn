## Transmission Line Theory and Characteristic Impedance


### Overview

When a signal's edge is fast relative to the time it takes to travel along a conductor pair, the pair can no longer be treated as a simple wire with a single voltage at every point. Voltage and current become functions of both **position** and **time**, and the conductors behave as a **transmission line**: a distributed network in which each short segment contributes series resistance and inductance and shunt capacitance and conductance. Signals travel as waves, they reflect from impedance discontinuities, and they are characterized by the line's **characteristic impedance** $Z_0$ and propagation constant $\gamma$.

Transmission line theory underlies the design and troubleshooting of RS-485, CAN, PROFIBUS, FOUNDATION Fieldbus, Industrial Ethernet, coaxial links, and printed circuit board traces. This reference covers:

- When a conductor pair must be treated as a transmission line
- The distributed (telegrapher's) model and its governing equations
- Characteristic impedance, propagation constant, attenuation, phase velocity, and delay
- Lossless and low-loss approximations, and the distortionless (Heaviside) condition
- Reflections, reflection coefficient, standing waves, VSWR, and input impedance
- Bounce (lattice) diagrams and step response
- Termination strategies, stubs, and topology rules for industrial buses
- Impedance of common geometries (coax, twisted pair, microstrip, stripline)
- Differential and common-mode impedance, TDR measurement, and the Smith chart
- Worked examples, a simulation script, measurement practice, and common pitfalls

### Quantity Summary

| Quantity | Symbol / Unit | Meaning |
| --- | --- | --- |
| Series resistance per unit length | $R'$ ($\Omega$/m) | Conductor loss, rising with frequency through skin effect |
| Series inductance per unit length | $L'$ (H/m) | Magnetic energy storage of the conductor pair |
| Shunt capacitance per unit length | $C'$ (F/m) | Electric energy storage between conductors |
| Shunt conductance per unit length | $G'$ (S/m) | Dielectric leakage and loss |
| Characteristic impedance | $Z_0$ ($\Omega$) | Ratio of voltage to current of a single traveling wave |
| Propagation constant | $\gamma = \alpha + j\beta$ (1/m) | Combined attenuation and phase constant |
| Attenuation constant | $\alpha$ (Np/m) | Amplitude decay per unit length |
| Phase constant | $\beta$ (rad/m) | Phase shift per unit length |
| Phase velocity | $v_p$ (m/s) | Speed of a constant-phase point, $\omega/\beta$ |
| Propagation delay | $t_{pd}$ (s/m) | Time per unit length, $1/v_p$ |
| Reflection coefficient | $\Gamma$ (dimensionless) | Ratio of reflected to incident voltage wave |
| VSWR | (dimensionless) | Ratio of maximum to minimum standing-wave voltage |

### When Is a Cable a Transmission Line?

**Refresher: wavelength and propagation velocity.** A wave of frequency $f$ in a medium with velocity $v$ has wavelength $\lambda = v/f$. In cable, $v = c \cdot VF$, where $c \approx 3\times10^8$ m/s and the velocity factor $VF$ is typically 0.6 to 0.7 for twisted-pair and polyethylene-dielectric coax.

A conductor pair of length $\ell$ must be analyzed as a transmission line when the **round-trip delay** is not negligible compared with the signal's rise time $t_r$ (or when $\ell$ is a sizeable fraction of $\lambda$).

| Criterion | Rule of thumb | Basis |
| --- | --- | --- |
| Electrical length (frequency domain) | $\ell > \lambda/10$ | Phase varies noticeably along the line |
| One-way delay (time domain) | $t_{pd}\,\ell > t_r/6$ (some references use $t_r/4$ to $t_r/10$) | Reflections arrive while the edge is still rising |
| Critical length (edge-based) | $\ell_{crit} \approx \dfrac{t_r}{6\,t_{pd}}$ | Same criterion expressed as a length |

These are engineering estimates, not exact boundaries [Inference]. For a slow signal on a short cable the lumped (single-voltage) model is adequate; for fast edges or long cables, distributed behavior dominates.

Note that the relevant quantity is the **edge rate**, not only the bit rate. A 1 Mbit/s CAN signal with 20 ns edges contains significant content at frequencies near $0.5/t_r = 25$ MHz, so stub length and termination still matter.

### Distributed (Telegrapher's) Model

#### Segment Model

An infinitesimally short segment $\Delta z$ of a two-conductor line is modeled by series elements $R'\Delta z$ and $L'\Delta z$ and shunt elements $G'\Delta z$ and $C'\Delta z$:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" role="img">
<title>Distributed Transmission Line Segment Model (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Distributed Transmission Line Segment Model (svg_diagram)</text>

<text x="40" y="82" font-family="sans-serif" font-size="12" fill="currentColor">V(z)</text>

<line x1="70" y1="90" x2="130" y2="90" stroke="currentColor" stroke-width="2" />

<rect x="130" y="76" width="70" height="28" fill="none" stroke="currentColor" stroke-width="2" />

<text x="165" y="95" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">R'Δz</text>

<line x1="200" y1="90" x2="240" y2="90" stroke="currentColor" stroke-width="2" />

<rect x="240" y="76" width="70" height="28" fill="none" stroke="currentColor" stroke-width="2" />

<text x="275" y="95" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">L'Δz</text>

<line x1="310" y1="90" x2="520" y2="90" stroke="currentColor" stroke-width="2" />

<text x="560" y="82" font-family="sans-serif" font-size="12" fill="currentColor">V(z+Δz)</text>

<line x1="380" y1="90" x2="380" y2="120" stroke="currentColor" stroke-width="2" />
<line x1="355" y1="120" x2="405" y2="120" stroke="currentColor" stroke-width="2" />
<line x1="355" y1="132" x2="405" y2="132" stroke="currentColor" stroke-width="2" />
<line x1="380" y1="132" x2="380" y2="160" stroke="currentColor" stroke-width="2" />
<text x="418" y="130" font-family="sans-serif" font-size="12" fill="currentColor">C'Δz</text>
<line x1="470" y1="90" x2="470" y2="108" stroke="currentColor" stroke-width="2" />
<rect x="456" y="108" width="28" height="36" fill="none" stroke="currentColor" stroke-width="2" />
<line x1="470" y1="144" x2="470" y2="160" stroke="currentColor" stroke-width="2" />
<text x="496" y="130" font-family="sans-serif" font-size="12" fill="currentColor">G'Δz</text>
<line x1="70" y1="160" x2="520" y2="160" stroke="currentColor" stroke-width="2" />
<text x="300" y="185" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Return conductor</text>
<line x1="70" y1="215" x2="520" y2="215" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="207" x2="70" y2="223" stroke="currentColor" stroke-width="1.5" />
<line x1="520" y1="207" x2="520" y2="223" stroke="currentColor" stroke-width="1.5" />
<text x="295" y="240" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Length Δz → 0; a real line is a cascade of many such segments</text>
</svg>

#### Governing Equations

Applying Kirchhoff's laws to the segment and letting $\Delta z \to 0$ gives the **telegrapher's equations** in the time domain:

$$\frac{\partial v(z,t)}{\partial z} = -R'\,i(z,t) - L'\frac{\partial i(z,t)}{\partial t}$$



$$\frac{\partial i(z,t)}{\partial z} = -G'\,v(z,t) - C'\frac{\partial v(z,t)}{\partial t}$$

For sinusoidal steady state with phasors $V(z)$ and $I(z)$:

$$\frac{dV}{dz} = -(R' + j\omega L')\,I \qquad \frac{dI}{dz} = -(G' + j\omega C')\,V$$

Eliminating one variable yields the wave equation:

$$\frac{d^2V}{dz^2} = \gamma^2 V \qquad \gamma = \sqrt{(R' + j\omega L')(G' + j\omega C')} = \alpha + j\beta$$

The general solution is a sum of a forward-traveling and a backward-traveling wave:

$$V(z) = V_0^{+}e^{-\gamma z} + V_0^{-}e^{+\gamma z}$$



$$I(z) = \frac{1}{Z_0}\left(V_0^{+}e^{-\gamma z} - V_0^{-}e^{+\gamma z}\right)$$

### Characteristic Impedance

#### Definition

The characteristic impedance is the ratio of voltage to current of a **single wave** traveling in one direction on an infinitely long (or perfectly terminated) line:

$$Z_0 = \frac{V_0^{+}}{I_0^{+}} = \sqrt{\frac{R' + j\omega L'}{G' + j\omega C'}}$$

$Z_0$ is generally complex and frequency dependent. It is a property of the **cable geometry and materials**, independent of the cable's length.

#### Lossless Approximation

For a lossless line ($R' = G' = 0$), which is a good approximation at high frequency where $\omega L' \gg R'$ and $\omega C' \gg G'$:

$$Z_0 = \sqrt{\frac{L'}{C'}} \quad (\text{real, frequency independent})$$



$$\gamma = j\beta \qquad \beta = \omega\sqrt{L'C'} \qquad v_p = \frac{1}{\sqrt{L'C'}} \qquad t_{pd} = \sqrt{L'C'}$$

For a medium with relative permittivity $\varepsilon_r$ (and nonmagnetic dielectric), $v_p = c/\sqrt{\varepsilon_{eff}}$, so the velocity factor is $VF = 1/\sqrt{\varepsilon_{eff}}$.

#### Frequency Dependence of $Z_0$

| Regime | Condition | $Z_0$ behavior |
| --- | --- | --- |
| Very low frequency | $R' \gg \omega L'$, $G' \ll \omega C'$ | $Z_0 \approx \sqrt{R'/(j\omega C')}$: complex, with magnitude falling as $1/\sqrt{f}$ and phase near $-45^\circ$ |
| Intermediate | Neither dominates | Complex, with a negative phase angle |
| High frequency | $\omega L' \gg R'$, $\omega C' \gg G'$ | $Z_0 \to \sqrt{L'/C'}$ (real, approximately constant) |

This is why the nominal impedance of a cable (for example 100 $\Omega$ for Ethernet) is specified over a frequency range, and why low-frequency fieldbus cables (such as the 31.25 kHz FOUNDATION Fieldbus H1 reference cable) quote impedance at a specified frequency.

#### What $Z_0$ Is Not

- It is **not** a resistance that dissipates power in the cable. A lossless line has a real $Z_0$ and no dissipation.
- It cannot be measured with an ohmmeter across a long cable. An ohmmeter reads DC conductor resistance (or an open circuit).
- It does not depend on the length of the cable. Cutting a cable shorter does not change its $Z_0$.
- It is not the same as the impedance **seen looking into** a finite line, which depends on the termination and length (the input impedance, treated below).

#### Measuring $Z_0$ from Open and Short Tests

The input impedance of a line segment with the far end open ($Z_{oc}$) and shorted ($Z_{sc}$) gives:

$$Z_0 = \sqrt{Z_{oc}\,Z_{sc}}$$

The measurement is made at a stated frequency with a network analyzer or impedance analyzer, and works well for a line of moderate electrical length [Inference].

### Propagation, Attenuation, and Phase Velocity

#### Components of $\gamma$

$$\alpha = \text{Re}(\gamma) \quad (\text{Np/m}) \qquad \beta = \text{Im}(\gamma) \quad (\text{rad/m})$$



$$\alpha_{dB/m} = 8.686\,\alpha_{Np/m}$$



$$v_p = \frac{\omega}{\beta} \qquad \lambda = \frac{2\pi}{\beta}$$

After a distance $\ell$ the forward wave amplitude is multiplied by $e^{-\alpha\ell}$ and shifted in phase by $\beta\ell$.

#### Low-Loss Approximation

When $R' \ll \omega L'$ and $G' \ll \omega C'$, a first-order expansion gives:

$$\alpha \approx \frac{R'}{2Z_0} + \frac{G' Z_0}{2} = \alpha_c + \alpha_d \qquad \beta \approx \omega\sqrt{L'C'}$$

where $\alpha_c$ is conductor attenuation and $\alpha_d$ is dielectric attenuation. Because $R'$ grows as $\sqrt{f}$ (skin effect) and the dielectric term grows roughly in proportion to $f$, cable attenuation follows the empirical form:

$$A(f) \approx k_1\sqrt{f} + k_2 f$$

#### Skin Effect

At high frequency, current concentrates near the conductor surface within the skin depth:

$$\delta = \sqrt{\frac{2}{\omega\mu\sigma}} = \sqrt{\frac{\rho}{\pi f\mu}}$$

For copper at 20 °C, $\delta \approx 66\ \mu\text{m}/\sqrt{f_{MHz}}$. For example, $\delta \approx 6.6\ \mu\text{m}$ at 100 MHz. The effective resistance per unit length rises approximately as $\sqrt{f}$ once $\delta$ is smaller than the conductor radius.

#### Distortionless (Heaviside) Condition

A line is **distortionless** when attenuation is independent of frequency and the phase constant is linear in frequency (constant group delay). This occurs when:

$$\frac{R'}{L'} = \frac{G'}{C'}$$

Then:

$$\alpha = \sqrt{R'G'} \qquad \beta = \omega\sqrt{L'C'} \qquad Z_0 = \sqrt{\frac{L'}{C'}}\ (\text{real})$$

Real cables typically have $R'/L' \gg G'/C'$, which means they are dispersive, with attenuation rising with frequency. Historically, telephone lines were improved by adding series inductance (loading coils) to approach this condition.

#### Dispersion and Group Delay

For a dispersive line, different frequencies travel with different delays. The group delay is:

$$\tau_g = \frac{d\beta}{d\omega}\ (\text{per unit length})$$

A nonconstant $\tau_g$ across the signal bandwidth spreads pulses in time, which contributes to intersymbol interference (ISI).

### Reflections at Discontinuities

#### Reflection Coefficient

When a forward wave on a line of impedance $Z_0$ meets a load $Z_L$, the ratio of voltage to current at the load must equal $Z_L$. This forces a reflected wave:

$$\Gamma_L = \frac{V^{-}}{V^{+}}\bigg|_{z=\ell} = \frac{Z_L - Z_0}{Z_L + Z_0}$$

The total voltage and current at the load are:

$$V_L = V^{+}(1 + \Gamma_L) \qquad I_L = \frac{V^{+}}{Z_0}(1 - \Gamma_L)$$

At an interface between two lines with impedances $Z_{01}$ (incident side) and $Z_{02}$, the reflection and transmission coefficients are:

$$\Gamma = \frac{Z_{02} - Z_{01}}{Z_{02} + Z_{01}} \qquad T = 1 + \Gamma = \frac{2Z_{02}}{Z_{02} + Z_{01}}$$

#### Special Terminations

| Load $Z_L$ | $\Gamma_L$ | Behavior |
| --- | --- | --- |
| $Z_0$ (matched) | 0 | All incident power absorbed |
| Open circuit ($\infty$) | +1 | Voltage doubles at the load, same-polarity reflection |
| Short circuit (0) | −1 | Voltage at the load is zero, inverted reflection |
| $Z_L > Z_0$ | 0 to +1 | Positive (overshoot) reflection |
| $Z_L < Z_0$ | −1 to 0 | Negative (undershoot) reflection |
| Purely reactive | $\|\Gamma\| = 1$ | Total reflection with a phase shift |

#### Power in Incident and Reflected Waves

$$P_{inc} = \frac{|V^{+}|^2}{2Z_0} \qquad P_{refl} = |\Gamma|^2 P_{inc} \qquad P_{load} = (1 - |\Gamma|^2)\,P_{inc}$$

Return loss and mismatch loss follow:

$$RL_{dB} = -20\log_{10}|\Gamma| \qquad ML_{dB} = -10\log_{10}\!\left(1 - |\Gamma|^2\right)$$

#### Standing Waves and VSWR

With both forward and reflected waves present, interference creates a standing-wave pattern along the line. The maximum and minimum voltage magnitudes give:

$$VSWR = \frac{|V|_{max}}{|V|_{min}} = \frac{1 + |\Gamma|}{1 - |\Gamma|} \qquad |\Gamma| = \frac{VSWR - 1}{VSWR + 1}$$

| $\|\Gamma\|$ | VSWR | Return loss | Reflected power |
| --- | --- | --- | --- |
| 0 | 1.00 | $\infty$ | 0% |
| 0.1 | 1.22 | 20 dB | 1% |
| 0.2 | 1.50 | 14 dB | 4% |
| 0.333 | 2.00 | 9.54 dB | 11.1% |
| 0.5 | 3.00 | 6.02 dB | 25% |
| 1 | $\infty$ | 0 dB | 100% |

#### Input Impedance of a Terminated Line

Looking into a line of length $\ell$ terminated by $Z_L$, the input impedance is:

$$Z_{in} = Z_0\,\frac{Z_L + Z_0\tanh(\gamma\ell)}{Z_0 + Z_L\tanh(\gamma\ell)}$$

For a lossless line ($\gamma = j\beta$), this becomes:

$$Z_{in} = Z_0\,\frac{Z_L + jZ_0\tan(\beta\ell)}{Z_0 + jZ_L\tan(\beta\ell)}$$

Key special cases for the lossless line:

| Condition | $Z_{in}$ | Note |
| --- | --- | --- |
| $Z_L = Z_0$ | $Z_0$ for any length | Matched line looks the same everywhere |
| $\ell = \lambda/2$ | $Z_L$ | Half-wave line repeats the load |
| $\ell = \lambda/4$ | $Z_0^2/Z_L$ | Quarter-wave transformer inverts the load |
| Open end, $\ell = \lambda/4$ | 0 | Looks like a short |
| Shorted end, $\ell = \lambda/4$ | $\infty$ | Looks like an open |
| Short stub, $\ell < \lambda/4$ | $jZ_0\tan(\beta\ell)$ | Inductive |
| Open stub, $\ell < \lambda/4$ | $-jZ_0\cot(\beta\ell)$ | Capacitive |

A quarter-wave section of impedance $Z_{0T} = \sqrt{Z_0 Z_L}$ matches a real load $Z_L$ to a line of impedance $Z_0$ at its design frequency, and its bandwidth is limited.

### Time-Domain Behavior: Step Response and Bounce Diagram

#### Launch Voltage

A source with open-circuit voltage $V_s$ and source resistance $R_s$ drives a line of impedance $Z_0$. The initial step launched onto the line is determined by a voltage divider between $R_s$ and $Z_0$:

$$V_{launch} = V_s\,\frac{Z_0}{R_s + Z_0}$$

The step travels to the load, reflects with $\Gamma_L$, returns to the source, and reflects with $\Gamma_S = (R_s - Z_0)/(R_s + Z_0)$. The process repeats with each round trip taking $2T_d$, where $T_d = \ell\,t_{pd}$ is the one-way delay.

#### Voltage at the Load After Successive Reflections

$$V_L(t) = V_{launch}(1 + \Gamma_L)\left[1 + \Gamma_L\Gamma_S + (\Gamma_L\Gamma_S)^2 + \dots\right]$$

The series converges to the DC steady state (a resistive divider between $R_s$ and $R_L$) when $|\Gamma_L\Gamma_S| < 1$:

$$V_L(\infty) = V_s\,\frac{R_L}{R_s + R_L}$$

#### Ringing Behavior

| Source and load mismatch | Resulting waveform |
| --- | --- |
| $R_s < Z_0$ and $R_L > Z_0$ ($\Gamma_S < 0$, $\Gamma_L > 0$) | Ringing: oscillating around the final value, alternating overshoot and undershoot |
| $R_s > Z_0$ and $R_L > Z_0$ (both positive) | Staircase approach from below, with monotonic but slow rise |
| $R_s = Z_0$ (source matched) | No second reflection from the source, so a single reflection from the load |
| $R_L = Z_0$ (load matched) | No reflection from the load, and the signal arrives as a clean step |

#### Diagram: Bounce (Lattice) Diagram Concept

```mermaid
sequenceDiagram
    participant S as Source (Rs, Gamma_S)
    participant L as Load (RL, Gamma_L)
    S->>L: t=0: launch V1 = Vs*Z0/(Rs+Z0)
    Note over L: t=Td: arrival, VL = V1*(1+Gamma_L)
    L-->>S: reflected wave V2 = Gamma_L*V1
    Note over S: t=2Td: reaches source
    S->>L: re-reflected wave V3 = Gamma_S*V2
    Note over L: t=3Td: next step at load
    L-->>S: reflected wave V4 = Gamma_L*V3
    Note over S: Each round trip takes 2Td, and the sum converges to the DC divider value
```

### Termination Strategies

The goal of termination is to absorb the wave at the end of the line so that little energy returns. Common methods include:

| Method | Description | Advantages | Drawbacks |
| --- | --- | --- | --- |
| Parallel (end) termination | A resistor $R_T = Z_0$ across the line at the receiver end | Clean waveform, standard for multidrop buses | Constant DC current draw and reduced signal swing |
| Series (source) termination | A resistor near the driver so $R_{drv} + R_s \approx Z_0$ | Low power, no DC load | Works only for point-to-point links, because the receiver at the line end sees the signal after the reflection arrives |
| Thevenin termination | A divider (pull-up and pull-down) with parallel equivalent $Z_0$ | Sets a bias level | Higher power consumption |
| AC (RC) termination | A resistor in series with a capacitor at the end | No DC power | Capacitor value and edge-rate dependent, and imperfect at low frequency |
| Diode termination | Clamp diodes at the receiver | Limits overshoot and undershoot | Does not absorb energy and adds capacitance |
| Differential termination | A resistor $R_T = Z_{diff}$ across the pair | Standard for RS-485, CAN, LVDS | Terminates the differential mode only |
| Split termination | Two resistors with a capacitor to ground | Also dampens common-mode ringing | Added components |

**Series termination example.** If a driver has output resistance $R_{drv} = 20\ \Omega$ driving a 50 $\Omega$ line, a 30 $\Omega$ series resistor makes the source impedance equal $Z_0$. The initial step on the line is half the source swing. It reflects fully from the open (high-impedance) receiver, doubling to full amplitude at the load, and the reflection is absorbed at the source.

#### Rules for Industrial Multidrop Buses

- Place termination only at the **two physical ends** of a linear trunk. Terminating intermediate nodes lowers the bus impedance below driver capability.
- Use the termination value that matches the cable's $Z_0$ (typically 120 $\Omega$ for RS-485 and CAN, with PROFIBUS using an active network).
- Keep **stubs** (drop cables) short. A stub is a transmission line segment that creates an impedance discontinuity at its tap point, and a long stub ahead of a fast edge reflects significant energy.
- Prefer **daisy-chain** (linear bus) topology over star topology for multidrop buses. A star with $N$ equal legs presents $Z_0/N$ at the junction to a wave arriving on one leg (when the other legs are terminated or equal-impedance lines).
- Use cable with the correct $Z_0$, and avoid mixing cable types in one trunk because each junction creates a reflection.
- Apply termination at the receiver end of fast point-to-point links as the signaling standard requires.

#### Stub Loading Estimate

A short unterminated stub of length $\ell_s$ and capacitance $C_s$ adds shunt capacitance at its tap. A first-order rule says the stub is electrically short when its round-trip delay is less than about one quarter to one tenth of the signal rise time:

$$2\,t_{pd}\,\ell_s < \frac{t_r}{4}\ \text{to}\ \frac{t_r}{10} \quad \Rightarrow \quad \ell_{s,max} \approx \frac{t_r}{8\,t_{pd}}\ \text{to}\ \frac{t_r}{20\,t_{pd}}$$

This is a design heuristic [Inference]. Standards such as CAN and PROFIBUS specify maximum stub lengths by data rate, and those limits take priority.

#### When Termination Can Be Omitted

If the cable's round-trip delay is much shorter than the signal rise time (and ringing decays within a fraction of a bit time), reflections do not corrupt the sampled data. This is the typical case at low data rates over short runs, and the margin depends on edge rate, receiver design, and noise [Inference].

### Impedance of Common Line Geometries

The formulas below are standard approximations. Dimensions are the geometry labeled in each entry, and results should be verified with field-solver software or a measurement.

#### Coaxial Cable

$$Z_0 = \frac{60}{\sqrt{\varepsilon_r}}\ln\!\left(\frac{D}{d}\right) = \frac{138}{\sqrt{\varepsilon_r}}\log_{10}\!\left(\frac{D}{d}\right)\ \Omega$$

where $D$ is the inner diameter of the outer conductor, $d$ is the outer diameter of the inner conductor, and $\varepsilon_r$ is the dielectric constant.

Per-unit-length parameters (low-loss):

$$L' = \frac{\mu_0}{2\pi}\ln\!\left(\frac{D}{d}\right) \qquad C' = \frac{2\pi\varepsilon_0\varepsilon_r}{\ln(D/d)}$$

#### Parallel-Wire (Open-Wire) Line

$$Z_0 = \frac{120}{\sqrt{\varepsilon_r}}\ln\!\left(\frac{2s}{d}\right) \approx \frac{276}{\sqrt{\varepsilon_r}}\log_{10}\!\left(\frac{2s}{d}\right)\ \Omega \qquad (s \gg d)$$

where $s$ is the center-to-center spacing and $d$ is the wire diameter. The more exact form is $Z_0 = \dfrac{120}{\sqrt{\varepsilon_r}}\cosh^{-1}(s/d)$.

#### Twisted Pair

A twisted pair behaves approximately like a parallel-wire line with an effective dielectric constant between that of air and the insulation, because the field lies partly in air. For typical Cat5e/Cat6 constructions $Z_0$ is about 100 $\Omega$, and RS-485/CAN/DeviceNet cables are manufactured for about 120 $\Omega$. The twisting changes the effective geometry slightly and lowers the effective velocity factor, so datasheet values should be used.

#### Microstrip (PCB trace over a ground plane)

An often-quoted approximation (IPC-2141), valid for roughly $0.1 < w/h < 2.0$ and $1 < \varepsilon_r < 15$:

$$Z_0 \approx \frac{87}{\sqrt{\varepsilon_r + 1.41}}\ln\!\left(\frac{5.98\,h}{0.8\,w + t}\right)\ \Omega$$

where $w$ is trace width, $t$ is trace thickness, and $h$ is dielectric height. The effective permittivity lies between 1 and $\varepsilon_r$ because the field exists partly in air, and the propagation delay is approximately:

$$t_{pd} \approx 3.34\sqrt{0.475\,\varepsilon_r + 0.67}\ \text{ns/m}$$

This formula is approximate and field-solver results are more reliable for production boards.

#### Stripline (trace between two ground planes)

$$Z_0 \approx \frac{60}{\sqrt{\varepsilon_r}}\ln\!\left(\frac{4b}{0.67\pi\,(0.8w + t)}\right)\ \Omega \qquad (w/(b-t) < 0.35,\ t/b < 0.25)$$

where $b$ is the plane-to-plane spacing. Because the field is fully contained in the dielectric, the propagation delay is $t_{pd} = \sqrt{\varepsilon_r}/c$ (about 5.6-7 ns/m for FR-4).

| Geometry | Typical $Z_0$ range | Common use |
| --- | --- | --- |
| Coax (RF) | 50 $\Omega$ or 75 $\Omega$ | RF, video, legacy 10BASE2 Ethernet |
| Twisted pair, Ethernet | 100 $\Omega$ differential | 10/100/1000BASE-T |
| Twisted pair, fieldbus | 120 $\Omega$ (RS-485, CAN) | Modbus RTU, CAN, DeviceNet |
| Shielded pair, PROFIBUS DP type A | About 135-165 $\Omega$ | PROFIBUS DP |
| Shielded pair, FF H1 / PROFIBUS PA | About 100 $\Omega$ at 31.25 kHz | IEC 61158-2 process fieldbus |
| PCB microstrip single-ended | 50 $\Omega$ typical | High-speed boards |

### Differential and Common-Mode Impedance

When two conductors are coupled, they support two independent propagation modes:

- **Odd mode:** the two conductors carry equal and opposite voltages (the differential signal).
- **Even mode:** the two conductors carry equal voltages and currents in the same direction (the common-mode signal).

Each mode has its own characteristic impedance:

$$Z_{diff} = 2Z_{odd} \qquad Z_{cm} = \frac{Z_{even}}{2}$$

For loosely coupled lines, $Z_{odd} \approx Z_{even} \approx Z_0$, so $Z_{diff} \approx 2Z_0$ and $Z_{cm} \approx Z_0/2$. Tighter coupling lowers $Z_{odd}$ and raises $Z_{even}$, so $Z_{diff} < 2Z_0$ for tightly coupled pairs.

A **single resistor across a pair** (for example, 120 $\Omega$ for RS-485) terminates the differential mode only. The common-mode path sees an open circuit, so common-mode energy from imbalance can reflect. At high speed or in noisy installations, split termination (two resistors of $Z_{diff}/2$ with their center tap decoupled to ground through a capacitor) absorbs common-mode energy as well.

Imbalance, such as unequal length, asymmetrical connectors, or a stub on one conductor, converts energy between differential and common modes, which is why symmetric routing and tight skew control matter.

### Reflections and Signal Integrity Effects

| Effect | Cause | Consequence |
| --- | --- | --- |
| Ringing | Repeated reflections between a mismatched source and load | Overshoot and undershoot that can cross receiver thresholds |
| Overshoot / undershoot | Positive or negative $\Gamma$ at the load | Possible overstress of inputs, EMI increase |
| Non-monotonic edge | Reflection arriving during the transition | False triggering and clock glitches |
| Intersymbol interference | Reflections and dispersion smear energy into adjacent bit periods | Eye closure and increased bit error rate |
| Stub reflections | Tap discontinuities on a multidrop bus | Edge distortion at nodes, worse with rising data rates |
| Impedance discontinuities | Connectors, splices, cable-type changes, kinks, crushed cable | Localized reflections, which TDR can locate |
| Added EMI | Common-mode currents from imbalance and ringing | Failures in conducted and radiated emission tests |

### Time-Domain Reflectometry (TDR)

TDR launches a fast step into a cable and records the reflected waveform at the same port. Because the delay to a discontinuity is known from the round-trip time, TDR reports both the **location** and the **nature** of impedance changes.

#### Interpreting a TDR Trace

| Trace feature | Interpretation |
| --- | --- |
| Flat trace at launch level | Uniform impedance equal to the system reference |
| Upward step | Higher impedance (inductive discontinuity, series resistance, or open) |
| Downward step | Lower impedance (capacitive discontinuity, shunt load, stub, or short) |
| Large upward return to full amplitude | Open end |
| Return to zero | Short circuit |
| Return to the baseline | Matched termination |

#### Distance and Impedance Calculations

$$d = \frac{v_p\,\Delta t}{2} = \frac{c\cdot VF\cdot\Delta t}{2}$$

The load impedance (or an intermediate section's impedance) follows from the measured reflection coefficient $\rho$ relative to the instrument reference $Z_{ref}$:

$$Z = Z_{ref}\,\frac{1 + \rho}{1 - \rho}$$

The spatial resolution is limited by the instrument's rise time, with the practical resolution on the order of half the edge length:

$$\Delta d_{min} \approx \frac{v_p\,t_{r,TDR}}{2}$$

Accuracy depends on the correct velocity-factor setting. If the velocity factor is wrong by 5%, distance readings are off by 5%.

### Smith Chart Overview

The Smith chart is a graphical mapping of the complex reflection coefficient plane onto normalized impedance $z = Z/Z_0$:

$$\Gamma = \frac{z - 1}{z + 1} \qquad z = \frac{1 + \Gamma}{1 - \Gamma}$$

- The center of the chart is the matched point ($z = 1$, $\Gamma = 0$).
- Constant-$|\Gamma|$ circles centered on the chart center correspond to constant VSWR.
- Moving a distance $\ell$ **toward the generator** along a lossless line rotates the point **clockwise** by an angle $2\beta\ell$ ($4\pi\ell/\lambda$), so one full revolution corresponds to $\lambda/2$.
- The real axis to the right of center has $\Gamma > 0$ and impedance greater than $Z_0$, and the real axis to the left has $\Gamma < 0$.
- The upper half of the chart is inductive (positive reactance) and the lower half is capacitive.

The chart is widely used in RF and microwave design for matching networks, and its core ideas (rotation with length, constant-VSWR circles) extend to understanding any lossless line. In baseband industrial work, time-domain methods (bounce diagrams, TDR) are used more often.

### Diagram: Reflection Concept at a Mismatch

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 310" width="760" height="310" role="img">
<title>Reflection at an Impedance Discontinuity (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Reflection at an Impedance Discontinuity (svg_diagram)</text>
<rect x="20" y="95" width="90" height="90" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="65" y="135" text-anchor="middle" font-family="sans-serif" font-size="14" fill="currentColor">Source</text>
<text x="65" y="155" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Rs</text>
<line x1="110" y1="120" x2="330" y2="120" stroke="currentColor" stroke-width="2" />
<line x1="110" y1="160" x2="330" y2="160" stroke="currentColor" stroke-width="2" />
<text x="220" y="145" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Line 1: Z01 = 120 Ω</text>
<line x1="330" y1="108" x2="330" y2="172" stroke="currentColor" stroke-width="2" stroke-dasharray="5 4" />
<text x="330" y="96" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Discontinuity</text>
<line x1="330" y1="120" x2="580" y2="120" stroke="currentColor" stroke-width="2" />
<line x1="330" y1="160" x2="580" y2="160" stroke="currentColor" stroke-width="2" />
<text x="455" y="145" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Line 2: Z02 = 60 Ω</text>
<rect x="580" y="95" width="90" height="90" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="625" y="135" text-anchor="middle" font-family="sans-serif" font-size="14" fill="currentColor">Load</text>
<text x="625" y="155" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">RL = 60 Ω</text>
<line x1="140" y1="70" x2="320" y2="70" stroke="currentColor" stroke-width="2" marker-end="url(#arrT)" />
<text x="230" y="62" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Incident V+</text>
<line x1="320" y1="205" x2="140" y2="205" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arrT)" />
<text x="230" y="224" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Reflected Γ·V+</text>
<line x1="350" y1="70" x2="560" y2="70" stroke="currentColor" stroke-width="2" marker-end="url(#arrT)" />
<text x="455" y="62" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Transmitted T·V+</text>

<text x="380" y="256" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Γ = (60 − 120)/(60 + 120) = −0.333 T = 1 + Γ = 0.667</text>

<text x="380" y="280" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">The load is matched to Line 2, so the only reflection comes from the 120 Ω to 60 Ω junction</text>

</svg>

### Diagram: Transmission Line Design Flow

```mermaid
flowchart TD
    A["Define signal: bit rate, rise time tr, cable length"] --> B{"One-way delay > tr/6 (distributed behavior)?"}
    B -->|No| C["Lumped model adequate: termination optional, verify noise margin"]
    B -->|Yes| D["Select cable with Z0 matching the standard (100, 120 ohm ...)"]
    D --> E{"Point-to-point or multidrop?"}
    E -->|Point-to-point| F["Series or parallel termination per signaling standard"]
    E -->|Multidrop| G["Linear bus: terminate both physical ends only, keep stubs short"]
    F --> H["Check connectors, splices, cable changes for discontinuities"]
    G --> H
    H --> I["Verify with TDR and waveform capture: ringing, overshoot, edge quality"]
    I --> J{"Reflections within margin?"}
    J -->|Yes| K["Design accepted"]
    J -->|No| L["Fix termination, shorten stubs, correct topology or cable"]
    L --> H
```

### Worked Examples

**Example 1: Characteristic Impedance from Per-Unit-Length Parameters**

A lossless twisted pair has $L' = 600\ \text{nH/m}$ and $C' = 42\ \text{pF/m}$.

$$Z_0 = \sqrt{\frac{600\times10^{-9}}{42\times10^{-12}}} = \sqrt{14286} \approx 119.5\ \Omega$$



$$v_p = \frac{1}{\sqrt{L'C'}} = \frac{1}{\sqrt{(600\times10^{-9})(42\times10^{-12})}} \approx 1.99\times10^{8}\ \text{m/s} \quad (VF \approx 0.66)$$



$$t_{pd} = \sqrt{L'C'} \approx 5.02\ \text{ns/m}$$

This is consistent with a 120 $\Omega$ RS-485 or CAN cable.

**Example 2: Complex $Z_0$ and Attenuation at a Given Frequency**

A cable has $R' = 0.1\ \Omega/\text{m}$, $L' = 0.5\ \mu\text{H/m}$, $G' = 0$, and $C' = 50\ \text{pF/m}$, evaluated at $f = 10\ \text{MHz}$ ($\omega = 6.283\times10^{7}$ rad/s).

- $\omega L' = 31.4\ \Omega/\text{m}$, which is much larger than $R' = 0.1\ \Omega/\text{m}$, so the low-loss approximation applies.
- $Z_0 \approx \sqrt{L'/C'} = \sqrt{10^4} = 100\ \Omega$.
- $\alpha \approx \dfrac{R'}{2Z_0} = \dfrac{0.1}{200} = 5\times10^{-4}\ \text{Np/m}$, which is $4.34\times10^{-3}\ \text{dB/m}$ (about 0.43 dB per 100 m).
- $\beta = \omega\sqrt{L'C'} = 6.283\times10^{7}\times5\times10^{-9} = 0.314\ \text{rad/m}$, so $\lambda = 2\pi/\beta = 20\ \text{m}$.

**Example 3: Critical Length for a CAN Edge**

A CAN node has a 25 ns rise time driving a cable with $t_{pd} = 5\ \text{ns/m}$.

$$\ell_{crit} \approx \frac{t_r}{6\,t_{pd}} = \frac{25}{6\times5} \approx 0.83\ \text{m}$$

Beyond roughly 0.8 m, the cable should be treated as a transmission line by this rule of thumb, so stubs longer than this must be avoided at the 25 ns edge rate. Specified CAN stub limits take priority [Inference].

**Example 4: Reflection from a Misterminated RS-485 Line**

A 120 $\Omega$ cable is terminated at one end with 120 $\Omega$ and at the other end with an extra 120 $\Omega$ resistor in parallel with the first (an installer added a third termination), giving 60 $\Omega$ at one location.

$$\Gamma = \frac{60 - 120}{60 + 120} = -0.333$$

About one third of the incident voltage returns with inverted polarity. The return loss is 9.54 dB and the VSWR is 2.0. Whether this produces errors depends on the edge rate, the bit time, and receiver margins.

**Example 5: Step Response with Source and Load Mismatch**

A driver with $V_s = 3.3\ \text{V}$ and $R_s = 20\ \Omega$ drives a 50 $\Omega$ line with a high-impedance (open) receiver ($\Gamma_L \approx +1$). The one-way delay is $T_d$.

$$V_{launch} = 3.3\times\frac{50}{20 + 50} \approx 2.357\ \text{V}$$



$$\Gamma_S = \frac{20 - 50}{20 + 50} = -0.4286 \qquad \Gamma_L \approx +1$$

- At $t = T_d$: the load sees $V_{launch}(1 + \Gamma_L) \approx 4.714\ \text{V}$ (overshoot above the 3.3 V supply).
- At $t = 2T_d$: the reflected wave of 2.357 V arrives at the source and reflects with $\Gamma_S$, producing $-1.010\ \text{V}$.
- At $t = 3T_d$: the load sees $4.714 - 2.020 = 2.694\ \text{V}$ (undershoot below the final value).
- The waveform rings and settles to $3.3\ \text{V}$.

This behavior illustrates why a series resistor of about 30 $\Omega$ added to the driver (making $R_s \approx Z_0$) eliminates the ringing in point-to-point links. The overshoot and undershoot values are idealized and depend on driver output characteristics, which are nonlinear in real devices [Inference].

**Example 6: Quarter-Wave Transformer**

A 50 $\Omega$ line must be matched to a 200 $\Omega$ resistive load at 100 MHz using a quarter-wave section with $VF = 0.66$.

$$Z_{0T} = \sqrt{50\times200} = 100\ \Omega$$



$$\ell = \frac{\lambda}{4} = \frac{0.66\times3\times10^{8}}{4\times10^{8}} = 0.495\ \text{m}$$

**Example 7: Input Impedance of a Short Stub**

An open-circuited stub of 120 $\Omega$ line, with a length of $\lambda/8$ at the operating frequency, has:

$$Z_{in} = -jZ_0\cot(\beta\ell) = -j(120)\cot(45^\circ) = -j120\ \Omega$$

It is capacitive with a magnitude equal to $Z_0$.

**Example 8: Open-Circuit Test**

An impedance analyzer measures, at 1 MHz, $Z_{oc} = 0 - j\,40\ \Omega$ and $Z_{sc} = 0 + j\,250\ \Omega$ for a short sample of cable.

$$Z_0 = \sqrt{Z_{oc}Z_{sc}} = \sqrt{(-j40)(j250)} = \sqrt{10000} = 100\ \Omega$$

**Example 9: TDR Distance to a Fault**

A TDR (cable velocity factor set to 0.66) shows an open-circuit reflection arriving 600 ns after the launch edge.

$$d = \frac{(0.66)(3\times10^{8})(600\times10^{-9})}{2} = 59.4\ \text{m}$$

A 59.4 m fault location is obtained, subject to the accuracy of the velocity-factor setting.

**Example 10: Impedance from a TDR Reflection**

A TDR with a 50 $\Omega$ reference measures a reflection coefficient $\rho = -0.2$ from a section of cable.

$$Z = 50\times\frac{1 - 0.2}{1 + 0.2} = 50\times\frac{0.8}{1.2} \approx 33.3\ \Omega$$

The section has lower impedance than the reference, which shows as a downward step on the TDR trace.

**Example 11: Coax Impedance**

A coaxial cable has inner conductor diameter $d = 0.9\ \text{mm}$, dielectric inner diameter $D = 3.0\ \text{mm}$, and polyethylene dielectric ($\varepsilon_r = 2.25$).

$$Z_0 = \frac{60}{\sqrt{2.25}}\ln\!\left(\frac{3.0}{0.9}\right) = 40\times1.204 \approx 48.2\ \Omega$$



$$VF = \frac{1}{\sqrt{2.25}} = 0.667$$

**Example 12: Junction of Three Lines**

A wave on a 120 $\Omega$ trunk reaches a junction where two additional 120 $\Omega$ branches (each terminated by its own matched load) are connected in parallel with the continuing path. The impedance seen by the arriving wave at the junction is the parallel of three 120 $\Omega$ lines.

$$Z_{junction} = \frac{120}{3} = 40\ \Omega \qquad \Gamma = \frac{40 - 120}{40 + 120} = -0.5$$

Half of the incident voltage returns inverted. This explains why star topologies on RS-485 and CAN perform poorly at speed compared with linear buses.

### Code Example: Transmission Line Calculators and Bounce Simulation

```python
import math
import numpy as np

# 1. Characteristic impedance, velocity and delay from per-unit-length parameters
def line_params(R, L, G, C, f):
    w = 2 * math.pi * f
    Z0 = np.sqrt((R + 1j * w * L) / (G + 1j * w * C))
    gamma = np.sqrt((R + 1j * w * L) * (G + 1j * w * C))
    alpha_db_per_m = 8.686 * gamma.real
    vp = w / gamma.imag
    return Z0, alpha_db_per_m, vp

Z0, a_db, vp = line_params(R=0.1, L=0.5e-6, G=0.0, C=50e-12, f=10e6)
print(f"Z0 = {Z0.real:.2f} {Z0.imag:+.2f}j ohm, alpha = {a_db*100:.3f} dB/100 m, vp = {vp:.3e} m/s")

# 2. Reflection coefficient, VSWR, return loss
def reflection(ZL, Z0):
    g = (ZL - Z0) / (ZL + Z0)
    vswr = (1 + abs(g)) / (1 - abs(g))
    rl = float("inf") if g == 0 else -20 * math.log10(abs(g))
    return g, vswr, rl

for ZL in (60.0, 120.0, 240.0):
    g, vswr, rl = reflection(ZL, 120.0)
    print(f"ZL={ZL:6.1f}: gamma={g:+.3f}, VSWR={vswr:.2f}, RL={rl:.2f} dB")

# 3. Lossless input impedance of a terminated line
def zin_lossless(ZL, Z0, beta_l):
    t = math.tan(beta_l)
    return Z0 * (ZL + 1j * Z0 * t) / (Z0 + 1j * ZL * t)

z = zin_lossless(ZL=200.0, Z0=100.0, beta_l=math.pi / 2)   # quarter-wave
print(f"Quarter-wave Zin for ZL=200, Z0=100: {z.real:.2f} {z.imag:+.2f}j ohm")

# 4. Bounce diagram: voltage at the load versus time (steps of Td)
def bounce(Vs, Rs, Z0, RL, n=8):
    gS = (Rs - Z0) / (Rs + Z0)
    gL = (RL - Z0) / (RL + Z0)
    V_launch = Vs * Z0 / (Rs + Z0)
    vL, wave = [], V_launch
    total = 0.0
    for k in range(n):
        total += wave * (1 + gL)      # load voltage after k-th arrival
        vL.append(total)
        wave = wave * gL * gS         # next incident wave at the load
    return vL

vl = bounce(Vs=3.3, Rs=20.0, Z0=50.0, RL=1e9)
print("Load voltage at t = Td, 3Td, 5Td, ...:", ", ".join(f"{v:.3f}" for v in vl))
print(f"DC final value (open load): {3.3:.3f} V")
```

**Output**

```text
Z0 = 100.00 -0.16j ohm, alpha = 0.434 dB/100 m, vp = 1.999e+08 m/s
ZL=  60.0: gamma=-0.333, VSWR=2.00, RL=9.54 dB
ZL=120.0: gamma=+0.000, VSWR=1.00, RL=inf dB
ZL=240.0: gamma=+0.333, VSWR=2.00, RL=9.54 dB
Quarter-wave Zin for ZL=200, Z0=100: 50.00 +0.00j ohm
Load voltage at t = Td, 3Td, 5Td, ...: 4.714, 2.694, 3.559, 3.188, 3.347, 3.279, 3.308, 3.296
DC final value (open load): 3.300 V
```

The printed digits are shown to the precision typical of this setup, and the last digits can differ slightly by platform and numerical-library version. The bounce simulation uses a very large load resistance to represent an open receiver, and the idealized, linear driver model ignores nonlinear device behavior [Inference].

### Measurement Practice

| Measurement | Instrument | Notes |
| --- | --- | --- |
| Fault location, discontinuities | TDR, or an OTDR-like cable tester for copper | Set the correct velocity factor, and use a fast enough edge for the needed spatial resolution |
| Characteristic impedance, attenuation, return loss | Vector network analyzer (VNA) | Calibrate to the cable-end connectors, and use time-domain gating when needed |
| Cable certification (insertion loss, return loss, NEXT) | Handheld certifier | Tests against category limit lines |
| Reflection and ringing on a live bus | Oscilloscope with a high-impedance probe or differential probe | Probe loading and ground-lead inductance can distort fast edges |
| DC termination check | Multimeter (power off) | A correctly terminated 120 $\Omega$ bus reads about 60 $\Omega$ between the signal wires |
| Eye diagram and jitter | High-bandwidth oscilloscope, bus analyzer | Reveals ISI from reflections and dispersion |

Results vary with instrument bandwidth, probing, calibration, temperature, and cable condition.

### Common Pitfalls

- **Treating $Z_0$ as a measurable DC resistance:** an ohmmeter cannot read the characteristic impedance of a cable.
- **Believing a longer cable has a different $Z_0$:** length changes delay and attenuation, not $Z_0$.
- **Terminating at intermediate nodes:** extra terminators on a multidrop bus overload the drivers and distort signal levels.
- **Omitting termination on fast or long buses:** reflections produce ringing and bit errors.
- **Long stubs and star topologies:** tap points create impedance discontinuities that reflect fast edges.
- **Mixing cable types or impedances:** each junction between different $Z_0$ values reflects, with $\Gamma = (Z_{02} - Z_{01})/(Z_{02} + Z_{01})$.
- **Ignoring edge rate:** a slow bit rate with fast edges still excites transmission-line effects.
- **Series-terminating a multidrop bus:** intermediate receivers see the stepped waveform of the incident wave and can mis-sample.
- **Using a single resistor and assuming common mode is terminated:** the termination handles the differential mode only.
- **Wrong velocity factor in TDR:** distance readings scale directly with the setting.
- **Damaged or kinked cable:** localized geometry changes alter $Z_0$ and cause reflections, even when the cable passes a DC continuity test.
- **Assuming the lossless formulas hold everywhere:** at low frequency, or over long, lossy runs, $Z_0$ is complex and attenuation matters.

Actual behavior varies by cable, transceiver, topology, and installation. Consult the relevant standard and device datasheet.

**Key Points**

- A conductor pair behaves as a transmission line when its delay is comparable to the signal's rise time (about $\ell > \lambda/10$ or a one-way delay above roughly $t_r/6$), and edge rate matters more than bit rate.
- The distributed model with $R'$, $L'$, $G'$, $C'$ yields the telegrapher's equations and wave solutions with $\gamma = \sqrt{(R' + j\omega L')(G' + j\omega C')} = \alpha + j\beta$.
- Characteristic impedance $Z_0 = \sqrt{(R' + j\omega L')/(G' + j\omega C')}$ tends to $\sqrt{L'/C'}$ at high frequency. It depends on geometry and materials, not length, and cannot be read with an ohmmeter.
- Propagation velocity is $v_p = 1/\sqrt{L'C'} = c\cdot VF$, and delay per unit length is $t_{pd} = \sqrt{L'C'}$.
- A load $Z_L \neq Z_0$ reflects with $\Gamma = (Z_L - Z_0)/(Z_L + Z_0)$. VSWR, return loss, and mismatch loss follow from $|\Gamma|$.
- Step-response ringing results from repeated reflections between a mismatched source and load, and the bounce diagram predicts the staircase of voltages.
- Terminate multidrop buses only at the two physical ends, use a linear topology, keep stubs short, and use cable whose $Z_0$ matches the standard.
- A resistor across a differential pair terminates only the differential mode, and $Z_{diff} = 2Z_{odd}$.
- TDR locates impedance discontinuities by delay ($d = v_p\Delta t/2$) and gives their impedance from $Z = Z_{ref}(1 + \rho)/(1 - \rho)$.
- Quarter-wave sections, stubs, and the Smith chart apply input-impedance relations for line segments in RF and high-speed work.

**Conclusion**

Transmission line theory explains why wires that behave perfectly at DC become complicated at fast edge rates: signals propagate as waves with finite velocity, and every impedance discontinuity reflects part of the energy. The characteristic impedance $Z_0$, set by cable geometry and dielectric, provides the single parameter against which terminations, connectors, stubs, and cable transitions are judged. With the reflection coefficient, bounce diagrams, input-impedance relations, and TDR measurements, an engineer can predict ringing, select terminations, set topology rules for RS-485, CAN, PROFIBUS, and Industrial Ethernet, and locate faults in installed cable. Always confirm exact limits against the applicable protocol standard, cable datasheet, and device specification.

**Related Topics**

- Reflections, termination, and stub rules for RS-485, CAN, and PROFIBUS buses
- Differential signaling, balance, and common-mode rejection
- Decibels, insertion loss, return loss, and cable attenuation
- Frequency, bandwidth, and rise time relationships
- Skin effect, dielectric loss, and cable construction
- Eye diagrams, intersymbol interference, and equalization
- Smith chart matching and S-parameter measurements
- Crosstalk (NEXT, FEXT) and cable shielding effectiveness
- PCB high-speed layout: microstrip, stripline, and controlled impedance
- Cable certification and TDR-based troubleshooting in industrial installations