## I/O Addressing and Mapping

### Overview

A PLC program does not read a sensor terminal or drive a valve coil directly. It reads and writes **addresses**: named or numbered locations in controller memory that represent the state of physical inputs and outputs. **I/O addressing** is the scheme that identifies each point in memory. **I/O mapping** is the binding between a physical point (a terminal on a module in a specific slot, rack, or network node) and that memory location, together with the symbolic name (tag) the program uses.

The mapping exists because of how a scan-based controller works. Before the program executes, the controller copies the state of the input modules into an **input image** (also called the input process image or input table). The program reads from and writes to the image. After the program executes, the controller copies the **output image** to the output modules. The addressing scheme tells the controller where each module's data lives in these images, and tells the programmer how to refer to each bit.

Addressing formats, memory layouts, naming conventions, and configuration workflows differ substantially between platforms and product families. The formats shown below are generic or representative examples, not complete references for any specific product. Always verify against the programming manual and hardware documentation of the specific controller.

**Key Points**

- An I/O address connects a physical terminal to a location in the controller's input or output image.
- Platforms use one of several addressing models: **fixed/absolute (physical-location based)**, **configured/offset based**, or **tag-based (symbolic)**.
- Physical location, module type, and configuration together determine the address. Changing a module's slot, replacing it with a different type, or reconfiguring the network can change addresses.
- Symbolic names (tags, aliases, symbol tables) separate program logic from hardware, so hardware changes require editing the mapping rather than every rung or statement.
- Inputs are read-only from the program's point of view. Writing to an input address is generally not meaningful, and outputs are written by the program.
- Addresses must be documented in a mapping table that connects the terminal, the address, the tag, the device, and the drawing reference.
- Digital data is packed into bits within bytes or words, so bit, byte, and word addressing must be handled consistently.
- Diagnostic and status data from modules may be mapped alongside process data and need their own addresses.
- Remote and distributed I/O adds network configuration (node address, slot, data size) to the address calculation.

---

### Concepts and Terminology

| Term | Meaning |
| --- | --- |
| **Address** | A location identifier for an input, output, or internal memory element |
| **Process image** | A copy of I/O data in controller memory, updated at defined points of the scan |
| **Input image (table)** | Memory area holding the latest copy of input data |
| **Output image (table)** | Memory area holding data to be written to outputs |
| **Absolute (direct) address** | An address that encodes memory area and position, for example a letter prefix with byte and bit numbers |
| **Symbolic address / tag** | A human-readable name bound to an address or to a controller-allocated memory location |
| **Alias** | A tag name that refers to another tag or address, used to rename or re-map points |
| **Symbol table** | A table in the project that associates names with absolute addresses |
| **Slot** | A physical position in a rack or on a DIN rail |
| **Rack / station / node** | A group of modules sharing a backplane, or a networked remote I/O device |
| **Module configuration** | The definition in engineering software of which module type occupies which slot, with its parameters |
| **Data size** | The number of bits, bytes, or words a module occupies in the process image |
| **I/O mapping** | Assigning physical points and modules to addresses and tags |
| **Cross-reference** | A report showing where each address or tag is used in the program |
| **Mapping table (I/O list)** | The project document listing each point, its address, tag, device, and location |

---

### Memory Areas Involved

A controller typically has several distinct memory regions. I/O addresses reference the first two:

| Area | Purpose | Typical Access |
| --- | --- | --- |
| **Input image** | Reflects field input states | Read by the program, written by the system |
| **Output image** | Holds commanded output states | Written by the program, transferred to the modules by the system |
| **Internal bits / markers / flags** | General working memory | Read/write by the program |
| **Data registers / data blocks / variables** | Numeric and structured data | Read/write by the program |
| **Timers, counters, system memory** | Function-specific storage | Per function type |
| **Peripheral (direct) I/O access** | Bypasses the image to read or write the module directly on some platforms | Special instructions or address forms |

Some platforms add distinct memory for configuration and diagnostics. Retention (data kept through power loss) varies by area and platform.

---

### Data Representation of Digital I/O

Digital points are stored as bits. Larger groupings are used when a module is addressed as a unit.

