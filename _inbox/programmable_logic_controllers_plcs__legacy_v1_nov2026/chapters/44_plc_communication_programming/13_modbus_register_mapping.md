## Modbus Register Mapping


### Overview

**Register mapping** is the documented assignment of meaning to the addresses a Modbus device exposes: which address holds which variable, in which data type, with which scaling, units, access rights, and update behavior. The Modbus protocol itself transports only raw bits and 16-bit registers. Everything else, including what address 100 means, whether two registers form a `REAL`, and whether a value must be divided by 10, is defined by the device's register map and not by the protocol.

A register map acts as the interface contract between a Modbus **client** (master) and a Modbus **server** (slave). A PLC can take either role:

- As a **client**, it reads and writes the register map of field devices (drives, meters, sensors, other PLCs).
- As a **server**, it publishes its own register map to SCADA, HMI, or other PLCs.

**Key Points**

- Modbus defines four data tables with different access rules. The table is selected by the function code, not by the address alone.
- A register is 16 bits. Larger types span consecutive registers, and their word order is not defined by the specification (see the word-order section).
- Addressing conventions differ: the protocol address (0-based) and the documentation address (often 1-based with a table prefix) are frequently off by one.
- Scaling, units, and signedness live in the register map, so the map must be documented per register.
- A well-designed map groups related data contiguously, separates read-only from writable areas, and includes a version and diagnostics block.
- Modbus has no built-in security or consistency guarantee across multiple registers. Those concerns are handled by design (handshakes, sequence words) and by network security measures.

### Modbus Data Model

Modbus defines four primary tables:

| Table | Element size | Access | Typical content | Read function codes | Write function codes |
| --- | --- | --- | --- | --- | --- |
| **Coils** | 1 bit | Read/write | Discrete outputs, commands, enable flags | 01 | 05 (single), 15 (multiple) |
| **Discrete Inputs** | 1 bit | Read only | Discrete inputs, status flags | 02 | None |
| **Input Registers** | 16 bits | Read only | Measurements, process values, counters | 04 | None |
| **Holding Registers** | 16 bits | Read/write | Setpoints, configuration, commands, also read-back values | 03 | 06 (single), 16 (multiple), 22 (mask write), 23 (read/write multiple) |

[Inference] Many devices ignore the formal distinction and expose the same data in both Input and Holding tables, or place read-only values in Holding Registers. Follow the device's documentation rather than the table names.

```mermaid
flowchart TD
    C[Modbus Client] -->|FC01 / FC05 / FC15| A[Coils - 1 bit, read/write]
    C -->|FC02| B[Discrete Inputs - 1 bit, read only]
    C -->|FC04| D[Input Registers - 16 bit, read only]
    C -->|FC03 / FC06 / FC16 / FC23| E[Holding Registers - 16 bit, read/write]
    subgraph Server[Modbus Server Device]
        A
        B
        D
        E
    end
```

### Addressing Conventions

#### Protocol Address vs Documentation Address

Inside a Modbus request, the address field is a 16-bit unsigned number from 0 to 65535 and is **0-based**. Many manuals use a **reference number** that includes a table prefix and counts from 1.

| Table | Typical documentation range | Prefix | Relationship |
| --- | --- | --- | --- |
| Coils | 00001 to 09999 | 0xxxx | Protocol address = reference - 1 |
| Discrete Inputs | 10001 to 19999 | 1xxxx | Protocol address = reference - 10001 |
| Input Registers | 30001 to 39999 | 3xxxx | Protocol address = reference - 30001 |
| Holding Registers | 40001 to 49999 | 4xxxx | Protocol address = reference - 40001 |

For larger address spaces, the six-digit variant uses prefixes such as 400001 for Holding Registers and follows the same subtraction rule.

**Example**

A manual states "Flow rate: Holding Register 40101."

$$A_{protocol} = 40101 - 40001 = 100$$

