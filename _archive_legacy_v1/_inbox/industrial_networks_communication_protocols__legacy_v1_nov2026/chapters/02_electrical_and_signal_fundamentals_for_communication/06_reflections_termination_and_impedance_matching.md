## Reflections, Termination, and Impedance Matching


### Overview

When a signal travels along a cable or trace, it propagates as a wave with finite velocity. Wherever the impedance seen by that wave changes (at a connector, a tap, a cable-type change, or the end of the line), part of the wave's energy is **reflected** back toward the source. These reflections distort edges, cause ringing, narrow the timing and voltage margins of the receiver, and raise electromagnetic emissions. **Termination** is the practice of absorbing the wave at the end of the line (or damping it at the source) so that little energy returns. **Impedance matching** is the broader discipline of making source, line, and load impedances compatible so that reflections are suppressed (for signal integrity) or power transfer is maximized (for RF and power applications).

This reference covers:

- The physical origin of reflections and the reflection and transmission coefficients
- Time-domain behavior: step launch, bounce diagrams, ringing, and settling
- Frequency-domain measures: return loss, VSWR, and mismatch loss
- Termination methods: parallel, series, Thevenin, AC, diode, differential, and split termination
- Termination and topology rules for RS-485, CAN, PROFIBUS, FOUNDATION Fieldbus, and Industrial Ethernet
- Stubs, taps, and star topologies, and how to quantify their effect
- Matching techniques: resistive pads, quarter-wave transformers, tapered lines, stub matching, and lumped L-networks
- Power-transfer matching versus signal-integrity matching
- Worked examples, a simulation script, measurement and troubleshooting, and common pitfalls

### Quantity Summary

| Quantity | Symbol / Unit | Meaning |
| --- | --- | --- |
| Characteristic impedance | $Z_0$ ($\Omega$) | Ratio of voltage to current of a single traveling wave on the line |
| Source impedance | $Z_S$ or $R_S$ ($\Omega$) | Output impedance of the driver |
| Load impedance | $Z_L$ or $R_L$ ($\Omega$) | Input impedance of the receiver and termination |
| Reflection coefficient | $\Gamma$ (dimensionless) | Ratio of reflected to incident voltage wave |
| Transmission coefficient | $T$ (dimensionless) | Ratio of transmitted to incident voltage wave, $T = 1 + \Gamma$ |
| One-way delay | $T_d$ (s) | Time for a wave to travel the line length, $T_d = \ell\,t_{pd}$ |
| Rise time | $t_r$ (s) | Edge duration, usually 10% to 90% |
| Return loss | $RL$ (dB) | $-20\log_{10}\lvert\Gamma\rvert$, higher is better |
| VSWR | (dimensionless) | $(1+\lvert\Gamma\rvert)/(1-\lvert\Gamma\rvert)$, 1.0 is a perfect match |
| Mismatch loss | $ML$ (dB) | Power lost to reflection at an interface |

### Physical Origin of Reflections

**Refresher: characteristic impedance.** The characteristic impedance $Z_0$ of a transmission line is the ratio of voltage to current for a single wave traveling in one direction. At high frequency it approaches $\sqrt{L'/C'}$, where $L'$ and $C'$ are the inductance and capacitance per unit length. It depends on cable geometry and dielectric, not on cable length.

A traveling wave carries voltage and current in the ratio $Z_0$. At a load, the ratio of total voltage to total current must equal the load impedance $Z_L$. If $Z_L \neq Z_0$, the incident wave alone cannot satisfy this boundary condition, so a **reflected wave** is generated that makes the totals consistent.

#### Reflection and Transmission Coefficients

$$\Gamma = \frac{Z_L - Z_0}{Z_L + Z_0}$$

At an interface between two lines of impedance $Z_{01}$ (incident side) and $Z_{02}$:

$$\Gamma = \frac{Z_{02} - Z_{01}}{Z_{02} + Z_{01}} \qquad T = 1 + \Gamma = \frac{2Z_{02}}{Z_{02} + Z_{01}}$$

The total voltage at the interface is the incident voltage times $(1 + \Gamma)$, and the total current is the incident current times $(1 - \Gamma)$.

| Load condition | $\Gamma$ | Reflected polarity | Typical consequence |
| --- | --- | --- | --- |
| Matched, $Z_L = Z_0$ | 0 | None | Clean edge |
| Open circuit, $Z_L \to \infty$ | +1 | Same | Voltage doubles at the end |
| Short circuit, $Z_L = 0$ | −1 | Inverted | Voltage at the end is zero |
| $Z_L > Z_0$ | 0 to +1 | Same | Overshoot |
| $Z_L < Z_0$ | −1 to 0 | Inverted | Undershoot or dip |
| Capacitive load | Starts near −1, relaxes toward the DC value | Inverted, then fades | Edge slows with an initial dip |
| Inductive load | Starts near +1, relaxes toward the DC value | Same, then fades | Spike on the edge |

A **series** impedance step (for example, a connector with excess inductance) tends to produce a positive then fading reflection, and a **shunt** discontinuity (for example, a stub or a connector with excess capacitance) tends to produce a negative reflection. This is the basis for reading TDR traces.

#### Energy and Power Relationships

$$P_{inc} = \frac{|V^{+}|^2}{2Z_0} \qquad P_{refl} = |\Gamma|^2 P_{inc} \qquad P_{load} = \left(1 - |\Gamma|^2\right)P_{inc}$$

Return loss and mismatch loss:

$$RL_{dB} = -20\log_{10}|\Gamma| \qquad ML_{dB} = -10\log_{10}\!\left(1 - |\Gamma|^2\right)$$

| $\lvert\Gamma\rvert$ | VSWR | Return loss | Reflected power | Mismatch loss |
| --- | --- | --- | --- | --- |
| 0.05 | 1.11 | 26.0 dB | 0.25% | 0.011 dB |
| 0.1 | 1.22 | 20.0 dB | 1% | 0.044 dB |
| 0.2 | 1.50 | 14.0 dB | 4% | 0.177 dB |
| 0.333 | 2.00 | 9.54 dB | 11.1% | 0.512 dB |
| 0.5 | 3.00 | 6.02 dB | 25% | 1.25 dB |
| 0.8 | 9.00 | 1.94 dB | 64% | 4.44 dB |

Small mismatches cost very little power but can still cause significant waveform distortion, which is why reflections are primarily a signal-integrity problem for digital links.

