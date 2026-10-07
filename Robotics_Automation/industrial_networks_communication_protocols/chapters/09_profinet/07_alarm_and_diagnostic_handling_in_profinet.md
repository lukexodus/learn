## Alarm and Diagnostic Handling


### Overview

PROFINET IO reports abnormal conditions through two complementary mechanisms: **alarms**, which are event-driven notifications pushed from an IO-Device to its IO-Controller, and **diagnosis**, which is the stored state of faults that can be read on demand. Alarms tell the controller that something changed. Diagnosis records describe what is wrong and where. Both are addressed with the same tuple used across the device model: **API, Slot, Subslot**, plus a **Channel** number where applicable. The mechanisms are defined in IEC 61158 and IEC 61784-2 (CPF 3) and maintained by PROFIBUS & PROFINET International (PI).

**Key Points**

- Alarms travel over the **Alarm CR**, a Layer 2 channel (Ethertype `0x8892`) with its own acknowledgement and retransmission protocol, since Layer 2 delivery is not guaranteed.
- Diagnosis is attached to the object that has the fault: channel, submodule, module, or device.
- Alarm frames carry a small header and a limited payload. Detailed information is read afterwards through acyclic **Read Record** services over DCE/RPC.
- Every alarm requires an **application-level acknowledgement** from the controller, in addition to the transport-level acknowledgement.
- Cyclic data quality is signalled separately through **IOPS/IOCS** and the **Data Status** byte, and it complements alarms.

### Diagnostic Information Layers

| Mechanism | Scope | Transport | Typical use |
| --- | --- | --- | --- |
| **IOPS / IOCS** | Per submodule, every cycle | Cyclic RT frame | Fast validity indication of IO data (GOOD/BAD) |
| **Data Status byte** | Per IO CR, every cycle | Cyclic RT frame | Provider state (RUN/STOP), data valid, station problem indicator |
| **Alarms** | Event-driven | Alarm CR (acyclic RT) | Notification of appearing or disappearing faults, plug/pull, process events |
| **Diagnosis records** | Stored state, read on demand | DCE/RPC Read Record | Detailed fault description per channel, submodule, or device |
| **I&M and other records** | Static data | DCE/RPC Read Record | Identification and maintenance information |
| **Network diagnostics (LLDP, SNMP)** | Ports and topology | LLDP, SNMP | Link state, neighbour data, port statistics |

```mermaid
flowchart TD
    A[Fault detected on channel] --> B[IOPS turns BAD if data is unusable]
    A --> C[Device stores diagnosis entry]
    C --> D[Device sends Diagnosis Alarm via Alarm CR]
    D --> E[Controller ACKs at transport level]
    E --> F[Controller reads diagnosis record via RPC]
    F --> G[Controller runs OB or program logic]
    G --> H[Controller sends application ACK]
```

### Alarm Types

| Alarm type | Trigger | Typical effect |
| --- | --- | --- |
| **Diagnosis** | A channel or submodule fault appears or disappears | Controller reads diagnosis and reacts |
| **Process** | An application event, such as a limit exceeded or an edge on an input | Triggers a process interrupt in the controller program |
| **Pull** | A submodule is removed | Submodule data becomes invalid, IOPS turns BAD |
| **Plug** | A submodule is inserted | Controller re-parameterises the submodule |
| **Plug Wrong Submodule** | A submodule of a different type than expected is inserted | Fault is reported, and no parameterisation is done |
| **Return of Submodule** | A pulled or faulted submodule recovers | Controller re-parameterises and resumes data exchange |
| **Status** | A device or submodule status changes (for example operating mode) | Informational |
| **Update** | A parameter or configuration change in the device | Controller may re-read the changed data |
| **Redundancy** | Change in redundancy state | Used in system redundancy |
| **Upload and Retrieval, iParameter, and others** | Specific services and profile-related events | Profile or feature dependent |
| **Manufacturer specific and profile-specific** | Reserved ranges | Defined by vendor or profile |

[Unverified] The complete list, numeric alarm type codes, and names vary between specification editions. Use the current PI specification and the device GSDML file for exact values.

### Alarm Priorities and the Alarm CR

Each Application Relationship contains one **Alarm CR**, which carries two logical priorities:

| Priority | Use |
| --- | --- |
| **High** | Time-critical alarms such as diagnosis, plug, and pull |
| **Low** | Less critical notifications |

