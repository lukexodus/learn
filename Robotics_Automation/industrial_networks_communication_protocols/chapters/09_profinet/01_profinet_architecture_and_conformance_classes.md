## PROFINET Architecture and Conformance Classes


### Overview

PROFINET is an Industrial Ethernet standard standardised as IEC 61158 and IEC 61784-2 (CPF 3) and maintained by PROFIBUS & PROFINET International (PI). It carries deterministic real-time automation traffic and ordinary IT traffic on the same IEEE 802.3 Ethernet infrastructure. It is object-oriented, uses a producer/consumer-style model for cyclic data, and reuses application profiles (for example PROFIdrive, PROFIsafe, Encoder, Ident) across PROFIBUS and PROFINET.

**Key Points**

- Two communication channels share one wire: a **real-time (RT) channel** and a **TCP/IP (non-real-time, NRT) channel**.
- Three performance levels: **RT** (soft real time), **IRT** (isochronous real time, hardware scheduled), and, in newer specifications, **TSN-based** transport.
- **Conformance Classes (CC-A, CC-B, CC-C, CC-D)** bundle mandatory features so users can select devices by capability rather than by feature list.
- Engineering is described by **GSDML** device description files (XML).

### Device Roles

| Role | Description | PROFIBUS analogue |
| --- | --- | --- |
| **IO-Controller** | Automation controller (typically a PLC) that runs the program and exchanges cyclic data with assigned IO-Devices | Class 1 Master |
| **IO-Device** | Field device (I/O block, drive, sensor) providing and consuming process data | Slave |
| **IO-Supervisor** | Engineering station or HMI/PC used for commissioning, diagnostics, and parameter access | Class 2 Master |

A single IO-Device can be shared by several IO-Controllers (**Shared Device**), and a controller can act as a device toward a higher-level controller (**I-Device**).

### Protocol Stack Architecture

```mermaid
flowchart TD
    A[Application: IO data, alarms, record data, profiles] --> B[PROFINET RT / IRT / DCP / LLDP / RPC]
    A --> C[TCP / UDP / IP - NRT channel]
    B --> D[Ethernet Layer 2: IEEE 802.3, VLAN tag 802.1Q]
    C --> D
    D --> E[Physical: copper 100BASE-TX, fiber, 1000BASE-T, wireless, APL 10BASE-T1L]
```

#### Protocol Components

| Protocol | Ethertype / Transport | Purpose |
| --- | --- | --- |
| **PROFINET RT (cyclic)** | Ethertype `0x8892` | Cyclic IO data and alarms, bypassing IP |
| **DCP (Discovery and Configuration Protocol)** | Ethertype `0x8892`, multicast | Device discovery, setting device name and IP address |
| **LLDP (IEEE 802.1AB)** | Ethertype `0x88CC` | Neighbourhood detection, topology discovery |
| **DCE/RPC** | UDP/IP | Connection establishment (Connect, Release, Read, Write, Control) and acyclic record data |
| **PTCP** (Precision Transparent Clock Protocol) | Ethertype `0x8892` | Time and clock synchronisation for IRT (based on IEEE 1588 principles) |
| **SNMP** | UDP/IP | Network management |
| **MRP** | Ethertype `0x88E3` | Media redundancy |

#### Real-Time Classes

**RT_CLASS_1 (RT):** Cyclic frames are prioritised by an IEEE 802.1Q VLAN priority (typically priority 6) and processed by standard Ethernet switches. Cycle times are typically in the range of 1 ms to several ms, with jitter dependent on network load [Unverified] exact figures depend on device implementation and topology.

**RT_CLASS_2 / 3 (IRT):** Communication cycles are divided into a **reserved (red) interval** for time-critical frames and an **open (green) interval** for other traffic. Hardware in the devices (ASICs) schedules frames, giving cycle times down to roughly 250 µs and jitter typically below 1 µs [Unverified] figures are device- and configuration-dependent.

```mermaid
flowchart LR
    subgraph Cycle[One IRT send cycle]
        R[Red interval: IRT frames, scheduled] --> O[Orange interval: reserved for setup] --> G[Green interval: RT and NRT traffic]
    end
```

**Behavior may vary** by implementation and version; consult the specification and device documentation.

### Communication Relationships

