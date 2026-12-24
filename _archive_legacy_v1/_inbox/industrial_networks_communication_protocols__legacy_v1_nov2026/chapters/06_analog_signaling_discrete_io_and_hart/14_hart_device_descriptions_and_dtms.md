## HART Device Descriptions and DTMs


### Overview

A HART device exposes its functionality through commands. The universal and common practice commands are standardized, so any host can read identification, process variables and basic configuration. Everything else, such as device specific commands (numbers 128–253), proprietary diagnostics, calibration procedures and menu layouts, is defined by the manufacturer. A host application cannot interpret that data without a machine-readable description of the device.

Two technology families provide this description:

- **Device Description (DD):** a text-based, declarative description of a device's parameters, commands, menus and methods. For HART it is written in the HCF DD Language (DDL), later standardized as **EDDL** (Electronic Device Description Language, IEC 61804-3). A DD is compiled to a binary file and interpreted by a host-side **DD interpreter** (also called a DD engine).
- **Device Type Manager (DTM):** an executable software component (a Windows DLL or COM component) conforming to the **FDT** (Field Device Tool) specification. A DTM is hosted by an FDT **Frame Application** and supplies its own user interface, logic and communication code for one device type.

A third approach, **FDI** (Field Device Integration, IEC 62769), combines EDDL and FDT concepts into a single device package. It is covered briefly here for context.

**Key Points**

- A DD is declarative: it describes data and layout, and the host renders it. A DTM is executable: it contains code, including its own GUI.
- The DD is selected using the manufacturer ID, device type and device revision returned by HART Command 0 (Read Unique Identifier). The DTM is selected through its device catalog entry, which is matched on similar identification data.
- DD-based hosts work on any operating system that runs the interpreter, whereas classic FDT DTMs are tied to Microsoft Windows technologies.
- Both technologies exist so that a generic host can configure, diagnose and calibrate devices from many vendors with no custom integration for each.
- Standards, tool support and capabilities vary by HART revision, vendor and host product. Verify against the FieldComm Group (formerly HCF) and FDT Group documentation.

### The Problem Being Solved

Consider a host that must configure a pressure transmitter from vendor A and a flow meter from vendor B. Universal commands return PV, units, tag and range, but vendor-specific features such as sensor trim tables, empty-pipe detection thresholds or valve signature tests live behind device specific commands. Without a description, the host would need vendor-specific code for each device type and revision. A description file or component moves that knowledge out of the host and into a reusable, versioned artifact supplied by the manufacturer.

```mermaid
flowchart LR
    C0[Command 0: manufacturer ID, device type, revisions] --> SEL[Select description]
    SEL --> DDQ{Description available?}
    DDQ -- DD found --> DDI[DD interpreter builds menus, parameters, methods]
    DDQ -- DTM found --> DTMI[FDT frame loads DTM with its own GUI]
    DDQ -- none --> GEN[Generic mode: universal and common practice commands only]
```

### Device Description (DD)

#### Role and Contents

A DD describes how to present and exchange the device's data. A typical DD declares:

- **Variables:** parameters with data type, size, engineering units, valid range, default, read/write access and the HART command that carries them.
- **Commands:** the mapping between device parameters and command request and response bytes, including device specific commands.
- **Menus and edit displays:** how parameters are grouped for the user (for example Online, Configure, Diagnostics).
- **Methods:** procedural scripts executed by the host for guided tasks such as loop test, sensor trim, zero trim or self-test. A method sequences prompts, writes and reads.
- **Relations and constraints:** dependent-parameter rules, such as updating a limit when the unit changes.
- **Unit relations and conditionals:** which units are valid for which variable, and parameters that appear only under certain device configurations.

Because a DD is declarative, the same file produces the same menus on any compliant host, which supports consistent behavior across handhelds, asset management systems and control-system engineering tools.

#### DD Language Evolution

| Generation | Description |
| --- | --- |
| HCF DDL | The original HART Communication Foundation language, with DD files compiled by the HCF tokenizer |
| EDDL (IEC 61804-3) | An international standardization of DDL concepts, shared with other protocols (FOUNDATION Fieldbus, PROFIBUS) |
| Enhanced EDDL (IEC 61804-3 Ed. 2 and later) | Adds graphical elements (charts, graphs, images), richer layouts, persistence and improved methods |

The exact feature set depends on the edition supported by both the DD and the host's interpreter [Unverified: confirm edition support for the specific host product].

