## Servo Drive Architecture and Power Stages


### Overview

A **servo drive** (also called a servo amplifier, servo inverter, or servo controller) is a power converter with an embedded real-time controller. It regulates the torque, speed, and position of a servo motor. For a **permanent magnet synchronous motor (PMSM)** it usually implements **field-oriented control (FOC)**, in which the three measured stator currents are transformed into a rotor-aligned $d$-$q$ frame. In that frame the torque-producing current $i_q$ and the flux-producing current $i_d$ are regulated independently as DC quantities. The drive converts the controller's voltage command into switched three-phase voltages through a pulse-width-modulated inverter.

A servo drive combines three engineering domains:

- **Power conversion**: rectification, energy storage, regeneration handling, and the switching inverter.
- **Real-time control**: nested current, velocity, and position loops with deterministic timing, plus sensing and feedback processing.
- **Interfaces and safety**: fieldbus communication, protection, functional safety, and EMC.

Key datasheet quantities define the architecture:

| Quantity | Meaning | Typical consideration |
| --- | --- | --- |
| Continuous current $I_{cont}$ | Thermally sustainable RMS output current | Set by device losses and heat sink |
| Peak current $I_{peak}$ | Short-duration overload current | Commonly 2 to 3 times $I_{cont}$ for seconds [Unverified: vendor-specific] |
| DC bus voltage $V_{dc}$ | Voltage across the DC link | Sets voltage class and device ratings |
| Switching frequency $f_{sw}$ | PWM carrier frequency | Trades ripple and bandwidth against losses |
| Control-loop rates | Current, velocity, position update rates | Limit achievable bandwidth |
| Regeneration capacity | Power the drive can absorb or return | Brake resistor, bus capacitance, or grid return |

---

### Functional Architecture

A modern servo drive separates a **power path** (energy flow from supply to motor), a **signal path** (sensing, control, feedback), and a **safety path** (hardware that can remove torque independently of firmware).

(svg_diagram) Functional block diagram:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" width="900" height="420" font-family="sans-serif" font-size="12">
<rect width="900" height="420" fill="white" />
<text x="450" y="24" text-anchor="middle" font-size="15" font-weight="bold">Servo Drive Functional Architecture (svg_diagram)</text>
<rect x="10" y="60" width="90" height="60" fill="#fff4e0" stroke="#b9770e" stroke-width="1.5" />
<text x="55" y="86" text-anchor="middle">AC mains</text>
<text x="55" y="102" text-anchor="middle">1~ or 3~</text>
<rect x="125" y="60" width="110" height="60" fill="#fff4e0" stroke="#b9770e" stroke-width="1.5" />
<text x="180" y="86" text-anchor="middle">EMI filter,</text>
<text x="180" y="102" text-anchor="middle">line reactor</text>
<rect x="260" y="60" width="110" height="60" fill="#fff4e0" stroke="#b9770e" stroke-width="1.5" />
<text x="315" y="86" text-anchor="middle">Rectifier +</text>
<text x="315" y="102" text-anchor="middle">precharge</text>
<rect x="395" y="60" width="110" height="60" fill="#fff4e0" stroke="#b9770e" stroke-width="1.5" />
<text x="450" y="86" text-anchor="middle">DC link</text>
<text x="450" y="102" text-anchor="middle">capacitors</text>
<rect x="530" y="60" width="120" height="60" fill="#fff4e0" stroke="#b9770e" stroke-width="1.5" />
<text x="590" y="86" text-anchor="middle">3-phase</text>
<text x="590" y="102" text-anchor="middle">inverter</text>
<rect x="690" y="60" width="120" height="60" fill="#e8f6ec" stroke="#1e8449" stroke-width="1.5" />
<text x="750" y="86" text-anchor="middle">Motor</text>
<text x="750" y="102" text-anchor="middle">+ encoder</text>
<line x1="100" y1="90" x2="125" y2="90" stroke="#333" stroke-width="1.5" marker-end="url(#arrA)" />
<line x1="235" y1="90" x2="260" y2="90" stroke="#333" stroke-width="1.5" marker-end="url(#arrA)" />
<line x1="370" y1="90" x2="395" y2="90" stroke="#333" stroke-width="1.5" marker-end="url(#arrA)" />
<line x1="505" y1="90" x2="530" y2="90" stroke="#333" stroke-width="1.5" marker-end="url(#arrA)" />
<line x1="650" y1="90" x2="690" y2="90" stroke="#333" stroke-width="1.5" marker-end="url(#arrA)" />
<rect x="20" y="160" width="150" height="45" fill="#fdecea" stroke="#c0392b" stroke-width="1.5" />
<text x="95" y="178" text-anchor="middle">STO inputs</text>
<text x="95" y="194" text-anchor="middle">(dual channel)</text>
<rect x="395" y="160" width="110" height="45" fill="#fff4e0" stroke="#b9770e" stroke-width="1.5" />
<text x="450" y="178" text-anchor="middle">Brake chopper</text>
<text x="450" y="194" text-anchor="middle">+ resistor</text>
<rect x="530" y="160" width="120" height="45" fill="#eef3ff" stroke="#1f4e9c" stroke-width="1.5" />
<text x="590" y="178" text-anchor="middle">Isolated gate</text>
<text x="590" y="194" text-anchor="middle">drivers</text>
<rect x="665" y="160" width="150" height="45" fill="#eef3ff" stroke="#1f4e9c" stroke-width="1.5" />
<text x="740" y="178" text-anchor="middle">Current sensing</text>
<text x="740" y="194" text-anchor="middle">(shunt, Hall, isolated)</text>
<line x1="450" y1="120" x2="450" y2="160" stroke="#333" stroke-width="1.5" marker-end="url(#arrA)" />
<line x1="560" y1="160" x2="560" y2="120" stroke="#333" stroke-width="1.5" marker-end="url(#arrA)" />
<polyline points="95,160 95,140 610,140 610,160" fill="none" stroke="#c0392b" stroke-width="1.5" marker-end="url(#arrA)" />
<line x1="670" y1="90" x2="670" y2="160" stroke="#333" stroke-width="1.2" stroke-dasharray="4,3" />
<rect x="300" y="250" width="340" height="70" fill="#eef3ff" stroke="#1f4e9c" stroke-width="1.5" />
<text x="470" y="272" text-anchor="middle">Control: MCU / DSP / FPGA</text>
<text x="470" y="289" text-anchor="middle" font-size="11">current, velocity, position loops</text>
<text x="470" y="306" text-anchor="middle" font-size="11">PWM generation, protection logic</text>
<line x1="590" y1="250" x2="590" y2="205" stroke="#333" stroke-width="1.5" marker-end="url(#arrA)" />
<line x1="450" y1="250" x2="450" y2="205" stroke="#333" stroke-width="1.5" marker-end="url(#arrA)" />
<polyline points="740,205 740,285 640,285" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#arrA)" />
<rect x="20" y="250" width="150" height="50" fill="#eef3ff" stroke="#1f4e9c" stroke-width="1.5" />
<text x="95" y="272" text-anchor="middle">Fieldbus</text>
<text x="95" y="288" text-anchor="middle" font-size="11">(EtherCAT, CAN, etc.)</text>
<line x1="170" y1="275" x2="300" y2="275" stroke="#333" stroke-width="1.5" marker-start="url(#arrA)" marker-end="url(#arrA)" />
<rect x="20" y="330" width="170" height="45" fill="#fff4e0" stroke="#b9770e" stroke-width="1.5" />
<text x="105" y="348" text-anchor="middle">Aux supply</text>
<text x="105" y="364" text-anchor="middle" font-size="11">24 V logic, isolated SMPS</text>
<polyline points="190,352 250,352 250,300 300,300" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#arrA)" />
<rect x="560" y="355" width="270" height="40" fill="#e8f6ec" stroke="#1e8449" stroke-width="1.5" />
<text x="695" y="372" text-anchor="middle">Feedback interface</text>
<text x="695" y="387" text-anchor="middle" font-size="11">(encoder, resolver)</text>
<polyline points="560,375 500,375 500,320" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#arrA)" />
<polyline points="810,90 860,90 860,375 830,375" fill="none" stroke="#333" stroke-width="1.5" marker-end="url(#arrA)" />
</svg>

