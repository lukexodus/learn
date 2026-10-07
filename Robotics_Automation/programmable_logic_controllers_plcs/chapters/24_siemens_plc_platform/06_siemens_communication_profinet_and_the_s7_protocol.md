## Siemens Communication: Profinet and the S7 Protocol


### Overview

Siemens PLCs (S7-300, S7-400, S7-1200, S7-1500, ET 200 I/O) rely on two complementary layers of industrial communication:

- **PROFINET (PN)**: An Industrial Ethernet standard (IEC 61158 / IEC 61784-2, maintained by PROFIBUS & PROFINET International, PI) used mainly for real-time I/O exchange between a controller and field devices, and for controller-to-controller data exchange.
- **S7 protocol (S7comm / S7comm-plus)**: A proprietary Siemens application-layer protocol carried over ISO-on-TCP (RFC 1006) on TCP port 102. It is used for programming, diagnostics, HMI access, and controller-to-controller data exchange via PUT/GET and BSEND/BRCV.

A common point of confusion: PROFINET is *not* the S7 protocol. PROFINET IO handles cyclic device I/O; S7 communication handles acyclic read/write of controller memory and engineering access. Both run on the same physical Ethernet port of a Siemens CPU.

**Key Points**

- PROFINET IO = deterministic I/O to field devices (Controller / Device / Supervisor roles).
- S7 communication = variable/data-block access and block transfer between stations, plus TIA Portal engineering traffic.
- Open User Communication (TCP, UDP, ISO-on-TCP) = vendor-neutral socket-style messaging.
- Modbus TCP, OPC UA, and MQTT are separate protocols available on S7-1200/1500 (firmware and license dependent).

### Layered Architecture

```mermaid
flowchart TB
    subgraph APP["Application Layer"]
        PNIO["PROFINET IO (RT / IRT)"]
        S7["S7comm / S7comm-plus"]
        OUC["Open User Communication"]
        OPC["OPC UA"]
    end
    subgraph TRANSPORT["Transport Layer"]
        TCP["TCP / UDP"]
        RT["Ethernet Type 0x8892 (RT frames)"]
        COTP["ISO-on-TCP (RFC 1006, port 102)"]
    end
    subgraph NET["Network / Link"]
        IP["IP"]
        ETH["Ethernet (IEEE 802.3)"]
    end
    PNIO --> RT
    PNIO --> TCP
    S7 --> COTP --> TCP
    OUC --> TCP
    OPC --> TCP
    TCP --> IP --> ETH
    RT --> ETH
```

### PROFINET

#### PROFINET Conformance Classes

| Class | Capability | Typical Use |
| --- | --- | --- |
| CC-A | Basic RT, IO devices with cyclic data and alarms | Simple I/O |
| CC-B | Adds network diagnostics (SNMP, LLDP), topology detection | Standard automation |
| CC-C | Adds IRT (Isochronous Real-Time), bandwidth reservation | Motion control |
| CC-D | Adds TSN (Time-Sensitive Networking) support | Newer, converged networks [Inference: adoption varies by vendor] |

#### Communication Channels

| Channel | Mechanism | Cycle Time (typical) | Use |
| --- | --- | --- | --- |
| NRT (TCP/UDP/IP) | Standard IP stack | Not deterministic | Engineering, web server, diagnostics |
| RT (Real-Time) | Ethernet frames, Type 0x8892, no IP | ~1 ms to hundreds of ms | Cyclic I/O |
| IRT | Time-slotted, hardware-assisted | ~31.25 µs to 4 ms | Synchronized motion |

Achievable cycle times depend on CPU, device, topology, and configuration; actual values may vary.

#### Device Roles

