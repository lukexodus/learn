## Process Data Objects and Mailbox Communication


EtherCAT provides two fundamentally different communication channels between the master (MainDevice) and each slave (SubDevice): a **cyclic process data channel** for deterministic, time-critical exchange of I/O values, and an **acyclic mailbox channel** for configuration, diagnostics, file transfer, and tunneled protocols. Process Data Objects (PDOs) define what travels over the cyclic channel; mailbox protocols such as CANopen over EtherCAT (CoE), File access over EtherCAT (FoE), Ethernet over EtherCAT (EoE), Servo drive profile over EtherCAT (SoE), and ADS over EtherCAT (AoE) define what travels over the acyclic channel. The normative definitions are in IEC 61158-5-12, IEC 61158-6-12, ETG.1000, ETG.1020, and ETG.5001 (Modular Device Profile); details should be verified against the current specifications and the relevant device documentation.

### Two-Channel Communication Model

**Key Points**

- **Process data** is exchanged cyclically using logical addressing (LRD/LWR/LRW datagrams), FMMUs, and buffered (3-buffer) SyncManagers. It has no handshake and always delivers the latest consistent values.
- **Mailbox data** is exchanged acyclically using physical addressing (FPRD/FPWR to the mailbox SyncManagers) and a handshake (1-buffer) mode. Each message is delivered exactly once and must be read before the next can be written.
- Both channels share the same physical network and the same frames, but they are configured on different SyncManagers.
- Mailbox traffic does not disturb the cycle time of process data because mailbox datagrams are added to the cyclic frames or sent in additional frames only when required.

