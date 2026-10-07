## Profinet


### Overview

**PROFINET** (Process Field Network) is an industrial Ethernet standard maintained by PROFIBUS & PROFINET International (PI) and defined in IEC 61158 and IEC 61784-2 (CPF 3/3). It connects PLCs (controllers) to distributed field devices such as remote I/O, drives, sensors, valves, and HMIs over standard Ethernet infrastructure (IEEE 802.3), while still meeting real-time requirements.

PROFINET is the Ethernet-based successor to PROFIBUS. It keeps a similar device-model philosophy (cyclic I/O data, acyclic parameter services, diagnostics, device description files) but replaces the serial physical layer with Ethernet, allowing IT traffic (TCP/IP, HTTP, OPC UA) and real-time control traffic to coexist on one network.

**Key Points**

- PROFINET uses a **provider/consumer** communication model between IO-Controllers, IO-Devices, and IO-Supervisors.
- Real-time (RT) data is sent directly in Ethernet frames (EtherType `0x8892`), bypassing TCP/IP for speed and determinism.
- Isochronous Real-Time (IRT) uses time-slotted communication for motion control with cycle times below 1 ms and jitter below 1 µs (typical figures; verify against device specifications).
- Device configuration relies on **GSDML** files (XML-based device descriptions).
- Conformance classes (CC-A, CC-B, CC-C, CC-D) define feature sets and network capabilities.

### Communication Channels

PROFINET defines several communication paths that share the same physical network.

| Channel | Protocol Basis | Typical Cycle / Latency | Use |
| --- | --- | --- | --- |
| **NRT (Non-Real-Time)** | TCP/UDP/IP | ≥ 100 ms (best effort) | Parameterization, engineering, web servers, OPC UA, diagnostics |
| **RT (Real-Time)** | Ethernet Layer 2, VLAN priority tagging | ~1–10 ms, commonly down to 250 µs–1 ms | Cyclic process I/O |
| **IRT (Isochronous Real-Time)** | Layer 2 with time-scheduled bandwidth reservation | 31.25 µs – 4 ms, jitter < 1 µs | Motion control, synchronized drives |
| **TSN (Time-Sensitive Networking)** | IEEE 802.1 TSN standards | Deterministic, scheduled | Convergent networks (PROFINET over TSN) |

```mermaid
flowchart TD
    A[Application: IO Data, Alarms, Records, Diagnostics] --> B[RT / IRT Cyclic Frames - EtherType 0x8892]
    A --> C[DCP, LLDP, Alarms - Layer 2]
    A --> D[RPC over UDP/IP - Acyclic Services and Connection Setup]
    B --> E[IEEE 802.3 Ethernet MAC + VLAN 802.1Q Priority]
    C --> E
    D --> F[UDP / IP] --> E
    E --> G[Physical Layer: Copper 100BASE-TX, Fiber, Wireless, Single Pair]
```

### Device Roles

| Role | Description | Typical Hardware |
| --- | --- | --- |
| **IO-Controller** | Runs the automation program; exchanges cyclic data with IO-Devices; initiates connection establishment | PLC, PAC, IPC |
| **IO-Device** | Field device that provides inputs and receives outputs; responds to the controller | Remote I/O, drives, valves, sensors |
| **IO-Supervisor** | Engineering/diagnostic tool; reads parameters and diagnostics | Programming device, engineering PC |

A single IO-Device may be shared by more than one controller using **Shared Device** (different submodules assigned to different controllers) or **Shared Input** (multiple controllers read the same inputs). Support depends on the device and controller.

### Device Model: Slots, Subslots, and Modules

A PROFINET IO-Device is modeled as a logical structure so that modular and compact devices are described consistently.

