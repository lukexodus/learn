## Hardware Configuration and Device Addressing


### Overview

**Hardware configuration** is the process of describing the physical automation system (CPU, power supplies, I/O modules, communication modules, distributed I/O stations, HMIs, and drives) in the engineering software. **Device addressing** is the set of identifiers that lets the controller, the engineering tool, and the other devices find and talk to each hardware element.

In **TIA Portal** (Siemens' engineering framework for STEP 7, WinCC, and related tools), both tasks are done in the **Devices and networks** editor. Its device view shows racks, slots, and modules, and its network view shows how devices are connected. Several address types exist side by side, and each answers a different question:

| Address type | Question it answers | Example |
| --- | --- | --- |
| Slot / rack position | Where is the module physically? | Rack 0, slot 3 |
| I/O (logical) address | Where does the program read or write the module's data? | `%I0.0`, `%IW64`, `%QW64` |
| Hardware identifier (HW ID) | How do instructions and diagnostics refer to a module or interface? | System constant `Local~PROFINET_interface_1` |
| MAC address | Which network interface is this? | `28-63-36-xx-xx-xx` (unique, factory-set) |
| IP address | Where is the device on the IP network? | `192.168.10.11` |
| PROFINET device name | Which IO device is this to the IO controller? | `et200sp-station1` |
| PROFINET device number | Which station number does this IO device have in its IO system? | `1` |
| PROFIBUS address | Which node is this on the PROFIBUS line? | `5` |
| PROFIsafe F-address | Which safety module is this to the F-CPU? | F-destination address `1042` |

PROFINET is Siemens' industrial Ethernet standard for real-time I/O communication between an **IO controller** (typically the PLC) and **IO devices** (remote I/O, drives, and similar field devices). Features, parameter names, and defaults vary by device type, firmware version, and TIA Portal version.

### Hardware Configuration Concepts

#### Preset (Offline) Versus Actual Configuration

- The **preset configuration** is what the engineer configures offline in the project.
- The **actual configuration** is what is physically installed.
- At CPU startup (and during IO device connection), the controller compares the two. If a module differs in type, article number, or compatibility, the module is reported as faulty or missing, and depending on the startup settings the CPU may refuse to start.
- Use **Online > Hardware detection** (or **Upload device as new station**) to read the actual configuration from connected hardware.

#### Hardware Configuration Workflow

```mermaid
flowchart TD
    A["Add device from hardware catalog"] --> B["Select article number and firmware version"]
    B --> C["Insert modules into slots (device view)"]
    C --> D["Set module parameters"]
    D --> E["Review I/O start addresses"]
    E --> F["Configure networks and IO devices (network view)"]
    F --> G["Set IP addresses, PROFINET names, device numbers"]
    G --> H["Compile hardware"]
    H --> I{"Errors?"}
    I -->|"Yes"| C
    I -->|"No"| J["Assign names and IPs online"]
    J --> K["Download hardware configuration to CPU"]
    K --> L["Verify diagnostics and LEDs"]
```

#### Device View, Rack, and Slots

The device view shows a rack with numbered slots. Modules from the **Hardware catalog** (a task card) are dragged into slots, and the **Device overview** table lists each module with its slot and addresses. Slot numbering depends on the device family:

| Family | Typical slot layout |
| --- | --- |
| S7-1500 central rack | Slot 0: system power supply (PS). Slot 1: CPU. Slots 2 to 31: I/O, technology, and communication modules (up to 32 modules in the rack). |
| S7-1200 | Communication modules to the left of the CPU use slots 101 to 103. The CPU is in slot 1, signal modules follow to the right, and the signal board (SB) is configured in the CPU's front slot. [Unverified: confirm slot numbers in the device overview for your CPU and version.] |
| ET 200SP station | Interface module (IM) first, then I/O modules on BaseUnits, and a closing server module. |
| ET 200MP station | Interface module first, followed by S7-1500 I/O modules. |

The module's **article number and firmware or version** must match the physical module, because the controller compares them during startup.

#### Module Parameters (Typical Examples)

| Module type | Typical parameters |
| --- | --- |
| Digital input | Input delay (filter), diagnostics, hardware interrupts on edge |
| Digital output | Substitute values or hold-last-value on CPU STOP, diagnostics (short circuit, supply fault) |
| Analog input | Measurement type (voltage, current, RTD, thermocouple), measuring range, smoothing, wire-break diagnostics, limit values |
| Analog output | Output type and range, behavior on CPU STOP |
| Counter / technology | Counting mode, signal type, filter frequency, reference values |
| CPU | Cycle and communication load, startup behavior, system and clock memory bytes, protection levels, web server |

Parameter options vary by module type and firmware.

### I/O (Logical) Addressing

#### Address Notation

TIA Portal uses absolute address notation for the process image of inputs and outputs:

| Notation | Meaning | Example |
| --- | --- | --- |
| `%I<byte>.<bit>` | Input bit | `%I0.0` |
| `%Q<byte>.<bit>` | Output bit | `%Q0.1` |
| `%IB<byte>` | Input byte | `%IB0` |
| `%IW<byte>` | Input word (2 bytes) | `%IW64` |
| `%ID<byte>` | Input double word (4 bytes) | `%ID100` |
| `%QW<byte>` | Output word | `%QW64` |
| `%M<byte>.<bit>` | Bit memory (not I/O, but part of the same address space notation) | `%M10.0` |

Words and double words are addressed by the number of their first byte, so consecutive analog channels are two bytes apart (`%IW64`, `%IW66`, `%IW68`).

#### Start and End Addresses

In the module's **Properties > General > I/O addresses** (names may vary slightly per module), the engineer sets:

- **Start address**: the first byte of the module's input or output area.
- **End address**: calculated automatically from the module's size.
- **Organization block**: which OB updates the module's process image partition.
- **Process image**: automatic update (OB1) or a specific partition.

#### Address Size Calculations

For a digital module with $N_{channels}$ channels:

$$n_{bytes} = \left\lceil \frac{N_{channels}}{8} \right\rceil$$

For an analog module (one 16-bit word per channel):

$$n_{bytes} = 2 \times N_{channels}$$

The end address and the address of analog channel $i$ (counting from 0) are:

$$A_{end} = A_{start} + n_{bytes} - 1$$



$$A_{ch,i} = A_{start} + 2i$$

**Example**

- A 16-channel digital input module with start address 0 occupies $\lceil 16/8 \rceil = 2$ bytes, so $A_{end} = 0 + 2 - 1 = 1$. Its addresses are `%I0.0` to `%I1.7`.
- An 8-channel analog input module with start address 64 occupies $2 \times 8 = 16$ bytes, so $A_{end} = 64 + 16 - 1 = 79$. Channel 3 is at $A_{ch,3} = 64 + 2 \times 3 = 70$, so the tag address is `%IW70`.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 330" width="860" height="330" role="img" aria-label="S7-1500 central rack slot and address layout">
<title>(svg_diagram) S7-1500 Central Rack Slots and I/O Addresses</title>
<rect width="860" height="330" fill="#ffffff" />
<text x="430" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111111">(svg_diagram) S7-1500 Central Rack Slots and I/O Addresses</text>
<rect x="30" y="70" width="125" height="150" rx="6" fill="#eceff1" stroke="#546e7a" stroke-width="2" />
<text x="92" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Slot 0</text>
<text x="92" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">System PS</text>
<text x="92" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">24 V DC</text>
<rect x="165" y="70" width="125" height="150" rx="6" fill="#fff4d6" stroke="#b58900" stroke-width="2" />
<text x="227" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Slot 1</text>
<text x="227" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">CPU</text>
<text x="227" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">PROFINET X1</text>
<text x="227" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">HW ID assigned</text>
<rect x="300" y="70" width="125" height="150" rx="6" fill="#e3f1fb" stroke="#1f6fb2" stroke-width="2" />
<text x="362" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Slot 2</text>
<text x="362" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">DI 16x24VDC</text>
<text x="362" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">2 bytes</text>
<text x="362" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">%I0.0 - %I1.7</text>
<rect x="435" y="70" width="125" height="150" rx="6" fill="#e6f6e6" stroke="#2e7d32" stroke-width="2" />
<text x="497" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Slot 3</text>
<text x="497" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">DQ 16x24VDC</text>
<text x="497" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">2 bytes</text>
<text x="497" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">%Q0.0 - %Q1.7</text>
<rect x="570" y="70" width="125" height="150" rx="6" fill="#f3e5f5" stroke="#7b1fa2" stroke-width="2" />
<text x="632" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Slot 4</text>
<text x="632" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">AI 8xU/I</text>
<text x="632" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">16 bytes</text>
<text x="632" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">%IW64 - %IW78</text>
<rect x="705" y="70" width="125" height="150" rx="6" fill="#ffebee" stroke="#c62828" stroke-width="2" />
<text x="767" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Slot 5</text>
<text x="767" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">AQ 4xU/I</text>
<text x="767" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">8 bytes</text>
<text x="767" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">%QW64 - %QW70</text>
<line x1="30" y1="245" x2="830" y2="245" stroke="#444444" stroke-width="3" />
<text x="430" y="268" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Backplane bus (DIN rail rack)</text>
<text x="430" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Analog word addresses step by 2 (%IW64, %IW66, ... %IW78). Start addresses are configurable.</text>
</svg>

#### Process Image and Direct Peripheral Access

- The **process image of inputs (PII)** is a snapshot of module inputs, copied to CPU memory at the start of the cycle (or at the start of the assigned OB). The **process image of outputs (PIQ)** is copied to the modules at the end.
- The program normally reads and writes the process image, which keeps values consistent within a cycle.
- **Direct peripheral access** uses the `:P` suffix (for example `%I0.0:P`, `%IW64:P`, `%QW64:P`) to read the module's input directly or write the module's output immediately, bypassing the process image. Use it where reaction time within a cycle matters, or where a module is not mapped to the process image of the executing OB. Direct access costs more execution time than image access.
- **Process image partitions** (supported on S7-1500 and some other CPUs) let different modules be updated by different OBs, for example a fast cyclic interrupt OB for time-critical I/O. The number of partitions is CPU-dependent. [Unverified: confirm per CPU.]
- The process image size is limited by the CPU. [Unverified: S7-1200 CPUs are commonly stated with about 1024 bytes each for inputs and outputs, and larger S7-1500 CPUs have more. Confirm in the data sheet.]

**Example**

```scl
// "AI_Temp" is the PLC tag mapped to %IW64 (raw analog value)
// "Valve_Out" is the PLC tag mapped to %Q0.0

// Normal access (process image): in OB1 or any OB whose partition covers the module
#tempEng := SCALE_X(MIN   := 0.0,
                    VALUE := NORM_X(MIN := 0, VALUE := "AI_Temp", MAX := 27648),
                    MAX   := 150.0);

// Direct access (bypasses the process image): e.g., inside a cyclic interrupt OB
#rawNow := "AI_Temp":P;
"Valve_Out":P := #valveCmd;
```

The raw range 0 to 27648 corresponds to the module's nominal measuring range for typical unipolar analog inputs. The raw scale depends on the module's configured measurement type and range, so check the module manual.

### Hardware Identifiers and System Constants

A **hardware identifier (HW ID)** is a numeric ID the system assigns to every module, submodule, and interface (for example, the PROFINET interface of the CPU, an IO device, or an I/O module). **System constants** give each HW ID a symbolic name that can be used in program code, and they appear under the PLC tags node (the "System constants" tab of the default tag table).

HW IDs are used as parameters (often named `LADDR` or `ID`) in many instructions:

| Instruction group | Typical use |
| --- | --- |
| Diagnostic and status instructions (`DeviceStates`, `ModuleStates`) | Read the state of IO devices or modules in an IO system |
| Data record instructions (`RDREC`, `WRREC`) | Read or write parameter and diagnostic records of a module |
| Alarm and interrupt instructions (`RALRM`) | Read interrupt information from a module or station |
| I&M instructions (`Get_IM_Data`) | Read identification and maintenance data |
| Address conversion (`LOG2GEO`, `GEO2LOG`) | Convert between HW ID (logical) and geographical (rack, slot) address |
| Technology instructions | Reference counters, axes, and encoders via module HW IDs |

Because system constants are symbolic, the program stays valid when a module is renumbered after a configuration change, while hard-coded numbers do not.

### PROFINET Addressing

#### Parameters of a PROFINET Device

| Parameter | Description |
| --- | --- |
| MAC address | A 48-bit, factory-assigned unique address per interface. Layer-2 identity. |
| IP address, subnet mask, router (gateway) | IPv4 parameters. The router address is needed to reach other subnets. |
| PROFINET device name | The identifier used by the IO controller to find the IO device |
| Device number | The station number of an IO device within its IO system |
| IO system | The logical grouping of an IO controller and the IO devices it controls (a default number such as 100 is commonly assigned) |
| Subnet | The Ethernet network the interface belongs to (for example `PN/IE_1`) |
| Send clock and update time | Cycle time for real-time (RT) data exchange and the reduction ratio per IO device |
| Port settings | Port transmission rate and duplex mode (usually automatic), and port interconnections (topology) |

#### Device Name Rules

PROFINET device names follow DNS-style conventions:

- Lowercase letters `a-z`, digits `0-9`, hyphen `-`, and dot `.` only.
- Each label (the part between dots) is limited in length, and the total name is limited. [Unverified: commonly stated limits are 63 characters per label and 240 characters total. Confirm in the PROFINET standard or the device manual.]
- A name must not begin or end with a hyphen, must not look like an IP address (for example `192.168.1.5`), and should not use the reserved `port-xyz` pattern.

TIA Portal derives the **converted PROFINET device name** from the device name in the project (for example `ET200SP_Station1` becomes something like `et200sp-station1`). Check the converted name in the interface properties before assigning it to hardware.

#### IP Address Assignment Options

For a **CPU or other IO controller** interface (Properties > General > Ethernet addresses > IP protocol):

- **Set IP address in the project**: the address is stored in the configuration and written during download.
- **IP address is set directly at the device**: the address is defined on the device by another method (for example Primary Setup Tool, DHCP, or an application).
- **DHCP** (client identification via MAC address, device name, or a client ID) is available on devices that support it.

For an **IO device**, the IO controller normally sets the IP address at startup, after identifying the device by its PROFINET device name using the Discovery and Configuration Protocol (DCP). The device name must therefore be assigned to the physical device before the IO system can start.

#### Assigning Names and IPs Online

1. Connect the engineering PC to the same network as the device.
2. Open **Online > Accessible devices**, or use **Online and diagnostics > Functions** on the selected device.
3. Use **Assign PROFINET device name** to write the project's name to the physical device (the selection can be matched by MAC address, or by an identification flash of the device's LED).
4. Assign the CPU's IP address through **Assign IP address** (first commissioning) or by downloading the configuration.
5. For devices that were used before, **Reset to factory settings** clears names and IPs. [Behavior varies by device.]

