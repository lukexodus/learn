## PROFINET IO Device Model


### Overview

The PROFINET IO device model describes how an **IO-Device** presents its structure and data to an **IO-Controller** and to engineering tools. It is a hierarchical, object-oriented abstraction that maps physical or logical parts of a device (interface, ports, I/O modules, channels) to addressable objects. The model is defined in IEC 61158 and IEC 61784-2 (CPF 3) and maintained by PROFIBUS & PROFINET International (PI). It is inherited conceptually from the PROFIBUS modular slave model but extends it with a second addressing level (subslots), profile-specific views (APIs), and standardised record data.

**Key Points**

- Every IO-Device is a tree: **Device → API → Slot → Subslot**.
- **Slots** hold **modules**; **subslots** hold **submodules**. Slots/modules are the coarse structure; subslots/submodules carry the actual IO data and functionality.
- Every object is identified by an **Ident Number** (type) and a **number** (position). The type identity comes from the GSDML file; the position comes from the configuration.
- The **Device Access Point (DAP)** is a mandatory module at slot 0 that represents the device itself and its network interface.
- Cyclic IO data, diagnostics, alarms, and record data are all addressed using the same tuple: **API, Slot, Subslot** (plus **Index** for records).

### Object Hierarchy

```mermaid
flowchart TD
    D[IO-Device] --> API0[API 0 - default]
    D --> APIn[API n - profile specific]
    API0 --> S0[Slot 0: DAP module]
    API0 --> S1[Slot 1: Module]
    API0 --> S2[Slot 2: Module]
    S0 --> SS01[Subslot 0x0001: DAP submodule]
    S0 --> SS0I[Subslot 0x8000: Interface submodule]
    S0 --> SS0P1[Subslot 0x8001: Port 1 submodule]
    S0 --> SS0P2[Subslot 0x8002: Port 2 submodule]
    S1 --> SS11[Subslot 0x0001: Submodule, inputs]
    S1 --> SS12[Subslot 0x0002: Submodule, outputs]
    S2 --> SS21[Subslot 0x0001: Submodule, input and output]
```

### Core Terms

| Term | Definition |
| --- | --- |
| **Device** | The complete IO-Device, identified by Vendor ID and Device ID, and by its NameOfStation on the network |
| **API (Application Process Identifier)** | A 32-bit identifier that partitions the device into independent application views. API 0 is the default for standard IO. Profiles such as PROFIdrive or PROFIsafe-related features may use other API values |
| **Slot** | A logical or physical position in the device that can be plugged with a module. Addressed by a 16-bit slot number |
| **Module** | The object plugged into a slot. It groups one or more submodules and is identified by a **Module Ident Number** (32-bit) |
| **Subslot** | A position within a slot that can be plugged with a submodule. Addressed by a 16-bit subslot number |
| **Submodule** | The smallest addressable unit. It has a **Submodule Ident Number** (32-bit) and carries the IO data, parameters, diagnostics, and alarms |
| **Channel** | An individual signal or measurement point inside a submodule, used in channel diagnosis |
| **IOCS / IOPS** | Consumer and provider status bytes attached to each submodule's data, described below |

### Slots and Modules

A **slot** is a position; a **module** is what occupies it. This separation supports both modular devices (a backplane with exchangeable I/O cards) and compact devices (fixed, non-removable functions modelled as permanently plugged modules).

**Types of devices by structure**

- **Compact device:** fixed configuration; all modules are permanently plugged and cannot be changed.
- **Modular device:** slots can be plugged, pulled, or exchanged at runtime; the configuration in the controller must match the actual plugged modules.

**Slot 0 and the DAP**

- Slot 0 always holds the **DAP (Device Access Point)** module.
- The DAP submodule at subslot `0x0001` represents the device and carries device-level data such as I&M records.
- A DAP may offer several variants in the GSDML (for example different firmware levels or communication capabilities), each with its own Module Ident Number.

**Slot numbering**

- Slot numbers 1 and higher are typically used for user modules; the exact range and any gaps are defined by the device and its GSDML file (`PhysicalSlots`, `UseableModules`).
- A slot can restrict which modules may be plugged into it through allowed and fixed module lists in the GSDML.

