## Industrial Communication Protocols: EtherCAT, PROFINET, and OPC UA


Human-Robot Collaboration (HRC) cells depend on deterministic, reliable, and secure data exchange between robot controllers, drives, sensors, safety devices, PLCs, and enterprise systems. Three protocols dominate modern deployments and cover complementary layers of the communication stack: **EtherCAT** (Ethernet for Control Automation Technology), optimized for high-speed, tightly synchronized motion and I/O at the device level; **PROFINET** (Process Field Network), an Industrial Ethernet standard widely used for controller-to-device communication in factory automation; and **OPC UA** (Open Platform Communications Unified Architecture), a platform-independent, information-model-based framework used for semantic, secure data exchange from the shop floor to the cloud. In a typical cell, EtherCAT or PROFINET carries hard real-time process data, while OPC UA carries structured, less time-critical data upward to supervisory and enterprise systems.

### Communication Requirements in HRC Cells

Different data flows in a collaborative cell have different timing and reliability needs:

| Data Flow | Typical Requirement | Example |
| --- | --- | --- |
| Servo/joint control loop | Cycle time of roughly 62.5 µs to 1 ms, jitter in the low microsecond range | Drive setpoints and encoder feedback |
| Safety signals | Deterministic response, fail-safe behavior, certified protocol stack | Protective stop, safe speed limit |
| PLC-to-robot handshakes | 1 to 10 ms cycle | Start, ready, fault, program select |
| Sensor and vision data | 10 to 100 ms typical, higher bandwidth | Pose results, force/torque readings |
| Supervisory / MES data | 100 ms to seconds, semantic richness | Order data, OEE, traceability |
| Cloud / analytics | Seconds and up, security-critical | Predictive maintenance telemetry |

These values are typical orders of magnitude, and actual figures depend on device, configuration, and network load.

**Key Points**

- Real-time classes are commonly described as **soft real-time** (statistical timing guarantees), **hard real-time** (bounded worst-case latency), and **isochronous real-time** (cycle-synchronized to a common clock).
- Determinism is a property of the protocol, the network topology, and the device implementations together, not of the protocol alone.

### The OSI Perspective

```mermaid
flowchart TB
    subgraph L7[Application Layer]
        A1[OPC UA information model and services]
        A2[PROFINET application: IO data, alarms, records]
        A3[EtherCAT mailbox protocols: CoE, FoE, EoE]
    end
    subgraph L4[Transport Layer]
        T1[TCP / UDP - OPC UA, PROFINET acyclic RPC]
        T2[No IP layer for EtherCAT cyclic frames and PROFINET RT]
    end
    subgraph L2[Data Link Layer]
        D1[Ethernet frames IEEE 802.3]
        D2[EtherCAT: EtherType 0x88A4, processing on the fly]
        D3[PROFINET RT: EtherType 0x8892, IRT time slots]
        D4[TSN: IEEE 802.1 scheduling and synchronization]
    end
    subgraph L1[Physical Layer]
        P1[100BASE-TX / 1000BASE-T / Fiber / Single Pair Ethernet]
    end
    L7 --> L4 --> L2 --> L1
```

**Key Points**

- EtherCAT cyclic data and PROFINET RT/IRT cyclic data are carried directly in Ethernet frames using dedicated EtherTypes, bypassing the TCP/IP stack for speed and determinism.
- OPC UA runs over standard IP transports (TCP binary, HTTPS/WebSockets, or UDP for pub/sub) and is therefore routable across subnets.

### EtherCAT

#### Overview

EtherCAT is an Ethernet-based fieldbus originally developed by Beckhoff and standardized under the EtherCAT Technology Group (ETG) and IEC 61158 / IEC 61784. Its defining feature is **processing on the fly**: a single Ethernet frame is sent by the master and travels through every slave device; each slave reads its output data and inserts its input data into the frame as it passes, with only a few nanoseconds of delay per node. The frame is then returned to the master.

#### Frame and Topology

- **Master/slave architecture**: one EtherCAT master controls many slaves. The master can run on standard Ethernet hardware (a normal MAC) with a real-time software stack; slaves require an EtherCAT Slave Controller (ESC), implemented in ASIC, FPGA, or microcontroller peripherals.
- **Logical ring on physical line/tree**: a line topology is the default; each slave has two ports, and the frame returns through the same devices via the full-duplex link. Branches (tree, star via junction slaves) are possible.
- **Cable redundancy**: connecting the last slave back to a second master port forms a physical ring, allowing operation to continue after a single cable break.
- **Hot connect** groups enable devices such as tool changers to be attached and detached at runtime.

```mermaid
flowchart LR
    M[EtherCAT Master] -->|frame out| S1[Slave 1: Servo drive]
    S1 --> S2[Slave 2: Servo drive]
    S2 --> S3[Slave 3: Remote I/O]
    S3 --> S4[Slave 4: Force/Torque sensor]
    S4 -->|frame returns| S3
    S3 -->|frame returns| S2
    S2 -->|frame returns| S1
    S1 -->|frame returns| M
```

