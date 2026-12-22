## Run, Stop, and Program Modes


### Overview

A **PLC operating mode** defines what the CPU is doing at a given moment: whether it executes the user program, whether it updates outputs, whether the program can be edited, and how it responds to faults. Nearly every PLC has at least a mode in which the control program executes cyclically (commonly called **RUN**) and a mode in which it does not (commonly called **STOP** or **PROGRAM**). Many platforms add further modes such as **REMOTE**, **TEST**, **STARTUP**, **HOLD**, **FAULT**, and **DEBUG**.

The mode determines safety-relevant behavior: whether actuators can move, what state the outputs take, whether input data keeps updating, and what happens when power returns. Mode names, mode-selector hardware, transition rules, and output behavior differ by manufacturer, CPU family, and firmware, so confirm all details against the vendor documentation.

**Key Points**

- In **RUN** mode, the CPU executes the **scan cycle** continuously: input update, program execution, output update, and service tasks.
- In **STOP** (or **PROGRAM**) mode, the user program does not execute, and outputs follow a configured stop behavior (typically OFF, but hold-last-state and substitute values are common options).
- A mode change is a safety-relevant event. Changing from STOP to RUN can start machine motion, so it must be done only when the machine and personnel are in a safe condition.
- Mode names are not uniform across vendors. One vendor's PROGRAM mode corresponds to another's STOP mode, and the equivalence is never exact.
- Startup behavior (cold, warm, or hot restart) determines which data is initialized or retained when the CPU enters RUN.
- Faults can force the CPU from RUN into STOP or a FAULT state automatically.
- Modes and mode selectors are operational controls. They are not safety functions, and emergency stopping must rely on hardwired safety circuits or certified safety controllers.

### Scan Cycle Refresher

The **scan cycle** is the repeating CPU sequence of input image table update, user program execution, output image table update, and service (communications and diagnostics). The **input image table** is a CPU memory copy of the input module states taken once per scan, and the **output image table** is the staged set of output commands transferred to the output modules after program execution. The scan time is approximately:

$$T_{scan} = T_{in} + T_{prog} + T_{out} + T_{svc}$$

where $T_{in}$ is the input update time, $T_{prog}$ the program execution time, $T_{out}$ the output update time, and $T_{svc}$ the service time. The operating mode determines which of these activities take place.

### Operating Mode Summary

| Mode (generic) | Program Executes | Input Image Updated | Outputs Updated by Program | Program Editing | Typical Use |
| --- | --- | --- | --- | --- | --- |
| RUN | Yes | Yes | Yes | Limited (online edits, platform dependent) | Normal production operation |
| STOP | No | Varies by platform | No (outputs follow stop behavior) | Yes (download allowed) | Maintenance, downloads, fault recovery |
| PROGRAM | No | Varies by platform | No (outputs typically OFF) | Yes | Program development and download (Rockwell and Allen-Bradley usage) |
| REMOTE | Determined by software command | Per commanded mode | Per commanded mode | Per commanded mode | Mode controlled from software over a network |
| STARTUP | Initialization only | Partial | Initial states | No | Transition into RUN |
| TEST / DEBUG | Yes, with restrictions | Yes | Yes or simulated | Yes (limited) | Commissioning and troubleshooting |
| HOLD | Paused at a breakpoint or halted state | Varies | Held | No | Debugging; platform specific |
| FAULT | No | Varies | Fault state | After clearing | Major fault or hardware error |

All behaviors in this table are generic and vary by platform.

### RUN Mode

#### Definition

In **RUN** mode the CPU executes the user program cyclically and updates outputs. This is the production state of the controller.

#### Behavior

1. The CPU performs the input update, copying the module states into the input image table.
2. The CPU executes the program: ladder logic, function block diagram, structured text, sequential function chart, or other IEC 61131-3 languages.
3. The CPU performs the output update, transferring the output image table to the output modules.
4. The CPU performs communications and diagnostics.
5. The cycle repeats, constrained by the scan time watchdog.

#### Characteristics

- Timers, counters, PID instructions, and motion functions are active.
- Communications with HMI, SCADA, and peer devices proceed.
- Diagnostics monitor the CPU, modules, and communication links.
- Forces, if enabled, are applied.
- Program downloads are typically blocked or restricted. **Online edits** (changes made while in RUN) are permitted on many platforms for limited changes, with rules that depend on the vendor and the type of change. Online edits can alter machine behavior immediately, so they require procedural control.

