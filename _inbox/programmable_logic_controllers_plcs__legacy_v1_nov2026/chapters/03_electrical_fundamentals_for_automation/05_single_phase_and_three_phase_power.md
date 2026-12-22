## Single Phase and Three Phase Power


### Overview

Industrial facilities distribute alternating current (AC) electrical energy in two main forms: single-phase and three-phase. A Programmable Logic Controller (PLC) panel typically draws single-phase power for its control circuits (PLC power supply, 24 VDC supplies, control transformers, outlets, lighting), while the plant machinery it controls (motors, heaters, compressors, pumps, variable frequency drives) is commonly fed with three-phase power.

A brief refresher on the underlying quantities: **voltage** ($V$, volts) is the electrical potential difference, **current** ($I$, amperes) is the flow of charge, **RMS (Root Mean Square)** is the DC-equivalent heating value of an AC waveform and is the value quoted on nameplates, **real power** ($P$, watts) is power converted to useful work or heat, **apparent power** ($S$, volt-amperes) is the product of RMS voltage and RMS current, and **power factor** ($PF = P/S$) is the ratio of real to apparent power.

**Key Points**

- **Single-phase power** uses one alternating voltage waveform. It is used for lighting, control circuits, small motors, and electronics.
- **Three-phase power** uses three alternating voltages of equal magnitude, displaced by 120° from one another. It is the industrial standard for motors, large heaters, and drives.
- A balanced three-phase load draws **constant instantaneous power**, which produces smooth motor torque. Single-phase power pulsates at twice the line frequency.
- For the same power, three-phase delivery requires less conductor material and lower per-conductor current than single-phase.
- Three-phase **line-to-line voltage** equals $\sqrt{3}$ times the **line-to-neutral voltage** in a wye (star) system.
- The three-phase power formula is $P = \sqrt{3} \times V_L \times I_L \times PF$.
- Swapping any two phases reverses the rotation of a three-phase induction motor.
- Voltage levels, frequencies, conductor colors, and wiring codes vary by country and facility. Always follow local electrical codes and equipment documentation.

---

### Single-Phase Power

#### Definition

A single-phase system supplies power with one alternating voltage waveform measured between a line (hot) conductor and a neutral conductor, or between two line conductors in some distribution schemes.

$$v(t) = V_{peak}\sin(2\pi f t)$$

Where $f$ is the frequency (50 Hz or 60 Hz in mains systems) and $V_{peak} = \sqrt{2} \times V_{RMS}$ for a sine wave.

#### Instantaneous Power in a Single-Phase Resistive Load

For a purely resistive load, voltage and current are in phase, and instantaneous power is:

$$p(t) = v(t) \times i(t) = V_{peak} I_{peak} \sin^2(\omega t) = \frac{V_{peak} I_{peak}}{2}\left[1 - \cos(2\omega t)\right]$$

The power pulsates at twice the line frequency, between zero and a peak value, with an average of $V_{RMS} \times I_{RMS}$. This pulsation is why single-phase motors have lower power density and need a starting mechanism, and why single-phase rectified supplies need larger filter capacitors than three-phase ones.

#### Single-Phase Power Formulas

| Quantity | Formula |
| --- | --- |
| Apparent power | $S = V \times I$ |
| Real power | $P = V \times I \times \cos\phi$ |
| Reactive power | $Q = V \times I \times \sin\phi$ |
| Power factor | $PF = P/S = \cos\phi$ (for sinusoidal waveforms) |
| Current from real power | $I = \dfrac{P}{V \times PF}$ |

#### Common Single-Phase Distribution Schemes

| Scheme | Description | Typical Voltages (vary by region) |
| --- | --- | --- |
| Line-to-neutral | One line conductor plus neutral | 120 V (North America), 230 V (Europe and many other regions) |
| Split-phase | A center-tapped transformer secondary provides two 180° opposed lines with a neutral at the center tap | 120 V line-to-neutral and 240 V line-to-line (North America) |
| Line-to-line from a three-phase source | Two phases of a three-phase system | 208 V, 240 V, 400 V, or 480 V depending on the system |

In split-phase (center-tapped) systems, the two line voltages are 180° apart. Loads connected line-to-line receive double the line-to-neutral voltage.

#### Single-Phase Applications in PLC Systems

| Application | Notes |
| --- | --- |
| PLC and 24 VDC power supply input | Many panel supplies accept a universal single-phase input range (for example 100 to 240 VAC, model dependent) |
| Control transformer secondary | Typically 120 VAC or 230 VAC for contactor coils, pilot lights, and relays |
| Panel lighting and service outlets | Convenience power in cabinets |
| Small fans and heaters | Cabinet cooling and anti-condensation |
| Small single-phase motors | Fractional horsepower loads |
| HMI and networking equipment | Often powered from 24 VDC derived from single-phase AC |

#### Limitations of Single-Phase

- Pulsating power delivery.
- Single-phase induction motors have no inherent rotating magnetic field and require a starting winding, capacitor, or other starting device.
- Higher current per kilowatt than three-phase at the same line voltage, requiring larger conductors for large loads.
- Practical size limits for motors, usually fractions of a horsepower to a few horsepower, depending on supply and local rules.

#### Worked Example: Single-Phase Load Current

**Example**

A single-phase heater is rated 3 kW at 230 VAC (resistive, $PF = 1$). Find the current.

$$I = \frac{P}{V \times PF} = \frac{3000}{230 \times 1} \approx 13.04\ \text{A}$$

**Output**

| Quantity | Value |
| --- | --- |
| Line current | about 13.04 A |
| Apparent power | 3000 VA (equals real power for a resistive load) |

A circuit for a continuous load commonly requires protective device and conductor ratings with margin above the calculated current. The margin and method depend on local electrical code.

