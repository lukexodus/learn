## CAN Frame Formats and Bitwise Arbitration

### Overview

The Controller Area Network (CAN) protocol defines a message-based communication scheme in which data is broadcast in structured frames across a shared, multi-master bus. Two structural properties define CAN's link layer: the fixed frame formats that encapsulate data and control information, and the bitwise, non-destructive arbitration mechanism that resolves simultaneous bus access without collisions or retransmission delay. Together these mechanisms give CAN its deterministic real-time behavior, which is why it remains the dominant fieldbus in automotive, industrial automation, and embedded control systems.

### CAN Frame Types

CAN defines four frame types, distinguished by their function on the bus:

- **Data Frame** — carries application data from a transmitter to one or more receivers; the primary frame type used for normal communication.
- **Remote Frame** — requests transmission of a Data Frame with a matching identifier from another node; largely deprecated in modern designs in favor of application-layer polling.
- **Error Frame** — transmitted by any node that detects a bus error, forcing all nodes to discard the current message.
- **Overload Frame** — inserted between Data or Remote frames to request additional delay before the next frame, used when a receiver needs more processing time.

### Standard (CAN 2.0A) Frame Format

The Standard frame uses an 11-bit identifier. Its structure, in bit order, is:

| Field | Size (bits) | Purpose |
| --- | --- | --- |
| Start of Frame (SOF) | 1 | Dominant bit marking frame start; synchronizes nodes |
| Identifier (ID) | 11 | Message identifier; determines priority |
| Remote Transmission Request (RTR) | 1 | Dominant (0) for Data Frame, recessive (1) for Remote Frame |
| Control Field (IDE, r0, DLC) | 6 | IDE=0 signals Standard frame; DLC encodes payload length (0–8 bytes) |
| Data Field | 0–64 | Payload, 0 to 8 bytes |
| CRC Field | 16 | 15-bit CRC + CRC delimiter (recessive) |
| ACK Field | 2 | ACK slot + ACK delimiter |
| End of Frame (EOF) | 7 | Seven recessive bits marking frame end |

### Extended (CAN 2.0B) Frame Format

The Extended frame extends the identifier to 29 bits to accommodate a larger address space, primarily used in protocols like J1939 and CANopen when identifier space is constrained. It splits the identifier into two segments:

| Field | Size (bits) | Purpose |
| --- | --- | --- |
| SOF | 1 | Frame start |
| Base ID | 11 | Most significant identifier bits |
| SRR (Substitute Remote Request) | 1 | Recessive; occupies the RTR position of Standard frames |
| IDE | 1 | Recessive (1), signals Extended frame |
| Extended ID | 18 | Least significant identifier bits |
| RTR | 1 | Data (0) vs Remote (1) frame |
| Control Field (r1, r0, DLC) | 6 | Reserved bits + DLC |
| Data Field | 0–64 | Payload |
| CRC Field | 16 | CRC + delimiter |
| ACK Field | 2 | ACK slot + delimiter |
| EOF | 7 | Frame end |

The SRR bit is a placeholder ensuring Extended frames lose arbitration against Standard frames sharing the same Base ID, since SRR is always recessive while the corresponding Standard-frame RTR bit for a Data Frame is dominant.

