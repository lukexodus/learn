## PROFIBUS and PROFINET


### Overview and Context

**PROFIBUS** (Process Field Bus) and **PROFINET** (Process Field Network) are two related industrial communication families maintained by **PROFIBUS & PROFINET International (PI)**. They belong to the same technology family and share application profiles, but they use different physical and data-link technologies.

- **PROFIBUS** is a serial fieldbus on RS-485 (or Manchester-coded MBP for process automation). It uses a hybrid token-passing and master/slave access method. It is specified in IEC 61158 and IEC 61784-1 (communication profile family CPF 3).
- **PROFINET** is a real-time protocol on switched full-duplex Ethernet (IEEE 802.3). It uses standard Ethernet frames plus prioritization or time-scheduling for determinism, and is also specified in IEC 61158 and IEC 61784-1 (CPF 3).

**Refresher on fieldbus concepts.** A *fieldbus* replaces point-to-point 4–20 mA and discrete wiring with a shared digital network between controllers and field devices. Fieldbus traffic has two classes:

- **Cyclic communication:** periodic exchange of process data (inputs and outputs) with bounded update times.
- **Acyclic communication:** on-demand exchange of parameters, diagnostics and alarms.

Both technologies implement both classes.

In Industry 4.0 and CPS architectures, PROFIBUS dominates the installed base (brownfield) in factory and process plants, while PROFINET is the standard choice for new installations. PROFINET adds integration with IT networks, high-resolution time synchronization, and a path toward Time-Sensitive Networking (TSN) and Advanced Physical Layer (APL).

**Key Points**

- PROFIBUS DP, PROFIBUS PA and PROFINET IO share the same application-layer ideas: cyclic I/O data, acyclic records, alarms, diagnostics and device description files.
- PROFIBUS is bus-based, with 126 addresses (0–125) and baud rates from 9.6 kbit/s to 12 Mbit/s.
- PROFINET is Ethernet-based, uses device names and IP addresses, and supports line, star and ring topologies.
- Both use standardized application profiles (for example PROFIdrive, PROFIsafe, PA Devices).
- PROFIBUS has no built-in security. PROFINET has security concepts defined in newer specification versions, but segmentation remains the primary control for both.

### PROFIBUS

#### Variants

| Variant | Purpose | Physical Layer | Typical Use |
| --- | --- | --- | --- |
| PROFIBUS DP (Decentralized Periphery) | Fast cyclic I/O exchange | RS-485 (also fiber) | Factory automation, drives, remote I/O |
| PROFIBUS PA (Process Automation) | Process instruments | MBP (Manchester Bus Powered), 31.25 kbit/s, IEC 61158-2 | Transmitters and valves in hazardous areas |
| PROFIBUS FMS | Peer-to-peer messaging | RS-485 | Obsolete, largely replaced by Ethernet protocols |

**DP protocol versions**

| Version | Added Capabilities |
| --- | --- |
| DP-V0 | Cyclic data exchange, station diagnostics, parameterization and configuration |
| DP-V1 | Acyclic read/write (slot and index addressing), alarms (diagnostic, process, pull, plug, status, update) |
| DP-V2 | Isochronous mode (equidistant bus cycles), slave-to-slave communication (publisher/subscriber), time synchronization |

#### Physical Layer (RS-485, Cable Type A)

PROFIBUS DP uses shielded twisted-pair cable (150 Ω characteristic impedance, "type A") and a 9-pin D-sub connector or M12 connector. Maximum segment length depends on baud rate:

| Baud Rate | Max Segment Length (Type A) |
| --- | --- |
| 9.6 / 19.2 / 45.45 / 93.75 kbit/s | 1200 m |
| 187.5 kbit/s | 1000 m |
| 500 kbit/s | 400 m |
| 1.5 Mbit/s | 200 m |
| 3 / 6 / 12 Mbit/s | 100 m |

**Installation rules**

- Up to **32 stations** per segment, and **126 addresses** (0–125) in the whole network. Address 126 is reserved for commissioning of unconfigured slaves and 127 is the global broadcast address.
- **Active bus termination** is required at both ends of every segment. It is a pull-up/pull-down resistor network plus a terminating resistor, powered from the end device.
- At 1.5 Mbit/s and above, avoid stub lines (spurs), because reflections corrupt the signal. Use connectors with integrated switchable termination instead.
- **Repeaters** regenerate the signal and let a network exceed 32 stations or the segment length. A repeater counts as a station on both segments.
- **Shielding and grounding:** connect the cable shield to equipotential bonding at both ends over a large contact area, and keep data cables away from power cables.

#### Bus Access: Token Passing Plus Master/Slave

PROFIBUS uses a **hybrid access method** at the Fieldbus Data Link (FDL) layer:

- **Masters** pass a logical **token** among themselves in a logical ring (ordered by address). Only the token holder may initiate communication. The configured **target token rotation time** $T_{TR}$ bounds how long one rotation may take.
- **Slaves** are passive. They respond only when polled by the master that currently holds the token.