| Subsystem | Function | Typical implementation |
| --- | --- | --- |
| Line interface | Surge, EMI, and harmonic control | EMI filter, line reactor or DC choke |
| Rectifier and precharge | AC to DC conversion, inrush limiting | Diode bridge, NTC or resistor with bypass relay |
| DC link | Energy buffer, ripple absorption | Electrolytic and film capacitors, bleeder resistors |
| Brake chopper | Dissipates regenerated energy | IGBT or MOSFET switch plus external resistor |
| Inverter | Synthesizes three-phase PWM voltages | Six switches in three half-bridges |
| Gate drivers | Level shifting, isolation, switching control | Isolated driver ICs with desaturation protection |
| Sensing | Phase currents, bus voltage, temperatures | Shunts, Hall sensors, isolated delta-sigma modulators, NTCs |
| Controller | Loops, PWM, state machine, protection | MCU with FPU, DSP, or FPGA/SoC |
| Feedback interface | Rotor position and speed | Incremental, absolute serial, sin/cos, resolver |
| Communication | Setpoints, status, parameterization | EtherCAT, CANopen, PROFINET, and similar |
| Safety circuits | Remove torque independent of firmware | STO channels acting on gate-drive power or enable |
| Auxiliary power | Logic and gate-drive supplies | Isolated flyback converters |

---

### Supply Topologies and Voltage Classes

The supply determines the DC bus voltage, the power devices, and the insulation design.

| Supply | Ideal DC bus | Power devices | Typical use |
| --- | --- | --- | --- |
| 1-phase 100–240 V AC | about 140–340 V | 600/650 V IGBT, superjunction MOSFET, GaN | Small servos, desktop automation |
| 3-phase 200–240 V AC | about 280–340 V | 600/650 V IGBT or SiC | Compact industrial servos |
| 3-phase 380–480 V AC | about 540–680 V | 1200 V IGBT or SiC | Industrial arms, machine tools |
| 3-phase 690 V AC | about 975 V | 1700 V IGBT or SiC | Heavy industry |
| DC 24–96 V | 24–96 V (battery or PSU) | 40–150 V MOSFET, GaN | Mobile robots, cobot joints, legged robots |
| Common DC bus | As above, shared | As above | Multi-axis machines |

**Key Points**

- The ideal no-load DC bus of a diode rectifier is $V_{dc} \approx \sqrt{2}\,V_{in,rms}$, where $V_{in,rms}$ is the RMS voltage across the rectifier input terminals (line-to-line for three-phase). A 400 V three-phase supply gives about 566 V, and a 230 V single-phase supply gives about 325 V.
- Mains tolerance (commonly +10%) and regeneration raise the bus above the ideal value. Device voltage ratings must cover the **overvoltage trip level**, plus switching overshoot, with margin. A 1200 V device on a 400 V-class drive is typical, with trip levels often near 800 V [Unverified: product-specific].
- In low-voltage drives, a rule of thumb is a device rating at least 1.5 times the maximum bus voltage including regeneration and overshoot [Inference: rule of thumb].

---

### Front End: Rectification, Precharge, and Line Interface

#### Diode Rectifier

A three-phase diode bridge produces a DC bus with ripple at six times the line frequency (300 Hz on 50 Hz mains), while a single-phase bridge produces ripple at twice the line frequency. A diode front end is simple, robust, and inexpensive, but power flow is **unidirectional**: energy returned by the motor cannot go back to the grid.

#### Inrush Limiting (Precharge)

An uncharged DC link looks like a short circuit when mains is applied. Two common solutions:

- **NTC thermistor** in series with the supply: simple, but it has a thermal recovery time and dissipates continuously unless bypassed.
- **Precharge resistor with bypass relay or contactor**: the resistor limits current while the capacitors charge. A relay then shorts the resistor once the bus voltage reaches a threshold, and the controller monitors the bus voltage and flags a timeout fault.

Charging a capacitor $C$ to voltage $V$ through a resistor $R$ from a voltage step dissipates energy in the resistor of approximately:

$$E_R \approx \frac{1}{2}\,C\,V^{2}$$

This is independent of $R$, which only sets the time constant $\tau = RC$ and the initial current $V/R$. The resistor must be rated for this pulse energy and for repeated power cycling.

#### Reactors, Filters, and Harmonics

- A **line reactor** (AC side) or **DC choke** reduces current harmonics, limits rectifier surge current, and extends capacitor life by lowering ripple current.
- An **EMI filter** attenuates conducted emissions on the mains. Its Y-capacitors contribute **earth leakage current**, which affects residual-current-device selection and protective-earth requirements (verify against IEC 61800-5-1 and local rules).
- An **active front end (AFE)** replaces the diode bridge with a controlled IGBT bridge and an LCL filter. It enables bidirectional power flow, near-unity power factor, and low harmonic distortion, and it can regulate the bus voltage above the diode-rectified level. Cost and complexity are higher.

---

### DC Link

The DC link is the energy reservoir between the front end and the inverter. Its functions are:

1. Buffering the pulsating rectifier output into a stiff voltage.
2. Supplying the high-frequency pulsed current drawn by the inverter, which requires low-inductance film or ceramic capacitors close to the switches.
3. Storing regenerated energy until it is dissipated or returned.
4. Providing short-term hold-up during brief mains dips.

#### Sizing Relations

Energy stored between two voltages:

$$E = \frac{1}{2}\,C\,\left(V_{2}^{2} - V_{1}^{2}\right)$$

Hold-up capacitance for load power $P$ over time $t_{hold}$, from $V_{dc}$ down to a minimum usable $V_{min}$:

$$C = \frac{2\,P\,t_{hold}}{V_{dc}^{2} - V_{min}^{2}}$$

Approximate peak-to-peak ripple for a single-phase full-wave rectifier supplying power $P$ (first-order estimate) [Inference]:

$$\Delta V_{pp} \approx \frac{P}{V_{dc}}\cdot\frac{1}{2\,f_{line}\,C}$$

The RMS ripple current the inverter draws from the link, for space-vector modulation with a balanced sinusoidal load, is approximately:

$$I_{C,rms} \approx I_{\phi,rms}\sqrt{2M\left[\frac{\sqrt{3}}{4\pi} + \cos^{2}\varphi\left(\frac{\sqrt{3}}{\pi} - \frac{9M}{16}\right)\right]}$$

Here $I_{\phi,rms}$ is the RMS phase current, $M$ is the modulation index (peak phase voltage divided by $V_{dc}/2$), and $\varphi$ is the load power-factor angle. The expression assumes ideal switching and should be cross-checked against the capacitor's rated ripple current. For $M=0.9$, $\cos\varphi=0.9$, and $I_{\phi,rms}=20$ A it gives about 11 A.

**Key Points**

- Aluminum electrolytic capacitor life depends strongly on temperature, and a common rule of thumb is that life halves for each 10 K rise in core temperature [Unverified: datasheet-specific]. Ripple current self-heating therefore matters.
- Film capacitors tolerate higher ripple current and have lower ESL, so many designs combine electrolytic bulk capacitance with film or ceramic capacitors adjacent to the switches.
- **Stored energy is hazardous after power-off.** Bleeder resistors discharge the link, and the discharge time is $t = RC\ln(V_0/V_{safe})$. Drives carry warning labels and wait-time requirements.

**Example**

For $C = 470\ \mu$F, a 47 Ω precharge resistor, and a 400 V mains supply ($V_{dc} \approx 565.7$ V):

- Precharge energy in the resistor: $E_R \approx 0.5 \times 470\times10^{-6} \times 565.7^{2} \approx 75$ J.
- Time constant: $\tau = 47 \times 470\times10^{-6} \approx 22$ ms, with an initial current of about 12 A.
- With a 100 kΩ bleeder, $\tau = 47$ s. Discharging to 50 V takes $47\ln(565.7/50) \approx 114$ s, and the bleeder dissipates about 3.2 W at full bus voltage.

