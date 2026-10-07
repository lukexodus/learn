## PROFIBUS Physical Layer (RS-485, MBP, Fiber)


### Introduction

The PROFIBUS physical layer (OSI Layer 1) defines how bits are encoded, transmitted, and received on the bus. It is specified in IEC 61158 (Type 3) and IEC 61784-1 (CPF 3), with installation guidance in PI (PROFIBUS & PROFINET International) guidelines. Three transmission technologies are standardized:

| Technology | Common designation | Used by | Data rates | Main advantage |
| --- | --- | --- | --- | --- |
| **RS-485** | Transmission technology "DP" | DP, FMS | 9.6 kbit/s to 12 Mbit/s | Fast, low-cost, widely available |
| **MBP** | Manchester Bus Powered (IEC 61158-2) | PA | 31.25 kbit/s | Bus power and intrinsic safety |
| **Fiber optic** | Optical transmission | DP, FMS | Same as RS-485 | Long distance, EMC immunity, galvanic isolation |

**Key Points**

- The data link layer (Fieldbus Data Link, FDL) is common to all three. Only the signaling, cabling, and topology rules change.
- Most PROFIBUS field problems are physical-layer problems: termination, shielding, cable quality, connector wiring, and grounding.
- Numeric limits below are typical values from the standard and PI guidelines. Actual limits depend on cable type, device implementation, and installation. Verify against the current PI guidelines and device documentation.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" width="720" height="260" font-family="Arial, Helvetica, sans-serif" font-size="12">
<rect x="0" y="0" width="720" height="260" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#111111">PROFIBUS Physical Layer Options (svg_diagram)</text>
<rect x="230" y="40" width="260" height="44" fill="#e5e7eb" stroke="#374151" />
<text x="360" y="60" text-anchor="middle" fill="#111111">Layer 2: Fieldbus Data Link (FDL)</text>
<text x="360" y="76" text-anchor="middle" fill="#111111">common to all variants</text>
<rect x="30" y="120" width="200" height="110" fill="#dbeafe" stroke="#1e40af" />
<text x="130" y="142" text-anchor="middle" font-weight="bold" fill="#111111">RS-485</text>
<text x="130" y="162" text-anchor="middle" fill="#111111">NRZ, differential</text>
<text x="130" y="180" text-anchor="middle" fill="#111111">9.6 kbit/s to 12 Mbit/s</text>
<text x="130" y="198" text-anchor="middle" fill="#111111">Line topology, 32 nodes/segment</text>
<text x="130" y="216" text-anchor="middle" fill="#111111">Up to 1200 m (low speed)</text>
<rect x="260" y="120" width="200" height="110" fill="#dcfce7" stroke="#166534" />
<text x="360" y="142" text-anchor="middle" font-weight="bold" fill="#111111">MBP (PA)</text>
<text x="360" y="162" text-anchor="middle" fill="#111111">Manchester, 31.25 kbit/s</text>
<text x="360" y="180" text-anchor="middle" fill="#111111">Bus powered, Ex-capable</text>
<text x="360" y="198" text-anchor="middle" fill="#111111">Line, tree, star topologies</text>
<text x="360" y="216" text-anchor="middle" fill="#111111">Up to 1900 m (non-Ex)</text>
<rect x="490" y="120" width="200" height="110" fill="#fef3c7" stroke="#92400e" />
<text x="590" y="142" text-anchor="middle" font-weight="bold" fill="#111111">Fiber optic</text>
<text x="590" y="162" text-anchor="middle" fill="#111111">Glass, plastic, PCF, HCS</text>
<text x="590" y="180" text-anchor="middle" fill="#111111">Star, ring, line</text>
<text x="590" y="198" text-anchor="middle" fill="#111111">Galvanic isolation</text>
<text x="590" y="216" text-anchor="middle" fill="#111111">Kilometers (glass)</text>
<line x1="360" y1="84" x2="130" y2="120" stroke="#374151" />
<line x1="360" y1="84" x2="360" y2="120" stroke="#374151" />
<line x1="360" y1="84" x2="590" y2="120" stroke="#374151" />
</svg>

