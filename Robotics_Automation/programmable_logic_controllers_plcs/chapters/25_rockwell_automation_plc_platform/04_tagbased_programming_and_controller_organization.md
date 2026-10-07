## Tag-Based Programming and Controller Organization


### Overview

Rockwell Automation's **Logix 5000** controllers (ControlLogix, CompactLogix, GuardLogix, Compact GuardLogix, and emulated controllers) use a **tag-based** memory model. Instead of fixed numeric addresses such as `N7:0`, the programmer creates **named, typed data elements (tags)** and the controller allocates memory for them. The controller's executable content is organized hierarchically into **tasks**, **programs**, and **routines**, with data organized into **controller-scoped** and **program-scoped** tags, **user-defined data types (UDTs)**, and **Add-On Instructions (AOIs)**.

This model is programmed in **Studio 5000 Logix Designer** (formerly RSLogix 5000). Details such as limits, data type support, and instruction availability vary by controller family, firmware revision, and software version; verify against the Logix 5000 controller manuals and the Rockwell Product Compatibility and Download Center (PCDC).

**Key Points**

- A **tag** is a named memory element with a data type, scope, and optional attributes (alias, constant, external access, produced/consumed).
- Data is symbolic. There is no user-visible file/address model as in PLC-5, SLC 500, and MicroLogix.
- Execution is organized as **Controller → Tasks → Programs → Routines**. Each program owns its local tags.
- Structured data (UDTs, arrays, AOIs) is the primary mechanism for reuse and scalability.
- I/O modules automatically create **module-defined tags** when added to the I/O Configuration.

### Legacy Addressing Versus Tag-Based Addressing

| Aspect | File-based (PLC-5, SLC 500, MicroLogix) | Tag-based (Logix 5000) |
| --- | --- | --- |
| Identity of data | Address (`N7:0`, `B3:0/5`) | Symbolic name (`Tank_Level_PV`) |
| Allocation | Programmer assigns file numbers and elements | Controller allocates memory |
| Structure | Fixed file types (N, F, B, T, C, R) | UDTs, arrays, and structures of any composition |
| I/O access | Rack/slot/bit address (`I:1/3`) | Module-defined tags (`Local:1:I.Data.3`) |
| Documentation | Symbol and description attached to an address | Name, description, and type are intrinsic to the tag |
| Program structure | Numbered program files, `JSR` | Tasks, programs, routines |
| Reuse | Copy and paste, subroutines | UDTs, AOIs, parameterized routines |

### Controller Organization

```mermaid
flowchart TD
    CTRL["Controller"]
    CTRL --> CT["Controller Tags (global scope)"]
    CTRL --> DT["Data Types (UDTs)"]
    CTRL --> AOI["Add-On Instructions"]
    CTRL --> IOC["I/O Configuration"]
    CTRL --> MG["Motion Groups"]
    CTRL --> TASKS["Tasks"]
    TASKS --> CONT["Continuous Task"]
    TASKS --> PER["Periodic Task(s)"]
    TASKS --> EVT["Event Task(s)"]
    CONT --> P1["Program A"]
    PER --> P2["Program B"]
    EVT --> P3["Program C"]
    P1 --> PT1["Program Tags (local)"]
    P1 --> MR1["Main Routine"]
    P1 --> SR1["Subroutines (via JSR)"]
    P1 --> FR1["Fault Routine (optional)"]
```

| Level | Description |
| --- | --- |
| **Controller** | Top-level container: tasks, controller tags, data types, AOIs, I/O configuration, motion groups |
| **Task** | Scheduling unit that defines *when* and *at what priority* programs run |
| **Program** | Group of routines plus program-scoped tags; scheduled within a task |
| **Routine** | Executable logic in Ladder, FBD, ST, or SFC |
| **Main routine** | The entry-point routine of a program; called automatically when the program executes |
| **Subroutine** | Routine called by `JSR` from another routine |
| **Fault routine** | Optional program-level routine executed when a program-level major fault occurs |
| **Power-up handler** | Optional controller-level routine executed at power-up in a Run state, for recovery logic (availability varies by controller) |

### Tasks and Scheduling

#### Task Types