#### RUN-Mode Variants

| Variant | Description | Notes |
| --- | --- | --- |
| RUN with online edit | The program is modified while the CPU runs | Platform restricts which changes are allowed, and memory and scan-time effects may result |
| RUN with forcing | Some I/O points are overridden | Increases hazard; requires procedure and clear indication |
| RUN with breakpoints or single-step | Execution pauses or advances under debugger control | Outputs may freeze at their last state; used only during commissioning |

### STOP Mode

#### Definition

In **STOP** mode the CPU does not execute the user program. The CPU itself remains powered and communicating, so an engineering workstation can connect, read diagnostics, and download a program.

#### Behavior

- Program logic is not scanned. Timers do not advance and counters do not count.
- Output modules take their **stop behavior**: typically OFF (de-energized), but configurable on many platforms to hold the last state or apply substitute values.
- Input image updating varies: some CPUs continue to refresh the input image in STOP (so monitoring tools show live inputs), while others freeze it. Some platforms offer an option to update I/O while stopped.
- Communications services remain available, so diagnostics, upload, download, and mode change commands are possible.
- Data retention depends on the memory type: retentive data keeps its value, and non-retentive data may be reset or kept depending on configuration and on the next start type.

#### Output Behavior in STOP

| Stop Behavior | Description | Typical Applications |
| --- | --- | --- |
| Outputs OFF | De-energizes all outputs | Most machine actuators; conservative default on most platforms |
| Hold last state | Keeps the last commanded values | Processes where abrupt shutdown is harmful (verify risk assessment) |
| Substitute value | Applies a predefined value per channel | Analog outputs, valves needing a defined position |

The correct setting for each output comes from a risk assessment, and it should be verified during commissioning by switching to STOP and observing the actual output states. Defaults vary by platform and module.

### PROGRAM Mode

#### Definition

The term **PROGRAM** mode is used mainly in the Allen-Bradley and Rockwell Automation ecosystem. It is functionally similar to STOP: the controller does not execute the user program, and the programmer can download, upload, or edit the program without restriction. In PROGRAM mode, outputs are typically placed in their configured program-mode state (commonly OFF).

#### Differences from STOP

| Aspect | STOP (generic) | PROGRAM (Rockwell usage) |
| --- | --- | --- |
| Terminology source | Siemens, Mitsubishi, Omron, many IEC platforms | Allen-Bradley SLC, MicroLogix, ControlLogix, CompactLogix |
| Program execution | None | None |
| Download | Allowed | Allowed |
| Typical selector position | STOP | PROG |
| Output state | Per stop-behavior configuration | Per program-mode configuration of each module |

In practice, the two terms describe the same functional state (not executing, ready for programming), but the vendor-specific details of output handling and I/O updating differ.

### REMOTE Mode

**REMOTE** mode allows the operating mode to be changed through software (the engineering tool or a network command) instead of the physical selector. It is the usual selector position when a machine is operated and maintained through software tools.

In Rockwell Logix controllers, the key switch has RUN, REM (remote), and PROG positions. In REM, the controller can be in remote run, remote program, or remote test sub-modes, depending on commands from the software. Equivalent features on other platforms may use a mode selector with a "software control" position.

**Guidelines**

- Where physical access to the controller is protected, keep the selector in a position that matches the security policy of the plant.
- A physical RUN position that blocks software mode changes provides protection against accidental or unauthorized remote stops or program changes [Inference: protection level depends on the product and its configuration].
- Remote mode changes should be restricted by password, role-based access, or network security controls.

### Mode Selector Hardware

Many CPUs have a physical **mode selector**: a key switch, a slide switch, or a rotary selector.

| Platform | Typical Selector Positions (verify per model) |
| --- | --- |
| Rockwell ControlLogix / CompactLogix | RUN, REM, PROG (key switch) |
| Siemens S7-300/400 | RUN-P, RUN, STOP, MRES (memory reset) |
| Siemens S7-1200/1500 | Mode selector buttons or software commands for RUN and STOP; MRES function on some models; display-based mode control on S7-1500 |
| Mitsubishi MELSEC | RUN/STOP/RESET switch on the CPU module (series dependent) |
| Omron CJ/CP | Mode selection through the programming device or DIP and switch settings; PROGRAM, MONITOR, RUN modes in software |
| Many modular and embedded PLCs | Software-only mode control through the engineering tool, or a RUN/STOP switch on the front |

