## Direct Current and Alternating Current Systems


### Overview

Every PLC installation uses both Direct Current (DC) and Alternating Current (AC). A Programmable Logic Controller (PLC) is an industrial computer that reads field signals and drives field loads. Its internal electronics and most modern field devices run on low-voltage DC, while the plant supplies energy as AC because AC is efficient to generate, transmit, and transform. A control panel therefore typically converts incoming AC mains into regulated DC, while also distributing AC to motors, heaters, contactors, and drives.

A brief refresher on the underlying quantities: **voltage** ($V$, volts) is the electrical potential difference that drives charge, **current** ($I$, amperes) is the rate of charge flow, **resistance** ($R$, ohms) opposes current, and **Ohm's Law** ($V = I \times R$) relates them for resistive components. **Power** ($P$, watts) is the rate of energy conversion, $P = V \times I$.

**Key Points**

- **DC** maintains a constant polarity; current flows in one direction. PLC logic, most sensors, and most solenoid valves use 24 VDC.
- **AC** periodically reverses polarity and direction, typically sinusoidally at 50 Hz or 60 Hz. Mains distribution, motors, and many contactor coils use AC.
- **RMS (Root Mean Square)** values give the DC-equivalent heating effect of an AC waveform and are the values quoted on nameplates and datasheets.
- **Impedance** ($Z$) replaces resistance in AC circuits that contain inductance or capacitance.
- **Three-phase AC** is the standard for industrial motors and large loads.
- PLC input and output modules, power supplies, and wiring practices differ between DC and AC, and mixing them incorrectly is a common cause of damage and faults.
- Voltage levels, frequencies, wire colors, and codes vary by country and facility. Always follow local electrical codes and equipment documentation.

---

### Direct Current (DC) Fundamentals

#### Definition

In a DC circuit, the source polarity is fixed, so charge flows in a single direction (conventional current flows from the positive terminal through the load to the negative terminal). The voltage may be perfectly constant (a battery), or contain small residual variation called **ripple** (a rectified and filtered supply).

#### DC Waveform Types

| Waveform | Description | Example |
| --- | --- | --- |
| Pure (steady) DC | Constant magnitude | Battery, regulated SMPS output |
| Rectified (pulsating) DC | Unidirectional but varying magnitude | Output of a rectifier before filtering |
| Filtered DC with ripple | Nearly constant with small AC component riding on it | Unregulated supply with capacitor filter |
| PWM (pulse-width modulated) DC | Rapid on/off switching with a controlled duty cycle | Transistor output driving a dimmer or valve |

For a PWM waveform with peak voltage $V_{peak}$ and duty cycle $D$ (a fraction from 0 to 1), the average voltage is:

$$V_{avg} = D \times V_{peak}$$

#### DC Power Sources in Automation

| Source | Description |
| --- | --- |
| Switched-mode power supply (SMPS) | Converts AC mains to regulated DC (for example 24 VDC) using high-frequency switching; the standard PLC panel supply |
| Linear power supply | Uses a transformer, rectifier, and linear regulator; low noise but less efficient |
| Battery | Chemical storage; used for backup, memory retention, and portable equipment |
| UPS DC bus | Provides ride-through during mains loss |
| DC-DC converter | Changes one DC level to another (for example 24 V to 5 V) |
| Sensors and transmitters | Generate low-level DC signals (millivolt thermocouple signals, 4-20 mA loop currents, 0-10 V signals) |

#### Common DC Voltage Levels

| Voltage | Typical Use |
| --- | --- |
| 3.3 V, 5 V | Internal PLC electronics and logic |
| 12 V | Some sensors, small devices, communication gear |
| 24 VDC | Standard industrial control voltage: PLC I/O, sensors, solenoids, relays, HMIs |
| 48 VDC | Telecom, some servo and drive buses |
| 0-10 V, 1-5 V, ±10 V | Analog signal ranges (signals, not power) |
| 4-20 mA | Analog current signal (signal, not power) |

#### Advantages of DC in Control Systems

- Low voltage reduces shock hazard and wiring clearance requirements (subject to local regulations).
- Simple, stable, and easy to back up with batteries.
- No frequency, phase, or power factor to consider for resistive loads.
- Solid-state electronics operate directly from DC.
- Easy interface with sensors, transistor outputs, and analog circuits.

#### Limitations of DC

- Low voltage means high current for a given power, which increases voltage drop and wire size for long runs.
- Switching inductive DC loads is harder on contacts, because there is no natural current zero crossing to extinguish an arc.
- Inductive DC loads produce large voltage spikes when switched off and need suppression.
- Polarity matters: reversing connections can damage devices without reverse-polarity protection.

