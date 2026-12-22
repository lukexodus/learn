## Retentive and Non Retentive Memory


### Overview

A PLC stores several kinds of information: the user program, the configuration, and the **data** the program works with (inputs, outputs, flags, timers, counters, setpoints, recipes, sequence states, and so on). When the controller loses power, is stopped, is restarted, or has its program downloaded, some of that data must survive and some must be reset to a known initial value. This distinction is the difference between **retentive memory** and **non-retentive memory**.

- **Retentive memory** (also called retain, latched, keep, or persistent memory, depending on the vendor) holds its value through defined events such as power loss, a STOP-to-RUN transition, or a restart.
- **Non-retentive memory** (also called volatile or non-retain memory) is reinitialized when those events occur, typically to zero or to a declared initial value.

Choosing correctly which data belongs in each category is a core design decision. Too little retention loses recipes, counters, and calibration. Too much retention can restart a machine mid-cycle with stale commands, which is a hazard. Terminology, memory technologies, retention rules, and default behavior differ by manufacturer, CPU family, and firmware, so confirm all details against the vendor documentation.

**Key Points**

- Retention is defined per variable, per memory area, or per address range, depending on the platform.
- Retentive data survives power loss through battery-backed RAM, non-volatile RAM, or a save-to-flash mechanism triggered at power failure.
- Non-retentive data is reset at restart, so it provides a safe default state for commands, sequence steps, and temporary values.
- Retention has several levels: surviving a power cycle, surviving a STOP/RUN change, surviving a cold restart, and surviving a program download (often called **persistent**). The levels are not uniform across vendors.
- Flash-based retention has finite write endurance, so frequently changing values must not be written to it continuously.
- Retained data can be lost or corrupted (battery failure, memory fault, interrupted write), so critical values should be validated at startup.
- Retentive settings are not safety functions. Restart safety depends on interlocks and certified safety systems, not on how a variable is declared.

### Memory Categories in a PLC

A PLC CPU generally contains several memory regions with different purposes and different volatility.

| Memory Region | Typical Content | Typical Technology | Volatility |
| --- | --- | --- | --- |
| Load / program memory | User program, configuration, and sometimes initial data values | Flash, EEPROM, memory card | Non-volatile |
| Work memory | Executable program copy and runtime data | RAM | Volatile unless backed up |
| Data memory (retentive area) | Retained variables, counters, recipes | Battery-backed RAM, NVRAM, FRAM, or flash with save-on-power-fail | Non-volatile (by mechanism) |
| Data memory (non-retentive area) | Temporary values, sequence flags, commands | RAM | Volatile |
| I/O image tables | Snapshot of inputs and staging of outputs | RAM | Volatile, rebuilt every scan |
| System memory | System flags, diagnostics, clock | RAM or registers | Platform specific |
| Removable storage | Recipes, logs, backups | Memory card, USB | Non-volatile |