#### Diagram: Reflection and Transmission at an Interface

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 310" width="760" height="310" role="img">
<title>Reflection and Transmission at an Interface (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Reflection and Transmission at an Interface (svg_diagram)</text>
<line x1="40" y1="120" x2="360" y2="120" stroke="currentColor" stroke-width="2" />
<line x1="40" y1="160" x2="360" y2="160" stroke="currentColor" stroke-width="2" />
<text x="200" y="145" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Z01 = 120 Ω</text>
<line x1="360" y1="105" x2="360" y2="175" stroke="currentColor" stroke-width="2" stroke-dasharray="5 4" />
<text x="360" y="94" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Interface</text>
<line x1="360" y1="120" x2="720" y2="120" stroke="currentColor" stroke-width="2" />
<line x1="360" y1="160" x2="720" y2="160" stroke="currentColor" stroke-width="2" />
<text x="540" y="145" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Z02 = 60 Ω</text>
<line x1="70" y1="70" x2="340" y2="70" stroke="currentColor" stroke-width="2" marker-end="url(#arrRT)" />
<text x="205" y="62" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Incident V+</text>
<line x1="340" y1="205" x2="70" y2="205" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arrRT)" />
<text x="205" y="224" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Reflected Γ·V+</text>
<line x1="390" y1="70" x2="700" y2="70" stroke="currentColor" stroke-width="2" marker-end="url(#arrRT)" />
<text x="545" y="62" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Transmitted T·V+</text>

<text x="380" y="262" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Γ = (60 − 120)/(60 + 120) = −0.333 T = 1 + Γ = 0.667</text>

<text x="380" y="286" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">A drop in impedance gives a negative (inverted) reflection</text>

</svg>

### When Reflections Matter

**Refresher: electrical length.** A conductor pair behaves as a transmission line, rather than a lumped wire, when its propagation delay is not negligible compared with the signal's rise time. Common rules of thumb call for transmission-line treatment when the one-way delay exceeds about one-sixth of the rise time, or when the length exceeds about one-tenth of the wavelength of the highest significant frequency.

$$\ell_{crit} \approx \frac{t_r}{6\,t_{pd}} \qquad f_{knee} \approx \frac{0.5}{t_r}$$

| Rise time $t_r$ | Knee frequency | Critical length at $t_{pd} = 5$ ns/m |
| --- | --- | --- |
| 100 ns | 5 MHz | 3.3 m |
| 25 ns | 20 MHz | 0.83 m |
| 5 ns | 100 MHz | 0.17 m |
| 1 ns | 500 MHz | 0.033 m |

These are engineering estimates, not exact boundaries [Inference]. The relevant quantity is the **edge rate**, not the bit rate. A 9.6 kbit/s RS-485 link with a driver whose edges are 100 ns can still exhibit reflections on a long cable, although the reflections decay long before the receiver samples the bit and are therefore usually harmless at that bit rate.

#### Reflections versus Bit Time

Reflections corrupt data only if they are present at the **sampling instant**. If the round-trip delay $2T_d$ is much shorter than the bit time $T_b$, ringing settles before sampling. If $2T_d$ is comparable to or longer than $T_b$, reflections can overlap adjacent bits and cause intersymbol interference (ISI).

| Condition | Typical effect |
| --- | --- |
| $2T_d \ll T_b$ and edges moderate | Reflections settle before sampling, and termination may be optional |
| $2T_d \approx T_b$ | Echo from one bit lands on the next bit, so termination is needed |
| $2T_d > T_b$ | Echoes span multiple bits, and mismatches cause severe ISI |

### Time-Domain Behavior: Step Launch and Bounce Diagram

#### Launch Voltage

A driver with open-circuit voltage $V_s$ and source resistance $R_S$ feeding a line with impedance $Z_0$ launches an initial step set by a voltage divider:

$$V_{launch} = V_s\,\frac{Z_0}{R_S + Z_0}$$

The step travels to the load, reflects with $\Gamma_L$, returns to the source, reflects with $\Gamma_S$, and repeats. Each round trip takes $2T_d$.

$$\Gamma_S = \frac{R_S - Z_0}{R_S + Z_0} \qquad \Gamma_L = \frac{R_L - Z_0}{R_L + Z_0}$$

#### Voltage at the Load

After $n$ arrivals at the load, the load voltage is the accumulated sum:

$$V_L(t) = V_{launch}(1 + \Gamma_L)\left[1 + \Gamma_L\Gamma_S + (\Gamma_L\Gamma_S)^2 + \dots\right]$$

The series converges to the DC divider value when $|\Gamma_L\Gamma_S| < 1$:

$$V_L(\infty) = V_s\,\frac{R_L}{R_S + R_L}$$

The number of round trips needed to settle within a fraction $\epsilon$ of the final value is approximately:

$$n \approx \frac{\ln\epsilon}{\ln|\Gamma_L\Gamma_S|}$$

#### Waveform Shapes

| Source and load | Waveform at the load |
| --- | --- |
| $\Gamma_S < 0$, $\Gamma_L > 0$ (low-impedance driver, high-impedance receiver) | Ringing: overshoot, then undershoot, converging to the final value |
| $\Gamma_S > 0$, $\Gamma_L > 0$ (high-impedance driver and load) | Staircase approach from below, with slow rise |
| $\Gamma_S = 0$ (source matched) | A single reflection from the load, which the source absorbs |
| $\Gamma_L = 0$ (load matched) | No reflection, clean step |
| $\Gamma_S < 0$, $\Gamma_L < 0$ | Staircase with alternating undershoot at intermediate steps |

#### Diagram: Bounce Sequence

```mermaid
sequenceDiagram
    participant S as Source (Rs, Gamma_S)
    participant L as Load (RL, Gamma_L)
    S->>L: t=0: launch V1 = Vs*Z0/(Rs+Z0)
    Note over L: t=Td: VL = V1*(1+Gamma_L)
    L-->>S: reflected wave V2 = Gamma_L*V1
    Note over S: t=2Td: wave reaches the source
    S->>L: re-reflected wave V3 = Gamma_S*V2
    Note over L: t=3Td: load voltage steps again
    L-->>S: reflected wave V4 = Gamma_L*V3
    Note over S: Each round trip adds 2Td. The sum converges to the DC divider value
```

### Termination Methods

Termination controls reflections by making one end of the line (or both) appear to the wave as a match to $Z_0$.

