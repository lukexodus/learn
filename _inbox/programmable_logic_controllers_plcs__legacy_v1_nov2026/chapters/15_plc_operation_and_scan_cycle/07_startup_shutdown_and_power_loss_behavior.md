## Startup, Shutdown, and Power Loss Behavior


### Overview

A PLC does not simply "turn on" and begin scanning. Between the moment power is applied and the first production scan, the controller performs a defined **startup sequence**: hardware initialization, self-tests, memory validation, configuration checks, restoration of retained data, and a decision about which operating mode to enter. In the opposite direction, a **shutdown** can be orderly (a commanded transition to STOP, or a controlled power-down) or abrupt (a **power loss**, brownout, or fault). During each of these events the controller, its I/O modules, and the machine it controls must reach and remain in a predictable, safe condition.

This reference covers the startup sequence, restart types (cold, warm, hot), initialization logic, retentive memory and battery or non-volatile backup, power supply hold-up behavior, brownout and power-fail handling, output states during transitions, orderly shutdown design, restart-after-power-loss strategy, platform-specific behavior, and test and troubleshooting practice. Terminology, defaults, memory technologies, and timing differ by manufacturer, CPU family, and firmware, so confirm all details against the vendor documentation.

**Key Points**

- Startup runs through self-test, memory and program validation, retained-data restoration, and an initialization phase before cyclic execution begins.
- **Cold**, **warm**, and **hot** restarts differ in which data is reset or retained, but the definitions vary between vendors. The same word can mean different things on different platforms.
- **Retentive data** survives power loss through battery-backed RAM, non-volatile memory, or a save-on-power-fail mechanism. Non-retentive data is reinitialized at restart.
- During power loss, the power supply's **hold-up time** determines how long the CPU can keep running or save data after the input power disappears. This time is finite, typically in the millisecond range for mains-powered supplies, and varies by product [Inference: values depend on the supply and load].
- Output modules apply a configured behavior at power-down, STOP, and fault: typically OFF, with hold-last-state or substitute values available on some products.
- An automatic return to RUN after a power failure can restart machinery without warning. Restart strategy must come from the machine risk assessment and must be backed by restart interlocks, not only by controller settings.
- Power-loss and restart behavior is a function of the whole system (controller, I/O, network, drives, field devices, and process), not only the CPU.
- Controller restart settings and power-fail handling are not safety functions. Emergency stopping and prevention of unexpected start-up require hardwired safety circuits or certified safety controllers.

### Scope: The Three Phases

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 300" width="820" height="300" font-family="Arial, Helvetica, sans-serif">
<title>Power Cycle Timeline of a PLC (svg_diagram)</title>
<rect x="0" y="0" width="820" height="300" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Power Cycle Timeline of a PLC (svg_diagram)</text>
<rect x="30" y="90" width="130" height="70" rx="6" fill="#e8f0fe" stroke="#333333" stroke-width="1.5" />
<text x="95" y="120" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Power-up</text>
<text x="95" y="140" text-anchor="middle" font-size="10" fill="#333333">Supply ramps, reset released</text>
<rect x="170" y="90" width="130" height="70" rx="6" fill="#fff4cc" stroke="#333333" stroke-width="1.5" />
<text x="235" y="120" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Self-test</text>
<text x="235" y="140" text-anchor="middle" font-size="10" fill="#333333">Memory, program, config</text>
<rect x="310" y="90" width="130" height="70" rx="6" fill="#fff4cc" stroke="#333333" stroke-width="1.5" />
<text x="375" y="120" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Startup</text>
<text x="375" y="140" text-anchor="middle" font-size="10" fill="#333333">Restore data, init logic</text>
<rect x="450" y="90" width="130" height="70" rx="6" fill="#e6f4ea" stroke="#333333" stroke-width="1.5" />
<text x="515" y="120" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Cyclic RUN</text>
<text x="515" y="140" text-anchor="middle" font-size="10" fill="#333333">Scan cycle active</text>
<rect x="590" y="90" width="100" height="70" rx="6" fill="#fde8e8" stroke="#333333" stroke-width="1.5" />
<text x="640" y="120" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Power-fail</text>
<text x="640" y="140" text-anchor="middle" font-size="10" fill="#333333">Detect, save</text>
<rect x="700" y="90" width="95" height="70" rx="6" fill="#fde8e8" stroke="#333333" stroke-width="1.5" />
<text x="747" y="120" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">Off</text>
<text x="747" y="140" text-anchor="middle" font-size="10" fill="#333333">Outputs safe</text>
<line x1="160" y1="125" x2="168" y2="125" stroke="#333333" stroke-width="1.8" marker-end="url(#pcarrow)" />
<line x1="300" y1="125" x2="308" y2="125" stroke="#333333" stroke-width="1.8" marker-end="url(#pcarrow)" />
<line x1="440" y1="125" x2="448" y2="125" stroke="#333333" stroke-width="1.8" marker-end="url(#pcarrow)" />
<line x1="580" y1="125" x2="588" y2="125" stroke="#333333" stroke-width="1.8" marker-end="url(#pcarrow)" />
<line x1="690" y1="125" x2="698" y2="125" stroke="#333333" stroke-width="1.8" marker-end="url(#pcarrow)" />
<text x="410" y="215" text-anchor="middle" font-size="12" fill="#111111">Startup phase: left to right until RUN. Shutdown phase: power-fail detection, data save, outputs to safe state.</text>
<text x="410" y="240" text-anchor="middle" font-size="10" fill="#444444">Generic model; names, steps, and durations vary by platform.</text>
</svg>

### Startup Sequence

#### Generic Steps

