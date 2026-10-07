## EtherNet/IP Configuration


### Overview

**EtherNet/IP** (EtherNet Industrial Protocol) is an industrial application-layer protocol that carries the **Common Industrial Protocol (CIP)** over standard Ethernet, TCP, and UDP. It is specified and managed by ODVA. In Rockwell Automation's **Logix 5000** platform (ControlLogix, CompactLogix, GuardLogix, Compact GuardLogix), EtherNet/IP is the primary network for I/O, controller-to-controller data exchange, drive and motion connectivity, HMI access, and engineering access.

Configuration is performed in **Studio 5000 Logix Designer** (formerly RSLogix 5000) in the **I/O Configuration** tree of the controller project, together with IP settings on the hardware itself (through BOOTP/DHCP, rotary switches, Logix Designer, or a tool such as Rockwell's BOOTP/DHCP Server or the FactoryTalk Linx network browser). Menu names, dialog layouts, and limits vary by software version, controller family, and firmware revision. Verify details in the EtherNet/IP Network Configuration User Manual (ENET-UM001), the Logix 5000 Controllers I/O and Tag Data Programming Manual, and the Product Compatibility and Download Center (PCDC).

**Key Points**

- EtherNet/IP uses **explicit messaging** (TCP port 44818) for configuration, diagnostics, and on-demand reads/writes, and **implicit (I/O) messaging** (UDP port 2222) for cyclic, connection-based data exchange.
- Every EtherNet/IP device needs a unique **IP address**, subnet mask, and (if routed) gateway. Address assignment is done outside the I/O tree; module addition in the I/O tree only tells the controller *which* address to connect to.
- Each module in the I/O Configuration creates one or more **CIP connections** at a chosen **Requested Packet Interval (RPI)**. Controller and communication-module **connection limits** constrain the design.
- **Electronic keying** verifies module identity and revision at connection time.
- Network design (segmentation, multicast handling, DLR rings, QoS) influences determinism as much as the software settings do.

### Protocol Layers

```mermaid
flowchart TB
    subgraph APP["Application Layer"]
        CIP["CIP: objects, services, device profiles"]
    end
    subgraph ENCAP["Encapsulation"]
        EXP["Explicit messaging: TCP 44818 (also UDP 44818 for discovery)"]
        IMP["Implicit I/O messaging: UDP 2222"]
    end
    subgraph TRANS["Transport and Network"]
        TCP["TCP"]
        UDP["UDP (unicast or multicast)"]
        IP["IP"]
    end
    subgraph LINK["Data Link and Physical"]
        ETH["Ethernet IEEE 802.3"]
    end
    CIP --> EXP --> TCP --> IP
    CIP --> IMP --> UDP --> IP
    IP --> ETH
```

| Message Class | Transport | Port | Typical Use |
| --- | --- | --- | --- |
| **Explicit (connected or unconnected)** | TCP | 44818 | MSG instruction, configuration, tag reads/writes, diagnostics, going online |
| **Implicit (I/O)** | UDP | 2222 | Cyclic produced/consumed I/O data with an RPI |
| **Discovery** | UDP | 44818 | Device identification (ListIdentity) used by browsing tools |

### Addressing and Network Fundamentals

#### IP Address Assignment Methods

| Method | Description | Notes |
| --- | --- | --- |
| **BOOTP/DHCP** | Device requests an address from a server, often shipped as the factory default | Rockwell BOOTP/DHCP Server tool associates a MAC address with an IP; address must be *disabled from BOOTP* after setting for permanence |
| **Rotary switches / thumbwheels** | Set the last octet (for example, `192.168.1.xxx`) on certain adapters and modules | If switches are set to a valid value, the device uses `192.168.1.xxx`; a setting outside the valid range enables software configuration |
| **Software configuration** | Set through Logix Designer (controller port properties), the module's web page, or FactoryTalk Linx / RSLinx Classic | Persistent once stored |
| **Studio 5000 controller Ethernet port** | Set on the Internet Protocol tab of the controller or module properties | Applies to embedded Ethernet ports of CompactLogix and 1756-L8x |
| **Duplicate IP detection (ACD)** | Address Conflict Detection identifies duplicates at power-up | Supported on many modern devices |

A typical private addressing plan:

```plaintext
Network:        192.168.10.0 / 255.255.255.0
Gateway:        192.168.10.1
Controller:     192.168.10.10
HMI:            192.168.10.20
Drive 1:        192.168.10.31
Remote I/O 1:   192.168.10.41
Engineering PC: 192.168.10.100
```

Subnet and address planning must be coordinated with the site IT/OT network policy. Avoid using the same subnet for the plant floor and the corporate network unless the design requires it and appropriate protections are in place.

#### Ports and Firewall Considerations

| Port | Protocol | Use |
| --- | --- | --- |
| 44818 | TCP/UDP | EtherNet/IP explicit messaging and discovery |
| 2222 | UDP | EtherNet/IP implicit I/O |
| 80 / 443 | TCP | Device web pages (HTTP/HTTPS) |
| 161 / 162 | UDP | SNMP |
| 123 | UDP | NTP (time synchronization) |
| 319 / 320 | UDP | CIP Sync / IEEE 1588 PTP |
| 2221 | TCP/UDP | CIP Security (EtherNet/IP over TLS/DTLS) [Inference: verify the port for your firmware] |

Firewall rules should allow only what is necessary between zones.

### Communication Path Architecture

```mermaid
flowchart LR
    PC["Engineering workstation (Studio 5000)"] --> DRV["FactoryTalk Linx or RSLinx Classic driver"]
    DRV --> SW["Managed Ethernet switch"]
    SW --> CPU["Controller embedded Ethernet port or 1756-EN2T/EN4TR"]
    SW --> ADP["Remote adapter: 5069-AEN2TR, 1734-AENTR"]
    SW --> DRVU["Drive: PowerFlex 755 with embedded EtherNet/IP"]
    SW --> HMI["PanelView Plus"]
    ADP --> RIO["Remote I/O modules"]
```

### Configuring EtherNet/IP in Studio 5000 Logix Designer

#### Step 1: Set the Controller or Communication Module Address

1. Open the controller **Properties** (or the properties of the 1756-EN2T/EN4TR bridge in the I/O tree).
2. On the **Internet Protocol** tab (or **Port Configuration** tab, depending on the version), select **Manually configure IP settings**.
3. Enter the IP address, subnet mask, and gateway. Optionally set DNS and domain name.
4. Set the **port speed and duplex** (Auto-negotiate is recommended unless a device requires a fixed setting).
5. Download the change online, or use the module web page or a network tool for initial address setting on a device that has no address.

Changing a controller's IP address while online can drop the connection you are using. Plan the change and confirm the new communication path.

#### Step 2: Add the Ethernet Communication Module (Chassis-Based Systems)

For ControlLogix with a separate bridge module:

1. In the Controller Organizer, right-click the **1756 Backplane** in the I/O Configuration tree and choose **New Module**.
2. Select the bridge (for example, `1756-EN2T`, `1756-EN2TR`, `1756-EN4TR`).
3. Enter the **name**, **slot**, and **IP address**.
4. Set **electronic keying**, then confirm.

The controller reaches EtherNet/IP devices *through* this module. For CompactLogix 5370/5380 and ControlLogix 5580 controllers with **embedded Ethernet ports**, the port appears in the tree automatically (for example, as an Ethernet network under the controller).

#### Step 3: Add Remote I/O Adapters and Devices

1. Right-click the **Ethernet** network (under the bridge or controller) in the I/O Configuration tree and choose **New Module**.
2. Select the device: adapter (`5069-AEN2TR`, `1734-AENTR`, `1794-AENTR`), drive (PowerFlex), or a generic device.
3. On the **General** tab, set the **Name**, **Description**, and **IP Address**.
4. Choose the **Module Definition** (revision, electronic keying, connection type, data format, and chassis size for chassis-type adapters).
5. Build the remote I/O by right-clicking the adapter and adding modules beneath it.
6. Review the **Connection** tab for RPI, inhibit, and fault options.

```mermaid
flowchart TD
    CTRL["Controller: Line1_PLC"]
    CTRL --> BP["1756 Backplane"]
    BP --> EN["1756-EN2T: slot 2, 192.168.10.11"]
    EN --> NET["Ethernet"]
    NET --> A1["1734-AENTR: Remote_Rack1, 192.168.10.41"]
    A1 --> M1["1734-IB8: slot 1"]
    A1 --> M2["1734-OB8: slot 2"]
    NET --> D1["PowerFlex 755: Conv_Drive, 192.168.10.31"]
    NET --> G1["Generic Ethernet Module: Vision_Cam, 192.168.10.60"]
```

#### Step 4: Choose the Module Definition

| Setting | Description |
| --- | --- |
| **Series and revision** | Major and minor firmware revision expected by the configuration |
| **Electronic keying** | Compatible Module, Exact Match, or Disable Keying |
| **Connection** | Data (owner), Listen Only, or Input Only, depending on module type |
| **Data format** | Integer, floating point, or module-specific formats for analog modules |
| **Chassis size** (adapters) | Number of slots in the remote chassis |
| **Comm format** | Determines the layout of the connection and module-defined tags |

Selecting an incorrect **comm format** creates a mismatch with the module's expected connection data, resulting in a connection fault.

#### Step 5: Set the RPI

The **RPI** is the interval at which the controller and the module exchange the cyclic connection data.

| Parameter | Description |
| --- | --- |
| **RPI range** | Typically 0.2 ms to 750 ms for I/O modules; the allowed range depends on the module and network |
| **Default** | Commonly 20 ms for many I/O modules; varies by module type |
| **Scope** | Set per connection in the module properties on the **Connection** tab |

$$\text{Packets per second (module)} = \frac{1000}{RPI\ (\text{ms})}$$



$$\text{Connection load} \approx \sum_{m} \frac{1000}{RPI_m}\ \text{packets/s}$$

**Example**: A module at $RPI = 10$ ms produces 100 packets per second in each direction (input and output as applicable). Ten such modules add about 1000 packets per second per direction. Shorter RPIs increase controller CPU load, communication module load, and network traffic.

**RPI selection guidance**

| Signal type | Typical RPI |
| --- | --- |
| General discrete I/O | 10 to 50 ms |
| Analog process I/O | 50 to 200 ms |
| Drives (speed reference, status) | 10 to 50 ms |
| Motion / CIP Motion axes | Set by the Coarse Update Period of the motion group |
| Event or time-stamped inputs | As required by the application |

The values above are typical starting points, not requirements [Inference]. Determine actual values from the process dynamics, the module specification, and measured network and controller loading.

A common rule of thumb is to set the RPI to no faster than the application needs, and to keep it **no faster than about one-half to one-third of the fastest periodic task** that consumes the data [Inference: a common design guideline, not a fixed standard].

#### Step 6: Configure Electronic Keying

| Keying Option | Behavior | Typical Use |
| --- | --- | --- |
| **Exact Match** | Vendor, product type, catalog number, major and minor revision must all match | Validated or regulated systems |
| **Compatible Module** | Module can emulate an older revision of the same catalog; major revision must be equal or higher | General production; allows replacement with newer minor revisions |
| **Disable Keying** | No checks | Commissioning only; risk of wrong module or wrong data mapping |

Use the most restrictive keying that operations can maintain. Setting **Disable Keying** in production is discouraged, because a wrong module can produce misinterpreted data or unexpected outputs.

#### Step 7: Configure Module Fault Behavior

| Setting | Effect |
| --- | --- |
| **Major Fault On Controller If Connection Fails While in Run Mode** | The controller faults if the module connection is lost during Run |
| **Inhibit Module** | Prevents communication with the module; used during development or with hardware absent |
| **Unicast / Multicast** | Selects the delivery method for input data on modules that allow the option |
| **Fault and program state actions** | Output behavior on communication failure (hold, reset to a value) is configured per module |

Choose the fault option carefully. A connection loss on a safety-critical or process-critical device should have a defined, reviewed response.

#### Step 8: Use the Generic Ethernet Module for Third-Party Devices

For devices without an Electronic Data Sheet (EDS) file installed, use the **Generic Ethernet Module** (`ETHERNET-MODULE`):

| Field | Description |
| --- | --- |
| **Comm Format** | Data-SINT, Data-INT, or Data-DINT; determines how connection data is exposed |
| **Input assembly instance / size** | Assembly instance number and size in elements, from the device documentation |
| **Output assembly instance / size** | Assembly for controller-to-device data |
| **Configuration assembly instance / size** | Optional configuration data; size may be zero |
| **IP address** | Address of the device |

```plaintext
Example (values from a hypothetical vendor manual):
Comm Format:            Data - SINT
Input  Instance / Size: 101 / 32
Output Instance / Size: 100 / 16
Config Instance / Size: 102 / 0
RPI:                    20 ms
```

The assembly instance numbers and sizes are device-specific and must come from the vendor documentation. Where available, an **Add-On Profile (AOP)** or an EDS-based registration provides a complete definition and is preferred to the Generic module.

### EDS Files and Add-On Profiles

| Item | Description |
| --- | --- |
| **EDS (Electronic Data Sheet)** | Text file describing a CIP device's identity, parameters, and connections; registered with the **EDS Hardware Installation Tool** |
| **Add-On Profile (AOP)** | Software component that adds a device type and configuration dialog to Logix Designer |
| **Device Type Manager (DTM) / EDS in FactoryTalk Linx** | Used by network configuration tools for parameter access |
| **Registration** | Install EDS or AOP files before adding the device so it appears in the **Select Module Type** catalog |

Keep EDS and AOP versions consistent across engineering workstations to avoid project incompatibilities.

### Module-Defined Tags

When a module is added, Logix Designer creates tags according to the module name and data structure.

| Tag Pattern | Meaning |
| --- | --- |
| `Remote_Rack1:I.Data` | Input data for a remote adapter and module set (rack-optimized format) |
| `Remote_Rack1:1:I.Data` | Input data of the module in slot 1 (direct connection format) |
| `Remote_Rack1:2:O.Data` | Output data of the module in slot 2 |
| `Conv_Drive:I.OutputFreq` | Drive input structure member (from the AOP) |
| `Vision_Cam:I.Data[0]` | Generic module input array element |

Module-defined tags are controller-scoped and follow the module name. Renaming a module renames its tags and the references to them.

**Example: alias tags for readability**

```plaintext
Start_PB      -> Remote_Rack1:1:I.Data.0
Stop_PB       -> Remote_Rack1:1:I.Data.1
Motor_Run_Out -> Remote_Rack1:2:O.Data.0
```

### Connections and Limits

Each I/O module, produced/consumed tag, and MSG can use a **CIP connection**. Connection resources are finite on both the controller and the communication module.

| Connection Type | Consumes Connections On |
| --- | --- |
| Direct I/O connection to each module | Controller and communication module |
| Rack-optimized connection (one connection for a chassis-based adapter) | Fewer connections than direct, with a shared data image |
| Produced/consumed tag | Both controllers |
| MSG (connected) | Both ends for the duration of the transfer |
| Class 3 (explicit) connection from HMI/OPC or PC | Communication module or controller |

| Concept | Description |
| --- | --- |
| **Rack optimization** | Single connection for a group of digital I/O in a remote chassis; conserves connections but shares one RPI |
| **Direct (none) connection** | One connection per module; permits per-module RPI and diagnostics; uses more connections |
| **Listen-only** | A second controller listens to an existing input connection without owning the module |

Maximum connection counts differ by controller model, communication module, and firmware. Check the Connection Usage in **Controller Properties** or the module properties, and consult the controller manual. Use the Integrated Architecture Builder for sizing.

### Controller-to-Controller Communication

#### Produced and Consumed Tags

| Step | Producer | Consumer |
| --- | --- | --- |
| 1 | Create a controller-scoped tag of a UDT or array type | Create a tag of the **identical** data type |
| 2 | Set tag type to **Produced**; set the maximum number of consumers | Set tag type to **Consumed** |
| 3 | Confirm the communication module in the producer's I/O tree | Add the **producer controller** as a module in the I/O tree; choose the producer's tag name and **RPI** |

Requirements and cautions:

- The data type must match exactly on both sides; a UDT change on one side breaks the connection until both are updated.
- Produced tags are limited in size (a maximum of 500 bytes for a produced tag; verify the limit for your firmware).
- Each consumer opens its own connection. Multicast reduces producer load when multiple consumers exist on suitable network infrastructure.

#### MSG Instruction

The **MSG** instruction performs explicit messaging.

| Field | Description |
| --- | --- |
| **Message type** | CIP Data Table Read, CIP Data Table Write, CIP Generic, and PLC-5/SLC typed messages |
| **Source / Destination element** | Tag holding the data to be sent or received |
| **Number of elements** | Count of elements to transfer |
| **Path** | Route to the target |
| **Cache connections** | Keeps the connection open for repeated messages |
| **Connected / unconnected** | Selection affects connection usage and timeout behavior |

**Path example**: `Line2_PLC` (a browsed module name) or explicit path `2, 192.168.10.12, 1, 0`, meaning the local bridge in slot 2, the target IP address, the target backplane, and the target controller in slot 0. The exact syntax depends on the topology.

**Example: Structured Text trigger for a MSG**

```pascal
// Msg_Read is of data type MESSAGE; Trigger_Read is a BOOL; both are controller or program tags
IF Trigger_Read AND NOT Msg_Read.EN AND NOT Msg_Read.DN THEN
    MSG(Msg_Read);
END_IF;

IF Msg_Read.DN OR Msg_Read.ER THEN
    Trigger_Read := 0;
END_IF;
```

Check `Msg_Read.ER` and `Msg_Read.ERR` (the extended error code) for troubleshooting. Trigger a MSG on a controlled condition or a timer, not continuously in every scan.

### Drives and Motion Devices

| Topic | Practice |
| --- | --- |
| **PowerFlex and Kinetix drives** | Add through the AOP or profile; the drive's IP is set separately on the device or with the configuration tool |
| **Data Links / Datalinks** | Drive parameters mapped into cyclic data for speed feedback, current, and status |
| **CIP Motion (Kinetix)** | The axis is created in a **Motion Group**; the **Coarse Update Period** controls the motion planner and axis update rate |
| **Time synchronization** | CIP Sync (IEEE 1588 PTP) provides a shared time base for coordinated motion and time-stamped I/O |
| **Ring topologies** | Some motion drives require DLR or a compatible topology; check the drive manual |

### Network Topologies

```mermaid
flowchart TB
    subgraph STAR["Star topology"]
        S0["Managed switch"] --- S1["Controller"]
        S0 --- S2["Drive"]
        S0 --- S3["Remote I/O"]
        S0 --- S4["HMI"]
    end
    subgraph LINEAR["Linear topology"]
        L1["Controller"] --- L2["Device A (dual-port)"] --- L3["Device B (dual-port)"] --- L4["Device C (dual-port)"]
    end
    subgraph DLR["Device Level Ring"]
        R1["Ring supervisor"] --- R2["Device 1"] --- R3["Device 2"] --- R4["Device 3"] --- R1
    end
```

| Topology | Description | Trade-Offs |
| --- | --- | --- |
| **Star** | Devices connect to a central managed switch | Simple and predictable; switch is a single point of failure |
| **Linear (daisy chain)** | Devices with embedded dual-port switches chain together | Low cabling cost; a break or a power loss can isolate downstream devices |
| **Device Level Ring (DLR)** | Ring of devices with a **ring supervisor**; single-fault tolerant | Recovery times are typically on the order of milliseconds to tens of milliseconds [Inference: depends on ring size and device support]; requires DLR-capable devices |
| **Parallel Redundancy Protocol (PRP)** | Two independent networks carry duplicate frames | Bumpless redundancy on supported hardware [Unverified: check device support] |
| **Rapid Spanning Tree (RSTP)** | Switch-level redundancy | Slower recovery than DLR; used across larger networks |

#### DLR Configuration Notes

- Enable **Beacon-based ring supervisor** on one or more supervisor-capable devices, with one active supervisor at a time (others act as backups).
- A ring **must not** have devices without DLR support inserted in the ring path unless they are connected through a suitable switch that supports DLR.
- Connect the ring to the rest of the network through a supervisor-compatible switch or a redundant gateway, following the Rockwell ENET-UM001 guidance.
- Monitor ring status from the module diagnostics or web page.

### Network Infrastructure Settings

| Topic | Guidance |
| --- | --- |
| **Managed switches** | Prefer industrial managed switches with **IGMP snooping**, VLAN support, QoS, and port mirroring for diagnostics |
| **Multicast** | I/O implicit messaging can use multicast. Without **IGMP snooping**, multicast traffic floods all ports; use IGMP snooping and a querier |
| **Unicast option** | Select unicast for input connections where multicast is not desired and the producer supports it |
| **VLANs** | Separate traffic classes (I/O, HMI, IT) with VLANs and inter-VLAN routing controlled by firewalls |
| **QoS / DSCP** | CIP traffic supports DSCP marking of I/O (implicit) and explicit traffic; configure in the **Quality of Service** settings of the module and the switches consistently |
| **Speed and duplex** | Prefer auto-negotiation on both ends, or fix both ends identically |
| **Cabling** | Shielded Cat 5e/6 for industrial environments, within 100 m per segment; fiber for longer distances and noisy environments |
| **Broadcast domains** | Keep broadcast domains modest; avoid unnecessary broadcast sources |

**Example: switch configuration goals**

```plaintext
- IGMP snooping: enabled, with an IGMP querier on the VLAN
- Storm control: enabled with appropriate thresholds
- Unused ports: disabled
- Port security: MAC or 802.1X, as required by the site security policy
- Management interface: separate VLAN, secured with authentication
- Spanning tree: RSTP enabled on non-DLR uplinks
```

### Diagnostics and Monitoring

| Tool | Use |
| --- | --- |
| **I/O Configuration tree status icons** | Yellow triangle for warnings or a connection in progress; red for a faulted connection |
| **Module Properties > Connection tab** | Connection status, fault code, and text |
| **Controller Properties > Major Faults / Minor Faults** | Faults such as connection loss (I/O fault) |
| **Controller Properties > Advanced > Connection statistics** (varies) | Connection usage |
| **Module web pages** | Diagnostics for Ethernet statistics, DLR status, CPU and connection usage |
| **FactoryTalk Linx / RSLinx Classic** | Browse the network, view device identity, and access the Module Configuration |
| **Logix Designer `GSV` instruction** | Read module or connection status (for example, `MODULE` object attributes such as `EntryStatus`, `FaultCode`) from logic |
| **Wireshark** | Protocol analysis of EtherNet/IP and CIP (filters `enip`, `cip`, `cipio`) |
| **SNMP / CIP diagnostic objects** | Network management systems |

**Example: reading module status with GSV in Structured Text**

```pascal
// Remote_Rack1 is a module in the I/O tree; RackStatus is a DINT tag
GSV(Module, Remote_Rack1, EntryStatus, RackStatus);
```

Interpretation of `EntryStatus` bits (for example, whether the module is faulted, inhibited, or running) is documented in the Logix 5000 System Attributes and Instruction reference. Attribute names and availability vary by version and controller.

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Module shows a yellow triangle or "Connecting" | Wrong IP, device offline, keying mismatch, or connection not yet established | Check the IP, ping the device, verify the cable and switch, confirm the keying and revision |
| Electronic keying fault | Catalog, series, or revision mismatch | Compare the physical module to the configuration, update the configuration or the firmware, review the keying setting |
| Connection timeout (fault code 16#0203) | Loss of packets; RPI too fast; network congestion | Increase the RPI, check the cabling and switch health, verify multicast handling |
| Connection request error / "Connection in use" | Another controller owns the exclusive connection, or the connection limit is reached | Check ownership, use listen-only where appropriate, review connection counts |
| Module unresponsive after an IP change | Duplicate IP address, subnet mismatch, or gateway mistake | Check for duplicates with a network scan, verify the mask and gateway |
| Intermittent I/O faults | EMC, cable damage, marginal port, or a bad switch | Replace the cable, check the port counters, review the grounding and shielding |
| High network utilization | Multicast flood, overly aggressive RPIs | Enable IGMP snooping, increase the RPI, segment the network |
| HMI or MSG communication slow | Controller communication load, too many connections, or a shortage of communication resources | Review the connection usage and the system overhead time slice, offload traffic to a dedicated communication module |
| Cannot go online | Wrong driver, path, or a firewall blocking port 44818 | Verify the FactoryTalk Linx or RSLinx driver, check the path and firewall rules |
| Device does not appear in the catalog | EDS or AOP not installed | Register the EDS or install the AOP |

The fault and status code values above are examples and vary by module type and firmware [Unverified]; consult the Logix 5000 fault code reference and the module documentation.

### Security Considerations

| Measure | Description |
| --- | --- |
| **Network segmentation** | Separate the control network from the corporate network; use firewalls and a DMZ for data exchange |
| **CIP Security** | Provides authentication, integrity, and optional encryption for EtherNet/IP on supported controllers, modules, and software versions; requires certificates and a trust configuration (for example, through FactoryTalk Policy Manager) |
| **Disable unused services** | Turn off web servers, SNMP, FTP, or other services that are not in use, if the device permits |
| **Controller security** | Use source protection, a trusted slot, and the key switch in RUN mode |
| **Access control** | FactoryTalk Security for user authentication and role-based authorization |
| **Port security** | Limit switch access by MAC, disable unused ports |
| **Change management** | Track configuration changes and back up the project and device configurations |

EtherNet/IP is designed for interoperability, and security depends on the surrounding architecture. Follow IEC 62443 and the vendor's hardening guidance.

### Best Practices

- Create and maintain an **IP address plan and device list** with names, MAC addresses, and roles.
- Use **descriptive module names** that match the drawings and HMI naming.
- Choose the **slowest RPI that meets the process requirement**, and verify the resulting load.
- Use **rack-optimized** connections for standard digital I/O when per-module diagnostics are unnecessary, and **direct** connections for analog, specialty, and safety modules.
- Keep the **electronic keying** as strict as maintenance allows, and document any exceptions.
- Use **managed industrial switches** with IGMP snooping and consistent QoS settings.
- Consider **DLR** for single-fault tolerance on machine-level networks.
- Isolate large volumes of HMI or historian traffic from control traffic through a dedicated communication module or VLAN.
- Test communication loss behavior: verify that outputs, drives, and fault handling respond as designed.
- Keep **firmware and AOP/EDS versions** documented, and consistent across workstations.
- Back up the controller project and network device configurations regularly.
- Use **Logix Emulate** and offline verification before online configuration changes.

### Summary

**Conclusion**

EtherNet/IP configuration in Studio 5000 combines device addressing, the I/O Configuration tree, module definitions, electronic keying, RPI selection, and fault behavior, all constrained by controller and communication module connection limits. Reliable systems pair careful software settings with sound network engineering: managed switches, IGMP snooping, suitable topologies such as DLR, consistent QoS, and segmented, secured networks. Systematic diagnostics, through the I/O tree status, module and controller properties, `GSV` instructions, and packet analysis, complete the workflow from commissioning to maintenance.

**Related Topics**

- Requested Packet Interval tuning and connection budgeting
- Electronic keying strategies and module replacement procedures
- Produced/consumed tags versus MSG instruction design
- Device Level Ring (DLR) design and ring supervisor configuration
- CIP Sync, IEEE 1588 PTP, and time-stamped I/O
- CIP Motion and Kinetix drive configuration over EtherNet/IP
- CIP Security and FactoryTalk Policy Manager
- EDS files, Add-On Profiles, and the Generic Ethernet Module
- IGMP snooping, VLANs, and QoS for industrial networks
- Wireshark analysis of EtherNet/IP and CIP traffic
- FactoryTalk Linx and RSLinx Classic driver configuration
- Network segmentation and IEC 62443 zones and conduits