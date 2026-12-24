## Electromagnetic Interference Sources


### Purpose and Scope

Electromagnetic interference (EMI) is any unwanted electromagnetic disturbance that degrades the operation of a circuit or system. In PLC installations, EMI is a leading cause of intermittent faults: unexplained resets, noisy analog readings, false counter pulses, communication errors, and corrupted data. These faults are hard to reproduce and diagnose.

This topic covers:

- The source, coupling path, and victim model
- Classification of interference by origin, duration, spectrum, and mode
- The coupling mechanisms that carry energy from source to victim
- Detailed profiles of the main EMI sources in industrial plants and PLC cabinets
- Which PLC circuits are most susceptible and what symptoms they show
- Immunity and emission standards relevant to each source
- Methods for identifying and locating sources, with a mitigation overview

---

### The Source, Path, and Victim Model

Every EMI problem requires three elements. Removing or weakening any one of them resolves the problem.

- **Source:** a device or phenomenon that generates electromagnetic energy.
- **Coupling path:** the mechanism that transfers energy (conduction, capacitive, inductive, or radiated).
- **Victim:** a circuit or device whose operation is degraded by the received energy.

```mermaid
flowchart LR
    subgraph SRC["Sources"]
        S1["VFD and servo drives"]
        S2["Contactors, relays, solenoids"]
        S3["Welders"]
        S4["RF transmitters"]
        S5["ESD and lightning"]
        S6["Supply disturbances"]
    end
    subgraph PATH["Coupling paths"]
        C1["Conductive"]
        C2["Capacitive"]
        C3["Inductive"]
        C4["Radiated"]
    end
    subgraph VIC["PLC victims"]
        V1["Analog inputs"]
        V2["Digital and counter inputs"]
        V3["Communications"]
        V4["Power supply and CPU"]
    end
    SRC --> PATH
    PATH --> VIC
```

---

### Classification of Interference

| Basis | Categories | Notes |
| --- | --- | --- |
| Origin | Natural (lightning, electrostatic discharge, atmospheric noise) and man-made | Man-made sources dominate in industrial plants |
| Intent | Intentional emitters (radios, RFID readers, Wi-Fi) and unintentional emitters (drives, welders, power supplies) | Intentional emitters have a known frequency and power |
| Duration | Continuous (switching converters, transmitters), intermittent or repetitive (contactor bursts), single-event (ESD, surge) | Duration affects how the victim's filtering and averaging respond |
| Bandwidth | Narrowband (single-frequency carrier) and broadband (arcs, impulses) | Broadband sources are harder to filter |
| Propagation | Conducted (along wires) and radiated (through space) | Below about 30 MHz conduction usually dominates; above that radiation becomes more significant |
| Mode | Differential mode and common mode | See below |

**Differential-mode (DM) noise** appears between the two conductors of a signal pair, in series with the wanted signal. **Common-mode (CM) noise** appears equally on all conductors of a cable relative to ground or the reference plane. Common-mode noise becomes differential-mode noise whenever the circuit is unbalanced (unequal impedances, imperfect twisting, mismatched filtering), which is the usual route by which it disturbs a PLC input.

---

### Coupling Mechanisms

#### Conductive (Common-Impedance) Coupling

Two circuits share a conductor such as a supply, a return, or a ground path. Current from the noisy circuit creates a voltage drop across the shared impedance that appears in the victim circuit.

$$V_n = I_{noise} \cdot Z_{shared}$$

Because $Z_{shared}$ includes conductor inductance, which rises with frequency, fast edges produce large voltage drops even across short shared conductors.

#### Capacitive (Electric-Field) Coupling

A changing voltage on a source conductor drives displacement current through the stray capacitance between it and the victim conductor.

$$I_n = C_m \frac{dV}{dt}$$

**Example:** A drive output with a 650 V step and a 100 ns rise time has $dV/dt = 6.5\ \text{kV}/\mu\text{s}$. If 5 pF of mutual capacitance exists between the motor cable and a parallel signal cable, the injected current is:

$$I_n = 5 \times 10^{-12} \times 6.5 \times 10^{9} \approx 32.5\ \text{mA}$$

This is large compared with the 16 mA span of a 4–20 mA loop. The pulse lasts only about 100 ns, and the real effect depends on the input's balance, filtering, and sampling, so these values are illustrative. They show why fast edges next to signal cables are a concern.

