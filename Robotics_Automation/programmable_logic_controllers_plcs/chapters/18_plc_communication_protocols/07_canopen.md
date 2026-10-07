## CANopen

<syllabot_broad_topic/>

### Overview

**CANopen** is a higher-layer (OSI Layer 7) communication protocol and device profile specification built on top of the **Controller Area Network (CAN)**, standardized by CAN in Automation (CiA) as CiA 301 (application layer and communication profile) and adopted as EN 50325-4. CAN itself (ISO 11898) defines only the physical and data link layers: CAN CAN frames of up to 8 data bytes with priority-based, non-destructive bitwise arbitration. CANopen adds standardized addressing, a device model (the Object Dictionary), data exchange mechanisms (PDO, SDO), network management (NMT), synchronization, time stamping, error signaling, and device profiles.

CANopen is widely used in PLC-connected motion control, drives, encoders, I/O modules, mobile machinery, medical devices, and embedded systems, where it offers deterministic, low-cost, robust communication with strong interoperability between vendors.

**Key Points**

- CANopen is a CAN-based application layer with a standardized **Object Dictionary (OD)**.
- **PDO (Process Data Objects)** carry real-time process data; **SDO (Service Data Objects)** access the OD for configuration.
- **NMT (Network Management)** controls device states; **SYNC**, **EMCY**, **Heartbeat**, and **TIME** services support coordination and supervision.
- Node IDs range from 1 to 127; the default CAN identifier assignment is the **predefined connection set**.
- Device behavior is defined by profiles such as CiA 401 (I/O), CiA 402 (drives and motion), and CiA 406 (encoders).
- Devices are described by **EDS/DCF** files.

### CAN Foundation

CANopen inherits these properties from CAN.

| Property | Description |
| --- | --- |
| Medium | Differential pair (CAN_H, CAN_L), typically shielded twisted pair, optional ground |
| Topology | Linear bus with short stubs, terminated at both ends with 120 Ω |
| Bit rates | 10 kbit/s to 1 Mbit/s (classical CAN) |
| Frame payload | 0–8 bytes (classical CAN) |
| Arbitration | CSMA/CR (bitwise, lower identifier wins) |
| Error handling | CRC, ACK, bit stuffing, error frames, automatic retransmission, fault confinement (error-active, error-passive, bus-off) |

**Standard bit rates and maximum bus lengths (CiA recommendation, typical):**

| Bit Rate | Max Bus Length |
| --- | --- |
| 1 Mbit/s | 25 m |
| 800 kbit/s | 50 m |
| 500 kbit/s | 100 m |
| 250 kbit/s | 250 m |
| 125 kbit/s | 500 m |
| 50 kbit/s | 1000 m |
| 20 kbit/s | 2500 m |
| 10 kbit/s | 5000 m |

Actual limits depend on cable, transceivers, stub lengths, and propagation delay. Verify against the CiA 301 and CiA 303-1 wiring recommendations for a specific installation.

**Physical connectors and pin assignments (CiA 303-1, 9-pin D-sub, typical):**

| Pin | Signal |
| --- | --- |
| 2 | CAN_L |
| 3 | CAN_GND |
| 7 | CAN_H |
| 5 | Shield (optional) |
| 9 | CAN_V+ (optional external supply) |

The M12 (5-pin) connector is also common in field devices.

### Protocol Architecture

```mermaid
flowchart TD
    A[Device Profiles: CiA 401 I/O, CiA 402 Drives, CiA 406 Encoders] --> B[CANopen Application Layer and Communication Profile - CiA 301]
    B --> C1[Object Dictionary]
    B --> C2[PDO / SDO / NMT / SYNC / EMCY / HB / TIME]
    C2 --> D[CAN Data Link Layer - ISO 11898-1]
    D --> E[CAN Physical Layer - ISO 11898-2]
```

### The Object Dictionary

The **Object Dictionary (OD)** is the central data structure of every CANopen device. It is an ordered table of entries addressed by a 16-bit **index** and an 8-bit **sub-index**. All configuration parameters, process data, and communication settings are OD entries.

| Index Range | Contents |
| --- | --- |
| 0x0000 | Reserved |
| 0x0001–0x025F | Data type definitions |
| 0x1000–0x1FFF | Communication profile area (CiA 301) |
| 0x2000–0x5FFF | Manufacturer-specific area |
| 0x6000–0x9FFF | Standardized device profile area (e.g., CiA 401, 402) |
| 0xA000–0xFFFF | Reserved / interface profile areas (varies by specification) |

