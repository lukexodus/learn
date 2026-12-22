## Surge, ESD, and Lightning Protection


Industrial communication links are exposed to short, high-energy overvoltage events that can upset or destroy transceivers, PHYs, and I/O circuits. Three related threat classes dominate: **electrostatic discharge (ESD)**, a very fast, low-energy event caused by charge transfer between objects; **electrical surge** (also called switching or induced transient), a slower, higher-energy event from switching of inductive loads, power-system faults, and nearby lightning; and **lightning**, the highest-energy event, which can inject kiloampere currents through direct strikes or induce large voltages in cables and earth networks. Protection is achieved by combining **zoning**, **bonding and earthing**, **shielding**, **surge protective devices (SPDs)**, and **robust interface design**, so that transient energy is diverted to earth before it reaches sensitive electronics.

### 1. Threat Characterization

#### 1.1 Comparison of Transient Classes

| Property | ESD | Electrical Fast Transient (EFT/Burst) | Surge (switching/induced lightning) | Direct lightning current |
| --- | --- | --- | --- | --- |
| Typical source | Human touch, tools, cable plugging | Relay and contactor arcing, inductive switching | Load switching, capacitor-bank switching, faults, remote lightning | Direct or nearby strike to structure or line |
| Rise time | ~0.7 to 1 ns | ~5 ns | ~1.2 µs (voltage), ~8 µs (current) | ~1 to 10 µs |
| Duration | ~60 ns (to half value) | ~50 ns per pulse, repeated in bursts | ~50 µs (voltage), ~20 µs (current) | Tens to hundreds of µs, with long-duration components |
| Peak amplitude | A few kV to 15+ kV | 0.25 to 4 kV | 0.5 to 4 kV (communication lines, per immunity levels) | Up to tens or hundreds of kA |
| Energy | Very low (millijoules or less) | Low per pulse | Moderate to high | Very high |
| Main damage | Gate-oxide breakdown, latch-up, junction damage | Logic upset, communication errors | Component destruction, insulation breakdown | Destruction, fire, structural damage |
| Spectrum | Up to hundreds of MHz to GHz | Broadband tens of MHz | Predominantly below a few MHz | Predominantly below 1 MHz, with fast front components |

[Inference: Amplitudes and times shown are representative figures from the IEC 61000-4 series and IEC 62305. Consult the current editions for exact waveform definitions and test levels.]

#### 1.2 Standard Test Waveforms

- **ESD (IEC 61000-4-2):** contact discharge typically up to 8 kV and air discharge up to 15 kV for level 4 product testing, with a current waveform featuring a sharp initial peak (about 30 A per 8 kV at 1 ns rise) followed by a second lower peak at about 60 ns.
- **EFT/Burst (IEC 61000-4-4):** 5/50 ns pulses at 5 kHz or 100 kHz repetition, grouped in 15 ms bursts, applied on power and I/O cables with a capacitive coupling clamp.
- **Surge (IEC 61000-4-5):** combination wave generator delivering a **1.2/50 µs open-circuit voltage** and **8/20 µs short-circuit current** waveform, with a 2 Ω effective source impedance for line-to-line on power, and **42 Ω** (with 0.5 µF coupling) for line-to-earth on communication or I/O lines, and a 10/700 µs generator for symmetrical telecommunication lines.
- **Lightning current (IEC 62305, IEC 61643):** **10/350 µs** (Class I, direct strike simulation, high energy) and **8/20 µs** (Class II, induced surge) current waveforms used to rate SPDs.

The waveform notation **T1/T2** gives the front time (rise to peak, using a defined construction) and the time to half value on the tail, in microseconds.

(svg_diagram) Comparison of the key transient waveform shapes (not to scale):

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" role="img">
<title>Transient Waveform Shapes (svg_diagram)</title>
<rect width="800" height="330" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Transient Waveform Shapes (svg_diagram)</text>
<line x1="50" y1="280" x2="760" y2="280" stroke="#111111" stroke-width="1.5" />
<line x1="50" y1="50" x2="50" y2="280" stroke="#111111" stroke-width="1.5" />
<text x="405" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Time (schematic, each curve uses its own time scale)</text>
<text x="22" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111" transform="rotate(-90 22 170)">Normalized amplitude</text>
<path d="M 60 280 L 66 70 C 90 130 110 180 150 240 L 170 255 L 200 275 L 260 280" fill="none" stroke="#c0392b" stroke-width="2.5" />
<text x="120" y="62" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#c0392b">ESD (ns scale)</text>
<path d="M 290 280 L 305 80 C 340 120 380 170 450 235 C 480 262 510 275 540 280" fill="none" stroke="#d68910" stroke-width="2.5" />
<text x="350" y="62" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#d68910">8/20 us surge current</text>
<path d="M 560 280 L 590 90 C 640 105 690 150 740 215 L 755 235" fill="none" stroke="#2471a3" stroke-width="2.5" />
<text x="590" y="78" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#2471a3">10/350 us lightning current</text>
</svg>

**Key Points**

