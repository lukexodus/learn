## Electromagnetic Compatibility


### Definition and Scope

**Electromagnetic compatibility (EMC)** is the ability of equipment or a system to function correctly in its electromagnetic environment without introducing intolerable electromagnetic disturbances to anything in that environment. EMC has three facets:

| Facet | Question it answers | Typical measure |
| --- | --- | --- |
| **Emissions** | How much unintended electromagnetic energy does the product radiate or conduct out? | Conducted (dBµV) and radiated (dBµV/m) limits |
| **Immunity (susceptibility)** | Does the product keep working when exposed to disturbances? | Test levels with pass/fail performance criteria |
| **Self-compatibility (intra-system EMC)** | Do the subsystems inside the product coexist? | Functional margin under worst-case operating load |

Robotics and automation are demanding EMC environments. A single cabinet can hold kilowatt-level PWM servo inverters (edge rates of several V/ns), sensitive analog front ends (strain gauges, thermocouples, resolvers), fast digital buses (EtherCAT, CAN FD, USB3, GigE Vision), wireless links and safety circuits. Mobile robots add batteries, chargers, LiDAR, radios and GNSS receivers.

**Key Points**

- Every EMC problem decomposes into a **source**, a **coupling path** and a **victim**. Remove any one and the problem disappears.
- Mitigation is cheapest at the **source** (slower edges, smaller loops), moderate at the **path** (filters, shields, spacing), and most expensive at the **victim** (hardening late in the project).
- EMC is a **system property**. Compliance of individual parts does not guarantee compliance of the assembled machine.
- Designing for EMC from the first schematic costs far less than fixing failures after a formal test.

---

### Fundamental Concepts

#### Refresher: Grounding, Shielding and Isolation

EMC design relies on three tools. **Grounding** defines reference potentials and controlled return paths for current. **Shielding** is a conductive or magnetic barrier that limits field coupling between regions. **Isolation** is a galvanic barrier (optocoupler, digital isolator, transformer) that breaks conductive paths while still transferring a signal or energy. All three are applied here as countermeasures against specific coupling mechanisms.

#### Coupling Mechanisms

| Mechanism | Governing relation | Typical robotics example | Primary countermeasure |
| --- | --- | --- | --- |
| **Conductive (common impedance)** | $V_n = I\,Z_{shared}$ | Drive return current shares a ground wire with an analog reference | Separate returns, ground planes, star points |
| **Capacitive (electric field)** | $I_n = C_c\,\dfrac{dV}{dt}$ | Motor phase wire coupling to an adjacent encoder cable | Shielding, separation, lower victim impedance |
| **Inductive (magnetic field)** | $V_n = M\,\dfrac{dI}{dt}$ | Motor cable current induces voltage in a parallel sense loop | Twisted pairs, small loop area, separation |
| **Radiated (far field)** | Field falls as $1/r$ | Cable acting as an antenna at tens to hundreds of MHz | Filtering, shield terminations, enclosures |

The **near-field/far-field boundary** is approximately $r = \dfrac{\lambda}{2\pi}$. At 100 MHz ($\lambda \approx 3\ \text{m}$), this is about 0.48 m. Inside this distance, electric-field (high-impedance) and magnetic-field (low-impedance) sources behave differently, and shielding strategy depends on which dominates.

#### Differential-Mode and Common-Mode Currents

- **Differential-mode (DM)** current flows out on one conductor and returns on another. It is the intended signal or power current.
- **Common-mode (CM)** current flows in the same direction on all conductors of a cable and returns through parasitic capacitance, the frame or the ground. It is unintended.

CM currents are usually much smaller than DM currents but radiate far more efficiently, because the cable acts as a monopole or dipole antenna with no cancelling return. **Most radiated emission failures in robotic systems are caused by CM current on cables.** Mode conversion (imbalance turning DM into CM) is the typical generating mechanism.

#### Units and Conversions

$$\text{dB}\mu\text{V} = 20\log_{10}\!\left(\frac{V}{1\ \mu\text{V}}\right)$$

For a 50 Ω measurement system:

$$\text{dB}\mu\text{V} = \text{dBm} + 107$$

Radiated field strength measured with an antenna of antenna factor $AF$ and cable loss $L_c$:

$$E\ (\text{dB}\mu\text{V/m}) = V_{rx}\ (\text{dB}\mu\text{V}) + AF\ (\text{dB/m}) + L_c\ (\text{dB})$$

Far-field distance scaling ($E \propto 1/r$) between measurement distances $r_1$ and $r_2$:

$$\Delta E = 20\log_{10}\!\left(\frac{r_2}{r_1}\right)$$

For example, converting a 10 m limit to 3 m adds $20\log_{10}(10/3) \approx 10.5\ \text{dB}$.

---

