## CODESYS and Vendor-Neutral Platforms


### Overview

CODESYS is a vendor-neutral, IEC 61131-3 programming environment developed by CODESYS GmbH (formerly 3S-Smart Software Solutions) that is licensed and embedded by numerous PLC hardware manufacturers rather than tied to a single vendor's controller hardware. This contrasts fundamentally with the vendor-specific platforms covered previously (Siemens TIA Portal, Rockwell Studio 5000, Schneider Control Expert, Mitsubishi GX Works, Omron Sysmac Studio), each of which programs only that vendor's own controller hardware.

### The Vendor-Neutral Licensing Model

**Key Points**

- CODESYS GmbH does not manufacture PLC hardware itself; instead, it licenses its programming environment and runtime system to third-party hardware manufacturers, who integrate the CODESYS runtime onto their own controller hardware and often customize or extend the development environment with device-specific configuration tools.
- This licensing model means the same core CODESYS development environment, programming languages, and general project structure are shared across many otherwise-unrelated hardware brands — a significant architectural difference from the single-vendor tools covered previously, where the software and hardware come from the same company and are co-developed together.
- [Inference] Because many different hardware manufacturers license and customize CODESYS independently, the specific device drivers, target-specific configuration screens, and available hardware-specific function blocks can vary meaningfully between different CODESYS-based products from different manufacturers, even though the core IEC 61131-3 language editors and general programming approach remain consistent.

```mermaid
flowchart TD
    CODESYS[CODESYS Core Development Environment] --> Vendor1[Manufacturer A's PLC Hardware]
    CODESYS --> Vendor2[Manufacturer B's PLC Hardware]
    CODESYS --> Vendor3[Manufacturer C's PLC Hardware]
    CODESYS --> SoftPLC[Soft-PLC / Industrial PC Runtime]
```

**Key Points**

- [Unverified] The specific current list of hardware manufacturers licensing CODESYS, and which of their product lines use it, is extensive and changes over time as manufacturers adopt or discontinue CODESYS-based offerings; current adoption details should be verified against CODESYS GmbH's published partner/manufacturer information or the specific hardware vendor's own documentation.

### Why Vendor-Neutral Platforms Exist

**Key Points**

- Smaller or specialized hardware manufacturers, who may not have the resources to develop and maintain a full proprietary IEC 61131-3 programming environment comparable to the major vendors' offerings, can instead license an established, mature platform like CODESYS and focus their own engineering effort on hardware design and manufacturing.
- [Inference] This arrangement allows a smaller manufacturer's customers to benefit from a feature-rich, actively maintained programming environment (multiple IEC 61131-3 languages, established debugging tools, an existing user base and training ecosystem) that would be difficult and costly for the hardware manufacturer to replicate independently, while the manufacturer differentiates its product primarily through hardware capability, price, or a specific application niche rather than through proprietary software development.
- CODESYS is also used as the basis for **Soft-PLC** implementations, where the CODESYS runtime executes on a general-purpose industrial PC or embedded Linux/Windows system rather than dedicated PLC hardware, enabling PLC-style control on non-traditional computing platforms.

### Programming Languages and IEC 61131-3 Compliance

**Key Points**

- CODESYS provides all five IEC 61131-3 languages: Ladder Diagram (LD), Function Block Diagram (FBD), Structured Text (ST), Instruction List (IL), and Sequential Function Chart (SFC), following the same standard referenced across every vendor platform covered previously.
- [Confirmed] CODESYS is widely recognized within the industrial automation industry as one of the most complete and standards-compliant implementations of IEC 61131-3, and is frequently used as a reference implementation point of comparison when discussing IEC 61131-3 conformance generally, though exact conformance details for any specific CODESYS version should be verified against the official IEC 61131-3 conformance documentation CODESYS GmbH publishes.
- CODESYS also supports **Continuous Function Chart (CFC)**, a free-form graphical variant of Function Block Diagram allowing function blocks to be placed and wired without the row/column grid constraints of standard FBD — this is a CODESYS-specific extension beyond the core IEC 61131-3 language set.

### Project Structure

**Key Points**

- A CODESYS project is organized around **POUs (Program Organization Units)** — Programs, Function Blocks, and Functions — consistent with standard IEC 61131-3 terminology, alongside device configuration trees describing the specific target hardware's I/O modules and network configuration.
- **Global Variable Lists (GVLs)** provide project-wide symbolic variable declarations, while POU-local variables remain scoped to their owning Program/Function Block/Function — a structure conceptually consistent with the global/local tag scoping patterns seen across the vendor-specific platforms covered previously.

```mermaid
flowchart TD
    Project[CODESYS Project] --> POUs[Program Organization Units]
    Project --> DeviceTree[Device Configuration Tree]
    Project --> GVL[Global Variable Lists]
    POUs --> Programs[Programs]
    POUs --> FunctionBlocks[Function Blocks]
    POUs --> Functions[Functions]
    DeviceTree --> IOModules[I/O Module Configuration]
    DeviceTree --> Network[Network/Fieldbus Configuration]
```

**Example: Simple Function Block (Structured Text)**

```text
FUNCTION_BLOCK FB_MotorStartStop
VAR_INPUT
    xStart : BOOL;
    xStop : BOOL;
    xOverload : BOOL;
END_VAR
VAR_OUTPUT
    xRun : BOOL;
END_VAR

xRun := (xStart OR xRun) AND NOT xStop AND NOT xOverload;

END_FUNCTION_BLOCK
```

[Inference] Note the Hungarian-notation-style variable prefixing (`x` for BOOL) shown here — this reflects a common CODESYS community coding convention rather than a language requirement; naming conventions vary by organization and are not enforced by the IEC 61131-3 standard or CODESYS itself.

### Task Configuration

**Key Points**