---

### Three-Phase Power

#### Definition

A three-phase system uses three alternating voltages of equal magnitude and frequency, each displaced from the next by 120° (one third of a cycle). The three conductors are commonly called phases or lines (L1, L2, L3, or A, B, C).

$$v_A(t) = V_{peak}\sin(\omega t)$$



$$v_B(t) = V_{peak}\sin(\omega t - 120^\circ)$$



$$v_C(t) = V_{peak}\sin(\omega t - 240^\circ)$$

At any instant the three voltages sum to zero in a balanced system:

$$v_A(t) + v_B(t) + v_C(t) = 0$$

#### Three-Phase Waveform Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" role="img" aria-label="Three sinusoidal voltages displaced by 120 degrees">
<title>Three-Phase Voltage Waveforms (svg_diagram)</title>
<rect x="0" y="0" width="640" height="320" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Three-Phase Voltage Waveforms (svg_diagram)</text>
<line x1="50" y1="160" x2="600" y2="160" stroke="#222222" stroke-width="1.5" />
<line x1="50" y1="45" x2="50" y2="275" stroke="#222222" stroke-width="1.5" />
<text x="610" y="164" font-family="Arial, sans-serif" font-size="12" fill="#222222">t</text>
<text x="40" y="52" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">+V</text>
<text x="40" y="278" text-anchor="end" font-family="Arial, sans-serif" font-size="12" fill="#222222">−V</text>
<path id="phaseA" d="M50,160 C115.3,45 180.7,45 233.3,160 C285.7,275 351.3,275 416.7,160 C482,45 547.3,45 600,160" fill="none" stroke="#c0392b" stroke-width="2.5" transform="scale(1,1)" />
<path d="M50,236.7 C80,275 115,275 141.7,236.7 C168.3,198.3 190,100 233.3,60 C276.7,20 330,60 363,160 C396,260 440,290 483,236.7" fill="none" stroke="#1f4e9c" stroke-width="2.5" opacity="0" />
<path d="M50,160 Q141.7,-30 233.3,160 T416.7,160 T600,160" fill="none" stroke="#c0392b" stroke-width="2.5" opacity="0" />
<path d="M50,236 Q96,290 141.7,236 Q188,150 233.3,60 Q279,-20 325,60 Q371,150 416.7,236 Q462,290 508,236 Q554,150 600,60" fill="none" stroke="#1f4e9c" stroke-width="2.5" opacity="0" />
<text x="70" y="64" font-family="Arial, sans-serif" font-size="12" fill="#c0392b">Phase A (0°)</text>
<text x="70" y="82" font-family="Arial, sans-serif" font-size="12" fill="#1f4e9c">Phase B (−120°)</text>
<text x="70" y="100" font-family="Arial, sans-serif" font-size="12" fill="#2e7d32">Phase C (−240°)</text>
<line x1="50" y1="300" x2="600" y2="300" stroke="#555555" stroke-width="1" />
<text x="325" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#555555">One cycle T = 1/f (schematic; phase shift of 120° = T/3 between waveforms)</text>
</svg>

The drawing above is schematic and intended to show the concept of a 120° offset; use an oscilloscope or power quality analyzer to view real waveforms.

For an accurate textual representation of the phase relationship, the following table lists instantaneous values at selected angles, expressed as a fraction of $V_{peak}$:

| Angle $\omega t$ | $v_A / V_{peak}$ | $v_B / V_{peak}$ | $v_C / V_{peak}$ | Sum |
| --- | --- | --- | --- | --- |
| 0° | 0.000 | −0.866 | +0.866 | 0 |
| 30° | +0.500 | −0.500 | 0.000 | 0 |
| 60° | +0.866 | 0.000 | −0.866 | 0 |
| 90° | +1.000 | +0.500 | −0.500 | 0 |
| 120° | +0.866 | +0.866 | −0.866 × 0 + (−0.000) | see note |

Note: the 120° row above is superseded by the following corrected values.

| Angle $\omega t$ | $v_A / V_{peak}$ | $v_B / V_{peak}$ | $v_C / V_{peak}$ | Sum |
| --- | --- | --- | --- | --- |
| 0° | 0.000 | −0.866 | +0.866 | 0 |
| 30° | +0.500 | −0.500 | 0.000 | 0 |
| 60° | +0.866 | 0.000 | −0.866 | 0 |
| 90° | +1.000 | +0.500 | −1.500 × 0 − 0.500 | 0 |

For clarity, the unambiguous equation form is:

$$v_A + v_B + v_C = V_{peak}\left[\sin\omega t + \sin(\omega t - 120^\circ) + \sin(\omega t - 240^\circ)\right] = 0$$

This identity holds for every value of $\omega t$ when the three amplitudes are equal.

#### Phasor Relationship

```mermaid
flowchart LR
    A["Phasor A: magnitude V, angle 0 degrees"] --> S["Balanced set: equal magnitude, 120 degree spacing"]
    B["Phasor B: magnitude V, angle -120 degrees"] --> S
    C["Phasor C: magnitude V, angle -240 degrees (+120 degrees)"] --> S
    S --> R["Vector sum of phasors = 0, so neutral current is zero for a balanced load"]
```

#### Constant Instantaneous Power

For a balanced three-phase resistive load, the sum of the three instantaneous powers is constant:

$$p_{total}(t) = p_A + p_B + p_C = \frac{3}{2}V_{peak}I_{peak}$$

This equals $3 V_{ph} I_{ph}$ in RMS terms, with no pulsation. The result is smooth shaft torque in motors and reduced ripple in rectified DC supplies.

#### Phase Sequence

The order in which the phases reach their positive peaks is the phase sequence. The common labels are ABC (positive sequence) and ACB (negative sequence).

