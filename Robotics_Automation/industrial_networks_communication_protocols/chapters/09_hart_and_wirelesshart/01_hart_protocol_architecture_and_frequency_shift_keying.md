## HART Protocol Architecture and Frequency Shift Keying

### Overview

Highway Addressable Remote Transducer (HART) is a hybrid analog/digital communication protocol designed to overlay digital data onto the existing 4-20 mA analog signal wiring already standard in process instrumentation. Rather than replacing the analog current loop, HART superimposes a low-amplitude digital signal on top of it using Frequency Shift Keying (FSK), allowing a single pair of wires to simultaneously carry a continuous analog process variable and bidirectional digital data such as configuration parameters, diagnostics, and secondary measurements. This backward-compatible design is HART's defining architectural characteristic and the reason for its enduring presence in brownfield process plants alongside newer fully digital fieldbuses.

### Physical Layer: FSK Over the 4-20 mA Loop

HART implements FSK per the Bell 202 standard, encoding digital bits as two discrete frequencies superimposed on the analog current signal:

| Bit Value | Frequency |
| --- | --- |
| Logic 1 | 1200 Hz |
| Logic 0 | 2200 Hz |

```mermaid
flowchart LR
    A["4-20 mA Analog Process Signal<br/>(DC, slowly varying)"] --> C["Combined Loop Signal"]
    B["HART FSK Digital Signal<br/>(1200 Hz = '1', 2200 Hz = '0')<br/>Superimposed AC component"] --> C
    C --> D["Twisted Pair Wiring<br/>(same wires as analog loop)"]
```

Because the FSK signal is an AC waveform averaging to zero over each bit period, it does not shift the DC average of the 4-20 mA loop current, meaning the analog process variable reading remains completely unaffected by the digital communication riding on top of it. This is the core technical property that allows HART to be retrofitted onto existing 4-20 mA analog infrastructure without modifying the analog signal's meaning or requiring separate wiring.

### Communication Modes

HART supports two distinct wiring/communication configurations:

| Mode | Analog Signal | Digital Communication | Typical Use |
| --- | --- | --- | --- |
| Point-to-Point | Active 4-20 mA continuous analog signal | Available alongside analog | Single device per loop; analog signal remains the primary process variable, digital data supplements it |
| Multidrop | Fixed at 4 mA (not used for process data) | Only communication method; up to 15 devices per loop (poll addresses 0-15) | Multiple devices sharing one wire pair; all process data conveyed digitally |

In Multidrop mode, since the analog signal carries no process information, every device on the loop is assigned a unique poll address, and the current loop is not read for its DC value — process data for all devices is obtained purely through digital HART commands.

### Master/Slave Communication Model

HART uses a master/slave polling architecture with support for up to two masters simultaneously:

| Master Type | Typical Device | Role |
| --- | --- | --- |
| Primary Master | Control system / DCS / PLC | Regular, cyclic polling for process data |
| Secondary Master | Handheld communicator, configuration laptop | Occasional access for configuration, diagnostics, calibration |

```mermaid
sequenceDiagram
    participant PM as Primary Master (DCS)
    participant Field as Field Device (Slave)
    participant SM as Secondary Master (Handheld)
    PM->>Field: Command (e.g., Read Process Variable)
    Field-->>PM: Response (data + status byte)
    Note over PM,Field: Cyclic polling continues at scan-defined interval
    SM->>Field: Command (e.g., Read Configuration Parameters)
    Field-->>SM: Response
    Note over SM,Field: Secondary master access is occasional, does not disrupt primary polling cadence
```

Because both masters share the same physical wire pair, the HART specification defines collision-avoidance rules ensuring the secondary master does not transmit while the primary master's poll/response cycle is in progress. [Inference: exact timing/arbitration rules between simultaneous primary and secondary master access are defined in the HART physical layer specification and depend on the specific command timing parameters configured on the network; conflicts are generally rare in practice given typical handheld-communicator usage patterns.]

### HART Frame Structure

A HART message frame consists of a preamble followed by a structured byte sequence:

| Field | Size | Purpose |
| --- | --- | --- |
| Preamble | 5-20 bytes (0xFF) | Synchronizes receiver's carrier detection and bit timing |
| Start Delimiter | 1 byte | Identifies frame type (short/long address, master/slave) |
| Address | 1 or 5 bytes | Short frame (polling address only) or long frame (unique 38-bit device identifier) |
| Command | 1 byte | HART Command number being invoked |
| Byte Count | 1 byte | Number of data bytes following |
| Data | 0-255 bytes | Command-specific parameters or response data |
| Checksum | 1 byte | XOR-based checksum for error detection |

### HART Command Structure

HART organizes its command set into standardized tiers, ensuring baseline interoperability while allowing vendor-specific extension:

| Command Class | Range | Purpose |
| --- | --- | --- |
| Universal Commands | 0-30 | Supported by every HART device regardless of vendor (e.g., Read Manufacturer ID, Read Primary Variable) |
| Common Practice Commands | 32-121 | Standardized commands for common but not universal functions (e.g., Read/Write Range Values, Self-Test) |
| Device-Specific Commands | 128-253 | Vendor-defined commands for functionality unique to a particular device model |

This tiered structure mirrors the general fieldbus design pattern of separating universally interoperable baseline functionality from device-class-specific and vendor-specific extensions, conceptually similar in intent to CANopen's separation of the Communication Profile Area from Manufacturer-Specific and Standardized Device Profile Object Dictionary ranges, though HART organizes this separation by command number rather than by a memory-mapped object index.

### The 38-Bit Unique Device Identifier

Each HART device possesses a unique, permanently assigned 38-bit identifier combining its manufacturer ID, device type, and device ID, used in Long Frame addressing (particularly for Multidrop mode and for HART's "Burst Mode" continuous transmission). This identifier ensures a device can be uniquely addressed on a multidrop network independent of its poll address, which may be reconfigured during commissioning.

### Burst Mode

HART supports an optional **Burst Mode**, in which a field device, once configured, continuously transmits a specified response message at regular intervals without waiting for a fresh poll from the master — reducing polling overhead for applications requiring frequent, low-latency updates from a single device. Burst Mode is only practical in Point-to-Point configurations or carefully managed Multidrop setups, since continuous unsolicited transmission from multiple devices would create bus contention on a shared multidrop loop. [Inference: specific Burst Mode timing configurability and multidrop compatibility rules vary by HART revision; consult the current HART7 specification for exact constraints.]

### HART Revisions and Backward Compatibility

| Revision | Notable Additions |
| --- | --- |
| HART 5 | Original widely deployed revision; basic Universal/Common Practice/Device-Specific command structure |
| HART 6 | Added flexible/dynamic variable mapping, improved batching commands |
| HART 7 | Added WirelessHART wireless mesh networking support, additional diagnostic and burst message types |

HART revisions maintain backward compatibility at the wired physical/command layer, meaning a HART 5 host system can generally still communicate basic Universal Commands with a HART 7 device, even though newer device-specific or wireless-specific capabilities require a HART 7-aware host to access fully. [Inference: the degree of practical backward compatibility for advanced features depends on specific host system and device implementation, and should be verified against vendor documentation for mixed-revision deployments.]

**Key Points**

- HART's FSK signal is a zero-average AC waveform, allowing digital communication to coexist with an unaffected 4-20 mA analog signal on the same wire pair.
- Point-to-Point mode preserves the analog signal as the primary process variable; Multidrop mode abandons analog signaling entirely in favor of purely digital polling of up to 15 devices.
- The Universal/Common Practice/Device-Specific command tiering guarantees baseline interoperability while accommodating vendor-specific functionality.
- Burst Mode trades polling overhead for continuous unsolicited transmission, practical primarily in single-device loop configurations.

### Related Topics

- WirelessHART Mesh Network Architecture and Security
- HART Command Structure and Device Description Language (DDL)
- 4-20 mA Analog Current Loop Fundamentals
- HART Multidrop Network Configuration
- HART Universal Commands Reference
- Comparison of HART, Foundation Fieldbus, and Profibus PA