Alarm frames use Ethertype `0x8892` with dedicated Frame IDs and typically the VLAN priority configured in the AlarmCRBlockReq [Unverified] default priority values may differ between implementations.

Parameters negotiated in the Connect request (AlarmCRBlockReq) include:

| Parameter | Meaning |
| --- | --- |
| **RTATimeoutFactor** | Base for the acknowledgement timeout, in units of 100 ms |
| **RTARetries** | Number of retransmissions before the alarm relationship is considered failed |
| **MaxAlarmDataLength** | Maximum alarm payload size |
| **VLAN and priority settings** | Tagging of alarm frames |

The acknowledgement timeout is:

$$T_{RTA} = \text{RTATimeoutFactor} \cdot 100\ ms$$

**Example:** $\text{RTATimeoutFactor} = 1$ and $\text{RTARetries} = 3$ give a first timeout of $100\ ms$. After three unsuccessful retransmissions, the total wait before the failure is declared is approximately:

$$T_{fail} \approx (1 + 3) \cdot 100\ ms = 400\ ms$$

[Inference] Actual behaviour depends on the implementation, and the alarm CR failure typically leads to an AR abort.

### Alarm Transport Protocol (ALPMI and ALPMR)

The alarm protocol machines provide reliable delivery over Layer 2.

| Machine | Role |
| --- | --- |
| **ALPMI (Alarm Protocol Machine Initiator)** | Sends alarm notifications and handles retransmission |
| **ALPMR (Alarm Protocol Machine Responder)** | Receives notifications and returns transport acknowledgements |

Both use **sequence numbers** (Send Sequence Number and Ack Sequence Number) in the alarm header to detect loss and duplicates. Each direction operates a small window, so only a limited number of alarms may be outstanding at once.

#### Alarm Notification Content

An alarm notification header carries:

| Field | Meaning |
| --- | --- |
| **Alarm Type** | Which kind of alarm it is |
| **API, Slot, Subslot** | Which submodule the alarm concerns |
| **Module and Submodule Ident Number** | Type identification of the affected objects |
| **Alarm Specifier** | Sequence number, and flags for channel diagnosis, manufacturer diagnosis, submodule diagnosis, and AR diagnosis states |
| **Alarm Payload (optional)** | User structure or diagnosis data, such as channel diagnosis data |

The **Alarm Specifier** contains a sequence number and bit flags that show whether the submodule still has diagnosis entries after this event. This lets the controller know if the fault is the last one to disappear.

### Alarm Sequence

```mermaid
sequenceDiagram
    participant D as IO-Device (ALPMI)
    participant C as IO-Controller (ALPMR)
    D->>C: Alarm Notification (type, API/slot/subslot, specifier, payload)
    C-->>D: Transport ACK (RTA ACK)
    C->>D: Read Record (diagnosis index) via DCE/RPC
    D-->>C: Diagnosis data
    C->>C: Execute diagnosis handler in user program
    C->>D: Alarm ACK (application level)
    D-->>C: Transport ACK
    Note over D: Next alarm of same priority may now be sent
```

**Key Points**

- The device sends the next alarm of a given priority only after the previous one was acknowledged at the application level.
- If the controller never sends the application acknowledgement, alarm delivery stalls. Controller programs must therefore complete their alarm handler.
- Alarms that arrive while the AR is not yet established are not delivered. Instead, the current diagnosis state is available after connection through the diagnosis records.

### Diagnosis Data

#### Diagnosis Levels

| Level | Content |
| --- | --- |
| **Channel diagnosis** | A fault on a specific channel: channel number, direction, data type, and error type |
| **Extended channel diagnosis** | Adds an extended error type and an additional value, standardised or vendor-specific |
| **Qualified channel diagnosis** | Adds a **qualifier** that classifies severity |
| **Manufacturer-specific diagnosis** | Free-format data defined by the vendor |
| **Submodule and module state** | State fields that show whether a submodule is present, correct, wrong, or substitute |

#### Channel Diagnosis Structure

| Field | Size | Meaning |
| --- | --- | --- |
| **Channel Number** | 16 bit | The channel affected, or `0x8000` for the submodule as a whole |
| **Channel Properties** | 16 bit | Contains type, accumulative flag, maintenance status, specifier, and direction |
| **Channel Error Type** | 16 bit | Standardised error code |

**Channel Properties contents**

