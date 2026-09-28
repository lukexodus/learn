## Error Handling and Fault Confinement in CAN

### Overview

CAN implements comprehensive error detection at the frame level combined with a statistical fault-confinement algorithm that automatically isolates malfunctioning nodes from the bus. This dual mechanism — detect every corrupted frame, then track each node's error history to decide whether it may keep transmitting — is what allows CAN to operate reliably in electrically noisy industrial and automotive environments without requiring a higher-layer supervisor to manage faulty nodes.

### Error Detection Mechanisms

CAN nodes apply five independent error checks to every frame. Any single detected error causes the receiving or transmitting node to signal an Error Frame, invalidating the frame for all nodes on the bus.

| Error Type | Detection Point | Description |
| --- | --- | --- |
| Bit Error | Transmitter | A node transmits a bit and, on read-back, observes a different bit level than it sent (outside the arbitration and ACK fields, where this is expected behavior) |
| Stuff Error | Any node | Six consecutive identical bits are observed where bit stuffing (insertion of a complementary bit after 5 identical bits) should have broken the sequence |
| CRC Error | Receiver | The 15-bit CRC computed over the received frame does not match the transmitted CRC field |
| Form Error | Any node | A fixed-format field (CRC delimiter, ACK delimiter, EOF) contains an unexpected bit value |
| ACK Error | Transmitter | No receiving node asserts a dominant bit in the ACK slot, indicating no node acknowledged correct receipt |

### Error Frame Structure

Upon detecting an error, a node immediately transmits an Error Frame rather than allowing the corrupted frame to complete normally:

| Field | Size (bits) | Purpose |
| --- | --- | --- |
| Error Flag | 6 | 6 dominant bits (Active Error) or 6 recessive bits (Passive Error), deliberately violating bit-stuffing rules |
| Error Delimiter | 8 | 8 recessive bits, allowing the bus to return to idle |

Because the Error Flag intentionally breaks the bit-stuffing rule, every other node on the bus detects the resulting stuff violation and also transmits its own Error Flag, causing the flags to superimpose into an aggregate Error Frame observed identically by all nodes. This ensures the corrupted frame is discarded network-wide, not just by the node that first detected the fault.

### Fault Confinement: Error Counters

Each CAN controller maintains two internal counters that never appear on the bus but govern the node's own error state:

- **Transmit Error Counter (TEC)** — incremented when the node itself causes a transmission error; decremented on successful transmission.
- **Receive Error Counter (REC)** — incremented when the node detects an error while receiving; decremented on successful reception.

Representative increment/decrement rules (per the CAN specification):

- Successful message transmission: TEC decreases by 1 (unless already 0).
- Transmit error detected: TEC increases by 8.
- Successful message reception: REC decreases by 1 if REC was between 1 and 127; unaffected at 0; capped when very high.
- Receive error detected: REC increases by 1 (or 8 under certain conditions, such as detecting a dominant bit while sending a Passive Error Flag).

