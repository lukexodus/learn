## First Scan and Initialization Logic

### Overview

A **first scan** is the first complete pass of the user program after the controller starts running, either after power-up, a STOP-to-RUN transition, a program download, or a restart following a fault. **Initialization logic** is the code, plus the platform's startup mechanisms, that puts variables, devices, and the controlled process into a known, safe, consistent state before normal control begins.

Initialization matters because the controller may power up with values that are zero, retained from the last run, stale, or invalid. Physical inputs may not yet be valid, and the process may be in any state (a tank half full, a motor spinning down, a conveyor loaded).

- Memory contents at startup depend on the memory class (volatile, retentive, persistent) and the startup type (cold, warm, hot).
- Many instructions hold internal state (timers, counters, edge detectors, latches) that behaves unexpectedly on the first execution.
- Outputs must default to a safe condition, and automatic restart of machinery must be a deliberate decision rather than an accident of retained bits.

**Disclaimer:** Startup behavior, system bit names, prescan behavior, retentive-memory handling, and block-initialization rules vary by vendor, CPU family, firmware, and configuration. Always verify against the documentation for the specific controller and firmware in use.

### Startup Sequence Refresher

The **scan cycle** is the repeating loop in which a PLC reads inputs, executes the user program, writes outputs, and services communications. Before the first pass of that loop, the controller performs a startup sequence.