#### Memory Reset Position

Some CPUs provide a **memory reset** function (for example, MRES). It clears the work memory and may reset the CPU to a defined state, requiring the program to be reloaded from load memory or from the programming device. It is used for recovery and for clearing a corrupted state, and it should be used only with the authorization and backup practices defined by the plant.

### Platform-Specific Modes

The summaries below are general. Mode names, behaviors, and restrictions vary by model, firmware, and software version, so verify them in the manufacturer's documentation.

#### Siemens S7

- **STOP:** the CPU does not execute the user program. Outputs take the configured substitute behavior (typically OFF) [verify module parameters]. The CPU can still be programmed and diagnosed.
- **STARTUP:** a transitional mode between STOP and RUN. Startup organization blocks execute once (for example, OB100 for a warm restart in S7-300/400, and the startup OB class in S7-1200/1500) before cyclic execution begins. The process image of inputs is updated, and the process image of outputs is initialized according to the CPU family.
- **RUN:** cyclic execution of OB1 and other cyclic and event-driven organization blocks.
- **HOLD (S7-300/400):** used for debugging with breakpoints; the CPU pauses the program.
- **RUN-P (S7-300/400):** run mode with the programming device allowed to write to the CPU.

**Startup types.** S7-300/400 distinguishes cold restart, warm restart, and hot restart (in certain CPUs), with different effects on retentive data and on which startup organization block is called. S7-1200/1500 simplify this to a warm restart, in which non-retentive data is reset and retentive data is kept, with variants for restoring factory defaults.

#### Rockwell Logix 5000 (ControlLogix, CompactLogix)

- **PROGRAM:** the controller does not execute tasks. Outputs go to their program-mode state as configured in each output module (typically OFF). The program can be downloaded and edited.
- **RUN:** tasks execute. Online edits are possible within the limits of the software.
- **REMOTE (REM):** the key switch allows the mode to be set by software: Remote Program, Remote Run, or Remote Test.
- **TEST (Remote Test):** the controller executes the program with outputs disabled (outputs are not updated to the physical modules), while inputs are processed. Used to test logic without moving the machine. Behavior depends on the module and firmware version.
- **Faulted:** a **major fault** has occurred and the controller stops executing, unless a fault routine clears the fault. Outputs go to their fault-state configuration.

#### Rockwell SLC 500 and MicroLogix

- **PROGRAM:** no scan; outputs OFF.
- **REM Program, REM Run, REM Test (SLC 5/03 and later):** remote modes controlled by software.
- **RUN:** the program scans and outputs update.
- Fault behavior is controlled by the status file configuration and by user fault routines.

#### Mitsubishi MELSEC

- **RUN:** executes the program and refreshes I/O.
- **STOP:** program does not execute; outputs follow the stop behavior (typically OFF, with an output-mode-at-stop setting on some series).
- **PAUSE:** on some series, the CPU stops the program while keeping the device memory and outputs (verify series).
- **RESET:** clears the error state and restarts the CPU.
- A stop error from watchdog or hardware faults places the CPU into an error-stop state, from which the cause must be cleared.

#### Omron CJ/CP/NJ/NX

- **PROGRAM:** the program is not executed and outputs are OFF; used for editing and download.
- **MONITOR:** the program executes and online editing and monitoring are possible.
- **RUN:** the program executes with online editing limited or unavailable, for production use.
- NJ/NX Sysmac controllers use RUN and PROGRAM modes with their own rules for task execution and fault levels.

#### CODESYS-Based Runtimes

- **Run / Stop** states of the runtime and its application are controlled from the IDE, from the runtime's front panel, or from a hardware switch, as implemented by the device manufacturer.
- Additional states such as **Break** (stopped at a breakpoint) and **Exception** (fault) exist.
- Online change, application download, and start behavior (boot application, start/stop settings) are configurable.

### Mode Transitions