| Unit | Size | Common Names |
| --- | --- | --- |
| **Bit** | 1 bit | BOOL, bit, coil, contact |
| **Byte** | 8 bits | BYTE, USINT |
| **Word** | 16 bits | WORD, UINT |
| **Double word** | 32 bits | DWORD, UDINT |

The number of bytes a digital module occupies is the number of points rounded up to the next unit boundary:

$$N_{bytes} = \left\lceil \frac{N_{points}}{8} \right\rceil$$

Some platforms allocate in word (2-byte) or double-word (4-byte) units, so the occupied size may be larger than the minimum:

$$N_{bytes,alloc} = \left\lceil \frac{N_{points}}{8 \cdot A} \right\rceil \cdot A$$

where $A$ is the allocation unit in bytes (1, 2, or 4, depending on platform and module).

**Example**

A configuration contains these digital modules:

- One 16-point input module
- One 8-point input module
- One 32-point output module
- One 4-point output module

Allocation units are assumed to be 1 byte for this illustration.

$$N_{in} = \left\lceil \frac{16}{8} \right\rceil + \left\lceil \frac{8}{8} \right\rceil = 2 + 1 = 3\ \text{bytes}$$



$$N_{out} = \left\lceil \frac{32}{8} \right\rceil + \left\lceil \frac{4}{8} \right\rceil = 4 + 1 = 5\ \text{bytes}$$

**Output**

- The input image needs 3 bytes (24 bits, of which 24 are used).
- The output image needs 5 bytes (40 bits, of which 36 are used; 4 bits in the last byte are unused padding).
- The unused 4 bits of the last output byte are not wired to any terminal, and writing to them has no field effect. Some platforms may still reserve the whole byte so that the next module begins on a byte boundary.

---

### Addressing Models

#### Model 1: Fixed (Physical-Location) Addressing

The address is determined by where the module is installed. The slot, rack, and terminal position generate the address automatically or by a fixed rule. For example, a generic scheme might read:

```plaintext
I:<rack>.<slot>/<bit>      Input,  rack, slot, bit
O:<rack>.<slot>/<bit>      Output, rack, slot, bit
```

Under this scheme, moving a module to a different slot changes the address of every point on it. The program must be updated, or the module must stay in its designed slot.

**Strengths:** predictable and simple to read; the address reveals the physical location.

**Limitations:** address changes whenever hardware is rearranged; adding a module in the middle of a rack can shift subsequent addresses (platform-dependent).

#### Model 2: Configured (Offset-Based) Addressing

The engineering software assigns each module a start address (an offset) in the input or output image. Points are then addressed relative to that start address:

```plaintext
%I<byte>.<bit>      Input bit
%Q<byte>.<bit>      Output bit
%IW<n> / %QW<n>     Input word / Output word
```

The start address is determined by the configuration, typically assigned automatically in order of insertion, and may be changed manually. A common formula for a point in a configured module is:

$$A_{point} = A_{start} + \left\lfloor \frac{b}{8} \right\rfloor \ \text{(byte)}, \qquad \text{bit index} = b \bmod 8$$

where $A_{start}$ is the module's start byte and $b$ is the zero-based point number within the module.

**Example**

A 16-point input module has a configured start byte of 4. Find the address of point number 11 (zero-based).

$$\text{byte} = 4 + \left\lfloor \frac{11}{8} \right\rfloor = 4 + 1 = 5, \qquad \text{bit} = 11 \bmod 8 = 3$$

**Output**

- The address is byte 5, bit 3, written in the IEC style as `%I5.3`.
- If the module's start address were changed to 10 in the configuration, the same terminal would become `%I11.3`, and the program must be updated or must use tags that follow the mapping.

#### Model 3: Tag-Based (Symbolic) Addressing

The program refers to variables by name. The controller allocates memory for them, and I/O tags are bound to modules by the configuration. Some platforms create a tag structure for each module, with members for data and status. A representative pattern is:

```plaintext
Rack1_Slot3_DI.Data.5        Input bit 5 on a module in slot 3
Rack1_Slot4_DO.Data.12       Output bit 12 on a module in slot 4
Rack1_Slot3_DI.Fault         Module fault bit
```

The programmer typically creates **alias** tags with meaningful names:

```plaintext
PB_Start      -> Rack1_Slot3_DI.Data.0
LS_GateOpen   -> Rack1_Slot3_DI.Data.1
Valve_Fill    -> Rack1_Slot4_DO.Data.0
```

