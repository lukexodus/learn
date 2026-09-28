## Controller Area Network Physical and Data Link Layers


### Overview

Controller Area Network (CAN) is a multi-master, message-based serial bus protocol originally developed by Bosch in the 1980s for automotive in-vehicle networking, and standardized as ISO 11898. Its robustness, deterministic priority-based arbitration, and strong error-handling characteristics have led to widespread adoption well beyond automotive applications, into industrial machinery, building automation, and marine/medical equipment — frequently as the foundation beneath higher-layer protocols such as CANopen (covered as a separate topic in this chapter). Unlike PROFIBUS's token-passing hybrid access scheme or Modbus's master/slave polling (both covered in earlier chapters), CAN's defining architectural innovation is a **content-based, non-destructive bitwise arbitration** mechanism that resolves bus contention among multiple simultaneously transmitting nodes without any node needing to wait for an explicit permission token.

### Physical Layer: Differential Signaling

**Key Points**

CAN's physical layer (ISO 11898-2, the most common "high-speed CAN" variant) uses differential signaling over a twisted pair, conceptually similar in principle to RS-485 (covered under RS-485 multidrop network design) but with CAN-specific electrical conventions:

- **CAN_H and CAN_L conductors**: The two differential signal lines. In the recessive (idle/logic 1) state, both lines rest near a common voltage (nominally around 2.5 V), with minimal differential voltage between them. In the dominant (logic 0) state, CAN_H is driven higher and CAN_L is driven lower, producing a differential voltage typically around 2 V.
- **Dominant vs. recessive bit states**: CAN's most distinctive electrical property is that a "dominant" bit (logic 0) always electrically overrides a "recessive" bit (logic 1) when multiple nodes drive the bus simultaneously — any node driving dominant forces the bus into the dominant state regardless of how many other nodes are simultaneously driving recessive. This wired-AND electrical behavior is the physical mechanism underlying CAN's entire arbitration scheme, detailed further below.
- **Termination**: High-speed CAN requires 120 Ω termination resistors at each physical end of the bus (matching typical twisted-pair characteristic impedance), following the same end-only termination principle covered under RS-485 multidrop network design — termination at intermediate nodes is likewise prohibited for the same reflection-prevention reasons.
- **Maximum bus length and data rate tradeoff**: High-speed CAN supports data rates up to 1 Mbit/s over short distances (approximately 40 m at 1 Mbit/s), with maximum bus length increasing as data rate decreases (approximately 500 m at 125 kbit/s, and up to several kilometers at very low data rates) — the same fundamental length/data-rate tradeoff pattern seen in RS-422/RS-485.