**Important communication profile entries:**

| Index | Object | Purpose |
| --- | --- | --- |
| 0x1000 | Device Type | Profile number and additional information |
| 0x1001 | Error Register | Bit field of current error classes |
| 0x1003 | Pre-defined Error Field | Error history |
| 0x1005 | COB-ID SYNC | SYNC message identifier and generation flag |
| 0x1006 | Communication Cycle Period | SYNC period in µs |
| 0x1008–0x100A | Device name, hardware/software version | Identification strings |
| 0x1010 / 0x1011 | Store / Restore Parameters | Save or reset configuration (with signature `0x65766173` "save" and `0x64616F6C` "load") |
| 0x1014 | COB-ID EMCY | Emergency message identifier |
| 0x1017 | Producer Heartbeat Time | Heartbeat interval in ms |
| 0x1018 | Identity Object | Vendor ID, Product Code, Revision, Serial Number |
| 0x1200–0x127F | SDO Server Parameters | SDO channel identifiers |
| 0x1280–0x12FF | SDO Client Parameters |  |
| 0x1400–0x15FF | RPDO Communication Parameters | Receive PDO settings |
| 0x1600–0x17FF | RPDO Mapping Parameters | What data each RPDO carries |
| 0x1800–0x19FF | TPDO Communication Parameters | Transmit PDO settings |
| 0x1A00–0x1BFF | TPDO Mapping Parameters | What data each TPDO carries |

**Example: Addressing an OD entry**

Reading the Identity Object Vendor ID: index `0x1018`, sub-index `0x01`, 32-bit unsigned integer.

### Communication Objects and COB-IDs

Every CAN message in CANopen is a **Communication Object (COB)** identified by an 11-bit **COB-ID** (the CAN identifier). Because CAN arbitration favors lower identifiers, the COB-ID assignment also sets message priority.

**Predefined connection set (default COB-IDs, node ID $N$ from 1 to 127):**

| Object | COB-ID (hex) | Direction | Priority |
| --- | --- | --- | --- |
| NMT | 0x000 | Master → all | Highest |
| SYNC | 0x080 | Producer → all | High |
| EMCY | 0x080 + N | Node → all | High |
| TIME | 0x100 | Producer → all |  |
| TPDO1 | 0x180 + N | Node → network |  |
| RPDO1 | 0x200 + N | Network → node |  |
| TPDO2 | 0x280 + N |  |  |
| RPDO2 | 0x300 + N |  |  |
| TPDO3 | 0x380 + N |  |  |
| RPDO3 | 0x400 + N |  |  |
| TPDO4 | 0x480 + N |  |  |
| RPDO4 | 0x500 + N |  |  |
| SDO Response (TSDO) | 0x580 + N | Server → client |  |
| SDO Request (RSDO) | 0x600 + N | Client → server |  |
| NMT Error Control / Heartbeat | 0x700 + N | Node → network | Lowest |

The naming convention is from the device's perspective: a TPDO is transmitted by the device, and an RPDO is received by the device.

The COB-ID for a given object is:

$$COB\text{-}ID = FunctionCode \times 128 + NodeID$$

where the 4-bit function code occupies the upper bits of the 11-bit identifier and the 7-bit node ID occupies the lower bits (for example, TPDO1 uses function code 3, giving $3 \times 128 + N = 0x180 + N$).

### Network Management (NMT)

NMT provides a master/slave state machine for controlling and supervising nodes. One node acts as the **NMT master** (frequently the PLC or a dedicated CANopen master stack); all others are **NMT slaves**.

**NMT states:**

| State | Behavior |
| --- | --- |
| **Initialisation** | Internal reset, boot-up; transitions automatically to Pre-operational after sending the boot-up message |
| **Pre-operational** | SDO and NMT (and heartbeat, SYNC, EMCY, TIME) allowed; PDOs not active |
| **Operational** | All communication objects active, including PDOs |
| **Stopped** | Only NMT and heartbeat/node guarding active |

```mermaid
stateDiagram-v2
    [*] --> Initialisation: Power on
    Initialisation --> PreOperational: Boot-up message sent (0x700+N, data 0x00)
    PreOperational --> Operational: NMT Start (0x01)
    Operational --> PreOperational: NMT Enter Pre-operational (0x80)
    PreOperational --> Stopped: NMT Stop (0x02)
    Operational --> Stopped: NMT Stop (0x02)
    Stopped --> PreOperational: NMT Enter Pre-operational (0x80)
    Stopped --> Operational: NMT Start (0x01)
    PreOperational --> Initialisation: Reset Node / Reset Communication
    Operational --> Initialisation: Reset Node / Reset Communication
    Stopped --> Initialisation: Reset Node / Reset Communication
```