The **input image table** is a CPU memory copy of input states taken once per scan, and the **output image table** is the staged set of output commands. Both are rebuilt during normal scanning, so they are not retentive in the sense discussed here, and they are normally reinitialized at startup.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 400" width="820" height="400" font-family="Arial, Helvetica, sans-serif">
<title>PLC Memory Retention Map (svg_diagram)</title>
<rect x="0" y="0" width="820" height="400" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">PLC Memory Retention Map (svg_diagram)</text>
<rect x="30" y="60" width="230" height="300" rx="8" fill="#f7f7f7" stroke="#666666" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="145" y="82" text-anchor="middle" font-size="12" fill="#444444">Non-volatile storage</text>
<rect x="50" y="100" width="190" height="60" rx="6" fill="#e8f0fe" stroke="#333333" stroke-width="1.5" />
<text x="145" y="126" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Load Memory</text>
<text x="145" y="144" text-anchor="middle" font-size="10" fill="#333333">Program, configuration, initial values</text>
<rect x="50" y="180" width="190" height="60" rx="6" fill="#e6f4ea" stroke="#333333" stroke-width="1.5" />
<text x="145" y="206" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Persistent Data</text>
<text x="145" y="224" text-anchor="middle" font-size="10" fill="#333333">Survives download (platform specific)</text>
<rect x="50" y="260" width="190" height="80" rx="6" fill="#e6f4ea" stroke="#333333" stroke-width="1.5" />
<text x="145" y="286" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Retentive Data</text>
<text x="145" y="304" text-anchor="middle" font-size="10" fill="#333333">Battery RAM, NVRAM, or saved flash</text>
<text x="145" y="320" text-anchor="middle" font-size="10" fill="#333333">Survives power loss</text>
<rect x="330" y="60" width="460" height="300" rx="8" fill="#fff8f0" stroke="#666666" stroke-width="1.5" stroke-dasharray="6 4" />
<text x="560" y="82" text-anchor="middle" font-size="12" fill="#444444">Work memory (RAM): rebuilt at startup unless retained</text>
<rect x="350" y="100" width="200" height="60" rx="6" fill="#fff4cc" stroke="#333333" stroke-width="1.5" />
<text x="450" y="126" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Non-Retentive Data</text>
<text x="450" y="144" text-anchor="middle" font-size="10" fill="#333333">Reset to initial values at restart</text>
<rect x="570" y="100" width="200" height="60" rx="6" fill="#fff4cc" stroke="#333333" stroke-width="1.5" />
<text x="670" y="126" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">I/O Image Tables</text>
<text x="670" y="144" text-anchor="middle" font-size="10" fill="#333333">Rebuilt every scan</text>
<rect x="350" y="200" width="420" height="60" rx="6" fill="#fde8e8" stroke="#333333" stroke-width="1.5" />
<text x="560" y="226" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Working copy of retentive variables</text>
<text x="560" y="244" text-anchor="middle" font-size="10" fill="#333333">Restored from the retentive store at startup</text>
<line x1="240" y1="300" x2="560" y2="262" stroke="#333333" stroke-width="1.8" marker-end="url(#rmarrow)" />
<text x="400" y="298" text-anchor="middle" font-size="10" fill="#333333">Restore at startup</text>
<line x1="560" y1="262" x2="560" y2="290" stroke="#333333" stroke-width="1.2" />
<line x1="560" y1="290" x2="242" y2="320" stroke="#333333" stroke-width="1.8" marker-end="url(#rmarrow)" />
<text x="430" y="325" text-anchor="middle" font-size="10" fill="#333333">Save on power fail or on trigger</text>
<text x="410" y="385" text-anchor="middle" font-size="10" fill="#444444">Generic model; implementation differs by platform.</text>
</svg>

### Events That Affect Data Retention

Data can be lost or reinitialized by several distinct events. The retention behavior should be considered for each one.

| Event | Typical Effect on Non-Retentive Data | Typical Effect on Retentive Data | Typical Effect on Persistent Data |
| --- | --- | --- | --- |
| Power off and on | Reset to initial values | Kept | Kept |
| STOP to RUN (warm start) | Reset (platform dependent) | Kept | Kept |
| Cold restart / cold reset | Reset | Often reset (platform dependent) | Kept on some platforms |
| Memory reset (for example, MRES) | Reset | Reset | Platform dependent |
| Program download (full) | Reinitialized | Often reinitialized | Kept on some platforms |
| Online edit / partial download | Usually kept | Usually kept | Kept |
| Battery failure during power off | Reset (already volatile) | Possibly lost | Depends on storage technology |
| Firmware update | Reset | Platform dependent | Platform dependent |
| Factory reset | Reset | Reset | Reset |

This table is generic. Whether a given event preserves a given variable depends on the vendor's definition and on how the variable is declared.

### Retention Levels and Vendor Terminology

| Concept | Meaning | Common Names |
| --- | --- | --- |
| Non-retentive | Initialized at every restart | Non-retain, volatile, standard variable |
| Retentive | Survives power loss and warm restart | Retain, `VAR RETAIN`, retentive tag, latched device, keep |
| Persistent | Survives power loss and also downloads and cold resets (where supported) | `VAR PERSISTENT`, persistent memory, non-volatile data |
| Initial value | Value assigned at declaration, applied when the variable is initialized | Start value, preset, default |

#### Platform Notes

The summaries below are general. Verify names, defaults, and exact behavior in the manufacturer's documentation.