1. **Power-up and reset release.** The supply voltages rise. A supervisory circuit holds the CPU in reset until the voltages are stable, then releases it.
2. **Hardware initialization and self-test.** The CPU checks its RAM, ROM or flash, clock, and internal peripherals.
3. **Memory and program validation.** The CPU verifies the integrity of the stored program and configuration (checksums or equivalent) and checks whether a valid program is present.
4. **Hardware configuration check.** The CPU compares the configured modules with the installed ones. A mismatch may prevent startup or generate a diagnostic and let the CPU continue, depending on the configuration.
5. **Retained data restoration.** Retentive data is restored from battery-backed RAM or non-volatile storage, and non-retentive data is set to its initial values, according to the restart type.
6. **Mode decision.** The CPU enters STOP, RUN, or another mode according to the power-up configuration, the mode selector position, and any fault found.
7. **Startup execution.** If the CPU is going to RUN, it executes the startup logic (startup organization blocks, first-scan routines, or initialization tasks) once.
8. **I/O initialization.** Input images are updated, and output images and modules are initialized.
9. **Start of cyclic execution.** The scan cycle begins.

```mermaid
flowchart TD
    A["Power applied"] --> B["Supervisor holds CPU in reset until voltage stable"]
    B --> C["Hardware self-test"]
    C --> D{"Self-test passed?"}
    D -- No --> E["Hardware fault state, outputs to fault behavior"]
    D -- Yes --> F["Validate program and configuration"]
    F --> G{"Valid program and matching configuration?"}
    G -- No --> H["STOP mode, diagnostic entry"]
    G -- Yes --> I["Restore retentive data, initialize non-retentive data"]
    I --> J{"Power-up mode setting"}
    J -- "Start in STOP" --> H
    J -- "Start in RUN or last mode was RUN" --> K["Execute startup logic once"]
    K --> L["Update input image, initialize outputs"]
    L --> M["Begin cyclic scan in RUN"]
```

#### Startup Time

The total time from power application to the first production scan is:

$$T_{boot} = T_{supply} + T_{selftest} + T_{load} + T_{config} + T_{init}$$

where $T_{supply}$ is the supply stabilization time, $T_{selftest}$ the self-test time, $T_{load}$ the time to load the program from non-volatile memory into work memory, $T_{config}$ the time to establish communications with I/O modules and remote devices, and $T_{init}$ the time for the startup logic. Typical values range from under a second for small controllers to tens of seconds for large controllers with many remote devices [Inference: depends heavily on the product and system size].

During $T_{boot}$ the controller is not controlling the machine. Output modules hold their power-up state (normally OFF) until the CPU commands them. Field devices and the process must tolerate this interval.

**Example**

For a system where $T_{supply} = 0.5\,\text{s}$, $T_{selftest} = 1.0\,\text{s}$, $T_{load} = 2.0\,\text{s}$, $T_{config} = 8.0\,\text{s}$ (waiting for distributed I/O connections), and $T_{init} = 0.1\,\text{s}$:

$$T_{boot} = 0.5 + 1.0 + 2.0 + 8.0 + 0.1 = 11.6\,\text{s}$$

#### Distributed I/O and Network Startup

On systems with remote I/O, drives, and other networked devices, the CPU may reach RUN before every remote device is ready. The program should not assume that all I/O is valid on the first scan.

- Many platforms expose **connection status** or **module status** bits for each remote device. Logic should wait for valid status before enabling dependent functions.
- Remote device startup times vary, and drives or analog modules may take longer than the CPU.
- Some platforms offer a startup option that holds the CPU in STARTUP until all configured devices are present, with a configurable timeout. Others let the CPU proceed and report missing devices.

**Example (waiting for I/O readiness)**

```iecst
(* Do not release the sequence until all critical remote devices report healthy *)
IO_Ready := Remote_Rack1_OK AND Remote_Rack2_OK AND Drive1_Comm_OK;

IF NOT IO_Ready THEN
    Sequence_Enable := FALSE;
    Startup_Timer(IN := TRUE, PT := T#30s);
    Startup_Fault := Startup_Timer.Q;      (* alarm if devices do not appear in time *)
ELSE
    Startup_Timer(IN := FALSE);
    Startup_Fault := FALSE;
END_IF;
```

### Power-Up Mode Configuration

The CPU decides which mode to enter after startup from its configuration:

| Power-Up Option | Behavior | Considerations |
| --- | --- | --- |
| Remain in STOP | CPU waits for a manual or remote RUN command | Most conservative; needs intervention after every power cycle |
| Return to last mode | CPU resumes the mode that was active before power loss | Convenient; may restart the process automatically |
| Always enter RUN | CPU enters RUN if a valid program is present | Automatic restart; requires machine-level restart safeguards |
| Selector-determined | Physical selector position decides | Common on CPUs with a key switch |

A fault detected at startup (invalid program, hardware error, configuration mismatch) overrides these options and holds the CPU in STOP or a fault state.

### Restart Types

#### Definitions

| Restart Type | Typical Effect on Data | Typical Program Behavior |
| --- | --- | --- |
| **Cold start** | Non-retentive and often retentive data reset to initial values; may include clearing the work memory | Full initialization; program begins from its initial state |
| **Warm start** | Retentive data preserved; non-retentive data reset | Startup logic runs; cyclic program starts fresh without resuming an interrupted scan |
| **Hot start** (where supported) | All data preserved; execution continues from the interruption point | Only for very brief interruptions; limited to certain CPUs |

**The meaning of these terms differs between vendors.** In some ecosystems "cold start" means resetting all variables to initial values with the program intact, while elsewhere it means erasing program memory and reloading it. Rockwell and Siemens, for example, describe startup and restart behavior with different terminology and different effects on retained data. Always read the manufacturer's definition for the specific CPU.

#### Effect on Program Elements

| Element | Cold Start | Warm Start | Hot Start |
| --- | --- | --- | --- |
| Retentive variables | Reset (typical) | Kept | Kept |
| Non-retentive variables | Reset | Reset | Kept |
| Timers and counters | Reset unless retentive | Reset unless retentive | Kept |
| Output image | Cleared | Cleared or initialized | Resumed |
| Sequence step variables | Initial value | Initial value unless retentive | Kept |
| Startup logic executes | Yes | Yes | Often no |

The table is generic. Exact behavior depends on how each variable is declared (retentive or non-retentive) and on the platform.

#### Platform Notes

