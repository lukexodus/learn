## Internal Memory Bits and Flags


### Overview

An **internal memory bit** is a BOOL variable that lives entirely inside the controller's memory and is not mapped to a physical input or output terminal. A **flag** is an internal bit (or a system-provided bit) whose purpose is to record a condition or state: "sequence running," "alarm latched," "first scan," "math overflow," and so on. In **Ladder Diagram (LD)**, the IEC 61131-3 graphical language derived from relay schematics, internal bits play the role that auxiliary (control) relays played in relay panels: they store intermediate results so that logic can be split into readable stages, shared between rungs, and remembered across scans.

A **scan** is one cycle of the PLC runtime: read inputs, evaluate logic, write outputs. Internal bits are read and written during the program-execution phase and are never copied to physical terminals unless a rung explicitly writes their value to an output variable.

**Key Points**

- Internal bits are ordinary BOOL variables. Contacts read them and coils write them exactly as for physical I/O.
- IEC 61131-3 prefers **symbolic variables** declared in `VAR` sections. Direct memory addresses (`%MX0.0`) are supported for compatibility and for platforms that use fixed memory maps.
- Some flags are provided by the runtime (system flags) and some are created by the programmer (user flags). Names, addresses, and behavior of system flags vary by vendor. Behavior and syntax may vary by product and version.

### Terminology Map

| Term | Meaning |
| --- | --- |
| Internal bit / memory bit | A BOOL stored in controller memory with no physical terminal |
| Flag | An internal bit used to record a condition or state |
| Auxiliary relay (relay-panel term) | The hardware ancestor of the internal bit |
| Marker (`M` memory) | Vendor term for the memory area holding internal bits, for example Siemens-style "M bits" |
| Tag | Vendor term for a named variable, for example Rockwell-style "BOOL tag" or bit within an integer |
| Located variable | A variable bound to a direct address with the `AT` keyword |
| System flag / special bit | A bit provided and updated by the runtime, for example first scan or battery low |
| Retentive bit | An internal bit whose value survives a power cycle or restart |

### Declaring Internal Bits

**Symbolic (preferred)**

```iecst
VAR
    Seq_Running      : BOOL;
    Fill_Complete    : BOOL := FALSE;
    Auto_Permissive  : BOOL;
    Alarm_Latched    : BOOL;
END_VAR
```

**Located in memory (direct addressing)**

```iecst
VAR
    Seq_Running   AT %MX0.0 : BOOL;
    Alarm_Latched AT %MX0.1 : BOOL;
    Mode_Word     AT %MW10  : WORD;
END_VAR
```

The direct address format is `%<location><size><index>`: `M` marks the memory area, `X` marks a single bit, `W` a 16-bit word, `D` a 32-bit double word. A symbolic name should always be attached, so that the logic reads by meaning rather than by address.

**Bits Within Words**

Some platforms let you address an individual bit inside a word variable (for example `Status.3` or `Status.%X3`), and Rockwell-style environments commonly use bits of integer tags. Bit-in-word syntax is vendor specific. [Unverified: syntax and permitted data types depend on the tool.]

```iecst
VAR
    Status : WORD;
END_VAR

Status.3 := TRUE;   (* vendor-dependent syntax *)
```

### Ladder Usage

```plaintext
|---[ Start_PB ]---[ Guard_Ok ]-----------------( Seq_Running )---|

|---[ Seq_Running ]---[ Level_Low ]--------------( Fill_Valve )---|
```

`Seq_Running` is an internal bit. The first rung computes it, and the second rung reads it. Neither touches a physical terminal for that bit, and only `Fill_Valve` is mapped to a real output.

```iecst
Seq_Running := Start_PB AND Guard_Ok;
Fill_Valve  := Seq_Running AND Level_Low;
```

### Roles of Internal Bits

