## CIP Device Profiles


### Overview

A **CIP device profile** is a formal specification that defines the minimum required behavior, object set, attributes, services, I/O data formats, and configuration parameters for a given type of device. Profiles are published by ODVA (Volume 1, Appendix and the device profile library) and allow devices of the same type from different vendors to be **interchangeable at the protocol level**, so that a controller or configuration tool can interact with a generic device of that type without vendor-specific drivers.

A device profile answers these questions:

1. Which objects must the device implement (and which are optional)?
2. Which attributes and services of each object are required, optional, or conditional?
3. What are the standard I/O assemblies (instance numbers and byte layouts)?
4. What is the device behavior (state machines, fault handling)?
5. What configuration parameters exist, with defaults and ranges?

Profiles are network-independent at the CIP layer, so the same profile applies on EtherNet/IP, DeviceNet, ControlNet, and CompoNet. Profile identifiers and contents are revised across specification editions; verify against the current ODVA publication.

### Why Profiles Exist

| Problem Without Profiles | Solution Provided by Profiles |
| --- | --- |
| Each vendor defines its own I/O layout and parameters | Standard assemblies and attributes for each device type |
| Controllers require vendor-specific add-on files | Generic configuration through standard objects and EDS |
| Replacing a device with another vendor's product breaks the application | Interchangeability among conforming devices |
| Integration cost and training | Consistent object model and behavior |

**Key Points**

- Interchangeability is at the protocol level; performance, features beyond the profile, and vendor extensions can still differ.
- A device may implement a profile and add vendor-specific objects, attributes, and assemblies in the vendor-specific ranges.
- Conformance to a profile is verified through ODVA conformance testing; the profile alone does not guarantee certification.

### Device Type Identification

The **Device Type** is a 16-bit value in the Identity Object (class 0x01, attribute 2). It identifies which profile the device claims to follow.

| Identity Attribute | Role in Profiles |
| --- | --- |
| Vendor ID (attr 1) | ODVA-assigned manufacturer code |
| Device Type (attr 2) | Selects the device profile |
| Product Code (attr 3) | Vendor-assigned product identifier |
| Revision (attr 4) | Major and minor firmware revision |

The combination of Vendor ID, Device Type, Product Code, and major revision forms the **electronic key** used in Forward_Open to verify that the correct device is installed.

#### Device Type Code Ranges

| Range | Use |
| --- | --- |
| Open device types | ODVA-defined profiles (for example 0x02 AC Drive, 0x07 General Purpose Discrete I/O, 0x0C Communications Adapter) |
| Vendor-specific device types | Ranges reserved for vendor-defined profiles (commonly cited as 100 to 199 and 200 to 299) |
| Reserved | Reserved by ODVA for future use |

Range boundaries vary by edition. [Unverified: exact vendor-specific range boundaries; confirm in the current specification]

### Common Device Profiles

| Device Type Code | Profile | Typical Application |
| --- | --- | --- |
| 0x00 | Generic Device | Devices without a specific profile (legacy) |
| 0x02 | AC Drive | Variable frequency drives |
| 0x03 | Motor Overload | Motor protection relays |
| 0x04 | Limit Switch | Position sensing |
| 0x05 | Inductive Proximity Switch | Proximity sensing |
| 0x06 | Photoelectric Sensor | Optical sensing |
| 0x07 | General Purpose Discrete I/O | Discrete I/O blocks |
| 0x09 | Resolver | Position feedback |
| 0x0C | Communications Adapter | Network adapters and gateways |
| 0x0E | Programmable Logic Controller | PLCs |
| 0x10 | Position Controller | Servo positioning |
| 0x13 | DC Drive | DC motor drives |
| 0x15 | Contactor | Motor switching |
| 0x16 | Motor Starter | Starters |
| 0x17 | Soft Starter | Soft start devices |
| 0x18 | Human-Machine Interface | Operator terminals |
| 0x1B | Pneumatic Valve | Valve manifolds |
| 0x22 | Encoder | Rotary and linear encoders |
| 0x23 | Safety Discrete I/O Device | CIP Safety I/O |
| 0x25 | CIP Motion Drive | Integrated motion drives |
| 0x2C | Managed Ethernet Switch | Network infrastructure |