#### Source and Binary Forms

- **Source (`.ddl` or `.ddl`-style text files):** human-readable text written by the manufacturer.
- **Binary (`.fm6`, `.fm8`, `.fms` and similar, depending on tokenizer version):** the compiled form distributed to users. The suffix identifies the tokenizer or HART revision generation (for example, HART 5 and 6 style binaries differ from HART 7 style) [Unverified: exact extensions by version].

The FieldComm Group maintains a **DD library** of registered DDs. A registered DD has passed conformance checks, giving users a reliable source for their host.

#### DD Directory Naming

Registered DDs are stored in a structured directory tree, organized by manufacturer ID, device type and revision:

```plaintext
<DD library root>/
  <manufacturer ID, hex>/
    <device type, hex>/
      <device revision, 2 digits>.<DD revision, 2 digits>.fm8
```

An example path might be `00001A/0007/0301.fm8` for manufacturer 0x1A, device type 0x07, device revision 3 and DD revision 1. Directory conventions can differ between tool vendors and tokenizer generations, so treat the example as illustrative [Unverified].

#### Illustrative DD Source Fragment

The following is a simplified, conceptual fragment in EDDL-style syntax. It is a teaching sketch, not a complete or compilable DD, and exact syntax depends on the tokenizer and language edition.

```plaintext
VARIABLE damping_time
{
    LABEL       "Damping";
    HELP        "Time constant of the primary variable output filter.";
    CLASS       DEVICE & DYNAMIC;
    TYPE        FLOAT
    {
        DISPLAY_FORMAT  "6.3f";
        MIN_VALUE       0.0;
        MAX_VALUE       60.0;
    }
    CONSTANT_UNIT       "s";
    HANDLING            READ & WRITE;
}

COMMAND write_damping
{
    NUMBER      34;
    OPERATION   WRITE;
    TRANSACTION
    {
        REQUEST  { damping_time }
        REPLY    { response_code, device_status, damping_time }
    }
}

MENU device_setup
{
    LABEL   "Basic Setup";
    ITEMS   { tag, damping_time, pv_units, lower_range_value, upper_range_value }
}

METHOD loop_test
{
    LABEL   "Loop Test";
    DEFINITION
    {
        /* Prompt user, force fixed current via Command 40,
           ask for confirmation, then release the loop */
    }
}
```

In this fragment, `damping_time` declares a variable, `write_damping` ties it to the common practice Command 34, `device_setup` groups items into a menu, and `loop_test` outlines a guided procedure.

### DD Interpreter Architecture

A host that supports DDs contains a DD interpreter between the DD binaries and the user interface.

```mermaid
flowchart TD
    UI[Host user interface: menus, forms, wizards] --> ENG[DD interpreter engine]
    ENG --> LIB[(DD library: binary DD files)]
    ENG --> PARAM[Parameter cache and dependency resolver]
    ENG --> METH[Method executor]
    PARAM --> COMM[HART communication stack: framing, retries]
    METH --> COMM
    COMM --> MOD[HART modem or gateway]
    MOD --> DEV[Field device]
```

Core responsibilities of the engine:

1. **Load** the binary DD matched to the device identity from Command 0.
2. **Build** the parameter model, menu trees and edit displays.
3. **Translate** user edits into HART command transactions and decode replies using the declared layouts.
4. **Resolve** dependencies, such as re-reading related parameters after a unit change.
5. **Execute methods** with user prompts and error handling.
6. **Cache** values and track which parameters are out of date or pending write.

### Device Type Manager (DTM)

#### Role and Contents

A DTM is a software driver for one device type (or a family) that plugs into an FDT frame application. Unlike a DD, a DTM contains compiled code and can include:

- A custom **graphical user interface** (configuration forms, diagnostics dashboards, trend views, calibration wizards)
- **Device-specific logic** and algorithms (for example valve signature analysis, spectral analysis or advanced calibration)
- **Communication code** that uses the frame application's channel services to reach the device
- **Persistent project data** such as stored parameter sets and audit information
- **Documentation and printing** functions

Because it is executable, a DTM can offer richer, vendor-branded interfaces than a DD, and it can implement computations that are impractical to express declaratively.

#### FDT Architecture

The FDT standard (IEC 62453 series) defines the interfaces between a **Frame Application** and DTMs.