### Subslots and Submodules

A **subslot** is a position inside a slot, and a **submodule** is the object plugged into it. The submodule is where functionality lives.

**Why two levels?**

- A single physical module often contains several functional units. Examples: an 8-channel digital input card with separate input and diagnostic submodules, a combined analog input/output card, or a drive module offering a telegram plus a parameter-access submodule.
- Independent submodules can have **independent data directions, lengths, update behaviour, and diagnostics**.
- Submodules can be individually reported as present, missing, wrong, or faulty.

**Submodule types (by data direction)**

| Type | Provides |
| --- | --- |
| **No IO** | No cyclic data (for example DAP, interface, or port submodules) |
| **Input** | Data from device to controller |
| **Output** | Data from controller to device |
| **Input and Output** | Both directions in one submodule |

**Subslot number ranges (by convention of the standard)**

| Range | Use |
| --- | --- |
| `0x0001` to `0x7FFF` | User submodules (application IO) |
| `0x8000` | Interface submodule (device network interface) |
| `0x8001`, `0x8002`, ... | Port submodules (physical Ethernet ports) |
| `0x9000` and above | Reserved for further defined objects [Unverified] exact reserved ranges vary with specification version |

### Addressing: The API/Slot/Subslot/Index Tuple

Everything in the device is reached through a compact address.

| Address element | Width | Purpose |
| --- | --- | --- |
| API | 32 bit | Selects the application view |
| Slot number | 16 bit | Selects the module position |
| Subslot number | 16 bit | Selects the submodule position |
| Index | 16 bit | Selects a data record within the submodule (acyclic access) |

**Example: addressing an item**

```plaintext
API 0, Slot 3, Subslot 1, Index 0xAFF0  -> I&M0 record read (identification data)
API 0, Slot 0, Subslot 0x8001, Index 0x8029 -> Port 1 data (see below) [Unverified]
```

**Index ranges (summary)**

| Index range | Use |
| --- | --- |
| `0x0000` to `0x7FFF` | Manufacturer-specific record data |
| `0x8000` to `0xBFFF` | Standardised records (subslot, slot, API, or device-specific scope) |
| `0xC000` to `0xFFFF` | Profile-specific records |
| `0xAFF0` to `0xAFF3` | I&M0 to I&M3 records (standardised identification and maintenance) |
| `0xE000` to `0xE00F` etc. | Diagnosis and other interface-related records [Unverified] check the specification table for exact values |

### Identification: Ident Numbers and GSDML

Each type of module and submodule is identified by a **32-bit Ident Number**. These values are defined by the manufacturer and published in the **GSDML** device description file.

**Ident Number matching**

- During connection establishment, the controller sends the **expected configuration** (for every slot and subslot: Module Ident Number and Submodule Ident Number, plus data lengths).
- The device compares the **expected** configuration with its **real** configuration.
- Each submodule ends in one of these states:

| State | Meaning |
| --- | --- |
| **OK** | Expected and real match |
| **Substitute** | A compatible submodule is present; a substitute value or mode is used |
| **Wrong** | A submodule is plugged, but of a different type than expected |
| **No submodule** | Nothing is plugged at the expected position |

The **Module Diff Block** in the Connect response reports these differences to the controller.

**GSDML excerpt (abridged)**

```xml
<DeviceAccessPointItem ID="DAP1" PhysicalSlots="0..4"
    ModuleIdentNumber="0x00000010" MinDeviceInterval="32"
    DNS_CompatibleName="example-io" FixedInSlots="0">
  <UseableModules>
    <ModuleItemRef ModuleItemTarget="DI8" AllowedInSlots="1..4"/>
    <ModuleItemRef ModuleItemTarget="AI4" AllowedInSlots="1..4"/>
  </UseableModules>
</DeviceAccessPointItem>

<ModuleItem ID="DI8">
  <ModuleInfo><Name TextId="T_DI8"/></ModuleInfo>
  <VirtualSubmoduleList>
    <VirtualSubmoduleItem ID="DI8_Sub" SubmoduleIdentNumber="0x00000101">
      <IOData>
        <Input><DataItem DataType="Unsigned8"/></Input>
      </IOData>
    </VirtualSubmoduleItem>
  </VirtualSubmoduleList>
</ModuleItem>
```