#### Inductive (Magnetic-Field) Coupling

A changing current in the source conductor creates a magnetic field that induces a voltage in the victim loop.

$$V_n = M \frac{dI}{dt}$$

For a sinusoidal uniform field with peak flux density $B$ linking a loop of area $A$:

$$V_n = 2\pi f B A$$

The magnetic field around a long straight conductor carrying current $I$ at distance $r$ is:

$$B = \frac{\mu_0 I}{2\pi r}$$

**Example:** A 100 A conductor at $r = 0.5\ \text{m}$ produces $B = \frac{4\pi\times10^{-7}\times100}{2\pi\times0.5} = 40\ \mu\text{T}$. A wiring loop of $0.1\ \text{m}^2$ at 50 Hz in that field picks up:

$$V_n = 2\pi \times 50 \times 40\times10^{-6} \times 0.1 \approx 1.3\ \text{mV}$$

This is small for a 24 V digital signal but significant for thermocouple (microvolt to millivolt) signals. Loop area is the controllable variable, which is why twisted pairs and compact wiring reduce inductive pickup.

#### Radiated (Electromagnetic-Wave) Coupling

Cables and PCB traces act as unintended antennas. The near-field and far-field regions are separated approximately at:

$$r = \frac{\lambda}{2\pi}$$

In the near field, electric-field (high-impedance sources) or magnetic-field (low-impedance sources) coupling dominates. In the far field, an approximate field strength from a transmitter of power $P$ and antenna gain $G$ at distance $d$ is:

$$E = \frac{\sqrt{30PG}}{d}$$

**Example:** A 5 W UHF handheld radio with unity gain at 1 m produces roughly $E = \sqrt{30\times5\times1}/1 \approx 12\ \text{V/m}$. [Inference] Real values vary with antenna type, body effects, reflections, and near-field behavior; use this only as an order-of-magnitude estimate. For comparison, a typical industrial radiated-immunity test level for PLCs is 10 V/m.

---

### Spectral Overview

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" font-family="sans-serif" font-size="12" fill="none" stroke="currentColor" stroke-width="1.5">
<title>Approximate Spectral Ranges of Common EMI Sources (svg_diagram)</title>
<text x="20" y="24" fill="currentColor" stroke="none" font-size="15" font-weight="bold">Approximate Spectral Ranges of Common EMI Sources (svg_diagram)</text>
<line x1="60" y1="44" x2="60" y2="346" stroke-opacity="0.2" stroke-dasharray="3 4" />
<line x1="145" y1="44" x2="145" y2="346" stroke-opacity="0.2" stroke-dasharray="3 4" />
<line x1="230" y1="44" x2="230" y2="346" stroke-opacity="0.2" stroke-dasharray="3 4" />
<line x1="315" y1="44" x2="315" y2="346" stroke-opacity="0.2" stroke-dasharray="3 4" />
<line x1="400" y1="44" x2="400" y2="346" stroke-opacity="0.2" stroke-dasharray="3 4" />
<line x1="485" y1="44" x2="485" y2="346" stroke-opacity="0.2" stroke-dasharray="3 4" />
<line x1="570" y1="44" x2="570" y2="346" stroke-opacity="0.2" stroke-dasharray="3 4" />
<line x1="655" y1="44" x2="655" y2="346" stroke-opacity="0.2" stroke-dasharray="3 4" />
<line x1="740" y1="44" x2="740" y2="346" stroke-opacity="0.2" stroke-dasharray="3 4" />

<text x="119" y="62" fill="currentColor" stroke="none" font-size="11">Mains harmonics (50 Hz to about 3 kHz)</text>

<rect x="119" y="66" width="151" height="12" fill="currentColor" fill-opacity="0.12" />

<text x="145" y="98" fill="currentColor" stroke="none" font-size="11">Lightning-induced surges (mostly below about 1 MHz)</text>

<rect x="145" y="102" width="340" height="12" fill="currentColor" fill-opacity="0.12" />

<text x="256" y="134" fill="currentColor" stroke="none" font-size="11">VFD PWM carrier, edges, and ringing</text>

<rect x="256" y="138" width="355" height="12" fill="currentColor" fill-opacity="0.12" />

<text x="341" y="170" fill="currentColor" stroke="none" font-size="11">Switch-mode power supplies</text>

<rect x="341" y="174" width="314" height="12" fill="currentColor" fill-opacity="0.12" />