| Type | Trigger | Priority Behavior | Typical Use |
| --- | --- | --- | --- |
| **Continuous** | Runs repeatedly whenever not preempted | Lowest effective priority among tasks at the same level; one continuous task per controller | Main sequencing, background logic |
| **Periodic** | Fixed time interval | Priority 1 (highest) to 15 (lowest) | Fast control loops, motion, PID, scan-sensitive logic |
| **Event** | Event trigger (consumed tag, axis event, module event, EVENT instruction) | Priority 1 to 15 | Responding to specific process events |

Lower priority numbers indicate higher priority. A higher-priority task preempts a lower-priority one.

#### Scheduling Considerations

```mermaid
sequenceDiagram
    participant P1 as Periodic Task (priority 5, 10 ms)
    participant C as Continuous Task
    participant P2 as Periodic Task (priority 10, 100 ms)
    C->>C: Executing continuous logic
    P2->>C: Preempts continuous task
    P2->>P2: Executes program
    P1->>P2: Preempts lower-priority periodic task
    P1->>P1: Executes program
    P1-->>P2: Returns control
    P2-->>C: Returns control
    C->>C: Resumes continuous logic
```

The estimated processor utilization contributed by periodic tasks can be approximated as:

$$U = \sum_{i} \frac{E_i}{T_i}$$

where $E_i$ is the execution time of periodic task $i$ and $T_i$ its period. Keep $U$ well below 1 so the continuous task and communications retain processor time.

**Example**: Two periodic tasks, one executing in 2 ms every 10 ms and one in 15 ms every 100 ms, give $U = 0.2 + 0.15 = 0.35$, or 35 percent of processor time before overhead.

| Parameter | Description |
| --- | --- |
| **Period** | Interval of a periodic task |
| **Priority** | 1 to 15, lower number is higher priority |
| **Watchdog** | Maximum allowed task execution time; exceeding it causes a major fault |
| **System overhead time slice** | Percentage of time reserved for communications and background functions when the continuous task is running |
| **Inhibit** | Prevents a task from executing |
| **Disable automatic output processing** | Optional setting for special I/O handling in a periodic task |

Task and program count limits, and scan behavior details, vary by controller model and firmware.

#### Programs and Task Assignment

- Each task holds a **scheduled programs** list executed in order.
- A program can be scheduled in only one task at a time.
- **Unscheduled programs** exist in the project but do not execute until scheduled, which is useful for staging or optional equipment.
- Group programs by **machine section, process unit, or function** to keep each program small and cohesive.

### Tags

#### Tag Properties

| Property | Description |
| --- | --- |
| **Name** | Symbolic identifier (letters, numbers, underscores; must start with a letter or underscore; length limits apply) |
| **Data type** | Atomic (`BOOL`, `SINT`, `INT`, `DINT`, `LINT`, `REAL`, `LREAL` on supported controllers) or structured (`TIMER`, `COUNTER`, `CONTROL`, `PID`, `STRING`, UDTs) |
| **Scope** | Controller (global) or program (local) |
| **Tag type** | Base, Alias, Produced, or Consumed |
| **Style** | Display radix (Decimal, Binary, Hex, Float, and others) |
| **Description** | Free-text documentation |
| **External Access** | Read/Write, Read Only, or None; controls access from HMIs and other external clients |
| **Constant** | Prevents logic from modifying the tag |
| **Usage** | Input, Output, InOut, or Local (in AOIs and routine parameters) |

#### Data Types

| Type | Size | Notes |
| --- | --- | --- |
| `BOOL` | 1 bit (stored in a 32-bit word) | Individual bit storage is padded when standalone |
| `SINT` | 8-bit signed |  |
| `INT` | 16-bit signed |  |
| `DINT` | 32-bit signed | **Native and most efficient integer size** for Logix controllers |
| `LINT` | 64-bit signed | Supported on newer controllers |
| `REAL` | 32-bit IEEE 754 float |  |
| `LREAL` | 64-bit float | Supported on newer controllers |
| `STRING` | 82 characters default (with length field) | Custom string types can be defined |

**Best practice**: Prefer `DINT` for integers and use `BOOL` members within structures or as individual tags according to design needs. `SINT` and `INT` can cause additional conversion overhead in some cases [Inference: actual overhead varies by controller and instruction].

#### Tag Scope

