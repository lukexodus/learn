## CoE, FoE, EoE, SoE, and AoE Mailbox Protocols


EtherCAT's acyclic communication channel is the **mailbox**, a handshaked request/response mechanism between the master (MainDevice) and each slave (SubDevice). The mailbox carries a small header that identifies which application-layer protocol the payload belongs to. Five protocols are widely used: **CoE** (CANopen over EtherCAT), **FoE** (File access over EtherCAT), **EoE** (Ethernet over EtherCAT), **SoE** (Servo drive profile over EtherCAT), and **AoE** (ADS over EtherCAT). A sixth container, **VoE** (Vendor-specific over EtherCAT), allows proprietary protocols. The normative definitions are in IEC 61158-5-12 and 61158-6-12, ETG.1000, and the protocol-specific ETG documents (for example ETG.1020 for protocol enhancements, ETG.1000.6 for application layer protocols). Details below should be verified against the current specifications and the device documentation.

### Mailbox Foundation Refresher

The mailbox uses two SyncManagers in 1-buffer (handshake) mode: **SM0** (mailbox out, master writes, slave reads) and **SM1** (mailbox in, slave writes, master reads). A message is delivered exactly once, and a new message cannot be written until the previous one has been read. Mailbox traffic is available from the Pre-Operational state upward (and in Bootstrap for FoE on devices that support it).

**Key Points**

- Every mailbox message begins with a **6-byte mailbox header**, followed by a protocol-specific header and payload.
- The **Type** field of the mailbox header selects the protocol.
- The **Cnt** field (1 to 7) is a sequence counter that allows the slave to detect a repeated request and resend its previous response instead of executing the command twice.
- Mailbox traffic is **acyclic and non-deterministic** in timing; it must not be used for time-critical data.

| Mailbox header field | Size | Description |
| --- | --- | --- |
| Length | 2 bytes | Length of the data after the header |
| Address | 2 bytes | Originator station address (0 for direct master-slave communication) |
| Channel | 6 bits | Reserved for gateway use |
| Priority | 2 bits | 0 (lowest) to 3 (highest); rarely used |
| Type | 4 bits | Protocol selector (table below) |
| Cnt | 3 bits | Sequence counter, values 1 to 7 |
| Reserved | 1 bit | Set to 0 |

| Type value | Protocol |
| --- | --- |
| 0x00 | Error (mailbox error response) |
| 0x01 | AoE |
| 0x02 | EoE |
| 0x03 | CoE |
| 0x04 | FoE |
| 0x05 | SoE |
| 0x0F | VoE |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" font-family="sans-serif" font-size="12">
<title>Mailbox Protocol Multiplexing (svg_diagram)</title>
<text x="380" y="20" text-anchor="middle" font-weight="bold">Mailbox Protocol Multiplexing (svg_diagram)</text>
<rect x="20" y="60" width="120" height="150" fill="#dbeafe" stroke="#1e40af" />
<text x="80" y="90" text-anchor="middle" font-weight="bold">Master</text>
<text x="80" y="120" text-anchor="middle">Mailbox</text>
<text x="80" y="136" text-anchor="middle">handler</text>
<rect x="200" y="60" width="150" height="150" fill="#fef9c3" stroke="#854d0e" />
<text x="275" y="85" text-anchor="middle" font-weight="bold">ESC Mailbox</text>
<text x="275" y="115" text-anchor="middle">SM0 (out)</text>
<text x="275" y="140" text-anchor="middle">SM1 (in)</text>
<text x="275" y="175" text-anchor="middle">Header: Type field</text>
<line x1="140" y1="135" x2="200" y2="135" stroke="#111" stroke-width="2" />
<line x1="350" y1="135" x2="410" y2="135" stroke="#111" stroke-width="2" />
<rect x="410" y="45" width="140" height="30" fill="#dcfce7" stroke="#166534" />
<text x="480" y="65" text-anchor="middle">CoE (Type 0x03)</text>
<rect x="410" y="80" width="140" height="30" fill="#fce7f3" stroke="#9d174d" />
<text x="480" y="100" text-anchor="middle">FoE (Type 0x04)</text>
<rect x="410" y="115" width="140" height="30" fill="#ede9fe" stroke="#5b21b6" />
<text x="480" y="135" text-anchor="middle">EoE (Type 0x02)</text>
<rect x="410" y="150" width="140" height="30" fill="#ffedd5" stroke="#9a3412" />
<text x="480" y="170" text-anchor="middle">SoE (Type 0x05)</text>
<rect x="410" y="185" width="140" height="30" fill="#fee2e2" stroke="#991b1b" />
<text x="480" y="205" text-anchor="middle">AoE (Type 0x01)</text>
<text x="380" y="250" text-anchor="middle" fill="#444">One mailbox channel, multiple protocols selected per message by the Type field</text>
</svg>

