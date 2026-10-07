## Modbus Exception Responses

### Introduction

A Modbus **exception response** is the message a server (historically "slave") returns when it has received a well-formed request but cannot carry it out. It is the protocol's application-level error report. The response reuses the request's function code with the most significant bit set (function code + `0x80`) and carries a single **exception code** byte that identifies the reason. Because the PDU (Protocol Data Unit) is transport independent, exception responses are identical in Modbus RTU, Modbus ASCII, and Modbus TCP. Only the surrounding Application Data Unit (ADU) differs: address and CRC on RTU, colon/LRC/CR LF on ASCII, and the MBAP header on TCP. Exception handling is defined in the *Modbus Application Protocol Specification V1.1b3*.

**Key Points**

- Exception PDU = 2 bytes: (request function code OR `0x80`) followed by one exception code byte.
- The exception function code is always in the range `0x81`–`0xFF` because valid request codes are 1–127.
- Exceptions report problems with a request that arrived intact. Corrupted frames (bad CRC/LRC, framing errors) are silently discarded and produce no exception; the client sees a timeout.
- Broadcast requests never produce a response, including exceptions.
- Standard exception codes: 01, 02, 03, 04, 05, 06, 07, 08, 0A, 0B.
- An exception is a normal, valid response from a healthy server, so clients must handle it separately from timeouts and communication failures.

### Where Exceptions Fit in the Server Processing Flow

```mermaid
flowchart TD
    A["Frame received"] --> B{"Frame valid? (CRC/LRC, parity, length, MBAP)"}
    B -- "No" --> X["Discard silently (client times out)"]
    B -- "Yes" --> C{"Addressed to this server?"}
    C -- "No" --> Y["Ignore"]
    C -- "Yes" --> D{"Function code supported?"}
    D -- "No" --> E1["Exception 01 Illegal Function"]
    D -- "Yes" --> F{"Data address valid?"}
    F -- "No" --> E2["Exception 02 Illegal Data Address"]
    F -- "Yes" --> G{"Data value / quantity valid?"}
    G -- "No" --> E3["Exception 03 Illegal Data Value"]
    G -- "Yes" --> H{"Action succeeds?"}
    H -- "No" --> E4["Exception 04 Server Device Failure"]
    H -- "Yes" --> I["Normal response"]
```

The order of the checks in the diagram follows the specification's guidance for the validation sequence: function first, then address, then value, then execution.

### Exception Response Format

```plaintext
Normal request PDU:    +--------+----------------------+
| FC     | Data                 |
                       +--------+----------------------+

Exception response:    +----------------+----------------+
| FC | 0x80      | Exception Code |
| 1 byte         | 1 byte         |
                       +----------------+----------------+
```

$$FC_{exception} = FC_{request} \vee \text{0x80}$$

The client recovers the original function code and detects an exception by testing bit 7:

$$\text{is\_exception} = (FC_{response} \wedge \text{0x80}) \neq 0, \qquad FC_{request} = FC_{response} \wedge \text{0x7F}$$

#### Exception Function Code Table

| Request FC | Hex | Exception FC | Hex |
| --- | --- | --- | --- |
| 01 Read Coils | 0x01 | 129 | 0x81 |
| 02 Read Discrete Inputs | 0x02 | 130 | 0x82 |
| 03 Read Holding Registers | 0x03 | 131 | 0x83 |
| 04 Read Input Registers | 0x04 | 132 | 0x84 |
| 05 Write Single Coil | 0x05 | 133 | 0x85 |
| 06 Write Single Register | 0x06 | 134 | 0x86 |
| 15 Write Multiple Coils | 0x0F | 143 | 0x8F |
| 16 Write Multiple Registers | 0x10 | 144 | 0x90 |
| 22 Mask Write Register | 0x16 | 150 | 0x96 |
| 23 Read/Write Multiple Registers | 0x17 | 151 | 0x97 |
| 43 Encapsulated Interface Transport | 0x2B | 171 | 0xAB |

### Exception Codes

