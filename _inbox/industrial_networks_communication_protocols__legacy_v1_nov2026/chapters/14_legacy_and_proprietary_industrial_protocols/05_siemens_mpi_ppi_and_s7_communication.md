## Siemens MPI, PPI, and S7 Communication


### Overview and Historical Context

Siemens built a family of proprietary communication mechanisms around its SIMATIC S7 controllers (S7-200, S7-300, S7-400, and later S7-1200 and S7-1500). Three of them are the subject of this reference:

- **MPI (Multi-Point Interface)** is a multipoint serial interface built into S7-300, S7-400, and C7 CPUs, and into many operator panels. It is electrically RS-485 and shares its link-layer framing with PROFIBUS. It is used for programming (PG), operator panel (OP) access, and small peer-to-peer data exchange.
- **PPI (Point-to-Point Interface)** is a master/slave serial protocol (RS-485) used by the S7-200 family (and S7-200 SMART on its serial port). It carries programming and data access on the CPU's integrated port. The related **PPI Multi-Master** mode lets several masters share the same cable.
- **S7 Communication (S7comm)** is the proprietary application-layer protocol that carries the actual services (read variable, write variable, block upload and download, PLC control, and diagnostics). It runs on top of MPI, PROFIBUS, and Industrial Ethernet (ISO-on-TCP, RFC 1006, TCP port 102). A newer, secured variant, **S7CommPlus**, is used by S7-1200 and S7-1500.

MPI and PPI are legacy technologies that remain in the installed base of brownfield plants. S7comm over Ethernet remains widely encountered. Product lifecycle status varies by catalog number and should be checked with the vendor.

**Key Points**

- MPI and PROFIBUS share the same physical layer (RS-485) and the same data link layer (FDL, Fieldbus Data Link), so MPI devices can in many cases coexist with PROFIBUS devices at the electrical level.
- MPI is typically a multi-master network with a small number of nodes and default data rates of 187.5 kbit/s (older devices use 19.2 kbit/s), and a maximum of 12 Mbit/s on newer CPUs.
- PPI is a master/slave protocol at 9.6, 19.2, or 187.5 kbit/s, and PPI Multi-Master lets the S7-200 act as a master for other S7-200 CPUs.
- S7comm separates a transport layer (COTP/ISO-on-TCP or FDL) from an application PDU with a header, parameter, and data section.
- Classic S7comm has no authentication, no encryption, and no integrity protection. Password protection on the CPU is weak and is separate from the protocol.

### Protocol Stack Architecture

```mermaid
flowchart TD
    A["S7 application services: read/write variable, block transfer, PLC control, setup communication"]
    B["S7comm PDU: header, parameter, data (S7CommPlus on S7-1200/1500)"]
    C["Transport: COTP (ISO 8073) over TPKT (RFC 1006) on TCP port 102"]
    D["Transport on serial networks: FDL / MPI link layer, SAP-addressed services"]
    E["PPI link layer: SD1/SD2/SD3/SD4 frames with FCS, S7-200"]
    F["Ethernet (ISO-on-TCP)"]
    G["RS-485 (MPI, PROFIBUS)"]
    H["RS-485 (PPI)"]
    A --> B
    B --> C --> F
    B --> D --> G
    A -. "S7-200 PPI services" .-> E --> H
```

| Layer | MPI | PPI | S7 over Ethernet |
| --- | --- | --- | --- |
| Application | S7comm services | PPI read/write services (S7-200 specific data access) | S7comm or S7CommPlus |
| Transport | FDL (with S7 connections via SAP) | None, direct request/response | COTP over TPKT over TCP port 102 |
| Data link | FDL (PROFIBUS-style token passing, SD frames) | PPI frames (SD2 with FCS) | Ethernet |
| Physical | RS-485 | RS-485 | Ethernet |

[Inference: the layer mapping is a simplified summary, and the proprietary S7 stack does not map exactly to the OSI model.]

### Part 1: MPI (Multi-Point Interface)

#### Characteristics

| Property | Typical value (varies by CPU) |
| --- | --- |
| Physical layer | RS-485, 9-pin D-sub connector (PROFIBUS-style pin assignment) |
| Data rates | 19.2 kbit/s, 187.5 kbit/s (default), 1.5 Mbit/s, 3 Mbit/s, 6 Mbit/s, 12 Mbit/s (CPU-dependent) |
| Station addresses | 0 to 126 (practical MPI limit is lower; many CPUs support up to 31 as highest MPI address, HSA) |
| Typical participants | PG/PC, OP/HMI, S7-300/400 CPUs, FM/CP modules with MPI |
| Access method | Token passing among masters, request/response for slaves (same as PROFIBUS FDL) |
| Max stations | 32 on one segment without repeater, 127 with repeaters (address space) |
| Default addresses | PG 0, OP 1, CPU 2 (Siemens recommends this convention) |