**NMT command frame:** COB-ID `0x000`, 2 data bytes.

| Byte 0 (Command Specifier) | Meaning |
| --- | --- |
| 0x01 | Start remote node |
| 0x02 | Stop remote node |
| 0x80 | Enter pre-operational |
| 0x81 | Reset node |
| 0x82 | Reset communication |

Byte 1 contains the target node ID (0 addresses all nodes).

**Example: Starting all nodes**

```text
CAN ID: 0x000   DLC: 2   Data: 01 00
```

**Example: Starting node 5**

```text
CAN ID: 0x000   DLC: 2   Data: 01 05
```

### Error Control: Heartbeat and Node Guarding

CANopen provides two mechanisms to detect failed nodes.

| Mechanism | Description | Notes |
| --- | --- | --- |
| **Heartbeat** | Each node produces a periodic message on COB-ID `0x700 + N` containing its NMT state; consumers monitor their expected producers | Preferred for new designs; configured by OD 0x1017 (producer) and 0x1016 (consumer) |
| **Node Guarding** | The master polls each slave with a remote frame (RTR); the slave replies with its state and a toggle bit | Legacy method; relies on RTR frames, which are discouraged in newer CAN specifications |

**Heartbeat message data byte:**

| Value | State |
| --- | --- |
| 0x00 | Boot-up |
| 0x04 | Stopped |
| 0x05 | Operational |
| 0x7F | Pre-operational |

If a consumer does not receive a heartbeat within its configured consumer time, it raises a heartbeat error event, and application-specific reactions (such as moving the machine to a safe state) should follow.

### Service Data Objects (SDO)

**SDOs** provide client/server access to any OD entry. They are used mainly for configuration, diagnostics, and non-time-critical data. An SDO transfer uses two COB-IDs per server: `0x600 + N` (client to server) and `0x580 + N` (server to client). Data is addressed by index/sub-index and carries a **command specifier** in the first byte.

**Transfer types:**

| Type | Use |
| --- | --- |
| **Expedited** | Data of 1–4 bytes carried in the initiate frame itself (one request, one response) |
| **Segmented** | Data larger than 4 bytes split into 7-byte segments with a toggle bit |
| **Block** | Larger transfers with grouped segments and CRC for higher throughput |

**Expedited SDO frame layout (8 bytes):**

| Byte | Content |
| --- | --- |
| 0 | Command specifier (CCS/SCS, flags) |
| 1–2 | Index (little-endian) |
| 3 | Sub-index |
| 4–7 | Data (little-endian) |

**Common command specifiers (client to server, expedited):**

| Byte 0 | Meaning |
| --- | --- |
| 0x40 | Initiate upload request (read) |
| 0x2F | Download 1 byte |
| 0x2B | Download 2 bytes |
| 0x27 | Download 3 bytes |
| 0x23 | Download 4 bytes |

**Common server responses:**

| Byte 0 | Meaning |
| --- | --- |
| 0x4F / 0x4B / 0x47 / 0x43 | Upload response with 1 / 2 / 3 / 4 valid data bytes |
| 0x60 | Download response (acknowledge) |
| 0x80 | Abort transfer (data holds a 32-bit abort code) |

**Example: Read the Device Type (index 0x1000, sub-index 0) from node 5**

```text
Request:   CAN ID 0x605   Data: 40 00 10 00 00 00 00 00
Response:  CAN ID 0x585   Data: 43 00 10 00 92 01 02 00
                                 ^^ 4 valid data bytes
                                 Data (LE) = 0x00020192 (example: profile 402, drive type info)
```

The response value above is illustrative; profile number 402 corresponds to `0x0192` in the lower 16 bits.

**Example: Write a 2-byte Producer Heartbeat Time of 1000 ms (0x03E8) to node 5, index 0x1017**

```text
Request:   CAN ID 0x605   Data: 2B 17 10 00 E8 03 00 00
Response:  CAN ID 0x585   Data: 60 17 10 00 00 00 00 00
```

**SDO abort codes (selection):**

| Code | Meaning |
| --- | --- |
| 0x05030000 | Toggle bit not alternated |
| 0x05040000 | SDO protocol timed out |
| 0x06010000 | Unsupported access to an object |
| 0x06010002 | Attempt to write a read-only object |
| 0x06020000 | Object does not exist in the OD |
| 0x06040041 | Object cannot be mapped to the PDO |
| 0x06070010 | Data type mismatch, length of service parameter does not match |
| 0x06090011 | Sub-index does not exist |
| 0x06090030 | Value range of parameter exceeded |

