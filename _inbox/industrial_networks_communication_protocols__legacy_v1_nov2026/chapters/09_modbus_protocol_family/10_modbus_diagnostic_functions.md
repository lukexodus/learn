## Modbus Diagnostic Functions


### Overview

Modbus defines a set of **diagnostic functions** that let a client (master) query the communication health and status of a server (slave) instead of reading or writing process data. They are used for commissioning, link testing, fault isolation, and long-term monitoring of serial lines. The Modbus Application Protocol Specification (V1.1b3) defines them, and most are oriented toward serial-line (RTU/ASCII) devices.

| Function Code | Name | Line Type | Purpose |
| --- | --- | --- | --- |
| `0x07` (7) | Read Exception Status | Serial only | Read 8 device-defined status bits |
| `0x08` (8) | Diagnostics | Serial only | Sub-function-based tests, counters, and mode control |
| `0x0B` (11) | Get Comm Event Counter | Serial only | Read status word and event count |
| `0x0C` (12) | Get Comm Event Log | Serial only | Read status, counters, and an event byte log |
| `0x11` (17) | Report Server ID | Serial only | Read device identity and run indicator |
| `0x2B` / MEI `0x0E` (43/14) | Read Device Identification | Serial and TCP | Read standardized identification objects |

**Key Points**

- Function codes 7, 8, 11, 12, and 17 are defined for **serial line** devices. Many Modbus TCP devices do not implement them and return exception `0x01` (Illegal Function).
- Function 8 multiplexes many operations through a 2-byte **sub-function code**.
- Diagnostic counters are maintained by the server and count events on the serial line, such as CRC errors, exception responses, and messages addressed to the server.
- Support is optional. Which functions and sub-functions a device implements is defined by its documentation, and behavior may vary between vendors.
- Hexadecimal and decimal designations are both common in documentation. FC `0x0B` is decimal 11, and FC `0x11` is decimal 17. Mixing these up is a frequent source of confusion.

---

### Diagnostic Architecture

A serial Modbus server updates internal counters and status state as frames are received and processed. The diagnostic functions expose this state to the client.

```mermaid
flowchart TD
    A[Frame received on serial line] --> B{Valid CRC/LRC<br/>and framing?}
    B -- No --> C[Increment Bus Communication Error Counter]
    B -- Yes --> D[Increment Bus Message Counter]
    D --> E{Addressed to this server<br/>or broadcast?}
    E -- No --> F[Ignore frame]
    E -- Yes --> G[Increment Server Message Counter]
    G --> H{Listen Only Mode?}
    H -- Yes --> I[Process silently<br/>No response]
    H -- No --> J{Broadcast?}
    J -- Yes --> K[Increment Server No Response Counter<br/>Process silently]
    J -- No --> L{Execution OK?}
    L -- No --> M[Increment Bus Exception Error Counter<br/>Send exception response]
    L -- Yes --> N[Send normal response]
```

**Key Points**

- The **bus message counter** counts all valid frames seen on the line, regardless of address.
- The **server message counter** counts only frames addressed to this server, plus broadcasts.
- Comparing counters shows whether a problem is line noise (communication errors rising) or application-level (exception counter rising).
- Exact counting rules are implementation-dependent. [Inference]

---

### Function Code 07: Read Exception Status

**Read Exception Status** returns one byte containing eight **device-defined** status bits (the "exception coils"). The meaning of each bit is not standardized. For example, a manufacturer may define bit 0 as "alarm active" and bit 1 as "output overload".

**Request PDU**

| Field | Size | Value |
| --- | --- | --- |
| Function code | 1 byte | `0x07` |

**Response PDU**

| Field | Size | Value |
| --- | --- | --- |
| Function code | 1 byte | `0x07` |
| Output data | 1 byte | 8 exception status bits (bit 0 is the least significant bit) |

**Example**