---

### Alternating Current (AC) Fundamentals

#### Definition

In an AC circuit the voltage periodically reverses polarity, and the current periodically reverses direction. In power systems the waveform is nominally sinusoidal:

$$v(t) = V_{peak} \sin(2\pi f t + \theta)$$

Where $v(t)$ is the instantaneous voltage, $V_{peak}$ is the peak amplitude, $f$ is the frequency in hertz (Hz), $t$ is time in seconds, and $\theta$ is the phase angle.

#### Sine Wave Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 620 300" width="620" height="300" role="img" aria-label="One cycle of a sinusoidal AC voltage showing peak, RMS, and period">
<title>AC Sine Wave and Key Values (svg_diagram)</title>
<rect x="0" y="0" width="620" height="300" fill="#ffffff" />
<text x="310" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">AC Sine Wave and Key Values (svg_diagram)</text>
<line x1="60" y1="150" x2="580" y2="150" stroke="#222222" stroke-width="1.5" />
<line x1="60" y1="40" x2="60" y2="260" stroke="#222222" stroke-width="1.5" />
<text x="590" y="154" font-family="Arial, sans-serif" font-size="12" fill="#222222">t</text>
<text x="48" y="48" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">+V</text>
<text x="48" y="262" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">−V</text>
<path d="M60,150 C125,40 190,40 320,150 C450,260 515,260 580,150" fill="none" stroke="#1f4e9c" stroke-width="3" />
<line x1="60" y1="70" x2="580" y2="70" stroke="#999999" stroke-width="1" stroke-dasharray="5,4" />
<text x="64" y="64" font-family="Arial, sans-serif" font-size="12" fill="#555555">V_peak</text>
<line x1="60" y1="80" x2="580" y2="80" stroke="#c0392b" stroke-width="1" stroke-dasharray="3,3" />
<text x="480" y="74" font-family="Arial, sans-serif" font-size="12" fill="#c0392b">V_RMS ≈ 0.707 × V_peak (illustrative level)</text>
<line x1="60" y1="285" x2="580" y2="285" stroke="#2e7d32" stroke-width="2" />
<line x1="60" y1="279" x2="60" y2="291" stroke="#2e7d32" stroke-width="2" />
<line x1="580" y1="279" x2="580" y2="291" stroke="#2e7d32" stroke-width="2" />
<text x="320" y="278" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#2e7d32">One period T = 1/f</text>
</svg>

The diagram is schematic; the dashed levels are illustrative and not drawn to exact scale.

#### Key AC Quantities

| Quantity | Symbol | Definition | Relationship |
| --- | --- | --- | --- |
| Peak value | $V_{peak}$ | Maximum instantaneous amplitude | - |
| Peak-to-peak | $V_{pp}$ | Positive peak to negative peak | $V_{pp} = 2 V_{peak}$ |
| RMS value | $V_{RMS}$ | DC-equivalent heating value | $V_{RMS} = V_{peak}/\sqrt{2} \approx 0.707 V_{peak}$ |
| Average (rectified) value | $V_{avg}$ | Mean of the absolute value over a cycle | $V_{avg} = (2/\pi) V_{peak} \approx 0.637 V_{peak}$ |
| Frequency | $f$ | Cycles per second, in hertz | $f = 1/T$ |
| Period | $T$ | Time for one full cycle | $T = 1/f$ |
| Angular frequency | $\omega$ | Radians per second | $\omega = 2\pi f$ |
| Phase angle | $\phi$ or $\theta$ | Angular offset between waveforms | In degrees or radians |

The RMS value is defined mathematically as:

$$V_{RMS} = \sqrt{\frac{1}{T}\int_0^T v(t)^2\, dt}$$

For a pure sine wave this evaluates to $V_{peak}/\sqrt{2}$. Voltmeters not labeled "True RMS" typically assume a sinusoidal waveform, and can read incorrectly on distorted waveforms such as those produced by variable frequency drives.

#### Common Frequencies

| Frequency | Typical Region or Use |
| --- | --- |
| 50 Hz | Europe, Asia, Africa, much of South America and Oceania |
| 60 Hz | North America, parts of South America and Asia |
| 400 Hz | Aircraft and some military systems |
| Variable (0 to several hundred Hz) | Output of variable frequency drives (VFDs) |

The period at 50 Hz is 20 ms and at 60 Hz is approximately 16.67 ms.

#### Why AC Dominates Power Distribution