- Transient severity is set by amplitude, rise time, and **energy**. ESD has high voltage and fast edges but tiny energy, while lightning has enormous energy.
- SPDs must be rated for the **waveform and energy** of the expected threat, so ratings quoted with 8/20 µs do not imply capability against 10/350 µs.
- Fast rise time makes inductance of leads and traces a dominant design factor.

### 2. Coupling Mechanisms of Lightning and Surge Into Communication Links

| Mechanism | Description | Typical victim |
| --- | --- | --- |
| **Resistive (conductive) coupling** | A direct strike current flows into the earthing system and raises the local earth potential by $V = I\cdot R_{earth}$ relative to remote earth | Cables between separately earthed buildings |
| **Inductive coupling** | Changing lightning current induces $v = M\,dI/dt$ in nearby loops formed by cables and structures | Long cable runs, large loop areas |
| **Capacitive coupling** | Rapid change of electric field couples through parasitic capacitance | High-impedance circuits |
| **Conducted via lines** | Surge travels along power or telecommunication lines from remote events | Entry points of power and data cables |

**Example (resistive coupling):** a 20 kA strike current dissipating into an earth electrode with 5 Ω resistance gives $V = 20{,}000\times5 = 100\ \text{kV}$ rise of local earth potential. A cable to another structure with a lower local potential then experiences a large potential difference between ends.

**Example (inductive coupling):** a loop with mutual inductance $M = 1\ \mu\text{H}$ near a conductor carrying a lightning front with $dI/dt = 20\ \text{kA/µs}$ (that is $2\times10^{10}$ A/s) sees $v = 10^{-6}\times2\times10^{10} = 20\ \text{kV}$.

**Equation for voltage along a conductor.** The voltage across a conductor of inductance $L$ carrying a transient:

$$V = I R + L\frac{dI}{dt}$$

At a lightning front of $10\ \text{kA/µs}$ ($10^{10}\ \text{A/s}$), a bonding lead of just 1 m (about 1 µH) develops about **10 kV** across it from the inductive term alone. This is why short, direct SPD connections matter more than conductor cross-section.

### 3. Lightning Protection Zones (LPZ)

IEC 62305 (and the related IEC 61312 heritage) introduces **lightning protection zones**, where the electromagnetic environment is progressively reduced at each boundary through shielding, bonding, and SPDs.

| Zone | Description |
| --- | --- |
| **LPZ 0A** | Outside, exposed to direct strike and the full unattenuated field |
| **LPZ 0B** | Outside, protected against direct strike (by air-termination), but exposed to the full field |
| **LPZ 1** | Inside, surge currents limited by current-sharing and SPDs at the boundary, field possibly attenuated by building shielding |
| **LPZ 2 and higher** | Further reduced surge and field, by additional SPDs and shielding (for example inside a cabinet or equipment housing) |

At every zone boundary, all conductive services (power, data, metallic pipes, shields) are bonded to the local equipotential bonding bar either directly or through SPDs. Data cables entering a zone are protected with SPDs sized for the remaining threat level at that boundary.

```mermaid
flowchart LR
    A["LPZ 0A<br/>Direct strike + full field"] --> B["Boundary 0 to 1<br/>Type 1 SPD (10/350 us)<br/>Bonding, shielded entry"]
    B --> C["LPZ 1<br/>Reduced surge + field"]
    C --> D["Boundary 1 to 2<br/>Type 2 SPD (8/20 us)<br/>Cabinet shielding"]
    D --> E["LPZ 2<br/>Further reduced"]
    E --> F["Boundary 2 to 3<br/>Type 3 / board-level TVS"]
    F --> G["LPZ 3<br/>Protected equipment"]
```

#### 3.1 External Lightning Protection System (LPS)

An **external LPS** (air-termination rods or mesh, down conductors, and earth termination) captures the strike and conducts its current to earth. It does not protect electronics against induced fields and conducted surges by itself. It must be complemented by **internal lightning protection**: equipotential bonding, shielding, surge protection, and separation distances.

#### 3.2 Protection Level and Risk Assessment

IEC 62305-2 defines a risk-management process that evaluates the risk of loss from lightning for a structure and its services, and determines the **lightning protection level (LPL I to IV)**, with LPL I being the most demanding (maximum 200 kA current parameter for design). [Inference: Specific current parameters and rolling-sphere radii per LPL are in IEC 62305-1 and -3. Consult the current edition.]

### 4. ESD Protection

#### 4.1 ESD Models

| Model | Description | Typical test levels |
| --- | --- | --- |
| **Human body model (HBM)** | 100 pF capacitor discharged through 1.5 kΩ | Component-level rating, commonly 2 kV class |
| **Machine model (MM)** | 200 pF with near-zero resistance | Largely superseded by CDM |
| **Charged device model (CDM)** | Discharge of the device's own stored charge on contact | Component-level, commonly 500 V class |
| **IEC 61000-4-2 system-level** | 150 pF discharged through 330 Ω | ±8 kV contact, ±15 kV air for product immunity |

Component-level ratings (HBM, CDM) do **not** guarantee system-level survival at the IEC 61000-4-2 level, because system-level pulses carry much more energy and current. External protection is generally needed for interfaces exposed to the user or field wiring.

#### 4.2 ESD Current Estimate

At 8 kV contact with the IEC network, the peak current is approximately:

$$I_{peak} \approx \frac{V}{R} = \frac{8000}{330} \approx 24\ \text{A}\ \text{(first-order)}$$

The standard waveform specifies about 30 A at 1 ns for 8 kV because the generator's discharge network and the contact geometry differ from the simple RC approximation, so use the standard value for design [Inference: simple RC value for orientation only].

#### 4.3 ESD Countermeasures

- **TVS or ESD protection diodes** on every exposed port, placed at the connector entry, with a short, low-inductance connection to the reference ground.
- **Low-capacitance ESD arrays** for high-speed lines (a few pF or less per line for 100 Mbit/s and faster Ethernet).
- **Shield and chassis bonding** at connectors with 360° contact, giving the ESD current a path to the chassis rather than into the circuit.
- **Separation (creepage/clearance and air gaps)** and controlled spark paths to chassis.
- **Layout:** a continuous ground plane, short return paths, no sensitive traces near connectors, and guard rings or ground pour around entry points.
- **Handling procedures:** ESD-safe workstations, wrist straps, ionizers, and packaging for assembly and maintenance.

### 5. Surge Protective Devices: Components

#### 5.1 Device Technologies

| Device | Principle | Strengths | Limitations | Typical role |
| --- | --- | --- | --- | --- |
| **Gas discharge tube (GDT)** | Gas breaks down and forms a low-voltage arc when voltage exceeds spark-over | Very high current capacity, very low capacitance (about 1 pF or less) | Slow response (hundreds of ns to µs), high turn-on voltage, follow-current at low impedance sources | Primary protection stage on lines |
| **Metal-oxide varistor (MOV)** | Voltage-dependent ceramic resistance | High energy, low cost, bidirectional | High capacitance (hundreds of pF to nF), degrades with repeated surges, leakage | Power lines, low-speed signal |
| **Transient voltage suppressor (TVS) diode** | Avalanche or Zener clamping | Fast response (ps to ns), precise clamping, no wear-out | Limited energy for large surges, capacitance varies by type | Secondary and board-level protection |
| **Steering diode array with TVS** | Diodes route surge to supply rails or ground, with a TVS clamp | Very low capacitance (0.2 to 5 pF per line) | Lower energy handling | High-speed data lines (Ethernet, USB, CAN) |
| **Thyristor surge protector (TSPD, SIDACtor-type)** | Breakover then crowbar (low on-state voltage) | Low clamping during conduction, high current | Holding current must be below line current to reset, capacitance moderate | Telecom lines, 4–20 mA, long wires |
| **Polymeric ESD suppressor** | Voltage-triggered polymer | Very low capacitance | Limited surge energy | Sensitive high-speed ESD protection |
| **Series elements (resistors, PTC, inductors, ferrites)** | Limit current, share energy | Decoupling between stages | Add series resistance, affect signal | Coordination between SPD stages |

#### 5.2 Key SPD Parameters

| Parameter | Symbol | Meaning |
| --- | --- | --- |
| Maximum continuous operating voltage | $U_C$ (or $V_{RWM}$ for TVS) | Highest steady voltage the device tolerates without conducting significantly |
| Voltage protection level | $U_P$ | Maximum residual voltage across the SPD during a specified surge |
| Clamping voltage | $V_C$ (TVS) | Voltage across a TVS at a specified peak pulse current |
| Nominal discharge current | $I_n$ | 8/20 µs current the device withstands repeatedly (Type 2) |
| Impulse current | $I_{imp}$ | 10/350 µs current withstood (Type 1) |
| Maximum discharge current | $I_{max}$ | 8/20 µs single-shot maximum |
| Breakdown voltage | $V_{BR}$ | Voltage at which a TVS or Zener starts to conduct appreciably |
| Peak pulse power | $P_{PP}$ | Maximum power a TVS withstands for a specified waveform (commonly 10/1000 µs) |
| Response time | $t_A$ | Time to begin conduction |
| Capacitance | $C$ | Parasitic loading on the signal path |
| Follow current | $I_f$ | Power-frequency current that continues after the surge (relevant for GDT and thyristor) |

**Choosing the protection voltage.** The SPD's working voltage must exceed the maximum signal and operating voltage of the line, and the residual (clamp) voltage must stay **below the withstand voltage** of the protected input with margin.

$$V_{RWM} > V_{signal,max}\qquad\text{and}\qquad V_{clamp}(I_{pp}) + V_{lead} < V_{withstand}$$

where $V_{lead} = L_{lead}\,dI/dt$ is the extra voltage from the inductance of the connection leads.

**Example:** an RS-485 port with a ±12 V common-mode and signal range (so peak line voltage about 12 V plus signal swing) uses a bidirectional TVS with $V_{RWM}$ of about 12 to 15 V, and a clamp voltage of about 24 V at the rated pulse current. Transceivers with absolute-maximum ratings of ±15 V at the bus pins usually also need transceiver-level on-chip protection (ESD, ±15 kV HBM) and external series resistance to remain within limits during the clamp.

#### 5.3 TVS Sizing Example

Given a surge with open-circuit voltage $V_{oc} = 1\ \text{kV}$ from a 42 Ω generator impedance (communication line test), the short-circuit current is:

$$I_{sc} = \frac{V_{oc}}{R_s} = \frac{1000}{42} \approx 24\ \text{A}$$

A TVS clamping at $V_C = 20\ \text{V}$ then carries approximately:

$$I_{TVS} = \frac{V_{oc} - V_C}{R_s} = \frac{1000-20}{42} \approx 23\ \text{A}$$

The peak pulse power in the TVS is about $20\times23 = 466\ \text{W}$, and a device with $P_{PP}\ge 600\ \text{W}$ (10/1000 µs) is commonly adequate because the 8/20 µs waveform is much shorter than the 10/1000 µs rating waveform [Inference: always use the manufacturer's pulse-power derating curve for the actual waveform].

#### 5.4 SPD Types for Power and Signal

- **Power SPDs** are classified in IEC 61643-11 as **Type 1** (tested with 10/350 µs impulse $I_{imp}$, for service entrances with direct-strike exposure), **Type 2** (tested with 8/20 µs $I_n$, for distribution boards), and **Type 3** (tested with combination wave, for point-of-use protection). [Inference: some standards editions use Class I/II/III labels. Check the current edition.]
- **Data and signal SPDs** are classified in IEC 61643-21 (with categories for the test waveform and level, for example C2 for 8/20 µs and D1 for 10/350 µs) and are rated by the **nominal load current**, **line-to-line and line-to-earth protection levels**, and **bandwidth or insertion loss**.

### 6. Coordination of Multistage Protection

#### 6.1 Why Multiple Stages Are Needed

No single component combines high energy capacity with a low clamping voltage and fast response. A coordinated chain uses a **coarse** primary stage to divert most of the energy and a **fine** secondary stage to clamp the residual to a safe level.

| Stage | Device | Function |
| --- | --- | --- |
| **Primary (coarse)** | GDT, high-energy MOV, Type 1 SPD | Divert large current, handle the bulk of energy |
| **Decoupling** | Series resistor, inductor, PTC, or cable inductance | Allow the primary stage to trip first and limit the current into the secondary stage |
| **Secondary (fine)** | TVS diode, steering diode array | Clamp residual voltage accurately and fast |
| **On-chip protection** | ESD cells in the transceiver | Handle residual ESD-class energy |

(svg_diagram) Two-stage protection circuit with decoupling:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 330" width="800" height="330" role="img">
<title>Two-Stage Surge Protection (svg_diagram)</title>
<rect width="800" height="330" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Two-Stage Surge Protection (svg_diagram)</text>
<text x="40" y="115" font-family="Arial, sans-serif" font-size="12" fill="#111111">Field line</text>
<line x1="40" y1="130" x2="150" y2="130" stroke="#111111" stroke-width="2.5" />
<circle cx="150" cy="130" r="4" fill="#111111" />
<line x1="150" y1="130" x2="150" y2="175" stroke="#111111" stroke-width="2" />
<rect x="132" y="175" width="36" height="50" rx="6" fill="#fef5e7" stroke="#d68910" stroke-width="2" />
<text x="150" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">GDT</text>
<line x1="150" y1="225" x2="150" y2="270" stroke="#111111" stroke-width="2" />
<line x1="130" y1="270" x2="170" y2="270" stroke="#111111" stroke-width="2.5" />
<line x1="138" y1="278" x2="162" y2="278" stroke="#111111" stroke-width="2" />
<line x1="146" y1="286" x2="154" y2="286" stroke="#111111" stroke-width="2" />
<line x1="150" y1="130" x2="260" y2="130" stroke="#111111" stroke-width="2.5" />
<rect x="260" y="115" width="90" height="30" rx="4" fill="#eaf2f8" stroke="#2471a3" stroke-width="2" />
<text x="305" y="135" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Decoupling R / L</text>
<line x1="350" y1="130" x2="470" y2="130" stroke="#111111" stroke-width="2.5" />
<circle cx="440" cy="130" r="4" fill="#111111" />
<line x1="440" y1="130" x2="440" y2="175" stroke="#111111" stroke-width="2" />
<polygon points="420,175 460,175 440,205" fill="#fdecea" stroke="#c0392b" stroke-width="2" />
<polygon points="420,235 460,235 440,205" fill="#fdecea" stroke="#c0392b" stroke-width="2" />
<text x="490" y="210" font-family="Arial, sans-serif" font-size="11" fill="#111111">Bidirectional TVS</text>
<line x1="440" y1="235" x2="440" y2="270" stroke="#111111" stroke-width="2" />
<line x1="420" y1="270" x2="460" y2="270" stroke="#111111" stroke-width="2.5" />
<line x1="428" y1="278" x2="452" y2="278" stroke="#111111" stroke-width="2" />
<line x1="436" y1="286" x2="444" y2="286" stroke="#111111" stroke-width="2" />
<line x1="470" y1="130" x2="600" y2="130" stroke="#111111" stroke-width="2.5" />
<rect x="600" y="100" width="150" height="60" rx="6" fill="#f4f6f7" stroke="#566573" stroke-width="2" />
<text x="675" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Protected transceiver</text>
<text x="400" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">GDT diverts bulk energy, decoupling lets the GDT fire first, TVS clamps the residual</text>
</svg>

#### 6.2 Coordination Condition

For the primary stage to operate first, the voltage drop across the decoupling element during the surge must exceed the primary stage's trigger voltage:

$$I_{surge,secondary}\cdot Z_{decoupling} \ge V_{trigger,primary} - V_{clamp,secondary}$$

**Example:** a GDT with a dynamic spark-over of 600 V in series with a decoupling resistor $R_d$, and a TVS clamping at 24 V. For the GDT to fire when the TVS carries 5 A of surge current:

$$R_d \ge \frac{600 - 24}{5} \approx 115\ \Omega$$

Larger decoupling values improve coordination but add series resistance that attenuates the signal and may violate interface specifications. For fieldbus interfaces, a few ohms to tens of ohms is usual, or inductors and ferrites, and designers rely on cable inductance, the GDT's faster dynamic behavior, or a thyristor crowbar instead of large series R [Inference: practical values depend on the specific interface and the SPD datasheets].

#### 6.3 Power-System Coordination

For power SPDs, coordination between Type 1, Type 2, and Type 3 devices depends on the **cable length** between them (commonly at least about 10 m for Type 1 to Type 2 and about 5 m for Type 2 to Type 3 when no decoupling inductor is used) or on the manufacturer's tested coordination, which allows the downstream device to be energy-coordinated with the upstream one. [Inference: rule-of-thumb lengths. Follow the SPD manufacturer's coordination statement.]

