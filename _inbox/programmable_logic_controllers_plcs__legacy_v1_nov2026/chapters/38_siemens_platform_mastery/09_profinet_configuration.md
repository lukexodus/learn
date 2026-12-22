## PROFINET Configuration


### Overview

**PROFINET IO** is the industrial Ethernet standard of PROFIBUS & PROFINET International (PI), standardized in IEC 61158 and IEC 61784-2. It carries cyclic process data, acyclic parameter and diagnostic data, alarms and standard IT traffic over one Ethernet network. In Siemens TIA Portal (STEP 7), PROFINET configuration covers the following tasks:

- Defining which device acts as controller and which as device.
- Assigning device names and IP addresses.
- Setting the update times for cyclic data.
- Describing the physical topology.
- Adding redundancy and real-time options.
- Tuning and diagnosing the result.

| Role | Description | Typical Siemens Example |
| --- | --- | --- |
| IO-Controller | Starts the connection to each assigned IO-Device, sends outputs, receives inputs, and handles alarms and diagnostics | S7-1200 or S7-1500 CPU, CM/CP interface |
| IO-Device | Field device with modules and submodules that exchanges cyclic data with a controller | ET 200SP, ET 200MP, ET 200pro, SINAMICS drives, third-party devices |
| IO-Supervisor | Engineering or diagnostic station that reads and writes device data, for commissioning and troubleshooting | PG/PC with TIA Portal, HMI diagnostic tools |
| I-Device | A CPU that acts as an IO-Device toward a higher-level controller while also acting as an IO-Controller toward its own devices | S7-1500 or S7-1200 CPU configured as I-Device |

**Key Points**

- A PROFINET IO system is one IO-Controller together with its assigned IO-Devices. TIA Portal gives it a number, for example "PROFINET IO-System (100)".
- Names and addresses are separate. The **device name** identifies an IO-Device for the PROFINET startup. The **IP address** is used for acyclic and standard IP communication.
- Support for features such as IRT, MRP, Shared Device and I-Device varies by CPU family, firmware, interface and TIA Portal version. Confirm each one in the manual of the hardware you use.

---

### Protocol Architecture

#### Traffic Classes

| Class | Transport | Typical Use | Timing |
| --- | --- | --- | --- |
| NRT (non-real-time) | TCP/UDP over IP | Engineering access, web server, OPC UA, SNMP, S7 communication | Best effort |
| RT (real-time) | Ethernet Layer 2, Ethertype `0x8892`, VLAN priority 6 | Cyclic IO data and alarms | Update times from sub-millisecond to hundreds of milliseconds, depending on device and settings |
| IRT (isochronous real-time) | Layer 2 with time-scheduled bandwidth reservation | Motion control, isochronous mode | Cycles down to the sub-millisecond range, with low jitter |

#### Supporting Protocols

| Protocol | Purpose | Notes |
| --- | --- | --- |
| DCP (Discovery and Configuration Protocol) | Finds devices and sets device names and IP parameters | Layer 2, uses multicast address `01-0E-CF-00-00-00` for identify requests |
| LLDP (Link Layer Discovery Protocol) | Lets each port tell its neighbor which device and port it is | Layer 2, multicast address `01-80-C2-00-00-0E`. Basis of topology detection |
| RPC (DCE/RPC) over UDP | Connection establishment, parameter transfer, acyclic record read/write | A device typically listens on UDP port 34964 for the connect request |
| SNMP | Network management and diagnostic polling | Supported on Siemens devices. Details depend on version and device |
| ARP / ICMP | Standard IP resolution and reachability | Used by engineering tools |

#### Conformance Classes

| Class | Capabilities (summary) |
| --- | --- |
| Conformance Class A | Basic RT communication, name and IP configuration, alarms and diagnostics |
| Conformance Class B | Adds topology information via LLDP and SNMP, device replacement without a programming device, and network diagnostics |
| Conformance Class C | Adds IRT with synchronization and bandwidth reservation |

A newer PROFINET specification also defines PROFINET over TSN (Time-Sensitive Networking). [Unverified] Support in Siemens engineering tools depends on product and version.

#### Communication Relations

| Term | Meaning |
| --- | --- |
| AR (Application Relation) | The logical connection between a controller and a device. All other relations live inside it |
| IO CR (IO Communication Relation) | Carries the cyclic input and output data frames |
| Alarm CR | Carries alarms from device to controller |
| Record Data CR | Carries acyclic read and write jobs |
| Slot / Subslot | Addressing inside a device. A slot is a module position, and a subslot is a submodule inside it |
| API (Application Process Identifier) | Namespace for profiles. API 0 is the default for standard IO data |