### CoE: CANopen over EtherCAT

#### Purpose

CoE exposes the slave's **object dictionary (OD)**, the CANopen data model of indexed objects with subindices. It is the most widely used mailbox protocol and is the basis for configuration, PDO mapping, diagnostics, and device profiles such as CiA 402 (drives), CiA 401 (I/O), and ETG.5001 (modular devices).

#### CoE Header and Services

The 2-byte CoE header carries the service code in bits 12 to 15.

| Service | Code | Purpose |
| --- | --- | --- |
| Emergency | 0x01 | Slave-initiated fault notification |
| SDO Request | 0x02 | Master-initiated object access |
| SDO Response | 0x03 | Slave reply |
| TxPDO | 0x04 | PDO transmitted over the mailbox (rarely used) |
| RxPDO | 0x05 | PDO received over the mailbox (rarely used) |
| TxPDO remote request | 0x06 | Rarely used |
| RxPDO remote request | 0x07 | Rarely used |
| SDO Information | 0x08 | Object dictionary discovery |

#### SDO Transfer Types

| Type | Use | Description |
| --- | --- | --- |
| **Expedited** | Objects up to 4 bytes | Data carried in the initiate command; one request and one response |
| **Normal (segmented)** | Objects larger than 4 bytes | Initiate exchange, then segment exchanges with an alternating toggle bit |
| **Complete Access** | All subindices of an object at once | Reads or writes the whole object in a single transfer, efficient for PDO mapping and assignment objects |

For the initiate download request, the command byte is:

$$Cmd = (ccs \ll 5) \;|\; (n \ll 2) \;|\; (e \ll 1) \;|\; s$$

with $ccs = 1$ (initiate download request), $n$ the number of unused bytes in the 4-byte data field, $e = 1$ for expedited, and $s = 1$ when the size is indicated.

**Example**: write the 16-bit value 0x0006 to Controlword 0x6040:0.

$$n = 4 - 2 = 2, \qquad Cmd = 0x20 \;|\; 0x08 \;|\; 0x02 \;|\; 0x01 = 0x2B$$

```text
Mailbox header : length=10, address=0x0000, type=0x03 (CoE), cnt=1
CoE header     : service = 0x02 (SDO Request)
SDO command    : 0x2B
Index          : 40 60      (0x6040, little-endian)
Subindex       : 00
Data           : 06 00 00 00
```

The slave answers with an SDO Response whose command byte is `0x60` (download response, $scs = 3$). On failure it returns an **SDO Abort** (command byte `0x80`) followed by a 32-bit abort code.

#### Selected SDO Abort Codes

| Abort code | Meaning |
| --- | --- |
| 0x05030000 | Toggle bit not alternated |
| 0x05040001 | Command specifier invalid or unknown |
| 0x06010000 | Unsupported access to an object |
| 0x06010001 | Attempt to read a write-only object |
| 0x06010002 | Attempt to write a read-only object |
| 0x06020000 | Object does not exist |
| 0x06040041 | Object cannot be mapped to the PDO |
| 0x06040042 | Mapped objects exceed PDO length |
| 0x06070010 | Data type or length mismatch |
| 0x06090011 | Subindex does not exist |
| 0x06090030 | Value range exceeded |
| 0x08000022 | Data cannot be transferred due to present device state |