- **Device Access Point (DAP):** Slot 0, the communication interface of the device.
- **Slot:** A logical container that holds a module.
- **Subslot:** A subdivision of a slot; the level at which IO data, diagnostics, and alarms are typically assigned (a submodule plugs into a subslot).
- **API (Application Process Instance):** Groups slots for a profile (API 0 is the default; profiles such as PROFIdrive use other API numbers).
- **Channel:** A single signal on a submodule.

```mermaid
flowchart TD
    D[IO-Device] --> S0[Slot 0: DAP]
    D --> S1[Slot 1: Module 16 DI]
    D --> S2[Slot 2: Module 8 AI]
    S0 --> SS1[Subslot 1: Interface]
    S0 --> SS2[Subslot 0x8000: Interface Port 1]
    S0 --> SS3[Subslot 0x8001: Interface Port 2]
    S1 --> SS4[Subslot 1: 16 DI Input Data]
    S2 --> SS5[Subslot 1: 8 AI Input Data]
    SS5 --> CH[Channels 0..7]
```

### Connection Establishment and Startup

Before cyclic exchange begins, a controller and device establish an **Application Relationship (AR)** and one or more **Communication Relationships (CR)**.

| Element | Purpose |
| --- | --- |
| **AR (Application Relationship)** | Logical connection between an IO-Controller and an IO-Device, carrying the CRs |
| **IO CR** | Cyclic exchange of IO data (input CR and output CR) |
| **Alarm CR** | Transfer of alarms (process alarms, diagnosis, plug/pull) |
| **Record Data CR** | Acyclic read/write of parameters (records) via RPC |

**Startup sequence (simplified):**

1. **Name assignment:** The device receives its **device name** (station name) via DCP (Discovery and Configuration Protocol) from the engineering tool.
2. **IP assignment:** The controller (or DCP) sets the IP address, subnet mask, and gateway for the device, either from the configuration or via DHCP where supported.
3. **Name resolution:** The controller locates the device by name with a DCP Identify request.
4. **Connect:** The controller sends an RPC Connect request with the expected configuration (modules, submodules, data lengths, update time, watchdog factor).
5. **Parameterization:** The controller writes parameter records to the device.
6. **Application Ready:** The device confirms it is ready, then cyclic exchange begins.

```mermaid
sequenceDiagram
    participant ES as Engineering Tool
    participant C as IO-Controller
    participant D as IO-Device
    ES->>D: DCP Set (Device Name, IP)
    C->>D: DCP Identify (by Device Name)
    D-->>C: DCP Identify Response (MAC, IP)
    C->>D: RPC Connect (AR, IO CR, Alarm CR, Expected Config)
    D-->>C: Connect Response
    C->>D: RPC Write (Parameter Records)
    C->>D: RPC Control (Parameter End)
    D-->>C: Application Ready
    C->>D: Cyclic Output Data
    D-->>C: Cyclic Input Data
```

### Addressing and Naming

PROFINET devices are identified by three levels of addressing:

| Identifier | Layer | Notes |
| --- | --- | --- |
| **MAC address** | Ethernet | Factory assigned; unique per interface |
| **Device name (NameOfStation)** | PROFINET | Must be unique on the network; case-insensitive; conforms to DNS-style naming rules (typically lowercase letters, digits, hyphen, dot) |
| **IP address** | IP | Assigned by the controller/DCP (or DHCP/local settings) |

The device name is the primary reference in the controller configuration. If a device is replaced and its name differs from the configuration, the controller cannot connect until the name is assigned (or the device is auto-named via LLDP topology, see below).

### Cyclic Data and Timing

Each IO CR has a defined **send clock** and **reduction ratio**, giving an **update time**:

$$T_{update} = T_{sendclock} \times RR$$

where $T_{sendclock}$ is the base time (commonly 31.25 µs × a factor, e.g., 1 ms) and $RR$ is the reduction ratio (a power of two in typical implementations).

The **watchdog time** determines how long a device or controller tolerates missing frames before declaring the connection lost:

$$T_{watchdog} = T_{update} \times WDF$$

