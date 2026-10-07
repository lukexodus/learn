## Implementing CANopen Devices


### Overview

**CANopen** is a higher-layer protocol and device-profile framework built on top of the Controller Area Network (CAN) data link layer. It is maintained by CAN in Automation (CiA) and standardized as the CiA 301 application layer and communication profile (also published as EN 50325-4). CANopen defines how devices describe themselves (the **Object Dictionary**), exchange real-time process data (**PDOs**), exchange configuration data (**SDOs**), manage their lifecycle (**NMT**), supervise each other (**heartbeat** and node guarding), and synchronize (**SYNC**, **TIME**). Device profiles such as CiA 401 (generic I/O), CiA 402 (drives and motion control), CiA 404 (measuring devices), and CiA 406 (encoders) standardize object layouts for specific device classes.

This reference covers:

- CAN fundamentals relevant to CANopen
- Object Dictionary design
- NMT, SDO, PDO, SYNC, EMCY, heartbeat, TIME services
- Embedded architecture, state machines, and timing
- Code examples (COB-ID handling, SDO expedited server, PDO mapping, NMT handling, CANopenNode-style integration)
- Device profiles, EDS/DCF files, bootloading, safety, testing, and pitfalls

**Key Points**

- CANopen has **no transport-level addressing by node**: the 11-bit CAN identifier (the **COB-ID**) carries both the message type and the node-ID, and also determines bus arbitration priority.
- The **Object Dictionary (OD)** is the central data structure: every service (PDO, SDO, heartbeat, EMCY) reads and writes OD entries, so a well-designed OD makes the rest of the implementation mostly mechanical.
- Classic CAN carries at most **8 data bytes per frame**; CANopen FD (CiA 1301) extends this using CAN FD, but this reference concentrates on classic CANopen CiA 301.
- Specific field values, default COB-IDs, and object indices below follow CiA 301 conventions; verify against the specification edition and the device profile in use [Unverified: details can differ between specification versions and profiles].

---

### CAN Fundamentals Relevant to CANopen

| Property | Value / behavior |
| --- | --- |
| Medium access | CSMA/CR with bitwise non-destructive arbitration; lower identifier wins |
| Identifier | 11 bits (CAN 2.0A) used by CANopen; 29-bit extended IDs are not used by the base CiA 301 services |
| Data length | 0 to 8 bytes (classic CAN) |
| Error detection | 15-bit CRC, bit stuffing, ACK slot, form checks, and error counters (TEC/REC) |
| Error states | Error-active, error-passive, bus-off |
| Typical bit rates | 1 Mbit/s, 800, 500, 250, 125, 100 (optional), 50, 20, 10 kbit/s |
| Bus length vs bit rate | Roughly 25 m at 1 Mbit/s, 100 m at 500 kbit/s, 250 m at 250 kbit/s, 500 m at 125 kbit/s, up to about 1 km at 50 kbit/s [Unverified: depends on cable, topology, and transceiver delays] |

#### Bus Load and Frame Time

The approximate number of bits in a classic CAN data frame with an 11-bit identifier and $n$ data bytes, before stuffing, is:

$$N_{bits} = 44 + 8n$$

The worst-case number including bit stuffing is:

$$N_{bits,max} = 44 + 8n + \left\lfloor \frac{34 + 8n - 1}{4} \right\rfloor$$

Adding the 3-bit interframe space, the bus time for a frame at bit rate $B$ is:

$$t_{frame} = \frac{N_{bits} + 3}{B}$$

**Example**

An 8-byte PDO at 500 kbit/s:

- Unstuffed bits: $44 + 64 = 108$
- Worst-case stuff bits: $\lfloor (34 + 64 - 1)/4 \rfloor = \lfloor 97/4 \rfloor = 24$
- Worst-case total with interframe space: $108 + 24 + 3 = 135$ bits
- Worst-case frame time: $135 / 500000 = 270\ \mu s$

**Output**

| Quantity | Value |
| --- | --- |
| Nominal frame time (no stuffing) | $(108 + 3)/500000 = 222\ \mu s$ |
| Worst-case frame time | $270\ \mu s$ |
| Maximum frames per second (worst case) | about 3700 |

For bus-load planning, sum the frame times of all periodic messages over their periods and keep the total well below saturation (a common design target is 30 to 70 percent, depending on the latency requirements).

---

### CANopen Communication Model

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 480" width="780" height="480" font-family="Arial, Helvetica, sans-serif" font-size="13">
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">CANopen Device Model (svg_diagram)</text>
<rect x="40" y="50" width="330" height="60" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="205" y="76" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Application</text>
<text x="205" y="96" text-anchor="middle" fill="#1a1a1a">Device profile logic (I/O, drive, sensor)</text>
<rect x="40" y="124" width="330" height="90" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="205" y="150" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Object Dictionary</text>
<text x="205" y="172" text-anchor="middle" fill="#1a1a1a">Index (16 bit) / Sub-index (8 bit)</text>
<text x="205" y="192" text-anchor="middle" fill="#1a1a1a">Communication, manufacturer, profile areas</text>
<rect x="40" y="228" width="330" height="110" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="205" y="254" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Communication Services</text>
<text x="205" y="276" text-anchor="middle" fill="#1a1a1a">NMT, SYNC, TIME, EMCY</text>
<text x="205" y="296" text-anchor="middle" fill="#1a1a1a">PDO (process data), SDO (configuration)</text>
<text x="205" y="316" text-anchor="middle" fill="#1a1a1a">Heartbeat / Node Guarding, LSS</text>
<rect x="40" y="352" width="330" height="60" rx="8" fill="#fce7f3" stroke="#be185d" stroke-width="2" />
<text x="205" y="378" text-anchor="middle" font-weight="bold" fill="#1a1a1a">CAN Driver / Controller</text>
<text x="205" y="398" text-anchor="middle" fill="#1a1a1a">Mailboxes, acceptance filters, TX/RX interrupts</text>
<rect x="410" y="50" width="330" height="362" rx="8" fill="#fff7ed" stroke="#c2410c" stroke-width="2" />
<text x="575" y="76" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Predefined COB-ID Allocation</text>
<text x="575" y="104" text-anchor="middle" fill="#1a1a1a">0x000 NMT command</text>
<text x="575" y="128" text-anchor="middle" fill="#1a1a1a">0x080 SYNC</text>
<text x="575" y="152" text-anchor="middle" fill="#1a1a1a">0x080 + node-ID EMCY</text>
<text x="575" y="176" text-anchor="middle" fill="#1a1a1a">0x100 TIME</text>
<text x="575" y="200" text-anchor="middle" fill="#1a1a1a">0x180/280/380/480 + node-ID TPDO1-4</text>
<text x="575" y="224" text-anchor="middle" fill="#1a1a1a">0x200/300/400/500 + node-ID RPDO1-4</text>
<text x="575" y="248" text-anchor="middle" fill="#1a1a1a">0x580 + node-ID SDO response</text>
<text x="575" y="272" text-anchor="middle" fill="#1a1a1a">0x600 + node-ID SDO request</text>
<text x="575" y="296" text-anchor="middle" fill="#1a1a1a">0x700 + node-ID Heartbeat / boot-up</text>
<text x="575" y="320" text-anchor="middle" fill="#1a1a1a">0x7E4 / 0x7E5 LSS slave / master</text>
<text x="575" y="360" text-anchor="middle" fill="#1a1a1a">Lower COB-ID means higher priority.</text>
<text x="575" y="384" text-anchor="middle" fill="#1a1a1a">Node-ID range: 1 to 127.</text>
</svg>