### 7. Layout, Wiring, and Bonding Practices

#### 7.1 Lead Inductance and the Importance of Short Connections

The voltage seen by protected equipment is the SPD's clamping voltage **plus** the drop in the leads connecting it:

$$V_{stress} = V_{clamp} + L_{leads}\frac{dI}{dt}$$

**Example:** a TVS clamps at 30 V while conducting a surge with 8/20 µs front slope of roughly $dI/dt = 30\ \text{A}/8\ \mu s \approx 4\ \text{A/µs}$ and 20 cm of lead (about 200 nH): lead drop is $200\times10^{-9}\times4\times10^{6} = 0.8\ \text{V}$. For an ESD pulse with a 1 ns edge and 30 A peak ($3\times10^{10}$ A/s), the same 20 cm of lead gives $200\times10^{-9}\times3\times10^{10} = 6\ \text{kV}$, which defeats the protection. For ESD, even a few millimeters of trace matter.

#### 7.2 PCB Layout Rules

- Place the SPD or TVS **at the connector**, before any other component, so surge current does not pass through the board's sensitive region.
- Route the signal **through** the protection pad (the "Kelvin" or in-line arrangement), rather than branching off a stub, so the surge path and signal path share the minimal length.
- Connect the protection ground to the **chassis or protective ground** area of the board with wide copper and multiple vias, and use a separate, bonded **chassis ground region** near the connector with a controlled connection to the signal ground (single point, capacitor, or ferrite, depending on the design).
- Keep sensitive traces away from the protection devices' surge paths, and do not route surge current through the signal ground plane under sensitive circuits.
- Provide required creepage and clearance for working voltage and surge ratings, and keep protective components outside isolation barriers.

#### 7.3 Cabinet and Installation Practices

- Install SPDs at **zone boundaries** (cabinet entry points) with a short, flat, low-impedance bond to the local equipotential bonding bar.
- Mount the SPD for incoming data lines on a **DIN-rail bonded to the mounting plate**, using the manufacturer's bonding clip, so the protective earth connection is direct.
- Separate **protected** (downstream) wiring from **unprotected** (upstream) wiring, so surge energy on the incoming side does not couple into the protected side by cable proximity.
- Terminate cable shields at the cabinet entry with a 360° clamp to the bonding bar (a shield-bonding SPD or clamp in series) so that the shield diverts surge current before it enters.
- Use **parallel bonding conductors** alongside cables between separately earthed structures, to limit the potential difference and keep surge current out of signal shields.
- Route cables along bonded metal trays and avoid large loops, because loop area multiplies induced voltage.
- For long lines between buildings, use **fiber-optic** links or surge-protected isolators.
- Follow bonding and separation requirements in IEC 62305-3 and -4, and IEC 60364-5-53 (selection and installation of SPDs), and the installation guidelines for the relevant fieldbus.

**Key Points**

- Lead inductance can dominate the stress on a protected circuit. Minimize the length of SPD connections and treat them as part of the protection.
- The surge current should be diverted at the **entry boundary** to ground and **not** carried across the board.
- A coordinated, multi-stage design gives both high energy capacity and a low final clamp level.

### 8. Protection by Interface Type