where $WDF$ is the watchdog factor (data hold factor). For example, with $T_{update} = 4\text{ ms}$ and $WDF = 3$, the connection fails after about 12 ms without valid frames.

**Cyclic frame content:**

- Input/output data for each submodule
- **IOPS/IOCS** (IO Provider Status / IO Consumer Status): one byte per submodule indicating data validity and consumer state
- Cycle counter, data status (primary/backup, valid, run/stop, problem indicator)

### Real-Time Classes in Detail

#### RT (Real-Time)

RT frames use Ethernet Layer 2 with 802.1Q VLAN priority (default priority 6 for RT). Determinism comes from prioritization in switches, not from time slots, so heavy non-real-time traffic can add jitter if the network is poorly segmented. Typical use is process I/O and general factory automation.

#### IRT (Isochronous Real-Time)

IRT divides each cycle into a **reserved (red) phase** for time-critical frames and an **open (green/yellow) phase** for other traffic. It requires:

- **Clock synchronization** (IEEE 1588-based, PTCP in PROFINET) with sub-microsecond accuracy
- **Topology-aware scheduling**, so frames pass through switches in a pre-planned order
- **IRT-capable hardware** (ASIC-based switches in devices)

IRT is used in motion control such as multi-axis printing machines, packaging, and CNC. Exact performance depends on the hardware and configuration.

#### PROFINET over TSN

PROFINET over TSN integrates IEEE 802.1 TSN mechanisms (time synchronization 802.1AS, scheduled traffic 802.1Qbv, frame preemption 802.1Qbu/802.3br) to allow deterministic PROFINET traffic to coexist with other protocols on the same network. Availability is evolving and depends on the PROFINET specification version and vendor implementation. [Inference] Broad deployment of TSN-based PROFINET is still expanding, and feature support should be verified per product.

### Conformance Classes

| Class | Focus | Key Features |
| --- | --- | --- |
| **CC-A** | Basic IO | RT communication, basic diagnostics, standard Ethernet infrastructure, wireless allowed |
| **CC-B** | Network diagnostics | CC-A plus SNMP, LLDP topology detection, enhanced network diagnostics |
| **CC-C** | Motion / IRT | CC-B plus IRT (isochronous) communication, clock synchronization |
| **CC-D** | TSN-based | CC-B/CC-C features over TSN mechanisms (newer) |

### Topology Detection and Neighborhood

**LLDP (Link Layer Discovery Protocol, IEEE 802.1AB)** allows each device to advertise its identity and port information to directly connected neighbors. PROFINET uses this to:

- Detect the actual network topology
- Compare actual versus configured topology
- Enable **automatic device replacement**: a replacement device (factory default, no name) is given the name of the failed device based on its neighbor's port, without engineering tool intervention
- Support **Fast Start-Up (FSU)** and prioritized startup in tool-changer applications

Devices normally include an internal 2-port switch, enabling **line topology** without external switches. Star, tree, and ring topologies are also supported.

### Network Redundancy

| Mechanism | Description |
| --- | --- |
| **MRP (Media Redundancy Protocol, IEC 62439-2)** | Ring topology with one Media Redundancy Manager (MRM); reconfiguration in ~200 ms (standard) or shorter in MRPD (with IRT) |
| **MRPD (MRP with Interconnection / Media Redundancy for Planned Duplication)** | Seamless redundancy via duplicated frames sent in both ring directions, with no reconfiguration delay in IRT |
| **System Redundancy (S2 / R1 / R2)** | Redundant controller and/or device connections; device connects to two controllers with primary/backup status |
| **Dynamic Frame Packing (DFP)** | Aggregates frames in a line topology for efficient IRT utilization |

Approximate recovery times are typical values and depend on ring size and hardware; consult vendor documentation.

### Physical Layer Options