| Method | Placement | Value | Advantages | Drawbacks |
| --- | --- | --- | --- | --- |
| Parallel (end) termination | At the receiver, across the line to a reference | $R_T = Z_0$ | Absorbs the wave fully, works for multidrop buses | Constant DC current, reduced swing |
| Series (source) termination | Near the driver, in series with the output | $R_{ser} = Z_0 - R_{drv}$ | Low power, no DC load | Point-to-point only, and the wave is incomplete until the reflection returns |
| Thevenin termination | Divider from supply to ground at the receiver | $R_1 \parallel R_2 = Z_0$ | Sets a bias level, can improve noise margin | Higher power, loads the driver |
| AC (RC) termination | Resistor in series with a capacitor at the receiver | $R = Z_0$, $C$ sized to the edge rate | No DC power | Capacitor must be large enough to pass the edge, so it is edge-rate dependent |
| Diode (clamp) termination | Clamp diodes to supply and ground | n/a | Limits overshoot and undershoot | Does not absorb energy, adds capacitance, and rings may persist |
| Differential termination | Across a differential pair | $R_T = Z_{diff}$ | Standard for RS-485, CAN, LVDS, Ethernet | Terminates the differential mode only |
| Split (common-mode) termination | Two resistors with a capacitor to ground at the midpoint | $2\times Z_{diff}/2$ plus capacitor | Absorbs both modes at high speed | Extra parts, capacitor value must suit the edge rate |

#### Parallel Termination Details

A resistor equal to $Z_0$ makes $\Gamma_L = 0$, so the incident wave is absorbed. The receiver sees the full launch voltage after a single delay $T_d$. For a driver with source resistance $R_S$, the swing at the receiver is:

$$V_{swing} = V_s\,\frac{Z_0}{R_S + Z_0}$$

The driver must be able to supply the DC current through the termination:

$$I_{drive} = \frac{V_{high}}{R_S + R_T}$$

For differential links the driver must deliver the specified differential voltage into the **parallel combination** of the two end terminations (for example, a 60 $\Omega$ load for a 120 $\Omega$ bus with two terminators), which is why RS-485 drivers are specified into 54 $\Omega$.

#### Series Termination Details

Choose $R_{ser}$ so that $R_{drv} + R_{ser} = Z_0$. The wave launched onto the line is half the source swing. It reaches the high-impedance receiver and reflects with $\Gamma_L \approx +1$, doubling the voltage there to full swing. The reflected wave then returns to the source, where it is absorbed because $\Gamma_S = 0$.

| Property | Result |
| --- | --- |
| Receiver at the far end | Sees full swing after $T_d$ |
| Midline taps | See a half-amplitude step for $2(T_d - T_{tap})$ before the reflection passes, which can mis-sample |
| Suitable topology | Point-to-point only |
| Static power | None |

Series termination fails on multidrop buses because an intermediate receiver sees the half-swing launched step first and the full-swing level only after the reflection passes, so it may sample incorrectly.

#### Thevenin Termination Details

$$R_{Th} = R_1 \parallel R_2 = Z_0 \qquad V_{Th} = V_{cc}\,\frac{R_2}{R_1 + R_2}$$

Thevenin termination sets both the termination impedance and a DC bias level, which is useful for biasing a line to a defined idle level. The cost is a standing current $V_{cc}/(R_1 + R_2)$.

#### AC Termination Details

The series capacitor blocks DC and must be large enough to look like a short for the significant edge frequencies, while small enough to avoid long charge and discharge times. A common starting point is a time constant much longer than the round-trip delay but shorter than the shortest pulse:

$$2T_d \ll R_T C \ll T_{b,min}$$

This is a design heuristic [Inference]. Very long runs of the same bit value let the capacitor discharge, shifting the DC level, so AC termination suits DC-balanced codes better than raw NRZ.

#### Differential and Split Termination

A single resistor across a differential pair terminates the differential mode. Common-mode currents see an open circuit and can reflect. Split termination uses two resistors, each $Z_{diff}/2$, with the midpoint decoupled to ground (or to a reference) through a capacitor. It provides a low-impedance path for common-mode noise and dampens common-mode ringing.

$$R_{split} = \frac{Z_{diff}}{2} \qquad C_{split} \gtrsim 4.7\ \text{nF to }100\ \text{nF (typical, edge-rate dependent)}$$

The capacitor value is a typical design range and should be set from the specific transceiver datasheet and application note [Inference].

#### Diagram: Termination Schemes

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" role="img">
<title>Common Termination Schemes (svg_diagram)</title>
<text x="400" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Common Termination Schemes (svg_diagram)</text>

<text x="200" y="56" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Parallel (end)</text>

<rect x="20" y="75" width="50" height="40" fill="none" stroke="currentColor" stroke-width="2" />

<text x="45" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Drv</text>

<line x1="70" y1="95" x2="300" y2="95" stroke="currentColor" stroke-width="2" />

<line x1="300" y1="95" x2="300" y2="115" stroke="currentColor" stroke-width="2" />

<rect x="290" y="115" width="20" height="40" fill="none" stroke="currentColor" stroke-width="2" />

<text x="325" y="140" font-family="sans-serif" font-size="12" fill="currentColor">R = Z0</text>

<line x1="300" y1="155" x2="300" y2="170" stroke="currentColor" stroke-width="2" />

<line x1="285" y1="170" x2="315" y2="170" stroke="currentColor" stroke-width="2" />

<text x="190" y="85" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Z0 line</text>

<text x="600" y="56" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Series (source)</text>

<rect x="420" y="75" width="50" height="40" fill="none" stroke="currentColor" stroke-width="2" />

<text x="445" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Drv</text>

<line x1="470" y1="95" x2="500" y2="95" stroke="currentColor" stroke-width="2" />

<rect x="500" y="85" width="40" height="20" fill="none" stroke="currentColor" stroke-width="2" />

<text x="520" y="78" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Rser</text>

<line x1="540" y1="95" x2="740" y2="95" stroke="currentColor" stroke-width="2" />

<text x="640" y="85" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">Z0 line</text>

<text x="760" y="99" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Rx</text>

<text x="200" y="226" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Differential (across pair)</text>

<rect x="20" y="245" width="50" height="60" fill="none" stroke="currentColor" stroke-width="2" />

<text x="45" y="280" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Drv</text>

<line x1="70" y1="258" x2="300" y2="258" stroke="currentColor" stroke-width="2" />

<line x1="70" y1="292" x2="300" y2="292" stroke="currentColor" stroke-width="2" />

<line x1="300" y1="258" x2="300" y2="265" stroke="currentColor" stroke-width="2" />

<rect x="290" y="265" width="20" height="20" fill="none" stroke="currentColor" stroke-width="2" />

<line x1="300" y1="285" x2="300" y2="292" stroke="currentColor" stroke-width="2" />

<text x="325" y="280" font-family="sans-serif" font-size="12" fill="currentColor">R = Zdiff</text>

<text x="600" y="226" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="currentColor">Split (common-mode aware)</text>