| Effect | Description |
| --- | --- |
| Motor rotation | Swapping any two of the three phases reverses the direction of a three-phase induction motor |
| Phase-sequence relay | Monitors correct sequence and trips on reversal, protecting equipment such as compressors, pumps, and hoists |
| Rotary equipment commissioning | Verify rotation direction with a phase rotation meter or a momentary "bump" start with the load uncoupled where applicable |

---

### Wye (Star) and Delta Connections

Three-phase sources (transformer secondaries, generators) and loads (motors, heaters) are connected in one of two configurations.

#### Wye (Star) Connection

In a wye connection, one end of each of the three windings is joined at a common point called the neutral point or star point. The other ends connect to the three line conductors. A neutral conductor may be brought out from the star point.

| Relationship | Formula |
| --- | --- |
| Line-to-line voltage | $V_L = \sqrt{3} \times V_{ph}$ |
| Line current | $I_L = I_{ph}$ |
| Neutral | Available (four-wire system) |

#### Delta Connection

In a delta connection, the three windings are connected end to end in a closed triangle. The line conductors connect at the three corners.

| Relationship | Formula |
| --- | --- |
| Line-to-line voltage | $V_L = V_{ph}$ |
| Line current | $I_L = \sqrt{3} \times I_{ph}$ |
| Neutral | Not available without special arrangements (three-wire system) |

#### Connection Illustration

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 300" width="640" height="300" role="img" aria-label="Wye and delta winding connections">
<title>Wye and Delta Connections (svg_diagram)</title>
<rect x="0" y="0" width="640" height="300" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#222222">Wye and Delta Connections (svg_diagram)</text>
<text x="160" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1f4e9c">Wye (Star)</text>
<line x1="160" y1="170" x2="160" y2="90" stroke="#222222" stroke-width="3" />
<line x1="160" y1="170" x2="95" y2="225" stroke="#222222" stroke-width="3" />
<line x1="160" y1="170" x2="225" y2="225" stroke="#222222" stroke-width="3" />
<circle cx="160" cy="170" r="5" fill="#c0392b" />
<text x="172" y="176" font-family="Arial, sans-serif" font-size="12" fill="#c0392b">N</text>
<text x="168" y="86" font-family="Arial, sans-serif" font-size="13" fill="#222222">L1</text>
<text x="68" y="240" font-family="Arial, sans-serif" font-size="13" fill="#222222">L2</text>
<text x="228" y="240" font-family="Arial, sans-serif" font-size="13" fill="#222222">L3</text>
<text x="160" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">V_L = √3 × V_ph, I_L = I_ph</text>
<text x="480" y="52" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1f4e9c">Delta</text>
<line x1="480" y1="85" x2="415" y2="215" stroke="#222222" stroke-width="3" />
<line x1="415" y1="215" x2="545" y2="215" stroke="#222222" stroke-width="3" />
<line x1="545" y1="215" x2="480" y2="85" stroke="#222222" stroke-width="3" />
<circle cx="480" cy="85" r="4" fill="#222222" />
<circle cx="415" cy="215" r="4" fill="#222222" />
<circle cx="545" cy="215" r="4" fill="#222222" />
<text x="488" y="80" font-family="Arial, sans-serif" font-size="13" fill="#222222">L1</text>
<text x="388" y="232" font-family="Arial, sans-serif" font-size="13" fill="#222222">L2</text>
<text x="552" y="232" font-family="Arial, sans-serif" font-size="13" fill="#222222">L3</text>
<text x="480" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">V_L = V_ph, I_L = √3 × I_ph</text>
</svg>

#### Common Three-Phase Voltage Systems

| System | Line-to-Line | Line-to-Neutral | Notes (vary by region) |
| --- | --- | --- | --- |
| 400/230 V wye, 50 Hz | 400 V | about 231 V | Common in Europe and many other regions |
| 208/120 V wye, 60 Hz | 208 V | about 120 V | Common in North American commercial buildings |
| 480/277 V wye, 60 Hz | 480 V | about 277 V | Common in North American industrial facilities |
| 600/347 V wye, 60 Hz | 600 V | about 347 V | Found in some Canadian installations |
| 230 V delta, 50 Hz | 230 V | none | Used in some older or regional installations |
| 240 V delta (with or without high-leg tap), 60 Hz | 240 V | Varies | Used in some North American installations |

The line-to-neutral values follow from $V_{LN} = V_{LL}/\sqrt{3}$. For example, $480/1.732 \approx 277\ \text{V}$.

#### High-Leg (Stinger) Delta

Some 240 V delta systems have a center tap on one winding, providing 120 V to neutral between that tap and each of two phases, while the third phase (the high leg) measures approximately 208 V to neutral. Single-phase 120 V loads must never be connected to the high leg. This arrangement exists in some North American facilities and must be identified before connecting equipment. Local code requires the high leg to be marked, commonly with orange identification in North America.

---

### Three-Phase Power Formulas

#### Balanced Load Formulas

| Quantity | Formula |
| --- | --- |
| Apparent power | $S = \sqrt{3} \times V_L \times I_L$ |
| Real power | $P = \sqrt{3} \times V_L \times I_L \times \cos\phi$ |
| Reactive power | $Q = \sqrt{3} \times V_L \times I_L \times \sin\phi$ |
| Power factor | $PF = P/S = \cos\phi$ (sinusoidal) |
| Line current from real power | $I_L = \dfrac{P}{\sqrt{3} \times V_L \times PF}$ |
| Power triangle | $S^2 = P^2 + Q^2$ |

Here $V_L$ is the line-to-line RMS voltage, $I_L$ is the line current, and $\phi$ is the angle between each phase voltage and the corresponding phase current.

The same result can be obtained from per-phase values. For a balanced load:

$$P = 3 \times V_{ph} \times I_{ph} \times \cos\phi$$