**Strengths:** the program is independent of hardware layout; replacing a module only requires changing the alias.

**Limitations:** the tag structure and naming come from the platform and module profile, which differ by vendor.

#### Model Comparison

| Aspect | Fixed (Physical) | Configured (Offset) | Tag-Based |
| --- | --- | --- | --- |
| Address derived from | Rack, slot, terminal | Configured start address | Module tag structure plus alias |
| Effect of moving a module | Address changes | Address changes unless start is kept | Only the alias binding changes |
| Readability | Location-evident | Numeric | Name-evident |
| Program maintenance | Edit many references | Edit symbol table | Edit alias targets |
| Typical use | Compact or legacy platforms | IEC 61131-3 style platforms | Tag-oriented platforms |

#### Symbol Tables and Aliases

Even on platforms with absolute addresses, a **symbol table** is good practice. A symbol table pairs each absolute address with a name, comment, and data type. The program then uses the names, and the table is the single place where the hardware binding is defined.

```plaintext
Symbol        Address   Type   Comment
PB_Start      %I0.0     BOOL   Start pushbutton, NO contact
PB_Stop       %I0.1     BOOL   Stop pushbutton, NC contact
LS_GateOpen   %I0.2     BOOL   Gate open limit switch
Valve_Fill    %Q0.0     BOOL   Fill valve solenoid, 24 VDC
Motor_Run     %Q0.1     BOOL   Motor contactor K1 coil
```

---

### Common Address Notations

The notations below are representative. Platforms differ in prefix letters, numbering base, separators, and area meanings.

| Style | Input Example | Output Example | Notes |
| --- | --- | --- | --- |
| **IEC 61131-3 direct variable** | `%IX0.0` or `%I0.0` | `%QX0.0` or `%Q0.0` | `%I` input, `%Q` output, `%M` memory; `X` bit, `B` byte, `W` word, `D` double word |
| **Letter-byte-bit style** | `I0.0` | `Q0.0` | Common in compact controllers; bytes are numbered in order |
| **Rack/slot/bit style** | `I:1/05` | `O:2/12` | Physical-location based; numbering base varies |
| **Octal or decimal numbered style** | `X0` to `X17` | `Y0` to `Y17` | Some platforms use octal-like or decimal numbering; verify the base |
| **Word and bit style** | `10.00` | `100.00` | Word number, then bit number, on some platforms |
| **Register-based fieldbus addressing** | Discrete input 10001 | Coil 00001 | Used by some protocols for remote access (for example, Modbus-style tables) |
| **Tag-based** | `Module.Data.3` | `Module.Data.3` | Platform-specific structure |

Pay attention to **numbering conventions**:

- Zero-based versus one-based point numbering on the module label and in the address.
- Octal versus decimal bit numbering on some platforms.
- Byte order (little-endian or big-endian) when multiple bytes are combined into words.

[Inference] Misreading the numbering base or the byte order is a frequent source of off-by-one and swapped-byte errors when a module is first commissioned.

---