### Process Data Objects (PDO)

**PDOs** transfer real-time process data with minimal overhead: no index or sub-index in the frame, only the data itself, up to 8 bytes. The meaning of each byte is defined in advance by **PDO mapping**. PDOs use a **producer/consumer** (broadcast) model, so any number of nodes may consume a single TPDO.

#### PDO Communication Parameters

Each PDO has a communication parameter record (indices `0x1400+` for RPDOs and `0x1800+` for TPDOs) with these sub-indices:

| Sub-index | Content |
| --- | --- |
| 0x01 | COB-ID (bit 31 = PDO invalid/disabled, bit 30 = RTR not allowed) |
| 0x02 | Transmission type |
| 0x03 | Inhibit time (in multiples of 100 µs) |
| 0x05 | Event timer (in ms) |
| 0x06 | SYNC start value |

#### Transmission Types

| Value | Behavior |
| --- | --- |
| 0 | Synchronous, acyclic (sent on SYNC only if data changed) |
| 1–240 | Synchronous, cyclic (sent every $n$-th SYNC) |
| 252 | Synchronous, RTR only (data captured on SYNC, sent on request) |
| 253 | Asynchronous, RTR only |
| 254 | Asynchronous, manufacturer-specific event |
| 255 | Asynchronous, device-profile-specific event |

For asynchronous PDOs, the **inhibit time** limits how often a PDO can be sent (which prevents high-priority PDOs from flooding the bus), and the **event timer** forces a periodic transmission even when no value changes.

#### PDO Mapping

The mapping parameter record (indices `0x1600+` for RPDOs, `0x1A00+` for TPDOs) lists which OD entries are placed in the PDO. Sub-index 0 holds the number of mapped objects. Each further sub-index holds one 32-bit mapping entry:

| Bits | Content |
| --- | --- |
| 31–16 | Index of the mapped object |
| 15–8 | Sub-index of the mapped object |
| 7–0 | Length in bits |

**Example: Map two objects into TPDO1 of a drive**

Objects: Statusword (`0x6041:00`, 16 bits) and Actual Position (`0x6064:00`, 32 bits).

```text
0x1A00:00  = 2                 (two mapped objects)
0x1A00:01  = 0x60410010        (index 0x6041, sub 0x00, 16 bits)
0x1A00:02  = 0x60640020        (index 0x6064, sub 0x00, 32 bits)
```

The resulting TPDO1 payload is 6 bytes: bytes 0–1 hold the Statusword and bytes 2–5 hold the Actual Position (little-endian).

#### Dynamic Mapping Procedure

To change a mapping, the PDO must first be disabled, then remapped in a defined order:

1. Set bit 31 of the PDO COB-ID (sub-index 1 of the communication parameter) to disable the PDO.
2. Set the mapping sub-index 0 to 0.
3. Write the new mapping entries into sub-indices 1 to $n$.
4. Set the mapping sub-index 0 to $n$.
5. Clear bit 31 of the COB-ID to re-enable the PDO.

Some devices allow mapping changes only in Pre-operational state. Consult the device's manual.

**Payload capacity check:**

$$\sum_{i=1}^{n} L_i \leq 64 \text{ bits}$$

where $L_i$ is the bit length of each mapped object; the total may not exceed 64 bits (8 bytes) for classical CAN.

#### PDO Data Flow

```mermaid
sequenceDiagram
    participant PLC as CANopen Master (PLC)
    participant D1 as Drive (Node 5)
    participant IO as I/O Module (Node 7)
    PLC->>D1: NMT Start (0x000: 01 05)
    PLC->>IO: NMT Start (0x000: 01 07)
    loop Each SYNC cycle
        PLC->>D1: SYNC (0x080)
        PLC->>D1: RPDO1 (0x205): Controlword + Target Velocity
        D1-->>PLC: TPDO1 (0x185): Statusword + Actual Position
        IO-->>PLC: TPDO1 (0x187): Digital Inputs
        PLC->>IO: RPDO1 (0x207): Digital Outputs
    end
```

### SYNC, TIME, and Emergency Services

