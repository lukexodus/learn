## PROFIsafe over PROFINET


### Overview

**PROFIsafe** is a functional safety communication profile defined by PROFIBUS & PROFINET International (PI) for transmitting safety-relevant data between fail-safe devices over standard PROFINET IO (and PROFIBUS DP). It is standardized in IEC 61784-3-3 and is designed, together with the fail-safe hardware and software of the end devices, to meet safety integrity levels up to **SIL 3** (IEC 61508), **Category 4 / PL e** (ISO 13849-1), and **SIL CL 3** (IEC 62061).

PROFIsafe follows the **black channel** principle: safety is implemented entirely in the end devices (the F-Host and the F-Device), which add a safety layer on top of the ordinary PROFINET communication. The underlying network components (cables, switches, controllers' standard communication stacks, gateways, routers) are not required to be safety-certified, because the safety layer detects any corruption, loss, repetition, insertion, wrong sequence, delay, or masquerade of messages.

**Key Points**

- PROFIsafe is a *layer above* PROFINET IO. Safety data travel as ordinary cyclic IO data inside a **safety PDU** within a normal submodule.
- Transmission errors are detected with a **consecutive number (virtual counter)**, a **watchdog time (F_WD_Time)**, an **authenticity check (F_Dest_Add and F_Source_Add plus codename/password)**, and a **CRC** (CRC2) over the safety PDU and parameters.
- On any detected error, the F-Device or F-Host drives its outputs to the **safe state** (typically de-energized, value 0) and reports a diagnosis.
- The same standard network carries both standard and safety traffic simultaneously with no dedicated wiring.

---

### Safety Concepts

#### Safety Standards Landscape

| Standard | Relevance |
| --- | --- |
| IEC 61508 | Generic functional safety of E/E/PE systems (SIL 1 to 4) |
| IEC 61784-3 | Functional safety fieldbus profiles (general rules) |
| IEC 61784-3-3 | PROFIsafe profile specification |
| ISO 13849-1 | Safety of machinery, performance levels (PL a to e) |
| IEC 62061 | Safety of machinery, SIL claim limits (SIL CL 1 to 3) |
| IEC 61511 | Process industry functional safety |
| PI guidelines (PROFIsafe Profile, Installation and Design guidelines) | Implementation and system integration rules |

PROFIsafe by itself does not make a machine safe. The overall safety function (sensor, logic, communication, actuator) must be evaluated, and the communication share is limited by a residual error rate budget commonly stated as a small fraction of the allowed dangerous failure rate for the target SIL [Unverified numeric budget, consult IEC 61784-3 and the PROFIsafe specification].

#### The Black Channel Principle

The communication path between two fail-safe end points is treated as an untrusted "black" channel with unknown, unassessed reliability. Everything needed for safe communication is placed in the end nodes.

```mermaid
flowchart LR
    subgraph FH[F-Host: Safety PLC]
        FA[Safety application] --> FL[PROFIsafe layer: CRC, counter, watchdog]
    end
    subgraph BC[Black Channel: standard PROFINET]
        SW1[Switch] --- SW2[Switch]
    end
    subgraph FD[F-Device: Safety I/O]
        FL2[PROFIsafe layer: CRC, counter, watchdog] --> FS[Safety sensors and actuators]
    end
    FL --> SW1
    SW2 --> FL2
    FL2 -. safety PDU .-> SW2
    SW1 -. safety PDU .-> FL
```

#### Communication Errors and Countermeasures

| Communication error | Countermeasure in PROFIsafe |
| --- | --- |
| Corruption | CRC signature over safety PDU and virtual parameters, in addition to the Ethernet FCS |
| Unintended repetition | Consecutive number (sequence counter) |
| Incorrect sequence | Consecutive number |
| Loss | Consecutive number and timeout (watchdog) |
| Unacceptable delay | Watchdog timer (F_WD_Time) |
| Insertion of frames | Consecutive number, addressing (F_Dest_Add, F_Source_Add) |
| Masquerade (standard message mistaken for safety message) | CRC over safety PDU, codename, and authenticity through unique addresses |
| Wrong addressing | Unique F_Source_Add and F_Dest_Add checked at both ends |
| Memory failures in switches | CRC and consecutive number (data are checked at the end nodes) |

---

### Roles and Architecture

| Role | Description |
| --- | --- |
| **F-Host** | Fail-safe controller (safety PLC or the safety program part of an integrated standard/safety controller). It runs the safety program and hosts the PROFIsafe communication master. |
| **F-Device** | Fail-safe I/O device or drive. It provides safe inputs and/or outputs, and hosts the PROFIsafe slave. |
| **F-Module / F-Submodule** | The (sub)module of the IO Device that carries the PROFIsafe PDU. Identified by a PROFIsafe-capable GSDML entry. |
| **PROFIsafe Address** | A pair of addresses configured in the F-Device (F_Dest_Add) and in the F-Host project (F_Source_Add) that uniquely identifies the relationship inside the network. |

Two-channel principle: the PROFIsafe layers in both F-Host and F-Device are implemented on fail-safe (redundant, diverse, or self-testing) hardware and firmware that has been certified by a recognized body (for example TÜV) [Unverified for a specific product, check the certificate of each device].

A PROFIsafe F-Device is an ordinary PROFINET IO Device for the standard controller. The standard controller just sees a submodule with some input and output bytes. The safety meaning of the bytes exists only in the F-Host's safety layer.

---

### PROFIsafe Protocol

#### Safety PDU Structure

The PROFIsafe frame (safety PDU) is embedded in the IO data of the F-submodule. It has the form:



```
[ Safety Data (F-Data)  |  Status/Control Byte  |  Consecutive Number  |  CRC2 ]
```

Elements:

| Field | Purpose |
| --- | --- |
| **F-Data (user data)** | The safe process data, both directions. In current versions, the size is up to 12 bytes for the short (CRC2 24-bit) format and up to 123 bytes for the long (CRC2 32-bit) format, per the specification [Unverified exact limits per version, verify in the PROFIsafe specification] |
| **Control Byte (F-Host to F-Device)** | Contains bits such as `Toggle_h`, `Activate_FV` (activate fail-safe values), `Iparity`, `Loss_of_Communication` request, `CRC_Reset` handling, `Consecutive_Number_Reset` [Unverified naming details by version] |
| **Status Byte (F-Device to F-Host)** | Contains bits such as `Toggle_d`, `FV_activated`, `cons_nr_R`, `Device_Fault`, `WD_timeout`, `CE_CRC` (communication error), `iPar_EN` |
| **Consecutive Number** | A small number carried in the frame. In newer versions (V2), a wider virtual counter is maintained in each node, and only part of it is sent, but all bits enter the CRC |
| **CRC2** | Signature over the safety PDU **and** over the (virtual) F-Parameters and counter, so a wrong configuration or lost synchronization is caught |

The exact bit layout differs between PROFIsafe **V1** (legacy, up to 12 bytes, 2-byte CRC) and **V2** (current, 3-byte or 4-byte CRC, up to 123 bytes in the long format). PROFIsafe V2 introduced the virtual consecutive number and improved CRC polynomials. Always follow the PROFIsafe specification version stated in the device's GSDML file (`PROFIsafeSupported`) [Unverified attribute details, confirm in the GSDML schema].

#### The Toggle Handshake

The consecutive number is complemented by a **toggle bit** handshake between host and device:

1. F-Host sends a PDU with `Toggle_h`.
2. F-Device answers with a PDU in which `Toggle_d` mirrors the host state.
3. Each side checks that the partner's message is a fresh, correctly ordered response before accepting the data.

A stuck or repeated message shows up as a missing toggle or counter change, and the watchdog expires.

#### Timing: F_WD_Time

$$T_{F\_WD} \ge \text{(worst-case round trip of the black channel)} + \text{(processing times)}$$

F_WD_Time is the maximum allowed time between receiving two valid consecutive PROFIsafe messages. It is configured in the F-Parameters. If it expires, the receiver enters the safe state.

The **safety function response time (SFRT)** for a complete loop (sensor to F-Device, F-Device to F-Host, safety program, F-Host to F-Device, actuator) is estimated with the PROFIsafe system manual formula, a simplified form of which is:

$$T_{SFRT} \approx T_{sensor} + T_{FDev,in} + T_{PROFIsafe,in} + T_{cycle,FHost} + T_{PROFIsafe,out} + T_{FDev,out} + T_{actuator}$$

where each `T_PROFIsafe` term is bounded by $F\_WD\_Time$ in the worst case, since a lost or delayed message is detected only when the watchdog expires. Vendor tools such as safety calculators compute this exactly, and the design must ensure $T_{SFRT}$ is shorter than the process safety time [Unverified exact formula, use the PI *PROFIsafe – Environment* and vendor documents].

A practical consequence is that F_WD_Time must be long enough to tolerate normal jitter and the maximum tolerated retries of the network (including MRP ring recovery if used), yet short enough to meet the process safety time.

---

### F-Parameters

F-Parameters configure the PROFIsafe relationship and are written to the F-Device during AR startup as part of the parameter record (the F-Parameter record). They are also folded into the CRC through a virtual mechanism, so a wrongly parameterized device is detected on the first message.

| F-Parameter | Meaning |
| --- | --- |
| `F_Source_Add` | PROFIsafe source address, identifies the F-Host (or the F-Host's PROFIsafe master instance) |
| `F_Dest_Add` | PROFIsafe destination address, identifies the F-Device. It must be unique across the safety domain and matches the address set at the device (via switch, display, or engineering tool). |
| `F_WD_Time` | Watchdog time in ms |
| `F_iPar_CRC` | CRC of the iParameters (individual device parameters) for the safe device parameterization |
| `F_Par_CRC` | CRC over the F-Parameters, calculated by the engineering tool, and checked by the device |
| `F_Prm_Flag1/2` | Flags such as CRC length (3-byte or 4-byte), sequence number length, SIL restrictions |
| `F_Block_ID`, `F_Par_Version` | Identify structure and version of the F-Parameter block |
| `F_SIL` | Maximum safety integrity level the device is allowed to be used for |
| `F_CRC_Length`, `F_CRC_Seed` | Selected CRC form |
| `F_Passivation` | Configuration of behavior on communication loss |

The device compares `F_Dest_Add` from the parameters with its locally set address. A mismatch produces a parameter error and the device stays in the safe state. This check prevents accidental connection of a device to the wrong F-Host or a device being swapped without the required address assignment.

---

### CRC and Consecutive Number Details

The CRC is computed with a generator polynomial chosen for the target Hamming distance. For PROFIsafe V2 a 24-bit CRC is used for short PDUs and a 32-bit CRC for long PDUs [Unverified for exact polynomial values, see IEC 61784-3-3]. The CRC input is not only the visible frame bytes, but the concatenation of:

$$CRC_2 = CRC\big(\text{F-Data} \parallel \text{Status/Control byte} \parallel \text{Consecutive Number}_{virtual} \parallel \text{F-Parameter values}\big)$$

Consequences:

- If sender and receiver disagree on the virtual counter value, the CRC check fails even though the visible frame is intact, so lost or replayed messages are exposed.
- If the sender and receiver disagree on any F-Parameter (for example a different `F_WD_Time` or a different `F_Dest_Add`), the CRC check fails. This detects misconfiguration and misaddressing without extra fields.
- The standard Ethernet CRC (FCS) is not relied on for safety, since it can be recalculated and repaired by network components.

---

### PROFINET Integration

#### GSDML Declaration

An F-Device's GSDML file marks the F-submodule with PROFIsafe-specific attributes and the F-Parameter record definition. Typical elements:

- A submodule with `PROFIsafeSupported="true"`
- A `ParameterRecordDataItem` for the F-Parameter record, with fixed fields hidden and calculated by the tool
- Additional records for iParameters (device-specific safety parameters)

The engineering tool uses this information to add the safety layer to the standard project and to make the F-Parameter dialog available.

#### Data Path in Cyclic IO

```mermaid
sequenceDiagram
    participant FP as F-Host safety program
    participant FS as F-Host PROFIsafe layer
    participant N as PROFINET IO (black channel)
    participant DS as F-Device PROFIsafe layer
    participant DA as F-Device safety application
    FP->>FS: Safe output data
    FS->>N: Safety PDU (data, control byte, consecutive nr, CRC2) in IO CR
    N->>DS: Frame delivered (or corrupted, delayed, lost)
    DS->>DS: Check CRC2, counter, watchdog, addresses
    DS->>DA: Valid safe data (else fail-safe values)
    DA->>DS: Safe input data
    DS->>N: Safety PDU (status byte, consecutive nr, CRC2)
    N->>FS: Frame delivered
    FS->>FP: Valid safe inputs (else fail-safe values)
```

The safety PDU is carried within normal cyclic IO frames. The IO update time and the PROFIsafe watchdog are independent parameters: the standard IO cycle only needs to be fast enough that PROFIsafe messages arrive well inside `F_WD_Time`, and a typical rule is to choose $F\_WD\_Time$ as a multiple of the effective safe-message cycle to tolerate a few lost or delayed frames [Unverified rule of thumb, tool-specific recommendations differ].

---

### Safe States and Passivation

When a communication error, watchdog expiration, or device fault occurs:

1. The affected side **passivates**: it replaces the received process values by **fail-safe values (FV)**, generally 0 for inputs seen by the safety program, and de-energizes outputs.
2. A diagnosis and a status flag are set (`Device_Fault`, `WD_timeout`, `CE_CRC`, and similar).
3. The F-Device stays passivated until the error is gone **and** an explicit **reintegration** takes place. Reintegration in the F-Host is usually triggered by an acknowledgment from the safety program (operator acknowledge) or, for less critical cases, automatically.
4. On reintegration, the counters and toggle handshake are re-synchronized, and the first valid PDU releases the fail-safe values.

The choice of automatic versus manual reintegration is part of the safety concept, because automatic restart of a dangerous machine after a communication interruption can itself be hazardous. The machine's risk assessment determines it.

---

### Engineering Workflow

```mermaid
flowchart TD
    A[Import GSDML of F-Device] --> B[Insert F-Device in project, assign to F-Host]
    B --> C[Set PROFIsafe destination address F_Dest_Add on device]
    C --> D[Configure F-Parameters: F_WD_Time, F_Source_Add, CRC options]
    D --> E[Parameterize iParameters: channel types, discrepancy, filters]
    E --> F[Program safety logic with certified safety function blocks]
    F --> G[Compile safety program, generate F-signature and CRCs]
    G --> H[Download to F-Host with safety password protection]
    H --> I[Acceptance test and validation of each safety function]
    I --> J[Document, sign off, lock configuration]
```

1. **Hardware configuration.** Insert the F-Device from the catalog. Standard PROFINET naming and IP assignment are the same as for any IO Device.
2. **Assign PROFIsafe address.** Set `F_Dest_Add` on the device (DIP switches, a display, or a tool that writes it and requires a physical action such as confirmation on the device, depending on vendor), and enter the identical value in the F-Parameters. Every address must be unique within the network and connected areas [Unverified scope rule details, follow the PROFIsafe installation guidelines].
3. **Set F-Parameters.** Choose `F_WD_Time` from the SFRT calculation.
4. **Safety program.** Write the safety logic in a restricted language using certified function blocks (emergency stop, guard door, two-hand control, muting, and so on).
5. **Compile and sign.** The tool produces a **collective signature** (a checksum) of the safety program and parameters. This signature is used to prove the program has not changed after validation.
6. **Access protection.** A safety password is typically required to change or download the safety program.
7. **Validation.** Test each safety function on the real machine, including wire-break, short circuit, cross-fault, and communication interruption cases. Record the results.
8. **Change management.** After any modification, the changed safety program must be re-validated, and the collective signature compared to the documented value.

Vendor terms differ (for example "F-CPU", "safety PLC", "safety task"), but the steps follow the same structure.

---

### Device Replacement and Address Handling

Because `F_Dest_Add` protects against misaddressing, device replacement needs a defined procedure:

- Standard PROFINET features (topology-based naming, "replace without programming device") can restore the **name of station and IP**.
- The **PROFIsafe address** typically must be set explicitly on the replacement device, as the address is an intentional protection against accidental swaps. Some devices offer switch-based or tool-based assignment with acknowledgment.
- Device parameters (iParameters) can often be re-downloaded automatically from the F-Host, and their checksum `F_iPar_CRC` verifies the device received the expected values.
- After the replacement, a functional test of the safety function is mandated by good practice and by many company procedures.

---

### Design Considerations

| Topic | Guidance |
| --- | --- |
| Network load | The safety PDU is small (a few bytes to about 123 bytes), so its bandwidth effect is minor. Load calculation follows standard PROFINET rules. |
| Update time | Choose an IO update time so that several PROFIsafe messages fit inside `F_WD_Time`. Fast, stable cycles reduce SFRT. |
| Jitter and delay | MRP recovery, switch queuing, and wireless links contribute delay. `F_WD_Time` must exceed the worst-case sum. |
| Network reliability | The black channel guarantees detection, not availability. A poor network causes frequent passivation and machine stops. Good cabling and EMC practice are still needed. |
| Mixed traffic | Standard and safety devices can share switches, VLANs, and segments. Keep the network within the netload classes of all devices. |
| Routing | Standard PROFIsafe over PROFINET IO is Layer 2 (within the IO domain). Routed or wide-area transport needs additional measures, and vendor-specific solutions exist [Unverified, verify product support]. |
| Cybersecurity | Safety and security are separate. PROFIsafe detects accidental faults and many manipulations but is not a security mechanism. Apply segmentation, access control, and the PROFINET security concepts. |
| Cabling | No special cable is required for PROFIsafe. |
| Address uniqueness | Duplicate PROFIsafe addresses in a network must be avoided by design and by documented address plans. |
| Firmware and versions | Match PROFIsafe profile version support between F-Host and F-Device (V1 vs. V2). Check compatibility tables from the vendors. |

---

### Related Safety Mechanisms in the Device

PROFIsafe covers communication. The device itself must also handle:

- **Channel-level diagnostics** such as wire break, short circuit, discrepancy time between redundant inputs, and test pulses.
- **Two-channel evaluation** and cross-monitoring inside the F-Device.
- **Safe outputs** with tested switching elements (for example, dual-channel semiconductor outputs with cyclic tests).
- **Safe state definition per channel**, for instance output de-energized.
- **Reporting** through PROFINET diagnosis alarms (channel diagnosis) in addition to PROFIsafe status bits.

---

### Common Problems and Troubleshooting

| Symptom | Likely cause | Resolution |
| --- | --- | --- |
| F-Device stays passivated after start | F-Parameter mismatch, wrong `F_Dest_Add`, or missing reintegration acknowledgment | Compare device address to project, recompile and download, acknowledge reintegration |
| Sporadic passivation with `WD_timeout` | `F_WD_Time` too short, network jitter, or MRP recovery longer than the watchdog | Increase `F_WD_Time` within the safety time budget, improve the network, shorten the IO cycle |
| `CE_CRC` communication error | Corrupted or inconsistent PDU, version mismatch (V1 vs. V2), or duplicated address | Check cabling, PROFIsafe version, and address uniqueness |
| Program download refused | Wrong safety password, or signature and version mismatch | Verify credentials and tool/firmware versions |
| Replaced device does not participate | PROFIsafe address not set on replacement | Set `F_Dest_Add` per procedure and confirm |
| Safety signature differs from documentation | Unintended change in the safety program or parameters | Investigate, restore the validated version, or re-validate |
| Machine restarts unexpectedly after communication recovery | Automatic reintegration configured | Review risk assessment and set manual acknowledgment if required |

Diagnostics can be read from the safety program (status bits and diagnostic function blocks), from the controller's diagnostic buffer, and from Wireshark captures, where a PROFIsafe dissector may be available (the safety PDU otherwise appears as opaque IO data) [Unverified dissector availability per Wireshark version].

---

### Illustrative Pseudocode of the Receiver Check

The following is a **conceptual** sketch for understanding the mechanism, not a certified implementation. Real PROFIsafe stacks are developed under IEC 61508 with certified tools and cannot be replaced by application code.

```python
# Conceptual illustration only. Not safe for production use.
def receive_safety_pdu(pdu, state, params):
    # 1. Authenticity and parameter consistency: F-Parameters enter the CRC
    expected_crc = crc2(pdu.data, pdu.status_ctrl, state.virtual_counter_expected, params)
    if pdu.crc2 != expected_crc:
        state.error = "CE_CRC"
        return passivate(state)

    # 2. Sequence check
    if pdu.consecutive_low_bits != state.virtual_counter_expected & MASK:
        state.error = "CE_SEQ"
        return passivate(state)

    # 3. Toggle handshake (freshness)
    if pdu.toggle == state.last_toggle:
        return keep_waiting(state)          # repeated message, watchdog keeps running

    # 4. Accept data and restart watchdog
    state.last_toggle = pdu.toggle
    state.virtual_counter_expected += 1
    state.watchdog.restart(params.f_wd_time)
    return pdu.data

def on_watchdog_expired(state):
    state.error = "WD_timeout"
    return passivate(state)

def passivate(state):
    state.outputs = FAIL_SAFE_VALUES        # e.g. all zero
    state.require_reintegration = True
    return FAIL_SAFE_VALUES
```

The sketch shows the ordering of checks and why a mismatch in counter, parameters, or timing all lead to the same safe response.

---

### Certification and Compliance

- **Product level**: F-Devices and F-Host communication components are assessed by an accredited body (for example TÜV) against IEC 61508 and the PROFIsafe specification, and additionally tested by PI test labs for PROFIsafe conformity.
- **System level**: the machine builder or integrator remains responsible for the complete safety function, risk assessment (ISO 12100), calculations (PL or SIL), validation, and documentation.
- **Modification control**: use of certified function blocks, unchanged firmware versions, and documented parameter sets is part of the safety case.
- **Statements in this reference** are general educational descriptions, and actual projects must follow the applicable standards, the current PROFIsafe specification, and the manufacturers' safety manuals. Behavior and parameter names vary by profile version and vendor.

---

### Conclusion

PROFIsafe adds a certified safety layer to PROFINET IO using the black channel approach. The end devices protect the safety data with a virtual consecutive number, toggle handshake, watchdog, unique addressing, and a CRC that also covers the F-Parameters, so that any transmission fault leads to passivation and the safe state. Because the safety mechanism lives in the end nodes, standard and safety communication share the same cabling and network infrastructure. A dependable installation still requires careful choice of `F_WD_Time` against the safety function response time, unique PROFIsafe addresses, controlled reintegration behavior, disciplined change management, and full validation of each safety function.

**Related Topics**

- Safety Function Response Time (SFRT) Calculation
- PROFIsafe F-Parameters and iParameters Reference
- IEC 61508, ISO 13849-1 and IEC 62061 for Machine Safety
- Black Channel Principle and Residual Error Probability
- PROFIsafe Versions V1 and V2 (CRC and Counter Differences)
- PROFIdrive Safety (Safe Motion) over PROFIsafe
- Safety Program Validation and Acceptance Testing
- PROFINET Diagnosis and Alarms for Fail-Safe Devices
- Media Redundancy Protocol (MRP) Recovery Times and Watchdog Interaction
- PROFINET Security Classes and Safety/Security Interplay