| Scope | Visibility | Use |
| --- | --- | --- |
| **Controller** | Accessible from all programs, produced/consumed connections, and external clients | Shared data, I/O module tags, interlocks across areas, HMI interface tags |
| **Program** | Accessible only within the owning program | Internal state, scratch variables, equipment-local data |

Program-scoped tags allow the **same tag name** to exist in multiple programs without conflict, enabling reuse of a program as a template for multiple identical machines or stations.

**Name resolution**: When a routine references a name, the controller first looks in the program scope and then the controller scope. Naming a program tag identically to a controller tag can hide the controller tag inside that program.

#### Tag Naming and Addressing Examples

```plaintext
Tag name                Type            Scope        Notes
Motor_Start_PB          BOOL            Controller   Pushbutton input alias
Tank_Level_PV           REAL            Controller   Scaled process value
Batch_Count             DINT            Program      Local counter
Motor01                 Motor_UDT       Controller   Structured equipment data
Pump[3].Run_Cmd         BOOL            Controller   Array of UDT, element 3 member
Recipe.Step[2].Time     DINT            Controller   Nested structure and array
Local:2:I.Data          DINT            Module       Module-defined tag for slot 2
Program:Line1.Cycle_ct  DINT            Program      Program-scoped tag from outside (external notation)
```

Programmatic and external notation for program-scoped tags is written `Program:ProgramName.TagName`.

#### Bit and Member Addressing

- **Bit-of-DINT**: `Status_Word.5` addresses bit 5 of a `DINT` tag.
- **Structure member**: `Motor01.Running`.
- **Array element**: `Values[4]`, `Grid[2,3]` (up to three dimensions).
- **Indirect indexing**: `Values[Index]`, where `Index` is a `DINT` tag. An out-of-range index causes a major fault (type 4, code 20) [verify code for your firmware], so validate or clamp indices.

#### Alias Tags

An **alias tag** gives a second name to an existing tag or to a bit of it.

| Use | Example |
| --- | --- |
| Readable I/O names | `Start_PB` aliases `Local:1:I.Data.0` |
| Simplified access to deep members | `Line1_Speed` aliases `Line[1].Drive.SpeedRef` |
| Decoupling logic from physical I/O | Change the alias target when I/O is remapped, without editing the logic |

An alias reflects changes to its base tag immediately; it does not copy data.

#### Constants and External Access

| Setting | Effect |
| --- | --- |
| **Constant** | The tag cannot be modified by logic or by online edits; useful for configuration values and limits |
| **External Access = Read/Write** | HMIs and external clients can read and write |
| **External Access = Read Only** | External clients can read but not write |
| **External Access = None** | Hidden from external clients |

Restrict external access to the minimum needed as a basic security measure.

### Module-Defined Tags and I/O Organization

When a module is added under the **I/O Configuration**, Logix Designer creates tags automatically. Naming follows the pattern `ModuleName:SlotOrType:Category.Member`.

| Pattern | Meaning |
| --- | --- |
| `Local:1:I` | Input data of the module in local slot 1 |
| `Local:2:O` | Output data of the module in local slot 2 |
| `Local:3:C` | Configuration data of the module in local slot 3 |
| `Remote_Rack1:I.Data` | Input data of a remote module or adapter named `Remote_Rack1` |

#### Ladder Example with Module-Defined Tags and Alias

```plaintext
// Alias tags
Start_PB      -> Local:1:I.Data.0
Stop_PB       -> Local:1:I.Data.1
Motor_Run_Out -> Local:2:O.Data.0

// Ladder logic (textual representation)
|--[ Start_PB ]--+--[ /Stop_PB ]--[ /Motor_Fault ]--( Motor_Run_Out )--|
|                |
|--[ Motor_Run_Out ]--+
```

A robust convention is to keep **I/O mapping in a dedicated routine** (for example, `Map_Inputs` and `Map_Outputs`) that copies module tags to internal tags at the start and end of scan, keeping the main logic independent from the hardware.

### Input/Output Scan and Data Consistency

Logix controllers update I/O asynchronously from program execution through **connections** with a Requested Packet Interval (RPI). Input values can change *during* a scan.