| Interface | Typical threats | Typical protection approach |
| --- | --- | --- |
| **RS-485 / PROFIBUS DP / Modbus RTU** | Ground potential difference, induced surges on long runs, ESD at connectors | Bidirectional TVS (about 12 to 15 V standoff) or steering-diode arrays on A/B, optional GDT for the primary stage, series PTC or resistors for energy sharing, shielded cable with 360° bonding, isolated transceivers. Transceivers with built-in ±15 kV ESD and ±30 kV or higher fault-protected versions are available [Inference: part-dependent] |
| **CAN / CANopen / DeviceNet** | ESD, load-dump and switching transients (automotive), induced surges | Low-capacitance TVS or ESD array on CANH/CANL, common-mode choke, split termination, shield bonding |
| **Industrial Ethernet (PROFINET, EtherNet/IP, EtherCAT)** | ESD at RJ45 or M12, induced surge on long cables, lightning on inter-building runs | Magnetics (1500 V rms functional isolation), low-capacitance ESD arrays on PHY side, Bob Smith termination with a high-voltage capacitor to chassis, shielded connectors with 360° bonding, line SPDs (rated for Cat5e/Cat6 bandwidth), fiber for inter-building links |
| **4–20 mA / HART loops** | Induced surges on long field wiring, lightning-related potential rise | Loop-powered SPDs with low series resistance (a few ohms) and thyristor or TVS plus GDT, isolators, correct earthing of the loop at one point |
| **Digital I/O (24 V DC)** | Inductive load switching, induced surge, ESD | TVS across the input, freewheeling diodes at inductive loads, input RC filtering, optocoupler isolation |
| **Power supply input (24 V DC and mains)** | Surge, EFT, switching transients | MOV and GDT combination, TVS, input filter, fuse, SPD Type 1/2/3 by position in the installation |
| **Fiber optic** | Immune across the fiber, but metallic armor and strength members need bonding | Bond metallic sheath at entries, otherwise no SPD on the optical path |
| **Antennas and coax (wireless)** | Direct strike on mast, induced surge on feed line | Coaxial SPD (gas tube based, DC-blocking or DC-pass) at the cable entry, bonded to the bonding bar, mast bonded to LPS |

Details such as exact voltage standoff, capacitance budget, and allowed series resistance differ by transceiver and protocol. Verify against the transceiver datasheet, the bus specification, and the SPD datasheet.

#### 8.1 Capacitance Budget

High-speed lines tolerate little added capacitance. For Ethernet 100BASE-TX, a total added capacitance per line of about a few pF is typical, which leaves room only for a low-capacitance ESD array. For 1000BASE-T and faster, requirements are tighter. The surge energy that these low-capacitance devices can absorb is small, so heavy surge exposure calls for protection **before** the magnetics (at the cable entry, with line SPDs or fiber) rather than relying on PHY-side ESD arrays.

$$\Delta C_{line} \le C_{budget}\quad\Rightarrow\quad C_{SPD} + C_{connector} + C_{trace} \le C_{budget}$$

#### 8.2 Signal Integrity Effects

SPD capacitance, series resistance, and stub length affect rise time, return loss, and eye opening. At 100 MHz, 5 pF of capacitance has an impedance of $1/(2\pi\times10^{8}\times5\times10^{-12}) \approx 318\ \Omega$, which is large but is a measurable discontinuity in a 100 Ω differential line. Verify signal integrity (eye diagram, return loss, compliance test) with the protection fitted.

### 9. Standards and Testing

| Standard | Scope |
| --- | --- |
| **IEC 61000-4-2** | ESD immunity test |
| **IEC 61000-4-4** | Electrical fast transient/burst immunity |
| **IEC 61000-4-5** | Surge immunity test (1.2/50 µs and 8/20 µs combination wave, 10/700 µs for telecom ports) |
| **IEC 61000-6-2 / -6-4** | Generic immunity and emission standards for industrial environments (set required levels for products) |
| **IEC 62305-1 to -4** | Protection against lightning: general principles, risk management, physical damage to structures, electrical and electronic systems within structures |
| **IEC 61643-11 / -21 / -31** | Surge protective devices for low-voltage power systems, telecommunication and signalling networks, and photovoltaic installations |
| **IEC 60364-5-53 / -4-44** | Selection and installation of SPDs, protection against overvoltages in low-voltage installations |
| **IEC 61131-2** | PLC equipment requirements including immunity levels |
| **IEC 61158 / IEC 61784-5** | Fieldbus and installation profiles, which include grounding and protection guidance |
| **ITU-T K series (for example K.20, K.21, K.45)** | Resistibility of telecommunication equipment to overvoltages |
| **IEEE C62.41 / C62.45** | Surge environment and testing in low-voltage AC power circuits |
| **ANSI/ESD S20.20, IEC 61340-5-1** | ESD control programs for handling electronic parts |

Test levels (for example ±1 kV line-to-line or ±2 kV line-to-earth on signal ports) depend on the standard edition, product standard, environment class, and port type. Verify against the applicable edition.

#### 9.1 Pass/Fail Performance Criteria

Immunity tests classify performance in IEC 61000-6-2 and the 61000-4 series:

| Criterion | Meaning |
| --- | --- |
| **A** | Normal performance within specification during and after the test |
| **B** | Temporary degradation or loss of function that self-recovers after the test |
| **C** | Temporary loss that requires operator intervention or reset |

Communication ports in industrial products commonly must meet criterion B or better for surge, and criterion A or B for ESD and EFT, depending on the product standard.

### 10. Failure Modes and Maintenance

