## PROFIBUS PA and Intrinsically Safe Networks


### Introduction

PROFIBUS PA (Process Automation) is the variant of PROFIBUS designed for process instrumentation in hazardous areas. It is not a separate data link protocol. It combines three elements:

1. The **DP-V1 protocol** (cyclic exchange, acyclic slot/index access, alarms) on top of the shared Fieldbus Data Link layer (FDL).
2. The **MBP (Manchester Bus Powered)** physical layer of IEC 61158-2, which carries data and power on one twisted pair at 31.25 kbit/s.
3. The **PA device profile**, a block-oriented model that standardizes measurement and actuation functions of transmitters and positioners.

Intrinsic safety (IS) limits the electrical energy in a circuit so that neither a spark nor a hot surface can ignite an explosive atmosphere, even under fault conditions. PA supports IS through the **FISCO** and **FNICO** models, which simplify certification of multi-drop segments.

| Element | Standard or source | Role |
| --- | --- | --- |
| PA protocol | IEC 61158 (Type 3), IEC 61784-1 (CPF 3) | DP-V1 services |
| Physical layer | IEC 61158-2 (MBP) | 31.25 kbit/s, Manchester, bus power |
| Intrinsic safety | IEC 60079-11 (Ex i), IEC 60079-27 (FISCO/FNICO) | Energy-limited installation |
| PA profile | PI PA Profile 3.x | Physical, transducer, and function blocks |
| Installation | PI guidelines, IEC 60079-14 | Design, cabling, grounding |

**Key Points**

- A PA segment attaches to a DP network through a **segment coupler** or a **DP/PA link**, so the DP master reaches PA devices with ordinary DP-V1 services.
- IS is a property of the whole segment (supply, cable, terminators, devices), not of a single device. Certificates, approvals, and local regulations govern each installation.
- Numeric limits below are typical planning values. Always verify them against device certificates, coupler datasheets, and the current PI and IEC documents.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="760" height="340" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">PA Segment in a Hazardous Area (svg_diagram)</text>
<rect x="20" y="60" width="130" height="50" fill="#dbeafe" stroke="#1e40af" />
<text x="85" y="82" text-anchor="middle" fill="#111111">DP master</text>
<text x="85" y="98" text-anchor="middle" fill="#111111">(safe area)</text>
<rect x="200" y="60" width="150" height="50" fill="#e5e7eb" stroke="#374151" />
<text x="275" y="82" text-anchor="middle" fill="#111111">DP/PA link or</text>
<text x="275" y="98" text-anchor="middle" fill="#111111">segment coupler + supply</text>
<line x1="150" y1="85" x2="200" y2="85" stroke="#1e40af" stroke-width="2" />
<text x="175" y="78" text-anchor="middle" fill="#1e40af" font-size="10">RS-485</text>
<line x1="400" y1="20" x2="400" y2="320" stroke="#b91c1c" stroke-width="2" stroke-dasharray="6 4" />
<text x="400" y="336" text-anchor="middle" fill="#b91c1c" font-size="11">Hazardous area boundary</text>
<line x1="350" y1="85" x2="470" y2="85" stroke="#166534" stroke-width="3" />
<text x="410" y="76" text-anchor="middle" fill="#166534" font-size="10">MBP trunk</text>
<rect x="470" y="60" width="110" height="50" fill="#dcfce7" stroke="#166534" />
<text x="525" y="82" text-anchor="middle" fill="#111111">Field barrier</text>
<text x="525" y="98" text-anchor="middle" fill="#111111">/ junction box</text>
<rect x="620" y="130" width="110" height="36" fill="#fef3c7" stroke="#92400e" />
<text x="675" y="153" text-anchor="middle" fill="#111111">Pressure Tx</text>
<rect x="620" y="180" width="110" height="36" fill="#fef3c7" stroke="#92400e" />
<text x="675" y="203" text-anchor="middle" fill="#111111">Temperature Tx</text>
<rect x="620" y="230" width="110" height="36" fill="#fef3c7" stroke="#92400e" />
<text x="675" y="253" text-anchor="middle" fill="#111111">Valve positioner</text>
<line x1="580" y1="85" x2="600" y2="85" stroke="#166534" stroke-width="2" />
<line x1="600" y1="85" x2="600" y2="248" stroke="#166534" stroke-width="2" />
<line x1="600" y1="148" x2="620" y2="148" stroke="#166534" stroke-width="2" />
<line x1="600" y1="198" x2="620" y2="198" stroke="#166534" stroke-width="2" />
<line x1="600" y1="248" x2="620" y2="248" stroke="#166534" stroke-width="2" />
<text x="590" y="270" text-anchor="middle" fill="#166534" font-size="10">IS spurs</text>
<rect x="470" y="200" width="90" height="40" fill="#f3e8ff" stroke="#6b21a8" />
<text x="515" y="217" text-anchor="middle" fill="#111111">Terminator</text>
<text x="515" y="232" text-anchor="middle" fill="#111111">100 ohm + 1 uF</text>
<line x1="525" y1="110" x2="515" y2="200" stroke="#6b21a8" stroke-dasharray="4 3" />
</svg>