The request uses start address `100` (hex `16#0064`) with function code 03.

#### The Off-by-One Problem

Some manuals list **protocol addresses** directly, starting from 0, while others list **reference numbers**. Some client software and PLC libraries expect one convention and some the other, and a few apply an offset silently.

| Symptom | Likely cause |
| --- | --- |
| Every value is the neighbor of the expected value | Off-by-one offset |
| First register of a 32-bit value is read as the second half | Off-by-one offset on a multi-register value |
| Exception code 02 (Illegal Data Address) on the first or last register | Range starts or ends one address outside the device's map |
| Reads work only from address 0 upward and fail at 40001 | Client expects protocol addresses but was given reference numbers |

To resolve it, read one register whose value is known (a fixed identifier, a serial number, or a setpoint written beforehand) and check which address returns it.

#### Hexadecimal and Decimal

Manuals may list addresses in hexadecimal (for example `0x0064`). Confirm the base before entering addresses. Mixing them up produces errors that look like off-by-one or random offsets.

### Register Map Document

Every device or PLC server should have a register map table. A minimal structure:

| Address (protocol) | Reference | Table | Name | Type | Regs | Scale | Unit | Access | Description |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 0 | 40001 | Holding | Command word | UINT | 1 | 1 | none | R/W | Bit 0 = Start, Bit 1 = Stop, Bit 2 = Reset |
| 1 | 40002 | Holding | Speed setpoint | UINT | 1 | 0.1 | Hz | R/W | Range 0 to 600 (0.0 to 60.0 Hz) |
| 100 | 30101 | Input | Output frequency | UINT | 1 | 0.1 | Hz | R |  |
| 101 | 30102 | Input | Motor current | UINT | 1 | 0.01 | A | R |  |
| 102 | 30103 | Input | Energy total | UDINT | 2 | 1 | kWh | R | CDAB word order |
| 104 | 30105 | Input | Status word | UINT | 1 | 1 | none | R | See bit table |
| 110 | 30111 | Input | Process temperature | REAL | 2 | 1 | degC | R | CDAB word order |

Additional documentation to keep with the table:

- A **bit table** for every command and status word.
- A **fault code table** with the meaning of each code.
- The **endianness and word order** for 32-bit and 64-bit types.
- **Update rate** and **valid range** for each value.
- The **default value** and whether the value is retained after power loss.
- The map **version** and the firmware versions it applies to.

### Data Types and Register Usage

| Data type | Registers | Notes |
| --- | --- | --- |
| `BOOL` | 1 bit (coil) or 1 bit within a register | Pack bits into registers when a bit table is used |
| `INT`, `UINT`, `WORD` | 1 | Signedness is defined by the map, because the register itself is just 16 bits |
| `DINT`, `UDINT`, `DWORD` | 2 | Word order must be documented |
| `REAL` (IEEE 754 single) | 2 | Word order must be documented |
| `LINT`, `ULINT`, `LREAL` | 4 | Word order across four registers, plus byte order |
| `STRING` | N/2 (two characters per register) | Character packing and termination must be documented |
| Packed or scaled integer | 1 or 2 | Real value = raw $\times$ scale + offset |

#### Signed Values

A register carries 16 raw bits. A `UINT` raw value `65535` is `-1` when interpreted as `INT`. Use the type given in the map. Reading a signed measurement as unsigned produces large positive jumps whenever the value goes negative (for example, a temperature of -5 degC appearing as 65531).

#### Scaling and Engineering Units

Devices commonly transmit scaled integers to avoid floating-point registers:

$$V_{eng} = \frac{N_{raw}}{S} + O$$

where $N_{raw}$ is the integer read from the register, $S$ is the scale divisor (for example 10 or 100), and $O$ is an optional offset. For writes the inverse applies:

$$N_{raw} = \text{ROUND}\left( (V_{eng} - O) \times S \right)$$

**Example**

A drive reports output frequency as a `UINT` in 0.1 Hz units.