| Service | COB-ID | Description |
| --- | --- | --- |
| **SYNC** | 0x080 (configurable in 0x1005) | Periodic broadcast (usually zero data bytes) that triggers synchronous PDO transmission and lets nodes capture inputs and apply outputs simultaneously; period set in 0x1006 |
| **TIME** | 0x100 | Broadcasts a time-of-day stamp (6 bytes: milliseconds after midnight plus days since 1 January 1984) |
| **EMCY** | 0x080 + N | Sent by a node upon an internal error (8 bytes: 2-byte emergency error code, 1-byte error register copy of 0x1001, 5 bytes manufacturer-specific data) |

**Emergency error code groups (upper byte, selection):**

| Code (hex) | Meaning |
| --- | --- |
| 0x0000 | Error reset or no error |
| 0x1000 | Generic error |
| 0x2000 | Current |
| 0x3000 | Voltage |
| 0x4000 | Temperature |
| 0x5000 | Device hardware |
| 0x6000 | Device software |
| 0x8100 | Communication (CAN overrun, error passive, heartbeat) |
| 0x8130 | Life guard / heartbeat error |
| 0x8140 | Recovered from bus-off |

An EMCY message with error code `0x0000` indicates that the error condition has cleared.

### Device Profiles

| Profile | Scope |
| --- | --- |
| **CiA 401** | Generic I/O modules (digital and analog inputs and outputs) |
| **CiA 402** | Drives and motion control (servo drives, stepper drives, frequency converters) |
| **CiA 404** | Measuring devices and closed-loop controllers |
| **CiA 406** | Encoders |
| **CiA 408** | Fluid power (hydraulic) devices |
| **CiA 410** | Inclinometers |
| **CiA 417** | Lift control systems |
| **CiA 447** | Special-purpose car add-on devices |

#### CiA 402 Drive Profile Summary

CiA 402 defines a **device control state machine** driven by the **Controlword** (`0x6040`) and reported by the **Statusword** (`0x6041`), and several **operation modes** selected via `0x6060` (Modes of Operation).

**Common operation modes:**

| Mode Value | Mode |
| --- | --- |
| 1 | Profile Position (PP) |
| 3 | Profile Velocity (PV) |
| 4 | Torque Profile (TQ) |
| 6 | Homing (HM) |
| 7 | Interpolated Position (IP) |
| 8 | Cyclic Synchronous Position (CSP) |
| 9 | Cyclic Synchronous Velocity (CSV) |
| 10 | Cyclic Synchronous Torque (CST) |

**CiA 402 power state machine (simplified):**

```mermaid
stateDiagram-v2
    [*] --> NotReadyToSwitchOn
    NotReadyToSwitchOn --> SwitchOnDisabled: Automatic
    SwitchOnDisabled --> ReadyToSwitchOn: Shutdown (Controlword 0x06)
    ReadyToSwitchOn --> SwitchedOn: Switch On (0x07)
    SwitchedOn --> OperationEnabled: Enable Operation (0x0F)
    OperationEnabled --> SwitchedOn: Disable Operation (0x07)
    OperationEnabled --> ReadyToSwitchOn: Shutdown (0x06)
    SwitchedOn --> ReadyToSwitchOn: Shutdown (0x06)
    ReadyToSwitchOn --> SwitchOnDisabled: Disable Voltage (0x00)
    OperationEnabled --> QuickStopActive: Quick Stop (0x02)
    OperationEnabled --> FaultReactionActive: Fault
    FaultReactionActive --> Fault: Automatic
    Fault --> SwitchOnDisabled: Fault Reset (bit 7 rising edge)
```

**Key CiA 402 objects:**

| Index | Object |
| --- | --- |
| 0x6040 | Controlword |
| 0x6041 | Statusword |
| 0x6060 | Modes of Operation |
| 0x6061 | Modes of Operation Display |
| 0x6064 | Position Actual Value |
| 0x606C | Velocity Actual Value |
| 0x607A | Target Position |
| 0x60FF | Target Velocity |
| 0x6071 | Target Torque |
| 0x6083 / 0x6084 | Profile Acceleration / Deceleration |

Object availability depends on the drive and the supported modes.

### Device Description Files: EDS, DCF, and XDD

| File | Purpose |
| --- | --- |
| **EDS (Electronic Data Sheet)** | Vendor-supplied INI-style text file describing a device type: identity, supported bit rates, OD entries, default values, and PDO capabilities (CiA 306) |
| **DCF (Device Configuration File)** | An EDS extended with configured values (node ID, bit rate, PDO mapping) for a specific device instance |
| **XDD / XDC** | XML-based successors defined in CiA 311 |

**Example: Simplified EDS excerpt**