---

### Regeneration and Braking

When the motor is driven by its load, such as during deceleration of inertia, lowering a vertical load, or back-driving, power flows from the motor to the DC link. A diode front end cannot return it, so the bus voltage rises. The energy sources are:

- Kinetic energy of rotating inertia: $E_k = \tfrac{1}{2}J\omega^{2}$.
- Potential energy of lowered masses: $E_p = m g\,\Delta h$.
- Continuous back-driving, such as a vertical axis lowered at constant speed or a tension-controlled winder.

| Strategy | Principle | Notes |
| --- | --- | --- |
| Bus capacitance | Absorb energy by voltage rise | Limited by voltage ceiling, only helps for small energies |
| Brake chopper + resistor | Switch a resistor across the bus above a threshold | Most common, dissipates energy as heat |
| Shared DC bus | One axis's regeneration powers another's motoring | Reduces both dissipation and grid draw |
| Active front end | Return energy to the grid | Best efficiency for frequent, large regeneration |
| Energy storage (supercapacitor, battery) | Store energy for reuse | Used in mobile robots and DC-supplied systems |

#### Brake Chopper and Resistor

The chopper switches on at a threshold $V_{on}$ and off at a lower hysteresis level. The resistor must satisfy three limits:

- **Resistance**: to absorb peak power $P_{pk}$ at $V_{on}$, choose $R \le V_{on}^{2}/P_{pk}$, and also respect the chopper switch's maximum current.
- **Pulse energy** rating: it must cover the energy of the worst-case single stop that exceeds what the capacitors absorb.
- **Average power** rating: the pulse energy divided by the cycle period, or $m g v$ for a continuously lowered vertical load.

Protection of the braking circuit should include a resistor thermal switch, detection of a chopper stuck in the on state, and detection of an open resistor.

**Low-voltage caution.** On a DC-supplied drive (for example 48 V), the source may be unable to absorb regenerated energy (a battery at full charge, or a bench supply or switching converter without sinking capability). The bus voltage then rises quickly, so such systems use bus clamping with a dump resistor, larger capacitance, or a storage element, and they specify a regeneration limit.

**Example**

A 3,000 rpm axis with total inertia $J = 0.02$ kg·m² stops in 0.2 s on a 400 V-class drive with a 470 μF link:

- Kinetic energy: $\tfrac{1}{2}(0.02)(314.16)^{2} \approx 987$ J. Assuming 85% conversion efficiency, about 839 J returns to the bus.
- The link can absorb $\tfrac{1}{2}(470\times10^{-6})(780^{2} - 565.7^{2}) \approx 68$ J when allowed to rise to 780 V.
- The resistor must handle about 771 J. Peak regenerated power is about $839/0.2 \approx 4.2$ kW.
- With $V_{on} = 750$ V, $R \le 750^{2}/4195 \approx 134\ \Omega$. A 130 Ω resistor gives about 4.3 kW peak. At one such stop every 5 s the average power is about $771/5 \approx 154$ W, so the continuous rating must exceed that with margin.

---

### Inverter Power Stage

#### Topology

The standard servo inverter is a **two-level, three-phase voltage-source inverter (VSI)**: three half-bridge legs, each with a high-side and a low-side switch with an antiparallel diode, connected to the DC link. Each leg's midpoint drives one motor phase. The brake chopper leg shares the same rails.

(svg_diagram) Inverter power stage:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="760" height="380" font-family="sans-serif" font-size="12">
<rect width="760" height="380" fill="white" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold">Inverter Power Stage with DC Link and Brake Chopper (svg_diagram)</text>
<text x="380" y="50" text-anchor="middle" font-size="11" fill="#444">Phase currents are sensed by shunts or Hall / isolated modulators (not drawn)</text>
<line x1="60" y1="70" x2="660" y2="70" stroke="#c0392b" stroke-width="3" />
<line x1="60" y1="300" x2="660" y2="300" stroke="#1f4e9c" stroke-width="3" />
<text x="668" y="74" fill="#c0392b">DC+</text>
<text x="668" y="304" fill="#1f4e9c">DC−</text>
<line x1="80" y1="70" x2="80" y2="150" stroke="#333" stroke-width="2" />
<line x1="62" y1="150" x2="98" y2="150" stroke="#333" stroke-width="3" />
<line x1="62" y1="162" x2="98" y2="162" stroke="#333" stroke-width="3" />
<line x1="80" y1="162" x2="80" y2="300" stroke="#333" stroke-width="2" />
<text x="80" y="190" text-anchor="middle" font-size="11">DC link</text>
<text x="80" y="204" text-anchor="middle" font-size="11">capacitors</text>
<line x1="190" y1="70" x2="190" y2="90" stroke="#333" stroke-width="2" />
<rect x="175" y="90" width="30" height="50" fill="#fff4e0" stroke="#b9770e" stroke-width="1.5" />
<text x="190" y="120" text-anchor="middle">Rb</text>
<line x1="190" y1="140" x2="190" y2="230" stroke="#333" stroke-width="2" />
<rect x="175" y="230" width="30" height="50" fill="#eef3ff" stroke="#1f4e9c" stroke-width="1.5" />
<text x="190" y="260" text-anchor="middle">Tb</text>
<line x1="190" y1="280" x2="190" y2="300" stroke="#333" stroke-width="2" />
<text x="190" y="322" text-anchor="middle" font-size="11">Brake chopper</text>
<line x1="330" y1="70" x2="330" y2="90" stroke="#333" stroke-width="2" />
<rect x="306" y="90" width="48" height="50" fill="#eef3ff" stroke="#1f4e9c" stroke-width="1.5" />
<text x="330" y="120" text-anchor="middle" font-size="11">Q1/D1</text>
<line x1="330" y1="140" x2="330" y2="230" stroke="#333" stroke-width="2" />
<circle cx="330" cy="185" r="4" fill="#333" />
<line x1="330" y1="185" x2="380" y2="185" stroke="#333" stroke-width="2" />
<circle cx="392" cy="185" r="12" fill="white" stroke="#333" stroke-width="1.5" />
<text x="392" y="189" text-anchor="middle">U</text>
<rect x="306" y="230" width="48" height="50" fill="#eef3ff" stroke="#1f4e9c" stroke-width="1.5" />
<text x="330" y="260" text-anchor="middle" font-size="11">Q4/D4</text>
<line x1="330" y1="280" x2="330" y2="300" stroke="#333" stroke-width="2" />
<line x1="460" y1="70" x2="460" y2="90" stroke="#333" stroke-width="2" />
<rect x="436" y="90" width="48" height="50" fill="#eef3ff" stroke="#1f4e9c" stroke-width="1.5" />
<text x="460" y="120" text-anchor="middle" font-size="11">Q3/D3</text>
<line x1="460" y1="140" x2="460" y2="230" stroke="#333" stroke-width="2" />
<circle cx="460" cy="185" r="4" fill="#333" />
<line x1="460" y1="185" x2="510" y2="185" stroke="#333" stroke-width="2" />
<circle cx="522" cy="185" r="12" fill="white" stroke="#333" stroke-width="1.5" />
<text x="522" y="189" text-anchor="middle">V</text>
<rect x="436" y="230" width="48" height="50" fill="#eef3ff" stroke="#1f4e9c" stroke-width="1.5" />
<text x="460" y="260" text-anchor="middle" font-size="11">Q6/D6</text>
<line x1="460" y1="280" x2="460" y2="300" stroke="#333" stroke-width="2" />
<line x1="590" y1="70" x2="590" y2="90" stroke="#333" stroke-width="2" />
<rect x="566" y="90" width="48" height="50" fill="#eef3ff" stroke="#1f4e9c" stroke-width="1.5" />
<text x="590" y="120" text-anchor="middle" font-size="11">Q5/D5</text>
<line x1="590" y1="140" x2="590" y2="230" stroke="#333" stroke-width="2" />
<circle cx="590" cy="185" r="4" fill="#333" />
<line x1="590" y1="185" x2="640" y2="185" stroke="#333" stroke-width="2" />
<circle cx="652" cy="185" r="12" fill="white" stroke="#333" stroke-width="1.5" />
<text x="652" y="189" text-anchor="middle">W</text>
<rect x="566" y="230" width="48" height="50" fill="#eef3ff" stroke="#1f4e9c" stroke-width="1.5" />
<text x="590" y="260" text-anchor="middle" font-size="11">Q2/D2</text>
<line x1="590" y1="280" x2="590" y2="300" stroke="#333" stroke-width="2" />
<text x="460" y="322" text-anchor="middle" font-size="11">Three-phase voltage-source inverter legs</text>
<rect x="300" y="335" width="360" height="30" fill="#eef3ff" stroke="#1f4e9c" stroke-width="1.5" />
<text x="480" y="354" text-anchor="middle" font-size="11">Isolated gate drivers: dead time, desaturation, UVLO, STO gating</text>
</svg>