<rect x="420" y="245" width="50" height="60" fill="none" stroke="currentColor" stroke-width="2" />

<text x="445" y="280" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Drv</text>

<line x1="470" y1="258" x2="700" y2="258" stroke="currentColor" stroke-width="2" />

<line x1="470" y1="292" x2="700" y2="292" stroke="currentColor" stroke-width="2" />

<line x1="700" y1="258" x2="700" y2="262" stroke="currentColor" stroke-width="2" />

<rect x="690" y="262" width="20" height="14" fill="none" stroke="currentColor" stroke-width="2" />

<line x1="700" y1="276" x2="700" y2="284" stroke="currentColor" stroke-width="2" />

<rect x="690" y="284" width="20" height="14" fill="none" stroke="currentColor" stroke-width="2" />

<line x1="700" y1="298" x2="700" y2="292" stroke="currentColor" stroke-width="2" />

<line x1="700" y1="280" x2="740" y2="280" stroke="currentColor" stroke-width="2" />

<line x1="740" y1="272" x2="740" y2="288" stroke="currentColor" stroke-width="2" />

<line x1="750" y1="272" x2="750" y2="288" stroke="currentColor" stroke-width="2" />

<line x1="750" y1="280" x2="775" y2="280" stroke="currentColor" stroke-width="2" />

<line x1="765" y1="280" x2="765" y2="296" stroke="currentColor" stroke-width="2" />

<line x1="755" y1="296" x2="775" y2="296" stroke="currentColor" stroke-width="2" />

<text x="640" y="325" text-anchor="middle" font-family="sans-serif" font-size="11" fill="currentColor">2 × Zdiff/2 with capacitor to reference</text>

<text x="400" y="372" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Parallel and differential terminations absorb at the receiver, while series termination damps at the source</text>

</svg>

### Termination Rules for Industrial Buses

#### General Multidrop Bus Rules

1. Terminate at the **two physical ends** of the linear trunk only, with a value equal to the cable $Z_0$ (or the value the standard specifies).
2. Do not terminate intermediate nodes, because every extra terminator lowers the bus load resistance and can exceed driver capability.
3. Keep **stubs** (drop cables) as short as the standard allows.
4. Use a **linear (daisy-chain)** topology. Stars create multiple branches that present parallel impedances at the junction.
5. Use cable whose $Z_0$ matches the standard, and avoid mixing cable types.
6. If the bus is permanently terminated inside devices, confirm that exactly two terminations are enabled.

#### Protocol-Specific Summary

| Protocol | Cable $Z_0$ | Termination | Notes |
| --- | --- | --- | --- |
| RS-485 / Modbus RTU | About 120 $\Omega$ | 120 $\Omega$ at each of two ends | Add fail-safe bias on the bus for a defined idle state |
| CAN (ISO 11898-2) | 120 $\Omega$ | 120 $\Omega$ at each of two ends | Power-off resistance across the pair reads about 60 $\Omega$ |
| PROFIBUS DP | About 135-165 $\Omega$ (type A) | Active network, typically 390 $\Omega$ / 220 $\Omega$ / 390 $\Omega$ from a 5 V supply | Termination must be powered, with the device or connector switch set only at segment ends |
| PROFIBUS PA, FOUNDATION Fieldbus H1 | About 100 $\Omega$ at 31.25 kHz | About 100 $\Omega$ in series with about 1 $\mu$F at each segment end | The series capacitor blocks DC so that the bus can carry power |
| Ethernet over twisted pair | 100 $\Omega$ differential | Integrated in the PHY and magnetics | No user termination, so the link relies on matched cable and connectors |
| Coax (legacy 10BASE2, RF) | 50 $\Omega$ or 75 $\Omega$ | Matched resistive terminator | Terminators at both cable ends |
| 4-20 mA current loop | Not a transmission-line application at DC | Sense resistor sets the load | Reflections are irrelevant at loop frequencies |

Verify exact values and tolerances against the protocol specification and device datasheets.

#### RS-485 Bias and Termination Interaction

When no driver is active, a terminated differential bus idles at about 0 V differential, which falls in the receiver's undefined region. A bias network pulls the lines to a valid idle polarity. The bias resistors load the bus and lower the net differential impedance, so the value should be set with termination in mind.

Example with a 5 V supply, two bias resistors $R_b = 560\ \Omega$ and a bus resistance of $60\ \Omega$ (two 120 $\Omega$ terminators in parallel):

$$R_{total} = 560 + 60 + 560 = 1180\ \Omega \qquad I = \frac{5}{1180} \approx 4.24\ \text{mA} \qquad V_{diff} = I\times60 \approx 0.254\ \text{V}$$

This exceeds the 200 mV receiver threshold, but with limited margin that node loading and supply tolerance reduce. Many modern transceivers include built-in fail-safe thresholds that remove the need for external bias [Inference, device dependent].

### Stubs, Taps, and Topology

#### Why Stubs Reflect

A stub is a short branch off the main trunk. At the tap point, the wave on the trunk sees the trunk continuing in parallel with the stub. If the stub is unterminated (open at its far end, as is typical for a receiver with high input impedance), the combination is a parallel capacitive discontinuity, and the wave sees a lower impedance momentarily, producing a negative reflection.

For a stub of the same $Z_0$ as the trunk that is terminated by its own matched load, the junction impedance for a wave arriving on the trunk is the parallel combination of the continuing trunk and the stub, so $Z_{junction} = Z_0/2$ and $\Gamma = -1/3$. For an unterminated stub, the effect depends on stub length relative to the edge:

| Stub length relative to edge | Effect |
| --- | --- |
| Round-trip stub delay $\ll t_r$ | Appears as a small lumped capacitance and adds minor edge slowing |
| Round-trip stub delay $\approx t_r$ | Visible notch or bump on the trunk waveform |
| Round-trip stub delay $> t_r$ | Distinct echo, severe distortion, and possible ISI |

#### Stub Length Estimate

$$2\,t_{pd}\,\ell_s < \frac{t_r}{4}\ \text{to}\ \frac{t_r}{10} \quad \Rightarrow \quad \ell_{s,max} \approx \frac{t_r}{8\,t_{pd}}\ \text{to}\ \frac{t_r}{20\,t_{pd}}$$

This is a heuristic [Inference]. Protocol standards (for example, CAN and PROFIBUS) give maximum stub lengths by bit rate, and those limits take priority.

#### Star and Branch Topologies

For a junction where $N$ identical lines of impedance $Z_0$ meet, a wave on one line sees the other $N-1$ lines in parallel (assuming each is terminated in $Z_0$ or is effectively infinite):

