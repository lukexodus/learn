## Fieldbus Protocols (EtherCAT, PROFINET, EtherNet/IP, IO-Link)


### Overview

A **fieldbus** is a digital, serial, deterministic communication system that replaces point-to-point analog and discrete wiring between a controller and field devices. For end-effectors and end-of-arm tooling (EOAT), fieldbus protocols carry gripper commands, vacuum and pressure feedback, tool-changer lock status, force/torque data, tool identification, and safety signals across a very limited number of conductors that must survive continuous flexing on a robot arm.

The four protocols covered here occupy different layers of a typical cell architecture:

| Protocol | Role in a cell | Standard family | Typical position |
| --- | --- | --- | --- |
| EtherCAT | High-speed, synchronized control network (servo drives, I/O, motion) | IEC 61158 Type 12, IEC 61784-2 CPF 12 | Controller to drives, I/O, and smart EOAT |
| PROFINET IO | Industrial Ethernet for PLC-centric automation (Siemens ecosystem and beyond) | IEC 61158 Type 10, IEC 61784-2 CPF 3 | Controller to I/O devices, robots, tool changers |
| EtherNet/IP | CIP-based industrial Ethernet (Rockwell ecosystem and beyond) | IEC 61158 Type 2, IEC 61784-2 CPF 2 | Controller to I/O devices, robots, drives |
| IO-Link | Point-to-point sensor/actuator link (last meter) | IEC 61131-9 (SDCI) | IO-Link master port to gripper, valve, sensor |

**Key Points**

- EtherCAT, PROFINET, and EtherNet/IP are **networks** (many nodes, topology, switching or on-the-fly processing). IO-Link is a **point-to-point link** between one master port and one device.
- A common architecture is a layered one: an upper fieldbus (any of the three Ethernet-based protocols) connects the robot or PLC to an **IO-Link master**, and the master exposes up to 4 or 8 IO-Link devices (grippers, vacuum generators, sensors) as process data on that upper fieldbus.
- Protocol choice for EOAT is usually dictated by the robot controller and PLC ecosystem already in the cell, not by raw performance.
- Vendor-specific and version-specific behavior varies; always confirm against the device datasheet, the device description file (ESI, GSDML, EDS, or IODD), and the controller documentation.

### Fieldbus Positioning Within the Robot and Tool Stack

(svg_diagram) Layered fieldbus architecture for an end-effector

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" font-family="sans-serif" font-size="13">
<title>(svg_diagram) Layered fieldbus architecture for an end-effector</title>
<rect x="10" y="10" width="740" height="310" fill="#fafafa" stroke="#999" />
<text x="20" y="30" font-weight="bold">(svg_diagram) Fieldbus layers: controller to end-effector</text>
<rect x="30" y="50" width="160" height="60" fill="#dbeafe" stroke="#1d4ed8" />
<text x="42" y="75">PLC / Robot Controller</text>
<text x="42" y="95">(Master / IO-Controller)</text>
<rect x="260" y="50" width="160" height="60" fill="#dcfce7" stroke="#15803d" />
<text x="272" y="75">Robot Arm Junction</text>
<text x="272" y="95">(dress pack, M12 D-coded)</text>
<rect x="490" y="50" width="120" height="60" fill="#fef9c3" stroke="#a16207" />
<text x="502" y="75">Tool Changer</text>
<text x="502" y="95">(master side)</text>
<rect x="630" y="50" width="110" height="60" fill="#fef9c3" stroke="#a16207" />
<text x="640" y="75">Tool Changer</text>
<text x="640" y="95">(tool side)</text>
<line x1="190" y1="80" x2="260" y2="80" stroke="#000" stroke-width="2" />
<line x1="420" y1="80" x2="490" y2="80" stroke="#000" stroke-width="2" />
<line x1="610" y1="80" x2="630" y2="80" stroke="#000" stroke-width="2" />
<text x="195" y="72" font-size="11">Ethernet</text>
<text x="425" y="72" font-size="11">Ethernet</text>
<rect x="560" y="150" width="180" height="60" fill="#fce7f3" stroke="#be185d" />
<text x="572" y="175">IO-Link Master</text>
<text x="572" y="195">(fieldbus slave, 4/8 ports)</text>
<line x1="685" y1="110" x2="685" y2="150" stroke="#000" stroke-width="2" />
<rect x="330" y="250" width="130" height="50" fill="#ede9fe" stroke="#6d28d9" />
<text x="342" y="272">Electric Gripper</text>
<text x="342" y="290" font-size="11">(IO-Link device)</text>
<rect x="480" y="250" width="130" height="50" fill="#ede9fe" stroke="#6d28d9" />
<text x="492" y="272">Vacuum Generator</text>
<text x="492" y="290" font-size="11">(IO-Link device)</text>
<rect x="630" y="250" width="110" height="50" fill="#ede9fe" stroke="#6d28d9" />
<text x="642" y="272">Smart Sensor</text>
<text x="642" y="290" font-size="11">(IO-Link device)</text>
<line x1="640" y1="210" x2="395" y2="250" stroke="#000" />
<line x1="650" y1="210" x2="545" y2="250" stroke="#000" />
<line x1="665" y1="210" x2="685" y2="250" stroke="#000" />
<text x="30" y="200" font-size="12">EtherCAT / PROFINET / EtherNet/IP: upper network</text>
<text x="30" y="220" font-size="12">IO-Link: point-to-point last-meter link (3-wire, up to 20 m)</text>
</svg>

