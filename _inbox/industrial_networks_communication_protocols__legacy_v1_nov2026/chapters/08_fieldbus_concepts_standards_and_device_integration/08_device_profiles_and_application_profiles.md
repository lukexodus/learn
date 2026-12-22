## Device Profiles and Application Profiles


### Overview

A fieldbus that only moves bytes is not enough for plug-and-play automation. A controller can receive a 4-byte value from a flow transmitter, but without further agreement it cannot know whether the value is a float or an integer, which unit it carries, whether it is trustworthy, or how to change the measuring range. **Profiles** close this gap. They are standardized agreements on the *meaning and behavior* of data and devices, layered on top of the agreements on *how data is transported*.

Three kinds of profile are involved, and they are often confused:

- A **communication profile (CP)** fixes which protocol options a network technology uses. In the IEC 61784 series, a CP selects services and parameters from the IEC 61158 protocol Types, and CPs are grouped into Communication Profile Families (CPFs).
- A **device profile** defines the standard behavior, parameters, data types and process data of one *class of device*, such as a drive, an I/O module, a pressure transmitter or an encoder.
- An **application profile** defines how devices work together or how one function is realized in a *domain or application*, such as functional safety, process automation, motion control or energy management. It may reuse several device profiles and sometimes spans several communication technologies.

Terminology varies across consortia, and some use "application profile" for what others call a device profile. The definitions above are the common usage, and each organization's own documents are authoritative for its technology. Details, numbering and available parameters also differ by profile version and vendor implementation.

### Terminology Refresher

- **Communication Profile Family (CPF) and Communication Profile (CP):** IEC 61784 groups fieldbus technologies into families (CPF n), each containing profiles (CP n/m) that select protocol options from IEC 61158.
- **Object dictionary (OD):** a table of the objects a device exposes, each with an index, data type and access rights. Several fieldbuses (CANopen, EtherCAT with CoE, FOUNDATION Fieldbus) organize device data this way.
- **Process data:** time-critical values exchanged cyclically, such as I/O values and setpoints. **Service data:** parameters and diagnostics exchanged on demand.
- **Device description file:** a machine-readable file describing one device type for engineering tools. Examples are GSD/GSDML (PROFIBUS and PROFINET), EDS (CIP), ESI (EtherCAT), XDD (POWERLINK) and DD/EDDL (FOUNDATION Fieldbus and HART).
- **Interoperability:** devices from different vendors exchange data and cooperate in one system. **Interchangeability:** a device can be replaced by another vendor's device of the same profile without losing functionality or changing the system configuration.
- **Manufacturer-specific extension:** a parameter, object or function a vendor adds beyond what the profile defines.

### Profile Layering

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img">
<title>Profile Layering in a Fieldbus Device (svg_diagram)</title>
<rect x="0" y="0" width="760" height="420" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Profile Layering in a Fieldbus Device (svg_diagram)</text>
<rect x="40" y="50" width="560" height="64" rx="8" fill="#e8f0fe" stroke="#1a4fa0" stroke-width="2" />
<text x="320" y="76" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Application profile (domain or function)</text>
<text x="320" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Functional safety, process automation, motion control, energy, solar</text>
<rect x="40" y="124" width="560" height="64" rx="8" fill="#e6f4ea" stroke="#1e7a3c" stroke-width="2" />
<text x="320" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Device profile (device class)</text>
<text x="320" y="171" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">I/O module, drive, transmitter, encoder: objects, state machine, process data</text>
<rect x="40" y="198" width="560" height="64" rx="8" fill="#fff4e5" stroke="#b86e00" stroke-width="2" stroke-dasharray="8 4" />
<text x="320" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Device description (one device type)</text>
<text x="320" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">GSDML, EDS, ESI, XDD, DD/EDDL, FDI package</text>
<rect x="40" y="272" width="560" height="64" rx="8" fill="#f1e8fd" stroke="#6a2fa0" stroke-width="2" />
<text x="320" y="298" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Communication profile (IEC 61784 CP n/m)</text>
<text x="320" y="319" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Selected options, parameter ranges, conformance classes</text>
<rect x="40" y="346" width="560" height="50" rx="8" fill="#f2f2f2" stroke="#666666" stroke-width="2" />
<text x="320" y="368" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">IEC 61158 services and protocols, physical layer</text>
<text x="320" y="386" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Data link, application layer, media</text>
<rect x="620" y="50" width="120" height="138" rx="8" fill="#ffffff" stroke="#1e7a3c" stroke-width="2" />
<text x="680" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Defines what</text>
<text x="680" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">the data means</text>
<rect x="620" y="198" width="120" height="64" rx="8" fill="#ffffff" stroke="#b86e00" stroke-width="2" />
<text x="680" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Describes the</text>
<text x="680" y="243" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">actual product</text>
<rect x="620" y="272" width="120" height="124" rx="8" fill="#ffffff" stroke="#6a2fa0" stroke-width="2" />
<text x="680" y="328" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Defines how</text>
<text x="680" y="346" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">the data moves</text>
</svg>