#### Switching Device Technologies

| Device | Typical voltage | Typical $f_{sw}$ | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| Si MOSFET | up to about 200 V (superjunction to 650 V) | 20–100 kHz | Low $R_{DS(on)}$ at low voltage, fast | Body-diode recovery, conduction loss rises at high voltage |
| Si IGBT | 600–1700 V | 4–20 kHz | Robust, high current, short-circuit capable | Tail current limits switching speed, fixed $V_{CE(sat)}$ drop |
| SiC MOSFET | 650–1700 V | 16–100+ kHz | Low switching loss, high temperature capability | High dv/dt, tighter gate-drive and short-circuit constraints |
| GaN HEMT | 100–650 V | 50–500 kHz | Very low switching loss, compact | Tight gate-voltage tolerance, layout-critical |

The figures are typical ranges and vary with the product. Faster devices (SiC, GaN) reduce switching loss and allow smaller magnetics and filters, but produce higher dv/dt and di/dt, so EMC, motor insulation stress, and layout become harder.

#### Modulation and Voltage Utilization

- **Sinusoidal PWM (SPWM)** compares sinusoidal references with a triangular carrier. The linear range ends at $M = 1$, where $M$ is the peak phase-voltage reference divided by $V_{dc}/2$.
- **Space-vector PWM (SVPWM)**, or equivalent common-mode injection (the min-max method), extends the linear range to $M = 2/\sqrt{3} \approx 1.155$. The maximum peak phase voltage and the maximum line-to-line RMS voltage are:

$$V_{ph,pk,max} = \frac{V_{dc}}{\sqrt{3}}, \qquad V_{LL,rms,max} = \frac{V_{dc}}{\sqrt{2}}$$

A 565.7 V bus therefore supports 400 V line-to-line RMS at the motor.

- **Discontinuous PWM (DPWM)** clamps one phase to a rail for part of each cycle. It reduces the number of switching events, and so switching loss, but increases current ripple and harmonic content [Unverified: savings depend on power factor and modulation strategy].

#### Dead Time and Its Distortion

To prevent **shoot-through** (both switches of a leg conducting), a blanking interval $t_{dead}$ is inserted between turning one switch off and the other on. It must exceed the worst-case turn-off delay minus the best-case turn-on delay, plus driver skew:

$$t_{dead} \ge t_{d(off),max} - t_{d(on),min} + t_{skew}$$

During dead time the current freewheels through a diode, so the output voltage depends on the **sign of the phase current**. To first order the average voltage error per leg is:

$$\Delta V \approx V_{dc}\,t_{dead}\,f_{sw}\,\mathrm{sgn}(i)$$

The resulting distortion produces 5th and 7th harmonic phase currents, which appear as 6th-harmonic torque ripple in the $d$-$q$ frame, and it becomes most visible at low speed and low voltage. Drives add **dead-time compensation** feedforward, with a smoothed sign function near current zero-crossings to avoid chatter.

**Example**

With $V_{dc} = 565.7$ V, $t_{dead} = 1\ \mu$s, and $f_{sw} = 20$ kHz, $\Delta V \approx 565.7 \times 10^{-6} \times 20{,}000 \approx 11.3$ V per leg. At low speed, where the commanded voltage may be only a few tens of volts, this is a major distortion source.

#### Current Ripple and Switching Frequency

A first-order estimate of the worst-case peak-to-peak phase-current ripple, with $L$ the effective per-phase inductance, is [Inference: simplification of the three-phase case]:

$$\Delta i_{pp} \approx \frac{V_{dc}}{4\,L\,f_{sw}}$$

For $V_{dc} = 565.7$ V, $L = 5$ mH, and $f_{sw} = 8$ kHz, the ripple is about 3.5 A peak-to-peak. Low-inductance motors (slotless, frameless, high-speed designs) produce much larger ripple at a given $f_{sw}$, which raises RMS current, copper and iron loss, and acoustic noise. Raising $f_{sw}$ reduces ripple, allows higher current-loop bandwidth, and moves acoustic noise above audibility, but it increases switching loss, gate-drive power, and EMI.

#### Device Losses

For sine-triangle PWM with sinusoidal phase current of peak $\hat{I}$, modulation index $m$, and displacement angle $\varphi$, the conduction losses of one transistor and one diode are approximately:

$$P_{cond,T} = \left(\frac{1}{2\pi} + \frac{m\cos\varphi}{8}\right)V_{CE0}\hat{I} + \left(\frac{1}{8} + \frac{m\cos\varphi}{3\pi}\right)r_{CE}\hat{I}^{2}$$



$$P_{cond,D} = \left(\frac{1}{2\pi} - \frac{m\cos\varphi}{8}\right)V_{F0}\hat{I} + \left(\frac{1}{8} - \frac{m\cos\varphi}{3\pi}\right)r_{F}\hat{I}^{2}$$

Switching losses scale with frequency, current, and bus voltage. With datasheet energies $E_{on}+E_{off}$ and $E_{rr}$ measured at reference current $I_{ref}$ and voltage $V_{ref}$, and assuming linear scaling:

$$P_{sw,T} \approx \frac{1}{\pi}\,f_{sw}\,(E_{on}+E_{off})\,\frac{\hat{I}}{I_{ref}}\,\frac{V_{dc}}{V_{ref}}, \qquad P_{rr,D} \approx \frac{1}{\pi}\,f_{sw}\,E_{rr}\,\frac{\hat{I}}{I_{ref}}\,\frac{V_{dc}}{V_{ref}}$$

The formulas are approximate for space-vector modulation, and datasheet energies depend on gate resistance, temperature, and stray inductance. The total inverter loss is six times the loss of one transistor-plus-diode position.

**Example**

A 1200 V IGBT inverter runs from 565.7 V at 8 kHz, $I_{rms} = 20$ A ($\hat{I} = 28.3$ A), $m = 0.9$, $\cos\varphi = 0.9$. Illustrative device data: $V_{CE0} = 1.0$ V, $r_{CE} = 30$ mΩ, $V_{F0} = 1.0$ V, $r_F = 20$ mΩ, $E_{on}+E_{off} = 6$ mJ and $E_{rr} = 1.5$ mJ at 50 A and 600 V.

| Loss component (per position) | Value |
| --- | --- |
| IGBT conduction | about 12.4 W |
| Diode conduction | about 2.3 W |
| IGBT switching | about 8.1 W |
| Diode recovery | about 2.0 W |
| **Total per position** | **about 24.9 W** |

The inverter total is about 149 W. The output power is $3 \times 180 \times 20 \times 0.9 \approx 9.72$ kW (phase RMS voltage $mV_{dc}/(2\sqrt{2}) = 180$ V), so inverter loss is about 1.5% of output.

---

### Gate Drive and Switching Behavior

The gate driver converts a logic-level PWM signal into the gate voltage and current needed to switch the power device quickly and safely, and it provides isolation between control and power circuits.

