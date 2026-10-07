## CANopen Safety


### Overview

**CANopen Safety** is the extension of CANopen for safety-related communication in machinery, transportation, and process equipment. It is specified in **EN 50325-5** (also published as CiA 304, "Framework for safety-relevant communication"). It uses the **black channel** principle: the underlying CAN network and CANopen stack are treated as untrusted, and safety is achieved by adding protective measures inside the safety-related application layer, called the **Safety Related Object (SRDO)** protocol. The standard CANopen communication (PDO, SDO, NMT) continues to run on the same bus for non-safety data.

The protocol is designed to be used in systems that must reach up to **SIL 3** (IEC 61508) or **PL e** (ISO 13849-1), depending on the implementation of the safety-related nodes and the system architecture. The protocol alone does not confer a safety level; the device hardware, software development process, and system integration must also be certified.

**Key Points**

- Safety data is carried in **SRDOs** (Safety-Related Data Objects), always transmitted as a **pair of CAN frames**: a normal frame and a bit-inverted (complemented) frame.
- Each SRDO is protected by **redundancy with inversion**, **cyclic timing supervision** (SCT and SRVT), and **configuration validation via CRC** (SCT-based signatures).
- Safety parameters are held in dedicated objects: **0x1301 to 0x137F** (SRDO communication parameters), **0x1381 to 0x13FF** (SRDO mapping parameters), and **0x13FE / 0x13FF** (configuration valid and CRC).
- Safety nodes run a **safety-related NMT-like operational state**: SRDOs are only exchanged after the safety configuration is validated and the node is in Operational state.
- Any detected error forces the node into a **safe state** (for example outputs off).
- Standard CANopen services remain usable, but standard (non-safe) data must not be relied upon for safety functions.

---

### Refresher: Black Channel and CANopen Basics

Two concepts underpin CANopen Safety:

- **Black channel**: the transport (CAN controllers, transceivers, cabling, and the standard CANopen stack) is not assumed to be safe. Every fault the channel could introduce (corruption, loss, repetition, insertion, wrong sequence, delay, masquerade, and memory corruption in gateways) must be detected by the safety protocol at the end points.
- **Process Data Object (PDO)**: a CANopen frame that carries mapped Object Dictionary (OD) variables with no protocol overhead, sent using the producer/consumer model. SRDOs follow the same idea but add redundancy, timing, and configuration protection.

The **Object Dictionary** is the indexed table (16-bit index, 8-bit sub-index) through which all CANopen parameters are accessed. Safety parameters occupy the communication profile area in the range noted above.

---

### Safety Concept

#### Threat Model and Countermeasures

The standard's safety measures target the residual errors defined in the black-channel model (IEC 61784-3):

| Error type | Countermeasure |
| --- | --- |
| Corruption | Redundant inverted frame, CAN CRC, and comparison at the receiver |
| Unintended repetition | Timing supervision (SRVT) and cyclic expectation |
| Incorrect sequence | Fixed relationship between the normal and inverted frames, plus timing checks |
| Loss | SCT/SRVT timeout |
| Unacceptable delay | SCT/SRVT windows |
| Insertion | Dedicated COB-IDs, valid-configuration checks, and frame pairing |
| Masquerade | Unique COB-ID assignment per SRDO with configuration CRC |
| Memory corruption in the gateway or controller | Redundant complementary frames compared at the receiver |
| Configuration error | Configuration CRC (SCT-signature) and the configuration-valid flag |

#### Frame Redundancy: The SRDO Pair

Each SRDO consists of two CAN frames with different, adjacent COB-IDs:

| Frame | Content | Typical COB-ID (default range) |
| --- | --- | --- |
| **Normal** | The safety data | Odd or lower COB-ID of the pair (assigned in 0x1301 to 0x137F, sub-index 5) |
| **Inverted** | The bitwise complement of the safety data | Adjacent COB-ID (sub-index 6) |

The receiver compares the two frames bit by bit: if any bit is not the exact complement, the data is rejected and a safe state is entered. The pair provides detection of single-bit and many multi-bit corruptions that could otherwise pass a CAN CRC, including faults in a controller that reuses stale buffers.

Two frames are also sent with different priority (normal frame at a lower COB-ID than the inverted one by design), so a bus fault that swaps or duplicates frames is likely to be caught.

