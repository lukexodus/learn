## Surge Protection and Transient Suppression


### Overview

A **transient** (or surge) is a short-duration overvoltage or overcurrent event, lasting nanoseconds to milliseconds, whose amplitude far exceeds the normal operating level. PLC systems combine low-voltage semiconductor electronics (CPU, memory, communication ASICs, I/O drivers) with long field cables, inductive loads, variable frequency drives (VFDs), and exposure to lightning and utility switching. That combination makes them particularly vulnerable.

Transient protection for PLC systems has four goals:

1. **Divert** surge energy to the equipotential bonding/earthing system before it reaches sensitive circuitry.
2. **Clamp** the residual voltage to a level below the withstand level of the protected equipment.
3. **Suppress** transients generated locally by the system's own inductive loads and switching devices.
4. **Prevent** damage and nuisance faults (CPU resets, corrupted communications, spurious I/O states, silent degradation).

**Key Points**

- Surge protection is a *system* discipline: the device, its wiring, its grounding, and its coordination with other stages all determine the result.
- Protection levels are specified per standard (IEC 61643 series, UL 1449, IEC 62305), and exact behavior varies by manufacturer and product. Always verify against the datasheet.
- Surges damage equipment through overvoltage (insulation breakdown, junction failure) and through energy (thermal damage). Protective components must be selected for both.

### Transient Sources and Coupling

#### Source Categories

| Source | Typical Waveform / Character | Typical Magnitude | PLC Relevance |
| --- | --- | --- | --- |
| Direct lightning strike | 10/350 µs current | 10–200 kA | Structure, outdoor equipment, overhead lines |
| Indirect (induced) lightning | 1.2/50 µs voltage, 8/20 µs current | kV on cables, kA in surge paths | Long field cables, signal and power lines |
| Ground potential rise (GPR) | Slow, large common-mode | kV between earth points | Remote I/O, buildings with separate earths |
| Utility switching (capacitor banks, faults, load shedding) | Oscillatory (ring wave, ~kHz–100 kHz) | 1.5–6 kV | AC supply to panel |
| Inductive load switching | Spike, ns–µs rise | 300 V to several kV | Relays, solenoids, contactors, motors |
| Electrical fast transient (EFT/burst) | 5/50 ns bursts, 5 kHz or 100 kHz | 0.5–4 kV | Contactor arcing, relay chatter |
| Electrostatic discharge (ESD) | ~1 ns rise, 30/60 ns | 4–15 kV | Operator touch, HMI, connectors |
| VFD output switching | High dv/dt PWM edges | Common-mode currents, reflected-wave overvoltage | Motor cables, encoder and signal cables |

#### Coupling Mechanisms

- **Conductive coupling:** the surge travels directly on power, signal, or ground conductors.
- **Inductive coupling:** a changing current in one conductor induces voltage in a nearby loop.
- **Capacitive coupling:** a fast dv/dt injects displacement current into adjacent conductors.
- **Radiated coupling:** electromagnetic fields couple into cables acting as antennas.
- **Common-impedance (ground) coupling:** surge current flowing through shared ground impedance creates voltage differences between equipment.

The basic relationships governing transients are:

$$v = L\frac{di}{dt}$$



$$v_{induced} = M\frac{di}{dt}$$



$$E = \frac{1}{2}LI^2$$

where $L$ is inductance, $M$ is mutual inductance, and $E$ is the energy stored in an inductive load that must be dissipated when current is interrupted.

**Example**

A 10 m straight conductor has an inductance of roughly 1 µH/m, or 10 µH total. If a lightning-induced current changes at 1 kA/µs:

$$v = (10\times10^{-6}\,\text{H})\times(1\times10^{9}\,\text{A/s}) = 10\,\text{kV}$$

This is why conductor length and wiring geometry dominate surge protection performance.

### Standards Landscape

| Standard | Scope |
| --- | --- |
| IEC 61643-11 | SPDs for low-voltage power distribution (Type 1/2/3 classification) |
| IEC 61643-21 / -22 | SPDs and components for telecommunication and signaling networks |
| IEC 61643-31 | SPDs for photovoltaic DC installations |
| UL 1449 | SPDs (Type 1, 2, 3, 4, 5; VPR, nominal discharge current, SCCR) |
| IEC 62305 (-1 to -4) | Lightning protection: risk, physical protection, and electrical/electronic systems protection (LPZ concept) |
| IEC 60364-5-53, 60364-4-44 | Selection and installation of SPDs; overvoltage categories |
| IEC 60664-1 | Insulation coordination, impulse withstand voltage by overvoltage category |
| IEC 61000-4-5 | Surge immunity test (combination wave generator) |
| IEC 61000-4-4 | Electrical fast transient (burst) immunity test |
| IEC 61000-4-2 | ESD immunity test |
| IEC 61131-2 | PLC equipment requirements, including immunity test levels by port type |
| IEEE C62.41.x / C62.45 | Surge environment characterization and testing of low-voltage AC equipment |
| NFPA 70 (NEC) | Surge protective device installation requirements (Article 242 in recent editions; requirements vary by edition and jurisdiction) |

