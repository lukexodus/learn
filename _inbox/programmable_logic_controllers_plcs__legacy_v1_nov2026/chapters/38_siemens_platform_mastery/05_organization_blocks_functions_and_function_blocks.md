## Organization Blocks, Functions, and Function Blocks


### Overview

A Siemens S7-1200 or S7-1500 user program is built from **blocks**. Three block types form its structure:

- **Organization blocks (OBs)** are the entry points called by the CPU's operating system. They define *when* code runs (every cycle, at startup, on a timer, or on an error event).
- **Functions (FCs)** are reusable code blocks *without* their own memory. They compute results from parameters and temporary data.
- **Function blocks (FBs)** are reusable code blocks *with* memory. Their persistent data is stored in an **instance data block (instance DB)**, so each call can keep its own state.

In **TIA Portal** (Siemens' engineering framework for STEP 7), these blocks are created under **Program blocks** in the project tree. A **data block (DB)** is a named memory container. The **process image** is a CPU-side copy of the I/O signals, refreshed at defined points in the cycle. The CPU's **operating modes** are STOP, STARTUP, and RUN.

Block availability, event types, priorities, nesting depths, and defaults vary by CPU family (S7-1200 versus S7-1500), firmware version, and TIA Portal version. Verify specifics in the device manual.

### Program Structure

```mermaid
flowchart TD
    OS["CPU operating system"] --> OB1["OB1 Main (cyclic)"]
    OS --> OB100["OB100 Startup"]
    OS --> OB30["OB30 Cyclic interrupt"]
    OS --> OB40["OB40 Hardware interrupt"]
    OS --> OB82["OB82 / OB86 Diagnostic and rack events"]
    OB1 --> FBA["FB_Area (instance DB)"]
    FBA --> FBV["FB_Valve (multi-instance)"]
    FBA --> FCS["FC_Scale (no memory)"]
    OB30 --> FBF["FB_LowPass (instance DB)"]
    OB82 --> FCD["FC_LogFault"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 400" width="860" height="400" role="img" aria-label="Block call hierarchy with instance data blocks">
<title>(svg_diagram) Block Call Hierarchy with Instance Data Blocks</title>
<rect width="860" height="400" fill="#ffffff" />
<text x="430" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="17" font-weight="bold" fill="#111111">(svg_diagram) Block Call Hierarchy with Instance Data Blocks</text>
<rect x="30" y="60" width="170" height="60" rx="6" fill="#fff4d6" stroke="#b58900" stroke-width="2" />
<text x="115" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">OB1 Main</text>
<text x="115" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Cyclic, lowest priority</text>
<rect x="260" y="60" width="190" height="60" rx="6" fill="#e3f1fb" stroke="#1f6fb2" stroke-width="2" />
<text x="355" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">FB_Area</text>
<text x="355" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Has memory</text>
<rect x="500" y="60" width="150" height="60" rx="6" fill="#e6f6e6" stroke="#2e7d32" stroke-width="2" />
<text x="575" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">DB_Area</text>
<text x="575" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Instance DB</text>
<rect x="260" y="170" width="190" height="60" rx="6" fill="#e3f1fb" stroke="#1f6fb2" stroke-width="2" />
<text x="355" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">FB_Valve (x N)</text>
<text x="355" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Multi-instance</text>
<text x="575" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Valve data lives inside</text>
<text x="575" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">the parent instance DB</text>
<rect x="500" y="260" width="150" height="60" rx="6" fill="#f3e5f5" stroke="#7b1fa2" stroke-width="2" />
<text x="575" y="286" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">FC_Scale</text>
<text x="575" y="306" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">No memory (Temp only)</text>
<rect x="30" y="260" width="170" height="60" rx="6" fill="#ffebee" stroke="#c62828" stroke-width="2" />
<text x="115" y="286" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">OB30 Cyclic interrupt</text>
<text x="115" y="306" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Preempts OB1</text>
<rect x="260" y="260" width="190" height="60" rx="6" fill="#e3f1fb" stroke="#1f6fb2" stroke-width="2" />
<text x="355" y="286" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">FB_LowPass</text>
<text x="355" y="306" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Own instance DB</text>
<line x1="200" y1="90" x2="258" y2="90" stroke="#444444" stroke-width="2" marker-end="url(#arrh)" />
<line x1="450" y1="90" x2="498" y2="90" stroke="#444444" stroke-width="2" stroke-dasharray="5,4" marker-end="url(#arrh)" />
<line x1="355" y1="120" x2="355" y2="168" stroke="#444444" stroke-width="2" marker-end="url(#arrh)" />
<line x1="450" y1="215" x2="520" y2="262" stroke="#444444" stroke-width="2" marker-end="url(#arrh)" />
<line x1="200" y1="290" x2="258" y2="290" stroke="#444444" stroke-width="2" marker-end="url(#arrh)" />
<text x="430" y="365" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Solid arrow = call. Dashed arrow = data storage. OBs are called by the CPU, never by other blocks.</text>
</svg>

### CPU Operating Model

#### Operating Modes

- **STOP**: the user program does not run. The CPU can be programmed, and outputs go to their configured substitute or hold values.
- **STARTUP**: the CPU initializes memory, executes the startup OB(s), and then moves to RUN. Interrupt events that occur during startup are queued and are not processed until RUN is entered.
- **RUN**: the cyclic program (OB1 and any other program cycle OBs) executes, and event-driven OBs run when their events occur.

#### Cycle Flow

```mermaid
flowchart TD
    A["Power on / STOP to RUN"] --> B["STARTUP: initialize, run OB100"]
    B --> C["Update process image of inputs"]
    C --> D["Run program cycle OBs (OB1, OB123+)"]
    D --> E["Update process image of outputs"]
    E --> F["Communication and background tasks"]
    F --> C
    G["Event occurs (timer, hardware, fault)"] -.->|"higher priority preempts"| D
```

At the start of each cycle the CPU copies module inputs into the process image of inputs (PII). The program then reads that snapshot. At the end of the cycle, the process image of outputs (PIQ) is written to the output modules. Event-driven OBs preempt the cyclic program according to priority, and may use their own process image partitions or direct peripheral access.

#### Startup Behavior

| Setting (CPU properties > Startup) | Meaning |
| --- | --- |
| No restart | CPU remains in STOP after power-up |
| Warm restart, RUN | CPU starts and goes to RUN |
| Warm restart, operating mode before POWER OFF | CPU returns to the mode it had before power loss |
| Comparison of preset to actual configuration | Controls whether the CPU starts when installed hardware differs from the project |

A **warm restart** clears non-retentive data (bit memory, DB variables that are not retentive) and keeps retentive data. Startup OBs are run once during this phase. [Unverified: available restart types and menu wording vary by CPU and TIA Portal version.]

### Organization Blocks

#### Characteristics

- OBs are called by the **operating system**, not by other blocks. An OB can call FCs and FBs, but it cannot be called from the program.
- Each OB has an **event class**, a **priority**, and a **start information interface** (temporary variables that describe the event).
- Different event sources require different OB types, and several OBs of the same type can often be created using free OB numbers (123 and above).

#### OB Types and Typical Numbers

| OB type | Typical OB numbers | Triggered by |
| --- | --- | --- |
| Startup | OB100, 123+ | Transition from STOP to RUN |
| Program cycle | OB1, 123+ | Cyclic execution in RUN. Several can exist and run in number order. |
| Time-of-day interrupt | OB10 to OB17, 123+ | A configured date and time, with optional repetition |
| Time-delay interrupt | OB20 to OB23, 123+ | A delay started by the `SRT_DINT` instruction |
| Cyclic interrupt | OB30 to OB38, 123+ | A fixed time interval, with phase offset |
| Hardware interrupt | OB40 to OB47, 123+ | A module event, such as an edge, limit, or counter event |
| Status interrupt | OB55 | A status change of a DP slave or PROFINET device [Unverified: CPU dependent] |
| Update interrupt | OB56 | A parameter update of a DP slave or PROFINET device [Unverified: CPU dependent] |
| Profile interrupt | OB57 | A manufacturer-specific event [Unverified: CPU dependent] |
| Diagnostic error interrupt | OB82 | A module reports a diagnostic event (for example wire break) |
| Pull or plug of modules | OB83 | A module is removed or inserted |
| Rack or station failure | OB86 | An IO device or distributed rack fails or returns |
| Time error | OB80 | Cycle time exceeded, or an interrupt is lost |
| Programming error | OB121 | A runtime error in a block (e.g., invalid array index, divide by zero in some cases) |
| I/O access error | OB122 | A failed direct access to an I/O module |
| Synchronous cycle | OB61 to OB64 | Isochronous (synchronized) operation |
| MC servo and related | OB91, OB92, OB95, OB67, OB68 | Motion control cycle events (technology objects) |

Availability and numbering differ by CPU. A time-critical or special-purpose OB type that is not offered for a given CPU will not appear in the **Add new block** dialog.

#### Priorities and Preemption

- Each OB has a **priority** that defines which events can interrupt which. In S7-1500 CPUs, priority numbers run from 1 (lowest) to 26 (highest). [Unverified: confirm the range and the configurable priorities for your CPU.]
- A **higher-priority OB preempts** a lower-priority OB. When it finishes, the lower-priority OB continues from the point of interruption.
- Events of the **same priority** are queued and handled in the order they arrive.
- If an interrupt event cannot be processed (for example because the event queue for that OB is full), it is lost and a time error event can be raised.
- OB121 and OB122 inherit the priority of the OB in which the error occurred.

Typical default priorities (they vary by CPU and are configurable in the OB properties):

| OB type | Typical default priority |
| --- | --- |
| Program cycle (OB1) | 1 |
| Startup | 1 |
| Time-of-day | 2 |
| Time-delay | 3 |
| Status, update, profile | 4 |
| Diagnostic error | 5 |
| Pull/plug, rack failure | 6 |
| Cyclic interrupt (OB30) | 8 |
| Hardware interrupt | 16 |
| Time error (OB80) | 22 |

#### OB Start Information

When an OB is created, its interface contains **temporary variables** filled by the system with event data. Examples:

| OB | Typical start information |
| --- | --- |
| OB1 | `Initial_Call` (TRUE on the first cycle after startup), `Remanence` |
| OB100 | `LostRetentive`, `LostRTC` (retentive memory or real-time clock lost) |
| OB30 | `Initial_Call`, `Event_Count` (lost or pending events) |
| OB40 | `LADDR` (hardware ID of the triggering module), `Event_Type`, `Chan` (channel) |
| OB82 | `IOstate`, `LADDR`, `Channel`, `MultiError` |
| OB86 | `LADDR`, `Event_Class`, `Fault_ID` |
| OB121 / OB122 | Fault identifiers, block type and number of the failing block [Unverified: names vary] |

The exact variable names and types depend on the OB and the CPU. Check the OB's interface in the editor.

#### Cycle Time Monitoring

- **Maximum cycle time** (CPU properties > Cycle time) defaults to 150 ms on many CPUs. If OB1 exceeds it, a time error event is raised and OB80 is called if present. If the cycle exceeds the limit by a large factor (commonly twice the setting), or if no OB80 exists on CPUs that require one, the CPU goes to STOP. [Unverified: exact response differs by CPU.]
- **Minimum cycle time** (optional) pads short cycles, which reduces jitter in the cycle time.
- **Communication load** (%) reserves CPU time for communication tasks and so affects the cycle time.

#### Cycle Time and Interrupt Load

The effective cycle time includes I/O updates, user program time, communication processing, and time stolen by interrupt OBs:

$$T_{cycle} = T_{PII} + T_{OB1} + T_{PIQ} + T_{comm} + T_{int}$$

For periodic interrupt OBs with execution time $C_i$ and period $T_i$, the CPU utilization they cause is:

$$U_{int} = \sum_{i} \frac{C_i}{T_i}$$

To a first approximation (ignoring overhead), the OB1 execution time is stretched to:

$$T_{OB1,eff} \approx \frac{T_{OB1}}{1 - U_{int}}$$

**Example**

An OB30 at 10 ms takes 0.8 ms, and an OB35 at 50 ms takes 3 ms:

$$U_{int} = \frac{0.8}{10} + \frac{3}{50} = 0.08 + 0.06 = 0.14$$

If OB1 alone would need 12 ms, then $T_{OB1,eff} \approx 12 / (1 - 0.14) \approx 13.95\,ms$. Keep total utilization well below 1, and keep each interrupt's execution time short relative to its period. A cyclic interrupt whose execution time approaches its period will miss events and trigger OB80.

#### Cyclic Interrupt Configuration

In an OB30-type block's properties (Properties > General > Cyclic interrupt):

- **Cycle time**: for example 10 ms (the minimum depends on the CPU).
- **Phase offset**: a delay used to spread several cyclic OBs so they do not all fire at the same instant.
- **Priority**: set according to the criticality of the task.

Use cyclic interrupts for control loops, filters, and other code that needs a constant sampling interval. Do not use OB1 for tasks that require a fixed time base, because the cycle time varies.

**Example**

A startup OB that initializes a machine state block (use the editor's OB template, which creates the start information variables automatically):

```scl
// OB100 "Startup"
"DB_Machine".State       := 0;       // IDLE
"DB_Machine".AlarmWord   := 16#0000;
"DB_Machine".CycleCount  := 0;
"Motor_Contactor"        := FALSE;   // ensure a known output state
```

A diagnostic OB (rack or station failure) that records the event. The interface variables are provided by the OB template, and their names and types should be checked in the editor:

```scl
// OB86 "Rack or station failure"
// #LADDR       : hardware ID of the failed station
// #Event_Class : event class byte (16#39 = event incoming, 16#38 = event outgoing)
IF #Event_Class = 16#39 THEN
   "DB_Diag".StationFailureCount := "DB_Diag".StationFailureCount + 1;
   "DB_Diag".LastFailedLaddr     := #LADDR;
   "DB_Diag".AnyStationFault     := TRUE;
ELSIF #Event_Class = 16#38 THEN
   "DB_Diag".AnyStationFault := FALSE;   // simplified: a real design tracks each station
END_IF;
```

[Unverified: event class values and the OB86 interface vary by CPU and firmware. Confirm in the instruction help.]

### Functions (FC)

#### Characteristics

- An FC has **no static memory** and no instance DB. Its local variables are in the **Temp** (local stack) area and are **undefined at each call**, so initialize them before use.
- An FC can return a **value** (declared in its header, e.g., `FUNCTION "FC_Scale" : Real`) or return nothing (`Void`).
- An FC can be called from OBs, FBs, and other FCs.
- Values that must persist between calls must live outside the FC (in a global DB, tag, or an FB's instance).
- FCs are well suited to **stateless computations**: scaling, conversions, checksums, limit checks, and utility routines.

#### Block Interface Sections

| Section | FC | FB | OB |
| --- | --- | --- | --- |
| Input | Yes | Yes | No (start information is in Temp) |
| Output | Yes | Yes | No |
| InOut | Yes | Yes | No |
| Static | No | Yes | No |
| Temp | Yes | Yes | Yes |
| Constant | Yes | Yes | Yes |
| Return value | Yes | No | No |

#### Parameter Passing

- **Input** parameters are read by the block. **Output** parameters are written by the block. **InOut** parameters are read and written.
- Small elementary types are generally passed by value (copy). Structured types (arrays, structures, UDTs) and large data are generally passed by reference. [Unverified: the exact mechanism depends on the CPU, the block's access mode, and the data type.]
- In LAD and FBD, a call box offers **EN** (enable) and **ENO** (enable out) pins. If EN is FALSE, the block is not executed, and ENO reflects the result of execution when the block ran.
- In SCL, an FC with a return value can be used as an expression, and an FC without a return value is called as a statement.

**Example**

A scaling function that maps a raw value linearly to engineering units:

$$y = y_{min} + \frac{x - x_{min}}{x_{max} - x_{min}} \cdot (y_{max} - y_{min})$$

```scl
FUNCTION "FC_Scale" : Real
{ S7_Optimized_Access := 'TRUE' }
VERSION : 0.1
   VAR_INPUT
      x    : Real;
      xMin : Real;
      xMax : Real;
      yMin : Real;
      yMax : Real;
   END_VAR
   VAR_TEMP
      span : Real;
      r    : Real;
   END_VAR
BEGIN
   #span := #xMax - #xMin;
   IF #span = 0.0 THEN
      #FC_Scale := #yMin;     // protect against division by zero
      RETURN;
   END_IF;
   #r := (#x - #xMin) / #span;
   #r := LIMIT(MN := 0.0, IN := #r, MX := 1.0);   // clamp to 0..1
   #FC_Scale := #yMin + #r * (#yMax - #yMin);
END_FUNCTION
```

Calling it from OB1 (the raw analog value spans 0 to 27648 for typical unipolar ranges, which depends on the module's configuration):

```scl
"Tank_Level_Pct" := "FC_Scale"(x    := INT_TO_REAL("Tank_Level_Raw"),
                               xMin := 0.0,
                               xMax := 27648.0,
                               yMin := 0.0,
                               yMax := 100.0);
```

### Function Blocks (FB)

#### Characteristics

- An FB has **static memory** that persists between calls, stored in an **instance data block (instance DB)**. An instance DB holds the Input, Output, InOut, and Static variables of one FB instance.
- Each call of an FB uses its own instance, so one FB definition can control many devices (motors, valves, controllers) with independent state.
- FBs are the right choice for **equipment modules and state machines**: anything with memory, timers, edge detection, or sequence state.
- FB calls can be assigned either a **single instance** (its own DB) or a **multi-instance** (data stored inside the calling FB's instance DB). Multi-instance keeps the DB count low and keeps the data of an equipment group together.
- GRAPH (sequential control) blocks are FBs.
- FB static variables can be configured per variable as **Non-retain**, **Retain**, or **Set in IDB** (the instance DB decides), where optimized access and the CPU support it.

#### Instance Types

| Instance type | Created | Data location | Typical use |
| --- | --- | --- | --- |
| Single instance | When an FB call is inserted in the program editor | Own instance DB (e.g., `DB_Valve1`) | A few independent devices, or top-level blocks |
| Multi-instance | A static variable of the FB type, declared in a parent FB | Inside the parent's instance DB | Equipment groups, arrays of devices, library design |
| Parameter instance | An InOut parameter of the FB type | In the caller-supplied instance | Generic algorithms that operate on an external instance (use with care) |
| Array of FB instances | A static array whose element type is the FB, called in a loop | Inside the parent's instance DB | Groups of identical devices [Unverified: availability depends on CPU and TIA Portal version] |

IEC timers, counters, and edge detectors are instances too. Declaring `TON_TIME` or `R_TRIG` as a static variable creates a multi-instance inside the FB, which keeps timers independent between instances.

#### Instance Data Retention

Values in an instance DB persist across calls and across RUN/STOP transitions, unless the CPU is restarted (a warm restart resets non-retentive data to the start values), the block is reinitialized by a download that changes its structure, or a memory reset is performed. Choosing which variables are retentive is a design decision, because retentive memory is limited.

**Example**

A valve control FB with feedback supervision, a travel-time timeout, and a fault latch:

```scl
FUNCTION_BLOCK "FB_Valve"
{ S7_Optimized_Access := 'TRUE' }
VERSION : 0.1
   VAR_INPUT
      Open_Cmd   : Bool;
      FB_Open    : Bool;            // limit switch: valve fully open
      FB_Closed  : Bool;            // limit switch: valve fully closed
      Reset      : Bool;            // fault reset
      TravelTime : Time := T#5s;    // allowed travel time
   END_VAR
   VAR_OUTPUT
      Open_Out   : Bool;
      Fault      : Bool;
      State      : Int;             // 0 closed, 1 travelling, 2 open, 99 fault
   END_VAR
   VAR
      tTravel    : TON_TIME;        // multi-instance timer
      resetEdge  : R_TRIG;          // multi-instance edge detector
      travelling : Bool;
   END_VAR
BEGIN
   #resetEdge(CLK := #Reset);
   IF #resetEdge.Q THEN
      #Fault := FALSE;
   END_IF;

   #Open_Out := #Open_Cmd AND NOT #Fault;

   // Valve is travelling when the commanded position is not yet confirmed
   #travelling := (#Open_Out AND NOT #FB_Open)
               OR (NOT #Open_Out AND NOT #FB_Closed);

   #tTravel(IN := #travelling, PT := #TravelTime);
   IF #tTravel.Q THEN
      #Fault := TRUE;
   END_IF;

   IF #Fault THEN
      #State := 99;
   ELSIF #FB_Open AND NOT #FB_Closed THEN
      #State := 2;
   ELSIF #FB_Closed AND NOT #FB_Open THEN
      #State := 0;
   ELSE
      #State := 1;
   END_IF;
END_FUNCTION_BLOCK
```

Calling it from OB1 as a single instance (`"DB_Valve1"` is the instance DB):

```scl
"DB_Valve1"(Open_Cmd   := "Valve1_Cmd",
            FB_Open    := "Valve1_LS_Open",
            FB_Closed  := "Valve1_LS_Closed",
            Reset      := "Reset_PB",
            TravelTime := T#8s);

"Valve1_Out"  := "DB_Valve1".Open_Out;
"Valve1_Fault":= "DB_Valve1".Fault;
```

Calling several valves as multi-instances inside an area FB, with an array of instances:

```scl
FUNCTION_BLOCK "FB_ValveGroup"
{ S7_Optimized_Access := 'TRUE' }
VERSION : 0.1
   VAR_INPUT
      Cmd      : Array[1..4] of Bool;
      LS_Open  : Array[1..4] of Bool;
      LS_Closed: Array[1..4] of Bool;
      Reset    : Bool;
   END_VAR
   VAR_OUTPUT
      Out      : Array[1..4] of Bool;
      AnyFault : Bool;
   END_VAR
   VAR
      valves   : Array[1..4] of "FB_Valve";   // array of multi-instances
   END_VAR
   VAR_TEMP
      i : Int;
   END_VAR
BEGIN
   #AnyFault := FALSE;
   FOR #i := 1 TO 4 DO
      #valves[#i](Open_Cmd  := #Cmd[#i],
                  FB_Open   := #LS_Open[#i],
                  FB_Closed := #LS_Closed[#i],
                  Reset     := #Reset);
      #Out[#i]  := #valves[#i].Open_Out;
      #AnyFault := #AnyFault OR #valves[#i].Fault;
   END_FOR;
END_FUNCTION_BLOCK
```

Support for arrays of FB instances and for calling them in loops depends on the CPU and TIA Portal version.

**Output**

Behavior of `FB_Valve` (travel time 5 s):

| Time | Open_Cmd | FB_Open | FB_Closed | Open_Out | State | Fault |
| --- | --- | --- | --- | --- | --- | --- |
| t0 | FALSE | FALSE | TRUE | FALSE | 0 (closed) | FALSE |
| t1 | TRUE | FALSE | FALSE | TRUE | 1 (travelling) | FALSE |
| t1 + 2 s | TRUE | TRUE | FALSE | TRUE | 2 (open) | FALSE |
| t2 | TRUE | FALSE | FALSE | TRUE | 1 (travelling, stuck) | FALSE |
| t2 + 5 s | TRUE | FALSE | FALSE | FALSE | 99 (fault) | TRUE |
| t3 (Reset edge, feedback still missing) | TRUE | FALSE | FALSE | TRUE | 1 | FALSE (re-armed, times out again) |

Each instance keeps its own timer and fault state, so one stuck valve does not affect the others.

### Time-Based Control in a Cyclic Interrupt

A cyclic interrupt provides a stable sampling time $T_s$. A first-order low-pass filter with time constant $T_f$ is:

$$y_k = y_{k-1} + \alpha \,(x_k - y_{k-1}), \qquad \alpha = \frac{T_s}{T_f + T_s}$$

```scl
FUNCTION_BLOCK "FB_LowPass"
{ S7_Optimized_Access := 'TRUE' }
VERSION : 0.1
   VAR_INPUT
      In : Real;
      Ts : Real;      // sampling time in seconds (matches the OB cycle time)
      Tf : Real;      // filter time constant in seconds
   END_VAR
   VAR_OUTPUT
      Out : Real;
   END_VAR
   VAR
      y           : Real;
      initialized : Bool;
   END_VAR
   VAR_TEMP
      alpha : Real;
   END_VAR
BEGIN
   IF NOT #initialized THEN
      #y := #In;                 // start from the first measured value
      #initialized := TRUE;
   END_IF;

   IF (#Ts + #Tf) > 0.0 THEN
      #alpha := #Ts / (#Ts + #Tf);
   ELSE
      #alpha := 1.0;             // no filtering
   END_IF;

   #y   := #y + #alpha * (#In - #y);
   #Out := #y;
END_FUNCTION_BLOCK
```

Called from OB30 (cycle time 10 ms):

```scl
// OB30 "Cyclic interrupt 10 ms"
"DB_PressureFilter"(In := INT_TO_REAL("AI_Pressure_Raw"),
                    Ts := 0.010,
                    Tf := 0.100);
"Pressure_Filtered" := "DB_PressureFilter".Out;
```

**Output**

With $T_s = 10\,ms$ and $T_f = 100\,ms$, $\alpha = 0.01/0.11 \approx 0.0909$. A step in the input from 0 to 100 (after the filter was initialized at 0) gives:

| Sample $k$ | $x_k$ | $y_k$ |
| --- | --- | --- |
| 0 | 0 | 0.00 |
| 1 | 100 | 9.09 |
| 2 | 100 | 17.36 |
| 3 | 100 | 24.87 |

The output approaches 100 with time constant $T_f$. If the OB is delayed (jitter) or the real period differs from the `Ts` parameter, the filter behaves differently from the design. Keep `Ts` equal to the OB's cycle time.

### Choosing Between OB, FC, and FB

```mermaid
flowchart TD
    A["New piece of logic"] --> B{"Triggered by a CPU event or time base?"}
    B -->|"Yes"| C["Use an OB (cyclic, startup, interrupt, fault)"]
    B -->|"No"| D{"Needs memory between calls? (state, timers, edges, filters)"}
    D -->|"Yes"| E["Use an FB with an instance DB"]
    D -->|"No"| F{"Pure calculation or utility?"}
    F -->|"Yes"| G["Use an FC (return value or outputs)"]
    F -->|"No"| H["Reconsider the split: group related logic into an FB"]
    E --> I{"Many identical devices?"}
    I -->|"Yes"| J["Multi-instance or array of instances, with a UDT for shared data"]
    I -->|"No"| K["Single instance DB"]
```

| Aspect | OB | FC | FB |
| --- | --- | --- | --- |
| Called by | Operating system | Other blocks | Other blocks |
| Own memory | Temp only | Temp only | Static data in an instance DB |
| Multiple copies with separate data | Not applicable | No | Yes (instances) |
| Return value | No | Yes | No (use Output parameters) |
| Typical content | Entry points, event handlers | Scaling, conversion, checks | Devices, controllers, state machines |
| Reuse | Low | High | High |
| Languages | LAD, FBD, SCL (STL on S7-1500) | LAD, FBD, SCL (STL on S7-1500) | LAD, FBD, SCL, GRAPH (S7-1500), STL (S7-1500) |

### Layered Program Design

A common structure separates responsibilities into layers:

| Layer | Content | Typical blocks |
| --- | --- | --- |
| Entry | Event handling and top-level calls | OB1, OB100, OB30, OB82, OB86 |
| Area / machine | Sequence and coordination | `FB_Line1`, `FB_Mixer` |
| Equipment module | Individual devices | `FB_Motor`, `FB_Valve`, `FB_PIDLoop` |
| Utilities | Stateless helpers | `FC_Scale`, `FC_Limit`, `FC_Checksum` |
| Data | Shared structures and interfaces | UDTs, global DBs for HMI |

Guidelines:

- Keep OBs **thin**: they call a few top-level blocks rather than contain logic.
- Pass data **through parameters** instead of reaching into global tags from inside reusable blocks. This keeps blocks portable and testable.
- Put shared structures in **UDTs** so interface changes happen in one place.
- Use **library types** (versioned FBs, FCs, and UDTs) for blocks that are reused across projects.
- Document the interface: comments on every parameter, block title, and network comments.

### Block Properties and Management

| Property | Effect |
| --- | --- |
| Programming language | LAD, FBD, SCL, STL, or GRAPH (availability varies by CPU and block type) |
| Optimized block access | Symbolic-only storage that the compiler lays out. Recommended default. |
| Know-how protection | Hides block code with a password while allowing it to be called |
| Version, author, family | Documentation and library management |
| Block number | Automatic or manual. Manual numbering is useful for standardized ranges. |
| Handle errors within block | Enables block-local error handling (for example, with `GetError` and `GetErrorID` in SCL) instead of CPU-level handling through OB121 or OB122 [Unverified: availability varies by CPU and version] |
| Enable ENO / EN generation | Allows EN and ENO behavior for the block in LAD and FBD |

**Interface changes**: modifying the interface of an FC or FB (adding, deleting, or renaming parameters) makes its callers **inconsistent**. Update the calls (the editor offers an **Update block call** action) and recompile. Changing the interface of an FB also changes the structure of its instance DBs. A download can reinitialize those DBs, which resets actual values. Retain settings and **Download without reinitialization** (where available) can reduce the impact.

### Call Depth and Local Memory

- **Nesting depth** (how deeply blocks call other blocks) is limited and varies by CPU and priority class. [Unverified: values of around 16 to 24 are commonly quoted. Confirm in the manual.]
- **Temp** variables use the CPU's local data stack, and each priority class has a limited local data size. Large temporary arrays or structures can exhaust it. Keep large buffers in DBs.
- Recursion (a block calling itself, directly or indirectly) is not a supported design pattern for these controllers. Avoid it.

### Testing and Debugging

- **Program status** (monitoring in the editor) shows live values for LAD, FBD, and SCL.
- **Watch tables** monitor and modify tags and DB variables, including instance DB variables.
- **Breakpoints and step-by-step execution** are available on CPUs and TIA Portal versions that support the test mode with breakpoints. [Unverified: support varies by CPU.]
- **Call environment** and **call structure** views show where a block is called and the dependency tree.
- **Cross-references** list every use of a block.
- **PLCSIM** and **PLCSIM Advanced** allow simulation, including time-based interrupt behavior, before hardware is available.
- The **Trace** function records values with a defined trigger and sampling time, which is useful for checking cyclic interrupt behavior.

### Common Pitfalls

- **Using FCs where state is needed**: an FC forgets everything between calls. Use an FB, or you will see edge detection, timers, and latches that never work.
- **Sharing one instance DB between unrelated calls**: two different devices calling the same single instance overwrite each other's state. Use one instance per device.
- **Uninitialized Temp variables**: Temp memory contains undefined data on entry. Assign a value before reading it.
- **Long interrupt OBs**: heavy code in a cyclic or hardware interrupt starves lower-priority OBs and can trigger time errors.
- **Cyclic interrupt jitter ignored**: filters and integrators that assume a fixed $T_s$ become inaccurate if the OB runs late. Keep interrupt execution time small, set priorities deliberately, and monitor `Event_Count` or the time error OB.
- **No OB for error events**: a missing OB80, OB82, OB86, OB121, or OB122 can result in a CPU STOP or in undetected faults, depending on the CPU. Implement handlers that record events and keep the machine in a safe state.
- **Direct tag access inside reusable FBs**: this ties the block to one project's tag names. Use parameters.
- **Interface changes without an update plan**: renaming or reordering parameters marks callers inconsistent and can reset instance data on download.
- **Retentive mistakes**: marking too much as retentive wastes limited memory, while marking too little loses setpoints after a power cycle.
- **Out-of-range array indexes**: indexes derived from process data can trigger OB121. Validate and clamp them.
- **Mismatched time bases**: passing a sampling time `Ts` that differs from the actual OB cycle time produces wrong filter and controller behavior.
- **Multiple program cycle OBs with hidden dependencies**: additional OB123+ program cycle OBs run in number order, so their execution order is part of the design.
- **Assuming defaults are identical across CPUs**: OB numbers, default priorities, event queue sizes, and nesting depth differ.

**Key Points**

- OBs are CPU-called entry points that define when code runs. FCs are stateless routines, and FBs hold state in instance DBs.
- OB1 runs cyclically in RUN. Startup OBs run once at STOP-to-RUN. Interrupt and error OBs run on events and preempt lower-priority code.
- Priorities decide preemption. Same-priority events are queued and processed in order.
- The cycle time grows with interrupt load: $T_{OB1,eff} \approx T_{OB1}/(1 - U_{int})$, where $U_{int} = \sum C_i/T_i$.
- FBs support single instances, multi-instances, and arrays of instances, and instances keep independent timers, edge detectors, and state.
- FCs are best for pure calculations, and their Temp variables are undefined at each call.
- Interface changes make callers inconsistent and can reinitialize instance DBs.
- Keep OBs thin, pass data through parameters, use UDTs and libraries, and always implement the error OBs that the machine needs.

**Conclusion**

Organization blocks decide when code runs, functions provide stateless reusable logic, and function blocks provide reusable logic with memory. A program that keeps OBs thin, puts per-device state in function block instances, uses functions for pure calculations, and handles error events deliberately is easier to scale, test, and maintain, and it behaves more predictably under timing load.

**Related Topics**

- Cyclic interrupt timing, phase offset, and jitter analysis
- Hardware interrupts and process image partitions
- Time-of-day and time-delay interrupts
- Error handling with OB80, OB82, OB86, OB121, and OB122
- Multi-instance design and library types
- IEC timers, counters, and edge detection
- User-defined data types and global data block design
- State machine patterns in SCL and GRAPH
- Know-how protection and block versioning
- Debugging, trace, and PLCSIM simulation
- Motion control OBs and technology objects