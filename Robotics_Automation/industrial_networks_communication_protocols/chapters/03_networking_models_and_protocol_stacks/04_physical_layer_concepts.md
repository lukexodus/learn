## Physical Layer Concepts


### Overview

The **Physical Layer (OSI Layer 1)** defines the electrical, optical, mechanical, and procedural characteristics required to transmit raw bits across a communication medium. It specifies signal levels, encoding, timing, media types, connectors, pin assignments, and topologies. It does not interpret the meaning of bits or group them into frames; that responsibility belongs to the Data Link Layer (OSI Layer 2), which handles framing, addressing, and media access control.

In industrial networks, the physical layer determines noise immunity, achievable distance, data rate, power delivery, intrinsic safety, and installation cost. Physical layer choices are frequently the most difficult to change after commissioning, since they involve cabling, connectors, enclosures, and certifications.

**Key Points**

- The physical layer transmits an unstructured stream of bits (or symbols); it has no notion of frames or addresses.
- Industrial environments impose requirements not found in office networks: electromagnetic interference (EMI) from drives and motors, wide temperature ranges, vibration, moisture, chemical exposure, and hazardous-area restrictions.
- Physical layer standards are defined by bodies such as TIA/EIA (RS-232, RS-485), IEEE (802.3 Ethernet), ISO (11898 CAN), and IEC (61158-2 for process fieldbuses, 60947-5-2 for proximity sensors).
- Data rate, cable length, and node count are coupled trade-offs: increasing one generally reduces the others.

### Core Responsibilities

| Responsibility | Description |
| --- | --- |
| Bit representation | Mapping logical bits to physical signals (voltage, current, light intensity, frequency, phase) |
| Line coding | Encoding schemes such as NRZ, Manchester, 4B/5B, 8B/10B, PAM-3, PAM-4 |
| Synchronization | Clock recovery, preambles, bit timing |
| Data rate | Signaling rate (baud) and effective bit rate |
| Transmission mode | Simplex, half-duplex, full-duplex |
| Topology | Point-to-point, multi-drop bus, star, ring, line, tree |
| Media specification | Copper, fiber, wireless; connectors; pinouts |
| Power delivery | Bus power (MBP, PoE, PoDL) or separate supply |
| Electrical isolation | Galvanic isolation, grounding, shielding |

### Signal Fundamentals

#### Analog vs. Digital Signaling

- **Analog signaling**: Information is carried in a continuously varying quantity. The 4-20 mA current loop is the canonical industrial example, where 4 mA represents 0% of range and 20 mA represents 100%.
- **Digital signaling**: Information is carried in discrete levels or transitions (e.g., high/low voltage, light on/off, differential polarity).

The linear mapping of a 4-20 mA loop to an engineering value is:

$$PV = PV_{min} + \frac{I - 4}{16}\,(PV_{max} - PV_{min})$$

where $I$ is the loop current in mA. A live-zero of 4 mA allows detection of wire breaks (0 mA) as distinct from a minimum-scale reading.

#### Baud Rate vs. Bit Rate

The **baud rate** (symbol rate) is the number of signal changes per second. The **bit rate** is the number of bits transferred per second. They are related by the number of bits encoded per symbol:

$$R_b = R_s \cdot \log_2 M$$

where $R_b$ is the bit rate, $R_s$ is the symbol rate, and $M$ is the number of distinct symbol levels. For example, 100BASE-TX uses MLT-3 at 125 Mbaud carrying 4B/5B-encoded data, yielding a net 100 Mbit/s ($125 \times \frac{4}{5} = 100$). Gigabit Ethernet over copper (1000BASE-T) uses 5-level PAM-5 signaling at 125 Mbaud on each of four pairs simultaneously.

#### Channel Capacity

The **Shannon-Hartley theorem** gives the theoretical upper bound on error-free data rate for a channel with bandwidth $B$ and signal-to-noise ratio $S/N$:

$$C = B \log_2\left(1 + \frac{S}{N}\right)$$

