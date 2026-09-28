## Mitsubishi GX Works


### Overview

GX Works is Mitsubishi Electric's family of PLC programming software for the MELSEC series of controllers. It exists in two current major variants — GX Works2 and GX Works3 — targeting different MELSEC controller generations, alongside the older GX Developer/GX IEC Developer tools that preceded them.

### Product Family and Evolution

**Key Points**

- **GX Developer**: Mitsubishi's original, older PLC programming software for the MELSEC-A, QnA, and early Q series controllers, using primarily Ladder Diagram and Instruction List programming.
- **GX Works2**: The successor to GX Developer, supporting the MELSEC-Q series (including process/redundant CPUs), MELSEC-L series, and FX series (the compact/micro PLC family), unifying programming for these families into a single, more modern software environment.
- **GX Works3**: Mitsubishi's current-generation software specifically for the MELSEC iQ-R series (Mitsubishi's higher-performance, modular controller platform) and the newer MELSEC iQ-F series, introducing a more thoroughly IEC 61131-3-aligned programming environment compared to GX Works2.
- [Unverified] The exact current supported-hardware matrix and specific version numbers for GX Works2 and GX Works3 change with Mitsubishi's release cycle; current compatibility details should be verified against Mitsubishi Electric's official documentation for the specific controller family being programmed.

```mermaid
flowchart TD
    GXDeveloper[GX Developer - Legacy:
MELSEC-A, QnA, early Q series] --> GXWorks2[GX Works2:
Q series, L series, FX series]
    GXWorks2 -.parallel, not fully superseded.-> GXWorks3[GX Works3:
MELSEC iQ-R series, iQ-F series]
```

**Key Points**

- [Inference] Unlike some other vendors' PLC software transitions where a newer tool fully supersedes and replaces the older one, GX Works2 and GX Works3 continue to coexist because they target genuinely different controller hardware generations (Q/L/FX series versus the newer iQ-R/iQ-F platform) — a facility with a mix of older Q-series and newer iQ-R controllers would generally need both software packages installed rather than a single unified tool covering all Mitsubishi hardware.

### GX Works2: Architecture and Scope

**Key Points**

