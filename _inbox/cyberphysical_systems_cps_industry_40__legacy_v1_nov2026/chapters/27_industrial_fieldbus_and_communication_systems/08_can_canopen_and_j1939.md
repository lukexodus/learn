## CAN, CANopen, and J1939


### Overview and Context

CAN (Controller Area Network), CANopen, and SAE J1939 form a layered family of protocols. CAN defines the physical and data link behavior. CANopen and J1939 are higher-layer protocols that add addressing, device models, and application semantics on top of CAN. The family is widely used in machine automation, mobile machinery, trucks, agricultural and construction equipment, marine systems, medical devices, and embedded CPS nodes in Industry 4.0 environments.

**Refresher: Layered fieldbus model.** Fieldbus stacks are usually described with the OSI reference model. CAN covers layers 1 and 2 (physical signaling and data link). Higher-layer protocols (HLPs) cover layers 3 to 7 in a condensed way, defining how identifiers are used, how devices are configured, and what data mean.

**Key Points**

- **CAN** is a multi-master, message-oriented, broadcast bus with non-destructive bitwise arbitration. It is standardized in ISO 11898.
- **CANopen** is an HLP maintained by CAN in Automation (CiA), standardized in the CiA 301 application layer and communication profile, with device profiles such as CiA 401 (I/O) and CiA 402 (drives and motion control). It is also published as EN 50325-4.
- **J1939** is an HLP maintained by SAE for heavy-duty vehicles and machinery, using 29-bit extended identifiers, Parameter Group Numbers (PGNs), and Suspect Parameter Numbers (SPNs).
- All three rely on the same CAN frame and arbitration mechanism, so they share the same fundamental timing, bandwidth, and error-handling properties.
- CAN is not hard real-time by itself, but its priority-based arbitration gives bounded worst-case latency for high-priority messages when the bus load is analyzed.

### CAN Fundamentals

#### Standards

| Standard | Scope |
| --- | --- |
| ISO 11898-1 | Data link layer and physical signaling (classical CAN and CAN FD) |
| ISO 11898-2 | High-speed physical layer (up to 1 Mbit/s classical, up to 5 Mbit/s typical in CAN FD data phase) |
| ISO 11898-3 | Low-speed, fault-tolerant physical layer |
| ISO 11898-5 / -6 | Low-power mode and selective wake-up high-speed variants |
| CiA 601 / ISO 11898-2 | Signal improvement capability for CAN FD at higher data rates |
| CAN XL (CiA 610 series, ISO 11898-1 amendment) | Third generation with payloads up to 2048 bytes and data phase up to about 10 Mbit/s (and beyond with SIC/XL transceivers) [Unverified: final standardization status and achievable rates depend on the transceiver generation] |

#### Physical Layer (High-Speed CAN)

- **Medium:** twisted pair (CAN_H and CAN_L), usually shielded or unshielded, with a nominal characteristic impedance of $120\ \Omega$.
- **Signaling:** differential. The bus has two states:
  - **Dominant** (logical 0): CAN_H about 3.5 V and CAN_L about 1.5 V, differential about 2 V.
  - **Recessive** (logical 1): both lines near 2.5 V, differential about 0 V.
- **Wired-AND behavior:** if any node sends dominant, the bus is dominant. This is the basis of arbitration.
- **Termination:** one $120\ \Omega$ resistor at each end of a linear bus (about $60\ \Omega$ measured between CAN_H and CAN_L on a correctly terminated powered-off bus).
- **Topology:** linear bus with short stubs. Stubs should be kept short, typically well under 0.3 m at 1 Mbit/s. [Inference: exact stub limits depend on bit rate, transceivers, and the bit timing configuration.]

**Bit rate versus maximum bus length (guideline values):**

| Bit rate | Typical maximum bus length |
| --- | --- |
| 1 Mbit/s | about 25 to 40 m |
| 500 kbit/s | about 100 m |
| 250 kbit/s | about 250 m |
| 125 kbit/s | about 500 m |
| 50 kbit/s | about 1000 m |
| 10 kbit/s | about 5000 m |

These values are widely quoted rules of thumb. [Inference: real limits depend on cable, number of nodes, transceiver propagation delay, and sample point.]

The bus length limit follows from the requirement that a signal must travel to the farthest node and back within the propagation segment of the bit time:

$$T_{PROP\_SEG} \ge 2\,(t_{bus} + t_{tx} + t_{rx})$$

where $t_{bus}$ is the one-way propagation delay on the cable (about 5 ns/m), and $t_{tx}$, $t_{rx}$ are the transmitter and receiver delays.

#### Bit Timing

A CAN bit is divided into time quanta ($t_q$):

$$t_q = \frac{BRP}{f_{CAN}}$$

where $BRP$ is the baud rate prescaler and $f_{CAN}$ the controller clock. One bit consists of four segments:

$$N_{bit} = 1\ (\text{SYNC\_SEG}) + N_{PROP\_SEG} + N_{PHASE\_SEG1} + N_{PHASE\_SEG2}$$



$$f_{bit} = \frac{1}{N_{bit}\cdot t_q}$$

The sample point is where the bus level is read:

$$SP = \frac{1 + N_{PROP\_SEG} + N_{PHASE\_SEG1}}{N_{bit}}$$

Typical recommendations place the sample point at about 87.5% for CANopen at higher speeds, and about 80% to 87.5% in general. [Inference: appropriate values depend on the network and should be validated by measurement.]

**Example:** $f_{CAN} = 80\ \text{MHz}$, target 500 kbit/s with 16 time quanta per bit.