The **Nyquist theorem** for a noiseless channel limits the symbol rate to twice the bandwidth: $R_s \le 2B$.

#### Attenuation and Decibels

Signal loss along a medium is expressed in decibels:

$$\text{Loss (dB)} = 10 \log_{10}\left(\frac{P_{in}}{P_{out}}\right)$$

Attenuation increases with cable length and with signal frequency in copper media, which is why higher data rates usually mean shorter maximum distances.

### Line Coding

Line coding converts logical bits into a physical waveform while satisfying constraints such as clock recovery, DC balance, and bandwidth efficiency.

| Encoding | Description | Used In |
| --- | --- | --- |
| NRZ (Non-Return-to-Zero) | Level represents bit value; no inherent clock | UART/RS-232/RS-485 (with start/stop bits) |
| NRZI | Transition represents one (or zero) | USB, 100BASE-FX |
| Manchester | Transition at mid-bit encodes value; self-clocking | 10BASE-T, IEC 61158-2 (MBP) |
| Differential Manchester | Transition at bit start encodes value | Token Ring |
| 4B/5B | Every 4 data bits mapped to 5 code bits for transition density | 100BASE-TX, 100BASE-FX |
| MLT-3 | Three-level signaling to reduce bandwidth | 100BASE-TX |
| 8B/10B | 8 data bits mapped to 10 code bits, DC balanced | 1000BASE-X (fiber), some serial links |
| PAM-5 | Five-level pulse amplitude modulation | 1000BASE-T |
| Bit stuffing with dominant/recessive levels | Insert opposite bit after five identical bits | CAN |

**Manchester encoding** guarantees a transition in every bit period, allowing the receiver to recover the clock from the data stream, at the cost of doubling the required bandwidth relative to NRZ.

### Transmission Modes and Signaling Types

#### Duplex Modes

| Mode | Behavior | Example |
| --- | --- | --- |
| Simplex | One direction only | Some sensor outputs, broadcast |
| Half-duplex | Both directions, one at a time | RS-485 two-wire, shared-medium CAN |
| Full-duplex | Both directions simultaneously | RS-422, switched Ethernet |

#### Single-Ended vs. Differential Signaling

- **Single-ended**: A signal voltage is measured relative to a common ground. It is simple but susceptible to ground potential differences and induced noise (e.g., RS-232).
- **Differential**: The signal is carried as the voltage difference between two conductors. Noise coupled equally onto both conductors is rejected as common-mode noise by the receiver. This is the basis for RS-422, RS-485, CAN, and twisted-pair Ethernet.

**Common-mode rejection** is the ability of a differential receiver to reject voltage common to both inputs. Each transceiver defines an allowable common-mode voltage range; exceeding it causes communication errors or device damage.

### Serial Physical Layer Standards

| Standard | Signaling | Topology | Max Nodes (nominal) | Typical Max Distance | Typical Max Rate |
| --- | --- | --- | --- | --- | --- |
| RS-232 (TIA-232) | Single-ended, +/-3 to +/-15 V | Point-to-point | 2 | ~15 m | 20 kbit/s (standard), higher in practice |
| RS-422 (TIA-422) | Differential, full-duplex | Multi-drop, one driver | 1 driver, 10 receivers | ~1200 m | 10 Mbit/s (short distance) |
| RS-485 (TIA-485) | Differential, half-duplex (2-wire) or full-duplex (4-wire) | Multi-drop bus | 32 unit loads (more with low-load transceivers) | ~1200 m | 10 Mbit/s (short distance) |
| CAN (ISO 11898-2) | Differential, dominant/recessive | Linear bus | Typically up to ~110 | 40 m at 1 Mbit/s, ~1000 m at 50 kbit/s | 1 Mbit/s (classical CAN) |

Distance and rate figures above are commonly cited nominal values; actual limits depend on cable quality, termination, transceiver characteristics, and environment. [Inference] Real installations may achieve or fall short of these figures.

