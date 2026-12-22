## Modbus Exception Responses

### Overview

A **Modbus exception response** is the standardized way a Modbus server (slave) tells a client (master) that it received a well-formed request frame but could not execute it successfully. Instead of returning the normal response PDU, the server returns a short error PDU containing an **exception function code** and a one-byte **exception code** that identifies the reason for the failure.

Exception responses are defined in the Modbus Application Protocol Specification (V1.1b3) and apply uniformly across all Modbus variants: Modbus RTU, Modbus ASCII, and Modbus TCP. Because the exception mechanism lives in the Protocol Data Unit (PDU), it is independent of the transport framing.

**Key Points**

- An exception response is returned only when the request was received without a communication error (valid framing and checksum) but processing failed.
- Communication errors (bad CRC/LRC, parity, framing) result in **no response**, not an exception response. The client detects these via timeout.
- The exception function code equals the request function code with the most significant bit set: $\text{Exception FC} = \text{Request FC} + 0\text{x}80$.
- The exception PDU is always exactly 2 bytes: the exception function code and the exception code.
- Broadcast requests (unit ID 0 in serial Modbus) are never answered, so no exception is ever returned for them.

---

### Exception Response PDU Structure

A normal response echoes the request function code. An exception response sets bit 7 of that function code and replaces the data field with a single exception code byte.

| Field | Size | Normal Response | Exception Response |
| --- | --- | --- | --- |
| Function code | 1 byte | Same as request (e.g., `0x03`) | Request FC + `0x80` (e.g., `0x83`) |
| Data | N bytes | Requested data | 1 byte: exception code |

Because valid Modbus function codes are in the range 1–127 (`0x01`–`0x7F`), bit 7 is always free to act as an error flag. The client tests this bit to distinguish success from failure:

$$\text{isException} = (\text{FC}_{\text{response}} \mathbin{\&} 0\text{x}80) \neq 0$$

**Example**

Client requests Read Holding Registers (FC `0x03`) from starting address `0x1000`, quantity `0x0002`, from unit 17. The address does not exist in the server.

Request ADU (Modbus RTU, hex):

```text
11 03 10 00 00 02 [CRC_L] [CRC_H]
```

Exception response ADU (Modbus RTU, hex):

```text
11 83 02 [CRC_L] [CRC_H]
```

| Byte | Value | Meaning |
| --- | --- | --- |
| Unit ID | `0x11` | Server address 17 |
| Function code | `0x83` | `0x03` + `0x80` (exception flag) |
| Exception code | `0x02` | Illegal Data Address |
| CRC | 2 bytes | Computed over the preceding bytes |

**Example (Modbus TCP)**

```text
Request:   00 01 00 00 00 06 11 03 10 00 00 02
Response:  00 01 00 00 00 03 11 83 02
```

| Field | Value | Notes |
| --- | --- | --- |
| Transaction ID | `00 01` | Echoed from request |
| Protocol ID | `00 00` | Always 0 for Modbus |
| Length | `00 03` | Unit ID + FC + exception code = 3 bytes |
| Unit ID | `11` | Echoed |
| Function code | `83` | Exception for FC 03 |
| Exception code | `02` | Illegal Data Address |

Note that in Modbus TCP the MBAP header's Length field shrinks to 3 because the PDU is only 2 bytes plus the unit identifier.

---

### Processing Flow

The following diagram shows how a server decides between a normal response, an exception response, and silence.

```mermaid
flowchart TD
    A[Request frame received] --> B{Frame valid?<br/>CRC/LRC, parity, framing}
    B -- No --> C[Discard frame<br/>No response]
    B -- Yes --> D{Addressed to this server<br/>or broadcast?}
    D -- Not for me --> C
    D -- Broadcast --> E[Execute silently<br/>No response]
    D -- Unicast --> F{Function code<br/>supported?}
    F -- No --> G[Exception 01<br/>Illegal Function]
    F -- Yes --> H{Data address<br/>valid?}
    H -- No --> I[Exception 02<br/>Illegal Data Address]
    H -- Yes --> J{Data value or<br/>quantity valid?}
    J -- No --> K[Exception 03<br/>Illegal Data Value]
    J -- Yes --> L{Execution<br/>successful?}
    L -- No --> M[Exception 04<br/>Server Device Failure]
    L -- Yes --> N[Normal response]
```