- Raw value read: 503
- Engineering value: $503 / 10 = 50.3$ Hz

To command 47.5 Hz, write $47.5 \times 10 = 475$.

Rounding rules matter on writes. Truncation causes a consistent bias of up to one raw count, while rounding gives a symmetric error. Also clamp the raw value to the valid range of the register, because a value above 65535 in a `UINT` register wraps or is rejected, depending on the implementation.

#### Analog Range Mapping (Linear Scaling)

When a register carries a raw analog count, map the range linearly:

$$V_{eng} = V_{min} + \frac{N - N_{min}}{N_{max} - N_{min}} \cdot (V_{max} - V_{min})$$

For a 0 to 10000 raw count mapped to 0 to 250 degC, a raw value of 4000 gives $0 + (4000/10000) \times 250 = 100$ degC.

### Multi-Register Values and Word Order

A 32-bit value spans two consecutive registers. The Modbus specification defines byte order **within a register** as big-endian but does not define register order across registers. Common layouts:

| Layout | Register N | Register N+1 | Value `16#12345678` |
| --- | --- | --- | --- |
| **ABCD** | High word | Low word | `16#1234`, `16#5678` |
| **CDAB** | Low word | High word | `16#5678`, `16#1234` |
| **BADC** | Bytes swapped in high word | Bytes swapped in low word | `16#3412`, `16#7856` |
| **DCBA** | Bytes swapped, low word first | Bytes swapped, high word | `16#7856`, `16#3412` |

Recommendations:

- Record the layout per device and per data type in the register map.
- Verify with an asymmetric test value, for example a `REAL` of `123.456` (`16#42F6E979`) or a `UDINT` of `16#12345678`.
- Read both registers of a multi-register value in **one request**, so both come from the same server snapshot.
- Never read the two halves in separate requests, because the server may update the value between them and you will see a torn value.

### Packing Bit-Level Data

Command and status words use bits as flags. Document each bit explicitly.

| Bit | Status word name | Meaning |
| --- | --- | --- |
| 0 | Ready | Device is ready to run |
| 1 | Running | Output is active |
| 2 | Fault | A fault is present |
| 3 | Warning | A warning is present |
| 4 | Remote | Control source is the fieldbus |
| 5 to 7 | Reserved | Read as 0 |
| 8 to 15 | Mode | Operating mode code |

Extract and set bits in Structured Text with shifts and masks:

```pascal
// Extract a single bit from a status word
bRunning := (wStatus AND 16#0002) <> 0;

// Extract a multi-bit field (bits 8 to 15)
byMode := WORD_TO_BYTE(SHR(wStatus, 8) AND 16#00FF);

// Build a command word without disturbing reserved bits
wCmd := (wCmd AND NOT 16#0003)             // Clear Start and Stop bits
        OR (BOOL_TO_WORD(bStart) )          // Set Start bit (bit 0)
        OR SHL(BOOL_TO_WORD(bStop), 1);     // Set Stop bit (bit 1)
```

Bit numbering convention matters. Most PLCs number bit 0 as the least significant bit, but some manuals number from the most significant bit. Verify by toggling a known condition on the device and observing which bit changes.

Function code 22 (Mask Write Register) changes individual bits of a holding register without a read-modify-write cycle on the client. [Unverified] Support for FC22 is optional and varies between devices.

### Designing a PLC Register Map (PLC as Server)

When a PLC exposes data to SCADA, HMI, or other controllers, design the map deliberately rather than exposing internal addresses ad hoc.

#### Block Structure

