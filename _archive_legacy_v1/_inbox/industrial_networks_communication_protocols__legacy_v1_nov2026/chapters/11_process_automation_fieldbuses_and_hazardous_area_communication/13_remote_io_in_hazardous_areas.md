## Remote I/O in Hazardous Areas


### Overview

Remote I/O (RIO) places input/output modules close to field instruments and links them to a controller (PLC/DCS) over a fieldbus or industrial Ethernet. This replaces long multicore home-run cables with a single network cable. In hazardous (explosive-atmosphere) areas, the I/O hardware, the field wiring, and the communication link all have to be designed so they cannot ignite a flammable gas, vapour, mist, or dust atmosphere.

Typical drivers for remote I/O in hazardous areas:

- Fewer and shorter field cables, which lowers material, installation, and certification-documentation effort.
- Faster commissioning, since loops are checked at a local marshalling point.
- Scalability, because spare capacity is added at the station rather than in a central cabinet.
- Better diagnostics (HART pass-through, channel-level fault reporting).
- Reduced interference and voltage drop on analog signals.

**Key Points**

- Hazardous-area equipment must be certified for the zone (or Class/Division) where it is installed, for the gas/dust group, and for the temperature class.
- Intrinsic safety (Ex i) is the dominant protection concept for the field side of remote I/O because it permits live work and light cabling.
- The communication backbone and the field circuits are separate engineering problems. The backbone is protected by Ex e, Ex ec/nA, Ex op, or Ex i. The field loops are almost always Ex ia or Ex ib.
- Modern designs push the hazardous/safe boundary outward. Remote I/O stations sit in Zone 2 or Zone 1 and serve Zone 0/1 field devices through intrinsically safe channels.

### Hazardous Area Fundamentals

#### Classification Systems

Areas are classified by how likely an explosive atmosphere is to be present. Two systems coexist.

| Concept | IEC/ATEX zones (gas) | IEC/ATEX zones (dust) | North American (NEC 500) |
| --- | --- | --- | --- |
| Continuous or long periods | Zone 0 | Zone 20 | Class I, Division 1 |
| Likely in normal operation | Zone 1 | Zone 21 | Class I, Division 1 |
| Not likely, short duration only | Zone 2 | Zone 22 | Class I, Division 2 |

Under NEC 505 and CEC, North America also accepts Zone 0/1/2 marking. Zone definitions are guidance-based. Frequency and duration figures (for example, Zone 1 being roughly 10–1000 h/year) are informative values from IEC 60079-10-1, and the area classification document is the authority for a given plant.

#### Gas Groups and Temperature Classes

| Gas group (IEC) | Representative gas | Ignition sensitivity | NEC Group |
| --- | --- | --- | --- |
| IIA | Propane | Least sensitive | D |
| IIB | Ethylene | Intermediate | C |
| IIC | Hydrogen, acetylene | Most sensitive | B, A |

| Temperature class | Max surface temperature |
| --- | --- |
| T1 | 450 °C |
| T2 | 300 °C |
| T3 | 200 °C |
| T4 | 135 °C |
| T5 | 100 °C |
| T6 | 85 °C |

Equipment is selected so that its maximum surface temperature stays below the auto-ignition temperature of the process medium, including under single-fault conditions where the protection concept requires it.

#### Equipment Protection Levels and ATEX Categories

| EPL | ATEX category | Typical zone suitability |
| --- | --- | --- |
| Ga / Da | 1G / 1D | Zone 0 / 20 |
| Gb / Db | 2G / 2D | Zone 1 / 21 |
| Gc / Dc | 3G / 3D | Zone 2 / 22 |

#### Reading an Ex Marking

An illustrative marking for a Zone 1 remote I/O station with intrinsically safe field outputs:



```
II 2(1) G Ex eb ib [ia Ga] IIC T4 Gb
```

- `II`: Group II (surface industries, not mines).
- `2(1) G`: Category 2 equipment for gas, with associated circuits that may connect to Category 1 (Zone 0) equipment.
- `Ex eb ib [ia Ga]`: increased safety enclosure, with level "ib" intrinsic safety for the apparatus and "ia" for the associated outputs. Square brackets denote associated apparatus installed outside the hazardous area it serves.
- `IIC`: suitable for all gas groups including hydrogen.
- `T4`: maximum surface temperature 135 °C.
- `Gb`: EPL for Zone 1.