| Role | Description | Example |
| --- | --- | --- |
| Intermediate result | Holds a computed condition for reuse | `Auto_Permissive := Auto_Mode AND Guard_Closed;` |
| State memory | Remembers that something has happened | `Batch_Active` set at start, reset at completion |
| Seal-in holder | Output feedback in a start/stop circuit | `Motor_Run` in parallel with the start contact |
| Latch | Set/reset storage of an event | `Alarm_Latched` until acknowledged |
| Mode flag | Records operating mode | `Auto_Mode`, `Manual_Mode`, `Maintenance_Mode` |
| Sequence step flag | Marks the active step of a sequence | `Step_Fill`, `Step_Heat`, `Step_Drain` |
| Edge memory | Previous value used for edge detection | `Sig_Prev` |
| One-shot pulse | Bit true for one scan | `Start_Pulse` from an edge detector |
| Handshake flag | Signals between programs, tasks, or devices | `Recipe_Loaded`, `Data_Ready` |
| Request/acknowledge bits | Command from one part, confirmation from another | `Open_Req` and `Open_Ack` |
| Diagnostic flag | Marks a fault or health state | `Comm_Fault`, `Sensor_Fail` |
| Enable/inhibit | Turns groups of logic on or off | `Alarm_Inhibit` |

### System Flags and Special Bits

Runtimes commonly expose bits that the system, not the program, writes. These vary considerably by vendor, and names below are illustrative categories rather than standard identifiers.

| Category | Typical Purpose |
| --- | --- |
| First scan | TRUE only on the first scan after a start or mode change, used for initialization |
| Always ON / always OFF | Constants used to force a rung TRUE or FALSE |
| Clock pulses | Bits toggling at fixed rates (for example 0.5 s, 1 s), used for blinking |
| Run/stop and mode status | Reports controller mode |
| Scan-time overflow | Indicates the watchdog or scan-time limit was exceeded |
| Battery or memory fault | Reports hardware health |
| Math status | Overflow, zero, negative, or carry after an arithmetic instruction |
| Communication status | Reports network or module health |
| Time and date bits | Provide calendar-derived information |