### Noise Sources in Robotic Systems

| Source | Mechanism | Spectral character |
| --- | --- | --- |
| **PWM inverter (servo/VFD)** | Fast $dV/dt$ and $dI/dt$ at the switching node; CM voltage steps | Harmonics of switching frequency and a broadband ringing region (MHz to hundreds of MHz) |
| **Switch-mode power supplies** | Switching loops and diode reverse recovery | Harmonics from tens of kHz; ringing at tens to hundreds of MHz |
| **Digital logic and clocks** | Periodic edges, simultaneous switching | Narrowband harmonics of clock frequencies |
| **High-speed interfaces** | USB3, Ethernet, camera links, memory buses | Narrowband peaks; USB3 noise is known to degrade 2.4 GHz receivers |
| **Relays, contactors, solenoid brakes** | Inductive turn-off transients and contact arcing | Broadband impulses |
| **DC brushed motors** | Commutation sparking | Broadband |
| **Welding and plasma tooling** | Arc and high-current pulses | Broadband, high-energy |
| **Wireless transceivers** | Intentional RF emission (Wi-Fi, Bluetooth, cellular) | In-band high-level signals that can desensitize nearby receivers |
| **ESD events** | Human or material discharge | Sub-nanosecond rise time, broadband |

#### Spectral Content of Trapezoidal Pulses

A periodic trapezoidal waveform (a PWM or clock signal) has a harmonic envelope with two corner frequencies. With pulse width $T_{pw}$ and rise time $t_r$:

$$f_1 = \frac{1}{\pi T_{pw}}, \qquad f_2 = \frac{1}{\pi t_r}$$

Below $f_1$ the envelope is flat. Between $f_1$ and $f_2$ it falls at 20 dB/decade, and above $f_2$ it falls at 40 dB/decade.

**Example**

A 20 kHz PWM signal at 50% duty has $T_{pw} = 25\ \mu\text{s}$, so $f_1 \approx 12.7\ \text{kHz}$. For two edge speeds:

| Rise time $t_r$ | $f_2 = 1/(\pi t_r)$ | Consequence |
| --- | --- | --- |
| 5 ns | about 64 MHz | Significant harmonic energy extends well into the VHF band |
| 50 ns | about 6.4 MHz | Above $f_2$ the envelope is about 20 dB lower at 1 GHz than with the 5 ns edge |