| Medium | Standard / Notes |
| --- | --- |
| **Copper (100BASE-TX)** | Cat5e or better, max 100 m per segment; PROFINET Type A (fixed installation) and Type B (flexible) cables; RJ45 or M12 D-coded connectors |
| **Fiber optic** | Multimode (POF, HCS, glass) and single-mode; longer distances and EMI immunity |
| **Wireless** | WLAN (IEEE 802.11) for CC-A applications; deterministic behavior is limited relative to wired |
| **Single Pair Ethernet (SPE)** | 10BASE-T1L and 100BASE-T1 evolving for PROFINET; APL (Advanced Physical Layer) for process automation |
| **Gigabit** | Supported in modern specifications for backbone links |

PROFINET cables use standardized color coding (green sheath) and connector types. Industrial installations typically use M12 D-coded connectors for field devices and RJ45 (IP20) in control cabinets.

### GSDML Files and Engineering

A **GSDML (Generic Station Description Markup Language)** file is an XML description supplied by the device vendor. It defines the device identity (Vendor ID, Device ID), supported modules and submodules, IO data lengths, parameters, supported real-time classes, and minimum update times. Engineering software imports it to build the hardware configuration.

**Example: Simplified GSDML excerpt**

```xml
<ISO15745Profile xmlns="http://www.profibus.com/GSDML/2003/11/DeviceProfile">
  <ProfileBody>
    <DeviceIdentity VendorID="0x0000" DeviceID="0x0001">
      <InfoText TextId="T_DEVICE_INFO"/>
      <VendorName Value="Example Vendor"/>
    </DeviceIdentity>
    <DeviceFunction>
      <Family MainFamily="I/O" ProductFamily="Remote IO"/>
    </DeviceFunction>
    <ApplicationProcess>
      <DeviceAccessPointList>
        <DeviceAccessPointItem ID="DAP1" PhysicalSlots="0..8"
            ModuleIdentNumber="0x00000001" MinDeviceInterval="32"
            ImplementationType="Example" DNS_CompatibleName="example-io"
            FixedInSlots="0" ObjectUUID_LocalIndex="1">
        </DeviceAccessPointItem>
      </DeviceAccessPointList>
    </ApplicationProcess>
  </ProfileBody>
</ISO15745Profile>
```

The identifiers above are illustrative placeholders; real Vendor IDs are assigned by PI. `MinDeviceInterval` is expressed in units of 31.25 µs (32 corresponds to 1 ms).

### PLC Integration Example

**Example: Generic workflow to commission a PROFINET IO-Device**

1. **Install GSDML:** Import the device's GSDML file into the engineering environment's hardware catalog.
2. **Create the network:** Add the PLC's PROFINET interface and place the IO-Device on the PROFINET IO system.
3. **Assign device name:** Set the device name in the configuration (e.g., `remote-io-01`) and use the tool's "Assign device name" (DCP) function to write it to the physical device via its MAC address.
4. **Set IP:** Configure the IP address and subnet in the project. The controller assigns it to the device during startup.
5. **Configure modules:** Add the modules and submodules matching the physical device, noting the process image (I/O) addresses.
6. **Set update time:** Choose the update time (e.g., 2 ms) and watchdog factor appropriate for the application.
7. **Download and go online:** Download the hardware configuration and verify that the device status indicators (BF, SF LEDs) are off and communication is established.

**Example: Structured Text using mapped IO data**

```iecst
VAR
    (* Symbols mapped to the IO-Device process image *)
    Di_Start_PB   AT %IX0.0 : BOOL;
    Do_Motor_Run  AT %QX0.0 : BOOL;
    Ai_Level_Raw  AT %IW2   : INT;
    LevelPercent  : REAL;
    DeviceOK      : BOOL;   (* from diagnostic function or module status *)
END_VAR

LevelPercent := INT_TO_REAL(Ai_Level_Raw) / 27648.0 * 100.0;

IF DeviceOK AND Di_Start_PB AND (LevelPercent < 90.0) THEN
    Do_Motor_Run := TRUE;
ELSE
    Do_Motor_Run := FALSE;
END_IF;
```