| Platform | How Retention Is Defined | Notes |
| --- | --- | --- |
| IEC 61131-3 / CODESYS-based | `VAR RETAIN` and `VAR PERSISTENT` declarations; warm, cold, and origin reset behave differently | Retain survives warm reset; cold and origin resets usually reset retain variables; persistent survives more resets and often downloads, per runtime |
| Siemens S7-1200/1500 | Per-variable **Retain** checkbox in data blocks and tag tables; memory bit (M) retentive range configured in CPU properties | A limited total retentive memory size applies per CPU; retentive data blocks are kept across power cycles and warm restarts |
| Siemens S7-300/400 | Retentive ranges defined in CPU parameters for memory bits, timers, counters, and data blocks | Cold, warm, and hot restart types affect retention differently |
| Rockwell Logix 5000 | Tags retain their values through power loss and mode changes by default; initial values are applied at download or per program/tag settings | Behavior depends on controller family and non-volatile memory strategy; the program can reset values in first-scan or prescan logic |
| Rockwell SLC 500 / MicroLogix | Data table files retain values with a battery or memory module; some files can be configured as non-retentive | A power-up behavior setting decides whether the program enters RUN |
| Mitsubishi MELSEC | **Latch ranges** define which devices (for example, certain `M`, `D`, `T`, `C` ranges) are retentive; other ranges are cleared | Latch ranges are set in PLC parameters |
| Omron CJ/CP/NJ/NX | A setting decides whether the I/O memory is retained at power-up; some areas (for example, the Holding Relay area and certain DM words) are retentive; NJ/NX use `Retain` attributes on variables | Battery backs RAM and the clock; low-battery flags are provided |
| Modicon (Schneider) | `%MW` and `%M` ranges may be configured as retentive or via backup variables in specific controllers | Verify per controller family |

### Retentive Memory in Detail

#### Storage Technologies

| Technology | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| Battery-backed RAM | A battery or supercapacitor keeps the RAM powered during an outage | Fast, no write-cycle limit | Battery has finite life; data lost if the battery fails; maintenance required |
| NVRAM / FRAM / MRAM | Memory cells retain data without power | High endurance, no battery | Capacity and cost trade-offs |
| Flash or EEPROM with save-on-power-fail | CPU writes data to flash when it detects power loss, using hold-up energy | No battery needed | Finite write endurance; relies on sufficient hold-up time to complete the write |
| Flash with on-demand save | Data is saved at defined events or by program command | Controllable wear | Changes after the last save are lost at power loss |
| Memory card or USB | Removable storage, often for recipes and logs | Large capacity, portable | Slower, not for fast-changing retained variables |

#### Power-Fail Save Timing

For save-on-power-fail designs, the retained data must be written within the energy available after the supply voltage starts to fall. The requirement is:

$$T_{detect} + T_{save} < T_{hold}$$

where $T_{detect}$ is the time until the CPU is notified of the power failure, $T_{save}$ is the time needed to write the retained data, and $T_{hold}$ is the supply hold-up time. Because $T_{save}$ grows with the amount of retained data, CPUs usually specify a maximum retentive memory size [Inference: the relationship is typically close to proportional, but depends on the memory technology and firmware].

For a capacitor $C$ discharging from $V_1$ to the minimum operating voltage $V_2$ under a constant power load $P$, the approximate hold-up time is:

$$T_{hold} \approx \frac{C\,(V_1^2 - V_2^2)}{2P}$$

#### Write Endurance

Flash-based retention supports only a finite number of write cycles per location. For endurance $E$ cycles and an average write rate $r$ writes per second, the lifetime is:

$$L = \frac{E}{r}\ \text{seconds}$$

**Example**

For $E = 100{,}000$ cycles and one write per second:

$$L = \frac{100{,}000}{1} = 100{,}000\,\text{s} \approx 27.8\,\text{hours}$$

For one write per hour with the same endurance:

$$L = 100{,}000\ \text{hours} \approx 11.4\ \text{years}$$

These figures are order-of-magnitude illustrations. Actual endurance, wear leveling, and write behavior differ by product. The design rule is to avoid continuous writes to flash-backed storage: save on events (operator change, end of batch, shutdown) rather than every scan.

#### Battery Management

- Monitor the battery status bit or diagnostic and alarm well before exhaustion.
- Replace the battery on the manufacturer's schedule, following the documented procedure (some CPUs require power to remain applied during replacement to avoid losing data).
- Keep a current project and data backup so retained values and the program can be restored.
- A depleted battery may cause retentive data loss at the next outage and, on some platforms, a startup fault.

### Non-Retentive Memory in Detail

Non-retentive variables are placed in volatile work memory and take their declared **initial value** (or zero if none is declared) at each restart that resets them. Benefits:

- **Safe defaults:** actuator commands, run requests, and sequence steps return to an idle state after a restart.
- **No wear:** RAM has no write-cycle limit, so rapidly changing values are appropriate.
- **No stale state:** temporary and intermediate values cannot carry incorrect information across a restart.
- **Smaller retentive footprint:** keeping retention small reduces the save time and the memory used.