### Illustration: CAN Dominant/Recessive Wired-AND Behavior (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 240">
\<style\>
.canh { stroke: #1a5fb4; stroke-width: 2; fill: none; }
.canl { stroke: #c01c28; stroke-width: 2; fill: none; }
.lbl { font-family: monospace; font-size: 12px; fill: #222; }
.title { font-family: monospace; font-size: 15px; fill: #111; font-weight: bold; }
\</style\>
<text x="20" y="25" class="title">CAN_H/CAN_L Dominant vs Recessive States (svg_diagram)</text>

<text x="20" y="55" class="lbl">CAN_H</text>

<path d="M60,80 L150,80 L150,50 L250,50 L250,80 L350,80 L350,50 L450,50 L450,80 L550,80 L550,50 L650,50" class="canh" />

<text x="20" y="120" class="lbl">CAN_L</text>

<path d="M60,145 L150,145 L150,175 L250,175 L250,145 L350,145 L350,175 L450,175 L450,145 L550,145 L550,175 L650,175" class="canl" />

<text x="80" y="210" class="lbl">Recessive</text>

<text x="180" y="210" class="lbl">Dominant</text>

<text x="280" y="210" class="lbl">Recessive</text>

<text x="380" y="210" class="lbl">Dominant</text>

<text x="30" y="230" class="lbl">Any node driving dominant forces the bus dominant, regardless of other nodes' state</text>

</svg>

### CAN Frame Structure

**Key Points**

A **Standard CAN frame (CAN 2.0A)** consists of the following fields:

| Field | Size | Purpose |
| --- | --- | --- |
| Start of Frame (SOF) | 1 bit | Dominant bit signaling frame start |
| Identifier | 11 bits | Message identifier — determines both meaning and arbitration priority |
| RTR (Remote Transmission Request) | 1 bit | Distinguishes a data frame from a remote (request) frame |
| Control Field | 6 bits | Includes the Data Length Code (DLC), specifying payload byte count (0-8) |
| Data Field | 0-64 bits (0-8 bytes) | The actual message payload |
| CRC Field | 16 bits | 15-bit CRC plus a CRC delimiter bit |
| ACK Field | 2 bits | Acknowledgment slot and delimiter |
| End of Frame (EOF) | 7 bits | Fixed recessive bit sequence marking frame end |

An **Extended CAN frame (CAN 2.0B)** extends the identifier field to 29 bits (11 base bits plus an 18-bit extension), accommodating a much larger address/priority space while remaining compatible with standard-frame-only nodes on the same bus (which simply ignore extended frames they don't recognize, or vice versa, depending on the specific mixed-frame bus design).

### Identifier-Based Arbitration

**Key Points**

CAN's defining bus-access mechanism is **non-destructive bitwise arbitration** based on the message identifier, occurring without any central coordinator or token:

1. Multiple nodes may begin transmitting simultaneously the moment the bus is observed idle (recessive), each starting with its own message's identifier bits.
2. Each transmitting node simultaneously monitors the actual bus state while transmitting its own identifier bits.
3. If a node transmits a recessive bit (1) but observes the bus is actually dominant (0) — meaning some other node transmitted a dominant bit at that same bit position — that node immediately recognizes it has lost arbitration, stops transmitting, and switches to listening mode, retrying its transmission attempt once the bus becomes idle again.
4. The node whose identifier contains dominant bits at every position where a competing node's identifier had recessive bits continues transmitting uninterrupted, having won arbitration for that bus cycle.

**Key Points**

A direct consequence of this scheme is that a **lower numerical identifier value always wins arbitration** (since more leading zero/dominant bits in the identifier's binary representation dominate over a competing node's recessive bits at the same position), meaning identifier assignment doubles as message priority assignment — a node designer must therefore assign identifiers not merely as unique addresses but as a deliberate priority scheme, with the most time-critical or safety-relevant messages assigned the lowest identifier values to guarantee they win arbitration against lower-priority traffic contending for the bus at the same moment.

### Illustration: Bitwise Arbitration Between Two Competing Nodes (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 220">
\<style\>
.nodea { fill: #e3edfb; stroke: #1a5fb4; stroke-width: 1.5; }
.nodeb { fill: #fdf3d0; stroke: #a87b00; stroke-width: 1.5; }
.lost { fill: #fbe3e3; stroke: #c01c28; stroke-width: 1.5; }
.lbl { font-family: monospace; font-size: 12px; fill: #222; }
.title { font-family: monospace; font-size: 15px; fill: #111; font-weight: bold; }
\</style\>
<text x="20" y="25" class="title">Bitwise Arbitration: Lower ID Wins (svg_diagram)</text>

<text x="20" y="60" class="lbl">Node A ID: 0 0 1 1 0 1 1 0 1 0 1</text>

<text x="20" y="90" class="lbl">Node B ID: 0 0 1 0 1 1 0 0 1 1 1</text>

<rect x="220" y="105" width="30" height="30" class="lost" />
<text x="225" y="127" class="lbl">^</text>
<text x="150" y="155" class="lbl">Bit 4: Node A sends 1 (recessive), Node B sends 0 (dominant)</text>
<text x="150" y="175" class="lbl">Bus reads dominant -&gt; Node A detects mismatch, stops transmitting</text>
<text x="150" y="200" class="lbl">Node B continues - Node B's lower-valued ID wins arbitration</text>
</svg>

### Error Detection Mechanisms

**Key Points**

CAN implements an unusually comprehensive, multi-layered error-detection scheme at the data link layer, notably including:

- **CRC check**: Every node computes and verifies the 15-bit CRC across the frame's identifier, control, and data fields, analogous in purpose to CRC checks covered under serial protocol error checking, but computed and verified independently by every receiving node on the bus simultaneously.
- **Bit monitoring**: Every transmitting node compares the bit it actually transmitted against the bit it observes on the bus at that same instant (beyond just the arbitration phase — this monitoring continues through the entire frame), immediately detecting a mismatch as a bit error.
- **Bit stuffing and stuff error detection**: After five consecutive identical bits (of either polarity) within specific frame fields, a transmitter inserts one opposite-polarity "stuff bit," which the receiver removes upon reception; failure to observe an expected stuff bit at the correct position is flagged as a stuff error. This mechanism also serves a secondary purpose: it guarantees sufficiently frequent bus transitions for receiver clock synchronization, similar in underlying purpose (though a very different specific mechanism) to how UART's start-bit-based synchronization (covered under UART fundamentals) provides a timing reference, but here providing continuous re-synchronization opportunities throughout an entire frame rather than only at frame start.
- **Frame check (form error)**: Certain frame fields (such as the CRC delimiter, ACK delimiter, and EOF sequence) are fixed-format and expected to always contain specific bit values; a receiver observing a violation of this fixed format flags a form error.
- **Acknowledgment error**: The transmitting node expects at least one receiving node to assert a dominant bit during the ACK slot, confirming at least one other node successfully received the frame; if no node acknowledges (the ACK slot remains recessive), the transmitter flags an acknowledgment error and, per the standard error-handling behavior, will normally attempt automatic retransmission.

### Error Confinement: Fault Tolerance States

**Key Points**

CAN nodes maintain internal transmit and receive error counters, incrementing upon detected errors and decrementing upon successful transmissions/receptions, driving each node through three defined fault-confinement states:

- **Error Active**: The normal operating state; a node in this state that detects an error actively transmits an "Active Error Frame" (a deliberate sequence of dominant bits) onto the bus, immediately alerting every other node that an error occurred and causing the current frame to be aborted and retried.
- **Error Passive**: Reached when a node's error counters exceed a defined threshold (commonly 127), indicating this node is experiencing errors more frequently than its peers; an Error Passive node still detects and flags errors but does so more passively (transmitting a "Passive Error Frame" using recessive bits, which does not forcibly disrupt other nodes' ongoing communication the way an Active Error Frame does), and importantly, must wait an additional delay before its next transmission attempt — a design intended to reduce a persistently faulty node's ability to continue disrupting bus traffic for other, healthy nodes.
- **Bus Off**: Reached when a node's transmit error counter exceeds a higher threshold (commonly 255), at which point the node disconnects itself entirely from the bus and ceases all transmission, a deliberate design decision to prevent a severely malfunctioning node from continuing to disrupt overall bus communication — recovery from Bus Off typically requires a defined recovery sequence (observing a specified number of consecutive successful bus idle periods) before the node may attempt to rejoin normal operation.

This graduated fault-confinement scheme — rather than a single binary "faulty/not faulty" designation — is one of CAN's most distinctive reliability features, allowing the bus as a whole to remain operational and self-healing even as individual nodes experience and recover from transient fault conditions. [Inference: exact error counter increment/decrement rules and threshold values are formally specified in ISO 11898-1; the commonly cited 127/255 threshold values represent the standard defaults, though specific controller implementations may expose limited additional configurability.]

### Mermaid Diagram: CAN Node Fault Confinement State Machine

```mermaid
flowchart TD
    A[Error Active] -->|Transmit/Receive Error Count Exceeds Threshold ~127| B[Error Passive]
    B -->|Error Counts Drop Below Threshold| A
    B -->|Transmit Error Count Exceeds Threshold ~255| C[Bus Off]
    C -->|Consecutive Successful Bus Idle Periods Observed| A
    A -->|Detects Error| D[Transmit Active Error Frame - Aborts Current Transmission]
    B -->|Detects Error| E[Transmit Passive Error Frame - Less Disruptive]
    D --> A
    E --> B
```

**Next Steps**

- CANopen Application Layer and Object Dictionary
- CAN Bit Timing Configuration and Sample Point Tuning
- RS-485 Multidrop Network Design
- Serial Protocol Error Checking and Flow Control
- CAN FD (Flexible Data Rate) Extensions
- Higher-Layer CAN Protocols: J1939 and DeviceNet