---

### Hazardous Areas and Explosion Protection Basics

#### Why Explosions Occur

An explosion needs fuel (gas, vapor, or dust), an oxidizer (air), and an ignition source. Explosion protection removes or limits one of these. Intrinsic safety targets the **ignition source** by limiting voltage, current, power, and stored energy (capacitance and inductance).

#### Zones (IEC / ATEX) and Divisions (NEC)

| Gas atmosphere | IEC/ATEX zone | NEC 500 division | Presence of explosive atmosphere |
| --- | --- | --- | --- |
| Continuous or long periods | Zone 0 | Division 1 | Normal operation, frequent |
| Likely in normal operation | Zone 1 | Division 1 | Occasional |
| Unlikely, short duration only | Zone 2 | Division 2 | Abnormal conditions only |

Equivalent dust zones are 20, 21, and 22. Regional regulations differ (IECEx, ATEX, NEC/CEC), and the mapping between zones and divisions is approximate.

#### Gas Groups and Temperature Classes

| Gas group (IEC) | Representative gas | Ignition energy |
| --- | --- | --- |
| IIC | Hydrogen, acetylene | Lowest (most easily ignited) |
| IIB | Ethylene | Medium |
| IIA | Propane | Highest of the three |
| I | Methane (mining) | Mining applications |

Temperature class (T1 to T6) limits the maximum surface temperature of equipment, from 450 °C (T1) down to 85 °C (T6).

#### Protection Types Relevant to PA

| Type | Code | Principle | PA use |
| --- | --- | --- | --- |
| Intrinsic safety | Ex ia / ib / ic | Energy limitation | Field devices, spurs, FISCO segments |
| Increased safety | Ex e | No arcs, sparks, or hot spots in normal operation | Trunk cabling, junction boxes |
| Flameproof enclosure | Ex d | Contains an internal explosion | Some devices and enclosures |
| Non-sparking | Ex nA | Reduced ignition likelihood in Zone 2 | Zone 2 installations |
| Encapsulation | Ex m | Excludes the atmosphere from ignition parts | Some electronics |

**Levels of protection for intrinsic safety:**

| Level | Fault tolerance | Typical zone |
| --- | --- | --- |
| Ex ia | Safe with two independent faults | Zone 0, 1, 2 |
| Ex ib | Safe with one fault | Zone 1, 2 |
| Ex ic | Safe in normal operation only | Zone 2 |

---

### MBP Physical Layer in Detail

#### Signaling

MBP superimposes data on the supply current. The transmitting device modulates its current draw by about ±9 mA, which the network converts to a signal voltage across the trunk termination and the source impedance.

| Parameter | Value |
| --- | --- |
| Data rate | 31.25 kbit/s (fixed) |
| Encoding | Manchester II (biphase-L), self-clocking, DC-free |
| Modulation | About ±9 mA current modulation (18 mA peak-to-peak) |
| Signal amplitude | About 0.75 to 1.0 V peak-to-peak on the line |
| Supply | 9 to 32 V DC (non-Ex). Ex segments are limited by the IS supply. |
| Frame | Preamble, start delimiter, data (FDL frame), end delimiter |