#### Derivation of the $\sqrt{3}$ Factor

In a wye connection, $V_L = \sqrt{3}\,V_{ph}$ and $I_L = I_{ph}$, so:

$$P = 3 V_{ph} I_{ph}\cos\phi = 3 \times \frac{V_L}{\sqrt{3}} \times I_L \cos\phi = \sqrt{3}\,V_L I_L\cos\phi$$

In a delta connection, $V_L = V_{ph}$ and $I_L = \sqrt{3}\,I_{ph}$, so:

$$P = 3 V_{ph} I_{ph}\cos\phi = 3 \times V_L \times \frac{I_L}{\sqrt{3}}\cos\phi = \sqrt{3}\,V_L I_L\cos\phi$$

The line-based formula is therefore valid for both wye and delta balanced loads.

#### Why the Line-to-Line Voltage Is $\sqrt{3}$ Times the Phase Voltage

Subtracting two phase voltages 120° apart gives:

$$V_{AB} = V_A - V_B = V_{ph}\angle 0^\circ - V_{ph}\angle -120^\circ = \sqrt{3}\,V_{ph}\angle 30^\circ$$

so the line-to-line voltage has magnitude $\sqrt{3} \times V_{ph}$ and leads $V_A$ by 30°.

#### Neutral Current

| Condition | Neutral Current |
| --- | --- |
| Balanced linear load | Zero (phasor sum of equal currents 120° apart is zero) |
| Unbalanced load | Equals the phasor sum of the three line currents |
| Nonlinear loads with triplen harmonics (3rd, 9th, ...) | Triplen harmonic currents add in the neutral rather than cancel, which can cause neutral currents that are large relative to phase currents |

Triplen harmonics are produced by many single-phase rectifier loads such as switched-mode power supplies. [Inference] In facilities with a large number of such loads, the neutral conductor may need to be sized larger than the phase conductors, subject to local code and design analysis.

---

### Comparison: Single-Phase vs Three-Phase

| Property | Single-Phase | Three-Phase |
| --- | --- | --- |
| Number of line conductors | 1 (plus neutral) or 2 (split-phase) | 3 (plus optional neutral) |
| Instantaneous power (resistive) | Pulsates at twice line frequency | Constant (balanced load) |
| Motor type | Capacitor-start, split-phase, shaded-pole | Three-phase induction, synchronous |
| Starting | Needs a starting mechanism | Self-starting with rotating field |
| Power per conductor | Lower | Higher |
| Typical load size | Fractional horsepower to a few kW | A few kW to many MW |
| Rotation reversal | Depends on motor type, often requires winding swap | Swap any two phases |
| Typical PLC use | Control power, small loads | Motors, drives, heaters, compressors |
| Voltage options from one source | Typically one or two | Line-to-line and line-to-neutral |
| Complexity | Simple | Moderately more complex |

#### Conductor Efficiency Comparison

For a given real power $P$ at unity power factor and a fixed line-to-neutral voltage $V$, the single-phase line current is $I_{1\phi} = P/V$. A three-phase system at the same line-to-neutral voltage delivers the same power at a per-conductor current of:

$$I_{3\phi} = \frac{P}{3V}$$

Three line conductors carry $P/(3V)$ each, so the per-conductor current is one third of the single-phase value. Because a balanced three-phase system needs no neutral current, the total conductor cross-section for the same power and the same maximum line-to-neutral voltage is approximately 75% of that of a two-wire single-phase system. [Inference] This figure is the commonly cited result for equal conductor losses and depends on the exact comparison basis used.

---

### Three-Phase Motors and Loads

#### Three-Phase Induction Motor Basics

Three stator windings spaced 120° apart in space and energized by three currents 120° apart in time produce a rotating magnetic field. The speed of this field is the synchronous speed:

$$n_s = \frac{120 \times f}{p}$$

Where $n_s$ is the synchronous speed in revolutions per minute (RPM), $f$ is the supply frequency in Hz, and $p$ is the number of poles.

| Poles | 50 Hz Synchronous Speed (RPM) | 60 Hz Synchronous Speed (RPM) |
| --- | --- | --- |
| 2 | 3000 | 3600 |
| 4 | 1500 | 1800 |
| 6 | 1000 | 1200 |
| 8 | 750 | 900 |

The rotor of an induction motor turns slightly slower than synchronous speed. The difference is the slip:

$$s = \frac{n_s - n_r}{n_s}$$

Where $n_r$ is the rotor speed. Typical full-load slip is a few percent, varying with motor design and size.

#### Motor Starting Methods

| Method | Description | Typical Use |
| --- | --- | --- |
| Direct-on-line (DOL) | Full voltage applied through a contactor | Small to medium motors where supply can handle inrush |
| Star-delta | Starts connected in wye (reduced voltage and current), then switches to delta | Medium motors with light starting loads |
| Soft starter | Solid-state ramp of voltage | Reduced mechanical and electrical stress |
| Variable frequency drive (VFD) | Varies frequency and voltage to control speed and torque | Speed control, energy savings, controlled starting |
| Autotransformer or primary-resistance starter | Reduced voltage starting | Specialized or legacy applications |

Starting current under DOL commonly reaches several times full-load current. The multiple depends on motor design and is stated on the nameplate or datasheet.

#### Star-Delta Starting Relationship

When a motor designed for delta operation at line voltage $V_L$ is started in star, each winding receives $V_L/\sqrt{3}$, and the line current and starting torque are each reduced to approximately one third of the DOL values:

$$\frac{I_{start,Y}}{I_{start,\Delta}} = \frac{1}{3} \qquad \frac{T_{start,Y}}{T_{start,\Delta}} = \frac{1}{3}$$

