## Serial Communication Fundamentals: RS-232, RS-422, RS-485


Serial communication transfers data one bit at a time over a shared conductor or conductor pair. In PLC systems, serial links connect controllers to HMIs, drives, barcode readers, meters, sensors, printers, modems, and other PLCs, and they form the physical layer beneath protocols such as Modbus RTU, DF1, PPI/MPI, ASCII messaging, and many vendor-specific protocols. RS-232, RS-422, and RS-485 (formally standardized by the TIA/EIA as TIA-232, TIA-422, and TIA-485, with ITU-T V.24/V.28 covering RS-232 equivalents) define the electrical characteristics of the signal lines, not the message format or protocol. Framing, addressing, and error checking are defined separately by the UART configuration and the application protocol.

Connector pinouts, terminal labeling, maximum distances, and supported baud rates vary by manufacturer, port hardware, and cable quality. The concepts below are vendor-neutral; confirm exact details in the specific device documentation.

### Serial Communication Model

```mermaid
flowchart LR
    A[Application / Protocol: Modbus RTU, DF1, ASCII] --> B[UART: Framing, Baud Rate, Parity]
    B --> C[Line Driver / Transceiver: RS-232, RS-422, RS-485]
    C --> D[Cable and Connectors]
    D --> E[Line Receiver / Transceiver]
    E --> F[UART]
    F --> G[Application / Protocol]
```

| Layer | Defined by | Examples |
| --- | --- | --- |
| Application/protocol | Protocol specification | Modbus RTU, DF1, ASCII, DNP3 serial |
| Framing and timing | UART configuration | Baud rate, data bits, parity, stop bits |
| Electrical signaling | RS-232, RS-422, RS-485 | Voltage levels, drivers, receivers, termination |
| Mechanical | Connector standards | DB-9, DB-25, RJ45, terminal blocks |

**Key Points**

- The RS-xxx standards define voltages, line drivers, and receivers, but not the protocol, so two devices that share the same electrical standard can still fail to communicate if their protocol or framing settings differ.
- Both ends must match baud rate, data bits, parity, and stop bits.

### Asynchronous Serial Framing

Most PLC serial links use asynchronous communication: no separate clock line is transmitted, and each character is framed by start and stop bits so the receiver can resynchronize on every character.

#### Character Frame

```plaintext
Idle (mark) | Start | D0 | D1 | D2 | D3 | D4 | D5 | D6 | D7 | Parity | Stop | Idle
   1        |   0   |    LSB first ... data bits ...  MSB  | optional | 1 (1 or 2)| 1
```

| Element | Description |
| --- | --- |
| Idle (mark) | Line held at logic 1 (mark) between characters |
| Start bit | One bit at logic 0 (space) that signals the beginning of a character |
| Data bits | Typically 7 or 8 bits, transmitted least-significant bit first |
| Parity bit | Optional: none, even, odd (mark and space parity exist on some devices) |
| Stop bit(s) | 1, 1.5, or 2 bits at logic 1 |

Common notation is `baud, data bits, parity, stop bits`, for example `9600 8N1` (8 data bits, no parity, 1 stop bit) or `19200 8E1`.

#### Baud Rate and Throughput

The baud rate is the number of signal changes (symbols) per second. For RS-232/422/485 with binary signaling, one symbol carries one bit, so baud rate equals bit rate.

Bits per character (frame length):

$$N_{frame} = 1 + N_{data} + N_{parity} + N_{stop}$$

Effective character rate:

$$R_{char} = \frac{\text{Baud}}{N_{frame}}$$

Time to transmit one character:

$$t_{char} = \frac{N_{frame}}{\text{Baud}}$$

**Example:** At 9600 baud with 8E1 framing ($N_{frame} = 1 + 8 + 1 + 1 = 11$ bits): $t_{char} = \frac{11}{9600} \approx 1.146$ ms, and $R_{char} \approx 873$ characters per second. The 8N1 frame ($N_{frame} = 10$) gives about 960 characters per second, so the useful data throughput is only 80% of the raw bit rate because of framing overhead.

Time to send a message of $M$ bytes:

$$t_{msg} = M \cdot t_{char}$$

**Example:** A 100-byte message at 19200 baud, 8N1: $t_{msg} = 100 \times \frac{10}{19200} \approx 52.1$ ms.

#### Receiver Sampling and Baud Tolerance

The receiver detects the falling edge of the start bit and then samples each bit near its center, commonly using a clock 16 times the baud rate. The timing error accumulates across the frame, so the baud rate mismatch between the two ends must remain within a small percentage. For a frame of $N_{frame}$ bits, the last sample point must remain within half a bit time:

$$\left|\frac{\Delta f}{f}\right| \cdot N_{frame} < 0.5 \quad \Rightarrow \quad \left|\frac{\Delta f}{f}\right| < \frac{0.5}{N_{frame}}$$

**Example:** For a 10-bit frame, the theoretical limit is about 5% total mismatch, but practical designs keep it within a few percent or less, and less with noisy signals. [Inference] The usable tolerance shrinks further when edge distortion and sampling jitter are present.

#### Common Baud Rates