(svg_diagram) Typical PROFINET topology with a controller, a managed switch, star devices, an MRP ring and a supervisor:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 350" width="760" height="350" role="img" aria-label="PROFINET Topology Overview (svg_diagram)">
<title>PROFINET Topology Overview (svg_diagram)</title>
<g fill="none" stroke="currentColor" stroke-width="2">
<rect x="280" y="45" width="200" height="50" rx="4" />
<rect x="580" y="45" width="150" height="50" rx="4" />
<rect x="300" y="140" width="160" height="44" rx="4" />
<rect x="30" y="270" width="130" height="44" rx="4" />
<rect x="190" y="270" width="130" height="44" rx="4" />
<rect x="400" y="270" width="130" height="44" rx="4" />
<rect x="590" y="270" width="130" height="44" rx="4" />
<line x1="380" y1="95" x2="380" y2="140" />
<polyline points="655,95 655,162 460,162" />
<line x1="340" y1="184" x2="95" y2="270" />
<line x1="360" y1="184" x2="255" y2="270" />
<line x1="410" y1="184" x2="465" y2="270" />
<line x1="530" y1="292" x2="590" y2="292" stroke-dasharray="6 4" />
<polyline points="655,270 655,215 440,215 440,184" stroke-dasharray="6 4" />
</g>
<g fill="currentColor" font-family="monospace" font-size="13" text-anchor="middle">
<text x="380" y="24" font-size="15" font-weight="bold">PROFINET IO system (svg_diagram)</text>
<text x="380" y="68">IO-Controller</text>
<text x="380" y="85" font-size="11">S7-1500 CPU, port X1</text>
<text x="655" y="68">IO-Supervisor</text>
<text x="655" y="85" font-size="11">PG with TIA Portal</text>
<text x="380" y="166">Managed switch</text>
<text x="95" y="290">IO-Device A</text>
<text x="255" y="290">IO-Device B</text>
<text x="465" y="290">IO-Device C</text>
<text x="655" y="290">IO-Device D</text>
<text x="95" y="306" font-size="11">star link</text>
<text x="255" y="306" font-size="11">star link</text>
<text x="560" y="335" font-size="11">dashed = MRP ring through C and D</text>
</g>
</svg>

---

### Device Identity and Addressing

#### The Three Identifiers

| Identifier | Set By | Purpose |
| --- | --- | --- |
| MAC address | Manufacturer | Unique hardware address used by Layer 2 frames |
| PROFINET device name (name of station) | Engineer or tool | Identifies the device for the startup procedure. The controller connects only to a device whose name matches the project |
| IP address, subnet mask, router address | Controller at startup, an engineering tool, or a configured local source | Used for IP-based traffic such as engineering access, acyclic data and web access |

#### Device Name Rules

PROFINET device names follow DNS-conformant conventions:

- Lowercase letters, digits, hyphen and period are allowed.
- A name must not start or end with a hyphen.
- A name must not have the form of an IP address (`n.n.n.n`).
- A name must not start with `port-` followed by three digits, which is reserved for port names.
- TIA Portal converts project names to the permitted form. Underscores and uppercase letters in a project name are typically converted, so the project name and the name stored in the device can look different.
- Each label (the text between periods) is limited to 63 characters, and the full name to 240 characters. Siemens devices may support shorter limits, so check the device manual.

**Example: Naming Scheme**

```text
plc-line1               IO-Controller
dist-io-01              ET 200SP station at conveyor 1
drive-conv1             SINAMICS drive for conveyor 1
valve-island-a          Third-party valve terminal
```

A consistent scheme (function, location, running number) makes network diagnostics far easier.

#### Startup Sequence

```mermaid
sequenceDiagram
    participant C as IO-Controller
    participant D as IO-Device
    C->>D: DCP Identify request (device name)
    D-->>C: DCP Identify response (MAC, name, IP)
    C->>D: DCP Set (IP parameters, when assigned by the controller)
    C->>D: RPC Connect request (AR, IO CR, Alarm CR)
    D-->>C: Connect response
    C->>D: RPC Write (parameter records)
    C->>D: RPC Control (parameter end)
    D-->>C: Application ready
    C->>D: Cyclic RT output frames
    D-->>C: Cyclic RT input frames
```

If the device name is missing or wrong, the identify step fails and the device does not start up. This is the most common commissioning fault.

#### IP Address Handling

Typical settings for an IO-Device in TIA Portal (menu labels vary by version):

| Setting | Effect |
| --- | --- |
| IP address is set by the IO-Controller | The controller assigns the project IP address to the device at every startup |
| IP address is set directly at the device | The device keeps a locally set address, so the project does not enforce one |
| Permit overwriting of device names | Allows a tool or controller to rewrite the device name |
| Generate PROFINET device name automatically | TIA Portal derives the name from the station name |