```text
[FileInfo]
FileName=example_io.eds
FileVersion=1
EDSVersion=4.0

[DeviceInfo]
VendorName=Example Vendor
VendorNumber=0x00000000
ProductName=Example 8DI/8DO
ProductNumber=0x00000001
BaudRate_500=1
BaudRate_250=1
SimpleBootUpSlave=1
NrOfRXPDO=1
NrOfTXPDO=1

[1000]
ParameterName=Device Type
ObjectType=0x7
DataType=0x0007
AccessType=ro
DefaultValue=0x00030191
PDOMapping=0

[6000]
ParameterName=Read Input 8-bit
ObjectType=0x8
SubNumber=1

[6000sub0]
ParameterName=Number of elements
ObjectType=0x7
DataType=0x0005
AccessType=ro
DefaultValue=1
PDOMapping=0
```

Values above are placeholders; vendor numbers are assigned by CiA, and real EDS files come from the device manufacturer.

### Node ID and Bit Rate Configuration

- **Hardware methods:** rotary or DIP switches for node ID and bit rate.
- **Software methods:** SDO writes followed by "Store Parameters" (OD `0x1010`) and a reset.
- **LSS (Layer Setting Services, CiA 305):** Allows a master to set the node ID and bit rate of devices over the CAN bus, identifying nodes by their Identity Object (Vendor ID, Product Code, Revision, Serial Number). This is useful when devices ship with an unconfigured node ID (255).

**Example: Persisting configuration**

```text
Write 0x65766173 ("save") to index 0x1010 sub-index 0x01 to store all parameters.
Write 0x64616F6C ("load") to index 0x1011 sub-index 0x01 to restore defaults.
```

### Boot-Up Sequence

A typical master-driven start-up proceeds as follows.

1. **Bus power-up:** Nodes initialize and send a boot-up message (`0x700 + N`, data `0x00`); they enter Pre-operational.
2. **Identification (optional):** The master reads `0x1000` and `0x1018` via SDO to verify each device matches the expected configuration.
3. **Configuration:** The master writes parameters (heartbeat times, PDO mapping, communication parameters, drive settings) via SDO.
4. **Save (optional):** Store parameters in non-volatile memory.
5. **Start:** The master sends NMT Start; nodes enter Operational.
6. **Cyclic exchange:** PDO/SYNC traffic begins; the master supervises heartbeats.

CiA 302 defines a standardized **boot-up procedure for NMT masters and managers**, including a configuration manager function that downloads DCF data to slaves.

### PLC Integration

PLCs interface with CANopen networks in three common ways.

| Approach | Description |
| --- | --- |
| **Integrated CANopen master port** | The PLC has a native CAN port with a CANopen stack (common in IEC 61131-3 controllers, for example CODESYS-based runtimes) |
| **CANopen master module / scanner** | A communication module on the backplane manages the network and exposes PDO data as process image tags |
| **Gateway** | A protocol converter maps CANopen data to PROFINET, EtherNet/IP, Modbus, or other PLC-supported protocols |

**Example: Generic commissioning workflow in a PLC engineering tool**

1. **Import EDS files** of the slaves into the tool's device repository.
2. **Add the CANopen master** to the hardware configuration and set the bit rate (all nodes must match).
3. **Add slaves** and assign unique node IDs (1–127).
4. **Configure PDOs:** accept defaults or edit mapping and transmission types to meet timing needs.
5. **Set heartbeat and SYNC parameters** (for example, SYNC period 1–10 ms for motion applications).
6. **Map PDO variables** to PLC symbols (`%I`, `%Q` addresses or named variables).
7. **Download and start:** the master sends NMT Start to the slaves; verify that all nodes report Operational.

**Example: Structured Text application logic using mapped PDO data (CiA 402 drive)**

