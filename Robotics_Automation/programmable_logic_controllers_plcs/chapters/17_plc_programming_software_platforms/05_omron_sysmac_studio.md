## Omron Sysmac Studio


### Overview

Sysmac Studio is Omron's unified engineering software for its Sysmac automation platform, integrating PLC programming, motion control configuration, and HMI development within a single environment. It targets Omron's NJ, NX, and NY series machine automation controllers, representing Omron's approach to consolidating what were historically separate programming tools for PLC and motion control into one platform.

### The Sysmac Platform Concept

**Key Points**

- **Sysmac** is Omron's overarching platform branding for a unified control architecture combining logic control (PLC-equivalent functionality), motion control, and safety control within a common controller hardware and software environment — Sysmac Studio is the single software tool used to program and configure all of these disciplines together.
- This unified approach contrasts with the traditional industry pattern (visible to varying degrees in the Siemens, Rockwell, Schneider, and Mitsubishi ecosystems covered previously) of using separate software tools for PLC logic, motion control, and drives — Omron's design intent is that a machine builder configures logic, motion, and safety for a single machine within one project and one software application.
- [Inference] This single-tool, multi-discipline integration is positioned as a differentiator specifically for machine builders needing tightly coordinated motion and logic control (e.g., packaging, pick-and-place, or robotics-adjacent applications), where the overhead of coordinating separate PLC and motion programming tools and their respective project files could otherwise introduce integration complexity.

```mermaid
flowchart TD
    SysmacStudio[Sysmac Studio - Single Software Environment] --> Logic[PLC Logic Programming]
    SysmacStudio --> Motion[Motion Control Configuration]
    SysmacStudio --> Safety[Safety Control Programming]
    SysmacStudio --> HMI[HMI Development - NA series terminals]
    Logic --> NJ[NJ Series Controllers]
    Motion --> NJ
    Logic --> NX[NX Series Controllers]
    Motion --> NX
    Logic --> NY[NY Series - Software-based/PC Controller]
```

### Controller Family Targeted by Sysmac Studio

**Key Points**

- **NJ series**: Machine automation controllers combining logic and motion control in a single CPU, positioned as Omron's mainstream machine controller platform.
- **NX series**: A more modular, higher-performance evolution of the NJ concept with an expanded I/O and safety module ecosystem (NX I/O), generally positioned for larger or more complex machine architectures.
- **NY series**: A software-based (IPC/PC-based) controller running the same Sysmac control engine on industrial PC hardware rather than a dedicated PLC form factor, intended for applications benefiting from PC-level processing power or integration with vision/other PC-native software.
- [Unverified] The precise current positioning, performance tiering, and specific feature differentiation between NJ, NX, and NY series controllers evolves with Omron's product roadmap; current specifics should be verified against Omron's official Sysmac platform documentation.

### Project Structure

**Key Points**