```text
Request (RTU):   11 07 [CRC_L] [CRC_H]
Response (RTU):  11 07 6D [CRC_L] [CRC_H]
```

The data byte `0x6D` is `0110 1101` in binary. Bits 0, 2, 3, 5, and 6 are set, so five device-specific conditions are active. Their meanings come from the device manual.

**Key Points**

- The request has no data field, making this the lightest-weight status poll in the protocol.
- It is intended as a fast summary of device health in place of reading multiple coils or registers.

---

### Function Code 08: Diagnostics

The **Diagnostics** function provides serial line testing and counter access. It uses a 2-byte sub-function code followed by a data field.

**Request and Response PDU**

| Field | Size | Description |
| --- | --- | --- |
| Function code | 1 byte | `0x08` |
| Sub-function | 2 bytes | Selects the diagnostic operation |
| Data | N × 2 bytes | Sub-function-specific, usually 2 bytes |

For most sub-functions the normal response **echoes** the request or returns a counter value in the data field.

#### Sub-Function Codes

| Sub-function | Name | Request Data | Response Data |
| --- | --- | --- | --- |
| `0x0000` (0) | Return Query Data | Any N × 2 bytes | Echo of request data |
| `0x0001` (1) | Restart Communications Option | `0x0000` or `0xFF00` | Echo of request |
| `0x0002` (2) | Return Diagnostic Register | `0x0000` | 16-bit diagnostic register (device-defined) |
| `0x0003` (3) | Change ASCII Input Delimiter | Character in high byte, `0x00` in low byte | Echo of request |
| `0x0004` (4) | Force Listen Only Mode | `0x0000` | No response returned |
| `0x000A` (10) | Clear Counters and Diagnostic Register | `0x0000` | Echo of request |
| `0x000B` (11) | Return Bus Message Count | `0x0000` | Total message count |
| `0x000C` (12) | Return Bus Communication Error Count | `0x0000` | CRC/LRC error count |
| `0x000D` (13) | Return Bus Exception Error Count | `0x0000` | Exception response count |
| `0x000E` (14) | Return Server Message Count | `0x0000` | Messages addressed to the server |
| `0x000F` (15) | Return Server No Response Count | `0x0000` | Messages with no response |
| `0x0010` (16) | Return Server NAK Count | `0x0000` | Exception 07 count |
| `0x0011` (17) | Return Server Busy Count | `0x0000` | Exception 06 count |
| `0x0012` (18) | Return Bus Character Overrun Count | `0x0000` | Overrun error count |
| `0x0014` (20) | Clear Overrun Counter and Flag | `0x0000` | Echo of request |

Other sub-function codes are reserved. A request with an unsupported sub-function returns exception `0x01` (Illegal Function).

#### Sub-Function 0x0000: Return Query Data (Loopback Test)

The server returns exactly the data it received. This is the standard **link integrity test**. It verifies the client-to-server and server-to-client paths, framing, and CRC without touching process data.

**Example**

```text
Request (RTU):   11 08 00 00 A5 37 [CRC_L] [CRC_H]
Response (RTU):  11 08 00 00 A5 37 [CRC_L] [CRC_H]
```

| Byte(s) | Meaning |
| --- | --- |
| `11` | Unit address 17 |
| `08` | Diagnostics |
| `00 00` | Sub-function 0 (Return Query Data) |
| `A5 37` | Test data, echoed back unchanged |

The test data may be longer than 2 bytes, up to the PDU limit. This allows testing larger frames and detecting data-dependent line faults using patterns such as `0x5555` and `0xAAAA`.

**Key Points**

- A loopback that fails (timeout or mismatched echo) after an earlier success indicates a link-level problem such as wiring, termination, baud rate, or parity.
- A successful loopback combined with failing data reads suggests an application-level or addressing problem.

#### Sub-Function 0x0001: Restart Communications Option