#### Predefined Connection Set

| Object | COB-ID (hex) | Direction | Function code bits (10:7) |
| --- | --- | --- | --- |
| NMT command | `000` | Master to all | 0000 |
| SYNC | `080` | Producer to consumers | 0001 |
| EMCY | `080 + node-ID` | Device to bus | 0001 |
| TIME | `100` | Producer to consumers | 0010 |
| TPDO1 | `180 + node-ID` | Device to bus | 0011 |
| RPDO1 | `200 + node-ID` | Bus to device | 0100 |
| TPDO2 | `280 + node-ID` | Device to bus | 0101 |
| RPDO2 | `300 + node-ID` | Bus to device | 0110 |
| TPDO3 | `380 + node-ID` | Device to bus | 0111 |
| RPDO3 | `400 + node-ID` | Bus to device | 1000 |
| TPDO4 | `480 + node-ID` | Device to bus | 1001 |
| RPDO4 | `500 + node-ID` | Bus to device | 1010 |
| SDO response (TSDO) | `580 + node-ID` | Server to client | 1011 |
| SDO request (RSDO) | `600 + node-ID` | Client to server | 1100 |
| NMT error control (heartbeat / node guard / boot-up) | `700 + node-ID` | Device to bus | 1110 |

The COB-ID is formed as:

$$COB\text{-}ID = (FunctionCode \ll 7) \,|\, NodeID$$

Because the predefined connection set derives identifiers from the node-ID, only 127 nodes can coexist, and the PDO assignments are valid only for the first four PDOs of each direction. Additional PDOs require explicit COB-ID configuration through the OD.

---

### Object Dictionary

The Object Dictionary is an array of entries addressed by a 16-bit **index** and an 8-bit **sub-index**. Each entry has a data type, an access attribute, an optional default value, and an optional PDO-mapping attribute.

#### Index Ranges

| Range | Contents |
| --- | --- |
| `0x0000` | Not used |
| `0x0001`–`0x001F` | Static data types (BOOLEAN, INTEGER8/16/32, UNSIGNED8/16/32, REAL32, VISIBLE_STRING, etc.) |
| `0x0020`–`0x003F` | Complex data types |
| `0x0040`–`0x005F` | Manufacturer-specific complex data types |
| `0x0060`–`0x0FFF` | Device-profile-specific data types |
| `0x1000`–`0x1FFF` | **Communication profile area** (CiA 301) |
| `0x2000`–`0x5FFF` | **Manufacturer-specific area** |
| `0x6000`–`0x9FFF` | **Standardized device profile area** (for example CiA 401, 402) |
| `0xA000`–`0xAFFF` | Standardized network variables (CiA 302-?) |
| `0xB000`–`0xBFFF` | Standardized system variables |
| `0xC000`–`0xFFFF` | Reserved |

#### Key Communication Objects

| Index | Name | Purpose |
| --- | --- | --- |
| `0x1000` | Device type | Profile number and additional information |
| `0x1001` | Error register | Bit field of active error classes (generic, current, voltage, temperature, communication, device profile, manufacturer) |
| `0x1003` | Pre-defined error field | History of the most recent errors |
| `0x1005` | COB-ID SYNC | SYNC consumer/producer setup |
| `0x1006` | Communication cycle period | SYNC period in µs when producing |
| `0x1008` | Manufacturer device name | String |
| `0x1009` / `0x100A` | Hardware / software version | Strings |
| `0x1010` | Store parameters | Writing the signature `"save"` (0x65766173) stores parameters to non-volatile memory |
| `0x1011` | Restore default parameters | Writing the signature `"load"` (0x64616F6C) restores defaults |
| `0x1014` | COB-ID EMCY | Emergency message identifier |
| `0x1015` | Inhibit time EMCY | Minimum gap between EMCY messages (100 µs units) |
| `0x1016` | Consumer heartbeat time | Which nodes to monitor and with what timeout |
| `0x1017` | Producer heartbeat time | Heartbeat period in ms (0 disables) |
| `0x1018` | Identity object | Vendor ID, product code, revision, serial number |
| `0x1200`–`0x127F` | SDO server parameters | COB-IDs for RSDO/TSDO |
| `0x1280`–`0x12FF` | SDO client parameters | Client-side SDO channel setup |
| `0x1400`–`0x15FF` | RPDO communication parameters | COB-ID, transmission type, event timer |
| `0x1600`–`0x17FF` | RPDO mapping parameters | Which OD entries are packed in the PDO |
| `0x1800`–`0x19FF` | TPDO communication parameters | COB-ID, transmission type, inhibit time, event timer, SYNC start value |
| `0x1A00`–`0x1BFF` | TPDO mapping parameters | Mapped OD entries |

#### Access Attributes

| Attribute | Meaning |
| --- | --- |
| `ro` | Read-only |
| `wo` | Write-only |
| `rw` | Read/write |
| `const` | Read-only constant |
| `rwr` / `rww` | Read/write, mappable to TPDO or RPDO respectively (read-on-process / write-on-process) |

#### OD Implementation Strategies

| Strategy | Description | Trade-off |
| --- | --- | --- |
| **Static, generated at build time** | A tool turns an EDS/XML into C arrays with fixed addresses of variables | Smallest and fastest; typical for MCUs; changes need a rebuild |
| **Table with callbacks** | Entries carry read/write function pointers for validation or side effects | Flexible; callbacks must be short and bounded |
| **Dynamic OD** | Entries added or removed at runtime | Needed for modular devices; consumes more RAM and complicates certification |
| **Linear lookup / binary search** | Entries sorted by index | Binary search gives $O(\log n)$ lookup for SDO access; PDO paths should pre-resolve pointers |

**Design guidelines**

- Pre-resolve **PDO mappings** into pointers and lengths when the device enters Pre-operational or Operational state, so the real-time path never performs an OD search.
- Keep SDO-accessible data type checks (length and range) in the OD layer, not scattered through the application.
- Store the identity object (`0x1018`) in constant memory and make sure it matches the EDS and any certification records.
- Use the manufacturer-specific range (`0x2000`–`0x5FFF`) for parameters not covered by a profile, and document them in the EDS.

---

### Network Management (NMT)

#### State Machine