```mermaid
stateDiagram-v2
    [*] --> PowerOn
    PowerOn --> SelfTest: Power applied
    SelfTest --> Stop: Self-test passed, last mode was STOP or no valid program
    SelfTest --> Startup: Self-test passed, restart-in-RUN configured
    SelfTest --> Fault: Hardware error
    Stop --> Startup: RUN command or selector change
    Startup --> Run: Startup routines complete
    Startup --> Stop: Startup error
    Run --> Stop: STOP command, selector change, or programming device command
    Run --> Fault: Major fault, watchdog expiry, or hardware error
    Fault --> Stop: Fault cleared
    Run --> Break: Breakpoint or HOLD (debug)
    Break --> Run: Resume
    Stop --> Program: Rockwell-style PROGRAM mode (functional equivalent of STOP)
```

#### Transition Triggers

| Trigger | Typical Result |
| --- | --- |
| Mode selector moved | CPU changes mode (if the selector has priority over software) |
| Software command from engineering tool | Mode change (if remote control is permitted) |
| Command from a network or HMI | Mode change (if the function is enabled and authorized) |
| Program instruction | Some platforms allow the program to request a STOP (for example, a controlled stop instruction) |
| Power loss and restore | Behavior defined by the power-up mode configuration |
| Major fault, watchdog expiry, or I/O fault | Automatic transition to STOP or FAULT, depending on the fault class |
| Program download | CPU generally requires STOP or PROGRAM (some platforms support download in RUN with restrictions) |

### Power-Up and Restart Behavior

When power is applied or restored, the CPU decides which mode to enter according to its configuration:

| Power-Up Option | Behavior | Considerations |
| --- | --- | --- |
| Start in STOP | CPU remains stopped until commanded | Safest for unattended restart; requires manual or remote intervention |
| Start in last mode | CPU returns to the mode that was active before power loss | Convenient, but may restart the process automatically |
| Start in RUN | CPU enters RUN after startup if a valid program is present | Automatic restart; must be backed by machine-level restart safeguards |

An automatic return to RUN after a power failure can restart equipment unexpectedly. The machine design must ensure, with hardwired or safety-rated functions where required, that an unexpected restart does not cause a hazard. Restart behavior must be covered by the machine's risk assessment.

#### Restart Types

| Restart Type | Typical Effect on Data | Typical Effect on Program Execution |
| --- | --- | --- |
| Cold start | All non-retentive data and often retentive data reset to initial values | Initialization routines run; program starts from the beginning |
| Warm start | Retentive data kept; non-retentive data reset | Startup routines run; the cyclic program starts fresh |
| Hot start (where supported) | Data kept; execution resumes where it was interrupted | Short interruptions only; only on certain CPUs |

The exact definition of each type varies across manufacturers. For example, some vendors use "cold start" to mean erasing the whole program memory, while others use it to mean resetting all data to initial values with the program intact. Always confirm in the platform's documentation.

#### Startup Initialization Routines

Many platforms provide a **startup block or first-scan bit** to initialize data and determine safe initial states.

**Example (IEC 61131-3 Structured Text, generic first-scan pattern)**

```iecst
VAR
    First_Scan : BOOL := TRUE;
END_VAR

IF First_Scan THEN
    (* Initialization: set safe initial states for commanded outputs *)
    Conveyor_Cmd := FALSE;
    Valve_Cmd    := FALSE;
    Sequence_Step := 0;
    First_Scan   := FALSE;
END_IF;
```

Platforms usually provide a built-in first-scan indicator (for example, a first-scan status bit, a startup event block, or a system flag). Names vary, so use the platform's mechanism where available.

### Outputs and Data in Each Mode

#### Output Image and Physical Outputs

| Event | Output Image Table | Physical Outputs |
| --- | --- | --- |
| RUN, normal scan | Written by the program | Updated at each output update |
| Transition RUN to STOP | Program writes cease | Output modules apply configured stop behavior (OFF, hold, or substitute) |
| STOP | Not written by the program | Stop behavior applies; on some platforms, forcing can still drive outputs |
| Transition STOP to RUN | Initialized according to the start type | Outputs follow the first output update after startup logic |
| Remote Test (Rockwell) | Written by the program | Outputs are disabled or inhibited at the module, so the physical outputs do not change [verify module behavior] |
| Major fault | Frozen or cleared depending on the platform | Fault-state configuration applies |