$$t_q = \frac{1}{500\,000 \cdot 16} = 125\ \text{ns} \Rightarrow BRP = 80\,000\,000 \cdot 125\cdot10^{-9} = 10$$

Choosing $N_{PROP\_SEG} + N_{PHASE\_SEG1} = 13$ and $N_{PHASE\_SEG2} = 2$ gives $SP = (1+13)/16 = 87.5\%$.

#### Synchronization

- **Hard synchronization:** performed on the recessive-to-dominant edge at the start of a frame (SOF), resetting the bit time.
- **Resynchronization:** during a frame, the controller shortens or lengthens PHASE_SEG1 or PHASE_SEG2 by up to the **Synchronization Jump Width (SJW)** to compensate oscillator drift. Bit stuffing guarantees an edge at least every 6 bits, which enables resynchronization.

#### Frame Formats

**Classical CAN data frame (11-bit identifier, base format):**

| Field | Length (bits) | Description |
| --- | --- | --- |
| SOF | 1 | Start of frame (dominant) |
| Identifier | 11 | Message identifier and priority |
| RTR | 1 | Remote transmission request (dominant in a data frame) |
| IDE | 1 | Identifier extension (dominant for base format) |
| r0 | 1 | Reserved |
| DLC | 4 | Data length code (0 to 8 bytes; values 9 to 15 mean 8 in classical CAN) |
| Data | 0 to 64 | Payload |
| CRC | 15 | Cyclic redundancy check |
| CRC delimiter | 1 | Recessive |
| ACK slot | 1 | Receivers send dominant to acknowledge |
| ACK delimiter | 1 | Recessive |
| EOF | 7 | End of frame (recessive) |
| IFS | 3 | Intermission |

**Extended format (29-bit identifier):** the identifier is split into an 11-bit base ID and an 18-bit extension, joined by the SRR and IDE bits (both recessive). J1939 uses this format.

**Other frame types:**

- **Remote frame:** requests data with the same identifier (RTR recessive, no data field). Its use is discouraged in modern designs. CAN FD does not support remote frames, and CANopen has deprecated their use for PDO requests in newer profile versions.
- **Error frame:** sent by any node detecting an error. It consists of an error flag (6 bits) and an error delimiter.
- **Overload frame:** requests extra delay between frames.

**CAN FD (Flexible Data-rate) frame differences:**

- Payload up to 64 bytes. DLC values 9 to 15 map to 12, 16, 20, 24, 32, 48, and 64 bytes.
- **FDF** bit marks FD format, **BRS** (Bit Rate Switch) lets the data phase run at a higher bit rate than the arbitration phase, and **ESI** (Error State Indicator) signals the transmitter's error state.
- Arbitration uses the nominal bit rate (for example 500 kbit/s), the data phase uses a faster rate (for example 2 to 5 Mbit/s).
- Larger CRC (17 or 21 bits) with stuff-bit counting for improved error detection.

#### Arbitration

CAN uses **CSMA/CR** (Carrier Sense Multiple Access with Collision Resolution), also described as non-destructive bitwise arbitration:

1. A node with a pending message waits for the bus to be idle, then transmits SOF.
2. While sending the identifier, every node monitors the bus.
3. If a node sends recessive but reads dominant, it has lost arbitration, stops transmitting, and becomes a receiver.
4. The lowest numerical identifier wins. The winning message continues unharmed.

```mermaid
sequenceDiagram
    participant A as Node A (ID 0x120)
    participant B as Node B (ID 0x0F0)
    participant C as Node C (ID 0x2A0)
    Note over A,C: All start SOF simultaneously
    A->>A: Sends ID bits, monitors bus
    B->>B: Sends ID bits, monitors bus
    C->>C: Sends ID bits, monitors bus
    Note over C: Loses at first differing bit, becomes receiver
    Note over A: Loses at later differing bit, becomes receiver
    Note over B: Lowest ID 0x0F0 wins, continues sending
    B->>A: Data field, CRC
    A-->>B: ACK (dominant)
    Note over A,C: Losers retry after the winning frame
```

**Key Points**

- Priority is encoded in the identifier, not in the node address. A numerically lower ID means higher priority.
- No bandwidth is wasted by collisions, because the winner continues without corruption.
- Because the identifier doubles as priority, careful identifier assignment is part of system design.

#### Bit Stuffing

After 5 consecutive bits of the same polarity, the transmitter inserts one complementary stuff bit. Receivers remove it. This guarantees edges for synchronization. Stuffing applies from SOF through the CRC sequence (in classical CAN).

**Worst-case frame length (classical CAN, 8 data bytes):**

For the base format, with $g = 34$ bits subject to stuffing (control and CRC fields) and $s = 8$ data bytes, the worst-case frame length in bits is

$$C_{bits} = 8s + 47 + \left\lfloor \frac{34 + 8s - 1}{4} \right\rfloor$$

For $s = 8$: $C_{bits} = 64 + 47 + \left\lfloor \frac{97}{4} \right\rfloor = 111 + 24 = 135$ bits. At 500 kbit/s, this is $135 \cdot 2\ \mu s = 270\ \mu s$. The unstuffed minimum is 111 bits (222 µs). This formula follows the commonly cited worst-case analysis by Davis et al. [Inference: confirm the exact constants for the frame format you analyze, since they differ for extended identifiers and CAN FD.]

#### Error Detection and Fault Confinement

CAN has five error-detection mechanisms:

- **Bit monitoring:** the transmitter compares sent and read bit values (except during arbitration and ACK).
- **Bit stuffing check:** six equal consecutive bits signal an error.
- **CRC check:** CRC-15 for classical CAN, Hamming distance of 6.
- **Frame check:** fixed-form fields (delimiters, EOF) are verified.
- **ACK check:** the transmitter expects a dominant ACK slot.

**Fault confinement** uses two counters per node: the Transmit Error Counter (TEC) and Receive Error Counter (REC).

| State | Condition | Behavior |
| --- | --- | --- |
| Error Active | TEC and REC both $\le 127$ | Normal operation, sends active (dominant) error flags |
| Error Passive | TEC or REC $> 127$ | Sends passive (recessive) error flags, adds 8-bit suspend transmission time after transmitting |
| Bus Off | TEC $> 255$ | Node disconnects from the bus, recovery needs 128 occurrences of 11 consecutive recessive bits (or a reset, depending on the controller) |

```mermaid
stateDiagram-v2
    [*] --> ErrorActive
    ErrorActive --> ErrorPassive: TEC or REC > 127
    ErrorPassive --> ErrorActive: TEC and REC <= 127
    ErrorPassive --> BusOff: TEC > 255
    BusOff --> ErrorActive: Recovery sequence complete
```

Counter rules (simplified): a transmitter detecting an error adds 8 to TEC. A receiver detecting an error adds 1 to REC. Successful transmission or reception decrements the respective counter by 1. Additional special cases exist in ISO 11898-1.

#### Acceptance Filtering

CAN controllers implement hardware filters and masks so that a node only receives frames of interest:

$$\text{accept} \iff (ID_{rx} \;\&\; M) = (F \;\&\; M)$$

where $M$ is the acceptance mask and $F$ the acceptance code. This reduces CPU load, particularly on microcontrollers.

#### Bus Load and Schedulability

Bus utilization for a periodic message set is

$$U = \sum_{i} \frac{C_i}{T_i}$$

where $C_i$ is the transmission time of message $i$ (including stuffing) and $T_i$ its period.

**Example:** at 500 kbit/s, 10 messages of 8 bytes each (worst-case 270 µs) every 10 ms:

$$U = 10 \cdot \frac{270\ \mu s}{10\ ms} = 0.27 = 27\%$$

A common design guideline is to keep the planned load below about 30% to 50% for event-driven systems. [Inference: acceptable load depends on timing requirements; use response-time analysis to verify deadlines.]

**Worst-case response time analysis** (fixed-priority, non-preemptive) for message $m$:

$$R_m = J_m + w_m + C_m$$



$$w_m = B_m + \sum_{k \in hp(m)} \left\lceil \frac{w_m + J_k + \tau_{bit}}{T_k} \right\rceil C_k$$

where $B_m$ is the blocking time caused by the longest lower-priority frame already in transmission, $J$ the queuing jitter, $hp(m)$ the set of higher-priority messages, and $\tau_{bit}$ one bit time. This is solved by fixed-point iteration.

#### Example: Linux SocketCAN Usage

```bash
# Bring up a CAN interface at 500 kbit/s (classical CAN)
sudo ip link set can0 type can bitrate 500000
sudo ip link set up can0

# CAN FD: 500 kbit/s arbitration, 2 Mbit/s data
sudo ip link set can0 type can bitrate 500000 dbitrate 2000000 fd on
sudo ip link set up can0

# Send a classical frame: ID 0x123, 3 data bytes
cansend can0 123#DEADBE

# Send a CAN FD frame with BRS flag (##1), ID 0x123, 8 bytes
cansend can0 123##1112233445566778

# Monitor traffic
candump can0

# Show bus statistics and error counters
ip -details -statistics link show can0
```

**Output** (illustrative candump line):

```plaintext
  can0  123   [3]  DE AD BE
```

```python
import can  # python-can library

bus = can.Bus(interface="socketcan", channel="can0", bitrate=500000)
msg = can.Message(arbitration_id=0x123, data=[0x01, 0x02, 0x03], is_extended_id=False)
bus.send(msg)

reply = bus.recv(timeout=1.0)   # returns None on timeout
if reply is not None:
    print(f"ID=0x{reply.arbitration_id:X} DLC={reply.dlc} DATA={reply.data.hex()}")
```

### CANopen

#### Architecture

CANopen standardizes how devices on a CAN network are configured, how process data are exchanged, and how the network is managed.

**Key Points**

- **Object Dictionary (OD):** every device describes its data and parameters as entries addressed by a 16-bit **index** and an 8-bit **sub-index**.
- **Communication services:** NMT, SYNC, EMCY, TIME, PDO, SDO, and node guarding or heartbeat.
- **Device profiles:** CiA 401 (generic I/O), CiA 402 (drives and motion control), CiA 404 (measuring devices and closed-loop controllers), CiA 406 (encoders), and others.
- **Electronic data sheet:** EDS and DCF files (INI-style text) describe the object dictionary of a device. A newer XML-based format (XDD/XDC, CiA 311) is also defined.
- **Layered references:** CiA 301 (application layer and communication profile), CiA 302 (programmable devices and network management extensions), CiA 305 (layer setting services), CiA 306 (EDS/DCF specification).

#### Object Dictionary Layout

| Index range | Contents |
| --- | --- |
| 0x0000 | Not used |
| 0x0001 to 0x025F | Data type definitions |
| 0x1000 to 0x1FFF | Communication profile area (CiA 301) |
| 0x2000 to 0x5FFF | Manufacturer-specific area |
| 0x6000 to 0x9FFF | Standardized device profile area |
| 0xA000 to 0xFFFF | Reserved or interface profile areas |

