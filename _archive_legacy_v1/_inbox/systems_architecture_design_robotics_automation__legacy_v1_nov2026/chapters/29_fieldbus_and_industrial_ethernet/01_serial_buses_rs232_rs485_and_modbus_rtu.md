## Serial Buses: RS232, RS485 and Modbus RTU


### Introduction

**Serial buses** transfer data one bit at a time over a small number of conductors. In robotics and industrial automation, three technologies from this family appear constantly:

- **RS-232** (TIA/EIA-232): a single-ended, point-to-point serial interface used for configuration ports, legacy peripherals, GPS and IMU modules, barcode readers, and console access.
- **RS-485** (TIA/EIA-485): a differential, multi-drop electrical interface that supports many nodes on one cable over long distances in electrically noisy environments.
- **Modbus RTU**: an application-layer, master/slave (client/server) protocol, usually carried over RS-485 (sometimes RS-232), used for drives, sensors, power meters, temperature controllers, and PLC peripherals.

An important distinction runs through this entire topic: **RS-232 and RS-485 are physical-layer (electrical) standards**. They define voltage levels, signaling, and topology, but not framing, addressing, or message semantics. **Modbus RTU** sits above them and defines addressing, function codes, framing, and error checking. Many devices pair a UART with an RS-485 transceiver and a vendor protocol (or Modbus RTU) on top.

> Parameters, limits, and behaviors described here vary by transceiver, cable, device vendor, and firmware. Values such as maximum distance and baud rate are guidelines that depend on cable quality, topology, and noise. Always consult device datasheets and validate on the actual installation.

**Key Points**

- RS-232 is single-ended and point-to-point. RS-485 is differential and multi-drop.
- RS-485 half-duplex requires direction control (transmit/receive switching) and bus biasing and termination.
- Modbus RTU frames are delimited by silent time intervals, not by start/end characters.
- Serial buses have no built-in collision handling, discovery, or authentication, so the master schedule, timeouts, and wiring discipline determine reliability.

---

### Serial Communication Fundamentals

#### Asynchronous Serial Framing (UART)

Asynchronous serial links have no shared clock line. Both ends agree on the **baud rate** in advance, and each character is framed with start and stop bits so the receiver can resynchronize at every byte.

A typical frame (often written 8N1):

| Element | Description |
| --- | --- |
| Idle | Line held at the "mark" level (logic 1) |
| Start bit | One bit at logic 0, signals the beginning of a character |
| Data bits | 5 to 9 bits (commonly 8), least significant bit first |
| Parity bit (optional) | Even, odd, none, mark, or space |
| Stop bit(s) | 1, 1.5, or 2 bits at logic 1 |

```mermaid
flowchart LR
    I[Idle: line high] --> S[Start bit: low]
    S --> D0[D0 LSB]
    D0 --> D1[D1]
    D1 --> D2[D2]
    D2 --> D3[D3]
    D3 --> D4[D4]
    D4 --> D5[D5]
    D5 --> D6[D6]
    D6 --> D7[D7 MSB]
    D7 --> P[Parity bit: optional]
    P --> E[Stop bit: high]
    E --> I2[Idle or next start bit]
```

**Throughput.** The number of bits on the wire per character is $N_{bits} = 1 + N_{data} + N_{parity} + N_{stop}$. For 8E1, this is $1 + 8 + 1 + 1 = 11$ bits. Character time and effective byte rate are:

$$T_{char} = \frac{N_{bits}}{\text{baud}}, \qquad R_{bytes} = \frac{\text{baud}}{N_{bits}}$$

| Format | Bits per character | Bytes/s at 9600 baud | Bytes/s at 115200 baud |
| --- | --- | --- | --- |
| 8N1 | 10 | 960 | 11,520 |
| 8E1 / 8O1 | 11 | about 873 | about 10,473 |
| 8N2 | 11 | about 873 | about 10,473 |