#### Retentive and Non-Retentive Data

- **Retentive data** (battery-backed RAM, non-volatile memory, or flagged retentive tags) keeps its value through STOP, power loss, and restart.
- **Non-retentive data** is initialized when the CPU restarts, or when it transitions from STOP to RUN, depending on the start type.
- **Timers, counters, and sequencer states** may or may not retain their values across STOP. Platform-specific retention settings determine whether a machine resumes mid-sequence or restarts from the initial step.

Design the restart behavior explicitly, and test it by cycling power and by switching between STOP and RUN.

### Mode Transition Sequence

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 340" width="820" height="340" font-family="Arial, Helvetica, sans-serif">
<title>PLC Operating Mode Transitions (svg_diagram)</title>
<rect x="0" y="0" width="820" height="340" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">PLC Operating Mode Transitions (svg_diagram)</text>
<rect x="40" y="130" width="150" height="70" rx="8" fill="#fde8e8" stroke="#333333" stroke-width="1.5" />
<text x="115" y="160" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">STOP / PROGRAM</text>
<text x="115" y="180" text-anchor="middle" font-size="11" fill="#333333">No program execution</text>
<rect x="330" y="130" width="150" height="70" rx="8" fill="#fff4cc" stroke="#333333" stroke-width="1.5" />
<text x="405" y="160" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">STARTUP</text>
<text x="405" y="180" text-anchor="middle" font-size="11" fill="#333333">Initialization routines</text>
<rect x="620" y="130" width="150" height="70" rx="8" fill="#e6f4ea" stroke="#333333" stroke-width="1.5" />
<text x="695" y="160" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">RUN</text>
<text x="695" y="180" text-anchor="middle" font-size="11" fill="#333333">Cyclic scan active</text>
<rect x="330" y="260" width="150" height="55" rx="8" fill="#e8f0fe" stroke="#333333" stroke-width="1.5" />
<text x="405" y="284" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">FAULT</text>
<text x="405" y="302" text-anchor="middle" font-size="11" fill="#333333">Major fault or error</text>
<line x1="190" y1="155" x2="328" y2="155" stroke="#333333" stroke-width="1.8" marker-end="url(#mdarrow)" />
<text x="259" y="147" text-anchor="middle" font-size="10" fill="#333333">RUN command</text>
<line x1="480" y1="155" x2="618" y2="155" stroke="#333333" stroke-width="1.8" marker-end="url(#mdarrow)" />
<text x="549" y="147" text-anchor="middle" font-size="10" fill="#333333">Startup complete</text>
<path d="M 695 200 L 695 235 L 115 235 L 115 202" fill="none" stroke="#333333" stroke-width="1.8" marker-end="url(#mdarrow)" />
<text x="560" y="228" text-anchor="middle" font-size="10" fill="#333333">STOP command</text>
<line x1="640" y1="200" x2="482" y2="275" stroke="#c0392b" stroke-width="1.8" stroke-dasharray="6 4" marker-end="url(#mdarrow)" />
<text x="590" y="262" text-anchor="middle" font-size="10" fill="#c0392b">Major fault</text>
<line x1="330" y1="290" x2="150" y2="202" stroke="#333333" stroke-width="1.8" marker-end="url(#mdarrow)" />
<text x="200" y="262" text-anchor="middle" font-size="10" fill="#333333">Fault cleared</text>
<text x="410" y="60" text-anchor="middle" font-size="11" fill="#444444">Simplified generic model; names and rules vary by platform.</text>
</svg>

### Programming and Modification in Each Mode

| Activity | STOP / PROGRAM | RUN |
| --- | --- | --- |
| Full program download | Allowed | Not allowed on most platforms; some support limited download or "download in RUN" |
| Online edit (change logic) | Allowed (offline-style edit) | Allowed in limited form on many platforms |
| Data value changes (tags, set-points) | Allowed | Allowed, subject to access rights |
| Forcing I/O | Platform dependent | Allowed on most platforms, with an enabled-force indicator |
| Upload (read the program) | Allowed | Allowed on most platforms |
| Firmware update | Typically requires STOP and a defined procedure | Not allowed |
| Memory reset | Allowed (STOP or MRES) | Not allowed |

#### Online Edits