$$Z_{junction} = \frac{Z_0}{N - 1} \qquad \Gamma = \frac{Z_{junction} - Z_0}{Z_{junction} + Z_0} = -\frac{N-2}{N}$$

The reflection for $N = 3$ (a T-junction with two branches) is $-1/3$, and for $N = 4$ it is $-1/2$. These figures apply to the impedance seen by the **arriving** wave looking into the junction and the lines leaving it, which is why stars degrade fast buses compared with linear topologies.

| Topology | Reflection control | Typical use |
| --- | --- | --- |
| Linear bus (daisy chain) | Good, with two terminators and short stubs | RS-485, CAN, PROFIBUS trunk |
| Trunk with short drops | Acceptable if drops stay within stub limits | DeviceNet, PROFIBUS PA couplers |
| Passive star | Poor at speed, with severe reflections beyond low data rates | Legacy installations at low rates |
| Active star (hub, switch, repeater) | Excellent, because each segment is its own terminated link | Ethernet, repeater-based fieldbus |
| Ring | Each hop is point-to-point and terminated by the PHY | Industrial Ethernet rings (MRP, HSR, PRP) |

### Impedance Matching Techniques

#### Two Goals of Matching

| Goal | Condition | Used for |
| --- | --- | --- |
| Signal integrity (no reflection) | $Z_L = Z_0$ and/or $Z_S = Z_0$ | Digital links, fieldbuses, Ethernet |
| Maximum power transfer | $Z_L = Z_S^{*}$ (complex conjugate) | RF transmitters, antennas, audio, power |

These conditions coincide only if $Z_S = Z_0$ (and real). Digital links do not try to maximize power. They try to keep the waveform clean.

The maximum power transfer theorem states that, for a fixed source $V_s$ with impedance $Z_S = R_S + jX_S$, the power delivered to the load is maximized when $Z_L = R_S - jX_S$. The delivered power in that case is $P_{max} = |V_s|^2/(8R_S)$ for peak phasor amplitude, with the efficiency limited to 50% in a purely resistive source.

#### Resistive Matching Pads

An attenuator (pad) presents a defined impedance at both ports and can match a mismatched load at the cost of attenuation. A symmetric T- or Pi-pad with attenuation $A$ dB and matched impedance $Z_0$ uses:

Let $K = 10^{A/20}$.

T-pad:

$$R_{series} = Z_0\,\frac{K - 1}{K + 1} \qquad R_{shunt} = Z_0\,\frac{2K}{K^2 - 1}$$

Pi-pad:

$$R_{shunt} = Z_0\,\frac{K + 1}{K - 1} \qquad R_{series} = Z_0\,\frac{K^2 - 1}{2K}$$

A pad improves the apparent return loss seen by the source because reflected power must pass through the pad twice. A pad with attenuation $A$ dB adds roughly $2A$ dB to the return loss of a poorly matched load, up to the pad's own return-loss limit [Inference].

#### Minimum-Loss Resistive Match Between Two Impedances

A **minimum-loss pad** matches two different resistances $R_1 > R_2$ with the least possible attenuation:

$$R_{series} = \sqrt{R_1(R_1 - R_2)} \qquad R_{shunt} = R_2\sqrt{\frac{R_1}{R_1 - R_2}}$$



$$A_{min,dB} = 20\log_{10}\!\left(\sqrt{\frac{R_1}{R_2}} + \sqrt{\frac{R_1}{R_2} - 1}\right)$$

The series resistor sits on the higher-impedance side and the shunt resistor on the lower-impedance side.

#### Quarter-Wave Transformer

A line section of length $\lambda/4$ and characteristic impedance $Z_{0T}$ transforms a real load $Z_L$ to an input impedance $Z_{0T}^2/Z_L$. To match a line of impedance $Z_0$ to a real load $Z_L$:

$$Z_{0T} = \sqrt{Z_0 Z_L} \qquad \ell = \frac{\lambda}{4} = \frac{v_p}{4f_0}$$

The match is exact only at $f_0$ and its odd multiples. The usable bandwidth is limited and narrows as the impedance ratio $Z_L/Z_0$ increases. Multi-section transformers widen bandwidth.

#### Tapered Lines

A line whose impedance changes gradually (exponential, linear, or Klopfenstein taper) over a length of at least about half a wavelength at the lowest frequency of interest transitions between two impedances with much smaller reflections than a single abrupt step. Tapers appear in connector design, PCB transitions, and broadband RF.

#### Stub Matching

A shunt or series stub, either shorted or open, placed at a calculated distance from the load, cancels the reactive part of the mismatch. Stubs are used mainly in RF and microwave design. The needed stub length and position come from the Smith chart or from analytic formulas.

For a short-circuited stub of length $\ell_s$ and impedance $Z_{0s}$:

$$Z_{in,sc} = jZ_{0s}\tan(\beta\ell_s) \qquad Z_{in,oc} = -jZ_{0s}\cot(\beta\ell_s)$$

#### Lumped L-Network

An L-network uses one series and one shunt reactive element to match two resistances $R_{high}$ and $R_{low}$ at a single frequency. The loaded quality factor is:

$$Q = \sqrt{\frac{R_{high}}{R_{low}} - 1}$$

For a **low-pass** L-network with the shunt element across the higher-resistance side:

$$X_{series} = Q\,R_{low} \qquad X_{shunt} = \frac{R_{high}}{Q}$$

The series element is an inductor ($X_L = \omega L$) and the shunt element is a capacitor ($X_C = 1/(\omega C)$). A high-pass L-network swaps them. The match holds near the design frequency and the bandwidth is roughly $f_0/Q$.

#### Transformers and Baluns

| Device | Function | Impedance ratio |
| --- | --- | --- |
| Transformer | Isolates and transforms impedance | $Z_{pri}/Z_{sec} = (N_p/N_s)^2$ |
| Balun | Converts between balanced (differential) and unbalanced (single-ended) lines | Often 1:1 or 4:1 |
| Ethernet magnetics | Provide galvanic isolation, common-mode choking, and a 100 $\Omega$ differential interface | Usually 1:1 |
| Impedance-matching transformer (audio, signal) | Match different source and load resistances | Turns ratio $\sqrt{Z_{ratio}}$ |

The impedance transformation of an ideal transformer follows:

$$Z_{in} = \left(\frac{N_p}{N_s}\right)^2 Z_L$$

### Diagram: Choosing a Termination or Matching Approach