A typical rule of thumb is to keep the number of MPI nodes small (a few CPUs and panels) because the network was designed for programming access and light data exchange, not for deterministic control.

#### Physical Layer and Wiring

- **Cable:** PROFIBUS cable (violet, shielded twisted pair, characteristic impedance about 150 ohm) is recommended.
- **Connectors:** PROFIBUS bus connectors with integrated terminating resistor switches, and an additional PG socket on some connectors.
- **Termination:** the first and last physical node on a segment must have the terminating resistors switched on, and all intermediate nodes must have them switched off. A common fault is an unpowered terminating node, since the termination network is powered from the node.
- **Segment length:** at 187.5 kbit/s about 1000 m per segment, shorter at higher speeds (for example, about 100 m at 12 Mbit/s).
- **Repeaters:** RS-485 repeaters extend the segment count and electrically isolate parts of the network.

| Data rate | Typical max segment length |
| --- | --- |
| 9.6 to 93.75 kbit/s | 1200 m |
| 187.5 kbit/s | 1000 m |
| 500 kbit/s | 400 m |
| 1.5 Mbit/s | 200 m |
| 3 to 12 Mbit/s | 100 m |

[Inference: these are the commonly published PROFIBUS RS-485 limits. Verify them in the installation guide for the specific cable and device.]

#### Addressing and Network Parameters

- **MPI address:** unique per node, set in the hardware configuration (STEP 7) or in the PG/PC interface settings.
- **Highest MPI address (HSA):** the highest address that masters search for when looking for the next token partner. Setting HSA much higher than the highest used address wastes token-search time.
- **Transmission rate:** must be identical on all nodes. A node at a different rate does not show up in the network.
- **Default assignment:** PG at 0, OP at 1, CPU at 2. Adding more CPUs uses 3, 4, and so on.

#### Link-Layer Frames

MPI frames follow the PROFIBUS FDL start-delimiter format:

| Frame type | Start delimiter | Use |
| --- | --- | --- |
| SD1 | 0x10 | Fixed length, no data field (for example, status request) |
| SD2 | 0x68 | Variable length data field |
| SD3 | 0xA2 | Fixed length, 8 data bytes |
| SD4 | 0xDC | Token frame (3 bytes) |
| SC | 0xE5 | Short acknowledgement |

A variable-length frame has the layout:



```
SD2 | LE | LEr | SD2 | DA | SA | FC | DSAP | SSAP | data ... | FCS | ED
0x68  len  len    0x68  dest src  ctrl  ...                      sum   0x16
```

The frame check sequence (FCS) is the 8-bit sum of the bytes from DA through the end of the data, modulo 256. The end delimiter ED is 0x16.

$$FCS = \left(\sum_{i=DA}^{last\ data} b_i\right) \bmod 256$$

DSAP and SSAP (service access points) identify the service on the destination and the source. MPI uses them to distinguish PG access, OP access, global data, and S7 connections.

#### MPI Services

| Service | Description | Typical use |
| --- | --- | --- |
| **PG/OP communication** | Connection-oriented S7 services between a programmer or panel and a CPU | Online programming, HMI data access |
| **Global Data (GD) communication** | Cyclic exchange of small data packets among CPUs without programming | Simple peer data sharing between S7-300/400 CPUs on one MPI subnet |
| **S7 basic communication** | Non-configured connection using SFCs (X_SEND, X_RCV, X_PUT, X_GET) for data exchange | Small data exchange between S7-300 CPUs |
| **S7 communication** | Configured connection using SFBs (USEND, URCV, BSEND, BRCV, PUT, GET) | Larger or acknowledged data transfers |

##### Global Data Communication

Global Data uses a **GD table** configured in STEP 7. A CPU sends a GD packet, and other CPUs on the subnet that are configured as receivers read it.

- A **GD circle** is the group of CPUs that exchange one set of GD packets.
- Each GD packet can carry up to 22 bytes of data (on S7-300) [Unverified: limit varies by CPU family].
- Exchange happens at the end of the cycle, scaled by a **scan rate** factor (for example, every 8th cycle).
- No acknowledgement is provided. The status double word indicates whether the data was updated.

**Example**

Two S7-300 CPUs (MPI addresses 2 and 3) exchange a setpoint and a status word. CPU 2 publishes `MW100` (setpoint) and CPU 3 receives it into `MW200`. In the GD table:



```
GD ID      CPU 2 (sender)      CPU 3 (receiver)
GD 1.1.1   >MW100              MW200
GD 1.1.2   MW110               >MW210
```