| Component | Responsibility |
| --- | --- |
| **Frame Application** | The host (an engineering or asset management tool). Provides the project tree, the DTM catalog, user management, and the interfaces for communication and data access |
| **Device DTM** | Represents one field device type. Presents configuration, diagnostics and operation functions |
| **Communication DTM (CommDTM)** | Represents a communication path or interface, such as a serial HART modem or a gateway (for example, Ethernet to HART). Handles the protocol exchange on behalf of device DTMs |
| **Gateway DTM** | Represents a device that bridges a higher-level network to a lower-level one, allowing nested topologies |
| **Device Catalog** | A registry of installed DTMs, identifying which devices each supports |

A typical topology is a hierarchy: a host PC connects over a serial or Ethernet CommDTM to a HART multiplexer or gateway DTM, under which the HART device DTMs appear as children.

```mermaid
flowchart TD
    FA[FDT Frame Application] --> COMM[Communication DTM: HART modem]
    COMM --> GW[Gateway DTM: HART multiplexer]
    GW --> D1[Device DTM: transmitter A]
    GW --> D2[Device DTM: valve positioner B]
    GW --> D3[Device DTM: flow meter C]
    FA -.-> CAT[(Device Catalog)]
```

#### DTM Interaction Model

- The frame application scans the network, reads identification (for HART, Command 0 and related commands), and consults the **device catalog** to select the matching DTM.
- The DTM requests communication through the frame's channel interface. The CommDTM turns those requests into protocol frames and returns replies.
- The DTM owns the user interface for its device. The frame application only hosts it in a window.
- DTMs carry out online (connected) and offline (project data only) operations. Offline mode lets engineers prepare parameters before the device is commissioned.

#### Versions and Platform

FDT 1.2.x is the classic generation, built on Microsoft COM and .NET-era technology, so DTMs require Windows. FDT 2.x (for example FDT2/FDT 2.0 and later) moved toward a .NET-based architecture. FDT 3 (IEC 62453 Ed. 3 context) aims at platform independence, web-style deployment and tighter integration with FDI [Unverified: exact generations and platform support vary by vendor and release; confirm against the FDT Group specification in use]. Mixing DTMs and frames from different FDT generations can cause compatibility limits.

### Field Device Integration (FDI)

FDI (IEC 62769) was developed to reconcile the DD and DTM worlds. A manufacturer delivers a single **FDI Device Package** that contains:

- The **Electronic Device Description (EDD)** in EDDL, which defines parameters, menus and methods declaratively.
- An optional **User Interface Plug-in (UIP)** for rich graphical content that EDDL cannot express.
- **Business logic** and **definition** files and optional documentation or attachments.

An **FDI Host** contains an **FDI Information Model** (using OPC UA technology) and a **device-package interpreter**. A device package is installed once and works across FDI hosts from different vendors, regardless of the protocol (HART, PROFIBUS, FOUNDATION Fieldbus, PROFINET and others).

| Aspect | Description |
| --- | --- |
| Core | EDD for the common 90% of functionality, with an optional UIP for specialized screens |
| Standard | IEC 62769 |
| Hosts | Platform-independent in principle; UIP technology has historically been Windows/.NET (WPF) based [Unverified: current UIP technology options] |
| Server | The FDI Server maintains the device model and exposes it, often via OPC UA |

FDI adoption depends on host vendors, and many installations still contain a mixture of DD, DTM and FDI packages.

### DD vs DTM vs FDI Comparison

| Attribute | DD / EDDL | DTM / FDT | FDI Package |
| --- | --- | --- | --- |
| Nature | Declarative text compiled to binary | Executable software component | EDD plus optional UI plug-in |
| UI generation | Rendered by the host interpreter, so consistent look | Vendor-defined, custom GUI | EDD rendered by the host, plus optional custom UIP |
| Platform | Host dependent, interpreter can run on many OS types | Historically Windows | Aims for cross-platform hosts, with UIP constraints |
| Host independence | High (any compliant DD host) | Needs an FDT frame application | Needs an FDI host |
| Complex analytics | Limited | Strong | Possible via UIP and business logic |
| Security and stability | Low risk, no executable code | Higher risk, since it executes arbitrary code in the host process | Mixed |
| Lifecycle burden | Moderate, mainly DD updates | Higher, since DTMs depend on the OS and frame versions | Moderate |
| Governing body | FieldComm Group (HCF) | FDT Group | FieldComm Group, FDT Group, OPC Foundation, PI, ODVA |
| Typical HART tools | Handhelds, many asset management systems, DCS engineering tools | PC-based asset and configuration software | Newer asset management and DCS tools |