- **Siemens S7-300/400:** distinguishes cold restart, warm restart, and (on certain CPUs) hot restart, each with a dedicated startup organization block (for example, OB102 for cold restart and OB100 for warm restart on S7-300/400 families). Which type occurs depends on the CPU and on how the mode was entered.
- **Siemens S7-1200/1500:** use a warm restart in which non-retentive memory is reset and retentive memory is kept, with startup organization blocks executing once before cyclic OBs begin. Functions such as restoring factory settings are separate from restart.
- **Rockwell Logix 5000:** on power-up the controller follows the configured behavior in controller properties (for example, whether it enters RUN or stays in PROGRAM and whether it reports a major fault on power-up). Tags marked or configured to retain values keep them, and the program can use first-scan and prescan logic to initialize. Verify the details for the specific controller family.
- **Rockwell SLC 500 / MicroLogix:** the processor can be configured to enter RUN or remain in PROGRAM at power-up, with a fault bit and a user fault routine available for power-up conditions.
- **Mitsubishi MELSEC:** device memory has latched (retentive) ranges and non-latched ranges; the CPU's RUN/STOP state and a power-restoration behavior depend on the series and parameters. Latched devices keep values through power loss.
- **Omron CJ/CP/NJ/NX:** startup mode can be configured (PROGRAM, MONITOR, or RUN), and specific areas (for example, the Holding Relay area and certain DM words) are retained, while others are cleared at power-up depending on a retention setting.
- **CODESYS-based runtimes:** distinguish warm reset, cold reset, and origin reset, with VAR RETAIN and VAR PERSISTENT categories controlling which data survives each.

### Retentive Memory

#### Concepts

- **Retentive (retain) data:** values preserved through power loss and, depending on configuration, through STOP and restart.
- **Persistent data:** a stronger category in some systems that survives even a program download or a cold reset. Definitions vary by platform.
- **Non-retentive data:** initialized at each restart.

#### Storage Technologies

| Technology | Mechanism | Characteristics |
| --- | --- | --- |
| Battery-backed RAM | A battery or capacitor maintains the RAM contents while main power is off | Fast and unlimited write cycles; battery has a finite life and must be monitored and replaced; data lost if the battery fails during an outage |
| Non-volatile RAM (NVRAM, FRAM, MRAM) | Memory technology that keeps data without power | High write endurance, no battery needed |
| Flash / EEPROM with save-on-power-fail | The CPU writes data to flash when it detects power loss, using energy from the hold-up capacitors | No battery; relies on enough hold-up energy to complete the write; limited write endurance for flash |
| Flash with periodic or on-demand saves | The program or CPU copies retentive data to flash at defined events | Data modified after the last save is lost at a power failure |
| Memory cards | Removable storage for programs, recipes, and data logs | Not typically used for fast retentive variables |

Some CPUs use a combination, such as a supercapacitor-backed RAM with a limited retention period, which is sufficient for short outages but not for extended storage [Inference: retention durations vary by product].

#### Write Endurance

For flash-based retention, the number of write cycles is finite. A program that writes a retentive value on every scan can wear out the memory. Designers should:

- Keep frequently changing values in volatile memory and save them only when needed (on a trigger, at shutdown, or at long intervals).
- Use the platform's recommended method for saving data, and avoid user logic that continuously writes to non-volatile storage.

An estimate of the lifetime $L$ of a memory location written at an average rate $r$ writes per second with endurance $E$ cycles:

$$L = \frac{E}{r}\ \text{seconds}$$

**Example**

For $E = 100{,}000$ write cycles and a write once per second ($r = 1$ per second):

$$L = \frac{100{,}000}{1} = 100{,}000\,\text{s} \approx 27.8\,\text{hours}$$

This is why continuous writes to flash-based retentive memory are unacceptable. Wear leveling and endurance specifications differ between products, so this estimate is only an order-of-magnitude illustration.

#### Battery Management

- Monitor the **battery status** bit or diagnostic and generate an alarm well before the battery is exhausted.
- Replace batteries on the vendor's recommended schedule (often every few years) and, where the procedure requires it, with the CPU powered so retained data is not lost. Follow the vendor's procedure exactly.
- A failed battery can cause loss of retentive data at the next power loss and, on some platforms, a fault at startup.
- Keep an up-to-date project backup so the program and configuration can be restored.

#### Designing What to Retain

| Data Type | Retain? | Reasoning |
| --- | --- | --- |
| Recipe and setpoint values | Usually yes | Must not revert to defaults after power loss |
| Production counters and totalizers | Usually yes | Business-critical records |
| Calibration constants | Yes (persistent) | Must survive downloads |
| Machine sequence step | Depends | Resuming mid-sequence may be unsafe or impossible |
| Output commands and run requests | Usually no | Avoid automatic restart of actuators |
| Fault latches | Depends | May need to persist so the operator sees the cause |
| Timers for process timing (for example, curing) | Depends | Elapsed time during an outage may invalidate the process step |
| Communication and diagnostic flags | No | Should reflect current conditions |

### Power Supply and Power-Loss Behavior

#### Power Supply Hold-Up Time

When input power disappears, the supply's internal capacitors keep its output voltage within limits for a short **hold-up time** $T_{hold}$. The CPU can detect the falling voltage and take action during this window.

The energy available from a capacitor $C$ discharging from $V_1$ to the minimum operating voltage $V_2$ is:

$$E = \tfrac{1}{2}\,C\,(V_1^2 - V_2^2)$$

and, for a constant power load $P$, the approximate hold-up time is:

$$T_{hold} \approx \frac{E}{P} = \frac{C\,(V_1^2 - V_2^2)}{2P}$$

**Example**

A supply with an effective hold-up capacitance $C = 2200\,\mu\text{F}$ on an internal bus that falls from $V_1 = 36\,\text{V}$ to $V_2 = 20\,\text{V}$, feeding a load of $P = 40\,\text{W}$:

$$T_{hold} \approx \frac{2200\times10^{-6}\,(36^2 - 20^2)}{2 \times 40} = \frac{2200\times10^{-6}\,(1296 - 400)}{80} \approx 0.0246\,\text{s}$$

This is about 25 ms. The values are illustrative, and real hold-up time depends on the supply design and on the load. Manufacturers specify it, often 10 to 20 ms or more at rated load for mains-powered units and for 24 V DC supplies [Inference: typical ranges; verify per product]. A mains outage lasting less than the hold-up time may pass unnoticed by the PLC, while a longer one causes a power-fail event.

#### Power-Fail Detection and Response

A **power-fail** (or **brownout**) detector monitors the input or an internal bus voltage. When the voltage falls below a threshold, the CPU receives an interrupt or the firmware takes a defined action:

1. The CPU is notified of an imminent power loss.
2. The CPU completes critical operations (writing retentive data to non-volatile storage, finishing a flash write, recording the event).
3. The CPU stops executing, and output modules go to their power-down state.
4. When voltage falls further, the supervisor holds the CPU in reset until the supply is restored and stable.

```mermaid
sequenceDiagram
    participant Mains as Input Power
    participant PSU as Power Supply
    participant Det as Power-Fail Detector
    participant CPU as CPU
    participant NV as Non-Volatile Memory
    participant OM as Output Modules
    Mains->>PSU: Power lost
    Note over PSU: Hold-up capacitors sustain output
    PSU->>Det: Voltage falls below threshold
    Det->>CPU: Power-fail interrupt
    CPU->>NV: Save retentive data and log event
    CPU->>OM: Stop commanding outputs
    Note over PSU: Output voltage collapses
    OM->>OM: Outputs go to power-down state (typically OFF)
    Note over CPU: Held in reset until power returns
```

The requirement for a successful save is that the time to complete the save is less than the hold-up time remaining after detection:

$$T_{detect} + T_{save} < T_{hold}$$

where $T_{detect}$ is the time from the start of the outage until the CPU is notified, and $T_{save}$ the time to write the data.

#### Brownouts and Voltage Dips

A **brownout** is a reduced voltage that does not fully disappear. The effects vary:

- A dip shorter than the hold-up time is typically ride-through, with no effect on the controller.
- A dip longer than the hold-up time can reset the CPU or cause a power-fail event.
- A **repeated** dip or a slowly falling voltage can cause repeated restarts. Some supervisor circuits include hysteresis to avoid chatter.
- Voltage dips can affect the I/O side differently than the CPU: sensors, drives, and valves have their own power supplies and thresholds, so the controller and the field devices may recover at different times and in different states.

Outputs that depend on a separate field supply (for example, 24 V DC output power) can drop out while the CPU keeps running, so the program may command outputs that physically have no power. Monitor the field supply status.

#### Power Loss Duration Categories

| Category | Duration | Typical Controller Behavior |
| --- | --- | --- |
| Micro-interruption | Shorter than the hold-up time | Ride-through; no visible effect |
| Short outage | Longer than hold-up, seconds to minutes | CPU powers down; retained data kept by battery, NVRAM, or saved flash; restart per configuration |
| Long outage | Hours to days | Same as short, plus risk of exhausted capacitor- or battery-backed memory, real-time clock reset, and process state changes in the plant |
| Repeated cycling | Multiple outages in a short time | Possible partial startups, stress on supplies, and repeated restarts of the machine |

#### Real-Time Clock Behavior

The CPU's real-time clock may be backed by a battery or supercapacitor. After a long outage the clock can reset to a default value, which disturbs time-stamped logs, scheduled actions, and any logic that depends on absolute time. Check the clock validity bit or status after startup, and resynchronize through a network time source where available.

### Output Behavior During Startup, Shutdown, and Power Loss

#### States Over Time

| Phase | Typical Output State | Notes |
| --- | --- | --- |
| Power off | Off (no energy) | Fail-safe behavior must not depend on power being present |
| Power-up, CPU in reset | Off or high impedance | Hardware holds outputs inactive until the CPU takes control |
| Startup, before first output update | Off or the configured power-up state | Some platforms can apply initial values |
| RUN | Per program | Normal operation |
| Power-fail event | Per program until the output stage loses power, then off | Brief uncontrolled interval possible |
| STOP or fault | Per configured fault behavior (OFF, hold, or substitute) | Hold only if the risk assessment allows |
| Communication loss to remote I/O | Per remote module fault mode | Connection timeout defines the delay |

#### Output Glitches

Some output modules and circuits can produce brief unintended signals during power-up or power-down, for example, transients on transistor outputs while the supply voltages ramp. Manufacturers specify these behaviors. Applications with sensitive loads should verify the specifications and, where needed, add hardware measures such as interlocks, series safety contacts, or a delayed output-enable supply.

#### Output Modules and Separate Field Power

- Output power is often supplied separately from the logic power. If field power returns before the CPU is running, the module holds outputs off until commanded.
- If field power is lost while the CPU runs, the CPU's output image may show outputs ON that are physically de-energized. After the field power returns, outputs may re-energize immediately if their commands are still active. A design should include a field-power monitoring input and logic that removes commands and requires a restart request.

### Initialization Logic

#### First-Scan and Startup Blocks

Most platforms provide a **first-scan indicator** or **startup block** that runs once after a restart. It is the correct place to establish known initial conditions.

**Example (generic first-scan initialization)**

```iecst
VAR
    First_Scan    : BOOL := TRUE;
    Restart_Latch : BOOL;                 (* persists until the operator acknowledges *)
END_VAR

IF First_Scan THEN
    (* 1. Command all actuators OFF *)
    Conveyor_Run_Cmd := FALSE;
    Pump_Run_Cmd     := FALSE;
    Valve_Open_Cmd   := FALSE;

    (* 2. Return the sequence to its idle step *)
    Sequence_Step    := 0;

    (* 3. Require operator action before automatic operation resumes *)
    Auto_Mode_Active := FALSE;
    Restart_Latch    := TRUE;             (* raise a "restart acknowledge required" message *)

    (* 4. Validate retained data *)
    IF NOT Recipe_Checksum_Valid THEN
        Load_Default_Recipe := TRUE;
    END_IF;

    First_Scan := FALSE;
END_IF;

(* Operator acknowledges after inspecting the machine *)
IF Restart_Latch AND Operator_Restart_PB THEN
    Restart_Latch := FALSE;
END_IF;
```