- A Sysmac Studio project integrates **POUs (Program Organization Units)** — Programs, Function Blocks, and Functions, consistent with standard IEC 61131-3 terminology — alongside **axis/motion configuration**, **safety configuration** (for Sysmac's integrated safety functionality), and I/O mapping, all within one project tree.
- **Programs** are assigned to **Tasks**, which define execution priority and periodicity — conceptually parallel to the Task structures covered under Rockwell Studio 5000 and the Master/Fast Task model under Schneider Control Expert, reflecting the same general industry need for priority-based execution scheduling.

```mermaid
flowchart TD
    PrimaryTask[Primary Periodic Task] --> Program1[Program: Main Logic]
    PrimaryTask --> Program2[Program: Motion Sequencing]
    Program1 --> FB1[Function Block Instance]
    Program1 --> Fn1[Function Call]
    SafetyTask[Safety Task] --> SafetyProgram[Safety Program]
```

### IEC 61131-3 Compliance

**Key Points**

- Sysmac Studio is built around thorough IEC 61131-3 compliance, supporting Ladder Diagram (LD), Structured Text (ST), Function Block Diagram (FBD), and Sequential Function Chart (SFC), consistent with the same standard referenced across the Siemens, Rockwell, Schneider, and Mitsubishi platforms covered previously.
- [Confirmed] Omron has positioned Sysmac's programming environment and its NJ/NX controller instruction set specifically around close IEC 61131-3 standard alignment, including PLCopen motion control function block standardization (covered below), as part of its overall platform design philosophy, though specific instruction set details and vendor extensions should be verified against Omron's current programming reference documentation.

### PLCopen Motion Control Function Blocks

**Key Points**

- Motion control programming in Sysmac Studio is based on the **PLCopen Motion Control** function block specification, a vendor-neutral standard defining a common set of function blocks (e.g., `MC_Power`, `MC_Home`, `MC_MoveAbsolute`, `MC_MoveVelocity`) for controlling servo axes.
- [Inference] Using the PLCopen standard function block interface for motion control (rather than a fully proprietary motion instruction set) is intended to make motion programming concepts and function block usage patterns more portable and familiar to engineers who have worked with motion control on other PLCopen-compliant platforms, even though the underlying servo drive hardware and specific tuning parameters remain vendor-specific to Omron's servo product line.

```mermaid
flowchart LR
    MC_Power[MC_Power: Enable Axis] --> MC_Home[MC_Home: Home Axis]
    MC_Home --> MC_MoveAbsolute[MC_MoveAbsolute: Move to Position]
    MC_MoveAbsolute --> MC_MoveVelocity[MC_MoveVelocity: Velocity Move]
```

**Example: Conceptual PLCopen-Style Motion Sequencing (Structured Text)**

```text
// Conceptual motion sequencing using PLCopen-style function blocks
MC_Power_Axis1(Axis := Axis1, Enable := TRUE);

IF Axis1.Status.PowerOn AND NOT Axis1.Status.Homed THEN
    MC_Home_Axis1(Axis := Axis1, Execute := TRUE);
END_IF;

IF Axis1.Status.Homed AND Start_Move_Command THEN
    MC_MoveAbsolute_Axis1(
        Axis := Axis1,
        Execute := TRUE,
        Position := Target_Position,
        Velocity := Move_Velocity
    );
END_IF;
```

### EtherCAT as the Native Motion/I/O Network

**Key Points**

- Sysmac controllers commonly use **EtherCAT** as the primary high-speed network for connecting servo drives and distributed I/O, chosen for its deterministic, low-latency real-time communication characteristics important for coordinated multi-axis motion control.
- [Inference] EtherCAT's deterministic timing characteristics are particularly relevant to the tightly-coordinated logic-and-motion integration that Sysmac Studio's unified programming environment is designed to support — coordinating multiple servo axes with tight synchronization generally benefits from a network protocol specifically engineered for low-jitter, high-determinism communication, which is a key reason EtherCAT is commonly paired with integrated motion controller platforms industry-wide, not exclusively within the Omron ecosystem.

### Integrated Safety Functionality

**Key Points**

- Sysmac's integrated safety approach allows safety-rated logic (following the general safety PLC principles covered previously — certified logic solver, restricted/certified programming subset, fail-safe design) to be configured within the same Sysmac Studio project as standard logic and motion control, using Omron's NX safety I/O modules and safety CPU functionality.
- [Inference] This integrated safety-and-standard-and-motion approach within a single software environment reflects the same general industry trend toward unified engineering platforms observed in Rockwell's GuardLogix, Siemens' F-series safety CPU integration within TIA Portal, and Schneider's M580 Safety within Control Expert — each vendor implementing a broadly similar architectural philosophy (certified safety logic coexisting with standard logic in one project) with vendor-specific certified tooling and restrictions.

### Simulation

**Key Points**

- Sysmac Studio includes simulation capability allowing logic and, notably, motion sequences to be tested and visualized (including 3D motion simulation in some configurations) without requiring physical servo hardware — this motion-specific simulation capability is a natural extension of the platform's integrated logic-and-motion design philosophy.
- [Unverified] The specific fidelity, licensing, and feature scope of Sysmac Studio's simulation functionality (particularly any 3D/kinematic simulation capability) should be verified against current Omron documentation, as this is an area of more differentiated, platform-specific tooling compared to the more generic logic-only simulation offered by some other vendors' basic PLC simulators.

### Variable and Data Management

**Key Points**

- Sysmac Studio uses a fully symbolic, tag/variable-based programming approach (global variables and POU-local variables), without reliance on raw device-address-based programming as a primary method — positioning it architecturally closer to Rockwell's tag-based Logix model than to the traditional device-address conventions historically used in Mitsubishi's GX Works ecosystem.
- Supported data types include standard IEC 61131-3 elementary types (`BOOL`, `INT`, `DINT`, `REAL`, `LREAL`) and derived/structured types (`STRUCT`, `ARRAY`, user-defined data types), consistent with the general IEC 61131-3 data typing model shared across the other platforms covered previously.

### Comparative Summary: Sysmac Studio vs. Other Major PLC Platforms

| Characteristic | Omron Sysmac Studio | Siemens TIA Portal | Rockwell Studio 5000 |
| --- | --- | --- | --- |
| Primary integration focus | Logic + Motion + Safety in one tool | Logic + HMI + Drives in one tool | Primarily logic-focused; HMI more separate |
| Motion control standard | PLCopen Motion Control function blocks | Siemens-specific motion function blocks (with some PLCopen alignment) | Rockwell-specific motion instructions (with some PLCopen alignment) |
| Native motion/I/O network | EtherCAT | PROFINET (with PROFIdrive for motion) | EtherNet/IP (Rockwell also supports Kinetix EtherCAT for some motion products) |
| Addressing style | Fully symbolic variables | Symbolic tags with underlying addressing | Tag-based exclusively |

[Inference] Sysmac Studio's design emphasis on tight logic-motion-safety integration within a single tool, combined with its EtherCAT-centric and PLCopen-standardized motion approach, positions it somewhat distinctly among the major PLC platforms covered in this material — while all platforms share the common IEC 61131-3 foundation, Omron's specific architectural choices reflect a particular emphasis on machine automation applications where coordinated motion control is a central requirement, rather than being a general-purpose choice equally suited to every industrial control application type (e.g., large-scale process control, where the other platforms' broader I/O and network ecosystems may be more established).

**Next Steps**

- PLCopen Motion Control function block library in depth: homing, positioning, and velocity control patterns
- EtherCAT network configuration and distributed clock synchronization for coordinated multi-axis motion
- NX-series integrated safety configuration and certified function block usage
- NJ vs. NX vs. NY controller selection criteria for different machine automation application scales
- Sysmac Studio 3D motion simulation workflow for offline commissioning and cycle time validation