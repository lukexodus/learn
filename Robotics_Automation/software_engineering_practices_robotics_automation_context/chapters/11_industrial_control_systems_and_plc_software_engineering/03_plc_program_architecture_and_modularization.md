## PLC Program Architecture and Modularization


### Overview

PLC program architecture concerns how logic is organized into Program Organization Units (POUs — Programs, Function Blocks, and Functions, standardized under IEC 61131-3), how those units are mapped to execution tasks, and how the overall codebase is structured to be maintainable, testable, and safe to modify as a system grows. Unlike general-purpose software, PLC architecture must also account for the cyclic scan execution model, deterministic timing requirements, and the operational reality that changes are often made online, on running equipment.

### The Scan Cycle as an Architectural Constraint

All PLC architecture decisions are shaped by the underlying scan-cycle execution model: inputs are read, logic executes once through, outputs are written, and the cycle repeats. Two direct architectural implications:

- **Execution order matters**: POUs called earlier in a scan see values computed later in that same scan only from the *previous* cycle, not the current one. Data dependencies between POUs must be understood in terms of call order, not just logical relationship.
- **No implicit persistence for local variables in Functions**: only `FUNCTION_BLOCK` instances and `PROGRAM`-scope/global variables retain state between scans, which is a primary driver for choosing function blocks over functions when state must persist.

### Layered Architecture Pattern

A common, well-established architectural pattern for PLC programs organizes logic into layers by responsibility:

```mermaid
flowchart TD
    subgraph L1["Layer 1: I/O Abstraction (svg_diagram omitted - text label)"]
        A["Raw I/O mapping, scaling, debouncing"]
    end
    subgraph L2["Layer 2: Device/Equipment Control"]
        B["Motor, valve, sensor function blocks"]
    end
    subgraph L3["Layer 3: Sequence/Process Control"]
        C["State machines, SFC-based sequencing"]
    end
    subgraph L4["Layer 4: Coordination / Supervisory"]
        D["Recipe management, interlocks across units"]
    end
    subgraph L5["Layer 5: HMI / Communication Interface"]
        E["Tag mapping for SCADA/HMI, alarms, logging"]
    end

    A --> B --> C --> D --> E
```

- **Key Points**
  - **I/O abstraction layer**: isolates the rest of the program from physical I/O addressing, so a change in wiring or module slot does not ripple through business logic. Typically implemented as a set of scaling/debounce function blocks mapping raw I/O to named, engineering-unit variables.
  - **Device control layer**: encapsulates individual equipment behavior (a motor starter, a valve actuator) as reusable function blocks with well-defined interfaces (start/stop/status/fault).
  - **Sequence/process layer**: implements the actual process logic, typically as state machines (in ST) or Sequential Function Charts, calling into the device control layer.
  - **Supervisory/coordination layer**: manages cross-equipment interlocks, recipes, and mode logic (auto/manual/maintenance).
  - **HMI/communication layer**: exposes a curated set of tags to SCADA/HMI systems, decoupling operator interface concerns from control logic internals.

This layering constrains coupling: lower layers should not depend on higher layers, so device control logic remains reusable independent of which specific sequence or recipe uses it.

### Task and Resource Configuration

IEC 61131-3 defines a **Configuration → Resource → Task** model for mapping program execution onto the physical controller:

- **Configuration**: represents the overall controller/PLC hardware target.
- **Resource**: a processing unit capable of executing IEC 61131-3 programs (typically one per CPU on multi-CPU systems).
- **Task**: defines *when* and *how often* associated programs execute — cyclic (fixed interval), event-driven (triggered by a condition), or interrupt-driven (hardware interrupt).

```pascal
CONFIGURATION Main_Config
    RESOURCE PLC_CPU ON PLC_Target
        TASK FastTask (INTERVAL := T#10ms, PRIORITY := 1);
        TASK SlowTask (INTERVAL := T#100ms, PRIORITY := 5);

        PROGRAM SafetyIO WITH FastTask : PRG_SafetyIO;
        PROGRAM ProcessControl WITH SlowTask : PRG_ProcessControl;
    END_RESOURCE
END_CONFIGURATION
```

- **Key Points**
  - Time-critical logic (safety interlocks, fast analog control loops) is typically assigned to a fast, high-priority task.
  - Non-time-critical logic (diagnostics, HMI data prep, logging) runs on a slower task to conserve CPU cycles for time-critical work.
  - Task priority and interval configuration is vendor- and platform-specific in exact syntax; the underlying Configuration/Resource/Task concept is standardized, but implementation details should be verified against the target platform's documentation.

### Modularization via Function Blocks

Function blocks are the primary unit of modularization in IEC 61131-3 architecture (discussed in depth under Structured Text and Function Block Programming). Architectural modularization principles specific to program-level design:

- **Single-responsibility function blocks**: a function block should represent one coherent piece of equipment or logic behavior (e.g., `FB_ValveActuator`, not a monolithic `FB_TankSystem` handling valves, pumps, and alarms together).
- **Consistent interfaces**: equipment of the same class (e.g., all motor-driven conveyors) should expose the same input/output interface even if internal implementation differs, enabling interchangeability and consistent HMI integration.
- **Instance arrays for repeated equipment**: when a plant has many instances of similar equipment (e.g., 20 identical conveyor sections), an array of function block instances avoids code duplication:

```pascal
VAR
    Conveyors : ARRAY[1..20] OF FB_ConveyorControl;
END_VAR

FOR i := 1 TO 20 DO
    Conveyors[i](StartCmd := ConveyorStartCmds[i], SpeedFeedback := ConveyorSpeeds[i]);
END_FOR;
```

### Global Variables vs. Encapsulated Interfaces

- **Key Points**
  - Excessive use of `VAR_GLOBAL` couples POUs indirectly and makes data flow difficult to trace — a well-known architectural anti-pattern carried over from general software engineering, but with amplified impact in PLC contexts because scan-cycle timing makes global-variable race conditions subtler to diagnose.
  - Preferred pattern: pass data explicitly through `VAR_INPUT`/`VAR_OUTPUT`/`VAR_IN_OUT` parameters between POUs, reserving globals for genuinely system-wide state (e.g., overall system mode, common alarm bus) rather than as a general communication mechanism between arbitrary POUs.
  - `VAR_IN_OUT` parameters allow a POU to both read and modify a caller's variable by reference, useful for passing structured data (arrays, structs) without copy overhead — behavior here can vary by compiler regarding whether it is a true reference or a copy-in/copy-out, so behavior should be confirmed against the target toolchain for performance-sensitive code.

### Data Structuring: User-Defined Types

Structuring related data into `STRUCT` types is standard practice for both readability and reducing per-variable declaration overhead, particularly for repeated equipment:

```pascal
TYPE ST_MotorStatus :
STRUCT
    Running     : BOOL;
    Faulted     : BOOL;
    SpeedActual : REAL;
    RuntimeHrs  : REAL;
END_STRUCT
END_TYPE
```

```pascal
VAR
    Conveyor1Status : ST_MotorStatus;
END_VAR
```

Structured types also simplify communication interfaces (e.g., mapping a struct directly to a set of related HMI tags or to a fieldbus data block) and reduce the risk of mismatched, loosely related standalone variables drifting out of sync.

### Naming Conventions and Code Organization

- **Key Points**
  - Consistent naming conventions (e.g., prefix-based typing hints: `b_` BOOL, `i_` INT, `r_` REAL, `fb_` function block instance) improve readability given that ST lacks strong IDE-level type inference visualization in many industrial toolchains.
  - POUs are typically organized into folders/libraries by functional area (e.g., `IO`, `Devices`, `Sequences`, `Alarms`, `Communications`) within the project tree, mirroring the layered architecture described above.
  - Version-controlled, reusable libraries of standard function blocks (motor control, valve control, standard alarm handling) are common practice in mature industrial engineering organizations, promoting consistency across projects and reducing re-implementation of well-tested logic.

### Interlocking and Safety Architecture

- **Key Points**
  - Safety-critical interlocks (emergency stops, guard door monitoring, overtravel limits) are architecturally best kept as a distinct, high-priority layer evaluated independently of — and generally with override authority over — normal sequence logic, rather than interspersed within process sequence code.
  - Where a certified safety PLC or safety-rated I/O is used, the safety logic typically runs on separate, certified hardware/software paths per IEC 61508/IEC 62061/ISO 13849, architecturally isolated from standard (non-safety) control logic. [Inference — the specific separation requirements and certification boundaries depend on the applicable safety standard and risk assessment, and should be verified against the standard governing the specific application.]

### Online Modification Considerations

Because PLC programs frequently must be modified on running equipment ("online edit" or "online change," depending on vendor terminology), architecture choices also affect operational risk:

- Smaller, well-isolated function blocks reduce the blast radius of an online edit, since changes are typically compiled and merged at the POU level.
- Avoiding tightly coupled cross-POU dependencies reduces the chance that an online change to one module produces unintended side effects elsewhere.
- Behavior of online editing (what triggers a full stop vs. a live patch) is platform-specific and should be verified against the target PLC vendor's documentation before relying on it during commissioning or live operation.

### Example: Modular Architecture Skeleton

```mermaid
flowchart TD
    IO["IO Abstraction Layer (FB_AI_Scale, FB_Debounce)"]
    DEV["Device Layer (FB_MotorControl, FB_ValveControl)"]
    SEQ["Sequence Layer (FB_FillSequence, FB_MixSequence)"]
    SUP["Supervisory Layer (FB_RecipeManager, FB_InterlockMatrix)"]
    SAFETY["Safety Layer (independent task, highest priority)"]
    HMI["HMI/Comm Layer (tag mapping, alarm structs)"]

    IO --> DEV --> SEQ --> SUP --> HMI
    SAFETY -.->|"overrides / permits"| DEV
    SAFETY -.->|"overrides / permits"| SEQ
```

### Related Topics

- IEC 61131-3 Programming Languages and Ladder Logic
- Structured Text and Function Block Programming
- PLC Scan Cycle Timing and Determinism
- Safety PLCs and IEC 61508 / IEC 62061 Functional Safety
- Version Control Strategies for Graphical PLC Programs
- Sequential Function Charts for Batch Process Control
- SCADA/HMI Tag Architecture and Data Mapping