[Unverified: identifiers, availability, and semantics of system flags are defined by each vendor. Consult the target platform's documentation, and do not assume portability.]

**Portable Alternative**

Where portability matters, wrap platform-specific flags in your own named variable, set in one location:

```iecst
(* Adapter layer: the only place that touches the vendor system bit *)
FirstScan := Vendor_FirstScanBit;
```

The rest of the program uses `FirstScan`, and only the adapter changes when the platform changes.

### Worked Example 1: Intermediate Flags to Simplify a Large Condition

Without flags, one rung carries every condition:

$$Fill = (Auto \land Level\_Low \land Inlet\_Avail \lor Manual\_PB) \land No\_Fault \land Level\_Not\_High$$

With flags:

```iecst
VAR
    Auto_Ready    : BOOL;
    Fill_Request  : BOOL;
    Fill_Blocked  : BOOL;
    Fill_Valve    : BOOL;
END_VAR

Auto_Ready   := Auto_Mode AND Level_Low AND Inlet_Avail;
Fill_Request := Auto_Ready OR Manual_PB;
Fill_Blocked := NOT No_Fault OR NOT Level_Not_High;
Fill_Valve   := Fill_Request AND NOT Fill_Blocked;
```

```plaintext
|---[ Auto_Mode ]---[ Level_Low ]---[ Inlet_Avail ]---( Auto_Ready )---|

|---+---[ Auto_Ready ]---+---------------------------( Fill_Request )---|
|   |                    |                                               |
|   +---[ Manual_PB ]----+                                               |

|---+---[/ No_Fault ]-------+-------------------------( Fill_Blocked )---|
|   |                       |                                            |
|   +---[/ Level_Not_High ]-+                                            |

|---[ Fill_Request ]---[/ Fill_Blocked ]-----------------( Fill_Valve )---|
```

Each flag names a concept, and each rung can be tested and monitored independently. The rungs that write a flag are placed **above** the rungs that read it, so every value is current within the same scan.

### Worked Example 2: Sequence Step Flags

A simple sequence can be held in step bits, where exactly one is TRUE at a time.

```iecst
VAR
    Step_Idle, Step_Fill, Step_Heat, Step_Drain : BOOL;
END_VAR
```

```plaintext
|---[ FirstScan ]-------------------------------------( S )-- Step_Idle---|

|---[ Step_Idle ]---[ Start_Cmd ]---( S )-- Step_Fill---|
|---[ Step_Idle ]---[ Start_Cmd ]---( R )-- Step_Idle---|

|---[ Step_Fill ]---[ Level_High ]---( S )-- Step_Heat---|
|---[ Step_Fill ]---[ Level_High ]---( R )-- Step_Fill---|
```

Chained set/reset step bits are easy to write and hard to verify: a stuck bit, or a step that is set twice, leaves two steps active. Safer alternatives are an **enumerated state variable** with a `CASE` statement, or **Sequential Function Chart (SFC)**, both of which guarantee a single active step by construction.

```iecst
TYPE E_Step : (Idle, Fill, Heat, Drain); END_TYPE

VAR
    Step : E_Step := Idle;
END_VAR

CASE Step OF
    Idle:  IF Start_Cmd  THEN Step := Fill;  END_IF;
    Fill:  IF Level_High THEN Step := Heat;  END_IF;
    Heat:  IF Temp_Ok    THEN Step := Drain; END_IF;
    Drain: IF Level_Empty THEN Step := Idle; END_IF;
END_CASE;

Fill_Valve   := (Step = Fill);
Heater       := (Step = Heat);
Outlet_Valve := (Step = Drain);
```

### Worked Example 3: Alarm Latch With Acknowledge

```iecst
VAR
    Fault_Active  : BOOL;
    Ack_PB        : BOOL;
    Alarm_Latched : BOOL;
    Alarm_Lamp    : BOOL;
    AlarmLatch    : SR;      (* set dominant *)
    Blink         : BOOL;    (* clock pulse flag *)
END_VAR

AlarmLatch(SET1 := Fault_Active, RESET := Ack_PB);
Alarm_Latched := AlarmLatch.Q1;

(* Steady when acknowledged but fault persists, blinking when unacknowledged *)
Alarm_Lamp := Alarm_Latched AND (Blink OR Fault_Active);
```

```plaintext
|---[ Alarm_Latched ]---+---[ Blink ]--------+---( Alarm_Lamp )---|
|                       |                    |                    |
|                       +---[ Fault_Active ]-+                    |
```

The internal bits `Alarm_Latched` and `Blink` separate detection, memory, and presentation, so each can be changed independently. [Unverified: instance parameter names follow the standard in most tools but may differ in some.]

### Worked Example 4: First-Scan Initialization Flag

```iecst
IF FirstScan THEN
    Step          := Idle;
    Motor_Run     := FALSE;
    Alarm_Latched := FALSE;
    Sig_Prev      := Sig;     (* prime edge memory, avoids a false edge *)
END_IF;
```

Place this logic at the **top** of the program so every later rung sees initialized values in the first scan.

### Worked Example 5: Handshake Between Two Program Sections

```iecst
(* Section A: requests a recipe download *)
Recipe_Req := Need_Recipe AND NOT Recipe_Loaded;

(* Section B: services the request *)
IF Recipe_Req AND NOT Recipe_Busy THEN
    Recipe_Busy := TRUE;
END_IF;
IF Recipe_Busy AND Copy_Done THEN
    Recipe_Loaded := TRUE;
    Recipe_Busy   := FALSE;
END_IF;
```

Each bit has **one writer**: `Recipe_Req` belongs to Section A, and `Recipe_Busy` and `Recipe_Loaded` belong to Section B. Bits shared between sections in this way form a protocol, and a clear ownership rule prevents conflicting writes.

### Retention and Lifetime

Whether an internal bit keeps its value after power loss, warm restart, cold start, or program download depends on its **retention qualifier** and the runtime.

```iecst
VAR RETAIN
    Batch_Active     : BOOL;    (* survives a warm restart *)
    Operating_Hours  : UDINT;
END_VAR

VAR
    Motor_Run        : BOOL;    (* returns to its initial value at restart *)
END_VAR

VAR PERSISTENT
    Calibrated       : BOOL;    (* survives downloads too (Edition 3) *)
END_VAR
```

| Qualifier | Typical Effect |
| --- | --- |
| (none) | Reinitialized to its declared initial value at restart |
| `RETAIN` | Preserved across power cycle or warm restart |
| `PERSISTENT` | Also preserved across program downloads (Edition 3) |

| Use Retention For | Do Not Retain |
| --- | --- |
| Process state that must survive a restart, such as "batch in progress" | Run commands and outputs that start motion, heat, or other hazards |
| Counters and hour meters | Latched faults that should be re-evaluated at startup |
| Calibration and mode selections | Edge-detection memory, unless deliberately managed |

**Key Points**

- A retained run flag can restart equipment unexpectedly when power returns. Require a fresh start command after a restart.
- Retentive memory is limited and its behavior on download, restart, and battery or flash failure varies by platform. [Unverified: check the target controller's documentation.]
- A retained flag can remain in a state that no longer matches the plant. Reconcile retained state against actual inputs at startup.

### Scan Behavior and Ordering

```mermaid
flowchart TD
    A[Scan start] --> B[First-scan and mode flags]
    B --> C[Input conditioning flags]
    C --> D[Permissive and interlock flags]
    D --> E[State and sequence flags]
    E --> F[Output rungs: one coil per output]
    F --> G[Diagnostic and alarm flags]
    G --> H[Scan end]
```

- A flag written above a reading rung is seen with its **new** value in the same scan.
- A flag read above the rung that writes it is seen with the **previous** scan's value, introducing a one-scan delay per dependent rung.
- A flag written by multiple standard coils has its final value set by the last write in the scan. Use a single writer.
- Internal bits change immediately when their coil executes. Only outputs mapped to physical terminals wait for the output update.

### Naming and Organization

| Guideline | Example |
| --- | --- |
| Name for the TRUE meaning | `Guard_Closed`, `Batch_Active`, `Comm_Fault` |
| Use consistent prefixes or grouping | `Seq_`, `Alm_`, `Perm_`, `Cmd_`, `Sts_` |
| Mark one-scan pulses clearly | `Start_Pulse`, `Part_Detected_Pulse` |
| Keep related flags in a structure | `Pump1.Running`, `Pump1.Fault` |
| Document the writer and reset condition | Comment beside each latched flag |
| Avoid reusing one bit for two purposes | One meaning per bit |

**Grouping With Structures**

```iecst
TYPE
    ST_MotorFlags : STRUCT
        Run_Req   : BOOL;
        Running   : BOOL;
        Fault     : BOOL;
        Ack       : BOOL;
    END_STRUCT;
END_TYPE

VAR
    Pump1 : ST_MotorFlags;
    Pump2 : ST_MotorFlags;
END_VAR
```

Structures keep flags with the equipment they describe and make it easy to pass a whole set to a function block through `VAR_IN_OUT`.

### Packing Flags Into Words

Status words and control words pack many flags for communications to an HMI, SCADA system, or another controller.

| Bit | Meaning |
| --- | --- |
| 0 | Running |
| 1 | Fault |
| 2 | Ready |
| 3 | Auto mode |
| 4 to 15 | Reserved |

```iecst
Status_Word.0 := Running;      (* vendor-dependent bit access *)
Status_Word.1 := Fault;
```

A portable alternative uses arithmetic and masks instead of bit-in-word syntax:

```iecst
Status_Word := 16#0000;
IF Running THEN Status_Word := Status_Word OR 16#0001; END_IF;
IF Fault   THEN Status_Word := Status_Word OR 16#0002; END_IF;
```

Byte order and bit numbering conventions can differ between the controller and the receiving system, so document and test them. [Unverified: word and byte ordering vary by platform and protocol.]

### Memory Usage and Address Management

| Concern | Guidance |
| --- | --- |
| Fixed memory maps | On platforms with a marker area, allocate address ranges per function and keep a map |
| Address collisions | Two variables mapped to the same `%MX` address share storage and overwrite each other |
| Symbolic allocation | Let the compiler allocate storage unless the address must be known to an external system |
| Externally visible bits | Fix addresses only for bits read by an HMI, gateway, or another controller |
| Unused bits | Do not repurpose bits without checking every reference |
| Memory size | Large flag arrays consume memory, and limits vary by controller |

Use the tool's **cross-reference** feature to list every read and write of a bit before changing or deleting it.

### Testing and Troubleshooting

| Symptom | Likely Cause | Check |
| --- | --- | --- |
| Flag never turns on | Its rung is never true, or another rung overwrites it | Cross-reference for other writers |
| Flag turns on late | Reader placed above writer | Rung order |
| Flag stuck ON | Latch with no reset path, or reset rung skipped by a jump | Reset conditions and jumped regions |
| Flag ON after power-up when it should be OFF | Retained flag | Retention declaration |
| Spurious event at startup | Uninitialized previous-value or edge memory | First-scan handling |
| Two flags never change together as expected | Different tasks or scan positions | Task assignment and ordering |
| Unexpected value change | Address overlap or bit-in-word write from elsewhere | Memory map and cross-reference |

During online monitoring, most tools show flag values live and highlight passing contacts. A highlighted NC contact means its flag is FALSE. Forcing an internal bit can help isolate a fault, but it changes program behavior and must follow the site's safety rules for forcing.

### Alternatives to Raw Flags

| Need | Better Construct |
| --- | --- |
| Latching | Seal-in circuit or `SR`/`RS` function blocks |
| Sequencing | Enumerated state variable with `CASE`, or SFC |
| One-scan pulse | `R_TRIG` and `F_TRIG` function blocks |
| Repeated per-device flags | Structure or function block instance per device |
| Many related on/off states | Enumeration or bit set with named constants |
| Blink or clock | Timer-based generator function block |

### Best Practices

- Use **symbolic, descriptive names** and declare flags in variable sections rather than depending on absolute addresses.
- Give every flag **one writer** and a documented set and reset condition.
- Use flags to split large logic into named stages, and order rungs so flags are written before they are read.
- Keep flags for a device together in a structure or function block.
- Prefer seal-ins, `SR`/`RS` blocks, `CASE` state machines, or SFC over scattered set/reset step bits.
- Initialize flags explicitly, and handle the first scan and restarts deliberately.
- Retain only the flags whose persistence is required, and never retain hazardous run commands.
- Isolate vendor-specific system flags behind your own named variables.
- Keep an address map wherever fixed memory addresses are used, and check cross-references before modifying bits.
- Do not implement safety functions with standard internal flags. Use certified safety components. [Unverified: required performance levels depend on the machine, region, and standards applied.]

### Common Pitfalls

- Writing one flag from several rungs, so the last write wins and behavior depends on rung order.
- Reading a flag above the rung that writes it and seeing a one-scan lag.
- Building sequences from many independent set/reset bits, leaving two steps active or none.
- Retaining a run or mode flag that restarts equipment or leaves a stale state after power returns.
- Latching a flag with no clear reset path.
- Reusing one memory bit for two purposes, or overlapping addresses in a fixed memory map.
- Assuming a system flag exists, or behaves the same, on another platform.
- Relying on default initial values instead of initializing explicitly.
- Jumping over rungs that reset a flag, leaving it at its last value.
- Sharing an edge-detection memory bit between two contacts.
- Forgetting that a flag written in one task may be read mid-update in another task.
- Using undocumented flags whose meaning only the original author knows.

**Conclusion**

Internal memory bits and flags are the working storage of ladder logic: they hold intermediate results, remember states, mark modes and sequence steps, carry one-scan pulses, and support handshakes between parts of a program. Their value depends on discipline: descriptive symbolic names, a single writer per flag, rung ordering that writes before reading, deliberate initialization and retention choices, and isolation of vendor-specific system flags. Where flags multiply, structures, `SR`/`RS` blocks, enumerated state machines, and SFC provide clearer and safer alternatives to hand-built bit networks.

**Related Topics**

- Variable declarations, scope, and retention qualifiers
- Output coils, latches, and unlatches
- Rising-edge and falling-edge detection instructions
- Rung ordering and scan sequence effects
- First-scan handling, startup, and warm/cold restart behavior
- Seal-in circuits and start/stop design patterns
- State machine design in ST and SFC
- Structures, arrays, and user-defined data types for device flags
- Direct addressing and memory maps across vendors
- HMI and SCADA status/command word design