#### SDO Information Service

SDO Information lets a tool **discover** the object dictionary at runtime: get the object list (by category), fetch an object description (data type, code, name), and fetch an entry description (access, PDO mappability, bit length). It is optional; the ESI flag `SdoInfo` states whether a device supports it.

#### Key CoE Objects

| Object | Purpose |
| --- | --- |
| 0x1000 | Device type |
| 0x1008 to 0x100A | Device name, hardware version, software version |
| 0x1018 | Identity (vendor ID, product code, revision, serial) |
| 0x1600 to 0x17FF / 0x1A00 to 0x1BFF | RxPDO / TxPDO mapping |
| 0x1C00 | SyncManager communication type |
| 0x1C10 to 0x1C13 | SyncManager PDO assignment |
| 0x1C32 / 0x1C33 | SyncManager output / input synchronization parameters |
| 0x6000 to 0x9FFF | Device profile objects |
| 0xF000 to 0xFFFF | Modular device profile objects |

#### Emergency Messages

A slave sends an Emergency through SM1 when it detects a fault. The payload is a 16-bit error code, an 8-bit error register, and 5 bytes of manufacturer-specific data. The master typically logs the message or forwards it to the application.

### FoE: File Access over EtherCAT

#### Purpose

FoE is a lightweight, TFTP-like protocol for transferring files, most commonly **firmware updates**, but also configuration files, logs, or parameter sets.

#### FoE Opcodes

| Opcode | Name | Purpose |
| --- | --- | --- |
| 1 | Read Request (RRQ) | Master requests a file from the slave |
| 2 | Write Request (WRQ) | Master sends a file to the slave |
| 3 | Data (DATA) | Data packet with packet number |
| 4 | Acknowledge (ACK) | Acknowledges a packet number |
| 5 | Error (ERR) | Error code and text |
| 6 | Busy (BUSY) | Slave needs more time; carries progress information |

The request carries a 32-bit **password** field and the file name. Data packets are numbered starting at 1, and each DATA packet except the last fills the mailbox to its maximum payload; a shorter packet signals the end of the file.

```mermaid
sequenceDiagram
    participant M as Master
    participant S as Slave
    M->>S: WRQ (file name, password)
    S-->>M: ACK (packet 0)
    M->>S: DATA (packet 1)
    S-->>M: ACK (packet 1)
    M->>S: DATA (packet 2)
    S-->>M: ACK (packet 2)
    M->>S: DATA (last, shorter packet)
    S-->>M: ACK (last packet)
    Note over S: Slave stores file, may reboot
```

**Typical firmware update sequence**

1. The master requests **Bootstrap** (Init to Bootstrap, IB). Some devices allow FoE in Pre-Op as well.
2. The master sends a WRQ with the firmware file name and password.
3. The master streams DATA packets and waits for ACKs; the slave may answer BUSY while it writes flash.
4. After the last ACK, the master requests Init (Bootstrap to Init, BI), and the device restarts with the new firmware.

$$N_{packets} = \left\lceil \frac{S_{file}}{S_{mbx} - H} \right\rceil$$

where $S_{file}$ is the file size, $S_{mbx}$ the mailbox size, and $H$ the combined mailbox and FoE header overhead. With a 128-byte mailbox and roughly 12 bytes of header overhead, a 1 MB file needs on the order of 9,000 packets, which explains why larger mailboxes speed up updates [Inference: exact overhead depends on the header sizes in use].

### EoE: Ethernet over EtherCAT

#### Purpose

EoE **tunnels standard Ethernet frames** through the mailbox. It lets an EtherCAT slave host IP-based services (a web server, an embedded configuration interface, a diagnostic port) without a second physical network, and it allows a master to reach those services through the same cable.

