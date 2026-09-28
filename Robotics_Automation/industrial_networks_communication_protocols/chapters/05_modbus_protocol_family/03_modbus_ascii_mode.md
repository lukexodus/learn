## Modbus ASCII Mode

### Overview

Modbus ASCII is the second of the two classic serial transport variants of the Modbus protocol, alongside Modbus RTU (covered separately). Where RTU encodes each byte as raw binary for compactness, Modbus ASCII encodes every byte of the message as **two printable ASCII hexadecimal characters**, wrapped in explicit start and end delimiter characters. This tradeoff — roughly doubling the on-wire size of every message — was a deliberate design choice favoring human readability and simpler timing tolerance over RTU's bandwidth efficiency, reflecting priorities relevant to the era and constrained hardware in which the Modbus protocol family originated.

### Frame Structure

**Key Points**

A complete Modbus ASCII frame consists of the following fields, each byte of the "real" Modbus payload expanded into two ASCII hex characters:

| Field | Encoding | Description |
| --- | --- | --- |
| Start delimiter | 1 character | Always the colon character ':' (ASCII 0x3A) |
| Slave Address | 2 ASCII hex chars | Represents 1 byte (e.g., address 5 = "05") |
| Function Code | 2 ASCII hex chars | Represents 1 byte (part of the PDU) |
| Data | 2 × N ASCII hex chars | Represents N bytes (part of the PDU) |
| LRC | 2 ASCII hex chars | Longitudinal Redundancy Check, represents 1 byte |
| End delimiters | 2 characters | Carriage Return + Line Feed (CR LF, 0x0D 0x0A) |

Each pair of ASCII hex characters represents the nibbles of one underlying byte — for example, a Slave Address byte value of 0x05 is transmitted as the two ASCII characters '0' (0x30) and '5' (0x35), rather than the single raw byte 0x05 that RTU would transmit for the same field.