An IO-Controller interface normally uses an IP address configured in the project. Controller and devices in one IO system should be in the same subnet.

**Example: Addressing Plan**

| Node | IP Address | Subnet Mask |
| --- | --- | --- |
| plc-line1 (X1) | 192.168.0.1 | 255.255.255.0 |
| dist-io-01 | 192.168.0.11 | 255.255.255.0 |
| drive-conv1 | 192.168.0.21 | 255.255.255.0 |
| Engineering PC | 192.168.0.250 | 255.255.255.0 |

**Key Points**

- Keep fixed address ranges per node type, for example controllers 1–9, I/O stations 10–99, drives 100–199.
- Keep the IO network separate from the office or plant network. Use a different subnet when the controller has a second interface for upstream connections.
- Duplicate IP addresses and duplicate device names are common causes of intermittent faults. Check them when a device behaves unpredictably.

---

### Configuration Workflow in TIA Portal

```mermaid
flowchart TD
    A["Create project and add PLC"] --> B["Configure PROFINET interface: IP address and subnet"]
    B --> C["Add IO-Devices from the hardware catalog or GSDML"]
    C --> D["Network view: assign devices to the IO-Controller"]
    D --> E["Configure modules and I/O addresses in Device view"]
    E --> F["Set device names, update times, and options"]
    F --> G["Topology view: connect ports for neighbor detection"]
    G --> H["Compile project"]
    H --> I["Download to CPU"]
    I --> J["Assign device names online if devices are new"]
    J --> K["Verify in online and diagnostics views"]
```

#### Step-by-Step

1. **Create the controller.** Add the CPU, open its PROFINET interface properties and set the IP address and subnet. Create a new subnet or select an existing one.
2. **Add IO-Devices.** In the Network view, drag devices from the hardware catalog (Distributed I/O, Drives, Other field devices). They appear as unassigned.
3. **Assign devices to the controller.** Click "Not assigned" on the device and choose the controller's PROFINET interface. TIA Portal draws the PROFINET IO system connection.
4. **Configure modules.** Open the Device view of each device, add input, output, analog, technology or communication modules, and set their parameters (for example analog channel type, diagnostics, substitute values).
5. **Check I/O addresses.** TIA Portal assigns the addresses automatically. Review them and rename tags.
6. **Set device names and IP options.** Review the PROFINET interface of each device for the name, the IP source and the update time.
7. **Interconnect ports.** In the Topology view, connect the physical ports to match the real cabling.
8. **Compile and download.** Compile hardware and software, then download to the CPU.
9. **Assign names online.** For new or factory-reset devices, use Online access, then Accessible devices, then Online & diagnostics, then Functions, then Assign PROFINET device name, and select the device matching the project.
10. **Verify.** Check the diagnostics, the LEDs (SF, BF, and link or activity LEDs) and the online status in the Network view.

#### GSD and GSDML Files

Third-party devices are described by a **GSDML** file (an XML device description, standardized as GSD for PROFINET). To use one in TIA Portal:

- Open Options, then Manage general station description files (GSD), and install the file.
- The device appears in the hardware catalog under Other field devices, then PROFINET IO.
- The GSDML defines the modules, submodules, data lengths, parameters and supported options such as the minimum update time and conformance class.

[Unverified] Behavior when a GSDML version is newer or older than the device firmware depends on the device. A mismatch can cause a module-type error at startup, so use the file that matches the device firmware.

#### Process Images and Addresses

IO data is mapped into the CPU's process image. On S7-1500, the process image can be split into **process image partitions (PIPs)** so that selected inputs and outputs are updated by a specific OB, for example a cyclic interrupt OB. This keeps fast loops independent of the main cycle. Reading a peripheral address directly with the `:P` suffix bypasses the process image. Direct peripheral access can slow the program, so use it sparingly.

---

### Cyclic Data Exchange Timing

#### Send Clock, Reduction Ratio and Update Time

The PROFINET RT cycle is built from a base clock of $31.25\ \mu s$. The **send clock** is a multiple of that base, and the **update time** of each device is the send clock multiplied by a **reduction ratio** $RR$:

$$T_{send} = n \times 31.25\ \mu s \qquad T_{update} = T_{send} \times RR$$

For example, $n = 32$ gives $T_{send} = 1\ ms$. With $RR = 2$ the update time is $2\ ms$.

The **watchdog time** that supervises a device is

$$T_{watchdog} = T_{update} \times F_{wd}$$

where $F_{wd}$ is the number of accepted update cycles with missing IO data (the default is typically 3). If no valid frame arrives within $T_{watchdog}$, the connection is considered failed and the failure alarm (station failure) is raised.