#### Mechanism

- An Ethernet frame is **fragmented** into mailbox-sized pieces. Each EoE data fragment carries a header with the frame number, fragment number, offset, and a "last fragment" flag.
- The receiver **reassembles** the fragments into the original frame and delivers it to its IP stack.
- The master typically contains a **virtual switch**: it forwards frames between the EtherCAT slaves' virtual ports and an external Ethernet interface or the master's own IP stack.

#### EoE Service Types

| Service | Purpose |
| --- | --- |
| EoE Fragment Data | Carries a piece of an Ethernet frame |
| Set IP Parameter Request/Response | Configures the slave's virtual MAC, IP address, subnet mask, gateway, DNS |
| Get IP Parameter Request/Response | Reads the current IP settings |
| Set Address Filter Request/Response | Configures MAC address filters and broadcast handling |
| Get Address Filter Request/Response | Reads the filter settings |

**Example IP configuration** (conceptual)

```text
Slave 3 virtual port: MAC 02:00:00:00:00:03  IP 192.168.10.13/24  GW 192.168.10.1
```

**Key Points**

- EoE traffic shares the mailbox with all other protocols and is limited by mailbox size and by how often the master services the mailbox.
- Throughput is low compared to a dedicated Ethernet link, and latency is not deterministic. Use EoE for configuration and diagnostics, not for real-time data.
- A slow or busy EoE flow can delay other mailbox protocols on the same slave, for example CoE SDO traffic.

### SoE: Servo Drive Profile over EtherCAT

#### Purpose

SoE maps the **IEC 61800-7-204 (SERCOS) servo drive profile** onto EtherCAT. It lets drives that implement the SERCOS parameter model be used on EtherCAT with familiar **IDN** (Identification Number) parameters.

#### SoE Concepts

| Concept | Description |
| --- | --- |
| **IDN** | 16-bit parameter identifier; standard IDNs start at S-0-0000 and manufacturer IDNs at P-0-0000 |
| **Element** | An IDN has up to seven elements (data state, name, attribute, unit, minimum, maximum, operation data) |
| **Drive number** | Selects one of several drives behind a single slave |
| **AT / MDT** | SERCOS telegrams: Drive Telegram (AT, drive to master) and Master Data Telegram (MDT, master to drive); their content is mapped into EtherCAT **process data** |

#### SoE Services

| Service | Purpose |
| --- | --- |
| ReadReq / ReadRes | Read an IDN element |
| WriteReq / WriteRes | Write an IDN element |
| Notification | Slave-initiated message |
| Emergency | Fault report |

Long values (lists) use a **fragments left** field to transfer data in several mailbox messages. Procedure commands (for example the SERCOS "communication phase" transitions) are executed by writing to command IDNs and polling their data state.

Cyclic data in SoE still travels in the **process data channel**: the configured AT and MDT content (for example, S-0-0047 position command and S-0-0051 position feedback) is assigned to SM2 and SM3. The mailbox handles only parameterization and commands.

### AoE: ADS over EtherCAT

#### Purpose

AoE tunnels the **Automation Device Specification (ADS)** protocol, originally from Beckhoff TwinCAT, through the mailbox. ADS is a client/server protocol addressed by **AMS NetID** and **port**, used to access symbols, read and write memory areas, and subscribe to notifications.

#### AoE Addressing

| Element | Description |
| --- | --- |
| AMS NetID | 6-byte identifier of a device on the AMS network (for example `192.168.10.20.1.1`) |
| AMS Port | 16-bit port selecting an ADS server on the device |
| Index Group / Index Offset | Selects a memory area or object inside the ADS server |

The AoE header carries the target and source NetID and port, the ADS command ID, state flags, data length, an error code, and an invoke ID for matching responses.

#### Common ADS Commands