**Receiver sampling and baud tolerance.** UART receivers typically sample near the middle of each bit (often with 16x oversampling). Over a 10-bit frame, the cumulative timing error must stay under about half a bit at the last sampled bit, so the combined baud rate mismatch between the two ends should be kept well under roughly 2 to 3 percent in practice, with less being better. [Inference: the exact tolerance depends on the UART's sampling scheme and the frame length.] Poor clock sources (internal RC oscillators) and unlucky baud-divisor combinations are common causes of framing errors at higher baud rates.

**Common UART error flags**

| Error | Meaning | Typical Cause |
| --- | --- | --- |
| Framing error | Stop bit not seen at expected time | Baud mismatch, noise, wrong frame format, break condition |
| Parity error | Parity check failed | Noise, parity setting mismatch |
| Overrun error | New byte arrived before the previous was read | Slow interrupt service, missing FIFO or DMA |
| Break condition | Line held low longer than a full frame | Disconnected or faulted transmitter, deliberate break |

#### Simplex, Half-Duplex, and Full-Duplex

| Mode | Description | Example |
| --- | --- | --- |
| Simplex | One direction only | Some sensors that only transmit |
| Half-duplex | Both directions, one at a time | RS-485 two-wire, Modbus RTU |
| Full-duplex | Both directions simultaneously | RS-232 (TX and RX on separate wires), RS-422, RS-485 four-wire |

---

### RS-232

#### Electrical Characteristics

RS-232 uses **single-ended** signaling referenced to a common ground, with **bipolar** voltage levels and inverted logic.

| Condition | Logic Level | Voltage at Transmitter | Voltage at Receiver (valid) |
| --- | --- | --- | --- |
| Mark (idle, binary 1) | Logic 1, "OFF" | −5 V to −15 V | −3 V to −15 V |
| Space (binary 0) | Logic 0, "ON" | +5 V to +15 V | +3 V to +15 V |
| Undefined | N/A | N/A | −3 V to +3 V (transition region) |

Common design values: transmitters swing about ±5 V to ±12 V depending on the driver chip. Receivers must tolerate up to ±25 V on their inputs per the standard. Level shifters such as the MAX232 family and many modern equivalents generate the bipolar levels from a single 3.3 V or 5 V supply using charge pumps.

**Do not connect RS-232 signals directly to a microcontroller UART pin.** Microcontroller UARTs use TTL/CMOS levels (0 V and 3.3 V or 5 V). A level shifter (RS-232 transceiver) is required, and the inversion is handled by that device.

#### Topology and Limits

- **Point-to-point only**: one driver and one receiver per signal line.
- **Distance and speed**: the original standard specifies a cable capacitance limit (about 2500 pF) rather than a distance, and the commonly quoted 15 m figure is a guideline. Practical distance falls as baud rate increases. [Unverified: figures such as "about 15 m at 19.2 kbaud" are rules of thumb. Actual reach depends on cable capacitance and the transceivers used.]
- **Single-ended and ground-referenced**: ground potential differences between devices add noise and, at the extreme, can damage ports.
- **Typical baud rates**: 9600, 19200, 38400, 57600, 115200, with many modern transceivers supporting 250 kbaud to 1 Mbaud.

#### Connectors and Signals

The DB-9 (DE-9) connector is the most common today, with DB-25 appearing on legacy equipment.

| DB-9 Pin | Signal | Direction (from DTE) | Description |
| --- | --- | --- | --- |
| 1 | DCD | In | Data Carrier Detect |
| 2 | RXD | In | Receive Data |
| 3 | TXD | Out | Transmit Data |
| 4 | DTR | Out | Data Terminal Ready |
| 5 | GND | N/A | Signal ground |
| 6 | DSR | In | Data Set Ready |
| 7 | RTS | Out | Request To Send |
| 8 | CTS | In | Clear To Send |
| 9 | RI | In | Ring Indicator |

**DTE and DCE.** A **DTE** (Data Terminal Equipment, such as a PC) transmits on pin 3 and receives on pin 2. A **DCE** (Data Communications Equipment, such as a modem) is the reverse. Connecting DTE to DCE uses a straight-through cable. Connecting DTE to DTE (for example, a PC to a robot controller console port that is also wired as DTE) requires a **null-modem** cable that crosses TXD/RXD (and usually the handshake lines).

**Minimal three-wire connection:** TXD, RXD, GND. Many embedded devices use only these.

```mermaid
flowchart LR
    subgraph DTE_A[Device A - DTE]
      A_TX[TXD pin 3]
      A_RX[RXD pin 2]
      A_GND[GND pin 5]
    end
    subgraph DTE_B[Device B - DTE]
      B_TX[TXD pin 3]
      B_RX[RXD pin 2]
      B_GND[GND pin 5]
    end
    A_TX --> B_RX
    B_TX --> A_RX
    A_GND --- B_GND
```

*Null-modem (three-wire) connection between two DTE devices.*

#### Flow Control

| Method | Mechanism | Notes |
| --- | --- | --- |
| None | Sender transmits freely | Requires receiver to keep up or buffer sufficiently |
| Hardware (RTS/CTS) | Receiver deasserts CTS to pause the sender | Reliable, needs two extra wires |
| Software (XON/XOFF) | In-band control characters (0x11 and 0x13) pause and resume | Unsuitable for binary data unless escaped |

#### RS-232 Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Simple, universal, easy to debug | Point-to-point only |
| Low cost, minimal software | Limited distance, susceptible to noise |
| Widely supported in legacy equipment | Ground loops and ground-potential shifts |
| Handshake lines available | Largely replaced by USB, Ethernet, and RS-485 in new designs |

USB-to-serial adapters are common, and their chip quality and driver behavior (latency timers, buffering) can affect timing-sensitive protocols. Verify adapter latency settings when running protocols with tight inter-frame timing.

---

### RS-485

#### Electrical Characteristics

RS-485 uses **differential signaling** on a twisted pair, labeled **A** and **B** (also seen as D−/D+, or inverted/non-inverted). The receiver responds to the voltage difference between the two lines, so noise that couples equally onto both conductors (common-mode noise) is largely rejected.

| Parameter | Typical Value (TIA/EIA-485) |
| --- | --- |
| Differential output (driver, loaded) | at least 1.5 V into 54 Ω |
| Receiver input sensitivity | ±200 mV differential |
| Common-mode voltage range | −7 V to +12 V |
| Unit loads | 32 standard unit loads (more with fractional-load transceivers) |
| Maximum data rate | 10 Mbit/s and above (short distances) |
| Maximum cable length | about 1200 m (4000 ft) at low data rates |

The line states are defined by the sign of the differential voltage $V_{AB} = V_A - V_B$:

$$V_{AB} > +200\ \text{mV} \Rightarrow \text{logic 0 (space)} \qquad V_{AB} < -200\ \text{mV} \Rightarrow \text{logic 1 (mark)}$$

[Unverified: the A/B naming and polarity conventions are inconsistent between manufacturers. Some label the non-inverting line "A" and others "B". Verify against the device datasheet, and when a link works only after swapping the pair, polarity labeling is the likely reason.]

**Distance versus data rate.** The practical maximum length falls as data rate rises (cable capacitance and attenuation, bit-time distortion). A frequently cited rule of thumb is that the product of cable length and data rate stays below roughly $10^{8}\ \text{m·bit/s}$ for the usual cable types, so 1200 m at about 100 kbit/s, and about 10 m at 10 Mbit/s. [Inference: this is an approximation and depends on cable, termination, and the acceptable signal distortion.]

For typical industrial installations, 9600 to 115200 baud over tens to hundreds of meters is routine.

#### Transceivers and Direction Control

A half-duplex RS-485 transceiver combines a driver and a receiver on the same pair, with two control pins:

| Pin | Function |
| --- | --- |
| DE (Driver Enable) | High enables the driver, low places it in high impedance |
| RE̅ (Receiver Enable, active low) | Low enables the receiver |

Many designs tie DE and RE̅ together into a single direction control: high to transmit, low to receive.

```mermaid
flowchart LR
    MCU[Microcontroller UART] -- TX --> DI[DI]
    MCU -- RX --> RO[RO]
    MCU -- GPIO direction --> DERE[DE and RE tied]
    subgraph XCVR[RS-485 transceiver]
      DI
      RO
      DERE
    end
    XCVR --> A[A line]
    XCVR --> B[B line]
```

**Direction control methods**

| Method | Description | Trade-offs |
| --- | --- | --- |
| GPIO controlled by software | Assert DE before the first byte, release after the last byte has fully left the shift register | Timing-critical, must wait for transmit-complete, not just buffer-empty |
| UART hardware RTS/DE mode | UART drives DE automatically (supported by many MCUs and by Linux with RS-485 ioctl support) | Most reliable, least software jitter |
| Automatic-direction converter | Circuit senses TX activity and enables the driver | Convenient (USB-RS485 dongles), can corrupt timing at high baud rates or with certain bit patterns |
| Full-duplex (four-wire) | Separate transmit and receive pairs | No switching, but double the wiring, master/slave arrangement required |

A classic bug is releasing the driver too early (when the transmit buffer is empty but the last byte is still shifting out), which truncates the final byte or CRC. Another is releasing it too late, which stops the master from seeing the beginning of a fast reply.

#### Topology: Linear Bus with Termination and Biasing

RS-485 is designed for a **linear (daisy-chain) bus**, not a star or a ring.

- **Termination:** a resistor equal to the cable's characteristic impedance (commonly 120 Ω for twisted pair) at **each of the two physical ends** of the bus, and **only at the ends**. Termination prevents reflections that corrupt signals at higher speeds or longer distances.
- **Biasing (fail-safe):** when no driver is active (idle bus), the differential voltage can float near 0 V, and a receiver may interpret noise as data. Bias resistors pull the bus to a defined idle state (A pulled to a higher voltage than B in the conventions of most devices, giving logic 1). Biasing is typically applied at **one location** (often at the master), not at every node.
- **Stubs (drops):** keep branches off the main bus as short as possible, and avoid stubs at higher baud rates.
- **Ground reference:** a third conductor (signal common or shield, depending on practice) can limit common-mode voltage between nodes, which must remain within −7 V to +12 V.
- **Shield:** connect the cable shield to protective earth at **one end** (or as specified by the site's grounding practice) to avoid ground loops.

```mermaid
flowchart LR
    M[Master] --- N1[Slave 1] --- N2[Slave 2] --- N3[Slave 3] --- N4[Slave N]
    T1[120 ohm termination] --- M
    N4 --- T2[120 ohm termination]
    BIAS[Bias network: pull-up on A, pull-down on B] --- M
```

*Linear RS-485 bus with termination at both ends and a single bias point.*

**Biasing and termination interaction.** The bias resistors, together with the two termination resistors, load the bus. If $R_{term}$ is the termination in each end (60 Ω effective across the pair with two 120 Ω resistors in parallel), the bias resistors must be sized so that the idle differential voltage exceeds the receiver threshold with margin. For example, with a 5 V supply, a pull-up and pull-down of 560 Ω each (on a bus with two 120 Ω terminations) produce an idle differential voltage of roughly:

$$V_{idle} \approx V_{CC} \cdot \frac{R_{term,eff}}{2R_{bias} + R_{term,eff}} = 5 \cdot \frac{60}{2(560) + 60} \approx 0.25\ \text{V}$$

which is only slightly above the 200 mV threshold. [Inference: real designs often choose a lower bias resistance to gain margin, at the expense of driver loading. Follow the transceiver datasheet and the Modbus over serial line guide when sizing.]

**Number of nodes.** The 32 unit-load figure assumes standard transceivers (1 unit load each). Modern transceivers with 1/4, 1/8, or 1/2 unit load allow 128, 256, or 64 nodes on one segment, subject to cable quality and data rate. Repeaters extend segment count or distance.

**Galvanic isolation.** Isolated RS-485 transceivers (optical, magnetic, or capacitive isolation) protect against ground potential differences and surges, and are common in industrial products. [Inference: isolation is strongly advisable when nodes sit on different power systems or in different buildings.]

#### RS-485, RS-422, and RS-232 Comparison

| Feature | RS-232 | RS-422 | RS-485 |
| --- | --- | --- | --- |
| Signaling | Single-ended | Differential | Differential |
| Topology | Point-to-point | One driver, up to 10 receivers | Multi-drop, multiple drivers |
| Duplex | Full | Full (4 wires) | Half (2 wires) or full (4 wires) |
| Max nodes | 2 | 11 (1 driver + 10 receivers) | 32 unit loads (more with low-load transceivers) |
| Typical max distance | about 15 m | about 1200 m | about 1200 m |
| Typical max speed | about 1 Mbit/s (short) | about 10 Mbit/s | about 10 Mbit/s |
| Noise immunity | Low | High | High |
| Common-mode range | Ground reference | −7 V to +7 V | −7 V to +12 V |
| Typical use | Console, legacy peripherals | Point-to-multipoint data | Fieldbus (Modbus RTU, PROFIBUS DP, BACnet MS/TP, DMX512) |

**Key Points**

- RS-485 is the electrical layer under many fieldbuses (Modbus RTU, PROFIBUS DP, BACnet MS/TP, DMX512) even though their protocols differ.
- A correct RS-485 installation depends on three practices: daisy-chain topology, termination at the two physical ends, and a single bias point.
- Mixed baud rates, formats, or addresses are protocol-level problems that the physical layer cannot fix.

---

### Modbus RTU

#### Overview and Architecture

**Modbus** is an application-layer messaging protocol originally published by Modicon in 1979. It uses a **request/response** pattern between one **master** (client) and one or more **slaves** (servers). Modbus RTU (Remote Terminal Unit) is the compact **binary** serial encoding. Modbus ASCII is a less common text-encoded variant, and Modbus TCP is the Ethernet variant that uses a different framing.

On a serial line:

- Only **one master** is active on the bus. [Unverified: some vendors implement multi-master arbitration on top, which falls outside the standard.]
- Slaves never initiate messages. They reply only when addressed.
- The master addresses a slave by **unit address**. Addresses **1 to 247** are for individual slaves, **0** is **broadcast** (all slaves act on the request but none responds), and **248 to 255** are reserved.

```mermaid
sequenceDiagram
    participant M as Master
    participant S1 as Slave 1
    participant S2 as Slave 2
    M->>S1: Request, address 1, function 03
    S1-->>M: Response, address 1, function 03, data
    M->>S2: Request, address 2, function 06
    S2-->>M: Response, address 2, echo of request
    M->>S1: Broadcast, address 0, function 06
    Note over S1,S2: All slaves apply the write, none responds
```

#### Data Model

Modbus defines four primary tables, which differ in type and access:

| Table | Element Size | Access | Typical Use | Conventional Reference Range |
| --- | --- | --- | --- | --- |
| Coils | 1 bit | Read/Write | Digital outputs, relays | 0xxxx |
| Discrete Inputs | 1 bit | Read-only | Digital inputs, switch states | 1xxxx |
| Input Registers | 16 bit | Read-only | Analog inputs, measurements | 3xxxx |
| Holding Registers | 16 bit | Read/Write | Setpoints, configuration, internal values | 4xxxx |

**Addressing conventions.** The protocol itself uses a **zero-based 16-bit address** (0 to 65535) inside the message. Documentation often uses "reference numbers" such as `40001` for the first holding register, and this notation contains an offset of 1 plus the table prefix. So holding register `40001` corresponds to protocol address `0x0000`. Many integration problems arise from this off-by-one and from vendors documenting addresses either way. When a read returns the neighbor's value, suspect the off-by-one first.

Multi-register values (32-bit integers, 32-bit floats, 64-bit values) are stored across consecutive 16-bit registers. Modbus specifies **big-endian** order **within** each 16-bit register, but **leaves the order of registers (word order) for 32-bit values to the vendor**. Four combinations are seen in practice (often called ABCD, CDAB, BADC, DCBA). Always confirm with the device manual or by reading a known value.

#### Frame Format

A Modbus RTU frame (the **ADU**, application data unit) is:

| Field | Size | Description |
| --- | --- | --- |
| Address | 1 byte | Slave address (0 to 247) |
| Function code | 1 byte | Operation requested |
| Data | 0 to 252 bytes | Parameters or payload, depends on function |
| CRC | 2 bytes | CRC-16, low byte transmitted first |

The maximum RTU frame is **256 bytes** (1 + 1 + 252 + 2). The PDU (function code plus data) is at most 253 bytes.

**Frame delimiting by silence.** There are no start or end markers. A frame begins after a silent interval of at least **3.5 character times** and ends when a silent interval of 3.5 character times is observed. Within a frame, the gap between consecutive characters must not exceed **1.5 character times**, or the receiver treats the frame as incomplete and discards it.

At baud rates above 19200, the standard recommends **fixed** values instead of the scaled ones, because the computed times become unrealistically short for operating systems and UART buffering:

| Interval | Baud ≤ 19200 | Baud > 19200 |
| --- | --- | --- |
| Inter-character timeout ($t_{1.5}$) | 1.5 × character time | 750 µs |
| Inter-frame delay ($t_{3.5}$) | 3.5 × character time | 1.75 ms |

For an 11-bit character at 9600 baud, $T_{char} = 11/9600 \approx 1.146$ ms, so $t_{3.5} \approx 4.01$ ms and $t_{1.5} \approx 1.72$ ms.

```mermaid
sequenceDiagram
    participant Bus as Serial line
    Note over Bus: Silent at least 3.5 char times
    Bus->>Bus: Address
    Bus->>Bus: Function
    Bus->>Bus: Data bytes, gaps under 1.5 char times
    Bus->>Bus: CRC low, CRC high
    Note over Bus: Silent at least 3.5 char times, frame ends
```

**Character format.** The standard default is **8E1** (8 data bits, even parity, 1 stop bit). The standard also requires the device to support **8N2** (no parity, two stop bits), which preserves the 11-bit character length. Many devices allow **8N1** too, which is a common, non-compliant but widely used choice. Both ends must match exactly. Mixed formats are one of the top causes of "no response" and CRC errors.

#### CRC-16 (Modbus)

Modbus RTU uses a **CRC-16** with polynomial $x^{16} + x^{15} + x^{2} + 1$ (normal representation `0x8005`, reflected form `0xA001`), initial value `0xFFFF`, no final XOR, and bit-reflected processing. The CRC is computed over the address, function code, and data bytes, then appended with the **low byte first**.

```python
def crc16_modbus(data: bytes) -> int:
    crc = 0xFFFF
    for byte in data:
        crc ^= byte
        for _ in range(8):
            if crc & 0x0001:
                crc = (crc >> 1) ^ 0xA001
            else:
                crc >>= 1
    return crc & 0xFFFF


def with_crc(frame: bytes) -> bytes:
    crc = crc16_modbus(frame)
    return frame + bytes([crc & 0xFF, (crc >> 8) & 0xFF])  # low byte first


# Read 2 holding registers starting at address 0 from slave 1
req = with_crc(bytes([0x01, 0x03, 0x00, 0x00, 0x00, 0x02]))
print(req.hex(" "))
```

**Output**



```
01 03 00 00 00 02 c4 0b
```

The CRC bytes `C4 0B` shown in this well-known test vector indicate low byte `0xC4` followed by high byte `0x0B`, so the CRC value is `0x0BC4`. A receiver recomputes the CRC over the entire frame including the two CRC bytes, and a valid frame yields a result of `0x0000`.

#### Function Codes

| Code (hex) | Name | Operates On | Notes |
| --- | --- | --- | --- |
| 0x01 | Read Coils | Coils | Up to 2000 coils per request |
| 0x02 | Read Discrete Inputs | Discrete inputs | Up to 2000 per request |
| 0x03 | Read Holding Registers | Holding registers | Up to 125 registers per request |
| 0x04 | Read Input Registers | Input registers | Up to 125 registers per request |
| 0x05 | Write Single Coil | Coil | Value `0xFF00` = ON, `0x0000` = OFF |
| 0x06 | Write Single Register | Holding register |  |
| 0x0F (15) | Write Multiple Coils | Coils | Up to 1968 coils per request |
| 0x10 (16) | Write Multiple Registers | Holding registers | Up to 123 registers per request |
| 0x16 (22) | Mask Write Register | Holding register | AND/OR masks |
| 0x17 (23) | Read/Write Multiple Registers | Holding registers | Combined operation |
| 0x07 | Read Exception Status | Serial only | Short status byte |
| 0x08 | Diagnostics | Serial only | Loopback and counters (sub-functions) |
| 0x2B / 0x0E | Read Device Identification | Device | Vendor, product code, revision strings |

Devices commonly implement a subset. Some vendors also define **user-defined function codes** in the ranges 65 to 72 and 100 to 110.

The request limits derive from the 253-byte PDU size.

#### Read Holding Registers (0x03)

**Request**

| Byte(s) | Field |
| --- | --- |
| 1 | Slave address |
| 1 | Function code `0x03` |
| 2 | Starting address (high, low) |
| 2 | Quantity of registers (1 to 125) |
| 2 | CRC |

**Response**

| Byte(s) | Field |
| --- | --- |
| 1 | Slave address |
| 1 | Function code `0x03` |
| 1 | Byte count ($2 \times$ quantity) |
| 2 × N | Register values (each high byte first) |
| 2 | CRC |

**Example: read 2 holding registers starting at address 0 from slave 1.** If registers hold `0x0123` and `0x0456`:

| Direction | Frame (hex) |
| --- | --- |
| Request | `01 03 00 00 00 02 C4 0B` |
| Response | `01 03 04 01 23 04 56` + CRC |

#### Write Single Register (0x06) and Write Multiple Registers (0x10)

`0x06` request and response are identical (the slave echoes the request), carrying address, register value, and CRC. `0x10` request carries start address, quantity, byte count, then the register values. The response echoes the start address and quantity.

#### Exception Responses

When a slave receives a valid frame but cannot perform the request, it replies with the function code **ORed with `0x80`** and a one-byte **exception code**. For example, a failed read of holding registers returns function `0x83`.

| Code | Name | Typical Cause |
| --- | --- | --- |
| 0x01 | Illegal Function | Function not supported by the device |
| 0x02 | Illegal Data Address | Address or range not valid on the device |
| 0x03 | Illegal Data Value | Quantity or value out of range |
| 0x04 | Server Device Failure | Unrecoverable error during execution |
| 0x05 | Acknowledge | Long-running command accepted, poll for completion |
| 0x06 | Server Device Busy | Busy processing a long command, retry later |
| 0x0A | Gateway Path Unavailable | Gateway cannot allocate path (gateway scenarios) |
| 0x0B | Gateway Target Failed to Respond | Gateway got no reply from target |

A slave does **not** respond to frames with CRC errors, wrong address, or silence violations. The master observes this as a **timeout** (no response), which differs from an exception response (negative acknowledgment). Timeouts and exceptions need different handling logic.

#### Timing and Polling Design

**Transaction time.** For a request of $L_{req}$ bytes and a response of $L_{resp}$ bytes at character time $T_{char}$, the minimum duration of a transaction is:

$$T_{trans} = (L_{req} + L_{resp}) \cdot T_{char} + t_{3.5} \cdot 2 + T_{turn}$$

where $T_{turn}$ is the slave's processing and turnaround delay (device dependent, from under a millisecond to tens of milliseconds) and $t_{3.5}$ is counted at the end of each frame. For reading 10 holding registers (request 8 bytes, response $5 + 20 = 25$ bytes) at 19200 baud with 11-bit characters ($T_{char} \approx 0.573$ ms):

$$T_{trans} \approx (8 + 25)(0.573) + 2(2.0) + T_{turn} \approx 18.9 + 4.0 + T_{turn} \approx 22.9\ \text{ms} + T_{turn}$$

The master's scan time for $N$ devices is therefore approximately $N \cdot T_{trans}$, with no pipelining on a serial bus. Slow baud rates, many devices, and small reads quickly produce scan times of hundreds of milliseconds to seconds.

**Practical timing guidance**

- **Response timeout:** set the master's response timeout above the device's worst-case turnaround plus frame time, commonly in the range of 100 ms to 1 s. Vendors specify slave response behavior, so use their values. [Inference: the right value depends on device and baud rate.]
- **Turnaround delay (master):** after a broadcast, wait long enough for slaves to process the command before sending the next request. The standard suggests a delay in the range of tens to a hundred or more milliseconds. [Unverified: confirm with the device manual.]
- **Retries:** limit retries (for example 2 or 3), and use backoff. A non-responding device stalls the entire bus for the full timeout period each time it is polled, so mark repeatedly failing devices as offline and poll them less often.
- **Batching:** read contiguous registers in one request (up to 125) to amortize the fixed overhead per transaction. Group registers in the device map when designing a custom slave.
- **Priorities:** poll safety- or control-relevant devices more often than slow-changing ones (for example, temperature) using a weighted schedule.

**Key Points**

- Total scan time is the sum of all transactions on a single-master bus. Increasing baud rate and batching reads are the most effective optimizations.
- Timeouts on one slave delay every other slave, so failure handling directly affects control-loop timing.
- Modbus RTU is a polled, non-deterministic protocol, so it is not suitable for tight hard-real-time loops.

---

### Software Examples

#### Example 1: Minimal Modbus RTU Master with pymodbus

```python
# pip install pymodbus pyserial
# API shown for pymodbus 3.x. Import paths and keyword names vary between versions.
from pymodbus.client import ModbusSerialClient

client = ModbusSerialClient(
    port="/dev/ttyUSB0",
    baudrate=19200,
    parity="E",
    stopbits=1,
    bytesize=8,
    timeout=0.5,
)

if not client.connect():
    raise SystemExit("could not open serial port")

try:
    rr = client.read_holding_registers(address=0, count=2, slave=1)
    if rr.isError():
        print("Modbus error:", rr)
    else:
        print("registers:", rr.registers)

    wr = client.write_register(address=10, value=1500, slave=1)
    print("write error" if wr.isError() else "write ok")
finally:
    client.close()
```

**Output** (illustrative)



```
registers: [291, 1110]
write ok
```

In some pymodbus releases the unit-address keyword is `slave`, in others `unit` or `device_id`, so check the documentation of the installed version.

#### Example 2: Decoding 32-bit Values with Word Order Handling

```python
import struct

def regs_to_float32(r_hi: int, r_lo: int, word_order: str = "big") -> float:
    """Combine two 16-bit registers into an IEEE 754 float.
    word_order='big'    -> first register holds the high word (ABCD)
    word_order='little' -> first register holds the low word  (CDAB)
    """
    if word_order == "little":
        r_hi, r_lo = r_lo, r_hi
    raw = struct.pack(">HH", r_hi, r_lo)
    return struct.unpack(">f", raw)[0]

# Example: 25.5 degrees encoded as 0x41CC0000
print(regs_to_float32(0x41CC, 0x0000, "big"))     # ABCD
print(regs_to_float32(0x0000, 0x41CC, "little"))  # CDAB (same value, swapped words)
```

**Output**



```
25.5
25.5
```

When a device's float reads as an absurd value (such as `1.4e-41` or `3.8e+38`), try the other word order, then byte-swapped variants.

#### Example 3: Manual Modbus RTU Master over pyserial (Frame Level)

```python
import time
import serial   # pip install pyserial

def crc16_modbus(data: bytes) -> int:
    crc = 0xFFFF
    for b in data:
        crc ^= b
        for _ in range(8):
            crc = (crc >> 1) ^ 0xA001 if crc & 1 else crc >> 1
    return crc & 0xFFFF

def build_read_holding(slave: int, addr: int, count: int) -> bytes:
    pdu = bytes([slave, 0x03, addr >> 8, addr & 0xFF, count >> 8, count & 0xFF])
    crc = crc16_modbus(pdu)
    return pdu + bytes([crc & 0xFF, crc >> 8])

def read_response(port: serial.Serial, expected_len: int, timeout_s: float = 0.5) -> bytes:
    deadline = time.monotonic() + timeout_s
    buf = bytearray()
    while len(buf) < expected_len and time.monotonic() < deadline:
        chunk = port.read(expected_len - len(buf))
        buf.extend(chunk)
    return bytes(buf)

def parse_read_holding(frame: bytes, slave: int, count: int):
    if len(frame) < 5:
        raise TimeoutError("short or no response")
    if crc16_modbus(frame) != 0:
        raise ValueError("CRC error")
    if frame[0] != slave:
        raise ValueError("unexpected slave address")
    if frame[1] & 0x80:
        raise RuntimeError(f"Modbus exception code {frame[2]:#04x}")
    if frame[1] != 0x03 or frame[2] != 2 * count:
        raise ValueError("malformed response")
    return [int.from_bytes(frame[3 + 2 * i: 5 + 2 * i], "big") for i in range(count)]

with serial.Serial("/dev/ttyUSB0", 19200, bytesize=8, parity="E", stopbits=1, timeout=0.05) as p:
    slave, addr, count = 1, 0, 2
    p.reset_input_buffer()
    p.write(build_read_holding(slave, addr, count))
    p.flush()                       # wait for the OS to hand the bytes to the driver
    frame = read_response(p, expected_len=5 + 2 * count)
    print(parse_read_holding(frame, slave, count))
```

**Output** (illustrative)



```
[291, 1110]
```

This example shows the logic, but a user-space Python loop on a general-purpose OS cannot guarantee the 1.5 and 3.5 character-time intervals. Production masters rely on tested libraries, and on adapters and drivers whose latency is configured. Note that exception responses are shorter (5 bytes) than the expected normal response, so a robust implementation reads the first few bytes, checks the function code, and then determines the remaining length.

#### Example 4: RS-485 Direction Control on Linux

Linux supports kernel-assisted RS-485 mode on UARTs whose drivers implement it:

```python
import fcntl
import struct
import serial

# struct serial_rs485 from <linux/serial.h>: flags + delays + padding (32 bytes total)
TIOCSRS485 = 0x542F
SER_RS485_ENABLED        = 1 << 0
SER_RS485_RTS_ON_SEND    = 1 << 1
SER_RS485_RTS_AFTER_SEND = 1 << 2

with serial.Serial("/dev/ttyS1", 19200, parity="E", stopbits=1, timeout=0.5) as ser:
    flags = SER_RS485_ENABLED | SER_RS485_RTS_ON_SEND   # RTS high while sending
    delay_before_send_ms = 0
    delay_after_send_ms = 0
    payload = struct.pack("IIIIIIII",
                          flags, delay_before_send_ms, delay_after_send_ms,
                          0, 0, 0, 0, 0)
    fcntl.ioctl(ser.fileno(), TIOCSRS485, payload)
    # ... now ordinary writes drive DE through RTS
```

The `pyserial` library also provides `serial.rs485.RS485Settings` for the same purpose. Support depends on the specific serial driver and hardware. Many USB-to-RS485 adapters implement direction switching in hardware and need no software control.

#### Example 5: Modbus RTU Slave Skeleton (Microcontroller, C-like Pseudocode)

```c
/* Pseudocode: bare-metal RTU slave using a UART, a timer, and a half-duplex transceiver */
#define SLAVE_ADDR  17
static uint8_t  rx_buf[256];
static uint16_t rx_len;
static uint16_t holding[100];

void uart_rx_isr(uint8_t byte) {
    if (rx_len < sizeof rx_buf) rx_buf[rx_len++] = byte;
    timer_restart_t35();                /* every byte restarts the 3.5-char timer */
}

void timer_t35_expired_isr(void) {      /* frame end detected by silence */
    frame_ready = 1;
}

void poll(void) {
    if (!frame_ready) return;
    frame_ready = 0;
    uint16_t n = rx_len; rx_len = 0;

    if (n < 4)                         return;     /* too short */
    if (crc16(rx_buf, n) != 0)         return;     /* bad CRC: stay silent */
    uint8_t addr = rx_buf[0];
    if (addr != SLAVE_ADDR && addr != 0) return;   /* not for me, not broadcast */

    uint16_t resp_len = handle_pdu(&rx_buf[1], n - 3, &tx_buf[1]);  /* builds PDU */
    if (addr == 0) return;                          /* never answer broadcasts */

    tx_buf[0] = SLAVE_ADDR;
    append_crc(tx_buf, 1 + resp_len);
    rs485_enable_driver();                          /* DE high */
    uart_send(tx_buf, 3 + resp_len);
    uart_wait_transmit_complete();                  /* wait until last bit left the shifter */
    rs485_disable_driver();                         /* DE low */
}
```

Key implementation details: restart the silence timer on every received byte, stay silent on CRC errors and on wrong addresses, never reply to a broadcast, and release the driver only after the shift register is empty.

#### Example 6: ROS 2 Integration Pattern

A common architecture wraps the Modbus master in a dedicated node that polls on a fixed schedule and publishes decoded values, so the rest of the system never touches the serial port.

```python
import rclpy
from rclpy.node import Node
from std_msgs.msg import Float32
from pymodbus.client import ModbusSerialClient


class ModbusSensorNode(Node):
    def __init__(self):
        super().__init__("modbus_sensor")
        self.declare_parameter("port", "/dev/ttyUSB0")
        self.declare_parameter("baudrate", 19200)
        self.declare_parameter("slave_id", 1)
        self.declare_parameter("poll_hz", 5.0)

        self.client = ModbusSerialClient(
            port=self.get_parameter("port").value,
            baudrate=self.get_parameter("baudrate").value,
            parity="E", stopbits=1, bytesize=8, timeout=0.3,
        )
        self.pub = self.create_publisher(Float32, "temperature_c", 10)
        self.fail_count = 0
        if not self.client.connect():
            self.get_logger().error("serial port unavailable")
        self.create_timer(1.0 / self.get_parameter("poll_hz").value, self.poll)

    def poll(self):
        rr = self.client.read_input_registers(
            address=0, count=1, slave=self.get_parameter("slave_id").value)
        if rr.isError():
            self.fail_count += 1
            if self.fail_count in (1, 10, 100):
                self.get_logger().warn(f"modbus read failed ({self.fail_count} consecutive)")
            return
        self.fail_count = 0
        msg = Float32()
        msg.data = rr.registers[0] / 10.0     # device scales value x10
        self.pub.publish(msg)


def main():
    rclpy.init()
    rclpy.spin(ModbusSensorNode())


if __name__ == "__main__":
    main()
```

The register scaling (`/ 10.0`) is device specific. Keep scaling, units, and register maps in versioned configuration. The timer period must exceed the worst-case transaction time, otherwise polls overlap or are skipped.

---

### Modbus RTU Network Design

#### Addressing and Device Configuration

- **Unique addresses** are required on every segment. A duplicate address causes two slaves to answer simultaneously, producing garbled responses and CRC failures that appear intermittent.
- **Common settings** (baud rate, parity, stop bits) must be identical on all nodes of a segment.
- Maintain an **address and register map table** (device, address, baud rate, firmware, register list, scaling, word order) as the single source of truth.

| Device | Address | Function | Register Map Reference | Format | Notes |
| --- | --- | --- | --- | --- | --- |
| Drive 1 | 1 | Motor controller | Vendor manual section | 19200 8E1 | Word order CDAB |
| Meter 1 | 2 | Power meter | Vendor manual section | 19200 8E1 | Float32 ABCD |
| Temp 1 | 3 | Temperature controller | Vendor manual section | 19200 8E1 | Value x10 |

*Illustrative documentation structure.*

#### Gateways and Mixed Networks

A **Modbus gateway** (serial-to-Ethernet bridge) lets Modbus TCP clients access RTU slaves. Key points:

- The TCP **Unit Identifier** in the MBAP header selects the serial slave address behind the gateway.
- The gateway **serializes** requests onto the single serial bus, so multiple TCP clients share one serial master's bandwidth and queueing delays appear as latency.
- Gateways translate framing and add the exception codes `0x0A` and `0x0B` for path and target failures.

```mermaid
flowchart LR
    C1[SCADA client, Modbus TCP] --> GW[Modbus TCP to RTU gateway]
    C2[Robot controller, Modbus TCP] --> GW
    GW -- RS-485 bus --> S1[Slave 1]
    GW -- RS-485 bus --> S2[Slave 2]
    GW -- RS-485 bus --> S3[Slave 3]
```

#### Segmentation and Scaling

| Strategy | Benefit |
| --- | --- |
| Multiple serial ports or gateways, each with fewer slaves | Shorter scan times, fault isolation |
| Repeaters or isolators between segments | Extends distance and node count, breaks ground loops |
| Increase baud rate within cable and noise limits | Shorter transactions |
| Use Modbus TCP or a faster fieldbus for demanding devices | Better determinism and throughput |
| Local intelligence (on-device scaling, thresholds) | Reduces polling needs |

#### Security

Modbus RTU **has no authentication, authorization, or encryption**. Any device on the wire can issue write commands, and broadcasts reach all slaves. Mitigation relies on physical security, segmentation, gateways that filter function codes and address ranges (read-only whitelists), and avoiding exposure of serial-to-Ethernet gateways to untrusted networks. Modbus/TCP Security (TLS-based) exists for the TCP variant but does not apply to bare RTU.

---

### Wiring and Installation Practice

| Practice | Rationale |
| --- | --- |
| Use **shielded twisted pair** designed for RS-485 (commonly about 120 Ω characteristic impedance) | Noise rejection and impedance matching |
| Daisy-chain topology, minimal stubs | Avoid reflections |
| 120 Ω termination only at the two physical ends | Prevents reflections without overloading the bus |
| Single bias point | Defined idle state without excessive loading |
| Shield grounded at one point (per site practice) | Avoids ground loop currents |
| Keep RS-485 cable away from motor cables, VFD outputs, and power lines, and cross them at right angles | Reduces coupling of interference |
| Use isolated transceivers where grounds differ | Protects against ground potential differences and surges |
| Add surge or TVS protection on exposed lines | Protects transceivers from transients |
| Label A/B conductors consistently and note polarity | Prevents reversed-polarity faults |
| Use ferrules and proper terminals, strain relief in moving applications | Reliability, prevents intermittent connections |
| Use flexible, drag-chain rated cable on moving robot axes | Conductor fatigue is a leading cause of intermittent faults |

**Robot-specific considerations.** Cables across moving joints and cable carriers experience repeated flexing, so intermittent errors that correlate with robot pose often point to conductor or connector fatigue. Variable frequency drives and servo amplifiers generate strong EMI, so route serial cabling in separate ducts, and use shielded cable with correct shield termination.

---

### Troubleshooting

#### Systematic Approach

1. **Verify the physical layer first**: power, polarity (A/B), termination, biasing, cable continuity.
2. **Verify the line settings**: baud rate, parity, stop bits, data bits on every node.
3. **Verify addressing**: unique slave IDs, correct address in requests.
4. **Verify the register map**: zero-based versus one-based, function code (holding versus input), word order.
5. **Observe the bus** with a protocol analyzer, a logic analyzer, an oscilloscope, or a second serial adapter in listen-only mode.

#### Symptom Table

| Symptom | Likely Causes | Checks |
| --- | --- | --- |
| No response at all | Wrong port, baud, parity, address, swapped A/B, DE not asserted, device unpowered | Loopback test, swap A/B, confirm settings, check TX LED or scope |
| Intermittent timeouts | Missing or doubled termination, no bias, marginal cabling, EMI, too-short timeout | Check termination, bias, shielding, raise timeout, check for flexing cable |
| CRC errors | Noise, baud mismatch, frame timing violated, reflected signals, duplicate addresses | Scope the signal, verify baud tolerance, check for two responders |
| Garbled responses | Two slaves with the same address, collisions, direction-control glitches | Disconnect devices one at a time |
| Exception 0x02 | Wrong register address or off-by-one | Try address ±1, check the manual's addressing convention |
| Exception 0x01 | Function not supported | Use a supported function code |
| Plausible but wrong values | Word order, scaling, signed vs unsigned, wrong register | Read a known value, test other word orders |
| Works at low baud, fails at high baud | Cable length, termination, stubs, timing of direction control | Reduce baud rate, fix topology |
| Works with one slave, fails with many | Loading, no bias, termination problem, duplicate addresses | Check unit loads, bias, and address plan |
| Last byte or CRC truncated | Driver disabled too early | Wait for transmit-complete before releasing DE |
| Master misses the start of the reply | Driver released too late (turnaround collision) | Reduce post-transmit delay, use hardware direction control |
| Errors correlate with robot motion or drive activity | EMI or flexing cable | Reroute cables, improve shielding, replace cable |
| Frames merge or split at high speed | Inter-frame delay and OS scheduling | Use fixed 1.75 ms above 19200 baud and an adapter with a low latency setting |

#### Useful Tools

- **Serial loopback**: short TX to RX on RS-232 to verify the port and driver.
- **Passive RS-485 sniffer**: a second adapter in receive-only mode, with software such as a serial monitor, `socat`, or Wireshark with a hardware capture adapter.
- **Oscilloscope**: examine differential signals, idle level, reflections, and bit-timing distortion.
- **Modbus utilities**: `mbpoll`, `modpoll`, QModMaster, and similar tools allow quick test reads and writes.

```bash
# Read 2 holding registers from slave 1 (mbpoll, RTU, 19200 8E1)
mbpoll -m rtu -a 1 -b 19200 -P even -t 4 -r 1 -c 2 /dev/ttyUSB0

# Linux serial port inspection and configuration
stty -F /dev/ttyUSB0 -a
setserial -g /dev/ttyUSB0
# Reduce USB-serial latency (FTDI adapters)
echo 1 | sudo tee /sys/bus/usb-serial/devices/ttyUSB0/latency_timer
```

`mbpoll` option letters and register numbering (`-r 1` is the first register in its one-based convention) differ between tools and versions, so consult `--help`.

---

### Comparison with Other Industrial Options

| Feature | Modbus RTU (RS-485) | Modbus TCP | CANopen | PROFIBUS DP | EtherCAT |
| --- | --- | --- | --- | --- | --- |
| Physical layer | RS-485 / RS-232 | Ethernet | CAN | RS-485 | Ethernet |
| Topology | Linear multi-drop | Star/switched | Linear bus | Linear bus | Line, ring, tree |
| Access method | Master polls slaves | Client/server over TCP | Multi-master, CSMA with arbitration | Token passing plus master/slave | Master with processing on the fly |
| Typical speed | 9.6 to 115.2 kbit/s (up to Mbit/s) | 10/100/1000 Mbit/s | 10 kbit/s to 1 Mbit/s | 9.6 kbit/s to 12 Mbit/s | 100 Mbit/s |
| Determinism | Low (polled) | Low to medium | Medium to high | High | Very high |
| Complexity and cost | Very low | Low | Medium | Medium | Medium to high |
| Typical robotics use | Sensors, drives (config/monitor), meters, grippers, legacy devices | Gateways, PLC integration, SCADA | Joint drives, embedded motion | Legacy factory automation | Real-time servo control |

Modbus RTU is well suited for **monitoring, configuration, and slow control** of peripheral devices. For tight servo loops or synchronized multi-axis motion, use a deterministic fieldbus or industrial Ethernet.

---

### Design Guidelines and Anti-Patterns

**Guidelines**

1. **Treat physical layer and protocol layer separately** when designing and debugging: wiring, termination, biasing, then framing and timing.
2. **Document everything**: addresses, serial parameters, register maps, scaling, endianness, firmware versions.
3. **Choose conservative serial settings** (for example, 19200 8E1) first, increasing baud rate only after the link is stable and margins are verified.
4. **Poll deliberately**: batch reads, prioritize, bound retries, and mark unresponsive devices offline to protect scan time.
5. **Make slaves safe on communication loss**: configure device watchdog or fail-safe outputs so the last command is not held indefinitely when the master stops polling.
6. **Isolate and protect** transceivers in harsh or multi-ground environments.
7. **Limit write access** with gateways that filter function codes, and keep serial networks physically and logically contained.
8. **Use quality components**: transceivers and adapters with proper RS-485 direction control, and cable rated for flexing where required.
9. **Validate with fault injection**: unplug a slave, short the bus idle, introduce noise, and confirm the master recovers cleanly.
10. **Log communication statistics** (timeouts, CRC errors, exceptions, per-device latency) to detect degradation before failure.

**Anti-Patterns**

- Star or tree wiring with long stubs on an RS-485 bus.
- Termination resistors at every node, or none at all.
- Biasing resistors at every node (excessive bus loading).
- Mixed serial formats or duplicate addresses on one segment.
- Treating the 1-based documentation address as the protocol address (or the reverse) without checking.
- Polling every device at the maximum rate regardless of need, or waiting for a long timeout on a dead device in every cycle.
- Using Modbus RTU for hard real-time closed-loop control.
- Releasing the RS-485 driver before the final bit has left the UART.
- Exposing serial-to-Ethernet gateways with write access on untrusted networks.
- Assuming "RS-485" implies a particular protocol, baud rate, or connector.
- Ignoring grounding and common-mode limits across distributed equipment.

---

**Conclusion**

RS-232, RS-485, and Modbus RTU form a layered, long-lived foundation of industrial serial communication. RS-232 delivers simple point-to-point links with single-ended signaling, RS-485 provides robust differential multi-drop transport over long cable runs, and Modbus RTU defines a compact master/slave protocol with addressing, function codes, CRC protection, and timing-based framing. Reliable systems result from disciplined physical installation (daisy-chain topology, correct termination, a single bias point, shielding and isolation), precise matching of serial parameters and register maps, and a master that schedules polls, handles timeouts, and degrades safely. Although newer deterministic fieldbuses and industrial Ethernet handle high-speed motion control, Modbus RTU over RS-485 remains an inexpensive, widely supported choice for sensors, meters, drives, and legacy equipment around robotic cells.

**Related Topics**

- Modbus TCP, MBAP framing, and Modbus/TCP Security
- Modbus ASCII and vendor-specific serial protocols
- PROFIBUS DP and PROFIBUS PA
- BACnet MS/TP and other RS-485-based protocols (DMX512, DALI comparison)
- CAN and CANopen fundamentals
- Serial-to-Ethernet gateways and protocol converters
- EMC design, grounding, and surge protection for industrial cabling
- Linux serial port tuning, real-time latency, and USB-serial adapter behavior
- IO-Link and device-level communication
- Industrial protocol testing and passive monitoring tools