The ">" sign marks the sender. CPU 3 publishes its status word at `MW210` and CPU 2 reads it at `MW110`.

**Output**

After download of the GD table to both CPUs, each CPU updates the received words at the end of its cycle, subject to the scan rate. The program checks the GD status word before using the data, since a missing partner leaves the old value in place.

##### S7 Basic Communication (X_SEND/X_RCV and X_PUT/X_GET)



```
// STL pseudo-example: write 4 words to the CPU at MPI address 3
CALL "X_PUT"
  REQ      := M0.0
  CONT     := TRUE        // keep the connection
  DEST_ID  := W#16#3      // MPI address of partner
  VAR_ADDR := P#DB10.DBX0.0 WORD 4  // remote address
  SD       := P#DB5.DBX0.0 WORD 4   // local source
  RET_VAL  := MW20
  BUSY     := M0.1
```

[Inference: the parameter names are illustrative of the S7-300 system function family and may differ by version and CPU.] Basic communication does not need a configured connection, but it is limited in data size per job (commonly 76 bytes per call) [Unverified: depends on the CPU].

#### MPI Network Limitations

- Limited number of simultaneous connections per CPU (commonly 4 to 32 connection resources, shared among PG, OP, and S7 connections).
- No deterministic cycle, because the token rotation time changes with the node count and with traffic.
- Online programming sessions with large blocks consume bandwidth and can slow other MPI traffic.
- No routing between MPI subnets unless the CPU supports S7 routing, in which case routing is configured via the NetPro connection tables.

### Part 2: PPI (Point-to-Point Interface)

#### Characteristics

| Property | Value (S7-200 family) |
| --- | --- |
| Physical layer | RS-485, 9-pin D-sub on the CPU port (Port 0, optionally Port 1) |
| Data rates | 9.6, 19.2, and 187.5 kbit/s |
| Frame format | 11 bits per character: 1 start bit, 8 data bits, 1 even parity bit, 1 stop bit |
| Roles | Slave by default (CPU answers requests), master when PPI Multi-Master mode is enabled and the NETR/NETW instructions are used |
| Addresses | 0 to 126, with CPU default address 2, PG default 0, HMI default 1 |
| Max stations per network | 32 per segment, 127 total with repeaters |

#### PPI Operating Modes

| Mode | Description |
| --- | --- |
| **PPI slave** | The CPU only answers requests from a master such as STEP 7-Micro/WIN or an HMI. Default mode. |
| **PPI master** | The CPU, in PPI mode (enabled via SMB30 bit setting), can initiate reads and writes to other S7-200 CPUs using NETR and NETW. |
| **PPI Multi-Master** | Allows multiple masters on one network by token passing. Multiple HMIs, PG stations, and master CPUs can share one cable, up to the connection limit. |
| **Free-port mode** | The CPU port is used as a general serial port with user-defined framing (for Modbus RTU, ASCII, and similar). The PPI protocol is disabled while free-port mode is active. |

#### PPI Frame Format

PPI uses the SD2 variable-length frame structure derived from the PROFIBUS FDL (without the full FDL services), plus short frames for acknowledgements:



```
68 LE LEr 68 | DA | SA | FC | DSAP | SSAP | data ... | FCS | 16
```

- **Request:** from the master with a function code that indicates a data request (read or write).
- **Acknowledgement:** a short frame (0xE5) confirms the receipt of a request.
- **Response poll:** the master then polls the slave for the response data with an SD1 frame, and the slave sends the data frame.

```mermaid
sequenceDiagram
    participant M as PPI Master (HMI or CPU)
    participant S as PPI Slave (S7-200 CPU)
    M->>S: SD2 request (read VW100, 4 bytes)
    S-->>M: 0xE5 short acknowledgement
    M->>S: SD1 poll for response
    S->>M: SD2 response with data
    M-->>S: 0xE5 short acknowledgement
```

The two-phase exchange (request plus poll) is why PPI is considered slower than a single request/response protocol, and the CPU port speed and scan cycle have a direct effect on response time.

#### Addressing the S7-200 Memory

PPI read/write requests address S7-200 memory areas by area, byte offset, and length:

| Area | Mnemonic | Example |
| --- | --- | --- |
| Inputs | I | `I0.0` |
| Outputs | Q | `Q0.0` |
| Variable memory | V | `VW100`, `VD200` |
| Bit memory | M | `M0.0` |
| Special memory | SM | `SMB30` |
| Timers/Counters | T, C | `T37`, `C0` |
| Analog | AI, AQ | `AIW0` |

The S7-200 uses big-endian byte order inside words. Data that crosses to a little-endian PC needs a byte swap.