Code assignments are reproduced from commonly cited lists and the ODVA library grows over time. Semiconductor and process families (mass flow controllers, vacuum pumps, RF generators) also have dedicated profiles. [Unverified: individual code-to-name mappings should be confirmed against the current ODVA device profile list]

### Anatomy of a Device Profile

```mermaid
flowchart TD
    P[Device Profile] --> O[Object Model]
    P --> A[Standard Assemblies]
    P --> B[Behavior / State Machines]
    P --> C[Configuration Parameters]
    P --> E[EDS Requirements]
    O --> O1[Required Objects]
    O --> O2[Optional Objects]
    O --> O3[Vendor-Specific Extensions]
    A --> A1[Input Assemblies]
    A --> A2[Output Assemblies]
    A --> A3[Configuration Assemblies]
    B --> B1[Control Supervisor State Machine]
    B --> B2[Fault Actions]
```

#### 1. Object Model

Every profile lists objects in three categories:

| Category | Meaning |
| --- | --- |
| Required | Must be implemented by every conforming device of this type |
| Optional | May be implemented; if implemented, must follow the object definition |
| Conditional | Required only when a stated condition holds |

Objects required by essentially all profiles:

| Class | Object |
| --- | --- |
| 0x01 | Identity |
| 0x02 | Message Router |
| 0x04 | Assembly (if I/O messaging is supported) |
| 0x06 | Connection Manager (if connected messaging is supported) |
| Network-specific | DeviceNet (0x03), or TCP/IP Interface (0xF5) and Ethernet Link (0xF6) for EtherNet/IP |

#### 2. Standard Assemblies

Profiles define assembly instance numbers and byte layouts so a generic scanner configuration works across vendors.

| Assembly Range | Use |
| --- | --- |
| Low instance numbers (for example 1 to 99) | Open, profile-defined assemblies |
| 100 to 199 (0x64 to 0xC7) | Vendor-specific assemblies |
| Higher ranges | Reserved or open extensions per the object definition |

Confirm instance ranges in the Assembly Object definition for the edition in use.

#### 3. Behavior

Behavior is normally expressed as state machines. For drives and starters, the **Control Supervisor Object** defines the run/stop and fault states.

#### 4. Configuration Parameters

Profiles define parameters (name, data type, units, default, range) exposed through profile-specific objects and optionally through the **Parameter Object** (class 0x0F) so that generic tools can enumerate them.

#### 5. Vendor Extensions

Vendors may add:

- Vendor-specific objects (class codes in the vendor-specific range)
- Vendor-specific attributes (attribute IDs in the vendor-specific range)
- Vendor-specific assemblies (instance numbers in the vendor-specific range)
- Vendor-specific services (service codes in the vendor-specific range)

Extensions must not alter the behavior of profile-defined elements.

### Profile Example 1: General Purpose Discrete I/O (0x07)

#### Object Set

| Class | Object | Need |
| --- | --- | --- |
| 0x01 | Identity | Required |
| 0x02 | Message Router | Required |
| 0x03 | DeviceNet (DeviceNet networks) | Required on DeviceNet |
| 0x04 | Assembly | Required |
| 0x05 | Connection | Required |
| 0x08 | Discrete Input Point | Required if device has inputs |
| 0x09 | Discrete Output Point | Required if device has outputs |
| 0x0F | Parameter | Optional |
| 0x1D | Discrete Input Group | Optional |
| 0x1E | Discrete Output Group | Optional |

#### Discrete Input Point Object (Class 0x08) Key Attributes

| Attr ID | Name | Type | Access |
| --- | --- | --- | --- |
| 3 | Value | BOOL | Get |
| 4 | Status | BOOL | Get |
| 5 | Direction / Input Mode | BOOL | Get/Set (optional) |
| 6 | Force Enable | BOOL | Get/Set (optional) |
| 7 | Force Value | BOOL | Get/Set (optional) |
| 8 | Fault Action / Idle Action | BOOL | Get/Set (optional) |
| 9 | Fault Value / Idle Value | BOOL | Get/Set (optional) |

Attribute numbering for point objects is cited from commonly documented layouts; instance attribute IDs vary by object and edition. [Unverified: exact attribute ID assignments]

#### Discrete Output Point Object (Class 0x09) Key Behaviors

