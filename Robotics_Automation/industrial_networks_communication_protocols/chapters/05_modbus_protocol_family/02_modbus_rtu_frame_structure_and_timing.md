## Modbus RTU Frame Structure and Timing

### Overview

Modbus RTU (Remote Terminal Unit) is the binary serial transport variant of the Modbus protocol, encoding each message as a compact byte stream carried over RS-232 or RS-485 physical layers. As introduced under Modbus's protocol architecture, RTU wraps the transport-independent Protocol Data Unit (PDU) with a slave address byte and a CRC-16 error-check trailer to form the complete Application Data Unit (ADU). RTU's defining characteristic — and its central engineering challenge — is that it uses **timing gaps alone**, rather than explicit start/end delimiter bytes, to mark frame boundaries, making precise inter-character and inter-frame timing a functional requirement of the protocol rather than a mere performance optimization.

### RTU Frame Layout

**Key Points**

A complete Modbus RTU frame (ADU) consists of the following fields, transmitted as raw binary bytes with no escaping or delimiter characters:

| Field | Size | Description |
| --- | --- | --- |
| Slave Address | 1 byte | Target device address (1-247), or 0 for broadcast |
| Function Code | 1 byte | Operation being requested (part of the PDU) |
| Data | 0-252 bytes | Function-code-specific parameters (part of the PDU) |
| CRC-16 | 2 bytes | Error-check value, transmitted low-byte first |

The maximum total ADU size is 256 bytes, a figure that traces back to Modbus's original serial implementation constraints and remains a defining size limit even as the protocol extended onto Ethernet-based Modbus TCP.