#### NETR and NETW (PPI Master Instructions)



```
// STL-like example on an S7-200 PPI master
// Read 4 bytes from remote station 3, address VB100, into local VB200
NETR  TBL, PORT

// TBL is a 23-byte parameter table:
// byte 0     : status (done, active, error bits and error code)
// byte 1     : remote station address (3)
// bytes 2-5  : pointer to remote data area (&VB100)
// byte 6     : data length (4)
// bytes 7-22 : data bytes (up to 16 bytes)
```

NETR and NETW are limited to **16 bytes** of data per operation and can have at most 8 operations active at the same time [Unverified: limits are stated for the classic S7-200 family]. The Network Read/Write Wizard in STEP 7-Micro/WIN generates the table and logic.

**Example**

Master CPU (address 2) reads 8 bytes from slave CPU (address 3) VB100 into its own VB300.



```
TBL layout at VB200:
 VB200 : status byte
 VB201 : 3            // remote station address
 VD202 : &VB100       // remote data pointer
 VB206 : 8            // number of bytes
 VB207..VB214 : received data
```

**Output**

When the operation completes, the Done bit (bit 7) of the status byte turns on and the 8 bytes appear in VB207 to VB214. The program then copies them to VB300. If the Error bit is on, the low nibble of the status byte holds an error code (for example, no response, receive error, or illegal parameter).

#### PPI Multi-Master and Token Passing

When PPI Multi-Master mode is on, each master holds a token for a short time. The ring includes only masters, while slaves answer on request. Setting the **highest station address (HSA)** and the baud rate identically on all nodes is required. The S7-200 PPI Multi-Master networks do not support mixed S7-200 and S7-300 masters without a gateway, because the PPI framing is not compatible with the MPI service access points in all cases [Inference: mixed-vendor and mixed-family behavior depends on the product].

### Part 3: S7 Communication (S7comm)

#### Where S7comm Runs

| Transport | Typical devices | Port or address |
| --- | --- | --- |
| ISO-on-TCP (RFC 1006) | S7-300/400 with CP or integrated PN port, S7-1200, S7-1500, LOGO! 8, S7-200 SMART | TCP port 102 |
| MPI / PROFIBUS (FDL) | S7-300, S7-400, S7-200 via CP 243 | Station address and SAP |
| ISO transport (Layer 2) | Older CPs | MAC address, ISO transport service |

#### TPKT and COTP Encapsulation

On Ethernet, S7comm messages are encapsulated in TPKT and COTP:



```
TPKT header (4 bytes):  03 00 LL LL           // version 3, reserved, total length
COTP header:            02 F0 80              // length 2, DT data PDU, last data unit
S7comm PDU:             32 ...                // protocol ID 0x32
```

The connection setup uses COTP Connection Request (CR) and Connection Confirm (CC) with TSAP values that identify the target rack and slot.

```mermaid
sequenceDiagram
    participant C as Client (PC/HMI)
    participant P as S7 CPU (TCP port 102)
    C->>P: TCP SYN (port 102), then ACK handshake
    C->>P: COTP Connection Request (src TSAP, dst TSAP = rack/slot)
    P-->>C: COTP Connection Confirm
    C->>P: S7comm Setup Communication (PDU size, max jobs)
    P-->>C: Ack_Data with negotiated PDU size
    C->>P: Job: Read Var (DB1.DBW0, 10 bytes)
    P-->>C: Ack_Data: data items
    C->>P: Job: Write Var
    P-->>C: Ack_Data: return codes
```

The destination TSAP commonly encodes the CPU position. For S7-300 and S7-400, the TSAP is typically `0x0100 + (rack × 32) + slot` in some tools, and for S7-1200 and S7-1500, rack 0 and slot 1 is the common value [Unverified: exact TSAP encodings vary by tool and CPU].

#### S7comm PDU Structure

An S7comm PDU consists of a header, a parameter block, and a data block:

| Field | Size | Description |
| --- | --- | --- |
| Protocol ID | 1 byte | 0x32 for S7comm |
| ROSCTR (message type) | 1 byte | 0x01 Job, 0x02 Ack, 0x03 Ack_Data, 0x07 Userdata |
| Redundancy identification | 2 bytes | Reserved, 0x0000 |
| PDU reference | 2 bytes | Matches responses to requests |
| Parameter length | 2 bytes | Length of the parameter block |
| Data length | 2 bytes | Length of the data block |
| Error class / error code | 2 bytes | Only present in Ack_Data responses (header is 12 bytes instead of 10) |
| Parameter | variable | Function code and its arguments |
| Data | variable | Items, return codes, payload |

##### Frequently Used Function Codes