Re-initializes the server's serial port and communications event logic, and brings the server out of Listen Only Mode. Data `0xFF00` additionally clears the communications event log, while `0x0000` leaves it intact.

```text
Request:   11 08 00 01 FF 00 [CRC]
Response:  11 08 00 01 FF 00 [CRC]
```

This is the only request a server in Listen Only Mode will act on, so it is the remote recovery path from that mode.

#### Sub-Function 0x0002: Return Diagnostic Register

Returns a 16-bit register whose bit assignments are **device-defined**. The specification does not standardize its contents, so refer to the device manual.

#### Sub-Function 0x0003: Change ASCII Input Delimiter

Applies to Modbus ASCII only. It changes the frame end delimiter from the default line feed (`0x0A`) to the character supplied in the high byte of the data field.

#### Sub-Function 0x0004: Force Listen Only Mode

Forces the server into **Listen Only Mode**. The server keeps monitoring traffic and updating counters but does not respond to any request, including broadcasts. This isolates a faulty device on a shared bus.

**Key Points**

- **No response** is returned to this request. The client should expect to wait out its timeout.
- Recovery requires sub-function `0x0001`, a power cycle, or a device-specific action.

#### Sub-Functions 0x000A to 0x0014: Counters

Counter sub-functions use data `0x0000` in the request and return the 16-bit counter value in the response data field. Clear Counters and Clear Overrun echo the request.

| Counter | Counts |
| --- | --- |
| **Bus Message Count** (0x0B) | Every valid message detected on the line, regardless of destination |
| **Bus Communication Error Count** (0x0C) | CRC/LRC errors detected |
| **Bus Exception Error Count** (0x0D) | Exception responses returned by the server |
| **Server Message Count** (0x0E) | Messages addressed to the server, including broadcasts |
| **Server No Response Count** (0x0F) | Messages for which no response was returned (for example, broadcasts) |
| **Server NAK Count** (0x10) | Exception 07 (Negative Acknowledge) responses |
| **Server Busy Count** (0x11) | Exception 06 (Server Device Busy) responses |
| **Bus Character Overrun Count** (0x12) | Frames lost because the character buffer overran |

**Counter behavior**

- Counters are **16-bit unsigned** and wrap from 65535 to 0. Deltas must be computed modulo $2^{16}$:

$$\Delta = (C_{\text{new}} - C_{\text{old}}) \bmod 65536$$

- Counters are cleared by sub-function `0x000A` and on power-up. Retention across power cycles and restarts is device-specific.

**Example**

```text
Request:   11 08 00 0C 00 00 [CRC]
Response:  11 08 00 0C 00 2A [CRC]
```

The server reports `0x002A` = 42 CRC errors since the counters were last cleared.

**Error rate estimate.** A rough line quality metric over an observation interval is:

$$r_{\text{err}} = \frac{\Delta C_{\text{comm\_err}}}{\Delta C_{\text{bus\_msg}} + \Delta C_{\text{comm\_err}}}$$

[Inference] The bus message counter counts valid messages and the communication error counter counts invalid ones, so their sum approximates the total frames observed. Exact counting rules vary by implementation.

---

### Function Code 11: Get Comm Event Counter

Returns a **status word** and an **event count**. The event counter increments once for every message that completes successfully, which helps determine whether a command was processed even if the client never saw the response.

**Response PDU**

| Field | Size | Description |
| --- | --- | --- |
| Function code | 1 byte | `0x0B` |
| Status | 2 bytes | `0xFFFF` if the server is busy with a previous command, `0x0000` otherwise |
| Event count | 2 bytes | Count of successful messages |

**Example**

```text
Request:   11 0B [CRC]
Response:  11 0B 00 00 01 08 [CRC]
```

Status `0x0000` means not busy, and event count `0x0108` equals 264 successful messages.

**Event counter rules**

- Incremented for each message that completes without an exception response.
- **Not** incremented for exception responses, poll commands such as FC 11 itself, or fetch-event-counter commands.
- Can be cleared by sub-function `0x000A` or by Restart Communications Option.

