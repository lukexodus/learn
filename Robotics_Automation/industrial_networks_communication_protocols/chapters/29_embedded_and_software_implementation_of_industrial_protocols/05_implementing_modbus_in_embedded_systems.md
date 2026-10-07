## Implementing Modbus in Embedded Systems


### Overview

**Modbus** is an application-layer messaging protocol that follows a client/server (historically master/slave) request-response model. It is defined by the Modbus Organization in three principal documents: the *Modbus Application Protocol Specification*, the *Modbus over Serial Line Specification and Implementation Guide*, and the *Modbus Messaging on TCP/IP Implementation Guide*. Its simplicity, openness, and low resource demand make it one of the most frequently implemented protocols on small embedded devices such as meters, drives, sensors, PLCs, and gateways.

This reference covers:

- Protocol model, data tables, and function codes
- Frame formats for RTU, ASCII, and TCP
- Timing rules and checksum algorithms
- Embedded architecture: UART/DMA/timer design, state machines, and RTOS integration
- Complete code examples (CRC-16, RTU slave, TCP framing, client request construction)
- Register map design, exception handling, and diagnostics
- Gateway design, security, testing, and common pitfalls

**Key Points**

- Modbus defines **no authentication, encryption, or integrity protection beyond a frame checksum**. Network-level controls or the Modbus/TCP Security specification (TLS-based) are required for exposed deployments.
- The serial variants rely on **silent intervals** between frames, so timer design is the most common source of subtle implementation bugs.
- Data addresses are **zero-based on the wire** but are often documented as one-based (for example 4xxxx or 40001 notation), which causes frequent off-by-one errors.
- Behavior details such as maximum frame length and supported function codes should be confirmed against the specification version and the peer device documentation [Unverified: some vendor-specific behaviors deviate from the specification].

---

### Protocol Model

#### Client/Server Transaction

A client sends a request containing a function code and data. The server processes it and returns either a normal response (echoing the function code) or an exception response (function code with the most significant bit set, followed by an exception code). Servers never transmit unsolicited, except for the broadcast case in which no response is returned.

```mermaid
sequenceDiagram
    participant C as Client (Master)
    participant S as Server (Slave)
    C->>S: Request (Address, Function, Data, Checksum)
    alt Valid request
        S->>S: Validate address, function, data range
        S->>C: Normal response (Function, Data, Checksum)
    else Invalid request
        S->>C: Exception response (Function + 0x80, Exception code, Checksum)
    else Checksum error or not addressed
        S--xC: No response (client timeout)
    end
```

#### Data Model

Modbus defines four primary tables. Each table has a distinct data type and access mode.

| Table | Element size | Access | Common notation | Typical function codes |
| --- | --- | --- | --- | --- |
| Discrete Inputs | 1 bit | Read-only | 1xxxx | 0x02 |
| Coils | 1 bit | Read/write | 0xxxx | 0x01, 0x05, 0x0F |
| Input Registers | 16 bits | Read-only | 3xxxx | 0x04 |
| Holding Registers | 16 bits | Read/write | 4xxxx | 0x03, 0x06, 0x10, 0x16, 0x17 |

The notation prefixes are a documentation convention. On the wire, the address field is a 16-bit zero-based offset *within the table selected by the function code*. Register 40001 in documentation corresponds to address `0x0000` in a Read Holding Registers request.

#### Function Codes

| Code | Name | Class | Notes |
| --- | --- | --- | --- |
| 0x01 | Read Coils | Public | Up to 2000 coils per request |
| 0x02 | Read Discrete Inputs | Public | Up to 2000 inputs |
| 0x03 | Read Holding Registers | Public | Up to 125 registers |
| 0x04 | Read Input Registers | Public | Up to 125 registers |
| 0x05 | Write Single Coil | Public | Value `0xFF00` = ON, `0x0000` = OFF |
| 0x06 | Write Single Register | Public | Response echoes the request |
| 0x07 | Read Exception Status | Serial only | Rarely used |
| 0x08 | Diagnostics | Serial only | Sub-functions: loopback, counters, listen-only mode |
| 0x0B / 0x0C | Get Comm Event Counter / Log | Serial only | Rarely used |
| 0x0F | Write Multiple Coils | Public | Up to 1968 coils |
| 0x10 | Write Multiple Registers | Public | Up to 123 registers |
| 0x11 | Report Server ID | Serial only | Vendor-defined content |
| 0x14 / 0x15 | Read / Write File Record | Public | Rare in small devices |
| 0x16 | Mask Write Register | Public | AND/OR bit manipulation |
| 0x17 | Read/Write Multiple Registers | Public | Combined operation |
| 0x2B | Encapsulated Interface Transport | Public | Sub-code 0x0E: Read Device Identification |

The quantity limits follow from the 253-byte PDU limit (inherited from the 256-byte RS-485 ADU maximum minus address and CRC).

#### Exception Codes

| Code | Name | Typical cause |
| --- | --- | --- |
| 0x01 | Illegal Function | Function not implemented |
| 0x02 | Illegal Data Address | Start address or start+quantity outside the mapped range |
| 0x03 | Illegal Data Value | Quantity out of range, or invalid value (for example a coil value other than 0x0000/0xFF00) |
| 0x04 | Server Device Failure | Unrecoverable error while executing the request |
| 0x05 | Acknowledge | Long-running operation accepted; poll for completion |
| 0x06 | Server Device Busy | Server is occupied; client should retry later |
| 0x08 | Memory Parity Error | File record access failure |
| 0x0A / 0x0B | Gateway Path Unavailable / Target Failed to Respond | Used by gateways |

---

### Frame Formats

#### Protocol Data Unit (PDU) and Application Data Unit (ADU)

The **PDU** (function code plus data) is independent of the transport. The **ADU** adds transport-specific framing.

| Variant | ADU structure |
| --- | --- |
| Modbus RTU | `[Address 1B][PDU up to 253B][CRC-16 2B]` |
| Modbus ASCII | `[':'][Address 2 hex chars][PDU hex chars][LRC 2 hex chars][CR LF]` |
| Modbus TCP | `[MBAP header 7B][PDU]` (no checksum; relies on TCP) |