**SRDO frame pair (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 240" width="780" height="240" font-family="monospace" font-size="12">
<title>CANopen Safety SRDO Frame Pair (svg_diagram)</title>
<text x="390" y="22" text-anchor="middle" font-weight="bold">CANopen Safety SRDO Frame Pair (svg_diagram)</text>
<rect x="20" y="50" width="330" height="60" fill="#d5f5e3" stroke="#1e8449" />
<text x="185" y="75" text-anchor="middle">Normal frame (COB-ID A)</text>
<text x="185" y="95" text-anchor="middle">Data: D0 D1 D2 D3 ...</text>
<rect x="430" y="50" width="330" height="60" fill="#fadbd8" stroke="#c0392b" />
<text x="595" y="75" text-anchor="middle">Inverted frame (COB-ID B)</text>
<text x="595" y="95" text-anchor="middle">Data: ~D0 ~D1 ~D2 ~D3 ...</text>
<line x1="350" y1="80" x2="430" y2="80" stroke="#000" stroke-dasharray="4,3" />
<text x="390" y="72" text-anchor="middle">SRVT</text>
<text x="20" y="150">Receiver check: normal XOR inverted must be all ones (per byte)</text>
<text x="20" y="172">Inverted frame must arrive within SRVT after the normal frame</text>
<text x="20" y="194">Next pair must arrive within SCT of the previous pair</text>
</svg>

---

### Timing Supervision

Two parameters supervise cyclic behavior:

| Parameter | Full name | Purpose |
| --- | --- | --- |
| **SCT** | Safety Cycle Time | Maximum time between two consecutive SRDO transmissions (transmitter period, and the receiver's maximum time between pairs) |
| **SRVT** | Safety-Related Validation Time | Maximum time allowed between the normal and the inverted frames of one SRDO pair, and the receiver's validation window |

A receiver declares an error if:

- No valid pair arrives within SCT of the previous one (loss or excessive delay).
- The inverted frame arrives later than SRVT after the normal one (or the inverted frame arrives before the normal one).
- The two frames are not exact complements.

A sender reacts identically if it cannot transmit within the configured times. Both parameters are stored per SRDO in the communication parameter object (sub-indices 2 and 3 in 0x1301 to 0x137F: SCT in the 0x1301 record, and SRVT held in the same record; consult the standard for precise sub-index assignment in the revision you implement).

A typical constraint is that SRVT must be shorter than SCT, and the worst-case bus latency (including blocking by lower-priority frames and error retransmission) must fit inside SRVT.

$$T_{latency,max} = B_{max} + C_{normal} + C_{inverted} + T_{err} < SRVT$$

where $B_{max}$ is the maximum blocking by a lower-priority frame already in transmission, $C_{normal}$ and $C_{inverted}$ are the worst-case transmission times of the two frames (including stuff bits), and $T_{err}$ is the overhead from any allowed error retransmissions. This is a design inequality to verify with schedulability analysis, and the acceptable margins depend on the safety analysis.

**Example: Frame time at 500 kbit/s**

An 8-byte base-format CAN frame has a worst-case length of 135 bit times, which is 270 µs at 500 kbit/s. Two such frames plus one blocking frame give:

$$T_{latency,max} \approx 270 + 270 + 270 = 810\ \mu s$$

so an SRVT of at least about 1 ms leaves margin for a single retransmission in this example, while typical configured values are often much larger, such as 5 to 20 ms, depending on the application's reaction-time requirement.

---

### Safety Objects in the Object Dictionary

| Index range | Name | Contents |
| --- | --- | --- |
| 0x1301 to 0x137F | SRDO communication parameter | One record per SRDO: direction, refresh/SCT time, SRVT, transmission type, COB-IDs |
| 0x1381 to 0x13FF | SRDO mapping parameter | Mapping of application objects into the SRDO (same structure as PDO mapping, but the objects are entered in pairs: normal and inverted) |
| 0x13FE | Safety configuration valid | Flag showing that the safety configuration has been validated |
| 0x13FF | Safety configuration checksum (CRC) | CRC-16 signatures of the safety configuration per SRDO |

The exact record layout of the communication parameter object includes the following fields (names per CiA 304):

| Sub-index | Field | Description |
| --- | --- | --- |
| 0x00 | Number of entries | Highest sub-index supported |
| 0x01 | Information direction | 0 = invalid, 1 = TX (transmit), 2 = RX (receive) |
| 0x02 | Refresh time / SCT | Cycle time for sending, and the supervision window when receiving |
| 0x03 | SRVT | Validation time between normal and inverted frame |
| 0x04 | Transmission type | Set to 254 (event-driven) in all defined configurations |
| 0x05 | COB-ID normal | Identifier of the normal frame |
| 0x06 | COB-ID inverted | Identifier of the inverted frame |

Sub-index assignments and units (typically milliseconds) may differ between revisions, so consult the standard and the device EDS.

#### Default COB-IDs

The standard defines a default allocation of SRDO COB-IDs in the range **0x0FF to 0x17F** for the pairs, derived from the node-ID (by convention, an odd/even pair based on the node's number). These sit in the same high-priority zone as EMCY and other critical traffic so that safety frames win arbitration ahead of ordinary PDOs. Exact default values depend on the profile and revision, so verify them in the device documentation.

#### Safety Configuration and Configuration Valid Flag

A key requirement is that the safety configuration cannot be silently altered. The mechanism has three parts:

1. **Configuration is written by an authorized tool** (a safety configuration tool or the safety configuration manager) using SDO.
2. **A CRC (signature)** over the safety parameters is computed and stored in object 0x13FF.
3. **The configuration-valid flag** (0x13FE) is set to a specific validation value (for example 0xA5) by the configuration tool only after the parameters and CRC have been written and verified.

If any safety parameter changes afterwards, the flag is cleared and the device leaves the safe operational state until the configuration is validated again. A device may only exchange SRDOs when 0x13FE indicates a valid configuration and the CRC checks out. In addition, a **safety-configuration-manager (SCM)** role coordinates and verifies the configuration of all safety nodes in the network and can reject nodes with mismatched signatures.

[Inference] Practical tools present validation as a two-person or password-protected step so an unauthorized user cannot mark a modified configuration as valid, although the standard itself leaves the exact user interface to the tool vendor.

---

### Safety State Machine and Interaction with NMT

A CANopen Safety node adds safety-relevant behavior on top of the ordinary NMT states:

| Standard NMT state | Safety behavior |
| --- | --- |
| Initialisation | Self-test, configuration CRC check; safety outputs de-energized |
| Pre-operational | SDO available for configuration; SRDOs not transmitted; outputs safe |
| Operational | SRDOs sent and received if the configuration is valid; supervision active |
| Stopped | SRDOs not exchanged; outputs safe |

```mermaid
stateDiagram-v2
    [*] --> Init: Power on
    Init --> PreOp: Self-test passed
    PreOp --> ConfigCheck: NMT Start received
    ConfigCheck --> SafeState: Configuration invalid or CRC mismatch
    ConfigCheck --> SafeOperational: Configuration valid (0x13FE) and CRC OK
    SafeOperational --> SafeState: SRDO timeout, inversion mismatch, or internal fault
    SafeOperational --> PreOp: NMT Enter Pre-operational
    SafeState --> PreOp: Fault cleared and reset acknowledged
    PreOp --> Init: NMT Reset node
```

Entering the safe state (for example on an SRDO timeout) drives safety outputs to their defined safe value, typically de-energized (as in Safe Torque Off or contactor drop-out). Recovery from the safe state should require an explicit, controlled reset, not automatic restart, because automatic restart can create hazards; whether automatic restart is allowed is decided by the machine's risk assessment.

---

### Sequence of a Safety Data Exchange

```mermaid
sequenceDiagram
    participant P as Producer (safe input, e.g., E-stop)
    participant Bus as CAN bus (black channel)
    participant C as Consumer (safe logic or drive)
    P->>Bus: SRDO normal frame (COB-ID A, data D)
    P->>Bus: SRDO inverted frame (COB-ID B, data ~D)
    Bus-->>C: Normal frame
    Bus-->>C: Inverted frame (within SRVT)
    Note over C: Check complement, SRVT window, config CRC valid
    C->>C: Apply data to safety function
    Note over P,C: Repeat every SCT
    Note over C: If no valid pair within SCT, go to safe state
```

The producer normally transmits at the SCT rate (cyclic), and additionally when the safety-relevant value changes, so the receiver's reaction time is limited by the SCT and the network latency rather than by the polling interval.

**System reaction time estimate**

$$T_{reaction} = T_{sensor} + T_{producer} + SCT + T_{bus} + T_{consumer} + T_{actuator}$$

The reaction time of a safety function from a sensor event to a safe actuator state must be compared to the required safety distance or stopping time from the risk assessment. In the worst case the receiver may detect a sensor change only after a full SCT (for cyclic-only producers), so the SCT is often chosen as a fraction of the required reaction time. The exact formula that applies depends on the standard the machine follows, so verify with the applicable one (for example ISO 13849 or IEC 62061).

---

### Safety Considerations for Implementation

#### Device Requirements

A CANopen Safety device typically needs:

- **Redundant processing** (two channels, or one channel with diverse and monitored execution) with cross-comparison of results.
- **Independent CAN transmit path checks** so a failed transceiver or controller is detected.
- **Memory tests** (RAM, flash CRC), clock monitoring, and watchdog with independent time base.
- **Software developed to the target SIL or PL**, with documented development, verification, and change control.
- **A proven safe state for outputs** (for example, dual-channel shutdown).
- **Certification by an accredited body** such as TÜV or a similar notified body, with a documented safety manual defining the diagnostic coverage, failure rates (PFH), and proof-test intervals.

#### Bus-Level Considerations

- **Bus load**: safety traffic uses high-priority COB-IDs, but the total worst-case load must stay low enough that SRVT and SCT are always met, including error retransmissions.
- **Error handling**: repeated bus errors can cause a node to go error-passive or bus-off, which for a safety node must lead to the safe state. Configure the recovery behavior deliberately.
- **Topology and EMC**: follow the physical-layer guidelines for the bit rate, because increased bit errors reduce availability (more safe-state entries) even though they do not reduce safety.
- **Availability versus safety**: the protocol is designed so that any fault leads to the safe state (safety), but frequent spurious trips reduce machine availability; noise, cabling, and load must be engineered accordingly.

#### Separation of Safe and Standard Data

Standard PDOs and SDOs share the same bus, but they must not be used to carry safety-critical decisions unless they are within an SRDO. The safety system should treat all non-SRDO traffic as untrusted, including diagnostic and configuration traffic from a non-safety master.

---

### Configuration Workflow

A typical commissioning sequence:

1. **Plan**: define each safety function, its required PL or SIL, producers, consumers, and required reaction times.
2. **Assign** SRDO COB-IDs, SCT, and SRVT values that satisfy the latency inequality.
3. **Connect the configuration tool** to the network (usually through a safety configuration manager).
4. **Write SRDO communication and mapping parameters** to every safety node using SDO while the nodes are in Pre-operational.
5. **Compute and write the configuration CRC** (0x13FF).
6. **Validate**: set the configuration-valid flag (0x13FE) on each node, typically after the tool reads back the parameters and compares them with the intended configuration.
7. **Start the network**: send NMT Start; nodes check the CRC and flag, then begin SRDO exchange.
8. **Verify** the safety functions by functional testing (trigger the E-stop, break the cable, introduce a timeout) and record the results.
9. **Lock** the configuration and control access to the tool.

**Example: Setting the validation flag (illustrative SDO write)**



```
Request  COB-ID 0x605, DLC 8: 2F FE 13 00 A5 00 00 00
Response COB-ID 0x585, DLC 8: 60 FE 13 00 00 00 00 00
```

This example writes the value 0xA5 to object 0x13FE, sub-index 0 of node 5. Real devices normally require that the write follow a valid CRC write, and may require the device to be in a specific state. The validation value and access rules vary with the implementation and revision, so use the safety manual of the device.

---

### Implementation Examples

#### C Sketch: Receiver-Side SRDO Validation

This shows the core comparison logic. It is conceptual and does not constitute a certified implementation.

```c
#include <stdint.h>
#include <stdbool.h>
#include <string.h>

typedef struct {
    uint8_t  data[8];
    uint8_t  len;
    uint32_t t_rx_ms;
    bool     valid;
} srdo_frame_t;

typedef struct {
    srdo_frame_t normal;
    srdo_frame_t inverted;
    uint32_t     sct_ms;    /* max time between pairs */
    uint32_t     srvt_ms;   /* max time between normal and inverted */
    uint32_t     t_last_pair_ms;
} srdo_rx_t;

typedef enum { SRDO_OK, SRDO_ERR_COMPLEMENT, SRDO_ERR_SRVT,
               SRDO_ERR_SCT, SRDO_ERR_LEN } srdo_result_t;

srdo_result_t srdo_check_pair(srdo_rx_t *s, uint32_t now_ms)
{
    if (s->normal.len != s->inverted.len) return SRDO_ERR_LEN;

    /* Inverted frame must follow the normal one within SRVT */
    if (s->inverted.t_rx_ms < s->normal.t_rx_ms) return SRDO_ERR_SRVT;
    if ((s->inverted.t_rx_ms - s->normal.t_rx_ms) > s->srvt_ms)
        return SRDO_ERR_SRVT;

    /* Bitwise complement check */
    for (uint8_t i = 0; i < s->normal.len; i++) {
        if ((uint8_t)(s->normal.data[i] ^ s->inverted.data[i]) != 0xFF)
            return SRDO_ERR_COMPLEMENT;
    }

    /* Cycle-time supervision against the previous valid pair */
    if (s->t_last_pair_ms != 0 &&
        (now_ms - s->t_last_pair_ms) > s->sct_ms)
        return SRDO_ERR_SCT;

    s->t_last_pair_ms = now_ms;
    return SRDO_OK;
}

/* Any result other than SRDO_OK must drive the safety outputs to the
   safe state and latch until a controlled reset. */
```

**Output**: for normal data `A5 3C` and inverted data `5A C3`, every byte XORs to 0xFF, so the pair is accepted; for inverted data `5A C2`, the second byte fails and `SRDO_ERR_COMPLEMENT` is returned.

Note that the SCT supervision above is a simplification: a real implementation also runs an independent timer that fires when no pair arrives at all, because the check above only runs when a new pair is received.

#### can-utils: Observing an SRDO Pair

```bash
sudo ip link set can0 type can bitrate 500000
sudo ip link set can0 up
candump can0,0FF:7FF,100:700   # illustrative filter around the SRDO range
```

**Output** (example, illustrative COB-IDs):



```
  can0  0FF   [4]  01 00 A5 3C
  can0  100   [4]  FE FF 5A C3
```

The second frame is the bitwise complement of the first, arriving within the validation window.

Do not send test SRDOs onto a live safety network. Injecting frames can trigger a safe state or, worse, mask a fault during validation. Use a dedicated test bench.

#### Python: Offline Pair Checker for Captured Logs

```python
def check_srdo_pair(normal: bytes, inverted: bytes,
                    t_normal: float, t_inverted: float,
                    srvt: float) -> str:
    if len(normal) != len(inverted):
        return "length mismatch"
    if not (0 <= t_inverted - t_normal <= srvt):
        return "SRVT violation"
    if any((a ^ b) != 0xFF for a, b in zip(normal, inverted)):
        return "complement error"
    return "ok"

print(check_srdo_pair(bytes([0xA5, 0x3C]), bytes([0x5A, 0xC3]), 1.000, 1.0004, 0.002))
print(check_srdo_pair(bytes([0xA5, 0x3C]), bytes([0x5A, 0xC2]), 1.000, 1.0004, 0.002))
```

**Output**



```
ok
complement error
```

This is for log analysis only and is not a substitute for a certified runtime implementation.

---

### Comparison with Other Safety Fieldbus Protocols

| Aspect | CANopen Safety (EN 50325-5) | CIP Safety | PROFIsafe | FSoE (FailSafe over EtherCAT) |
| --- | --- | --- | --- | --- |
| Underlying network | CAN | DeviceNet / EtherNet/IP | PROFIBUS / PROFINET | EtherCAT |
| Safety principle | Black channel | Black channel | Black channel | Black channel |
| Redundancy method | Inverted frame pair | CRCs and time stamps in a single frame | CRC, counter, and watchdog in a single frame | CRC, connection ID, and sequence in a single frame |
| Max data per safety message | 8 bytes per frame (classical CAN) | Up to 250 bytes | Up to 123 bytes | Up to 126 bytes |
| Certification target | Up to SIL 3 / PL e | Up to SIL 3 / PL e | Up to SIL 3 / PL e | Up to SIL 3 / PL e |
| Timing supervision | SCT and SRVT | Time expectation | Watchdog | Watchdog |

Figures are typical values for orientation. Confirm against the relevant specifications.

---

### Design Guidelines

1. **Treat CANopen Safety as one part of a safety system.** The protocol handles communication faults, but the sensors, logic, and actuators also need to meet the required SIL or PL.
2. **Use unique SRDO COB-IDs** and document them; duplicate or overlapping IDs defeat the masquerade protection.
3. **Derive SCT and SRVT from the required reaction time** and the verified worst-case bus latency, with margin for error retransmission.
4. **Keep bus load and error rates low** to avoid nuisance trips; use good cabling, termination, and grounding.
5. **Protect the configuration**: lock the configuration tool, keep the CRC and validation flag process controlled, and archive the validated configuration.
6. **Define safe states and restart rules** for each output, and prevent automatic restart where the risk assessment requires manual acknowledgment.
7. **Separate standard and safety traffic logically** and never base a safety decision on a standard PDO.
8. **Test failure modes** during commissioning: cable break, short circuit, node power loss, frame corruption, and timeout.
9. **Re-validate after any change** in configuration, firmware, or topology.
10. **Use certified components** and follow each device's safety manual, including proof-test intervals and diagnostic coverage assumptions.

---

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| Node refuses to exchange SRDOs | Configuration-valid flag (0x13FE) not set or CRC mismatch | Re-run the validation procedure; verify the CRC in 0x13FF |
| Frequent safe-state trips | SRVT or SCT too tight, bus load, or noise | Measure worst-case latency; relax the timing within the safety budget; improve EMC |
| Complement errors | Frame corruption, wrong mapping on producer and consumer, or a faulty node | Compare mappings on both sides; inspect with an analyzer; check node hardware |
| Configuration rejected after firmware update | Signature changed | Re-validate the configuration with the tool |
| One consumer trips but others do not | Different SRVT or COB-ID assignment on that consumer | Compare per-node settings |
| Safe state not left after the fault is cleared | Manual reset required by design | Perform the controlled reset sequence for the device |
| Bus-off on a safety node | Physical-layer fault, baud rate mismatch, or excessive errors | Check termination and wiring; verify bit timing; review the recovery policy |
| SRDO frames delayed | Lower-priority traffic or excessive bus load | Confirm safety COB-IDs have priority; reduce standard traffic |

**Diagnostic techniques**

1. Capture the bus with a CANopen-aware analyzer and inspect the timing between normal and inverted frames.
2. Log safe-state entries with a timestamp and cause code from the node's diagnostics.
3. Monitor error counters (TEC/REC) to distinguish physical-layer problems from configuration problems.
4. Use the safety configuration tool's comparison function to detect mismatches between the intended and stored configurations.

---

**Conclusion**

CANopen Safety (EN 50325-5, CiA 304) extends CANopen for safety-related communication with the black channel approach: safety data is sent as SRDO pairs of a normal and a bit-inverted frame, supervised by the Safety Cycle Time and the Safety-Related Validation Time, and protected by a CRC-signed, explicitly validated configuration. Any detected fault sends the node to a defined safe state. The protocol provides the communication measures for applications up to SIL 3 or PL e, but the overall safety level depends on certified devices, disciplined configuration management, verified timing, and a system-level risk assessment.

**Related Topics**

- CANopen architecture and Object Dictionary
- CANopen communication objects (PDO, SDO, NMT, SYNC, EMCY, Heartbeat)
- CANopen device profiles (CiA 401, CiA 402) and Safe Torque Off
- IEC 61508, ISO 13849-1, and IEC 62061 functional safety basics
- IEC 61784-3 functional safety fieldbus profiles and the black channel principle
- CIP Safety, PROFIsafe, and FSoE
- CAN error handling and fault confinement
- CAN bus load and worst-case response-time analysis
- Safety configuration managers and configuration tools
- CANopen FD and safety over CAN FD