Typical non-retentive data:

- Output command bits and run requests
- Sequence step numbers and state-machine variables (unless resumption is explicitly designed)
- Intermediate calculation results
- Communication handshake bits and diagnostic flags
- First-scan and edge-detection memory bits (platform dependent)
- Operator interface scratch values

### Choosing What to Retain

| Data Type | Recommended | Reasoning |
| --- | --- | --- |
| Recipes, setpoints, tuning parameters | Retentive | Must not revert to defaults after an outage |
| Production counters, totalizers, run-hour meters | Retentive | Business records; must persist |
| Calibration and scaling constants | Persistent (if available) | Must survive downloads and resets |
| Operating mode selections (for example, last selected product) | Retentive, with validation | Convenience; check validity at startup |
| Machine sequence step | Usually non-retentive | Resuming mid-sequence can be unsafe or impossible |
| Output commands, run and start requests | Non-retentive | Avoid automatic restart of actuators |
| Alarm and fault latches | Depends | Retain if the operator must see the cause after restart |
| Process timers (for example, curing time) | Depends | Elapsed time during an outage may invalidate the step |
| Communication status and diagnostic flags | Non-retentive | Must reflect current conditions |
| Edge-detection (one-shot) memory | Non-retentive | A stale state could cause a false edge at startup |

#### Design Rule of Thumb

Retain **information** (what was configured or accumulated) rather than **commands** (what the machine was told to do). A restart should reconstruct commands from the current state of the machine and the operator's decisions, not replay them from memory.

### Retention of Timers, Counters, and Sequencers

Timers and counters have accumulated values that may or may not survive a restart, depending on the platform and on how they are declared.

| Element | Typical Behavior | Considerations |
| --- | --- | --- |
| On-delay timer (TON) | Elapsed time usually resets at restart unless the platform provides retentive timers | A retained elapsed value without the running condition can complete instantly or never |
| Retentive timer (RTO, TONR) | Accumulates time across enable losses; retention across power loss is platform dependent | Needs an explicit reset input |
| Up/down counters (CTU, CTD) | Accumulated value retained only if the counter is in a retentive area or declared retain | Reset logic must be explicit |
| Sequencers and state machines | Step variable retention is a design decision | Retained step plus lost conditions can lead to an unsafe resume |
| Totalizers | Usually retentive | Use a validated, write-limited method |

**Example (retentive counter with a reset)**

```iecst
VAR RETAIN
    Parts_Total : UDINT;            (* production total, kept through power loss *)
END_VAR
VAR
    Part_Detected : BOOL;           (* input, non-retentive *)
    Part_Edge     : R_TRIG;         (* edge detector, non-retentive *)
END_VAR

Part_Edge(CLK := Part_Detected);
IF Part_Edge.Q THEN
    Parts_Total := Parts_Total + 1;
END_IF;

IF Reset_Total_Cmd THEN             (* operator-authorized reset only *)
    Parts_Total := 0;
END_IF;
```

Declaring `Part_Edge` non-retentive avoids a false edge at startup from stale edge memory.

### Declaring Retentive and Non-Retentive Variables

#### IEC 61131-3 Structured Text

```iecst
VAR
    Motor_Run_Cmd   : BOOL;                 (* non-retentive: reset at restart *)
    Sequence_Step   : INT := 0;             (* non-retentive: returns to step 0 *)
    Temp_Scaled     : REAL;                 (* non-retentive: recalculated each scan *)
END_VAR

VAR RETAIN
    Recipe_Temp_SP  : REAL := 75.0;         (* retentive: survives power loss *)
    Recipe_Time_SP  : TIME := T#30m;
    Batch_Count     : UDINT;
END_VAR

VAR PERSISTENT
    Cal_Offset      : REAL;                 (* persistent: platform dependent survival of download/cold reset *)
    Cal_Gain        : REAL := 1.0;
END_VAR
```

The initial value (for example, `:= 75.0`) is applied when the variable is initialized: at first download, and at resets that clear retentive data. After that, a retentive variable keeps whatever value the program or operator last wrote. Exact semantics of `VAR RETAIN` and `VAR PERSISTENT` under each reset type depend on the runtime.

#### Siemens-Style Retain Checkbox

In Siemens TIA Portal, each variable in a global data block has a **Retain** attribute, and the memory bit area has a configurable retentive range. A variable with the Retain attribute keeps its value across power cycles and warm restarts, while one without it returns to its **start value** [verify behavior for optimized versus non-optimized blocks and for each CPU family].