<text x="315" y="206" fill="currentColor" stroke="none" font-size="11">Arc welding and plasma cutting</text>

<rect x="315" y="210" width="381" height="12" fill="currentColor" fill-opacity="0.12" />

<text x="400" y="242" fill="currentColor" stroke="none" font-size="11">Contactor and relay switching, fast transient bursts</text>

<rect x="400" y="246" width="296" height="12" fill="currentColor" fill-opacity="0.12" />

<text x="485" y="278" fill="currentColor" stroke="none" font-size="11">Electrostatic discharge</text>

<rect x="485" y="282" width="255" height="12" fill="currentColor" fill-opacity="0.12" />

<text x="740" y="314" fill="currentColor" stroke="none" font-size="11" text-anchor="end">RF transmitters (continues above 1 GHz)</text>

<rect x="610" y="318" width="130" height="12" fill="currentColor" fill-opacity="0.12" />

<line x1="60" y1="346" x2="740" y2="346" />
<line x1="60" y1="346" x2="60" y2="352" />
<line x1="145" y1="346" x2="145" y2="352" />
<line x1="230" y1="346" x2="230" y2="352" />
<line x1="315" y1="346" x2="315" y2="352" />
<line x1="400" y1="346" x2="400" y2="352" />
<line x1="485" y1="346" x2="485" y2="352" />
<line x1="570" y1="346" x2="570" y2="352" />
<line x1="655" y1="346" x2="655" y2="352" />
<line x1="740" y1="346" x2="740" y2="352" />

<text x="60" y="366" fill="currentColor" stroke="none" font-size="10" text-anchor="middle">10 Hz</text>

<text x="145" y="366" fill="currentColor" stroke="none" font-size="10" text-anchor="middle">100 Hz</text>

<text x="230" y="366" fill="currentColor" stroke="none" font-size="10" text-anchor="middle">1 kHz</text>

<text x="315" y="366" fill="currentColor" stroke="none" font-size="10" text-anchor="middle">10 kHz</text>

<text x="400" y="366" fill="currentColor" stroke="none" font-size="10" text-anchor="middle">100 kHz</text>

<text x="485" y="366" fill="currentColor" stroke="none" font-size="10" text-anchor="middle">1 MHz</text>

<text x="570" y="366" fill="currentColor" stroke="none" font-size="10" text-anchor="middle">10 MHz</text>

<text x="655" y="366" fill="currentColor" stroke="none" font-size="10" text-anchor="middle">100 MHz</text>

<text x="740" y="366" fill="currentColor" stroke="none" font-size="10" text-anchor="middle">1 GHz</text>

<text x="400" y="388" fill="currentColor" stroke="none" font-size="10" text-anchor="middle">Frequency (log scale). Ranges are approximate and vary with equipment and installation.</text>

</svg>

---

### Natural and Environmental Sources

#### Lightning

Lightning affects PLC systems through several routes, even without a direct strike:

- **Direct strike** to a structure, mast, or overhead line injects very high current (tens of kA) into the grounding system.
- **Induced surges** occur when the magnetic field of a nearby strike induces voltage in long cables, especially unshielded outdoor runs and cables forming large loops.
- **Ground potential rise** occurs when strike current flowing through soil lifts the local earth potential relative to remote earth. Equipment bonded to different grounds then sees a large potential difference across interconnecting cables.
- **Utility-side transients** arrive through overhead power lines and enter via the supply.

Surge testing uses standardized waveforms: a 1.2/50 µs open-circuit voltage wave and an 8/20 µs short-circuit current wave (the "combination wave"). The numbers give the front time and the time to half value in microseconds.

#### Electrostatic Discharge (ESD)

ESD is a rapid transfer of charge between objects at different potentials. Personnel build up charge by walking on insulating floors, handling plastics, or moving fabrics, and discharge to enclosures, HMI screens, connectors, or cable shields.

The standardized human-body model (IEC 61000-4-2) uses a 150 pF capacitor discharging through a 330 Ω resistor.

**Example:** At 8 kV the stored energy is:

$$E = \tfrac{1}{2}CV^2 = 0.5 \times 150\times10^{-12} \times (8000)^2 \approx 4.8\ \text{mJ}$$

The energy is small, but the current pulse is fast: at 8 kV contact discharge the first peak is on the order of 30 A with a rise time of roughly 1 ns. This broadband pulse couples into circuits by direct injection and by near-field radiation.