| Function | Purpose | Implementation notes |
| --- | --- | --- |
| Galvanic isolation | Separate control from high-voltage nodes | Optocoupler, magnetic, or capacitive isolator with reinforced insulation; high common-mode transient immunity (CMTI) is essential |
| Gate voltage levels | Fully enhance, firmly turn off | IGBT commonly about +15 V on and 0 to −8 V off; SiC MOSFET commonly about +15 to +20 V on and 0 to −5 V off; verify against the datasheet |
| Gate resistors ($R_{g,on}$, $R_{g,off}$) | Set di/dt, dv/dt, and overshoot | Separate turn-on and turn-off values are common |
| Miller clamp / negative bias | Prevent parasitic turn-on from dv/dt through $C_{gd}$ | Active clamp or negative off-state voltage |
| Desaturation detection | Detect short circuit by measuring $V_{CE}$ | Comparator with blanking time (a few μs), followed by soft turn-off |
| Under-voltage lockout (UVLO) | Avoid operating with insufficient gate voltage | Disables output below threshold |
| Fault reporting | Inform controller of driver faults | Dedicated fault pin to latch the PWM trip |
| Supply | Isolated gate-drive power | Isolated DC-DC converters, or bootstrap for the high side in low-power or low-voltage designs |

The driver's average power per switch is $P_g = Q_g\,\Delta V_g\,f_{sw}$, where $Q_g$ is total gate charge and $\Delta V_g$ is the gate-voltage swing.

**Bootstrap** supplies are inexpensive and work well when the high-side switch is regularly refreshed (the low side turns on periodically), so they are common in low-voltage drives. Isolated supplies are preferred when the high side may stay on for long periods or at high voltage.

#### Parasitics, Overshoot, and Layout

Stray inductance $L_{\sigma}$ in the commutation loop produces a turn-off voltage overshoot:

$$V_{peak} = V_{dc} + L_{\sigma}\,\frac{di}{dt}$$

For example, $L_{\sigma} = 50$ nH and $di/dt = 2$ kA/μs give 100 V of overshoot. Good practice includes:

- Minimizing the loop formed by the DC-link capacitor, high-side switch, and low-side switch (laminated bus bars or tight PCB layers).
- Placing low-ESL film or ceramic capacitors adjacent to the switches.
- Using RC or RCD snubbers or clamps if overshoot approaches the device rating.
- Using Kelvin-source or emitter connections for the gate-drive return to avoid di/dt feedback into the gate loop.

**Short-circuit withstand.** Si IGBTs are typically specified to withstand a short circuit for several microseconds (often around 10 μs), while SiC MOSFETs typically have shorter withstand times [Unverified: datasheet-specific], so desaturation detection and shutdown must be fast.

---

### Current Sensing and Measurement

Accurate phase-current measurement determines torque accuracy and loop stability.

| Method | Principle | Strengths | Limitations |
| --- | --- | --- | --- |
| Low-side shunt | Voltage across a resistor in the leg's DC− path | Low cost, high bandwidth | Needs minimum on-time to sample, ground-referenced amplifier |
| Inline (phase) shunt with isolated modulator | Shunt in the phase with isolated delta-sigma conversion | Continuous measurement, high accuracy | Isolator cost, digital filter latency |
| Hall-effect (open or closed loop) | Magnetic sensing of conductor current | Isolated, simple | Offset drift, bandwidth and cost |
| DC-link shunt (single-shunt reconstruction) | Reconstruct phase currents from bus current at specific vectors | One sensor | Reconstruction dead zones, limited at low modulation and high duty |

Practical rules:

- **Sample at the carrier peak or valley** of center-aligned PWM, where the instantaneous phase current equals its switching-cycle average and switching noise is lowest.
- With shunts, the sampling window must satisfy a minimum on-time $t_{on,min} \ge t_{dead} + t_{settle} + t_{ADC}$, which constrains the usable duty range at high modulation.
- Only two phases are strictly needed ($i_a + i_b + i_c = 0$), but three provide redundancy and ground-fault detection.
- Measure and subtract ADC offsets at power-up with the PWM off. An uncorrected DC offset in one channel creates torque ripple at the electrical fundamental frequency, and gain mismatch between channels creates ripple at twice the electrical frequency.
- Measure **DC-link voltage** as well, with a resistive divider and isolated amplifier. The controller uses it for duty-cycle normalization (so commanded voltage is independent of bus sag and ripple), over- and under-voltage trips, and brake chopper control.
- Measure heat sink or module temperature (NTC) and motor temperature (PTC, KTY, or other thermistor) for derating and protection.

---

### Control Hardware, Loops, and Timing

#### Control Platforms

| Platform | Strengths | Typical use |
| --- | --- | --- |
| MCU with FPU (for example ARM Cortex-M4/M7) | Cost, flexibility, rich peripherals | Single-axis drives, joint modules |
| DSP for motor control | Optimized control peripherals, fast ADC and PWM coupling | Industrial servo drives |
| FPGA or SoC | Deterministic parallel logic, very high current-loop rates, fast serial-encoder handling | High-performance and multi-axis drives |
| Dedicated motor-control ASIC | Integrated gate drive, sensing, and control | Compact, cost-sensitive actuators |

#### Nested Loop Structure

| Loop | Quantity | Typical update rate | Role |
| --- | --- | --- | --- |
| Current (torque) | $i_d$, $i_q$ | Equal to or twice $f_{sw}$ (about 8–40 kHz) | Torque control, protection, fastest loop |
| Velocity | $\omega_m$ | About 2–10 kHz | Speed regulation |
| Position | $\theta_m$ | About 1–4 kHz | Motion accuracy |

The rates are typical ranges [Unverified: product-dependent]. Each outer loop is usually placed roughly an order of magnitude slower than the loop beneath it, so that the inner loop can be treated as a unity-gain stage.

#### Timing and Delay

With center-aligned PWM and a compare register updated once per period, a typical sequence is: trigger the ADC at the carrier valley, convert, read the samples, run the control computation, then write the new duty cycles to shadow registers that take effect at the next period boundary. The effective loop delay is about:

$$T_d \approx 1.5\,T_s$$

This is one sample period of computation and update latency plus half a period of PWM average (zero-order hold). For a current regulator with plant $1/(Ls+R)$ and a PI controller tuned by pole-zero cancellation ($K_p = \alpha_c L$, $K_i = \alpha_c R$, closed-loop bandwidth $\alpha_c$ in rad/s), the open loop becomes $\frac{\alpha_c}{s}e^{-sT_d}$. The phase margin is:

$$PM \approx 90^{\circ} - \alpha_c T_d \cdot\frac{180^{\circ}}{\pi}$$

A common starting point is to set the current-loop bandwidth to roughly one tenth to one twentieth of the sampling frequency [Inference: rule of thumb]. Dead time, filter delay in the current sensors, and encoder latency add to $T_d$ and reduce achievable bandwidth.

**Example**

With $f_s = 16$ kHz (so $T_d \approx 93.75\ \mu$s), $L = 5$ mH, $R = 0.8\ \Omega$, and a 1 kHz target bandwidth ($\alpha_c = 6283$ rad/s):

- $K_p = \alpha_c L \approx 31.4$ V/A and $K_i = \alpha_c R \approx 5027$ V/(A·s).
- The delay costs $6283 \times 93.75\times10^{-6} \approx 0.589$ rad, or about 34°, leaving a phase margin of about 56°.
- Raising the target bandwidth to 2 kHz at the same sampling rate costs about 68° of delay phase and leaves only about 22° of margin, so 1 kHz is the more sensible choice at 16 kHz.

#### Operating Modes and Feedforward

A drive normally supports torque (current), velocity, and position control, plus cyclic synchronous modes where the fieldbus master supplies setpoints every cycle. Velocity and acceleration feedforward reduce tracking error. For a surface-mounted PMSM with torque constant $K_t$ and total inertia $J_{tot}$, the acceleration feedforward current is $i_q^{ff} = J_{tot}\,\dot{\omega}_{ref}/K_t$. Notch filters suppress mechanical resonances in the velocity loop, and gravity or friction compensation is added for robot joints.

---

### Feedback Interfaces

Rotor position feeds the Park transform and the position loop, so its accuracy, latency, and robustness directly affect torque ripple and bandwidth.

