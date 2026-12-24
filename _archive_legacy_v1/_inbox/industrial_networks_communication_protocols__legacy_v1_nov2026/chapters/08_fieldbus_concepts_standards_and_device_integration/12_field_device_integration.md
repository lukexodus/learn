## Field Device Integration

Field Device Integration (FDI) is an open, package-based standard for integrating intelligent field devices into engineering, configuration, commissioning, and asset-management systems. It is standardized as the IEC 62769 series. A device vendor delivers one FDI Package containing a device description, business logic, and an optional user-interface plug-in. Any compliant FDI Host can then import that package and offer full device access. FDI's architecture is built on the OPC Unified Architecture (OPC UA) information model, which provides platform independence. The FDI Server imports FDI Device Packages and represents device instances in that information model. [fieldcommgroup](https://www.fieldcommgroup.org/sites/default/files/imce_files/technology/documents/fdi-white-paper-2012.pdf)[fieldcommgroup](https://www.fieldcommgroup.org/sites/default/files/imce_files/technology/documents/fdi-white-paper-2012.pdf)

FDI combines the strengths of two earlier integration approaches. From Electronic Device Description Language (EDDL, a text-based, host-interpreted device description language) it takes controlled, platform-independent device definitions. From Field Device Tool (FDT) technology, which delivers executable Device Type Manager components, it takes rich, device-specific user interfaces, provided through optional plug-ins.

### Problem Statement and Purpose

| Integration problem | FDI response |
| --- | --- |
| Each protocol community had its own device description format and tools | One protocol-independent package model across HART, FOUNDATION Fieldbus, PROFIBUS, and PROFINET |
| Hosts needed vendor-specific code to show advanced device features | Declarative EDD plus an optional, sandboxed UI plug-in |
| Windows-only, desktop-centric tooling | Client-server architecture with an OPC UA based interface, usable from different client platforms |
| Device data stranded in individual tools | Central FDI Server stores device types, instances, and parameter data |
| Hard to link engineering data to IT systems | The OPC UA information model exposes devices and parameters to standard clients |
| Weak supply-chain trust in downloaded drivers | Digitally signed packages with registration certificates |

**Key Points**

- FDI is a standards family (IEC 62769), not a single document or product.
- The unit of delivery is the FDI Package, produced by the device vendor.
- Business logic runs on the server, and the user interface is rendered on the client.
- The server's interface is OPC UA, which makes device data available to many consumers.

### Standards Structure