Manchester encoding places a transition in the middle of every bit cell, so the average level is zero and the DC supply can share the same wires. The receiver recovers the clock from the transitions. The bit time is:

$$t_{bit} = \frac{1}{31250\ \text{Hz}} = 32\ \mu\text{s}$$

#### Cable (Type A)

| Parameter | Typical value |
| --- | --- |
| Construction | Shielded twisted pair |
| Characteristic impedance | About 100 ohm at 31.25 kHz (range 80 to 120 ohm) |
| Loop resistance | About 44 ohm/km (max 50 ohm/km commonly cited) |
| Attenuation | Below about 3 dB/km at 39 kHz |
| Wire cross-section | About 0.8 mm² (18 AWG) |
| Jacket color | Blue for IS circuits (commonly, by convention) |

#### Segment Length and Topology

| Installation | Typical maximum trunk length |
| --- | --- |
| Non-Ex, Type A | Up to about 1900 m (total, trunk plus spurs) |
| Ex-ia IIC (FISCO) | Up to 1000 m total |
| Ex-ia IIB (FISCO) | Up to 1000 m total |

Topologies are **line** (devices tapped from the trunk), **tree** (junction box or field barrier at the trunk end feeding spurs), **star**, and combinations. Spur length limits depend on the number of spurs and the IS concept:

| Number of spurs | Typical maximum spur length (IEC 61158-2 guideline) |
| --- | --- |
| 1 to 12 | 120 m |
| 13 to 14 | 90 m |
| 15 to 18 | 60 m |
| 19 to 24 | 30 m |
| 25 to 32 | 1 m |

These spur values are commonly cited planning tables. Treat them as indicative, and confirm the exact figures in the current guideline and the IS concept that applies.

#### Termination

An MBP trunk is terminated at **both ends** with a passive network of 100 ohm in series with 1 µF. The capacitor blocks the DC supply, while the resistor matches the cable impedance at signal frequencies. Spurs are never terminated. Many couplers, field barriers, and junction boxes have one terminator integrated, so only one end may need an extra external terminator.

**Example of a termination fault:** A third terminator connected at a spur lowers the signal amplitude and distorts the waveform. The symptom is intermittent devices, especially those farthest from the supply. A missing terminator produces reflections and high jitter.

#### Bit Timing and Frame Duration

A PA frame includes the preamble, start delimiter, FDL frame characters, and end delimiter. Each FDL character (11 bits in DP) is carried as 11 Manchester-coded bits:

$$t_{char} = 11 \cdot 32\ \mu\text{s} = 352\ \mu\text{s}$$

A 13-character cyclic telegram takes about 4.6 ms. This is why PA is much slower than RS-485 DP, and why a DP/PA link with a faster DP backbone and its own PA-side master is used in larger installations.

---

### Bus Power and Current Budget

Each PA device draws a quiescent current from the segment, typically 10 to 20 mA. The supply (in the coupler or power conditioner) must deliver the sum of all device currents, plus reserve.

$$I_{total} = \sum_{i=1}^{N} I_{device,i}$$



$$V_{end} = V_{supply} - I_{total} \cdot R_{loop}, \qquad R_{loop} = r \cdot L$$

where $r$ is the loop resistance per kilometer and $L$ is the trunk length. The device at the far end must still see at least its minimum operating voltage (typically about 9 V).

For an IS segment, the power supply limits both voltage and current, so the number of devices is bounded:

$$N_{max} = \left\lfloor \frac{I_{supply} - I_{reserve}}{I_{device}} \right\rfloor$$

**Example.** An IIC FISCO supply provides 13.5 V and 110 mA. Devices draw 12 mA each, and the plant wants 20% reserve for future devices. The trunk is 400 m of Type A cable at 44 ohm/km.

- Usable current with reserve: $110 \times 0.8 = 88\ \text{mA}$
- $N_{max} = \lfloor 88 / 12 \rfloor = 7$ devices
- $R_{loop} = 0.4 \times 44 = 17.6\ \Omega$
- At 84 mA (7 devices): $V_{drop} = 0.084 \times 17.6 \approx 1.5\ \text{V}$
- $V_{end} \approx 13.5 - 1.5 = 12.0\ \text{V}$, above the typical 9 V minimum, so the voltage margin is acceptable.