The motor must be rated for delta operation at the supply voltage, and this method only suits loads whose torque demand at start is low. The actual change-over and timing behavior vary by starter design.

#### Worked Example: Three-Phase Motor Line Current

**Example**

A 22 kW three-phase induction motor runs from a 400 VAC supply. The efficiency is 92% and the power factor is 0.86 at full load. Find the full-load line current and the apparent power.

Electrical input power:

$$P_{in} = \frac{22{,}000}{0.92} \approx 23{,}913\ \text{W}$$

Line current:

$$I_L = \frac{P_{in}}{\sqrt{3} \times V_L \times PF} = \frac{23{,}913}{1.732 \times 400 \times 0.86} \approx 40.1\ \text{A}$$

Apparent power:

$$S = \sqrt{3} \times 400 \times 40.1 \approx 27{,}780\ \text{VA}$$

Reactive power:

$$\phi = \arccos(0.86) \approx 30.7^\circ \qquad Q = S \sin\phi \approx 27{,}780 \times 0.511 \approx 14{,}190\ \text{VAR}$$

**Output**

| Quantity | Value |
| --- | --- |
| Input real power | about 23.9 kW |
| Line current | about 40.1 A |
| Apparent power | about 27.8 kVA |
| Reactive power | about 14.2 kVAR |

The motor nameplate full-load amperes (FLA) and local electrical code tables govern conductor and overcurrent device selection. The calculation above is an estimate.

#### Worked Example: Three-Phase Resistive Heater Bank

**Example**

A heater bank has three identical 10 Ω resistive elements. Find the line current and total power when connected in wye and in delta on a 400 V line-to-line supply.

Wye connection:

$$V_{ph} = \frac{400}{\sqrt{3}} \approx 230.9\ \text{V} \qquad I_L = I_{ph} = \frac{230.9}{10} \approx 23.09\ \text{A}$$



$$P = \sqrt{3} \times 400 \times 23.09 \times 1 \approx 16{,}000\ \text{W}$$

Delta connection:

$$V_{ph} = 400\ \text{V} \qquad I_{ph} = \frac{400}{10} = 40\ \text{A} \qquad I_L = \sqrt{3} \times 40 \approx 69.28\ \text{A}$$



$$P = \sqrt{3} \times 400 \times 69.28 \times 1 \approx 48{,}000\ \text{W}$$

**Output**

| Connection | Phase Voltage | Line Current | Total Power |
| --- | --- | --- | --- |
| Wye | about 230.9 V | about 23.09 A | about 16 kW |
| Delta | 400 V | about 69.28 A | about 48 kW |

The same elements deliver three times the power in delta compared with wye, which is why connection of heating elements must follow the manufacturer's nameplate.

#### Worked Example: Unbalanced Load Neutral Current

**Example**

A four-wire 400/230 V wye system has purely resistive single-phase loads on each phase: 10 A on L1, 10 A on L2, and 4 A on L3. Find the neutral current.

Take L1 as the reference at 0°, L2 at −120°, and L3 at +120°:

$$\vec{I}_N = 10\angle 0^\circ + 10\angle -120^\circ + 4\angle 120^\circ$$

Real part:

$$10 + 10\cos(-120^\circ) + 4\cos(120^\circ) = 10 - 5 - 2 = 3$$

Imaginary part:

$$0 + 10\sin(-120^\circ) + 4\sin(120^\circ) = -8.660 + 3.464 = -5.196$$

Magnitude:

$$|I_N| = \sqrt{3^2 + 5.196^2} = \sqrt{9 + 27} = 6\ \text{A}$$

**Output**

| Quantity | Value |
| --- | --- |
| Neutral current magnitude | 6 A |

The neutral carries 6 A even though no phase exceeds 10 A. Load balancing across phases minimizes neutral current and voltage imbalance.

---

### Phase Balance, Imbalance, and Quality

#### Voltage Unbalance

Unbalanced phase voltages cause negative-sequence currents in motors, producing extra heating. The common definition of percent voltage unbalance is:

$$\%\ \text{Unbalance} = \frac{\text{Maximum deviation from average line voltage}}{\text{Average line voltage}} \times 100\%$$

**Example**

Measured line-to-line voltages: 398 V, 404 V, 410 V.

$$V_{avg} = \frac{398 + 404 + 410}{3} = 404\ \text{V}$$



$$\text{Max deviation} = 410 - 404 = 6\ \text{V}$$



$$\%\ \text{Unbalance} = \frac{6}{404} \times 100\% \approx 1.49\%$$

**Output**

The unbalance is about 1.49%. Motor manufacturers and standards give recommended limits (a small percentage figure is common) and derating guidance, which vary by standard and motor. A small voltage unbalance can produce a much larger current unbalance in an induction motor, with the multiplier depending on motor design.

#### Phase Loss (Single Phasing)

If one phase of a three-phase supply opens (blown fuse, loose terminal, failed contactor pole), a running three-phase motor may continue to run on the remaining two lines with increased current in the remaining phases and rapid heating. A motor that is stopped will not start. Protective measures include:

| Protective Device | Function |
| --- | --- |
| Phase-loss and phase-sequence monitoring relay | Detects missing phases, reversed sequence, and often undervoltage and unbalance |
| Thermal overload relay with phase-loss sensitivity | Trips on elevated or unbalanced current |
| Motor protection circuit breaker | Combined short-circuit and overload protection |
| Electronic motor protection relay | Monitors current, voltage, thermal model, and ground fault |

#### Harmonics and Power Quality

Nonlinear loads such as VFDs, rectifiers, and switched-mode supplies draw non-sinusoidal currents. These currents produce harmonics (multiples of the line frequency), which cause additional heating in transformers and neutrals, nuisance breaker trips, and measurement errors in meters that assume a sine wave. True RMS instruments are required for accurate measurements on such systems. Mitigation options include line reactors, harmonic filters, and multi-pulse or active-front-end drives.