The IEC 62769 series is organized into parts, each covering an architectural element. The related FieldComm Group technical specifications list an Overview (Part 1), FDI Packages (Part 4), the FDI Information Model (Part 5), FDI Technology Mapping (Part 6), and further parts. [fieldcommgroup](https://library.fieldcommgroup.org/62769/TS62769-4/1.2/index_20.html)

| Part | Title / scope |
| --- | --- |
| IEC 62769-1 | Overview: concepts and architecture |
| IEC 62769-2 | FDI Client: covers the UID Interpreter, hosting services, UIP services, the User Interface Plug-in, user interface services, and platform UI services |
| IEC 62769-3 | FDI Server: information model hosting, package import, device instance management, and communication |
| IEC 62769-4 | FDI Packages: specifies the package, whose architectural components include the Device Definition, User Interface Description, Business Logic, and User Interface Plug-in |
| IEC 62769-5 | FDI Information Model: how devices, topology, and parameters appear in the server's address space |
| IEC 62769-6 | FDI Technology Mapping: mapping of the abstract model to OPC UA |
| IEC 62769-7 | Communication Devices: specifies the elements implementing communication capabilities, with the Communication Server as one example of a Communication Device [field device integration fdi fdi client 1 +2](https://knowledge.bsigroup.com/products/field-device-integration-fdi-fdi-client-1) |

Edition years differ by part. For example, Part 7 has an edition 3.0 dated April 2023. Check the current IEC catalog for the edition that applies to a given product. [iteh](https://standards.iteh.ai/catalog/standards/iec/e4272614-2069-477d-8ded-5bb89806ae36/iec-62769-7-2023)

### Architecture

An FDI system has four main building blocks: the FDI Package (the vendor deliverable), the FDI Server, one or more FDI Clients, and a Communication Server that talks to the physical devices.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 480" width="780" height="480" role="img" aria-label="FDI architecture showing clients, server, packages, communication server and devices">
<rect x="0" y="0" width="780" height="480" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">FDI Architecture: Packages, Server, Clients and Communication (svg_diagram)</text>
<rect x="20" y="44" width="340" height="112" rx="8" fill="#dbe8ff" stroke="#2f5da8" stroke-width="2" />
<text x="190" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">FDI Client</text>
<rect x="36" y="78" width="140" height="64" rx="6" fill="#ffffff" stroke="#2f5da8" stroke-width="1.5" />
<text x="106" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">UID Interpreter</text>
<text x="106" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Renders EDD UI</text>
<rect x="204" y="78" width="140" height="64" rx="6" fill="#ffffff" stroke="#2f5da8" stroke-width="1.5" />
<text x="274" y="105" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">UIP Host</text>
<text x="274" y="123" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Runs plug-ins</text>
<rect x="420" y="44" width="340" height="112" rx="8" fill="#e8e8ff" stroke="#5a4fb5" stroke-width="2" />
<text x="590" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Other OPC UA Clients</text>
<text x="590" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Asset management, historians,</text>
<text x="590" y="120" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">dashboards, IT/OT integration</text>
<line x1="190" y1="156" x2="190" y2="196" stroke="#444444" stroke-width="2" marker-end="url(#arr3)" />
<line x1="590" y1="156" x2="590" y2="196" stroke="#444444" stroke-width="2" marker-end="url(#arr3)" />
<text x="200" y="182" font-family="Arial, sans-serif" font-size="11" fill="#333333">OPC UA</text>
<text x="600" y="182" font-family="Arial, sans-serif" font-size="11" fill="#333333">OPC UA</text>
<rect x="20" y="198" width="740" height="150" rx="10" fill="#fff2cc" stroke="#b58900" stroke-width="2" />
<text x="390" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">FDI Server</text>
<rect x="36" y="228" width="170" height="44" rx="6" fill="#ffffff" stroke="#b58900" stroke-width="1.5" />
<text x="121" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">OPC UA Services</text>
<rect x="222" y="228" width="170" height="44" rx="6" fill="#ffffff" stroke="#b58900" stroke-width="1.5" />
<text x="307" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Information Model</text>
<rect x="408" y="228" width="170" height="44" rx="6" fill="#ffffff" stroke="#b58900" stroke-width="1.5" />
<text x="493" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">EDD Engine (BL)</text>
<rect x="594" y="228" width="150" height="44" rx="6" fill="#ffffff" stroke="#b58900" stroke-width="1.5" />
<text x="669" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Device Data Store</text>
<rect x="36" y="284" width="350" height="48" rx="6" fill="#ffffff" stroke="#b58900" stroke-width="1.5" />
<text x="211" y="313" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Package import: signature check, catalog, versions</text>
<rect x="402" y="284" width="342" height="48" rx="6" fill="#ffffff" stroke="#b58900" stroke-width="1.5" />
<text x="573" y="313" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Communication services interface</text>
<line x1="135" y1="392" x2="135" y2="350" stroke="#444444" stroke-width="2" marker-end="url(#arr3)" />
<text x="147" y="376" font-family="Arial, sans-serif" font-size="11" fill="#333333">import</text>
<rect x="20" y="394" width="230" height="62" rx="8" fill="#d9f2d9" stroke="#2e7d32" stroke-width="2" />
<text x="135" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">FDI Packages</text>
<text x="135" y="438" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">EDD, optional UIP, attachments</text>
<line x1="560" y1="350" x2="560" y2="392" stroke="#444444" stroke-width="2" marker-end="url(#arr3)" />
<line x1="580" y1="392" x2="580" y2="350" stroke="#444444" stroke-width="2" marker-end="url(#arr3)" />
<rect x="440" y="394" width="210" height="62" rx="8" fill="#ffe0cc" stroke="#c0581c" stroke-width="2" />
<text x="545" y="418" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Communication Server</text>
<text x="545" y="438" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Gateways and protocol drivers</text>
<line x1="650" y1="425" x2="680" y2="425" stroke="#444444" stroke-width="2" marker-end="url(#arr3)" />
<rect x="682" y="394" width="78" height="62" rx="8" fill="#eeeeee" stroke="#777777" stroke-width="2" />
<text x="721" y="422" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Field</text>
<text x="721" y="440" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Devices</text>
</svg>

```mermaid
flowchart TD
    PKG["FDI Packages (vendor deliverable)"] -->|"Import and verify"| SRV["FDI Server"]
    SRV --> IM["OPC UA Information Model"]
    IM --> CL["FDI Client (UID renderer, UIP host)"]
    IM --> OC["Other OPC UA clients"]
    SRV --> CS["Communication Server"]
    CS --> GW["Gateways / remote I/O"]
    GW --> DEV["Field devices (HART, FF, PROFIBUS, PROFINET)"]
```

### Component Roles

#### FDI Package

The package is the vendor's complete deliverable for a device type. It is a collection of files whose core is the Electronic Device Description, containing the device definition, business logic, and user interface description. Optional parts include a user interface plug-in, attachments, and protocol-specific files such as GSD or GSDML files. [fieldcommgroup](https://www.fieldcommgroup.org/sites/default/files/imce_files/technology/documents/fdi-white-paper-2012.pdf)

| Package element | Purpose |
| --- | --- |
| EDD | Device Definition (variables, commands, structure), Business Logic (methods and rules), and User Interface Description (UID) in a single description |
| UIP (optional) | Programmed plug-in for graphics or interaction that the declarative UID cannot express |
| Attachments | Manuals, images, and other supplementary files |
| Protocol-specific files | Files required by a protocol community, such as GSD/GSDML for PROFIBUS and PROFINET |
| Manifest / catalog | Identifies the package, the device types it supplies, required UIP versions, and the digital signature |

FDI defines a single, protocol-independent encoded file format for the EDD part of the package. Packages are typically distributed as compressed archives. [Unverified: the exact container format and file extension depend on the Part 4 edition in use.] [fieldcommgroup](https://www.fieldcommgroup.org/sites/default/files/imce_files/technology/documents/fdi-white-paper-2012.pdf)

```mermaid
flowchart TD
    P["FDI Package (digitally signed)"] --> E["EDD (encoded)"]
    E --> E1["Device Definition"]
    E --> E2["Business Logic"]
    E --> E3["User Interface Description (UID)"]
    P --> U["User Interface Plug-in (optional)"]
    P --> A["Attachments (documents, images)"]
    P --> F["Protocol-specific files (e.g., GSD / GSDML)"]
    P --> M["Package catalog and manifest"]
```

#### Package Types

| Package type | Role |
| --- | --- |
| FDI Device Package | An FDI Package that provides one or more device types to an FDI Server |
| FDI Profile Package | Describes profile-based devices that follow a standardized parameter profile, so a host can support them without a vendor-specific package [Unverified: naming varies by edition] |
| FDI Communication Package | Provides EDDs for Communication Devices, including a lightweight Communication Server and a multi-channel Communication Server [fieldcommgroup](https://library.fieldcommgroup.org/62769/TS62769-4/1.2/index_20.html)[iteh](https://standards.iteh.ai/catalog/standards/iec/e4272614-2069-477d-8ded-5bb89806ae36/iec-62769-7-2023) |

#### FDI Server

The FDI Server is the central component. Its responsibilities:

- Import packages, check digital signatures, and register the device types they provide.
- Maintain the information model: device topology, device types, device instances, parameters, and methods.
- Execute EDD business logic (methods, validation, and relations) so that behavior is consistent for every client.
- Store device instance data (offline configuration and audit information).
- Talk to physical devices through a Communication Server.
- Expose everything through OPC UA services with authentication, authorization, and encryption.

The server only stores a UIP from a consumed package. It does not execute or interpret it. [fieldcommgroup](https://library.fieldcommgroup.org/62769/TS62769-4/1.2/index_20.html)

#### FDI Client

The FDI Client is responsible for rendering the user interface defined in the EDD as well as any UIPs. The client contains a UID Interpreter for the declarative UI and a UIP host for programmed plug-ins. The 2021 edition of Part 2 added the ability to run UIPs in a sandbox. [bsigroup](https://knowledge.bsigroup.com/products/field-device-integration-fdi-fdi-client-1)[bsigroup](https://knowledge.bsigroup.com/products/field-device-integration-fdi-fdi-client-1)

#### Communication Server

The Communication Server connects the FDI Server to the physical network. It can be implemented as a software service on the server or as a separate communication device, such as a gateway. Its behavior is described by an FDI Communication Package. The same package concept therefore covers both devices and the communication path to them.

### EDD Content Within FDI

The EDD in an FDI Package is written in an extended EDDL (IEC 61804-3 with FDI-specific usage). The three logical parts are:

| EDD part | Content | Executes where |
| --- | --- | --- |
| Device Definition | Variables, records, commands, relations, device structure | Server (information model) |
| Business Logic | Methods, validation, calculation, and commands | Server (EDD Engine) |
| User Interface Description | Menus, pages, tables, charts, and images | Client (UID Interpreter) |

The following fragment is **illustrative only**. Exact item names, attributes, and syntax vary by EDDL edition and the FDI part in use.

```c
/* Illustrative EDD fragment for an FDI Package: simplified */

VARIABLE upper_range_value
{
    LABEL "Upper Range Value";
    CLASS CONTAINED;
    HANDLING READ & WRITE;
    TYPE FLOAT
    {
        MIN_VALUE 0.0;
        MAX_VALUE 1000.0;
    }
}

METHOD sensor_trim
{
    LABEL "Sensor Trim";
    DEFINITION
    {
        /* Business logic runs on the FDI Server: prompts are delivered to the client UI */
        ACKNOWLEDGE("Apply the reference pressure, then continue.");
        /* ... send trim command, check response code ... */
    }
}

MENU configure_page
{
    LABEL "Configure";
    STYLE PAGE;
    ITEMS { upper_range_value, sensor_trim }
}

/* Reference to an optional plug-in by globally unique identifier (illustrative) */
PLUGIN calibration_wizard
{
    LABEL "Calibration Wizard";
    UUID "00000000-0000-0000-0000-000000000000";
}
```

The EDD references the UIP by a globally unique identifier, and the package catalog lists the UIPs the device type requires, together with the supported versions. [fieldcommgroup](https://library.fieldcommgroup.org/62769/TS62769-4/1.2/index_20.html)

### User Interface Plug-ins (UIPs)

UIPs cover cases where a declarative UI is not enough, such as complex calibration graphics, proprietary trend displays, or interactive diagnostics. Properties:

- Delivered inside the FDI Package, referenced by the EDD, and stored (not executed) by the server.
- Executed by the FDI Client in a hosting environment, which can restrict what the plug-in may do.
- The first-generation approach described in the FDI white paper uses Windows Presentation Foundation (WPF) for plug-ins. Later editions of the standard refine the hosting model, so check the current Part 2 and Part 4 editions. [fieldcommgroup](https://www.fieldcommgroup.org/sites/default/files/imce_files/technology/documents/fdi-white-paper-2012.pdf)
- UIPs are optional. Many devices need only the EDD UI.

### Information Model

The FDI Information Model (Part 5) describes how the server presents devices to clients. It is an OPC UA address space containing, at a high level:

| Area | Content |
| --- | --- |
| Device Topology | The plant network structure: networks, communication devices, and device instances |
| Device Types | Types imported from FDI Packages, with parameters, methods, and UI descriptions |
| Parameters and Blocks | Variables that clients can read, write, and subscribe to |
| Methods | Operations (for example, trim or reset) exposed through OPC UA method calls |
| Offline and online values | Stored configuration versus values read from the connected device |
| Catalog | Package and device type information |

Exact node names, namespaces, and type definitions are defined in the standard. [Unverified: names shown in the example below are illustrative.]

### Workflow: From Package to Parameterized Device

```mermaid
sequenceDiagram
    participant V as Device Vendor (FDI IDE)
    participant R as Certification and Registration
    participant S as FDI Server
    participant C as FDI Client
    participant K as Communication Server
    participant D as Field Device
    V->>R: Submit FDI Package for testing and registration
    R-->>V: Registered, signed package
    V->>S: Provide package (download or import)
    S->>S: Verify signature, load EDD, extend Information Model
    C->>S: OPC UA browse and read (topology, parameters)
    S-->>C: Device instance nodes and offline values
    C->>S: Request online connection
    S->>K: Open connection to device
    K->>D: Protocol request
    D-->>K: Response
    K-->>S: Data
    S-->>C: Updated parameter values and UID content for rendering
```

Typical engineering steps:

1. **Obtain the package:** Download the FDI Device Package for the exact device type and revision from the vendor or a registry.
2. **Import:** Import it into the FDI Server. The server verifies the signature and registers the device type.
3. **Build the topology:** Add the network, the Communication Device, and the device instance, or scan the network and let the server match devices to types.
4. **Configure offline:** Edit parameters in the client. The server validates them with the EDD rules.
5. **Connect and download:** Open an online connection, and write the configuration to the device.
6. **Verify:** Upload and compare against the stored configuration, and save the audit record.

### Example: OPC UA Client Reading a Parameter

The following Python sketch is **illustrative only**. It uses the open-source `asyncua` library, and the browse names, namespace indices, and security settings must be taken from the actual server's information model and security policy.

```python
# Illustrative only: browse names and namespace indices are placeholders.
import asyncio
from asyncua import Client

async def main():
    url = "opc.tcp://fdi-server.example:4840"
    async with Client(url=url) as client:
        # In production, configure certificate-based security (sign and encrypt)
        objects = client.nodes.objects
        topology = await objects.get_child(["2:DeviceTopology"])
        device = await topology.get_child(["2:PT-101"])
        lrv = await device.get_child(["2:Parameters", "2:LowerRangeValue"])
        print("Lower range value:", await lrv.read_value())

asyncio.run(main())
```

**Output**

If the server holds an offline value of 0.0 for the parameter, the script prints `Lower range value: 0.0`. After an online upload, the same node returns the value read from the physical device.

### Server-Side Caching and Response Time

Because the server keeps device data, clients often read from cache instead of the physical device. With cache hit ratio $h$, cache access time $t_{cache}$, and device access time $t_{dev}$, the mean read latency is:

$$T = h\,t_{cache} + (1 - h)\,t_{dev}$$

For $h = 0.9$, $t_{cache} = 5\ \text{ms}$, and $t_{dev} = 500\ \text{ms}$ (a slow serial leg such as HART):

$$T = 0.9 \times 5 + 0.1 \times 500 = 4.5 + 50 = 54.5\ \text{ms}$$

Without caching ($h = 0$), the mean latency would be 500 ms. These numbers are examples and not measurements. Cache policies, the freshness requirements of each parameter, and communication media vary by product.

### Security and Trust

| Control | Description |
| --- | --- |
| Signed packages | The 2021 edition of Part 4 adds trusted timestamping to the digital signature for long-term validation of an FDI Package, including a timestamp for the device package signature. |
| Registration certificates | Packages carry registration data from the certification process, so the server can verify origin and integrity |
| UIP sandboxing | Clients can run UIPs in a sandbox, limiting the damage a faulty or malicious plug-in can cause |
| OPC UA security | Authentication, authorization, signing, and encryption on client-server connections |
| Role-based access | Separate rights for viewing, configuring, and calibrating |
| Audit trail | Records of who changed what and when [bsigroup](https://shop-checkout.bsigroup.com/products/field-device-integration-fdi-fdi-packages-1)[bsigroup](https://knowledge.bsigroup.com/products/field-device-integration-fdi-fdi-client-1) |

Recommended practice is to place the FDI Server in a segmented network zone (for example, following IEC 62443 zone and conduit concepts), restrict who can import packages, and keep a controlled library of approved package versions.

### Comparison with EDDL and FDT

| Aspect | EDDL | FDT/DTM | FDI |
| --- | --- | --- | --- |
| Device knowledge | Interpreted description | Executable DTM | Package: EDD plus optional UIP |
| Architecture | Host-embedded interpreter | Frame application hosting DTMs (FDT 3 adds a server model) | Client-server with an OPC UA interface |
| UI approach | Declarative only | Fully programmed | Declarative UID plus optional programmed UIP |
| Execution of vendor code | Limited (methods in an engine) | Vendor code runs in the host | Methods on the server, UIP code only on the client, sandboxed |
| Platform independence | Depends on the interpreter | Windows-centric in FDT 1.x/2.x, platform-independent in FDT 3 | Designed for platform independence |
| Standard | IEC 61804-3 | IEC 62453 | IEC 62769 |

Many plants run mixed environments. Control systems often support EDD, FDT/DTM, and FDI together, and the choice per device depends on what the vendor supplies and what the host supports.

### Deployment Scenarios

| Scenario | Description |
| --- | --- |
| Control-system-embedded | FDI Server integrated in the DCS or asset-management suite, with clients on engineering stations |
| Standalone engineering tool | Desktop host combining client and server for commissioning and maintenance |
| Centralized plant server | One FDI Server serving many clients and OPC UA consumers across the site |
| Edge or cloud | Server in an edge or cloud environment, with a Communication Server near the plant network |
| Handheld / mobile | Mobile clients accessing the server through OPC UA services [Unverified: depends on the product] |

### Troubleshooting

| Symptom | Likely cause | Corrective action |
| --- | --- | --- |
| Package import rejected | Invalid or untrusted signature, or an incompatible package edition | Obtain a signed package from the vendor, and verify the host supports the package edition |
| Device type not found in the catalog | Package not imported, or the device revision is not covered | Import the package for the exact device revision |
| Generic or limited UI shown | Only a profile package is available | Obtain the vendor's device package |
| UIP does not start | Missing required UIP version, or the client hosting environment is unsupported | Check the package catalog for required UIP versions and the client's runtime |
| Online connection fails | Wrong Communication Server settings, address, or channel | Verify the topology, the communication package, and the network path |
| Values differ between client and device | Stale cache or an offline-only value | Refresh from the device, then compare offline and online data |
| Method aborts partway | Device rejected a command or violated a precondition | Review the response codes, and restore a safe device state before retrying |

Behavior can vary by host product, standard edition, and device firmware.

### Best Practices

- Keep a controlled library of FDI Packages with their versions, signatures, and the device revisions they support.
- Test new packages and server versions on a non-production system first.
- Match package, device hardware revision, and firmware revision before commissioning.
- Prefer devices whose packages are certified or registered by the relevant protocol organization.
- Enforce OPC UA security (certificates, encryption, and role-based access) on every connection.
- Back up the server's device data and audit records before bulk downloads.
- Document the communication path for each device (network, gateway, channel, and address).
- Define which parameters may be served from cache and which must always be read from the device.

**Conclusion**

Field Device Integration standardizes how device vendors deliver device knowledge and how hosts consume it. The FDI Package combines a declarative EDD with optional UI plug-ins, the FDI Server imports and executes the package's logic and exposes devices through an OPC UA information model, and FDI Clients render the user interface. Digital signatures, sandboxed plug-ins, and OPC UA security give the approach a defined trust model, while the client-server design supports centralized, cross-platform deployments. Understanding the parts of IEC 62769, the package contents, and the role of the Communication Server prepares engineers to deploy FDI alongside EDDL and FDT in the same plant.

**Related Topics**

- IEC 62769 series: Overview, Client, Server, Packages, Information Model, Technology Mapping, and Communication Devices
- Electronic Device Description Language (IEC 61804-3) and EDD interpretation
- Field Device Tool (FDT) and Device Type Manager technology, including FDT 3
- OPC UA information modeling and OPC UA for Devices (device integration model)
- FDI IDE tools and package development workflows
- Package certification, registration, and interoperability testing
- HART, FOUNDATION Fieldbus, PROFIBUS, and PROFINET device descriptions (DD, GSD, GSDML)
- FDI Communication Servers, gateways, and remote I/O integration
- IEC 62443 security for engineering and asset-management systems
- Asset management and predictive maintenance using FDI-exposed device data