| Aspect | Communication profile | Device profile | Application profile |
| --- | --- | --- | --- |
| Question answered | How do devices talk? | What does a device of this class contain and how does it behave? | How is a function or domain solved with devices? |
| Scope | One network technology | One device class, often reused across technologies | A domain, often spanning device types |
| Typical content | Protocol options, timing limits, conformance classes | Parameters, data types, state machine, default process data, diagnostics | Safety protocol, application classes, telegram sets, information models |
| Example | CP 3/x (PROFIBUS and PROFINET) | CiA 402 drive profile | PROFIsafe, PROFIdrive application classes, SunSpec |
| Maintained by | IEC with technology organizations | Technology organizations, sometimes IEC | Technology organizations or cross-industry groups |

### Why Profiles Matter

1. **Interoperability:** the controller can use data from any compliant device without custom programming.
2. **Interchangeability:** a failed device can be replaced by a compliant device from another vendor, with the same parameters and behavior for the profile-defined functions.
3. **Reduced engineering effort:** standard data types, units, state machines and default process data replace vendor-specific reverse engineering.
4. **Predictable behavior:** a drive profile defines when a drive may move and how faults are reset, so machine builders can write portable control logic.
5. **Easier diagnostics and asset management:** standardized status, quality and diagnostic data can be interpreted by generic tools.
6. **Conformance and certification:** a profile gives a test lab something concrete to test against.

### Anatomy of a Device Profile

A well-formed device profile normally specifies the following elements.

