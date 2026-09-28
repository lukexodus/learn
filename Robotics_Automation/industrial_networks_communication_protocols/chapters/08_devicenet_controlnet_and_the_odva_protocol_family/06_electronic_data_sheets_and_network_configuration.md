## Electronic Data Sheets and Network Configuration

### Overview

Electronic Data Sheets (EDS files) are standardized, human-readable text files that describe a CIP device's configurable parameters, supported objects, and I/O data structure to network configuration and engineering software. EDS files solve a specific interoperability problem: a generic configuration tool cannot know in advance what parameters a given vendor's device exposes, what I/O Assembly formats it supports, or what value ranges are valid for its settings. By requiring every CIP device to ship with a standardized-format EDS file, ODVA enables any conformant configuration tool to present, validate, and configure any vendor's device without vendor-specific software.

### EDS File Structure

An EDS file is a plain-text file, using an INI-style section/key-value format, organized into standardized sections:

| Section | Content |
| --- | --- |
| `[File]` | EDS file metadata: revision, creation date, vendor of the EDS file itself |
| `[Device]` | Vendor ID, device type, product code, major/minor revision — matches values reported by the device's Identity Object |
| `[Params]` | Full list of configurable parameters: data type, valid range, default value, scaling, engineering units, help string |
| `[Assembly]` | I/O Assembly Object instance definitions: which parameters map into which I/O connection, byte offsets, data sizes |
| `[Connection Manager]` | Supported Connection types, timing parameters (Requested Packet Interval ranges), and connection path formats |
| `[Capacity]` | Maximum number of simultaneous connections the device supports |

**Representative EDS parameter entry:**

```plaintext
Param1 =
  0,                    $ Reserved/link path (0 for standard parameter)
  0x0071,               $ Data type (e.g., UINT)
  0x2400,               $ Number of bytes
  ,                     $ Descriptor flags
  "Motor Speed Setpoint",  $ Parameter name
  "RPM",                $ Engineering units
  ,,,,
  0,                    $ Minimum value
  3600,                 $ Maximum value
  0;                    $ Default value
```

[Inference: exact EDS syntax details, delimiters, and field ordering vary by EDS specification revision and are best verified against the current ODVA EDS specification when authoring or parsing a real file, since the illustrative structure above simplifies the full grammar for readability.]

### EDS Files and the Device Identity Match

Configuration software uses the `[Device]` section's Vendor ID, Device Type, Product Code, and Revision fields to automatically match a physically connected device to its correct EDS file during network scanning, without requiring manual EDS selection by the engineer in most cases:

```mermaid
sequenceDiagram
    participant Tool as Configuration Tool
    participant Dev as Physical Device
    participant EDSLib as Local EDS File Library
    Tool->>Dev: Explicit Message: Get_Attribute (Identity Object)
    Dev-->>Tool: Vendor ID, Device Type, Product Code, Revision
    Tool->>EDSLib: Search for matching EDS file
    EDSLib-->>Tool: Matching EDS found (or prompt to register a new one)
    Tool->>Tool: Populate parameter list, valid ranges, Assembly structure from EDS
```

If no matching EDS is found in the tool's local library, most configuration tools allow manual EDS registration (importing a vendor-supplied EDS file) or fall back to generic parameter access using only the raw CIP object model without vendor-specific parameter names or validation.

### Role in DeviceNet, ControlNet, and EtherNet/IP Configuration

Because EDS is a CIP-layer concept, the same EDS file format and content structure describes a device regardless of which underlying transport network it communicates over — a shared architectural consequence of CIP's transport-independent object model. However, the network-specific configuration tool differs by network type:

| Network | Typical Configuration Tool Function |
| --- | --- |
| DeviceNet | Assigns MAC ID, configures connection type (Polled/Strobed/COS/Cyclic) and Expected Packet Rate per device, using EDS-supplied parameter lists |
| ControlNet | Additionally requires offline network scheduling (NUT calculation, scheduled slot assignment) beyond basic parameter configuration |
| EtherNet/IP | Configures IP addressing, RPI (Requested Packet Interval) for I/O connections, and multicast group assignments, using the same EDS-supplied parameter model |