### Illustration: Modbus RTU Frame Layout (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 200">
\<style\>
.box { fill: #eef2f7; stroke: #333; stroke-width: 1.5; }
.addr { fill: #e3edfb; stroke: #1a5fb4; }
.fc { fill: #fdf3d0; stroke: #a87b00; }
.data { fill: #eef2f7; stroke: #333; }
.crc { fill: #fbe3e3; stroke: #c01c28; }
.lbl { font-family: monospace; font-size: 12px; fill: #222; }
.title { font-family: monospace; font-size: 15px; fill: #111; font-weight: bold; }
\</style\>
<text x="20" y="25" class="title">Modbus RTU ADU Frame Layout (svg_diagram)</text>
<rect x="30" y="70" width="80" height="60" class="addr" />
<text x="35" y="100" class="lbl">Address</text>
<text x="45" y="115" class="lbl">1 byte</text>
<rect x="110" y="70" width="90" height="60" class="fc" />
<text x="120" y="100" class="lbl">Function</text>
<text x="135" y="115" class="lbl">1 byte</text>
<rect x="200" y="70" width="260" height="60" class="data" />
<text x="270" y="100" class="lbl">Data</text>
<text x="240" y="115" class="lbl">0-252 bytes</text>
<rect x="460" y="70" width="120" height="60" class="crc" />
<text x="475" y="100" class="lbl">CRC-16</text>
<text x="480" y="115" class="lbl">2 bytes</text>

<text x="35" y="160" class="lbl">Slave addr + Function Code + Data = PDU</text>

<text x="200" y="180" class="lbl">Entire block = ADU (max 256 bytes total)</text>

</svg>

### CRC-16 Error Checking

**Key Points**

Modbus RTU uses the CRC-16/MODBUS variant (generator polynomial $x^{16} + x^{15} + x^{2} + 1$, applied via the bit-reversed 0xA001 constant in the common implementation algorithm), computed across the Slave Address, Function Code, and Data fields only — the CRC field itself is not included in its own calculation. The receiving device performs the identical calculation over the received bytes and compares the result against the received CRC field; any mismatch causes the entire frame to be silently discarded, with recovery left to the master's application-layer timeout and retry logic rather than any in-band negative acknowledgment (as covered under serial protocol error checking, Modbus RTU relies on the "discard and ignore" recovery strategy).

**Example**

The CRC-16 byte order is a frequent source of interoperability bugs: the calculated 16-bit CRC value is transmitted **low-byte first, then high-byte**, the reverse of the big-endian byte order Modbus uses for its 16-bit register data values elsewhere in the protocol. A CRC implementation that assumes register-field byte ordering (high byte first) for the CRC trailer will compute a technically correct CRC value but transmit its two bytes in the wrong order, causing every receiving device to reject the frame as corrupted despite the underlying data being intact.

### Timing-Based Frame Delimiting

**Key Points**

Because Modbus RTU has no explicit start-of-frame or end-of-frame delimiter byte, frame boundaries are established entirely through silence on the bus:

- **Inter-character timeout**: The maximum permitted gap between consecutive bytes *within* a single frame is 1.5 character-transmission-times. If this gap is exceeded mid-frame, the receiving device must discard the partial frame as invalid, since a legitimate transmission is not expected to pause this long between bytes.
- **Inter-frame delay**: A minimum silent period of 3.5 character-transmission-times must elapse on the bus *between* the end of one frame and the start of the next, giving every listening device a reliable window in which to recognize "the previous frame has ended, and the next byte received begins a new frame."

A character-transmission-time (often denoted $T_{char}$) is the time to transmit one complete UART character frame (start bit + data bits + parity if used + stop bit(s)) at the configured baud rate, as covered under UART fundamentals.

**Example**

At 9600 baud with an 8N1 character format (10 bit-times per character):

$$T_{char} = \frac{10\ \text{bits}}{9600\ \text{baud}} \approx 1.042\ ms$$



$$T_{1.5char} \approx 1.5 \times 1.042\ ms \approx 1.563\ ms \quad \text{(max inter-character gap)}$$



$$T_{3.5char} \approx 3.5 \times 1.042\ ms \approx 3.646\ ms \quad \text{(min inter-frame silence)}$$

### High-Baud-Rate Timing Correction

**Key Points**

The original Modbus RTU specification's 1.5/3.5-character timing rule becomes impractically short at very high baud rates (above 19200 baud), since $T_{char}$ itself shrinks proportionally and many UART/driver-enable hardware implementations cannot reliably achieve such short, precise gaps. To address this, the Modbus specification defines a **fixed minimum timing floor** for baud rates above 19200: regardless of the calculated $T_{1.5char}$ and $T_{3.5char}$ values, implementations must use a fixed 750 microsecond inter-character timeout and a fixed 1750 microsecond inter-frame delay at higher baud rates, rather than continuing to scale these gaps down proportionally with increasing baud rate. [Inference: this fixed-timing-floor rule is documented in the Modbus Organization's official RTU specification; specific implementations should be verified against the current published specification for exact threshold values.]

### RS-485 Driver Enable Timing Interaction

**Key Points**

On RS-485 physical layers (as covered under RS-485 multidrop network design), each transmitting device must enable its driver before the first bit of its frame and disable it (returning to high-impedance) promptly after the last bit of the frame — including after the CRC trailer. A device that disables its driver too early can truncate its own final bits; one that disables it too late can encroach on the mandatory inter-frame silence period, potentially causing the next device's frame-start detection to misfire. This driver-enable/disable timing precision becomes a more demanding constraint at the high-baud-rate fixed-timing floor described above, since the available margin for driver turnaround shrinks accordingly.

### Broadcast Frames and Address 0

**Key Points**

A request sent to slave address 0 is treated as a **broadcast**: all slaves on the segment process the request (typically limited to write-type function codes, since a broadcast read would produce conflicting simultaneous responses from multiple devices), but no slave transmits a response. Because there is no response to await, the master must rely on a fixed delay (rather than a response timeout) before considering a broadcast request complete and proceeding to its next transaction.

### Common Timing-Related Field Issues

**Example**

- **USB-to-serial adapter buffering**: Many low-cost USB-to-RS485 adapters buffer bytes internally before passing them to the host, and separately buffer bytes for transmission, both of which can introduce timing jitter that violates the strict 1.5/3.5-character timing rule — a frequent cause of intermittent Modbus RTU communication failures that do not occur with a native hardware UART.
- **Software-based (non-hardware-timed) driver-enable control**: A microcontroller toggling RS-485 driver enable via software/interrupt latency rather than dedicated UART-integrated hardware timing can introduce enough jitter to violate the inter-frame silence window, particularly at higher baud rates using the fixed 750/1750 microsecond floor.
- **Mixed baud rates on the same physical bus**: Since $T_{char}$ (and therefore the timing thresholds derived from it) is baud-rate dependent, all devices sharing a physical RS-485 segment must be configured to the identical baud rate; a mismatched device does not merely fail to communicate but can also disrupt other devices' frame timing if it transmits at all.
- **Virtualized/networked serial (serial-over-IP) gateways**: Introduce variable network latency into what the timing rule assumes is a deterministic, low-latency physical bus, frequently requiring the gateway to buffer and reconstruct entire frames locally (deviating from strict pass-through byte relay) to avoid violating the 1.5/3.5-character rule across the network hop.

### Mermaid Diagram: Modbus RTU Frame Reception State Machine

```mermaid
flowchart TD
    A[Bus Idle - Silence Detected] --> B{Silence >= 3.5 chars?}
    B -->|No| A
    B -->|Yes| C[Ready to Recognize New Frame]
    C --> D[First Byte Received - Frame Start]
    D --> E[Receive Subsequent Bytes]
    E --> F{Gap Since Last Byte > 1.5 chars?}
    F -->|Yes| G[Discard Partial Frame as Invalid]
    F -->|No| H{More Bytes Pending?}
    H -->|Yes| E
    H -->|No, Silence Resumes| I[Frame Complete - Verify CRC-16]
    I --> J{CRC Valid?}
    J -->|No| K[Discard Frame Silently]
    J -->|Yes| L[Process Frame - Check Address Match]
    G --> A
    K --> A
```

**Related Topics**

- Modbus Protocol History and Architecture
- Modbus Data Model: Coils, Discrete Inputs, and Registers
- Modbus Function Code Reference and Exception Handling
- UART Fundamentals and Frame Structure
- RS-485 Multidrop Network Design
- Serial Protocol Error Checking and Flow Control