- **Transformers** easily step AC voltage up or down, enabling efficient high-voltage transmission (lower current, lower $I^2R$ loss) and safe low-voltage use.
- **AC generators** and **induction motors** are simple, robust, and economical.
- **Three-phase systems** deliver smooth, constant power and enable self-starting motors.
- Current naturally passes through zero twice per cycle, which helps extinguish arcs when contacts open.

#### Worked Example: Peak and RMS Conversion

**Example**

A nominal 230 VAC single-phase supply has an RMS value of 230 V. Find its peak voltage, peak-to-peak voltage, and the period at 50 Hz.

$$V_{peak} = 230 \times \sqrt{2} \approx 325.3\ \text{V}$$



$$V_{pp} = 2 \times 325.3 \approx 650.6\ \text{V}$$



$$T = \frac{1}{50} = 0.020\ \text{s} = 20\ \text{ms}$$

**Output**

| Quantity | Value |
| --- | --- |
| RMS voltage | 230 V |
| Peak voltage | about 325.3 V |
| Peak-to-peak voltage | about 650.6 V |
| Period | 20 ms |

This is why insulation, capacitors, and surge protectors on a 230 VAC circuit must withstand a peak above 325 V, not just 230 V.

---

### AC Circuit Elements: Reactance and Impedance

#### Resistive, Inductive, and Capacitive Behavior

In a purely resistive AC circuit, voltage and current are in phase. Inductors and capacitors store energy in magnetic and electric fields respectively, and oppose current in a frequency-dependent way called **reactance**, measured in ohms.

| Element | Symbol | Reactance | Phase Relationship |
| --- | --- | --- | --- |
| Resistor | $R$ | $R$ (frequency independent) | Current in phase with voltage |
| Inductor (coil, motor winding, solenoid) | $L$ (henries) | $X_L = 2\pi f L$ | Current lags voltage by up to 90° |
| Capacitor | $C$ (farads) | $X_C = \dfrac{1}{2\pi f C}$ | Current leads voltage by up to 90° |

Inductive reactance increases with frequency, while capacitive reactance decreases with frequency.

#### Impedance

The total opposition to current in an AC circuit is the impedance $Z$. For a series R-L-C circuit:

$$Z = \sqrt{R^2 + (X_L - X_C)^2}$$

The phase angle between voltage and current is:

$$\phi = \arctan\left(\frac{X_L - X_C}{R}\right)$$

Ohm's Law generalizes to AC using RMS values:

$$V_{RMS} = I_{RMS} \times Z$$

#### Worked Example: AC Contactor Coil

**Example**

An AC contactor coil has a resistance of $R = 50\ \Omega$ and an inductance of $L = 0.5\ \text{H}$. It is energized from 120 VAC at 60 Hz with the armature closed (sealed). Find the reactance, impedance, and current.

$$X_L = 2\pi f L = 2\pi \times 60 \times 0.5 \approx 188.5\ \Omega$$



$$Z = \sqrt{50^2 + 188.5^2} = \sqrt{2500 + 35532} \approx 195.0\ \Omega$$



$$I = \frac{120}{195.0} \approx 0.615\ \text{A}$$

Phase angle:

$$\phi = \arctan\left(\frac{188.5}{50}\right) \approx 75.1^\circ$$

**Output**

| Quantity | Value |
| --- | --- |
| Inductive reactance | about 188.5 Ω |
| Impedance | about 195.0 Ω |
| Sealed-state current | about 0.615 A |
| Phase angle | about 75.1° (current lags voltage) |

The coil values are hypothetical. Real contactors have a much lower impedance (and higher inrush current) before the armature closes, because the air gap reduces inductance. If the armature fails to seat, the coil can overheat. Exact behavior varies by manufacturer and coil design.

---

### AC Power: Real, Reactive, and Apparent

In AC circuits with reactive elements, three kinds of power exist:

| Quantity | Symbol | Unit | Meaning |
| --- | --- | --- | --- |
| Real (active) power | $P$ | W (kW) | Power converted to work or heat |
| Reactive power | $Q$ | VAR (kVAR) | Power exchanged back and forth with magnetic and electric fields |
| Apparent power | $S$ | VA (kVA) | Product of RMS voltage and RMS current |

$$S = V_{RMS} \times I_{RMS}$$



$$P = S \cos\phi \qquad Q = S \sin\phi \qquad S^2 = P^2 + Q^2$$

The **power factor** is:

$$PF = \frac{P}{S} = \cos\phi \quad \text{(for sinusoidal waveforms)}$$

#### Power Triangle