(svg_diagram) Cyclic frames with a send clock of 1 ms, a reduction ratio of 2 and a watchdog factor of 3:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 220" width="700" height="220" role="img" aria-label="Cyclic Update and Watchdog Timing (svg_diagram)">
<title>Cyclic Update and Watchdog Timing (svg_diagram)</title>
<g fill="none" stroke="currentColor" stroke-width="2">
<line x1="40" y1="120" x2="660" y2="120" />
<path d="M40 112V128 M80 112V128 M120 112V128 M160 112V128 M200 112V128 M240 112V128 M280 112V128 M320 112V128 M360 112V128 M400 112V128 M440 112V128 M480 112V128 M520 112V128 M560 112V128 M600 112V128 M640 112V128" />
<rect x="34" y="84" width="12" height="22" />
<rect x="114" y="84" width="12" height="22" />
<rect x="194" y="84" width="12" height="22" stroke-dasharray="3 3" />
<rect x="274" y="84" width="12" height="22" stroke-dasharray="3 3" />
<rect x="354" y="84" width="12" height="22" stroke-dasharray="3 3" />
<polyline points="120,60 120,52 360,52 360,60" />
</g>
<g fill="currentColor" font-family="monospace" font-size="12" text-anchor="middle">
<text x="350" y="22" font-size="15" font-weight="bold">Update and watchdog timing (svg_diagram)</text>
<text x="350" y="44">Watchdog = 3 x 2 ms = 6 ms after the last valid frame</text>
<text x="40" y="148">0 ms</text>
<text x="120" y="148">2 ms</text>
<text x="360" y="148">8 ms</text>
<text x="640" y="148">15 ms</text>
<text x="350" y="178">Ticks every 1 ms (send clock). Frames every 2 ms (reduction ratio 2).</text>
<text x="350" y="196">Solid frames arrive. Dashed frames are missing, so the watchdog expires at 8 ms.</text>
</g>
</svg>

#### Typical Settings in TIA Portal

| Setting | Location | Notes |
| --- | --- | --- |
| Send clock | Controller PROFINET interface, Advanced options, Real time settings, IO communication | Shared by all RT devices on the interface. [Unverified] Valid values depend on CPU and interface |
| Update time | Each IO-Device's PROFINET interface, Advanced options, Real time settings, IO cycle | "Automatic" lets TIA Portal choose a value, "Can be set" fixes it |
| Watchdog factor | Same page | Number of tolerated missing cycles |
| Priority of the IO cycle | Device interface | Used with prioritized startup and IRT options |

#### Bandwidth Estimate

The wire length of one RT frame carrying $L$ bytes of IO data is approximately

$$B_{frame} = \max(84,\ 48 + L)\ \text{bytes}$$

This covers the preamble (8 bytes), the Ethernet header with VLAN tag (18), the frame ID (2), the data, the status bytes (4), the FCS (4) and the inter-frame gap (12). The minimum frame is padded to 64 bytes on the wire, plus preamble and gap, which gives 84 bytes. The time on the wire at a line rate $R$ is

$$t_{frame} = \frac{8\, B_{frame}}{R}$$

**Worked example.** One controller port at $R = 100\ Mbit/s$ sends output frames to 100 devices, each with small data ($L \le 36$ bytes), every $2\ ms$:

- One frame: $t_{frame} = \dfrac{8 \times 84}{10^8} = 6.72\ \mu s$.
- 100 frames: $672\ \mu s$ per cycle.
- Load on the send direction: $\dfrac{672\ \mu s}{2\ ms} = 33.6\%$.

The device-to-controller direction carries a similar load. This estimate ignores alarms, acyclic traffic, non-real-time traffic and larger payloads, so treat it as a lower bound. [Inference] Faster update times, larger data blocks or daisy-chained devices that aggregate traffic on one link can raise the load to the point where non-real-time traffic is starved. Use the update times and the engineering tool's bandwidth information to check each link.

**Key Points**

- Do not set every device to the fastest update time. Match the update time to the real need of the process, for example 2–8 ms for general discrete I/O and slower for analog monitoring.
- Drives and motion applications often need shorter times than general I/O.
- A watchdog factor that is too low causes nuisance station failures on a noisy network. One that is too high delays the detection of real failures.

---

### Topology and Neighbor Detection

#### What Topology Configuration Provides

Each PROFINET device port sends LLDP frames that identify the device and the port. The controller learns which port is wired to which. When the planned topology is configured in the project, the system can:

- Detect wiring mistakes and report a topology mismatch.
- Replace a defective device without a programming device. The controller finds the new device by its position and assigns the stored name.
- Support IRT, where the signal propagation times along the actual cabling must be known.
- Show the cabling in the online and diagnostic views.