| Component | Meaning |
| --- | --- |
| **Type** | Data width of the channel (for example bit, 2 bit, byte, word) |
| **Accumulative** | Set if the entry summarises several channels |
| **Maintenance** | Severity: fault, maintenance required, maintenance demanded, or normal [Unverified] naming and bit positions vary between editions |
| **Specifier** | Diagnosis appears, disappears, or disappears while other diagnoses remain |
| **Direction** | Input, output, or bidirectional |

#### Standardised Channel Error Types (examples)

| Code | Meaning |
| --- | --- |
| `0x0001` | Short circuit |
| `0x0002` | Undervoltage |
| `0x0003` | Overvoltage |
| `0x0004` | Overload |
| `0x0005` | Overtemperature |
| `0x0006` | Wire break |
| `0x0007` | Upper limit value exceeded |
| `0x0008` | Lower limit value exceeded |
| `0x0009` | Error (generic) |
| `0x8000` to `0x8FFF` | Manufacturer specific |

[Unverified] Codes above are commonly cited values. Confirm exact assignments in the specification, since some ranges are reserved for profiles.

### Reading Diagnosis: Record Index Ranges

Diagnosis is read through Read Record requests, addressed by API, slot, subslot, and index.

| Index | Scope | Content |
| --- | --- | --- |
| `0x800A` | Subslot | Diagnosis: channel, extended channel, and qualified channel entries [Unverified] |
| `0x800B` | Subslot | Diagnosis: all (including manufacturer specific) [Unverified] |
| `0xC00A` | Slot | Diagnosis for all submodules of the slot [Unverified] |
| `0xE00A` | API | Diagnosis for all slots of the API [Unverified] |
| `0xF00A` | Device | Diagnosis for the whole device [Unverified] |
| `0xF80C` | Device | Diagnosis for the device including subslots [Unverified] |

[Unverified] Index values above are given from commonly documented conventions. Verify them against the specification edition in use, and against the device documentation.

**Example: reading device-wide diagnosis (conceptual)**

```python
# Conceptual illustration only. Not tied to a specific library.
def read_device_diagnosis(rpc, api=0, slot=0, subslot=1):
    data = rpc.read_record(api=api, slot=slot, subslot=subslot, index=0xF00A)
    return parse_diagnosis_blocks(data)

for entry in read_device_diagnosis(rpc):
    print(entry)
```

**Output (illustrative)**

```plaintext
API 0, Slot 2, Subslot 1, Channel 3: Wire break, Direction: input, Severity: fault, Specifier: appears
API 0, Slot 4, Subslot 1, Channel 0x8000: Overtemperature, Severity: maintenance required, Specifier: appears
```

### Diagnosis Appearing and Disappearing

Each diagnosis entry has a lifecycle:

```mermaid
stateDiagram-v2
    [*] --> Normal
    Normal --> Faulty: Fault appears (alarm sent, entry stored)
    Faulty --> Faulty: Another fault appears on same submodule
    Faulty --> Faulty: One fault disappears, others remain
    Faulty --> Normal: Last fault disappears (alarm sent, entry removed)
```

The alarm specifier distinguishes:

| Specifier | Meaning |
| --- | --- |
| **Appears** | A new diagnosis entry was added |
| **Disappears** | An entry was removed and no diagnoses remain in the submodule |
| **Disappears and other remain** | An entry was removed, but other diagnoses are still active |

Controllers should keep a table of active diagnoses per submodule, updated on each alarm and re-synchronised by reading the diagnosis record after every connection establishment.

### Process Alarms

Process alarms report application events such as a threshold crossing, and they are not faults.

- The alarm payload carries **user structure identifier** and vendor or profile-defined data, such as the triggering channel and value.
- The controller maps the alarm to a process interrupt organisation block or task (depending on controller vendor) and executes the user program.
- Because the device holds the next alarm until the previous one is acknowledged, the handler duration limits the achievable event rate.

### Plug and Pull Handling

```mermaid
sequenceDiagram
    participant D as IO-Device
    participant C as IO-Controller
    D->>C: Pull Alarm (slot 3, subslot 1)
    C->>C: Mark submodule data invalid, run pull handler
    C-->>D: Alarm ACK
    Note over D,C: IOPS for slot 3 data is BAD
    D->>C: Plug Alarm (slot 3, subslot 1)
    C-->>D: Alarm ACK
    C->>D: Write parameter records (slot 3)
    C->>D: Control Parameter End (slot 3)
    D->>C: Control Application Ready (slot 3)
    Note over D,C: IOPS for slot 3 data becomes GOOD
```

