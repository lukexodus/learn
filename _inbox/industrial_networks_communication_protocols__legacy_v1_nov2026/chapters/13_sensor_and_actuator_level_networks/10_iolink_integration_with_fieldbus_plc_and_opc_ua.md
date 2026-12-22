## IO-Link Integration with Fieldbus, PLC, and OPC UA


IO-Link is not a fieldbus. It is a point-to-point link between a Master and its Devices, and the Master acts as the interface to the superior fieldbus level. Integration therefore means two things: [baumer](https://media.baumer.com/mamfile_2198773.pdf)

- Mapping the Master's ports into a fieldbus device model that a PLC can use.
- Exposing the same data to IT-oriented clients (OPC UA, REST, MQTT) that do not run through the PLC.

**Refresher (IO-Link data classes):** An IO-Link Device exchanges three kinds of data with its Master:

- Cyclic **Process Data** (PD).
- Acyclic **On-request Data**, addressed by a 16-bit Index and an 8-bit Subindex and carried by the ISDU (Indexed Service Data Unit) protocol.
- **Events** (diagnostic messages with a code and a severity).

**Refresher (IODD):** The IO Device Description is an XML file that gives the raw octets meaning. It defines parameter names, types, ranges, the bit layout of Process Data, Event texts, and menus for engineering tools.

**Refresher (Data Storage):** The Master can keep a backup copy of a Device's parameter set so that an identical replacement Device is configured automatically.

**Refresher (SMI):** The Standardized Master Interface is a vendor-neutral service interface on top of a Master's internal stack. It covers Master identification, Configuration Management, Data Storage, acyclic read/write, diagnosis (Events), and Process Data exchange. Master stacks implement it as a generic interface on top of the stack's regular API, which also covers configuration management and event dispatching. [io-link](https://io-link.com/fileadmin/user_upload/Downloads/About_IO-Link/IO-Link_Safety_System_Description_eng_2018.pdf)[ti](https://software-dl.ti.com/processor-industrial-sw/esd/ind_comms_sdk/am243x/latest/docs/am243x/iolink_master/index.html)

---

### Integration Landscape

The IO-Link Master is the integration point. It terminates IO-Link on its ports and offers one or more upward interfaces at the same time.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 420" width="780" height="420" role="img" aria-labelledby="int-t1">
<title id="int-t1">IO-Link Integration Paths (svg_diagram)</title>
<rect width="780" height="420" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">IO-Link Integration Paths (svg_diagram)</text>
<rect x="20" y="90" width="130" height="44" rx="5" fill="#f0f7ee" stroke="#333333" />
<text x="85" y="117" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">IO-Link Device 1</text>
<rect x="20" y="160" width="130" height="44" rx="5" fill="#f0f7ee" stroke="#333333" />
<text x="85" y="187" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">IO-Link Device 2</text>
<rect x="20" y="230" width="130" height="44" rx="5" fill="#f0f7ee" stroke="#333333" />
<text x="85" y="257" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">IO-Link Device 3</text>
<line x1="150" y1="112" x2="248" y2="112" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<line x1="150" y1="182" x2="248" y2="182" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<line x1="150" y1="252" x2="248" y2="252" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<rect x="250" y="70" width="170" height="220" rx="8" fill="#eef3fb" stroke="#333333" />
<text x="335" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">IO-Link Master</text>
<text x="335" y="124" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Ports and port modes</text>
<text x="335" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Process Data image</text>
<text x="335" y="164" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">ISDU gateway</text>
<text x="335" y="184" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Events and diagnostics</text>
<text x="335" y="204" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Data Storage</text>
<text x="335" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">SMI services</text>
<text x="335" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Web server (optional)</text>
<line x1="420" y1="120" x2="498" y2="120" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<text x="460" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Fieldbus</text>
<rect x="500" y="60" width="260" height="110" rx="8" fill="#fdf6e8" stroke="#333333" />
<text x="630" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">PLC / controller</text>
<text x="630" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PROFINET, EtherNet/IP, EtherCAT, Modbus TCP</text>
<text x="630" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Cyclic PD in I/O image</text>
<text x="630" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Acyclic ISDU blocks, alarms</text>
<line x1="420" y1="230" x2="498" y2="230" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
<text x="460" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">IT / OT</text>
<rect x="500" y="190" width="260" height="110" rx="8" fill="#fbeaea" stroke="#333333" />
<text x="630" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Edge, SCADA, MES, cloud</text>
<text x="630" y="238" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">OPC UA server (companion spec)</text>
<text x="630" y="258" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">JSON REST and MQTT</text>
<text x="630" y="278" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Asset and condition monitoring</text>
<rect x="250" y="335" width="170" height="60" rx="8" fill="#f4f4f4" stroke="#333333" />
<text x="335" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Engineering tool</text>
<text x="335" y="378" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">IODD, GSDML / EDS / ESI</text>
<line x1="335" y1="335" x2="335" y2="292" stroke="#333333" stroke-width="2" marker-end="url(#ar)" />
</svg>

| Path | Carries | Timing character | Typical consumer |
| --- | --- | --- | --- |
| Fieldbus cyclic I/O | Process Data, port status | Deterministic, tied to the bus update time | PLC control logic |
| Fieldbus acyclic services | ISDU parameters, Master functions | On demand, tens of milliseconds or more | PLC function blocks, commissioning tools |
| Fieldbus alarms or diagnosis | Events | Event-driven | PLC alarm handling, HMI |
| OPC UA | Browsable model of Master, ports, Devices, with IODD semantics | Subscription based, not hard real-time | SCADA, MES, edge, asset management |
| JSON REST and MQTT | Data, parameters, events as JSON | Request/response and publish/subscribe | Web apps, edge, cloud |
| Master web interface or vendor tool | Port configuration, Data Storage, firmware | Manual | Commissioning staff |

**Key Points**

- A Master can serve the fieldbus and an IT interface in parallel, and the controller remains the owner of the control data.
- Which interface a use case should take depends on its timing and its semantics need. Closed-loop control belongs on the fieldbus. Analytics and asset management belong on OPC UA, REST, or MQTT.
- Master products differ in what they implement, so check each product's data sheet for supported interfaces and for how much of each specification is covered.

---

### What a Master Exposes

#### Port Configuration

A port connected to a terminal device can run in one of four communication modes: IO-Link, DI, DQ, or deactivated. Configuration items that directly affect integration: [Wikipedia](https://en.wikipedia.org/wiki/IO-Link)

| Setting | Effect |
| --- | --- |
| Port mode | IO-Link, digital input, digital output, or off |
| Validation / inspection level | No check, type-compatible (Vendor ID and Device ID must match), or identical (the serial number must also match) [Unverified: naming differs by vendor] |
| Expected Vendor ID and Device ID | Used by the validation check |
| Cycle time | Fixed value or automatic (the Device's minimum cycle time) |
| Process Data lengths | Size of the input and output image the controller sees for this port |
| Data Storage mode | Disabled, backup/restore, or restore only |

A mismatch between the configured and the connected Device usually leaves the port in a fault state while the rest of the Master runs normally.

#### Process Data Image

For each port the Master presents a block of input octets and a block of output octets to the controller, plus a status indication (often called a port qualifier) that tells whether the data are valid. The status encoding is Master-specific [Unverified]. A program that ignores the validity indication can act on stale or default values after a Device is removed.

#### Acyclic Access and Events

The Master translates fieldbus acyclic requests into ISDU read and write services. Device Events are queued in the Master and passed on as fieldbus diagnosis, OPC UA events, or MQTT messages, depending on the interface.

---

### Fieldbus Integration

#### Integration Specifications per Network

| Network | Master description file | Cyclic transport | Acyclic ISDU access | Integration specification |
| --- | --- | --- | --- | --- |
| PROFINET | GSDML | I/O submodule data per port | Record data via an IOL_CALL-style block | IO-Link Integration for PROFINET |
| EtherNet/IP | EDS (and an Add-On Profile for Rockwell tools) | Class 1 implicit messaging | Class 3 explicit messaging | ODVA integration of IO-Link into CIP |
| EtherCAT | ESI | PDOs | CoE/SDO or mailbox objects | ETG.5001.6220 |
| Modbus TCP | None (vendor register map) | Holding or input registers | Vendor-defined ISDU registers | Vendor documents |

The integration specifications named in a silicon vendor's gateway example are ODVA Volume 7c for integration of IO-Link Devices into CIP, ETG.5001-6220 for EtherCAT, and the IO-Link integration profile for PROFINET. [ti](https://www.ti.com/lit/pdf/sprpej4)

#### PROFINET

The IO-Link Integration for PROFINET specification maps IEC 61131-9 IO-Link into PROFINET with two goals: transforming IO-Link mechanisms into PROFINET mechanisms so that the differences are hidden as far as possible ("virtual PROFINET devices"), and allowing one IO-Link tool to work with Masters of different manufacturers through standardized Master interfaces. Edition 2, Version 1.1 (file dated February 2020) restructured the specification, adapted it to the SMI, and moved Data Storage and the automatic tool changer into a "Mapping Application" clause. [profibus](https://www.profibus.com/download/io-link-integration-for-profinet)[profibus](https://www.profibus.com/download/io-link-integration-for-profinet)

The PLC addresses a port Device through the fieldbus stack as follows:

- The Master is a PROFINET IO device that is described by its GSDML file.
- Ports appear as submodules with their Process Data lengths.
- The IOL_CALL function block reaches IO-Link data using a PROFINET record index and the Master port number, together with the IO-Link Index, Subindex, and transfer direction. A typical use is parameterizing a Device with an IO-Link write, or reading its serial number with an IO-Link read. [abb](https://help.plc.abb.com/Libraries/AB290/CODESYS%20-%20Intern/IoDrivers/ProfinetCommon.library_Library/ProfinetCommon/IO-Link/IOL_CALL.html)[abb](https://help.plc.abb.com/Libraries/AB290/CODESYS%20-%20Intern/IoDrivers/ProfinetCommon.library_Library/ProfinetCommon/IO-Link/IOL_CALL.html)
- The function block returns completion information that includes an IO-Link Master or Device error code. [abb](https://help.plc.abb.com/Libraries/AB290/CODESYS%20-%20Intern/IoDrivers/ProfinetCommon.library_Library/ProfinetCommon/IO-Link/IOL_CALL.html)
- Vendor manuals for TIA Portal describe the IOL_CALL block and a separate IO_LINK_DEVICE function block. [turck](https://www.turck.de/attachment/d301407.pdf)
- The IOL_CALL block is usually delivered as a data handling block by the PLC manufacturer. [baumer](https://media.baumer.com/mamfile_2198773.pdf)

#### EtherNet/IP

On EtherNet/IP, the Master presents its Process Data as an implicit (Class 1) I/O connection, and ISDU access runs as explicit (Class 3) messaging. One vendor's Master offers Class 1 and Class 3 interfaces, allows up to 40 ISDU commands in a single EtherNet/IP message, supports selectable byte swapping (none, 16-bit, or 32-bit), and payload sizes from 4 to 232 bytes. These features show how much of the ISDU wrapping is vendor-defined. For Rockwell controllers, vendor Add-On Profiles hide message configuration, but CIP class and instance IDs for IO-Link parameters differ between Masters [Unverified: check each Master's CIP object documentation]. [swd](https://swd.de/en/Pepperl-Fuchs-Comtrol/Pepperl-Fuchs-Comtrol-99608-8.html)

#### EtherCAT

ETG.5001.6220 is a Modular Device Profile (MDP) specification for the IO-Link Master. An MDP models the structures inside a device. Version 1.0.6 of this specification is listed as released on 5 June 2025. In an MDP-based Master, each port is a module with its own object dictionary range for configuration, PDO-mapped Process Data, and service data. As a vendor example, one EtherCAT Master's manual places IO-Link service data per channel at 0x4000 to 0x4FFF and IO-Link configuration data per channel at 0x8000 to 0x8FFF. Object ranges of this kind are product-specific, so consult the manual and the ESI file of the Master in use. [ETG.5001.6220 MDP IO-Link Master +2](https://www.ethercat.org/it/downloads/downloads_F192AFA779744746B7DA5C8F394A2884.htm)

#### Modbus TCP and Others

Many Masters also expose Modbus/TCP and OPC UA next to EtherNet/IP. Modbus TCP has no standard IO-Link mapping, so register layouts, ISDU request registers, and byte order must be taken from the manufacturer's manual. [baumer](https://media.baumer.com/mamfile_2043790.pdf)

---

### Process Data in the PLC Program

#### Mapping Rules

- The IODD defines the bit layout. The IODD `bitOffset` counts from bit 0 (the least significant bit) of the Process Data block.
- IO-Link transmits multi-octet values most significant octet first. The PLC may expect a different order, depending on the controller and the way the Master maps the octets into its process image.
- Raw values are scaled to engineering units with $v_{phys} = g \cdot v_{raw} + o$, using the gradient $g$ and offset $o$ from the IODD.

**Key Points**

- Byte order is the most common source of wrong values. A 16-bit value that is overlaid as a WORD on a little-endian controller appears byte-swapped unless the Master or the program corrects it.
- Define each port's data as a structured type (for example a user-defined type) and convert in one place, instead of accessing bits by hand in many places.
- Check the validity indication before using the data, and define substitute values for an invalid port.

**Example**

A 16-bit PDin from the IODD layout `Out1` (bit 0), `Out2` (bit 1), and `Distance` (14-bit unsigned value at bit offset 2, gradient 0.1 mm), read on a little-endian controller:

```python
import struct

raw = bytes([0x1F, 0x41])      # PDin octets as they appear in the PLC process image

def decode(word: int):
    out1 = word & 0x1
    out2 = (word >> 1) & 0x1
    dist_raw = (word >> 2) & 0x3FFF
    return out1, out2, dist_raw, round(dist_raw * 0.1, 1)

be = int.from_bytes(raw, "big")          # IO-Link octet order (MSB first)
le = struct.unpack("<H", raw)[0]         # a little-endian PLC overlaying a WORD
sw = ((le & 0xFF) \<\< 8) | (le \>\> 8)      # byte swap in the program

print(f"big-endian word : 0x{be:04X} -> {decode(be)}")
print(f"little-endian   : 0x{le:04X} -> {decode(le)}")
print(f"after byte swap : 0x{sw:04X} -> {decode(sw)}")
```

**Output**

```text
big-endian word : 0x1F41 -> (1, 0, 2000, 200.0)
little-endian   : 0x411F -> (1, 1, 4167, 416.7)
after byte swap : 0x1F41 -> (1, 0, 2000, 200.0)
```

The unswapped little-endian read reports 416.7 mm and a false Out2, while the real distance is 200.0 mm.

#### End-to-End Latency

For a sensor value that reaches the control logic, a rough worst-case estimate adds the contributions of each stage:

$$T_{in} \approx T_{dev} + 2\,T_{IOL} + T_{M} + T_{bus} + T_{PLC}$$

Here $T_{dev}$ is the sensor's internal latency, $T_{IOL}$ is the IO-Link cycle time, $T_M$ is the Master's processing time, $T_{bus}$ is the fieldbus update time, and $T_{PLC}$ is the PLC cycle. The factor 2 on $T_{IOL}$ covers sampling alignment plus the transfer cycle [Inference: simplified bound. Real Masters and Devices differ].

With $T_{dev} = 1\,\text{ms}$, $T_{IOL} = 2.3\,\text{ms}$, $T_M = 1\,\text{ms}$, $T_{bus} = 4\,\text{ms}$, and $T_{PLC} = 10\,\text{ms}$:

$$T_{in} \approx 1 + 2 \cdot 2.3 + 1 + 4 + 10 = 20.6\,\text{ms}$$

The PLC scan time dominates in this example, so shortening the IO-Link cycle alone would help little.

---

### Acyclic Access and Parameterization from the PLC

#### Request Flow

```mermaid
sequenceDiagram
    participant P as PLC program
    participant F as Acyclic function block
    participant M as IO-Link Master
    participant D as IO-Link Device
    P->>F: REQ with Master ID, port, Index, Subindex, length
    F->>M: Fieldbus acyclic write (request)
    M->>D: ISDU Read Request
    D-->>M: ISDU Read Response or error
    loop Until a result is available
        F->>M: Fieldbus acyclic read (result)
        M-->>F: Busy or result
    end
    F-->>P: Data, or Master and Device error code
```

The result polling loop is typical for record-based services, and its exact handshake depends on the library [Unverified].

#### Design Rules for Acyclic Access

- Treat an ISDU request as an asynchronous job: start it, wait for BUSY to clear, then check ERROR and the status code.
- Serialize requests per Master. Many Masters handle only a limited number of concurrent acyclic requests.
- Never poll ISDU values in every scan. Request them on demand, or at a slow rate, and only for values that change.
- Use timeouts and a bounded retry count. A busy or temporarily unavailable response should be retried later, while a range or access error should not.
- Verify identity before writing. Read Vendor ID, Device ID, and the serial number (standard Indices 16 to 21 hold vendor name, vendor text, product name, product ID, product text, and serial number) so that a parameter set is never written to the wrong Device type.

**Example**

IEC 61131-3 Structured Text sketch of a read job. The function block name and pin names are modeled on a PROFINET IOL_CALL library, so they differ per PLC vendor. One such library uses pins such as REQ, ID, Port, RD_WR, IOL_Index, IOL_Subindex, LEN, and IOL_Data, plus BUSY, ERROR, and STATUS. [abb](https://help.plc.abb.com/Libraries/AB290/CODESYS%20-%20Intern/IoDrivers/ProfinetCommon.library_Library/ProfinetCommon/IO-Link/IOL_CALL.html)

```iecst
PROGRAM ReadSerialNumber
VAR
    iolCall   : IOL_CALL;             // library-specific; name and pins vary
    masterId  : DWORD;                // hardware ID of the Master or Device submodule
    state     : INT := 0;
    startReq  : BOOL;
    serialNo  : STRING(32);
    errCode   : DWORD;
END_VAR

CASE state OF
    0:  // idle
        IF startReq THEN
            iolCall.ID           := masterId;
            iolCall.Port         := 2;               // Master port number
            iolCall.RD_WR        := FALSE;           // read
            iolCall.IOL_Index    := 21;              // Serial Number (standard Index)
            iolCall.IOL_Subindex := 0;               // whole data item
            iolCall.LEN          := 31;
            iolCall.IOL_Data     := ADR(serialNo);
            iolCall.REQ          := TRUE;
            state := 10;
        END_IF

    10: // request issued: call until the block reports BUSY, then drop REQ
        iolCall();
        IF iolCall.BUSY THEN
            iolCall.REQ := FALSE;
            state := 20;
        END_IF

    20: // wait for completion
        iolCall();
        IF NOT iolCall.BUSY THEN
            IF iolCall.ERROR THEN
                errCode := iolCall.STATUS;
                state := 90;
            ELSE
                state := 30;
            END_IF
        END_IF

    30: // success: serialNo holds the data
        startReq := FALSE;
        state := 0;

    90: // error: log errCode, then return to idle
        startReq := FALSE;
        state := 0;
END_CASE
```

#### Parameter Authority and Data Storage

Parameters can be held by three owners, and conflicts between them cause surprises such as a replaced Device coming up with old values:

| Strategy | Who holds the parameters | Strength | Risk |
| --- | --- | --- | --- |
| Master Data Storage | Master (backup per port) | Tool-less Device replacement | A restore can override values the PLC wrote |
| PLC-driven parameterization | PLC project, written at startup | Parameters versioned with the program | Startup time, handling of ISDU errors |
| Tool-based parameterization | Engineering tool or web interface | Flexible commissioning | Settings drift if not backed up |

Choose one authority per parameter set. If the PLC writes parameters at startup, set the Master's Data Storage to restore-only or off, or ensure that both write the same values [Inference: a common practice, but it follows from Data Storage behavior and vendor settings].

---

### Engineering Workflow

```mermaid
flowchart TD
    A["Plan topology, select Master and Devices"] --> B["Import Master description: GSDML, EDS, or ESI"]
    B --> C["Import IODDs into the port configuration tool"]
    C --> D["Configure ports: mode, validation level, expected IDs, PD length"]
    D --> E["Create PD data structures and PLC tags"]
    E --> F["Download configuration to controller and Master"]
    F --> G["Parameterize Devices by tool, PLC, or Data Storage"]
    G --> H{"PD valid and identities match?"}
    H -->|No| I["Check wiring, port mode, IODD version, byte order"]
    I --> D
    H -->|Yes| J["Back up configuration and document"]
    J --> K["Enable OPC UA, REST, or MQTT access with security"]
```

The PROFINET integration specification also aims to let a single IO-Link tool (a PDCT, Port and Device Configuration Tool) work with Masters of several brands through standardized interfaces. In practice, tool support for this varies, so confirm that a given tool supports a given Master. [profibus](https://www.profibus.com/download/io-link-integration-for-profinet)

---

### OPC UA Integration

#### Companion Specification

"OPC Unified Architecture for IO-Link" is a companion specification by the IO-Link Community and the OPC Foundation, released as Release 1.0 on 1 December 2018. The OPC Foundation lists it as OPC UA for IO-Link Devices and IO-Link Masters (OPC 30120). [Unverified: later revisions may exist, so check the OPC Foundation reference pages for the current version.] [iiconsortium](https://iiconsortium.org/pdf/OPC-UA-Smart-Manufacturing.pdf)

The specification defines an information model for IO-Link Masters and Devices. An OPC UA server can run on the Master, on a PLC connected to the Master, or on another platform such as a PC. [opcfoundation](https://reference.opcfoundation.org/IOLink/v100/docs/4?n=3)

#### Deployment Options

```mermaid
flowchart LR
    subgraph A["A: Server on the Master"]
        C1["OPC UA client"] --> M1["IO-Link Master with OPC UA server"]
    end
    subgraph B["B: Server on the PLC"]
        C2["OPC UA client"] --> P2["PLC with OPC UA server"] --> M2["IO-Link Master via fieldbus"]
    end
    subgraph C["C: Server on PC or edge, aggregating"]
        C3["OPC UA client"] --> E3["Edge or PC OPC UA server"] --> M3["Several IO-Link Masters"]
    end
    subgraph D["D: PLC forwards client traffic"]
        C4["OPC UA client"] --> P4["PLC (forwarding)"] --> M4["Master with OPC UA server"]
    end
```

The specification describes a client connecting directly to a server on the Master, to a PLC that runs the server, or to a PLC that forwards the traffic to a server on the Master underneath it. An informative annex describes aggregation as a further system architecture option. [opcfoundation](https://reference.opcfoundation.org/IOLink/v100/docs/4?n=3)[opcfoundation](https://reference.opcfoundation.org/specs/OPC-30120/15.5)

#### Information Model Overview

The model follows the IO-Link structure of Master, Port, and Device.

| IO-Link concept | OPC UA model element (as named in the specification) |
| --- | --- |
| Master set | `IOLinkMasterSet` object |
| Master | IO-Link Master object, with Master and port information |
| Device | `IOLinkDeviceType` (generic Device) and `DeviceVariantType` |
| IODD | `IODDManagement` object and `RemoveIODD` method, with IODD-derived types |
| Parameters and Process Data | Variables, with structure and array data types derived from the IODD |
| Events | `IOLinkEventType`, `IOLinkDeviceEventType`, `IOLinkPortEventType`, `IOLinkMasterEventType`, and the matching `...AlarmType` types |
| Block operations (parameter set upload and download) | Methods such as `UpdateConfiguration` |

The model also includes types for IODD-based Devices (`IOLinkIODDDeviceType` family) and two namespaces: http://opcfoundation.org/UA/IOLink/ for the base model and http://opcfoundation.org/UA/IOLink/IODD/ for IODD-derived content. Mapping IODD information to OPC UA ObjectTypes is a defined part of the specification, so a server can build browsable device models from IODD files. [opcfoundation](https://reference.opcfoundation.org/specs/OPC-30120/3.2.2)[opcfoundation](https://reference.opcfoundation.org/specs/OPC-30120/15.5)

**Data Type Mapping**

The specification defines conversions between IO-Link and OPC UA data types. IO-Link TimeT maps to the OPC UA DateTime, TimeSpanT maps to the Duration type, records map to structure data types, and arrays map to OPC UA arrays. ISDU errors are mapped into OPC UA DiagnosticInfo, with a localized text that is richer when IODD information is available. [opcfoundation](https://reference.opcfoundation.org/specs/OPC-30120/15.5)[opcfoundation](https://reference.opcfoundation.org/specs/OPC-30120/15.5)

#### Use Cases

The use cases the specification addresses include configuring an IO-Link Master, finding IO-Link Masters and Devices, reading diagnostics, and asset management, where an OPC UA server acts as the virtual interface between the cloud and the sensors in the field. For asset management, the server finds the Masters and Devices, downloads the IODDs of connected Devices, builds the information model, records Device replacements, captures Device status, and reads cyclic IO data and ISDU parameter sets. [opcfoundation](https://reference.opcfoundation.org/specs/OPC-30120/5)[opcfoundation](https://reference.opcfoundation.org/specs/OPC-30120/5)

The use cases also cover replacing a Master or Device with transfer of the previous configuration, and providing missing Application Specific, Function, and Location Tags virtually in the server if the Device does not support them. Firmware update is intentionally not addressed in this version of the specification. [opcfoundation](https://reference.opcfoundation.org/IOLink/v100/docs/5)[opcfoundation](https://reference.opcfoundation.org/specs/OPC-30120/5)

#### Profiles and Facets

The specification defines server profiles (an IO-Link Base Profile and an IO-Link Advanced Profile), server facets such as the Event, Base Condition, and Alarm facets, and client facets. A product that claims a profile implements a defined subset, so compare profile claims between products before assuming a given function is available. [opcfoundation](https://reference.opcfoundation.org/specs/OPC-30120/15.5)

**Example**

Illustrative Python client (using the third-party `asyncua` library) that connects to a server, finds the `IOLinkMasterSet` object, and lists its children. The location of the object, BrowseNames, and NodeIds differ between servers, so treat this as a starting point rather than a ready-made client.

```python
import asyncio
from asyncua import Client

URL = "opc.tcp://192.168.1.10:4840"

async def find_by_browse_name(node, name, depth=3):
    if depth == 0:
        return None
    for child in await node.get_children():
        bn = await child.read_browse_name()
        if bn.Name == name:
            return child
        found = await find_by_browse_name(child, name, depth - 1)
        if found is not None:
            return found
    return None

async def main():
    async with Client(url=URL) as client:
        master_set = await find_by_browse_name(client.nodes.objects, "IOLinkMasterSet")
        if master_set is None:
            print("IOLinkMasterSet not found")
            return
        for master in await master_set.get_children():
            print("Master:", (await master.read_browse_name()).Name)

asyncio.run(main())
```

#### Security

OPC UA has built-in security (message signing and encryption, application certificates, and user authentication). The companion specification expects access to diagnostic data to be granted after authorization. Practical measures: [opcfoundation](https://reference.opcfoundation.org/IOLink/v100/docs/4?n=3)

- Use a security mode that signs and encrypts messages, and manage certificates deliberately.
- Give read-only roles to monitoring clients, and restrict write access to parameters and block operations to engineering roles.
- Keep the Master's OPC UA port off the machine's control network segment unless it is needed there.

#### Choosing OPC UA Versus the Fieldbus

OPC UA is built for browsing, semantics, and monitoring. It does not replace the fieldbus for control loops, because its update behavior depends on server sampling, publishing intervals, and network load [Inference]. Use the fieldbus for the controller's cyclic data and OPC UA for data that serves asset management, analytics, and engineering.

---

### JSON, REST, and MQTT

The IO-Link Community published a specification describing the exchange of IO-Link data over JSON REST and MQTT. It defines both a REST API and data transport over MQTT. The goal is semantic integration of the IO-Link field level into IT: MES and ERP systems, cloud services, and other applications outside classical PLC automation. The first version was published in April 2020 [per the download listing]. [io-link](https://io-link.com/en/Global/newsmeldung.php?showId=801)[elektroniknet](https://www.elektroniknet.de/international/data-exchange-from-io-link-via-json-and-mqtt-becomes-possible.9cdb0e81-8c62-44e8-88e5-7414bfdf0ae8.html)

Version 2 of "JSON Integration for IO-Link" adds IO-Link Wireless support and expanded MQTT functions, with more detailed topic structures for process data, parameters, and events. It is described with OpenAPI (REST) and AsyncAPI (MQTT) so that it is machine-readable. The files on the download page are dated 9 June 2026. The machine-readable form allows generating client code and test stubs automatically. [io-link](https://io-link.com/news/news-detail/new-machine-readable-specification-for-json-mapping)[profibus](https://www.profibus.com/newsroom/press-news/io-link-releases-new-machine-readable-specification-for-json-mapping)

**Example**

Illustrative MQTT payload for Process Data. It is not normative. The normative resource paths, topic names, and payload schemas are in the OpenAPI and AsyncAPI documents of the JSON Integration specification.

```json
{
  "timestamp": "2026-11-08T08:15:30Z",
  "master": "IOLM-8-001",
  "port": 2,
  "device": { "vendorId": 9999, "deviceId": 1001 },
  "processDataIn": {
    "Output 1": true,
    "Output 2": false,
    "Distance": { "value": 200.0, "unit": "mm" }
  }
}
```

| Aspect | OPC UA | JSON REST / MQTT |
| --- | --- | --- |
| Model | Browsable typed address space | Resource and topic structure with JSON payloads |
| Communication pattern | Client/server with subscriptions | Request/response (REST) and publish/subscribe (MQTT) |
| Typical consumer | SCADA, MES, asset management | Web apps, edge, cloud |
| Security | Built into the protocol | TLS and authentication of the HTTP or broker layer |

Both can run on the same Master, and a Master data sheet shows which interfaces it provides.

---

### Diagnostics and Events Across Layers

| Layer | How an IO-Link Event or fault appears |
| --- | --- |
| Device | Event with a code, retrieved from the Device's event memory |
| Master | Event queue, port status, validation faults |
| Fieldbus | Diagnosis or alarm to the controller, plus port status in the cyclic data |
| OPC UA | Event notification of the IO-Link event types and alarms |
| JSON / MQTT | Event messages on event topics |

Plan which layer is responsible for which reaction. Machine safety or process reactions belong in the PLC, while maintenance notifications and logging can use the IT-oriented interfaces. IO-Link Events do not replace a safety function. Safety-related data needs IO-Link Safety or an equivalent mechanism.

---

### Security and Operations

- **Segment the network.** Keep the Master's fieldbus, web, OPC UA, and MQTT access separate, and apply least-privilege rules.
- **Protect parameter access.** Write access through ISDU, OPC UA methods, or REST can change machine behavior, so restrict it and log it. IO-Link Device Access Locks can block parameter writes at the Device [Inference: availability depends on the Device].
- **Secure the transport of IIoT data.** Use TLS for REST and MQTT, and authenticated brokers.
- **Manage firmware.** Keep a record of Master firmware versions, because feature sets (SMI coverage, OPC UA profile, JSON version) depend on them.
- **Time-stamp consistently.** Use one time source across Masters and servers so event logs from different layers can be correlated.

---

### Best Practices

- **Match the path to the requirement.** Fieldbus for control, OPC UA or JSON for information, and the web interface or a tool for commissioning.
- **Fix the parameter authority.** Decide whether the Master, the PLC, or a tool owns each parameter set, and configure Data Storage accordingly.
- **Standardize the PLC interface.** Build one reusable port function block or data type, with validity handling, byte-order conversion, and scaling in one place.
- **Version everything.** Keep the Master description file, the IODD versions, the PLC project, and the Master configuration together, and re-import the IODD whenever Device firmware changes.
- **Check identity at startup.** Compare Vendor ID, Device ID, and optionally the serial number before writing parameters.
- **Test replacement.** Swap a Device and a Master on a test setup, and confirm that configuration and data mapping come back as expected.
- **Validate interface claims.** For OPC UA and JSON, compare the actual implemented profile, version, and resources against the application's needs.
- **Monitor the acyclic load.** Limit concurrent ISDU jobs, and keep large block transfers out of time-critical machine phases.

---

### Troubleshooting

| Symptom | Likely cause |
| --- | --- |
| Port shows a fault, no valid Process Data | Wrong Device type for the validation level, wrong port mode, or wrong expected IDs |
| Values are scaled wrongly or look byte-swapped | Byte order of the Master's process image differs from the PLC data type, or the wrong IODD version is used |
| Acyclic request never finishes | Request not serialized, BUSY handshake handled incorrectly, or Master acyclic queue full |
| Acyclic request returns an error code | IO-Link error from the Device (index, range, or access error), or a Master-level error (port not ready) |
| Replacement Device has wrong parameters | Data Storage disabled, restore overwritten by the PLC, or the Device type was rejected by validation |
| OPC UA client cannot find Devices | Server profile does not include the needed function, IODD not available to the server, or namespace index confusion |
| OPC UA values update slowly | Subscription publishing interval, sampling interval, or aggregating server load |
| MQTT messages missing | Broker connection, topic configuration, or the Master's interface version does not match the expected specification version |
| Intermittent data gaps after a Device is unplugged | Application ignored the validity indication, or the subscription was lost when the Device disconnected |

[Behavior varies by Master firmware and PLC library.]

---

**Conclusion**

Integrating IO-Link into a plant means treating the Master as a gateway with several faces. On the fieldbus, the PROFINET, EtherNet/IP, EtherCAT, and Modbus TCP integrations present ports as cyclic I/O and as acyclic ISDU services that function blocks wrap for the PLC. Through OPC UA, a companion specification turns Master, port, and Device structures and IODD content into a browsable model for asset management and engineering. Through the JSON specification, the same data reaches REST clients and MQTT consumers. Reliable systems depend on a few disciplined choices: the right path per use case, one parameter authority, correct byte order and scaling, identity checks before writes, and security applied to every interface the Master exposes.

**Related Topics**

- IO-Link Master architecture and port classes
- IODD structure and engineering tool workflows
- IO-Link Data Storage and automatic Device replacement
- ISDU protocol, error codes, and acyclic request handling
- PROFINET GSDML, record data, and diagnosis alarms
- EtherNet/IP EDS, Add-On Profiles, and CIP messaging
- EtherCAT ESI, CoE, and the Modular Device Profile
- OPC UA information modeling, security, and PubSub
- MQTT, Sparkplug, and edge gateways for IIoT
- IO-Link Wireless integration
- IO-Link Safety gateways to safety fieldbus profiles