- **IO Controller**: The PLC CPU. Parameterizes devices and exchanges cyclic I/O data.
- **IO Device**: Field device such as ET 200SP, ET 200MP, drives, or sensors.
- **IO Supervisor**: Engineering station (TIA Portal, PG/PC) used for commissioning and diagnostics.
- **I-Device**: A CPU that acts as an IO device toward a higher-level controller while also being a controller for its own subordinate devices.
- **Shared Device**: Different submodules of a single IO device are assigned to different controllers.

#### Device Identification and Addressing

PROFINET devices are identified by:

- **MAC address** (hardware, fixed)
- **IP address, subnet mask, gateway** (assigned by the controller or engineering tool)
- **PROFINET device name** (a station name, for example `et200sp-line1`)

The device name is the primary key the controller uses. Name assignment uses the DCP (Discovery and Configuration Protocol). The device name must follow DNS-style rules (lowercase letters, digits, hyphens, dots).

**Commissioning sequence**

```mermaid
sequenceDiagram
    participant TIA as TIA Portal / PG
    participant IOD as IO Device
    participant IOC as IO Controller (CPU)
    TIA->>IOD: DCP Identify (multicast)
    IOD-->>TIA: MAC, current name, IP
    TIA->>IOD: DCP Set (assign device name)
    IOC->>IOD: DCP Identify by name
    IOD-->>IOC: Name match, MAC
    IOC->>IOD: DCP Set IP (if IP assigned by controller)
    IOC->>IOD: Connect Request (RPC, AR establishment)
    IOD-->>IOC: Connect Response
    IOC->>IOD: Parameterization (Write records)
    IOC->>IOD: ApplicationReady
    loop Cyclic RT
        IOC->>IOD: Output data + IOPS
        IOD-->>IOC: Input data + IOPS
    end
```

#### Application Relationship (AR) and Communication Relationship (CR)

- **AR**: The logical connection between a controller and a device.
- **IO CR**: Carries cyclic input/output data.
- **Alarm CR**: Carries acyclic alarms (diagnostic, process, pull/plug).
- **Record Data CR**: Carries acyclic read/write of parameters and diagnostics (via RPC over UDP).

#### Cyclic Data Elements

Each cyclic data object is accompanied by:

- **IOPS** (IO Provider Status): Provider signals validity of its data.
- **IOCS** (IO Consumer Status): Consumer signals whether it can accept the data.
- **Data Status / Cycle Counter**: Detects stale frames.

**Watchdog behavior**: If a device stops receiving frames within *Watchdog Factor × Send Clock × Reduction Ratio*, the AR is torn down and the device goes to a safe state. The CPU raises an OB 86 (rack/station failure).

$$T_{update} = \text{Send Clock} \times \text{Reduction Ratio}$$



$$T_{watchdog} = T_{update} \times \text{Watchdog Factor}$$

**Example**: Send Clock = 1 ms, Reduction Ratio = 8, Watchdog Factor = 3, giving $T_{update} = 8$ ms and $T_{watchdog} = 24$ ms.

#### Topology and Media Redundancy

| Feature | Description |
| --- | --- |
| LLDP | Neighbor discovery, used for topology detection |
| Topology configuration | Port interconnections defined in TIA Portal; enables device replacement without name assignment (name derived from neighbors) |
| MRP (Media Redundancy Protocol) | Ring redundancy with a Media Redundancy Manager (MRM); typical recovery time ~200 ms (default profile) |
| MRPD | Bumpless ring redundancy for IRT [Inference: requires CC-C-capable hardware] |
| S2 / R1 System Redundancy | Redundant controllers (S7-1500R/H) with redundant PROFINET connections |
| Fast Startup (FSU / Prioritized Startup) | Device startup in under ~500 ms, used for tool changers |

#### PROFINET Configuration in TIA Portal

