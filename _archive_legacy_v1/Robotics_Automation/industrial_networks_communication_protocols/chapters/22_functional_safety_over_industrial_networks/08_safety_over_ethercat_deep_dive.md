## Safety over EtherCAT Deep Dive


### Overview

Safety over EtherCAT (FSoE, FailSafe over EtherCAT) is a functional-safety communication protocol specified by the EtherCAT Technology Group (ETG) in ETG.5100 and standardized as IEC 61784-3-12 (Communication Profile Family 12, FSCP 12/1). It lets safety-related data such as emergency stops, light curtains, safe drive commands, and safe outputs travel over the same EtherCAT network as standard control data, with no separate safety bus.

FSoE is built on the **black channel principle**. The standard EtherCAT network (master, cables, switches, ESCs, drivers) is treated as an untrusted transport that may corrupt, delay, lose, repeat, reorder, or insert messages. All safety assurance is implemented in an additional safety layer at the two endpoints, the FSoE Master and the FSoE Slave. The transport needs no safety certification.

**Key Points**

- FSoE runs as a layer inside normal EtherCAT process data (PDO). The EtherCAT master and slave hardware are not modified for safety.
- Certification targets are SIL 3 per IEC 61508 / IEC 62061 and PL e (Category 4) per ISO 13849-1. Real safety integrity of a system also depends on the endpoint devices and the safety function design.
- Protocol communication errors are detected by endpoint mechanisms: a CRC, an implicit sequence counter, a connection ID, a slave address, and a watchdog timer.
- On any detected error, each endpoint drives its local outputs to the **safe state** (for most devices, de-energized or zero) and resets the connection.
- FSoE is a functional-safety protocol. It does not provide cybersecurity (authentication or confidentiality). Security is a separate discipline (for example IEC 62443).

### Foundational Concepts (Refresher)

| Concept | Concise refresher |
| --- | --- |
| Safety Integrity Level (SIL) | A discrete level (1–4) from IEC 61508 that expresses the required risk reduction of a safety function. SIL 3 requires a probability of dangerous failure per hour (PFH) in the range $10^{-8} \le PFH < 10^{-7}$ for high-demand or continuous mode. |
| PFH | Average probability of dangerous failure per hour of a safety function. |
| Safe state | A device state in which no hazard arises, usually outputs off. Safety functions fall back to it on failure or detected error. |
| Black channel | A communication approach in which the transport is assumed to have no safety properties and safety is verified entirely at the end points. |
| CRC | Cyclic Redundancy Check, a checksum used to detect data corruption. |
| Watchdog | A timer that triggers a safe-state reaction if an expected valid message does not arrive within a defined time. |

### Standards and Certification Landscape

| Document | Role |
| --- | --- |
| ETG.5100 | FSoE Safety Protocol Specification (normative protocol definition) |
| IEC 61784-3 | Generic safety communication profile requirements (fieldbus functional safety) |
| IEC 61784-3-12 | FSoE-specific profile (CPF 12, FSCP 12/1) |
| IEC 61158 (Type 12) | EtherCAT data-link and application layers (the transport) |
| IEC 61508 | General functional safety of E/E/PE systems |
| ISO 13849-1 / IEC 62061 | Machinery safety control system design |
| IEC 61800-5-2 | Safety functions of adjustable-speed drives (STO, SS1, SLS, and so on) |

FSoE implementations are generally certified by notified bodies such as TÜV. Product-level certificates and their conditions of use (device versions, configuration limits) must be taken from the vendor's documentation.

### Architecture

FSoE uses a **master/slave connection model**:

- An **FSoE Master** lives in a safety logic device, such as a safety PLC, a safety logic terminal, or a safety-capable drive controller. It evaluates safety logic and owns the connection.
- An **FSoE Slave** lives in a safe I/O device, safe drive, or safe sensor/actuator.
- One master can hold many independent FSoE connections, one per slave. **Slaves do not communicate directly with one another.** Cross-device logic is evaluated in the master (or a safety logic device) which sends results out over its connections.
- The FSoE Master and the EtherCAT Master are logically independent. They commonly run on the same controller, but the FSoE Master need not be part of the EtherCAT Master. A safety logic terminal on the bus can be the FSoE Master while a different device acts as the EtherCAT Master.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 380" width="780" height="380" font-family="sans-serif" font-size="13">
<title>FSoE Black Channel Architecture (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-weight="bold" font-size="15">FSoE Black Channel Architecture (svg_diagram)</text>
<rect x="20" y="60" width="200" height="270" rx="8" fill="#e8f4e8" stroke="#2e7d32" stroke-width="2" />
<text x="120" y="82" text-anchor="middle" font-weight="bold">FSoE Master (safe)</text>
<rect x="35" y="100" width="170" height="50" rx="5" fill="#fff" stroke="#2e7d32" />
<text x="120" y="130" text-anchor="middle">Safety Application Logic</text>
<rect x="35" y="170" width="170" height="70" rx="5" fill="#fff" stroke="#2e7d32" />
<text x="120" y="195" text-anchor="middle">FSoE Master Layer</text>
<text x="120" y="215" text-anchor="middle" font-size="11">CRC / Seq / ConnID / WD</text>
<rect x="35" y="260" width="170" height="50" rx="5" fill="#fff" stroke="#999" />
<text x="120" y="290" text-anchor="middle">PDO mapping (container)</text>

<rect x="290" y="60" width="200" height="270" rx="8" fill="#eeeeee" stroke="#333" stroke-width="2" stroke-dasharray="6,4" />
<text x="390" y="82" text-anchor="middle" font-weight="bold">Black Channel (non-safe)</text>
<rect x="305" y="100" width="170" height="40" rx="5" fill="#fff" stroke="#666" />
<text x="390" y="125" text-anchor="middle">EtherCAT Master Stack</text>
<rect x="305" y="160" width="170" height="40" rx="5" fill="#fff" stroke="#666" />
<text x="390" y="185" text-anchor="middle">Ethernet cabling / PHYs</text>
<rect x="305" y="220" width="170" height="40" rx="5" fill="#fff" stroke="#666" />
<text x="390" y="245" text-anchor="middle">ESC ring processing</text>
<text x="390" y="295" text-anchor="middle" font-size="11">May corrupt, delay, lose,</text>
<text x="390" y="311" text-anchor="middle" font-size="11">repeat, reorder, insert</text>

<rect x="560" y="60" width="200" height="270" rx="8" fill="#e8f4e8" stroke="#2e7d32" stroke-width="2" />
<text x="660" y="82" text-anchor="middle" font-weight="bold">FSoE Slave (safe)</text>
<rect x="575" y="100" width="170" height="50" rx="5" fill="#fff" stroke="#2e7d32" />
<text x="660" y="130" text-anchor="middle">Safe I/O / Safe Drive</text>
<rect x="575" y="170" width="170" height="70" rx="5" fill="#fff" stroke="#2e7d32" />
<text x="660" y="195" text-anchor="middle">FSoE Slave Layer</text>
<text x="660" y="215" text-anchor="middle" font-size="11">CRC / Seq / ConnID / WD</text>
<rect x="575" y="260" width="170" height="50" rx="5" fill="#fff" stroke="#999" />
<text x="660" y="290" text-anchor="middle">PDO mapping (container)</text>

<line x1="220" y1="285" x2="288" y2="285" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<line x1="490" y1="285" x2="558" y2="285" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<line x1="558" y1="300" x2="492" y2="300" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<line x1="288" y1="300" x2="222" y2="300" stroke="#333" stroke-width="2" marker-end="url(#arr)" />
<text x="390" y="360" text-anchor="middle" font-size="12">Safety assurance exists only inside the green end-point layers</text>
</svg>

### FSoE Frame Structure

FSoE messages are carried as an opaque byte container inside ordinary EtherCAT process data. To the EtherCAT master, an FSoE frame is just PDO bytes.

**Short frame (1 byte of safe data)** is a 6-byte frame:

| Field | Size | Purpose |
| --- | --- | --- |
| Cmd | 1 byte | FSoE command |
| SafeData | 1 byte | Safety payload |
| CRC_0 | 2 bytes | Safety CRC over the block |
| ConnID | 2 bytes | Connection identifier |

**Long frame (n × 2 bytes of safe data)** repeats the data/CRC pair:

| Cmd (1) | SafeData_0 (2) | CRC_0 (2) | SafeData_1 (2) | CRC_1 (2) | … | ConnID (2) |

Each additional 2-byte safe data block is protected by its own 16-bit CRC, so a frame with $k$ data/CRC pairs occupies $4k + 3$ bytes. The layout above is a summary. The normative field order, CRC polynomials, and CRC input composition are defined in ETG.5100.

Protocol design notes, per the specification's intent:

- The **sequence number** is not transmitted. It is included in the CRC computation, so a receiver that expects a different sequence value computes a mismatching CRC.
- The CRC is computed over the command, the safe data, the connection ID, the slave address (in the CRC input), and the expected sequence number.
- The master-to-slave and slave-to-master directions use distinct CRC parameters, which helps detect reflected or masqueraded messages [per ETG.5100; exact parameters are normative in the spec].

### FSoE Commands

| Command | Value | Used in state | Function |
| --- | --- | --- | --- |
| Reset | `0x2A` | Any | Resets the connection and carries an error code |
| Session | `0x4E` | Session | Establishes a session and initializes sequence/CRC context |
| Connection | `0x64` | Connection | Transfers ConnID and slave address for verification |
| Parameter | `0x52` | Parameter | Transfers communication parameters (watchdog) and application parameters |
| FailSafeData | `0x08` | Data | Transmits fail-safe data (typically zeros) when the application cannot provide valid data |
| ProcessData | `0x36` | Data | Cyclic exchange of valid safe process data |

### Connection State Machine

The FSoE connection is established through a fixed handshake. Both endpoints implement a matching state machine: Reset, Session, Connection, Parameter, and Data.

```mermaid
stateDiagram-v2
    [*] --> Reset
    Reset --> Session: Master sends Reset, Slave acknowledges
    Session --> Connection: Session established
    Connection --> Parameter: ConnID and Slave Address verified
    Parameter --> Data: Watchdog and application parameters accepted
    Data --> Data: ProcessData / FailSafeData cyclic
    Session --> Reset: Error
    Connection --> Reset: Error
    Parameter --> Reset: Error
    Data --> Reset: CRC error, watchdog expiry, invalid data
```

**Behavior by state**

1. **Reset:** Neither side exchanges valid safety data. Outputs are in the safe state.
2. **Session:** The endpoints establish a fresh session context, which seeds the sequence/CRC computation so that old messages from earlier sessions cannot be replayed into the new one.
3. **Connection:** The master transfers the connection ID and the expected slave address. The slave verifies the address against its locally configured address (for example a DIP switch or a configured value). A mismatch triggers Reset with an "invalid address" reason.
4. **Parameter:** The master delivers communication parameters (including the watchdog timeout) and device-specific application parameters (for example filter times, input discrepancy times, or safe-motion settings). The slave validates length and values before accepting them.
5. **Data:** Cyclic exchange. The master sends ProcessData frames carrying safe outputs, and the slave responds with ProcessData frames carrying safe inputs. FailSafeData is sent when the sender cannot provide valid data.

### Cyclic Data Exchange

```mermaid
sequenceDiagram
    participant FM as FSoE Master
    participant EC as EtherCAT (Black Channel)
    participant FS as FSoE Slave
    FM->>EC: ProcessData(SafeOutputs, CRC, ConnID) via PDO out
    EC->>FS: Frame delivered (may be corrupted or delayed)
    FS->>FS: Check ConnID, CRC (with expected Seq), watchdog
    FS->>EC: ProcessData(SafeInputs, CRC, ConnID) via PDO in
    EC->>FM: Frame delivered
    FM->>FM: Check ConnID, CRC (with expected Seq), watchdog
    Note over FM,FS: Any failed check leads to safe state and Reset
```

Each endpoint:

1. Runs a watchdog that is restarted only when a valid frame with the expected sequence arrives.
2. Increments its sequence counter when a new, valid frame is produced.
3. Treats a repeated frame (stale data) as a fault. The sequence-dependent CRC will not match the next expected value.

### Communication Error Model and Countermeasures

IEC 61784-3 defines a set of communication errors that a safety layer must handle. The table maps them to FSoE mechanisms.

| Error type | Mitigation in FSoE |
| --- | --- |
| Corruption | Safety CRC on every data block |
| Unintended repetition | Sequence number (embedded in CRC) |
| Incorrect sequence | Sequence number |
| Loss | Sequence number and watchdog |
| Unacceptable delay | Watchdog timeout |
| Insertion | Sequence number, ConnID, CRC |
| Masquerade (a standard frame posing as a safe frame) | CRC, distinct per-direction CRC parameters, ConnID |
| Addressing (message delivered to the wrong device) | Slave address (verified at connection) and ConnID |

### Reset Error Codes

When a connection is reset, the Reset command carries a one-byte reason. Typical codes are listed below, to be verified against the version of ETG.5100 implemented.

| Code | Meaning |
| --- | --- |
| 0 | Local reset or acknowledgment |
| 1 | Invalid command |
| 2 | Unknown command |
| 3 | Invalid ConnID |
| 4 | Invalid CRC |
| 5 | Watchdog expired |
| 6 | Invalid FSoE slave address |
| 7 | Invalid safety data |
| 8 | Invalid communication parameter length |
| 9 | Invalid communication parameter data |
| 10 | Invalid application parameter length |
| 11 | Invalid application parameter data |

### Addressing and Identification

- **FSoE Slave Address** (16-bit): a unique identifier per slave device within a safety network or project. It is locally configured on the device (switches or non-volatile configuration) and also configured in the master. It must match at connection time. This is the primary guard against mis-addressing and mis-wiring.
- **ConnID** (16-bit): a connection identifier assigned by the safety configuration. It is unique per master/slave connection and is part of every frame. It protects against frames being delivered to the wrong connection.
- The slave address and ConnID must be unique across all devices that could share the same network, including identical devices that are replaced.

### Timing: Watchdog and Reaction Time

**Watchdog time** ($T_{WD}$) is configured per connection. It must be long enough to tolerate the EtherCAT cycle time, jitter, and worst-case processing in the master and slave, and short enough to meet the safety function's required response time.

A common design constraint is:

$$T_{WD} > n \cdot T_{cycle} + T_{jitter,max}$$

where $T_{cycle}$ is the effective EtherCAT cycle time that carries the FSoE frame and $n$ is a margin factor for tolerated frame loss plus the master/slave round trip. A watchdog set too tightly causes nuisance trips. One set too long may violate the required reaction time.

**Safety function response time** (simplified model; the actual calculation for a product must follow the vendor and certificate guidance, and some vendor tools apply a multiplier to watchdog terms [Inference]):

$$T_{SFRT} = T_{sensor} + T_{in} + T_{WD,in} + T_{logic} + T_{WD,out} + T_{out}$$

| Term | Meaning |
| --- | --- |
| $T_{sensor}$ | Sensor/actuation response (for example contact bounce, light curtain response) |
| $T_{in}$ | Input device internal delay and filtering |
| $T_{WD,in}$ | Watchdog on the input-to-logic connection |
| $T_{logic}$ | Safety logic cycle time |
| $T_{WD,out}$ | Watchdog on the logic-to-output connection |
| $T_{out}$ | Output device delay |

**Example**

Assume $T_{sensor} = 10\,ms$, $T_{in} = 3\,ms$, $T_{WD,in} = 20\,ms$, $T_{logic} = 5\,ms$, $T_{WD,out} = 20\,ms$, $T_{out} = 4\,ms$:

$$T_{SFRT} = 10 + 3 + 20 + 5 + 20 + 4 = 62\,ms$$

This must be less than or equal to the response time required by the machine's risk assessment, including the hazard's stopping time and safety distance calculation (for example per ISO 13855).

### Probabilistic Considerations

The communication layer's contribution to the safety function's failure rate is expressed by the residual error rate model of IEC 61784-3:

$$\Lambda_{SC} = m \cdot \nu \cdot R(P_e)$$

| Symbol | Meaning |
| --- | --- |
| $m$ | Number of safety connections (communication channels) |
| $\nu$ | Messages per hour per connection |
| $R(P_e)$ | Residual error probability per message, given a bit error probability $P_e$ on the black channel |

The standard practice is for the safety communication layer to consume no more than about 1% of the target SIL budget. For SIL 3, whose PFH upper limit is $10^{-7}\,h^{-1}$, that is:

$$\Lambda_{SC} \le 10^{-9}\,h^{-1}$$

The certified figures and assumptions behind $R(P_e)$ for a specific FSoE implementation are stated in the certification report and the vendor's safety manual. Integrators should take them from there instead of computing them from the CRC width alone.

### Configuration Workflow

The details vary by vendor toolchain. The general workflow is:

1. **Define the safety project.** Create a safety project in the vendor safety editor (for example a TwinSAFE-style editor). Define the FSoE master (safety logic device).
2. **Add safe slaves.** Scan or add the safe devices. Each device appears with its FSoE process-image layout (for example 6 bytes of FSoE container for a small safe input module).
3. **Assign addresses.** Set a unique FSoE slave address on each device, locally and in the project. Assign a unique ConnID per connection.
4. **Set communication parameters.** Configure the watchdog time per connection and the safe data length.
5. **Set application parameters.** Configure device-specific parameters such as input type (single or dual channel), discrepancy time, filter times, and test pulse behavior.
6. **Map safe signals.** Create safe variables and connect them to safety logic (AND, OR, emergency-stop function blocks, muting, restart logic, and so on).
7. **Map the container into PDO.** Link the FSoE input and output containers to the standard EtherCAT process image. The EtherCAT master transports these as plain bytes.
8. **Verify and download.** Compile the safety project, check its checksum or signature, and download it to the safety device. Many systems require user verification of a project CRC before activation.
9. **Validate.** Perform functional tests of every safety function. Verify wiring, address assignment, reaction times, and the fault reactions (cable unplug, power loss, stuck bits).

**Example: Connection Parameters**

| Parameter | Example value |
| --- | --- |
| Master | Safety logic terminal "SafetyMaster" |
| Slave | 4-channel safe input terminal |
| FSoE Slave Address | 17 |
| ConnID | 101 |
| Safe Data Length | 1 byte |
| FSoE frame size | 6 bytes |
| Watchdog | 100 ms |
| EtherCAT cycle | 1 ms |

### Safe Motion over FSoE

Safe drives implement functions defined in IEC 61800-5-2 and expose them as safety PDO signals over FSoE, usually alongside the standard CiA 402 drive profile objects:

| Function | Description |
| --- | --- |
| STO | Safe Torque Off |
| SS1 / SS2 | Safe Stop 1 / Safe Stop 2 |
| SOS | Safe Operating Stop |
| SLS | Safely-Limited Speed |
| SDI | Safe Direction |
| SLP | Safely-Limited Position |

The FSoE container carries the command bits (request SLS, request STO, and so on) toward the drive, and status bits (function active, limit exceeded, safe state reached) back. Larger safe data lengths are used for functions that exchange safe positions or limits.

### Implementing an FSoE Slave (Design Guidance)

A typical certified-slave architecture:

- **EtherCAT Slave Controller (ESC)** for the physical layer and PDO exchange, connected over SPI, parallel bus, or an on-chip interface to the application processor.
- **Dual-channel safety architecture**, usually two independent microcontrollers or a lockstep safety MCU that cross-checks each other. Both compute the FSoE protocol independently, or one runs the protocol and the other checks results and drives a secondary shutdown path.
- **Independent safe-state path** that drives outputs off even if the ESC or communication software fails.
- **Safety-certified software library** (FSoE slave stack) implementing the state machine, CRC, sequence handling, and watchdog. Using an already-certified stack or a certified module generally shortens the certification path.
- **Diagnostic coverage measures:** memory tests, CPU self-tests, clock monitoring, voltage monitoring, output feedback.

**Illustrative Code (non-certified, conceptual only)**

The following C sketch shows the *shape* of an FSoE slave receive path. It is not an implementation of ETG.5100: the CRC routine is a placeholder, and the real polynomials, CRC input composition, and state transitions must come from the specification. Behavior in a real product must be obtained from a certified stack.

```c
#include <stdint.h>
#include <stdbool.h>

typedef enum {
    FSOE_RESET, FSOE_SESSION, FSOE_CONNECTION, FSOE_PARAMETER, FSOE_DATA
} fsoe_state_t;

typedef struct {
    fsoe_state_t state;
    uint16_t     conn_id;        /* configured by master during Connection */
    uint16_t     slave_address;  /* locally configured */
    uint16_t     rx_seq;         /* expected sequence (not on the wire) */
    uint16_t     tx_seq;
    uint32_t     wd_timeout_ms;
    uint32_t     wd_elapsed_ms;
} fsoe_slave_t;

/* PLACEHOLDER: real CRC parameters are defined by ETG.5100 */
extern uint16_t crc16_placeholder(const uint8_t *data, uint8_t len,
                                  uint16_t seq, uint16_t conn_id,
                                  uint16_t slave_addr);

extern void drive_outputs_safe_state(void);

static void fsoe_to_reset(fsoe_slave_t *s, uint8_t reason)
{
    drive_outputs_safe_state();      /* always first */
    s->state = FSOE_RESET;
    /* queue Reset command with 'reason' in the response container */
    (void)reason;
}

void fsoe_slave_on_frame(fsoe_slave_t *s, const uint8_t *frame, uint8_t len)
{
    /* Field layout shown for a short frame: Cmd, Data, CRC0(2), ConnID(2) */
    if (len != 6) { fsoe_to_reset(s, 1 /* invalid command/length */); return; }

    uint8_t  cmd     = frame[0];
    uint8_t  data    = frame[1];
    uint16_t crc_rx  = (uint16_t)(frame[2] | (frame[3] << 8));
    uint16_t conn_rx = (uint16_t)(frame[4] | (frame[5] << 8));

    if (conn_rx != s->conn_id) { fsoe_to_reset(s, 3); return; }

    uint8_t covered[2] = { cmd, data };
    uint16_t crc_calc = crc16_placeholder(covered, 2, s->rx_seq,
                                          s->conn_id, s->slave_address);
    if (crc_calc != crc_rx) { fsoe_to_reset(s, 4); return; }

    s->rx_seq++;               /* valid frame: advance expected sequence */
    s->wd_elapsed_ms = 0;      /* restart watchdog ONLY on a valid frame */

    /* ...dispatch on cmd according to the current state... */
}

void fsoe_slave_tick_1ms(fsoe_slave_t *s)
{
    if (s->state == FSOE_DATA && ++s->wd_elapsed_ms > s->wd_timeout_ms) {
        fsoe_to_reset(s, 5);   /* watchdog expired */
    }
}
```

**Key Points for Implementers**

- Drive outputs to the safe state before doing anything else on any fault.
- Restart the watchdog only after a fully validated frame, never on raw frame arrival.
- Never accept data from a frame whose CRC, ConnID, or expected sequence is invalid.
- Keep the safe-state path independent of the communication software.

### Diagnostics and Troubleshooting

**Example: Diagnostic View**

| Device | FSoE State | Last Error | Meaning |
| --- | --- | --- | --- |
| Safe Input A (addr 17) | Data | none | Healthy |
| Safe Output B (addr 18) | Reset | 5 (Watchdog expired) | Frames not arriving in time |
| Safe Drive C (addr 19) | Connection | 6 (Invalid address) | Address mismatch between device and project |

**Common Faults and Typical Causes**

| Symptom | Likely cause |
| --- | --- |
| Stuck in Session or Connection | Address or ConnID mismatch, or the device was swapped without updating the project |
| Repeated Invalid CRC | Stale or mismatched safety project, wrong safe data length, or incorrect sequence context after a restart |
| Watchdog expired intermittently | EtherCAT cycle jitter, overloaded master, a slow bus segment, or a watchdog set too tight |
| Parameter errors (codes 8–11) | Application parameter set not supported by the device firmware version |
| Connection never reaches Data | The EtherCAT network is not in Operational state, so the PDO container is not being exchanged |
| Outputs fail-safe after cable reconnect | Expected behavior; a controlled restart or acknowledgment may be required by the safety logic |

### Comparison with Other Safety Protocols

| Property | FSoE | PROFIsafe | CIP Safety | openSAFETY |
| --- | --- | --- | --- | --- |
| IEC 61784-3 profile | CPF 12 (-3-12) | CPF 3 (-3-3) | CPF 2 (-3-2) | CPF 13 (-3-13) |
| Primary transport | EtherCAT | PROFIBUS / PROFINET | CIP networks (EtherNet/IP, DeviceNet) | Ethernet-based networks incl. POWERLINK |
| Black channel | Yes | Yes | Yes | Yes |
| Typical max level | SIL 3 / PL e | SIL 3 / PL e | SIL 3 / PL e | SIL 3 / PL e |

The black channel approach means these protocols are in principle transport-agnostic [Inference]. In practice, each is specified, tested, and certified for specific transports.

### Design Best Practices

- Keep the **FSoE address plan** documented and unique per machine and per installation, especially when using identical devices.
- Choose watchdog times by calculation from the cycle time, jitter, and the required reaction time, not by default values.
- Treat safety projects as controlled configuration items: version them, verify checksums, and validate after every change.
- Separate safety logic changes from standard PLC changes in the change-management process.
- Validate fault reactions on the real system: unplug cables, power-cycle slaves, and induce delays.
- Use device and firmware versions that match the certificate's conditions of use.
- Consider availability as well as safety. Redundant EtherCAT cabling and well-dimensioned cycle times reduce nuisance trips but are not part of the safety argument.

### Limitations and Assumptions

- FSoE protects against communication faults. It does not detect faults in sensors, wiring, or actuators. Those are covered by the devices' internal diagnostics and the safety function design (for example dual-channel inputs with discrepancy monitoring).
- Residual-error analysis assumes the black-channel error model of IEC 61784-3. Systems must remain within the conditions stated in the certificate.
- Exact timing, error-code semantics, and limits (such as maximum safe data length per connection) may vary by ETG.5100 version and by vendor implementation. Verify against the specification and the product safety manual.

**Conclusion**

Safety over EtherCAT achieves SIL 3 / PL e safety communication by moving all safety assurance into two certified endpoint layers while treating EtherCAT as an untrusted black channel. The essential engineering elements are correct and unique addressing (slave address and ConnID), validated parameters, a watchdog calculated from the real timing, and an independent safe-state path in every device. Proper configuration, versioning, and validation are as important to the final safety integrity as the protocol itself.

**Related Topics**

- Black channel principle and the IEC 61784-3 communication error model
- CRC theory: polynomial selection, Hamming distance, and residual error probability
- Safety PLC programming and safety function blocks (E-stop, muting, two-hand control)
- Safe motion functions per IEC 61800-5-2 (STO, SS1, SLS, SDI) over CiA 402
- Safety response time calculation per ISO 13849-1 and ISO 13855
- PROFIsafe, CIP Safety, and openSAFETY protocol comparison
- EtherCAT diagnostics: working counter, AL status codes, and state machine
- Cybersecurity for industrial networks (IEC 62443) alongside functional safety
- Safety project validation, change management, and proof-test procedures