After a plug or a return-of-submodule alarm, the submodule is not usable until the controller completes the parameterisation sequence (Write records, Parameter End, Application Ready).

### Module Diff Block and Connection Diagnostics

During connection establishment, the device compares the expected configuration to its real configuration and returns a **Module Diff Block** in the Connect response.

| Submodule state | Meaning |
| --- | --- |
| **OK** | Expected and real match |
| **Substitute** | A compatible submodule is used |
| **Wrong** | A submodule of a different type is plugged |
| **No submodule** | Nothing is plugged at that position |

The controller raises diagnosis events for any state other than OK. These conditions are visible in engineering tools as configuration mismatches, and they are among the most frequent causes of an unsuccessful startup.

### Application Relationship Diagnosis

Besides module-level diagnosis, the AR can be aborted with an **ARBlock error code**, and the controller reports the cause as a PNIO error status: `ErrorCode`, `ErrorDecode`, `ErrorCode1`, and `ErrorCode2`.

| Field | Content |
| --- | --- |
| **ErrorCode** | Class of the error, for example PNIO (`0x81`) or connect-related codes |
| **ErrorDecode** | Which decoding table applies |
| **ErrorCode1** | Error class, for example application, RPC, or Connect phase (values such as `0x40` to `0x4F` for specific reasons) |
| **ErrorCode2** | Detailed reason within the class |

[Unverified] Exact values must be decoded with the specification tables or the engineering tool, since they vary by service and phase.

Typical AR failure causes include configuration mismatch, watchdog (data hold) expiration, alarm CR failure, and controller-initiated release.

### Diagnosis in the Controller Program

Controller behaviour on alarms is defined by the vendor, and typical patterns are:

| Pattern | Description |
| --- | --- |
| **Alarm handler** | A dedicated task or block executes on each diagnosis, process, plug, or pull alarm, and it receives address and alarm data |
| **Device failure handler** | Executes when an AR aborts or is established, and it typically has a fault-mode option for CPU behaviour (continue or stop) |
| **Diagnosis record request** | The program or the runtime reads diagnosis records to build the current fault state |
| **Cyclic supervision** | The program checks IOPS, provider state, and module state each cycle |

**Key Points**

- If a mandatory handler is not present, some controllers stop the CPU or raise a system fault. Follow the vendor guidance.
- Programs should verify IOPS before using input data, especially after plug and pull events.
- Alarm handlers should be short, to avoid delaying the acknowledgement and blocking further alarms.

### Network Diagnostics

The infrastructure has its own diagnostic mechanisms, complementary to device diagnosis.

| Mechanism | Function |
| --- | --- |
| **LLDP** | Provides neighbour identity and port information, used to compare the real topology with the engineered one |
| **SNMP** | Exposes port state, counters (errors, discards, traffic), and system data, through standard MIBs and the LLDP MIB |
| **Port submodule data** | Link state, speed, duplex, and peer information, available through records and alarms |
| **Diagnosis for topology mismatch** | Alarms or diagnosis entries when peers differ from engineering data |
| **Media redundancy state** | Ring open or closed information (MRP) |
| **Synchronisation state** | PTCP status for IRT systems |

Conformance Class B and above requires SNMP and LLDP support, which is why network diagnostics are more complete in those classes.

### Maintenance Information

PROFINET provides a maintenance model inside diagnosis, using severity levels that let a device flag a deteriorating condition before it becomes a failure.

| Severity | Meaning |
| --- | --- |
| **Fault** | Function impaired, immediate action required |
| **Maintenance required** | Function still available, service should be planned |
| **Maintenance demanded** | Wear or ageing limit reached, service is urgent |
| **Advisory** | Information only |

[Unverified] Names and encoding of severity levels differ between editions and profile definitions.

Maintenance-oriented diagnosis feeds asset management systems, which can generate work orders or display the health state of a plant.

### Worked Example: Wire Break on an Analog Input

**Scenario:** A 4-channel analog input in slot 3 of an IO-Device loses the sensor connection on channel 2.