| Sensor / protocol | Output | Notes |
| --- | --- | --- |
| Incremental encoder (A/B/Z) | Quadrature pulses | Needs index or alignment to find the electrical angle |
| Sin/cos 1 V peak-to-peak | Analog sine and cosine | Interpolated in the drive for very high resolution, needs good analog front end |
| Resolver | Analog, excited by a carrier | Robust to heat, shock, and contamination, needs a resolver-to-digital converter |
| Serial absolute (BiSS-C, EnDat 2.2, Tamagawa, Nikon, Hiperface DSL) | Digital absolute position | High resolution, cable compensation and latency matter, some support functional safety |
| Hall sensors | 60° electrical sectors | Coarse, for commutation or start-up |
| Sensorless observer | Estimated from back-EMF or saliency | Weak near standstill, so rarely used for holding or low-speed robot joints |

Design points:

- An absolute encoder still needs a one-time **electrical-angle offset calibration** (rotor flux axis to encoder zero).
- Position-sensor error appears as torque ripple, so interpolation accuracy and cable noise immunity matter.
- Serial-protocol latency and propagation delay should be compensated or included in the loop delay budget.
- Multi-turn absolute operation needs a battery-backed counter or a mechanical multi-turn stage. Safety-rated applications use encoders with redundant channels and diagnostics.
- Velocity from differentiated position is noisy, so use an observer, tracking loop, or time-based (M/T) measurement.

---

### Fieldbus and Drive Profile

#### Communication Options

| Network | Character | Typical cycle times |
| --- | --- | --- |
| EtherCAT | Ethernet-based, on-the-fly frame processing, distributed clocks for synchronization | About 125 μs to a few ms, sub-microsecond synchronization is typical [Unverified: topology- and hardware-dependent] |
| CANopen / CAN-FD | Lower bandwidth, robust, widely used in joint modules | About 1 ms and up |
| PROFINET IRT, SERCOS III, POWERLINK | Industrial real-time Ethernet | Sub-ms to ms |
| Analog ±10 V with pulse/direction | Legacy, no diagnostics | Not network-synchronized |

#### CiA 402 Drive Profile

The CiA 402 profile (standardized in the IEC 61800-7 series) defines a common drive state machine and objects, so a master can control drives from different vendors uniformly. Key objects include the controlword (0x6040), statusword (0x6041), modes of operation (0x6060), target position (0x607A), target velocity (0x60FF), target torque (0x6071), and actual position (0x6064). Common modes are cyclic synchronous position (8), cyclic synchronous velocity (9), and cyclic synchronous torque (10).

```mermaid
flowchart TD
    A["Not ready to switch on"] --> B["Switch on disabled"]
    B -->|"Shutdown (0x06)"| C["Ready to switch on"]
    C -->|"Switch on (0x07)"| D["Switched on"]
    D -->|"Enable operation (0x0F)"| E["Operation enabled"]
    E -->|"Disable operation (0x07)"| D
    D -->|"Shutdown (0x06)"| C
    C -->|"Disable voltage (0x00)"| B
    E -->|"Quick stop (0x02)"| F["Quick stop active"]
    F -->|"Disable voltage (0x00)"| B
    E -->|"Fault detected"| G["Fault reaction active"]
    G --> H["Fault"]
    H -->|"Fault reset (0x80, rising edge)"| B
```

The controlword values shown are the canonical bit patterns, and the profile defines each command by a bit mask in which some bits are "don't care". Power is applied to the motor only in the **Operation enabled** state. The statusword is decoded with masks (for example, a masked value of 0x27 means Operation enabled).

---

### Protection and Functional Safety

#### Protection Functions

| Protection | Detection | Typical response |
| --- | --- | --- |
| Short circuit | Desaturation detection, fast comparators | Soft turn-off within microseconds, latched trip |
| Overcurrent | Comparator or ADC on phase or bus current | Hardware PWM trip, then fault |
| Ground fault | Imbalance of phase currents or bus current | Trip |
| DC overvoltage | Bus divider and comparator | Enable brake chopper, trip if it persists |
| DC undervoltage | Bus measurement | Disable output, hold fault or restart per policy |
| Overtemperature | Heat sink or module NTC, motor thermistor | Derate, then trip |
| Overload ($I^2t$) | Thermal model | Reduce current, then trip |
| Feedback failure | Encoder diagnostics, protocol errors | Trip, controlled stop if possible |
| Following error | Position error exceeds a limit | Stop, fault |
| Brake chopper fault | Stuck-on or open-resistor detection | Trip |
| Firmware watchdog | Hardware watchdog timer | Disable PWM, reset |

An **overload model** accumulates thermal state from the squared current. For amplitude-invariant $d$-$q$ currents, copper loss is $P_{cu} = \tfrac{3}{2}R_{ph}\,(i_d^2 + i_q^2)$, and a first-order thermal model $C_{th}\dot{T} = P_{loss} - (T - T_a)/R_{th}$ estimates winding temperature when no sensor is available. Drive-side models must also cover the inverter.

#### Safe Torque Off (STO) and Related Functions

**STO** removes the energy that can produce torque from the motor, and it is the most widely used drive safety function. It is defined in IEC 61800-5-2 and corresponds to stop category 0 in IEC 60204-1 (uncontrolled stop by immediate power removal). Related functions include:

- **SS1 (Safe Stop 1)**: a monitored controlled deceleration, followed by STO (stop category 1).
- **SS2 (Safe Stop 2)**: a controlled stop followed by safe operating stop with power maintained (stop category 2).
- **SLS, SDI, SOS, SBC**: safely limited speed, safe direction, safe operating stop, and safe brake control.

Architecture of a typical STO circuit:

- Two redundant, independent input channels, each able to inhibit the gate-driver supply or enable signal.
- Hardware that is independent of the main processor, so a firmware failure cannot defeat it.
- Diagnostics (test pulses, channel discrepancy monitoring) and a defined response time.
- Safety-rated design to standards such as ISO 13849-1 and IEC 61508, with achievable performance levels up to PL e or SIL 3 depending on the design and certification.

**Key Points**

- STO does **not** provide electrical isolation. Hazardous voltage remains on the DC link and motor terminals, so it does not replace lockout procedures.
- After STO the motor **coasts**, so vertical or gravity-loaded axes need a holding brake. The brake should be applied before or at the moment of torque removal, with the sequence timed to the brake's release and engage delays to avoid sag or wear.
- Safety functions are only as strong as the complete safety chain (sensor, logic, drive, and actuator), so they must be validated as a system.

---

### EMC, Cabling, and Motor Insulation

Fast switching edges are the root of most EMC and insulation issues:

- **Common-mode currents** flow through parasitic capacitances (cable, motor winding to frame) and cause conducted and radiated emissions and **bearing currents**. Mitigations include shielded motor cable with 360° shield termination at both ends, common-mode chokes, shaft-grounding rings, and insulated bearings.
- **Capacitive charging spikes.** Each voltage edge drives a current $I = C_{cable}\,dv/dt$ through the cable capacitance. With 20 m of cable at about 150 pF/m (3 nF, illustrative) and 5 kV/μs, the spike is about 15 A, which can trip overcurrent detection or heat the output stage.
- **Reflected-wave overvoltage.** A long motor cable mismatched to the motor impedance reflects the voltage edge, and the motor terminal voltage can approach twice the bus voltage. A rough critical length is $l_c \approx t_r\,v/2$, where $t_r$ is the edge rise time and $v \approx 1.5\times10^{8}$ m/s is the propagation velocity in the cable [Inference: approximation]. For $t_r = 100$ ns, $l_c \approx 7.5$ m. Beyond this, use a dv/dt or sine filter, shorter cables, or inverter-duty motors with reinforced insulation (see IEC 60034-25).
- **Leakage current.** Cable capacitance and filter Y-capacitors raise earth leakage current, which can trigger residual-current devices and may impose fixed protective-earth requirements.