```mermaid
stateDiagram-v2
    [*] --> Initialising
    Initialising --> PreOperational: Boot-up message sent (0x700 + node-ID, data 0x00)
    PreOperational --> Operational: NMT Start (0x01)
    Operational --> PreOperational: NMT Enter Pre-Operational (0x80)
    PreOperational --> Stopped: NMT Stop (0x02)
    Operational --> Stopped: NMT Stop (0x02)
    Stopped --> Operational: NMT Start (0x01)
    Stopped --> PreOperational: NMT Enter Pre-Operational (0x80)
    PreOperational --> Initialising: NMT Reset Node (0x81) / Reset Communication (0x82)
    Operational --> Initialising: NMT Reset Node (0x81) / Reset Communication (0x82)
    Stopped --> Initialising: NMT Reset Node (0x81) / Reset Communication (0x82)
```

#### Services Permitted per State

| Service | Pre-operational | Operational | Stopped |
| --- | --- | --- | --- |
| NMT commands (receive) | Yes | Yes | Yes |
| Heartbeat / boot-up | Yes | Yes | Yes |
| SDO | Yes | Yes | No |
| PDO | No | Yes | No |
| SYNC | Yes | Yes | No |
| TIME | Yes | Yes | No |
| EMCY | Yes | Yes | No |

#### NMT Command Frame

An NMT command is a 2-byte frame with COB-ID `0x000`:

| Byte | Content |
| --- | --- |
| 0 | Command specifier: `0x01` Start, `0x02` Stop, `0x80` Enter Pre-operational, `0x81` Reset Node, `0x82` Reset Communication |
| 1 | Target node-ID (`0x00` addresses all nodes) |

- **Reset Node** restarts the application and resets all OD entries to their power-on values (stored parameters are reloaded).
- **Reset Communication** reinitializes only the communication profile area (`0x1000`–`0x1FFF`) and the associated services.

#### Heartbeat

A heartbeat producer sends a one-byte frame at COB-ID `0x700 + node-ID` every `0x1017` ms. The byte contains the NMT state:

| Value | State |
| --- | --- |
| `0x00` | Boot-up (sent once after initialization) |
| `0x04` | Stopped |
| `0x05` | Operational |
| `0x7F` | Pre-operational |

A consumer configured in `0x1016` starts a timer for each monitored node. If the heartbeat does not arrive within the consumer time, the consumer raises a heartbeat-lost event and the application defines the reaction (for example fault state, safe outputs, or a master-initiated recovery). **Node guarding**, the older alternative based on a remote transmission request from the master, remains in the specification but heartbeat is generally preferred because it requires no request traffic and no RTR frames [Inference: this reflects common design guidance, not a mandate].

---

### Service Data Objects (SDO)

SDOs provide **confirmed, client/server access** to any OD entry. They are used for configuration and diagnostics, not for time-critical data.

#### Transfer Types

| Type | Data size | Mechanism |
| --- | --- | --- |
| **Expedited** | Up to 4 bytes | Data carried in the initiate request/response itself |
| **Segmented** | More than 4 bytes | Initiate followed by a sequence of segments of up to 7 bytes each, with a toggle bit |
| **Block** | Large data (firmware, files) | Blocks of up to 127 segments, sequence numbers, optional CRC |

#### Expedited Download (Write) Frame Layout

Request from client to server (COB-ID `0x600 + node-ID`):

| Byte | Content |
| --- | --- |
| 0 | Command specifier: `0x2F` (1 byte), `0x2B` (2 bytes), `0x27` (3 bytes), `0x23` (4 bytes) when size is indicated |
| 1–2 | Index (little-endian) |
| 3 | Sub-index |
| 4–7 | Data (little-endian), unused bytes padded |

Response from server (COB-ID `0x580 + node-ID`): byte 0 = `0x60`, bytes 1–3 echo index and sub-index, bytes 4–7 reserved (zero).

#### Expedited Upload (Read) Frame Layout

Request (`0x600 + node-ID`): byte 0 = `0x40`, bytes 1–2 index, byte 3 sub-index, bytes 4–7 zero.

Response (`0x580 + node-ID`): byte 0 = `0x43` (4 bytes), `0x47` (3 bytes), `0x4B` (2 bytes), or `0x4F` (1 byte), bytes 1–3 index and sub-index, bytes 4–7 data.

#### Abort Frame

If the server cannot satisfy a request, it replies with byte 0 = `0x80`, the index and sub-index, and a 32-bit abort code in bytes 4–7.

| Abort code | Meaning |
| --- | --- |
| `0x05030000` | Toggle bit not alternated |
| `0x05040000` | SDO protocol timed out |
| `0x05040001` | Command specifier not valid or unknown |
| `0x06010000` | Unsupported access to an object |
| `0x06010001` | Attempt to read a write-only object |
| `0x06010002` | Attempt to write a read-only object |
| `0x06020000` | Object does not exist in the dictionary |
| `0x06040041` | Object cannot be mapped to the PDO |
| `0x06040042` | Number and length of mapped objects would exceed PDO length |
| `0x06070010` | Data type does not match, length of service parameter does not match |
| `0x06070012` | Data type does not match, length too high |
| `0x06070013` | Data type does not match, length too low |
| `0x06090011` | Sub-index does not exist |
| `0x06090030` | Invalid value for parameter (download only) |
| `0x08000000` | General error |
| `0x08000020` | Data cannot be transferred or stored to the application |
| `0x08000022` | Data cannot be transferred because of the present device state |

#### SDO Server Implementation (Expedited Read and Write)

The sketch below shows an expedited-only SDO server operating over a generic OD lookup interface. Segmented and block transfers follow the same pattern with additional state. The CAN and OD hooks are placeholders.