**Typical use: verifying a write after a timeout**

```mermaid
sequenceDiagram
    participant C as Client
    participant S as Server
    C->>S: FC 0B (read event counter)
    S-->>C: count = 100
    C->>S: FC 10 Write Multiple Registers
    Note over C,S: Response lost or timed out
    C->>S: FC 0B (read event counter)
    S-->>C: count = 101
    Note over C: Counter advanced by 1, so the write completed
```

If the counter advanced by one, the write was processed and need not be repeated. If it did not advance, the write was not executed and can be retried.

---

### Function Code 12: Get Comm Event Log

Returns the status word, event count, message count, and a byte-oriented **event log** of recent communication events, up to 64 bytes, with the newest event first.

**Response PDU**

| Field | Size | Description |
| --- | --- | --- |
| Function code | 1 byte | `0x0C` |
| Byte count | 1 byte | Number of following bytes |
| Status | 2 bytes | `0xFFFF` busy, `0x0000` not busy |
| Event count | 2 bytes | Successful message count (same as FC 11) |
| Message count | 2 bytes | Messages processed since the last restart, clear counters, or power-up |
| Events | 0–64 bytes | Event bytes, byte 0 is the most recent |

**Event byte formats**

| Event Type | Byte Pattern | Meaning |
| --- | --- | --- |
| Server received message | Bit 7 = 1 | Receive event. Lower bits flag: bit 1 communication error, bit 4 character overrun, bit 5 currently in Listen Only Mode, bit 6 broadcast received |
| Server sent message | Bit 7 = 0, bit 6 = 1 | Send event. Lower bits flag: bit 0 read exception sent (01–03), bit 1 server abort exception (04), bit 2 server busy exception (05, 06), bit 3 server program NAK exception (07), bit 4 write timeout error, bit 5 currently in Listen Only Mode |
| Entered Listen Only Mode | `0x04` | Server entered Listen Only Mode |
| Initiated communication restart | `0x00` | Communications restarted, cleared, or powered up |

**Example**

```text
Request:   11 0C [CRC]
Response:  11 0C 08 00 00 01 08 01 21 40 00 [CRC]
```

| Bytes | Meaning |
| --- | --- |
| `08` | Byte count: 8 bytes follow |
| `00 00` | Status: not busy |
| `01 08` | Event count: 264 |
| `01 21` | Message count: 289 |
| `40` | Most recent event: a send event (bits 7:6 = `01`) with no flags set, meaning a normal response was sent |
| `00` | Oldest event: communications restart or power-up |

[Inference] Some devices populate the log only partially or not at all. Decode event bytes against both the specification tables and the device manual.

**Key Points**

- The log holds at most 64 events and behaves as a circular buffer, so older events are discarded.
- Useful for post-mortem analysis: after a communication fault, the log shows whether messages arrived with errors, whether exceptions were returned, and whether the device entered Listen Only Mode.

---

### Function Code 17: Report Server ID

Returns a description of the server type, run status, and device-specific additional data. The format of the data is **vendor-defined**.

**Response PDU**

| Field | Size | Description |
| --- | --- | --- |
| Function code | 1 byte | `0x11` |
| Byte count | 1 byte | Number of following bytes |
| Server ID | Variable | Device-specific identification |
| Run indicator status | 1 byte | `0x00` = OFF, `0xFF` = ON |
| Additional data | Variable | Device-specific (model, firmware, and so on) |

**Example**

```text
Request:   11 11 [CRC]
Response:  11 11 0C 53 4D 41 52 54 2D 4D 54 52 FF 01 02 [CRC]
```

The byte count `0x0C` covers the 12 bytes that follow: the ASCII text `SMART-MTR` (9 bytes: `53 4D 41 52 54 2D 4D 54 52`), the run indicator `0xFF` (running), and two additional bytes `01 02`. The layout inside the data is not defined by the standard, so the output is machine-parseable only once the vendor format is known.