| Code | Function |
| --- | --- |
| 0x00 | CPU services |
| 0x04 | Read Variable |
| 0x05 | Write Variable |
| 0x1A | Request Download |
| 0x1B | Download Block |
| 0x1C | Download Ended |
| 0x1D | Start Upload |
| 0x1E | Upload |
| 0x1F | End Upload |
| 0x28 | PLC Control (for example, cold or warm restart) |
| 0x29 | PLC Stop |
| 0xF0 | Setup Communication |

[Unverified: the function code list reflects public protocol analysis (for example, the Wireshark S7comm dissector documentation) and not an official Siemens specification.]

#### Variable Addressing in Read/Write Items

Read Variable and Write Variable use item descriptors that identify the area, the data block number, the start address (in bits), and the length. A common item (the "any pointer" style S7ANY) is 12 bytes:

| Byte | Field | Example |
| --- | --- | --- |
| 0 | Variable specification | 0x12 |
| 1 | Length of the following address specification | 0x0A |
| 2 | Syntax ID | 0x10 (S7ANY) |
| 3 | Transport size | 0x02 (BYTE), 0x04 (WORD), 0x06 (DWORD), 0x01 (BIT) |
| 4 to 5 | Length (number of elements) | 0x000A |
| 6 to 7 | DB number | 0x0001 |
| 8 | Area code | 0x84 (DB), 0x81 (Inputs), 0x82 (Outputs), 0x83 (Flags/Merker), 0x1C (Counters), 0x1D (Timers) |
| 9 to 11 | Address (bit offset, 24 bit) | 0x000000 |

The 24-bit address is the byte offset multiplied by 8 plus the bit number:

$$A_{bit} = 8 \cdot offset_{byte} + bit$$

**Example**

Reading 10 bytes starting at `DB1.DBB0` produces the item:



```
12 0A 10 02 00 0A 00 01 84 00 00 00
```

A complete Read Var job inside TPKT and COTP:



```
03 00 00 1F                  TPKT, total length 31
02 F0 80                     COTP DT
32 01 00 00 00 01 00 0E 00 00   S7 header: Job, PDU ref 1, param length 14, data length 0
04 01                        Function Read Var, item count 1
12 0A 10 02 00 0A 00 01 84 00 00 00
```

**Output**

The CPU replies with an Ack_Data message holding a data item with return code `0xFF` (success), the transport size, the length in bits, and the 10 data bytes. A return code `0x0A` means the object does not exist, `0x05` means an invalid address, and `0x03` means access denied, for example, when the data block is protected or optimized [Unverified: return code mapping based on public protocol analysis].

#### Setup Communication and PDU Size

Before reading or writing, the client negotiates:

- **Maximum number of parallel jobs** (calling and called).
- **PDU size** (commonly 240 bytes for S7-300, 480 for S7-400 and some S7-1200, 960 for some S7-1500).

Larger reads must be split into multiple requests, with the number of bytes per request limited by PDU size minus header and item overhead. For example, with a 240-byte PDU, a single Read Var response carries up to 222 data bytes in practice (240 minus 12 for the response header and parameter, minus 4 for the data item header, minus 2 for the function and item count) [Inference: derived approximately from the PDU structure].

#### Programming Services and Block Transfer

S7comm also carries program management. Block upload and download follow a multi-step sequence:

```mermaid
sequenceDiagram
    participant PG as Engineering station
    participant CPU as S7 CPU
    PG->>CPU: Request Download (block name and size)
    CPU-->>PG: Ack
    PG->>CPU: Download Block (data chunks)
    CPU-->>PG: Ack per chunk
    PG->>CPU: Download Ended
    CPU-->>PG: Ack
    PG->>CPU: PLC Control (insert block, e.g. _INSE)
    CPU-->>PG: Ack
```

This capability means that an unauthenticated peer on the network can alter the control program or stop the CPU on classic S7comm targets, which has major security implications (see below).

#### S7 Communication via Configured Connections

In STEP 7 with NetPro, the engineer configures S7 connections. The program uses SFBs or function blocks for exchange:

| Block | Purpose |
| --- | --- |
| `PUT` / `GET` | One-sided write/read of remote memory. The remote CPU runs no program for the transfer (server behavior) |
| `USEND` / `URCV` | Unilateral, unacknowledged send and receive |
| `BSEND` / `BRCV` | Block-oriented send and receive with segmentation for up to 64 KB |
| `PUT/GET` in TIA Portal | Instructions for S7-1200 and S7-1500, requiring the "Permit access with PUT/GET communication from remote partner" setting in the CPU protection properties |

On S7-1200 and S7-1500, PUT/GET access from a remote partner is disabled by default and must be explicitly enabled. Optimized-access data blocks cannot be addressed by absolute PUT/GET access, so the data block must be set to standard (non-optimized) access.