| Baud rate | Typical use |
| --- | --- |
| 1200 – 4800 | Legacy devices, long RS-232 lines, modems |
| 9600 | Very common default for PLC and instrument links |
| 19200 – 38400 | Common for Modbus RTU and HMI links |
| 57600 – 115200 | Higher-speed short links, programming ports |
| Up to 1 Mbps and above | Short RS-422/485 links with capable hardware |

#### Parity and Error Detection

Parity provides single-bit error detection per character.

- **Even parity:** Parity bit set so that the total count of 1s (data plus parity) is even.
- **Odd parity:** Total count of 1s is odd.
- **None:** No parity bit; error checking is left to the protocol (for example, CRC or LRC).

**Example:** The data byte `0110 1001` has four 1s. With even parity, the parity bit is 0; with odd parity, the parity bit is 1.

Parity detects any odd number of bit errors in a character but misses an even number of errors, so protocols add message-level checks such as CRC-16 (Modbus RTU), LRC (Modbus ASCII), or BCC/checksum (DF1).

#### UART Error Flags

| Error | Meaning | Typical cause |
| --- | --- | --- |
| Framing error | Stop bit not detected at the expected time | Baud rate or frame mismatch, noise |
| Parity error | Parity bit does not match the data | Noise, wrong parity setting |
| Overrun error | New character arrived before the previous one was read | CPU or buffer latency, no flow control |
| Break condition | Line held in space state longer than a full frame | Disconnected or shorted line, deliberate break |

### Signaling Types: Single-Ended versus Differential

| Aspect | Single-ended (RS-232) | Differential (RS-422, RS-485) |
| --- | --- | --- |
| Signal reference | Voltage relative to a common ground | Voltage difference between two conductors (A and B) |
| Noise immunity | Low to moderate | High (common-mode noise rejected) |
| Ground potential difference tolerance | Low | Higher (receiver common-mode range) |
| Maximum distance | Short (order of tens of meters) | Long (up to about 1200 m at low speed) |
| Maximum speed | Modest at distance | High at short distance |
| Typical topology | Point-to-point | Multi-drop (422 one-to-many, 485 many-to-many) |

Differential signaling sends the signal on a twisted pair as equal and opposite voltages. Noise induced equally on both conductors (common-mode noise) cancels at the receiver, which responds only to the voltage difference:

$$V_{diff} = V_A - V_B$$

```mermaid
flowchart LR
    subgraph Single-Ended
        T1[Transmitter] -- Signal line --> R1[Receiver]
        T1 -- Common Ground --- R1
    end
    subgraph Differential
        T2[Driver] -- A line --> R2[Receiver]
        T2 -- B line --> R2
    end
```

### RS-232

#### Overview

RS-232 (TIA-232-F) is a point-to-point, single-ended, full-duplex interface originally defined for connecting a Data Terminal Equipment (DTE) device, such as a computer or terminal, to Data Communications Equipment (DCE), such as a modem. It remains widespread for PLC programming ports, HMI connections, barcode scanners, and serial peripherals.

#### Electrical Characteristics

RS-232 uses bipolar voltage levels with inverted logic:

| Logic state | Signal condition | Driver output voltage | Receiver threshold interpretation |
| --- | --- | --- | --- |
| Logic 1 (mark, OFF) | Negative voltage | −5 V to −15 V | Receiver sees below −3 V |
| Logic 0 (space, ON) | Positive voltage | +5 V to +15 V | Receiver sees above +3 V |
| Undefined | Between −3 V and +3 V |  | Transition region |

- Typical driver output is about ±5 V to ±12 V.
- Receiver thresholds are ±3 V, giving noise margin.
- Receiver input resistance is 3 kΩ to 7 kΩ.
- Maximum driver slew rate is limited (30 V/µs) to control crosstalk.
- The specification refers to a maximum load capacitance of 2500 pF, which limits cable length.

#### Distance and Speed

The classic guideline of about 15 m (50 ft) at 19200 baud comes from the cable capacitance limit. Practical distance depends on the cable capacitance per unit length and baud rate.

| Baud rate | Approximate practical distance (low-capacitance cable, typical guidance) |
| --- | --- |
| 9600 | Up to roughly 15–30 m; longer in benign environments |
| 19200 | About 15 m |
| 115200 | A few meters to about 10 m |

[Inference] Distances beyond the standard's nominal limit can work in low-noise settings with low-capacitance shielded cable and slower baud rates, but they are not guaranteed by the standard.

#### Signal Lines (DB-9 Pinout, DTE Convention)

| Pin | Signal | Name | Direction (DTE) |
| --- | --- | --- | --- |
| 1 | DCD | Data Carrier Detect | Input |
| 2 | RxD | Receive Data | Input |
| 3 | TxD | Transmit Data | Output |
| 4 | DTR | Data Terminal Ready | Output |
| 5 | GND | Signal Ground | – |
| 6 | DSR | Data Set Ready | Input |
| 7 | RTS | Request To Send | Output |
| 8 | CTS | Clear To Send | Input |
| 9 | RI | Ring Indicator | Input |

A minimal three-wire connection uses TxD, RxD, and GND.

#### DTE versus DCE and Cabling