| Code | Name | Meaning |
| --- | --- | --- |
| 01 (0x01) | Illegal Function | The function code is not supported by the server, or is not allowed in its current state |
| 02 (0x02) | Illegal Data Address | The starting address, or starting address plus quantity, is not an allowed address for the server |
| 03 (0x03) | Illegal Data Value | A value in the data field (quantity, byte count, coil value, register value) is not acceptable |
| 04 (0x04) | Server Device Failure | An unrecoverable error occurred while the server was attempting the requested action |
| 05 (0x05) | Acknowledge | The server accepted a long-duration request and is processing it; the client should not resend |
| 06 (0x06) | Server Device Busy | The server is engaged in a long-duration command; the client should retry later |
| 07 (0x07) | Negative Acknowledge | A programming function (FC 13/14) could not be performed; the client should request diagnostic information |
| 08 (0x08) | Memory Parity Error | A parity error was detected in extended memory while reading file records (FC 20/21) |
| 10 (0x0A) | Gateway Path Unavailable | A gateway could not allocate an internal path from the input port to the output port |
| 11 (0x0B) | Gateway Target Device Failed to Respond | No response was obtained from the device behind the gateway |

Exception codes 09, 0C, and above are not defined in the base specification. Some vendors use them or use codes in user-defined ranges, so the device manual should be consulted.

### Detailed Semantics of Each Exception

#### Exception 01: Illegal Function

Raised when the server does not implement the function code or cannot execute it in its present state. Typical causes:

- The device supports only a subset of functions (for example FC 03 and FC 06 but not FC 22 or FC 23).
- A serial-only function (FC 07, 08, 11, 12, 17) is sent to a Modbus TCP server.
- A user-defined or unknown code is sent to a device that does not implement it.
- The server is in a mode that disallows the operation, such as a configuration lock.

**Example**

```plaintext
Request PDU:  04 00 00 00 02        (Read Input Registers)
Response PDU: 84 01                 (device has no FC 04)
```

#### Exception 02: Illegal Data Address

Raised when the requested address range falls outside what the device defines for that table. The check applies to the whole range, so a request whose start is valid but whose end extends beyond the map typically fails entirely.

$$\text{valid} \iff \text{start} \ge \text{base} \;\wedge\; \text{start} + \text{quantity} - 1 \le \text{limit}$$

**Example**

A device defines holding registers 0–99. A request for 10 registers starting at 95 covers 95–104:

```plaintext
Request PDU:  03 00 5F 00 0A
Response PDU: 83 02
```

Common causes are off-by-one addressing (zero-based PDU addresses versus one-based reference numbers), reading across a gap in the register map, and using the wrong table (for example, a coil address sent with FC 03). Some devices tolerate gaps and return zeros instead of raising exception 02, and behavior varies by vendor.

#### Exception 03: Illegal Data Value

Raised when a field in the request is structurally acceptable to the frame but not acceptable to the operation. It signals a problem with a value, not with a storage location. Typical triggers:

- Quantity outside the allowed range (0, or above 125 registers for FC 03/04, 123 for FC 16, 2000 bits for FC 01/02, 1968 for FC 15).
- Byte count inconsistent with the quantity (for example FC 16 byte count is not twice the register count).
- Coil value in FC 05 other than `0xFF00` or `0x0000`.
- A register value outside the device's permitted range (for example a setpoint above a configured limit), on devices that validate writes.

**Example**

```plaintext
Request PDU:  05 00 AC 12 34        (coil value 0x1234 is illegal)
Response PDU: 85 03
```

#### Exception 04: Server Device Failure

Raised when the request is valid but the server fails while executing it. Examples include a hardware fault, a failed write to non-volatile memory, an attempt to write a protected or read-only parameter on devices that report this way, or a firmware error. It is the general-purpose "the device tried and failed" code, and some vendors use it for conditions such as writes rejected because the device is running or locked. Meaning varies by vendor.

#### Exception 05: Acknowledge

Used for long-duration operations. The server confirms receipt and starts processing, but the operation is not finished. The client must not treat this as a completed request and must not repeat it. It may poll for completion using a program-poll function or by reading a status register, depending on the device. Support is rare in modern devices.

#### Exception 06: Server Device Busy

The server is occupied with a long-duration command and cannot accept the new request. The client should retry after a delay and may use exponential back-off. Examples include a device performing a flash write, a calibration cycle, or a firmware update.

#### Exception 07: Negative Acknowledge

Associated with the legacy programming functions FC 13 and FC 14. It indicates the requested program function could not be performed. It is essentially never seen on modern devices.

#### Exception 08: Memory Parity Error

Associated with File Record functions FC 20 and FC 21. It indicates a parity error in the extended memory that holds the file records. The client may retry, but repeated occurrences indicate a hardware fault.

#### Exceptions 0A and 0B: Gateway Errors

These originate from gateways such as Modbus TCP-to-RTU converters, not from the end device.