**Example**

Reading 20 bytes from a remote S7-1500 data block using GET in TIA Portal:



```
GET_DB (conceptual)
  REQ   := "TriggerBit"
  ID    := W#16#0001                 // connection ID from the connection table
  ADDR_1 := P#DB10.DBX0.0 BYTE 20    // remote address
  RD_1   := P#DB20.DBX0.0 BYTE 20    // local receive area
  NDR    => "NewDataBit"
  ERROR  => "ErrBit"
  STATUS => "StatusWord"
```

**Output**

On a rising edge at REQ, the instruction sends the request. NDR goes TRUE for one cycle when new data is stored in `DB20`. If ERROR is TRUE, STATUS holds a code, for example, when PUT/GET access is not permitted on the partner CPU or the DB has optimized access.

### Comparison of MPI, PPI, and S7comm over Ethernet

| Attribute | MPI | PPI | S7comm over Ethernet |
| --- | --- | --- | --- |
| Role | Programming and light peer data exchange | Programming and S7-200 data access | Full S7 service set over TCP |
| Physical layer | RS-485 | RS-485 | Ethernet |
| Speed | 19.2 kbit/s to 12 Mbit/s | 9.6, 19.2, 187.5 kbit/s | 10/100/1000 Mbit/s |
| Max nodes | 32 per segment, up to 126 addresses | 32 per segment, up to 126 addresses | Limited by the CPU connection resources |
| Access method | Token passing among masters (FDL) | Master/slave, token among masters in Multi-Master | TCP client/server |
| Addressing | MPI address (0 to 126) | Station address (0 to 126) | IP address, rack, slot |
| Primary CPUs | S7-300, S7-400, C7 | S7-200, S7-200 SMART (serial) | S7-300/400 with CP, S7-1200, S7-1500, S7-200 SMART |
| Deterministic | No | No | No (not intended for hard real-time) |
| Authentication | None in classic protocol | None | None in classic S7comm, integrity protection in S7CommPlus |

### Comparison with Related Protocols

| Aspect | S7comm | Modbus TCP | EtherNet/IP (explicit messaging) | OPC UA |
| --- | --- | --- | --- | --- |
| Transport | ISO-on-TCP (port 102) | TCP (port 502) | TCP 44818 and UDP 2222 | TCP (port 4840 typical) |
| Data model | Memory areas and data blocks | Coils and registers | CIP objects and tags | Information model with nodes |
| Security | None in classic form, S7CommPlus with integrity | None | CIP Security optional | Built-in signing and encryption |
| Programming access | Yes (block transfer, PLC control) | No | Yes (through CIP services) | Not intended |

### S7comm Versus S7CommPlus

| Aspect | S7comm (classic) | S7CommPlus |
| --- | --- | --- |
| CPUs | S7-200 SMART, S7-300, S7-400, early S7-1200 | S7-1200 (V4 and later), S7-1500 |
| Protocol ID | 0x32 | 0x72 |
| Addressing | Absolute areas and DB offsets | Symbolic object model with identifiers |
| Integrity | None | Session-based integrity checking, evolving across firmware versions |
| Third-party access | Open via libraries such as Snap7, libnodave | Limited, usually through PUT/GET compatibility mode, OPC UA, or Siemens APIs |

[Inference: the security strength of S7CommPlus varies by firmware version, and published research has shown weaknesses in earlier versions.]

### Configuration and Commissioning

#### MPI Network Commissioning Steps

1. Plan addresses: PG 0, OP 1, CPUs 2, 3, 4, and so on, with a HSA just above the highest used address.
2. Set the transmission rate in the hardware configuration of each CPU (all nodes must match).
3. Install PROFIBUS cable and bus connectors. Switch termination ON only at the first and last physical node, and keep those nodes powered.
4. Set the PG/PC interface in STEP 7 to the correct interface (for example, CP 5512, USB-MPI adapter, or PC Adapter) and the same baud rate.
5. Use the "Accessible Nodes" function to verify that all CPUs respond.
6. Configure Global Data tables or S7 connections, and download them.

#### PPI Network Commissioning Steps

1. Set the S7-200 CPU port address and baud rate in the System Block of STEP 7-Micro/WIN.
2. For multi-master networks, enable the PPI Multi-Master mode for the HMI or the CPU master.
3. Wire the RS-485 bus with termination at the ends, and verify that all nodes use the same baud rate.
4. Use the communication dialog to search for CPUs.
5. If NETR/NETW is used, create and test the transfer tables, and check the error bits.

#### S7comm over Ethernet Commissioning Steps