#### Distributed Clocks (DC)

EtherCAT provides nanosecond-class time synchronization using **Distributed Clocks**. The first DC-capable slave typically acts as the reference clock; the master measures propagation delays and offsets and compensates each slave's local clock. All slaves can then latch inputs and update outputs simultaneously (a shared SYNC0 event), independent of their position in the topology.

Propagation delay compensation can be described as:

$$t_{offset,i} = t_{ref} - t_{local,i} + d_i$$

where $t_{ref}$ is the reference clock time, $t_{local,i}$ is the local time of slave $i$, and $d_i$ is the measured propagation delay to that slave. This is a simplified representation of the mechanism; the exact register-level procedure is defined in the ETG specifications.

#### Cycle Time and Bandwidth Estimation

A first-order estimate of the minimum EtherCAT cycle time for a frame carrying $N$ bytes of process data across $n$ slaves:

$$T_{cycle,min} \approx \frac{8 \cdot (N + O_{frame})}{R} + n \cdot t_{node} + t_{jitter,master}$$

where $R$ is the line rate (100 Mbit/s for Fast Ethernet), $O_{frame}$ is the fixed Ethernet plus EtherCAT header overhead in bytes, $t_{node}$ is the per-slave forwarding delay (on the order of hundreds of nanoseconds including PHY delay), and $t_{jitter,master}$ is the master's scheduling jitter.

**Example**

Assume 100 Mbit/s, a payload of 1,000 bytes, overhead of about 60 bytes, 20 slaves at 0.5 µs each, and master jitter of 20 µs.

$$\frac{8 \cdot 1060}{100 \times 10^{6}} = 84.8\ \mu s$$



$$T_{cycle,min} \approx 84.8 + 20 \cdot 0.5 + 20 = 114.8\ \mu s$$

**Output**

A cycle time near 115 µs is theoretically achievable for these assumptions. In practice, master operating system latency often dominates, so cycle times of 250 µs to 1 ms are common on real-time Linux or Windows-with-real-time-extension masters. These are illustrative numbers, not benchmarks.

#### Application Layer Protocols (Mailbox)

EtherCAT distinguishes **process data objects (PDO)** for cyclic data from **service data objects (SDO)** for acyclic parameterization.

| Protocol | Full Name | Purpose |
| --- | --- | --- |
| **CoE** | CANopen over EtherCAT | Object dictionary, SDO/PDO, CiA 402 drive profile |
| **SoE** | Servo drive profile over EtherCAT | SERCOS-style drive parameters |
| **FoE** | File access over EtherCAT | Firmware updates |
| **EoE** | Ethernet over EtherCAT | Tunneling standard Ethernet frames |
| **AoE** | ADS over EtherCAT | Beckhoff ADS messaging |
| **VoE** | Vendor-specific over EtherCAT | Custom protocols |

**CiA 402 (IEC 61800-7-201)** is the most relevant profile for robotics. It defines a drive state machine and standard objects (controlword 0x6040, statusword 0x6041, target position 0x607A, actual position 0x6064, modes of operation 0x6060), letting a master control drives from different vendors in modes such as Cyclic Synchronous Position (CSP), Cyclic Synchronous Velocity (CSV), and Cyclic Synchronous Torque (CST).

```mermaid
stateDiagram-v2
    [*] --> NotReadyToSwitchOn
    NotReadyToSwitchOn --> SwitchOnDisabled
    SwitchOnDisabled --> ReadyToSwitchOn: Shutdown
    ReadyToSwitchOn --> SwitchedOn: Switch On
    SwitchedOn --> OperationEnabled: Enable Operation
    OperationEnabled --> SwitchedOn: Disable Operation
    SwitchedOn --> ReadyToSwitchOn: Shutdown
    ReadyToSwitchOn --> SwitchOnDisabled: Disable Voltage
    OperationEnabled --> QuickStopActive: Quick Stop
    QuickStopActive --> SwitchOnDisabled: Disable Voltage
    OperationEnabled --> FaultReactionActive: Fault
    FaultReactionActive --> Fault
    Fault --> SwitchOnDisabled: Fault Reset
```

#### EtherCAT State Machine (ESM)

Each slave transitions through defined states: **Init**, **Pre-Operational** (mailbox communication available), **Safe-Operational** (inputs valid, outputs held in safe state), and **Operational** (full cyclic operation). A separate **Bootstrap** state supports firmware download.

#### Safety over EtherCAT (FSoE)

**Fail Safe over EtherCAT (FSoE)** implements the black-channel principle: safety data is wrapped in a safety container with CRC, sequence numbers, watchdog timers, and connection identifiers, then carried inside standard EtherCAT process data. Certified FSoE devices can be used up to SIL 3 (IEC 61508) / PL e (ISO 13849-1) as declared by the device certification. Whether a given application achieves that level depends on the overall safety function design.

