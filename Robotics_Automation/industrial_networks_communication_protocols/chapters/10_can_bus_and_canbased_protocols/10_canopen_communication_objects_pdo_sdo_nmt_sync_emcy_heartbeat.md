## CANopen Communication Objects (PDO, SDO, NMT, SYNC, EMCY, Heartbeat)


### Overview

CANopen (CiA 301, also published as EN 50325-4) is a higher-layer protocol built on CAN. Its communication model is expressed through **communication objects (COBs)**: CAN frames whose 11-bit identifier (the **COB-ID**) selects the service. Each COB type serves a different purpose:

| COB | Purpose | Model |
| --- | --- | --- |
| **NMT** | Control node state (start, stop, reset) | Master/slave, unconfirmed |
| **SYNC** | Trigger simultaneous sampling and transmission | Producer/consumer |
| **TIME** | Distribute time of day | Producer/consumer |
| **EMCY** | Report device faults | Producer/consumer |
| **PDO** | Real-time process data | Producer/consumer, unconfirmed |
| **SDO** | Configuration and diagnostic access to the Object Dictionary | Client/server, confirmed |
| **Heartbeat / Node Guarding** | Monitor node presence and state | Producer/consumer (or master polling) |

Every COB either reads or writes entries of the device's **Object Dictionary (OD)**, a table addressed by a 16-bit index and an 8-bit sub-index, or transports data mapped from it. The communication parameters of each COB live in the communication profile area (indices 0x1000 to 0x1FFF).

**Key Points**

- The predefined connection set derives the COB-ID as $\text{COB-ID} = \text{function code} \times 128 + \text{node-ID}$, with node-IDs from 1 to 127.
- Lower COB-IDs win CAN arbitration, so NMT, SYNC, and EMCY have the highest priority, followed by PDOs, then SDOs, then Heartbeat.
- PDOs carry data with no protocol overhead; SDOs are confirmed and carry addressing information.
- Node state (NMT) gates which COBs a node may use: PDOs only in Operational, SDOs in Pre-operational and Operational.
- All multi-byte values are transmitted **little endian**.

---

### Refresher: Object Dictionary and COB-ID Allocation

The **Object Dictionary** is the indexed database of every parameter, variable, and function a CANopen device exposes. Communication parameters occupy 0x1000 to 0x1FFF, manufacturer-specific objects 0x2000 to 0x5FFF, and standardized device-profile objects 0x6000 to 0x9FFF.

The **predefined connection set** splits the 11-bit CAN identifier into a 4-bit function code (most significant bits) and a 7-bit node-ID:

| Object | COB-ID (hex) | Direction |
| --- | --- | --- |
| NMT command | 0x000 | Master to slaves |
| SYNC | 0x080 | Producer to consumers |
| EMCY | 0x080 + node-ID | Device to network |
| TIME | 0x100 | Producer to consumers |
| TPDO1 | 0x180 + node-ID | Device to network |
| RPDO1 | 0x200 + node-ID | Network to device |
| TPDO2 | 0x280 + node-ID | Device to network |
| RPDO2 | 0x300 + node-ID | Network to device |
| TPDO3 | 0x380 + node-ID | Device to network |
| RPDO3 | 0x400 + node-ID | Network to device |
| TPDO4 | 0x480 + node-ID | Device to network |
| RPDO4 | 0x500 + node-ID | Network to device |
| SDO response (server to client) | 0x580 + node-ID | Device to client |
| SDO request (client to server) | 0x600 + node-ID | Client to device |
| Heartbeat / boot-up / node guarding | 0x700 + node-ID | Device to network |

PDO and SDO directions are named from the **device's** point of view: a Transmit PDO (TPDO) is sent by the device, and a Receive PDO (RPDO) is received by it.