**Key Points**

- Exact test levels and requirements differ by standard edition, port type (AC power, DC power, I/O, communications), and installation environment. Consult the current edition applicable to your jurisdiction.
- UL 1449 and IEC 61643-11 classify devices differently. A UL "Type 1" is a location-based classification, while an IEC "Type 1" is a test-class classification based on the 10/350 µs lightning current waveform.

### Surge Waveforms and Test Models

The standard combination wave generator (IEC 61000-4-5) produces:

- **Open-circuit voltage:** 1.2/50 µs (front time 1.2 µs, time to half-value 50 µs)
- **Short-circuit current:** 8/20 µs
- **Effective source impedance:** 2 Ω for line-to-line coupling (typically 12 Ω for line-to-earth with an added series resistor; 42 Ω for communication and data lines)

The available short-circuit current follows from the source impedance:

$$I_{sc} = \frac{V_{oc}}{Z_{source}}$$

A 2 kV test pulse through a 2 Ω source therefore delivers a peak of about 1 kA into a short circuit.

| Waveform | Used For |
| --- | --- |
| 10/350 µs (current) | Direct lightning simulation, Type 1 / Class I SPD testing |
| 8/20 µs (current) | Induced surge, Type 2 / Class II SPD nominal discharge current In and Imax |
| 1.2/50 µs & 8/20 µs combination | Type 3 / Class III SPD and equipment immunity tests |
| 10/700 µs | Telecommunication-line surge testing |
| 5/50 ns burst | EFT immunity testing |
| 1/60 ns ESD pulse | ESD immunity testing |

### Suppression Component Technologies

#### Metal Oxide Varistor (MOV)

A zinc-oxide ceramic whose resistance falls sharply as voltage rises. Its behavior is described by:

$$I = kV^{\alpha}$$

where $\alpha$ (the nonlinearity coefficient) typically ranges from about 25 to 50 for power-grade devices, and $k$ is a device constant.

- **Strengths:** fast device-level response, high energy handling, low cost, bidirectional, and suitable for AC lines and coil suppression.
- **Limitations:** the clamping voltage rises with surge current, leakage increases with aging, and repeated surges degrade the device. Sustained overvoltage can cause thermal runaway, so quality SPD modules include a thermal disconnect.
- **Capacitance:** hundreds of pF to several nF, depending on size.

#### Gas Discharge Tube (GDT)

A sealed ceramic tube with inert gas that ionizes into an arc at a sparkover voltage. It is a *voltage-switching* (crowbar) device.

- **Strengths:** very high surge current capability, very low capacitance (typically a few pF or less), and low leakage.
- **Limitations:** sparkover voltage rises with the incoming dv/dt, response is slower than semiconductor devices, and it can suffer **follow current** on power or low-impedance DC lines, because the arc may persist after the surge ends. It therefore needs series impedance or a protective device on power lines.

#### Transient Voltage Suppressor (TVS) Diode

A silicon avalanche diode with extremely fast response (picosecond-to-nanosecond range) and a precise, low clamping voltage.

- **Strengths:** accurate clamping, very fast, ideal as a final stage near sensitive electronics.
- **Limitations:** limited energy (rated at 10/1000 µs peak pulse power $P_{PP}$, e.g., 600 W to 5 kW), so it must be preceded by a coarse stage for high-energy surges.
- **Key ratings:** reverse standoff voltage $V_{RWM}$, breakdown voltage $V_{BR}$, clamping voltage $V_C$ at peak pulse current $I_{PP}$.

#### Thyristor Surge Protective Device (TSPD)

A solid-state crowbar that turns on at a breakover voltage and holds a low on-state voltage. It is common in telecommunication-line protection, with low capacitance and moderate current capacity.

#### Spark Gap

Used in Type 1 SPDs for direct-lightning current (10/350 µs). It has very high current capability but needs follow-current limiting measures in power applications.

#### Series Elements and Filters

Resistors, PTC thermistors, inductors, and common-mode chokes limit surge current into downstream stages and help coordinate multi-stage protectors. EMC line filters address continuous high-frequency noise and do not replace SPDs for high-energy surges.

#### Comparison Table

| Technology | Response | Behavior | Energy / Current Capability | Capacitance | Typical Role |
| --- | --- | --- | --- | --- | --- |
| MOV | Fast (tens of ns, lead inductance dominates in practice) | Voltage-clamping | High | Medium–high | AC power SPDs, coil suppression |
| GDT | Slower (100 ns–µs, dv/dt dependent) | Voltage-switching (crowbar) | Very high | Very low | Primary stage on data lines, hybrid power SPDs |
| TVS diode | Fastest (ps–ns) | Voltage-clamping | Low | Low–medium | 24 V DC and data final stage |
| TSPD | Fast | Crowbar (fold-back) | Low–moderate | Low | Telecom and signal lines |
| Spark gap | µs | Voltage-switching | Very high | Very low | Type 1 lightning current arresters |