#### Modbus TCP MBAP Header

| Field | Size | Description |
| --- | --- | --- |
| Transaction Identifier | 2 bytes | Copied from request to response; lets the client match replies to requests |
| Protocol Identifier | 2 bytes | Always `0x0000` for Modbus |
| Length | 2 bytes | Number of following bytes (Unit ID + PDU) |
| Unit Identifier | 1 byte | Selects a serial server behind a gateway; commonly `0xFF` or `0x00`/`0x01` for direct devices |

All multi-byte fields in the Modbus PDU and MBAP header are transmitted **big-endian** (most significant byte first). The one exception is the RTU CRC, which is transmitted **low byte first**.

#### Example: Read Holding Registers

Request to read 2 registers starting at address 0x006B from server 17 (0x11):

| Field | RTU bytes |
| --- | --- |
| Address | `11` |
| Function | `03` |
| Start address | `00 6B` |
| Quantity | `00 02` |
| CRC-16 (low, high) | computed over the preceding six bytes |

Normal response containing values 0x022B and 0x0000:

| Field | RTU bytes |
| --- | --- |
| Address | `11` |
| Function | `03` |
| Byte count | `04` |
| Register 1 | `02 2B` |
| Register 2 | `00 00` |
| CRC-16 | computed over preceding bytes |

Exception response if the address range is invalid:

| Field | RTU bytes |
| --- | --- |
| Address | `11` |
| Function | `83` (0x03 OR 0x80) |
| Exception code | `02` |
| CRC-16 | computed over preceding bytes |

---

### Timing Rules for Serial Modbus

#### Inter-Frame and Inter-Character Intervals

In RTU mode, frames are delimited by silence on the line.

| Interval | Duration | Meaning |
| --- | --- | --- |
| **t3.5** | 3.5 character times | Minimum silence between frames; marks the end of a frame |
| **t1.5** | 1.5 character times | Maximum gap *within* a frame; a longer gap invalidates the frame |

A character in RTU mode is 11 bits (start, 8 data, parity, stop; or start, 8 data, 2 stop bits when no parity is used). For baud rates above 19200 bit/s the specification recommends fixed values: **t3.5 = 1750 µs** and **t1.5 = 750 µs**.

For baud rates at or below 19200 bit/s:

$$t_{3.5} = \frac{3.5 \times 11}{\text{baud}} \ \text{seconds}$$

**Example**

At 9600 bit/s:

- One character time: $11 / 9600 = 1.1458$ ms
- $t_{3.5} = 3.5 \times 1.1458 = 4.01$ ms
- $t_{1.5} = 1.5 \times 1.1458 = 1.72$ ms

**Output**

| Baud rate | Character time | t3.5 | t1.5 |
| --- | --- | --- | --- |
| 9600 | 1.146 ms | 4.010 ms | 1.719 ms |
| 19200 | 0.573 ms | 2.005 ms | 0.859 ms |
| 38400 and above | n/a | 1.750 ms (fixed) | 0.750 ms (fixed) |

Many implementations skip t1.5 enforcement and rely on the CRC to reject corrupted frames. This is a common simplification, but strict conformance requires detecting the gap [Unverified: tolerance for omitting t1.5 depends on the peer devices and conformance requirements].

#### Other Timing Parameters

| Parameter | Typical range | Notes |
| --- | --- | --- |
| Server response time | 1 ms to a few hundred ms | Must fit within the client's response timeout |
| Client response timeout | Typically 100 ms to 1 s | Must exceed worst-case server latency plus frame time |
| Turnaround delay (after broadcast) | 100 ms to 200 ms | Allows servers to finish processing broadcast writes |
| Half-duplex RS-485 direction switch | Microseconds | Driver-enable must be released promptly after the last stop bit |

#### Frame Transmission Time

For a frame of $N$ bytes at baud rate $B$ with 11-bit characters:

$$t_{frame} = \frac{11 N}{B}$$

A master polling $k$ servers sequentially, each with request length $N_q$, response length $N_r$, and server latency $t_s$, has a minimum poll cycle:

$$T_{poll} = \sum_{i=1}^{k}\left(\frac{11 (N_q + N_r)}{B} + 2\,t_{3.5} + t_{s,i}\right)$$

**Example**

Read 10 holding registers (request 8 bytes; response $1+1+1+20+2 = 25$ bytes) from 8 servers at 19200 bit/s with $t_s = 10$ ms:

- Frame time per transaction: $11 \times (8 + 25) / 19200 = 18.9$ ms
- Silent intervals: $2 \times 2.005 = 4.0$ ms
- Per-server total: $18.9 + 4.0 + 10 = 32.9$ ms
- Poll cycle: $8 \times 32.9 = 263$ ms

**Output**

| Quantity | Value |
| --- | --- |
| Time per transaction | ≈ 32.9 ms |
| Full poll of 8 servers | ≈ 263 ms |

This shows why serial Modbus suits slow data updates and why increasing the baud rate or reducing the register count per poll are the main tuning levers.

---

### Checksums

#### CRC-16 (RTU)

The Modbus CRC uses the polynomial $x^{16} + x^{15} + x^{2} + 1$ (0x8005, reflected as 0xA001), initial value 0xFFFF, with no final XOR. It is computed over the address, function code, and data bytes, and appended **low byte first**.

```c
#include <stdint.h>
#include <stddef.h>

/* Bitwise CRC-16/MODBUS: small code, slower; good for tiny MCUs */
uint16_t modbus_crc16_bitwise(const uint8_t *data, size_t len)
{
    uint16_t crc = 0xFFFFU;
    for (size_t i = 0; i < len; i++) {
        crc ^= data[i];
        for (int b = 0; b < 8; b++) {
            if (crc & 0x0001U) {
                crc = (uint16_t)((crc >> 1) ^ 0xA001U);
            } else {
                crc >>= 1;
            }
        }
    }
    return crc;   /* transmit low byte first, then high byte */
}

/* Table-driven CRC-16/MODBUS: 512-byte table for speed (generated at startup) */
static uint16_t crc_table[256];

void modbus_crc16_init_table(void)
{
    for (uint16_t i = 0; i < 256; i++) {
        uint16_t crc = i;
        for (int b = 0; b < 8; b++) {
            crc = (crc & 1U) ? (uint16_t)((crc >> 1) ^ 0xA001U) : (uint16_t)(crc >> 1);
        }
        crc_table[i] = crc;
    }
}

uint16_t modbus_crc16_table(const uint8_t *data, size_t len)
{
    uint16_t crc = 0xFFFFU;
    while (len--) {
        crc = (uint16_t)((crc >> 8) ^ crc_table[(crc ^ *data++) & 0xFFU]);
    }
    return crc;
}
```

