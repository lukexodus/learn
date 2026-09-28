## Schneider Electric EcoStruxure and Unity Pro


### Overview

Schneider Electric's PLC programming ecosystem centers on EcoStruxure Control Expert (the current name for the software historically known as Unity Pro), used to program the Modicon family of controllers (M340, M580, M580 Safety, Momentum, Quantum). EcoStruxure itself is Schneider Electric's broader architectural and digital platform branding, spanning far beyond PLC programming alone, with Control Expert representing the specific PLC programming component within that broader ecosystem.

### Relationship Between Unity Pro and EcoStruxure Control Expert

**Key Points**

- **Unity Pro** was the original name of Schneider Electric's IEC 61131-3 programming software for Modicon PLCs, introduced as a unifying replacement for earlier, separate Modicon programming tools (such as Concept and ProWORX, which addressed different legacy Modicon PLC families).
- Schneider Electric later rebranded Unity Pro as **EcoStruxure Control Expert**, aligning the product naming with the company's broader EcoStruxure architecture branding, while retaining substantial continuity in the underlying programming environment, project structure, and IEC 61131-3 language support.
- [Unverified] The exact scope of functional changes introduced alongside the rebranding (versus a naming change applied to a largely continuous product) varies by release, and current feature specifics should be verified against Schneider Electric's official Control Expert documentation.

```mermaid
flowchart TD
    Concept[Concept - Legacy Quantum/Compact Programming] --> UnityPro[Unity Pro]
    ProWORX[ProWORX - Legacy Modicon 984 Programming] --> UnityPro
    UnityPro --> ControlExpert[EcoStruxure Control Expert - Current Name]
    ControlExpert --> M340[Modicon M340]
    ControlExpert --> M580[Modicon M580]
    ControlExpert --> M580Safety[Modicon M580 Safety]
    ControlExpert --> Quantum[Modicon Quantum]
```

### EcoStruxure as a Broader Platform Concept

**Key Points**

- **EcoStruxure** is Schneider Electric's overarching architecture and platform branding, encompassing not only PLC programming (Control Expert) but also energy management, building automation, and broader IoT/cloud-connected asset management offerings across Schneider's full product portfolio.
- Within the specific context of PLC programming and industrial automation, the relevant EcoStruxure component is **EcoStruxure Control Expert** (PLC logic programming) alongside related tools such as **EcoStruxure Machine Expert** (Schneider's programming environment specifically oriented toward Modicon M221/M241/M251/M262 machine-level controllers, distinct from Control Expert's target hardware).
- [Inference] Because EcoStruxure spans such a broad range of products and use cases, the specific software tool relevant to a given PLC programming task depends on which Modicon controller family is being targeted — Control Expert for the larger M340/M580/Quantum platform, versus Machine Expert for the smaller, machine-level controller families — rather than a single unified tool covering all Schneider PLC hardware.

```mermaid
flowchart LR
    EcoStruxure[EcoStruxure - Overarching Platform Brand] --> ControlExpert[EcoStruxure Control Expert:
M340/M580/Quantum PLCs]
    EcoStruxure --> MachineExpert[EcoStruxure Machine Expert:
M221/M241/M251/M262 Controllers]
    EcoStruxure --> Other[Other EcoStruxure Domains:
Energy Management, Building Automation, etc.]
```

### Project Structure in Control Expert

**Key Points**

- A Control Expert project is organized around **program sections**, **derived function blocks (DFBs)**, and **elementary function blocks (EFBs)**, structured within a project tree alongside hardware configuration for the target Modicon rack and I/O modules.
- **Sections** are the primary logic containers, each written in a single IEC 61131-3 language, and can be organized into a hierarchical task structure for execution scheduling — conceptually parallel to routines within tasks in the Rockwell Studio 5000 model, or programs within OBs in the Siemens STEP 7 model.
- **Derived Function Blocks (DFBs)**: User-created, reusable function blocks with encapsulated logic and local/instance data — functionally and conceptually analogous to Siemens Function Blocks (FBs) and Rockwell Add-On Instructions (AOIs), representing a consistent cross-vendor pattern of encapsulated, reusable, instance-based custom logic blocks.
- **Elementary Function Blocks (EFBs)**: Built-in, vendor-provided function blocks (timers, counters, PID blocks, communication blocks) provided as part of the standard Control Expert library.

```mermaid
flowchart TD
    MasterTask[Master Task] --> Section1[Section: Motor Control]
    MasterTask --> Section2[Section: Alarm Handling]
    Section1 --> DFB1[DFB: Motor_Start_Stop Instance 1]
    Section1 --> DFB2[DFB: Motor_Start_Stop Instance 2]
    Section2 --> EFB1[EFB: Standard Timer Block]
```

### Task Execution Model

**Key Points**

- Control Expert organizes execution around **Master Tasks** (the primary cyclic execution task, analogous to a continuous/periodic task in Studio 5000 or OB1 in STEP 7) and **Fast Tasks** (higher-priority, more frequently executed tasks for time-critical logic), alongside event-driven tasks triggered by specific I/O or communication events.
- [Inference] This Master/Fast task structure serves the same fundamental purpose as the Task scheduling mechanisms in both Studio 5000 (Continuous/Periodic/Event Tasks) and STEP 7 (cyclic and interrupt OBs) — allowing different portions of the control logic to execute at different priorities and intervals appropriate to their timing requirements — reflecting a common underlying industrial control need addressed with vendor-specific terminology and implementation.

### Programming Languages Supported