#### Detecting a Power-Loss Restart

The program can detect that a restart followed a power loss, as opposed to a mode change, and respond accordingly. Platforms provide status bits or startup-reason information (for example, the type of restart or an indicator that retentive memory was lost). A common user-level technique is a retentive "heartbeat" or "running" flag:

```iecst
VAR RETAIN
    Was_Running : BOOL;                   (* retained; TRUE while the machine ran normally *)
END_VAR

IF First_Scan THEN
    Unexpected_Stop := Was_Running;       (* was running when power or the CPU was lost *)
END_IF;

Was_Running := Machine_In_Auto_Cycle;     (* update each scan during operation *)
```

On a clean shutdown, the program should clear `Was_Running` before stopping. If the flag is still TRUE at the next startup, the previous stop was unexpected and recovery logic can run, for example, flagging a possible incomplete cycle and requiring inspection.

#### Validating Retained Data

Retained data can be lost or corrupted (battery failure, memory fault, partial write during an outage). Defensive practices:

- Store a **checksum** or a pair of values (value and its bitwise complement) with critical retained data and verify them at startup.
- Check range limits on recipes and setpoints, and fall back to defaults with an alarm if the check fails.
- Use the platform's retention-lost status indicators.

**Example (value and complement check)**

```iecst
VAR RETAIN
    Setpoint      : INT;
    Setpoint_Inv  : INT;                  (* stores NOT Setpoint *)
END_VAR

IF First_Scan THEN
    IF Setpoint_Inv <> NOT Setpoint OR Setpoint < 0 OR Setpoint > 1000 THEN
        Setpoint     := 500;              (* default *)
        Setpoint_Inv := NOT Setpoint;
        Retention_Alarm := TRUE;
    END_IF;
END_IF;
```

When the setpoint is changed by the operator, update both variables in the same scan.

### Shutdown

#### Types of Shutdown

| Type | Description | Example |
| --- | --- | --- |
| Orderly (commanded) shutdown | The machine is brought to a safe, defined state before the controller stops | Operator ends the shift, the sequence completes, then the CPU is stopped or power is removed |
| Controlled emergency shutdown | The program or safety system drives the machine to a safe state after a fault | Fault detection triggers a stop sequence |
| Fault-induced CPU stop | The CPU stops due to a major fault or watchdog expiry | Scan time overrun |
| Power-loss shutdown | Energy disappears with little or no warning | Mains failure |

Only the first can be fully designed in the controller logic. The others rely on the stop behavior of the I/O, the fail-safe design of the machine, and, for safety, on dedicated safety systems.

#### Orderly Shutdown Sequence

A well-designed shutdown brings the process to a state from which it can be safely restarted.

1. Stop feeding new material or work.
2. Complete or abort in-progress cycles according to a defined policy.
3. Move actuators to safe positions (valves closed, axes retracted, brakes applied).
4. Save recipe, counter, and log data to retentive or non-volatile storage.
5. Clear the "running" flag (so the next startup knows the shutdown was clean).
6. Command outputs OFF.
7. Place the CPU in STOP or remove power.

**Example (shutdown state machine fragment)**

```iecst
CASE Shutdown_Step OF
    0:  (* Idle: wait for shutdown request *)
        IF Shutdown_Request THEN Shutdown_Step := 10; END_IF;

    10: (* Stop feeding *)
        Feeder_Run_Cmd := FALSE;
        IF Feeder_Stopped THEN Shutdown_Step := 20; END_IF;

    20: (* Finish or abort current cycle *)
        IF Cycle_Complete OR Abort_Timer.Q THEN Shutdown_Step := 30; END_IF;

    30: (* Move to safe positions *)
        Valve_Open_Cmd  := FALSE;
        Axis_Home_Cmd   := TRUE;
        IF Valve_Closed AND Axis_At_Home THEN Shutdown_Step := 40; END_IF;

    40: (* Save data and mark clean shutdown *)
        Save_Data_Cmd := TRUE;
        IF Save_Data_Done THEN
            Was_Running   := FALSE;
            Shutdown_Step := 50;
        END_IF;

    50: (* Ready for power-off or STOP *)
        All_Outputs_Off := TRUE;
        Safe_To_Power_Off := TRUE;
END_CASE;
```

The abort timer guarantees that the sequence cannot wait forever for a cycle that never finishes.

### Power-Loss Handling in the Program

#### Using Power-Fail Events

Some platforms provide a power-fail event or interrupt that user logic can service during the hold-up window.