**Key Points**

- The validation order shown above is the order implied by the specification's examples: function code, then address, then value, then execution. Individual devices may order checks differently. [Inference]
- Many real devices return `0x02` for conditions the spec would classify as `0x03`, or vice versa, because vendor implementations vary.

---

### Standard Exception Codes

| Code (Hex) | Name | Meaning |
| --- | --- | --- |
| `0x01` | Illegal Function | The function code is not an allowable action for the server (unsupported, or not valid in the server's current state). |
| `0x02` | Illegal Data Address | The data address in the request is not allowable for the server. For a request with starting address $A$ and quantity $Q$, the range $A$ to $A+Q-1$ must lie within valid addresses. |
| `0x03` | Illegal Data Value | A value in the data field is not allowable (for example, an invalid quantity, or inconsistent byte count). It does not mean the value is wrong for the application logic, only that its structure is invalid. |
| `0x04` | Server Device Failure | An unrecoverable error occurred while the server attempted to perform the action. |
| `0x05` | Acknowledge | The server accepted a long-duration request and is processing it. The client should poll later; no failure has occurred. |
| `0x06` | Server Device Busy | The server is engaged in a long-duration command. The client should retry later. |
| `0x07` | Negative Acknowledge | Used with FC 13/14 (programming commands) when the server cannot perform the requested program function. Serial only. |
| `0x08` | Memory Parity Error | Used with FC 20/21 (file record access) when the server detects a parity error in extended memory. |
| `0x0A` | Gateway Path Unavailable | The gateway could not allocate an internal communication path from the input port to the output port. Usually indicates misconfiguration or overload. |
| `0x0B` | Gateway Target Device Failed to Respond | No response was obtained from the target device behind a gateway. Usually indicates the device is absent from the network. |

Codes `0x09` and other values are reserved by the specification; do not rely on them for portable behavior.

---

### Detailed Code Descriptions and Triggers

#### Exception 0x01: Illegal Function

Returned when the function code is not recognized or not implemented.

**Common causes**

- Client uses a function code the device does not support (for example, FC `0x17` Read/Write Multiple Registers on a minimal device).
- A function is valid but not permitted in the current mode (for example, a write while the device is in a locked state).
- The device supports only a subset of the Modbus conformance classes (Class 0, Class 1, Class 2).

**Example**

Request FC `0x2B` (Encapsulated Interface Transport / Read Device Identification) to a device that does not implement it:

```text
Request:   01 2B 0E 01 00 [CRC]
Response:  01 AB 01 [CRC]
```

#### Exception 0x02: Illegal Data Address

Returned when any part of the requested address range is invalid.

**Common causes**

- Reading registers beyond the device's register map.
- Off-by-one addressing errors, such as mixing 0-based protocol addresses with 1-based documentation addresses (for example, documentation address 40001 corresponds to protocol address `0x0000`).
- Request range straddles the boundary between valid and invalid regions.

The addressing check on a request with start address $A$ and quantity $Q$ is typically:

$$A \ge A_{\min} \quad \text{and} \quad A + Q - 1 \le A_{\max}$$

#### Exception 0x03: Illegal Data Value

Returned when a field value violates the constraints defined for the function.

**Common causes and protocol limits**

| Function | Constraint |
| --- | --- |
| FC `0x01`/`0x02` (Read Coils / Discrete Inputs) | Quantity must be 1 to 2000 (`0x07D0`) |
| FC `0x03`/`0x04` (Read Holding / Input Registers) | Quantity must be 1 to 125 (`0x7D`) |
| FC `0x05` (Write Single Coil) | Value must be `0xFF00` (ON) or `0x0000` (OFF) |
| FC `0x0F` (Write Multiple Coils) | Quantity 1 to 1968 (`0x07B0`); byte count must equal $\lceil Q/8 \rceil$ |
| FC `0x10` (Write Multiple Registers) | Quantity 1 to 123 (`0x7B`); byte count must equal $2Q$ |

**Example**

Write Single Coil with an invalid value `0x1234`:

```text
Request:   11 05 00 AC 12 34 [CRC]
Response:  11 85 03 [CRC]
```

#### Exception 0x04: Server Device Failure

Returned when the request is valid but the server fails during execution.

**Common causes**

- Internal hardware fault, such as EEPROM or flash write failure.
- Application firmware fault while accessing a data point.
- Attempt to write a register that the underlying application layer rejects.

Many devices use `0x04` as a catch-all for failures not covered by other codes.

#### Exception 0x05: Acknowledge

Not an error in the usual sense. The server accepted the request but needs significant time to complete it.

**Typical usage pattern**

1. Client sends a long-duration command (for example, a program or calibration command).
2. Server returns exception `0x05` immediately, preventing a client timeout.
3. Client later polls using a function such as **Poll Program Complete** to determine the result.

#### Exception 0x06: Server Device Busy

The server is processing a long-duration command and cannot accept a new one. The client should retry after a delay. Retry policy (delay and count) is application-defined.

#### Exception 0x07: Negative Acknowledge

Specific to programming functions on serial lines. The server cannot perform the requested program function; the client should request diagnostic or error information from the server.

#### Exception 0x08: Memory Parity Error

Specific to file record access (FC `0x14`, `0x15`). The server attempted to read record file but detected a parity error in memory. The client may retry, but the server may require service.

#### Exception 0x0A and 0x0B: Gateway Exceptions

These codes are produced by **gateways** (for example, Modbus TCP to Modbus RTU converters), not by end devices.

```mermaid
sequenceDiagram
    participant C as Modbus TCP Client
    participant G as Gateway (TCP to RTU)
    participant S as RTU Server (Unit 5)
    C->>G: Request FC 03, Unit 5 (TCP)
    G->>S: Forward request (RTU)
    Note over G,S: No reply within gateway timeout
    G-->>C: Exception 0x83, code 0x0B
    Note over C: Target device failed to respond
```

| Code | Typical Gateway Cause |
| --- | --- |
| `0x0A` | Gateway internal path unavailable: wrong unit ID routing table, serial port not configured, queue overflow |
| `0x0B` | Serial slave powered off, wiring fault, wrong baud rate or parity, wrong slave address |

---

### Exception vs. Timeout vs. Other Failures

It is important to differentiate the failure types, because the correct client reaction differs.

| Condition | What the client observes | Typical meaning |
| --- | --- | --- |
| Exception response | Response with FC bit 7 set, plus code | Server alive and reachable; request rejected or failed |
| Response timeout | No response | Frame corrupted, server absent, wrong address, broadcast, or server too slow |
| CRC/LRC error on response | Response fails integrity check | Line noise or wiring problem; retry |
| Mismatched function code or unit ID | Unexpected response | Stale or misrouted response; discard |
| TCP connection reset or refused | Socket-level failure | Network or server-side TCP issue, not a Modbus exception |

**Key Points**

- An exception response is positive evidence that the server is alive and the link is functional.
- A timeout is ambiguous and should be handled with retries and diagnostics.

---

### Exception Codes for Common Function Codes

Exception function codes for the commonly used public function codes:

| Request FC | Name | Exception FC |
| --- | --- | --- |
| `0x01` | Read Coils | `0x81` |
| `0x02` | Read Discrete Inputs | `0x82` |
| `0x03` | Read Holding Registers | `0x83` |
| `0x04` | Read Input Registers | `0x84` |
| `0x05` | Write Single Coil | `0x85` |
| `0x06` | Write Single Register | `0x86` |
| `0x0F` | Write Multiple Coils | `0x8F` |
| `0x10` | Write Multiple Registers | `0x90` |
| `0x16` | Mask Write Register | `0x96` |
| `0x17` | Read/Write Multiple Registers | `0x97` |
| `0x2B` | Encapsulated Interface Transport | `0xAB` |

---

### Implementation Examples

#### Server-Side: Building an Exception Response (C)

```c
#include <stdint.h>

#define MB_EX_ILLEGAL_FUNCTION      0x01
#define MB_EX_ILLEGAL_DATA_ADDRESS  0x02
#define MB_EX_ILLEGAL_DATA_VALUE    0x03
#define MB_EX_SERVER_DEVICE_FAILURE 0x04

/* Build a 2-byte exception PDU. Returns PDU length. */
static uint8_t mb_build_exception(uint8_t *pdu, uint8_t req_fc, uint8_t ex_code)
{
    pdu[0] = req_fc | 0x80;
    pdu[1] = ex_code;
    return 2;
}

/* Example handler for FC 0x03 */
uint8_t mb_handle_read_holding(const uint8_t *req, uint8_t *rsp)
{
    uint16_t addr = ((uint16_t)req[1] << 8) | req[2];
    uint16_t qty  = ((uint16_t)req[3] << 8) | req[4];

    if (qty < 1 || qty > 125)
        return mb_build_exception(rsp, 0x03, MB_EX_ILLEGAL_DATA_VALUE);

    if (addr + qty > REG_MAP_SIZE)
        return mb_build_exception(rsp, 0x03, MB_EX_ILLEGAL_DATA_ADDRESS);

    /* ... read registers, build normal response ... */
    return 2 + qty * 2;
}
```

#### Client-Side: Detecting and Decoding Exceptions (Python, pymodbus)

```python
from pymodbus.client import ModbusTcpClient
from pymodbus.exceptions import ModbusException

EXCEPTION_NAMES = {
    1: "Illegal Function",
    2: "Illegal Data Address",
    3: "Illegal Data Value",
    4: "Server Device Failure",
    5: "Acknowledge",
    6: "Server Device Busy",
    7: "Negative Acknowledge",
    8: "Memory Parity Error",
    10: "Gateway Path Unavailable",
    11: "Gateway Target Device Failed to Respond",
}

client = ModbusTcpClient("192.168.1.50", port=502)
client.connect()

try:
    rr = client.read_holding_registers(address=0x1000, count=2, slave=17)
    if rr.isError():
        code = getattr(rr, "exception_code", None)
        name = EXCEPTION_NAMES.get(code, "Unknown")
        print(f"Exception: code=0x{code:02X} ({name})")
    else:
        print("Registers:", rr.registers)
except ModbusException as e:
    print("Communication error:", e)
finally:
    client.close()
```

[Inference] The `slave` keyword and the `exception_code` attribute reflect recent pymodbus 3.x releases; older versions used `unit=` instead of `slave=`, and API details may vary between versions.

#### Raw Frame Decoder (Python)

```python
def decode_response_pdu(pdu: bytes):
    fc = pdu[0]
    if fc & 0x80:
        return {
            "exception": True,
            "request_fc": fc & 0x7F,
            "code": pdu[1],
        }
    return {"exception": False, "fc": fc, "data": pdu[1:]}

print(decode_response_pdu(bytes([0x83, 0x02])))
# {'exception': True, 'request_fc': 3, 'code': 2}
```

**Output**

```text
{'exception': True, 'request_fc': 3, 'code': 2}
```

---

### Client Handling Strategies

Different exception codes call for different reactions. A recommended policy table:

| Exception | Retry? | Recommended Action |
| --- | --- | --- |
| `0x01` Illegal Function | No | Fix the application; mark function unsupported for this device |
| `0x02` Illegal Data Address | No | Check register map, address base (0 vs 1), and quantity |
| `0x03` Illegal Data Value | No | Validate quantity, byte count, and value ranges before sending |
| `0x04` Server Device Failure | Limited | Retry once or twice, then raise an alarm and log diagnostics |
| `0x05` Acknowledge | No (poll) | Poll for completion using the appropriate status function |
| `0x06` Server Device Busy | Yes, with backoff | Wait and retry using exponential or fixed delay |
| `0x0A` Gateway Path Unavailable | Limited | Check gateway configuration and load |
| `0x0B` Gateway Target Failed to Respond | Limited | Check target power, wiring, baud rate, address |

A simple exponential backoff for busy conditions:

$$t_n = \min(t_{\max},\ t_0 \cdot 2^{n})$$

where $t_0$ is the initial delay, $n$ is the retry count, and $t_{\max}$ is the maximum delay.

---

### Troubleshooting Guide

**Frequently Encountered Scenarios**

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| `0x02` on first register read | Wrong address base | Subtract 1 from documentation address, or verify 0-based vs 1-based convention |
| `0x02` when reading large blocks | Range crosses end of mapped region | Reduce quantity; read in segments |
| `0x03` on multi-register read | Quantity exceeds 125 | Split into multiple requests |
| `0x03` on Write Single Coil | Value not `0xFF00` or `0x0000` | Correct the coil value encoding |
| `0x01` on newer functions | Device lacks FC support | Use basic functions (FC 03, 06, 16) |
| `0x04` on write | Write-protected, flash busy, or fault | Check device state, write-enable switches |
| `0x0B` through gateway | Serial side wiring or settings | Verify RS-485 polarity, termination, baud, parity, slave ID |
| `0x06` repeatedly | Device saturated with requests | Increase poll interval; reduce concurrent clients |

**Key Points**

- Use a protocol analyzer or serial/TCP sniffer to capture frames. Look for the `0x8X` function code pattern.
- Verify exception behavior against the specific device manual, as devices may deviate from the specification.

---

### Security and Reliability Considerations

- **Information disclosure:** Differing exception codes for invalid address versus invalid function can let an attacker enumerate supported functions and register maps. Modbus has no built-in authentication, so this is a reconnaissance vector.
- **Denial of service:** Repeated malformed requests generate exception responses and consume server CPU. Rate limiting at a firewall or gateway can mitigate this.
- **Reliability:** A well-designed client must never treat an exception as a successful read; it must check the exception flag before interpreting data bytes.
- **Safety:** For safety-critical writes, a client should confirm outcomes by reading back values rather than assuming success when no exception is returned.

---

### Conclusion

Modbus exception responses provide a compact, uniform mechanism, a 2-byte PDU with the function code's high bit set, for a server to report why a valid request could not be fulfilled. Correct handling distinguishes exceptions (server reachable, request rejected) from timeouts (no reply), applies appropriate retry policy per code, and accounts for gateway-specific codes `0x0A` and `0x0B`. Vendor deviations in code selection are common, so device documentation and traffic captures remain the authoritative references during commissioning.

---

**Related Topics**

- Modbus Function Codes (public, user-defined, and reserved ranges)
- Modbus RTU Framing, CRC-16, and Timing (t1.5 / t3.5)
- Modbus TCP MBAP Header and Transaction Handling
- Modbus Diagnostics Function (FC 08) and Diagnostic Counters
- Get Comm Event Counter and Event Log (FC 11, 12)
- Modbus Gateway Design and Unit ID Routing
- Modbus Conformance Classes and Device Identification (FC 43/14)
- Modbus Addressing Conventions (0-based vs 1-based, register maps)
- Client Retry, Timeout, and Polling Strategies
- Modbus Security (Modbus/TCP Security, TLS) and Network Segmentation