**Key Points**

- Because the content is non-standard, prefer FC 43/14 (Read Device Identification) for portable identification.

---

### Function Code 43 / MEI 14: Read Device Identification

Read Device Identification uses the **Encapsulated Interface Transport** (function code `0x2B`, 43) with MEI type `0x0E`. It returns standardized, structured identification objects and works on both serial and TCP.

**Request PDU**

| Field | Size | Description |
| --- | --- | --- |
| Function code | 1 byte | `0x2B` |
| MEI type | 1 byte | `0x0E` |
| Read Device ID code | 1 byte | `01` basic stream, `02` regular stream, `03` extended stream, `04` individual object access |
| Object ID | 1 byte | Starting object, or the single object for code `04` |

**Response PDU**

| Field | Size | Description |
| --- | --- | --- |
| Function code | 1 byte | `0x2B` |
| MEI type | 1 byte | `0x0E` |
| Read Device ID code | 1 byte | Echo |
| Conformity level | 1 byte | Identification level supported, and whether individual access is supported |
| More follows | 1 byte | `0x00` or `0xFF` |
| Next object ID | 1 byte | Next object when more follows |
| Number of objects | 1 byte | Objects in this response |
| Object list | Variable | Each entry: Object ID (1 byte), Length (1 byte), Value (Length bytes) |

**Standard object IDs**

| Object ID | Category | Name | Type |
| --- | --- | --- | --- |
| `0x00` | Basic (mandatory) | VendorName | ASCII string |
| `0x01` | Basic (mandatory) | ProductCode | ASCII string |
| `0x02` | Basic (mandatory) | MajorMinorRevision | ASCII string |
| `0x03` | Regular (optional) | VendorUrl | ASCII string |
| `0x04` | Regular (optional) | ProductName | ASCII string |
| `0x05` | Regular (optional) | ModelName | ASCII string |
| `0x06` | Regular (optional) | UserApplicationName | ASCII string |
| `0x07`–`0x7F` | Reserved |  |  |
| `0x80`–`0xFF` | Extended (optional) | Vendor-defined | Device-specific |

**Example (basic stream read, Modbus TCP)**

```text
Request:   00 01 00 00 00 05 01 2B 0E 01 00
Response:  00 01 00 00 00 1B 01 2B 0E 01 01 00 00 03
           00 07 41 63 6D 65 20 49 6E 63         (object 0: "Acme Inc")
           01 06 58 32 30 30 30 31               (object 1: "X20001")
           02 04 31 2E 30 32                     (object 2: "1.02")
```

The Length field in the MBAP header is `0x1B` (27): unit ID (1) + FC (1) + MEI (1) + code (1) + conformity (1) + more follows (1) + next object (1) + object count (1) + 19 bytes of objects (`00 07` + 7 characters, `01 06` + 6 characters, `02 04` + 4 characters) = 27 bytes. In the first object, the value `41 63 6D 65 20 49 6E` spells "Acme In", so the value shown in the comment above should be read as the 7-byte string "Acme In". [Inference] The sample values are illustrative, and a real parser should rely on each object's length byte rather than on assumed text.

**Key Points**

- Code `04` requests a single object, whereas codes `01` to `03` stream groups of objects.
- When the response does not fit in one PDU, **More Follows** is `0xFF`, and the client issues another request starting at **Next Object ID**.
- This is the preferred identification method for new designs because it is structured and works over TCP.

---

### Listen Only Mode and Bus Isolation

Listen Only Mode removes a misbehaving server from a shared RS-485 bus without physical access.