```c
#include <stdint.h>
#include <string.h>
#include <stdbool.h>

typedef struct {
    uint32_t id;
    uint8_t  dlc;
    uint8_t  data[8];
} can_frame_t;

typedef struct {
    void    *ptr;          /* storage of the variable */
    uint8_t  size;         /* in bytes */
    uint8_t  attr;         /* bit0: readable, bit1: writable */
} od_entry_t;

/* Platform / OD hooks (placeholders) */
extern const od_entry_t *od_find(uint16_t index, uint8_t sub);   /* NULL if not found */
extern bool od_index_exists(uint16_t index);
extern void can_send(const can_frame_t *f);

#define OD_ATTR_R 0x01U
#define OD_ATTR_W 0x02U

#define SDO_ABORT_NO_OBJECT     0x06020000UL
#define SDO_ABORT_NO_SUB        0x06090011UL
#define SDO_ABORT_READ_WO       0x06010001UL
#define SDO_ABORT_WRITE_RO      0x06010002UL
#define SDO_ABORT_LEN_MISMATCH  0x06070010UL
#define SDO_ABORT_LEN_HIGH      0x06070012UL
#define SDO_ABORT_GENERAL       0x08000000UL
#define SDO_ABORT_BAD_CCS       0x05040001UL

static uint8_t node_id = 10;

static void sdo_abort(uint16_t idx, uint8_t sub, uint32_t code)
{
    can_frame_t r = { .id = 0x580U + node_id, .dlc = 8 };
    r.data[0] = 0x80;
    r.data[1] = (uint8_t)idx; r.data[2] = (uint8_t)(idx >> 8); r.data[3] = sub;
    memcpy(&r.data[4], &code, 4);                 /* little-endian MCU assumed */
    can_send(&r);
}

void sdo_server_rx(const can_frame_t *f)
{
    if (f->id != (0x600U + node_id) || f->dlc != 8) return;

    uint8_t  cmd = f->data[0];
    uint16_t idx = (uint16_t)(f->data[1] | (f->data[2] << 8));
    uint8_t  sub = f->data[3];
    uint8_t  ccs = cmd >> 5;                      /* client command specifier */

    const od_entry_t *e = od_find(idx, sub);
    if (!e) {
        sdo_abort(idx, sub, od_index_exists(idx) ? SDO_ABORT_NO_SUB : SDO_ABORT_NO_OBJECT);
        return;
    }

    can_frame_t r = { .id = 0x580U + node_id, .dlc = 8 };
    r.data[1] = f->data[1]; r.data[2] = f->data[2]; r.data[3] = sub;

    if (ccs == 2) {                               /* initiate upload (read) */
        if (!(e->attr & OD_ATTR_R))  { sdo_abort(idx, sub, SDO_ABORT_READ_WO); return; }
        if (e->size > 4)             { sdo_abort(idx, sub, SDO_ABORT_GENERAL); return; } /* segmented not shown */
        /* expedited, size indicated: e=1, s=1, n = 4 - size */
        r.data[0] = (uint8_t)(0x43U | ((4U - e->size) << 2));
        memcpy(&r.data[4], e->ptr, e->size);
        can_send(&r);
    } else if (ccs == 1) {                        /* initiate download (write) */
        bool expedited = (cmd & 0x02U) != 0;
        bool size_ind  = (cmd & 0x01U) != 0;
        if (!expedited)              { sdo_abort(idx, sub, SDO_ABORT_GENERAL); return; } /* segmented not shown */
        if (!(e->attr & OD_ATTR_W))  { sdo_abort(idx, sub, SDO_ABORT_WRITE_RO); return; }
        uint8_t n = size_ind ? (uint8_t)(4U - ((cmd >> 2) & 0x03U)) : e->size;
        if (n != e->size)            { sdo_abort(idx, sub, n > e->size ? SDO_ABORT_LEN_HIGH : SDO_ABORT_LEN_MISMATCH); return; }
        memcpy(e->ptr, &f->data[4], e->size);     /* real code: range check, callback, atomic update */
        r.data[0] = 0x60;
        can_send(&r);
    } else {
        sdo_abort(idx, sub, SDO_ABORT_BAD_CCS);
    }
}
```

**Key Points**

- The CANopen byte order is **little-endian** for multi-byte values in SDO and PDO data, unlike Modbus.
- Writes to OD entries should go through a validation callback so that out-of-range values return abort code `0x06090030` and write-protected states return `0x08000022`.
- Real servers add an **SDO timeout** (commonly in the range of hundreds of milliseconds to a few seconds) to abort a stalled segmented transfer, and a guard against concurrent transfers on the same server channel.
- Parameters written by SDO should not be persisted automatically; persistence follows the `0x1010` store-parameters mechanism.

---

### Process Data Objects (PDO)

PDOs are **unconfirmed, broadcast-style messages** that carry up to 8 bytes of mapped OD data without protocol overhead. A **Transmit PDO (TPDO)** is produced by the device; a **Receive PDO (RPDO)** is consumed by it. The producer/consumer relationship is defined by the COB-ID alone.

#### PDO Communication Parameters (e.g., `0x1800` for TPDO1)

| Sub-index | Name | Description |
| --- | --- | --- |
| 0 | Highest sub-index supported | Typically 5 or 6 |
| 1 | COB-ID | Bit 31: PDO invalid (disabled); bit 30: RTR not allowed; bits 10:0 identifier |
| 2 | Transmission type | See table below |
| 3 | Inhibit time | Minimum time between transmissions, in 100 µs units |
| 4 | Reserved | Compatibility entry |
| 5 | Event timer | Maximum time between transmissions in ms (event-driven mode) |
| 6 | SYNC start value | Counter value from which synchronous transmission begins |

#### Transmission Types

| Value | Behavior |
| --- | --- |
| `0` | Synchronous, acyclic: send on the next SYNC if the data changed (event occurred) |
| `1`–`240` | Synchronous, cyclic: send every N-th SYNC |
| `241`–`251` | Reserved |
| `252` | Synchronous, RTR only: update at SYNC, transmit on request |
| `253` | Asynchronous, RTR only: update and transmit on request |
| `254` | Asynchronous, manufacturer-specific event |
| `255` | Asynchronous, device-profile-specific event |

#### PDO Mapping

The mapping parameter (for example `0x1A00` for TPDO1) lists the OD entries packed into the PDO. Sub-index 0 holds the number of mapped objects; each following sub-index holds a 32-bit mapping entry:

| Bits | Content |
| --- | --- |
| 31:16 | Index of the mapped object |
| 15:8 | Sub-index of the mapped object |
| 7:0 | Length of the mapped object in bits |

**Example**

Mapping an `UNSIGNED16` statusword (OD `0x6041:00`) and an `INTEGER32` actual position (OD `0x6064:00`) into TPDO1:

| Sub-index | Value | Meaning |
| --- | --- | --- |
| `0x1A00:01` | `0x60410010` | Object `0x6041`, sub 0, 16 bits |
| `0x1A00:02` | `0x60640020` | Object `0x6064`, sub 0, 32 bits |
| `0x1A00:00` | `2` | Two mapped entries (48 bits, 6 bytes) |

**Output**

| Byte | Content |
| --- | --- |
| 0–1 | Statusword (little-endian) |
| 2–5 | Actual position (little-endian) |
| 6–7 | Unused |

The frame has a DLC of 6 on the wire. The **mapping must be disabled before it is changed**: set the PDO invalid or set sub-index 0 of the mapping to 0, write the new entries, then write the new count into sub-index 0 and re-enable the PDO. A device that checks the sum of mapped lengths against 64 bits and rejects invalid mappings with abort code `0x06040042` is standards-conformant.

#### PDO Transmit and Receive Implementation