[Inference: exact counter increment values and edge-case rules differ slightly in wording across implementations of the ISO 11898-1 state machine; consult the specific controller's datasheet for precise state-transition logic.]

### Fault Confinement States

Based on the TEC and REC values, every CAN node exists in exactly one of three states:

```mermaid
stateDiagram-v2
    [*] --> ErrorActive
    ErrorActive --> ErrorPassive: TEC > 127 OR REC > 127
    ErrorPassive --> ErrorActive: TEC <= 127 AND REC <= 127
    ErrorPassive --> BusOff: TEC > 255
    BusOff --> ErrorActive: 128 occurrences of 11 recessive bits observed (after reset/recovery sequence)
```

**Error Active** — the normal operating state. A node in this state transmits Active Error Flags (6 dominant bits) when it detects a fault, actively asserting its objection onto the bus.

**Error Passive** — entered when either TEC or REC exceeds 127. A node in this state may still transmit and receive, but signals detected errors with a Passive Error Flag (6 recessive bits) rather than dominant bits. Because a recessive flag does not forcibly override other bus traffic, an error-passive node's error signaling is far less disruptive to the rest of the network. An error-passive transmitter must also wait an additional 8 bit-times (Suspend Transmission) after each frame before initiating a new one.

**Bus Off** — entered when TEC exceeds 255. A bus-off node is electrically disconnected from bus transmission entirely; it stops transmitting and stops incrementing/decrementing its counters until a recovery sequence occurs. Recovery per ISO 11898-1 requires the node to monitor 128 occurrences of 11 consecutive recessive bits on the bus before re-entering Error Active with both counters reset to 0. [Inference: some controllers offer a non-standard "automatic bus-off recovery" or require explicit software-triggered reset; behavior is implementation-dependent and should be verified against the specific CAN controller/transceiver datasheet.]

### Fault Confinement Rationale

This three-tier degradation exists specifically to prevent a single malfunctioning node from permanently disrupting bus communication:

- A node with an intermittent, low-frequency fault stays Error Active and participates normally.
- A node accumulating persistent faults becomes Error Passive, reducing its ability to dominate the bus with error signaling — protecting healthy traffic from a "chatty" faulty node.
- A node with severe, sustained faults (e.g., a stuck-dominant transmitter, a disconnected or shorted bus line) is forced Bus Off, physically removing it as a source of continued disruption, at the cost of losing that node's contribution to the network until recovery.

This self-isolating behavior is often summarized as CAN's ability to distinguish between temporary bus disturbances (electrical noise, momentary contention) and a permanently defective node, escalating its response only as evidence accumulates.

### Practical Example: Stuck-Dominant Fault Progression

```mermaid
sequenceDiagram
    participant N as Faulty Node
    participant BUS as Bus
    participant M as Healthy Nodes
    N->>BUS: Transmits, then TX line stuck dominant
    M->>BUS: Attempt transmission, detect bit/stuff errors
    Note over M: Each failed frame increments TEC by 8
    Note over M: After several failures, TEC > 127
    M->>M: Transition to Error Passive
    Note over N: Faulty node's stuck-dominant condition persists
    M->>M: TEC continues rising past 255
    M->>M: Transition to Bus Off
    Note over M: Node physically stops driving bus; fault isolated
```

In this scenario, a node whose CAN_H/CAN_L driver is stuck dominant repeatedly corrupts frames from all other transmitters. Rather than these healthy nodes going bus-off (which would be the wrong outcome, since they are not the faulty ones), the actual faulty transmitter accumulates transmit errors on its own TEC and is the one driven to Bus Off, correctly isolating the true fault source. [Inference: which node's counters rise fastest in a given fault scenario depends on which node is actively transmitting versus receiving at the moment of the fault; a full fault-tree analysis is needed for atypical failure modes such as a stuck-recessive line or a partial short.]

### Diagnostic Considerations

- Rising REC/TEC values are exposed via most CAN controller status/diagnostic registers and should be monitored by higher-layer diagnostics (e.g., CANopen Emergency (EMCY) objects, J1939 DM1 messages) to alert operators before a node reaches Bus Off.
- A node oscillating between Error Active and Error Passive typically indicates a marginal physical-layer issue (poor termination, marginal signal integrity, EMI) rather than a software defect.
- Frequent Bus Off events across multiple nodes simultaneously often indicate a shared physical-layer fault (e.g., missing or double termination, wiring fault) rather than a single defective device.

### Related Topics

- CAN Bit Timing and Synchronization Segments
- CAN Frame Formats and Bitwise Arbitration
- CANopen Emergency Object (EMCY) and Node Guarding
- ISO 11898-1/2 Physical Layer and Termination Requirements
- SAE J1939 Diagnostic Trouble Codes and DM1/DM2 Messages
- CAN Transceiver Fault Modes (Stuck-Dominant, Stuck-Recessive, Bus Short)