The current limit, not the voltage drop, restricts the device count in this example. Higher-power supplies for Ex-e trunks with IS spurs (typically 350 to 500 mA or more) allow more devices per segment.

The **FDE (Fault Disconnection Electronics)** current of each device also counts in some coupler specifications. FDE is a device feature that disconnects a faulty device from the bus, and its specified fault current must be included where the coupler datasheet requires it.

```python
# Illustrative PA segment current and voltage budget check.
# Educational sketch only: real limits come from coupler and device certificates.

def pa_segment_check(v_supply, i_supply_ma, device_ma_list,
                     length_m, r_ohm_per_km=44.0, v_min=9.0, reserve=0.2):
    i_total = sum(device_ma_list)
    i_budget = i_supply_ma * (1 - reserve)
    r_loop = r_ohm_per_km * length_m / 1000.0
    v_end = v_supply - (i_total / 1000.0) * r_loop
    return {
        "i_total_ma": i_total,
        "i_budget_ma": round(i_budget, 1),
        "current_ok": i_total <= i_budget,
        "v_end": round(v_end, 2),
        "voltage_ok": v_end >= v_min,
    }

if __name__ == "__main__":
    print(pa_segment_check(13.5, 110, [12] * 7, 400))
```

---

### Intrinsic Safety Concepts

#### Entity Concept

In the classic **entity concept**, each apparatus (barrier, cable, field device) is certified with its own parameters. The installation is safe if:

$$U_o \le U_i, \qquad I_o \le I_i, \qquad P_o \le P_i$$



$$C_i + C_{cable} \le C_o, \qquad L_i + L_{cable} \le L_o$$

where the subscript $o$ denotes the output (safe area side) parameters of the associated apparatus (the supply or barrier), and $i$ denotes the input parameters of the field devices (maximum voltage, current, power, and internal capacitance and inductance). For a multi-drop bus, the sums of all device capacitances and inductances plus the cable values must stay below the supply's limits, and the current and power limits must cover all devices. This makes planning and documentation demanding.

#### FISCO (Fieldbus Intrinsically Safe Concept)

FISCO simplifies IS planning by fixing rules for the supply, cable, terminators, and devices, so **any FISCO-certified components can be combined** without a per-project entity calculation.

| Rule | Description |
| --- | --- |
| Single source | Exactly one active power supply (the coupler or barrier) per segment. Devices are passive current sinks and must not feed energy into the bus. |
| Device parameters | Each device is certified with maximum input values ($U_i$, $I_i$, $P_i$), with $C_i$ and $L_i$ effectively negligible (below 5 nF and 10 µH). |
| Supply limits | The supply output must remain within the FISCO limits for the gas group |
| Cable parameters | Loop resistance 15 to 150 ohm/km, inductance 0.4 to 1 mH/km, capacitance 45 to 200 nF/km, trunk length up to 1000 m, spur length up to 60 m |
| Termination | Both trunk ends terminated with a passive network, whose capacitance is limited (typically 2.2 µF max total) |
| Total length | Trunk plus all spurs, up to 1000 m for IIC and IIB (values from IEC 60079-27, verify in the current edition) |

Typical FISCO supply limits (illustrative; check IEC 60079-27 and the certificates):

| Gas group | Supply voltage $U_o$ | Supply current $I_o$ (typical) | Power $P_o$ |
| --- | --- | --- | --- |
| IIC | Up to 17.5 V | 110 to 128 mA, depending on voltage | About 2 W or less |
| IIB | Up to 17.5 V | Up to about 250 to 380 mA | About 5.32 W or less |

The FISCO device count follows from the supply current, as in the current budget above. The higher IIB power allows more devices per segment than IIC.

#### FNICO (Fieldbus Non-Incendive Concept)

FNICO applies the FISCO philosophy to **non-incendive** (Zone 2, Division 2) installations. It uses similar rules with somewhat relaxed limits, and it is used where Ex nL / Ex ic protection is sufficient. It allows more power and often more devices per segment than an Ex ia FISCO segment, at the cost of a lower level of protection.