- GX Works2 provides a project-based environment supporting both the **Simple Project** mode (closer to the older GX Developer style, using device-based addressing similar to traditional Mitsubishi PLC conventions) and the **Structured Project** mode (a more IEC 61131-3-aligned approach with structured programming, labels, and function blocks).
- **Device-based addressing**: Traditional Mitsubishi PLC addressing uses device types and numbers (e.g., `X0` for an input, `Y0` for an output, `M0` for an internal relay/marker, `D0` for a data register) — this addressing convention is distinctive to the Mitsubishi MELSEC ecosystem and differs structurally from Siemens' `%I`/`%Q` notation or Rockwell's purely symbolic tag model.
- Supports the FX series (compact, cost-effective PLCs common in smaller machine-level applications), the L series (a mid-range, slot-based rack platform), and the Q series (Mitsubishi's higher-end modular rack system, including process and redundant CPU variants for more demanding applications).

```mermaid
flowchart LR
    GXWorks2[GX Works2] --> SimpleProject[Simple Project Mode:
Device-based addressing, traditional style]
    GXWorks2 --> StructuredProject[Structured Project Mode:
Labels, structured programming, function blocks]
```

### GX Works3: Architecture and Scope

**Key Points**

- GX Works3 was developed specifically for the **MELSEC iQ-R series**, Mitsubishi's modular, higher-performance controller platform designed for more demanding, integrated multi-discipline automation (combining PLC, motion control, and CNC functionality within a shared backplane architecture in the broader iQ Platform concept).
- GX Works3 is more thoroughly structured around IEC 61131-3 programming conventions from the outset, with a labels-first (symbolic) approach to variable naming, though device-based addressing (similar to GX Works2's traditional style) remains available for compatibility and specific use cases.
- [Inference] The architectural shift toward a more IEC 61131-3-aligned, labels-first approach in GX Works3 reflects a broader industry trend also visible in the tag-based/symbolic addressing evolution seen in Rockwell's Logix platform and Siemens' TIA Portal — moving away from raw device/address-based programming toward more abstracted, maintainable symbolic references as the primary approach, while retaining backward compatibility options.

```mermaid
flowchart TD
    iQR[MELSEC iQ-R Series] --> GXWorks3[GX Works3]
    iQF[MELSEC iQ-F Series] --> GXWorks3
    GXWorks3 --> Labels[Labels: Symbolic Variables - Primary Approach]
    GXWorks3 --> DeviceAddr[Device Addressing: Available for Compatibility]
```

### Programming Languages Supported

| Language | Typical Use |
| --- | --- |
| Ladder Diagram (LD) | Most common; discrete/relay-style control logic |
| Structured Text (ST) | Complex calculations, algorithmic logic, string/array handling |
| Function Block Diagram (FBD) | Signal processing chains, some PID/control loop configuration |
| Sequential Function Chart (SFC) | Sequential/step-based logic, aligning with the batch process control concepts covered previously |
| Structured Ladder / FBD-based structured programming | Available primarily in Structured Project mode (GX Works2) and as the general approach in GX Works3 |

**Key Points**

- [Confirmed] Ladder Diagram remains the most widely used programming language across the MELSEC ecosystem in practice, consistent with Ladder's broad popularity across essentially all major PLC platforms covered in this material, owing to its visual similarity to hardwired relay logic.

### Function Blocks and Reusable Logic

**Key Points**

- GX Works (both Works2 Structured Project mode and Works3) supports **Function Blocks (FBs)** as reusable, encapsulated logic units with defined input/output interfaces and internal/static variables — functionally analogous to Siemens Function Blocks, Rockwell Add-On Instructions, and Schneider Derived Function Blocks covered under the respective prior topics.
- [Inference] This consistent presence of an encapsulated, reusable function-block-style construct across every major PLC vendor's current software platform (Mitsubishi included) reflects the shared IEC 61131-3 heritage underlying modern PLC programming environments generally, even as each vendor applies distinct terminology, editor tooling, and packaging/distribution mechanisms for these reusable blocks.

**Example: Simple Function Block Concept (Structured Text style)**

```text
// Conceptual function block logic for a motor start/stop pattern
FUNCTION_BLOCK Motor_Start_Stop
VAR_INPUT
    Start_PB : BOOL;
    Stop_PB : BOOL;
    Overload_Fault : BOOL;
END_VAR
VAR_OUTPUT
    Motor_Run : BOOL;
END_VAR

Motor_Run := (Start_PB OR Motor_Run) AND NOT Stop_PB AND NOT Overload_Fault;

END_FUNCTION_BLOCK
```

### Task and Program Execution Model

**Key Points**

- MELSEC controllers programmed via GX Works organize execution around **program execution types** — including the main/scan program (executed cyclically each scan), initial execution programs (run once at startup), and interrupt-driven programs triggered by specific hardware or timer events.
- [Inference] This execution model serves the same fundamental scheduling purpose as the Task structures in Rockwell Studio 5000, the OB mechanism in Siemens STEP 7, and the Master/Fast Task structure in Schneider Control Expert — allowing different logic to run at different priorities and triggering conditions — again reflecting a common underlying industrial control requirement addressed with vendor-specific terminology.

### Networking and Communication

**Key Points**

- MELSEC controllers commonly communicate using **CC-Link** and **CC-Link IE** (Mitsubishi-originated industrial network protocols, with CC-Link IE representing the Ethernet-based evolution), alongside broader support for standard Ethernet-based protocols and Modbus for interoperability with third-party devices.
- [Inference] Similar to how Modbus's Schneider/Modicon origins give Schneider platforms particularly mature native Modbus integration, CC-Link's Mitsubishi origins mean MELSEC platforms and GX Works generally offer particularly mature, well-integrated native CC-Link support, though CC-Link has also become an internationally standardized open protocol used by other vendors' equipment to some extent.

### Simulation

**Key Points**

- GX Works includes simulation functionality (GX Simulator historically, with simulation capability integrated into the GX Works2/GX Works3 environments) allowing program logic to be tested against a simulated CPU without physical hardware, serving the same development/debugging purpose as the simulation tools covered under the other major PLC platforms.
- [Unverified] The specific current simulation tool name, integration method, and feature fidelity relative to actual MELSEC hardware should be verified against current Mitsubishi Electric documentation for the specific GX Works version and target controller family in use.

### FX Series: Compact/Micro PLC Context

**Key Points**

- The **FX series** represents Mitsubishi's compact, cost-effective PLC line, commonly used in smaller machine-level applications, and is programmed within GX Works2 alongside the larger Q/L series rack-based platforms.
- [Inference] Supporting both compact/micro PLCs (FX series) and larger modular rack-based systems (Q/L series) within the same GX Works2 software reflects a scalability consideration relevant to system integrators and machine builders who may deploy Mitsubishi hardware across a range of application sizes, from small standalone machines to larger, more complex process areas, using a consistent programming tool and skill set across that range.

### Comparative Summary: GX Works vs. Other Major PLC Platforms

| Characteristic | Mitsubishi GX Works2/3 | Siemens TIA Portal/STEP 7 | Rockwell Studio 5000 |
| --- | --- | --- | --- |
| Reusable custom logic | Function Block (FB) | Function Block (FB) with instance DB | Add-On Instruction (AOI) |
| Addressing style | Device-based (X/Y/M/D) traditional, or labels (symbolic) in structured/GX Works3 | Symbolic tags with underlying addressing | Tag-based exclusively |
| Native network protocol strength | CC-Link / CC-Link IE | PROFINET/PROFIBUS | EtherNet/IP (CIP) |
| Current-generation flagship platform | MELSEC iQ-R (via GX Works3) | S7-1500 (via TIA Portal) | ControlLogix (via Studio 5000) |
| Compact/micro PLC family | FX series (via GX Works2) | S7-1200 (via TIA Portal) | Micro800 series (via Connected Components Workbench, a separate Rockwell tool) |

[Inference] As with the other vendor platforms covered previously, GX Works reflects the same general IEC 61131-3 conceptual foundation — encapsulated reusable logic blocks, task/scan-based execution scheduling, and a choice between address-based and symbolic programming styles — implemented with Mitsubishi-specific terminology, addressing conventions, and native protocol ecosystem.

**Next Steps**

- Device-based addressing conventions (X/Y/M/D and related device types) in depth for MELSEC platforms
- GX Works3 label-based structured programming compared to GX Works2 Structured Project mode
- CC-Link and CC-Link IE network configuration and integration with third-party devices
- MELSEC iQ-R multi-discipline platform architecture (PLC, motion, and CNC integration)
- FX series compact PLC application patterns and GX Works2 project setup for smaller machines