#### Configuring Topology

In the Topology view of TIA Portal, drag a line between the port of one device and the port of its neighbor. The result is shown in the Port interconnection properties (local port and partner port). To compare the planned topology with the real one, use the offline/online topology comparison in the Topology view.

| Port Setting | Purpose |
| --- | --- |
| Transmission rate and duplex | Typically automatic negotiation. Fixing the speed is possible for special cases |
| Enable autonegotiation and monitoring | Detects a mismatch between neighbors |
| Cable length / signal delay | Used for IRT timing calculations |
| Enable this port for use | A disabled port stops carrying traffic and can be used to cut unused links |
| Boundaries (sync, topology, peer-to-peer) | Limit where synchronization or LLDP information is passed on. [Unverified] Exact options depend on version |

#### Device Replacement Without Programming Device

For this feature to work:

1. The controller option for device replacement without exchangeable medium must be enabled in the PROFINET interface advanced options.
2. The topology must be configured and the real cabling must match it.
3. The replacement device must be in factory state, with no stored name.

The controller then detects the new device on the expected neighbor port and assigns the configured name and IP parameters automatically. [Unverified] Some devices need a factory reset first, and the exact procedure varies by device.

**Key Points**

- Always document and configure the topology, even when the application does not need IRT. It is the main enabler for quick device replacement.
- When a device behind a switch is replaced, the switch must also support LLDP so that the neighbor information is reliable.

---

### Network Topologies and Redundancy

#### Physical Topologies

| Topology | Description | Strengths | Limits |
| --- | --- | --- | --- |
| Star | Each device connects to a central switch | Failure of one link affects one device. Easy to diagnose | More switch ports and cabling |
| Line | Devices are chained through their integrated two-port switches | Little cabling, good for long machines | One failure cuts off all devices behind it. Delay grows with each hop |
| Tree | Several stars or lines joined by switches | Scales to large plants | Depends on the switch uplinks |
| Ring | A line closed into a ring with a redundancy manager | Survives one cable or device failure | Needs a redundancy protocol such as MRP |

Copper links use twisted pair (Category 5e or better) up to 100 m between nodes. Fiber optic cable is used for longer distances or electrically harsh environments. Typical connectors are RJ45 and M12 D-coded. Use full duplex with 100 Mbit/s or 1 Gbit/s, depending on the device and the port.

#### MRP (Media Redundancy Protocol)

**MRP**, defined in IEC 62439-2, provides ring redundancy for PROFINET. One node is the **MRP Manager (MRM)** and the others are **MRP Clients (MRC)**.

- In normal operation the manager blocks one of its two ring ports for data traffic, so the ring behaves like a line without loops.
- If a link or device in the ring fails, the manager opens the blocked port and the traffic flows along the remaining path.
- The time to restore communication is the **reconfiguration time**. [Unverified] Typical selectable maximum recovery times include 200 ms (the default for many projects) and shorter options. Check the supported values of your devices.

To configure MRP in TIA Portal:

1. Open the Topology view or the PROFINET interface of the device that will be the manager.
2. Under Media redundancy, set the role to Manager (Auto) for one device. Set the role to Client for the others.
3. Assign the ring ports (for example X1 P1 and X1 P2) and place all ring devices in one MRP domain.
4. Interconnect the ring ports in the Topology view so that the ring is closed physically.

[Unverified] If the reconfiguration time is longer than the watchdog time of a device, the device may report a station failure while the ring switches. Choose the watchdog factor and update time so that the longest MRP recovery stays inside the watchdog time.

#### CPU and System Redundancy

Redundant controller systems (for example S7-1500R/H) add redundancy for the controller itself. They offer different device connection variants, for example standard devices behind a redundant pair or system-redundant (S2) devices connected over two links. [Unverified] Details such as supported device types, connection variants and the number of devices depend on the product and version, so refer to the system manual for the redundant CPU.

---

### IRT and Isochronous Mode

**IRT (Isochronous Real-Time)** reserves time slots in each send cycle for cyclic IRT frames, so they are delivered with a fixed schedule and low jitter. Non-real-time traffic fits into the remaining time.

| Element | Role |
| --- | --- |
| Sync domain | A group of devices that share one clock. Devices in a domain must be IRT-capable |
| Sync master | Provides the clock for the domain. Usually the IO-Controller |
| Sync slave | Devices that synchronize to the master |
| IRT topology | The cabling must be configured so the engineering tool can calculate the schedule |
| RT class | The IO communication class of a device: RT or IRT, selected in the interface properties |
| Isochronous mode | Synchronizes the application (input read, program, output write) with the bus cycle |