### Zone-Based Protection and Coordination

IEC 62305-4 divides a structure into **lightning protection zones (LPZ)**:

- **LPZ 0A / 0B:** outside the structure; 0A is exposed to direct strikes, 0B is protected from direct strikes but exposed to the full electromagnetic field.
- **LPZ 1, 2, 3:** progressively reduced surge environments inside the structure, with each boundary requiring bonding of all entering conductors (directly, or via an SPD for live conductors).

Protection is applied in **cascaded stages**: a coarse high-energy device at the service entrance, intermediate devices at distribution boards, and a fine device near the protected equipment.

```mermaid
flowchart LR
    A["Utility / Field Lines<br/>LPZ 0"] --> B["Service Entrance<br/>Type 1 or 1+2 SPD"]
    B -->|"Decoupling: cable length or inductor"| C["Sub-distribution<br/>Type 2 SPD"]
    C -->|"Decoupling"| D["PLC Panel Entry<br/>Type 2 or 3 SPD"]
    D --> E["24 V DC Power Supply"]
    E --> F["PLC CPU and I/O"]
    G["Field Signal Cable"] --> H["Signal SPD<br/>GDT + series Z + TVS"]
    H --> F
    B -.-> PE["Equipotential Bonding Bar"]
    C -.-> PE
    D -.-> PE
    H -.-> PE
```

#### Coordination

When multiple SPDs are installed in series, they must be *coordinated* so each stage handles its share of the energy and the upstream device does not leave the downstream device to absorb a surge beyond its rating.

- A voltage-switching device (spark gap or GDT) followed by a voltage-clamping device (MOV) commonly requires decoupling by cable length (a typical manufacturer guideline is on the order of 10 m) or by a dedicated decoupling inductor.
- Two voltage-clamping stages commonly require less decoupling (a typical manufacturer guideline is on the order of 5 m).
- These distances are guidelines that vary by product. Verify with the manufacturer's coordination data, or use products tested and certified as a coordinated set.

### Selecting Power-Line SPDs

#### Key Parameters

| Parameter | Symbol | Meaning |
| --- | --- | --- |
| Maximum continuous operating voltage | $U_c$ (IEC) / MCOV (UL) | Maximum RMS voltage the SPD can withstand indefinitely |
| Voltage protection level | $U_p$ (IEC) / VPR (UL) | Residual voltage across the SPD at nominal discharge current |
| Nominal discharge current | $I_n$ | 8/20 µs peak current the SPD survives repeatedly (e.g., 5, 10, 20 kA) |
| Maximum discharge current | $I_{max}$ | 8/20 µs peak current the SPD survives once (Type 2) |
| Impulse current | $I_{imp}$ | 10/350 µs peak current (Type 1) |
| Short-circuit current rating | SCCR / $I_{SCCR}$ | Maximum prospective fault current at the installation point |
| Temporary overvoltage withstand | $U_T$ | Behavior during sustained overvoltage (e.g., loss of neutral) |

#### Required Margins

1. **Operating voltage:** $U_c$ must exceed the maximum sustained system voltage. A common rule for a TN system is:

$$U_c \geq 1.1\,U_0$$

For a 230/400 V system ($U_0 = 230\,\text{V}$), this gives $U_c \geq 253\,\text{V}$, so a 275 V rated device is typical. IT systems require attention to line-to-line voltage under a first-fault condition.

2. **Protection level versus equipment withstand:** the effective protection level must stay safely below the equipment's impulse withstand voltage $U_w$:

$$U_{p/f} = U_p + \Delta U \leq 0.8\,U_w$$

with the lead-inductance voltage drop

$$\Delta U = L'\,\ell\,\frac{di}{dt}$$

where $L'$ is the conductor inductance per meter, $\ell$ the total connection length, and $di/dt$ the surge current rate of change. Using $L' \approx 1\,\mu\text{H/m}$ and an 8/20 µs surge of tens of kA, $\Delta U$ is often approximated at roughly 1 kV per meter of lead. [Inference: actual values depend on surge amplitude and wiring geometry.]

#### Overvoltage Categories and Impulse Withstand

Impulse withstand levels from IEC 60664-1 / IEC 60364-4-44 by system voltage and category:

| Nominal System | Cat I (Protected electronics) | Cat II (Appliances, plug-in equipment) | Cat III (Distribution boards, fixed installations) | Cat IV (Service entrance) |
| --- | --- | --- | --- | --- |
| 120/208–240 V (line-to-neutral up to 150 V) | 0.8 kV | 1.5 kV | 2.5 kV | 4 kV |
| 230/400 V (line-to-neutral up to 300 V) | 1.5 kV | 2.5 kV | 4 kV | 6 kV |