```mermaid
flowchart LR
    S["Apparent power S (VA) = V x I"] --> P["Real power P (W) = S cos(phi)"]
    S --> Q["Reactive power Q (VAR) = S sin(phi)"]
    P --> W["Useful work and heat"]
    Q --> F["Magnetic and electric field energy, returned to source"]
    S --> PF["Power factor PF = P / S"]
```

#### Power Factor Considerations

| Power Factor | Meaning |
| --- | --- |
| 1.0 (unity) | Purely resistive load; all apparent power is real power |
| 0.8 to 0.95 | Typical lightly to moderately loaded induction motors and transformers (varies widely with load) |
| Below 0.7 | Poor; large reactive current for little useful power |

A low power factor causes higher current for the same real power, which increases wiring losses and requires larger transformers, cables, and breakers. Many utilities charge penalties for low power factor in industrial facilities. Correction is often done with capacitor banks. Tariff rules vary by utility.

#### Worked Example: Real Power of a Single-Phase Load

**Example**

A single-phase motor draws 8 A from a 230 VAC supply at a power factor of 0.85. Find the apparent, real, and reactive power.

$$S = 230 \times 8 = 1840\ \text{VA}$$



$$P = 1840 \times 0.85 = 1564\ \text{W}$$



$$\phi = \arccos(0.85) \approx 31.8^\circ$$



$$Q = 1840 \times \sin(31.8^\circ) \approx 969\ \text{VAR}$$

**Output**

| Quantity | Value |
| --- | --- |
| Apparent power $S$ | 1840 VA |
| Real power $P$ | 1564 W |
| Reactive power $Q$ | about 969 VAR |

---

### Three-Phase AC Systems

#### Concept

A three-phase system uses three sinusoidal voltages of equal magnitude, each displaced by 120° in phase from the others. Three-phase supply is the industrial standard for motors, large heaters, and drives.

| Advantage | Explanation |
| --- | --- |
| Constant instantaneous power (balanced load) | Smooth torque in motors |
| Rotating magnetic field | Induction motors self-start without extra starting components |
| Conductor efficiency | More power per kilogram of conductor than single-phase |
| Flexible voltage availability | Line-to-line and line-to-neutral voltages available from one system |

#### Phase Waveforms

The three phase voltages can be written as:

$$v_A(t) = V_{peak}\sin(\omega t)$$



$$v_B(t) = V_{peak}\sin(\omega t - 120^\circ)$$



$$v_C(t) = V_{peak}\sin(\omega t - 240^\circ)$$

Phase sequence (ABC versus ACB) determines motor rotation direction. Swapping any two phases reverses the rotation of a three-phase induction motor.

#### Wye (Star) and Delta Connections

| Configuration | Line-to-Line vs Phase Voltage | Line vs Phase Current | Neutral |
| --- | --- | --- | --- |
| Wye (star) | $V_L = \sqrt{3} \times V_{ph}$ | $I_L = I_{ph}$ | Available |
| Delta | $V_L = V_{ph}$ | $I_L = \sqrt{3} \times I_{ph}$ | Not normally available |

Common examples (these vary by country): a 400 V line-to-line wye system provides about 230 V line-to-neutral, and a 208 V line-to-line wye system provides about 120 V line-to-neutral, because $400/\sqrt{3} \approx 231$ and $208/\sqrt{3} \approx 120$.

#### Three-Phase Power

For a balanced three-phase load:

$$S = \sqrt{3} \times V_L \times I_L$$



$$P = \sqrt{3} \times V_L \times I_L \times PF$$

#### Worked Example: Three-Phase Motor Current

**Example**

A 15 kW three-phase motor operates from a 400 VAC supply with a power factor of 0.88 and an efficiency of 91%. Estimate the line current at full load.

Electrical input power:

$$P_{in} = \frac{P_{out}}{\eta} = \frac{15{,}000}{0.91} \approx 16{,}484\ \text{W}$$

Line current:

$$I_L = \frac{P_{in}}{\sqrt{3} \times V_L \times PF} = \frac{16{,}484}{1.732 \times 400 \times 0.88} \approx 27.0\ \text{A}$$

**Output**

| Quantity | Value |
| --- | --- |
| Input electrical power | about 16.5 kW |
| Line current | about 27.0 A |

The motor nameplate full-load amperes (FLA) value and local electrical code tables take precedence over calculated estimates when sizing conductors and protection.

---

### Conversion Between AC and DC

#### Power Conversion Chain

```mermaid
flowchart LR
    A["AC mains input"] --> B["EMI filter and input protection"]
    B --> C["Rectifier: AC to pulsating DC"]
    C --> D["Bulk capacitor filter: smoothing"]
    D --> E["High-frequency switching stage and isolation transformer"]
    E --> F["Output rectifier and filter"]
    F --> G["Regulated DC output, for example 24 VDC"]
    G --> H["PLC, sensors, and I/O loads"]
    G -. "feedback" .-> E
```