A DTE device transmits on TxD (pin 3 on DB-9) and receives on RxD (pin 2). A DCE device does the opposite. Connecting DTE to DCE uses a straight-through cable. Connecting DTE to DTE (for example, a PC to a PLC configured as DTE) requires a **null modem** cable, which crosses TxD and RxD and handles handshake lines.

```plaintext
DTE to DCE (straight-through):        DTE to DTE (null modem, 3-wire):
  TxD (3) ----------- TxD (3)           TxD (3) ---\ /--- TxD (3)
  RxD (2) ----------- RxD (2)           RxD (2) ---/ \--- RxD (2)
  GND (5) ----------- GND (5)           GND (5) ----------- GND (5)
```

**Key Points**

- The DTE/DCE designation of a PLC port is manufacturer-specific. Always check the port documentation before choosing a straight or crossover (null modem) cable.
- Some PLCs use RJ45 or mini-DIN connectors with proprietary pinouts, so do not assume DB-9 conventions.

#### Flow Control

| Method | Mechanism | Notes |
| --- | --- | --- |
| None | No handshaking | Suitable when the receiver can always keep up |
| Hardware (RTS/CTS) | Receiver de-asserts CTS/RTS to pause the sender | Requires extra wires |
| Software (XON/XOFF) | Special characters (0x11 XON, 0x13 XOFF) | Cannot be used with binary data unless escaped |
| DTR/DSR | Device ready indication | Used by some devices |

Modbus RTU and most PLC serial protocols do not use flow control; they rely on timing and master/slave polling.

#### RS-232 Limitations

- Point-to-point only (one driver, one receiver per line).
- Limited distance and noise immunity.
- Ground potential differences between devices can cause communication errors or damage, since the signal ground is a shared reference.
- The interface uses unusual voltage levels (±V) that require level-shifter ICs (for example, MAX232-class devices) when interfacing with 3.3 V or 5 V logic.

### RS-422

#### Overview

RS-422 (TIA-422-B) is a differential, unidirectional multi-drop interface. A single driver can drive up to 10 receivers. Full-duplex communication uses two twisted pairs, one for each direction (four-wire).

#### Electrical Characteristics

| Parameter | Typical value |
| --- | --- |
| Signaling | Balanced differential |
| Drivers per line | 1 |
| Receivers per line | Up to 10 |
| Driver output differential voltage | 2 V to 6 V (open circuit) |
| Receiver sensitivity | ±200 mV differential |
| Receiver input common-mode range | −7 V to +7 V |
| Maximum data rate | 10 Mbps (at short distance) |
| Maximum cable length | About 1200 m (4000 ft) at low speed |
| Termination | Typically 100–120 Ω at the far end of the line |

**Logic interpretation** (per the differential voltage $V_{AB} = V_A - V_B$; polarity naming conventions vary across manufacturers, so confirm A/B labeling):

- $V_{AB} < -200$ mV: logic 1 (mark)
- $V_{AB} > +200$ mV: logic 0 (space)
- Between −200 mV and +200 mV: undefined

#### Distance versus Data Rate

The rule of thumb for RS-422 and RS-485 is that the product of data rate and cable length stays roughly constant across the usable range:

$$\text{Data rate} \times \text{Length} \lesssim 10^{8}\ \text{bps·m}$$

Examples of this relationship:

| Data rate | Approximate maximum length |
| --- | --- |
| 10 Mbps | ~12 m |
| 1 Mbps | ~120 m |
| 100 kbps | ~1200 m (limited by DC resistance and attenuation, not bit timing) |
| 9600 bps | ~1200 m |

[Inference] These are commonly cited guidelines; actual limits depend on cable capacitance, attenuation, termination, transceiver quality, and noise environment.

#### Four-Wire Full-Duplex Connection

```mermaid
flowchart LR
    subgraph Device A
        A_TX[Tx Driver]
        A_RX[Rx Receiver]
    end
    subgraph Device B
        B_TX[Tx Driver]
        B_RX[Rx Receiver]
    end
    A_TX -- TX+ / TX- twisted pair --> B_RX
    B_TX -- TX+ / TX- twisted pair --> A_RX
```

| Terminal label (varies) | Function |
| --- | --- |
| TX+ / TX− (or Y / Z) | Transmit pair (driver output) |
| RX+ / RX− (or A / B) | Receive pair (receiver input) |
| GND / SG | Signal ground reference (optional but recommended) |

Transmit terminals of one device connect to the receive terminals of the other (TX+ to RX+, TX− to RX−), though polarity labeling conventions (A/B vs +/−) differ by manufacturer. If a link is dead or garbled after a correct wiring check, reversing one pair's polarity often resolves it.

#### RS-422 Topology

- **Point-to-point:** One driver to one receiver per pair.
- **Multi-drop (one master to many receivers):** One driver line feeds multiple receivers, useful for broadcast from a single controller.
- The standard does not support multiple drivers sharing the same pair. A multi-drop system in which many slaves must reply requires RS-485.
- In master/slave systems using RS-422 four-wire, the master's transmit pair goes to all slave receivers, and all slave transmit pairs are connected together onto the master's receive pair. This arrangement is closer to an RS-485 four-wire configuration, so slave drivers must be tri-stated (high impedance) when not transmitting.