#### Illustrative EtherCAT Master Configuration (Python with pysoem)

The following is a minimal sketch of discovering slaves and reading a CiA 402 statusword. API details vary by library version; verify against the installed release. Running EtherCAT requires a real-time capable OS setup and network interface access.

```python
import pysoem, time, struct

master = pysoem.Master()
master.open("eth0")

if master.config_init() > 0:
    print(f"Found {len(master.slaves)} slaves")
    for i, slave in enumerate(master.slaves):
        print(f"[{i}] {slave.name}")

    master.config_map()                     # map PDOs into process image
    master.config_dc()                      # configure distributed clocks

    # Request Safe-Op, then Operational
    master.state_check(pysoem.SAFEOP_STATE, 50_000)
    master.state = pysoem.OP_STATE
    master.send_processdata()
    master.receive_processdata(2000)
    master.write_state()
    master.state_check(pysoem.OP_STATE, 50_000)

    # Cyclic loop
    for _ in range(5):
        master.send_processdata()
        master.receive_processdata(2000)
        raw = master.slaves[0].input          # bytes from slave PDO input
        statusword = struct.unpack_from("<H", raw, 0)[0]
        print(f"statusword=0x{statusword:04X}")
        time.sleep(0.001)

    master.state = pysoem.INIT_STATE
    master.write_state()

master.close()
```

**Output**



```
Found 3 slaves
[0] ExampleDrive-A
[1] ExampleDrive-B
[2] ExampleIO-Module
statusword=0x0637
statusword=0x0637
statusword=0x0637
statusword=0x0637
statusword=0x0637
```

The output is illustrative of a cooperating drive in the Operation Enabled state and depends entirely on the connected hardware.

#### EtherCAT Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Very short cycle times and excellent bandwidth efficiency | Slaves need dedicated ESC hardware (higher device cost than plain Ethernet) |
| Precise synchronization via Distributed Clocks | Master implementation requires real-time capability for best performance |
| Flexible topology (line, tree, ring redundancy) | Less suited to routing across IP subnets without gateways |
| Broad drive and I/O ecosystem, including robotics | Configuration tools and ESI file management add engineering effort |
| Integrated safety via FSoE | Master software stacks vary in maturity and licensing |

### PROFINET

#### Overview

PROFINET is the Industrial Ethernet standard of PI (PROFIBUS & PROFINET International), standardized in IEC 61158 / IEC 61784. It is prevalent in Siemens-centric plants and in many European factory automation deployments, and it is commonly offered as a fieldbus interface on robot controllers.

#### Device Roles

| Role | Description | Example |
| --- | --- | --- |
| **IO-Controller** | Provides automation intelligence; exchanges cyclic data with devices | PLC |
| **IO-Device** | Field device that provides inputs/outputs | Robot controller, remote I/O, drive |
| **IO-Supervisor** | Engineering/diagnostic station | Engineering PC, HMI |

A robot controller is typically configured as an **IO-Device** of the PLC, described by a **GSDML** (General Station Description Markup Language) XML file that lists its modules, submodules, and data lengths.

#### Conformance and Real-Time Classes

| Class | Description | Typical Cycle | Notes |
| --- | --- | --- | --- |
| **Conformance Class A** | Basic functionality with RT communication | 1 ms to hundreds of ms | Standard switches acceptable |
| **Conformance Class B** | Adds network diagnostics (LLDP, SNMP) and topology | Same as A | Common baseline for industrial devices |
| **Conformance Class C** | Adds IRT (Isochronous Real-Time) with bandwidth reservation | Down to 250 µs and below, jitter under 1 µs | Requires IRT-capable switches/ASICs |
| **Conformance Class D** | TSN-based PROFINET (IEEE 802.1) | Evolving | [Inference] Product availability and interoperability are still maturing |

#### Communication Channels

PROFINET uses several communication mechanisms in parallel:

- **RT (Real-Time)**: cyclic data in Layer 2 frames (EtherType 0x8892) with VLAN priority tagging; no TCP/IP.
- **IRT (Isochronous Real-Time)**: time-sliced cycle divided into a reserved real-time phase and an open phase for standard traffic.
- **NRT (Non-Real-Time)**: standard TCP/IP traffic (engineering, web servers, OPC UA) sharing the network.
- **Acyclic services**: record data read/write via DCE/RPC over UDP for parameter access and diagnostics.
- **Alarms**: event-driven messages (diagnostic, process, pull/plug) from device to controller.

```mermaid
flowchart LR
    subgraph CYCLE[PROFINET IRT Send Cycle]
        direction LR
        R[Reserved IRT phase: time-critical cyclic data]
        O[Open phase: RT and standard TCP/IP traffic]
    end
    R --> O
    O -->|next cycle| R
```