PLC power supplies and CPUs are usually designed to category II, so their power input commonly withstands 2.5 kV at 230 V. Specific products vary, so consult the product's insulation coordination data.

#### Network Types and Connection Modes

- **TN-S / TN-C-S:** SPDs may be connected line-to-PE, or line-to-neutral plus neutral-to-PE ("3+1" for three-phase).
- **TT:** a 3+1 configuration with an N-PE spark gap or GDT is common, installed in combination with residual-current device (RCD) coordination.
- **IT:** $U_c$ must reflect line-to-line voltage under a first earth fault.

IEC 60364-5-53 describes connection types (CT1 for 3+1 configurations and CT2 for all-conductors-to-PE configurations). Follow the current edition and local code.

#### Additional Selection Checks

- **Upstream overcurrent protection:** use the maximum back-up fuse or breaker stated in the SPD datasheet. It protects against SPD short-circuit failure while allowing the surge to pass.
- **Status indication and remote signaling contact:** essential for monitoring from the PLC.
- **Pluggable modules:** allow replacement of an end-of-life cartridge without rewiring.
- **Short-circuit current rating:** must exceed the available fault current at the installation point.

### Panel Layout and Installation Practices

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380" width="100%" role="img" aria-label="Coordinated surge protection layout for a PLC panel">
<rect width="800" height="380" fill="#ffffff" />
<text x="400" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">Coordinated Surge Protection Cascade (svg_diagram)</text>
<rect x="20" y="55" width="210" height="105" rx="8" fill="#fde8e8" stroke="#b91c1c" stroke-width="2" />
<text x="125" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Service Entrance</text>
<text x="125" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Type 1 / 1+2 SPD</text>
<text x="125" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Lightning current (10/350 µs)</text>
<text x="125" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Highest energy stage</text>
<rect x="295" y="55" width="210" height="105" rx="8" fill="#fff4d6" stroke="#b45309" stroke-width="2" />
<text x="400" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Sub-distribution</text>
<text x="400" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Type 2 SPD</text>
<text x="400" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">In 20 kA (8/20 µs)</text>
<text x="400" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Intermediate stage</text>
<rect x="570" y="55" width="210" height="105" rx="8" fill="#e0f2e9" stroke="#15803d" stroke-width="2" />
<text x="675" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">PLC Control Panel</text>
<text x="675" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Type 2 / 3 SPD at entry</text>
<text x="675" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Up/f ≤ 0.8 × Uw</text>
<text x="675" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Fine protection stage</text>
<line x1="230" y1="108" x2="295" y2="108" stroke="#1f2937" stroke-width="2" marker-end="url(#arr)" />
<line x1="505" y1="108" x2="570" y2="108" stroke="#1f2937" stroke-width="2" marker-end="url(#arr)" />
<text x="262" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">≥10 m</text>
<text x="262" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">or L</text>
<text x="537" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">≥5 m</text>
<text x="537" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111827">or L</text>
<line x1="125" y1="160" x2="125" y2="200" stroke="#374151" stroke-width="2" stroke-dasharray="5,4" />
<line x1="400" y1="160" x2="400" y2="200" stroke="#374151" stroke-width="2" stroke-dasharray="5,4" />
<line x1="675" y1="160" x2="675" y2="200" stroke="#374151" stroke-width="2" stroke-dasharray="5,4" />
<rect x="20" y="200" width="760" height="26" rx="4" fill="#374151" />
<text x="400" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff">Main Equipotential Bonding Bar / PE (low impedance, short leads)</text>
<rect x="20" y="265" width="210" height="70" rx="8" fill="#e8eefc" stroke="#1d4ed8" stroke-width="2" />
<text x="125" y="295" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Field Devices</text>
<text x="125" y="315" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Sensors, transmitters, drives</text>
<rect x="295" y="265" width="210" height="70" rx="8" fill="#e8eefc" stroke="#1d4ed8" stroke-width="2" />
<text x="400" y="295" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">Signal SPD</text>
<text x="400" y="315" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">GDT + series Z + TVS</text>
<rect x="570" y="265" width="210" height="70" rx="8" fill="#e8eefc" stroke="#1d4ed8" stroke-width="2" />
<text x="675" y="295" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111827">PLC I/O Module</text>
<text x="675" y="315" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Protected side</text>
<line x1="230" y1="300" x2="295" y2="300" stroke="#1f2937" stroke-width="2" marker-end="url(#arr)" />
<line x1="505" y1="300" x2="570" y2="300" stroke="#1f2937" stroke-width="2" marker-end="url(#arr)" />
<line x1="400" y1="226" x2="400" y2="265" stroke="#374151" stroke-width="2" stroke-dasharray="5,4" />
<text x="400" y="362" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111827">Shield bonded 360° at cabinet entry; total SPD earth lead length ≤ 0.5 m where practical</text>
</svg>