```c
#include <stdint.h>
#include <string.h>
#include <stdbool.h>

#define PDO_MAX_MAP 8U

typedef struct {
    void    *ptr;      /* pre-resolved pointer to the OD variable */
    uint8_t  bytes;    /* byte-aligned mapping length */
} pdo_map_t;

typedef struct {
    uint32_t  cob_id;
    uint8_t   tx_type;
    uint8_t   n_map;
    uint8_t   dlc;                      /* total mapped length in bytes */
    uint16_t  inhibit_100us;
    uint16_t  event_ms;
    uint32_t  last_tx_us;
    uint8_t   sync_cnt;
    bool      valid;
    pdo_map_t map[PDO_MAX_MAP];
} tpdo_t;

extern uint32_t time_us(void);
extern void     can_send_raw(uint32_t id, const uint8_t *d, uint8_t dlc);

/* Build and send one TPDO. Called from the main loop, a SYNC handler, or an event. */
static void tpdo_send(tpdo_t *p)
{
    uint8_t buf[8];
    uint8_t off = 0;
    for (uint8_t i = 0; i < p->n_map; i++) {
        memcpy(&buf[off], p->map[i].ptr, p->map[i].bytes);   /* snapshot of application data */
        off += p->map[i].bytes;
    }
    can_send_raw(p->cob_id, buf, p->dlc);
    p->last_tx_us = time_us();
}

/* Called on every SYNC reception while Operational */
void tpdo_on_sync(tpdo_t *p, bool data_changed)
{
    if (!p->valid) return;

    if (p->tx_type == 0U) {                       /* synchronous, acyclic */
        if (data_changed) tpdo_send(p);
    } else if (p->tx_type <= 240U) {              /* synchronous, cyclic */
        if (++p->sync_cnt >= p->tx_type) { p->sync_cnt = 0; tpdo_send(p); }
    }
}

/* Called periodically for event-driven TPDOs (type 254 or 255) */
void tpdo_poll_async(tpdo_t *p, bool data_changed)
{
    if (!p->valid || p->tx_type < 254U) return;

    uint32_t elapsed = time_us() - p->last_tx_us;
    bool inhibit_ok  = elapsed >= (uint32_t)p->inhibit_100us * 100UL;
    bool timer_due   = p->event_ms && (elapsed >= (uint32_t)p->event_ms * 1000UL);

    if ((data_changed && inhibit_ok) || timer_due) tpdo_send(p);
}

typedef struct {
    uint32_t  cob_id;
    uint8_t   n_map;
    uint8_t   dlc;
    bool      valid;
    pdo_map_t map[PDO_MAX_MAP];
} rpdo_t;

/* Called from the CAN RX path in task context when the COB-ID matches an RPDO */
void rpdo_receive(const rpdo_t *p, const uint8_t *data, uint8_t dlc)
{
    if (!p->valid || dlc < p->dlc) return;        /* shorter frames are rejected (EMCY 0x8210 in some designs) */
    uint8_t off = 0;
    for (uint8_t i = 0; i < p->n_map; i++) {
        memcpy(p->map[i].ptr, &data[off], p->map[i].bytes);
        off += p->map[i].bytes;
    }
}
```

**Key Points**

- **Pre-resolve** the pointer and length of each mapped entry whenever the mapping changes, so that sending or receiving a PDO is a short copy loop with no dictionary lookup.
- For multi-byte variables, mapped data is sent **little-endian**; on a big-endian MCU a byte-swap is required.
- Synchronous RPDOs should be *buffered* upon reception and applied to the application at the next SYNC, so that all nodes update outputs at the same instant. Asynchronous RPDOs are applied immediately.
- **Inhibit time** prevents a rapidly changing value from saturating the bus; the **event timer** provides a periodic refresh so that consumers detect a silent producer.
- Combine values that must be consistent with each other in the same PDO, because individual PDOs are the atomic unit of transport.

#### Synchronization

The SYNC producer transmits a frame at COB-ID `0x080` with period set by `0x1006` (in µs). Devices that act on SYNC capture inputs or apply outputs at its reception. Jitter of the SYNC period affects the achievable synchronization of distributed measurements or drives; typical systems rely on the CAN controller's receive timestamp or a dedicated hardware timer capture to align local actions [Unverified: achievable jitter depends on the CAN controller, driver, and interrupt latency]. The optional SYNC counter (CiA 301 version 4.2) places a one-byte counter in the SYNC frame so that devices can detect missed SYNCs.

---

### Emergency Messages (EMCY)

An EMCY object is an 8-byte frame sent once when an internal error occurs and once when it clears.

| Byte | Content |
| --- | --- |
| 0–1 | Emergency error code (EEC), little-endian |
| 2 | Error register (copy of `0x1001`) |
| 3–7 | Manufacturer-specific error field |

#### Standard Error Code Groups

| EEC range | Meaning |
| --- | --- |
| `0x0000` | Error reset or no error |
| `0x10xx` | Generic error |
| `0x20xx` | Current |
| `0x30xx` | Voltage |
| `0x40xx` | Temperature |
| `0x50xx` | Device hardware |
| `0x60xx` | Device software |
| `0x70xx` | Additional modules |
| `0x80xx` | Monitoring (`0x81xx` communication, `0x8110` CAN overrun, `0x8120` CAN error passive, `0x8130` life guard or heartbeat error, `0x8140` recovered from bus-off, `0x8150` COB-ID collision) |
| `0x90xx` | External error |
| `0xF0xx` | Additional functions |
| `0xFFxx` | Device-specific |

The device records each error in the **pre-defined error field** (`0x1003`) as a newest-first history and maintains the **error register** (`0x1001`). It sends an EMCY with EEC `0x0000` when all errors are cleared. The inhibit time in `0x1015` prevents EMCY floods.

---

### Boot-Up Sequence and Node Configuration

A typical sequence for a device from power-up to cyclic operation:

1. Initialize hardware and load OD defaults, then load stored parameters from non-volatile memory (those saved via `0x1010`).
2. Determine the node-ID (hardware switches, stored value, or LSS) and bit rate.
3. Configure CAN acceptance filters and mailboxes for the NMT, SYNC, SDO, and PDO COB-IDs.
4. Send the **boot-up message** (`0x700 + node-ID`, one byte `0x00`) and enter Pre-operational.
5. Start the heartbeat producer if `0x1017` is non-zero.
6. The NMT master (or configuration tool) configures parameters via SDO (PDO mapping, heartbeat consumers, application parameters), optionally using a stored DCF.
7. The master sends the NMT **Start** command; the device enters Operational and starts PDO traffic.

```mermaid
sequenceDiagram
    participant M as NMT Master
    participant D as CANopen Device
    D->>M: Boot-up (0x700+ID, 0x00)
    Note over D: Pre-operational
    M->>D: SDO read 0x1000 / 0x1018 (identify)
    M->>D: SDO write 0x1017 (heartbeat), 0x1400 / 0x1800 (PDO comm)
    M->>D: SDO write 0x1600 / 0x1A00 (PDO mapping)
    M->>D: SDO write application parameters
    D-->>M: SDO responses (0x580+ID)
    M->>D: NMT Start (0x000: 01, ID)
    Note over D: Operational
    D->>M: Heartbeat (state 0x05)
    D->>M: TPDOs
    M->>D: RPDOs
```

#### Node-ID and Bit Rate Assignment

| Method | Description | Notes |
| --- | --- | --- |
| DIP switches / rotary switches | Set at installation; read at start-up | Simple; manual |
| Stored configuration | Persistent value set once via a service tool | Requires a procedure for commissioning |
| **LSS** (Layer Setting Services, CiA 305) | Master configures node-ID and bit rate by LSS using the device's identity (vendor ID, product code, revision, serial number); unconfigured devices use node-ID 255 | Allows identical firmware without hardware switches |
| Auto-bit-rate detection | Device listens passively and tests candidate rates | Must avoid sending until the rate is confirmed |