```mermaid
flowchart TD
    A["Define link: edge rate, length, topology, standard"] --> B{"One-way delay > tr/6?"}
    B -->|No| C["Termination optional: check noise margin and EMI"]
    B -->|Yes| D{"Topology"}
    D -->|"Point-to-point"| E{"Standard specifies termination?"}
    D -->|"Multidrop linear bus"| F["Parallel termination at both physical ends, short stubs"]
    D -->|"Star or branched"| G["Convert to linear or use active hub, repeater, or switch"]
    E -->|Yes| H["Follow the standard: differential or PHY-integrated termination"]
    E -->|No| I{"Driver has low output impedance?"}
    I -->|Yes| J["Series termination: Rser = Z0 - Rdrv"]
    I -->|No| K["Parallel or Thevenin termination at the receiver"]
    F --> L["Verify with TDR and waveform capture"]
    H --> L
    J --> L
    K --> L
    G --> L
    C --> L
    L --> M{"Ringing and edge quality acceptable?"}
    M -->|Yes| N["Design accepted"]
    M -->|No| O["Adjust termination values, shorten stubs, fix connectors or cable"]
    O --> L
```

### Worked Examples

**Example 1: Reflection from a Mismatched End**

A 120 $\Omega$ RS-485 cable is terminated with 240 $\Omega$ (a wrongly chosen resistor).

$$\Gamma = \frac{240 - 120}{240 + 120} = +0.333 \qquad VSWR = 2.0 \qquad RL = 9.54\ \text{dB}$$

About one third of the incident voltage returns with the same polarity, and the received step overshoots by that fraction of the launch amplitude.

**Example 2: Extra Termination on a Bus**

A bus has correct 120 $\Omega$ terminators at each end. An installer enables a third 120 $\Omega$ terminator at one end, so that end sees 60 $\Omega$.

$$\Gamma = \frac{60 - 120}{60 + 120} = -0.333$$

The third terminator also reduces the DC loop resistance to $120\parallel120\parallel120 = 40\ \Omega$ across the pair, which heavily loads drivers specified for 54 $\Omega$. A power-off resistance reading of about 40 $\Omega$ instead of about 60 $\Omega$ identifies this fault.

**Example 3: Step Response with Source Mismatch**

A driver with $V_s = 3.3\ \text{V}$ and $R_S = 20\ \Omega$ drives a 50 $\Omega$ line to an open (high-impedance) receiver.

$$V_{launch} = 3.3\times\frac{50}{70} = 2.357\ \text{V} \qquad \Gamma_S = \frac{20 - 50}{70} = -0.4286 \qquad \Gamma_L \approx +1$$

- At $t = T_d$: $V_L = 2.357\times2 = 4.714\ \text{V}$ (overshoot).
- At $t = 3T_d$: the returning wave of 2.357 V reflects at the source as $-1.010\ \text{V}$, and its arrival at the load adds $-2.020\ \text{V}$, giving $V_L = 2.694\ \text{V}$ (undershoot).
- The voltage rings and converges to 3.3 V.

The overshoot and undershoot values are idealized, because real drivers have nonlinear output characteristics and the receiver input has clamp diodes and capacitance [Inference].

**Example 4: Series Termination Fix**

For the driver in Example 3, add a series resistor so that the total source resistance equals $Z_0$:

$$R_{ser} = Z_0 - R_{drv} = 50 - 20 = 30\ \Omega$$



$$V_{launch} = 3.3\times\frac{50}{100} = 1.65\ \text{V} \qquad \Gamma_S = 0$$

The receiver sees $1.65\times2 = 3.3\ \text{V}$ after $T_d$, with no ringing, and the source absorbs the reflected wave.

**Example 5: Number of Round Trips to Settle**

For $\Gamma_S = -0.4286$ and $\Gamma_L = +0.8$, settling to within 5% of the final value:

$$|\Gamma_L\Gamma_S| = 0.343 \qquad n \approx \frac{\ln 0.05}{\ln 0.343} \approx \frac{-2.996}{-1.070} \approx 2.8$$

About three round trips ($6T_d$) are needed for the ringing envelope to fall below 5%.

**Example 6: Is Termination Needed?**

A 20 m RS-485 run uses cable with $t_{pd} = 5\ \text{ns/m}$ at 9.6 kbit/s, and the driver edges are about 100 ns.

- One-way delay: $T_d = 20\times5 = 100\ \text{ns}$, round trip $200\ \text{ns}$.
- Bit time: $T_b = 104\ \mu\text{s}$.

The round trip is far shorter than the bit time, so reflections settle long before sampling, and the link typically works without termination. At 10 Mbit/s ($T_b = 100\ \text{ns}$) the same cable's round trip exceeds the bit time, and termination is essential. Practitioners often terminate anyway for robustness and EMI [Inference].

**Example 7: Star Junction Reflection**

A four-way junction joins identical 120 $\Omega$ lines. A wave arriving on one line sees the other three in parallel:

$$Z_{junction} = \frac{120}{3} = 40\ \Omega \qquad \Gamma = \frac{40 - 120}{160} = -0.5$$

Half of the incident amplitude returns with inverted polarity, which is why passive stars restrict the usable bit rate.

**Example 8: Quarter-Wave Transformer**

Match a 50 $\Omega$ line to a 200 $\Omega$ resistive load at 100 MHz with a line of $VF = 0.66$.

$$Z_{0T} = \sqrt{50\times200} = 100\ \Omega \qquad \ell = \frac{0.66\times3\times10^{8}}{4\times10^{8}} = 0.495\ \text{m}$$

**Example 9: Minimum-Loss Pad**

Match a 75 $\Omega$ source to a 50 $\Omega$ load with the least attenuation ($R_1 = 75$, $R_2 = 50$).

$$R_{series} = \sqrt{75\times25} = 43.3\ \Omega \qquad R_{shunt} = 50\sqrt{\frac{75}{25}} = 86.6\ \Omega$$



$$A_{min} = 20\log_{10}\!\left(\sqrt{1.5} + \sqrt{0.5}\right) = 20\log_{10}(1.2247 + 0.7071) = 5.72\ \text{dB}$$

The series resistor is placed on the 75 $\Omega$ side and the shunt resistor on the 50 $\Omega$ side.

**Example 10: Resistive T-Pad**

Design a 10 dB T-pad for $Z_0 = 50\ \Omega$. Here $K = 10^{10/20} = 3.162$.

$$R_{series} = 50\times\frac{3.162 - 1}{3.162 + 1} = 50\times0.5195 = 25.97\ \Omega$$



$$R_{shunt} = 50\times\frac{2\times3.162}{3.162^2 - 1} = 50\times\frac{6.325}{9.0} = 35.14\ \Omega$$

**Example 11: L-Network Match**