```mermaid
flowchart LR
    subgraph IN[Input Registers - read only, PLC to client]
        I0[0 - 9: Identification and version]
        I1[10 - 49: Heartbeat and diagnostics]
        I2[100 - 299: Process values]
        I3[300 - 399: Alarms and status words]
    end
    subgraph HR[Holding Registers - read/write, client to PLC]
        H0[0 - 9: Command block]
        H1[100 - 199: Setpoints]
        H2[200 - 299: Configuration parameters]
    end
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" font-family="sans-serif" font-size="12">
<title>Register Map Layout (svg_diagram)</title>
<text x="40" y="22" font-size="15" font-weight="bold" fill="currentColor">Register Map Layout (svg_diagram)</text>

<text x="140" y="52" text-anchor="middle" fill="currentColor" font-weight="bold">Input Registers (read only)</text>

<g fill="none" stroke="currentColor" stroke-width="1.5">

<rect x="40" y="62" width="200" height="40" />

<rect x="40" y="102" width="200" height="40" />

<rect x="40" y="142" width="200" height="80" />

<rect x="40" y="222" width="200" height="40" />

</g>

<g fill="currentColor" text-anchor="middle">

<text x="140" y="87">0 - 9 Identification</text>

<text x="140" y="127">10 - 49 Heartbeat, diagnostics</text>

<text x="140" y="187">100 - 299 Process values</text>

<text x="140" y="247">300 - 399 Alarms, status</text>

</g>

<text x="520" y="52" text-anchor="middle" fill="currentColor" font-weight="bold">Holding Registers (read/write)</text>

<g fill="none" stroke="currentColor" stroke-width="1.5">

<rect x="420" y="62" width="200" height="40" />

<rect x="420" y="102" width="200" height="60" />

<rect x="420" y="162" width="200" height="60" />

</g>

<g fill="currentColor" text-anchor="middle">

<text x="520" y="87">0 - 9 Command block</text>

<text x="520" y="137">100 - 199 Setpoints</text>

<text x="520" y="197">200 - 299 Configuration</text>

</g>

<text x="380" y="300" text-anchor="middle" fill="currentColor" font-size="11">Gaps between blocks leave room for future additions without renumbering.</text>

</svg>

#### Design Rules

1. **Group by function and by update rate.** Place values that are read together next to each other so one request fetches them all. Fast-changing values should not be scattered among slow configuration values.
2. **Leave gaps between blocks.** Reserve unused ranges so adding a variable later does not shift everything else and break existing clients.
3. **Separate read-only and writable areas.** Put writable data in a distinct range, so write protection or access limits can be applied by range.
4. **Never reuse an address with a different meaning.** Changing a register's meaning silently breaks every client. Retire addresses and add new ones.
5. **Put identification and a map version at a fixed location**, for example a map version number in the first Input Register. Clients can check it on connect.
6. **Start multi-register values on even addresses.** This is a convention (not a rule) that makes 32-bit and 64-bit values easier to read and document.
7. **Include a heartbeat and a status block.** A counter that the PLC increments and a block of diagnostics (error counters, state) lets clients detect a stalled server.
8. **Use a command-and-acknowledge pattern for actions.** Do not use a plain bit write to trigger a one-shot action (see the command section).
9. **Expose engineering units, not raw counts**, where practical, and document the scale for the remaining raw values.
10. **Keep the map document under version control** together with the PLC project.

#### Mapping PLC Tags to Registers

On many platforms the PLC runtime provides a configuration table that binds Modbus addresses to PLC variables. Others require explicit copy logic. Explicit copy logic is more portable and allows scaling, limiting, and validity checks.

```pascal
// Publish process values to the Input Register image (PLC is server)
arrIR[100] := REAL_TO_UINT_SCALED(rFlow,        10.0);     // 0.1 m3/h per count
arrIR[101] := REAL_TO_UINT_SCALED(rPressure,   100.0);     // 0.01 bar per count