#### Installation Rules

1. **Install the SPD at the point of entry.** Mount it as close as practical to where the power or signal cable enters the enclosure.
2. **Minimize lead length.** Total conductor length of an SPD connection (phase lead plus earth lead) should ideally not exceed about 0.5 m (IEC 60364-5-53 guidance). Use a "V-connection" (the supply conductor passing through or beside the SPD terminals) so lead length does not add to $\Delta U$.
3. **Separate protected and unprotected wiring.** Run wiring downstream of the SPD away from upstream wiring so surge energy cannot couple around the device.
4. **Avoid loops.** Keep the SPD, its protective device, and the earth connection tight to the metal backplane to minimize loop area.
5. **Use adequate earth conductors.** Common guidance is a minimum of 16 mm² copper for Type 1 and 6 mm² copper for Type 2 SPD earth connections. Verify against local code and the datasheet.
6. **Bond to an equipotential system.** Connect the SPD earth, the cable shields, and the enclosure to the same low-impedance bonding bar. A single common bonding system avoids dangerous potential differences between equipment.
7. **Provide back-up overcurrent protection** as specified by the SPD manufacturer.

### Protecting Signal, Data, and Field Wiring

Field cables are a primary surge entry route, so analog loops, fieldbus, and Ethernet links need protection in addition to the power supply.

#### Multi-Stage Signal Protector

A typical protector for a signal line combines:

1. A **GDT** (or similar) as the coarse stage, diverting most of the energy to earth.
2. A **series impedance** (resistor, PTC, or inductor) that decouples the stages.
3. A **TVS or fast clamping diode** as the fine stage, protecting the electronics.

#### Selection Guidelines

| Parameter | Guideline |
| --- | --- |
| Working voltage | $U_c$ at least 1.1–1.2 × maximum signal voltage (e.g., 30–33 V for a 24 V loop) |
| Series resistance | Low enough to preserve signal integrity and loop compliance |
| Capacitance | Low enough for the signal bandwidth (critical for fieldbus and Ethernet) |
| Number of protected conductors | Protect each signal conductor against earth and between conductors (differential and common mode) |
| Shield handling | Terminate the shield through a low-impedance connection at the protector or cabinet entry |

**Example**

Protecting an outdoor 4–20 mA loop-powered transmitter:

- Loop supply: 24 V
- Transmitter minimum operating voltage: 12 V
- PLC analog input sense resistor: 250 Ω, giving a drop of $250\,\Omega \times 20\,\text{mA} = 5\,\text{V}$ at full scale
- Cable resistance: 50 Ω, giving a drop of $50\,\Omega\times20\,\text{mA} = 1\,\text{V}$
- Surge protectors with 2 × 4.7 Ω series resistance, giving a drop of $9.4\,\Omega\times20\,\text{mA}\approx0.19\,\text{V}$

Remaining compliance margin:

$$24 - 12 - 5 - 1 - 0.19 = 5.81\,\text{V}$$

The protector has acceptable impact on loop operation. A protector with a working voltage of about 30 V is suitable, since the 24 V supply plus tolerance stays below it.

#### Specific Protocols

- **RS-485 / Modbus RTU / PROFIBUS:** choose protectors rated for the data rate, with low capacitance per line and appropriate working voltage.
- **Ethernet (10/100/1000BASE-T):** use protectors rated for the Ethernet category and speed, since high capacitance or non-matched impedance degrades link quality. Ethernet interfaces typically include transformer isolation (commonly rated around 1.5 kV), but this is a signal isolation requirement and not a substitute for surge protection.
- **Fiber optic:** inherently immune to conducted surges, and a good choice where ground potential differences or lightning exposure are severe. Metallic strength members and armor still require bonding.

#### Cable Practices

- Use shielded, twisted-pair cable for analog and fieldbus signals.
- Terminate shields with 360° clamps to the bonding bar at cabinet entry, and avoid long "pigtail" shield connections that add inductance.
- Route power and signal cables separately and cross at right angles when unavoidable.
- Use galvanic isolators or signal conditioners where ground potential differences between devices are expected.

### Suppression of Inductively Generated Transients

When current in an inductive load (relay coil, solenoid, contactor, motor, valve) is interrupted, the collapsing magnetic field forces the current to continue, producing a voltage spike. Without suppression the voltage rises until something breaks down: contact arcing, semiconductor avalanche, or insulation failure. Arcing and EFT-type bursts also radiate into neighboring circuits.

#### Selection Guide