A well-known check value: the CRC of the ASCII string `"123456789"` is `0x4B37`. A frame with a correct trailing CRC yields a CRC of `0x0000` when the CRC is computed over the whole frame including the CRC bytes (low byte first). This property gives a convenient receive-side check.

#### LRC (ASCII)

The LRC is the two's complement of the 8-bit sum of the binary data bytes (address, function, data), computed before hex encoding:

$$LRC = (-\sum_i b_i) \bmod 256$$

```c
uint8_t modbus_lrc(const uint8_t *data, size_t len)
{
    uint8_t sum = 0;
    while (len--) sum += *data++;
    return (uint8_t)(-(int8_t)sum);
}
```

---

### Embedded Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" font-family="Arial, Helvetica, sans-serif" font-size="13">
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Embedded Modbus Server Architecture (svg_diagram)</text>
<rect x="40" y="50" width="330" height="60" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="205" y="76" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Application</text>
<text x="205" y="96" text-anchor="middle" fill="#1a1a1a">Sensors, control logic, parameter store</text>
<rect x="40" y="124" width="330" height="60" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="205" y="150" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Register Map / Data Model</text>
<text x="205" y="170" text-anchor="middle" fill="#1a1a1a">Coils, discrete inputs, input/holding registers</text>
<rect x="40" y="198" width="330" height="60" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="205" y="224" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Modbus PDU Processor</text>
<text x="205" y="244" text-anchor="middle" fill="#1a1a1a">Function dispatch, range checks, exceptions</text>
<rect x="40" y="272" width="330" height="60" rx="8" fill="#fce7f3" stroke="#be185d" stroke-width="2" />
<text x="205" y="298" text-anchor="middle" font-weight="bold" fill="#1a1a1a">ADU Layer (RTU / ASCII / TCP)</text>
<text x="205" y="318" text-anchor="middle" fill="#1a1a1a">Framing, CRC/LRC, MBAP, address filter</text>
<rect x="40" y="346" width="330" height="60" rx="8" fill="#e0e7ff" stroke="#4338ca" stroke-width="2" />
<text x="205" y="372" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Port Layer</text>
<text x="205" y="392" text-anchor="middle" fill="#1a1a1a">UART + DMA/ISR, timers, RS-485 DE control, sockets</text>
<rect x="410" y="50" width="330" height="356" rx="8" fill="#fff7ed" stroke="#c2410c" stroke-width="2" />
<text x="575" y="76" text-anchor="middle" font-weight="bold" fill="#1a1a1a">Execution Contexts</text>
<text x="575" y="108" text-anchor="middle" fill="#1a1a1a">UART RX ISR / DMA idle-line IRQ</text>
<text x="575" y="132" text-anchor="middle" fill="#1a1a1a">Frame-gap timer ISR (t3.5)</text>
<text x="575" y="156" text-anchor="middle" fill="#1a1a1a">UART TX-complete ISR (DE release)</text>
<text x="575" y="196" text-anchor="middle" fill="#1a1a1a">Modbus task or main-loop poll</text>
<text x="575" y="220" text-anchor="middle" fill="#1a1a1a">(parse, execute, build response)</text>
<text x="575" y="260" text-anchor="middle" fill="#1a1a1a">Application tasks</text>
<text x="575" y="284" text-anchor="middle" fill="#1a1a1a">(write/read through a mutex or</text>
<text x="575" y="308" text-anchor="middle" fill="#1a1a1a">snapshot buffer)</text>
<text x="575" y="348" text-anchor="middle" fill="#1a1a1a">ISRs stay short; parsing runs in task context.</text>
<text x="390" y="440" text-anchor="middle" fill="#1a1a1a">The same PDU processor serves RTU, ASCII, and TCP by swapping the ADU and port layers.</text>
</svg>

#### Design Principles

1. **Separate PDU logic from transport.** The function handlers operate on a PDU buffer and a register map. Only the ADU layer knows about CRC, MBAP, or ASCII encoding.
2. **Keep ISRs minimal.** The UART ISR stores bytes (or DMA fills a buffer), and the timer ISR flags frame completion. Parsing happens in a task or main-loop context.
3. **Use static buffers.** Allocate request and response buffers at compile time (typically 256 bytes for serial, 260 for TCP).
4. **Validate before acting.** Check the address, CRC, function code, quantity limits, and address range before touching the register map.
5. **Decouple the register map from application variables** with a defined access policy (see the concurrency section).

#### RTU Receive State Machine

The classic implementation uses a small state machine driven by the UART and timer events.

```mermaid
stateDiagram-v2
    [*] --> Init
    Init --> Idle: t3.5 elapsed with line silent
    Idle --> Reception: First byte received
    Reception --> Reception: Byte received (restart t3.5 timer)
    Reception --> Processing: t3.5 timer expired (frame complete)
    Processing --> Idle: Frame discarded (bad CRC / other address)
    Processing --> Transmit: Valid request addressed to this server
    Transmit --> Idle: Last byte sent (TX complete, release RS-485 driver)
```

The **Init** state waits one t3.5 period at power-up so that the server does not interpret a partial frame already in flight as a new frame.

---

### Implementation: RTU Server

The following example is a compact, portable RTU server core. Hardware access is isolated behind small functions (`uart_send`, `rs485_set_tx`, and so on), which are placeholders for the target MCU. The code handles the most common function codes and exception responses.