---

### RS-485 Transmission Technology

#### Signaling

RS-485 (standardized as EIA/TIA-485) is a balanced, differential, half-duplex serial interface. PROFIBUS uses it with these characteristics:

| Parameter | Value |
| --- | --- |
| Encoding | NRZ (Non-Return-to-Zero) |
| Signal lines | A (inverted, RxD/TxD-N) and B (non-inverted, RxD/TxD-P) |
| Idle state | Binary 1: line B positive relative to line A, held by the bias/termination network |
| Character format | 11 bits: 1 start, 8 data, 1 even parity, 1 stop |
| Data rates | 9.6, 19.2, 45.45, 93.75, 187.5, 500 kbit/s; 1.5, 3, 6, 12 Mbit/s |
| Nodes per segment | Maximum 32, counting masters, slaves, and repeaters |
| Topology | Linear bus, terminated at both ends |
| Data rate selection | Set for the whole segment. Some devices auto-detect the baud rate. |

The bit time and character time are:

$$t_{bit} = \frac{1}{f_{baud}}, \qquad t_{char} = 11 \cdot t_{bit}$$

At 12 Mbit/s, $t_{bit} \approx 83.3\ \text{ns}$. At 1.5 Mbit/s, $t_{bit} \approx 667\ \text{ns}$.

#### Cable Specification (Type A)

| Parameter | Type A value |
| --- | --- |
| Construction | Shielded twisted pair |
| Characteristic impedance | 135 to 165 ohm (measured at 3 to 20 MHz), nominally 150 ohm |
| Capacitance | Below 30 pF/m |
| Loop resistance | Below 110 ohm/km |
| Wire gauge | About 0.34 mm² (22 AWG) |
| Jacket color | Violet (standard), other colors for Ex or special environments |

Type B cable (older, 100 to 130 ohm) is obsolete and not recommended for new installations. The gauge, capacitance, and impedance ranges shown are the commonly cited PI values and should be verified against the current specification.

#### Maximum Segment Length (Type A)

| Data rate | Maximum segment length |
| --- | --- |
| 9.6, 19.2, 45.45, 93.75 kbit/s | 1200 m |
| 187.5 kbit/s | 1000 m |
| 500 kbit/s | 400 m |
| 1.5 Mbit/s | 200 m |
| 3, 6, 12 Mbit/s | 100 m |

The length limit comes from signal attenuation and edge distortion, which affect sampling at high bit rates. Repeaters regenerate the signal and extend the network, but they count as nodes on each connected segment and add propagation delay.

#### Connector Pinout (9-pin D-sub)

| Pin | Signal | Function |
| --- | --- | --- |
| 1 | Shield | Chassis/protective earth connection (often left unused or connected via the housing) |
| 3 | RxD/TxD-P (B) | Data line B (red wire, typically) |
| 4 | RTS | Direction control signal (optional) |
| 5 | DGND | Data ground reference for termination |
| 6 | VP | +5 V supply for the termination (must be able to supply at least 10 mA) |
| 8 | RxD/TxD-N (A) | Data line A (green wire, typically) |

Pins 2, 7, and 9 are not used in the standard pinout. Pin 3 (B) and pin 8 (A) are the only mandatory signal pins. Pins 5 and 6 are required by devices that supply power to an external termination or optical link module.

#### Bus Termination

Both ends of every RS-485 segment must be terminated with the standard network:

```text
        VP (+5 V, pin 6)
|
        390 ohm
|
          +------ B (pin 3)
|
        220 ohm
|
          +------ A (pin 8)
|
        390 ohm
|
        DGND (pin 5)
```