#### RS-485 Details

- **Idle state**: When no driver is enabled, the bus floats and can produce spurious data. **Bias (fail-safe) resistors** hold the bus in a defined idle state.
- **Termination**: A termination resistor equal to the cable characteristic impedance (commonly $120\ \Omega$) is placed at each physical end of the bus, and only at the ends, to prevent reflections.
- **Topology**: A daisy-chain (linear) topology is required; star topologies and long stubs cause reflections.
- **Driver enable control**: In two-wire half-duplex operation, the driver-enable line must be asserted only while transmitting and released promptly to avoid bus contention.

```mermaid
flowchart LR
    R1["120 ohm<br/>Termination"] --- N1["Node 1<br/>(Master)"]
    N1 --- N2["Node 2"]
    N2 --- N3["Node 3"]
    N3 --- N4["Node N"]
    N4 --- R2["120 ohm<br/>Termination"]
    B["Bias Network<br/>(pull-up A, pull-down B)"] -.-> N1
```

#### Reflection and Termination

A transmission line behaves as a distributed circuit with characteristic impedance $Z_0$. When a signal reaches an impedance discontinuity, part of it reflects. The reflection coefficient is:

$$\Gamma = \frac{Z_L - Z_0}{Z_L + Z_0}$$

where $Z_L$ is the load impedance. A matched termination ($Z_L = Z_0$) gives $\Gamma = 0$, eliminating the reflection. An open end ($Z_L \to \infty$) yields $\Gamma = 1$, and a short ($Z_L = 0$) yields $\Gamma = -1$.

Termination matters when the signal rise time is short relative to the propagation delay along the cable. A common rule of thumb is to treat a conductor as a transmission line when its length exceeds roughly one-sixth of the distance the signal edge travels during its rise time. [Inference] The exact threshold varies by design criteria.

### Industrial Ethernet Physical Layer

Industrial Ethernet reuses IEEE 802.3 physical layers, often with hardened connectors and cabling.

| Standard | Medium | Rate | Max Segment | Notes |
| --- | --- | --- | --- | --- |
| 10BASE-T | Cat 3+ UTP, 2 pairs | 10 Mbit/s | 100 m | Manchester coding |
| 100BASE-TX | Cat 5+ UTP/STP, 2 pairs | 100 Mbit/s | 100 m | 4B/5B + MLT-3; dominant in industrial Ethernet |
| 100BASE-FX | Multimode fiber | 100 Mbit/s | ~2 km (MMF) | NRZI + 4B/5B |
| 1000BASE-T | Cat 5e+ UTP, 4 pairs | 1 Gbit/s | 100 m | PAM-5, full-duplex on all pairs |
| 1000BASE-SX / LX | Multimode / single-mode fiber | 1 Gbit/s | ~550 m / ~5 km | 8B/10B |
| 10BASE-T1L | Single balanced pair | 10 Mbit/s | up to 1000 m | IEEE 802.3cg; targets process automation, supports Power over Data Lines |
| 100BASE-T1 / 1000BASE-T1 | Single balanced pair | 100 Mbit/s / 1 Gbit/s | ~15 m to 40 m (varies by link segment type) | IEEE 802.3bw / 802.3bp; automotive origin, used in industrial and mobile machinery |

#### Twisted Pair Pinout (100BASE-TX, RJ45)

| Pin | T568B Color | Function |
| --- | --- | --- |
| 1 | White/Orange | TX+ |
| 2 | Orange | TX- |
| 3 | White/Green | RX+ |
| 6 | Green | RX- |
| 4, 5, 7, 8 | Blue, White/Blue, White/Brown, Brown | Unused in 100BASE-TX (used by 1000BASE-T and PoE) |

**Auto-MDI/MDI-X** allows the interface to swap transmit and receive pairs automatically, removing the need to choose between straight-through and crossover cables in most modern equipment.

#### Industrial Connectors