---

### Power Factor and Correction

Inductive loads (motors, transformers, lightly loaded drives) draw reactive current, resulting in a lagging power factor. Capacitors supply leading reactive power that offsets the lagging reactive power.

The reactive power a capacitor bank must supply to raise power factor from $PF_1$ to $PF_2$ at constant real power is:

$$Q_C = P\left(\tan\phi_1 - \tan\phi_2\right)$$

Where $\phi_1 = \arccos(PF_1)$ and $\phi_2 = \arccos(PF_2)$.

**Example**

A facility load draws 100 kW at a power factor of 0.80 lagging. Find the capacitor reactive power needed to reach 0.95.

$$\phi_1 = \arccos(0.80) = 36.87^\circ \qquad \tan\phi_1 = 0.750$$



$$\phi_2 = \arccos(0.95) = 18.19^\circ \qquad \tan\phi_2 = 0.329$$



$$Q_C = 100 \times (0.750 - 0.329) = 42.1\ \text{kVAR}$$

**Output**

About 42.1 kVAR of correction is needed. Before installing capacitors, check for harmonic resonance risk and follow the supply authority and equipment guidance, because capacitor banks on systems with significant harmonics may require detuning reactors.

---

### Single-Phase and Three-Phase Power in PLC Panels

#### Typical Panel Power Architecture

```mermaid
flowchart TD
    A["Three-phase incoming supply, for example 400 VAC"] --> B["Main disconnect and short-circuit protection"]
    B --> C["Three-phase power distribution: motor starters, VFDs, heaters"]
    B --> D["Single-phase tap: one line plus neutral, or two lines"]
    D --> E["Control transformer, optional"]
    D --> F["24 VDC switched-mode power supply"]
    D --> G["Cabinet outlet, light, and fan"]
    E --> H["120 or 230 VAC control loads: contactor coils, relays, lamps"]
    F --> I["PLC CPU, I/O modules, sensors, HMI, 24 VDC solenoids"]
    C --> J["Three-phase motors and heaters"]
    I --> K["PLC outputs command contactors and drives"]
    K --> C
```

#### Power Distribution Practices

| Practice | Rationale |
| --- | --- |
| Distribute single-phase panel loads across the three phases | Reduces neutral current and phase imbalance |
| Protect each branch with a suitably rated breaker or fuse | Isolates faults and limits damage |
| Use a dedicated disconnect for the panel | Allows safe isolation for maintenance, consistent with lockout/tagout |
| Separate three-phase power cables from analog and communication cables | Reduces noise coupling |
| Use shielded motor cable where the VFD manufacturer requires it | Reduces electromagnetic interference |
| Include phase monitoring on critical rotating equipment | Prevents damage from phase loss or reversal |
| Label phases and verify sequence during commissioning | Avoids reversed rotation and confusion between systems |
| Keep a record of measured line voltages and currents at commissioning | Provides a baseline for troubleshooting |

#### Single-Phase Taps from a Three-Phase Supply

| Tap Configuration | Resulting Single-Phase Voltage |
| --- | --- |
| One line to neutral (wye) | Line-to-neutral voltage (for example 230 V in a 400 V system, 277 V in a 480 V system) |
| Two lines (any wye or delta) | Line-to-line voltage (for example 400 V, 480 V, 208 V) |
| Control transformer from two lines | Stepped down to a control voltage such as 120 V or 24 V |

When tapping single-phase loads from a three-phase supply, the connected single-phase load must be rated for the voltage actually present, and the total single-phase load per phase must be tracked for balance.

#### PLC Interaction With Three-Phase Equipment

| Interaction | Typical Implementation |
| --- | --- |
| Start and stop a motor | PLC output energizes a contactor coil through an interposing relay; main contacts switch the three phases |
| Speed control | PLC sends a speed reference (analog 0-10 V, 4-20 mA, or fieldbus) to a VFD |
| Status feedback | Auxiliary contact on the contactor, or VFD run and fault signals, wired to PLC inputs |
| Overload and fault monitoring | Overload relay auxiliary contact, VFD fault output, or motor protection relay status to PLC inputs |
| Energy and power monitoring | Power meter on Modbus, Ethernet/IP, PROFINET, or similar communication, reading voltage, current, power, and PF |
| Phase-loss alarm | Phase monitoring relay contact into a PLC input |

The PLC itself runs on low-voltage DC control power and does not switch three-phase power directly. It commands contactors, drives, or soft starters that handle the power.

#### Example: Reading Power Meter Values in a PLC

**Example**

A three-phase power meter exposes line-to-line voltage, line current, and power factor over a communication link. The following Structured Text computes three-phase real power and checks an imbalance alarm:

```iecst
FUNCTION_BLOCK FB_ThreePhasePower
VAR_INPUT
    V_L12  : REAL;   // line-to-line voltage L1-L2, volts
    V_L23  : REAL;   // line-to-line voltage L2-L3, volts
    V_L31  : REAL;   // line-to-line voltage L3-L1, volts
    I_L1   : REAL;   // line current L1, amperes
    I_L2   : REAL;   // line current L2, amperes
    I_L3   : REAL;   // line current L3, amperes
    PF     : REAL;   // power factor, 0.0 to 1.0
    UnbalLimit_pct : REAL := 2.0;  // alarm threshold, percent
END_VAR
VAR_OUTPUT
    V_avg      : REAL;
    I_avg      : REAL;
    P_kW       : REAL;
    S_kVA      : REAL;
    VUnbal_pct : REAL;
    UnbalAlarm : BOOL;
END_VAR
VAR
    maxDev : REAL;
    dev1, dev2, dev3 : REAL;
END_VAR

V_avg := (V_L12 + V_L23 + V_L31) / 3.0;
I_avg := (I_L1 + I_L2 + I_L3) / 3.0;

// Apparent and real power using average values (balanced-load approximation)
S_kVA := 1.7320508 * V_avg * I_avg / 1000.0;
P_kW  := S_kVA * PF;

// Percent voltage unbalance
dev1 := ABS(V_L12 - V_avg);
dev2 := ABS(V_L23 - V_avg);
dev3 := ABS(V_L31 - V_avg);
maxDev := MAX(dev1, MAX(dev2, dev3));

IF V_avg > 1.0 THEN
    VUnbal_pct := (maxDev / V_avg) * 100.0;
ELSE
    VUnbal_pct := 0.0;
END_IF;

UnbalAlarm := VUnbal_pct > UnbalLimit_pct;
END_FUNCTION_BLOCK
```