Match a 50 $\Omega$ source to a 200 $\Omega$ load at 10 MHz with a low-pass L-network (shunt capacitor across the 200 $\Omega$ side).

$$Q = \sqrt{\frac{200}{50} - 1} = \sqrt{3} = 1.732$$



$$X_{series} = Q R_{low} = 86.6\ \Omega \Rightarrow L = \frac{86.6}{2\pi(10^7)} = 1.38\ \mu\text{H}$$



$$X_{shunt} = \frac{R_{high}}{Q} = 115.5\ \Omega \Rightarrow C = \frac{1}{2\pi(10^7)(115.5)} = 137.8\ \text{pF}$$

**Example 12: Power Transfer versus Matching**

A source with $R_S = 50\ \Omega$ and $V_s = 10\ \text{V}$ (peak) drives different resistive loads. Delivered power is $P = \tfrac{1}{2}\,\dfrac{V_s^2 R_L}{(R_S + R_L)^2}$.

| $R_L$ | Power | Note |
| --- | --- | --- |
| 10 $\Omega$ | 0.694 W | Below optimum |
| 50 $\Omega$ | 1.000 W | Maximum (matched) |
| 200 $\Omega$ | 0.640 W | Above optimum |
| 1000 $\Omega$ | 0.227 W | Voltage-bridging regime |

A high-impedance (voltage-bridging) receiver transfers little power by design, because it senses voltage and relies on the line termination to control reflections.

**Example 13: TDR Reading of a Stub**

A TDR trace on a 120 $\Omega$ bus shows a downward notch beginning 40 ns after the launch edge. With $VF = 0.66$:

$$d = \frac{(0.66)(3\times10^{8})(40\times10^{-9})}{2} = 3.96\ \text{m}$$

The downward step indicates a lower impedance, consistent with a tap or stub about 4 m from the TDR port.

### Code Example: Reflection, Bounce, and Matching Calculators

```python
import math

# 1. Reflection coefficient, VSWR, return loss, mismatch loss
def refl(ZL, Z0):
    g = (ZL - Z0) / (ZL + Z0)
    ag = abs(g)
    vswr = (1 + ag) / (1 - ag) if ag < 1 else float("inf")
    rl = float("inf") if ag == 0 else -20 * math.log10(ag)
    ml = -10 * math.log10(1 - ag**2)
    return g, vswr, rl, ml

for ZL in (60.0, 120.0, 240.0):
    g, vswr, rl, ml = refl(ZL, 120.0)
    print(f"ZL={ZL:6.1f}: gamma={g:+.3f}, VSWR={vswr:.2f}, RL={rl:.2f} dB, ML={ml:.3f} dB")

# 2. Bounce diagram: load voltage after each arrival (steps of Td)
def bounce(Vs, Rs, Z0, RL, n=8):
    gS = (Rs - Z0) / (Rs + Z0)
    gL = (RL - Z0) / (RL + Z0)
    wave = Vs * Z0 / (Rs + Z0)
    total, out = 0.0, []
    for _ in range(n):
        total += wave * (1 + gL)
        out.append(total)
        wave *= gL * gS
    return out

print("Unterminated, Rs=20:", ", ".join(f"{v:.3f}" for v in bounce(3.3, 20.0, 50.0, 1e9)))
print("Series-terminated  :", ", ".join(f"{v:.3f}" for v in bounce(3.3, 50.0, 50.0, 1e9, n=3)))

# 3. Star junction reflection
def star_gamma(n_lines):
    zj = 1.0 / (n_lines - 1)         # normalised to Z0 = 1
    return (zj - 1) / (zj + 1)

for n in (3, 4, 5):
    print(f"{n}-way junction: gamma = {star_gamma(n):+.3f}")

# 4. Minimum-loss pad between R1 > R2
def min_loss_pad(R1, R2):
    rs = math.sqrt(R1 * (R1 - R2))
    rsh = R2 * math.sqrt(R1 / (R1 - R2))
    a = 20 * math.log10(math.sqrt(R1 / R2) + math.sqrt(R1 / R2 - 1))
    return rs, rsh, a

rs, rsh, a = min_loss_pad(75.0, 50.0)
print(f"Min-loss pad 75->50: Rseries={rs:.1f}, Rshunt={rsh:.1f}, loss={a:.2f} dB")

# 5. T-pad for given attenuation
def t_pad(Z0, A_db):
    K = 10 ** (A_db / 20)
    return Z0 * (K - 1) / (K + 1), Z0 * 2 * K / (K**2 - 1)

rser, rshunt = t_pad(50.0, 10.0)
print(f"10 dB T-pad @50 ohm: Rseries={rser:.2f}, Rshunt={rshunt:.2f}")

# 6. L-network (low-pass) for Rlow -> Rhigh at f
def l_network(R_low, R_high, f):
    Q = math.sqrt(R_high / R_low - 1)
    xs, xp = Q * R_low, R_high / Q
    L = xs / (2 * math.pi * f)
    C = 1 / (2 * math.pi * f * xp)
    return Q, L, C

Q, L, C = l_network(50.0, 200.0, 10e6)
print(f"L-network: Q={Q:.3f}, L={L*1e6:.2f} uH, C={C*1e12:.1f} pF")
```

**Output**

```text
ZL=  60.0: gamma=-0.333, VSWR=2.00, RL=9.54 dB, ML=0.512 dB
ZL=120.0: gamma=+0.000, VSWR=1.00, RL=inf dB, ML=-0.000 dB
ZL=240.0: gamma=+0.333, VSWR=2.00, RL=9.54 dB, ML=0.512 dB
Unterminated, Rs=20: 4.714, 2.694, 3.559, 3.188, 3.347, 3.279, 3.308, 3.296
Series-terminated  : 3.300, 3.300, 3.300
3-way junction: gamma = -0.333
4-way junction: gamma = -0.500
5-way junction: gamma = -0.600
Min-loss pad 75->50: Rseries=43.3, Rshunt=86.6, loss=5.72 dB
10 dB T-pad @50 ohm: Rseries=25.97, Rshunt=35.14
L-network: Q=1.732, L=1.38 uH, C=137.8 pF
```

The printed values are shown at the precision typical of this setup, and a negative-zero mismatch loss may print as `-0.000` on some platforms. The bounce model assumes ideal linear drivers and an open receiver, ignoring nonlinear device behavior [Inference].

### Measurement and Troubleshooting