Contributing conditions include low relative humidity, synthetic flooring or clothing, and poorly bonded metal parts. Typical victims are USB or Ethernet ports, HMI touch screens, and exposed terminals.

#### Atmospheric and Cosmic Noise

Atmospheric noise (distant lightning) and cosmic noise exist but are generally negligible compared with man-made sources at industrial installations.

---

### Power Electronics

#### Variable Frequency Drives and Servo Drives

VFDs and servo amplifiers convert AC to DC and then synthesize variable-frequency output using pulse-width modulation (PWM). They are the single most common source of EMI in modern automated plants.

**Source mechanisms:**

- **Fast switching edges.** IGBT and MOSFET outputs switch with rise times from tens to a few hundred nanoseconds. Voltage slew rates commonly fall in the range of roughly 1–10 kV/µs, and wide-bandgap devices (SiC, GaN) can be faster. [Inference] Exact values vary by device, gate-drive design, and drive model.
- **Carrier frequency.** Typical PWM carrier frequencies range from about 2 kHz to 16 kHz, with higher values in some servo drives. The noise appears at the carrier and its harmonics, extending into the MHz range.
- **Common-mode voltage and current.** The PWM output has a net common-mode voltage that switches with every transition. The resulting current flows through the parasitic capacitances of the motor cable and motor windings to the motor frame, then returns through the protective earth, the cable shield, and the building structure to the drive. This current can disturb nearby circuits and can contribute to motor bearing currents.
- **Motor-cable radiation.** The motor cable carries both DM and CM noise and acts as an antenna, especially if unshielded.
- **Reflected-wave overvoltage.** When the cable round-trip propagation time exceeds the pulse rise time, voltage reflections at the motor terminals can raise the peak voltage toward twice the DC bus voltage.
- **Input-side distortion.** The input rectifier draws non-sinusoidal current, injecting harmonic currents and voltage distortion into the supply.

**Spectral envelope of a PWM edge.** A trapezoidal pulse with pulse width $\tau$ and rise time $t_r$ has an approximate spectral envelope with two break frequencies:

$$f_1 = \frac{1}{\pi \tau}, \qquad f_2 = \frac{1}{\pi t_r}$$

Below $f_1$ the envelope is flat. Between $f_1$ and $f_2$ it falls at 20 dB/decade, and above $f_2$ at 40 dB/decade.

**Example:** With $\tau = 50\ \mu\text{s}$ and $t_r = 100\ \text{ns}$:

$$f_1 = \frac{1}{\pi \times 50\times10^{-6}} \approx 6.4\ \text{kHz}, \qquad f_2 = \frac{1}{\pi \times 100\times10^{-9}} \approx 3.2\ \text{MHz}$$

Faster edges push $f_2$ higher and extend significant noise energy deeper into the MHz range, which is why reducing $dV/dt$ with output filters lowers high-frequency emissions.

**Critical cable length (approximate).** Reflections become significant when:

$$\ell \gtrsim \frac{t_r \cdot v_p}{2}$$

With a propagation velocity $v_p \approx 150\ \text{m}/\mu\text{s}$ [Inference: depends on cable construction] and $t_r = 100\ \text{ns}$, $\ell_{crit} \approx 7.5\ \text{m}$.

#### Soft Starters, DC Drives, and Thyristor Controllers

Phase-angle-controlled thyristors (SCRs) switch on part-way through each mains half-cycle, which produces:

- Commutation notches in the supply voltage waveform, which can disturb equipment that uses voltage zero-crossing detection.
- Harmonic currents and fast-edge conducted noise.
- Radiated noise from the switching di/dt.

Thyristor heater controllers and lighting dimmers behave similarly.

#### Switch-Mode Power Supplies and DC-DC Converters

SMPS units, including the PLC's own 24 VDC supply, LED drivers, chargers, and UPS units, switch at frequencies from tens of kHz up to the low MHz. Harmonics of the switching frequency extend well into the VHF range. Noise reaches victims by:

- Conducted DM and CM currents on input and output leads.
- Near-field magnetic radiation from the switching inductors and transformers.
- Near-field electric radiation from the switching node and heat sinks.

#### Line-Commutated Rectifiers and Harmonics

Non-linear loads draw current in pulses, producing harmonic currents at integer multiples of the line frequency. For a six-pulse rectifier the characteristic harmonic orders are:

$$h = 6k \pm 1, \quad k = 1, 2, 3, \dots$$

giving orders 5, 7, 11, 13, and so on. A twelve-pulse rectifier has $h = 12k \pm 1$ (11, 13, 23, 25, ...).

Total harmonic distortion of the voltage is:

$$THD_V = \frac{\sqrt{\sum_{h=2}^{\infty} V_h^2}}{V_1} \times 100\%$$

**Example:** For a 230 V fundamental with $V_5 = 9.2$ V, $V_7 = 6.9$ V, and $V_{11} = 4.6$ V:

$$THD_V = \frac{\sqrt{9.2^2 + 6.9^2 + 4.6^2}}{230} \times 100\% = \frac{12.39}{230}\times 100\% \approx 5.4\%$$

A figure of 8% is commonly cited as the limit for supply voltage THD in public supply standards such as EN 50160, though plant-level limits vary.

---

### Switching of Inductive Loads

Contactor coils, relay coils, solenoid valves, brakes, clutches, and motor windings store energy in their inductance. When the current is interrupted, the inductance forces a voltage spike:

$$V = L \frac{di}{dt}$$

**Example:** A 1 H coil carrying 0.1 A that is interrupted in 10 µs would, in theory, produce:

$$V = 1 \times \frac{0.1}{10\times10^{-6}} = 10\ \text{kV}$$

[Inference] In practice the voltage is limited by arcing across the opening contacts and by stray capacitance, and typical spikes range from hundreds of volts to a few kV, depending on the load and the switching device.

**Characteristics of this source:**

- The interruption produces a repetitive series of fast pulses (a burst) as the contact opens, arcs, and re-strikes. This is the real-world analogue of the electrical fast transient (EFT) burst test, which uses 5/50 ns pulses in bursts.
- The energy is broadband, extending from about 100 kHz to hundreds of MHz.
- DC inductive loads are worse than AC loads because the current does not pass through zero.
- Closing contacts add contact bounce, which produces further bursts.
- Coupling is conductive (through shared supply and ground), capacitive (through adjacent wiring), and inductive (through coil leads).

**Common suppression methods (at the load):**

| Load type | Suppressor | Behavior and trade-off |
| --- | --- | --- |
| DC coil | Flyback (freewheel) diode | Clamps the spike to about 0.7 V above the supply. Slows the dropout time of the coil |
| DC coil | Diode plus Zener | Clamps to the Zener voltage. Faster release than diode alone |
| DC or AC coil | Transient voltage suppressor (TVS) or varistor (MOV) | Clamps to a fixed voltage. MOVs degrade with repeated surges |
| AC coil | RC snubber | Limits the voltage rise and dV/dt. Choose R and C per manufacturer guidance |
| Contacts | RC network across contacts | Reduces arcing. Leakage current flows when contacts are open, which may affect high-impedance loads |

Always follow the suppressor requirements in the PLC output module and contactor datasheets.

---

### Welding and Arc-Based Equipment

Welding and arc equipment produces some of the most severe and broadband interference found in a plant:

- **Arc welding (MMA, MIG/MAG, TIG):** the arc itself is a broadband noise source. Inverter-based welders add switching noise from their power stages. TIG welders with high-frequency (HF) start inject high-voltage, high-frequency pulses to ignite the arc.
- **Resistance (spot) welding:** very large pulsed currents (kA) produce intense magnetic fields and large supply current steps, causing sags and conducted transients.
- **Plasma cutting:** high-current arcs and HF ignition similar to TIG welding.
- **Arc furnaces and discharge lamps:** erratic arcing produces broadband noise and voltage flicker.

Coupling includes radiation, conduction onto the mains and the shared ground (workpiece return current can flow through the machine structure and building steel), and strong magnetic coupling from the high-current welding leads.

---

### Radio-Frequency Sources