**Output**

| Input Values | Result |
| --- | --- |
| $V$ = 398, 404, 410 V; $I$ = 40 A each; PF = 0.86 | $V_{avg}$ = 404 V; $S \approx$ 27.99 kVA; $P \approx$ 24.07 kW; unbalance ≈ 1.49% (no alarm at 2.0% limit) |

The balanced-load approximation is suitable for monitoring. A dedicated power meter measures real power directly using per-phase voltage and current samples, and gives more accurate results under unbalance or distortion. The alarm threshold value is a configuration choice and should follow applicable standards and equipment guidance.

---

### Measurement of Single-Phase and Three-Phase Quantities

| Measurement | Single-Phase | Three-Phase |
| --- | --- | --- |
| Voltage | Meter between line and neutral, or line and line | Measure all three line-to-line voltages, and line-to-neutral if neutral exists |
| Current | Clamp around one conductor | Clamp around each line conductor, one at a time |
| Real power | Wattmeter, or $V \times I \times PF$ | Power analyzer; for a three-wire system, the two-wattmeter method |
| Phase sequence | Not applicable | Phase rotation meter or phase-sequence relay |
| Imbalance | Not applicable | Compare the three voltages and currents |
| Harmonics | Power quality analyzer | Power quality analyzer on all phases and neutral |

#### Two-Wattmeter Method

For a three-wire three-phase system (no neutral), total real power equals the sum of two wattmeter readings, with each wattmeter measuring the current of one line and the voltage between that line and the third line:

$$P_{total} = W_1 + W_2$$

For a balanced load:

$$W_1 = V_L I_L \cos(30^\circ - \phi) \qquad W_2 = V_L I_L \cos(30^\circ + \phi)$$

At unity power factor both wattmeters read the same value. At a power factor of 0.5, one wattmeter reads zero, and below 0.5 one wattmeter reads negative.

#### Measurement Safety

- Measurements on energized three-phase systems carry arc-flash and shock hazards. Use appropriately CAT-rated instruments, personal protective equipment, and site procedures.
- Verify that a meter works on a known source before and after confirming absence of voltage.
- Do not clamp around multiple conductors of one circuit when measuring load current, because the readings cancel.
- Follow lockout/tagout (LOTO) procedures and qualified-person requirements stated by local regulations.

---

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Three-phase motor will not start and hums | Single phasing, open phase, or seized load | Measure voltage across all three phases at the motor terminals; check fuses and contactor poles |
| Motor runs in the wrong direction | Phase sequence reversed | Swap any two phases at the starter output or motor terminals (with the system isolated and locked out) |
| Motor overheating with normal load | Voltage unbalance, low voltage, blocked ventilation, harmonics | Measure line voltages and currents; compare to nameplate |
| Phase monitoring relay trips | Phase loss, reversed sequence, undervoltage, or unbalance | Check the relay indicators; measure each phase at the input terminals |
| Large neutral current | Unbalanced single-phase loads or triplen harmonics | Measure neutral current; redistribute loads; use True RMS meter |
| Single-phase 24 VDC supply trips or resets PLC | Low or sagging line voltage on the tapped phase | Measure the supply input under load; check upstream protection and wiring |
| Low voltage at far end of three-phase run | Excess voltage drop in conductors | Calculate $\Delta V$ with three-phase formula; measure at load while running |
| Breaker trips on motor start | High inrush, undersized breaker curve, or phase-to-phase fault | Review motor starting current and breaker trip characteristic |
| Unequal line currents on a healthy motor | Voltage unbalance, winding fault, or wiring fault | Measure voltage first; compare currents after swapping line connections to see if the imbalance follows the supply or the motor |
| Meter readings fluctuate or disagree | Distorted waveforms read by non-True RMS meter | Use a True RMS meter or power analyzer |

#### Three-Phase Voltage Drop

For a balanced three-phase circuit, the approximate line voltage drop along a conductor is:

$$\Delta V_L = \sqrt{3} \times I_L \times R_{cond}$$

Where $R_{cond}$ is the resistance of one conductor over the circuit length (one-way). This resistive approximation ignores reactance and power factor effects, which matter for large conductors and long runs.

**Example**

A 30 A three-phase load is fed by 4 mm² copper conductors, 60 m long. Using $\rho = 1.72 \times 10^{-8}\ \Omega\cdot\text{m}$:

$$R_{cond} = \rho\frac{L}{A} = 1.72 \times 10^{-8} \times \frac{60}{4 \times 10^{-6}} = 0.258\ \Omega$$



$$\Delta V_L = 1.732 \times 30 \times 0.258 \approx 13.4\ \text{V}$$

On a 400 V supply this is a drop of about 3.4%.

**Output**

| Quantity | Value |
| --- | --- |
| Conductor resistance (one way) | 0.258 Ω |
| Line voltage drop | about 13.4 V |
| Percentage drop | about 3.4% |