### Comparison with CANopen's Device Description Approach

CANopen uses a conceptually similar mechanism, historically also called an EDS (Electronic Data Sheet, per CiA 306), though it is a distinct file format from CIP's EDS despite the shared name. A CANopen EDS describes a device's Object Dictionary entries (index, sub-index, data type, access rights, PDO mappability) rather than CIP's Class/Instance/Attribute structure. Both serve the identical practical purpose — enabling generic configuration tools to understand a specific vendor's device without custom integration code — but the two formats are not interchangeable between the CANopen and CIP ecosystems, since they describe fundamentally different underlying object models. [Inference: some engineering tool vendors provide conversion utilities between CANopen EDS and other device description formats for multi-protocol environments, but this is tool-specific rather than a standardized cross-protocol capability.]

### Network Configuration Workflow Using EDS Files

```mermaid
flowchart TD
    A["Obtain EDS file from device vendor<br/>(bundled with device or downloaded)"] --> B["Register/Import EDS into configuration tool library"]
    B --> C["Scan network / add device to project"]
    C --> D["Tool matches physical device to EDS<br/>via Identity Object attributes"]
    D --> E["Configure device parameters<br/>using EDS-defined valid ranges and units"]
    E --> F["Configure I/O Connections<br/>using EDS Assembly definitions"]
    F --> G{"Network type?"}
    G -->|ControlNet| H["Run offline scheduling tool<br/>to allocate NUT time slots"]
    G -->|DeviceNet/EtherNet/IP| I["Download configuration directly to device/scanner"]
    H --> I
    I --> J["Network goes operational"]
```

### Common EDS-Related Configuration Issues

- **EDS/firmware mismatch**: an EDS file describing an older or newer firmware revision than the physical device's actual revision can cause parameter misalignment; most tools check the Revision field and warn on mismatch rather than silently proceeding.
- **Vendor-specific extensions**: some devices' EDS files include manufacturer-specific parameters beyond the standard CIP object set, which generic multi-vendor tools may display without full context unless the tool specifically supports that vendor's extensions.
- **Assembly instance selection**: many devices support multiple alternate Assembly Object instances (e.g., a drive offering both a minimal and an extended I/O data set); the EDS lists all available options, but the engineer must select the Assembly instance matching the application's actual data needs during connection configuration.

### Practical Importance in Commissioning

EDS files are typically the first artifact an integrator obtains when adding a new device type to a CIP-based network, since without a matching EDS, configuration must fall back to manual, low-level CIP object addressing (specifying raw Class/Instance/Attribute numbers rather than named, validated parameters) — a substantially more error-prone and slower process, particularly for devices with large parameter sets such as variable frequency drives or complex I/O modules.

**Key Points**

- EDS files exist specifically to let generic configuration tools understand vendor-specific device parameters without custom software per device.
- The Identity Object's Vendor ID/Device Type/Product Code/Revision fields are the mechanism by which a physical device is automatically matched to its correct EDS.
- The same CIP EDS concept and general purpose applies across DeviceNet, ControlNet, and EtherNet/IP, though each network's configuration tool adds network-specific steps (e.g., ControlNet's offline scheduling).
- CANopen's own EDS format serves the same integration purpose but is a distinct, non-interchangeable format describing a different underlying object model.

### Related Topics

- Common Industrial Protocol (CIP) as the ODVA Foundation
- DeviceNet Architecture and CAN-Based Foundation
- DeviceNet Connection Types and I/O Messaging
- ControlNet Architecture and Deterministic Scheduling
- CANopen Application Layer and Object Dictionary
- EtherNet/IP and CIP over Standard Ethernet