1. Assign IP addresses and subnet masks to the CPU and clients.
2. For S7-1200 and S7-1500, enable PUT/GET access on the CPU if third-party libraries or other CPUs use classic S7 addressing, and set the data blocks to standard access.
3. For third-party clients using Snap7 or similar libraries, specify the IP, rack (0), and slot (1 for S7-1200 and S7-1500, 2 for S7-300 in a typical single-rack setup).
4. Allow TCP port 102 through the firewall only between the intended peers.
5. Test with a read of a known data block address.

**Example**

Reading data from a PLC using the open-source Snap7 library in Python:

```python
import snap7

client = snap7.client.Client()
client.connect("192.168.0.10", 0, 1)   # IP, rack, slot
data = client.db_read(1, 0, 10)         # DB1, start byte 0, 10 bytes
print(list(data))
client.disconnect()
```

**Output**

If the CPU permits access, the script prints a list of 10 byte values from `DB1.DBB0` to `DB1.DBB9`. If the data block has optimized access or PUT/GET is disabled on an S7-1200 or S7-1500, the read fails with an error such as "function not available" or "address out of range," depending on the library version.

### Performance Considerations

#### MPI and PPI Timing

The time to transfer a frame is determined by the character format and the baud rate. For PPI with 11 bits per character:

$$T_{frame} = \frac{11 \times N_{bytes}}{\text{baud}}$$

For a 20-byte PPI request at 19.2 kbit/s:

$$T = \frac{11 \times 20}{19200} \approx 11.5\ \text{ms}$$

Adding the acknowledgement, the poll, and the response frame, with turnaround delays, a single PPI read can take tens of milliseconds, and an HMI with many tags quickly saturates a 19.2 kbit/s link. [Inference: actual response time also depends on the CPU scan cycle, because the S7-200 services communication at the end of each scan.]

#### S7comm over Ethernet Timing

Throughput is bounded by the PDU size, the number of parallel jobs, and the CPU communication load. A read of N bytes needs

$$n_{requests} = \left\lceil \frac{N}{PDU - overhead} \right\rceil$$

requests when pipelining is not used. Using several parallel jobs (as negotiated during setup) reduces total time. S7 CPUs devote a configurable share of the scan cycle to communication ("cycle load due to communication"), so heavy polling can lengthen the program scan cycle [Inference: the effect depends on the CPU model and the communication load setting].

### Diagnostics and Troubleshooting

| Symptom | Likely causes | Checks |
| --- | --- | --- |
| MPI node not visible in Accessible Nodes | Baud rate mismatch, duplicate address, missing or unpowered termination, address above the HSA | Compare baud rates, check addresses, verify termination and power on the end nodes |
| Intermittent MPI dropouts | Cable length or quality, noise, no ground or shield connection, too many nodes without repeaters | Check shield grounding, shorten the cable, add repeaters, use PROFIBUS cable |
| PPI master cannot reach the slave | Wrong station address, PPI Multi-Master off on the HMI, baud mismatch, port in free-port mode | Verify settings in the system block, check SMB30 and the port mode |
| NETR/NETW reports an error | Remote station down, wrong data length, too many active operations | Read the error code in the status byte and reduce simultaneous operations |
| S7comm connection refused | Port 102 blocked, CPU connection resources exhausted, wrong rack and slot | Check firewall, close unused connections, verify rack and slot |
| Read works but write fails | CPU in protection level that blocks writes, block write-protected | Check the CPU protection level and the block properties |
| S7-1200/1500 read returns an access error | PUT/GET disabled or data block has optimized access | Enable PUT/GET and set standard access on the block |
| GD data stale | Partner in STOP, scan rate too slow, wrong GD circle configuration | Evaluate the GD status double word and the scan rate setting |
| Slow HMI updates on MPI/PPI | Too many tags, low baud rate, many nodes | Raise the baud rate, reduce the tag count, increase update intervals |

Useful tools include STEP 7 and TIA Portal diagnostic buffers, the "Accessible Nodes" and "Online & Diagnostics" functions, and Wireshark, which has an S7comm dissector for Ethernet captures. A PROFIBUS bus analyzer or tester can examine electrical quality and frames on RS-485 segments.

### Security Considerations