#### Mitsubishi-Style Latch Ranges

In MELSEC, the parameter settings assign a **latch range** to device types. Devices inside the latch range keep values through power loss and STOP/RUN changes, and devices outside it are cleared. A common practice is to place recipe and counter data registers (for example, a block of `D` devices) inside the latch range and keep working bits outside it.

#### Rockwell-Style Tags

In Logix 5000 controllers, tag values generally persist through power cycles and mode changes because the controller keeps its data in non-volatile memory. A tag's value returns to its **initial/default value** when the program is downloaded, or when the program resets it. To make a tag behave as non-retentive, the program typically initializes it in a first-scan or prescan routine.

**Example (initializing selected tags at startup)**

```iecst
IF First_Scan THEN
    Motor_Run_Cmd := FALSE;          (* force non-retentive behavior for a command tag *)
    Sequence_Step := 0;
    Start_Request := FALSE;
END_IF;
```

The same technique works on any platform where variables are retained by default and selected values must restart cleanly.

### Startup Behavior and Retained Data

At startup the CPU restores retentive data and initializes non-retentive data according to the **restart type**.

| Restart Type | Typical Effect |
| --- | --- |
| Warm start | Retentive data kept; non-retentive data reset |
| Cold start | Non-retentive data reset; retentive data typically reset to initial values (platform dependent) |
| Hot start (where supported) | All data kept; execution resumes after a very short interruption |

The definitions of these terms vary between vendors, so read the documentation for the specific CPU.

```mermaid
flowchart TD
    A["Power applied or restart requested"] --> B{"Restart type"}
    B -- "Warm start" --> C["Restore retentive data from backup store"]
    B -- "Cold start" --> D["Reset retentive and non-retentive data to initial values"]
    C --> E["Reset non-retentive data to initial values"]
    E --> F{"Retained data valid?"}
    D --> G["Run startup logic"]
    F -- "Yes" --> G
    F -- "No, checksum or battery fault" --> H["Load defaults, raise retention alarm"]
    H --> G
    G --> I["Begin cyclic scan"]
```

### Validating Retained Data

Retained data can be lost or corrupted by battery failure, memory faults, or an interrupted write during an outage. Critical values should be verified at startup.

**Example (value, complement, and range check)**

```iecst
VAR RETAIN
    Setpoint      : INT := 500;
    Setpoint_Inv  : INT := -501;           (* stores NOT Setpoint; NOT 500 = -501 for INT *)
END_VAR
VAR
    Retention_Alarm : BOOL;
END_VAR

IF First_Scan THEN
    IF Setpoint_Inv <> NOT Setpoint OR Setpoint < 0 OR Setpoint > 1000 THEN
        Setpoint        := 500;            (* default *)
        Setpoint_Inv    := NOT Setpoint;
        Retention_Alarm := TRUE;
    END_IF;
END_IF;
```

When the operator changes the setpoint, both `Setpoint` and `Setpoint_Inv` must be updated in the same scan. On platforms that provide a retention-lost status bit, check that as well.

**Example (checksum over a recipe block)**

```iecst
VAR RETAIN
    Recipe      : ARRAY[0..9] OF INT;
    Recipe_CRC  : UINT;
END_VAR

FUNCTION Calc_Checksum : UINT
VAR_INPUT  Data : ARRAY[0..9] OF INT; END_VAR
VAR        i : INT; sum : UDINT; END_VAR
    sum := 0;
    FOR i := 0 TO 9 DO
        sum := sum + INT_TO_UDINT(Data[i] AND 16#7FFF) * UDINT#(i + 1);   (* position-weighted sum *)
    END_FOR;
    Calc_Checksum := UDINT_TO_UINT(sum AND 16#FFFF);
END_FUNCTION

IF First_Scan THEN
    IF Calc_Checksum(Recipe) <> Recipe_CRC THEN
        Load_Default_Recipe := TRUE;
        Retention_Alarm     := TRUE;
    END_IF;
END_IF;
```

A position-weighted sum is a simple integrity check and is not a substitute for a standard CRC where stronger error detection is needed. Syntax for array parameters and type conversions varies by platform.

### Controlled Saving of Data

For flash-backed or card-backed storage, the program should save data deliberately rather than continuously.

**Example (save on change with a minimum interval)**