- The pull-up and pull-down resistors bias the line to a defined idle state (B above A) when no station transmits.
- The 220 ohm resistor approximately matches the cable impedance and suppresses reflections.
- The termination must be **powered** from the terminating station. If that station is switched off, the termination becomes ineffective and the bus may fail. Active terminators with their own supply, or stations that keep VP available, avoid this.
- Only the first and last station of a segment are terminated. Terminating intermediate stations loads the bus and distorts signals.

**Example: Termination error effect.** A segment has three terminators (one extra at a middle node). The parallel resistance loads the drivers and lowers the signal amplitude. The symptom is often a working system at low baud rate that fails at 12 Mbit/s or shows sporadic slave dropouts. Behavior varies with driver strength and cable length.

#### Stub Lines and Topology Rules

- Avoid spur lines (drop cables from the trunk) at rates above 1.5 Mbit/s. At 12 Mbit/s, spurs are effectively unusable because of the reflections they introduce.
- At 1.5 Mbit/s or lower, short spurs are tolerated only within limits given by the specification (commonly, the cumulative spur length per segment is limited, with decreasing allowed length as the data rate increases). Consult the current PI guideline for the exact limits.
- Use connectors with an integrated switchable terminator and, where required, an additional programming-device socket.
- Above 1.5 Mbit/s, connectors with built-in inductors (to compensate for the connector's capacitance) are recommended.

#### Repeaters

A repeater regenerates signal shape and timing. Key properties:

| Aspect | Notes |
| --- | --- |
| Node counting | A repeater counts as a node on both connected segments |
| Segment maximum | Up to 32 nodes per segment, including repeaters |
| Cascading | Up to 9 repeaters in series is a common guideline (some references cite 3 in series for guaranteed timing, so verify the guideline for your configuration) |
| Topology enabled | Tree and star structures on copper |
| Timing effect | Each repeater adds delay of a few bit times. The configuration tool must account for it in the slot time and other bus parameters. |
| Isolation | Some repeaters provide galvanic isolation between segments |

A rough limit on total network expansion follows from the segment lengths and the number of repeaters. With repeaters, the total number of addressable stations is still limited to 126 by the address range.

#### Shielding, Grounding, and EMC

| Practice | Rationale |
| --- | --- |
| Connect the cable shield at both ends, and at every device, over a large contact area to the equipotential system | Provides high-frequency shielding. It requires a good potential equalization to avoid ground loop currents. |
| Use a separate equipotential bonding conductor parallel to the cable where potential differences exist | Prevents shield current from flowing on the data cable shield |
| Keep PROFIBUS cable away from power cables | Reduces inductive and capacitive coupling. Use separation distances per the installation guideline (for example, 20 cm or more from unshielded power cables, depending on voltage and current). |
| Cross power cables at right angles | Minimizes coupling |
| Use metal cable ducts with separated compartments | Additional shielding and mechanical protection |
| Avoid pigtail (long wire) shield connections | Pigtails have high inductance and lose shielding effectiveness at high frequency |
| Use lightning and surge protection at building transitions | Protects the interfaces from induced overvoltages |

The exact shield grounding concept depends on the plant standard, and some plants use single-ended grounding with capacitive coupling at the other end. Follow the site's installation guideline.

#### RS-485 Design Example

**Scenario:** 24 slaves and 1 master run at 1.5 Mbit/s in a machine of 150 m length.

1. The 1.5 Mbit/s rate allows a maximum segment length of 200 m on Type A cable, so a single segment suffices.
2. The total of 25 nodes is below the 32-node limit, so no repeater is required.
3. Terminate at the two end stations only. Use connectors with switchable terminators and set the switch to "ON" only at those two.
4. Avoid spur cables. Use the in/out terminals of each connector for line continuity.
5. Route the cable separately from motor cables, and bond the shield to the equipotential system at each device.
6. Verify with a bus tester: termination values, signal amplitude, and reflections.

The check for total propagation time is a simple design aid:

$$t_{prop} = \frac{L}{v_p}, \qquad v_p \approx 0.66\,c \text{ (typical, cable dependent)}$$

For $L = 200\ \text{m}$, $t_{prop} \approx 1.0\ \mu\text{s}$, which is about 1.5 bit times at 1.5 Mbit/s. This is why timing parameters such as the slot time must include cable delay for larger networks.

---

### MBP Transmission Technology (PA)

#### Overview

MBP (Manchester Bus Powered) is the physical layer defined in IEC 61158-2 (the same layer used by FOUNDATION Fieldbus H1). It transmits data and supplies power to the field devices over the same two-wire cable, and it supports intrinsically safe installations for hazardous areas.

| Parameter | Value |
| --- | --- |
| Data rate | 31.25 kbit/s (fixed) |
| Encoding | Manchester II (biphase-L), self-clocking, DC-free |
| Modulation | Current modulation of about ±9 mA on the supply current by the transmitting device |
| Signal voltage | About 0.75 to 1.0 V peak-to-peak on the line, after cable and terminator effects |
| Supply voltage | 9 to 32 V DC in non-Ex. Ex segments have lower limits set by the barrier or coupler. |
| Topologies | Line, tree, star, and combinations |
| Cable | Type A shielded twisted pair, about 100 ohm at 31.25 kHz |
| Max segment length | Up to 1900 m (non-Ex, Type A). Ex-ia typically less (for example, on the order of 1000 m, depending on FISCO parameters and the coupler). |
| Devices per segment | Up to 32 by protocol. Practical numbers are lower (commonly 10 to 25 non-Ex, fewer in Ex), limited by current budget. |

#### Manchester Encoding

In Manchester II encoding, each bit has a transition in the middle of the bit period. A logic 0 is a falling edge (high then low) and a logic 1 is a rising edge in the IEC 61158-2 convention, although sign conventions differ between texts. The average signal is zero, so the DC supply can share the cable, and the receiver recovers the clock from the transitions.

```text
Bit:      1       0       1       1       0
        __      __        __      __      __
Signal:   |__|      |__|      ...
(illustrative only; polarity conventions vary by reference)
```

The frame consists of a preamble (for receiver synchronization), a start delimiter, data (from the data link layer), and an end delimiter. Encoding rules give the receiver a deterministic pattern to detect start and end, and to distinguish valid frames from noise.

#### Power Supply and Current Budget

Each device draws a quiescent current (typically 10 to 20 mA, device dependent), and the coupler or power supply must provide the sum. The bus voltage at the last device drops due to the cable loop resistance.

$$I_{total} = \sum_{i=1}^{N} I_{device,i}$$



$$V_{end} = V_{supply} - I_{total} \cdot R_{loop}$$



$$N_{max} \le \left\lfloor \frac{I_{supply}}{I_{device}} \right\rfloor$$

**Example.** A segment coupler provides 13.5 V at 110 mA (typical Ex-ia IIC-like limits, illustrative). Each transmitter draws 12 mA, and the cable is 300 m Type A with a loop resistance of 44 ohm/km.

- $N_{max} = \lfloor 110 / 12 \rfloor = 9$ devices
- $R_{loop} = 0.3 \times 44 = 13.2\ \Omega$
- $V_{drop} = 0.108 \times 13.2 \approx 1.4\ \text{V}$ at 108 mA (9 devices)
- $V_{end} \approx 13.5 - 1.4 = 12.1\ \text{V}$, which is above the typical minimum device supply of about 9 V

The result is a margin check only. Actual limits depend on the specific coupler, certificate, and device datasheets. In practice, reserve current for future additions (for example, 20% headroom) and account for device fault current (FDE, the fault disconnection electronics current) where the coupler or barrier specification requires it.

#### Termination

An MBP segment is terminated at both ends of the trunk with a passive RC network:

| Component | Value |
| --- | --- |
| Resistor | 100 ohm |
| Capacitor | 1 µF (in series with the resistor) |

The capacitor blocks the DC supply, while the resistor matches the cable at signal frequencies. Many segment couplers and junction boxes provide one of the terminators integrated. Do not terminate spurs. Adding a third terminator, or omitting one, degrades signal quality.

#### Topologies and Spur Lengths

- **Line:** Devices are tapped from the trunk with short spurs, or connected in-line.
- **Tree:** A junction box (field barrier) at the end of the trunk feeds multiple spurs.
- **Star:** Several spurs from one point, with the same rules as a tree.

Spur length limits (commonly cited as up to about 120 m for a single device on a spur, and shorter as the number of spurs grows, for example 30 m at 25 to 32 spurs in older guideline tables) apply per the current IEC 61158-2 and PI installation guideline. Verify the guideline table for the exact numbers, because they also depend on the Ex protection concept.

#### Intrinsic Safety: FISCO and FNICO

| Concept | Purpose |
| --- | --- |
| **Entity concept** | Classic intrinsic safety. Each device and cable is evaluated with individual U, I, P, C, and L parameters, which makes multi-drop segments hard to certify. |
| **FISCO** (Fieldbus Intrinsically Safe Concept) | Defines a set of limits for the supply unit, cable, and field devices so that any FISCO-certified components can be combined without a per-project calculation |
| **FNICO** (Fieldbus Non-Incendive Concept) | The equivalent for non-incendive (Zone 2, Division 2) applications |

Typical FISCO characteristics (illustrative; check the certificates) include a limited supply voltage and current (for example, about 13.5 V and 110 mA for IIC, and a higher current such as 250 mA or more for IIB) and a cable length limit of 1000 m, plus limits on cable parameters. In FISCO, the cable is assumed to be reactance-limited and no device is allowed to feed energy into the bus. Only one active supply (the coupler or barrier) is permitted per segment.

#### Segment Couplers, Links, and Field Barriers

| Component | Role |
| --- | --- |
| **Segment coupler** | Physical-layer converter between RS-485 (fixed 93.75 kbit/s) and MBP (31.25 kbit/s). Transparent to the master. Limits the DP rate on the master side to 93.75 kbit/s. |
| **DP/PA link** | Gateway with a master on the PA side. Allows a faster DP backbone (up to 12 Mbit/s) because it decouples PA timing. |
| **Field barrier** | Ex-i junction that provides intrinsically safe spur outputs from an Ex-e or non-Ex trunk |
| **Power conditioner** | Provides the supply on the trunk and often the isolation |
| **Surge protection** | Protects devices in outdoor or lightning-exposed environments |

```mermaid
flowchart LR
    M["DP master"] -->|"RS-485"| C["Segment coupler or DP/PA link"]
    PS["Power supply"] --> C
    C -->|"MBP trunk (with 100 ohm + 1 uF terminator)"| FB["Field barrier / junction box"]
    FB -->|"Spur"| D1["Transmitter 1"]
    FB -->|"Spur"| D2["Transmitter 2"]
    FB -->|"Spur"| D3["Valve positioner"]
    C -.->|"Trunk continues"| T["Terminator at trunk end"]
```

#### Grounding and Shielding in PA

- The shield protects against interference, and grounding rules must be compatible with the Ex concept. Direct grounding of the shield at multiple points is common in non-Ex plants with good bonding. In Ex installations, the shield is often grounded at one point directly and at other points capacitively.
- The signal lines must remain floating relative to ground, and the shield must never be used as a signal or supply conductor.
- Polarity: Many PA devices are polarity-insensitive, but couplers and some junction boxes are not. Check the documentation.

---

### Fiber Optic Transmission

#### Purpose

Fiber optic links extend distance, provide galvanic isolation and immunity from electromagnetic interference and lightning-induced surges, and are suitable for environments with strong noise, potential differences between buildings, or explosive atmospheres (in combination with the correct protection concept).

#### Fiber Types

| Fiber | Typical core/cladding | Typical range | Use case |
| --- | --- | --- | --- |
| **Plastic (POF)** | 980/1000 µm | Up to about 50 m (some products up to 80 m) | Short links inside cabinets or machines, easy termination |
| **PCF / HCS (Plastic/Polymer Clad Fiber)** | 200/230 µm | Up to about 300 m (product dependent) | Medium-range links, robust connectors |
| **Multimode glass** | 50/125 or 62.5/125 µm | Up to about 2 to 3 km | Building and plant backbones |
| **Single-mode glass** | 9/125 µm | Up to tens of kilometers | Long-distance links |

The ranges are typical product-level values. They depend on the optical link budget of the specific transceiver, connector loss, and fiber attenuation.

#### Link Budget

The maximum length follows from the power budget:

$$P_{budget} = P_{TX} - P_{RX,min}$$



$$L_{max} = \frac{P_{budget} - M - \sum L_{conn}}{\alpha}$$

where $P_{TX}$ is the transmit power, $P_{RX,min}$ is the receiver sensitivity, $M$ is a safety margin (for aging and temperature), $\sum L_{conn}$ is the total connector and splice loss in dB, and $\alpha$ is the fiber attenuation in dB/km.

**Example (illustrative):** $P_{budget} = 20\ \text{dB}$, $M = 3\ \text{dB}$, two connectors at 1 dB each, and $\alpha = 3\ \text{dB/km}$ (multimode at 850 nm). Then $L_{max} = (20 - 3 - 2)/3 = 5\ \text{km}$. The bit rate also limits the length through modal dispersion, so the result must be checked against the bandwidth-length product of the fiber.

#### Connectors

Common connectors are the simplex plug (for POF, HP style), BFOC/2.5 (ST), SC, and LC. BFOC/2.5 (ST-compatible) has been widely used in PROFIBUS installations. Follow the interface and connector type listed by the manufacturer.

#### Topologies

| Topology | Description | Notes |
| --- | --- | --- |
| **Star** | Optical Link Modules (OLM) or optical bus terminals at the center, spurs to each device | Simple fault isolation |
| **Line (bus)** | OLMs on each device connected in a chain | Failure of a node's power can interrupt the line unless a bypass is provided |
| **Ring** | OLMs connected in a closed ring | Provides redundancy. A single break is bridged by reconfiguration. |
| **Redundant ring** | Dual ring with monitoring | Higher availability; reconfiguration time depends on the vendor implementation |

An OLM converts between the electrical RS-485 interface and the optical medium. A typical OLM has one or two RS-485 channels and two or three optical channels, and it regenerates the signal in both directions. Some OLMs include a monitoring output for the fiber link.

#### Timing Impact

Fiber and OLMs add signal delay. The delay contributions are the propagation delay in the fiber and the OLM delay. Approximately:

$$t_{fiber} = \frac{L}{v_g}, \qquad v_g \approx \frac{c}{n_g} \approx 2 \times 10^{8}\ \text{m/s}$$

For each kilometer, $t_{fiber} \approx 5\ \mu\text{s}$, which is more than 7 bit times at 1.5 Mbit/s. In a ring or line of many OLMs, the accumulated delay must be included in the bus parameters, especially the slot time $T_{SL}$ and the maximum responder delay $T_{SDR}$. The configuration tool normally offers OLM-aware parameter calculation. The manufacturer's timing values should be used.

#### Ex Applications and Safety

Optical fiber provides inherent protection from sparks, because no electrical energy crosses the fiber. Optical power limits for the laser or LED (per IEC 60079-28 for optical radiation) must still be considered in explosive atmospheres. Selection of the protection concept depends on the plant and zone.

---

### Comparison of Physical Layer Options

| Attribute | RS-485 | MBP | Fiber optic |
| --- | --- | --- | --- |
| Data rate | 9.6 kbit/s to 12 Mbit/s | 31.25 kbit/s | Same as RS-485 (via OLM) |
| Encoding | NRZ | Manchester II | NRZ (converted at OLM) |
| Power over bus | No | Yes (about 9 to 32 V) | No |
| Intrinsic safety | Only with external measures | Native (FISCO/FNICO) | Inherent (optical) with optical power limits |
| Max distance per segment | 100 to 1200 m | Up to 1900 m (non-Ex) | 50 m (POF) to km (glass) |
| Nodes per segment | 32 | Up to 32 (practical fewer) | Depends on OLM |
| Topologies | Line (tree/star with repeaters) | Line, tree, star | Star, line, ring |
| EMC immunity | Good with correct shielding | Good (low speed) | Excellent |
| Galvanic isolation | Optional (isolated repeaters) | Provided by coupler/barrier | Inherent |
| Typical use | Factory automation | Process automation | Long distances, harsh EMC, high-availability rings |

---

### Installation, Testing, and Troubleshooting

#### Commissioning Checks

1. **Visual inspection:** Correct connector wiring (A/B not swapped), terminator switches set only at the segment ends, shield clamps properly seated.
2. **Cable test (power off):** Continuity, shield continuity, and short/insulation checks between conductors and shield.
3. **Termination test:** Measure resistance between A and B with the end terminators powered (or use a tester) and verify the expected value.
4. **Signal quality test (power on):** Use a PROFIBUS tester or oscilloscope to check amplitude, rise/fall times, reflection, and jitter at each station.
5. **Telegram-level check:** Verify that no repeated telegrams or retries appear using a protocol analyzer or the master's diagnostic counters.
6. **Documentation:** Record cable lengths, addresses, topology, measured values, and the baseline results for later maintenance.

#### Typical Faults

| Symptom | Likely physical cause | Corrective action |
| --- | --- | --- |
| A/B reversed at one node | Miswired connector | Correct wiring. Devices may report no communication or a corrupted bus. |
| Intermittent dropout at high baud rate | Missing or extra terminators, spur too long, poor connector, ground loop | Check termination points, remove spurs, use active terminators |
| Errors that correlate with motor/drive operation | EMC coupling, incorrect shield connection | Improve routing separation, shield bonding, and add ferrites or filtering where advised |
| Signal amplitude too low | Overlong cable, excessive nodes, wrong cable type, high contact resistance | Reduce baud rate, add a repeater, replace cable or connectors |
| PA devices not communicating | Insufficient bus voltage, too many devices, missing terminator, water in junction box | Measure supply voltage at the last device, check current budget, inspect terminators and seals |
| Optical link unstable | Dirty connectors, bend radius exceeded, exhausted link budget | Clean connectors, verify fiber routing, measure optical power |

**Key Points**

- Always terminate exactly two points per RS-485 or MBP segment.
- Choose the baud rate from the cable length, node count, and required cycle time, and confirm that the configured bus parameters account for repeaters and OLMs.
- Perform a documented commissioning measurement, because it provides a baseline for later troubleshooting.
- Values can vary by manufacturer and standard edition, so treat the tables as planning aids and verify them against the applicable guidelines.

---

### Conclusion

The PROFIBUS physical layer offers three complementary transmission technologies. RS-485 delivers high-speed, low-cost communication for factory automation but demands disciplined termination, cable length control, and shielding. MBP delivers bus-powered, intrinsically safe communication for process instrumentation at a fixed 31.25 kbit/s. Fiber optic extends the reach and robustness of the network and enables ring redundancy. A correct physical-layer design, verified by measurement, is the most effective means of achieving reliable PROFIBUS operation.

**Related Topics**

- PROFIBUS Installation Guidelines and Cable Grounding Concepts
- PROFIBUS Tester Measurements and Signal Quality Analysis
- Optical Link Modules and Redundant Ring Design
- FISCO/FNICO Intrinsic Safety Segment Calculation
- Segment Couplers and DP/PA Link Configuration
- Bus Timing Parameters (Slot Time, Target Rotation Time) with Repeaters and OLMs
- Fieldbus Data Link (FDL) Token Passing
- Ethernet-APL as a Successor to MBP