#### Comparison of Concepts

| Aspect | Entity | FISCO | FNICO |
| --- | --- | --- | --- |
| Certification | Per apparatus, calculated per project | Pre-certified components combine freely | Pre-certified for non-incendive use |
| Cable parameters | Calculated ($C_{cable}$, $L_{cable}$) | Fixed permitted ranges | Similar ranges |
| Max power | Per supply | Limited (about 1.2 to 5.3 W depending on group) | Higher permitted |
| Typical zone | 0, 1, 2 | 0, 1, 2 (ia/ib) | 2 |
| Planning effort | High | Low | Low |
| Device count | Limited by C and L sums | Limited by supply current | Limited by supply current |

**Practical implication:** Standard FISCO limits allow roughly 4 to 9 devices per IIC segment because of the roughly 110 mA current limit. This is often too few for economical plant layouts, so designers use non-IS trunks (Ex e) with **field barriers** that supply IS spurs.

---

### Installation Architectures for Hazardous Areas

#### Architecture Options

| Architecture | Description | Typical use |
| --- | --- | --- |
| **Ex-i FISCO trunk** | The entire segment, from the coupler in the safe area to the devices, is intrinsically safe | Small clusters, Zone 0 devices |
| **Ex-e trunk with Ex-i spurs (field barrier concept)** | A high-power trunk (Ex e or non-Ex in Zone 2) feeds a field barrier in the hazardous area. The barrier provides current-limited IS spurs. | Large plants, many devices per segment |
| **Non-IS with Zone 2 protection (Ex nA / Ex ic)** | Trunk and devices use Ex nA or Ex ic methods | Zone 2 plants |
| **Fiber or Ethernet-APL backbone** | Longer distances or higher bandwidth to the field | New or expanded plants |

```mermaid
flowchart LR
    subgraph SAFE["Safe area"]
        PLC["PLC / DP master"]
        PSU["Power conditioner + DP/PA link"]
    end
    subgraph HAZ["Hazardous area"]
        FB1["Field barrier 1 (Ex e trunk, Ex i spurs)"]
        FB2["Field barrier 2"]
        T1["Transmitter (Ex ia)"]
        T2["Transmitter (Ex ia)"]
        V1["Positioner (Ex ib)"]
        T3["Transmitter (Ex ia)"]
    end
    PLC -->|"RS-485 or fiber"| PSU
    PSU -->|"MBP trunk, Ex e, 100 ohm + 1 uF terminated"| FB1
    FB1 -->|"Trunk continues"| FB2
    FB1 -->|"IS spur"| T1
    FB1 -->|"IS spur"| T2
    FB1 -->|"IS spur"| V1
    FB2 -->|"IS spur"| T3
```

#### Field Barrier Concept

A field barrier (or IS spur module) sits at the end of the trunk in the hazardous area. It provides:

- **Galvanic or energy-limiting separation** between the high-power trunk and each IS spur
- **Short-circuit protection per spur**, so that a shorted spur does not bring down the trunk
- **IS spur outputs**, each meeting the FISCO or entity limits (typically about 40 to 60 mA per spur)
- A **terminator** for the trunk

This allows more devices per segment and lets maintenance staff work on devices in Zone 1 or 0 with live-work permission (live work rules are jurisdiction specific). The barrier itself is certified (for example Ex e / Ex nA / Ex ia outputs), and its documentation states which zones it may be installed in.

#### Power Conditioner and Redundancy

| Component | Function |
| --- | --- |
| **Power conditioner** | Provides the DC supply to the trunk with an impedance that lets the signal appear on the line. It isolates the supply from the signal, so the current modulation is not shunted. |
| **Redundant power supplies** | Two supplies feed the trunk through diode decoupling, for high availability |
| **Segment protector** | Limits the spur current on a short circuit |
| **Surge protection** | Protects outdoor and long trunk installations against induced surges |
| **Diagnostic module** | Continuously monitors signal quality, voltage, current, and termination |

---

### PA Device Profile

#### Block Model

The PA profile (PROFIBUS Profile for Process Control Devices) defines standardized blocks that hold a device's parameters:

| Block | Role | Examples |
| --- | --- | --- |
| **Physical Block (PB)** | Device-wide data | Identification, hardware and software revision, write protection, diagnostics, device status |
| **Transducer Block (TB)** | Interface to the sensor or actuator | Linearization, calibration, damping, valve travel, and other manufacturer- or profile-specific data |
| **Function Block (FB)** | Standardized signal processing | Analog Input (AI), Analog Output (AO), Discrete Input (DI), Discrete Output (DO), Totalizer |

The **Analog Input (AI)** function block reads the transducer value, scales it, applies limits and alarms, and outputs the process value with status. The **Analog Output (AO)** block receives the setpoint from the controller and passes it to the actuator's transducer block.

```mermaid
flowchart LR
    S["Sensor"] --> TB["Transducer Block"]
    TB --> AI["Function Block: AI (scaling, limits, alarms)"]
    AI -->|"OUT: 5 bytes (float + status)"| BUS["Cyclic data to master"]
    PB["Physical Block (device identity, status)"] -.-> TB
    PB -.-> AI
```

#### Cyclic Data Format

Cyclic process values use a **5-byte** structure:

| Bytes | Content |
| --- | --- |
| 1 to 4 | Measured or set value, IEEE 754 single-precision floating point |
| 5 | Status byte |

The status byte encodes the **quality** and **limits**:

| Bits | Field | Meaning |
| --- | --- | --- |
| 7 to 6 | Quality | 00 = bad, 01 = uncertain, 10 = good (non-cascade), 11 = good (cascade) |
| 5 to 2 | Sub-status | Detail, such as sensor failure, out of service, or maintenance demanded |
| 1 to 0 | Limits | 00 = OK, 01 = low limited, 10 = high limited, 11 = constant |

The controller can therefore judge measurement validity in the cyclic telegram without reading separate diagnostics. Applications typically use "good", "uncertain", or "bad" quality to decide whether to use a value, hold the last value, or trigger a fallback.

**Example:** The value `42.5` in IEEE 754 single precision is `0x422A0000`. With a status byte `0x80` (good, non-cascade, no sub-status, not limited), the 5 bytes on the bus are `42 2A 00 00 80`.

#### Acyclic Access

Parameters (ranges, units, calibration, alarm limits) are read and written through **DP-V1** services with slot and index addressing. The slot identifies a block instance, and the index identifies a parameter within the block. The standard PA profile defines the parameter layout of the standard blocks, so a generic tool can read them across vendors. Manufacturer-specific parameters are described by the device's EDD or DTM.

#### Device Description and Integration

| Technology | Use |
| --- | --- |
| **GSD** | Cyclic configuration (module identifiers for AI, AO, DI, DO, Totalizer) and bus parameters |
| **EDD** | Text-based description of parameters, menus, and methods for asset management |
| **FDT/DTM** | Vendor software components hosted in an FDT frame application |
| **FDI** | Unified device integration package that combines EDD and UI elements |
| **Profile-conformant devices** | Certified by PI to meet the PA profile, and can be exchanged with limited engineering effort |

#### Device Addressing and Replacement

PA devices are addressed 0 to 125 (default 126 when not configured). The `Set_Slave_Add` service and engineering tools assign an address. Many PA devices support **identification and maintenance** data and an **ident number** that lets a replacement device of the same profile ident number substitute a device from another vendor (profile ident numbers such as `0x9700` variants exist for generic profile-based operation, verify the current PI list).

---

### Coupling PA to DP

#### Segment Coupler

A segment coupler converts between RS-485 and MBP at the physical layer. It is **protocol-transparent**, so the DP master addresses PA devices directly as DP slaves.

| Property | Description |
| --- | --- |
| DP side baud rate | Fixed at 93.75 kbit/s (some couplers support 45.45 kbit/s) |
| PA side baud rate | 31.25 kbit/s |
| Devices per coupler | Limited by the PA segment and the current budget |
| Network impact | The whole DP network must run at the coupler's rate, so cycle time grows |
| Cost and simplicity | Low cost and simple |

#### DP/PA Link