### Bit-Level Frame Diagram (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 220">
\<style\>
.box{fill:#eef3fb;stroke:#33507a;stroke-width:1.5;}
.lbl{font-family:monospace;font-size:11px;fill:#1a2b46;text-anchor:middle;}
.hdr{font-family:sans-serif;font-size:13px;fill:#1a2b46;font-weight:bold;}
\</style\>
<text x="450" y="20" class="hdr" text-anchor="middle">CAN Standard Data Frame Bit Layout (svg_diagram)</text>
<rect x="10" y="50" width="30" height="40" class="box" /><text x="25" y="75" class="lbl">SOF</text>
<rect x="40" y="50" width="120" height="40" class="box" /><text x="100" y="75" class="lbl">ID[10:0]</text>
<rect x="160" y="50" width="30" height="40" class="box" /><text x="175" y="75" class="lbl">RTR</text>
<rect x="190" y="50" width="30" height="40" class="box" /><text x="205" y="75" class="lbl">IDE</text>
<rect x="220" y="50" width="30" height="40" class="box" /><text x="235" y="75" class="lbl">r0</text>
<rect x="250" y="50" width="60" height="40" class="box" /><text x="280" y="75" class="lbl">DLC[3:0]</text>
<rect x="310" y="50" width="340" height="40" class="box" /><text x="480" y="75" class="lbl">Data Field (0-8 bytes)</text>
<rect x="650" y="50" width="80" height="40" class="box" /><text x="690" y="75" class="lbl">CRC[14:0]</text>
<rect x="730" y="50" width="30" height="40" class="box" /><text x="745" y="75" class="lbl">CRCd</text>
<rect x="760" y="50" width="30" height="40" class="box" /><text x="775" y="75" class="lbl">ACK</text>
<rect x="790" y="50" width="30" height="40" class="box" /><text x="805" y="75" class="lbl">ACKd</text>
<rect x="820" y="50" width="70" height="40" class="box" /><text x="855" y="75" class="lbl">EOF(7)</text>
<text x="450" y="115" class="hdr" text-anchor="middle">Arbitration field (ID + RTR) resolved bit-by-bit, MSB first</text>
<rect x="40" y="140" width="150" height="30" fill="#fbe9e9" stroke="#a33" stroke-width="1.5" />
<text x="115" y="160" class="lbl">Arbitration window</text>
</svg>

### Bitwise Arbitration Mechanism

CAN arbitration relies on the electrical property that a **dominant** bit (logic 0) always overrides a **recessive** bit (logic 1) when both are driven simultaneously onto the bus (a wired-AND behavior). This is the physical foundation of Carrier Sense Multiple Access with Collision Detection and Arbitration on Message Priority (CSMA/CA+AMP).

**Arbitration procedure:**

1. Multiple nodes may begin transmitting simultaneously once the bus is idle, starting with SOF.
2. Each transmitting node monitors the bus level while transmitting each bit of the identifier.
3. If a node transmits recessive (1) but reads back dominant (0), it detects that another node with a lower-valued (higher-priority) identifier is transmitting, and it immediately stops transmitting and switches to receive mode.
4. The node whose identifier bits remain entirely unchallenged through the arbitration field wins the bus and continues transmitting its frame without any need to retransmit or back off.
5. Because comparison happens bit-by-bit in real time, arbitration is resolved within the same frame transmission — a property described as non-destructive collision resolution, distinguishing CAN from collision-detection schemes like classic Ethernet that require retransmission after a detected collision.

This mechanism guarantees that the numerically lowest identifier always wins, meaning identifier values directly encode message priority. Lower ID values must be reserved for time-critical, safety-relevant, or high-frequency messages (e.g., torque or braking commands), while higher ID values are appropriate for diagnostic or infrequent status messages.

### Arbitration Timing Example

Consider three nodes attempting to transmit simultaneously with these 11-bit Standard identifiers:

- Node A: `00000000010` (decimal 2)
- Node B: `00000000110` (decimal 6)
- Node C: `00000000011` (decimal 3)

Bit-by-bit comparison (MSB first, dominant=0 wins):

```mermaid
sequenceDiagram
    participant BUS as Bus Line
    participant A as Node A (ID=2)
    participant B as Node B (ID=6)
    participant C as Node C (ID=3)
    Note over A,C: Bits 10-3 identical (all zero) - no node drops
    A->>BUS: bit2 = 0 (dominant)
    B->>BUS: bit2 = 1 (recessive)
    C->>BUS: bit2 = 0 (dominant)
    Note over B: Reads bus=0, sent=1 -> B loses arbitration, stops
    A->>BUS: bit1 = 1 (recessive)
    C->>BUS: bit1 = 1 (recessive)
    Note over A,C: Still tied
    A->>BUS: bit0 = 0 (dominant)
    C->>BUS: bit0 = 1 (recessive)
    Note over C: Reads bus=0, sent=1 -> C loses arbitration, stops
    Note over A: Node A wins arbitration, continues frame transmission
```

At bit position 2 (third bit from MSB), Node B transmits recessive while Nodes A and C transmit dominant; B detects the mismatch and withdraws. At bit position 0 (LSB), Node C transmits recessive while Node A transmits dominant; C withdraws. Node A, having the numerically lowest identifier, wins arbitration and transmits the remainder of its frame uninterrupted.

### Identifier Design Implications

Because arbitration outcome depends purely on identifier bit patterns, several practical design rules follow:

- **Priority encoding**: assign lower identifier values to messages requiring lowest latency and highest determinism.
- **Bus utilization bound**: worst-case latency for the highest-priority message is bounded and computable, which is why CAN is used in hard real-time control loops; lower-priority messages may experience unbounded delay under sustained high-priority traffic, a condition termed priority inversion or starvation. [Inference: exact worst-case latency figures depend on bus speed, bit timing configuration, and traffic load, and require schedulability analysis for a specific system.]
- **Extended vs Standard coexistence**: when a Standard and an Extended frame share the same Base ID value, the Standard frame always wins arbitration due to the SRR/RTR bit relationship described above.
- **DLC field does not participate in arbitration**: only the arbitration field (ID + RTR/SRR/IDE) is bitwise-compared; once arbitration completes, the winning node transmits the rest of its frame without further contention.

### Bit Stuffing and Its Interaction with Arbitration

CAN uses bit stuffing (insertion of a complementary bit after five consecutive identical bits) across the SOF, arbitration, control, data, and CRC fields to maintain bus synchronization. Bit stuffing is applied only to the bits actually being transmitted by the winning node's ongoing frame; during arbitration itself, all competing nodes stuff bits according to the same rule since they are transmitting identical bit sequences up to the point one loses.

### Related Topics

- CAN Bit Timing and Synchronization Segments
- CAN Error Detection and Fault Confinement States
- CANopen Object Dictionary and PDO/SDO Communication
- J1939 Parameter Group Numbers and Extended Identifier Usage
- CAN-FD Frame Format and Flexible Data Rate Extensions
- Bus Topology and Termination Requirements for CAN Networks