```c
#include <stdint.h>
#include <stdbool.h>
#include <string.h>

#define MB_ADDR_BROADCAST   0U
#define MB_RTU_MAX_ADU      256U
#define MB_PDU_MAX          253U

#define MB_FC_READ_COILS            0x01U
#define MB_FC_READ_DISCRETE         0x02U
#define MB_FC_READ_HOLDING          0x03U
#define MB_FC_READ_INPUT            0x04U
#define MB_FC_WRITE_SINGLE_COIL     0x05U
#define MB_FC_WRITE_SINGLE_REG      0x06U
#define MB_FC_WRITE_MULTI_COILS     0x0FU
#define MB_FC_WRITE_MULTI_REGS      0x10U

#define MB_EX_ILLEGAL_FUNCTION      0x01U
#define MB_EX_ILLEGAL_DATA_ADDRESS  0x02U
#define MB_EX_ILLEGAL_DATA_VALUE    0x03U
#define MB_EX_SERVER_FAILURE        0x04U

/* ---------- Register map (application owns the storage) ---------- */
#define N_COILS      64U
#define N_DISCRETE   64U
#define N_HOLDING    64U
#define N_INPUT      32U

static uint8_t  coils[(N_COILS + 7U) / 8U];
static uint8_t  discrete[(N_DISCRETE + 7U) / 8U];
static uint16_t holding[N_HOLDING];
static uint16_t input_regs[N_INPUT];

static uint8_t  server_addr = 17U;

/* ---------- Platform hooks (placeholders) ---------- */
extern void uart_send(const uint8_t *buf, uint16_t len);   /* non-blocking or DMA */
extern uint16_t modbus_crc16_table(const uint8_t *data, size_t len);

/* ---------- Bit helpers ---------- */
static bool bit_get(const uint8_t *arr, uint16_t i) { return (arr[i >> 3] >> (i & 7U)) & 1U; }
static void bit_set(uint8_t *arr, uint16_t i, bool v)
{
    if (v) arr[i >> 3] |=  (uint8_t)(1U \<\< (i & 7U));
    else   arr[i \>\> 3] &= (uint8_t)~(1U \<\< (i & 7U));
}

static inline uint16_t be16(const uint8_t *p) { return (uint16_t)((p[0] << 8) | p[1]); }
static inline void put_be16(uint8_t *p, uint16_t v) { p[0] = (uint8_t)(v \>\> 8); p[1] = (uint8_t)v; }

/* ---------- PDU processing ----------
 * req: PDU request (function code first), req_len: PDU length
 * rsp: PDU response buffer, returns PDU response length (0 = no response)
 */
static uint16_t mb_process_pdu(const uint8_t *req, uint16_t req_len, uint8_t *rsp)
{
    uint8_t  fc = req[0];
    uint8_t  ex = 0;
    uint16_t addr, qty;

    switch (fc) {
    case MB_FC_READ_COILS:
    case MB_FC_READ_DISCRETE: {
        if (req_len != 5U) { ex = MB_EX_ILLEGAL_DATA_VALUE; break; }
        addr = be16(&req[1]); qty = be16(&req[3]);
        uint16_t limit = (fc == MB_FC_READ_COILS) ? N_COILS : N_DISCRETE;
        const uint8_t *src = (fc == MB_FC_READ_COILS) ? coils : discrete;
        if (qty < 1U || qty > 2000U)               { ex = MB_EX_ILLEGAL_DATA_VALUE; break; }
        if ((uint32_t)addr + qty > limit)          { ex = MB_EX_ILLEGAL_DATA_ADDRESS; break; }
        uint8_t nbytes = (uint8_t)((qty + 7U) / 8U);
        rsp[0] = fc; rsp[1] = nbytes;
        memset(&rsp[2], 0, nbytes);
        for (uint16_t i = 0; i < qty; i++) {
            if (bit_get(src, addr + i)) rsp[2 + (i >> 3)] |= (uint8_t)(1U << (i & 7U));
        }
        return (uint16_t)(2U + nbytes);
    }
    case MB_FC_READ_HOLDING:
    case MB_FC_READ_INPUT: {
        if (req_len != 5U) { ex = MB_EX_ILLEGAL_DATA_VALUE; break; }
        addr = be16(&req[1]); qty = be16(&req[3]);
        uint16_t limit = (fc == MB_FC_READ_HOLDING) ? N_HOLDING : N_INPUT;
        const uint16_t *src = (fc == MB_FC_READ_HOLDING) ? holding : input_regs;
        if (qty < 1U || qty > 125U)                { ex = MB_EX_ILLEGAL_DATA_VALUE; break; }
        if ((uint32_t)addr + qty > limit)          { ex = MB_EX_ILLEGAL_DATA_ADDRESS; break; }
        rsp[0] = fc; rsp[1] = (uint8_t)(qty * 2U);
        for (uint16_t i = 0; i < qty; i++) put_be16(&rsp[2 + 2U * i], src[addr + i]);
        return (uint16_t)(2U + qty * 2U);
    }
    case MB_FC_WRITE_SINGLE_COIL: {
        if (req_len != 5U) { ex = MB_EX_ILLEGAL_DATA_VALUE; break; }
        addr = be16(&req[1]); uint16_t val = be16(&req[3]);
        if (val != 0x0000U && val != 0xFF00U)      { ex = MB_EX_ILLEGAL_DATA_VALUE; break; }
        if (addr >= N_COILS)                       { ex = MB_EX_ILLEGAL_DATA_ADDRESS; break; }
        bit_set(coils, addr, val == 0xFF00U);
        memcpy(rsp, req, 5U);                      /* response echoes request */
        return 5U;
    }
    case MB_FC_WRITE_SINGLE_REG: {
        if (req_len != 5U) { ex = MB_EX_ILLEGAL_DATA_VALUE; break; }
        addr = be16(&req[1]);
        if (addr >= N_HOLDING)                     { ex = MB_EX_ILLEGAL_DATA_ADDRESS; break; }
        holding[addr] = be16(&req[3]);
        memcpy(rsp, req, 5U);
        return 5U;
    }
    case MB_FC_WRITE_MULTI_REGS: {
        if (req_len < 6U) { ex = MB_EX_ILLEGAL_DATA_VALUE; break; }
        addr = be16(&req[1]); qty = be16(&req[3]); uint8_t bc = req[5];
        if (qty < 1U || qty > 123U || bc != qty * 2U || req_len != (uint16_t)(6U + bc))
                                                   { ex = MB_EX_ILLEGAL_DATA_VALUE; break; }
        if ((uint32_t)addr + qty > N_HOLDING)      { ex = MB_EX_ILLEGAL_DATA_ADDRESS; break; }
        for (uint16_t i = 0; i < qty; i++) holding[addr + i] = be16(&req[6 + 2U * i]);
        rsp[0] = fc; put_be16(&rsp[1], addr); put_be16(&rsp[3], qty);
        return 5U;
    }
    default:
        ex = MB_EX_ILLEGAL_FUNCTION;
        break;
    }

    /* Exception response */
    rsp[0] = (uint8_t)(fc | 0x80U);
    rsp[1] = ex;
    return 2U;
}

/* ---------- ADU handling (RTU) ----------
 * Called by the Modbus task after the t3.5 timer flags a complete frame.
 */
void mb_rtu_handle_frame(const uint8_t *frame, uint16_t len)
{
    static uint8_t tx[MB_RTU_MAX_ADU];

    if (len < 4U) return;                                       /* addr + fc + CRC minimum */

    uint16_t crc_rx = (uint16_t)(frame[len - 2U] | (frame[len - 1U] \<\< 8));   /* low byte first */
    if (modbus_crc16_table(frame, (size_t)(len - 2U)) != crc_rx) return;      /* silently drop */

    uint8_t addr = frame[0];
    if (addr != server_addr && addr != MB_ADDR_BROADCAST) return;

    uint16_t rsp_len = mb_process_pdu(&frame[1], (uint16_t)(len - 3U), &tx[1]);

    if (addr == MB_ADDR_BROADCAST || rsp_len == 0U) return;     /* no response to broadcast */

    tx[0] = server_addr;
    uint16_t crc = modbus_crc16_table(tx, (size_t)(rsp_len + 1U));
    tx[rsp_len + 1U] = (uint8_t)(crc & 0xFFU);                  /* CRC low byte first */
    tx[rsp_len + 2U] = (uint8_t)(crc \>\> 8);
    uart_send(tx, (uint16_t)(rsp_len + 3U));
}
```