| Source | Typical frequency | Typical power | Notes |
| --- | --- | --- | --- |
| Handheld two-way radio (VHF/UHF) | About 136–174 MHz and 400–520 MHz | 1–5 W | Frequently the cause of "operator keys the radio and the panel misbehaves" incidents |
| Cellular handset | About 700 MHz–6 GHz | Up to about 0.2–2 W depending on technology | Pulsed modulation (for example, the 217 Hz frame rate in TDMA systems) can demodulate in analog circuits and appear as low-frequency noise |
| Wi-Fi, Bluetooth, other 2.4/5 GHz devices | 2.4 GHz, 5 GHz | Milliwatts to about 1 W | Usually low-risk to wired PLC I/O but may disturb nearby wireless links |
| RFID readers | About 125 kHz, 13.56 MHz, 860–960 MHz | Milliwatts to several watts | Strong near fields close to the antenna |
| Broadcast transmitters (AM, FM, TV) | About 0.5 MHz–900 MHz | Kilowatts and above | Matters near a transmitter site |
| Radar | GHz range | High peak pulsed power | Pulsed energy can cause upsets near airports and ports |
| Industrial RF heaters and induction heating | kHz–MHz, including ISM bands such as 13.56 and 27.12 MHz | Kilowatts | Strong magnetic and electric fields near the work coil and generator |
| Microwave heating | 2.45 GHz | Kilowatts (industrial) | Leakage from poorly maintained systems |

RF energy enters equipment by direct radiation onto the enclosure, cables, and PCB traces, and by conduction as RF current induced on cables. Semiconductor junctions in input stages can rectify (demodulate) the RF, converting it to a DC offset or low-frequency noise inside the passband of the analog circuitry.

---

### Power Distribution Disturbances

| Disturbance | Typical cause | Effect on PLC systems |
| --- | --- | --- |
| Voltage sag or dip | Motor starting, faults on the network, large load switching | CPU or power supply drop-out, I/O reset, drive trips |
| Short interruption | Breaker reclosing, protection operations | Controller restart or hold-up time exceeded |
| Surge or swell | Load rejection, lightning on the supply, capacitor switching | Power supply damage, varistor wear |
| Switching transients | Capacitor bank switching, utility switching, large contactor switching | Oscillatory transients (typically hundreds of Hz to kHz) causing nuisance drive trips and supply stress |
| Harmonics and notching | Rectifiers, VFDs, SCR controllers, SMPS | Heating, mis-timing of zero-crossing detection, increased noise |
| Voltage flicker | Arc furnaces, cycling heavy loads | Lighting flicker, instability in sensitive circuits |
| Frequency deviation | Weak grids, generator operation | Timing errors in line-synchronized circuits |

Distribution disturbances reach the PLC through the supply input, so they are conductive in nature, but the high-frequency components can also couple inductively and capacitively onto adjacent wiring.

---

### Magnetic Field Sources

Strong low-frequency magnetic fields come from:

- Power transformers and reactors, especially at their ends and near the core
- High-current busbars and cables, particularly when the outgoing and return conductors are far apart (a large loop produces a larger external field)
- Induction furnaces and heaters
- Large motors and generators
- Magnetic lifters, electromagnets, and MRI-type equipment
- Wiring with significant unbalanced current

The relevant coupling is inductive, and the field falls off with distance. Typical victims are devices that sense low-level or magnetic quantities: thermocouples, LVDTs and resolvers, Hall sensors, and magnetic encoders, as well as large wiring loops in control cabinets.

Power-frequency magnetic immunity of equipment is tested to IEC 61000-4-8, with field strengths commonly 30 A/m or 100 A/m (about 38 µT or 126 µT in air).

---

### Sources Internal to the Cabinet and Machine

Interference does not only come from outside the enclosure. Within a PLC panel:

- Power supplies, DC-DC converters, and drives in the same cabinet.
- Relay and contactor coils switching next to I/O terminals.
- PLC backplane and CPU clocks, memory buses, and communication transceivers, which emit at harmonics of their clock frequencies. Emission limits for the PLC itself are covered by industrial emission standards.
- Brushed DC motors, fans, and solenoids, where commutator arcing creates broadband noise.
- Industrial Ethernet and fieldbus signals on long cables, which can radiate if the shielding or bonding is poor.
- Fluorescent ballasts, dimmers, and LED drivers in cabinet lighting.

Proximity matters: near-field coupling falls off steeply with distance, so a mixed layout of power and signal components in one wiring duct can be enough to cause problems.

---

### Ground Potential Differences and Ground Loops

A difference in potential between two earth points is not an emission source in itself, but it behaves as one for the victim. It arises from:

- Return currents of drives and welders flowing through building steel and cable shields
- Leakage and fault currents
- Lightning and surge currents in the earthing system
- Different earthing systems at separated buildings or machines