**Key GSDML concepts**

- **DeviceAccessPointItem:** the DAP variants of the device.
- **ModuleItem:** a pluggable module type; contains `VirtualSubmoduleList` (submodules that are always present as part of the module) and, for some devices, `SystemDefinedSubmoduleList`.
- **UseableModules / ModuleItemRef:** which modules may be plugged into which slots (`AllowedInSlots`, `FixedInSlots`).
- **SubmoduleItem:** submodules that can be selected independently and plugged into subslots (used by devices with pluggable submodules).
- **IOData:** direction, data types, and lengths of the cyclic data.

### Cyclic Data Layout: IOCS and IOPS

Each submodule's data in an IO frame consists of the **user data** plus **status bytes**.

| Element | Direction and meaning |
| --- | --- |
| **IO Data Object** | The actual process data of the submodule |
| **IOPS (IO Provider Status)** | Sent by the provider of the data; indicates whether the provider's data is valid (GOOD/BAD) and whether the submodule is present and operating |
| **IOCS (IO Consumer Status)** | Sent by the consumer of the data; tells the provider whether the consumer could process the data (GOOD/BAD) |

For a submodule with input data:

- The device sends the **input data** together with its **IOPS**.
- The controller sends the **IOCS** for that input data in its output frame.

For a submodule with output data the roles are reversed.

For submodules with **no IO data**, IOPS and IOCS are still transmitted so that both sides know the submodule's status.

**Frame layout (conceptual)**

```plaintext
IO CR data area (device -> controller):
[ Input data slot1/sub1 ][ IOPS s1/ss1 ][ Input data slot2/sub1 ][ IOPS s2/ss1 ]
[ IOCS for outputs of slot1/sub2 ] ...
```

The exact position (offset) of each item is fixed at connection setup through the **IO Data Object** and **IOCS** descriptors in the Connect request, so no addressing overhead exists in the cyclic frames.

**Example: data lengths**

Suppose slot 1 has one input submodule of 2 bytes, and slot 2 has one output submodule of 4 bytes. In the device-to-controller frame the payload contains the 2 input bytes with their 1-byte IOPS, plus the IOCS byte for the output submodule of slot 2:

$$L_{in} = 2 + 1 + 1 = 4\ \text{bytes}$$

In the controller-to-device frame: the 4 output bytes with 1-byte IOPS, plus the IOCS byte for the input data:

$$L_{out} = 4 + 1 + 1 = 6\ \text{bytes}$$

[Inference] Ethernet minimum-payload padding and the RT header (frame ID, cycle counter, data status, transfer status) add further bytes, so the on-wire frame is larger than these figures.

### Connection Establishment and the Device Model

```mermaid
sequenceDiagram
    participant C as IO-Controller
    participant D as IO-Device
    C->>D: Connect Request (ARBlock, IOCRBlockReq, ExpectedSubmoduleBlockReq, AlarmCRBlockReq)
    D->>D: Compare expected vs real configuration
    D-->>C: Connect Response (ModuleDiffBlock if differences exist)
    C->>D: Write Record (parameters per submodule)
    C->>D: Control Request (Parameter End)
    D-->>C: Control Response
    D->>C: Control Request (Application Ready)
    C-->>D: Control Response
    Note over C,D: Cyclic exchange starts, IOPS/IOCS become valid
```

**Expected vs Real**

- The **ExpectedSubmoduleBlockReq** carries the controller's engineered structure: for each API, slot, and subslot the expected Module and Submodule Ident Numbers and data descriptions.
- The device checks each entry against the **real** structure. Mismatches lead to entries in the **ModuleDiffBlock**.
- The controller then decides, per its configuration and the device's capabilities, whether to accept substitutes, raise a diagnosis, or fail the connection.

### Plugging and Pulling: Runtime Changes

In modular devices, modules can be inserted or removed while the AR is active (hot swap), if the device supports it.