An **online edit** (also called a RUN-mode edit, online change, or program modification in RUN) changes the program in the controller while it executes. Considerations:

- The change takes effect at a defined point, usually at the end of a scan or when the edit is accepted, and the machine's behavior changes immediately.
- Edits can increase scan time temporarily (for example, while the CPU processes the change) and may increase it permanently if code is added.
- Some changes are not allowed online, such as changes to the hardware configuration or to data type definitions. These vary by platform.
- A bad edit can create a hazard, so online edits should be performed under a documented procedure with a validated rollback plan, with the machine in a safe condition.
- After edits, the program in the controller and the offline project may differ, so upload and synchronize to preserve a single source of truth.

### Mode-Related Programming

#### Detecting the Controller Mode

Many platforms expose the mode through system tags, status bits, or instructions, which the program or HMI can use to display status or to guard logic.

**Example (illustrative; use platform-specific system status)**

```iecst
(* Display the controller mode on the HMI using platform status information *)
(* Mode_Status is read from a system tag or diagnostic function; names are platform specific *)
CASE Mode_Status OF
    0: Mode_Text := 'STOP';
    1: Mode_Text := 'STARTUP';
    2: Mode_Text := 'RUN';
    3: Mode_Text := 'FAULT';
    ELSE Mode_Text := 'UNKNOWN';
END_CASE;
```

#### First-Scan and Restart Logic

**Example (state machine restart to a safe step)**

```iecst
(* On the first scan after any start, force the sequence to a safe initial step *)
IF First_Scan THEN
    Sequence_Step    := 0;         (* idle step *)
    Auto_Mode_Active := FALSE;     (* require operator to re-enable automatic mode *)
    Motor_Run_Cmd    := FALSE;
END_IF;
```