When a cable's shield or signal reference is connected to ground at two points, this potential difference drives a loop current through the cable. That current is a conductive-coupling noise source, typically appearing as hum or offset at the mains frequency and its harmonics.

---

### Summary of Source Characteristics

| Source | Typical spectrum | Waveform | Dominant coupling | Typical PLC victims |
| --- | --- | --- | --- | --- |
| VFD and servo drive | kHz to tens of MHz | Periodic, fast edges | Capacitive, common-mode conduction, radiated from motor cable | Analog I/O, encoders, fieldbus |
| Contactors, relays, solenoids | About 100 kHz to hundreds of MHz | Repetitive bursts | Conductive, capacitive, inductive | Digital inputs, counters, CPU |
| Arc welding | Broadband, kHz to GHz | Continuous and impulsive | Radiated, conducted through mains and ground | Nearly all circuits within range, communications |
| Switch-mode power supply | About 20 kHz to over 100 MHz | Periodic | Conductive, near-field | Analog circuits, adjacent boards |
| RF transmitters | About 100 kHz to GHz | CW or modulated | Radiated, RF current on cables | Analog inputs, communications, HMI |
| ESD | About 1 MHz to 1 GHz | Single fast impulse | Direct injection, near-field | CPU, ports, HMI, I/O |
| Lightning and surge | DC to MHz | High-energy transient | Conductive, inductive, ground potential rise | Field wiring, ports, supply |
| Supply disturbances | 50/60 Hz to a few kHz | Sags, harmonics, notches | Conductive | Power supplies, drives |
| Magnetic fields | 50/60 Hz and harmonics | Low-frequency sinusoidal | Inductive | Thermocouples, resolvers, analog loops |

---

### Susceptible PLC Circuits and Symptoms

| PLC circuit | Why it is susceptible | Typical symptoms |
| --- | --- | --- |
| Analog inputs (4–20 mA, 0–10 V, thermocouple, RTD) | Low-level signals, high gain, long cables acting as antennas | Jitter, offset, drift correlated with drive or welder operation |
| High-speed counter and encoder inputs | Respond to short pulses, so fast transients look like valid edges | False or lost counts, position errors |
| Digital inputs on long cables | Capacitive coupling to adjacent cables raises the input voltage | Phantom ON states, flicker |
| Serial and fieldbus communications | Edge-sensitive receivers, shared ground reference | CRC errors, retries, intermittent node dropouts |
| Industrial Ethernet | Robust, but shield and bonding failures expose it | Link flaps, packet loss |
| Power supply and CPU | Brownouts, EFT and surge on supply | Resets, watchdog faults, program or memory corruption |
| Output modules | Inductive loads can feed transients back | Module damage, output chatter |
| HMI and touchscreens | Exposed to operator ESD and RF | Ghost touches, freezes, resets |

**Key Points**

- Many EMI problems are intermittent and correlate with a machine event, a person's action, or the weather.
- The same source can disturb different circuits by different mechanisms.
- A fault that disappears when a suspect device is turned off is strong, though not conclusive, evidence of EMI.

---

### Standards and Immunity Test Mapping

Immunity standards reproduce the main sources in the laboratory:

| Source | Test standard | Test description |
| --- | --- | --- |
| ESD | IEC 61000-4-2 | Contact and air discharge using the human-body model |
| Radiated RF | IEC 61000-4-3 | Field of 80 MHz–1 GHz (extended in newer editions), amplitude-modulated; typical levels 3 V/m or 10 V/m |
| Electrical fast transients | IEC 61000-4-4 | 5/50 ns pulses in repeated bursts on power and signal lines |
| Surge | IEC 61000-4-5 | 1.2/50 µs voltage and 8/20 µs current combination wave |
| Conducted RF | IEC 61000-4-6 | 150 kHz–80 MHz injected on cables, amplitude-modulated; typical levels 3 V or 10 V |
| Power-frequency magnetic field | IEC 61000-4-8 | Continuous and short-duration fields, commonly 30 A/m or 100 A/m |
| Voltage dips and interruptions | IEC 61000-4-11 | Supply sags and short interruptions |

Product and installation standards that apply these tests and set emission limits include:

- **IEC 61131-2:** programmable controller equipment requirements and tests, including immunity
- **EN 61000-6-2 and EN 61000-6-4:** generic immunity and emission standards for industrial environments
- **CISPR 11:** emission limits for industrial, scientific, and medical equipment
- **IEC 61800-3:** EMC requirements for adjustable-speed drives, with environment and category classes (C1–C4)
- **IEC 61000-5-2:** installation and mitigation guidelines for earthing and cabling

