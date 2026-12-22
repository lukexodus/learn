## Mitsubishi MELSEC MC Protocol


### Overview and Historical Context

The MELSEC Communication Protocol, universally called the **MC protocol** (MELSEC Communication protocol), is Mitsubishi Electric's proprietary command/response protocol that lets an external device (PC, SCADA, HMI, MES gateway, barcode or vision controller, or another PLC) read and write the device memory of MELSEC programmable controllers, control the CPU, and perform remote operations. It is carried over serial links (RS-232C and RS-422/485) through the CPU's built-in port or a serial communication module, and over Ethernet (TCP or UDP) through built-in Ethernet ports or Ethernet modules.

The protocol evolved with the MELSEC families:

- **A-series and AnS/QnA-era PLCs** introduced the "computer link" style commands, now called **1C, 2C, 3C, and 4C frames** over serial links, and the **1E and 3E style** commands over Ethernet.
- **Q-series PLCs** formalized the **QnA-compatible 2C/3C/4C frames** (serial) and the **3E and 4E frames** (Ethernet and serial binary).
- **L-series, iQ-R, iQ-F (FX5), and later controllers** support the **1C/2C/3C/4C, 1E, 3E, and 4E frames**, with iQ-R and similar CPUs adding extended commands and 32-bit device numbering.
- **FX-series (FX3U and older)** use a dedicated computer-link protocol with format 1/format 4 (ASCII and binary) that is related to but not identical to the MC protocol 1C frame [Unverified: command names and structure differ among FX generations].

The protocol is considered legacy for new designs, where Mitsubishi recommends CC-Link IE and SLMP (Seamless Message Protocol, a generalized descendant of the MC protocol 3E and 4E frames used across CC-Link IE and non-Mitsubishi devices). It remains extremely common in installed bases, particularly for PC-to-PLC data collection and HMI drivers. Product lifecycle status varies by catalog number and should be checked with the vendor.

**Key Points**

- The MC protocol is a **master/slave request-response** protocol: the external device sends a command, and the PLC returns exactly one response.
- It exists in several **frame families**: 1C/2C/3C/4C (serial) and 1E/3E/4E (Ethernet and some serial binary use). Each family has ASCII and binary variants.
- Data access is by **device code and device number** (for example `D100`, `M0`, `X10`, `Y20`), not by tag names.
- The 3E frame is the de facto standard for Ethernet access, and SLMP is nearly identical to it at the frame level.
- There is no authentication or encryption in the standard MC protocol, although newer CPUs provide IP filters, remote password, and communication-data protection features.

### Protocol Stack Architecture

```mermaid
flowchart TD
    A["Host application: SCADA, HMI, PC program, gateway"]
    B["MC protocol commands: batch read/write, random read/write, monitor, remote control, memory access"]
    C["Frame layer: 1C/2C/3C/4C (serial), 1E/3E/4E (Ethernet), ASCII or binary code"]
    D["Transport: TCP or UDP (Ethernet), serial link (RS-232C, RS-422/485)"]
    E["Physical: Ethernet 10/100/1000BASE-T, RS-232C, RS-422, RS-485"]
    A --> B --> C --> D --> E
```

| Layer | Function in the MC protocol |
| --- | --- |
| Application | Read and write device memory, remote RUN/STOP, read CPU model, loopback test, label access (newer CPUs) |
| Frame | Subheader, network and station routing information, request length, monitoring timer, command, subcommand, data, end code |
| Transport | TCP or UDP on a user-configured port (no fixed standard port; Mitsubishi tools commonly use a value such as 5000 to 5010 or 1025 and above) |
| Physical | Built-in CPU ports, Ethernet modules (QJ71E71-100, LJ71E71-100, RJ71EN71), serial modules (QJ71C24N, LJ71C24, RJ71C24) |

### Frame Families Overview

| Frame | Medium | Typical CPUs | Notes |
| --- | --- | --- | --- |
| **1C** | Serial | A-series, AnS | Simplest ASCII frame, station number and PC number |
| **2C** | Serial | QnA, Q, L | QnA-compatible ASCII frame |
| **3C** | Serial | QnA, Q, L, iQ-R | Adds network and station numbers for routing, ASCII (formats 1 to 4) and binary (format 5) |
| **4C** | Serial | Q, L, iQ-R | Frame with the 3C routing capability and sequence numbers, ASCII and binary |
| **1E** | Ethernet | A-series with Ethernet modules (AJ71E71) | Simple frame with subheader, PC number, and ASCII or binary data |
| **3E** | Ethernet (also serial binary encapsulation on some modules) | Q, L, iQ-R, iQ-F | Most widely used frame, supports network and station routing |
| **4E** | Ethernet | Q (some), L, iQ-R, iQ-F | 3E plus a 2-byte serial number to match responses to requests |