**COB-ID priority map (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="monospace" font-size="12">
<title>CANopen COB-ID Priority Map (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-weight="bold">CANopen COB-ID Priority Map (svg_diagram)</text>
<text x="20" y="50">Highest priority (lowest COB-ID)</text>
<rect x="20" y="60" width="720" height="26" fill="#fadbd8" stroke="#c0392b" />
<text x="380" y="78" text-anchor="middle">NMT 0x000</text>
<rect x="20" y="86" width="720" height="26" fill="#fdebd0" stroke="#b9770e" />
<text x="380" y="104" text-anchor="middle">SYNC 0x080 / EMCY 0x081-0x0FF</text>
<rect x="20" y="112" width="720" height="26" fill="#fef9e7" stroke="#b7950b" />
<text x="380" y="130" text-anchor="middle">TIME 0x100</text>
<rect x="20" y="138" width="720" height="52" fill="#d5f5e3" stroke="#1e8449" />
<text x="380" y="168" text-anchor="middle">PDOs 0x180-0x57F (TPDO1..4, RPDO1..4)</text>
<rect x="20" y="190" width="720" height="26" fill="#d6eaf8" stroke="#1f4e9c" />
<text x="380" y="208" text-anchor="middle">SDO 0x580-0x67F</text>
<rect x="20" y="216" width="720" height="26" fill="#e8daef" stroke="#6c3483" />
<text x="380" y="234" text-anchor="middle">Heartbeat / Node Guarding 0x700-0x77F</text>
<text x="20" y="270">Lowest priority (highest COB-ID)</text>
</svg>

---

### Network Management (NMT)

#### NMT State Machine

NMT controls the lifecycle of every node. The NMT master commands the state of NMT slaves.

```mermaid
stateDiagram-v2
    [*] --> Initialisation: Power on / reset
    Initialisation --> PreOperational: Boot-up message sent
    PreOperational --> Operational: Start (0x01)
    Operational --> PreOperational: Enter Pre-operational (0x80)
    PreOperational --> Stopped: Stop (0x02)
    Operational --> Stopped: Stop (0x02)
    Stopped --> Operational: Start (0x01)
    Stopped --> PreOperational: Enter Pre-operational (0x80)
    Operational --> Initialisation: Reset node / Reset communication
    PreOperational --> Initialisation: Reset node / Reset communication
    Stopped --> Initialisation: Reset node / Reset communication
```

**Services permitted per state**

| Service | Initialisation | Pre-operational | Operational | Stopped |
| --- | --- | --- | --- | --- |
| NMT command reception |  | Yes | Yes | Yes |
| Boot-up message | Sent once at exit |  |  |  |
| Heartbeat / node guarding |  | Yes | Yes | Yes |
| SDO |  | Yes | Yes |  |
| SYNC / TIME |  | Yes | Yes |  |
| EMCY |  | Yes | Yes |  |
| PDO |  |  | Yes |  |

#### NMT Command Frame

- COB-ID: **0x000**, DLC = 2, sent by the NMT master, unconfirmed.
- Byte 0: command specifier. Byte 1: target node-ID (0 = all nodes).

| Command specifier | Meaning |
| --- | --- |
| 0x01 | Start remote node (Operational) |
| 0x02 | Stop remote node (Stopped) |
| 0x80 | Enter Pre-operational |
| 0x81 | Reset node (full application reset and re-initialisation) |
| 0x82 | Reset communication (reinitialise communication parameters only) |

**Example: Start node 5, then all nodes**



```
COB-ID 0x000, DLC 2: 01 05
COB-ID 0x000, DLC 2: 01 00
```

**Output**: node 5 enters Operational; the second frame starts every node on the network.

#### Boot-Up Message

After initialisation, a node sends one frame on **0x700 + node-ID** with DLC = 1 and data `0x00`, then enters Pre-operational. The NMT master uses this frame to detect newly powered or reset nodes.

---

### SYNC Object

The SYNC producer periodically broadcasts a high-priority frame that consumers use as a common time reference.

| Property | Value |
| --- | --- |
| Default COB-ID | 0x080 |
| Payload | Empty (DLC = 0), or optionally one counter byte in newer CiA 301 revisions |
| Configuration | Object 0x1005 (COB-ID SYNC, bit 30 = this node is the producer), 0x1006 (communication cycle period in µs), 0x1007 (synchronous window length), 0x1019 (synchronous counter overflow value) |

**Behavior**

- Synchronous TPDOs sample and transmit their data on receipt of SYNC.
- Synchronous RPDOs are buffered on reception and applied to outputs at the next SYNC.
- The result is a coherent snapshot of many nodes at the same instant, which is important for multi-axis motion control.

Producer timing is driven by a local timer, so jitter on SYNC transmission can be affected by bus load and by a lower-priority frame already in transmission when the SYNC is due (arbitration is non-preemptive). The exact jitter varies with bit rate and traffic.

**Example: SYNC period of 10 ms**

Write 10000 (0x2710) to object 0x1006 sub-index 0 on the SYNC producer:



```
COB-ID 0x601, DLC 8: 23 06 10 00 10 27 00 00
```

The command specifier 0x23 selects an expedited download of 4 bytes. The producer must also have bit 30 of 0x1005 set.

---

### Process Data Objects (PDO)

PDOs transport real-time process data. The 8-byte CAN data field (classical CAN) holds only mapped data: there is no index, sub-index, or length information in the frame, so the meaning of the bytes is defined entirely by prior configuration. PDOs are unconfirmed and use the producer/consumer model, so any number of consumers can receive one TPDO.

#### PDO Objects in the OD

| Index range | Contents |
| --- | --- |
| 0x1400 to 0x15FF | RPDO communication parameters |
| 0x1600 to 0x17FF | RPDO mapping parameters |
| 0x1800 to 0x19FF | TPDO communication parameters |
| 0x1A00 to 0x1BFF | TPDO mapping parameters |

Only the first four PDOs per direction have default COB-IDs. Additional PDOs require the COB-ID to be assigned explicitly.

#### Communication Parameters

| Sub-index | Name | Description |
| --- | --- | --- |
| 0x01 | COB-ID | CAN identifier; bit 31 = PDO invalid (not used), bit 30 = RTR not allowed |
| 0x02 | Transmission type | Trigger behavior (table below) |
| 0x03 | Inhibit time | Minimum time between two transmissions, in units of 100 µs |
| 0x05 | Event timer | Maximum time between transmissions for event-driven PDOs, in ms |
| 0x06 | SYNC start value | Number of SYNC messages to skip before the first cyclic transmission |

#### Transmission Types

| Value | Behavior |
| --- | --- |
| 0 | Synchronous, acyclic: sent on SYNC only if mapped data changed |
| 1 to 240 | Synchronous, cyclic: sent on every n-th SYNC |
| 241 to 251 | Reserved |
| 252 | Synchronous, RTR only: sampled on SYNC, sent on remote request |
| 253 | Asynchronous, RTR only: sampled and sent on remote request |
| 254 | Asynchronous, manufacturer-specific event |
| 255 | Asynchronous, device-profile-specific event (for example, a value change) |

Remote-request PDO types (252, 253) are marked as deprecated in recent CiA 301 revisions, and remote frames do not exist in CAN FD, so new designs generally use event timers or SYNC instead.

#### PDO Mapping

Each entry in a mapping object is a 32-bit value:

| Bits 31 to 16 | Bits 15 to 8 | Bits 7 to 0 |
| --- | --- | --- |
| Object index | Object sub-index | Length in bits |

Sub-index 0 of the mapping object holds the number of mapped entries.

**Example: TPDO1 for a drive**

Map statusword 0x6041 (16 bits) and actual position 0x6064 (32 bits) into TPDO1 (mapping object 0x1A00):

| Sub-index | Value | Meaning |
| --- | --- | --- |
| 0x00 | 2 | Two mapped objects |
| 0x01 | 0x60410010 | Index 0x6041, sub 0x00, 16 bits |
| 0x02 | 0x60640020 | Index 0x6064, sub 0x00, 32 bits |

Resulting frame (node 5, COB-ID 0x185, DLC 6):



```
COB-ID 0x185, DLC 6: 37 02 10 27 00 00
```

Bytes 0 to 1 = statusword 0x0237, bytes 2 to 5 = position 0x00002710 (10000), both little endian.

**Required reconfiguration order**

1. Invalidate the PDO: set bit 31 of the COB-ID (for example 0x1800 sub 1).
2. Set sub-index 0 of the mapping object to 0.
3. Write the mapping entries to sub-indices 1 to n.
4. Set sub-index 0 of the mapping object to n.
5. Re-validate the PDO by clearing bit 31 of the COB-ID.

Remap while the node is in Pre-operational. Many implementations reject mapping changes in Operational.

#### Synchronous PDO Exchange

```mermaid
sequenceDiagram
    participant S as SYNC Producer
    participant N1 as Node 1 (TPDO1, type 1)
    participant N2 as Node 2 (TPDO1, type 1)
    participant C as Controller (RPDO consumer)
    S->>N1: SYNC 0x080
    S->>N2: SYNC 0x080
    Note over N1,N2: Inputs sampled at the SYNC instant
    N1->>C: TPDO1 0x181
    N2->>C: TPDO1 0x182
    Note over C: Both values refer to the same instant
```

#### Event-Driven PDOs and Bus Load

For asynchronous PDOs (types 254 and 255), the inhibit time and event timer limit traffic:

- **Inhibit time** prevents a rapidly changing value from flooding the bus.
- **Event timer** guarantees a periodic transmission even when the value does not change, so consumers can detect stale data.

With an inhibit time $t_{inh}$, the maximum PDO rate of that object is

$$f_{max} = \frac{1}{t_{inh}}$$

For example, an inhibit time value of 50 (5 ms) limits the PDO to 200 frames per second.

**Bus load estimate**

$$\text{Load} = \frac{\sum_i C_i / T_i}{1} \times 100\%$$

where $C_i$ is the worst-case transmission time of message $i$ (including stuff bits) and $T_i$ is its period. A classical CAN frame with 8 data bytes has at most 135 bit times (base format, worst-case stuffing), which is 270 µs at 500 kbit/s.

**Example: 10 TPDOs of 8 bytes each at 10 ms on a 500 kbit/s bus**

$$\text{Load} = 10 \times \frac{270\ \mu s}{10\ ms} \times 100\% = 27\%$$

This is a worst-case figure; average stuffing reduces the real load.

---

### Service Data Objects (SDO)

SDOs give confirmed, addressed access to any OD entry, and are used for configuration, parameter access, diagnostics, and firmware transfer. They are not intended for time-critical data.

- The **client** sends a request on **0x600 + server node-ID**; the **server** replies on **0x580 + server node-ID**.
- Each request identifies the entry by its 16-bit index and 8-bit sub-index (except within segments).
- Every frame has DLC = 8, and the first byte is the **command specifier** encoding the transfer type.
- SDO server parameters are in 0x1200 to 0x127F; client parameters in 0x1280 to 0x12FF. Node-ID-based default channel exists on every device (0x1200).

#### Transfer Types

| Type | Data size | Description |
| --- | --- | --- |
| **Expedited** | 1 to 4 bytes | Data carried in the initiate frame itself (one request, one response) |
| **Segmented** | More than 4 bytes | Initiate frame, then 7-byte segments alternating a toggle bit, each confirmed |
| **Block** | Large data | Optional; groups of up to 127 segments per acknowledgement, with optional CRC, for higher throughput |

#### Expedited Transfer Frames

Frame layout (both directions):

| Byte | 0 | 1 | 2 | 3 | 4 to 7 |
| --- | --- | --- | --- | --- | --- |
| Content | Command specifier | Index low | Index high | Sub-index | Data (little endian) |

| Operation | Client request specifier | Server response specifier |
| --- | --- | --- |
| Download (write), 1 byte | 0x2F | 0x60 |
| Download (write), 2 bytes | 0x2B | 0x60 |
| Download (write), 3 bytes | 0x27 | 0x60 |
| Download (write), 4 bytes | 0x23 | 0x60 |
| Upload (read) request | 0x40 | 0x4F / 0x4B / 0x47 / 0x43 (1 / 2 / 3 / 4 bytes) |
| Abort | 0x80 | 0x80 |

**Example: Read the device type (0x1000:00) of node 5**



```
Request  COB-ID 0x605, DLC 8: 40 00 10 00 00 00 00 00
Response COB-ID 0x585, DLC 8: 43 00 10 00 92 01 02 00
```

**Output**: data bytes `92 01 02 00` (little endian) give 0x00020192; the lower 16 bits (0x0192 = 402) indicate device profile CiA 402.

**Example: Write the producer heartbeat time (0x1017) = 1000 ms**



```
Request  COB-ID 0x605, DLC 8: 2B 17 10 00 E8 03 00 00
Response COB-ID 0x585, DLC 8: 60 17 10 00 00 00 00 00
```

#### Segmented Transfer

```mermaid
sequenceDiagram
    participant Cl as SDO Client
    participant Sv as SDO Server
    Cl->>Sv: Initiate download (index, sub-index, size)
    Sv-->>Cl: Initiate response
    Cl->>Sv: Segment 1 (toggle = 0, 7 bytes)
    Sv-->>Cl: Confirm (toggle = 0)
    Cl->>Sv: Segment 2 (toggle = 1, 7 bytes)
    Sv-->>Cl: Confirm (toggle = 1)
    Cl->>Sv: Last segment (c = 1, remaining bytes)
    Sv-->>Cl: Confirm
```

Each segment carries up to 7 data bytes, a toggle bit that alternates per segment (a repeated value is an error), and a "last segment" flag (c bit). The efficiency is at most $7/16 \approx 44\%$ of bus bits carrying payload, since each segment needs its own confirmation frame.

#### SDO Abort Codes

An error is signalled with a frame whose first byte is 0x80, followed by index, sub-index, and a 32-bit abort code.

| Abort code | Meaning |
| --- | --- |
| 0x05030000 | Toggle bit not alternated |
| 0x05040000 | SDO protocol timed out |
| 0x05040001 | Command specifier invalid or unknown |
| 0x06010000 | Unsupported access to an object |
| 0x06010001 | Attempt to read a write-only object |
| 0x06010002 | Attempt to write a read-only object |
| 0x06020000 | Object does not exist |
| 0x06040041 | Object cannot be mapped to the PDO |
| 0x06070010 | Data type or length does not match |
| 0x06090011 | Sub-index does not exist |
| 0x06090030 | Value range exceeded |
| 0x08000020 | Data cannot be transferred or stored (application) |
| 0x08000022 | Data cannot be transferred because of device state |

---

### Emergency Object (EMCY)

A device sends an EMCY frame once when an internal error occurs.

| Property | Value |
| --- | --- |
| COB-ID | 0x080 + node-ID (configurable in object 0x1014) |
| DLC | 8 |
| Inhibit time | Object 0x1015 (units of 100 µs) |

**Frame layout**

| Byte | Content |
| --- | --- |
| 0 to 1 | Emergency error code (EEC), little endian |
| 2 | Error register (copy of object 0x1001) |
| 3 to 7 | Manufacturer-specific error information |

| EEC range | Category |
| --- | --- |
| 0x0000 | Error reset or no error |
| 0x1000 | Generic error |
| 0x2000 to 0x2FFF | Current |
| 0x3000 to 0x3FFF | Voltage |
| 0x4000 to 0x4FFF | Temperature |
| 0x5000 to 0x5FFF | Device hardware |
| 0x6000 to 0x6FFF | Device software |
| 0x8000 to 0x8FFF | Monitoring (for example 0x8130 heartbeat error) |
| 0xFF00 to 0xFFFF | Device-specific |

**Error register (object 0x1001) bits**

| Bit | Meaning |
| --- | --- |
| 0 | Generic |
| 1 | Current |
| 2 | Voltage |
| 3 | Temperature |
| 4 | Communication |
| 5 | Device-profile specific |
| 6 | Reserved (always 0) |
| 7 | Manufacturer specific |

**Behavior**

- A new EMCY is sent when a new error appears; it is not repeated while the error persists.
- When all errors are cleared, the device sends an EMCY with EEC = 0x0000 and error register = 0.
- The history is stored in object 0x1003 (pre-defined error field), where sub-index 0 holds the number of stored errors and writing 0 to it clears the history.

**Example: Overcurrent on node 5**



```
COB-ID 0x085, DLC 8: 10 23 03 00 00 00 00 00
```

EEC = 0x2310 (current, device output side), error register = 0x03 (generic and current bits set).

---

### Error Control: Heartbeat and Node Guarding

#### Heartbeat

Each producer sends a periodic 1-byte frame:

| Property | Value |
| --- | --- |
| COB-ID | 0x700 + node-ID |
| DLC | 1 |
| Producer configuration | Object 0x1017 (producer heartbeat time in ms; 0 = disabled) |
| Consumer configuration | Object 0x1016 (array; each entry = node-ID in bits 23 to 16, timeout in ms in bits 15 to 0) |

| State value | Meaning |
| --- | --- |
| 0x00 | Boot-up |
| 0x04 | Stopped |
| 0x05 | Operational |
| 0x7F | Pre-operational |

If a consumer does not receive a heartbeat from a monitored node within its timeout, it raises a heartbeat-consumer error (typically reported via EMCY 0x8130 and handled by the application, for example with a fail-safe reaction).

**Example: Node 5 produces a heartbeat every 500 ms; node 1 monitors it with a 1500 ms timeout**

Write 500 (0x1F4) to 0x1017 on node 5, and on node 1 write 0x00050 5DC (node-ID 5 in bits 23 to 16, timeout 0x05DC = 1500) to 0x1016 sub-index 1:



```
Node 5 SDO: 2B 17 10 00 F4 01 00 00
Node 1 SDO: 23 16 10 01 DC 05 05 00
```

A timeout of about three heartbeat periods tolerates the loss of one or two frames without a false alarm.

#### Node Guarding (Legacy)

The NMT master polls each node with a **remote frame** (RTR) on 0x700 + node-ID. The node replies with 1 byte: bit 7 is a **toggle bit** that alternates on every reply, and bits 6 to 0 hold the NMT state.

- Configured by the guard time (object 0x100C) and life time factor (0x100D); the node monitors the master's requests with a "life time" $= \text{guard time} \times \text{life time factor}$.
- It relies on remote frames, so it is unavailable in CAN FD and CAN XL, and it adds polling traffic.
- **Heartbeat and node guarding must not be active on the same node at the same time.** If the heartbeat producer time is non-zero, the heartbeat takes precedence.

| Aspect | Heartbeat | Node Guarding |
| --- | --- | --- |
| Traffic | One frame per node per period | Request plus response per node |
| Initiator | Producer | NMT master |
| Uses RTR | No | Yes |
| Detects master failure | Via consumer entries in other nodes | Yes, via life time |
| Recommended for new designs | Yes | No |

---

### TIME Object (Brief)

The TIME object (COB-ID 0x100 by default, configured in object 0x1012) distributes time of day as a 6-byte frame: a 28-bit count of milliseconds since midnight and a 16-bit count of days since 1 January 1984. It gives coarse time alignment of events across nodes and is not a precision synchronization mechanism.

---

### Implementation Examples

#### Traffic Generation with can-utils

```bash
sudo ip link set can0 type can bitrate 500000
sudo ip link set can0 up

# NMT: start all nodes
cansend can0 000#0100

# SDO: read device type of node 5
cansend can0 605#4000100000000000

# SDO: write producer heartbeat time (1000 ms) on node 5
cansend can0 605#2B171000E8030000

# SYNC (empty frame)
cansend can0 080#

# Watch all traffic
candump can0
```

**Output** (example):



```
  can0  705   [1]  00
  can0  605   [8]  40 00 10 00 00 00 00 00
  can0  585   [8]  43 00 10 00 92 01 02 00
  can0  080   [0]
  can0  185   [6]  37 02 10 27 00 00
  can0  705   [1]  05
```

#### Python with python-canopen

```python
import canopen

network = canopen.Network()
network.connect(channel="can0", interface="socketcan", bitrate=500000)
node = network.add_node(5, "device.eds")

# NMT
node.nmt.state = "PRE-OPERATIONAL"

# SDO read and write
print("Device type:", hex(node.sdo[0x1000].raw))
node.sdo[0x1017].raw = 500          # heartbeat producer time (ms)

# TPDO1: asynchronous, 100 ms event timer
node.tpdo.read()
node.tpdo[1].clear()
node.tpdo[1].add_variable(0x6041, 0)   # statusword
node.tpdo[1].add_variable(0x6064, 0)   # actual position
node.tpdo[1].trans_type = 254
node.tpdo[1].event_timer = 100
node.tpdo[1].enabled = True
node.tpdo.save()

# SYNC producer at 10 ms
network.sync.start(0.01)

# Heartbeat and EMCY monitoring
node.emcy.add_callback(lambda e: print("EMCY:", hex(e.code)))
node.nmt.add_hearbeat_callback = None  # illustrative; API varies by version

node.nmt.state = "OPERATIONAL"
network.disconnect()
```

**Output** (example):



```
Device type: 0x20192
```

Library method names differ between versions of `python-canopen`, so check the installed release. A production application should also stop the SYNC producer before disconnecting.

#### C Sketch: Decoding a Received CANopen Frame

```c
#include <stdint.h>
#include <stdio.h>

static void classify(uint16_t cob_id, const uint8_t *d, uint8_t dlc) {
    uint16_t fc  = cob_id & 0x780;   /* function code bits */
    uint8_t  nid = cob_id & 0x07F;   /* node-ID bits */

    if (cob_id == 0x000 && dlc == 2)
        printf("NMT cmd=0x%02X target=%u\n", d[0], d[1]);
    else if (cob_id == 0x080)
        printf("SYNC\n");
    else if (fc == 0x080)
        printf("EMCY node=%u EEC=0x%04X reg=0x%02X\n",
               nid, (uint16_t)(d[0] | (d[1] << 8)), d[2]);
    else if (cob_id == 0x100)
        printf("TIME\n");
    else if (cob_id >= 0x180 && cob_id < 0x580)
        printf("PDO cob=0x%03X node=%u\n", cob_id, nid);
    else if (fc == 0x580)
        printf("SDO response node=%u cs=0x%02X\n", nid, d[0]);
    else if (fc == 0x600)
        printf("SDO request node=%u cs=0x%02X\n", nid, d[0]);
    else if (fc == 0x700)
        printf("HEARTBEAT node=%u state=0x%02X\n", nid, d[0]);
}
```

This works for the predefined connection set only. If COB-IDs have been reassigned dynamically (for example additional PDOs or custom EMCY IDs), the classifier must use the configured values.

---

### Design Guidelines

1. **Use PDOs for cyclic or event-driven process data and SDOs for configuration.** SDO overhead and round-trip confirmation make them unsuitable for real-time loops.
2. **Prefer Heartbeat over Node Guarding**, and configure consumer timeouts as a multiple (typically 2 to 3) of the producer period.
3. **Use SYNC-driven PDOs** where several measurements or set points must be coherent in time.
4. **Set inhibit times and event timers** on asynchronous PDOs to bound bus load and to let consumers detect stale data.
5. **Pack related variables into a single PDO** to reduce header overhead, since each PDO frame carries at most 8 payload bytes on classical CAN.
6. **Assign COB-IDs by urgency.** Reassign COB-IDs for critical PDOs to lower values when necessary, keeping each ID unique on the network.
7. **Keep node-IDs unique.** Duplicate node-IDs produce COB-ID collisions and bus errors.
8. **Handle EMCY in the application**: log the error code and register, and define a safe reaction, since the protocol only reports faults and does not act on them.
9. **Remap PDOs only in Pre-operational** and validate mapping with the device EDS.
10. **Persist configuration** using object 0x1010 (write the signature `save`, 0x65766173), and verify identity (0x1018) at boot.
11. **Budget worst-case bus load** with worst-case stuffed frame lengths and keep sustained load moderate to preserve latency headroom.

---

### Troubleshooting

| Symptom | Likely cause | Action |
| --- | --- | --- |
| No PDO traffic | Node not Operational, PDO invalid (bit 31 set), or inhibit/event timer too long | Send NMT Start; check 0x1800 sub 1 and sub 2 |
| Consumer ignores a PDO | TPDO and RPDO COB-IDs or mapping do not match | Compare COB-ID and mapping tables on both nodes |
| Synchronous PDOs not sent | No SYNC producer active, or transmission type not synchronous | Set bit 30 of 0x1005 on one node; check 0x1006 and the PDO type |
| SDO timeout (abort 0x05040000) | Wrong node-ID, node in Stopped or Initialisation, or bus overloaded | Verify node-ID and NMT state; check bus load |
| SDO abort 0x06020000 | Object does not exist | Check the EDS and the actual OD |
| SDO abort 0x06010002 | Write to read-only object | Check the access attribute |
| SDO abort 0x06040041 | Object not PDO-mappable | Use a mappable object |
| False heartbeat errors | Consumer timeout too short or bus congestion | Increase the timeout; reduce load |
| Nodes reset unexpectedly | Boot-up frames appear repeatedly | Check power, watchdog, and EMCY history (0x1003) |
| EMCY storm | Error condition toggling faster than the inhibit time | Configure 0x1015 and debounce the fault source |
| Heartbeat and guarding conflict | Both enabled on a node | Disable node guarding (0x100C, 0x100D = 0) |

**Diagnostic techniques**

1. Capture traffic with `candump` or an analyzer that decodes CANopen COB-IDs.
2. Read the error register (0x1001) and history (0x1003) via SDO.
3. Track the boot-up and heartbeat state of each node to detect resets.
4. Monitor TEC/REC and error frames to separate physical-layer problems from protocol misconfiguration.

---

**Conclusion**

CANopen communication objects divide the traffic on a CAN bus into purpose-specific services, each mapped to a COB-ID range that also sets its arbitration priority. NMT governs node states and determines which services are allowed, SYNC provides a common sampling instant, PDOs deliver mapped process data with no protocol overhead, SDOs provide confirmed access to the entire Object Dictionary, EMCY reports faults as they occur, and Heartbeat supervises node presence and state. Combining these services with carefully chosen transmission types, inhibit and event timers, and consistent COB-ID allocation yields a deterministic, diagnosable network suited to drives, I/O, and machine control.

**Related Topics**

- CANopen architecture and Object Dictionary
- CANopen PDO mapping and dynamic COB-ID assignment
- CANopen SDO block transfer and CRC
- CANopen network boot-up and configuration manager (CiA 302)
- Layer Setting Services (CiA 305)
- CANopen device profiles: CiA 401, CiA 402, CiA 404
- EDS, DCF, and XDD device description files
- CANopen FD (CiA 1301) and its changes to PDO, SDO, and error control
- CANopen safety (EN 50325-5, CANopen Safety)
- CAN bus load calculation and response-time analysis
- Open-source stacks: CANopenNode, Lely CANopen, CANfestival