**Key Points**

- Bad-CRC frames and frames for other addresses are dropped *without any response*, which lets multiple servers share one bus.
- The handler enforces quantity and address limits **before** accessing the arrays, using 32-bit arithmetic to avoid wrap-around when `addr + qty` exceeds 65535.
- The response to a broadcast request is suppressed. Servers must still execute the write.
- For RS-485, the code that follows `uart_send` must keep the driver enabled until the final stop bit leaves the shift register (use the UART transmission-complete interrupt, not the data-register-empty interrupt).

#### UART and Timer Glue (FreeRTOS Example)

The glue below shows an interrupt-driven receive path with a hardware timer for the frame gap. Register-level calls are placeholders.

```c
#include "FreeRTOS.h"
#include "task.h"

#define RX_BUF_SIZE 256U

static volatile uint8_t  rx_buf[RX_BUF_SIZE];
static volatile uint16_t rx_len;
static volatile bool     rx_overflow;
static TaskHandle_t      mb_task;

extern uint8_t uart_read_byte(void);
extern void    t35_timer_restart(void);
extern void    t35_timer_stop(void);
extern void    rs485_set_rx(void);

void UART_RX_IRQHandler(void)
{
    uint8_t b = uart_read_byte();
    if (rx_len < RX_BUF_SIZE) rx_buf[rx_len++] = b;
    else                      rx_overflow = true;
    t35_timer_restart();                         /* each byte restarts the gap timer */
}

void T35_TIMER_IRQHandler(void)
{
    BaseType_t woken = pdFALSE;
    t35_timer_stop();
    vTaskNotifyGiveFromISR(mb_task, &woken);     /* frame complete */
    portYIELD_FROM_ISR(woken);
}

static void mb_task_fn(void *arg)
{
    static uint8_t local[RX_BUF_SIZE];
    (void)arg;
    for (;;) {
        ulTaskNotifyTake(pdTRUE, portMAX_DELAY);

        taskENTER_CRITICAL();
        uint16_t len = rx_len;
        bool ovf = rx_overflow;
        memcpy(local, (const void *)rx_buf, len);
        rx_len = 0;
        rx_overflow = false;
        taskEXIT_CRITICAL();

        if (!ovf && len > 0U) mb_rtu_handle_frame(local, len);
    }
}
```

**Key Points**

- Timer resolution must resolve the 1.75 ms fixed gap and the 4 ms gap at 9600 bit/s; a hardware timer is preferred over the RTOS tick, which is typically 1 ms.
- Many UARTs provide an **idle-line interrupt** or a receiver-timeout feature that detects the gap in hardware. Combined with DMA, this reduces per-byte interrupt load considerably [Unverified: availability and configuration vary between MCU families].
- A frame that arrives while the previous frame is still being processed must be handled by design: either double-buffer the receive path or accept that the server is busy and ignore it.

#### RS-485 Direction Control

```c
extern void rs485_driver_enable(bool en);   /* DE/RE pins */

void uart_send_rs485(const uint8_t *buf, uint16_t len)
{
    rs485_driver_enable(true);
    /* start DMA or interrupt-driven transmit of buf, len */
}

void UART_TC_IRQHandler(void)                /* Transmission Complete: last stop bit sent */
{
    rs485_driver_enable(false);              /* return to receive mode */
}
```

Releasing the driver too early truncates the end of the response; releasing it too late corrupts the beginning of the next request. Automatic hardware direction control (available on some UARTs and RS-485 transceivers) removes this timing risk.

---

### Implementation: Modbus TCP

Modbus TCP uses TCP port **502** by default. Reliability and ordering come from TCP, so there is no CRC. The embedded implementation reads the 7-byte MBAP header, validates it, reads the declared remaining bytes, dispatches the PDU, and writes back a response with the same Transaction ID.