[Unverified] TIA Portal offers different IRT options (for example flexible and high-performance variants with different configuration constraints). The names and the limits depend on the version and the devices.

#### Isochronous Mode Execution

In isochronous mode, a synchronous cycle OB (for example OB 61 to OB 64, on supported CPUs) runs exactly in step with the PROFINET cycle. Typical use cases include axes that must be commanded in the same cycle across many drives. The steps are:

1. Configure the sync domain with the controller as sync master.
2. Set RT class IRT for all devices that need it.
3. Enable isochronous mode for the device and assign the synchronous cycle OB.
4. Select the input and output address ranges that belong to the isochronous process image.
5. Make sure the total of the isochronous input, program and output time fits into the application cycle. This is checked in the engineering tool.

**Key Points**

- Use IRT only where it is needed. RT is simpler and fully adequate for most discrete and process I/O.
- IRT requires IRT-capable hardware at every point in the path. Standard unmanaged switches cannot be used within an IRT domain.

---

### Advanced Features

#### Shared Device

A **Shared Device** lets several IO-Controllers access one IO-Device, with each controller assigned different modules or submodules. A common use is an ET 200 station with some modules for the standard controller and some for a safety controller. In TIA Portal, set the controller assignment per module in the Device view of the shared device. [Unverified] Support and the supported number of controllers depend on the device and the CPU.

#### I-Device

An **I-Device** is a CPU that also acts as an IO-Device. It exchanges data with a higher-level controller through configured **transfer areas**, which are address ranges that the higher-level controller sees as normal input and output modules. Typical uses are coupling machine controllers to a line controller and splitting a large program into independently engineered sections.

| Step | Action |
| --- | --- |
| 1 | In the lower-level CPU, enable "IO device" in the PROFINET interface operating mode |
| 2 | Define transfer areas (direction, length, local address range) |
| 3 | Export the I-Device description (a GSD) or, in the same project, assign the I-Device to the higher-level controller in the Network view |
| 4 | Compile and download both controllers |

#### Prioritized Startup (Fast Startup)

For applications such as tool changers that need to start a device in a short time after connecting, the **prioritized startup** option (FSU) skips parts of the normal startup. The device is configured with the option enabled, and the controller port must be configured to keep the device's name and addressing stable. [Unverified] Achievable startup times depend on the device and the controller.

#### Configuration Control (Option Handling)

With **configuration control**, one project describes a maximum configuration of an IO-Device. At runtime the user program sends the controller a data record (record 196 in the documented approach) that defines which modules are actually present. This allows one program to support machine variants. [Unverified] Support, the instruction used to send the record and the data format depend on the device and version, so refer to the documentation for the chosen device.

#### Enabling and Disabling Devices

The `D_ACT_DP` instruction can activate, deactivate or query a PROFINET IO device from the program, for example to take a tool changer station out of service without a station-failure alarm. [Unverified] The exact mode parameters depend on the CPU, so refer to the instruction help.

#### Other Options

- **PROFIenergy** lets the program switch devices into energy-saving states during pauses.
- **PROFIsafe** runs safety-related communication over the same PROFINET network with additional safety protocol layers.
- **PROFINET Security** and device access protection options exist on newer hardware. [Unverified] Support depends on device and firmware.

---

### Programming Interface

#### Diagnostic Organization Blocks

| OB | Event | Typical Use |
| --- | --- | --- |
| OB 82 | Diagnostic error interrupt | Module reports a channel fault (for example wire break) |
| OB 83 | Pull or plug of modules | A module was removed or inserted |
| OB 86 | Rack or station failure | IO-Device failed or returned |
| OB 122 | I/O access error | The program accessed an address that cannot be read or written |

If an OB for an event is missing and the event occurs, the CPU may go to STOP. Behavior depends on the CPU and the event, so create the OBs for events that should not stop the machine.

#### Common Instructions

| Instruction | Purpose |
| --- | --- |
| `DeviceStates` | Reports the state of all devices of an IO system as a bit array |
| `ModuleStates` | Reports the module states of a device |
| `GET_DIAG` | Reads diagnostic information from a hardware component |
| `RDREC` / `WRREC` | Acyclic read and write of data records |
| `RALRM` | Reads additional alarm information inside an alarm OB |
| `LOG2GEO` / `GEO2LOG` | Convert between a hardware identifier and a geographical address |
| `Get_Name` | Reads the PROFINET device name of a device |
| `Get_IM_Data` | Reads identification and maintenance (I&M) data |
| `D_ACT_DP` | Activates or deactivates an IO device |

**Example: Device Failure Handler in OB 86 (SCL)**