Requiring operator action to resume automatic operation after any restart is a widely used practice, because it prevents the machine from restarting itself unexpectedly [Inference: standard good practice, but the exact requirement comes from the machine's risk assessment].

#### Controlled Stop Requests from the Program

Some platforms provide an instruction that requests a CPU stop from the program (for example, a stop-CPU instruction) so the program can halt the controller after a detected critical condition. This is a last-resort measure. A better design brings the machine to a safe state through the logic and the safety system, and uses a CPU stop only if the controller itself cannot continue reliably.

### Faults and Automatic Mode Changes

The CPU can leave RUN without any operator action. Typical causes:

| Cause | Typical Fault Class | Typical Result |
| --- | --- | --- |
| Scan time watchdog expiry | Major, time-related | STOP or fault; a time-error handler may run first on some platforms |
| Program error such as indexing out of range or division by zero | Major or minor, depending on the error | Fault handler, minor fault flag, or STOP |
| Module removed or failed | I/O fault | Alarm, module fault, or STOP depending on configuration |
| Communications loss to remote I/O | Connection fault | Remote outputs go to fault state; controller may continue or fault |
| Hardware error or memory corruption | Major hardware fault | STOP or hardware fault state |
| Power supply or battery problem | Warning or fault | Diagnostic indicator; possible loss of retentive data |

Most platforms distinguish **minor** faults (the CPU continues running and records a flag) from **major** faults (the CPU stops unless a fault routine clears the condition). The configuration of which conditions trigger a stop is a design choice that balances availability and safety.

#### Fault Handling

- **Fault routines or error organization blocks** let the program record diagnostic data and perform a controlled shutdown, or clear certain recoverable faults.
- **Diagnostic buffers** record the cause, the time, and the program location.
- **Recovery** requires identifying the cause, correcting it, clearing the fault, and then restarting the controller in a controlled manner.

### Worked Example: Commissioning Sequence Using Modes

**Scenario.** A new conveyor controller program is being brought into service. The controller has a key switch with RUN, REM, and PROG positions, and a Remote Test mode that disables physical outputs.

| Step | Mode | Action | Purpose |
| --- | --- | --- | --- |
| 1 | PROG | Download the program and verify the I/O configuration | Safe state for download, outputs OFF |
| 2 | Remote Test | Execute the logic with outputs inhibited; monitor inputs and internal tags | Check logic and sequences without motion |
| 3 | PROG | Correct any logic errors found | Edit safely |
| 4 | Remote Run | Enable outputs with the machine guarded and personnel clear; step through functions at reduced speed or in manual mode | First motion under supervision |
| 5 | RUN | Place the key switch in RUN after validation to prevent software mode changes | Production state |
| 6 | Induced faults | Test stop behavior: switch to PROG, remove a remote I/O connection, force a watchdog test (if the procedure permits) | Verify output fault states |

**Output**

| Verification | Expected Result |
| --- | --- |
| PROG mode | All outputs OFF, no motion |
| Remote Test | Logic executes, physical outputs do not change |
| STOP/PROG during motion test | Conveyor stops as configured |
| Power cycle | Controller returns to the configured mode, sequence returns to the idle step, automatic operation requires an operator restart |

The specific behavior of Remote Test, key switch positions, and fault states must be confirmed on the actual platform and firmware, and the final results documented in the commissioning records.

### Python Simulation of a Mode State Machine

The following script models a simplified PLC mode state machine, where the outputs follow the mode and a fault forces the CPU to STOP.

```python
# Simplified PLC mode state machine simulation

class Plc:
    def __init__(self):
        self.mode = "STOP"
        self.output_cmd = False      # output image
        self.physical_output = False

    def command(self, cmd):
        if cmd == "RUN" and self.mode == "STOP":
            self.mode = "STARTUP"
            self.output_cmd = False  # initialize to safe state
            self.mode = "RUN"
        elif cmd == "STOP" and self.mode in ("RUN", "FAULT"):
            self.mode = "STOP"
        elif cmd == "FAULT" and self.mode == "RUN":
            self.mode = "FAULT"

    def scan(self, start_request):
        if self.mode == "RUN":
            self.output_cmd = start_request              # program logic
            self.physical_output = self.output_cmd       # output update
        else:
            self.physical_output = False                 # stop behavior: outputs OFF

plc = Plc()
steps = [
    ("scan", True),
    ("cmd", "RUN"),
    ("scan", True),
    ("cmd", "FAULT"),
    ("scan", True),
    ("cmd", "STOP"),
    ("cmd", "RUN"),
    ("scan", True),
]

for i, (kind, value) in enumerate(steps, start=1):
    if kind == "cmd":
        plc.command(value)
        print(f"Step {i}: command {value:<5} -> mode={plc.mode}")
    else:
        plc.scan(value)
        print(f"Step {i}: scan (request={value}) -> mode={plc.mode}, output={int(plc.physical_output)}")
```

**Output**

```plaintext
Step 1: scan (request=True) -> mode=STOP, output=0
Step 2: command RUN   -> mode=RUN
Step 3: scan (request=True) -> mode=RUN, output=1
Step 4: command FAULT -> mode=FAULT
Step 5: scan (request=True) -> mode=FAULT, output=0
Step 6: command STOP  -> mode=STOP
Step 7: command RUN   -> mode=RUN
Step 8: scan (request=True) -> mode=RUN, output=1
```

The output is energized only while the mode is RUN, which models the OFF stop behavior. The model omits timing, retentive data, and partial output behavior.

### Safety and Security Considerations

- **Unexpected motion.** Changing to RUN, restarting after power loss, or resuming from a fault can move equipment. Verify that people are clear and guards are in place first, and use restart-interlock design that requires deliberate operator action.
- **Stop is not an emergency stop.** A CPU STOP command or a mode selector is a standard control function. Emergency stops and protective stops require hardwired safety circuits or certified safety controllers and safety-rated I/O, designed to the applicable functional safety standards.
- **Output behavior in STOP and FAULT.** Confirm every output's stop and fault behavior against the risk assessment. Hold-last-state can be hazardous.
- **Access control.** Restrict who can change modes, download programs, and force I/O. Use key switches, passwords, role-based access, and network segmentation. Return the selector to RUN and remove the key after commissioning where the design calls for it.
- **Change management.** Control online edits and downloads with documented procedures, backups, and version control.
- **Network commands.** Disable or restrict remote mode-change functions on networks that are not trusted.

### Common Pitfalls

1. **Assuming outputs always go OFF in STOP.** The behavior is configurable and may be hold-last-state or substitute values.
2. **Treating mode names as identical across vendors.** PROGRAM, STOP, MONITOR, and HOLD differ in detail between manufacturers.
3. **Configuring automatic restart in RUN** without a machine-level restart safeguard.
4. **Doing online edits without a procedure,** which can introduce errors that act on the live process at once.
5. **Leaving the selector in a position that permits remote mode changes** on production machines with no access control.
6. **Not testing restart behavior,** including retentive data, sequence steps, and timers.
7. **Leaving forces active** and forgetting them, because forces persist in some modes and across some restarts.
8. **Assuming the input image is live in STOP.** Some CPUs freeze it, so monitoring displays can show stale values.
9. **Using Remote Test or simulation behavior as proof of correct operation,** when outputs, timing, and I/O behavior differ from RUN.
10. **Clearing a fault without finding its cause,** which leads to repeated faults.

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| CPU does not enter RUN | Selector in STOP or PROG, fault present, invalid program, or hardware configuration error | Check the selector, diagnostic buffer, fault indicators, and configuration |
| CPU goes to STOP unexpectedly | Major fault, watchdog expiry, power or hardware issue, or a stop command from software | Read the fault log, check scan time and I/O diagnostics, and review remote commands |
| Machine restarts unexpectedly after a power dip | Start-in-RUN or last-mode setting with no restart interlock | Change the power-up setting, add an operator restart requirement |
| Outputs remain energized in STOP | Hold-last-state or forced outputs, or a module configuration setting | Review module fault-state settings and the force table |
| Program cannot be downloaded | CPU in RUN, locked selector, access protection, or version mismatch | Move to STOP or PROG as procedure permits, check passwords and compatibility |
| Online edit rejected | Change type not supported in RUN | Make the change in STOP or PROG |
| Data values reset after restart | Data not configured as retentive, or backup battery failure | Review retention settings and battery status |
| Mode changes by itself between RUN and STOP | Repeated faults, an external command source, or unstable power | Check fault log, network sources of mode commands, and power quality |
| Remote Test appears to drive outputs | Module or firmware does not support output inhibit in that mode | Check the module and firmware documentation, and do not rely on the mode for safety |

### Best Practices Summary

1. Document the meaning of each mode, the selector positions, and who may change modes.
2. Configure output stop and fault behavior per actuator, based on a risk assessment, and verify it by test.
3. Choose the power-up behavior deliberately, and combine automatic restart with machine-level restart safeguards.
4. Use first-scan and startup logic to place all commanded outputs and sequences in a known safe state.
5. Use PROGRAM or STOP for downloads and major edits, and restrict online edits to controlled procedures.
6. Use test modes (where available) to validate logic before enabling outputs, and confirm what the test mode does and does not inhibit.
7. Protect production controllers with key switches, passwords, and network security, so mode changes are authorized.
8. Monitor the mode and fault status in the HMI and alarm system.
9. Log mode changes and downloads for traceability.
10. Back up the project before any change, and keep the offline project synchronized with the controller.
11. Do not use the CPU mode as a safety function. Use certified safety systems for emergency stop and protective functions.
12. Re-verify mode behavior after firmware upgrades, hardware changes, or platform migrations.

**Conclusion**

Run, Stop, and Program modes define whether the PLC executes its scan cycle, how outputs behave, whether the program can be changed, and how the controller starts up and recovers from faults. RUN executes the program cyclically, STOP and PROGRAM halt execution while allowing diagnostics and programming, and additional modes such as REMOTE, TEST, STARTUP, and FAULT extend this model with vendor-specific rules. Safe operation depends on configuring and testing the output behavior in each mode, choosing the power-up and restart behavior deliberately, controlling who can change modes and edit programs, and recognizing that standard mode controls are not safety functions. Because mode names, selector positions, restart types, output handling, and test-mode behavior differ between manufacturers, CPU families, and firmware versions, each project should verify its mode behavior against the product documentation and confirm it by testing on the target hardware.

**Related Topics**

- Scan cycle phases and scan time measurement
- Watchdog timers and fault reactions
- Input and output image tables and output fault modes
- Cold, warm, and hot restart and startup organization blocks
- Retentive memory, battery backup, and data retention
- Online edits and change management
- Forcing and simulation of I/O
- Major and minor faults, fault routines, and error organization blocks
- Controller security, access control, and key switch policies
- Functional safety controllers, restart interlocks, and safe states
- Firmware updates and memory reset procedures
- Program backup, upload, download, and version control