```c
#include <stdint.h>
#include <string.h>

#define MBAP_LEN         7U
#define MB_TCP_MAX_ADU   260U

typedef struct {
    uint16_t tid;
    uint16_t pid;
    uint16_t length;   /* unit id + PDU */
    uint8_t  unit;
} mbap_t;

extern uint16_t mb_process_pdu(const uint8_t *req, uint16_t req_len, uint8_t *rsp);

/* Returns total response bytes written to tx, or 0 if the frame is rejected.
 * 'rx' must contain a complete ADU (header plus PDU) already read from the socket. */
uint16_t mb_tcp_handle_adu(const uint8_t *rx, uint16_t rx_len, uint8_t *tx)
{
    if (rx_len < MBAP_LEN + 1U) return 0U;

    mbap_t h;
    h.tid    = (uint16_t)((rx[0] << 8) | rx[1]);
    h.pid    = (uint16_t)((rx[2] << 8) | rx[3]);
    h.length = (uint16_t)((rx[4] << 8) | rx[5]);
    h.unit   = rx[6];

    if (h.pid != 0U)                              return 0U;   /* not Modbus */
    if (h.length < 2U || h.length > 254U)         return 0U;   /* unit id + at least function code */
    if ((uint16_t)(6U + h.length) != rx_len)      return 0U;   /* length mismatch */

    uint16_t pdu_len = (uint16_t)(h.length - 1U);
    uint16_t rsp_len = mb_process_pdu(&rx[MBAP_LEN], pdu_len, &tx[MBAP_LEN]);
    if (rsp_len == 0U) return 0U;

    tx[0] = (uint8_t)(h.tid >> 8);  tx[1] = (uint8_t)h.tid;
    tx[2] = 0U;                     tx[3] = 0U;
    uint16_t out_len = (uint16_t)(rsp_len + 1U);   /* unit id + PDU */
    tx[4] = (uint8_t)(out_len >> 8); tx[5] = (uint8_t)out_len;
    tx[6] = h.unit;
    return (uint16_t)(MBAP_LEN + rsp_len);
}
```

#### Stream Reassembly

TCP is a byte stream, so one `recv()` may return a partial frame, or several frames at once. A robust server accumulates bytes until it has 7 header bytes, reads the length field, then waits until the full ADU has arrived.

```c
/* Pseudo-structure of a per-connection receive loop */
typedef struct {
    uint8_t  buf[MB_TCP_MAX_ADU];
    uint16_t used;
} conn_t;

/* Called whenever new bytes arrive on the connection. */
void conn_on_data(conn_t *c, const uint8_t *data, uint16_t n,
                  void (*send_fn)(const uint8_t *, uint16_t))
{
    if (n > sizeof(c->buf) - c->used) { c->used = 0; return; }   /* overflow: reset/close in practice */
    memcpy(&c->buf[c->used], data, n);
    c->used += n;

    for (;;) {
        if (c->used < MBAP_LEN) return;
        uint16_t len = (uint16_t)((c->buf[4] << 8) | c->buf[5]);
        if (len < 2U || len > 254U) { c->used = 0; return; }     /* invalid: close connection */
        uint16_t total = (uint16_t)(6U + len);
        if (c->used < total) return;                             /* wait for more bytes */

        uint8_t tx[MB_TCP_MAX_ADU];
        uint16_t out = mb_tcp_handle_adu(c->buf, total, tx);
        if (out) send_fn(tx, out);

        memmove(c->buf, &c->buf[total], (size_t)(c->used - total));
        c->used = (uint16_t)(c->used - total);
    }
}
```

**Key Points**

- The server should limit the number of simultaneous TCP connections (many embedded devices support only a handful) and define a policy for the case where the limit is exceeded, such as closing the oldest idle connection. The Modbus/TCP implementation guide recommends supporting at least a small number of concurrent connections [Unverified: the exact recommended minimum should be confirmed from the current specification].
- Disable Nagle's algorithm (`TCP_NODELAY`) on the response socket to avoid added latency from small-packet coalescing.
- Use TCP keep-alive or an application idle timeout to reclaim connections from clients that vanish.
- With lwIP, tune `MEMP_NUM_TCP_PCB`, `TCP_SND_BUF`, and `PBUF_POOL_SIZE` to match the expected number of clients and the maximum ADU size.

---

### Implementation: Client (Master) Side

A client builds a request, sends it, waits for a response within a timeout, then validates the response.

```c
#include <stdint.h>
#include <stdbool.h>
#include <string.h>

extern uint16_t modbus_crc16_table(const uint8_t *data, size_t len);
extern bool     uart_send_blocking(const uint8_t *buf, uint16_t len);
extern int      uart_recv_frame(uint8_t *buf, uint16_t max, uint32_t timeout_ms);  /* returns length, 0 on timeout */

typedef enum { MB_OK = 0, MB_TIMEOUT, MB_CRC_ERR, MB_BAD_RESPONSE, MB_EXCEPTION } mb_status_t;

mb_status_t mb_read_holding(uint8_t unit, uint16_t start, uint16_t qty,
                            uint16_t *out, uint8_t *exception_code)
{
    uint8_t req[8], rsp[256];

    if (qty < 1U || qty > 125U) return MB_BAD_RESPONSE;

    req[0] = unit;
    req[1] = 0x03U;
    req[2] = (uint8_t)(start >> 8); req[3] = (uint8_t)start;
    req[4] = (uint8_t)(qty >> 8);   req[5] = (uint8_t)qty;
    uint16_t crc = modbus_crc16_table(req, 6U);
    req[6] = (uint8_t)(crc & 0xFFU);
    req[7] = (uint8_t)(crc >> 8);

    uart_send_blocking(req, sizeof(req));

    int n = uart_recv_frame(rsp, sizeof(rsp), 500U);
    if (n <= 0)  return MB_TIMEOUT;
    if (n < 5)   return MB_BAD_RESPONSE;

    uint16_t crc_rx = (uint16_t)(rsp[n - 2] | (rsp[n - 1] << 8));
    if (modbus_crc16_table(rsp, (size_t)(n - 2)) != crc_rx) return MB_CRC_ERR;

    if (rsp[0] != unit) return MB_BAD_RESPONSE;

    if (rsp[1] == (0x03U | 0x80U)) {
        if (exception_code) *exception_code = rsp[2];
        return MB_EXCEPTION;
    }
    if (rsp[1] != 0x03U || rsp[2] != qty * 2U || n != (int)(5U + rsp[2])) return MB_BAD_RESPONSE;

    for (uint16_t i = 0; i < qty; i++) out[i] = (uint16_t)((rsp[3 + 2U * i] << 8) | rsp[4 + 2U * i]);
    return MB_OK;
}
```