#### Rectification

A **rectifier** converts AC to DC using diodes, which conduct in one direction only.

| Rectifier Type | Description | Output (no filter) |
| --- | --- | --- |
| Half-wave | One diode passes only one half-cycle | Pulses at line frequency; average $\approx 0.318 V_{peak}$ |
| Full-wave (center-tapped or bridge) | Both half-cycles are used | Pulses at twice the line frequency; average $\approx 0.637 V_{peak}$ |
| Three-phase bridge | Six diodes rectify three phases | Low ripple, six pulses per cycle |

For a full-wave bridge rectifier with a smoothing capacitor, the unloaded DC level approaches the AC peak value minus diode drops:

$$V_{DC} \approx V_{peak} - 2V_{diode}$$

Where $V_{diode}$ is the forward drop of each conducting diode, approximately 0.7 V for silicon.

#### Ripple

Ripple is the residual AC variation on a DC output. For a capacitor-filtered full-wave rectifier, an approximation for ripple voltage is:

$$V_{ripple} \approx \frac{I_{load}}{2 f C}$$

Where $f$ is the AC line frequency, $C$ is the filter capacitance, and $I_{load}$ is the load current. This is an approximation that assumes a roughly constant load current and small ripple.

#### Switched-Mode Power Supplies (SMPS)

Most PLC panel supplies are SMPS units. The AC input is rectified and filtered, then chopped at tens to hundreds of kilohertz, passed through a small high-frequency isolation transformer, rectified again, and regulated through feedback.

| Feature | Typical Characteristic |
| --- | --- |
| Efficiency | Commonly in the high 80s to mid 90s percent (varies by model and load) |
| Input range | Universal input ranges (for example 100 to 240 VAC) are common, depending on model |
| Output regulation | Tight regulation of the DC output across load and line variation |
| Protection | Overload, short circuit, over-temperature, sometimes overvoltage |
| Hold-up time | Brief output ride-through during mains dips, from stored energy in capacitors |
| Inrush current | Capacitor charging at power-up can cause a high momentary current; the supply datasheet specifies the value |

#### Supply Sizing Example

**Example**

A panel has a 24 VDC load total of 6.4 A. Select a supply with a 25% margin and estimate the AC input current at 230 VAC with 91% efficiency and an assumed power factor of 0.95.

Required output current:

$$I_{out,req} = 6.4 \times 1.25 = 8.0\ \text{A}$$

Output power at the actual load:

$$P_{out} = 24 \times 6.4 = 153.6\ \text{W}$$

Input power and current:

$$P_{in} = \frac{153.6}{0.91} \approx 168.8\ \text{W}$$



$$I_{in} = \frac{P_{in}}{V \times PF} = \frac{168.8}{230 \times 0.95} \approx 0.77\ \text{A}$$

Heat dissipated in the supply:

$$P_{heat} = P_{in} - P_{out} \approx 168.8 - 153.6 = 15.2\ \text{W}$$

**Output**

| Item | Value |
| --- | --- |
| Recommended supply | 24 VDC, 10 A (next common size above 8 A) |
| AC input current at actual load | about 0.77 A |
| Heat dissipation at actual load | about 15.2 W |

Verify the supply's temperature derating and inrush current against its datasheet when selecting upstream breakers.

#### Inversion: DC to AC

An **inverter** converts DC to AC. Examples in automation include UPS systems and VFDs. A VFD typically rectifies incoming AC to a DC bus, then uses transistor switching (PWM) to synthesize a variable-voltage, variable-frequency AC output for motor speed control.

```mermaid
flowchart LR
    A["Fixed AC input: 50 or 60 Hz"] --> B["Rectifier"]
    B --> C["DC bus with capacitors"]
    C --> D["Inverter: PWM switching of IGBTs"]
    D --> E["Variable voltage and frequency AC output"]
    E --> F["AC induction motor"]
    G["PLC speed reference: analog or fieldbus"] --> D
```

---

### Transformers

A transformer transfers AC energy between circuits by magnetic coupling. It works only with AC (or changing DC), not steady DC.

#### Ideal Transformer Relationships

$$\frac{V_s}{V_p} = \frac{N_s}{N_p} \qquad \frac{I_s}{I_p} = \frac{N_p}{N_s}$$

Where $V$, $I$, and $N$ are voltage, current, and number of turns, with subscripts $p$ for primary and $s$ for secondary. For an ideal transformer, input power equals output power.