```pascal
// Organization block "Rack_Flt" (OB 86). The input LADDR identifies the failed station.
IF #Event_Class = 16#39 THEN        // incoming event: station failure
    "Diag".StationFault := TRUE;
    "Diag".FaultLaddr   := #LADDR;
ELSIF #Event_Class = 16#38 THEN     // outgoing event: station returned
    "Diag".StationFault := FALSE;
END_IF;
```

The event class codes shown are typical for the rack or station failure OB. [Unverified] Confirm the codes and the available input parameters in the OB help of your CPU. When several devices can fail at the same time, use `DeviceStates` to evaluate the whole system instead of keeping a single flag.

**Example: Polling Device States (SCL)**

```pascal
// #ioSystem holds the hardware identifier of the IO system.
// #faultyDevices is an Array[0..n] of Bool. Element 0 is a group indication.
#ret := DeviceStates(LADDR := #ioSystem,
                     MODE  := 2,                 // 2 = faulty devices
                     STATE := #faultyDevices);

IF #ret = 0 AND #faultyDevices[0] THEN
    "Diag".AnyDeviceFaulty := TRUE;
ELSE
    "Diag".AnyDeviceFaulty := FALSE;
END_IF;
```

[Unverified] The mode values, the array layout (including the meaning of element 0) and the return codes can vary by CPU and instruction version, so confirm them in the online help.

**Example: Reading I&M0 Data with RDREC (SCL)**

```pascal
"RDREC_DB"(REQ    := #readReq,
           ID     := #hwId,          // hardware identifier of the device or module
           INDEX  := 16#AFF0,        // I&M0 record
           MLEN   := 64,
           VALID  => #valid,
           BUSY   => #busy,
           ERROR  => #err,
           STATUS => #status,
           LEN    => #len,
           RECORD := #imBuffer);     // Array[0..63] of Byte
```

Keep `REQ` active until `BUSY` returns to FALSE. The I&M0 record holds the vendor ID, order number, serial number and firmware versions of the device. [Unverified] The record length can differ from the value shown, so use the size the device reports.

---

### Diagnostics and Troubleshooting

#### Tools

| Tool | Use |
| --- | --- |
| Accessible devices (online access) | Finds devices on the network, even without correct names or IPs |
| Online & diagnostics | Shows the diagnostic buffer, assigns names and IP addresses, runs a flash test (LED identification), and resets to factory settings |
| Network view online status | Colored indication of faulty or missing devices |
| Topology view online | Compares planned and actual cabling and shows port status |
| Diagnostic buffer | Time-stamped events of the CPU and the PROFINET interface |
| Web server | Browser-based diagnosis of the CPU and, on supported hardware, of the IO system |
| SNMP tools | Network-wide monitoring of switch and device status |
| Packet capture (for example Wireshark) | Analyzes DCP, LLDP, RPC and RT frames. A PROFINET dissector is available |

#### Common Faults

| Symptom | Likely Cause | Remedy |
| --- | --- | --- |
| Device does not start (BF LED flashing, no connection) | Device name missing, different from the project, or invalid | Assign the correct device name online. Compare the project name and the stored name |
| Intermittent station failures | Update time too short, watchdog too low, cable or connector faults, overloaded network | Check link quality and port statistics, increase the watchdog factor, reduce traffic |
| Duplicate IP address warnings | Two nodes share an address | Review the address plan, scan the network and fix |
| Device reports module mismatch (module type error) | Project does not match the real hardware or firmware | Compare the configured and actual modules, update the GSDML |
| Topology mismatch | The wiring differs from the configured topology | Fix the cabling or update the topology |
| Device replacement fails | Topology not configured, device not in factory state, or the option is disabled | Configure the topology, reset the device, enable the option |
| Controller cannot see devices after switch change | The switch blocks multicast or the DCP/LLDP traffic, or uses VLAN settings that block RT priority frames | Review the switch configuration |
| Fast loops jitter | Standard non-IRT path, a congested link or a program cycle time issue | Use cyclic interrupts and process image partitions, consider IRT |
| Ring recovery causes failures | MRP recovery time exceeds the watchdog time | Align the MRP recovery time with the device watchdog times |

```mermaid
flowchart TD
    A["IO-Device not running"] --> B{"Link LED on and stable?"}
    B -- "No" --> C["Check cable, connector, port settings, switch port"]
    B -- "Yes" --> D{"Device visible in Accessible devices?"}
    D -- "No" --> E["Check power, subnet, VLAN, firewall, device firmware"]
    D -- "Yes" --> F{"Device name equals project name?"}
    F -- "No" --> G["Assign PROFINET device name online"]
    F -- "Yes" --> H{"Module or topology mismatch reported?"}
    H -- "Yes" --> I["Compare configured and actual modules and topology"]
    H -- "No" --> J["Check diagnostic buffer, update time, watchdog, network load"]
```