A DP/PA link is a **gateway** with its own master on the PA side. It appears to the DP master as **one slave** (or a modular slave) that contains the PA devices' data.

| Property | Description |
| --- | --- |
| DP side baud rate | Up to 12 Mbit/s, chosen freely |
| PA side | The link's internal master polls PA devices at 31.25 kbit/s |
| Advantage | The fast DP backbone is decoupled from PA timing. Many PA segments can attach to one DP network. |
| Cost | Higher than a coupler, and it requires link-specific configuration |
| Address space | The link consumes one or a few DP addresses. PA device addresses live behind it. |

**Cycle time comparison (illustrative).** A PA segment with 10 devices, each with 5 bytes of input, is polled at 31.25 kbit/s. Each exchange takes roughly 20 ms including the overhead, so a PA cycle is about 200 ms. With a segment coupler at 93.75 kbit/s on the DP side, the whole DP bus experiences the slower rate. With a DP/PA link, the DP network runs at 1.5 Mbit/s or 12 Mbit/s, and the link buffers PA data. The actual times depend on the link implementation.

---

### Grounding, Shielding, and EMC in Hazardous Areas

| Practice | Rationale |
| --- | --- |
| Keep the signal pair **floating** relative to ground | IS and signal integrity require isolation. Grounding a signal wire may disable IS protection or the signal. |
| Never use the shield as a conductor for signals or supply | The shield only protects against interference |
| Ground the shield at **one point directly** (usually at the safe area or the barrier) and capacitively at other points where required | Avoids ground-loop currents while keeping high-frequency shielding. Follow the plant's Ex grounding concept (IEC 60079-14). |
| Maintain **potential equalization** between hazardous-area equipment | Prevents dangerous potential differences and sparking |
| Separate IS and non-IS cables | IS cables must not mix with non-IS circuits in the same cable or duct compartment, unless the standard's separation rules are met |
| Mark IS cables and equipment | Blue markings are commonly used, and marking supports safe maintenance |
| Use appropriate cable glands and enclosures | Certification and ingress protection must match the zone |
| Add surge protection where lightning exposure exists | Protects devices, but the protector must also be suitable for the Ex application |

---

### Design and Commissioning Workflow

1. **Classify the area:** Determine zones, gas group, and temperature class from the plant's hazardous area classification documents.
2. **Select the concept:** FISCO segment, Ex-e trunk with field barriers, or Zone 2 concepts, based on the device count and zones.
3. **Select certified components:** Verify the certificates of couplers, power conditioners, barriers, devices, and cable for the zone, group, and temperature class.
4. **Calculate the segment:** Current budget with reserve, end-of-line voltage, total cable and spur lengths, and the number of devices, as shown earlier.
5. **Plan the topology and termination:** Two terminators only, at the trunk ends. No terminators on spurs.
6. **Define grounding and shielding:** Follow the site's Ex grounding concept.
7. **Configure the DP side:** Choose a coupler (93.75 kbit/s) or a DP/PA link, and set the addresses.
8. **Integrate devices:** Import GSD files, load EDD or DTM packages, and set the addresses and parameters.
9. **Commission and verify:** Check cable insulation, shield continuity, terminator values, supply voltage at the last device, signal amplitude, and noise. Record a baseline.
10. **Document:** Keep the IS documentation (segment calculation or FISCO compliance, certificates, drawings) as the regulations require.

**Example: Segment verification checklist**

| Check | Typical acceptance (verify against the guideline) |
| --- | --- |
| Supply voltage at the last device | At or above the device minimum (about 9 V) with margin |
| Signal amplitude at the receiver | About 0.75 to 1.0 V peak-to-peak (lower limits about 350 mV, per the guideline) |
| Signal to noise | Good margin as specified by the tester |
| Termination | Exactly two terminators, values near 100 ohm plus 1 µF |
| Insulation resistance | Meets the site standard between conductors and shield |
| Total current | Below the supply limit with reserve |

---