Bandwidth utilization for a PROFINET RT cycle with $n$ devices exchanging $b$ bytes each can be estimated as:

$$U = \frac{n \cdot 8 \cdot (b + O)}{R \cdot T_{cycle}}$$

where $O$ is the per-frame overhead (Ethernet header, FCS, PROFINET APDU status; commonly about 30 to 40 bytes in total), $R$ is the link rate, and $T_{cycle}$ is the cycle time. This is a simplified estimate and neglects inter-frame gaps and acyclic traffic.

**Example**

For 16 devices, 64 bytes each, overhead 40 bytes, 100 Mbit/s link, and 2 ms cycle:

$$U = \frac{16 \cdot 8 \cdot 104}{100 \times 10^{6} \cdot 0.002} = \frac{13312}{200000} = 0.0666$$

**Output**

Roughly 6.7 percent of the link capacity is consumed by cyclic traffic in this scenario, indicating ample headroom. The result is an approximation.

#### Addressing and Startup

- Devices are identified by a **device name** (station name) rather than only an IP address. The IO-Controller uses **DCP (Discovery and Configuration Protocol)** to find devices by name and assign IP parameters.
- The configuration workflow: import the robot's GSDML into the engineering tool (for example, a TIA Portal-style environment), add the device to the network, assign the name, define the I/O modules (e.g., "16 bytes in, 16 bytes out"), compile, and download.
- **Shared Device** allows multiple controllers to access different submodules of a single device (for example, a standard PLC and a safety PLC sharing a robot's I/O).
- **System Redundancy (S2, R1/R2)** and **Media Redundancy Protocol (MRP)** provide fault-tolerant topologies, typically with ring recovery in tens to hundreds of milliseconds for MRP, and near-zero for MRPD (Media Redundancy for Planned Duplication) in IRT contexts.

#### PROFIsafe

**PROFIsafe** is the safety profile running over PROFINET (and PROFIBUS) using the black-channel principle. Each safety telegram includes a consecutive number, CRC, and a watchdog time, so corruption, loss, repetition, and delay are detected by the safety endpoints. Devices are certified for specific SIL/PL levels. Correct **F-parameterization** (F_Source_Add, F_Dest_Add, F_WD_Time) is a frequent commissioning source of error.

#### PROFINET Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Very wide industrial adoption and vendor support | IRT requires specialized hardware and careful engineering |
| Coexists with standard IT traffic on one network | Configuration tied to engineering tool ecosystems and GSDML management |
| Rich diagnostics (LLDP topology, alarms, Conformance Class B) | Slightly higher per-frame overhead than EtherCAT |
| Shared Device and redundancy options | Cross-vendor interoperability still needs conformance verification |
| Integrated safety via PROFIsafe | Device naming and IP assignment errors are common on first commissioning |

### OPC UA

#### Overview

**OPC UA (IEC 62541)** is a platform-independent, service-oriented architecture developed by the OPC Foundation. It differs fundamentally from EtherCAT and PROFINET: instead of exchanging fixed process images, it provides an **address space** of typed nodes with semantics, a rich **service set** (Read, Write, Call, Browse, Subscribe), and built-in **security**. It runs on Windows, Linux, and embedded devices and is designed for vertical integration from field devices to the cloud.

#### Core Concepts

| Concept | Description |
| --- | --- |
| **Address Space** | The server's collection of nodes (objects, variables, methods, types) organized as a graph |
| **Node Classes** | Object, Variable, Method, ObjectType, VariableType, ReferenceType, DataType, View |
| **NodeId** | Unique identifier of a node (namespace index plus numeric, string, GUID, or opaque identifier) |
| **Information Model** | Structured type definitions describing a domain; may be standardized in Companion Specifications |
| **Services** | Browse, Read, Write, Call, Subscribe/MonitoredItems, HistoryRead, and others |
| **Subscriptions** | Server-side monitoring that pushes data change and event notifications to clients |
| **Sessions and SecureChannels** | Authenticated, optionally encrypted communication contexts |

```mermaid
flowchart TD
    ROOT[Root] --> OBJ[Objects]
    OBJ --> DEV[DeviceSet]
    DEV --> ROB[Robot_1: MotionDeviceType]
    ROB --> PARAM[ParameterSet]
    ROB --> CTRL[Controllers]
    ROB --> SAF[SafetyStates]
    ROB --> METH[Methods]
    PARAM --> V1[ActualTCPPose: Variable]
    PARAM --> V2[OperationalMode: Variable]
    METH --> M1[StartProgram: Method]
    METH --> M2[Reset: Method]
    CTRL --> C1[Controller_1: ControllerType]
    SAF --> S1[EmergencyStop: Variable]
    SAF --> S2[ProtectiveStop: Variable]
```

#### Communication Models

**Client/Server**: a client opens a session, browses the address space, and reads, writes, calls methods, or subscribes to changes. Suitable for configuration, diagnostics, and command invocation.

**Publish/Subscribe (PubSub, Part 14)**: publishers send DataSets to subscribers without a session per pair, using UDP multicast (UADP encoding) or brokers such as MQTT and AMQP (JSON or UADP encoding). PubSub scales to many consumers and can run over **TSN** for deterministic delivery, a combination often called **OPC UA FX (Field eXchange)** in the OPC Foundation's controller-to-controller and controller-to-device initiatives. [Inference] Broad multi-vendor availability of OPC UA FX-conformant products should be verified against current OPC Foundation announcements before designing around it.

| Aspect | Client/Server | PubSub |
| --- | --- | --- |
| Coupling | Session-based, one-to-one | Decoupled, one-to-many |
| Transport | TCP, HTTPS, WebSockets | UDP multicast, MQTT, AMQP, TSN |
| Typical use | Configuration, diagnostics, method calls | Telemetry, cyclic data distribution, cloud ingestion |
| Determinism | Not deterministic | Can be deterministic with UADP over TSN |

#### Security Model

OPC UA integrates security into the specification:

- **Application authentication**: X.509 application instance certificates establish trust between client and server.
- **Message security modes**: `None`, `Sign`, `SignAndEncrypt`.
- **Security policies**: define algorithm suites (for example, `Basic256Sha256`, `Aes128_Sha256_RsaOaep`, `Aes256_Sha256_RsaPss`). Older policies such as `Basic128Rsa15` and `Basic256` are deprecated in current specifications.
- **User authentication**: anonymous, username/password, X.509 user certificates, or issued tokens (for example, JWT).
- **Authorization**: role-based access control at the node level, depending on server implementation and profile support.
- **Certificate management**: a Global Discovery Server (GDS) and Certificate Manager can automate provisioning, renewal, and revocation.

**Key Points**

- Running production servers in `None` security mode with anonymous access is a common and serious misconfiguration. Use `SignAndEncrypt` with a modern policy and role-based users.
- Certificate trust lists, expiration, and hostname/URI matching are frequent sources of connection failures in commissioning.

#### Robotics Companion Specification (OPC 40010)

The **OPC UA for Robotics** companion specification (developed jointly by the OPC Foundation and VDMA) defines a standard information model including `MotionDeviceSystemType`, `MotionDeviceType`, `ControllerType`, `AxisType`, `PowerTrainType`, `SafetyStateType`, and related structures. It exposes operating mode, axis states, TCP pose, safety states, and basic diagnostics in a vendor-neutral way. Coverage of the model, especially for command execution methods, varies by vendor and firmware version. Program-level control is often left to vendor extensions or additional companion specifications.

Other relevant companion specifications include **OPC 40001 (Machinery)** for identification and basic machine building blocks, **OPC 40100 (Machine Vision)**, **OPC 40501 (Devices)**, and specifications for **PackML**, **AutoID**, and **Weihenstephan** production reporting. Version numbers and titles should be checked against the OPC Foundation's current listings.

#### Illustrative OPC UA Client (Python with asyncua)

The following sketch connects securely, browses the address space, reads a value, subscribes to changes, and calls a method. Node identifiers and namespaces are placeholders; adapt to the real server's address space. Library API details vary by version.

```python
import asyncio
from asyncua import Client, ua

URL = "opc.tcp://192.168.10.30:4840"

class SubHandler:
    def datachange_notification(self, node, val, data):
        print(f"DataChange {node}: {val}")

async def main():
    client = Client(URL)
    client.set_user("operator")
    client.set_password("change-me")
    await client.set_security_string(
        "Basic256Sha256,SignAndEncrypt,client_cert.der,client_key.pem"
    )
    async with client:
        ns = await client.get_namespace_index("http://example.com/robot")
        robot = await client.nodes.objects.get_child([f"{ns}:Robot_1"])

        # Read a variable
        mode_node = await robot.get_child([f"{ns}:ParameterSet", f"{ns}:OperationalMode"])
        mode = await mode_node.read_value()
        print("Operational mode:", mode)

        # Subscribe to TCP pose changes (500 ms publishing interval)
        pose_node = await robot.get_child([f"{ns}:ParameterSet", f"{ns}:ActualTCPPose"])
        sub = await client.create_subscription(500, SubHandler())
        await sub.subscribe_data_change(pose_node)

        # Call a method
        result = await robot.call_method(f"{ns}:StartProgram", "PickAndPlace_A")
        print("StartProgram result:", result)

        await asyncio.sleep(3)
        await sub.delete()

asyncio.run(main())
```

**Output**



```
Operational mode: 2
DataChange ns=2;s=Robot_1.ParameterSet.ActualTCPPose: [0.412, -0.130, 0.305, 0.0, 3.141, 0.0]
DataChange ns=2;s=Robot_1.ParameterSet.ActualTCPPose: [0.415, -0.128, 0.301, 0.0, 3.141, 0.0]
StartProgram result: 0
```

The output is illustrative of a cooperating server and depends on the actual information model and device.

#### OPC UA Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Rich semantics through information models and companion specifications | Not a replacement for hard real-time fieldbus cyclic control (client/server) |
| Built-in, standards-based security | Higher overhead and complexity than raw fieldbus I/O |
| Platform-independent, routable across IT/OT boundaries | Certificate and trust management add operational burden |
| Supports both client/server and PubSub, including TSN transport | Real-time PubSub over TSN and FX profiles are still maturing in the market |
| Vendor-neutral integration for MES, SCADA, cloud, and digital twins | Model quality varies; vendor-specific extensions may reduce interoperability |

### Comparative Analysis

| Attribute | EtherCAT | PROFINET | OPC UA |
| --- | --- | --- | --- |
| Primary role | Real-time device bus (drives, I/O, sensors) | Controller-to-device real-time bus | Semantic, secure information exchange |
| Standard | IEC 61158/61784, ETG | IEC 61158/61784, PI | IEC 62541, OPC Foundation |
| Topology | Line, tree, ring (with redundancy) | Star, line, ring (MRP) | Any IP network |
| Typical cycle | 62.5 µs to a few ms | 250 µs (IRT) to tens of ms (RT) | ~10 ms to seconds (client/server); deterministic with PubSub over TSN |
| Synchronization | Distributed Clocks (nanosecond class) | IRT (sub-microsecond jitter) | Via TSN (IEEE 802.1AS) when used |
| Data model | Process image plus object dictionary (CoE) | GSDML-defined modules and submodules | Typed address space with methods and events |
| Safety extension | FSoE | PROFIsafe | Not a safety bus; safety states can be reported as data |
| Security | Limited native security; rely on network segmentation | Security classes under development in the PROFINET ecosystem | Certificates, encryption, and user authentication built in |
| Routing across subnets | Not natively (Layer 2) | Not for RT (Layer 2); acyclic via IP | Yes |
| Typical HRC use | Joint servo loops, tool I/O, force/torque sensors | PLC to robot handshakes, remote I/O, safety | Robot status to MES, digital twin, cloud telemetry |

**Key Points**

- These protocols are complementary rather than competing: a common architecture uses EtherCAT inside the robot or motion subsystem, PROFINET (or EtherNet/IP) between PLC and robot controller, and OPC UA from the cell to MES and cloud.
- Gateways can bridge between them (for example, an EtherCAT-to-PROFINET coupler, or an OPC UA server exposing PLC tags), but every bridge adds latency and a configuration point.

### Reference Architecture for an HRC Cell

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 470" width="720" height="470" font-family="Arial, Helvetica, sans-serif">
<title>Protocol Layering in an HRC Cell (svg_diagram)</title>
<rect width="720" height="470" fill="#ffffff" />
<text x="360" y="26" font-size="16" font-weight="bold" text-anchor="middle">Protocol Layering in an HRC Cell (svg_diagram)</text>

<rect x="230" y="45" width="260" height="46" rx="6" fill="#d6eaf8" stroke="#1f618d" stroke-width="1.5" />
<text x="360" y="65" font-size="13" font-weight="bold" text-anchor="middle">MES / Cloud / Digital Twin</text>
<text x="360" y="82" font-size="11" text-anchor="middle">Analytics, orders, traceability</text>
<line x1="360" y1="91" x2="360" y2="135" stroke="#1f618d" stroke-width="2.5" />
<text x="372" y="118" font-size="11" fill="#1f618d">OPC UA (TCP) / OPC UA PubSub (MQTT)</text>

<rect x="230" y="135" width="260" height="56" rx="6" fill="#fdebd0" stroke="#b9770e" stroke-width="1.5" />
<text x="360" y="159" font-size="13" font-weight="bold" text-anchor="middle">PLC / Cell Controller</text>
<text x="360" y="177" font-size="11" text-anchor="middle">Sequencing, interlocks, OPC UA server</text>

<line x1="290" y1="191" x2="150" y2="245" stroke="#b9770e" stroke-width="2.5" />
<text x="180" y="212" font-size="11" fill="#b9770e">PROFINET RT / PROFIsafe</text>

<rect x="50" y="245" width="200" height="60" rx="6" fill="#d5f5e3" stroke="#1e8449" stroke-width="1.5" />
<text x="150" y="270" font-size="13" font-weight="bold" text-anchor="middle">Robot Controller</text>
<text x="150" y="289" font-size="11" text-anchor="middle">IO-Device, motion, safety I/O</text>

<line x1="150" y1="305" x2="150" y2="345" stroke="#7d3c98" stroke-width="3" />
<text x="162" y="331" font-size="11" fill="#7d3c98">EtherCAT (CiA 402, DC)</text>
<rect x="30" y="345" width="90" height="50" rx="6" fill="#e8daef" stroke="#7d3c98" stroke-width="1.5" />
<text x="75" y="367" font-size="12" font-weight="bold" text-anchor="middle">Joint Drive</text>
<text x="75" y="384" font-size="10" text-anchor="middle">Axes 1-3</text>
<rect x="130" y="345" width="90" height="50" rx="6" fill="#e8daef" stroke="#7d3c98" stroke-width="1.5" />
<text x="175" y="367" font-size="12" font-weight="bold" text-anchor="middle">Joint Drive</text>
<text x="175" y="384" font-size="10" text-anchor="middle">Axes 4-6</text>
<rect x="230" y="345" width="90" height="50" rx="6" fill="#e8daef" stroke="#7d3c98" stroke-width="1.5" />
<text x="275" y="367" font-size="12" font-weight="bold" text-anchor="middle">F/T Sensor</text>
<text x="275" y="384" font-size="10" text-anchor="middle">Tool flange</text>
<line x1="30" y1="333" x2="320" y2="333" stroke="#7d3c98" stroke-width="2" />

<rect x="430" y="245" width="130" height="60" rx="6" fill="#ebedef" stroke="#566573" stroke-width="1.5" />
<text x="495" y="270" font-size="13" font-weight="bold" text-anchor="middle">Remote I/O</text>
<text x="495" y="289" font-size="11" text-anchor="middle">Feeder, valves</text>
<line x1="430" y1="191" x2="495" y2="245" stroke="#b9770e" stroke-width="2.5" />
<rect x="580" y="245" width="120" height="60" rx="6" fill="#fadbd8" stroke="#c0392b" stroke-width="1.5" />
<text x="640" y="270" font-size="13" font-weight="bold" text-anchor="middle">Safety PLC</text>
<text x="640" y="289" font-size="11" text-anchor="middle">Scanners, e-stop</text>
<line x1="490" y1="175" x2="640" y2="245" stroke="#c0392b" stroke-width="2" stroke-dasharray="6,3" />
<text x="600" y="205" font-size="11" fill="#c0392b">PROFIsafe</text>

<rect x="380" y="380" width="320" height="70" rx="6" fill="#fafafa" stroke="#999" />
<text x="392" y="399" font-size="11" font-weight="bold">Legend</text>
<line x1="392" y1="412" x2="422" y2="412" stroke="#1f618d" stroke-width="2.5" />
<text x="430" y="416" font-size="10">OPC UA (semantic, secure)</text>
<line x1="392" y1="426" x2="422" y2="426" stroke="#b9770e" stroke-width="2.5" />
<text x="430" y="430" font-size="10">PROFINET (controller to device)</text>
<line x1="392" y1="440" x2="422" y2="440" stroke="#7d3c98" stroke-width="2.5" />
<text x="430" y="444" font-size="10">EtherCAT (motion-level)</text>
</svg>

### Design Guidelines for Protocol Selection

1. **Match the protocol to the layer.** Use EtherCAT or PROFINET for cyclic control and safety; use OPC UA for data that needs semantics, security, or routing.
2. **Prefer the plant's incumbent fieldbus** for controller-to-robot links to reduce spare parts, tooling, and skill diversity.
3. **Use standardized profiles** (CiA 402 for drives, PROFIdrive for PROFINET drives, OPC UA Companion Specifications) to reduce vendor lock-in.
4. **Budget timing end to end**: sum sensor acquisition, bus transit, controller scan, and actuator response, and measure rather than assume.
5. **Never carry safety functions on non-certified channels.** Use FSoE, PROFIsafe, CIP Safety, or hardwired safety, with correct parameterization and validation.
6. **Segment and secure networks**, applying the IEC 62443 zone-and-conduit model; require OPC UA security mode `SignAndEncrypt` for production.
7. **Plan for diagnostics**: LLDP/topology in PROFINET, EtherCAT diagnostics counters (lost frames, working counter errors), and OPC UA event subscriptions for alarms.
8. **Design for change**: keep device description files (ESI, GSDML) and information model versions under configuration control.

### Diagnostics and Troubleshooting

| Symptom | Likely Cause | Approach |
| --- | --- | --- |
| EtherCAT slave stuck in Pre-Op or Safe-Op | PDO mapping mismatch, DC configuration error, or sync manager watchdog | Compare ESI-defined PDOs with master mapping; check AL status code |
| EtherCAT working counter mismatch | Missing or partially responding slave | Inspect cabling, port link status, and lost-frame counters per port |
| Intermittent EtherCAT frame loss | EMC noise, poor cabling, or master jitter | Use shielded cabling, check ground, isolate real-time core, measure jitter |
| PROFINET device not found | Device name mismatch or wrong subnet | Use DCP scan, verify station name matches engineering configuration |
| PROFINET device dropouts | Watchdog factor too low or network congestion | Increase watchdog/update time, check switch QoS and port statistics |
| PROFIsafe communication error | F-address or watchdog mismatch, or module replaced without matching F-parameters | Verify F_Source_Add, F_Dest_Add, and F_WD_Time; re-acknowledge after replacement |
| OPC UA connection rejected | Untrusted certificate, wrong URI/hostname, or security policy mismatch | Check trust lists, application URI in the certificate, and enabled policies |
| OPC UA stale or slow data | Publishing interval too large or too many monitored items | Tune sampling and publishing intervals, reduce queue sizes, use PubSub for bulk telemetry |
| Time-correlation problems across logs | Unsynchronized clocks | Use PTP (IEEE 1588 / 802.1AS) or NTP consistently across devices |

Useful tools include Wireshark (with EtherCAT, PROFINET, and OPC UA dissectors), vendor engineering tools, EtherCAT master diagnostic utilities, and OPC UA clients such as UaExpert.

### Common Pitfalls

- **Assuming OPC UA client/server is real-time.** It is not deterministic by itself; use fieldbus or PubSub over TSN for timing-critical exchange.
- **Overloading the cyclic channel** with bulk or rarely changing data instead of moving it to acyclic or OPC UA channels.
- **Mismatched byte order or units** between PLC and robot data words (see interface-level design practice).
- **Ignoring EMC and cabling quality**, causing EtherCAT and PROFINET intermittent faults that look like software bugs.
- **Running EtherCAT masters on non-real-time systems** and then attributing jitter to the network.
- **Leaving OPC UA in `None` security mode** or using self-signed certificates without a managed trust process.
- **Skipping safety revalidation** after replacing a PROFIsafe or FSoE device or changing F-parameters.
- **Conflating protocol conformance with interoperability**: certified devices can still require careful configuration (module order, data lengths, watchdog values).

### Emerging Directions

- **TSN convergence**: IEEE 802.1 TSN standards (802.1AS-2020 time sync, 802.1Qbv scheduled traffic, 802.1Qbu/802.3br frame preemption, 802.1CB redundancy) aim to let deterministic control traffic and IT traffic share one Ethernet infrastructure. Industrial profiles such as IEC/IEEE 60802 are in development. [Inference] Full multi-vendor deterministic interoperability is likely to arrive gradually rather than all at once.
- **OPC UA FX**: extends OPC UA to controller-to-controller and controller-to-device cyclic communication over TSN, targeting a vendor-neutral alternative to protocol-specific fieldbuses at the control level.
- **Single Pair Ethernet (SPE, IEEE 802.3cg / IEC 63171)**: reduced cabling for field devices, relevant for compact cobot tooling and sensors.
- **Wireless and 5G industrial links**: private 5G with URLLC features is being trialed for mobile manipulation and AMR-based cells; reliability and latency should be validated per site. [Speculation] Wireless links are unlikely to replace wired connections for safety-critical, hard real-time loops in the near term.
- **Edge and cloud integration**: OPC UA PubSub over MQTT feeding edge gateways and cloud platforms for analytics and digital twins, with security handled by certificates and network segmentation.

### Conclusion

EtherCAT, PROFINET, and OPC UA address different but interlocking needs in an HRC deployment. EtherCAT excels at fast, tightly synchronized device-level control such as joint drives and force/torque sensing; PROFINET provides a widely adopted, diagnostics-rich controller-to-device network with integrated safety through PROFIsafe; and OPC UA supplies the secure, semantic, routable layer that connects cells to supervisory, enterprise, and cloud systems. Sound integration assigns each protocol to the layer where its strengths apply, keeps safety on certified channels, measures timing end to end, secures every network boundary, and manages configuration files and information models under change control. Performance figures, specification editions, and product capabilities vary by vendor and version, so implementation details should be verified against current standards documents and manufacturer documentation for each deployment.

**Related Topics**

- CiA 402 drive profile and Cyclic Synchronous modes for robot joint control
- EtherCAT master implementations on real-time Linux (PREEMPT_RT, Xenomai) and tuning for jitter
- PROFINET GSDML authoring and IRT topology engineering
- PROFIsafe and FSoE parameterization, validation, and certification
- OPC UA information modeling and Companion Specifications (Robotics, Machinery, Machine Vision)
- OPC UA PubSub over MQTT and TSN, and OPC UA FX
- EtherNet/IP and CIP Safety as alternative ecosystems
- Time-Sensitive Networking (IEEE 802.1) configuration and IEC/IEEE 60802 profiles
- Industrial network cybersecurity (IEC 62443, certificate lifecycle, network segmentation)
- Protocol gateways and multi-fieldbus architecture design
- Network diagnostics with Wireshark, EtherCAT diagnostics counters, and PROFINET LLDP topology tools