Test levels differ by port type, equipment class, and standard edition. Confirm against the product datasheet and the edition applicable to your installation.

---

### Identifying and Locating Sources

```mermaid
flowchart TD
    A["Intermittent PLC fault"] --> B{"Correlates with a machine event?"}
    B -->|"Yes"| C["Identify event: drive start, contactor, weld, motor"]
    B -->|"No"| D{"Correlates with time, weather, or operator?"}
    D -->|"Storms"| E["Suspect lightning-induced surge or ground potential rise"]
    D -->|"Operator contact or low humidity"| F["Suspect ESD"]
    D -->|"Radio use or nearby transmitter"| G["Suspect RF field"]
    D -->|"None found"| H["Log power quality and I/O data over time"]
    C --> I["Reproduce by cycling suspect source"]
    E --> I
    F --> I
    G --> I
    H --> I
    I --> J["Measure at victim input and at source"]
    J --> K["Apply mitigation to source, path, or victim"]
    K --> L["Re-test under same conditions"]
```

**Common measurement tools:**

- **Oscilloscope** with suitable bandwidth (commonly 100 MHz or more for fast transients) and a short ground lead, to view noise at I/O terminals and supply rails.
- **High-frequency current probe** around cables or shields to measure common-mode and ground-loop currents.
- **Near-field probes** (electric and magnetic) with a spectrum analyzer to locate emitting components or cables.
- **Spectrum analyzer or EMI receiver** to identify frequencies and match them to suspect sources.
- **Power quality analyzer** to log sags, swells, transients, and harmonics.
- **RF field-strength meter** to check ambient fields near antennas and transmitters.
- **PLC diagnostic data** such as raw analog values, CRC counters, and fault logs, time-aligned with events.

Safety notes: use probes and instruments rated for the voltage category of the installation, follow lockout and arc-flash procedures, and do not open energized panels without authorization and appropriate protective equipment.

---

### Mitigation Overview

| Source | At the source | In the path | At the victim |
| --- | --- | --- | --- |
| VFD and servo | Output filters (dV/dt, sine), shorter motor cable, lower carrier frequency where acceptable | Shielded symmetrical motor cable, separation from signal cables | Filtered, balanced, shielded signal inputs |
| Inductive loads | Coil and contact suppressors | Separate wiring routes for switched loads | Input filtering, software debounce |
| Welders | Proper return-lead routing, filtering at the welder | Separate supply and ground routing, physical distance | Shielded and filtered I/O, isolated inputs |
| RF transmitters | Operating policy (keep-out distances) | Enclosure with metal shielding and filtered entries | RF filtering on I/O, shielded cables |
| ESD | Humidity and flooring control, grounding of personnel and equipment | Bonded metal enclosures, covered ports | Port protection devices |
| Surge and lightning | Supply-side surge protection | Bonding and equipotential practices, shielded and routed cables | Protection devices at I/O and supply |
| Supply disturbances | Line reactors, filters | Dedicated feeders for sensitive loads | Adequate hold-up time, UPS |

Detailed mitigation methods such as shielding, grounding, filtering, and segregation each have their own design rules and should be applied together with these source considerations.

---

**Conclusion**

EMI in PLC systems comes from a limited set of recurring sources: power electronics such as drives and switching supplies, inductive load switching, welding and arc equipment, radio-frequency transmitters, electrostatic discharge, lightning and surge events, supply disturbances, low-frequency magnetic fields, and ground potential differences. Each has a characteristic spectrum, waveform, and dominant coupling path, which determines which PLC circuits suffer and what symptoms appear. Recognizing these signatures lets an engineer correlate faults with their causes, locate sources methodically, and select mitigation at the source, in the path, or at the victim.

**Related Topics**

- Coupling mechanisms and common-mode to differential-mode conversion
- Shielding and shield termination
- Grounding and equipotential bonding in control cabinets
- Cable segregation, routing, and separation distances
- EMI filters, ferrites, and line reactors
- Surge protection devices and transient suppression
- VFD installation practice and motor cable selection
- Ground loops and galvanic isolation for analog I/O
- EMC standards and immunity testing for industrial equipment
- Power quality monitoring and troubleshooting