### Illustration: Mapping a Module into the Process Image

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 420" width="780" height="420" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Mapping Terminals to the Input Image (svg_diagram)</title>
<text x="20" y="24" font-size="16" font-weight="bold" fill="currentColor">Mapping Terminals to the Input Image (svg_diagram)</text>
<rect x="20" y="60" width="200" height="280" fill="none" stroke="currentColor" stroke-width="2" />
<text x="120" y="82" text-anchor="middle" font-weight="bold" fill="currentColor">16-point input module</text>
<text x="120" y="98" text-anchor="middle" font-size="11" fill="currentColor">configured start byte 4</text>
<text x="40" y="128" fill="currentColor">Terminal 0 : PB_Start</text>
<text x="40" y="150" fill="currentColor">Terminal 1 : PB_Stop</text>
<text x="40" y="172" fill="currentColor">Terminal 2 : LS_GateOpen</text>
<text x="40" y="194" fill="currentColor"> ...</text>
<text x="40" y="216" fill="currentColor">Terminal 7 : spare</text>
<text x="40" y="250" fill="currentColor">Terminal 8 : Prox_Tank1</text>
<text x="40" y="272" fill="currentColor">Terminal 9 : Prox_Tank2</text>
<text x="40" y="294" fill="currentColor"> ...</text>
<text x="40" y="316" fill="currentColor">Terminal 15 : spare</text>
<line x1="220" y1="170" x2="330" y2="170" stroke="currentColor" stroke-width="2" />
<line x1="220" y1="272" x2="330" y2="272" stroke="currentColor" stroke-width="2" />
<text x="275" y="160" text-anchor="middle" font-size="11" fill="currentColor">copied at</text>
<text x="275" y="224" text-anchor="middle" font-size="11" fill="currentColor">start of scan</text>
<rect x="330" y="60" width="200" height="280" fill="none" stroke="currentColor" stroke-width="2" />
<text x="430" y="82" text-anchor="middle" font-weight="bold" fill="currentColor">Input image</text>
<line x1="330" y1="130" x2="530" y2="130" stroke="currentColor" stroke-width="1" />
<line x1="330" y1="200" x2="530" y2="200" stroke="currentColor" stroke-width="1" />
<line x1="330" y1="270" x2="530" y2="270" stroke="currentColor" stroke-width="1" />
<text x="345" y="120" font-size="12" fill="currentColor">Byte 3 (other module)</text>
<text x="345" y="168" font-size="12" fill="currentColor">Byte 4: %I4.0 to %I4.7</text>
<text x="345" y="186" font-size="11" fill="currentColor">terminals 0 to 7</text>
<text x="345" y="238" font-size="12" fill="currentColor">Byte 5: %I5.0 to %I5.7</text>
<text x="345" y="256" font-size="11" fill="currentColor">terminals 8 to 15</text>
<text x="345" y="305" font-size="12" fill="currentColor">Byte 6 (next module)</text>
<line x1="530" y1="170" x2="610" y2="170" stroke="currentColor" stroke-width="2" />
<line x1="530" y1="238" x2="610" y2="238" stroke="currentColor" stroke-width="2" />
<rect x="610" y="110" width="150" height="170" fill="none" stroke="currentColor" stroke-width="2" />
<text x="685" y="136" text-anchor="middle" font-weight="bold" fill="currentColor">Program</text>
<text x="685" y="162" text-anchor="middle" font-size="12" fill="currentColor">PB_Start = %I4.0</text>
<text x="685" y="182" text-anchor="middle" font-size="12" fill="currentColor">PB_Stop = %I4.1</text>
<text x="685" y="202" text-anchor="middle" font-size="12" fill="currentColor">LS_GateOpen = %I4.2</text>
<text x="685" y="232" text-anchor="middle" font-size="12" fill="currentColor">Prox_Tank1 = %I5.0</text>
<text x="685" y="252" text-anchor="middle" font-size="12" fill="currentColor">Prox_Tank2 = %I5.1</text>
<text x="390" y="380" text-anchor="middle" font-size="12" fill="currentColor">The program reads names; the symbol table binds each name to an image address;</text>
<text x="390" y="398" text-anchor="middle" font-size="12" fill="currentColor">the module configuration binds that address to a physical terminal.</text>
</svg>

---

### Slot, Rack, and Network Addressing

#### Local Modular I/O

In a rack-based system, the position of a module in the rack and the module's data size together determine its address. Typical rules:

- The configuration lists modules in slot order.
- The engineering software assigns start addresses in sequence, often in the order of slots, so that each module begins where the previous one ended.
- Empty slots may or may not consume address space, depending on platform and configuration.

A sequential assignment can be calculated as:

$$A_{start,k} = A_{start,k-1} + S_{k-1}$$

where $S_{k-1}$ is the size (in bytes) of the previous module in the image, including any alignment padding.

**Example**

Four input modules are placed in slots 1 to 4, and the process image begins at byte 0. The module sizes are:

| Slot | Module | Size |
| --- | --- | --- |
| 1 | 8-point DI | 1 byte |
| 2 | 16-point DI | 2 bytes |
| 3 | 32-point DI | 4 bytes |
| 4 | 16-point DI | 2 bytes |

$$A_1 = 0,\quad A_2 = 0 + 1 = 1,\quad A_3 = 1 + 2 = 3,\quad A_4 = 3 + 4 = 7$$

**Output**