- **No authentication or encryption in classic S7comm, MPI, and PPI.** Any device with access to the bus or to TCP port 102 can read and write memory and, in many configurations, upload and download blocks and stop the CPU.
- **CPU password protection** (access levels in S7-300/400 and S7-1200/1500) restricts functions, but legacy implementations have been shown to be weak, and passwords can be recovered or bypassed in some versions [Unverified: vulnerability status depends on firmware version].
- **Replay and tampering:** classic S7comm has no message integrity protection, so captured traffic can be replayed or modified in transit.
- **Physical access:** the MPI port on an S7-300 CPU is a full programming interface, so physical access to the front of a controller is effectively full access.
- **Mitigations:**
  - Isolate PLC networks behind firewalls and industrial DMZs, and restrict TCP port 102 to authorized engineering and SCADA hosts.
  - Disable PUT/GET and unneeded services on S7-1200 and S7-1500 CPUs, and set an appropriate protection level and password.
  - Update CPU firmware, and use S7CommPlus and TLS-based security features where supported.
  - Monitor for unexpected PLC STOP commands, program downloads, and unknown clients with industrial intrusion detection tools that parse S7comm.
  - Lock cabinets and disable unused ports where the hardware supports it.

### Migration and Interoperability

- **MPI to PROFIBUS or PROFINET:** S7-300 CPUs with a PROFIBUS DP port or an integrated PROFINET port provide higher-capability networks. Existing operator panels often support PROFIBUS or Ethernet, so a staged migration replaces MPI links first for HMI traffic.
- **PPI to Ethernet:** S7-200 SMART CPUs include an Ethernet port, and the older S7-200 can use the CP 243-1 Ethernet module. A serial-to-Ethernet gateway can serve as a stopgap for HMI access.
- **S7comm to OPC UA:** the S7-1500 provides a built-in OPC UA server, and OPC UA gateways can expose legacy S7 data with security. This replaces open S7 PUT/GET exposure for supervisory systems.
- **Open-source libraries:** Snap7 and libnodave allow third-party systems to talk S7comm. When migrating, keep the data block layout stable and document the byte order (big-endian), data types, and offsets.
- **Lifecycle:** many S7-200, S7-300, and MPI-related components have been phased out or are in lifecycle phases. Plan spare parts and document project archives [Unverified: status varies by product].

### Common Pitfalls

- Setting different baud rates or duplicate addresses on MPI or PPI nodes, which makes a node invisible or disrupts the token ring.
- Powering down a node that provides termination, which causes bus errors on the whole segment.
- Setting the highest station address too high, which slows token rotation.
- Using free-port mode on the PPI port and forgetting that this disables PPI, so STEP 7-Micro/WIN can no longer connect.
- Exceeding 16 bytes in NETR/NETW operations on S7-200, or starting more than 8 concurrent operations.
- Forgetting that S7-200 and S7-300/400 data is big-endian, which produces swapped bytes on little-endian PCs.
- Trying to access optimized data blocks by absolute address on S7-1200 and S7-1500.
- Leaving PUT/GET enabled and TCP port 102 reachable from office networks.
- Assuming MPI Global Data provides acknowledged or deterministic data exchange.
- Mixing rack and slot values for different CPU families in third-party libraries.

### Review Questions

1. Explain why an MPI node can coexist physically with PROFIBUS devices, and what the practical limits of MPI as a control network are.
2. A PPI network at 9.6 kbit/s shows slow HMI updates. Calculate the transmission time for a 30-byte frame and describe two measures to speed it up.
3. Decode the following Read Var item: `12 0A 10 02 00 0A 00 01 84 00 00 00`. Which area, DB number, start address, and length does it address?
4. List the sequence of messages needed to establish an S7comm session over TCP port 102 before the first read.
5. Why does a Snap7 read of `DB5` from an S7-1500 fail by default, and what two configuration changes are required?
6. Describe three security risks of classic S7comm and three countermeasures.

**Conclusion**

MPI, PPI, and S7comm form the core of classic Siemens SIMATIC communication. MPI offers a PROFIBUS-style multipoint link for programming and light peer exchange on S7-300 and S7-400 systems. PPI provides master/slave serial access, with an optional multi-master mode, for the S7-200 family. S7comm is the application protocol that carries read, write, block transfer, and control services over MPI, PROFIBUS, and ISO-on-TCP. Engineers who maintain installed systems need to understand addressing, baud-rate and termination rules, the PDU and item structure, and the data-block access settings of newer CPUs, and they must treat the unauthenticated nature of the classic protocols as a primary security concern. Specific limits, defaults, and behavior vary by CPU family and firmware, so verify them against the vendor documentation before modifying a live system.

**Related Topics**

- PROFIBUS DP and FDL data link layer architecture
- PROFINET IO architecture and migration from MPI and PROFIBUS
- S7CommPlus and S7-1500 security features
- Snap7 and libnodave library usage
- S7-200 free-port mode and Modbus RTU integration
- STEP 7 NetPro connection configuration and S7 routing
- Wireshark S7comm dissector and protocol analysis
- OPC UA server configuration on S7-1500
- Industrial firewall and DMZ design for PLC networks
- Migration planning from legacy Siemens networks to Ethernet-based architectures