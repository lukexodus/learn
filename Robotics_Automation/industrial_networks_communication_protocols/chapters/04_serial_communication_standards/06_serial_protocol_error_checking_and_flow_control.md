## Serial Protocol Error Checking and Flow Control


### Overview

Serial communication over asynchronous physical layers (RS-232, RS-422, RS-485, and the UART framing beneath them, all covered as distinct topics in this chapter) requires two categories of higher-layer discipline to operate reliably: **error checking**, which detects (and sometimes corrects) data corrupted by noise, timing faults, or bus contention; and **flow control**, which prevents a faster transmitter from overwhelming a slower receiver's buffer capacity. While UART framing provides only rudimentary per-character parity checking, robust industrial serial protocols layer additional error-detection schemes and explicit flow-control mechanisms atop the raw bit stream to achieve dependable communication over noisy field wiring.

### Error Detection Techniques

**Key Points**

**Parity Bit**

As covered under UART framing, parity provides single-bit error detection per character but cannot detect an even number of simultaneous bit errors and offers no error *correction* capability — only detection, requiring retransmission via a higher-layer mechanism.

**Checksum**

A simple checksum sums (or XORs) all data bytes in a message, appending the result as a trailer. Common in legacy and lightweight protocols due to minimal computational overhead, but checksums fail to detect certain error patterns, notably byte reordering (since addition is order-independent) and certain multi-bit error combinations that happen to sum to the same total.

**Cyclic Redundancy Check (CRC)**

CRC treats the message as a binary polynomial and computes a remainder after division by a fixed generator polynomial, providing substantially stronger error-detection coverage than a simple checksum — reliably detecting all single-bit errors, all double-bit errors, any odd number of errors, and burst errors up to the length of the CRC itself. Modbus RTU's use of a 16-bit CRC (CRC-16/MODBUS, generator polynomial $x^{16} + x^{15} + x^2 + 1$) is a widely deployed industrial example.

**Example**

For a 3-byte Modbus RTU message payload, the CRC-16 calculation proceeds by initializing a 16-bit register to 0xFFFF, then processing each byte through 8 iterations of XOR and right-shift against the polynomial 0xA001 (the bit-reversed representation of the standard CRC-16/MODBUS polynomial), producing a final 16-bit value appended to the message low-byte-first. Because this bit-level calculation is deterministic and well-documented, verifying a message's CRC is as simple as the receiver recomputing the same calculation over the received bytes and comparing against the received CRC field — any mismatch indicates the message was corrupted in transit and should be discarded rather than acted upon.