```mermaid
flowchart LR
    PLC["PLC / Robot Controller"] -->|"EtherCAT / PROFINET / EtherNet/IP"| SW["Switch or Daisy Chain"]
    SW --> DRV["Servo Drives / Remote I/O"]
    SW --> TC["Tool Changer Master Side"]
    TC -->|"Ethernet through changer contacts"| TT["Tool Changer Tool Side"]
    TT --> IOLM["IO-Link Master"]
    IOLM -->|"Port 1"| G["Gripper"]
    IOLM -->|"Port 2"| V["Vacuum Generator"]
    IOLM -->|"Port 3"| S["Part-Presence Sensor"]
    IOLM -->|"Port 4"| ID["Tool ID / RFID Reader"]
```

### Common Foundations

#### Cyclic and Acyclic Data

All four protocols separate traffic into two classes:

- **Cyclic (process) data**: fixed-size, periodically exchanged data such as gripper command words, position setpoints, and status flags. It is deterministic and bounded in size.
- **Acyclic (service/parameter) data**: on-demand reads and writes such as parameter configuration, diagnostics, firmware information, and identification. It is non-deterministic in timing and must never block cyclic traffic.

| Concept | EtherCAT | PROFINET IO | EtherNet/IP | IO-Link |
| --- | --- | --- | --- | --- |
| Cyclic data | PDOs in process data image | RT/IRT cyclic IO data (IOCR) | Implicit I/O (Class 1 connection, UDP) | Process Data (PD) |
| Acyclic data | CoE SDO, FoE, EoE | Record data over RPC (UDP) | Explicit messaging (TCP, Class 3/UCMM) | ISDU (On-request Data) |
| Device description | ESI (XML) | GSDML (XML) | EDS | IODD (XML) |
| Identification | Vendor ID, Product code, Revision | Vendor ID, Device ID, station name | Vendor ID, Device Type, Product Code | Vendor ID, Device ID |

#### Device Description Files

A **device description file** is a machine-readable file that tells the engineering tool what cyclic data a device exposes, its parameter set, and its communication limits. Without it the controller cannot map device I/O into program variables. Using the file version that matches the device firmware matters, because modules and data layouts can change between firmware revisions.

#### Determinism, Jitter, and Cycle Time

- **Cycle time** is the period at which cyclic data is refreshed.
- **Latency** is the delay from a controller output change to the physical effect.
- **Jitter** is the variation in cycle period and is often more critical than average cycle time for synchronized motion.

For a gripper that simply opens and closes, cycle times of 2 to 10 ms are normally ample. For a servo-driven tool (a rotary spindle, a screwdriving head, or a servo gripper in a coordinated motion profile), cycle times of 1 ms or below with low jitter become relevant.

### EtherCAT

#### Principle: Processing on the Fly

EtherCAT (Ethernet for Control Automation Technology) uses standard IEEE 802.3 Ethernet frames, but a single frame traverses all slaves in a logical ring. Each slave device reads data addressed to it and inserts its own data into the frame **while the frame is passing through**, using dedicated hardware (the **EtherCAT Slave Controller**, ESC). The frame is forwarded with a delay of nanoseconds per node and returns to the master after the last slave.

**Key Points**

- The master needs only a standard Ethernet MAC (no special hardware), so software masters running on a real-time OS or kernel are common.
- Slaves require an ESC (ASIC or FPGA IP core).
- The EtherType is `0x88A4`.
- Physical topology can be line, tree, star (via junctions), or ring (for cable redundancy), while the logical structure is always a ring. Slaves with open ports automatically loop the frame back.

#### Frame Structure

An EtherCAT frame contains an EtherCAT header followed by one or more **datagrams**. Each datagram has a command, address, length, data, and a **Working Counter (WKC)**.

| Field | Purpose |
| --- | --- |
| Command | Operation type (for example read, write, read-write; physical, logical, or broadcast addressing) |
| Address | Slave position, configured address, or logical address |
| Length | Data length |
| Data | Process data or service data |
| Working Counter | Incremented by each slave that successfully handles the datagram; the master compares it with the expected value to detect missing or faulty slaves |

Common commands include `APRD/APWR` (auto-increment physical read/write), `FPRD/FPWR` (configured address physical), `BRD/BWR` (broadcast), `LRD/LWR/LRW` (logical addressing, used for the process data image).