**Client design guidelines**

- Use **one outstanding request at a time** on serial links. On TCP, pipelining is possible, but many embedded servers handle only one request per connection at a time, so match requests to responses with the Transaction ID.
- Apply **retry with back-off** (commonly 1 to 3 retries) before declaring a device offline, and keep per-device health status to avoid stalling the poll cycle on a dead node.
- **Group contiguous registers** into one request to cut overhead. Account for the 125-register limit.
- Do not poll faster than the server can update its data; excess polling consumes bus time without extra information.

---

### Register Map Design

A register map is the externally visible contract of the device. Careful design reduces integration effort and field errors.

| Topic | Guidance |
| --- | --- |
| Table choice | Use input registers for measurements, holding registers for configuration and commands, coils for on/off commands, discrete inputs for status flags |
| Grouping | Place values that are read together in contiguous addresses to enable single-request reads |
| Multi-register types | Define explicit rules for 32-bit integers and floats (word order, e.g., big-endian "ABCD" vs word-swapped "CDAB"), because Modbus defines only 16-bit registers |
| Scaling | Use integer values with documented scale factors (for example 0.1 °C units) to avoid float handling on small MCUs |
| Reserved addresses | Return zero or an exception for reserved registers and document which behavior applies |
| Atomic updates | Group related values so that a multi-register read returns a consistent snapshot |
| Versioning | Include a register-map version and device identity block |
| Access control | Separate read-only, configuration, and factory-calibration regions, and require a write-enable sequence for sensitive registers |
| Persistence | Define which writes are volatile and which persist to non-volatile memory, and rate-limit flash writes |

#### 32-bit and Floating-Point Values

Modbus transports 16-bit registers, so wider types need an agreed word and byte order. A 32-bit float of value 1.0 (IEEE 754 bit pattern `0x3F800000`) appears as:

| Order name | Register N | Register N+1 |
| --- | --- | --- |
| Big-endian (ABCD) | `0x3F80` | `0x0000` |
| Word-swapped (CDAB) | `0x0000` | `0x3F80` |

```c
#include <stdint.h>
#include <string.h>

/* Pack a float into two registers using ABCD (high word first) order */
void float_to_regs_abcd(float f, uint16_t *r)
{
    uint32_t u;
    memcpy(&u, &f, sizeof(u));       /* memcpy avoids strict-aliasing issues */
    r[0] = (uint16_t)(u >> 16);
    r[1] = (uint16_t)(u & 0xFFFFU);
}

float regs_to_float_abcd(const uint16_t *r)
{
    uint32_t u = ((uint32_t)r[0] << 16) | r[1];
    float f;
    memcpy(&f, &u, sizeof(f));
    return f;
}
```

#### Concurrency Between the Modbus Task and the Application

A multi-register read must not return a half-updated set of values.

| Technique | Description | Trade-off |
| --- | --- | --- |
| Mutex around the register map | Both the Modbus task and application take the lock | Simple; risk of blocking and priority inversion unless the mutex uses priority inheritance |
| Double buffering / snapshot | The application publishes a complete image atomically (swap a pointer or index); Modbus reads the stable copy | Deterministic for the application; costs extra RAM |
| Copy-in/copy-out at defined points | The application copies its values into the map once per cycle | Clear semantics; update latency equals the cycle time |
| Command queue for writes | Writes from Modbus go into a queue consumed by the application | Lets the application validate and sequence writes |

---

### Diagnostics and Device Identification

#### Serial Diagnostics Counters

Serial Modbus defines diagnostic counters via function 0x08, including bus message count, bus communication error count (CRC), server exception error count, server message count, and server no-response count. Exposing equivalent counters through holding or input registers on any transport is a practical way to assess link quality in the field.

| Counter | Increments when |
| --- | --- |
| Bus message count | Any valid frame detected on the bus |
| CRC error count | A frame fails CRC |
| Exception count | An exception response is sent |
| Server message count | A frame addressed to this server (or broadcast) is received |
| No-response count | A broadcast was processed or an addressed request produced no reply |
| Character overrun count | UART overrun detected |

#### Read Device Identification (0x2B / 0x0E)

This function returns structured identification strings. The *Basic* category includes vendor name, product code, and major/minor revision. It is a convenient way for tools to identify the device without a custom register map.

---

### Gateway and Bridging Design

A common embedded role is the **Modbus TCP-to-RTU gateway**, which maps the TCP Unit ID onto the serial server address.

```mermaid
flowchart LR
    C1[TCP Client 1] -->|Modbus TCP: Unit ID 5| GW[Gateway]
    C2[TCP Client 2] -->|Modbus TCP: Unit ID 9| GW
    GW -->|RTU request, address 5| BUS[RS-485 Bus]
    GW -->|RTU request, address 9| BUS
    BUS --> S5[Serial Server 5]
    BUS --> S9[Serial Server 9]
    S5 -->|RTU response| BUS
    S9 -->|RTU response| BUS
    BUS --> GW
    GW -->|MBAP + PDU, matching Transaction ID| C1
    GW -->|MBAP + PDU, matching Transaction ID| C2
```

**Design considerations**

- **Serialize serial access.** Only one RTU transaction can be active on the bus. The gateway queues TCP requests, forwards them in order, and tracks the Transaction ID of each.
- **Translate framing.** Remove the MBAP header and append the CRC when forwarding; strip the CRC and add the MBAP header when replying. Preserve the original Transaction ID.
- **Return gateway exceptions.** Use exception `0x0B` (Gateway Target Device Failed to Respond) when a serial server times out, and `0x0A` (Gateway Path Unavailable) when the serial port cannot be used.
- **Cache when appropriate.** For slow serial networks, a gateway can poll devices on its own schedule and answer TCP clients from a cache, decoupling the number of TCP clients from serial bus load. Document the data age to clients.
- **Protect the serial bus.** Limit per-client request rates, since a single misbehaving TCP client can monopolize the bus.

---

### Security Considerations