| Component | Typical failure mode | Consequence | Mitigation |
| --- | --- | --- | --- |
| **TVS diode** | Shorts (fail short) after overstress | Line short-circuited or signal clamped, protects circuit but disables link | Fuse or PTC in series, monitor, replace after events |
| **MOV** | Degradation with repeated surges, leakage rises, can overheat or fail short | Fire risk if not thermally disconnected | Use MOVs with thermal disconnect, indicator window, periodic inspection |
| **GDT** | Fail short at end of life, follow current can sustain arc | Line short or sustained arc | Pair with fuse or thermal fail-safe, check follow-current rating |
| **Thyristor protector** | Holding current greater than line current prevents reset | Line stays crowbarred | Match holding current to line current (for example 4–20 mA loops) |
| **Series resistors/PTC** | Open or high resistance after overstress | Loss of signal | Select pulse-rated parts |
| **Transceiver/PHY** | Latch-up, junction damage | Dead port | Proper coordination, external protection, isolated interfaces |

Maintenance recommendations:

- Inspect SPD status indicators on a schedule and **after any known lightning or fault event**, and replace degraded modules.
- Verify bonding resistance of SPD earth connections periodically (milliohm-range 4-wire measurement).
- Keep records of surge events (SPDs with counters or remote signaling contacts help).
- Re-test earth electrode resistance and inspect air-termination and down-conductors per the LPS maintenance program (IEC 62305-3).

### 11. Worked Examples

#### 11.1 Example: Selecting a TVS for an RS-485 Port

**Given**

- RS-485 bus, signal swing ±5 V, common-mode operating range up to ±12 V.
- Transceiver absolute maximum on A/B pins: ±18 V (illustrative).
- Required test: IEC 61000-4-5, ±1 kV line-to-earth via 42 Ω, and ESD ±8 kV contact.

**Steps**

1. Standoff voltage: choose $V_{RWM} \ge 13\ \text{V}$ so the TVS does not conduct within the operating range. A bidirectional TVS with $V_{RWM} = 15\ \text{V}$ (breakdown about 16.7 V) meets this.
2. Surge current: $I_{sc} = 1000/42 \approx 24\ \text{A}$.
3. Clamping: a typical 600 W TVS with $V_{RWM}=15\ \text{V}$ clamps at about 24 V at 25 A [Inference: typical datasheet-class value, verify]. This exceeds the transceiver's 18 V maximum if the TVS sits directly on the pins.
4. Add series protection resistors (for example 10 Ω each in A and B). With 24 A flowing, the resistors drop 240 V, which is not acceptable, but most of the surge flows to the TVS and not through the resistor into the transceiver. The current into the transceiver pin is limited by its own clamp: $I_{in} \approx (24 - 18)/10 \approx 0.6\ \text{A}$ for the internal clamp path, within the transceiver's on-chip ESD diode capability for a short pulse [Inference: confirm with the transceiver's surge or latch-up data].
5. Alternatively select a **fault-protected transceiver** with ±40 V or ±60 V on bus pins to remove the dependence on a resistor-limited internal clamp, and pair it with a TVS of lower standoff.

**Result:** the combination of a TVS, a series resistor, and a transceiver with sufficient tolerance, placed at the connector, meets the stated tests. Final validation requires an actual test with the IEC generator.

#### 11.2 Example: Potential Rise from a Nearby Strike

**Given:** a 30 kA strike current into the earth of building A with an earth-termination resistance of 2 Ω. Building B is 150 m away with its own electrode. A shielded RS-485 cable connects the two.

**Steps**

1. Local potential rise of A (resistive term only): $V = 30{,}000\times2 = 60\ \text{kV}$ above remote earth.
2. Without bonding, the cable spans a large potential difference between A and B, driving current along the shield and conductors.
3. Parallel bonding conductor and interconnected earth electrodes reduce the difference, since the strike current distributes across both buildings' earth networks and the connecting conductor.
4. Residual: use a fiber link, or SPDs at both cable ends bonded to the local bonding bars, as the voltage can still be kilovolts.

**Result:** inter-building copper links need both bonding and SPDs, or fiber. [Inference: values illustrative. Real earth potential rise depends on soil resistivity, electrode geometry, and the current waveform.]

#### 11.3 Example: Python Surge and Protection Calculator

```python
def tvs_current(v_oc, r_source, v_clamp):
    """Current into a TVS from a generator with open-circuit voltage v_oc."""
    return (v_oc - v_clamp) / r_source


def peak_power(v_clamp, i_pp):
    return v_clamp * i_pp


def lead_drop(l_h, di_dt):
    """Voltage across lead inductance during a transient."""
    return l_h * di_dt


def decoupling_resistor(v_trigger, v_clamp, i_secondary):
    """Minimum decoupling resistance for the primary stage to fire first."""
    return (v_trigger - v_clamp) / i_secondary


def earth_potential_rise(i_peak, r_earth):
    return i_peak * r_earth


def pulse_capacitor_reactance(c_f, f_hz):
    import math
    return 1.0 / (2 * math.pi * f_hz * c_f)


i = tvs_current(1000, 42, 20)
print(f"TVS surge current: {i:.1f} A")
print(f"TVS peak power: {peak_power(20, i):.0f} W")

# Lead inductance: 200 nH, ESD edge 30 A in 1 ns
print(f"ESD lead drop (200 nH): {lead_drop(200e-9, 30 / 1e-9) / 1e3:.1f} kV")
# Surge edge: 30 A in 8 us
print(f"Surge lead drop (200 nH): {lead_drop(200e-9, 30 / 8e-6):.2f} V")

print(f"Min decoupling R: {decoupling_resistor(600, 24, 5):.0f} Ohm")
print(f"Earth potential rise: {earth_potential_rise(30_000, 2) / 1e3:.0f} kV")
print(f"5 pF reactance at 100 MHz: {pulse_capacitor_reactance(5e-12, 100e6):.0f} Ohm")
```