#### Estimating Frame Time

For a single datagram carrying $D$ bytes of process data on 100 Mbit/s Fast Ethernet, the wire time is approximately:

$$T_{frame} \approx \frac{(40 + 12 + D)\cdot 8}{100\times10^{6}} \; \text{s}$$

where 40 bytes approximates preamble, Ethernet header, EtherCAT header, FCS, and inter-frame gap; 12 bytes is the datagram header plus working counter. The minimum cycle time is then approximately:

$$T_{cycle,min} \approx T_{frame} + n \cdot t_{node} + t_{master}$$

where $n$ is the number of slaves, $t_{node}$ is the per-node forwarding delay (device and PHY dependent, typically on the order of a microsecond for the round trip through a 100BASE-TX PHY, per [Inference] typical datasheet values), and $t_{master}$ is master processing overhead.

**Example**

With $D = 100$ bytes: $(40 + 12 + 100)\cdot 8 = 1216$ bits, so $T_{frame} \approx 12.2\ \mu s$. With 20 slaves at about 1 µs each, $T_{cycle,min}$ is roughly 35 µs before master overhead. Real systems usually run at 100 µs to 1 ms because of master jitter, CPU load, and application task timing. Behavior varies by master implementation and hardware.

#### Distributed Clocks (DC)

**Distributed Clocks** synchronize the local clocks of all slaves to a reference clock (usually the first DC-capable slave) with typical jitter well below 1 µs. Slaves can then trigger outputs or sample inputs at the same absolute time, regardless of position in the chain. For EOAT this matters when, for example, a laser, camera strobe, or dispensing valve must fire at a precise moment relative to robot position.

#### State Machine

Every EtherCAT slave implements the **EtherCAT State Machine (ESM)**:

| State | Description |
| --- | --- |
| Init | No mailbox or process data communication; master configures addresses |
| Pre-Operational (Pre-Op) | Mailbox communication (CoE) active; parameters and PDO mapping can be configured |
| Safe-Operational (Safe-Op) | Inputs are updated; outputs remain in safe state |
| Operational (Op) | Inputs and outputs fully active |
| Bootstrap (optional) | Firmware update mode via FoE |

#### Mailbox Protocols

| Protocol | Function |
| --- | --- |
| CoE (CANopen over EtherCAT) | Object dictionary access (SDO), PDO configuration; the most widely used |
| SoE (Servo drive profile over EtherCAT) | SERCOS-style drive parameters |
| FoE (File access over EtherCAT) | Firmware and file transfer |
| EoE (Ethernet over EtherCAT) | Tunnels standard Ethernet frames (for example to a camera or embedded web server on a slave) |
| AoE / VoE | ADS over EtherCAT / Vendor-specific over EtherCAT |

Drive and servo-gripper devices typically follow the **CiA 402** drive profile through CoE, using the control word (`0x6040`), status word (`0x6041`), and mode-of-operation objects.

#### EtherCAT Variants Relevant to EOAT

- **EtherCAT P**: carries 24 V power and EtherCAT data in a single four-wire cable, which reduces conductor count through rotating joints and tool changers.
- **Hot Connect**: groups of slaves (for example a tool on a changer) can be attached or detached at runtime without stopping the network, provided the master supports it and the configuration is prepared in advance.
- **Safety over EtherCAT (FSoE)**: a black-channel safety protocol (IEC 61784-3) for safe I/O and safe drive functions (for example Safe Torque Off on a servo gripper).

#### Example: Reading and Writing Process Data in Python (pysoem)

The following sketch shows a generic structure. The PDO layout of a real gripper is vendor specific; the byte offsets and object indexes below are **hypothetical** and must be taken from the device ESI file.

```python
import time
import struct
import pysoem

IFACE = "eth0"  # network interface name (platform dependent)

master = pysoem.Master()
master.open(IFACE)

if master.config_init() > 0:
    gripper = master.slaves[0]          # first slave on the segment
    master.config_map()                 # build process data image from ESI/CoE config

    # Request Safe-Op, then Op
    master.state_check(pysoem.SAFEOP_STATE, 50_000)
    master.state = pysoem.OP_STATE
    master.send_processdata()
    master.receive_processdata(2000)
    master.write_state()
    master.state_check(pysoem.OP_STATE, 5_000_000)

    if master.state == pysoem.OP_STATE:
        # Hypothetical RxPDO: controlword (uint16) + target position (int32)
        for _ in range(100):
            gripper.output = struct.pack("<Hi", 0x000F, 12000)
            master.send_processdata()
            master.receive_processdata(2000)
            # Hypothetical TxPDO: statusword (uint16) + actual position (int32)
            status, pos = struct.unpack("<Hi", gripper.input[:6])
            time.sleep(0.001)   # NOT real-time safe; production code needs an RT task

        # Acyclic access via CoE SDO (object 0x6041 = statusword in CiA 402)
        raw = gripper.sdo_read(0x6041, 0)
        print("Statusword:", int.from_bytes(raw, "little"))

    master.state = pysoem.INIT_STATE
    master.write_state()
master.close()
```