```mermaid
flowchart TD
    A["Power applied or STOP to RUN request"] --> B["Self-test and I/O configuration check"]
    B --> C{"Program and retained memory valid?"}
    C -- "No" --> D["Cold start: initialize all data to initial values"]
    C -- "Yes" --> E["Warm start: keep retentive data, initialize non-retentive data"]
    D --> F["Startup OB or prescan, if the platform provides one"]
    E --> F
    F --> G["First scan: first-scan indicator is TRUE"]
    G --> H["Initialization logic runs while outputs are held safe"]
    H --> I{"Init done and I/O healthy?"}
    I -- "No" --> H
    I -- "Yes" --> J["Normal scans: first-scan indicator is FALSE"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 270" width="900" height="270" role="img" aria-label="Startup timeline from power-up to normal scans">
<title>Startup Timeline (svg_diagram)</title>
<rect width="900" height="270" fill="#ffffff" />
<text x="20" y="28" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Startup Timeline (svg_diagram)</text>
<rect x="20" y="80" width="120" height="64" fill="#eeeeee" stroke="#555555" stroke-width="2" />
<text x="80" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Power-up</text>
<text x="80" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">self-test</text>
<rect x="164" y="80" width="120" height="64" fill="#eeeeee" stroke="#555555" stroke-width="2" />
<text x="224" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Restore memory</text>
<text x="224" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">retain / init</text>
<rect x="308" y="80" width="120" height="64" fill="#eeeeee" stroke="#555555" stroke-width="2" />
<text x="368" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Mode decision</text>
<text x="368" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">RUN or STOP</text>
<rect x="452" y="80" width="120" height="64" fill="#fff3cd" stroke="#b58900" stroke-width="2" />
<text x="512" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Prescan /</text>
<text x="512" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">startup OB</text>
<rect x="596" y="80" width="120" height="64" fill="#cfe8ff" stroke="#1f5fa8" stroke-width="2" />
<text x="656" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">First scan</text>
<text x="656" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">flag = TRUE</text>
<rect x="740" y="80" width="120" height="64" fill="#d9f2d9" stroke="#2e7d32" stroke-width="2" />
<text x="800" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Scan 2 .. n</text>
<text x="800" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">flag = FALSE</text>
<line x1="140" y1="112" x2="160" y2="112" stroke="#111111" stroke-width="1.5" />
<polygon points="160,107 168,112 160,117" fill="#111111" />
<line x1="284" y1="112" x2="304" y2="112" stroke="#111111" stroke-width="1.5" />
<polygon points="304,107 312,112 304,117" fill="#111111" />
<line x1="428" y1="112" x2="448" y2="112" stroke="#111111" stroke-width="1.5" />
<polygon points="448,107 456,112 448,117" fill="#111111" />
<line x1="572" y1="112" x2="592" y2="112" stroke="#111111" stroke-width="1.5" />
<polygon points="592,107 600,112 592,117" fill="#111111" />
<line x1="716" y1="112" x2="736" y2="112" stroke="#111111" stroke-width="1.5" />
<polygon points="736,107 744,112 736,117" fill="#111111" />
<line x1="20" y1="180" x2="716" y2="180" stroke="#c62828" stroke-width="3" />
<text x="368" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#c62828">Outputs held OFF / in safe state until initialization completes</text>
<line x1="596" y1="215" x2="716" y2="215" stroke="#1f5fa8" stroke-width="3" />
<text x="656" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1f5fa8">Initialization logic runs once</text>
<line x1="740" y1="215" x2="860" y2="215" stroke="#2e7d32" stroke-width="3" />
<text x="800" y="235" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#2e7d32">Normal control</text>
</svg>

**Key Points**

- Not every platform has a prescan phase or a dedicated startup block. The diagram shows the general pattern, and the exact stages vary.
- Initialization is not necessarily complete after one scan. Heavy initialization, device handshakes, and I/O validation can span many scans, which is why an explicit **initialization-done** status is recommended.

### Startup Types

| Startup type | Typical trigger | Retentive data | Non-retentive data | Typical use |
| --- | --- | --- | --- | --- |
| **Cold start** (full restart) | First download, memory reset, retention lost (dead battery), operator-requested cold restart | Reset to initial values | Reset to initial values | Return to a known factory state |
| **Warm start** (restart) | Power cycle or STOP-to-RUN with memory intact | Kept | Reset to initial values | Normal restart, resume with saved setpoints and counters |
| **Hot start** (resume) | Short power dip or STOP-to-RUN on platforms that support it | Kept | Kept (execution resumes where it stopped) | Ride-through of brief interruptions |

Notes:

- Many modern controllers implement only a warm-start-style behavior for ordinary STOP-to-RUN transitions. Siemens S7-300/400 define distinct startup OBs for complete (cold), warm, and hot restarts, while S7-1200/1500 CPUs use a single startup OB model. [Inference: exact options depend on CPU family and configuration, so check the CPU manual.]
- Some platforms do not clear ordinary tag values at power-up. They retain the last value unless the program explicitly reinitializes it. This is a common source of surprises for engineers moving between platforms.
- A **program download** typically loads the configured initial values, while an **online edit** typically does not reinitialize existing variables. Changing an initial value online therefore may have no effect until the next cold start or download.

### Memory Classes and Initial Values

| Memory class | Survives power loss? | Survives download / cold start? | Typical implementation |
| --- | --- | --- | --- |
| Volatile | No | No | Standard RAM variables on platforms that clear them |
| Retentive | Yes | Usually no (reset by cold start or download) | Battery-, capacitor-, or energy-module-backed RAM, or flagged non-volatile areas |
| Persistent | Yes | Yes (platform dependent) | Special memory areas or declarations (for example, `VAR PERSISTENT` in many IEC runtimes) [Inference: not defined uniformly across vendors] |
| Non-volatile storage | Yes | Yes | Flash, SD card, or recipe files, accessed by explicit read/write instructions |

IEC 61131-3 variable declarations express this intent:

```pascal
VAR
    Step_Timer    : TON;                (* initialized on every startup *)
    Motor_Request : BOOL := FALSE;      (* initial value stated explicitly *)
END_VAR

VAR RETAIN
    Part_Count    : DINT := 0;          (* kept across a warm start, reset on cold start *)
    Speed_SP      : REAL := 1200.0;     (* operator setpoint *)
END_VAR

VAR PERSISTENT
    Machine_Hours : UDINT := 0;         (* behavior across download varies by runtime *)