| Command ID | Name | Purpose |
| --- | --- | --- |
| 1 | Read Device Info | Device name and version |
| 2 | Read | Read data by index group and offset |
| 3 | Write | Write data by index group and offset |
| 4 | Read State | ADS and device state |
| 5 | Write Control | Change ADS or device state |
| 6 | Add Device Notification | Subscribe to changes or cyclic updates |
| 7 | Delete Device Notification | Cancel a subscription |
| 8 | Device Notification | Notification delivered by the server |
| 9 | Read Write | Combined write and read in one call |

AoE is used mainly in Beckhoff-based systems and depends on ADS routing support in the master and the slave stack. [Unverified: AoE support and feature coverage vary by vendor and stack.]

### Protocol Comparison

| Aspect | CoE | FoE | EoE | SoE | AoE |
| --- | --- | --- | --- | --- | --- |
| Mailbox Type | 0x03 | 0x04 | 0x02 | 0x05 | 0x01 |
| Data model | Object dictionary (index, subindex) | Files | Ethernet frames | IDN parameters | ADS symbols and index groups |
| Typical use | Configuration, PDO mapping, diagnostics, emergencies | Firmware update, file transfer | IP services behind a slave | SERCOS-style drive parameters | TwinCAT-style symbolic access |
| Fragmentation | Segmented SDO | Numbered data packets | Fragment numbers and offsets | Fragments-left counter | Limited by mailbox size |
| Available states | Pre-Op and above | Bootstrap, and Pre-Op on some devices | Pre-Op and above | Pre-Op and above | Pre-Op and above |
| ESI flag | `Mailbox/CoE` | `Mailbox/FoE` | `Mailbox/EoE` | `Mailbox/SoE` | `Mailbox/AoE` |
| Real-time suitable | No | No | No | No (cyclic data via PDOs) | No |

### Master-Side Handling

A master mailbox handler typically:

1. Keeps a **queue of pending requests per slave** and a single outstanding transaction per mailbox.
2. Assigns a **Cnt** value (cycling 1 to 7, never 0) to each new request.
3. Detects a pending response through the **mailbox-state FMMU bit**, the IRQ field, or periodic SM1 status polling.
4. Applies a **timeout** (commonly hundreds of milliseconds to seconds, device-dependent) and uses the **repeat service** if a response is lost.
5. Dispatches the response by the mailbox **Type** to the correct protocol handler (CoE, FoE, EoE, SoE, AoE, VoE).
6. Handles unsolicited messages (CoE Emergency, EoE frames, ADS notifications) that arrive in SM1 without a matching request.

```c
/* SOEM-style example: CoE SDO access plus FoE firmware transfer.
   API names and behavior vary by SOEM version. */
#include "ethercat.h"

int read_device_name(uint16 slave, char *buf, int len)
{
    int size = len;
    /* SDO read of 0x1008:0 (device name), normal (segmented) transfer as needed */
    return ec_SDOread(slave, 0x1008, 0x00, FALSE, &size, buf, EC_TIMEOUTRXM);
}

int write_mode_of_operation(uint16 slave, int8 mode)
{
    return ec_SDOwrite(slave, 0x6060, 0x00, FALSE, sizeof(mode), &mode,
                       EC_TIMEOUTRXM);
}

int update_firmware(uint16 slave, const char *filename,
                    void *data, int size, uint32 password)
{
    /* Slave must be in a state that allows FoE (typically Bootstrap) */
    return ec_FOEwrite(slave, (char *)filename, password, size, data,
                       EC_TIMEOUTSTATE);
}
```

**Output** (illustrative)

```text
Slave 2: 0x1008 = "EX-DRIVE-100"
Slave 2: SDO write 0x6060:0 = 8 -> wkc=1
Slave 2: FoE write "firmware.bin" (524288 bytes) -> wkc=1
```

### Troubleshooting