**Note**: `time.sleep` in a general-purpose OS does not provide deterministic timing. Production masters run in a real-time task (for example PREEMPT_RT Linux, a vendor RTOS, or a PLC runtime). The API names shown follow the `pysoem` package and may differ between versions.

### PROFINET IO

#### Principle

PROFINET IO uses the **provider/consumer** model over standard Ethernet. A configured relationship is established between an **IO-Controller** (typically a PLC or robot controller) and an **IO-Device** (a gripper module, I/O block, tool changer, or drive). An **IO-Supervisor** (an engineering tool or HMI) performs commissioning and diagnostics.

#### Communication Classes

| Class | Transport | Typical cycle | Notes |
| --- | --- | --- | --- |
| NRT (non-real-time) | TCP/UDP/IP | Not deterministic | Used for DCP, LLDP, SNMP, web servers, parameterization |
| RT (Real-Time, RT Class 1) | Ethernet frames with EtherType `0x8892`, priority-tagged (VLAN priority 6) | Typically 1 ms to 512 ms update time; faster possible on capable devices | Runs on standard Ethernet hardware and switches |
| IRT (Isochronous RT, RT Class 3) | Time-slotted bandwidth reservation | Cycle as low as 31.25 µs | Requires IRT-capable hardware (specialized ASIC), synchronized time base, and planned topology |

PROFINET send clocks are multiples of 31.25 µs; update times are derived from the send clock multiplied by a reduction ratio.

#### Conformance Classes

| Conformance Class | Scope |
| --- | --- |
| CC-A | Basic functionality for IO-Devices and controllers; RT communication |
| CC-B | Adds extended network diagnostics (for example SNMP, LLDP topology) |
| CC-C | Adds IRT and synchronization for motion applications |

#### Device Identification and Naming

PROFINET IO-Devices are addressed by a **station name** (a DNS-conformant name) assigned through the **Discovery and Configuration Protocol (DCP)**, then resolved to an IP address. Cell designs that use tool changers need a clear naming scheme because swapping a physical tool can change which device answers to which name. Many controllers support **name assignment by topology (LLDP neighbor)** so a replacement device receives its name automatically from its port position.

#### Application Relation and Communication Relations

When a controller connects to a device, it establishes an **Application Relation (AR)** that contains several **Communication Relations (CR)**:

- **IO CR**: carries cyclic input and output data.
- **Alarm CR**: carries diagnostic alarms and process alarms.
- **Record Data CR**: carries acyclic read/write requests over RPC/UDP.

Modules and sub-modules defined in the **GSDML** file map to slots and sub-slots, each with a data length.

#### Fast Start-Up for Tool Changing

Robot tool changers disconnect and reconnect devices frequently, so device start-up time directly affects cycle time. PROFINET offers **Fast Start-Up (FSU)** (prioritized start-up) with the goal of bringing a device from power-on to cyclic data exchange in well under a second (the specification target is on the order of 500 ms or less). FSU relies on pre-configured IP and name information stored in the controller and a reduced handshake. Achievable times vary by device and controller.

Additional relevant features:

- **Dynamic Reconfiguration**: changes the number of IO-Devices or sub-modules at runtime without re-downloading the whole project.
- **Shared Device**: lets two controllers (for example a PLC and a robot controller) access different sub-modules of one device.
- **PROFIsafe**: black-channel functional safety protocol over PROFINET (IEC 61784-3).
- **PROFIenergy**: standardized power-saving commands for idle devices.
- **Media Redundancy Protocol (MRP)** (IEC 62439-2): ring redundancy with typical recovery on the order of 200 ms; **MRPD** (in IRT) provides bumpless redundancy.

#### Example: Cyclic Interface Handshake in IEC 61131-3 Structured Text

The following is a generic pattern for a PROFINET-connected gripper module. Variable names and bit positions are **illustrative**; map them to the actual GSDML module layout.