#### RS-422 Applications in PLC Systems

- High-noise or long-distance point-to-point links
- Connections to drives, encoders (differential line driver outputs are often labeled RS-422), and some HMIs or operator terminals
- Legacy PLC programming and peripheral ports

### RS-485

#### Overview

RS-485 (TIA-485-A) extends RS-422 to support multiple drivers and receivers on the same line (multipoint). It is the dominant physical layer for industrial serial networks such as Modbus RTU, PROFIBUS DP, BACnet MS/TP, DMX512, and many proprietary PLC and instrumentation buses.

#### Electrical Characteristics

| Parameter | Typical value |
| --- | --- |
| Signaling | Balanced differential |
| Devices per segment | Up to 32 unit loads (more with fractional-unit-load transceivers, commonly up to 128 or 256) |
| Driver output differential voltage | Minimum 1.5 V into a 54 Ω load |
| Receiver sensitivity | ±200 mV |
| Receiver input common-mode range | −7 V to +12 V |
| Maximum data rate | Up to 10 Mbps or more at short distance |
| Maximum cable length | About 1200 m at low speed |
| Driver behavior | Tri-state (enable/disable) for shared-bus use |
| Termination | 120 Ω at each end of the trunk |

The wider common-mode range (−7 V to +12 V) makes RS-485 more tolerant of ground potential differences than RS-422 or RS-232.

#### Unit Load and Node Count

One unit load (UL) is the receiver input impedance of 12 kΩ. The standard allows 32 UL per segment. Modern transceivers often present ¼ UL (48 kΩ) or ⅛ UL (96 kΩ), allowing up to 128 or 256 devices on one segment when all nodes use these parts. The total loading can be summed:

$$N_{UL,total} = \sum_i UL_i \le 32$$

**Example:** A segment with 20 standard (1 UL) devices and 40 ¼-UL devices has $20 + 40 \times 0.25 = 30$ UL, which is within the 32 UL limit.

Loading by termination resistors and driver capability also matters, so consult transceiver datasheets.

#### Two-Wire Half-Duplex

The most common RS-485 implementation. All nodes share a single twisted pair (A and B, sometimes labeled D− and D+, or B and A depending on manufacturer). Only one node may drive the bus at a time, so a protocol arbitrates access (master/slave polling in Modbus RTU).

```mermaid
flowchart LR
    T1[120 ohm Termination] --- N1[Master]
    N1 --- N2[Slave 1]
    N2 --- N3[Slave 2]
    N3 --- N4[Slave 3]
    N4 --- T2[120 ohm Termination]
    subgraph Bus[Twisted Pair Trunk: A and B]
        N1
        N2
        N3
        N4
    end
```

Each transceiver has a driver enable (DE) and receiver enable (RE) control. The driver is enabled only while transmitting and set to high impedance otherwise so that other nodes can transmit.

#### Four-Wire Full-Duplex

Uses two pairs (one for master transmit and one for slave transmit). Frequently used where the master needs to transmit and receive simultaneously or where the device only supports RS-422 style connections. Slave drivers must still be tri-state to share the return pair.

| Mode | Wires | Duplex | Typical use |
| --- | --- | --- | --- |
| Two-wire | 1 twisted pair (+ optional ground) | Half-duplex | Most industrial multidrop buses (Modbus RTU) |
| Four-wire | 2 twisted pairs (+ optional ground) | Full-duplex (master to/from slaves) | Devices with separate Tx/Rx pairs, legacy systems |

#### Bias (Fail-Safe) Resistors

When no driver is active (bus idle), the differential voltage is undefined and noise can be interpreted as data, producing false start bits and framing errors. Bias (fail-safe) resistors force a known idle state (logic 1, mark) with a small differential voltage:

- A pull-up resistor from line A (or the "non-inverting" line by the manufacturer's labeling) to +V, and a pull-down resistor from line B to ground, at one place on the bus (typically at the master or at one end).
- Typical values are 450–650 Ω each with 120 Ω end terminations; the exact values depend on supply voltage and the number of terminations.

The bias network must ensure a minimum differential voltage (at least 200 mV plus margin) across the termination loading. The idle differential voltage, given supply $V_{cc}$, bias resistors $R_b$ each, and the parallel termination $R_T$ (two 120 Ω resistors in parallel is 60 Ω):

$$V_{idle} = V_{cc} \cdot \frac{R_{T,eq}}{2 R_b + R_{T,eq}}$$

**Example:** With $V_{cc} = 5$ V, $R_b = 560$ Ω, and $R_{T,eq} = 60$ Ω: $V_{idle} = 5 \times \frac{60}{1120 + 60} \approx 0.254$ V, which exceeds the 200 mV threshold by a small margin. Adjust resistor values or use transceivers with built-in fail-safe biasing for more margin.

**Key Points**

- Apply bias at **one point** only; multiple bias networks lower the effective resistance, overload the bus, and reduce the differential idle voltage.
- Many modern transceivers and PLC ports have built-in fail-safe receivers or selectable bias settings. Follow the manufacturer's guidance.

#### Termination

At high data rates or long cables, signal reflections occur where the line impedance changes. A termination resistor matched to the cable characteristic impedance $Z_0$ (typically 120 Ω for RS-485 twisted pair cable) absorbs the signal at the ends and prevents reflections.

- Terminate at the **two physical ends** of the bus (trunk), not at intermediate nodes.
- Use a resistor value close to the cable's characteristic impedance.
- Some designs add an RC (series capacitor) termination to reduce DC loading, blocking DC current and preserving bias voltage.

A rule of thumb to decide whether termination is needed: reflections matter when the signal rise time is short compared with the round-trip propagation time of the cable. The one-way propagation delay is:

$$t_{pd} = \frac{L}{v_p} = L \cdot \frac{1}{c \cdot VF}$$

Where $L$ is the cable length, $c \approx 3 \times 10^8$ m/s, and $VF$ is the velocity factor of the cable (roughly 0.6–0.7 for typical twisted pair).

**Example:** For $L = 300$ m and $VF = 0.66$, $t_{pd} = \frac{300}{0.66 \times 3 \times 10^8} \approx 1.5$ µs. At 9600 baud, the bit time is about 104 µs, much longer than the round-trip delay, so termination has little effect and can often be omitted at low speeds and short distances; at 1 Mbps (1 µs bit time), termination is essential. [Inference] A common guideline is to terminate when the round-trip time exceeds roughly one third to one half of the driver rise time; exact criteria vary by source.

#### Topology Rules

| Topology | Recommendation |
| --- | --- |
| Linear bus (daisy chain) | Preferred; nodes connect along a single trunk |
| Short stubs | Keep stub (drop) lengths as short as practical (often under a few centimeters to tens of centimeters at higher speeds) |
| Star | Avoid; branches create reflections and impedance mismatches |
| Ring | Not appropriate |
| Repeaters or hubs | Use to extend segment length or node count |

```mermaid
flowchart LR
    subgraph Good[Recommended: Linear Bus]
        A1[Node] --- A2[Node] --- A3[Node] --- A4[Node]
    end
    subgraph Poor[Avoid: Star / Long Stubs]
        C[Hub Point] --- B1[Node]
        C --- B2[Node]
        C --- B3[Node]
        C --- B4[Node]
    end
```

#### Direction Control (Half-Duplex)

In two-wire RS-485, the transmitter must enable its driver only for the duration of its own transmission.

| Method | Description |
| --- | --- |
| Automatic direction control (in transceiver or converter) | Hardware detects TX activity and switches direction; no software involvement |
| RTS-controlled | UART's RTS output drives the DE/RE pins; the driver stack asserts RTS during transmit |
| GPIO-controlled | Software toggles a pin around each transmission |
| Built-in RS-485 mode in UART | Hardware manages DE timing |

The driver must be disabled promptly after the last stop bit is shifted out. If it stays enabled too long, it can corrupt the beginning of the reply from the responding node (turnaround time). If it is disabled too early, the last byte(s) can be truncated.

**Key Points**

- Turnaround delay must be considered in master timing: allow the driver to release the bus and the slave to begin transmission.
- With software-controlled direction, ensure the UART transmit shift register is empty (not just the FIFO) before releasing the driver.

#### Ground Reference and Common-Mode Range

RS-485 receivers tolerate a limited common-mode voltage (−7 V to +12 V). Ground potential differences between distant nodes can exceed this range or drive ground currents through shields. Approaches include:

- Connect a signal common (third wire) between nodes, through a small resistor (for example, 100 Ω) in some designs to limit ground loop current.
- Use isolated RS-485 transceivers or isolated converters, which separate the ground of each node from the bus common.
- Avoid using the cable shield as the only signal ground path.

### Comparison of RS-232, RS-422, and RS-485

| Feature | RS-232 | RS-422 | RS-485 |
| --- | --- | --- | --- |
| Signaling | Single-ended | Differential | Differential |
| Topology | Point-to-point | One driver, up to 10 receivers | Multipoint (multiple drivers and receivers) |
| Duplex | Full (separate TxD and RxD) | Full (four-wire) | Half (two-wire) or full (four-wire) |
| Max devices | 2 | 1 driver + 10 receivers | 32 UL (more with low-UL parts) |
| Max cable length | ~15 m (nominal) | ~1200 m | ~1200 m |
| Max data rate | ~20 kbps nominal (higher in practice at short range) | 10 Mbps | 10 Mbps and above (short distance) |
| Driver output | ±5 to ±15 V | ±2 to ±6 V differential | ±1.5 V min differential into 54 Ω |
| Receiver sensitivity | ±3 V | ±200 mV | ±200 mV |
| Common-mode range | Not applicable (ground referenced) | ±7 V | −7 V to +12 V |
| Noise immunity | Low | High | High |
| Wires (minimum, excluding shield) | 3 (TxD, RxD, GND) | 4 (+ ground) | 2 (+ ground) |
| Typical PLC use | Programming ports, HMI, peripherals | Point-to-point long haul, encoders | Modbus RTU, multi-drop instrument buses |

### Cable and Wiring Practices

#### Cable Selection

| Application | Recommended cable |
| --- | --- |
| RS-232 | Shielded multiconductor, low capacitance, short length |
| RS-422 | Shielded twisted pair (one pair for each direction) |
| RS-485 | Shielded twisted pair with characteristic impedance near 120 Ω (for example, 22–24 AWG, low capacitance) |

- Use **twisted pairs** so noise couples equally into both conductors, and the differential receiver rejects it.
- Low-capacitance cable (for example, about 50 pF/m or lower) supports higher speeds and longer distances.
- Consider whether the third conductor (signal common) should be part of the shielded cable.

#### Shielding and Grounding

- Ground the shield at **one end** (commonly at the master or panel) to avoid ground loops, unless the manufacturer specifies otherwise. At high frequencies, some designs terminate the far end through a capacitor.
- Keep the shield continuous through connectors and junctions.
- Do not use the shield as the only signal common conductor.
- Route serial cables away from motor cables, VFD outputs, contactors, and other noise sources. Cross power cables at right angles.

#### Connector and Terminal Practices

- Mark A/B (or +/−) polarity clearly, since labeling conventions differ (for example, "A" may be the inverting or non-inverting line depending on manufacturer).
- Use ferrules on stranded wires in terminal blocks and keep unshielded end lengths short.
- Follow the vendor's pinout for RJ45 and DB-9 RS-485 and RS-422 ports, which are not standardized.

**Key Points**

- If communication fails and other settings are correct, swapping the A and B conductors is a common first diagnostic step for RS-485 and RS-422 links (with power removed where required and after confirming the port documentation).

### Isolation and Protection

| Measure | Purpose |
| --- | --- |
| Galvanic isolation (isolated transceiver or converter) | Breaks ground loops, tolerates large ground potential differences, protects electronics |
| TVS diodes / surge protectors | Clamp transient overvoltages induced by lightning or switching |
| Gas discharge tubes | Handle large surges in outdoor or long cable runs |
| Series resistors / PTC fuses | Limit fault current and protect against wiring faults |
| Failsafe/hot-swap-capable transceivers | Tolerate connection or disconnection on a live bus |

Isolation is particularly beneficial when devices are powered from different supplies or different buildings, or in noisy environments such as around VFDs.

### Converters and Adapters

| Converter | Use |
| --- | --- |
| RS-232 to RS-485/RS-422 | Connect a PC or PLC RS-232 port to a multidrop bus |
| USB to RS-232/RS-485/RS-422 | Connect a laptop to a serial network for programming and diagnostics |
| Serial-to-Ethernet device server / gateway | Bridge serial devices onto Ethernet (Modbus TCP, raw TCP) |
| Optical (fiber) converters | Extreme noise immunity and long distance |
| Repeaters | Extend the segment length or increase node count |

Converters differ in automatic direction control, isolation, termination and bias features, and latency. For half-duplex RS-485, choose converters with automatic direction detection or RTS control as required by the host software.

### Serial Timing in Protocols (Modbus RTU as an Example)

Modbus RTU uses time gaps to delimit frames instead of start and end characters:

- **Inter-character timeout ($t_{1.5}$):** Maximum gap between characters within a frame, defined as 1.5 character times.
- **Inter-frame delay ($t_{3.5}$):** Minimum silent interval separating frames, defined as 3.5 character times.

For baud rates above 19200, the Modbus specification recommends fixed values of 750 µs for $t_{1.5}$ and 1.75 ms for $t_{3.5}$ to avoid excessively tight timing on fast links.

$$t_{3.5} = 3.5 \times \frac{N_{frame}}{\text{Baud}}$$

**Example:** At 9600 baud with 11-bit frames (8E1): $t_{char} = \frac{11}{9600} \approx 1.146$ ms, so $t_{3.5} \approx 4.0$ ms.

Estimated master poll cycle for $n$ slaves with request length $M_{req}$ and response length $M_{resp}$ bytes, plus slave processing time $t_{proc}$ and turnaround $t_{ta}$:

$$t_{cycle} \approx n \cdot \left[ (M_{req} + M_{resp}) \cdot t_{char} + t_{proc} + t_{ta} + 2\,t_{3.5} \right]$$

**Example:** 10 slaves; read of 10 registers (request 8 bytes, response 25 bytes) at 19200 baud, 8E1 ($t_{char} = 11/19200 \approx 0.573$ ms), $t_{proc} = 5$ ms, $t_{ta} = 1$ ms, $t_{3.5} = 2.0$ ms:

Per slave: $33 \times 0.573 \approx 18.9$ ms, plus $5 + 1 + 4 = 10$ ms, so approximately 28.9 ms. For 10 slaves: about 289 ms per full poll cycle. [Inference] Real cycle times depend on device response, master implementation, and retries.

### PLC Configuration Considerations

#### Typical Serial Port Parameters

| Parameter | Options |
| --- | --- |
| Physical mode | RS-232, RS-422, RS-485 two-wire, RS-485 four-wire (some ports are jumper- or software-selectable) |
| Baud rate | 1200 to 115200 (and higher on some ports) |
| Data bits | 7 or 8 |
| Parity | None, even, odd |
| Stop bits | 1 or 2 |
| Protocol | Modbus RTU master/slave, ASCII, DF1, custom |
| Slave address / node ID | Unique per device (Modbus 1–247) |
| Response timeout | Time master waits for reply |
| Retries | Number of retransmissions before flagging an error |
| Inter-frame / turnaround delay | Time between transmissions |
| RTS/CTS or direction control | Enable and delays |

#### Structured Text Example: ASCII Serial Message Handling

The generic pattern below illustrates a request/response exchange using abstract send and receive function blocks. Actual function block names, parameters, and data types depend on the PLC platform.

```iecst
VAR
    Send_Trigger   : BOOL;
    Tx_Buffer      : STRING[64];
    Rx_Buffer      : STRING[64];
    Send_Done      : BOOL;
    Rx_Done        : BOOL;
    Rx_Timeout     : BOOL;
    State          : INT := 0;
    Timeout_Timer  : TON;
    Retry_Count    : INT := 0;
    Max_Retries    : INT := 3;
    Comm_Fault     : BOOL;
END_VAR

Timeout_Timer(IN := (State = 1), PT := T#500ms);
Rx_Timeout := Timeout_Timer.Q;

CASE State OF
    0: // Idle
        IF Send_Trigger THEN
            Tx_Buffer := 'READ?';           // Command string; terminator handling is platform specific
            // Call platform-specific SEND function here
            State := 1;
        END_IF;

    1: // Waiting for reply
        // Call platform-specific RECEIVE function here
        IF Rx_Done THEN
            Retry_Count := 0;
            Comm_Fault  := FALSE;
            State := 2;
        ELSIF Rx_Timeout THEN
            Retry_Count := Retry_Count + 1;
            IF Retry_Count >= Max_Retries THEN
                Comm_Fault := TRUE;
                Retry_Count := 0;
                State := 0;
            ELSE
                State := 0;                 // Retry the request
            END_IF;
        END_IF;

    2: // Process reply
        // Parse Rx_Buffer here (validate length, checksum, delimiters)
        State := 0;
END_CASE;
```

**Output:** The PLC sends a request, waits up to 500 ms for a reply, retries up to three times on timeout, and raises `Comm_Fault` if all attempts fail. Parsing and validation logic are application specific.

#### Communication Watchdog and Fault Handling

- Monitor response timeouts, CRC/parity error counters, and retry counts.
- Define a safe state for outputs controlled through serial devices when communication is lost.
- Log diagnostic counters (messages sent, received, errors) for trend analysis.

### Commissioning Procedure

```mermaid
flowchart TD
    A[Identify electrical standard of each port: RS-232, RS-422, RS-485] --> B[Verify port pinout and A/B or TX/RX labeling]
    B --> C[Select cable type and wire with correct polarity]
    C --> D[Set matching baud rate, data bits, parity, stop bits]
    D --> E[Configure termination and bias at correct locations]
    E --> F[Set unique node addresses, protocol, timeouts]
    F --> G[Test with one node first using a serial monitor or protocol tester]
    G --> H{Communication OK?}
    H -- No --> I[Check polarity, settings, grounding, termination, direction control]
    I --> G
    H -- Yes --> J[Add remaining nodes one at a time]
    J --> K[Measure error rates and poll times under load]
    K --> L[Document settings, wiring, and addresses]
```

| Step | Check |
| --- | --- |
| 1 | Confirm each device's port type and whether it is DTE or DCE (RS-232) |
| 2 | Verify wiring against port documentation, including A/B or +/− polarity and ground |
| 3 | Match baud rate and framing on all devices |
| 4 | Confirm unique addresses on multipoint networks |
| 5 | Install termination at both ends of an RS-485 trunk only, and a single bias network |
| 6 | Verify DC voltage levels on the bus at idle (differential voltage and common-mode) |
| 7 | Test communication with one slave, then add slaves incrementally |
| 8 | Check error counters and response times under normal load |
| 9 | Test fault behavior: cable disconnect, power cycle, addressing conflicts |
| 10 | Record final settings and wiring diagrams |

### Measurement and Diagnostic Tools

| Tool | Use |
| --- | --- |
| Multimeter | Check idle differential voltage (RS-485/422), continuity, termination resistance (about 60 Ω across A-B with two 120 Ω terminations, power off) |
| Oscilloscope | View signal waveforms, rise times, reflections, noise, and bit timing (use differential probes or two channels with math) |
| Serial protocol analyzer / sniffer | Capture and decode frames without disturbing the bus |
| USB-serial adapter with terminal software | Send and receive test messages |
| Loopback plug | Test RS-232 port by connecting TxD to RxD |
| Breakout box | Inspect RS-232 signal lines and handshaking |

**Measurements for a healthy RS-485 bus:**

- Idle (no driver active): differential voltage $V_{AB}$ of at least +200 mV in the polarity that represents mark (magnitude typically 250 mV to 1 V with bias, depending on design).
- Transmitting: differential swing of at least 1.5 V into the loaded bus (commonly 2–5 V).
- Resistance across A and B with power off: about 60 Ω with two 120 Ω terminations (lower if extra terminations or loading are present, and 120 Ω if only one termination exists).

### Troubleshooting

| Symptom | Likely causes | Corrective actions |
| --- | --- | --- |
| No communication at all | Wrong cable (straight versus null modem), reversed A/B, wrong port mode, mismatched protocol | Check port pinouts and DTE/DCE, swap A/B, verify RS-232/422/485 mode selection |
| Garbled data or framing errors | Baud rate, parity, or stop bit mismatch; noise | Match serial settings, improve shielding, check cable |
| Intermittent errors | Poor connections, missing termination or bias, ground noise, long stubs | Tighten terminals, add termination and bias, shorten stubs, add isolation |
| Errors that increase with baud rate | Reflections, excessive capacitance, cable too long | Lower baud rate, terminate properly, use better cable |
| Master receives its own transmitted data (echo) | Receiver enabled during transmit on two-wire RS-485, or converter echo | Disable receiver during transmit or ignore echo in software |
| First byte(s) of reply missing | Slow driver disable or slave turnaround overlap | Adjust direction-control timing and inter-frame delay |
| Last byte of a message truncated | Driver disabled too early (before UART shift register empty) | Delay driver disable until transmission is complete |
| One slave works, several fail | Duplicate addresses, excessive loading, stub too long, missing termination | Verify unique addresses, check unit load, restructure wiring |
| Errors when nearby motors or VFDs run | Coupling from power cables, insufficient shielding, ground loop | Reroute cables, use shielded twisted pair, add isolation, ground shield correctly |
| Communication works on bench but not in the field | Longer cables, ground potential differences, noise | Add isolation, termination, and bias; use higher-quality cable |
| Bus stuck or noisy when idle | Missing bias (floating bus) | Add fail-safe biasing at one location or use fail-safe transceivers |
| Device damaged after connection | Overvoltage, incorrect connection between RS-232 and RS-485, ground fault | Verify port type before connecting, add protection, use isolated devices |
| Timeouts on the master | Slave not responding, wrong address, timeout too short | Verify address, increase timeout, check response times |
| PC or adapter works but PLC does not | Adapter has automatic direction control or built-in bias that the PLC lacks | Compare biasing, termination, and direction-control behavior |

### Safety and Reliability Considerations

- Serial links carry control data but do not by themselves provide safety-rated communication. Safety functions require certified safety communication or hardwired safety circuits.
- Do not rely on parity alone for critical data. Use message-level CRC and application validation.
- Define fail-safe behavior for loss of communication (timeouts, output states, alarms).
- Use isolation and surge protection in installations subject to lightning, large ground potential differences, or heavy electrical noise.
- Follow lockout/tagout when working on equipment connected to serial networks, since connected drives or actuators may move unexpectedly.
- Do not connect RS-232 ports to RS-485/RS-422 terminals or vice versa without a proper converter; the voltage levels and topologies are incompatible and can damage devices.

### Best Practices

1. **Match the electrical standard first,** then the framing settings, then the protocol.
2. **Use RS-485 (or RS-422) for distance, noise, and multidrop needs,** and reserve RS-232 for short point-to-point links.
3. **Wire RS-485 as a linear daisy chain** with short stubs, and terminate both ends only.
4. **Provide one bias network** (or use fail-safe transceivers) to define the idle state.
5. **Use shielded twisted pair cable** with appropriate impedance, and ground the shield correctly.
6. **Isolate the bus** when nodes are in different ground domains or in noisy environments.
7. **Choose baud rate conservatively.** Use the lowest rate that meets the cycle-time requirement, since lower rates improve margin.
8. **Calculate polling time** based on message sizes, baud rate, and slave response time, and confirm it under load.
9. **Manage direction control precisely** in half-duplex systems.
10. **Label polarity and addresses** and document settings for maintenance.
11. **Monitor communication diagnostics** (error counters, timeouts) and trend them.
12. **Consider Ethernet-based alternatives** for new installations needing higher bandwidth, while retaining RS-485 for legacy and simple device connections.

### Conclusion

RS-232, RS-422, and RS-485 define the electrical layer of serial communication used throughout PLC systems. RS-232 is a single-ended, short-distance, point-to-point interface suited to programming ports and peripherals. RS-422 uses differential signaling to support long-distance, high-speed links with one driver and multiple receivers. RS-485 extends the differential approach to true multipoint networks, making it the dominant physical layer for multidrop industrial buses such as Modbus RTU. Reliable operation depends on matching baud rate and framing, using appropriate cable and shielding, terminating and biasing RS-485 correctly, controlling driver direction in half-duplex mode, managing ground potential differences with isolation, and calculating timing so the poll cycle meets process needs. Because port pinouts, polarity labels, termination and bias provisions, and supported speeds differ across manufacturers and models, the device and cable documentation are the authoritative sources for exact wiring and settings.

**Related Topics**

- Modbus RTU and Modbus ASCII protocol details
- Serial-to-Ethernet gateways and device servers
- Modbus TCP and industrial Ethernet protocols
- PROFIBUS DP physical layer (RS-485 based)
- DF1 and vendor-specific serial protocols
- CRC, LRC, and checksum error detection
- Industrial cabling, shielding, and grounding practices
- Surge protection and galvanic isolation for communication lines
- Serial communication troubleshooting and protocol analysis
- CAN bus and fieldbus physical layers
- UART configuration and RS-485 direction control
- Migration strategies from serial to Ethernet-based communication