[Unverified: exact supported frames per module and firmware differ. Consult the module manual for the specific product.]

### Part 1: Ethernet Frames (3E and 4E)

#### 3E Frame Structure (Binary)

The binary 3E request frame is the most commonly implemented format. All multi-byte values are **little-endian**.

| Field | Size | Typical value | Meaning |
| --- | --- | --- | --- |
| Subheader | 2 bytes | `50 00` | Request frame (the response uses `D0 00`) |
| Network number | 1 byte | `00` | Target network (00 = own network) |
| PC number | 1 byte | `FF` | Target PLC number (FF = own station) |
| Request destination module I/O number | 2 bytes | `FF 03` | Destination module I/O number (0x03FF = own CPU) |
| Request destination module station number | 1 byte | `00` | Multidrop station number (00 = own) |
| Request data length | 2 bytes | variable | Number of bytes from the monitoring timer to the end of data |
| Monitoring timer | 2 bytes | `10 00` | Wait time for the CPU response, in units of 250 ms (0x0010 = 4 s) |
| Command | 2 bytes | `01 04` | Command code (here: batch read, 0x0401) |
| Subcommand | 2 bytes | `00 00` | Word units (0x0000) or bit units (0x0001), with other values on iQ-R |
| Request data | variable |  | Head device, device code, number of points, or written data |

The response frame returns:

| Field | Size | Typical value | Meaning |
| --- | --- | --- | --- |
| Subheader | 2 bytes | `D0 00` | Response frame |
| Network, PC, I/O, station numbers | 5 bytes | echo of the request | Source information |
| Response data length | 2 bytes | variable | Bytes from the end code to the end |
| End code | 2 bytes | `00 00` | 0x0000 = normal completion, nonzero = error |
| Response data | variable |  | Read data, or error detail when the end code is nonzero |

On an error, the response data carries the network number, PC number, module I/O number, station number, command, and subcommand that caused the error.

#### 4E Frame

The 4E frame inserts a **2-byte serial number** (plus a 2-byte reserved field) after the subheader. The subheader becomes `54 00` for requests and `D4 00` for responses. The PLC echoes the serial number in the response, which allows a client to **pipeline several requests** and match each response to its request, even if they are out of order or on a UDP link.

#### ASCII Variants

In ASCII code mode, each byte is transmitted as two ASCII hexadecimal characters, so the frame is twice as long. Subheaders become `5000` and `D000` in ASCII text, and multi-byte values are written most significant digit first (big-endian text). Binary mode is faster and more compact, while ASCII mode is easier to debug with a terminal.

| Property | Binary mode | ASCII mode |
| --- | --- | --- |
| Frame size | Smaller | About twice as large |
| Byte order of numeric fields | Little-endian | Big-endian digits as text |
| Device number | 3 bytes (4 bytes on iQ-R extended) | 6 hexadecimal or decimal characters, depending on the device type |
| Debugging | Needs a hex viewer | Readable in a terminal |

#### Subcommands and Device Addressing

For Q/L series CPUs the subcommand selects the unit of access and the format of the device specification:

| Subcommand | Meaning |
| --- | --- |
| `0000` | Word units, standard device specification |
| `0001` | Bit units, standard device specification |
| `0080` | Word units with the extended device specification (iQ-R) |
| `0081` | Bit units with the extended device specification (iQ-R) |

[Unverified: subcommand values for iQ-R and iQ-F differ in detail. For example, the iQ-R series uses `0002` and `0003` for its own device specification format. Verify them in the SLMP or MC protocol reference for the target CPU.]

The device specification in a request has three fields: the **head device number** (3 bytes in the classic format), the **device code** (1 byte), and the **number of points** (2 bytes).