- Attribute **Value** holds the commanded output state.
- **Fault Action** selects hold last state versus a defined fault value when the connection fails.
- **Idle Action** selects the behavior when the scanner sends the Idle (program mode) indication in the Run/Idle header.

#### Typical Assembly Layout

| Instance | Direction | Content |
| --- | --- | --- |
| 1 | Input (produced) | Bits for each input point |
| 2 | Output (consumed) | Bits for each output point |
| 100 to 199 | Vendor-specific | Additional status or diagnostics |

### Profile Example 2: AC Drive (0x02)

#### Object Set

| Class | Object | Need |
| --- | --- | --- |
| 0x01 | Identity | Required |
| 0x02 | Message Router | Required |
| 0x04 | Assembly | Required |
| 0x05 | Connection | Required |
| 0x28 | Motor Data | Required |
| 0x29 | Control Supervisor | Required |
| 0x2A | AC/DC Drive | Required |
| 0x0F | Parameter | Optional |
| 0x10 | Parameter Group | Optional |

#### Control Supervisor State Machine

```mermaid
stateDiagram-v2
    [*] --> Nonexistent
    Nonexistent --> Startup: Power on
    Startup --> NotReady: Initialization complete
    NotReady --> Ready: Ready to run
    Ready --> Enabled: Run command, drive enabled
    Enabled --> Stopping: Stop command
    Stopping --> Ready: Stop complete
    Enabled --> FaultStop: Fault detected
    Ready --> FaultStop: Fault detected
    FaultStop --> Faulted: Stop complete
    Faulted --> Ready: Fault Reset (rising edge)
```

The state names above reflect the general model (Nonexistent, Startup, Not Ready, Ready, Enabled, Stopping, Fault Stop, Faulted). Consult the Control Supervisor Object definition for the authoritative state list.

#### Basic Speed Control Assemblies

Two common assembly pairs are defined by ODVA for AC drives:

| Pair | Output (O→T) | Input (T→O) | Description |
| --- | --- | --- | --- |
| Basic Speed Control | 20 | 70 | Run forward, fault reset, and speed reference; returns running and faulted status plus actual speed |
| Extended Speed Control | 21 | 71 | Adds run reverse, net control, and net reference bits, and returns extended status |

Instance numbers 20/70 and 21/71 are the widely cited open drive assemblies. Verify against the drive profile edition.

**Output Assembly 20 layout (4 bytes):**

| Byte | Bit 7 | Bit 6 | Bit 5 | Bit 4 | Bit 3 | Bit 2 | Bit 1 | Bit 0 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 0 |  |  |  |  |  | Fault Reset |  | Run Forward |
| 1 | Reserved |  |  |  |  |  |  |  |
| 2 | Speed Reference (low byte, RPM) |  |  |  |  |  |  |  |
| 3 | Speed Reference (high byte, RPM) |  |  |  |  |  |  |  |

**Input Assembly 70 layout (4 bytes):**

| Byte | Bit 7 | Bit 6 | Bit 5 | Bit 4 | Bit 3 | Bit 2 | Bit 1 | Bit 0 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 0 |  |  |  |  |  | Running Forward |  | Faulted |
| 1 | Reserved |  |  |  |  |  |  |  |
| 2 | Actual Speed (low byte, RPM) |  |  |  |  |  |  |  |
| 3 | Actual Speed (high byte, RPM) |  |  |  |  |  |  |  |

Speed values are in RPM units scaled by the **SpeedScale** attribute of the AC/DC Drive Object. [Unverified: bit positions shown follow the commonly published Basic Speed Control layout and should be confirmed against the specification]

#### Key AC/DC Drive Object (Class 0x2A) Attributes

| Attr ID | Name | Type | Notes |
| --- | --- | --- | --- |
| 3 | At Reference | BOOL | Speed at reference |
| 4 | NetRef | BOOL | Reference source is the network |
| 6 | Drive Mode | USINT | Open loop or closed loop modes |
| 7 | Speed Actual | INT | Actual speed |
| 8 | Speed Reference | INT | Commanded speed |
| 9 | Current Actual | INT | Motor current |
| 15 | Power Actual | INT | Optional |
| 18 | Acceleration Time | UINT | Milliseconds |
| 19 | Deceleration Time | UINT | Milliseconds |
| 22 | Speed Scale | SINT | Scaling exponent |