This marking is a pattern example. The actual certificate and any "X" suffix conditions of use for a specific product take precedence.

### Protection Concepts Used with Remote I/O

| Concept | Code | Principle | Typical RIO use |
| --- | --- | --- | --- |
| Intrinsic safety | Ex ia / ib / ic (IEC 60079-11) | Limit electrical and thermal energy below ignition level | Field loops, sensors, I/O channels |
| Increased safety | Ex eb / ec (IEC 60079-7) | No arcs/sparks/hot surfaces in normal operation; robust terminals | Terminal enclosures, power distribution |
| Flameproof | Ex db (IEC 60079-1) | Enclosure contains an internal explosion | Gateways, controllers, switches |
| Pressurization | Ex pxb / pyb / pzc (IEC 60079-2) | Protective gas keeps atmosphere out | Standard (non-Ex) I/O in cabinets |
| Non-sparking / Zone 2 | Ex nA → Ex ec (IEC 60079-7) | Reduced ignition risk in normal operation | Zone 2 RIO stations, switches |
| Encapsulation | Ex mb (IEC 60079-18) | Ignition sources embedded in compound | Modules, sensors |
| Optical radiation | Ex op is / pr / sh (IEC 60079-28) | Limit optical power in fibre | Fibre backbone into hazardous area |
| Dust protection by enclosure | Ex tb / tc (IEC 60079-31) | Enclosure limits dust ingress and surface temperature | Dust-zone I/O stations |

### Intrinsic Safety for Remote I/O

#### Principle and Levels

An intrinsically safe circuit cannot release enough energy through spark or heat to ignite the specified atmosphere, in normal operation or under defined fault conditions.

| Level | Faults considered | Typical zone for the circuit |
| --- | --- | --- |
| Ex ia | Two faults, with safety factor 1.5 | Zone 0, 1, 2 |
| Ex ib | One fault, with safety factor 1.5 | Zone 1, 2 |
| Ex ic | No fault (normal operation only) | Zone 2 |

Stored energy in reactive elements is the limiting quantity:

$$E_C=\frac{1}{2}CU^2 \qquad E_L=\frac{1}{2}LI^2$$

For a linear (resistively current-limited) source, the maximum power transferable to an external load is:

$$P_o=\frac{U_oI_o}{4}$$

#### Entity Parameters

Associated apparatus (the I/O channel, barrier, or isolator) and field apparatus (transmitter, positioner, sensor) each carry certified parameters.

| Associated apparatus (output) | Field apparatus (input) |
| --- | --- |
| $U_o$ max output voltage | $U_i$ max input voltage |
| $I_o$ max output current | $I_i$ max input current |
| $P_o$ max output power | $P_i$ max input power |
| $C_o$ max external capacitance | $C_i$ internal capacitance |
| $L_o$ max external inductance | $L_i$ internal inductance |

The entity concept requires, for a loop including cable:

$$U_o\le U_i,\quad I_o\le I_i,\quad P_o\le P_i$$



$$C_i+C_{cable}\le C_o,\quad L_i+L_{cable}\le L_o$$