| Aspect | Process Data | Mailbox |
| --- | --- | --- |
| Timing | Cyclic, deterministic | Acyclic, on demand |
| Addressing | Logical (FMMU-mapped) | Physical (station address) |
| SyncManager mode | 3-buffer (buffered) | 1-buffer (mailbox handshake) |
| Typical SyncManagers | SM2 (outputs), SM3 (inputs) | SM0 (write mailbox), SM1 (read mailbox) |
| Available in state | Safe-Op (inputs), Op (inputs and outputs) | Pre-Op, Safe-Op, Op (and Bootstrap for FoE) |
| Data loss behavior | Old values overwritten | No loss; blocked until read |
| Typical use | I/O values, control words, positions | Parameters, diagnostics, firmware, tunneled protocols |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" font-family="sans-serif" font-size="12">
<title>EtherCAT Process Data and Mailbox Channels (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-weight="bold">Process Data and Mailbox Channels (svg_diagram)</text>
<rect x="20" y="50" width="130" height="200" fill="#dbeafe" stroke="#1e40af" />
<text x="85" y="75" text-anchor="middle" font-weight="bold">Master</text>
<rect x="35" y="95" width="100" height="40" fill="#fef9c3" stroke="#854d0e" />
<text x="85" y="120" text-anchor="middle">Process Image</text>
<rect x="35" y="160" width="100" height="40" fill="#fce7f3" stroke="#9d174d" />
<text x="85" y="185" text-anchor="middle">Mailbox Handler</text>
<rect x="330" y="50" width="200" height="200" fill="#f0fdf4" stroke="#166534" />
<text x="430" y="70" text-anchor="middle" font-weight="bold">Slave ESC Memory</text>
<rect x="345" y="85" width="80" height="30" fill="#ede9fe" stroke="#5b21b6" />
<text x="385" y="105" text-anchor="middle">SM2 Outputs</text>
<rect x="435" y="85" width="80" height="30" fill="#ede9fe" stroke="#5b21b6" />
<text x="475" y="105" text-anchor="middle">SM3 Inputs</text>
<rect x="345" y="170" width="80" height="30" fill="#ffedd5" stroke="#9a3412" />
<text x="385" y="190" text-anchor="middle">SM0 MBox Out</text>
<rect x="435" y="170" width="80" height="30" fill="#ffedd5" stroke="#9a3412" />
<text x="475" y="190" text-anchor="middle">SM1 MBox In</text>
<rect x="600" y="50" width="140" height="200" fill="#fee2e2" stroke="#991b1b" />
<text x="670" y="75" text-anchor="middle" font-weight="bold">Slave Application</text>
<text x="670" y="110" text-anchor="middle">PDO handling</text>
<text x="670" y="190" text-anchor="middle">CoE / FoE / EoE</text>
<line x1="135" y1="115" x2="330" y2="100" stroke="#111" stroke-width="2" />
<text x="235" y="95" text-anchor="middle">Cyclic (LRW)</text>
<line x1="135" y1="180" x2="330" y2="185" stroke="#111" stroke-width="2" stroke-dasharray="6,4" />
<text x="235" y="215" text-anchor="middle">Acyclic (FPRD/FPWR)</text>
<line x1="530" y1="100" x2="600" y2="100" stroke="#111" stroke-width="2" />
<line x1="530" y1="185" x2="600" y2="185" stroke="#111" stroke-width="2" stroke-dasharray="6,4" />
</svg>

### Process Data Objects (PDOs)

#### Concept

A PDO is a mapped collection of application variables that are transmitted together in the cyclic process data. The terminology follows the CANopen convention from the slave's point of view:

- **RxPDO**: Received by the slave (master to slave). Carries outputs, setpoints, control words.
- **TxPDO**: Transmitted by the slave (slave to master). Carries inputs, actual values, status words.

PDOs do not carry any header or identifier on the wire. The layout of the process image is entirely determined by configuration: the master and the slave agree in advance on which objects appear at which bit offsets. This is why EtherCAT can reach very high payload efficiency.

#### Object Dictionary Ranges (CoE)

| Object range | Purpose |
| --- | --- |
| 0x1600-0x17FF | RxPDO mapping objects (one object per RxPDO) |
| 0x1A00-0x1BFF | TxPDO mapping objects (one object per TxPDO) |
| 0x1C00 | SyncManager communication type |
| 0x1C10-0x1C13 | SyncManager PDO assignment (SM0 to SM3; 0x1C12 = SM2, 0x1C13 = SM3) |
| 0x1C32 | SM output parameter (synchronization mode, cycle time, shift time) |
| 0x1C33 | SM input parameter |
| 0x6000-0x9FFF | Device profile objects (for example, CiA 402 uses 0x6040 controlword, 0x6041 statusword) |
| 0xF000-0xFFFF | Modular device profile objects (ETG.5001) |

#### PDO Mapping Object Structure

A PDO mapping object (for example, 0x1600) has:

- **Subindex 0**: Number of mapped entries.
- **Subindex 1..n**: One 32-bit mapping entry each.

Each mapping entry has the following layout:

| Bits | Field |
| --- | --- |
| 31-16 | Object index in the object dictionary |
| 15-8 | Object subindex |
| 7-0 | Bit length of the mapped entry |

$$Entry = (Index \ll 16) \;|\; (SubIndex \ll 8) \;|\; BitLength$$

**Example**: mapping the CiA 402 Controlword (0x6040, subindex 0, 16 bits):

$$Entry = (0x6040 \ll 16) \;|\; (0x00 \ll 8) \;|\; 0x10 = \texttt{0x60400010}$$

#### PDO Assignment to SyncManagers

The assignment objects 0x1C12 (outputs, SM2) and 0x1C13 (inputs, SM3) list which PDO mapping objects are active:

- **Subindex 0**: Number of assigned PDOs.
- **Subindex 1..n**: 16-bit index of each assigned PDO (for example, 0x1600).

The total process image of a SyncManager is the concatenation of all assigned PDOs in the order given.

**Example: drive PDO configuration**

```text
# RxPDO 0x1600 (master to slave)
0x1600:0 = 0                  # disable mapping while editing
0x1600:1 = 0x60400010         # Controlword, 16 bit
0x1600:2 = 0x607A0020         # Target position, 32 bit
0x1600:3 = 0x60FF0020         # Target velocity, 32 bit
0x1600:0 = 3                  # enable 3 entries

# TxPDO 0x1A00 (slave to master)
0x1A00:0 = 0
0x1A00:1 = 0x60410010         # Statusword, 16 bit
0x1A00:2 = 0x60640020         # Actual position, 32 bit
0x1A00:3 = 0x606C0020         # Actual velocity, 32 bit
0x1A00:0 = 3

# SyncManager assignment
0x1C12:0 = 0
0x1C12:1 = 0x1600
0x1C12:0 = 1                  # SM2 carries RxPDO 0x1600
0x1C13:0 = 0
0x1C13:1 = 0x1A00
0x1C13:0 = 1                  # SM3 carries TxPDO 0x1A00
```

Resulting process image sizes:

$$L_{out} = 16 + 32 + 32 = 80\ \text{bits} = 10\ \text{bytes}, \qquad L_{in} = 16 + 32 + 32 = 80\ \text{bits} = 10\ \text{bytes}$$

**Key Points**

- The mapping must be written in the correct order: set subindex 0 to 0, modify the entries, then restore subindex 0 to the entry count. Many devices reject changes while subindex 0 is non-zero.
- PDO mapping and assignment can only be changed in **Pre-Op**. Whether a PDO is fixed, selectable, or freely mappable is device-specific and described in the ESI file.
- PDOs are only valid for slaves that support CoE. Simple slaves without a mailbox use a fixed process data layout defined by the SII EEPROM and ESI.

#### Fixed, Selectable, and Variable PDOs

| Type | Description |
| --- | --- |
| Fixed PDO | Mapping cannot be changed; only the PDO's presence may be fixed by the device |
| Selectable (assignable) PDOs | The master picks from a list of predefined PDOs by writing 0x1C12/0x1C13 |
| Variable (dynamic) mapping | The master edits the entries inside a PDO mapping object |

The ESI file lists each PDO with flags such as `Fixed`, `Mandatory`, and `Sm`, allowing configuration tools to build valid mappings offline.

#### From PDO Mapping to the Process Image

During the Pre-Op to Safe-Op transition, the master:

1. Reads or writes the PDO mapping and assignment objects (via CoE) or takes them from the ESI.
2. Computes the length of the SM2 and SM3 buffers.
3. Configures SM2 and SM3 (physical start address, length, mode, direction).
4. Configures FMMUs so that the slave's SM memory is mapped into the master's **logical address space**.
5. Builds the master's process image, in which each slave's inputs and outputs occupy defined offsets.

$$Addr_{logical} = Base_{FMMU} + (Addr_{physical} - Start_{phys})$$

Because the FMMU works at bit granularity, several slaves with sub-byte data (for example, 2-bit digital terminals) can share bytes of the logical process image.

#### Cyclic Exchange

Each cycle the master transmits an LRW (or separate LRD and LWR) datagram covering the logical window of the process image. As the frame passes each slave:

- The ESC writes the master's output data from the datagram into its SM2 buffer (via the FMMU).
- The ESC reads the slave's input data from its SM3 buffer and inserts it into the datagram.
- The working counter is incremented (+1 for read, +2 for write, +3 for both).

The slave application reads SM2 and writes SM3 through the PDI, independently of the network timing, unless a synchronous mode (DC SYNC0 or SM event) ties them together.

$$WKC_{expected} = N_{in} \cdot 1 + N_{out} \cdot 2 + N_{in/out} \cdot 3$$

#### Synchronization Modes

Object 0x1C32 (outputs) and 0x1C33 (inputs) configure how the slave application is triggered:

| Mode | Description |
| --- | --- |
| **Free Run** | The slave application runs on its own local cycle; PDOs are read and written whenever the application executes |
| **SM-synchronous** | The application is triggered by the SyncManager event (arrival of new output data) |
| **DC SYNC0-synchronous** | The application is triggered by the Distributed Clocks SYNC0 pulse, giving jitter well below the network cycle jitter |
| **DC SYNC1 / shifted** | Adds a defined shift between SYNC0 and SYNC1 to separate input latch and output update |

Which modes a device supports is specified in 0x1C32:4 and 0x1C33:4 (supported modes bitmask). [Unverified: exact bit assignments should be confirmed in ETG.1000.6 and the device manual.]

### SyncManager Buffer Modes

| Mode | Used for | Behavior |
| --- | --- | --- |
| **3-buffer** | Process data | Writer and reader operate independently on separate buffers; the reader always gets the newest completely written data; older data may be overwritten without notice |
| **1-buffer (mailbox)** | Mailbox | One buffer with full/empty state; a write is only accepted when empty; a read empties it; access with the wrong direction or while full is rejected |

For mailbox SyncManagers, the ESC sets the mailbox status (full/empty) bit that the master polls or that generates an interrupt.

### Mailbox Communication

#### Mailbox Architecture

The mailbox provides a reliable, handshaked request/response channel. It uses two SyncManagers:

- **SM0**: Mailbox out (master writes, slave reads).
- **SM1**: Mailbox in (slave writes, master reads).

The SM addresses and sizes are initially defined by the SII EEPROM (standard mailbox configuration) and set by the master in the Init state. Mailbox size is typically between 128 and 1024 bytes, though it is device-specific.

#### Mailbox Header

Every mailbox message begins with a 6-byte header:

| Field | Size | Description |
| --- | --- | --- |
| Length | 2 bytes | Length of the mailbox data that follows the header |
| Address | 2 bytes | Station address of the originator (used for gateway/forwarding scenarios; 0 for direct master-slave) |
| Channel | 6 bits | Channel identifier (reserved for gateway use) |
| Priority | 2 bits | Priority 0 (lowest) to 3 (highest); rarely used |
| Type | 4 bits | Protocol type: 0x01 AoE, 0x02 EoE, 0x03 CoE, 0x04 FoE, 0x05 SoE, 0x0F VoE (vendor) |
| Cnt | 3 bits | Sequence counter (1 to 7; 0 is reserved) used to detect duplicates and enable retransmission |
| Reserved | 1 bit | Reserved |

The **Cnt** field lets the slave detect a repeated request (for example, after a lost response) and resend the previous answer rather than execute the command a second time. [Unverified: exact retransmission rules can differ between stack versions; verify in ETG.1000.6.]

#### Mailbox Transport Sequence

1. **Master writes** the request into SM0. The write must cover the entire mailbox buffer (or at least the first and last byte) so that the SyncManager registers the buffer as written.
2. The ESC sets SM0 status to full and raises an event to the slave application (interrupt or polling).
3. The slave application **reads** the request from SM0 (which empties it), processes it, and **writes** the response into SM1.
4. The ESC sets SM1 to full.
5. The master **detects** the response by polling the SM1 status (via FPRD of the SM status register, or by evaluating the mailbox bit in the working counter or IRQ field of cyclic datagrams) and **reads** SM1.

```mermaid
sequenceDiagram
    participant M as Master
    participant E as Slave ESC
    participant A as Slave Application
    M->>E: FPWR to SM0 (request)
    E->>A: SM0 full event
    A->>E: Read SM0, process request
    A->>E: Write response to SM1
    M->>E: FPRD SM1 status (poll)
    E-->>M: SM1 full
    M->>E: FPRD SM1 (read response)
```

#### Mailbox Status Detection

The master can detect a pending mailbox response in several ways:

| Method | Description |
| --- | --- |
| Polling SM1 status | Periodic FPRD of the SM1 status register; simple, adds datagram overhead |
| Cyclic datagram check | An FPRD datagram in each cycle reads the SM1 status; the master reacts as soon as it is full |
| Logical mailbox status via FMMU | An FMMU maps the SM1 "mailbox full" bit into the cyclic process image, so no extra datagram is needed; supported by many ESCs and stacks |
| IRQ field / AL Event | The event request summary is ORed into the datagram IRQ field so the master notices events cheaply |

The FMMU-based method is generally the most efficient because it costs a single bit in the cyclic process data.

#### Mailbox Repeat Service

If a response was lost (for example, corrupted frame), the master can request retransmission by toggling the **Repeat** bit in the SM1 control register (and the slave then resends its last response). The slave acknowledges by toggling the corresponding Repeat Ack bit. [Inference: exact register bit positions and handshake timing follow the SyncManager register definitions and should be verified against the ESC data sheet.]

### CoE: CANopen over EtherCAT

CoE is the most widely used mailbox protocol. It exposes the slave's **object dictionary** (OD) using SDO services.

#### CoE Service Types

| Service | Code | Purpose |
| --- | --- | --- |
| Emergency | 0x01 | Slave-initiated fault notification |
| SDO Request | 0x02 | Master-initiated SDO command |
| SDO Response | 0x03 | Slave reply to an SDO request |
| TxPDO | 0x04 | Transmit PDO over mailbox (rarely used) |
| RxPDO | 0x05 | Receive PDO over mailbox (rarely used) |
| TxPDO remote request | 0x06 | Rarely used |
| RxPDO remote request | 0x07 | Rarely used |
| SDO Information | 0x08 | Object dictionary discovery (list objects, get descriptions) |

The 2-byte CoE header carries the service code in its upper bits (bits 12-15). PDO-over-mailbox services exist for compatibility but are seldom used because cyclic PDOs are transported in the process data channel.

#### SDO Transfer Types

| Type | Use | Description |
| --- | --- | --- |
| **Expedited** | Objects up to 4 bytes | Data is placed directly in the command; a single request/response pair |
| **Normal (segmented)** | Larger objects | Initiate request, then repeated segment requests with toggle bit |
| **Complete Access** | Whole object with all subindices | A single transfer reads or writes every subindex of an object; efficient for PDO mapping objects (0x1600, 0x1C12) |

**SDO command byte (initiate download, expedited)**

| Bits | Field |
| --- | --- |
| 7-5 | Command specifier (1 = initiate download request) |
| 4 | Reserved |
| 3-2 | n: number of bytes in the 4-byte data field that do **not** contain data |
| 1 | e: expedited transfer |
| 0 | s: size indicated |

**Example**: write a 2-byte value (0x0006) to Controlword 0x6040:0 as an expedited SDO download.

$$Command = (1 \ll 5) \;|\; (n \ll 2) \;|\; (1 \ll 1) \;|\; 1, \quad n = 4 - 2 = 2$$



$$Command = 0x20 \;|\; 0x08 \;|\; 0x02 \;|\; 0x01 = 0x2B$$

```text
Mailbox header : length=10, address=0x0000, type=CoE (0x03), cnt=1
CoE header     : service = SDO Request (0x02)
SDO command    : 0x2B
Index          : 0x6040 (little-endian: 40 60)
Subindex       : 0x00
Data           : 06 00 00 00
```

#### SDO Abort Codes (Selected)

If a request fails, the slave returns an SDO Abort with a 32-bit code.

| Abort code | Meaning |
| --- | --- |
| 0x05030000 | Toggle bit not alternated |
| 0x05040001 | Command specifier invalid or unknown |
| 0x06010000 | Unsupported access to an object |
| 0x06010001 | Attempt to read a write-only object |
| 0x06010002 | Attempt to write a read-only object |
| 0x06020000 | Object does not exist in the dictionary |
| 0x06040041 | Object cannot be mapped to the PDO |
| 0x06040042 | Number and length of mapped objects exceed PDO length |
| 0x06060000 | Access failed due to a hardware error |
| 0x06070010 | Data type mismatch, length of service parameter does not match |
| 0x06090011 | Subindex does not exist |
| 0x06090030 | Value range of parameter exceeded (write access) |
| 0x08000020 | Data cannot be transferred or stored to the application |
| 0x08000022 | Data cannot be transferred due to present device state |

#### SDO Information Service

The SDO Information service lets a configuration tool or master **discover** a slave's object dictionary without an ESI file: it can list all objects (by category), and fetch each object's description (data type, access rights, PDO-mappable flag) and entry descriptions.

#### CoE Emergency

A slave can send an Emergency message through SM1 when it detects a fault. The message contains a 16-bit error code, an error register byte, and 5 bytes of manufacturer-specific data. Masters typically log emergencies or route them to the application.

#### Startup Commands

During the Pre-Op stage, the master executes a list of **CoE startup commands** taken from the ENI or from its own configuration: SDO downloads for parameters (for example, operation mode, motion limits, filter settings), PDO mapping, and DC cycle time. Commands can be attached to a specific state transition (such as PS, "Pre-Op to Safe-Op").

### FoE: File Access over EtherCAT

FoE is a lightweight protocol modeled on TFTP, used mainly for firmware updates and file transfer.

| Opcode | Name | Purpose |
| --- | --- | --- |
| 1 | Read Request (RRQ) | Master reads a file from the slave |
| 2 | Write Request (WRQ) | Master writes a file to the slave |
| 3 | Data (DATA) | Data packet with packet number |
| 4 | Acknowledge (ACK) | Acknowledges a packet number |
| 5 | Error (ERR) | Error code and text |
| 6 | Busy (BUSY) | Slave needs more time |

The typical firmware update sequence is: master requests **Bootstrap** state (IB), sends a WRQ with the file name and optional password, streams DATA packets with ACKs, then requests Init (BI) to restart the device with the new firmware. Whether FoE is available in Pre-Op, Safe-Op, or only in Bootstrap depends on the device.

### EoE: Ethernet over EtherCAT

EoE tunnels standard Ethernet frames through the mailbox, allowing devices such as web servers, embedded PCs, or diagnostic tools behind an EtherCAT slave to use TCP/IP without a second physical network.

- Ethernet frames are fragmented into mailbox-sized fragments and reassembled on the receiving side.
- The master (or a virtual switch in the master) forwards frames between the EtherCAT network and an external Ethernet interface.
- EoE also defines services for setting the virtual MAC and IP parameters of a slave port.

Because EoE traffic is carried in the acyclic mailbox channel, throughput is limited and not deterministic. It should not be used for real-time data. [Inference: throughput depends on the mailbox size, master scheduling of mailbox polling, and the cycle time.]

### SoE, AoE, and VoE

| Protocol | Description |
| --- | --- |
| **SoE** | Maps the IEC 61800-7 (SERCOS) servo profile onto the mailbox: IDN read/write, IDN lists, and procedure commands. Cyclic data is still exchanged via PDOs (AT and MDT telegram content mapped to process data). |
| **AoE** | Tunnels the Beckhoff ADS protocol through the mailbox, allowing symbol and data access using AMS NetIDs and ports. |
| **VoE** | Vendor-specific container; the payload format is defined by the device manufacturer. |

### Slave Configuration Files

| File | Role |
| --- | --- |
| **SII EEPROM** | Non-volatile data on the slave: identity, mailbox defaults, standard SM/FMMU configuration, and (for simple slaves) fixed PDO layout |
| **ESI (EtherCAT Slave Information)** | XML file per device type: lists PDOs, entries, SM settings, mailbox protocols, DC modes, and startup commands |
| **ENI (EtherCAT Network Information)** | XML file per network: all slaves in order with their configured mailbox and PDO settings, startup commands, and process image layout for the master |

### Master-Side Code Example

The following SOEM-style sketch reads and writes SDOs and shows how a PDO mapping could be configured through Complete Access. API names and behavior vary by SOEM version.

```c
#include "ethercat.h"

/* Expedited SDO write of the CiA 402 Modes of Operation (0x6060:0) */
int set_mode_of_operation(uint16 slave, int8 mode)
{
    int wkc = ec_SDOwrite(slave, 0x6060, 0x00, FALSE,
                          sizeof(mode), &mode, EC_TIMEOUTRXM);
    return wkc;     /* 1 means the mailbox transaction completed */
}

/* Read the number of assigned RxPDOs of SM2 */
int read_sm2_assignment(uint16 slave, uint8 *count)
{
    int size = sizeof(*count);
    return ec_SDOread(slave, 0x1C12, 0x00, FALSE, &size, count, EC_TIMEOUTRXM);
}

/* Reconfigure PDO mapping in Pre-Op (blocking, illustrative) */
int configure_rxpdo(uint16 slave)
{
    uint8  zero = 0, three = 3;
    uint32 entries[3] = { 0x60400010, 0x607A0020, 0x60FF0020 };
    uint16 pdo_idx = 0x1600;
    uint8  one = 1;

    ec_SDOwrite(slave, 0x1C12, 0x00, FALSE, 1, &zero, EC_TIMEOUTRXM);
    ec_SDOwrite(slave, 0x1600, 0x00, FALSE, 1, &zero, EC_TIMEOUTRXM);
    for (int i = 0; i < 3; i++)
        ec_SDOwrite(slave, 0x1600, (uint8)(i + 1), FALSE, 4,
                    &entries[i], EC_TIMEOUTRXM);
    ec_SDOwrite(slave, 0x1600, 0x00, FALSE, 1, &three, EC_TIMEOUTRXM);
    ec_SDOwrite(slave, 0x1C12, 0x01, FALSE, 2, &pdo_idx, EC_TIMEOUTRXM);
    ec_SDOwrite(slave, 0x1C12, 0x00, FALSE, 1, &one, EC_TIMEOUTRXM);
    return 0;
}
```

**Output** (illustrative)

```text
Slave 1: SDO write 0x6060:0 = 8 (Cyclic Synchronous Position) -> wkc=1
Slave 1: RxPDO 0x1600 remapped, SM2 length = 10 bytes
```

### Diagnostics and Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| Mailbox never answers | Wrong SM0/SM1 address or size; slave still in Init | Read SM0/SM1 registers (0x0800 area) and AL Status |
| SDO abort 0x06020000 | Object does not exist in this device or revision | Compare with ESI and the SDO Information listing |
| SDO abort 0x06040041/42 | Invalid mapping or length overflow | Verify entry bit lengths and total PDO size |
| Mailbox timeouts under load | Master not polling SM1 often enough; large transfers | Use FMMU-based mailbox status; lengthen timeout |
| Process data wrong offset | Mapping or assignment changed after master built its image | Reread 0x1C12/0x1C13 and rebuild the image |
| WKC too low in Safe-Op/Op | SM2/SM3 or FMMU not enabled, invalid mapping | Check AL Status Code (0x0017, 0x0024, 0x0025) |
| Slave drops from Op | SM watchdog expiry | Check watchdog time (0x0420) against master cycle |

Wireshark's EtherCAT dissector decodes mailbox headers, CoE services, and SDO commands (filters such as `ecat_mailbox` and `canopen`), which makes it a convenient tool to follow a failing SDO transaction.

### Design Considerations

**Key Points**

- Keep process data lean: map only the objects the application actually needs each cycle. Move rarely used values to acyclic SDO access.
- Use **Complete Access** for large or multi-entry objects such as PDO mapping and assignment to reduce the number of mailbox round trips.
- Size the mailbox for the largest expected transfer, but remember that larger mailboxes consume ESC memory and increase per-message latency.
- Prefer FMMU-based mailbox status detection to avoid extra polling datagrams.
- Do not use EoE, FoE, or SDO for anything that requires deterministic timing.
- Apply PDO changes only in Pre-Op and let the master rebuild its process image afterward.
- Consider process data alignment: aligning multi-byte entries to byte boundaries simplifies PLC and driver access.
- Behavior such as mailbox size limits, supported services, SDO timeouts, and PDO flexibility varies by device; always consult the ESI file and device manual.

### Common Pitfalls

- **Editing PDO mapping with subindex 0 non-zero**: The device rejects the write.
- **Mismatch between ESI and firmware revision**: The master computes the wrong process image length, causing SM configuration errors.
- **Writing a partial mailbox buffer**: The SyncManager does not register the buffer as written, and the slave never sees the request.
- **Ignoring the mailbox counter**: Reusing the same Cnt value on a new request makes the slave treat it as a repeat and return the old response.
- **Blocking the cyclic task on SDO transfers**: Long mailbox operations inside the real-time thread cause missed cycles; run acyclic traffic in a lower-priority thread.
- **Assuming SDO Info exists**: Not every slave implements SDO Information, so tools may need an ESI file.
- **Confusing RxPDO and TxPDO direction**: Both terms are from the slave's perspective, opposite to the master's view.

### Conclusion

EtherCAT separates deterministic, header-free cyclic process data from flexible, handshaked acyclic mailbox communication. PDOs, defined through CoE mapping and assignment objects and realized by SyncManagers and FMMUs, deliver I/O values with minimal overhead, while mailbox protocols (CoE, FoE, EoE, SoE, AoE, VoE) provide configuration, diagnostics, firmware update, and protocol tunneling over the same physical network. A robust implementation configures PDOs only in Pre-Op, keeps the process image compact, uses Complete Access and efficient mailbox status detection, and isolates acyclic traffic from the real-time cycle.

**Related Topics**

- FMMU and SyncManager Register Configuration
- CANopen over EtherCAT (CoE) Object Dictionary Structure
- CiA 402 Drive Profile over EtherCAT
- ESI and ENI File Structure
- Distributed Clocks and SM Synchronization Modes (0x1C32 / 0x1C33)
- Firmware Update with FoE
- Ethernet over EtherCAT (EoE) Virtual Switch Configuration
- Modular Device Profile (ETG.5001)
- Safety over EtherCAT (FSoE) Black Channel Data
- Wireshark Analysis of Mailbox Traffic