### Diagnostics and Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Devices drop out or are intermittently missing | Missing or extra terminator, low supply voltage, excessive cable length, water in a junction box | Verify termination and supply voltage at the last device, inspect junction boxes and cable glands |
| No communication on the whole segment | No supply, shorted trunk, coupler fault, reversed polarity at a polarity-sensitive component | Measure the supply, check for a short, and check the coupler and wiring |
| One device faulty affects all | Faulty device draws excess current or a spur is shorted without a short-circuit protector | Use spur short-circuit protection (field barrier or segment protector), and disconnect the device |
| Low signal amplitude | Overload, too many devices, wrong cable, high contact resistance, or an extra terminator | Reduce the load, verify the cable type, and inspect the connections |
| High noise or jitter | EMC, poor shield connection, or cable next to power lines | Improve shielding and separation, and verify the grounding |
| Devices show "bad" or "uncertain" quality | Sensor fault, device in a maintenance or out-of-service mode, or a configuration issue | Read the physical block diagnostics through DP-V1 and the device's EDD or DTM |
| Slow acyclic access | Low PA data rate and many devices, or a slow coupler | Use a DP/PA link, and reduce the acyclic load |
| Repeated alarms | Alarm limits misconfigured or alarms not acknowledged | Review the alarm configuration and the acknowledge logic |

**Tools:** Handheld PA testers and segment diagnostics modules (voltage, current, signal amplitude, noise, and jitter), protocol analyzers, and asset management software using EDD/DTM/FDI.

**Key Points**

- Most PA problems are physical: termination, supply voltage, shielding, and water ingress in junction boxes.
- The IS documentation and certificates are part of the installation. Modifying a segment (adding a device or changing a cable) requires re-verifying the IS proof.
- Live work in hazardous areas is governed by local regulations and the permit system, so follow the site procedures.
- Behavior and limits vary by vendor and standard edition, so treat the tables as planning aids.

---

### Evolution: Ethernet-APL

**Ethernet-APL (Advanced Physical Layer)** is a two-wire Ethernet physical layer (IEEE 802.3cg, 10BASE-T1L, with additional APL specifications for power and intrinsic safety) that supports 10 Mbit/s over up to 1000 m of cable, with power delivered on the same pair and Ex-i-capable port profiles. It can carry PROFINET, and other protocols, to field instruments in hazardous areas.

| Aspect | PROFIBUS PA (MBP) | Ethernet-APL |
| --- | --- | --- |
| Data rate | 31.25 kbit/s | 10 Mbit/s full duplex |
| Cable length | Up to about 1000 to 1900 m | Up to about 1000 m |
| Power and data | Same pair | Same pair |
| Intrinsic safety | FISCO/FNICO | Ex-i port profiles (for example via the Two-Wire Intrinsically Safe Ethernet approach, 2-WISE, in IEC TS 60079-47) |
| Protocol | DP-V1 with the PA profile | PROFINET, EtherNet/IP, HART-IP, OPC UA (through the corresponding stacks) |
| Topology | Line, tree, star | Trunk-and-spur with field switches |

Whether and when a plant migrates from PA to Ethernet-APL depends on the installed base, the lifecycle plans, and the economics. Existing PA segments continue to operate, and gateways permit gradual migration.

---

### Conclusion

PROFIBUS PA delivers process instrumentation over a two-wire, bus-powered MBP segment that reuses the DP-V1 protocol and adds a block-oriented device profile. Intrinsic safety is obtained through the FISCO and FNICO concepts or through the entity approach, and larger installations combine high-power Ex-e trunks with field barriers that supply IS spurs. Reliable operation depends on a correct current and voltage budget, exactly two terminators, disciplined grounding and shielding, and complete IS documentation. The DP/PA link or segment coupler determines how the segment integrates with the DP backbone, and Ethernet-APL provides the successor path for new process installations.

**Related Topics**

- PROFIBUS PA Physical Layer: MBP Signaling and Segment Design
- FISCO/FNICO Segment Calculation and Certification
- Field Barriers, Segment Protectors, and Power Conditioners
- PA Device Profile: Physical, Transducer, and Function Blocks
- Device Integration with GSD, EDD, FDT/DTM, and FDI
- DP/PA Link Configuration and Redundant PA Architectures
- Hazardous Area Classification and Explosion Protection Methods
- Ethernet-APL and Migration from PROFIBUS PA