| Code | Typical Gateway Cause |
| --- | --- |
| 0A Gateway Path Unavailable | Gateway misconfigured, no route for the Unit ID, serial port unavailable, or request queue full |
| 0B Gateway Target Device Failed to Respond | The serial device at the mapped address did not reply within the gateway's timeout (wiring, wrong address, powered off, wrong baud rate) |

Some gateways instead return no response at all or simply close the TCP connection when the target does not answer, so the absence of `0x0B` does not prove the target is healthy.

### Exception Frames in Each Transport

Take the exception reply to a Read Holding Registers request for an illegal address from unit/server 17 (`0x11`).

#### Modbus RTU

```plaintext
Response ADU: 11 83 02 C1 34
```

| Bytes | Field |
| --- | --- |
| `11` | Server address |
| `83` | Exception function code (0x03 + 0x80) |
| `02` | Exception code |
| `C1 34` | CRC-16, low byte first (illustrative; recompute for real frames) |

The response is a valid frame with its own CRC, so it is recognized by the same 3.5-character silence framing as any other RTU reply.

#### Modbus ASCII

Sum of bytes: 0x11 + 0x83 + 0x02 = 0x96; LRC = 0x100 − 0x96 = 0x6A.

```plaintext
Response ADU: :1183026A<CR><LF>
```

#### Modbus TCP

```plaintext
Response ADU: 00 04  00 00  00 03  11  83  02
```

| Bytes | Field |
| --- | --- |
| `00 04` | Transaction ID (echoed from the request) |
| `00 00` | Protocol ID |
| `00 03` | Length (Unit ID + exception FC + exception code) |
| `11` | Unit ID |
| `83 02` | Exception PDU |

### Exceptions versus Other Failure Modes

A robust client must distinguish four situations.

| Situation | What the Client Observes | Cause |
| --- | --- | --- |
| Exception response | A valid frame with FC bit 7 set | The server understood the frame but refused or failed the request |
| Timeout (no response) | Nothing within the response timeout | Corrupted request, wrong address, server offline, broadcast, listen-only mode, gateway drop |
| Corrupted response | CRC/LRC error or malformed MBAP | Noise, termination problems, framing errors |
| Connection failure (TCP) | Refused, reset, or closed connection | Server down, connection limit reached, firewall |

Exceptions confirm that the link, addressing, and framing work, which makes them useful evidence during commissioning. An exception 02 on a first read, for instance, typically means the physical layer is fine and the address map is wrong.

### Client Handling

#### Decoding Logic

```python
EXCEPTION_NAMES = {
    0x01: "Illegal Function",
    0x02: "Illegal Data Address",
    0x03: "Illegal Data Value",
    0x04: "Server Device Failure",
    0x05: "Acknowledge",
    0x06: "Server Device Busy",
    0x07: "Negative Acknowledge",
    0x08: "Memory Parity Error",
    0x0A: "Gateway Path Unavailable",
    0x0B: "Gateway Target Device Failed to Respond",
}

class ModbusException(Exception):
    def __init__(self, function: int, code: int):
        self.function = function
        self.code = code
        name = EXCEPTION_NAMES.get(code, f"Unknown (0x{code:02X})")
        super().__init__(f"FC 0x{function:02X} failed: {name}")

def check_response(request_pdu: bytes, response_pdu: bytes) -> bytes:
    fc_resp = response_pdu[0]
    if fc_resp & 0x80:
        if len(response_pdu) != 2:
            raise ValueError("malformed exception PDU")
        if (fc_resp & 0x7F) != request_pdu[0]:
            raise ValueError("exception for a different function")
        raise ModbusException(fc_resp & 0x7F, response_pdu[1])
    if fc_resp != request_pdu[0]:
        raise ValueError("function code mismatch")
    return response_pdu

# Example
req = bytes([0x03, 0x00, 0x5F, 0x00, 0x0A])
resp = bytes([0x83, 0x02])
try:
    check_response(req, resp)
except ModbusException as e:
    print(e)
```

**Output**

```plaintext
FC 0x03 failed: Illegal Data Address
```

#### Recommended Client Actions by Exception