| Concern | Practice |
| --- | --- |
| **Data changing mid-scan** | Copy inputs to internal tags once at the beginning of the routine or program (input mapping) and use those copies in logic |
| **Outputs written multiple times** | Compute the result internally and write the module output once per scan (output mapping) |
| **Multi-word consistency** | Structures larger than 32 bits are not guaranteed to be updated atomically; use handshake bits or the **Synchronous Copy (`CPS`)** instruction for consistent copies between tasks |
| **Task interaction** | Data shared between tasks of different priority can be modified while a lower priority task is midway through reading it; use `CPS` or a handshake |

`CPS` prevents the copy from being interrupted by higher-priority tasks, but it temporarily blocks other tasks, so use it for small data sets.

### User-Defined Data Types (UDTs)

A **UDT** groups related members into a reusable structure.

**Example: Motor_UDT members**

| Member | Type | Description |
| --- | --- | --- |
| `Cmd_Start` | BOOL | Start command from HMI or logic |
| `Cmd_Stop` | BOOL | Stop command |
| `Sts_Running` | BOOL | Run feedback |
| `Sts_Fault` | BOOL | Fault status |
| `Cfg_StartDelay_ms` | DINT | Configuration: start delay |
| `Sts_RunHours` | REAL | Accumulated run time in hours |

Benefits of UDTs:

- One definition governs all instances; a change to the UDT updates every tag of that type.
- Arrays of UDTs (`Motor[1]` to `Motor[50]`) enable loop-based logic and HMI faceplates.
- Members are self-documenting.

**Cautions**

- Changing a UDT online is restricted or requires the controller to be offline in some cases; plan UDT design before deployment.
- Member order and types affect **memory layout and alignment**; group `BOOL`s together and arrange members to reduce padding [Inference: memory savings vary by controller].
- The UDT structure is fixed at the project level; external systems (HMI tag browsers, OPC servers) may need refreshing after a change.

### Arrays

| Property | Description |
| --- | --- |
| Dimensions | Up to three |
| Indexing | Zero-based; `Array[0]` is the first element |
| Size limit | Bound by controller memory and the maximum array size (about 2 million elements or a memory limit; varies) |
| Element types | Atomic types, structures, and UDTs |
| Array operations | Instructions such as `COP`, `CPS`, `FAL`, `FSC`, `FLL`, `SIZE`, and `SRT` operate on arrays |

**Example: Structured Text loop over an array of UDTs**

```pascal
// Motor is ARRAY[0..9] OF Motor_UDT; Idx is a DINT
FOR Idx := 0 TO 9 DO
    IF Motor[Idx].Cmd_Start AND NOT Motor[Idx].Cmd_Stop AND NOT Motor[Idx].Sts_Fault THEN
        Motor[Idx].Sts_Running := 1;
    END_IF;

    IF Motor[Idx].Cmd_Stop OR Motor[Idx].Sts_Fault THEN
        Motor[Idx].Sts_Running := 0;
    END_IF;
END_FOR;
```

### Routines and Programming Languages

| Language | Best Suited For | Notes |
| --- | --- | --- |
| **Ladder Diagram (LD)** | Discrete logic, interlocks, easy troubleshooting | Rung-based, supports online edits and test edits |
| **Function Block Diagram (FBD)** | Continuous process control, analog, PID | Data-flow model with configurable execution order |
| **Structured Text (ST)** | Math, strings, arrays, loops, complex algorithms | `IF`, `CASE`, `FOR`, `WHILE`, `REPEAT` |
| **Sequential Function Chart (SFC)** | Batch and sequential processes | Steps, transitions, and actions |

Different routines within the same program can use different languages.

#### Calling Routines

```pascal
// Structured Text main routine calling subroutines
JSR(Map_Inputs, 0);
JSR(Sequence, 0);
JSR(Alarms, 0);
JSR(Map_Outputs, 0);
```

`JSR` supports **input and return parameters**, which passes data into a subroutine and returns results without global tags. Routine-level parameters improve modularity and testing.

### Add-On Instructions (AOIs)

An **AOI** is a user-defined instruction with a fixed interface, local tags, and its own logic routine.