| Element | Content |
| --- | --- |
| Device model | Functional blocks or objects inside the device (for example resource, transducer and function blocks, or a control and a motion section). |
| Parameter set | Mandatory, optional and conditional parameters, with names, indices, data types, ranges, default values and access rights. |
| Data types and units | Encodings (integer widths, IEEE 754 floating point), engineering units and scaling rules. |
| State machine | The legal operating states and transitions (for example a drive's power state machine) with the commands that trigger them. |
| Process data layout | Default cyclic data (which parameters, in which order, how many bytes), and rules for mapping. |
| Status and quality | How validity, alarms, limits and substitute values are reported with each value. |
| Diagnostics and alarms | Standard diagnostic records, alarm classes and acknowledge handling. |
| Identification | Standard identity data such as vendor, device type, product code, revision and serial number. |
| Manufacturer-specific area | A reserved range where vendors add their own functions without conflicting with the profile. |
| Conformance rules | Which features are mandatory for compliance and how they are tested. |

A device may implement a profile fully, partially or with extensions. Whether a given feature is mandatory, optional or conditional is stated by the profile, and manufacturers declare what they implement in their device description and documentation.

### Application Profiles

An application profile standardizes a *use case*. Two common kinds appear in practice.

- **Common (general) application profiles** define functions needed across many device types. Examples are functional-safety communication (PROFIsafe, CIP Safety, Fail Safe over EtherCAT), time stamping, redundancy and energy management (PROFIenergy).
- **Specific application profiles** cover a device class or industry. Examples are process instruments (PROFIBUS PA), drives and motion control (PROFIdrive, CiA 402, CIP drive profiles), identification systems, encoders, weighing and dosing, and robots.

Some organizations call these "common application profiles" and "specific application profiles", others describe the same idea as device profiles, interface profiles or companion specifications.

### Catalogue of Profiles by Technology

| Technology | Device and application profile examples | Notes |
| --- | --- | --- |
| CIP (DeviceNet, ControlNet, EtherNet/IP) | AC drive, general-purpose discrete I/O, communications adapter, managed switch, safety discrete I/O, motion (CIP Motion) | Profile number is the CIP *Device Type* in the Identity object. |
| PROFIBUS and PROFINET | PA devices, PROFIdrive, encoders, identification systems, weighing and dosing, PROFIsafe, PROFIenergy, remote I/O | Profile-conformant devices carry profile identification in their device description. |
| CANopen | CiA 301 (application layer and communication profile), CiA 401 (generic I/O modules), CiA 402 (drives and motion), CiA 404 (measuring devices and closed-loop controllers), CiA 406 (encoders) | Device type is in object `0x1000`. |
| EtherCAT | CiA 402 drive profile over CoE, modular device profile (ETG.5001), SoE, FoE and EoE mailbox protocols | Profiles reuse the CANopen object model through CoE. |
| FOUNDATION Fieldbus | Standard function blocks (AI, AO, DI, DO, PID and others), resource and transducer blocks | The profile is defined by block and parameter specifications. |
| HART | Universal, common-practice and device-specific command classes | Device-specific commands are described in a device description. |
| SERCOS | Function-specific profiles (for example drive, I/O, encoder) | IDN parameters define the data. |
| IO-Link | Smart sensor profile, common profile, device identification and diagnosis | Defines standard parameters and process data for sensors. |
| Modbus | No built-in device profiles. Register maps are vendor-defined, with application profiles such as SunSpec on top | SunSpec defines model-based register layouts for energy devices. |
| OPC UA | Companion specifications (device integration, PROFINET, PackML and others) | Information models can describe the same devices independent of the fieldbus. |

Names, numbers and support vary by technology organization and version, and specifications published by those organizations are authoritative.

### CIP Device Profiles and the Identity Object

Every CIP device exposes an **Identity object** (class `0x01`) with the following attributes.

| Attribute | Content |
| --- | --- |
| 1 | Vendor ID |
| 2 | Device Type (the profile number) |
| 3 | Product Code |
| 4 | Revision (major and minor) |
| 5 | Status |
| 6 | Serial Number |
| 7 | Product Name |

Attribute 2 tells an engineering tool or controller which device profile the device claims to follow. Representative values include `0x02` (AC drive), `0x07` (general-purpose discrete I/O), `0x0C` (communications adapter), `0x0E` (programmable logic controller) and `0x2B` (generic device, keyable) [Unverified: confirm the numbering against the current ODVA publication].

A CIP device profile specifies:

- the **required objects** (for example Identity, Message Router, Connection Manager, Assembly and the profile's own objects);
- the **assembly instances** that define default I/O data, so a controller knows which bytes carry run commands and speed references;
- the **behavior** the device must show for the profile's functions.

For the AC drive profile, the basic speed control assemblies are commonly numbered `20` (output) and `70` (input), and the extended speed control assemblies `21` and `71` [Unverified: check the ODVA specification for details]. Vendors can add their own assemblies in a vendor-specific range.

### PROFIBUS and PROFINET Profiles

#### PA profile (process instruments)

The PROFIBUS PA profile defines how process instruments (transmitters, valves, analyzers) behave and which data they provide.

- **Block model:** a *Physical block* (device-wide data such as identification and write protection), one or more *Transducer blocks* (sensor or actuator specific processing) and *Function blocks* (standard functions such as Analog Input, Analog Output, Discrete Input, Discrete Output and Totalizer).
- **Cyclic data format:** a process value is five bytes, a 4-byte IEEE 754 float followed by one status byte.
- **Status byte coding:** bits 7–6 give the quality, bits 5–2 the sub-status, and bits 1–0 the limit status.

| Bits 7–6 | Quality |
| --- | --- |
| `00` | Bad |
| `01` | Uncertain |
| `10` | Good (non-cascade) |
| `11` | Good (cascade) |

| Bits 1–0 | Limit status |
| --- | --- |
| `00` | Not limited |
| `01` | Low limited |
| `10` | High limited |
| `11` | Constant |

- **Interchangeability:** because compliant devices share profile-defined parameters and data, a controller can often run a device with a generic profile description instead of the vendor's own description file, using only the profile-defined functions [Unverified: support depends on the host system and the profile version in use].

#### PROFIdrive (drives and motion)

PROFIdrive is the PROFIBUS and PROFINET application profile for drives. It defines:

- **Application classes** (for example a standard speed-controlled drive, a positioning drive, and motion control with central interpolation and clocked operation [Unverified: class numbering and descriptions differ between versions]).
- **Standard telegrams** that fix the layout of cyclic data. Standard telegram 1, used for speed control, contains a control word `STW1` and a 16-bit speed setpoint `NSOLL_A` in the output direction, and a status word `ZSW1` and a 16-bit actual speed `NIST_A` in the input direction.
- **A state machine** for power-up, enabling and fault handling.
- **Normalization:** values are scaled so that `0x4000` (16384) corresponds to 100% of a configured reference value. For a reference speed $n_{ref}$ and a setpoint $N_{SOLL}$:

$$n = \frac{N_{SOLL}}{16384}\cdot n_{ref}$$

For $n_{ref} = 3000\ \text{rpm}$ and $N_{SOLL} = \text{0x2000} = 8192$:

$$n = \frac{8192}{16384}\cdot 3000 = 1500\ \text{rpm}$$

#### Other profiles in the family

Further profiles cover encoders, identification systems, weighing and dosing, remote I/O, robots and energy management. **PROFIsafe** is a safety application profile that adds a safety layer (sequence counters, time-outs, authentication and checksums) on top of the standard communication.

### CANopen and the CiA 402 Drive Profile

CANopen shows the profile hierarchy particularly clearly. Its object dictionary is split into ranges.

| Index range | Content |
| --- | --- |
| `0x1000`–`0x1FFF` | Communication profile area (CiA 301) |
| `0x2000`–`0x5FFF` | Manufacturer-specific area |
| `0x6000`–`0x9FFF` | Standardized device profile area (for example CiA 401, 402) |

**Device type (object `0x1000`).** The low 16 bits carry the device profile number and the high 16 bits carry additional information. For example, the low word `0x0192` is decimal 402, which identifies the CiA 402 profile.

**CiA 402 (drives and motion control)** is standardized internationally in the IEC 61800-7 series for drives, where it corresponds to one of several profile types [Unverified: numbering of the parts and profile types]. It defines the following objects.

| Object | Index | Meaning |
| --- | --- | --- |
| Controlword | `0x6040` | Commands to the drive |
| Statusword | `0x6041` | State and status flags |
| Modes of operation | `0x6060` | Selected operating mode |
| Modes of operation display | `0x6061` | Active operating mode |
| Position actual value | `0x6064` | Measured position |
| Velocity actual value | `0x606C` | Measured velocity |
| Target torque | `0x6071` | Torque setpoint |
| Target position | `0x607A` | Position setpoint |
| Target velocity | `0x60FF` | Velocity setpoint |

Operating modes include profile position (1), profile velocity (3), torque profile (4), homing (6), interpolated position (7), cyclic synchronous position (8), cyclic synchronous velocity (9) and cyclic synchronous torque (10).

**Power state machine.** The drive moves through standardized states, and the controller must command the transitions in order.

```mermaid
stateDiagram-v2
    [*] --> NotReadyToSwitchOn
    NotReadyToSwitchOn --> SwitchOnDisabled: automatic after self test
    SwitchOnDisabled --> ReadyToSwitchOn: Shutdown (CW 0x06)
    ReadyToSwitchOn --> SwitchedOn: Switch on (CW 0x07)
    SwitchedOn --> OperationEnabled: Enable operation (CW 0x0F)
    OperationEnabled --> SwitchedOn: Disable operation (CW 0x07)
    SwitchedOn --> ReadyToSwitchOn: Shutdown (CW 0x06)
    ReadyToSwitchOn --> SwitchOnDisabled: Disable voltage (CW 0x00)
    OperationEnabled --> QuickStopActive: Quick stop (CW 0x02)
    QuickStopActive --> SwitchOnDisabled: Stop complete or disable voltage
    OperationEnabled --> FaultReactionActive: Fault detected
    FaultReactionActive --> Fault: Reaction complete
    Fault --> SwitchOnDisabled: Fault reset (CW bit 7 rising edge)
```

**Statusword decoding.** The state is identified by masking the statusword.

| Mask | Value | State |
| --- | --- | --- |
| `0x4F` | `0x00` | Not ready to switch on |
| `0x4F` | `0x40` | Switch on disabled |
| `0x6F` | `0x21` | Ready to switch on |
| `0x6F` | `0x23` | Switched on |
| `0x6F` | `0x27` | Operation enabled |
| `0x6F` | `0x07` | Quick stop active |
| `0x4F` | `0x0F` | Fault reaction active |
| `0x4F` | `0x08` | Fault |

**Example: a controller-side helper that decodes the statusword and chooses the next controlword.**

```python
STATES = [
    (0x4F, 0x00, "Not ready to switch on"),
    (0x4F, 0x40, "Switch on disabled"),
    (0x6F, 0x21, "Ready to switch on"),
    (0x6F, 0x23, "Switched on"),
    (0x6F, 0x27, "Operation enabled"),
    (0x6F, 0x07, "Quick stop active"),
    (0x4F, 0x0F, "Fault reaction active"),
    (0x4F, 0x08, "Fault"),
]

NEXT_CONTROLWORD = {
    "Switch on disabled": 0x0006,   # Shutdown
    "Ready to switch on": 0x0007,   # Switch on
    "Switched on":        0x000F,   # Enable operation
    "Fault":              0x0080,   # Fault reset (rising edge on bit 7)
}

def decode_state(statusword):
    for mask, value, name in STATES:
        if statusword & mask == value:
            return name
    return "Unknown"

for sw in (0x0250, 0x0231, 0x0233, 0x0237, 0x0218):
    state = decode_state(sw)
    cw = NEXT_CONTROLWORD.get(state)
    action = f"send controlword 0x{cw:04X}" if cw is not None else "no command needed"
    print(f"sw=0x{sw:04X} -> {state:<20} -> {action}")
```

**Output**

```text
sw=0x0250 -> Switch on disabled   -> send controlword 0x0006
sw=0x0231 -> Ready to switch on   -> send controlword 0x0007
sw=0x0233 -> Switched on          -> send controlword 0x000F
sw=0x0237 -> Operation enabled    -> no command needed
sw=0x0218 -> Fault                -> send controlword 0x0080
```

A real implementation must also read the fault code, clear the root cause before resetting (the fault bit returns if the cause persists), apply the transition timeouts from the drive documentation, and reset bit 7 to `0` before the next reset attempt so a fresh rising edge is produced. Optional states, supported modes and extra statusword bits depend on the drive's implementation.

### FOUNDATION Fieldbus Function Blocks

FOUNDATION Fieldbus defines the application as interconnected **function blocks**. The profile specifies the block types and each block's parameters.

- **Resource block:** device-wide status and identification.
- **Transducer blocks:** hardware-specific sensor or actuator handling.
- **Function blocks:** standard control functions such as AI, AO, DI, DO and PID.

Every block has a **mode** parameter with *target*, *actual*, *permitted* and *normal* modes. Common modes are Out of Service (OOS), Initialization Manual (IMan), Local Override (LO), Manual (Man), Automatic (Auto), Cascade (Cas), Remote Cascade (RCas) and Remote Output (ROut). A value parameter is transmitted as a structure of value and status, so quality information travels with every process value. Function blocks from different vendors can be linked in one control strategy because the profile fixes their algorithms and parameters. Extended or custom blocks are described by the DD.

### HART Command Classes

HART's application layer is a command set, and its three command classes work as a profile hierarchy.

| Class | Content | Examples |
| --- | --- | --- |
| Universal | Required in every HART device | Command 0 (read unique identifier), 1 (read primary variable), 2 (read loop current and percent of range), 3 (read dynamic variables and loop current) |
| Common practice | Optional, standardized functions | Commands for damping, range values, fixed-current mode and loop trim [Unverified: exact numbering by revision] |
| Device specific | Vendor-defined | Described in a Device Description |

A HART master can interact with any device through the universal class, and device-specific functions require the device description.

### Motion and Sensor Profiles in Other Technologies

- **EtherCAT:** devices commonly use the CANopen object model through the CoE mailbox protocol, which lets CiA 402 drive profiles run on EtherCAT. A Modular Device Profile (ETG.5001) describes modular devices such as modular I/O. The ESI file describes each device.
- **SERCOS:** parameters are addressed by IDNs (identification numbers), and function-specific profiles describe drives, I/O and encoders.
- **IO-Link:** a smart sensor profile standardizes parameters and process data layouts for common sensor types, and standard identification and diagnostic parameters make sensors replaceable across vendors [Unverified: coverage depends on the profile version].
- **Modbus and SunSpec:** Modbus has no device profile concept. SunSpec adds a model-based register layout for solar and energy devices, in which a marker value at a known register address lets a client discover the device's models by reading a chain of model headers.
- **OPC UA companion specifications:** these express device and application profiles as information models (types, variables, methods), which can sit above any fieldbus.

### Process Data Semantics: Status, Quality and Scaling

A profile defines more than the value itself. The following concerns are typically part of it.

- **Quality with every value.** PROFIBUS PA and FOUNDATION Fieldbus attach a status byte to each process value, so a controller can distinguish a good value from a substitute or failed one.
- **Engineering units and ranges.** Profiles name the unit codes and the scaling parameters, such as the lower and upper range of a transmitter.
- **Normalization.** Drives often use normalized integers (for example 16384 = 100%) to keep telegrams compact.
- **Linear scaling** between a raw integer $x$ and an engineering value $y$ follows:

$$y = EU_{min} + \frac{x - x_{min}}{x_{max} - x_{min}}\,\bigl(EU_{max} - EU_{min}\bigr)$$

**Example: decoding a PROFIBUS PA process value (five bytes).**

```python
import struct

QUALITY = {0: "Bad", 1: "Uncertain", 2: "Good (non-cascade)", 3: "Good (cascade)"}
SUBSTATUS = {
    0: {0: "non-specific", 1: "configuration error", 2: "not connected",
        3: "device failure", 4: "sensor failure",
        5: "no communication (last usable value)",
        6: "no communication (no usable value)", 7: "out of service"},
    1: {0: "non-specific", 1: "last usable value", 2: "substitute set",
        3: "initial value", 4: "sensor conversion not accurate",
        5: "engineering unit violation"},
    2: {0: "OK", 1: "update event", 2: "active advisory alarm",
        3: "active critical alarm"},
    3: {0: "OK"},
}
LIMITS = {0: "not limited", 1: "low limited", 2: "high limited", 3: "constant"}

def decode_pa(raw):
    value, status = struct.unpack(">fB", raw)
    q = (status >> 6) & 0x03
    sub = (status >> 2) & 0x0F
    lim = status & 0x03
    sub_text = SUBSTATUS.get(q, {}).get(sub, f"substatus {sub}")
    return value, status, QUALITY[q], sub_text, LIMITS[lim]

for hexstr in ("41BC000080", "41BC00004A", "000000000C"):
    v, s, q, sub, lim = decode_pa(bytes.fromhex(hexstr))
    print(f"{v:8.2f}  0x{s:02X}  {q} | {sub} | {lim}")
```

**Output**

```text
   23.50  0x80  Good (non-cascade) | OK | not limited
   23.50  0x4A  Uncertain | substitute set | high limited
    0.00  0x0C  Bad | device failure | not limited
```

The value `0x41BC0000` is the IEEE 754 single-precision encoding of 23.5. A controller using the profile treats the first value as trustworthy, the second as a substitute value (for example after a sensor fault), and the third as invalid. The sub-status text tables above are abbreviated and the complete lists come from the profile specification.

### Profiles and Device Description Files

A profile describes a class of device, and a device description file describes one product.

| Technology | Device description | Role in relation to the profile |
| --- | --- | --- |
| PROFIBUS | GSD | Lists supported features, modules and baud rates, and carries profile identification |
| PROFINET | GSDML | XML description of modules, submodules and parameters |
| CIP | EDS | Declares the device type, connections, assemblies and parameters |
| EtherCAT | ESI | Describes the object dictionary, PDO mappings and mailbox features |
| POWERLINK | XDD | XML device description |
| FOUNDATION Fieldbus and HART | DD (EDDL), FDI package | Describes blocks, parameters, menus and methods, including device-specific functions |

An engineering tool reads the profile identification, applies the generic profile knowledge (state machine, standard parameters) and uses the description file for product-specific details.

The following flow shows how the pieces come together during integration.

```mermaid
flowchart TD
    A[Select device by required function] --> B{Device claims a profile?}
    B -- Yes --> C[Check profile and version supported by the controller]
    B -- No --> D[Use vendor-specific integration]
    C --> E{Profile version compatible?}
    E -- No --> F[Select another device or use a gateway or adapter]
    E -- Yes --> G[Import device description file]
    G --> H[Map default process data of the profile]
    H --> I[Configure mandatory parameters]
    I --> J{Vendor extensions needed?}
    J -- Yes --> K[Use description file for manufacturer-specific parameters]
    J -- No --> L[Commission with profile functions only]
    K --> M[Validate behavior: state machine, quality and diagnostics]
    L --> M
    M --> N[Record profile and firmware version for maintenance]
```

### Conformance, Certification and Versioning

- **Conformance testing:** technology organizations offer tests and certificates for devices claiming their profiles. Examples are PI test labs for PROFIBUS and PROFINET, ODVA conformance testing for CIP networks, the EtherCAT Technology Group's conformance test tool, FieldComm Group registration for FOUNDATION Fieldbus and HART devices, and CAN in Automation testing for CANopen [Unverified: scope and process details change over time].
- **Version control:** profiles evolve. A device may implement an older version that lacks new parameters, or a newer one that a controller cannot interpret. Record the profile version and the device's firmware version.
- **Compatibility declaration:** devices usually declare which mandatory, optional and conditional features they support. Compliance with a profile does not mean support of every optional feature.
- **Certification limits:** a certificate shows conformance in the tested configuration and does not guarantee that a complete system performs as required. System-level validation is still needed.

### Practical Example: Integrating a Profile-Based Drive

A machine builder wants to replace a vendor A servo drive with a vendor B drive, both claiming the CiA 402 profile over a CAN-based or EtherCAT network.

| Step | Action | Check |
| --- | --- | --- |
| 1 | Read object `0x1000` on the new drive | Low word is `0x0192` (402) |
| 2 | Compare supported operating modes (object `0x6502`) | Required mode (for example cyclic synchronous position) is supported |
| 3 | Import the device description (EDS or ESI) | Default PDO mapping includes controlword, statusword, target and actual values |
| 4 | Map PDOs in the controller | Same process data layout as the old drive, or adapt the mapping |
| 5 | Set scaling and units (position units, gear ratio, velocity limits) | Values are interpreted in the same engineering units |
| 6 | Run the power state machine | Drive reaches "Operation enabled" using controlword `0x06`, `0x07`, `0x0F` |
| 7 | Test faults and quick stop | Fault reaction, reset and quick stop options match the machine's safety concept |
| 8 | Test manufacturer-specific features separately | Tuning, brake handling and homing methods may differ and may need vendor-specific parameters |

Profile conformance covers steps 1 to 6, but steps 7 and 8 often expose differences that the profile leaves open, such as quick stop deceleration behavior, supported homing methods and the exact tuning parameters.

### Common Pitfalls

- **Assuming full interchangeability.** Profile compliance usually covers a defined subset. Optional functions, tuning parameters and manufacturer-specific behavior can still differ.
- **Confusing a communication profile with a device profile.** Two devices on the same CP may follow different (or no) device profiles, and a device profile can run over several CPs.
- **Ignoring profile versions.** A newer device profile can add or change parameters in ways an older controller does not expect.
- **Treating the status byte as optional.** A controller that ignores quality information may use stale or substitute values as if they were measurements.
- **Mixing byte order and scaling.** Normalized values, floating-point formats and byte order must match the profile, otherwise values look plausible but are wrong.
- **Skipping the state machine.** Writing a target without first driving the state machine to the enabled state results in a drive that does not move, or in unexpected motion when the state changes later.
- **Putting vendor extensions in the profile range.** Reserved ranges exist so manufacturer-specific parameters do not collide with the profile. Misuse breaks conformance and tool support.
- **Relying on a certificate alone.** Conformance proves behavior in a test setup, and system-level timing, load and safety behavior still require validation.
- **Documenting nothing.** Record the profile, version and firmware of each device, since replacement and troubleshooting depend on it.

**Key Points**

- A communication profile says how data moves, a device profile says what a device class contains and how it behaves, and an application profile says how a function or domain is realized across devices.
- Device profiles standardize the object set, data types, units, state machine, default process data, status and diagnostics of a device class.
- Application profiles (PROFIsafe, PROFIdrive application classes, SunSpec, energy management) address cross-device functions, and some span several communication technologies.
- The same device-class model can be reused across technologies, for example the CiA 402 drive model over CAN and EtherCAT.
- Identity information (CIP Device Type, CANopen object `0x1000`, profile identification in GSD and GSDML) tells tools which profile a device claims.
- Status and quality information travel with process values in profiles such as PROFIBUS PA and FOUNDATION Fieldbus, and a controller must evaluate them.
- Profiles define a common subset. Optional features, manufacturer extensions and profile versions determine real-world interchangeability.
- Device description files complement profiles by describing one specific product for engineering tools.

**Related Topics**

- Device description technologies: GSDML, EDS, ESI, EDDL and FDI
- FDT/DTM and FDI device integration concepts
- IEC 61784 communication profile families and conformance classes
- CANopen object dictionary, PDO mapping and SDO access
- CIP object model, assemblies and the Identity object
- PROFIdrive telegrams and application classes
- PROFIBUS PA function blocks and FISCO
- IEC 61800-7 generic interface and drive profiles
- Functional safety profiles: PROFIsafe, CIP Safety, FSoE and openSAFETY
- OPC UA companion specifications and information models for devices
- Conformance testing and certification of fieldbus devices
- Device replacement, firmware management and profile versioning