1. Add the CPU and open **Device & Networks**.
2. Add IO devices from the hardware catalog (**Distributed I/O**).
3. Drag the network connection from the device's PN port to the CPU's PN interface to assign the IO controller.
4. Set the **PROFINET device name** (Properties → PROFINET interface → Ethernet addresses).
5. Set the IP address and subnet; leave "Generate PROFINET device name automatically" enabled unless a fixed name is required.
6. Assign device names to physical hardware: **Online → Accessible devices → Assign PROFINET device name**.
7. Configure the update time under **Advanced options → Real time settings → IO cycle**.
8. Compile, download, and check the LED states (SF, BF, LINK, RX/TX).

#### PROFINET Diagnostics

| Tool | Purpose |
| --- | --- |
| TIA Portal online & diagnostics | Device status, module diagnostics, diagnostic buffer |
| CPU diagnostic buffer | Time-stamped events (station failure, module removal) |
| CPU web server | Browser-based diagnostics (if enabled) |
| SNMP | Network management (topology, port statistics) |
| Wireshark | Frame analysis (filter `pn_rt`, `pn_dcp`, `pn_io`) |
| PRONETA | Free Siemens tool for topology and IO checks |

Diagnostic OBs commonly used:

| OB | Event |
| --- | --- |
| OB 82 | Diagnostic interrupt |
| OB 83 | Pull/plug of modules |
| OB 86 | Rack or station failure |
| OB 100 / OB 102 | Startup |

**Example: detecting a station failure in SCL**

```pascal
// OB 86 (Rack or Station Failure)
// Event class in #Event_Class: 16#39 = event incoming, 16#38 = event outgoing
IF #Event_Class = 16#39 THEN
    "DB_Faults".StationFailed := TRUE;
    "DB_Faults".FailedLADDR := #Laddr;   // hardware ID of failed station
ELSIF #Event_Class = 16#38 THEN
    "DB_Faults".StationFailed := FALSE;
END_IF;
```

The exact OB interface and event-class values may vary with firmware and the hardware family.

#### Reading Device State from the Program

Use `DeviceStates` (S7-1200/1500) to obtain the status of all IO devices on an IO system:

```pascal
"DeviceStates"(
    LADDR := "PROFINET IO-System",   // hardware ID of the IO system
    MODE  := 1,                      // 1 = device configured/operational status
    STATE := #stateBits);            // ARRAY of BOOL, one bit per device
```

Related instructions: `ModuleStates` (module-level) and `get_IM_Data` (identification data).

### S7 Protocol

#### S7comm Fundamentals

S7comm is a request/response, master/slave-style protocol layered as follows:

```mermaid
flowchart LR
    A["S7comm PDU"] --> B["COTP (ISO 8073)"]
    B --> C["TPKT (RFC 1006)"]
    C --> D["TCP port 102"]
    D --> E["IP / Ethernet"]
```

- **TPKT**: 4-byte header for framing ISO transport over TCP.
- **COTP**: Connection-oriented transport (ISO 8073); connection request/confirm establishes the session with TSAP identifiers.
- **S7comm PDU**: Header + Parameter + Data.

#### TSAP and Connection Resources

A connection is defined by local and remote **TSAP** values. For classic S7 connections:

- The TSAP encodes the connection type (PG, OP, or "other/PUT-GET") and the **rack/slot** of the target CPU.
- Typical CPU location: rack 0, slot 2 (S7-300), rack 0, slot 1 (S7-1200/1500).

Each CPU has a limited number of connection resources, shared among PG, OP/HMI, and PLC-to-PLC connections. The maximum count depends on the CPU model. Exceeding it causes new connections to be refused.

#### S7comm Function Codes

| Function | Description |
| --- | --- |
| Setup Communication | Negotiates PDU size and parallel job count |
| Read Var | Read variables from memory areas or DBs |
| Write Var | Write variables |
| Request/Upload/Download Block | Program block transfer (engineering) |
| PLC Control / Stop | Start, stop, compress memory (engineering) |

Memory areas addressable: inputs (I), outputs (Q), markers (M), data blocks (DB), counters, timers.

#### S7comm-plus