Two master classes exist:

- **Class 1 master (DPM1):** typically a PLC. It performs cyclic data exchange and acyclic access through its own connection (MS1).
- **Class 2 master (DPM2):** an engineering or diagnostic tool. It performs commissioning, parameter changes and diagnostics through acyclic connections (MS2), and it does not need to take part in cyclic data exchange.

```mermaid
flowchart LR
    M1["Class 1 Master (PLC)<br/>token holder"] -->|"token"| M2["Class 2 Master<br/>(engineering tool)"]
    M2 -->|"token"| M1
    M1 -->|"1. request with outputs"| S1["Slave 1"]
    S1 -->|"2. response with inputs"| M1
    M1 -->|"3. request with outputs"| S2["Slave 2"]
    S2 -->|"4. response with inputs"| M1
    M1 -->|"5. request with outputs"| S3["Slave 3"]
    S3 -->|"6. response with inputs"| M1
```

#### Telegram Format (FDL)

PROFIBUS characters are **11 bits** (1 start bit, 8 data bits, 1 even-parity bit, 1 stop bit). The FDL defines these telegram types, identified by a start delimiter (SD):

| Start Delimiter | Value | Telegram |
| --- | --- | --- |
| SD1 | `0x10` | Fixed length, no data field |
| SD2 | `0x68` | Variable length data field (used for most DP data exchange) |
| SD3 | `0xA2` | Fixed length, 8-byte data field |
| SD4 | `0xDC` | Token telegram |
| SC | `0xE5` | Short acknowledgment |

An **SD2 telegram** has the structure: `SD2 | LE | LEr | SD2 | DA | SA | FC | DU | FCS | ED(0x16)`, where:

- `LE` and `LEr` repeat the length of the field from DA through DU.
- `DA` and `SA` are the destination and source addresses.
- `FC` is the function code.
- `DU` is the data unit (up to 246 bytes).
- `FCS` is the frame check sequence, the 8-bit sum (modulo 256) of DA, SA, FC and DU.

The overhead of an SD2 telegram is 9 bytes. In DP-V0, one slave exchanges at most 244 bytes of input and 244 bytes of output per cycle (at most 368 bytes in total).

**Example: building an SD2 telegram in Python**

```python
def sd2(da: int, sa: int, fc: int, du: bytes) -> bytes:
    """Build a PROFIBUS FDL SD2 telegram (illustrative, not a full DP master)."""
    body = bytes([da, sa, fc]) + du
    le = len(body)                  # LE = LEr = length of DA..DU
    fcs = sum(body) & 0xFF          # 8-bit sum modulo 256
    return bytes([0x68, le, le, 0x68]) + body + bytes([fcs, 0x16])

# Master address 2 -> slave address 5, FC 0x7D (SRD high priority, FCB=1, FCV=1)
tel = sd2(da=0x05, sa=0x02, fc=0x7D, du=bytes([0x01, 0x02]))
print(tel.hex(" "))
```

**Output**

```plaintext
68 05 05 68 05 02 7d 01 02 87 16
```

In real systems the FDL is implemented in dedicated ASICs or interface modules, so application code does not build these telegrams manually.

#### Slave Startup and State Machine

A DP slave moves through defined states when a Class 1 master brings it into cyclic operation. Three services are used: `Set_Prm` (parameterization), `Chk_Cfg` (configuration check) and `Slave_Diag` (diagnostics request).

```mermaid
stateDiagram-v2
    [*] --> Power_On_Reset
    Power_On_Reset --> Wait_Prm
    Wait_Prm --> Wait_Cfg : Set_Prm accepted (Ident_Number matches)
    Wait_Cfg --> Data_Exchange : Chk_Cfg accepted and Slave_Diag cleared
    Data_Exchange --> Wait_Prm : Watchdog timeout or master stops
    Wait_Prm --> Wait_Prm : Set_Prm rejected (parameter fault)
    Wait_Cfg --> Wait_Prm : Chk_Cfg rejected (configuration fault)
```

- **Parameterization** sets the watchdog time, the Ident_Number check, the Sync/Freeze group assignments and user parameters.
- **Configuration** compares the module layout (cyclic input/output lengths) that the master expects with what the slave provides. A mismatch produces a configuration fault.
- **Watchdog:** if the master stops polling for longer than the configured time, the slave drives its outputs to a safe state (typically "off" or a configured substitute value).

#### GSD Files

A **GSD** (General Station Description) file is a text file supplied by the device vendor. Engineering tools use it to configure the device without hardware knowledge. It lists the vendor and model, the 16-bit `Ident_Number` assigned by PI, the supported baud rates and timing parameters, the available modules and their I/O lengths, and user parameters. The excerpt below is abbreviated and illustrative, and real GSD files contain many more keywords:

```plaintext
#Profibus_DP
GSD_Revision      = 5
Vendor_Name       = "Example Corp"
Model_Name        = "EX-IO-16"
Ident_Number      = 0x1234
Protocol_Ident    = 0
Station_Type      = 0
9.6_supp          = 1
12M_supp          = 1
Freeze_Mode_supp  = 1
Sync_Mode_supp    = 1
Modular_Station   = 1
Max_Module        = 4
Module = "16 DI" 0x11
EndModule
Module = "16 DO" 0x21
EndModule
```

The configuration identifier byte encodes the data direction and size. For example, `0x11` means 2 bytes of input, and `0x21` means 2 bytes of output.

#### Cycle Time Estimation

Let $R$ be the baud rate and $L$ the telegram length in bytes. The transmission time of a telegram is:

$$t_{tel}=\frac{11\cdot L}{R}$$

For a single master polling $N$ slaves, the bus cycle is approximately:

$$T_{cycle}\approx\sum_{i=1}^{N}\left(t_{req,i}+t_{resp,i}+T_{SDR,i}+T_{ID,i}\right)$$

Here $T_{SDR}$ is the responder's station delay time, and $T_{ID}$ is the idle time the master waits before the next request. Both depend on the device and the baud rate.

**Example.** Ten slaves, each with 8 bytes of input and 8 bytes of output, at 12 Mbit/s. Each SD2 telegram has $9+8=17$ bytes, so:

$$t_{tel}=\frac{11\cdot 17}{12\times10^{6}}\approx 15.6\ \mu s$$

A request plus a response takes about 31.2 µs. If the delay and idle times add roughly 100 bit times (about 8.3 µs) per slave, each slave costs about 40 µs, so the cycle is on the order of 0.4 ms [Inference: actual timing depends on the master and slave ASICs and configured timing parameters].

#### PROFIBUS PA

PROFIBUS PA targets process instrumentation (transmitters, positioners, analyzers):

- **Physical layer:** MBP, a Manchester-coded, bus-powered transmission at **31.25 kbit/s** per IEC 61158-2. Power and data share one twisted pair.
- **Intrinsic safety:** the **FISCO** concept allows PA segments in explosion-hazardous areas (Ex ia), where it simplifies the safety proof.
- **Segment length:** up to 1900 m, with a maximum of 32 devices per segment (fewer in hazardous areas, depending on current limits).
- **Coupling to DP:** a **segment coupler** is transparent and works at fixed speeds up to 45.45 kbit/s on the DP side. A **DP/PA link** acts as a slave on the faster DP network and as a master on the PA segment.
- **Measured values:** PA profile function blocks (for example Analog Input) present a value as a 4-byte IEEE 754 floating point number plus a 1-byte status (quality) byte, giving a 5-byte cyclic record.

### PROFINET

#### Concept and Conformance Classes

**PROFINET IO** is the current and widely deployed PROFINET model. It follows the provider/consumer concept of distributed I/O. (The older *PROFINET CBA*, component-based automation, is obsolete.) The roles are:

| Role | Description | Typical Device |
| --- | --- | --- |
| IO-Controller | Runs the automation program, exchanges cyclic data with IO-Devices | PLC |
| IO-Device | Field device that provides inputs and consumes outputs | Remote I/O, drive, sensor |
| IO-Supervisor | Engineering, diagnostic and commissioning access | Engineering workstation, HMI |

**Conformance Classes** group functionality for certification:

| Class | Key Features |
| --- | --- |
| CC-A | Basic cyclic RT communication, acyclic services, alarms |
| CC-B | Adds network diagnostics (SNMP, LLDP topology detection) |
| CC-C | Adds Isochronous Real-Time (IRT) with bandwidth reservation and clock synchronization |
| CC-D | Real-time communication over TSN [Unverified: details depend on the specification version, consult the current PI specification] |

#### Communication Channels

PROFINET runs three kinds of traffic on the same Ethernet network:

| Channel | Transport | Used For | Typical Cycle Times |
| --- | --- | --- | --- |
| NRT (non-real-time) | UDP/TCP/IP (DCE/RPC over UDP, SNMP, HTTP) | Configuration, parameterization, record data, diagnostics | Not time-critical |
| RT (real-time) | Ethernet frames with EtherType `0x8892`, bypassing IP; IEEE 802.1Q VLAN priority 6 | Cyclic I/O data | About 1 ms and above |
| IRT (isochronous real-time) | Time-scheduled Ethernet frames, hardware-supported | Motion control, tight synchronization | Down to 31.25 µs send clock in the specification; actual minimum depends on devices and topology |

PROFINET RT frames are **Layer 2 only**, so they stay inside one broadcast domain or VLAN and are not routed between IP subnets. (An RT-over-UDP variant exists in the specification but is rarely used.) DCE/RPC for connection setup uses UDP port 34964.

#### Update Time and Watchdog Arithmetic

PROFINET expresses cycle times as multiples of a base clock of 31.25 µs:

$$T_{send}=SCF\cdot 31.25\ \mu s$$



$$T_{update}=RR\cdot T_{send}$$



$$T_{DHT}=DHF\cdot T_{update}$$