- **M12 (D-coded)**: 4-pin, used for 100 Mbit/s Ethernet, IP67 rated.
- **M12 (X-coded)**: 8-pin, supports 1 Gbit/s and above.
- **M8 / M12 (A-coded)**: Common for sensors, IO-Link, and DeviceNet.
- **RJ45 in IP20 or industrial push-pull housings (e.g., PROFINET PushPull, IP67)**: Used within enclosures or with protective housings.
- **D-sub 9 (DE-9)**: Traditional for PROFIBUS and CAN.

### Fiber Optic Media

Fiber provides galvanic isolation, immunity to EMI, low attenuation, and long distances.

| Type | Core Diameter | Light Source | Typical Use |
| --- | --- | --- | --- |
| Multimode (OM1-OM5) | 50 or 62.5 micrometers | LED or VCSEL, 850/1300 nm | Plant floors, campus links |
| Single-mode (OS1/OS2) | ~9 micrometers | Laser, 1310/1550 nm | Long distance, backbones |
| Plastic Optical Fiber (POF) / Polymer Clad Fiber (PCF) | Large core | Red LED | Short industrial links, harsh environments (e.g., PROFIBUS and PROFINET optical variants) |

The **optical link power budget** determines whether a link works:

$$P_{margin} = P_{tx} - P_{rx,min} - \left(\alpha L + N_c \cdot L_c + N_s \cdot L_s\right)$$

where $P_{tx}$ is transmitter output power (dBm), $P_{rx,min}$ is receiver sensitivity (dBm), $\alpha$ is fiber attenuation (dB/km), $L$ is length (km), $N_c$ and $L_c$ are the number and loss of connectors, and $N_s$ and $L_s$ are the number and loss of splices. A positive $P_{margin}$ (commonly with an added safety margin of several dB) indicates a viable link.

**Example**

For a link with $P_{tx} = -15$ dBm, $P_{rx,min} = -31$ dBm, 2 km of multimode fiber at 1.0 dB/km, 2 connectors at 0.5 dB each, and no splices:

$$P_{margin} = -15 - (-31) - (1.0 \cdot 2 + 2 \cdot 0.5) = 16 - 3 = 13\ \text{dB}$$

The link has 13 dB of margin.

### Process Automation Physical Layers

#### IEC 61158-2 (MBP, Manchester Bus Powered)

- **Rate**: 31.25 kbit/s.
- **Coding**: Manchester.
- **Power**: Devices are powered over the same twisted pair as the data.
- **Topology**: Trunk-and-spur (tree) or bus.
- **Use**: PROFIBUS PA and Foundation Fieldbus H1.
- **Intrinsic safety**: Supports intrinsically safe (Ex i) variants, such as FISCO, to limit energy in hazardous areas.

#### HART Physical Layer

HART superimposes a digital signal on the 4-20 mA analog loop using **Frequency Shift Keying (FSK)** based on the Bell 202 standard: 1200 Hz represents a logical 1 and 2200 Hz represents a logical 0. Because the FSK signal averages to zero, it does not disturb the analog measurement.

#### Advanced Physical Layer (APL)

APL is based on 10BASE-T1L and delivers Ethernet to field devices in hazardous areas over a two-wire cable with power, using intrinsic-safety-compatible power classes. It provides trunk lengths up to 1000 m and short spurs. [Inference] Deployment maturity and product availability continue to evolve.

### Other Industrial Physical Layers

| Technology | Medium / Signaling | Notable Characteristics |
| --- | --- | --- |
| CAN (ISO 11898-2 high-speed) | Differential pair (CAN_H, CAN_L), 120 ohm termination at both ends | Dominant/recessive levels; wired-AND bus arbitration |
| CAN FD | Same physical medium, faster data phase | Data-phase rates up to ~5 Mbit/s and beyond depending on transceiver |
| AS-Interface | Two-wire unshielded, data and power on the same cable | Alternate Pulse Modulation (APM), non-shielded yellow flat cable, piercing connectors |
| IO-Link | 3-wire (L+, L-, C/Q) point-to-point | COM1 4.8 kbaud, COM2 38.4 kbaud, COM3 230.4 kbaud, 20 m max cable |
| EtherCAT | 100BASE-TX or fiber, daisy-chain | Frames processed on-the-fly at the physical/MAC boundary |
| Wireless (IEEE 802.11, 802.15.4, WirelessHART, ISA100.11a) | Radio (2.4 GHz, 5 GHz, sub-GHz) | Mesh or star topologies, subject to interference and multipath |