| Transformer Use in Control Panels | Purpose |
| --- | --- |
| Control power transformer (for example 480 VAC to 120 VAC) | Provides control voltage from a higher-voltage supply |
| Isolation transformer | Galvanic isolation between supply and equipment; reduces common-mode noise |
| Step-down for SMPS | Typically internal to the SMPS |
| Autotransformer | Single winding with taps; lighter and cheaper, but no isolation |

#### Worked Example: Control Transformer

**Example**

A control transformer steps 480 VAC down to 120 VAC and supplies 250 VA of control loads. Find the secondary current, and the primary current assuming an ideal transformer.

$$I_s = \frac{250}{120} \approx 2.08\ \text{A}$$



$$I_p = \frac{250}{480} \approx 0.521\ \text{A}$$

**Output**

| Winding | Voltage | Current |
| --- | --- | --- |
| Secondary | 120 V | about 2.08 A |
| Primary | 480 V | about 0.521 A |

Real transformers have losses and magnetizing current, and the inrush current at energization can be many times the rated current. Select the transformer by VA rating with consideration for the inrush of contactor coils, and follow the manufacturer's guidance.

---

### DC and AC in PLC Hardware

#### PLC Power Supply Options

| Power Type | Typical Input | Notes |
| --- | --- | --- |
| DC-powered PLC | 24 VDC | Common in compact and modular PLCs; easy battery backup; powered from a panel SMPS |
| AC-powered PLC | 100-240 VAC (typical range) | Internal supply converts to DC; common in larger systems |
| Redundant power | Two supplies with redundancy modules | Improves availability |

Always check the CPU or rack power supply's rated input range and protection needs. Applying the wrong supply type can destroy the unit.

#### DC and AC Input Modules

| Module Type | Detects | Considerations |
| --- | --- | --- |
| DC input (sinking or sourcing) | 24 VDC signals | Polarity-dependent; match the sensor type (PNP or NPN) |
| AC input | 120 VAC or 230 VAC signals | Polarity independent; leakage currents from some two-wire sensors can falsely activate the input; slower response due to AC filtering |
| AC/DC input | Either type | Flexible; datasheet defines thresholds |

#### DC and AC Output Modules

| Output Type | Switches | Characteristics |
| --- | --- | --- |
| Relay | AC or DC | Galvanic isolation; usable on mixed voltages; limited mechanical life; slower switching |
| Transistor (DC) | DC only | Fast, long life; polarity-sensitive; suited to 24 VDC loads |
| Triac (AC) | AC only | Solid-state AC switching; off-state leakage current; not suitable for DC |

**Never apply DC to a triac output, and never switch AC with a DC transistor output.** A triac, once it conducts on a DC supply, does not turn off because there is no zero crossing. A DC transistor output has a polarity and limited voltage rating, and can be destroyed by AC.

#### Switching Inductive Loads

| Load Type | Hazard When Switched Off | Typical Suppression |
| --- | --- | --- |
| DC relay coil or solenoid | Large reverse voltage spike (flyback) | Flyback (freewheeling) diode across the coil, observing polarity |
| AC coil or solenoid | Voltage spike and contact arcing | RC snubber or varistor (MOV) across the coil or load |

A flyback diode across a DC coil slows the release time of the device slightly. A Zener-and-diode or varistor arrangement can be used when faster release is required. Specific values should follow the device datasheet.

#### Sinking and Sourcing (DC Only)

| Term | Meaning (conventional current) |
| --- | --- |
| Sourcing | The device supplies positive current to the load |
| Sinking | The device receives current from the load toward 0 V |

A PNP (sourcing) sensor output switches positive voltage to the input, and an NPN (sinking) sensor output switches the input to 0 V. The PLC input module must be compatible with the sensor type. These concepts apply to DC circuits only.

---

### Comparison of DC and AC Systems

| Property | DC | AC |
| --- | --- | --- |
| Polarity | Constant | Reverses periodically |
| Typical control voltage | 24 VDC | 120 VAC, 230 VAC |
| Frequency | 0 Hz | 50 or 60 Hz (mains) |
| Voltage change using transformers | Not possible directly | Easy |
| Power calculation | $P = V \times I$ | $P = V \times I \times PF$ (single phase) |
| Opposition to current | Resistance | Impedance (R, X_L, X_C) |
| Shock hazard at typical levels | Lower at 24 V | Higher at 120 to 480 V |
| Arc extinction when switching | Harder (no zero crossing) | Easier (zero crossing twice per cycle) |
| Typical PLC uses | Logic, sensors, solenoids, analog | Motors, heaters, contactors, large loads |
| Polarity sensitivity of devices | Yes, most devices | Usually no |
| Typical conversion device | DC-DC converter, inverter | Rectifier, transformer |