- Use the event only for short, deterministic actions: set a flag, write a small set of critical values to non-volatile storage, and begin an output shutdown.
- The available time is limited ($T_{hold}$ minus the detection time and the platform's own save time), so keep the routine as short as possible and avoid communications or large data copies.
- Not all CPUs expose a user-accessible power-fail routine, and in many the retentive-data save is handled by firmware.

#### External Backup: UPS and DC Backup

When an outage is more than a nuisance, extend the available time with hardware:

| Measure | Purpose | Considerations |
| --- | --- | --- |
| UPS on the control power | Keeps the controller, network, and sensors running through short outages; allows orderly shutdown | Size for load and runtime; maintain batteries; monitor UPS status in the PLC |
| DC buffer module (capacitor or battery) on the 24 V supply | Extends hold-up time for the logic supply, giving time for saves and controlled stops | Verify compatibility with the supply and load |
| Separate backup for the network infrastructure | Keeps switches and remote I/O alive so that remote devices behave consistently | A controller that stays up while its network drops is a common hazard |
| Brake and holding functions with their own power (spring-applied, fail-safe) | Hold loads without power | Mechanical fail-safe design |

The UPS status (on battery, low battery) should be a PLC input that triggers an orderly shutdown before the batteries are exhausted.

**Example (UPS-triggered shutdown)**

```iecst
(* UPS provides a "mains fail" contact and a "low battery" contact *)
IF UPS_Mains_Fail THEN
    Mains_Fail_Timer(IN := TRUE, PT := T#10s);
ELSE
    Mains_Fail_Timer(IN := FALSE);
END_IF;

(* Begin orderly shutdown if the outage lasts more than 10 s or the battery is low *)
Shutdown_Request := Mains_Fail_Timer.Q OR UPS_Battery_Low;
```

### Restart Strategy After Power Loss

#### Design Questions

The machine design must answer, for each restart scenario:

1. Is an automatic restart acceptable, or must an operator restart it?
2. What state is each actuator in at the moment of restart (as a result of the power loss)?
3. Can the process resume mid-cycle, or must it return to a defined start condition?
4. What material or work is inside the machine, and does it need to be cleared or inspected?
5. Do the other systems (drives, robots, network, safety system) restart in a compatible order?

#### Strategies

| Strategy | Description | Typical Use |
| --- | --- | --- |
| Manual restart | The CPU stays in STOP, or enters RUN but requires an operator restart acknowledgment | Machinery with moving parts, hazardous processes |
| Automatic restart to idle | The CPU returns to RUN and the machine goes to an idle state, waiting for a start command | Most discrete manufacturing |
| Automatic resume | The sequence continues from its interrupted step | Continuous processes where interruption is costly and resuming is safe and validated |
| Staged restart | Equipment restarts in a defined order with delays (to limit inrush and to respect process constraints) | Pumps, compressors, large motors |

#### Staggered Restart to Limit Inrush

When many motors restart together after a power return, the combined inrush current can cause new voltage dips or trip breakers. A staggered start inserts delays:

$$T_{start,i} = T_{base} + i \cdot \Delta T,\quad i = 0,1,2,\dots,N-1$$

where $\Delta T$ is the delay between successive starts. For $N = 6$ pumps, $T_{base} = 5\,\text{s}$, and $\Delta T = 3\,\text{s}$, the starts occur at 5, 8, 11, 14, 17, and 20 seconds after the restart is allowed.

**Example**

```iecst
(* Staggered restart: unit i starts after Base_Delay + i * Step_Delay *)
FOR i := 0 TO 5 DO
    IF Restart_Allowed THEN
        Start_Timer[i](IN := TRUE, PT := T#5s + INT_TO_TIME(i) * T#3s);
        Pump_Run_Cmd[i] := Start_Timer[i].Q AND Pump_Required[i];
    ELSE
        Start_Timer[i](IN := FALSE);
        Pump_Run_Cmd[i] := FALSE;
    END_IF;
END_FOR;
```

The expression for combining `INT_TO_TIME` and multiplication depends on the platform's time arithmetic; adapt it to the target (for example, with preset values in a lookup array).

#### Short versus Long Outage Logic

Different actions can apply depending on the outage duration. A retentive timestamp or an elapsed-time measurement (from the real-time clock) lets the program decide:

$$T_{outage} = T_{restart} - T_{lastrun}$$

```iecst
(* Compare the stored last-run time with the current clock *)
IF First_Scan THEN
    Outage_Duration := Current_Time - Last_Run_Time;      (* using DT or LTIME arithmetic per platform *)
    IF Outage_Duration < T#30s THEN
        Restart_Mode := 1;        (* short: allow quick resume after operator acknowledgment *)
    ELSE
        Restart_Mode := 2;        (* long: require full re-initialization and inspection *)
    END_IF;
END_IF;
```

This depends on the real-time clock having remained valid through the outage, so check the clock status first.

### Worked Example: Restart Behavior Design for a Batch Mixer

**Scenario.** A batch mixer has a motor-driven agitator, an inlet valve, a heater, and a discharge valve. The PLC uses a battery-backed retentive memory for recipes and batch counts. After a power failure the process must not resume automatically, because a partially mixed batch could be spoiled or unsafe to continue.

**Design decisions**

| Item | Decision | Reason |
| --- | --- | --- |
| CPU power-up mode | Start in RUN, then idle | The HMI and diagnostics must be available immediately |
| Output states at power loss and STOP | All outputs OFF | De-energized valves close (spring return) and the heater and agitator stop |
| Recipe and batch counter | Retentive, with checksum verification | Must survive power loss |
| Sequence step | Non-retentive, reset to step 0 | Avoid resuming mid-batch |
| "Batch in progress" flag | Retentive | Allows the program to flag an interrupted batch |
| Heater | Locked out until the operator acknowledges, and until temperature checks pass | Prevent heating an empty or partly filled vessel |
| Field power monitor | PLC input from the 24 V output supply monitor | Detect field supply loss independently of the CPU |
| Restart acknowledgment | Required from the operator on the HMI | Ensures a deliberate restart decision |

**Startup behavior**

1. On the first scan, all commands are set OFF and the sequence is set to step 0.
2. If `Batch_In_Progress` is TRUE, the program raises an "Interrupted batch" alarm and requires the operator to select "Discard batch" or "Inspect and resume manually."
3. Retained recipe data is validated. A failed check loads defaults and raises an alarm.
4. The heater enable remains FALSE until the acknowledged restart and until the temperature and level sensors report plausible values.

**Output (expected behavior at test)**

| Test | Expected Result |
| --- | --- |
| Remove power during the heating step | Heater and agitator stop; inlet valve closes |
| Restore power | CPU enters RUN, machine in idle, "Interrupted batch" alarm displayed, no output energized |
| Operator selects "Discard batch" | Batch counter unchanged, discharge procedure offered |
| Remove the battery (or simulate memory loss) with power off, then restore power | Checksum failure detected, default recipe loaded, retention alarm raised |
| Remove field 24 V power while the CPU is running | Field power alarm, all commands removed, restart acknowledgment required after power returns |

The specific behavior of each test must be confirmed on the actual platform, and the results documented in the commissioning records.

### Python Simulation of Power-Fail Save

The following script simulates the timing condition for a successful retentive-data save during a power failure. It computes the hold-up time from the capacitor energy and compares it with the detection and save times.

```python
# Power-fail save feasibility check

def hold_up_time_s(c_farad, v1, v2, power_w):
    """Approximate hold-up time for a constant power load."""
    energy = 0.5 * c_farad * (v1**2 - v2**2)
    return energy / power_w

C = 2200e-6      # farad
V1 = 36.0        # volts at start of outage
V2 = 20.0        # volts, minimum operating voltage
P = 40.0         # watts

t_hold = hold_up_time_s(C, V1, V2, P)

t_detect = 0.003   # s, time until the CPU is notified (example)
t_save   = 0.012   # s, time to write retentive data (example)

margin = t_hold - (t_detect + t_save)

print(f"Hold-up time      : {t_hold*1000:.1f} ms")
print(f"Detect + save time: {(t_detect + t_save)*1000:.1f} ms")
print(f"Margin            : {margin*1000:.1f} ms")
print("Save feasible" if margin > 0 else "Save NOT feasible")
```

**Output**

```plaintext
Hold-up time      : 24.6 ms
Detect + save time: 15.0 ms
Margin            : 9.6 ms
Save feasible
```

The margin is only 9.6 ms in this example. A heavier load shortens the hold-up time in proportion, and a slower flash write consumes the margin, so the check should be repeated for the worst-case load and the worst-case write time. The model ignores converter efficiency, voltage-dependent load, and capacitor aging.

### Interaction with Other System Components

| Component | Startup / Power-Loss Concern | Mitigation |
| --- | --- | --- |
| Drives and motion controllers | Different boot time; may restart with a stored run command; ride-through settings (kinetic buffering) may keep a motor running during a dip | Configure drive power-loss and restart behavior; require a fresh start command; coordinate with the controller |
| HMI and SCADA | May start earlier or later than the PLC; may display stale values | Show communication status; use heartbeat supervision |
| Remote I/O | Powered separately; may be up before the CPU, or down while the CPU runs | Use connection and module status bits; configure fault modes |
| Network switches | Boot delay; spanning-tree convergence may delay connections | Allow for convergence time in startup supervision; use a UPS for the network |
| Safety controller | Separate startup with its own diagnostics and restart interlock | Do not assume the standard and safety controllers start simultaneously |
| Sensors and analog devices | Warm-up times; invalid readings during startup | Use valid or ready signals; add a settling delay before using values |
| Pneumatic and hydraulic systems | Pressure bleeds off or builds up; actuators may drift | Check pressure and position before enabling motion |
| Mechanical loads | Gravity loads fall if holding power is lost | Use fail-safe brakes and counterbalances |

### Platform-Specific Considerations

The summaries below are general. Verify names, defaults, and exact behavior in the manufacturer's documentation.

| Platform | Startup Configuration | Retention | Notes |
| --- | --- | --- | --- |
| Siemens S7-1200/1500 | Startup type (warm restart, run, or no restart) set in CPU properties; startup OBs run once | Retain memory areas configured per variable or as a block; retentive data kept in non-volatile storage | A power-fail routine is firmware-managed; the retentive-data save behavior is described in the CPU manual |
| Siemens S7-300/400 | Cold, warm, and hot (CPU dependent) restart with dedicated OBs; selector and parameters decide | Retentive areas for memory bits, timers, counters, and data blocks configured in parameters | Backup battery or load memory used depending on CPU |
| Rockwell Logix 5000 | Power-up mode and fault handling in controller properties; prescan and first-scan routines | Tag values retained on power loss with the controller's non-volatile memory strategy; behavior depends on the controller family and on whether the tag value is initialized at download | Some controllers use a battery-less energy storage module and save to non-volatile memory on power loss |
| Rockwell SLC 500 / MicroLogix | Selectable mode on power-up; power-up fault bit | Data table retention depends on memory module and battery | A user fault routine can handle the power-up condition |
| Mitsubishi MELSEC | Parameters define latch ranges and restart behavior; RUN/STOP state on power restore depends on the switch and series | Latched device ranges and battery-backed memory | Battery monitoring through special relays and registers |
| Omron CJ/CP/NJ/NX | Startup mode set in the PLC setup | Selected memory areas retained; others cleared at power-up per setting | Battery backs up RAM and the clock; battery-low flags available |
| CODESYS-based runtimes | Boot application and start behavior set in the runtime; warm, cold, and origin reset | VAR RETAIN and VAR PERSISTENT with device-specific storage | Persistence method is vendor-specific (battery, NVRAM, or file) |

### Testing and Validation

A complete test plan exercises startup, shutdown, and power-loss behavior on the real machine:

1. **Cold power-up test.** Apply power with the machine in a known state. Verify the startup time, the outputs during boot, the final mode, and the initialization.
2. **Power cycle during each operating phase.** Remove power at different points in the sequence (idle, filling, heating, moving, discharging) and verify that outputs go to the intended safe state and the restart behaves as designed.
3. **Brief interruptions.** Interrupt power for durations shorter than, close to, and longer than the supply hold-up time. Confirm ride-through, clean restart, or defined fault behavior as expected.
4. **Brownout simulation.** Reduce the supply voltage gradually if the test facility allows it, and verify the supervisor behavior and the absence of erratic outputs.
5. **Retention test.** Change retentive values, cycle power, and confirm that the values are restored. Repeat with the battery removed or disabled (if permitted by procedure) to verify the loss-of-retention logic.
6. **Remote I/O and network tests.** Power the CPU and the remote I/O in different orders, and disconnect cables, to verify startup supervision and fault modes.
7. **Field power loss.** Remove only the output supply, and verify detection and recovery.
8. **Restart interlock test.** Confirm that automatic restart does not move equipment without the required operator action.
9. **Repeat after changes** to firmware, hardware, or program.

Testing with moving machinery must follow the plant's safety procedures, with guarding in place and personnel clear.

### Common Pitfalls

1. **Assuming all outputs are OFF during startup and shutdown** without reading the module specifications and testing.
2. **Letting the CPU return to RUN automatically** with no restart interlock, so that machinery starts without warning.
3. **Retaining output commands and sequence steps** that cause the machine to resume motion unexpectedly.
4. **Not monitoring the battery,** discovering the problem only when retained data is lost.
5. **Writing frequently changing values to flash-based retentive memory,** which wears it out.
6. **Ignoring remote I/O readiness,** so the first scans use invalid or default inputs.
7. **Confusing cold, warm, and hot restart definitions** between vendors.
8. **Assuming that the CPU and the field supply fail together.** Field power can be lost while the CPU runs.
9. **Trusting the real-time clock** after a long outage without checking its validity.
10. **Not coordinating with drives and other devices** that have their own restart behavior and may restart on a stored run command.
11. **Relying on the controller for safe stopping.** A power loss can leave the CPU no time to act, so safe behavior must be built into the hardware and machine design.
12. **Omitting a test of power loss during mid-cycle,** where the interesting failures occur.
13. **Leaving forces or test settings active** across a restart, because on some platforms they persist.

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| CPU stays in STOP after power-up | Power-up mode set to STOP, selector position, invalid program, or configuration mismatch | Check mode settings, selector, diagnostic buffer, and module configuration |
| CPU enters a fault at power-up | Corrupted memory, failed battery, hardware error, or a power-up fault setting | Read the fault log, check the battery status, and reload the program if required |
| Retentive data lost after power-off | Battery depleted, variables not declared retentive, or retention memory cleared by a download or cold restart | Check the battery and retention configuration, and review restart type |
| Machine restarts unexpectedly after a power dip | Automatic RUN with a stored run command, a drive restart setting, or a retained start request | Clear run commands at startup, require operator restart, and review drive settings |
| Outputs flicker at power-up or power-down | Module power-sequencing transients or noise on the supply | Check module specifications, supply stability, and add hardware interlocks if needed |
| Intermittent restarts | Brownouts, a marginal supply, or loose connections | Measure the supply voltage during events, check the power supply rating, and add hold-up or a UPS |
| First scans use wrong input values | Remote I/O not ready when the CPU enters RUN | Use module status bits, add a startup delay or wait condition |
| Time stamps wrong after an outage | Real-time clock reset by a long outage or a weak backup | Check the clock backup, and synchronize the time from a network source |
| Different behavior after firmware update | Changed default startup or retention behavior | Review release notes, and retest all startup and power-loss cases |
| Power-fail save incomplete | Hold-up time too short for the save, or heavy load on the supply | Reduce the load, add hold-up capacity, shorten the save, or use a UPS |
| Fault cannot be cleared at restart | A latched major fault remains in non-volatile memory | Clear the fault per the platform procedure after correcting the cause |

### Design Guidelines and Best Practices

1. **Start from a risk assessment.** Define acceptable and unacceptable behavior for each restart scenario before choosing settings.
2. **Make a deliberate power-up mode choice** and document it. Prefer a restart that returns to a safe idle state and requires an operator action.
3. **Initialize in a startup or first-scan block,** commanding all outputs to a known safe state and resetting the sequence.
4. **Keep output commands and run requests non-retentive.**
5. **Retain only data that must survive,** such as recipes, setpoints, counters, and calibration data.
6. **Validate retained data at startup** with checksums or complementary values and range checks.
7. **Configure output fault and stop behavior per channel** and verify it by test.
8. **Monitor the battery, the power supply status, the field power, the UPS, and the module and connection status.**
9. **Design for the whole system.** Coordinate the controller with drives, networks, HMIs, and safety systems.
10. **Limit writes to flash-based retentive storage.** Save on events or at shutdown, not continuously.
11. **Use a UPS or DC buffer** where an orderly shutdown or uninterrupted operation is needed, and monitor its status in the PLC.
12. **Stagger restarts of large loads** to limit inrush.
13. **Check the real-time clock validity** after startup before using absolute time.
14. **Provide clear HMI messages** for restart conditions, interrupted cycles, and retention faults.
15. **Test every restart scenario** on the real machine, and repeat after changes.
16. **Do not treat controller restart settings as safety functions.** Emergency stop, protection against unexpected start-up, and safe torque off require hardwired safety circuits or certified safety controllers and safety-rated components designed to the applicable functional safety standards.
17. **Document** the startup sequence, restart strategy, retention map, battery maintenance schedule, and test results.

**Conclusion**

Startup, shutdown, and power loss are the transitions during which a PLC-controlled machine is most exposed to unintended behavior. At power-up, the controller validates its hardware, program, and configuration, restores retained data according to the restart type, decides on its operating mode, and executes initialization logic before the first production scan. At power-down, the available energy is limited to the supply's hold-up time, so safe behavior depends on the output modules' configured states, the fail-safe design of the machine, and, where needed, a UPS or DC buffer that allows an orderly shutdown. Reliable designs retain only the data that must survive, validate it at startup, keep commands and sequence states non-retentive, wait for remote devices to become ready, coordinate with drives and networks, require deliberate operator action before resuming hazardous operation, and test every scenario on real hardware. Terminology, restart definitions, retention technologies, hold-up times, and default behaviors vary between manufacturers, CPU families, and firmware versions, so each project should verify them against the product documentation, and safety-related restart and stop functions must be implemented with certified safety systems.

**Related Topics**

- Run, Stop, and Program modes and mode transitions
- Cold, warm, and hot restart and startup organization blocks
- Retentive memory, battery backup, and non-volatile storage endurance
- Watchdog timers and fault reactions
- Input and output image tables and output fault modes
- Power supply sizing, hold-up time, UPS, and DC buffer modules
- Remote I/O connection supervision and startup timing
- Real-time clock backup and time synchronization
- Major and minor faults, fault routines, and error organization blocks
- Drive power-loss behavior and restart-on-power-up settings
- Restart interlocks, safe states, and functional safety controllers
- Commissioning tests and validation of restart behavior