| Exception | Retry? | Recommended Action |
| --- | --- | --- |
| 01 Illegal Function | No | Mark the function as unsupported for this device; try an alternative (FC 03 instead of FC 04, FC 16 instead of FC 15) |
| 02 Illegal Data Address | No | Verify the addressing base and register map; split the block to find the offending address |
| 03 Illegal Data Value | No | Check quantity limits, byte count, and value ranges; correct the request |
| 04 Server Device Failure | Limited | Retry once or twice; alarm and check device state if persistent |
| 05 Acknowledge | No (do not resend) | Poll for completion or wait, then read status |
| 06 Server Device Busy | Yes, with back-off | Retry after a delay, for example 100 ms increasing exponentially to a cap |
| 08 Memory Parity Error | Limited | Retry; escalate to maintenance if it recurs |
| 0A Gateway Path Unavailable | Yes, with back-off | Check gateway configuration and load; reduce request rate |
| 0B Gateway Target Failed to Respond | Limited | Check serial wiring, address, baud rate, and gateway timeout |

Retrying requests that will deterministically fail (01, 02, 03) wastes bus time and, on serial networks, delays every other device on the segment.

#### Bisecting an Address Range

When a large block read fails with exception 02, a client can locate valid sub-ranges by halving the request.

```python
def read_valid_ranges(read_fn, start, count):
    """Return list of (start, values) for readable sub-blocks."""
    if count <= 0:
        return []
    try:
        return [(start, read_fn(start, count))]
    except ModbusException as e:
        if e.code != 0x02:
            raise
        if count == 1:
            return []                    # this single address is illegal
        half = count // 2
        return (read_valid_ranges(read_fn, start, half)
                + read_valid_ranges(read_fn, start + half, count - half))
```

This technique should be used during commissioning or discovery, not in the steady-state polling loop.

### Server Implementation Guidance

1. Validate in a consistent order: frame integrity, address match, function support, address range, value and quantity, execution.
2. Check the whole address range before performing any write; a multi-register write that fails part way should not leave a half-applied change unless documented.
3. Return the most specific applicable code: 02 for a bad location, 03 for a bad value, and reserve 04 for genuine execution failure.
4. Never respond to broadcast requests, even with an exception.
5. Never send an exception for a frame that failed CRC/LRC or framing checks.
6. Send exactly two PDU bytes: the modified function code and one exception code.
7. Echo the Transaction Identifier and Unit Identifier on Modbus TCP.
8. Document exception behavior in the manual: which functions are supported, what causes 04 versus 03 on write-protected registers, and whether gaps in the map raise 02 or return zero.

**Example: Server-side Validation (Python)**

```python
def handle_read_holding(pdu: bytes, regs: list[int]) -> bytes:
    fc = pdu[0]
    if len(pdu) != 5:
        return bytes([fc | 0x80, 0x03])
    start = int.from_bytes(pdu[1:3], "big")
    qty = int.from_bytes(pdu[3:5], "big")
    if not 1 <= qty <= 125:
        return bytes([fc | 0x80, 0x03])          # Illegal Data Value
    if start + qty > len(regs):
        return bytes([fc | 0x80, 0x02])          # Illegal Data Address
    data = b"".join(v.to_bytes(2, "big") for v in regs[start:start + qty])
    return bytes([fc, len(data)]) + data

regs = list(range(100))
print(handle_read_holding(bytes([0x03, 0x00, 0x5F, 0x00, 0x0A]), regs).hex(" "))
print(handle_read_holding(bytes([0x03, 0x00, 0x00, 0x00, 0x00]), regs).hex(" "))
print(handle_read_holding(bytes([0x03, 0x00, 0x00, 0x00, 0x02]), regs).hex(" "))
```

**Output**

```plaintext
83 02
83 03
03 04 00 00 00 01
```

### Diagnostics and Counters

On serial lines, the Diagnostics function (FC 08) exposes counters that help distinguish exception traffic from communication faults.

| Sub-function | Counter |
| --- | --- |
| 0x000B | Bus Message Count |
| 0x000C | Bus Communication Error Count (CRC errors) |
| 0x000D | Bus Exception Error Count (exceptions returned) |
| 0x000E | Server Message Count |
| 0x000F | Server No Response Count |
| 0x0010 | Server NAK Count |
| 0x0011 | Server Busy Count |

Comparing the **Bus Exception Error Count** with the **Bus Communication Error Count** shows whether a fault is a configuration problem (exceptions rising) or a physical-layer problem (CRC errors rising). FC 08 is not available on Modbus TCP, so packet captures and device logs are the main alternatives there.

### Gateway Behavior in Detail

```mermaid
sequenceDiagram
    participant C as TCP Client
    participant G as Gateway
    participant S as Serial Server
    C->>G: MBAP + FC 03 (Unit ID 5)
    G->>S: Addr 5 + FC 03 + CRC
    alt Serial server answers normally
        S-->>G: Normal response
        G-->>C: MBAP + normal PDU
    else Serial server returns exception
        S-->>G: Addr 5 + 0x83 + code + CRC
        G-->>C: MBAP + 0x83 + code (passed through)
    else No answer within gateway timeout
        G-->>C: MBAP + 0x83 + 0x0B
    else Gateway cannot route the request
        G-->>C: MBAP + 0x83 + 0x0A
    end
```