```pascal
TYPE GripperOut :
STRUCT
    Control   : WORD;   // bit0 = Enable, bit1 = Close, bit2 = Open, bit3 = ResetFault
    TargetPos : INT;    // target position, device units
    Force     : USINT;  // grip force setpoint, percent
END_STRUCT
END_TYPE

TYPE GripperIn :
STRUCT
    Status    : WORD;   // bit0 = Ready, bit1 = Closed, bit2 = Open, bit3 = Fault, bit4 = PartDetected
    ActPos    : INT;
    FaultCode : UINT;
END_STRUCT
END_TYPE

VAR
    gOut : GripperOut;     // mapped to PROFINET output process image
    gIn  : GripperIn;      // mapped to PROFINET input process image
    ioOk : BOOL;           // IO-Device diagnostic: AR established, no module fault
    cmdClose : BOOL;
    cmdOpen  : BOOL;
    wdTimer  : TON;
END_VAR

// Safe command arbitration
IF NOT ioOk OR gIn.Status.3 THEN                 // communication lost or fault
    gOut.Control := 16#0000;                      // drop enable
ELSIF cmdClose AND NOT cmdOpen THEN
    gOut.Control := 16#0003;                      // Enable + Close
ELSIF cmdOpen AND NOT cmdClose THEN
    gOut.Control := 16#0005;                      // Enable + Open
ELSE
    gOut.Control := 16#0001;                      // Enable only (hold)
END_IF;

// Command-to-feedback supervision
wdTimer(IN := (cmdClose AND NOT gIn.Status.1) OR (cmdOpen AND NOT gIn.Status.2),
        PT := T#2S);
IF wdTimer.Q THEN
    // raise motion-complete timeout alarm
END_IF;
```

**Output**: the gripper is only enabled when the IO connection is healthy and no device fault is present, and a time-out alarm is raised if the commanded motion does not reach its feedback state within 2 seconds. Bit-level struct access syntax depends on the PLC runtime; some require explicit bit masks.

### EtherNet/IP

#### Principle

EtherNet/IP (Ethernet Industrial Protocol; the "IP" stands for Industrial Protocol, not Internet Protocol) is managed by ODVA and implements the **Common Industrial Protocol (CIP)** on top of standard TCP/IP and UDP/IP. CIP provides an object-oriented model shared with DeviceNet and ControlNet, so a device is described as a set of **objects** with **attributes** and **services**.

#### Transport Layers

| Messaging type | Transport | Port | Use |
| --- | --- | --- | --- |
| Explicit messaging (UCMM, Class 3) | TCP | 44818 | Parameter reads/writes, configuration, diagnostics |
| Implicit messaging (Class 0/1) | UDP | 2222 | Cyclic I/O data (producer/consumer) |
| Encapsulation / ListIdentity | UDP and TCP | 44818 | Device discovery |

Implicit I/O is usually sent as **multicast or unicast** UDP. Multicast needs correct **IGMP snooping** configuration on managed switches; otherwise cyclic traffic floods every port.

#### Connection Model

An EtherNet/IP I/O connection is opened with the CIP **Forward_Open** service. Important parameters:

| Parameter | Meaning |
| --- | --- |
| RPI (Requested Packet Interval) | Cyclic update period for each direction; commonly 1 ms to tens of ms in practice, depending on device capability |
| Connection Timeout Multiplier | Number of missed packets before the connection times out (RPI multiplied by the multiplier gives the timeout) |
| Connection Path | Points to the target **Assembly Object** instances (configuration, input, output) |
| Transport class / trigger | Cyclic, change-of-state, or application-triggered |

Cyclic data lives in **Assembly Object (class 0x04)** instances. A typical device exposes an input assembly, an output assembly, and a configuration assembly; the numeric instance values (often 100, 150, 151 in generic examples) are device specific and come from the EDS file.

#### Core CIP Objects

| Class | Code | Role |
| --- | --- | --- |
| Identity | 0x01 | Vendor ID, device type, product code, revision, serial number, status |
| Message Router | 0x02 | Routes explicit requests to objects |
| Assembly | 0x04 | Groups attributes into cyclic data blocks |
| Connection Manager | 0x06 | Handles Forward_Open and Forward_Close |
| TCP/IP Interface | 0xF5 | IP configuration |
| Ethernet Link | 0xF6 | Link-level statistics and port status |

#### Key Features

- **Device Level Ring (DLR)**: a single-ring topology for devices with two embedded switch ports; a ring supervisor detects a break and restores communication, typically within milliseconds to tens of milliseconds (device dependent).
- **QuickConnect**: a CIP feature that speeds up device start-up and connection establishment after power-up or hot-plug, aimed at applications such as robot tool changers. Start-up times on the order of a few hundred milliseconds are the stated goal; real figures depend on the product.
- **CIP Sync / CIP Motion**: time synchronization via IEEE 1588 (PTP) and motion profiles for synchronized axes.
- **CIP Safety**: black-channel safety protocol (IEC 61784-3) that coexists with standard traffic on the same network.
- **CIP Security**: authentication, encryption, and integrity for EtherNet/IP devices.

#### Example: Explicit Message to Read Identity (Python, pycomm3)

```python
from pycomm3 import CIPDriver, Services

# Read all attributes of the Identity object (class 0x01, instance 1)
with CIPDriver("192.168.1.50") as drv:
    reply = drv.generic_message(
        service=Services.get_attributes_all,
        class_code=0x01,
        instance=1,
        connected=False,
        unconnected_send=False,
        route_path=False,
    )
    print(reply)
```

**Note**: the keyword arguments of `generic_message` are version dependent in `pycomm3`; consult the installed version's documentation. This message type is acyclic (explicit) and does not create an I/O connection.

#### Example: Wireshark Display Filters