An **Application Relationship (AR)** is established between an IO-Controller and an IO-Device. Inside an AR, one or more **Communication Relationships (CR)** are opened:

| CR type | Function |
| --- | --- |
| **IO CR** | Cyclic exchange of input and output data |
| **Alarm CR** | Acyclic, event-driven alarms (diagnosis, process, pull/plug) |
| **Record Data CR** | Acyclic read/write of parameters and diagnostics via DCE/RPC |

```mermaid
sequenceDiagram
    participant C as IO-Controller
    participant D as IO-Device
    C->>D: DCP Identify (find device by name)
    D-->>C: DCP Identify response (MAC, IP)
    C->>D: RPC Connect (AR, IO CR, Alarm CR, module config)
    D-->>C: Connect response
    C->>D: Write parameters (record data)
    C->>D: RPC Control (Parameter End)
    D-->>C: Control response (Application Ready)
    C-->>D: Cyclic IO data (RT)
    D-->>C: Cyclic IO data (RT)
```

### Device Model

An IO-Device is described in a hierarchy that mirrors physical structure:

- **Device**, containing one or more **Slots** (modules).
- Each slot contains one or more **Subslots** (sub-modules), which carry the actual IO data.
- Data objects are addressed by **API (Application Process Identifier)**, slot number, subslot number, and index.

The **API** distinguishes profile-specific views; API 0 is the default for standard IO, and profiles such as PROFIdrive use their own API values.

**Example: addressing**

```plaintext
API 0, Slot 1, Subslot 1  -> Digital input module, 8 channels
API 0, Slot 2, Subslot 1  -> Analog output module
API 0, Slot 0, Subslot 1  -> Device Access Point (DAP), interface submodule
```

Slot 0 holds the **Device Access Point (DAP)**, which represents the device itself and its network interface (with port submodules at subslot `0x8000` for the interface and `0x8001`, `0x8002`, and so on for ports).

### Device Identification and Addressing

- **Device name (NameOfStation):** A unique, DNS-conformant name assigned to each device. The controller locates the device by name, not by IP address.
- **MAC address:** Fixed hardware identifier.
- **IP address:** Assigned by the controller after the name is resolved (via DCP), or by DHCP if configured.
- **Vendor ID and Device ID:** Assigned by PI and used to match the device to its GSDML file.

**Commissioning sequence**

1. Assign the device name (DCP Set) from the engineering tool.
2. Controller finds the device by name (DCP Identify).
3. Controller assigns IP address (DCP Set).
4. Controller opens the AR (RPC Connect).
5. Cyclic data exchange begins.

### Timing Model

Cyclic exchange is defined by a **send clock** and **reduction ratio**:

$$T_{update} = \text{SendClockFactor} \cdot 31.25\ \mu s \cdot \text{ReductionRatio}$$

**Example:** SendClockFactor $= 32$ gives a send clock of $32 \cdot 31.25\ \mu s = 1\ ms$. With a reduction ratio of $4$:

$$T_{update} = 1\ ms \cdot 4 = 4\ ms$$

Each IO CR has a **data hold** or watchdog time, expressed as a multiple of the update time:

$$T_{watchdog} = \text{DataHoldFactor} \cdot T_{update}$$

If the consumer receives no valid frame within this time, it signals a fault and outputs enter their configured safe state.

### Topology and Network Features

#### Topology

PROFINET supports line, star, tree, and ring topologies. Most IO-Devices integrate a **two-port switch**, enabling line topologies without external switches.

- **LLDP** lets each device learn its neighbours, and the engineering tool can build a topology view.
- **Topology-based addressing** lets a replacement device receive its name automatically from the neighbourhood information (device replacement without engineering tool).

#### Media Redundancy

| Mechanism | Description |
| --- | --- |
| **MRP (Media Redundancy Protocol, IEC 62439-2)** | Ring topology with a Media Redundancy Manager (MRM); reconfiguration time typically up to about 200 ms |
| **MRPD (MRP with Interconnection / IRT-based redundancy)** | Bumpless redundancy in IRT, using dual frame transmission [Unverified] terminology and support vary by generation |
| **System Redundancy (S2, R1, R2)** | Redundant controllers with defined AR configurations to a device |
| **Parallel Redundancy Protocol (PRP)** | Seamless redundancy over two independent networks (IEC 62439-3) |