### Illustration: Modbus ASCII Frame vs. RTU Frame Encoding (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 240">
\<style\>
.rtubox { fill: #eef2f7; stroke: #333; stroke-width: 1.5; }
.asciibox { fill: #fdf3d0; stroke: #a87b00; stroke-width: 1.5; }
.delim { fill: #fbe3e3; stroke: #c01c28; stroke-width: 1.5; }
.lbl { font-family: monospace; font-size: 11px; fill: #222; }
.title { font-family: monospace; font-size: 15px; fill: #111; font-weight: bold; }
\</style\>
<text x="20" y="25" class="title">RTU (binary) vs ASCII (hex-encoded) Framing (svg_diagram)</text>

<text x="20" y="55" class="lbl" font-weight="bold">RTU: raw bytes, no delimiters</text>

<rect x="20" y="65" width="40" height="35" class="rtubox" /><text x="25" y="87" class="lbl">05</text>

<rect x="60" y="65" width="40" height="35" class="rtubox" /><text x="65" y="87" class="lbl">03</text>

<rect x="100" y="65" width="40" height="35" class="rtubox" /><text x="105" y="87" class="lbl">CRC-L</text>

<rect x="140" y="65" width="40" height="35" class="rtubox" /><text x="145" y="87" class="lbl">CRC-H</text>

<text x="200" y="87" class="lbl">= 4 raw bytes total</text>

<text x="20" y="145" class="lbl" font-weight="bold">ASCII: each byte -&gt; 2 hex chars, plus delimiters</text>

<rect x="20" y="155" width="25" height="35" class="delim" /><text x="24" y="177" class="lbl">:</text>

<rect x="45" y="155" width="30" height="35" class="asciibox" /><text x="48" y="177" class="lbl">0</text>

<rect x="75" y="155" width="30" height="35" class="asciibox" /><text x="78" y="177" class="lbl">5</text>

<rect x="105" y="155" width="30" height="35" class="asciibox" /><text x="108" y="177" class="lbl">0</text>

<rect x="135" y="155" width="30" height="35" class="asciibox" /><text x="138" y="177" class="lbl">3</text>

<rect x="165" y="155" width="30" height="35" class="asciibox" /><text x="168" y="177" class="lbl">L</text>

<rect x="195" y="155" width="30" height="35" class="asciibox" /><text x="198" y="177" class="lbl">R</text>

<rect x="225" y="155" width="30" height="35" class="asciibox" /><text x="228" y="177" class="lbl">C</text>

<rect x="255" y="155" width="30" height="35" class="asciibox" /><text x="258" y="177" class="lbl">.</text>

<rect x="285" y="155" width="25" height="35" class="delim" /><text x="288" y="177" class="lbl">CR</text>

<rect x="310" y="155" width="25" height="35" class="delim" /><text x="313" y="177" class="lbl">LF</text>

<text x="350" y="177" class="lbl">= 11 characters for same content</text>

</svg>

### Start and End Delimiters as Explicit Frame Boundaries

**Key Points**

Modbus ASCII's most significant structural difference from RTU is that frame boundaries are marked by **explicit delimiter characters** rather than by timing gaps alone:

- **Start delimiter**: The colon character ':' unambiguously signals the beginning of a new frame. Any data received before a colon is recognized can be discarded as noise or an incomplete prior transmission, since a properly formed frame is guaranteed to begin with this character.
- **End delimiters**: The CR LF sequence unambiguously signals frame completion, allowing the receiver to definitively conclude the message the moment this two-character sequence is recognized.

This explicit delimiting is the direct reason Modbus ASCII does not require the strict 1.5-character/3.5-character inter-character and inter-frame timing discipline that Modbus RTU depends on (as covered under RTU frame structure and timing) — because frame boundaries are unambiguous from the delimiter characters themselves, larger and more variable gaps between characters can be tolerated without risking misinterpretation of where one frame ends and the next begins.

### Longitudinal Redundancy Check (LRC)

**Key Points**

Modbus ASCII uses LRC rather than RTU's CRC-16 for error checking. LRC is computed as the two's complement of the modulo-256 sum of all message bytes (Address, Function Code, and Data — excluding the LRC field itself and the delimiters):

$$LRC = -\left(\sum_{i} byte_i\right) \bmod 256$$

The receiver performs the same summation over the received bytes, adds the received LRC value, and confirms the modulo-256 result equals zero, confirming an internally consistent frame.

**Example**

For a simple message with Slave Address 0x05 and Function Code 0x03 (only 2 bytes, for illustration):

$$Sum = 0x05 + 0x03 = 0x08$$



$$LRC = (-0x08) \bmod 256 = 0xF8$$

The LRC byte 0xF8 is then encoded as the two ASCII hex characters 'F' and '8' before transmission, consistent with every other field in an ASCII-mode frame.

LRC provides meaningfully weaker error-detection coverage than RTU's CRC-16 — it can fail to detect certain multi-bit error patterns and byte-reordering errors that a polynomial-based CRC would catch (as covered under serial protocol error checking's comparison of checksum-class methods versus CRC-class methods) — a tradeoff generally considered acceptable given ASCII mode's already-reduced use in modern deployments favoring RTU or TCP.

### Timing Characteristics

**Key Points**

Because frame boundaries in ASCII mode are delimiter-defined rather than silence-defined, the protocol specification permits a substantially more relaxed inter-character timeout — commonly cited as up to 1 second between characters within a frame (compared to RTU's sub-2-millisecond 1.5-character rule at typical baud rates) — since a delayed byte does not risk being misinterpreted as the start of a new frame the way it would under RTU's timing-only frame delimiting. [Inference: the specific 1-second figure is a commonly cited convention rather than a universally fixed numeric requirement across every implementation; consult the specific device or master implementation's documentation for its configured timeout value.]

This relaxed timing tolerance was historically valuable when running Modbus ASCII over slower or less deterministic communication links (e.g., modems, or hardware with less precise UART timing), where RTU's strict timing discipline would have been difficult to satisfy reliably.

### Practical Tradeoffs: ASCII vs. RTU

**Key Points**

| Characteristic | Modbus RTU | Modbus ASCII |
| --- | --- | --- |
| Encoding | Raw binary | ASCII hex characters |
| Bytes on wire per payload byte | 1 | 2 |
| Frame delimiting | Timing gaps (1.5/3.5 char) | Explicit start/end characters |
| Error checking | CRC-16 (strong) | LRC (weaker) |
| Timing tolerance | Strict | Relaxed |
| Human readability on raw capture | Low (binary) | High (printable hex) |
| Modern prevalence | Dominant serial variant | Comparatively rare, legacy use |

Because RTU offers roughly double the effective throughput at a given baud rate along with substantially stronger error detection, RTU has become the dominant serial Modbus variant in current industrial deployments, with ASCII mode primarily encountered in legacy installations or in specific environments where a technician benefits from directly reading raw serial traffic without a protocol decoder tool.

### Interoperability Constraint

**Key Points**

A Modbus master and slave must both be explicitly configured to the same serial mode (RTU or ASCII) — the two framing schemes are not automatically distinguishable from each other on the wire without prior configuration, since ASCII mode's leading colon character could, in principle, coincide with a valid byte value in an RTU-mode transmission. Mixing configuration between a master expecting one mode and a slave configured for the other results in complete communication failure rather than partial or degraded operation, since neither device's frame-parsing logic would recognize the other's byte stream as a valid frame at all.

### Mermaid Diagram: Modbus ASCII Frame Reception Logic

```mermaid
flowchart TD
    A[Bus Idle] --> B{Colon ':' Received?}
    B -->|No| A
    B -->|Yes| C[Frame Start Recognized]
    C --> D[Receive ASCII Hex Character Pairs]
    D --> E{CR LF Sequence Detected?}
    E -->|No| F{Inter-character Timeout Exceeded?}
    F -->|Yes| G[Discard Frame as Invalid]
    F -->|No| D
    E -->|Yes| H[Frame Complete - Convert Hex Pairs to Bytes]
    H --> I[Compute LRC over Address+Function+Data]
    I --> J{LRC Matches Received Value?}
    J -->|No| K[Discard Frame Silently]
    J -->|Yes| L[Process Frame - Check Address Match]
    G --> A
    K --> A
```

**Related Topics**

- Modbus RTU Frame Structure and Timing
- Modbus Protocol History and Architecture
- Modbus Data Model: Coils, Discrete Inputs, and Registers
- Serial Protocol Error Checking and Flow Control
- Modbus Function Code Reference and Exception Handling
- UART Fundamentals and Frame Structure