| Filter / component | Location | Purpose |
| --- | --- | --- |
| EMI filter | Mains input | Reduce conducted emissions |
| Line reactor / DC choke | Mains or DC link | Harmonics, surge limiting |
| dv/dt filter | Inverter output | Limit edge rate, reduce reflections |
| Sine filter | Inverter output | Near-sinusoidal motor voltage, long cables |
| Common-mode choke | Inverter output | Reduce bearing and common-mode current |
| Shielded cable, 360° clamp | Motor cable | Contain radiated emissions |

---

### Thermal Design and Derating

Power devices dissipate losses that must be conducted through the module baseplate to a heat sink, using thermal interface material, and then into air or liquid.

$$T_j = T_a + P_{tot}\,R_{th,ha} + P_{pos}\,R_{th,jh}$$

Here $R_{th,ha}$ is heat-sink-to-ambient resistance, $R_{th,jh}$ is junction-to-heat-sink resistance for one switch position, $P_{tot}$ is total inverter loss, and $P_{pos}$ is the loss in that position. For short or pulsed loads the transient thermal impedance applies:

$$Z_{th}(t) = \sum_{i} R_{i}\left(1 - e^{-t/\tau_i}\right)$$

**Example**

Continuing the loss example (149 W total, 24.9 W per position) with $T_a = 40\,^{\circ}$C, $R_{th,ha} = 0.3$ K/W, and an illustrative lumped $R_{th,jh} = 0.8$ K/W per position:

- Heat sink temperature: $40 + 149 \times 0.3 \approx 85,^{\circ}$C.
- Junction temperature: $85 + 24.9 \times 0.8 \approx 105,^{\circ}$C, which is comfortably below a typical 150 °C limit (verify the datasheet).

Derating considerations:

- **Low output frequency / standstill.** When the motor is held or moves slowly, the phase current is nearly DC for a fixed rotor angle, so one leg carries the peak current for long periods and its junction temperature swings widely. The inverter's current rating at low electrical frequency is therefore lower than the rating at normal output frequency, and this matters for robot joints that hold loads.
- **Switching frequency.** Higher $f_{sw}$ increases switching loss, and drives publish derating curves for current versus $f_{sw}$.
- **Ambient temperature and altitude.** Rated current usually falls above roughly 40 °C ambient. Reduced air density at altitude (commonly above 1000 m) reduces cooling and dielectric strength [Unverified: vendor-specific derating rules].
- **Power cycling.** Repeated junction-temperature swings fatigue bond wires and solder layers, so module life decreases as the swing $\Delta T_j$ increases [Inference: lifetime models are device-specific].
- **Cooling methods** include natural convection, forced air, cold plate, and liquid cooling, chosen by power density and enclosure constraints.

---

### Multi-Axis and Decentralized Architectures

| Architecture | Description | Advantages | Limitations |
| --- | --- | --- | --- |
| Standalone drive per axis | Each axis has its own front end and inverter | Simple, modular, easy to replace | Duplicated rectifiers and brake circuits, no energy sharing |
| Common DC bus | One supply and regeneration module feeds several inverter modules | Energy sharing between axes, smaller aggregate rectifier, lower cost per axis | Shared bus failure modes, bus bar design, coordinated precharge |
| Active front end bus | Common DC bus fed by a regenerative bridge | Energy returned to grid, lower harmonics | Higher cost and complexity |
| Decentralized (on-motor) drive | Inverter and control integrated into or mounted on the motor | Short motor cable (low EMI, low reflection), less cabinet space | Heat and vibration at the motor, harder service |
| Low-voltage joint module | Integrated motor, reducer, encoder, and drive on a 24–96 V bus | Compact, hot-swappable, common in cobots and legged robots | Regeneration into the DC supply, high currents, thermal density |

In common-bus systems the continuous and peak power ratings of the shared front end are chosen using the **diversity** of the axes (not all peak simultaneously), and regeneration from one axis is consumed by another when their motions overlap in time.

---

### Power-Up and Operating Sequence

```mermaid
flowchart TD
    A["Apply 24 V control power"] --> B["Self-test: MCU, memory, safety circuits, ADC offsets"]
    B --> C["Apply mains: precharge through NTC or resistor"]
    C --> D{"DC link above threshold?"}
    D -->|"No, timeout"| X["Precharge fault: keep bypass open, report"]
    D -->|"Yes"| E["Close bypass relay or contactor"]
    E --> F["Confirm bus stable, arm brake chopper logic"]
    F --> G["Read absolute position or align electrical angle"]
    G --> H["Wait for STO released and enable command"]
    H --> I["Release holding brake if fitted"]
    I --> J["Enable PWM, start current loop, then outer loops"]
```

Separate **24 V logic power** from the mains-powered power stage so that communications, diagnostics, and encoder position tracking remain alive while the DC bus is discharged. During power-down the reverse order applies: ramp to a stop, engage the brake, disable PWM, and open the mains contactor.

---

### Implementation: Sizing and Analysis Helpers