| Slot | Start Byte | Address Range |
| --- | --- | --- |
| 1 | 0 | `%I0.0` to `%I0.7` |
| 2 | 1 | `%I1.0` to `%I2.7` |
| 3 | 3 | `%I3.0` to `%I6.7` |
| 4 | 7 | `%I7.0` to `%I8.7` |

Inserting a new 8-point module before slot 2 shifts the start addresses of slots 2 to 4 by one byte under a purely sequential scheme, unless the start addresses are fixed manually in the configuration. [Inference] Whether addresses shift automatically depends on the platform and on whether the start addresses were left on "automatic".

#### Remote and Distributed I/O

For I/O on a fieldbus or industrial network, the address is built from several parts:

| Layer | What Identifies It |
| --- | --- |
| **Network / bus** | Which fieldbus or network port |
| **Node (device)** | Node address, device name, IP address, or station number |
| **Slot or submodule** | Position within the remote station |
| **Data offset** | Start address within the controller's process image for that device |
| **Bit** | Point within the data |

Common configuration steps are:

1. Add the remote device to the network configuration (using a device description file such as a GSD, GSDML, or EDS file supplied by the manufacturer, where applicable).
2. Assign the device its network identity (node number, name, or IP address).
3. Configure the device's slots and modules to match the physical assembly.
4. Assign process-image start addresses (or let the tool assign them).
5. Define the update rate, timeouts, and failure behavior, where applicable.
6. Download the configuration to the controller and to the remote device if required.

The remote device's address in the controller's process image is typically set by the engineering tool and may differ from the device's own internal addressing. Check which numbering is shown in each tool.

#### Network Cyclic Data Exchange

```mermaid
sequenceDiagram
    participant F as Field device
    participant R as Remote I/O node
    participant N as Fieldbus
    participant C as Controller
    participant P as Program
    F->>R: Signal at terminal
    R->>R: Sample input, pack bits into node input data
    R->>N: Cyclic input data frame
    N->>C: Frame delivered
    C->>C: Copy data into input image at mapped address
    C->>P: Program scan reads image and executes
    P->>C: Program writes output image
    C->>N: Cyclic output data frame
    N->>R: Frame delivered
    R->>F: Drive output terminal
```

The time from a field signal change to the controller image reflecting it is the sum of the module input delay, node sampling and communication time, controller update timing, and the program scan. [Inference] The exact latency depends on the network type, update rate settings, and scan configuration, and should be taken from the manufacturer's data.

---

### Process Image Update Timing

Understanding when the image is updated is part of understanding addressing:

| Event | Typical Behavior |
| --- | --- |
| **Input image update** | At the start of each scan, the controller copies module data into the input image |
| **Program execution** | Instructions read the image; the value of an input remains constant for the whole scan |
| **Output image update** | At the end of the scan, the controller copies the output image to the modules |
| **Immediate (direct) I/O access** | Special instructions or address forms read or write a module immediately, bypassing the image |
| **Multiple writes to one output** | Only the final value in the image at the end of the scan reaches the output, unless immediate writes are used |

Consequences for programmers:

- An input read twice in the same scan returns the same value, even if the field signal changed in between (unless an immediate read is used).
- Writing the same output coil in several places (a double-coil condition) produces an outcome decided by the last write in the scan. This is considered poor practice, and some platforms flag it.
- An output written in the middle of a scan does not appear at the terminal until the output update, unless an immediate write is used.

```iecst
(* Illustrative: inputs are constant during the scan, outputs update at scan end *)
Motor_Run := PB_Start OR (Motor_Run AND PB_Stop);   (* PB_Stop wired NC, TRUE when not pressed *)
Valve_Fill := Motor_Run AND LS_GateOpen;            (* reads the same input values as above *)
```

---

### Mapping Analog and Special Data Alongside Digital

Digital modules may also contribute diagnostic and status words to the process image, and some modules add configuration or control bits. A module's data size and layout come from its profile. Examples of extra mapped data:

| Extra Data | Typical Mapping |
| --- | --- |
| **Module OK / fault bit** | One bit or a status word in the input image |
| **Per-channel diagnostics** | Additional input bits per point or group |
| **Counter or timestamp values** | Words or double words in the image |
| **Output enable or reset bits** | Control bits in the output image |
| **Substitute value settings** | Often configured in parameters rather than mapped |