| Filter | Purpose |
| --- | --- |
| `enip` | All EtherNet/IP encapsulation traffic |
| `cip` | CIP service and object decoding |
| `udp.port == 2222` | Implicit cyclic I/O |
| `cipcm` | Connection manager (Forward_Open / Forward_Close) |

### IO-Link

#### Principle

IO-Link (IEC 61131-9, Single-drop Digital Communication Interface, SDCI) is a point-to-point serial link between an **IO-Link master** port and one **IO-Link device**. The master acts as a gateway between the devices and the upper fieldbus. It is the standard "last meter" for sensors, valves, grippers, and vacuum generators on end-effectors.

**Key Points**

- Uses a standard, unshielded 3-wire connection with up to 20 m cable length: `L+` (24 V), `L−` (0 V), and `C/Q` (communication and switching line).
- Backward compatible: if a port is not configured for IO-Link, it falls back to **SIO mode** (standard digital I/O), so a device can be used as an ordinary switching sensor.
- Devices are **automatically parameterized and replaced** through the master's Data Storage mechanism, which holds a copy of device parameters.

#### Physical Layer and Port Classes

| Port Class | Pins used | Notes |
| --- | --- | --- |
| Class A (Type A) | Pin 1 `L+`, Pin 3 `L−`, Pin 4 `C/Q`; pins 2 and 5 are user-defined (second signal or unused) | Most common; the spec requires the master to supply a minimum current on `L+` (typically 200 mA minimum, many masters provide more) |
| Class B (Type B) | Same as A, plus Pin 2 and Pin 5 for auxiliary power | Provides a separate, switchable or isolated power supply for actuators (valves, motors) |

Connectors are typically M12 (A-coded, 4 or 5 pin) or M8 for compact devices. Check the datasheet for power limits, since many grippers and valves exceed the minimum current and use Class B or a separate supply.

#### Transmission Rates and Cycle Time

| Mode | Baud rate | Typical minimum cycle time |
| --- | --- | --- |
| COM1 | 4.8 kbaud | about 18 ms |
| COM2 | 38.4 kbaud | about 2.3 ms |
| COM3 | 230.4 kbaud | about 0.4 ms |

Each UART character uses 11 bits (start, 8 data, parity, stop). A rough lower bound on the M-sequence duration is:

$$T_{seq} \approx (N_M + N_D)\cdot 11 \cdot t_{bit} + t_{A} + t_{idle}$$

where $N_M$ and $N_D$ are the master and device message lengths in bytes, $t_{bit} = 1/\text{baud}$, $t_A$ is the device response delay, and $t_{idle}$ is the inter-message idle time. The exact timing rules are defined in the specification; this expression is an engineering approximation [Inference].

**Example**

At COM3, $t_{bit} \approx 4.34\ \mu s$. For $N_M + N_D = 6$ bytes, the character time is $6 \cdot 11 \cdot 4.34 \approx 287\ \mu s$. Adding delays gives a figure consistent with the 400 µs minimum cycle quoted for COM3 devices. A device declares its own minimum cycle time, and the master schedules at or above it.

#### Data Types

| Data class | Description | Typical use in EOAT |
| --- | --- | --- |
| Process Data (PD) | Cyclic; up to 32 bytes per direction per device | Open/close commands, position, part-present, vacuum level |
| On-request Data (ISDU) | Acyclic read/write of parameters by Index and Subindex | Grip force, speed profile, teach positions, serial number |
| Events | Device-initiated messages (warnings, errors) | Under-voltage, overtemperature, wear, vacuum leakage |
| Value Status | Validity flag for process data | Qualifies a sensor value as valid or not |

#### Standard ISDU Indexes

| Index (hex) | Content |
| --- | --- |
| 0x0002 | System Command (for example device reset, restore factory settings, parameter download start and end) |
| 0x0010 | Vendor Name |
| 0x0011 | Vendor Text |
| 0x0012 | Product Name |
| 0x0013 | Product ID |
| 0x0014 | Product Text |
| 0x0015 | Serial Number |
| 0x0016 | Hardware Revision |
| 0x0017 | Firmware Revision |
| 0x0018 | Application Specific Tag (user-assigned, useful as a tool identifier) |
| 0x0024 | Device Status |
| 0x0025 | Detailed Device Status |

Indexes from 0x0040 upward are typically vendor specific; the **IODD** file defines them.

#### Master Startup Sequence

1. The master sends a **wake-up** pulse on `C/Q`.
2. The master attempts communication at COM3, then COM2, then COM1 until the device responds.
3. The master reads the **Direct Parameter Page** (vendor ID, device ID, minimum cycle time, process data lengths, revision ID).
4. The master compares identity against the configured expectation (inspection level: none, type-compatible, or identical).
5. Optional parameter download from Data Storage.
6. The port enters **OPERATE**, and cyclic process data begins.

#### Data Storage and Tool Change

