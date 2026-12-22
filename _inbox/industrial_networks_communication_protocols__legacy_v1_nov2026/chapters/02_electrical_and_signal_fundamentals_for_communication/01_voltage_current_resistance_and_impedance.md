## Voltage, Current, Resistance, and Impedance


### Overview

Every industrial communication link, from a 4-20 mA analog loop to a 1000BASE-T Ethernet channel, is an electrical circuit. Information is carried by controlling **voltage** or **current** over a conductor pair. The conductor, connectors, termination, and receiver oppose that flow through **resistance** (frequency-independent) and **impedance** (frequency-dependent and complex-valued). This reference covers:

- The physical definitions, units, and relationships of the four quantities
- AC versus DC behavior, reactance, and complex impedance
- Characteristic impedance, reflections, and termination
- Source and load impedance interaction
- Electrical parameters of common industrial physical layers
- Worked calculations, measurement practice, and common pitfalls

### Quantity Summary

| Quantity | Symbol | Unit | Physical meaning | Communication role |
| --- | --- | --- | --- | --- |
| Voltage | $V$ or $U$ | volt (V) | Potential difference between two points (energy per unit charge) | Logic levels, differential signaling, supply rails |
| Current | $I$ | ampere (A) | Rate of charge flow, $I = dQ/dt$ | Current-loop signaling, device power, PoE |
| Resistance | $R$ | ohm ($\Omega$) | Opposition to current, independent of frequency | Cable loss, terminations, bias networks, voltage drop |
| Impedance | $Z$ | ohm ($\Omega$) | Total opposition to AC current, $Z = R + jX$ | Cable behavior, matching, reflections, filtering |
| Reactance | $X$ | ohm ($\Omega$) | Frequency-dependent opposition from L and C | Signal attenuation, phase shift, edge distortion |

### Voltage

#### Definition

Voltage is the work per unit charge required to move a charge between two points:

$$V_{AB} = V_A - V_B = \frac{W}{q}$$

Voltage is always **relative**. A "5 V signal" means 5 V relative to some reference, usually a ground or signal return.

#### DC, AC, and RMS Values

- **DC voltage** is constant in polarity and approximately constant in magnitude (for example, a 24 VDC supply).
- **AC and signal voltage** varies with time. Serial and fieldbus signals are time-varying even when their polarity is unipolar.
- For a sinusoid, the RMS value represents the equivalent heating (DC) value:

$$V_{rms} = \frac{V_{pk}}{\sqrt{2}} \approx 0.707\,V_{pk}$$



$$V_{pp} = 2V_{pk}$$

#### Single-Ended versus Differential Signaling

| Property | Single-ended | Differential |
| --- | --- | --- |
| Information carried as | Voltage of one wire relative to a common ground | Voltage *difference* between two wires |
| Noise immunity | Low: ground shifts and induced noise appear directly in the signal | High: noise coupled equally onto both wires is rejected |
| Typical examples | RS-232, TTL UART, 0-10 V analog | RS-485, CAN, Ethernet twisted pair, PROFIBUS DP |
| Typical reach | Meters to tens of meters | Tens of meters to kilometers |

For a differential pair with wire voltages $V_+$ and $V_-$ (each measured to a common reference):

$$V_{diff} = V_+ - V_-$$



$$V_{cm} = \frac{V_+ + V_-}{2}$$

The receiver responds to $V_{diff}$ and rejects $V_{cm}$ within its specified common-mode range.

#### Common-Mode Voltage and Ground Potential Difference

Separate devices powered from different distribution points can have different local "ground" potentials, from fractions of a volt to many volts under fault or heavy-load conditions. This ground potential difference (GPD) appears as common-mode voltage on a signal link. If it exceeds the transceiver's common-mode range, communication errors or hardware damage can result. Mitigations include galvanic isolation (optocouplers, digital isolators, transformers), proper shield grounding, and equipotential bonding.

#### Industrial Voltage Ranges