```python
import math

SQRT2 = math.sqrt(2.0)
SQRT3 = math.sqrt(3.0)

# ---------- DC link and modulation limits ----------
def dc_bus_ideal(v_rms_into_rectifier):
    """Ideal no-load bus of a diode rectifier (RMS across rectifier input terminals)."""
    return SQRT2 * v_rms_into_rectifier

def svpwm_max_ll_rms(vdc):
    return vdc / SQRT2

def deadtime_error(vdc, t_dead, f_sw):
    """First-order average voltage error per leg."""
    return vdc * t_dead * f_sw

def ripple_pp(vdc, l_phase, f_sw):
    """First-order worst-case peak-to-peak current ripple estimate."""
    return vdc / (4.0 * l_phase * f_sw)

# ---------- Device losses (sine-triangle PWM, sinusoidal current) ----------
def device_losses(i_pk, m, cos_phi, f_sw, vdc,
                  v_ce0, r_ce, v_f0, r_f,
                  e_on_off, e_rr, i_ref, v_ref):
    k = m * cos_phi
    p_cond_t = ((1 / (2 * math.pi) + k / 8) * v_ce0 * i_pk
                + (1 / 8 + k / (3 * math.pi)) * r_ce * i_pk ** 2)
    p_cond_d = ((1 / (2 * math.pi) - k / 8) * v_f0 * i_pk
                + (1 / 8 - k / (3 * math.pi)) * r_f * i_pk ** 2)
    scale = (i_pk / i_ref) * (vdc / v_ref)
    p_sw_t = f_sw * e_on_off * scale / math.pi
    p_rr_d = f_sw * e_rr * scale / math.pi
    return p_cond_t, p_cond_d, p_sw_t, p_rr_d

def junction_temp(t_amb, p_total, rth_ha, p_pos, rth_jh):
    return t_amb + p_total * rth_ha + p_pos * rth_jh

# ---------- Regeneration and braking ----------
def regen_energy(j_tot, rpm, eta):
    w = rpm * 2.0 * math.pi / 60.0
    return eta * 0.5 * j_tot * w * w

def cap_energy(c, v0, v1):
    return 0.5 * c * (v1 ** 2 - v0 ** 2)

def brake_resistor_max(v_on, p_peak):
    """Largest resistance that still dissipates p_peak at v_on."""
    return v_on ** 2 / p_peak

# ---------- Precharge and bleed ----------
def precharge(c, v, r):
    return 0.5 * c * v * v, r * c, v / r      # energy in R, tau, initial current

def bleed_time(r, c, v0, v_safe):
    return r * c * math.log(v0 / v_safe)

# ---------- Current-loop PI tuning (pole-zero cancellation) ----------
def pi_gains(l, r, bw_hz):
    a = 2.0 * math.pi * bw_hz
    return a * l, a * r

def delay_phase_margin_deg(bw_hz, f_s, delay_periods=1.5):
    return 90.0 - math.degrees(2.0 * math.pi * bw_hz * delay_periods / f_s)

# ---------- CiA 402 statusword decoding ----------
STATUS_TABLE = [
    (0x4F, 0x00, "Not ready to switch on"),
    (0x4F, 0x40, "Switch on disabled"),
    (0x6F, 0x21, "Ready to switch on"),
    (0x6F, 0x23, "Switched on"),
    (0x6F, 0x27, "Operation enabled"),
    (0x6F, 0x07, "Quick stop active"),
    (0x4F, 0x0F, "Fault reaction active"),
    (0x4F, 0x08, "Fault"),
]

CONTROL = {"shutdown": 0x06, "switch_on": 0x07, "enable_operation": 0x0F,
           "disable_voltage": 0x00, "quick_stop": 0x02, "fault_reset": 0x80}

def decode_statusword(sw):
    for mask, value, name in STATUS_TABLE:
        if (sw & mask) == value:
            return name
    return "Unknown"

if __name__ == "__main__":
    vdc = dc_bus_ideal(400.0)
    print(f"Vdc ideal: {vdc:.1f} V | max SVPWM line-line RMS: {svpwm_max_ll_rms(vdc):.1f} V")
    print(f"Dead-time error: {deadtime_error(vdc, 1e-6, 20e3):.1f} V")
    print(f"Current ripple (pk-pk): {ripple_pp(vdc, 5e-3, 8e3):.1f} A")

    i_rms, m, cphi, fsw = 20.0, 0.9, 0.9, 8e3
    ct, cd, st, sd = device_losses(i_rms * SQRT2, m, cphi, fsw, vdc,
                                   1.0, 0.030, 1.0, 0.020, 6e-3, 1.5e-3, 50.0, 600.0)
    p_pos = ct + cd + st + sd
    p_tot = 6.0 * p_pos
    p_out = 3.0 * (m * vdc / (2.0 * SQRT2)) * i_rms * cphi
    print(f"Per position [W]: IGBT cond {ct:.1f}, diode cond {cd:.1f}, "
          f"IGBT sw {st:.1f}, diode rr {sd:.1f}, total {p_pos:.1f}")
    print(f"Inverter loss: {p_tot:.0f} W ({100 * p_tot / p_out:.1f} % of {p_out / 1e3:.2f} kW)")
    print(f"Tj estimate: {junction_temp(40.0, p_tot, 0.3, p_pos, 0.8):.0f} C")

    e_reg = regen_energy(0.02, 3000.0, 0.85)
    e_cap = cap_energy(470e-6, vdc, 780.0)
    p_pk = e_reg / 0.2
    r_max = brake_resistor_max(750.0, p_pk)
    print(f"Regen: {e_reg:.0f} J, DC link absorbs {e_cap:.0f} J, resistor {e_reg - e_cap:.0f} J")
    print(f"Brake R <= {r_max:.0f} ohm for {p_pk:.0f} W peak; "
          f"avg power at 5 s period {(e_reg - e_cap) / 5.0:.0f} W")

    e_pre, tau, i0 = precharge(470e-6, vdc, 47.0)
    print(f"Precharge: {e_pre:.1f} J in resistor, tau {tau * 1e3:.1f} ms, initial current {i0:.1f} A")
    print(f"Bleed to 50 V: {bleed_time(100e3, 470e-6, vdc, 50.0):.0f} s")

    kp, ki = pi_gains(5e-3, 0.8, 1000.0)
    print(f"Current PI: Kp {kp:.1f} V/A, Ki {ki:.1f} V/(A s), "
          f"phase margin {delay_phase_margin_deg(1000.0, 16e3):.0f} deg")

    for sw in (0x0237, 0x0250, 0x0218):
        print(hex(sw), decode_statusword(sw))
```

**Output**

The script should print approximately the following (small differences are possible from rounding):

```plaintext
Vdc ideal: 565.7 V | max SVPWM line-line RMS: 400.0 V
Dead-time error: 11.3 V
Current ripple (pk-pk): 3.5 A
Per position [W]: IGBT cond 12.4, diode cond 2.3, IGBT sw 8.1, diode rr 2.0, total 24.9
Inverter loss: 149 W (1.5 % of 9.72 kW)
Tj estimate: 105 C
Regen: 839 J, DC link absorbs 68 J, resistor 771 J
Brake R <= 134 ohm for 4195 W peak; avg power at 5 s period 154 W
Precharge: 75.2 J in resistor, tau 22.1 ms, initial current 12.0 A
Bleed to 50 V: 114 s
Current PI: Kp 31.4 V/A, Ki 5026.5 V/(A s), phase margin 56 deg
0x237 Operation enabled
0x250 Switch on disabled
0x218 Fault
```

The numbers are first-order estimates using the simplified loss, regeneration, and ripple models above. Real designs must use the actual device datasheets, measured stray inductance, and verified thermal data.

---

### Design Checklist and Common Pitfalls

**Key Points**

- **Start from the duty cycle**: derive continuous and peak current, speed, regenerative energy, and holding conditions before choosing voltage class, switch technology, and cooling.
- **Match ratings**: DC-link capacitors, brake resistor, and devices must be rated for the overvoltage trip level, not the nominal bus voltage.
- **Plan regeneration explicitly**: a diode front end cannot return energy, so quantify the stopping energy and any continuously back-driven loads.
- **Control timing determines performance**: sample at the PWM carrier valley or peak, budget the 1.5-sample delay, and keep outer loops slower than inner loops.
- **Compensate known nonlinearities**: dead time, current-sensor offset and gain error, and DC-link voltage variation all create torque ripple.
- **Layer the protection**: hardware trips for short circuit and overcurrent act in microseconds, while firmware handles thermal models, following error, and feedback faults.
- **Design the safety path independently**: STO must not depend on software, and it must be combined with a brake on gravity-loaded axes.
- **Consider the cable and motor system**: dv/dt, cable length, reflected waves, bearing currents, and leakage currents all depend on switching speed.
- **Derate for low-speed and holding duty**: robot joints spend significant time at low electrical frequency, where one leg carries concentrated current.

**Common pitfalls**

- Treating the ideal bus voltage as the design value and ignoring mains tolerance, regeneration rise, and overshoot.
- Undersized brake resistor pulse energy (rated only on average power).
- Omitting a precharge bypass relay, or leaving the precharge resistor in circuit under load.
- Mixing peak and RMS current ratings, or using the continuous rating at standstill.
- High-di/dt layouts with large commutation-loop inductance, producing device overvoltage and EMI.
- A dead time that is too short (shoot-through) or too long (large distortion at low speed).
- Missing encoder-to-rotor electrical alignment, or ignoring serial-encoder latency in the loop delay.
- Assuming STO removes hazardous voltage or stops a vertical load.
- Regeneration into a DC supply or battery that cannot absorb it.
- Neglecting the stored energy in the DC link when servicing.

**Conclusion**

A servo drive architecture is a chain of power conversion stages (front end, DC link, braking, inverter) coordinated by a real-time controller with precise sensing, protected by layered hardware and software safeguards, and connected to the machine through feedback sensors, a fieldbus, and a safety circuit. The practical design sequence is to define the mission profile and voltage class, size the energy storage and regeneration path, select switching devices and a switching frequency against a loss and thermal budget, establish gate-drive and layout practices that control overshoot and EMI, build a deterministic control and sensing chain with a known delay, and then add protection, functional safety, and EMC measures. All numerical relations here are first-order and conditions-dependent, so they should be verified against device datasheets, measurement, and applicable standards.

**Related Topics**

- Space-vector modulation derivations and over-modulation strategies
- Active front end design, LCL filters, and grid-code compliance
- Gate-drive design for SiC and GaN devices, including active gate control
- Power-module packaging, thermal interface materials, and power-cycling lifetime models
- Sensorless and saliency-based position estimation for servo drives
- Dead-time compensation and inverter nonlinearity identification
- Torque-ripple mitigation (cogging, harmonic injection, encoder error compensation)
- EtherCAT distributed clocks and CiA 402 motion profiles in depth
- Functional safety implementation (SS1, SLS, SBC, safety fieldbus such as FSoE)
- Bearing currents, common-mode modeling, and motor insulation coordination
- DC microgrid and common-bus energy management for multi-axis machines
- Quasi-direct-drive and integrated joint-module drive design for legged robots