| Symptom | Likely cause | Check |
| --- | --- | --- |
| No mailbox response at all | Wrong SM0/SM1 address or size; slave still in Init | Read SM0/SM1 registers and AL Status |
| Requests ignored after a retry | Reused Cnt value; slave treated it as a repeat | Verify counter cycles 1 to 7 |
| SDO abort 0x06020000 | Object absent in this revision | Compare with ESI or an SDO Information listing |
| SDO abort 0x08000022 | Object access refused in current state | Change the ESM state (for example, PDO mapping only in Pre-Op) |
| FoE stalls or returns ERR | Wrong state, password, or file name | Confirm Bootstrap state and vendor-specified file name |
| EoE frames lost or slow | Mailbox contention or too small a mailbox | Reduce concurrent mailbox traffic; enlarge mailbox |
| Mailbox timeouts under load | Master polls SM1 too rarely | Use FMMU-based mailbox status detection |
| CoE Emergency flood | Persistent slave fault | Read error registers and AL Status Code; clear the fault cause |

Wireshark's EtherCAT dissector decodes the mailbox header and the protocol payloads (filters such as `ecat_mailbox`, `canopen`, `ecat_foe`, `ecat_eoe`, `ecat_soe`, `ecat_ams` depending on version).

### Design Considerations

**Key Points**

- Run mailbox operations in a **lower-priority thread** than the cyclic process data task so long transfers never delay the cycle.
- Allow only **one outstanding request per slave mailbox** unless the master implements explicit queueing and matching.
- Use **Complete Access** for large CoE objects and select the mailbox size for the largest expected transfer, remembering that larger mailboxes use more ESC memory.
- Prefer the **mailbox-state FMMU** to poll for responses without extra datagrams.
- Restrict EoE and FoE traffic during production operation, since both can occupy the mailbox for long periods.
- Implement CoE Emergency handling on the master and expose it to the application.
- Do not depend on mailbox protocols for deterministic behavior; anything time-critical belongs in PDOs.
- Supported protocols, services, timeouts, and state restrictions differ between devices; consult the ESI file and device manual.

### Common Pitfalls

- **Blocking the real-time task on an SDO or FoE transfer**: Causes missed cycles and watchdog expiry.
- **Writing a partial mailbox buffer**: The SyncManager does not register the buffer as written.
- **Ignoring unsolicited messages**: An unread Emergency in SM1 blocks all further responses from that slave.
- **Editing PDO mapping outside Pre-Op**: The device rejects the write with a state-related abort.
- **Assuming every device implements SDO Information or Complete Access**: Check the ESI flags first.
- **Treating EoE as a general network replacement**: Throughput and latency are limited by the mailbox.
- **Using different mailbox sizes than the SII/ESI declares**: Causes Init to Pre-Op failure with AL Status Code 0x0016.
- **Confusing AT/MDT mapping in SoE with mailbox traffic**: Cyclic SoE data belongs in the process data channel.

### Conclusion

The EtherCAT mailbox provides one reliable, acyclic channel that multiplexes several application protocols through the Type field of a compact header. CoE supplies the object dictionary for configuration, PDO mapping, and diagnostics; FoE transfers files and firmware; EoE tunnels Ethernet frames for IP services; SoE carries the SERCOS drive parameter model; and AoE tunnels ADS for symbolic access. Robust implementations keep mailbox handling out of the real-time cycle, manage the sequence counter and timeouts, detect responses efficiently, handle unsolicited messages, and reserve deterministic data for the cyclic process data channel.

**Related Topics**

- CoE Object Dictionary Structure and SDO Information
- Complete Access and PDO Mapping Objects
- CiA 402 Drive Profile over EtherCAT
- Firmware Update with FoE and the Bootstrap State
- EoE Virtual Switch and IP Configuration
- SoE IDN Parameters and SERCOS Phases
- ADS Routing and AMS NetIDs
- Vendor-Specific Mailbox (VoE)
- Mailbox Repeat Service and Error Handling
- ESI Mailbox Flags and Startup Commands