| Component | Purpose |
| --- | --- |
| **Input parameters** | Values passed by value into the instruction |
| **Output parameters** | Values returned by the instruction |
| **InOut parameters** | Passed by reference, appropriate for structures and large data |
| **Local tags** | Private data retained between scans |
| **Logic routine** | Implementation in LD, FBD, ST, or SFC |
| **Prescan routine** | Runs during controller prescan for initialization |
| **EnableInFalse routine** | Runs when the instruction is called with rung-in false |
| **Revision and edited date** | Version tracking; **signature** support for validated environments |
| **Source protection** | Optional hiding of internal logic |

AOIs reduce duplication and standardize equipment behavior (modes, interlocks, faults, and status) across a project. Each AOI instance has its own instance data, and the interface defines what the caller can access.

### Communication Between Controllers by Tag

| Mechanism | Description | Notes |
| --- | --- | --- |
| **Produced/Consumed tags** | One controller produces a controller-scoped tag; other controllers consume it over the backplane or EtherNet/IP | Consumes a connection; configure RPI; UDTs must match exactly |
| **MSG instruction** | Explicit read/write between controllers or devices | Uses connections or unconnected messaging; suitable for on-demand transfers |
| **Standard EtherNet/IP I/O connections** | Adapter and module data exchange | Configured in I/O Configuration |
| **OPC UA / FactoryTalk Linx** | External clients access controller tags | Controlled by External Access settings and security |

**Example: producer and consumer relationship**

```mermaid
flowchart LR
    subgraph A["Controller A (Producer)"]
        PT["Tag: Line1_Status (Status_UDT, produced)"]
    end
    subgraph B["Controller B (Consumer)"]
        CT["Tag: Line1_Status_From_A (Status_UDT, consumed)"]
    end
    PT -->|"EtherNet/IP, RPI"| CT
```

Produced and consumed tags require identical data types on both ends, and the consumer specifies the producer controller and tag name. Connection counts are limited by controller model.

### Program Design Patterns

#### Typical Program Organization

```plaintext
Controller
├── Task: MainTask (Continuous)
│   ├── Program: Supervisor
│   │   ├── MainRoutine (ST): calls Map_Inputs, Modes, Sequence, Alarms, Map_Outputs
│   │   ├── Map_Inputs
│   │   ├── Modes
│   │   ├── Sequence (SFC or ST CASE)
│   │   ├── Alarms
│   │   └── Map_Outputs
│   └── Program: Station1 (reused for Station2, Station3 with program tags)
├── Task: FastControl (Periodic, 10 ms, priority 5)
│   └── Program: Motion_and_PID
└── Task: Comms (Periodic, 100 ms, priority 12)
    └── Program: Diagnostics
```

#### State Machine Example in Structured Text

```pascal
// State is a program-scoped DINT tag
CASE State OF
    0: // Idle
        Conveyor_Run := 0;
        IF Start_Cmd AND NOT Fault THEN
            State := 10;
        END_IF;

    10: // Running
        Conveyor_Run := 1;
        IF Stop_Cmd OR Fault THEN
            State := 20;
        END_IF;

    20: // Stopping
        Conveyor_Run := 0;
        IF Conveyor_Speed_PV < 1.0 THEN
            State := 0;
        END_IF;
END_CASE;
```

Instruction syntax and behavior follow the Logix 5000 instruction reference for the installed version.

### Naming Conventions and Documentation

| Element | Suggested Convention |
| --- | --- |
| Tags | Consistent case and separators (for example, `Equipment_Function_Attribute`) |
| Prefixes/suffixes | Indicate direction or role (`Cmd_`, `Sts_`, `Cfg_`, `_PB`, `_PV`, `_SP`) |
| UDTs | Suffix such as `_UDT` or a project-wide type prefix |
| AOIs | Prefix such as `AOI_` or a company standard |
| Routines | Verb or function name (`Map_Inputs`, `Sequence`, `Alarms`) |
| Descriptions | Description on every tag and rung comment for key logic |
| Programs | Named after equipment, area, or function |

Adopt a written standard, or follow an established one such as Rockwell's Logix 5000 Controllers Design Considerations, and apply it consistently. The exact convention is a project decision, not a platform requirement.

### Memory, Performance, and Limits