| Language | Control Expert Terminology | Typical Use |
| --- | --- | --- |
| Ladder Diagram | LD | Discrete/relay-style control logic |
| Function Block Diagram | FBD | Signal processing, PID loop configuration |
| Structured Text | ST | Complex algorithms, data manipulation |
| Instruction List | IL | Low-level instruction-based logic (legacy-oriented) |
| Sequential Function Chart | SFC | Sequential/step-based batch and machine sequencing logic |

**Key Points**

- [Confirmed] Control Expert's support for all five IEC 61131-3 languages (LD, FBD, ST, IL, SFC) reflects Schneider Electric's general adherence to the IEC 61131-3 standard, consistent with the same standard referenced under Siemens STEP 7 and Rockwell Studio 5000 coverage, though the specific editor interfaces, debugging tools, and vendor-specific extensions differ between platforms.

**Example: SFC Section Concept for a Simple Batch-Style Sequence**

```text
// Conceptual SFC step/transition description (SFC is graphical; described here in text form)
Step 1: Open_Feed_Valve
  Action: Feed_Valve := TRUE;
  Transition to Step 2: Feed_Valve_Confirmed = TRUE

Step 2: Start_Agitator
  Action: Agitator_Run := TRUE;
  Transition to Step 3: Agitator_Running_Feedback = TRUE

Step 3: Heat_Phase
  Action: Heater_Enable := TRUE;
  Transition to Step 4: Temp_PV >= Target_Temp
```

This SFC sequencing pattern directly parallels the ISA-88 phase logic and Sequential Function Chart concepts covered under batch process control, illustrating that the underlying sequencing concept is consistent across platforms even as the specific software environment differs.

### Variable and Data Management

**Key Points**

- Control Expert supports both **located variables** (directly mapped to physical I/O addresses, using Schneider's `%I`, `%Q`, `%M` addressing notation) and **unlocated variables** (symbolic variables not tied to a specific physical memory address, managed by the compiler).
- Supported data types include elementary types (`BOOL`, `INT`, `DINT`, `REAL`, `TIME`) and derived/structured types (`ARRAY`, `STRUCT`, and user-defined **Derived Data Types (DDTs)**).
- [Inference] The combination of located and unlocated variable support allows a project to directly reference specific physical I/O points where necessary (e.g., for hardware commissioning and troubleshooting) while also supporting a more abstracted, symbolic programming style for internal logic variables not tied to physical addresses — a flexibility point shared conceptually with the tag-based and address-based addressing options available across other major PLC platforms.

### Communication and Networking

**Key Points**

- Modicon PLCs programmed via Control Expert commonly communicate over **Modbus TCP/IP** (a widely used, Schneider-originated but now open industrial protocol) and **EtherNet/IP**, alongside legacy **Modbus RTU (serial)** support for older field devices.
- [Inference] Modbus's origin as a Schneider Electric (originally Modicon) protocol means Modicon PLCs and Control Expert generally offer particularly mature, well-integrated native Modbus support, though Modbus itself has become a widely adopted open standard used extensively across many other PLC vendors' platforms as well, not exclusively within the Schneider ecosystem.

### Simulation

**Key Points**

- Control Expert includes a PLC simulation mode allowing program logic to be tested against a simulated controller without physical hardware, serving the same general development and debugging purpose as Siemens PLCSIM and Rockwell's Logix Emulate offerings.
- [Unverified] The specific simulation tool name, licensing model, and feature fidelity relative to actual Modicon hardware behavior should be verified against current Schneider Electric documentation for the specific Control Expert version in use.

### M580 Safety and Safety Programming

**Key Points**

- The **Modicon M580 Safety** controller extends the standard M580 platform with certified safety functionality, programmed within the same Control Expert environment using a certified subset of languages and function blocks, following the same general safety PLC principles (certified logic solver, restricted programming environment, fail-safe design) covered under safety PLCs previously.
- [Inference] This integrated safety-and-standard-logic-within-one-environment approach parallels Rockwell's GuardLogix architecture and Siemens' F-series safety CPU integration within TIA Portal, reflecting a broadly consistent industry trend toward unified engineering environments that accommodate both standard and certified safety logic within the same overall project structure, even though each vendor implements the certified restrictions and safety-specific tooling differently.

### Comparative Summary: Control Expert vs. STEP 7 vs. Studio 5000

| Characteristic | EcoStruxure Control Expert (Schneider) | TIA Portal / STEP 7 (Siemens) | Studio 5000 (Rockwell) |
| --- | --- | --- | --- |
| Reusable custom logic block | Derived Function Block (DFB) | Function Block (FB) with instance DB | Add-On Instruction (AOI) |
| Built-in library blocks | Elementary Function Block (EFB) | Standard library FBs/FCs | Built-in instructions |
| Primary task structure | Master Task / Fast Task | OB (cyclic, interrupt) | Continuous / Periodic / Event Task |
| Addressing style | Located (%I/%Q/%M) and unlocated symbolic variables | Symbolic tags with underlying addressing | Tag-based exclusively |
| Native protocol strength | Modbus TCP/RTU (originated as Modicon protocol) | PROFINET/PROFIBUS | EtherNet/IP (CIP) |

[Inference] Across all three platforms, the same underlying IEC 61131-3 conceptual foundations (reusable function-block-style logic, task-based scheduling, symbolic addressing) are implemented with vendor-specific terminology, editor interfaces, and native protocol ecosystems — reflecting a converged industry standard base with differentiated commercial implementations.

**Next Steps**

- Derived Function Block (DFB) design and library standardization practices in Control Expert
- Modbus TCP/RTU protocol details and Modicon-specific implementation characteristics
- Modicon M580 Safety programming and certified function block restrictions
- EcoStruxure Machine Expert for M221/M241/M251/M262 machine-level controllers as a related but distinct tool
- SFC-based sequencing implementation for batch and machine cycle logic in Control Expert