---

### Network Design Guidelines

| Area | Guideline |
| --- | --- |
| Switches | Use managed switches that are suitable for PROFINET. Make sure LLDP, SNMP and the VLAN priority of RT frames are handled correctly |
| Segmentation | Keep the IO network in its own subnet or VLAN. Use a firewall or a router between the IO network and the plant or office network |
| Link speed | Use full duplex. Use gigabit uplinks between switches when the aggregate IO load is high |
| Cable and connectors | Use certified PROFINET cable types and the correct connector system for the environment (vibration, moisture, dust) |
| Cable length | Observe the 100 m limit per copper segment. Use fiber for longer links |
| Daisy chains | Limit the line depth. [Unverified] Practical limits depend on update times, device delays and load |
| Multicast | Be aware that some switch features (for example IGMP snooping) can affect non-PROFINET traffic. Test the configuration |
| Spare capacity | Leave bandwidth for engineering, diagnostics and non-real-time traffic |

---

### Security Considerations

- Place the controller's IO interface in a protected network zone. Control access from other zones with a firewall.
- Protect the CPU with access levels and passwords. Disable features that are not needed (for example unused web or communication services).
- Keep device firmware up to date, and test updates before deployment. [Unverified] Security features differ between hardware generations.
- Restrict physical access to switch ports and use port disabling for unused ports.
- Monitor the network with SNMP and a log of changes.

---

### Commissioning Checklist

| Step | Check |
| --- | --- |
| 1 | Network plan, address plan and naming scheme are documented |
| 2 | Hardware, firmware and GSDML versions match the project |
| 3 | The controller IP address is set, and the engineering PC is in the same subnet |
| 4 | Devices are scanned in Accessible devices, and device names are assigned |
| 5 | Topology is configured and compared with the real cabling |
| 6 | Update times and watchdog factors are set and checked against the network load |
| 7 | Diagnostic OBs and alarm handling are in place |
| 8 | MRP (if used) is tested by disconnecting a ring cable, and the recovery time is observed |
| 9 | Device replacement is tested with a factory-reset device |
| 10 | The project and the network configuration are archived, together with the TIA Portal and firmware versions |

---

### Best Practices

- Define the naming scheme before engineering starts, and apply it consistently to controllers, devices and ports.
- Keep one IO system per logical machine section so that faults and loads stay contained.
- Document the intended topology in the project, even when the application does not use IRT.
- Choose update times from the process requirement and check the load, instead of using the fastest option everywhere.
- Handle device failure explicitly in the program, for example to bring the machine to a safe state and to inform the operator.
- Use I&M data (`Get_IM_Data`, `RDREC`) to record serial numbers and firmware versions for maintenance.
- Test redundancy and replacement procedures during commissioning, not after the first fault.
- Keep a spare device set with factory settings for critical stations.

**Conclusion**

PROFINET configuration combines naming and addressing, timing, topology and diagnostics. A reliable setup starts with a clear naming and addressing plan, a topology that matches the real cabling, update times matched to the application, and a program that reacts to device failures. Features such as IRT, MRP, Shared Device, I-Device and configuration control are available when the application needs them. Their support and exact parameters depend on the CPU, device, firmware and TIA Portal version, so verify them against the documentation for your hardware.

**Hands-On Exercises**

1. Create a project with an S7-1500 CPU and two ET 200SP stations. Assign names such as `dist-io-01` and `dist-io-02`. Download, assign the names online and verify the connection.
2. Calculate the frame load for 40 devices with 20-byte data at a 1 ms update time on a 100 Mbit/s link, using $B_{frame} = \max(84,\ 48 + L)$.
3. Configure the topology, then unplug a device and replace it with a factory-reset unit. Observe whether the controller assigns the name automatically.
4. Build an MRP ring with one manager and three clients. Disconnect one ring cable and measure how long the process data is interrupted.
5. Write an OB 86 handler and a `DeviceStates` evaluation that sets an alarm tag for the failed station.
6. Read the I&M0 record of a device with `RDREC` and display the firmware version on an HMI screen.

**Related Topics**

- PROFINET IRT planning, sync domains and isochronous mode
- PROFINET over TSN and Time-Sensitive Networking concepts
- Media Redundancy Protocol (MRP) interconnection and other ring protocols
- S7-1500R/H system redundancy and S2 device connection
- PROFIsafe and safety programming over PROFINET
- PROFIenergy and energy management
- PROFINET with drives: PROFIdrive telegrams and SINAMICS commissioning
- Network security design for industrial automation (zones and conduits)
- SNMP monitoring and network diagnostics with Siemens tools
- OPC UA and other IT-based communication on the same PLC interface