### Topologies

```mermaid
flowchart TB
    subgraph Bus["Bus / Line"]
        B1["Node"] --- B2["Node"] --- B3["Node"] --- B4["Node"]
    end
    subgraph Star["Star"]
        S0["Switch / Hub"]
        S0 --- S1["Node"]
        S0 --- S2["Node"]
        S0 --- S3["Node"]
        S0 --- S4["Node"]
    end
    subgraph Ring["Ring"]
        R1["Node"] --- R2["Node"] --- R3["Node"] --- R4["Node"] --- R1
    end
    subgraph Tree["Tree / Trunk-Spur"]
        T0["Trunk"] --- T1["Spur"]
        T0 --- T2["Spur"]
        T1 --- T3["Node"]
        T2 --- T4["Node"]
    end
```

| Topology | Advantages | Disadvantages |
| --- | --- | --- |
| Bus/Line | Minimal cabling, simple extension | A cable break splits the network; termination and stub-length constraints |
| Star | Fault isolation per link, easy diagnostics | Requires central switch; more cabling |
| Ring | Redundancy when using a ring protocol (e.g., MRP, DLR, HSR/PRP variants) | Requires redundancy manager or protocol support |
| Tree/Trunk-Spur | Suits process plants with distributed instruments | Spur length limits and power budget per segment |

### EMC, Grounding, and Shielding

Industrial physical layers must survive electrical noise. Key practices include:

- **Twisted pair**: Twisting pairs cancels magnetic-field-induced noise by making induced voltages oppose each other in successive twists.
- **Shielding**: Foil or braid shield reduces capacitive coupling. Shield grounding strategy matters: single-point (one-end) grounding avoids ground loops at low frequencies, while multi-point or capacitive grounding is favored at high frequencies. Follow the specific fieldbus installation guidelines.
- **Cable segregation**: Separate signal cables from power and motor cables, cross them at right angles, and use metal cable trays or conduits with separation distances specified in the applicable installation standard.
- **Galvanic isolation**: Optocouplers, digital isolators, transformers, or isolated transceivers break ground loops and protect against surges. Isolation is common on RS-485 and CAN nodes in installations with large ground potential differences.
- **Surge and transient protection**: TVS diodes, gas discharge tubes, and varistors protect transceivers from lightning-induced and switching transients.
- **Equipotential bonding**: Reduces ground potential differences between distant nodes.

### Physical Layer Diagnostics

| Symptom | Possible Physical Layer Cause | Diagnostic Method |
| --- | --- | --- |
| Intermittent CRC or frame errors | EMI, poor shielding, damaged cable, marginal connector | Cable tester, oscilloscope, error counter inspection |
| Link flapping | Damaged conductor, corroded connector, auto-negotiation mismatch | Interface logs, cable test (TDR) |
| Communication fails at higher rates only | Excess attenuation, missing termination, excessive stub length | Reduce baud rate as a test, verify termination |
| Random garbage on RS-485 | Missing bias resistors, missing termination, driver enable timing | Scope the A/B lines in the idle state |
| One node disrupts the entire bus | Faulty transceiver holding the bus dominant, or ground fault | Isolate nodes one at a time |
| Fiber link down | Dirty connector, excessive bend radius, exceeded power budget | Optical power meter, visual fault locator, OTDR |

**Tools**: Time Domain Reflectometer (TDR) for locating cable faults, oscilloscope for waveform quality and eye diagram analysis, protocol analyzer for error statistics, cable certifiers for verifying compliance with TIA/ISO categories, optical power meters and OTDRs for fiber.