---

### Wiring, Safety, and Noise Practices

#### Wire Color Conventions

Wire color codes differ by country and standard. Commonly encountered practices include:

| Circuit | Typical Practice (varies by region and standard) |
| --- | --- |
| AC line conductors | Black, red, blue, brown, grey depending on region |
| AC neutral | White, grey, or blue depending on region |
| Protective earth | Green, or green with yellow stripe |
| DC positive (24 VDC) | Red or blue in many panels |
| DC common (0 V) | Blue or black in many panels |

Verify the standard in use at the facility before wiring.

#### Separation of AC and DC Wiring

- Route low-level DC and analog signal cables apart from AC power and motor cables to reduce inductive and capacitive noise coupling.
- Cross power and signal cables at right angles where they must intersect.
- Use shielded twisted-pair cable for analog signals and communications, with shield termination following the equipment guidelines.
- Keep VFD output cables (which carry fast PWM edges) separated from signal cables, and use shielded motor cable where specified by the drive manufacturer.

#### Protection

| Device | Purpose |
| --- | --- |
| Fuse or miniature circuit breaker | Overcurrent protection; AC and DC breakers are rated differently, and a breaker rated only for AC must not be assumed suitable for DC |
| Residual-current device (RCD or GFCI) | Detects earth leakage; used for personal and equipment protection on AC |
| Surge protective device (SPD) | Limits transient overvoltage |
| Electronic DC circuit protector | Current-limits per channel on 24 VDC rails; avoids nuisance trips of the supply |

#### Safety Reminders

- Electrical work must be performed by qualified personnel following local regulations and site lockout/tagout (LOTO) procedures.
- Verify the absence of voltage with a rated meter before touching conductors.
- Capacitors in power supplies and VFDs can retain dangerous charge after power removal, and discharge time is specified by the manufacturer.
- Even 24 VDC systems can cause burns or ignite fires when shorted, because a power supply can deliver very high currents.
- AC and DC arcs have different behavior: DC arcs are harder to interrupt, so switching and disconnect devices must be rated for the DC voltage and current in use.

---

### Measurement of DC and AC Quantities

| Measurement | DC Practice | AC Practice |
| --- | --- | --- |
| Voltage | Multimeter in DC mode, in parallel; observe polarity | Multimeter in AC mode; use a True RMS meter for distorted waveforms |
| Current | Meter in series, or DC-capable clamp meter (Hall-effect) | Clamp meter around a single conductor; standard AC clamps use current transformers |
| Ripple | Oscilloscope with AC coupling on the DC output | Not applicable |
| Frequency | Not applicable | Meter with Hz function or oscilloscope |
| Power | Multiply $V$ and $I$ | Power analyzer or wattmeter (measures $P$, $S$, PF) |
| Waveform shape | Oscilloscope | Oscilloscope or power quality analyzer |

An AC-only clamp meter cannot measure DC current. A clamp meter used on a multi-conductor cable reads the vector sum of currents, which is near zero for a healthy single-phase cable. Clamp around a single conductor.

---

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| PLC resets or browns out intermittently | Low or noisy 24 VDC, supply overloaded, voltage drop in wiring | Measure at the PLC terminals under load; check ripple with an oscilloscope |
| 24 VDC supply output voltage low or in hiccup mode | Overload or short circuit on the DC rail | Disconnect loads in groups to find the fault; measure total current |
| AC input stays ON when device is off | Leakage current from a two-wire sensor or snubber | Measure voltage across the input; add a bleeder resistor if recommended by the manufacturer |
| Triac output load never turns fully off | Off-state leakage current | Check leakage specification; add a parallel load resistor if appropriate |
| DC output transistor fails repeatedly | Missing flyback suppression, overcurrent, wrong polarity | Inspect suppression diode and load current |
| Contactor chatters or coil overheats | Low coil voltage, armature not seating, wrong coil voltage rating | Measure coil voltage at pull-in; check coil rating |
| Motor runs backward | Two phases swapped | Verify phase sequence; swap any two phases at the motor or starter |
| Motor overheats with unbalanced currents | Unbalanced supply voltage or single phasing | Measure all three line currents and voltages |
| Analog signal noise correlates with motor operation | Coupling from AC or VFD cables | Re-route cables, check shield termination and grounding |
| Breaker trips on power-up | High inrush current from transformer, capacitors, or SMPS | Check inrush specifications; use a breaker curve suited to inrush |