| Event | Alarm | Effect |
| --- | --- | --- |
| **Plug** | Plug Alarm | Device tells controller that a submodule appeared; controller re-parameterises it |
| **Pull** | Pull Alarm | Submodule removed; IOPS for its data turns BAD; controller flags a fault |
| **Plug Wrong Submodule** | Plug Wrong Submodule Alarm | A submodule of a different type was plugged |
| **Return of Submodule** | Return of Submodule Alarm | Submodule recovered after being pulled or faulted |

After a plug, the controller runs a **parameterisation sequence** (writes parameter records, then signals Parameter End) for that submodule, and the device answers with Application Ready before data becomes valid.

### Diagnosis in the Device Model

Diagnosis attaches to the object where the fault occurs.

| Level | Example |
| --- | --- |
| **Channel diagnosis** | A specific input channel reports wire break or short circuit (channel number, error type, direction, data type) |
| **Extended channel diagnosis** | Adds manufacturer or profile-specific detail |
| **Submodule diagnosis** | Overall state of a submodule (for example maintenance required) |
| **Qualified channel diagnosis** | Adds severity qualifiers, such as fault, maintenance required, maintenance demanded, advisory [Unverified] exact severity naming varies between specification editions |

**Diagnosis alarm flow**

1. Device detects an error condition on a channel.
2. Device raises a **Diagnosis Alarm** through the Alarm CR, identifying API, slot, subslot, and the alarm type (appears, disappears, or disappears-and-other-remain).
3. Controller acknowledges the alarm.
4. Controller may read the details through a **Read Record** on the appropriate diagnosis index.

The same address tuple is used in the alarm notification, so the controller can find the exact submodule and channel.

### Interface and Port Submodules

Network-related information is modelled with submodules in slot 0:

| Subslot | Content |
| --- | --- |
| `0x8000` | **Interface submodule** (DAP interface): MAC address, IP parameters, Ethernet interface identification, synchronisation and topology-related data |
| `0x8001`, `0x8002`, ... | **Port submodules**: per-port data such as link state, speed and duplex, peer information from LLDP, and media type |

This is why an IO-Device with an integrated two-port switch shows at least three submodules in its DAP: the DAP submodule, the interface submodule, and two port submodules.

**Example: DAP layout of a two-port device**

```plaintext
API 0, Slot 0
  Subslot 0x0001 : DAP submodule (device)
  Subslot 0x8000 : Interface submodule
  Subslot 0x8001 : Port 1 submodule
  Subslot 0x8002 : Port 2 submodule
```

### Multiple APIs

An **API** allows a profile to define its own view of the device, with its own slot and subslot semantics, independent of the standard IO view in API 0.

- **API 0** is the default, used for generic IO modules described in the GSDML.
- Profile-defined APIs (for example a drive profile, or another application profile) contain profile-specific slots and subslots and are addressed using the profile's API number.
- A device may expose several APIs at once, and a connection can include IO CRs and modules in more than one API.

[Unverified] The specific API numbers assigned to individual profiles should be taken from the relevant PI profile specification.

### Identification and Maintenance (I&M)

I&M provides standardised identification records, attached to device objects.

| Record | Content |
| --- | --- |
| **I&M0** | Vendor ID, order ID, serial number, hardware and software revision, supported I&M records (read-only) |
| **I&M1** | Tag function and tag location (read/write, human-assigned) |
| **I&M2** | Installation date |
| **I&M3** | Additional descriptor |
| **I&M4** | Signature (used for functional safety, for example with PROFIsafe) |
| **I&M5 to I&M15** | Reserved or further defined (I&M5 for annotation of communication capabilities in newer editions) [Unverified] |

I&M0 is mandatory for every IO-Device (typically at the DAP); other records are optional or profile-dependent. I&M data can be read by any authorised engineering tool without knowing the device's application configuration.

### Worked Example: Modular I/O Station

**Physical device:** an IO-Device with a two-port bus coupler and three plugged I/O cards:

| Slot | Card | Function |
| --- | --- | --- |
| 0 | Bus coupler | DAP with two ports |
| 1 | 8-channel digital input | 1 byte input data |
| 2 | 8-channel digital output | 1 byte output data |
| 3 | 4-channel analog input | 8 bytes input data (4 channels of 16 bit) |