Here $SCF$ is the send clock factor, $RR$ is the reduction ratio, $T_{update}$ is the update time of a given IO connection, and $T_{DHT}$ is the **data hold time** (watchdog), calculated with the data hold factor $DHF$.

**Example.** $SCF=32$ gives $T_{send}=1$ ms. With $RR=4$, the update time is 4 ms. With $DHF=3$, the watchdog is 12 ms, meaning a device or controller declares a connection lost if no valid frame arrives for 12 ms.

#### Cyclic Frame Structure (RT)

```plaintext
Destination MAC (6) | Source MAC (6) | VLAN tag 0x8100 + priority 6 (4)
| EtherType 0x8892 (2) | FrameID (2) | Cyclic data + IOPS/IOCS (variable)
| Cycle Counter (2) | Data Status (1) | Transfer Status (1) | FCS (4)
```

- The **FrameID** identifies the frame type and the connection. RT Class 1 unicast frames use the range `0xC000`–`0xFBFF`, and DCP frames use `0xFEFC`–`0xFEFF`.
- **IOPS** (IO provider status) and **IOCS** (IO consumer status) are one-byte good/bad indicators attached to each submodule's data. They tell the consumer whether the producer's data is valid, and the provider whether its data was consumed successfully.
- **Cycle Counter** (in units of 31.25 µs), **Data Status** (including state, validity and redundancy flags) and **Transfer Status** form the APDU status trailer.

#### Isochronous Real-Time (IRT) Cycle

IRT divides each send clock cycle into **phases**:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 250" width="760" height="250" role="img" font-family="Arial, Helvetica, sans-serif">
<title>PROFINET IRT Send Clock Cycle Phases (svg_diagram)</title>
<rect x="0" y="0" width="760" height="250" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">PROFINET IRT Send Clock Cycle Phases (svg_diagram)</text>
<rect x="30" y="60" width="240" height="70" fill="#fecaca" stroke="#991b1b" stroke-width="2" />
<text x="150" y="90" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Red Phase</text>
<text x="150" y="110" text-anchor="middle" font-size="12" fill="#333333">IRT frames (scheduled)</text>
<rect x="270" y="60" width="90" height="70" fill="#fed7aa" stroke="#9a3412" stroke-width="2" />
<text x="315" y="90" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Orange</text>
<text x="315" y="110" text-anchor="middle" font-size="12" fill="#333333">guard time</text>
<rect x="360" y="60" width="370" height="70" fill="#bbf7d0" stroke="#166534" stroke-width="2" />
<text x="545" y="90" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Green Phase</text>
<text x="545" y="110" text-anchor="middle" font-size="12" fill="#333333">RT and NRT frames (priority-based)</text>
<line x1="30" y1="150" x2="730" y2="150" stroke="#444444" stroke-width="2" />
<line x1="30" y1="144" x2="30" y2="156" stroke="#444444" stroke-width="2" />
<line x1="730" y1="144" x2="730" y2="156" stroke="#444444" stroke-width="2" />
<text x="30" y="172" text-anchor="middle" font-size="12" fill="#111111">cycle start</text>
<text x="730" y="172" text-anchor="middle" font-size="12" fill="#111111">next cycle start</text>
<text x="380" y="172" text-anchor="middle" font-size="12" fill="#111111">one send clock period T_send</text>
<text x="380" y="204" text-anchor="middle" font-size="12" fill="#111111">Red: reserved bandwidth for planned, time-synchronized frames on every switch port</text>
<text x="380" y="222" text-anchor="middle" font-size="12" fill="#111111">Orange: no frame may start that would overrun into the next red phase</text>
<text x="380" y="240" text-anchor="middle" font-size="12" fill="#111111">Green: standard Ethernet traffic, prioritized RT before NRT</text>
</svg>

- **Red phase:** a time slot reserved on every port, in which only scheduled IRT frames are forwarded. The schedule is computed by the engineering tool from the topology.
- **Orange phase:** a guard interval in which no new frame may start if it could still be transmitting when the next red phase begins.
- **Green phase:** the remaining time, in which RT (priority 6) and NRT frames are forwarded by the usual priority rules.

IRT depends on a **common time base** from the Precision Transparent Clock Protocol (PTCP), and typically needs ASIC support in the devices and switches. It reaches jitter below 1 µs [typical value, depends on devices and topology].

#### Device Model

An IO-Device is modeled as a hierarchy so that every piece of data and every parameter is addressable:

```plaintext
Device
 └─ API (Application Process Identifier, default 0)
     └─ Slot (module position)
         └─ Subslot (submodule: contains input/output data and records)
             └─ Records addressed by Index (acyclic read/write)
```

- Slot 0, subslot 1 is the **Device Access Point (DAP)**, which represents the device itself and its network interfaces.
- **Identification & Maintenance (I&M)** records are standardized device identity data, read at record index `0xAFF0` (I&M0), with `0xAFF1`–`0xAFF4` for writable fields.
- Cyclic data is mapped to submodules, and the **Application Relationship (AR)** between controller and device contains the communication relationships:
  - **IO CR:** cyclic input and output data.
  - **Alarm CR:** alarm notifications.
  - **Record Data CR:** acyclic read/write of records.