```mermaid
stateDiagram-v2
    [*] --> Online : Power-up / Restart
    Online --> ListenOnly : FC 08, Sub 0004 (Force Listen Only)
    ListenOnly --> Online : FC 08, Sub 0001 (Restart Communications)
    ListenOnly --> Online : Power cycle
    Online --> Online : Normal request / response
    ListenOnly --> ListenOnly : All other requests (no response)
```

**Behavior in Listen Only Mode**

- The server does not respond to any request, including diagnostic reads.
- It continues monitoring messages and updating internal counters.
- Entry into the mode is recorded in the communication event log.
- Exit requires a Restart Communications Option command or a power cycle.

---

### Implementation Examples

#### Python: Building Diagnostic Frames (Raw RTU)

```python
import struct

def crc16_modbus(data: bytes) -> int:
    crc = 0xFFFF
    for b in data:
        crc ^= b
        for _ in range(8):
            crc = (crc >> 1) ^ 0xA001 if crc & 1 else crc >> 1
    return crc

def build_rtu(unit: int, pdu: bytes) -> bytes:
    body = bytes([unit]) + pdu
    return body + struct.pack("<H", crc16_modbus(body))   # CRC low byte first

def diag_request(unit: int, subfunction: int, data: int = 0) -> bytes:
    pdu = struct.pack(">BHH", 0x08, subfunction, data)
    return build_rtu(unit, pdu)

def hexs(b: bytes) -> str:
    return b.hex(" ").upper()

print(hexs(diag_request(0x11, 0x0000, 0xA537)))   # loopback
print(hexs(diag_request(0x11, 0x000C, 0x0000)))   # read comm error counter
```

**Output**

The first four bytes of each frame are deterministic. The two trailing CRC bytes are produced by the CRC routine when the code runs.

```text
11 08 00 00 A5 37 [CRC_L] [CRC_H]
11 08 00 0C 00 00 [CRC_L] [CRC_H]
```

#### Python: Polling Counters with Wrap Handling

```python
def counter_delta(new: int, old: int) -> int:
    return (new - old) & 0xFFFF

class DiagMonitor:
    def __init__(self, read_counter):
        # read_counter(subfunction) -> int, supplied by the transport layer
        self.read_counter = read_counter
        self.last = {}

    def poll(self):
        report = {}
        for name, sub in (("bus_msg", 0x0B),
                          ("comm_err", 0x0C),
                          ("exc_err", 0x0D),
                          ("srv_msg", 0x0E)):
            now = self.read_counter(sub)
            prev = self.last.get(name, now)
            report[name] = counter_delta(now, prev)
            self.last[name] = now
        return report
```

If the counters were cleared or the device restarted, a counter may move backward, and modulo arithmetic then produces a large false delta. Detect this by noting a decrease over a short interval, and re-baseline.

#### Python: Using pymodbus

```python
from pymodbus.client import ModbusSerialClient

client = ModbusSerialClient(port="/dev/ttyUSB0", baudrate=19200,
                            parity="E", stopbits=1, bytesize=8, timeout=1)
client.connect()

rr = client.diag_query_data(msg=b"\xA5\x37", slave=17)
print(rr)
client.close()
```

[Inference] pymodbus provides diagnostic helpers such as `diag_query_data`, `diag_read_bus_message_count`, and `diag_return_diagnostic_register`, along with `read_exception_status` and `report_slave_id`. Method names and the addressing keyword (`unit`, `slave`, or `device_id` depending on the release) vary between versions, so confirm against the installed version. Many TCP-only devices return exception `0x01` for these requests.

#### C: Server-Side Counter Handling (Sketch)

