## Forcing and Overrides


### Overview

**Forcing** is a PLC engineering-tool function that makes the controller use a value chosen by the engineer instead of the value the program or the field would normally supply. A forced input appears to the program as ON or OFF (or as a given analog value) regardless of the real terminal state. A forced output drives the physical output module to a chosen state regardless of what the program commands. Forcing is used during commissioning, troubleshooting, and maintenance to test logic and equipment without changing the program or physically manipulating field devices.

An **override** is a broader term for any mechanism that replaces or supersedes a normally computed value. Overrides include:

- **Engineering-tool forces** (the PLC's built-in force table or force function).
- **Program-level overrides**, written deliberately in the logic, such as a manual or maintenance mode that bypasses an automatic command, a "simulate" bit that substitutes a simulated sensor value, or a bypass of an interlock.
- **Operator overrides** from an HMI, such as manual valve positioning or a hand-auto selector.
- **Hardware overrides**, such as a hand-off-auto switch wired in the motor circuit or a manual bypass key.

Forcing is powerful and hazardous. A force can defeat interlocks, move equipment unexpectedly, and remain active long after the person who applied it has left. Names, behavior, scope, persistence, and restrictions of forcing differ by manufacturer, CPU family, and firmware, so confirm all details against the vendor documentation.

**Key Points**

- A force replaces a value at a defined point in the data path, usually at the input image table (for inputs) or at the output stage (for outputs). The exact point varies by platform.
- Forces are applied by the engineering software and stored in the controller. They remain active until removed, and on many platforms they survive STOP/RUN changes and sometimes power cycles.
- A forced output can differ from the program's commanded value. The program may show the output ON while the physical output is forced OFF, or the reverse.
- A forced input can make the program believe a sensor, guard, or limit switch is in a state it is not in.
- Forcing does not change the program. It changes the data the program sees or the data the hardware receives.
- Forcing carries risk and requires authorization, a documented procedure, risk assessment, and clear indication of active forces.
- Forcing is not a safety function and must never be used to defeat safety circuits. Safety functions rely on hardwired safety circuits or certified safety controllers, which typically do not permit forcing of safety I/O in normal operation.
- Many facilities restrict or prohibit forcing in production, and some regulations and company standards require removal of all forces before a machine is handed over.

### Forcing in the Data Path

To understand where a force acts, recall the data flow of the scan cycle. The **input image table** is a CPU memory copy of the input module states taken once per scan, the **output image table** is the staged set of output commands, and the program reads and writes these tables during execution.

A typical force implementation works as follows:

- **Input force:** after the input scan, the CPU overlays the forced value onto the input image table bit or word. The program reads the forced value. The physical terminal state is ignored for that point.
- **Output force:** at the output update, the CPU (or the module) replaces the commanded value with the forced value. The program's output image may still show the commanded value, or the forced value, depending on the platform.

```mermaid
flowchart LR
    A["Field input terminal"] --> B["Input module"]
    B --> C["Input scan: copy to input image table"]
    C --> D{"Input force active?"}
    D -- "Yes" --> E["Forced value overlaid on input image"]
    D -- "No" --> F["Real value in input image"]
    E --> G["Program execution"]
    F --> G
    G --> H["Output image table (commanded value)"]
    H --> I{"Output force active?"}
    I -- "Yes" --> J["Forced value sent to output module"]
    I -- "No" --> K["Commanded value sent to output module"]
    J --> L["Field output terminal"]
    K --> L
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 400" width="820" height="400" font-family="Arial, Helvetica, sans-serif">
<title>Force Points in the I/O Data Path (svg_diagram)</title>
<rect x="0" y="0" width="820" height="400" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Force Points in the I/O Data Path (svg_diagram)</text>
<rect x="30" y="80" width="130" height="60" rx="6" fill="#e8f0fe" stroke="#333333" stroke-width="1.5" />
<text x="95" y="106" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Input Module</text>
<text x="95" y="124" text-anchor="middle" font-size="10" fill="#333333">Real field state</text>
<rect x="230" y="80" width="150" height="60" rx="6" fill="#fff4cc" stroke="#333333" stroke-width="1.5" />
<text x="305" y="106" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Input Image Table</text>
<text x="305" y="124" text-anchor="middle" font-size="10" fill="#333333">Snapshot per scan</text>
<rect x="450" y="80" width="150" height="60" rx="6" fill="#e6f4ea" stroke="#333333" stroke-width="1.5" />
<text x="525" y="106" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">User Program</text>
<text x="525" y="124" text-anchor="middle" font-size="10" fill="#333333">Logic execution</text>
<rect x="450" y="250" width="150" height="60" rx="6" fill="#fff4cc" stroke="#333333" stroke-width="1.5" />
<text x="525" y="276" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Output Image Table</text>
<text x="525" y="294" text-anchor="middle" font-size="10" fill="#333333">Commanded state</text>
<rect x="230" y="250" width="150" height="60" rx="6" fill="#fde8e8" stroke="#333333" stroke-width="1.5" />
<text x="305" y="276" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Output Stage</text>
<text x="305" y="294" text-anchor="middle" font-size="10" fill="#333333">Module update</text>
<rect x="30" y="250" width="130" height="60" rx="6" fill="#fde8e8" stroke="#333333" stroke-width="1.5" />
<text x="95" y="276" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Output Module</text>
<text x="95" y="294" text-anchor="middle" font-size="10" fill="#333333">Physical terminal</text>
<line x1="160" y1="110" x2="228" y2="110" stroke="#333333" stroke-width="1.8" marker-end="url(#fcarrow)" />
<line x1="380" y1="110" x2="448" y2="110" stroke="#333333" stroke-width="1.8" marker-end="url(#fcarrow)" />
<line x1="525" y1="140" x2="525" y2="248" stroke="#333333" stroke-width="1.8" marker-end="url(#fcarrow)" />
<line x1="450" y1="280" x2="382" y2="280" stroke="#333333" stroke-width="1.8" marker-end="url(#fcarrow)" />
<line x1="230" y1="280" x2="162" y2="280" stroke="#333333" stroke-width="1.8" marker-end="url(#fcarrow)" />
<ellipse cx="305" cy="170" rx="85" ry="20" fill="#ffffff" stroke="#c0392b" stroke-width="2" stroke-dasharray="6 4" />
<text x="305" y="174" text-anchor="middle" font-size="11" fill="#c0392b" font-weight="bold">Input force overlay</text>
<line x1="305" y1="150" x2="305" y2="142" stroke="#c0392b" stroke-width="2" marker-end="url(#fcarrowred)" />
<ellipse cx="305" cy="350" rx="85" ry="20" fill="#ffffff" stroke="#c0392b" stroke-width="2" stroke-dasharray="6 4" />
<text x="305" y="354" text-anchor="middle" font-size="11" fill="#c0392b" font-weight="bold">Output force overlay</text>
<line x1="305" y1="330" x2="305" y2="312" stroke="#c0392b" stroke-width="2" marker-end="url(#fcarrowred)" />
<text x="410" y="392" text-anchor="middle" font-size="10" fill="#444444">Generic model; the exact force point and the visible value in the output image vary by platform.</text>
</svg>

### Types of Forcing and Overrides

| Type | Where It Acts | Persistence | Typical Use |
| --- | --- | --- | --- |
| Input force | Input image table (overlays the real input) | Until removed; may survive mode changes and power cycles | Simulate a sensor or switch during logic testing |
| Output force | Output stage or module (replaces commanded value) | Until removed; may survive mode changes | Test an actuator, check wiring, run a motor for rotation check |
| Internal-bit or tag force | Memory bit, tag, or register in the CPU (platform dependent) | Platform dependent | Hold a flag or value while testing; less common than I/O forcing |
| Modify / write value (not a force) | Writes a value once into a variable | Overwritten by the program at its next execution | Change a setpoint or test a value briefly |
| Program-level simulation bit | A bit in the logic that selects a simulated value over the real one | Until the bit is cleared | Test without hardware; permanent commissioning feature |
| Program-level manual mode | Logic that bypasses the automatic command | Until the mode is changed | Maintenance operation of equipment |
| Interlock bypass | Logic that disables an interlock condition | Until the bypass is cleared | Controlled, authorized maintenance and recovery |
| HMI manual override | Operator writes a manual command through the interface | Per the logic | Hand-auto selection on screens |
| Hardware override | Wiring and switches outside the PLC (hand-off-auto, bypass key) | Until switched back | Local control, emergency manual operation |

#### Force versus Write (Modify)

A **write** (sometimes called a "modify value" or "control value") puts a value into a variable once. The program can overwrite it on the next scan if the logic assigns that variable. A **force** holds the value regardless of what the logic does. The two are often confused.

| Aspect | Write / Modify | Force |
| --- | --- | --- |
| Duration | One-time; overwritten when the program writes the variable | Held until removed |
| Effect of program logic | Program can change it back | Program cannot change the forced point |
| Typical use | Test a setpoint, change a number | Hold an input or output state |
| Risk if forgotten | Low (reverts naturally) | High (persists silently) |

### Platform-Specific Behavior

The summaries below are general. Exact terminology, restrictions, and behavior vary by model, firmware, and software version, so verify them in the manufacturer's documentation.

| Platform | Forcing Mechanism | Notes |
| --- | --- | --- |
| Rockwell Logix 5000 | Force enable and force disable applied to I/O tags; a "FORCE" LED on the controller indicates forces are installed; forcing must be enabled for forces to take effect | Forces can be installed while disabled and enabled later. A force on a tag applies at the I/O update; the tag value reported to the program is the forced value. The behavior for specific data types and module types should be verified |
| Rockwell SLC 500 / MicroLogix | Force I/O bits through the programming software; force indicator on the processor | Input forces affect the input image; output forces affect the output image and the module output. Forces persist across power cycles in some processors, so confirm per model |
| Siemens S7-300/400 | "Force" function (forcing variables) from the engineering tool, separate from "Monitor/Modify variables" | Forced variables are stored in the CPU and remain until removed. Forced values apply at defined points (inputs at the process image input update, outputs at the output update) [verify per CPU] |
| Siemens S7-1200/1500 | **Force table** in a watch/force table; "Force immediately" or "Start/Replace forcing" for peripheral inputs and outputs; the CPU indicates forcing in the display and status LEDs | Forcing acts on peripheral I/O addresses (with the `:P` addressing) and is applied to the process image as defined for the CPU family. Forces persist across restart on many models until stopped |
| Mitsubishi MELSEC | Forced ON/OFF of devices through the engineering software; forced input/output setting | Applicable devices and persistence depend on the series. Some series provide a "forced on/off" registration function |
| Omron CJ/CP/NJ/NX | **Force-set** and **force-reset** (CX-Programmer) with a forced-status display; NJ/NX provide forced refreshing in Sysmac Studio | Forced status can be retained or cleared at power-up depending on a PLC setup option. Behavior with different instruction types should be verified |
| CODESYS-based runtimes | **Force values** (override value in the online mode, with force and unforce commands); a "write value" separate from "force value" | Forced values are maintained by the runtime until unforced; availability for I/O, for instance variables, and for specific data types varies by runtime |
| Modicon (Schneider) | Force or "Forcing" of bits and words in the animation table (Control Expert) | Forces typically cleared on cold start; behavior varies by controller family |

#### Force Indicators

Most controllers show active forces with:

- A **FORCE** LED or a display message on the CPU.
- A flag or status bit that the program can read (for example, a "forces installed" or "forces enabled" bit or diagnostic value on some platforms).
- A force table or list in the engineering software showing every forced address and value.

The program and HMI should use these indicators to alert operators whenever any force is active.

### Forcing Behavior Details

#### Input Forcing

- The CPU replaces the input image value after the input scan with the forced value.
- The program sees the forced state for all instructions that read that address, for the whole scan.
- The **module's diagnostics** (LED, status) still show the real field state on many platforms, so the module LED and the program view can disagree.
- Input forcing does not affect the physical sensor. The sensor remains in its real state.
- Analog inputs can be forced on some platforms to a fixed raw or scaled value, which tests scaling and alarm logic.
- Forcing an input while the machine runs automatically can convince the logic that a guard is closed, a part is present, or an axis is at home, creating unsafe commands.

#### Output Forcing

- The CPU or module replaces the commanded value with the forced value at the output update.
- The program continues to compute and may show the output image as ON while the physical terminal is forced OFF (or the opposite). This depends on the platform.
- A forced-ON output remains ON even if the CPU goes to STOP or faults, on platforms where the force is held at the module or output stage. Behavior at STOP is platform dependent and must be verified [Inference: some platforms release forces at STOP, others keep them].
- Output forcing bypasses program interlocks (for example, a guard-closed condition in the logic), so a forced output can start equipment that the logic would have blocked.
- Hardware safeguards outside the PLC (contactor interlocks, safety relays, overload devices) are not bypassed by a PLC force, but the PLC no longer protects against unsafe commands.

#### Internal Tag and Bit Forcing

Some platforms allow forcing internal bits or registers. A forced internal value is overwritten into the variable memory at a defined point in the scan, and the program sees it. Because internal forces can affect any logic that uses the variable, they are even harder to track than I/O forces and are often disallowed or discouraged.

#### Timing of the Force

Forces apply at defined points. A force installed or removed during a scan usually takes effect at the next I/O update or the next scan, not instantaneously in the middle of program execution. Combined with scan time $T_{scan}$, the delay from applying a force to seeing its effect at the process is approximately:

$$T_{force} \lesssim T_{scan} + T_{out,delay}$$

where $T_{out,delay}$ is the output module switching delay. Treat this as a general model; actual timing depends on the platform and on the communication path to the CPU.

### Program-Level Overrides

Besides engineering-tool forces, well-designed programs include deliberate, controlled overrides. These live in the logic, are visible in the program, can be authorized and logged, and are part of the machine's tested behavior.

#### Simulation Substitution

A simulation bit selects a simulated value in place of the real input. This lets the program be tested without hardware, and it makes the substitution visible and traceable.

**Example (sensor simulation selector)**

```iecst
VAR
    Level_Raw_Real   : REAL;    (* from the analog input after scaling *)
    Level_Sim_Value  : REAL;    (* written from the HMI during simulation *)
    Sim_Enable       : BOOL;    (* simulation mode, password-protected on the HMI *)
    Level_Used       : REAL;    (* value used by all control logic *)
END_VAR

IF Sim_Enable THEN
    Level_Used := Level_Sim_Value;
ELSE
    Level_Used := Level_Raw_Real;
END_IF;

(* Raise a persistent alarm whenever simulation is active *)
Sim_Active_Alarm := Sim_Enable;
```

All control logic uses `Level_Used`, never the raw input directly. Simulation must be blocked or alarmed in production, and it must not be able to defeat safety functions.

#### Manual (Hand) Mode with Automatic Command Priority

A command arbitration block selects between automatic and manual sources and guards manual operation with interlocks.

**Example (valve command arbitration)**

```iecst
VAR
    Auto_Cmd         : BOOL;    (* from the sequence *)
    Manual_Cmd       : BOOL;    (* from the HMI *)
    Manual_Mode      : BOOL;    (* hand-auto selection *)
    Interlock_OK     : BOOL;    (* process and safety permissives *)
    Valve_Cmd        : BOOL;
END_VAR

(* Manual operation selects the source, but interlocks still apply to both sources *)
IF Manual_Mode THEN
    Valve_Cmd := Manual_Cmd AND Interlock_OK;
ELSE
    Valve_Cmd := Auto_Cmd AND Interlock_OK;
END_IF;
```

Interlocks are applied after the source selection so that manual mode cannot bypass them.

#### Interlock Bypass

Some process and maintenance situations require temporarily bypassing a non-safety interlock (for example, a faulty level switch that is being repaired). A controlled bypass should include:

- Authorization (password, key switch, or role).
- A **time limit** that automatically cancels the bypass.
- A visible alarm and a log entry.
- No ability to bypass safety-rated functions.

**Example (time-limited bypass)**

```iecst
VAR
    Bypass_Request   : BOOL;    (* from an authorized HMI function *)
    Bypass_Timer     : TON;
    Bypass_Active    : BOOL;
    Level_Switch_OK  : BOOL;    (* real interlock input *)
    Interlock_OK     : BOOL;
END_VAR

Bypass_Timer(IN := Bypass_Request, PT := T#30m);
Bypass_Active := Bypass_Request AND NOT Bypass_Timer.Q;    (* bypass expires after 30 minutes *)

Interlock_OK := Level_Switch_OK OR Bypass_Active;

Bypass_Alarm := Bypass_Active;                             (* alarm and log while active *)
```

The bypass expires automatically after 30 minutes and must be re-requested, which prevents a bypass from being forgotten. The timeout value is a design choice per application.

#### Override Priority Structure

When several sources can command a device, an explicit priority order avoids ambiguity.

| Priority (high to low) | Source | Notes |
| --- | --- | --- |
| 1 | Safety and protective interlocks | Always win; hardwired or safety-rated |
| 2 | Process and equipment protection interlocks | Winning over operator commands |
| 3 | Manual (maintenance) command | Only if the interlocks permit |
| 4 | Automatic sequence command | Normal operation |
| 5 | Default state | Safe state when nothing commands |

### Risks and Hazards

| Hazard | Mechanism | Consequence |
| --- | --- | --- |
| Forgotten force | A force remains after testing, and the controller keeps using it | Machine behaves unexpectedly later; a failed sensor is masked |
| Defeated interlock | A forced input makes the logic see a safe condition | Equipment starts or continues in an unsafe condition |
| Unexpected motion | An output force starts an actuator | Injury or damage when personnel are in the machine |
| Force on the wrong point | Address typo or wrong slot | The wrong device operates |
| Program view disagrees with reality | Output image differs from the physical output | Troubleshooting confusion |
| Force survives restart | A force persists through STOP/RUN or power cycle | Machine restarts with a forced condition active |
| Forced value hides a real fault | Wire break, sensor failure, or module failure masked | The fault is not detected until the force is removed |
| Scan-dependent timing | Forces applied during a running sequence | Race conditions or sequence confusion |
| Unauthorized forcing | Anyone with software access applies forces | Uncontrolled changes to machine behavior |
| Stuck output after STOP | A forced output remains energized | Equipment continues to run with the CPU stopped |

### Safe Forcing Procedure

A forcing procedure should be written, approved, and followed. The following is a general template and must be adapted to the site's rules and risk assessment.

1. **Authorize.** Obtain permission from the responsible person (for example, a supervisor or the operations lead) according to the site's management-of-change or lockout rules.
2. **Assess the risk.** Identify what the forced point controls, which hazards can result, and who might be in the machine's reach. Do not force anything that could hurt someone or damage equipment without controls.
3. **Place the machine in a safe condition.** Isolate energy as required (lockout/tagout where needed), and keep personnel clear of moving parts. Check that hardwired emergency stops and safety circuits are intact.
4. **Review existing forces.** Read the force table to see whether other forces are already active.
5. **Plan the change.** Record the address, the intended value, the reason, the expected effect, and the planned removal.
6. **Apply the force deliberately.** Verify the address twice. Prefer a single force at a time.
7. **Observe.** Confirm the actual machine response matches expectations.
8. **Remove promptly.** Remove the force as soon as the test is complete. Do not leave forces in place between shifts.
9. **Verify removal.** Check that the force table is empty (or contains only documented, approved forces), and that the FORCE indicator is off.
10. **Test normal operation.** Confirm the machine behaves correctly without the force.
11. **Document.** Record who applied the force, when, why, and when it was removed.

```mermaid
flowchart TD
    A["Need to force a point"] --> B{"Authorized and risk assessed?"}
    B -- "No" --> C["Stop: obtain authorization and complete risk assessment"]
    B -- "Yes" --> D["Make machine safe, clear personnel, isolate energy if required"]
    D --> E["Review existing forces in the force table"]
    E --> F["Apply a single force and record address, value, reason"]
    F --> G["Observe machine response"]
    G --> H{"Test complete?"}
    H -- "No" --> G
    H -- "Yes" --> I["Remove the force"]
    I --> J["Verify force table is empty and FORCE indicator is off"]
    J --> K["Confirm normal operation and document"]
```

### Detecting and Alarming Active Forces in the Program

Many platforms expose a status indicator that the program can read. The program can then alert operators and maintenance, and can restrict operation while forces are active.

**Example (force-active alarm using a platform status bit)**

```iecst
VAR_INPUT
    Forces_Installed : BOOL;    (* platform-specific status: any force active *)
END_VAR
VAR
    Force_Alarm_Timer : TON;
    Force_Alarm       : BOOL;
    Auto_Permissive   : BOOL;
END_VAR

(* Alarm after a short delay to avoid nuisance alarms during brief tests *)
Force_Alarm_Timer(IN := Forces_Installed, PT := T#10s);
Force_Alarm := Force_Alarm_Timer.Q;

(* Optionally inhibit automatic production while a force is installed *)
Auto_Permissive := NOT Forces_Installed;
```

The name and access method of the forces-installed indicator differ by platform (a system tag, a diagnostic function, a status word). Where no direct indicator exists, procedural controls and periodic force-table audits must compensate.

### Typical Uses of Forcing

| Use | Description | Cautions |
| --- | --- | --- |
| Commissioning I/O check | Force each output to verify wiring and the correct device responds; observe each input by actuating the field device | Do the check with the machine in a safe state and no one in the hazard zone |
| Motor rotation check | Briefly force the contactor output ON to check direction | Be sure the driven load can move safely; use a bump (short pulse) |
| Logic testing without hardware | Force inputs to simulate sensors, guards, or conditions | Only on a non-running machine; remove all forces afterward |
| Troubleshooting | Force an output to test whether the actuator and wiring work, isolating a program fault from a field fault | A working forced output proves the downstream path, not the program |
| Working around a failed device | Force an input to keep a machine running temporarily | Dangerous if the device is part of a protective function; use a controlled, documented bypass in the program instead |
| Process recovery | Force a state to clear a stuck condition | Prefer a designed recovery function in the program |

### Worked Example: Commissioning Output Check

**Scenario.** A new conveyor has a motor starter driven by output `%Q0.0`. The commissioning engineer must verify that the output energizes the correct starter and that the motor rotates in the correct direction. The machine is mechanically complete and guarded. The program is not yet validated.

| Step | Action | Purpose |
| --- | --- | --- |
| 1 | Obtain authorization and apply lockout where required during mechanical checks | Control the hazard |
| 2 | Confirm the conveyor is clear of people and material, guards are closed, and the emergency stop works | Safe start condition |
| 3 | Open the force table in the engineering software; confirm no forces are installed | Know the starting condition |
| 4 | Enter `%Q0.0` in the force table with the value TRUE, but do not enable it yet (on platforms that separate install and enable) | Plan the action |
| 5 | Station an observer at the motor and another at the emergency stop | Two-person safety |
| 6 | Enable the force for a brief time (a bump of one or two seconds) | Check rotation direction |
| 7 | Remove the force | Stop the motor |
| 8 | Verify the force table is empty and the FORCE indicator is off | Confirm clean state |
| 9 | Record the result: output verified, rotation correct or wiring corrected | Documentation |

**Output (expected behavior)**

| Observation | Meaning |
| --- | --- |
| The motor starter pulls in and the motor rotates in the correct direction | Output wiring, starter, and motor are correct |
| The motor rotates in the wrong direction | Swap two motor phases (with power isolated) |
| Nothing happens | Check output module status, field power, wiring, overload relay, and the contactor |
| A different device responds | The address or wiring does not match the I/O list; correct the documentation or wiring |

The PLC program's logic was not involved in this test, so the check proves the output path only. A force bypasses the logic and its interlocks, so it must be done only under controlled conditions.

### Python Simulation of Forcing

The following script models a force table overlaying inputs and outputs in a simplified PLC scan. It shows that a forced input hides the real field state and a forced output differs from the commanded value.

```python
# Simplified force model: forces overlay inputs after the input scan
# and outputs at the output update.

class Plc:
    def __init__(self):
        self.field_inputs = {"Guard_Closed": False, "Start_PB": False}
        self.input_image = dict(self.field_inputs)
        self.output_image = {"Motor": False}
        self.field_outputs = {"Motor": False}
        self.input_forces = {}     # name -> forced value
        self.output_forces = {}    # name -> forced value

    def scan(self):
        # Input scan
        self.input_image = dict(self.field_inputs)
        for name, val in self.input_forces.items():
            self.input_image[name] = val               # input force overlay

        # Program: motor runs only when the guard is closed and start is pressed
        self.output_image["Motor"] = self.input_image["Guard_Closed"] and self.input_image["Start_PB"]

        # Output update
        self.field_outputs = dict(self.output_image)
        for name, val in self.output_forces.items():
            self.field_outputs[name] = val             # output force overlay

plc = Plc()
plc.field_inputs.update({"Guard_Closed": False, "Start_PB": True})   # guard is physically OPEN

plc.scan()
print("No force           :", "guard_img =", int(plc.input_image["Guard_Closed"]),
      "| motor_cmd =", int(plc.output_image["Motor"]),
      "| motor_terminal =", int(plc.field_outputs["Motor"]))

plc.input_forces["Guard_Closed"] = True                              # force the guard input ON
plc.scan()
print("Guard input forced :", "guard_img =", int(plc.input_image["Guard_Closed"]),
      "| motor_cmd =", int(plc.output_image["Motor"]),
      "| motor_terminal =", int(plc.field_outputs["Motor"]))

plc.input_forces.clear()
plc.output_forces["Motor"] = True                                    # force the output ON
plc.scan()
print("Motor output forced:", "guard_img =", int(plc.input_image["Guard_Closed"]),
      "| motor_cmd =", int(plc.output_image["Motor"]),
      "| motor_terminal =", int(plc.field_outputs["Motor"]))
```

**Output**

```plaintext
No force           : guard_img = 0 | motor_cmd = 0 | motor_terminal = 0
Guard input forced : guard_img = 1 | motor_cmd = 1 | motor_terminal = 1
Motor output forced: guard_img = 0 | motor_cmd = 0 | motor_terminal = 1
```

The second line shows the hazard of an input force: the guard is physically open, but the logic sees it closed and starts the motor. The third line shows the output-force case: the program commands OFF, but the physical terminal is ON. The model ignores scan timing, module delays, and platform-specific display of forced values.

### Forcing and Other PLC Features

| Feature | Interaction |
| --- | --- |
| **Run, Stop, and Program modes** | Some platforms allow forcing only in RUN, others in STOP too. A force may remain active, or be cleared, at a mode change. Behavior must be verified before relying on it |
| **Startup and power loss** | Some controllers retain forces across a power cycle and re-apply them at startup; others clear them. A retained force can start a machine in an unexpected state |
| **Program download** | A download may clear all forces, retain them, or require them to be removed first |
| **Online edit** | Forces typically remain; adding or deleting forced addresses by edit may be restricted |
| **Watchdog and faults** | A CPU fault or STOP leaves outputs in their configured fault state; whether a forced output follows the force or the fault state is platform dependent |
| **Immediate I/O** | An immediate read or write may bypass the force mechanism. Some platforms honor forces on immediate instructions and others do not |
| **Retentive memory** | Forced values are a separate state from variable retention and are stored differently |
| **Distributed I/O** | A force may be applied at the controller (to the image), at the remote module, or both; with remote I/O the effect may be delayed by the network update time |
| **Safety I/O** | Standard forcing normally does not apply to safety-rated I/O. Safety controllers provide controlled, logged, password-protected override or bypass functions with defined limits |
| **Redundant controllers** | Forces may or may not synchronize between primary and standby |
| **HMI and SCADA** | Operators may not see that a force exists unless the system reads and displays the force status |

### Safety and Regulatory Considerations

- **Forcing is not a safety function.** Do not use forcing to bypass emergency stops, light curtains, safety gates, or other safety devices.
- **Safety circuits must be hardwired or safety-rated.** If a protective device is faulty, repair or replace it, or use a formally approved bypass procedure for the safety system. Forcing the standard PLC input that mirrors a safety device does not make the machine safe, and it hides the failure.
- **Risk assessment.** Machinery safety standards expect hazards from maintenance and commissioning activities to be assessed. Forcing during commissioning and troubleshooting should be covered by a documented procedure.
- **Lockout/tagout.** When people must be inside the hazard zone, energy isolation is required, and forcing must not be used in place of isolation.
- **Authorization and access control.** Restrict who can install forces. Use passwords, role-based access, and key switches (for example, a key switch in RUN that blocks software changes where the platform supports it).
- **Audit and logging.** Log force installation and removal where the platform supports it, and audit the force table at shift change and before production handover.
- **Handover condition.** Many sites require that the force table be empty at handover. If a force must remain for an interim period, document it as a temporary deviation with an owner, a risk assessment, and a removal date.

### Common Pitfalls

1. **Leaving forces in place** after testing, because nothing in normal operation reminds anyone.
2. **Confusing a write with a force.** A written value reverts when the logic assigns the variable, and a forced value does not.
3. **Forcing an input to work around a failed sensor,** hiding the fault and possibly defeating a protective function.
4. **Forcing outputs while people are near the machine,** because the logic's interlocks are bypassed.
5. **Assuming the program's output bit shows the physical state.** With a force active, they can differ.
6. **Assuming forces clear at STOP or power loss.** Some platforms retain them.
7. **Assuming forces survive a download,** or that they do not. Check the platform behavior first.
8. **Forcing the wrong address** (typo, wrong slot, wrong module).
9. **Forcing multiple points at once without a plan,** making the resulting behavior hard to predict.
10. **Using forces as a permanent fix.** A force is a temporary test tool. Permanent bypasses belong in the program, with authorization, limits, and alarms.
11. **Not alarming forces on the HMI,** so operators do not know the machine is in a modified state.
12. **Relying on forces during simulation** and assuming the same behavior on real hardware, where module and network timing differ.
13. **Forgetting that immediate I/O or remote I/O may ignore or delay the force.**
14. **Allowing everyone with software access to force.** Access control is part of the safety of the installation.

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| FORCE LED is on and no one knows why | A force remains from earlier work | Open the force table, identify each force, find the owner, assess, and remove |
| Output ON at the terminal but OFF in the program | Output force active | Check the force table and remove the force after confirming it is safe |
| Input shows ON in the program but the module LED is OFF | Input force active | Check the force table |
| Machine starts unexpectedly after restart | Forces retained across the restart, or a forced input satisfying a start condition | Review the platform's force persistence, remove forces, and add a force-active alarm and restart interlock |
| Force applied but nothing changes | Forcing not enabled (on platforms with a separate enable), a different address than the program uses, or the point is overwritten after the force point | Check enable status, the address mapping, and the platform's force point |
| Forced output does not respond | Output module fault, field power missing, or the force is applied to the image and not the module on this platform | Check module diagnostics, field supply, and the platform documentation |
| Forcing is unavailable or greyed out | CPU in a mode that disallows forcing, access protection, or the address type is not forceable | Check the mode, password protection, and the types supported |
| Logic behaves differently when forces are removed | The logic had been tested only with forces in place | Retest with all forces removed and fix the logic |
| Forces disappear after download | The download clears forces | Reapply forces deliberately if still needed, or finish the test and verify removal |
| Force does not affect immediate instructions | Immediate read or write bypasses the force mechanism | Check the platform notes; avoid combining forces and immediate I/O for testing |

### Design Guidelines and Best Practices

1. **Treat forcing as a controlled, temporary activity** with authorization, a procedure, and documentation.
2. **Never use forces to defeat safety functions.** Use certified safety hardware and approved bypass procedures for safety systems.
3. **Put legitimate, recurring overrides in the program,** with authorization, a time limit, an alarm, and a log, so they are visible and reviewed.
4. **Use a single point of use for each signal.** Have the control logic read one conditioned tag (for example, `Level_Used`), so simulation and manual substitution are explicit and do not rely on forces.
5. **Apply interlocks after source selection** so manual and simulated commands cannot bypass them.
6. **Alarm active forces** using the platform's status indicator, on the HMI and in the alarm system, and consider inhibiting automatic production while forces are installed.
7. **Audit the force table** at shift change, before production handover, and after maintenance.
8. **Know the platform's behavior** for force persistence across STOP/RUN, power cycles, and downloads, and document it for the site.
9. **Restrict access.** Use passwords, roles, and key switches so that only trained, authorized personnel can force.
10. **Force one point at a time,** and verify the address before applying.
11. **Use short, supervised bumps** for actuator tests, with the emergency stop in reach.
12. **Test with forces removed** before declaring a function validated.
13. **Do not rely on simulation or forces to prove timing.** Verify timing on real hardware.
14. **Record** each forcing activity: who, what, why, when applied, and when removed.
15. **Train personnel** on the difference between write and force, the hazards of forcing, and the site's procedure.
16. **Re-verify force behavior** after firmware updates or platform changes.

**Conclusion**

Forcing and overrides let engineers and operators replace normal input, output, or internal values with chosen values. Engineering-tool forces overlay the input image table or the output stage and persist until removed, which makes them effective for commissioning checks and fault isolation but also dangerous: they can defeat interlocks, hide failures, start equipment unexpectedly, and survive restarts without anyone noticing. Program-level overrides (simulation selectors, manual modes, and time-limited interlock bypasses) provide controlled, visible, alarmed alternatives for recurring needs. Safe practice requires authorization, a risk assessment, a written procedure, one-point-at-a-time changes, prompt removal, verification of an empty force table, alarms and audits for active forces, and strict separation from safety functions, which must be implemented with hardwired circuits or certified safety controllers. Because forcing mechanisms, force points, persistence, restrictions, and indicators differ between manufacturers, CPU families, and firmware versions, each project should verify the behavior in the product documentation and confirm it by testing on the target hardware.

**Related Topics**

- Input and output image tables and output stage behavior
- Immediate input and output instructions and their interaction with forces
- Run, Stop, and Program modes and force persistence across mode changes
- Startup, shutdown, and power loss behavior
- Retentive and non-retentive memory
- Force table, watch table, and modify-value functions in engineering software
- Simulation, virtual commissioning, and test-mode functions
- Interlocks, permissives, and bypass design
- Hand-off-auto control and command arbitration
- Lockout/tagout and commissioning safety procedures
- Access control, passwords, and key switch policies
- Functional safety controllers and managed safety bypass functions