### Selecting a Description for a Device

Selection rests on the identification returned by HART Command 0.

| Field | Used for |
| --- | --- |
| Manufacturer ID | Selects the vendor's directory in the DD library, or the DTM vendor |
| Device type | Selects the device model family |
| Universal command revision | Selects layouts for universal commands (5, 6 or 7) |
| Device revision (device-specific command revision) | Selects the DD or DTM version that matches the device's command set |
| Software revision | Sometimes used to choose between DD builds |

**Example**

A host reads Command 0 from a device and obtains manufacturer ID 0x1A, device type 0x07, universal revision 7, device revision 3. The host looks for a DD at manufacturer 0x1A, type 0x07 and device revision 3 (or the closest compatible revision, depending on host policy). If it finds one, the interpreter loads it. If only an older DD revision is available, the host may offer partial functionality, because new parameters added in device revision 3 are missing. If none exists, the host falls back to generic mode.

**Important:** A mismatch between the device revision and the loaded DD or DTM can cause incorrect payload interpretation. Hosts normally warn about it, and a user should obtain the correct description rather than force a mismatch.

### Installation and Lifecycle

#### DD Management

1. **Obtain** the DD from the manufacturer or the FieldComm Group's registered DD library.
2. **Install** by copying the binary files into the host's DD library directory structure (or by running the vendor's installer), then rebuilding the host's DD index if required.
3. **Verify** by connecting to a device and confirming that the host shows the full menus and the matching device revision.
4. **Update** when a device firmware revision introduces new parameters. Keep older DD revisions available for devices still running older firmware.

Handheld communicators typically accept DD updates through a vendor tool or memory card. PC and system hosts typically use a central library that can be shared across engineering stations.

#### DTM Management

1. **Install** the DTM package, which registers it with the Windows system and the frame's device catalog.
2. **Update the catalog** in the frame application so that it discovers the new DTM.
3. **Match** the DTM to the project's device instances (a mismatch of DTM version and device firmware is a common source of trouble).
4. **Manage versions:** multiple DTM versions may coexist, and project data may need conversion when a DTM is upgraded.

DTM installation requires care in validated or regulated environments, because it adds executable code to the engineering station. Organizations often control DTM versions through formal change management.

### Common Use Cases

- **Commissioning:** set tag, range, units, damping and alarm behavior, then run a loop test through a DD method or DTM wizard.
- **Calibration and trim:** sensor trim, zero trim and 4–20 mA output trim using device-specific procedures supplied by the DD or DTM.
- **Diagnostics:** read additional device status (Command 48) and vendor diagnostics, then present them as NAMUR NE107 style categories where the description supports it.
- **Asset management:** store configuration snapshots, compare them with the device, and document changes for audit.
- **Replacement:** download a stored configuration into a replacement device of the same type and compatible revision.

**Example: Guided Loop Test Method**

A DD method for a loop test typically follows this flow:

```mermaid
flowchart TD
    A[Start method: warn that loop will leave automatic control] --> B[User selects test value: 4, 12, 20 mA or other]
    B --> C[Send fixed-current command: Command 40]
    C --> D[Prompt user to verify DCS reading]
    D --> E{Test another value?}
    E -- Yes --> B
    E -- No --> F[Exit fixed-current mode: send 0.0]
    F --> G[Confirm loop returned to normal output]
```

Always return the loop to normal operation, because a device left in fixed-current mode no longer reports its process variable.

### Python Sketch: Selecting a Description from Command 0 Data

The following sketch shows how a host might map Command 0 identification to a DD file path and fall back when the exact revision is missing. The directory layout is a hypothetical convention for teaching purposes.