END_VAR
```

**Key Points**

- Declare an initial value for every variable whose startup value matters. Do not rely on an implicit zero.
- Use retentive storage only for data that must survive a restart (counts, setpoints, recipe selection), because retained garbage is harder to detect than reset-to-zero.
- Retained data can become invalid (battery failure, firmware change, structure change after download). Validate it at startup (see the validation section).

### First-Scan Indicators Across Platforms

The IEC 61131-3 standard does not define a universal first-scan bit, so each vendor provides its own mechanism.

| Platform | First-scan or startup mechanism | Notes |
| --- | --- | --- |
| Rockwell Logix 5000 (ControlLogix, CompactLogix) | `S:FS` (first scan) status bit; prescan occurs on the transition to Run | Scope of `S:FS` relative to programs and tasks and the effect of prescan on instructions should be verified for the firmware in use |
| Rockwell SLC 500 / PLC-5 | `S:1/15` (first pass bit) | Set for the first scan after entering Run |
| Siemens S7-300/400 | Startup OBs (OB100 complete restart or warm restart, OB101 hot restart, OB102 cold restart depending on CPU), plus `OB1_SCAN_1` in OB1 start information | Startup OBs run before OB1 |
| Siemens S7-1200/1500 | Startup OB (OB100 or additional startup OBs), plus `Initial_Call` in the OB1 start information | Startup type is configured in the CPU properties |
| Beckhoff TwinCAT 3 | `_TaskInfo[idx].FirstCycle` (task info structure) | Per task, so each task has its own first cycle |
| CODESYS-based runtimes | No universal bit. Use `FB_Init`, task-info libraries, or a user flag | Target-specific |
| Mitsubishi MELSEC | `SM402` (ON for one scan after RUN), `SM403` (OFF for one scan after RUN) | Names and availability vary by series |
| Omron CS/CJ | `A200.11` (First Cycle Flag, `P_First_Cycle`) | Sysmac (NJ/NX) controllers use different system variables |
| Schneider Modicon (Control Expert) | `%S0` (cold start), `%S1` (warm start), `%S13` (first cycle in RUN) | System bits, set by the controller |
| Generic fallback | User-built first-scan flag (see below) | Works on any platform with a non-retentive variable |

### Building a Portable First-Scan Flag

When no native bit exists, or when portability matters, derive a flag from a **non-retentive** variable that is reset to FALSE at every startup.

**Example**

```pascal
VAR_GLOBAL
    Boot_Done      : BOOL := FALSE;   (* non-retentive: FALSE after every startup *)
    Sys_FirstScan  : BOOL;
END_VAR

(* ---- First statement of the first program executed each scan ---- *)
Sys_FirstScan := NOT Boot_Done;

(* ... all application logic runs here and can read Sys_FirstScan ... *)

(* ---- Last statement of the last program executed each scan ---- *)
Boot_Done := TRUE;
```

**Output**

| Scan | `Boot_Done` at top of scan | `Sys_FirstScan` | `Boot_Done` at end of scan |
| --- | --- | --- | --- |
| 1 | FALSE | TRUE | TRUE |
| 2 | TRUE | FALSE | TRUE |
| n | TRUE | FALSE | TRUE |

**Key Points**

- Set `Sys_FirstScan` at the **top** of the scan and clear the source (`Boot_Done`) at the **bottom**. If the flag were cleared in the middle, logic placed after that point would never see the first scan.
- If the first scan is interrupted by a fault before reaching the bottom, `Boot_Done` stays FALSE and initialization repeats, which is the desired behavior.
- This pattern depends on `Boot_Done` really being reset at startup. On a platform that retains every tag, `Boot_Done` stays TRUE across power cycles and the flag never fires again. Use the native bit on such platforms.

Ladder equivalent (text notation):

```text
Rung 0 (top of scan):
|--[ NOT Boot_Done ]----------------------------( )-- Sys_FirstScan --|