```iecst
VAR
    (* Variables mapped to drive PDOs *)
    Drv_Controlword  : UINT;   (* RPDO: 0x6040 *)
    Drv_TargetVel    : DINT;   (* RPDO: 0x60FF *)
    Drv_Statusword   : UINT;   (* TPDO: 0x6041 *)
    Drv_ActualVel    : DINT;   (* TPDO: 0x606C *)

    State            : INT := 0;
    RunRequest       : BOOL;
    FaultReset       : BOOL;
END_VAR

(* Simplified CiA 402 sequencing using statusword masks *)
CASE State OF
    0: (* Wait for request *)
        Drv_Controlword := 16#0006;              (* Shutdown *)
        IF (Drv_Statusword AND 16#006F) = 16#0021 THEN   (* Ready to switch on *)
            State := 1;
        END_IF;

    1:
        Drv_Controlword := 16#0007;              (* Switch on *)
        IF (Drv_Statusword AND 16#006F) = 16#0023 THEN   (* Switched on *)
            State := 2;
        END_IF;

    2:
        Drv_Controlword := 16#000F;              (* Enable operation *)
        IF (Drv_Statusword AND 16#006F) = 16#0027 THEN   (* Operation enabled *)
            State := 3;
        END_IF;

    3: (* Running *)
        IF RunRequest THEN
            Drv_TargetVel := 1000;               (* device-specific units *)
        ELSE
            Drv_TargetVel := 0;
            State := 0;
        END_IF;
END_CASE;

(* Fault handling: Statusword bit 3 = Fault *)
IF (Drv_Statusword AND 16#0008) <> 0 THEN
    IF FaultReset THEN
        Drv_Controlword := 16#0080;              (* Fault reset (rising edge required) *)
    END_IF;
    State := 0;
END_IF;
```

Statusword masks and controlword values follow the CiA 402 state machine, but the exact sequencing requirements (for example, edge-triggered bits, mode-specific control bits, homing) vary by drive. Consult the drive manual. Variable mapping syntax varies by PLC platform.

### CANopen FD and Extensions

| Extension | Description |
| --- | --- |
| **CANopen FD (CiA 1301)** | Uses CAN FD frames with up to 64 data bytes and higher data-phase bit rates; PDOs can carry more data, and SDO transfers are more efficient |
| **CANopen Safety (EN 50325-5, CiA 304)** | Safety-related communication (Safety-Relevant Data Objects, SRDO) using redundant, inverted-data messages for functional safety applications |
| **CANopen Lift, CANopen Special-Purpose profiles** | Domain-specific profiles |
| **CANopen over EtherCAT (CoE)** | Reuses the CANopen Object Dictionary and profiles (notably CiA 402) over EtherCAT, allowing migration of application software; the transport is different and CANopen frames are not directly interchangeable |

Feature availability depends on device and controller support.

### Bus Load and Timing

Bus utilization can be estimated as follows.

$$U = \frac{\sum_{k} N_k \cdot T_{frame,k}}{T_{window}} \times 100\%$$

where $N_k$ is the number of frames of type $k$ within the observation window $T_{window}$, and $T_{frame,k}$ is the transmission time of one frame, which depends on the bit rate and frame length.

A standard-frame classical CAN message with 8 data bytes is about 111 bits worst case including bit stuffing, so at 1 Mbit/s the transmission time is about 111 µs; at 500 kbit/s it is about 222 µs.

**Example: Bus load estimate at 500 kbit/s**

```text
Frame time (8-byte frame, worst case) ≈ 222 µs
Cycle: SYNC (0 bytes, ≈ 60 µs)
       + 4 drives x (1 RPDO + 1 TPDO) = 8 frames x 222 µs = 1776 µs
Total per cycle ≈ 1836 µs
At a 5 ms SYNC period: load ≈ 1836 / 5000 = 36.7 %
```

A commonly cited design guideline is to keep sustained utilization below about 30–50 percent for reliable operation with margin for bursts and errors [Inference: exact thresholds depend on the application and latency requirements].

**Latency considerations:**

- Lower COB-IDs win arbitration, so high-priority PDOs experience bounded latency, while low-priority messages (for example, heartbeats) may be delayed at high load.
- Use inhibit times for asynchronous PDOs to prevent bus flooding.
- Avoid unnecessary SDO traffic during motion operation.

### Installation Best Practices

- Use shielded twisted-pair cable with the correct characteristic impedance (nominally 120 Ω) and terminate **both ends only** with 120 Ω resistors. With power off, measuring between CAN_H and CAN_L should read about 60 Ω.
- Keep stub lines short, especially at higher bit rates.
- Use a linear topology; avoid star wiring except with repeaters or hubs designed for CAN.
- Assign unique node IDs and document them together with each device's bit rate.
- Ground the shield according to the CiA 303-1 recommendations, typically at one point or via defined coupling, to avoid ground loops.
- Route CAN cables away from power cables, motor cables, and switching devices.
- Provide adequate common-mode ground potential between nodes, and use galvanically isolated transceivers in electrically noisy environments.

### Troubleshooting