#### Device Identification and Startup

Each IO-Device has a **Name of Station** (a DNS-compliant, case-insensitive-lowercase string) and an IP address. **DCP** (Discovery and Configuration Protocol) is a Layer 2 protocol, sent to the multicast MAC address `01:0E:CF:00:00:00` with EtherType `0x8892`, that finds devices and sets names and IPs. **LLDP** (IEEE 802.1AB) lets each device learn its neighbors, which enables topology detection and automatic device replacement without an engineering tool.

```mermaid
sequenceDiagram
    participant C as IO-Controller
    participant D as IO-Device
    C->>D: DCP Identify (Layer 2 multicast, Name of Station)
    D-->>C: DCP Identify response (name, IP, vendor and device ID)
    C->>D: DCP Set (if needed: name or IP)
    C->>D: DCE/RPC Connect request (AR, IO CR, Alarm CR, expected configuration)
    D-->>C: Connect response (AR established)
    C->>D: DCE/RPC Write (parameter records)
    C->>D: DCE/RPC Control (PrmEnd)
    D-->>C: Control response (ParameterEnd done)
    D->>C: DCE/RPC Control (ApplicationReady)
    C-->>D: Control response
    Note over C,D: Cyclic RT data exchange begins in both directions
    D-->>C: Alarm notification (when an event occurs)
```

During connection setup the controller sends the **expected configuration** (modules and submodules). If it does not match the real hardware, the device accepts the matching parts and reports the rest as a module mismatch in diagnostics.

#### Description Files

PROFINET uses a **GSDML** (Generic Station Description Markup Language) XML file instead of a GSD text file. It describes the device identity (`VendorID`, `DeviceID`), the Device Access Point, the available modules and submodules, I/O data lengths, supported cycle times and parameters. The skeleton below is abbreviated and illustrative:

```xml
<ISO15745Profile xmlns="http://www.profibus.com/GSDML/2003/11/DeviceProfile">
  <ProfileHeader>...</ProfileHeader>
  <ProfileBody>
    <DeviceIdentity VendorID="0x1234" DeviceID="0x0001">
      <InfoText TextId="T_Device"/>
      <VendorName Value="Example Corp"/>
    </DeviceIdentity>
    <ApplicationProcess>
      <DeviceAccessPointList>
        <DeviceAccessPointItem ID="DAP1" ModuleIdentNumber="0x00000001" ...>
          ...
        </DeviceAccessPointItem>
      </DeviceAccessPointList>
      <ModuleList>
        <ModuleItem ID="MOD_DI16" ModuleIdentNumber="0x00000010">
          <VirtualSubmoduleList>
            <VirtualSubmoduleItem ID="SUB_DI16" SubmoduleIdentNumber="0x00000001" ...>
              <IOData><Input><DataItem DataType="Unsigned16" /></Input></IOData>
            </VirtualSubmoduleItem>
          </VirtualSubmoduleList>
        </ModuleItem>
      </ModuleList>
    </ApplicationProcess>
  </ProfileBody>
</ISO15745Profile>
```

#### Network Topologies and Redundancy

Most PROFINET IO-Devices contain an integrated two-port switch, so devices can be daisy-chained (**line**), connected in a **star** through switches, in a **tree**, or in a **ring**.

- **Physical layer:** 100BASE-TX over Cat5e (100 m per segment), fiber (100BASE-FX) and POF. Full-duplex 100 Mbit/s is the baseline, and gigabit options exist in newer specification versions. Industrial connectors include M12 (D-coded) and RJ45 variants.
- **MRP (Media Redundancy Protocol, IEC 62439-2):** one MRP manager logically blocks one ring port in normal operation and sends test frames. If a link fails, it opens the blocked port. Recovery times are selectable profiles such as 500, 200, 30 or 10 ms.
- **MRPD (Media Redundancy for Planned Duplication):** frames are sent in both ring directions simultaneously so that a single failure causes no data loss. This is used with IRT.
- **System redundancy:** redundant controllers can share IO-Devices through multiple ARs (for example the S2 and R1/R2 concepts), so a controller failure does not interrupt the process.
- **Shared Device and Shared Input:** several controllers can address different submodules of the same IO-Device, or read the same inputs.
- **Fast Start-Up (FSU):** a function for devices that must reconnect quickly (such as tool changers). It skips parts of the normal startup and uses preconfigured parameters [times are device-dependent].

#### Bandwidth and Latency Estimation

**Bandwidth.** Each cyclic frame occupies at least a 64-byte Ethernet frame plus 20 bytes of preamble and inter-frame gap, so $84\times8=672$ bits on the wire. For $N$ devices that each exchange one frame in each direction per update time $T_{update}$ on a line rate $R$, the load on the controller port is approximately:

$$U=\frac{N\cdot 2\cdot 672}{T_{update}\cdot R}$$

**Example.** 100 devices, 4 ms update time, 100 Mbit/s:

$$U=\frac{100\cdot 2\cdot 672}{0.004\cdot 100\times10^{6}}=0.336$$

So the controller port carries about 33.6 % cyclic load in that scenario. In a line topology, the controller's uplink carries all cyclic traffic, so this is a design check.

**Latency in a line topology.** For a frame crossing $n$ store-and-forward hops, with frame transmission time $t_{frame}$ (6.72 µs for 672 bits at 100 Mbit/s) and per-hop switch latency $t_{sw}$:

$$t_{path}\approx n\cdot\left(t_{frame}+t_{sw}\right)$$

IRT reduces this by using planned, cut-through-style forwarding. Both RT and IRT remain subject to the actual switch implementation [device-dependent].

#### Diagnostics and Alarms

- **Channel diagnostics:** standardized error types per channel (for example short circuit, wire break, overrange), delivered as alarms and readable as records.
- **Alarm types:** diagnosis, process, pull/plug (module removed/inserted), update, status and others. Alarms travel on the Alarm CR with acknowledgment, so they are not lost.
- **Network diagnostics (CC-B and above):** SNMP (MIB-II, LLDP MIB) for port statistics and topology, plus the **web server** many devices expose.
- **IOPS/IOCS and Data Status:** show per-submodule data validity and device state (run/stop, problem indicator) with every cyclic frame.

#### Discovering Devices with DCP: Python Example

The following Linux script sends a DCP **Identify All** multicast and prints the replies. It uses a raw `AF_PACKET` socket, so it requires root privileges (or `CAP_NET_RAW`). Behavior with VLAN-tagged responses and hardware VLAN offload varies by operating system and network driver, and untagged DCP frames are used here for simplicity.

```python
import socket
import struct
import sys

IFACE = sys.argv[1] if len(sys.argv) > 1 else "eth0"
DCP_MCAST = bytes.fromhex("010ecf000000")
ETH_PN = 0x8892


def parse_blocks(data: bytes) -> dict:
    info = {}
    while len(data) >= 4:
        opt, sub, blen = struct.unpack(">BBH", data[:4])
        val = data[4:4 + blen]
        if opt == 2 and sub == 2:                     # Device / NameOfStation
            info["name_of_station"] = val[2:].decode(errors="replace")
        elif opt == 1 and sub == 2 and blen >= 14:    # IP parameter
            info["ip"] = ".".join(str(b) for b in val[2:6])
        elif opt == 2 and sub == 3 and blen >= 6:     # Device ID
            vid, did = struct.unpack(">HH", val[2:6])
            info["vendor_id"] = "0x%04x" % vid
            info["device_id"] = "0x%04x" % did
        data = data[4 + blen + (blen & 1):]           # blocks are padded to even length
    return info


s = socket.socket(socket.AF_PACKET, socket.SOCK_RAW, socket.htons(ETH_PN))
s.bind((IFACE, 0))
src_mac = s.getsockname()[4]

# FrameID 0xFEFE (Identify request), ServiceID 5, ServiceType 0 (request),
# Xid, ResponseDelayFactor 1, DCPDataLength 4, block: option 0xFF / suboption 0xFF (All)
payload = struct.pack(">HBBIHH", 0xFEFE, 0x05, 0x00, 0x01020304, 0x0001, 0x0004)
payload += bytes([0xFF, 0xFF, 0x00, 0x00])
frame = DCP_MCAST + src_mac + struct.pack(">H", ETH_PN) + payload
s.send(frame.ljust(60, b"\x00"))                      # pad to minimum frame size

s.settimeout(2.0)
try:
    while True:
        pkt = s.recv(1600)
        if pkt[12:14] != struct.pack(">H", ETH_PN):
            continue
        frame_id, svc, svc_type = struct.unpack(">HBB", pkt[14:18])
        if frame_id != 0xFEFF or svc != 0x05 or svc_type != 0x01:
            continue                                  # not an Identify response
        dcp_len = struct.unpack(">H", pkt[24:26])[0]
        info = parse_blocks(pkt[26:26 + dcp_len])
        info["mac"] = ":".join("%02x" % b for b in pkt[6:12])
        print(info)
except socket.timeout:
    pass
```

**Output**

```plaintext
{'name_of_station': 'io-device-1', 'ip': '192.168.0.10', 'vendor_id': '0x1234', 'device_id': '0x0001', 'mac': '00:1b:1b:aa:bb:cc'}
```

Devices answer only if they are on the same Layer 2 network, since DCP is not routed. A device that has no Name of Station yet answers with an empty name and a default IP such as `0.0.0.0`.

**Wireshark and capture tips**

- Display filters: `pn_dcp`, `pn_rt`, `pn_io` (acyclic RPC), `lldp`.
- Capture on a mirror (SPAN) port, or use an inline network tap. IRT frames in the red phase may not be visible on a normal mirror port.

### Application Profiles

PI profiles standardize device behavior on top of both PROFIBUS and PROFINET:

| Profile | Domain |
| --- | --- |
| PROFIdrive | Variable-speed drives and motion control |
| PA Devices | Process instruments (transmitters, valves, analyzers) |
| PROFIsafe | Functional safety communication (see below) |
| PROFIenergy | Energy management (pause, standby, measured values) |
| Ident Systems | RFID and code readers |
| Encoder, Weighing and Dosing, Robots | Device-class-specific behavior |
| I&M | Identification and maintenance data |

### PROFIsafe

**PROFIsafe** is a safety communication layer for transmitting safety-related data between F-hosts (safety controllers) and F-devices over standard PROFIBUS or PROFINET. It is specified in IEC 61784-3-3 and is designed for use up to **SIL 3** per IEC 61508.

It follows the **black channel principle**: the underlying network, switches and cables are not assumed to be safe. Instead, PROFIsafe adds its own safety measures at the end points:

- A **consecutive number** (sequence counter) to detect lost, repeated, inserted or out-of-sequence messages.
- A **CRC** over the safety data and parameters (24- or 32-bit depending on version and payload size).
- A **watchdog time** (F_WD_Time) to detect unacceptable delay.
- **F_Source and F_Destination addresses** (plus an F-parameter signature) to detect misrouted or misconfigured messages.

If any check fails, the F-device and F-host move to a defined safe state.

### Security

**PROFIBUS** has no authentication, encryption or integrity protection beyond the frame check sequence. Anyone with physical bus access, or a Class 2 master, can read diagnostics and change parameters. Physical access control to cabinets and cabling is the main protection.

**PROFINET** runs on Ethernet, so it inherits both the benefits and the threats of IT networks:

- **DCP** is unauthenticated Layer 2. An attacker on the same network can rename devices, change IP addresses or trigger resets, which disrupts connections.
- **DCE/RPC and SNMP** services may expose configuration and diagnostics when not hardened.
- A rogue controller or a flood of frames can disturb cyclic communication (a denial-of-service condition).

**Mitigations**

1. **Segmentation:** keep PROFINET in dedicated VLANs or zones with controlled conduits, following the IEC 62443 zone-and-conduit model.
2. **Switch port security:** use port-based access control (for example MAC limiting or IEEE 802.1X on the infrastructure side), disable unused ports, and apply storm control.
3. **Netload classes:** PROFINET devices are certified against **Netload Classes** that specify how much non-real-time background traffic they must tolerate without disturbing cyclic data.
4. **Device hardening:** disable unneeded services (web server, SNMP write), set strong credentials, and use DCP write protection where the device supports it [device-specific].
5. **Security classes:** newer PROFINET specification versions define security classes that add authentication and protected communication [Unverified: the exact scope of each class depends on the specification version]. Certification of components to IEC 62443-4-2 complements this.
6. **Monitoring:** passive monitoring of DCP, LLDP and RPC traffic helps detect unexpected name or IP changes and unknown controllers.

### Integration with Industry 4.0 and CPS

- **PROFINET and OPC UA:** PROFINET carries deterministic cyclic control data at field level, while OPC UA provides information modeling and secure vertical integration toward MES and cloud systems. Controllers or edge gateways commonly expose PROFINET data as OPC UA nodes. Both PI and the OPC Foundation are developing a combined field-level approach (OPC UA FX) [Unverified: status and scope evolve, consult current PI and OPC Foundation publications].
- **Time-Sensitive Networking (TSN):** TSN (IEEE 802.1 standards such as 802.1AS time synchronization and 802.1Qbv scheduled traffic) is the converged-network path for real-time traffic, and PROFINET over TSN is defined for this purpose.
- **Advanced Physical Layer (APL):** APL uses 10BASE-T1L single-pair Ethernet (IEEE 802.3cg) with power over the same pair, up to 1000 m, and supports intrinsic safety. PROFINET over APL brings Ethernet and PROFINET to process instrumentation in hazardous areas, as a successor to PROFIBUS PA.
- **Data for digital twins:** I&M records, channel diagnostics, topology data from LLDP and the cyclic process image give a digital twin both live process values and asset-health information.
- **Edge gateways:** MQTT or OPC UA gateways read controller or device data (often through the controller, not by joining the cyclic network directly) so that analytics traffic does not disturb real-time traffic.

### Migration from PROFIBUS to PROFINET

| Aspect | PROFIBUS DP | PROFINET IO |
| --- | --- | --- |
| Addressing | Station address 0–125 | Name of Station plus IP address |
| Device description | GSD (text) | GSDML (XML) |
| Medium | Shared RS-485 bus | Switched full-duplex Ethernet |
| Access method | Token passing plus polling | Provider/consumer, scheduled or prioritized frames |
| Data per device | 244 bytes in/out | Up to 1440 bytes per frame |
| Topology | Bus with repeaters | Line, star, tree, ring |
| Network services | None | SNMP, LLDP, web, IP-based services |

Common migration paths:

- **Proxy (gateway):** an IE/PB link-type device appears to the PROFINET controller as a PROFINET device and acts as a DP master to an existing PROFIBUS segment. Each DP slave is represented as a module or subsystem of the proxy. This protects the investment in field devices.
- **Staged replacement:** replace controllers first and keep PROFIBUS segments through proxies, then replace field devices when they reach end of life.
- **Re-engineering tasks:** map slave addresses to station names, import GSDML files, redesign cyclic update times, and plan IP addressing and VLANs.

### Comparison Summary

| Property | PROFIBUS DP | PROFIBUS PA | PROFINET IO (RT) | PROFINET IO (IRT) |
| --- | --- | --- | --- | --- |
| Medium | RS-485 | MBP, 2-wire | Ethernet | Ethernet |
| Speed | 9.6 kbit/s – 12 Mbit/s | 31.25 kbit/s | 100 Mbit/s (and higher in newer versions) | 100 Mbit/s |
| Cycle time | About 0.1 – several ms [depends on size] | Hundreds of ms | About 1 ms and above | Down to tens of µs (spec), typically 250 µs and above [device-dependent] |
| Determinism | Good (bounded by token and poll cycle) | Moderate | Good with priority (soft real-time) | Hard real-time with scheduling |
| Intrinsic safety | Via Ex barriers or RS-485-IS | Yes (FISCO) | Via APL | Via APL |
| Security | None | None | Network-level plus security classes | Network-level plus security classes |

### Troubleshooting

**PROFIBUS**

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Slave not found | Wrong address, duplicate address, wiring fault | Address switches, bus analyzer, polarity (A/B) |
| Intermittent faults at high baud | Missing or wrong termination, spurs, bad shield grounding | Terminators powered, stub length, cable type A |
| Configuration fault | Module layout differs from the GSD configuration | Compare configured modules with actual hardware |
| Parameter fault | Ident_Number mismatch or invalid user parameters | GSD revision, parameter data |
| Watchdog trips | Cycle time exceeds the configured watchdog | Increase watchdog time, reduce number of slaves or data |
| Signal quality warnings | Reflections, EMC | Oscilloscope or diagnostic repeater, cable routing |

**PROFINET**

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Device not found by controller | Name of Station missing, misspelled or duplicated | DCP Identify, name rules (lowercase, no invalid characters) |
| Connection fails with module error | GSDML or configuration mismatch | Compare expected and actual submodules, firmware and GSDML versions |
| Frequent watchdog or data-hold timeouts | Network overload, cable or connector fault, wrong update time | Port statistics via SNMP, link speed and duplex |
| Reduced link speed or half-duplex | Auto-negotiation problem, non-industrial switch | Force 100 Mbit/s full-duplex per device specification |
| Topology mismatch (CC-B) | Wrong port connection | LLDP neighbor information |
| Cyclic data affected by background traffic | No QoS or VLAN priority stripped by switch | Verify priority 6 mapping and use certified industrial switches |
| IRT fails to start | Non-IRT switch in the path, wrong topology engineering | Topology planned in engineering tool matches real wiring |

### Design Best Practices

- **Plan before you wire:** keep a network plan with addresses or names, topology, update times and expected bandwidth.
- **PROFIBUS:** use certified cable and connectors, terminate correctly, respect segment limits for the chosen baud rate, and avoid unnecessarily high baud rates if distance is large.
- **PROFINET:** use industrial managed switches, set update times per device group (fast for drives, slower for slow I/O), and size the controller uplink for worst-case cyclic load.
- **Naming conventions:** define a systematic Name of Station scheme so replacement devices can be commissioned quickly, and combine this with LLDP-based automatic naming where supported.
- **Redundancy:** use MRP rings where cable break tolerance is required, and choose the recovery time profile to match the process.
- **Keep safety separate in design:** use PROFIsafe for safety functions, and do not rely on standard I/O for them.
- **Manage change:** keep GSD/GSDML files and firmware versions in configuration control.

**Conclusion**

PROFIBUS and PROFINET form PI's two-generation answer to industrial communication. PROFIBUS offers a robust, proven serial bus with deterministic polling and a very large installed base, while PROFINET carries the same application concepts onto switched Ethernet with RT and IRT, rich diagnostics and a route to TSN, OPC UA and APL. In CPS and Industry 4.0 designs, understanding both is necessary for brownfield integration, migration planning and the design of deterministic yet IT-connected automation networks.

**Related Topics**

- EtherNet/IP and the Common Industrial Protocol (CIP)
- EtherCAT and distributed clocks
- Time-Sensitive Networking (IEEE 802.1AS, 802.1Qbv, 802.1CB)
- OPC UA information modeling, PubSub and OPC UA FX
- Advanced Physical Layer (APL) and 10BASE-T1L single-pair Ethernet
- IO-Link for sensor and actuator communication
- Media redundancy (IEC 62439-2 MRP, PRP, HSR)
- Functional safety communication (PROFIsafe, CIP Safety, FSoE) and IEC 61508
- IEC 62443 industrial cybersecurity zones and conduits
- PROFINET engineering tools, GSDML authoring and device conformance testing