---

### Embedded Architecture

#### Layered Software Design

| Layer | Responsibility |
| --- | --- |
| CAN driver (HAL) | Bit timing, filters, TX/RX queues, error and bus-off handling, timestamp capture |
| CANopen core | NMT state machine, SDO server/client, PDO engine, SYNC, EMCY, heartbeat, LSS |
| Object Dictionary | Data storage, access control, callbacks, EDS-generated tables |
| Profile layer | CiA 401/402/404 behavior (state machines, scaling, modes of operation) |
| Application | Control algorithms, I/O, user interface |
| Parameter storage | NVM driver, `0x1010`/`0x1011` handling, CRC and versioning |

#### Execution Contexts

| Context | Work |
| --- | --- |
| CAN RX ISR | Move frame from the controller into a software queue (or perform a minimal filter), timestamp if needed |
| CAN TX ISR | Signal TX-complete and refill from the TX queue |
| Periodic timer (for example 1 ms) | Heartbeat producer, SDO timeouts, inhibit and event timers, EMCY inhibit |
| Real-time task or ISR | SYNC handling, PDO packing and unpacking, control loop |
| Background task | SDO processing, parameter storage, LSS, diagnostics |

```mermaid
flowchart TB
    ISR[CAN RX ISR] --> Q[RX queue]
    Q --> D{COB-ID dispatch}
    D -->|0x000| NMT[NMT handler]
    D -->|0x080| SYNC[SYNC handler]
    D -->|0x600 + ID| SDO[SDO server]
    D -->|RPDO COB-IDs| RPDO[RPDO unpack]
    D -->|0x7E5| LSS[LSS slave]
    SYNC --> TP[TPDO pack and send]
    SYNC --> APPLY[Apply buffered RPDO data]
    TMR[1 ms timer] --> HB[Heartbeat producer]
    TMR --> TO[SDO and PDO timers]
    TMR --> EM[EMCY inhibit and error checks]
    SDO <--> OD[(Object Dictionary)]
    RPDO --> OD
    TP --> OD
    NMT --> ST[NMT state]
    OD <--> APP[Application / Profile]
```

#### CAN Controller Configuration

- **Bit timing:** Select the prescaler, time segments, and synchronization jump width to achieve the target bit rate and a sample point in the range commonly recommended by CiA 301 and CiA 301-related guidance (approximately 87.5 percent for 1 Mbit/s down to 500 kbit/s, 87.5 percent below that) [Unverified: confirm recommended sample points for the actual bus length and transceivers].
- **Acceptance filters:** Configure hardware filters for NMT (`0x000`), SYNC (`0x080`), the node's SDO request (`0x600 + ID`), configured RPDOs, and LSS. Fewer accepted frames means lower ISR load.
- **Mailbox / FIFO strategy:** Use a hardware FIFO or deep queue for reception, and a priority-aware transmit queue so that a low-priority frame does not delay a high-priority one (many controllers send in mailbox-number order rather than identifier order, so verify the behavior).
- **Bus-off recovery:** Implement automatic or controlled recovery, raise EMCY `0x8140` after recovery, and avoid tight retry loops that flood the bus.
- **Error counters:** Monitor TEC and REC, and raise EMCY `0x8120` on error-passive.

#### Bit-Timing Computation

For a CAN clock $f_{CAN}$, prescaler $P$, and time quanta per bit $N_{TQ}$:

$$B = \frac{f_{CAN}}{P \cdot N_{TQ}}$$

The sample point position is:

$$SP = \frac{1 + t_{seg1}}{N_{TQ}}$$

where $t_{seg1}$ is the sum of propagation and phase segment 1 in time quanta.

**Example**

CAN peripheral clock of 48 MHz, target 500 kbit/s, 16 time quanta per bit:

- Prescaler: $P = 48\,000\,000 / (500\,000 \times 16) = 6$
- Choose $t_{seg1} = 13$, $t_{seg2} = 2$ (so $1 + 13 + 2 = 16$)
- Sample point: $(1 + 13)/16 = 87.5\%$

**Output**

| Parameter | Value |
| --- | --- |
| Prescaler | 6 |
| Time quanta per bit | 16 |
| Sample point | 87.5 % |
| Resulting bit rate | 500 kbit/s |

The synchronization jump width is typically set to 1 to 4 time quanta, based on oscillator tolerance and the controller's constraints [Unverified: confirm against the controller reference manual and clock tolerance].

---

### Implementation with CANopenNode (Pattern)

**CANopenNode** is a widely used open-source C stack (Apache-2.0) for microcontrollers and Linux. The pattern below illustrates the typical structure; function names, parameters, and the OD generator differ between versions (v1.x versus v4.x and later), so consult the project documentation of the version in use [Unverified: API varies by version].

```c
/* Pattern following the CANopenNode lifecycle. Not a drop-in listing. */
#include "CANopen.h"
#include "OD.h"                                   /* generated from the EDS / OD editor */

static CO_t *CO = NULL;
static uint8_t  active_node_id = 10;
static uint16_t bit_rate_kbps  = 500;

int canopen_run(void *can_module_handle)
{
    uint32_t heap_used = 0;
    CO_NMT_reset_cmd_t reset = CO_RESET_COMM;

    CO = CO_new(NULL, &heap_used);                /* allocate (or use static allocation) */
    if (CO == NULL) return -1;

    while (reset != CO_RESET_APP) {
        /* --- Communication reset section --- */
        CO->CANmodule->CANnormal = false;
        CO_CANsetConfigurationMode(can_module_handle);
        CO_CANmodule_disable(CO->CANmodule);

        if (CO_CANinit(CO, can_module_handle, bit_rate_kbps) != CO_ERROR_NO) return -2;

        uint32_t err_info = 0;
        if (CO_CANopenInit(CO, NULL, NULL, OD, NULL,
                           NMT_CONTROL, 500, 1000, 1000, true,
                           active_node_id, &err_info) != CO_ERROR_NO) return -3;

        CO_CANsetNormalMode(CO->CANmodule);       /* start participating on the bus */
        reset = CO_RESET_NOT;

        /* --- Main loop: non-time-critical processing --- */
        uint32_t last_us = time_us();
        while (reset == CO_RESET_NOT) {
            uint32_t now = time_us();
            uint32_t dt  = now - last_us;
            last_us = now;
            reset = CO_process(CO, false, dt, NULL);    /* NMT, heartbeat, SDO, EMCY */
        }
    }
    CO_delete(CO);
    return 0;
}

/* Called from a 1 ms (or faster) timer interrupt or high-priority task */
void canopen_realtime_tick(uint32_t dt_us)
{
    bool_t sync_was = false;
    if (CO->CANmodule->CANnormal) {
        sync_was = CO_process_SYNC(CO, dt_us, NULL);
        CO_process_RPDO(CO, sync_was, dt_us, NULL);
        /* application inputs/outputs here, e.g. write OD variables */
        CO_process_TPDO(CO, sync_was, dt_us, NULL);
    }
}
```