When a device is replaced, the master can download the stored parameter set into the new device automatically. For tool-changing cells, this lets multiple physically identical grippers share a configuration, and the 0x0018 application tag can identify which tool is mounted.

**Note**: Data Storage only works if the replacement device has compatible Vendor ID and Device ID and the master is configured to enable it.

#### IO-Link Safety and Wireless

- **IO-Link Safety**: an extension that adds functional safety (black-channel principle) to IO-Link devices, with a safety-capable master.
- **IO-Link Wireless**: a 2.4 GHz wireless variant of SDCI intended for applications where wiring is impractical (for example rotating or frequently exchanged tooling). Latency and device count are lower and more constrained than wired IO-Link, and behavior varies by implementation.

#### How an IO-Link Master Presents Devices to the Upper Fieldbus

| Upper fieldbus | Typical presentation |
| --- | --- |
| PROFINET | Each port as a sub-module in the GSDML; process data in cyclic IO, ISDU via record data (index 0xB000 range is commonly used by masters for ISDU access, per the IO-Link Integration profile) |
| EtherNet/IP | Process data in assembly instances; ISDU via explicit messages to vendor-defined objects or Add-On Profiles |
| EtherCAT | Process data via PDOs; ISDU via CoE objects or a mailbox function block |

The exact mapping of ISDU access depends on the master vendor and integration profile. Verify against the master's manual.

### Protocol Comparison

| Attribute | EtherCAT | PROFINET IO | EtherNet/IP | IO-Link |
| --- | --- | --- | --- | --- |
| Topology | Line, tree, ring | Line, star, ring (MRP), tree | Star, line, ring (DLR) | Point-to-point |
| Switches required | No (slaves forward frames) | Yes for RT (switch or integrated switch in device) | Yes (managed switch recommended) | No (master ports) |
| Typical cycle time | 31.25 µs to 10 ms | 250 µs to 512 ms (RT), down to 31.25 µs (IRT) | 1 ms to hundreds of ms (RPI) | 0.4 ms to 18 ms per port |
| Synchronization | Distributed Clocks | IRT time sync | CIP Sync (PTP) | Not synchronized across ports |
| Safety layer | FSoE | PROFIsafe | CIP Safety | IO-Link Safety |
| Redundancy | Cable redundancy (ring) | MRP, MRPD | DLR | None at link level |
| Tool-change support | Hot Connect | Fast Start-Up, Dynamic Reconfiguration | QuickConnect | Auto device replacement (Data Storage) |
| Description file | ESI | GSDML | EDS | IODD |
| Ecosystem fit | Beckhoff, many motion vendors | Siemens, many robot OEMs | Rockwell, many robot OEMs | Vendor-neutral sensor/actuator layer |

Cycle time ranges are indicative; achievable values depend on device hardware, master capability, and network load.

### Integration with Tool Changers

A robot tool changer passes power, signal, and network connections across a mechanical coupling (commonly ISO 9409-1 flange interfaces on the robot side). The communication design affects both reliability and cycle time.

**Design considerations**

- **Contact count and type**: Ethernet through changer contacts needs shielded, impedance-controlled paths (often M12 D-coded for 100 Mbit/s, X-coded for Gigabit). Some changers offer pass-through modules for Ethernet, others only discrete signals, which pushes the design toward IO-Link or a local IO-Link master.
- **Hot-plug behavior**: Tools connect and disconnect with power applied. Check each protocol's feature: EtherCAT Hot Connect, PROFINET Fast Start-Up and Dynamic Reconfiguration, EtherNet/IP QuickConnect, IO-Link automatic re-establishment.
- **Tool identification**: Use device identity data (IO-Link 0x0018 tag, RFID reader, or tool-side IO-Link master with a configured identity) so the controller can verify the correct tool is mounted before enabling motion.
- **Power budget**: Count the current of each tool and compare it with the contact rating. Separate actuator power (Class B or dedicated pins) from logic power to avoid brown-outs.
- **Safety signals**: Lock-state sensing and tool-present signals on changers are often safety-relevant. Use safe channels (hardwired dual-channel or a safety fieldbus) as required by the risk assessment.

### Cabling, Grounding, and EMC for Robot-Mounted Tooling

- **Flex life**: robot cables must be rated for continuous flexing and torsion (high-flex, torsion-rated cable). Standard patch cable fails prematurely in dress packs.
- **Shielding**: terminate Ethernet shields at connector housings with 360° contact. Avoid pigtail terminations. For IO-Link, the cable is typically unshielded, but shielded cable is allowed and can help in electrically noisy cells.
- **Cable length**: Ethernet copper segments are limited to 100 m between nodes; IO-Link to 20 m. Keep EOAT runs much shorter in practice.
- **Segregation**: separate communication cables from servo motor power cables or use shielded, separated channels inside the dress pack.
- **Connectors**: use IP65/IP67/IP69K-rated M12 or M8 connectors where washdown or coolant is present, and use strain relief near the tool flange.
- **Grounding**: define one clear equipotential bonding strategy between the robot base, tool, and cell frame, and keep shield and protective-earth paths distinct.