The scaling constant 27648 is specific to certain analog modules (for example, some Siemens analog input ranges); it depends on the module and range in use. Address syntax and diagnostic access methods differ by PLC vendor.

### Diagnostics and Alarms

PROFINET provides multiple diagnostic layers.

| Level | Mechanism | Examples |
| --- | --- | --- |
| **Cyclic status** | IOPS/IOCS, data status | Provider run/stop, data valid |
| **Alarms (acyclic, event-driven)** | Alarm CR | Diagnosis appears/disappears, process alarm, pull/plug, return of submodule, update alarm |
| **Channel diagnostics** | Standardized error types | Short circuit, wire break, overload, overtemperature, parameter error |
| **Record-based** | Read record services | I&M (Identification and Maintenance) data, diagnosis records, real-time statistics |
| **Network** | SNMP, LLDP, port statistics | Port link state, cable length/delay, traffic counters |

**I&M (Identification and Maintenance) data** provides standardized device information such as manufacturer, order number, serial number, hardware/software revision, installation date, and location tag (I&M0 through I&M4 are the commonly used records).

In PLC programs, alarms typically trigger vendor-specific organization blocks or diagnostic function blocks (for example, Siemens OB82/OB83/OB86). Names and behavior are platform specific.

### Application Profiles

| Profile | Purpose |
| --- | --- |
| **PROFIdrive** | Variable-speed drive control; speed and position control, telegram types (e.g., standard telegram 1, 3, 4, 105) |
| **PROFIsafe** | Functional safety over the same network using a black channel principle; CRC, consecutive numbering, watchdog; up to SIL 3 / PL e |
| **PROFIenergy** | Standardized energy management commands, such as switching devices into pause/standby modes |
| **PA Profile / APL** | Process instruments over Ethernet-APL (evolving) |
| **Encoder, Weighing, Identification (RFID), Ident & Measure** | Vendor-neutral device classes |
| **PROFINET for Process Automation (PA)** | Extends PROFINET with process-centric features such as device redundancy and reduced startup times |

### Security

PROFINET Security (introduced in the security-focused specifications) adds:

- Integrity and authenticity for real-time data (security classes 1–3, with increasing protection)
- Authenticated device access and secure acyclic communication
- Network segmentation guidelines (defense in depth, zones and conduits, aligned with IEC 62443)

Practical measures regardless of protocol version:

- Segment the automation network from office and internet traffic with firewalls or industrial DMZs
- Disable unused switch ports and services (HTTP, SNMP write access, etc.)
- Restrict engineering access and use role-based accounts
- Keep firmware updated
- Use VLANs carefully: PROFINET RT relies on VLAN priority tagging, so infrastructure must preserve it

Feature support varies by vendor and firmware version.

### Comparison with Other Industrial Ethernet Protocols

| Feature | PROFINET | EtherNet/IP | EtherCAT | Modbus TCP |
| --- | --- | --- | --- | --- |
| Standard body | PI | ODVA | ETG | Modbus Organization |
| Real-time mechanism | RT (Layer 2), IRT (scheduled) | CIP over UDP (CIP Sync/Motion optional) | On-the-fly frame processing | None (TCP) |
| Typical min. cycle | ~31.25 µs (IRT) / ~250 µs–1 ms (RT) | ~1 ms (typical) | ~100 µs or less | Tens of ms |
| Topology | Line, star, ring, tree | Star, ring (DLR), line | Line, ring, tree | Star (switched) |
| Device description | GSDML | EDS | ESI | None |
| Safety | PROFIsafe | CIP Safety | FSoE | — |

Figures are typical and vary widely by implementation, network load, and hardware.

### Design and Installation Best Practices