When several field devices share one circuit, their $C_i$ and $L_i$ values are summed. Under the IEC 60079-14 and 60079-25 rules, the $U_i/I_i/P_i$ values are checked individually against the source. When $L_{cable}$ exceeds $L_o$, the alternative inductance-to-resistance ratio method ($L_o/R_o$ versus the cable's $L'/R'$) may be used if the certificate provides it.

**Simple apparatus** (passive switches, thermocouples, RTDs, simple junction boxes) are generally accepted without their own certificate when they do not generate more than about 1.5 V, 100 mA, and 25 mW. Their temperature classification still has to be assessed, and their energy storage counts toward the circuit.

#### Worked Entity Check

**Example**

A remote I/O Ex ia IIC analog input channel supplies a 2-wire HART transmitter through 500 m of cable.

| Parameter | I/O channel (source) | Transmitter (load) | Cable (500 m) |
| --- | --- | --- | --- |
| Voltage | $U_o=25.2\ \text{V}$ | $U_i=30\ \text{V}$ |  |
| Current | $I_o=93\ \text{mA}$ | $I_i=100\ \text{mA}$ |  |
| Power | $P_o=586\ \text{mW}$ | $P_i=750\ \text{mW}$ |  |
| Capacitance | $C_o=110\ \text{nF}$ | $C_i=5\ \text{nF}$ | $200\ \text{pF/m}\to 100\ \text{nF}$ |
| Inductance | $L_o=3.8\ \text{mH}$ | $L_i=10\ \mu\text{H}$ | $1\ \mu\text{H/m}\to 500\ \mu\text{H}$ |

The checks that follow:

$$25.2\le 30,\quad 93\le 100,\quad 586\le 750$$



$$C_i+C_c=5+100=105\ \text{nF}\le 110\ \text{nF}$$



$$L_i+L_c=10+500=510\ \mu\text{H}\le 3800\ \mu\text{H}$$

All conditions pass, but capacitance has only about 5 nF of margin. Extending the cable beyond roughly 525 m would fail the check, so the design either limits cable length or selects a channel with a higher $C_o$.

A Python check for repeatable loop documentation:

```python
from dataclasses import dataclass

@dataclass
class Source:          # associated apparatus: output parameters
    Uo: float          # V
    Io: float          # mA
    Po: float          # mW
    Co: float          # nF
    Lo: float          # uH

@dataclass
class Load:            # field apparatus: input parameters
    Ui: float
    Ii: float
    Pi: float
    Ci: float
    Li: float

@dataclass
class Cable:
    length_m: float
    c_nf_per_km: float
    l_uh_per_km: float

def check(src: Source, load: Load, cable: Cable) -> bool:
    c_cable = cable.c_nf_per_km * cable.length_m / 1000
    l_cable = cable.l_uh_per_km * cable.length_m / 1000
    rows = [
        ("Uo <= Ui",    src.Uo,              load.Ui, "V"),
        ("Io <= Ii",    src.Io,              load.Ii, "mA"),
        ("Po <= Pi",    src.Po,              load.Pi, "mW"),
        ("Ci+Cc <= Co", load.Ci + c_cable,   src.Co,  "nF"),
        ("Li+Lc <= Lo", load.Li + l_cable,   src.Lo,  "uH"),
    ]
    ok = True
    for label, lhs, rhs, unit in rows:
        passed = lhs <= rhs
        ok &= passed
        print(f"{label:<12} {lhs:8.1f} {unit} <= {rhs:.1f} {unit} -> {'PASS' if passed else 'FAIL'}")
    print("Overall:", "COMPATIBLE" if ok else "NOT COMPATIBLE")
    return ok

check(
    Source(Uo=25.2, Io=93, Po=586, Co=110, Lo=3800),
    Load(Ui=30, Ii=100, Pi=750, Ci=5, Li=10),
    Cable(length_m=500, c_nf_per_km=200, l_uh_per_km=1000),
)
```

**Output**



```
Uo <= Ui         25.2 V <= 30.0 V -> PASS
Io <= Ii         93.0 mA <= 100.0 mA -> PASS
Po <= Pi        586.0 mW <= 750.0 mW -> PASS
Ci+Cc <= Co     105.0 nF <= 110.0 nF -> PASS
Li+Lc <= Lo     510.0 uH <= 3800.0 uH -> PASS
Overall: COMPATIBLE
```

The script is a documentation aid and does not replace the certified system documentation or a competent-person verification under IEC 60079-14.

#### Barriers, Isolators, and Integrated IS Channels

| Interface type | Isolation | Earthing need | Notes |
| --- | --- | --- | --- |
| Zener barrier | None (shunt diode, fuse) | High-integrity earth, typically below 1 Ω to equipotential bonding | Low cost; fuse blows on fault; a signal and the IS earth share a reference |
| Galvanic isolator | Signal and power isolation | No IS earth | Supports HART transparently, fewer ground-loop problems |
| Integrated IS channel on remote I/O | Channel-to-bus isolation (typically specified at 500 V rms for IS isolation) | Per manufacturer | Most compact; characteristics are on the module certificate |

#### Typical Signal Types

- **Digital input, NAMUR sensor (EN 60947-5-6):** nominal 8.2 V supply through about 1 kΩ. Switching thresholds are in the 1.2–2.1 mA range. Line-fault detection treats very low current (open circuit) and high current (short circuit) as faults. Exact thresholds are module-specific.
- **Analog input, 4–20 mA with HART:** loop-powered or 4-wire transmitters. NAMUR NE43 defines a valid measurement range of about 3.8–20.5 mA and failure signalling below 3.6 mA or above 21 mA.
- **Digital output, solenoid valve:** Ex ia outputs are power-limited, so the solenoid's rated power and $C_i/L_i$ must fit the channel.
- **Analog output, valve positioner:** 4–20 mA with HART.
- **Temperature, RTD/TC:** passive sensors are simple apparatus, and the module supplies a measuring current limited by IS design.
- **Frequency/pulse:** flow and speed pickups, often NAMUR-compatible.

### Remote I/O Architectures

#### Topologies

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 440" width="820" height="440" role="img">
<title>Remote I/O Across Hazardous Area Boundaries (svg_diagram)</title>
<rect x="0" y="0" width="820" height="440" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Remote I/O Across Hazardous Area Boundaries (svg_diagram)</text>
<rect x="15" y="45" width="230" height="360" rx="8" fill="#e8f2ff" stroke="#3a6ea5" stroke-width="2" />
<text x="130" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Safe Area</text>
<rect x="40" y="95" width="180" height="55" rx="5" fill="#ffffff" stroke="#3a6ea5" />
<text x="130" y="119" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PLC / DCS Controller</text>
<text x="130" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">PROFINET / PROFIBUS master</text>
<rect x="40" y="175" width="180" height="55" rx="5" fill="#ffffff" stroke="#3a6ea5" />
<text x="130" y="199" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Network Switch / Media Converter</text>
<text x="130" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Fibre / Ex-rated copper</text>
<rect x="40" y="255" width="180" height="55" rx="5" fill="#ffffff" stroke="#3a6ea5" />
<text x="130" y="279" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">24 V DC Power Supply</text>
<text x="130" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Ex-rated feed to field</text>
<rect x="40" y="335" width="180" height="50" rx="5" fill="#ffffff" stroke="#3a6ea5" />
<text x="130" y="357" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Asset Management</text>
<text x="130" y="373" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">HART / diagnostics</text>
<rect x="290" y="45" width="240" height="360" rx="8" fill="#fff6cf" stroke="#b58a00" stroke-width="2" />
<text x="410" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Zone 2 / Zone 1 Station</text>
<rect x="312" y="95" width="196" height="75" rx="5" fill="#ffffff" stroke="#b58a00" />
<text x="410" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Remote I/O Interface Module</text>
<text x="410" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Ex ec / Ex eb enclosure</text>
<text x="410" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Redundant bus and power optional</text>
<rect x="312" y="195" width="196" height="75" rx="5" fill="#ffffff" stroke="#b58a00" />
<text x="410" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Ex ia / ib I/O Modules</text>
<text x="410" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">AI-HART, DI-NAMUR, DO, AO, RTD/TC</text>
<text x="410" y="254" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Galvanic isolation per channel</text>
<rect x="312" y="295" width="196" height="75" rx="5" fill="#ffffff" stroke="#b58a00" />
<text x="410" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Ex e Terminal and Power Box</text>
<text x="410" y="338" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Cable glands, SPD, bonding</text>
<text x="410" y="354" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Light-blue IS wiring separated</text>
<rect x="575" y="45" width="230" height="360" rx="8" fill="#ffe3e0" stroke="#b03a2e" stroke-width="2" />
<text x="690" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Zone 0 / Zone 1 Field</text>
<rect x="600" y="95" width="180" height="55" rx="5" fill="#ffffff" stroke="#b03a2e" />
<text x="690" y="119" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">HART Transmitter</text>
<text x="690" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Ex ia IIC (pressure, level)</text>
<rect x="600" y="175" width="180" height="55" rx="5" fill="#ffffff" stroke="#b03a2e" />
<text x="690" y="199" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Proximity Sensor</text>
<text x="690" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">NAMUR, Ex ia</text>
<rect x="600" y="255" width="180" height="55" rx="5" fill="#ffffff" stroke="#b03a2e" />
<text x="690" y="279" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Valve Positioner</text>
<text x="690" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">4-20 mA, HART</text>
<rect x="600" y="335" width="180" height="50" rx="5" fill="#ffffff" stroke="#b03a2e" />
<text x="690" y="357" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Solenoid Valve</text>
<text x="690" y="373" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Ex ia power-limited</text>
<line x1="245" y1="202" x2="290" y2="202" stroke="#333333" stroke-width="2.5" marker-end="url(#arr)" />
<text x="267" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333333">Bus</text>
<line x1="530" y1="232" x2="575" y2="232" stroke="#0057b8" stroke-width="2.5" marker-end="url(#arr)" />
<text x="552" y="220" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#0057b8">Ex i</text>
<text x="410" y="425" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Bus link: PROFINET, PROFIBUS DP, Ethernet-APL trunk. Field links: Ex ia/ib loops.</text>
</svg>

#### Architecture Options

| Option | Remote I/O location | Hazardous-area measures | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| A. Marshalling in safe area | Control room or substation | Barriers/isolators in safe area, long IS cables to field | Mature, easy maintenance, no hazardous-area certification of I/O | Many long cables, high cabling cost, C/L limits |
| B. Zone 2 remote I/O with IS channels | Field enclosure in Zone 2 | Ex ec/nA station, IS channels into Zone 0/1 | Shorter field cables, widely supported, easier hot-swap rules | Limited to Zone 2 placement, requires Zone 2 enclosure |
| C. Zone 1 remote I/O | Field station in Zone 1 | Ex eb/db enclosure plus Ex ib/ia modules | Closest to instruments, minimal cable | More certification detail, fewer products, tighter ambient/thermal limits |
| D. Pressurized cabinet with standard I/O | Zone 1/2 | Ex p system, purge controller | Uses general-purpose I/O, flexible | Needs instrument air/inert gas, interlocks, higher operating complexity |
| E. Electronic marshalling (configurable channels) | Zone 2 enclosures | Ex ec cabinet, IS-capable channel carriers | Late-binding I/O, simplified engineering | Vendor-specific; confirm zone and group ratings per product |

Real products implement each option under their own certificates, including Zone 1 modular systems, Zone 2 modular systems, and configurable-channel systems. Vendor families are not listed here because hazardous-area ratings change between hardware revisions and must be taken from the current datasheet and certificate.

#### Design Decision Flow

```mermaid
flowchart TD
    A["Obtain area classification drawing"] --> B{"Can I/O sit in a safe area?"}
    B -- "Yes" --> C["Option A: barriers or isolators in safe area"]
    B -- "No" --> D{"Zone for the station location?"}
    D -- "Zone 2" --> E["Option B: Ex ec RIO with IS channels"]
    D -- "Zone 1" --> F{"Certified Zone 1 RIO available?"}
    F -- "Yes" --> G["Option C: Zone 1 RIO, Ex eb/ib"]
    F -- "No" --> H["Option D: pressurized cabinet, Ex p"]
    E --> I{"Field devices in Zone 0/1?"}
    G --> I
    H --> I
    C --> I
    I -- "Yes" --> J["Verify Ex ia entity parameters and cable"]
    I -- "No" --> K["Verify Ex ic or Zone 2 suitability"]
    J --> L["Check gas group and T-class"]
    K --> L
    L --> M["Select backbone: fibre, Ex copper, or APL"]
    M --> N["Document IS loops and verify per IEC 60079-14"]
```

### Communication Backbones for Hazardous-Area Remote I/O

#### PROFIBUS DP, RS-485-iS, and PROFIBUS PA

- **PROFIBUS DP (RS-485):** the standard backbone for RIO stations. In Zone 2, certified Ex ec/nA devices and cables are used.
- **RS 485-iS:** an intrinsically safe variant of the RS-485 physical layer defined in the PROFIBUS installation guideline. It carries DP into Zone 1/2 hazardous areas with IS-certified transceivers and supports transfer rates up to about 1.5 Mbit/s [Inference: confirm against the guideline revision and device certificates].
- **PROFIBUS PA (MBP, IEC 61158-2):** 31.25 kbit/s, bus-powered, usable with FISCO. DP/PA couplers or links connect PA segments to DP backbones.

#### FISCO and FNICO

The Fieldbus Intrinsically Safe Concept (FISCO) treats the whole fieldbus segment as one certified system rather than evaluating each device with entity parameters, so segment calculations are simpler. Typical FISCO requirements:

| Parameter | Typical constraint |
| --- | --- |
| Trunk plus spur cable, IIC | Up to about 1000 m total |
| Spur length | Up to about 60 m |
| Cable resistance | 15–150 Ω/km (loop) |
| Cable inductance | 0.4–1 mH/km |
| Cable capacitance | 45–200 nF/km (per FISCO cable class) |
| Device internal $C_i$, $L_i$ | Low enough to be ignored (≈ 5 nF, 10 µH) |
| Number of devices | Limited by power supply current (device current ~10–15 mA each) |

Figures are representative. The certified segment limits in IEC 60079-27 and the FISCO device certificates govern. FNICO is the non-incendive counterpart for Zone 2 and Division 2.

#### Industrial Ethernet in Hazardous Areas

- **Zone 2:** Ex ec / nA-certified switches and RIO interface modules with copper (Cat5e/6) or fibre.
- **Zone 1:** Ex db/eb enclosures for switches, or fibre-only links ending in Ex-rated media converters.
- **Fibre with optical radiation protection (Ex op is):** inherently safe from electrical sparks. The power budget is limited so that optical radiation cannot ignite the atmosphere (IEC 60079-28).
- **Redundancy:** PROFINET MRP rings, S2 and R1 redundancy, or vendor ring protocols, applied to Zone 1/2 stations where availability requirements justify it. Redundancy support varies by product.

#### Ethernet-APL and 2-WISE

Ethernet Advanced Physical Layer (Ethernet-APL) builds on 10BASE-T1L (IEEE 802.3cg), providing 10 Mbit/s full-duplex over single-pair cable up to about 1000 m on the trunk. It carries power and data together and is designed for intrinsic safety through the 2-Wire Intrinsically Safe Ethernet concept (2-WISE, IEC 60079-47).

```mermaid
flowchart LR
    A["Controller / Ethernet switch, safe area"] -->|"Ethernet trunk, up to about 1000 m"| B["APL field switch, Zone 2"]
    B -->|"Ex ia spur, up to about 200 m"| C["Transmitter, Zone 1"]
    B -->|"Ex ia spur"| D["Valve positioner, Zone 0/1"]
    B -->|"Ex ia spur"| E["Remote I/O node"]
```

- Field switches usually sit in Zone 2 and power the intrinsically safe spurs.
- Spur power is limited by the Ex ia requirement (on the order of 0.5 W for Zone 0/1 IIC-class ports [Inference: verify against the APL port profile and device certificates]).
- Ethernet-APL replaces separate fieldbus, HART, and 4–20 mA infrastructure for new field devices. Remote I/O stays relevant for conventional (non-APL) devices and is increasingly used as an APL-to-legacy bridge.

#### Other Links

- **Modbus RTU (RS-485):** used for legacy or third-party devices, typically through IS isolators or Ex-certified RS-485 repeaters.
- **Foundation Fieldbus H1:** uses the same physical layer principles as PROFIBUS PA (31.25 kbit/s, FISCO).
- **Wireless (WirelessHART, ISA100.11a):** an alternative where cabling is impractical. Radio equipment needs its own Ex certification and an energy limit under IEC 60079-0.

### Selecting and Sizing a Station

#### Power and Thermal Budget

Heat dissipated inside an enclosure raises its surface and internal temperatures, which constrains the temperature class. A first-pass estimate:

$$\Delta T\approx\frac{P_{diss}}{k\,A}$$

where $P_{diss}$ is the total dissipated power in W, $A$ is the effective enclosure surface in m², and $k$ is a heat transfer coefficient (roughly 3.5–5.5 W/(m²·K) for painted steel or plastic, depending on mounting and airflow).

**Example**

A Zone 2 station with these loads:

| Item | Power (illustrative) |
| --- | --- |
| Interface module and power modules | 20 W |
| 8 × AI-HART modules (8 channels each) | 8 × 5 W = 40 W |
| 4 × DI-NAMUR modules | 4 × 3 W = 12 W |
| 2 × DO modules | 2 × 4 W = 8 W |
| Switch and power conversion | 5 W |
| **Total** | **85 W** |

With $A=1.2\ \text{m}^2$ and $k=5.5\ \text{W/(m}^2\text{K)}$:

$$\Delta T\approx\frac{85}{5.5\times 1.2}\approx 12.9\ \text{K}$$

At a 50 °C maximum ambient the estimated surface temperature is about 63 °C, comfortably below T4 (135 °C). This is a screening calculation [Inference]. The enclosure certificate (for example, a maximum permitted dissipation for a given T-class and ambient range) governs, and component hot spots can differ from the outer-surface temperature.

#### Capacity and Loop Checks

- Maximum number of modules per station and per interface module (backplane current, bus length).
- IS channel loading: maximum loop resistance with the transmitter's minimum operating voltage.
- Segment-level limits for fieldbus (FISCO device count, spur length).
- Ambient temperature range (many Ex products are rated roughly -20 °C to +60 or +70 °C, and extended ranges are product-specific).
- Ingress protection (typically IP54 minimum for Zone 2, IP65 or higher for outdoor dust or wash-down).
- Vibration, corrosion, and UV exposure of enclosures and glands.

### Installation Practices

The governing installation standard is IEC 60079-14 (electrical installations design, selection, and erection). It is accompanied by IEC 60079-25 (intrinsically safe electrical systems), IEC 60079-17 (inspection and maintenance), and local codes such as NEC 500/504/505 or national equivalents.

#### Wiring and Segregation

- Intrinsically safe cables are often identified with light-blue sheaths or markings. The colour is conventional but not mandatory in every jurisdiction.
- Keep IS and non-IS terminals separated, typically at least 50 mm clearance between bare conductors of the two types, or fit a rigid insulating or earthed metal partition.
- Route IS cables separately from power and switching circuits to limit induced energy.
- Use cable glands and plugs certified for the enclosure's protection type.
- Seal unused entries with certified stopping plugs.
- Provide strain relief and correct entry type (thread and sealing) for the enclosure's IP rating.

#### Earthing, Bonding, and Shields

- All metallic parts are bonded to the equipotential bonding system. Zener barriers need a dedicated high-integrity earth connection.
- Cable shields in IS circuits are generally earthed at one point, usually in the safe area, to avoid circulating currents. Where equipotential bonding is effective, multiple earthing points can be acceptable. Check IEC 60079-14 and the manufacturer's instructions.
- Use certified surge protection devices (SPDs) at the zone boundary and at instrument ends in lightning-exposed sites.

#### Documentation

A compliant installation normally includes:

1. Area classification drawings (gas group, T-class, zones).
2. Equipment list with certificates and marking.
3. Loop diagrams with entity parameters and cable data.
4. IS system descriptive document or documentation per IEC 60079-25.
5. Initial inspection records (IEC 60079-17) and verification sign-off by a competent person.
6. Maintenance plan, including permitted live-work and hot-swap procedures.

### Commissioning, Maintenance, and Live Work

- **Initial inspection:** verify markings, gland types, terminal tightness, enclosure integrity, bonding, and cable identification.
- **Insulation testing:** avoid applying standard insulation testers to IS circuits or certified apparatus that could be damaged or that violate their limits. Test per manufacturer guidance and with disconnected apparatus where required.
- **Loop checks:** use IS-certified test instruments in the hazardous area. Simulation tools in the safe area can drive RIO inputs without touching the field.
- **Live work:** IS circuits generally permit live work with certified instruments, but this depends on the site's work permit rules. Non-IS circuits (Ex e, Ex d) typically require de-energisation or a gas-free permit.
- **Hot swap:** some remote I/O systems allow module replacement in Zone 1/2 under power when the certificate permits it. This capability is product-specific and is not assumed by the zone alone.
- **Periodic inspection:** frequencies follow IEC 60079-17 and the site's risk assessment, with detailed inspection of enclosures, seals, and bonding.

### Functional Safety, Diagnostics, and Security

#### Functional Safety

Safety-related I/O in hazardous areas combines explosion protection and functional safety certification:

- Fail-safe remote I/O modules certified for SIL 2/3 (IEC 61508/61511) are available in hazardous-area families.
- PROFIsafe uses a "black channel" principle. Safety telegrams ride over standard PROFIBUS/PROFINET backbones, so the explosion-protection design of the backbone is independent of the safety function.
- Safety loop calculations (PFDavg, proof-test interval) use the I/O module's safety manual, so safety and hazardous-area certificates must both be satisfied.

#### Diagnostics

- Channel-level diagnostics: wire break, short circuit, out-of-range.
- HART pass-through to asset-management tools (device configuration, calibration status).
- Network diagnostics: SNMP, PROFINET alarms, LLDP topology.
- Environmental monitoring: enclosure temperature, supply voltage.

#### Cybersecurity

Field stations are physically accessible and are often unmanned. Apply IEC 62443 concepts:

- Place remote I/O in a defined zone, with conduits to the control network protected by firewalls or managed switches.
- Disable unused ports and services, and use port security (MAC binding).
- Manage firmware updates through controlled procedures, since any hardware or firmware change can invalidate Ex certification assumptions and should follow the vendor's guidance.
- Prefer protocols with authentication where available, because plain Modbus TCP and legacy fieldbus protocols have none.

### Common Faults and Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| IS loop rejected at design review | $C_i+C_{cable}>C_o$ or $L_i+L_{cable}>L_o$ | Shorten cable, choose a higher-$C_o$ channel, split loop |
| HART communication fails or is noisy | Insufficient loop resistance, barrier or channel without HART support | Verify 250 Ω loop resistor, check HART compatibility of interface |
| Zener barrier fuse blown | Overvoltage or short in hazardous-area wiring | Check wiring, replace barrier, investigate cause |
| Intermittent channel errors | Poor earthing, shield ground loop, moisture in terminals | Test bonding, inspect IP seals and glands |
| Segment overload (fieldbus) | Too many devices or excessive spur lengths | Recalculate FISCO budget, add a segment coupler |
| Station overheats or derates | Dissipation above enclosure certificate limit | Review module count, add sunshade or reduce load |
| Network drops at cold start | Condensation, power supply inrush, marginal fibre budget | Check heaters, supply sizing, optical power |
| Hot swap triggers diagnostics storm | Module not certified for live replacement | Confirm certificate conditions and procedure |

### Emerging Trends

- **Ethernet-APL:** native Ethernet to field devices, with intrinsically safe spurs reducing dependence on traditional I/O for new instrument projects.
- **NAMUR Open Architecture (NOA):** a secondary data channel for monitoring and optimisation, often tapping HART and diagnostic data from field devices without touching the core control path.
- **Configurable or universal I/O:** channels that are software-defined per signal type, enabling late changes and lower engineering effort. Hazardous-area suitability is product-specific.
- **Modular and process-intensification plants:** skid-mounted units with pre-certified remote I/O and standardised network interfaces.
- **Wireless and battery-powered sensors:** used for brownfield expansion in hazardous areas, subject to Ex certification and energy limits.

**Conclusion**

Remote I/O in hazardous areas combines three engineering disciplines: explosion protection (zone, group, and temperature class), intrinsic-safety circuit design (entity and cable parameters), and industrial networking (backbone, redundancy, and security). The key design choices are where the I/O station sits (safe area, Zone 2, Zone 1, or pressurized), which protection concepts apply to the backbone versus the field circuits, and how the whole system is documented and verified under IEC 60079-14 and 60079-25. Product certificates, system documentation, and local regulations always take precedence over the generalized values in this reference, and behavior can vary between vendors and hardware revisions.

**Related Topics**

- Intrinsically safe system documentation and verification under IEC 60079-25
- PROFIBUS PA segment design with FISCO/FNICO calculations
- PROFIBUS RS-485-iS installation guidelines
- Ethernet-APL architecture, field switches, and port profiles
- Pressurization and purging systems (IEC 60079-2) for cabinet-based I/O
- Zone 2 and Division 2 equipment selection under IEC 60079-7 and NEC
- Optical radiation protection and fibre-optic links (IEC 60079-28)
- Functional safety (SIL) I/O with PROFIsafe in hazardous areas
- HART multiplexers and asset management in hazardous areas
- Surge protection and lightning protection for field stations
- IEC 62443 zone and conduit design for field I/O networks
- Inspection and maintenance regimes under IEC 60079-17