```python
from dataclasses import dataclass
from pathlib import Path

@dataclass
class DeviceId:
    manufacturer_id: int
    device_type: int
    device_revision: int
    universal_revision: int

def parse_command0(data: bytes) -> DeviceId:
    """data = bytes after the 2-byte status of a Command 0 reply."""
    return DeviceId(
        manufacturer_id=data[1],
        device_type=data[2],
        universal_revision=data[4],
        device_revision=data[5],
    )

def find_dd(root: Path, dev: DeviceId):
    base = root / f"{dev.manufacturer_id:06X}" / f"{dev.device_type:04X}"
    if not base.is_dir():
        return None, "generic"
    exact = sorted(base.glob(f"{dev.device_revision:02X}*.fm8"))
    if exact:
        return exact[-1], "exact"
    older = sorted(
        p for p in base.glob("*.fm8")
        if int(p.name[:2], 16) < dev.device_revision
    )
    if older:
        return older[-1], "older revision: new parameters will be missing"
    return None, "generic"

# Reply bytes: 254, mfr 0x1A, type 0x07, preambles 5, univ rev 7,
#              device rev 3, sw rev 2, hw/sig, flags, device ID
raw = bytes([0xFE, 0x1A, 0x07, 0x05, 0x07, 0x03, 0x02, 0x28, 0x00, 0x12, 0x34, 0x56])
dev = parse_command0(raw)
path, mode = find_dd(Path("/opt/dd_library"), dev)
print(dev)
print(path, mode)
```

**Output**

With no matching directory present on the system, the result is:

```plaintext
DeviceId(manufacturer_id=26, device_type=7, device_revision=3, universal_revision=7)
None generic
```

If a matching file such as `/opt/dd_library/00001A/0007/0301.fm8` existed, the second line would instead show that path and `exact`. A real host reads additional identification fields and applies the policies of its DD engine.

### Security and Reliability Considerations

- **Trust the source.** A DTM runs code in the engineering station and may reach connected networks and devices. Obtain DTMs from the manufacturer, verify digital signatures where provided, and test them on a non-production station first.
- **Pin versions.** Record DD, DTM and device firmware revisions in the asset record, because changing any one can alter behavior.
- **Protect write access.** Role-based user management in the frame application or host, and the device's own write-protect setting, limit unintended changes.
- **Verify after writing.** Read back changed parameters, since a write can be accepted but clipped or modified by the device.
- **Control methods.** DD methods and DTM wizards can take a loop out of service. Follow plant procedures and put the control loop in manual first.
- **Plan for obsolescence.** Windows-bound DTMs and old DD tokenizer formats may stop working with new operating systems or hosts, so keep a migration plan, such as FDI packages or virtualized engineering stations.

### Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Host shows only generic menus | No matching DD or DTM found | Compare Command 0 manufacturer, type and revision with the installed library and catalog |
| Parameters appear missing | DD revision older than device revision | Obtain the DD for the exact device revision |
| Odd or wrong values in device specific screens | DD or DTM does not match the device-specific command revision | Reload with the correct description, and do not write until resolved |
| DTM missing from the frame catalog | DTM not registered or catalog not refreshed | Re-run the installer, then update the device catalog |
| DTM crashes or hangs the frame | Incompatible FDT version or Windows dependency | Check FDT generation compatibility and OS support |
| Write succeeds but value reverts | Device write-protect, access restriction or constraint in the description | Check response codes 7 and 16 and the write-protect setting |
| Method aborts partway | Communication error or device busy | Check loop noise and capacitance, and retry once the device reports ready |
| Handheld and PC show different menus | Different DD revisions or tokenizer generations loaded | Align DD libraries across tools |

### Conclusion

Device Descriptions and DTMs solve the same problem, which is giving a generic host reliable knowledge of a vendor's device specific features. A DD is a declarative, host-rendered description in EDDL that is compact, consistent and low risk. A DTM is an executable component under the FDT standard that supplies its own interface and logic and offers more flexibility at the cost of platform dependence and a larger maintenance burden. FDI packages combine an EDD with an optional user interface plug-in to merge both approaches under IEC 62769. In every case, the HART Command 0 identification (manufacturer ID, device type and revisions) drives selection, and matching the description version to the device revision is essential for correct and safe operation.

**Related Topics**

- HART command structure: universal, common practice and device specific commands
- EDDL language elements: variables, commands, menus, methods, relations and graphics
- FDT 1.2, FDT 2 and FDT 3 architecture, CommDTM and Gateway DTM design
- FDI device packages, UI plug-ins and the FDI host information model
- FieldComm Group DD library, registration and conformance testing
- HART handheld communicators and DD update procedures
- Asset management systems: configuration storage, audit trails and change management
- NAMUR NE107 diagnostic status mapping from device status and Command 48
- Cybersecurity practices for engineering stations and device software (IEC 62443 context)
- HART gateways, multiplexers and remote I/O for DTM-based access