- **Segment traffic:** Keep IT/office traffic off the automation network; use managed switches supporting VLAN, QoS, and LLDP.
- **Use PROFINET-certified components:** Certification (by PI Test Labs) provides interoperability assurance.
- **Plan topology and update times:** Ensure the controller's and devices' minimum update times, bandwidth, and number of devices fit the chosen send clock.
- **Follow cabling rules:** Observe the 100 m copper segment limit, use appropriate connectors (IP65/67 for field use), and ground shields per PI guidelines.
- **Limit line depth:** Long daisy chains add latency and make devices downstream vulnerable to any upstream device power loss. Consider ring (MRP) for availability.
- **Use LLDP topology:** Enable topology-based naming for fast device replacement.
- **Document names and addresses:** Maintain a table of device names, IPs, and locations.
- **Plan for security:** Apply segmentation and access control from the start.

### Troubleshooting

| Symptom | Likely Causes | Actions |
| --- | --- | --- |
| Device not visible in "Accessible Nodes" scan | Cable fault, port blocked, device offline, wrong subnet/VLAN | Check link LEDs, cable, switch port configuration, and try a direct connection |
| BF (bus fault) LED on, no connection | Device name mismatch, duplicate IP/name, wrong GSDML/config | Verify name via DCP, ensure uniqueness, and compare configuration with actual modules |
| Frequent watchdog/connection loss | EMI, damaged cable, overloaded network, update time too short, excessive line depth | Inspect cabling and shields, increase the watchdog factor or update time, and review network load |
| Configuration mismatch (module wrong) | Physical modules differ from configuration | Compare online/offline configuration; correct the hardware or project |
| Device does not restart after replacement | Name not assigned, topology not configured for auto-naming | Assign the name manually or enable LLDP neighborhood configuration |
| IRT communication fails | Sync domain misconfiguration, non-IRT device in IRT path, cabling not in topology | Verify sync master, topology editor, and port assignments |

**Diagnostic tools:**

- Vendor engineering software (online diagnostics, topology views)
- **Wireshark** with the PROFINET dissector for frame-level analysis (capture via a mirrored/SPAN port or network tap)
- **SNMP tools** to read port statistics and switch state
- **PROFINET testers** (e.g., PI-approved test devices) for cable, signal, and conformity tests

Behavior can vary by vendor, firmware, and network design; consult manufacturer documentation and PI guidelines.

### Migrating from PROFIBUS to PROFINET

- **Proxy devices (PROFIBUS-PROFINET gateways/IE/PB links)** allow PROFIBUS slaves to appear as PROFINET IO-Devices, which supports staged migration.
- Reuse existing sensors and actuators where possible, replacing the fieldbus interface first.
- Convert PROFIBUS GSD-based configurations to GSDML-based configurations; module structures often map directly but should be verified.
- Plan for a new cabling infrastructure (Ethernet cabling, switches, IP addressing scheme and device naming).
- Retest diagnostics and PLC program reactions, since alarm handling differs between the two systems.

### Conclusion

PROFINET provides a scalable industrial Ethernet architecture in which cyclic real-time I/O, acyclic parameterization, diagnostics, motion control, functional safety, and IT services share a common network. Mastery of the device model (slots/subslots), the connection establishment sequence (DCP, AR/CR), real-time classes (RT, IRT, TSN), naming and addressing, GSDML-based engineering, redundancy (MRP), and topology-based diagnostics is essential for designing, commissioning, and maintaining PROFINET-based PLC systems.

**Related Topics**

- PROFIsafe and functional safety over PROFINET
- PROFIdrive telegrams and motion control
- Media Redundancy Protocol (MRP) and system redundancy configuration
- Time-Sensitive Networking (TSN) fundamentals
- Ethernet-APL and PROFINET in process automation
- PROFINET security classes and IEC 62443
- Wireshark analysis of PROFINET traffic
- EtherNet/IP, EtherCAT, and Modbus TCP comparison
- OPC UA over TSN and PLCopen integration
- Migration strategies from PROFIBUS to PROFINET