**Device model**

```plaintext
API 0
 Slot 0 (DAP, Module Ident 0x00000010)
   Subslot 0x0001  DAP submodule
   Subslot 0x8000  Interface submodule
   Subslot 0x8001  Port 1
   Subslot 0x8002  Port 2
 Slot 1 (DI8, Module Ident 0x00000101)
   Subslot 0x0001  Input submodule, 1 byte
 Slot 2 (DO8, Module Ident 0x00000102)
   Subslot 0x0001  Output submodule, 1 byte
 Slot 3 (AI4, Module Ident 0x00000103)
   Subslot 0x0001  Input submodule, 8 bytes
```

**Cyclic input area layout (device to controller)**

Each input submodule contributes its data plus its IOPS, and each output submodule contributes an IOCS for the controller's output data:

| Item | Bytes |
| --- | --- |
| Slot 1 input data | 1 |
| Slot 1 IOPS | 1 |
| Slot 3 input data | 8 |
| Slot 3 IOPS | 1 |
| Slot 2 IOCS (for outputs) | 1 |
| DAP and port submodules (IOPS for each of 4 submodules, as they have no data) | 4 |
| Total (approximate, order per configuration) | 16 |

**Pseudo-code: locating a submodule's data in the frame**

```python
# Conceptual illustration only. Real offsets come from the Connect request/response.
layout = [
    ("s1_ss1_data", 1), ("s1_ss1_iops", 1),
    ("s3_ss1_data", 8), ("s3_ss1_iops", 1),
    ("s2_ss1_iocs", 1),
]
offset = 0
offsets = {}
for name, length in layout:
    offsets[name] = offset
    offset += length
print(offsets, "total:", offset)
```

**Output**

```plaintext
{'s1_ss1_data': 0, 's1_ss1_iops': 1, 's3_ss1_data': 2, 's3_ss1_iops': 10, 's2_ss1_iocs': 11} total: 12
```

**Note:** the count of 16 above includes the four IOPS bytes for the data-less DAP, interface, and port submodules, while the pseudo-code total of 12 covers only the three application submodules and the slot 2 IOCS. The exact frame composition is negotiated per configuration and may vary.

### Common Pitfalls

- **Ident Number mismatch:** the GSDML version or module selection in the engineering tool does not match the device, producing *Wrong* submodule states in the Module Diff Block.
- **Slot gaps not configured:** the engineered slot numbers do not match the physical numbering, leaving expected submodules reported as *No submodule*.
- **Ignoring IOPS/IOCS:** application logic reads input data without checking IOPS, treating invalid data from a pulled or faulted submodule as valid.
- **Wrong assumptions about DAP variants:** selecting a DAP variant that does not match the device firmware or capabilities.
- **Confusing module and submodule numbering:** slot numbers address modules and subslot numbers address submodules; diagnostics and record access need both.
- **Hot-plug without parameterisation handling:** a re-plugged submodule remains unusable until the parameter sequence completes.
- **Assuming API 0 for profile data:** profile-specific data may reside in a different API.

**Behaviour may vary** by device implementation, specification edition, and engineering tool; consult the device's GSDML file and documentation.

### Conclusion

The PROFINET IO device model organises a device as a tree of APIs, slots, subslots, modules, and submodules, each identified by an Ident Number in the GSDML and by a position number at runtime. Slot 0 with its DAP, interface, and port submodules represents the device and its network connection, while user slots carry the IO submodules whose data, IOPS/IOCS status, diagnostics, alarms, and records are addressed by the API/slot/subslot/index tuple. The expected-versus-real comparison during connection establishment, together with plug and pull alarms, gives PROFINET a precise and uniform mechanism for handling modular, configurable field devices.

**Related Topics**

- GSDML structure and module/submodule definitions
- PROFINET connection establishment: AR, IO CR, and Alarm CR
- IOPS and IOCS handling in controller programs
- PROFINET alarms and channel diagnosis
- I&M records and asset management
- Record data access: Read/Write services and index ranges
- Shared Device and I-Device models
- Profile-specific APIs (PROFIdrive, PROFIsafe)
- Hot-swap and modular station design