### Illustration: Error-Detection Coverage Comparison (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 240">
\<style\>
.bar { fill: #1a5fb4; }
.lbl { font-family: monospace; font-size: 12px; fill: #222; }
.title { font-family: monospace; font-size: 15px; fill: #111; font-weight: bold; }
\</style\>
<text x="20" y="25" class="title">Error Detection Coverage by Method (svg_diagram)</text>

<text x="20" y="60" class="lbl">Parity Bit</text>

<rect x="140" y="45" width="60" height="20" class="bar" />

<text x="210" y="60" class="lbl">Single-bit errors only</text>

<text x="20" y="105" class="lbl">Simple Checksum</text>

<rect x="140" y="90" width="150" height="20" class="bar" />

<text x="300" y="105" class="lbl">Most single/double errors, misses reordering</text>

<text x="20" y="150" class="lbl">CRC-16</text>

<rect x="140" y="135" width="380" height="20" class="bar" />

<text x="530" y="150" class="lbl">Single, double, odd-count, burst errors</text>

<text x="20" y="195" class="lbl">CRC-32</text>

<rect x="140" y="180" width="480" height="20" class="bar" />

<text x="630" y="195" class="lbl">Strongest</text>

</svg>

### Error Recovery Strategies

**Key Points**

- **Discard and ignore (fire-and-forget)**: The receiver silently drops a message that fails CRC/checksum verification, relying on the application layer's polling cycle to eventually resend the request. Common in Modbus RTU's master/slave polling model, where the master simply retries after a timeout if no valid response arrives.
- **Automatic Repeat Request (ARQ)**: The receiver explicitly signals a negative acknowledgment (NAK) upon detecting a corrupted frame, prompting the transmitter to resend immediately rather than waiting for an application-level timeout — used in protocols with explicit ACK/NAK framing (e.g., certain proprietary industrial protocols and some implementations of the DNP3 data link layer).
- **Forward Error Correction (FEC)**: Adds sufficient redundant coding (beyond simple detection) to allow the receiver to reconstruct the original data without retransmission, at the cost of additional overhead per message; less common in traditional serial fieldbus protocols due to the added complexity, but increasingly relevant in wireless industrial links operating in noisier RF environments. [Inference: FEC adoption in wired serial industrial protocols remains comparatively rare; wireless variants are more likely candidates given their inherently higher and more variable error rates.]

### Hardware Flow Control

**Key Points**

**RTS/CTS (Request to Send / Clear to Send)**

As introduced under RS-232 handshaking, the transmitting device asserts RTS to signal a desire to send; the receiving device asserts CTS only when its receive buffer has sufficient free space to accept incoming data. This dedicated-wire approach imposes no overhead on the data stream itself but requires additional physical conductors beyond the basic transmit/receive pair.

**DTR/DSR**

Used more commonly for device-presence and link-establishment signaling than per-byte flow control in most modern implementations, though some legacy systems use DTR toggling as a coarse flow-control mechanism.

### Software Flow Control

**Key Points**

**XON/XOFF**

In-band control characters (conventionally XOFF = ASCII 0x13 / DC3, XON = ASCII 0x11 / DC1) are inserted directly into the data stream by the receiver to request the transmitter pause (XOFF) or resume (XON) sending. This requires no additional wiring, making it attractive for simple point-to-point links, but introduces two significant constraints:

- **Binary data conflicts**: If the data payload itself is not restricted to printable text, the transmitted bytes may coincidentally match the XON/XOFF control codes, causing the receiver to misinterpret payload data as a flow-control command (or vice versa) unless the protocol implements byte-stuffing/escaping to protect against this ambiguity.
- **Latency**: Because the XOFF signal must physically propagate through the existing data stream to reach the transmitter, and the transmitter may have already queued additional bytes for transmission before receiving it, some buffer headroom beyond the immediate pause point is still required at the receiver, similar in principle to (though generally smaller in magnitude than) the buffering headroom needed with hardware flow control's inherent propagation delay.

### Application-Layer Flow Control in Polled Industrial Protocols

**Key Points**

Many industrial serial protocols avoid the complexity of general-purpose flow control entirely by using a strict **request/response polling model**: the master transmits a complete, bounded-length request and then waits for a complete response (or a timeout) before issuing the next request. Because message sizes and processing times are bounded and predictable by protocol design (e.g., Modbus RTU's maximum 256-byte frame size), buffer overrun is inherently avoided by the polling discipline itself rather than by an explicit flow-control handshake — a key reason why many fieldbus protocols dispense with RTS/CTS or XON/XOFF entirely at the application level, even while the underlying UART/RS-485 hardware may still support them.

### Timing Considerations: Inter-Character and Inter-Frame Gaps

**Key Points**

Beyond error checking and flow control, correctly delimiting where one message ends and the next begins requires defined timing gaps:

- **Inter-character timeout**: The maximum permitted gap between consecutive bytes within a single message; exceeding this gap causes the receiver to conclude the message is complete (or corrupted) rather than still in progress.
- **Inter-frame delay**: A required minimum silent period on the bus between the end of one message and the start of the next, allowing all devices to reliably distinguish frame boundaries. Modbus RTU, for example, specifies a minimum inter-frame silence of 3.5 character-transmission-times, using this silence itself (rather than an explicit start/end delimiter byte) as the mechanism for frame synchronization. [Inference: exact timing thresholds are protocol-specific; the 3.5-character figure applies to Modbus RTU specifically and does not generalize to all serial protocols.]

### Common Design Failures

**Example**

- **CRC verified but message still acted upon incorrectly due to stale buffer data**: A receiver that fails to fully clear its buffer between messages can compute a CRC match against a hybrid of old and new bytes if timing/framing logic is flawed — underscoring that CRC checking is only as reliable as the framing logic delimiting the message boundaries feeding into it.
- **Flow control configured on one end only**: A common misconfiguration where one device expects hardware flow control (RTS/CTS wired and enabled) while the other is configured with flow control disabled, causing the buffer-protection mechanism to silently do nothing rather than fail loudly.
- **XON/XOFF used with binary protocol payloads**: Leads to intermittent, hard-to-diagnose data corruption whenever the payload data coincidentally contains the reserved control-character byte values.
- **Insufficient inter-frame gap enforcement on a busy multidrop bus**: On an RS-485 bus with many devices, inconsistent driver-enable/disable timing among devices can erode the required inter-frame silence period, causing frame misalignment under high bus utilization.

### Mermaid Diagram: Error Checking and Flow Control Decision Path

```mermaid
flowchart TD
    A[Design Serial Communication Link] --> B{Noisy Environment or Long Cable Run?}
    B -->|Yes| C[Use CRC-16 or Stronger Error Detection]
    B -->|No| D[Simple Checksum or Parity May Suffice]
    C --> E{Fixed Request/Response Polling Model?}
    D --> E
    E -->|Yes| F[Application-Layer Polling Provides Implicit Flow Control]
    E -->|No, Continuous/Streaming Data| G{Extra Wiring Available?}
    G -->|Yes| H[Hardware Flow Control - RTS/CTS]
    G -->|No| I{Binary Payload Data?}
    I -->|Yes| J[Avoid XON/XOFF - Use Buffering or Protocol Redesign]
    I -->|No, Text-Based| K[XON/XOFF Software Flow Control Acceptable]
```

**Next Steps**

- Modbus RTU Frame Structure and CRC Error Checking
- UART Fundamentals and Frame Structure
- DNP3 Data Link Layer Framing and Acknowledgment
- Wireless Industrial Link Error Correction Techniques
- Buffer Management and Interrupt-Driven Serial Reception
- RS-485 Multidrop Network Design