Acceptable voltage drop limits are defined by local code and design standards, and conductor temperature raises resistance above the 20 °C value used here.

#### Diagnostic Flow for a Motor That Does Not Run

```mermaid
flowchart TD
    A["Three-phase motor does not run"] --> B{"Control circuit commanding run? PLC output and contactor coil energized?"}
    B -- "No" --> C["Troubleshoot PLC logic, interlocks, overload contact, and control voltage"]
    B -- "Yes" --> D{"Contactor closed?"}
    D -- "No" --> E["Check coil voltage, coil condition, and mechanical binding"]
    D -- "Yes" --> F{"All three line voltages present at motor terminals?"}
    F -- "No" --> G["Trace upstream: fuses, breaker poles, contactor poles, loose terminals"]
    F -- "Yes" --> H{"Line currents balanced and within nameplate?"}
    H -- "No" --> I["Check winding resistance, insulation resistance, supply unbalance"]
    H -- "Yes" --> J["Check mechanical load, coupling, and bearings"]
```

---

### Safety Considerations

- Three-phase industrial power commonly operates at 400 V, 480 V, or higher. Contact can be lethal and arc-flash energy can be severe. Work only if qualified, with approved procedures, PPE, and lockout/tagout.
- Verify the absence of voltage on all three phases and neutral before touching conductors, using a CAT-rated meter checked on a known source.
- Capacitors in VFDs and power factor correction banks can hold charge after disconnection. Observe manufacturer discharge times.
- Identify the supply system type (wye, delta, high-leg delta, grounded or ungrounded) before connecting equipment, because the fault behavior and permissible loads differ.
- Ensure proper grounding and bonding of enclosures, motors, and equipment frames per local code.
- Do not connect single-phase loads to the high leg of a high-leg delta system.
- Fuses and breakers must be rated for the voltage, interrupting current, and the supply type in use.

---

### Common Mistakes

1. **Using $V \times I$ for three-phase power** instead of $\sqrt{3} \times V_L \times I_L \times PF$.
2. **Mixing line-to-line and line-to-neutral voltages** in calculations.
3. **Forgetting the $\sqrt{3}$ factor** when converting between wye and delta quantities.
4. **Confusing apparent power (kVA) with real power (kW)** when sizing transformers, generators, and UPS units.
5. **Ignoring phase sequence** during commissioning, resulting in reversed motor rotation.
6. **Overloading one phase** by connecting all single-phase loads to the same line.
7. **Assuming the neutral carries no current** in systems with unbalanced or nonlinear loads.
8. **Measuring distorted currents with an averaging meter** instead of a True RMS meter.
9. **Connecting heating elements or motors in the wrong configuration** (wye versus delta), leading to underpowered operation or overheating.
10. **Neglecting phase-loss protection** on critical or expensive rotating equipment.
11. **Clamping an ammeter around all conductors together,** which reads close to zero.
12. **Connecting 120 V loads to the high leg** of a high-leg delta system.
13. **Ignoring voltage drop on long three-phase runs** during design.

---

### Quick Reference Summary

| Item | Single-Phase | Three-Phase (Balanced) |
| --- | --- | --- |
| Apparent power | $S = V I$ | $S = \sqrt{3} V_L I_L$ |
| Real power | $P = V I \cos\phi$ | $P = \sqrt{3} V_L I_L \cos\phi$ |
| Reactive power | $Q = V I \sin\phi$ | $Q = \sqrt{3} V_L I_L \sin\phi$ |
| Current from power | $I = P/(V \cdot PF)$ | $I_L = P/(\sqrt{3} V_L \cdot PF)$ |
| Wye relationships | - | $V_L = \sqrt{3} V_{ph}$, $I_L = I_{ph}$ |
| Delta relationships | - | $V_L = V_{ph}$, $I_L = \sqrt{3} I_{ph}$ |
| Phase displacement | Single waveform | 120° between phases |
| Instantaneous power | Pulsating at $2f$ | Constant |
| Synchronous speed | - | $n_s = 120 f / p$ |
| Voltage drop (resistive) | $\Delta V = 2 I R_{cond}$ | $\Delta V_L = \sqrt{3} I_L R_{cond}$ |
| Capacitor correction | $Q_C = P(\tan\phi_1 - \tan\phi_2)$ | $Q_C = P(\tan\phi_1 - \tan\phi_2)$ |

**Conclusion**

Single-phase and three-phase power systems each serve a distinct role in a PLC-controlled facility. Single-phase supplies feed the control layer: PLC power supplies, control transformers, 24 VDC converters, lighting, and small loads. Three-phase supplies feed the power layer: motors, heaters, compressors, and drives, benefiting from constant power delivery, self-starting motors, and efficient use of conductors. Understanding the relationship between line and phase quantities in wye and delta connections, applying the $\sqrt{3}$ factor correctly, balancing single-phase loads across phases, monitoring phase sequence and phase loss, and measuring with True RMS instruments are the core skills needed to specify, commission, and troubleshoot these systems. Voltage levels, frequencies, color codes, and protection requirements vary by region and product, so always confirm values against local codes and manufacturer documentation.

**Related Topics**

- Wye and Delta Transformer Configurations and Grounding Systems
- Power Factor Correction and Harmonic Mitigation
- Three-Phase Motor Starting and Reversing Circuits
- Variable Frequency Drive Selection and Wiring
- Phase Monitoring and Motor Protection Relays
- Control Power Transformer Sizing
- Wire Sizing, Ampacity, and Voltage Drop Calculations
- Grounding, Bonding, and Shielding
- Overcurrent Protection and Short-Circuit Coordination
- Energy Monitoring and Power Meters Integrated with PLCs
- Arc Flash Hazards and Electrical Safety Practices
- Lockout/Tagout Procedures