#### Fast Start-Up (FSU)

Devices that support **Fast Start-Up** can restart their IO connection quickly, in the range of a few hundred milliseconds, which matters for tool changers and robotic applications [Unverified] figures depend on the device.

### Conformance Classes

Conformance Classes group mandatory and optional functionality into cumulative levels. Devices are certified against a class so integrators can rely on a known feature set.

| Class | Focus | Typical characteristics |
| --- | --- | --- |
| **CC-A** | Basic IO functionality | Cyclic RT communication, acyclic parameter/diagnostic access, alarms, device identification (I&M0), DCP, LLDP. Wireless and standard Ethernet infrastructure allowed. |
| **CC-B** | Network diagnostics and infrastructure | All of CC-A plus mandatory **SNMP** and **LLDP** support, topology detection and network diagnostics, and requirements for device-internal switches. Supports MRP client capability and topology-related features. |
| **CC-C** | Isochronous real time | All of CC-B plus hardware-supported **IRT** with synchronisation (PTCP) and bandwidth reservation; enables synchronised motion control. |
| **CC-D** | Time-Sensitive Networking | Based on **IEEE 802.1 TSN** (for example time synchronisation per IEEE 802.1AS, scheduled traffic per 802.1Qbv) as the deterministic transport [Unverified] details of CC-D are tied to specific specification versions and device availability. |

**Key Points**

- Classes are **cumulative**: CC-B contains CC-A requirements, CC-C contains CC-B, and so on.
- CC-A/B/C describe device and network component capabilities; there are also **network load classes** and **security classes** (see below).
- Conformance is verified through **PI test laboratories** and a certification process.

```mermaid
flowchart TD
    A[CC-A: Basic RT IO, alarms, DCP, acyclic access] --> B[CC-B: plus SNMP, LLDP, topology and network diagnostics]
    B --> C[CC-C: plus IRT, PTCP synchronisation, bandwidth reservation]
    C --> D[CC-D: TSN-based deterministic transport]
```

#### Choosing a Conformance Class

| Application need | Suggested class |
| --- | --- |
| Simple discrete I/O, building automation | CC-A |
| Plants requiring network diagnostics, managed switches, topology-based device replacement | CC-B |
| Multi-axis synchronised motion, printing, packaging | CC-C |
| Converged deterministic networks with TSN infrastructure | CC-D |

### Network Load Classes

Introduced to help engineers dimension networks, **Network Load Classes** define the amount of cyclic real-time traffic a device must handle and how much load a link may carry.

| Class | Approximate use |
| --- | --- |
| **NLC 0 / I** | Lower load, minimal bandwidth demands |
| **NLC II** | Medium load |
| **NLC III** | Higher load for demanding applications |

[Unverified] The precise percentage of bandwidth reserved to real-time traffic per class differs between publications and should be taken from the current PI Network Load Classes guideline.

### Security and Conformance

PI defines **Security Classes** that build on the conformance concept:

- **Security Class 1:** Integrity protection of device data and network resilience basics (for example rate-limiting and defined behaviour under load).
- **Security Class 2:** Adds authenticity and integrity of configuration and acyclic data.
- **Security Class 3:** Adds confidentiality of configuration data [Unverified] exact definitions and availability depend on specification version.

General practice: segment the automation network, restrict access at cell boundaries, and follow defence-in-depth guidelines (for example IEC 62443).

### Application Profiles and Related Services

- **PROFIsafe:** Safety communication over the "black channel" using PROFINET as the carrier.
- **PROFIdrive:** Drive profile, including isochronous motion control on CC-C.
- **PROFIenergy:** Energy management commands (for example pause/resume).
- **I&M (Identification and Maintenance):** Standard records I&M0 through I&M4 (and further) for device identification and maintenance data.
- **Encoder and Ident profiles:** Position sensing and identification devices.

### GSDML Device Description

The **GSDML** file is an XML document describing a device's capabilities so an engineering tool can configure it.

**Example (abridged)**

