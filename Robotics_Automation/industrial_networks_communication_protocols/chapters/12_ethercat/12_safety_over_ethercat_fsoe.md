## Safety over EtherCAT (FSoE)


Safety over EtherCAT, also called **FSoE** (Fail Safe over EtherCAT), is a functional safety communication protocol that transports safety-related data between safety devices over a standard EtherCAT network. It follows the **black channel principle**: the safety protocol layer assumes the underlying network (EtherCAT master, cabling, slaves, ESCs) is untrusted and detects every possible communication error itself. The protocol is standardized in **IEC 61784-3-12** (functional safety fieldbus profile CPF 12) and specified by the EtherCAT Technology Group in **ETG.5100**. It is designed for use up to **SIL 3** (IEC 61508 / IEC 62061) and **PL e / Category 4** (ISO 13849-1). Certification of a safety function is performed by an accredited body; this document is a technical overview, and normative details, timing formulas, and error codes should be verified against the current ETG.5100, IEC 61784-3-12, and the device safety manuals.

### Purpose and Principles

**Key Points**

- FSoE adds a **safety container** inside the normal EtherCAT process data. The standard EtherCAT master, cabling, and non-safe slaves can be reused; they are part of the black channel.
- Safety communication is a **1:1 connection** between one **FSoE Master** and one **FSoE Slave**. A single physical EtherCAT master may host many FSoE connections.
- The **FSoE Master** and **FSoE Slave** are **application-layer roles inside safety devices** (for example a safety PLC and a safety I/O terminal). They are independent of the EtherCAT MainDevice and SubDevice roles. The FSoE Master is typically located in a safety controller, which may sit behind the EtherCAT MainDevice or in the same device.
- The safety layer detects errors by **sequence numbering, timeout monitoring, connection identification, and CRC**. Any detected error drives the connection into a **safe state**, typically switching outputs to a defined safe value (usually de-energized).
- The protocol adds no timing guarantees on its own. The safe reaction time is calculated from the cycle time, watchdog settings, and device delays.

| Aspect | Standard EtherCAT | FSoE |
| --- | --- | --- |
| Data channel | Process data (PDO) | Safety container inside process data |
| Trust in network | Not safety relevant | Black channel: network untrusted |
| Error detection | Working counter, FCS | Sequence number, CRC, watchdog, connection ID |
| Reaction to error | Application dependent | Safe state on the FSoE connection |
| Standards | IEC 61158, 61784-2 | IEC 61784-3-12, ETG.5100 |

### The Black Channel Principle

In a black channel, the safety protocol does not rely on the transport for any safety property. It protects against the residual error types defined in IEC 61784-3:

| Communication error | FSoE countermeasure |
| --- | --- |
| Corruption | CRC over the safety frame |
| Unintended repetition | Sequence number (in CRC and checked) |
| Incorrect sequence | Sequence number |
| Loss | Sequence number and watchdog timeout |
| Unacceptable delay | Watchdog timer per connection |
| Insertion | Connection ID and sequence number |
| Masquerade (a non-safe frame accepted as safe) | Connection ID, CRC, and per-connection addressing |
| Addressing error (frame delivered to a wrong device) | Slave Address and Connection ID |