Frequently used communication entries:

| Index | Name |
| --- | --- |
| 0x1000 | Device type |
| 0x1001 | Error register |
| 0x1008 | Manufacturer device name |
| 0x1017 | Producer heartbeat time |
| 0x1018 | Identity object (vendor ID, product code, revision, serial number) |
| 0x1200 to 0x127F | SDO server parameters |
| 0x1400 to 0x15FF | RPDO communication parameters |
| 0x1600 to 0x17FF | RPDO mapping parameters |
| 0x1800 to 0x19FF | TPDO communication parameters |
| 0x1A00 to 0x1BFF | TPDO mapping parameters |

#### Predefined Connection Set (11-bit COB-IDs)

CANopen assigns identifiers (**COB-IDs**, Communication Object Identifiers) from function code and node ID (1 to 127):

$$\text{COB-ID} = (\text{function code} \ll 7) + \text{Node-ID}$$

| Object | COB-ID | Direction |
| --- | --- | --- |
| NMT command | 0x000 | Master to all |
| SYNC | 0x080 | Producer to all |
| EMCY | 0x080 + Node-ID | Node to all |
| TIME | 0x100 | Producer to all |
| TPDO1 | 0x180 + Node-ID | Node to network |
| RPDO1 | 0x200 + Node-ID | Network to node |
| TPDO2 | 0x280 + Node-ID | Node to network |
| RPDO2 | 0x300 + Node-ID | Network to node |
| TPDO3 | 0x380 + Node-ID | Node to network |
| RPDO3 | 0x400 + Node-ID | Network to node |
| TPDO4 | 0x480 + Node-ID | Node to network |
| RPDO4 | 0x500 + Node-ID | Network to node |
| SDO response (server to client) | 0x580 + Node-ID | Server to client |
| SDO request (client to server) | 0x600 + Node-ID | Client to server |
| Heartbeat / node guarding | 0x700 + Node-ID | Node to network |

Lower COB-IDs have higher priority: NMT, SYNC, and EMCY outrank PDOs, which outrank SDOs, which outrank heartbeats.

#### NMT State Machine

The Network Management (NMT) master controls the state of each slave using a 2-byte CAN frame with COB-ID 0x000: byte 0 is the command specifier, byte 1 is the target node ID (0 means all nodes).

```mermaid
stateDiagram-v2
    [*] --> Initialisation
    Initialisation --> PreOperational: Boot-up message (0x700+ID)
    PreOperational --> Operational: NMT Start (0x01)
    Operational --> PreOperational: NMT Enter Pre-Operational (0x80)
    Operational --> Stopped: NMT Stop (0x02)
    PreOperational --> Stopped: NMT Stop (0x02)
    Stopped --> Operational: NMT Start (0x01)
    Stopped --> PreOperational: NMT Enter Pre-Operational (0x80)
    Operational --> Initialisation: Reset Node (0x81) / Reset Comm (0x82)
    PreOperational --> Initialisation: Reset Node (0x81) / Reset Comm (0x82)
    Stopped --> Initialisation: Reset Node (0x81) / Reset Comm (0x82)
```

| NMT state | SDO | PDO | NMT/heartbeat |
| --- | --- | --- | --- |
| Pre-operational | Yes | No | Yes |
| Operational | Yes | Yes | Yes |
| Stopped | No | No | Yes |

**NMT commands:** `0x01` Start, `0x02` Stop, `0x80` Enter Pre-Operational, `0x81` Reset Node, `0x82` Reset Communication.

**Example:** start all nodes: frame ID `0x000`, data `01 00`. Start node 5: ID `0x000`, data `01 05`.

#### Error Control: Heartbeat and Node Guarding

- **Heartbeat (preferred):** each node periodically sends a 1-byte frame (ID `0x700 + Node-ID`) containing its NMT state (`0x00` boot-up, `0x04` stopped, `0x05` operational, `0x7F` pre-operational). Consumers monitor the arrival time against a configured timeout.
- **Node guarding:** the master polls a node with a remote frame, and the node answers with its state and a toggle bit. This relies on remote frames and is less favored in modern designs.
- **Emergency (EMCY):** an 8-byte message (ID `0x080 + Node-ID`) containing a 16-bit emergency error code, the 8-bit error register (object 0x1001), and 5 bytes of manufacturer-specific data.

#### PDO: Process Data Objects