- Exceptions generated by the end device (01–04) are passed through unchanged with the original Transaction ID.
- Exceptions 0A and 0B are generated by the gateway itself.
- The gateway's timeout and retry settings determine how quickly 0B is produced; a client's response timeout must be longer than the gateway's, or the client will time out first and never see the exception.

### Security Considerations

- Exception responses reveal information. A sweep of Unit IDs, function codes, or addresses produces a pattern of `01`, `02`, and normal replies that maps a device's capabilities and register layout, which is why reconnaissance tools use it.
- Exception 01 to FC 43/14 or FC 17 tells an observer that identification is disabled.
- Industrial intrusion detection systems commonly alert on bursts of exception responses, which may signal scanning, misconfigured clients, or attempted writes to protected registers.
- Firewalls that filter by function code can drop disallowed requests silently or reset the connection; a silent drop appears to the client as a timeout, not an exception.

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Constant exception 01 | Function not supported, serial-only function on TCP, wrong protocol mode | Check the supported function list; use an alternative function |
| Exception 02 on the first register | Off-by-one addressing, wrong table, wrong register map | Test a known address; try base 0 and base 1; confirm FC 03 versus FC 04 |
| Exception 02 only on large blocks | Range crosses a gap or the map end | Read in smaller blocks or bisect the range |
| Exception 03 on a write | Value out of range, wrong coil encoding, byte count mismatch | Validate against limits; use `0xFF00` for ON |
| Exception 04 on a write | Register write-protected or device in run mode | Check device state, lock switch, or password |
| Exception 06 intermittently | Device performing background task | Add back-off and retry; reduce polling rate |
| Exception 0B | Serial device unresponsive behind the gateway | Verify wiring, baud rate, parity, and address; measure the bus |
| Exception 0A | Gateway overloaded | Reduce simultaneous requests; increase the gateway queue or timeout |
| Timeouts, not exceptions | Corrupted frames, wrong slave address, listen-only mode | Check physical layer and address; exceptions are not sent for bad frames |
| Malformed exception frame | Non-conforming device | Capture traffic; treat FC ≥ 0x80 as an error regardless of length |

Wireshark decodes exception responses under the `mbtcp` and `modbus` display filters, and the filter `modbus.exception_code` isolates them.

### Design Guidelines

1. Test bit 7 of the response function code on every response before parsing the data.
2. Verify the original function code (`FC & 0x7F`) matches the request before accepting an exception as the answer to it.
3. Classify exceptions as permanent (01, 02, 03) or transient (04, 06, 0A, 0B) and apply retry policies accordingly.
4. Log the function code, address range, and exception code together, since exception 02 is meaningless without the range that triggered it.
5. Keep polling loops from repeatedly issuing requests known to yield permanent exceptions.
6. Surface exceptions to operators as distinct from communication loss.
7. Set the client response timeout above any gateway timeout so gateway exceptions are received.
8. Provide a complete exception table in device documentation.

**Conclusion**

Modbus exception responses are a compact, two-byte error reporting mechanism: the request function code with bit 7 set, followed by an exception code that distinguishes unsupported functions (01), bad addresses (02), bad values (03), execution failures (04), long-running operations (05, 06), and gateway problems (0A, 0B). They are sent only for frames that arrived intact and were addressed to the server, and never for broadcasts or corrupted frames, so timeouts and exceptions indicate fundamentally different failure classes. Reliable clients decode exceptions explicitly, retry only transient conditions, and use exception patterns as diagnostic evidence. Exact usage of codes, especially 04 and the handling of gaps in register maps, varies by vendor, so device documentation should always be consulted.

**Related Topics**

- Modbus Function Codes
- Modbus Data Model (Coils, Discrete Inputs, Input Registers, Holding Registers)
- Modbus RTU Frame Structure and Timing
- Modbus TCP Frame Structure and MBAP Header
- Modbus Serial Diagnostics (FC 08) and Counters
- Modbus Gateways and Serial-to-Ethernet Conversion
- Client Retry, Timeout, and Back-Off Strategies
- Modbus Register Map Documentation Practices
- Intrusion Detection for Modbus Traffic
- Wireshark Analysis of Industrial Protocols