Attribute IDs are illustrative of the commonly documented layout. [Unverified: verify each ID in the current object definition]

#### Control Supervisor (Class 0x29) Key Attributes

| Attr ID | Name | Type |
| --- | --- | --- |
| 3 | Run1 (Run Forward) | BOOL |
| 4 | Run2 (Run Reverse) | BOOL |
| 5 | NetCtrl | BOOL |
| 6 | State | USINT |
| 7 | Running1 | BOOL |
| 8 | Running2 | BOOL |
| 9 | Ready | BOOL |
| 10 | Faulted | BOOL |
| 11 | Warning | BOOL |
| 12 | FaultRst | BOOL |
| 13 | FaultCode | UINT |

### Profile Example 3: Communications Adapter (0x0C)

A communications adapter exposes the I/O of a rack or a subordinate network through CIP. The profile requires:

| Element | Requirement |
| --- | --- |
| Identity, Message Router, Connection Manager | Required |
| Assembly Object | Required (input and output assemblies map I/O data) |
| Network objects | TCP/IP Interface and Ethernet Link for EtherNet/IP; DeviceNet Object for DeviceNet |
| I/O connections | At least one exclusive-owner connection; Input Only and Listen Only optionally |
| Heartbeat assemblies | Required to support Input Only and Listen Only connections |

Modular adapters usually build the input and output assembly dynamically from the configured modules, so the assembly size depends on the installed configuration. The profile does not fix the layout; the EDS or the vendor documentation does. [Inference: layout is configuration dependent and cannot be assumed]

### Profile Example 4: CIP Safety Discrete I/O (0x23)

Safety profiles extend the standard model with the CIP Safety layer.

| Element | Description |
| --- | --- |
| Safety Supervisor Object | Manages the safety device state (Self-Testing, Idle, Executing, Abort, Critical Fault, Configuring) and the safety configuration ownership |
| Safety Validator Object | One instance per safety connection; performs CRC, time stamp, and sequence checks on safety data |
| Safety Discrete Input/Output Point Objects | Safety I/O points with dual-channel evaluation attributes |
| Standard assemblies | Carry safety data plus safety protocol overhead |
| Configuration identity | Safety Network Number (SNN) and configuration signature (CFUN or CRC based) used to validate safety configuration |

Safety behavior and certification are governed by CIP Safety and IEC 61508 related requirements, and by the device's safety manual. The profile alone does not confer a safety rating.

### Profile Example 5: CIP Motion Drive (0x25)

The CIP Motion Drive profile defines integrated motion drives that use **CIP Sync** (IEEE 1588 time synchronization) and the **Motion Axis Object**.

| Element | Description |
| --- | --- |
| Motion Axis Object | Axis configuration, control modes (position, velocity, torque), status and fault attributes |
| Cyclic connections | Controller-to-drive and drive-to-controller data with time stamps in implicit connections |
| Time base | Synchronized system time from a grandmaster clock |
| Feedback and drive objects | Encoder, motor, and power stage parameters as attributes |

The exact cyclic data structures are defined in the CIP Motion volume of the specification and are more elaborate than fixed assemblies. [Unverified: attribute-level details depend on the specification edition]

### Profiles and the EDS

An **Electronic Data Sheet (EDS)** describes a specific product in a machine-readable ASCII file. It refers to the profile through the Device Type (`ProdType`) and lists the concrete assemblies, connections, parameters, and capacities of that product.

| EDS Section | Relation to the Profile |
| --- | --- |
| `[Device]` | Declares `ProdType` (the device type code), `VendCode`, `ProdCode`, `MajRev`, `MinRev` |
| `[Assembly]` | Lists the assembly instances the product implements (profile-defined and vendor-specific) |
| `[Connection Manager]` | Lists supported I/O connections, sizes, triggers, and transport classes |
| `[Params]` | Lists configurable parameters, including those defined by the profile |
| `[Capacity]` | States connection and packet-rate limits |

Example `[Device]` section for a drive:

```plaintext
[Device]
    VendCode = 1234;
    VendName = "Example Vendor";
    ProdType = 2;
    ProdTypeStr = "AC Drive";
    ProdCode = 500;
    MajRev = 3;
    MinRev = 1;
    ProdName = "Example VFD 5.5kW";
    Catalog = "EX-VFD-055";
```