| Task | Instrument | Notes |
| --- | --- | --- |
| Locate impedance discontinuities | TDR | Set the correct velocity factor, and use an edge fast enough for the desired spatial resolution |
| Measure return loss and impedance vs. frequency | Vector network analyzer (VNA) | Calibrate at the connector plane, and use time-domain gating to isolate individual discontinuities |
| Verify termination on a de-energized bus | Multimeter | A correctly terminated 120 $\Omega$ bus reads about 60 $\Omega$, about 120 $\Omega$ indicates one terminator missing, and about 40 $\Omega$ indicates three terminators |
| Observe ringing on a live bus | Oscilloscope with differential probe | Short probe grounds are critical, and probe capacitance changes the waveform |
| Evaluate ISI from reflections | Eye diagram on a high-bandwidth scope or bus analyzer | A closed eye indicates reflections, dispersion, or noise |
| Certify copper cabling | Cable certifier | Return loss and impedance irregularities are tested against standard limit lines |

#### Symptom Guide

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Overshoot, ringing at the receiver | Under-damped source and unterminated line | Add proper termination, add series damping |
| Edge notch or bump at certain nodes | Long stub or tap | Shorten the drop, move the node to the line end |
| Errors that appear only at high bit rates | Reflections overlapping with bit sampling | Check termination at both ends, check topology and stubs |
| Intermittent errors after adding a node | Added stub, extra terminator, or star branch | TDR the bus, check power-off resistance |
| Drivers run hot or output sags | Too many terminators, short, or excessive load | Measure bus resistance, confirm only two terminators |
| Errors that follow a particular cable | Wrong $Z_0$, damaged cable, or poor connector | TDR the segment, replace the suspect cable |
| Idle bus produces garbage | Undefined idle state with terminated, unbiased line | Add fail-safe bias or use a fail-safe transceiver |
| Emissions test failures | Ringing, common-mode currents from imbalance | Improve termination (consider split termination), check shield bonding |

Results vary with instrument bandwidth, probing, calibration, and temperature.

### Common Pitfalls

- **Assuming a single termination is enough on a long, fast bus:** reflections from the unterminated end return to the source and re-reflect.
- **Terminating every node:** each additional terminator lowers the load resistance, and drivers may be unable to drive it.
- **Series-terminating a multidrop bus:** intermediate receivers see a half-amplitude step, so they can mis-sample during the first propagation.
- **Ignoring edge rate:** a slow bit rate with sharp edges still excites reflections, and faster driver edges raise the stub sensitivity.
- **Using the wrong resistor value:** the termination should equal the cable's $Z_0$ (or the protocol-specified value), not simply "120 $\Omega$ for everything."
- **Treating star wiring as free:** each added leg creates a larger reflection ($-1/3$ for a T, $-1/2$ for a four-way junction).
- **Mixing cable types in one trunk:** each junction between different $Z_0$ values reflects with $\Gamma = (Z_{02} - Z_{01})/(Z_{02} + Z_{01})$.
- **Believing a differential termination handles common mode:** a single resistor across the pair terminates only the differential mode.
- **Confusing power matching with signal-integrity matching:** conjugate matching maximizes power transfer, while digital links aim for $\Gamma \approx 0$.
- **Relying on DC continuity tests alone:** a cable can pass an ohmmeter test and still have a crushed or kinked section that reflects strongly.
- **Powering off an active (PROFIBUS) termination:** active termination networks need supply voltage, and a device that loses power can leave the segment unterminated.
- **Skipping verification:** calculated values are estimates, and a TDR or scope check on the actual installation settles real behavior.

Actual behavior varies by cable, transceiver, topology, and installation. Consult the relevant standard and device datasheet.

**Key Points**

- A wave reflects wherever the impedance it sees changes, with $\Gamma = (Z_L - Z_0)/(Z_L + Z_0)$ and $T = 1 + \Gamma$. Return loss, VSWR, and mismatch loss follow from $|\Gamma|$.
- Open ends reflect with $+1$, shorts with $-1$, and a matched load with $0$. Series discontinuities tend to give positive reflections, and shunt (capacitive) discontinuities negative ones.
- Reflections matter when the line's delay is comparable to the edge time and when echoes land on the sampling instant. Edge rate, not just bit rate, determines the sensitivity.
- The bounce diagram predicts the staircase and ringing at the load from $\Gamma_S$, $\Gamma_L$, and the launch voltage $V_s Z_0/(R_S + Z_0)$.
- Parallel termination ($R_T = Z_0$) absorbs at the receiver and suits multidrop buses. Series termination ($R_{drv} + R_{ser} = Z_0$) damps at the source and suits point-to-point links only.
- Industrial buses use two terminators at the physical ends, short stubs, and linear topology, with termination values and cable $Z_0$ set by the protocol (120 $\Omega$ for RS-485 and CAN, an active network for PROFIBUS DP, a 100 $\Omega$ plus 1 $\mu$F network for H1 segments).
- A star or branch junction of $N$ equal lines reflects with $\Gamma = -(N-2)/N$, so active hubs, switches, or repeaters are preferred to passive stars at speed.
- Matching tools include pads, quarter-wave transformers ($Z_{0T} = \sqrt{Z_0 Z_L}$), tapers, stubs, L-networks, and transformers or baluns. Conjugate matching maximizes power, and $\Gamma \approx 0$ maximizes signal integrity.
- A resistor across a differential pair terminates only the differential mode, and split termination also absorbs common-mode energy.
- Verify installations with a multimeter (power-off resistance), TDR, and oscilloscope or eye-diagram measurements.

**Conclusion**

Reflections arise from the wave nature of signals on cables and are controlled by a disciplined combination of cable selection, termination, topology, and matching. Parallel and differential terminations absorb the wave at the end of a multidrop bus, series termination damps point-to-point links at the source, and impedance-matching networks (pads, transformers, quarter-wave sections, and L-networks) adapt unlike impedances where power transfer or a clean interface is needed. For industrial buses, the practical rules are simple and powerful: use the specified cable, terminate only the two physical ends with the correct value, keep stubs short, avoid passive stars, and verify the result with a multimeter, TDR, and oscilloscope. Always confirm exact limits against the applicable protocol standard, cable datasheet, and device specification.

**Related Topics**

- Transmission line theory and characteristic impedance
- Differential signaling, common-mode rejection, and balance
- Decibels, insertion loss, return loss, and cable attenuation
- Frequency, bandwidth, and rise-time relationships
- RS-485, CAN, and PROFIBUS physical layer design and bus topology rules
- Eye diagrams, intersymbol interference, and equalization
- Smith chart matching and S-parameter measurements
- Shielding, grounding, and EMC practices for fieldbus cabling
- Time-domain reflectometry and cable fault location
- Industrial Ethernet physical layer, magnetics, and cabling certification