```mermaid
flowchart TD
    A["Inductive load switched by PLC output"] --> B{"Supply type?"}
    B -->|DC| C{"Fast drop-out required?"}
    C -->|No| D["Flyback diode across coil"]
    C -->|Yes| E["Diode + Zener or TVS across coil"]
    B -->|AC| F{"Output type?"}
    F -->|"Relay or contactor contact"| G["RC snubber or MOV across coil"]
    F -->|"Triac or SSR output"| H["RC snubber plus MOV; check leakage current"]
    D --> I["Mount at the load, leads as short as possible"]
    E --> I
    G --> I
    H --> I
```

| Load Supply | Suppression | Advantages | Trade-offs |
| --- | --- | --- | --- |
| DC coil | Flyback (freewheel) diode | Cheap; limits spike to about one diode drop | Slows drop-out considerably; polarity must be correct |
| DC coil | Diode + Zener in series | Faster drop-out than a diode alone | Zener power rating and clamping voltage must be selected carefully |
| DC coil | Bidirectional TVS | No polarity concern; fast clamping | Clamping voltage higher than a diode; slower release than a bare diode is not an issue, but energy rating must be checked |
| DC or AC coil | MOV | Bidirectional; simple | Clamp voltage must exceed supply peak; leakage and aging; adds some drop-out delay |
| AC coil | RC snubber | Controls dv/dt and limits peak; no steady-state clamp | Leakage current through the capacitor can hold in relays or false-trigger high-impedance inputs |
| Contact protection (DC) | RC network or diode at the load | Reduces contact arcing and wear | Must be sized for load current and voltage |

#### Worked Example: DC Solenoid Valve

A 24 V DC solenoid valve has a coil resistance of 80 Ω and an inductance of 100 mH.

Coil current:

$$I_0 = \frac{24\,\text{V}}{80\,\Omega} = 0.3\,\text{A}$$

Stored energy:

$$E = \frac{1}{2}LI_0^2 = \frac{1}{2}(0.1)(0.3)^2 = 4.5\,\text{mJ}$$

**With a flyback diode:** the current decays exponentially with time constant

$$\tau = \frac{L}{R} = \frac{0.1}{80} = 1.25\,\text{ms}$$

If the valve releases when current falls to 20% of its rated value:

$$t = \tau\ln\!\left(\frac{I_0}{I_{release}}\right) = 1.25\,\text{ms}\times\ln(5) \approx 2.0\,\text{ms}$$

**With a diode plus 36 V Zener:** the current ramps down roughly linearly at

$$\frac{di}{dt} \approx \frac{V_Z + V_D}{L} = \frac{36 + 0.7}{0.1} \approx 367\,\text{A/s}$$

The current must fall from 0.3 A to 0.06 A, a change of 0.24 A:

$$t \approx \frac{0.24}{367} \approx 0.65\,\text{ms}$$

This is a simplified estimate that neglects the coil resistance contribution. The Zener roughly triples the release speed, at the cost of a higher peak voltage (about 37 V, which many PLC outputs tolerate). Check that the PLC output's rated clamp voltage and the Zener's pulse rating are compatible.

**Output**

| Configuration | Peak Voltage Across Output | Approx. Release Time |
| --- | --- | --- |
| No suppression | Hundreds of volts to kV (uncontrolled) | Fastest, but with arcing/damage risk |
| Flyback diode | ≈ 24.7 V | ≈ 2.0 ms |
| Diode + 36 V Zener | ≈ 37 V | ≈ 0.65 ms |

**Note:** many PLC transistor outputs include internal clamping for small inductive loads, but with limited energy and switching-frequency ratings. Check the output module datasheet for inductive load limits and add external suppression at the load where required.

#### RC Snubber Leakage Current

An RC snubber conducts a small AC current even when the switch is open:

$$I_{leak} = V\cdot2\pi f C$$

For a 0.1 µF capacitor at 230 V, 50 Hz:

$$I_{leak} = 230\times2\pi\times50\times(0.1\times10^{-6}) \approx 7.2\,\text{mA}$$

This is enough to keep some small relays energized, to give false readings on high-impedance PLC inputs, or to trigger neon-lamp indicators. Check leakage against the load's drop-out current when using a snubber across a triac or relay output with a small load.

[Inference] Empirical contact-suppression starting values (for example, around 0.1 µF with about 100 Ω for small AC loads) are only starting points. Verify with oscilloscope measurement under actual switching conditions.

#### Placement

- Install suppression **at the load** (across the coil terminals), not at the PLC terminal, so the high-frequency loop through the long cable is eliminated.
- Use pre-built suppression modules for contactors and relays where available.
- Do not rely on a diode across the PLC output terminals of a *shared-load* circuit without confirming polarity and the effect on all connected loads.

### Variable Frequency Drives and Motor Circuits

VFDs generate high dv/dt edges and common-mode currents, and long motor cables can cause reflected-wave overvoltage at the motor terminals.