| Topic | Guidance |
| --- | --- |
| **Memory usage** | Tags, UDTs, AOI instances, and logic all consume controller memory; check the memory usage display in Controller Properties |
| **Data type efficiency** | `DINT` and `REAL` are native to the processor; smaller integer types can add conversion cost |
| **Array indexing** | Indirect indexing is slightly slower than constant indexing but essential for loops; validate indices |
| **Scan time** | Monitor task execution times in Task Properties and the Controller Properties Advanced tab |
| **Connections** | Every produced/consumed tag, MSG, and I/O module consumes connections; check the limits for your controller and communication modules |
| **Copy instructions** | `COP` and `CPS` copy raw memory; copying between UDTs of different types requires matching layouts |

Limits are controller- and firmware-dependent; consult the controller manual and, where available, the Integrated Architecture Builder for sizing.

### Online Editing and Change Management

| Feature | Description |
| --- | --- |
| **Online edits** | Modify logic while the controller runs; edits are pending, then tested, assembled, or canceled |
| **Test edits** | Temporarily activate pending rung edits to check behavior before committing |
| **Tag creation online** | New tags can generally be created online; data type changes to existing structures are more restricted |
| **Force** | Overrides an I/O value; persists until removed, so use with caution |
| **Compare** | Compare the project against the controller or another project file |
| **Change tracking** | Use FactoryTalk AssetCentre, FactoryTalk Security, or external version control to record changes [Inference: tooling choices are site-specific] |

**Caution**: Online edits change the behavior of running equipment. Follow the site's management-of-change procedure, review logic before assembly, and remove forces after testing.

### Common Faults Related to Tag and Organization Design

| Fault | Typical Cause | Prevention |
| --- | --- | --- |
| Array index out of range (major fault) | Index tag beyond array bounds | Limit or validate the index before use |
| Task watchdog timeout | Task takes longer than its watchdog | Reduce logic, split into tasks, increase watchdog only after analysis |
| Task overlap (minor fault) | Periodic task takes longer than its period | Increase period or reduce execution time |
| Produced/consumed data mismatch | UDT definition differs between controllers | Keep shared UDTs identical and version-controlled |
| Unexpected values from concurrent tasks | Data modified mid-read by a higher-priority task | Use `CPS` or handshake logic |
| Tag not found in HMI | Wrong scope, External Access set to None, or a renamed tag | Use controller-scoped interface tags with appropriate access |
| Connection limit reached | Too many I/O, MSG, or produced/consumed connections | Increase RPI, consolidate data into arrays or UDTs, use adapters |

Fault type and code numbers differ by firmware; consult the Logix 5000 Major, Minor, and I/O Fault Codes reference manual.

### Best Practices

- Use **UDTs** for all repeated equipment and **AOIs** for repeated logic.
- Keep **programs** small and focused on one function or machine section.
- Use **program-scoped tags** for internal data and **controller-scoped tags** only for interfaces (HMI, other controllers, I/O).
- **Map I/O** into internal tags at the start of a scan and write outputs once at the end.
- Prefer `DINT` and `REAL` for numeric tags.
- Place fast, deterministic logic in **periodic tasks** and use the continuous task for lower-priority processing.
- Set **External Access** to the minimum required for each tag.
- Use **constants** for fixed configuration values.
- Validate **array indices** before use.
- Document tags and routines, and keep a written naming standard.
- Test changes in **Logix Emulate** before applying online edits to running equipment.

### Summary

**Conclusion**

Tag-based programming replaces fixed numeric addressing with named, typed, structured data, and the Logix controller organizes execution into tasks, programs, and routines with scoped data. Well-organized projects use UDTs, arrays, and AOIs for reuse, module-defined and alias tags with mapping routines for I/O, appropriately prioritized tasks for scheduling, and disciplined scope and external-access settings for maintainability and security. Understanding scan behavior, data consistency across tasks, memory layout, and connection limits is essential to building scalable and dependable Logix applications.

**Related Topics**

- Studio 5000 Logix Designer project navigation and tag editor
- Task scheduling, priorities, and watchdog tuning
- Structured Text programming for Logix controllers
- Add-On Instruction design, versioning, and signatures
- UDT design, memory alignment, and change management
- Produced/consumed tags versus MSG for controller communication
- Module-defined tags, I/O configuration, and RPI selection
- Synchronous Copy (`CPS`) and inter-task data integrity
- Sequential Function Chart for batch and sequencing
- Program templates and Application Code Manager
- Controller security: source protection, External Access, and CIP Security
- Logix major and minor fault troubleshooting