// 32-bit total in CDAB word order
dwTotal := UDINT_TO_DWORD(udiTotalVolume);
arrIR[102] := DWORD_TO_WORD(dwTotal AND 16#0000FFFF);      // Low word first
arrIR[103] := DWORD_TO_WORD(SHR(dwTotal, 16));             // High word second

// Status word assembly
arrIR[300] := 0;
IF bRunning THEN arrIR[300] := arrIR[300] OR 16#0001; END_IF
IF bFault   THEN arrIR[300] := arrIR[300] OR 16#0002; END_IF
IF bAuto    THEN arrIR[300] := arrIR[300] OR 16#0004; END_IF
```

```pascal
// Scaling helper with clamping to the UINT range
FUNCTION REAL_TO_UINT_SCALED : UINT
VAR_INPUT
    rIn    : REAL;
    rScale : REAL;
END_VAR
VAR
    rTemp : REAL;
END_VAR

rTemp := rIn * rScale;
IF rTemp < 0.0 THEN
    rTemp := 0.0;
ELSIF rTemp > 65535.0 THEN
    rTemp := 65535.0;
END_IF
REAL_TO_UINT_SCALED := REAL_TO_UINT(rTemp + 0.5);          // Round to nearest
```

[Inference] Behavior of `REAL_TO_UINT` rounding differs between runtimes (some round to nearest, others truncate), so the explicit `+ 0.5` is shown for a runtime that truncates. Verify on the target platform.

#### Handling Writes from Clients

Do not let client writes act directly on the process. Validate them first.

```pascal
// Validate a speed setpoint written by a Modbus client
uiRaw := arrHR[101];                                        // Written by the client
rRequested := UINT_TO_REAL(uiRaw) / 10.0;                   // 0.1 Hz units

IF (rRequested >= rSpeedMin) AND (rRequested <= rSpeedMax) THEN
    rSpeedSetpoint := rRequested;
    arrIR[111]     := arrHR[101];                           // Echo accepted value for read-back
    arrIR[112]     := 0;                                    // Result code: accepted
ELSE
    arrIR[112]     := 1;                                    // Result code: rejected, out of range
END_IF
```

Echoing the accepted value in a read-only register, together with a result code, lets the client confirm what the PLC actually used.

### Command Registers and Handshaking

Modbus has no concept of an event. A client can only write a value, and the server sees the new value on its next scan. Triggering actions through a plain bit has several problems: the bit stays set, it can be re-evaluated every scan, and the client does not know whether the server acted on it.

A reliable pattern uses a **command code**, a **command sequence number** (or toggle), and a **status/acknowledge register**.

| Register | Direction | Meaning |
| --- | --- | --- |
| `Cmd.Code` | Client to server | Requested action (1 = Start, 2 = Stop, 3 = Reset, and so on) |
| `Cmd.Param` | Client to server | Optional parameter, written before the sequence number |
| `Cmd.Seq` | Client to server | Incremented by the client for each new command |
| `Sts.LastSeq` | Server to client | Sequence number of the last command the server processed |
| `Sts.Result` | Server to client | 0 = OK, nonzero = rejection or error code |

```pascal
// PLC (server) side: execute a command once per new sequence number
IF arrHR[2] <> uiLastSeq THEN                 // New sequence number detected
    iCode  := arrHR[0];
    uiParam := arrHR[1];
    uiLastSeq := arrHR[2];                    // Remember it to avoid re-execution

    IF fnCommandAllowed(iCode) THEN
        // Execute the command
        arrIR[200] := 0;                      // Result OK
    ELSE
        arrIR[200] := 1;                      // Rejected
    END_IF
    arrIR[201] := uiLastSeq;                  // Publish the processed sequence number
END_IF
```

The client writes the code and parameter first, then increments the sequence number, and then waits until `Sts.LastSeq` equals the new sequence number or a timeout expires. Writing code, parameter, and sequence number in **one** request (function code 16) means the server sees them as a coherent group in most implementations.

[Inference] Whether a multi-register write is applied atomically with respect to the server's scan depends on the server implementation, so keep the sequence number as the last register in the block and have the server read it first and last to detect changes during the copy.

### Reading Efficiently

#### Block Reads

Each Modbus request carries overhead (a header, the function code, the CRC or MBAP header, and a turnaround delay on serial links). Grouping registers into fewer, larger reads reduces cycle time.

Typical request limits from the specification:

| Function | Maximum quantity per request |
| --- | --- |
| FC01, FC02 (read bits) | 2000 bits |
| FC03, FC04 (read registers) | 125 registers |
| FC15 (write multiple coils) | 1968 coils |
| FC16 (write multiple registers) | 123 registers |

Some devices impose lower limits. Check the manual and the exception responses.

**Polling time estimate (serial RTU).** Each RTU request and response consists of characters of 11 bits each (start bit, 8 data bits, parity bit, stop bit). The time per transaction is approximately:

$$T_{trans} \approx \frac{11 \cdot (N_{req} + N_{resp})}{BR} + T_{turnaround} + 2 \cdot T_{3.5}$$

where $N_{req}$ and $N_{resp}$ are the byte counts, $BR$ is the baud rate in bits per second, $T_{turnaround}$ is the server's response time, and $T_{3.5}$ is the inter-frame silent interval of 3.5 character times.

**Example**

Reading 10 holding registers at 19200 baud:

- Request: 8 bytes. Response: $5 + 20 = 25$ bytes (address, function, byte count, 20 data bytes, 2 CRC bytes, giving 25).
- Character time: $11 / 19200 \approx 0.573\ \text{ms}$
- Frame time for 33 characters: $33 \times 0.573 \approx 18.9\ \text{ms}$
- Two interframe gaps of 3.5 characters: $2 \times 3.5 \times 0.573 \approx 4.0\ \text{ms}$
- With a 5 ms turnaround, $T_{trans} \approx 18.9 + 4.0 + 5 = 27.9\ \text{ms}$

Reading the same 10 registers as 10 separate single-register requests takes about 10 times the overhead, which is why block reads matter on slow links.

#### Gaps in a Block

If registers are not contiguous, a choice exists: read the whole range including unused addresses in one request, or use several smaller requests. A single larger request is often faster if the gap is small, but it fails with exception 02 if the device rejects any address in the range. [Unverified] Some devices return zero for unmapped addresses and others return an exception, so test on the actual device.

#### Polling Groups

Organize reads by update rate:

| Group | Content | Typical interval |
| --- | --- | --- |
| Fast | Status word, run commands, key process values | 100 to 500 ms |
| Normal | Process measurements | 1 s |
| Slow | Totals, diagnostics, identification | 10 s or on demand |
| Configuration | Parameters | At startup and on change |

### Client-Side Implementation Pattern

```pascal
TYPE ST_ModbusPoint :
STRUCT
    uiAddress  : UINT;          // Protocol address (0-based)
    uiCount    : UINT;          // Number of registers
    eType      : E_ModbusType;  // UINT, INT, UDINT, DINT, REAL
    eWordOrder : E_WordLayout;  // ABCD, CDAB, and so on
    rScale     : REAL := 1.0;
    rOffset    : REAL := 0.0;
    rValue     : REAL;          // Engineering value (output)
    bValid     : BOOL;
END_STRUCT
END_TYPE
```

A table-driven client uses an array of points and decodes the received registers according to each point's definition. This separates the device description (data) from the communication logic (code), which makes adding a device a matter of filling in a table.

```pascal
// Decode a received register block into engineering values
FOR i := 0 TO uiPointCount - 1 DO
    iOffset := arrPoints[i].uiAddress - uiBlockStart;       // Position in the received block

    CASE arrPoints[i].eType OF
        MT_UINT:
            arrPoints[i].rValue := UINT_TO_REAL(arrRegs[iOffset]) / arrPoints[i].rScale
                                   + arrPoints[i].rOffset;
            arrPoints[i].bValid := TRUE;

        MT_INT:
            arrPoints[i].rValue := INT_TO_REAL(WORD_TO_INT(arrRegs[iOffset])) / arrPoints[i].rScale
                                   + arrPoints[i].rOffset;
            arrPoints[i].bValid := TRUE;

        MT_REAL:
            arrPoints[i].rValue := FC_RegsToReal(arrRegs[iOffset],
                                                 arrRegs[iOffset + 1],
                                                 arrPoints[i].eWordOrder);
            arrPoints[i].bValid := (arrPoints[i].rValue = arrPoints[i].rValue);   // False for NaN
    END_CASE
END_FOR
```

On `FC_RegsToReal`: it denotes a routine that rebuilds a `REAL` from two registers using the configured word order, with a bit reinterpretation and not a numeric conversion. The expression `x = x` is false for `NaN` on IEEE 754 compliant runtimes, which gives a simple validity test. [Inference] Some runtimes may fold or handle this comparison differently, so confirm it on the target.

### Exception Responses

When a server cannot execute a request, it answers with the function code with its high bit set, followed by an exception code.

| Code | Name | Typical cause in mapping work |
| --- | --- | --- |
| 01 | Illegal Function | Device does not support the function code (for example FC16 or FC23) |
| 02 | Illegal Data Address | Address or range not in the device's map, often an off-by-one error or a range that crosses a block boundary |
| 03 | Illegal Data Value | Quantity too large, or the written value is out of range |
| 04 | Server Device Failure | Internal fault while executing |
| 06 | Server Device Busy | Device is occupied, retry later |

Handle exceptions in the client. An exception 02 on a block read means one address in the block is invalid, so split the block to isolate it. Log the request (unit ID, function, address, quantity) with every exception, because that information is needed to correct the map.

### Unit ID and Device Addressing

- On Modbus RTU, each server has a **slave address** from 1 to 247 on the shared serial line.
- On Modbus TCP, the **unit identifier** in the MBAP header selects a device behind a gateway. A direct TCP server often ignores the value or expects 0 or 255 (`16#FF`), and gateways to serial lines use it to select the RTU slave.
- A register map is valid **per unit ID**. A gateway can expose several devices on the same IP address, each with its own map.

[Unverified] Handling of the unit ID differs among devices, so confirm which value a device expects.

### Documentation Practice

Treat the register map as a controlled interface document.

- Use a version number and change history.
- State the addressing convention (0-based protocol addresses or reference numbers) at the top.
- Provide at least one worked example of a request and the expected response, with bytes in hexadecimal.
- List default values, valid ranges, and behavior after power-up.
- State which registers are retentive and which are volatile.
- Provide a deprecation process: mark retired addresses and keep them reserved.

An example of a request/response worked example for a function code 03 read of two registers at protocol address 100 from unit 1 (Modbus TCP):

```plaintext
Request (MBAP + PDU), bytes in hex:
    00 01      Transaction ID
    00 00      Protocol ID (0 for Modbus)
    00 06      Length of the following bytes (6)
    01         Unit ID
    03         Function code: Read Holding Registers
    00 64      Start address: 100
    00 02      Quantity: 2 registers

Response, bytes in hex (REAL 100.0, word order CDAB):
    00 01      Transaction ID
    00 00      Protocol ID
    00 07      Length (7)
    01         Unit ID
    03         Function code
    04         Byte count: 4
    00 00      Register 100 (low word of 16#42C80000)
    42 C8      Register 101 (high word)
```

### Common Pitfalls

1. **Off-by-one address errors.** Confusing reference numbers (40001) with protocol addresses (0). Verify with a known value.
2. **Wrong word order for 32-bit values.** Values come out near zero or enormous. Test with asymmetric values.
3. **Reading multi-register values in separate requests.** The two halves come from different instants, producing torn values. Read them together.
4. **Signed versus unsigned confusion.** Negative values appear as large positives. Use the type given in the map.
5. **Missing scaling.** A raw value of 503 treated as 503 Hz instead of 50.3 Hz.
6. **Assuming a table distinction.** Some devices expose the same value in Holding and Input Registers, others only in one. Follow the manual.
7. **Writing one-shot commands as plain bits.** The command is re-executed each scan or missed entirely. Use a sequence number and acknowledgment.
8. **Writing configuration at every scan.** Repeated writes wear flash or EEPROM in some devices and can cause nuisance behavior. Write on change only.
9. **Requests larger than the device allows.** Specification limits (125 and 123 registers) may be lower on a given device, producing exception 02 or 03.
10. **Changing the meaning of an existing register.** It breaks existing clients silently. Add new addresses instead.
11. **No validation of client writes.** A client can write out-of-range or inconsistent values directly into a setpoint. Validate and echo accepted values.
12. **No timeout or retry handling.** A non-answering device freezes the polling cycle. Set response timeouts, limit retries, and continue to the next device. Pair this with a heartbeat for liveness.
13. **Forgetting the security context.** Modbus has no authentication or encryption in its base form. Use network segmentation, firewalls, and where available a secured variant. Do not expose Modbus TCP (port 502) to untrusted networks.

### Testing and Commissioning Checklist

- Confirm the addressing convention by reading a register with a known value.
- Read every register in the map and compare the decoded value with the device's display or configuration tool.
- Test each data type with boundary values: zero, negative numbers, maximum, minimum, and values above 65535 for 32-bit types.
- Verify word order with asymmetric values for every 32-bit and 64-bit type.
- Check scaling in both directions, including the rounding of written values.
- Write each writable register, read it back, and confirm the device behavior, within safe operating limits and with the process in a safe state.
- Provoke exceptions deliberately (an invalid address, an oversize quantity) and confirm that the client logs them and continues.
- Disconnect the device and confirm that the timeout, retry logic, and fault indication work.
- Measure the polling cycle time and compare it with the calculation.
- Confirm that the status, heartbeat, and diagnostic blocks are visible in the HMI.

### Best Practices Summary

| Area | Recommendation |
| --- | --- |
| Documentation | Keep a versioned register map with address, type, scale, unit, access, and word order for each register |
| Addressing | State the convention (0-based or reference) and verify with a known value |
| Structure | Group by function and update rate, separate read-only from writable ranges, leave gaps |
| Data types | Define signedness explicitly, document word order, read multi-register values in one request |
| Scaling | Centralize scaling and rounding, and clamp values before writing |
| Commands | Use command code, sequence number, and acknowledge/result registers |
| Writes | Validate client writes and echo accepted values |
| Efficiency | Use block reads, polling groups, and respect device limits |
| Errors | Handle exception codes, timeouts, and retries, and log the failing request |
| Stability | Never change the meaning of an existing address |
| Security | Segment the network, restrict access to port 502, and do not rely on Modbus itself for protection |
| Safety | Do not use plain Modbus data for safety functions |

**Conclusion**

Modbus register mapping converts a very simple transport, bits and 16-bit registers, into a usable interface between devices. The protocol leaves the semantics to the register map, so the quality of the map and its documentation decides how reliable the integration is. A good design states the addressing convention, defines type, scale, and word order for every register, groups data by function and update rate, uses sequence-and-acknowledge handling for commands, validates writes, reads related registers together, and treats the map as a versioned contract. Default behaviors, supported function codes, request limits, and unit ID handling vary by device and firmware, so verify them against the product documentation and confirm the result on the actual system.

**Related Topics**

- Modbus TCP and RTU frame structure and function codes
- Byte and word swapping
- Data consistency and handshaking
- Heartbeat and timeout handling
- IEEE 754 floating-point representation
- Scaling and engineering unit conversion
- Modbus gateways and unit ID routing
- Modbus exception handling and diagnostics
- Polling strategies and communication scheduling
- Modbus security and network segmentation
- Table-driven device drivers and reusable communication libraries
- Alarm and status word design