S7-1200 (from firmware V4.0) and S7-1500 use **S7comm-plus**, a newer protocol variant that adds:

- Symbolic and object-oriented access instead of purely absolute addresses.
- Integrity protection and encryption features (TLS-based on newer firmware; availability and strength are firmware-dependent).
- Session-level protection tied to the CPU's **Protection Level** and access password.

Legacy libraries such as Snap7 target classic S7comm; access to S7-1200/1500 by such third-party tools requires the **PUT/GET** permission to be enabled.

#### Security Notes

- **PUT/GET access**: By default on S7-1200/1500, "Permit access with PUT/GET communication from remote partner" is disabled. Enabling it opens the CPU to unauthenticated memory read/write from any partner on the network.
- Apply **Protection Level** settings (Full access, Read access, HMI access, No access) in CPU properties.
- Use network segmentation, firewalls, and defense-in-depth (IEC 62443 concepts); Siemens recommends cell protection concepts.
- Enable **Secure PG/PC and HMI communication** and **TLS-based Open User Communication** where supported.
- Exact protections vary with CPU family and firmware; verify against the current Siemens security documentation.

### S7 Communication Instructions

#### PUT / GET (One-Sided, Client-Only)

`PUT` writes data to a remote CPU and `GET` reads data from it. The remote (server) side needs **no communication blocks**, only the PUT/GET permission and non-optimized access to the target DB.

Requirements on the remote DB:

- **Optimized block access disabled** (standard/absolute addressing).
- Access pointed to via absolute address, e.g. `P#DB10.DBX0.0 BYTE 20`.

**Example: GET in SCL**

```pascal
"GET_DB"(
    REQ    := "trigReadReq",
    ID     := W#16#0100,                 // connection ID from the connection table
    NDR    => "readDone",
    ERROR  => "readError",
    STATUS => "readStatus",
    ADDR_1 := P#DB10.DBX0.0 BYTE 20,     // remote area
    RD_1   := "Local_DB".receiveBuf);    // local receive area
```

**Example: PUT in SCL**

```pascal
"PUT_DB"(
    REQ    := "trigWriteReq",
    ID     := W#16#0100,
    DONE   => "writeDone",
    ERROR  => "writeError",
    STATUS => "writeStatus",
    ADDR_1 := P#DB10.DBX20.0 BYTE 20,
    SD_1   := "Local_DB".sendBuf);
```

Instance DB names, parameter names, and the exact call syntax depend on the TIA Portal version and the instruction version.

#### BSEND / BRCV (Two-Sided, Block Transfer)

For larger, framed transfers up to 64 KB per job (limit varies by CPU family), both stations run matching blocks:

| Sender | Receiver |
| --- | --- |
| `BSEND` (REQ, R_ID, DONE, ERROR, STATUS, SD_1, LEN) | `BRCV` (EN_R, R_ID, NDR, ERROR, STATUS, RD_1, LEN) |

The `R_ID` on both sides must match. `BRCV` must be called continuously (typically every cycle) to acknowledge segments.

#### USEND / URCV

Unsynchronized send/receive: the sender does not wait for the receiver; data may be overwritten if not consumed in time. Suited for event or status messages.

### Establishing S7 Connections in TIA Portal

1. Open **Devices & networks → Network view → Connections**.
2. Select connection type **S7 connection**.
3. Drag from the local CPU to the partner CPU to create the connection.
4. Note the **Local ID** (used as the `ID` parameter of the instruction).
5. Enable **Active connection establishment** on the client side.
6. In the server CPU: Properties → Protection & Security → Connection mechanisms → enable **Permit access with PUT/GET**.
7. Compile both stations and download.

### Comparison: When to Use What

