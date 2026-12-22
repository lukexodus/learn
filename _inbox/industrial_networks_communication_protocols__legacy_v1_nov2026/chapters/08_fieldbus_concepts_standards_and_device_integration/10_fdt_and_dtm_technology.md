## FDT and DTM Technology

Field Device Tool (FDT) is an open software interface standard for integrating field devices, communication drivers, and engineering or asset-management hosts. Its central artifact is the Device Type Manager (DTM), a vendor-supplied software component that contains the device-specific knowledge: parameters, functions, user interfaces, and diagnostics. The host application is called the Frame Application. It loads DTMs from many vendors and exposes them through one common environment, regardless of the fieldbus or network protocol underneath.

FDT is standardized as the IEC 62453 series. It is also recognized as ISA 103 in North America and as GB/T 29618 in China after the FDT Group was formally founded as an international not-for-profit association (AISBL) in September 2005. [automationworld](https://www.automationworld.com/home/article/13318681/timeless-technology-standardizes-iiot-connectivity)

### Problem Statement and Purpose

Before FDT, each device vendor shipped its own configuration tool, and each tool supported only certain protocols and devices. This created an $N \times M$ integration problem: $N$ vendor tools against $M$ network types and control systems.

| Problem | Consequence | FDT response |
| --- | --- | --- |
| Vendor-specific configuration tools | Many tools to install, learn, and license | One Frame hosts DTMs from all vendors |
| Protocol-specific drivers | The tool works on one fieldbus only | Communication DTMs and Gateway DTMs abstract the network |
| Closed device knowledge | Hosts cannot show full device functionality | The DTM exposes full vendor functionality as executable code |
| Isolated asset data | Parameters are stranded in separate tools | Common data and project persistence across the lifecycle |
| Nested networks (e.g., HART behind PROFIBUS remote I/O) | Hard to reach the device from the engineering station | Hierarchical topology with communication tunneling |

**Key Points**

- FDT defines the interface between the Frame and the DTMs. It does not define the device's internal data model.
- A DTM is executable software supplied by the device vendor, not just a text description.
- FDT is protocol-agnostic at the core. Protocol-specific annexes cover PROFIBUS, HART, FOUNDATION Fieldbus, PROFINET, CIP-based networks, IO-Link, Modbus, and others.

### Historical Evolution

The first FDT standard was released in May 2001 as Version 1.2. It used COM and ActiveX as base technologies, and its key components were the DTM and the Frame application. FDT 2.0 later introduced a client-server architecture that separates the DTM user interface from its business logic, along with an OPC UA companion specification and security features such as certificates embedded in DTMs and user-role enhancements. FDT 1.x was a single-user desktop environment and FDT 2.x a multi-user client/server approach. FDT 3.0 is web-client based. [Timeless Technology Standardizes IIoT Connectivity +2](https://www.automationworld.com/home/article/13318681/timeless-technology-standardizes-iiot-connectivity)

| Generation | Era | Technology basis | Deployment model | Notable traits |
| --- | --- | --- | --- | --- |
| FDT 1.2 / 1.2.x | 2001 onward | COM / ActiveX (Windows) | Single-user desktop | Frame + DTM, topology tree, XML data exchange |
| FDT 2.0 / 2.1 | About 2012 onward | Client-server, OPC UA companion spec | Multi-user, distributed | UI and Business Logic separation, security roles, certificates |
| FDT 3.0 (FITS) | 2020 | Platform-independent, browser-based | Skid-to-cloud, edge, on-premises, desktop | FDT IIoT Server, FDThub, built-in OPC UA server |
| FDT UE toolkits | Recent | FDT3 developer toolchain | Vendor product development | Developer tools for building FDT3-based host and DTM products [controleng](https://www.controleng.com/?p=119729) |

### Core Terminology

| Term | Definition |
| --- | --- |
| Frame Application (Host) | The application that hosts DTMs, manages the project and topology, provides the DTM catalog, and persists data |
| DTM (Device Type Manager) | A software component encapsulating device-specific data, functions, rules, and UI |
| Device DTM | A DTM representing a specific field device type |
| Communication DTM | A DTM that implements a network driver and provides communication channels to the Frame |
| Gateway DTM | A DTM representing a device that bridges networks (e.g., a remote I/O station with HART modules) and exposes sub-channels |
| Channel | A logical communication interface that a parent DTM offers to the child DTMs beneath it |
| Topology | The hierarchical tree of DTM instances that mirrors the physical network |
| Business Logic (BL) | The DTM's data handling, validation, and communication logic, independent of any UI |
| DTM UI | The graphical part of the DTM for configuration, diagnostics, and documentation |
| DTM Catalog | The list of installed DTMs, used to select and add devices to a project |
| Online / Offline | Offline works on stored parameter data. Online is connected to the physical device. |

### Architecture Overview

An FDT system has three layers: the Frame at the top, the chain of Communication and Gateway DTMs in the middle, and the Device DTMs at the leaves of the topology. A Device DTM never talks to the wire directly. It sends requests up through the channels of its parents, and each parent translates or encapsulates the request for its own network.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 480" width="760" height="480" role="img" aria-label="FDT architecture with Frame, Communication DTM, Gateway DTM and Device DTMs">
<rect x="0" y="0" width="760" height="480" fill="#ffffff" />
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">FDT Topology: Frame, Communication/Gateway DTMs and Device DTMs (svg_diagram)</text>
<rect x="20" y="44" width="720" height="62" rx="8" fill="#dbe8ff" stroke="#2f5da8" stroke-width="2" />
<text x="380" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">FDT Frame Application (Host)</text>
<text x="380" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Project and topology tree | DTM catalog | Persistence | UI container | Security</text>
<line x1="380" y1="106" x2="380" y2="144" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<rect x="230" y="146" width="300" height="56" rx="8" fill="#fff2cc" stroke="#b58900" stroke-width="2" />
<text x="380" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Communication DTM</text>
<text x="380" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Network driver (e.g., Ethernet / serial HART modem)</text>
<line x1="380" y1="202" x2="380" y2="240" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="392" y="226" font-family="Arial, sans-serif" font-size="11" fill="#333333">Channel</text>
<rect x="230" y="242" width="300" height="56" rx="8" fill="#ffe0cc" stroke="#c0581c" stroke-width="2" />
<text x="380" y="266" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Gateway DTM</text>
<text x="380" y="286" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Remote I/O or coupler with sub-channels</text>
<line x1="300" y1="298" x2="130" y2="346" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="380" y1="298" x2="380" y2="346" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="460" y1="298" x2="630" y2="346" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<rect x="30" y="348" width="200" height="60" rx="8" fill="#d9f2d9" stroke="#2e7d32" stroke-width="2" />
<text x="130" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Device DTM A</text>
<text x="130" y="392" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Pressure transmitter</text>
<rect x="280" y="348" width="200" height="60" rx="8" fill="#d9f2d9" stroke="#2e7d32" stroke-width="2" />
<text x="380" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Device DTM B</text>
<text x="380" y="392" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Control valve positioner</text>
<rect x="530" y="348" width="200" height="60" rx="8" fill="#d9f2d9" stroke="#2e7d32" stroke-width="2" />
<text x="630" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Device DTM C</text>
<text x="630" y="392" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Flow meter</text>
<rect x="20" y="430" width="720" height="38" rx="8" fill="#eeeeee" stroke="#777777" stroke-width="2" />
<text x="380" y="454" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Physical network and devices (HART / PROFIBUS / PROFINET / IO-Link / CIP / Modbus)</text>
</svg>

The same relationships as a text diagram:

```mermaid
flowchart TD
    F["Frame Application (Host)"] --> C["Communication DTM"]
    C -->|"Channel"| G["Gateway DTM"]
    G -->|"Sub-channel 1"| D1["Device DTM A"]
    G -->|"Sub-channel 2"| D2["Device DTM B"]
    G -->|"Sub-channel 3"| D3["Device DTM C"]
    D1 -.-> P1["Physical device A"]
    D2 -.-> P2["Physical device B"]
    D3 -.-> P3["Physical device C"]
```

### DTM Types and Internal Structure

#### DTM Categories

| DTM type | Role | Typical example |
| --- | --- | --- |
| Device DTM | Parameterization, diagnostics, and documentation for one device type | Vendor-specific transmitter DTM |
| Communication DTM | Implements a network connection for the Frame | Ethernet, serial modem, or fieldbus interface-card driver |
| Gateway DTM | Both a device and a communication provider: it offers channels to children | PROFIBUS-to-HART remote I/O, PROFINET I/O module with HART channels |
| Block DTM | Represents a function block or module inside a device | Fieldbus function block in a multi-block device |
| Generic / interpreter DTM | Presents devices from a standardized description rather than vendor-specific code | A DTM that interprets a standardized description for IO-Link or HART devices |

#### Logical Components of a DTM

- **Business Logic (BL):** Parameter model, validation rules, upload/download routines, protocol command sequences, and persistence of the device data set.
- **User Interface (UI):** Configuration dialogs, trend and diagnostic views, and calibration or maintenance wizards. FDT 1.x embeds the UI in the Frame's process on the same machine. FDT 2.x and 3.x allow it to be separated from the BL.
- **Data store:** The offline device data set, saved with the project by the Frame.
- **Identification data:** Vendor, device type, hardware and firmware revision, and supported protocols. The Frame uses these to match DTMs to devices during a network scan.

### Communication Model: Channels and Tunneling

A Device DTM requests communication through the channel of its parent. A Gateway DTM receives the request, wraps it in its own protocol, and forwards it through its own parent channel. The response travels back in reverse. This is how a HART command from an engineering station can reach a field device behind a PROFIBUS remote I/O or an industrial Ethernet gateway, and it is the same mechanism for any other nested protocol. In FDT 3.0, connecting HART to Ethernet is handled within the standard, tunneling through the networks to reach the device. [automationworld](https://www.automationworld.com/communication/article/21136581/fdt-group-releases-data-exchange-standard-for-next-gen-automation)

```mermaid
sequenceDiagram
    participant U as User
    participant F as Frame
    participant D as Device DTM
    participant G as Gateway DTM
    participant C as Communication DTM
    participant H as Physical HART Device
    U->>F: Open device DTM, press "Read from device"
    F->>D: Activate online connection
    D->>G: Transact request (HART command) on sub-channel
    G->>C: Transact encapsulated request on parent channel
    C->>H: Network frame via modem or Ethernet gateway
    H-->>C: Response frame
    C-->>G: Response data
    G-->>D: Decapsulated HART response
    D-->>F: Parameters updated in DTM data set
    F-->>U: Display refreshed values
```

### FDT 1.2.x Interface Model

FDT 1.2.x is COM-based. The Frame and the DTM each implement sets of interfaces, and the specifications define behavior for each. Representative interfaces (exact names and versions vary by specification revision) include the following:

| Side | Interface (representative) | Purpose |
| --- | --- | --- |
| DTM | `IDtm` | Lifecycle: initialization, release, state handling |
| DTM | `IDtmInformation` | Identification and capability information (XML) |
| DTM | `IDtmParameter` | Read and write of device parameters |
| DTM | `IDtmOnlineParameter` | Parameter access while connected |
| DTM | `IDtmApplication` | Starting application windows (configuration, diagnosis) |
| DTM | `IDtmDiagnosis` | Diagnostic information |
| DTM | `IDtmChannel` | Provision of channels by communication and gateway DTMs |
| Frame | `IFdtCommunication` | Communication requests issued by DTMs |
| Frame | `IFdtChannel` | Channel access and forwarding in the topology |
| Frame | `IFdtTopology` | Topology navigation and scan information |
| Frame | `IFdtBulkData` | Exchange of larger data sets |
| Frame | `IFdtEvents` | Event notification between components |

Data exchange between Frame and DTM uses XML documents validated against schemas for DTM information, device identification, communication data, and bus categories. Protocol annexes define the protocol-specific parts of those schemas.

### Typical DTM Operations

| Operation | Description |
| --- | --- |
| Offline configuration | Edit the device parameter set without a connection and store it in the project |
| Download | Write the stored parameter set to the physical device |
| Upload | Read the current device configuration into the DTM |
| Compare | Show differences between the offline data set and the device |
| Network scan | Detect connected devices and match them to DTMs in the catalog |
| Online diagnostics | Read device status, events, and diagnostics |
| Calibration and maintenance | Vendor-specific wizards for trim, zero, and loop checks |
| Documentation and print | Generate device reports for commissioning records |
| Import / export | Move parameter data between projects |
| Audit and user rights | Role-restricted and logged changes (feature-dependent on Frame) |

**Key Points**

- A DTM supports both offline engineering and online maintenance workflows.
- The Frame owns the project and topology. The DTM owns the device logic.
- A connection through several network layers is expressed as a chain of channels.

### FDT 2.x: Distributed Architecture and Security

FDT 2.x separates the DTM into a Business Logic part that can run on a server and a UI part that runs on a client. Multiple engineers can then work on the same project. It also supports an OPC UA companion specification, so any authenticated OPC UA client can be approved to access the FDT architecture, and defines security capabilities including certificates embedded in DTMs and user roles. [automationworld](https://www.automationworld.com/home/article/13318681/timeless-technology-standardizes-iiot-connectivity)

### FDT 3.0: FDT IIoT Server (FITS)

#### Architecture

FDT 3.0 centers on the FDT IIoT Server (FITS), which provides universal device integration and a data-centric platform for cloud, enterprise, edge, on-premises, and single-user deployments. The server removes the Windows desktop dependencies of earlier FDT versions, so it runs on Apple, Linux, and Microsoft environments. The ecosystem consists of the FDT Server, FDT Desktop, and FDT DTM components, which are built with IDE tools known as Common Components. [Product News: FDT 3.0 standard & toolkits advance IIoT efforts +2](https://www.smartindustry.com/transforming-professions/technology-strategist/news/11294906/product-news-fdt-30-standard-toolkits-advance-iiot-efforts)

```mermaid
flowchart LR
    B["Web browser client (desktop / mobile)"] -->|"HTTPS"| S["FDT IIoT Server (FITS)"]
    O["OPC UA client (IT/OT systems)"] -->|"OPC UA"| S
    S --> DTM["DTMs: business logic and UI"]
    DTM --> CH["Communication channels and gateways"]
    CH --> DEV["Field devices (HART, PROFIBUS, IO-Link, CIP)"]
    S <-->|"DTM retrieval"| HUB["FDThub DTM repository"]
```

#### Key Capabilities

- **Platform independence:** The FITS standard is web-client based, in contrast to the single-user desktop of FDT 1.x and the multi-user client/server of FDT 2.x. [control](https://control.com/news/fdt-group-advances-digital-transformation-with-the-fdt-3.0-standard-and-toolkits/)
- **Integrated OPC UA:** A native OPC UA server provides IT/OT integration of real-time data, with OPC UA PubSub support. [automationworld](https://www.automationworld.com/communication/article/21136581/fdt-group-releases-data-exchange-standard-for-next-gen-automation)
- **DTM repository (FDThub):** When the server needs a DTM for a device on the network, it can log into the FDThub, retrieve the DTM, and make it available to users without manual installation. [automationworld](https://www.automationworld.com/communication/article/21136581/fdt-group-releases-data-exchange-standard-for-nextgen-automation)
- **Remote access and business models:** Systems and device suppliers can offer services such as FDT-as-a-Service, with instances pre-deployed in the cloud. [automationworld](https://www.automationworld.com/communication/article/21136581/fdt-group-releases-data-exchange-standard-for-next-gen-automation)
- **Developer toolkits and certification:** After a DTM is developed, the dtmInspector tool checks whether it meets the certification requirements. Productizing and selling FDT UE products also requires an FDT license during certification with the FDT Group. [automationworld](https://www.automationworld.com/communication/article/21136581/fdt-group-releases-data-exchange-standard-for-nextgen-automation)[controleng](https://www.controleng.com/?p=119729)
- **Scalability:** The architecture scales from skid to cloud, sits at a peer level with the control system, and integrates industrial control networks. [smartindustry](https://www.smartindustry.com/transforming-professions/technology-strategist/news/11294906/product-news-fdt-30-standard-toolkits-advance-iiot-efforts)

The internal implementation stack of FDT3 DTMs (language runtime and UI technology) is described in the licensed specification and toolkits. [Unverified] that it is based on a modern cross-platform managed runtime with browser-rendered UIs. Consult the current FDT Group toolkit documentation before relying on it.

### Comparison with Related Device Integration Technologies

| Aspect | FDT / DTM | EDDL (IEC 61804) | FDI (IEC 62769) |
| --- | --- | --- | --- |
| Device knowledge delivered as | Executable DTM (code) | Text-based Electronic Device Description interpreted by the host | FDI Package (EDD + business logic + optional UI plug-ins) |
| UI flexibility | Very high (custom UIs, graphics, wizards) | Constrained by the description language | EDD-based UI plus optional UI Plug-ins |
| Host effort | Host provides the Frame, and DTMs bring the logic | Host provides an interpreter | Host provides an FDI Host and OPC UA based information model |
| Cross-platform | FDT 1.x/2.x Windows-centric, FDT 3 platform-independent | Interpreter-dependent, generally portable | Designed for cross-platform hosts |
| Protocol scope | PROFIBUS, HART, FOUNDATION Fieldbus, PROFINET, CIP, IO-Link, etc. | HART, FOUNDATION Fieldbus, PROFIBUS, PROFINET | HART, FOUNDATION Fieldbus, PROFIBUS, PROFINET, others |
| Main stewards | FDT Group | FieldComm Group, PI, OPC Foundation | FieldComm Group, FDT Group, PI, OPC Foundation, ODVA |

FDT suits devices that need rich, device-specific tools. EDDL- and FDI-based approaches favor descriptive, interpretable device definitions. A single plant often has all three, which is one reason host systems support several integration technologies.

### Practical Example: HART Device Behind PROFIBUS Remote I/O

#### Scenario

An engineering station must configure a HART pressure transmitter wired to a HART-capable analog input module in a PROFIBUS remote I/O station. The station connects to the PLC through PROFIBUS DP.

#### Topology

```plaintext
Frame (project)
└── PROFIBUS Communication DTM (card or Ethernet gateway driver)
    └── Remote I/O Gateway DTM (PROFIBUS station)
        └── HART Gateway Module DTM (HART channels)
            └── Pressure Transmitter Device DTM
```

#### Steps

1. Install the vendor DTM packages for the communication driver, the remote I/O station, the HART module, and the transmitter, then update the Frame's DTM catalog.
2. Create a project in the Frame and add the Communication DTM. Configure the physical interface (e.g., IP address of the Ethernet gateway or the PROFIBUS master address).
3. Add the remote I/O Gateway DTM beneath the Communication DTM and set its station address.
4. Add the HART module, then add the transmitter DTM beneath the proper HART channel. Alternatively, run a topology scan to discover devices.
5. Open the Device DTM, switch to online mode, and read the device parameters.
6. Edit parameters offline, compare against the device, and download.
7. Save the project, which stores the device data set for later audit or replacement.

#### Illustrative DTM-Style Code Skeleton

The following C#-style skeleton is **illustrative only**. It shows the logical flow of a Device DTM reading a parameter through its parent channel and does not reproduce the actual FDT API signatures.

```csharp
// Illustrative only: not the real FDT interface definitions.
public class PressureTransmitterDtm
{
    private readonly IParentChannel _channel;     // provided by Gateway DTM via the Frame
    private readonly ParameterSet _deviceData;    // offline data set persisted by the Frame

    public PressureTransmitterDtm(IParentChannel channel, ParameterSet data)
    {
        _channel = channel;
        _deviceData = data;
    }

    public async Task<float> ReadPrimaryVariableAsync(CancellationToken ct)
    {
        // Build a HART command 3 request (Read Dynamic Variables and Loop Current)
        byte[] request = HartFrameBuilder.Command(3, _deviceData.LongAddress);

        // The parent channel encapsulates and forwards the request through the topology
        byte[] response = await _channel.TransactAsync(request, timeoutMs: 3000, ct);

        var parsed = HartFrameParser.Parse(response);
        if (!parsed.IsValid || parsed.ResponseCode != 0)
            throw new DeviceCommunicationException(parsed.ResponseCode);

        float pv = parsed.GetFloat(offset: 4);
        _deviceData.Set("PV", pv);
        return pv;
    }
}
```

#### Simplified Identification Data (Illustrative)

```xml
<!-- Illustrative and simplified: real FDT documents follow the FDT XML schemas. -->
<DeviceIdentification>
  <ManufacturerId>0x0000</ManufacturerId>
  <DeviceType>0x00</DeviceType>
  <DeviceRevision>3</DeviceRevision>
  <HardwareRevision>2</HardwareRevision>
  <SoftwareRevision>1.4</SoftwareRevision>
  <Protocol>HART</Protocol>
</DeviceIdentification>
```

**Output**

After the online read, the Device DTM displays a populated parameter set. For example: primary variable (pressure), loop current, device tag, range values, and device status flags. The same values are stored in the Frame's project data and are available offline for later comparison.

### Communication Timing Considerations

Serial protocol legs such as HART typically dominate end-to-end latency in nested topologies. HART uses 1200 baud with 11 bits per character (start, 8 data, parity, stop), so the transmission time for a frame of $N$ bytes is:

$$t_{frame} = \frac{11 \times N}{1200}$$

For a HART command 3 transaction with a long-address frame (assumed 5 preamble bytes):

- Request: 5 preamble + 1 delimiter + 5 address + 1 command + 1 byte count + 0 data + 1 checksum = 14 bytes
- Response: 5 + 1 + 5 + 1 + 1 + 26 data (2 status + 24 process data) + 1 = 40 bytes
- Total on wire: $N = 54$ bytes

$$t = \frac{11 \times 54}{1200} \approx 0.495\ \text{s}$$

A DTM uploading its parameter set with $m$ sequential commands takes roughly:

$$T_{upload} \approx m\,(t_{req} + t_{resp} + t_{turn})$$

where $t_{turn}$ is the device and gateway turnaround time. Actual values vary by device, preamble length, gateway, and network load. For this reason DTMs use bulk commands, caching, and background reads, and operators should expect full uploads on HART to take tens of seconds.

### Security and Governance

- **Authenticity:** Use certified, vendor-signed DTMs, and install them only from trusted sources or the official repository.
- **Roles:** Separate observer, maintenance, and engineer rights so that only authorized users can download parameters or change safety-relevant settings.
- **Network separation:** Place FDT servers and gateways in segmented zones and restrict remote access with authenticated, encrypted channels (aligned with IEC 62443 zone and conduit practice).
- **Audit trail:** Log parameter changes with user, time, and old and new values for change management.
- **Version control:** Record DTM, firmware, and project versions, and keep project backups before any bulk download.

### Troubleshooting Guide

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| DTM missing from catalog | Package not installed or catalog not refreshed | Reinstall DTM, update the catalog, check 32/64-bit compatibility on FDT 1.x hosts |
| Device not found during scan | Wrong channel, address, or baud rate, or incorrect gateway configuration | Verify communication DTM settings and the sub-channel assignment |
| Online connection fails | Channel in use by another application or a timeout is too short | Close other tools and increase timeouts |
| Parameters differ between project and device | Device changed in the field | Run compare, then upload or download deliberately |
| DTM UI errors or crashes | Runtime or UI component mismatch, or a defective DTM | Update the DTM and runtime components, or contact the vendor |
| Wrong DTM selected for a device | Revision mismatch (hardware or firmware) | Use the DTM version that supports the exact device revision |

Behavior can vary by Frame vendor, FDT version, and DTM quality.

### Best Practices

- Keep a managed DTM library with version records for each device revision in the plant.
- Test new DTMs and Frame versions on a non-production system before roll-out.
- Choose Frame applications and DTMs certified by the FDT Group for the FDT version in use.
- Plan topologies so that long serial legs carry the minimum number of devices per channel.
- Back up the project before bulk downloads, and use compare before download.
- Document the communication path (channel and address) for each device in the project records.

**Conclusion**

FDT and DTM technology gives automation systems a vendor-neutral way to host device-specific software and reach devices across layered industrial networks. FDT 1.x provided a desktop Frame with COM-based DTMs. FDT 2.x added distributed multi-user operation and security. FDT 3.0 (FITS) moved the model to a platform-independent, web-based, OPC UA-enabled server. Understanding the Frame/DTM roles, the channel-based topology, and the relationship to EDDL and FDI helps engineers design, commission, and maintain heterogeneous plant networks.

**Related Topics**

- IEC 62453 standard series structure and protocol annexes
- FDI (Field Device Integration) packages and IEC 62769
- EDDL and Electronic Device Description (EDD) technology
- HART communication, DD files, and HART-over-Ethernet gateways
- PROFIBUS GSD files and PROFINET GSDML device descriptions
- IO-Link IODD and Interpreter DTMs
- OPC UA information models and PubSub for device data
- IEC 62443 security for engineering and asset-management tools
- Asset management systems and predictive maintenance workflows
- DTM certification and interoperability testing