- Use **line reactors** or DC-link chokes to reduce input-side harmonic and transient severity.
- Use **output reactors or dv/dt/sine filters** for long motor cable runs.
- Use **shielded VFD cable** with the shield bonded 360° at both the drive and the motor.
- Keep VFD power cabling physically separated from PLC signal and fieldbus cabling.
- Install a power-side SPD ahead of the drive, since drive front-ends contain MOVs that are not a substitute for a properly rated SPD.

### Power Conditioning Alternatives

| Device | Function | Surge Role |
| --- | --- | --- |
| Isolation transformer | Galvanic isolation, common-mode noise attenuation | Reduces common-mode transients; does not remove differential surges alone |
| UPS (double-conversion) | Isolates load from utility; provides ride-through | Strong attenuation of utility transients; still needs SPD and proper bonding |
| Constant-voltage transformer | Voltage regulation | Limited surge protection |
| EMI/RFI line filter | Attenuates continuous high-frequency noise | Not rated for high-energy surges |

### Monitoring and Maintenance

SPD components degrade or fail after absorbing surge energy. A degraded SPD may leave the system unprotected without any visible symptom.

#### Failure Modes

- **MOV degradation:** increasing leakage and decreasing clamping effectiveness over repeated surges.
- **Thermal disconnect operation:** the SPD isolates itself and indicates end of life (status flag turns red or the remote contact changes state).
- **Short-circuit failure:** the SPD fails shorted, tripping the upstream protective device. This is why back-up overcurrent protection is mandatory.
- **Open-circuit failure:** the SPD is silently disconnected and offers no protection, so status indication is essential.

#### PLC-Based SPD Health Monitoring

Wire the SPD's remote-signaling contact to a PLC digital input. A **normally-closed** healthy-state wiring scheme also detects a broken wire as an alarm.

```iecst
PROGRAM SPD_Monitor
VAR
    SPD_Remote_OK       : BOOL;   // Mapped to digital input; TRUE = contact closed = healthy
    Reset_PB            : BOOL;   // Operator acknowledge pushbutton
    tonFault            : TON;
    SPD_Fault           : BOOL;
    SPD_Fault_Latched   : BOOL;
END_VAR

// Debounce the fault condition for 2 seconds to avoid nuisance alarms
tonFault(IN := NOT SPD_Remote_OK, PT := T#2S);
SPD_Fault := tonFault.Q;

// Latch alarm until the SPD is healthy and the operator acknowledges
IF SPD_Fault THEN
    SPD_Fault_Latched := TRUE;
END_IF;

IF Reset_PB AND SPD_Remote_OK THEN
    SPD_Fault_Latched := FALSE;
END_IF;
END_PROGRAM
```

Check the remote-contact rating (commonly specified for a low current at AC/DC voltages, often usable at 24 V DC) against the PLC input circuit.

#### Inspection and Test Practices

- **Visual inspection** of status windows during periodic maintenance, and after any known lightning storm or utility event.
- **Insulation resistance testing:** disconnect or remove SPD modules before high-voltage insulation (megger) tests, since the MOV conducts at the test voltage and will give false low readings or be stressed.
- **Thermal imaging** of SPD and connections to identify overheating.
- **Replacement** of cartridges according to manufacturer guidance, especially after a major surge event.
- **Surge counters** (where installed) provide an event record, which is useful for correlating faults with surge events.

### Immunity Testing of PLC Equipment

PLC equipment is typically tested to IEC 61131-2 using the IEC 61000-4 series. Typical test levels for industrial equipment fall in these orders of magnitude, but they differ by port type (AC power, DC power, I/O, communications), edition, and environment (zone A or B). Always consult the current standard and the PLC's declaration of conformity.

| Test | Standard | Typical Level Range |
| --- | --- | --- |
| Surge (combination wave) | IEC 61000-4-5 | 0.5–4 kV depending on port and coupling mode |
| EFT/burst | IEC 61000-4-4 | 0.5–4 kV, 5 kHz or 100 kHz repetition |
| ESD | IEC 61000-4-2 | 4–8 kV contact, 8–15 kV air |
| Ring wave | IEC 61000-4-12 | 0.5–4 kV |

**Key Points**

- Meeting these levels means the PLC *itself* tolerates the stated test pulses. Real installations can exceed them, particularly in lightning-prone sites or with long outdoor cabling.
- Acceptance criteria (A: normal operation, B: temporary degradation with self-recovery, C: intervention required) determine whether a transient may cause a restart or fault.

### Worked Example: Selecting a Panel SPD

**Scenario:** A PLC panel on a 230/400 V TN-S system. The equipment is overvoltage category II (impulse withstand $U_w = 2.5\,\text{kV}$). The panel is fed from a sub-distribution board 15 m away that already has a Type 2 SPD.

**Step 1: Operating voltage.**