| Symptom | Likely Causes | Actions |
| --- | --- | --- |
| No communication at all | Wrong bit rate, missing termination, reversed CAN_H/CAN_L, no common ground | Verify bit rate on all nodes, measure termination resistance (~60 Ω), check wiring polarity |
| Node not appearing (no boot-up message) | Node ID conflict, node powered off, bit rate mismatch, node in LSS configuration mode | Check LEDs, node ID/bit rate switches, and power; monitor the bus for `0x700+N` |
| Node stays Pre-operational | NMT Start not sent, or master configuration failed | Confirm the master's start-up sequence, review SDO configuration errors |
| SDO timeout / abort | Wrong node ID, object not present, node not in a state permitting SDO, bus overload | Read the abort code, verify index/sub-index in the EDS |
| PDO data not updating | PDO disabled (COB-ID bit 31), wrong mapping, node not Operational, SYNC missing for synchronous PDOs | Read `0x1400/0x1800` and `0x1600/0x1A00` records; watch for SYNC frames |
| Heartbeat errors | Producer time too long relative to consumer time, bus load too high, node reset | Adjust heartbeat times; consumer time should exceed the producer interval with margin |
| Frequent error frames / bus-off | Electrical noise, missing termination, excessive stub length, transceiver fault | Use an oscilloscope, check shielding, and inspect error counters |
| Duplicate node ID | Two devices share the same node ID | Identify with a CAN analyzer (multiple boot-up messages, ACK errors); reassign IDs |
| Configuration lost after power cycle | Parameters not stored | Write "save" signature to `0x1010:01` |

**Diagnostic tools:**

- **CAN bus analyzers/interfaces** with CANopen decoding (for example, PC-based interfaces and software tools).
- **Oscilloscope with CAN decoding** to check signal levels (typically CAN_H around 3.5 V and CAN_L around 1.5 V in the dominant state, 2.5 V recessive) and signal integrity.
- **Linux SocketCAN utilities** (`candump`, `cansend`) with CANopen analysis tools such as `can-utils` and open-source CANopen stacks.

**Example: Using SocketCAN to read an SDO (Linux)**

```text
# Bring up the interface at 500 kbit/s
ip link set can0 type can bitrate 500000
ip link set up can0

# Send SDO upload request to node 5, index 0x1000 sub 0
cansend can0 605#4000100000000000

# Monitor the response
candump can0
```

Behavior can vary by device, firmware, and network design; consult the device manufacturers' documentation and the CiA specifications for authoritative requirements.

### Comparison with Other Industrial Protocols

| Feature | CANopen | DeviceNet | PROFIBUS DP | EtherCAT |
| --- | --- | --- | --- | --- |
| Governing body | CiA | ODVA | PI | ETG |
| Data link | CAN | CAN | RS-485 (FDL) | Ethernet |
| Max speed | 1 Mbit/s (CAN) / higher with CAN FD | 500 kbit/s | 12 Mbit/s | 100 Mbit/s |
| Payload per frame | 8 bytes (64 with CAN FD) | 8 bytes (fragmentation) | Up to 244 bytes | Up to 1486 bytes per frame (multiple devices per frame) |
| Node limit | 127 | 64 | 126 | 65535 |
| Communication model | Producer/consumer (PDO), client/server (SDO) | Master/slave, producer/consumer | Master/slave | Master/slave (processing on the fly) |
| Device description | EDS/DCF | EDS | GSD | ESI |
| Motion profile | CiA 402 | AC drive profile | PROFIdrive | CiA 402 via CoE |

### Conclusion

CANopen turns the low-level CAN bus into a full industrial automation network: the Object Dictionary standardizes device data, PDOs deliver compact real-time exchange, SDOs handle configuration, NMT and heartbeat supervise node states, and device profiles such as CiA 401 and CiA 402 provide interoperability across vendors. Effective use of CANopen in PLC systems depends on correct COB-ID and node ID planning, PDO mapping and transmission type selection, careful bus load and wiring design, and use of EDS/DCF-based tooling for configuration and diagnostics.

**Related Topics**

- CAN and CAN FD data link fundamentals
- CiA 402 drive profile and cyclic synchronous modes
- LSS (Layer Setting Services) and CiA 302 network boot-up
- CANopen Safety (SRDO) and functional safety
- CANopen over EtherCAT (CoE)
- CAN bus analyzers and Wireshark/SocketCAN diagnostics
- J1939 and other CAN-based higher-layer protocols
- Gateways between CANopen, PROFINET, EtherNet/IP, and Modbus
- EDS/DCF/XDD file handling
- Open-source CANopen stacks (for example, CANopenNode, Lely CANopen)