```iecst
VAR
    Last_Saved_SP   : REAL;
    Save_Timer      : TON;
    Save_Request    : BOOL;
END_VAR

(* Detect a changed setpoint, then wait for the value to settle before saving *)
IF Setpoint_Active <> Last_Saved_SP THEN
    Save_Timer(IN := TRUE, PT := T#5s);       (* debounce operator typing *)
    IF Save_Timer.Q THEN
        Save_Request  := TRUE;                 (* trigger the platform's save function *)
        Last_Saved_SP := Setpoint_Active;
        Save_Timer(IN := FALSE);
    END_IF;
ELSE
    Save_Timer(IN := FALSE);
END_IF;
```

The `Save_Request` bit would trigger the platform's save-to-non-volatile function (names and mechanisms vary). A settling delay prevents a write on every keystroke or every analog fluctuation.

### Worked Example: Memory Map for a Filling Machine

**Scenario.** A bottle-filling machine has a recipe (fill volume, cap torque, speed), a production counter, a calibration offset for a load cell, a sequence state machine, and output commands for valves and the conveyor. After a power failure, the machine must retain the recipe, counters, and calibration, but it must return to idle and require an operator restart.

| Data Item | Declaration | Reason |
| --- | --- | --- |
| `Recipe_Fill_Volume_ml` | Retentive | Must survive outages |
| `Recipe_Speed` | Retentive | Must survive outages |
| `Production_Count` | Retentive, saved at event or end of batch | Business record; limits flash wear |
| `Loadcell_Offset` | Persistent | Calibration must survive downloads |
| `Sequence_Step` | Non-retentive | Always restart at idle step 0 |
| `Conveyor_Run_Cmd`, `Fill_Valve_Cmd` | Non-retentive | Avoid unexpected restart of actuators |
| `Batch_In_Progress` | Retentive | Allows detection of an interrupted batch |
| `Restart_Ack_Required` | Set in first-scan logic | Forces deliberate operator action |
| `Edge_Memory_Bits` | Non-retentive | Prevent false edges at startup |
| `Comms_OK` flags | Non-retentive | Must reflect current conditions |

**Startup logic**

```iecst
IF First_Scan THEN
    (* Non-retentive items are already reset; enforce explicit safe states anyway *)
    Conveyor_Run_Cmd := FALSE;
    Fill_Valve_Cmd   := FALSE;
    Sequence_Step    := 0;

    (* Retained data validation *)
    IF NOT Recipe_Valid THEN
        Load_Default_Recipe := TRUE;
        Retention_Alarm     := TRUE;
    END_IF;

    (* Interrupted batch detection *)
    IF Batch_In_Progress THEN
        Interrupted_Batch_Alarm := TRUE;
    END_IF;

    Restart_Ack_Required := TRUE;
    First_Scan := FALSE;
END_IF;
```

**Output (expected behavior at test)**

| Test | Expected Result |
| --- | --- |
| Change the recipe, cycle power | Recipe values restored |
| Cycle power mid-fill | Counter retained, sequence at step 0, valves and conveyor OFF, interrupted-batch alarm raised |
| Download a modified program | Loadcell offset retained (if persistent is supported); retentive recipe handling follows platform rules, so confirm and re-enter if reset |
| Remove or exhaust the battery, restore power | Checksum failure detected, defaults loaded, retention alarm raised |
| Operator acknowledges restart | Automatic operation can resume |

The behavior of each test must be confirmed on the actual platform and recorded in the commissioning documentation.

### Python Simulation of Retention Behavior

The following script models how different events treat retentive and non-retentive variables.

```python
# Simplified model of retention behavior across events

class Plc:
    def __init__(self):
        self.initial = {"recipe_sp": 75.0, "count": 0, "step": 0, "run_cmd": False}
        self.retentive = {"recipe_sp", "count"}          # names kept across warm restart
        self.persistent = {"recipe_sp"}                  # names kept across download
        self.data = dict(self.initial)

    def power_cycle(self):
        # Warm-start model: retentive kept, non-retentive reset to initial value
        for name, init in self.initial.items():
            if name not in self.retentive:
                self.data[name] = init

    def cold_reset(self):
        # Cold-reset model: persistent kept, everything else reset
        for name, init in self.initial.items():
            if name not in self.persistent:
                self.data[name] = init

    def download(self):
        # Download model: same as cold reset in this simplified version
        self.cold_reset()

plc = Plc()
plc.data.update({"recipe_sp": 82.5, "count": 1200, "step": 40, "run_cmd": True})
print("Before      :", plc.data)

plc.power_cycle()
print("Power cycle :", plc.data)

plc.data.update({"step": 40, "run_cmd": True})
plc.cold_reset()
print("Cold reset  :", plc.data)
```