Because every safety-critical error type is covered above the transport, the EtherCAT layer may corrupt, delay, duplicate, or lose frames without compromising safety; the only effect is a transition to the safe state.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="sans-serif" font-size="12">
<title>FSoE Black Channel Architecture (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-weight="bold">FSoE Black Channel Architecture (svg_diagram)</text>
<rect x="20" y="60" width="150" height="150" fill="#fee2e2" stroke="#991b1b" />
<text x="95" y="85" text-anchor="middle" font-weight="bold">FSoE Master</text>
<text x="95" y="105" text-anchor="middle">(safety controller)</text>
<rect x="35" y="125" width="120" height="30" fill="#fecaca" stroke="#991b1b" />
<text x="95" y="145" text-anchor="middle">Safety layer</text>
<rect x="35" y="165" width="120" height="30" fill="#f3f4f6" stroke="#374151" />
<text x="95" y="185" text-anchor="middle">EtherCAT interface</text>
<rect x="210" y="60" width="340" height="150" fill="#f3f4f6" stroke="#374151" stroke-dasharray="6,4" />
<text x="380" y="85" text-anchor="middle" font-weight="bold">Black channel</text>
<text x="380" y="110" text-anchor="middle">EtherCAT MainDevice, cables, ESCs, non-safe slaves</text>
<text x="380" y="135" text-anchor="middle">(may corrupt, delay, lose, or repeat frames)</text>
<rect x="590" y="60" width="150" height="150" fill="#fee2e2" stroke="#991b1b" />
<text x="665" y="85" text-anchor="middle" font-weight="bold">FSoE Slave</text>
<text x="665" y="105" text-anchor="middle">(safety I/O, drive)</text>
<rect x="605" y="125" width="120" height="30" fill="#fecaca" stroke="#991b1b" />
<text x="665" y="145" text-anchor="middle">Safety layer</text>
<rect x="605" y="165" width="120" height="30" fill="#f3f4f6" stroke="#374151" />
<text x="665" y="185" text-anchor="middle">ESC / PDI</text>
<line x1="170" y1="140" x2="210" y2="140" stroke="#111" stroke-width="2" />
<line x1="550" y1="140" x2="590" y2="140" stroke="#111" stroke-width="2" />
<text x="380" y="250" text-anchor="middle" fill="#444">Safety properties are enforced only in the red safety layers at the two ends</text>
</svg>

### FSoE Connection Model

- Each FSoE connection is defined by a pair (FSoE Master, FSoE Slave) and is identified by a **Connection ID** (16 bit) assigned by the safety configuration.
- Each FSoE Slave has a unique **FSoE Slave Address** (16 bit), configured on the device (for example by switches or by the safety engineering tool). The FSoE Slave Address must be unique within the FSoE network.
- A **Session ID** (or comparable session-specific value) is exchanged during connection setup so that frames of an old connection cannot be replayed into a new one. [Unverified: exact naming and width of session-related fields should be checked in ETG.5100.]
- In cyclic operation, the FSoE Master sends a **Master Frame** in the RxPDO of the slave, and the FSoE Slave answers with a **Slave Frame** in its TxPDO. Each is carried as a fixed-size byte block within the standard EtherCAT process data.

### FSoE Frame Structure

An FSoE frame consists of a command, one or more safe data blocks with CRCs, and a connection ID.

| Field | Size | Description |
| --- | --- | --- |
| **Command** | 1 byte | Identifies the frame type (see table below) |
| **Safe Data** | n bytes | Safety application data, in 2-byte blocks (or 1 byte for minimal frames) |
| **CRC_0 ... CRC_k** | 2 bytes each | CRC per safe data block (of up to 2 bytes each, for the shortest frame form; larger frames group data in blocks each followed by a CRC) |
| **Connection ID** | 2 bytes | Identifies the connection |

The general frame layout for a process data frame with a safe data length of $n$ bytes is: 1 byte Command, then for each 2-byte data block the data followed by its 2-byte CRC, and finally the 2-byte Connection ID. A minimal frame with 1 byte of safe data is 6 bytes long (Command, Data, CRC, Connection ID) [Inference: derived from the field sizes above; verify with ETG.5100 for exact byte order and padding].

**Frame length arithmetic** (for a payload that is a multiple of 2 bytes)

$$L_{frame} = 1 + \sum_{i=1}^{B}\left(2\,\text{(data)} + 2\,\text{(CRC)}\right) + 2 = 3 + 4B \ \text{bytes}$$

where $B$ is the number of 2-byte safe data blocks. For example, $B = 2$ (4 bytes of safe data) gives $3 + 8 = 11$ bytes.

**Frame types (commands)**

| Command | Name | Purpose |
| --- | --- | --- |
| 0x2A | **Reset** | Resets the connection and reports the reason (also sent on error) |
| 0x36 | **Session** | Carries the session identifier during connection setup |
| 0x4E | **Connection** | Sends the Connection ID during setup |
| 0x64 | **Parameter** | Transfers safety parameters to the FSoE Slave |
| 0x52 | **FailSafeData** | Carries safe data in the data phase with the slave requesting fail-safe values (used when the sender's application is in a safe state) |
| 0x08 | **ProcessData** | Carries valid safe process data |

[Unverified: command codes are listed from memory of ETG.5100; confirm each value against the specification before implementation.]

**Data blocks and FSoE frame size** are chosen by the safety configuration and appear in the ESI file and in the device's mapped safety process data. Larger safe payloads are supported by repeating the data-plus-CRC structure.

### CRC and Sequence Number

Each CRC block protects its data together with **protocol context** that is not sent on the wire in full:

- The Command byte.
- The Connection ID.
- The **sequence number** (16 bit), maintained locally at both ends and incremented per frame.
- Part of the CRC input includes the **Slave Address** on the safety-relevant blocks, so a frame addressed to a different slave fails the check.

The receiver recomputes the CRC using its own copy of the sequence number and the expected values. A frame with a wrong sequence number, address, or connection ID therefore fails the CRC without those fields needing to be transmitted in full. The CRC polynomials are chosen so that the residual error probability meets the SIL 3 target for the maximum frame size. [Unverified: the exact CRC-16 polynomials and their initial values depend on the block, sequence, and direction; consult ETG.5100.]

**Example of residual error requirement**

For SIL 3 (IEC 61508, high demand mode), the total probability of a dangerous failure per hour for the entire safety function must be below $10^{-7}\,\text{h}^{-1}$. A fieldbus profile is allowed to consume only a fraction of it. IEC 61784-3 sets the residual error rate of the communication layer to at most 1 percent of the SIL limit:

$$\lambda_{comm} \le 0.01 \cdot 10^{-7} = 10^{-9}\ \text{h}^{-1}$$

[Inference: allocation shown is the commonly quoted 1 percent share for the communication system; the total across all communication paths in a single safety function is limited to a small percentage; verify in the standard.]

### Connection State Machine

The FSoE connection between a Master and a Slave follows a defined state machine, separate from the EtherCAT State Machine.

| State | Description |
| --- | --- |
| **Reset** | Initial and error state; the connection is not established and the outputs are in the safe state |
| **Session** | Master and slave agree on a session ID |
| **Connection** | Master and slave exchange the Connection ID and Slave Address for verification |
| **Parameter** | The master sends safety parameters; the slave checks and confirms them |
| **Data** | Cyclic exchange of safe process data (normal operation) |

```mermaid
stateDiagram-v2
    [*] --> Reset
    Reset --> Session: master starts connection
    Session --> Connection: session ID accepted
    Connection --> Parameter: connection ID and address verified
    Parameter --> Data: parameters accepted
    Data --> Reset: error, watchdog timeout, or reset command
    Session --> Reset: error
    Connection --> Reset: error
    Parameter --> Reset: error
```

**Setup sequence**

1. The FSoE Master and Slave are both in the **Reset** state after power-up or after an error. The EtherCAT State Machine must already be in Operational (Op) so that process data flows.
2. The master sends a **Reset** frame; the slave answers in kind. Both go to **Session**.
3. Session identifiers are exchanged, then the **Connection** phase verifies the Connection ID and address.
4. In the **Parameter** phase, the master transfers safety parameters (for example watchdog time, and the device-specific application parameters).
5. Once the slave accepts the parameters, both sides enter the **Data** state and exchange **ProcessData** frames each cycle.
6. Any error (CRC failure, sequence error, timeout, wrong connection ID, application-requested reset) returns the connection to **Reset**, with a **reason code** transmitted in the Reset frame. Outputs go to their safe state.

Each side keeps its own state machine and validates the peer's state through the received command.

### Watchdog and Safe Reaction Time

Every FSoE connection has a **watchdog timer** at both ends. It is restarted whenever a valid frame with the expected sequence number arrives. If the timer expires, the receiving side goes to the safe state.

The **Watchdog Time** is a safety parameter configured per connection (typically in the range of a few milliseconds to hundreds of milliseconds, depending on the application). It must be greater than the worst-case time between two valid frames, including EtherCAT cycle time, network jitter, and device processing time.

The **Safety Function Response Time (SFRT)** for a function that involves a safe input on one slave and a safe output on another is composed of the communication legs in both directions plus the device and controller delays. A commonly used conservative form is:

$$T_{SFRT} = T_{in} + T_{WD,in} + T_{PLC} + T_{WD,out} + T_{out}$$

where $T_{in}$ and $T_{out}$ are the input and output device reaction times, $T_{WD,in}$ and $T_{WD,out}$ are the worst-case communication delays for the two connections (bounded by the configured watchdog times), and $T_{PLC}$ is the safety controller's cycle time. [Inference: the exact formula and worst-case terms are given in the ETG.5100 and in the safety controller vendor's manual; always use the vendor's calculation tool for certified values.]

**Example**

With $T_{in} = 4\ \text{ms}$, $T_{WD,in} = 15\ \text{ms}$, $T_{PLC} = 10\ \text{ms}$, $T_{WD,out} = 15\ \text{ms}$, and $T_{out} = 5\ \text{ms}$:

$$T_{SFRT} = 4 + 15 + 10 + 15 + 5 = 49\ \text{ms}$$

This must be smaller than the machine's required safety time, derived from the stopping distance and approach speed (ISO 13855).

### Safe Process Data Mapping

Safety data appears in the standard PDO mapping as an opaque byte block that only the safety layer interprets.

- The FSoE Slave's RxPDO includes a **Master frame** container (for example objects in the CoE range 0x6000 and above, device-specific), and the TxPDO includes the **Slave frame** container.
- **Safe outputs and inputs** are mapped inside the FSoE frame as safe data bits and bytes, following the device profile (for example, the safe I/O terminals map safe input channels and diagnostic bits).
- The EtherCAT master **must not modify** the FSoE bytes; it transports them like any other PDO content. The standard ESI file identifies the safety PDOs and their lengths.
- In a typical installation, the **safety controller** (FSoE Master) resides in a **logic-based safety PLC**. It can be a separate device on the EtherCAT network acting as a slave to the non-safe master with an FSoE Master function embedded, or it can share hardware with the EtherCAT master. In both cases, the safety layer stays in the safety-certified part.

### Device Types and Roles

| Device | FSoE role | Typical function |
| --- | --- | --- |
| **Safety PLC / safety controller** | FSoE Master (often many connections) | Executes the safety program, aggregates safe inputs, and drives safe outputs |
| **Safe input terminal** | FSoE Slave | Emergency stop, light curtains, door switches, two-channel inputs |
| **Safe output terminal** | FSoE Slave | Contactors, safe relays, safe valves |
| **Safe drive** | FSoE Slave | Safe Torque Off (STO), Safe Stop 1 (SS1), Safely Limited Speed (SLS), Safe Direction (SDI) |
| **Safe I/O with safe logic** | FSoE Slave (and optionally Master for a lower level) | Local safety logic for a machine module |
| **Safe-to-safe coupling** | FSoE Master and Slave functions | Exchanging safe signals between two safety controllers |

Device manufacturers implement the FSoE layer, typically using the **FSoE stack** or **safety module** provided through ETG licensing and certification programs. **Safe drive functions** follow the drive profile, such as CiA 402 with the safety extensions in IEC 61800-5-2, mapped over FSoE.

### Startup and Parameterization

1. **Engineering**: In the safety engineering tool, the user creates the safety project, assigns each FSoE Slave a **Slave Address** and **Connection ID**, and sets safety parameters (watchdog times, input filters, discrepancy times, drive safety function limits).
2. **Parameter checksum**: The tool computes a **parameter CRC** over all safety parameters. The value is stored in the safety program and verified by the FSoE Slave on connect, so a device with different parameters refuses to go to the Data state.
3. **Download**: The safety project is downloaded to the safety controller. The standard EtherCAT configuration (ENI) is downloaded to the EtherCAT master separately.
4. **EtherCAT startup**: The EtherCAT master brings all slaves to Op. FSoE PDO bytes are initially zero or in the fail-safe state.
5. **FSoE connection setup**: Each FSoE Slave and the FSoE Master walk through Reset, Session, Connection, Parameter, and Data.
6. **Validation**: The machine builder performs a **functional test** of every safety function and documents it (IEC 62061 and ISO 13849-2 validation).

Slave addresses are commonly set via **DIP or rotary switches**, or programmed by the tool with a manual confirmation on the device, so that the physical device and the configured device are demonstrably the same.

### Error Handling and Reasons

When a connection resets, the Reset frame carries a **reason code**. Categories typically include:

| Category | Example causes |
| --- | --- |
| Local reset | Requested by the application or engineering tool |
| Invalid command | Command not allowed in the current state |
| Unknown command | Command code not recognized |
| Invalid connection ID | Received Connection ID does not match |
| CRC error | Frame CRC did not match |
| Watchdog expired | No valid frame within the watchdog time |
| Invalid address | Slave address mismatch |
| Invalid data | Data length or content error |
| Communication parameter error | Parameters out of range |
| Application parameter error | Device-specific parameter set rejected |

[Unverified: code values and names should be taken from ETG.5100 and the device manual.]

Devices also report **diagnostic information** through CoE objects, and the safety controller exposes the connection state and reset reasons to the standard (non-safe) application for logging and alarms. Diagnostics data must not be used for safety decisions.

After a reset, recovery follows the safety project's design. Many systems require an **operator acknowledgment** before restarting outputs, while others allow automatic reconnection when the fault clears, depending on the risk assessment.

### Interaction with EtherCAT Features

| Feature | Interaction with FSoE |
| --- | --- |
| **EtherCAT State Machine** | The FSoE connection can only be established when the slave's ESM is in Op and process data is valid. If the slave drops to Safe-Op or lower, its outputs go safe and the FSoE watchdog expires. |
| **Working counter** | Not used as a safety mechanism; the black channel treats it as part of the untrusted transport. |
| **Distributed Clocks** | Not required by FSoE. Timing is monitored with the FSoE watchdog. DC can still be used for the non-safe part of the same slave. |
| **Cable redundancy** | Transparent to FSoE. A break with lost frames can trigger a watchdog timeout if recovery takes longer than the configured time. |
| **Hot Connect** | Safety connections to a group start only after the group reaches Op. A group removal causes an FSoE reset for connections in the group. |
| **Mailbox / CoE** | Used for parameterization and diagnostics but not for the safety data path. |
| **Network load and cycle time** | The safe data is part of the normal PDO; larger cycle times and higher jitter lengthen the safe reaction time. |

### Combining Safety and Standard Communication

**Key Points**

- Safe and non-safe I/O can share the same EtherCAT network, cabling, and even the same slave (a drive with both motion control and safe functions).
- The **safety application** (safety program) and the **standard application** run separately. Data crossing from the safety domain to the standard domain (for example status) is treated as non-safe.
- The standard master and network tools do not need safety certification for the FSoE data path, but changes to the network that could alter timing (cycle time, topology) must be evaluated against the configured watchdog times.
- Software tools used to create the safety program and safety parameters must be **safety-qualified** (for example, TÜV-certified engineering tools), and their verification steps (checksum comparisons, program CRC) must be followed.

### Implementation Sketch of an FSoE Slave

The following C sketch is illustrative pseudo-code showing the structure of a slave-side safety layer. It is **not** a certified implementation and omits the CRC tables and full state handling. Safety implementations must use the certified vendor stack.

```c
/* Illustrative pseudo-code, not a certified FSoE implementation */
#include <stdint.h>

typedef enum { ST_RESET, ST_SESSION, ST_CONNECTION, ST_PARAMETER, ST_DATA } fsoe_state_t;

typedef struct {
    fsoe_state_t state;
    uint16_t     slave_addr;
    uint16_t     conn_id;
    uint16_t     seq_rx;          /* expected sequence number from master */
    uint16_t     seq_tx;          /* sequence number of next slave frame */
    uint32_t     watchdog_ms;
    uint32_t     last_valid_ms;
} fsoe_slave_t;

extern uint16_t fsoe_crc(const uint8_t *data, int len, uint16_t seq,
                         uint16_t conn_id, uint16_t slave_addr);
extern void     set_outputs_safe(void);
extern uint32_t now_ms(void);

void fsoe_slave_cycle(fsoe_slave_t *s, const uint8_t *rx_frame, int rx_len,
                      uint8_t *tx_frame)
{
    /* 1. Watchdog supervision */
    if (s->state == ST_DATA &&
        (now_ms() - s->last_valid_ms) > s->watchdog_ms) {
        s->state = ST_RESET;
        set_outputs_safe();
    }

    /* 2. Validate received frame: connection ID, CRC (with local seq), command */
    if (!frame_valid(s, rx_frame, rx_len)) {
        if (s->state != ST_RESET) {
            s->state = ST_RESET;
            set_outputs_safe();       /* reason code goes into the Reset frame */
        }
    } else {
        s->last_valid_ms = now_ms();
        s->seq_rx++;
        handle_command(s, rx_frame);  /* state transitions per command */
    }

    /* 3. Build slave frame: command, safe data, CRCs computed with seq_tx */
    build_slave_frame(s, tx_frame);
    s->seq_tx++;
}
```

**Output** (illustrative diagnostic log)

```text
FSoE slave 0x0005 conn 0x0101: Reset -> Session
FSoE slave 0x0005 conn 0x0101: Session -> Connection
FSoE slave 0x0005 conn 0x0101: Connection -> Parameter
FSoE slave 0x0005 conn 0x0101: Parameter -> Data (watchdog 20 ms)
FSoE slave 0x0005 conn 0x0101: Data -> Reset (reason: watchdog expired), outputs safe
```

### Certification and Standards

| Document | Relevance |
| --- | --- |
| **IEC 61784-3-12** | Functional safety fieldbus profile for CPF 12 (FSoE) |
| **IEC 61508** | General functional safety of electrical, electronic, and programmable electronic systems |
| **IEC 62061** | Machinery functional safety (SIL) |
| **ISO 13849-1 / -2** | Safety-related parts of control systems (PL and categories) and validation |
| **IEC 61800-5-2** | Safety functions of adjustable speed electrical power drive systems |
| **ETG.5100** | FSoE protocol specification |
| **ETG.5120** | FSoE safety technology guideline and related implementation documents [Unverified: verify the exact ETG numbers for guidelines and conformance test documents] |

Devices with FSoE are certified by an accredited body (for example TÜV) against IEC 61508 and IEC 61784-3-12, and the ETG offers **FSoE conformance testing** as part of its program. Users still need to perform a system-level assessment, because certification of components does not certify the assembled safety function.

### Diagnostics and Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Connection stays in Reset | EtherCAT state not Op; wrong Slave Address or Connection ID | Verify slave state, address switches, and safety project settings |
| Reset with watchdog reason | Cycle time or jitter larger than the watchdog time; lost frames | Increase watchdog (with re-calculation of reaction time) or improve master timing |
| Reset with CRC or invalid data reason | Corrupted frames, mapping errors, or wrong frame length | Check ESC error counters, cabling, and the PDO layout in the ENI |
| Parameter phase fails | Parameter CRC mismatch between the project and the device | Re-download the safety project and confirm device identity |
| Device rejects connection after replacement | Address or parameters not set for the new unit | Set the slave address, then confirm the swap in the engineering tool |
| Sporadic resets under bus load | Mailbox or network load delaying process data | Reduce acyclic traffic; verify cycle jitter |
| Safe outputs do not re-enable | Restart requires acknowledgment | Check the safety program's restart logic |

Useful checks include the ESC RX error and lost-link counters (around 0x0300 to 0x0310), the AL Status of the slave, and the safety controller's diagnostic page. Wireshark (filter `ecat`) can display the raw FSoE bytes in process data; a dedicated FSoE dissector may be available in some versions.

### Design Considerations

**Key Points**

- Perform a **risk assessment** first (ISO 12100) and derive the required SIL or PL before selecting safety devices.
- Calculate the **safety function response time** using the vendor's tools and keep a margin against the required stopping time.
- Choose **watchdog times** that cover worst-case EtherCAT jitter, but not so long that the response time requirement is violated.
- Keep **acyclic traffic** (mailbox, EoE) from disturbing the cyclic process data timing on networks with tight safety times.
- Ensure **unique Slave Addresses**, and use physical address settings so that replaced or duplicated devices cannot silently take another device's place.
- Treat the **standard EtherCAT configuration** as safety relevant in one respect: changes to cycle time or topology invalidate the timing analysis.
- Use **only certified safety devices and stacks** for the safety layer; never implement the CRC and state machine ad hoc for a real safety function.
- Document and archive the **safety parameter checksums** and the validation results.
- Define **restart behavior** after a communication reset in the risk assessment (manual acknowledgment versus automatic).
- Behavior of restart, diagnostics, timing limits, and parameter handling varies by vendor; consult the device safety manuals.

### Common Pitfalls

- **Watchdog shorter than worst-case jitter**: Causes nuisance resets that appear as random machine stops.
- **Watchdog too long**: Meets availability targets but violates the required safety reaction time.
- **Changing cycle time after validation**: Invalidates the response time calculation.
- **Modifying FSoE bytes in the standard application or gateway**: Breaks CRC checks and forces resets.
- **Assuming the EtherCAT working counter provides safety**: It is part of the untrusted channel.
- **Duplicate Slave Addresses**: Connection setup fails or, worse, a device is confused with another.
- **Using diagnostic data in safety decisions**: Non-safe status data must not be part of a safety function.
- **Skipping validation after device replacement**: Address, parameter, and firmware version must be confirmed.
- **Confusing EtherCAT master and FSoE Master roles**: They are independent; the FSoE Master lives in the safety controller.
- **Ignoring Hot Connect implications**: A removed group causes safety resets that must be handled by design.

### Conclusion

Safety over EtherCAT extends EtherCAT with a certified safety layer that transports safety data through the black channel. It protects against all relevant communication errors using a connection ID, slave address, sequence numbers, CRCs, and watchdogs, and it drives any failed connection into a defined safe state. A connection state machine (Reset, Session, Connection, Parameter, Data) establishes and supervises each FSoE Master-to-Slave relationship, while safe and standard data share the same network, cabling, and often the same devices. Reliable installations derive requirements from a risk assessment, use certified components and engineering tools, calculate the safety function response time with conservative watchdog settings, protect the cyclic timing from acyclic interference, and validate every safety function after commissioning and after every change.

**Related Topics**

- Black Channel Principle and IEC 61784-3
- Safety Function Response Time Calculation
- FSoE Connection State Machine and Reset Reason Codes
- Safe Drive Functions (STO, SS1, SLS, SDI) over EtherCAT
- Safety Engineering Tools and Parameter Checksums
- FSoE Conformance Testing and Certification
- ISO 13849-1 Performance Levels and IEC 62061 SIL Verification
- EtherCAT Cycle Time and Jitter Analysis for Safety Networks
- Hot Connect and Cable Redundancy in Safety Networks
- CiA 402 Drive Profile with Safety Extensions