$$U_c \geq 1.1\times230\,\text{V} = 253\,\text{V}$$

Select an SPD with $U_c = 275\,\text{V}$.

**Step 2: Required effective protection level.**

$$U_{p/f}\leq 0.8\times2.5\,\text{kV} = 2.0\,\text{kV}$$

**Step 3: Evaluate candidate with $U_p = 1.2\,\text{kV}$.**

*Case A, total connection length 0.5 m:*

$$\Delta U\approx 1\,\text{kV/m}\times0.5\,\text{m} = 0.5\,\text{kV}$$



$$U_{p/f} = 1.2 + 0.5 = 1.7\,\text{kV}\leq2.0\,\text{kV}\;\;\checkmark$$

*Case B, total connection length 2 m:*

$$\Delta U\approx1\,\text{kV/m}\times2\,\text{m}=2\,\text{kV}$$



$$U_{p/f} = 1.2 + 2.0 = 3.2\,\text{kV} > 2.5\,\text{kV}\;\;\times$$

**Step 4: Coordination.** The 15 m cable between the upstream Type 2 SPD and the panel SPD is typically adequate decoupling for two voltage-clamping SPDs (verify with the manufacturer's coordination data).

**Step 5: Back-up protection and monitoring.** Install the maximum back-up fuse or breaker per the datasheet, and wire the remote-signaling contact to a PLC digital input.

**Conclusion**

The same SPD passes or fails depending on installation quality. Lead length of 0.5 m gives adequate protection, while 2 m of wiring defeats it entirely. Correct installation geometry is as important as the device rating.

### Common Mistakes

| Mistake | Consequence | Correction |
| --- | --- | --- |
| Long, looped SPD leads | High $\Delta U$; equipment sees a surge above its withstand level | Mount the SPD at the entry, use V-connection, keep leads minimal |
| Protected and unprotected wiring bundled together | Surge couples around the SPD | Separate and route independently |
| Wrong $U_c$ (too low) | SPD overheats or fails under normal overvoltage | Select $U_c \geq 1.1\,U_0$ and consider temporary overvoltages |
| No back-up overcurrent device | Short-circuit failure becomes a fire hazard | Install as specified on the datasheet |
| No monitoring | Failed SPD goes unnoticed | Use status indicators and remote contacts wired to the PLC |
| Protecting power only | Surges enter through signal or fieldbus cabling | Protect each cable entering the panel |
| Shields terminated with pigtails | Shield inductance defeats the shielding | Use 360° clamps to the bonding bar |
| Ignoring snubber leakage current | Relays fail to drop out; input false triggers | Calculate $I_{leak}=V\cdot2\pi fC$ and compare with load requirements |
| Megger-testing with SPDs connected | Misleading readings; SPD stress | Remove or disconnect SPDs before insulation testing |
| Uncoordinated SPD stages | Downstream device overstressed or upstream device not operating | Provide decoupling or use certified coordinated sets |

### Design Checklist

1. Identify exposure: lightning risk, overhead lines, outdoor or inter-building cabling, and utility quality.
2. Determine the LPZ boundaries and every conductor crossing them (power, signal, communications, metallic pipes).
3. Establish overvoltage category and impulse withstand level of the equipment.
4. Select power SPDs (Type, $U_c$, $U_p$, $I_n$ or $I_{imp}$, SCCR) with adequate margin.
5. Provide protection for every signal and data line entering from outside the building or exposed to long runs.
6. Coordinate multi-stage protection using decoupling or certified sets.
7. Suppress all local inductive loads at the load terminals.
8. Design a low-impedance equipotential bonding system, with short SPD leads and 360° shield terminations.
9. Provide back-up overcurrent protection and PLC-based monitoring of SPD status.
10. Document and schedule periodic inspection and post-event checks.

**Conclusion**

Effective surge protection and transient suppression for PLC systems combine the right devices (MOVs, GDTs, TVS diodes, snubbers, flyback diodes), correct ratings and coordination, and disciplined installation: short leads, low-impedance bonding, proper shield termination, and wiring that keeps protected and unprotected conductors apart. Suppressing locally generated transients at the load and protecting all conductors that enter the enclosure keeps both the PLC electronics and the process reliable. Specific ratings, test levels, and installation distances vary by standard edition, product, and jurisdiction, so always verify against current standards and manufacturer datasheets.

**Related Topics**

- Lightning protection system design (IEC 62305) and risk assessment
- Equipotential bonding and grounding grid design for control systems
- Shielding and cable termination techniques for EMC
- EMC filter selection and common-mode choke design
- Insulation coordination and overvoltage categories
- VFD installation practices and motor cable EMC
- Galvanic isolation and signal conditioning for analog and digital I/O
- UPS and power-quality systems for control panels
- Immunity testing and pre-compliance measurements (IEC 61000-4 series)
- Condition monitoring and preventive maintenance of protective devices