**Key Points**

- The structure shows the canonical split: a **non-real-time process function** called from the main loop and a **real-time function** (SYNC/PDO) called from a timer.
- The OD is generated from the EDS or an OD editor, and application variables are linked to OD entries through generated pointers or callbacks.
- On communication reset, all CANopen objects are re-created from OD defaults and the PDO configuration is rebuilt, which is why a robust application re-reads parameters it relies on after `CO_RESET_COMM`.

#### Open-Source and Commercial Options

| Stack | Type | Notes |
| --- | --- | --- |
| CANopenNode | Open source | Portable C, MCU and Linux; active community |
| Lely CANopen (lely-core) | Open source | C/C++ master and slave; Python tooling |
| python-canopen | Open source | Python library for tooling, test scripts, simple masters |
| CANopenLinux, SocketCAN-based tools | Open source | Linux integration via SocketCAN |
| Commercial stacks (for example from port, emotas, Vector, Softing, STMicroelectronics ecosystem partners) | Commercial | Certified source stacks, master/slave, CiA 402 modules, support [Unverified: product offerings change] |

---

### Device Description Files

| File | Purpose |
| --- | --- |
| **EDS** (Electronic Data Sheet) | Describes the capabilities of a *device type*: OD entries, data types, defaults, PDO mappable flags, supported baud rates |
| **DCF** (Device Configuration File) | An EDS extended with concrete configuration for a node: node-ID, bit rate, parameter values, PDO setup |
| **XDD** (XML Device Description, CiA 311) | XML-based successor format for device descriptions |
| **CPJ** (Nodelist / Project file) | Lists nodes in a network project |

A typical EDS entry (INI-style):

```plaintext
[1017]
ParameterName=Producer heartbeat time
ObjectType=0x7
DataType=0x0006
AccessType=rw
DefaultValue=1000
PDOMapping=0

[6041]
ParameterName=Statusword
ObjectType=0x7
DataType=0x0006
AccessType=ro
DefaultValue=0
PDOMapping=1
```

Here `DataType=0x0006` is UNSIGNED16, and `PDOMapping=1` means the object may be mapped into a PDO. The EDS must exactly match the firmware OD, and the identity values in `0x1018` must be consistent with the CiA-assigned Vendor-ID.

---

### Device Profiles

#### CiA 401: Generic I/O Modules

| Index range | Function |
| --- | --- |
| `0x6000` | Read digital inputs (8-bit groups) |
| `0x6002` | Polarity inversion for inputs |
| `0x6005` | Global interrupt enable |
| `0x6006`–`0x6008` | Interrupt masks for change/rising/falling |
| `0x6200` | Write digital outputs (8-bit groups) |
| `0x6202` | Polarity for outputs |
| `0x6206`–`0x6207` | Error mode and error value for outputs (safe state on communication loss) |
| `0x6401` | Read analog inputs (16-bit) |
| `0x6411` | Write analog outputs (16-bit) |

The **error mode and error value** objects are valuable for safety behavior: if the master fails (heartbeat lost) or the device leaves Operational, the outputs move to a defined state.

#### CiA 402: Drives and Motion Control

CiA 402 defines a **Power State Machine** controlled by the controlword (`0x6040`) and reported by the statusword (`0x6041`), and **operating modes** selected in `0x6060` with the actual mode in `0x6061`.

| Mode (`0x6060`) | Name |
| --- | --- |
| 1 | Profile Position |
| 3 | Profile Velocity |
| 4 | Profile Torque |
| 6 | Homing |
| 7 | Interpolated Position |
| 8 | Cyclic Synchronous Position (CSP) |
| 9 | Cyclic Synchronous Velocity (CSV) |
| 10 | Cyclic Synchronous Torque (CST) |

```mermaid
stateDiagram-v2
    [*] --> NotReadyToSwitchOn
    NotReadyToSwitchOn --> SwitchOnDisabled: Automatic
    SwitchOnDisabled --> ReadyToSwitchOn: Shutdown
    ReadyToSwitchOn --> SwitchedOn: Switch on
    SwitchedOn --> OperationEnabled: Enable operation
    OperationEnabled --> SwitchedOn: Disable operation
    SwitchedOn --> ReadyToSwitchOn: Shutdown
    ReadyToSwitchOn --> SwitchOnDisabled: Disable voltage
    OperationEnabled --> QuickStopActive: Quick stop
    QuickStopActive --> SwitchOnDisabled: Disable voltage
    OperationEnabled --> FaultReactionActive: Fault detected
    FaultReactionActive --> Fault: Reaction complete
    Fault --> SwitchOnDisabled: Fault reset
```

Typical controlword values for transitions: `0x06` (Shutdown), `0x07` (Switch on), `0x0F` (Enable operation), `0x80` (Fault reset), `0x02` (Quick stop). A typical CSP configuration maps the controlword and target position into RPDO1 and the statusword and actual position into TPDO1, synchronized by SYNC at a period of 1 ms or less.

---

### Parameter Storage and Restore

| Aspect | Guidance |
| --- | --- |
| Trigger | Write signature `0x65766173` (ASCII `"save"`, little-endian) to `0x1010` sub-index 1 (all parameters) or other sub-indices (communication, application, manufacturer groups) |
| Restore | Write `0x64616F6C` (`"load"`) to `0x1011`; defaults take effect after the next reset |
| Atomicity | Write the image with a version number and CRC, and fall back to defaults if validation fails |
| Wear | Flash and EEPROM endurance is finite; store only on explicit command, and use wear-levelling or ring-buffer layouts when updates are frequent |
| Timing | A flash write can block the CPU for milliseconds; do it in a background context and report SDO abort `0x08000020` or complete the transfer after the write |
| Content | Store node-ID, bit rate, PDO configuration, heartbeat settings, and application parameters; **do not** store read-only identity data |

```c
#define SIG_SAVE 0x65766173UL    /* "save" in little-endian ASCII */

/* Called by the OD write callback for 0x1010:01 */
uint32_t od_store_all_write(uint32_t value)
{
    if (value != SIG_SAVE) return 0x08000020UL;      /* abort: data cannot be stored */
    if (!nvm_write_parameter_block()) return 0x08000020UL;
    return 0;                                         /* success */
}
```

---

### Bootloading and Firmware Update

| Method | Description |
| --- | --- |
| **CiA 302-3 program control** (objects `0x1F50`, `0x1F51`, `0x1F56`) | Standardized download via SDO block transfer, with flash control through `0x1F51` (start, stop, clear) |
| Proprietary bootloader | Dedicated protocol using specific COB-IDs or SDO objects, typically with CRC and signature verification |
| Bootloader entry | Reset into the bootloader through an application-level command, a pin, or a missing application image |

**Design points**