1. The device detects the wire break, marks channel 2 data with a substitute or invalid value, and stores a channel diagnosis entry: channel 2, direction input, error type wire break, severity fault.
2. The device sends a **Diagnosis Alarm** (specifier: appears) for API 0, slot 3, subslot 1 through the Alarm CR.
3. The controller returns a transport acknowledgement and triggers its alarm handler.
4. The handler reads the diagnosis record for the subslot and updates the fault table.
5. The program sets a plant alarm, applies a substitute value to the process logic, and completes the handler. The controller sends the application acknowledgement.
6. The technician repairs the wiring. The device removes the entry and sends a Diagnosis Alarm (specifier: disappears). The controller reads the record, clears the fault, and normal operation resumes.

**Timeline**

```plaintext
t0   Wire break detected on channel 2
t0   Diagnosis entry stored, IOPS may remain GOOD if data is substituted (device dependent)
t0+  Alarm sent, transport ACK, controller reads diagnosis
t1   Application ACK sent, next alarm can be transmitted
t2   Wire repaired, entry removed, "disappears" alarm sent
```

[Inference] Whether IOPS turns BAD on a wire break depends on the device design, and a device may keep IOPS GOOD and signal the fault only through diagnosis.

### Troubleshooting Alarm and Diagnosis Problems

| Symptom | Probable cause | Action |
| --- | --- | --- |
| No alarms reach the controller | Alarm CR not established, VLAN or priority handling by switches, firewall filtering Ethertype `0x8892` | Check AR state, switch configuration, and traffic capture |
| Alarms stop after the first one | Application acknowledgement not sent by the controller program | Ensure the alarm handler completes, and check for handler errors |
| AR aborts with alarm-related error | Alarm CR retransmissions exhausted (network loss) | Check network quality, and increase RTATimeoutFactor or RTARetries if justified |
| Stale diagnosis in controller | Disappearing alarm missed or not processed | Read diagnosis records after every connection and periodically, or on demand |
| Module state "Wrong" or "No submodule" after start | Ident number mismatch or missing hardware | Compare configuration with real hardware and GSDML version |
| Repeated diagnosis toggling | Marginal signal or wiring, EMC disturbance | Inspect the field wiring and shielding, and consider filtering options |
| Diagnosis visible in tool but not in program | Handler not configured for that alarm type | Add the handler, or read diagnosis records in the program |
| Different tools show different alarm texts | Texts come from GSDML (error type text lists) or tool-specific libraries | Use the GSDML from the correct firmware version |

**Tools**

- **Wireshark** with the PROFINET dissector (filters such as `pn_rt` and `pn_io`) shows alarm frames, acknowledgements, and record reads.
- **Engineering tool diagnostics** show module states, diagnosis buffers, and AR error codes.
- **Device web servers, LEDs, and SNMP** give local device and port state.

**Behaviour may vary** by device firmware, controller platform, and specification edition. Consult the device manual, GSDML file, and PI documents.

### Common Pitfalls

- **Treating alarms as the only source of truth:** an alarm can be lost when the AR is down. Read diagnosis records after connection establishment.
- **Blocking alarm handlers:** long processing delays the application acknowledgement and stalls further alarms.
- **Ignoring IOPS:** using input data without checking provider status after a pull or fault.
- **Missing handlers:** leaving alarm blocks unimplemented on controllers that stop on unhandled alarms.
- **Assuming standard error text:** channel error types outside the standard range are vendor specific and need the GSDML text list.
- **Overlooking maintenance severities:** treating maintenance alarms as faults, or ignoring them entirely.
- **Too aggressive alarm timeouts:** low retry values abort the AR on brief network disturbances.

### Conclusion

PROFINET diagnostics combine fast cyclic indicators (IOPS, IOCS, Data Status), reliable event-driven alarms carried on the Alarm CR with two-level acknowledgement, and structured diagnosis records that describe faults by API, slot, subslot, and channel. Alarms notify, records explain, and controller programs are expected to keep an accurate fault table by processing both. Network-level diagnostics through LLDP and SNMP, plus maintenance severities, extend the model from immediate fault handling to preventive maintenance.

**Related Topics**

- DCE/RPC Read Record and Write Record services
- IOPS, IOCS, and Data Status handling in controller programs
- Alarm CR parameters and ALPMI/ALPMR state machines
- Channel error types and GSDML text lists
- Module Diff Block and configuration mismatch analysis
- LLDP and SNMP for network diagnostics
- Maintenance and asset management with PROFINET diagnosis
- Wireshark analysis of PROFINET alarms
- PROFIsafe diagnostics and safety-related alarm handling