#### Diagnostic Flow for a Dead 24 VDC Rail

```mermaid
flowchart TD
    A["24 VDC rail dead or low"] --> B{"AC input voltage present at the supply?"}
    B -- "No" --> C["Check upstream breaker, disconnect, and fuses"]
    B -- "Yes" --> D{"Supply output voltage present with all loads disconnected?"}
    D -- "Yes" --> E["Reconnect loads in groups; find the group that collapses the voltage"]
    D -- "No" --> F["Check supply status LED, input range, and protection trip"]
    F --> G["Replace or reset supply if its fault persists"]
    E --> H{"Voltage low only under load?"}
    H -- "Yes" --> I["Check total current against rating, voltage drop in cables, and shorted devices"]
    H -- "No" --> J["Verify distribution wiring and terminals"]
```

---

### Common Mistakes

1. **Applying the wrong supply type** (AC to a DC-only device, or DC to an AC-only device).
2. **Quoting AC voltage as peak instead of RMS** when comparing to DC voltage or sizing insulation and components.
3. **Using Ohm's Law with only resistance for AC inductive loads,** ignoring impedance and power factor.
4. **Confusing VA with watts** when sizing transformers, UPS units, and generators.
5. **Switching AC loads with a DC transistor output,** or DC loads with a triac output.
6. **Omitting flyback or snubber protection** on inductive loads.
7. **Using breakers and switches rated only for AC** on DC circuits.
8. **Measuring distorted waveforms with an averaging meter** instead of a True RMS meter.
9. **Running AC power, VFD output, and analog signal cables together** in the same tray or conduit without separation.
10. **Mixing up polarity** on DC devices, or mismatching PNP and NPN sensors with sinking and sourcing input modules.
11. **Neglecting inrush current** of transformers, contactor coils, and power supplies when selecting protection.
12. **Overlooking temperature derating** of power supplies mounted in warm enclosures.

---

### Quick Reference Summary

| Item | Formula or Fact |
| --- | --- |
| RMS from peak (sine) | $V_{RMS} = V_{peak}/\sqrt{2} \approx 0.707 V_{peak}$ |
| Peak from RMS (sine) | $V_{peak} = \sqrt{2}\, V_{RMS} \approx 1.414 V_{RMS}$ |
| Period | $T = 1/f$ |
| Inductive reactance | $X_L = 2\pi f L$ |
| Capacitive reactance | $X_C = 1/(2\pi f C)$ |
| Impedance (series RLC) | $Z = \sqrt{R^2 + (X_L - X_C)^2}$ |
| Apparent power (single phase) | $S = V I$ |
| Real power (single phase) | $P = V I \cos\phi$ |
| Three-phase real power | $P = \sqrt{3} V_L I_L \cos\phi$ |
| Wye line voltage | $V_L = \sqrt{3} V_{ph}$ |
| Delta line current | $I_L = \sqrt{3} I_{ph}$ |
| Transformer ratio | $V_s/V_p = N_s/N_p$ |
| Full-wave rectified average | $V_{avg} \approx 0.637 V_{peak}$ |
| PWM average | $V_{avg} = D \times V_{peak}$ |

**Conclusion**

Direct current and alternating current each play a defined role in automation. DC, usually 24 VDC, powers PLC logic, sensors, and solenoid valves, offering low voltage, simple wiring, and compatibility with solid-state electronics. AC delivers bulk power to motors, heaters, and contactors, benefits from easy transformation, and is distributed in three-phase form for industrial loads. Converting between them with rectifiers, SMPS units, inverters, and VFDs sits at the heart of nearly every control panel. Correct selection of input and output module types, suppression for inductive loads, proper protective devices, accurate measurement of RMS and power quantities, and disciplined wiring separation prevent most electrical faults. Voltage levels, wire colors, device ratings, and inrush behavior vary by region and manufacturer, so confirm all values against local codes and product documentation.

**Related Topics**

- Impedance, Reactance, and Phasors in Detail
- Power Factor Correction
- Three-Phase Motor Starting Methods and Motor Control Circuits
- Variable Frequency Drives and Motor Control
- Switched-Mode Power Supply Selection and Redundancy
- Sinking and Sourcing I/O Wiring
- Relay, Triac, and Transistor Output Selection
- Flyback Diodes, Snubbers, and Surge Suppression
- Grounding, Bonding, and Shielding
- Circuit Protection and Overcurrent Device Coordination
- Wire Sizing and Voltage Drop
- Power Quality, Harmonics, and True RMS Measurement
- Electrical Safety and Lockout/Tagout