Standard Modbus has **no built-in security**. Anyone who can send frames to the device can read and write its registers, including safety- or process-critical ones.

| Measure | Application |
| --- | --- |
| Network segmentation | Place Modbus devices in isolated zones behind firewalls (IEC 62443 zones and conduits) |
| Allow-listing | Restrict TCP port 502 to known client IP addresses |
| Function-code filtering | Block or restrict write functions and diagnostic functions at gateways or firewalls |
| Modbus/TCP Security | TLS-based variant using mutual X.509 authentication, typically on TCP port 802 [Unverified: confirm port and profile details in the current Modbus/TCP Security specification] |
| VPN or secure tunnels | For traffic that crosses untrusted networks |
| Write protection | Require an unlock sequence or a physical switch for configuration registers |
| Input validation | Validate every length and range; avoid buffer overruns from malformed frames |
| Rate limiting and connection caps | Prevent denial-of-service through connection or request floods |
| Logging | Record writes to critical registers where memory and policy allow |
| Firmware hardening | Disable unused function codes; apply memory-safe coding practices and static analysis |

[Inference: a device that accepts unauthenticated writes should be assumed to be controllable by anyone with network or bus access; compensating controls belong in the surrounding architecture.]

---

### Testing and Debugging

| Activity | Tools and methods |
| --- | --- |
| Functional testing | Modbus client tools (for example `modpoll`, QModMaster, Modbus Poll), Python scripts with `pymodbus`, or `mbpoll` on Linux |
| Simulated servers | Software servers (for example ModRSsim, `diagslave`, `pymodbus` simulator) for client development |
| Frame capture | Wireshark for Modbus/TCP; RS-485 serial sniffers or logic analyzers with Modbus decoders for RTU |
| Timing verification | Oscilloscope on the RS-485 differential pair and driver-enable line; confirm t3.5 spacing and response latency |
| Negative testing | Corrupted CRC, truncated frames, oversized quantities, wrapped addresses (`addr + qty > 65535`), unknown function codes, and quantities of zero |
| Stress and soak | Continuous polling at maximum rate with injected line errors for days |
| Conformance | The Modbus Organization offers a conformance testing program; check current availability [Unverified] |
| Static analysis and fuzzing | MISRA C checks and protocol fuzzing of the PDU parser |

#### Python Test Client Example

```python
from pymodbus.client import ModbusTcpClient

client = ModbusTcpClient("192.168.1.50", port=502, timeout=1.0)
if client.connect():
    # Read 2 holding registers starting at address 0 from unit 1
    # (the unit/slave keyword differs by pymodbus version: slave= or device_id=)
    rr = client.read_holding_registers(address=0, count=2, slave=1)
    if not rr.isError():
        print("Registers:", rr.registers)
    else:
        print("Modbus error:", rr)
    client.close()
```

[Unverified: the keyword name for the unit identifier (`slave` vs `device_id`) and exact return types differ across `pymodbus` releases.]

---

### Common Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Off-by-one addressing (40001 vs 0) | Reads wrong register | Document wire addresses explicitly and test against a reference client |
| Using the RTOS tick for t3.5 | Frames split or merged at high baud rates | Use a hardware timer or UART idle-line/receiver-timeout feature |
| Releasing the RS-485 driver at the data-register-empty event | Truncated last byte | Release on transmission complete |
| Responding to broadcast requests | Bus collisions | Execute but never respond to address 0 |
| Responding to bad-CRC frames | Collisions and protocol violations | Drop silently |
| Overflow in `addr + qty` | Out-of-range access | Use 32-bit arithmetic for range checks |
| Not handling TCP stream fragmentation | Intermittent parse failures | Reassemble based on the MBAP length field |
| Ignoring byte and word order of multi-register values | Misinterpreted floats and 32-bit integers | Specify and test the word order explicitly |
| Partial updates visible to the client | Inconsistent readings | Use snapshot buffers or locking |
| Flash writes on every holding-register write | Flash wear-out, long blocking operations | Debounce, rate-limit, and write only on explicit commit commands |
| Blocking the Modbus task on slow application calls | Missed response timeouts | Keep handlers non-blocking; use queues for slow operations |
| Missing the first-frame guard at startup | Garbage frame parsed after reset | Wait one t3.5 interval in the Init state |
| Exposing port 502 to the internet | Unauthorized control | Segment networks, filter traffic, and use secure variants |
| Assuming all peers follow the specification strictly | Interoperability failures | Test against actual third-party devices; document deviations |

---

### Conclusion

Modbus remains a dominant embedded protocol because its small frame set maps cleanly onto limited hardware. A solid implementation separates the transport-independent PDU processor from the ADU and port layers, handles the RTU silent-interval timing with hardware timers or UART idle detection, validates every request before touching the register map, and respects the strict rules on exceptions, broadcasts, and byte order. Careful register map design, safe concurrency between the protocol task and the application, and network-level security controls determine whether a device behaves well in the field. Thorough negative testing and interoperability checks against third-party devices close the gap between a specification-compliant implementation and a dependable product.

**Next Steps**

- Implement the PDU processor and unit-test it with malformed and boundary requests before integrating a transport.
- Add the RTU port layer (UART, DMA/idle-line detection, t3.5 timer, RS-485 direction control) and verify timing with a scope.
- Add the TCP port layer using the target IP stack and test stream reassembly, connection limits, and idle timeouts.
- Document the register map, including word order, scaling, access rights, and persistence behavior.
- Define the security architecture around the device: segmentation, allow-lists, and write protection.

**Related Topics**

- Modbus RTU, ASCII, and TCP frame specifications
- RS-485 physical layer: termination, biasing, grounding, and transceiver selection
- UART with DMA and idle-line detection on common MCU families
- lwIP configuration for embedded TCP servers
- Real-time operating systems for industrial communication
- Open-source and commercial protocol stacks (libmodbus, FreeMODBUS)
- Modbus/TCP Security and TLS on constrained devices
- Industrial gateways and protocol translation (Modbus to OPC UA, MQTT, or EtherNet/IP)
- Register map and data model design for field devices
- IEC 62443 zones, conduits, and secure product development
- Protocol fuzzing and negative testing for embedded parsers