| Device | Code (binary) | Code (ASCII) | Unit | Number base |
| --- | --- | --- | --- | --- |
| Special relay SM | 0x91 | `SM` | Bit | Decimal |
| Special register SD | 0xA9 | `SD` | Word | Decimal |
| Input X | 0x9C | `X*` | Bit | Hexadecimal |
| Output Y | 0x9D | `Y*` | Bit | Hexadecimal |
| Internal relay M | 0x90 | `M*` | Bit | Decimal |
| Latch relay L | 0x92 | `L*` | Bit | Decimal |
| Annunciator F | 0x93 | `F*` | Bit | Decimal |
| Edge relay V | 0x94 | `V*` | Bit | Decimal |
| Link relay B | 0xA0 | `B*` | Bit | Hexadecimal |
| Data register D | 0xA8 | `D*` | Word | Decimal |
| Link register W | 0xB4 | `W*` | Word | Hexadecimal |
| Timer contact TS | 0xC1 | `TS` | Bit | Decimal |
| Timer coil TC | 0xC0 | `TC` | Bit | Decimal |
| Timer present value TN | 0xC2 | `TN` | Word | Decimal |
| Counter contact CS | 0xC4 | `CS` | Bit | Decimal |
| Counter present value CN | 0xC5 | `CN` | Word | Decimal |
| File register R | 0xAF | `R*` | Word | Decimal |
| Extended file register ZR | 0xB0 | `ZR` | Word | Hexadecimal (Q/L series) |

[Unverified: the table lists commonly published Q/L-series device codes. Newer CPUs and the iQ-F series have different device sets and some different numbering conventions, so consult the reference manual for the exact CPU.]

The 3-byte head device number is the device number expressed in the device's number base. For example, `D100` is 100 decimal (0x000064), and `X1F` is 0x1F in hexadecimal.

#### Commonly Used Commands

| Command (hex) | Subcommand | Function |
| --- | --- | --- |
| `0401` | `0000` / `0001` | **Batch read** of words or bits from consecutive devices |
| `1401` | `0000` / `0001` | **Batch write** of words or bits to consecutive devices |
| `0403` | `0000` / `0080` | **Random read** of words from non-consecutive devices |
| `1402` | `0000` / `0001` | **Random write** (bit set/reset or word write) |
| `0801` | `0000` | **Entry monitor device** (register devices to monitor) |
| `0802` | `0000` | **Execute monitor** |
| `0406` | `0000` | **Multiple block batch read** |
| `1406` | `0000` | **Multiple block batch write** |
| `0613` | `0000` | **Memory read** (CPU buffer memory, intelligent function module) |
| `1613` | `0000` | **Memory write** |
| `0101` | `0000` | **Read type name** (CPU model code) |
| `1001` | `0000` | **Remote RUN** |
| `1002` | `0000` | **Remote STOP** |
| `1003` | `0000` | **Remote PAUSE** |
| `1005` | `0000` | **Remote latch clear** |
| `1006` | `0000` | **Remote RESET** |
| `1630` | `0000` | **Remote password unlock** (on supporting CPUs) |
| `1631` | `0000` | **Remote password lock** |
| `0619` | `0000` | **Loopback test** (returns the data sent) |
| `1618` | `0000` | **Clear error** |

[Unverified: command availability varies by CPU and module. Some commands (such as 0613, 1613, and remote operations) can be disabled by CPU parameters or the remote password.]

#### Worked Example: Batch Read of D100 to D104 (Binary 3E)

**Example**

Read five words from `D100` on the local CPU.

Request (hex bytes):



```
50 00                  subheader (request, 3E binary)
00                     network number
FF                     PC number
FF 03                  request destination module I/O number
00                     request destination module station number
0C 00                  request data length = 12 bytes
10 00                  monitoring timer = 16 x 250 ms = 4 s
01 04                  command 0x0401 (batch read)
00 00                  subcommand 0x0000 (word units)
64 00 00               head device number = 100 (D100)
A8                     device code D
05 00                  number of points = 5
```

The length is counted from the monitoring timer: $2 + 2 + 2 + 3 + 1 + 2 = 12$ bytes, which is `0C 00` in little-endian form.

$$L_{req} = L_{timer} + L_{cmd} + L_{sub} + L_{dev} + L_{code} + L_{pts} = 2 + 2 + 2 + 3 + 1 + 2 = 12$$

Complete request on the wire:



```
50 00 00 FF FF 03 00 0C 00 10 00 01 04 00 00 64 00 00 A8 05 00
```

Typical response (values illustrative):



```
D0 00 00 FF FF 03 00 0E 00 00 00 0A 00 14 00 1E 00 28 00 32 00
```