**Conclusion**: Slowing an edge by a factor of 10 lowers the high-frequency envelope by 20 dB at frequencies well above both corners. **Edge-rate control** (gate resistors, snubbers, slower logic families) is among the most effective source-side measures. Faster wide-bandgap devices (SiC, GaN) make this trade-off more important [Inference: the exact trade-off depends on the application's efficiency and thermal budget].

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 380" width="700" height="380" role="img" aria-label="Trapezoidal pulse harmonic envelope for fast and slow edges">
<title>Harmonic Envelope of a Trapezoidal Pulse (svg_diagram)</title>
<rect x="0" y="0" width="700" height="380" fill="#ffffff" stroke="#999999" />
<text x="350" y="26" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#000000">Harmonic Envelope of a Trapezoidal Pulse (svg_diagram)</text>
<line x1="100" y1="60" x2="100" y2="300" stroke="#000000" stroke-width="1.5" />
<line x1="100" y1="300" x2="600" y2="300" stroke="#000000" stroke-width="1.5" />
<line x1="200" y1="60" x2="200" y2="300" stroke="#dddddd" />
<line x1="300" y1="60" x2="300" y2="300" stroke="#dddddd" />
<line x1="400" y1="60" x2="400" y2="300" stroke="#dddddd" />
<line x1="500" y1="60" x2="500" y2="300" stroke="#dddddd" />
<line x1="600" y1="60" x2="600" y2="300" stroke="#dddddd" />
<line x1="100" y1="120" x2="600" y2="120" stroke="#dddddd" />
<line x1="100" y1="180" x2="600" y2="180" stroke="#dddddd" />
<line x1="100" y1="240" x2="600" y2="240" stroke="#dddddd" />
<text x="100" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">10 kHz</text>
<text x="200" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">100 kHz</text>
<text x="300" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">1 MHz</text>
<text x="400" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">10 MHz</text>
<text x="500" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">100 MHz</text>
<text x="600" y="318" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#000000">1 GHz</text>
<text x="92" y="64" text-anchor="end" font-family="sans-serif" font-size="11" fill="#000000">0 dB</text>
<text x="92" y="124" text-anchor="end" font-family="sans-serif" font-size="11" fill="#000000">-40</text>
<text x="92" y="184" text-anchor="end" font-family="sans-serif" font-size="11" fill="#000000">-80</text>
<text x="92" y="244" text-anchor="end" font-family="sans-serif" font-size="11" fill="#000000">-120</text>
<text x="92" y="304" text-anchor="end" font-family="sans-serif" font-size="11" fill="#000000">-160</text>
<text x="350" y="342" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000">Frequency (log scale)</text>
<text x="30" y="180" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#000000" transform="rotate(-90 30 180)">Relative envelope (dB)</text>
<polyline points="100,60 110,60 480,171 600,243" fill="none" stroke="#c62828" stroke-width="2.5" />
<polyline points="100,60 110,60 380,141 600,273" fill="none" stroke="#1565c0" stroke-width="2.5" />
<circle cx="480" cy="171" r="4" fill="#c62828" />
<circle cx="380" cy="141" r="4" fill="#1565c0" />
<text x="488" y="160" font-family="sans-serif" font-size="11" fill="#c62828">f2 = 64 MHz (tr = 5 ns)</text>
<text x="300" y="132" font-family="sans-serif" font-size="11" fill="#1565c0">f2 = 6.4 MHz (tr = 50 ns)</text>
<text x="118" y="52" font-family="sans-serif" font-size="11" fill="#000000">f1 = 12.7 kHz</text>
<text x="470" y="262" font-family="sans-serif" font-size="11" fill="#c62828">Fast edge (red)</text>
<text x="470" y="288" font-family="sans-serif" font-size="11" fill="#1565c0">Slow edge (blue): 20 dB lower at 1 GHz</text>
</svg>

The plotted lines are asymptotic bounds of the harmonic amplitudes, not measured spectra.

#### Inverter-Specific Phenomena

**Common-mode voltage.** In a two-level three-phase inverter, the CM voltage relative to the DC-bus midpoint is

$$V_{cm} = \frac{V_a + V_b + V_c}{3}$$

and it steps by $V_{dc}/3$ at each switching event.

**Example**

With $V_{dc} = 600\ \text{V}$, each CM step is 200 V. If the step occurs over 100 ns and the motor winding-to-frame capacitance is $C_p \approx 1\ \text{nF}$:

$$I_{cm,pk} \approx C_p\,\frac{dV}{dt} = (1\times10^{-9})\left(\frac{200}{100\times10^{-9}}\right) = 2\ \text{A}$$

The figure is a first-order upper estimate. Cable inductance, filter impedance and distributed capacitances reduce the actual value [Inference: real peak values depend on layout and cable geometry]. The result shows why servo systems need **output-side CM chokes, dV/dt filters or shielded cable with 360° terminations**, and why some motors need **insulated bearings or shaft grounding rings** to limit bearing currents.

**Reflected waves.** Long motor cables can produce overvoltage at the motor terminals, potentially approaching twice the DC bus voltage when the cable is longer than a critical length related to the edge time and the propagation speed ($\approx 1.5$ to $2\times10^{8}\ \text{m/s}$). For edges near 100 ns, the critical length is on the order of several meters [Inference: depends on cable and motor impedance]. This stresses insulation and increases emissions.

---

### Regulatory and Standards Landscape

Applicable standards depend on product type, market and jurisdiction. Always confirm applicability and the current edition.

| Domain | Typical references |
| --- | --- |
| EU legal framework | EMC Directive 2014/30/EU (CE marking by the manufacturer via harmonized standards) |
| US legal framework | FCC Part 15 (unintentional radiators), Class A (commercial/industrial) and Class B (residential) |
| Generic industrial emissions and immunity | IEC 61000-6-4 (emissions), IEC 61000-6-2 (immunity) |
| Residential/commercial/light-industrial generic | IEC 61000-6-3 (emissions), IEC 61000-6-1 (immunity) |
| Multimedia and IT equipment emissions | CISPR 32 |
| Industrial, scientific, medical equipment | CISPR 11 |
| Adjustable-speed electrical power drive systems | IEC 61800-3 (environment and category C1 to C4 classification) |
| Electrical equipment of machines | IEC 60204-1 |
| Measurement, control and laboratory equipment | IEC 61326-1 |
| Safety-related systems (functional safety) | IEC 61000-6-7, IEC TS 61000-1-2 |
| Medical robots | IEC 60601-1-2 |
| Harmonic current and flicker | IEC 61000-3-2, -3-12, -3-3, -3-11 |
| Vehicle-type platforms (where applicable) | CISPR 25, ISO 11452, ISO 7637-2 |

#### Basic Immunity Tests (IEC 61000-4 Series)

| Test | Standard | Disturbance | Typical representation |
| --- | --- | --- | --- |
| **ESD** | IEC 61000-4-2 | Human-body discharge, rise time under 1 ns | Contact 4 kV (about 15 A first peak), air 8 kV (about 30 A for contact at 8 kV) |
| **Radiated RF** | IEC 61000-4-3 | Amplitude-modulated field (80% AM, 1 kHz) | Commonly 3 to 10 V/m, depending on environment |
| **Electrical fast transient (burst)** | IEC 61000-4-4 | 5/50 ns pulses at 5 kHz or 100 kHz repetition, coupled by clamp or CDN | Approximately 1 to 2 kV depending on port |
| **Surge** | IEC 61000-4-5 | 1.2/50 µs voltage, 8/20 µs current combination wave | Line-to-line and line-to-earth |
| **Conducted RF** | IEC 61000-4-6 | 150 kHz to 80 MHz injected on cables | Commonly 3 to 10 V |
| **Power-frequency magnetic field** | IEC 61000-4-8 | 50/60 Hz field | Relevant near transformers, welders and busbars |
| **Voltage dips and interruptions** | IEC 61000-4-11 (and -34 for higher current) | Supply sag and dropout | Duration and depth classes |

The specific test levels vary by standard edition, product environment and port type. Treat the values above as representative orders of magnitude.

#### Performance Criteria

| Criterion | Meaning |
| --- | --- |
| **A** | Normal performance within specification during and after the test |
| **B** | Temporary degradation or loss of function during the test, self-recovering afterward without operator action |
| **C** | Temporary loss of function that requires operator intervention or system reset |

Machines with safety functions (emergency stop, safe torque off, safety-rated monitored speed) must keep the safety function intact under disturbance levels beyond general-purpose levels, as defined by the functional-safety EMC standards and the risk assessment.

#### Conducted Emission Limits (Orders of Magnitude)

For CISPR 32 Class B (residential) quasi-peak limits on the mains port, the limit falls from about 66 dBµV at 150 kHz to 56 dBµV at 500 kHz, stays at 56 dBµV up to 5 MHz and rises to 60 dBµV from 5 to 30 MHz. Class A limits are higher. Radiated limits above 30 MHz are defined at a specific measurement distance (typically 3 m or 10 m). Consult the current standard before using any limit value in a compliance claim.

---

### Emissions Engineering

#### Radiation from Differential-Mode Loops

A small current loop of area $A$ carrying current $I$ at frequency $f$ produces a maximum far-field electric field (including a ground-plane reflection factor) of approximately

$$E \approx 2.63\times10^{-14}\,\frac{f^{2}\,A\,I}{r}\ \text{V/m}$$

with $f$ in Hz, $A$ in m², $I$ in A and $r$ in m. The formula assumes a loop that is electrically small ($\ll\lambda$).

**Example**

Take $f = 100\ \text{MHz}$, $A = 10\ \text{cm}^2 = 10^{-3}\ \text{m}^2$, $I = 10\ \text{mA}$ and $r = 3\ \text{m}$:

$$E \approx 2.63\times10^{-14}\cdot\frac{(10^{8})^{2}\,(10^{-3})(10^{-2})}{3} \approx 8.8\times10^{-4}\ \text{V/m} \approx 59\ \text{dB}\mu\text{V/m}$$

Because $E \propto f^2 A$, cutting the loop area by a factor of 10 lowers the field by 20 dB. A 59 dBµV/m field at 3 m is well above typical Class B limits (roughly 40 dBµV/m at 3 m in this band), so the loop would need to shrink by about 10 to 20 dB. This is an idealized estimate. Real emissions depend on geometry, nearby conductors and resonances.

#### Radiation from Common-Mode Currents

For a short cable of length $L$ ($L \le \lambda/4$) carrying CM current $I_{cm}$, with a ground-plane reflection factor:

$$E \approx 1.26\times10^{-6}\,\frac{f\,L\,I_{cm}}{r}\ \text{V/m}$$

**Example**

For $f = 100\ \text{MHz}$, $L = 0.5\ \text{m}$, $I_{cm} = 5\ \mu\text{A}$ and $r = 3\ \text{m}$:

$$E \approx 1.26\times10^{-6}\cdot\frac{(10^{8})(0.5)(5\times10^{-6})}{3} \approx 1.05\times10^{-4}\ \text{V/m} \approx 40\ \text{dB}\mu\text{V/m}$$

**Conclusion**: A mere 5 µA of CM current on a half-meter cable produces a field near a typical Class B limit. CM current control (common-mode chokes, shield terminations, reduced parasitic coupling to the cable) is therefore the dominant concern for cable-borne radiated emissions. Measure it with a current probe clamped around the cable.

#### Emission Reduction Hierarchy

1. **Reduce the source**: slower edges, lower switching frequency where acceptable, soft-switching or resonant topologies, spread-spectrum clocking.
2. **Reduce the coupling path**: minimize loop areas, keep return paths continuous, add filters at zone boundaries, shield enclosures and cables, separate cables.
3. **Reduce the radiator efficiency**: shorten cables, terminate shields 360°, add CM chokes or ferrites so the cable cannot carry CM current.

---

### EMI Filtering

#### Filter Elements

| Component | Function | Notes |
| --- | --- | --- |
| **X capacitor** (line-to-line) | Shunts differential-mode noise | Safety-rated for the mains category (X1/X2) |
| **Y capacitor** (line-to-earth) | Shunts common-mode noise to the protective earth or frame | Limited in value by leakage current |
| **Common-mode choke** | High impedance to CM current, transparent to DM current | Two windings on one core; DM flux cancels, so the core does not saturate from load current |
| **Differential-mode inductor** | High impedance to DM current | Must not saturate at peak current |
| **Ferrite bead/core** | Lossy impedance that rises with frequency, turning noise into heat | Dissipative, which avoids sharp resonances in some applications |
| **Feedthrough capacitor** | Low-inductance shunt at an enclosure penetration | Mounted in the wall so the ground connection is direct |
| **TVS diode, varistor, gas discharge tube** | Transient clamping | Sized for energy and leakage |

#### Insertion Loss

$$IL\ (\text{dB}) = 20\log_{10}\!\left(\frac{V_{\text{without filter}}}{V_{\text{with filter}}}\right)$$

Insertion loss depends on the source and load impedances present in the circuit. A datasheet value measured in a 50 Ω/50 Ω system can differ substantially from the performance in a real power circuit.

**Example (Conducted Emission Filter Sizing)**

A drive produces 92 dBµV of conducted noise at 150 kHz. The Class B quasi-peak limit there is about 66 dBµV, and the design target keeps a 6 dB margin:

$$IL_{req} = 92 - 66 + 6 = 32\ \text{dB}$$

A second-order LC low-pass filter attenuates at 40 dB/decade above its corner frequency $f_c$:

$$40\log_{10}\!\left(\frac{150\ \text{kHz}}{f_c}\right) = 32 \;\Rightarrow\; f_c \approx 23.8\ \text{kHz}$$



$$f_c = \frac{1}{2\pi\sqrt{LC}} \;\Rightarrow\; LC = \frac{1}{(2\pi f_c)^{2}} \approx 4.5\times10^{-11}\ \text{s}^{2}$$

Choosing $L = 100\ \mu\text{H}$ gives $C \approx 0.45\ \mu\text{F}$.

This is an idealized first pass. Real components have parasitic capacitance, inductance and self-resonance that degrade attenuation at high frequency. The filter must also be damped to avoid peaking and interaction with the converter's negative input impedance (the Middlebrook criterion), and it must handle the DC and AC currents without saturation.

**Y-Capacitor Leakage**

Y capacitors carry line-frequency current to earth:

$$I_{leak} = 2\pi f\,V\,C$$

For a 230 V, 50 Hz supply and $C = 4.7\ \text{nF}$:

$$I_{leak} \approx 2\pi\,(50)(230)(4.7\times10^{-9}) \approx 0.34\ \text{mA}$$

Touch-current and leakage limits depend on the governing safety standard. Drives with large filters often exceed typical limits and then require fixed, reinforced protective-earth connections as specified by the applicable standard.

#### Filter Placement Rules

- Mount the filter at the **point of entry** of the cable into the cabinet or zone, with a short, wide, low-inductance ground connection to an unpainted back plate.
- Keep the filter's input and output wiring **physically separated** so noise does not bypass the filter by coupling across it.
- Route unfiltered cable away from filtered cable, and do not bundle them together.
- Terminate cable shields at the same boundary (360° clamp) so the shield and filter share one reference.

---

### Cable, Enclosure and Layout Practices

#### Cable Segregation

| Class | Examples | Practice |
| --- | --- | --- |
| **Class 1: high-power, noisy** | Motor cables, DC bus, contactor wiring | Shielded, short, in a separate duct or tray |
| **Class 2: power auxiliary** | 24 V DC supply, brake supply | Separate from Class 1; twisted pairs |
| **Class 3: control/digital I/O** | Discrete I/O, fieldbus, safety signals | Shielded twisted pair where exposed |
| **Class 4: sensitive analog and feedback** | Encoders, resolvers, strain gauge, thermocouple | Shielded twisted pairs, routed farthest from Class 1 |

Maintain separation between classes (a common guideline is at least 100 to 300 mm in open trays, depending on the standard in use), cross unavoidable crossings at 90°, and use metallic tray dividers or conduit as additional shielding. Motor cable length should be the minimum practical.

#### Cabinet and Enclosure

- Mount drives, filters and controllers on a **bare, conductive back plate** (for example, galvanized steel) bonded to the cabinet and the protective earth.
- Shorten and widen every HF bond. A flat braid or strap outperforms a round wire of the same gauge at high frequency because of lower inductance.
- Place filters and cable entries together, **filter at the wall**, so noise is stopped before it enters the cabinet interior.
- Use conductive gaskets on doors and seams, and small honeycomb vents instead of large openings. A slot of longest dimension $l$ gives approximately $SE \approx 20\log_{10}(\lambda/2l)$ dB for $l \le \lambda/2$.
- Mount each cable's shield connection on an enclosure-wall clamp or shielded gland that makes full-circumference contact.

#### PCB-Level Design

| Practice | Rationale |
| --- | --- |
| Continuous reference plane directly adjacent to signal layers | Keeps the return current beneath the trace and minimizes loop area |
| Do not route high-speed signals across plane splits or slots | Avoids forcing a large return loop |
| Decoupling capacitors at each IC supply pin, with short, wide connections | Low-inductance local energy source |
| Minimize the **hot loop** of a switching stage (input capacitor, switch, diode/synchronous switch) | The dominant source of high-frequency radiated emission in power converters |
| Place I/O connectors together in an **I/O zone** with filtering at the connector | Stops noise at the boundary |
| Stitching vias around the board edge and along critical routes | Reduces edge radiation and provides consistent return paths |
| Series resistors, ferrite beads or RC snubbers on fast outputs | Slows edges at the source |
| Spread-spectrum clocking where appropriate | Lowers peak narrowband amplitude, though average and quasi-peak behavior and receiver interference must be checked [Inference: benefit depends on the detector and the victim] |
| Heatsinks connected to a defined reference (source node or ground) | An unconnected heatsink couples switching-node capacitance and acts as an antenna |

---

### Immunity Engineering

#### ESD

The human-body model is approximately a 150 pF capacitor discharging through 330 Ω. Sub-nanosecond rise times mean the current spreads over the **surface** of the enclosure and couples magnetically and capacitively into nearby circuits.

**Protection strategy**

1. Provide a **low-impedance discharge path to chassis** before the current reaches electronics (metal connector shells bonded to the enclosure, bonded metal bezels).
2. Place **TVS diodes** at each exposed connector, with a short, wide connection to the chassis or reference ground.
3. Add **series resistance or ferrite beads** between the connector and the protected IC to limit the current.
4. Keep sensitive traces away from the board edge and from points where users touch.
5. Maintain proper creepage and air gaps in plastic enclosures, and use internal metal shielding where necessary.

#### Fast Transients and Surge

- Filter and clamp at the cable entry (common-mode choke, TVS, varistor, gas discharge tube).
- Use **differential, isolated interfaces** for long cable runs and field-side I/O.
- Keep transient-protection return connections short, connecting to the chassis or protective earth, not to the signal ground.

#### RF Immunity

- Control RF rectification in op-amp and comparator inputs by adding RC filters at the input pins (place the filter at the pin).
- Use differential signaling with a common-mode choke for long cables.
- Terminate shields properly (360° at the connector) so RF currents flow on the shield rather than on the signal conductors.

#### Firmware and System-Level Hardening

| Measure | Purpose |
| --- | --- |
| Watchdog timers and brown-out detection | Recover from upset or supply dropout |
| Input debouncing and multi-sample voting | Reject impulsive noise on digital and analog inputs |
| Error-detecting protocols (CRC, sequence counters, timeouts) | Detect corrupted communication |
| **Safe state defaults** on power-up, reset and communication loss | Keep actuators from moving unpredictably after a disturbance |
| Black-channel safety protocols (such as FSoE, CIP Safety, PROFIsafe) | Keep safety communication integrity independent of the physical layer |
| Redundant channels and cross-checking for safety inputs | Survive single-point disturbance effects |

Filtering added to safety inputs must not delay the safety reaction beyond the specified response time.

---

### Robotics-Specific Considerations

| Subsystem | EMC practice |
| --- | --- |
| **Servo drives and motors** | Shielded motor cable terminated 360° at both ends, CM chokes or output filters as needed, back-plate mounting, minimum cable length, line reactor or filter at the input, insulated bearings or shaft-grounding rings where bearing currents are a concern |
| **Encoders and resolvers** | Shielded twisted pairs, differential line drivers (RS-422/RS-485), separation from motor cables, shield tied to the connector backshell |
| **Fieldbus (EtherCAT, PROFINET, CAN FD)** | Shielded cables with shielded connectors, Ethernet magnetics for isolation, isolated transceivers for CAN, correct termination |
| **Safety circuits** | Redundant dual-channel wiring, stronger immunity margin, filtered inputs within response-time limits, separate cable routing |
| **Vision systems (USB3, GigE, MIPI)** | High-quality shielded cables, ferrites, strain-relieved shell terminations; high-speed USB3 noise can desense nearby 2.4 GHz receivers |
| **Wireless links and GNSS** | Antenna placement away from noisy drives and high-speed digital, filtering on noisy supplies, shielded modules, verification of **receiver desensitization** in the assembled system |
| **End effectors and tooling** | Filter and shield tool cables, isolate welding or plasma supplies from the robot's sensing electronics |
| **Mobile robot power system** | DC-DC converters with filtering and controlled edge rates, battery wiring with short loops, charger contact surge and ESD protection |
| **Moving cable harnesses** | Flex-rated shielded cable, shield terminations that survive repeated bending (fatigue can degrade the shield over life) |

**Key Points**

- Cable flexing in robot arms degrades shield integrity over time. Design inspection or replacement into the maintenance plan.
- Bearings and lubricant are not dependable electrical conductors. Use dedicated bonding straps between the links and the base.
- A robot cell's EMC behavior depends on the complete installation (cabling, enclosure, earthing), so the installation guidance in the manufacturer's documentation is part of compliance.

---

### EMC Development Process

```mermaid
flowchart TD
    A["Define EMC Requirements: standards, environment, performance criteria"] --> B["System Partitioning: EMC zones, cable classes, enclosure concept"]
    B --> C["Circuit and PCB Design: stack-up, return paths, filtering, edge-rate control"]
    C --> D["Analysis and Simulation: filter models, field solvers, signal integrity"]
    D --> E["Prototype Pre-Compliance: LISN, near-field probes, ESD and EFT spot tests"]
    E --> F{"Margin of at least 6 dB?"}
    F -- "No" --> G["Diagnose and Mitigate: source, path, victim"]
    G --> E
    F -- "Yes" --> H["Formal Testing at Accredited Laboratory"]
    H --> I{"Pass?"}
    I -- "No" --> G
    I -- "Yes" --> J["Technical File, Declaration of Conformity, Marking"]
    J --> K["Configuration Control and Change Assessment"]
```

#### Stage Descriptions

1. **Requirements**: Determine target markets and standards, the electromagnetic environment (industrial, residential, medical, vehicle), port list and performance criteria.
2. **Partitioning**: Define EMC zones, assign each interface a filter, shield or isolator, and plan the enclosure and cabling.
3. **Design**: Apply layout rules, edge-rate control and filter design from the first revision of the schematic and board.
4. **Analysis**: Use circuit simulation for filters and power stages, and field solvers for enclosures and critical structures. Simulation results are approximate and need verification by measurement.
5. **Pre-compliance**: Use a LISN, near-field probes and a spectrum analyzer for early measurements. A **6 dB margin** is a common internal target to allow for measurement uncertainty and production variation.
6. **Formal testing**: Run tests at an accredited laboratory using the configuration and cabling defined by the standard. Test the worst-case operating mode (maximum load, highest switching frequency, all interfaces active).
7. **Documentation**: Keep a technical file, test reports and a declaration of conformity.
8. **Configuration control**: Changes to clock frequencies, PWM parameters, cable types, filter components, firmware or layout can invalidate prior results, so assess each change for EMC impact.

---

### Measurement and Diagnostics

#### Measurement Setup

| Item | Detail |
| --- | --- |
| **LISN (V-network)** | Stabilizes source impedance for conducted emission measurements; typical CISPR network is 50 Ω in parallel with (50 µH + 5 Ω) |
| **Receiver bandwidths** | 9 kHz for 150 kHz to 30 MHz, 120 kHz for 30 MHz to 1 GHz, 1 MHz above 1 GHz |
| **Detectors** | Peak (fastest, conservative), quasi-peak (weighted by repetition rate) and average |
| **Radiated test site** | Semi-anechoic chamber or open-area test site, measurement distance of 3 m or 10 m |
| **Near-field probes** | Loop probes (magnetic) and stub probes (electric) to localize sources |
| **RF current probe** | Measures CM current on cables, a strong predictor of radiated emissions |
| **Milliohm meter** | Verifies bonding and shield connections |

Peak detection overestimates compared with quasi-peak for intermittent signals. A common pre-compliance workflow is to measure with the peak detector, then re-measure only the failing frequencies with the quasi-peak detector.

#### Diagnostic Table

| Symptom | Likely cause | Typical investigation and remedy |
| --- | --- | --- |
| Conducted emission peaks near the PWM frequency harmonics (150 kHz to a few MHz) | Insufficient input filtering or DM/CM filter saturation | Separate DM and CM contributions, increase filter attenuation, check filter grounding |
| Radiated peaks at fixed spacing (multiples of a clock) | Clock harmonic radiating from a cable or slot | Near-field scan, add ferrite or filter on the cable, reduce loop area, slow the edge |
| Broadband radiated hump from 30 to 300 MHz | Switching-node ringing or CM current on the motor cable | Current probe on the cable, add a snubber, increase gate resistance, improve shield termination |
| Reset or lockup on ESD | Discharge coupling into reset or clock lines, poor chassis discharge path | Add TVS and series resistance, improve connector shell bonding, re-route sensitive lines |
| Encoder position glitches when a motor starts | Coupling from the motor cable or ground bounce | Separate cables, verify shield termination, use differential signaling, check bonding |
| Bus errors during high motor load | CM noise on bus cables | Shielded twisted pair, CM choke, isolated transceiver, check shield current |
| GNSS or Wi-Fi range degrades when a camera or drive runs | Broadband or harmonic noise desensitizing the receiver | Shield and filter the noise source, relocate the antenna, use shielded cables |

**Example (Diagnosing a Drive Cabinet Failing at Radiated Emissions)**

1. Identify the failing frequencies with a pre-compliance scan, noting whether they are narrowband (clock-related) or broadband (PWM-related).
2. Place a current probe around the motor cable, the fieldbus cable and the mains cable, and find which carries the CM current at those frequencies.
3. If the motor cable dominates, check the shield termination. A pigtail or an unterminated shield is a typical finding, and a 360° clamp typically gives a large improvement.
4. Add a CM choke at the drive output if the current remains high, and reduce dV/dt via gate resistance if the efficiency budget allows.
5. Re-measure after each single change so the effect of each change is known.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| EMC considered only at the end of the project | Expensive redesign and schedule slip | Plan EMC from requirements; run pre-compliance on early prototypes |
| Filter mounted far from the cable entry, or with long ground leads | Noise bypasses the filter; inductance defeats HF attenuation | Mount at the enclosure wall with a short, wide bond |
| Shield pigtail instead of 360° termination | Loss of high-frequency shielding effectiveness | Shielded connectors or clamps with full-circumference contact |
| Painted or anodized mounting surfaces | High-resistance bonds, degraded filtering and safety | Bare-metal contact, star washers, bonding straps |
| Unfiltered cables entering a shielded enclosure | Noise bypasses the shield | Filter at every penetration |
| Bundling motor cables with sensor cables | Capacitive and inductive coupling | Class-based segregation, shielding, perpendicular crossings |
| Reliance on software alone for immunity | Hardware disturbance exceeds what firmware can recover from | Combine hardware filtering, protection and firmware defenses |
| Ignoring wireless desensitization | Reduced radio range or GNSS accuracy in the assembled product | Test with all subsystems operating; control broadband noise near antennas |
| Passing with no margin | Production variation and aging cause failures | Design for margin (6 dB is a common target) |
| Changing cables, clocks or firmware without re-evaluation | Prior compliance no longer applies | Configuration control with EMC impact review |

---

### Design Checklist

- Applicable standards, markets, environment and performance criteria are identified and documented.
- The system is partitioned into EMC zones, each boundary has a defined filter, shield or isolator.
- Motor, power and sensitive cables are segregated by class and terminated with 360° shield connections.
- Filters sit at the cable entry with short, wide ground bonds to a bare conductive back plate.
- Switching loops are minimized, edges are controlled and heatsinks are referenced.
- Reference planes are continuous under high-speed signals, with no high-speed routing across splits.
- Exposed connectors have ESD and transient protection with paths to chassis.
- Safety functions are validated against immunity levels appropriate for functional safety.
- Wireless and GNSS receivers are checked for desensitization with the complete system running.
- Pre-compliance measurements are performed early and repeated after design changes, with a margin target.
- Technical file, test reports and configuration control are maintained.

**Conclusion**

Electromagnetic compatibility is the integration of source control, coupling-path control and victim hardening into one design discipline. In robotics, where high-power switching, sensitive feedback, fast networks and wireless links share a moving, cable-laden structure, EMC results come from deliberate zoning, disciplined cable and bonding practice, properly placed filters and protection, and early measurement. Fixing problems at the source is usually the cheapest effective approach, and verification by measurement is the only reliable confirmation.

**Related Topics**

- EMI filter design: common-mode and differential-mode topologies, damping and stability
- Motor drive EMC: dV/dt filters, sine filters, bearing currents and shaft grounding
- PCB layout for EMC: stack-ups, return-path analysis, power-stage hot-loop design
- Signal integrity and power integrity for high-speed interfaces
- EMC simulation: SPICE-based filter modeling, 3D full-wave solvers, near-field scanning
- Functional safety and EMC: IEC 61000-6-7, safe torque off and emergency stop architectures
- ESD protection design and IEC 61000-4-2 test methodology
- Wireless coexistence and antenna placement in mobile robots
- Power quality: harmonics, active front ends and line reactors
- Compliance testing logistics: test plans, accredited laboratories, technical files and CE/FCC documentation