#### Topology-Based Device Replacement

When the **topology** (physical port-to-port connections) is configured in the topology view and the IO device supports it, the IO controller can detect a replaced device by its neighbors (via LLDP, the Link Layer Discovery Protocol) and assign the stored name automatically. This allows replacement without a PC or an exchangeable medium (the setting is often named "Support device replacement without exchangeable medium").

#### Startup Sequence of an IO Device Connection

```mermaid
sequenceDiagram
    participant C as IO controller (CPU)
    participant D as IO device
    C->>D: DCP Identify (by PROFINET device name)
    D-->>C: Reply with name and MAC address
    C->>D: DCP Set IP address
    C->>D: Connect request (expected configuration)
    D-->>C: Connect response (actual configuration check)
    C->>D: Parameterization (module parameters, records)
    D-->>C: Application ready
    C->>D: Cyclic output data (RT)
    D->>C: Cyclic input data (RT)
```

#### Example Addressing Plan

| Device | Type | IP address | Subnet mask | PROFINET name | Device number |
| --- | --- | --- | --- | --- | --- |
| Engineering PC | Programming device | 192.168.10.10 | 255.255.255.0 | n/a | n/a |
| PLC_Main | S7-1500 CPU, X1 | 192.168.10.1 | 255.255.255.0 | plc-main | n/a (IO controller) |
| ET200SP_Station1 | ET 200SP IM | 192.168.10.11 | 255.255.255.0 | et200sp-station1 | 1 |
| ET200MP_Station2 | ET 200MP IM | 192.168.10.12 | 255.255.255.0 | et200mp-station2 | 2 |
| Drive_1 | Frequency converter | 192.168.10.30 | 255.255.255.0 | drive-1 | 3 |
| HMI_1 | HMI panel | 192.168.10.20 | 255.255.255.0 | hmi-1 | n/a |