### Example: RS-485 Timing and Baud Rate Calculation

A UART frame using 8 data bits, even parity, and 1 stop bit consists of 11 bits including the start bit. For a Modbus RTU link at 19200 baud, one character takes:

$$t_{char} = \frac{11}{19200} \approx 573\ \mu s$$

Modbus RTU defines the inter-frame silent interval as 3.5 character times; for baud rates above 19200 the specification recommends fixed values (1.75 ms for the inter-frame delay and 750 microseconds for the inter-character timeout):

$$t_{3.5} = 3.5 \times 573\ \mu s \approx 2.0\ \text{ms}$$

A short Python script to compute these values:

```python
def char_time_us(baud: int, data_bits: int = 8, parity: bool = True, stop_bits: int = 1) -> float:
    bits_per_char = 1 + data_bits + (1 if parity else 0) + stop_bits
    return bits_per_char / baud * 1e6

def modbus_rtu_timings(baud: int):
    if baud > 19200:
        return {"t1_5_us": 750.0, "t3_5_us": 1750.0}
    t_char = char_time_us(baud)
    return {"t1_5_us": 1.5 * t_char, "t3_5_us": 3.5 * t_char}

for b in (9600, 19200, 38400, 115200):
    t = modbus_rtu_timings(b)
    print(f"{b:>6} baud: t1.5 = {t['t1_5_us']:.0f} us, t3.5 = {t['t3_5_us']:.0f} us")
```

**Output**



```
  9600 baud: t1.5 = 1719 us, t3.5 = 4010 us
 19200 baud: t1.5 = 859 us, t3.5 = 2005 us
 38400 baud: t1.5 = 750 us, t3.5 = 1750 us
115200 baud: t1.5 = 750 us, t3.5 = 1750 us
```

### Example: Ethernet Physical Layer Frame Timing

At the physical layer, an Ethernet frame is preceded by a 7-byte preamble and a 1-byte start frame delimiter (SFD), and followed by a mandatory inter-frame gap (IFG) of 12 byte times. The minimum wire occupancy of a 64-byte frame is therefore $64 + 8 + 12 = 84$ bytes. At 100 Mbit/s:

$$t_{min} = \frac{84 \times 8}{100 \times 10^{6}} = 6.72\ \mu s$$

The maximum theoretical frame rate is:

$$f_{max} = \frac{100 \times 10^{6}}{84 \times 8} \approx 148{,}810\ \text{frames/s}$$

### Conclusion

The physical layer establishes the foundation on which every industrial protocol depends. Decisions about signaling (single-ended vs. differential), line coding, media (copper, fiber, wireless), topology, termination, shielding, and isolation directly control reliability, reach, and determinism. Industrial physical layers span serial standards (RS-232, RS-422, RS-485), CAN, process fieldbuses (IEC 61158-2, HART), sensor-level links (AS-Interface, IO-Link), and Ethernet variants ranging from 10BASE-T1L to gigabit fiber. Sound installation practice, including proper termination, cable segregation, grounding, and diagnostics, frequently determines system reliability more than protocol-level choices.

**Related Topics**

- Data Link Layer concepts: framing, MAC, and error detection
- Line coding and modulation techniques in depth (Manchester, MLT-3, PAM-N)
- Transmission line theory, impedance matching, and eye diagram analysis
- Industrial Ethernet cabling standards (ISO/IEC 11801, TIA-568) and connector types
- Intrinsic safety and hazardous-area installation (FISCO, FNICO, Ex i)
- Advanced Physical Layer (APL) and 10BASE-T1L deployment
- Power over Ethernet (PoE) and Power over Data Lines (PoDL)
- Fiber optic link budget design and OTDR troubleshooting
- Industrial wireless physical layers (WirelessHART, ISA100.11a, IEEE 802.15.4)
- EMC, grounding, and shielding practices per IEC 61000 and fieldbus installation guides