```xml
<ISO15745Profile>
  <ProfileBody>
    <DeviceIdentity VendorID="0x002A" DeviceID="0x0001"/>
    <ApplicationProcess>
      <DeviceAccessPointList>
        <DeviceAccessPointItem ID="DAP1" PhysicalSlots="0..8"
                               ModuleIdentNumber="0x00000001"
                               DNS_CompatibleName="example-io"/>
      </DeviceAccessPointList>
    </ApplicationProcess>
  </ProfileBody>
</ISO15745Profile>
```

**Key attributes**

- **VendorID and DeviceID:** Identify the device type.
- **ModuleIdentNumber / SubmoduleIdentNumber:** Identify modules and submodules.
- **Supported real-time classes and minimum send-clock/reduction ratios.**
- **Conformance class declaration** and supported features (for example MRP, FSU, IRT).

### Example: Estimating Network Load

For a device with a 40-byte cyclic IO payload (input plus output data), Ethernet framing adds overhead (preamble 8 bytes, Ethernet header 14 bytes, VLAN tag 4 bytes, RT header of about 4 bytes, FCS 4 bytes, and interframe gap 12 bytes).

Approximate per-frame size on the wire in one direction, for a 40-byte payload (padded to a minimum Ethernet payload of 46 bytes, or 40 bytes plus 4 bytes of PROFINET RT trailer data, whichever applies):

$$L_{frame} \approx 8 + 14 + 4 + 46 + 4 + 12 = 88\ \text{bytes} = 704\ \text{bits}$$

At a 1 ms update time on a 100 Mbit/s link, the load per frame stream is:

$$\text{Load} = \frac{704\ \text{bits}}{1\ ms} = 704\ \text{kbit/s} \approx 0.7\ \%\ \text{of}\ 100\ \text{Mbit/s}$$

**Note:** [Inference] This is a simplified estimate; real load depends on frame padding, number of devices, direction, and topology, and must be summed across all devices sharing a link.

### Comparison: PROFINET vs PROFIBUS

| Aspect | PROFIBUS DP | PROFINET IO |
| --- | --- | --- |
| Physical | RS-485, up to 12 Mbit/s | Ethernet, 100 Mbit/s and above |
| Addressing | Station address (0 to 125) | Device name, IP, MAC |
| Topology | Bus/line with repeaters | Line, star, tree, ring |
| Communication model | Master/slave polling with token among masters | Provider/consumer cyclic exchange, IO-Controller/IO-Device |
| Device description | GSD | GSDML (XML) |
| Diagnostics | Diagnostic telegram | Alarms, diagnosis records, LLDP/SNMP |
| Coexistence with IT traffic | Not applicable | Native (RT plus TCP/IP on one network) |
| Deterministic tier | Isochronous mode (DP-V2) | IRT / TSN |

### Common Pitfalls

- **Device name mismatch:** the name in the controller configuration differs from the name stored in the device, so the AR cannot start.
- **Duplicate names or IP addresses** on the network.
- **Wrong conformance class assumption:** deploying CC-A devices in an application that needs IRT synchronisation.
- **Switches without required features:** for example unmanaged switches that do not forward LLDP, or lack of VLAN priority handling, degrading RT performance.
- **Excessive update rates:** overloading devices or links by choosing too small a send clock and reduction ratio.
- **Incorrect GSDML version:** module configuration does not match the device firmware.
- **Mixing IRT and non-IRT devices** without proper topology and synchronisation domain planning.

### Conclusion

PROFINET layers real-time automation on standard Ethernet through an RT channel for cyclic data, an IRT mechanism for synchronised motion, and a TCP/IP channel for IT services. Its architecture is defined by device roles (IO-Controller, IO-Device, IO-Supervisor), Application and Communication Relationships, a slot/subslot device model, and GSDML-based engineering. Conformance Classes (CC-A to CC-D) condense the required feature sets into selectable levels, supported by Network Load Classes and Security Classes for dimensioning and protection.

**Related Topics**

- PROFINET RT and IRT frame formats and timing
- DCP, LLDP, and topology-based device addressing
- MRP and other redundancy mechanisms
- PTCP and clock synchronisation
- PROFINET over TSN (IEEE 802.1 standards)
- GSDML file structure and engineering workflow
- PROFINET network design and Network Load Classes
- PROFINET security concept and IEC 62443
- I-Device and Shared Device configurations
- PROFINET diagnostics and troubleshooting tools