**Output**

```plaintext
Before      : {'recipe_sp': 82.5, 'count': 1200, 'step': 40, 'run_cmd': True}
Power cycle : {'recipe_sp': 82.5, 'count': 1200, 'step': 0, 'run_cmd': False}
Cold reset  : {'recipe_sp': 82.5, 'count': 0, 'step': 0, 'run_cmd': False}
```

After the power cycle, the retentive recipe and counter survive, while the sequence step and the run command return to their safe initial values. After the cold reset, only the persistent recipe setpoint survives. Real platforms have more reset types and more nuance.

### Retention Capacity and Configuration

- CPUs limit the amount of retentive memory. Exceeding it generates a configuration error or silently marks variables as non-retentive, depending on the platform.
- Retentive regions are often defined by address range (for example, a memory byte range or a data register range). Moving a variable outside the range changes its behavior.
- On some platforms, retain attributes on data blocks, UDTs, or structures affect all members, and mixing retentive and non-retentive members in one structure is restricted or has special handling.
- Changing retention settings often requires a full download or a restart, and it may reinitialize existing retained values.

**Retention budget estimate**

For a retained data set of $N_{var}$ variables with average size $s$ bytes each, the total is:

$$S_{ret} = \sum_{k=1}^{N_{var}} s_k \approx N_{var} \cdot \bar{s}$$

**Example**

A recipe with 40 `REAL` values (4 bytes each), 100 `DINT` counters (4 bytes each), and 20 `INT` setpoints (2 bytes each):

$$S_{ret} = 40(4) + 100(4) + 20(2) = 160 + 400 + 40 = 600\ \text{bytes}$$

This should be compared against the CPU's retentive memory limit, with growth margin.

### Interaction with Other Features

| Feature | Retention Consideration |
| --- | --- |
| **Program download** | May reset retentive data, keep persistent data, or offer an option to preserve values; check before downloading to a production machine |
| **Online edit** | Usually preserves values of existing variables; new variables take initial values |
| **Forcing** | Forces may persist across power cycles on some platforms, which is a separate state from variable retention |
| **Memory reset / factory reset** | Clears retentive and sometimes persistent data; take a backup first |
| **Backup and restore** | Some tools back up retained values with the project, others only the program; confirm that recipe data is included |
| **Data logging** | Logs belong on memory cards, historians, or databases, not in retained variables |
| **HMI and SCADA** | HMI-written setpoints must be written to retentive controller variables if they must survive an outage; HMI-local storage is separate |
| **Redundant controllers** | Retained data synchronization between primary and standby is a platform-specific feature |
| **Real-time clock** | Backup battery or supercapacitor is separate from data retention; check clock validity after long outages |

### Safety and Reliability Considerations

- **Never retain commands that move equipment.** A retained run command or start request can cause unexpected motion after power returns.
- **Retention is not a restart interlock.** A restart that requires operator acknowledgment should be built into the logic, with hardwired or safety-rated functions where the risk assessment requires it.
- **Consider partial writes.** A power failure during a write can leave a value or a structure partly updated. Use validation (checksums, complementary values) for critical data.
- **Do not store safety parameters in ordinary retentive memory** unless the platform's safety documentation allows it. Safety controllers have dedicated, protected parameter handling and signatures.
- **Treat restored data as untrusted** until validated, because memory faults, battery failure, or an incorrect download can produce plausible but wrong values.
- **Control who can change retained parameters,** because they persist and affect the process after every restart.

### Common Pitfalls