- CODESYS uses a **Task Configuration** editor to assign Programs to Tasks with defined execution type (cyclic, freewheeling, or event-triggered) and priority — conceptually parallel to the task scheduling mechanisms covered under Rockwell Studio 5000, Schneider Control Expert, and Omron Sysmac Studio, reflecting the same underlying industrial control scheduling need addressed consistently across the industry regardless of the specific vendor or platform.

### CODESYS Fieldbus and Network Support

**Key Points**

- CODESYS provides broad, standards-based fieldbus and network support including EtherCAT, PROFINET, Modbus TCP/RTU, CANopen, and OPC UA (both as client and server), reflecting its position as a general-purpose, hardware-manufacturer-agnostic platform intended to interoperate across the wide variety of field devices and networks a diverse range of licensing hardware manufacturers' customers might need.
- [Inference] This breadth of native protocol support (rather than a single dominant "native" protocol strongly associated with one specific hardware family, as seen with Siemens/PROFINET, Rockwell/EtherNet-IP, Schneider/Modbus, Mitsubishi/CC-Link, or Omron/EtherCAT) is a natural consequence of CODESYS's vendor-neutral positioning — since its licensing hardware manufacturers serve varied markets and network ecosystems, the platform itself needs to remain broadly protocol-agnostic rather than favoring one particular network standard.

### CODESYS Motion Control (PLCopen)

**Key Points**

- CODESYS implements the same **PLCopen Motion Control** function block specification referenced under Omron Sysmac Studio (e.g., `MC_Power`, `MC_Home`, `MC_MoveAbsolute`), providing vendor-neutral, standards-based motion control programming for CODESYS-based hardware that includes servo/motion capability.
- [Inference] Because both Omron's Sysmac Studio and CODESYS independently implement the same PLCopen Motion Control standard, motion programming concepts and function block usage patterns learned on one platform are, to a significant degree, transferable to the other — this is a specific, concrete illustration of how shared vendor-neutral standards (PLCopen, IEC 61131-3) reduce platform lock-in and ease cross-platform skill transfer, which is a commonly cited practical benefit of standards-based platforms generally.

### Simulation

**Key Points**

- CODESYS provides an integrated simulation mode allowing logic to be tested against a simulated runtime without physical target hardware, serving the same development/debugging purpose as the simulation tools covered under each vendor-specific platform previously discussed.

### CODESYS Safety

**Key Points**

- **CODESYS Safety** is a certified extension providing IEC 61508-certified safety programming capability within the same general CODESYS development environment, following the same overall safety PLC principles (certified logic solver, restricted/certified language subset, fail-safe design) covered under safety PLCs previously, but implemented in a way that specific hardware manufacturers can integrate into their own CODESYS-based safety controller products.
- [Unverified] The specific certification scope, supported safety function blocks, and which hardware manufacturers' CODESYS-based products include CODESYS Safety certification should be verified against the specific hardware manufacturer's documentation, since safety certification in this vendor-neutral licensing model is generally tied to the specific certified hardware/runtime combination rather than to CODESYS software alone.

### Comparison: Vendor-Neutral vs. Vendor-Specific Platforms

| Characteristic | CODESYS (Vendor-Neutral) | Vendor-Specific Platforms (Siemens/Rockwell/Schneider/Mitsubishi/Omron) |
| --- | --- | --- |
| Hardware relationship | Licensed to many independent manufacturers | Co-developed by and exclusive to a single hardware vendor |
| Skill transferability | High — same environment across many hardware brands | Platform-specific — skills transfer partially via shared IEC 61131-3 concepts, not directly via tooling |
| Native protocol ecosystem | Broad, general-purpose (no single dominant native protocol) | Typically one strongly favored native protocol tied to the vendor's own hardware ecosystem |
| Hardware-specific optimization | Varies by licensing manufacturer's integration depth | Generally tightly optimized, since software and hardware are co-developed |
| Typical target market | Smaller/specialized manufacturers, soft-PLC/IPC applications, OEM machine builders | Broad industrial base across all facility sizes, often with strong incumbent presence in specific industries/regions |

**Key Points**

- [Inference] The choice between a vendor-neutral platform like CODESYS and a major vendor-specific platform often reflects considerations beyond pure programming environment features — including existing organizational familiarity and installed base with a specific vendor, availability of local technical support and integration expertise, specific hardware performance or I/O density requirements, and the particular network/protocol ecosystem already in use at a facility — rather than the programming environment itself being the primary deciding factor in most industrial procurement decisions.

### Other Vendor-Neutral and Open Ecosystem Considerations

**Key Points**

- Beyond CODESYS, the broader industrial automation landscape includes other IEC 61131-3-based or open-ecosystem approaches (such as various open-source soft-PLC projects and other commercially licensed runtime environments), though CODESYS represents by far the most widely adopted vendor-neutral commercial platform in current industrial practice.
- [Speculation] The continued growth of Industry 4.0/IIoT architectures, which often emphasize interoperability, open standards, and integration with non-traditional computing platforms (edge devices, cloud connectivity), may further favor vendor-neutral, broadly protocol-agnostic platforms like CODESYS in certain emerging application areas — though this represents a general industry trend observation rather than a certain trajectory, and established vendor-specific platforms continue to dominate large portions of the traditional industrial control market and are themselves actively adding similar IIoT and open-connectivity capabilities.

**Next Steps**

- IEC 61131-3 language conformance details and CODESYS-specific extensions (Continuous Function Chart, etc.)
- CODESYS Task Configuration and multi-core/multi-task execution scheduling in depth
- PLCopen Motion Control function block library as implemented across CODESYS-based hardware
- CODESYS Safety certification scope and hardware manufacturer integration patterns
- OPC UA client/server configuration within CODESYS for IIoT and higher-level system integration