The response data length is 14 bytes: 2 for the end code plus 10 for five words.

**Output**

The end code `00 00` indicates success. The data words, in little-endian, are `0x000A`, `0x0014`, `0x001E`, `0x0028`, `0x0032`, that is, D100 = 10, D101 = 20, D102 = 30, D103 = 40, D104 = 50.

#### Worked Example: Batch Write of Bits (M0 to M7)

**Example**

Turn on `M0`, `M2`, and `M4`, and turn off `M1` and `M3`, using bit-unit access (subcommand `0001`). Bit data is packed **two points per byte**, with the upper nibble holding the first point and the lower nibble the second point (1 = ON, 0 = OFF).

For five points, the data bytes are `10 10 10` (points M0 and M1 = `1,0`; M2 and M3 = `1,0`; M4 and the padding nibble = `1,0`).



```
50 00 00 FF FF 03 00 0F 00 10 00 01 14 01 00 00 00 00 90 05 00 10 10 10
```

Request data length: $2 + 2 + 2 + 3 + 1 + 2 + 3 = 15 = \text{0x0F}$.

**Output**

The response is `D0 00 00 FF FF 03 00 02 00 00 00`, containing only the end code `00 00`. The PLC sets M0, M2, and M4 and clears M1 and M3.

#### Python Client Reference

```python
import socket
import struct

def build_3e_read(dev_code: int, head: int, points: int,
                  bit_unit: bool = False, timer: int = 16) -> bytes:
    """Binary 3E frame: batch read (0x0401) for the local CPU."""
    sub = 0x0001 if bit_unit else 0x0000
    body = struct.pack("<HHH", timer, 0x0401, sub)
    body += struct.pack("<I", head)[:3]          # 3-byte head device number
    body += struct.pack("<BH", dev_code, points)
    header = struct.pack("<HBBHBH", 0x0050, 0x00, 0xFF, 0x03FF, 0x00, len(body))
    return header + body

def read_words(host: str, port: int, dev_code: int, head: int, count: int):
    with socket.create_connection((host, port), timeout=3.0) as s:
        s.sendall(build_3e_read(dev_code, head, count))
        resp = s.recv(4096)
    sub, net, pc, io, stn, length, end = struct.unpack("<HBBHBHH", resp[:11])
    if sub != 0x00D0 or end != 0:
        raise IOError(f"MC protocol error, end code 0x{end:04X}")
    return list(struct.unpack(f"<{count}H", resp[11:11 + 2 * count]))

# D100 to D104 (device code 0xA8)
print(read_words("192.168.0.10", 5000, 0xA8, 100, 5))
```