1. **Assuming that "retentive" means the same on every platform.** The set of events that preserve a value differs by vendor.
2. **Retaining sequence steps and commands,** which can resume motion unsafely.
3. **Not retaining recipes and counters,** which are then lost at every outage.
4. **Writing frequently changing values to flash-backed retention,** which wears the memory out.
5. **Ignoring the battery,** discovering the problem only when data is lost.
6. **Forgetting that a download can reinitialize retained values,** wiping recipes on a production machine.
7. **Retaining edge-detection bits,** causing false one-shot triggers at startup.
8. **Assuming timers keep running across an outage.** Retained elapsed time does not include the outage duration.
9. **Exceeding the retentive memory limit** and discovering that some variables silently became non-retentive.
10. **Not validating retained data,** so corrupted values are used at startup.
11. **Mixing retentive and non-retentive members** in the same structure without checking platform rules.
12. **Relying on HMI-local storage** for values that the controller needs after a restart.
13. **Leaving test values or forces** persisting across restarts.

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Recipe or counter values reset after power cycle | Variable not declared retentive, outside the retentive range, depleted battery, or save did not complete | Check the retain attribute or latch range, the battery status, and the power-fail save behavior |
| Values reset after program download | Download reinitializes retained data | Use the platform's option to preserve values, or restore from a backup after the download |
| Machine resumes motion unexpectedly after power return | Retained command or sequence step | Make commands and steps non-retentive and require an operator restart |
| False count or false trigger at startup | Retained edge-detection memory or a stale input state | Use non-retentive edge bits and ignore inputs until the first scan completes |
| Retentive data corrupted at random | Failing battery, memory fault, or interrupted write | Replace the battery, add checksum validation, review power quality and hold-up time |
| Configuration error about retentive memory size | Retained data exceeds the CPU limit | Reduce retained variables, move data to a memory card or an external system, or use a larger CPU |
| Retained values differ between the controller and an offline project | Online changes to values not synchronized | Upload and compare, and keep the offline project current |
| Retain setting has no effect | Memory area outside the configured retentive range, or the platform ignores the flag for that block type | Check the block type, optimization setting, and CPU parameters |
| Flash storage reports wear or write errors | Continuous writes to retentive flash | Reduce the write frequency and save on events only |
| Timer values wrong after restart | Timer elapsed value retained or reset in a way the logic did not expect | Reset timers explicitly in startup logic, or design for the platform's behavior |

### Design Guidelines and Best Practices

1. **Decide retention deliberately for each variable,** and record the decision in a retention map.
2. **Retain data, not commands.** Keep recipes, setpoints, counters, and calibration. Reset commands, steps, and handshakes.
3. **Use persistent storage for calibration and identity data** where the platform provides it.
4. **Declare variables with explicit initial values** so a reset has a defined result.
5. **Initialize critical non-retentive variables in first-scan logic** as a second layer of protection, especially on platforms where tags retain values by default.
6. **Validate retained data at startup** with range checks, complementary values, or checksums.
7. **Save deliberately.** Use event-driven saves with settling delays for flash-backed storage, and avoid per-scan writes.
8. **Monitor the battery and retention-lost status,** and alarm before failure.
9. **Keep the retentive footprint small** to reduce save time and stay inside the CPU limit.
10. **Check the download behavior** before updating a production controller, and back up retained values first.
11. **Group retained data together** in dedicated data blocks or address ranges, so the retention configuration is simple and auditable.
12. **Write HMI setpoints to retentive controller variables** when they must survive an outage.
13. **Test retention** by cycling power, switching STOP/RUN, performing cold restarts, and downloading, and record the results.
14. **Do not treat retention as a safety function.** Restart interlocks, emergency stop, and prevention of unexpected start-up require hardwired safety circuits or certified safety controllers designed to the applicable functional safety standards.
15. **Re-verify after firmware updates and platform migrations,** since retention behavior can change.

**Conclusion**

Retentive and non-retentive memory determine what a PLC remembers and what it forgets when power is lost, when the mode changes, and when the program is restarted or downloaded. Retentive data (recipes, setpoints, counters, calibration) is preserved by battery-backed RAM, non-volatile memory, or a save-on-power-fail mechanism, while non-retentive data (commands, sequence steps, handshakes, temporary values) returns to known initial values so that a restart begins from a safe, predictable state. Sound designs retain information rather than commands, use persistent storage for data that must survive downloads, validate retained data at startup, limit writes to flash-backed memory, monitor batteries and retention status, and test every restart scenario on the real machine. Because retention terminology, memory technologies, reset behavior, capacity limits, and download handling differ between manufacturers, CPU families, and firmware versions, each project should verify its retention behavior against the product documentation and confirm it by testing, and safety-related restart behavior must be implemented with certified safety systems.

**Related Topics**

- Startup, shutdown, and power loss behavior
- Cold, warm, and hot restart types and startup organization blocks
- Run, Stop, and Program modes and mode transitions
- Battery backup, supercapacitors, and non-volatile memory technologies
- Flash write endurance and controlled data saving
- Recipe management and data logging with memory cards
- Retentive timers and counters (RTO, TONR, CTU, CTD)
- Program download, online edit, and backup/restore procedures
- Data validation techniques: checksums, CRC, and complementary values
- Real-time clock backup and time synchronization
- Redundant controller data synchronization
- Functional safety controllers and protected safety parameters