The sample values are illustrative placeholders. [Unverified: sample constants]

A generic tool that reads this EDS knows the product is an AC Drive, offers the standard speed control connections, and presents parameters even if it has no vendor-specific add-on.

### Conformance and Certification

| Step | Description |
| --- | --- |
| Vendor ID | Obtained from ODVA |
| Profile selection | Choose the profile that matches the product; use a vendor-specific profile only when no open profile fits |
| Implementation | Implement required objects, attributes, services, and behaviors |
| EDS creation | Author and validate an EDS matching the implementation |
| Conformance test | Run the ODVA conformance test software and, for network-specific requirements, test at an ODVA-authorized test service provider |
| Declaration | Products that pass may carry the network conformance mark (for example, EtherNet/IP or DeviceNet) |

Conformance testing verifies protocol compliance and profile behavior. It does not guarantee application-level performance or safety performance.

### Practical Examples

#### Example 1: Identify the Profile of an Unknown Device

```python
from pycomm3 import CIPDriver, Services
import struct

with CIPDriver("192.168.1.10") as drv:
    r = drv.generic_message(service=Services.get_attributes_all,
                            class_code=0x01, instance=1, connected=False)
    if r:
        data = r.value
        vendor, dev_type, prod_code = struct.unpack("<HHH", data[0:6])
        major, minor = data[6], data[7]
        name_len = data[14]
        name = data[15:15 + name_len].decode("ascii", errors="replace")
        print(f"Vendor={vendor} DeviceType=0x{dev_type:02X} "
              f"ProductCode={prod_code} Rev={major}.{minor} Name={name}")
```

The parsing offsets assume the standard Identity Object Get_Attributes_All layout (Vendor ID, Device Type, Product Code, Revision, Status, Serial Number, Product Name). Library return types vary by version; adapt as needed.

#### Example 2: Enumerate the Objects a Device Implements

Read Message Router attribute 1 (Object List) to see which classes exist, which indicates which profile objects are present.

```python
r = drv.generic_message(service=Services.get_attribute_single,
                        class_code=0x02, instance=1, attribute=1,
                        connected=False)
if r:
    raw = r.value
    count = int.from_bytes(raw[0:2], "little")
    classes = [int.from_bytes(raw[2 + 2*i: 4 + 2*i], "little") for i in range(count)]
    print([hex(c) for c in classes])
```

The Object List attribute is optional; devices that do not implement it return status 0x14.

#### Example 3: Controlling an AC Drive with Assembly 20/70 (Conceptual Forward_Open Path)

The connection path for an exclusive-owner connection to a drive using the Basic Speed Control assemblies:

```plaintext
20 04       Class 0x04 (Assembly)
24 01       Instance 1 (configuration assembly, often unused or vendor-defined)
2C 14       Connection point 20 (0x14): consumed / output assembly
2C 46       Connection point 70 (0x46): produced / input assembly
```

The output data sent each RPI to run forward at 1200 RPM (assuming SpeedScale 0):

```plaintext
01 00 B0 04      Byte0 = 0x01 (Run Forward), Byte1 = 0x00, Speed Reference = 0x04B0 = 1200
```

The drive returns, when running normally at speed:

```plaintext
01 00 B0 04      Byte0 bit for Running Forward set, Actual Speed = 1200 RPM
```

Bit meanings and scaling must be verified against the drive's EDS and manual, because the drive may require NetCtrl and NetRef enabling (through configuration or the extended assemblies) before it honors network commands.

#### Example 4: Reading Control Supervisor State

Request: Get_Attribute_Single on class 0x29, instance 1, attribute 6 (State).

| Field | Bytes |
| --- | --- |
| Service | `0E` |
| Path Size | `03` |
| Path | `20 29 24 01 30 06` |

The response returns a USINT state value. Interpret it using the Control Supervisor state table (for example, 3 = Ready, 4 = Enabled, 7 = Fault Stop, 5 = Stopping is an illustrative mapping). [Unverified: numeric state values should be confirmed in the specification]

### Selecting and Using a Profile