| Application | Typical voltage | Notes |
| --- | --- | --- |
| Industrial DC supply (IEC 61131-2) | 24 VDC nominal | Operating window commonly 19.2-28.8 VDC (−20% / +20%) |
| RS-232 driver output | ±5 V to ±15 V | Receiver threshold about ±3 V |
| RS-485 differential output | ≥ 1.5 V into a 54 $\Omega$ test load | Receiver threshold ±200 mV; common-mode range −7 V to +12 V |
| CAN (ISO 11898-2), dominant | CAN_H ≈ 3.5 V, CAN_L ≈ 1.5 V | Differential ≈ 2 V; recessive differential ≈ 0 V |
| 100BASE-TX transmitter | About ±1 V peak differential (MLT-3) | Transformer-coupled, isolated |
| PoE supply | Nominally 48 VDC | PSE output range approximately 44-57 V depending on standard and type |

### Current

#### Definition and Direction

Current is the flow of electric charge:

$$I = \frac{dQ}{dt}$$

By convention, **conventional current** flows from higher to lower potential, opposite to the electron drift direction. Circuit analysis uses conventional current.

#### Current as Information Carrier

Current signaling is attractive for industrial environments because a series loop carries the same current at every point (Kirchhoff's current law), so cable resistance and voltage drops do not change the signal value.

**4-20 mA Analog Current Loop**

- 4 mA represents 0% of the measured range, and 20 mA represents 100%.
- The "live zero" at 4 mA distinguishes a valid minimum reading from a broken wire (0 mA), and powers two-wire transmitters.
- A precision sense resistor converts current to a voltage at the receiver. For example, 250 $\Omega$ yields 1-5 V.

$$V_{sense} = I_{loop} \times R_{sense}$$

**HART Superposition**

HART (Highway Addressable Remote Transducer) superimposes a low-amplitude FSK signal (1200 Hz for logic 1, 2200 Hz for logic 0) on the 4-20 mA current. The FSK component averages to zero, so the analog value is not disturbed. HART communication typically requires a total loop resistance within roughly 230-1100 $\Omega$ [verify against the specific device and HART specification].

**Fieldbus Current-Mode Signaling**

PROFIBUS PA and FOUNDATION Fieldbus H1 (IEC 61158-2, 31.25 kbit/s) transmit by modulating the current drawn by a device by about ±9 to ±10 mA around its quiescent current. This modulation develops a voltage across the bus's effective load, and the same wire pair also powers the devices.

#### Current and Device Power: PoE

| Standard | Type | PSE output power | Max current per pair-set | Power available at PD |
| --- | --- | --- | --- | --- |
| IEEE 802.3af | 1 | 15.4 W | 350 mA | 12.95 W |
| IEEE 802.3at | 2 | 30 W | 600 mA | 25.5 W |
| IEEE 802.3bt | 3 | 60 W | 600 mA | 51 W |
| IEEE 802.3bt | 4 | 90 W | 960 mA | 71.3 W |

These values should be confirmed against the current edition of the standard.

#### Current Effects on Cabling

- **Heating:** power dissipated in a conductor is $P = I^2R$. Bundled cables at high current can raise temperature and increase resistance further.
- **Voltage drop:** current through conductor resistance reduces the voltage that reaches the load.
- **Magnetic coupling:** current in one conductor creates a magnetic field that can induce noise in adjacent circuits, which is why power and data cables are routed separately.

### Resistance

#### Definition

Resistance is the opposition to steady (DC) current flow:

$$R = \frac{V}{I}$$

For a uniform conductor:

$$R = \frac{\rho L}{A}$$

where $\rho$ is resistivity ($\Omega\cdot$m), $L$ is length (m), and $A$ is cross-sectional area (m²). Copper has $\rho \approx 1.7 \times 10^{-8}\ \Omega\cdot$m at 20 °C.

#### Temperature Dependence

$$R_T = R_{20}\left[1 + \alpha\,(T - 20)\right]$$

For copper, $\alpha \approx 0.0039\ /^\circ$C. A cable at 60 °C has about 15-16% more resistance than at 20 °C.

#### Series and Parallel Combinations

$$R_{series} = R_1 + R_2 + \dots + R_n$$



$$\frac{1}{R_{parallel}} = \frac{1}{R_1} + \frac{1}{R_2} + \dots + \frac{1}{R_n}$$

Two 120 $\Omega$ resistors in parallel give 60 $\Omega$. This is the DC resistance measured across a properly terminated RS-485 or CAN bus with the power off.

#### Resistance in Communication Design

| Use | Typical value | Purpose |
| --- | --- | --- |
| RS-485 / CAN / Modbus RTU end termination | 120 $\Omega$ | Match the cable characteristic impedance to suppress reflections |
| PROFIBUS DP bus termination | 390 $\Omega$ / 220 $\Omega$ / 390 $\Omega$ network | Terminate and bias the line (the supply is typically 5 V) |
| 4-20 mA sense resistor | 250 $\Omega$ (common) | Convert current to 1-5 V |
| Conductor DC resistance | About 9.38 $\Omega$ per 100 m max for Cat5e conductors | Sets PoE and long-cable voltage drop |

### Ohm's Law and Power

$$V = IR \qquad I = \frac{V}{R} \qquad R = \frac{V}{I}$$



$$P = VI = I^2R = \frac{V^2}{R}$$

These apply directly to resistive circuits. For AC circuits with reactive elements, replace $R$ with the complex impedance $Z$ and treat $V$ and $I$ as phasors.

#### Voltage Divider

$$V_{out} = V_{in}\,\frac{R_2}{R_1 + R_2}$$

Dividers form the basis of bias networks, sense circuits, and (in generalized form with impedances) source-load interaction.

### Reactance and Impedance

#### Complex Impedance

Real communication paths contain inductance ($L$) and capacitance ($C$) in addition to resistance. Impedance combines all three in complex form:

$$Z = R + jX$$



$$|Z| = \sqrt{R^2 + X^2} \qquad \theta = \arctan\!\left(\frac{X}{R}\right)$$

where $j = \sqrt{-1}$ and $\theta$ is the phase angle between voltage and current.

#### Inductive and Capacitive Reactance

$$X_L = \omega L = 2\pi f L \qquad Z_L = j\omega L$$



$$X_C = \frac{1}{\omega C} = \frac{1}{2\pi f C} \qquad Z_C = \frac{1}{j\omega C}$$

| Element | Impedance | Behavior vs. frequency | Phase of current relative to voltage |
| --- | --- | --- | --- |
| Resistor | $R$ | Constant | In phase (0°) |
| Inductor | $j\omega L$ | Increases with $f$ | Lags by 90° |
| Capacitor | $1/(j\omega C)$ | Decreases with $f$ | Leads by 90° |

For a series RLC circuit:

$$Z = R + j\left(\omega L - \frac{1}{\omega C}\right)$$

Resonance occurs at $\omega_0 = 1/\sqrt{LC}$, where the reactive terms cancel.

#### Why Impedance Matters for Data Links

- Cable capacitance forms a low-pass filter with source resistance, rounding signal edges and limiting maximum data rate.
- Transformer and connector inductance can cause ringing and peaking.
- Impedance discontinuities at connectors, stubs, and terminations reflect part of the signal energy.
- Skin effect raises the effective resistance of a conductor at high frequency. For copper, skin depth is approximately $66\,\mu\text{m}/\sqrt{f_{\text{MHz}}}$.

### Characteristic Impedance and Transmission Lines

When the signal wavelength or edge length becomes comparable to cable length, the cable must be treated as a **transmission line**, a distributed network of series resistance and inductance and shunt capacitance and conductance per unit length. The **characteristic impedance** $Z_0$ is the ratio of voltage to current of a single wave traveling on the line:

$$Z_0 = \sqrt{\frac{R' + j\omega L'}{G' + j\omega C'}}$$

At high frequencies, where $\omega L' \gg R'$ and $\omega C' \gg G'$, this reduces to:

$$Z_0 \approx \sqrt{\frac{L'}{C'}}$$

Propagation velocity and delay per unit length are:

$$v = \frac{1}{\sqrt{L'C'}} \qquad t_{pd} = \sqrt{L'C'}$$

$Z_0$ is **not** a resistance that can be measured with an ohmmeter across a long open cable. It is a property of cable geometry and dielectric.

#### Typical Characteristic Impedances

| Medium / protocol | Nominal $Z_0$ | Termination |
| --- | --- | --- |
| Ethernet twisted pair (Cat5e/6) | 100 $\Omega$ differential (±15% tolerance) | Matched at the transceiver magnetics and termination network |
| RS-485 / Modbus RTU / DeviceNet / CAN | 120 $\Omega$ | 120 $\Omega$ at each of the two physical ends |
| PROFIBUS DP (cable type A) | About 135-165 $\Omega$ | Active termination network at both ends |
| PROFIBUS PA / FOUNDATION Fieldbus H1 | About 100 $\Omega$ at 31.25 kHz | 100 $\Omega$ in series with about 1 $\mu$F at each end |
| Coaxial (e.g., 10BASE2, RF) | 50 $\Omega$ or 75 $\Omega$ | Matched resistive terminator |

Verify specific values and tolerances against the applicable protocol specification and cable datasheet.

### Reflections and Termination

When a traveling wave reaches a point where impedance changes from $Z_0$ to a load $Z_L$, part of the wave is reflected. The **voltage reflection coefficient** is:

$$\Gamma = \frac{Z_L - Z_0}{Z_L + Z_0}$$

| Load condition | $\Gamma$ | Effect |
| --- | --- | --- |
| Matched ($Z_L = Z_0$) | 0 | No reflection |
| Open circuit ($Z_L \to \infty$) | +1 | Full, same-polarity reflection (overshoot) |
| Short circuit ($Z_L = 0$) | −1 | Full, inverted reflection |
| $Z_L > Z_0$ | 0 to +1 | Partial positive reflection |
| $Z_L < Z_0$ | −1 to 0 | Partial negative reflection |

Related figures of merit:

$$\text{VSWR} = \frac{1 + |\Gamma|}{1 - |\Gamma|} \qquad \text{Return loss (dB)} = -20\log_{10}|\Gamma|$$

#### Diagram: Source, Line, and Load

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 660 270" width="660" height="270" role="img">
<title>Source, Transmission Line, and Load Impedance (svg_diagram)</title>
<text x="330" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="currentColor">Source, Line, and Load Impedance (svg_diagram)</text>
<rect x="30" y="90" width="90" height="100" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="75" y="130" text-anchor="middle" font-family="sans-serif" font-size="14" fill="currentColor">Source</text>
<text x="75" y="152" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Vs, Zs</text>
<line x1="120" y1="115" x2="520" y2="115" stroke="currentColor" stroke-width="2" />
<line x1="120" y1="165" x2="520" y2="165" stroke="currentColor" stroke-width="2" />
<text x="320" y="144" text-anchor="middle" font-family="sans-serif" font-size="14" fill="currentColor">Transmission line, Z0 = 120 Ω</text>
<rect x="520" y="90" width="90" height="100" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="565" y="130" text-anchor="middle" font-family="sans-serif" font-size="14" fill="currentColor">Load</text>
<text x="565" y="152" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">ZL</text>
<line x1="170" y1="75" x2="470" y2="75" stroke="currentColor" stroke-width="2" marker-end="url(#arrR)" />
<text x="320" y="65" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Incident wave</text>
<line x1="470" y1="210" x2="170" y2="210" stroke="currentColor" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#arrR)" />
<text x="320" y="232" text-anchor="middle" font-family="sans-serif" font-size="13" fill="currentColor">Reflected wave, Γ = (ZL − Z0) / (ZL + Z0)</text>
<text x="330" y="258" text-anchor="middle" font-family="sans-serif" font-size="12" fill="currentColor">Matched when ZL = Z0, so Γ = 0 and no energy is reflected</text>
</svg>

#### Termination Strategies

- **End-of-line (parallel) termination:** a resistor equal to $Z_0$ at the far end absorbs the incident wave. This is the standard approach for multidrop RS-485, CAN, and PROFIBUS buses, with termination at **both physical ends** only.
- **Stubs:** drop cables (stubs) off the main trunk create impedance discontinuities. Keep stubs short, with the allowed length depending on data rate (for example, CAN specifies maximum stub lengths that shrink as bit rate increases).
- **Topology:** reflections are controlled most easily in linear (daisy-chain) bus topologies. Star topologies on RS-485 tend to create multiple mismatches.
- **When termination can be omitted:** at low data rates, where the cable's round-trip delay is much shorter than a bit time, reflections decay before sampling. This is a rule of thumb and varies with edge rate, cable, and receiver design [Inference].

A common rule of thumb treats a cable as an electrical transmission line when its one-way propagation delay exceeds about one-sixth of the signal rise time. Treat this as an engineering estimate, not an exact boundary.

### Source and Load Impedance Interaction

For a source with output impedance $Z_s$ driving a load $Z_L$, the voltage delivered follows impedance division:

$$V_L = V_s \frac{Z_L}{Z_s + Z_L}$$

- **Voltage bridging (high-impedance receivers):** most data links, including RS-485 receivers, are voltage-mode. Many receivers hang across the line with high input impedance (in RS-485, a unit load is defined as 12 k$\Omega$ minimum receiver input resistance, with up to 32 unit loads on a standard bus). The driver and the line terminations set the voltage.
- **Current-mode (low-impedance receivers):** 4-20 mA inputs present a low, well-defined resistance. The source must behave like a current source with very high output impedance.
- **Power transfer vs. signal integrity:** maximum power is delivered when $Z_L = Z_s^*$, but communication links are designed primarily to match the line to avoid reflections, not to maximize power.

### Diagram: Relationship of the Four Quantities

```mermaid
flowchart LR
    V["Voltage V (volts)"] -->|"drives"| I["Current I (amperes)"]
    R["Resistance R (DC opposition)"] --> Z["Impedance Z = R + jX"]
    X["Reactance X (from L and C)"] --> Z
    Z -->|"limits"| I
    Z -->|"cable property: Z0"| Z0["Characteristic impedance Z0"]
    Z0 --> G["Reflection coefficient Gamma"]
    ZL["Load impedance ZL"] --> G
    G --> SI["Signal integrity: ringing, overshoot, errors"]
```

### Electrical Parameters of Common Industrial Physical Layers

| Physical layer | Signaling | Key electrical characteristics |
| --- | --- | --- |
| RS-232 | Single-ended voltage | Driver ±5 to ±15 V; receiver threshold ±3 V; receiver input about 3-7 k$\Omega$; point-to-point |
| RS-485 | Differential voltage | ≥ 1.5 V into 54 $\Omega$; receiver ±200 mV; common-mode −7 V to +12 V; 120 $\Omega$ terminations; up to 32 unit loads |
| CAN (ISO 11898-2) | Differential voltage | About 2 V dominant differential, about 0 V recessive; 120 $\Omega$ terminations; approximately 60 $\Omega$ measured with power off |
| Ethernet (twisted pair) | Differential, transformer-coupled | 100 $\Omega$ nominal; magnetics provide galvanic isolation (typically specified at 1500 Vrms) |
| 4-20 mA / HART | Current loop | 24 VDC typical supply; sense resistor 250 $\Omega$; FSK at 1200/2200 Hz superimposed |
| PROFIBUS PA / FF H1 | Current-modulated, bus-powered | 31.25 kbit/s; about 100 $\Omega$ $Z_0$; terminator 100 $\Omega$ + about 1 $\mu$F |

Device-level limits vary by transceiver and manufacturer. Always consult datasheets.

### Worked Examples

**Example 1: DC Supply Voltage Drop**

A 24 VDC sensor draws 0.5 A through 50 m of cable using 0.75 mm² copper conductors (two conductors, so 100 m round trip).

Conductor resistance (one way):

$$R_1 = \frac{\rho L}{A} = \frac{(1.72\times10^{-8})(50)}{0.75\times10^{-6}} \approx 1.147\ \Omega$$

Round-trip resistance: $R_{loop} = 2 \times 1.147 = 2.293\ \Omega$

Voltage drop: $\Delta V = I R_{loop} = 0.5 \times 2.293 \approx 1.147\ \text{V}$

Voltage at the device: $24 - 1.147 \approx 22.85\ \text{V}$, which is above the 19.2 V lower limit of a typical 24 VDC window.

Power lost in the cable: $P = I^2 R_{loop} = 0.25 \times 2.293 \approx 0.573\ \text{W}$

**Example 2: 4-20 mA Loop Budget**

A loop uses a 24 V supply, a transmitter requiring a minimum of 10.5 V at its terminals (typical figure; check the datasheet), and a 250 $\Omega$ sense resistor. The loop must work up to 20 mA.

$$R_{max} = \frac{V_{supply} - V_{min,Tx}}{I_{max}} = \frac{24 - 10.5}{0.020} = 675\ \Omega$$

Resistance available for wiring: $675 - 250 = 425\ \Omega$. At the 250 $\Omega$ sense resistor, the receiver sees 1 V at 4 mA and 5 V at 20 mA. A 12 mA reading corresponds to $0.012 \times 250 = 3\ \text{V}$ and 50% of the range.

**Example 3: RS-485 Fail-Safe Bias Network**

A 5 V supply feeds a series network of 390 $\Omega$ (pull-up to A), 220 $\Omega$ (termination across the pair), and 390 $\Omega$ (pull-down to B), as used in PROFIBUS-style bus termination. Ignoring node loading:

$$R_{total} = 390 + 220 + 390 = 1000\ \Omega \qquad I = \frac{5}{1000} = 5\ \text{mA}$$



$$V_{AB} = I \times 220 = 1.1\ \text{V}$$

An idle differential voltage of 1.1 V exceeds the ±200 mV RS-485 receiver threshold, so the receivers see a defined idle state when no driver is active. Real buses have two terminations and node loading, which change this value.

**Example 4: Series RL Impedance**

A series path has $R = 100\ \Omega$ and $L = 10\ \mu\text{H}$ at $f = 1\ \text{MHz}$.

$$X_L = 2\pi (10^6)(10\times10^{-6}) \approx 62.83\ \Omega$$



$$Z = 100 + j62.83\ \Omega \qquad |Z| \approx 118.10\ \Omega \qquad \theta \approx 32.14^\circ$$

**Example 5: Cable Capacitive Reactance**

A 100 m cable with 50 pF/m has $C = 5\ \text{nF}$.

$$X_C(1\ \text{MHz}) = \frac{1}{2\pi(10^6)(5\times10^{-9})} \approx 31.8\ \Omega$$



$$X_C(10\ \text{MHz}) \approx 3.18\ \Omega$$

The shunt capacitance presents a much lower impedance at higher frequency, which is why high-speed edges are attenuated and rounded on long cables.

**Example 6: Characteristic Impedance and Delay**

For a twisted pair with $L' = 500\ \text{nH/m}$ and $C' = 50\ \text{pF/m}$:

$$Z_0 = \sqrt{\frac{500\times10^{-9}}{50\times10^{-12}}} = \sqrt{10^4} = 100\ \Omega$$



$$v = \frac{1}{\sqrt{L'C'}} = 2\times10^{8}\ \text{m/s} \quad (\approx 0.67c) \qquad t_{pd} = 5\ \text{ns/m}$$

**Example 7: Mismatch Reflection**

A 120 $\Omega$ line terminated by a 60 $\Omega$ resistor (for example, accidental termination of a bus with a third, extra 120 $\Omega$ resistor in parallel at one end):

$$\Gamma = \frac{60 - 120}{60 + 120} = -0.333 \qquad \text{VSWR} = 2.0 \qquad \text{RL} \approx 9.54\ \text{dB}$$

About one-third of the incident voltage returns inverted. Whether this causes errors depends on edge rate, bit time, and receiver margins.

#### Code Example: Impedance, Reflection, and Loop Budget Calculator

```python
import math

# 1. Series RL impedance
R, L, f = 100.0, 10e-6, 1e6
XL = 2 * math.pi * f * L
Z = complex(R, XL)
print(f"X_L = {XL:.2f} ohm")
print(f"|Z| = {abs(Z):.2f} ohm, phase = {math.degrees(math.atan2(Z.imag, Z.real)):.2f} deg")

# 2. Reflection coefficient on a 120 ohm line
Z0 = 120.0
for ZL in (60.0, 120.0, 240.0):
    gamma = (ZL - Z0) / (ZL + Z0)
    vswr = (1 + abs(gamma)) / (1 - abs(gamma))
    rl = float("inf") if gamma == 0 else -20 * math.log10(abs(gamma))
    print(f"ZL={ZL:6.1f} -> gamma={gamma:+.3f}, VSWR={vswr:.2f}, RL={rl:.2f} dB")

# 3. 4-20 mA loop resistance budget
v_supply, v_min_tx, i_max, r_sense = 24.0, 10.5, 0.020, 250.0
r_max = (v_supply - v_min_tx) / i_max
print(f"Max loop resistance = {r_max:.0f} ohm")
print(f"Available for wiring = {r_max - r_sense:.0f} ohm")
```

**Output**

```text
X_L = 62.83 ohm
|Z| = 118.10 ohm, phase = 32.14 deg
ZL=  60.0 -> gamma=-0.333, VSWR=2.00, RL=9.54 dB
ZL= 120.0 -> gamma=+0.000, VSWR=1.00, RL=inf dB
ZL= 240.0 -> gamma=+0.333, VSWR=2.00, RL=9.54 dB
Max loop resistance = 675 ohm
Available for wiring = 425 ohm
```

### Measurement Practice

| Quantity | Instrument | Notes |
| --- | --- | --- |
| DC/AC voltage | Multimeter, oscilloscope | Use differential probes for floating differential signals; scope ground leads can create ground loops |
| Differential waveform | Oscilloscope with two channels (A − B math) or differential probe | Verify idle level and amplitude against the physical-layer spec |
| Loop current | Series multimeter (mA range), clamp-on mA meter, loop calibrator | Never measure current by connecting an ammeter across a voltage source |
| DC resistance / termination | Multimeter, **power off** | A correctly terminated RS-485 or CAN bus reads about 60 $\Omega$ between the two signal wires; about 120 $\Omega$ indicates one termination missing, and about 40 $\Omega$ indicates a third termination |
| Impedance / reflections | TDR (time-domain reflectometer), network analyzer, cable certifier | Locates impedance discontinuities by distance, using propagation velocity |

Results can vary with instrument bandwidth, probe loading, and temperature.

### Common Pitfalls

- **Treating $Z_0$ like a DC resistance:** an ohmmeter does not read the characteristic impedance of a cable.
- **Over-termination:** adding termination resistors at intermediate nodes or on star branches lowers the bus load below driver capability.
- **Under-termination:** omitting termination on a fast or long bus causes ringing and corrupted frames.
- **Ignoring GPD:** non-isolated nodes on separately grounded equipment can exceed common-mode limits.
- **Underestimating voltage drop:** long 24 VDC runs with thin conductors can drop below device minimum voltage under inrush.
- **Mixing cable types:** substituting cable with the wrong $Z_0$ (for example, 100 $\Omega$ Ethernet cable for 120 $\Omega$ buses) introduces mismatch. Many installations tolerate it at low data rates, but the margin is reduced.
- **Misreading polarity:** swapping A/B or CAN_H/CAN_L produces systematic communication failure.

**Key Points**

- Voltage is potential difference, current is charge flow, and resistance is frequency-independent opposition. Ohm's law ($V = IR$) links them.
- Impedance $Z = R + jX$ generalizes resistance to AC and includes inductive ($j\omega L$) and capacitive ($1/j\omega C$) reactance.
- Differential signaling transmits information as $V_+ - V_-$ and rejects common-mode noise within the receiver's specified range.
- Current-loop signaling (4-20 mA, HART, fieldbus current modulation) keeps the signal value independent of cable voltage drop.
- Characteristic impedance $Z_0 = \sqrt{L'/C'}$ is a cable property. Terminating the line with $Z_L = Z_0$ gives $\Gamma = 0$ and no reflection.
- Terminate multidrop buses only at the two physical ends, keep stubs short, and verify termination with a power-off resistance measurement.
- Always size conductors and loop budgets with $I^2R$ losses, temperature, and device minimum voltages in mind.

**Conclusion**

Voltage, current, resistance, and impedance determine how signals are generated, carried, and received in industrial networks. Understanding Ohm's law, complex impedance, characteristic impedance, and reflection behavior allows correct selection of cabling, termination, isolation, and power budgets, and lets you diagnose problems with a multimeter, oscilloscope, or TDR. Always confirm exact limits against the relevant protocol standard and device datasheet.

**Related Topics**

- Decibels, attenuation, and insertion loss in industrial cabling
- Differential signaling, common-mode rejection, and galvanic isolation
- Transmission line theory, TDR, and time-domain reflection analysis
- Shielding, grounding, and EMC practices for fieldbus cabling
- RS-232, RS-485, and CAN physical layer specifications
- Industrial Ethernet physical layer (twisted pair, magnetics, PoE)
- 4-20 mA loop design and HART communication
- Noise coupling mechanisms and filtering for signal lines
- Bandwidth, rise time, and maximum data rate versus cable length