Rung 999 (bottom of scan):
|--[ ON ]---------------------------------------( L )-- Boot_Done -----|
```

### Scope of "First Scan"

"First" is relative to a scope, and the scope matters.

| Scope | Meaning | Typical mechanism |
| --- | --- | --- |
| Controller | First scan after the controller enters RUN | Native system bit, startup OB |
| Task | First execution of a particular task, which can differ from the controller's first scan if the task starts later (event tasks, enabled/disabled tasks) | Per-task information (for example, TwinCAT `FirstCycle`) |
| Program / routine | First time a program or routine executes. A routine called only conditionally may reach its first execution many scans after startup | User flag inside the routine |
| Function block instance | First call of a given instance (the "initial call" of an FB) | `FB_Init`, a static `Initialized` flag, or an `Initial_Call` style input |
| SFC step | Step activation. Entry actions run when a step becomes active | Step entry action or step-active flag |

**Key Points**

- If initialization is placed in a conditionally executed routine, a controller-level first-scan bit may be gone before that routine ever runs. Use an instance-level or routine-level flag for such code.
- Place controller-level initialization in code that is guaranteed to execute on every first scan.

### Typical Initialization Tasks

1. **Drive outputs to a safe state.** De-energize outputs, close or open valves to their fail-safe positions, and zero analog outputs.
2. **Clear transient requests and commands.** Start/stop requests, one-shot pulses, jog commands, and sequence start requests.
3. **Reset or seed state machines.** Return step variables to the idle state, or to a state decided from process conditions.
4. **Seed edge-detection storage bits.** Set each previous-state bit to the current input value so a signal that is already ON does not create a false edge.
5. **Reset or preset timers and counters.** Clear accumulated values and done bits that must not carry over.
6. **Validate retained data.** Check signatures, versions, and ranges, and fall back to defaults when invalid.
7. **Restore configuration.** Load recipes and setpoints from non-volatile storage, and copy defaults into working structures.
8. **Initialize arrays, tables, and indirect-addressing pointers.**
9. **Check I/O health.** Confirm that I/O modules, remote racks, and drives are present and communicating before trusting their data.
10. **Initialize communications.** Reset handshakes, sequence counters, and heartbeat values. Do not act on stale command data from an HMI or another PLC.
11. **Clear or acknowledge alarms.** Latched faults generally should persist until a deliberate reset, so decide per alarm.
12. **Set status flags.** Publish `Init_Done`, the startup type, and the boot count for diagnostics.
13. **Log the restart event.** Record the time of startup and its cause, so downtime and power-quality events can be investigated.

### Initialization State Machine Pattern

For anything beyond a few assignments, use an explicit initialization sequence that gates normal operation. It handles slow devices, I/O readiness, and failures cleanly.

```mermaid
stateDiagram-v2
    [*] --> Wait_First_Scan
    Wait_First_Scan --> Safe_Outputs: first scan detected
    Safe_Outputs --> Validate_Retained
    Validate_Retained --> Load_Defaults: retained data invalid
    Validate_Retained --> Wait_IO: retained data valid
    Load_Defaults --> Wait_IO
    Wait_IO --> Init_Faulted: timeout
    Wait_IO --> Init_Complete: I/O and devices healthy
    Init_Complete --> [*]
    Init_Faulted --> Wait_IO: operator reset
```

**Example**

```pascal
VAR
    Init_State   : INT := 0;           (* non-retentive *)
    Init_Done    : BOOL := FALSE;      (* non-retentive: published to application logic *)
    Init_Fault   : BOOL := FALSE;
    Init_Timeout : TON;
    IO_Healthy   : BOOL;
END_VAR

IO_Healthy := Rack1_OK AND Rack2_OK AND Drive1_Ready;

CASE Init_State OF
    0:  (* wait for first scan *)
        Init_Done := FALSE;
        IF Sys_FirstScan THEN
            Init_State := 10;
        END_IF

    10: (* force a safe state *)
        Cmd_Motor_Run  := FALSE;
        Cmd_Valve_Open := FALSE;
        Seq_State      := 0;
        Init_State     := 20;

    20: (* validate retained data *)
        IF Ret.Magic = 16#5A5AA5A5 AND Ret.Version = CURRENT_VERSION THEN
            Init_State := 40;
        ELSE
            Init_State := 30;
        END_IF

    30: (* load defaults *)
        Ret.Magic    := 16#5A5AA5A5;
        Ret.Version  := CURRENT_VERSION;
        Ret.Speed_SP := 1200.0;
        Ret.Pressure_SP := 4.5;
        Init_State   := 40;

    40: (* wait for I/O and device health, with a timeout *)
        IF IO_Healthy THEN
            Init_State := 90;
        ELSIF Init_Timeout.Q THEN
            Init_Fault := TRUE;
            Init_State := 99;
        END_IF

    90: (* complete *)
        Init_Done := TRUE;

    99: (* faulted: hold safe until an operator reset *)
        IF Reset_PB THEN
            Init_Fault := FALSE;
            Init_State := 40;
        END_IF
END_CASE