[Inference: this example is a minimal illustration. It omits TCP stream reassembly, retries, and the 4E serial number. The port must match the PLC's open-port setting. Check the manual for the exact CPU.]

Implementation guidance:

- Use the **response data length** field to read exactly the right number of bytes from a TCP stream, because a single `recv` may return partial data.
- Always check the **subheader** and the **end code** before decoding data.
- Respect the CPU's **maximum points per request** (commonly 960 words or 7168 bits for a batch read on Q-series modules, and larger on iQ-R) [Unverified: limit depends on the CPU and the frame].
- Prefer **random read** or **multiple block batch read** to collect scattered devices in one request.

### Part 2: Serial Frames (1C, 2C, 3C, 4C)

#### Serial Link Characteristics

| Property | Typical value |
| --- | --- |
| Interface | RS-232C (point-to-point) or RS-422/485 (multidrop) |
| Baud rate | 300 to 115200 bit/s (module dependent) |
| Data bits, parity, stop bits | 7 or 8 data bits, none/odd/even parity, 1 or 2 stop bits |
| Station number | 0 to 31 on a multidrop network |
| Error check | Sum check (2-character ASCII hexadecimal), optional on some frames |
| Code mode | ASCII (formats 1 to 4) or binary (format 5 on 3C/4C) |

#### Example 3C Frame (ASCII, Format 1)

A format 1 frame is structured as follows:



```
ENQ  FrameID  Station  Network  PC  Self-station  Command  Subcommand  Data  Sum  CR LF
```

Detailed character fields include the control code (ENQ, 0x05, in format 1), the frame ID `F9` (for 3C), station number, network number, PC number, request destination module I/O number, request destination module station number, and then the command, subcommand, and data in ASCII hexadecimal. The response begins with STX (0x02) and ends with ETX (0x03) plus the sum check for format 1.

[Unverified: control characters and the header composition differ among formats 1 to 4. Refer to the serial communication module manual for the exact frame layout.]

#### Sum Check

The sum check is the least significant byte of the arithmetic sum of the checked characters (those after the start control code through the end of the data), expressed as two ASCII hexadecimal digits.

$$SUM = \left(\sum_{i} b_i\right) \bmod 256$$

**Example**

For a short ASCII payload whose characters have ASCII codes 0x30, 0x31, 0x42, 0x38, and 0x33 (the text `01B83`):

$$0\text{x}30 + 0\text{x}31 + 0\text{x}42 + 0\text{x}38 + 0\text{x}33 = 48 + 49 + 66 + 56 + 51 = 270$$



$$270 \bmod 256 = 14 = \text{0x0E}$$

**Output**

The sum check characters transmitted are `0E`.

#### Serial Flow and Timing

```mermaid
sequenceDiagram
    participant H as Host computer
    participant P as MELSEC CPU (station 00)
    H->>P: ENQ + frame + station + command + data + sum check + CR LF
    Note over P: Verify station, sum check, and command
    P-->>H: STX + station + data + ETX + sum check (normal response)
    H->>P: ENQ + frame to a different station or command
    P-->>H: NAK + error code (for a rejected frame)
```

The frame transmission time for $N$ characters with $n_{bits}$ bits per character is:

$$T_{frame} = \frac{N \times n_{bits}}{\text{baud}}$$

For a 40-character command at 19200 bit/s with 10 bits per character: $T = 400/19200 \approx 20.8\ \text{ms}$. The PLC response and CPU servicing time add typically tens of milliseconds, so ASCII serial MC protocol links are slower than Ethernet by one to two orders of magnitude.

#### Multidrop Rules

- Assign a **unique station number** to every PLC on an RS-422/485 line.
- Use shielded twisted-pair cable, with terminators only at the two ends of the line.
- The host must send one command at a time and wait for the response or a timeout, as the protocol has no collision avoidance.
- Use the **network and station number** fields of the 3C/4C frame to reach a PLC on another network through a relay.

### Routing and Multi-Network Access

The 3E, 4E, 3C, and 4C frames carry **network number**, **PC number**, **request destination module I/O number**, and **station number** fields, which let a message cross network boundaries (for example, Ethernet to CC-Link IE or MELSECNET).

```mermaid
flowchart LR
    H["Host (SCADA)"] -->|"3E frame, Ethernet"| E["Ethernet module of PLC A (network 1, station 1)"]
    E --> A["PLC A (relay station)"]
    A -->|"CC-Link IE Field / MELSECNET/H"| B["PLC B (network 2, station 5)"]
    A --> C["PLC C (network 2, station 6)"]
```

To read from PLC B through PLC A, the host connects to PLC A's Ethernet module but sets the **network number to 2** and the **PC number (station) to 5** in the frame header. PLC A relays the command to PLC B and returns the response.

Typical routing parameters:

| Field | Local CPU | Other station through a relay |
| --- | --- | --- |
| Network number | `00` | Destination network (for example `02`) |
| PC number | `FF` | Destination station (for example `05`) |
| Destination module I/O number | `03FF` | `03FF` (CPU), or a specific module I/O number |
| Destination module station number | `00` | Multidrop station number if applicable |

Routing requires the **routing parameters** to be set in the relay PLC's network parameters in GX Works, and the relay CPU must be in a state that allows relaying [Unverified: details depend on the network type and CPU].

### PLC-Side Configuration (Ethernet)

#### Q/L Series Ethernet Module (GX Works2)

1. Set the module's IP address, subnet mask, and default gateway.
2. Under **Open Settings**, create a connection entry with the protocol (TCP or UDP), the open system (for example, **Unpassive** for TCP server behavior), the local port number, and the communication data code (binary or ASCII).
3. Set the **TCP existence confirmation** and the **time-out** values for the connection.
4. Optionally restrict the partner by setting its IP address and port (so only that host can connect).
5. Write the parameters to the CPU and reset or power-cycle the module.
6. Check the module's LEDs (RUN, ERR, COM ERR, and the connection LEDs).

#### iQ-R and iQ-F (FX5)

On iQ-R and iQ-F controllers, the built-in Ethernet port provides a **SLMP/MC protocol connection** setting in GX Works3. The engineer selects the protocol (TCP or UDP), the local port, and the communication data code, and can use the **external device configuration** to define the connection. The iQ-F series supports 3E and 4E frames on built-in ports, with a limited number of simultaneous connections (commonly 8) [Unverified: connection limits vary by model].

#### Practical Parameters

| Parameter | Typical setting |
| --- | --- |
| Frame | 3E (or 4E when pipelining is required) |
| Communication data code | Binary (default for new projects) |
| Protocol | TCP for reliability, UDP for low overhead on a clean network |
| Local port | A free port chosen by the engineer, for example 5000 |
| Open system | Unpassive (TCP), so the PLC waits for the host |
| Maximum connections | Limited by the module, for example up to 16 on a QJ71E71-100 [Unverified] |

### Error Handling and End Codes

The end code is a 2-byte value in the response. `0000h` means normal completion. Other values indicate a failure, and the response data carries diagnostic information.

| End code (hex) | Typical meaning |
| --- | --- |
| `0000` | Normal completion |
| `0055` | Write attempted while the CPU is in RUN and writing during RUN is not permitted |
| `C050` | ASCII code data that cannot be converted to binary was received (ASCII mode) |
| `C051` to `C054` | The number of read or write points is outside the allowable range |
| `C055` | The number of file data read or write points is outside the allowable range |
| `C056` | The read or write request exceeds the maximum address |
| `C058` | The request data length after the ASCII-to-binary conversion does not match the data count in the character section |
| `C059` | The command or subcommand specification is incorrect, or the command is not supported by the CPU |
| `C05B` | The CPU cannot read from or write to the specified device |
| `C05C` | The request content is incorrect (for example, bit access of a word device) |
| `C05F` | The request cannot be executed on the target PLC |
| `C060` | The request content is incorrect (for example, incorrect data for a bit device) |
| `C061` | The request data length does not match the number of data in the character part |
| `C06F` | The request was received in a communication data code different from the setting (binary versus ASCII) |
| `C070` | The device memory extension cannot be specified for the target station |
| `C0B5` | The data specified cannot be handled by the CPU |
| `C200` | Remote password is incorrect |
| `C201` | The port used for communication is in a remote-password locked state |
| `C204` | The device requesting remote password unlock differs from the one that requested the lock |

[Unverified: error code meanings are summarized from commonly published manuals. Codes and descriptions differ by module and CPU family, so confirm them in the manual for the target module.]

### Security Considerations

- The standard MC protocol has **no authentication, authorization, or encryption**. Any host that can reach the open port can read and write device memory, and can issue remote RUN, STOP, PAUSE, RESET, or memory-write commands if the CPU permits them.
- The **remote password** feature (commands `1630` and `1631`) is a weak control: the password is short, it is sent in cleartext on the network, and it protects only the module port to which it is applied.
- **Write-in-RUN permission** and the **remote operation allow** setting in the module's parameters decide whether a client can change data and CPU state, so these should be disabled when no write access is needed.
- Newer modules offer **IP filter**, **remote password with stronger rules**, and **communication-data protection** features. Their effect depends on the product and firmware [Unverified].
- **Mitigations:**
  - Place MELSEC Ethernet ports behind firewalls and industrial DMZs, and restrict access by IP address to approved hosts.
  - Limit each open connection to a single partner IP and port where the module supports it.
  - Disable remote RUN/STOP and write-in-RUN in the parameters unless required.
  - Use the module's access-protection options, and avoid exposing MC protocol ports to office or internet networks.
  - Monitor for unexpected remote STOP, memory-write, and latch-clear commands.
  - Where possible, replace direct MC protocol exposure with secure gateways or OPC UA servers.

### Performance Considerations

#### Request Size and Throughput

Ethernet TCP binary access gives the best throughput. Each request has a fixed header of about 21 bytes in binary 3E, so efficiency improves with larger reads.

| Request | Request size | Response size | Payload |
| --- | --- | --- | --- |
| Batch read of 1 word | 21 bytes | 13 bytes | 2 bytes |
| Batch read of 100 words | 21 bytes | 211 bytes | 200 bytes |
| Batch read of 960 words | 21 bytes | 1931 bytes | 1920 bytes |

An approximation of the transaction time over Ethernet is

$$T_{trans} \approx T_{network} + T_{module} + T_{CPU}$$

where $T_{network}$ is the round-trip network delay, $T_{module}$ is the processing time in the communication module, and $T_{CPU}$ is the delay until the CPU services the request. Many MELSEC CPUs service MC protocol requests at the END processing of the scan cycle (or during a service time slice), so a long scan cycle directly increases $T_{CPU}$. [Inference: the figure depends on the CPU model, the scan time, and the communication service time setting.]

#### Design Guidelines

- **Group related devices** into contiguous ranges in the PLC program (for example, a block of D registers for HMI data) so that a single batch read can cover them.
- Use **random read** and **multiple block batch read** only when contiguous grouping is not possible.
- Use the **4E frame** and several in-flight requests when a client needs high throughput over TCP, if the device supports it.
- Avoid polling faster than needed. Many CPUs share communication time with the scan cycle, and heavy polling lengthens the scan.
- Keep TCP connections **open** and reuse them, to avoid the cost of connection setup and to avoid exhausting the module's connection table.

### Comparison with Related Protocols

| Attribute | MC protocol (3E) | SLMP | Omron FINS/TCP | Siemens S7comm | Modbus TCP |
| --- | --- | --- | --- | --- | --- |
| Vendor | Mitsubishi Electric | CLPA (open, Mitsubishi origin) | Omron | Siemens | Modbus Organization |
| Transport | TCP or UDP, user-defined port | TCP or UDP, user-defined port | TCP or UDP (port 9600) | TCP port 102 | TCP port 502 |
| Addressing | Device code and number | Device code and number | Memory area code and address | Area, DB, and offset | Coil and register number |
| Routing | Network and station numbers | Network and station numbers | FINS network and node numbers | Rack and slot, S7 routing | Unit ID only |
| Byte order | Little-endian (binary) | Little-endian | Big-endian | Big-endian | Big-endian |
| Pipelined requests | 4E frame | 4E frame | Service ID | PDU reference | Transaction ID |
| Remote CPU control | Yes | Yes | Yes | Yes | No |
| Security | None in the base protocol | None in the base protocol | None | None (classic) | None |

### Diagnostics and Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| Cannot connect (TCP refused or timeout) | Open setting missing, wrong port, parameters not written, firewall, wrong IP | Verify the open settings and the module LEDs, ping the module, and test the port with a TCP client |
| Connection opens but no response | Wrong data code (binary vs. ASCII), wrong frame (3E vs. 4E), partner IP restriction | Match the communication data code and the frame type to the module setting |
| End code `C059` | Command or subcommand not supported by the CPU | Check the CPU type and the command list in the manual |
| End code `C051` to `C054` | Point count outside the allowed range | Reduce the number of points per request |
| End code `C056` | Head device and point count exceed the device range | Compare with the device allocation in the CPU parameters |
| End code `C05C` | Bit access of a word device, or the reverse | Use the right subcommand and device type |
| End code `0055` | Write while the CPU is RUN, and write-in-RUN is disabled | Enable write-in-RUN in the module parameters if the use case allows it |
| End code `C200` or `C201` | Remote password locked | Unlock with the correct password |
| Values appear byte-swapped | The client read little-endian data as big-endian | Decode multi-byte values according to the little-endian binary format |
| Long delays on a busy PLC | Long scan time, many clients, low communication service time | Raise the service time slice, reduce client polling rates |
| Intermittent loss on serial multidrop | Terminator, noise, duplicate station number, timing | Check termination and station numbers, and lower the baud rate |
| Response from the wrong station | Wrong network or PC number in the routing fields | Verify the routing parameters and the destination station |

Useful tools:

- **GX Works2 and GX Works3:** module diagnostics, communication status, and error history.
- **MX Component** (Mitsubishi's ActiveX/.NET library) and its Communication Setup Utility, to test logical station connections.
- **Wireshark:** has a dissector for SLMP/MC protocol 3E frames on common ports [Unverified: dissector support varies by version], useful for checking the subheader, command, and end code.
- **Serial terminal software** for ASCII frames, with a hex view for binary frames.
- **Loopback test (`0619`)**, which verifies the frame processing and the link independent of device addresses.

### Migration and Interoperability

- **MC protocol to SLMP:** the 3E and 4E frames are essentially the same format as SLMP, so a driver that speaks 3E typically works with SLMP-compatible devices from other vendors, including CC-Link IE Field Basic devices, with only the device-code set and command subset to check.
- **MC protocol to OPC UA:** iQ-R and iQ-F series controllers and many third-party gateways offer OPC UA servers, which give secure, symbolic access and replace direct MC protocol exposure.
- **FX and A-series to iQ platforms:** device ranges, special devices (SM and SD), and extended file registers change across generations. Review the device allocation table before pointing existing host software at a new CPU.
- **Serial to Ethernet:** replace serial 1C/2C/3C/4C connections with 3E over Ethernet where the CPU has an Ethernet port. Serial-to-Ethernet gateways can tunnel the ASCII frames as a stopgap, but this keeps the lack of security and the low speed.
- **Label access:** newer CPUs support label (tag-name) access commands, which reduces dependence on absolute device addresses and eases program changes [Unverified: availability and command syntax differ by CPU and software version].
- **Lifecycle:** many A-series, AnS, QnA, and some Q-series modules are discontinued or in limited-supply phases. Archive the parameter projects, the device allocation tables, and the host application's polling lists [Unverified: status varies by product].

### Common Pitfalls

- Mixing up **little-endian binary** and **big-endian ASCII** representations, which produces swapped or wrong values.
- Using the wrong **number base** for a device: `X`, `Y`, `B`, `W`, and `ZR` use hexadecimal numbering, while `D`, `M`, `R`, and `T` use decimal.
- Forgetting that the **request data length** counts from the monitoring timer to the end of the data, not from the start of the frame.
- Communicating in a **data code** (binary or ASCII) that differs from the module's setting, which returns an error such as `C06F` or no response.
- Packing bit data incorrectly: in bit-unit access, each byte carries **two points** (upper nibble first), and an odd number of points leaves a padding nibble.
- Reading beyond the allowed **points per request**, for example more than 960 words in one batch read on an older Q-series module.
- Assuming that TCP **`recv`** returns one full response. Always reassemble using the length field.
- Leaving **write-in-RUN** and **remote operations** enabled, so an unauthorized or faulty client can change data or stop the CPU.
- Ignoring the **monitoring timer** value, which can cause the PLC to give up before a slow relay completes.
- Using a **TCP connection per request**, which exhausts the module's limited connection table and adds latency.
- Overlooking the **scan-time dependence** of response latency when sizing polling intervals.

### Review Questions

1. List the fields of a binary 3E request frame, and calculate the request data length for a batch read of 20 words starting at `D200`. Why does the length field start counting at the monitoring timer?
2. Encode `R0` to `R3` bit... correct this: encode a binary 3E batch read for 8 words starting at `W1F0` (device code `B4`), noting the hexadecimal head device number and the little-endian byte order.
3. A client receives end code `C05C` after reading `D100` with subcommand `0001`. Explain the cause and the correction.
4. Compare the 3E and 4E frames. In which situations does the 4E frame provide a measurable advantage?
5. Describe how a host reaches PLC B on network 2 through PLC A on network 1, and name the header fields that carry the routing information.
6. Calculate the sum check for the ASCII payload `0A1F` and explain how the host verifies a received frame.
7. List three security risks of exposing an MC protocol port to a plant network, and three countermeasures.

**Conclusion**

The MELSEC MC protocol is a request/response access method that exposes the device memory, CPU state, and remote-operation functions of Mitsubishi PLCs through a family of serial (1C to 4C) and Ethernet (1E, 3E, 4E) frames, each in ASCII and binary form. Its defining characteristics are device-code and device-number addressing with mixed decimal and hexadecimal numbering, little-endian binary data, a compact length-prefixed frame with routing fields, and a close relationship to the open SLMP specification. Engineers who maintain installed systems need to understand frame construction, device codes, end codes, routing, and the PLC-side open settings, and must treat the protocol as an unauthenticated control interface that requires network-level protection. Specific limits, command availability, and defaults vary by CPU family, module, and firmware, so verify them against the vendor documentation before modifying a live system.

**Related Topics**

- SLMP (Seamless Message Protocol) and CC-Link IE Field Basic
- CC-Link IE Control, Field, and TSN architecture
- MELSECNET/H and MELSECNET/10 networks
- GX Works2 and GX Works3 Ethernet and serial module configuration
- MX Component and MX Works for host-side integration
- Mitsubishi FX series computer link protocol
- Mitsubishi serial communication modules (QJ71C24N, RJ71C24) and the no-protocol mode
- Wireshark analysis of SLMP and MC protocol traffic
- Industrial firewall and DMZ design for PLC networks
- Migration planning from legacy MELSEC platforms to iQ-R and iQ-F systems