PDOs carry real-time process data without protocol overhead: up to 8 bytes in one CAN frame (all of the frame's data field is payload, no addressing or index bytes).

**Transmission types** (sub-index 2 of the PDO communication parameter):

| Value | Behavior |
| --- | --- |
| 0 | Synchronous, acyclic: sent on SYNC only if the mapped data changed |
| 1 to 240 | Synchronous, cyclic: sent every n-th SYNC |
| 252 | Synchronous, RTR-only (deprecated) |
| 253 | Asynchronous, RTR-only (deprecated) |
| 254 | Asynchronous, manufacturer-specific event |
| 255 | Asynchronous, device-profile specific event |

Additional TPDO communication parameters: **inhibit time** (minimum interval between transmissions, in 100 µs units), **event timer** (maximum time before re-sending in asynchronous mode, in ms), and **SYNC start value**.

**PDO mapping** defines which OD entries are packed into the PDO. Each mapping entry is a 32-bit value:

| Bits | Content |
| --- | --- |
| 31 to 16 | Index of mapped object |
| 15 to 8 | Sub-index |
| 7 to 0 | Length in bits |

**Example:** mapping `0x6041` (Statusword, 16 bits) followed by `0x6064` (Position actual value, 32 bits) into TPDO1 gives mapping entries `0x60410010` and `0x60640020`, so the TPDO carries 6 bytes.

**Example:** configuring TPDO1 via SDO writes (conceptual sequence):

1. Disable the PDO: set bit 31 of `0x1800:01` (COB-ID).
2. Set `0x1A00:00` = 0 (clear the mapping count).
3. Write `0x1A00:01` = `0x60410010`, `0x1A00:02` = `0x60640020`.
4. Set `0x1A00:00` = 2.
5. Set `0x1800:02` (transmission type) as required, for example 1 (every SYNC).
6. Re-enable the PDO by clearing bit 31 of `0x1800:01`.

PDOs can only be reconfigured in the pre-operational state (or with a disabled PDO), and the mapping count must be set to 0 before changing mapping entries.

#### SDO: Service Data Objects

SDO provides acyclic client-server access to any OD entry (read and write). It uses two CAN identifiers per server (request and response), and the first data byte carries the command specifier.

**Transfer modes:**

- **Expedited:** up to 4 bytes of data in one request/response pair.
- **Segmented:** larger data in 7-byte segments with a toggle bit.
- **Block transfer:** high-throughput transfer with CRC for large data such as firmware.

**Expedited upload (read) request format:** `0x40, index (LSB, MSB), sub-index, 0, 0, 0, 0`.

**Example:** read the Device Type (`0x1000:00`) from node 5:

```plaintext
Request:   ID 0x605   DATA 40 00 10 00 00 00 00 00
Response:  ID 0x585   DATA 43 00 10 00 92 01 02 00
```

The response command `0x43` indicates an expedited upload response with 4 data bytes (size indicated). The value is `0x00020192` (little-endian bytes `92 01 02 00`), which would decode as device profile number 0x0192 (402) in the low 16 bits with additional information in the upper bits. [Inference: the example value is illustrative of a CiA 402 drive, and real devices return their own values.]

**Example:** write a 16-bit value (expedited download, 2 bytes) to `0x6040:00` (Controlword) on node 5, value `0x000F`:

```plaintext
Request:   ID 0x605   DATA 2B 40 60 00 0F 00 00 00
Response:  ID 0x585   DATA 60 40 60 00 00 00 00 00
```

Command byte `0x2B` is expedited download with 2 data bytes. The response `0x60` confirms the download. An abort transfer response (command `0x80`) carries a 32-bit abort code, for example `0x06020000` (object does not exist) or `0x06010002` (attempt to write a read-only object).

#### SYNC and TIME

- **SYNC:** a periodic frame (ID `0x080`, optional counter byte) triggering synchronous PDO transmission and sampling across nodes. The cycle period is stored in object `0x1006`.
- **TIME:** distributes time of day (days since 1 January 1984 and milliseconds since midnight) for timestamping.

#### Network Boot-up and Configuration

A typical sequence:

1. Nodes power up and send a boot-up message (`0x700 + Node-ID`, data `0x00`).
2. The NMT master identifies nodes (SDO reads of `0x1000` and `0x1018`) and compares them to the expected configuration (DCF).
3. The master downloads parameters through SDO and configures PDO mapping.
4. The master sends NMT Start to move nodes to operational.
5. Cyclic PDO exchange, SYNC, and heartbeat monitoring run during operation.

#### CiA 402 Drive Profile Overview

CiA 402 defines a standard drive state machine controlled by the Controlword (`0x6040`) and reported in the Statusword (`0x6041`). Typical modes of operation (`0x6060`) include Profile Position (1), Velocity (3), Profile Torque (4), Homing (6), Interpolated Position (7), Cyclic Synchronous Position (8), Cyclic Synchronous Velocity (9), and Cyclic Synchronous Torque (10).

```mermaid
stateDiagram-v2
    [*] --> NotReadyToSwitchOn
    NotReadyToSwitchOn --> SwitchOnDisabled
    SwitchOnDisabled --> ReadyToSwitchOn: Shutdown
    ReadyToSwitchOn --> SwitchedOn: Switch On
    SwitchedOn --> OperationEnabled: Enable Operation
    OperationEnabled --> SwitchedOn: Disable Operation
    SwitchedOn --> ReadyToSwitchOn: Shutdown
    ReadyToSwitchOn --> SwitchOnDisabled: Disable Voltage
    OperationEnabled --> QuickStopActive: Quick Stop
    QuickStopActive --> SwitchOnDisabled: Disable Voltage
    OperationEnabled --> FaultReactionActive: Fault
    FaultReactionActive --> Fault
    Fault --> SwitchOnDisabled: Fault Reset
```

Typical Controlword sequence to enable a drive: write `0x0006` (Shutdown), then `0x0007` (Switch On), then `0x000F` (Enable Operation).

#### CANopen FD

CiA 1301 defines **CANopen FD**, which adapts the CANopen application layer to CAN FD: PDOs up to 64 bytes, SDO transfers with larger segments, and a different set of COB-ID assignments. [Unverified: product availability and adoption vary, and the specification has seen revisions.]

#### Example: Python CANopen Client

```python
import canopen

network = canopen.Network()
network.connect(interface="socketcan", channel="can0", bitrate=500000)

node = network.add_node(5, "drive.eds")     # EDS file describes the OD

# SDO read by name and by index
device_type = node.sdo["Device type"].raw
status = node.sdo[0x6041].raw

# SDO write
node.sdo[0x6040].raw = 0x0006              # Controlword: Shutdown

# Configure heartbeat producer to 1000 ms
node.sdo[0x1017].raw = 1000

# Switch node to operational
node.nmt.state = "OPERATIONAL"

network.disconnect()
```

### SAE J1939

#### Purpose and Standards Family

J1939 defines communication for heavy-duty on- and off-highway vehicles and machinery, including trucks, buses, tractors, construction machinery, generator sets, and marine engines.

| Document | Scope |
| --- | --- |
| J1939-11 / -12 | Physical layer (250 kbit/s twisted shielded pair / twisted unshielded pair with active termination options) |
| J1939-13 | Off-board diagnostic connector |
| J1939-14 | Physical layer at 500 kbit/s |
| J1939-15 | Reduced physical layer, 250 kbit/s, unshielded twisted pair |
| J1939-21 | Data link layer |
| J1939-31 | Network layer (bridges, routers, gateways) |
| J1939-71 | Vehicle application layer (SPN and PGN definitions) |
| J1939-73 | Diagnostics application layer |
| J1939-81 | Network management (address claiming) |
| J1939-82 | Compliance test procedures |
| J1939-84 | OBD communications compliance |

J1939 typically runs at 250 kbit/s (500 kbit/s in newer variants). It is related to ISO 11783 (ISOBUS) for agricultural equipment, NMEA 2000 for marine electronics, and the heavy-duty variants of OBD (such as ISO 27145 and WWH-OBD).

#### 29-bit Identifier Structure

J1939 uses the CAN extended frame. The 29-bit identifier is structured as:

| Field | Bits | Description |
| --- | --- | --- |
| Priority (P) | 3 | 0 (highest) to 7 (lowest); typical control messages use 3, others use 6 |
| Reserved (R) | 1 | Reserved, sent as 0 |
| Data Page (DP) | 1 | Selects page 0 or 1 of the PGN space |
| PDU Format (PF) | 8 | Determines PDU1 or PDU2 |
| PDU Specific (PS) | 8 | Destination address (PDU1) or group extension (PDU2) |
| Source Address (SA) | 8 | Address of the sender (0 to 253; 254 is the null address, 255 is the global address) |

The 18-bit **Parameter Group Number (PGN)** is formed from R, DP, PF, and PS (with PS only included for PDU2).

- **PDU1 format** ($PF < 240$): peer-to-peer or broadcast. PS is the destination address (255 for global). The PGN uses PS = 0 in its numeric value.
- **PDU2 format** ($PF \ge 240$): broadcast only. PS is the group extension, forming part of the PGN.

$$PGN = \begin{cases} (R \ll 17) + (DP \ll 16) + (PF \ll 8) & PF < 240 \\ (R \ll 17) + (DP \ll 16) + (PF \ll 8) + PS & PF \ge 240 \end{cases}$$



$$ID_{29} = (P \ll 26) + (R \ll 25) + (DP \ll 24) + (PF \ll 16) + (PS \ll 8) + SA$$

**Example 1 (PDU2, broadcast):** Electronic Engine Controller 1 (EEC1), PGN 61444 (`0xF004`), priority 3, from the engine at source address 0:

- PF = `0xF0`, PS = `0x04`, DP = 0, R = 0.
- $ID_{29} = (3 \ll 26) + (0xF0 \ll 16) + (0x04 \ll 8) + 0 = 0x0CF00400$.

**Example 2 (PDU1, destination-specific):** a request message (PGN 59904, `0xEA00`) sent with priority 6 from address `0x25` to address `0x00`:

- PF = `0xEA`, PS = destination = `0x00`, SA = `0x25`.
- $ID_{29} = (6 \ll 26) + (0xEA \ll 16) + (0x00 \ll 8) + 0x25 = 0x18EA0025$.

```python
def j1939_id(priority: int, pgn: int, sa: int, da: int = 0xFF) -> int:
    """Build a 29-bit J1939 identifier from priority, PGN, source and destination address."""
    pf = (pgn >> 8) & 0xFF
    if pf < 240:                      # PDU1: PS holds the destination address
        pgn_field = (pgn & 0x3FF00) | (da & 0xFF)
    else:                             # PDU2: PS is part of the PGN
        pgn_field = pgn & 0x3FFFF
    return ((priority & 0x7) \<\< 26) | (pgn_field << 8) | (sa & 0xFF)

def j1939_decode(can_id: int):
    """Split a 29-bit identifier into priority, PGN, source and destination address."""
    priority = (can_id \>\> 26) & 0x7
    sa = can_id & 0xFF
    pf = (can_id >> 16) & 0xFF
    ps = (can_id >> 8) & 0xFF
    dp_r = (can_id >> 24) & 0x3
    if pf < 240:
        pgn, da = (dp_r \<\< 16) | (pf << 8), ps
    else:
        pgn, da = (dp_r << 16) | (pf << 8) | ps, 0xFF
    return priority, pgn, sa, da

print(hex(j1939_id(3, 0xF004, 0x00)))   # 0xcf00400
print(j1939_decode(0x0CF00400))          # (3, 61444, 0, 255)
```

**Output:**

```plaintext
0xcf00400
(3, 61444, 0, 255)
```

#### Parameter Groups, SPNs, and Scaling

A **Parameter Group (PG)** is a set of signals sent in one message, identified by a PGN. Each signal is a **Suspect Parameter Number (SPN)** with defined start bit, length, resolution, offset, and range. The physical value is:

$$\text{value} = \text{raw} \cdot \text{resolution} + \text{offset}$$

**Example: EEC1 (PGN 61444, 8 bytes, 10 ms nominal repetition rate):**

| SPN | Signal | Start byte | Length | Resolution | Offset |
| --- | --- | --- | --- | --- | --- |
| 899 | Engine torque mode | 1 (bits 1 to 4) | 4 bits | 1 | 0 |
| 512 | Driver's demand engine, percent torque | 2 | 8 bits | 1 %/bit | -125 % |
| 513 | Actual engine, percent torque | 3 | 8 bits | 1 %/bit | -125 % |
| 190 | Engine speed | 4 to 5 | 16 bits | 0.125 rpm/bit | 0 |

**Example:** frame `0CF00400#F37D7D6A0F000000` decodes engine speed from bytes 4 and 5 (`0x6A`, `0x0F`), which is the little-endian value `0x0F6A` = 3946 raw, so speed = $3946 \cdot 0.125 = 493.25$ rpm. Actual torque: byte 3 = `0x7D` = 125, so $125 - 125 = 0\%$. [Inference: the example frame is constructed for illustration; verify SPN positions against J1939-71 for the revision in use.]

Special raw values: `0xFF` (or `0xFFFF`, etc.) means "not available," `0xFE` means "error," and the range just below indicates reserved values.

#### Transport Protocol for Multi-Packet Messages

A J1939 data field is 8 bytes. Messages up to 1785 bytes use the **Transport Protocol (TP)** in J1939-21 (9 bytes of 8 data = up to 255 packets of 7 bytes).

- **BAM (Broadcast Announce Message):** `TP.CM_BAM` (PGN 60416, `0xEC00`) announces the transfer to the global address, followed by `TP.DT` (PGN 60160, `0xEB00`) packets with 50 to 200 ms spacing. There is no flow control.
- **RTS/CTS (Connection-Mode Data Transfer):** the sender sends `TP.CM_RTS`, the receiver replies with `TP.CM_CTS` (granting a number of packets), the sender transmits `TP.DT` packets, and the receiver concludes with `TP.CM_EndOfMsgACK`. Either side can abort with `TP.Conn_Abort`.
- **ETP (Extended Transport Protocol):** for payloads up to about 117 MB, using PGNs `0xC800` (ETP.CM) and `0xC700` (ETP.DT).

Packet count for a payload of $n$ bytes:

$$N_{packets} = \left\lceil \frac{n}{7} \right\rceil$$

**Example:** a 20-byte message needs $\lceil 20/7 \rceil = 3$ data transfer packets.

```mermaid
sequenceDiagram
    participant S as Sender
    participant R as Receiver
    S-\>\>R: TP.CM_RTS (size, packets, PGN)
    R->>S: TP.CM_CTS (packets allowed, next packet)
    S->>R: TP.DT seq 1
    S->>R: TP.DT seq 2
    S->>R: TP.DT seq 3
    R->>S: TP.CM_EndOfMsgACK
```

#### Address Claiming

J1939 nodes claim a source address dynamically (J1939-81), supporting plug-and-play behavior and multiple ECUs of the same type.

1. Each ECU has a 64-bit **NAME** (arbitrary address capable flag, industry group, vehicle system, function, manufacturer code, identity number, and others).
2. After power-up, the ECU sends an **Address Claimed** message (PGN 60928, `0xEE00`) with its preferred source address and its NAME as payload.
3. If two ECUs claim the same address, the one with the numerically **lower NAME** wins and keeps the address. The loser either claims another address (if arbitrary-address-capable) or sends **Cannot Claim Address** from source address 254.
4. Other nodes can request claims with a **Request for Address Claimed** (PGN 59904 requesting PGN 60928).

After claiming, a node waits 250 ms before sending other messages (except when claiming a well-known address). [Inference: some implementations apply timing details differently.]

#### Diagnostics (J1939-73)

- **DM1 (Active Diagnostic Trouble Codes, PGN 65226):** broadcast every 1 s while faults are active, containing lamp status and a list of DTCs. Each **DTC** is 4 bytes: SPN (19 bits), FMI (Failure Mode Identifier, 5 bits), conversion method bit, and occurrence count (7 bits).
- **DM2 (Previously Active DTCs, PGN 65227)**, **DM3 (Clear previous DTCs)**, **DM11 (Clear active DTCs)**, **DM5 (Diagnostic readiness)**, and others cover the diagnostic workflow.
- Multi-DTC messages exceed 8 bytes and use the transport protocol.

Example `candump` with decode logic:

```python
def decode_dtc(b0, b1, b2, b3):
    spn = b0 | (b1 \<\< 8) | ((b2 \>\> 5) \<\< 16)   # 19-bit SPN (bits 8..6 of byte 3 are the MSBs)
    fmi = b2 & 0x1F                              # 5-bit FMI
    cm  = (b3 \>\> 7) & 0x1                        # conversion method
    oc  = b3 & 0x7F                              # occurrence counter
    return spn, fmi, cm, oc

print(decode_dtc(0x6E, 0x00, 0x04, 0x01))   # SPN 110 (coolant temp), FMI 4, OC 1
```

**Output:** `(110, 4, 0, 1)`. SPN 110 is Engine Coolant Temperature, and FMI 4 means voltage below normal or shorted to low source.

#### Python J1939 Example (python-can)

```python
import can

bus = can.Bus(interface="socketcan", channel="can0", bitrate=250000)

# Request EEC1 (PGN 61444 = 0x00F004) from the engine: Request PGN 59904 (0xEA00)
request_id = (6 \<\< 26) | (0xEA << 16) | (0x00 << 8) | 0x25     # to DA 0x00, from SA 0x25
payload = bytes([0x04, 0xF0, 0x00])                             # requested PGN, little-endian
bus.send(can.Message(arbitration_id=request_id, data=payload, is_extended_id=True))

while True:
    msg = bus.recv(timeout=1.0)
    if msg is None:
        break
    pgn = (msg.arbitration_id \>\> 8) & 0x3FFFF
    if pgn == 0xF004:
        raw_rpm = msg.data[3] | (msg.data[4] << 8)
        print(f"Engine speed: {raw_rpm * 0.125:.2f} rpm")
        break
```

### Protocol Comparison

| Aspect | Raw CAN | CANopen | J1939 |
| --- | --- | --- | --- |
| Identifier | 11 or 29 bit, user-defined | 11-bit COB-ID (function code + node ID) | 29-bit (priority, PGN, source address) |
| Addressing | Message-based (content identifiers) | Node ID 1 to 127 | Source address 0 to 253, dynamic claiming |
| Typical bit rates | Up to 1 Mbit/s (classical) | 10 kbit/s to 1 Mbit/s | 250 kbit/s (500 kbit/s variants) |
| Max data per frame | 8 (classical), 64 (FD) | 8 (classical) | 8 |
| Large data transfer | None | SDO segmented or block | TP (BAM, RTS/CTS), ETP |
| Configuration | Application-defined | Object Dictionary, EDS/DCF | Fixed standardized PGN/SPN database, proprietary PGNs |
| Network management | None | NMT, heartbeat | Address claiming |
| Master concept | None | NMT master | None (peer-based) |
| Typical domain | Embedded buses | Factory and machine automation, medical, lifts | Trucks, off-highway, power generation, marine |

### Design Practice and Troubleshooting

**Key Points**

- **Identifier planning:** reserve low identifiers for safety and control messages and high identifiers for diagnostics and bulk data. In CANopen, rely on the predefined connection set or document any custom COB-ID allocation.
- **Termination:** verify about $60\ \Omega$ across CAN_H and CAN_L with power off. A reading of about $120\ \Omega$ indicates a missing terminator, and values well below 60 Ω indicate extra terminators or a short.
- **Grounding and shielding:** connect the shield at one or few defined points, and keep ground potential differences within the transceiver common-mode range.
- **Bit timing consistency:** all nodes must use the same bit rate and a compatible sample point. Mismatches typically cause error frames and nodes entering error-passive or bus-off.
- **Bus-off handling:** implement controlled recovery with back-off, and log the event.
- **Tools:** CAN analyzers, `candump` and `cansniffer` (SocketCAN), oscilloscope with CAN decode, and J1939 or CANopen protocol analyzers.
- **Timing validation:** compute worst-case response times with the analysis above and confirm by measurement under peak load.

**Common failure symptoms:**

| Symptom | Likely cause |
| --- | --- |
| Constant error frames | Bit rate mismatch, wiring fault, missing termination |
| Node stuck in bus-off | Persistent physical fault or faulty transceiver |
| SDO abort `0x05040000` | SDO protocol timed out |
| PDO not received | Node not in operational state, wrong mapping, or COB-ID mismatch |
| J1939 address conflicts | Duplicate source addresses or incorrect NAME configuration |
| Missing multi-packet data | Transport protocol timing violations or missing CTS |

### Security and Safety Considerations

- CAN, CANopen, and J1939 have no built-in authentication or encryption. Any node on the bus can send any identifier. [Inference: this is the case for the base specifications and most deployments.]
- Mitigations include network segmentation, secure gateways, physical access control, intrusion detection on CAN traffic, and message authentication at higher layers (for example **SecOC** in AUTOSAR, or the CiA 1302 / J1939-91 security efforts). [Unverified: adoption and maturity of J1939 and CANopen security extensions vary.]
- For functional safety, **CANopen Safety** (EN 50325-5, CiA 304, also known as SRDO) provides safety-related data objects using redundant, inverted transmission. In the J1939 domain, safety functions usually rely on application-level mechanisms such as counters and checksums, since the base protocol provides no black-channel layer.

### Conclusion

CAN supplies a robust, priority-arbitrated, multi-master broadcast bus with strong error detection and fault confinement. CANopen layers an object dictionary, standardized communication services, and device profiles on top, which makes it a natural fit for modular machine and drive automation. J1939 layers a PGN and SPN data model, dynamic address claiming, and a transport protocol on the 29-bit identifier, which fits vehicles and mobile machinery. Mastering bit timing, arbitration, the COB-ID or PGN identifier mapping, and worst-case response-time analysis lets engineers design reliable and predictable CAN-based CPS networks.

**Related Topics**

- CAN FD, CAN XL, and signal improvement capability (SIC) transceivers
- CiA 402 motion control modes (cyclic synchronous position, velocity, torque) and EtherCAT CoE
- CANopen safety (SRDO) and functional safety standards (IEC 61508, ISO 13849)
- ISOBUS (ISO 11783) and NMEA 2000 as J1939 derivatives
- Automotive diagnostics: UDS (ISO 14229) over CAN-TP (ISO 15765-2) and OBD-II
- CAN network security: SecOC, intrusion detection, and gateway filtering
- Real-time schedulability analysis of CAN message sets
- IO-Link and other device-level communication protocols