- Use **SDO block transfer** for large images; it reduces overhead compared with segmented transfer.
- Verify the image with a CRC or, preferably, a cryptographic signature before activation (IEC 62443-4-2 considerations), and keep a recovery path if the update is interrupted.
- The bootloader must be able to respond on the bus with the same node-ID and bit rate, or use LSS, so that the master can re-identify the device.

---

### Functional Safety: CANopen Safety

**EN 50325-5 / CiA 304 (CANopen Safety)** defines safety-relevant communication (SRDO, Safety-Relevant Data Objects) on top of CANopen using redundancy and time checks: each safety message is sent twice (once with inverted data), with a defined validation time, and a separate COB-ID pair. The safety layer follows a black-channel approach. Such implementations require a certified process and are generally implemented using certified commercial stacks or modules; the base CANopen stack does not provide safety by itself [Inference: based on common industry practice].

---

### CANopen FD

**CANopen FD** (CiA 1301) adapts CANopen to CAN FD, allowing data fields up to 64 bytes and higher bit rates in the data phase (for example 2 to 8 Mbit/s depending on the network). Key differences for implementers:

| Aspect | Classic CANopen | CANopen FD |
| --- | --- | --- |
| Frame payload | 8 bytes | Up to 64 bytes |
| PDO capacity | 8 bytes | Up to 64 bytes |
| SDO | Expedited/segmented/block over 8-byte frames | Larger SDO frames improve throughput |
| Hardware | Classic CAN controller | CAN FD controller and transceivers qualified for higher data-phase rates |
| Bus topology | Simple tolerance | Tighter signal-integrity requirements |

[Unverified: adoption level and the details of CiA 1301 features vary; consult the current specification.]

---

### Testing and Validation

| Activity | Tools and methods |
| --- | --- |
| Frame-level tracing | CAN analyzers (for example PEAK, Vector, Kvaser, CANalyzer), SocketCAN with `candump`, Wireshark with SocketCAN capture |
| Network configuration | CANopen configuration tools (for example CANopen Magic, Vector CANeds, open-source `canopen-tool` variants) |
| Scripted tests | `python-canopen`, `cansend`/`cangen`, custom test clients |
| Bus load and timing | Analyzer statistics; oscilloscope for sample-point and bit-timing verification |
| Conformance | CiA CANopen conformance test tool and test lab certification for the CiA 301 and device profile |
| Fault injection | Bus-off conditions, error frames, cable disconnects, heartbeat loss, SDO timeouts, PDO length mismatches |
| Robustness | Malformed SDOs, unknown COB-IDs, mapping changes in Operational state, reset sequences, repeated NMT commands |
| Soak testing | Long-duration operation with bus-error injection to check recovery and counter behavior |

**Using SocketCAN on Linux**

```plaintext
# Configure the interface at 500 kbit/s and bring it up
ip link set can0 type can bitrate 500000
ip link set can0 up

# Read object 0x1018 sub-index 1 (Vendor ID) from node 10 via SDO expedited upload
cansend can0 60A#4018100100000000

# Observe the response (expect 58A# with command 0x43 and 4 data bytes)
candump can0
```

The frame `60A#4018100100000000` has COB-ID `0x60A` (0x600 + node-ID 10), command `0x40` (initiate upload), index `0x1018` (little-endian `18 10`), sub-index `0x01`, and padding bytes.

---

### Common Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Duplicate node-IDs on the network | COB-ID collisions, bus errors, unpredictable behavior | Use LSS or a commissioning procedure; raise EMCY `0x8150` on detected collision |
| Changing PDO mapping while the PDO is valid | Inconsistent frames, undefined behavior | Invalidate the PDO or set mapping sub-index 0 to 0 first, then reconfigure |
| Searching the OD inside the real-time path | Jitter and missed cycles | Pre-resolve mapped pointers at configuration time |
| Wrong endianness handling | Corrupted multi-byte values on big-endian MCUs | Use explicit little-endian pack/unpack helpers |
| Ignoring TX queue priority behavior | A low-priority frame delays a high-priority one | Use identifier-ordered transmit or manage mailbox ordering in the driver |
| Unbounded error or EMCY transmissions | Bus flooding | Use EMCY inhibit time (`0x1015`) and rate-limit repeated errors |
| Heartbeat timers driven by a non-monotonic or coarse clock | False consumer timeouts | Use a monotonic timer with sufficient resolution |
| Treating SDO as a real-time channel | Latency spikes under load | Use PDOs for cyclic data; SDOs only for configuration |
| EDS and firmware OD mismatch | Configuration tools show wrong data or mapping | Generate both from a single source of truth |
| Persisting parameters on every write | Flash wear and blocking | Persist only on explicit `save` command |
| Bus-off with automatic immediate restart | Repeated disturbance of the bus | Use controlled recovery with back-off and EMCY reporting |
| Ignoring bit-timing tolerance | Intermittent errors at temperature extremes or long cables | Validate sample point and oscillator tolerance over the full operating range |
| Operating without termination or with wrong topology | Reflections, communication errors | 120 Ω termination at both ends of the trunk, short stubs |
| Skipping CiA conformance testing | Interoperability failures and missing certification | Plan for test-tool runs and lab certification |

---

### Conclusion

A CANopen device is defined by its Object Dictionary: the communication services (NMT, SDO, PDO, SYNC, EMCY, heartbeat) are thin engines operating on that dictionary, and device profiles standardize its application part. A reliable implementation starts from a single source of truth for the OD (an EDS or OD editor that generates both firmware tables and the device description), configures the CAN controller and filters carefully, keeps the real-time path free of lookups and blocking calls, handles parameter storage and bus errors deliberately, and validates behavior with analyzers and the CiA conformance tooling. Whether built on an open-source stack such as CANopenNode or a certified commercial one, attention to PDO mapping rules, NMT state behavior, and fault reactions determines how robust the device is in the field.

**Next Steps**

- Define the OD for the device (communication area, profile area, manufacturer area) and generate the EDS and the firmware OD tables from one source.
- Implement the CAN driver with filters, queues, bit timing, and bus-off handling, and verify with an analyzer.
- Add the CANopen core services in order: NMT and heartbeat, SDO server, PDO engine, SYNC, EMCY, then parameter storage and LSS.
- Implement the device profile behavior (for example CiA 401 outputs with error modes, or the CiA 402 power state machine).
- Run bus-load, timing, and fault-injection tests and prepare for CiA conformance testing.

**Related Topics**

- CAN data link layer, bit timing, and error handling
- CAN FD and CANopen FD (CiA 1301)
- CiA 402 drive profile and cyclic synchronous modes
- CiA 401 I/O profile and fail-safe output behavior
- LSS (CiA 305) and automatic node configuration
- CANopen Safety (CiA 304 / EN 50325-5) and SRDO
- Bootloading via CiA 302-3 program control and SDO block transfer
- CANopenNode and Lely CANopen stack integration
- SocketCAN and Linux CAN tooling
- EDS, DCF, and XDD device description workflows
- CAN physical layer: transceivers, termination, cabling, and EMC
- Real-time operating systems for industrial communication
- Industrial security for CAN-based networks