When a module's profile changes (for example, enabling diagnostics may enlarge its data size), the start addresses of later modules may shift. Review the address map after every configuration change.

---

### Documenting the Mapping: The I/O List

An **I/O list** is the master document that ties the electrical design to the program. Each row represents one point.

| Column | Content |
| --- | --- |
| **Point ID** | Unique identifier (for example, DI-001) |
| **Tag name** | Program tag or symbol |
| **Address** | Absolute address or tag path |
| **Module / slot / rack** | Physical location |
| **Terminal** | Terminal number on the module |
| **Signal type** | DI, DO, AI, AO; voltage; sinking or sourcing |
| **Field device** | Description, location, device tag |
| **Wiring reference** | Drawing and sheet, wire number |
| **Normal state / logic** | NO or NC contact; active high or low |
| **Description** | Function in plain language |
| **Spare** | Spare points marked and reserved |
| **Notes** | Scaling, forces, special handling |

**Example**

| ID | Tag | Address | Module (Rack/Slot) | Terminal | Device | Contact | Description |
| --- | --- | --- | --- | --- | --- | --- | --- |
| DI-001 | PB_Start | `%I0.0` | R0/S2 | 0 | S1 | NO | Start pushbutton |
| DI-002 | PB_Stop | `%I0.1` | R0/S2 | 1 | S2 | NC | Stop pushbutton (wired NC) |
| DI-003 | LS_GateOpen | `%I0.2` | R0/S2 | 2 | B3 | NO | Gate open limit switch |
| DO-001 | Valve_Fill | `%Q0.0` | R0/S3 | 0 | Y1 | N/A | Fill valve solenoid |
| DO-002 | Motor_Run | `%Q0.1` | R0/S3 | 1 | K1 | N/A | Motor contactor coil |

Keeping the I/O list, the electrical drawings, and the program tags consistent is a core maintenance task. Many engineering tools can import an I/O list from a spreadsheet, or export the tag table for cross-checking against the drawings. [Inference] Import and export formats differ by platform.

---

### Naming and Organization Practices

- **Use consistent, descriptive tag names** that identify the device and its function, for example `PB_Start`, `LS_GateOpen`, `Valve_Fill`.
- **Follow a standard structure**: a prefix for device type (PB, LS, PS, K, Y), followed by a location or function.
- **Avoid encoding the address in the name.** Names such as `Input_5` lose meaning when hardware changes.
- **Document the active state.** Record whether the signal is TRUE when the device is actuated, or TRUE when it is healthy (for example, wired normally closed).
- **Group related points** into modules, arrays, or structures where the platform supports them, for example, one structure per machine station.
- **Reserve spares** and name them clearly (for example, `DI_R0S2_07_Spare`), so that adding a device later is a rename rather than a rewiring exercise.
- **Mark forced or temporary points** in the tag description.
- **Use comments and descriptions** in the tag table. They are shown in the program editor and in cross-references.
- **Keep one binding point.** Bind the hardware address to a single alias or symbol, and use the symbolic name everywhere else in the program.
- **Apply the same naming across the program, HMI, and documentation.**

[Inference] Standards such as IEC 81346 and ISA-5.1 offer designation schemes for equipment and instrument tags, and many sites adopt a variation. Follow the site or project standard.

---

### Address Planning Strategy

```mermaid
flowchart TD
    A["Collect field device list and signal types"] --> B["Group points by voltage, type, zone, and fusing"]
    B --> C["Select modules and decide point counts with spare capacity"]
    C --> D["Choose addressing model: physical, offset-based, or tag-based"]
    D --> E["Assign slot positions and start addresses"]
    E --> F["Create I/O list with tag, address, terminal, and device"]
    F --> G["Create symbol table or alias tags in the program"]
    G --> H["Cross-check against electrical drawings"]
    H --> I["Download configuration and test each point"]
    I --> J["Record as-built mapping and keep it under revision control"]
```

Practical guidelines:

1. **Group by function and zone.** Place points for one machine section on adjacent modules so that wiring and addresses stay organized.
2. **Separate voltage classes.** Keep 24 VDC and AC points on different modules or isolated groups.
3. **Allocate spares.** A common practice is to reserve about 10% to 20% spare points [Inference]; follow the project specification.
4. **Fix the start addresses** manually where stability matters, so that adding modules later does not shift existing addresses.
5. **Align modules to convenient boundaries**, for example, start each module on a byte or word boundary, so bit addresses are easy to read.
6. **Leave space between machine sections** in the address map when the system is expected to expand.
7. **Decide the fail-safe and substitute-value policy** per module at design time.
8. **Plan for remote stations** by assigning address ranges per station.

---

### Programming Considerations

#### Using Symbolic Names

```iecst
(* The mapping table binds names to hardware; the logic uses names only *)
VAR
    PB_Start    AT %IX0.0 : BOOL;    (* Start pushbutton, NO *)
    PB_Stop     AT %IX0.1 : BOOL;    (* Stop pushbutton, NC *)
    Motor_Run   AT %QX0.1 : BOOL;    (* Motor contactor coil *)
END_VAR

Motor_Run := (PB_Start OR Motor_Run) AND PB_Stop;
```

The `AT` binding shown is IEC 61131-3 style. Platforms differ in syntax and in whether direct addresses are bound in a variable table, an I/O configuration, or an alias.

#### Reading and Writing Multiple Bits as a Word

Packing a byte or word is useful for status reporting or to exchange digital groups with another system.

```iecst
(* Illustrative: assemble eight status bits into a byte; type conversion syntax varies *)
statusByte := 0;
IF Motor_Run THEN statusByte := statusByte OR 16#01; END_IF;
IF Valve_Fill THEN statusByte := statusByte OR 16#02; END_IF;
IF LS_GateOpen THEN statusByte := statusByte OR 16#04; END_IF;
```

Alternatively, use a platform-provided bit-access syntax on a word variable, for example `statusWord.3` in IEC-style implementations that support it.

#### Indirect and Array Access

Some platforms allow indexed access to an array of I/O bits, which is useful for repeated stations:

```iecst
(* Illustrative: arrays of identical stations; array bound to I/O by configuration *)
FOR i := 1 TO 8 DO
    Station[i].Ready := (Station[i].PartPresent AND Station[i].ClampClosed);
END_FOR;
```

Indirect addressing tied directly to the physical address (computing an address at run time) can bypass cross-references and make the program harder to maintain. Use it with care and document the mapping assumptions.

#### Handling Active-Low (NC) Signals

Record in the tag description whether a signal is wired normally closed. A wire-break fail-safe design often uses NC contacts, so a TRUE value means "healthy" or "not pressed".

```iecst
(* PB_Stop is wired NC: TRUE = not pressed, FALSE = pressed or wire broken *)
stopActive := NOT PB_Stop;
```

#### Dealing with Forces and Overrides

When a point is forced in the engineering software, the program sees the forced value in the image regardless of the field state (for inputs), or the output is driven to the forced state regardless of program logic (for outputs). Forces should be tracked in the documentation and removed after commissioning, following site procedures.

---

### Commissioning the Mapping

1. **Verify the hardware configuration** matches the physical modules (type, revision, slot) and that the configuration is downloaded.
2. **Check module status** (no configuration or parameter errors) before testing points.
3. **Test inputs.** Actuate each sensor or switch, and confirm in the online view that the intended tag changes state. Check the module LED and the tag together.
4. **Test outputs.** Force or command each output with the process safe and personnel clear. Confirm the correct load responds. Remove the force afterward.
5. **Check normal state and polarity.** Confirm NO/NC wiring against the tag description.
6. **Check spare points** by verifying they are unused and labeled.
7. **Check remote stations** by confirming node identity, update, and failure behavior.
8. **Run the cross-reference** to confirm that every address in the I/O list is used once and in the intended way, and that no address is used by a competing driver.
9. **Document deviations** and update the I/O list, drawings, and program together.
10. **Archive the project** and the I/O list with a revision identifier.

---

### Module Replacement and Changes

| Situation | Addressing Impact | Action |
| --- | --- | --- |
| **Replace a module with an identical one** | Normally none | Install the same type and revision; verify configuration and parameters; check status |
| **Replace with a different type or revision** | Data size or layout may change | Update the hardware configuration; review start addresses; re-check tags |
| **Add a module** | Following addresses may shift | Fix start addresses beforehand; review the map |
| **Remove a module** | Gaps or shifts | Decide whether to keep the slot reserved or to repack addresses |
| **Move a module to another slot** | Addresses change under physical models | Update the configuration and aliases; retest |
| **Add or change a remote station** | New address ranges | Assign unused ranges; verify no overlap |
| **Firmware or profile update** | Data layout can change | Review release notes and verify mapping |