A consistent plan, with reserved ranges per device type, simplifies diagnostics and expansion. Keep IP addresses unique within each subnet, and keep the engineering PC's address in the same subnet as the CPU interface for online access.

### PROFIBUS Addressing

PROFIBUS uses a different addressing model: each node on the line has a **PROFIBUS address** (valid range commonly 0 to 126, with 126 reserved for commissioning and 1 to 125 for normal use), set by DIP switch, rotary switch, or software depending on the device. The master (for example a CPU's DP interface or a communication module) and every DP slave need a unique address on the same line, and the configured baud rate must be the same for all nodes. In the network view, DP slaves are assigned to a **DP master system**, and the configured address must match the one set on the device.

### Identification and Maintenance (I&M) Data

I&M data is standardized device identification stored in the module or device:

| Record | Content |
| --- | --- |
| I&M0 | Vendor, order number (article number), serial number, hardware and software versions (read-only) |
| I&M1 | Plant designation and location identifier (writable) |
| I&M2 | Installation date |
| I&M3 | Free text comment |

Configure I&M1 to I&M3 in the module's properties (Identification and maintenance), and read them in the program with the `Get_IM_Data` instruction or through the diagnostics tools. [Unverified: confirm parameter names for `Get_IM_Data` in the instruction help.] Entering plant and location identifiers makes it easier to locate a module in a large installation.

### Safety Module Addressing (PROFIsafe)

Fail-safe I/O modules use **PROFIsafe addresses** for safe communication:

- **F-source address**: identifies the F-CPU, assigned in the F-CPU properties.
- **F-destination address**: identifies the F-module. It is set on the module (for example by a switch or via the project), and the setting in the project must match the hardware.
- Each F-module needs a unique F-destination address within the safety network.
- A mismatch or duplicate typically causes a safety communication fault, which stops the F-I/O communication.

Configure safety parameters according to the safety manual and the machine's safety concept.

### Startup and Module Replacement Behavior

| Topic | Behavior |
| --- | --- |
| Preset versus actual comparison | The CPU compares the configured and installed modules at startup. Startup behavior (for example "Startup if preset differs from actual configuration") is set in the CPU properties. |
| Hot swapping | Supported on certain I/O systems (for example ET 200SP and S7-1500 modules) when replacing modules with the same type. Module parameters are reloaded automatically. |
| Configuration control | On supported stations (for example ET 200SP and ET 200MP), a maximum configuration is engineered, and the program selects the actual configuration at runtime through a control data record (data record 196, written with `WRREC`). This allows flexible, optional station layouts. [Unverified: availability and details are device and firmware dependent.] |
| IO device failure | The IO controller reports station failure (via OB86 if present and programmed). If the OB is not programmed, the CPU may go to STOP on some CPU types. Check the CPU's behavior for each case. |

### Address Overview and Consistency Checks

- Use the **Address overview** (a tab in the lower area of the device view or the Devices and networks editor) to see all I/O ranges, find overlaps, and spot gaps.
- **Compile** the hardware to detect address overlaps, missing modules, and invalid parameters. Compile messages appear in the Inspector window (Info > Compile).
- Use **IO tags** in the module properties to create PLC tags for individual channels directly from the hardware configuration. These tags stay linked to the module addresses.

**Output**

A hardware compile for a consistent configuration typically ends with:

```plaintext
Compiling finished (errors: 0; warnings: 0)
```

An address overlap is reported as an error that names the two overlapping modules and their address ranges. The exact text varies by TIA Portal version.

### Common Pitfalls

- **Mismatched device names**: the name stored in the physical device must match the project name, or the IO device will not connect. This commonly happens after replacing a device without a name-assignment step.
- **Duplicate IP addresses or names**: both cause communication faults or intermittent device loss.
- **Subnet mismatch**: the engineering PC and the CPU interface must be in the same subnet (or reachable through a router) for online access.
- **Wrong article number or firmware**: the preset module does not match the installed one, and the module is reported as faulty.
- **Using absolute addresses in code**: if module start addresses change, the program silently reads the wrong signals. Use tags.
- **Changing addresses after programming**: renumbering modules changes tag addresses, which requires re-checking all direct references, HMI links, and external systems.
- **Overlapping address ranges**: especially when start addresses are manually edited.
- **Forgetting the hardware download**: changing configuration offline and downloading only software leaves the CPU on the previous configuration.
- **Skipping server module and BaseUnit rules**: for ET 200SP, missing server modules or incorrectly placed light and dark BaseUnits cause configuration errors.
- **Duplicate PROFIsafe addresses**: each F-module needs its own F-destination address.
- **Using the process image where direct access is needed**: time-critical outputs can lag by up to a cycle.
- **Assuming defaults are identical across CPUs**: default start addresses, process image sizes, and available interrupt OBs differ by CPU.

### Best Practices

| Area | Recommendation |
| --- | --- |
| IP plan | Document an IP plan and reserve ranges per device type. Keep CPU, I/O, drive, and HMI addresses grouped. |
| Naming | Use consistent PROFINET names that are DNS-compatible and meaningful (area, station, function). |
| Addresses | Use planned start address ranges per module type or per station, with gaps for future expansion. |
| Programming | Reference signals through tags (ideally IO tags created in hardware) and system constants for HW IDs. |
| Documentation | Fill in I&M data (plant and location) for modules, and record the final address list. |
| Version control | Archive the project after each hardware change and keep a record of firmware versions. |
| Commissioning | Verify names, IPs, topology, and diagnostics online before running the program. Test device replacement. |
| Safety | Maintain an F-address list and verify F-module settings after any replacement. |

**Key Points**

- Hardware configuration is the offline description of the system (devices, modules, slots, parameters). The CPU compares it to the installed hardware at startup.
- I/O addresses (`%I`, `%Q`, `%IW`, `%QW`) map module channels to process image locations. Their size follows $n_{bytes} = \lceil N_{channels}/8 \rceil$ for digital modules and $2 \times N_{channels}$ for analog modules.
- Direct peripheral access (`:P`) bypasses the process image for immediate reads and writes.
- HW IDs and system constants identify modules and interfaces for instructions and diagnostics.
- PROFINET relies on unique device names (DNS-compatible) for identification, and the IO controller assigns the IP address at startup.
- PROFIBUS uses a node address, and PROFIsafe uses F-source and F-destination addresses.
- Compile and address-overview checks detect overlaps and mismatches before download.
- Prefer tags and system constants over absolute addresses and hard-coded numbers.

**Conclusion**

A reliable PLC system starts with a hardware configuration that matches the installed hardware and an addressing scheme that is planned, unique, and documented. Understanding the relationship between slot positions, I/O addresses, hardware identifiers, and network identity (IP, device name, device number) makes commissioning, diagnostics, and module replacement predictable and repeatable.

**Related Topics**

- TIA Portal project structure and the Devices and networks editor
- PROFINET IO, RT and IRT, and topology configuration
- Media redundancy (MRP) and ring topologies
- ET 200SP and ET 200MP station configuration
- Process image partitions and interrupt OBs
- PLC tags, IO tags, and system constants
- Diagnostics instructions and the diagnostics buffer
- PROFIsafe and fail-safe I/O configuration
- Online access, accessible devices, and firmware updates
- Configuration control and option handling