**Output**

```text
TVS surge current: 23.3 A
TVS peak power: 467 W
ESD lead drop (200 nH): 6.0 kV
Surge lead drop (200 nH): 0.75 V
Min decoupling R: 115 Ohm
Earth potential rise: 60 kV
5 pF reactance at 100 MHz: 318 Ohm
```

### 12. Design Checklist

| Area | Checks |
| --- | --- |
| **Threat assessment** | Are exposure (outdoor cabling, inter-building, antennas), LPL, and required immunity levels defined? |
| **Zoning** | Are LPZ boundaries identified, and is every conductive service bonded or protected at each boundary? |
| **Bonding and earthing** | Is there a meshed equipotential network, interconnected electrodes, and low-impedance SPD earth connections? |
| **SPD selection** | Do $U_C$ (or $V_{RWM}$), $U_P$ (or $V_C$), current rating, waveform (10/350 or 8/20), and capacitance suit each interface? |
| **Coordination** | Are stages coordinated (decoupling element, cable length, or manufacturer-tested coordination)? |
| **Layout** | Are SPDs at the connector, leads minimal, and surge paths kept away from sensitive circuits? |
| **Shielding** | Are shields 360° bonded at entries and continuous through terminals? |
| **Signal integrity** | Are capacitance, series resistance, and return loss within interface limits with protection fitted? |
| **Isolation** | Are isolators, fiber, or isolated transceivers used where potential differences exceed ratings? |
| **Fail-safe behavior** | Do SPDs fail safely (thermal disconnect, fuse), and are failures visible or signaled? |
| **Verification** | Have IEC 61000-4-2, -4, -5 tests been run on the finished product, and do ports meet the required criteria? |
| **Maintenance** | Are inspection intervals, event counters, spare modules, and post-strike checks planned? |

### 13. Common Pitfalls

- Selecting an SPD on 8/20 µs ratings and applying it where 10/350 µs direct-strike currents are possible.
- Placing a TVS far from the connector, with long traces or flying leads, so lead inductance negates the clamp.
- Using large-capacitance MOVs or TVS devices on high-speed data lines, which degrades signal integrity.
- Omitting decoupling between a GDT and a TVS, so the TVS carries the full surge and fails.
- Routing the SPD's earth connection through the signal ground plane, which injects surge current into the circuitry.
- Terminating cable shields with pigtails, which removes shield effectiveness at the front of a fast transient.
- Relying on component-level ESD ratings (HBM) to claim system-level IEC 61000-4-2 compliance.
- Overlooking inter-building cables and long outdoor runs, where lightning-induced potential differences are largest.
- Using SPDs without a means of disconnection, so degraded MOVs and failed-short GDTs become a fire or availability risk.
- Protecting only the data lines and ignoring the power supply, antenna feed lines, and metallic structures that enter the same zone.
- Forgetting that fast transients couple by radiation and inductance inside the enclosure, so board layout and enclosure bonding must complement the SPDs.
- Skipping post-installation measurement of bonding resistance and SPD condition.

**Conclusion**

ESD, surge, and lightning differ in rise time, amplitude, and energy, but they share a common defense strategy: define protection zones, bond every conductive service at each zone boundary, divert transient energy to earth as close to the entry point as possible, and clamp the residual with coordinated SPD stages that suit the signal bandwidth. Component choice (GDT, MOV, TVS, steering diode arrays, thyristor protectors) follows the energy, waveform, and capacitance budget of each interface, while layout, short low-inductance connections, 360° shield terminations, and meshed bonding often decide whether the protection works in practice. For exposed inter-building runs, fiber optics and isolation remove the conductive path altogether. Verification through standardized tests, together with periodic inspection and replacement of sacrificial devices, keeps the protection effective over the life of the installation.

**Related Topics**

- Lightning Protection Zones and Risk Assessment (IEC 62305)
- Surge Protective Device Types and Coordination (IEC 61643)
- TVS Diode, GDT, MOV, and Thyristor Selection
- ESD Immunity Design and IEC 61000-4-2 Testing
- EFT/Burst Immunity and IEC 61000-4-4
- Grounding, Bonding, and Meshed Equipotential Networks
- Shield Termination and Cable Entry Bonding
- Galvanic Isolation and Isolated Transceivers
- Protection of RS-485, CAN, and Industrial Ethernet Interfaces
- Fiber-Optic Links for Inter-Building Communication
- Power Supply Surge Protection for 24 V DC and Mains Systems
- EMC Immunity Testing and Performance Criteria (IEC 61000-6-2)