Some platforms support **automatic module replacement** or configuration restore from the controller or network. The behavior depends on the platform and the configuration. Verify that the replacement module's identity and parameters match.

---

### Common Addressing Errors

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Wrong device responds to an output | Terminal mapped to the wrong address or tag, or miswired | Compare the I/O list, drawings, and online monitor |
| Input changes but tag does not | Wrong address, wrong module start address, or force in place | Check the configuration, the symbol table, and the force table |
| Input appears on the wrong bit | Off-by-one numbering, octal versus decimal confusion, or swapped byte order | Check the numbering conventions and the byte order |
| All addresses shifted after adding a module | Automatic start address reassignment | Fix start addresses manually or update tags |
| Module fault after downloading | Configuration does not match the installed hardware | Compare type and revision; correct the configuration |
| Two functions affect the same output | Output written in more than one place (double coil) or two tasks writing the same address | Use cross-reference; consolidate writes into one location |
| Spare point behaves unexpectedly | A device was wired to a point labeled as spare | Update the I/O list and drawings |
| Remote I/O shows stale or zero data | Device offline, wrong node identity, or timeout | Check network status, device name or address, and cable |
| Mapping correct but process image reads wrong after update | Data size changed after profile or diagnostic setting change | Recheck start addresses and sizes |
| HMI reads the wrong value | HMI tag bound to an outdated address | Re-link the HMI tag to the current tag or address |
| Intermittent mismatch between I/O list and program | Documentation not updated after changes | Adopt a change-control process |

---

### Common Design Mistakes

1. Using raw absolute addresses throughout the program instead of symbolic names.
2. Not keeping the I/O list, electrical drawings, and program tags in sync.
3. Letting start addresses shift automatically when adding or removing modules.
4. Confusing zero-based and one-based numbering, or octal and decimal bit numbering.
5. Ignoring the byte order when combining bytes into words.
6. Writing the same output from several places in the program.
7. Failing to record whether a signal is wired NC or NO.
8. Not reserving spare points and address space for expansion.
9. Embedding hardware layout in tag names, such as `Input_5`.
10. Not rechecking addresses after a module profile or diagnostic setting change.
11. Leaving forces active after commissioning.
12. Neglecting to include diagnostic and status data in the address map.

---

### Design Checklist

1. Choose the addressing model supported by the platform and the project standard.
2. Define a naming convention for tags, aliases, and spare points.
3. Plan modules by voltage class, function, and zone, with spare capacity.
4. Calculate the data size of each module and set start addresses deliberately.
5. Fix start addresses where stability is required.
6. Build the I/O list with tag, address, module, terminal, device, and normal state.
7. Create the symbol table or alias tags, binding each hardware address once.
8. Record active-high or active-low behavior in each tag's description.
9. Verify remote stations, node identities, and data ranges.
10. Cross-check the program against the I/O list and electrical drawings.
11. Test every input and output during commissioning, and remove forces.
12. Place the I/O list, configuration, and program under revision control.

**Conclusion**

I/O addressing and mapping connect the physical world of terminals and modules to the memory that the program reads and writes. Understanding how the process image is organized, how start addresses and data sizes determine each point's location, and how symbolic names isolate the program from hardware changes lets engineers build projects that are easier to commission, maintain, and expand. Keeping the I/O list, the electrical drawings, and the program tags consistent, and rechecking the map after every hardware or configuration change, prevents many of the most common commissioning and maintenance errors. The platform's programming manual and the module documentation remain the authority for exact address formats and configuration behavior.

**Related Topics**

- Process image and scan cycle behavior
- Immediate (direct) I/O instructions
- Symbolic tags, aliases, and data types in IEC 61131-3
- Remote and distributed I/O configuration (device description files, node identity)
- Module status LEDs and diagnostics
- Fail-safe behavior and substitute values
- Forcing and online monitoring
- I/O list development and drawing standards
- HMI tag mapping and cross-system addressing
- Byte order and data alignment in industrial protocols