### Safety Over Fieldbus

All four ecosystems support functional safety through a **black channel** approach, in which the safety protocol treats the underlying network as untrusted and adds its own CRC, sequence counters, time-outs, and addressing.

| Protocol | Safety layer | Standard family |
| --- | --- | --- |
| EtherCAT | FSoE (Safety over EtherCAT) | IEC 61784-3 |
| PROFINET | PROFIsafe | IEC 61784-3 |
| EtherNet/IP | CIP Safety | IEC 61784-3 |
| IO-Link | IO-Link Safety | IO-Link Safety System Extensions |

For EOAT, typical safety functions include safe torque off for powered grippers, safe monitoring of changer lock state, and safe release/hold behavior of a gripper on power loss. Achieving a required performance level or SIL (for example under ISO 13849-1 or IEC 62061) requires a documented risk assessment and certified components; this reference does not substitute for that process.

### Selection Guidance

| Scenario | Likely fit |
| --- | --- |
| Servo gripper or spindle tool needing coordinated motion with the robot | EtherCAT (Distributed Clocks) or PROFINET IRT, depending on controller |
| PLC-centric cell with Siemens controller | PROFINET, with IO-Link master for pneumatic and sensor tooling |
| Rockwell PLC cell | EtherNet/IP, with IO-Link master or direct EtherNet/IP gripper |
| Low-cost pneumatic gripper with a few sensors | IO-Link devices behind a single master |
| Frequent tool changing | Protocol with fast start-up (FSU, QuickConnect, Hot Connect) plus a tool-side IO-Link master |
| Retrofit with minimal wiring through a rotary joint | IO-Link or EtherCAT P to reduce conductor count |
| Mixed-vendor integration | IO-Link at the device layer isolates the tool from the upper fieldbus choice |

### Commissioning and Troubleshooting

**Procedure**

1. **Verify physical layer**: link LEDs, cable continuity, connector seating, shield bonding.
2. **Verify identity**: device appears in the engineering tool scan with expected Vendor ID, Device ID, and revision.
3. **Match description file**: confirm the ESI, GSDML, EDS, or IODD version corresponds to the device firmware.
4. **Check addressing and naming**: PROFINET station names, EtherNet/IP IP addresses, EtherCAT station aliases, IO-Link port assignment.
5. **Check state**: EtherCAT must reach Op; PROFINET AR established with no module diff; EtherNet/IP connection status OK; IO-Link port in OPERATE.
6. **Validate data mapping**: toggle outputs, watch inputs, confirm byte order and bit positions.
7. **Test fault behavior**: unplug the tool, cut power, and verify the safe reaction and recovery.
8. **Measure timing**: capture cycle times and jitter with a protocol analyzer.

**Common faults**

| Symptom | Probable cause |
| --- | --- |
| EtherCAT stuck in Safe-Op | PDO mapping mismatch, missing sync configuration, device error flag |
| EtherCAT working counter mismatch | Slave missing or in wrong state, cable fault |
| PROFINET module diff | Configured modules differ from actual hardware or wrong GSDML version |
| PROFINET device not found | Station name not assigned or duplicated |
| EtherNet/IP connection timeout | RPI too low for device, multicast flooding, IGMP misconfiguration, duplicate IP |
| IO-Link port in PREOPERATE or fault | Identity mismatch under strict inspection level, cable too long, insufficient supply |
| Intermittent dropouts only when the arm moves | Cable flex fatigue, connector shield failure |

**Useful analysis tools**: Wireshark (with `ecat`, `pn_rt`, `enip`, `cip` dissectors), vendor engineering suites, protocol testers, and IO-Link master web interfaces.

### Conclusion

Fieldbus selection for end-effectors balances three layers: the upper control network (EtherCAT, PROFINET, or EtherNet/IP) that must match the robot and PLC ecosystem, the tool-change interface that dictates start-up behavior and available conductors, and the device layer (IO-Link) that gives vendor-neutral, parameterizable, diagnosable access to grippers, valves, and sensors. A tool-side IO-Link master combined with an upper fieldbus gateway is a widely used pattern because it reduces the conductor count through the changer and decouples tool design from the fieldbus choice.

### Related Topics

- Tool changer electrical interfaces and pass-through modules
- IO-Link master configuration and IODD integration
- CiA 402 drive profile for servo grippers
- EtherCAT Distributed Clocks and synchronization tuning
- PROFINET IRT planning and topology engineering
- CIP Motion and CIP Sync
- Functional safety (FSoE, PROFIsafe, CIP Safety, IO-Link Safety)
- Time-Sensitive Networking (TSN) and OPC UA FX
- Industrial network cybersecurity (IEC 62443, CIP Security)
- Cable selection and EMC for dress-pack routing