Init_Timeout(IN := (Init_State = 40), PT := T#30S);

(* Application logic only runs control once initialization finishes *)
Control_Enable := Init_Done AND NOT Init_Fault;
```

**Key Points**

- Application logic uses `Control_Enable` (or `Init_Done`) as a permissive and does not depend on how long initialization takes.
- `Init_State` is non-retentive, so it always restarts at 0. If it were retentive, a restart could resume in the middle of an old initialization.
- Each step does one thing, which keeps failures easy to diagnose, and the timeout prevents silent hangs.

### Edge Detectors, Timers, Counters, and Latches at Startup

| Element | Startup hazard | Typical remedy |
| --- | --- | --- |
| One-shot / edge detector (`R_TRIG`, `F_TRIG`, ONS) | Storage bit starts FALSE while the input is already TRUE, creating a false rising edge on the first scan. Platform behavior during prescan varies. | Seed the storage bit with the current input on the first scan, or mask the output with `NOT Sys_FirstScan` |
| On-delay timer (TON) | Accumulated value or done bit may be retained and the output may be active immediately | Clear or reset timers during initialization when retention is not intended |
| Counters | Retentive counts continue (desired for production totals, harmful for batch counts) | Decide per counter: retain or reset, and document it |
| Latch/unlatch (set/reset) coils | Latched bits can hold an old command across a restart | Reset command latches during initialization, and keep alarm latches only when intended |
| Sequence step variables | May resume in a mid-sequence state that no longer matches the process | Reset to idle, or resolve the actual state from field sensors |
| Analog filters / PID integrators | Integrator or filter memory holds old values, which can cause output bumps | Initialize in a bumpless manner (track the output, or reset to a known value) |

**Example: suppressing a false edge on the first scan**

```pascal
Start_Pulse   := Start_PB AND NOT Start_PB_Prev AND NOT Sys_FirstScan;
Start_PB_Prev := Start_PB;      (* storage updated last *)
```

If `Start_PB` is already TRUE at startup, `Start_Pulse` stays FALSE on the first scan, and `Start_PB_Prev` becomes TRUE so no pulse appears on scan 2 either.

### Spreading Heavy Initialization Across Scans

A loop that clears or loads thousands of elements in a single scan lengthens that scan. If the scan exceeds the **watchdog time** (the limit after which the controller faults because the scan took too long), the controller faults. Divide the work into slices.

Let $N$ be the number of elements, $t_{elem}$ the time to process one element, $T_{budget}$ the extra time allowed per scan for initialization, and $T_{scan}$ the normal scan time.

$$k = \left\lfloor \frac{T_{budget}}{t_{elem}} \right\rfloor \qquad N_{scans} = \left\lceil \frac{N}{k} \right\rceil \qquad T_{init} \approx N_{scans}\,(T_{scan} + T_{budget})$$

For example, with $N = 5000$, $t_{elem} = 50\,\mu s$, $T_{budget} = 5\,ms$, and $T_{scan} = 8\,ms$:

- $k = \lfloor 5\,ms / 50\,\mu s \rfloor = 100$ elements per scan
- $N_{scans} = \lceil 5000 / 100 \rceil = 50$ scans
- $T_{init} \approx 50 \times 13\,ms = 650\,ms$

[Inference: per-element execution times are illustrative. Measure the real value on the target controller.] A single-scan clear would add about $5000 \times 50\,\mu s = 250\,ms$ to the first scan, which could exceed a 100 ms watchdog.

**Example**

```pascal
VAR
    Clr_Index  : DINT := 0;
    Clr_Active : BOOL := FALSE;
    Clr_Done   : BOOL := FALSE;
    i          : DINT;
    Last       : DINT;
END_VAR
VAR CONSTANT
    N_ELEM   : DINT := 5000;
    PER_SCAN : DINT := 100;
END_VAR

IF Sys_FirstScan THEN
    Clr_Index  := 0;
    Clr_Active := TRUE;
    Clr_Done   := FALSE;
END_IF

IF Clr_Active THEN
    Last := MIN(Clr_Index + PER_SCAN - 1, N_ELEM - 1);
    FOR i := Clr_Index TO Last DO
        Data_Table[i].Value := 0.0;
        Data_Table[i].Valid := FALSE;
    END_FOR
    Clr_Index := Last + 1;
    IF Clr_Index >= N_ELEM THEN
        Clr_Active := FALSE;
        Clr_Done   := TRUE;     (* feeds the Init_Done decision *)
    END_IF
END_IF
```

### Validating Retained Data

Retained memory can be lost or corrupted (battery failure, brownout during a write, firmware or program-structure change). Treat retained data as untrusted until proven valid.

Common validation techniques:

1. **Signature (magic number).** A fixed value that is written when the data set is initialized. A missing signature indicates erased or never-initialized memory.
2. **Version number.** Detects a structure layout that changed after a download.
3. **Range checks.** Setpoints must fall in physically and operationally valid limits.
4. **Checksum or CRC** over the data block, computed on write and checked at startup, where the platform provides a function for it.
5. **Battery or energy-storage status bits.** Many controllers expose a status flag when retention is not guaranteed.

**Example**

```pascal
Ret_Valid :=
        (Ret.Magic   = 16#5A5AA5A5)
    AND (Ret.Version = CURRENT_VERSION)
    AND (Ret.Speed_SP >= SPD_MIN) AND (Ret.Speed_SP <= SPD_MAX)
    AND (Ret.Pressure_SP >= PRESS_MIN) AND (Ret.Pressure_SP <= PRESS_MAX)
    AND NOT Battery_Low;

IF Sys_FirstScan AND NOT Ret_Valid THEN
    Ret.Magic       := 16#5A5AA5A5;
    Ret.Version     := CURRENT_VERSION;
    Ret.Speed_SP    := SPD_DEFAULT;
    Ret.Pressure_SP := PRESS_DEFAULT;
    Alarm_Retention_Lost := TRUE;      (* tell the operator defaults were loaded *)
END_IF
```

**Key Points**

- Re-initialize retained data only when it is invalid or when a cold start is requested. Do not overwrite valid operator setpoints on every first scan.
- Always signal the operator when defaults replace retained values.

### Detecting Startup Type and Downtime

Applications often need to know how the restart happened and how long the power was off.

```pascal
(* Retentive: updated once per second during normal run *)
IF One_Sec_Pulse THEN
    Last_Alive_s := Clock_Epoch_s;
END_IF

(* First scan: compute downtime *)
IF Sys_FirstScan THEN
    IF Ret_Valid THEN
        Down_Time_s := Clock_Epoch_s - Last_Alive_s;
        Startup_Type := 2;                 (* 2 = warm restart with valid retention *)
    ELSE
        Down_Time_s := 0;
        Startup_Type := 1;                 (* 1 = cold start / retention lost *)
    END_IF
    Boot_Count := Boot_Count + 1;          (* retentive *)
END_IF
```

`Down_Time_s` supports restart decisions: for example, resume automatically after a 2-second dip, but require operator intervention if the plant was down for 10 minutes. This requires a battery-backed or synchronized real-time clock. [Inference: clock source quality and retention of the "last alive" value depend on hardware.]

### Safe Restart Behavior

Restarting must not move machinery unexpectedly. Decide the policy per machine, document it, and implement it explicitly.

| Policy | Behavior | Typical application |
| --- | --- | --- |
| No auto-restart | All run commands cleared, operator must issue a new start | Motors, conveyors, presses, anything that could injure personnel |
| Conditional auto-restart | Resume only if downtime is short, permissives are healthy, and the machine was running before the dip | Pumps, cooling fans, continuous-process equipment |
| Resume from saved state | Return to the retained step or recipe stage | Batch processes where safe and verified |

**Example**

```pascal
Auto_Restart_OK := Cfg_AutoRestart_Enabled
               AND Was_Running_Before_Loss        (* retentive *)
               AND (Down_Time_s <= MAX_RIDE_S)
               AND Init_Done
               AND Safety_OK AND NOT Any_Fault;

(* Run command is generated from a request, never from a retained command bit *)
Run_Request := Operator_Start OR (Sys_FirstScan_Complete AND Auto_Restart_OK);
```

**Key Points**

- Never let a retained run command or latched start bit restart equipment directly. Derive run commands from requests plus current permissives.
- Safety functions (e-stops, guard interlocks, restart interlocks) must be implemented in the certified safety system, and must not rely on standard first-scan logic.
- Software restart policy does not replace the hardware-level protection required by the applicable machine safety standards and risk assessment.

### Multi-Task and Multi-Controller Initialization

With several tasks, startup order among tasks is platform-defined and not necessarily deterministic in the user's sense. A fast periodic task may execute before a slower task has initialized the shared data it reads.

- Publish a single `Init_Done` flag written only by the initialization owner (single-writer rule), and make every other task wait for it.
- Give each task its own first-cycle handling for task-local state.
- For PLC-to-PLC data, treat remote data as invalid until a **heartbeat** (a counter that the producer increments periodically) or a valid flag has been seen to change. Do not initialize a consumer from the producer's startup values blindly.
- Delay command outputs to drives and remote devices until their status shows a ready state. Many devices need several hundred milliseconds or longer after power-up.

**Example**

```pascal
(* In every consumer task *)
IF NOT Init_Done THEN
    RETURN;               (* or skip control logic and hold safe outputs *)
END_IF

Remote_Data_Valid := (Remote_Heartbeat <> Remote_Heartbeat_Prev);
Remote_Heartbeat_Prev := Remote_Heartbeat;    (* evaluated at a fixed rate in practice *)
```

[Inference: heartbeat evaluation must run at a rate matched to the producer's update period, otherwise the validity flag will chatter.]

### Platform Examples

#### Siemens Startup OB (SCL)

```pascal
// OB100 "Startup" (executed once on a STOP-to-RUN transition, before the cyclic OB)
"Sys_DB".Init_Done := FALSE;
"Sys_DB".Cmd_Run   := FALSE;

FOR #i := 0 TO 9 DO
    "Axis_DB".Fault[#i]   := FALSE;
    "Axis_DB".Request[#i] := FALSE;
END_FOR;

IF NOT "Sys_DB".Retain_Valid THEN
    "Sys_DB".Speed_SP := 1200.0;    // load defaults
END_IF;

"Sys_DB".Boot_Count := "Sys_DB".Boot_Count + 1;   // retentive counter
```

```pascal
// In OB1: use the start-information input for logic that needs the first cyclic pass
IF #Initial_Call THEN
    "Sys_DB".Sys_FirstScan := TRUE;
ELSE
    "Sys_DB".Sys_FirstScan := FALSE;
END_IF;
```

On S7-1200/1500, the startup type is configured in the CPU properties, and data blocks have "retain" settings and start values that determine what is reset at startup. [Inference: verify the exact interaction of "start value", "actual value", and retain flags for the CPU and TIA Portal version in use.]

#### Rockwell Logix (Structured Text)

```pascal
IF S:FS THEN
    Cmd_Motor_Run := 0;
    Cmd_Valve_Open := 0;
    Seq_State := 0;
    Start_PB_Prev := Start_PB;
    Init_Done := 0;
END_IF;
```

Logix controllers generally retain tag values through power cycles, so explicit initialization is how non-retained behavior is created. A **prescan** pass happens on the transition to Run, during which instructions execute in a special way (for example, with rung-condition-false behavior) to reset certain instruction states. [Inference: exact prescan effects depend on instruction type and firmware, so consult the instruction reference.]

#### CODESYS-Style Function Block Initialization

```pascal
FUNCTION_BLOCK FB_Valve
VAR_INPUT
    Cmd_Open : BOOL;
END_VAR
VAR
    Open_Delay : TIME;
    Initialized : BOOL;
END_VAR
```

```pascal
(* Method FB_Init of FB_Valve, called by the runtime when the instance is initialized *)
METHOD FB_Init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
END_VAR

Open_Delay := T#2S;
FB_Init := TRUE;
```

`FB_Init` is typically executed when the instance is initialized (download, reset, or online change as defined by the runtime), and not at every STOP-to-RUN transition. Logic that must run at every restart should therefore also use a first-scan flag. [Inference: behavior varies between runtime versions and online-change modes.]

#### Mitsubishi and Schneider Ladder Examples

```text
MELSEC (ladder):
|--[ SM402 ]------------------------------------[ RST  M100 ]--|   (clear command at first scan)
|--[ SM402 ]------------------------------------[ MOV  K0 D100 ]-|

Modicon (ladder, Control Expert):
|--[ %S13 ]-------------------------------------[ RESET %M10 ]--|
|--[ %S0  ]-------------------------------------[ Load_Defaults ]-|   (cold start only)
```

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| First-scan logic inside a conditionally executed routine | Initialization never runs, or runs late | Place it in always-executed code, or use a routine-level flag |
| First-scan flag cleared mid-scan | Logic after that point misses initialization | Clear the source at the end of the scan |
| Initialization overwritten later in the scan by other logic | The init value is lost within the same scan (last write wins) | Keep one writer per variable and run init before the application logic |
| Assuming memory is zeroed at power-up | Stale values from the last run drive outputs | Explicitly initialize each variable that matters |
| Re-initializing retentive setpoints on every first scan | Operator values are wiped after each power cycle | Initialize only on invalid retention or a cold start |
| Retained run command restarts equipment | Unexpected motion after power returns | Derive run commands from requests and permissives |
| Reading I/O on the first scan as if valid | Zeros from not-yet-ready remote I/O trigger false alarms or actions | Gate on I/O-health bits and the `Init_Done` flag |
| False edges from uninitialized storage bits | Spurious counts or start pulses | Seed edge storage bits or mask edges on the first scan |
| Large loops during initialization | Watchdog fault on the first scan | Spread work over several scans |
| Assuming online edits reinitialize data | New initial values never take effect | Require a download or cold start for initial-value changes |
| Tasks starting before shared data is ready | Races between tasks on startup | Gate all dependent tasks on a single `Init_Done` flag |
| HMI writes stale values at connection | Old commands applied right after restart | Clear command tags on first scan and use request/acknowledge handshakes |

### Diagnostics and Testing

**Diagnostics to provide in the program**

- `Boot_Count` (retentive), last startup type, last downtime, and a first-scan timestamp.
- `Init_State`, `Init_Done`, `Init_Fault`, and the reason code for any initialization failure.
- Alarms for retention lost, battery low, and defaults loaded.
- A measured initialization duration (time between first scan and `Init_Done`).

**Test checklist**

- Power-cycle the controller at different process states (idle, running, mid-sequence, in alarm) and confirm that outputs stay safe and the resumed behavior matches the documented policy.
- Perform STOP-to-RUN transitions without a power cycle and compare with the power-cycle results.
- Download a changed program, then perform a cold start, and verify retained data handling and the "defaults loaded" alarm.
- Simulate invalid retention (clear the signature, corrupt a value) and confirm the fallback.
- Hold inputs ON through startup (start button pressed, a sensor already blocked) and confirm there are no false edges or unintended starts.
- Delay remote I/O or drive readiness and confirm that initialization waits, times out correctly, and recovers after a reset.
- Vary the scan time and task order, then confirm initialization is deterministic.
- Measure the first scan duration against the watchdog limit with the largest realistic data set.
- Verify behavior for short power dips and long outages, including the downtime-based restart decision.

### Design Guidelines

**Key Points**

1. Initialize explicitly. Do not depend on platform defaults, and declare initial values for important variables.
2. Use one clearly owned initialization section, executed first, whose results are published through an `Init_Done` flag.
3. Hold outputs safe until initialization and I/O validation succeed.
4. Classify every variable as volatile, retentive, or persistent on purpose, and document the choice.
5. Validate retained data and fall back to defaults with operator notification.
6. Seed edge detectors and reset transient state, such as command latches, timers, and sequence steps.
7. Never restart machinery from retained command bits. Use requests with current permissives and a documented restart policy.
8. Keep first-scan work short or distribute it across scans, and always monitor against the watchdog limit.
9. Use a first-scan scope that matches the code (controller, task, program, instance).
10. Keep safety functions in the certified safety system and independent of standard initialization logic.

**Conclusion**

The first scan is the moment when the controller's internal memory, the program's assumptions, and the physical process meet for the first time after a stop. Reliable initialization combines the platform's startup mechanisms (startup OBs, first-scan bits, retentive memory rules) with deliberate program structure: a first-scan flag set at the top and cleared at the bottom of the scan, an initialization sequence that gates normal operation, validated retained data, seeded edge detectors, and a safe, explicit restart policy. Because startup behavior differs between vendors, CPU families, and firmware versions, verify each mechanism against the documentation and test it on the target hardware with real power cycles and mode changes.

**Related Topics**

- Scan Cycle Phases and Scan Time Monitoring
- Watchdog Timers and Major/Minor Fault Handling
- Retentive Memory, Battery Backup, and Non-Volatile Storage
- Cold, Warm, and Hot Restart Configuration
- Process Image vs. Immediate (Direct) I/O Access
- Edge Detection, One-Shots, and Pulse Generation
- State Machine Design and SFC Initialization Steps
- Task Types, Priorities, and Startup Order
- Safe Restart Strategies and Functional Safety Interlocks
- Recipe Management and Setpoint Persistence
- Online Edits, Program Downloads, and Their Effect on Variable Values