| Requirement | PROFINET IO | S7 Communication | Open User Comm (TCP/UDP) | OPC UA |
| --- | --- | --- | --- | --- |
| Cyclic field I/O | Yes | No | No | No |
| Deterministic timing | Yes (RT/IRT) | No | No | No |
| CPU-to-CPU data exchange | I-Device | PUT/GET, BSEND/BRCV | TSEND/TRCV | Client/Server |
| Third-party interoperability | Yes (standard) | Limited (proprietary) | Yes | Yes |
| Engineering access | DCP, SNMP | Yes (TIA Portal) | No | No |
| Symbolic access | No | Partly (S7comm-plus) | No | Yes |
| Built-in security | Limited | Firmware dependent | TLS optional | Yes (certificates) |

### Open User Communication (Context)

Vendor-neutral socket-style communication used alongside S7 communication:

| Instruction | Protocol |
| --- | --- |
| `TSEND_C` / `TRCV_C` | TCP, ISO-on-TCP, UDP with connection handling |
| `TCON` / `TDISCON` / `TSEND` / `TRCV` | Explicit connection management |
| `TUSEND` / `TURCV` | UDP |

**Example: TCP client with `TSEND_C`**

```pascal
"TSEND_C_DB"(
    REQ      := "sendTrig",
    CONT     := TRUE,                   // keep connection open
    LEN      := 32,
    CONNECT  := "TCP_Conn_Data",        // connection parameter DB
    DATA     := "Local_DB".txBuffer,
    DONE     => "sendDone",
    BUSY     => "sendBusy",
    ERROR    => "sendError",
    STATUS   => "sendStatus");
```

### Common Problems and Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Device BF LED flashing | Name mismatch or not assigned | Reassign PROFINET device name |
| Device drops intermittently | EMC, cable quality, watchdog too tight | Check cabling/shielding, increase watchdog factor |
| Duplicate IP or name | Cloned device or project mismatch | Reset device to factory, reassign |
| GET/PUT returns error status | PUT/GET not enabled, or optimized DB | Enable PUT/GET, set DB to non-optimized |
| Connection refused | Connection resources exhausted | Reduce concurrent HMI/PG sessions; review CPU limits |
| High cycle-time jitter | Excessive NRT traffic on the same network | Segment network, use QoS/VLAN, reduce broadcast load |
| Topology mismatch | Wrong port wiring vs. configuration | Correct cabling or update topology |

**Status decoding tip**: The `STATUS` output (WORD, hex) of communication instructions maps to documented error codes in the Siemens manuals (for example `16#8xxx` families). Consult the instruction-specific documentation for the exact meaning.

### Network Design Best Practices

- Separate the **IT/office network** from the **PROFINET control network**; use the CPU's second (or third) interface, or a dedicated switch/firewall.
- Use managed switches that support LLDP, SNMP, and (where required) IRT/MRP.
- Prefer topology-based device naming for easier device replacement.
- Keep line topology short where possible; use ring with MRP for availability.
- Limit broadcast domains; use VLANs and prioritization (IEEE 802.1Q).
- Document IP schema, device names, and connection IDs.
- Restrict port 102 exposure: block it at network boundaries.

### Summary

**Conclusion**

PROFINET provides deterministic, standardized real-time I/O and device management for distributed automation, while the S7 protocol provides Siemens-specific data access, engineering, and controller-to-controller block exchange. A well-designed Siemens system uses PROFINET IO for field I/O, S7 communication or OPC UA for inter-controller and supervisory data, and enforces network security through segmentation and access protection.

**Related Topics**

- PROFINET IRT and TSN in motion control
- MRP ring design and S2/R1 system redundancy
- I-Device and Shared Device configuration
- Open User Communication (TCP, UDP, TLS) in depth
- OPC UA server and client on S7-1500
- Modbus TCP on S7-1200/1500
- PROFIBUS DP integration via gateways (IE/PB Link)
- Web server and diagnostic access on Siemens CPUs
- Defense-in-depth and IEC 62443 for Siemens networks
- Protocol analysis with Wireshark (PN-RT, PN-DCP, S7comm)