```c
#include <stdint.h>
#include <string.h>

typedef struct {
    uint16_t bus_message;
    uint16_t bus_comm_error;
    uint16_t bus_exception;
    uint16_t server_message;
    uint16_t server_no_response;
    uint16_t server_nak;
    uint16_t server_busy;
    uint16_t char_overrun;
    uint16_t event_counter;
    uint8_t  listen_only;
} mb_diag_t;

static mb_diag_t diag;

/* Called by the frame receiver after CRC check */
void mb_on_frame(int crc_ok, int for_me, int broadcast)
{
    if (!crc_ok) { diag.bus_comm_error++; return; }
    diag.bus_message++;
    if (!for_me && !broadcast) return;
    diag.server_message++;
    if (broadcast) diag.server_no_response++;
}

/* Handler for FC 08. Returns response data length, or -1 for Illegal Function */
int mb_diag_handler(uint16_t sub, uint16_t data_in, uint16_t *data_out)
{
    switch (sub) {
    case 0x0000: *data_out = data_in; return 2;               /* loopback */
    case 0x000A: {                                            /* clear counters */
        uint8_t keep = diag.listen_only;
        memset(&diag, 0, sizeof diag);
        diag.listen_only = keep;
        *data_out = data_in;
        return 2;
    }
    case 0x000B: *data_out = diag.bus_message;        return 2;
    case 0x000C: *data_out = diag.bus_comm_error;     return 2;
    case 0x000D: *data_out = diag.bus_exception;      return 2;
    case 0x000E: *data_out = diag.server_message;     return 2;
    case 0x000F: *data_out = diag.server_no_response; return 2;
    default:     return -1;   /* exception 01 */
    }
}
```

The sketch omits Listen Only Mode handling, the event log, and validation of request data values.

---

### Interpreting Counters for Troubleshooting

| Observation | Likely Cause | Action |
| --- | --- | --- |
| Bus communication error count rising quickly | Noise, poor termination, wrong parity, missing bias, or duplicate addresses | Inspect cabling, termination at both ends, grounding, and bias resistors |
| Bus message count rising but server message count flat | Other devices are communicating, but not with this server | Check the client's polling addresses |
| Server message count and exception count both rising | Client sending invalid addresses or functions | Review the register map and function codes |
| Server busy count rising | Device overloaded or performing long operations | Reduce poll rate and increase inter-request delay |
| Character overrun count rising | Device cannot service its UART fast enough | Lower the baud rate or reduce frame rate |
| Loopback succeeds, reads fail with exception | Link is healthy, request is invalid | Check addressing and data format |
| Loopback times out intermittently | Marginal physical layer | Check wiring, termination, biasing, baud rate, and cable length |
| Server no response count rising unexpectedly | Broadcast traffic or Listen Only Mode | Check the event log and issue Restart Communications |

**Diagnostic procedure**

```mermaid
flowchart TD
    A[Device not responding or erratic] --> B[Send FC 08 Sub 0000 loopback]
    B --> C{Echo OK?}
    C -- No --> D[Check physical layer:<br/>wiring, termination, baud, parity, address]
    C -- Yes --> E[Read counters: Sub 0B to 12]
    E --> F{Comm error count<br/>rising?}
    F -- Yes --> D
    F -- No --> G{Exception count<br/>rising?}
    G -- Yes --> H[Review requests:<br/>addresses, quantities, function codes]
    G -- No --> I{Busy count<br/>rising?}
    I -- Yes --> J[Reduce poll rate or load]
    I -- No --> K[Read event log FC 12<br/>and exception status FC 07]
```

---

### Diagnostics on Modbus TCP

Modbus TCP relies on TCP's own reliability, so serial-line counters such as CRC errors and character overruns have little meaning on a TCP connection.

- Many TCP devices do not implement FC 07, 08, 11, 12, or 17, and return exception `0x01`.
- Some TCP devices implement FC 08 sub-function `0x0000` as a simple application-level echo test.
- TCP-specific diagnostics normally come from the network layer: connection state, retransmissions, round-trip time, and socket errors, using tools such as `ping`, `netstat`, Wireshark, or managed-switch statistics.
- FC 43/14 is the diagnostic function most consistently supported on TCP.
- TCP-to-serial gateways commonly offer their own proprietary diagnostics and may return exceptions `0x0A` (Gateway Path Unavailable) and `0x0B` (Gateway Target Device Failed to Respond) when the serial side fails.