```mermaid
flowchart TD
    A[Define device function] --> B{Open ODVA profile fits?}
    B -- Yes --> C[Adopt profile: required objects, assemblies, behavior]
    B -- No --> D{Close match with extensions?}
    D -- Yes --> E[Use nearest profile plus vendor-specific objects/attributes]
    D -- No --> F[Define vendor-specific device type and profile]
    C --> G[Implement and author EDS]
    E --> G
    F --> G
    G --> H[Run ODVA conformance test]
    H --> I[Publish EDS and documentation]
```

**Key Points**

- Prefer an open profile whenever one exists, because it maximizes interoperability and tool support.
- Use vendor-specific extensions in the reserved ranges rather than changing profile-defined elements.
- Keep the Identity Object Device Type consistent with the profile actually implemented.
- Document every vendor-specific assembly, parameter, and object in the EDS and product manual.

### Design and Integration Guidelines

**Key Points**

- Verify the Device Type in the Identity Object before applying a profile-specific configuration.
- Read the EDS for the exact assemblies and sizes, because profile-defined assembly sizes can be extended by vendors.
- Confirm Fault Action and Idle Action attributes for every output device so that connection loss leads to a safe defined state.
- Enable electronic keying that matches the site policy so a replacement device with a different profile or revision is caught at connection time.
- When replacing a device with another vendor's product of the same profile, compare vendor-specific parameters and assemblies, since only the profile-defined portion is guaranteed identical.
- For drives, confirm control source selection (network versus local terminals) and reference source parameters; a conforming device may still ignore network commands until enabled.
- Keep profile-defined data in the standard assemblies and place vendor extras in separate vendor-specific assemblies so generic scanners still work.

### Troubleshooting

| Symptom | Probable Causes | Actions |
| --- | --- | --- |
| Forward_Open rejected with 0x0115 | Device Type in key does not match the target | Compare key device type against Identity attribute 2 |
| Forward_Open rejected with 0x0117 | Assembly instance not implemented or wrong direction | Check EDS and profile assembly numbers |
| I/O connection up but device ignores commands | Control source not set to network, NetCtrl or NetRef not enabled | Set drive parameters; use the extended assemblies |
| Data bits shifted or misaligned | Different assembly layout than assumed, or vendor extension | Use the EDS layout, not the generic profile layout |
| Generic tool cannot show parameters | EDS missing or Parameter Object not implemented | Install the correct EDS; read the Parameter Object if present |
| Class or attribute not found (0x05, 0x14) | Optional object or attribute not implemented | Treat optional elements as absent; consult the profile's optional list |
| Replacement device behaves differently | Vendor-specific behaviors beyond the profile | Review vendor manual and configuration differences |

### Summary Comparison

| Aspect | Open (ODVA) Profile | Vendor-Specific Profile |
| --- | --- | --- |
| Device type code | ODVA-assigned | Vendor range |
| Interoperability | High across vendors | Limited to the vendor ecosystem |
| Tool support | Generic tools and EDS | Vendor tools or custom EDS |
| Definition owner | ODVA | The vendor |
| Conformance testing | Profile-specific tests | Protocol conformance; profile behavior defined by the vendor |

### Conclusion

CIP device profiles standardize what a device of a given type must expose: required objects, attribute and service support, standard I/O assemblies, behavior state machines, and configuration parameters. Identified through the Device Type in the Identity Object and described concretely by the product's EDS, profiles let controllers, engineering tools, and integrators treat devices such as discrete I/O blocks, AC drives, adapters, safety I/O, and motion drives uniformly across EtherNet/IP, DeviceNet, ControlNet, and CompoNet. Vendors extend profiles through reserved vendor-specific ranges without breaking interoperability, and conformance testing verifies protocol-level compliance. Effective use of profiles requires reading both the profile definition and the specific EDS, verifying keying and control-source settings, and treating vendor extensions as separate from the guaranteed common behavior.

**Related Topics**

- Identity Object, electronic keying, and Forward_Open validation
- Assembly Object design and heartbeat assemblies
- Control Supervisor, AC/DC Drive, and Motor Data objects
- EDS authoring and the ODVA EDS specification
- Parameter Object and Parameter Group Object
- CIP Safety profiles, Safety Supervisor, and Safety Validator
- CIP Motion, Motion Axis Object, and CIP Sync time synchronization
- ODVA conformance testing and certification process
- Vendor ID registration and vendor-specific object design