---

### Exception Responses for Diagnostic Functions

| Condition | Exception |
| --- | --- |
| Function or sub-function not supported | `0x01` Illegal Function |
| Invalid data field value (for example, Restart Communications Option with a value other than `0x0000` or `0xFF00`) | `0x03` Illegal Data Value |
| Incorrect request length | `0x03` Illegal Data Value |
| Unrecoverable failure during execution | `0x04` Server Device Failure |

The exception function code is the request code plus `0x80`: FC 07 becomes `0x87`, FC 08 becomes `0x88`, FC 11 becomes `0x8B`, FC 12 becomes `0x8C`, FC 17 becomes `0x91`, and FC 43 becomes `0xAB`.

---

### Best Practices

1. **Test link integrity first.** Use loopback (FC 08, sub-function `0x0000`) before attributing a fault to the application layer.
2. **Capture baselines.** Clear counters during commissioning and record the rate of change under normal conditions.
3. **Use modulo arithmetic** for deltas to handle 16-bit wraparound, and detect device restarts by watching for backward jumps.
4. **Limit diagnostic polling.** Each request and response consumes serial bandwidth, and at 9600 baud a short exchange occupies tens of milliseconds.
5. **Verify support before depending on it.** Check the device's function list and handle exception `0x01` gracefully.
6. **Use Listen Only Mode carefully.** A silenced server needs an additional command to recover, so test the restart path before using the mode in production.
7. **Use event counters to resolve ambiguity** after a timeout on a non-idempotent write.
8. **Prefer FC 43/14** over FC 17 for portable identification, and decode Report Server ID data only with a documented vendor profile.
9. **Log diagnostic readings with timestamps** and device addresses so trends can be correlated with plant events.
10. **Protect diagnostic access.** Modbus has no built-in authentication, so restrict access using network segmentation, firewalls, and gateway filtering.

---

### Security Considerations

- **Denial of service:** Sub-function `0x0004` can silence a device until it is restarted, and sub-function `0x0001` can reset communications state.
- **Evidence tampering:** Sub-function `0x000A` clears counters, and Restart Communications Option with `0xFF00` clears the event log, erasing diagnostic evidence.
- **Reconnaissance:** Report Server ID and Read Device Identification disclose vendor, model, and firmware revision, which helps an attacker select targeted exploits.
- **Mitigation:** Deploy firewalls with deep packet inspection that allow only required function codes, restrict diagnostic function codes to engineering workstations, and consider Modbus/TCP Security (TLS) where supported.

---

### Conclusion

Modbus diagnostic functions give a compact toolkit for assessing link and device health. Read Exception Status gives a quick device summary, Diagnostics (FC 08) provides loopback tests and per-category counters, Get Comm Event Counter and Event Log support message accounting and event history, and Report Server ID and Read Device Identification supply identity. They are mainly oriented toward serial lines, where counters of CRC errors, exceptions, busy responses, and overruns let a technician separate physical-layer faults from application-level mistakes. Support is optional and device-specific, so effective use depends on confirming implemented functions, handling counter wraparound and reset behavior, and guarding against misuse of disruptive sub-functions.

---

**Related Topics**

- Modbus Exception Responses
- Modbus RTU Framing, CRC-16, and Timing (t1.5 / t3.5)
- Modbus ASCII Framing and LRC
- RS-485 Physical Layer: Termination, Biasing, and Grounding
- Modbus Conformance Classes and Device Identification
- Modbus Function Codes Overview (public, user-defined, reserved)
- Modbus Gateway Design and Gateway Exceptions
- Modbus TCP MBAP Header and Connection Management
- Serial Bus Troubleshooting with Protocol Analyzers
- Modbus Security and Modbus/TCP Security (TLS)
- Polling Strategies and Timeout Handling